---
title: "Vector Fields, Integral Curves, and One-Form Fields"
linkTitle: "Vector & One-Form Fields"
weight: 30
label: "ch:fields"
---

{{< newthought "In Euclidean geometry" />}} one draws a vector as a little arrow connecting two points, but on a curved manifold a vector cannot stretch from one point to another — two distinct points live in different tangent spaces, and subtraction of points is undefined. Sussman and Wisdom therefore adopt the intrinsic, coordinate-free view of modern differential geometry:{{< cite "sussman2013,spivak1970" >}} a **vector field** is a linear **directional-derivative operator** acting on manifold functions, and a **one-form field** is its dual linear functional acting on vector fields.

## Vector Fields as Derivations {#sec:fields-vectors}

{{< definition note="Vector Field (Derivation on Manifold Functions)" label="def:fields-vector" >}}
A **vector field**{{< index "vector field" >}} $v$ on a manifold $M$ is an operator mapping each smooth manifold function $f : M \to \mathbb{R}$ to a smooth manifold function $v(f) : M \to \mathbb{R}$ that satisfies:

1. **$\mathbb{R}$-linearity:** $v(af + bg) = a\,v(f) + b\,v(g)$ for constants $a, b \in \mathbb{R}$;
2. **Leibniz (product) rule:** $v(fg) = f\,v(g) + g\,v(f)$;
3. **Chain rule:** $v(F \circ f) = (DF \circ f)\, v(f)$ for any smooth $F : \mathbb{R} \to \mathbb{R}$.

Given a chart $\chi$ with coordinate tuple $x = \chi(m)$ and component functions $b^i(x)$, the vector field built by `components->vector-field` acts on $f$ via

$$
v(f)(m) = D(f \circ \chi^{-1})\bigl(\chi(m)\bigr)\, b\bigl(\chi(m)\bigr) = \sum_{i=1}^n b^i\bigl(\chi(m)\bigr)\,\partial_i (f \circ \chi^{-1})\bigl(\chi(m)\bigr). \label{eq:fields-vf-comp}
$$
{{< /definition >}}

Because manifold functions can vanish at isolated points, they form a ring rather than a field; hence vector fields form a **module** over $C^\infty(M)$ under $(u + v)(f) = u(f) + v(f)$ and $(\alpha u)(f) = \alpha \cdot u(f)$.

Choosing $b$ to be the constant $i$-th unit tuple $u_i$ produces the **coordinate-basis vector field**{{< index "coordinate-basis vector field" >}}

$$
\frac{\partial}{\partial x^i}(f)(m) := \partial_i (f \circ \chi^{-1})\bigl(\chi(m)\bigr).
$$

Crucially, $\partial/\partial x^i$ is a genuine geometric operator on $M$, independent of whichever chart is used to specify $m$ or $f$. On $\mathbb{R}^2$, applying the polar basis fields $\partial/\partial r$ and $\partial/\partial\theta$ to any function $f_{\text{rect}}(x, y)$ expressed in rectangular coordinates yields

$$
\frac{\partial}{\partial r} = \cos\theta\,\frac{\partial}{\partial x} + \sin\theta\,\frac{\partial}{\partial y} = \frac{x}{r}\frac{\partial}{\partial x} + \frac{y}{r}\frac{\partial}{\partial y}, \qquad \frac{\partial}{\partial \theta} = -y\frac{\partial}{\partial x} + x\frac{\partial}{\partial y}. \label{eq:fields-polar-basis}
$$

In particular, the **circular vector field**{{< index "circular vector field" >}} $v_{\text{circ}} := x\frac{\partial}{\partial y} - y\frac{\partial}{\partial x}$ is *identically equal* to the polar coordinate basis vector $\frac{\partial}{\partial\theta}$ everywhere on $\mathbb{R}^2 \setminus \{0\}$.

## Integral Curves and the Evolution Operator {#sec:fields-integral}

An **integral curve**{{< index "integral curve" >}} of a vector field $v$ starting at $m \in M$ is a smooth curve $\gamma^v_m : I \to M$ with $\gamma^v_m(0) = m$ whose velocity matches $v$ at every point along the curve:

$$
D(f \circ \gamma^v_m)(t) = v(f)\bigl(\gamma^v_m(t)\bigr) \qquad \text{for every smooth } f : M \to \mathbb{R}. \label{eq:fields-integral}
$$

Iterating {{< eqref "eq:fields-integral" >}} shows $D^k(f \circ \gamma^v_m)(0) = (v^k f)(m)$, so for real-analytic data the Taylor expansion along the flow $\varphi^v_{\Delta t}(m) := \gamma^v_m(\Delta t)$ takes the exponential operator form

