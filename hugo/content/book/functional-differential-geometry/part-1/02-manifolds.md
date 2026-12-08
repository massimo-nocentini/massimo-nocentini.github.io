---
title: "Manifolds, Charts, and Coordinate Independence"
linkTitle: "Manifolds"
weight: 20
label: "ch:manifolds"
---

{{< newthought "A smooth manifold" />}} generalizes our intuitive picture of a curved surface — such as a sphere, a coffee cup, or the configuration torus of a planar double pendulum — by decoupling the intrinsic geometric points of the space from any particular system of numerical coordinates used to label them.{{< cite "sussman2013,spivak1970" >}} Locally, every point of an $n$-dimensional manifold looks like an open neighborhood of $\mathbb{R}^n$, even though globally the manifold may curve back on itself or carry holes.

## Charts, Atlases, and Transition Maps {#sec:manifolds-charts}

{{< definition note="Chart, Transition Map, and Smooth Atlas" label="def:manifolds-atlas" >}}
An **$n$-dimensional smooth manifold**{{< index "smooth manifold" >}} $M$ is a topological space equipped with a collection of **coordinate patches** $U_\alpha \subset M$ covering $M$ and injective continuous maps (**charts**{{< index "chart" >}})

$$
\chi_\alpha : U_\alpha \longrightarrow \mathbb{R}^n, \qquad x = \chi_\alpha(m) = \bigl(x^1(m), \dots, x^n(m)\bigr),
$$

such that on every nonempty overlap $U_\alpha \cap U_\beta \ne \emptyset$, the **coordinate transition map**{{< index "transition map" >}}

$$
\chi_\alpha \circ \chi_\beta^{-1} : \chi_\beta(U_\alpha \cap U_\beta) \longrightarrow \chi_\alpha(U_\alpha \cap U_\beta) \label{eq:manifolds-transition}
$$

is smooth ($C^\infty$) with smooth inverse $\chi_\beta \circ \chi_\alpha^{-1}$. A consistent covering family $\{(U_\alpha, \chi_\alpha)\}$ is called an **atlas**.{{< index "atlas" >}}
{{< /definition >}}

In Sussman and Wisdom's functional architecture, a coordinate system `coordsys` exposes two reciprocal procedures: `chart` implements $\chi : U \to \mathbb{R}^n$ (mapping an abstract manifold point $m$ to its coordinate tuple) and `point` implements $\chi^{-1} : \chi(U) \to U$ (constructing the manifold point from its coordinates). Coordinate transformations are never written as ad-hoc conversion formulas; they are simply functional compositions $\chi \circ \chi'^{-1}$.

For the plane $\mathbb{R}^2$ with rectangular chart $\chi_{\text{rect}}(m) = (x, y)$ and polar chart $\chi_{\text{polar}}(m) = (r, \theta)$ (excluding the origin and a branch ray), the transition maps and polar-to-rectangular Jacobian are

$$
(\chi_{\text{polar}} \circ \chi_{\text{rect}}^{-1})(x, y) = \bigl(\sqrt{x^2 + y^2},\, \operatorname{atan2}(y, x)\bigr), \qquad (\chi_{\text{rect}} \circ \chi_{\text{polar}}^{-1})(r, \theta) = (r\cos\theta,\, r\sin\theta),
$$

with Jacobian determinant $\det D(\chi_{\text{rect}} \circ \chi_{\text{polar}}^{-1})(r, \theta) = r$, confirming nonsingularity everywhere away from $r = 0$.

## Manifold Functions and Coordinate Independence {#sec:manifolds-functions}

A **manifold function**{{< index "manifold function" >}} is a real-valued map $f : M \to \mathbb{R}$ defined directly on geometric points. Relative to a chart $\chi$, its **coordinate representation** is $f_\chi := f \circ \chi^{-1} : \chi(U) \to \mathbb{R}$.

