---
title: "Existence, Uniqueness, and Contraction"
linkTitle: "Existence and Uniqueness"
weight: 40
label: "ch:exist"
---

{{< newthought "Bellman remarks in Chapter IV" />}} that dynamic programming equations form *a bridge between the well-regulated preserve of linear equations and the as yet untamed jungle of nonlinear equations* (§1). The reason is quasi-linearity: taking the supremum over a family of linear affine operators preserves a universal Lipschitz bound that completely bypasses the thorny regularity of optimal policies. This chapter develops Bellman's **Fundamental Inequality**, his three-part taxonomy of Bellman equations (**Type One**, **Type Two**, and **Type Three**), perturbation stability, and a remarkable 1957 **belief-space POMDP** solved without uniform discounting.{{< cite "bellman1957" >}}

## Bellman's Fundamental Inequality {#sec:exist-lemma}

Consider two affine Stieltjes integral operators acting on functions over a state domain $D$:

$$
S_1(f_1, p, q) = g(p, q) + \int_{r \in D} f_1(r)\,dG(p, q, r), \qquad
S_2(F_1, p, q) = h(p, q) + \int_{r \in D} F_1(r)\,dG(p, q, r),
$$

with nonnegative measure $dG(p, q, r) \ge 0$, and put $f_2(p) = \sup_q S_1(f_1, p, q)$ and $F_2(p) = \sup_q S_2(F_1, p, q)$.

{{< lemma note="Bellman's Fundamental Inequality (Ch. IV, Lemma 1)" label="lem:exist-fund" >}}
For every state $p \in D$,

$$
\bigl\lvert f_2(p) - F_2(p) \bigr\rvert \le \sup_{q \in S}\Bigl[\bigl\lvert g(p, q) - h(p, q)\bigr\rvert + \int_{r \in D} \bigl\lvert f_1(r) - F_1(r)\bigr\rvert\,dG(p, q, r)\Bigr]. \label{eq:exist-fund}
$$
{{< /lemma >}}

{{< proof >}}
Assume first that the suprema are attained at $q = q(p)$ for $f_2$ and $\bar q = \bar q(p)$ for $F_2$. Then $f_2(p) = S_1(f_1, p, q) \ge S_1(f_1, p, \bar q)$ and $F_2(p) = S_2(F_1, p, \bar q) \ge S_2(F_1, p, q)$, giving the sandwich

$$
S_1(f_1, p, \bar q) - S_2(F_1, p, \bar q) \le f_2(p) - F_2(p) \le S_1(f_1, p, q) - S_2(F_1, p, q).
$$

Using $a \le c \le b \implies \lvert c\rvert \le \max(\lvert a\rvert, \lvert b\rvert)$ and the triangle inequality inside each integral immediately yields {{< eqref "eq:exist-fund" >}}. When the suprema are not attained, choose $\varepsilon$-optimal $q_\varepsilon, \bar q_\varepsilon$ and let $\varepsilon \to 0$.
{{< /proof >}}

In the deterministic-transition specialization $f(p) = \sup_q [g(p, q) + h(p, q) f(T(p, q))]$, {{< eqref "eq:exist-fund" >}} gives $\lvert T^* f_1(p) - T^* F_1(p)\rvert \le \sup_q \lvert h(p, q)\rvert\,\lvert f_1(T(p, q)) - F_1(T(p, q))\rvert$, the exact engine behind every contraction and stability proof in the book.

## Type One, Type Two, and Stability {#sec:exist-types}

Bellman partitions infinite-horizon functional equations $f(p) = \sup_q [g(p, q) + h(p, q) f(T(p, q))]$ according to the *mechanism* that forces contraction:

