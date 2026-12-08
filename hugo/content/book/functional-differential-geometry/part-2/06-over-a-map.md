---
title: "Fields Over a Map, Pushforwards, and Pullbacks"
linkTitle: "Over a Map"
weight: 60
label: "ch:overmap"
---

{{< newthought "A moving particle traces a curve" />}} $\gamma : \mathbb{R} \to M$ through configuration space, and its velocity is only defined *along that curve* — not at every point of $M$. Indeed, if the path crosses itself at $m = \gamma(t_1) = \gamma(t_2)$ with two different velocities, no single vector field on $M$ can represent both velocities at $m$. Sussman and Wisdom resolve this cleanly by introducing **fields over a map** $\mu : N \to M$, which give exact type-safe homes to differentials $d\mu$, pullbacks $\mu^*$, and pushforwards $\mu_*$.{{< cite "sussman2013" >}}

## Vector Fields, Form Fields, and Bases Over a Map {#sec:overmap-fields}

{{< definition note="Vector Field and One-Form Field Over a Map" label="def:overmap-vf" >}}
Let $\mu : N \to M$ be a smooth map between manifolds. A **vector field over $\mu$**{{< index "vector field over a map" >}} is an operator $V$ taking each smooth function $f : M \to \mathbb{R}$ on the *target* manifold to a smooth function $V(f) : N \to \mathbb{R}$ on the *source* manifold, obeying linearity and the Leibniz rule over $\mu$:

$$
V(fg)(n) = f\bigl(\mu(n)\bigr)\, V(g)(n) + g\bigl(\mu(n)\bigr)\, V(f)(n). \label{eq:overmap-leibniz}
$$

Two canonical constructions produce vector fields over $\mu$:

1. **Restriction** of a vector field $v$ on $M$: $v_\mu(f)(n) := v(f)\bigl(\mu(n)\bigr) = \bigl(v(f) \circ \mu\bigr)(n)$;
2. **Differential (pushforward along $\mu$)**{{< index "differential of a map" >}} of a vector field $v$ on $N$:

$$
\bigl(d\mu(v)\bigr)(f)(n) := v(f \circ \mu)(n). \label{eq:overmap-diff}
$$

Dually, a **one-form field over $\mu$** takes a vector field over $\mu$ and returns a smooth function on $N$. Restricting a $k$-form $\omega$ on $M$ over $\mu$ yields $\omega_\mu$, and restricting a basis $(e, \tilde{e})$ on $M$ yields a **basis over $\mu$** satisfying $\tilde{e}^i_\mu(e_{j,\mu}) = \delta^i_j$ on $N$.
{{< /definition >}}

Notice why {{< eqref "eq:overmap-diff" >}} solves the self-crossing path problem: for a curve $\gamma : \mathbb{R} \to M$, $d\gamma(\partial/\partial t)$ is a vector field *over $\gamma$*, evaluated at the parameter $t \in \mathbb{R}$ rather than at the manifold point $\gamma(t) \in M$. At a self-intersection $\gamma(t_1) = \gamma(t_2)$, the distinct instants $t_1$ and $t_2$ cleanly carry two distinct tangent vectors $d\gamma(\partial/\partial t)\big|_{t_1}$ and $d\gamma(\partial/\partial t)\big|_{t_2}$.

In local charts $\chi_N$ on $N$ and $\chi_M$ on $M$, letting $h = \chi_M \circ \mu \circ \chi_N^{-1}$ be the coordinate representation of $\mu$, the differential $d\mu$ acts on coordinate basis vectors by the chain rule:

$$
d\mu\!\left(\frac{\partial}{\partial y^a}\right) = \sum_{i=1}^{\dim M} \frac{\partial h^i}{\partial y^a}\,\left(\frac{\partial}{\partial x^i}\right)_\mu. \label{eq:overmap-chain}
$$

## Pullbacks and Pushforwards {#sec:overmap-pullpush}

{{< definition note="Pullback and Pushforward" label="def:overmap-pullpush" >}}
For any smooth map $\mu : N \to M$:

1. The **pullback of a function**{{< index "pullback" >}} $f : M \to \mathbb{R}$ is $\mu^* f := f \circ \mu : N \to \mathbb{R}$.
2. The **pullback of a $k$-form** $\omega$ on $M$ is the $k$-form $\mu^*\omega$ on $N$ defined for vector fields $v_1, \dots, v_k$ on $N$ by

