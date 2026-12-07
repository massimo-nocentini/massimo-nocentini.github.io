---
title: "A Multi-Stage Allocation Process"
linkTitle: "Multi-Stage Allocation"
weight: 10
label: "ch:alloc"
---

{{< newthought "Dynamic programming begins" />}} with a deceptively elementary resource-splitting problem that already exposes every conceptual tension of the entire theory: the exponential blow-up of direct enumeration (which Bellman christens *the curse of dimensionality*), the salvation of *invariant imbedding*, the duality between value space and policy space, the sharp structural dichotomy between convex (bang-bang) and concave (unique interior) returns, and the sudden onset of pathological policy discontinuities the moment convexity is lost.{{< cite "bellman1957" >}}

## Invariant Imbedding and the Curse of Dimensionality {#sec:alloc-imbedding}

Suppose we hold a nonnegative resource $x \ge 0$ and split it into two parts $y$ and $x - y$ ($0 \le y \le x$), earning an immediate return $g(y) + h(x - y)$, where $g, h$ are continuous on $[0, \infty)$ with $g(0) = h(0) = 0$. The price of extracting this return is depletion: $y$ shrinks to $ay$ and $x - y$ shrinks to $b(x - y)$, with retention constants $0 < a, b < 1$. The remaining resource $x_1 = ay + b(x - y)$ is then re-allocated over $N - 1$ further stages, giving total $N$-stage return

$$
R_N(x; y, y_1, \dots, y_{N-1}) = \sum_{k=0}^{N-1} \bigl[g(y_k) + h(x_k - y_k)\bigr], \qquad x_{k+1} = a y_k + b(x_k - y_k), \quad 0 \le y_k \le x_k, \label{eq:alloc-RN}
$$

with $x_0 = x$ and $y_0 = y$.

Viewed classically as a single $N$-dimensional maximization over the simplex-like polytope {{< eqref "eq:alloc-RN" >}}, two obstacles strike at once. First, calculus requires testing not only the coupled interior first-order system $g'(y_k) - h'(x_k - y_k) + (a - b)\sum_{j > k} \dots = 0$, but also every combination of boundary faces $y_k \in \{0, x_k\}$. Second, grid search on $10$ points per coordinate requires $10^{10}$ evaluations for $N = 10$ and $10^{20}$ for $N = 20$ — *the curse of dimensionality*{{< index "curse of dimensionality" >}} (Preface, p. ix; Ch. I, §3).

Bellman's cure is **invariant imbedding**{{< index "invariant imbedding" >}}: instead of solving one isolated problem at a fixed $(x, N)$, solve the entire family simultaneously by defining the optimal return function $f_N(x) = \max_{y_0,\dots,y_{N-1}} R_N(x; y_0, \dots, y_{N-1})$ for all $x \ge 0$ and $N \ge 1$. Whatever first allocation $y \in [0, x]$ is chosen, the remaining resource $ay + b(x - y)$ must be used optimally over the remaining $N - 1$ stages, yielding the one-dimensional recurrence

$$
f_1(x) = \max_{0 \le y \le x}\bigl[g(y) + h(x - y)\bigr], \qquad
f_N(x) = \max_{0 \le y \le x}\bigl[g(y) + h(x - y) + f_{N-1}\bigl(ay + b(x - y)\bigr)\bigr]. \label{eq:alloc-rec}
$$

One $N$-dimensional optimization collapses into $N$ one-dimensional maximizations, and the same principle solves separable allocation $\max_{\sum x_i = c} \sum_{i=1}^N g_i(x_i)$ via $f_N(c) = \max_{0 \le x \le c}[g_N(x) + f_{N-1}(c - x)]$ (§6) and production smoothing $\min \sum_{k=1}^N [g_k(x_k - r_k) + h_k(x_k - x_{k-1})]$ via $f_R(c) = \min_x [g_R(x - r_R) + h_R(x - c) + f_{R+1}(x)]$ (§7).

## Infinite-Stage Equation, Existence, and Policy-Space Duality {#sec:alloc-existence}

