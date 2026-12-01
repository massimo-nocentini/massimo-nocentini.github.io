---
title: "Value Function Approximation"
linkTitle: "Value Function Approximation"
weight: 100
label: "ch:vfa"
---

{{< newthought "Backgammon has about $10^{20}$ states and Go about $10^{170}$:" />}} no table can hold their values, and no agent visits more than a vanishing fraction of them. The way out is to **generalize** — to represent the value function by a parameterized family $\hat V(s; w)$ with far fewer parameters than states, so that what is learned at the visited states transfers to the others.{{< cite "mannor2025,bertsekas1996" >}} This chapter asks what the tabular algorithms of the previous chapters become under approximation. The central object is the **projected Bellman equation**, whose solution temporal-difference methods compute: it exists and is close to the best approximation when the data come from the policy being evaluated; when they do not, the operator need not contract, and the solution can fail to exist or be an unstable fixed point that sends TD to infinity. On top of evaluation, we build approximate policy iteration, whose errors stay bounded, and approximate value iteration — fitted Q-iteration and the deep Q-network — which works remarkably well in practice with far weaker guarantees.

## Approximation Architectures {#sec:vfa-architectures}

There are four broad strategies for large problems: act **myopically** on the immediate reward; **look ahead**, simulating a few steps from the current state and re-planning at every step (model predictive control); approximate the **policy** directly, the subject of {{< xref "ch:pg" "full" >}}; or approximate the **value function**, the subject of this chapter. In practice they are combined — a short lookahead with an approximate value at the leaves is the recipe of AlphaZero.

A **linear architecture**{{< index "linear function approximation" >}} represents values by $d$ features:

$$
\hat V(s; w) = w^\top\phi(s), \qquad \hat Q(s, a; w) = w^\top\phi(s, a), \label{eq:vfa-linear}
$$

with feature vectors $\phi(s) \in \mathbb{R}^d$ such as radial basis functions or indicators of regions (tile coding); for finitely many actions, $\phi(s, a)$ can copy $\phi(s)$ into the block of action $a$. Writing $\boldsymbol{\Phi}$ for the $\lvert\mathcal{S}\rvert \times d$ matrix with rows $\phi(s)^\top$, the representable value functions form the subspace $\{\boldsymbol{\Phi}w\}$. Indicator features of single states give $\boldsymbol{\Phi} = \mathbf{I}$, the **tabular** case: every result of this chapter must reduce to the tabular one there, a useful sanity check. Neural networks, decision trees and nearest neighbors are other architectures; the algorithms extend to them, the guarantees mostly do not.

How good must an approximate value be? If $\lVert\hat V - V^*\rVert_\infty \le \varepsilon$, the greedy policy $\hat\pi$ with respect to $\hat V$ satisfies $\lVert V^{\hat\pi} - V^*\rVert_\infty \le 2\gamma\varepsilon/(1 - \gamma)$: with $T^{\hat\pi}\hat V = T^*\hat V$ and all norms the max norm,

$$
\lVert V^{\hat\pi} - V^* \rVert \le \lVert T^{\hat\pi}V^{\hat\pi} - T^{\hat\pi}\hat V \rVert + \lVert T^*\hat V - T^*V^* \rVert \le \gamma\lVert V^{\hat\pi} - V^* \rVert + 2\gamma\varepsilon. \label{eq:vfa-greedy-error}
$$

Max-norm guarantees are rarely available with approximation, though; the natural guarantees are averages, weighted by how often states are visited.

## Approximate Policy Evaluation {#sec:vfa-evaluation}

### Least Squares and the Weighted Projection {#sec:vfa-least-squares}

Policy evaluation becomes supervised learning once we have labels. Given independent samples $(s_i, y_i)$ with $s_i \sim \xi$ and $\mathbb{E}[y_i \mid s_i] = V^\pi(s_i)$, of finite variance, linear least squares minimizes $\frac1N\sum_i(w^\top\phi(s_i) - y_i)^2$, by $\hat w = (\hat{\boldsymbol{\Phi}}^\top\hat{\boldsymbol{\Phi}})^{-1}\hat{\boldsymbol{\Phi}}^\top\hat Y$ (the rows of $\hat{\boldsymbol{\Phi}}$ are the $\phi(s_i)^\top$, the entries of $\hat Y$ the $y_i$) or by stochastic gradient descent, $w_{i+1} = w_i - \alpha_i(w_i^\top\phi(s_i) - y_i)\phi(s_i)$. If $\boldsymbol{\Phi}^\top\boldsymbol{\Xi}\boldsymbol{\Phi}$ is invertible, with $\boldsymbol{\Xi} = \operatorname{diag}(\xi)$, the first converges as $N \to \infty$ and the second, with Robbins–Monro step sizes, almost surely, to the minimizer of the expected loss $w_{\mathrm{LS}} = (\boldsymbol{\Phi}^\top\boldsymbol{\Xi}\boldsymbol{\Phi})^{-1}\boldsymbol{\Phi}^\top\boldsymbol{\Xi}V^\pi$. Geometrically, $\boldsymbol{\Phi}w_{\mathrm{LS}}$ is the **projection**{{< index "projection" >}}