$$
(\mu^*\omega)(v_1, \dots, v_k)(n) := \omega_\mu\bigl(d\mu(v_1), \dots, d\mu(v_k)\bigr)(n). \label{eq:overmap-pullform}
$$

Notice that pulling back a $k$-form requires **no inverse** of $\mu$!
3. When $\mu : N \to M$ is a diffeomorphism (invertible with smooth inverse $\mu^{-1}$), the **pushforward of a vector field**{{< index "pushforward" >}} $v$ on $N$ is the vector field $\mu_* v$ on $M$ defined by

$$
(\mu_* v)(f)(m) := v(\mu^* f)\bigl(\mu^{-1}(m)\bigr) = \mu_*\bigl(v(\mu^* f)\bigr)(m). \label{eq:overmap-pushvf}
$$
{{< /definition >}}

Even for a general non-invertible map, the flow $\varphi^w_t : M \to M$ of a vector field $w$ is *always* locally invertible with $(\varphi^w_t)^{-1} = \varphi^w_{-t}$; this is precisely what enables the Lie derivative in {{< xref "ch:derivatives" "full" >}}.

{{< theorem note="Naturality of Pullback" label="thm:overmap-naturality" >}}
For any smooth map $\mu : N \to M$ and smooth differential forms $\alpha, \beta$ on $M$, the pullback $\mu^*$ is an algebra homomorphism that commutes with the exterior derivative:

$$
\mu^*(\alpha + \beta) = \mu^*\alpha + \mu^*\beta, \qquad \mu^*(\alpha \wedge \beta) = \mu^*\alpha \wedge \mu^*\beta, \qquad d(\mu^*\alpha) = \mu^*(d\alpha). \label{eq:overmap-nat}
$$
{{< /theorem >}}

{{< proof >}}
Additivity is immediate from linearity of $\omega_\mu$. For the wedge product of $p$-form $\alpha$ and $q$-form $\beta$, inserting $d\mu(v_{\sigma(j)})$ into {{< eqref "eq:integration-wedge" >}} factorizes directly into $(\mu^*\alpha \wedge \mu^*\beta)(v_1, \dots, v_{p+q})$. For $d(\mu^* f)$ on a $0$-form $f$, evaluating on any vector field $v$ on $N$ gives

$$
d(\mu^* f)(v) = v(\mu^* f) = v(f \circ \mu) = d\mu(v)(f) = (df)_\mu\bigl(d\mu(v)\bigr) = \bigl(\mu^*(df)\bigr)(v).
$$

For a general $k$-form $\alpha = \sum_I \alpha_I\, dx^{i_1} \wedge \cdots \wedge dx^{i_k}$, using the wedge-product law and $d^2 = 0$,

$$
\begin{aligned}
d(\mu^*\alpha) &= d\!\left(\sum_I (\mu^*\alpha_I)\, d(\mu^* x^{i_1}) \wedge \cdots \wedge d(\mu^* x^{i_k})\right) \\
&= \sum_I d(\mu^*\alpha_I) \wedge d(\mu^* x^{i_1}) \wedge \cdots \wedge d(\mu^* x^{i_k}) \\
&= \sum_I \mu^*(d\alpha_I) \wedge \mu^*(dx^{i_1}) \wedge \cdots \wedge \mu^*(dx^{i_k}) = \mu^*(d\alpha). \qedhere
\end{aligned}
$$
{{< /proof >}}

{{< fig src="images/functional-differential-geometry/overmap-pullback.svg" label="fig:overmap-pullback" alt="Two side-by-side panels illustrating maps between manifolds. Left: a real line parameter interval t mapped by a curve gamma into a loxodrome/spiral path on the 2-sphere S^2, carrying the pushed-forward tangent vector d gamma(d/dt) over the map. Right: the spherical embedding map mu: (theta, phi) -> R^3 pulling back the ambient 2-form x dy^dz + y dz^dx + z dx^dy onto the intrinsic area form sin(theta) d theta ^ d phi on S^2." short="Differential of a curve into S^2 and pullback of the flux 2-form onto S^2" >}}Fields over a map and pullbacks. Left: a curve $\gamma : \mathbb{R} \to S^2$ sends the coordinate vector $\partial/\partial t$ on $\mathbb{R}$ to the velocity vector $d\gamma(\partial/\partial t)$ over $\gamma$, expandable in the restricted spherical basis $(\partial_\theta)_\gamma, (\partial_\phi)_\gamma$. Right: under the embedding $\mu : S^2 \to \mathbb{R}^3$, the ambient radial flux $2$-form $\omega = x\,dy\wedge dz + y\,dz\wedge dx + z\,dx\wedge dy$ pulls back directly to the sphere's intrinsic area $2$-form $\mu^*\omega = \sin\theta\,d\theta\wedge d\phi$. Computed and drawn by the Wolfram kernel.{{< /fig >}}

