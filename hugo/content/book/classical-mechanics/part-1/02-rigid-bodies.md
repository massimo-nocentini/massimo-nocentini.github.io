---
title: "Rigid Bodies"
linkTitle: "Rigid Bodies"
weight: 20
label: "ch:rigid"
---

{{< newthought "The motion of a rigid body" />}} is the first genuinely three-dimensional triumph of Lagrangian mechanics — and also the gateway to surprising nonlinear instabilities, from the tumbling of a tossed tennis racket to the chaotic rotation of Saturn's moon Hyperion.{{< cite "sussman2015,goldstein1980,landau1976" >}} Following Sussman and Wisdom's Chapter 2, we separate translational and rotational kinetic energy, construct the antisymmetric angular-velocity operator directly from rotation matrices in $SO(3)$, derive Euler's equations and the dynamics of axisymmetric tops, analyze gravitational spin-orbit coupling, and eliminate Euler-angle singularities with unit quaternions.

## Rotational Kinetic Energy and Kinematics of Rotation {#sec:rigid-kinematics}

A rigid body is an aggregate of particles $\alpha$ whose pairwise distances remain fixed. Choosing a reference orientation with body-fixed vectors $\bar{\boldsymbol{\xi}}_\alpha$ measured from the center of mass $\mathbf{R}(t)$, the spatial position of particle $\alpha$ at time $t$ is $\mathbf{r}_\alpha(t) = \mathbf{R}(t) + M(t)\bar{\boldsymbol{\xi}}_\alpha$, where $M(t) \in SO(3)$ is a proper orthogonal rotation matrix ($M^T M = I$, $\det M = +1$). Because $\sum_\alpha m_\alpha \bar{\boldsymbol{\xi}}_\alpha = \mathbf{0}$, the kinetic energy splits cleanly into translational and rotational parts:

$$
T = \frac{1}{2}\Bigl(\sum_\alpha m_\alpha\Bigr)\|\dot{\mathbf{R}}\|^2 + \frac{1}{2}\sum_\alpha m_\alpha \|\dot{M}\bar{\boldsymbol{\xi}}_\alpha\|^2 = T_{\text{cm}} + T_{\text{rot}}. \label{eq:rigid-t-split}
$$

Differentiating $M(t)M(t)^T = I$ yields $\dot{M}M^T + M\dot{M}^T = 0$, proving that $\mathcal{A}(\boldsymbol{\omega}) := \dot{M}M^T$ is antisymmetric. Every $3\times 3$ antisymmetric matrix acts as a cross product $\mathcal{A}(\boldsymbol{\omega})\mathbf{x} = \boldsymbol{\omega}\times\mathbf{x}$, defining the **spatial angular velocity**{{< index "angular velocity" >}} $\boldsymbol{\omega}$ and the **body-frame angular velocity** $\boldsymbol{\omega}' := M^T\boldsymbol{\omega}$, whose antisymmetric matrix is $\mathcal{A}(\boldsymbol{\omega}') = M^T\dot{M}$.

{{< fig src="images/classical-mechanics/fig-2-1.jpg" label="fig:sicm-2-1" alt="Diagram of the rigid-body rotation operator M(t) carrying a body-fixed reference vector xi-bar to its spatial position xi = M xi-bar." short="SICM Fig. 2.1: Rigid-body orientation rotation M(t)" >}}SICM Figure 2.1 (CC BY-NC-SA 3.0, MIT Press). The rotation $M(t) \in SO(3)$ carries each constituent vector $\bar{\boldsymbol{\xi}}_\alpha$ from the reference configuration to its instantaneous spatial orientation $\boldsymbol{\xi}_\alpha(t) = M(t)\bar{\boldsymbol{\xi}}_\alpha$.{{< /fig >}}

## Inertia Tensor, Principal Axes, and Angular Momentum {#sec:rigid-inertia}

