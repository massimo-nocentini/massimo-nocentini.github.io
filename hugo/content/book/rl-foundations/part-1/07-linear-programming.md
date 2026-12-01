---
title: "Linear Programming"
linkTitle: "Linear Programming"
weight: 70
label: "ch:lp"
---

{{< newthought "Value iteration and policy iteration" />}} are special-purpose methods; the planning problem can also be handed to a general one. The Bellman optimality equation is a system of maxima of linear functions, and a maximum is the smallest number above all its arguments — so $V^*$ is the smallest solution of a system of linear *inequalities*, and that is a linear program.{{< cite "mannor2025,manne1960,depenoux1963" >}} The dual of that program is even more interesting than the program itself: its variables are the **occupancy measures** that appeared in {{< xref "sec:ddp-policies" "full" >}}, and its constraints say exactly which occupancy measures a policy can produce. This chapter derives both programs, proves their correspondence with value functions and policies, and uses the occupancy view to solve a problem that dynamic programming cannot: optimization under constraints.

## Linear Programs and Duality {#sec:lp-background}

A **linear program**{{< index "linear program" >}} optimizes a linear function over a polyhedron. We use the pair

$$
\min_{v}\ b^\top v \ \text{ subject to } \ \mathbf{A}v \ge c, \qquad\qquad \max_{x}\ c^\top x \ \text{ subject to } \ \mathbf{A}^\top x = b,\ x \ge 0, \label{eq:lp-pair}
$$

where $v$ is free. **Weak duality** is one line: for feasible $v$ and $x$, $c^\top x \le (\mathbf{A}v)^\top x = v^\top\mathbf{A}^\top x = b^\top v$. **Strong duality** says that if either program has a finite optimum, both do and the optima are equal; and **complementary slackness** says that feasible $v, x$ are both optimal if and only if $x_i > 0$ only where the $i$-th inequality is tight, $(\mathbf{A}v)_i = c_i$. If the feasible polyhedron of the maximization is bounded, an optimum is attained at a vertex. Linear programs are solved by Dantzig's simplex method, which moves between adjacent vertices and is fast in practice though exponential in the worst case, and by interior-point methods, which run in polynomial time.

## The Value Linear Program {#sec:lp-value}

Fix a discounted MDP and a vector $\mu$ of **state weights** with $\mu(s) > 0$ for all $s$ and $\sum_s \mu(s) = 1$, which we may read as an initial distribution.

{{< theorem note="The Value LP" label="thm:lp-value" >}}
$V^*$ is the unique optimal solution of