{{< proposition note="Coordinate Independence of Manifold Functions" label="prop:manifolds-coord-indep" >}}
If $\chi$ and $\chi'$ are overlapping charts around $m \in U \cap U'$, then the coordinate representations $f_\chi = f \circ \chi^{-1}$ and $f_{\chi'} = f \circ \chi'^{-1}$ satisfy

$$
f_{\chi'}(x') = f_\chi\bigl((\chi \circ \chi'^{-1})(x')\bigr) = f(m) \qquad \bigl(x' = \chi'(m)\bigr). \label{eq:manifolds-indep}
$$

Thus changing coordinates alters the *formula* $f_\chi \mapsto f_{\chi'}$, but leaves the value $f(m)$ at every geometric point invariant.
{{< /proposition >}}

{{< proof >}}
Evaluating the right-hand side at $x' = \chi'(m)$ gives $f_\chi(\chi(\chi'^{-1}(\chi'(m)))) = (f \circ \chi^{-1})(\chi(m)) = f(m) = (f \circ \chi'^{-1})(\chi'(m)) = f_{\chi'}(x')$.
{{< /proof >}}

Each component of a chart $\chi^i : U \to \mathbb{R}$ is itself a manifold function — a **coordinate function**.{{< index "coordinate function" >}} On $\mathbb{R}^2$ we may freely combine rectangular coordinate functions $(x, y)$ and polar coordinate functions $(r, \theta)$ into composite manifold functions such as $h = x r^2 + y^3$, evaluating $h(m)$ transparently whether $m$ is given in rectangular coordinates $(x_0, y_0)$ or in polar coordinates $(r_0, \theta_0)$.

Similarly, a geometric curve defined as the zero locus of a manifold function transforms automatically between charts. The **cardioid**{{< index "cardioid" >}} $r - 2a(1 + \cos\theta) = 0$, evaluated at the rectangular point $\chi_{\text{rect}}^{-1}(x, y)$, yields the residual

$$
\frac{x^2 + y^2 - 2ax - 2a\sqrt{x^2 + y^2}}{\sqrt{x^2 + y^2}} = 0 \quad\Longrightarrow\quad (x^2 + y^2 - 2ax)^2 = 4a^2(x^2 + y^2).
$$

## Stereographic Projection and the Riemann Sphere {#sec:manifolds-stereographic}

No single chart can cover the entire two-sphere $S^2$: spherical coordinates $(\theta, \phi)$ degenerate at both poles and jump across the meridian $\phi = \pm\pi$. **Stereographic projection**{{< index "stereographic projection" >}} from the North Pole $N = (0, 0, 1)$ onto the equatorial plane $z = 0$ covers all of $S^2 \setminus \{N\}$ in a single smooth chart $\chi_{\text{Riemann}}$ (and a second projection from the South Pole $S$ completes a two-chart atlas for $S^2$).

{{< proposition note="Spherical-to-Riemann Stereographic Transition" label="prop:manifolds-stereo" >}}
Let a point $m \in S^2 \setminus \{N\}$ have colatitude $\theta \in (0, \pi]$ and longitude $\phi \in (-\pi, \pi]$, and let its stereographic projection onto the equatorial plane have rectangular coordinates $(X, Y)$ and polar coordinates $(\rho, \lambda)$. Then

$$
\rho = \cot\frac{\theta}{2} = \frac{\sin\theta}{1 - \cos\theta}, \qquad \lambda = \phi, \qquad \cos\theta = \frac{\rho^2 - 1}{\rho^2 + 1}, \qquad \sin\theta = \frac{2\rho}{\rho^2 + 1}. \label{eq:manifolds-stereo}
$$
{{< /proposition >}}

{{< proof >}}
The ray from $N = (0, 0, 1)$ through $P = (\sin\theta\cos\phi, \sin\theta\sin\phi, \cos\theta)$ is $N + t(P - N)$ and meets the equatorial plane $z = 0$ when $1 + t(\cos\theta - 1) = 0$, i.e., $t = (1 - \cos\theta)^{-1}$. Hence

$$
(X, Y) = \left(\frac{\sin\theta\cos\phi}{1 - \cos\theta},\; \frac{\sin\theta\sin\phi}{1 - \cos\theta}\right) = \bigl(\cot(\theta/2)\cos\phi,\; \cot(\theta/2)\sin\phi\bigr),
$$

giving $\rho = \cot(\theta/2)$ and $\lambda = \phi$. Solving $\rho^2 = \frac{1 + \cos\theta}{1 - \cos\theta}$ for $\cos\theta$ yields $\cos\theta = (\rho^2 - 1)/(\rho^2 + 1)$ and $\sin\theta = 2\rho/(\rho^2 + 1)$.
{{< /proof >}}

{{< fig src="images/functional-differential-geometry/manifolds-stereographic.svg" label="fig:manifolds-stereo" alt="Two side-by-side panels illustrating manifold charts. Left: stereographic projection from the North Pole of the unit sphere onto the equatorial plane, showing rays from the North Pole through meridians and latitude circles mapping to rays and concentric circles in the plane. Right: the cardioid r = 2(1 + cos theta) in blue and the Lemniscate of Bernoulli r^2 = 2 cos(2 theta) in red plotted in the same Euclidean plane." short="Stereographic projection of S^2 and classical curves across charts" >}}Charts and coordinate transformations. Left: stereographic projection from the North Pole $N$ maps $S^2 \setminus \{N\}$ conformally onto the equatorial plane $\mathbb{R}^2$, sending latitude circles of colatitude $\theta$ to circles of radius $\rho = \cot(\theta/2)$. Right: the cardioid $r = 2a(1 + \cos\theta)$ (blue) and the Lemniscate of Bernoulli $(x^2 + y^2)^2 = 2a^2(x^2 - y^2)$ (red, $a = 1$), each defined intrinsically as a zero locus on $\mathbb{R}^2$. Computed and drawn by the Wolfram kernel.{{< /fig >}}

## In Wolfram Language {#sec:manifolds-wl}

We verify the transition maps between `R2-rect` and `R2-polar`, the polar-to-rectangular Jacobian, coordinate independence of manifold functions such as $h = xr^2 + y^3$, the cardioid conversion, and the stereographic transition between `S2-spherical` and `S2-Riemann`.

{{< marginnote >}}Transition maps $\chi_{\text{polar}} \circ \chi_{\text{rect}}^{-1}$ and $\chi_{\text{rect}} \circ \chi_{\text{polar}}^{-1}$, together with the Jacobian matrix $D(\chi_{\text{rect}} \circ \chi_{\text{polar}}^{-1})(r_0, \theta_0)$ and its determinant $r_0$.{{< /marginnote >}}

```js
await show`With[{p2r = Function[{r, \[Theta]}, {r Cos[\[Theta]], r Sin[\[Theta]]}], r2p = Function[{x, y}, {Sqrt[x^2 + y^2], ArcTan[x, y]}]}, With[{jac = D[p2r[r0, \[Theta]0], {{r0, \[Theta]0}}]}, {p2r[r0, \[Theta]0], jac, Simplify[Det[jac]]}]]`
```

$$
\bigl\{\chi_{\text{rect}}\circ\chi_{\text{polar}}^{-1}(r_0, \theta_0),\; J,\; \det J\bigr\} = \left\{\{\text{r0} \cos (\text{$\theta $0}),\text{r0} \sin (\text{$\theta $0})\},\left(
\begin{array}{cc}
 \cos (\text{$\theta $0}) & -\text{r0} \sin (\text{$\theta $0}) \\
 \sin (\text{$\theta $0}) & \text{r0} \cos (\text{$\theta $0}) \\
\end{array}
\right),\text{r0}\right\}
$$

{{< marginnote >}}Coordinate independence of $f_{\text{rect}}(x, y)$: evaluating at $\chi_{\text{rect}}^{-1}(x_0, y_0)$ and at the polar point $\chi_{\text{polar}}^{-1}\bigl(\sqrt{x_0^2+y_0^2}, \operatorname{atan2}(y_0, x_0)\bigr)$ produces identical values for $x_0, y_0 \in \mathbb{R}$.{{< /marginnote >}}

```js
await show`FullSimplify[fRect[r Cos[\[Theta]], r Sin[\[Theta]]] /. {r -> Sqrt[x0^2 + y0^2], \[Theta] -> ArcTan[x0, y0]}, Element[{x0, y0}, Reals]]`
```

$$
f\bigl(\chi_{\text{polar}}^{-1}(\sqrt{x_0^2+y_0^2}, \operatorname{atan2}(y_0, x_0))\bigr) = \text{fRect}(\text{x0},\text{y0})
$$

{{< marginnote >}}Composite manifold function $h = x r^2 + y^3$ evaluated at a rectangular point $(x_0, y_0)$ and at a polar point $(r_0, \theta_0)$ — matching Section 2.2 of FDG verbatim.{{< /marginnote >}}

```js
await show`With[{hRect = Expand[x0 (x0^2 + y0^2) + y0^3], hPolar = Expand[(r0 Cos[\[Theta]0]) r0^2 + (r0 Sin[\[Theta]0])^3]}, {hRect, hPolar}]`
```

$$
\bigl\{h\bigl(\chi_{\text{rect}}^{-1}(x_0, y_0)\bigr),\; h\bigl(\chi_{\text{polar}}^{-1}(r_0, \theta_0)\bigr)\bigr\} = \left\{\text{x0}^3+\text{x0} \text{y0}^2+\text{y0}^3,\text{r0}^3 \cos (\text{$\theta $0})+\text{r0}^3 \sin ^3(\text{$\theta $0})\right\}
$$

{{< marginnote >}}Cardioid conversion: evaluating the polar residual $r - 2a(1 + \cos\theta)$ at rectangular coordinates $(x, y)$ and eliminating the radical yields $(x^2 + y^2 - 2ax)^2 - 4a^2(x^2 + y^2) = 0$.{{< /marginnote >}}

```js
await show`With[{res = Simplify[(r - 2 a (1 + Cos[\[Theta]])) /. {r -> Sqrt[x^2 + y^2], Cos[\[Theta]] -> x/Sqrt[x^2 + y^2]}]}, {res, Expand[(x^2 + y^2 - 2 a x)^2 - 4 a^2 (x^2 + y^2)]}]`
```

$$
\begin{aligned}
\bigl\{\bigl(r - 2a(1+\cos\theta)\bigr)\big|_{\text{rect}},\; (x^2+y^2-2ax)^2 - 4a^2(x^2+y^2)\bigr\} = {} & \left\{\sqrt{x^2+y^2}-2 a \left(1+\frac{x}{\sqrt{x^2+y^2}}\right),-4 a x^3+x^4-4 a^2 y^2-4 a x y^2+2 x^2 y^2+y^4\right\}
\end{aligned}
$$

{{< marginnote >}}Stereographic projection transition (`S2-spherical` $\leftrightarrow$ `S2-Riemann` via polar coordinates $(\rho, \theta)$ on the equatorial plane): checking the two-way composition identity $\chi_{\text{sph}} \circ \chi_{\text{Riem}}^{-1} \circ \chi_{\text{Riem}} \circ \chi_{\text{sph}}^{-1} = \mathrm{id}$.{{< /marginnote >}}

```js
await show`With[{r2s = Function[{\[Rho], \[Lambda]}, {ArcCos[(\[Rho]^2 - 1)/(\[Rho]^2 + 1)], \[Lambda]}], s2r = Function[{\[Theta], \[Phi]}, {Sin[\[Theta]]/(1 - Cos[\[Theta]]), \[Phi]}]}, {r2s[\[Rho], \[Lambda]], FullSimplify[s2r @@ (r2s[\[Rho], \[Lambda]]), \[Rho] > 0], FullSimplify[r2s @@ (s2r[\[Theta], \[Phi]]), 0 < \[Theta] < Pi]}]`
```

$$
\bigl\{\chi_{\text{sph}}\circ\chi_{\text{Riem}}^{-1}(\rho, \lambda),\; \chi_{\text{Riem}}\circ\chi_{\text{sph}}^{-1}\circ\chi_{\text{sph}}\circ\chi_{\text{Riem}}^{-1}(\rho,\lambda),\; \chi_{\text{sph}}\circ\chi_{\text{Riem}}^{-1}\circ\chi_{\text{Riem}}\circ\chi_{\text{sph}}^{-1}(\theta,\phi)\bigr\} = \left(
\begin{array}{cc}
 \cos ^{-1}\left(\frac{-1+\rho ^2}{1+\rho ^2}\right) & \lambda  \\
 \rho  & \lambda  \\
 \theta  & \phi  \\
\end{array}
\right)
$$

## Exercises {#sec:manifolds-exercises}

{{< thm kind="exercise" note="Exercise 2.1 — Lemniscate of Bernoulli and Helix" label="ex:manifolds-curves" >}}
(a) Convert the rectangular equation of the **Lemniscate of Bernoulli**,{{< index "Lemniscate of Bernoulli" >}} $(x^2 + y^2)^2 = 2a^2(x^2 - y^2)$, into polar coordinates $(r, \theta)$.
(b) Express the circular helix $\gamma(t) = (R\cos\omega t, R\sin\omega t, b t)$ in cylindrical coordinates $(r, \theta, z)$ on $\mathbb{R}^3$ and verify the correspondence symbolically.
{{< /thm >}}

{{< details summary="Solution" >}}
(a) Substituting $x = r\cos\theta$, $y = r\sin\theta$ gives $x^2 + y^2 = r^2$ and $x^2 - y^2 = r^2(\cos^2\theta - \sin^2\theta) = r^2\cos(2\theta)$, so the residual becomes $r^2\bigl(r^2 - 2a^2\cos(2\theta)\bigr) = 0$, i.e. $r^2 = 2a^2\cos(2\theta)$.

(b) In cylindrical coordinates $(r, \theta, z) = \bigl(\sqrt{x^2 + y^2}, \operatorname{atan2}(y, x), z\bigr)$, the helix becomes the straight line $(r(t), \theta(t), z(t)) = (R, \omega t, b t)$ in the cylinder $r = R$.

{{< marginnote >}}Symbolic verification of the Lemniscate polar form and the cylindrical-to-rectangular helix round-trip.{{< /marginnote >}}

```js
await show`{Simplify[((x^2 + y^2)^2 - 2 a^2 (x^2 - y^2)) /. {x -> r Cos[\[Theta]], y -> r Sin[\[Theta]]}], Simplify[{r Cos[\[Theta]], r Sin[\[Theta]], z} /. {r -> R, \[Theta] -> \[Omega] t, z -> b t}]}`
```

$$
\bigl\{\text{Lemniscate}\big|_{\text{polar}},\; \text{Helix}_{\text{cyl}\to\text{rect}}(R, \omega t, bt)\bigr\} = \left\{r^4-2 a^2 r^2 \cos (2 \theta ),\{R \cos (t \omega ),R \sin (t \omega ),b t\}\right\}
$$
{{< /details >}}

{{< thm kind="exercise" note="Exercise 2.2 — Inverse Stereographic Projection" label="ex:manifolds-stereo" >}}
Compute the polar coordinates $(\rho, \lambda)$ of the equatorial-plane image of a sphere point given by its colatitude $\phi$ and longitude $\lambda$ in `S2-spherical`, and verify that the composition `R2-polar` $\circ$ `R2-rect`$^{-1} \circ$ `S2-Riemann` $\circ$ `S2-spherical`$^{-1}$ simplifies to $(\cot(\phi/2), \lambda)$.
{{< /thm >}}

{{< details summary="Solution" >}}
Using the rectangular Riemann coordinates $X = \frac{\sin\phi\cos\lambda}{1-\cos\phi}$, $Y = \frac{\sin\phi\sin\lambda}{1-\cos\phi}$, we obtain $\rho = \sqrt{X^2 + Y^2} = \frac{\sin\phi}{1 - \cos\phi} = \cot(\phi/2)$ for $\phi \in (0, \pi)$ and polar angle $\lambda$.

{{< marginnote >}}Evaluating $\sqrt{X^2 + Y^2}$ on `S2-spherical` coordinates $(\phi, \lambda)$ recovers $\cot(\phi/2)$ identically.{{< /marginnote >}}

```js
await show`FullSimplify[{Sqrt[(Sin[\[Phi]] Cos[\[Lambda]]/(1 - Cos[\[Phi]]))^2 + (Sin[\[Phi]] Sin[\[Lambda]]/(1 - Cos[\[Phi]]))^2], TrigExpand[Cot[\[Phi]/2] - Sin[\[Phi]]/(1 - Cos[\[Phi]])]}, 0 < \[Phi] < Pi && Element[\[Lambda], Reals]]`
```

$$
\bigl\{\rho(\phi, \lambda),\; \cot(\phi/2) - \tfrac{\sin\phi}{1 - \cos\phi}\bigr\} = \left\{\cot \left(\frac{\phi }{2}\right),0\right\}
$$
{{< /details >}}
