---
title: "Discounted Markov Decision Processes"
linkTitle: "Discounted MDPs"
weight: 50
label: "ch:disc"
---

{{< newthought "Over an infinite horizon" />}} the finite-horizon recursion has no last stage to start from, and a new principle is needed. For the discounted criterion it is the **contraction**: the Bellman operators shrink distances by the factor $\gamma$, so they have unique fixed points, the value functions, and iterating them from anywhere converges to those points geometrically fast.{{< cite "mannor2025,puterman1994,bertsekas1996" >}} This chapter proves Bellman's optimality equation, shows that a stationary deterministic policy is optimal, and analyzes the two classical algorithms, value iteration and policy iteration, ending with what is known about how many iterations policy iteration needs.

## The Discounted Criterion and Policy Evaluation {#sec:disc-evaluation}

Throughout, the MDP is stationary, with finite $\mathcal{S}$ and $\mathcal{A}$, rewards $r(s, a)$ with $\lvert r \rvert \le R_{\max}$, and a discount factor $\gamma \in (0, 1)$. The value of a policy $\pi$ and the optimal value are

$$
V^\pi(s) = \mathbb{E}^\pi_s\Bigl[\sum_{t=0}^\infty \gamma^t r(s_t, a_t)\Bigr], \qquad V^*(s) = \sup_{\pi \in \Pi_{\mathrm{HS}}} V^\pi(s). \label{eq:disc-value}
$$

The series converges absolutely, with $\lvert V^\pi(s) \rvert \le R_{\max}/(1 - \gamma)$. We write $\lVert v \rVert = \max_s \lvert v(s) \rvert$ for the max norm throughout. For a stationary policy $\pi$ — deterministic, or stochastic with $\pi(a \mid s)$ — write $r_\pi(s) = \sum_a \pi(a \mid s)\,r(s, a)$ and $\mathbf{P}_\pi$ for the transition matrix {{< eqref "eq:fh-induced-chain" >}}, with values and rewards as column vectors.

{{< proposition note="Policy Evaluation" label="prop:disc-evaluation" >}}
For a stationary policy $\pi$, $V^\pi$ is the unique solution of the **Bellman equation**{{< index "Bellman equation" >}}

$$
V = r_\pi + \gamma\mathbf{P}_\pi V, \qquad\text{namely}\qquad V^\pi = (\mathbf{I} - \gamma\mathbf{P}_\pi)^{-1}r_\pi = \sum_{t=0}^\infty (\gamma\mathbf{P}_\pi)^t r_\pi. \label{eq:disc-bellman-pi}
$$
{{< /proposition >}}

{{< proof >}}
Since $\mathbb{E}^\pi_s[r(s_t, a_t)] = ((\mathbf{P}_\pi)^t r_\pi)(s)$, the definition gives $V^\pi = \mathbf{M}r_\pi$ with $\mathbf{M} = \sum_{t \ge 0}(\gamma\mathbf{P}_\pi)^t$. This matrix series converges because $\lVert(\gamma\mathbf{P}_\pi)^t v\rVert \le \gamma^t\lVert v \rVert$ for every $v$, and multiplying it by $\mathbf{I} - \gamma\mathbf{P}_\pi$ on either side telescopes to $\mathbf{I}$. So $\mathbf{I} - \gamma\mathbf{P}_\pi$ is invertible with inverse $\mathbf{M}$ (a Neumann series), and $V^\pi = \mathbf{M}r_\pi$ is the unique solution.
{{< /proof >}}

