---
title: "Riemann Curvature, Torsion, Geodesic Deviation, and Bianchi Identities"
linkTitle: "Curvature"
weight: 80
label: "ch:curvature"
---

{{< newthought "Curvature is the failure of parallel transport" />}} to return a vector to itself after traversing an infinitesimal closed loop. In Chapter 8 of *Functional Differential Geometry*, Sussman and Wisdom define the **Riemann curvature operator** directly from non-commuting covariant derivatives, prove via explicit ODE transport around an infinitesimal parallelogram that it measures the exact loop holonomy, introduce the **Ricci tensor** and **torsion**, derive **geodesic deviation** on the sphere, and verify both **Bianchi identities** — all still *without* assuming a metric!{{< cite "sussman2013,misner1973,carroll2003" >}}

## The Riemann Curvature Operator and Tensor {#sec:curv-riemann}

{{< definition note="Riemann Curvature, Ricci Tensor, and Torsion (FDG / MTW Convention)" label="def:curv-riemann" >}}
Given a covariant derivative $\nabla$ on a manifold $M$:

1. The **Riemann curvature operator**{{< index "Riemann curvature operator" >}} acting on vector fields $w, v$ is

$$
R(w, v) := [\nabla_w, \nabla_v] - \nabla_{[w, v]} = \nabla_w \nabla_v - \nabla_v \nabla_w - \nabla_{[w, v]}. \label{eq:curv-rop}
$$

2. The **Riemann $(1, 3)$-tensor**{{< index "Riemann curvature tensor" >}} evaluated on a 1-form $\omega$ and three vector fields $u, w, v$ is

$$
R(\omega, u, w, v) := \omega\bigl(R(w, v)\, u\bigr). \label{eq:curv-rtensor}
$$

In a coordinate basis $(\partial_i, dx^i)$ with Christoffel symbols $\Gamma^a{}_{bc}$ (where $\nabla_{\partial_c}\partial_b = \Gamma^a{}_{bc}\partial_a$), its components $R^a{}_{bcd} := R(dx^a, \partial_b, \partial_c, \partial_d)$ read

$$
R^a{}_{bcd} = \partial_c \Gamma^a{}_{bd} - \partial_d \Gamma^a{}_{bc} + \sum_{e=1}^n \bigl(\Gamma^a{}_{ec}\Gamma^e{}_{bd} - \Gamma^a{}_{ed}\Gamma^e{}_{bc}\bigr). \label{eq:curv-comp}
$$

3. The **Ricci tensor**{{< index "Ricci tensor" >}} is the trace over the first and third slots of $R$:

$$
\operatorname{Ric}(u, v) := \sum_{i=1}^n R(\tilde{e}^i, u, e_i, v) \qquad \bigl(\operatorname{Ric}_{bd} = \sum_{a=1}^n R^a{}_{bad}\bigr). \label{eq:curv-ricci}
$$

4. The **torsion vector**{{< index "torsion" >}} and **torsion tensor** are

$$
T(u, v) := \nabla_u v - \nabla_v u - [u, v], \qquad \tau(\omega, u, v) := \omega\bigl(T(u, v)\bigr). \label{eq:curv-torsion}
$$
{{< /definition >}}

Even though {{< eqref "eq:curv-rop" >}} looks like a second-order differential operator on $u$, both $R(\omega, u, w, v)$ and $\tau(\omega, u, v)$ are strictly $C^\infty(M)$-multilinear in *all* arguments — they are genuine **tensor fields** (Appendix C of FDG): multiplying any argument by a smooth function $f$ simply pulls $f$ straight outside!

On the unit two-sphere $S^2$ with $\Gamma^\theta{}_{\phi\phi} = -\sin\theta\cos\theta$ and $\Gamma^\phi{}_{\theta\phi} = \Gamma^\phi{}_{\phi\theta} = \cot\theta$, only four of the sixteen coordinate components of $R$ are nonzero (equation 8.3 of FDG):

$$
R(d\theta, \partial_\phi, \partial_\theta, \partial_\phi) = \sin^2\theta, \quad R(d\theta, \partial_\phi, \partial_\phi, \partial_\theta) = -\sin^2\theta, \quad R(d\phi, \partial_\theta, \partial_\theta, \partial_\phi) = -1, \quad R(d\phi, \partial_\theta, \partial_\phi, \partial_\theta) = 1.
$$