Since $\dot{\boldsymbol{\xi}}_\alpha = \boldsymbol{\omega}\times\boldsymbol{\xi}_\alpha = M(\boldsymbol{\omega}'\times\bar{\boldsymbol{\xi}}_\alpha)$, the rotational kinetic energy is a quadratic form in $\boldsymbol{\omega}'$ governed by the constant body-frame **inertia tensor**{{< index "inertia tensor" >}} $\mathbf{I}'$:

$$
T_{\text{rot}} = \frac{1}{2}\,\boldsymbol{\omega}'^T \mathbf{I}' \boldsymbol{\omega}', \qquad I'_{ij} = \sum_\alpha m_\alpha\bigl(\|\bar{\boldsymbol{\xi}}_\alpha\|^2\delta_{ij} - \bar\xi_{\alpha,i}\bar\xi_{\alpha,j}\bigr). \label{eq:rigid-inertia-tensor}
$$

Because $\mathbf{I}'$ is real symmetric and positive semi-definite, the spectral theorem guarantees an orthonormal triad of **principal axes** $(\hat{a}, \hat{b}, \hat{c})$ fixed in the body in which $\mathbf{I}' = \operatorname{diag}(A, B, C)$ with **principal moments of inertia**{{< index "principal moments of inertia" >}} $A, B, C \ge 0$ satisfying the triangle inequalities $A + B \ge C$, $B + C \ge A$, $C + A \ge B$. In principal-axis components,

$$
T_{\text{rot}} = \frac{1}{2}\Bigl(A(\omega'^a)^2 + B(\omega'^b)^2 + C(\omega'^c)^2\Bigr), \qquad \mathbf{L}' = \bigl(A\omega'^a,\, B\omega'^b,\, C\omega'^c\bigr), \qquad \mathbf{L} = M\mathbf{L}'. \label{eq:rigid-principal}
$$

## Euler Angles and Free Rigid-Body Motion {#sec:rigid-euler-free}

Following SICM Section 2.7, we parameterize $M \in SO(3)$ by **Z–X–Z Euler angles**{{< index "Euler angles" >}} $(\theta, \phi, \psi)$:

$$
M(\theta, \phi, \psi) := R_z(\phi)\,R_x(\theta)\,R_z(\psi). \label{eq:rigid-euler-m}
$$

Pulling back $M^T\dot{M}$ yields the body-frame angular velocity components $(\omega'^a, \omega'^b, \omega'^c)$ explicitly in terms of $(\theta, \phi, \psi, \dot\theta, \dot\phi, \dot\psi)$:

$$
\omega'^a = \dot\theta\cos\psi + \dot\phi\sin\theta\sin\psi, \quad \omega'^b = -\dot\theta\sin\psi + \dot\phi\sin\theta\cos\psi, \quad \omega'^c = \dot\phi\cos\theta + \dot\psi. \label{eq:rigid-euler-omega}
$$

Notice the coordinate singularity at $\sin\theta = 0$ (gimbal lock), where $\phi$ and $\psi$ degenerate into a single rotation about the $z$-axis. Away from $\theta = 0, \pi$, the free rigid-body Lagrangian $L_{\text{free}} = T_{\text{rot}}(\theta, \phi, \psi, \dot\theta, \dot\phi, \dot\psi)$ has no explicit dependence on $t$ or $\phi$, conserving both energy $E$ and spatial angular momentum $\mathbf{L}$ (and when $A = B$, also $p_\psi = C\omega'^c$).

{{< fig src="images/classical-mechanics/fig-2-2.jpg" label="fig:sicm-2-2" alt="Plot of relative numerical errors in total energy and spatial angular momentum components Lx, Ly, Lz over time for a free rigid body integrated in Euler angles." short="SICM Fig. 2.2: Energy and angular momentum conservation for a free rigid body" >}}SICM Figure 2.2 (CC BY-NC-SA 3.0, MIT Press). Relative numerical error in energy and spatial angular momentum components during Euler-angle integration of a free rigid body.{{< /fig >}}

In the body frame, conservation of both energy $2T = \frac{(L'^a)^2}{A} + \frac{(L'^b)^2}{B} + \frac{(L'^c)^2}{C}$ and angular-momentum magnitude $\|\mathbf{L}'\|^2 = (L'^a)^2 + (L'^b)^2 + (L'^c)^2$ confines $\mathbf{L}'(t)$ to the intersection curves (**polhodes**){{< index "polhode" >}} of the angular-momentum sphere and the inertia ellipsoid! For a triaxial body ($A < B < C$), trajectories encircle the smallest ($A$) and largest ($C$) principal axes stably, whereas the intermediate axis ($B$) sits at a hyperbolic saddle joined by heteroclinic separatrices — the celebrated **intermediate-axis (Tennis Racket / Dzhanibekov) instability**.

{{< fig src="images/classical-mechanics/fig-2-3.jpg" label="fig:sicm-2-3" alt="Projection of trajectories of the body-frame angular momentum vector L' onto a plane, showing closed loops around the A and C axes and saddle separatrices through the intermediate B axis." short="SICM Fig. 2.3: Polhode trajectories of a free triaxial rigid body" >}}SICM Figure 2.3 (CC BY-NC-SA 3.0, MIT Press). Trajectories of the body-frame angular momentum $\mathbf{L}'$ projected onto a plane, displaying stable equilibria at the minimum ($A$) and maximum ($C$) principal axes and the unstable saddle at the intermediate axis ($B$).{{< /fig >}}

## Euler's Equations {#sec:rigid-euler-eqs}

{{< theorem note="Euler's Equations for a Rigid Body" label="thm:rigid-euler" >}}
Let $\boldsymbol{\omega}' = (\omega'^a, \omega'^b, \omega'^c)$ be the body-frame angular velocity of a rigid body with principal moments $(A, B, C)$ subject to body-frame external torque $\mathbf{N}' = (N'^a, N'^b, N'^c)$. Then $\frac{d\mathbf{L}'}{dt} + \boldsymbol{\omega}'\times\mathbf{L}' = \mathbf{N}'$, which in principal-axis components reads

$$
\begin{aligned}
A\dot\omega'^a - (B - C)\omega'^b\omega'^c &= N'^a, \\
B\dot\omega'^b - (C - A)\omega'^c\omega'^a &= N'^b, \\
C\dot\omega'^c - (A - B)\omega'^a\omega'^b &= N'^c.
\end{aligned} \label{eq:rigid-euler-eqs}
$$
{{< /theorem >}}

{{< proof >}}
Since $\mathbf{L} = M\mathbf{L}'$ satisfies $\dot{\mathbf{L}} = \mathbf{N}$ in an inertial frame, differentiating gives $M\dot{\mathbf{L}}' + \dot{M}\mathbf{L}' = \mathbf{N}$. Left-multiplying by $M^T$ and using $M^T\dot{M} = \mathcal{A}(\boldsymbol{\omega}')$ yields $\dot{\mathbf{L}}' + \boldsymbol{\omega}'\times\mathbf{L}' = M^T\mathbf{N} = \mathbf{N}'$. Substituting $\mathbf{L}' = (A\omega'^a, B\omega'^b, C\omega'^c)$ produces {{< eqref "eq:rigid-euler-eqs" >}} directly.
{{< /proof >}}

Linearizing the torque-free equations {{< eqref "eq:rigid-euler-eqs" >}} around steady spin $(\omega_0, 0, 0)$, $(0, \omega_0, 0)$, or $(0, 0, \omega_0)$ gives squared perturbation frequencies $\lambda_a^2 = -\frac{(C-A)(B-A)}{BC}\omega_0^2 < 0$ (stable), $\lambda_c^2 = -\frac{(C-A)(C-B)}{AB}\omega_0^2 < 0$ (stable), and $\lambda_b^2 = +\frac{(C-B)(B-A)}{AC}\omega_0^2 > 0$ (exponentially unstable!).

## Axisymmetric Tops {#sec:rigid-top}

An **axisymmetric top**{{< index "axisymmetric top" >}} ($A = B$) pivoted at a fixed point at distance $R$ from its center of mass in uniform gravity $g$ has Euler-angle Lagrangian

$$
L_{\text{top}} = \frac{1}{2}A\bigl(\dot\theta^2 + \dot\phi^2\sin^2\theta\bigr) + \frac{1}{2}C\bigl(\dot\psi + \dot\phi\cos\theta\bigr)^2 - gMR\cos\theta. \label{eq:rigid-top-lag}
$$

Both $\phi$ and $\psi$ are cyclic, yielding two conserved momenta $p_\phi$ and $p_\psi = C(\dot\psi + \dot\phi\cos\theta)$ alongside total energy $E$, reducing the problem to a single degree of freedom in the tilt angle $\theta$ (exhibiting periodic nutation, nonuniform precession, and looping or cusped trajectories).

{{< fig src="images/classical-mechanics/fig-2-4.jpg" label="fig:sicm-2-4" alt="Diagram of an axisymmetric top pivoted at the origin in uniform gravity with Euler angles theta, phi, psi and center of mass at distance R along the symmetry axis." short="SICM Fig. 2.4: Axisymmetric top in uniform gravity" >}}SICM Figure 2.4 (CC BY-NC-SA 3.0, MIT Press). An axisymmetric top ($A = B$) fixed at a pivot in a uniform gravitational field.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-2-5.jpg" label="fig:sicm-2-5" alt="Time series of tilt angle pi minus theta of the axisymmetric top showing periodic nutation." short="SICM Fig. 2.5: Nutation of the axisymmetric top" >}}SICM Figure 2.5 (CC BY-NC-SA 3.0, MIT Press). Periodic variation of the tilt angle $\pi - \theta$ versus time (*nutation*).{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-2-6.jpg" label="fig:sicm-2-6" alt="Time series of precession angle phi of the axisymmetric top showing nonuniform precession." short="SICM Fig. 2.6: Precession angle of the axisymmetric top" >}}SICM Figure 2.6 (CC BY-NC-SA 3.0, MIT Press). Nonuniform precession of the azimuthal angle $\phi(t)$ coupled to nutation.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-2-7.jpg" label="fig:sicm-2-7" alt="Time series of rotation rate psi-dot of the axisymmetric top oscillating periodically with nutation." short="SICM Fig. 2.7: Spin rate psi-dot of the axisymmetric top" >}}SICM Figure 2.7 (CC BY-NC-SA 3.0, MIT Press). Periodic modulation of the spin coordinate rate $\dot\psi(t)$ as the top nutates.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-2-8.jpg" label="fig:sicm-2-8" alt="Parametric plot of tilt angle pi minus theta versus precession angle phi showing characteristic looping trajectories of the top's symmetry axis." short="SICM Fig. 2.8: Tilt versus precession path of the axisymmetric top" >}}SICM Figure 2.8 (CC BY-NC-SA 3.0, MIT Press). The path of the symmetry axis in the $(\phi, \pi - \theta)$ plane, displaying looping nutation–precession motion.{{< /fig >}}

## Spin-Orbit Coupling: The Moon, Mercury, and Hyperion {#sec:rigid-spin-orbit}

When an asymmetric rigid satellite ($A < B < C$) orbits a point mass $M'$ at distance $R(t)$ large compared to its size, expanding the gravitational potential $\sum_\alpha -\frac{GM'm_\alpha}{\|\mathbf{R} + \boldsymbol{\xi}_\alpha\|}$ to quadrupole order $O(R^{-3})$ yields MacCullagh's formula

$$
V_{\text{grav}} \approx -\frac{GM'M}{R} - \frac{GM'}{2R^3}\bigl(A + B + C - 3I\bigr), \label{eq:rigid-maccullagh}
$$

where $I = A\cos^2\alpha + B\cos^2\beta + C\cos^2\gamma$ is the moment of inertia about the line joining the centers!

{{< fig src="images/classical-mechanics/fig-2-9.jpg" label="fig:sicm-2-9" alt="Geometry of the gravitational potential between a point mass M' and a constituent particle m_alpha of an extended rigid body." short="SICM Fig. 2.9: Gravitational potential of a point mass and rigid body" >}}SICM Figure 2.9 (CC BY-NC-SA 3.0, MIT Press). Geometry for the quadrupole expansion of the gravitational potential between a point mass $M'$ and an extended rigid body.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-2-10.jpg" label="fig:sicm-2-10" alt="Direction cosines (angles alpha, beta, gamma) of the principal axes relative to the line between the centers." short="SICM Fig. 2.10: Principal-axis angles to the planet-satellite line" >}}SICM Figure 2.10 (CC BY-NC-SA 3.0, MIT Press). Orientation of the triaxial rigid body specified by the angles from the center-to-center line to the principal axes.{{< /fig >}}

Constraining the spin axis ($\hat{c}$) to be perpendicular to a Keplerian orbit of eccentricity $e$, semimajor axis $a$, mean motion $n$, and true anomaly $f(t)$, the angle $\theta$ of the long axis ($\hat{a}$) satisfies the **planar spin-orbit equation**{{< index "spin-orbit coupling" >}}

$$
\ddot\theta + \frac{\omega_s^2}{2}\left(\frac{a}{R(t)}\right)^3 \sin\bigl(2(\theta - f(t))\bigr) = 0, \qquad \omega_s := n\sqrt{\frac{3(B - A)}{C}}. \label{eq:rigid-spin-orbit}
$$

{{< fig src="images/classical-mechanics/fig-2-11.jpg" label="fig:sicm-2-11" alt="Diagram of the planar spin-orbit model with true anomaly f(t), radius R(t), and body orientation angle theta(t)." short="SICM Fig. 2.11: Planar spin-orbit coupling geometry" >}}SICM Figure 2.11 (CC BY-NC-SA 3.0, MIT Press). Planar spin-orbit model: the spin axis is normal to the Keplerian orbit plane, with body orientation $\theta$ and orbital true anomaly $f(t)$.{{< /fig >}}

For the Earth's Moon ($\omega_s/n \approx 0.026$, small out-of-roundness), $\theta - f$ executes gentle physical librations around $0$ (synchronous 1:1 lock). For Saturn's potato-shaped moon **Hyperion**{{< index "Hyperion" >}} ($\omega_s/n \approx 0.89$, $e \approx 0.1$), the synchronous and $3:2$ spin-orbit resonances overlap and $\theta - f$ tumbles chaotically!

{{< fig src="images/classical-mechanics/fig-2-12.jpg" label="fig:sicm-2-12" alt="Time series of theta minus f for the Moon over 50 orbit periods showing regular small-amplitude libration within +-1 radian." short="SICM Fig. 2.12: Regular libration of the Moon" >}}SICM Figure 2.12 (CC BY-NC-SA 3.0, MIT Press). Regular libration of $\theta - f$ for the Moon over 50 orbital periods.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-2-13.jpg" label="fig:sicm-2-13" alt="Time series of theta minus f for Hyperion over 50 orbit periods showing erratic chaotic tumbling across +-pi radians." short="SICM Fig. 2.13: Chaotic rotation of Hyperion" >}}SICM Figure 2.13 (CC BY-NC-SA 3.0, MIT Press). Chaotic rotation of $\theta - f$ for Hyperion ($\omega_s/n = 0.89$, $e = 0.1$) over 50 orbital periods.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-2-14.jpg" label="fig:sicm-2-14" alt="Phase portrait of phi = theta - f and phi-dot for zero orbital eccentricity showing pendulum-like libration islands and separatrices." short="SICM Fig. 2.14: Zero-eccentricity spin-orbit phase plane" >}}SICM Figure 2.14 (CC BY-NC-SA 3.0, MIT Press). Trajectories of $(\phi, \dot\phi)$ with $\phi = \theta - f$ when $e = 0$: the equation reduces exactly to an integrable pendulum in $2\phi$.{{< /fig >}}

