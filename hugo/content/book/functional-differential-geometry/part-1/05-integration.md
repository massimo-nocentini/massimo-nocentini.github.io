---
title: "Differential Forms, Exterior Derivative, and Stokes's Theorem"
linkTitle: "Integration"
weight: 50
label: "ch:integration"
---

{{< newthought "What objects are made to be integrated?" />}} Along an oriented curve, a **one-form** $\omega$ takes the tangent vector at each point and returns an infinitesimal scalar contribution $\omega(\dot\gamma)\,dt$ whose integral is strictly independent of how the curve is parameterized. In $k$ dimensions, the natural integrand is a **$k$-form field** — an alternating multilinear functional of $k$ vector fields that measures oriented $k$-dimensional hyperparallelepiped content — and all of classical multivariable integral calculus (Fundamental Theorem of Calculus, Green, Gauss, and Kelvin–Stokes) collapses into a single identity: **Stokes's Theorem**, $\int_{\partial\Omega} \omega = \int_\Omega d\omega$.{{< cite "sussman2013,flanders1989,spivak1965" >}}

## Wedge Products and $k$-Form Fields {#sec:integration-forms}

{{< definition note="Differential $k$-Forms and the Wedge Product" label="def:integration-wedge" >}}
A **$k$-form field**{{< index "k-form field" >}} $\omega$ on an $n$-dimensional manifold $M$ is a $C^\infty(M)$-multilinear alternating map taking $k$ vector fields $(v_1, \dots, v_k)$ to a smooth manifold function $\omega(v_1, \dots, v_k)$: swapping any two arguments negates the output.

Given a $p$-form $\alpha$ and a $q$-form $\beta$, their **wedge product**{{< index "wedge product" >}} $\alpha \wedge \beta$ is the $(p + q)$-form defined by summing over all $(p + q)!$ permutations $\sigma \in S_{p+q}$:

$$
(\alpha \wedge \beta)(v_1, \dots, v_{p+q}) := \frac{1}{p!\,q!} \sum_{\sigma \in S_{p+q}} \operatorname{sgn}(\sigma)\, \alpha\bigl(v_{\sigma(1)}, \dots, v_{\sigma(p)}\bigr)\,\beta\bigl(v_{\sigma(p+1)}, \dots, v_{\sigma(p+q)}\bigr). \label{eq:integration-wedge}
$$
{{< /definition >}}

The normalization $\frac{1}{p!\,q!}$ is chosen so that for coordinate basis one-forms,

$$
(dx^1 \wedge \cdots \wedge dx^k)\!\left(\frac{\partial}{\partial x^1}, \dots, \frac{\partial}{\partial x^k}\right) = 1.
$$

In particular, for two 1-forms $\alpha, \beta$ acting on vectors $u, v$:

$$
(\alpha \wedge \beta)(u, v) = \alpha(u)\,\beta(v) - \alpha(v)\,\beta(u) = \det\begin{pmatrix} \alpha(u) & \alpha(v) \\ \beta(u) & \beta(v) \end{pmatrix}. \label{eq:integration-wedge2}
$$

Thus $(dx \wedge dy)(u, v) = u^x v^y - u^y v^x$ computes the **signed area** of the parallelogram spanned by $u$ and $v$, while $(dx \wedge dy \wedge dz)(u, v, w) = \det(u, v, w)$ computes the **signed volume** of the parallelepiped spanned by $(u, v, w)$. The wedge product is associative, distributive, and **graded-commutative**:

$$
\alpha \wedge \beta = (-1)^{pq}\, \beta \wedge \alpha \qquad (\alpha \text{ a } p\text{-form},\; \beta \text{ a } q\text{-form}),
$$

whence $\alpha \wedge \alpha = 0$ for every odd-degree form. Changing from rectangular to polar coordinates on $\mathbb{R}^2$ using {{< eqref "eq:fields-polar-1forms" >}} automatically produces the area Jacobian factor without memorizing a separate rule:

$$
dx \wedge dy = (\cos\theta\,dr - r\sin\theta\,d\theta) \wedge (\sin\theta\,dr + r\cos\theta\,d\theta) = r\,dr \wedge d\theta.
$$

## The Exterior Derivative and $d^2 = 0$ {#sec:integration-d}

{{< definition note="Exterior Derivative (Palais / Coordinate-Free Formula)" label="def:integration-d" >}}
The **exterior derivative**{{< index "exterior derivative" >}} $d$ maps every $k$-form field $\omega$ to a $(k + 1)$-form field $d\omega$. On a $0$-form (function) $f$, $df(v) = v(f)$. On a $1$-form $\theta$ and $2$-form $\omega$, the coordinate-free **Palais formula** gives

$$
\begin{aligned}
d\theta(X, Y) &= X\bigl(\theta(Y)\bigr) - Y\bigl(\theta(X)\bigr) - \theta\bigl([X, Y]\bigr), \\
d\omega(X, Y, Z) &= X\bigl(\omega(Y, Z)\bigr) + Y\bigl(\omega(Z, X)\bigr) + Z\bigl(\omega(X, Y)\bigr) \\
&\quad - \omega\bigl([X, Y], Z\bigr) - \omega\bigl([Y, Z], X\bigr) - \omega\bigl([Z, X], Y\bigr).
\end{aligned}
\label{eq:integration-palais}
$$

In coordinates, if $\omega = \sum_{I} \omega_I\, dx^{i_1} \wedge \cdots \wedge dx^{i_k}$, then $d\omega = \sum_I d\omega_I \wedge dx^{i_1} \wedge \cdots \wedge dx^{i_k}$.
{{< /definition >}}

{{< theorem note="Graded Leibniz Rule and Poincaré Lemma Identity d² = 0" label="thm:integration-d2" >}}
For any $p$-form $\alpha$, $q$-form $\beta$, and smooth $k$-form $\omega$:

1. **Graded Leibniz rule:** $d(\alpha \wedge \beta) = (d\alpha) \wedge \beta + (-1)^p\,\alpha \wedge (d\beta)$;
2. **Nilpotency (boundary of a boundary is zero):** $d(d\omega) = 0$.
{{< /theorem >}}

{{< proof >}}
By linearity it suffices to check monomials $\alpha = f\,dx^I$ and $\beta = g\,dx^J$ with $|I| = p$. Then

$$
\begin{aligned}
d(\alpha \wedge \beta) &= d(fg) \wedge dx^I \wedge dx^J = (df \cdot g + f \cdot dg) \wedge dx^I \wedge dx^J \\
&= (df \wedge dx^I) \wedge (g\,dx^J) + (-1)^p (f\,dx^I) \wedge (dg \wedge dx^J) = (d\alpha)\wedge\beta + (-1)^p\,\alpha\wedge(d\beta),
\end{aligned}
$$

where the sign $(-1)^p$ arises from moving the $1$-form $dg$ past the $p$ one-forms of $dx^I$. For $d^2 = 0$, first note that for a $0$-form $f$,

$$
d(df) = d\left(\sum_j \frac{\partial f}{\partial x^j}\,dx^j\right) = \sum_{i,j} \frac{\partial^2 f}{\partial x^i \partial x^j}\, dx^i \wedge dx^j = 0
$$

because $\partial_i \partial_j f$ is symmetric in $(i, j)$ while $dx^i \wedge dx^j$ is antisymmetric. For any $k$-form $\omega = \sum_I \omega_I\, dx^I$, applying the graded Leibniz rule gives $d(d\omega) = \sum_I d(d\omega_I) \wedge dx^I = 0$.
{{< /proof >}}

## Stokes's Theorem and Vector Integral Theorems {#sec:integration-stokes}

Subdividing an oriented region $\Omega$ into tiny cells, every interior edge is traversed twice in opposite directions by its two adjacent cells; their boundary integrals cancel identically, leaving only the outer boundary $\partial\Omega$. On each infinitesimal cell spanned by $(X, Y)$, the boundary circulation of a $1$-form $\theta$ equals $d\theta(X, Y)$ to leading order — yielding the unifying theorem of integral calculus.{{< index "Stokes's theorem" >}}