## In Wolfram Language {#sec:overmap-wl}

We verify the differential $d\gamma(\partial/\partial t)$ of a literal curve $\gamma : \mathbb{R} \to S^2$, the pushforward of a vector field along a planar rotation diffeomorphism, the pullback of the radial flux $2$-form along the sphere embedding $\mu : S^2 \to \mathbb{R}^3$, and the naturality laws $\mu^*(\alpha\wedge\beta) = \mu^*\alpha \wedge \mu^*\beta$ and $d(\mu^*\theta) = \mu^*(d\theta)$.

{{< marginnote >}}Differential $d\gamma(\partial/\partial t)$ of a literal curve $\gamma(t) = (\theta(t), \phi(t))$ on $S^2$ acting on a literal spherical function $f(\theta, \phi)$, matching Section 6.3 of FDG.{{< /marginnote >}}

```js
await show`With[{g = {\[Theta][t], \[Phi][t]}}, Simplify[D[f @@ g, t]]]`
```

$$
\bigl(d\gamma(\partial/\partial t)\bigr)(f)(t) = \phi '(t) f^{(0,1)}(\theta (t),\phi (t))+\theta '(t) f^{(1,0)}(\theta (t),\phi (t))
$$

{{< marginnote >}}Pullback of a general 1-form $\omega = a(x,y)\,dx + b(x,y)\,dy$ on $\mathbb{R}^2$ along the polar chart map $\mu(r, \theta) = (r\cos\theta, r\sin\theta)$: computing $(\mu^*\omega)(\partial_r)$ and $(\mu^*\omega)(\partial_\theta)$.{{< /marginnote >}}

```js
await show`With[{mu = {r Cos[\[Theta]], r Sin[\[Theta]]}}, With[{w = {a @@ mu, b @@ mu}, jac = D[mu, {{r, \[Theta]}}]}, Simplify[Transpose[jac] . w]]]`
```

$$
\begin{aligned}
\bigl((\mu^*\omega)(\partial_r),\; (\mu^*\omega)(\partial_\theta)\bigr) = {} & \{a(r \cos (\theta ),r \sin (\theta )) \cos (\theta )+b(r \cos (\theta ),r \sin (\theta )) \sin (\theta ),
\\ &\qquad r (b(r \cos (\theta ),r \sin (\theta )) \cos (\theta )-a(r \cos (\theta ),r \sin (\theta )) \sin (\theta ))\}
\end{aligned}
$$

{{< marginnote >}}Pullback of the ambient radial flux $2$-form $\omega = x\,dy\wedge dz + y\,dz\wedge dx + z\,dx\wedge dy$ in $\mathbb{R}^3$ along the unit-sphere embedding $\mu(\theta, \phi) = (\sin\theta\cos\phi, \sin\theta\sin\phi, \cos\theta)$ yields $\mu^*\omega = \sin\theta\,d\theta\wedge d\phi$!{{< /marginnote >}}

```js
await show`With[{mu = {Sin[\[Theta]] Cos[\[Phi]], Sin[\[Theta]] Sin[\[Phi]], Cos[\[Theta]]}}, With[{dth = D[mu, \[Theta]], dph = D[mu, \[Phi]]}, Simplify[mu . Cross[dth, dph]]]]`
```

$$
(\mu^*\omega)(\partial_\theta, \partial_\phi) = \sin (\theta )
$$

{{< marginnote >}}Checking naturality $d(\mu^*\theta) = \mu^*(d\theta)$ for a general 1-form $\theta = \alpha(x, y)\,dx + \beta(x, y)\,dy$ pulled back through a general smooth map $\mu(u, v) = (X(u, v), Y(u, v))$!{{< /marginnote >}}

```js
await show`With[{X = xMap[u, v], Y = yMap[u, v]}, With[{pb = {\[Alpha][X, Y] D[X, u] + \[Beta][X, Y] D[Y, u], \[Alpha][X, Y] D[X, v] + \[Beta][X, Y] D[Y, v]}, dTh = Derivative[1, 0][\[Beta]][X, Y] - Derivative[0, 1][\[Alpha]][X, Y], detJ = D[X, u] D[Y, v] - D[X, v] D[Y, u]}, Simplify[(D[pb[[2]], u] - D[pb[[1]], v]) - dTh detJ]]]`
```