$$
\Pi_\xi V = \boldsymbol{\Phi}(\boldsymbol{\Phi}^\top\boldsymbol{\Xi}\boldsymbol{\Phi})^{-1}\boldsymbol{\Phi}^\top\boldsymbol{\Xi}V \label{eq:vfa-projection}
$$

of $V$ onto the feature subspace in the weighted norm $\lVert z \rVert_\xi^2 = \sum_s\xi(s)z(s)^2$: the best representable approximation, measured where the states are sampled. Monte Carlo returns are unbiased labels, so Monte Carlo regression converges to $\Pi_\xi V^\pi$. The labels are noisy, though, and bootstrapping can trade noise for bias. In an undiscounted episodic problem with two parallel paths $s_1 \to s_3 \to \text{end}$ and $s_2 \to s_4 \to \text{end}$, started equally often, whose independent unit-variance rewards have means $1, 2, 0, \varepsilon$ at $s_1, s_2, s_3, s_4$, Monte Carlo estimates $V(s_1)$ from the episodes through $s_1$ alone, with variance $4/N$ after $N$ episodes; a bootstrapping method that represents $s_3$ and $s_4$ by a *single* shared feature pools all $N$ episodes, with variance $3/N$, but converges to $1 + \varepsilon/2$ instead of $1$.

### The Projected Bellman Equation {#sec:vfa-pbe}

Temporal-difference methods do not regress on $V^\pi$, which they do not know, but on their own one-step lookahead. Their fixed point, if any, satisfies the **projected Bellman equation**{{< index "projected Bellman equation" >}}

$$
\boldsymbol{\Phi}w = \Pi_\xi T^\pi(\boldsymbol{\Phi}w). \label{eq:vfa-pbe}
$$

It need not coincide with $\Pi_\xi V^\pi$, and need not even have a solution, unless $\xi$ is chosen well. The right choice is the distribution of the data of an on-policy learner.

{{< theorem note="The Projected Bellman Equation, On-Policy" label="thm:vfa-pbe" >}}
Let the chain of $\pi$ be irreducible with stationary distribution $\xi > 0$, and let $\boldsymbol{\Phi}$ have full column rank. Then $\Pi_\xi T^\pi$ is a $\gamma$-contraction in $\lVert\cdot\rVert_\xi$, so {{< eqref "eq:vfa-pbe" >}} has a unique solution $\boldsymbol{\Phi}w^*$, and

$$
\lVert V^\pi - \boldsymbol{\Phi}w^* \rVert_\xi \le \frac{1}{\sqrt{1 - \gamma^2}}\,\lVert V^\pi - \Pi_\xi V^\pi \rVert_\xi. \label{eq:vfa-pbe-bound}
$$
{{< /theorem >}}

{{< proof >}}
Three facts. (i) $\mathbf{P}_\pi$ is nonexpansive in $\lVert\cdot\rVert_\xi$: by Jensen's inequality and stationarity, $\lVert\mathbf{P}_\pi z\rVert_\xi^2 = \sum_i\xi_i\bigl(\sum_j p_{ij}z_j\bigr)^2 \le \sum_i\xi_i\sum_j p_{ij}z_j^2 = \sum_j\xi_j z_j^2$. (ii) $\Pi_\xi$ is an orthogonal projection for the inner product $\langle u, v\rangle_\xi = u^\top\boldsymbol{\Xi}v$, so the Pythagorean identity $\lVert J - \hat J\rVert_\xi^2 = \lVert J - \Pi_\xi J\rVert_\xi^2 + \lVert\Pi_\xi J - \hat J\rVert_\xi^2$ holds for every $\hat J$ in the subspace, and $\Pi_\xi$ is nonexpansive. (iii) Hence $\lVert\Pi_\xi T^\pi J_1 - \Pi_\xi T^\pi J_2\rVert_\xi \le \gamma\lVert\mathbf{P}_\pi(J_1 - J_2)\rVert_\xi \le \gamma\lVert J_1 - J_2\rVert_\xi$, and the Banach theorem gives the unique fixed point. For the bound, apply the Pythagorean identity with $J = V^\pi$ and $\hat J = \boldsymbol{\Phi}w^*$:
$\lVert V^\pi - \boldsymbol{\Phi}w^*\rVert_\xi^2 = \lVert V^\pi - \Pi_\xi V^\pi\rVert_\xi^2 + \lVert\Pi_\xi T^\pi V^\pi - \Pi_\xi T^\pi\boldsymbol{\Phi}w^*\rVert_\xi^2 \le \lVert V^\pi - \Pi_\xi V^\pi\rVert_\xi^2 + \gamma^2\lVert V^\pi - \boldsymbol{\Phi}w^*\rVert_\xi^2$.
{{< /proof >}}