For large $N$, replacing the sequence $\{f_N\}$ by a single stationary function $f(x)$ yields the functional equation

$$
f(x) = \max_{0 \le y \le x} T(f, y), \qquad T(f, y) := g(y) + h(x - y) + f\bigl(ay + b(x - y)\bigr), \qquad f(0) = 0. \label{eq:alloc-inf}
$$

{{< theorem note="Existence, Uniqueness, and Stability (Ch. I, Theorems 1, 2, 9)" label="thm:alloc-exist" >}}
Assume $g, h$ are continuous on $[0, \infty)$ with $g(0) = h(0) = 0$, $0 < a, b < 1$, and $c := \max(a, b)$ satisfies $\sum_{n=0}^\infty m(c^n x) < \infty$ for every $x \ge 0$, where $m(x) = \max_{0 \le y \le x}\max(\lvert g(y)\rvert, \lvert h(y)\rvert)$. Then:

1. Equation {{< eqref "eq:alloc-inf" >}} has a unique solution $f$ that is continuous at $x = 0$ with $f(0) = 0$; moreover $f$ is continuous on $[0, \infty)$.
2. Starting from any continuous $f_0$ with $f_0(0) = 0$, successive approximations $f_{n+1}(x) = \max_{0 \le y \le x} T(f_n, y)$ converge to $f$ uniformly on every bounded interval $[0, X]$.
3. If $u, v$ are two continuous single-stage return functions with $\max_{0 \le x, y \le z} \lvert u(x, y) - v(x, y)\rvert \le D(z)$ and $\sum_{n=0}^\infty D(c^n z) < \infty$, their solutions $f, F$ satisfy the stability bound $\lvert f(x) - F(x)\rvert \le \sum_{n=0}^\infty D(c^n x)$.
{{< /theorem >}}

{{< proof >}}
Let $y_n(x)$ attain the maximum in $f_{n+1}(x) = T(f_n, y_n)$. By optimality, $f_{n+1}(x) = T(f_n, y_n) \ge T(f_n, y_{n+1})$ and $f_{n+2}(x) = T(f_{n+1}, y_{n+1}) \ge T(f_{n+1}, y_n)$. Subtracting gives the two-sided squeeze

$$
T(f_n, y_{n+1}) - T(f_{n+1}, y_{n+1}) \le f_{n+1}(x) - f_{n+2}(x) \le T(f_n, y_n) - T(f_{n+1}, y_n).
$$

Because $g(y) + h(x - y)$ cancels in each difference and $ay + b(x - y) \le cx$, setting $u_n(x) = \max_{0 \le z \le x} \lvert f_n(z) - f_{n+1}(z)\rvert$ yields $u_{n+1}(x) \le u_n(cx) \le \dots \le u_1(c^n x)$. For $f_1 = \max[g(y)+h(x-y)]$, $u_1(x) \le 2m(cx)$ (or $m(cx)$ when $g, h \ge 0$), so $\sum u_n(x) < \infty$ uniformly on $[0, X]$ and $f_n \to f$ uniformly to a continuous solution. For uniqueness, let $F$ be any solution continuous at $0$ with $F(0) = 0$ and put $u(x) = \sup_{0 \le z \le x}\lvert f(z) - F(z)\rvert$; the same squeeze gives $u(x) \le u(cx) \le u(c^n x) \to u(0) = 0$. The stability bound follows identically by induction on $\lvert f_n(x) - F_n(x)\rvert \le \sum_{k=0}^{n-1} D(c^k x)$.
{{< /proof >}}

Notice how the proof never requires continuity or uniqueness of the maximizing policy $y_n(x)$ — an early glimpse of the general contraction inequality of {{< xref "ch:exist" "full" >}}.