$$
\bigl(d(\mu^*\theta) - \mu^*(d\theta)\bigr)(\partial_u, \partial_v) = 0
$$

{{< marginnote >}}Pushforward $\mu_* v$ of the radial vector field $v = \partial_x$ along a counterclockwise rotation $\mu(x, y) = (x\cos\alpha - y\sin\alpha, x\sin\alpha + y\cos\alpha)$ yields $\cos\alpha\,\partial_x + \sin\alpha\,\partial_y$ (independent of $(x, y)$).{{< /marginnote >}}

```js
await show`With[{rot = Function[{a, p}, {{Cos[a], -Sin[a]}, {Sin[a], Cos[a]}} . p]}, Simplify[(D[f @@ rot[\[Alpha], {x, y}], x]) /. Thread[{x, y} -> rot[-\[Alpha], {X, Y}]]]]`
```

$$
(\mu_* \partial_x)(f)(X, Y) = \sin (\alpha ) f^{(0,1)}(X,Y)+\cos (\alpha ) f^{(1,0)}(X,Y)
$$

## Exercises {#sec:overmap-exercises}

{{< thm kind="exercise" note="Exercise 6.1 — Velocities on a Globe (FDG p. 81)" label="ex:overmap-globe" >}}
A vehicle travels due east along a circle of constant colatitude $\theta_0$ on a spherical Earth of radius $R$ at constant angular rate of change of longitude $\dot\phi = \omega$.
(a) Using the spherical embedding $\mu_{\text{emb}} : S^2 \to \mathbb{R}^3$ and the curve differential $d\gamma(\partial/\partial t)$, compute the vehicle's actual ground speed $\|\dot{\mathbf{r}}\|$.
(b) What is the vehicle's speed measured on the conformal stereographic map (`S2-Riemann` equatorial plane), and what is the local map scale factor (ratio of map speed to ground speed) as a function of colatitude $\theta_0$?
{{< /thm >}}

{{< details summary="Solution" >}}
(a) Along $\gamma(t) = (\theta_0, \omega t)$, the pushed-forward position in $\mathbb{R}^3$ is $\mathbf{r}(t) = \bigl(R\sin\theta_0\cos\omega t,\, R\sin\theta_0\sin\omega t,\, R\cos\theta_0\bigr)$, so $\dot{\mathbf{r}}(t) = R\omega\sin\theta_0(-\sin\omega t, \cos\omega t, 0)$ and the ground speed is $v_{\text{ground}} = R\omega\sin\theta_0$.

(b) Under stereographic projection from the North Pole onto the equatorial plane, $\chi_{\text{Riem}}(\gamma(t)) = \bigl(\cot(\theta_0/2)\cos\omega t,\, \cot(\theta_0/2)\sin\omega t\bigr)$, which moves in a circle of radius $\rho = \cot(\theta_0/2)$ at speed $v_{\text{map}} = \omega\cot(\theta_0/2)$. The local conformal map scale factor is

$$
\frac{v_{\text{map}}}{v_{\text{ground}}} = \frac{\cot(\theta_0/2)}{R\sin\theta_0} = \frac{1}{2 R \sin^2(\theta_0/2)},
$$

which equals $\frac{1}{R}$ at the Equator ($\theta_0 = \pi/2$), shrinks to $\frac{1}{2R}$ at the South Pole ($\theta_0 = \pi$), and diverges as $\theta_0 \to 0^+$ approaching the North Pole.

{{< marginnote >}}Symbolic solution of FDG Exercise 6.1: computing ground speed on $S^2(R)$, stereographic map speed on `S2-Riemann`, and their exact conformal scale ratio for $0 < \theta_0 < \pi$, $R, \omega > 0$.{{< /marginnote >}}

```js
await show`With[{rEmb = {R Sin[\[Theta]0] Cos[\[Omega] t], R Sin[\[Theta]0] Sin[\[Omega] t], R Cos[\[Theta]0]}, rMap = {Cot[\[Theta]0/2] Cos[\[Omega] t], Cot[\[Theta]0/2] Sin[\[Omega] t]}}, With[{vG = FullSimplify[Norm[D[rEmb, t]], R > 0 && \[Omega] > 0 && 0 < \[Theta]0 < Pi && Element[t, Reals]], vM = FullSimplify[Norm[D[rMap, t]], \[Omega] > 0 && 0 < \[Theta]0 < Pi && Element[t, Reals]]}, {vG, vM, FullSimplify[vM/vG, R > 0 && \[Omega] > 0 && 0 < \[Theta]0 < Pi]}]]`
```

