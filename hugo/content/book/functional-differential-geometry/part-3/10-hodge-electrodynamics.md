---
title: "Hodge Star, Vector Calculus, and Maxwell's Electrodynamics"
linkTitle: "Hodge Star & Electrodynamics"
weight: 100
label: "ch:hodge"
---

{{< newthought "On an $n$-dimensional manifold" />}}, the space of $k$-forms and the space of $(n - k)$-forms have the exact same dimension $\binom{n}{k} = \binom{n}{n-k}$. A metric $g$ together with an orientation (volume form) produces a canonical linear isomorphism between them — the **Hodge star operator** $g^*$ (written $\star$). With $\star$ in hand, all of three-dimensional vector calculus in curvilinear coordinates, the four-dimensional relativistic wave equation, and all four of **Maxwell's equations** collapse into compact, coordinate-free exterior-calculus identities.{{< cite "sussman2013,misner1973,flanders1989,frankel1997" >}}

## The Hodge Star and Coordinate-Free Vector Calculus {#sec:hodge-vc}

{{< definition note="Hodge Star Operator on an Oriented Orthonormal Basis" label="def:hodge-star" >}}
Let $(e_0, \dots, e_{n-1})$ be a positively oriented **orthonormal basis** for a metric $g$ with signs $s_i := g(e_i, e_i) \in \{-1, +1\}$ and dual 1-form basis $(\tilde{e}^0, \dots, \tilde{e}^{n-1})$. The **Hodge star operator**{{< index "Hodge star operator" >}} $\star : \Omega^k(M) \to \Omega^{n-k}(M)$ is the $C^\infty(M)$-linear map defined on basis $k$-forms by

$$
\star(\tilde{e}^{i_1} \wedge \cdots \wedge \tilde{e}^{i_k}) := s_{i_1}\cdots s_{i_k}\,\epsilon_{i_1 \cdots i_k j_1 \cdots j_{n-k}}\, \tilde{e}^{j_1} \wedge \cdots \wedge \tilde{e}^{j_{n-k}}, \label{eq:hodge-def}
$$

where $(j_1, \dots, j_{n-k})$ is the increasing complementary index tuple and $\epsilon$ is the Levi-Civita permutation sign. Applying $\star$ twice satisfies

$$
\star\star \alpha = (-1)^{k(n-k)}\, \operatorname{sgn}(\det g)\, \alpha \qquad (\alpha \in \Omega^k(M)). \label{eq:hodge-inv}
$$
{{< /definition >}}

In three-dimensional Euclidean space ($\det g > 0$, $n = 3$, $\star^2 = +\mathrm{id}$), every classical operator of vector calculus factors cleanly through $d$, $\star$, and the musical isomorphisms $g^\flat, g^\sharp$ (equations 10.3, 10.7, 10.10 of FDG):

$$
\operatorname{grad}(f) = g^\sharp(df), \qquad \operatorname{curl}(v) = g^\sharp\bigl(\star d(g^\flat v)\bigr), \qquad \operatorname{div}(v) = \star d\bigl(\star (g^\flat v)\bigr), \qquad \operatorname{Lap}(f) = \star d(\star df). \label{eq:hodge-vc}
$$

Because {{< eqref "eq:hodge-vc" >}} is completely coordinate-free, supplying the orthonormal spherical basis $\hat{e}_r = \partial_r$, $\hat{e}_\theta = \frac{1}{r}\partial_\theta$, $\hat{e}_\phi = \frac{1}{r\sin\theta}\partial_\phi$ (dual forms $dr, r\,d\theta, r\sin\theta\,d\phi$, volume form $r^2\sin\theta\,dr\wedge d\theta\wedge d\phi$) yields the spherical divergence and spherical Laplacian automatically:

$$
\operatorname{div}(v) = \frac{1}{r^2}\frac{\partial(r^2 v^{\hat r})}{\partial r} + \frac{1}{r\sin\theta}\frac{\partial(\sin\theta\, v^{\hat\theta})}{\partial\theta} + \frac{1}{r\sin\theta}\frac{\partial v^{\hat\phi}}{\partial\phi}, \qquad \nabla^2 f = \frac{1}{r^2}\partial_r(r^2 \partial_r f) + \frac{1}{r^2\sin\theta}\partial_\theta(\sin\theta\,\partial_\theta f) + \frac{1}{r^2\sin^2\theta}\partial_\phi^2 f.
$$

## Spacetime Wave Equation and Maxwell's Electrodynamics {#sec:hodge-maxwell}

On four-dimensional Minkowski spacetime $\mathbb{R}^{1,3}$ with coordinates $(ct, x, y, z)$ and metric $g_{\text{Mink}} = -d(ct)^2 + dx^2 + dy^2 + dz^2$ ($\det g = -1$, so $\star^2 = -(-1)^{k(4-k)}$: in particular $\star^2 = -1$ on $2$-forms and $\star^2 = +1$ on $1$- and $3$-forms), the identical Laplacian formula {{< eqref "eq:hodge-vc" >}} yields the **relativistic wave (d'Alembert) operator** (Section 10.1 of FDG):

$$
\operatorname{Lap}_{\text{Mink}}(\phi) = \star d(\star d\phi) = \frac{\partial^2 \phi}{\partial (ct)^2} - \frac{\partial^2 \phi}{\partial x^2} - \frac{\partial^2 \phi}{\partial y^2} - \frac{\partial^2 \phi}{\partial z^2}. \label{eq:hodge-wave}
$$

Following Misner, Thorne, and Wheeler{{< cite "misner1973" >}} and Section 10.2 of FDG, we unify the electric field $\mathbf{E} = (E_x, E_y, E_z)$ and magnetic field $\mathbf{B} = (B_x, B_y, B_z)$ into a single $2$-form — the **Faraday tensor**{{< index "Faraday 2-form" >}} $F$:

$$
F = E_x\,dx\wedge d(ct) + E_y\,dy\wedge d(ct) + E_z\,dz\wedge d(ct) + B_x\,dy\wedge dz + B_y\,dz\wedge dx + B_z\,dx\wedge dy. \label{eq:hodge-faraday}
$$

Applying the Minkowski Hodge star {{< eqref "eq:hodge-def" >}} (with orientation $d(ct)\wedge dx\wedge dy\wedge dz$) swaps $\mathbf{E} \to -\mathbf{B}$ and $\mathbf{B} \to \mathbf{E}$, producing the **Maxwell dual $2$-form**{{< index "Maxwell 2-form" >}} $\star F$:

$$
\star F = -B_x\,dx\wedge d(ct) - B_y\,dy\wedge d(ct) - B_z\,dz\wedge d(ct) + E_x\,dy\wedge dz + E_y\,dz\wedge dx + E_z\,dx\wedge dy. \label{eq:hodge-maxwell-form}
$$

Combining charge density $\rho$ and current density $\mathbf{I} = (I_x, I_y, I_z)$ into the **4-current 1-form** $J = -\rho\,d(ct) + \frac{1}{c}(I_x\,dx + I_y\,dy + I_z\,dz)$, all four of **Maxwell's equations**{{< index "Maxwell's equations" >}} (in Gaussian/CGS units, equations 10.13–10.14 of FDG) read simply:

{{< theorem note="Maxwell's Equations and Charge Conservation in Exterior Calculus" label="thm:hodge-maxwell" >}}
In Minkowski spacetime with Faraday $2$-form $F$ and $4$-current $1$-form $J$:

1. The homogeneous equation $dF = 0$ is equivalent to Gauss's law for magnetism and Faraday's law of induction:

$$
dF = 0 \quad\Longleftrightarrow\quad \nabla\cdot\mathbf{B} = 0 \quad\text{and}\quad \nabla\times\mathbf{E} + \frac{1}{c}\frac{\partial\mathbf{B}}{\partial t} = \mathbf{0}. \label{eq:hodge-max1}
$$

2. The inhomogeneous equation $d(\star F) = 4\pi \star J$ is equivalent to Gauss's law for electricity and the Ampère–Maxwell law:

$$
d(\star F) = 4\pi \star J \quad\Longleftrightarrow\quad \nabla\cdot\mathbf{E} = 4\pi\rho \quad\text{and}\quad \nabla\times\mathbf{B} - \frac{1}{c}\frac{\partial\mathbf{E}}{\partial t} = \frac{4\pi}{c}\mathbf{I}. \label{eq:hodge-max2}
$$

3. Taking the exterior derivative of {{< eqref "eq:hodge-max2" >}} immediately forces **local charge conservation** as a geometric identity from $d^2 = 0$:

$$
0 = d\bigl(d(\star F)\bigr) = 4\pi\, d(\star J) \quad\Longleftrightarrow\quad \frac{\partial\rho}{\partial t} + \nabla\cdot\mathbf{I} = 0. \label{eq:hodge-continuity}
$$
{{< /theorem >}}

{{< proof >}}
Expanding $dF$ in the four basis $3$-forms $dx\wedge dy\wedge dz$, $dy\wedge dz\wedge d(ct)$, $dz\wedge dx\wedge d(ct)$, and $dx\wedge dy\wedge d(ct)$ collects $(\partial_x B_x + \partial_y B_y + \partial_z B_z)$ on $dx\wedge dy\wedge dz$ and $\bigl(\partial_y E_z - \partial_z E_y + \partial_{ct} B_x\bigr)$ (plus cyclic permutations) on the three spatial-temporal basis $3$-forms, proving {{< eqref "eq:hodge-max1" >}}. Replacing $(\mathbf{E}, \mathbf{B}) \mapsto (-\mathbf{B}, \mathbf{E})$ gives $d(\star F)$, whose $dy\wedge dz\wedge d(ct)$ coefficient is $\partial_z B_y - \partial_y B_z + \partial_{ct} E_x = -(\nabla\times\mathbf{B} - \partial_{ct}\mathbf{E})_x$. Meanwhile, applying {{< eqref "eq:hodge-def" >}} with $\epsilon_{0123} = +1$, $s_0 = -1$, and $s_1 = s_2 = s_3 = +1$ gives $\star(d(ct)) = -dx\wedge dy\wedge dz$ and $\star(dx) = s_1\epsilon_{1023}\,d(ct)\wedge dy\wedge dz = -dy\wedge dz\wedge d(ct)$ (and cyclically), so

$$
\star J = \rho\,dx\wedge dy\wedge dz - \frac{1}{c}\bigl(I_x\,dy\wedge dz + I_y\,dz\wedge dx + I_z\,dx\wedge dy\bigr)\wedge d(ct).
$$

Equating coefficients of all four basis $3$-forms in $d(\star F) = 4\pi \star J$ yields {{< eqref "eq:hodge-max2" >}}. Finally, since $dx\wedge dy\wedge dz\wedge d(ct) = -d(ct)\wedge dx\wedge dy\wedge dz$, taking $d$ of $\star J$ flips the spatial minus sign to plus, so $0 = d^2(\star F) = 4\pi\,d(\star J) = 4\pi\bigl(\partial_{ct}\rho + \frac{1}{c}\nabla\cdot\mathbf{I}\bigr)\,d(ct)\wedge dx\wedge dy\wedge dz$, proving {{< eqref "eq:hodge-continuity" >}}.
{{< /proof >}}

{{< fig src="images/functional-differential-geometry/hodge-em-wave.svg" label="fig:hodge-em" alt="A three-dimensional electromagnetic plane wave propagating along the z-axis: the electric field E_x = cos(kz - omega t) oscillates horizontally in blue while the orthogonal magnetic field B_y = cos(kz - omega t) oscillates vertically in red, illustrating the duality between the Faraday 2-form F and its Hodge dual Maxwell 2-form *F." short="Electromagnetic plane wave illustrating the Faraday 2-form F and its Hodge dual *F" >}}Electromagnetic duality in action. A vacuum plane wave $E_x(z, t) = B_y(z, t) = \cos(kz - \omega t)$ ($\omega = ck$) solves both $dF = 0$ and $d(\star F) = 0$; the Minkowski Hodge star rotates the transverse $(\mathbf{E}, \mathbf{B})$ plane by $90^\circ$ via $(\mathbf{E}, \mathbf{B}) \mapsto (-\mathbf{B}, \mathbf{E})$, leaving the vacuum equations invariant. Computed and drawn by the Wolfram kernel.{{< /fig >}}

## In Wolfram Language {#sec:hodge-wl}

We verify the spherical-coordinate Laplacian from $\star d \star d f$, the Minkowski spacetime wave operator $\star d \star d\phi$, the Hodge dual transformation $\star F = \text{Maxwell}(\mathbf{E}, \mathbf{B})$, all eight scalar Maxwell equations extracted directly from $dF = 0$ and $d(\star F) - 4\pi \star J = 0$, and local charge conservation $d(\star J) = 0$.

{{< marginnote >}}Spherical Laplacian $\nabla^2 f = \star d(\star df)$ on $\mathbb{R}^3$ derived purely from the metric volume factor $h = r^2\sin\theta$ and inverse diagonal metric $(1, 1/r^2, 1/(r^2\sin^2\theta))$.{{< /marginnote >}}

```js
await show`With[{vars = {r, \[Theta], \[Phi]}, h = r^2 Sin[\[Theta]], gi = {1, 1/r^2, 1/(r^2 Sin[\[Theta]]^2)}}, Expand[Simplify[(1/h) Sum[D[h gi[[i]] D[f[r, \[Theta], \[Phi]], vars[[i]]], vars[[i]]], {i, 3}]]]]`
```

$$
\nabla^2_{\text{sph}} f(r, \theta, \phi) = \frac{\csc ^2(\theta ) f^{(0,0,2)}(r,\theta ,\phi )}{r^2}+\frac{\cot (\theta ) f^{(0,1,0)}(r,\theta ,\phi )}{r^2}+\frac{f^{(0,2,0)}(r,\theta ,\phi )}{r^2}+\frac{2 f^{(1,0,0)}(r,\theta ,\phi )}{r}+f^{(2,0,0)}(r,\theta ,\phi )
$$

{{< marginnote >}}Minkowski spacetime Laplacian $\star d(\star d\phi)$ computed directly from the 4D Hodge star on $1$-forms $(\star\alpha)_{jkl} = \sum_a \eta^{aa}\alpha_a\epsilon_{ajkl}$ and $4$-forms $(\star\beta) = \frac{1}{4!}\sum \eta\cdots\epsilon\beta$ (FDG p. 160)!{{< /marginnote >}}

```js
const star1Mink = await show`Function[a, With[{eta = {-1, 1, 1, 1}, eps = LeviCivitaTensor[4]}, Table[Sum[eta[[i]] a[[i]] eps[[i, j, k, l]], {i, 4}], {j, 4}, {k, 4}, {l, 4}]]]`
```

$$
\begin{aligned}
\star_{1\to 3}^{\text{Mink}} = {} & a\mapsto \text{With}\left[\{\eta =\{-1,1,1,1\},\text{eps}=\text{LeviCivitaTensor}[4]\},\right.
\\ &\qquad \left.\text{Table}\left[\sum _i^4 \eta [[i]] a[[i]] \text{eps}[[i,j,k,l]],\{j,4\},\{k,4\},\{l,4\}\right]\right]
\end{aligned}
$$

{{< marginnote >}}Applying $\star_{4\to 0}\circ d \circ \star_{1\to 3} \circ d$ to a literal scalar field $\phi(ct, x, y, z)$ derives the relativistic wave equation $\partial_{ct}^2 \phi - \nabla^2\phi$ directly from the Minkowski Hodge star!{{< /marginnote >}}

```js
await show`With[{vars = {ct, x, y, z}}, With[{s = ${star1Mink}[D[\[Phi][ct, x, y, z], {vars}]]}, Simplify[-Sum[(-1)^(i - 1) D[s[[Sequence @@ Delete[{1, 2, 3, 4}, i]]], vars[[i]]], {i, 4}]]]]`
```

$$
\operatorname{Lap}_{\text{Mink}}\phi = -\phi ^{(0,0,0,2)}(\text{ct},x,y,z)-\phi ^{(0,0,2,0)}(\text{ct},x,y,z)-\phi ^{(0,2,0,0)}(\text{ct},x,y,z)+\phi ^{(2,0,0,0)}(\text{ct},x,y,z)
$$

{{< marginnote >}}Minkowski Hodge star $\star F$ of the antisymmetric Faraday $4\times 4$ matrix $F_{\mu\nu}$ computed directly from $(\star F)_{\mu\nu} = \frac{1}{2}\sum_{\alpha,\beta} \epsilon_{\mu\nu\alpha\beta}\,\eta^{\alpha\rho}\eta^{\beta\sigma} F_{\rho\sigma}$: verifying $\star F$ matches the Maxwell $2$-form {{< eqref "eq:hodge-maxwell-form" >}} identically!{{< /marginnote >}}

```js
await show`With[{eta = {-1, 1, 1, 1}, fMat = {{0, -Ex, -Ey, -Ez}, {Ex, 0, Bz, -By}, {Ey, -Bz, 0, Bx}, {Ez, By, -Bx, 0}}, maxMat = {{0, Bx, By, Bz}, {-Bx, 0, Ez, -Ey}, {-By, -Ez, 0, Ex}, {-Bz, Ey, -Ex, 0}}}, With[{starF = Table[(1/2) Sum[LeviCivitaTensor[4][[m, n, a, b]] eta[[a]] eta[[b]] fMat[[a, b]], {a, 4}, {b, 4}], {m, 4}, {n, 4}]}, {starF, starF - maxMat}]]`
```

$$
\bigl\{\star F,\; \star F - M_{\text{Maxwell}}\bigr\} = \left\{\left(
\begin{array}{cccc}
 0 & \text{Bx} & \text{By} & \text{Bz} \\
 -\text{Bx} & 0 & \text{Ez} & -\text{Ey} \\
 -\text{By} & -\text{Ez} & 0 & \text{Ex} \\
 -\text{Bz} & \text{Ey} & -\text{Ex} & 0 \\
\end{array}
\right),\left(
\begin{array}{cccc}
 0 & 0 & 0 & 0 \\
 0 & 0 & 0 & 0 \\
 0 & 0 & 0 & 0 \\
 0 & 0 & 0 & 0 \\
\end{array}
\right)\right\}
$$

{{< marginnote >}}Homogeneous Maxwell equations $dF = 0$ extracted from all four exterior-derivative $3$-form components $(dF)_{ijk} = \partial_i F_{jk} + \partial_j F_{ki} + \partial_k F_{ij}$: yielding $\nabla\cdot\mathbf{B}$ and $\nabla\times\mathbf{E} + \partial_{ct}\mathbf{B}$!{{< /marginnote >}}

```js
await show`With[{vars = {ct, x, y, z}, ex = Ex[ct, x, y, z], ey = Ey[ct, x, y, z], ez = Ez[ct, x, y, z], bx = Bx[ct, x, y, z], by = By[ct, x, y, z], bz = Bz[ct, x, y, z]}, With[{f = {{0, -ex, -ey, -ez}, {ex, 0, bz, -by}, {ey, -bz, 0, bx}, {ez, by, -bx, 0}}}, With[{df = Function[{i, j, k}, D[f[[j, k]], vars[[i]]] + D[f[[k, i]], vars[[j]]] + D[f[[i, j]], vars[[k]]]]}, Simplify[{df[2, 3, 4], df[1, 3, 4], df[1, 4, 2], df[1, 2, 3]}]]]]`
```

$$
\begin{aligned}
\bigl(\nabla\cdot\mathbf{B},\; (\nabla\times\mathbf{E} + \partial_{ct}\mathbf{B})_{x,y,z}\bigr) = {} & \left\{\text{Bz}^{(0,0,0,1)}(\text{ct},x,y,z)+\text{By}^{(0,0,1,0)}(\text{ct},x,y,z)+\text{Bx}^{(0,1,0,0)}(\text{ct},x,y,z),\right.
\\ &\qquad \left.-\text{Ey}^{(0,0,0,1)}(\text{ct},x,y,z)+\text{Ez}^{(0,0,1,0)}(\text{ct},x,y,z)+\text{Bx}^{(1,0,0,0)}(\text{ct},x,y,z),\right.
\\ &\qquad \left.\text{Ex}^{(0,0,0,1)}(\text{ct},x,y,z)-\text{Ez}^{(0,1,0,0)}(\text{ct},x,y,z)+\text{By}^{(1,0,0,0)}(\text{ct},x,y,z),\right.
\\ &\qquad \left.-\text{Ex}^{(0,0,1,0)}(\text{ct},x,y,z)+\text{Ey}^{(0,1,0,0)}(\text{ct},x,y,z)+\text{Bz}^{(1,0,0,0)}(\text{ct},x,y,z)\right\}
\end{aligned}
$$

{{< marginnote >}}Inhomogeneous Maxwell equations $d(\star F) - 4\pi \star J = 0$: computing $\star J$ directly via `${star1Mink}` on $J = (-\rho, I_x/c, I_y/c, I_z/c)$ and evaluating $(d(\star F) - 4\pi \star J)$ on $(x,y,z)$, $(ct,y,z)$, $(ct,z,x)$, and $(ct,x,y)$ reproduces FDG equations (10.23)–(10.26) verbatim!{{< /marginnote >}}

```js
await show`With[{vars = {ct, x, y, z}, ex = Ex[ct, x, y, z], ey = Ey[ct, x, y, z], ez = Ez[ct, x, y, z], bx = Bx[ct, x, y, z], by = By[ct, x, y, z], bz = Bz[ct, x, y, z], jVec = {-\[Rho][ct, x, y, z], Ix[ct, x, y, z]/c, Iy[ct, x, y, z]/c, Iz[ct, x, y, z]/c}}, With[{sf = {{0, bx, by, bz}, {-bx, 0, ez, -ey}, {-by, -ez, 0, ex}, {-bz, ey, -ex, 0}}, sj = ${star1Mink}[jVec]}, With[{dsf = Function[{i, j, k}, D[sf[[j, k]], vars[[i]]] + D[sf[[k, i]], vars[[j]]] + D[sf[[i, j]], vars[[k]]] - 4 Pi sj[[i, j, k]]]}, Simplify[{dsf[2, 3, 4], dsf[1, 3, 4], dsf[1, 4, 2], dsf[1, 2, 3]}]]]]`
```

$$
\begin{aligned}
\bigl(d(\star F) - 4\pi\star J\bigr)_{(xyz),(0yz),(0zx),(0xy)} = {} & \left\{-4 \pi  \rho (\text{ct},x,y,z)+\text{Ez}^{(0,0,0,1)}(\text{ct},x,y,z)+\text{Ey}^{(0,0,1,0)}(\text{ct},x,y,z)+\text{Ex}^{(0,1,0,0)}(\text{ct},x,y,z),\right.
\\ &\qquad \left.\frac{4 \pi  \text{Ix}(\text{ct},x,y,z)}{c}+\text{By}^{(0,0,0,1)}(\text{ct},x,y,z)-\text{Bz}^{(0,0,1,0)}(\text{ct},x,y,z)+\text{Ex}^{(1,0,0,0)}(\text{ct},x,y,z),\right.
\\ &\qquad \left.\frac{4 \pi  \text{Iy}(\text{ct},x,y,z)}{c}-\text{Bx}^{(0,0,0,1)}(\text{ct},x,y,z)+\text{Bz}^{(0,1,0,0)}(\text{ct},x,y,z)+\text{Ey}^{(1,0,0,0)}(\text{ct},x,y,z),\right.
\\ &\qquad \left.\frac{4 \pi  \text{Iz}(\text{ct},x,y,z)}{c}+\text{Bx}^{(0,0,1,0)}(\text{ct},x,y,z)-\text{By}^{(0,1,0,0)}(\text{ct},x,y,z)+\text{Ez}^{(1,0,0,0)}(\text{ct},x,y,z)\right\}
\end{aligned}
$$

## Exercises {#sec:hodge-exercises}

{{< thm kind="exercise" note="Exercise 10.1 — Relativistic Lorentz Force from the Faraday 2-Form" label="ex:hodge-lorentz" >}}
For a charged particle of charge $q$ moving with relativistic $4$-velocity $U^\mu = \gamma\bigl(1, \frac{V_x}{c}, \frac{V_y}{c}, \frac{V_z}{c}\bigr)$ (in $(ct, x, y, z)$ coordinates, so $\eta_{\mu\nu} U^\mu U^\nu = -1$), compute the relativistic $4$-force $f^\mu = q\,\eta^{\mu\alpha} F_{\alpha\beta} U^\beta$ (FDG page 165) and verify that its spatial part is $\gamma q\bigl(\mathbf{E} + \frac{\mathbf{V}}{c}\times\mathbf{B}\bigr)$ while its time component is $\gamma q\,\frac{\mathbf{E}\cdot\mathbf{V}}{c}$, confirming orthogonality $g_{\text{Mink}}(f, U) = 0$!
{{< /thm >}}

{{< details summary="Solution" >}}
Multiplying $\eta^{\mu\alpha} F_{\alpha\beta} U^\beta$ (using the matrix $F_{\alpha\beta}$ of {{< eqref "eq:hodge-faraday" >}} where $F_{0i} = -E_i$, $F_{i0} = E_i$, $F_{12} = B_z$, $F_{23} = B_x$, $F_{31} = B_y$) gives

$$
f^0 = \frac{\gamma q}{c}(E_x V_x + E_y V_y + E_z V_z), \qquad \mathbf{f} = \gamma q\left(\mathbf{E} + \frac{\mathbf{V}}{c}\times\mathbf{B}\right).
$$

Because $F_{\alpha\beta}$ is antisymmetric, $\eta_{\mu\nu} f^\mu U^\nu = q\, F_{\alpha\beta} U^\beta U^\alpha = 0$ identically, which preserves the rest mass $g_{\text{Mink}}(U, U) = -1$ along every worldline!

{{< marginnote >}}Symbolic computation of the relativistic Lorentz 4-force $f^\mu = q\,\eta^{\mu\alpha} F_{\alpha\beta} U^\beta$ and verification of $4$-force/4-velocity orthogonality $\eta(f, U) = 0$.{{< /marginnote >}}

```js
await show`With[{eta = DiagonalMatrix[{-1, 1, 1, 1}], fMat = {{0, -Ex, -Ey, -Ez}, {Ex, 0, Bz, -By}, {Ey, -Bz, 0, Bx}, {Ez, By, -Bx, 0}}, u = \[Gamma] {1, Vx/c, Vy/c, Vz/c}}, With[{force = Simplify[q eta . fMat . u]}, {force, Simplify[force . eta . u]}]]`
```

$$
\begin{aligned}
\bigl\{f^\mu,\; g_{\text{Mink}}(f, U)\bigr\} = {} & \left\{\left\{\frac{q (\text{Ex} \text{Vx}+\text{Ey} \text{Vy}+\text{Ez} \text{Vz}) \gamma }{c},\frac{q (c \text{Ex}+\text{Bz} \text{Vy}-\text{By} \text{Vz}) \gamma }{c},\right.\right.
\\ &\qquad \left.\left.\frac{q (c \text{Ey}-\text{Bz} \text{Vx}+\text{Bx} \text{Vz}) \gamma }{c},\frac{q (c \text{Ez}+\text{By} \text{Vx}-\text{Bx} \text{Vy}) \gamma }{c}\right\},0\right\}
\end{aligned}
$$
{{< /details >}}
