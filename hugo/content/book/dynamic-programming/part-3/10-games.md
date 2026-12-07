---
title: "Multi-Stage Games and Games of Survival"
linkTitle: "Multi-Stage Games"
weight: 100
label: "ch:games"
---

{{< newthought "When two adversaries act at cross-purposes" />}} across multiple stages, unanimity of objective vanishes: every Bellman $\max$ turns into a **minimax saddle point** $\max_p \min_q = \min_q \max_p$. Chapter X lifts dynamic programming into two-person game theory, proving that the Principle of Optimality remains valid for zero-sum multi-stage games, extending Chapter 4's contraction inequality to minimax operators, establishing existence and uniqueness for **games of survival** (generalized gambler's ruin), and — in one of the book's most original strokes — turning **non-zero-sum games** into zero-sum survival games to obtain a dynamic-programming proof of the **fractional minimax theorem**.{{< cite "bellman1957" >}}

## Extensive-Form Minimax and the Saddle Contraction Lemma {#sec:games-minimax}

In a single-stage zero-sum matrix game $\mathbf{M}_A = (a_{ij}) = -\mathbf{M}_B$, simultaneous play forces mixed strategies $p \in \Delta_M$, $q \in \Delta_N$, and von Neumann's minimax theorem{{< cite "vonneumann1944" >}} guarantees $\max_p \min_q p^\top \mathbf{M}_A q = \min_q \max_p p^\top \mathbf{M}_A q =: \operatorname{val}(\mathbf{M}_A)$ (and similarly for continuous kernels $K(u, v)$ integrated against distributions $dG(u)\,dG'(v)$, §4).

In an $N$-stage zero-sum resource game (§8–9), players in states $(P, P')$ choose simultaneous actions $(u, v)$, earning immediate payoff $R(u, v; P, P')$ and transitioning to $(T, T')$. Writing $f_N(P, P')$ for the value of the $N$-stage game, Bellman proves (§9) that the Principle of Optimality holds by verifying security levels: if player $A$ plays the stage-$N$ minimax distribution $G_N$ from

$$
f_{N+1}(P, P') = \max_G \min_{G'} \iint \bigl[R(u, v) + f_N(T, T')\bigr]\,dG(u)\,dG'(v) = \min_{G'} \max_G [\cdots], \label{eq:games-rec}
$$

then against the worst-case one-player response of $B$, player $A$'s return satisfies $w_1 = f_1$ and inductively $w_{N+1} = f_{N+1}$; symmetrically $B$ holds $A$ to at most $f_N$, proving that $f_N(P, P')$ is the exact game value!

For the infinite-horizon equation $f(P, P') = L(f) := \max_G \min_{G'} \iint [R(u, v) + h(P, P'; u, v) f(T, T')]\,dG\,dG'$, Bellman lifts Lemma 1 of Chapter 4 directly to minimax operators:

{{< lemma note="Minimax Contraction Lemma (Ch. X, Lemma 1)" label="lem:games-lemma" >}}
For any two minimax operators $L(f)$ and $L_1(F)$ with immediate payoffs $R, R_1$ and common transition factor $h$ (assuming $\max\min = \min\max$ for each),

$$
\bigl\lvert L(f) - L_1(F) \bigr\rvert \le \max_{u \in S,\, v \in S'} \Bigl[\bigl\lvert R(u, v) - R_1(u, v)\bigr\rvert + \lvert h(P, P'; u, v)\rvert\,\bigl\lvert f(T, T') - F(T, T')\bigr\rvert\Bigr]. \label{eq:games-lemma}
$$
{{< /lemma >}}

{{< proof >}}
Let $(G_1, G_1')$ be a saddle point of $T(f)$ and $(G_2, G_2')$ a saddle point of $T_1(F)$. The saddle inequalities give $L(f) = T(f; G_1, G_1') \ge T(f; G_2, G_1')$ and $L_1(F) = T_1(F; G_2, G_2') \le T_1(F; G_2, G_1')$, hence $L(f) - L_1(F) \ge T(f; G_2, G_1') - T_1(F; G_2, G_1')$. Symmetrically, $L(f) - L_1(F) \le T(f; G_1, G_2') - T_1(F; G_1, G_2')$. Bounding both sides by the worst-case integrand over $(u, v)$ yields {{< eqref "eq:games-lemma" >}}.
{{< /proof >}}

Exactly as in Chapter 4, {{< eqref "eq:games-lemma" >}} immediately yields existence, uniqueness, convergence of successive approximations, **effectiveness** (the stationary minimax strategy achieves the infinite-horizon value against any adversary, §16), and perturbation stability (Theorems 1–4) under either Type-One state shrinking ($\lVert T\rVert + \lVert T'\rVert \le k(\lVert P\rVert + \lVert P'\rVert)$) or Type-Two discounting ($\lvert h\rvert \le k < 1$, §17).

