---
title: "Episodic Markov Decision Processes"
linkTitle: "Episodic MDPs"
weight: 60
label: "ch:epi"
---

{{< newthought "Many tasks end by themselves:" />}} a game is won or lost, a robot reaches its goal, a dialogue is closed. The **stochastic shortest path** (SSP) problem is the stochastic version of the shortest paths of {{< xref "sec:ddp-shortest" "full" >}}: each action leads to a distribution over next states, and the episode ends when a goal state is reached.{{< cite "mannor2025,bertsekas1991" >}} Without a discount factor the Bellman operators are no longer contractions, and the theory must instead lean on the certainty of termination. This chapter shows how: a condition on stationary deterministic policies alone forces *every* policy to terminate geometrically fast, and that makes a fixed power of the optimality operator a contraction. The episodic setting is the natural one for Monte Carlo methods ({{< xref "ch:mf" "full" >}}) and for policy gradients ({{< xref "ch:pg" "full" >}}).

## The Model {#sec:epi-model}

The MDP is stationary and finite, with rewards bounded by $\lvert r(s, a) \rvert \le R_{\max}$ and a goal state $g$ that is absorbing and rewardless: $p(g \mid g, a) = 1$ and $r(g, a) = 0$. (A set of goal states, or goal-dependent terminal rewards, reduce to this case by adding one state.) Let $\tau = \inf\{t \ge 0 : s_t = g\}$ be the **termination time** and $n = \lvert\mathcal{S}\rvert - 1$ the number of nongoal states. The value of a policy is the expected total reward before termination,

$$
V^\pi(s) = \mathbb{E}^\pi_s\Bigl[\sum_{t=0}^{\tau - 1} r(s_t, a_t)\Bigr], \qquad V^\pi(g) = 0. \label{eq:epi-value}
$$

A policy is **proper**{{< index "proper policy" >}} if it terminates with probability one from every state, and **improper** otherwise. An improper policy can collect $+\infty$ by looping (if rewards are positive) or $-\infty$ (if they are negative), or its return may fail to converge altogether, so some assumption is needed. We make the simplest one.

{{< definition note="Episodic MDP" label="def:epi-episodic" >}}
An SSP is **episodic** if every stationary deterministic policy is proper.
{{< /definition >}}

The assumption is easy to violate — an action that leaves a nongoal state unchanged with probability one makes a policy improper — but problems with a hard limit on the episode length, the finite-horizon problems of {{< xref "ch:fh" "full" >}} in layered form, always satisfy it, and so do discounted problems in their killed form ({{< xref "sec:fh-criteria" "full" >}}). With the goal removed, a stationary policy has a **substochastic** transition matrix $\mathbf{P}_\pi$ on the nongoal states, whose row sums $1 - \sum_a \pi(a \mid s)\,p(g \mid s, a)$ may be less than one.

## Termination Is Uniformly Fast {#sec:epi-termination}

The assumption concerns only the finitely many stationary deterministic policies. Its strength is that it controls all the others too.

{{< theorem note="Uniform Termination" label="thm:epi-termination" >}}
In an episodic SSP there is $\varepsilon > 0$ such that every policy $\pi \in \Pi_{\mathrm{HS}}$, from every state, reaches $g$ within $n$ steps with probability at least $\varepsilon$. Consequently $\Pr^\pi_s(\tau > kn) \le (1 - \varepsilon)^k$, $\mathbb{E}^\pi_s[\tau] \le n/\varepsilon$, and $\lvert V^\pi \rvert \le R_{\max}\,n/\varepsilon$ for every policy.
{{< /theorem >}}

{{< proof >}}
Let $B_k$ be the set of states from which *some* policy avoids $g$ for the first $k$ transitions with probability one ($\Pr^\pi_s(\tau > k) = 1$). Then $B_0 = \mathcal{S} \setminus \{g\}$ and $B_{k+1} = \{s \in B_0 : \text{some } a \text{ has } p(\cdot \mid s, a) \text{ supported in } B_k\}$, because avoiding $g$ for $k + 1$ steps surely means making a first move that surely lands where $g$ can be avoided for $k$ more. By induction $B_{k+1} \subseteq B_k$, and a decreasing sequence of subsets of an $n$-element set is constant from some $k \le n$ on, say equal to $B_\infty$. If $B_\infty$ were nonempty, every $s \in B_\infty$ would have an action $a(s)$ keeping the process in $B_\infty$, and the stationary policy that plays $a(s)$ there would never reach $g$ from $B_\infty$ — improper, a contradiction. So $B_n = \emptyset$: from every state, every policy reaches $g$ within $n$ steps with positive probability.

