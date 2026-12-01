---
title: "Policy Gradient Methods"
linkTitle: "Policy Gradient"
weight: 50
label: "ch:pg"
---

{{< newthought "Every control method so far" />}}, up to the Sarsa($\lambda$) of {{< xref "ch:traces" "full" >}}, has been built on action values: learn $Q$, then act greedily or $\varepsilon$-greedily with respect to it, so that the policy exists only as a by-product of the value estimates. This chapter turns the construction around. The policy itself becomes the object of learning, a differentiable function $\pi(a \mid s, \boldsymbol{\theta}) \doteq \Pr\{A_t = a \mid S_t = s, \boldsymbol{\theta}_t = \boldsymbol{\theta}\}$ of a parameter $\boldsymbol{\theta} \in \mathbb{R}^{d'}$, and it is improved by **stochastic gradient ascent**{{< index "policy gradient method" >}} on a scalar performance measure $J(\boldsymbol{\theta})$:

$$
\boldsymbol{\theta}_{t+1} = \boldsymbol{\theta}_t + \alpha\,\widehat{\nabla J(\boldsymbol{\theta}_t)}, \qquad
\mathbb{E}\bigl[\widehat{\nabla J(\boldsymbol{\theta}_t)}\bigr] \propto \nabla J(\boldsymbol{\theta}_t). \label{eq:pg-ascent}
$$

A value function may still be learned, with weights $\mathbf{w} \in \mathbb{R}^d$ as in $\hat v(s, \mathbf{w})$, but it is used to *train* the policy, not to select actions. Methods that learn both are **actor–critic**{{< index "actor–critic" >}} methods: the policy is the actor, the value function the critic. The single-state version of everything below already appeared as the gradient bandit algorithm of {{< xref "ch:bandits" "full" >}}; the new difficulty is that in an MDP the parameter changes not only which actions are taken but also which states are visited, and the policy gradient theorem is precisely the statement that this second effect need not be differentiated.

## Parameterized Policies and Why We Want Them {#sec:pg-param}

For a finite action set the standard choice is the **soft-max in action preferences**{{< index "soft-max in action preferences" >}}: a numerical preference $h(s, a, \boldsymbol{\theta}) \in \mathbb{R}$ for each pair, turned into probabilities by

$$
\pi(a \mid s, \boldsymbol{\theta}) \doteq \frac{e^{h(s, a, \boldsymbol{\theta})}}{\sum_b e^{h(s, b, \boldsymbol{\theta})}}, \qquad
h(s, a, \boldsymbol{\theta}) = \boldsymbol{\theta}^\top \mathbf{x}(s, a), \label{eq:pg-softmax}
$$

where the linear preference on the right, with features $\mathbf{x}(s, a) \in \mathbb{R}^{d'}$ built as in {{< xref "ch:vfa" "full" >}}, is one option among many (a deep network computing $h$ is another). Four reasons favor this kind of parameterization over $\varepsilon$-greedy selection on $\hat q$.

1. **It can become deterministic.** An $\varepsilon$-greedy policy keeps probability $\varepsilon/\lvert\mathcal{A}\rvert$ on every action forever. A soft-max over *action values* does not help either: the values converge to finite numbers $q_\pi(s,a)$, which fix non-degenerate probabilities, unless a temperature is annealed on a schedule nobody knows how to choose. Preferences are not estimates of anything; if the optimal policy is deterministic, gradient ascent drives the preference of the best action without bound.
2. **It can represent stochastic optimal policies.** With function approximation, states that look alike must be treated alike, and the best policy among those the features allow may be genuinely stochastic, as in the example below (and as in bluffing in poker).
3. **The policy may be the simpler object.** In some problems (Tetris is the book’s example) a good policy is easier to represent than an accurate value function.
4. **Prior knowledge** about the form of a good policy enters naturally through the parameterization, which is often the decisive practical reason.

There is also a theoretical reason. Under $\varepsilon$-greedy selection an arbitrarily small change in the estimates can flip the greedy action and change the policy discontinuously, which is at the root of the convergence difficulties of control with approximation ({{< xref "ch:control-approx" "full" >}}, {{< xref "ch:offpolicy-approx" "full" >}}). Here $\boldsymbol{\theta} \mapsto \pi(\cdot \mid s, \boldsymbol{\theta})$ is smooth, so $J$ is a smooth function of $\boldsymbol{\theta}$ and the whole toolbox of stochastic gradient methods applies.

{{< example note="Short Corridor with Switched Actions" label="ex:pg-corridor" >}}
Three non-terminal states in a row, then the goal; reward $-1$ per step. In the first and third states the actions *right* and *left* do what they say (left in the first state bumps into the wall and stays); in the second state they are **swapped**. The features are $\mathbf{x}(s, \text{right}) = (1, 0)^\top$ and $\mathbf{x}(s, \text{left}) = (0, 1)^\top$ for every $s$, so the agent cannot tell the states apart and every policy it can represent chooses right with the same probability $p$ everywhere.
{{< /example >}}

Because $\hat q(s, a, \mathbf{w}) = \mathbf{w}^\top\mathbf{x}(s, a)$ does not depend on $s$, an $\varepsilon$-greedy agent has only two policies: right with probability $1 - \varepsilon/2$ in every state, or left with that probability. The soft-max policy can choose any $p \in (0, 1)$. The value of the start state as a function of $p$ follows from the Bellman equations of the three states,

$$
\begin{aligned}
v_1 &= -1 + p\,v_2 + (1 - p)\,v_1, \\
v_2 &= -1 + p\,v_1 + (1 - p)\,v_3, \\
v_3 &= -1 + (1 - p)\,v_2,
\end{aligned}
$$

where the swapped middle state sends *right* back to state 1, and $J(p) = v_1$. This is Exercise 13.1 of the book.{{< cite "sutton2018" >}}

{{< marginnote >}}The three Bellman equations of the corridor, solved for a symbolic right-probability $p$.{{< /marginnote >}}

```js
const corridorSol = await show`Solve[{Subscript[v, 1] == -1 + p Subscript[v, 2] + (1 - p) Subscript[v, 1], Subscript[v, 2] == -1 + p Subscript[v, 1] + (1 - p) Subscript[v, 3], Subscript[v, 3] == -1 + (1 - p) Subscript[v, 2]}, {Subscript[v, 1], Subscript[v, 2], Subscript[v, 3]}]`
```

$$
(v_1, v_2, v_3) = \left\{\left\{v_1\to -\frac{2 (-2+p)}{(-1+p) p},v_2\to -\frac{-3+p}{(-1+p) p},v_3\to -\frac{3}{p}\right\}\right\}
$$

{{< marginnote >}}The performance is the value of the start state, $J(p) = v_1$.{{< /marginnote >}}

```js
const corridorJ = await show`Simplify[Subscript[v, 1] /. First[${corridorSol}]]`
```

$$
J(p) = -\frac{2 (-2+p)}{(-1+p) p}
$$

{{< marginnote >}}The root of $J'(p) = 0$ in $(0,1)$: the optimal probability of choosing right is irrational.{{< /marginnote >}}

```js
const corridorPs = await show`p /. First[Solve[D[${corridorJ}, p] == 0 && 0 < p < 1, p]]`
```

$$
p^* = 2-\sqrt{2}
$$

{{< marginnote >}}The best performance any policy can reach with these features.{{< /marginnote >}}

```js
const corridorJs = await show`FullSimplify[${corridorJ} /. p -> ${corridorPs}]`
```

$$
J(p^*) = -6-4 \sqrt{2}
$$

{{< marginnote >}}The same two numbers, numerically.{{< /marginnote >}}

```js
await show`N[{${corridorPs}, ${corridorJs}}]`
```

$$
\bigl(p^*,\ J(p^*)\bigr) \approx \{0.585786,-11.6569\}
$$

So $J(p) = -2(2 - p)/\bigl(p(1 - p)\bigr)$, which tends to $-\infty$ at both ends: with $p \to 0$ the agent never leaves the first state, with $p \to 1$ it bounces forever between the first two. The optimum $p^* = 2 - \sqrt{2} \approx 0.586$ gives $J(p^*) = -6 - 4\sqrt{2} \approx -11.66$, against $-44.2$ and $-82.1$ for the two $\varepsilon$-greedy policies with $\varepsilon = 0.1$ ({{< xref "fig:pg-corridor" "full" >}}). No method that acts (nearly) greedily on these features can get anywhere near it.

{{< fig src="images/reinforcement-learning/pg-corridor.svg" label="fig:pg-corridor" alt="The value of the start state of the short corridor as a function of the probability p of choosing right: a concave curve tending to minus infinity at p = 0 and p = 1, with its maximum about -11.66 at p = 2 - sqrt 2, and the two epsilon-greedy policies marked at p = 0.05 (about -82) and p = 0.95 (about -44)" short="Value of the start state of the short corridor" >}}The exact performance $J(p) = -2(2-p)/\bigl(p(1-p)\bigr)$ of the short corridor with switched actions. The best stochastic policy, at $p^* = 2 - \sqrt{2}$, is about four times better than the better of the two policies available to an $\varepsilon$-greedy action-value method ($\varepsilon = 0.1$).{{< /fig >}}

## The Policy Gradient Theorem {#sec:pg-theorem}

In the episodic case performance is the value of the start state,{{< sidenote >}}Assuming one fixed start state $s_0$ loses no generality: a random start is a fixed dummy state with a single action whose transition draws the real start state.{{< /sidenote >}}

$$
J(\boldsymbol{\theta}) \doteq v_{\pi_{\boldsymbol{\theta}}}(s_0). \label{eq:pg-J}
$$

The difficulty is visible in the definition. Changing $\boldsymbol{\theta}$ changes the action probabilities in each state, whose effect on reward we can compute from the parameterization, and it changes the distribution of states visited, whose effect depends on the unknown dynamics. The theorem says that the gradient can be written without differentiating the state distribution. We prove it for a discount rate $\gamma \in [0, 1]$, which costs nothing and produces the $\gamma^t$ factors of the algorithms directly (the book proves the case $\gamma = 1$ and leaves the general one as its Exercise 13.2). Define the **discounted expected number of visits**{{< index "expected visits" >}} to $s$ in an episode from $s_0$,

$$
\eta(s) \doteq \sum_{k=0}^\infty \gamma^k \Pr\{S_k = s \mid S_0 = s_0\}
= \mathbb{E}_\pi\Bigl[\sum_{t=0}^{T-1}\gamma^t\,\mathbb{1}\{S_t = s\}\Bigr], \label{eq:pg-eta}
$$

where the event $S_k = s$ includes "not yet terminated". For $\gamma = 1$ this is the expected number of visits, and normalizing it gives the **on-policy distribution**{{< index "on-policy distribution" >}} $\mu(s) = \eta(s)/\sum_{s'}\eta(s')$ of {{< xref "ch:vfa" "full" >}}.

{{< theorem note="Policy Gradient Theorem, Episodic Case" label="thm:pg-theorem" >}}
Let the MDP be finite and episodic, let $\pi(a \mid s, \boldsymbol{\theta})$ be differentiable in $\boldsymbol{\theta}$, and suppose every episode terminates with probability one from every state, for every $\boldsymbol{\theta}$. Then

$$
\begin{aligned}
\nabla J(\boldsymbol{\theta}) &= \sum_s \eta(s) \sum_a q_\pi(s, a)\,\nabla\pi(a \mid s, \boldsymbol{\theta}) \\
&\propto \sum_s \mu(s) \sum_a q_\pi(s, a)\,\nabla\pi(a \mid s, \boldsymbol{\theta}), \label{eq:pg-theorem}
\end{aligned}
$$

where $\pi = \pi_{\boldsymbol{\theta}}$ and, for $\gamma = 1$, the constant of proportionality $\sum_s \eta(s)$ is the expected length of an episode.
{{< /theorem >}}

{{< proof >}}
Write $\mathbf{P}_\pi$ for the transition matrix among non-terminal states, $\mathbf{P}_\pi(s, s') = \sum_a \pi(a \mid s)\,p(s' \mid s, a)$, which is substochastic because rows lose the probability of terminating. Under the termination assumption $(\mathbf{I} - \gamma\mathbf{P}_\pi)^{-1} = \sum_{k \ge 0}(\gamma\mathbf{P}_\pi)^k$ exists even for $\gamma = 1$ (see {{< xref "sec:toolkit-markov" "full" >}}), and $\mathbf{v}_\pi = (\mathbf{I} - \gamma\mathbf{P}_\pi)^{-1}\mathbf{r}_\pi$ is a rational function of the action probabilities, hence differentiable in $\boldsymbol{\theta}$. Gradients are with respect to $\boldsymbol{\theta}$ throughout; they are column vectors, and in matrix equations each state contributes a row $\nabla v_\pi(s)^\top$.

*Step 1 (product rule).* From $v_\pi(s) = \sum_a \pi(a \mid s)\,q_\pi(s, a)$,

$$
\nabla v_\pi(s) = \sum_a \nabla\pi(a \mid s)\,q_\pi(s, a) + \sum_a \pi(a \mid s)\,\nabla q_\pi(s, a).
$$

*Step 2 (only $v_\pi$ depends on $\boldsymbol{\theta}$ inside $q_\pi$).* Since $q_\pi(s, a) = \sum_{s', r} p(s', r \mid s, a)\bigl[r + \gamma v_\pi(s')\bigr]$ and neither the rewards nor the dynamics depend on $\boldsymbol{\theta}$, $\nabla q_\pi(s, a) = \gamma\sum_{s'} p(s' \mid s, a)\,\nabla v_\pi(s')$. Writing $\mathbf{g}(s) \doteq \sum_a q_\pi(s, a)\nabla\pi(a \mid s)$,

$$
\nabla v_\pi(s) = \mathbf{g}(s) + \gamma\sum_{s'}\mathbf{P}_\pi(s, s')\,\nabla v_\pi(s'),
$$

a Bellman equation for the gradient, with $\mathbf{g}$ in the role of the reward.

*Step 3 (solve it).* Stacking rows, $\nabla\mathbf{v}_\pi = \mathbf{g} + \gamma\mathbf{P}_\pi\nabla\mathbf{v}_\pi$, so

$$
\nabla\mathbf{v}_\pi = (\mathbf{I} - \gamma\mathbf{P}_\pi)^{-1}\mathbf{g} = \sum_{k=0}^\infty \gamma^k\mathbf{P}_\pi^k\,\mathbf{g}.
$$

The Neumann series is the book’s "repeated unrolling". Its row $s_0$ has entries $\sum_k \gamma^k\mathbf{P}_\pi^k(s_0, s) = \sum_k \gamma^k\Pr\{S_k = s \mid S_0 = s_0\} = \eta(s)$, which gives the equality in {{< eqref "eq:pg-theorem" >}}. Dividing and multiplying by $\sum_s \eta(s)$ gives the proportionality. For $\gamma = 1$, $\sum_s \eta(s) = \sum_k \Pr\{T > k\} = \mathbb{E}[T]$.
{{< /proof >}}

The derivative of the state distribution has disappeared: it is absorbed by the recursion of Step 2, because the effect of $\boldsymbol{\theta}$ on later states is again an effect of $\boldsymbol{\theta}$ on later *actions*, which the recursion counts where it happens. Two remarks on the constant. First, any positive constant can be absorbed into $\alpha$, so "proportional" is all that stochastic gradient ascent needs. Second, for $\gamma < 1$ the weights $\eta(s)$ are *discounted* visit counts, so late states count less; we return to this in {{< xref "ex:pg-discount" "full" >}}.

### In Wolfram Language {#sec:pg-wl-theorem}

The theorem can be checked exactly on a small MDP where nothing is hidden. Take two non-terminal states $s_0, s_1$, each with two actions and a logistic policy $\pi(a_1 \mid s_i) = 1/(1 + e^{-\theta_i})$. In $s_0$, $a_1$ moves to $s_1$ with reward $r_1$ and $a_2$ terminates with $r_2$; in $s_1$, $a_1$ terminates with $r_3$ and $a_2$ returns to $s_0$ with $r_4$, so $s_0$ may be visited many times. We compute $J(\boldsymbol{\theta}) = v_\pi(s_0)$ by solving the Bellman equations, differentiate it symbolically, and compare with the right-hand side of {{< eqref "eq:pg-theorem" >}} ($\gamma = 1$).

{{< marginnote >}}The policy as a table, a row per state: $\pi(a_1 \mid s_i) = 1/(1 + e^{-\theta_i})$ and $\pi(a_2 \mid s_i) = 1/(1 + e^{\theta_i})$.{{< /marginnote >}}

```js
const pgPi = await show`{{1/(1 + Exp[-Subscript[\[Theta], 0]]), 1/(1 + Exp[Subscript[\[Theta], 0]])}, {1/(1 + Exp[-Subscript[\[Theta], 1]]), 1/(1 + Exp[Subscript[\[Theta], 1]])}}`
```

$$
\bigl(\pi(a_j \mid s_i)\bigr)_{i,j} = \left(
\begin{array}{cc}
 \frac{1}{1+e^{-\theta _0}} & \frac{1}{1+e^{\theta _0}} \\
 \frac{1}{1+e^{-\theta _1}} & \frac{1}{1+e^{\theta _1}} \\
\end{array}
\right)
$$

{{< marginnote >}}Transitions among the non-terminal states: $a_1$ in $s_0$ leads to $s_1$, $a_2$ in $s_1$ back to $s_0$, every other action terminates.{{< /marginnote >}}

```js
const pgP = await show`{{0, ${pgPi}[[1, 1]]}, {${pgPi}[[2, 2]], 0}}`
```

$$
\mathbf{P}_\pi = \left(
\begin{array}{cc}
 0 & \frac{1}{1+e^{-\theta _0}} \\
 \frac{1}{1+e^{\theta _1}} & 0 \\
\end{array}
\right)
$$

{{< marginnote >}}The expected immediate reward in each state, $r_\pi(s) = \sum_a \pi(a \mid s)\,r(s, a)$.{{< /marginnote >}}

```js
const pgR = await show`Simplify[{${pgPi}[[1]] . {Subscript[r, 1], Subscript[r, 2]}, ${pgPi}[[2]] . {Subscript[r, 3], Subscript[r, 4]}}]`
```

$$
\mathbf{r}_\pi = \left\{\frac{e^{\theta _0} r_1+r_2}{1+e^{\theta _0}},\frac{e^{\theta _1} r_3+r_4}{1+e^{\theta _1}}\right\}
$$

{{< marginnote >}}The first entry of $\mathbf{v}_\pi = (\mathbf{I} - \mathbf{P}_\pi)^{-1}\mathbf{r}_\pi$ is the performance $J(\boldsymbol{\theta})$.{{< /marginnote >}}

```js
const pgJ = await show`Simplify[First[Inverse[IdentityMatrix[2] - ${pgP}] . ${pgR}]]`
```

$$
J(\boldsymbol{\theta}) = v_\pi(s_0) = \frac{e^{\theta _0} \left(1+e^{\theta _1}\right) r_1+\left(1+e^{\theta _1}\right) r_2+e^{\theta _0} \left(e^{\theta _1} r_3+r_4\right)}{1+e^{\theta _1}+e^{\theta _0+\theta _1}}
$$

{{< marginnote >}}The second entry, the value of $s_1$, enters the action value of $a_1$ in $s_0$.{{< /marginnote >}}

```js
const pgV1 = await show`Simplify[Last[Inverse[IdentityMatrix[2] - ${pgP}] . ${pgR}]]`
```

$$
v_\pi(s_1) = \frac{e^{\theta _0} r_1+r_2+\left(1+e^{\theta _0}\right) \left(e^{\theta _1} r_3+r_4\right)}{1+e^{\theta _1}+e^{\theta _0+\theta _1}}
$$

{{< marginnote >}}Expected visits $\eta^\top = \mathbf{e}_{s_0}^\top(\mathbf{I} - \mathbf{P}_\pi)^{-1}$. Visits to $s_0$ exceed one because of the loop through $s_1$.{{< /marginnote >}}

```js
const pgEta = await show`Simplify[Together[{1, 0} . Inverse[IdentityMatrix[2] - ${pgP}]]]`
```

$$
\bigl(\eta(s_0), \eta(s_1)\bigr) = \left\{\frac{\left(1+e^{\theta _0}\right) \left(1+e^{\theta _1}\right)}{1+e^{\theta _1}+e^{\theta _0+\theta _1}},\frac{e^{\theta _0} \left(1+e^{\theta _1}\right)}{1+e^{\theta _1}+e^{\theta _0+\theta _1}}\right\}
$$

{{< marginnote >}}Action values from the state values $v = (v_\pi(s_0), v_\pi(s_1))$: the reward, plus the value of the next state when the action does not terminate.{{< /marginnote >}}

```js
const pgQ = await show`Function[v, {{Subscript[r, 1] + v[[2]], Subscript[r, 2]}, {Subscript[r, 3], Subscript[r, 4] + v[[1]]}}]`
```

$$
q_\pi = v\mapsto \left(
\begin{array}{cc}
 r_1+v[[2]] & r_2 \\
 r_3 & r_4+v[[1]] \\
\end{array}
\right)
$$

{{< marginnote >}}Differentiate $J$ directly and subtract $\sum_s \eta(s)\sum_a q_\pi(s,a)\nabla\pi(a \mid s)$: the difference vanishes identically in $\theta_0, \theta_1, r_1, \dots, r_4$.{{< /marginnote >}}

```js
await show`Simplify[D[${pgJ}, {{Subscript[\[Theta], 0], Subscript[\[Theta], 1]}}] - Sum[${pgEta}[[s]] Sum[${pgQ}[{${pgJ}, ${pgV1}}][[s, a]] D[${pgPi}[[s, a]], {{Subscript[\[Theta], 0], Subscript[\[Theta], 1]}}], {a, 2}], {s, 2}]]`
```

$$
\nabla J(\boldsymbol{\theta}) - \sum_s \eta(s)\sum_a q_\pi(s,a)\nabla\pi(a \mid s, \boldsymbol{\theta}) = \{0,0\}
$$

## REINFORCE: Monte Carlo Policy Gradient {#sec:pg-reinforce}

The right-hand side of {{< eqref "eq:pg-theorem" >}} is an expectation over the states visited by $\pi$, which is what makes it estimable by following $\pi$. One could stop at the **all-actions**{{< index "all-actions method" >}} form, $\boldsymbol{\theta} \leftarrow \boldsymbol{\theta} + \alpha\sum_a \hat q(S_t, a, \mathbf{w})\nabla\pi(a \mid S_t, \boldsymbol{\theta})$, which needs a learned $\hat q$. REINFORCE{{< cite "williams1992" >}} instead samples the action too, and the device that makes the sum over actions an expectation is the **log-derivative trick**{{< index "log-derivative trick" >}} ({{< xref "sec:toolkit-score" "full" >}}): $\nabla\pi = \pi\,\nabla\ln\pi$.

{{< corollary note="The Gradient as an Expectation over Episodes" label="cor:pg-reinforce" >}}
Under the assumptions of {{< xref "thm:pg-theorem" "full" >}},

$$
\nabla J(\boldsymbol{\theta}) = \mathbb{E}_\pi\Bigl[\sum_{t=0}^{T-1}\gamma^t\,G_t\,\nabla\ln\pi(A_t \mid S_t, \boldsymbol{\theta})\Bigr]. \label{eq:pg-reinforce-expectation}
$$
{{< /corollary >}}

{{< proof >}}
By {{< eqref "eq:pg-eta" >}}, a sum $\sum_s \eta(s) f(s)$ equals $\mathbb{E}_\pi\bigl[\sum_t \gamma^t f(S_t)\bigr]$. Apply this to $f(s) = \sum_a q_\pi(s, a)\nabla\pi(a \mid s) = \sum_a \pi(a \mid s)\,q_\pi(s, a)\nabla\ln\pi(a \mid s)$, a conditional expectation over $A_t \sim \pi(\cdot \mid S_t)$, so that $\nabla J = \mathbb{E}_\pi\bigl[\sum_t \gamma^t q_\pi(S_t, A_t)\nabla\ln\pi(A_t \mid S_t)\bigr]$. Finally, by the Markov property $\mathbb{E}_\pi[G_t \mid S_0, A_0, \dots, S_t, A_t] = q_\pi(S_t, A_t)$, and $\nabla\ln\pi(A_t \mid S_t)$ is known given that history, so the law of total expectation lets us replace $q_\pi(S_t, A_t)$ by $G_t$.
{{< /proof >}}

The vector $\nabla\ln\pi(A_t \mid S_t, \boldsymbol{\theta}) = \nabla\pi(A_t \mid S_t, \boldsymbol{\theta})/\pi(A_t \mid S_t, \boldsymbol{\theta})$ is the **eligibility vector**{{< index "eligibility vector" >}} (statisticians call it the *score*). It is the only place where the parameterization enters. The update moves $\boldsymbol{\theta}$ in the direction that most increases the probability of repeating $A_t$ in $S_t$, in proportion to the return, and *inversely* proportional to the probability of the action: without the division, frequently chosen actions would win simply because they are updated more often.

{{< thm kind="algorithm" note="REINFORCE: Monte Carlo Policy Gradient (episodic)" label="alg:pg-reinforce" >}}
**Input:** a differentiable policy parameterization $\pi(a \mid s, \boldsymbol{\theta})$. **Parameter:** step size $\alpha > 0$. **Initialize** $\boldsymbol{\theta} \in \mathbb{R}^{d'}$ (e.g., to $\mathbf{0}$).

Loop for each episode:

1. Generate $S_0, A_0, R_1, \dots, S_{T-1}, A_{T-1}, R_T$ following $\pi(\cdot \mid \cdot, \boldsymbol{\theta})$.
2. For $t = 0, 1, \dots, T-1$:
   1. $G \leftarrow \sum_{k=t+1}^{T}\gamma^{k-t-1}R_k$ $\quad(= G_t)$
   2. $\boldsymbol{\theta} \leftarrow \boldsymbol{\theta} + \alpha\,\gamma^t\,G\,\nabla\ln\pi(A_t \mid S_t, \boldsymbol{\theta})$
{{< /thm >}}

Summed over an episode, and with $\boldsymbol{\theta}$ held fixed during it, the increments have expectation exactly $\alpha\nabla J(\boldsymbol{\theta})$ by {{< xref "cor:pg-reinforce" "full" >}}. REINFORCE is therefore a genuine stochastic gradient method: for small $\alpha$ the expected performance improves, and with step sizes satisfying the conditions of {{< xref "thm:toolkit-robbins-monro" "full" >}} (and bounded variance) it converges to a stationary point of $J$. Two details of the estimator deserve attention. It uses $G_t$, the return *after* $t$, rather than the whole $G_0$: rewards earned before $A_t$ cannot depend on it, and indeed $\mathbb{E}[R_k\nabla\ln\pi(A_t \mid S_t)] = 0$ for $k \le t$ by the argument of {{< xref "prop:pg-baseline" "full" >}}, so dropping them removes noise without bias. And as a Monte Carlo method it waits until the end of the episode, and its variance can be large, which is the theme of the rest of the chapter.

For the soft-max with linear preferences {{< eqref "eq:pg-softmax" >}} the eligibility vector has a simple form (the book’s Exercise 13.3):

$$
\nabla\ln\pi(a \mid s, \boldsymbol{\theta}) = \mathbf{x}(s, a) - \sum_b \pi(b \mid s, \boldsymbol{\theta})\,\mathbf{x}(s, b), \label{eq:pg-softmax-elig}
$$

the feature vector of the chosen action minus its average under the policy. It follows from $\ln\pi(a \mid s) = \boldsymbol{\theta}^\top\mathbf{x}(s, a) - \ln\sum_b e^{\boldsymbol{\theta}^\top\mathbf{x}(s, b)}$ by differentiating the log-sum-exp.

{{< marginnote >}}Three actions with symbolic feature vectors $\mathbf{x}_b \in \mathbb{R}^2$, one per row.{{< /marginnote >}}

```js
const softFeats = await show`Table[{Subscript[x, b, 1], Subscript[x, b, 2]}, {b, 3}]`
```

$$
\mathbf{X} = \left(
\begin{array}{cc}
 x_{1,1} & x_{1,2} \\
 x_{2,1} & x_{2,2} \\
 x_{3,1} & x_{3,2} \\
\end{array}
\right)
$$

{{< marginnote >}}The parameter vector $\boldsymbol{\theta} \in \mathbb{R}^2$.{{< /marginnote >}}

```js
const softTh = await show`{Subscript[\[Theta], 1], Subscript[\[Theta], 2]}`
```

$$
\boldsymbol{\theta} = \left\{\theta _1,\theta _2\right\}
$$

{{< marginnote >}}The soft-max in linear preferences, as a function of the parameter, the matrix $X$ of features (a row per action) and the action.{{< /marginnote >}}

```js
const softPi = await show`Function[{\[Theta], X, a}, Exp[\[Theta] . X[[a]]]/Sum[Exp[\[Theta] . X[[b]]], {b, 3}]]`
```

$$
\pi = \{\theta ,X,a\}\mapsto \frac{\exp (\theta .X[[a]])}{\sum _b^3 \exp (\theta .X[[b]])}
$$

{{< marginnote >}}The gradient of $\ln\pi(a_1)$ minus the right-hand side of the eligibility formula.{{< /marginnote >}}

```js
await show`Simplify[D[Log[${softPi}[${softTh}, ${softFeats}, 1]], {${softTh}}] - (${softFeats}[[1]] - Sum[${softPi}[${softTh}, ${softFeats}, b] ${softFeats}[[b]], {b, 3}])]`
```

$$
\nabla\ln\pi(a_1 \mid s, \boldsymbol{\theta}) - \Bigl(\mathbf{x}_1 - \sum_b \pi(b \mid s, \boldsymbol{\theta})\,\mathbf{x}_b\Bigr) = \{0,0\}
$$

## Baselines {#sec:pg-baseline}

Any function of the state can be subtracted from the action values without changing the gradient:

$$
\nabla J(\boldsymbol{\theta}) \propto \sum_s \mu(s)\sum_a \bigl(q_\pi(s, a) - b(s)\bigr)\nabla\pi(a \mid s, \boldsymbol{\theta}). \label{eq:pg-baseline-theorem}
$$

{{< proposition note="Baselines Do Not Bias the Gradient" label="prop:pg-baseline" >}}
Let $b(s)$ be any function of the state, or a random variable that is conditionally independent of $A_t$ given $S_t$. Then $\mathbb{E}_\pi\bigl[b(S_t)\,\nabla\ln\pi(A_t \mid S_t, \boldsymbol{\theta}) \mid S_t = s\bigr] = \mathbf{0}$, for discrete and for continuous actions.
{{< /proposition >}}

{{< proof >}}
For discrete actions, $\sum_a \pi(a \mid s)\,b(s)\,\nabla\ln\pi(a \mid s) = b(s)\,\nabla\sum_a \pi(a \mid s) = b(s)\,\nabla 1 = \mathbf{0}$. For a density, the same computation with $\int \nabla\pi(a \mid s)\,da = \nabla\int\pi(a \mid s)\,da = \mathbf{0}$, where differentiation under the integral is justified for the smooth families used in practice (dominated convergence). For a random $b$, condition on it first.
{{< /proof >}}

The score has mean zero; that is the entire content of the proposition, and it is checked below for a three-action soft-max and for a Gaussian. The baseline leaves the mean of the update unchanged and can change its variance a great deal. The resulting update,

$$
\boldsymbol{\theta}_{t+1} \doteq \boldsymbol{\theta}_t + \alpha\,\gamma^t\bigl(G_t - b(S_t)\bigr)\nabla\ln\pi(A_t \mid S_t, \boldsymbol{\theta}_t), \label{eq:pg-reinforce-baseline}
$$

with a learned $b(S_t) = \hat v(S_t, \mathbf{w})$, gives the following algorithm. The value step size is easy to set (for linear $\hat v$ the rules of thumb of {{< xref "ch:vfa" "full" >}} apply); the policy step size depends on the scale of the rewards and of the parameterization and is harder.

{{< thm kind="algorithm" note="REINFORCE with Baseline (episodic)" label="alg:pg-reinforce-baseline" >}}
**Input:** differentiable $\pi(a \mid s, \boldsymbol{\theta})$ and $\hat v(s, \mathbf{w})$. **Parameters:** step sizes $\alpha^{\boldsymbol{\theta}} > 0$, $\alpha^{\mathbf{w}} > 0$. **Initialize** $\boldsymbol{\theta} \in \mathbb{R}^{d'}$, $\mathbf{w} \in \mathbb{R}^d$.

Loop for each episode:

1. Generate $S_0, A_0, R_1, \dots, S_{T-1}, A_{T-1}, R_T$ following $\pi(\cdot \mid \cdot, \boldsymbol{\theta})$.
2. For $t = 0, 1, \dots, T-1$:
   1. $G \leftarrow \sum_{k=t+1}^{T}\gamma^{k-t-1}R_k$
   2. $\delta \leftarrow G - \hat v(S_t, \mathbf{w})$
   3. $\mathbf{w} \leftarrow \mathbf{w} + \alpha^{\mathbf{w}}\,\delta\,\nabla\hat v(S_t, \mathbf{w})$
   4. $\boldsymbol{\theta} \leftarrow \boldsymbol{\theta} + \alpha^{\boldsymbol{\theta}}\,\gamma^t\,\delta\,\nabla\ln\pi(A_t \mid S_t, \boldsymbol{\theta})$
{{< /thm >}}

**Which baseline is best?** Consider a single step with score $\mathbf{g} = \nabla\ln\pi(A \mid s)$ and return $G$. Because the mean of $(G - b)\mathbf{g}$ does not depend on $b$, minimizing the total variance (the trace of the covariance) is the same as minimizing $\mathbb{E}\lVert(G - b)\mathbf{g}\rVert^2 = \mathbb{E}[G^2\lVert\mathbf{g}\rVert^2] - 2b\,\mathbb{E}[G\lVert\mathbf{g}\rVert^2] + b^2\,\mathbb{E}\lVert\mathbf{g}\rVert^2$, a parabola in $b$ with minimum at

$$
b^*(s) = \frac{\mathbb{E}\bigl[G\,\lVert\nabla\ln\pi(A \mid s)\rVert^2 \mid S = s\bigr]}{\mathbb{E}\bigl[\lVert\nabla\ln\pi(A \mid s)\rVert^2 \mid S = s\bigr]}. \label{eq:pg-optimal-baseline}
$$

This is a *score-weighted* mean of the return, not the plain mean $v_\pi(s)$. The two coincide when $\lVert\mathbf{g}\rVert^2$ is uncorrelated with $G$, and $v_\pi$ is the convenient, nearly optimal choice made in practice.{{< cite "greensmith2004" >}} A two-armed bandit with logistic policy, $\pi(1) = p = 1/(1 + e^{-\theta})$, and deterministic rewards $r_1, r_2$ shows how different $b^*$ can be from the mean.

{{< marginnote >}}The logistic policy of the bandit: $p = \pi(1)$ as a function of the logit $\theta$.{{< /marginnote >}}

```js
const armP = await show`1/(1 + Exp[-\[Theta]])`
```

$$
p = \pi(1) = \frac{1}{1+e^{-\theta }}
$$

{{< marginnote >}}The score $g_a = \partial_\theta\ln\pi(a)$ of each arm.{{< /marginnote >}}

```js
const armG = await show`Simplify[{D[Log[${armP}], \[Theta]], D[Log[1 - ${armP}], \[Theta]]}]`
```

$$
(g_1, g_2) = \left\{\frac{1}{1+e^{\theta }},-\frac{e^{\theta }}{1+e^{\theta }}\right\}
$$

{{< marginnote >}}The minimizer of $\mathbb{E}[(r_A - b)^2 g_A^2]$, rewritten in terms of $p$.{{< /marginnote >}}

```js
const bOpt = await show`Assuming[0 < p < 1, FullSimplify[(b /. First[Solve[D[${armP} (Subscript[r, 1] - b)^2 ${armG}[[1]]^2 + (1 - ${armP}) (Subscript[r, 2] - b)^2 ${armG}[[2]]^2, b] == 0, b]]) /. \[Theta] -> Log[p/(1 - p)]]]`
```

$$
b^* = -\left((-1+p) r_1\right)+p r_2
$$

The optimal baseline is $b^* = (1 - p)\,r_1 + p\,r_2$: each arm’s reward is weighted by the probability of the *other* arm, the opposite of the mean $p\,r_1 + (1-p)\,r_2$. The rare arm has the larger score ($\lvert g_2\rvert = p$ versus $\lvert g_1\rvert = 1 - p$ when $p > 1/2$), so its updates are the dangerous ones, and the baseline is pulled towards its reward to tame them.

{{< marginnote >}}The gradients of the three probabilities of a soft-max sum to zero, so its score has mean zero.{{< /marginnote >}}

```js
await show`Simplify[Total[D[Exp[{t1, t2, t3}]/Total[Exp[{t1, t2, t3}]], {{t1, t2, t3}}]]]`
```

$$
\textstyle\sum_a \nabla\pi(a) = \{0,0,0\}
$$

{{< marginnote >}}The score of a Gaussian, with respect to $\mu$ and $\sigma$, has expectation zero.{{< /marginnote >}}

```js
await show`Expectation[D[Log[PDF[NormalDistribution[\[Mu], \[Sigma]], a]], {{\[Mu], \[Sigma]}}], a \[Distributed] NormalDistribution[\[Mu], \[Sigma]]]`
```

$$
\mathbb{E}\bigl[\nabla_{(\mu,\sigma)}\ln\mathcal{N}(A; \mu, \sigma^2)\bigr] = \{0,0\}
$$

## Actor–Critic Methods {#sec:pg-actor-critic}

REINFORCE with baseline learns a value function but is not an actor–critic method: its $\hat v$ only centers the return of the state being updated, it never stands in for future returns. The distinction matters, because only **bootstrapping** introduces bias and an asymptotic dependence on the quality of the function approximator, and only bootstrapping buys the variance reduction and the online, incremental character of TD learning. The **one-step actor–critic**{{< index "one-step actor–critic" >}} replaces $G_t$ by the one-step return $G_{t:t+1} = R_{t+1} + \gamma\hat v(S_{t+1}, \mathbf{w})$ and keeps $\hat v(S_t, \mathbf{w})$ as the baseline:

$$
\begin{aligned}
\boldsymbol{\theta}_{t+1} &\doteq \boldsymbol{\theta}_t + \alpha\bigl(R_{t+1} + \gamma\hat v(S_{t+1}, \mathbf{w}) - \hat v(S_t, \mathbf{w})\bigr)\nabla\ln\pi(A_t \mid S_t, \boldsymbol{\theta}_t) \\
&= \boldsymbol{\theta}_t + \alpha\,\delta_t\,\nabla\ln\pi(A_t \mid S_t, \boldsymbol{\theta}_t), \label{eq:pg-one-step-ac}
\end{aligned}
$$

with $\delta_t$ the TD error {{< eqref "eq:td-error" >}}. Why should the TD error be the right signal for the actor? Define the **advantage**{{< index "advantage function" >}} $\operatorname{adv}_\pi(s, a) \doteq q_\pi(s, a) - v_\pi(s)$, the amount by which taking $a$ and then following $\pi$ beats following $\pi$ from the start. By {{< eqref "eq:pg-baseline-theorem" >}} with $b = v_\pi$, the policy gradient is $\sum_s\eta(s)\sum_a \pi(a \mid s)\operatorname{adv}_\pi(s, a)\nabla\ln\pi(a \mid s)$. And if the critic were exact, $\hat v = v_\pi$,

$$
\begin{aligned}
\mathbb{E}_\pi[\delta_t \mid S_t = s, A_t = a] &= \sum_{s', r}p(s', r \mid s, a)\bigl[r + \gamma v_\pi(s')\bigr] - v_\pi(s) \\
&= q_\pi(s, a) - v_\pi(s) = \operatorname{adv}_\pi(s, a),
\end{aligned}
$$

so $\delta_t$ is an unbiased one-sample estimate of the advantage of the action just taken. With an imperfect critic the update is biased, but only through the bootstrapped term: $-\hat v(S_t)$ is a baseline and harmless by {{< xref "prop:pg-baseline" "full" >}}, whereas $\gamma\hat v(S_{t+1})$ replaces $\gamma v_\pi(S_{t+1})$ and its error leaks into the gradient. This is the bias–variance trade of {{< xref "ch:td" "full" >}} again, now for the actor.

{{< thm kind="algorithm" note="One-step Actor–Critic (episodic)" label="alg:pg-actor-critic" >}}
**Input:** differentiable $\pi(a \mid s, \boldsymbol{\theta})$ and $\hat v(s, \mathbf{w})$. **Parameters:** step sizes $\alpha^{\boldsymbol{\theta}} > 0$, $\alpha^{\mathbf{w}} > 0$. **Initialize** $\boldsymbol{\theta} \in \mathbb{R}^{d'}$, $\mathbf{w} \in \mathbb{R}^d$.

Loop for each episode:

1. Initialize $S$ (first state of the episode); $I \leftarrow 1$.
2. Loop while $S$ is not terminal:
   1. $A \sim \pi(\cdot \mid S, \boldsymbol{\theta})$; take action $A$, observe $S'$, $R$.
   2. $\delta \leftarrow R + \gamma\hat v(S', \mathbf{w}) - \hat v(S, \mathbf{w})$ $\quad$ (with $\hat v(S', \mathbf{w}) \doteq 0$ if $S'$ is terminal)
   3. $\mathbf{w} \leftarrow \mathbf{w} + \alpha^{\mathbf{w}}\,\delta\,\nabla\hat v(S, \mathbf{w})$
   4. $\boldsymbol{\theta} \leftarrow \boldsymbol{\theta} + \alpha^{\boldsymbol{\theta}}\,I\,\delta\,\nabla\ln\pi(A \mid S, \boldsymbol{\theta})$
   5. $I \leftarrow \gamma I$; $\ S \leftarrow S'$
{{< /thm >}}

The factor $I = \gamma^t$ is the discount weight of {{< eqref "eq:pg-reinforce-expectation" >}}. The algorithm is fully online: each transition is used once and discarded. Its convergence analysis treats it as a **two-timescale**{{< index "two-timescale stochastic approximation" >}} stochastic approximation in which the critic moves faster than the actor, so that the actor sees an almost converged critic.{{< sidenote >}}Konda and Tsitsiklis (2000) proved convergence of actor–critic algorithms with linear critics using features *compatible* with the actor ({{< xref "sec:pg-npg" "full" >}}) and step sizes with $\alpha^{\boldsymbol{\theta}}_t/\alpha^{\mathbf{w}}_t \to 0$; the general framework is the ODE method of {{< xref "sec:toolkit-sa" "full" >}}.{{< /sidenote >}}{{< cite "konda2000" >}}

### Multi-step Critics and Eligibility Traces {#sec:pg-traces}

Replacing the one-step return by the $n$-step return $G_{t:t+n}$ or by the λ-return $G_t^\lambda$ of {{< eqref "eq:tr-lambda-return" >}} gives forward-view actor–critic methods that interpolate between {{< xref "alg:pg-actor-critic" "full" >}} ($\lambda = 0$) and REINFORCE with baseline ($\lambda = 1$); we will meet this interpolation again, as generalized advantage estimation, in {{< xref "sec:pg-gae" "full" >}}. The backward view uses two eligibility traces after the pattern of {{< xref "ch:traces" "full" >}}: an accumulating trace $\mathbf{z}^{\mathbf{w}}$ of value gradients for the critic and a trace $\mathbf{z}^{\boldsymbol{\theta}}$ of eligibility vectors for the actor, each with its own decay rate.

{{< thm kind="algorithm" note="Actor–Critic with Eligibility Traces (episodic)" label="alg:pg-actor-critic-traces" >}}
**Input:** differentiable $\pi(a \mid s, \boldsymbol{\theta})$ and $\hat v(s, \mathbf{w})$. **Parameters:** $\lambda^{\boldsymbol{\theta}}, \lambda^{\mathbf{w}} \in [0, 1]$; $\alpha^{\boldsymbol{\theta}}, \alpha^{\mathbf{w}} > 0$. **Initialize** $\boldsymbol{\theta}$, $\mathbf{w}$.

Loop for each episode:

1. Initialize $S$; $\mathbf{z}^{\boldsymbol{\theta}} \leftarrow \mathbf{0}$ ($d'$ components); $\mathbf{z}^{\mathbf{w}} \leftarrow \mathbf{0}$ ($d$ components); $I \leftarrow 1$.
2. Loop while $S$ is not terminal:
   1. $A \sim \pi(\cdot \mid S, \boldsymbol{\theta})$; take action $A$, observe $S'$, $R$.
   2. $\delta \leftarrow R + \gamma\hat v(S', \mathbf{w}) - \hat v(S, \mathbf{w})$ $\quad$ ($\hat v(\text{terminal}) \doteq 0$)
   3. $\mathbf{z}^{\mathbf{w}} \leftarrow \gamma\lambda^{\mathbf{w}}\mathbf{z}^{\mathbf{w}} + \nabla\hat v(S, \mathbf{w})$; $\quad \mathbf{z}^{\boldsymbol{\theta}} \leftarrow \gamma\lambda^{\boldsymbol{\theta}}\mathbf{z}^{\boldsymbol{\theta}} + I\,\nabla\ln\pi(A \mid S, \boldsymbol{\theta})$
   4. $\mathbf{w} \leftarrow \mathbf{w} + \alpha^{\mathbf{w}}\,\delta\,\mathbf{z}^{\mathbf{w}}$; $\quad \boldsymbol{\theta} \leftarrow \boldsymbol{\theta} + \alpha^{\boldsymbol{\theta}}\,\delta\,\mathbf{z}^{\boldsymbol{\theta}}$
   5. $I \leftarrow \gamma I$; $\ S \leftarrow S'$
{{< /thm >}}

## Policy Gradient for Continuing Problems {#sec:pg-continuing}

Without episodes, performance is the **average reward** of {{< xref "sec:ctl-average-reward" "full" >}},

$$
\begin{aligned}
J(\boldsymbol{\theta}) \doteq r(\pi) &\doteq \lim_{h \to \infty}\frac{1}{h}\sum_{t=1}^h \mathbb{E}[R_t \mid S_0, A_{0:t-1} \sim \pi] \\
&= \sum_s \mu(s)\sum_a \pi(a \mid s)\sum_{s', r}p(s', r \mid s, a)\,r, \label{eq:pg-average-reward}
\end{aligned}
$$

where now $\mu$ is the stationary distribution of the chain under $\pi$, assumed to exist and not to depend on $S_0$ (ergodicity, {{< xref "sec:toolkit-markov" "full" >}}), so that $\sum_s \mu(s)\sum_a \pi(a \mid s)\,p(s' \mid s, a) = \mu(s')$. Values are defined with respect to the differential return $G_t = \sum_{k \ge 1}(R_{t+k} - r(\pi))$.

{{< theorem note="Policy Gradient Theorem, Average-Reward Case" label="thm:pg-average-reward" >}}
For a finite ergodic MDP and differentiable $\pi$, with $v_\pi, q_\pi$ the differential values,

$$
\nabla r(\pi) = \sum_s \mu(s)\sum_a q_\pi(s, a)\,\nabla\pi(a \mid s, \boldsymbol{\theta}),
$$

with equality: the constant of proportionality is $1$.
{{< /theorem >}}

{{< proof >}}
As in the episodic case, but now $q_\pi(s, a) = \sum_{s', r}p(s', r \mid s, a)\bigl[r - r(\pi) + v_\pi(s')\bigr]$ contains $r(\pi)$, so Step 2 becomes $\nabla q_\pi(s, a) = -\nabla r(\pi) + \sum_{s'}p(s' \mid s, a)\nabla v_\pi(s')$. Substituting in Step 1 and solving for $\nabla r(\pi)$, which does not depend on $s$,

$$
\nabla r(\pi) = \mathbf{g}(s) + \sum_{s'}\mathbf{P}_\pi(s, s')\,\nabla v_\pi(s') - \nabla v_\pi(s) \qquad \text{for every } s.
$$

Average both sides over $s \sim \mu$. By stationarity $\sum_s \mu(s)\mathbf{P}_\pi(s, s') = \mu(s')$, so the last two terms cancel, leaving $\nabla r(\pi) = \sum_s \mu(s)\,\mathbf{g}(s)$. (Differential values are determined up to an additive constant, which does not matter: it multiplies $\sum_a \nabla\pi(a \mid s) = \mathbf{0}$.)
{{< /proof >}}

The algorithms carry over with the differential TD error {{< eqref "eq:ctl-differential-td-error" >}} and no discounting; {{< xref "ex:pg-continuing" "full" >}} checks the theorem symbolically on a two-state chain.

{{< thm kind="algorithm" note="Actor–Critic with Eligibility Traces (continuing)" label="alg:pg-actor-critic-continuing" >}}
**Parameters:** $\lambda^{\boldsymbol{\theta}}, \lambda^{\mathbf{w}} \in [0, 1]$; $\alpha^{\boldsymbol{\theta}}, \alpha^{\mathbf{w}}, \alpha^{\bar R} > 0$. **Initialize** $\bar R \in \mathbb{R}$, $\mathbf{w}$, $\boldsymbol{\theta}$, $S$; $\mathbf{z}^{\mathbf{w}} \leftarrow \mathbf{0}$, $\mathbf{z}^{\boldsymbol{\theta}} \leftarrow \mathbf{0}$.

Loop for each time step:

1. $A \sim \pi(\cdot \mid S, \boldsymbol{\theta})$; take action $A$, observe $S'$, $R$.
2. $\delta \leftarrow R - \bar R + \hat v(S', \mathbf{w}) - \hat v(S, \mathbf{w})$; $\quad \bar R \leftarrow \bar R + \alpha^{\bar R}\delta$
3. $\mathbf{z}^{\mathbf{w}} \leftarrow \lambda^{\mathbf{w}}\mathbf{z}^{\mathbf{w}} + \nabla\hat v(S, \mathbf{w})$; $\quad \mathbf{z}^{\boldsymbol{\theta}} \leftarrow \lambda^{\boldsymbol{\theta}}\mathbf{z}^{\boldsymbol{\theta}} + \nabla\ln\pi(A \mid S, \boldsymbol{\theta})$
4. $\mathbf{w} \leftarrow \mathbf{w} + \alpha^{\mathbf{w}}\delta\,\mathbf{z}^{\mathbf{w}}$; $\quad \boldsymbol{\theta} \leftarrow \boldsymbol{\theta} + \alpha^{\boldsymbol{\theta}}\delta\,\mathbf{z}^{\boldsymbol{\theta}}$; $\quad S \leftarrow S'$
{{< /thm >}}

## Continuous Actions: Gaussian Policies {#sec:pg-gaussian}

Action-value methods need a maximization over actions at every step, which is a problem in its own right when $\mathcal{A} = \mathbb{R}$. A parameterized policy only needs to *sample*. Instead of one probability per action we learn the statistics of a distribution, typically a **Gaussian policy**{{< index "Gaussian policy" >}}:

$$
\begin{aligned}
\pi(a \mid s, \boldsymbol{\theta}) &\doteq \frac{1}{\sigma(s, \boldsymbol{\theta})\sqrt{2\pi}}\exp\Bigl(-\frac{(a - \mu(s, \boldsymbol{\theta}))^2}{2\sigma(s, \boldsymbol{\theta})^2}\Bigr), \\
\mu(s, \boldsymbol{\theta}) &= \boldsymbol{\theta}_\mu^\top\mathbf{x}_\mu(s), \qquad
\sigma(s, \boldsymbol{\theta}) = \exp\bigl(\boldsymbol{\theta}_\sigma^\top\mathbf{x}_\sigma(s)\bigr), \label{eq:pg-gaussian}
\end{aligned}
$$

with $\boldsymbol{\theta} = (\boldsymbol{\theta}_\mu, \boldsymbol{\theta}_\sigma)$ and the exponential keeping $\sigma$ positive. (Here $\mu$ is the mean of the action, not the on-policy distribution.) From $\ln\pi = -\ln\sigma - \tfrac{1}{2}\ln 2\pi - (a - \mu)^2/(2\sigma^2)$, with $\nabla_{\boldsymbol{\theta}_\mu}\mu = \mathbf{x}_\mu$ and $\nabla_{\boldsymbol{\theta}_\sigma}\sigma = \sigma\,\mathbf{x}_\sigma$, the two parts of the eligibility vector are (the book’s Exercise 13.4)

$$
\begin{aligned}
\nabla_{\boldsymbol{\theta}_\mu}\ln\pi(a \mid s, \boldsymbol{\theta}) &= \frac{a - \mu(s, \boldsymbol{\theta})}{\sigma(s, \boldsymbol{\theta})^2}\,\mathbf{x}_\mu(s), \\
\nabla_{\boldsymbol{\theta}_\sigma}\ln\pi(a \mid s, \boldsymbol{\theta}) &= \Bigl(\frac{(a - \mu(s, \boldsymbol{\theta}))^2}{\sigma(s, \boldsymbol{\theta})^2} - 1\Bigr)\mathbf{x}_\sigma(s). \label{eq:pg-gaussian-elig}
\end{aligned}
$$

The mean moves towards actions that did better than the baseline; the standard deviation grows when such actions lay far from the mean (more than one $\sigma$ away) and shrinks otherwise.

{{< marginnote >}}A Gaussian policy with scalar features: mean $\mu = \theta_\mu x_\mu$, standard deviation $\sigma = e^{\theta_\sigma x_\sigma}$.{{< /marginnote >}}

```js
const gaussPi = await show`PDF[NormalDistribution[Subscript[\[Theta], \[Mu]] Subscript[x, \[Mu]], Exp[Subscript[\[Theta], \[Sigma]] Subscript[x, \[Sigma]]]], a]`
```

$$
\pi(a \mid s, \boldsymbol{\theta}) = \frac{\exp \left(-\frac{1}{2} e^{-2 x_{\sigma } \theta _{\sigma }} \left(a-x_{\mu } \theta _{\mu }\right){}^2-x_{\sigma } \theta _{\sigma }\right)}{\sqrt{2 \pi }}
$$

{{< marginnote >}}Its score; $e^{-2x_\sigma\theta_\sigma} = 1/\sigma^2$.{{< /marginnote >}}

```js
await show`Simplify[D[Log[${gaussPi}], {{Subscript[\[Theta], \[Mu]], Subscript[\[Theta], \[Sigma]]}}]]`
```

$$
\begin{aligned}
&\bigl(\partial_{\theta_\mu}, \partial_{\theta_\sigma}\bigr)\ln\pi(a \mid s, \boldsymbol{\theta}) \\
&\quad = \left\{e^{-2 x_{\sigma } \theta _{\sigma }} x_{\mu } \left(a-x_{\mu } \theta _{\mu }\right),x_{\sigma } \left(-1+e^{-2 x_{\sigma } \theta _{\sigma }} \left(a-x_{\mu } \theta _{\mu }\right){}^2\right)\right\}
\end{aligned}
$$

The factor $1/\sigma^2$ in the mean part is a warning: as the policy becomes nearly deterministic, the eligibility vector explodes and so does the variance of REINFORCE ({{< xref "ex:pg-gaussian-variance" "full" >}}). This is one motivation for the deterministic policy gradients of {{< xref "sec:pg-dpg" "full" >}}.

## Beyond the Book: Modern Policy Optimization {#sec:pg-beyond}

The book closes its chapter at the methods above. Since then, policy gradient methods have become the workhorse of deep reinforcement learning and, through the fine-tuning of language models, of a large part of applied machine learning. The developments below are each a small step from the ideas of this chapter.{{< sidenote >}}**Beyond Sutton and Barto (2018).** This section collects results not treated in the book: natural gradients and compatible features (2000–2001), trust-region and proximal methods (2015–2017), generalized advantage estimation (2016), deterministic and maximum-entropy actor–critics (2014–2018), global convergence theory (2020–2021) and policy optimization for language models (2022–2025).{{< /sidenote >}}

### Natural Policy Gradient and Compatible Features {#sec:pg-npg}

The gradient is the steepest-ascent direction for the Euclidean length of $\Delta\boldsymbol{\theta}$, which depends on the arbitrary choice of parameterization. Measuring steps instead by how much they change the *policy*, $\mathbb{E}_{S \sim \mu}\bigl[\mathrm{KL}\bigl(\pi_{\boldsymbol{\theta}}(\cdot \mid S)\,\Vert\,\pi_{\boldsymbol{\theta} + \Delta}(\cdot \mid S)\bigr)\bigr] \approx \tfrac{1}{2}\Delta^\top\mathbf{F}(\boldsymbol{\theta})\Delta$, with the **Fisher information matrix**{{< index "Fisher information matrix" >}}

$$
\mathbf{F}(\boldsymbol{\theta}) \doteq \mathbb{E}_{S \sim \mu,\, A \sim \pi}\bigl[\nabla\ln\pi(A \mid S, \boldsymbol{\theta})\,\nabla\ln\pi(A \mid S, \boldsymbol{\theta})^\top\bigr],
$$

gives the **natural policy gradient**{{< index "natural policy gradient" >}} $\mathbf{F}(\boldsymbol{\theta})^{-1}\nabla J(\boldsymbol{\theta})$ of Kakade.{{< cite "kakade2001" >}}{{< sidenote >}}**Beyond Sutton and Barto (2018).** The natural policy gradient (Kakade, 2001) and the compatible-features theorem (Sutton, McAllester, Singh and Mansour, 2000) are classic results that the book does not develop.{{< /sidenote >}} It connects beautifully with a classic question: when can a learned critic $\hat q_{\mathbf{w}}$ replace $q_\pi$ in the policy gradient theorem *without bias*? Sutton, McAllester, Singh and Mansour answered:{{< cite "sutton2000" >}} when the critic is linear in the eligibility vector itself.

{{< proposition note="Compatible Function Approximation" label="prop:pg-compatible" >}}
Let $\hat q_{\mathbf{w}}(s, a) = \mathbf{w}^\top\nabla\ln\pi(a \mid s, \boldsymbol{\theta})$ (**compatible features**{{< index "compatible features" >}}), and let $\mathbf{w}^*$ minimize $\sum_s \mu(s)\sum_a \pi(a \mid s)\bigl(q_\pi(s, a) - \hat q_{\mathbf{w}}(s, a)\bigr)^2$. Then $\sum_s \mu(s)\sum_a \hat q_{\mathbf{w}^*}(s, a)\nabla\pi(a \mid s) = \sum_s \mu(s)\sum_a q_\pi(s, a)\nabla\pi(a \mid s)$, and if $\mathbf{F}$ is invertible, $\mathbf{w}^* \propto \mathbf{F}^{-1}\nabla J(\boldsymbol{\theta})$.
{{< /proposition >}}

{{< proof >}}
Write $\boldsymbol{\psi}(s, a) = \nabla\ln\pi(a \mid s)$. The minimizer satisfies the normal equations $\sum_s \mu(s)\sum_a \pi(a \mid s)\bigl(q_\pi(s, a) - \mathbf{w}^{*\top}\boldsymbol{\psi}(s, a)\bigr)\boldsymbol{\psi}(s, a) = \mathbf{0}$. Since $\pi\boldsymbol{\psi} = \nabla\pi$, this says that $q_\pi$ and $\hat q_{\mathbf{w}^*}$ give the same policy gradient sum. Moreover the second term is $\mathbf{F}\mathbf{w}^*$ and the first is, by {{< xref "thm:pg-theorem" "full" >}}, proportional to $\nabla J$.
{{< /proof >}}

So the weights of the best compatible critic *are* the natural gradient: an actor–critic that steps along $\mathbf{w}$ does natural gradient ascent without ever forming $\mathbf{F}$. Note that $\mathbf{w}^\top\boldsymbol{\psi}$ has zero mean under $\pi(\cdot \mid s)$, so a compatible critic approximates the advantage, not $q_\pi$. For the tabular soft-max ($h(s, a) = \theta_{s,a}$) the natural gradient step reduces to $\theta_{s,a} \leftarrow \theta_{s,a} + \frac{\alpha}{1-\gamma}\operatorname{adv}_\pi(s, a)$, that is, a multiplicative-weights update $\pi_{k+1}(a \mid s) \propto \pi_k(a \mid s)\,e^{\alpha\operatorname{adv}_{\pi_k}(s, a)/(1-\gamma)}$, a soft version of the policy improvement of {{< xref "thm:dp-policy-improvement" "full" >}}.{{< cite "agarwal2021" >}}

### Trust Regions: TRPO and PPO {#sec:pg-ppo}

Policy gradient steps are local, and in deep networks a step that is too large can destroy a good policy. Two ideas make larger steps safe. The first is the **surrogate objective**: for data collected with $\pi_{\text{old}}$,

$$
L_{\text{old}}(\boldsymbol{\theta}) \doteq \mathbb{E}_{\pi_{\text{old}}}\Bigl[\rho_t(\boldsymbol{\theta})\,\widehat{\operatorname{adv}}_t\Bigr], \qquad
\rho_t(\boldsymbol{\theta}) \doteq \frac{\pi(A_t \mid S_t, \boldsymbol{\theta})}{\pi_{\text{old}}(A_t \mid S_t)}, \label{eq:pg-surrogate}
$$

an importance-sampling ratio as in {{< eqref "eq:mc-is-ratio" >}} that corrects the *actions* but not the *states*. Since $\nabla\rho_t = \nabla\ln\pi$ at $\boldsymbol{\theta} = \boldsymbol{\theta}_{\text{old}}$, the surrogate has the same gradient as $J$ there; away from it, the error made by ignoring the change in state distribution is controlled by how far the policy has moved (Kakade and Langford’s performance difference lemma).{{< cite "kakade2002" >}} **Trust region policy optimization**{{< index "trust region policy optimization" >}} (TRPO) maximizes $L_{\text{old}}$ subject to $\mathbb{E}_S\bigl[\mathrm{KL}(\pi_{\text{old}}(\cdot \mid S)\,\Vert\,\pi_{\boldsymbol{\theta}}(\cdot \mid S))\bigr] \le \delta$, solved approximately by a natural gradient step (conjugate gradients on $\mathbf{F}$) followed by a line search.{{< cite "schulman2015" >}} **Proximal policy optimization**{{< index "proximal policy optimization" >}} (PPO) replaces the constraint by a clipped objective, optimized for several epochs of minibatch gradient ascent on the same batch:{{< cite "schulman2017" >}}

$$
\begin{aligned}
L^{\text{CLIP}}(\boldsymbol{\theta}) = \mathbb{E}_t\Bigl[\min\bigl(&\rho_t(\boldsymbol{\theta})\,\widehat{\operatorname{adv}}_t, \\
&\operatorname{clip}(\rho_t(\boldsymbol{\theta}), 1 - \varepsilon, 1 + \varepsilon)\,\widehat{\operatorname{adv}}_t\bigr)\Bigr], \label{eq:pg-ppo}
\end{aligned}
$$

typically with $\varepsilon \approx 0.2$. The minimum makes the objective a pessimistic bound on the unclipped one. Its effect is easiest to see in the derivative with respect to the ratio, computed below for each sign of the advantage and each region of $\rho$.

{{< marginnote >}}The clipped objective of one sample, as a function of the ratio $r = \rho_t$ and the advantage estimate $A$.{{< /marginnote >}}

```js
const ppoL = await show`Function[{r, A}, Min[r A, Clip[r, {1 - \[Epsilon], 1 + \[Epsilon]}] A]]`
```

$$
L^{\text{CLIP}} = \{r,A\}\mapsto \min (r A,\text{Clip}[r,\{1-\epsilon ,1+\epsilon \}] A)
$$

{{< marginnote >}}$\partial L^{\text{CLIP}}/\partial\rho$ for $\widehat{\operatorname{adv}} > 0$ (first row) and $< 0$ (second row), in the regions $\rho < 1-\varepsilon$, $1-\varepsilon < \rho < 1+\varepsilon$, $\rho > 1+\varepsilon$.{{< /marginnote >}}

```js
await show`Table[Simplify[D[${ppoL}[r, A], r], 0 < \[Epsilon] < 1 && c && s A > 0], {s, {1, -1}}, {c, {0 < r < 1 - \[Epsilon], 1 - \[Epsilon] < r < 1 + \[Epsilon], r > 1 + \[Epsilon]}}]`
```

$$
\frac{\partial L^{\text{CLIP}}}{\partial\rho} = \left(
\begin{array}{ccc}
 A & A & 0 \\
 0 & A & A \\
\end{array}
\right)
$$

A good action ($\widehat{\operatorname{adv}} > 0$) stops being pushed once its probability ratio exceeds $1 + \varepsilon$, and a bad one once its ratio falls below $1 - \varepsilon$; but a good action whose probability has *dropped* below $1 - \varepsilon$ still gets the full gradient, so mistakes are always corrected. The clip removes the incentive to move far, not the ability to undo.{{< sidenote >}}**Beyond Sutton and Barto (2018).** TRPO (Schulman et al., 2015) and PPO (Schulman et al., 2017); PPO with GAE became the default on-policy deep RL algorithm and later the optimizer of RLHF.{{< /sidenote >}}

### Generalized Advantage Estimation {#sec:pg-gae}

Advantage estimates trade bias against variance exactly as returns do. **Generalized advantage estimation**{{< index "generalized advantage estimation" >}} (GAE) applies the λ-return idea of {{< xref "ch:traces" "full" >}} to the TD errors $\delta_t = R_{t+1} + \gamma\hat v(S_{t+1}) - \hat v(S_t)$:{{< cite "schulman2016" >}}

$$
\widehat{\operatorname{adv}}{}_t^{\text{GAE}(\gamma, \lambda)} \doteq \sum_{l=0}^{\infty}(\gamma\lambda)^l\,\delta_{t+l} = G_t^\lambda - \hat v(S_t), \label{eq:pg-gae}
$$

where $G_t^\lambda$ is the λ-return {{< eqref "eq:tr-lambda-return" >}} built on $\hat v$. For $\lambda = 0$ it is the one-step TD error of {{< xref "alg:pg-actor-critic" "full" >}}; for $\lambda = 1$ the sum telescopes to $G_t - \hat v(S_t)$, the signal of REINFORCE with baseline. The check below takes a three-step episode with symbolic rewards and values ($\hat v$ of the terminal state is $0$).

{{< marginnote >}}The TD errors of a three-step episode, with $V_k = \hat v(S_k)$ and $0$ for the terminal state.{{< /marginnote >}}

```js
const gaeDeltas = await show`Table[Subscript[R, k + 1] + \[Gamma] If[k + 1 == 3, 0, Subscript[V, k + 1]] - Subscript[V, k], {k, 0, 2}]`
```

$$
(\delta_0, \delta_1, \delta_2) = \left\{R_1-V_0+\gamma  V_1,R_2-V_1+\gamma  V_2,R_3-V_2\right\}
$$

{{< marginnote >}}Their $\gamma\lambda$-discounted sum, the GAE advantage of the first step.{{< /marginnote >}}

```js
const gaeA = await show`Sum[(\[Gamma] \[Lambda])^l ${gaeDeltas}[[l + 1]], {l, 0, 2}]`
```

$$
\widehat{\operatorname{adv}}{}_0^{\text{GAE}} = R_1-V_0+\gamma  V_1+\gamma ^2 \lambda ^2 \left(R_3-V_2\right)+\gamma  \lambda  \left(R_2-V_1+\gamma  V_2\right)
$$

{{< marginnote >}}The $n$-step returns $G_{0:1}$, $G_{0:2}$ built on $\hat v$, and the full return $G_{0:3} = G_0$.{{< /marginnote >}}

```js
const gaeG = await show`Table[Sum[\[Gamma]^(j - 1) Subscript[R, j], {j, 1, n}] + If[n < 3, \[Gamma]^n Subscript[V, n], 0], {n, 1, 3}]`
```

$$
(G_{0:1}, G_{0:2}, G_{0:3}) = \left\{R_1+\gamma  V_1,R_1+\gamma  R_2+\gamma ^2 V_2,R_1+\gamma  R_2+\gamma ^2 R_3\right\}
$$

{{< marginnote >}}The λ-return: weights $(1-\lambda)\lambda^{n-1}$ on the truncated returns, the remaining $\lambda^2$ on the full one.{{< /marginnote >}}

```js
const gaeLret = await show`(1 - \[Lambda]) Sum[\[Lambda]^(n - 1) ${gaeG}[[n]], {n, 1, 2}] + \[Lambda]^2 ${gaeG}[[3]]`
```

$$
G_0^\lambda = \lambda ^2 \left(R_1+\gamma  R_2+\gamma ^2 R_3\right)+(1-\lambda ) \left(R_1+\gamma  V_1+\lambda  \left(R_1+\gamma  R_2+\gamma ^2 V_2\right)\right)
$$

{{< marginnote >}}GAE minus (λ-return minus $V_0$), then the limits $\lambda = 0$ and $\lambda = 1$.{{< /marginnote >}}

```js
await show`{Simplify[${gaeA} - (${gaeLret} - Subscript[V, 0])], ${gaeA} /. \[Lambda] -> 0, Expand[${gaeA} /. \[Lambda] -> 1]}`
```

$$
\begin{aligned}
&\Bigl(\widehat{\operatorname{adv}}{}_0^{\text{GAE}} - (G_0^\lambda - V_0),\ \lambda = 0,\ \lambda = 1\Bigr) \\
&\quad = \left\{0,R_1-V_0+\gamma  V_1,R_1+\gamma  R_2+\gamma ^2 R_3-V_0\right\}
\end{aligned}
$$

In practice the advantages are computed backwards over a batch of trajectories with $\gamma \approx 0.99$ and $\lambda \approx 0.95$, then used in {{< eqref "eq:pg-ppo" >}}.{{< sidenote >}}**Beyond Sutton and Barto (2018).** Generalized advantage estimation (Schulman, Moritz, Levine, Jordan and Abbeel, ICLR 2016) is the book’s λ-return transplanted to advantages; it is the standard advantage estimator of modern actor–critics.{{< /sidenote >}}

### Deterministic Policy Gradients: DPG, DDPG and TD3 {#sec:pg-dpg}

For continuous actions one can also learn a deterministic policy $a = \mu_{\boldsymbol{\theta}}(s)$ and move it along the gradient of the critic. The **deterministic policy gradient**{{< index "deterministic policy gradient" >}} theorem of Silver et al. states{{< cite "silver2014" >}}

$$
\nabla J(\boldsymbol{\theta}) = \mathbb{E}_{S \sim \rho^\mu}\Bigl[\nabla_{\boldsymbol{\theta}}\mu_{\boldsymbol{\theta}}(S)\,\nabla_a q_\mu(S, a)\big|_{a = \mu_{\boldsymbol{\theta}}(S)}\Bigr], \label{eq:pg-dpg}
$$

where $\rho^\mu$ is the discounted state distribution and $\nabla_{\boldsymbol{\theta}}\mu_{\boldsymbol{\theta}}$ is the Jacobian. There is no integral over actions, hence no score function and none of the $1/\sigma^2$ variance of {{< eqref "eq:pg-gaussian-elig" >}}; in fact the stochastic policy gradient of a Gaussian policy tends to {{< eqref "eq:pg-dpg" >}} as $\sigma \to 0$. Because the gradient needs $q_\mu$ only at the actor’s action, the critic can be learned **off-policy** from an exploratory behavior policy, by Q-learning-like updates. **DDPG**{{< index "DDPG" >}} combines this with the machinery of DQN ({{< xref "sec:app-dqn" "full" >}}: replay buffer, slowly updated target networks) and exploration noise added to the actor’s action.{{< cite "lillicrap2016" >}} Like Q-learning, it inherits the maximization bias of {{< xref "ch:td" "full" >}}: the actor climbs the critic’s errors. **TD3**{{< index "TD3" >}} adds three fixes: a *clipped double-Q* target that uses the smaller of two critics’ estimates (double learning, pessimistic), *delayed* actor updates (one per two critic updates), and *target policy smoothing*, noise on the target action so the critic cannot exploit narrow peaks.{{< cite "fujimoto2018" >}}{{< sidenote >}}**Beyond Sutton and Barto (2018).** The deterministic policy gradient (Silver et al., 2014) predates the book but is not covered in it; DDPG (Lillicrap et al., 2016) and TD3 (Fujimoto, van Hoof and Meger, 2018) are its deep, off-policy descendants.{{< /sidenote >}}

### Entropy Regularization and Soft Actor–Critic {#sec:pg-sac}

A policy that collapses too early stops exploring. Adding the entropy $\mathcal{H}(\pi(\cdot \mid s)) = -\sum_a \pi(a \mid s)\ln\pi(a \mid s)$ to the objective, with a temperature $\alpha > 0$, counteracts this; A3C used it as a bonus in the policy loss.{{< cite "mnih2016" >}} **Maximum-entropy RL** puts it in the return itself, $J(\pi) = \sum_t \mathbb{E}\bigl[R_{t+1} + \alpha\,\mathcal{H}(\pi(\cdot \mid S_t))\bigr]$. In one state the regularized problem $\max_\pi \sum_a \pi(a)q(a) + \alpha\mathcal{H}(\pi)$ is solved by the Boltzmann policy $\pi(a) \propto e^{q(a)/\alpha}$ (it is the case $\pi_{\text{ref}}$ uniform of the computation in {{< xref "sec:pg-llm" "full" >}}), and the corresponding soft Bellman equations make the "soft-max over action values" that we dismissed in {{< xref "sec:pg-param" "full" >}} the exact optimum of a modified problem. **Soft actor–critic**{{< index "soft actor–critic" >}} (SAC) learns soft $q$-functions off-policy from a replay buffer (with two critics, as TD3), and moves the actor towards $\exp(\hat q/\alpha)$ by minimizing a KL divergence, using the reparameterization $a = \mu_{\boldsymbol{\theta}}(s) + \sigma_{\boldsymbol{\theta}}(s)\,\xi$ to differentiate through the sampled action; a follow-up by the same authors also tunes $\alpha$ automatically to a target entropy.{{< cite "haarnoja2018" >}}{{< sidenote >}}**Beyond Sutton and Barto (2018).** Soft actor–critic (Haarnoja, Zhou, Abbeel and Levine, ICML 2018) is, with TD3, the standard off-policy actor–critic for continuous control.{{< /sidenote >}}

### Global Convergence of Policy Gradient {#sec:pg-convergence}

$J$ is not concave in $\boldsymbol{\theta}$, and the book promises only local optima. For tabular soft-max policies with exact gradients much more is now known. Agarwal, Kakade, Lee and Mahajan prove a **gradient domination** property: suboptimality is bounded by a multiple of the gradient norm, with a constant that involves the mismatch $\lVert d^{\pi^*}/\nu\rVert_\infty$ between the optimal policy’s state distribution and the start distribution $\nu$.{{< cite "agarwal2021" >}} Consequently every stationary point is globally optimal when $\nu$ has full support; soft-max policy gradient converges to the optimum asymptotically, a log-barrier regularized version at a polynomial rate, and the natural policy gradient at a rate $O(1/T)$ that does not depend on the numbers of states and actions. Mei, Xiao, Szepesvári and Schuurmans showed that soft-max policy gradient itself converges at rate $O(1/t)$, through a non-uniform Łojasiewicz inequality, but with constants that can be very poor, while entropy regularization yields linear convergence to the regularized optimum.{{< cite "mei2020" >}} The picture that emerges: the parameterization matters (soft-max gradients vanish near deterministic policies, which slows plain PG), and natural or mirror-descent steps fix it.{{< sidenote >}}**Beyond Sutton and Barto (2018).** Global convergence theory for policy gradient methods (Agarwal et al., JMLR 2021; Mei et al., ICML 2020) postdates the book.{{< /sidenote >}}

### Policy Gradients for Language Models: RLHF, DPO and GRPO {#sec:pg-llm}

A language model is a policy: the state is the prompt $x$ plus the tokens generated so far, an action is the next token, transitions are deterministic, and a reward arrives when the response $y$ is complete. **Reinforcement learning from human feedback**{{< index "reinforcement learning from human feedback" >}} (RLHF) fits a reward model $r(x, y)$ to human comparisons with the Bradley–Terry model $\Pr\{y_w \succ y_l \mid x\} = \sigma\bigl(r(x, y_w) - r(x, y_l)\bigr)$,{{< cite "christiano2017" >}} then maximizes, with PPO, the KL-regularized objective{{< cite "ouyang2022" >}}

$$
\max_\pi\ \mathbb{E}_{x,\, y \sim \pi(\cdot \mid x)}\bigl[r(x, y)\bigr] - \beta\,\mathrm{KL}\bigl(\pi(\cdot \mid x)\,\Vert\,\pi_{\text{ref}}(\cdot \mid x)\bigr), \label{eq:pg-rlhf}
$$

where $\pi_{\text{ref}}$ is the supervised model the policy must not drift far from.

**DPO.** The maximizer of {{< eqref "eq:pg-rlhf" >}} is known in closed form, $\pi^*(y \mid x) = \pi_{\text{ref}}(y \mid x)\,e^{r(x, y)/\beta}/Z(x)$. Inverting it, $r(x, y) = \beta\ln\frac{\pi^*(y \mid x)}{\pi_{\text{ref}}(y \mid x)} + \beta\ln Z(x)$, and in the Bradley–Terry *difference* the intractable $Z(x)$ cancels. Fitting the policy directly to the comparisons by maximum likelihood gives **direct preference optimization**{{< index "direct preference optimization" >}}:{{< cite "rafailov2023" >}}

$$
\mathcal{L}_{\text{DPO}}(\boldsymbol{\theta}) = -\mathbb{E}_{(x, y_w, y_l)}\Bigl[\ln\sigma\Bigl(\beta\ln\frac{\pi_{\boldsymbol{\theta}}(y_w \mid x)}{\pi_{\text{ref}}(y_w \mid x)} - \beta\ln\frac{\pi_{\boldsymbol{\theta}}(y_l \mid x)}{\pi_{\text{ref}}(y_l \mid x)}\Bigr)\Bigr]. \label{eq:pg-dpo}
$$

No reward model, no sampling, no RL loop: a classification loss. The derivation rests on two facts, checked below with two responses: the KL-regularized optimum is $\pi_{\text{ref}}$ tilted by $e^{r/\beta}$, and the log-ratio difference recovers the reward difference.

{{< marginnote >}}The KL-regularized objective with two responses, as a function of $q = \pi(y_1)$; here $\pi_1 = \pi_{\text{ref}}(y_1)$.{{< /marginnote >}}

```js
const dpoObj = await show`Function[q, q Subscript[r, 1] + (1 - q) Subscript[r, 2] - \[Beta] (q Log[q/Subscript[\[Pi], 1]] + (1 - q) Log[(1 - q)/(1 - Subscript[\[Pi], 1])])]`
```

$$
J_\beta = q\mapsto q r_1+(1-q) r_2-\beta  \left(q \log \left(\frac{q}{\pi _1}\right)+(1-q) \log \left(\frac{1-q}{1-\pi _1}\right)\right)
$$

{{< marginnote >}}Its maximizer: $\pi_{\text{ref}}$ tilted by $e^{r/\beta}$ and renormalized.{{< /marginnote >}}

```js
const dpoStar = await show`Simplify[q /. First[Solve[D[${dpoObj}[q], q] == 0, q]]]`
```

$$
\pi^*(y_1) = \frac{e^{\frac{r_1}{\beta }} \pi _1}{-e^{\frac{r_2}{\beta }} \left(-1+\pi _1\right)+e^{\frac{r_1}{\beta }} \pi _1}
$$

{{< marginnote >}}The odds ratio of $\pi^*$ to $\pi_{\text{ref}}$: the normalizer has cancelled.{{< /marginnote >}}

```js
await show`Simplify[(${dpoStar}/Subscript[\[Pi], 1])/((1 - ${dpoStar})/(1 - Subscript[\[Pi], 1]))]`
```

$$
\frac{\pi^*(y_1)/\pi_{\text{ref}}(y_1)}{\pi^*(y_2)/\pi_{\text{ref}}(y_2)} = e^{\frac{r_1-r_2}{\beta }}
$$

Taking $\beta\ln$ of the ratio gives $\beta\ln\frac{\pi^*(y_1)}{\pi_{\text{ref}}(y_1)} - \beta\ln\frac{\pi^*(y_2)}{\pi_{\text{ref}}(y_2)} = r_1 - r_2$, the argument of $\sigma$ in {{< eqref "eq:pg-dpo" >}}.

**GRPO.** For reasoning tasks with verifiable rewards (is the final answer correct?), **group relative policy optimization**{{< index "group relative policy optimization" >}} drops the critic of PPO.{{< cite "shao2024" >}} For each prompt it samples a group of $G$ responses with rewards $r_1, \dots, r_G$ and gives every token of response $i$ the advantage

$$
\widehat{\operatorname{adv}}_i = \frac{r_i - \operatorname{mean}(r_1, \dots, r_G)}{\operatorname{std}(r_1, \dots, r_G)}, \label{eq:pg-grpo}
$$

which is then used in the clipped objective {{< eqref "eq:pg-ppo" >}} together with a KL penalty to $\pi_{\text{ref}}$. Read through this chapter, GRPO is REINFORCE with baseline ({{< eqref "eq:pg-reinforce-baseline" >}}) in which the baseline is the empirical mean return of the group, the learned $\hat v$ being replaced by Monte Carlo samples of the same state, plus PPO’s clipping. Two subtleties follow from {{< xref "prop:pg-baseline" "full" >}}. The group mean includes $r_i$ itself, which is not independent of $A_i$; the expected update is still in the gradient direction but shrunk by the factor $(G-1)/G$, as the check below shows for $G = 3$ on a two-armed bandit. The *leave-one-out* mean of the other $G - 1$ rewards is an exactly unbiased baseline (RLOO).{{< cite "kool2019,ahmadian2024" >}} The division by the standard deviation, on the other hand, rescales each prompt by a data-dependent factor, so the update is no longer an unbiased estimate of $\nabla J$: prompts on which the model is almost always right or almost always wrong get large weights. "Dr. GRPO" removes this normalization, together with a per-response length normalization that biased the length of responses.{{< cite "liu2025" >}}

{{< marginnote >}}A two-armed bandit, $\pi = (1-p, p)$ over arms with rewards $r_0$ and $r_1$.{{< /marginnote >}}

```js
const grpoArm = await show`{1 - p, p}`
```

$$
\pi = \{1-p,p\}
$$

{{< marginnote >}}Expected group-mean REINFORCE update with $G = 3$ samples, divided by the true gradient $\partial_p J$; the scores with respect to $p$ are $-1/(1-p)$ and $1/p$.{{< /marginnote >}}

```js
await show`Simplify[Sum[${grpoArm}[[i]] ${grpoArm}[[j]] ${grpoArm}[[k]] ({Subscript[r, 0], Subscript[r, 1]}[[i]] - ({Subscript[r, 0], Subscript[r, 1]}[[i]] + {Subscript[r, 0], Subscript[r, 1]}[[j]] + {Subscript[r, 0], Subscript[r, 1]}[[k]])/3) {-1/(1 - p), 1/p}[[i]], {i, 2}, {j, 2}, {k, 2}] / D[${grpoArm} . {Subscript[r, 0], Subscript[r, 1]}, p]]`
```

$$
\frac{\mathbb{E}\bigl[(r_{A_1} - \bar r)\,\partial_p\ln\pi(A_1)\bigr]}{\partial_p J} = \frac{2}{3}
$$

The factor is $1 - 1/G$ in general: the terms $\mathbb{E}[r_j\,\nabla\ln\pi(A_i)]$ with $j \ne i$ vanish by independence and {{< xref "prop:pg-baseline" "full" >}}, and only the $-r_i/G$ part of the mean survives. DeepSeek-R1-Zero then showed that GRPO with nothing but rule-based rewards for correctness and format, applied directly to a pre-trained model, produces long chains of reasoning, self-verification and markedly better performance on mathematics and coding benchmarks.{{< cite "deepseekai2025" >}}{{< sidenote >}}**Beyond Sutton and Barto (2018).** RLHF with PPO (Christiano et al., 2017; Ouyang et al., 2022), DPO (Rafailov et al., 2023), GRPO (Shao et al., 2024; Guo et al. for DeepSeek-AI, 2025) and the analysis of its biases (Liu et al., 2025). All are REINFORCE-family estimators with the baselines and trust regions of this chapter.{{< /sidenote >}}

This closes Part II. The policy-gradient and actor–critic methods of this chapter, with the TD errors and traces of the previous ones, are also the reinforcement learning algorithms that have been most directly compared with animal learning and with the dopamine system, the subject of {{< xref "ch:brain" "full" >}}.

## Exercises {#sec:pg-exercises}

{{< thm kind="exercise" label="ex:pg-bernoulli" >}}
(The book’s Exercise 13.5.) A *Bernoulli-logistic unit* outputs $A_t \in \{0, 1\}$ with $\Pr\{A_t = 1\} = P_t$. Its preferences satisfy $h(s, 1, \boldsymbol{\theta}) - h(s, 0, \boldsymbol{\theta}) = \boldsymbol{\theta}^\top\mathbf{x}(s)$. (a) Show that the soft-max {{< eqref "eq:pg-softmax" >}} gives $P_t = 1/(1 + e^{-\boldsymbol{\theta}_t^\top\mathbf{x}(S_t)})$. (b) Compute the eligibility vector $\nabla\ln\pi(a \mid s, \boldsymbol{\theta})$ and write the REINFORCE update.
{{< /thm >}}

{{< details summary="Solution" >}}
(a) $\pi(1 \mid s) = e^{h_1}/(e^{h_0} + e^{h_1}) = 1/(1 + e^{-(h_1 - h_0)})$. (b) Writing $z = \boldsymbol{\theta}^\top\mathbf{x}(s)$, $\ln\pi(1 \mid s) = \ln\sigma(z)$ and $\ln\pi(0 \mid s) = \ln(1 - \sigma(z))$, whose derivatives in $z$ are $1 - \sigma(z)$ and $-\sigma(z)$, that is, $a - \sigma(z)$ in both cases. By the chain rule

$$
\nabla\ln\pi(a \mid s, \boldsymbol{\theta}) = (a - P)\,\mathbf{x}(s), \qquad
\boldsymbol{\theta}_{t+1} = \boldsymbol{\theta}_t + \alpha\,\gamma^t\,G_t\,(A_t - P_t)\,\mathbf{x}(S_t),
$$

which is the eligibility of the soft-max {{< eqref "eq:pg-softmax-elig" >}} for two actions, and also the gradient of the log-likelihood in logistic regression: REINFORCE here is logistic regression on the agent’s own actions, weighted by the return.

{{< marginnote >}}The derivative of $\ln\pi(a)$ in $z$, minus $a - \sigma(z)$, for $a = 1$ and $a = 0$.{{< /marginnote >}}

```js
await show`Simplify[{D[Log[1/(1 + Exp[-z])], z], D[Log[1 - 1/(1 + Exp[-z])], z]} - ({1, 0} - 1/(1 + Exp[-z]))]`
```

$$
\Bigl(\partial_z\ln\pi(a) - (a - \sigma(z))\Bigr)_{a = 1, 0} = \{0,0\}
$$
{{< /details >}}

{{< thm kind="exercise" label="ex:pg-continuing" >}}
Verify {{< xref "thm:pg-average-reward" "full" >}} symbolically on a two-state continuing MDP: in each state $s \in \{1, 2\}$ the action *stay* (chosen with probability $\pi_s = 1/(1 + e^{-\theta_s})$) keeps the state and the action *switch* moves to the other one, with arbitrary rewards $r_{s,a}$. Compute $\mu$, $r(\pi)$, the differential values and $q_\pi$, and compare $\nabla r(\pi)$ with $\sum_s \mu(s)\sum_a q_\pi(s, a)\nabla\pi(a \mid s)$.
{{< /thm >}}

{{< details summary="Solution" >}}
The chain has $\mathbf{P}_\pi = \begin{pmatrix}\pi_1 & 1 - \pi_1\\ 1 - \pi_2 & \pi_2\end{pmatrix}$, whose stationary distribution is $\mu \propto (1 - \pi_2, 1 - \pi_1)$ (flows across the cut balance: $\mu(1)(1 - \pi_1) = \mu(2)(1 - \pi_2)$; see {{< xref "sec:toolkit-markov" "full" >}}). The differential values solve $v = \mathbf{r}_\pi - r(\pi)\mathbf{1} + \mathbf{P}_\pi v$, determined up to a constant, which we fix by $v(1) = 0$; then $q_\pi(s, a) = r_{s,a} - r(\pi) + v(\text{next state})$.

{{< marginnote >}}The policy table: *stay* with probability $\pi_s = 1/(1 + e^{-\theta_s})$, *switch* with $1 - \pi_s = 1/(1 + e^{\theta_s})$.{{< /marginnote >}}

```js
const cTab = await show`{{1/(1 + Exp[-Subscript[\[Theta], 1]]), 1/(1 + Exp[Subscript[\[Theta], 1]])}, {1/(1 + Exp[-Subscript[\[Theta], 2]]), 1/(1 + Exp[Subscript[\[Theta], 2]])}}`
```

$$
\bigl(\pi(a \mid s)\bigr)_{s,a} = \left(
\begin{array}{cc}
 \frac{1}{1+e^{-\theta _1}} & \frac{1}{1+e^{\theta _1}} \\
 \frac{1}{1+e^{-\theta _2}} & \frac{1}{1+e^{\theta _2}} \\
\end{array}
\right)
$$

{{< marginnote >}}The transition matrix: *stay* keeps the state, *switch* moves to the other one.{{< /marginnote >}}

```js
const cP = await show`{{${cTab}[[1, 1]], ${cTab}[[1, 2]]}, {${cTab}[[2, 2]], ${cTab}[[2, 1]]}}`
```

$$
\mathbf{P}_\pi = \left(
\begin{array}{cc}
 \frac{1}{1+e^{-\theta _1}} & \frac{1}{1+e^{\theta _1}} \\
 \frac{1}{1+e^{\theta _2}} & \frac{1}{1+e^{-\theta _2}} \\
\end{array}
\right)
$$

{{< marginnote >}}Arbitrary rewards $r_{s,a}$, a row per state, *stay* first.{{< /marginnote >}}

```js
const cRew = await show`{{Subscript[r, 1, 1], Subscript[r, 1, 2]}, {Subscript[r, 2, 1], Subscript[r, 2, 2]}}`
```

$$
\bigl(r_{s,a}\bigr) = \left(
\begin{array}{cc}
 r_{1,1} & r_{1,2} \\
 r_{2,1} & r_{2,2} \\
\end{array}
\right)
$$

{{< marginnote >}}The stationary distribution, $\mu \propto (1 - \pi_2, 1 - \pi_1)$.{{< /marginnote >}}

```js
const cMu = await show`Simplify[{${cTab}[[2, 2]], ${cTab}[[1, 2]]}/(${cTab}[[1, 2]] + ${cTab}[[2, 2]])]`
```

$$
\mu = \left\{\frac{1+e^{\theta _1}}{2+e^{\theta _1}+e^{\theta _2}},\frac{1+e^{\theta _2}}{2+e^{\theta _1}+e^{\theta _2}}\right\}
$$

{{< marginnote >}}The average reward $r(\pi) = \sum_s\mu(s)\sum_a\pi(a \mid s)r_{s,a}$.{{< /marginnote >}}

```js
const cRbar = await show`Simplify[${cMu} . Table[${cTab}[[s]] . ${cRew}[[s]], {s, 2}]]`
```

$$
r(\pi) = \frac{e^{\theta _1} r_{1,1}+r_{1,2}+e^{\theta _2} r_{2,1}+r_{2,2}}{2+e^{\theta _1}+e^{\theta _2}}
$$

{{< marginnote >}}The differential value of state 2, from the Bellman equation of state 1 and the normalization $v(1) = 0$.{{< /marginnote >}}

```js
const cV2 = await show`Collect[h2 /. First[Solve[{h1 == ${cTab}[[1]] . ${cRew}[[1]] - ${cRbar} + ${cP}[[1]] . {h1, h2}, h1 == 0}, {h1, h2}]], {Subscript[r, 1, 1], Subscript[r, 1, 2], Subscript[r, 2, 1], Subscript[r, 2, 2]}, Simplify]`
```

$$
\begin{aligned}
v(2) = {} & -\frac{e^{\theta _1} \left(1+e^{\theta _2}\right) r_{1,1}}{2+e^{\theta _1}+e^{\theta _2}}-\frac{\left(1+e^{\theta _2}\right) r_{1,2}}{2+e^{\theta _1}+e^{\theta _2}} \\ &\qquad +\frac{e^{\theta _2} \left(1+e^{\theta _1}\right) r_{2,1}}{2+e^{\theta _1}+e^{\theta _2}}+\frac{\left(1+e^{\theta _1}\right) r_{2,2}}{2+e^{\theta _1}+e^{\theta _2}}
\end{aligned}
$$

{{< marginnote >}}Differential action values, $q_\pi(s, a) = r_{s,a} - r(\pi) + v(\text{next state})$, with $\rho$ for $r(\pi)$: the next state is $s$ after *stay* and the other one after *switch*.{{< /marginnote >}}

```js
const cQ = await show`Function[{R, \[Rho], v}, R - \[Rho] + {v, Reverse[v]}]`
```

$$
q_\pi = \{R,\rho ,v\}\mapsto R-\rho +\{v,\text{Reverse}[v]\}
$$

{{< marginnote >}}The difference between the two sides of the theorem.{{< /marginnote >}}

```js
await show`Simplify[D[${cRbar}, {{Subscript[\[Theta], 1], Subscript[\[Theta], 2]}}] - Sum[${cMu}[[s]] Sum[${cQ}[${cRew}, ${cRbar}, {0, ${cV2}}][[s, a]] D[${cTab}[[s, a]], {{Subscript[\[Theta], 1], Subscript[\[Theta], 2]}}], {a, 2}], {s, 2}]]`
```

$$
\nabla r(\pi) - \sum_s \mu(s)\sum_a q_\pi(s,a)\nabla\pi(a \mid s) = \{0,0\}
$$

The difference vanishes identically: in the average-reward case the theorem is an equality, with no expected-episode-length constant. Note that only the first equation of the differential Bellman system (that of state 1) was needed beyond the normalization $v(1) = 0$: the second is implied, because $r(\pi)$ was computed with the stationary $\mu$, so $\mu^\top$ times the residual of the system vanishes identically.
{{< /details >}}

{{< thm kind="exercise" label="ex:pg-gaussian-variance" >}}
A one-step problem with a scalar action has reward $R(a) = -(a - c)^2$, and the policy is $\mathcal{N}(\mu, \sigma^2)$ with $\sigma$ fixed. Compute the mean and the variance of the REINFORCE estimator $\hat g = R(A)\,(A - \mu)/\sigma^2$ of $\partial J/\partial\mu$. What happens as $\sigma \to 0$? Compare with the deterministic policy gradient {{< eqref "eq:pg-dpg" >}}.
{{< /thm >}}

{{< details summary="Solution" >}}
Here $J(\mu) = \mathbb{E}[R(A)] = -(\mu - c)^2 - \sigma^2$, so $\partial J/\partial\mu = -2(\mu - c)$. Write $\Delta = \mu - c$ for the distance from the optimum.

{{< marginnote >}}Exact mean and variance of the score-function estimator for a Gaussian policy and a quadratic reward.{{< /marginnote >}}

```js
await show`Assuming[\[Sigma] > 0, Simplify[{Expectation[-(a - c)^2 (a - \[Mu])/\[Sigma]^2, a \[Distributed] NormalDistribution[\[Mu], \[Sigma]]], Expand[Expectation[((a - c)^2 (a - \[Mu])/\[Sigma]^2)^2, a \[Distributed] NormalDistribution[\[Mu], \[Sigma]]] - 4 (\[Mu] - c)^2]} /. \[Mu] -> c + \[CapitalDelta]]]`
```

$$
\bigl(\mathbb{E}[\hat g],\ \operatorname{Var}[\hat g]\bigr)_{\Delta = \mu - c} = \left\{-2 \Delta ,14 \Delta ^2+\frac{\Delta ^4}{\sigma ^2}+15 \sigma ^2\right\}
$$

The mean is the exact gradient $-2\Delta$, but the variance contains the term $\Delta^4/\sigma^2$ that blows up as $\sigma \to 0$: far from the optimum, a nearly deterministic Gaussian policy gets an almost useless REINFORCE signal. A baseline helps (the term comes from the large mean reward), but cannot remove the $1/\sigma^2$ scaling of the score. The deterministic policy gradient uses $\nabla_a R(a)\vert_{a = \mu} = -2(\mu - c)$ directly: the exact gradient with zero variance, at the price of needing $\nabla_a q$, that is, a differentiable critic.
{{< /details >}}

{{< thm kind="exercise" label="ex:pg-discount" >}}
Most implementations of {{< xref "alg:pg-reinforce" "full" >}} and {{< xref "alg:pg-actor-critic" "full" >}} with $\gamma < 1$ omit the factor $\gamma^t$ (the variable $I$). Using {{< eqref "eq:pg-eta" >}}, describe what the expected update then is, and argue why it is not, in general, the gradient of $J(\boldsymbol{\theta}) = v_{\pi_{\boldsymbol{\theta}}}(s_0)$.
{{< /thm >}}

{{< details summary="Solution" >}}
Without $\gamma^t$ the expected update over an episode is $\mathbb{E}_\pi\bigl[\sum_t q_\pi(S_t, A_t)\nabla\ln\pi(A_t \mid S_t)\bigr] = \sum_s \eta_1(s)\sum_a q_\pi(s, a)\nabla\pi(a \mid s)$, where $\eta_1$ counts visits *undiscounted* while $q_\pi$ is still discounted. The theorem's proof shows that the gradient of the discounted objective has weights $\eta_\gamma$, so the two differ whenever states are visited at different times. The common update is the gradient of no fixed function in general: the discount factor appears twice in {{< xref "thm:pg-theorem" "full" >}}, in $q_\pi$ and in $\eta$, and the implementation keeps one of them. Nota and Thomas showed that the resulting vector field is not the gradient of any function, call such methods semi-gradient, and construct an MDP on which they converge to the worst policy.{{< cite "nota2020" >}} In practice $\gamma$ is usually best viewed as a variance-reduction device for the undiscounted objective, with $\eta_1$ the "right" weighting and $q_\pi$ a biased critic.
{{< /details >}}
