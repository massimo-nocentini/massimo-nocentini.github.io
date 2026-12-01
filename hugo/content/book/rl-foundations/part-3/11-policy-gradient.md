---
title: "Policy Gradient Methods"
linkTitle: "Policy Gradients"
weight: 110
label: "ch:pg"
---

{{< newthought "Instead of learning values and acting greedily," />}} an agent can search the space of policies directly: parameterize the policy as $\pi(a \mid s; \theta)$ and climb the gradient of its performance.{{< cite "mannor2025,williams1992,sutton2000" >}} The approach handles continuous actions and stochastic policies naturally, and degrades gracefully under approximation, since a small change of the parameters changes the policy only a little. Its foundations are two identities: the **performance difference lemma**, which says exactly how much one policy is better than another, and the **policy gradient theorem**, its infinitesimal form, which expresses the gradient through quantities that can be sampled. From the theorem come REINFORCE, baselines, actor–critic methods and, from the lemma, proximal policy optimization. Performance is not concave in the policy, yet for expressive enough parameterizations gradient ascent has no spurious local optima.

## Setting and Parameterizations {#sec:pg-setting}

We work with the episodic criterion of {{< xref "ch:epi" "full" >}}: every policy terminates, $V^\pi(s) = \mathbb{E}^\pi_s[\sum_{t<\tau}r_t]$, and with an initial distribution $\mu$ the objective is

$$
J(\theta) = \mu V^{\pi_\theta}, \qquad \theta^* \in \operatorname*{argmax}_\theta J(\theta), \label{eq:pg-objective}
$$

with $\mu$ a row vector, as distributions are throughout; for a stationary policy $\pi$ we also write $J(\pi) = \mu V^\pi$.

Common parameterizations are the **softmax** or log-linear policy $\pi(a \mid s; \theta) \propto e^{\theta^\top\phi(s, a)}$ for finite actions; the **Gaussian** policy $a \sim \mathcal{N}(\theta^\top\phi(s), \sigma^2)$ for real actions, with a fixed $\sigma > 0$; the same two with $\theta^\top\phi$ replaced by a neural network; and, for analysis on finite problems, the **simplex** policy $\pi(a \mid s; \theta) = \theta_{s,a}/\sum_b\theta_{s,b}$ with $\theta \ge 0$ and $\sum_b\theta_{s,b} > 0$ for every $s$, which can represent every stationary policy.

The **visitation frequencies** $d^\pi(s) = \sum_{t \ge 0}\Pr^{\pi,\mu}(s_t = s)$ count the expected number of visits to each nongoal state. Conditioning on the previous state gives $d^\pi = \mu + d^\pi\mathbf{P}_\pi$ (row vectors), hence

$$
d^\pi = \mu(\mathbf{I} - \mathbf{P}_\pi)^{-1}, \qquad \sum_s d^\pi(s)g(s) = \mathbb{E}^\pi\Bigl[\sum_{t<\tau}g(s_t)\Bigr], \label{eq:pg-visitation}
$$

the matrix being invertible by {{< xref "thm:epi-bellman" "full" >}}; the second identity says that sums weighted by $d^\pi$ can be estimated from rollouts.

## The Performance Difference Lemma {#sec:pg-pdl}

With the **advantage** $A^\pi(s, a) = Q^\pi(s, a) - V^\pi(s)$:

{{< lemma note="Performance Difference" label="lem:pg-pdl" >}}
For any two stationary policies $\pi, \pi'$,

$$
J(\pi') - J(\pi) = \sum_s d^{\pi'}(s)\sum_a\pi'(a \mid s)A^\pi(s, a). \label{eq:pg-pdl}
$$
{{< /lemma >}}