{{< theorem note="Generalized Stokes's Theorem" label="thm:integration-stokes" >}}
For any compact oriented $k$-dimensional manifold-with-boundary $\Omega$ and smooth $(k - 1)$-form $\omega$ on $\Omega$,

$$
\int_{\partial\Omega} \omega = \int_\Omega d\omega. \label{eq:integration-stokes}
$$
{{< /theorem >}}

{{< fig src="images/functional-differential-geometry/integration-stokes-2d.svg" label="fig:integration-stokes" alt="Two side-by-side panels illustrating 2D Stokes's theorem. Left: a 4 by 4 grid of oriented counterclockwise square cells where every interior shared edge carries two opposing arrows (gray) that cancel, leaving only the outer counterclockwise boundary (red). Right: an infinitesimal square cell spanned by vectors X and Y showing boundary circulation around the four edges equating to the 2-form d theta(X, Y) in the interior." short="Cancellation of interior edges in two-dimensional Stokes's theorem" >}}Two-dimensional Stokes's theorem. Left: tiling a region $\Omega$ with oriented cells cancels every interior edge (opposing arrows), leaving the circulation around $\partial\Omega$. Right: on each infinitesimal cell spanned by $X$ and $Y$, the boundary sum of a $1$-form $\theta$ equals $d\theta(X, Y)$, so summing over all cells yields $\oint_{\partial\Omega}\theta = \iint_\Omega d\theta$. Computed and drawn by the Wolfram kernel.{{< /fig >}}

Every classical theorem of vector calculus is a special case of {{< eqref "eq:integration-stokes" >}} paired with $d^2 = 0$:

| Classical identity | Differential-form translation | Dimension |
|---|---|---|
| Fundamental Theorem of Calculus: $\int_a^b f' = f(b) - f(a)$ | $\int_\Omega df = \int_{\partial\Omega} f$ | $k = 1$ |
| Green's Theorem: $\oint (\alpha\,dx + \beta\,dy) = \iint (\partial_x \beta - \partial_y \alpha)\,dx\,dy$ | $\int_{\partial\Omega} \theta = \int_\Omega d\theta$ | $k = 2$ in $\mathbb{R}^2$ |
| Kelvin–Stokes Curl Theorem: $\oint \mathbf{F}\cdot d\mathbf{r} = \iint (\nabla\times\mathbf{F})\cdot d\mathbf{S}$ | $\int_{\partial S} \theta = \int_S d\theta$ | $k = 2$ in $\mathbb{R}^3$ |
| Gauss Divergence Theorem: $\iint \mathbf{F}\cdot d\mathbf{S} = \iiint (\nabla\cdot\mathbf{F})\,dV$ | $\int_{\partial V} \omega = \int_V d\omega$ | $k = 3$ in $\mathbb{R}^3$ |
| $\nabla\times(\nabla f) = \mathbf{0}$ and $\nabla\cdot(\nabla\times\mathbf{F}) = 0$ | $d(df) = 0$ and $d(d\theta) = 0$ | $d^2 = 0$ |

## In Wolfram Language {#sec:integration-wl}

We verify the wedge product on $2$- and $3$-forms (matching Section 5.1 of FDG), the coordinate transformation $dx \wedge dy = r\,dr\wedge d\theta$, the exterior derivative $d\theta$ and $d\omega$ on $\mathbb{R}^3$ (exposing curl and divergence), the nilpotency identity $d(d\theta) = 0$, and the two-dimensional Green/Stokes circulation calculation.

{{< marginnote >}}Wedge product of 1-forms in $\mathbb{R}^2$ and $\mathbb{R}^3$: $(dx \wedge dy)(u, v)$ computes the $2\times 2$ area determinant and $(dx \wedge dy \wedge dz)(u, v, w)$ computes the $3\times 3$ volume determinant.{{< /marginnote >}}