Now Bellman uncovers the **duality between function space and policy space**{{< index "approximation in policy space" >}} (§11). A value function $f$ determines all optimal policies via {{< eqref "eq:alloc-inf" >}}, while any fixed admissible policy $y_0(x) \in [0, x]$ determines its own value function $f_0$ linearly via $f_0(x) = g(y_0(x)) + h(x - y_0(x)) + f_0(ay_0(x) + b(x - y_0(x)))$ (for instance, $y_0 \equiv 0$ yields $f_0(x) = \sum_{n=0}^\infty h(b^n x)$). Starting value iteration from this policy-induced $f_0$ guarantees *monotone* convergence:

{{< theorem note="Monotone Convergence via Policy-Space Initialization (Ch. I, Theorem 3)" label="thm:alloc-policy" >}}
If $f_0$ is the return of any continuous policy $y_0(x) \in [0, x]$, then the iterates $f_{n+1}(x) = \max_{0 \le y \le x} T(f_n, y)$ satisfy $f_0(x) \le f_1(x) \le f_2(x) \le \cdots$ everywhere and converge uniformly on bounded intervals to the unique solution $f(x)$.
{{< /theorem >}}

{{< proof >}}
By definition $f_1(x) = \max_{0 \le y \le x} T(f_0, y) \ge T(f_0, y_0(x)) = f_0(x)$. Since $T(\cdot, y)$ is order-preserving, $f_n \ge f_{n-1}$ immediately implies $f_{n+1}(x) = \max_y T(f_n, y) \ge \max_y T(f_{n-1}, y) = f_n(x)$. Uniform convergence to $f$ then follows from {{< xref "thm:alloc-exist" "full" >}}.
{{< /proof >}}

## Convexity, Concavity, and the Ornery Example {#sec:alloc-structure}

The structure of the optimal policy $y(x)$ mirrors the curvature of $g$ and $h$ with startling sharpness.

{{< theorem note="Convex Returns Yield Bang-Bang Policies (Ch. I, Theorem 4)" label="thm:alloc-convex" >}}
Under the assumptions of {{< xref "thm:alloc-exist" "full" >}}, if $g$ and $h$ are convex on $[0, \infty)$, then $f$ is convex and for every $x \ge 0$ an optimal allocation lies at an endpoint $y \in \{0, x\}$. Hence {{< eqref "eq:alloc-inf" >}} collapses to the discrete-choice equation

$$
f(x) = \max\bigl\{g(x) + f(ax),\; h(x) + f(bx)\bigr\}. \label{eq:alloc-bangbang}
$$
{{< /theorem >}}

{{< proof >}}
Since a sum of convex functions of $y$ is convex on $[0, x]$, its maximum occurs at an endpoint: $f_1(x) = \max(g(x), h(x))$, which is convex as the pointwise maximum of two convex functions. Inductively, if $f_n$ is convex, then $y \mapsto g(y) + h(x - y) + f_n(ay + b(x - y))$ is convex in $y$ (composition of a convex function with an affine map), so its maximum is attained at $y \in \{0, x\}$ and $f_{n+1}(x) = \max(g(x) + f_n(ax), h(x) + f_n(bx))$ is again convex. Passing to the limit yields convexity of $f$ and {{< eqref "eq:alloc-bangbang" >}}.
{{< /proof >}}

When $g$ and $h$ are instead *concave*, Bellman proves a foundational lemma of convex analysis (Ch. I, §13, Lemma 1) that carries directly to arbitrary dimension (Theorem 10):

{{< lemma note="Partial Maximization Preserves Concavity (Ch. I, Lemma 1)" label="lem:alloc-concave" >}}
If $G(x, y)$ is jointly concave on $\{(x, y) : x \ge 0,\ 0 \le y \le x\}$, then $f(x) = \max_{0 \le y \le x} G(x, y)$ is concave on $[0, \infty)$.
{{< /lemma >}}

{{< proof >}}
For $\lambda \in [0, 1]$ and $x, z \ge 0$, every pair $y_1 \in [0, x]$ and $y_2 \in [0, z]$ gives an admissible convex combination $y = \lambda y_1 + (1 - \lambda)y_2 \in [0, \lambda x + (1 - \lambda)z]$. Joint concavity therefore yields

