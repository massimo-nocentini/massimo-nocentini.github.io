---
title: "Phase Space Structure"
linkTitle: "Phase Space Structure"
weight: 20
label: "ch:structure"
---

{{< newthought "Why do Hamiltonian surfaces of section" />}} look like intricate archipelagos — chains of elliptic islands nestled inside chaotic seas, separated by stubborn golden-mean barriers? In Chapter 4 of SICM, Sussman and Wisdom uncover the universal geometric mechanism that creates the **divided phase space** whenever an integrable system is perturbed: hyperbolic fixed points spawn transverse **homoclinic tangles**, rational tori shatter via the **Poincaré–Birkhoff theorem** into alternating elliptic and hyperbolic periodic orbits, and sufficiently irrational tori survive as **KAM invariant curves** until a sharp critical perturbation dissolves the last barrier to global chaos.{{< cite "sussman2015,poincare1892,arnold1963,chirikov1979" >}}

## Emergence of the Divided Phase Space {#sec:struct-divided}

Compare the phase plane of the undriven pendulum with the stroboscopic surface of section of the driven pendulum at zero drive amplitude ($A = 0$) and at tiny drive amplitude ($A = 0.001\,\text{m}$, $\omega = 4.2\,\omega_0$): even a $0.1\%$ perturbation replaces the single smooth separatrix by a thin chaotic layer and opens secondary resonance islands wherever the unperturbed orbital frequency is commensurate with the drive!

{{< fig src="images/classical-mechanics/fig-4-1.jpg" label="fig:sicm-4-1" alt="Undriven pendulum phase plane divided into central libration zone and upper and lower circulation zones by the separatrix." short="SICM Fig. 4.1: Phase plane of the undriven pendulum" >}}SICM Figure 4.1 (CC BY-NC-SA 3.0, MIT Press). The three regions of the undriven pendulum phase plane separated by the homoclinic separatrix.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-4-2.jpg" label="fig:sicm-4-2" alt="Stroboscopic surface of section of the driven pendulum at zero drive amplitude A = 0 reproducing the undriven pendulum contours." short="SICM Fig. 4.2: Driven pendulum section at zero drive amplitude" >}}SICM Figure 4.2 (CC BY-NC-SA 3.0, MIT Press). Stroboscopic surface of section with $A = 0$: sampling the integrable pendulum at period $2\pi/\omega$ traces its smooth level curves.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-4-3.jpg" label="fig:sicm-4-3" alt="Stroboscopic surface of section for small drive A = 0.001 m showing a narrow chaotic band around the separatrix and newly opened resonance islands." short="SICM Fig. 4.3: Divided phase space at small drive amplitude" >}}SICM Figure 4.3 (CC BY-NC-SA 3.0, MIT Press). Switching on a tiny drive ($A = 0.001\,\text{m}$, $\omega = 4.2\,\omega_0$) already creates a divided phase space with resonance islands and a chaotic separatrix layer.{{< /fig >}}

## Linear Stability and Symplectic Eigenvalues {#sec:struct-stability}

Consider a fixed point $\mathbf{x}_*$ of a smooth area-preserving (or $2n$-dimensional symplectic) map $T$, with linearization $M = DT(\mathbf{x}_*)$ satisfying the **symplectic condition** $M^T J M = J$. Taking determinants and characteristic polynomials reveals a rigid geometric symmetry of the spectrum:

{{< theorem note="Symplectic Reciprocity of Characteristic Multipliers" label="thm:struct-symplectic-spec" >}}
If $M \in \mathrm{Sp}(2n, \mathbb{R})$ is a real $2n\times 2n$ symplectic matrix ($M^T J M = J$), then its characteristic polynomial $P(\lambda) = \det(M - \lambda I)$ is **palindromic**:

$$
P(\lambda) = \lambda^{2n}\,P(\lambda^{-1}). \label{eq:struct-palindromic}
$$

Hence eigenvalues occur in reciprocal pairs $\{\lambda, \lambda^{-1}\}$ (and since $M$ is real, complex eigenvalues occur in Krein quartets $\{\lambda, \bar\lambda, \lambda^{-1}, \bar\lambda^{-1}\}$). For a 2D area-preserving map ($\det M = 1$), stability is determined completely by the trace $\tau = \operatorname{tr} M$:
1. $|\tau| < 2$: **elliptic** (complex conjugate pair on the unit circle, $|\lambda_\pm| = 1$, linearly stable);
2. $\tau > 2$: **hyperbolic** (positive real pair $\lambda_+ > 1 > \lambda_- = \lambda_+^{-1} > 0$, unstable);
3. $\tau < -2$: **hyperbolic with reflection** (negative real pair $\lambda_- < -1 < \lambda_+ < 0$, unstable);
4. $|\tau| = 2$: **parabolic** (bifurcation threshold, $\lambda_\pm = \pm 1$).
{{< /theorem >}}