Contracting on the first and third slots gives the Ricci tensor of $S^2$: $\operatorname{Ric}(\partial_\theta, \partial_\theta) = R(d\phi, \partial_\theta, \partial_\phi, \partial_\theta) = 1$, $\operatorname{Ric}(\partial_\phi, \partial_\phi) = R(d\theta, \partial_\phi, \partial_\theta, \partial_\phi) = \sin^2\theta$, and zero off-diagonal — identically equal to the unit-sphere metric $g_{S^2}$!

## Explicit Loop Transport and Geodesic Deviation {#sec:curv-deviation}

Transporting a vector $u$ around an infinitesimal parallelogram spanned by $\epsilon_1 v$ and $\epsilon_2 w$ (solving $\dot{u}^i = -\varpi^i{}_j(\dot\sigma)u^j$ along all four edges and expanding to order $\epsilon_1\epsilon_2$) produces a net change $\Delta u = \epsilon_1\epsilon_2\, R(w, v)u + O(\epsilon^3)$, confirming geometrically why $R(w, v)$ is the curvature.

Curvature also governs how neighboring geodesics accelerate toward or away from each other. Consider a smooth one-parameter family of geodesics $\gamma(s, t)$ where $T = \partial/\partial t$ is the geodesic tangent ($\nabla_T T = 0$) and $U = \partial/\partial s$ is the separation vector field ($[U, T] = 0$).

{{< theorem note="Geodesic Deviation (Jacobi Equation)" label="thm:curv-jacobi" >}}
For any smooth family of geodesics with tangent field $T$ ($\nabla_T T = 0$) and commuting separation field $U$ ($[U, T] = 0$) under a torsion-free connection ($T_{\text{tors}} = 0$),

$$
\nabla_T \nabla_T U + R(U, T)\, T = 0 \qquad\Longleftrightarrow\qquad \omega(\nabla_T\nabla_T U) + R(\omega, T, U, T) = 0 \quad \forall\,\omega. \label{eq:curv-jacobi}
$$
{{< /theorem >}}

{{< proof >}}
Since $[T, U] = 0$ and the connection is torsion-free, $\nabla_T U - \nabla_U T = [T, U] = 0$, so $\nabla_T U = \nabla_U T$. Applying $\nabla_T$ again and using the definition $R(U, T) = \nabla_U\nabla_T - \nabla_T\nabla_U - \nabla_{[U, T]}$ together with $\nabla_T T = 0$ gives

$$
\nabla_T \nabla_T U = \nabla_T \nabla_U T = \nabla_U \nabla_T T - R(U, T)\, T - \nabla_{[U, T]} T = -R(U, T)\, T.
$$

Pairing both sides with an arbitrary 1-form $\omega$ and recalling FDG's slot order $R(\omega, T, U, T) = \omega(R(U, T)T)$ immediately yields $\omega(\nabla_T \nabla_T U) + R(\omega, T, U, T) = 0$ (equation 8.29 of FDG).
{{< /proof >}}

Look how catching the exact slot order in the proof — $R(\omega, T, U, T) = \omega(R(U, T)T)$ — prevents the classic sign blunder in geodesic deviation! On $S^2$, meridians accelerate *toward* each other ($\nabla_T\nabla_T U = -U$, positive curvature); on the **pseudosphere**{{< index "pseudosphere" >}} (tractroid, Exercise 8.2), geodesics accelerate *away* from each other (constant negative Gaussian curvature $K = -1$).

{{< fig src="images/functional-differential-geometry/curvature-surfaces.svg" label="fig:curv-surfaces" alt="Two side-by-side 3D surface plots contrasting constant positive and constant negative curvature. Left: the unit 2-sphere S^2 (K = +1) with red meridians leaving the North Pole, separating to the Equator, and reconverging at the South Pole. Right: the pseudosphere (tractroid, K = -1) embedded in R^3 via (sech t cos theta, sech t sin theta, t - tanh t) with diverging meridians and horn-shaped geometry." short="Constant positive curvature (sphere) versus constant negative curvature (pseudosphere)" >}}Geometric meaning of curvature sign. Left: on the unit sphere $S^2$ ($K = +1$), neighboring meridians decelerate toward one another according to $\nabla_T\nabla_T U = -U$. Right: on the pseudosphere / tractroid of Exercise 8.2 ($K = -1$), embedded by $(\operatorname{sech} t\cos\theta, \operatorname{sech} t\sin\theta, t - \tanh t)$, negative curvature drives neighboring geodesics apart. Computed and drawn by the Wolfram kernel.{{< /fig >}}