$$
f(\lambda x + (1-\lambda)z) \ge \max_{\substack{0 \le y_1 \le x \\ 0 \le y_2 \le z}} G(\lambda x + (1-\lambda)z, \lambda y_1 + (1-\lambda)y_2) \ge \lambda f(x) + (1-\lambda) f(z). \qedhere
$$
{{< /proof >}}

Applying {{< xref "lem:alloc-concave" "full" >}} inductively proves that if $g$ and $h$ are strictly concave, then $f$ is strictly concave and the optimal policy $y(x)$ is **unique** (Theorem 5). Even more: at any interior optimum $g'(y) = h'(x - y)$ in the one-stage problem, differentiating $f_1(x) = g(y) + h(x - y)$ gives the **envelope identity**{{< index "envelope theorem" >}}

$$
f_1'(x) = \bigl(g'(y) - h'(x - y)\bigr)\frac{dy}{dx} + h'(x - y) = h'(x - y), \qquad f_1''(x) = h''(x - y)\frac{g''(y)}{g''(y) + h''(x - y)} < 0,
$$

which Bellman iterates in Theorem 6 (§14) under $g'(0)/(1 - a) > h'(0)/(1 - b)$ and $b > a$ to prove monotone convergence of the critical boundary thresholds $x_1 > x_2 > \cdots \to \bar x$ (where $y(x) = x$ on $[0, \bar x]$ and $0 < y(x) < x$ for $x > \bar x$), with $\bar x$ solving

$$
h'(0) = g'(\bar x) + (b - a)\sum_{k=1}^\infty a^{k-1} g'(a^k \bar x). \label{eq:alloc-xbar}
$$

What happens when $g$ and $h$ are *neither* convex nor concave? In §15, Bellman exhibits his famous **"ornery" example**{{< index "ornery example" >}},

$$
f(x) = \max_{0 \le y \le x}\Bigl[e^{-10/y} + e^{-15/(x-y)} + f\bigl(0.8 y + 0.9(x - y)\bigr)\Bigr], \label{eq:alloc-ornery}
$$

where $e^{-c/x}$ is smooth and increasing but has an inflection point at $x = c/2$. As {{< xref "fig:alloc-ornery" "full" >}} shows, the converged value function $f(x)$ looks deceptively smooth and nearly linear — yet the optimal policy $y(x)$ snaps across an abrupt upward jump discontinuity where an interior local maximum overtakes the corner $y = 0$! Value functions smooth out nonconvexities; optimal policies amplify them.

{{< fig src="images/dynamic-programming/alloc-ornery.svg" label="fig:alloc-ornery" alt="Two side-by-side plots for Bellman's ornery allocation example on x from 20 to 50. Left: the optimal return f(x) rises smoothly and almost linearly from about 3.65 to 9.65. Right: the optimal allocation y(x) sits flat at 0 up to x about 27.6, then jumps abruptly to about 9.0 and rises smoothly to 13.5." short="Bellman's ornery example: smooth value function, discontinuous policy" >}}Bellman's "ornery" example {{< eqref "eq:alloc-ornery" >}} solved by value iteration on $x \in [20, 50]$ (50 iterations on a grid of step $0.1$, refined continuously via cubic spline interpolation and local maximization). Left: the optimal value $f(x)$ appears smooth and nearly affine. Right: the optimal allocation $y(x)$ stays pinned at the corner $y = 0$ until $x \approx 27.6$, then leaps discontinuously to the smooth interior branch $y \approx 9.0$ as the competing local maximum created by the inflection points of $e^{-10/y}$ and $e^{-15/(x-y)}$ takes over. (Bellman's original schematic Figures 1–2 on p. 25 depicted multiple decreasing sawtooth jumps across the same range; the exact infinite-horizon solution exhibits this single sharp jump, illustrating the identical phenomenon — a smooth value function concealing a sudden policy discontinuity.) Computed and drawn by the Wolfram kernel.{{< /fig >}}