{{< proof >}}
Since $J^{-1} = -J$ and $M^T J M = J$, we have $M^{-1} = -J M^T J$. Therefore $P(\lambda) = \det(M - \lambda I) = \det(M^T - \lambda I) = \det(-J(M^T - \lambda I)J) = \det(M^{-1} - \lambda I) = \det(M^{-1})\det(I - \lambda M) = \lambda^{2n}\det(M - \lambda^{-1}I) = \lambda^{2n}P(\lambda^{-1})$, since $\det M = 1$. In 2D, $P(\lambda) = \lambda^2 - \tau\lambda + 1 = 0$ gives $\lambda_\pm = \frac{1}{2}\bigl(\tau \pm \sqrt{\tau^2 - 4}\bigr)$, yielding the four regimes immediately.
{{< /proof >}}

{{< fig src="images/classical-mechanics/fig-4-4.jpg" label="fig:sicm-4-4" alt="Complex plane diagram showing allowed eigenvalue pairs for a 2D symplectic map: either on the unit circle or reciprocal pairs on the real axis." short="SICM Fig. 4.4: Symplectic eigenvalues in 2D" >}}SICM Figure 4.4 (CC BY-NC-SA 3.0, MIT Press). Allowed characteristic multipliers of a 2D area-preserving map: either conjugate pairs on the unit circle (elliptic) or reciprocal pairs on the real axis (hyperbolic).{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-4-5.jpg" label="fig:sicm-4-5" alt="Complex plane diagram of a four-element Krein quartet of eigenvalues lambda, conj(lambda), 1/lambda, 1/conj(lambda) for a higher-dimensional symplectic map." short="SICM Fig. 4.5: Krein quartet of eigenvalues in higher dimensions" >}}SICM Figure 4.5 (CC BY-NC-SA 3.0, MIT Press). In $2n \ge 4$ dimensions, symplectic eigenvalues can depart the unit circle in four-element Krein quartets $\{\lambda, \bar\lambda, \lambda^{-1}, \bar\lambda^{-1}\}$.{{< /fig >}}

## The Homoclinic Tangle {#sec:struct-homoclinic}

Near a hyperbolic fixed point $\mathbf{x}_*$, points converging to $\mathbf{x}_*$ under forward iteration $T^n$ form the **stable manifold** $W^s(\mathbf{x}_*)$, and points converging to $\mathbf{x}_*$ under backward iteration $T^{-n}$ form the **unstable manifold** $W^u(\mathbf{x}_*)$. In the integrable undriven pendulum, $W^s$ and $W^u$ coincide smoothly to form the separatrix. Under a generic perturbation, however, $W^s$ and $W^u$ split and intersect **transversely** at a **homoclinic point** $p \in W^s \cap W^u$!

Because $W^s$ and $W^u$ are both invariant under $T$ and $T^{-1}$, a single transverse intersection forces *infinitely many* intersections $T^n(p)$ accumulating on $\mathbf{x}_*$. Orientation preservation forces an intermediate secondary intersection between $p$ and $T(p)$, and area preservation forces the resulting lobes to stretch exponentially longer and thinner as they pile up near $\mathbf{x}_*$ — forming Poincaré's astonishing **homoclinic tangle**,{{< index "homoclinic tangle" >}} the geometric engine of Hamiltonian chaos!

{{< fig src="images/classical-mechanics/fig-4-6.jpg" label="fig:sicm-4-6" alt="Comparison of the curved stable and unstable manifolds Ws and Wu of the pendulum's unstable fixed point against the straight dotted tangent manifolds Vs and Vu of the linearized map." short="SICM Fig. 4.6: Pendulum vs linearized stable and unstable manifolds" >}}SICM Figure 4.6 (CC BY-NC-SA 3.0, MIT Press). The curved stable and unstable manifolds $W^s, W^u$ of the pendulum's unstable fixed point compared against the straight tangent manifolds $V^s, V^u$ of the linearized map.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-4-7.jpg" label="fig:sicm-4-7" alt="Schematic showing transverse intersection of stable manifold Ws and unstable manifold Wu creating an infinite sequence of forward and backward homoclinic images." short="SICM Fig. 4.7: Transverse homoclinic intersection" >}}SICM Figure 4.7 (CC BY-NC-SA 3.0, MIT Press). A single transverse crossing of $W^s$ and $W^u$ implies infinitely many forward and backward homoclinic intersections.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-4-8.jpg" label="fig:sicm-4-8" alt="Schematic showing orientation preservation forcing an intermediate crossing between a homoclinic point and its image, producing equal-area lobes." short="SICM Fig. 4.8: Orientation preservation and equal-area homoclinic lobes" >}}SICM Figure 4.8 (CC BY-NC-SA 3.0, MIT Press). Orientation preservation forces a secondary intersection between $p$ and $T(p)$, trapping equal-area lobes that stretch exponentially.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-4-9.jpg" label="fig:sicm-4-9" alt="Numerically computed homoclinic tangle for the periodically driven pendulum showing violently oscillating loops of the unstable manifold." short="SICM Fig. 4.9: Computed homoclinic tangle of the driven pendulum" >}}SICM Figure 4.9 (CC BY-NC-SA 3.0, MIT Press). Numerically computed homoclinic tangle of the driven pendulum: lobes oscillate with ever-growing amplitude as they approach the hyperbolic fixed point.{{< /fig >}}

## Integrable Systems and the Poincaré–Birkhoff Theorem {#sec:struct-pb}

An $n$-DOF Hamiltonian system is **Liouville integrable** when it possesses $n$ independent, mutually Poisson-commuting integrals $I_1, \dots, I_n$ ($\{I_i, I_j\} = 0$). In **action-angle coordinates**{{< index "action-angle coordinates" >}} $(\boldsymbol{\theta}, \mathbf{I})$, the Hamiltonian depends only on actions, $H = H_0(\mathbf{I})$, so $\dot{\mathbf{I}} = \mathbf{0}$ and $\dot{\boldsymbol{\theta}} = \boldsymbol{\omega}(\mathbf{I}) = \partial H_0/\partial \mathbf{I}$. Bounded trajectories wind around $n$-dimensional invariant tori: closed periodic orbits when frequencies are commensurate, dense quasiperiodic orbits when incommensurate.

{{< fig src="images/classical-mechanics/fig-4-10.jpg" label="fig:sicm-4-10" alt="Two periodic trajectories on the configuration torus illustrating commensurate rational frequency ratios." short="SICM Fig. 4.10: Commensurate periodic trajectories on a torus" >}}SICM Figure 4.10 (CC BY-NC-SA 3.0, MIT Press). Commensurate frequencies produce closed periodic trajectories on the invariant torus.{{< /fig >}}

On a 2D surface of section, an integrable twist map $T_0(\theta, I) = (\theta + 2\pi\alpha(I),\, I)$ with nonzero **twist** $\alpha'(I) \ne 0$ maps every horizontal circle $I = \text{const}$ onto itself with rotation number $\alpha(I)$.

{{< fig src="images/classical-mechanics/fig-4-11.jpg" label="fig:sicm-4-11" alt="Surface of section of an integrable twist map in action-angle coordinates showing horizontal invariant lines with varying rotation rates." short="SICM Fig. 4.11: Action-angle surface of section of an integrable twist map" >}}SICM Figure 4.11 (CC BY-NC-SA 3.0, MIT Press). Surface of section of an integrable twist map: trajectories populate horizontal lines $I = \text{const}$.{{< /fig >}}

What happens when a small area-preserving perturbation $T_\epsilon = T_0 + O(\epsilon)$ hits a **rational circle** $\alpha(I_*) = j/k$? Under the $k$-th iterate $T_0^k$, every point on $I = I_*$ is fixed, while points above twist clockwise and points below twist counterclockwise. By the intermediate value theorem, for each angle $\theta$, the perturbed map $T_\epsilon^k$ still has a unique point $I(\theta)$ on a closed curve $C_0$ whose angle does not change! Its image $C_1 = T_\epsilon^k(C_0)$ must enclose the **exact same area** as $C_0$ (by area preservation!), so $C_0$ and $C_1$ must intersect in an even number ($2mk$) of fixed points — alternating around the circle between **elliptic** (centers of new island chains!) and **hyperbolic** (spawning microscopic homoclinic tangles!).

{{< theorem note="Poincaré–Birkhoff Fixed-Point Theorem" label="thm:struct-pb" >}}
Let $T_\epsilon$ be an area-preserving perturbation of an integrable twist map $T_0(\theta, I) = (\theta + 2\pi\alpha(I), I)$ with $\alpha'(I_*) \ne 0$ near a rational circle $\alpha(I_*) = j/k$. For sufficiently small $\epsilon > 0$, the circle of fixed points of $T_0^k$ breaks up into an even number ($2mk \ge 2k$) of periodic points of period $k$ for $T_\epsilon$, alternating between elliptic and hyperbolic fixed points around the former invariant circle.
{{< /theorem >}}

{{< fig src="images/classical-mechanics/fig-4-12.jpg" label="fig:sicm-4-12" alt="Unperturbed iterate Tk showing a horizontal line of fixed points at rational rotation number j/k with opposite angular twist above and below." short="SICM Fig. 4.12: Unperturbed rational circle under Tk" >}}SICM Figure 4.12 (CC BY-NC-SA 3.0, MIT Press). Under $T_0^k$, the rational circle $\alpha(I_*) = j/k$ is a continuum of fixed points flanked by opposite twist directions.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-4-13.jpg" label="fig:sicm-4-13" alt="Perturbed map T_eps^k retaining opposite angular twist above and below the central resonant zone." short="SICM Fig. 4.13: Perturbed twist map T_eps^k" >}}SICM Figure 4.13 (CC BY-NC-SA 3.0, MIT Press). Under the perturbed iterate $T_\epsilon^k$, opposite twist persists above and below the resonance zone.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-4-14.jpg" label="fig:sicm-4-14" alt="Solid zero-angular-displacement curve C0 and its dotted area-preserving image C1 = T_eps^k(C0) intersecting in alternating fixed points." short="SICM Fig. 4.14: Curves C0 and C1 of the Poincaré–Birkhoff construction" >}}SICM Figure 4.14 (CC BY-NC-SA 3.0, MIT Press). The radial-mapping curve $C_0$ (solid) and its image $C_1 = T_\epsilon^k(C_0)$ (dotted) enclose equal area and therefore must cross in pairs.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-4-15.jpg" label="fig:sicm-4-15" alt="Local displacement arrows around two adjacent intersections of C0 and C1 showing a hyperbolic saddle on the left and an elliptic center on the right." short="SICM Fig. 4.15: Alternating hyperbolic and elliptic fixed points" >}}SICM Figure 4.15 (CC BY-NC-SA 3.0, MIT Press). Displacement arrows around consecutive $C_0 \cap C_1$ crossings force alternating hyperbolic (left) and elliptic (right) fixed points.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-4-16.jpg" label="fig:sicm-4-16" alt="Computed curves C0 and C1 for the 1:1 commensurability showing two intersections." short="SICM Fig. 4.16: Computed C0 and C1 for the 1:1 commensurability" >}}SICM Figure 4.16 (CC BY-NC-SA 3.0, MIT Press). Computed $C_0$ (solid) and $C_1$ (dotted) curves for the $1:1$ resonance.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-4-17.jpg" label="fig:sicm-4-17" alt="Surface of section of the 1:1 commensurability showing the elliptic island and hyperbolic saddle located precisely at the C0/C1 crossings." short="SICM Fig. 4.17: Surface of section of the 1:1 commensurability" >}}SICM Figure 4.17 (CC BY-NC-SA 3.0, MIT Press). Surface of section confirming the $1:1$ elliptic island and hyperbolic saddle at the $C_0 \cap C_1$ crossings.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-4-18.jpg" label="fig:sicm-4-18" alt="Computed curves C0 and C1 for the 1:3 commensurability intersecting six times across [-pi, pi]." short="SICM Fig. 4.18: Computed C0 and C1 for the 1:3 commensurability" >}}SICM Figure 4.18 (CC BY-NC-SA 3.0, MIT Press). Computed $C_0$ and $C_1$ curves for the $1:3$ resonance: six alternating intersections.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-4-19.jpg" label="fig:sicm-4-19" alt="Surface of section of the 1:3 commensurability displaying a chain of three elliptic islands separated by three hyperbolic points." short="SICM Fig. 4.19: Surface of section of the 1:3 commensurability" >}}SICM Figure 4.19 (CC BY-NC-SA 3.0, MIT Press). Surface of section of the $1:3$ resonance displaying the three elliptic islands predicted by {{< xref "fig:sicm-4-18" "full" >}}.{{< /fig >}}

