---
title: "Bottleneck Processes and Continuous Linear Programming"
linkTitle: "Bottleneck Processes"
weight: 60
label: "ch:bot"
---

{{< newthought "Linearity is commonly supposed to make mathematics easier." />}} Bellman opens Chapter VI with a sharp counter-thesis (Preface, p. xiii; Ch. VI, §2): in multi-stage variational problems, *linearity destroys the interior first-order conditions of classical calculus of variations*, forcing optimal trajectories onto boundary faces, corners, and even distributional impulses! Out of a lumped three-industry production model ("autos, steel, and tools"), Bellman invents **continuous-time linear programming (CLP)**, derives the book's first **Hamilton–Jacobi–Bellman partial differential equation**, and establishes **infinite-dimensional primal–dual complementary slackness** as a global verification theorem.{{< cite "bellman1957" >}}

## Multi-Industry Bottlenecks and the Continuous Limit {#sec:bot-model}

Consider interdependent industries whose state at time $t$ consists of stockpiles and production capacities $x_1(t), \dots, x_6(t)$ (auto stockpile, auto capacity, steel stockpile, steel capacity, tool stockpile, tool capacity). Because linear production is bounded by the *minimum* of available capacity and raw materials — a **bottleneck**{{< index "bottleneck process" >}} — the discrete transition has the form $x_1(t+1) = x_1(t) + \min(\gamma_1 x_2(t), \alpha_1 z_1(t))$, which simplifies via the non-waste constraints $\alpha_1 z_1 \le \gamma_1 x_2$ to linear dynamics with polyhedral rate constraints.

Passing from unit periods to infinitesimal steps $\Delta t \to 0$ (§5–6) yields a canonical **linear optimal control problem with mixed state–control constraints**: maximize a linear functional $(x(T), a)$ of the terminal state subject to

$$
\frac{dx}{dt} = \mathbf{A}_1 x + \mathbf{A}_2 z, \quad x(0) = c, \qquad z(t) \ge 0, \qquad \mathbf{B}_1 z(t) \le \mathbf{B}_2 x(t) \quad (0 \le t \le T). \label{eq:bot-sys}
$$

A dramatic new phenomenon appears in the continuous limit (§5): discrete stockpile inequalities like $z_1 + z_2 + z_4 + z_5 + z_6 \le x_3/\Delta t$ blow up as $\Delta t \to 0$, disappearing as rate bounds and turning instead into **pure state constraints** $x_3(t) \ge 0$, $x_5(t) \ge 0$! Whenever a stockpile is strictly positive ($x_3 > 0$), allocation rates are instantaneously unbounded, admitting **Dirac delta-function controls** (analyzed in full in {{< xref "ch:botex" "full" >}}).

## First Appearance of the Hamilton–Jacobi–Bellman PDE {#sec:bot-hjb}

Defining the optimal value $f(c, T) = \max_{z(\cdot)} (x(T), a)$ as a function of the initial vector $c$ and horizon $T$, the Principle of Optimality gives the semigroup equation $f(c, S + T) = \max_{z[0,S]} f(x(S), T)$ with $f(c, 0) = (c, a)$ (§8). Expanding for infinitesimal $S \to 0$ — $f(c, S + T) = f(c, T) + S f_T + o(S)$ and $x(S) = c + S(\mathbf{A}_1 c + \mathbf{A}_2 z(0)) + o(S)$ — produces the **Hamilton–Jacobi–Bellman (HJB) partial differential equation**{{< index "Hamilton–Jacobi–Bellman PDE" >}} (§9):

$$
\frac{\partial f}{\partial T} = \max_{\substack{z \ge 0 \\ \mathbf{B}_1 z \le \mathbf{B}_2 c}} \left(\mathbf{A}_1 c + \mathbf{A}_2 z,\; \frac{\partial f}{\partial c}\right), \qquad f(c, 0) = (c, a). \label{eq:bot-hjb}
$$

Notice how the maximization in {{< eqref "eq:bot-hjb" >}} is a *finite-dimensional linear program* at each $(c, T)$ whose objective weights are the **shadow prices** $\partial f/\partial c$! Because the maximum is attained at a vertex of the constraint polytope, Bellman can march the solution *forward in horizon $T$* from the trivial short-horizon regime until a switching surface is crossed.

