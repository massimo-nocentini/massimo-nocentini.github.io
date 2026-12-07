---
title: "Mathematical Toolkit"
linkTitle: "Toolkit"
matter: appendix
weight: 400
label: "app:toolkit"
---

{{< newthought "Five analytical engines" />}} power every proof in Bellman's *Dynamic Programming*: **contraction inequalities** (Caccioppoli–Banach and Bellman's max-difference lemma), **convexity and Legendre–Fenchel duality** (partial maximization, the envelope theorem, and quasilinearization), the **renewal integral equation** (Laplace transforms and Liouville–Neumann series), the **Bellman–Gronwall inequality and Metzler positivity**, and **Brouwer's fixed-point theorem with Perron–Frobenius positivity**.{{< cite "bellman1957" >}} This appendix gathers their exact statements, short proofs, and symbolic Wolfram checks.

## Contraction and Bellman's Quasi-Linear Inequality {#sec:toolkit-contraction}

Let $(X, d)$ be a complete metric space. A map $T: X \to X$ is a **contraction** of modulus $\beta \in [0, 1)$ if $d(Tx, Ty) \le \beta\,d(x, y)$ for all $x, y \in X$; by the **Caccioppoli–Banach fixed-point theorem**, $T$ has a unique fixed point $x^*$, and every iterate sequence $x_{n+1} = T x_n$ satisfies $d(x_n, x^*) \le \frac{\beta^n}{1 - \beta} d(x_1, x_0)$.

In dynamic programming, Bellman's equations are built from pointwise suprema or minimax values over families of linear operators. Their contractive property rests on two elementary inequalities (Ch. IV, Lemma 1; Ch. X, Lemma 1):

$$
\Bigl\lvert \sup_{q \in S} a(q) - \sup_{q \in S} b(q) \Bigr\rvert \le \sup_{q \in S} \lvert a(q) - b(q)\rvert, \qquad
\bigl\lvert \operatorname{val}(\mathbf{A}) - \operatorname{val}(\mathbf{B}) \bigr\rvert \le \max_{i, j} \lvert a_{ij} - b_{ij}\rvert. \label{eq:toolkit-sup}
$$

Together they explain why Bellman's **Type One** equations contract via the state ($\lVert T(p, q)\rVert \le a\lVert p\rVert$) and **Type Two** equations contract via the discount factor ($\lvert h(p, q)\rvert \le a < 1$), without ever requiring regularity of the maximizing policy $q(p)$.

{{< marginnote >}}Closed-form geometric error bound for a Type-Two contraction $x_{n+1} = a x_n + b$ ($\lvert a\rvert < 1$) versus its perturbed counterpart $y_{n+1} = a y_n + (b + \delta)$: the fixed-point shift is exactly $\delta/(1 - a)$, matching Bellman's stability Theorem 4 (Ch. IV, §6).{{< /marginnote >}}

```js
await show`Limit[Simplify[RSolveValue[{y[n + 1] == a y[n] + b + \[Delta], y[0] == y0}, y[n], n] - RSolveValue[{x[n + 1] == a x[n] + b, x[0] == x0}, x[n], n]], n -> Infinity, Assumptions -> 0 < a < 1]`
```

$$
-\frac{\delta }{-1+a}
$$

## Convexity, Partial Maximization, and Legendre–Fenchel Duality {#sec:toolkit-convex}

Three convex-analytic pillars recur throughout Bellman (1957):

