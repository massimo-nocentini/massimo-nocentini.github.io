---
title: "Functional Notation, Lagrange's Equations, and Geodesics"
linkTitle: "Introduction"
weight: 10
label: "ch:intro"
---

{{< newthought "Stand at the North Pole" />}} and inscribe a reference line in the ice perpendicular to the Greenwich Meridian. Holding a stick parallel to that line, walk south down the Greenwich Meridian keeping the stick parallel to itself (always pointing East–West, orthogonal to your path). Reaching the Equator, the stick points due East along the Equator; turn East and walk a quarter of the globe to the $90^\circ\,\text{E}$ meridian, keeping the stick tangent to the Equator. Turn North and walk back to the North Pole, again keeping the stick parallel to itself (now pointing East–West across the $90^\circ\,\text{E}$ meridian). Back at the Pole, the stick stands **perpendicular** to the line you inscribed in the ice — rotated by $\pi/2$ despite never once having been turned locally.{{< cite "sussman2013" >}}

This famous holonomy experiment reveals two foundational truths of differential geometry:

1. **Intrinsic curvature is detectable from within.** Even a two-dimensional creature unaware of any ambient three-dimensional space discovers that the Earth is curved by parallel-transporting a stick around closed loops; for small loops the rotation angle is proportional to the enclosed area, and the proportionality constant is the Gaussian curvature $K = 1/R^2$.
2. **Static geometry governs free dynamics.** A particle constrained to move freely on a curved surface follows a solution of the Euler–Lagrange equations for the kinetic-energy Lagrangian $L = \frac{1}{2} m g_{ij}(q)\dot{q}^i\dot{q}^j$. Its trajectory turns out to be precisely the curve that parallel-transports its own velocity vector — a **geodesic** $\nabla_{\dot\gamma}\dot\gamma = 0$.

Following Sussman and Wisdom's Prologue and Chapter 1,{{< cite "sussman2013,sussman2001" >}} we first eliminate the type ambiguities of classical calculus using functional notation, and then establish symbolically that for any two-dimensional metric, the Euler–Lagrange residuals and the lowered geodesic-equation residuals agree identically.

## Functional Notation and Lagrange's Equations {#sec:intro-lagrange}

Traditional physics writes Lagrange's equations for a coordinate path $q(t)$ as $\frac{d}{dt}\frac{\partial L}{\partial \dot{q}} - \frac{\partial L}{\partial q} = 0$. As Sussman and Wisdom emphasize in the Prologue, this classical shorthand hides a genuine **type error**:{{< index "Lagrange equations" >}} $L(t, q, v)$ is a function of three arguments, so $\partial L/\partial \dot{q}$ is still a function of $(t, q, v)$, whereas $d/dt$ operates only on a function of one real variable $t$. Making the path composition explicit resolves the ambiguity completely.

{{< definition note="Local Tuple and Functional Lagrange Equations" label="def:intro-lagrange" >}}
Given a smooth configuration path $q : \mathbb{R} \to \mathbb{R}^n$, its **local tuple**{{< index "local tuple" >}} (or $1$-jet extension) is the function $\Gamma[q] : \mathbb{R} \to \mathbb{R} \times \mathbb{R}^n \times \mathbb{R}^n$ defined by

$$
\Gamma[q](t) = \bigl(t,\, q(t),\, Dq(t)\bigr),
$$

where $D$ denotes total differentiation with respect to the single real argument. For a Lagrangian $L : \mathbb{R} \times \mathbb{R}^n \times \mathbb{R}^n \to \mathbb{R}$ with slot partial derivatives $\partial_0$ (time), $\partial_1$ (coordinates), and $\partial_2$ (velocities), the **functional Lagrange equations**{{< index "functional Lagrange equations" >}} state that a realizable path $q$ annihilates the residual operator