The price of bootstrapping is the factor $1/\sqrt{1 - \gamma^2}$ in the bias, which can be large when $\gamma$ is close to one; the gain is variance. Setting the gradient of $\lVert\boldsymbol{\Phi}w - (r_\pi + \gamma\mathbf{P}_\pi\boldsymbol{\Phi}w^*)\rVert_\xi^2$ to zero at $w = w^*$ turns {{< eqref "eq:vfa-pbe" >}} into a linear system:

$$
\mathbf{A}w^* = b, \qquad \mathbf{A} = \boldsymbol{\Phi}^\top\boldsymbol{\Xi}(\mathbf{I} - \gamma\mathbf{P}_\pi)\boldsymbol{\Phi} = \mathbb{E}_{s \sim \xi, s' \sim \mathbf{P}_\pi(s, \cdot)}\bigl[\phi(s)(\phi(s) - \gamma\phi(s'))^\top\bigr], \qquad b = \boldsymbol{\Phi}^\top\boldsymbol{\Xi}r_\pi = \mathbb{E}_{s \sim \xi}[\phi(s)r_\pi(s)]. \label{eq:vfa-Ab}
$$

### Three Algorithms {#sec:vfa-td-algorithms}

The expectations in {{< eqref "eq:vfa-Ab" >}} can be estimated from one long trajectory of $\pi$, since by the ergodic theorem ({{< xref "thm:mc-kac" "full" >}}) time averages along it converge to averages over $\xi$. This gives three algorithms.

- **LSTD**{{< index "LSTD" >}} (least-squares TD) estimates $\hat{\mathbf{A}}_N = \frac1N\sum_t\phi(s_t)(\phi(s_t) - \gamma\phi(s_{t+1}))^\top$ and $\hat b_N = \frac1N\sum_t\phi(s_t)r_t$ and returns $\hat w_N = \hat{\mathbf{A}}_N^{-1}\hat b_N \to w^*$.{{< cite "bradtke1996" >}} With tabular features it computes the value in the maximum-likelihood model, like batch TD(0) ({{< xref "sec:mf-td" "full" >}}). The factor $1/N$ cancels in $\hat{\mathbf{A}}_N^{-1}\hat b_N$, and initializing the unnormalized sum at $\epsilon\mathbf{I}$ lets the Sherman–Morrison formula ({{< xref "lem:toolkit-sherman" "full" >}}) update its inverse in $O(d^2)$ per sample.
- **Projected value iteration** iterates $\boldsymbol{\Phi}w_{n+1} = \Pi_\xi T^\pi\boldsymbol{\Phi}w_n$, a contraction, by solving at each step a regression with targets $r_t + \gamma\phi(s_{t+1})^\top w_n$. Any regression method can replace the least-squares fit, but the contraction, and with it convergence, is then lost in general.
- **TD(0) with linear function approximation** takes one stochastic-gradient step on the squared temporal difference, treating the target as fixed:

$$
w_{t+1} = w_t + \alpha_t\bigl(r_t + \gamma\phi(s_{t+1})^\top w_t - \phi(s_t)^\top w_t\bigr)\phi(s_t). \label{eq:vfa-td}
$$

In general this is not the gradient of any function, and it is not a contraction in $w$, so the convergence proof of {{< xref "thm:mf-td" "full" >}} does not apply. The ODE method does.

{{< theorem note="Convergence of Linear TD(0)" label="thm:vfa-td" >}}
Replace $s_{t+1}$ in {{< eqref "eq:vfa-td" >}} by $s'_t \sim \mathbf{P}_\pi(s_t, \cdot)$, with the triples $(s_t, r_t, s'_t)$ independent across $t$, $s_t \sim \xi$ the stationary distribution of an irreducible chain, $\mathbb{E}[r_t \mid s_t] = r_\pi(s_t)$ of finite variance, $\boldsymbol{\Phi}$ of full column rank, and step sizes satisfying {{< eqref "eq:mf-robbins-monro" >}}. Then $w_t \to w^* = \mathbf{A}^{-1}b$ with probability one.
{{< /theorem >}}