## The First and Second Bianchi Identities {#sec:curv-bianchi}

For any **torsion-free** connection ($\Gamma^a{}_{bc} = \Gamma^a{}_{cb}$), the Riemann tensor satisfies two universal cyclic identities (equations 8.32–8.33 of FDG), expressed via the cyclic-sum operator $\mathfrak{S}_{X,Y,Z} F(X, Y, Z) := F(X, Y, Z) + F(Y, Z, X) + F(Z, X, Y)$:

{{< theorem note="Algebraic (First) and Differential (Second) Bianchi Identities" label="thm:curv-bianchi" >}}
For any torsion-free connection $\nabla$, 1-form $\omega$, and vector fields $V, X, Y, Z$:

1. **First (algebraic) Bianchi identity:**{{< index "Bianchi identities" >}}

$$
R(\omega, X, Y, Z) + R(\omega, Y, Z, X) + R(\omega, Z, X, Y) = 0. \label{eq:curv-bianchi1}
$$

2. **Second (differential) Bianchi identity:**

$$
(\nabla_X R)(\omega, V, Y, Z) + (\nabla_Y R)(\omega, V, Z, X) + (\nabla_Z R)(\omega, V, X, Y) = 0. \label{eq:curv-bianchi2}
$$
{{< /theorem >}}

{{< proof >}}
At any point $m$ choose local normal coordinates (or expand directly in coordinate components with $\Gamma^a{}_{bc} = \Gamma^a{}_{cb}$). For {{< eqref "eq:curv-bianchi1" >}}, in {{< eqref "eq:curv-comp" >}}, the cyclic sum over $(b, c, d)$ pairs $+\partial_c \Gamma^a{}_{bd}$ against $-\partial_c \Gamma^a{}_{db} = -\partial_c \Gamma^a{}_{bd}$ and pairs $+\Gamma^a{}_{ec}\Gamma^e{}_{bd}$ against $-\Gamma^a{}_{ec}\Gamma^e{}_{db}$, cancelling every term identically. For {{< eqref "eq:curv-bianchi2" >}}, apply the operator Jacobi identity $\mathfrak{S}_{X,Y,Z} \bigl[\nabla_X, [\nabla_Y, \nabla_Z]\bigr] = 0$ on coordinate basis fields where all brackets vanish: $\mathfrak{S}_{X,Y,Z} [\nabla_X, R(Y, Z)] = 0$, which is precisely $\mathfrak{S}_{X,Y,Z} (\nabla_X R)(Y, Z) = 0$.
{{< /proof >}}

When the connection carries nonzero **torsion** $T(X, Y) = \nabla_X Y - \nabla_Y X - [X, Y]$ (FDG page 131), both identities acquire explicit torsion terms under the cyclic sum $\mathfrak{S}_{X,Y,Z}$:

$$
\begin{aligned}
\mathfrak{S}_{X,Y,Z}\Bigl(R(\omega, X, Y, Z) - \omega\bigl(T(T(X, Y), Z)\bigr) - (\nabla_X \tau)(\omega, Y, Z)\Bigr) &= 0, \\
\mathfrak{S}_{X,Y,Z}\Bigl((\nabla_X R)(\omega, V, Y, Z) + R\bigl(\omega, V, T(X, Y), Z\bigr)\Bigr) &= 0.
\end{aligned}
\label{eq:curv-bianchi-torsion}
$$

## In Wolfram Language {#sec:curv-wl}