$$
\bigl(E_{\Delta t, v} f\bigr)(m) := f\bigl(\varphi^v_{\Delta t}(m)\bigr) = \bigl(e^{\Delta t\, v} f\bigr)(m) = \sum_{k=0}^{\infty} \frac{(\Delta t)^k}{k!}\,(v^k f)(m). \label{eq:fields-evolution}
$$

{{< proposition note="Circular Flow via Exponential Evolution" label="prop:fields-circ-flow" >}}
For the circular vector field $v_{\text{circ}} = x\frac{\partial}{\partial y} - y\frac{\partial}{\partial x}$ on $\mathbb{R}^2$, the evolution operator $e^{t\,v_{\text{circ}}}$ applied to the coordinate functions $(x, y)$ at $(x_0, y_0)$ sums to the exact planar rotation

$$
\bigl(e^{t\,v_{\text{circ}}} x,\; e^{t\,v_{\text{circ}}} y\bigr)(x_0, y_0) = \bigl(x_0\cos t - y_0\sin t,\; x_0\sin t + y_0\cos t\bigr). \label{eq:fields-rot}
$$
{{< /proposition >}}

{{< proof >}}
Since $v_{\text{circ}}(x) = -y$ and $v_{\text{circ}}(y) = x$, we have $v_{\text{circ}}^2(x) = -x$, $v_{\text{circ}}^2(y) = -y$, and by induction $v_{\text{circ}}^{2k}(x) = (-1)^k x$, $v_{\text{circ}}^{2k+1}(x) = (-1)^{k+1} y$. Substituting into {{< eqref "eq:fields-evolution" >}} separates even and odd powers directly into the Maclaurin series of $\cos t$ and $\sin t$.
{{< /proof >}}

{{< fig src="images/functional-differential-geometry/fields-circular-flow.svg" label="fig:fields-circular" alt="Two side-by-side panels illustrating integral curves of the circular vector field x d/dy - y d/dx. Left: vector field arrows on the xy-plane with concentric circular integral curves. Right: the exact circular arc (cos t, sin t) from (1, 0) in black compared with the order-2, order-4, and order-6 truncated Taylor evolution operators E_{t,v} drifting away at large angle t." short="Circular vector field and truncated exponential evolution operators" >}}Vector fields and integral curves. Left: the circular vector field $v_{\text{circ}} = x\partial_y - y\partial_x = \partial_\theta$ and its circular integral curves on $\mathbb{R}^2$. Right: starting at $(1, 0)$, the order-$2$, order-$4$, and order-$6$ truncations of the evolution series $e^{t\,v_{\text{circ}}}(x, y)$ hug the unit circle $(\cos t, \sin t)$ (black) over progressively larger angles before peeling away. Computed and drawn by the Wolfram kernel.{{< /fig >}}

## One-Form Fields and Duality {#sec:fields-oneforms}

{{< definition note="One-Form Field and Exterior Derivative of a Function" label="def:fields-oneform" >}}
A **one-form field**{{< index "one-form field" >}} $\omega$ on $M$ is a $C^\infty(M)$-linear map sending each vector field $v$ to a smooth manifold function $\omega(v) : M \to \mathbb{R}$:

$$
\omega(u + v) = \omega(u) + \omega(v), \qquad \omega(\alpha v) = \alpha\,\omega(v) \qquad \bigl(\alpha \in C^\infty(M)\bigr).
$$

Every smooth function $f : M \to \mathbb{R}$ induces its **differential**{{< index "differential of a function" >}} (exterior derivative) $df$, the one-form field defined coordinate-independently by

$$
df(v) := v(f). \label{eq:fields-df}
$$
{{< /definition >}}

Applying {{< eqref "eq:fields-df" >}} to the coordinate functions $x^i = \chi^i$ yields the **coordinate-basis one-form fields**{{< index "coordinate-basis one-form field" >}} $dx^i$, which are exact duals of the coordinate-basis vector fields:

$$
dx^i\!\left(\frac{\partial}{\partial x^j}\right) = \frac{\partial x^i}{\partial x^j} = \delta^i_j. \label{eq:fields-duality}
$$

Consequently, any one-form $\omega$ expands as $\omega = \sum_i \omega(\partial/\partial x^i)\,dx^i$, any vector field $v$ expands as $v = \sum_i dx^i(v)\,\partial/\partial x^i$, and the differential of $f$ expands in coordinates as $df = \sum_i \frac{\partial f}{\partial x^i}\,dx^i$. On $\mathbb{R}^2$, evaluating the polar 1-forms $dr$ and $d\theta$ on rectangular basis vectors yields

$$
dr = \frac{x}{r}\,dx + \frac{y}{r}\,dy, \qquad d\theta = -\frac{y}{r^2}\,dx + \frac{x}{r^2}\,dy, \label{eq:fields-polar-1forms}
$$

