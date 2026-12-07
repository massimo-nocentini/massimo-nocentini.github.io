---
title: "The Structure of Dynamic Programming Processes"
linkTitle: "Structure of Processes"
weight: 30
label: "ch:struct"
---

{{< newthought "Chapters 1 and 2 looked utterly different on the surface" />}} — one deterministic resource splitting, the other a stochastic race against machine failure — yet they yielded identical functional-analytic machinery. Chapter III strips away the domain dressing to expose the universal skeleton of dynamic programming: the **Principle of Optimality**, **invariant imbedding**, the analogy between **causality semigroups** and optimal control, **value-space versus policy-space duality**, and — hidden in its rich exercises — two celebrated combinatorial index theorems: optimal box search and Johnson's two-machine scheduling rule.{{< cite "bellman1957" >}}

## The Principle of Optimality and State Augmentation {#sec:struct-principle}

Every process in Bellman's framework has five elements (§2): a **state vector** $p \in D$, a set of admissible **decisions** $q \in S$, **transformations** $T_q: D \to D$ (deterministic) or transition distributions $dG_q(p, z)$ (stochastic) induced by decisions, the **Markov property** that past history affects the future only through the current state $p$, and a **criterion function** $R(p_N)$ of the terminal state.

{{< definition note="The Principle of Optimality (Ch. III, §3)" label="def:struct-optimality" >}}
An optimal policy has the property that whatever the initial state and initial decision are, the remaining decisions must constitute an optimal policy with regard to the state resulting from the first decision.
{{< /definition >}}

Bellman remarks wryly that a proof by contradiction is immediate — yet cautions in §2 that *one can neither axiomatize mathematical formulation nor legislate away ingenuity*: the Principle of Optimality holds **only if the state $p$ is chosen rich enough to make the criterion separable and monotone**. For additive returns $z_k = z_{k-1} + r(p_k, q_k)$, the accumulated return $z$ drops out of the state; for a nonlinear utility $\phi(R)$ such as $\Pr(R \ge R_0)$, however, $z$ *must* be appended to the state vector (as Bellman already did in Ch. II, Exercise 1), and when the post-decision state $z$ is *unobserved* (§5), the state itself must be lifted to the space of probability distributions — Bellman's 1957 anticipation of **belief-state POMDPs**!

Imbedding one isolated $(p, N)$-problem in the family $f_N(p) = \max R(p_N)$ (the *principle of continuity*, §4) translates the Principle of Optimality into three canonical functional equations:

- **Discrete deterministic (§4):** $f_N(p) = \max_{q \in S} f_{N-1}(T_q(p))$, with infinite-stage fixed point $f(p) = \max_{q \in S} f(T_q(p))$.
- **Discrete stochastic (§5):** $f_N(p) = \max_{q \in S} \int_{z \in D} f_{N-1}(z)\,dG_q(p, z)$, with infinite-stage equation $f(p) = \max_{q \in S} \int_D f(z)\,dG_q(p, z)$.
- **Continuous deterministic (§6):** writing $f(p; T)$ for the optimal return over $[0, T]$,

$$
f(p; S + T) = \sup_{D[0, S]} f(p_S; T), \label{eq:struct-cont}
$$

whose $S \to 0$ infinitesimal limit is a first-order nonlinear partial differential equation (developed in {{< xref "ch:bot" "full" >}} and {{< xref "ch:var" "full" >}}).

## Causality as a Semigroup, Optimality as a Controlled Semigroup {#sec:struct-semigroup}

In §9, Bellman draws one of the deepest conceptual analogies in the entire monograph. Consider a deterministic physical system *without decisions*, governed by the autonomous ODE $\dot x = g(x)$, $x(0) = c$, with unique flow $x(t) = \Phi(c, t)$. Uniqueness of solutions is the analytical expression of **causality**:

$$
\Phi(c, s + t) = \Phi\bigl(\Phi(c, s), t\bigr) \qquad (s, t \ge 0). \label{eq:struct-semigroup}
$$

This is the **semigroup law**{{< index "semigroup property" >}} of dynamical systems. Now compare {{< eqref "eq:struct-semigroup" >}} with {{< eqref "eq:struct-cont" >}}:

$$
\Phi(c, S + T) = \Phi(\Phi(c, S), T) \qquad \longleftrightarrow \qquad f(p; S + T) = \sup_{D[0, S]} f(p_S; T).
$$

Dynamic programming is literally the **controlled (nonlinear, max-plus) generalization of semigroup theory**! In classical mechanics, the uncontrolled semigroup propagates a state forward deterministically; in dynamic programming, the Bellman operator $\mathcal{S}_S[f](p) = \sup_{D[0,S]} \bigl[\int_0^S r\,dt + f(p_S)\bigr]$ forms a **nonlinear order-preserving semigroup** $\mathcal{S}_{S+T} = \mathcal{S}_S \circ \mathcal{S}_T$ whose infinitesimal generator is the Hamilton–Jacobi–Bellman operator.