- **Equations of Type One (§3, Theorem 1 — State-Shrinking / Caccioppoli):** $\lvert h(p, q)\rvert \le 1$, $g(0, q) = 0$, the state map shrinks uniformly, $\lVert T(p, q)\rVert \le a\lVert p\rVert$ ($0 < a < 1$), and $\sum_{n=0}^\infty v(a^n c) < \infty$ where $v(c) = \sup_{\lVert p\rVert \le c,\, q} \lvert g(p, q)\rvert$. Then there is a *unique* solution continuous at $p = 0$ with $f(0) = 0$; successive approximations converge uniformly on every ball $\lVert p\rVert \le c$, and perturbing $g$ to $G$ with $\sup_{\lVert p\rVert \le c,\, q}\lvert G - g\rvert = u(c)$ shifts the solution by at most $\sum_{n=0}^\infty u(a^n c)$ (Theorem 3). Chapter 1's allocation equation is the archetype.
- **Equations of Type Two (§4, Theorem 2 — Discounting / Survival-Shrinking):** $\lvert h(p, q)\rvert \le a < 1$ uniformly on bounded balls, while the state transformation merely preserves boundedness ($\lVert T(p, q)\rVert \le \lVert p\rVert$ or $D$ bounded). Then there is a *unique* solution bounded on bounded subsets of $D$ (vanishing at $0$ is no longer required!), successive approximations converge geometrically at rate $a^n$, and a perturbation of size $u(c)$ shifts the solution by at most $u(c)/(1 - a)$ (Theorem 4). Chapter 2's gold-mining equation and Chapter 5's discounted inventory equation (Theorem 6, §9) are the archetypes.
- **Equations of Type Three (§8):** everything else — where *neither* the state shrinks uniformly *nor* a uniform discount factor $a < 1$ is present!

For *all* three types when $h(p, q) \ge 0$, starting from a policy-induced $f_0(p) = g(p, q_0) + h(p, q_0) f_0(T(p, q_0))$ makes $f_{n+1} = \sup_q [g + h f_n(T)]$ monotone nondecreasing (§5): as long as $\{f_n\}$ stays bounded, its pointwise limit $f$ exists and satisfies the functional equation even without geometric contraction!

## A Type-Three Masterpiece: Belief-Space Inspection and Control {#sec:exist-type3}

To show the subtlety of Type-Three equations, Bellman analyzes in §8 (Theorem 5) an undiscounted minimum-expected-time problem on the probability simplex $\Delta_n = \{p = (p_0, p_1, \dots, p_n) : p_k \ge 0,\ \sum_{k=0}^n p_k = 1\}$. A hidden system occupies one of $n + 1$ states $\{0, 1, \dots, n\}$ with belief distribution $p$; we want to drive it to state $0$ *with certainty* in minimum expected time, choosing at each step between:

- **$L$ (Look / Observe):** spend $1$ unit of time to observe the true state, collapsing belief $p$ to vertex $e_k$ with probability $p_k$ (and stopping immediately if $k = 0$);
- **$A_l$ (Act without observing):** spend $1$ unit of time applying operation $l \in \{1, \dots, M\}$, transforming belief $p$ deterministically into $T_l p$ (a linear stochastic update on the simplex).

The Principle of Optimality yields the undiscounted belief-space Bellman equation

$$
f(p) = \min\Bigl\{1 + \sum_{k=1}^n p_k f(e_k),\; \min_{1 \le l \le M}\bigl[1 + f(T_l p)\bigr]\Bigr\} \quad (p \ne e_0), \qquad f(e_0) = 0. \label{eq:exist-type3}
$$

There is no discount factor ($h \equiv 1$ on every action $A_l$), and $T_l$ does not shrink the simplex to $e_0$ uniformly in $L^1$ except in the *non-target* coordinates!

{{< theorem note="Existence and Uniqueness for the Type-Three Belief Equation (Ch. IV, Theorem 5)" label="thm:exist-type3" >}}
If every operation $T_l$ uniformly contracts the non-zero probability mass — that is, $\sum_{k=1}^n (T_l p)_k \le c_1 < 1$ for every $l$ and every $p \in \Delta_n$ (equivalently, $(T_l p)_0 \ge 1 - c_1 > 0$) — then {{< eqref "eq:exist-type3" >}} possesses a unique bounded solution $f$ on $\Delta_n$, positive for all $p \ne e_0$.
{{< /theorem >}}