so $dr(v_{\text{circ}}) = 0$ and $d\theta(v_{\text{circ}}) = 1$, confirming from the dual side that $v_{\text{circ}} = \partial/\partial\theta$.

## In Wolfram Language {#sec:fields-wl}

We represent a vector field on a coordinate patch as a pure derivation operator `Function[f, ...]` (acting on expressions in the chart coordinates) and verify the Leibniz rule, polar-to-rectangular basis action, exponential evolution of `circular`, one-form duality, and the polar 1-form formulas {{< eqref "eq:fields-polar-1forms" >}}.

{{< marginnote >}}Checking the Leibniz product rule $v(fg) - f\,v(g) - g\,v(f) = 0$ for a general literal vector field $v = b_0(x,y)\partial_x + b_1(x,y)\partial_y$.{{< /marginnote >}}

```js
await show`With[{vf = Function[h, b0[x, y] D[h, x] + b1[x, y] D[h, y]]}, Simplify[vf[f[x, y] g[x, y]] - f[x, y] vf[g[x, y]] - g[x, y] vf[f[x, y]]]]`
```

$$
v(fg) - f\,v(g) - g\,v(f) = 0
$$

{{< marginnote >}}Applying rectangular basis vector combinations to polar coordinate functions, reproducing Section 3.2 of FDG: $\partial_x(r^2) = 2x$ and $(\partial_x + 2\partial_y)(r^2 + 3x) = 3 + 2x + 4y$.{{< /marginnote >}}

