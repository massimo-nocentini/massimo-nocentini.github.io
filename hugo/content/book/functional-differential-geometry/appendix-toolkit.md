---
title: "Wolfram Language Symbolic Toolkit"
linkTitle: "Symbolic Toolkit"
matter: appendix
weight: 400
label: "app:toolkit"
---

{{< newthought "Six pure symbolic engines" />}} reproduce the entire `scmutils` differential-geometry library of Sussman and Wisdom (including the functional conventions of Appendices A, B, and C of *Functional Differential Geometry*){{< cite "sussman2013" >}} inside stateless Wolfram Language expressions with zero `Global` side effects. Each engine below is self-contained and verified live against the Wolfram kernel.

## Engine 1: Functional Lagrange Operator and Chart Transitions {#sec:toolkit-lagrange}

Sussman and Wisdom's slot-derivative operator `((partial i) f)` corresponds directly to Wolfram's `Derivative[0, ..., 1, ..., 0][f]`, eliminating every classical calculus type error ({{< xref "ch:intro" "full" >}}, {{< xref "ch:manifolds" "full" >}}):

- `eul = Function[{l, q}, D[Derivative[0, 0, 1][l][t, q[t], q'[t]], t] - Derivative[0, 1, 0][l][t, q[t], q'[t]]]`
- `jac = Function[{map, vars}, D[map, {vars}]]`

{{< marginnote >}}Engine 1 verification: applying the slot-derivative Lagrange operator to a damped-free particle Lagrangian $L(t, q, v) = e^{\alpha t}(\frac{1}{2}m v^2 - \frac{1}{2}k q^2)$ yields the exact damped harmonic oscillator equation $e^{\alpha t}(m\ddot{q} + \alpha m\dot{q} + kq) = 0$.{{< /marginnote >}}