{{< fig src="images/classical-mechanics/ch2-polhode-hyperion.svg" label="fig:wl-ch2-polhode-hyperion" alt="Two-panel Wolfram vector graphic: left shows polhode curves on the constant angular-momentum sphere for A=1, B=2, C=3.5 highlighting the unstable intermediate axis B; right shows the zero-eccentricity spin-orbit phase portrait for Hyperion's out-of-roundness parameter omega_s = 0.89." short="Wolfram check: polhodes on the L-sphere and spin-orbit phase portrait" >}}Wolfram kernel verification of Chapter 2's two geometric phase spaces: left, integrated Euler polhodes on $\|\mathbf{L}'\| = 1$ for $(A, B, C) = (1, 2, 3.5)$ displaying the red separatrix through the unstable intermediate axis $B$; right, zero-eccentricity spin-orbit contours for $\omega_s = 0.89$.{{< /fig >}}

## Nonsingular Coordinates and Quaternions {#sec:rigid-quaternions}

Because Euler angles fail at $\sin\theta = 0$, SICM Section 2.12 introduces **unit quaternions**{{< index "quaternions" >}} $\mathbf{q} = (q_0, q_1, q_2, q_3) \in S^3 \subset \mathbb{R}^4$ with $\|\mathbf{q}\|^2 = q_0^2 + q_1^2 + q_2^2 + q_3^2 = 1$, which double-cover $SO(3)$ smoothly everywhere without singularities via the orthogonal rotation matrix