## KAM Invariant Curves and Golden-Mean Dissolution {#sec:struct-kam}

Although rational tori are dense and every one shatters into a Poincaré–Birkhoff chain, the **Kolmogorov–Arnold–Moser (KAM) theorem**{{< index "KAM theorem" >}} guarantees that tori whose rotation number $\rho$ is **Diophantine** (badly approximated by rationals, $|\rho - p/q| > c/q^{2+\delta}$) survive small perturbations as smooth deformed invariant curves! In the standard map {{< eqref "eq:ham-standard-map" >}}, the most irrational — and therefore *last* surviving — rotational KAM curve has **golden-mean rotation number** $\rho_* = 1 - \frac{1}{\phi} = \frac{3 - \sqrt{5}}{2} = [0; 2, 1, 1, 1, \dots]$ (with $\phi = \frac{1+\sqrt{5}}{2}$). At $K = 0.95$ the curve is still smooth down to magnifications of $2\pi\times 10^7$; at Greene's critical value $K_c \approx 0.971635406$, it develops self-similar fractal gaps (a *cantorus*), opening a global chaotic transport channel across the entire cylinder!

{{< fig src="images/classical-mechanics/fig-4-20.jpg" label="fig:sicm-4-20" alt="Standard map surface of section at K = 0.95 highlighting the surviving golden-mean invariant curve with rotation number 1 - 1/phi." short="SICM Fig. 4.20: Golden-mean invariant curve at K = 0.95" >}}SICM Figure 4.20 (CC BY-NC-SA 3.0, MIT Press). The golden-mean invariant curve ($\rho_* = 1 - 1/\phi$) surviving in the standard map at $K = 0.95$.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-4-21.jpg" label="fig:sicm-4-21" alt="Magnification by 2 pi x 10^7 of a tiny segment of the golden-mean invariant curve at K = 0.95 showing it remains an unbroken smooth line." short="SICM Fig. 4.21: 2 pi x 10^7 magnification of the golden-mean curve" >}}SICM Figure 4.21 (CC BY-NC-SA 3.0, MIT Press). Magnified by $2\pi\times 10^7$, the golden-mean curve at $K = 0.95$ remains smooth and unbroken.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-4-22.jpg" label="fig:sicm-4-22" alt="Smooth relative visitation probability density along the golden-mean invariant curve at K = 0.95." short="SICM Fig. 4.22: Visitation density of the golden-mean curve at K = 0.95" >}}SICM Figure 4.22 (CC BY-NC-SA 3.0, MIT Press). Smooth visitation probability density along the golden-mean invariant curve at $K = 0.95$.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-4-23.jpg" label="fig:sicm-4-23" alt="Spiky fractal visitation probability density at the critical threshold K = 0.971635406 as the golden-mean invariant curve dissolves into a cantorus." short="SICM Fig. 4.23: Fractal visitation density at K_c = 0.971635406" >}}SICM Figure 4.23 (CC BY-NC-SA 3.0, MIT Press). At the critical threshold $K_c \approx 0.971635406$, the visitation density breaks into self-similar fractal spikes as the last rotational barrier dissolves.{{< /fig >}}