## Games of Survival: Strict Monotonicity and Uniqueness {#sec:games-survival}

When the payoffs $a_{ij}$ are in the *same currency* as the players' fortunes $x, y$ ($x + y = d$ constant in a zero-sum game) and play continues without discounting until one player is ruined ($x \le 0$ or $x \ge d$), we obtain a **game of survival**{{< index "game of survival" >}} (generalized gambler's ruin, §§6, 19) — a Type-Three minimax equation! Letting $f(x)$ be the probability that $A$ ruins $B$ from wealth $x \in \{1, \dots, d - 1\}$,

$$
f(x) = \operatorname{val}\bigl(f(x + a_{ij})\bigr) \quad (1 \le x \le d - 1), \qquad f(x) = 0 \ (x \le 0), \qquad f(x) = 1 \ (x \ge d). \label{eq:games-surv}
$$

{{< theorem note="Existence and Uniqueness for 2×2 Games of Survival (Ch. X, Theorem 5)" label="thm:games-surv" >}}
For the $2 \times 2$ integer payoff matrix $\begin{pmatrix}-1 & a \\ c & -b\end{pmatrix}$ with positive integers $a, b, c$ ($a > 1$), {{< eqref "eq:games-surv" >}} has a **unique** solution $f$ with $0 \le f(x) \le 1$, and it is strictly increasing: $0 = f(0) < f(1) < f(2) < \cdots < f(d) = 1$.
{{< /theorem >}}

{{< proof >}}
**Existence:** Start from $f_0(x) = \mathbb{1}[x \ge d]$ and iterate $f_{n+1}(x) = \operatorname{val}(f_n(x + a_{ij}))$. Because $\operatorname{val}$ is monotone, $0 \le f_0 \le f_1 \le \cdots \le 1$ converges monotonically to a nondecreasing solution $f$.

**Strict monotonicity:** By induction from $x = 1$ upward, $f(1) = \operatorname{val}\begin{pmatrix}0 & f(1+a) \\ f(1+c) & 0\end{pmatrix} > 0$ (since both off-diagonal entries are positive; otherwise $f \equiv 0$ on $\{0,\dots,k\}$ with $f(k+1) > 0$ makes the $(1,2)$ and $(2,1)$ entries at $x = k$ strictly positive, contradicting $f(k) = 0$), and $f(2) > f(1), \dots, f(d-1) > f(d-2)$ follow because neither player can afford a pure-zero column or row.