{{< proof >}}
The update is $w_{t+1} = w_t + \alpha_t(b - \mathbf{A}w_t + \omega_t)$ with martingale-difference noise, $\mathbb{E}[\omega_t \mid \text{past}] = 0$ and $\mathbb{E}[\lVert\omega_t\rVert^2 \mid \text{past}] \le C_1 + C_2\lVert w_t\rVert^2$ on the finite state space, so by {{< xref "thm:mf-ode" "full" >}} it suffices that every eigenvalue of $\mathbf{A}$ has positive real part. First, $\boldsymbol{\Xi}(\mathbf{I} - \gamma\mathbf{P}_\pi)$ is positive definite: $z^\top\boldsymbol{\Xi}\mathbf{P}_\pi z \le \lVert z\rVert_\xi\lVert\mathbf{P}_\pi z\rVert_\xi \le \lVert z\rVert_\xi^2$ by Cauchy–Schwarz and fact (i) above, so $z^\top\boldsymbol{\Xi}(\mathbf{I} - \gamma\mathbf{P}_\pi)z \ge (1 - \gamma)\lVert z\rVert_\xi^2 > 0$ for $z \ne 0$. With $z = \boldsymbol{\Phi}\theta \ne 0$ for $\theta \ne 0$, $\theta^\top\mathbf{A}\theta > 0$. Finally, if $\mathbf{A}(x + iy) = (\alpha + i\beta)(x + iy)$, the real and imaginary parts give $\mathbf{A}x = \alpha x - \beta y$ and $\mathbf{A}y = \beta x + \alpha y$, so $x^\top\mathbf{A}x + y^\top\mathbf{A}y = \alpha(x^\top x + y^\top y)$, and $\alpha > 0$.
{{< /proof >}}

With samples along a single trajectory the noise is correlated, and the same conclusion needs a finer argument that exploits mixing.{{< cite "tsitsiklis1997" >}} In episodic problems, the value of the terminal state must be set to zero explicitly: with approximation, updates at other states change $\hat V(\text{terminal})$ too, and nothing would correct it.

### The Deadly Triad {#sec:vfa-deadly-triad}

The on-policy assumption in {{< xref "thm:vfa-pbe" "full" >}} is essential. Take two states with the single feature values $\phi(1) = 1$ and $\phi(2) = 2$, so $\hat V = (w, 2w)$, zero rewards, and both states moving to state $2$; then $V^\pi = 0$, exactly representable by $w = 0$. If the updates are made at state $1$ only — off-policy data — the expected update is $w \leftarrow w + \alpha(2\gamma w - w)$, which multiplies $w$ by $1 + \alpha(2\gamma - 1)$ and diverges from any $w_0 \ne 0$ whenever $\gamma > 1/2$ — although $w^* = 0$ is the unique solution of the projected equation, it is unstable. Bootstrapping, function approximation and off-policy data, safe in any pair, together make TD unstable: the **deadly triad**.{{< cite "tsitsiklis1997,sutton2018" >}}

{{< marginnote >}}The two-state example: $\mathbf{A} = \boldsymbol{\Phi}^\top\mathbf{D}(\mathbf{I} - \gamma\mathbf{P})\boldsymbol{\Phi}$ for a general weighting $\mathbf{D} = \operatorname{diag}(d_1, d_2)$ of the updates.{{< /marginnote >}}

```js
const triadA = await show`With[{Phi = {{1}, {2}}, P = {{0, 1}, {0, 1}}}, Simplify[Transpose[Phi] . DiagonalMatrix[{Subscript[d, 1], Subscript[d, 2]}] . (IdentityMatrix[2] - \[Gamma] P) . Phi]]`
```

$$
\mathbf{A} =
\left(
\begin{array}{c}
 (1-2 \gamma ) d_1-4 (-1+\gamma ) d_2 \\
\end{array}
\right)
$$

{{< marginnote >}}On-policy, $\mathbf{D} = \operatorname{diag}(0, 1)$ holds the stationary distribution of the chain (state $1$ is transient) and $\mathbf{A} = 4(1 - \gamma) > 0$: TD converges. Even the positive weighting $d_1 = d_2 = \tfrac12$ gives $\mathbf{A} = \tfrac52 - 3\gamma < 0$ for $\gamma > 5/6$. With updates only at state $1$, $\mathbf{A} = 1 - 2\gamma$, negative for $\gamma > 1/2$: the ODE $\dot w = -\mathbf{A}w$ is unstable and TD diverges.{{< /marginnote >}}

```js
await show`{${triadA} /. {Subscript[d, 1] -> 0, Subscript[d, 2] -> 1}, ${triadA} /. {Subscript[d, 1] -> 1, Subscript[d, 2] -> 0}}`
```