## Approximation in Policy Space Revisited {#sec:struct-policy}

In §10, Bellman sharpens the duality between *function space* ($f(p)$) and *policy space* ($q(p)$) into two distinct monotone algorithms starting from an initial policy $q_0(p)$ with return $f_0(p) = f_0(T_{q_0}(p))$:

{{< thm kind="algorithm" note="Two Forms of Policy-Space Iteration (Ch. III, §10)" label="alg:struct-pi" >}}
**Input:** initial admissible policy $q_0(p)$ and its exact return $f_0(p)$.

1. *Pure Policy Iteration:* given $f_n$, set $q_{n+1}(p) \in \operatorname{argmax}_q f_n(T_q(p))$, and evaluate $f_{n+1}$ as the exact solution of the linear equation $f_{n+1}(p) = f_{n+1}(T_{q_{n+1}}(p))$.
2. *Policy-Initialized Value Iteration:* set $f_1(p) = \max_q f_0(T_q(p))$ and iterate $f_{n+1}(p) = \max_q f_n(T_q(p))$.
{{< /thm >}}

Both generate monotone increasing sequences $f_0 \le f_1 \le f_2 \le \cdots$. Bellman notes in §10 that pure policy iteration is harder to analyze in general discrete spaces (where $q_{n+1}$ may fail to be continuous), yet becomes *indispensable* in the continuous calculus of variations ({{< xref "ch:var" "full" >}}, §22) where value iteration collapses to the identity as $S \to 0$.

## Combinatorial Gems: Box Search and Johnson's Scheduling Rule {#sec:struct-comb}

The exercises of Chapter III contain two classic applications where Bellman's interchange method produces exact combinatorial algorithms.

**Optimal Search in $N$ Boxes (Exercises 1–3).** A ball is hidden in box $k \in \{1, \dots, N\}$ with prior probability $p_k$. Inspecting box $k$ takes time $t_k > 0$ and has overlook probability $q_k \in [0, 1)$ (so given the ball is in box $k$, a look finds it with probability $1 - q_k$). Writing $f(p_1, \dots, p_N)$ for the minimum expected time to find the ball, Bayes's rule after an unsuccessful look in box $k$ updates the posterior to $p'_k = \frac{p_k q_k}{1 - p_k(1 - q_k)}$ and $p'_j = \frac{p_j}{1 - p_k(1 - q_k)}$ ($j \ne k$), giving