{{< fig src="images/classical-mechanics/ch4-homoclinic-kam.svg" label="fig:wl-ch4-homoclinic-kam" alt="Two-panel Wolfram vector graphic of the standard map: left at K = 0.6 showing unbroken blue KAM curves blocking the red separatrix chaos; right at K = 1.35 showing global red chaotic transport across the full [0, 2pi)^2 square after golden-mean KAM dissolution." short="Wolfram check: KAM barrier survival (K = 0.6) vs global chaos (K = 1.35)" >}}Wolfram kernel verification of KAM dissolution in the standard map: left ($K = 0.6 < K_c$), surviving blue rotational KAM curves confine the red chaotic separatrix orbit to a bounded strip; right ($K = 1.35 > K_c$), all spanning curves have dissolved and the red chaotic orbit diffuses globally across $[0, 2\pi)^2$.{{< /fig >}}

## In Wolfram Language {#sec:struct-wl}

We verify every algebraic stability and twist-map result of SICM Chapter 4 in pure one-line Wolfram Language: symplectic characteristic polynomial palindromicity in 4D, linear stability of the undriven pendulum equilibria, fixed-point and period-2 bifurcations of the Chirikov–Taylor standard map (finding the exact period-doubling threshold $K = 4$), Greene's residue $R = (2 - \operatorname{tr} M)/4$, Fibonacci rational convergents $F_{n-2}/F_n$ to the golden-mean rotation number $\rho_* = 1 - 1/\phi$, and Krein-quartet eigenvalues!