$$
\bigl(\mathbf{A}_{\text{on}},\ \mathbf{A}_{\text{off}}\bigr) =
\left\{\left(
\begin{array}{c}
 -4 (-1+\gamma ) \\
\end{array}
\right),\left(
\begin{array}{c}
 1-2 \gamma  \\
\end{array}
\right)\right\}
$$

{{< fig src="images/rl-foundations/vfa-triad.svg" label="fig:vfa-triad" alt="The weight w against the iteration from 0 to 60, starting at 1. On a logarithmic scale, a blue line for on-policy updates decreases steadily, to about 0.09 by iteration 60. A red line for updates at state 1 only increases steadily, past 100 by iteration 60." short="Linear TD(0) on- and off-policy in the two-state example" >}}Expected linear TD(0) updates in the two-state example, $\gamma = 0.9$, step $\alpha = 0.1$, from $w_0 = 1$: on-policy (blue), $w$ is multiplied by $1 - 0.4\alpha$ at each step and tends to the correct value $0$; off-policy, with updates at state $1$ only (red), it is multiplied by $1 + 0.8\alpha$ and diverges, although the true value function is exactly representable.{{< /fig >}}

### In Wolfram Language {#sec:vfa-wl-pbe}

On a three-state chain with two features, the projected Bellman equation and its bound can be computed exactly.

{{< marginnote >}}A three-state chain, its rewards and two features: a constant and a linear one.{{< /marginnote >}}

```js
const vfaM = await show`{{{1/2, 1/2, 0}, {0, 1/2, 1/2}, {1/2, 0, 1/2}}, {1, 0, 2}, {{1, 1}, {1, 2}, {1, 3}}}`
```

$$
(\mathbf{P}_\pi,\ r_\pi,\ \boldsymbol{\Phi}) =
\left\{\left(
\begin{array}{ccc}
 \frac{1}{2} & \frac{1}{2} & 0 \\
 0 & \frac{1}{2} & \frac{1}{2} \\
 \frac{1}{2} & 0 & \frac{1}{2} \\
\end{array}
\right),\{1,0,2\},\left(
\begin{array}{cc}
 1 & 1 \\
 1 & 2 \\
 1 & 3 \\
\end{array}
\right)\right\}
$$

{{< marginnote >}}With the stationary distribution $\xi$ uniform, as the matrix is doubly stochastic, the TD fixed point $w^* = \mathbf{A}^{-1}b$ as a function of $\gamma$.{{< /marginnote >}}

```js
const vfaW = await show`With[{P = ${vfaM}[[1]], r = ${vfaM}[[2]], Phi = ${vfaM}[[3]], Xi = IdentityMatrix[3]/3}, Simplify[Inverse[Transpose[Phi] . Xi . (IdentityMatrix[3] - \[Gamma] P) . Phi] . Transpose[Phi] . Xi . r]]`
```

$$
w^* =
\left\{\frac{3 \gamma }{4-5 \gamma +\gamma ^2},-\frac{2}{-4+\gamma }\right\}
$$

{{< marginnote >}}At $\gamma = 9/10$: the squared error of the TD solution $\lVert V^\pi - \boldsymbol{\Phi}w^*\rVert_\xi^2$, the bound $\lVert V^\pi - \Pi_\xi V^\pi\rVert_\xi^2/(1 - \gamma^2)$, and their ratio. The best approximation has squared error $1.406 \times 0.19 \approx 0.267$: the TD solution, at $0.335$, is worse, but well within the bound.{{< /marginnote >}}

```js
await show`With[{P = ${vfaM}[[1]], r = ${vfaM}[[2]], Phi = ${vfaM}[[3]], Xi = IdentityMatrix[3]/3, g = 9/10}, With[{V = Inverse[IdentityMatrix[3] - g P] . r, Pr = Phi . Inverse[Transpose[Phi] . Xi . Phi] . Transpose[Phi] . Xi}, With[{e1 = (V - Phi . (${vfaW} /. \[Gamma] -> g)) . Xi . (V - Phi . (${vfaW} /. \[Gamma] -> g)), e2 = (V - Pr . V) . Xi . (V - Pr . V)/(1 - g^2)}, N[{e1, e2, e1/e2}, 4]]]]`
```

$$
\bigl(\text{squared TD error},\ \text{squared bound},\ \text{ratio}\bigr) =
\{0.3346,1.406,0.2380\}
$$

## Approximate Policy Iteration {#sec:vfa-api}

Approximate policy iteration alternates an approximate evaluation $\hat V_k \approx V^{\pi_k}$ with an approximate improvement $\pi_{k+1} \approx \operatorname{greedy}(\hat V_k)$. Its errors do not accumulate.

{{< theorem note="Approximate Policy Iteration" label="thm:vfa-api" >}}
If $\lVert\hat V_k - V^{\pi_k}\rVert_\infty \le \delta$ and $\lVert T^{\pi_{k+1}}\hat V_k - T^*\hat V_k\rVert_\infty \le \varepsilon$ for all $k$, then