$$
\mathcal{E}[L][q] := D\bigl(\partial_2 L \circ \Gamma[q]\bigr) - \partial_1 L \circ \Gamma[q] = 0. \label{eq:intro-lagrange}
$$
{{< /definition >}}

On the harmonic oscillator $L(t, q, v) = \frac{1}{2}mv^2 - \frac{1}{2}kq^2$, applying $\mathcal{E}[L]$ to a generic path $x(t)$ yields $m D^2 x(t) + k x(t) = 0$; applying it to the sinusoid $x(t) = a\cos(\omega t + \phi)$ yields $a(k - m\omega^2)\cos(\omega t + \phi) = 0$, immediately exposing the dispersion relation $\omega = \sqrt{k/m}$.

## Constrained Motion on the Two-Sphere $S^2$ {#sec:intro-sphere}

For a free particle of mass $m$ in $\mathbb{R}^3$, $L_{\text{free}}(t, \mathbf{r}, \mathbf{v}) = \frac{1}{2}m\|\mathbf{v}\|^2$. Constraining the particle to a sphere of radius $R$ parameterized by colatitude $\theta$ and longitude $\phi$ via

$$
F(\theta, \phi) = \bigl(R\sin\theta\cos\phi,\; R\sin\theta\sin\phi,\; R\cos\theta\bigr)
$$

lifts to a state transformation $C[F](t, q, v) = \bigl(t,\, F(q),\, DF(q)\,v\bigr)$ (the procedure `F->C` in *Functional Differential Geometry*). Composing $L_{\text{free}} \circ C[F]$ produces the spherical free-particle Lagrangian

$$
L_{\text{sphere}}(t, (\theta, \phi), (\dot\theta, \dot\phi)) = \frac{1}{2} m R^2 \dot\theta^2 + \frac{1}{2} m R^2 \sin^2\theta\,\dot\phi^2. \label{eq:intro-lsphere}
$$

Comparing {{< eqref "eq:intro-lsphere" >}} with the **metric**{{< index "metric on sphere" >}} of the sphere of radius $R$ acting on tangent vector fields $u, v$,

$$
g(u, v) = R^2\, d\theta(u)\, d\theta(v) + R^2 \sin^2\theta\, d\phi(u)\, d\phi(v), \label{eq:intro-gsphere}
$$

we see that $L_{\text{sphere}}$ is simply $\frac{1}{2} m\, g(\dot\gamma, \dot\gamma)$ — a coordinate-independent geometric formula!

{{< fig src="images/functional-differential-geometry/intro-octant-geodesic.svg" label="fig:intro-octant" alt="Two side-by-side panels on the unit 2-sphere. Left: a wireframe sphere highlighting the spherical octant triangle from North Pole to Equator along longitude 0, east to longitude 90 degrees, and back to the North Pole, with red tangent arrows showing a parallel-transported vector rotating by 90 degrees after completing the loop. Right: family of great-circle geodesics leaving the North Pole along meridians together with a tilted great circle crossing the equator." short="Parallel transport around an octant and great-circle geodesics on S^2" >}}Static curvature and free dynamics on $S^2$. Left: parallel-transporting a tangent stick around the spherical octant (Greenwich Meridian $\to$ Equator $\to$ $90^\circ\,\text{E}$ meridian $\to$ North Pole) produces a net $\pi/2$ rotation equal to the spherical area of the octant. Right: free particles on $S^2$ trace great circles (meridians and tilted equatorial planes), solving both the Euler–Lagrange equations and the geodesic parallel-transport equation $\nabla_{\dot\gamma}\dot\gamma = 0$. Computed and drawn by the Wolfram kernel.{{< /fig >}}

## Equivalence of Lagrange's Equations and Geodesics {#sec:intro-equivalence}

More generally, let $M$ be an $n$-dimensional manifold with a symmetric metric $g_{ij}(q)$ in local coordinates $q = (q^1, \dots, q^n)$ and free-particle Lagrangian