```js
await show`With[{r2 = x0^2 + y0^2}, {D[r2, x0], (D[#, x0] + 2 D[#, y0]) &[r2 + 3 x0]}]`
```

$$
\bigl\{\partial_x(r^2),\; (\partial_x + 2\partial_y)(r^2 + 3x)\bigr\} = \{2 \text{x0},3+2 \text{x0}+4 \text{y0}\}
$$

{{< marginnote >}}Truncated order-$6$ exponential evolution $\sum_{k=0}^6 \frac{(\Delta t)^k}{k!} v_{\text{circ}}^k(x, y)$ at $(1, 0)$, reproducing the Maclaurin polynomials of $(\cos\Delta t, \sin\Delta t)$ from Section 3.3 of FDG.{{< /marginnote >}}

```js
await show`With[{circ = Function[h, x D[h, y] - y D[h, x]]}, Map[Function[coord, Sum[(dt^k/k!) (Nest[circ, coord, k] /. {x -> 1, y -> 0}), {k, 0, 6}]], {x, y}]]`
```

$$
\bigl(E_{\Delta t, v_{\text{circ}}}^{(6)}(x, y)\bigr)(1, 0) = \left\{1-\frac{\text{dt}^2}{2}+\frac{\text{dt}^4}{24}-\frac{\text{dt}^6}{720},\text{dt}-\frac{\text{dt}^3}{6}+\frac{\text{dt}^5}{120}\right\}
$$

{{< marginnote >}}Evaluating rectangular and polar coordinate 1-forms $(dx, dy, dr, d\theta)$ on $v_{\text{circ}} = x\partial_y - y\partial_x$: $(dx, dy)(v_{\text{circ}}) = (-y, x)$ while $(dr, d\theta)(v_{\text{circ}}) = (0, 1)$, proving $v_{\text{circ}} = \partial_\theta$.{{< /marginnote >}}

```js
await show`With[{circ = Function[h, x0 D[h, y0] - y0 D[h, x0]]}, Simplify[Map[circ, {x0, y0, Sqrt[x0^2 + y0^2], ArcTan[x0, y0]}]]]`
```

$$
\bigl(dx,\; dy,\; dr,\; d\theta\bigr)(v_{\text{circ}}) = \{-\text{y0},\text{x0},0,1\}
$$

{{< marginnote >}}Polar 1-forms $dr$ and $d\theta$ expressed in rectangular coordinates: verifying the full $2\times 2$ duality matrix $\begin{pmatrix} dr(\partial_r) & dr(\partial_\theta) \\ d\theta(\partial_r) & d\theta(\partial_\theta)\end{pmatrix} = I_2$.{{< /marginnote >}}

```js
await show`With[{dr = {x/Sqrt[x^2 + y^2], y/Sqrt[x^2 + y^2]}, dth = {-y/(x^2 + y^2), x/(x^2 + y^2)}, pr = {x/Sqrt[x^2 + y^2], y/Sqrt[x^2 + y^2]}, pth = {-y, x}}, Simplify[{{dr.pr, dr.pth}, {dth.pr, dth.pth}}]]`
```

$$
\begin{pmatrix} dr(\partial_r) & dr(\partial_\theta) \\ d\theta(\partial_r) & d\theta(\partial_\theta) \end{pmatrix} = \left(
\begin{array}{cc}
 1 & 0 \\
 0 & 1 \\
\end{array}
\right)
$$

## Exercises {#sec:fields-exercises}

{{< thm kind="exercise" note="Exercise 3.1 — State Derivatives and Vector Fields" label="ex:fields-state" >}}
Show that the phase-space evolution of a one-dimensional harmonic oscillator ($\dot{q} = p/m$, $\dot{p} = -kq$) is governed by the vector field $v_H = \frac{p}{m}\frac{\partial}{\partial q} - kq\frac{\partial}{\partial p}$ on $(q, p)$-space, and verify that the energy function $H(q, p) = \frac{p^2}{2m} + \frac{1}{2}kq^2$ is conserved along every integral curve ($v_H(H) = 0$).
{{< /thm >}}

{{< details summary="Solution" >}}
Along any integral curve $(q(t), p(t))$ of $v_H$, $\dot{q} = v_H(q) = p/m$ and $\dot{p} = v_H(p) = -kq$, which are Hamilton's equations. The rate of change of $H$ along the flow is $v_H(H) = \frac{p}{m}(kq) - kq(\frac{p}{m}) = 0$, so $e^{t v_H} H = H$.

{{< marginnote >}}Verifying energy conservation $v_H(H) = 0$ and the fourth-order evolution $e^{t v_H}(q, p)$ from $(q_0, 0)$ for the harmonic oscillator.{{< /marginnote >}}

```js
await show`With[{vh = Function[f, (p/m) D[f, q] - k q D[f, p]], h = p^2/(2 m) + (1/2) k q^2}, {Simplify[vh[h]], Simplify[Sum[(t^n/n!) (Nest[vh, q, n] /. {q -> q0, p -> 0}), {n, 0, 4}]]}]`
```

$$
\bigl\{v_H(H),\; E_{t, v_H}^{(4)}(q)(q_0, 0)\bigr\} = \left\{0,\text{q0} \left(1-\frac{k t^2}{2 m}+\frac{k^2 t^4}{24 m^2}\right)\right\}
$$
{{< /details >}}

{{< thm kind="exercise" note="Exercise 3.2 & 3.3 — $C^\infty(M)$-Linearity and Hill Climbing" label="ex:fields-hill" >}}
(a) For a general 1-form $\omega = a_0 dx + a_1 dy$, vector field $v = b_0\partial_x + b_1\partial_y$, and function $g(x, y)$, verify $\omega(g v) = g\,\omega(v)$ while $v(g f) \ne g\,v(f)$.
(b) On the hill $h(x, y) = b - (x^2 + 2y^2)$ of Exercise 3.3, find the unit Euclidean direction $\hat{u} = (\cos\alpha, \sin\alpha)$ that maximizes the rate of ascent $dh(\hat{u})$ at $(x_0, y_0)$.
{{< /thm >}}

{{< details summary="Solution" >}}
(a) Since $\omega$ involves no derivatives of its vector argument, $\omega(g v) = a_0(g b_0) + a_1(g b_1) = g(a_0 b_0 + a_1 b_1) = g\,\omega(v)$, whereas $v(gf) = g\,v(f) + f\,v(g)$ acquires the extra derivative term $f\,v(g)$.

(b) We have $dh = -2x\,dx - 4y\,dy$, so $dh(\hat{u}) = -2x_0\cos\alpha - 4y_0\sin\alpha$. By Cauchy–Schwarz, the maximum rate of ascent occurs parallel to $(-2x_0, -4y_0)$, giving the steepest ascent rate $2\sqrt{x_0^2 + 4y_0^2}$ and pointing toward the hilltop $(0, 0)$ (along an elliptical gradient rather than straight toward the origin when $x_0 y_0 \ne 0$).

{{< marginnote >}}Evaluating $dh(\hat{u})$ and its critical condition $\partial_\alpha dh(\hat{u}) = 0$ for the elliptical hill $h(x, y) = b - (x^2 + 2y^2)$.{{< /marginnote >}}

```js
await show`With[{dh = Function[{ux, uy}, (-2 x0) ux + (-4 y0) uy]}, With[{rate = dh[Cos[\[Alpha]], Sin[\[Alpha]]]}, {rate, Simplify[D[rate, \[Alpha]]], FullSimplify[dh[-x0/Sqrt[x0^2 + 4 y0^2], -2 y0/Sqrt[x0^2 + 4 y0^2]], Element[{x0, y0}, Reals]]}]]`
```

$$
\bigl\{dh(\hat{u}),\; \partial_\alpha dh(\hat{u}),\; \max_{\hat{u}} dh(\hat{u})\bigr\} = \left\{-2 \text{x0} \cos (\alpha )-4 \text{y0} \sin (\alpha ),-4 \text{y0} \cos (\alpha )+2 \text{x0} \sin (\alpha ),2 \sqrt{\text{x0}^2+4 \text{y0}^2}\right\}
$$
{{< /details >}}