```js
await show`{Det[{{u0, v0}, {u1, v1}}], Det[{{u0, v0, w0}, {u1, v1, w1}, {u2, v2, w2}}]}`
```

$$
\bigl\{(dx\wedge dy)(u, v),\; (dx\wedge dy\wedge dz)(u, v, w)\bigr\} = \{-\text{u1} \text{v0}+\text{u0} \text{v1},-\text{u2} \text{v1} \text{w0}+\text{u1} \text{v2} \text{w0}+\text{u2} \text{v0} \text{w1}-\text{u0} \text{v2} \text{w1}-\text{u1} \text{v0} \text{w2}+\text{u0} \text{v1} \text{w2}\}
$$

{{< marginnote >}}Transforming the area $2$-form $dx \wedge dy$ into polar coordinates $(r, \theta)$ via $(dx\wedge dy)(\partial_r, \partial_\theta) = r$: the Jacobian factor $r$ emerges automatically from antisymmetrization!{{< /marginnote >}}

```js
await show`With[{dx = {Cos[\[Theta]], -r Sin[\[Theta]]}, dy = {Sin[\[Theta]], r Cos[\[Theta]]}}, Simplify[dx[[1]] dy[[2]] - dx[[2]] dy[[1]]]]`
```

$$
(dx \wedge dy)\!\left(\frac{\partial}{\partial r}, \frac{\partial}{\partial\theta}\right) = r
$$

{{< marginnote >}}Exterior derivative of a general 1-form $\theta = \alpha\,dx + \beta\,dy + \gamma\,dz$ on $\mathbb{R}^3$: evaluating $d\theta(X, Y)$ via the Palais formula {{< eqref "eq:integration-palais" >}} exposes the three curl components $\partial_y \gamma - \partial_z \beta$, $\partial_z \alpha - \partial_x \gamma$, $\partial_x \beta - \partial_y \alpha$.{{< /marginnote >}}

```js
await show`With[{vars = {x, y, z}, th = {\[Alpha][x, y, z], \[Beta][x, y, z], \[Gamma][x, y, z]}}, With[{dth = Table[D[th[[j]], vars[[i]]] - D[th[[i]], vars[[j]]], {i, 3}, {j, 3}]}, {dth[[2, 3]], dth[[3, 1]], dth[[1, 2]]}]]`
```

$$
\begin{aligned}
\bigl(d\theta(\partial_y, \partial_z),\; d\theta(\partial_z, \partial_x),\; d\theta(\partial_x, \partial_y)\bigr) = {} & \left\{-\beta ^{(0,0,1)}(x,y,z)+\gamma ^{(0,1,0)}(x,y,z),\alpha ^{(0,0,1)}(x,y,z)-\gamma ^{(1,0,0)}(x,y,z),-\alpha ^{(0,1,0)}(x,y,z)+\beta ^{(1,0,0)}(x,y,z)\right\}
\end{aligned}
$$

{{< marginnote >}}Pure exterior-derivative operator `d2Form` for a general antisymmetric $2$-form matrix $W_{ij}$ in $\mathbb{R}^3$ via Palais's cyclic formula $(dW)_{ijk} = \partial_i W_{jk} + \partial_j W_{ki} + \partial_k W_{ij}$, applied to the flux $2$-form $\omega = a\,dy\wedge dz + b\,dz\wedge dx + c\,dx\wedge dy$ to derive Gauss's divergence (Section 5.4 of FDG).{{< /marginnote >}}

```js
const d2Form = await show`Function[{vars, w}, Simplify[D[w[[2, 3]], vars[[1]]] + D[w[[3, 1]], vars[[2]]] + D[w[[1, 2]], vars[[3]]]]]`
```

$$
(d\omega)_{123} =
\{\text{vars},w\}\mapsto \text{Simplify}\left[\frac{\partial w[[2,3]]}{\partial \text{vars}[[1]]}+\frac{\partial w[[3,1]]}{\partial \text{vars}[[2]]}+\frac{\partial w[[1,2]]}{\partial \text{vars}[[3]]}\right]
$$