We first define a reusable pure Riemann-tensor engine `riemOf` as a `const` one-liner, then apply it to $S^2$ (confirming all 16 components of FDG equation 8.3 and its Ricci tensor), geodesic deviation on $S^2$ meridians, the torsion-free First and Second Bianchi identities, the **torsionful First and Second Bianchi identities** {{< eqref "eq:curv-bianchi-torsion" >}} for a completely general non-symmetric connection $\Gamma^a{}_{bc}$, and the pseudosphere of Exercise 8.2!

{{< marginnote >}}Reusable pure Riemann $(1,3)$-tensor engine `riemOf` from coordinates `vars` and Christoffel array $\Gamma^a{}_{bc}$ via {{< eqref "eq:curv-comp" >}}.{{< /marginnote >}}

```js
const riemOf = await show`Function[{vars, gam}, With[{n = Length[vars]}, Simplify[Table[D[gam[[a, b, d]], vars[[c]]] - D[gam[[a, b, c]], vars[[d]]] + Sum[gam[[a, e, c]] gam[[e, b, d]] - gam[[a, e, d]] gam[[e, b, c]], {e, n}], {a, n}, {b, n}, {c, n}, {d, n}]]]]`
```

$$
\begin{aligned}
R^a{}_{bcd}[\Gamma] = {} & \{\text{vars},\text{gam}\}\mapsto \text{With}\left[\{n=\text{Length}[\text{vars}]\},\text{Simplify}\left[\text{Table}\left[\frac{\partial \text{gam}[[a,b,d]]}{\partial \text{vars}[[c]]}-\frac{\partial \text{gam}[[a,b,c]]}{\partial \text{vars}[[d]]}\right.\right.\right.
\\ &\qquad \left.\left.\left.+\sum _e^n (\text{gam}[[a,e,c]] \text{gam}[[e,b,d]]-\text{gam}[[a,e,d]] \text{gam}[[e,b,c]]),\{a,n\},\{b,n\},\{c,n\},\{d,n\}\right]\right]\right]
\end{aligned}
$$

{{< marginnote >}}Full $2\times 2\times 2\times 2$ Riemann tensor $R^a{}_{bcd}$ and Ricci tensor $\operatorname{Ric}_{bd}$ of $S^2$ computed via `${riemOf}`, matching FDG equation (8.3) and Exercise 8.1.{{< /marginnote >}}

```js
await show`With[{riem = ${riemOf}[{\[Theta], \[Phi]}, {{{0, 0}, {0, -Sin[\[Theta]] Cos[\[Theta]]}}, {{0, Cot[\[Theta]]}, {Cot[\[Theta]], 0}}}]}, {{riem[[1, 2, 1, 2]], riem[[1, 2, 2, 1]], riem[[2, 1, 1, 2]], riem[[2, 1, 2, 1]]}, Simplify[Table[Sum[riem[[a, b, a, d]], {a, 2}], {b, 2}, {d, 2}]]}]`
```

$$
\bigl\{(R^\theta{}_{\phi\theta\phi},\; R^\theta{}_{\phi\phi\theta},\; R^\phi{}_{\theta\theta\phi},\; R^\phi{}_{\theta\phi\theta}),\; \operatorname{Ric}_{S^2}\bigr\} = \left\{\left\{\sin ^2(\theta ),-\sin ^2(\theta ),-1,1\right\},\left(
\begin{array}{cc}
 1 & 0 \\
 0 & \sin ^2(\theta ) \\
\end{array}
\right)\right\}
$$

{{< marginnote >}}Checking geodesic deviation on $S^2$ with $T = \partial_\theta$ and $U = \partial_\phi$ (Section 8.3 of FDG): $\nabla_T T = 0$, $\nabla_T U = \cot\theta\,\partial_\phi$, $\nabla_T\nabla_T U = -\partial_\phi$, and $\nabla_T\nabla_T U + R(U, T)T = 0$!{{< /marginnote >}}

```js
await show`With[{vars = {\[Theta], \[Phi]}, gam = {{{0, 0}, {0, -Sin[\[Theta]] Cos[\[Theta]]}}, {{0, Cot[\[Theta]]}, {Cot[\[Theta]], 0}}}}, With[{cov = Function[{v, u}, Simplify[Table[Sum[v[[k]] D[u[[i]], vars[[k]]], {k, 2}] + Sum[gam[[i, j, k]] u[[j]] v[[k]], {j, 2}, {k, 2}], {i, 2}]]]}, With[{tV = {1, 0}, uV = {0, 1}}, With[{ntu = cov[tV, uV]}, With[{ntntu = cov[tV, ntu], rUTT = Simplify[cov[uV, cov[tV, tV]] - cov[tV, cov[uV, tV]]]}, {cov[tV, tV], ntu, ntntu, Simplify[ntntu + rUTT]}]]]]]`
```