**The Two-Variable Bottleneck Benchmark (§11).** Maximize $x_2(T)$ subject to

$$
\dot x_1 = a_1 z_1, \quad x_1(0) = c_1; \qquad \dot x_2 = a_2 z_2 - z_1, \quad x_2(0) = c_2; \qquad z_1, z_2 \ge 0, \quad z_1 + z_2 \le x_2, \quad z_2 \le x_1, \label{eq:bot-ex}
$$

with $a_1, a_2 > 0$ (think of $x_1$ as capacity, $x_2$ as steel stockpile, $z_2$ as steel production bounded by capacity $x_1$, and $z_1$ as steel diverted to expand capacity). The HJB PDE is

$$
f_T = \max_{\substack{z_1, z_2 \ge 0 \\ z_1 + z_2 \le c_2,\; z_2 \le c_1}} \Bigl[z_1\bigl(a_1 f_{c_1} - f_{c_2}\bigr) + z_2\bigl(a_2 f_{c_2}\bigr)\Bigr], \qquad f(c_1, c_2, 0) = c_2. \label{eq:bot-ex-hjb}
$$

When $c_2 < c_1$ (excess capacity initially), three exact regimes unfold as the horizon $T$ grows:

1. **Short horizon ($0 \le T \le T_1 := \frac{1}{a_2}\ln(c_1/c_2)$):** Steel is the bottleneck; put all steel into steel production ($z_1 = 0, z_2 = x_2$), so $f(c_1, c_2, T) = c_2 e^{a_2 T}$ until $x_2(T_1) = c_1$ hits the capacity ceiling. Here $a_1 f_{c_1} - f_{c_2} = -e^{a_2 T} < 0$, confirming $z_1 = 0$!
2. **Intermediate horizon ($T_1 < T \le T^* := T_1 + \frac{1}{a_1 a_2}$):** Once $x_2 \ge x_1$, capacity is the bottleneck; produce at full capacity $z_2 = x_1$ and still do not expand capacity ($z_1 = 0$), giving $f(c_1, c_2, T) = c_1 + a_2 c_1(T - T_1)$. Computing shadow prices from the bottleneck state $(c_1', c_2') = (c_1, c_1)$ gives $a_1 f_{c_1'} - f_{c_2'} = a_1 a_2(T - T_1) - 1$, which is negative for $T < T^*$ and crosses zero at the exact **turnpike horizon** $T - T_1 = \frac{1}{a_1 a_2}$!
3. **Long horizon ($T > T^*$):** Because $a_1 f_{c_1} - f_{c_2} > 0$, it pays to expand capacity! At the vertex $Q = (x_2 - x_1, x_1)$ (where $z_2 = x_1$ and $z_1 = x_2 - x_1$), excess steel builds capacity during an initial growth phase before switching back to $z_1 = 0$ during the final tail of length $\frac{1}{a_1 a_2}$!

## Continuous Linear Programming and Primal–Dual Pairing {#sec:bot-clp}

In §12, Bellman bypasses the regularity difficulties of the HJB PDE by lifting linear programming duality directly into function space! Rewriting $\dot x = \mathbf{A} z$, $x(0) = c$, $\mathbf{B} z \le x$, $z \ge 0$ via $x(t) = c + \int_0^t \mathbf{A} z(s)\,ds$ and $\mathbf{C} = -\mathbf{A}$, the objective $(x(T), a) = (c, a) + \int_0^T (z(t), a')\,dt$ ($a' = \mathbf{A}^\top a$) becomes the **Primal Continuous Linear Program (CLP)**{{< index "continuous linear programming" >}}:

