---
title: "Deterministic Decision Processes"
linkTitle: "Deterministic Decision Processes"
weight: 20
label: "ch:ddp"
---

{{< newthought "Before any randomness enters," />}} the planning problem already has its full shape: a system moves from state to state under the actions we choose, each move costs something, and we want the cheapest sequence of moves. This chapter solves that problem when the moves are deterministic.{{< cite "mannor2025" >}} The solution is dynamic programming, and it comes in several forms: backward induction for a fixed horizon; the Bellman–Ford, Dijkstra and A\* algorithms when the horizon is set by reaching a goal; Karp's characterization of the minimum mean cycle when costs are averaged forever; and the Riccati recursion when states and actions are continuous and the problem is linear–quadratic. Every later chapter, stochastic or learned, reuses one of these ideas, and so do two tools that first appear here: the *occupancy measure*, which shows that randomization and memory do not help, and the *potential* $h$ of A\*, which reappears as reward shaping and as the optimism of exploration.

## Dynamic Systems and the Finite-Horizon Problem {#sec:ddp-systems}

A **discrete-time dynamic system**{{< index "dynamic system" >}} evolves as

$$
s_{t+1} = f_t(s_t, a_t), \qquad t = 0, 1, \dots, T - 1, \label{eq:ddp-dynamics}
$$

where $s_t \in \mathcal{S}_t$ is the state, $a_t \in \mathcal{A}_t(s_t)$ the action (or control) available in it, $f_t$ the transition function and $T$ the horizon. The system is **stationary** when $f_t$, $\mathcal{S}_t$ and $\mathcal{A}_t$ do not depend on $t$. Two examples frame the whole book. A **finite model** has finitely many states and actions at each stage, and can be drawn as a layered decision graph: one column of nodes per stage, one edge per action. A **linear system** $s_{t+1} = \mathbf{A}s_t + \mathbf{B}a_t$ with $s_t \in \mathbb{R}^n$ and $a_t \in \mathbb{R}^m$ has continuous states and actions, and will be solved in closed form in {{< xref "sec:ddp-lqr" "full" >}}. Throughout, the state is observed exactly; the partially observed case, where the agent sees only an output $o_t = O_t(s_t, a_t)$, is outside our scope.

A **feasible path**{{< index "feasible path" >}} $h_T = (s_0, a_0, s_1, \dots, a_{T-1}, s_T)$ is a sequence with $a_t \in \mathcal{A}_t(s_t)$ and $s_{t+1} = f_t(s_t, a_t)$. Each path is charged the **cumulative cost**

$$
C_T(h_T) = \sum_{t=0}^{T-1} c_t(s_t, a_t) + c_T(s_T), \label{eq:ddp-cost}
$$

with instantaneous costs $c_t$ and a terminal cost $c_T$. Minimizing cost and maximizing the **return** $V_T(h_T) = \sum_{t<T} r_t(s_t, a_t) + r_T(s_T)$ are the same problem with $r = -c$; we use whichever reads better.

{{< definition note="Finite-Horizon Problem" label="def:ddp-finite-horizon" >}}
Given an initial state $s_0$, find a feasible path $h_T$ from $s_0$ that minimizes $C_T(h_T)$ over all feasible paths from $s_0$.
{{< /definition >}}

## Policies and Occupancy Measures {#sec:ddp-policies}

A path fixes actions only along itself; a **policy**{{< index "policy" >}} fixes an action for every situation, which lets us ask what *would* have happened after a different choice. Policies differ along two axes, memory and randomization:

| | deterministic | stochastic |
|---|---|---|
| history-dependent | $\Pi_{\mathrm{H}}$: $a_t = \pi_t(h_t)$ | $\Pi_{\mathrm{HS}}$: $a_t \sim \pi_t(\cdot \mid h_t)$ |
| Markov | $\Pi_{\mathrm{M}}$: $a_t = \pi_t(s_t)$ | $\Pi_{\mathrm{MS}}$: $a_t \sim \pi_t(\cdot \mid s_t)$ |
| stationary | $\Pi_{\mathrm{S}}$: $a_t = \pi(s_t)$ | $\Pi_{\mathrm{SS}}$: $a_t \sim \pi(\cdot \mid s_t)$ |

Here $h_t = (s_0, a_0, \dots, s_t)$ is the history up to time $t$, and each row is contained in the one above it (the last row is defined when the system is stationary). In this section and the next the model is finite and the initial state $s_0$, or an initial distribution, is fixed. $\Pi_{\mathrm{HS}}$ is the most general class, and the first question is whether its generality buys anything. The answer comes from a simple observation: the expected cost depends on a policy only through how often it visits each state–action pair at each time. Define the **occupancy measure**{{< index "occupancy measure" >}}

$$
\rho^\pi_t(s, a) = \Pr\nolimits_\pi[s_t = s, a_t = a], \qquad
\mathbb{E}_\pi[C_T] = \sum_{t=0}^{T-1}\sum_{s,a} c_t(s, a)\,\rho^\pi_t(s, a) + \sum_s c_T(s)\,\rho^\pi_T(s), \label{eq:ddp-occupancy}
$$

where $\rho^\pi_T(s) = \Pr_\pi[s_T = s]$. Two policies with the same occupancy measures have the same expected cost *for every cost function*. This identity, linear in $\rho$, is the seed of the linear-programming view of {{< xref "ch:lp" "full" >}}.

{{< theorem note="Memory Is Not Needed" label="thm:ddp-markov" >}}
For a fixed initial distribution and every $\pi \in \Pi_{\mathrm{HS}}$, there is a $\pi' \in \Pi_{\mathrm{MS}}$ with $\rho^{\pi'}_t = \rho^\pi_t$ for all $t$; hence $\mathbb{E}_{\pi'}[C_T] = \mathbb{E}_\pi[C_T]$ for every cost.
{{< /theorem >}}

{{< proof >}}
Let $\rho^\pi_t(s) = \sum_a \rho^\pi_t(s, a)$ and define, wherever $\rho^\pi_t(s) > 0$, the Markov policy $\pi'_t(a \mid s) = \rho^\pi_t(s, a)/\rho^\pi_t(s)$, the conditional probability that $\pi$ plays $a$ given that it is in $s$ at time $t$ (elsewhere $\pi'_t$ is arbitrary). We show $\rho^{\pi'}_t(s) = \rho^\pi_t(s)$ by induction on $t$. At $t = 0$ both equal the initial distribution. If it holds at $t$, then $\rho^{\pi'}_t(s, a) = \rho^{\pi'}_t(s)\,\pi'_t(a \mid s) = \rho^\pi_t(s, a)$, and since the next state depends only on the current state and action,

$$
\rho^{\pi'}_{t+1}(s) = \sum_{s', a'} \mathbb{1}[f_t(s', a') = s]\,\rho^{\pi'}_t(s', a') = \sum_{s', a'} \mathbb{1}[f_t(s', a') = s]\,\rho^{\pi}_t(s', a') = \rho^\pi_{t+1}(s).
$$

The same computation works verbatim with $\mathbb{1}[f_t(s', a') = s]$ replaced by a transition probability $p_t(s \mid s', a')$, so the theorem holds for the stochastic systems of the next chapters too. The cost identity follows from {{< eqref "eq:ddp-occupancy" >}}.
{{< /proof >}}

{{< theorem note="Randomization Is Not Needed" label="thm:ddp-deterministic" >}}
For every $\pi \in \Pi_{\mathrm{MS}}$ there is a $\pi' \in \Pi_{\mathrm{M}}$ with $\mathbb{E}_{\pi'}[C_T] \le \mathbb{E}_\pi[C_T]$.
{{< /theorem >}}

{{< proof >}}
Backward induction on the first time from which $\pi$ is deterministic. Suppose $\pi$ is deterministic on $t + 1, \dots, T - 1$; then from each $s \in \mathcal{S}_{t+1}$ it follows a single path, of cost $C^\pi_{t+1}(s)$. Replace $\pi_t$ by the deterministic choice

$$
\pi'_t(s) \in \operatorname*{argmin}_{a \in \mathcal{A}_t(s)} \bigl[c_t(s, a) + C^\pi_{t+1}(f_t(s, a))\bigr],
$$

and leave the other stages unchanged. Up to time $t$ the two policies generate the same distribution of $s_t$; from $s_t$ on, $\pi$ pays the *average* of the bracket over $a \sim \pi_t(\cdot \mid s_t)$ and $\pi'$ pays its *minimum*. So $\mathbb{E}_{\pi'}[C_T] \le \mathbb{E}_\pi[C_T]$, and $\pi'$ is deterministic from $t$ on. After $T$ steps the policy is deterministic everywhere. Replacing $C^\pi_{t+1}(f_t(s, a))$ by its expectation over $s_{t+1} \sim p_t(\cdot \mid s, a)$ extends the proof to stochastic dynamics.
{{< /proof >}}

Together the two theorems say that, for each fixed initial state, the best expected cost over $\Pi_{\mathrm{HS}}$ is attained in $\Pi_{\mathrm{M}}$, so we may search among deterministic Markov policies; backward induction, below, will produce a single one that is optimal from every initial state at once. A deterministic Markov policy and an initial state determine a path, and a policy is **optimal** if it induces an optimal path from every initial state. Even this class is large: with $n$ states per stage and $m$ actions per state there are $m^T$ paths from each initial state and $m^{nT}$ deterministic Markov policies, already $10^{100}$ for $n = m = T = 10$. Enumeration is hopeless; dynamic programming is the cure.

### In Wolfram Language {#sec:ddp-wl-occupancy}

On a stochastic system with two states and two actions, a history-dependent policy can be written down in full, and the construction in the proof of {{< xref "thm:ddp-markov" "full" >}} carried out symbolically. The system starts in state $1$; the first action is action 1 with probability $\theta$, and the second is action 1 with a probability $\eta_{a_0 s_1}$ that remembers the whole history $(s_0, a_0, s_1)$.