{{< proof >}}
**Existence** uses monotone policy-space approximation: let $F_1$ be the return of the alternating policy $L, T_1, L, T_1, \dots$ and $F_2$ that of $T_1, L, T_1, L, \dots$. Since $F_2(e_i) = 2 + \sum_{k=1}^n (T_1 e_i)_k F_2(e_k)$ has row sums $\le c_1 < 1$, it solves uniquely with $F_2 > 0$. Starting from $f_0 = \min(F_1, F_2)$, the Bellman iterates satisfy $f_0 \ge f_1 \ge \cdots \ge 1$ on $p \ne e_0$, converging monotonically to a bounded solution $f$.

**Uniqueness** proceeds in two brilliant steps. Let $f, g$ be any two bounded solutions.
*Step 1 (Vertex Maximum Principle, Lemma 2):* $\sup_{p \in \Delta_n}\lvert f(p) - g(p)\rvert = \max_{1 \le k \le n}\lvert f(e_k) - g(e_k)\rvert$. Indeed, whenever $p$ is close enough to $e_0$ that $\sum_{k=1}^n p_k \max(f(e_k), g(e_k)) < 1$, the look action $L$ yields $< 2$ while every action $A_l$ yields $1 + f(T_l p) \ge 2$, so *both* $f$ and $g$ must choose $L$ there! For any $p$, iterating Bellman's inequality {{< eqref "eq:exist-fund" >}} pushes $T_{l_m}\cdots T_{l_1} p$ into the $L$-neighborhood of $e_0$ in finitely many steps (under the absorbing-target contraction $\sum_{k=1}^n (T_l p)_k \le c_1 \sum_{k=1}^n p_k$, so $\sum_{k=1}^n (T^m p)_k \le c_1^m \to 0${{< sidenote >}}Notice a subtle point in Bellman's statement of eq. (8.3) (p. 126): requiring only $\sum_{k=1}^n (T_l p)_k \le c_1 < 1$ guarantees that the linear system for $F_2(e_i)$ is nonsingular and $p_{0n} \ge 1 - c_1 > 0$, *provided* $p_0$ grows close enough to $1$ after $m$ steps for $L$ to beat $A_l$. When $T_l$ is an absorbing-at-$0$ Markov matrix ($T_l e_0 = e_0$), $\sum_{k=1}^n (T_l p)_k \le c_1 \sum_{k=1}^n p_k$ holds automatically, making $T^m p \to e_0$ geometrically and forcing entry into the $L$-region in finitely many moves!{{< /sidenote >}}), where $\lvert f(p) - g(p)\rvert \le \sum_{k=1}^n p_k \lvert f(e_k) - g(e_k)\rvert \le \max_k \lvert f(e_k) - g(e_k)\rvert$.

*Step 2 (Path Coupling):* Let $k^*$ maximize $\lvert f(e_k) - g(e_k)\rvert = M$. If $M > 0$, $e_{k^*}$ cannot be in the $L$-region (since $f(e_{k^*}) < 1 + f(e_{k^*})$), so both $f$ and $g$ choose actions $A_l, A_{l'}$. If both inequalities $f(e_{k^*}) < 1 + f(T_{l'} e_{k^*})$ and $g(e_{k^*}) < 1 + g(T_l e_{k^*})$ were strict, Bellman's inequality would give $M < M$. Thus $f$ and $g$ share a common optimal action $T_l$ at $e_{k^*}$, and inductively along the entire trajectory until they enter the $L$-region together after $m$ steps at belief $p^{(m)}$ with $p^{(m)}_0 > 0$. There $M = \lvert f(e_{k^*}) - g(e_{k^*})\rvert = \lvert f(p^{(m)}) - g(p^{(m)})\rvert \le (1 - p^{(m)}_0) M$, forcing $M = 0$.
{{< /proof >}}