$$
\min_{V \in \mathbb{R}^{\mathcal{S}}}\ \sum_s \mu(s)V(s) \quad \text{subject to} \quad V(s) \ge r(s, a) + \gamma\sum_{s'}p(s' \mid s, a)V(s') \quad \text{for all } s, a. \label{eq:lp-value}
$$
{{< /theorem >}}

{{< proof >}}
The constraints say $V \ge T^*V$. If $V$ is feasible, monotonicity of $T^*$ gives $V \ge T^*V \ge (T^*)^2V \ge \dots \to V^*$, so $V \ge V^*$ componentwise; and $V^*$ itself is feasible. Hence $\sum_s \mu(s)V(s) \ge \sum_s \mu(s)V^*(s)$ for every feasible $V$, with equality only if $V = V^*$, because every $\mu(s)$ is positive.
{{< /proof >}}

Every feasible point is an upper bound on $V^*$, and the program finds the lowest one. The positivity of $\mu$ matters: if $\mu(s) = 0$, nothing pushes $V(s)$ down, and the program determines $V^*$ only on the states that matter to the objective.{{< sidenote >}}The source minimizes $z(s_0)$ for a single initial state and adds the constraint $z \ge 0$. The minimum then fixes $z = V^*$ only on the states reachable from $s_0$ under an optimal policy, contrary to its claim that the optimal $z$ satisfies the Bellman equation everywhere, and $z \ge 0$ makes the program infeasible-looking or wrong when rewards are negative. Both issues disappear with weights $\mu > 0$ and a free $V$, as here; the kernel shows the first one below.{{< /sidenote >}}

## The Occupancy Linear Program {#sec:lp-occupancy}

The program {{< eqref "eq:lp-value" >}} has the form {{< eqref "eq:lp-pair" >}}, with one inequality for each pair $(s, a)$, so its dual has one nonnegative variable $x(s, a)$ for each pair:

$$
\max_{x \ge 0}\ \sum_{s,a} r(s, a)\,x(s, a) \quad \text{subject to} \quad \sum_a x(s', a) - \gamma\sum_{s,a}p(s' \mid s, a)\,x(s, a) = \mu(s') \quad \text{for all } s'. \label{eq:lp-occupancy}
$$

The constraints are **flow conservation**: the discounted mass leaving $s'$ equals the mass injected there at time $0$ plus the discounted mass flowing in. Summing them over $s'$ gives $(1 - \gamma)\sum_{s,a}x(s, a) = 1$, so the feasible set is a bounded polytope. Its points are exactly the behaviors of stationary policies.

{{< theorem note="Occupancy Measures" label="thm:lp-occupancy" >}}
For a stationary policy $\pi$, the **discounted occupancy measure**{{< index "occupancy measure" >}}

$$
x^\pi(s, a) = \mathbb{E}^{\pi, \mu}\Bigl[\sum_{t \ge 0}\gamma^t\,\mathbb{1}[s_t = s, a_t = a]\Bigr]
$$

is feasible for {{< eqref "eq:lp-occupancy" >}}, and its objective is $\sum_s \mu(s)V^\pi(s)$. Conversely, every feasible $x$ is the occupancy measure of the stationary policy $\pi_x(a \mid s) = x(s, a)/\sum_{a'}x(s, a')$.
{{< /theorem >}}

{{< proof >}}
*Feasibility.* Let $d^\pi(s) = \sum_a x^\pi(s, a) = \bigl(\mu^\top\sum_t\gamma^t\mathbf{P}_\pi^t\bigr)(s) = \bigl(\mu^\top(\mathbf{I} - \gamma\mathbf{P}_\pi)^{-1}\bigr)(s)$; then $x^\pi(s, a) = d^\pi(s)\pi(a \mid s)$. The identity $d^{\pi\top}(\mathbf{I} - \gamma\mathbf{P}_\pi) = \mu^\top$ is the flow constraint, since $\sum_{s,a}p(s' \mid s, a)x^\pi(s, a) = (d^{\pi\top}\mathbf{P}_\pi)(s')$. The objective is $\sum_s d^\pi(s)r_\pi(s) = \mu^\top(\mathbf{I} - \gamma\mathbf{P}_\pi)^{-1}r_\pi = \mu^\top V^\pi$.

*Converse.* Let $x$ be feasible and $d(s) = \sum_a x(s, a)$. The constraint gives $d(s') \ge \mu(s') > 0$, so $\pi_x$ is well defined, and $x(s, a) = d(s)\pi_x(a \mid s)$. Substituting in the constraint, $d^\top(\mathbf{I} - \gamma\mathbf{P}_{\pi_x}) = \mu^\top$, whose unique solution is $d = d^{\pi_x}$; hence $x = x^{\pi_x}$.
{{< /proof >}}

So {{< eqref "eq:lp-occupancy" >}} maximizes $\mu^\top V^\pi$ over all stationary policies, written in coordinates in which the objective is *linear*: the value of a policy is not linear (nor concave) in $\pi$, but it is linear in $x^\pi$, and the set of occupancy measures is a polytope. Strong duality gives $\max_x r^\top x = \mu^\top V^*$, so the optimal policies recovered from optimal $x$ achieve $V^*$ on average under $\mu > 0$, hence everywhere. Complementary slackness says that $x^*(s, a) > 0$ only where the constraint of {{< eqref "eq:lp-value" >}} is tight at $V^*$, that is, only for **greedy** actions: the occupancy LP selects optimal actions. Its vertices are the occupancy measures of the stationary *deterministic* policies, so a simplex method returns a deterministic optimal policy, and policy iteration is a simplex method that pivots in many states at once.{{< cite "ye2011" >}}

The finite-horizon problem has the same structure, with time-indexed variables $x_t(s, a)$, the flow constraints $\sum_a x_{t+1}(s', a) = \sum_{s,a}p_t(s' \mid s, a)x_t(s, a)$ and $\sum_a x_0(s, a) = \mu(s)$, and the backward Bellman inequalities $V_t(s) \ge r_t(s, a) + \sum_{s'}p_t(s' \mid s, a)V_{t+1}(s')$ in the dual; the occupancy measures are those of {{< xref "sec:ddp-policies" "full" >}}, and the feasibility theorem is {{< xref "prop:fh-markov" "full" >}} in another guise.

## Constrained MDPs {#sec:lp-cmdp}

Linear programming earns its place when the objective is not the only requirement. In a **constrained MDP**{{< index "constrained MDP" >}} each pair $(s, a)$ also incurs a cost $c(s, a)$, and the discounted cost must stay within a budget $C$:

$$
\max_\pi\ \mu^\top V^\pi_r \quad \text{subject to} \quad \mu^\top V^\pi_c \le C.
$$

The constraint couples all the states, and the problem has no Bellman equation; but in occupancy coordinates both the objective and the constraint are linear, so it is the linear program {{< eqref "eq:lp-occupancy" >}} with the single additional constraint $\sum_{s,a}c(s, a)x(s, a) \le C$.{{< cite "altman1999" >}} An optimal solution at a vertex of the new polytope can have one more positive coordinate than before, so an optimal policy may have to **randomize**, in one state for a single constraint; in general no deterministic policy is optimal. Lagrangian duality turns the problem back into an unconstrained MDP with reward $r - \lambda c$ for the right multiplier $\lambda \ge 0$, which is how constrained reinforcement learning is usually done.

### In Wolfram Language {#sec:lp-wl}

We return to the two-state MDP of {{< xref "ex:disc-two-state" "full" >}} with $\gamma = \tfrac12$. The variables of the occupancy LP are ordered $x(s_1, a_1), x(s_1, a_2), x(s_2, \cdot)$.

{{< marginnote >}}The value LP {{< eqref "eq:lp-value" >}} with $\mu = (\tfrac12, \tfrac12)$, solved in exact arithmetic: the three constraints are the two actions in $s_1$ and the single action in $s_2$. The solution is $V^* = (20/21, 40/21)$.{{< /marginnote >}}

```js
const lpV = await show`LinearOptimization[v1/2 + v2/2, {v1 >= v2/2, v1 >= (v2/10 + 9 v1/10)/2, v2 >= 1 + (9 v2/10 + v1/10)/2}, {v1, v2}]`
```

$$
V^* =
\left\{\text{v1}\to \frac{20}{21},\text{v2}\to \frac{40}{21}\right\}
$$

{{< marginnote >}}The occupancy LP {{< eqref "eq:lp-occupancy" >}}: maximize the reward $x(s_2)$ subject to flow conservation. The optimum puts no mass on $a_2$ — only the greedy action is used — and its value $r^\top x^* = 10/7$ equals $\mu^\top V^* = \tfrac12(20/21 + 40/21)$, by strong duality.{{< /marginnote >}}

```js
const lpX = await show`With[{sol = LinearOptimization[-x3, {x1 + x2 - (9 x2/10 + x3/10)/2 == 1/2, x3 - (x1 + x2/10 + 9 x3/10)/2 == 1/2, x1 >= 0, x2 >= 0, x3 >= 0}, {x1, x2, x3}]}, {sol, x3 /. sol}]`
```

$$
\bigl(x^*,\ r^\top x^*\bigr) =
\left\{\left\{\text{x1}\to \frac{4}{7},\text{x2}\to 0,\text{x3}\to \frac{10}{7}\right\},\frac{10}{7}\right\}
$$

{{< marginnote >}}{{< xref "thm:lp-occupancy" "full" >}} symbolically: for the policy $\pi_x$ (action $a_1$ with probability $x$), the occupancy $x^\pi(s, a) = d^\pi(s)\pi(a \mid s)$ with $d^\pi = \mu^\top(\mathbf{I} - \gamma\mathbf{P}_x)^{-1}$ satisfies both flow constraints identically in $x$.{{< /marginnote >}}

```js
await show`With[{d = {1/2, 1/2} . Inverse[IdentityMatrix[2] - 1/2 {{9/10 (1 - x), x + (1 - x)/10}, {1/10, 9/10}}]}, With[{x1 = d[[1]] x, x2 = d[[1]] (1 - x), x3 = d[[2]]}, Simplify[{x1 + x2 - (9 x2/10 + x3/10)/2 - 1/2, x3 - (x1 + x2/10 + 9 x3/10)/2 - 1/2}]]]`
```

$$
\text{flow residuals} =
\{0,0\}
$$

{{< marginnote >}}The source's single-state objective on a three-state variant: a third state $s_3$, paying $1$ and returning to itself, is unreachable from $s_1$. Minimizing $z(s_1)$ alone happens to return $z(s_3) = 2 = V^*(s_3)$, but the optimal face is $\{z(s_1) = 20/21,\ z(s_2) = 40/21,\ z(s_3) \ge 2\}$: every $z(s_3) \ge 2$ is optimal, and the objective does not determine it.{{< /marginnote >}}

```js
await show`With[{cons = {z1 >= z2/2, z1 >= (z2/10 + 9 z1/10)/2, z2 >= 1 + (9 z2/10 + z1/10)/2, z3 >= 1 + z3/2}}, {Minimize[{z1, cons}, {z1, z2, z3}], Reduce[cons /. {z1 -> 20/21, z2 -> 40/21}, z3]}]`
```

$$
\bigl(\min z(s_1),\ \text{optimal face}\bigr) =
\left\{\left\{\frac{20}{21},\left\{\text{z1}\to \frac{20}{21},\text{z2}\to \frac{40}{21},\text{z3}\to 2\right\}\right\},\text{z3}\geq 2\right\}
$$

{{< marginnote >}}A constrained version: action $a_1$ in $s_1$ costs $1$, and the discounted cost from $\mu$ may not exceed $C = 1/4$. The optimal occupancy puts positive mass on *both* actions in $s_1$, so the only optimal policy is randomized: it plays $a_1$ with the probability shown last.{{< /marginnote >}}

```js
await show`With[{sol = LinearOptimization[-x3, {x1 + x2 - (9 x2/10 + x3/10)/2 == 1/2, x3 - (x1 + x2/10 + 9 x3/10)/2 == 1/2, x1 >= 0, x2 >= 0, x3 >= 0, x1 <= 1/4}, {x1, x2, x3}]}, {sol, x1/(x1 + x2) /. sol}]`
```

$$
\bigl(x^*_C,\ \pi(a_1 \mid s_1)\bigr) =
\left\{\left\{\text{x1}\to \frac{1}{4},\text{x2}\to \frac{9}{16},\text{x3}\to \frac{19}{16}\right\},\frac{4}{13}\right\}
$$

{{< fig src="images/rl-foundations/lp-polytope.svg" label="fig:lp-polytope" alt="The plane of V(s1) and V(s2). A shaded unbounded region, the feasible set of the value linear program, lies above two lines crossing at the point (20/21, 40/21). A short black curve from about (0.17, 1.83) to (0.95, 1.90), the values of all stationary policies, ends exactly at that corner. A red arrow marks the descent direction of the objective." short="The value LP and the policy values of a two-state MDP" >}}The value linear program of {{< xref "ex:disc-two-state" "full" >}} with $\gamma = \tfrac12$. The shaded region is the feasible set $V \ge T^*V$; its lowest corner in the direction $-\mu$ (red arrow) is $V^* = (20/21, 40/21)$. The black curve is the set of policy values $V^{\pi_x}$: every policy value lies weakly below $V^*$ and every feasible point weakly above it, and the two sets meet only at the optimum.{{< /fig >}}

## Beyond the Book {#sec:lp-beyond}

**Solving MDPs with first-order primal–dual methods.** The occupancy LP is a saddle-point problem $\min_V \max_x$ of a bilinear Lagrangian, and stochastic first-order methods can sample its gradients from a simulator instead of reading the whole transition kernel. Wang solved discounted MDPs this way to accuracy $\varepsilon$ with a number of samples nearly linear in the number of state–action pairs, sublinear in the size of the input,{{< cite "wang2020" >}} and Jin and Sidford obtained similar guarantees with stochastic mirror descent, for discounted and average-reward problems alike.{{< cite "jin2020" >}} With function approximation, the occupancy variables become ratios $x(s, a)/x_{\text{data}}(s, a)$ estimated from logged data: the DICE family of off-policy estimators, starting with DualDICE, solves the flow constraints of {{< eqref "eq:lp-occupancy" >}} from samples of a behavior policy.{{< cite "nachum2019" >}} The approximate linear program, which restricts $V$ in {{< eqref "eq:lp-value" >}} to a span of features, is the oldest of these ideas.{{< cite "defarias2003" >}}

**Strongly polynomial algorithms.** No strongly polynomial algorithm is known for general linear programs, but for MDPs with a fixed discount factor the simplex method with Dantzig's pivoting rule is strongly polynomial,{{< cite "ye2011" >}} and for *deterministic* MDPs it is strongly polynomial even when $\gamma$ is part of the input.{{< cite "post2015" >}}

## Exercises {#sec:lp-exercises}

{{< thm kind="exercise" label="ex:lp-total-mass" >}}
Show that every feasible $x$ of {{< eqref "eq:lp-occupancy" >}} has total mass $1/(1 - \gamma)$, and interpret $(1 - \gamma)x$ as a probability distribution over state–action pairs.
{{< /thm >}}

{{< details summary="Solution" >}}
Summing the constraint over $s'$, and using $\sum_{s'}p(s' \mid s, a) = 1$, gives $\sum_{s,a}x(s, a) - \gamma\sum_{s,a}x(s, a) = \sum_{s'}\mu(s') = 1$. The distribution $(1 - \gamma)x^\pi$ is the law of $(s_\tau, a_\tau)$ at an independent geometric time with $\Pr(\tau = t) = (1 - \gamma)\gamma^t$: the state–action pair at which a killed episode ({{< xref "sec:fh-criteria" "full" >}}) is interrupted.
{{< /details >}}

{{< thm kind="exercise" label="ex:lp-cmdp-lagrange" >}}
In the constrained example, find the multiplier $\lambda$ for which the unconstrained MDP with reward $r - \lambda c$ has both actions in $s_1$ optimal.
{{< /thm >}}

{{< details summary="Solution" >}}
With the reward $-\lambda$ for $a_1$ in $s_1$, both actions are optimal in $s_1$ exactly when their Q-values tie, $-\lambda + \gamma V(s_2) = \gamma(0.1V(s_2) + 0.9V(s_1))$, where $V$ is the value of either action (they coincide at a tie). Solving the Bellman equations with the tie gives $\lambda = 3/4$: for smaller multipliers $a_1$ is strictly better, for larger ones $a_2$, and at $\lambda = 3/4$ every mixture is optimal — including the randomized policy that meets the budget exactly.

{{< marginnote >}}The multiplier at which both actions are optimal: solve the two Bellman equations of the policy that uses $a_2$ (whose value equals the common value at a tie) together with the tie condition.{{< /marginnote >}}

```js
await show`Solve[{v1 == 1/2 (v2/10 + 9 v1/10), v2 == 1 + 1/2 (9 v2/10 + v1/10), -lam + v2/2 == 1/2 (v2/10 + 9 v1/10)}, {v1, v2, lam}]`
```

$$
\left\{\left\{\text{v1}\to \frac{1}{6},\text{v2}\to \frac{11}{6},\text{lam}\to \frac{3}{4}\right\}\right\}
$$
{{< /details >}}
