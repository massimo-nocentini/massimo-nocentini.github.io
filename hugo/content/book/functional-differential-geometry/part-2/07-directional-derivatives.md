---
title: "Lie Derivatives, Covariant Derivatives, Parallel Transport, and Geodesics"
linkTitle: "Directional Derivatives"
weight: 70
label: "ch:derivatives"
---

{{< newthought "Differentiating a scalar function" />}} $f$ along a vector field $v$ is effortless because $f(m)$ and $f(m')$ are real numbers and can be subtracted. Differentiating a *vector field* $u$ along $v$, however, runs immediately into a geometric obstacle: $u\big|_m$ and $u\big|_{m'}$ live in *different* tangent spaces $T_m M$ and $T_{m'} M$, so no canonical subtraction exists. To compare them we must specify a **transport map** $F^v_\delta$ that moves the vector at $\varphi^v_\delta(m)$ back to $m$ before subtracting and dividing by $\delta$:

$$
\bigl(\mathcal{D}^F_v u\bigr)(f)(m) := \lim_{\delta \to 0} \frac{(F^v_\delta u)(f)(m) - u(f)(m)}{\delta}. \label{eq:deriv-unified}
$$

Sussman and Wisdom's signature pedagogical move in Chapter 7 is to construct **both** fundamental derivatives of differential geometry — the **Lie derivative** $\mathcal{L}_v$ and the **covariant derivative** $\nabla_v$ — from this single schema (`F->directional-derivative`).{{< cite "sussman2013" >}}

## The Lie Derivative and Cartan's Magic Formula {#sec:deriv-lie}

The first choice of transport needs *no extra structure* on the manifold at all: the vector field $v$ already generates its own flow $\varphi^v_\delta$, so we can pull the vector field $u$ back from $\varphi^v_\delta(m)$ to $m$ via the flow pushforward $F^v_\delta u = (\varphi^v_{-\delta})_* u = (\varphi^v_\delta)^* u$. Differentiating at $\delta = 0$ gives the **Lie derivative**.{{< index "Lie derivative" >}}

{{< definition note="Lie Derivative on Functions, Vector Fields, and Differential Forms" label="def:deriv-lie" >}}
For a smooth vector field $v$ with flow $\varphi^v_\delta$, the **Lie derivative** $\mathcal{L}_v$ acts on functions, vector fields, and $k$-forms via

$$
\begin{aligned}
\mathcal{L}_v f &= \left.\frac{d}{d\delta}\right|_{\delta=0} (\varphi^v_\delta)^* f = v(f), \\
\mathcal{L}_v w &= \left.\frac{d}{d\delta}\right|_{\delta=0} (\varphi^v_{-\delta})_* w = [v, w], \\
(\mathcal{L}_v \omega)(u_1, \dots, u_k) &= v\bigl(\omega(u_1, \dots, u_k)\bigr) - \sum_{i=1}^k \omega\bigl(u_1, \dots, [v, u_i], \dots, u_k\bigr).
\end{aligned}
\label{eq:deriv-lie}
$$
{{< /definition >}}

Notice a crucial distinction: $\mathcal{L}_v w = [v, w]$ depends on the *derivatives* of $v$ (it is not $C^\infty(M)$-linear in $v$); you must know $v$ in an entire open neighborhood to drag tensors along its flow. On differential forms, the Lie derivative obeys **Cartan's magic formula**.{{< index "Cartan's magic formula" >}}

{{< theorem note="Cartan's Magic Formula" label="thm:deriv-cartan" >}}
Let $\iota_X$ denote the **interior product** (contraction) of a $k$-form $\omega$ with a vector field $X$, defined by $(\iota_X \omega)(v_1, \dots, v_{k-1}) := \omega(X, v_1, \dots, v_{k-1})$ (and $\iota_X f = 0$ on $0$-forms). Then for every $k$-form $\omega$,

$$
\mathcal{L}_X \omega = d(\iota_X \omega) + \iota_X(d\omega). \label{eq:deriv-magic}
$$

Consequently, $\mathcal{L}_X$ commutes with the exterior derivative: $\mathcal{L}_X(d\omega) = d(\mathcal{L}_X \omega)$.
{{< /theorem >}}

{{< proof >}}
On a $0$-form $f$, $d(\iota_X f) + \iota_X(df) = 0 + df(X) = X(f) = \mathcal{L}_X f$. On a $1$-form $\theta$ evaluated on $Y$, using the Palais formula {{< eqref "eq:integration-palais" >}},

$$
\bigl(d(\iota_X \theta) + \iota_X(d\theta)\bigr)(Y) = Y(\theta(X)) + \bigl(X(\theta(Y)) - Y(\theta(X)) - \theta([X, Y])\bigr) = X(\theta(Y)) - \theta([X, Y]) = (\mathcal{L}_X \theta)(Y).
$$

Since both $\mathcal{L}_X$ and $D_X := d\iota_X + \iota_X d$ are degree-$0$ derivations of the exterior algebra that agree on $0$-forms and $1$-forms (and every $k$-form is locally a sum of wedge products of functions and $1$-forms), they agree on all $k$-forms. Finally, $d(\mathcal{L}_X\omega) = d(d\iota_X\omega + \iota_X d\omega) = d(\iota_X d\omega) = (d\iota_X + \iota_X d)(d\omega) = \mathcal{L}_X(d\omega)$ by $d^2 = 0$.
{{< /proof >}}

## Covariant Derivative and Cartan Connection Forms {#sec:deriv-covariant}

Unlike $\mathcal{L}_v$, a **covariant derivative**{{< index "covariant derivative" >}} $\nabla_v$ is required to be $C^\infty(M)$-linear in $v$ ($\nabla_{gv} u = g\,\nabla_v u$), so it depends only on the *value* of $v$ at $m$, not on how $v$ varies nearby. This requires supplying an additional geometric structure: a **connection**, represented in a basis $(e_i, \tilde{e}^i)$ by a matrix of **Cartan connection one-form fields**{{< index "Cartan connection forms" >}} $\varpi^i{}_j$ (with Christoffel coefficients $\Gamma^i{}_{jk}$ via $\varpi^i{}_j(e_k) = \Gamma^i{}_{jk}$).

{{< definition note="Covariant Derivative via Cartan Connection Forms" label="def:deriv-covariant" >}}
Given a basis $(e_i, \tilde{e}^i)$ and Cartan connection 1-forms $\varpi^i{}_j$, the covariant derivative of a vector field $u = u^i e_i$ along $v$ is

$$
\nabla_v u = \sum_{i=1}^n \left(v(u^i) + \sum_{j=1}^n \varpi^i{}_j(v)\, u^j\right) e_i, \label{eq:deriv-cov-vf}
$$

so that $\nabla_v e_j = \sum_i \varpi^i{}_j(v)\, e_i$. Extending by the Leibniz rule on contractions $\nabla_v(\tau(u)) = (\nabla_v\tau)(u) + \tau(\nabla_v u)$ gives the covariant derivative of a $1$-form $\tau$ and of a $k$-form $\omega$:

$$
(\nabla_v \tau)(u) = v\bigl(\tau(u)\bigr) - \tau(\nabla_v u), \qquad (\nabla_v \omega)(u_1, \dots, u_k) = v\bigl(\omega(u_1, \dots, u_k)\bigr) - \sum_{a=1}^k \omega(u_1, \dots, \nabla_v u_a, \dots, u_k). \label{eq:deriv-cov-form}
$$
{{< /definition >}}

{{< proposition note="Transformation Law for Cartan Forms (Non-Tensoriality)" label="prop:deriv-cartan-transform" >}}
Under a change of basis $e_j = \sum_i J^i{}_j e'_i$ with inverse $K = J^{-1}$, the Cartan 1-form matrix transforms inhomogeneously as (equation 7.63 of FDG):

$$
\varpi'(v) = J\, v(J^{-1}) + J\,\varpi(v)\,J^{-1}. \label{eq:deriv-cartan-trans}
$$
{{< /proposition >}}

{{< proof >}}
Requiring $\nabla_v u = \sum_i \bigl(v(u^i) + (\varpi(v)u)^i\bigr)e_i$ to equal $\sum_k \bigl(v(u'^k) + (\varpi'(v)u')^k\bigr)e'_k$ with $u' = J u$ and $e_i = J^k{}_i e'_k$, we compute

$$
v(u') = v(J u) = v(J)u + J v(u) = v(J)J^{-1} u' + J v(u) = -J v(J^{-1}) u' + J v(u),
$$

where $v(J)J^{-1} + J v(J^{-1}) = v(I) = 0$. Substituting $J v(u) = v(u') + J v(J^{-1}) u'$ into $J\bigl(v(u) + \varpi(v)u\bigr)$ yields $v(u') + \bigl(J v(J^{-1}) + J\varpi(v)J^{-1}\bigr)u'$, proving {{< eqref "eq:deriv-cartan-trans" >}}.
{{< /proof >}}

Because of the inhomogeneous term $J\,v(J^{-1})$, a connection that is identically zero in one basis ($\varpi_{\text{rect}} = 0$ on flat $\mathbb{R}^2$) acquires *nonzero* Christoffel symbols in polar coordinates: $\Gamma^r{}_{\theta\theta} = -r$ and $\Gamma^\theta{}_{r\theta} = \Gamma^\theta{}_{\theta r} = 1/r$!

## Parallel Transport and Geodesic Motion {#sec:deriv-parallel}

A vector field $u$ over a curve $\gamma : \mathbb{R} \to M$ is **parallel-transported**{{< index "parallel transport" >}} along $\gamma$ when $\nabla^\gamma_{\partial/\partial t} u = 0$, i.e., in coordinates $q(t) = (\chi\circ\gamma)(t)$:

$$
\dot{u}^i(t) + \sum_{j,k=1}^n \Gamma^i{}_{jk}\bigl(q(t)\bigr)\, u^j(t)\, \dot{q}^k(t) = 0. \label{eq:deriv-pt}
$$

Transporting a unit tangent vector around a circle of constant colatitude $\theta_0$ on $S^2$ ($\theta(t) = \theta_0$, $\phi(t) = t$, $t \in [0, 2\pi]$) with $\Gamma^\theta{}_{\phi\phi} = -\sin\theta_0\cos\theta_0$ and $\Gamma^\phi{}_{\theta\phi} = \cot\theta_0$ gives the linear ODE system

$$
\dot{u}^\theta - \sin\theta_0\cos\theta_0\, u^\phi = 0, \qquad \dot{u}^\phi + \cot\theta_0\, u^\theta = 0.
$$

Eliminating $u^\phi$ gives the harmonic oscillator $\ddot{u}^\theta + (\cos^2\theta_0)\, u^\theta = 0$! Thus after one full circuit $\phi : 0 \to 2\pi$, the transported vector rotates by angle $2\pi\cos\theta_0$ relative to the local $(\hat{e}_\theta, \hat{e}_\phi)$ frame — an intrinsic holonomy defect of $\Delta\alpha = 2\pi(1 - \cos\theta_0)$, equal to the solid angle (spherical cap area!) enclosed by the latitude circle. At the Equator ($\theta_0 = \pi/2$), $\cos\theta_0 = 0$: the Equator is a **geodesic** ($\nabla^\gamma_{\partial_t} d\gamma(\partial_t) = 0$), so its tangent vector stays parallel to itself with zero rotation relative to the curve!

{{< fig src="images/functional-differential-geometry/derivatives-holonomy.svg" label="fig:deriv-holonomy" alt="Two side-by-side panels illustrating parallel transport on the unit 2-sphere. Left: a sphere showing a latitude circle at colatitude theta_0 = pi/3 with tangent vectors parallel-transported around the circle returning rotated by 2 pi cos(theta_0) = pi radians. Right: plot of the holonomy defect Delta alpha = 2 pi (1 - cos theta_0) versus colatitude theta_0 from 0 to pi, highlighting theta_0 = 0 (zero area), theta_0 = pi/3 (defect pi), and theta_0 = pi/2 (equator, solid angle 2 pi)." short="Parallel-transport holonomy around latitude circles on S^2" >}}Parallel-transport holonomy on $S^2$. Left: carrying a tangent vector once around the latitude circle $\theta = \theta_0$ rotates it by $2\pi\cos\theta_0$ relative to the meridian-parallel frame (for $\theta_0 = \pi/3$, a full reversal by $\pi$). Right: the geometric holonomy defect $\Delta\alpha(\theta_0) = 2\pi(1 - \cos\theta_0)$ equals the spherical area of the polar cap above colatitude $\theta_0$, vanishing smoothly at the pole ($\theta_0 \to 0$) and reaching $2\pi$ (the hemisphere area) at the geodesic Equator ($\theta_0 = \pi/2$). Computed and drawn by the Wolfram kernel.{{< /fig >}}

## In Wolfram Language {#sec:deriv-wl}

We verify Cartan's magic formula on $\mathbb{R}^3$ for a general 2-form and literal vector fields (Section 7.1 of FDG), the inhomogeneous Cartan transformation $\varpi_{\text{rect}} = 0 \mapsto \varpi_{\text{polar}}$ on flat $\mathbb{R}^2$, covariant differentiation of `circular` on $\mathbb{R}^2$ in both rectangular and polar coordinates, and the exact closed-form parallel transport solution along a latitude circle on $S^2$.

{{< marginnote >}}Pure Lie-derivative operator `lie2Form` on an antisymmetric $2$-form $W_{ij}$ along a vector field $X$ in $\mathbb{R}^3$ via $(\mathcal{L}_X W)_{ij} = X^k \partial_k W_{ij} + W_{kj}\partial_i X^k + W_{ik}\partial_j X^k$.{{< /marginnote >}}

```js
const lie2Form = await show`Function[{vars, xV, w}, Table[Sum[xV[[k]] D[w[[i, j]], vars[[k]]] + w[[k, j]] D[xV[[k]], vars[[i]]] + w[[i, k]] D[xV[[k]], vars[[j]]], {k, 3}], {i, 3}, {j, 3}]]`
```

$$
\begin{aligned}
\mathcal{L}_X W = {} & \{\text{vars},\text{xV},w\}\mapsto \text{Table}\left[\sum _k^3 \left(\text{xV}[[k]] \frac{\partial w[[i,j]]}{\partial \text{vars}[[k]]}\right.\right.
\\ &\qquad \left.\left.+w[[k,j]] \frac{\partial \text{xV}[[k]]}{\partial \text{vars}[[i]]}+w[[i,k]] \frac{\partial \text{xV}[[k]]}{\partial \text{vars}[[j]]}\right),\{i,3\},\{j,3\}\right]
\end{aligned}
$$

{{< marginnote >}}Checking Cartan's magic formula {{< eqref "eq:deriv-magic" >}} $\mathcal{L}_X\omega = d(\iota_X\omega) + \iota_X(d\omega)$ on $\mathbb{R}^3$ for a general $2$-form $\omega = a\,dx\wedge dy + b\,dy\wedge dz + c\,dz\wedge dx$ and arbitrary literal $X$ (FDG p. 93).{{< /marginnote >}}

```js
await show`With[{vars = {x, y, z}, xV = {x1[x, y, z], x2[x, y, z], x3[x, y, z]}, w = {{0, a[x, y, z], -c[x, y, z]}, {-a[x, y, z], 0, b[x, y, z]}, {c[x, y, z], -b[x, y, z], 0}}}, With[{ixW = Table[Sum[xV[[k]] w[[k, j]], {k, 3}], {j, 3}], divW = D[b[x, y, z], x] + D[c[x, y, z], y] + D[a[x, y, z], z]}, With[{dIxW = Table[D[ixW[[j]], vars[[i]]] - D[ixW[[i]], vars[[j]]], {i, 3}, {j, 3}], ixDW = {{0, divW xV[[3]], -divW xV[[2]]}, {-divW xV[[3]], 0, divW xV[[1]]}, {divW xV[[2]], -divW xV[[1]], 0}}}, Simplify[${lie2Form}[vars, xV, w] - (dIxW + ixDW)]]]]`
```

$$
\mathcal{L}_X\omega - \bigl(d(\iota_X\omega) + \iota_X(d\omega)\bigr) = \left(
\begin{array}{ccc}
 0 & 0 & 0 \\
 0 & 0 & 0 \\
 0 & 0 & 0 \\
\end{array}
\right)
$$

{{< marginnote >}}Cartan transformation law {{< eqref "eq:deriv-cartan-trans" >}}: transforming the flat Euclidean connection $\varpi_{\text{rect}} = 0$ into polar coordinates via $\varpi_{\text{polar}}(\partial_k) = J\,\partial_k(J^{-1})$ produces $\Gamma^r{}_{\theta\theta} = -r$ and $\Gamma^\theta{}_{r\theta} = \Gamma^\theta{}_{\theta r} = 1/r$!{{< /marginnote >}}

```js
await show`With[{jInv = {{Cos[\[Theta]], -r Sin[\[Theta]]}, {Sin[\[Theta]], r Cos[\[Theta]]}}}, With[{j = Simplify[Inverse[jInv]]}, Simplify[Table[j . D[jInv, v], {v, {r, \[Theta]}}]]]]`
```

$$
\bigl\{\varpi_{\text{polar}}(\partial_r),\; \varpi_{\text{polar}}(\partial_\theta)\bigr\} = \left\{\left(
\begin{array}{cc}
 0 & 0 \\
 0 & \frac{1}{r} \\
\end{array}
\right),\left(
\begin{array}{cc}
 0 & -r \\
 \frac{1}{r} & 0 \\
\end{array}
\right)\right\}
$$

{{< marginnote >}}Covariant derivative of the circular vector field $v_{\text{circ}} = x\partial_y - y\partial_x = \partial_\theta$ along itself on flat $\mathbb{R}^2$: both rectangular ($\varpi = 0$) and polar ($\Gamma^r{}_{\theta\theta} = -r$) connections yield the identical centripetal vector $-x\partial_x - y\partial_y = -r\partial_r$!{{< /marginnote >}}

```js
await show`With[{rectComp = {-y D[-y, x] + x D[-y, y], -y D[x, x] + x D[x, y]}, polarComp = {0 + (-r) 1, 0 + 0}, jInv = {{Cos[\[Theta]], -r Sin[\[Theta]]}, {Sin[\[Theta]], r Cos[\[Theta]]}}}, Simplify[{rectComp, polarComp, (rectComp /. {x -> r Cos[\[Theta]], y -> r Sin[\[Theta]]}) - jInv . polarComp}]]`
```

$$
\bigl\{\nabla_{v_{\text{circ}}} v_{\text{circ}}\big|_{\text{rect}},\; \nabla_{v_{\text{circ}}} v_{\text{circ}}\big|_{\text{polar}},\; \text{discrepancy}\bigr\} = \left(
\begin{array}{cc}
 -x & -y \\
 -r & 0 \\
 0 & 0 \\
\end{array}
\right)
$$

{{< marginnote >}}Exact symbolic parallel transport along the latitude circle $\theta = \theta_0$, $\phi(t) = t$ on $S^2$ starting from the southward unit vector $(u^\theta(0), u^\phi(0)) = (1, 0)$: after $t = 2\pi$ the angle in the orthonormal frame $(\hat{e}_\theta, \hat{e}_\phi)$ has rotated by $2\pi\cos\theta_0$!{{< /marginnote >}}

```js
await show`With[{sol = First[DSolve[{ut'[t] - Sin[\[Theta]0] Cos[\[Theta]0] up[t] == 0, up'[t] + Cot[\[Theta]0] ut[t] == 0, ut[0] == 1, up[0] == 0}, {ut[t], up[t]}, t]]}, FullSimplify[ExpToTrig[{ut[t], Sin[\[Theta]0] up[t]} /. sol], 0 < \[Theta]0 < Pi/2]]`
```

$$
\bigl(u^{\hat\theta}(t),\; u^{\hat\phi}(t)\bigr) = \{\cos (t \cos (\text{$\theta $0})),-\sin (t \cos (\text{$\theta $0}))\}
$$

{{< marginnote >}}Checking that a tilted great circle on $S^2$ (formed by rotating the equator by tilt angle $\alpha$ about the $x$-axis) satisfies the spherical geodesic equations identically!{{< /marginnote >}}

```js
await show`With[{th = ArcCos[Sin[\[Alpha]] Sin[t]], ph = ArcTan[Cos[t], Cos[\[Alpha]] Sin[t]]}, FullSimplify[{D[th, {t, 2}] - Sin[th] Cos[th] D[ph, t]^2, D[ph, {t, 2}] + 2 Cot[th] D[th, t] D[ph, t]}, 0 < \[Alpha] < Pi/2 && 0 < t < Pi/2]]`
```

$$
\bigl(\nabla^{\gamma_{\text{tilted}}}_{\partial_t} d\gamma_{\text{tilted}}(\partial_t)\bigr)^{\theta, \phi} = \{0,0\}
$$

## Exercises {#sec:deriv-exercises}

{{< thm kind="exercise" note="Exercise 7.1 — Hamiltonian Evolution of Geodesics on S²" label="ex:deriv-ham" >}}
Compute the Hamiltonian $H(\theta, \phi, p_\theta, p_\phi)$ corresponding to the unit-sphere Lagrangian $L = \frac{1}{2}\dot\theta^2 + \frac{1}{2}\sin^2\theta\,\dot\phi^2$ via the Legendre transform.
(a) Form the Hamiltonian phase-space vector field $v_H$ on $(t, \theta, \phi, p_\theta, p_\phi)$-space and verify that $v_H(H) = 0$ and $v_H(p_\phi) = 0$.
(b) Obtain the first terms of the Taylor series for the geodesic evolution $(\theta(t), \phi(t))$ by exponentiating the Lie derivative $e^{t\,v_H}$.
{{< /thm >}}

{{< details summary="Solution" >}}
(a) The conjugate momenta are $p_\theta = \dot\theta$ and $p_\phi = \sin^2\theta\,\dot\phi$, yielding $H = \frac{1}{2} p_\theta^2 + \frac{p_\phi^2}{2\sin^2\theta}$. Hamilton's vector field $v_H = \partial_t + p_\theta\partial_\theta + \frac{p_\phi}{\sin^2\theta}\partial_\phi + \frac{p_\phi^2\cos\theta}{\sin^3\theta}\partial_{p_\theta}$ conserves $p_\phi$ (since $\phi$ is cyclic) and $H$ ($v_H(H) = 0$).

(b) Exponentiating $v_H$ to second order gives $\theta(t) = \theta_0 + p_\theta t + \frac{1}{2}\frac{p_\phi^2\cos\theta_0}{\sin^3\theta_0} t^2 + O(t^3)$ and $\phi(t) = \phi_0 + \frac{p_\phi}{\sin^2\theta_0} t - \frac{p_\theta p_\phi\cos\theta_0}{\sin^3\theta_0} t^2 + O(t^3)$ — the exact geodesic acceleration $\ddot\theta = \sin\theta\cos\theta\,\dot\phi^2$ and $\ddot\phi = -2\cot\theta\,\dot\theta\dot\phi$ expressed in canonical momenta!

{{< marginnote >}}Hamilton's equations, conservation of $p_\phi$ and $H$, and the order-$2$ Lie-series evolution $e^{t v_H}(\theta, \phi)$ on $T^*S^2$ (FDG Exercise 7.1).{{< /marginnote >}}

```js
const vhSphere = await show`Function[f, pth D[f, \[Theta]] + (pph/Sin[\[Theta]]^2) D[f, \[Phi]] + (pph^2 Cos[\[Theta]]/Sin[\[Theta]]^3) D[f, pth]]`
```

$$
v_H = f\mapsto \text{pth} \frac{\partial f}{\partial \theta }+\frac{\text{pph} \frac{\partial f}{\partial \phi }}{\sin ^2(\theta )}+\frac{\left(\text{pph}^2 \cos (\theta )\right) \frac{\partial f}{\partial \text{pth}}}{\sin ^3(\theta )}
$$

{{< marginnote >}}Evaluating $v_H(p_\phi)$, $v_H(H)$, and the order-$2$ Taylor evolution $\sum_{k=0}^2 \frac{t^k}{k!} v_H^k(\theta, \phi)$.{{< /marginnote >}}

```js
await show`{Simplify[${vhSphere}[pph]], Simplify[${vhSphere}[(1/2) pth^2 + pph^2/(2 Sin[\[Theta]]^2)]], Simplify[Map[Function[c, Sum[(t^k/k!) Nest[${vhSphere}, c, k], {k, 0, 2}]], {\[Theta], \[Phi]}]]}`
```

$$
\begin{aligned}
\bigl\{v_H(p_\phi),\; v_H(H),\; E^{(2)}_{t, v_H}(\theta, \phi)\bigr\} = {} & \left\{0,0,\left\{\text{pth} t+\theta +\frac{1}{2} \text{pph}^2 t^2 \cot (\theta ) \csc ^2(\theta ),\right.\right.
\\ &\qquad \left.\left.\phi +\text{pph} t (1-\text{pth} t \cot (\theta )) \csc ^2(\theta )\right\}\right\}
\end{aligned}
$$
{{< /details >}}

{{< thm kind="exercise" note="Exercise 7.2 — Lie Derivative and Covariant Derivative" label="ex:deriv-lie-cov" >}}
How are the Lie derivative and the covariant derivative related (FDG p. 113)?
(a) Prove that for every nonvanishing vector field $v$ there exists (locally) a connection $\nabla$ such that $\nabla_v = \mathcal{L}_v$ on all tensor fields.
(b) Prove that no single connection $\nabla$ can satisfy $\nabla_v = \mathcal{L}_v$ for *every* vector field $v$, and show that for a torsion-free connection the discrepancy on a 1-form $\omega$ is $(\mathcal{L}_v \omega - \nabla_v \omega)(u) = \omega(\nabla_u v)$.
{{< /thm >}}

{{< details summary="Solution" >}}
(a) By the flow-box (straightening) theorem, around any point where $v \ne 0$ there exists a local chart $(x^1, \dots, x^n)$ in which $v = \partial/\partial x^1$. Defining the flat connection $\nabla$ in this chart by $\Gamma^i{}_{jk} = 0$ gives $\nabla_v(\partial/\partial x^j) = 0 = [\partial/\partial x^1, \partial/\partial x^j] = \mathcal{L}_v(\partial/\partial x^j)$ and $\nabla_v f = v(f) = \mathcal{L}_v f$; since both $\nabla_v$ and $\mathcal{L}_v$ are tensor derivations commuting with contractions, $\nabla_v = \mathcal{L}_v$ identically for this fixed $v$.

(b) No single connection can satisfy $\nabla_v = \mathcal{L}_v$ for all $v$ because $\nabla_{gv} u = g\,\nabla_v u$ is $C^\infty(M)$-linear in $v$, whereas $\mathcal{L}_{gv} u = [gv, u] = g\,[v, u] - u(g)\,v = g\,\mathcal{L}_v u - u(g)\,v$ picks up the derivative term $-u(g)\,v$ whenever $u(g) \ne 0$. On a $1$-form $\omega$ under any torsion-free connection, $(\mathcal{L}_v\omega - \nabla_v\omega)(u) = \omega(\nabla_v u - [v, u]) = \omega(\nabla_u v)$.

{{< marginnote >}}Verifying both the obstruction $\mathcal{L}_{gv} u - g\mathcal{L}_v u = -u(g)v$ (part b) and the torsion-free discrepancy $(\mathcal{L}_v\omega - \nabla_v\omega)(u) = \omega(\nabla_u v)$ on $\mathbb{R}^2$.{{< /marginnote >}}

```js
await show`With[{v = {v1[x, y], v2[x, y]}, u = {u1[x, y], u2[x, y]}, w = {w1[x, y], w2[x, y]}, vars = {x, y}, g = gf[x, y]}, With[{dir = Function[{a, b}, Table[Sum[a[[k]] D[b[[i]], vars[[k]]], {k, 2}], {i, 2}]], val = w.u}, With[{lie = Sum[v[[k]] D[val, vars[[k]]], {k, 2}] - w.(dir[v, u] - dir[u, v]), cov = Sum[v[[k]] D[val, vars[[k]]], {k, 2}] - w.dir[v, u], obstr = (dir[g v, u] - dir[u, g v]) - g (dir[v, u] - dir[u, v]) + (Sum[u[[k]] D[g, vars[[k]]], {k, 2}]) v}, Simplify[{obstr, (lie - cov) - w.dir[u, v]}]]]]`
```

$$
\bigl\{\mathcal{L}_{gv}u - g\mathcal{L}_v u + u(g)v,\; (\mathcal{L}_v\omega - \nabla_v\omega)(u) - \omega(\nabla_u v)\bigr\} = \{\{0,0\},0\}
$$
{{< /details >}}
