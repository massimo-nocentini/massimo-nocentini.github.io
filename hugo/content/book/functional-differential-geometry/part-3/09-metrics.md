---
title: "Metrics, Levi-Civita Connections, and General Relativity"
linkTitle: "Metrics & General Relativity"
weight: 90
label: "ch:metrics"
---

{{< newthought "Up to this point we have done eight chapters of differential geometry" />}} — manifolds, fields, bases, forms, Stokes's theorem, pullbacks, Lie and covariant derivatives, parallel transport, geodesics, Riemann curvature, torsion, geodesic deviation, and Bianchi identities — without ever mentioning a **metric**. Introducing a metric $g$ in Chapter 9 locks together two previously independent choices: it equips every tangent space with an inner product (lengths and angles, or spacetime intervals), and via **metric compatibility** plus zero torsion it singles out one unique canonical connection — the **Levi-Civita connection** — opening the door directly to Einstein's General Relativity.{{< cite "sussman2013,misner1973,carroll2003,wald1984" >}}

## Metrics, Musical Isomorphisms, and Metric Compatibility {#sec:metrics-lc}

{{< definition note="Metric Tensor and Musical Isomorphisms" label="def:metrics-metric" >}}
A **(pseudo-)metric tensor**{{< index "metric tensor" >}} $g$ on a manifold $M$ is a symmetric, nondegenerate $(0, 2)$-tensor field assigning to each pair of vector fields $u, v$ a smooth manifold function $g(u, v) = g(v, u)$. Nondegeneracy induces two mutually inverse **musical isomorphisms**{{< index "musical isomorphisms" >}} between vector fields and 1-form fields:

1. **Lowering (`lower`, flat $g^\flat$):** $g^\flat(u)(v) := g(u, v)$, with components $(g^\flat u)_i = \sum_j g_{ij} u^j$;
2. **Raising (`raise`, sharp $g^\sharp$):** $g^\sharp(\omega) := \sum_{i,j} g^{ij}\,\omega(e_i)\, e_j$, where $g^{ij}$ is the matrix inverse of $g_{ij} = g(e_i, e_j)$.

The **metric trace** (`trace2down`) of any $(0, 2)$-tensor $T$ is the scalar $g^{-1}(T) := \sum_{i,j} g^{ij}\, T(e_i, e_j)$.
{{< /definition >}}

A connection $\nabla$ is **metric-compatible**{{< index "metric compatibility" >}} when parallel transport preserves inner products, i.e., $\nabla_w g = 0$, or equivalently

$$
w\bigl(g(u, v)\bigr) = g(\nabla_w u, v) + g(u, \nabla_w v) \qquad \text{for all vector fields } u, v, w. \label{eq:metrics-compat}
$$

{{< theorem note="Fundamental Theorem of (Pseudo-)Riemannian Geometry (Levi-Civita)" label="thm:metrics-lc" >}}
On any manifold $M$ with a smooth nondegenerate metric $g$, there exists a **unique** connection $\nabla$ that is both **torsion-free** ($\nabla_u v - \nabla_v u = [u, v]$) and **metric-compatible** ($\nabla g = 0$). It is given coordinate-independently by the **Koszul formula**:{{< index "Koszul formula" >}}

$$
2\, g(\nabla_u v, w) = u\bigl(g(v, w)\bigr) + v\bigl(g(w, u)\bigr) - w\bigl(g(u, v)\bigr) + g([u, v], w) - g([v, w], u) + g([w, u], v). \label{eq:metrics-koszul}
$$

In a coordinate basis $(\partial_i, dx^i)$ (where all commutators vanish), this yields the **Christoffel symbols of the first and second kinds**:{{< index "Levi-Civita connection" >}}

$$
\Gamma_{ijk} = \frac{1}{2}\left(\frac{\partial g_{ij}}{\partial x^k} + \frac{\partial g_{ik}}{\partial x^j} - \frac{\partial g_{jk}}{\partial x^i}\right), \qquad \Gamma^a{}_{jk} = \sum_{i=1}^n g^{ai}\,\Gamma_{ijk}. \label{eq:metrics-chr}
$$
{{< /theorem >}}