## Two Exact Closed Forms: Monomials and Quadratics {#sec:alloc-exact}

Although {{< eqref "eq:alloc-bangbang" >}} is generally hard, Bellman solves two canonical cases in closed form (§16–17) — both serving as local analytic approximations and as blueprints for exchange proofs used throughout the book.

{{< theorem note="Monomial Bang-Bang Solution (Ch. I, Theorem 7)" label="thm:alloc-monomial" >}}
For $0 < a, b < 1$, $c, e > 0$, and $0 < d < g$, the unique continuous solution of $f(x) = \max\{cx^d + f(ax),\; ex^g + f(bx)\}$ with $f(0) = 0$ chooses $A$ ($cx^d + f(ax)$) for $0 \le x \le \bar x$ and $B$ ($ex^g + f(bx)$) for $x > \bar x$, so

$$
f(x) = \frac{cx^d}{1 - a^d} \quad (0 \le x \le \bar x), \qquad
f(x) = ex^g + f(bx) \quad (x > \bar x), \qquad
\bar x = \left[\frac{c(1 - b^d)}{e(1 - a^d)}\right]^{1/(g - d)}. \label{eq:alloc-monomial}
$$
{{< /theorem >}}

{{< proof >}}
Write $A$ and $B$ for the two choices. Since $d < g$, $cx^d/(1 - a^d)$ dominates $ex^g + cb^d x^d/(1 - a^d)$ for sufficiently small $x$, so $A^\infty$ is optimal near $0$. At the smallest threshold $\bar x$ where $B$ becomes optimal, $BA^\infty$ must match $A^\infty$:

$$
e\bar x^g + \frac{c(b\bar x)^d}{1 - a^d} = \frac{c\bar x^d}{1 - a^d} \iff \bar x = \left[\frac{c(1 - b^d)}{e(1 - a^d)}\right]^{1/(g-d)}.
$$

For $x > \bar x$, compare the two-step words $AB$ and $BA$ followed by the same optimal continuation $f(abx)$:

$$
f_{BA}(x) - f_{AB}(x) = e(1 - a^g)x^g - c(1 - b^d)x^d.
$$

This vanishes at $\mu = \bigl[\frac{c(1 - b^d)}{e(1 - a^g)}\bigr]^{1/(g-d)}$. Because $g > d$ and $0 < a < 1$, we have $1 - a^g > 1 - a^d$, whence $\mu < \bar x$. Therefore $f_{BA}(x) > f_{AB}(x)$ strictly for every $x > \bar x$: above $\bar x$, $A$ can never be followed by $B$, so choosing $A$ would force $A^\infty$, which is already inferior to $BA^\infty$ above $\bar x$. Thus $B$ is strictly optimal for all $x > \bar x$.
{{< /proof >}}

In §17 (Theorem 8), Bellman treats the concave quadratic allocation problem

$$
f(x) = \max_{0 \le y \le x}\bigl[cy - y^2 + d(x - y) - (x - y)^2 + f\bigl(ay + b(x - y)\bigr)\bigr], \qquad 0 < b \le a < 1,\quad c, d > 0, \label{eq:alloc-quad}
$$

on $0 \le x \le \min(c/2, d/2)$. Because the immediate marginal returns per unit of resource consumed are $c/(1 - a)$ for activity 1 and $d/(1 - b)$ for activity 2, the solution splits into three exact regimes:

