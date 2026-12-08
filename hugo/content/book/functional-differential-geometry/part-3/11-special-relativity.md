---
title: "Special Relativity, Lorentz Boosts, and the Twin Paradox"
linkTitle: "Special Relativity"
weight: 110
label: "ch:sr"
---

{{< newthought "Special Relativity" />}} is the geometry of flat four-dimensional Minkowski spacetime $\mathbb{R}^{1,3}$, whose events are points on a manifold and whose inertial reference frames are global linear charts related by **Poincaré transformations** (spacetime translations, spatial rotations, and **Lorentz boosts**) preserving the invariant spacetime interval. In the concluding chapter of *Functional Differential Geometry*, Sussman and Wisdom build general three-dimensional boosts, inertial frame hierarchies, and an exact event-based dissection of the **Twin Paradox** using the Pythagorean velocity $v/c = 24/25$ ($\gamma = 25/7$).{{< cite "sussman2013,misner1973,schutz1985" >}}

## Minkowski Intervals and General Lorentz Boosts {#sec:sr-lorentz}

Let an event displacement between two spacetime points be represented in an inertial frame as the 4-tuple $\xi = (ct,\, \mathbf{x}) = (ct, x, y, z)$. Its **proper space interval** $\Delta s$ and **proper time interval** $\Delta\tau$ (with speed of light $c$) are

$$
\Delta s(\xi) = \sqrt{\|\mathbf{x}\|^2 - (ct)^2}, \qquad c\,\Delta\tau(\xi) = \sqrt{(ct)^2 - \|\mathbf{x}\|^2}. \label{eq:sr-intervals}
$$

Displacements are **spacelike** when $\|\mathbf{x}\|^2 > (ct)^2$, **timelike** when $(ct)^2 > \|\mathbf{x}\|^2$, and **null (lightlike)** when $\|\mathbf{x}\|^2 = (ct)^2$.

{{< definition note="General Three-Dimensional Lorentz Boost" label="def:sr-boost" >}}
For a frame moving with dimensionless velocity $\boldsymbol{\beta} = \mathbf{v}/c$ ($\beta = \|\boldsymbol{\beta}\| < 1$) and Lorentz factor $\gamma = (1 - \beta^2)^{-1/2}$, the **general boost**{{< index "Lorentz boost" >}} $B(\boldsymbol{\beta})$ transforms coordinates $\xi' = (ct', \mathbf{x}')$ in the moving frame to coordinates $\xi = (ct, \mathbf{x})$ in the base frame via (FDG page 176):