{{< fig src="images/dynamic-programming/exist-type3.svg" label="fig:exist-type3" alt="A plot of the value function f(p) against belief p in [0, 1] for a two-state Type-Three belief-space inspection-control problem. For p between 0 and 1/2, a straight blue segment rises from 1 to 3 (the Look region). Between 1/2 and 1, a red segment rises from 3 to 4 (the Act region), meeting the blue line at a sharp kink at p = 1/2." short="Type-Three belief-space value function: Look versus Act regions" >}}Exact solution of the two-state Type-Three belief-space equation {{< eqref "eq:exist-type3" >}} with one control $T(p) = p/2$ ($p = \Pr(\text{state } 1)$, target state $0$ at $p = 0$). For $p \in (0, 1/2]$ (blue), the optimal decision is *Look* ($L$), giving $f(p) = 1 + 4p$; for $p \in [1/2, 1]$ (red), the optimal decision is *Act* ($A$), halving the error probability $p \mapsto p/2$ until it enters the *Look* region, giving the concave piecewise-linear curve $f(p) = \min(1 + 4p,\, 2 + 2p)$ with kink at $p = 1/2$ and vertex value $f(1) = 4$. Computed and drawn by the Wolfram kernel.{{< /fig >}}

## In Wolfram Language {#sec:exist-wl}

We check Bellman's Fundamental Inequality, Type-One vs. Type-Two perturbation bounds, and solve the two-state Type-Three belief-space equation {{< eqref "eq:exist-type3" >}} in exact symbolic form!

{{< marginnote >}}Two-action symbolic check of Bellman's Fundamental Inequality {{< eqref "eq:exist-fund" >}}: $\lvert \max(a_1, a_2) - \max(b_1, b_2)\rvert \le \max(\lvert a_1 - b_1\rvert, \lvert a_2 - b_2\rvert)$ holds identically over all real numbers.{{< /marginnote >}}

```js
await show`Resolve[ForAll[{a1, a2, b1, b2}, Element[{a1, a2, b1, b2}, Reals], Abs[Max[a1, a2] - Max[b1, b2]] <= Max[Abs[a1 - b1], Abs[a2 - b2]]]]`
```

$$
\text{True}
$$

{{< marginnote >}}Exact symbolic solution of the two-state Type-Three belief equation $f(p) = \min(1 + p f(1),\, 1 + f(c p))$ with $0 < c < 1$: acting $m$ times from $p = 1$ before looking satisfies $f_m(1) = m + 1 + c^m f_m(1)$, giving $f_m(1) = (m + 1)/(1 - c^m)$.{{< /marginnote >}}

```js
const type3F1 = await show`Function[{c, m}, Evaluate[Simplify[v /. First[Solve[v == m + 1 + c^m v, v]]]]]`
```

$$
f_m(1) = \{c,m\}\mapsto \frac{1+m}{1-c^m}
$$

{{< marginnote >}}Evaluating $f_m(1) = (m + 1)/(1 - c^m)$ at $c = 1/2$ for $m = 1, \dots, 5$: the exact minimum $f(1) = 4$ is attained at both $m = 1$ ($A$ once then $L$) and $m = 2$ ($A$ twice then $L$), and increases for $m \ge 3$.{{< /marginnote >}}

```js
await show`Table[{m, ${type3F1}[1/2, m]}, {m, 1, 5}]`
```

$$
\left(
\begin{array}{cc}
 1 & 4 \\
 2 & 4 \\
 3 & \frac{32}{7} \\
 4 & \frac{16}{3} \\
 5 & \frac{192}{31} \\
\end{array}
\right)
$$

{{< marginnote >}}Direct verification of the full piecewise-linear solution $f(p) = \min_{m \ge 0}[m + 1 + 2^{-m}\cdot 4p] = \min(1 + 4p,\, 2 + 2p)$ at $c = 1/2$: the exact threshold separating *Look* ($m = 0$) from *Act* ($m \ge 1$) is $p^* = 1/2$, and $f$ satisfies the Type-Three Bellman equation identically on all of $(0, 1]$.{{< /marginnote >}}