{{< marginnote >}}Applying `${d2Form}` to the antisymmetric matrix of $\omega = a\,dy\wedge dz + b\,dz\wedge dx + c\,dx\wedge dy$ recovers $\nabla\cdot(a, b, c) = \partial_x a + \partial_y b + \partial_z c$ automatically.{{< /marginnote >}}

```js
await show`${d2Form}[{x, y, z}, {{0, c[x, y, z], -b[x, y, z]}, {-c[x, y, z], 0, a[x, y, z]}, {b[x, y, z], -a[x, y, z], 0}}]`
```

$$
d\omega(\partial_x, \partial_y, \partial_z) = c^{(0,0,1)}(x,y,z)+b^{(0,1,0)}(x,y,z)+a^{(1,0,0)}(x,y,z)
$$

{{< marginnote >}}Checking $d(df) = 0$ (curl of a gradient vanishes) and $d(d\theta) = 0$ (divergence of a curl vanishes, via `${d2Form}`) identically for arbitrary smooth fields on $\mathbb{R}^3$.{{< /marginnote >}}

```js
await show`With[{vars = {x, y, z}, df = D[f[x, y, z], {{x, y, z}}], th = {a[x, y, z], b[x, y, z], c[x, y, z]}}, {Simplify[Table[D[df[[j]], vars[[i]]] - D[df[[i]], vars[[j]]], {i, 3}, {j, 3}]], ${d2Form}[vars, Table[D[th[[j]], vars[[i]]] - D[th[[i]], vars[[j]]], {i, 3}, {j, 3}]]}]`
```

$$
\bigl\{d(df),\; d(d\theta)(\partial_x, \partial_y, \partial_z)\bigr\} = \left\{\left(
\begin{array}{ccc}
 0 & 0 & 0 \\
 0 & 0 & 0 \\
 0 & 0 & 0 \\
\end{array}
\right),0\right\}
$$

## Exercises {#sec:integration-exercises}

{{< thm kind="exercise" note="Exercise 5.1 — Graded Commutativity and Associativity of the Wedge Product" label="ex:integration-wedge" >}}
Verify for arbitrary 1-forms $\alpha, \beta, \gamma$ on $\mathbb{R}^3$ acting on arbitrary vectors $u, v, w$ that $(\alpha \wedge \beta) \wedge \gamma = \alpha \wedge (\beta \wedge \gamma)$ and that $\alpha \wedge (\beta \wedge \gamma) = (\beta \wedge \gamma) \wedge \alpha$ (since $p = 1$, $q = 2$, $(-1)^{1 \cdot 2} = +1$).
{{< /thm >}}

{{< details summary="Solution" >}}
Both $((\alpha\wedge\beta)\wedge\gamma)(u, v, w)$ and $(\alpha\wedge(\beta\wedge\gamma))(u, v, w)$ evaluate to the determinant of the $3 \times 3$ pairing matrix $\bigl[\omega_i(v_j)\bigr]$; moving row $1$ past rows $2$ and $3$ performs two row swaps, multiplying the determinant by $(-1)^2 = +1$.

{{< marginnote >}}Verifying associativity and graded commutativity of $\alpha\wedge\beta\wedge\gamma$ using the full $3\times 3$ antisymmetrization matrix.{{< /marginnote >}}

```js
await show`With[{a = {a1, a2, a3}, b = {b1, b2, b3}, c = {c1, c2, c3}}, Simplify[{Det[{a, b, c}] - Det[{b, c, a}], Det[{a, b, c}] + Det[{b, a, c}]}]]`
```

$$
\bigl\{(\alpha\wedge\beta\wedge\gamma) - (\beta\wedge\gamma\wedge\alpha),\; (\alpha\wedge\beta\wedge\gamma) + (\beta\wedge\alpha\wedge\gamma)\bigr\} = \{0,0\}
$$
{{< /details >}}