- **Balanced regime** $c/(1 - a) = d/(1 - b)$: an interior linear policy $y = \alpha x$ is optimal everywhere on $[0, \min(c/2, d/2)]$, giving the exact quadratic $f(x) = \frac{c}{1 - a} x - \frac{\alpha^2 + (1-\alpha)^2}{1 - [(a-b)\alpha + b]^2} x^2$ with $\alpha = \bigl\{1 + \frac{1}{2}\frac{a^2-b^2}{1-ab} + \sqrt{1 + \frac{1}{4}\bigl(\frac{a^2-b^2}{1-ab}\bigr)^2}\bigr\}^{-1}$.
- **Activity-2 dominant** $c/(1 - a) < d/(1 - b)$: $y = 0$ is optimal on $[0, \min(\lambda, c/2, d/2)]$ with $f(x) = \frac{d}{1 - b} x - \frac{1}{1 - b^2} x^2$ and $\lambda = \frac{(1+b)[d(1-a) - c(1-b)]}{2(1 - ab)}$.
- **Activity-1 dominant** $c/(1 - a) > d/(1 - b)$: $y = x$ is optimal on $[0, \min(\mu, c/2, d/2)]$ with $f(x) = \frac{c}{1 - a} x - \frac{1}{1 - a^2} x^2$ and $\mu = \frac{(1+a)[c(1-b) - d(1-a)]}{2(1 - ab)}$.

## In Wolfram Language {#sec:alloc-wl}

We verify the envelope identity, the monomial exchange proof of {{< xref "thm:alloc-monomial" "full" >}}, and all three regimes of the quadratic allocation equation {{< eqref "eq:alloc-quad" >}} symbolically.

{{< marginnote >}}The one-stage concave allocation problem $f_1(x) = g(y(x)) + h(x - y(x))$: differentiating with respect to $x$ and substituting the interior first-order condition $g'(y) = h'(x - y)$ reproduces Bellman's envelope identity $f_1'(x) = h'(x - y(x))$.{{< /marginnote >}}

```js
await show`Simplify[D[g[y[x]] + h[x - y[x]], x] /. g'[y[x]] -> h'[x - y[x]]]`
```

$$
h'(x-y(x))
$$

{{< marginnote >}}Differentiating $g'(y(x)) = h'(x - y(x))$ yields $y'(x) = h''(x-y)/(g''(y)+h''(x-y))$, and substituting into $f_1''(x)$ gives the harmonic-mean curvature formula, proving strict concavity $f_1''(x) < 0$ whenever $g'', h'' < 0$.{{< /marginnote >}}

```js
await show`With[{yp = y'[x] /. First[Solve[D[g'[y[x]] == h'[x - y[x]], x], y'[x]]]}, Simplify[D[h'[x - y[x]], x] /. y'[x] -> yp]]`
```

$$
\frac{g''(y(x)) h''(x-y(x))}{g''(y(x))+h''(x-y(x))}
$$

{{< marginnote >}}Monomial bang-bang problem of {{< xref "thm:alloc-monomial" "full" >}}: equating $BA^\infty$ with $A^\infty$ yields $\bar x^{g-d}$, while equating $f_{BA}(x)$ and $f_{AB}(x)$ yields $\mu^{g-d}$; their ratio is $(1 - a^g)/(1 - a^d) > 1$ whenever $0 < a < 1$ and $g > d$, proving $\mu < \bar x$ in one line.{{< /marginnote >}}

```js
await show`With[{xbarPow = (c (1 - b^d))/(e (1 - a^d)), muPow = (c (1 - b^d))/(e (1 - a^g))}, {Simplify[e xbarPow + c b^d/(1 - a^d) - c/(1 - a^d)], Simplify[xbarPow/muPow]}]`
```

$$
\left\{0,\frac{-1+a^g}{-1+a^d}\right\}
$$

{{< marginnote >}}The quadratic allocation Bellman operator for a general quadratic ansatz $f(x) = A x - B x^2$ under a linear policy $y = \alpha x$: maximizing over $\alpha$ in the balanced case $c/(1 - a) = d/(1 - b)$ gives the exact interior fraction $\alpha(B)$ as a function of $B$.{{< /marginnote >}}

```js
const quadAlpha = await show`Function[{a, b, B}, Evaluate[Simplify[u /. First[Solve[D[-(u^2 + (1 - u)^2) - B ((a - b) u + b)^2, u] == 0, u]]]]]`
```

$$
\alpha^* = \{a,b,B\}\mapsto \frac{1-a b B+b^2 B}{2+a^2 B-2 a b B+b^2 B}
$$