**Uniqueness:** Suppose $f, g$ are two solutions with $f$ strictly increasing and $\Delta := \max_{1 \le x \le d-1}\lvert f(x) - g(x)\rvert > 0$. Let $y$ be the **largest** wealth attaining $\Delta$. By {{< eqref "eq:games-lemma" >}}, $\Delta = \lvert \sum p_i q_j [f(y + a_{ij}) - g(y + a_{ij})]\rvert$, where $(p, q)$ is a saddle pair (one from $f$, one from $g$). Because $y$ is the *largest* maximizer, $\lvert f(y + a) - g(y + a)\rvert < \Delta$ and $\lvert f(y + c) - g(y + c)\rvert < \Delta$, forcing their weights $p_1 q_2 = 0$ and $p_2 q_1 = 0$! Since $p_1 + p_2 = 1$, this forces either $q_1 = 0$ or $q_2 = 0$ — a pure strategy for $B$ — which is impossible because the matrix $\begin{pmatrix}f(y-1) & f(y+a) \\ f(y+c) & f(y-b)\end{pmatrix}$ has strict saddle-free ordering $f(y-1), f(y-b) < f(y) < f(y+a), f(y+c)$! Thus $\Delta = 0$.
{{< /proof >}}

## Non-Zero-Sum Survival and the Fractional Min-Max Theorem {#sec:games-ratio}

When both players have huge fortunes ($x \gg \lvert a_{ij}\rvert$, §20), Taylor expansion $f(x + a_{ij}) \approx f(x) + a_{ij} f'(x)$ cancels $f(x)$ and divides out $f'(x) > 0$: long-horizon survival play converges to the single-stage expected-payoff game $\operatorname{val}(a_{ij}) = 0$!

Bellman then performs a remarkable conceptual pivot (§21–24) for **non-zero-sum games** $(a_{ij}, b_{ij})$ ($b_{ij} \ne -a_{ij}$). A single-stage non-zero-sum game has no minimax value — *yet a multi-stage game of survival between the same two players IS zero-sum*, because each player wants to ruin the other! Letting $f(x, y)$ be the probability that $A$ ruins $B$, $f(x, y) = \operatorname{val}(f(x + a_{ij}, y + b_{ij}))$ has a unique bounded solution whenever $a_{ij} + b_{ij} < 0$ (Theorem 6). Expanding for large fortunes $(x, y)$ with $a_{ij}, b_{ij} < 0$ yields $0 \approx \max_p \min_q [f_x (Ap, q) + f_y (Bp, q)]$, which — just as in Chapter 9, §4 — isolates the ratio of marginal survival values:

$$
-\frac{f_x}{f_y} = \max_p \min_q \frac{\sum_{i,j} b_{ij} p_i q_j}{\sum_{i,j} a_{ij} p_i q_j} = \min_q \max_p \frac{\sum_{i,j} b_{ij} p_i q_j}{\sum_{i,j} a_{ij} p_i q_j}.
$$

Bellman proves this **Extended (Fractional) Min-Max Theorem**{{< index "fractional minimax theorem" >}} directly by dynamic programming (§23):

{{< theorem note="Bellman's Ratio Min-Max Theorem (Ch. X, Theorem 7)" label="thm:games-ratio" >}}
If $\mathbf{A}, \mathbf{B}$ are $M \times N$ matrices with $(Bp, q) \ge d > 0$ for all probability vectors $p \in \Delta_M$, $q \in \Delta_N$, then

$$
\max_p \min_q \frac{(Ap, q)}{(Bp, q)} = \min_q \max_p \frac{(Ap, q)}{(Bp, q)}, \label{eq:games-ratio}
$$

and the common value $u^*$ is the unique fixed point of the contracting minimax iteration $u_{n+1} = \operatorname{val}\bigl(\mathbf{A} + (1 - \mathbf{B}) u_n\bigr)$ (after rescaling $\mathbf{B}$ so $0 < d \le b_{ij} \le m < 1$).
{{< /theorem >}}

{{< proof >}}
Rescaling $\mathbf{A}, \mathbf{B}$ by a positive constant preserves the ratio and ensures $0 < 1 - m \le 1 - (Bp, q) \le 1 - d < 1$. By {{< xref "lem:games-lemma" "full" >}}, $\lvert u_{n+1} - u_n\rvert \le (1 - d)\lvert u_n - u_{n-1}\rvert$, so $u_n \to u^*$ geometrically, satisfying

$$
u^* = \max_p \min_q \bigl[(Ap, q) + (1 - (Bp, q)) u^*\bigr] = \min_q \max_p \bigl[(Ap, q) + (1 - (Bp, q)) u^*\bigr].
$$