{{< marginnote >}}Section 4.2.1: Linearizing the undriven pendulum $\dot\theta = p/(ml^2)$, $\dot{p} = -mgl\sin\theta$ around the stable bottom $(\theta=0)$ and unstable top $(\theta=\pi)$ equilibria gives imaginary ($\pm i\omega_0$) versus real ($\pm\omega_0$) eigenvalues.{{< /marginnote >}}

```js
await show`With[{vf = {p/(m l^2), -m g l Sin[\[Theta]]}}, {Simplify[Eigenvalues[D[vf, {{\[Theta], p}}] /. {\[Theta] -> 0, p -> 0}]], Simplify[Eigenvalues[D[vf, {{\[Theta], p}}] /. {\[Theta] -> Pi, p -> 0}]]}]`
```

$$
\bigl\{\operatorname{spec}(0, 0),\; \operatorname{spec}(\pi, 0)\bigr\}_{\text{pend}} = \left(
\begin{array}{cc}
 -\frac{i \sqrt{g}}{\sqrt{l}} & \frac{i \sqrt{g}}{\sqrt{l}} \\
 -\frac{\sqrt{g}}{\sqrt{l}} & \frac{\sqrt{g}}{\sqrt{l}} \\
\end{array}
\right)
$$

{{< marginnote >}}Section 4.2.2: Reusable pure Jacobian `stdJac[th, K]` of the Chirikov–Taylor standard map $T_K(\theta, I) = (\theta + I + K\sin\theta,\, I + K\sin\theta)$ and Greene's residue $R = \frac{2 - \operatorname{tr} M}{4}$.{{< /marginnote >}}