{{< marginnote >}}Verifying Bellman's Theorem 8, Case I: substituting Bellman's closed-form $\alpha$ and $B = \frac{\alpha^2+(1-\alpha)^2}{1-[(a-b)\alpha+b]^2}$ into the first-order optimality condition $\alpha - \alpha(B) = 0$ simplifies identically to $0$ for all $0 < b < a < 1$.{{< /marginnote >}}

```js
await show`With[{r = (a^2 - b^2)/(1 - a b)}, With[{al = 1/(1 + r/2 + Sqrt[1 + r^2/4])}, With[{B = (al^2 + (1 - al)^2)/(1 - ((a - b) al + b)^2)}, FullSimplify[al - ${quadAlpha}[a, b, B], 0 < b < a < 1]]]]`
```

$$
0
$$

{{< marginnote >}}Verifying Bellman's Theorem 8, Case II threshold $\lambda$: when $y = 0$ and $f(x) = \frac{d}{1-b}x - \frac{1}{1-b^2}x^2$, the marginal derivative of $T(f, y)$ with respect to $y$ at $y = 0$ changes sign from negative to positive at the exact root $x = \lambda = \frac{(1+b)[d(1-a)-c(1-b)]}{2(1-ab)}$.{{< /marginnote >}}

```js
await show`With[{f = Function[z, d/(1 - b) z - 1/(1 - b^2) z^2]}, Factor[x /. First[Solve[(D[c y - y^2 + d (x - y) - (x - y)^2 + f[a y + b (x - y)], y] /. y -> 0) == 0, x]]]]`
```

$$
-\frac{(1+b) (-c+b c+d-a d)}{2 (-1+a b)}
$$

{{< marginnote >}}Verifying Bellman's Theorem 8, Case III threshold $\mu$: when $y = x$ and $f(x) = \frac{c}{1-a}x - \frac{1}{1-a^2}x^2$, the derivative at $y = x$ vanishes at the exact symmetric threshold $x = \mu = \frac{(1+a)[c(1-b)-d(1-a)]}{2(1-ab)}$.{{< /marginnote >}}

```js
await show`With[{f = Function[z, c/(1 - a) z - 1/(1 - a^2) z^2]}, Factor[x /. First[Solve[(D[c y - y^2 + d (x - y) - (x - y)^2 + f[a y + b (x - y)], y] /. y -> x) == 0, x]]]]`
```

$$
-\frac{(1+a) (c-b c-d+a d)}{2 (-1+a b)}
$$

## Beyond the Book {#sec:alloc-beyond}

**Differentiability of concave value functions.** Bellman's heuristic use of $f'(x) = h'(x - y(x))$ in §13–14 was placed on an airtight foundation by Benveniste and Scheinkman,{{< cite "benveniste1979" >}} who proved that a concave value function $f$ is automatically $C^1$ at every interior state $x$ whenever a concave supporting function agrees with $f$ at $x$ and lies below $f$ in a neighborhood — yielding the envelope condition without assuming $y(x)$ is differentiable. Together with Blackwell's contraction conditions{{< cite "blackwell1965" >}} and Stokey, Lucas, and Prescott's synthesis,{{< cite "stokey1989" >}} this turned Chapter I's allocation equation into the workhorse of modern dynamic macroeconomics (the Ramsey–Cass–Koopmans optimal growth model).

**Beating the curse of dimensionality.** Bellman's multi-activity equations (§20–23) foreshadowed sixty years of approximate dynamic programming: value-function approximation by basis functions and neural networks, policy-gradient methods that search directly in a low-dimensional policy space (echoing Bellman's Preface prediction that policy-space approximation would be the most fruitful route for high dimensions), and abstract monotone-contractive operator theory.{{< cite "bertsekas2022" >}}

## Exercises {#sec:alloc-exercises}