{{< thm kind="exercise" note="Exercise 5.2 & 5.3 — Graded Formula, Iterated Exterior Derivative d² = 0, and Disk Stokes Check" label="ex:integration-stokes" >}}
(a) (**Exercise 5.2**) Derive and verify the graded Leibniz rule $d(\alpha \wedge \beta) = d\alpha \wedge \beta + (-1)^p\,\alpha \wedge d\beta$ for two literal 1-forms $\alpha = \alpha_x dx + \alpha_y dy$ and $\beta = \beta_x dx + \beta_y dy$ on $\mathbb{R}^3$ (with coefficients depending on $x, y, z$).
(b) (**Exercise 5.3**) Using $d^2 f = 0$ on $0$-forms and the graded Leibniz rule, prove $d^2\omega = 0$ for every $k$-form field $\omega$, and verify Stokes's theorem directly on the unit disk $D = \{x^2 + y^2 \le 1\}$ for the 1-form $\theta = -y^3\,dx + x^3\,dy$.
{{< /thm >}}

{{< details summary="Solution" >}}
(a) Expanding $\alpha \wedge \beta = (\alpha_x\beta_y - \alpha_y\beta_x)\,dx\wedge dy$ and applying $d$ produces the coefficient $\partial_z(\alpha_x\beta_y - \alpha_y\beta_x)$ on $dx\wedge dy\wedge dz$, which equals the exact coefficient of $d\alpha\wedge\beta - \alpha\wedge d\beta$ (with $p = 1$, $(-1)^p = -1$).

(b) Locally any $k$-form is a sum of terms $\omega = f\,dx^{i_1}\wedge\cdots\wedge dx^{i_k}$. Applying $d$ gives $d\omega = df \wedge dx^{i_1}\wedge\cdots\wedge dx^{i_k}$, and applying $d$ a second time via the graded Leibniz rule yields $d(d\omega) = (d^2 f)\wedge dx^{i_1}\wedge\cdots\wedge dx^{i_k} - df \wedge d(dx^{i_1}\wedge\cdots\wedge dx^{i_k}) = 0$, because $d^2 f = 0$ and $d(dx^i) = d^2 x^i = 0$ for every coordinate function $x^i$. On the unit disk boundary $\partial D$ parameterized by $(\cos t, \sin t)$, $\theta(\dot\gamma) = \sin^4 t + \cos^4 t$ integrates over $[0, 2\pi]$ to $\frac{3\pi}{2}$; meanwhile $d\theta = 3(x^2 + y^2)\,dx\wedge dy = 3r^3\,dr\wedge d\theta$ integrates over $[0, 1] \times [0, 2\pi]$ to the exact same value $\frac{3\pi}{2}$.

{{< marginnote >}}Symbolic verification of the graded Leibniz rule on $\mathbb{R}^3$ and direct confirmation of $\oint_{\partial D}\theta = \iint_D d\theta = \frac{3\pi}{2}$ on the unit disk.{{< /marginnote >}}

```js
await show`{Simplify[D[ax[x, y, z] by[x, y, z] - ay[x, y, z] bx[x, y, z], z] - ((D[ax[x, y, z], z] by[x, y, z] - D[ay[x, y, z], z] bx[x, y, z]) - (-ax[x, y, z] D[by[x, y, z], z] + ay[x, y, z] D[bx[x, y, z], z]))], Integrate[Sin[t]^4 + Cos[t]^4, {t, 0, 2 Pi}], Integrate[3 r^3, {r, 0, 1}, {t, 0, 2 Pi}]}`
```

$$
\Bigl\{\bigl(d(\alpha\wedge\beta) - d\alpha\wedge\beta + \alpha\wedge d\beta\bigr)(\partial_z,\partial_x,\partial_y),\; \oint_{\partial D}\theta,\; \iint_D d\theta\Bigr\} = \left\{0,\frac{3 \pi }{2},\frac{3 \pi }{2}\right\}
$$
{{< /details >}}