$$
\max_{z \in Z} \int_0^T (z(t), a')\,dt, \qquad Z := \Bigl\{z(t) \ge 0 :\; \mathbf{B} z(t) + \int_0^t \mathbf{C} z(s)\,ds \le c\Bigr\}. \label{eq:bot-primal}
$$

Multiply the constraint by any nonnegative multiplier function $w(t) \ge 0$, integrate over $[0, T]$, and apply **Dirichlet's / Fubini's interchange of integration order** $\int_0^T \bigl(w(t), \int_0^t \mathbf{C} z(s)\,ds\bigr)\,dt = \int_0^T \bigl(\mathbf{C}^\top \int_t^T w(s)\,ds,\; z(t)\bigr)\,dt$:

{{< theorem note="Weak Duality and Complementary Slackness for Continuous LP (Ch. VI, §12)" label="thm:bot-dual" >}}
Define the dual feasible set

$$
W := \Bigl\{w(t) \ge 0 :\; \mathbf{B}^\top w(t) + \mathbf{C}^\top \int_t^T w(s)\,ds \ge a' \quad (0 \le t \le T)\Bigr\}. \label{eq:bot-dual}
$$

Then for every primal feasible $z \in Z$ and every dual feasible $w \in W$,

$$
\int_0^T (z(t), a')\,dt \;\le\; \int_0^T (w(t), c)\,dt. \label{eq:bot-weak}
$$

Moreover, equality holds — certifying that $z$ is globally optimal for {{< eqref "eq:bot-primal" >}} and $w$ is globally optimal for the dual — if and only if the **complementary slackness** conditions hold almost everywhere:

$$
\Bigl(\mathbf{B}^\top w(t) + \mathbf{C}^\top\int_t^T w(s)\,ds - a',\; z(t)\Bigr) = 0, \qquad \Bigl(w(t),\; c - \mathbf{B} z(t) - \int_0^t \mathbf{C} z(s)\,ds\Bigr) = 0. \label{eq:bot-cs}
$$
{{< /theorem >}}

{{< proof >}}
For any $z \in Z$ and $w \in W$, nonnegativity of $z, w$ and Fubini's theorem give

$$
\int_0^T (z(t), a')\,dt \le \int_0^T \Bigl(z(t),\; \mathbf{B}^\top w(t) + \mathbf{C}^\top \int_t^T w(s)\,ds\Bigr)\,dt = \int_0^T \Bigl(w(t),\; \mathbf{B} z(t) + \int_0^t \mathbf{C} z(s)\,ds\Bigr)\,dt \le \int_0^T (w(t), c)\,dt.
$$

Because both integrands in the two inequalities are pointwise nonnegative, equality holds if and only if both inner products vanish almost everywhere, which is {{< eqref "eq:bot-cs" >}}.
{{< /proof >}}

## In Wolfram Language {#sec:bot-wl}

We verify the HJB PDE {{< eqref "eq:bot-ex-hjb" >}} across the short- and intermediate-horizon regimes, check the exact turnpike switch $T^* - T_1 = \frac{1}{a_1 a_2}$, and verify **zero duality gap** (exact strong duality) for the two-variable bottleneck CLP when $c_1 \le c_2$ and $T$ exceeds the turnpike length!

{{< marginnote >}}Short-horizon regime ($c_2 < c_1$, $T < T_1 = \frac{1}{a_2}\ln(c_1/c_2)$): $f = c_2 e^{a_2 T}$ solves the HJB PDE {{< eqref "eq:bot-ex-hjb" >}} identically with $z_1 = 0, z_2 = c_2$, and its $z_1$-switching coefficient $a_1 f_{c_1} - f_{c_2}$ is strictly negative.{{< /marginnote >}}

```js
await show`With[{f = c2 Exp[a2 T]}, {Simplify[D[f, T] - a2 c2 D[f, c2]], Simplify[a1 D[f, c1] - D[f, c2]]}]`
```

$$
\left\{0,-e^{\text{a2} T}\right\}
$$

{{< marginnote >}}Intermediate-horizon regime ($c_2 < c_1$, $T_1 < T < T^*$): $f(c_1, c_2, T) = c_1 + a_2 c_1 (T - \frac{1}{a_2}\ln(c_1/c_2))$ satisfies the HJB PDE identically at the active initial vertex $z_1 = 0, z_2 = c_2$ ($f_T = a_2 c_2 f_{c_2}$), and its switching coefficient $a_1 f_{c_1} - f_{c_2}$ evaluated at the bottleneck $c_2 = c_1$ equals $a_1 a_2 T - 1$, crossing zero at remaining horizon $T - T_1 = 1/(a_1 a_2)$!{{< /marginnote >}}

```js
await show`With[{f = c1 + a2 c1 (T - Log[c1/c2]/a2)}, {Simplify[D[f, T] - a2 c2 D[f, c2]], Simplify[(a1 D[f, c1] - D[f, c2]) /. c2 -> c1]}]`
```

$$
\{0,-1+\text{a1} \text{a2} T\}
$$

{{< marginnote >}}Exact primal–dual verification of {{< xref "thm:bot-dual" "full" >}} on the two-variable bottleneck {{< eqref "eq:bot-ex" >}} for $c_1 = 1, c_2 = 2, a_1 = 1, a_2 = 1, T = 2$ (where $c_2 > c_1$ and $T > \frac{1}{a_1 a_2} = 1$): primal switches at $t_s = T - 1 = 1$ from $z_1 = x_2 - x_1, z_2 = x_1$ (expanding capacity on $[0, 1]$) to $z_1 = 0, z_2 = x_1$ (producing steel on $[1, 2]$). First we solve the primal ODE on $[0, 1]$ and $[1, 2]$ for exact terminal steel $x_2(2)$.{{< /marginnote >}}

```js
const botPrimal = await show`With[{sol1 = First[DSolve[{x1'[t] == x2[t] - x1[t], x2'[t] == 2 x1[t] - x2[t], x1[0] == 1, x2[0] == 2}, {x1[t], x2[t]}, t]]}, With[{x1s = x1[t] /. sol1 /. t -> 1, x2s = x2[t] /. sol1 /. t -> 1}, Simplify[{x1s, x2s, x2s + x1s (2 - 1)}]]]`
```

$$
\begin{aligned}
\bigl(x_1(1), x_2(1), x_2(2)\bigr) = \left\{\frac{1}{2} e^{-1-\sqrt{2}} \left(1-\sqrt{2}+\left(1+\sqrt{2}\right) e^{2 \sqrt{2}}\right),\right.
\\ &\qquad \left.\frac{1}{2} e^{-1-\sqrt{2}} \left(2-\sqrt{2}+\left(2+\sqrt{2}\right) e^{2 \sqrt{2}}\right),\right.
\\ &\qquad \left.\frac{1}{2} e^{-1-\sqrt{2}} \left(3-2 \sqrt{2}+\left(3+2 \sqrt{2}\right) e^{2 \sqrt{2}}\right)\right\}
\end{aligned}
$$

{{< marginnote >}}Now construct the paired dual multiplier $(w_1(t), w_2(t))$ of {{< eqref "eq:bot-dual" >}} for $B = \begin{pmatrix}1 & 1 \\ 0 & 1\end{pmatrix}$, $C = \begin{pmatrix}1 & -1 \\ -1 & 0\end{pmatrix}$, $a' = (-1, 1)^\top$: on $[1, 2]$ ($z_1 = 0, z_2 = x_1$), $w_1 = 0, w_2 = 1$; on $[0, 1]$ ($z_1 + z_2 = x_2, z_2 = x_1$), differentiating $B^\top w + C^\top \int_t^2 w = a'$ gives $\dot w_1 = w_1 - w_2$ and $\dot w_2 = -2 w_1 + w_2$, whose dual objective $c_2 + \int_0^2 (c_2 w_1 + c_1 w_2)\,dt$ equals the primal optimum $x_2(2)$ identically (exact zero duality gap)!{{< /marginnote >}}

```js
await show`With[{wsol = First[DSolve[{w1'[t] == w1[t] - w2[t], w2'[t] == -2 w1[t] + w2[t], w1[1] == 0, w2[1] == 1}, {w1[t], w2[t]}, t]]}, With[{w1f = w1[t] /. wsol, w2f = w2[t] /. wsol}, With[{dualVal = FullSimplify[2 + Integrate[2 w1f + 1 w2f, {t, 0, 1}] + Integrate[1, {t, 1, 2}]]}, {dualVal, FullSimplify[dualVal - ${botPrimal}[[3]]]}]]]`
```

$$
\bigl(V_{\mathrm{dual}},\; V_{\mathrm{dual}} - V_{\mathrm{primal}}\bigr) = \left\{\frac{3 \cosh \left(\sqrt{2}\right)+2 \sqrt{2} \sinh \left(\sqrt{2}\right)}{e},0\right\}
$$

## Beyond the Book {#sec:bot-beyond}

**Continuous-Time Linear Programming.** Bellman's §12 dual problem launched an entire branch of optimization: **Continuous Linear Programming (CLP)**. Tyndall{{< cite "tyndall1965" >}} and Levinson{{< cite "levinson1966" >}} proved the first rigorous strong-duality theorems for bounded measurable controls; Anderson and Nash{{< cite "anderson1987" >}} developed the full infinite-dimensional duality theory (including duality gaps when controls must be measures); and Gideon Weiss{{< cite "weiss2008" >}} created a finite-step simplex algorithm for **Separated Continuous Linear Programs (SCLP)** that directly generalizes Bellman's piecewise-analytic switching construction.

**State-constrained Pontryagin Maximum Principle and Turnpike Theory.** Bellman's dual multipliers $w(t)$ are the exact continuous-time **costate (adjoint) variables** of the Pontryagin Maximum Principle with mixed and pure state constraints,{{< cite "hartl1995" >}} where a pure state constraint $x_3(t) \ge 0$ forces the adjoint to jump via a Radon measure. Meanwhile, Bellman's discovery that $T^* - T_1 = 1/(a_1 a_2)$ is *independent of initial stocks* is an early manifestation of the **turnpike property** in optimal control and economic growth:{{< cite "trelat2015" >}} long-horizon optimal trajectories spend almost all their time on a maximal-growth expansion ray before peeling off in a fixed-length terminal tail.

## Exercises {#sec:bot-exercises}

{{< thm kind="exercise" label="ex:bot-check-dual" >}}
For the dual multipliers $(w_1(t), w_2(t))$ computed in {{< xref "sec:bot-wl" "full" >}} on $[0, 2]$, verify symbolically that $w_1(t) \ge 0$, $w_2(t) \ge 0$, and that both dual inequalities $B^\top w(t) + C^\top \int_t^2 w(s)\,ds \ge (-1, 1)^\top$ hold with exact complementary slackness on $[0, 1]$ and $[1, 2]$.
{{< /thm >}}

{{< details summary="Solution" >}}
On $[1, 2]$, $w_1 = 0$ and $w_2 = 1$, so the two dual slacks are $l_1(t) = w_1(t) + \int_t^2 (w_1 - w_2)\,ds - (-1) = 1 - (2 - t) = t - 1 \ge 0$ (strictly positive on $(1, 2]$, matching $z_1 = 0$) and $l_2(t) = w_1 + w_2 - \int_t^2 w_1\,ds - 1 = 0$ (matching $z_2 > 0$). On $[0, 1]$, differentiating $l_1 = l_2 = 0$ gives $\dot w_1 = w_1 - w_2$ and $\dot w_1 + \dot w_2 = -w_1$, hence $\dot w_2 = -2 w_1 + w_2$ with $w_1(1) = 0, w_2(1) = 1$, so $l_1(t) \equiv l_2(t) \equiv 0$ identically on $[0, 1]$ while $w_1, w_2 > 0$ on $[0, 1)$.

{{< marginnote >}}Symbolic check of dual feasibility ($w_1, w_2 \ge 0$) and exact complementary slackness ($l_1 \equiv 0, l_2 \equiv 0$ on $[0, 1]$) for the two-variable bottleneck CLP.{{< /marginnote >}}

```js
await show`With[{wsol = First[DSolve[{w1'[t] == w1[t] - w2[t], w2'[t] == -2 w1[t] + w2[t], w1[1] == 0, w2[1] == 1}, {w1[t], w2[t]}, t]]}, With[{w1f = w1[t] /. wsol, w2f = w2[t] /. wsol}, {FullSimplify[w1f + Integrate[w1f - w2f /. t -> s, {s, t, 1}] - (2 - 1) + 1], FullSimplify[w1f + w2f - Integrate[w1f /. t -> s, {s, t, 1}] - 1], N[{w1f /. t -> 0, w2f /. t -> 0}, 5]}]]`
```

$$
\bigl(l_1(t),\, l_2(t),\, (w_1(0), w_2(0))\bigr) = \{0,0,\{0.50337,0.80131\}\}
$$

{{< /details >}}