{{< proof >}}
$V^{\pi'} = (\mathbf{I} - \mathbf{P}_{\pi'})^{-1}r_{\pi'}$, so $V^{\pi'} - V^\pi = (\mathbf{I} - \mathbf{P}_{\pi'})^{-1}\bigl(r_{\pi'} + \mathbf{P}_{\pi'}V^\pi - V^\pi\bigr)$. Multiply by $\mu$ on the left and use {{< eqref "eq:pg-visitation" >}}; the bracket at $s$ is $\sum_a\pi'(a \mid s)Q^\pi(s, a) - V^\pi(s) = \sum_a\pi'(a \mid s)A^\pi(s, a)$.
{{< /proof >}}

This is the episodic form of {{< eqref "eq:disc-performance-difference" >}}.{{< cite "kakade2002" >}} Greedy improvement makes every inner sum nonnegative, which is policy iteration. With a restricted parameterization, though, the inner sums cannot all be made positive, and a trade-off between states is needed — weighted by $d^{\pi'}$, the visitation of the *new* policy, which is unknown before the change. Replacing it by the current $d^\pi$ is tempting but can fail badly, as the next example shows. It is safe only for small changes, which leads to gradients and, for finite steps, to the proximal methods of {{< xref "sec:pg-ppo" "full" >}}.

{{< example note="Aliased Choices" label="ex:pg-aliased" >}}
Start in $s_1$, with parameters $\theta_1, \theta_2 \in [0, 1]$. From $s_1$, *left* (probability $\theta_1$) leads to $s_2$ and *right* to $s_3$, with reward $0$. In $s_2$ and in $s_3$ the same parameter $\theta_2$ is the probability of *left*, and every move ends the episode: *right* in $s_2$ and *left* in $s_3$ pay $1$, the other two moves pay $0$. The policy cannot tell $s_2$ from $s_3$ — the two states are **aliased** — so $J(\theta) = \theta_1(1 - \theta_2) + (1 - \theta_1)\theta_2$.
{{< /example >}}

### In Wolfram Language {#sec:pg-wl-pdl}

{{< marginnote >}}$J(\theta_1, \theta_2)$. Its maxima are the corners $(1, 0)$ and $(0, 1)$, with $J = 1$; the opposite corners have $J = 0$.{{< /marginnote >}}

```js
const pgJ = await show`Function[{t1, t2}, t1 (1 - t2) + (1 - t1) t2]`
```

$$
J =
\{\text{t1},\text{t2}\}\mapsto \text{t1} (1-\text{t2})+(1-\text{t1}) \text{t2}
$$

{{< marginnote >}}At $\theta = (\tfrac14, \tfrac14)$: the surrogate $\sum_s d^\pi(s)\sum_a\pi'(a \mid s)A^\pi(s, a)$ of {{< eqref "eq:pg-pdl" >}} with the *current* visitation $d^\pi = (1, \tfrac14, \tfrac34)$, as a function of the new parameters $\theta' = (u_1, u_2)$.{{< /marginnote >}}

```js
const pgSurr = await show`With[{t1 = 1/4, t2 = 1/4}, With[{V2 = 1 - t2, V3 = t2}, With[{V1 = t1 V2 + (1 - t1) V3}, Expand[1 (u1 (V2 - V1) + (1 - u1) (V3 - V1)) + t1 (u2 (0 - V2) + (1 - u2) (1 - V2)) + (1 - t1) (u2 (1 - V3) + (1 - u2) (0 - V3))]]]]`
```

$$
\text{surrogate}(u_1, u_2) =
-\frac{1}{4}+\frac{\text{u1}}{2}+\frac{\text{u2}}{2}
$$

{{< marginnote >}}The surrogate is maximized at $\theta' = (1, 1)$, where it promises an improvement of $3/4$; the true change there is $-3/8$. The Hessian of $J$ has eigenvalues $\pm 2$, of both signs: $J$ is neither concave nor convex. The surrogate errs because the new policy is the worst one: the current weights $d^\pi(s_3) = 3/4 > d^\pi(s_2)$ make *left* look good in the aliased pair, but moving $\theta_1$ to $1$ sends all the traffic to $s_2$, where *left* pays nothing.{{< /marginnote >}}

```js
await show`{${pgSurr} /. {u1 -> 1, u2 -> 1}, ${pgJ}[1, 1] - ${pgJ}[1/4, 1/4], Eigenvalues[D[${pgJ}[x, y], {{x, y}, 2}]]}`
```

$$
\bigl(\text{surrogate}(1, 1),\ J(1, 1) - J(\tfrac14, \tfrac14),\ \operatorname{eig}\nabla^2 J\bigr) =
\left\{\frac{3}{4},-\frac{3}{8},\{-2,2\}\right\}
$$

When nothing about the policy is known but the ability to run it, the gradient can be estimated by **finite differences**: perturb one coordinate, $\partial_iJ \approx (\hat J(\theta + \delta e_i) - \hat J(\theta - \delta e_i))/(2\delta)$, or fit the gradient by least squares to the returns of random perturbations $\theta + \delta u_j$. Each estimate needs many noisy rollouts per dimension and a careful choice of $\delta$, so these methods scale poorly with the number of parameters; the policy gradient theorem avoids them by differentiating the policy, whose form we know, rather than the environment, which we do not.

## The Policy Gradient Theorem {#sec:pg-theorem}

{{< theorem note="Policy Gradient Theorem" label="thm:pg-theorem" >}}
If $\pi(a \mid s; \theta)$ is differentiable in $\theta$ for all $s, a$, then the first equality holds; the second also holds if $\pi(a \mid s; \theta) > 0$ for all $s, a$ (for continuous actions, sums become integrals under standard regularity conditions):

$$
\nabla J(\theta) = \sum_s d^\pi(s)\sum_a\nabla\pi(a \mid s; \theta)\,Q^\pi(s, a) = \mathbb{E}^\pi\Bigl[\sum_{t<\tau}Q^\pi(s_t, a_t)\,\nabla\log\pi(a_t \mid s_t; \theta)\Bigr]. \label{eq:pg-theorem}
$$
{{< /theorem >}}

{{< proof >}}
Take a scalar parameter. By {{< xref "lem:pg-pdl" "full" >}} with $\pi' = \pi_{\theta + h}$, and since $\sum_a\pi_\theta(a \mid s)A^{\pi_\theta}(s, a) = 0$,
$\frac{J(\theta + h) - J(\theta)}{h} = \sum_s d^{\pi_{\theta+h}}(s)\sum_a\frac{\pi_{\theta+h}(a \mid s) - \pi_\theta(a \mid s)}{h}A^{\pi_\theta}(s, a)$.
As $h \to 0$, $d^{\pi_{\theta+h}} \to d^{\pi_\theta}$ by continuity of $\mu(\mathbf{I} - \mathbf{P}_\pi)^{-1}$, and the difference quotient tends to $\nabla\pi$; finally $\sum_a\nabla\pi(a \mid s)V^\pi(s) = V^\pi(s)\nabla\sum_a\pi(a \mid s) = 0$ turns $A^\pi$ into $Q^\pi$. The second form uses the **log-derivative trick** $\nabla\pi = \pi\nabla\log\pi$ and {{< eqref "eq:pg-visitation" >}}.
{{< /proof >}}

The gradient involves no derivative of the dynamics or of the visitation: the effect of $\theta$ on which states are visited is accounted for by weighting with $d^\pi$ and using $Q^\pi$, which already contains the future. Both $d^\pi$ and $Q^\pi$ can be sampled by running $\pi$; the second form even uses only the actions actually taken. The **score function** $\nabla\log\pi$ is simple for the common parameterizations (for the simplex policy, where all $\theta_{s,a} > 0$):

$$
\text{softmax: } \phi(s, a) - \sum_b\pi(b \mid s)\phi(s, b), \qquad
\text{Gaussian: } \frac{a - \theta^\top\phi(s)}{\sigma^2}\phi(s), \qquad
\text{simplex: } \frac{\partial\log\pi(a \mid s)}{\partial\theta_{s,b}} = \frac{\mathbb{1}[b = a]}{\theta_{s,a}} - \frac{1}{\sum_c\theta_{s,c}}. \label{eq:pg-scores}
$$

A second proof explains why the trajectory form holds even when the policy cannot see the state. Write $X$ for a whole trajectory and $r(X)$ for its return. With $\pi > 0$ and the geometric tail of the episode length, which justifies differentiating the infinite sum term by term, $\nabla J = \nabla\sum_X\Pr_\theta(X)r(X) = \mathbb{E}[r(X)\nabla\log\Pr_\theta(X)]$, and in $\log\Pr_\theta(X) = \log\mu(s_0) + \sum_t\bigl[\log\pi(a_t \mid s_t; \theta) + \log p(s_{t+1} \mid s_t, a_t)\bigr]$ only the policy terms depend on $\theta$:

$$
\nabla J(\theta) = \mathbb{E}^\pi\Bigl[\sum_{t<\tau}\nabla\log\pi(a_t \mid s_t; \theta)\sum_{t \le t' < \tau}r_{t'}\Bigr], \label{eq:pg-trajectory}
$$

where rewards before time $t$ were dropped because $\mathbb{E}[\nabla\log\pi(a_t \mid s_t) \mid s_0, a_0, r_0, \dots, s_t] = 0$; conditioning on $(s_t, a_t)$ gives back {{< eqref "eq:pg-theorem" >}}. The derivation of {{< eqref "eq:pg-trajectory" >}} never used the Markov property of the *policy's inputs*: if the policy sees only an observation $o_t$ of the state, the trajectory form holds with $\nabla\log\pi(a_t \mid o_t)$ (the form with $Q^\pi$ does not, as there is no Markov $Q^\pi$ on observations). Then stochastic policies can be strictly better than deterministic ones, as the next example shows, and policy gradient can search over them directly — although partial observability can also create spurious local optima.

### In Wolfram Language {#sec:pg-wl-theorem}

A chain $s_0 \to s_1 \to s_2$, where action $a_1$ advances one step, $a_0$ ends the episode with reward $0$, and reaching $s_2$ ends the episode with reward $1$; the policy chooses $a_1$ with softmax probabilities $p_1$ in $s_0$ and $p_2$ in $s_1$, so $J = p_1p_2$.

{{< marginnote >}}The softmax probabilities of $a_1$ in $s_0$ and $s_1$, with parameters $(\theta_1, \theta_2)$ and $(\theta_3, \theta_4)$.{{< /marginnote >}}

```js
const pgP = await show`{Exp[Subscript[\[Theta], 1]]/(Exp[Subscript[\[Theta], 1]] + Exp[Subscript[\[Theta], 2]]), Exp[Subscript[\[Theta], 3]]/(Exp[Subscript[\[Theta], 3]] + Exp[Subscript[\[Theta], 4]])}`
```

$$
(p_1, p_2) =
\left\{\frac{e^{\theta _1}}{e^{\theta _1}+e^{\theta _2}},\frac{e^{\theta _3}}{e^{\theta _3}+e^{\theta _4}}\right\}
$$

{{< marginnote >}}The gradient of $J = p_1p_2$ computed directly, minus the policy gradient theorem's $\sum_s d^\pi(s)\sum_a\nabla\pi(a \mid s)Q^\pi(s, a)$ with $d^\pi = (1, p_1)$ on the two deciding states, $Q^\pi(s_0, a_1) = p_2$, $Q^\pi(s_1, a_1) = 1$ and $Q^\pi = 0$ for $a_0$: zero in all four components.{{< /marginnote >}}

```js
await show`With[{p1 = ${pgP}[[1]], p2 = ${pgP}[[2]], th = Table[Subscript[\[Theta], i], {i, 4}]}, Simplify[D[p1 p2, {th}] - (1 (D[p1, {th}] p2 + D[1 - p1, {th}] 0) + p1 (D[p2, {th}] 1 + D[1 - p2, {th}] 0))]]`
```

$$
\nabla(p_1p_2) - \text{theorem} =
\{0,0,0,0\}
$$

{{< example note="The Short Corridor" label="ex:pg-corridor" >}}
Three states in a row, then the goal; every step costs $1$. In states $1$ and $3$, *right* moves right and *left* moves left (left in state $1$ stays); in state $2$ the actions are reversed. The agent cannot tell the states apart, so its policy is a single probability $p$ of *right*. A deterministic policy never reaches the goal from state $1$ — always *right* is stuck bouncing between states $1$ and $2$, always *left* stays in state $1$ — but a randomized one does.{{< cite "sutton2018" >}}
{{< /example >}}

{{< marginnote >}}The value $J(p) = V(1)$ of the short corridor, from the three Bellman equations of the aliased policy, and the optimal probability of *right*, $2 - \sqrt2 \approx 0.59$, with its value $-(6 + 4\sqrt2) \approx -11.7$.{{< /marginnote >}}

```js
await show`With[{V = Simplify[First[{v1, v2, v3} /. Solve[{v1 == -1 + p v2 + (1 - p) v1, v2 == -1 + p v1 + (1 - p) v3, v3 == -1 + (1 - p) v2}, {v1, v2, v3}]]]}, {V[[1]], Simplify[Maximize[{V[[1]], 0 < p < 1}, p]]}]`
```

$$
\bigl(V(1),\ \max_p V(1)\bigr) =
\left\{-\frac{2 (-2+p)}{(-1+p) p},\left\{-6-4 \sqrt{2},\left\{p\to 2-\sqrt{2}\right\}\right\}\right\}
$$

## Policy Gradient Algorithms {#sec:pg-algorithms}

**REINFORCE**{{< index "REINFORCE" >}} estimates {{< eqref "eq:pg-trajectory" >}} from one rollout:{{< cite "williams1992" >}} after each episode,

$$
\theta \leftarrow \theta + \alpha\sum_{t<\tau}G_t\,\nabla\log\pi(a_t \mid s_t; \theta), \qquad G_t = \sum_{t \le t' < \tau}r_{t'}. \label{eq:pg-reinforce}
$$

It is trial and error made precise: the log-likelihood of each action taken is increased in proportion to the return that followed it. The estimate is unbiased but noisy, and the remedy is a **baseline**. Since $\sum_a\nabla\pi(a \mid s) = \nabla 1 = 0$, any function $b(s)$ can be subtracted from $Q^\pi$ without changing the expectation:

$$
\nabla J(\theta) = \sum_s d^\pi(s)\sum_a\pi(a \mid s)\bigl(Q^\pi(s, a) - b(s)\bigr)\nabla\log\pi(a \mid s). \label{eq:pg-baseline}
$$

{{< proposition note="The Variance-Minimizing Baseline" label="prop:pg-baseline" >}}
For each component $i$ of the gradient with $\mathbb{E}_a[(\partial_i\log\pi)^2] > 0$, the variance of the single-state estimate $(Q^\pi(s, a) - b)\partial_i\log\pi(a \mid s)$ under $a \sim \pi(\cdot \mid s)$ is minimized by the constant $b_i(s) = \mathbb{E}_a[(\partial_i\log\pi)^2Q^\pi(s, a)]/\mathbb{E}_a[(\partial_i\log\pi)^2]$; a single baseline minimizing the total variance of all components uses $\lVert\nabla\log\pi\rVert^2$ in place of $(\partial_i\log\pi)^2$.
{{< /proposition >}}

{{< proof >}}
The mean does not depend on $b$, so it suffices to minimize the second moment $\mathbb{E}_a[(Q^\pi - b)^2(\partial_i\log\pi)^2]$, a quadratic in $b$; setting its derivative to zero gives the formula.
{{< /proof >}}

If the score has about the same magnitude for all actions, the optimal baseline is close to $\mathbb{E}_a[Q^\pi(s, a)] = V^\pi(s)$, and the usual choice is a learned approximation $\hat V(s; w)$, fitted to the returns at the same time. The weight $Q^\pi - V^\pi = A^\pi$ is the advantage: actions are reinforced for doing better than average, not for being in a good state.

{{< marginnote >}}The Gaussian policy $a \sim \mathcal{N}(\theta, \sigma^2)$ with reward $r(a) = a$: the policy gradient estimate $(a - b)(a - \theta)/\sigma^2$ has mean $1 = \nabla J$ for every baseline $b$, and variance $(2\sigma^2 + (\theta - b)^2)/\sigma^2$, minimized by $b = \theta = V^\pi$.{{< /marginnote >}}

```js
await show`With[{dist = NormalDistribution[\[Theta], \[Sigma]]}, Simplify[{Expectation[(a - b) (a - \[Theta])/\[Sigma]^2, a \[Distributed] dist], Expectation[((a - b) (a - \[Theta])/\[Sigma]^2)^2, a \[Distributed] dist] - 1}, \[Sigma] > 0]]`
```

$$
\bigl(\text{mean},\ \text{variance}\bigr) =
\left\{1,\frac{b^2-2 b \theta +\theta ^2+2 \sigma ^2}{\sigma ^2}\right\}
$$

{{< thm kind="algorithm" note="REINFORCE with Baseline" label="alg:pg-reinforce" >}}
**Input:** step sizes $\alpha, \beta$; policy $\pi(\cdot \mid \cdot; \theta)$ and value approximation $\hat V(\cdot; w)$.

1. For episodes $j = 0, 1, \dots$:
   1. run $\pi_\theta$ for one episode $(s_0, a_0, r_0, \dots, s_{\tau-1}, a_{\tau-1}, r_{\tau-1})$;
   2. for each $t$: $G_t \leftarrow \sum_{t \le t' < \tau}r_{t'}$ and $\Gamma_t \leftarrow G_t - \hat V(s_t; w)$;
   3. $\theta \leftarrow \theta + \alpha\sum_t\Gamma_t\nabla_\theta\log\pi(a_t \mid s_t; \theta)$ and $w \leftarrow w + \beta\sum_t\Gamma_t\nabla_w\hat V(s_t; w)$.
{{< /thm >}}

**Actor–critic**{{< index "actor-critic" >}} methods replace the Monte Carlo return by a bootstrapped estimate: the *critic* learns $\hat V(s; w)$ by TD(0), $w \leftarrow w + \beta\Delta_t\nabla_w\hat V(s_t; w)$, with the temporal difference $\Delta_t = r_t + \hat V(s_{t+1}; w) - \hat V(s_t; w)$ and $\hat V(g; w) = 0$ at the goal; it sends $\Delta_t$, an estimate of the advantage with much smaller variance than the return, to the *actor*, which updates $\theta \leftarrow \theta + \alpha\Delta_t\nabla\log\pi(a_t \mid s_t; \theta)$.{{< cite "konda2000" >}} The price is bias, unless the critic is of a special kind.

{{< theorem note="Compatible Function Approximation" label="thm:pg-compatible" >}}
Let $\hat Q(s, a; w)$ be **compatible** with the policy, $\nabla_w\hat Q(s, a; w) = \nabla_\theta\log\pi(a \mid s; \theta)$, and let $w$ minimize $\sum_s d^\pi(s)\sum_a\pi(a \mid s)\bigl(Q^\pi(s, a) - \hat Q(s, a; w)\bigr)^2$. Then {{< eqref "eq:pg-theorem" >}} holds with $\hat Q$ in place of $Q^\pi$.
{{< /theorem >}}

{{< proof >}}
At the minimizer the gradient in $w$ vanishes: $\sum_s d^\pi(s)\sum_a\pi(a \mid s)(Q^\pi - \hat Q)\nabla_w\hat Q = 0$. By compatibility $\nabla_w\hat Q = \nabla_\theta\log\pi$, so $\sum_s d^\pi\sum_a\pi\,Q^\pi\nabla\log\pi = \sum_s d^\pi\sum_a\pi\,\hat Q\nabla\log\pi$.
{{< /proof >}}

For the softmax policy, compatibility determines $\hat Q$ up to a term independent of $w$; the linear choice $\hat Q(s, a; w) = w^\top(\phi(s, a) - \sum_b\pi(b \mid s)\phi(s, b))$ has zero mean over actions, so compatible critics of this kind estimate the advantage.{{< cite "sutton2000" >}} Between the unbiased Monte Carlo return and the one-step temporal difference lie the $n$-step advantages $\Delta^{(n)}_t = \sum_{i<n}r_{t+i} + \hat V(s_{t+n}) - \hat V(s_t)$; their exponential average with weights $(1 - \lambda)\lambda^{n-1}$, with the remaining weight $\lambda^{\tau - t - 1}$ on the full return $\Delta^{(\tau - t)}_t = G_t - \hat V(s_t)$, is the **generalized advantage estimate** — equivalently $\sum_{l=0}^{\tau-t-1}\lambda^l\Delta_{t+l}$ — which is the one-step temporal difference at $\lambda = 0$, the Monte Carlo advantage at $\lambda = 1$, and trades bias for variance in between.{{< cite "schulman2016" >}}

## Optimality without Concavity {#sec:pg-convergence}

Gradient ascent finds a global maximum when there are no others, and concave functions have none. But performance is not concave in the policy, for any parameterization that can mix actions: in a two-state problem where $s_1$ either moves to $s_2$ or ends the episode, and $s_2$ either ends it with reward $0$ or with reward $10$, mixing at every state the deterministic policies "move, then take $10$" (worth $10$) and "end now, and take $0$ in $s_2$" (worth $0$) gives a policy worth $10 \cdot \tfrac12 \cdot \tfrac12 = 2.5$, less than the average $5$ of the two. (Negating the rewards shows that it is not convex either.) Value is linear in occupancy measures ({{< xref "ch:lp" "full" >}}), but the map from policies to occupancies is not. Even so:

{{< theorem note="No Spurious Local Optima for the Simplex Parameterization" label="thm:pg-no-local" >}}
With the simplex parameterization ($\theta \ge 0$, $\sum_c\theta_{s,c} > 0$ for every $s$) and $d^\pi(s) > 0$ for every policy and state, every stationary point of projected gradient ascent — where $\partial J/\partial\theta_{s,a} = 0$ if $\theta_{s,a} > 0$ and $\le 0$ if $\theta_{s,a} = 0$ — is an optimal policy.
{{< /theorem >}}

{{< proof >}}
From {{< eqref "eq:pg-theorem" >}} and $\partial\pi(b \mid s)/\partial\theta_{s,a} = (\mathbb{1}[a = b] - \pi(b \mid s))/\sum_c\theta_{s,c}$,

$$
\frac{\partial J}{\partial\theta_{s,a}} = \frac{d^\pi(s)}{\sum_c\theta_{s,c}}\sum_b\bigl(\mathbb{1}[a = b] - \pi(b \mid s)\bigr)Q^\pi(s, b) = \frac{d^\pi(s)}{\sum_c\theta_{s,c}}A^\pi(s, a).
$$

If $\pi$ is not optimal, then by {{< xref "thm:epi-bellman" "full" >}} some $s$ has $\max_a Q^\pi(s, a) > V^\pi(s)$, and the corresponding partial derivative is positive; a projected step can increase $\theta_{s,a}$, which is allowed at the boundary, so $\theta$ is not stationary. At an optimal policy all advantages are nonpositive and vanish on the actions in use, so the projected gradient is zero.
{{< /proof >}}

The assumption $d^\pi > 0$ is exploration in disguise: a state never visited contributes nothing to the gradient, and its policy is never improved. Under it, gradient ascent cannot stop short of the optimum, but it can be slow: with the softmax parameterization the gradient vanishes near deterministic policies, and plain softmax policy gradient can take time exponential in the size of the problem to escape regions where good actions have tiny probability.{{< cite "mei2020,li2023softmax" >}}

{{< fig src="images/rl-foundations/pg-landscape.svg" label="fig:pg-landscape" alt="A square contour plot over theta-1 and theta-2 from 0 to 1, light near the corners (1,0) and (0,1) and dark near (0,0) and (1,1), with a saddle at the center; gray arrows show the gradient field. A large black dot at (1/4, 1/4) marks the current policy. A dashed red arrow from it to the dark corner (1,1) is the step of the surrogate. A solid blue line from the dot follows the diagonal into the saddle at the center. A dotted blue curve from a small dot at (1/4, 1/5) rises toward the center, then turns away and descends to the light corner (1, 0)." short="The performance landscape of the aliased example" >}}The performance $J(\theta_1, \theta_2) = \theta_1(1 - \theta_2) + (1 - \theta_1)\theta_2$ of {{< xref "ex:pg-aliased" "full" >}} (lighter is better), with its gradient field. From $\theta = (\tfrac14, \tfrac14)$ (large dot), maximizing the surrogate built with the current visitation jumps to the worst corner (dashed red). Gradient ascent from the same point (solid blue) moves along the diagonal into the saddle at the center, a stationary point that is not a maximum; from the slightly perturbed $(\tfrac14, \tfrac15)$ (dotted blue) it slows down near the saddle and then escapes to the optimal corner $(1, 0)$. Saddles are not stable, and noise in the gradient estimates is enough to leave them.{{< /fig >}}

## Proximal Policy Optimization {#sec:pg-ppo}

The performance difference lemma suggests improving the surrogate $\sum_s d^\pi(s)\sum_a\pi'(a \mid s)A^\pi(s, a)$, which uses the current visitation, while keeping $\pi'$ close to $\pi$ so that the substitution remains valid. Trust-region methods enforce closeness by a constraint on the Kullback–Leibler divergence;{{< cite "schulman2015" >}} **proximal policy optimization**{{< index "proximal policy optimization" >}} (PPO) does it implicitly, by clipping the likelihood ratio $\rho = \pi'(a \mid s)/\pi(a \mid s)$:{{< cite "schulman2017" >}}

$$
L^{\mathrm{clip}}(\pi') = \sum_s d^\pi(s)\sum_a\pi(a \mid s)\min\Bigl(\rho\,A^\pi(s, a),\ \operatorname{clip}(\rho, 1 - \epsilon, 1 + \epsilon)\,A^\pi(s, a)\Bigr). \label{eq:pg-ppo}
$$

When an action has positive advantage, the objective rewards raising its probability only up to a factor $1 + \epsilon$; when the advantage is negative, it rewards lowering the probability only down to a factor $1 - \epsilon$. Beyond these points the objective is flat, so the gradient vanishes and the optimizer has no reason to move further. The minimum with the unclipped term leaves moves in the harmful direction unclipped, so they stay penalized: $L^{\mathrm{clip}}$ is a pessimistic lower bound on the unclipped surrogate. In practice the advantages are estimated from rollouts of $\pi$ with a learned baseline, and $L^{\mathrm{clip}}$ is maximized by several epochs of minibatch gradient steps on the same data. PPO has no convergence theorem of the strength of the previous section, but it is robust and simple, and it became the default policy optimizer of deep reinforcement learning — including the fine-tuning of language models from human feedback.

{{< thm kind="algorithm" note="Proximal Policy Optimization" label="alg:pg-ppo" >}}
**Input:** step sizes $\alpha, \beta$, inner steps $K$, clipping $\epsilon$; policy $\pi_\theta$, value $\hat V_w$.

1. For iterations $j = 0, 1, \dots$:
   1. run $\pi_\theta$ for some episodes; estimate advantages $\hat A_t$ (Monte Carlo minus baseline, or generalized advantage estimates); set $\theta_{\text{old}} \leftarrow \theta$;
   2. for $k = 1, \dots, K$: $\theta \leftarrow \theta + \alpha\nabla_\theta\sum_t\min\bigl(\rho_t\hat A_t, \operatorname{clip}(\rho_t, 1 - \epsilon, 1 + \epsilon)\hat A_t\bigr)$ with $\rho_t = \pi_\theta(a_t \mid s_t)/\pi_{\theta_{\text{old}}}(a_t \mid s_t)$;
   3. fit the critic to the returns: $w \leftarrow w + \beta\sum_t(G_t - \hat V_w(s_t))\nabla_w\hat V_w(s_t)$.
{{< /thm >}}

### In Wolfram Language {#sec:pg-wl-ppo}

{{< marginnote >}}The derivative of one term of the clipped objective, $\ell(\rho) = \min(\rho A, \operatorname{clip}(\rho, 1 - \epsilon, 1 + \epsilon)A)$, in $\rho$, away from the kinks at $1 \pm \epsilon$, for a positive advantage and then a negative one (with $0 < \epsilon < 1$): $A$ for $\rho \le 1 + \epsilon$ when $A > 0$ (the kernel's second disjunct is implied by the first), $A$ for $\rho \ge 1 - \epsilon$ when $A < 0$, and $0$ beyond.{{< /marginnote >}}

```js
await show`Table[FullSimplify[PiecewiseExpand[D[Min[\[Rho] A, Clip[\[Rho], {1 - \[Epsilon], 1 + \[Epsilon]}] A], \[Rho]], A s > 0 && 0 < \[Epsilon] < 1 && \[Rho] > 0], A s > 0 && 0 < \[Epsilon] < 1 && \[Rho] > 0], {s, {1, -1}}]`
```

$$
\Bigl(\tfrac{d\ell}{d\rho}\Big|_{A > 0},\ \tfrac{d\ell}{d\rho}\Big|_{A < 0}\Bigr) =
\left\{
\begin{array}{cc}
 \{ & 
\begin{array}{cc}
 A & 1+\epsilon \geq \rho \lor \epsilon +\rho <1 \\
 0 & \text{True} \\
\end{array}
 \\
\end{array}
,
\begin{array}{cc}
 \{ & 
\begin{array}{cc}
 A & \epsilon +\rho \geq 1 \\
 0 & \text{True} \\
\end{array}
 \\
\end{array}
\right\}
$$

## Beyond the Book {#sec:pg-beyond}

**Rates of convergence.** Agarwal, Kakade, Lee and Mahajan quantified the picture of {{< xref "sec:pg-convergence" "full" >}}: in tabular discounted problems, projected gradient ascent on the direct parameterization $\pi(a \mid s) = \theta_{s,a}$, over products of simplices, finds an $\varepsilon$-optimal policy in a number of iterations polynomial in the size of the problem and in the **distribution mismatch coefficient** $\lVert d^{\pi^*}/\mu\rVert_\infty$, which measures how well the initial distribution covers the states the optimal policy visits; the natural policy gradient, which preconditions by the inverse Fisher information, converges at rate $O(1/k)$ with no such dependence.{{< cite "agarwal2021,kakade2001" >}} Softmax policy gradient converges at rate $O(1/k)$ too, but with constants that can be exponential in the size of the problem.{{< cite "mei2020,li2023softmax" >}} *Policy mirror descent*, which includes natural policy gradient and, in the limit of infinite step sizes, policy iteration, converges linearly with geometrically increasing step sizes, closing the circle with {{< xref "ch:disc" "full" >}}.{{< cite "xiao2022,lan2023" >}}

**Policy gradients for language models.** Reinforcement learning from human feedback fine-tunes a language model with PPO against a reward model learned from human comparisons, with a Kullback–Leibler penalty keeping the policy close to the supervised fine-tuned reference model;{{< cite "ouyang2022" >}} direct preference optimization shows that, for that regularized objective, the optimal policy can be fitted to the comparisons directly, without reinforcement learning.{{< cite "rafailov2023" >}} For reasoning tasks with verifiable rewards, group relative policy optimization (GRPO) drops the critic and normalizes the rewards of a group of answers to the same prompt by the group's mean and standard deviation — a Monte Carlo baseline in the spirit of {{< eqref "eq:pg-baseline" >}} — and was the policy optimizer of DeepSeek-R1.{{< cite "shao2024,deepseekai2025" >}}

## Exercises {#sec:pg-exercises}

{{< thm kind="exercise" label="ex:pg-softmax-bandit" >}}
A single state, two actions with rewards $r_1, r_2$, and the softmax policy $p_i = e^{\theta_i}/(e^{\theta_1} + e^{\theta_2})$. Compute $\nabla J$ and describe the dynamics of gradient ascent.
{{< /thm >}}

{{< details summary="Solution" >}}
$J = p_1r_1 + p_2r_2$ and $\nabla J = (r_1 - r_2)p_1(1 - p_1)(1, -1)$. Gradient ascent increases $\theta_1 - \theta_2$ when $r_1 > r_2$, so $p_1 \to 1$; but the step shrinks with $p_1(1 - p_1)$, so convergence is slow near both ends — fast escape from a bad action is not guaranteed if the good action starts with tiny probability.

{{< marginnote >}}$\nabla J$ for the softmax bandit, minus $(r_1 - r_2)p_1(1 - p_1)(1, -1)$.{{< /marginnote >}}

```js
await show`With[{p1 = Exp[t1]/(Exp[t1] + Exp[t2])}, Simplify[D[p1 Subscript[r, 1] + (1 - p1) Subscript[r, 2], {{t1, t2}}] - (Subscript[r, 1] - Subscript[r, 2]) p1 (1 - p1) {1, -1}]]`
```

$$
\nabla J - (r_1 - r_2)p_1(1 - p_1)(1, -1) =
\{0,0\}
$$
{{< /details >}}

{{< thm kind="exercise" label="ex:pg-aliased-random" >}}
In {{< xref "ex:pg-aliased" "full" >}}, fix $\theta_1 = \tfrac12$. Which $\theta_2$ is optimal? Is there an optimal deterministic policy for the aliased states?
{{< /thm >}}

{{< details summary="Solution" >}}
$J(\tfrac12, \theta_2) = \tfrac12(1 - \theta_2) + \tfrac12\theta_2 = \tfrac12$ for every $\theta_2$: with the first step randomized, every choice in the aliased states is equally good, deterministic or not. With $\theta_1$ free, the optima $(1, 0)$ and $(0, 1)$ are deterministic, because the first step tells the agent which aliased state it is in. Randomization becomes strictly necessary when the agent cannot condition on such information, as in the short corridor of {{< xref "ex:pg-corridor" "full" >}} or the aliased grid world of David Silver's course, where a deterministic policy gets stuck forever from some start states.
{{< /details >}}