$$
M(\mathbf{q}) = \begin{pmatrix}
q_0^2 + q_1^2 - q_2^2 - q_3^2 & 2(q_1 q_2 - q_0 q_3) & 2(q_1 q_3 + q_0 q_2) \\
2(q_1 q_2 + q_0 q_3) & q_0^2 - q_1^2 + q_2^2 - q_3^2 & 2(q_2 q_3 - q_0 q_1) \\
2(q_1 q_3 - q_0 q_2) & 2(q_2 q_3 + q_0 q_1) & q_0^2 - q_1^2 - q_2^2 + q_3^2
\end{pmatrix}. \label{eq:rigid-quat-m}
$$

Using $M(\mathbf{q})^T \dot{M}(\mathbf{q}) = \mathcal{A}(\boldsymbol{\omega}')$ (with $\|\mathbf{q}\|^2 = 1$ enforced by a Lagrange multiplier or exact projection), the body angular velocity is simply $\boldsymbol{\omega}' = 2\bigl(q_0\dot{\mathbf{v}} - \dot{q}_0\mathbf{v} - \mathbf{v}\times\dot{\mathbf{v}}\bigr)$ where $\mathbf{v} = (q_1, q_2, q_3)$, enabling accurate, singularity-free numerical integration for all orientations!

{{< fig src="images/classical-mechanics/fig-2-15.jpg" label="fig:sicm-2-15" alt="Plot of relative numerical errors in energy and spatial angular momentum components for quaternion integration of a free rigid body, staying near machine precision." short="SICM Fig. 2.15: Conservation errors in quaternion rigid-body integration" >}}SICM Figure 2.15 (CC BY-NC-SA 3.0, MIT Press). Relative errors in energy and spatial angular momentum during nonsingular quaternion integration of a free rigid body.{{< /fig >}}

## In Wolfram Language {#sec:rigid-wl}

We reproduce every rigid-body operator of SICM Chapter 2 in pure one-line Wolfram Language: `Rz`/`Rx`, `Euler->M`, `M->omega-body`, the free rigid-body Lagrangian, Euler's equations and intermediate-axis linear stability eigenvalues, the axisymmetric top Lagrangian and conserved momenta, MacCullagh's quadrupole potential, and unit-quaternion rotation and angular-velocity identities.

{{< marginnote >}}Elementary $z$- and $x$-rotation matrices $R_z(\alpha)$ and $R_x(\alpha)$ and the Z–X–Z Euler matrix $M(\theta, \phi, \psi) = R_z(\phi)R_x(\theta)R_z(\psi)$: checking orthogonality $M^T M = I$ and $\det M = 1$.{{< /marginnote >}}

```js
const eulerM = await show`Function[{\[Theta], \[Phi], \[Psi]}, {{Cos[\[Phi]], -Sin[\[Phi]], 0}, {Sin[\[Phi]], Cos[\[Phi]], 0}, {0, 0, 1}} . {{1, 0, 0}, {0, Cos[\[Theta]], -Sin[\[Theta]]}, {0, Sin[\[Theta]], Cos[\[Theta]]}} . {{Cos[\[Psi]], -Sin[\[Psi]], 0}, {Sin[\[Psi]], Cos[\[Psi]], 0}, {0, 0, 1}}]`
```

$$
M_{\text{Euler}} = \{\theta ,\phi ,\psi \}\mapsto \left(
\begin{array}{ccc}
 \cos (\phi ) & -\sin (\phi ) & 0 \\
 \sin (\phi ) & \cos (\phi ) & 0 \\
 0 & 0 & 1 \\
\end{array}
\right).\left(
\begin{array}{ccc}
 1 & 0 & 0 \\
 0 & \cos (\theta ) & -\sin (\theta ) \\
 0 & \sin (\theta ) & \cos (\theta ) \\
\end{array}
\right).\left(
\begin{array}{ccc}
 \cos (\psi ) & -\sin (\psi ) & 0 \\
 \sin (\psi ) & \cos (\psi ) & 0 \\
 0 & 0 & 1 \\
\end{array}
\right)
$$

{{< marginnote >}}Verifying that `${eulerM}[θ, φ, ψ]` belongs to $SO(3)$ identically for all symbolic angles: $M^T M = I_3$ and $\det M = 1$.{{< /marginnote >}}

```js
await show`With[{m = ${eulerM}[\[Theta], \[Phi], \[Psi]]}, {Simplify[Transpose[m] . m], Simplify[Det[m]]}]`
```

$$
\bigl\{M^T M,\; \det M\bigr\} = \left\{\left(
\begin{array}{ccc}
 1 & 0 & 0 \\
 0 & 1 & 0 \\
 0 & 0 & 1 \\
\end{array}
\right),1\right\}
$$

{{< marginnote >}}SICM's `M->omega-body` operator extracted directly from the antisymmetric matrix $M^T\dot{M} = \mathcal{A}(\boldsymbol{\omega}')$ (entries $(3,2), (1,3), (2,1)$) along an Euler-angle path $(\theta(t), \phi(t), \psi(t))$: reproduces {{< eqref "eq:rigid-euler-omega" >}} verbatim!{{< /marginnote >}}