$$
\bigl(\nabla_T T,\; \nabla_T U,\; \nabla_T\nabla_T U,\; \nabla_T\nabla_T U + R(U, T)T\bigr)_{S^2} = \left(
\begin{array}{cc}
 0 & 0 \\
 0 & \cot (\theta ) \\
 0 & -1 \\
 0 & 0 \\
\end{array}
\right)
$$

{{< marginnote >}}First (algebraic) Bianchi identity {{< eqref "eq:curv-bianchi1" >}} verified symbolically via `${riemOf}` for a completely general literal symmetric connection $\Gamma^a{}_{bc}(x, y)$ on $\mathbb{R}^2$!{{< /marginnote >}}

```js
await show`With[{r = ${riemOf}[{x, y}, Table[Subscript[C, a, Min[b, c], Max[b, c]][x, y], {a, 2}, {b, 2}, {c, 2}]]}, Simplify[Max[Abs[Flatten[Table[r[[a, b, c, d]] + r[[a, c, d, b]] + r[[a, d, b, c]], {a, 2}, {b, 2}, {c, 2}, {d, 2}]]]]]]`
```

$$
\max_{a,b,c,d}\bigl\lvert R^a{}_{bcd} + R^a{}_{cdb} + R^a{}_{dbc}\bigr\rvert = 0
$$

{{< marginnote >}}Torsionful First and Second Bianchi identities {{< eqref "eq:curv-bianchi-torsion" >}} (FDG p. 131) verified simultaneously on a completely general **non-symmetric** literal connection $\Gamma^a{}_{bc}(x, y, z)$ on $\mathbb{R}^3$ (with torsion $T^a{}_{bc} = \Gamma^a{}_{cb} - \Gamma^a{}_{bc} \ne 0$)!{{< /marginnote >}}

```js
await show`With[{vars = {x, y, z}, gam = Table[Subscript[G, a, b, c][x, y, z], {a, 3}, {b, 3}, {c, 3}]}, With[{r = ${riemOf}[vars, gam], tor = Table[gam[[a, c, b]] - gam[[a, b, c]], {a, 3}, {b, 3}, {c, 3}]}, With[{covT = Function[{k, a, b, c}, D[tor[[a, b, c]], vars[[k]]] + Sum[gam[[a, p, k]] tor[[p, b, c]] - gam[[p, b, k]] tor[[a, p, c]] - gam[[p, c, k]] tor[[a, b, p]], {p, 3}]], covR = Function[{k, a, b, c, d}, D[r[[a, b, c, d]], vars[[k]]] + Sum[gam[[a, p, k]] r[[p, b, c, d]] - gam[[p, b, k]] r[[a, p, c, d]] - gam[[p, c, k]] r[[a, b, p, d]] - gam[[p, d, k]] r[[a, b, c, p]], {p, 3}]]}, With[{b1 = Function[{a, i, j, k}, r[[a, i, j, k]] - Sum[tor[[a, p, k]] tor[[p, i, j]], {p, 3}] - covT[i, a, j, k]], b2 = Function[{a, v, i, j, k}, covR[i, a, v, j, k] + Sum[r[[a, v, p, k]] tor[[p, i, j]], {p, 3}]]}, Simplify[{Table[b1[a, 1, 2, 3] + b1[a, 2, 3, 1] + b1[a, 3, 1, 2], {a, 3}], Table[b2[a, 1, 1, 2, 3] + b2[a, 1, 2, 3, 1] + b2[a, 1, 3, 1, 2], {a, 3}]}]]]]]`
```

$$
\bigl\{\text{Torsionful Bianchi I}^a,\; \text{Torsionful Bianchi II}^a\bigr\}_{a=1}^3 = \left(
\begin{array}{ccc}
 0 & 0 & 0 \\
 0 & 0 & 0 \\
\end{array}
\right)
$$