```js
const stdJac = await show`Function[{th, k}, {{1 + k Cos[th], 1}, {k Cos[th], 1}}]`
```

$$
DT_K = \{\text{th},k\}\mapsto \left(
\begin{array}{cc}
 1+k \cos (\text{th}) & 1 \\
 k \cos (\text{th}) & 1 \\
\end{array}
\right)
$$

{{< marginnote >}}Fixed-point multipliers of the standard map at the hyperbolic origin $(0, 0)$ (unstable for all $K > 0$) and the elliptic center $(\pi, 0)$ (linearly stable for $0 < K < 4$, undergoing period-doubling bifurcation at $K = 4$ where $\operatorname{tr} = -2$)!{{< /marginnote >}}

```js
await show`{Simplify[Eigenvalues[${stdJac}[0, K]]], Simplify[Eigenvalues[${stdJac}[Pi, K]]], Reduce[-2 < Tr[${stdJac}[Pi, K]] < 2 && K > 0, K]}`
```

$$
\begin{aligned}
\bigl\{\operatorname{spec}(0, 0),\; \operatorname{spec}(\pi, 0),\; K_{\text{elliptic}}\bigr\} = {} & \left\{\left\{\frac{1}{2} \left(2+K-\sqrt{K} \sqrt{4+K}\right),\frac{1}{2} \left(2+K+\sqrt{K} \sqrt{4+K}\right)\right\},\right.
\\ &\qquad \left.\left\{\frac{1}{2} \left(2-\sqrt{-4+K} \sqrt{K}-K\right),\frac{1}{2} \left(2+\sqrt{-4+K} \sqrt{K}-K\right)\right\},0<K<4\right\}
\end{aligned}
$$

{{< marginnote >}}Period-2 orbit of the standard map: computing the monodromy matrix $M_2 = DT_K(\pi, \pi)\cdot DT_K(0, \pi)$, its determinant, trace $2 - K^2$, and Greene's residue $R_2 = K^2/4$ for the exact alternating period-2 orbit $(\theta, I) = (0, \pi) \leftrightarrow (\pi, \pi)$!{{< /marginnote >}}

```js
await show`With[{m2 = ${stdJac}[Pi, K] . ${stdJac}[0, K]}, {m2, Simplify[Det[m2]], Simplify[Tr[m2]], Simplify[(2 - Tr[m2])/4]}]`
```

$$
\bigl\{M_2,\; \det M_2,\; \operatorname{tr} M_2,\; R_2\bigr\} = \left\{\left(
\begin{array}{cc}
 K+(1-K) (1+K) & 2-K \\
 K-K (1+K) & 1-K \\
\end{array}
\right),1,2-K^2,\frac{K^2}{4}\right\}
$$