1. **Extreme-point principle (Ch. I, §12):** A convex function on a compact convex interval $[0, x]$ attains its maximum at an endpoint $0$ or $x$ (giving bang-bang optimal policies).
2. **Partial maximization preserves concavity (Ch. I, Lemma 1):** If $G(x, y)$ is jointly concave on a convex set $\Gamma = \{(x, y) : y \in R(x)\}$, then $f(x) = \max_{y \in R(x)} G(x, y)$ is concave in $x$.
3. **Legendre–Fenchel conjugacy (Ch. XI, §8):** Every closed proper convex function $\varphi: \mathbb{R} \to \mathbb{R}$ is the pointwise supremum of its supporting affine tangents, $\varphi(v) = \sup_w [wv - \varphi^*(w)]$ where $\varphi^*(w) = \sup_v [wv - \varphi(v)]$. For $\varphi(v) = v^2$, $\varphi^*(w) = w^2/4$ (or in Bellman's normalization, $v^2 = \max_w [2wv - w^2]$), which turns the nonlinear Riccati ODE into a linear minimization over policies!

{{< marginnote >}}Legendre–Fenchel biconjugate of $\varphi(v) = \frac{1}{2} a v^2$ ($a > 0$): taking the supremum twice recovers $\varphi(v)$ identically.{{< /marginnote >}}

```js
await show`With[{phiStar = Function[w, FullSimplify[MaxValue[w v - a v^2/2, v], a > 0 && Element[w, Reals]]]}, FullSimplify[MaxValue[w v - phiStar[w], w], a > 0 && Element[v, Reals]]]`
```

$$
\begin{cases}
 \frac{a v^2}{2} & v\neq 0 \\
 0 & \text{True}
\end{cases}
$$

## The Renewal Integral Equation {#sec:toolkit-renewal}

In the Appendix to Chapter V (pp. 177–178), Bellman isolates the Volterra convolution equation

$$
u(x) = f(x) + \int_0^x u(x - s)\,\phi(s)\,ds \qquad (x \ge 0). \label{eq:toolkit-renewal}
$$

{{< theorem note="Existence, Uniqueness, and Positivity of the Renewal Equation (Ch. V, Theorem 9)" label="thm:toolkit-renewal" >}}
If $f$ is bounded on every $[0, x_0]$ and $\int_0^\infty \lvert\phi(s)\rvert\,ds < 1$, then {{< eqref "eq:toolkit-renewal" >}} has a unique solution $u$ bounded on every $[0, x_0]$, given by the uniformly convergent Liouville–Neumann series $u_0 = f$, $u_{n+1}(x) = f(x) + \int_0^x u_n(x - s)\phi(s)\,ds$. Whenever $f \ge 0$ and $\phi \ge 0$, every term is nonnegative, so $u(x) \ge 0$. Formally, the Laplace transform solves {{< eqref "eq:toolkit-renewal" >}} algebraically via

$$
\hat u(t) = \frac{\hat f(t)}{1 - \hat\phi(t)}, \qquad \hat g(t) := \int_0^\infty e^{-tx} g(x)\,dx. \label{eq:toolkit-laplace}
$$
{{< /theorem >}}

{{< marginnote >}}Solving the discounted renewal equation $u(x) = 1 + a\int_0^x u(x - s)\lambda e^{-\lambda s}\,ds$ via the Laplace transform {{< eqref "eq:toolkit-laplace" >}} and verifying directly that the closed-form solution satisfies {{< eqref "eq:toolkit-renewal" >}} identically!{{< /marginnote >}}

```js
await show`With[{uSol = Simplify[InverseLaplaceTransform[LaplaceTransform[1, x, t]/(1 - a LaplaceTransform[\[Lambda] Exp[-\[Lambda] s], s, t]), t, x]]}, {uSol, Simplify[uSol - (1 + a Integrate[(uSol /. x -> x - s) \[Lambda] Exp[-\[Lambda] s], {s, 0, x}])]}]`
```

$$
\left\{\frac{-1+a e^{(-1+a) x \lambda }}{-1+a},0\right\}
$$

## Bellman–Gronwall Inequality and Positive (Metzler) Systems {#sec:toolkit-gronwall}

{{< lemma note="Bellman–Gronwall Inequality (Ch. XI, §5, eqs. 5.13–5.16)" label="lem:toolkit-gronwall" >}}
Let $u(t), f(t) \ge 0$ be continuous on $[0, T]$ and $a \ge 0$. If $u(t) \le a + \int_0^t f(s)u(s)\,ds$ for all $t \in [0, T]$, then

$$
u(t) \le a\exp\Bigl(\int_0^t f(s)\,ds\Bigr). \label{eq:toolkit-gronwall}
$$
{{< /lemma >}}

{{< proof >}}
For any $a > 0$, put $U(t) = a + \int_0^t f(s)u(s)\,ds > 0$. Then $U'(t) = f(t)u(t) \le f(t)U(t)$, so $\frac{d}{dt}\ln U(t) \le f(t)$; integrating from $0$ to $t$ gives $u(t) \le U(t) \le a\exp(\int_0^t f(s)\,ds)$. For $a = 0$, let $a \downarrow 0$ to obtain $u(t) \equiv 0$.
{{< /proof >}}

For linear ODE systems $\dot y = \mathbf{A}(t) y + f(t)$, $y(0) = 0$ (Ch. XI, §9), the variation-of-constants solution $y(t) = \int_0^t \mathbf{Y}(t)\mathbf{Y}^{-1}(s)f(s)\,ds$ preserves nonnegativity ($f \ge 0 \implies y \ge 0$) whenever $\mathbf{A}$ is a **Metzler matrix** ($a_{ij}(t) \ge 0$ for all $i \ne j$): choosing $\mu > 0$ large enough that $\mathbf{A} + \mu\mathbf{I} \ge 0$ componentwise gives $e^{\mathbf{A}t} = e^{-\mu t} e^{(\mathbf{A} + \mu\mathbf{I})t} \ge 0$!

{{< marginnote >}}Metzler positivity check: for a general $2 \times 2$ matrix with nonnegative off-diagonal entries $b, c > 0$ and arbitrary diagonal entries $d_1, d_2$, every entry of $e^{t\mathbf{A}}$ is strictly positive for $t > 0$ (checked at $d_1 = -3, d_2 = -1, b = 1, c = 2$).{{< /marginnote >}}

```js
await show`With[{E = MatrixExp[t {{-3, 1}, {2, -1}}]}, {Simplify[E], FullSimplify[And @@ Flatten[Map[# > 0 &, E, {2}]], t > 0]}]`
```

$$
\left\{\left(
\begin{array}{cc}
 \frac{1}{6} e^{-\left(\left(2+\sqrt{3}\right) t\right)} \left(3+\sqrt{3}-\left(-3+\sqrt{3}\right) e^{2 \sqrt{3} t}\right) & \frac{e^{-\left(\left(2+\sqrt{3}\right) t\right)} \left(-1+e^{2 \sqrt{3} t}\right)}{2 \sqrt{3}} \\
 \frac{e^{-\left(\left(2+\sqrt{3}\right) t\right)} \left(-1+e^{2 \sqrt{3} t}\right)}{\sqrt{3}} & \frac{1}{6} e^{-\left(\left(2+\sqrt{3}\right) t\right)} \left(3-\sqrt{3}+\left(3+\sqrt{3}\right) e^{2 \sqrt{3} t}\right) \\
\end{array}
\right),\text{True}\right\}
$$

## Brouwer's Fixed-Point Theorem and Perron–Frobenius Positivity {#sec:toolkit-pf}

Chapter XI's nonlinear eigenvalue theorem ({{< xref "thm:mdp-pf" "full" >}}) combines two topological–algebraic tools:

- **Brouwer's Fixed-Point Theorem:** Every continuous map $F: \Delta_{N-1} \to \Delta_{N-1}$ of the compact convex $(N - 1)$-simplex into itself has at least one fixed point $y = F(y)$.
- **Perron–Frobenius Theorem:** Every entrywise strictly positive matrix $\mathbf{A} > 0$ has a unique simple positive eigenvalue $\rho(\mathbf{A}) > 0$ strictly larger in modulus than all other eigenvalues, with a unique positive eigenvector $y > 0$ (up to scaling). Moreover, if $\mathbf{A} z \ge \mu z$ for some $z > 0$, then $\rho(\mathbf{A}) \ge \mu$.

{{< marginnote >}}Perron–Frobenius check on a strictly positive $2 \times 2$ matrix $\begin{pmatrix}a & b \\ c & d\end{pmatrix}$ ($a, b, c, d > 0$): the dominant eigenvalue $\rho = \frac{a + d + \sqrt{(a - d)^2 + 4bc}}{2}$ strictly exceeds the magnitude of the second eigenvalue and has a strictly positive eigenvector.{{< /marginnote >}}

```js
await show`With[{M = {{a, b}, {c, d}}}, With[{es = Eigenvalues[M]}, {es, Resolve[ForAll[{a, b, c, d}, a > 0 && b > 0 && c > 0 && d > 0, es[[2]] > Abs[es[[1]]] && (es[[2]] - a)/b > 0]]}]]`
```

$$
\begin{aligned}
\left\{\left\{\frac{1}{2} \left(a+d-\sqrt{a^2+4 b c-2 a d+d^2}\right),\right.\right.
\\ &\qquad \left.\left.\frac{1}{2} \left(a+d+\sqrt{a^2+4 b c-2 a d+d^2}\right)\right\},\text{True}\right\}
\end{aligned}
$$