```js
const omegaBodyEuler = await show`Function[{th, ph, ps, thd, phd, psd}, With[{m = ${eulerM}[th[t], ph[t], ps[t]]}, With[{w = Simplify[Transpose[m] . D[m, t]]}, Simplify[{w[[3, 2]], w[[1, 3]], w[[2, 1]]} /. {th[t] -> th, ph[t] -> ph, ps[t] -> ps, th'[t] -> thd, ph'[t] -> phd, ps'[t] -> psd}]]]]`
```

$$
\begin{aligned}
\boldsymbol{\omega}'_{\text{Euler}} = {} & \{\text{th},\text{ph},\text{ps},\text{thd},\text{phd},\text{psd}\}\mapsto \text{With}\left[\left\{m=\left(\{\theta ,\phi ,\psi \}\mapsto \left(
\begin{array}{ccc}
 \cos (\phi ) & -\sin (\phi ) & 0 \\
 \sin (\phi ) & \cos (\phi ) & 0 \\
 0 & 0 & 1 \\
\end{array}
\right).\left(
\begin{array}{ccc}
 1 & 0 & 0 \\
 0 & \cos (\theta ) & -\sin (\theta ) \\
 0 & \sin (\theta ) & \cos (\theta ) \\
\end{array}
\right).\left(
\begin{array}{ccc}
 \cos (\psi ) & -\sin (\psi ) & 0 \\
 \sin (\psi ) & \cos (\psi ) & 0 \\
 0 & 0 & 1 \\
\end{array}
\right)\right)(\text{th}(t),\text{ph}(t),\text{ps}(t))\right\},\right.
\\ &\qquad \left.\text{With}\left[\left\{w=\text{Simplify}\left[m^T.\frac{\partial m}{\partial t}\right]\right\},\text{Simplify}\left[\{w[[3,2]],w[[1,3]],w[[2,1]]\}\text{/.}\, \right.\right.\right.
\\ &\qquad \left.\left.\left.\left\{\text{th}(t)\to \text{th},\text{ph}(t)\to \text{ph},\text{ps}(t)\to \text{ps},\text{th}'(t)\to \text{thd},\text{ph}'(t)\to \text{phd},\text{ps}'(t)\to \text{psd}\right\}\right]\right]\right]
\end{aligned}
$$

{{< marginnote >}}Evaluating `${omegaBodyEuler}` on symbolic Euler angles $(\theta, \phi, \psi)$ and rates $(v_\theta, v_\phi, v_\psi)$: matches SICM Section 2.7's `show-expression` output identically!{{< /marginnote >}}

```js
await show`${omegaBodyEuler}[\[Theta], \[Phi], \[Psi], Subscript[v, \[Theta]], Subscript[v, \[Phi]], Subscript[v, \[Psi]]]`
```

$$
(\omega'^a, \omega'^b, \omega'^c) = \left\{\cos (\psi ) v_{\theta }+\sin (\theta ) \sin (\psi ) v_{\phi },-\sin (\psi ) v_{\theta }+\cos (\psi ) \sin (\theta ) v_{\phi },\cos (\theta ) v_{\phi }+v_{\psi }\right\}
$$

{{< marginnote >}}Evaluating the rotational kinetic energy $T_{\text{rot}} = \frac{1}{2}(A\omega'^a{}^2 + B\omega'^b{}^2 + C\omega'^c{}^2)$ for an axisymmetric body ($B = A$): $\psi$ disappears completely from $T_{\text{rot}}$, proving $\psi$ is cyclic!{{< /marginnote >}}

```js
await show`With[{wb = ${omegaBodyEuler}[\[Theta], \[Phi], \[Psi], Subscript[v, \[Theta]], Subscript[v, \[Phi]], Subscript[v, \[Psi]]]}, Simplify[(1/2) (A wb[[1]]^2 + A wb[[2]]^2 + C wb[[3]]^2)]]`
```

$$
T_{\text{rot}}\big|_{B=A} = \frac{1}{4} \left(2 A v_{\theta }^2+(A+C+(-A+C) \cos (2 \theta )) v_{\phi }^2+4 C \cos (\theta ) v_{\phi } v_{\psi }+2 C v_{\psi }^2\right)
$$

{{< marginnote >}}Section 2.9: Deriving Euler's torque-free equations directly from $\dot{\mathbf{L}}' + \boldsymbol{\omega}'\times\mathbf{L}' = \mathbf{0}$ and checking that BOTH rotational kinetic energy $T$ and $\|\mathbf{L}'\|^2$ have identically zero time derivative along Euler's flow!{{< /marginnote >}}

```js
await show`With[{w = {wa[t], wb[t], wc[t]}, iv = {A, B, C}}, With[{rhs = {(B - C)/A wb[t] wc[t], (C - A)/B wc[t] wa[t], (A - B)/C wa[t] wb[t]}, lVec = iv w}, With[{sub = Thread[D[w, t] -> rhs]}, {Simplify[D[(1/2) (iv . (w^2)), t] /. sub], Simplify[D[lVec . lVec, t] /. sub]}]]]`
```

$$
\Bigl\{\frac{dT_{\text{rot}}}{dt},\; \frac{d\|\mathbf{L}'\|^2}{dt}\Bigr\}_{\text{Euler}} = \{0,0\}
$$

{{< marginnote >}}Section 2.8.2 (Tennis Racket / Dzhanibekov Theorem): Linearizing torque-free Euler's equations around steady spin $(0, \omega_0, 0)$ about the intermediate axis $B$ ($A < B < C$): the Jacobian eigenvalues are $0$ and $\pm\omega_0\sqrt{\frac{(B-A)(C-B)}{AC}} \in \mathbb{R}$, proving exponential instability!{{< /marginnote >}}

```js
await show`With[{f = {(B - C)/A wb wc, (C - A)/B wc wa, (A - B)/C wa wb}}, FullSimplify[Eigenvalues[D[f, {{wa, wb, wc}}] /. {wa -> 0, wb -> Subscript[\[Omega], 0], wc -> 0}], 0 < A < B < C]]`
```

$$
\operatorname{spec}\bigl(DJ(0, \omega_0, 0)\bigr) = \left\{0,\frac{\sqrt{(-A+B) (-B+C)} \omega _0}{\sqrt{A C}},-\frac{\sqrt{(-A+B) (-B+C)} \omega _0}{\sqrt{A C}}\right\}
$$

{{< marginnote >}}Section 2.10: Axisymmetric top conserved momenta $p_\phi = \partial L_{\text{top}}/\partial \dot\phi$ and $p_\psi = \partial L_{\text{top}}/\partial \dot\psi$, plus the reduced effective potential $V_{\text{eff}}(\theta)$ obtained by eliminating $\dot\phi, \dot\psi$ in favor of $(p_\phi, p_\psi)$!{{< /marginnote >}}

```js
await show`With[{lTop = (1/2) A (vth^2 + vph^2 Sin[\[Theta]]^2) + (1/2) C (vps + vph Cos[\[Theta]])^2 - g M R Cos[\[Theta]]}, With[{sol = First[Solve[{D[lTop, vph] == Subscript[p, \[Phi]], D[lTop, vps] == Subscript[p, \[Psi]]}, {vph, vps}]]}, {Simplify[D[lTop, vph]], Simplify[D[lTop, vps]], Simplify[(1/2) A vph^2 Sin[\[Theta]]^2 + g M R Cos[\[Theta]] /. sol]}]]`
```

$$
\begin{aligned}
\bigl\{p_\phi,\; p_\psi,\; V_{\text{eff}}(\theta)\bigr\} = {} & \left\{C \cos (\theta ) (\text{vps}+\text{vph} \cos (\theta ))+A \text{vph} \sin ^2(\theta ),\right.
\\ &\qquad \left.C (\text{vps}+\text{vph} \cos (\theta )),g M R \cos (\theta )+\frac{\csc ^2(\theta ) \left(p_{\phi }-\cos (\theta ) p_{\psi }\right){}^2}{2 A}\right\}
\end{aligned}
$$

{{< marginnote >}}Section 2.11.1 (MacCullagh's quadrupole formula): Expanding the gravitational potential $-\frac{1}{\|\mathbf{R} + \epsilon\boldsymbol{\xi}\|}$ to second order in $\epsilon$ around $\mathbf{R} = (R, 0, 0)$ gives $-\frac{1}{R} + \frac{\epsilon \xi_x}{R^2} + \frac{\epsilon^2(\xi_y^2 + \xi_z^2 - 2\xi_x^2)}{2 R^3}$, whose mass sum yields $-\frac{GM'}{2R^3}(A+B+C-3I)$!{{< /marginnote >}}

```js
await show`Simplify[Normal[Series[-1/Sqrt[(R + \[Epsilon] x)^2 + (\[Epsilon] y)^2 + (\[Epsilon] z)^2], {\[Epsilon], 0, 2}]], R > 0]`
```

$$
-\frac{1}{\|\mathbf{R} + \epsilon\boldsymbol{\xi}\|} \approx \frac{-2 R^2+2 R x \epsilon +\left(-2 x^2+y^2+z^2\right) \epsilon ^2}{2 R^3}
$$

{{< marginnote >}}Section 2.12: Unit-quaternion rotation matrix $M(\mathbf{q})$ from {{< eqref "eq:rigid-quat-m" >}}: verifying $M(\mathbf{q})^T M(\mathbf{q}) = I_3$ and $\det M(\mathbf{q}) = 1$ whenever $\|\mathbf{q}\|^2 = q_0^2 + q_1^2 + q_2^2 + q_3^2 = 1$!{{< /marginnote >}}

```js
const quatM = await show`Function[{q0, q1, q2, q3}, {{q0^2 + q1^2 - q2^2 - q3^2, 2 (q1 q2 - q0 q3), 2 (q1 q3 + q0 q2)}, {2 (q1 q2 + q0 q3), q0^2 - q1^2 + q2^2 - q3^2, 2 (q2 q3 - q0 q1)}, {2 (q1 q3 - q0 q2), 2 (q2 q3 + q0 q1), q0^2 - q1^2 - q2^2 + q3^2}}]`
```

$$
M_{\text{quat}} = \{\text{q0},\text{q1},\text{q2},\text{q3}\}\mapsto \left(
\begin{array}{ccc}
 \text{q0}^2+\text{q1}^2-\text{q2}^2-\text{q3}^2 & 2 (\text{q1} \text{q2}-\text{q0} \text{q3}) & 2 (\text{q1} \text{q3}+\text{q0} \text{q2}) \\
 2 (\text{q1} \text{q2}+\text{q0} \text{q3}) & \text{q0}^2-\text{q1}^2+\text{q2}^2-\text{q3}^2 & 2 (\text{q2} \text{q3}-\text{q0} \text{q1}) \\
 2 (\text{q1} \text{q3}-\text{q0} \text{q2}) & 2 (\text{q2} \text{q3}+\text{q0} \text{q1}) & \text{q0}^2-\text{q1}^2-\text{q2}^2+\text{q3}^2 \\
\end{array}
\right)
$$

{{< marginnote >}}Checking $SO(3)$ orthogonality and unit determinant of `${quatM}` on the unit 3-sphere $q_0^2 + q_1^2 + q_2^2 + q_3^2 = 1$!{{< /marginnote >}}

```js
await show`With[{m = ${quatM}[q0, q1, q2, q3]}, {Simplify[Transpose[m] . m, q0^2 + q1^2 + q2^2 + q3^2 == 1], Factor[Det[m]]}]`
```

$$
\bigl\{M(\mathbf{q})^T M(\mathbf{q}),\; \det M(\mathbf{q})\bigr\} = \left\{\left(
\begin{array}{ccc}
 1 & 0 & 0 \\
 0 & 1 & 0 \\
 0 & 0 & 1 \\
\end{array}
\right),\left(\text{q0}^2+\text{q1}^2+\text{q2}^2+\text{q3}^2\right)^3\right\}
$$

{{< marginnote >}}Extracting body-frame angular velocity $\boldsymbol{\omega}'$ from $M(\mathbf{q})^T\dot{M}(\mathbf{q})$ on the unit sphere ($q_0^2+q_1^2+q_2^2+q_3^2=1$ and $\mathbf{q}\cdot\dot{\mathbf{q}} = 0$): recovers the exact singularity-free bilinear formula $\boldsymbol{\omega}' = 2(q_0\dot{\mathbf{v}} - \dot{q}_0\mathbf{v} - \mathbf{v}\times\dot{\mathbf{v}})$!{{< /marginnote >}}

```js
await show`With[{m = ${quatM}[q0[t], q1[t], q2[t], q3[t]]}, With[{w = Transpose[m] . D[m, t], norm = q0[t]^2 + q1[t]^2 + q2[t]^2 + q3[t]^2 == 1 && q0[t] q0'[t] + q1[t] q1'[t] + q2[t] q2'[t] + q3[t] q3'[t] == 0}, Simplify[{w[[3, 2]], w[[1, 3]], w[[2, 1]]}, norm]]]`
```

$$
\begin{aligned}
\boldsymbol{\omega}'(\mathbf{q}, \dot{\mathbf{q}}) = {} & \left\{2 \left(-\text{q1}(t) \text{q0}'(t)+\text{q0}(t) \text{q1}'(t)+\text{q3}(t) \text{q2}'(t)-\text{q2}(t) \text{q3}'(t)\right),\right.
\\ &\qquad \left.2 \left(-\text{q2}(t) \text{q0}'(t)-\text{q3}(t) \text{q1}'(t)+\text{q0}(t) \text{q2}'(t)+\text{q1}(t) \text{q3}'(t)\right),\right.
\\ &\qquad \left.2 \left(-\text{q3}(t) \text{q0}'(t)+\text{q2}(t) \text{q1}'(t)-\text{q1}(t) \text{q2}'(t)+\text{q0}(t) \text{q3}'(t)\right)\right\}
\end{aligned}
$$

## Exercises {#sec:rigid-exercises}

{{< thm kind="exercise" note="Sleeping Top Stability (cf. SICM Exercise 3.8)" label="ex:rigid-sleeping-top" >}}
For the axisymmetric top {{< eqref "eq:rigid-top-lag" >}} spinning vertically upright ($\theta = 0$) with angular velocity $\omega_3 = \dot\psi + \dot\phi$, determine the minimum spin rate required for linear stability of the **sleeping top** ($p_\phi = p_\psi = C\omega_3$).
{{< /thm >}}

{{< details summary="Solution" >}}
Setting $p_\phi = p_\psi = C\omega_3$ in the effective potential $V_{\text{eff}}(\theta) = \frac{p_\psi^2(1 - \cos\theta)^2}{2A\sin^2\theta} + gMR\cos\theta = \frac{C^2\omega_3^2}{2A}\tan^2(\theta/2) + gMR\cos\theta$ and expanding around $\theta = 0$ gives $V_{\text{eff}}(\theta) = gMR + \frac{1}{2}\left(\frac{C^2\omega_3^2}{4A} - gMR\right)\theta^2 + O(\theta^4)$. Thus the upright equilibrium is stable whenever $C^2\omega_3^2 > 4AgMR$, i.e., $\lvert\omega_3\rvert > \frac{2\sqrt{AgMR}}{C}$.

{{< marginnote >}}Symbolic Taylor expansion of $V_{\text{eff}}(\theta)$ for the sleeping top ($p_\phi = p_\psi = C\omega_3$) around $\theta = 0$: stability requires $\frac{C^2\omega_3^2}{4A} - gMR > 0$.{{< /marginnote >}}

```js
await show`Series[(C^2 Subscript[\[Omega], 3]^2 (1 - Cos[\[Theta]])^2)/(2 A Sin[\[Theta]]^2) + g M R Cos[\[Theta]], {\[Theta], 0, 2}] // Normal // Collect[#, \[Theta]] &`
```

$$
V_{\text{eff}}(\theta) = g M R+\frac{\theta ^2 \left(-4 A g M R+C^2 \omega _3^2\right)}{8 A} + O(\theta^4)
$$
{{< /details >}}