$$
\begin{aligned}
ct &= \gamma\bigl(ct' + \boldsymbol{\beta}\cdot\mathbf{x}'\bigr), \\
\mathbf{x} &= \gamma\,\boldsymbol{\beta}\,ct' + \mathbf{x}' + \frac{\gamma - 1}{\beta^2}(\boldsymbol{\beta}\cdot\mathbf{x}')\,\boldsymbol{\beta}.
\end{aligned}
\label{eq:sr-boost}
$$

Writing $\boldsymbol{\beta} = \beta\,\hat{\mathbf{n}}$ in terms of a unit direction $\hat{\mathbf{n}}$ removes the removable $0/0$ singularity at $\beta = 0$ (producing `general-boost2` in FDG), with $4 \times 4$ matrix

$$
B(\beta\,\hat{\mathbf{n}}) = \begin{pmatrix} \gamma & \gamma\beta\,\hat{\mathbf{n}}^\top \\ \gamma\beta\,\hat{\mathbf{n}} & I_3 + (\gamma - 1)\hat{\mathbf{n}}\hat{\mathbf{n}}^\top \end{pmatrix}. \label{eq:sr-boost-mat}
$$
{{< /definition >}}

{{< theorem note="Invariance of the Minkowski Interval and Collinear Velocity Addition" label="thm:sr-invariance" >}}
1. Every general Lorentz boost $B = B(\boldsymbol{\beta})$ satisfies $B^\top \eta B = \eta$ (where $\eta = \operatorname{diag}(-1, 1, 1, 1)$) and $\det B = +1$, preserving all spacetime intervals {{< eqref "eq:sr-intervals" >}}.
2. Composing two collinear boosts along the same direction $\hat{\mathbf{n}}$ with speeds $\beta_a, \beta_b$ yields a pure boost along $\hat{\mathbf{n}}$ with Einstein's relativistic velocity-addition speed

$$
\beta_{ab} = \frac{\beta_a + \beta_b}{1 + \beta_a \beta_b}. \label{eq:sr-veladd}
$$

In terms of **rapidity**{{< index "rapidity" >}} $\psi = \operatorname{arctanh}\beta$ (so $\gamma = \cosh\psi$, $\gamma\beta = \sinh\psi$), collinear boosts simply add rapidities: $\psi_{ab} = \psi_a + \psi_b$.
3. Composing two *non-collinear* boosts (e.g., along $\hat{\mathbf{x}}$ and $\hat{\mathbf{y}}$) does **not** yield a pure boost; it produces a boost combined with a spatial **Wigner–Thomas rotation**!
{{< /theorem >}}

{{< proof >}}
For {{< eqref "eq:sr-boost-mat" >}}, let $P = \hat{\mathbf{n}}\hat{\mathbf{n}}^\top$ ($P^2 = P$, $P^\top = P$). Direct block multiplication of $B^\top \eta B$ gives top-left entry $-\gamma^2 + \gamma^2\beta^2 = -\gamma^2(1 - \beta^2) = -1$, off-diagonal block $(-\gamma^2\beta + \gamma\beta + \gamma\beta(\gamma - 1))\hat{\mathbf{n}}^\top = \mathbf{0}$, and spatial block $-\gamma^2\beta^2 P + (I_3 + (\gamma - 1)P)^2 = I_3 + ((\gamma^2 - 1) - \gamma^2\beta^2)P = I_3$, proving $B^\top \eta B = \eta$. For collinear boosts along $\hat{\mathbf{x}}$, writing $B_x(\psi) = \begin{pmatrix}\cosh\psi & \sinh\psi \\ \sinh\psi & \cosh\psi\end{pmatrix}$ gives $B_x(\psi_a)B_x(\psi_b) = B_x(\psi_a + \psi_b)$ by hyperbolic addition formulas, and $\tanh(\psi_a + \psi_b) = (\tanh\psi_a + \tanh\psi_b)/(1 + \tanh\psi_a\tanh\psi_b)$, proving {{< eqref "eq:sr-veladd" >}}.
{{< /proof >}}

## Special Relativity Frames and the Twin Paradox {#sec:sr-twins}

In Section 11.3 of *Functional Differential Geometry*, Sussman and Wisdom resolve the **Twin Paradox**{{< index "Twin Paradox" >}} with crystal-clear manifold-event precision by distinguishing **events** (coordinate-independent points of Minkowski spacetime) from their **coordinates** in three inertial frames: `home`, `outgoing` (boosted along $+\hat{\mathbf{x}}$ at $\beta = \frac{24}{25}$, so $\gamma = \frac{25}{7}$), and `incoming` (boosted along $-\hat{\mathbf{x}}$ at $\beta = \frac{24}{25}$ with origin at the turnaround event).

Because $7^2 + 24^2 = 25^2$ is a Pythagorean triple, every proper time and every frame coordinate is an **exact rational number**:

- **Start event** $E_0$: $(ct, x) = (0, 0)$ in `home` and `outgoing`.
- **Turnaround event** $E_{\text{turn}}$: in `home`, $(25c, 24c, 0, 0)$ ($25$ home years, $24$ light-years out); in `outgoing`, $(7c, 0, 0, 0)$ ($7$ traveller years!). Proper time elapsed for the traveller on the outbound leg: $\sqrt{25^2 - 24^2} = 7$ years.
- **Reunion event** $E_{\text{end}}$: in `home`, $(50c, 0, 0, 0)$ ($50$ home years); in `incoming`, $(7c, 0, 0, 0)$ ($7$ more traveller years!). Total traveller aging: $7 + 7 = 14$ years vs. $50$ years for the homebody.
- **Where did the missing $36$ years go?** From the traveller's perspective right *before* turnaround (`outgoing` simultaneous slice $t'_{\text{out}} = 7$ yr), the homebody is at $E_{\text{home,out}}$ with `home` time only $t_{\text{home}} = \frac{7}{\gamma} = \frac{49}{25} = 1.96$ years! Right *after* turnaround (`incoming` simultaneous slice $t'_{\text{in}} = 0$), the homebody is at $E_{\text{home,in}}$ with `home` time $50 - \frac{49}{25} = \frac{1201}{25} = 48.04$ years! Changing inertial frames at the turnaround sweeps the traveller's plane of simultaneity across $\frac{1201 - 49}{25} = \frac{1152}{25} = 46.08$ years of the homebody's worldline!

{{< fig src="images/functional-differential-geometry/sr-twin-paradox.svg" label="fig:sr-twins" alt="Minkowski spacetime diagram (x horizontal, ct vertical, in years and light-years) of Sussman and Wisdom's Twin Paradox with v/c = 24/25. The vertical black worldline shows the homebody aging from 0 to 50 years. The blue outbound segment from (0, 0) to (24, 25) and red inbound segment from (24, 25) to (0, 50) show the traveller aging 7 + 7 = 14 years. Dashed light cones at 45 degrees frame the diagram. The tilted blue outgoing simultaneity line from the turnaround point (24, 25) intersects the home worldline at t = 49/25 = 1.96 years, while the tilted red incoming simultaneity line intersects it at t = 1201/25 = 48.04 years, exposing the 46.08-year simultaneity gap." short="Minkowski spacetime diagram of the 24/25 c Twin Paradox" >}}Exact Minkowski geometry of Sussman and Wisdom's $v/c = 24/25$ Twin Paradox. The homebody follows the straight geodesic worldline from $t = 0$ to $t = 50$ yr (black, proper time $50$ yr); the traveller follows the broken worldline $(0, 0) \to (24, 25) \to (0, 50)$ (blue/red, proper time $7 + 7 = 14$ yr). Switching from the `outgoing` frame to the `incoming` frame at the turnaround tilts the hyperplane of simultaneity from $t_{\text{home}} = \frac{49}{25} = 1.96$ yr (dashed blue) to $t_{\text{home}} = \frac{1201}{25} = 48.04$ yr (dashed red), accounting cleanly for the entire asymmetry. Computed and drawn by the Wolfram kernel.{{< /fig >}}

## In Wolfram Language {#sec:sr-wl}

We verify the general 3D Lorentz boost interval invariance $B(\boldsymbol{\beta})^\top \eta B(\boldsymbol{\beta}) = \eta$, collinear velocity addition via matrix multiplication, non-commutativity (Wigner–Thomas rotation) of orthogonal boosts, and EVERY exact event coordinate and proper time in Sussman and Wisdom's Twin Paradox!

{{< marginnote >}}Reusable pure general 3D Lorentz boost matrix builder `boost3D[b]` from dimensionless velocity $\boldsymbol{\beta} = (v_x, v_y, v_z)$ via {{< eqref "eq:sr-boost-mat" >}}.{{< /marginnote >}}

```js
const boost3D = await show`Function[b, With[{b2 = b.b, g = 1/Sqrt[1 - b.b]}, Join[{Prepend[g b, g]}, MapThread[Prepend, {IdentityMatrix[3] + ((g - 1)/b2) Outer[Times, b, b], g b}]]]]`
```

$$
\begin{aligned}
B(\boldsymbol{\beta}) = {} & b\mapsto \text{With}\left[\left\{\text{b2}=b.b,g=\frac{1}{\sqrt{1-b.b}}\right\},\text{Join}\left[\{\text{Prepend}[g b,g]\},\right.\right.
\\ &\qquad \left.\left.\text{MapThread}\left[\text{Prepend},\left\{\text{IdentityMatrix}[3]+\frac{(g-1) \text{Outer}[\text{Times},b,b]}{\text{b2}},g b\right\}\right]\right]\right]
\end{aligned}
$$

{{< marginnote >}}General 3D Lorentz boost $B(\boldsymbol{\beta})$ for arbitrary $\boldsymbol{\beta} = (v_x, v_y, v_z)$: verifying $B^\top \eta B = \eta$ and $\det B = 1$ identically via `${boost3D}`!{{< /marginnote >}}

```js
await show`With[{b = {vx, vy, vz}, eta = DiagonalMatrix[{-1, 1, 1, 1}]}, With[{mat = ${boost3D}[b]}, Simplify[{Transpose[mat] . eta . mat - eta, Det[mat]}, b.b < 1]]]`
```

$$
\bigl\{B(\boldsymbol{\beta})^\top \eta B(\boldsymbol{\beta}) - \eta,\; \det B(\boldsymbol{\beta})\bigr\} = \left\{\left(
\begin{array}{cccc}
 0 & 0 & 0 & 0 \\
 0 & 0 & 0 & 0 \\
 0 & 0 & 0 & 0 \\
 0 & 0 & 0 & 0 \\
\end{array}
\right),1\right\}
$$

{{< marginnote >}}Composing two collinear $x$-boosts with velocities $\beta_a$ and $\beta_b$ recovers Einstein's relativistic velocity-addition formula $\beta_{ab} = (\beta_a + \beta_b)/(1 + \beta_a \beta_b)$ directly from matrix multiplication!{{< /marginnote >}}

```js
await show`With[{bx = Function[v, With[{g = 1/Sqrt[1 - v^2]}, {{g, g v}, {g v, g}}]]}, With[{prod = Simplify[bx[va] . bx[vb]]}, {FullSimplify[prod[[1, 2]]/prod[[1, 1]]], FullSimplify[TrigExpand[Tanh[ArcTanh[va] + ArcTanh[vb]]]]}]]`
```

$$
\bigl\{\beta_{ab}^{\text{matrix}},\; \tanh(\operatorname{arctanh}\beta_a + \operatorname{arctanh}\beta_b)\bigr\} = \left\{\frac{\text{va}+\text{vb}}{1+\text{va} \text{vb}},\frac{\text{va}+\text{vb}}{1+\text{va} \text{vb}}\right\}
$$

{{< marginnote >}}Twin Paradox (outbound & inbound legs, Section 11.3 of FDG): transforming $E_{\text{turn}} = (25c, 24c)$ into the `outgoing` frame ($\beta = 24/25$) yields $(7c, 0)$, confirming proper time $7c$ on each leg ($14c$ total vs $50c$ at home).{{< /marginnote >}}

```js
await show`With[{b = 24/25, g = 25/7}, With[{bInv = {{g, -g b}, {-g b, g}}, turnHome = {25 c, 24 c}, endHome = {50 c, 0}}, With[{turnOut = bInv . turnHome, endIn = {{g, g b}, {g b, g}} . (endHome - turnHome), tau = Function[v, Simplify[Sqrt[v[[1]]^2 - v[[2]]^2], c > 0]]}, {turnOut, endIn, tau[turnHome] + tau[endHome - turnHome], tau[endHome]}]]]`
```

$$
\bigl\{E_{\text{turn}}\big|_{\text{out}},\; E_{\text{end}}\big|_{\text{in}},\; c\,\tau_{\text{trav}},\; c\,\tau_{\text{home}}\bigr\} = \{\{7 c,0\},\{7 c,0\},14 c,50 c\}
$$

{{< marginnote >}}Twin Paradox simultaneity jump (FDG pages 183–184): mapping `home-at-outgoing-turning-point-event` $(7c, -\frac{168}{25}c)_{\text{out}}$ and `home-at-incoming-turning-point-event` $(0, -\frac{168}{25}c)_{\text{in}}$ back to the `home` frame reveals the exact jump from $\frac{49}{25}c$ to $\frac{1201}{25}c$ ($\Delta t_{\text{jump}} = \frac{1152}{25} = 46.08$ yr)!{{< /marginnote >}}

```js
await show`With[{b = 24/25, g = 25/7}, With[{bOut = {{g, g b}, {g b, g}}, bIn = {{g, -g b}, {-g b, g}}, turnHome = {25 c, 24 c}}, With[{homeOut = bOut . {7 c, -7 b c}, homeIn = turnHome + bIn . {0, -7 b c}}, {homeOut, homeIn, homeIn[[1]] - homeOut[[1]]}]]]`
```

$$
\bigl\{E_{\text{home,out}},\; E_{\text{home,in}},\; c\,\Delta t_{\text{jump}}\bigr\}_{\text{home}} = \left\{\left\{\frac{49 c}{25},0\right\},\left\{\frac{1201 c}{25},0\right\},\frac{1152 c}{25}\right\}
$$

## Exercises {#sec:sr-exercises}

{{< thm kind="exercise" note="Exercise 11.1 — Lorentz Decomposition and Wigner–Thomas Rotation" label="ex:sr-wigner" >}}
Multiply an $x$-boost $B_x(\beta_1)$ by an orthogonal $y$-boost $B_y(\beta_2)$ in Minkowski spacetime. Show that the product $L = B_y(\beta_2) B_x(\beta_1)$ is **not symmetric** ($L^\top \ne L$, whereas every pure boost {{< eqref "eq:sr-boost-mat" >}} is symmetric!), and perform the polar Lorentz decomposition $L = B(\boldsymbol{\beta}_{\text{eff}}) R(\theta_W)$ at $\beta_1 = \beta_2 = \frac{3}{5}$ ($\gamma_1 = \gamma_2 = \frac{5}{4}$) to find the exact Wigner–Thomas rotation angle $\theta_W$!
{{< /thm >}}

{{< details summary="Solution" >}}
Every pure boost matrix $B(\boldsymbol{\beta})$ in {{< eqref "eq:sr-boost-mat" >}} is symmetric ($B^\top = B$), whereas for $\beta_1 \beta_2 \ne 0$, the product $L = B_y(\beta_2) B_x(\beta_1)$ has $L_{12} = 0 \ne \gamma_1\gamma_2\beta_1\beta_2 = L_{21}$, so $L$ cannot be a pure boost! Extracting the effective boost velocity from the first column of $L$ ($\boldsymbol{\beta}_{\text{eff}} = (L_{10}, L_{20}, L_{30})/L_{00}$) and forming $R = B(\boldsymbol{\beta}_{\text{eff}})^{-1} L$ yields a pure spatial $z$-rotation! At $\beta_1 = \beta_2 = \frac{3}{5}$, $\gamma_1 = \gamma_2 = \frac{5}{4}$, giving $\gamma_{\text{eff}} = \frac{25}{16}$, $\beta_{\text{eff}} = (\frac{12}{25}, \frac{3}{5}, 0)$, and exact rotation matrix $\begin{pmatrix}\cos\theta_W & -\sin\theta_W \\ \sin\theta_W & \cos\theta_W\end{pmatrix} = \frac{1}{41}\begin{pmatrix} 40 & -9 \\ 9 & 40 \end{pmatrix}$ (a counterclockwise Wigner–Thomas rotation by $\arctan(9/40) \approx 12.68^\circ$, another Pythagorean triple $9^2 + 40^2 = 41^2$!).

{{< marginnote >}}Exact polar Lorentz decomposition $B_y(3/5) B_x(3/5) = B(\boldsymbol{\beta}_{\text{eff}}) R_z(\theta_W)$ exposing the $(9, 40, 41)$ Wigner–Thomas rotation!{{< /marginnote >}}

```js
await show`With[{l = ${boost3D}[{0, 3/5, 0}] . ${boost3D}[{3/5, 0, 0}]}, With[{b = l[[2 ;; 4, 1]]/l[[1, 1]]}, {b, Simplify[Inverse[${boost3D}[b]] . l]}]]`
```

$$
\bigl\{\boldsymbol{\beta}_{\text{eff}},\; R_z(\theta_W)\bigr\} = \left\{\left\{\frac{12}{25},\frac{3}{5},0\right\},\left(
\begin{array}{cccc}
 1 & 0 & 0 & 0 \\
 0 & \frac{40}{41} & -\frac{9}{41} & 0 \\
 0 & \frac{9}{41} & \frac{40}{41} & 0 \\
 0 & 0 & 0 & 1 \\
\end{array}
\right)\right\}
$$
{{< /details >}}