```js
await show`With[{eul = Function[{l, q}, D[Derivative[0, 0, 1][l][t, q[t], q'[t]], t] - Derivative[0, 1, 0][l][t, q[t], q'[t]]], lDamp = Function[{t, q, v}, Exp[\[Alpha] t] ((1/2) m v^2 - (1/2) k q^2)]}, Factor[eul[lDamp, q]]]`
```

$$
\mathcal{E}[L_{\text{damp}}][q](t) = e^{t \alpha } \left(k q(t)+m \alpha  q'(t)+m q''(t)\right)
$$

## Engine 2: Vector Fields, Commutators, and Flow Evolution {#sec:toolkit-vf}

A vector field on a patch with coordinates `vars` is represented as a pure derivation `Function[h, comps . D[h, {vars}]]`, making commutators $[u, v](h) = u(v(h)) - v(u(h))$ and $N$-th order exponential flows $\sum_{k=0}^N \frac{t^k}{k!} v^k(h)$ one-line combinators ({{< xref "ch:fields" "full" >}}, {{< xref "ch:basis" "full" >}}).

{{< marginnote >}}Engine 2 verification: testing the hyperbolic boost vector field $v_{\text{hyp}} = x\partial_y + y\partial_x$ via its order-$4$ flow from $(1, 0)$ (recovering $(\cosh t, \sinh t)$) and its commutator with $v_{\text{circ}} = x\partial_y - y\partial_x$.{{< /marginnote >}}

```js
await show`With[{vh = Function[h, y D[h, x] + x D[h, y]], vc = Function[h, x D[h, y] - y D[h, x]]}, {Map[Function[c, Sum[(t^k/k!) (Nest[vh, c, k] /. {x -> 1, y -> 0}), {k, 0, 4}]], {x, y}], Simplify[vh[vc[f[x, y]]] - vc[vh[f[x, y]]]]}]`
```

$$
\bigl\{E^{(4)}_{t, v_{\text{hyp}}}(x, y)(1, 0),\; [v_{\text{hyp}}, v_{\text{circ}}](f)\bigr\} = \left\{\left\{1+\frac{t^2}{2}+\frac{t^4}{24},t+\frac{t^3}{6}\right\},2 y f^{(0,1)}(x,y)-2 x f^{(1,0)}(x,y)\right\}
$$

## Engine 3: Exterior Derivative and Pullback Naturality {#sec:toolkit-forms}

A $1$-form $\theta_i$ and a $2$-form $F_{ij}$ (antisymmetric matrix) have exterior derivatives $(d\theta)_{ij} = \partial_i\theta_j - \partial_j\theta_i$ and $(dF)_{ijk} = \partial_i F_{jk} + \partial_j F_{ki} + \partial_k F_{ij}$, automatically satisfying $d^2 = 0$ and commuting with pullbacks $\mu^*$ ({{< xref "ch:integration" "full" >}}, {{< xref "ch:overmap" "full" >}}).

{{< marginnote >}}Engine 3 verification: pulling back the $1$-form $\theta = -y\,dx + x\,dy$ onto polar coordinates $(r, \theta)$ gives $r^2 d\theta$, whose exterior derivative $2r\,dr\wedge d\theta$ matches the pullback of $d\theta = 2\,dx\wedge dy$.{{< /marginnote >}}

```js
await show`With[{mu = {r Cos[\[Theta]], r Sin[\[Theta]]}}, With[{pb = Simplify[Transpose[D[mu, {{r, \[Theta]}}]] . {-mu[[2]], mu[[1]]}]}, {pb, Simplify[D[pb[[2]], r] - D[pb[[1]], \[Theta]]], Simplify[2 Det[D[mu, {{r, \[Theta]}}]]]}]]`
```

$$
\bigl\{\mu^*\theta,\; d(\mu^*\theta)(\partial_r, \partial_\theta),\; \mu^*(d\theta)(\partial_r, \partial_\theta)\bigr\} = \left\{\left\{0,r^2\right\},2 r,2 r\right\}
$$

## Engine 4: Cartan Connection and Covariant Derivative {#sec:toolkit-cartan}

Given Christoffel symbols $\Gamma^i{}_{jk}$ on coordinates `vars`, the covariant derivative of a vector field $u$ along $v$ is $(\nabla_v u)^i = \sum_k v^k \partial_k u^i + \sum_{j,k} \Gamma^i{}_{jk} u^j v^k$, and basis transformations act via Cartan's affine law $\varpi'(v) = J v(J^{-1}) + J\varpi(v)J^{-1}$ ({{< xref "ch:derivatives" "full" >}}).

{{< marginnote >}}Engine 4 verification: transforming the flat $\mathbb{R}^3$ rectangular connection ($\varpi = 0$) into spherical coordinates $(r, \theta, \phi)$ via $J\partial_k(J^{-1})$ produces the exact nonvanishing flat-space spherical Christoffel symbols ($\Gamma^r{}_{\theta\theta} = -r$, $\Gamma^r{}_{\phi\phi} = -r\sin^2\theta$, etc.).{{< /marginnote >}}

```js
await show`With[{emb = {r Sin[\[Theta]] Cos[\[Phi]], r Sin[\[Theta]] Sin[\[Phi]], r Cos[\[Theta]]}}, With[{jInv = D[emb, {{r, \[Theta], \[Phi]}}]}, With[{j = Simplify[Inverse[jInv]]}, Simplify[Table[(j . D[jInv, v])[[1]], {v, {r, \[Theta], \[Phi]}}]]]]]`
```

$$
\bigl(\Gamma^r{}_{jk}\bigr)_{\mathbb{R}^3\text{-sph}} = \left(
\begin{array}{ccc}
 0 & 0 & 0 \\
 0 & -r & 0 \\
 0 & 0 & -r \sin ^2(\theta ) \\
\end{array}
\right)
$$

## Engine 5: Metric, Levi-Civita, Riemann, Ricci, and Einstein Engine {#sec:toolkit-einstein}

Starting from *only* a coordinate list `vars` and a symmetric invertible metric matrix `g`, a single pure pipeline builds the entire curvature tower ({{< xref "ch:curvature" "full" >}}, {{< xref "ch:metrics" "full" >}}):

1. Inverse metric `gi = Inverse[g]`;
2. Levi-Civita Christoffel symbols $\Gamma^a{}_{bc} = \frac{1}{2}\sum_\ell g^{a\ell}(\partial_c g_{\ell b} + \partial_b g_{\ell c} - \partial_\ell g_{bc})$;
3. Riemann $(1,3)$-tensor $R^a{}_{bcd} = \partial_c\Gamma^a{}_{bd} - \partial_d\Gamma^a{}_{bc} + \sum_e(\Gamma^a{}_{ec}\Gamma^e{}_{bd} - \Gamma^a{}_{ed}\Gamma^e{}_{bc})$;
4. Ricci tensor $\operatorname{Ric}_{bd} = \sum_a R^a{}_{bad}$, Ricci scalar $R = \sum_{b,d} g^{bd}\operatorname{Ric}_{bd}$, and Einstein tensor $G_{bd} = \operatorname{Ric}_{bd} - \frac{1}{2} R\, g_{bd}$.

{{< marginnote >}}Engine 5 verification on the 3-sphere $S^3$ of radius $a$ ($ds^2 = a^2(d\psi^2 + \sin^2\psi(d\theta^2 + \sin^2\theta\,d\phi^2))$): constant positive curvature with $\operatorname{Ric} = \frac{2}{a^2} g$, Ricci scalar $R = \frac{6}{a^2}$, and Einstein tensor $G = -\frac{1}{a^2} g$!{{< /marginnote >}}

```js
await show`With[{vars = {\[Psi], \[Theta], \[Phi]}, g = DiagonalMatrix[{a^2, a^2 Sin[\[Psi]]^2, a^2 Sin[\[Psi]]^2 Sin[\[Theta]]^2}]}, With[{gi = Inverse[g]}, With[{gam = Simplify[Table[(1/2) Sum[gi[[i, l]] (D[g[[l, j]], vars[[k]]] + D[g[[l, k]], vars[[j]]] - D[g[[j, k]], vars[[l]]]), {l, 3}], {i, 3}, {j, 3}, {k, 3}]]}, With[{ric = Simplify[Table[Sum[D[gam[[i, j, k]], vars[[i]]] - D[gam[[i, j, i]], vars[[k]]] + Sum[gam[[i, e, i]] gam[[e, j, k]] - gam[[i, e, k]] gam[[e, j, i]], {e, 3}], {i, 3}], {j, 3}, {k, 3}]]}, With[{rSc = Simplify[Sum[gi[[j, k]] ric[[j, k]], {j, 3}, {k, 3}]]}, {rSc, Simplify[ric - (2/a^2) g], Simplify[(ric - (1/2) rSc g) + (1/a^2) g]}]]]]]`
```

$$
\bigl\{R_{S^3(a)},\; \operatorname{Ric} - \tfrac{2}{a^2}g,\; G + \tfrac{1}{a^2}g\bigr\} = \left\{\frac{6}{a^2},\left(
\begin{array}{ccc}
 0 & 0 & 0 \\
 0 & 0 & 0 \\
 0 & 0 & 0 \\
\end{array}
\right),\left(
\begin{array}{ccc}
 0 & 0 & 0 \\
 0 & 0 & 0 \\
 0 & 0 & 0 \\
\end{array}
\right)\right\}
$$

## Engine 6: Hodge Star and Lorentz Boost Engine {#sec:toolkit-hodge-sr}

On Minkowski spacetime $\mathbb{R}^{1,3}$ with $\eta = \operatorname{diag}(-1, 1, 1, 1)$, the Hodge star maps antisymmetric $2$-forms via $(\star F)_{\mu\nu} = \frac{1}{2}\epsilon_{\mu\nu\alpha\beta}\eta^{\alpha\rho}\eta^{\beta\sigma}F_{\rho\sigma}$ with $\star^2 = -\mathrm{id}$, and Lorentz boosts transform $F$ covariantly via $F' = B^\top F B$, leaving the two electromagnetic invariants $\mathbf{B}^2 - \mathbf{E}^2$ and $\mathbf{E}\cdot\mathbf{B}$ strictly invariant ({{< xref "ch:hodge" "full" >}}, {{< xref "ch:sr" "full" >}}).

{{< marginnote >}}Engine 6 verification: boosting the Faraday $2$-form $F$ along $\hat{\mathbf{x}}$ by velocity $\beta$ via $F' = B_x(\beta)^\top F B_x(\beta)$ leaves both electromagnetic Lorentz invariants $\frac{1}{2} F_{\mu\nu} F^{\mu\nu} = \mathbf{B}^2 - \mathbf{E}^2$ and $\frac{1}{4} F_{\mu\nu}(\star F)^{\mu\nu} = -\mathbf{E}\cdot\mathbf{B}$ strictly unchanged!{{< /marginnote >}}

```js
await show`With[{eta = DiagonalMatrix[{-1, 1, 1, 1}], eDiag = {-1, 1, 1, 1}, f = {{0, -Ex, -Ey, -Ez}, {Ex, 0, Bz, -By}, {Ey, -Bz, 0, Bx}, {Ez, By, -Bx, 0}}, bx = With[{g = 1/Sqrt[1 - \[Beta]^2]}, {{g, g \[Beta], 0, 0}, {g \[Beta], g, 0, 0}, {0, 0, 1, 0}, {0, 0, 0, 1}}]}, With[{fp = Transpose[bx] . f . bx, star = Function[m, Table[(1/2) Sum[LeviCivitaTensor[4][[r, s, a, b]] eDiag[[a]] eDiag[[b]] m[[a, b]], {a, 4}, {b, 4}], {r, 4}, {s, 4}]], inv1 = Function[m, Simplify[(1/2) Tr[eta . m . eta . Transpose[m]]]]}, With[{inv2 = Function[m, Simplify[-(1/4) Tr[eta . m . eta . Transpose[star[m]]]]]}, Simplify[{inv1[f], inv2[f], inv1[fp] - inv1[f], inv2[fp] - inv2[f]}]]]]`
```

$$
\begin{aligned}
\bigl\{\tfrac{1}{2} F_{\mu\nu} F^{\mu\nu},\; \tfrac{1}{4} F_{\mu\nu}(\star F)^{\mu\nu},\; \Delta(\mathbf{B}^2 - \mathbf{E}^2),\; \Delta(\mathbf{E}\cdot\mathbf{B})\bigr\} = {} & \left\{\text{Bx}^2+\text{By}^2+\text{Bz}^2-\text{Ex}^2-\text{Ey}^2-\text{Ez}^2,\right.
\\ &\qquad \left.-\text{Bx} \text{Ex}-\text{By} \text{Ey}-\text{Bz} \text{Ez},0,0\right\}
\end{aligned}
$$