{{< proof >}}
Write {{< eqref "eq:metrics-compat" >}} for the three cyclic permutations $(u, v, w)$, $(v, w, u)$, and $(w, u, v)$; add the first two and subtract the third. Substituting $\nabla_v u = \nabla_u v - [u, v]$, $\nabla_w u = \nabla_u w - [u, w]$, and $\nabla_w v = \nabla_v w - [v, w]$ (zero torsion) cancels four of the six inner products and leaves precisely {{< eqref "eq:metrics-koszul" >}}. Since $g$ is nondegenerate, {{< eqref "eq:metrics-koszul" >}} uniquely determines $\nabla_u v$, proving uniqueness; verifying linearity, Leibniz rule, symmetry, and {{< eqref "eq:metrics-compat" >}} directly from {{< eqref "eq:metrics-koszul" >}} establishes existence.
{{< /proof >}}

As established in {{< xref "thm:intro-lagrange-geodesic" "full" >}}, the Levi-Civita geodesic equations $\ddot{q}^a + \Gamma^a{}_{jk}\dot{q}^j\dot{q}^k = 0$ are identical to the Euler–Lagrange equations of the kinetic Lagrangian $L_g = \frac{1}{2}g_{jk}(q)\dot{q}^j\dot{q}^k$, providing a rapid computational shortcut for reading off Christoffel symbols from Lagrangians (Section 9.2 of FDG).

## General Relativity: Newton, Schwarzschild, and FLRW {#sec:metrics-gr}

In General Relativity, spacetime is a four-dimensional Lorentzian manifold with metric $g$ of signature $(-, +, +, +)$. Curvature is coupled to matter-energy via **Einstein's field equations**:{{< index "Einstein field equations" >}}

$$
G_{\mu\nu} + \Lambda\, g_{\mu\nu} = \frac{8\pi G_N}{c^4}\, T_{\mu\nu}, \qquad G_{\mu\nu} := \operatorname{Ric}_{\mu\nu} - \frac{1}{2} R\, g_{\mu\nu}, \label{eq:metrics-efe}
$$

where $R = g^{\mu\nu}\operatorname{Ric}_{\mu\nu}$ is the **Ricci scalar**, $G_{\mu\nu}$ is the **Einstein tensor**{{< index "Einstein tensor" >}} (whose covariant divergence vanishes identically by the contracted second Bianchi identity!), $\Lambda$ is the cosmological constant, and $T_{\mu\nu}$ is the stress-energy tensor. Three classic spacetimes worked out in Section 9.3 of *Functional Differential Geometry* display the full power of symbolic geometry:

1. **Newtonian limit (Exercise 9.5).** Perturbing flat Minkowski spacetime by a weak static gravitational potential $V(x, y, z)$,

$$
g_{\text{Newton}} = -c^2\!\left(1 + \frac{2V}{c^2}\right) dt^2 + dx^2 + dy^2 + dz^2, \label{eq:metrics-newton}
$$