Subtracting $u^*$ gives $0 = \max_p \min_q [(Ap, q) - u^*(Bp, q)] = \min_q \max_p [(Ap, q) - u^*(Bp, q)]$: for an optimal $p^*$, $(Ap^*, q) \ge u^*(Bp^*, q)$ for all $q$, so $\min_q \frac{(Ap^*, q)}{(Bp^*, q)} \ge u^*$; symmetrically for an optimal $q^*$, $\max_p \frac{(Ap, q^*)}{(Bp, q^*)} \le u^*$, establishing {{< eqref "eq:games-ratio" >}}!
{{< /proof >}}

{{< fig src="images/dynamic-programming/games-survival.svg" label="fig:games-survival" alt="Two-panel plot for Chapter X games. Left: exact survival probability f(x) versus initial wealth x from 0 to 8 for the 2x2 game of survival with matrix {{-1, 2}, {1, -2}} (blue points and curve), strictly increasing from 0 to 1, compared with the classical random-walk survival curve under the static single-stage minimax strategy (dashed gray). Right: geometric convergence of Bellman's fractional minimax iteration u_n to the exact mixed ratio value u* = 5/4 on a semilogarithmic error plot." short="Game of survival probability curve and ratio-minimax convergence" >}}Left: exact solution of Bellman's game of survival {{< eqref "eq:games-surv" >}} for $\mathbf{M} = \begin{pmatrix}-1 & 2 \\ 1 & -2\end{pmatrix}$ and total wealth $d = 8$ (blue), compared with playing the single-stage minimax strategy $(p = (1/2, 1/2), q = (2/3, 1/3))$ identically at every wealth level (dashed gray); the true survival value adapts its mixing probabilities to distance from ruin. Right: geometric convergence of $\lvert u_n - u^*\rvert$ for Bellman's dynamic-programming fractional minimax iteration $u_{n+1} = \operatorname{val}(\tilde{\mathbf{A}} + (1 - \tilde{\mathbf{B}})u_n)$ of {{< xref "thm:games-ratio" "full" >}} on $\mathbf{A} = \begin{pmatrix}4 & 1 \\ 1 & 4\end{pmatrix}$, $\mathbf{B} = \begin{pmatrix}2 & 3 \\ 2 & 1\end{pmatrix}$ to the exact mixed ratio value $u^* = 5/4$. Computed and drawn by the Wolfram kernel.{{< /fig >}}

## In Wolfram Language {#sec:games-wl}

We write a pure-function exact $2 \times 2$ minimax value operator, solve Bellman's game of survival {{< eqref "eq:games-surv" >}} in **exact algebraic form** (verifying strict monotonicity!), and demonstrate Bellman's fractional minimax contraction of {{< xref "thm:games-ratio" "full" >}} symbolically!

{{< marginnote >}}Exact $2 \times 2$ matrix-game value operator $\operatorname{val}\begin{pmatrix}a & b \\ c & d\end{pmatrix}$: returns the pure saddle point if one exists, otherwise the exact mixed-strategy value $(ad - bc)/(a + d - b - c)$.{{< /marginnote >}}

```js
const val2 = await show`Function[M, With[{a = M[[1, 1]], b = M[[1, 2]], c = M[[2, 1]], d = M[[2, 2]]}, With[{mm = Max[Min[a, b], Min[c, d]], mx = Min[Max[a, c], Max[b, d]]}, If[mm == mx, mm, (a d - b c)/(a + d - b - c)]]]]`
```

$$
\begin{aligned}
\operatorname{val}_2 = M\mapsto \text{With}\left[\{a=M[[1,1]],b=M[[1,2]],c=M[[2,1]],d=M[[2,2]]\},\right.
\\ &\qquad \left.\text{With}\left[\{\text{mm}=\max (\min (a,b),\min (c,d)),\text{mx}=\min (\max (a,c),\max (b,d))\},\right.\right.
\\ &\qquad \left.\left.\text{If}\left[\text{mm}=\text{mx},\text{mm},\frac{a d-b c}{a+d-b-c}\right]\right]\right]
\end{aligned}
$$

