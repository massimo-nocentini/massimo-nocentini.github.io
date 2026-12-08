---
title: "Canonical Transformations"
linkTitle: "Canonical Transformations"
weight: 10
label: "ch:canonical"
---

{{< newthought "In Lagrangian mechanics, every coordinate transformation" />}} preserves the form of the Euler–Lagrange equations. On phase space we gain far greater freedom: we may mix coordinates and momenta together via a **canonical transformation** $C(t, q', p') = (t, q, p)$, provided the transformation respects Hamilton's equations — a condition that turns out to be equivalent to preserving the **symplectic 2-form**, preserving all **Poisson brackets**, and locally descending from a **generating function**.{{< cite "sussman2015,arnold1980,cartan1922,goldstein1980" >}}

## Point Transformations and General Canonical Transformations {#sec:can-point}

Given a time-dependent configuration coordinate map $q = F(t, q')$, matching momenta via $\partial_2 L' = \partial_2 L \cdot \partial_1 F$ defines the lifted phase-space **point transformation**{{< index "point transformation" >}} (SICM's `F->CH`):

$$
C_H[F](t, q', p') := \Bigl(t,\; F(t, q'),\; p'\bigl(\partial_1 F(t, q')\bigr)^{-1}\Bigr), \label{eq:can-ftoch}
$$

together with the additive Hamiltonian shift (SICM's `F->K`) required whenever $F$ depends explicitly on time:

$$
K[F](t, q', p') := -p'\bigl(\partial_1 F(t, q')\bigr)^{-1}\,\partial_0 F(t, q'), \qquad H' := H \circ C_H[F] + K[F]. \label{eq:can-ftok}
$$

For a planar frame rotating at angular speed $\Omega$, $K[F]$ supplies the exact Coriolis term $-\Omega(x'p_{y'} - y'p_{x'}) = -\Omega L_z$!

More generally, a time-preserving phase-space diffeomorphism $C(t, q', p') = (t, q, p)$ is **canonical**{{< index "canonical transformation" >}} with respect to $(H, H')$ if every solution $\sigma'(t)$ of Hamilton's equations for $H'$ maps under $C$ to a solution $\sigma = C\circ\sigma'$ of Hamilton's equations for $H$ — equivalently, the vector-field pushforward diagram commutes:

$$
D_H \circ C = DC \cdot D_{H'}. \label{eq:can-cond}
$$

{{< fig src="images/classical-mechanics/fig-5-1.jpg" label="fig:sicm-5-1" alt="Commutative diagram showing a canonical transformation CH relating Hamiltonian phase-space evolution under H' to evolution under H." short="SICM Fig. 5.1: Canonical transformation relating two Hamiltonian descriptions" >}}SICM Figure 5.1 (CC BY-NC-SA 3.0, MIT Press). A canonical transformation $C_H$ carries every solution path of $H'$ onto a solution path of $H$.{{< /fig >}}

A classic non-point example is the **polar-canonical transformation**{{< index "polar-canonical transformation" >}}

$$
q = \sqrt{\frac{2I}{\alpha}}\sin\theta, \qquad p = \sqrt{2\alpha I}\cos\theta, \label{eq:can-polar-can}
$$

which mixes coordinates and momenta to collapse the harmonic oscillator $H(q, p) = \frac{p^2}{2m} + \frac{1}{2}kq^2$ (choosing $\alpha = \sqrt{km}$) straight into action-angle form $H'(\theta, I) = \sqrt{k/m}\,I = \omega I$!

## Symplectic Matrices, Poisson Invariance, and Poincaré's Integral Invariant {#sec:can-symplectic}

For a time-independent canonical transformation $C(t, q', p') = (t, \bar{C}(q', p'))$ with $H' = H\circ C$, condition {{< eqref "eq:can-cond" >}} must hold for *every* Hamiltonian $H$. Introducing the $2n\times 2n$ **standard symplectic matrix**{{< index "symplectic matrix" >}} $J = \begin{pmatrix} 0 & I_n \\ -I_n & 0 \end{pmatrix}$ (so Hamilton's equations read $\dot{\mathbf{z}} = J\nabla H$), {{< eqref "eq:can-cond" >}} holds universally if and only if the Jacobian $M = D\bar{C}$ is **symplectic**:

{{< theorem note="Equivalence of Canonical, Symplectic, and Poisson-Preserving Maps" label="thm:can-equiv" >}}
For any smooth phase-space map $\bar{C} : (q', p') \mapsto (q, p)$ on $\mathbb{R}^{2n}$ with Jacobian $M = D\bar{C}$, the following four conditions are equivalent:
1. **Canonical:** $D_H \circ C = DC \cdot D_{H\circ C}$ for every smooth Hamiltonian $H$;
2. **Symplectic Jacobian:** $M^T J M = J$ (equivalently $M J M^T = J$) everywhere;
3. **Poisson-bracket invariance:** $\{F\circ\bar{C},\, G\circ\bar{C}\}_{(q', p')} = \{F, G\}_{(q, p)} \circ \bar{C}$ for all smooth $F, G$;
4. **Symplectic 2-form invariance:** $\bar{C}^*\omega = \omega$, where $\omega = \sum_{i=1}^n dq^i \wedge dp_i$.
In particular, every canonical transformation preserves both $2n$-dimensional phase volume ($\det M = +1$) and the **Poincaré integral invariant** $\iint_{R'}\omega = \iint_{\bar{C}(R')}\omega$ over every 2D surface $R'$ in phase space.
{{< /theorem >}}

{{< proof >}}
Writing $\nabla_{z'} (H\circ\bar{C}) = M^T \nabla_z H$, Hamilton's flow pushes forward as $M J \nabla_{z'}(H\circ\bar{C}) = M J M^T \nabla_z H$, which equals $J\nabla_z H$ for all $H$ if and only if $M J M^T = J$ (equivalent to $M^T J M = J$ since $J^{-1} = -J$). For any $F, G$, $\{F\circ\bar{C}, G\circ\bar{C}\}' = (\nabla_{z'}F')^T J \nabla_{z'}G' = (\nabla_z F)^T (M J M^T)\nabla_z G$, establishing $(2)\Leftrightarrow(3)$. On tangent vectors $\xi, \eta$, $(\bar{C}^*\omega)(\xi, \eta) = (M\xi)^T J (M\eta) = \xi^T (M^T J M)\eta$, establishing $(2)\Leftrightarrow(4)$. Integrating $\bar{C}^*\omega = \omega$ over any 2D region $R'$ yields the Poincaré integral invariant directly.
{{< /proof >}}

{{< fig src="images/classical-mechanics/fig-5-2.jpg" label="fig:sicm-5-2" alt="A 2D region R' mapped by a canonical transformation CH to region R, illustrating equality of the sums of oriented projected areas onto the canonical (qi, pi) planes." short="SICM Fig. 5.2: Poincaré integral invariant of a canonical transformation" >}}SICM Figure 5.2 (CC BY-NC-SA 3.0, MIT Press). The Poincaré integral invariant: a canonical transformation preserves the sum of oriented projected areas $\sum_i \iint dq^i\,dp_i$ of any 2D region $R'$ in phase space.{{< /fig >}}

## Generating Functions and Epicyclic Motion {#sec:can-generating}

Because a canonical transformation preserves the phase-space action integral up to an exact differential $p\cdot dq - H\,dt = p'\cdot dq' - H'\,dt + dF$, every canonical transformation can be generated locally by a scalar **generating function**{{< index "generating function" >}} of one old variable and one new variable (four classical types linked by Legendre transforms):

| Type | Variables | Transformation equations | Hamiltonian shift |
|---|---|---|---|
| $F_1(t, q, q')$ | old $q$, new $q'$ | $p = \partial_1 F_1$, $\;p' = -\partial_2 F_1$ | $H' - H\circ C = \partial_0 F_1$ |
| $F_2(t, q, p')$ | old $q$, new $p'$ | $p = \partial_1 F_2$, $\;q' = \partial_2 F_2$ | $H' - H\circ C = \partial_0 F_2$ |
| $F_3(t, p, q')$ | old $p$, new $q'$ | $q = -\partial_1 F_3$, $\;p' = -\partial_2 F_3$ | $H' - H\circ C = \partial_0 F_3$ |
| $F_4(t, p, p')$ | old $p$, new $p'$ | $q = -\partial_1 F_4$, $\;q' = \partial_2 F_4$ | $H' - H\circ C = \partial_0 F_4$ |

Notice how cleanly every point transformation $q = F(t, q')$ arises from the linear $F_2$-type generator $F_2(t, q', p) = p\cdot F(t, q')$ (or symmetrically $F_2(t, q, p') = p'\cdot F^{-1}(t, q)$), including the reduction of the two-body gravitational problem to center-of-mass and relative coordinates!

### Epicyclic Approximation for Central-Force Orbits {#sec:can-epicycles}

In Section 5.4.4, Sussman and Wisdom use canonical point transformations to analyze nearly circular orbits in any power-law central force $F(r) = -\mu r^{1-n}$ (so $n = 3$ is Newtonian gravity $r^{-2}$, $n = 0$ is the isotropic Hooke oscillator $r^{+1}$). Expanding the effective potential around a circular orbit of radius $r_0$ and angular speed $\Omega$ gives radial epicyclic oscillations at frequency $\omega$ satisfying

$$
\frac{A}{\Omega} = \frac{n}{4}, \qquad \frac{\omega}{\Omega} = \sqrt{4 - n}, \label{eq:can-epicycle}
$$

where $A$ is Oort's shear parameter! Only for rational $\omega/\Omega$ do epicyclic orbits close (Bertrand's theorem selects $n = 3$, $\omega/\Omega = 1$ and $n = 0$, $\omega/\Omega = 2$ as the unique laws for which *all* bounded orbits close!).

{{< fig src="images/classical-mechanics/fig-5-diagram-3.jpg" label="fig:sicm-5-epitable" alt="Table of integer central-force exponents n = 0, 1, 2, 3, 4, 5 showing Oort ratio A/Omega = n/4 and epicyclic frequency ratio omega/Omega = sqrt(4 - n): 2, sqrt(3), sqrt(2), 1, 0, +-i." short="SICM Ch. 5 table: Epicyclic frequency ratios for central force laws" >}}SICM Chapter 5 table (CC BY-NC-SA 3.0, MIT Press). Oort shear ratio $A/\Omega = n/4$ and epicyclic-to-orbital frequency ratio $\omega/\Omega = \sqrt{4-n}$ for power-law central forces $F \propto r^{1-n}$ ($n = 0, \dots, 5$; circular orbits become unstable for $n > 4$).{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-5-3.jpg" label="fig:sicm-5-3" alt="Epicyclic orbit construction for inverse-square force F ~ r^-2 (n = 3, omega/Omega = 1) yielding a closed ellipse with the force center at one focus." short="SICM Fig. 5.3: Epicyclic orbit for inverse-square force (Kepler)" >}}SICM Figure 5.3 (CC BY-NC-SA 3.0, MIT Press). Epicyclic construction for $F \propto r^{-2}$ ($n = 3$, $\omega/\Omega = 1$): a closed ellipse with the center at a focus.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-5-4.jpg" label="fig:sicm-5-4" alt="Epicyclic orbit construction for linear Hooke force F ~ r (n = 0, omega/Omega = 2) yielding a closed centered ellipse." short="SICM Fig. 5.4: Epicyclic orbit for linear Hooke force" >}}SICM Figure 5.4 (CC BY-NC-SA 3.0, MIT Press). Epicyclic construction for $F \propto r$ ($n = 0$, $\omega/\Omega = 2$): a closed centered ellipse.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-5-5.jpg" label="fig:sicm-5-5" alt="Epicyclic orbit construction for F ~ r^(-3/4) (n = 7/4, omega/Omega = 3/2) closing after two orbital revolutions with three lobes." short="SICM Fig. 5.5: Epicyclic orbit for F ~ r^(-3/4)" >}}SICM Figure 5.5 (CC BY-NC-SA 3.0, MIT Press). Epicyclic construction for $F \propto r^{-3/4}$ ($n = 7/4$, $\omega/\Omega = 3/2$): a closed three-lobed rosette.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-5-6.jpg" label="fig:sicm-5-6" alt="Numerically integrated precessing rosette orbit for F ~ r^(-2.3) with irrational epicyclic frequency ratio." short="SICM Fig. 5.6: Numerically integrated precessing orbit for F ~ r^(-2.3)" >}}SICM Figure 5.6 (CC BY-NC-SA 3.0, MIT Press). Numerically integrated orbit for $F \propto r^{-2.3}$: irrational $\omega/\Omega = \sqrt{0.7}$ produces continuous apsidal precession.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-5-7.jpg" label="fig:sicm-5-7" alt="Numerically integrated nearly closed three-lobed orbit for F ~ r^(-3/4) closely matching the epicyclic approximation." short="SICM Fig. 5.7: Numerically integrated orbit for F ~ r^(-3/4)" >}}SICM Figure 5.7 (CC BY-NC-SA 3.0, MIT Press). Numerically integrated orbit for $F \propto r^{-3/4}$ confirming the epicyclic three-lobed geometry of {{< xref "fig:sicm-5-5" "full" >}}.{{< /fig >}}

{{< fig src="images/classical-mechanics/ch5-epicycles-symplectic.svg" label="fig:wl-ch5-epicycles-symplectic" alt="Two-panel Wolfram vector graphic: left overlays epicyclic orbits for Kepler (w/Omega=1), Hooke (2), and r^(-3/4) (3/2); right shows a phase-space disc sheared twice under a symplectic canonical map while preserving exact area." short="Wolfram check: epicyclic central-force orbits and symplectic area preservation" >}}Wolfram kernel verification of Chapter 5: left, superimposed epicyclic orbits for Kepler ($\omega/\Omega = 1$), Hooke ($\omega/\Omega = 2$), and $r^{-3/4}$ ($\omega/\Omega = 3/2$); right, two iterates of a nonlinear symplectic map preserving the area of a phase-space disc identically.{{< /fig >}}

## Extended and Reduced Phase Space {#sec:can-extended}

To treat time-dependent transformations on the same geometric footing as autonomous ones, SICM Section 5.5 promotes time $t$ to an extra generalized coordinate $q^0 = t$ paired with a conjugate momentum $p_0 = -E$, defining the **extended Hamiltonian**{{< index "extended phase space" >}}

$$
\tilde{H}\bigl(\tau,\, (q^0, q),\, (p_0, p)\bigr) := H(q^0, q, p) + p_0, \label{eq:can-extended}
$$

parameterized by an independent curve parameter $\tau$. Hamilton's equations for $\tilde{H}$ immediately give $dq^0/d\tau = 1$ (so $\tau = t$), $dp_0/d\tau = -\partial_0 H = -dH/dt$, and the standard $(q, p)$ equations on the zero-level hypersurface $\tilde{H} = 0$. In extended phase space, the symplectic 2-form becomes $\tilde\omega = \sum_{i=1}^n dq^i\wedge dp_i + dt\wedge dp_0$, whose Stokes integral along a closed tube of trajectories on $\tilde{H} = 0$ yields the **Poincaré–Cartan integral invariant** $\oint (p\cdot dq - H\,dt)$.

## In Wolfram Language {#sec:can-wl}

We implement and verify every canonical-transformation engine of SICM Chapter 5 as stateless one-line Wolfram expressions: `F->CH`, `F->K`, `symplectic?`, Poisson-bracket invariance, the polar-canonical transformation and its $F_1$ generator, a non-canonical counterexample, two-body reduction via $F_2$, the epicyclic frequency law $\omega/\Omega = \sqrt{4 - n}$, and extended phase space!

{{< marginnote >}}Section 5.1: Pure `F->CH` and `F->K` operators transforming coordinates $q = F(t, q')$ and momenta $p = p'(\partial_1 F)^{-1}$, plus the time-dependent shift $K = -p'(\partial_1 F)^{-1}\partial_0 F$.{{< /marginnote >}}

```js
const fToCHK = await show`Function[{fMap, t, qp, pp}, With[{q = fMap[t, qp]}, With[{invJ = Inverse[D[q, {qp}]]}, With[{p = Simplify[pp . invJ]}, {{t, q, p}, Simplify[-p . D[q, t]]}]]]]`
```

$$
\begin{aligned}
C_{H,K} = {} & \{\text{fMap},t,\text{qp},\text{pp}\}\mapsto \text{With}\left[\{q=\text{fMap}(t,\text{qp})\},\text{With}\left[\left\{\text{invJ}=\left(\frac{\partial q}{\partial \text{qp}}\right)^{-1}\right\},\right.\right.
\\ &\qquad \left.\left.\text{With}\left[\{p=\text{Simplify}[\text{pp}.\text{invJ}]\},\left\{\{t,q,p\},\text{Simplify}\left[-p.\frac{\partial q}{\partial t}\right]\right\}\right]\right]\right]
\end{aligned}
$$

{{< marginnote >}}Applying `${fToCHK}` to polar coordinates $F(t, (r, \phi)) = (r\cos\phi, r\sin\phi)$ transforms the rectangular central-force Hamiltonian $H = \frac{p_x^2 + p_y^2}{2m} + V(\sqrt{x^2+y^2})$ cleanly to $H_{\text{polar}} = \frac{p_r^2}{2m} + \frac{p_\phi^2}{2mr^2} + V(r)$ with $K = 0$!{{< /marginnote >}}

```js
await show`With[{res = ${fToCHK}[Function[{s, u}, {u[[1]] Cos[u[[2]]], u[[1]] Sin[u[[2]]]}], t, {r, \[Phi]}, {pr, pph}]}, {Simplify[(Total[res[[1, 3]]^2])/(2 m) + V[r]], res[[2]]}]`
```

$$
\bigl\{H_{\text{polar}},\; K\bigr\} = \left\{\frac{\text{pph}^2+\text{pr}^2 r^2}{2 m r^2}+V(r),0\right\}
$$

{{< marginnote >}}Section 5.2.1 (Rotating Coordinates): Applying `${fToCHK}` to a frame rotating at rate $\Omega$ automatically produces the exact Coriolis Hamiltonian shift $K = -\Omega(x'p_{y'} - y'p_{x'})$ and the transformed rotating-frame Hamiltonian $H' = \frac{p_{x'}^2+p_{y'}^2}{2m} - \Omega(x'p_{y'} - y'p_{x'})$!{{< /marginnote >}}

```js
await show`With[{res = ${fToCHK}[Function[{s, u}, {u[[1]] Cos[\[CapitalOmega] s] - u[[2]] Sin[\[CapitalOmega] s], u[[1]] Sin[\[CapitalOmega] s] + u[[2]] Cos[\[CapitalOmega] s]}], t, {xp, yp}, {pxp, pyp}]}, {res[[2]], Simplify[Total[res[[1, 3]]^2]/(2 m) + res[[2]]]}]`
```

$$
\bigl\{K_{\text{rot}},\; H'_{\text{rot}}\bigr\} = \left\{-\text{pyp} \text{xp} \Omega +\text{pxp} \text{yp} \Omega ,\frac{\text{pxp}^2+\text{pyp}^2-2 m \text{pyp} \text{xp} \Omega +2 m \text{pxp} \text{yp} \Omega }{2 m}\right\}
$$

{{< marginnote >}}Section 5.3: Reusable pure symplectic matrix tester `sympRes[qNew, pNew, qOld, pOld]` computing $M^T J M - J$ (vanishes identically if and only if $(q_{\text{old}}, p_{\text{old}}) \mapsto (q_{\text{new}}, p_{\text{new}})$ is canonical!).{{< /marginnote >}}

```js
const sympRes = await show`Function[{qn, pn, qo, po}, With[{n = Length[qo], m = D[Join[qn, pn], {Join[qo, po]}]}, With[{j = ArrayFlatten[{{ConstantArray[0, {n, n}], IdentityMatrix[n]}, {-IdentityMatrix[n], ConstantArray[0, {n, n}]}}]}, Simplify[Transpose[m] . j . m - j]]]]`
```

$$
\begin{aligned}
\mathcal{S} = {} & \{\text{qn},\text{pn},\text{qo},\text{po}\}\mapsto \text{With}\left[\left\{n=\text{Length}[\text{qo}],m=\frac{\partial \text{Join}[\text{qn},\text{pn}]}{\partial \text{Join}[\text{qo},\text{po}]}\right\},\right.
\\ &\qquad \left.\text{With}\left[\left\{j=\text{ArrayFlatten}\left[\left(
\begin{array}{cc}
 \text{ConstantArray}[0,\{n,n\}] & \text{IdentityMatrix}[n] \\
 -\text{IdentityMatrix}[n] & \text{ConstantArray}[0,\{n,n\}] \\
\end{array}
\right)\right]\right\},\text{Simplify}\left[m^T.j.m-j\right]\right]\right]
\end{aligned}
$$

{{< marginnote >}}Section 5.2 (Polar-Canonical Transformation): Checking that $q = \sqrt{2I/\alpha}\sin\theta$, $p = \sqrt{2\alpha I}\cos\theta$ satisfies $M^T J M - J = 0$ identically and reduces the harmonic oscillator $H = \frac{p^2}{2m} + \frac{1}{2}kq^2$ (with $\alpha = \sqrt{km}$) to $H'(\theta, I) = \sqrt{k/m}\,I$!{{< /marginnote >}}

```js
await show`With[{q = Sqrt[2 pI/\[Alpha]] Sin[\[Theta]], p = Sqrt[2 \[Alpha] pI] Cos[\[Theta]]}, {Simplify[${sympRes}[{q}, {p}, {\[Theta]}, {pI}], \[Alpha] > 0 && pI > 0], Simplify[(p^2/(2 m) + (1/2) k q^2) /. \[Alpha] -> Sqrt[k m], k > 0 && m > 0]}]`
```

$$
\bigl\{M^T J M - J,\; H'_{\text{HO}}(\theta, I)\bigr\} = \left\{\left(
\begin{array}{cc}
 0 & 0 \\
 0 & 0 \\
\end{array}
\right),\frac{k \text{pI}}{\sqrt{k m}}\right\}
$$

{{< marginnote >}}Section 5.3 (Non-canonical counterexample): Scaling momentum alone via $(q, p) = (q', 2p')$ fails the symplectic test ($M^T J M - J \ne 0$, since $\det M = 2 \ne 1$)!{{< /marginnote >}}

```js
await show`${sympRes}[{qp}, {2 pp}, {qp}, {pp}]`
```

$$
(M^T J M - J)_{(q', 2p')} = \left(
\begin{array}{cc}
 0 & 1 \\
 -1 & 0 \\
\end{array}
\right)
$$

{{< marginnote >}}Section 5.3 (Poisson-bracket invariance): Verifying directly that $\{F\circ C, G\circ C\}_{(\theta, I)} = \{F, G\}_{(q, p)}\circ C$ identically for two arbitrary symbolic functions $F(q, p)$ and $G(q, p)$ under the polar-canonical transformation!{{< /marginnote >}}

```js
await show`With[{q = Sqrt[2 pI/\[Alpha]] Sin[\[Theta]], p = Sqrt[2 \[Alpha] pI] Cos[\[Theta]]}, With[{fc = F[q, p], gc = G[q, p]}, Simplify[(D[fc, \[Theta]] D[gc, pI] - D[fc, pI] D[gc, \[Theta]]) - (Derivative[1, 0][F][q, p] Derivative[0, 1][G][q, p] - Derivative[0, 1][F][q, p] Derivative[1, 0][G][q, p]), \[Alpha] > 0 && pI > 0]]]`
```

$$
\{F\circ C, G\circ C\}_{(\theta, I)} - \{F, G\}_{(q, p)}\circ C = 0
$$

{{< marginnote >}}Section 5.4.1 (Type-1 Generating Function $F_1(q, \theta) = \frac{1}{2}\alpha q^2\cot\theta$): Solving $p = \partial_q F_1$ and $I = -\partial_\theta F_1$ for $(q, p)$ recovers the polar-canonical transformation {{< eqref "eq:can-polar-can" >}} exactly!{{< /marginnote >}}

```js
await show`With[{f1 = (1/2) \[Alpha] q^2 Cot[\[Theta]]}, Simplify[{q, p} /. Last[Solve[{p == D[f1, q], pI == -D[f1, \[Theta]]}, {q, p}]], \[Alpha] > 0 && pI > 0 && 0 < \[Theta] < Pi]]`
```

$$
\bigl(q(\theta, I),\; p(\theta, I)\bigr)_{F_1} = \left\{\sqrt{2} \sqrt{\frac{\text{pI}}{\alpha }} \sin (\theta ),\sqrt{2} \sqrt{\text{pI} \alpha } \cos (\theta )\right\}
$$

{{< marginnote >}}Section 5.4.3 (Type-2 Generating Function $F_2$ for Two-Body Reduction): Generating $x_{\text{cm}} = \frac{m_1 x_1 + m_2 x_2}{m_1 + m_2}$ and $x_{\text{rel}} = x_1 - x_2$ via $F_2 = P_{\text{cm}}\frac{m_1 x_1 + m_2 x_2}{m_1+m_2} + p_{\text{rel}}(x_1 - x_2)$ transforms the two-body kinetic energy into $\frac{P_{\text{cm}}^2}{2(m_1+m_2)} + \frac{p_{\text{rel}}^2}{2\mu}$ with reduced mass $\mu = \frac{m_1 m_2}{m_1 + m_2}$!{{< /marginnote >}}

```js
await show`With[{f2 = Pcm (Subscript[m, 1] x1 + Subscript[m, 2] x2)/(Subscript[m, 1] + Subscript[m, 2]) + prel (x1 - x2)}, With[{p1 = D[f2, x1], p2 = D[f2, x2]}, Collect[Simplify[p1^2/(2 Subscript[m, 1]) + p2^2/(2 Subscript[m, 2])], {Pcm, prel}, Factor]]]`
```

$$
T_{\text{2-body}}(P_{\text{cm}}, p_{\text{rel}}) = \frac{\text{Pcm}^2}{2 \left(m_1+m_2\right)}+\frac{\text{prel}^2 \left(m_1+m_2\right)}{2 m_1 m_2}
$$

{{< marginnote >}}Section 5.4.4 (Epicyclic Frequency Ratio {{< eqref "eq:can-epicycle" >}}): Expanding the effective potential $V_{\text{eff}}(r) = \frac{L^2}{2mr^2} - \frac{\mu}{n-2}r^{2-n}$ (for $F(r) = -\mu r^{1-n}$) around its circular-orbit minimum $r_0$ where $V'_{\text{eff}}(r_0) = 0$ (i.e. $L^2 = m\mu r_0^{4-n}$) yields $\omega^2/\Omega^2 = \frac{r_0^4 V''_{\text{eff}}(r_0)}{L^2/m} = 4 - n$!{{< /marginnote >}}

```js
await show`With[{veff = L2/(2 m r^2) - \[Mu]/(n - 2) r^(2 - n)}, With[{l2Rule = First[Solve[(D[veff, r] /. r -> r0) == 0, L2]]}, Simplify[(D[veff, {r, 2}] /. r -> r0 /. l2Rule)/(L2/(m r0^4) /. l2Rule)]]]`
```

$$
\left(\frac{\omega}{\Omega}\right)^2 = 4-n
$$

{{< marginnote >}}Verifying the epicyclic table (`fig-5-diagram-3.jpg`) for $n \in \{0, 1, 2, 3, 4, 5\}$: Oort ratio $A/\Omega = n/4$ and frequency ratio $\omega/\Omega = \sqrt{4 - n}$.{{< /marginnote >}}

```js
await show`Table[{n, n/4, Sqrt[4 - n]}, {n, 0, 5}]`
```

$$
\bigl\{\bigl(n,\; A/\Omega,\; \omega/\Omega\bigr)\bigr\}_{n=0}^5 = \left(
\begin{array}{ccc}
 0 & 0 & 2 \\
 1 & \frac{1}{4} & \sqrt{3} \\
 2 & \frac{1}{2} & \sqrt{2} \\
 3 & \frac{3}{4} & 1 \\
 4 & 1 & 0 \\
 5 & \frac{5}{4} & i \\
\end{array}
\right)
$$

{{< marginnote >}}Section 5.5 (Extended Phase Space): For $\tilde{H} = H(t, q, p) + p_0$, verifying that extended Hamilton's equations yield $\dot{t} = 1$, $\dot{q} = \partial_p H$, $\dot{p}_0 = -\partial_t H$, $\dot{p} = -\partial_q H$, and that $\tilde{H}$ is automatically conserved ($\{\tilde{H}, \tilde{H}\} = 0$)!{{< /marginnote >}}

```js
await show`With[{hExt = H[t, q, p] + Subscript[p, 0]}, {D[hExt, {{Subscript[p, 0], p}}], -D[hExt, {{t, q}}]}]`
```

$$
\begin{pmatrix} \dot{t} & \dot{q} \\ \dot{p}_0 & \dot{p} \end{pmatrix}_{\tilde{H}} = \left(
\begin{array}{cc}
 1 & H^{(0,0,1)}(t,q,p) \\
 -H^{(1,0,0)}(t,q,p) & -H^{(0,1,0)}(t,q,p) \\
\end{array}
\right)
$$

## Exercises {#sec:can-exercises}

{{< thm kind="exercise" note="Companion Exercise — Verification of a Non-Trivial Canonical Transformation" label="ex:can-log-transform" >}}
Determine for which constant $\beta$ the transformation $q = \ln(1 + \sqrt{q'}\cos p')$, $p = 2\beta(1 + \sqrt{q'}\cos p')\sqrt{q'}\sin p'$ is canonical, and verify $M^T J M = J$ symbolically.
{{< /thm >}}

{{< details summary="Solution" >}}
Computing the 2D Poisson bracket $\{q, p\}_{(q', p')} = \frac{\partial q}{\partial q'}\frac{\partial p}{\partial p'} - \frac{\partial q}{\partial p'}\frac{\partial p}{\partial q'}$ gives $\beta$, so the transformation is canonical if and only if $\beta = 1$!

{{< marginnote >}}Computing the symplectic determinant $\{q, p\}_{(q', p')}$ via `${sympRes}` confirms canonicity uniquely at $\beta = 1$.{{< /marginnote >}}

```js
await show`With[{q = Log[1 + Sqrt[qp] Cos[pp]], p = 2 \[Beta] (1 + Sqrt[qp] Cos[pp]) Sqrt[qp] Sin[pp]}, {Simplify[D[q, qp] D[p, pp] - D[q, pp] D[p, qp]], ${sympRes}[{q}, {p /. \[Beta] -> 1}, {qp}, {pp}]}]`
```

$$
\bigl\{\{q, p\}_{(q', p')},\; (M^T J M - J)_{\beta=1}\bigr\} = \left\{\beta ,\left(
\begin{array}{cc}
 0 & 0 \\
 0 & 0 \\
\end{array}
\right)\right\}
$$
{{< /details >}}