yields $\Gamma^i{}_{tt} = \partial_i V$ (giving Newton's geodesic law $\ddot{\mathbf{x}} = -\nabla V$) and $\operatorname{Ric}_{tt} = \nabla^2 V + O(V/c^2)$, linking {{< eqref "eq:metrics-efe" >}} directly to Poisson's equation $\nabla^2 V = 4\pi G_N \rho$!

2. **Schwarzschild spacetime and the ISCO (Exercises 9.6–9.8).** Outside a static spherical mass $M$, with $a(r) := 1 - \frac{2GM}{c^2 r}$ (Schwarzschild radius $r_s = 2GM/c^2$),

$$
g_{\text{Schw}} = -c^2 a(r)\, dt^2 + \frac{1}{a(r)}\, dr^2 + r^2\bigl(d\theta^2 + \sin^2\theta\, d\phi^2\bigr). \label{eq:metrics-schw}
$$

This metric is **Ricci-flat** ($\operatorname{Ric}_{\mu\nu} = 0$, $G_{\mu\nu} = 0$, an exact vacuum solution!), yet its Riemann curvature is nonvanishing (Kretschmann scalar $R_{\alpha\beta\gamma\delta}R^{\alpha\beta\gamma\delta} = 48 G^2 M^2 / (c^4 r^6)$). Circular geodesics along the prime meridian $(t, r, \omega t, 0)$ obey **Kepler's exact third law** $\omega^2 r^3 = GM$ in coordinate time! Linearizing the geodesic equations around a circular orbit with perturbation $e^{\lambda t}$ yields the radial stability eigenvalue equation

$$
\lambda^2 = -\frac{GM\bigl(c^2 r - 6GM\bigr)}{c^2 r^4}, \label{eq:metrics-isco}
$$

proving that circular orbits are **stable** ($\lambda^2 < 0$, harmonic radial oscillation) if and only if $r > r_{\text{ISCO}} := \frac{6GM}{c^2}$ (three times the Schwarzschild horizon radius!) and **unstable** for $r < 6GM/c^2$.{{< index "ISCO" >}}

3. **Friedmann–Lemaître–Robertson–Walker (FLRW) cosmology (Exercises 9.9–9.10).** For a homogeneous, isotropic expanding universe with scale factor $R(t)$ and spatial curvature $k \in \{-1, 0, +1\}$,

$$
g_{\text{FLRW}} = -c^2 dt^2 + \frac{R(t)^2}{1 - k r^2}\, dr^2 + R(t)^2 r^2\bigl(d\theta^2 + \sin^2\theta\, d\phi^2\bigr), \label{eq:metrics-flrw}
$$

coupled to a comoving perfect fluid $T_{\mu\nu}$ of energy density $\rho(t)$ and pressure $p(t)$ (in FDG's convention $\rho$ is mass density with $T_{tt} = c^4 \rho$ and $T_{ii} = p\, g_{ii}$), Einstein's equations {{< eqref "eq:metrics-efe" >}} reduce to the two **Friedmann (Robertson–Walker) equations** (equation 9.30 of FDG):

$$
\left(\frac{\dot{R}}{R}\right)^2 + \frac{k c^2}{R^2} - \frac{\Lambda c^2}{3} = \frac{8\pi G_N}{3}\rho, \qquad \frac{2\ddot{R}}{R} - \frac{2}{3}\Lambda c^2 = -8\pi G_N\left(\frac{\rho}{3} + \frac{p}{c^2}\right). \label{eq:metrics-friedmann}
$$

{{< fig src="images/functional-differential-geometry/metrics-schwarzschild-isco.svg" label="fig:metrics-isco" alt="Two side-by-side panels illustrating General Relativity solutions. Left: the Schwarzschild radial effective potential V_eff(r) (in units G = M = c = 1) plotted for several specific angular momenta L, highlighting the stable circular orbit minimum for L > sqrt(12), the inflection point of the Innermost Stable Circular Orbit (ISCO) at r = 6 GM/c^2 for L = sqrt(12), and the capture regime for smaller L. Right: dimensionless FLRW scale factor R(t) trajectories for matter-dominated universes with spatial curvature k = -1 (open, blue), k = 0 (flat Einstein-de Sitter, black), and k = +1 (closed recollapsing, red)." short="Schwarzschild effective potential with ISCO at r = 6GM/c^2 and FLRW scale factor curves" >}}Exact General Relativity solutions. Left: the Schwarzschild effective radial potential $V_{\text{eff}}(r) = \frac{1}{2}\bigl(1 - \frac{2M}{r}\bigr)\bigl(1 + \frac{L^2}{r^2}\bigr)$ for varying specific angular momentum $L$: the stable minimum merges with the unstable maximum at the **innermost stable circular orbit** $r_{\text{ISCO}} = 6GM/c^2$ ($L = \sqrt{12}\,GM/c$, red dot). Right: matter-dominated ($\Lambda = 0$) FLRW scale factor $R(t)$ for open ($k = -1$, blue), flat ($k = 0$, black), and closed ($k = +1$, red) universes. Computed and drawn by the Wolfram kernel.{{< /fig >}}

## In Wolfram Language {#sec:metrics-wl}

We first build three pure, composable geometric engines as `const` one-liners — `lcGamma` (Levi-Civita Christoffel symbols), `ricciOf` (Ricci tensor), and `einsteinOf` (Einstein tensor) — and then reuse them cleanly to verify metric compatibility (Exercise 9.1), the Newtonian limit (Exercise 9.5), Schwarzschild vacuum curvature (Exercise 9.6), Kepler circular orbits and the ISCO threshold $r = 6GM/c^2$ (Exercises 9.7–9.8), and both FLRW Friedmann equations (Exercise 9.9)!

{{< marginnote >}}Reusable pure Levi-Civita Christoffel builder `lcGamma[vars, g]` computing $\Gamma^a{}_{bc}$ from any smooth invertible metric $g$.{{< /marginnote >}}

```js
const lcGamma = await show`Function[{vars, g}, With[{gi = Inverse[g], n = Length[vars]}, Simplify[Table[(1/2) Sum[gi[[i, l]] (D[g[[l, j]], vars[[p]]] + D[g[[l, p]], vars[[j]]] - D[g[[j, p]], vars[[l]]]), {l, n}], {i, n}, {j, n}, {p, n}]]]]`
```

$$
\begin{aligned}
\Gamma[g] = {} & \{\text{vars},g\}\mapsto \text{With}\left[\left\{\text{gi}=g^{-1},n=\text{Length}[\text{vars}]\right\},\text{Simplify}\left[\text{Table}\left[\frac{1}{2} \sum _l^n \text{gi}[[i,l]] \left(\frac{\partial g[[l,j]]}{\partial \text{vars}[[p]]}\right.\right.\right.\right.
\\ &\qquad \left.\left.\left.\left.+\frac{\partial g[[l,p]]}{\partial \text{vars}[[j]]}-\frac{\partial g[[j,p]]}{\partial \text{vars}[[l]]}\right),\{i,n\},\{j,n\},\{p,n\}\right]\right]\right]
\end{aligned}
$$

{{< marginnote >}}Reusable pure Ricci tensor engine `ricciOf[vars, gam]` contracting the Riemann tensor of a connection $\Gamma^i{}_{jp}$ on its first and third slots.{{< /marginnote >}}

```js
const ricciOf = await show`Function[{vars, gam}, With[{n = Length[vars]}, Simplify[Table[Sum[D[gam[[i, j, p]], vars[[i]]] - D[gam[[i, j, i]], vars[[p]]] + Sum[gam[[i, e, i]] gam[[e, j, p]] - gam[[i, e, p]] gam[[e, j, i]], {e, n}], {i, n}], {j, n}, {p, n}]]]]`
```

$$
\begin{aligned}
\operatorname{Ric}[\Gamma] = {} & \{\text{vars},\text{gam}\}\mapsto \text{With}\left[\{n=\text{Length}[\text{vars}]\},\text{Simplify}\left[\text{Table}\left[\sum _i^n \left(\frac{\partial \text{gam}[[i,j,p]]}{\partial \text{vars}[[i]]}-\frac{\partial \text{gam}[[i,j,i]]}{\partial \text{vars}[[p]]}\right.\right.\right.\right.
\\ &\qquad \left.\left.\left.\left.+\sum _e^n (\text{gam}[[i,e,i]] \text{gam}[[e,j,p]]-\text{gam}[[i,e,p]] \text{gam}[[e,j,i]])\right),\{j,n\},\{p,n\}\right]\right]\right]
\end{aligned}
$$

{{< marginnote >}}Metric compatibility check (Exercise 9.1): for an arbitrary literal symmetric $2\times 2$ metric $g_{ij}(x, y)$ with Levi-Civita symbols from `${lcGamma}`, $\nabla_k g_{ij} = \partial_k g_{ij} - \Gamma^\ell{}_{ik} g_{\ell j} - \Gamma^\ell{}_{jk} g_{i\ell} = 0$ identically!{{< /marginnote >}}

```js
await show`With[{vars = {x, y}, g = {{Subscript[g, 1, 1][x, y], Subscript[g, 1, 2][x, y]}, {Subscript[g, 1, 2][x, y], Subscript[g, 2, 2][x, y]}}}, With[{gam = ${lcGamma}[vars, g]}, Simplify[Table[D[g[[i, j]], vars[[k]]] - Sum[gam[[l, i, k]] g[[l, j]] + gam[[l, j, k]] g[[i, l]], {l, 2}], {k, 2}, {i, 2}, {j, 2}]]]]`
```

$$
\bigl\{\nabla_x g_{ij},\; \nabla_y g_{ij}\bigr\} = \left\{\left(
\begin{array}{cc}
 0 & 0 \\
 0 & 0 \\
\end{array}
\right),\left(
\begin{array}{cc}
 0 & 0 \\
 0 & 0 \\
\end{array}
\right)\right\}
$$

{{< marginnote >}}Newtonian gravity limit (Exercise 9.5): for $g_{\text{Newton}} = -c^2(1 + 2V/c^2)\,dt^2 + dx^2 + dy^2 + dz^2$, the $c \to \infty$ limit of $\operatorname{Ric}_{tt}$ from `${ricciOf}` is the exact 3D Laplacian $\nabla^2 V$!{{< /marginnote >}}

```js
await show`With[{vars = {t, x, y, z}, g = DiagonalMatrix[{-c^2 (1 + 2 V[x, y, z]/c^2), 1, 1, 1}]}, Limit[${ricciOf}[vars, ${lcGamma}[vars, g]][[1, 1]], c -> Infinity]]`
```

$$
\lim_{c \to \infty} \operatorname{Ric}_{tt}^{\text{Newton}} = V^{(0,0,2)}(x,y,z)+V^{(0,2,0)}(x,y,z)+V^{(2,0,0)}(x,y,z)
$$

{{< marginnote >}}Schwarzschild vacuum check (Exercise 9.6): evaluating `${ricciOf}` on the Schwarzschild metric {{< eqref "eq:metrics-schw" >}} yields the $4 \times 4$ zero matrix identically!{{< /marginnote >}}

```js
const gSchw = await show`With[{a = 1 - 2 G M/(c^2 r)}, DiagonalMatrix[{-c^2 a, 1/a, r^2, r^2 Sin[\[Theta]]^2}]]`
```

$$
g_{\text{Schw}} = \left(
\begin{array}{cccc}
 -c^2 \left(1-\frac{2 G M}{c^2 r}\right) & 0 & 0 & 0 \\
 0 & \frac{1}{1-\frac{2 G M}{c^2 r}} & 0 & 0 \\
 0 & 0 & r^2 & 0 \\
 0 & 0 & 0 & r^2 \sin ^2(\theta ) \\
\end{array}
\right)
$$

{{< marginnote >}}Checking that `${ricciOf}` vanishes identically on `${gSchw}` (vacuum solution $\operatorname{Ric}_{\mu\nu} = 0$).{{< /marginnote >}}

```js
await show`${ricciOf}[{t, r, \[Theta], \[Phi]}, ${lcGamma}[{t, r, \[Theta], \[Phi]}, ${gSchw}]]`
```

$$
\operatorname{Ric}_{\text{Schw}} = \left(
\begin{array}{cccc}
 0 & 0 & 0 & 0 \\
 0 & 0 & 0 & 0 \\
 0 & 0 & 0 & 0 \\
 0 & 0 & 0 & 0 \\
\end{array}
\right)
$$

{{< marginnote >}}Schwarzschild circular orbits (Exercise 9.7): substituting the prime-meridian circular path $(t, r, \omega t, 0)$ into the geodesic equations built from `${lcGamma}` on `${gSchw}` yields exact Kepler's third law $GM = \omega^2 r^3$!{{< /marginnote >}}

```js
await show`With[{gam = ${lcGamma}[{t, r, \[Theta], \[Phi]}, ${gSchw}], dq = {1, 0, \[Omega], 0}}, Factor[Table[Sum[gam[[i, j, p]] dq[[j]] dq[[p]], {j, 4}, {p, 4}], {i, 4}]]]`
```

$$
\bigl(\ddot{q}^\mu + \Gamma^\mu{}_{\alpha\beta}\dot{q}^\alpha\dot{q}^\beta\bigr)_{\text{circ}} = \left\{0,\frac{\left(-2 G M+c^2 r\right) \left(G M-r^3 \omega ^2\right)}{c^2 r^3},0,0\right\}
$$

{{< marginnote >}}Schwarzschild ISCO stability threshold (Exercise 9.8): linearizing the $(t, r, \theta)$ geodesic equations around the circular orbit with $\omega = \sqrt{GM/r_0^3}$ and perturbation $X e^{\lambda s}$ yields $\lambda^2 = -GM(c^2 r_0 - 6GM)/(c^2 r_0^4)$, exposing the ISCO at $r_0 = 6GM/c^2$!{{< /marginnote >}}

```js
await show`With[{vars = {t, r, \[Theta], \[Phi]}, gam = ${lcGamma}[{t, r, \[Theta], \[Phi]}, ${gSchw}], q = {s + e x0 Exp[\[Lambda] s], r0 + e x1 Exp[\[Lambda] s], Sqrt[G M/r0^3] s + e x2 Exp[\[Lambda] s], 0}}, With[{res = Table[D[q[[i]], {s, 2}] + Sum[(gam[[i, j, p]] /. Thread[vars -> q]) D[q[[j]], s] D[q[[p]], s], {j, 4}, {p, 4}], {i, 3}]}, Factor[Exp[-3 \[Lambda] s] Det[Simplify[D[D[res, e] /. e -> 0, {{x0, x1, x2}}]]]]]]`
```

$$
\det M_{\text{ISCO}}(\lambda) = \frac{\lambda ^4 \left(-6 G^2 M^2+c^2 G M \text{r0}+c^2 \text{r0}^4 \lambda ^2\right)}{c^2 \text{r0}^4}
$$

{{< marginnote >}}FLRW Einstein tensor (Exercise 9.9): evaluating `${ricciOf}` and $G_{\mu\nu} = \operatorname{Ric}_{\mu\nu} - \frac{1}{2} R g_{\mu\nu}$ on {{< eqref "eq:metrics-flrw" >}} directly reproduces both Friedmann equations {{< eqref "eq:metrics-friedmann" >}}!{{< /marginnote >}}

```js
await show`With[{vars = {t, r, \[Theta], \[Phi]}, g = DiagonalMatrix[{-c^2, R[t]^2/(1 - k r^2), R[t]^2 r^2, R[t]^2 r^2 Sin[\[Theta]]^2}]}, With[{ric = ${ricciOf}[vars, ${lcGamma}[vars, g]], gi = Inverse[g]}, With[{ein = Simplify[ric - (1/2) Sum[gi[[j, p]] ric[[j, p]], {j, 4}, {p, 4}] g]}, Simplify[{ein[[1, 1]]/c^2, ein[[2, 2]]/g[[2, 2]]}]]]]`
```

$$
\left\{\frac{G_{tt}^{\text{FLRW}}}{c^2},\; \frac{G_{rr}^{\text{FLRW}}}{g_{rr}^{\text{FLRW}}}\right\} = \left\{\frac{3 \left(c^2 k+R'(t)^2\right)}{c^2 R(t)^2},-\frac{c^2 k+R'(t)^2+2 R(t) R''(t)}{c^2 R(t)^2}\right\}
$$

## Exercises {#sec:metrics-exercises}

{{< thm kind="exercise" note="Exercise 9.2 — Geodesics on SO(3) (FDG p. 143)" label="ex:metrics-so3-geodesic" >}}
Using the dual 1-form basis $(\tilde{e}^x, \tilde{e}^y, \tilde{e}^z)$ of $SO(3)$ from {{< xref "ch:basis" "full" >}}, define the bi-invariant metric $g_{SO(3)}(v_1, v_2) = \tilde{e}^x(v_1)\tilde{e}^x(v_2) + \tilde{e}^y(v_1)\tilde{e}^y(v_2) + \tilde{e}^z(v_1)\tilde{e}^z(v_2)$. Express $g_{SO(3)}$ in Euler angles $(\theta, \phi, \psi)$, derive its kinetic Lagrangian $L_{SO(3)}$, and verify that uniform rotation about any coordinate axis (such as $\theta(t) = \omega t$ or $\phi(t) = \omega t$ at constant remaining angles) is a geodesic of $SO(3)$!
{{< /thm >}}

{{< details summary="Solution" >}}
Substituting $\tilde{e}^x = \cos\phi\,d\theta + \sin\phi\sin\theta\,d\psi$, $\tilde{e}^y = \sin\phi\,d\theta - \cos\phi\sin\theta\,d\psi$, and $\tilde{e}^z = d\phi + \cos\theta\,d\psi$ yields the remarkably simple Euler-angle metric

$$
g_{SO(3)} = d\theta^2 + d\phi^2 + d\psi^2 + 2\cos\theta\,d\phi\,d\psi,
$$

which is identical to the kinetic energy of a spherical rigid top ($I_1 = I_2 = I_3 = 1$)! Because $g_{SO(3)}$ is bi-invariant under all of $SO(3)$, any uniform rotation about an arbitrary fixed axis is conjugate to uniform rotation about the $z$-axis ($\theta = \theta_0$, $\phi = \omega t + \phi_0$, $\psi = \psi_0$) or $x$-axis ($\theta = \omega t + \theta_0$, $\phi = \phi_0$, $\psi = \psi_0$), both of which identically annihilate all three Euler–Lagrange equations of $L_{SO(3)} = \frac{1}{2}(\dot\theta^2 + \dot\phi^2 + \dot\psi^2 + 2\cos\theta\,\dot\phi\dot\psi)$.

{{< marginnote >}}Computing $g_{SO(3)} = E^{-\top} E^{-1}$ in Euler angles and confirming that uniform rotation about the $x$-axis and $z$-axis both satisfy all three geodesic Euler–Lagrange equations of $SO(3)$.{{< /marginnote >}}

```js
await show`With[{eInv = {{Cos[\[Phi]], 0, Sin[\[Theta]] Sin[\[Phi]]}, {Sin[\[Phi]], 0, -Cos[\[Phi]] Sin[\[Theta]]}, {0, 1, Cos[\[Theta]]}}}, With[{gSO3 = Simplify[Transpose[eInv].eInv], q = {\[Theta][t], \[Phi][t], \[Psi][t]}}, With[{l = (1/2) D[q, t] . (gSO3 /. {\[Theta] -> \[Theta][t], \[Phi] -> \[Phi][t], \[Psi] -> \[Psi][t]}) . D[q, t]}, With[{res = Simplify[Table[D[D[l, D[q[[i]], t]], t] - D[l, q[[i]]], {i, 3}]]}, {gSO3, Simplify[res /. {\[Theta] -> (\[Theta]0 &), \[Phi] -> (\[Omega] # + \[Phi]0 &), \[Psi] -> (\[Psi]0 &)}], Simplify[res /. {\[Theta] -> (\[Omega] # + \[Theta]0 &), \[Phi] -> (\[Phi]0 &), \[Psi] -> (\[Psi]0 &)}]}]]]]`
```

$$
\bigl\{g_{SO(3)},\; \mathcal{E}[L_{SO(3)}]\big|_{z\text{-rot}},\; \mathcal{E}[L_{SO(3)}]\big|_{x\text{-rot}}\bigr\} = \left\{\left(
\begin{array}{ccc}
 1 & 0 & 0 \\
 0 & 1 & \cos (\theta ) \\
 0 & \cos (\theta ) & 1 \\
\end{array}
\right),\{0,0,0\},\{0,0,0\}\right\}
$$
{{< /details >}}

{{< thm kind="exercise" note="Exercise 9.3, 9.4 & 9.10 — Scalar Curvature of S²(a) and FLRW Energy Conservation" label="ex:metrics-flrw-cons" >}}
(a) (**Exercises 9.3 & 9.4**) Compute the Ricci scalar $R = g^{ij}\operatorname{Ric}_{ij}$ of a two-sphere of radius $a$ with metric $g = a^2(d\theta^2 + \sin^2\theta\,d\phi^2)$ (confirming $R = 2/a^2$), and note that the pseudosphere of Exercise 8.2/9.4 yields $R = -2$.
(b) (**Exercise 9.10**) From the two Friedmann equations {{< eqref "eq:metrics-friedmann" >}}, eliminate $\ddot{R}$ and $\Lambda$ by differentiating the first equation with respect to $t$ to derive the cosmological energy-conservation (fluid) equation $\dot\rho + 3\frac{\dot R}{R}\bigl(\rho + \frac{p}{c^2}\bigr) = 0$.
{{< /thm >}}

{{< details summary="Solution" >}}
(a) Since the Christoffel symbols of $S^2$ are independent of the constant radius $a$, $\operatorname{Ric} = d\theta^2 + \sin^2\theta\,d\phi^2 = \frac{1}{a^2} g$, so $R = g^{ij}\operatorname{Ric}_{ij} = \frac{2}{a^2}$ and Gaussian curvature $K = R/2 = 1/a^2$.

(b) Differentiating $\dot{R}^2 + kc^2 - \frac{1}{3}\Lambda c^2 R^2 = \frac{8\pi G_N}{3}\rho R^2$ gives $2\dot{R}\ddot{R} - \frac{2}{3}\Lambda c^2 R\dot{R} = \frac{8\pi G_N}{3}(\dot\rho R^2 + 2\rho R\dot{R})$. Dividing by $R\dot{R}$ and substituting $\frac{2\ddot{R}}{R} - \frac{2}{3}\Lambda c^2 = -8\pi G_N(\frac{\rho}{3} + \frac{p}{c^2})$ yields $\dot\rho + 3\frac{\dot R}{R}(\rho + p/c^2) = 0$, matching the covariant divergence condition $\nabla_\mu T^{\mu t} = 0$ of Exercise 9.10.

{{< marginnote >}}Computing $R_{S^2(a)} = 2/a^2$ via `${ricciOf}` and deriving the FLRW fluid conservation equation $\dot\rho + 3(\dot R/R)(\rho + p/c^2) = 0$ directly from the two Friedmann equations.{{< /marginnote >}}

```js
await show`With[{gS = DiagonalMatrix[{a^2, a^2 Sin[\[Theta]]^2}]}, {Simplify[Tr[Inverse[gS] . ${ricciOf}[{\[Theta], \[Phi]}, ${lcGamma}[{\[Theta], \[Phi]}, gS]]]], Simplify[(D[(8 Pi G/3) \[Rho][t] R[t]^2, t] - (D[R'[t]^2 + k c^2 - (\[Lambda] c^2/3) R[t]^2, t] /. R''[t] -> (R[t]/2) ((2/3) \[Lambda] c^2 - 8 Pi G (\[Rho][t]/3 + p[t]/c^2)))) / ((8 Pi G/3) R[t]^2)]}]`
```

$$
\Bigl\{R_{S^2(a)},\; \dot\rho + 3\frac{\dot R}{R}\Bigl(\rho + \frac{p}{c^2}\Bigr)\Bigr\} = \left\{\frac{2}{a^2},\frac{3 p(t) R'(t)}{c^2 R(t)}+\frac{3 \rho (t) R'(t)}{R(t)}+\rho '(t)\right\}
$$
{{< /details >}}