## Exercises {#sec:curv-exercises}

{{< thm kind="exercise" note="Exercise 8.1 & 8.2 — Ricci Curvature of the Sphere and Pseudosphere" label="ex:curv-pseudo" >}}
For the **pseudosphere** (tractroid) embedded in $\mathbb{R}^3$ by

$$
\psi(t, \theta) = \bigl(\operatorname{sech} t \cos\theta,\; \operatorname{sech} t \sin\theta,\; t - \tanh t\bigr),
$$

compute its induced metric $g$, its Levi-Civita Christoffel symbols, its Ricci tensor $\operatorname{Ric}_{ij}$, and its Ricci scalar $R = g^{ij}\operatorname{Ric}_{ij}$, proving that the pseudosphere has constant negative Gaussian curvature $K = R/2 = -1$ everywhere!
{{< /thm >}}

{{< details summary="Solution" >}}
Differentiating $\psi(t, \theta)$ gives $\partial_t \psi = (-\operatorname{sech} t\tanh t\cos\theta, -\operatorname{sech} t\tanh t\sin\theta, \tanh^2 t)$ with $\|\partial_t\psi\|^2 = \tanh^2 t(\operatorname{sech}^2 t + \tanh^2 t) = \tanh^2 t$, and $\|\partial_\theta\psi\|^2 = \operatorname{sech}^2 t$, with $\partial_t\psi \cdot \partial_\theta\psi = 0$. Thus the induced metric is

$$
g = \tanh^2 t\, dt^2 + \operatorname{sech}^2 t\, d\theta^2.
$$

Its nonzero Christoffel symbols are $\Gamma^t{}_{tt} = \operatorname{csch} t\operatorname{sech} t$, $\Gamma^t{}_{\theta\theta} = \frac{1}{2}g^{tt}(-\partial_t g_{\theta\theta}) = \operatorname{csch} t\operatorname{sech} t$, and $\Gamma^\theta{}_{t\theta} = \Gamma^\theta{}_{\theta t} = -\tanh t$ — simplifying identically to the hyperbolic Christoffel structure given in Exercise 8.2 of FDG! Computing the Ricci tensor yields $\operatorname{Ric} = -g$, so the Ricci scalar is $R = -2$ and the Gaussian curvature is $K = R/2 = -1$ everywhere.

{{< marginnote >}}Complete symbolic computation of the pseudosphere metric, Ricci tensor $\operatorname{Ric} = -g$ via `${riemOf}`, and constant Gaussian curvature $K = -1$!{{< /marginnote >}}

```js
await show`With[{vars = {t, \[Theta]}, emb = {Sech[t] Cos[\[Theta]], Sech[t] Sin[\[Theta]], t - Tanh[t]}}, With[{g = Simplify[Table[D[emb, vars[[i]]] . D[emb, vars[[j]]], {i, 2}, {j, 2}]]}, With[{gi = Simplify[Inverse[g]]}, With[{gam = Simplify[Table[(1/2) Sum[gi[[a, l]] (D[g[[l, b]], vars[[c]]] + D[g[[l, c]], vars[[b]]] - D[g[[b, c]], vars[[l]]]), {l, 2}], {a, 2}, {b, 2}, {c, 2}]]}, With[{r = ${riemOf}[vars, gam]}, With[{ric = Simplify[Table[Sum[r[[a, b, a, d]], {a, 2}], {b, 2}, {d, 2}]]}, {g, ric, FullSimplify[Sum[gi[[b, d]] ric[[b, d]], {b, 2}, {d, 2}]/2]}]]]]]]`
```

$$
\bigl\{g_{\text{pseudo}},\; \operatorname{Ric}_{\text{pseudo}},\; K_{\text{pseudo}}\bigr\} = \left\{\left(
\begin{array}{cc}
 \tanh ^2(t) & 0 \\
 0 & \text{sech}^2(t) \\
\end{array}
\right),\left(
\begin{array}{cc}
 -\tanh ^2(t) & 0 \\
 0 & -\text{sech}^2(t) \\
\end{array}
\right),-1\right\}
$$
{{< /details >}}