$$
\limsup_{k \to \infty}\lVert V^* - V^{\pi_k}\rVert_\infty \le \frac{\varepsilon + 2\gamma\delta}{(1 - \gamma)^2}.
$$
{{< /theorem >}}

{{< proof >}}
Let $a = \varepsilon + 2\gamma\delta$ and write inequalities componentwise. Using the two assumptions and that $T^{\pi_{k+1}}$ and $T^*$ are $\gamma$-contractions,

$$
T^{\pi_{k+1}}V^{\pi_k} \ge T^{\pi_{k+1}}\hat V_k - \gamma\delta \ge T^*\hat V_k - \varepsilon - \gamma\delta \ge T^*V^{\pi_k} - a \ge V^{\pi_k} - a. \label{eq:vfa-api-step}
$$

By the performance difference identity {{< eqref "eq:disc-performance-difference" >}}, $V^{\pi_{k+1}} - V^{\pi_k} = (\mathbf{I} - \gamma\mathbf{P}_{\pi_{k+1}})^{-1}(T^{\pi_{k+1}}V^{\pi_k} - V^{\pi_k}) \ge -\frac{a}{1 - \gamma}$, since the inverse has nonnegative entries and row sums $1/(1 - \gamma)$: a new policy can be worse, but by a bounded amount. Then

$$
V^* - V^{\pi_{k+1}} = \bigl(V^* - T^{\pi_{k+1}}V^{\pi_k}\bigr) + \gamma\mathbf{P}_{\pi_{k+1}}\bigl(V^{\pi_k} - V^{\pi_{k+1}}\bigr) \le \bigl(T^*V^* - T^*V^{\pi_k} + a\bigr) + \frac{\gamma a}{1 - \gamma} \le \gamma\lVert V^* - V^{\pi_k}\rVert + \frac{a}{1 - \gamma},
$$

using {{< eqref "eq:vfa-api-step" >}} for the first bracket. As $V^* - V^{\pi_{k+1}} \ge 0$, this bounds its max norm, and iterating the recursion $e_{k+1} \le \gamma e_k + a/(1 - \gamma)$ gives the claim.
{{< /proof >}}

The policies need not converge — they may oscillate within the bound — and the factor $1/(1 - \gamma)^2$ is the price of max-norm errors. If the improvement is an approximate $T$-step lookahead — greedy with respect to $(T^*)^{T-1}\hat V_k$, $\lVert T^{\pi_{k+1}}(T^*)^{T-1}\hat V_k - (T^*)^T\hat V_k\rVert_\infty \le \varepsilon$ — the same proof with $(T^*)^{T-1}V^{\pi_k}$ in place of $V^{\pi_k}$ and the $\gamma^T$-contraction $(T^*)^T$ gives $\frac{\varepsilon + 2\gamma^T\delta}{(1 - \gamma)(1 - \gamma^T)}$: deeper search dampens value errors geometrically.{{< sidenote >}}The source states this bound with the condition $\lVert T^{\pi_{k+1}}\hat V_k - (T^*)^T\hat V_k\rVert \le \varepsilon$, which fails even for an exact lookahead because the two sides back up different numbers of steps, and keeps $2\gamma\delta$ in the numerator.{{< /sidenote >}}

How is the improvement step done when the states are too many? **Classification-based policy iteration** computes the greedy action at sampled states, using the model, and fits a parametric policy, for instance a softmax $\pi(a \mid s; w') \propto e^{w'^\top\phi(s, a)}$, by maximum likelihood. **Monte Carlo tree search**{{< index "Monte Carlo tree search" >}} approximates the $T$-step lookahead itself: it grows a search tree from the current state, choosing at each node the action that maximizes $Q(s, a) + B(s, a)$ with an exploration bonus — $c\sqrt{\log\bigl(\sum_b N(s, b)\bigr)/N(s, a)}$ in UCT, which tries unvisited actions first,{{< cite "kocsis2006" >}} or $c\,\pi(a \mid s)\sqrt{\sum_b N(s, b)}/(1 + N(s, a))$ in AlphaZero, where the policy network $\pi$ steers the search — and evaluates the leaves with the value network.{{< cite "silver2017,silver2018" >}} AlphaGo Zero is exactly this approximate policy iteration with neural networks: the search improves the network's policy, the network is trained to imitate the search and to predict the outcome, and games are generated by self-play against the current policy.

