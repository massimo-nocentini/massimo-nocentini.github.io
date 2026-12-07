---
title: "Discrete Calculus, Falling Factorials, and Stirling Inversion"
linkTitle: "Finite Differences"
weight: 10
label: "ch:fdiff"
---

{{< newthought "Finite calculus begins" />}} by asking what happens to the derivative and the integral when the continuous increment $h \to 0$ is frozen at unit step $h = 1$.{{< cite "brugnano2016,graham1994,nocentini2018" >}} Every familiar identity of calculus survives in a discrete twin: differentiation becomes the forward difference $\Delta = E - I$, antidifferentiation becomes the anti-difference $\Delta^{-1}$, first-order linear ODEs become linear recurrences solved by discrete integrating factors (recovering Horner's rule for polynomial evaluation as a one-line corollary), and ordinary monomials $x^n$ yield their privileged role to the falling factorials $(x)_n$. Converting between the continuous basis $\{x^n\}$ and the discrete basis $\{(x)_n\}$ produces our first pair of mutually inverse lower-triangular matrices — the Stirling triangles $\mathcal{S}$ and $\mathfrak{s}$ — setting the stage for the matrix functions and Riordan arrays of the chapters ahead.

## Shift, Difference, and Anti-Difference Operators {#sec:fdiff-operators}

Let $\mathbb{C}^{\mathbb{N}}$ denote the vector space of sequences $\{y_n\}_{n \in \mathbb{N}}$ (viewed equivalently as functions $y_n = f(n)$ evaluated on integers or on an indeterminate $x$). Four linear operators organize the entire discrete calculus.{{< index "forward difference operator" >}}

{{< definition note="Shift, Difference, and Anti-Difference Operators" label="def:fdiff-ops" >}}
For any sequence $\{y_n\}$ or function $f(x)$, define:

1. the **identity operator** $I$ by $(If)(x) = f(x)$;
2. the **forward shift operator**{{< index "forward shift operator" >}} $E$ by $(Ef)(x) = f(x + 1)$;
3. the **forward difference operator** $\Delta = E - I$ by $(\Delta f)(x) = f(x + 1) - f(x)$, with iterates $\Delta^0 = I$ and $\Delta^k f(x) = \Delta\bigl(\Delta^{k-1} f(x)\bigr)$ for $k \ge 1$;
4. an **anti-difference**{{< index "anti-difference operator" >}} (or indefinite sum) $\Delta^{-1} g_n$, defined as any sequence $\{y_n\}$ satisfying $\Delta y_n = g_n$.
{{< /definition >}}

Because $E$ and $I$ commute, the binomial theorem expands the $k$-th forward difference directly into shifted evaluations:

$$
\Delta^k f(x) = (E - I)^k f(x) = \sum_{j=0}^{k} (-1)^{k-j}\binom{k}{j} f(x + j). \label{eq:fdiff-deltak}
$$

The pair $(\Delta, \Delta^{-1})$ behaves asymmetrically, mirroring the pair $(\frac{d}{dx}, \int dx)$ in continuous analysis: $\Delta$ annihilates every constant sequence $\{w_n\}$ (since $\Delta w_n = w_{n+1} - w_n = 0$), so $\Delta^{-1}$ is determined only up to an additive constant sequence.

{{< proposition note="Operator Inversion Relations" label="prop:fdiff-inv" >}}
Let $K$ denote the projection onto the constant part of a sequence (determined by an additive constant sequence $\{w_n\}$ with $\Delta w_n = 0$). Then the operators $\Delta$ and $\Delta^{-1}$ satisfy

$$
\Delta\Delta^{-1} = I, \qquad \Delta^{-1}\Delta = I - K. \label{eq:fdiff-opinv}
$$
{{< /proposition >}}

{{< proof >}}
Given any sequence $\{g_n\}$, let $y_n = \Delta^{-1} g_n$ be an anti-difference, which by definition satisfies $\Delta y_n = g_n$. Substituting $y_n = \Delta^{-1} g_n$ back into this equation gives $\Delta(\Delta^{-1} g_n) = g_n$ for every $\{g_n\}$, proving $\Delta\Delta^{-1} = I$. Conversely, for any sequence $\{y_n\}$ let $g_n = \Delta y_n$. Since $\Delta(y_n - \Delta^{-1}\Delta y_n) = \Delta y_n - (\Delta\Delta^{-1})\Delta y_n = g_n - g_n = 0$, the difference $w_n := y_n - \Delta^{-1}\Delta y_n$ is a constant sequence. Writing $K y_n := w_n$ yields $\Delta^{-1}\Delta y_n = y_n - w_n = (I - K)y_n$.
{{< /proof >}}

## First-Order Linear Difference Equations and Horner's Method {#sec:fdiff-linear}

Suppose $\{y_n\}_{n \ge n_0}$ is an unknown sequence whose forward differences $\Delta y_n = y_{n+1} - y_n = g_n$ are known. Summing both sides from $n = n_0$ to $N - 1$ causes every interior term to telescope:

$$
\sum_{n=n_0}^{N-1} \Delta y_n = \sum_{n=n_0}^{N-1} (y_{n+1} - y_n) = y_N - y_{n_0} = \sum_{n=n_0}^{N-1} g_n,
$$

so an initial value $y_{n_0}$ uniquely determines $y_N = y_{n_0} + \sum_{n=n_0}^{N-1} g_n$.

A slight generalization introduces a non-vanishing multiplier sequence $\{p_n\}_{n \ge n_0}$ in the general first-order linear difference equation{{< index "first-order linear difference equation" >}}

$$
y_{n+1} = p_n y_n + g_n \qquad (n \ge n_0). \label{eq:fdiff-linrec}
$$

Just as an integrating factor reduces $y'(x) - p(x)y(x) = g(x)$ to a pure derivative, a **discrete integrating factor**{{< index "discrete integrating factor" >}} reduces {{< eqref "eq:fdiff-linrec" >}} to a pure forward difference.

{{< theorem note="Closed Form for First-Order Linear Difference Equations" label="thm:fdiff-linear" >}}
Let $\{p_n\}_{n \ge n_0}$ and $\{g_n\}_{n \ge n_0}$ be known sequences with $p_n \ne 0$ for all $n \ge n_0$, and define the discrete integrating factor

$$
P_{n_0} = 1, \qquad P_n = p_{n-1} P_{n-1} = \prod_{k=n_0}^{n-1} p_k \quad (n > n_0).
$$

Then the unique solution of $y_{n+1} = p_n y_n + g_n$ with initial condition $y_{n_0}$ is

$$
y_n = \left(\prod_{k=n_0}^{n-1} p_k\right) y_{n_0} + \sum_{i=n_0}^{n-1} \left(\prod_{k=i+1}^{n-1} p_k\right) g_i \qquad (n \ge n_0), \label{eq:fdiff-linsol}
$$

with the standard convention that an empty product equals $1$ and an empty sum equals $0$.
{{< /theorem >}}

{{< proof >}}
Because $p_k \ne 0$ for all $k \ge n_0$, we have $P_{n+1} = p_n P_n \ne 0$. Dividing {{< eqref "eq:fdiff-linrec" >}} by $P_{n+1}$ gives

$$
\frac{y_{n+1}}{P_{n+1}} = \frac{p_n y_n}{P_{n+1}} + \frac{g_n}{P_{n+1}} = \frac{y_n}{P_n} + \frac{g_n}{P_{n+1}}.
$$

Setting $z_n := y_n / P_n$ and $q_n := g_n / P_{n+1}$ produces the pure difference equation $\Delta z_n = q_n$ with initial condition $z_{n_0} = y_{n_0}/P_{n_0} = y_{n_0}$. Telescoping yields $z_n = y_{n_0} + \sum_{i=n_0}^{n-1} q_i$. Multiplying through by $P_n$ and cancelling common factors in $P_n / P_{i+1} = \prod_{k=i+1}^{n-1} p_k$ gives

$$
y_n = P_n y_{n_0} + \sum_{i=n_0}^{n-1} \frac{P_n}{P_{i+1}}\, g_i = \left(\prod_{k=n_0}^{n-1} p_k\right) y_{n_0} + \sum_{i=n_0}^{n-1} \left(\prod_{k=i+1}^{n-1} p_k\right) g_i. \qedhere
$$
{{< /proof >}}

An immediate algebraic payoff is **Horner's method**{{< index "Horner's method" >}} for evaluating a polynomial in $n$ multiplications and $n$ additions without ever computing powers of $x$ separately.

{{< corollary note="Horner's Polynomial Evaluation" label="cor:fdiff-horner" >}}
Let $p(x) = \sum_{i=0}^{n} b_i x^{n-i}$ be a polynomial of degree $n$ with coefficients $b_0, \dots, b_n \in \mathbb{C}$. Define the sequence $\{y_i\}_{i=0}^n$ recursively by

$$
y_0 = b_0, \qquad y_i = x\, y_{i-1} + b_i \quad (1 \le i \le n).
$$

Then $y_n = p(x)$ for every $x \in \mathbb{C}$.
{{< /corollary >}}

{{< proof >}}
Rewriting the recurrence as $y_{i+1} = x\, y_i + b_{i+1}$ for $i = 0, \dots, n - 1$ matches {{< eqref "eq:fdiff-linrec" >}} with $n_0 = 0$, constant multiplier $p_i = x$, and inhomogeneous term $g_i = b_{i+1}$. For $x \ne 0$, {{< xref "thm:fdiff-linear" "full" >}} yields

$$
y_n = \left(\prod_{k=0}^{n-1} x\right) b_0 + \sum_{i=0}^{n-1} \left(\prod_{k=i+1}^{n-1} x\right) b_{i+1} = b_0 x^n + \sum_{i=0}^{n-1} b_{i+1} x^{n-1-i} = b_0 x^n + \sum_{j=1}^{n} b_j x^{n-j} = p(x),
$$

and by continuity (or direct substitution $y_i = b_i$) the identity also holds at $x = 0$.
{{< /proof >}}

## The Fundamental Theorem of Finite Calculus and Falling Factorials {#sec:fdiff-falling}

Telescoping $\sum_{n=n_0}^{N-1} \Delta y_n = y_N - y_{n_0}$ turns every anti-difference into a closed-form definite sum.{{< index "Fundamental Theorem of Finite Calculus" >}}

{{< theorem note="Fundamental Theorem of Finite Calculus" label="thm:fdiff-ftfc" >}}
If $\{y_n\}$ is any anti-difference of $\{g_n\}$ (so $y_n = \Delta^{-1} g_n$), then for all integers $n_0 \le N$,

$$
\sum_{n=n_0}^{N-1} g_n = \sum_{n=n_0}^{N-1} \Delta y_n = y_n \Big|_{n_0}^{N} = \Delta^{-1} g_n \Big|_{n=N} - \Delta^{-1} g_n \Big|_{n=n_0}. \label{eq:fdiff-ftfc}
$$

In particular, the right-hand side is independent of the additive constant sequence $\{w_n\}$ in $\Delta^{-1} g_n$, because $w_N - w_{n_0} = 0$.
{{< /theorem >}}

Notice the half-open summation range $[n_0, N - 1]$ on the left matching the boundary evaluation at $n_0$ and $N$ on the right — the discrete analog of $\int_a^b g(x)\,dx = G(b) - G(a)$.

In continuous calculus, the ordinary powers $x^n$ obey effortless differentiation and integration laws: $x^0 = 1$, $x^{-n} = 1/x^n$ ($x \ne 0$), $\partial_x x^n = n x^{n-1}$, and $\int x^n\,dx = x^{n+1}/(n+1) + c$. Under $\Delta$, however, ordinary powers produce cluttered binomial expansions $\Delta(x^n) = (x+1)^n - x^n = \sum_{j=0}^{n-1}\binom{n}{j}x^j$. The true eigen-basis of discrete calculus is the family of **falling factorials**.{{< index "falling factorial" >}}

{{< definition note="Falling Factorials" label="def:fdiff-ff" >}}
For any indeterminate $x$ and integer $n \ge 0$, the **$n$-th falling factorial** is the monic degree-$n$ polynomial

$$
(x)_0 = 1, \qquad (x)_n = \underbrace{x(x - 1)(x - 2)\cdots(x - n + 1)}_{n \text{ factors}} \quad (n \ge 1). \label{eq:fdiff-ff-pos}
$$

For negative integer exponents $-n$ ($n \ge 1$), requiring the additive index law $(x)_{m+n} = (x)_m (x - m)_n$ to persist at $m = -n$ gives $(x)_0 = (x)_{-n}(x + n)_n$, hence

$$
(x)_{-n} = \frac{1}{(x + n)_n} = \frac{1}{(x + n)(x + n - 1)\cdots(x + 1)} \qquad \bigl(x \notin \{-1, -2, \dots, -n\}\bigr). \label{eq:fdiff-ff-neg}
$$
{{< /definition >}}

Applying $\Delta$ to $(x)_n$ mirrors the continuous power rule with zero distortion:

$$
\begin{aligned}
\Delta(x)_n &= (x + 1)_n - (x)_n \\
&= (x + 1)x(x - 1)\cdots(x - n + 2) - x(x - 1)\cdots(x - n + 2)(x - n + 1) \\
&= (x)_{n-1}\bigl[(x + 1) - (x - n + 1)\bigr] = n(x)_{n-1}.
\end{aligned}
\label{eq:fdiff-ff-delta}
$$

The same identity holds for negative exponents $n = -k$ ($k \ge 1$): $\Delta(x)_{-k} = -k(x)_{-k-1}$. Inverting {{< eqref "eq:fdiff-ff-delta" >}} yields the discrete power anti-difference

$$
\Delta^{-1}(x)_n = \frac{(x)_{n+1}}{n + 1} + w_x \qquad (n \ne -1), \label{eq:fdiff-ff-anti}
$$

and therefore, by {{< xref "thm:fdiff-ftfc" "full" >}},

$$
\sum_{n=n_0}^{N-1} (n)_i = \frac{(N)_{i+1} - (n_0)_{i+1}}{i + 1} \qquad (i \ge 0). \label{eq:fdiff-ff-sum}
$$

Several elementary properties follow immediately from {{< eqref "eq:fdiff-ff-pos" >}} and {{< eqref "eq:fdiff-ff-delta" >}}:

- $(x)_n$ is a monic polynomial of degree $n$ with simple integer roots $\{0, 1, \dots, n - 1\}$;
- $\Delta$ lowers degree ($\Delta(x)_n \in \Pi_{n-1}$) while $\Delta^{-1}$ raises degree ($\Delta^{-1}(x)_n \in \Pi_{n+1}$);
- for non-negative integers $k < j$, $(k)_j = 0$ because the factor $(k - k)$ appears in the product;
- $(k)_k = k! = (k)_{k-1}$ for every integer $k \ge 1$;
- normalizing by $(j)_j = j!$ recovers the binomial coefficient:

$$
\binom{x}{j} = \frac{(x)_j}{(j)_j} = \frac{x(x - 1)\cdots(x - j + 1)}{j!}.
$$

| Operation | Continuous calculus ($\mathbb{R}$) | Discrete calculus ($\mathbb{N}$) |
|---|---|---|
| Zeroth power | $x^0 = 1$ | $(x)_0 = 1$ |
| Negative power | $x^{-n} = 1/x^n$ ($x \ne 0$) | $(x)_{-n} = 1/(x + n)_n$ ($x \notin \{-1,\dots,-n\}$) |
| Derivative / Difference | $\partial_x x^n = n x^{n-1}$ | $\Delta (x)_n = n (x)_{n-1}$ |
| Integral / Anti-difference | $\int x^n\,dx = \frac{x^{n+1}}{n+1} + c$ ($n \ne -1$) | $\Delta^{-1}(x)_n = \frac{(x)_{n+1}}{n+1} + w_x$ ($n \ne -1$) |

Dividing {{< eqref "eq:fdiff-ff-delta" >}} by $j!$ turns Pascal's identity into a one-line finite-calculus statement and yields the classical hockey-stick summation identity.{{< index "hockey-stick identity" >}}

{{< proposition note="Binomial Difference and Hockey-Stick Summation" label="prop:fdiff-hockey" >}}
For every integer $j \ge 1$ and indeterminate $x$,

$$
\Delta\binom{x}{j} = \binom{x}{j - 1}, \qquad \Delta^{-1}\binom{x}{k} = \binom{x}{k + 1} + w_x \quad (k \ge 0).
$$

Consequently, for all integers $n_0 \le N$ and $k \ge 0$,

$$
\sum_{n=n_0}^{N-1} \binom{n}{k} = \binom{N}{k + 1} - \binom{n_0}{k + 1}. \label{eq:fdiff-hockey}
$$
{{< /proposition >}}

{{< proof >}}
Writing the binomial coefficients through falling factorials and factoring out $(x)_{j-1}$,

$$
\begin{aligned}
\Delta\binom{x}{j} = \binom{x + 1}{j} - \binom{x}{j} &= \frac{(x + 1)_j - (x)_j}{(j)_j} \\
&= \frac{(x)_{j-1}\bigl[(x + 1) - (x - j + 1)\bigr]}{j!} = \frac{j(x)_{j-1}}{j!} = \frac{(x)_{j-1}}{(j - 1)_{j-1}} = \binom{x}{j - 1}.
\end{aligned}
$$

Replacing $j$ by $k + 1$ shows that $\Delta\binom{x}{k+1} = \binom{x}{k}$, whence $\Delta^{-1}\binom{x}{k} = \binom{x}{k+1} + w_x$. Applying {{< xref "thm:fdiff-ftfc" "full" >}} immediately yields {{< eqref "eq:fdiff-hockey" >}}, with $w_N - w_{n_0} = 0$.
{{< /proof >}}

## Stirling Inversion and Power Sums {#sec:fdiff-stirling}

Because both $\{1, x, x^2, \dots, x^n\}$ and $\{(x)_0, (x)_1, (x)_2, \dots, (x)_n\}$ are bases of the space $\Pi_n$ of polynomials of degree at most $n$, each basis can be expanded uniquely in terms of the other. The transition matrices are the two triangles of **Stirling numbers**.{{< index "Stirling numbers" >}}

{{< definition note="Stirling Numbers of the Second and First Kinds" label="def:fdiff-stirling" >}}
The **Stirling numbers of the second kind** $\left\{n \atop k\right\}$ ($n, k \ge 0$) are defined by the boundary conditions $\left\{0 \atop 0\right\} = 1$, $\left\{n \atop 0\right\} = \left\{0 \atop k\right\} = 0$ for $n, k \ge 1$, and the recurrence

$$
\left\{n + 1 \atop k\right\} = \left\{n \atop k - 1\right\} + k\left\{n \atop k\right\} \qquad (n \ge 0,\; k \ge 1). \label{eq:fdiff-s2-rec}
$$

(In particular $\left\{n \atop 1\right\} = \left\{n \atop n\right\} = 1$ for all $n \ge 1$.) The **signed Stirling numbers of the first kind** $s(n, k)$ ($n, k \ge 0$) are defined by $s(0, 0) = 1$, $s(n, 0) = s(0, k) = 0$ for $n, k \ge 1$, and the recurrence

$$
s(n + 1, k) = s(n, k - 1) - n\, s(n, k) \qquad (n \ge 0,\; k \ge 1). \label{eq:fdiff-s1-rec}
$$
{{< /definition >}}

Combinatorially, $\left\{n \atop k\right\}$ counts the partitions of an $n$-element set into $k$ non-empty blocks, while $\lvert s(n, k)\rvert$ counts the permutations of $n$ elements with $k$ disjoint cycles.{{< cite "graham1994,riordan2002" >}} Algebraically, they are the exact change-of-basis coefficients between continuous powers and falling factorials.

{{< theorem note="Power-to-Falling-Factorial Expansion" label="thm:fdiff-stirling2" >}}
For every integer $n \ge 1$ and indeterminate $x$,

$$
x^n = \sum_{i=1}^{n} \left\{n \atop i\right\} (x)_i. \label{eq:fdiff-pow2ff}
$$

Including $n = 0$ with $\left\{0 \atop 0\right\} = 1$, the identity reads $x^n = \sum_{i=0}^{n} \left\{n \atop i\right\}(x)_i$ for all $n \ge 0$.
{{< /theorem >}}

{{< proof >}}
We proceed by induction on $n \ge 1$. For $n = 1$, $\left\{1 \atop 1\right\}(x)_1 = 1 \cdot x = x$. Assume {{< eqref "eq:fdiff-pow2ff" >}} holds for $n$. Splitting $x = (x - i) + i$ inside each summand and using the absorption identity $(x - i)(x)_i = (x)_{i+1}$,

$$
\begin{aligned}
x^{n+1} = x \cdot x^n &= \sum_{i=1}^{n} \left\{n \atop i\right\} \bigl[(x - i) + i\bigr] (x)_i \\
&= \sum_{i=1}^{n} \left\{n \atop i\right\} (x)_{i+1} + \sum_{i=1}^{n} i\left\{n \atop i\right\} (x)_i \\
&= \sum_{i=2}^{n+1} \left\{n \atop i - 1\right\} (x)_i + \sum_{i=1}^{n} i\left\{n \atop i\right\} (x)_i \\
&= \underbrace{\left\{n \atop 1\right\}}_{\left\{n+1 \atop 1\right\}} (x)_1 + \sum_{i=2}^{n} \underbrace{\left(\left\{n \atop i - 1\right\} + i\left\{n \atop i\right\}\right)}_{\left\{n+1 \atop i\right\}} (x)_i + \underbrace{\left\{n \atop n\right\}}_{\left\{n+1 \atop n+1\right\}} (x)_{n+1} = \sum_{i=1}^{n+1} \left\{n + 1 \atop i\right\} (x)_i,
\end{aligned}
$$

where the last line uses the recurrence {{< eqref "eq:fdiff-s2-rec" >}} together with $\left\{n \atop 1\right\} = \left\{n+1 \atop 1\right\} = 1$ and $\left\{n \atop n\right\} = \left\{n+1 \atop n+1\right\} = 1$.
{{< /proof >}}

In the opposite direction, expanding $(x)_{n+1} = (x - n)(x)_n$ by induction (Exercise {{< xref "ex:fdiff-s1" >}}) yields the dual expansion

$$
(x)_n = \sum_{i=0}^{n} s(n, i)\, x^i \qquad (n \ge 0). \label{eq:fdiff-ff2pow}
$$

Packaging the first $m$ equations of {{< eqref "eq:fdiff-pow2ff" >}} and {{< eqref "eq:fdiff-ff2pow" >}} into lower-triangular $m \times m$ matrices $\mathcal{S}_m = \bigl(\left\{n \atop k\right\}\bigr)_{0 \le n, k < m}$ and $\mathfrak{s}_m = \bigl(s(n, k)\bigr)_{0 \le n, k < m}$ acting on the column vectors $\mathbf{p}_m(x) = (1, x, \dots, x^{m-1})^\top$ and $\mathbf{f}_m(x) = ((x)_0, (x)_1, \dots, (x)_{m-1})^\top$ immediately reveals their matrix duality.

{{< theorem note="Stirling Matrix Inversion" label="thm:fdiff-inversion" >}}
For every dimension $m \ge 1$, the lower-triangular matrices $\mathcal{S}_m$ and $\mathfrak{s}_m$ satisfy

$$
\mathcal{S}_m\, \mathbf{f}_m(x) = \mathbf{p}_m(x), \qquad \mathfrak{s}_m\, \mathbf{p}_m(x) = \mathbf{f}_m(x),
$$

and are exact matrix inverses of one another:

$$
\mathcal{S}_m\, \mathfrak{s}_m = \mathfrak{s}_m\, \mathcal{S}_m = I_m. \label{eq:fdiff-stirling-inv}
$$
{{< /theorem >}}

{{< proof >}}
Substituting $\mathbf{f}_m(x) = \mathfrak{s}_m \mathbf{p}_m(x)$ into $\mathcal{S}_m \mathbf{f}_m(x) = \mathbf{p}_m(x)$ gives $(\mathcal{S}_m \mathfrak{s}_m - I_m)\mathbf{p}_m(x) = \mathbf{0}$ identically in the polynomial ring $\mathbb{C}[x]$. Since the monomials $1, x, \dots, x^{m-1}$ are linearly independent, every entry of $\mathcal{S}_m \mathfrak{s}_m - I_m$ vanishes; hence $\mathcal{S}_m \mathfrak{s}_m = I_m$, and because both matrices are square, $\mathfrak{s}_m \mathcal{S}_m = I_m$ as well.
{{< /proof >}}

{{< fig src="images/simulation-methods/fdiff-stirling.svg" label="fig:fdiff-stirling" alt="Two side-by-side panels comparing continuous powers with falling factorials and visualizing the Stirling triangles. Left: curves of x^n (dashed) versus falling factorials (x)_n (solid) for n = 1, 2, 3, 4 on [0, 4.5], highlighting the integer roots 0, 1, 2, 3 where (x)_n crosses zero. Right: signed magnitude heatmaps of the 8 by 8 lower-triangular Stirling II matrix S_8 and its alternating-sign inverse s_8." short="Monomials versus falling factorials and the mutually inverse Stirling triangles" >}}Continuous versus discrete polynomial bases and their transition matrices. Left: ordinary powers $x^n$ (dashed) compared with falling factorials $(x)_n$ (solid) for $n = 1, 2, 3, 4$ on $[0, 4.5]$; each $(x)_n$ oscillates through the integer zeros $0, 1, \dots, n - 1$ before tracking $x^n$ from below. Right: structural staircase heatmaps of the $8 \times 8$ Stirling II triangle $\mathcal{S}_8$ (strictly nonnegative) and the signed Stirling I inverse $\mathfrak{s}_8$ (checkerboard signs $(-1)^{n-k}$). Computed and drawn by the Wolfram kernel.{{< /fig >}}

Stirling inversion unlocks closed-form **power sums**{{< index "power sums" >}} without guessing a single polynomial ansatz. Because $\Delta^{-1} x^k$ is awkward directly, we translate $x^k$ into falling factorials, sum term by term via {{< eqref "eq:fdiff-ff-sum" >}}, and read off the result.

{{< theorem note="Power-Sum Formula via Stirling Numbers" label="thm:fdiff-powersum" >}}
For every integer $k \ge 1$ and all integers $n_0 \le N$,

$$
\sum_{x=n_0}^{N-1} x^k = \sum_{i=1}^{k} \left\{k \atop i\right\} \frac{(N)_{i+1} - (n_0)_{i+1}}{i + 1}. \label{eq:fdiff-powersum}
$$

In particular, setting $n_0 = 1$ and $N = n + 1$ eliminates every $(1)_{i+1} = 0$ ($i \ge 1$), yielding

$$
\sum_{x=1}^{n} x^k = \sum_{i=1}^{k} \left\{k \atop i\right\} \frac{(n + 1)_{i+1}}{i + 1}. \label{eq:fdiff-powersum-1n}
$$
{{< /theorem >}}

{{< proof >}}
Applying {{< xref "thm:fdiff-stirling2" "full" >}} to $x^k$, interchanging the finite sums, and invoking {{< eqref "eq:fdiff-ff-sum" >}} yields

$$
\sum_{x=n_0}^{N-1} x^k = \sum_{x=n_0}^{N-1} \sum_{i=1}^{k} \left\{k \atop i\right\} (x)_i = \sum_{i=1}^{k} \left\{k \atop i\right\} \sum_{x=n_0}^{N-1} (x)_i = \sum_{i=1}^{k} \left\{k \atop i\right\} \frac{(N)_{i+1} - (n_0)_{i+1}}{i + 1}.
$$

When $n_0 = 1$, every index $i \ge 1$ has $i + 1 \ge 2$, so $(1)_{i+1} = 1 \cdot 0 \cdots (1 - i) = 0$ and {{< eqref "eq:fdiff-powersum-1n" >}} follows immediately.
{{< /proof >}}

Specializing {{< eqref "eq:fdiff-powersum-1n" >}} to small exponents $k = 1, 2, 3$ reproduces the classical formulas instantaneously — for instance, row $k = 3$ of $\mathcal{S}$ is $(1, 3, 1)$, so

$$
\sum_{x=1}^{n} x^3 = \frac{(n+1)_2}{2} + 3\frac{(n+1)_3}{3} + \frac{(n+1)_4}{4} = \frac{n(n+1)}{2} + (n+1)n(n-1) + \frac{(n+1)n(n-1)(n-2)}{4} = \frac{n^2(n+1)^2}{4},
$$

while row $k = 10$ of $\mathcal{S}$ (entries $1, 511, 9330, 34105, 42525, 22827, 5880, 750, 45, 1$) gives the degree-$11$ factored identity

$$
\sum_{x=1}^{n} x^{10} = \frac{1}{66} n(n + 1)(2n + 1)(n^2 + n - 1)(3n^6 + 9n^5 + 2n^4 - 11n^3 + 3n^2 + 10n - 5). \label{eq:fdiff-pow10}
$$

We will meet the Stirling II triangle again in {{< xref "ch:riordan" "full" >}} as the canonical exponential Riordan array $\mathcal{R}_{\text{exp}}(1, e^t - 1)$ and in {{< xref "ch:jordan" "full" >}} as the exact eigenvector factorization of Pascal's matrix.

## In Wolfram Language {#sec:fdiff-wl}

We verify the discrete integrating factor, Horner's evaluation scheme, forward differences of falling factorials and binomial coefficients, Stirling matrix inversion, and the power-sum theorem symbolically.

{{< marginnote >}}Checking {{< xref "thm:fdiff-linear" "full" >}} at $n = 3$: the discrete integrating-factor closed form agrees identically with three direct steps of the recurrence $y_{k+1} = p_k y_k + g_k$.{{< /marginnote >}}

```js
await show`Simplify[With[{y0 = Subscript[y, 0], pf = Function[k, Subscript[p, k]], gf = Function[k, Subscript[g, k]]}, Product[pf[k], {k, 0, 2}] y0 + Sum[Product[pf[k], {k, i + 1, 2}] gf[i], {i, 0, 2}] - Fold[Function[{acc, k}, pf[k] acc + gf[k]], y0, {0, 1, 2}]]]`
```

$$
y_3^{\text{closed}} - y_3^{\text{rec}} = 0
$$

{{< marginnote >}}Checking {{< xref "cor:fdiff-horner" "full" >}}: folding the linear step $y_i = x y_{i-1} + b_i$ across coefficients $(b_0, b_1, b_2, b_3)$ expands to the degree-$3$ polynomial $p(x) = \sum_{i=0}^3 b_i x^{3-i}$.{{< /marginnote >}}

```js
await show`Expand[Fold[Function[{acc, b}, acc x + b], Table[Subscript[b, i], {i, 0, 3}]]]`
```

$$
y_3(x) = x^3 b_0+x^2 b_1+x b_2+b_3
$$

{{< marginnote >}}Verifying the discrete derivative laws $\Delta(x)_n = n(x)_{n-1}$ and $\Delta\binom{x}{j+1} = \binom{x}{j}$ of {{< xref "prop:fdiff-hockey" "full" >}}, together with the negative falling factorial $(x)_{-3} = 1/(x+3)_3$.{{< /marginnote >}}

```js
await show`{DifferenceDelta[FactorialPower[x, n], x], FullSimplify[DifferenceDelta[Binomial[x, j + 1], x] - Binomial[x, j]], Factor[FactorialPower[x, -3]]}`
```

$$
\left\{\Delta(x)_n,\; \Delta\binom{x}{j+1} - \binom{x}{j},\; (x)_{-3}\right\} = \left\{n x^{(-1+n)},0,x^{(-3)}\right\}
$$

{{< marginnote >}}Constructing the $6 \times 6$ Stirling matrix of the second kind $\mathcal{S}_6 = \bigl(\left\{n \atop k\right\}\bigr)_{0 \le n, k \le 5}$.{{< /marginnote >}}

```js
const stirS2 = await show`Table[StirlingS2[n, k], {n, 0, 5}, {k, 0, 5}]`
```

$$
\mathcal{S}_6 = \left(
\begin{array}{cccccc}
 1 & 0 & 0 & 0 & 0 & 0 \\
 0 & 1 & 0 & 0 & 0 & 0 \\
 0 & 1 & 1 & 0 & 0 & 0 \\
 0 & 1 & 3 & 1 & 0 & 0 \\
 0 & 1 & 7 & 6 & 1 & 0 \\
 0 & 1 & 15 & 25 & 10 & 1 \\
\end{array}
\right)
$$

{{< marginnote >}}Checking {{< xref "thm:fdiff-stirling2" "full" >}} in matrix-vector form: multiplying $\mathcal{S}_6$ by the falling-factorial vector $\mathbf{f}_6(x) = ((x)_0, \dots, (x)_5)^\top$ recovers the monomial vector $\mathbf{p}_6(x) = (1, x, \dots, x^5)^\top$.{{< /marginnote >}}

```js
await show`Expand[${stirS2} . Table[FactorialPower[x, k], {k, 0, 5}]]`
```

$$
\begin{aligned}
\mathcal{S}_6\, \mathbf{f}_6(x) = {} & \left\{1,x,x+x^{(2)},x+3 x^{(2)}+x^{(3)},x+7 x^{(2)}+6 x^{(3)}+x^{(4)},x+ \right.
\\ &\qquad \left. 15 x^{(2)}+25 x^{(3)}+10 x^{(4)}+x^{(5)}\right\}
\end{aligned}
$$

{{< marginnote >}}Constructing the $6 \times 6$ signed Stirling matrix of the first kind $\mathfrak{s}_6 = \bigl(s(n, k)\bigr)_{0 \le n, k \le 5}$.{{< /marginnote >}}

```js
const stirS1 = await show`Table[StirlingS1[n, k], {n, 0, 5}, {k, 0, 5}]`
```

$$
\mathfrak{s}_6 = \left(
\begin{array}{cccccc}
 1 & 0 & 0 & 0 & 0 & 0 \\
 0 & 1 & 0 & 0 & 0 & 0 \\
 0 & -1 & 1 & 0 & 0 & 0 \\
 0 & 2 & -3 & 1 & 0 & 0 \\
 0 & -6 & 11 & -6 & 1 & 0 \\
 0 & 24 & -50 & 35 & -10 & 1 \\
\end{array}
\right)
$$

{{< marginnote >}}Verifying {{< xref "thm:fdiff-inversion" "full" >}}: the Stirling matrices of the second and signed first kinds are exact matrix inverses of one another.{{< /marginnote >}}

```js
await show`${stirS2} . ${stirS1}`
```

$$
\mathcal{S}_6 \mathfrak{s}_6 = \left(
\begin{array}{cccccc}
 1 & 0 & 0 & 0 & 0 & 0 \\
 0 & 1 & 0 & 0 & 0 & 0 \\
 0 & 0 & 1 & 0 & 0 & 0 \\
 0 & 0 & 0 & 1 & 0 & 0 \\
 0 & 0 & 0 & 0 & 1 & 0 \\
 0 & 0 & 0 & 0 & 0 & 1 \\
\end{array}
\right)
$$

{{< marginnote >}}Evaluating the power-sum formula {{< eqref "eq:fdiff-powersum-1n" >}} of {{< xref "thm:fdiff-powersum" "full" >}} for $k = 1, 2, 3$.{{< /marginnote >}}

```js
await show`Table[Factor[Sum[StirlingS2[k, i] FactorialPower[n + 1, i + 1]/(i + 1), {i, 1, k}]], {k, 1, 3}]`
```

$$
\begin{aligned}
\left\{\sum_{x=1}^{n} x,\; \sum_{x=1}^{n} x^2,\; \sum_{x=1}^{n} x^3\right\} = {} & \left\{\frac{1}{2} (1+n)^{(2)}, \right.
\\ &\qquad \left. \frac{1}{6} \left(3 (1+n)^{(2)}+2 (1+n)^{(3)}\right),\frac{1}{4} \left(2 (1+n)^{(2)}+4 (1+n)^{(3)}+(1+n)^{(4)}\right)\right\}
\end{aligned}
$$

{{< marginnote >}}Evaluating {{< eqref "eq:fdiff-pow10" >}} for $k = 10$ via row $10$ of $\mathcal{S}$ and verifying exact agreement with $\sum_{j=1}^{20} j^{10}$ at $n = 20$.{{< /marginnote >}}

```js
await show`With[{p10 = Factor[Sum[StirlingS2[10, i] FactorialPower[n + 1, i + 1]/(i + 1), {i, 1, 10}]]}, {p10, (p10 /. n -> 20) == Sum[j^10, {j, 1, 20}]}]`
```

$$
\begin{aligned}
\left\{\sum_{x=1}^{n} x^{10},\; \text{check}_{n=20}\right\} = {} & \left\{\frac{1}{66} \left(33 (1+n)^{(2)}+11242 (1+n)^{(3)}+153945 (1+n)^{(4)}+450186 (1+n)^{(5)}+467775 (1+n)^{(6)}+215226 (1+n)^{(7)}+48510 (1+n)^{(8)}+5500 (1+n)^{(9)}+297 (1+n)^{(10)}+6 (1+n)^{(11)}\right), \right.
\\ &\qquad \left. \text{True}\right\}
\end{aligned}
$$

## Beyond the Notebooks {#sec:fdiff-beyond}

**Umbral calculus and delta operators.** The pairing between the forward difference $\Delta$ and the falling factorials $(x)_n$ is the prototype of Gian-Carlo Rota's *finite operator calculus*: any shift-invariant operator $Q$ with $Q x \ne 0$ (a *delta operator*, such as $\frac{d}{dx}$, $\Delta$, or the backward difference $\nabla = I - E^{-1}$) determines a unique *basic polynomial sequence* $\{p_n(x)\}$ satisfying $Q p_n(x) = n p_{n-1}(x)$ and a binomial-type convolution $p_n(x + y) = \sum_{k=0}^n \binom{n}{k} p_k(x) p_{n-k}(y)$.{{< cite "graham1994,riordan2002" >}}

**Faulhaber's formula and Bernoulli numbers.** Expanding {{< eqref "eq:fdiff-powersum-1n" >}} into ordinary powers of $n$ yields Faulhaber's formula $\sum_{x=0}^{n-1} x^k = \frac{1}{k+1}\sum_{j=0}^k \binom{k+1}{j} B_j n^{k+1-j}$, whose coefficients are the Bernoulli numbers $B_j$. Remarkably, the same Bernoulli numbers will emerge uninvited in {{< xref "ch:riordan" "full" >}} inside the exponential production matrix of the strictly lower Pascal matrix $\bar{\mathcal{P}} = \mathcal{P} - I$.

## Exercises {#sec:fdiff-exercises}

{{< thm kind="exercise" label="ex:fdiff-s1" >}}
Prove by induction on $n \ge 0$ that the signed Stirling numbers of the first kind defined by {{< eqref "eq:fdiff-s1-rec" >}} satisfy $(x)_n = \sum_{i=0}^{n} s(n, i)\, x^i$.
{{< /thm >}}

{{< details summary="Solution" >}}
For $n = 0$, $(x)_0 = 1 = s(0, 0) x^0$. Assuming $(x)_n = \sum_{i=0}^{n} s(n, i)\, x^i$, multiply by $(x - n)$:

$$
(x)_{n+1} = (x - n)(x)_n = \sum_{i=0}^{n} s(n, i)\, x^{i+1} - n\sum_{i=0}^{n} s(n, i)\, x^i = \sum_{i=1}^{n+1} \bigl[s(n, i - 1) - n\, s(n, i)\bigr] x^i,
$$

using $s(n, n+1) = 0$ and $s(n, 0) = 0$ for $n \ge 1$ (and checking $n = 0$ directly: $(x)_1 = x = s(1,1)x$). By {{< eqref "eq:fdiff-s1-rec" >}}, the bracket equals $s(n + 1, i)$, completing the induction.
{{< /details >}}

{{< thm kind="exercise" label="ex:fdiff-negff" >}}
Verify that $\Delta(x)_{-m} = -m(x)_{-m-1}$ for every integer $m \ge 1$ and $x \notin \{-1, \dots, -m - 1\}$. Use the Fundamental Theorem of Finite Calculus to evaluate $\sum_{x=1}^{N-1} \frac{1}{x(x+1)(x+2)}$ in closed form and find its limit as $N \to \infty$.
{{< /thm >}}

{{< details summary="Solution" >}}
Using $(x)_{-m} = 1/(x + m)_m$,

$$
\Delta(x)_{-m} = \frac{1}{(x + m + 1)_m} - \frac{1}{(x + m)_m} = \frac{(x + 1) - (x + m + 1)}{(x + m + 1)_{m+1}} = -m(x)_{-m-1}.
$$

Hence $\Delta^{-1}(x)_{-m} = \frac{(x)_{-m+1}}{-m + 1} + w_x$ for $m \ge 2$. Recognizing $\frac{1}{x(x+1)(x+2)} = (x - 1)_{-3}$, we obtain

$$
\sum_{x=1}^{N-1} \frac{1}{x(x+1)(x+2)} = \left.\frac{(x - 1)_{-2}}{-2}\right|_{x=1}^{x=N} = -\frac{1}{2N(N+1)} + \frac{1}{2 \cdot 1 \cdot 2} = \frac{1}{4} - \frac{1}{2N(N+1)},
$$

which converges to $\frac{1}{4}$ as $N \to \infty$.
{{< /details >}}

{{< thm kind="exercise" label="ex:fdiff-amort" >}}
Apply {{< xref "thm:fdiff-linear" "full" >}} to solve the constant-coefficient affine recurrence $y_{n+1} = a y_n + b$ ($n \ge 0$, $a \notin \{0, 1\}$) with initial condition $y_0$, and verify what happens in the limit $a \to 1$.
{{< /thm >}}

{{< details summary="Solution" >}}
Setting $n_0 = 0$, $p_k = a$, and $g_i = b$ in {{< eqref "eq:fdiff-linsol" >}} gives

$$
y_n = a^n y_0 + b\sum_{i=0}^{n-1} a^{n-1-i} = a^n y_0 + b\,\frac{a^n - 1}{a - 1}.
$$

As $a \to 1$, $\frac{a^n - 1}{a - 1} = \sum_{j=0}^{n-1} a^j \to n$, smoothly recovering the arithmetic progression $y_n = y_0 + nb$.
{{< /details >}}