```js
await show`With[{f = Function[p, Min[Table[m + 1 + 2^(-m) p 4, {m, 0, 6}]]]}, FullSimplify[f[p] == Min[1 + p f[1], 1 + f[p/2]], 0 < p <= 1]]`
```

$$
\text{True}
$$

{{< marginnote >}}For general $c \in (0, 1)$, the threshold belief $p^*$ where *Look* ($1 + p f(1)$) equals *Act-then-Look* ($2 + c p f(1)$) is $p^* = \frac{1}{(1 - c)f(1)}$; solving $f_1(1) = f_2(1)$ gives the exact critical contraction rate $c = 1/2$, below which one act suffices ($m^* = 1$) and above which two or more acts beat one.{{< /marginnote >}}

```js
await show`Solve[${type3F1}[c, 1] == ${type3F1}[c, 2] && 0 < c < 1, c]`
```

$$
\left\{\left\{c\to \frac{1}{2}\right\}\right\}
$$

## Beyond the Book {#sec:exist-beyond}

**Blackwell and Denardo's contraction framework.** Eight years after Bellman's Chapter IV, David Blackwell{{< cite "blackwell1965" >}} distilled Type-Two existence and uniqueness into two celebrated sufficient conditions for a sup-norm contraction of modulus $\beta$: *monotonicity* ($f \le g \implies Tf \le Tg$) and *discounting* ($T(f + c) \le Tf + \beta c$). Eric Denardo{{< cite "denardo1967" >}} unified Blackwell's axioms with policy iteration and fixed-point theorems into the modern contraction-mapping theory of dynamic programming.

**Stochastic shortest paths.** Bellman's Type-Three belief equation {{< eqref "eq:exist-type3" >}} is an undiscounted positive-cost **stochastic shortest path (SSP)** problem. Bertsekas and Tsitsiklis{{< cite "bertsekas1991" >}} established the definitive general theorem for undiscounted SSPs: if at least one *proper* policy reaches the zero-cost terminal state with probability $1$ from every state, and every *improper* policy incurs infinite cost from at least one state, then the undiscounted Bellman equation has a unique fixed point and both value iteration and policy iteration converge to it — generalizing Bellman's Theorem 5 from the simplex to arbitrary finite-state SSPs.

## Exercises {#sec:exist-exercises}

{{< thm kind="exercise" label="ex:exist-type3-c" >}}
For the two-state Type-Three belief equation $f(p) = \min(1 + p f(1),\; 1 + f(c p))$ with $c = 1/3$, find the exact value $f(1)$, the optimal number of actions $m^*$ from $p = 1$, and the threshold belief $p^*$ separating the Look and Act regions. Verify the Bellman equation on $(0, 1]$ in Wolfram Language.
{{< /thm >}}

{{< details summary="Solution" >}}
Since $c = 1/3 < 1/2$, $m^* = 1$ minimizes $f_m(1) = (m + 1)/(1 - c^m)$, giving $f(1) = \frac{2}{1 - 1/3} = 3$ (while $m = 2$ gives $3/(8/9) = 27/8 = 3.375$). Thus $1 + p f(1) = 1 + 3p$ equals $2 + c p f(1) = 2 + p$ at $p^* = 1/2$: *Look* is optimal on $(0, 1/2]$ and *Act* on $[1/2, 1]$, with $f(p) = \min(1 + 3p, 2 + p)$.

{{< marginnote >}}Exact verification of the $c = 1/3$ Type-Three belief-space solution $f(p) = \min(1 + 3p, 2 + p)$ on $(0, 1]$.{{< /marginnote >}}

```js
await show`With[{f = Function[p, Min[1 + 3 p, 2 + p]]}, FullSimplify[f[p] == Min[1 + p f[1], 1 + f[p/3]], 0 < p <= 1]]`
```

$$
\text{True}
$$

{{< /details >}}