$$
L_g(t, q, v) = \frac{1}{2} m \sum_{i,j=1}^n g_{ij}(q)\, v^i v^j. \label{eq:intro-lg}
$$

The covariant derivative along a curve $\gamma : \mathbb{R} \to M$ (developed rigorously in {{< xref "ch:derivatives" "full" >}}) states that $\gamma$ is a **geodesic**{{< index "geodesic equation" >}} when its velocity vector is parallel-transported along itself:

$$
\nabla^{\gamma}_{\partial/\partial t}\, d\gamma\!\left(\frac{\partial}{\partial t}\right) = 0 \quad\Longleftrightarrow\quad \ddot{q}^i(t) + \sum_{j,k=1}^n \Gamma^i{}_{jk}\bigl(q(t)\bigr)\,\dot{q}^j(t)\,\dot{q}^k(t) = 0, \label{eq:intro-geodesic}
$$

where the **Christoffel symbols of the second kind**{{< index "Christoffel symbols" >}} derived from the metric $g$ are

$$
\Gamma^i{}_{jk} = \frac{1}{2} \sum_{\ell=1}^n g^{i\ell}\left(\frac{\partial g_{\ell j}}{\partial q^k} + \frac{\partial g_{\ell k}}{\partial q^j} - \frac{\partial g_{jk}}{\partial q^\ell}\right). \label{eq:intro-christoffel}
$$

{{< theorem note="Equivalence of Kinetic Euler–Lagrange and Geodesic Equations" label="thm:intro-lagrange-geodesic" >}}
For any smooth invertible symmetric metric tensor $g_{ij}(q)$ and mass $m > 0$, the Euler–Lagrange residual $\mathcal{E}_a[L_g][q]$ of the kinetic Lagrangian $L_g = \frac{1}{2} m g_{ij}(q) \dot{q}^i \dot{q}^j$ is identically equal to the mass-weighted lowered geodesic residual:

$$
\mathcal{E}_a[L_g][q] = m \sum_{i=1}^n g_{ai}(q)\left(\ddot{q}^i + \sum_{j,k=1}^n \Gamma^i{}_{jk}(q)\,\dot{q}^j \dot{q}^k\right). \label{eq:intro-equiv}
$$

In particular, since $g_{ai}$ is invertible, a smooth curve $q(t)$ satisfies the Euler–Lagrange equations for $L_g$ if and only if it is an affinely parameterized geodesic of the Levi-Civita connection of $g$.
{{< /theorem >}}

{{< proof >}}
Differentiating $L_g(q, \dot{q}) = \frac{1}{2} m g_{jk}(q)\dot{q}^j\dot{q}^k$ with respect to $\dot{q}^a$ and $q^a$ (using symmetry $g_{ak} = g_{ka}$) gives

$$
\frac{\partial L_g}{\partial \dot{q}^a} = m \sum_{i=1}^n g_{ai}(q)\,\dot{q}^i, \qquad \frac{\partial L_g}{\partial q^a} = \frac{1}{2} m \sum_{j,k=1}^n \frac{\partial g_{jk}}{\partial q^a}\,\dot{q}^j\dot{q}^k.
$$

Taking the total time derivative of $\partial L_g/\partial \dot{q}^a$ and splitting the quadratic velocity sum symmetrically across $j$ and $k$ yields

$$
\begin{aligned}
\frac{d}{dt}\frac{\partial L_g}{\partial \dot{q}^a} - \frac{\partial L_g}{\partial q^a}
&= m \sum_{i=1}^n g_{ai}\ddot{q}^i + m \sum_{j,k=1}^n \frac{\partial g_{aj}}{\partial q^k}\dot{q}^j\dot{q}^k - \frac{1}{2} m \sum_{j,k=1}^n \frac{\partial g_{jk}}{\partial q^a}\dot{q}^j\dot{q}^k \\
&= m \sum_{i=1}^n g_{ai}\ddot{q}^i + \frac{1}{2} m \sum_{j,k=1}^n \left(\frac{\partial g_{aj}}{\partial q^k} + \frac{\partial g_{ak}}{\partial q^j} - \frac{\partial g_{jk}}{\partial q^a}\right)\dot{q}^j\dot{q}^k.
\end{aligned}
$$