$$
\bigl\{v_{\text{ground}},\; v_{\text{map}},\; v_{\text{map}}/v_{\text{ground}}\bigr\} = \left\{R \omega  \sin (\text{$\theta $0}),\omega  \cot \left(\frac{\text{$\theta $0}}{2}\right),\frac{\cot \left(\frac{\text{$\theta $0}}{2}\right) \csc (\text{$\theta $0})}{R}\right\}
$$
{{< /details >}}

{{< thm kind="exercise" note="Companion Exercise — Pullback Along a Helix and Wedge Naturality" label="ex:overmap-helix" >}}
(a) Pull back the 1-form $\omega = -y\,dx + x\,dy + z\,dz$ on $\mathbb{R}^3$ along the circular helix $\gamma(t) = (R\cos t, R\sin t, b t)$ and verify reparameterization invariance under $t = \psi(s) = s^3$: $\int_0^1 (\gamma \circ \psi)^*\omega = \int_0^1 \gamma^*\omega$.
(b) For two general 1-forms $\alpha = \alpha_0 dx + \alpha_1 dy$ and $\beta = \beta_0 dx + \beta_1 dy$ on $\mathbb{R}^2$ and an arbitrary smooth map $\mu(u, v) = (X(u, v), Y(u, v))$, verify $\mu^*(\alpha \wedge \beta) = \mu^*\alpha \wedge \mu^*\beta$.
{{< /thm >}}

{{< details summary="Solution" >}}
(a) Evaluating $\omega(d\gamma(\partial_t)) = R^2 + b^2 t$ gives $\gamma^*\omega = (R^2 + b^2 t)\,dt$, whose integral over $[0, 1]$ is $R^2 + \frac{1}{2}b^2$, matching $\int_0^1 (R^2 + b^2 s^3)\cdot 3s^2\,ds$.
(b) Both $\mu^*(\alpha\wedge\beta)(\partial_u, \partial_v)$ and $(\mu^*\alpha \wedge \mu^*\beta)(\partial_u, \partial_v)$ equal $(\alpha_0\beta_1 - \alpha_1\beta_0)\det D\mu(u, v)$ by multiplicativity of the $2 \times 2$ determinant.

{{< marginnote >}}Computing $\gamma^*\omega$ on the helix and confirming identical integrals before and after the nonlinear reparameterization $t = s^3$.{{< /marginnote >}}

```js
await show`With[{gam = {R Cos[t], R Sin[t], b t}}, With[{pb = Simplify[{-gam[[2]], gam[[1]], gam[[3]]} . D[gam, t]]}, {pb, Integrate[pb, {t, 0, 1}], Integrate[(pb /. t -> s^3) D[s^3, s], {s, 0, 1}]}]]`
```

$$
\Bigl\{(\gamma^*\omega)(\partial_t),\; \int_0^1 \gamma^*\omega,\; \int_0^1 (\gamma\circ\psi)^*\omega\Bigr\} = \left\{R^2+b^2 t,\frac{b^2}{2}+R^2,\frac{b^2}{2}+R^2\right\}
$$

{{< marginnote >}}Checking $\mu^*(\alpha\wedge\beta) - (\mu^*\alpha \wedge \mu^*\beta) = 0$ for arbitrary 1-forms and an arbitrary smooth map $\mu(u, v) = (X(u,v), Y(u,v))$.{{< /marginnote >}}

```js
await show`With[{j = {{D[X[u, v], u], D[X[u, v], v]}, {D[Y[u, v], u], D[Y[u, v], v]}}, a = {a0, a1}, b = {b0, b1}}, With[{pa = Transpose[j].a, pb = Transpose[j].b}, Simplify[(a[[1]] b[[2]] - a[[2]] b[[1]]) Det[j] - (pa[[1]] pb[[2]] - pa[[2]] pb[[1]])]]]`
```

$$
\bigl(\mu^*(\alpha\wedge\beta) - \mu^*\alpha \wedge \mu^*\beta\bigr)(\partial_u, \partial_v) = 0
$$
{{< /details >}}