{{< marginnote >}}Section 4.2.3 (Theorem — Symplectic Palindromicity): Testing $P(\lambda) - \lambda^4 P(1/\lambda) = 0$ on a concrete $4\times 4$ symplectic matrix $M \in \mathrm{Sp}(4, \mathbb{R})$ with a genuine **Krein quartet** of complex eigenvalues $\{\lambda, \bar\lambda, \lambda^{-1}, \bar\lambda^{-1}\}$!{{< /marginnote >}}

```js
await show`With[{j4 = {{0, 0, 1, 0}, {0, 0, 0, 1}, {-1, 0, 0, 0}, {0, -1, 0, 0}}, m = {{1, 1, 0, 0}, {-1, 1, 0, 0}, {0, 0, 1/2, 1/2}, {0, 0, -1/2, 1/2}}}, {Simplify[Transpose[m] . j4 . m - j4], With[{p = CharacteristicPolynomial[m, \[Lambda]]}, Simplify[p - \[Lambda]^4 (p /. \[Lambda] -> 1/\[Lambda])]], Eigenvalues[m]}]`
```

$$
\bigl\{M^T J M - J,\; P(\lambda)-\lambda^4 P(\lambda^{-1}),\; \operatorname{spec}(M)\bigr\} = \left\{\left(
\begin{array}{cccc}
 0 & 0 & 0 & 0 \\
 0 & 0 & 0 & 0 \\
 0 & 0 & 0 & 0 \\
 0 & 0 & 0 & 0 \\
\end{array}
\right),0,\left\{1+i,1-i,\frac{1}{2}+\frac{i}{2},\frac{1}{2}-\frac{i}{2}\right\}\right\}
$$

{{< marginnote >}}Section 4.2.3 (General 2D area-preserving map): Verifying that for ANY $2\times 2$ matrix with $\det M = 1$, the product of eigenvalues equals $1$ and Greene's residue $R = (2 - \operatorname{tr} M)/4$ maps elliptic stability ($|\operatorname{tr} M| < 2$) cleanly onto the unit interval $0 < R < 1$!{{< /marginnote >}}

```js
await show`With[{m = {{a, b}, {c, (1 + b c)/a}}}, {Simplify[Times @@ Eigenvalues[m]], Simplify[Reduce[0 < (2 - \[Tau])/4 < 1, \[Tau]]]}]`
```

$$
\bigl\{\lambda_1\lambda_2,\; \{\tau : 0 < R(\tau) < 1\}\bigr\} = \{1,-2<\tau <2\}
$$

{{< marginnote >}}Section 4.5 (Poincaré–Birkhoff 1:1 and 1:2 resonances): Computing the exact action levels $I_*$ of the unperturbed twist map $T_0(\theta, I) = (\theta + I, I)$ with rational rotation numbers $0/1, 1/3, 1/2, 2/3, 1/1$ and verifying $T_0^k(\theta, 2\pi j/k) \equiv (\theta, 2\pi j/k) \pmod{2\pi}$.{{< /marginnote >}}

```js
await show`Table[With[{j = r[[1]], k = r[[2]]}, {j/k, Mod[k (2 Pi j/k), 2 Pi]}], {r, {{0, 1}, {1, 3}, {1, 2}, {2, 3}, {1, 1}}}]`
```

$$
\bigl\{\bigl(j/k,\; k\cdot 2\pi j/k \bmod 2\pi\bigr)\bigr\} = \left(
\begin{array}{cc}
 0 & 0 \\
 \frac{1}{3} & 0 \\
 \frac{1}{2} & 0 \\
 \frac{2}{3} & 0 \\
 1 & 0 \\
\end{array}
\right)
$$

{{< marginnote >}}Section 4.6 (KAM Golden Mean): Exact continued fraction of $\rho_* = 1 - 1/\phi = \frac{3 - \sqrt{5}}{2}$ and its first eight rational Fibonacci convergents $p_n/q_n = F_{n-1}/F_{n+1}$, whose periodic orbits Greene used to pinpoint $K_c \approx 0.971635406$!{{< /marginnote >}}

```js
await show`With[{rho = 1 - 1/GoldenRatio}, {FullSimplify[rho], ContinuedFraction[rho, 10], Convergents[rho, 8]}]`
```