Without a model, the improvement step needs action values. **SARSA with function approximation** interleaves evaluation of $\hat Q(s, a; w)$ with $\varepsilon$-greedy improvement. **LSPI** (least-squares policy iteration) works on a fixed batch: since $Q^{\pi_{\text{greedy}}}(s, a) = r(s, a) + \gamma\mathbb{E}[Q^{\pi_{\text{greedy}}}(s', \pi_{\text{greedy}}(s'))]$ involves the policy only at the next state, LSTD for action values, $w_k = \hat{\mathbf{A}}_k^{-1}\hat b$ with $\hat{\mathbf{A}}_k = \frac1N\sum_t\phi(s_t, a_t)\bigl(\phi(s_t, a_t) - \gamma\phi(s_{t+1}, a^*_{t+1})\bigr)^\top$, $\hat b = \frac1N\sum_t\phi(s_t, a_t)r_t$ and $a^*_{t+1}$ greedy for $w_{k-1}$, evaluates each new greedy policy on the same data. Because the batch is fixed, these evaluations are off-policy: $\mathbf{A}_k$ need not be positive definite, or even invertible (regularization is used in practice), and {{< xref "thm:vfa-pbe" "full" >}} does not apply.{{< cite "lagoudakis2003" >}}

## Approximate Value Iteration {#sec:vfa-avi}

Approximate value iteration aims directly at $Q^*$, through the projected optimality equation $\boldsymbol{\Phi}w = \Pi T^*\boldsymbol{\Phi}w$. Here the two halves no longer fit: $T^*$ contracts in the max norm, $\Pi_\xi$ is nonexpansive in $\lVert\cdot\rVert_\xi$, and their composition need not contract in either, so the equation may have no solution. (Approximators that are averages of values, such as $k$-nearest neighbors — **averagers** — are max-norm nonexpansive and do preserve the contraction.{{< cite "gordon1995" >}}) The algorithms nonetheless work well in practice.

- **Q-learning with function approximation** takes semi-gradient steps $w \leftarrow w + \alpha\bigl(r_t + \gamma\max_a\hat Q(s_{t+1}, a; w) - \hat Q(s_t, a_t; w)\bigr)\nabla_w\hat Q(s_t, a_t; w)$.
- **Fitted Q-iteration** solves, on a fixed batch, the sequence of regression problems with targets $r_t + \gamma\max_a\hat Q(s_{t+1}, a; w_k)$, using any regression method.{{< cite "ernst2005,riedmiller2005" >}}

The contrast with LSPI is instructive. For linear features, with $a^*_{t+1}$ greedy for $w_k$, fitted Q-iteration sets $w_{k+1} = \operatorname{argmin}_w\sum_t\bigl(w^\top\phi(s_t, a_t) - r_t - \gamma w_k^\top\phi(s_{t+1}, a^*_{t+1})\bigr)^2$, with the next-state weights *frozen* at $w_k$, while LSPI solves the fixed-point equation $\sum_t\phi(s_t, a_t)\bigl(w^\top\phi(s_t, a_t) - r_t - \gamma w^\top\phi(s_{t+1}, a^*_{t+1})\bigr) = 0$ — the projected equation, not the minimization of the squared residual with $w$ on both sides, which would be biased in stochastic problems. With tabular features, fitted Q-iteration is value iteration and LSPI is policy iteration, both on the empirical model.