To make the probability uniform, minimize $\Pr^\pi_s(\tau \le n)$ over $\pi$. This is an $n$-stage finite-horizon problem (terminal reward $\mathbb{1}[s_n = g]$, to be minimized), and by {{< xref "thm:fh-dp" "full" >}} its optimum over $\Pi_{\mathrm{HS}}$ is attained by one of the finitely many deterministic Markov policies; each gives a positive value, so the minimum $\varepsilon$ over these policies and the states is positive. Finally, at times $n, 2n, \dots$ the continuation of any policy, given the past, is again a policy, so the process survives each block of $n$ steps with probability at most $1 - \varepsilon$, whence the geometric tail; $\mathbb{E}[\tau] = \sum_{t \ge 0}\Pr(\tau > t) \le n\sum_{k \ge 0} (1 - \varepsilon)^k = n/\varepsilon$, and the value bound follows.
{{< /proof >}}

## Bellman Equations {#sec:epi-bellman}

On the nongoal states the Bellman operators are

$$
T^\pi V = r_\pi + \mathbf{P}_\pi V, \qquad (T^*V)(s) = \max_a\Bigl[r(s, a) + \sum_{s' \ne g}p(s' \mid s, a)V(s')\Bigr], \label{eq:epi-operators}
$$

the discounted ones with $\gamma = 1$ and the goal removed. They are monotone and nonexpansive, $\lVert TV - TU \rVert \le \lVert V - U \rVert$ for $T = T^\pi$ and $T = T^*$, but in general not with a factor less than one: some row of $\mathbf{P}_\pi$ may sum to one. Termination supplies the missing factor after $n$ steps.

{{< proposition note="An n-Step Contraction" label="prop:epi-contraction" >}}
In an episodic SSP, $(T^\pi)^n$ and $(T^*)^n$ are $(1 - \varepsilon)$-contractions in the max norm, with $\varepsilon$ from {{< xref "thm:epi-termination" "full" >}}.
{{< /proposition >}}

{{< proof >}}
By {{< xref "thm:fh-dp" "full" >}}, $((T^*)^n V)(s)$ is the optimal value of the $n$-stage problem with terminal reward $V(s_n)$ (and $0$ at $g$), the maximum being over closed-loop policies, which may react to the states visited:

$$
((T^*)^n V)(s) = \max_\pi \mathbb{E}^\pi_s\Bigl[\sum_{t < \min(n, \tau)} r(s_t, a_t) + V(s_n)\,\mathbb{1}[\tau > n]\Bigr].
$$

For two terminal rewards $V$ and $U$, the difference of two maxima is at most the largest difference, over policies, of the objectives, and the rewards cancel:
$\lvert ((T^*)^n V)(s) - ((T^*)^n U)(s) \rvert \le \max_\pi \mathbb{E}^\pi_s\bigl[\lvert V - U\rvert(s_n)\,\mathbb{1}[\tau > n]\bigr] \le (1 - \varepsilon)\lVert V - U \rVert$. The case of $T^\pi$ is the same with a single policy; equivalently, every row of $\mathbf{P}_\pi^n$ sums to at most $1 - \varepsilon$.
{{< /proof >}}

The Banach theorem extends to operators with a contracting power ({{< xref "cor:toolkit-power" "full" >}}): such a $T$ still has a unique fixed point, and $T^k V_0$ converges to it from every $V_0$. This is all we need.

{{< theorem note="Bellman's Equations for Episodic SSPs" label="thm:epi-bellman" >}}
In an episodic SSP: (i) for every stationary policy, $V^\pi = (\mathbf{I} - \mathbf{P}_\pi)^{-1}r_\pi$ is the unique fixed point of $T^\pi$; (ii) $V^* = \sup_{\pi \in \Pi_{\mathrm{HS}}} V^\pi$ is the unique fixed point of $T^*$, and value iteration $V_{k+1} = T^*V_k$ converges to it from any $V_0$; (iii) every stationary deterministic policy greedy with respect to $V^*$ is optimal; (iv) policy iteration, with $\gamma = 1$ on the nongoal states and the tie-breaking rule of {{< xref "alg:disc-pi" "full" >}}, terminates with an optimal policy.
{{< /theorem >}}

{{< proof >}}
(i) $V^\pi = \sum_t \mathbf{P}_\pi^t r_\pi$, a series that converges because the row sums of $\mathbf{P}_\pi^{kn}$ are at most $(1 - \varepsilon)^k$; as in {{< xref "prop:disc-evaluation" "full" >}}, $\mathbf{I} - \mathbf{P}_\pi$ is invertible with this inverse, and $V^\pi$ is the unique fixed point. (ii) $(T^*)^{kn}0$ is the optimal $kn$-step value, over all policies, of the problem stopped at time $kn$. For any policy, the rewards collected from time $kn$ on have expectation at most $R_{\max}\mathbb{E}[(\tau - kn)^+] \le R_{\max}(1 - \varepsilon)^k n/\varepsilon$ in absolute value, so the supremum over policies of the full value differs from $(T^*)^{kn}0$ by at most this amount, which tends to zero. Hence $V^* = \lim_k (T^*)^{kn}0$, which is the fixed point of $T^*$; convergence from any $V_0$ is the corollary of the Banach theorem. (iii) If $\pi^*$ is greedy, $T^{\pi^*}V^* = T^*V^* = V^*$, and by (i) $V^{\pi^*}$ is the only fixed point of $T^{\pi^*}$. (iv) The proof of {{< xref "lem:disc-improvement" "full" >}} used only monotonicity and the convergence $(T^{\bar\pi})^k V \to V^{\bar\pi}$, both available here; by (i) every evaluation is well defined, the values increase until an optimal policy is reached, and with finitely many stationary deterministic policies and the tie-breaking rule the algorithm terminates.
{{< /proof >}}

The matrix $\mathbf{N}_\pi = (\mathbf{I} - \mathbf{P}_\pi)^{-1}$ is the **fundamental matrix**{{< index "fundamental matrix" >}} of the absorbing chain: $\mathbf{N}_\pi(s, s')$ is the expected number of visits to $s'$ before absorption, starting from $s$, and $\mathbf{N}_\pi\mathbf{1}$ is the vector of expected termination times. The $n$-step contraction can be replaced by a one-step contraction in a **weighted max norm** $\lVert V \rVert_\xi = \max_s \lvert V(s)\rvert/\xi(s)$: with $\xi(s)$ the largest expected termination time from $s$ over all policies — the optimal value for reward $1$ per step, hence finite, at least $1$ on nongoal states, and solving $\xi = \mathbf{1} + \max_\pi \mathbf{P}_\pi\xi$ — every $\mathbf{P}_\pi$ satisfies $\mathbf{P}_\pi\xi \le \xi - \mathbf{1} \le \beta\xi$ with $\beta = \max_s(\xi(s) - 1)/\xi(s) < 1$, so all the operators are $\beta$-contractions in $\lVert\cdot\rVert_\xi$.{{< cite "bertsekas1996" >}} The weights are large where termination is far, which is where errors are allowed to be large. The stopping rule of {{< xref "lem:disc-stopping" "full" >}} does not apply at $\gamma = 1$; it is replaced by the same argument with the modulus $\beta$ of the weighted norm, or with $1 - \varepsilon$ and the $n$-step difference $\lVert V_{k+n} - V_k \rVert$.

### In Wolfram Language {#sec:epi-wl}

The difference between one step and $n$ steps is visible on a cycle that can only be left from its last state.

{{< marginnote >}}A policy on three nongoal states: $1 \to 2 \to 3$ with certainty, and from $3$ to the goal with probability $p$, back to $1$ otherwise. The matrix is substochastic: only the last row sums to less than one.{{< /marginnote >}}

```js
const eP = await show`{{0, 1, 0}, {0, 0, 1}, {1 - p, 0, 0}}`
```

$$
\mathbf{P} =
\left(
\begin{array}{ccc}
 0 & 1 & 0 \\
 0 & 0 & 1 \\
 1-p & 0 & 0 \\
\end{array}
\right)
$$

{{< marginnote >}}The largest row sum of $\mathbf{P}^k$ for $k = 1, 2, 3$: one, one, then $1 - p$. Only the third power, $k = n = 3$, contracts.{{< /marginnote >}}

```js
await show`Simplify[Table[Max[Total[MatrixPower[${eP}, k], {2}]], {k, 3}], 0 < p < 1]`
```

$$
\Bigl(\max_s \textstyle\sum_{s'}\mathbf{P}^k(s, s')\Bigr)_{k=1}^{3} =
\{1,1,1-p\}
$$

{{< marginnote >}}The fundamental matrix $\mathbf{N} = (\mathbf{I} - \mathbf{P})^{-1}$: from state $1$ every state is visited $1/p$ times on average, once per lap; from a later state, the states before it in the lap one time fewer.{{< /marginnote >}}

```js
const eN = await show`Simplify[Inverse[IdentityMatrix[3] - ${eP}]]`
```

$$
\mathbf{N} =
\left(
\begin{array}{ccc}
 \frac{1}{p} & \frac{1}{p} & \frac{1}{p} \\
 -1+\frac{1}{p} & \frac{1}{p} & \frac{1}{p} \\
 -1+\frac{1}{p} & -1+\frac{1}{p} & \frac{1}{p} \\
\end{array}
\right)
$$

{{< marginnote >}}The expected termination times $\xi = \mathbf{N}\mathbf{1}$, and the check $\mathbf{P}\xi = \xi - \mathbf{1}$, which makes $\mathbf{P}$ a contraction in the weighted norm with modulus $\beta = \max_s (\xi(s) - 1)/\xi(s) = 1 - p/3$.{{< /marginnote >}}

```js
await show`With[{xi = Simplify[${eN} . {1, 1, 1}]}, {xi, Simplify[${eP} . xi - (xi - 1)], Simplify[Max[(xi - 1)/xi], 0 < p < 1]}]`
```

$$
\bigl(\xi,\ \mathbf{P}\xi - (\xi - \mathbf{1}),\ \beta\bigr) =
\left\{\left\{\frac{3}{p},-1+\frac{3}{p},-2+\frac{3}{p}\right\},\{0,0,0\},1-\frac{p}{3}\right\}
$$

{{< marginnote >}}A decision in state $3$, with every step costing $1$: *exit* reaches the goal with probability $p$ (else back to $1$), net reward $-1$; *bonus* adds $b > 0$ (net reward $b - 1$) but returns to $1$ for sure, and so is improper. The optimality equation is solved by the exit policy's value when $b < 3$, the length of a lap: looping is not worth it. Rows: the solution of the exit policy's equations, and the residual of the optimality equation at that solution.{{< /marginnote >}}

```js
await show`With[{V = Simplify[Inverse[IdentityMatrix[3] - ${eP}] . {-1, -1, -1}]}, {V, Simplify[{-1 + V[[2]], -1 + V[[3]], Max[-1 + (1 - p) V[[1]], -1 + b + V[[1]]]} - V, 0 < p < 1 && 0 < b < 3]}]`
```

$$
\begin{pmatrix} V^{\text{exit}} \\ \text{residual} \end{pmatrix} =
\left(
\begin{array}{ccc}
 -\frac{3}{p} & \frac{-3+p}{p} & 2-\frac{3}{p} \\
 0 & 0 & 0 \\
\end{array}
\right)
$$

{{< marginnote >}}With $b > 3$ the bonus loop gains $b - 3 > 0$ per lap, the supremum of the values is $+\infty$, and value iteration diverges: from $V_0 = 0$, the iterate $V_{k}(3)$ for $p = 1/2$, $b = 4$ and $k = 3, 6, \dots, 30$ grows linearly.{{< /marginnote >}}

```js
await show`With[{T = Function[v, {-1 + v[[2]], -1 + v[[3]], Max[-1 + v[[1]]/2, -1 + 4 + v[[1]]]}]}, Table[Nest[T, {0, 0, 0}, k][[3]], {k, 3, 30, 3}]]`
```

$$
\bigl(V_{3j}(3)\bigr)_{j=1}^{10} =
\{1,2,3,4,5,6,7,8,9,10\}
$$

## Beyond the Book {#sec:epi-beyond}

**Weaker assumptions.** Bertsekas and Tsitsiklis replaced "every stationary deterministic policy is proper" by "some stationary policy is proper, and every improper stationary policy has value $-\infty$ from some state" — improper policies are allowed, as long as they are clearly bad — and proved that Bellman's equation still has $V^*$ as its unique solution, that value iteration converges from any $V_0$, and that policy iteration terminates with an optimal policy when started from a proper one.{{< cite "bertsekas1991" >}} The example above, with costs per step and a bonus below the lap cost, is of this kind.

**Learning to reach a goal.** When the transitions are unknown, the quantity that governs how hard an SSP is to learn is $B_\star$, the largest expected cost of the optimal policy, rather than a horizon. With step costs in $[0, 1]$, Tarbouriech, Garcelon, Valko, Pirotta and Lazaric gave the first algorithm with regret of order $\sqrt{K}$ over $K$ episodes, with a dependence on the smallest step cost;{{< cite "tarbouriech2020" >}} Rosenberg, Cohen, Mansour and Kaplan removed that dependence and proved the lower bound $\Omega(B_\star\sqrt{\lvert\mathcal{S}\rvert\lvert\mathcal{A}\rvert K})$;{{< cite "rosenberg2020" >}} Cohen, Efroni, Mansour and Rosenberg and, independently, Tarbouriech, Zhou, Du, Pirotta, Valko and Lazaric then reached the minimax rate $\tilde O(B_\star\sqrt{\lvert\mathcal{S}\rvert\,\lvert\mathcal{A}\rvert K})$ for $B_\star \ge 1$.{{< cite "cohen2021,tarbouriech2021" >}} The optimism of the learning chapters ({{< xref "ch:mb" "full" >}}) is the tool; the subtlety, absent from finite horizons, is that an optimistic policy may be improper and never finish an episode.

## Exercises {#sec:epi-exercises}

{{< thm kind="exercise" label="ex:epi-layering" >}}
Show that the layered SSP of a finite-horizon problem ({{< xref "sec:fh-criteria" "full" >}}), with a common state set $\mathcal{S}$ at every stage and $r_T = 0$ (so that layer $T$ is the goal), is episodic, and compute $\varepsilon$ and the weights $\xi$ for it.
{{< /thm >}}

{{< details summary="Solution" >}}
From layer $t$ every policy reaches the last layer in exactly $T - t$ steps, so every policy is proper. The number of nongoal states is $n = T\lvert\mathcal{S}\rvert$, at least $T$, so every policy reaches the goal within $n$ steps with probability one: $\varepsilon = 1$, and $(T^*)^n$ maps everything to the same point, as backward induction does. The largest expected termination time from a state in layer $t$ is $\xi(s, t) = T - t$, and $\mathbf{P}_\pi\xi = \xi - \mathbf{1}$ exactly, so $\beta = \max (\xi - 1)/\xi = (T - 1)/T$. (With a nonzero terminal reward the last layer is made of nongoal states followed by $g$, and $T$ becomes $T + 1$ throughout.)
{{< /details >}}

{{< thm kind="exercise" label="ex:epi-random-walk" >}}
A walker on $\{1, \dots, L - 1\}$ moves to a neighbor with probability $\tfrac12$ each, and the episode ends at $0$ or $L$; there are no decisions. Find the expected termination time from each state.
{{< /thm >}}

{{< details summary="Solution" >}}
The vector of expected times $\xi = \mathbf{N}\mathbf{1}$ solves $\xi(s) = 1 + \tfrac12\xi(s - 1) + \tfrac12\xi(s + 1)$ with $\xi(0) = \xi(L) = 0$, whose solution is $\xi(s) = s(L - s)$, the product of the distances to the two ends: $L^2/4$ from the midpoint, quadratic in the size of the domain, the hallmark of diffusive motion.

{{< marginnote >}}$(\mathbf{I} - \mathbf{P})^{-1}\mathbf{1}$ for $L = 8$, compared with $s(L - s)$.{{< /marginnote >}}

```js
await show`With[{L = 8}, With[{P = Table[If[Abs[i - j] == 1, 1/2, 0], {i, L - 1}, {j, L - 1}]}, {LinearSolve[IdentityMatrix[L - 1] - P, ConstantArray[1, L - 1]], Table[s (L - s), {s, L - 1}]}]]`
```

$$
\begin{pmatrix} \mathbf{N}\mathbf{1} \\ s(L - s) \end{pmatrix} =
\left(
\begin{array}{ccccccc}
 7 & 12 & 15 & 16 & 15 & 12 & 7 \\
 7 & 12 & 15 & 16 & 15 & 12 & 7 \\
\end{array}
\right)
$$
{{< /details >}}