$$
\bigl\{\rho_*,\; \operatorname{CF}(\rho_*),\; \{p_n/q_n\}_{n=1}^8\bigr\} = \left\{\frac{-1+\phi }{\phi },\{0,2,1,1,1,1,1,1,1,1\},\left\{0,\frac{1}{2},\frac{1}{3},\frac{2}{5},\frac{3}{8},\frac{5}{13},\frac{8}{21},\frac{13}{34}\right\}\right\}
$$

{{< marginnote >}}Section 4.6 (Diophantine optimality of the golden mean): Computing the approximation constants $q_n^2 |\rho_* - p_n/q_n|$ along the Fibonacci convergents — converging straight to the Hurwitz limit $1/\sqrt{5} \approx 0.447214$, the largest possible constant for any irrational number!{{< /marginnote >}}

```js
await show`With[{rho = 1 - 1/GoldenRatio}, {N[Table[Denominator[c]^2 Abs[rho - c], {c, Convergents[rho, 8]}], 6], N[1/Sqrt[5], 6]}]`
```

$$
\bigl\{\bigl(q_n^2\lvert\rho_* - p_n/q_n\rvert\bigr)_{n=1}^8,\; 1/\sqrt{5}\bigr\} = \{\{0.381966,0.472136,0.437694,0.450850,0.445825,0.447744,0.447011,0.447291\},0.447214\}
$$

{{< marginnote >}}Section 4.5: Iterating the Chirikov–Taylor standard map $T_{1/2}$ twice from the period-2 point $(0, \pi)$ traces $(0, \pi) \mapsto (\pi, \pi) \mapsto (2\pi, \pi) \equiv (0, \pi) \pmod{2\pi}$ with exact unit Jacobian determinant $\det DT_{1/2}^2 = 1$.{{< /marginnote >}}

```js
await show`With[{step = Function[pt, With[{in = pt[[2]] + (1/2) Sin[pt[[1]]]}, {pt[[1]] + in, in}]]}, With[{orb = NestList[step, {0, Pi}, 2]}, {orb, Simplify[Det[D[Nest[step, {th, i}, 2], {{th, i}}]]]}]]`
```

$$
\bigl\{\text{orbit}_2(0, \pi),\; \det DT_{1/2}^2\bigr\} = \left\{\left(
\begin{array}{cc}
 0 & \pi  \\
 \pi  & \pi  \\
 2 \pi  & \pi  \\
\end{array}
\right),1\right\}
$$

## Exercises {#sec:struct-exercises}

{{< thm kind="exercise" note="Exercise 4.3 — Standard Map Fixed-Point Stability" label="ex:struct-stdmap" >}}
For the Chirikov–Taylor standard map $T_K(\theta, I) = (\theta + I + K\sin\theta,\, I + K\sin\theta)$ on $\mathbb{T}^2$, determine the exact range of $K > 0$ for which the fixed point $(\pi, 0)$ is linearly stable, and find the angle of rotation per iteration as a function of $K$ inside that range.
{{< /thm >}}

{{< details summary="Solution" >}}
At $(\pi, 0)$, the Jacobian is $M = \begin{pmatrix} 1 - K & 1 \\ -K & 1 \end{pmatrix}$, which has $\det M = 1$ and $\operatorname{tr} M = 2 - K$. Linear (elliptic) stability requires $|\operatorname{tr} M| < 2$, i.e. $0 < K < 4$. Inside this interval the eigenvalues are $e^{\pm i\alpha}$ with $2\cos\alpha = 2 - K$, so the rotation angle per step is $\alpha(K) = \arccos(1 - K/2) = 2\arcsin(\sqrt{K}/2)$ (reaching $\alpha = \pi$, period-doubling, at $K = 4$).

{{< marginnote >}}Verifying the elliptic eigenvalue phase $\cos\alpha = 1 - K/2$ and the half-angle identity $\alpha(K) = 2\arcsin(\sqrt{K}/2)$ for $0 < K < 4$.{{< /marginnote >}}

```js
await show`With[{lam = Eigenvalues[${stdJac}[Pi, K]]}, {FullSimplify[Re[lam], 0 < K < 4], FullSimplify[Cos[2 ArcSin[Sqrt[K]/2]], 0 < K < 4]}]`
```

$$
\bigl\{\operatorname{Re}\lambda_\pm(\pi, 0),\; \cos\bigl(2\arcsin(\sqrt{K}/2)\bigr)\bigr\} = \left\{\left\{1-\frac{K}{2},1-\frac{K}{2}\right\},1-\frac{K}{2}\right\}
$$
{{< /details >}}