$$
f(p) = \min_{1 \le k \le N}\Bigl[t_k + \bigl(1 - p_k(1 - q_k)\bigr) f(p')\Bigr]. \label{eq:struct-search}
$$

Comparing "look in $i$ then $j$" against "look in $j$ then $i$": both orders leave the *exact same* posterior $p''$ if both looks fail, with identical total failure probability $1 - p_i(1 - q_i) - p_j(1 - q_j)$! Subtracting cancels the unknown continuation value $f(p'')$ identically:

$$
f_{ij}(p) - f_{ji}(p) = p_j(1 - q_j) t_i - p_i(1 - q_i) t_j,
$$

proving **Bellman's search index rule**: always inspect the box maximizing $\frac{p_k(1 - q_k)}{t_k}$ — the probability of finding the ball per unit time!

**Johnson's Two-Machine Flow-Shop Rule (Exercises 8–10).** $N$ jobs must pass through Machine 1 (taking time $a_i$) and then Machine 2 (taking time $b_i$). If Machine 2 is currently committed for $t$ hours ahead, scheduling job $i$ first commits Machine 2 for $b_i + \max(t - a_i, 0)$ hours after $a_i$ elapses, yielding Bellman's recurrence

$$
f(a_1, b_1, \dots, a_N, b_N; t) = \min_{1 \le i \le N}\Bigl[a_i + f\bigl(\dots, (0, 0), \dots;\; b_i + \max(t - a_i, 0)\bigr)\Bigr]. \label{eq:struct-johnson}
$$

Comparing job $i$ then $j$ against job $j$ then $i$: both finish on Machine 1 at time $a_i + a_j$, and since $f(\cdot; t)$ is nondecreasing in $t$, order $(i, j)$ dominates $(j, i)$ for every $t$ iff the resulting Machine 2 commitment $T_{ij}(t) = b_j + \max(b_i + \max(t - a_i, 0) - a_j, 0)$ satisfies $T_{ij}(t) \le T_{ji}(t)$. Expanding the nested maxima gives

$$
T_{ij}(t) = \max\bigl(t + b_i + b_j - a_i - a_j,\; b_i + b_j - a_j,\; b_j\bigr),
$$

whose first term is symmetric in $(i, j)$, leaving $\max(b_i + b_j - a_j, b_j) \le \max(b_i + b_j - a_i, b_i)$, or subtracting $b_i + b_j$ and negating:

$$
\min(a_i, b_j) \le \min(a_j, b_i) \qquad \text{(Johnson's rule, 1954).} \label{eq:struct-jrule}
$$

{{< cite "johnson1954" >}}

## In Wolfram Language {#sec:struct-wl}

We verify the semigroup flow property, the commutator cancellation in optimal box search, and the algebraic derivation of Johnson's two-machine scheduling criterion {{< eqref "eq:struct-jrule" >}} symbolically.

{{< marginnote >}}Semigroup law {{< eqref "eq:struct-semigroup" >}} checked symbolically on the nonlinear logistic ODE $\dot x = r x(1 - x)$, $x(0) = c$: $\Phi(\Phi(c, s), t) - \Phi(c, s + t)$ vanishes identically.{{< /marginnote >}}

```js
await show`With[{phi = Function[{c, t}, c/(c + (1 - c) Exp[-r t])]}, Simplify[phi[phi[c, s], t] - phi[c, s + t]]]`
```

$$
0
$$

{{< marginnote >}}Optimal box search {{< eqref "eq:struct-search" >}}: comparing "inspect box $i$ then $j$" against "inspect box $j$ then $i$" with an arbitrary continuation $F$ cancels $F$ identically and isolates $p_j(1 - q_j) t_i - p_i(1 - q_i) t_j$, yielding the index rule $p_i(1 - q_i)/t_i \ge p_j(1 - q_j)/t_j$.{{< /marginnote >}}

```js
await show`With[{fij = Subscript[t, i] + (1 - Subscript[p, i] (1 - Subscript[q, i])) Subscript[t, j] + (1 - Subscript[p, i] (1 - Subscript[q, i]) - Subscript[p, j] (1 - Subscript[q, j])) F, fji = Subscript[t, j] + (1 - Subscript[p, j] (1 - Subscript[q, j])) Subscript[t, i] + (1 - Subscript[p, j] (1 - Subscript[q, j]) - Subscript[p, i] (1 - Subscript[q, i])) F}, Factor[fij - fji]]`
```

$$
p_j t_i-p_j q_j t_i-p_i t_j+p_i q_i t_j
$$

{{< marginnote >}}Johnson's two-machine commitment function $T_{ij}(t) = b_j + \max(b_i + \max(t - a_i, 0) - a_j, 0)$ simplified for $t = 0$: subtracting $b_i + b_j$ from $T_{ij}(0) - T_{ji}(0)$ proves $T_{ij}(0) \le T_{ji}(0) \iff \min(a_i, b_j) \le \min(a_j, b_i)$ over all positive reals.{{< /marginnote >}}

```js
await show`With[{Tij = Function[{ai, bi, aj, bj}, bj + Max[bi + Max[-ai, 0] - aj, 0]]}, FullSimplify[Tij[ai, bi, aj, bj] <= Tij[aj, bj, ai, bi] \[Equivalent] Min[ai, bj] <= Min[aj, bi], ai > 0 && bi > 0 && aj > 0 && bj > 0]]`
```

$$
\text{True}
$$

{{< marginnote >}}Johnson's exact makespan formula (Ch. III, Exercise 10): on four jobs with $(a_i, b_i) = (3, 6), (5, 2), (1, 4), (4, 5)$, sorting by Johnson's rule gives total makespan $18$, matching brute-force minimization over all $4! = 24$ permutations.{{< /marginnote >}}

```js
await show`With[{jobs = {{3, 6}, {5, 2}, {1, 4}, {4, 5}}, makespan = Function[ord, Total[ord[[All, 1]]] + Max[Table[Sum[ord[[k, 1]], {k, 1, u}] - Sum[ord[[k, 2]], {k, 1, u - 1}], {u, 1, Length[ord]}]] + Total[ord[[All, 2]]] - Total[ord[[All, 1]]]]}, With[{jOrd = Sort[jobs, Min[#1[[1]], #2[[2]]] <= Min[#2[[1]], #1[[2]]] &]}, {jOrd, makespan[jOrd], Min[makespan /@ Permutations[jobs]]}]]`
```

$$
\left\{\left(
\begin{array}{cc}
 1 & 4 \\
 3 & 6 \\
 4 & 5 \\
 5 & 2 \\
\end{array}
\right),18,18\right\}
$$

## Beyond the Book {#sec:struct-beyond}

**Abstract axioms for the Principle of Optimality.** Mitten{{< cite "mitten1964" >}} and later Bertsekas{{< cite "bertsekas2022" >}} distilled Bellman's verbal Principle of Optimality into exact algebraic axioms: a multi-stage composition operator $H(x, u, J)$ obeys dynamic programming whenever it is **monotone** ($J \le J' \implies H(x, u, J) \le H(x, u, J')$), covering not only additive expected returns, but also minimax objectives, multiplicative risk-sensitive returns, and shortest-path tropical algebras.

**Max-plus / tropical semigroups and belief-state POMDPs.** Bellman's §9 remark that dynamic programming generalizes semigroups blossomed into **idempotent (max-plus / tropical) analysis**,{{< cite "baccelli1992" >}} where the Bellman operator becomes *linear* over the semiring $(\mathbb{R} \cup \{-\infty\}, \max, +)$ and the Lax–Oleinik formula represents viscosity solutions of Hamilton–Jacobi equations as nonlinear semigroups. Meanwhile, Bellman's §5 distinction between observable and unobservable stochastic transitions became the theory of **partially observable Markov decision processes (POMDPs)**, pioneered by Åström{{< cite "astrom1965" >}} and Smallwood and Sondik,{{< cite "smallwood1973" >}} who proved that the finite-horizon belief-space value function is piecewise linear and convex.

## Exercises {#sec:struct-exercises}

{{< thm kind="exercise" label="ex:struct-nonsep" >}}
Give a two-stage deterministic example where the criterion is the *variance* (or non-monotone function) of stage rewards and show why the Principle of Optimality fails unless the state is augmented.
{{< /thm >}}

{{< details summary="Solution" >}}
Suppose at $t = 0$ we choose $r_0 \in \{0, 2\}$ (both leading to the same state $s_1$), and at $t = 1$ we choose $r_1 \in \{0, 3\}$, wishing to minimize $(r_0 + r_1 - 2)^2$. From $s_1$ alone, the subproblem minimizing $(r_1 - 2)^2$ prefers $r_1 = 3$ (cost $1$) over $r_1 = 0$ (cost $4$). Yet if $r_0 = 2$ was chosen at $t = 0$, the globally optimal continuation is $r_1 = 0$ (total cost $0$), not $r_1 = 3$ (total cost $9$). Because $(r_0 + r_1 - 2)^2$ is not monotone in the tail cost $(r_1 - 2)^2$, the Principle of Optimality fails in the unaugmented state $s_1$; appending the running sum $z = r_0$ to the state restores separability immediately.
{{< /details >}}

{{< thm kind="exercise" label="ex:struct-search-loc" >}}
In Bellman's box-search problem (Ch. III, Exercise 3), suppose we only wish to *locate* which box holds the ball (so once $N - 1$ boxes are known empty, we need not inspect the last one when $q_k = 0$). Show why for $N = 2$ one simply inspects the cheaper box ($\min t_k$), whereas for $N = 3$ comparing inspection orders $(1, 2)$ versus $(2, 1)$ (skipping box $3$) recovers Bellman's index rule $p_1/t_1 > p_2/t_2$ — illustrating why the highest-index box is examined first *or not at all*.
{{< /thm >}}

{{< details summary="Solution" >}}
With $q_k = 0$ and $N = 2$, inspecting box $1$ alone reveals with certainty whether the ball is in box $1$ or box $2$ in expected time $t_1$, whereas inspecting box $2$ alone takes $t_2$; hence one simply picks the cheaper box $\min(t_1, t_2)$, regardless of $p_1, p_2$. For $N = 3$, once a single box (say box $3$) is designated as the uninspected fallback, inspecting $(1, 2)$ takes expected time $t_1 + (1 - p_1)t_2$ while $(2, 1)$ takes $t_2 + (1 - p_2)t_1$, so $(1, 2)$ beats $(2, 1)$ iff $p_1/t_1 > p_2/t_2$. Consequently, the boxes that *are* inspected are ordered by decreasing $p_k/t_k$, while the single skipped box can even be the one of highest $p_k/t_k$ if its inspection time $t_k$ is huge — Bellman's exact conclusion in Exercise 3!

{{< marginnote >}}Three-box location problem ($q_k = 0$): comparing expected time of inspecting box $1$ then $2$ (skipping $3$) versus $2$ then $1$ yields $p_2 t_1 - p_1 t_2$.{{< /marginnote >}}

```js
await show`Factor[(Subscript[t, 1] + (1 - Subscript[p, 1]) Subscript[t, 2]) - (Subscript[t, 2] + (1 - Subscript[p, 2]) Subscript[t, 1])]`
```

$$
p_2 t_1-p_1 t_2
$$

{{< /details >}}