{{< thm kind="exercise" label="ex:alloc-log" >}}
Solve the $N$-stage and infinite-horizon logarithmic allocation problem $f_N(x) = \max_{0 \le y \le x}[\log y + \log(x - y) + \beta f_{N-1}(ay + b(x - y))]$ with $a = b = \rho \in (0, 1)$ and discount $\beta \in (0, 1)$, showing that $f_N(x) = A_N \log x + B_N$ and that the optimal fraction $y/x = 1/2$ is independent of $N$ and $x$.
{{< /thm >}}

{{< details summary="Solution" >}}
When $a = b = \rho$, the next state $ay + b(x - y) = \rho x$ does not depend on $y$, so the maximization separates completely: $\max_{0 \le y \le x}[\log y + \log(x - y)]$ is uniquely attained at $y = x/2$ with value $2\log(x/2) = 2\log x - 2\log 2$. Hence $f_N(x) = \sum_{k=0}^{N-1}\beta^k\bigl[2\log(\rho^k x) - 2\log 2\bigr]$, whose infinite-horizon limit is $f(x) = \frac{2}{1 - \beta}\log x + \frac{2\beta\log\rho}{(1 - \beta)^2} - \frac{2\log 2}{1 - \beta}$.

{{< marginnote >}}Infinite-horizon sum for the symmetric logarithmic allocation problem with $a = b = \rho$.{{< /marginnote >}}

```js
await show`Simplify[Sum[\[Beta]^k (2 k Log[\[Rho]] + 2 Log[x] - 2 Log[2]), {k, 0, Infinity}, Assumptions -> 0 < \[Beta] < 1]]`
```

$$
\frac{2 \left(\log \left(\frac{x}{2}\right)+\beta  (-\log (x)+\log (2 \rho ))\right)}{(-1+\beta )^2}
$$

{{< /details >}}

{{< thm kind="exercise" label="ex:alloc-smooth" >}}
Consider Bellman's quadratic smoothing problem (§7) with $N = 2$, $g_k(z) = z^2$, $h_k(z) = \lambda z^2$ ($\lambda > 0$), initial state $x_0 = c$, and targets $r_1, r_2$. Compute the optimal first-stage target $x_1^*(c)$ symbolically by backward induction and verify that it is a convex combination of $c$, $r_1$, and $r_2$.
{{< /thm >}}

{{< details summary="Solution" >}}
At stage $2$, $f_2(x_1) = \min_{x_2}[(x_2 - r_2)^2 + \lambda(x_2 - x_1)^2]$ is minimized at $x_2^* = \frac{r_2 + \lambda x_1}{1 + \lambda}$ with value $\frac{\lambda}{1 + \lambda}(x_1 - r_2)^2$. Substituting into $f_1(c) = \min_{x_1}[(x_1 - r_1)^2 + \lambda(x_1 - c)^2 + f_2(x_1)]$ gives a quadratic whose unique minimizer is a strictly positive convex combination of $c$, $r_1$, and $r_2$: as $\lambda \to 0$, $x_1^* \to r_1$; as $\lambda \to \infty$, $x_1^* \to c$.

{{< marginnote >}}Two-stage backward induction for Bellman's quadratic smoothing problem: the optimal $x_1^*$ is a weighted average of $c$, $r_1$, and $r_2$ with positive weights summing to $1$.{{< /marginnote >}}

```js
await show`With[{x2s = x2 /. First[Solve[D[(x2 - Subscript[r, 2])^2 + \[Lambda] (x2 - x1)^2, x2] == 0, x2]]}, With[{f2 = Simplify[((x2 - Subscript[r, 2])^2 + \[Lambda] (x2 - x1)^2) /. x2 -> x2s]}, With[{x1s = Simplify[x1 /. First[Solve[D[(x1 - Subscript[r, 1])^2 + \[Lambda] (x1 - c)^2 + f2, x1] == 0, x1]]]}, {x1s, Simplify[Total[Coefficient[x1s, {c, Subscript[r, 1], Subscript[r, 2]}]]]}]]]`
```

$$
\left\{\frac{(1+\lambda ) r_1+\lambda  \left(c+c \lambda +r_2\right)}{1+3 \lambda +\lambda ^2},1\right\}
$$

{{< /details >}}