{{< marginnote >}}Exact symbolic solution of Bellman's game of survival {{< eqref "eq:games-surv" >}} for $\mathbf{M} = \begin{pmatrix}-1 & 2 \\ 1 & -2\end{pmatrix}$ with $d = 4$: solving the coupled nonlinear minimax system for $(f(1), f(2), f(3))$ gives exact algebraic survival probabilities strictly increasing from $0$ to $1$!{{< /marginnote >}}

```js
const survSol = await show`With[{eqs = {f1 == ${val2}[{{0, f3}, {f2, 0}}], f2 == ${val2}[{{f1, 1}, {f3, 0}}], f3 == ${val2}[{{f2, 1}, {1, f1}}]}}, Select[Solve[eqs, {f1, f2, f3}, Reals], (0 < (f1 /. #) < (f2 /. #) < (f3 /. #) < 1) &]]`
```

$$
\left\{\left\{\text{f1}\to \frac{1}{2} \left(2-\sqrt{2}\right),\text{f2}\to \frac{1}{2},\text{f3}\to \frac{1}{\sqrt{2}}\right\}\right\}
$$

{{< marginnote >}}Evaluating the exact survival probabilities $(f(1), f(2), f(3))$ to 5 digits and verifying that $A$'s optimal mixed probability $p_1(x)$ actually *varies* with wealth $x$ (in contrast to the constant $p_1 = 1/2$ of the single-stage game!).{{< /marginnote >}}

```js
await show`With[{sol = First[${survSol}]}, With[{vals = {f1, f2, f3} /. sol, p1of = Function[M, (M[[2, 2]] - M[[2, 1]])/(M[[1, 1]] + M[[2, 2]] - M[[1, 2]] - M[[2, 1]])]}, {N[vals, 5], N[{p1of[{{0, vals[[3]]}, {vals[[2]], 0}}], p1of[{{vals[[1]], 1}, {vals[[3]], 0}}], p1of[{{vals[[2]], 1}, {1, vals[[1]]}}]}, 5]}]]`
```

$$
\left(
\begin{array}{ccc}
 0.29289 & 0.50000 & 0.70711 \\
 0.41421 & 0.50000 & 0.58579 \\
\end{array}
\right)
$$

{{< marginnote >}}Bellman's fractional minimax theorem ({{< xref "thm:games-ratio" "full" >}}) on $\mathbf{A} = \begin{pmatrix}4 & 1 \\ 1 & 4\end{pmatrix}$ and $\mathbf{B} = \begin{pmatrix}2 & 3 \\ 2 & 1\end{pmatrix}$: solving $\operatorname{val}(\mathbf{A} - u \mathbf{B}) = 0$ yields the exact rational mixed-strategy ratio value $u^* = 5/4$ (with optimal mixed strategies $p^* = (1/2, 1/2)$ and $q^* = (11/17, 6/17)$)!{{< /marginnote >}}

```js
const ratioStar = await show`With[{A = {{4, 1}, {1, 4}}, B = {{2, 3}, {2, 1}}}, u /. First[Select[Solve[${val2}[A - u B] == 0, u, Reals], (1/2 < (u /. #) < 3) &]]]`
```

$$
\frac{5}{4}
$$

{{< marginnote >}}Checking Bellman's contracting iteration $u_{n+1} = \operatorname{val}\bigl(\tilde{\mathbf{A}} + (1 - \tilde{\mathbf{B}}) u_n\bigr)$ (rescaled by $1/4$ so $0 < \tilde b_{ij} < 1$) from $u_0 = 0$: the iterates converge monotonically and geometrically to the exact value $u^* = 5/4 = 1.25$!{{< /marginnote >}}

```js
await show`With[{At = {{4, 1}, {1, 4}}/4, Bt = {{2, 3}, {2, 1}}/4}, With[{iter = NestList[Function[u, ${val2}[At + (1 - Bt) u]], 0, 8]}, {N[iter, 5], N[${ratioStar}, 5]}]]`
```

$$
\{\{0,0.62500,0.93750,1.0938,1.1719,1.2109,1.2305,1.2402,1.2451\},1.2500\}
$$

## Beyond the Book {#sec:games-beyond}

**Stochastic games and undiscounted uniform value.** Chapter X runs in parallel with Lloyd Shapley's landmark paper on **stochastic games**,{{< cite "shapley1953" >}} where a finite-state zero-sum game transitions stochastically with positive stopping probability (Bellman's Type-Two contraction). Everett{{< cite "everett1957" >}} and Milnor and Shapley{{< cite "milnor1957" >}} resolved Bellman's §19 open question for real-valued payoff matrices in **games of survival** (proving that the game has a value and $\varepsilon$-optimal strategies exist even when exact optimal strategies do not!). The undiscounted limiting-average theory culminated in Bewley and Kohlberg's Puiseux-series expansion{{< cite "bewley1976" >}} and Mertens and Neyman's celebrated theorem{{< cite "mertens1981" >}} proving that every finite two-person zero-sum stochastic game possesses a uniform value.

**Differential games and fractional programming.** Bellman's §7 pursuit games were cast into continuous time by Rufus Isaacs{{< cite "isaacs1965" >}} as **differential games**, governed by the **Hamilton–Jacobi–Isaacs (HJI) PDE** whose viscosity-solution theory was established by Evans and Souganidis.{{< cite "evans1984" >}} Meanwhile, Bellman's §23 contraction proof of the ratio minimax theorem ({{< xref "thm:games-ratio" "full" >}}) is a direct precursor of **Dinkelbach's algorithm**{{< cite "dinkelbach1967" >}} for nonlinear fractional programming — solving $\max f(x)/g(x)$ by iteratively finding the root of $F(u) = \max[f(x) - u g(x)] = 0$.

## Exercises {#sec:games-exercises}

{{< thm kind="exercise" label="ex:games-pursuit" >}}
In Bellman's discrete pursuit game (§7), two players at distance $d$ on a line simultaneously step $\pm 1$, paying $g(d)$ per round with continuation probability $\alpha(d) \in (0, 1)$, giving $f(d) = g(d) + \alpha(d)\operatorname{val}\begin{pmatrix}f(d) & f(d - 2) \\ f(d + 2) & f(d)\end{pmatrix}$. Show that when $f(d)$ is strictly decreasing in $d$ (closer is better for the pursuer $A$), the $2 \times 2$ stage game actually has a **pure saddle point** (rather than a mixed equilibrium), and find the resulting closed-form value $f(d)$.
{{< /thm >}}

{{< details summary="Solution" >}}
Because $f(d - 2) > f(d) > f(d + 2)$, row 1 is $(f(d), f(d - 2)) \ge f(d)$ while column 1 is $(f(d), f(d + 2))^\top \le f(d)$: moving left (toward $B$) weakly dominates moving right for the pursuer $A$, while moving left (away from $A$) weakly dominates moving right for the evader $B$. Thus $(L, L)$ is a pure saddle point of value $f(d)$, collapsing the recurrence to $f(d) = g(d)/(1 - \alpha(d))$ — a crisp illustration of why equal speeds on an unbounded line cannot change the initial separation.

{{< marginnote >}}Checking Bellman's §7 pursuit matrix $\begin{pmatrix}f_0 & f_- \\ f_+ & f_0\end{pmatrix}$ with $f_- > f_0 > f_+$: row 1 dominates row 2 and column 1 dominates column 2, giving the pure saddle value $f_0$!{{< /marginnote >}}

```js
await show`Simplify[${val2}[{{f0, fm}, {fp, f0}}], fm > f0 > fp]`
```

$$
\text{f0}
$$

{{< /details >}}