By {{< eqref "eq:intro-christoffel" >}}, the parenthesized expression is $2\sum_i g_{ai}\Gamma^i{}_{jk}$ (since $\sum_i g_{ai} g^{i\ell} = \delta_a^\ell$), establishing {{< eqref "eq:intro-equiv" >}}.
{{< /proof >}}

## In Wolfram Language {#sec:intro-wl}

We reproduce every symbolic computation from Sussman and Wisdom's Prologue and Chapter 1 as pure, composable one-line Wolfram Language expressions — building the functional Lagrange operator `eul` and the Levi-Civita Christoffel builder `chrOf` first, then reusing them to verify the harmonic oscillator, the spherical lift `F->C`, the exact Euler–Lagrange/geodesic equivalence for an arbitrary symbolic $2 \times 2$ metric $g_{ij}(u_0, u_1)$, and spherical geodesics.

{{< marginnote >}}The functional Euler–Lagrange residual operator $\mathcal{E}[L][q](t) = D(\partial_2 L \circ \Gamma[q])(t) - (\partial_1 L \circ \Gamma[q])(t)$ defined as a pure function with zero `Global` side effects.{{< /marginnote >}}

```js
const eulOp = await show`Function[{l, q}, D[Derivative[0, 0, 1][l][t, q[t], q'[t]], t] - Derivative[0, 1, 0][l][t, q[t], q'[t]]]`
```

$$
\mathcal{E} =
\{l,q\}\mapsto \frac{\partial l^{(0,0,1)}\left(t,q(t),q'(t)\right)}{\partial t}-l^{(0,1,0)}\left(t,q(t),q'(t)\right)
$$

{{< marginnote >}}Prologue check: applying `${eulOp}` to the harmonic-oscillator Lagrangian $L_{\text{harm}}(t, q, v) = \frac{1}{2}mv^2 - \frac{1}{2}kq^2$ on a literal path $x(t)$ and on the proposed sinusoid $a\cos(\omega t + \phi)$.{{< /marginnote >}}

```js
await show`With[{lHarm = Function[{t, q, v}, (1/2) m v^2 - (1/2) k q^2]}, {Simplify[${eulOp}[lHarm, x]], Factor[${eulOp}[lHarm, Function[s, a Cos[\[Omega] s + \[Phi]]]]]}]`
```

$$
\bigl\{\mathcal{E}[L_{\text{harm}}][x](t),\; \mathcal{E}[L_{\text{harm}}]\bigl[a\cos(\omega\,\cdot + \phi)\bigr](t)\bigr\} = \left\{k x(t)+m x''(t),a \left(k-m \omega ^2\right) \cos (\phi +t \omega )\right\}
$$

{{< marginnote >}}State-transformation lift `F->C` for the sphere embedding $F(\theta, \phi) = (R\sin\theta\cos\phi, R\sin\theta\sin\phi, R\cos\theta)$: composing $L_{\text{free}} \circ C[F]$ reproduces {{< eqref "eq:intro-lsphere" >}} cleanly.{{< /marginnote >}}

```js
await show`With[{emb = {R Sin[\[Theta][t]] Cos[\[Phi][t]], R Sin[\[Theta][t]] Sin[\[Phi][t]], R Cos[\[Theta][t]]}}, Collect[Simplify[TrigReduce[Total[D[emb, t]^2]] /. Cos[2 \[Theta][t]] -> 1 - 2 Sin[\[Theta][t]]^2], {\[Theta]'[t]^2, \[Phi]'[t]^2}] (m/2) /. {\[Theta][t] -> \[Theta], \[Phi][t] -> \[Phi], \[Theta]'[t] -> Subscript[v, \[Theta]], \[Phi]'[t] -> Subscript[v, \[Phi]]}]`
```

$$
L_{\text{sphere}}\bigl(t, (\theta, \phi), (v_\theta, v_\phi)\bigr) = \frac{1}{2} m \left(R^2 v_{\theta }^2+R^2 \sin ^2(\theta ) v_{\phi }^2\right)
$$

{{< marginnote >}}Reusable pure Levi-Civita Christoffel symbol builder $\Gamma^i{}_{jk}$ from coordinates `vars` and metric matrix `g` (reused below for both the general $2\times 2$ metric proof and $S^2$).{{< /marginnote >}}

```js
const chrOf = await show`Function[{vars, g}, With[{gi = Inverse[g], n = Length[vars]}, Simplify[Table[(1/2) Sum[gi[[i, l]] (D[g[[l, j]], vars[[k]]] + D[g[[l, k]], vars[[j]]] - D[g[[j, k]], vars[[l]]]), {l, n}], {i, n}, {j, n}, {k, n}]]]]`
```

$$
\begin{aligned}
\Gamma[g] = {} & \{\text{vars},g\}\mapsto \text{With}\left[\left\{\text{gi}=g^{-1},n=\text{Length}[\text{vars}]\right\},\text{Simplify}\left[\text{Table}\left[\frac{1}{2} \sum _l^n \text{gi}[[i,l]] \left(\frac{\partial g[[l,j]]}{\partial \text{vars}[[k]]}\right.\right.\right.\right.
\\ &\qquad \left.\left.\left.\left.+\frac{\partial g[[l,k]]}{\partial \text{vars}[[j]]}-\frac{\partial g[[j,k]]}{\partial \text{vars}[[l]]}\right),\{i,n\},\{j,n\},\{k,n\}\right]\right]\right]
\end{aligned}
$$

{{< marginnote >}}Checking {{< xref "thm:intro-lagrange-geodesic" "full" >}} symbolically for a completely general literal symmetric $2\times 2$ metric $g_{ij}(u_0, u_1)$: the difference between the Euler–Lagrange residuals and $m\,g\cdot(\ddot{q} + \Gamma\dot{q}\dot{q})$ vanishes identically!{{< /marginnote >}}

```js
await show`With[{q = {q0[t], q1[t]}, vars = {u0, u1}, gMat = {{Subscript[g, 0, 0][u0, u1], Subscript[g, 0, 1][u0, u1]}, {Subscript[g, 0, 1][u0, u1], Subscript[g, 1, 1][u0, u1]}}}, With[{gOnQ = gMat /. Thread[vars -> q], chr = ${chrOf}[vars, gMat] /. Thread[vars -> q], dq = D[q, t], ddq = D[q, {t, 2}]}, With[{lVal = (1/2) m dq . gOnQ . dq}, Simplify[Table[D[D[lVal, dq[[a]]], t] - D[lVal, q[[a]]], {a, 2}] - m gOnQ . Table[ddq[[i]] + Sum[chr[[i, j, k]] dq[[j]] dq[[k]], {j, 2}, {k, 2}], {i, 2}]]]]]`
```

$$
\mathcal{E}[L_g][q] - m\, g(q)\,\bigl(\ddot{q} + \Gamma(q)\dot{q}\dot{q}\bigr) = \{0,0\}
$$

{{< marginnote >}}Spherical Christoffel symbols of the second kind on $S^2$ of radius $R$ from `${chrOf}`: only $\Gamma^\theta{}_{\phi\phi} = -\sin\theta\cos\theta$ and $\Gamma^\phi{}_{\theta\phi} = \Gamma^\phi{}_{\phi\theta} = \cot\theta$ are nonzero (independent of $R$).{{< /marginnote >}}

```js
await show`${chrOf}[{\[Theta], \[Phi]}, {{R^2, 0}, {0, R^2 Sin[\[Theta]]^2}}]`
```

$$
\bigl\{\Gamma^\theta{}_{jk},\; \Gamma^\phi{}_{jk}\bigr\}_{S^2} = \left\{\left(
\begin{array}{cc}
 0 & 0 \\
 0 & -\cos (\theta ) \sin (\theta ) \\
\end{array}
\right),\left(
\begin{array}{cc}
 0 & \cot (\theta ) \\
 \cot (\theta ) & 0 \\
\end{array}
\right)\right\}
$$

## Exercises {#sec:intro-exercises}

{{< thm kind="exercise" note="Exercise 1.1 — Motion on a Sphere" label="ex:intro-sphere" >}}
The metric for a unit sphere, expressed in colatitude $\theta$ and longitude $\phi$, is $g(u, v) = d\theta(u)\,d\theta(v) + \sin^2\theta\,d\phi(u)\,d\phi(v)$. Compute the Lagrange equations for free motion on the sphere and verify that both the equator ($\theta = \pi/2$, $\dot\phi = \omega$) and any meridian ($\phi = \phi_0$, $\dot\theta = \omega$) are solutions.
{{< /thm >}}

{{< details summary="Solution" >}}
From $L = \frac{1}{2}\dot\theta^2 + \frac{1}{2}\sin^2\theta\,\dot\phi^2$ (setting $m = R = 1$), the Euler–Lagrange equations are

$$
\ddot\theta - \sin\theta\cos\theta\,\dot\phi^2 = 0, \qquad \frac{d}{dt}\bigl(\sin^2\theta\,\dot\phi\bigr) = \sin^2\theta\,\ddot\phi + 2\sin\theta\cos\theta\,\dot\theta\dot\phi = 0.
$$

- **Equator** ($\theta(t) = \pi/2$, $\phi(t) = \omega t + \phi_0$): $\ddot\theta = 0$, $\cos(\pi/2) = 0$, and $\ddot\phi = 0$, so both residuals vanish identically.
- **Meridian** ($\theta(t) = \omega t + \theta_0$, $\phi(t) = \phi_0$): $\ddot\theta = 0$ and $\dot\phi = \ddot\phi = 0$, so both residuals vanish identically.
By $SO(3)$ rotational symmetry of the unit sphere, every great circle is the image of the equator under a rotation, hence every geodesic on $S^2$ is a great circle traversed at constant speed.

{{< marginnote >}}Symbolic verification of the unit-sphere Euler–Lagrange residuals and their vanishing on both equatorial and meridian great circles.{{< /marginnote >}}

```js
await show`With[{l = (1/2) \[Theta]'[t]^2 + (1/2) Sin[\[Theta][t]]^2 \[Phi]'[t]^2}, With[{res = Simplify[{D[D[l, \[Theta]'[t]], t] - D[l, \[Theta][t]], D[D[l, \[Phi]'[t]], t] - D[l, \[Phi][t]]}]}, {res, Simplify[res /. {\[Theta] -> (Pi/2 &), \[Phi] -> (\[Omega] # + \[Phi]0 &)}], Simplify[res /. {\[Theta] -> (\[Omega] # + \[Theta]0 &), \[Phi] -> (\[Phi]0 &)}]}]]`
```

$$
\begin{aligned}
\bigl\{\mathcal{E}[L_{S^2}],\; \mathcal{E}\big|_{\text{equator}},\; \mathcal{E}\big|_{\text{meridian}}\bigr\} = {} & \left(
\begin{array}{cc}
 -\cos (\theta (t)) \sin (\theta (t)) \phi '(t)^2+\theta ''(t) & \sin (\theta (t)) \left(2 \cos (\theta (t)) \theta '(t) \phi '(t)+\sin (\theta (t)) \phi ''(t)\right) \\
 0 & 0 \\
 0 & 0 \\
\end{array}
\right)
\end{aligned}
$$
{{< /details >}}