{{< marginnote >}}The transition probability $p(s' \mid s, a)$ of a two-state, two-action system: in state $s$, action $a$ leads to state 1 with probability $p_{sa}$.{{< /marginnote >}}

```js
const occP = await show`Function[{s, a, s1}, If[s1 == 1, Subscript[p, s, a], 1 - Subscript[p, s, a]]]`
```

$$
p(s' \mid s, a) =
\{s,a,\text{s1}\}\mapsto \text{If}\left[\text{s1}=1,p_{s,a},1-p_{s,a}\right]
$$

{{< marginnote >}}A history-dependent policy at time 1: the probability of action 1 is $\eta_{a_0 s_1}$, a separate parameter for each of the four histories $(1, a_0, s_1)$.{{< /marginnote >}}

```js
const occPi1 = await show`Function[{a0, s1, a1}, If[a1 == 1, Subscript[\[Eta], a0, s1], 1 - Subscript[\[Eta], a0, s1]]]`
```

$$
\pi_1(a_1 \mid h_1) =
\{\text{a0},\text{s1},\text{a1}\}\mapsto \text{If}\left[\text{a1}=1,\eta _{\text{a0},\text{s1}},1-\eta _{\text{a0},\text{s1}}\right]
$$

{{< marginnote >}}The occupancy $\rho^\pi_1(s_1, a_1)$ of the history-dependent policy, by summing over the first action $a_0$, listed as $(1,1), (1,2), (2,1), (2,2)$.{{< /marginnote >}}

```js
const occRho = await show`Flatten[Table[Sum[If[a0 == 1, \[Theta], 1 - \[Theta]] ${occP}[1, a0, s1] ${occPi1}[a0, s1, a1], {a0, 2}], {s1, 2}, {a1, 2}]]`
```

$$
\begin{aligned}
\rho^\pi_1 = {} & \left\{\theta  p_{1,1} \eta _{1,1}+(1-\theta ) p_{1,2} \eta _{2,1}, \right.
\\ &\qquad \left. \theta  p_{1,1} \left(1-\eta _{1,1}\right)+(1-\theta ) p_{1,2} \left(1-\eta _{2,1}\right), \right.
\\ &\qquad \left. \theta  \left(1-p_{1,1}\right) \eta _{1,2}+(1-\theta ) \left(1-p_{1,2}\right) \eta _{2,2}, \right.
\\ &\qquad \left. \theta  \left(1-p_{1,1}\right) \left(1-\eta _{1,2}\right)+(1-\theta ) \left(1-p_{1,2}\right) \left(1-\eta _{2,2}\right)\right\}
\end{aligned}
$$

{{< marginnote >}}The Markov policy of the proof, $\pi'_1(a \mid s) = \rho^\pi_1(s, a)/\rho^\pi_1(s)$, after the same first step: its occupancy minus that of $\pi$ vanishes identically in all seven parameters.{{< /marginnote >}}

```js
await show`Simplify[Table[Sum[If[a0 == 1, \[Theta], 1 - \[Theta]] ${occP}[1, a0, s1], {a0, 2}] Partition[${occRho}, 2][[s1, a1]]/Total[Partition[${occRho}, 2][[s1]]], {s1, 2}, {a1, 2}] - Partition[${occRho}, 2]]`
```

$$
\left(
\begin{array}{cc}
 0 & 0 \\
 0 & 0 \\
\end{array}
\right)
$$

## Finite-Horizon Dynamic Programming {#sec:ddp-dp}

**Bellman's principle of optimality**{{< index "principle of optimality" >}} says that every sub-path of an optimal path is optimal between its endpoints: otherwise, replacing it by a better one would improve the whole.{{< cite "bellman1957" >}} Applied from the last stage backwards, it turns one problem over $m^T$ paths into $T$ problems over $m$ actions each.

{{< thm kind="algorithm" note="Finite-Horizon Dynamic Programming" label="alg:ddp-fhdp" >}}
**Input:** dynamics $f_t$, rewards $r_t$ and terminal reward $r_T$.

1. $V_T(s) \leftarrow r_T(s)$ for all $s \in \mathcal{S}_T$.
2. For $t = T - 1, \dots, 0$ and every $s \in \mathcal{S}_t$:
   $V_t(s) \leftarrow \max_{a \in \mathcal{A}_t(s)} \bigl\{ r_t(s, a) + V_{t+1}(f_t(s, a)) \bigr\}$, and
   $\pi^*_t(s) \in \operatorname{argmax}_{a \in \mathcal{A}_t(s)} \bigl\{ r_t(s, a) + V_{t+1}(f_t(s, a)) \bigr\}$.
3. Return $V_0$ and $\pi^* = (\pi^*_0, \dots, \pi^*_{T-1})$.
{{< /thm >}}

The update in step 2 is **Bellman's equation**{{< index "Bellman equation" >}} for this problem.

{{< proposition note="Correctness of Backward Induction" label="prop:ddp-fhdp" >}}
For every $t$ and $s \in \mathcal{S}_t$, $V_t(s)$ is the largest return of a path from $s$ at time $t$ to the horizon, and the path induced by $\pi^*$ from $s$ attains it. In particular $V_0(s)$ is the largest return of any feasible path from $s$, hence of any policy in $\Pi_{\mathrm{M}}$ (and, in expectation, in $\Pi_{\mathrm{HS}}$), and $\pi^*$ is optimal.
{{< /proposition >}}

{{< proof >}}
Backward induction on $t$. At $t = T$ the only path is the empty one, of return $r_T(s) = V_T(s)$. Suppose the claim holds at $t + 1$. Any path from $s$ at time $t$ takes some first action $a$ and then follows a path from $s' = f_t(s, a)$, of return at most $V_{t+1}(s')$ by the hypothesis; so its return is at most $r_t(s, a) + V_{t+1}(f_t(s, a)) \le V_t(s)$. The path that plays $\pi^*_t(s)$ and then follows $\pi^*$ attains $V_t(s)$, again by the hypothesis.
{{< /proof >}}

The algorithm visits each of the $nT$ state–stage pairs once and compares $m$ actions there, for $O(mnT)$ operations, against $m^{nT}$ policies; with $n = m = T = 10$, a thousand operations replace a googol of candidates. A forward version, from $t = 0$ to $T$, works equally well for deterministic systems — it computes the best return of a path *into* each state — but has no analogue for stochastic ones, where the future must be averaged before it can be optimized.

### In Wolfram Language {#sec:ddp-wl-dp}

Why is backward induction allowed to optimize stage by stage? Because addition distributes over minimum, $a + \min(b, c) = \min(a + b, a + c)$. In this **min-plus algebra**{{< index "min-plus algebra" >}}, a stage of dynamic programming is a matrix–vector product, with $\min$ in place of the sum and $+$ in place of the product.{{< sidenote >}}In the min-plus (tropical) semiring $(\mathbb{R} \cup \{\infty\}, \min, +)$, the cost matrix $\mathbf{C}_t$ of stage $t$, with entry $c_t(i, j)$ for the move from $i$ to $j$, acts on a cost-to-go vector by $(\mathbf{C}_t \otimes v)(i) = \min_j [c_t(i, j) + v(j)]$, and $T$-stage dynamic programming computes $\mathbf{C}_0 \otimes \mathbf{C}_1 \otimes \cdots \otimes \mathbf{C}_{T-1} \otimes c_T$. Associativity of $\otimes$ is the principle of optimality.{{< /sidenote >}} We can watch the distributive law at work on a layered graph with two states per stage, three stages and every cost symbolic.

{{< marginnote >}}The min-plus product $\mathbf{C} \otimes v$: entry $i$ is $\min_j [C_{ij} + v_j]$.{{< /marginnote >}}

```js
const mpv = await show`Function[{C, v}, Map[Function[row, Min[row + v]], C]]`
```

$$
\otimes =
\{C,v\}\mapsto (\text{row}\mapsto \min (\text{row}+v))\text{/@}C
$$

{{< marginnote >}}The cost matrices of the three stages, with $c_t(i, j)$ the cost of moving from state $i$ to state $j$ at stage $t$.{{< /marginnote >}}

```js
const dpC = await show`Table[Subscript[c, t][i, j], {t, 0, 2}, {i, 2}, {j, 2}]`
```

$$
(\mathbf{C}_0, \mathbf{C}_1, \mathbf{C}_2) =
\left\{\left(
\begin{array}{cc}
 c_0(1,1) & c_0(1,2) \\
 c_0(2,1) & c_0(2,2) \\
\end{array}
\right),\left(
\begin{array}{cc}
 c_1(1,1) & c_1(1,2) \\
 c_1(2,1) & c_1(2,2) \\
\end{array}
\right),\left(
\begin{array}{cc}
 c_2(1,1) & c_2(1,2) \\
 c_2(2,1) & c_2(2,2) \\
\end{array}
\right)\right\}
$$

{{< marginnote >}}Backward induction from the terminal costs $(g_1, g_2)$: three min-plus products. Each $\min$ is taken once per state and stage, and the inner minima are shared by the outer ones.{{< /marginnote >}}

```js
const dpV = await show`Fold[Function[{v, C}, ${mpv}[C, v]], {Subscript[g, 1], Subscript[g, 2]}, Reverse[${dpC}]]`
```

$$
\begin{aligned}
V_0 = {} & \left\{\min \left(\min \left(\min \left(g_1+c_2(1,1),g_2+c_2(1,2)\right)+c_1(1,1), \right. \right. \right.
\\ &\qquad \left. \left. \left. \min \left(g_1+c_2(2,1),g_2+c_2(2,2)\right)+c_1(1,2)\right)+c_0(1,1), \right. \right.
\\ &\qquad \left. \left. \min \left(\min \left(g_1+c_2(1,1),g_2+c_2(1,2)\right)+c_1(2,1),\min \left(g_1+c_2(2, \right. \right. \right. \right.
\\ &\qquad \left. \left. \left. \left. 1),g_2+c_2(2,2)\right)+c_1(2,2)\right)+c_0(1,2)\right),\min \left(\min \left(\min \left(g_1+c_2(1, \right. \right. \right. \right.
\\ &\qquad \left. \left. \left. \left. 1),g_2+c_2(1,2)\right)+c_1(1,1),\min \left(g_1+c_2(2,1),g_2+c_2(2, \right. \right. \right. \right.
\\ &\qquad \left. \left. \left. \left. 2)\right)+c_1(1,2)\right)+c_0(2,1),\min \left(\min \left(g_1+c_2(1,1),g_2+c_2(1, \right. \right. \right. \right.
\\ &\qquad \left. \left. \left. \left. 2)\right)+c_1(2,1),\min \left(g_1+c_2(2,1),g_2+c_2(2,2)\right)+c_1(2, \right. \right. \right.
\\ &\qquad \left. \left. \left. 2)\right)+c_0(2,2)\right)\right\}
\end{aligned}
$$

{{< marginnote >}}The distributive law as a rewriting rule: a sum containing a minimum becomes the minimum of the sums.{{< /marginnote >}}

```js
const distrib = await show`Function[e, e //. HoldPattern[Plus[x___, Min[y__]]] :> Min @@ Map[Function[u, Plus[x, u]], {y}]]`
```

$$
\operatorname{distrib} =
e\mapsto e\text{//.}\, \text{HoldPattern}[\text{x$\_\_\_$}+\min (\text{y$\_\_$})]:\to \text{Min}\text{@@}(u\mapsto x+u)\text{/@}\{y\}
$$

{{< marginnote >}}Brute force: for each initial state, the minimum over all $2^3$ paths of the total path cost.{{< /marginnote >}}

```js
const dpBrute = await show`Table[Min[Map[Function[p, ${dpC}[[1, i, p[[1]]]] + ${dpC}[[2, p[[1]], p[[2]]]] + ${dpC}[[3, p[[2]], p[[3]]]] + {Subscript[g, 1], Subscript[g, 2]}[[p[[3]]]]], Tuples[{1, 2}, 3]]], {i, 2}]`
```

$$
\begin{aligned}
\min_{\text{paths}} = {} & \left\{\min \left(g_1+c_0(1,1)+c_1(1,1)+c_2(1,1),g_1+c_0(1,2)+c_1(2, \right. \right.
\\ &\qquad \left. \left. 1)+c_2(1,1),g_2+c_0(1,1)+c_1(1,1)+c_2(1,2),g_2+c_0(1, \right. \right.
\\ &\qquad \left. \left. 2)+c_1(2,1)+c_2(1,2),g_1+c_0(1,1)+c_1(1,2)+c_2(2,1), \right. \right.
\\ &\qquad \left. \left. g_1+c_0(1,2)+c_1(2,2)+c_2(2,1),g_2+c_0(1,1)+c_1(1, \right. \right.
\\ &\qquad \left. \left. 2)+c_2(2,2),g_2+c_0(1,2)+c_1(2,2)+c_2(2,2)\right), \right.
\\ &\qquad \left. \min \left(g_1+c_0(2,1)+c_1(1,1)+c_2(1,1),g_1+c_0(2,2)+c_1(2, \right. \right.
\\ &\qquad \left. \left. 1)+c_2(1,1),g_2+c_0(2,1)+c_1(1,1)+c_2(1,2),g_2+c_0(2, \right. \right.
\\ &\qquad \left. \left. 2)+c_1(2,1)+c_2(1,2),g_1+c_0(2,1)+c_1(1,2)+c_2(2,1), \right. \right.
\\ &\qquad \left. \left. g_1+c_0(2,2)+c_1(2,2)+c_2(2,1),g_2+c_0(2,1)+c_1(1, \right. \right.
\\ &\qquad \left. \left. 2)+c_2(2,2),g_2+c_0(2,2)+c_1(2,2)+c_2(2,2)\right)\right\}
\end{aligned}
$$

{{< marginnote >}}Distributing the sums over the minima turns the dynamic-programming value into exactly the brute-force minimum over the eight paths, term by term.{{< /marginnote >}}

```js
await show`Map[Sort[List @@ #] &, ${distrib}[${dpV}]] === Map[Sort[List @@ #] &, ${dpBrute}]`
```

$$
\text{True}
$$

## Shortest Paths {#sec:ddp-shortest}

Many problems end when a goal is reached rather than at a fixed time. On a directed graph $G = (\mathcal{V}, \mathcal{E})$ with edge costs $c(u, v)$, a **path** is a sequence of vertices joined by edges, its **length** is the sum of its edge costs, and $d(u, v)$ is the length of a shortest path from $u$ to $v$ ($\infty$ if there is none). If $G$ has no cycle of negative length, shortest paths to a fixed destination $v_d$ satisfy, for $u \ne v_d$, the dynamic-programming equation

$$
d(u, v_d) = \min_{(u, u') \in \mathcal{E}} \bigl\{ c(u, u') + d(u', v_d) \bigr\}, \qquad d(v_d, v_d) = 0, \label{eq:ddp-sp-bellman}
$$

with the cheapest first step followed by an optimal continuation. Unlike Algorithm {{< xref "alg:ddp-fhdp" >}}, this equation is implicit: the unknowns appear on both sides. Three classical algorithms solve it. The **single-destination**, **single-source**, **single-pair** and **all-pairs** variants of the problem reduce to one another by reversing edges or repeating the computation, and we treat the first.

### Bellman–Ford {#sec:ddp-bf}

The first idea is to put the horizon back: $d_k(v)$, the length of a shortest path from $v$ to $v_d$ with *at most* $k$ edges, is computed by $k$ rounds of finite-horizon dynamic programming.{{< cite "bellman1958,ford1956" >}}

{{< thm kind="algorithm" note="Bellman–Ford" label="alg:ddp-bellman-ford" >}}
**Input:** a weighted directed graph $G$ and a destination $v_d$.

1. $d[v_d] \leftarrow 0$; $d[v] \leftarrow \infty$ for $v \ne v_d$.
2. Repeat $\lvert\mathcal{V}\rvert - 1$ times: for every $v$, simultaneously,
   $d[v] \leftarrow \min\bigl\{d[v], \min_{(v, u) \in \mathcal{E}} [c(v, u) + d[u]]\bigr\}$, and, if $d[v]$ strictly decreased, $\pi[v] \leftarrow$ a minimizing $u$.
3. Return $d$ and the successor list $\pi$.
{{< /thm >}}

{{< proposition note="Bellman–Ford" label="prop:ddp-bellman-ford" >}}
If $G$ has no cycle of negative length, then after round $k$ every $d[v]$ equals the length of a shortest path from $v$ to $v_d$ with at most $k$ edges; after $\lvert\mathcal{V}\rvert - 1$ rounds $d[v] = d(v, v_d)$, and following $\pi$ from $v$ traces a shortest path. A cycle of negative length from which $v_d$ is reachable exists if and only if some $d[v]$ still decreases in an extra round $k = \lvert\mathcal{V}\rvert$.
{{< /proposition >}}

{{< proof >}}
Let $\delta_k(v)$ be the length of a shortest path from $v$ to $v_d$ with at most $k$ edges, with $\delta_0(v_d) = 0$ and $\delta_0(v) = \infty$ otherwise. A path with at most $k + 1$ edges has at most $k$ edges or is a first edge $(v, u)$ followed by a path with at most $k$ edges from $u$, so $\delta_{k+1}(v) = \min\{\delta_k(v), \min_{(v, u)} [c(v, u) + \delta_k(u)]\}$ for every $v$, including $v_d$. This is exactly the round of step 2, so $d[v] = \delta_k(v)$ after round $k$ by induction, and $\pi$ changes only on strict improvements, so it never closes a cycle of length zero. Without negative cycles some shortest path is simple, hence has at most $\lvert\mathcal{V}\rvert - 1$ edges, so $\delta_{\lvert\mathcal{V}\rvert-1} = d$ and further rounds change nothing. Conversely, if $v_d$ is reachable from a negative cycle (possibly through $v_d$ itself), walking around the cycle more often makes paths arbitrarily short, so the $\delta_k$ cannot stabilize; once they stop changing in one round they never change again, so they must change in round $\lvert\mathcal{V}\rvert$.
{{< /proof >}}

Each round inspects every edge once, so the running time is $O(\lvert\mathcal{V}\rvert\,\lvert\mathcal{E}\rvert)$, and the loop may stop as soon as a round changes nothing. When every cycle has strictly positive length and $d[v_d] = 0$ is kept fixed, the pure update $d[v] \leftarrow \min_{(v, u)}[c(v, u) + d[u]]$ also converges under **asynchronous** updates, in any order and from any finite initial values, as long as every vertex keeps updating; this robustness made it the basis of distance-vector routing on the Internet, where each router updates its own entry from its neighbors' advertisements. The same robustness, in the stochastic setting, is what lets the asynchronous value iteration and Q-learning of later chapters converge.

### Dijkstra {#sec:ddp-dijkstra}

When all costs are nonnegative, the distances can be found in increasing order, each vertex settled once.{{< cite "dijkstra1959" >}}

{{< thm kind="algorithm" note="Dijkstra" label="alg:ddp-dijkstra" >}}
**Input:** a weighted directed graph $G$ with $c \ge 0$ and a destination $v_d$.

1. $d[v_d] \leftarrow 0$; $d[v] \leftarrow \infty$ for $v \ne v_d$; $S \leftarrow \emptyset$.
2. While $S \ne \mathcal{V}$:
   1. choose $u \in \mathcal{V} \setminus S$ with the smallest $d[u]$, and add it to $S$;
   2. for every edge $(v, u) \in \mathcal{E}$: if $c(v, u) + d[u] < d[v]$, set $d[v] \leftarrow c(v, u) + d[u]$ and $\pi[v] \leftarrow u$.
3. Return $d$ and $\pi$.
{{< /thm >}}

{{< theorem note="Correctness of Dijkstra's Algorithm" label="thm:ddp-dijkstra" >}}
If $c \ge 0$, then every vertex $u$ added to $S$ has $d[u] = d(u, v_d)$ at that moment; in particular the algorithm ends with $d[v] = d(v, v_d)$ for all $v$.
{{< /theorem >}}

{{< proof >}}
First, $d[v] \ge d(v, v_d)$ at all times, because a finite $d[v]$ is always the length of an actual path from $v$ to $v_d$ (the edge $(v, u)$ followed by the path recorded for $u$). Suppose, for contradiction, that $u$ is the first vertex added to $S$ with $d[u] > d(u, v_d)$; then $d(u, v_d) < \infty$, so let $p$ be a shortest path from $u$ to $v_d$. It starts outside $S$ and ends at $v_d$, the first vertex added. Let $y$ be the first vertex of $p$ in $S$ and $x$ its predecessor on $p$, so $x \notin S$. When $y$ was added, $d[y] = d(y, v_d)$, by the choice of $u$, and the edge $(x, y)$ was relaxed, so $d[x] \le c(x, y) + d(y, v_d) = d(x, v_d)$, the last equality because sub-paths of shortest paths are shortest. Hence $d[x] = d(x, v_d) \le d(u, v_d) < d[u]$, where the middle inequality holds because $x$ lies on $p$ at or after $u$ and the costs are nonnegative. But $x \notin S$, so the algorithm would have chosen $x$ (or another vertex with $d \le d[x]$) before $u$, a contradiction.
{{< /proof >}}

Each edge is relaxed once, for $O(\lvert\mathcal{E}\rvert)$, and the rest is the cost of extracting vertices in order of $d$: $O(\lvert\mathcal{V}\rvert^2 + \lvert\mathcal{E}\rvert)$ with an unsorted array, $O((\lvert\mathcal{V}\rvert + \lvert\mathcal{E}\rvert)\log\lvert\mathcal{V}\rvert)$ with a binary heap, and $O(\lvert\mathcal{V}\rvert\log\lvert\mathcal{V}\rvert + \lvert\mathcal{E}\rvert)$ with a Fibonacci heap.{{< cite "fredman1987" >}} For a **single pair** $(v_s, v_d)$ one runs the source version and stops when $v_d$ is extracted; the search then needs only a function $\mathrm{Neighbors}(u)$ and the edge costs, so it applies to graphs too large to store, generated on the fly from an **open** set $O$ of discovered but unsettled vertices.

### A\* {#sec:ddp-astar}

The single-pair search expands vertices in order of their distance from the source, in all directions alike. **A\***{{< index "A*" >}} biases it toward the goal with a **heuristic** $h(v)$, an estimate of $d(v, v_d)$, by expanding the open vertex with the smallest $d[v] + h(v)$, the estimated length of the best path through $v$.{{< cite "hart1968" >}}

{{< thm kind="algorithm" note="A*" label="alg:ddp-astar" >}}
**Input:** $\mathrm{Neighbors}(\cdot)$, costs $c \ge 0$, source $v_s$, destination $v_d$, heuristic $h$.

1. $d[v_s] \leftarrow 0$; $d[v_d] \leftarrow \infty$ if $v_d \ne v_s$; $O \leftarrow \{v_s\}$; $S \leftarrow \emptyset$.
2. While $O \ne \emptyset$:
   1. choose $u \in O$ with the smallest $d[u] + h(u)$; move it from $O$ to $S$; if $u = v_d$, stop;
   2. for every $v \in \mathrm{Neighbors}(u) \setminus S$: if $v \notin O$ or $d[u] + c(u, v) < d[v]$, set $d[v] \leftarrow d[u] + c(u, v)$, $\pi[v] \leftarrow u$, and add $v$ to $O$.
3. Return $d[v_d]$ and the predecessor list $\pi$.
{{< /thm >}}

With $h \equiv 0$ this is Dijkstra's single-pair algorithm. A heuristic is **admissible**{{< index "admissible heuristic" >}} if it never overestimates, $h(v) \le d(v, v_d)$, and **consistent** if $h(v_d) = 0$ and $h(u) \le c(u, v) + h(v)$ for every edge — a triangle inequality. Consistency implies admissibility (sum the inequality along a shortest path), and on a grid where moves cost their Euclidean length, the straight-line distance to the goal is consistent.

{{< proposition note="Optimality of A*" label="prop:ddp-astar" >}}
If $c \ge 0$ and $h$ is consistent, A\* returns $d[v_d] = d(v_s, v_d)$, and every vertex it moves to $S$ has its correct distance from $v_s$.
{{< /proposition >}}

{{< proof >}}
Define the **reduced costs**{{< index "reduced costs" >}} $\hat c(u, v) = c(u, v) + h(v) - h(u)$, nonnegative by consistency. Along any path $v_0 \to v_1 \to \dots \to v_k$ the potentials telescope:

$$
\sum_{i=1}^k \hat c(v_{i-1}, v_i) = \sum_{i=1}^k c(v_{i-1}, v_i) + h(v_k) - h(v_0), \label{eq:ddp-telescope}
$$

so all paths with the same endpoints are shifted by the same constant, and shortest paths under $\hat c$ and $c$ coincide. Run Dijkstra's single-pair algorithm with costs $\hat c$, and write $\hat d$ for its labels: by {{< eqref "eq:ddp-telescope" >}}, $\hat d[v] = d[v] + h(v) - h(v_s)$ at every step. Choosing the smallest $\hat d$ is choosing the smallest $d + h$, and the test $\hat d[u] + \hat c(u, v) < \hat d[v]$ is the test $d[u] + c(u, v) < d[v]$. So A\* *is* Dijkstra on the reduced costs, and {{< xref "thm:ddp-dijkstra" "full" >}} applies.
{{< /proof >}}

A nonnegative consistent heuristic can only help: every vertex that A\* must expand has $d(v_s, v) + h(v) < d(v_s, v_d)$, hence $d(v_s, v) < d(v_s, v_d)$, so it is also expanded by Dijkstra; ties at equality may go either way. No algorithm that is guaranteed to find a shortest path with the same information can expand fewer vertices, up to ties.{{< cite "dechter1985" >}} With an admissible but inconsistent heuristic, A\* is still optimal if it is allowed to reopen settled vertices. Two ideas of this section will return in the learning chapters. Admissibility is a form of **optimism**: an estimate that never overstates the remaining cost guarantees that a cheap path is not given up too early, and the exploration algorithms R-MAX and UCB rest on the same principle ({{< xref "ch:mb" "full" >}}, {{< xref "ch:regret" "full" >}}). And the reduced costs are an instance of **shaping**: adding $h(v) - h(u)$ to every cost, a difference of potentials, changes no optimal decision but can make the problem much easier to solve. In reinforcement learning, this is potential-based reward shaping.{{< cite "ng1999" >}}

### In Wolfram Language {#sec:ddp-wl-paths}

A graph with five vertices, destination $5$, and one negative edge, from $3$ to $2$, is given by its cost matrix, with $\infty$ for missing edges and $0$ on the diagonal so that a path may stop early.

{{< marginnote >}}The cost matrix: entry $(v, u)$ is $c(v, u)$.{{< /marginnote >}}

```js
const spG = await show`{{0, 4, 2, Infinity, Infinity}, {Infinity, 0, Infinity, 2, 7}, {Infinity, -1, 0, 6, Infinity}, {Infinity, Infinity, Infinity, 0, 1}, {Infinity, Infinity, Infinity, Infinity, 0}}`
```

$$
\mathbf{C} =
\left(
\begin{array}{ccccc}
 0 & 4 & 2 & \infty  & \infty  \\
 \infty  & 0 & \infty  & 2 & 7 \\
 \infty  & -1 & 0 & 6 & \infty  \\
 \infty  & \infty  & \infty  & 0 & 1 \\
 \infty  & \infty  & \infty  & \infty  & 0 \\
\end{array}
\right)
$$

{{< marginnote >}}Rounds $0$ to $4$ of Bellman–Ford, one row per round: round $k$ holds the shortest distances to vertex $5$ using at most $k$ edges. Vertex $1$ improves from $11$ (two edges) to $7$ (three edges) to $4$ in the fourth and last round, when the four-edge path $1 \to 3 \to 2 \to 4 \to 5$ through the negative edge becomes available; a further round would change nothing.{{< /marginnote >}}

```js
await show`NestList[Function[d, ${mpv}[${spG}, d]], {Infinity, Infinity, Infinity, Infinity, 0}, 4]`
```

$$
\left(
\begin{array}{ccccc}
 \infty  & \infty  & \infty  & \infty  & 0 \\
 \infty  & 7 & \infty  & 1 & 0 \\
 11 & 3 & 6 & 1 & 0 \\
 7 & 3 & 2 & 1 & 0 \\
 4 & 3 & 2 & 1 & 0 \\
\end{array}
\right)
$$

{{< marginnote >}}With the edge from $4$ to $3$ given cost $-5$, the cycle $3 \to 2 \to 4 \to 3$ has length $-4$. After $\lvert\mathcal{V}\rvert - 1 = 4$ rounds (first row), an extra round still lowers $d[2]$ (second row): Bellman–Ford has detected the negative cycle.{{< /marginnote >}}

```js
await show`With[{G = ReplacePart[${spG}, {4, 3} -> -5]}, With[{d = Nest[Function[d, ${mpv}[G, d]], {Infinity, Infinity, Infinity, Infinity, 0}, 4]}, {d, ${mpv}[G, d]}]]`
```

$$
\left(
\begin{array}{ccccc}
 4 & 3 & 2 & -3 & 0 \\
 4 & -1 & 2 & -3 & 0 \\
\end{array}
\right)
$$

Dijkstra's algorithm, written as an iteration on the triple of labels $d$, successors $\pi$ and settled list $S$, needs nonnegative costs, so we change the negative edge to $+1$.

{{< marginnote >}}One step of Dijkstra's algorithm on the state $(d, \pi, S)$: settle the unsettled $u$ with the smallest label, then relax every edge $(v, u)$ into it.{{< /marginnote >}}

```js
const dijStep = await show`Function[{C, st}, With[{u = First[MinimalBy[Complement[Range[Length[C]], st[[3]]], st[[1]][[#]] &]]}, With[{nd = Table[Min[st[[1]][[v]], C[[v, u]] + st[[1]][[u]]], {v, Length[C]}]}, {nd, Table[If[nd[[v]] < st[[1]][[v]], u, st[[2]][[v]]], {v, Length[C]}], Append[st[[3]], u]}]]]`
```

$$
\begin{aligned}
\operatorname{step} = {} & \{C,
\\ &\qquad \text{st}\}\mapsto \text{With}[\{u=\text{First}[\text{MinimalBy}[\text{Complement}[\text{Range}[\text{Length}[C]],
\\ &\qquad \text{st}[[3]]],\text{st}[[1]][[\text{$\#$1}]]\&]]\},
\\ &\qquad \text{With}[\{\text{nd}=\text{Table}[\min (\text{st}[[1]][[v]],C[[v,
\\ &\qquad u]]+\text{st}[[1]][[u]]),\{v,\text{Length}[C]\}]\},\{\text{nd},
\\ &\qquad \text{Table}[\text{If}[\text{nd}[[v]]<\text{st}[[1]][[v]],u,\text{st}[[2]][[v]]],
\\ &\qquad \{v,\text{Length}[C]\}],\text{Append}[\text{st}[[3]],u]\}]]
\end{aligned}
$$

{{< marginnote >}}The final labels $d$, successors $\pi$ and the order in which the vertices were settled: $5, 4, 2, 3, 1$, by increasing distance. Following $\pi$ from $1$ gives the shortest path $1 \to 3 \to 2 \to 4 \to 5$ of length $6$.{{< /marginnote >}}

```js
await show`With[{C = ReplacePart[${spG}, {3, 2} -> 1]}, Nest[Function[st, ${dijStep}[C, st]], {{Infinity, Infinity, Infinity, Infinity, 0}, ConstantArray[None, 5], {}}, 5]]`
```

$$
\left(
\begin{array}{ccccc}
 6 & 3 & 4 & 1 & 0 \\
 3 & 4 & 2 & 5 & \text{None} \\
 5 & 4 & 2 & 3 & 1 \\
\end{array}
\right)
$$

To compare A\* with Dijkstra we search a $9 \times 9$ grid of unit moves from the bottom-left corner $(9, 1)$ to the bottom-right corner $(9, 9)$, with a wall in column $5$ that leaves only the top row open. Here the Manhattan distance $\lvert \Delta\text{row}\rvert + \lvert\Delta\text{column}\rvert$ to the goal is consistent, and so is the smaller Euclidean distance.

{{< marginnote >}}The four neighbors of a cell that lie on the grid and off the wall (column $5$, rows $2$ to $9$).{{< /marginnote >}}

```js
const gridNb = await show`Function[c, Select[Map[c + # &, {{1, 0}, {-1, 0}, {0, 1}, {0, -1}}], Function[x, 1 <= x[[1]] <= 9 && 1 <= x[[2]] <= 9 && ! (x[[2]] == 5 && x[[1]] >= 2)]]]`
```

$$
\operatorname{Neighbors} =
c\mapsto \text{Select}\left[(c+\text{$\#$1}\&)\text{/@}\left(
\begin{array}{cc}
 1 & 0 \\
 -1 & 0 \\
 0 & 1 \\
 0 & -1 \\
\end{array}
\right),x\mapsto 1\leq x[[1]]\leq 9\land 1\leq x[[2]]\leq 9\land \neg (x[[2]]=5\land x[[1]]\geq 2)\right]
$$

{{< marginnote >}}A\* on a graph given by its neighbor function, with unit costs, as an iteration on (labels, predecessors, open set, closed list). Ties in $d + h$ are broken in favor of the smaller $h$, as is usual.{{< /marginnote >}}

```js
const astar = await show`Function[{nb, src, dst, h}, NestWhile[Function[st, With[{u = First[MinimalBy[st[[3]], N[{st[[1]][#] + h[#], h[#]}] &]]}, Fold[Function[{s, v}, If[MemberQ[s[[4]], v] || (KeyExistsQ[s[[1]], v] && s[[1]][v] <= s[[1]][u] + 1), s, {Append[s[[1]], v -> s[[1]][u] + 1], Append[s[[2]], v -> u], Union[s[[3]], {v}], s[[4]]}]], {st[[1]], st[[2]], DeleteCases[st[[3]], u], Append[st[[4]], u]}, If[u === dst, {}, nb[u]]]]], {<|src -> 0|>, <||>, {src}, {}}, ! MemberQ[#[[4]], dst] &]]`
```

$$
\begin{aligned}
\mathrm{A}^* = {} & \{\text{nb},\text{src},\text{dst},
\\ &\qquad h\}\mapsto \text{NestWhile}[\text{st}\mapsto \text{With}[\{u=\text{First}[\text{MinimalBy}[\text{st}[[3]],
\\ &\qquad N[\{\text{st}[[1]][\text{$\#$1}]+h(\text{$\#$1}),h(\text{$\#$1})\}]\&]]\},\text{Fold}[\{s,
\\ &\qquad v\}\mapsto \text{If}[\text{MemberQ}[s[[4]],v]\lor (\text{KeyExistsQ}[s[[1]],
\\ &\qquad v]\land s[[1]][v]\leq s[[1]][u]+1),s,\{\text{Append}[s[[1]],
\\ &\qquad v\to s[[1]][u]+1],\text{Append}[s[[2]],v\to u],s[[3]]\cup \{v\},
\\ &\qquad s[[4]]\}],\{\text{st}[[1]],\text{st}[[2]],\text{DeleteCases}[\text{st}[[3]],
\\ &\qquad u],\text{Append}[\text{st}[[4]],u]\},\text{If}[u\text{===}\text{dst},\{\},\text{nb}(u)]]],
\\ &\qquad \{\langle|\text{src}\to 0|\rangle,\langle||\rangle,\{\text{src}\},\{\}\},\neg \text{MemberQ}[\text{$\#$1}[[4]],
\\ &\qquad \text{dst}]\&]
\end{aligned}
$$

{{< marginnote >}}(path length, number of expanded vertices) for $h = 0$ (Dijkstra), the Euclidean and the Manhattan heuristics. All three find a shortest path, of length $24$; Dijkstra expands all $73$ open cells, the Euclidean heuristic $63$, the Manhattan heuristic, which is larger and so better informed, only $46$.{{< /marginnote >}}

```js
await show`Map[Function[h, With[{r = ${astar}[${gridNb}, {9, 1}, {9, 9}, h]}, {r[[1]][{9, 9}], Length[r[[4]]]}]], {Function[c, 0], Function[c, Norm[c - {9, 9}]], Function[c, Total[Abs[c - {9, 9}]]]}]`
```

$$
\left(
\begin{array}{cc}
 24 & 73 \\
 24 & 63 \\
 24 & 46 \\
\end{array}
\right)
$$

{{< marginnote >}}The telescoping identity {{< eqref "eq:ddp-telescope" >}} on a symbolic path of four edges: the reduced length minus the true length is $h(v_4) - h(v_0)$, whatever the intermediate vertices.{{< /marginnote >}}

```js
await show`Simplify[Sum[c[Subscript[v, i - 1], Subscript[v, i]] + h[Subscript[v, i]] - h[Subscript[v, i - 1]], {i, 4}] - Sum[c[Subscript[v, i - 1], Subscript[v, i]], {i, 4}]]`
```

$$
-h\left(v_0\right)+h\left(v_4\right)
$$

{{< fig src="images/rl-foundations/ddp-astar.svg" label="fig:ddp-astar" alt="Two nine-by-nine grids side by side with a black wall in the middle column except for its top cell. Left, Dijkstra: every open cell is shaded as expanded, 73 in all. Right, A-star with the Manhattan heuristic, 46 expanded: the cells left of the wall below the top row, the top corridor from the wall on, and the rightmost column; the region right of the wall stays unshaded. In both a red line traces a shortest path of length 24 up, over the wall and down." short="Vertices expanded by Dijkstra and by A*" >}}The vertices expanded by Dijkstra's algorithm (left) and by A\* with the Manhattan heuristic (right) on the $9 \times 9$ grid, from the bottom-left start to the bottom-right goal around a wall (black). Both return a shortest path of length $24$ (red), not the same one. Every cell left of the wall below the top row has $d + h < 24$ and must be expanded; every cell in the top row or right of the wall has $d + h = 24$, since every monotone path over the wall is a shortest path, and breaking these ties in favor of the smaller $h$ steers A\* straight down one shortest path without touching the rest of the right half.{{< /fig >}}

## Average Cost and Minimum Mean Cycles {#sec:ddp-average}

Some systems run forever, and then the natural criterion is the long-run **average cost**{{< index "average cost" >}}

$$
C^\pi_{\mathrm{avg}}(s_0) = \limsup_{T \to \infty} \frac{1}{T}\sum_{t=0}^{T-1} c(s_t, a_t),
$$

to be minimized (in expectation, for randomized policies). Any finite prefix of the trajectory is irrelevant to it. On a finite deterministic system — a directed graph in which every vertex has an outgoing edge — a stationary deterministic policy eventually enters a simple cycle and loops around it forever, so its average cost is the **mean cost** $\mu(\omega) = c(\omega)/\lvert\omega\rvert$ of that cycle $\omega$. Let $\mu^*$ be the smallest mean over the cycles reachable from $s_0$.

{{< theorem note="Optimal Average Cost" label="thm:ddp-average-optimal" >}}
The optimal average cost from $s_0$ is $\mu^*$, attained by the stationary policy that goes to a minimum-mean cycle and loops around it; no policy, even history-dependent and randomized, does better.
{{< /theorem >}}

{{< proof >}}
The looping policy has average cost $\mu^*$, because the cost of reaching the cycle is finite and the prefix does not count. Conversely, let $n = \lvert\mathcal{V}\rvert$, $\bar c = \max_e \lvert c(e)\rvert$, and take any trajectory of $T$ steps. While the walk has a repeated vertex it contains a simple cycle; cut it out. Every removed cycle $\omega$ is reachable from $s_0$ and costs $\lvert\omega\rvert\,\mu(\omega) \ge \lvert\omega\rvert\,\mu^*$, and what remains at the end is a simple path, with $r \le n - 1$ edges, costing at least $-r\bar c$. Hence the cost of the $T$ steps is at least $(T - r)\mu^* - r\bar c = T\mu^* - r(\mu^* + \bar c) \ge T\mu^* - (n - 1)(\mu^* + \bar c)$, using $\mu^* \ge -\bar c$, for every trajectory and so in expectation, and dividing by $T$ and letting $T \to \infty$ gives an average of at least $\mu^*$.
{{< /proof >}}

Finding a minimum-mean cycle is therefore a planning algorithm for the average-cost criterion. Karp found a formula for $\mu^*$ in terms of quantities that one Bellman–Ford-like pass computes.{{< cite "karp1978" >}} Fix a root $r$ from which every vertex is reachable, and let $d_k(v)$ be the cost of the cheapest walk with *exactly* $k$ edges from $r$ to $v$ ($\infty$ if there is none). Then $d_0(r) = 0$, $d_0(v) = \infty$ for $v \ne r$, and $d_{k+1}(v) = \min_{(u, v) \in \mathcal{E}} [d_k(u) + c(u, v)]$.

{{< theorem note="Karp's Minimum Mean Cycle Formula" label="thm:ddp-karp" >}}
With $n = \lvert\mathcal{V}\rvert$ and the convention that a quotient with $d_n(v) = \infty$ is $\infty$,

$$
\mu^* = \min_{v \in \mathcal{V}} \; \max_{0 \le k \le n - 1} \frac{d_n(v) - d_k(v)}{n - k}. \label{eq:ddp-karp}
$$
{{< /theorem >}}

{{< proof >}}
*Shift.* Subtracting a constant $\Delta$ from every edge cost lowers every cycle mean by $\Delta$, and lowers $d_k(v)$ by $k\Delta$, so it lowers each quotient $(d_n(v) - d_k(v))/(n - k)$ by exactly $\Delta$. Both sides of {{< eqref "eq:ddp-karp" >}} move together, and it suffices to prove the formula when $\mu^* = 0$: every cycle has nonnegative cost and some cycle has cost zero.

*Every quotient maximum is $\ge 0$.* Without negative cycles, the shortest walk cost $\delta(v)$ from $r$ to $v$ is attained by a simple path, with $k < n$ edges, so $\delta(v) = \min_{k < n} d_k(v)$. If $d_n(v) < \infty$, then $d_n(v) \ge \delta(v) = d_k(v)$ for some $k < n$, and the maximum over $k$ is at least $0$; if $d_n(v) = \infty$ it is $\infty$.

*Some vertex attains $0$.* Let $\omega$ be a cycle of cost zero, $w$ a vertex on it, and consider the walk $P$ that follows a shortest path from $r$ to $w$ and then goes around $\omega$ many times. For any vertex $x$ on $\omega$, write $c(w \to x)$ and $c(x \to w)$ for the costs of the two arcs of $\omega$; they sum to zero. Then $\delta(x) \le \delta(w) + c(w \to x)$ and $\delta(w) \le \delta(x) + c(x \to w)$, so $\delta(x) = \delta(w) + c(w \to x)$: every prefix of $P$ is a shortest walk to its endpoint. Let $v$ be the endpoint of the prefix of $P$ with exactly $n$ edges; then $d_n(v) = \delta(v) = \min_{k<n} d_k(v)$, so the maximum over $k$ for this $v$ is $0$. Hence the minimum over $v$ is $0 = \mu^*$.
{{< /proof >}}

The table $d_k(v)$ takes $O(\lvert\mathcal{V}\rvert\,\lvert\mathcal{E}\rvert)$ time, like Bellman–Ford. A minimizing cycle is recovered from a minimizing vertex $v$: any cycle on a cheapest $n$-edge walk from $r$ to $v$ has minimum mean. In practice, Howard's policy iteration for the average-cost criterion is usually faster, though without a comparable worst-case bound.{{< cite "dasdan2004" >}}

### In Wolfram Language {#sec:ddp-wl-karp}

{{< marginnote >}}Karp's formula for a cost matrix $\mathbf{C}$ ($\infty$ for missing edges) with root $1$: the table $d_0, \dots, d_n$ by min-plus products along incoming edges, then the min–max of the quotients.{{< /marginnote >}}

```js
const karp = await show`Function[C, With[{n = Length[C]}, With[{dk = NestList[Function[d, Table[Min[d + C[[All, v]]], {v, n}]], ReplacePart[ConstantArray[Infinity, n], 1 -> 0], n]}, Min[Table[Max[Table[If[dk[[n + 1, v]] === Infinity, Infinity, (dk[[n + 1, v]] - dk[[k + 1, v]])/(n - k)], {k, 0, n - 1}]], {v, n}]]]]]`
```

$$
\begin{aligned}
\operatorname{karp} = {} & C\mapsto \text{With}\left[\{n=\text{Length}[C]\}, \right.
\\ &\qquad \left. \text{With}\left[\{\text{dk}=\text{NestList}[d\mapsto \text{Table}[\min (d+C[[\text{All},v]]),\{v, \right. \right.
\\ &\qquad \left. \left. n\}],\text{ReplacePart}[\text{ConstantArray}[\infty ,n],1\to 0],n]\}, \right. \right.
\\ &\qquad \left. \left. \min \left(\text{Table}\left[\max \left(\text{Table}\left[\text{If}\left[\text{dk}[[n+1,v]]\text{===}\infty ,\infty , \right. \right. \right. \right. \right. \right. \right.
\\ &\qquad \left. \left. \left. \left. \left. \left. \left. \frac{\text{dk}[[n+1,v]]-\text{dk}[[k+1,v]]}{n-k}\right],\{k,0,n-1\}\right]\right),\{v, \right. \right. \right. \right.
\\ &\qquad \left. \left. \left. \left. n\}\right]\right)\right]\right]
\end{aligned}
$$

{{< marginnote >}}A graph with five vertices and three cycles: $1 \to 2 \to 3 \to 1$ (mean $2$), $2 \to 4 \to 5 \to 2$ (mean $5/3$) and $1 \to 2 \to 4 \to 1$ (mean $8/3$).{{< /marginnote >}}

```js
const karpC = await show`{{Infinity, 2, Infinity, Infinity, Infinity}, {Infinity, Infinity, 1, 5, Infinity}, {3, Infinity, Infinity, Infinity, Infinity}, {1, Infinity, Infinity, Infinity, -1}, {Infinity, 1, Infinity, Infinity, Infinity}}`
```

$$
\mathbf{C} =
\left(
\begin{array}{ccccc}
 \infty  & 2 & \infty  & \infty  & \infty  \\
 \infty  & \infty  & 1 & 5 & \infty  \\
 3 & \infty  & \infty  & \infty  & \infty  \\
 1 & \infty  & \infty  & \infty  & -1 \\
 \infty  & 1 & \infty  & \infty  & \infty  \\
\end{array}
\right)
$$

{{< marginnote >}}Karp's formula and the brute-force minimum of the mean over all the cycles of the graph agree: the cycle through the negative edge, of mean $5/3$, is the cheapest way to run forever.{{< /marginnote >}}

```js
await show`{${karp}[${karpC}], Min[Map[Function[cyc, Mean[Map[${karpC}[[First[#], Last[#]]] &, List @@@ cyc]]], FindCycle[Graph[Flatten[Table[If[${karpC}[[i, j]] =!= Infinity, {DirectedEdge[i, j]}, {}], {i, 5}, {j, 5}]]], Infinity, All]]]}`
```

$$
\left\{\frac{5}{3},\frac{5}{3}\right\}
$$

## The Linear–Quadratic Regulator {#sec:ddp-lqr}

Dynamic programming over a discretized continuous state space suffers the **curse of dimensionality**{{< index "curse of dimensionality" >}}: a grid with $k$ points per axis has $k^n$ cells in dimension $n$. One continuous problem escapes it entirely, because its value functions stay in a finite-dimensional family. The **linear–quadratic regulator**{{< index "linear-quadratic regulator" >}} (LQR) minimizes

$$
\sum_{t=0}^{T-1}\bigl(s_t^\top \mathbf{Q}_t s_t + a_t^\top \mathbf{R}_t a_t\bigr) + s_T^\top \mathbf{Q}_T s_T
\quad\text{subject to}\quad s_{t+1} = \mathbf{A}_t s_t + \mathbf{B}_t a_t, \label{eq:ddp-lqr}
$$

with $s_0$ given, symmetric $\mathbf{Q}_t \succeq 0$ (positive semidefinite) and $\mathbf{R}_t \succ 0$ (positive definite).{{< cite "kalman1960" >}}

{{< proposition note="Riccati Recursion" label="prop:ddp-riccati" >}}
The optimal cost-to-go is quadratic, $V_t(s) = s^\top \mathbf{P}_t s$, with $\mathbf{P}_T = \mathbf{Q}_T$ and

$$
\begin{aligned}
\mathbf{K}_t &= -\bigl(\mathbf{R}_t + \mathbf{B}_t^\top \mathbf{P}_{t+1}\mathbf{B}_t\bigr)^{-1}\mathbf{B}_t^\top \mathbf{P}_{t+1}\mathbf{A}_t, \\
\mathbf{P}_t &= \mathbf{Q}_t + \mathbf{A}_t^\top \mathbf{P}_{t+1}\mathbf{A}_t - \mathbf{A}_t^\top \mathbf{P}_{t+1}\mathbf{B}_t\bigl(\mathbf{R}_t + \mathbf{B}_t^\top \mathbf{P}_{t+1}\mathbf{B}_t\bigr)^{-1}\mathbf{B}_t^\top \mathbf{P}_{t+1}\mathbf{A}_t,
\end{aligned} \label{eq:ddp-riccati}
$$

each $\mathbf{P}_t$ symmetric positive semidefinite, and the optimal policy is the linear feedback $\pi^*_t(s) = \mathbf{K}_t s$.
{{< /proposition >}}

{{< proof >}}
Backward induction. $V_T(s) = s^\top \mathbf{Q}_T s$. If $V_{t+1}(s) = s^\top \mathbf{P}_{t+1} s$ with $\mathbf{P}_{t+1} \succeq 0$, the Bellman equation reads

$$
V_t(s) = \min_a \Bigl[ s^\top(\mathbf{Q}_t + \mathbf{A}_t^\top \mathbf{P}_{t+1}\mathbf{A}_t)s + a^\top \mathbf{H}_t a + 2 a^\top \mathbf{B}_t^\top \mathbf{P}_{t+1}\mathbf{A}_t s \Bigr], \qquad \mathbf{H}_t = \mathbf{R}_t + \mathbf{B}_t^\top \mathbf{P}_{t+1}\mathbf{B}_t.
$$

Since $\mathbf{R}_t \succ 0$ and $\mathbf{B}_t^\top \mathbf{P}_{t+1}\mathbf{B}_t \succeq 0$, $\mathbf{H}_t \succ 0$ is invertible and the bracket is strictly convex in $a$; its gradient vanishes at $a = \mathbf{K}_t s$, and substituting gives $s^\top \mathbf{P}_t s$ with $\mathbf{P}_t$ as in {{< eqref "eq:ddp-riccati" >}}, symmetric by inspection. Finally $V_t \ge 0$, because all costs are nonnegative, so $\mathbf{P}_t \succeq 0$.
{{< /proof >}}

The cost is polynomial in the dimension and linear in the horizon, and the solution is globally optimal. The resulting controller is also optimal when independent zero-mean noise of finite covariance, Gaussian or not, is added to the dynamics (the noise adds a constant to the cost-to-go but does not change $\mathbf{K}_t$), and the same derivation with a general quadratic cost, including linear and state–action cross terms, and affine dynamics gives an affine policy $a^*_t = \mathbf{K}_t s + \kappa_t$. As $T \to \infty$, under mild conditions (stabilizability of $(\mathbf{A}, \mathbf{B})$ and detectability of $(\mathbf{A}, \mathbf{Q}^{1/2})$), the recursion for a stationary system converges to the unique positive semidefinite solution of the **discrete algebraic Riccati equation**, the fixed point of {{< eqref "eq:ddp-riccati" >}}, and the stationary gain $\mathbf{K}$ stabilizes the system.

{{< example note="The Cart-Pole" label="ex:ddp-cartpole" >}}
A pole of length $\ell$ with a mass $m$ at its tip is hinged on a cart of mass $M$; a horizontal force $f$ acts on the cart, $x$ is the cart's position and $\theta$ the pole's angle from the vertical. The equations of motion are

$$
(M + m)\ddot x - m\ell\ddot\theta\cos\theta + m\ell\dot\theta^2\sin\theta = f, \qquad m\ell\ddot\theta - mg\sin\theta = m\ddot x\cos\theta.
$$

Linearizing at the upright equilibrium ($\sin\theta \approx \theta$, $\cos\theta \approx 1$, $\dot\theta^2 \approx 0$) and solving for the accelerations,

$$
\ddot x = \frac{mg}{M}\theta + \frac{1}{M}f, \qquad \ddot\theta = \frac{g}{\ell}\Bigl(1 + \frac{m}{M}\Bigr)\theta + \frac{1}{M\ell}f.
$$

With the state $s = (x, \dot x, \theta, \dot\theta)$, the action $a = f$ and a time step $\Delta t$, the Euler discretization $s_{t+1} = s_t + \Delta t\,\dot s_t$ is a linear system $s_{t+1} = \mathbf{A}s_t + \mathbf{B}a_t$, and the cost $\theta_t^2 + \alpha f_t^2$ makes stabilizing the pole an LQR problem.{{< sidenote >}}The source prints the factor $1 + n/M$ in $\ddot\theta$; the symbolic linearization below confirms that it is $1 + m/M$.{{< /sidenote >}}
{{< /example >}}

### In Wolfram Language {#sec:ddp-wl-lqr}

In one dimension the Riccati step becomes a rational map, and we can check the proposition against brute-force minimization over the whole control sequence.

{{< marginnote >}}The scalar Riccati map $p \mapsto q + a^2 p - (abp)^2/(r + b^2 p)$, for the dynamics $s_{t+1} = a s_t + b u_t$ and the cost $q s^2 + r u^2$.{{< /marginnote >}}

```js
const ric = await show`Function[p, Simplify[q + a^2 p - (a b p)^2/(r + b^2 p)]]`
```

$$
\operatorname{ric} =
p\mapsto \text{Simplify}\left[q+a^2 p-\frac{(a b p)^2}{r+b^2 p}\right]
$$

{{< marginnote >}}The map simplifies to $q + a^2 r p/(r + b^2 p)$: the control discounts the propagated cost $a^2 p$ by the factor $r/(r + b^2 p) \le 1$.{{< /marginnote >}}

```js
await show`${ric}[p]`
```

$$
\frac{b^2 p q+a^2 p r+q r}{b^2 p+r}
$$

{{< marginnote >}}Two stages with terminal cost $q_T s_2^2$: minimize the total cost over $(u_0, u_1)$ by solving the first-order conditions, and subtract $P_0 s^2$ with $P_0$ obtained by two Riccati steps from $q_T$. The difference is identically zero.{{< /marginnote >}}

```js
await show`With[{cost = q s^2 + r u0^2 + q (a s + b u0)^2 + r u1^2 + qT (a (a s + b u0) + b u1)^2}, Simplify[(cost /. First[Solve[{D[cost, u0] == 0, D[cost, u1] == 0}, {u0, u1}]]) - s^2 ${ric}[${ric}[qT]]]]`
```

$$
0
$$

{{< marginnote >}}The algebraic Riccati equation $p = \operatorname{ric}(p)$ is quadratic in $p$; its two roots, of which the second is the positive one when $q, r > 0$ and $b \ne 0$, since their product is $-qr/b^2 < 0$.{{< /marginnote >}}

```js
await show`Solve[p (r + b^2 p) == q r + b^2 p q + a^2 p r, p]`
```

$$
\begin{aligned}
& \left\{\left\{p\to \frac{b^2 q-r+a^2 r-\sqrt{4 b^2 q r+\left(-b^2 q+r-a^2 r\right)^2}}{2 b^2}\right\}, \right.
\\ &\qquad \left. \left\{p\to \frac{b^2 q-r+a^2 r+\sqrt{4 b^2 q r+\left(-b^2 q+r-a^2 r\right)^2}}{2 b^2}\right\}\right\}
\end{aligned}
$$

{{< marginnote >}}The cart-pole equations of motion solved for $(\ddot x, \ddot\theta)$.{{< /marginnote >}}

```js
const cpAcc = await show`First[Solve[{(M + m) xdd - m l thdd Cos[th] + m l thd^2 Sin[th] == f, m l thdd - m g Sin[th] == m xdd Cos[th]}, {xdd, thdd}]]`
```

$$
\begin{aligned}
& \left\{\text{xdd}\to -\frac{f-l m \text{thd}^2 \sin (\text{th})+g m \cos (\text{th}) \sin (\text{th})}{-m-M+m \cos ^2(\text{th})}, \right.
\\ &\qquad \left. \text{thdd}\to -\frac{f \cos (\text{th})+g m \sin (\text{th})+g M \sin (\text{th})-l m \text{thd}^2 \cos (\text{th}) \sin (\text{th})}{l \left(-m-M+m \cos ^2(\text{th})\right)}\right\}
\end{aligned}
$$

{{< marginnote >}}The Jacobian of $(\ddot x, \ddot\theta)$ with respect to $(\theta, \dot\theta, f)$ at the upright equilibrium: the linearization of {{< xref "ex:ddp-cartpole" "full" >}}, with $(g/\ell)(1 + m/M)$ in the second row.{{< /marginnote >}}

```js
await show`Simplify[D[{xdd, thdd} /. ${cpAcc}, {{th, thd, f}}] /. {th -> 0, thd -> 0, f -> 0}]`
```

$$
\left(
\begin{array}{ccc}
 \frac{g m}{M} & 0 & \frac{1}{M} \\
 \frac{g (m+M)}{l M} & 0 & \frac{1}{l M} \\
\end{array}
\right)
$$

{{< marginnote >}}The Euler-discretized cart-pole with $M = 1$, $m = 0.1$, $\ell = 0.5$, $g = 9.8$ and $\Delta t = 0.02$, as the pair $(\mathbf{A}, \mathbf{B})$.{{< /marginnote >}}

```js
const cpAB = await show`With[{M = 1, m = 1/10, l = 1/2, g = 49/5, dt = 1/50}, {IdentityMatrix[4] + dt {{0, 1, 0, 0}, {0, 0, m g/M, 0}, {0, 0, 0, 1}, {0, 0, g/l (1 + m/M), 0}}, dt {{0}, {1/M}, {0}, {1/(M l)}}}]`
```

$$
(\mathbf{A}, \mathbf{B}) =
\left\{\left(
\begin{array}{cccc}
 1 & \frac{1}{50} & 0 & 0 \\
 0 & 1 & \frac{49}{2500} & 0 \\
 0 & 0 & 1 & \frac{1}{50} \\
 0 & 0 & \frac{539}{1250} & 1 \\
\end{array}
\right),\left(
\begin{array}{c}
 0 \\
 \frac{1}{50} \\
 0 \\
 \frac{1}{25} \\
\end{array}
\right)\right\}
$$

{{< marginnote >}}The stationary LQR gain for the cost $\theta^2 + f^2/10$, from $2000$ Riccati steps, and the moduli of the eigenvalues of the closed loop $\mathbf{A} + \mathbf{B}\mathbf{K}$. Two equal $1$: the cost ignores the cart's position, so the controller balances the pole and leaves the cart drifting at constant velocity. The other two are stable.{{< /marginnote >}}

```js
await show`With[{A = N[${cpAB}[[1]]], B = N[${cpAB}[[2]]], Q = DiagonalMatrix[{0., 0., 1., 0.}], R = {{0.1}}}, With[{P = Nest[Function[P, Q + Transpose[A] . P . A - Transpose[A] . P . B . Inverse[R + Transpose[B] . P . B] . Transpose[B] . P . A], Q, 2000]}, With[{K = -Inverse[R + Transpose[B] . P . B] . Transpose[B] . P . A}, {NumberForm[K, 4], NumberForm[Abs[Eigenvalues[A + B . K]], 4]}]]]`
```

$$
\left\{\left(
\begin{array}{cccc}
 0. & 0. & -21.05 & -4.495 \\
\end{array}
\right),\{1.,1.,0.9102,0.9102\}\right\}
$$

## Iterative LQR and Differential Dynamic Programming {#sec:ddp-ilqr}

For a nonlinear system $s_{t+1} = f(s_t, a_t)$ with smooth costs $c(s, a)$ and $c_T(s)$, the total cost is a smooth function of the control sequence, and the chain rule — backpropagation through time — gives its gradient. Gradient descent then finds a local minimum, but slowly. A better idea is to solve, around the current trajectory, the LQR problem obtained by linearizing the dynamics and taking a second-order expansion of the costs, and to repeat.{{< cite "li2004,tassa2012" >}}

Given a nominal trajectory $(\hat s_t, \hat a_t)$, write $f_s, f_a$ for the derivatives of $f$ and $c_s, c_a, c_{ss}, c_{aa}, c_{as}$ for those of $c$, all at $(\hat s_t, \hat a_t)$. The backward pass propagates a quadratic model $V_s, V_{ss}$ of the cost-to-go, starting from the derivatives of $c_T$ at $\hat s_T$, through the quadratic model of the state–action cost:

$$
\begin{aligned}
Q_s &= c_s + f_s^\top V_s, & Q_{ss} &= c_{ss} + f_s^\top V_{ss} f_s, \\
Q_a &= c_a + f_a^\top V_s, & Q_{aa} &= c_{aa} + f_a^\top V_{ss} f_a, \qquad Q_{as} = c_{as} + f_a^\top V_{ss} f_s, \\
k_t &= -Q_{aa}^{-1}Q_a, & \mathbf{K}_t &= -Q_{aa}^{-1}Q_{as}, \qquad V_s \leftarrow Q_s + \mathbf{K}_t^\top Q_a, \quad V_{ss} \leftarrow Q_{ss} + \mathbf{K}_t^\top Q_{as}.
\end{aligned} \label{eq:ddp-ilqr-backward}
$$

These are exactly the Riccati equations of the LQR problem in the deviations $\delta s = s - \hat s$, $\delta a = a - \hat a$, with an affine term; $k_t$ is the open-loop correction and $\mathbf{K}_t$ the feedback gain. They require $Q_{aa} \succ 0$; when it fails, as it can for nonconvex costs, $Q_{aa}$ is regularized by adding a multiple of the identity.

{{< thm kind="algorithm" note="Iterative LQR (iLQR)" label="alg:ddp-ilqr" >}}
**Input:** dynamics $f$, costs $c$, $c_T$, initial state $s_0$, initial controls $\hat a_0, \dots, \hat a_{T-1}$ (e.g. zero).

1. Roll out $\hat s_{t+1} = f(\hat s_t, \hat a_t)$ from $\hat s_0 = s_0$.
2. Repeat until the decrease of the cost falls below a tolerance:
   1. *Backward pass:* compute $k_t, \mathbf{K}_t$ for $t = T - 1, \dots, 0$ by {{< eqref "eq:ddp-ilqr-backward" >}}.
   2. *Forward pass with line search:* for $\alpha = 1, \tfrac12, \tfrac14, \dots$ roll out $s_0' = s_0$, $a'_t = \hat a_t + \alpha k_t + \mathbf{K}_t(s'_t - \hat s_t)$, $s'_{t+1} = f(s'_t, a'_t)$, until the total cost decreases (or $\alpha$ falls below a minimum, and the iteration stops).
   3. Accept $(\hat s, \hat a) \leftarrow (s', a')$.
{{< /thm >}}

The step size $\alpha$ interpolates between the old trajectory ($\alpha = 0$) and the full LQR step ($\alpha = 1$), keeping the iterate where the Taylor model can be trusted. iLQR is the **Gauss–Newton** method for the control sequence: it uses the curvature of the costs but ignores the curvature of the dynamics. Keeping it — adding $V_s \cdot f_{ss}$, $V_s \cdot f_{aa}$ and $V_s \cdot f_{as}$ to $Q_{ss}$, $Q_{aa}$ and $Q_{as}$ — gives **differential dynamic programming** (DDP), which is Newton's method and converges quadratically near a nondegenerate minimum.{{< cite "mayne1966,jacobson1970" >}} When the residual term $V_s$ is small, as in tracking problems, the two behave alike; when it is large, the difference shows.

### In Wolfram Language {#sec:ddp-wl-ilqr}

We take an overdamped pendulum, $\dot\theta = a - \sin\theta$, discretized with step $1/10$, and ask it to reach the inverted position $\pi$ in $30$ steps from $\theta_0 = 0$ with control cost $a^2/10$ per step and terminal cost $10(\theta_T - \pi)^2$. The derivatives in {{< eqref "eq:ddp-ilqr-backward" >}} are taken symbolically by the kernel from the definitions of $f$ and $c$.

{{< marginnote >}}The dynamics $f(s, a)$, the running cost $c(s, a)$ and the terminal cost $c_T(s)$.{{< /marginnote >}}

```js
const pend = await show`{Function[{s, a}, s + (a - Sin[s])/10], Function[{s, a}, a^2/10], Function[s, 10 (s - Pi)^2]}`
```

$$
(f, c, c_T) =
\left\{\{s,a\}\mapsto s+\frac{1}{10} (a-\sin (s)),\{s,a\}\mapsto \frac{a^2}{10},s\mapsto 10 (s-\pi )^2\right\}
$$

{{< marginnote >}}The rollout of a control sequence from $s_0$, and the total cost of a trajectory (states, controls).{{< /marginnote >}}

```js
const rollCost = await show`{Function[{f, s0, as}, FoldList[f, s0, as]], Function[{c, cT, ss, as}, Total[MapThread[c, {Most[ss], as}]] + cT[Last[ss]]]}`
```

$$
\begin{aligned}
(\operatorname{rollout}, J) = {} & \{\{f,\text{s0},\text{as}\}\mapsto \text{FoldList}[f,\text{s0},\text{as}],\{c,\text{cT},\text{ss},
\\ &\qquad \text{as}\}\mapsto \text{Total}[\text{MapThread}[c,\{\text{Most}[\text{ss}],
\\ &\qquad \text{as}\}]]+\text{cT}(\text{Last}[\text{ss}])\}
\end{aligned}
$$

{{< marginnote >}}The backward pass {{< eqref "eq:ddp-ilqr-backward" >}} for a scalar system, returning $(V_x, V_{xx}, (k_t), (K_t))$. The names follow the text ($V_s$, $Q_{aa}$, …). The flag $w$ adds the dynamics-curvature terms: $w = 0$ is iLQR, $w = 1$ is DDP.{{< /marginnote >}}

```js
const back = await show`Function[{f, c, cT, ss, as, w}, Fold[Function[{acc, t}, With[{s = ss[[t]], a = as[[t]], Vs = acc[[1]], Vss = acc[[2]]}, With[{fs = Derivative[1, 0][f][s, a], fa = Derivative[0, 1][f][s, a]}, With[{Qs = Derivative[1, 0][c][s, a] + fs Vs, Qa = Derivative[0, 1][c][s, a] + fa Vs, Qss = Derivative[2, 0][c][s, a] + fs^2 Vss + w Vs Derivative[2, 0][f][s, a], Qaa = Derivative[0, 2][c][s, a] + fa^2 Vss + w Vs Derivative[0, 2][f][s, a], Qas = Derivative[1, 1][c][s, a] + fa fs Vss + w Vs Derivative[1, 1][f][s, a]}, {Qs - Qas Qa/Qaa, Qss - Qas^2/Qaa, Prepend[acc[[3]], -Qa/Qaa], Prepend[acc[[4]], -Qas/Qaa]}]]]], {cT'[Last[ss]], cT''[Last[ss]], {}, {}}, Reverse[Range[Length[as]]]]]`
```

$$
\begin{aligned}
\operatorname{backward} = {} & \{f,c,\text{cT},\text{ss},\text{as},w\}\mapsto \text{Fold}\left[\{\text{acc}, \right.
\\ &\qquad \left. t\}\mapsto \text{With}\left[\{s=\text{ss}[[t]],a=\text{as}[[t]],\text{Vs}=\text{acc}[[1]], \right. \right.
\\ &\qquad \left. \left. \text{Vss}=\text{acc}[[2]]\},\text{With}\left[\left\{\text{fs}=f^{(1,0)}(s,a),\text{fa}=f^{(0,1)}(s, \right. \right. \right. \right.
\\ &\qquad \left. \left. \left. \left. a)\right\},\text{With}\left[\left\{\text{Qs}=c^{(1,0)}(s,a)+\text{fs} \text{Vs},\text{Qa}=c^{(0,1)}(s, \right. \right. \right. \right. \right.
\\ &\qquad \left. \left. \left. \left. \left. a)+\text{fa} \text{Vs},\text{Qss}=c^{(2,0)}(s,a)+\text{fs}^2 \text{Vss}+w \text{Vs} f^{(2,0)}(s,a), \right. \right. \right. \right. \right.
\\ &\qquad \left. \left. \left. \left. \left. \text{Qaa}=c^{(0,2)}(s,a)+\text{fa}^2 \text{Vss}+w \text{Vs} f^{(0,2)}(s,a), \right. \right. \right. \right. \right.
\\ &\qquad \left. \left. \left. \left. \left. \text{Qas}=c^{(1,1)}(s,a)+\text{fa} \text{fs} \text{Vss}+w \text{Vs} f^{(1,1)}(s,a)\right\}, \right. \right. \right. \right.
\\ &\qquad \left. \left. \left. \left. \left\{\text{Qs}-\frac{\text{Qas} \text{Qa}}{\text{Qaa}},\text{Qss}-\frac{\text{Qas}^2}{\text{Qaa}},\text{Prepend}\left[\text{acc}[[3]], \right. \right. \right. \right. \right. \right.
\\ &\qquad \left. \left. \left. \left. \left. \left. -\frac{\text{Qa}}{\text{Qaa}}\right],\text{Prepend}\left[\text{acc}[[4]],-\frac{\text{Qas}}{\text{Qaa}}\right]\right\}\right]\right]\right], \right.
\\ &\qquad \left. \left\{\text{cT}'(\text{Last}[\text{ss}]),\text{cT}''(\text{Last}[\text{ss}]),\{\},\{\}\right\}, \right.
\\ &\qquad \left. \text{Reverse}[\text{Range}[\text{Length}[\text{as}]]]\right]
\end{aligned}
$$

{{< marginnote >}}The forward pass: the new states and controls for step size $\alpha$.{{< /marginnote >}}

```js
const fwd = await show`Function[{f, ss, as, k, K, al}, With[{ns = FoldList[Function[{s, t}, f[s, as[[t]] + al k[[t]] + K[[t]] (s - ss[[t]])]], First[ss], Range[Length[as]]]}, {ns, Table[as[[t]] + al k[[t]] + K[[t]] (ns[[t]] - ss[[t]]), {t, Length[as]}]}]]`
```

$$
\begin{aligned}
\operatorname{forward} = {} & \{f,\text{ss},\text{as},k,K,\text{al}\}\mapsto \text{With}[\{\text{ns}=\text{FoldList}[\{s,t\}\mapsto f(s,
\\ &\qquad \text{as}[[t]]+\text{al} k[[t]]+K[[t]] (s-\text{ss}[[t]])),\text{First}[\text{ss}],
\\ &\qquad \text{Range}[\text{Length}[\text{as}]]]\},\{\text{ns},
\\ &\qquad \text{Table}[\text{as}[[t]]+\text{al} k[[t]]+K[[t]] (\text{ns}[[t]]-\text{ss}[[t]]),
\\ &\qquad \{t,\text{Length}[\text{as}]\}]\}]
\end{aligned}
$$

{{< marginnote >}}One iteration of Algorithm {{< xref "alg:ddp-ilqr" >}}, given the backward pass, the forward pass and the cost function: the first step size $\alpha \in \{1, 2^{-1}, \dots, 2^{-12}\}$ that lowers the cost.{{< /marginnote >}}

```js
const ilqrStep = await show`Function[{bk, fw, cost, f, c, cT, tr, w}, With[{b = bk[f, c, cT, tr[[1]], tr[[2]], w], J = cost[c, cT, tr[[1]], tr[[2]]]}, First[Append[Select[Table[fw[f, tr[[1]], tr[[2]], b[[3]], b[[4]], 2^-j], {j, 0, 12}], cost[c, cT, #[[1]], #[[2]]] < J &, 1], tr]]]]`
```

$$
\begin{aligned}
\operatorname{iterate} = {} & \{\text{bk},\text{fw},\text{cost},f,c,\text{cT},\text{tr},w\}\mapsto \text{With}\left[\{b=\text{bk}(f,c,\text{cT}, \right.
\\ &\qquad \left. \text{tr}[[1]],\text{tr}[[2]],w),J=\text{cost}(c,\text{cT},\text{tr}[[1]], \right.
\\ &\qquad \left. \text{tr}[[2]])\},\text{First}\left[\text{Append}\left[\text{Select}\left[\text{Table}\left[\text{fw}\left(f, \right. \right. \right. \right. \right. \right.
\\ &\qquad \left. \left. \left. \left. \left. \left. \text{tr}[[1]],\text{tr}[[2]],b[[3]],b[[4]],2^{-j}\right),\{j,0,12\}\right], \right. \right. \right. \right.
\\ &\qquad \left. \left. \left. \left. \text{cost}(c,\text{cT},\text{$\#$1}[[1]],\text{$\#$1}[[2]])<J\&,1\right],\text{tr}\right]\right]\right]
\end{aligned}
$$

{{< marginnote >}}The cost after $0, 1, \dots, 8$ iterations from zero controls, iLQR (first row) and DDP (second row). Both drop from $98.7$ to about $10.7$ in one step; then iLQR closes the remaining gap by a roughly constant factor per iteration, while DDP reaches the optimum $8.6179$ to four decimal places by the fourth.{{< /marginnote >}}

```js
await show`With[{as = ConstantArray[0., 30], f = ${pend}[[1]], c = ${pend}[[2]], cT = ${pend}[[3]]}, Table[Map[NumberForm[${rollCost}[[2]][c, cT, #[[1]], #[[2]]], 6] &, NestList[${ilqrStep}[${back}, ${fwd}, ${rollCost}[[2]], f, c, cT, #, w] &, {${rollCost}[[1]][f, 0., as], as}, 8]], {w, 0, 1}]]`
```

$$
\left(
\begin{array}{ccccccccc}
 98.696 & 10.7363 & 9.27994 & 8.9316 & 8.77815 & 8.70265 & 8.6635 & 8.64265 & 8.63139 \\
 98.696 & 10.7363 & 9.66817 & 8.62192 & 8.61792 & 8.6179 & 8.6179 & 8.6179 & 8.6179 \\
\end{array}
\right)
$$

{{< fig src="images/rl-foundations/ddp-ilqr.svg" label="fig:ddp-ilqr" alt="A semilogarithmic plot of the excess cost against the iteration number from 0 to 30. A black curve for gradient descent decreases slowly and irregularly, and is still near one after thirty iterations. A blue curve for iLQR decreases along a straight line, a constant factor per iteration. A red curve for DDP plunges to the bottom of the plot within five iterations." short="Gradient descent, iLQR and DDP on the overdamped pendulum" >}}The excess cost $J_k - J^*$ against the iteration $k$ for the swing-up of the overdamped pendulum, on a logarithmic scale: gradient descent with backtracking (black), iLQR (blue) and DDP (red), all from zero controls. iLQR, a Gauss–Newton method, converges linearly; DDP, Newton's method, quadratically.{{< /fig >}}

## Beyond the Book {#sec:ddp-beyond}

**Shortest paths after Dijkstra.** For directed graphs with nonnegative real costs, $O(\lvert\mathcal{E}\rvert + \lvert\mathcal{V}\rvert\log\lvert\mathcal{V}\rvert)$ was long thought optimal, because Dijkstra's algorithm sorts the vertices by distance and sorting needs $\Omega(\lvert\mathcal{V}\rvert\log\lvert\mathcal{V}\rvert)$ comparisons. Duan, Mao, Mao, Shu and Yin broke this sorting barrier on sparse graphs with a deterministic $O(\lvert\mathcal{E}\rvert\log^{2/3}\lvert\mathcal{V}\rvert)$ algorithm, which never computes the full order: it combines Dijkstra-style frontiers with a few Bellman–Ford rounds to shrink them.{{< cite "duan2025" >}} At the same time, Dijkstra's algorithm itself, with a suitable heap, was shown to be *universally optimal*: on every graph it is as fast as any algorithm could be on that graph's worst-case weights, when the output is the sorted order of the vertices.{{< cite "haeupler2024" >}} With negative costs, Bellman–Ford's $O(\lvert\mathcal{V}\rvert\,\lvert\mathcal{E}\rvert)$ is still the classical bound for real weights, and for integer weights bounded below by $-W$ the best combinatorial bound for decades was Goldberg's $O(\lvert\mathcal{E}\rvert\sqrt{\lvert\mathcal{V}\rvert}\log W)$,{{< cite "goldberg1995" >}} until Bernstein, Nanongkai and Wulff-Nilsen found a randomized algorithm running in $O(\lvert\mathcal{E}\rvert\log^8\lvert\mathcal{V}\rvert\log W)$ expected time, using the potentials of A\* as a reweighting device to remove negative edges recursively.{{< cite "bernstein2022" >}}

**Learning to control a linear system.** For the infinite-horizon LQR with a random initial state of full-rank covariance, one can search directly over linear policies $a = \mathbf{K}s$. The cost is not convex in $\mathbf{K}$, yet Fazel, Ge, Kakade and Mesbahi proved that exact policy gradient converges to the optimal gain from any stabilizing initial gain at a linear rate, because the cost satisfies a gradient-domination inequality, and that when $(\mathbf{A}, \mathbf{B})$ are unknown, model-free policy gradient reaches $\varepsilon$-optimality with polynomially many rollouts.{{< cite "fazel2018" >}} The same structure, no spurious local minima despite nonconvexity, is the theme of the policy-gradient chapter ({{< xref "ch:pg" "full" >}}). In practice iLQR and DDP are used inside **model predictive control**: the problem is re-solved over a receding horizon at every time step, from the measured state, which turns open-loop trajectory optimization into feedback.{{< cite "tassa2012" >}}

## Exercises {#sec:ddp-exercises}

{{< thm kind="exercise" label="ex:ddp-consistent" >}}
Show that a consistent heuristic is admissible, and give an admissible heuristic on a three-vertex graph that is not consistent.
{{< /thm >}}

{{< details summary="Solution" >}}
Let $v = v_0 \to v_1 \to \dots \to v_k = v_d$ be a shortest path. Consistency gives $h(v_{i-1}) - h(v_i) \le c(v_{i-1}, v_i)$; summing over $i$, the left side telescopes to $h(v) - h(v_d) = h(v)$, and the right side is $d(v, v_d)$. For the second part take edges $a \to b$ and $b \to d$, each of cost $1$, and $h(a) = 2$, $h(b) = 0$, $h(d) = 0$: $h$ is admissible ($h(a) = 2 = d(a, d)$, $h(b) = 0 \le 1$) but $h(a) > c(a, b) + h(b) = 1$.
{{< /details >}}

{{< thm kind="exercise" label="ex:ddp-dp-count" >}}
Finite-horizon DP evaluates $m$ actions, one addition each, at each of $nT$ state–stage pairs. The brute-force enumeration of {{< xref "sec:ddp-wl-dp" "full" >}} evaluates $m^T$ paths from each of the $n$ initial states. For $n = m = 2$, express both counts as functions of $T$ and find the smallest $T$ at which enumeration needs a thousand times more additions than dynamic programming.
{{< /thm >}}

{{< details summary="Solution" >}}
Dynamic programming makes one addition per action at each state–stage pair, $mnT = 4T$ in all; enumeration sums $T + 1$ costs ($T$ stage costs and the terminal cost), hence makes $T$ additions, on each of $n m^T = 2^{T+1}$ paths, $T\,2^{T+1}$ in all. The ratio is $2^{T+1}/4 = 2^{T-1}$, which first exceeds $1000$ at $T = 11$.

{{< marginnote >}}The smallest $T$ with $2^{T-1} > 1000$.{{< /marginnote >}}

```js
await show`SelectFirst[Range[30], 2^(# - 1) > 1000 &]`
```

$$
11
$$

{{< /details >}}

{{< thm kind="exercise" label="ex:ddp-karp-two" >}}
A graph has two vertices and edges $1 \to 2$, $2 \to 1$ of costs $a, b$, and a self-loop $2 \to 2$ of cost $c$. Use Karp's formula to find $\mu^*$.
{{< /thm >}}

{{< details summary="Solution" >}}
The cycles are $1 \to 2 \to 1$, of mean $(a + b)/2$, and the loop, of mean $c$, so the answer must be $\mu^* = \min\{(a + b)/2, c\}$. With root $1$ and $n = 2$: $d_0 = (0, \infty)$, $d_1 = (\infty, a)$, $d_2 = (a + b, a + c)$. A quotient with $d_k(v) = \infty$ and $d_n(v) < \infty$ is $-\infty$ and never attains the maximum. For $v = 1$ only $k = 0$ counts, giving $(a + b)/2$; for $v = 2$ only $k = 1$, giving $(a + c - a)/1 = c$. The minimum over $v$ is $\min\{(a + b)/2, c\}$, and the kernel finds the same with $a, b, c$ symbolic.

{{< marginnote >}}Karp's formula on the symbolic cost matrix.{{< /marginnote >}}

```js
await show`Simplify[${karp}[{{Infinity, a}, {b, c}}], Element[{a, b, c}, Reals]]`
```

$$
\min \left(\frac{a+b}{2},c\right)
$$

{{< /details >}}