The **deep Q-network** (DQN) made Q-learning work with deep networks on Atari games, from pixels, using two stabilizing devices that interpolate between online Q-learning and fitted Q-iteration:{{< cite "mnih2015" >}} a **replay buffer**, from which minibatches are sampled uniformly to break the correlation between consecutive updates, and a **target network**, a copy $\bar w$ of the weights held fixed for many updates and used in the targets $r + \gamma\max_a\hat Q(s', a; \bar w)$, which makes each phase between copies a regression problem, as in fitted Q-iteration.

{{< thm kind="algorithm" note="Deep Q-Network (DQN)" label="alg:vfa-dqn" >}}
**Input:** buffer capacity $M$, minibatch size $B$, target period $K$, initial weights $w$.
**Initialize:** $\bar w \leftarrow w$; empty replay buffer $\mathcal{D}$.

1. For $t = 0, 1, \dots$:
   1. in state $s_t$, take an $\varepsilon$-greedy action $a_t$ for $\hat Q(s_t, \cdot; w)$; observe $r_t, s_{t+1}$; store $(s_t, a_t, r_t, s_{t+1})$ in $\mathcal{D}$, evicting the oldest transition if $\lvert\mathcal{D}\rvert = M$;
   2. sample a minibatch of $B$ transitions $(s_i, a_i, r_i, s'_i)$ from $\mathcal{D}$, with targets $y_i = r_i + \gamma\max_a\hat Q(s'_i, a; \bar w)$ (or $y_i = r_i$ if $s'_i$ is terminal);
   3. take a gradient descent step on $\frac1B\sum_i\bigl(\hat Q(s_i, a_i; w) - y_i\bigr)^2$;
   4. every $K$ steps, set $\bar w \leftarrow w$.
{{< /thm >}}

## Beyond the Book {#sec:vfa-beyond}

**Taming the deadly triad.** Gradient-TD methods minimize the off-policy projected Bellman error $\lVert\Pi_\mu T^\pi\boldsymbol{\Phi}w - \boldsymbol{\Phi}w\rVert_\mu^2$, weighted by the behavior distribution $\mu$, by a two-timescale stochastic gradient method in which a second set of weights estimates a correction term, and so converge off-policy with linear features whenever the projected equation has a unique solution;{{< cite "sutton2009" >}} emphatic TD reweights the updates so that the off-policy $\mathbf{A}$ becomes positive definite.{{< cite "sutton2016" >}} In deep reinforcement learning, double Q-learning, prioritized replay, multi-step targets and distributional heads, combined in Rainbow, made DQN far more reliable.{{< cite "vanhasselt2016,hessel2018" >}}

**When does approximation make learning tractable?** In an episodic problem of horizon $H$ with rewards in $[0, 1]$, if the transitions and rewards are linear in known $d$-dimensional features (a *linear MDP*), optimism with least-squares value iteration, LSVI-UCB, has regret $\tilde O(\sqrt{d^3H^3N})$ over $N$ steps, independent of the numbers of states and actions.{{< cite "jin2020linear" >}} But mere *realizability* is not enough: even if $Q^*$ is exactly linear in known features, Weisz, Amortila and Szepesvári proved that planning with a simulator can require a number of queries exponential in $\min(d, H)$.{{< cite "weisz2021" >}} Structural conditions such as low Bellman rank, which bound how the Bellman errors of the function class interact, characterize much of what is efficiently learnable.{{< cite "jiang2017" >}}

## Exercises {#sec:vfa-exercises}

{{< thm kind="exercise" label="ex:vfa-tabular" >}}
Show that with tabular features and $\xi > 0$, $\Pi_\xi = \mathbf{I}$, the projected Bellman equation is the Bellman equation, and linear TD(0) is tabular TD(0) with a step size $\alpha_t$ shared by all states.
{{< /thm >}}

{{< details summary="Solution" >}}
With $\boldsymbol{\Phi} = \mathbf{I}$, $\Pi_\xi = (\boldsymbol{\Xi})^{-1}\boldsymbol{\Xi} = \mathbf{I}$ whenever $\xi > 0$, so {{< eqref "eq:vfa-pbe" >}} is $w = T^\pi w$ and $w^* = V^\pi$; the bound {{< eqref "eq:vfa-pbe-bound" >}} is $0 \le 0$. In {{< eqref "eq:vfa-td" >}}, $\phi(s_t) = e_{s_t}$, so only the coordinate $w(s_t) = \hat V(s_t)$ changes, by $\alpha_t$ times the temporal difference.
{{< /details >}}

{{< thm kind="exercise" label="ex:vfa-pbe-weaker" >}}
Derive the weaker bound $\lVert V^\pi - \boldsymbol{\Phi}w^*\rVert_\xi \le \frac{1}{1 - \gamma}\lVert V^\pi - \Pi_\xi V^\pi\rVert_\xi$ from the triangle inequality, and check that it is indeed weaker than {{< eqref "eq:vfa-pbe-bound" >}}.
{{< /thm >}}

{{< details summary="Solution" >}}
$\lVert V^\pi - \boldsymbol{\Phi}w^*\rVert_\xi \le \lVert V^\pi - \Pi_\xi V^\pi\rVert_\xi + \lVert\Pi_\xi T^\pi V^\pi - \Pi_\xi T^\pi\boldsymbol{\Phi}w^*\rVert_\xi \le \lVert V^\pi - \Pi_\xi V^\pi\rVert_\xi + \gamma\lVert V^\pi - \boldsymbol{\Phi}w^*\rVert_\xi$; rearrange. It is weaker because $1 - \gamma^2 = (1 - \gamma)(1 + \gamma) \ge (1 - \gamma)^2$, so $1/\sqrt{1 - \gamma^2} \le 1/(1 - \gamma)$.

{{< marginnote >}}The ratio of the two constants, $(1 - \gamma)/\sqrt{1 - \gamma^2} = \sqrt{(1 - \gamma)/(1 + \gamma)}$, at $\gamma = 0.9$ and $0.99$.{{< /marginnote >}}

```js
await show`N[Table[(1 - g)/Sqrt[1 - g^2], {g, {9/10, 99/100}}], 3]`
```

$$
\sqrt{(1 - \gamma)/(1 + \gamma)} =
\{0.229,0.0709\}
$$
{{< /details >}}