The inverse $(\mathbf{I} - \gamma\mathbf{P}_\pi)^{-1}$ is worth a name: its entry $(s, s')$ is the expected discounted number of visits to $s'$ from $s$, and $(1 - \gamma)$ times a row of it is the **discounted occupancy measure** of $\pi$, the distribution of the state at a geometric random time $\tau \ge 0$ with $\Pr(\tau = t) = (1 - \gamma)\gamma^t$. Solving the linear system costs $O(\lvert\mathcal{S}\rvert^3)$. Alternatively, **iterative policy evaluation** $V_{n+1} = r_\pi + \gamma\mathbf{P}_\pi V_n$ computes $V_n = \sum_{t<n}(\gamma\mathbf{P}_\pi)^t r_\pi + (\gamma\mathbf{P}_\pi)^n V_0$, the $n$-step discounted return with terminal value $V_0$, and converges at rate $\gamma^n$.

## Contractions and the Bellman Operators {#sec:disc-contraction}

An operator $T : \mathbb{R}^d \to \mathbb{R}^d$ is a **$\beta$-contraction**{{< index "contraction" >}} for a norm $\lVert\cdot\rVert$ if $\lVert Tv - Tu \rVert \le \beta\lVert v - u \rVert$ for all $u, v$, with $\beta \in [0, 1)$. The **Banach fixed-point theorem** ({{< xref "thm:toolkit-banach" "full" >}}) says that a contraction has a unique fixed point $v^*$ and that $T^n v_0 \to v^*$ from every $v_0$, with $\lVert T^n v_0 - v^* \rVert \le \beta^n\lVert v_0 - v^* \rVert$. The two **Bellman operators** are

$$
T^\pi V = r_\pi + \gamma\mathbf{P}_\pi V, \qquad
(T^* V)(s) = \max_{a \in \mathcal{A}}\Bigl[r(s, a) + \gamma\sum_{s'} p(s' \mid s, a)V(s')\Bigr]. \label{eq:disc-operators}
$$

$T^\pi$ is affine, $T^*$ is not; both are **monotone**, $V \le U \Rightarrow TV \le TU$ componentwise, because $\mathbf{P}_\pi$ has nonnegative entries and a maximum of monotone functions is monotone; and both discount additive constants, $T(V + c\mathbf{1}) = TV + \gamma c\mathbf{1}$.

{{< theorem note="Contraction" label="thm:disc-contraction" >}}
$T^\pi$ and $T^*$ are $\gamma$-contractions in the max norm.
{{< /theorem >}}

{{< proof >}}
For $T^\pi$, $(T^\pi V - T^\pi U)(s) = \gamma\sum_{s'}\mathbf{P}_\pi(s, s')(V - U)(s')$ is $\gamma$ times an average of the entries of $V - U$. For $T^*$, fix $s$ and let $\bar a$ attain the maximum in $(T^*V)(s)$. The same action is available to $(T^*U)(s)$, so
$(T^*V)(s) - (T^*U)(s) \le \gamma\sum_{s'}p(s' \mid s, \bar a)(V - U)(s') \le \gamma\lVert V - U \rVert$; exchanging $V$ and $U$ bounds the difference from the other side.
{{< /proof >}}

The proof is one instance of the inequality $\lvert \max_a f(a) - \max_a g(a) \rvert \le \max_a \lvert f(a) - g(a) \rvert$, which makes every maximum over a fixed finite set 1-Lipschitz in the max norm. It is an elementary real inequality, and the Wolfram kernel can prove its two-action case by quantifier elimination.

## Bellman's Optimality Equation {#sec:disc-optimality}

{{< theorem note="Bellman's Optimality Equation" label="thm:disc-bellman" >}}
(i) $V^*$ is the unique solution of $V = T^*V$. (ii) Any stationary deterministic policy that is **greedy** with respect to $V^*$, $\pi^*(s) \in \operatorname{argmax}_a\bigl[r(s, a) + \gamma\sum_{s'}p(s' \mid s, a)V^*(s')\bigr]$, is optimal: $V^{\pi^*} = V^*$, from every initial state.
{{< /theorem >}}

{{< proof >}}
(i) By {{< xref "thm:disc-contraction" "full" >}} and the Banach theorem, $T^*$ has a unique fixed point $\hat V$, and $(T^*)^n V_0 \to \hat V$ for every $V_0$. Now take $V_0 = 0$. For the horizon-$n$ problem with rewards $\gamma^t r(s, a)$ and terminal reward $0$, induction on $k$ shows that the backward-induction iterates of {{< xref "thm:fh-dp" "full" >}} are $V^{\mathrm{FH}}_{n-k} = \gamma^{n-k}(T^*)^k 0$, so $(T^*)^n 0 = V^{\mathrm{FH}}_0$ is the best $n$-step discounted return over all policies, even history-dependent and randomized. Every policy's infinite-horizon value differs from its $n$-step value by at most $\gamma^n R_{\max}/(1 - \gamma)$, so the suprema differ by at most that much too: $\lVert (T^*)^n 0 - V^* \rVert \le \gamma^n R_{\max}/(1 - \gamma) \to 0$. Hence $\hat V = V^*$.

(ii) Greediness means $T^{\pi^*}V^* = T^*V^* = V^*$, so $V^*$ is a fixed point of $T^{\pi^*}$, whose only fixed point is $V^{\pi^*}$.
{{< /proof >}}

The optimal value over all policies, with memory and randomization, is thus attained by a stationary deterministic policy, and an optimal policy is found by one greedy step once $V^*$ is known. The **action-value function** of a policy, $Q^\pi(s, a) = r(s, a) + \gamma\sum_{s'}p(s' \mid s, a)V^\pi(s')$, and the **optimal action-value function** $Q^*$, defined in the same way with $V^*$, make this explicit: $V^* = \max_a Q^*$, and the optimal actions are its maximizers.

## Value Iteration {#sec:disc-vi}

{{< thm kind="algorithm" note="Value Iteration" label="alg:disc-vi" >}}
**Input:** the MDP, a tolerance $\varepsilon > 0$; **initialize** $V_0$ arbitrarily.

1. Repeat for $n = 0, 1, \dots$: $V_{n+1} \leftarrow T^*V_n$,
2. until $\lVert V_{n+1} - V_n \rVert < \varepsilon(1 - \gamma)/(2\gamma)$.
3. Return $V_{n+1}$ and a policy $\pi$ greedy with respect to it.
{{< /thm >}}

Each iteration costs $O(\lvert\mathcal{A}\rvert\,\lvert\mathcal{S}\rvert^2)$, and by the Banach theorem $\lVert V_n - V^* \rVert \le \gamma^n\lVert V_0 - V^* \rVert$. The stopping rule uses only observed quantities.

{{< lemma note="Stopping Rule" label="lem:disc-stopping" >}}
If $\lVert V_{n+1} - V_n \rVert < \varepsilon(1 - \gamma)/(2\gamma)$, then $\lVert V_{n+1} - V^* \rVert < \varepsilon/2$, and every policy $\pi$ greedy with respect to $V_{n+1}$ is $\varepsilon$-optimal: $\lVert V^\pi - V^* \rVert < \varepsilon$.
{{< /lemma >}}

{{< proof >}}
Write $\delta = \lVert V_{n+1} - V_n \rVert$. First, $\lVert V_{n+1} - V^* \rVert \le \lVert T^*V_n - T^*V_{n+1} \rVert + \lVert T^*V_{n+1} - T^*V^* \rVert \le \gamma\delta + \gamma\lVert V_{n+1} - V^* \rVert$, so $\lVert V_{n+1} - V^* \rVert \le \frac{\gamma}{1 - \gamma}\delta < \varepsilon/2$. Second, greediness gives $T^\pi V_{n+1} = T^*V_{n+1}$, hence

$$
\lVert V^\pi - V_{n+1} \rVert \le \lVert T^\pi V^\pi - T^\pi V_{n+1} \rVert + \lVert T^*V_{n+1} - T^*V_n \rVert \le \gamma\lVert V^\pi - V_{n+1} \rVert + \gamma\delta,
$$

so $\lVert V^\pi - V_{n+1} \rVert \le \frac{\gamma}{1 - \gamma}\delta < \varepsilon/2$ as well, and the triangle inequality finishes the proof.
{{< /proof >}}

The factor $1/(1 - \gamma)$, the **effective horizon**{{< index "effective horizon" >}}, appears in every bound of this kind: rewards more than about $\frac{1}{1-\gamma}\log\frac{R_{\max}}{\varepsilon(1-\gamma)}$ steps away contribute less than $\varepsilon$, and value iteration needs about that many iterations.

## Policy Iteration {#sec:disc-pi}

{{< lemma note="Policy Improvement" label="lem:disc-improvement" >}}
Let $\pi$ be stationary and $\bar\pi$ greedy with respect to $V^\pi$. Then $V^{\bar\pi} \ge V^\pi$, with equality if and only if $\pi$ is optimal.
{{< /lemma >}}

{{< proof >}}
$V^\pi = T^\pi V^\pi \le T^*V^\pi = T^{\bar\pi}V^\pi$. Applying the monotone operator $T^{\bar\pi}$ repeatedly, $V^\pi \le T^{\bar\pi}V^\pi \le (T^{\bar\pi})^2 V^\pi \le \dots \to V^{\bar\pi}$. If $V^{\bar\pi} = V^\pi$, then $V^\pi = T^{\bar\pi}V^{\bar\pi} = T^{\bar\pi}V^\pi = T^*V^\pi$, so $V^\pi$ solves the optimality equation and equals $V^*$; conversely, if $\pi$ is optimal no policy can do better.
{{< /proof >}}

The improvement is quantified by the **performance difference** identity: for any two stationary policies, subtracting $(\mathbf{I} - \gamma\mathbf{P}_{\bar\pi})V^\pi$ from $(\mathbf{I} - \gamma\mathbf{P}_{\bar\pi})V^{\bar\pi} = r_{\bar\pi}$ gives

$$
V^{\bar\pi} - V^\pi = (\mathbf{I} - \gamma\mathbf{P}_{\bar\pi})^{-1}\bigl(T^{\bar\pi}V^\pi - V^\pi\bigr). \label{eq:disc-performance-difference}
$$

The bracket, the **advantage** of $\bar\pi$ over $\pi$ at each state, is nonnegative when $\bar\pi$ is greedy with respect to $V^\pi$ (then $T^{\bar\pi}V^\pi = T^*V^\pi \ge T^\pi V^\pi = V^\pi$), and $(\mathbf{I} - \gamma\mathbf{P}_{\bar\pi})^{-1}$ has nonnegative entries; the identity reappears in the policy-gradient chapter ({{< xref "ch:pg" "full" >}}).

Repeating improvement and evaluation is Howard's **policy iteration**{{< index "policy iteration" >}}.{{< cite "howard1960" >}}

{{< thm kind="algorithm" note="Policy Iteration" label="alg:disc-pi" >}}
**Initialize:** a stationary deterministic policy $\pi_0$.

1. For $k = 0, 1, \dots$:
   1. *Evaluation:* $V^{\pi_k} = (\mathbf{I} - \gamma\mathbf{P}_{\pi_k})^{-1}r_{\pi_k}$.
   2. *Improvement:* $\pi_{k+1}(s) \in \operatorname{argmax}_a\bigl[r(s, a) + \gamma\sum_{s'}p(s' \mid s, a)V^{\pi_k}(s')\bigr]$, keeping $\pi_{k+1}(s) = \pi_k(s)$ whenever $\pi_k(s)$ is among the maximizers.
   3. If $\pi_{k+1} = \pi_k$, stop and return $\pi_k$.
{{< /thm >}}

By {{< xref "lem:disc-improvement" "full" >}} the values increase componentwise, and strictly in at least one state, until an optimal policy is found, and no policy repeats, so policy iteration terminates after at most $\lvert\mathcal{A}\rvert^{\lvert\mathcal{S}\rvert}$ iterations. (The tie-breaking rule matters: without it the algorithm may cycle among equally good policies.) Each iteration costs $O(\lvert\mathcal{S}\rvert^3 + \lvert\mathcal{A}\rvert\,\lvert\mathcal{S}\rvert^2)$, more than a step of value iteration, but at most as many iterations are needed, and in practice far fewer, as the next theorem makes precise.

{{< theorem note="Policy Iteration Dominates Value Iteration" label="thm:disc-pi-vs-vi" >}}
If value iteration starts from $V_0 = V^{\pi_0}$, then $V_n \le V^{\pi_n} \le V^*$ for all $n$.
{{< /theorem >}}

{{< proof >}}
Induction on $n$. If $V_n \le V^{\pi_n}$, then by monotonicity and greediness of $\pi_{n+1}$,
$V_{n+1} = T^*V_n \le T^*V^{\pi_n} = T^{\pi_{n+1}}V^{\pi_n} \le V^{\pi_{n+1}}$, the last step by the chain of inequalities in the proof of {{< xref "lem:disc-improvement" "full" >}}.
{{< /proof >}}

Policy iteration converges at least as fast as value iteration in iterations, and in practice it converges in a handful of iterations; it is Newton's method for the equation $V - T^*V = 0$, as {{< eqref "eq:disc-performance-difference" >}} shows: each improvement-and-evaluation step solves the linearization of this piecewise-affine equation at $V^{\pi_k}$, using the active policy $\pi_{k+1}$, to produce $V^{\pi_{k+1}}$.{{< cite "puterman1979" >}} Linear programming, the subject of {{< xref "ch:lp" "full" >}}, is a third way to solve the optimality equation. Between the two extremes, **modified policy iteration** performs $m$ steps of $T^{\pi_{k+1}}$ instead of a full evaluation; $m = 1$ is value iteration and $m = \infty$ policy iteration.{{< cite "puterman1978" >}}

### In Wolfram Language {#sec:disc-wl}

{{< example note="Two States, One Choice" label="ex:disc-two-state" >}}
State $s_1$ pays $0$ and state $s_2$ pays $1$. In $s_1$, action $a_1$ moves to $s_2$; action $a_2$ moves to $s_2$ with probability $0.1$ and stays with probability $0.9$. In $s_2$ there is no choice: stay with probability $0.9$, return to $s_1$ with probability $0.1$. The stationary policies are parameterized by the probability $x$ of choosing $a_1$ in $s_1$.
{{< /example >}}

{{< marginnote >}}$\mathbf{P}_x$, the transition matrix of the policy that plays $a_1$ in $s_1$ with probability $x$.{{< /marginnote >}}

```js
const dP = await show`{{9/10 (1 - x), x + (1 - x)/10}, {1/10, 9/10}}`
```

$$
\mathbf{P}_x =
\left(
\begin{array}{cc}
 \frac{9 (1-x)}{10} & \frac{1-x}{10}+x \\
 \frac{1}{10} & \frac{9}{10} \\
\end{array}
\right)
$$

{{< marginnote >}}$V^{\pi_x} = (\mathbf{I} - \gamma\mathbf{P}_x)^{-1}r$ with $r = (0, 1)$, for every policy and discount at once.{{< /marginnote >}}

```js
const dV = await show`Simplify[Inverse[IdentityMatrix[2] - \[Gamma] ${dP}] . {0, 1}]`
```

$$
\begin{aligned}
V^{\pi_x} = {} & \left\{-\frac{(1+9 x) \gamma }{(-1+\gamma ) (10+(-8+9 x) \gamma )}, \right.
\\ &\qquad \left. \frac{-10-9 (-1+x) \gamma }{(-1+\gamma ) (10+(-8+9 x) \gamma )}\right\}
\end{aligned}
$$

{{< marginnote >}}At $\gamma = \tfrac12$ the source's formulas $V(s_1) = (9x + 1)/(6 + 4.5x)$ and $V(s_2) = (11 + 9x)/(6 + 4.5x)$: the difference is zero.{{< /marginnote >}}

```js
await show`Simplify[(${dV} /. \[Gamma] -> 1/2) - {(9 x + 1)/(6 + 9 x/2), (11 + 9 x)/(6 + 9 x/2)}]`
```

$$
\text{difference} =
\{0,0\}
$$

{{< marginnote >}}The advantage of $a_1$ over $a_2$ in $s_1$ under any policy $\pi_x$, $Q^{\pi_x}(s_1, a_1) - Q^{\pi_x}(s_1, a_2) = \gamma\bigl(V^{\pi_x}(s_2) - 0.1V^{\pi_x}(s_2) - 0.9V^{\pi_x}(s_1)\bigr)$: positive for all $0 < \gamma < 1$ and $0 \le x \le 1$. So one improvement step from *any* policy reaches $x = 1$: policy iteration reaches the optimal policy in at most one improvement.{{< /marginnote >}}

```js
await show`Reduce[ForAll[{x, \[Gamma]}, 0 <= x <= 1 && 0 < \[Gamma] < 1, Simplify[\[Gamma] (${dV}[[2]] - ${dV}[[2]]/10 - 9 ${dV}[[1]]/10)] > 0]]`
```

$$
\forall x \in [0, 1],\, \gamma \in (0, 1):\ Q^{\pi_x}(s_1, a_1) > Q^{\pi_x}(s_1, a_2) \iff
\text{True}
$$

{{< marginnote >}}The two-action inequality $\lvert\max(a, b) - \max(c, d)\rvert \le \max(\lvert a - c\rvert, \lvert b - d\rvert)$, the heart of {{< xref "thm:disc-contraction" "full" >}}, proved over the reals by quantifier elimination.{{< /marginnote >}}

```js
await show`Resolve[ForAll[{a, b, c, d}, Abs[Max[a, b] - Max[c, d]] <= Max[Abs[a - c], Abs[b - d]]], Reals]`
```

$$
\forall a, b, c, d \in \mathbb{R}:\ \ldots \iff
\text{True}
$$

{{< marginnote >}}The optimality operator $T^*$ of the example at $\gamma = \tfrac12$.{{< /marginnote >}}

```js
const dT = await show`Function[v, {Max[v[[2]]/2, (v[[2]]/10 + 9 v[[1]]/10)/2], 1 + (9 v[[2]]/10 + v[[1]]/10)/2}]`
```

$$
\begin{aligned}
T^* = {} & v\mapsto \left\{\max \left(\frac{v[[2]]}{2},\frac{1}{2} \left(\frac{v[[2]]}{10}+\frac{9 v[[1]]}{10}\right)\right), \right.
\\ &\qquad \left. 1+\frac{1}{2} \left(\frac{9 v[[2]]}{10}+\frac{v[[1]]}{10}\right)\right\}
\end{aligned}
$$

{{< marginnote >}}Value iteration from $V_0 = (5, -1)$, the source's start, computed in exact rational arithmetic and rounded to four significant digits: $(k, V_k(s_1), V_k(s_2), \text{greedy action in } s_1)$. The greedy action is the optimal $a_1$ from $k = 2$ on, while $V_k$ is still far from $V^* = (20/21, 40/21) \approx (0.952, 1.905)$.{{< /marginnote >}}

```js
await show`MapIndexed[Function[{v, k}, {First[k] - 1, N[v[[1]], 4], N[v[[2]], 4], If[v[[2]]/2 >= (v[[2]]/10 + 9 v[[1]]/10)/2, 1, 2]}], NestList[${dT}, {5, -1}, 8]]`
```

$$
\bigl(k,\ V_k(s_1),\ V_k(s_2),\ \text{greedy}\bigr) =
\left(
\begin{array}{cccc}
 0 & 5.000 & -1.000 & 2 \\
 1 & 2.200 & 0.8000 & 2 \\
 2 & 1.030 & 1.470 & 1 \\
 3 & 0.7350 & 1.713 & 1 \\
 4 & 0.8565 & 1.808 & 1 \\
 5 & 0.9038 & 1.856 & 1 \\
 6 & 0.9281 & 1.881 & 1 \\
 7 & 0.9403 & 1.893 & 1 \\
 8 & 0.9463 & 1.899 & 1 \\
\end{array}
\right)
$$

{{< marginnote >}}{{< xref "thm:disc-pi-vs-vi" "full" >}} on the example: value iteration from $V_0 = V^{\pi_0}$ with $\pi_0$ the policy $x = 0$, against policy iteration, $\pi_1 = \pi_2 = \dots$ optimal. Every VI iterate lies below the PI value, componentwise: the differences $V^{\pi_n} - V_n$ are all nonnegative.{{< /marginnote >}}

```js
await show`With[{v0 = ${dV} /. {x -> 0, \[Gamma] -> 1/2}, vstar = ${dV} /. {x -> 1, \[Gamma] -> 1/2}}, N[Map[vstar - # &, Rest[NestList[${dT}, v0, 6]]], 3]]`
```

$$
\bigl(V^{\pi_n} - V_n\bigr)_{n=1}^{6} =
\left(
\begin{array}{cc}
 0.0357 & 0.0714 \\
 0.0357 & 0.0339 \\
 0.0170 & 0.0171 \\
 0.00853 & 0.00852 \\
 0.00426 & 0.00426 \\
 0.00213 & 0.00213 \\
\end{array}
\right)
$$

{{< fig src="images/rl-foundations/disc-vi-pi.svg" type="fullwidth" label="fig:disc-vi-pi" alt="Two panels with axes V(s1) and V(s2). Left, the whole run: blue value-iteration iterates go from (5, -1), marked by triangles for the first two, along a zigzag up to the upper-left corner, where a short thick black segment and a dashed red arrow lie near (0.2, 1.83) to (0.95, 1.90). Right, a zoom of that corner: the thick black segment of all policy values runs from x = 0 at (0.17, 1.83) to x = 1 at (0.95, 1.90), the dashed red policy-iteration arrow jumps from one end to the other, and the blue value iterates approach the x = 1 end from below, off the curve." short="Value iteration and policy iteration on a two-state MDP" >}}Value iteration and policy iteration on {{< xref "ex:disc-two-state" "full" >}} with $\gamma = \tfrac12$, in the plane $(V(s_1), V(s_2))$; left the whole run, right a zoom near the optimum. The thick black segment is the set of values $V^{\pi_x}$ of all stationary policies, $0 \le x \le 1$. Policy iteration (dashed red) jumps between values of actual policies and stops after one improvement. Value iteration (blue) from $(5, -1)$ moves through points that are the value of no policy; triangles mark the iterates whose greedy policy is not optimal, circles those whose greedy policy is.{{< /fig >}}

## Beyond the Book {#sec:disc-beyond}

**How many iterations does policy iteration need?** The bound $\lvert\mathcal{A}\rvert^{\lvert\mathcal{S}\rvert}$ counts policies; Mansour and Singh improved it to $O(\lvert\mathcal{A}\rvert^{\lvert\mathcal{S}\rvert}/\lvert\mathcal{S}\rvert)$,{{< cite "mansour1999" >}} while variants that switch one state at a time can need exponentially many iterations.{{< cite "melekopoglou1994" >}} For Howard's policy iteration, which switches every improvable state at once, Fearnley built average-reward examples requiring exponentially many iterations, and Hollanders, Delvenne and Jungers carried them over to discounted MDPs, with a discount factor that approaches $1$ as the instances grow.{{< cite "fearnley2010,hollanders2012" >}} For a *fixed* discount factor the picture is different: Ye showed that policy iteration is strongly polynomial, the number of iterations depending only on $\lvert\mathcal{S}\rvert$, $\lvert\mathcal{A}\rvert$ and $1/(1 - \gamma)$, and Hansen, Miltersen and Zwick and then Scherrer sharpened the bound to $O\bigl(\frac{m}{1 - \gamma}\log\frac{1}{1 - \gamma}\bigr)$ with $m = \lvert\mathcal{S}\rvert\lvert\mathcal{A}\rvert$ the total number of state–action pairs.{{< cite "ye2011,hansen2013,scherrer2016" >}} The key is the performance difference identity {{< eqref "eq:disc-performance-difference" >}}: an action that is far from optimal is eliminated for good after a bounded number of iterations.

**Value iteration with anchors.** The contraction rate $\gamma$ is tight for value iteration, which makes it slow when $\gamma$ is close to $1$. Lee and Ryu showed that **anchoring** each iterate toward the starting point, $V_{k+1} = \beta_k V_0 + (1 - \beta_k)T^*V_k$ with suitable $\beta_k \to 0$, reduces the Bellman error $\lVert T^*V_k - V_k \rVert$ at the rate $O(1/k)$ even for $\gamma = 1$ (whenever $T^*$ has a fixed point), and that this rate is optimal among methods of this kind.{{< cite "lee2023" >}}

## Exercises {#sec:disc-exercises}

{{< thm kind="exercise" label="ex:disc-occupancy" >}}
Show that $d^\pi_s = (1 - \gamma)\,e_s^\top(\mathbf{I} - \gamma\mathbf{P}_\pi)^{-1}$ is a probability distribution over states, and that $V^\pi(s) = \frac{1}{1 - \gamma}\,d^\pi_s \cdot r_\pi$.
{{< /thm >}}

{{< details summary="Solution" >}}
Its entries are nonnegative, because the Neumann series has nonnegative terms, and they sum to one: $(\mathbf{I} - \gamma\mathbf{P}_\pi)\mathbf{1} = (1 - \gamma)\mathbf{1}$ gives $(\mathbf{I} - \gamma\mathbf{P}_\pi)^{-1}\mathbf{1} = \mathbf{1}/(1 - \gamma)$. The value identity is {{< eqref "eq:disc-bellman-pi" >}} read row by row. In the example, the occupancy measures under the optimal policy are rational functions of $\gamma$.

{{< marginnote >}}The rows of $(1 - \gamma)(\mathbf{I} - \gamma\mathbf{P}_1)^{-1}$ for the optimal policy of the example, and their sums.{{< /marginnote >}}

```js
await show`With[{occ = Simplify[(1 - \[Gamma]) Inverse[IdentityMatrix[2] - \[Gamma] (${dP} /. x -> 1)]]}, {occ, Simplify[Total[occ, {2}]]}]`
```

$$
\bigl((1 - \gamma)(\mathbf{I} - \gamma\mathbf{P}_1)^{-1},\ \text{row sums}\bigr) =
\left\{\left(
\begin{array}{cc}
 \frac{10-9 \gamma }{10+\gamma } & \frac{10 \gamma }{10+\gamma } \\
 \frac{\gamma }{10+\gamma } & \frac{10}{10+\gamma } \\
\end{array}
\right),\{1,1\}\right\}
$$
{{< /details >}}

{{< thm kind="exercise" label="ex:disc-vi-iterations" >}}
How many iterations of value iteration from $V_0 = 0$ guarantee $\lVert V_n - V^* \rVert \le \varepsilon$, as a function of $\gamma$, $R_{\max}$ and $\varepsilon$? Evaluate it for $\gamma = 0.99$, $R_{\max} = 1$ and $\varepsilon = 10^{-3}$.
{{< /thm >}}

{{< details summary="Solution" >}}
$\lVert V_n - V^* \rVert \le \gamma^n\lVert V^* \rVert \le \gamma^n R_{\max}/(1 - \gamma)$, which is at most $\varepsilon$ once $n \ge \log\bigl(R_{\max}/(\varepsilon(1 - \gamma))\bigr)/\log(1/\gamma)$ (when $R_{\max} > \varepsilon(1 - \gamma)$; otherwise $n = 0$ suffices), about $\frac{1}{1 - \gamma}\log\frac{R_{\max}}{\varepsilon(1 - \gamma)}$ for $\gamma$ near $1$.

{{< marginnote >}}The smallest such $n$ for $\gamma = 0.99$, $R_{\max} = 1$, $\varepsilon = 10^{-3}$: over a thousand iterations, an effective horizon of a hundred times the logarithm of $10^5$.{{< /marginnote >}}

```js
await show`Ceiling[Log[1/(10^-3 (1 - 99/100))]/Log[100/99]]`
```

$$
n =
1146
$$
{{< /details >}}
