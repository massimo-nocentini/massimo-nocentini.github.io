---
title: "Hamiltonian Mechanics"
linkTitle: "Hamiltonian Mechanics"
weight: 10
label: "ch:hamiltonian"
---

{{< newthought "Replacing generalized velocities by generalized momenta" />}} transforms the second-order Euler–Lagrange equations on the tangent bundle into a symmetric first-order vector field on **phase space** — revealing a hidden symplectic geometry in which volumes are preserved, conserved quantities form a Lie algebra under Poisson brackets, and the dramatic coexistence of order and chaos becomes directly visible through Poincaré surfaces of section.{{< cite "sussman2015,arnold1980,henon1964,chirikov1979" >}}

## Hamilton's Equations and the Legendre Transformation {#sec:ham-legendre}

Given a convex differentiable function $F(v)$, its **Legendre transformation**{{< index "Legendre transformation" >}} $G(w)$ is defined by inverting the slope relation $w = DF(v)$ for $v = v(w)$ and setting $G(w) := w\cdot v(w) - F(v(w))$. Geometrically, the sum $F(v) + G(w)$ equals the rectangular area $wv - w_0 v_0$ swept out beneath and beside the monotone graph of $DF$, ensuring the involutive duality $DG(w) = v$ and $F(v) + G(w) = w\cdot v$.

{{< fig src="images/classical-mechanics/fig-3-1.jpg" label="fig:sicm-3-1" alt="Geometric area interpretation of the Legendre transformation showing the curve w = DF(v) splitting the rectangle wv into areas F(v) and G(w)." short="SICM Fig. 3.1: Geometric area interpretation of the Legendre transform" >}}SICM Figure 3.1 (CC BY-NC-SA 3.0, MIT Press). Geometric area interpretation of the Legendre transformation: $F(v) + G(w) = wv - w_0 v_0$ with $w = DF(v)$ and $v = DG(w)$.{{< /fig >}}

Applying the Legendre transformation to a regular Lagrangian $L(t, q, v)$ in its velocity slot $v$ (with $(t, q)$ held as passive arguments) defines the **generalized momentum** $p = \partial_2 L(t, q, v)$ and the **Hamiltonian**{{< index "Hamiltonian" >}}

$$
H(t, q, p) := p\cdot v(t, q, p) - L\bigl(t, q, v(t, q, p)\bigr). \label{eq:ham-def}
$$

{{< theorem note="Hamilton's Equations and Equivalence with Euler–Lagrange" label="thm:ham-equations" >}}
For any regular Lagrangian $L(t, q, v)$ with Legendre transform $H(t, q, p)$, the slot derivatives satisfy $\partial_0 H = -\partial_0 L$, $\partial_1 H = -\partial_1 L$, and $\partial_2 H = v$. Consequently, a path $(q(t), p(t))$ satisfies **Hamilton's equations**{{< index "Hamilton's equations" >}}

$$
Dq(t) = \partial_2 H\bigl(t, q(t), p(t)\bigr), \qquad Dp(t) = -\partial_1 H\bigl(t, q(t), p(t)\bigr) \label{eq:ham-eqs}
$$

if and only if $q(t)$ solves the Euler–Lagrange equations $\mathcal{E}[L][q] = 0$ with $p(t) = (\partial_2 L \circ \Gamma[q])(t)$. Equivalently, {{< eqref "eq:ham-eqs" >}} are the stationarity conditions of the **phase-space action** $S_H[q, p](t_1, t_2) = \int_{t_1}^{t_2}\bigl[p(t)\cdot Dq(t) - H(t, q(t), p(t))\bigr]\,dt$ under independent endpoint-vanishing variations of $q$ and arbitrary variations of $p$.
{{< /theorem >}}

{{< proof >}}
Differentiating $H(t, q, p) = p\cdot v(t, q, p) - L(t, q, v(t, q, p))$ with respect to $(t, q, p)$ and using $p - \partial_2 L = 0$ cancels all $\partial v$ terms identically, yielding $\partial_0 H = -\partial_0 L$, $\partial_1 H = -\partial_1 L$, and $\partial_2 H = v$. Therefore $Dq = \partial_2 H$ recovers $p = \partial_2 L(t, q, Dq)$, while $Dp = -\partial_1 H = \partial_1 L(t, q, Dq)$ is precisely $D(\partial_2 L \circ \Gamma[q]) = \partial_1 L \circ \Gamma[q]$. For the phase-space action, integrating $\int p\cdot D\eta_q\,dt$ by parts gives $\delta S_H = \int \bigl[(Dq - \partial_2 H)\cdot\eta_p - (Dp + \partial_1 H)\cdot\eta_q\bigr]\,dt$.
{{< /proof >}}

When $L(t, q, v) = \frac{1}{2}v^T M(t, q) v + b(t, q)\cdot v + c(t, q)$ is quadratic in $v$ with symmetric invertible mass matrix $M$, the Legendre transform admits a closed algebraic formula (as in a point mass sliding along a helical track cut into a freely rotating vertical cylinder, {{< xref "fig:sicm-3-2" "full" >}}): $v = M^{-1}(p - b)$ and $H = \frac{1}{2}(p - b)^T M^{-1}(p - b) - c$.

{{< fig src="images/classical-mechanics/fig-3-2.jpg" label="fig:sicm-3-2" alt="Diagram of a point mass m constrained to slide on a helical track mounted on a vertical cylinder rotating freely about its axis." short="SICM Fig. 3.2: Point mass on a helical track" >}}SICM Figure 3.2 (CC BY-NC-SA 3.0, MIT Press). A point mass $m$ constrained to a frictionless helical track on a freely rotating vertical cylinder (SICM Exercise 3.6) — a coupled quadratic Lagrangian whose Legendre transform mixes translational and rotational momenta.{{< /fig >}}

Sussman and Wisdom summarize the complete web of relationships connecting $(L, H, q, v, p)$ in their celebrated **wiring diagram**:

{{< fig src="images/classical-mechanics/fig-3-3.jpg" label="fig:sicm-3-3" alt="Wiring diagram linking configuration path q, velocity v, momentum p, Lagrangian L, and Hamiltonian H through partial derivatives and time differentiation." short="SICM Fig. 3.3: Lagrangian–Hamiltonian wiring diagram" >}}SICM Figure 3.3 (CC BY-NC-SA 3.0, MIT Press). The wiring diagram showing the exact functional dualities among $(t, q, v)$, $(t, q, p)$, $L$, and $H$.{{< /fig >}}

## Poisson Brackets {#sec:ham-poisson}

For any two smooth phase-space functions $F(t, q, p)$ and $G(t, q, p)$, their **Poisson bracket**{{< index "Poisson bracket" >}} is

$$
\{F, G\} := \partial_1 F\cdot\partial_2 G - \partial_2 F\cdot\partial_1 G = \sum_{i=1}^n \left(\frac{\partial F}{\partial q^i}\frac{\partial G}{\partial p_i} - \frac{\partial F}{\partial p_i}\frac{\partial G}{\partial q^i}\right). \label{eq:ham-pb}
$$

Along any solution $\sigma(t) = (t, q(t), p(t))$ of Hamilton's equations, the chain rule gives the fundamental evolution law

$$
D(F \circ \sigma) = \bigl(\partial_0 F + \{F, H\}\bigr) \circ \sigma. \label{eq:ham-pb-evol}
$$

Thus an autonomous observable $F(q, p)$ is conserved if and only if $\{F, H\} = 0$. The Poisson bracket endows $C^\infty(T^*Q)$ with a **Lie algebra** structure: it is bilinear, antisymmetric ($\{F, G\} = -\{G, F\}$), obeys the Leibniz derivation rule $\{F, GH\} = \{F, G\}H + G\{F, H\}$, and satisfies the **Jacobi identity**{{< index "Jacobi identity" >}}

$$
\{F, \{G, K\}\} + \{G, \{K, F\}\} + \{K, \{F, G\}\} = 0. \label{eq:ham-jacobi}
$$

By Poisson's theorem, if $F$ and $G$ are conserved ($\{F, H\} = \{G, H\} = 0$), then $\{F, G\}$ is automatically conserved too!

## One Degree of Freedom and Phase Space Reduction {#sec:ham-1dof}

In an autonomous one-degree-of-freedom system, conservation of $H(q, p) = E$ confines every trajectory to a level curve of $H$ in the $(q, p)$ phase plane, making the system completely integrable by quadrature. For the undriven pendulum $H(\theta, p_\theta) = \frac{p_\theta^2}{2ml^2} - mgl\cos\theta$, phase space divides into an **oscillation (libration)** zone ($E < mgl$), two **circulation (rotation)** zones ($E > mgl$), and the **separatrix** ($E = mgl$) joining the unstable inverted equilibrium at $\theta = \pm\pi$.

{{< fig src="images/classical-mechanics/fig-3-4.jpg" label="fig:sicm-3-4" alt="Phase plane contours of the undriven pendulum Hamiltonian showing closed libration ovals, the eye-shaped separatrix, and wavy rotation curves." short="SICM Fig. 3.4: Undriven pendulum phase plane" >}}SICM Figure 3.4 (CC BY-NC-SA 3.0, MIT Press). Contours of the Hamiltonian for the undriven pendulum in the $(\theta, p_\theta)$ phase plane.{{< /fig >}}

When a higher-dimensional Hamiltonian has cyclic coordinates (such as $\phi$ in a central potential, or both $\phi$ and $\psi$ in the axisymmetric top of Chapter 2), fixing their conserved conjugate momenta $(p_\phi, p_\psi)$ turns $H$ directly into a **reduced Hamiltonian** on the remaining coordinates — without having to modify the sign of the eliminated kinetic terms as required by the Lagrangian **Routhian** $R = L - \sum_{\text{cyclic}} p_k\dot{q}^k$! For the axisymmetric top, the reduced $(\theta, p_\theta)$ phase portraits immediately expose the bifurcation between the sleeping top ($p_\phi = p_\psi$, high spin) and tilted nutation ($p_\phi \ne p_\psi$).

{{< fig src="images/classical-mechanics/fig-3-5.jpg" label="fig:sicm-3-5" alt="Effective potential energy Vp(theta) of the axisymmetric top for two spin rates showing the transition from a minimum at theta = 0 (stable sleeping top) to a maximum." short="SICM Fig. 3.5: Effective potential of the axisymmetric top" >}}SICM Figure 3.5 (CC BY-NC-SA 3.0, MIT Press). Effective potential $V_p(\theta)$ of the axisymmetric top for fast (top curve, stable upright) versus slower (bottom curve) spin.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-3-6.jpg" label="fig:sicm-3-6" alt="Phase portrait of the axisymmetric top in the (theta, p_theta) plane for p_phi = p_psi and omega = 145 rad/s showing a stable equilibrium at theta = 0." short="SICM Fig. 3.6: Axisymmetric top phase plane (omega = 145 rad/s)" >}}SICM Figure 3.6 (CC BY-NC-SA 3.0, MIT Press). Axisymmetric top $(\theta, p_\theta)$ phase portrait for $p_\phi = p_\psi$ and $\omega = 145\,\text{rad}\,\text{s}^{-1}$ (above the sleeping-top threshold).{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-3-7.jpg" label="fig:sicm-3-7" alt="Phase portrait of the axisymmetric top for p_phi = p_psi and omega = 120 rad/s showing a figure-eight separatrix with an unstable upright equilibrium at theta = 0." short="SICM Fig. 3.7: Axisymmetric top phase plane (omega = 120 rad/s)" >}}SICM Figure 3.7 (CC BY-NC-SA 3.0, MIT Press). Below the critical spin ($\omega = 120\,\text{rad}\,\text{s}^{-1}$), the upright equilibrium bifurcates into an unstable saddle flanked by two tilted equilibria.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-3-8.jpg" label="fig:sicm-3-8" alt="Phase portrait of the axisymmetric top for p_phi > p_psi showing a centrifugal barrier preventing theta = 0 and nested closed nutation curves." short="SICM Fig. 3.8: Axisymmetric top phase plane (p_phi > p_psi)" >}}SICM Figure 3.8 (CC BY-NC-SA 3.0, MIT Press). Axisymmetric top $(\theta, p_\theta)$ phase plane for $p_\phi > p_\psi$: a centrifugal barrier keeps $\theta > 0$.{{< /fig >}}

## Surfaces of Section: Driven Pendulum, Hénon–Heiles, and Non-Axisymmetric Top {#sec:ham-sections}

In systems with $1.5$ degrees of freedom (periodically driven 1-DOF) or $2$ degrees of freedom (autonomous), trajectories projected directly onto a 2D plane tangle unreadably, even when the underlying motion is perfectly regular!

{{< fig src="images/classical-mechanics/fig-3-9.jpg" label="fig:sicm-3-9" alt="Dense tangled projection of a regular trajectory of the periodically driven pendulum onto the (theta, p_theta) phase plane." short="SICM Fig. 3.9: Driven pendulum trajectory projected on (theta, p_theta)" >}}SICM Figure 3.9 (CC BY-NC-SA 3.0, MIT Press). A trajectory of the periodically driven pendulum projected onto $(\theta, p_\theta)$: even regular motion fills a thick band.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-3-10.jpg" label="fig:sicm-3-10" alt="Two trajectories of the periodically driven pendulum illustrating non-uniqueness of the Hamiltonian description (driven pendulum with vs without gauge subtraction)." short="SICM Fig. 3.10: Non-uniqueness of driven pendulum phase-space trajectories" >}}SICM Figure 3.10 (CC BY-NC-SA 3.0, MIT Press). Phase-space trajectories of the driven pendulum under two gauge-equivalent Lagrangians: momenta differ by a total-derivative shift while physical $\theta(t)$ is identical.{{< /fig >}}

Poincaré's stroke of genius is the **surface of section**{{< index "surface of section" >}} (**Poincaré map**): for a periodically driven system of period $T = 2\pi/\omega$, we sample $(\theta(nT), p_\theta(nT))$ stroboscopically once every drive cycle. Smooth one-dimensional curves in the section correspond to regular quasiperiodic trajectories on invariant tori; area-filling clouds of scattered dots reveal **chaos**.

{{< fig src="images/classical-mechanics/fig-3-11.jpg" label="fig:sicm-3-11" alt="Schematic 3D diagram of a stroboscopic surface of section slicing a periodically driven phase flow at integer multiples of the drive period." short="SICM Fig. 3.11: Stroboscopic surface of section schematic" >}}SICM Figure 3.11 (CC BY-NC-SA 3.0, MIT Press). Construction of the stroboscopic surface of section for a periodically driven system.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-3-12.jpg" label="fig:sicm-3-12" alt="Stroboscopic surface of section for the driven pendulum showing a large central regular island surrounded by a chaotic sea and secondary resonance islands." short="SICM Fig. 3.12: Driven pendulum surface of section (divided phase space)" >}}SICM Figure 3.12 (CC BY-NC-SA 3.0, MIT Press). Divided phase space of the driven pendulum: regular islands embedded inside a chaotic sea around the destroyed separatrix.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-3-13.jpg" label="fig:sicm-3-13" alt="Driven pendulum surface of section showing a period-doubled central island with two lobes at parametric resonance omega = 2 omega0." short="SICM Fig. 3.13: Driven pendulum section with period-doubled central island" >}}SICM Figure 3.13 (CC BY-NC-SA 3.0, MIT Press). At the parametric resonance drive frequency $\omega = 2\omega_0$, the central equilibrium undergoes a period-doubling bifurcation into a two-lobed island.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-3-14.jpg" label="fig:sicm-3-14" alt="Surface of section of the rapidly driven pendulum showing a new stable island centered at the inverted vertical equilibrium theta = pi." short="SICM Fig. 3.14: Rapidly driven pendulum section with stabilized inverted equilibrium" >}}SICM Figure 3.14 (CC BY-NC-SA 3.0, MIT Press). Rapid vertical driving creates a brand-new stable island around the inverted equilibrium $\theta = \pi$ (analyzed perturbatively in Chapter 7).{{< /fig >}}

### Autonomous Systems: The Hénon–Heiles Problem {#sec:ham-henon}

For an autonomous 2-DOF system with conserved energy $H(x, y, p_x, p_y) = E$, trajectories live on a 3D energy hypersurface, and recording successive crossings of the plane $x = 0$ with $p_x > 0$ produces a 2D Poincaré section in $(y, p_y)$. In 1964, Hénon and Heiles{{< cite "henon1964" >}} introduced the galactic-dynamics Hamiltonian

$$
H_{\text{HH}}(x, y, p_x, p_y) = \frac{1}{2}(p_x^2 + p_y^2) + \frac{1}{2}(x^2 + y^2) + x^2 y - \frac{1}{3}y^3, \label{eq:ham-hh}
$$

whose potential has triangular $C_3$ symmetry and three saddle escape points at $E = \frac{1}{6}$.

{{< fig src="images/classical-mechanics/fig-3-15.jpg" label="fig:sicm-3-15" alt="Equipotential contours of the Henon-Heiles potential V(x,y) = (x^2+y^2)/2 + x^2 y - y^3/3 forming an equilateral triangle at the escape energy E = 1/6." short="SICM Fig. 3.15: Hénon–Heiles equipotential contours" >}}SICM Figure 3.15 (CC BY-NC-SA 3.0, MIT Press). Contours of the Hénon–Heiles potential $V(x, y) = \frac{1}{2}(x^2 + y^2) + x^2 y - \frac{1}{3}y^3$, bounded by the equilateral triangle at $E = 1/6$.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-3-16.jpg" label="fig:sicm-3-16" alt="Two regular trajectories of the Henon-Heiles system projected onto the (x, y) plane at E = 1/8." short="SICM Fig. 3.16: Regular Hénon–Heiles trajectories at E = 1/8" >}}SICM Figure 3.16 (CC BY-NC-SA 3.0, MIT Press). Two regular trajectories of the Hénon–Heiles system projected onto the $(x, y)$ plane at $E = 1/8$.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-3-17.jpg" label="fig:sicm-3-17" alt="A chaotic trajectory of the Henon-Heiles system filling the accessible (x, y) region at E = 1/8." short="SICM Fig. 3.17: Chaotic Hénon–Heiles trajectory at E = 1/8" >}}SICM Figure 3.17 (CC BY-NC-SA 3.0, MIT Press). A chaotic trajectory at the exact same energy $E = 1/8$ wanders erratically across the accessible $(x, y)$ region.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-3-18.jpg" label="fig:sicm-3-18" alt="Schematic illustration of recording crossings of the x = 0 plane with px > 0 to build the Henon-Heiles surface of section." short="SICM Fig. 3.18: Hénon–Heiles surface of section construction" >}}SICM Figure 3.18 (CC BY-NC-SA 3.0, MIT Press). Constructing the Hénon–Heiles surface of section by recording $(y, p_y)$ at each crossing $x = 0$ with $p_x > 0$.{{< /fig >}}

As $E$ rises from $1/12$ to $1/8$ to $1/6$, the phase space transitions smoothly from nearly completely integrable to mixed divided phase space to almost completely chaotic!

{{< fig src="images/classical-mechanics/fig-3-19.jpg" label="fig:sicm-3-19" alt="Henon-Heiles surface of section at E = 1/12 showing smooth nested invariant curves throughout almost the entire section." short="SICM Fig. 3.19: Hénon–Heiles surface of section at E = 1/12" >}}SICM Figure 3.19 (CC BY-NC-SA 3.0, MIT Press). Hénon–Heiles surface of section at $E = 1/12$: virtually all trajectories lie on smooth invariant curves.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-3-20.jpg" label="fig:sicm-3-20" alt="Henon-Heiles surface of section at E = 1/8 showing four large regular island chains embedded in a chaotic sea." short="SICM Fig. 3.20: Hénon–Heiles surface of section at E = 1/8" >}}SICM Figure 3.20 (CC BY-NC-SA 3.0, MIT Press). Hénon–Heiles surface of section at $E = 1/8$: a classic divided phase space with four prominent regular islands surrounded by a chaotic sea.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-3-21.jpg" label="fig:sicm-3-21" alt="Henon-Heiles surface of section at E = 1/6 showing widespread chaos across nearly the entire energy surface." short="SICM Fig. 3.21: Hénon–Heiles surface of section at E = 1/6" >}}SICM Figure 3.21 (CC BY-NC-SA 3.0, MIT Press). Hénon–Heiles surface of section at the escape energy $E = 1/6$: chaos dominates almost the entire accessible phase space.{{< /fig >}}

{{< fig src="images/classical-mechanics/ch3-henon-standard.svg" label="fig:wl-ch3-henon-standard" alt="Two-panel Wolfram vector graphic: left displays contours of the Henon-Heiles potential with the red escape triangle at E = 1/6; right shows the Wolfram-integrated Poincare section at E = 1/8 with blue regular curves and a red chaotic orbit." short="Wolfram check: Hénon–Heiles potential and Poincaré section at E = 1/8" >}}Wolfram kernel reproduction of the Hénon–Heiles system: left, equipotential contours with the red escape boundary $E = 1/6$; right, numerical `NDSolve`/`WhenEvent` surface of section at $E = 1/8$ distinguishing regular blue tori from a red chaotic sea orbit.{{< /fig >}}

Breaking axial symmetry ($A \ne B$) in the heavy top of Chapter 2 destroys the conserved momentum $p_\psi$, turning the top into a non-integrable 2-DOF system whose surface of section likewise reveals islands and chaotic seas!

{{< fig src="images/classical-mechanics/fig-3-22.jpg" label="fig:sicm-3-22" alt="Surface of section for the non-axisymmetric heavy top (A != B) showing coexisting regular islands and chaotic zones." short="SICM Fig. 3.22: Surface of section for the non-axisymmetric top" >}}SICM Figure 3.22 (CC BY-NC-SA 3.0, MIT Press). Surface of section for the non-axisymmetric heavy top ($A = 0.0003$, $B = 0.00025$, $C = 0.0001$): breaking axial symmetry destroys integrability.{{< /fig >}}

## Exponential Divergence, Liouville's Theorem, and the Standard Map {#sec:ham-liouville}

Quantitative diagnosis of chaos compares the separation $d(t)$ between two initially nearby trajectories: chaotic orbits separate **exponentially** at rate $\lambda > 0$ (the **Lyapunov exponent**{{< index "Lyapunov exponent" >}} $\lambda = \lim_{t\to\infty}\frac{1}{t}\ln(d(t)/d(0))$), whereas regular orbits on neighboring tori diverge only **linearly** in time!

{{< fig src="images/classical-mechanics/fig-3-23.jpg" label="fig:sicm-3-23" alt="Semilog plot of separation between two nearby chaotic trajectories growing linearly on a log scale, indicating exponential divergence." short="SICM Fig. 3.23: Exponential divergence of chaotic trajectories" >}}SICM Figure 3.23 (CC BY-NC-SA 3.0, MIT Press). Common logarithm of separation $d(t)/d(0)$ for two chaotic trajectories: linear growth on a log scale signals a positive Lyapunov exponent.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-3-24.jpg" label="fig:sicm-3-24" alt="Linear plot of separation between two nearby regular trajectories growing linearly with small oscillations." short="SICM Fig. 3.24: Linear divergence of regular trajectories" >}}SICM Figure 3.24 (CC BY-NC-SA 3.0, MIT Press). Separation $d(t)/d(0)$ for two regular trajectories: divergence is only linear in time (zero Lyapunov exponent).{{< /fig >}}

Yet Hamiltonian chaos is fundamentally different from dissipative attractors because of **Liouville's theorem**:{{< index "Liouville's theorem" >}}

{{< theorem note="Liouville's Theorem" label="thm:ham-liouville" >}}
The phase-space velocity field $\mathbf{V}_H = (\partial_2 H, -\partial_1 H)$ of any smooth Hamiltonian $H(t, q, p)$ is strictly **divergence-free**:

$$
\nabla_{(q, p)} \cdot \mathbf{V}_H = \sum_{i=1}^n \left(\frac{\partial}{\partial q^i}\frac{\partial H}{\partial p_i} - \frac{\partial}{\partial p_i}\frac{\partial H}{\partial q^i}\right) = 0. \label{eq:ham-liouville}
$$

Consequently, the Hamiltonian flow preserves $2n$-dimensional phase-space volume identically; Hamiltonian systems cannot possess point attractors or limit cycles.
{{< /theorem >}}

{{< proof >}}
Equality of mixed second partial derivatives $\partial_{q^i}\partial_{p_i} H = \partial_{p_i}\partial_{q^i} H$ annihilates every term of {{< eqref "eq:ham-liouville" >}}. By Abel–Jacobi–Liouville's formula for the Jacobian determinant $J(t)$ of the flow, $\frac{d}{dt}\det J(t) = (\nabla\cdot\mathbf{V}_H)\det J(t) = 0$, so $\det J(t) \equiv 1$ for all $t$.
{{< /proof >}}

{{< fig src="images/classical-mechanics/fig-3-25.jpg" label="fig:sicm-3-25" alt="Evolution of a blob of initial conditions in the oscillation region of the pendulum phase plane shearing into a curved filament of constant area." short="SICM Fig. 3.25: Phase-space area preservation in the pendulum libration zone" >}}SICM Figure 3.25 (CC BY-NC-SA 3.0, MIT Press). A region of initial states in the pendulum phase plane shears as it evolves while strictly preserving its enclosed area.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-3-26.jpg" label="fig:sicm-3-26" alt="Evolution of a blob of initial conditions straddling the unstable inverted equilibrium of the pendulum stretching into thin tendrils along the separatrices while preserving area." short="SICM Fig. 3.26: Phase-space area preservation near the unstable equilibrium" >}}SICM Figure 3.26 (CC BY-NC-SA 3.0, MIT Press). Near the unstable hyperbolic point, the same area stretches exponentially along the unstable manifold and compresses along the stable manifold.{{< /fig >}}

To study area-preserving Hamiltonian sections without expensive ODE integration, Chirikov and Taylor introduced the **Standard Map**{{< index "standard map" >}} $T_K : \mathbb{T}^2 \to \mathbb{T}^2$ (an exact stroboscopic map of the periodically kicked rotor):

$$
I' = I + K\sin\theta \pmod{2\pi}, \qquad \theta' = \theta + I' \pmod{2\pi}. \label{eq:ham-standard-map}
$$

Its Jacobian determinant is identically $1$, and tuning the single parameter $K$ sweeps from integrable rotation ($K = 0$) through mixed KAM curves ($K = 0.6$) to widespread global chaos ($K = 1.4$).

{{< fig src="images/classical-mechanics/fig-3-27.jpg" label="fig:sicm-3-27" alt="Phase portrait of the Chirikov-Taylor standard map at K = 0.6 showing spanning invariant curves, a main 1:1 island, and narrow chaotic layers." short="SICM Fig. 3.27: Standard map at K = 0.6" >}}SICM Figure 3.27 (CC BY-NC-SA 3.0, MIT Press). Standard map at $K = 0.6$: mostly regular invariant curves with a prominent $1:1$ resonance island and thin chaotic layers.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-3-28.jpg" label="fig:sicm-3-28" alt="Phase portrait of the Chirikov-Taylor standard map at K = 1.4 dominated by a large connected chaotic sea surrounding residual islands." short="SICM Fig. 3.28: Standard map at K = 1.4" >}}SICM Figure 3.28 (CC BY-NC-SA 3.0, MIT Press). Standard map at $K = 1.4$: all rotational spanning invariant curves have dissolved, opening a global chaotic sea.{{< /fig >}}

## In Wolfram Language {#sec:ham-wl}

We build SICM's core Hamiltonian operators in pure one-line Wolfram Language: `Lagrangian->Hamiltonian`, `Hamiltonian->state-derivative`, `Poisson-bracket`, Jacobi identity verification, the $SO(3)$ angular-momentum Poisson algebra, Hénon–Heiles escape saddle analysis, Liouville's divergence-free identity for an arbitrary symbolic Hamiltonian $H(t, q_1, q_2, p_1, p_2)$, and the Standard Map's exact area-preservation and fixed-point Jacobian!

{{< marginnote >}}Pure `Lagrangian->Hamiltonian` operator: given `lFn[t, q, v]` and coordinate/momentum lists `qs, ps`, solves $p = \partial_v L$ for $v$ and returns the exact Legendre transform $H(t, q, p) = p\cdot v - L(t, q, v)$.{{< /marginnote >}}

```js
const legToH = await show`Function[{lFn, qs, ps}, Module[{n = Length[qs], vs, lv, sol}, vs = Table[Unique["v"], {n}]; lv = lFn[t, qs, vs]; sol = First[Solve[Thread[D[lv, {vs}] == ps], vs]]; Simplify[ps . vs - lv /. sol]]]`
```

$$
\begin{aligned}
\mathcal{L}\!\to\!\mathcal{H} = {} & \{\text{lFn},\text{qs},\text{ps}\}\mapsto \text{Module}\left[\{n=\text{Length}[\text{qs}],\text{vs},\text{lv},\text{sol}\},\text{vs}=\text{Table}[\text{Unique}[\text{v}],\{n\}];\right.
\\ &\qquad \left.\text{lv}=\text{lFn}(t,\text{qs},\text{vs});\text{sol}=\text{First}\left[\text{Solve}\left[\text{Thread}\left[\frac{\partial \text{lv}}{\partial \text{vs}}=\text{ps}\right],\text{vs}\right]\right];\text{Simplify}[\text{ps}.\text{vs}-\text{lv}\text{/.}\, \text{sol}]\right]
\end{aligned}
$$

{{< marginnote >}}Applying `${legToH}` to a 2D particle in polar coordinates $L = \frac{1}{2}m(v_r^2 + r^2 v_\phi^2) - V(r)$ produces the exact polar Hamiltonian $H = \frac{p_r^2}{2m} + \frac{p_\phi^2}{2mr^2} + V(r)$!{{< /marginnote >}}

```js
await show`${legToH}[Function[{t, q, v}, (1/2) m (v[[1]]^2 + q[[1]]^2 v[[2]]^2) - V[q[[1]]]], {r, \[Phi]}, {Subscript[p, r], Subscript[p, \[Phi]]}]`
```

$$
H_{\text{polar}}(r, \phi, p_r, p_\phi) = \frac{p_r^2}{2 m}+\frac{p_{\phi }^2}{2 m r^2}+V(r)
$$

{{< marginnote >}}Applying `${legToH}` to the axisymmetric top Lagrangian {{< eqref "eq:rigid-top-lag" >}} automatically yields the exact Hamiltonian $H_{\text{top}}(\theta, \phi, \psi, p_\theta, p_\phi, p_\psi)$ with the $(p_\phi - p_\psi\cos\theta)^2/(2A\sin^2\theta)$ centrifugal barrier!{{< /marginnote >}}

```js
await show`Collect[Simplify[${legToH}[Function[{t, q, v}, (1/2) A (v[[1]]^2 + v[[2]]^2 Sin[q[[1]]]^2) + (1/2) C (v[[3]] + v[[2]] Cos[q[[1]]])^2 - g M R Cos[q[[1]]]], {\[Theta], \[Phi], \[Psi]}, {Subscript[p, \[Theta]], Subscript[p, \[Phi]], Subscript[p, \[Psi]]}]], {Subscript[p, \[Theta]], g}]`
```

$$
\begin{aligned}
H_{\text{top}} = {} & g M R \cos (\theta )+\frac{p_{\theta }^2}{2 A}
\\ &\qquad +\frac{C \csc ^2(\theta ) p_{\phi }^2-2 C \cot (\theta ) \csc (\theta ) p_{\phi } p_{\psi }+A p_{\psi }^2+C \cot ^2(\theta ) p_{\psi }^2}{2 A C}
\end{aligned}
$$

{{< marginnote >}}Section 3.1.1: Quadratic Legendre transformation identity — for $L = \frac{1}{2}v^T M v + b\cdot v + c$ in 1D, verifying both $H(p) = \frac{(p-b)^2}{2M} - c$ and that applying the Legendre transform twice recovers $L$ identically!{{< /marginnote >}}

```js
await show`With[{h = ${legToH}[Function[{t, q, v}, (1/2) M v[[1]]^2 + b v[[1]] + c], {q}, {p}]}, {h, Simplify[v p - h /. First[Solve[D[h, p] == v, p]]]}]`
```

$$
\bigl\{H_{\text{quad}}(p),\; L_{\text{recovered}}(v)\bigr\} = \left\{\frac{b^2-2 c M-2 b p+p^2}{2 M},c+b v+\frac{M v^2}{2}\right\}
$$

{{< marginnote >}}Pure `Hamiltonian->state-derivative` operator $D_H(H) = (1, \partial_p H, -\partial_q H)$ tested on the 2D central-force Hamiltonian $H = \frac{p_x^2 + p_y^2}{2m} + V(x, y)$.{{< /marginnote >}}

```js
const hamFlow = await show`Function[{hExpr, qs, ps}, {1, D[hExpr, {ps}], -D[hExpr, {qs}]}]`
```

$$
D_H = \{\text{hExpr},\text{qs},\text{ps}\}\mapsto \left\{1,\frac{\partial \text{hExpr}}{\partial \text{ps}},-\frac{\partial \text{hExpr}}{\partial \text{qs}}\right\}
$$

{{< marginnote >}}Evaluating `${hamFlow}` on $H_{\text{rect}} = \frac{p_x^2+p_y^2}{2m} + V(x, y)$ reproduces Hamilton's equations $\dot{q} = p/m$, $\dot{p} = -\nabla V$!{{< /marginnote >}}

```js
await show`${hamFlow}[(px^2 + py^2)/(2 m) + V[x, y], {x, y}, {px, py}]`
```

$$
D_H[H_{\text{rect}}] = \left\{1,\left\{\frac{\text{px}}{m},\frac{\text{py}}{m}\right\},\left\{-V^{(1,0)}(x,y),-V^{(0,1)}(x,y)\right\}\right\}
$$

{{< marginnote >}}Section 3.2: Reusable pure canonical Poisson bracket $\{F, G\} = \nabla_q F\cdot\nabla_p G - \nabla_p F\cdot\nabla_q G$.{{< /marginnote >}}

```js
const pb = await show`Function[{f, g, qs, ps}, Simplify[D[f, {qs}] . D[g, {ps}] - D[f, {ps}] . D[g, {qs}]]]`
```

$$
\{\cdot, \cdot\} = \{f,g,\text{qs},\text{ps}\}\mapsto \text{Simplify}\left[\frac{\partial f}{\partial \text{qs}}.\frac{\partial g}{\partial \text{ps}}-\frac{\partial f}{\partial \text{ps}}.\frac{\partial g}{\partial \text{qs}}\right]
$$

{{< marginnote >}}Section 3.2: Fundamental canonical brackets $\{q_i, p_j\} = \delta_{ij}$ and the angular-momentum $SO(3)$ Lie algebra $\{L_x, L_y\} = L_z$, $\{L_y, L_z\} = L_x$, $\{L_z, L_x\} = L_y$ verified via `${pb}`!{{< /marginnote >}}

```js
await show`With[{qs = {x, y, z}, ps = {px, py, pz}}, With[{lx = y pz - z py, ly = z px - x pz, lz = x py - y px}, {${pb}[lx, ly, qs, ps] - lz, ${pb}[ly, lz, qs, ps] - lx, ${pb}[lz, lx, qs, ps] - ly, ${pb}[lx^2 + ly^2 + lz^2, lz, qs, ps]}]]`
```

$$
\bigl\{\{L_x, L_y\}-L_z,\; \{L_y, L_z\}-L_x,\; \{L_z, L_x\}-L_y,\; \{\|\mathbf{L}\|^2, L_z\}\bigr\} = \{0,0,0,0\}
$$

{{< marginnote >}}Section 3.2: Verifying the **Jacobi identity** $\{F, \{G, K\}\} + \{G, \{K, F\}\} + \{K, \{F, G\}\} = 0$ identically for three completely arbitrary symbolic phase-space functions $F(q, p), G(q, p), K(q, p)$!{{< /marginnote >}}

```js
await show`With[{f = F[q, p], g = G[q, p], k = K[q, p]}, Simplify[${pb}[f, ${pb}[g, k, {q}, {p}], {q}, {p}] + ${pb}[g, ${pb}[k, f, {q}, {p}], {q}, {p}] + ${pb}[k, ${pb}[f, g, {q}, {p}], {q}, {p}]]]`
```

$$
\{F, \{G, K\}\} + \{G, \{K, F\}\} + \{K, \{F, G\}\} = 0
$$

{{< marginnote >}}Section 3.6.3 (Hénon–Heiles potential): Solving $\nabla V_{\text{HH}}(x, y) = \mathbf{0}$ finds the central minimum $(0, 0)$ ($V = 0$) and all three symmetric saddle escape points at $V = \frac{1}{6}$!{{< /marginnote >}}

```js
await show`With[{v = (1/2) (x^2 + y^2) + x^2 y - (1/3) y^3}, Map[{x, y, Simplify[v]} /. # &, Solve[D[v, {{x, y}}] == 0, {x, y}]]]`
```

$$
\bigl\{(x_*, y_*, V_{\text{HH}}(x_*, y_*))\bigr\} = \left(
\begin{array}{ccc}
 0 & 0 & 0 \\
 0 & 1 & \frac{1}{6} \\
 -\frac{\sqrt{3}}{2} & -\frac{1}{2} & \frac{1}{6} \\
 \frac{\sqrt{3}}{2} & -\frac{1}{2} & \frac{1}{6} \\
\end{array}
\right)
$$

{{< marginnote >}}Section 3.8 (**Liouville's Theorem**): Verifying directly that the phase-space divergence $\nabla_{(q, p)}\cdot\mathbf{V}_H = \sum_i (\partial_{q_i}\dot{q}_i + \partial_{p_i}\dot{p}_i)$ vanishes identically for an arbitrary symbolic 2-DOF Hamiltonian $H(t, q_1, q_2, p_1, p_2)$!{{< /marginnote >}}

```js
await show`With[{qs = {Subscript[q, 1], Subscript[q, 2]}, ps = {Subscript[p, 1], Subscript[p, 2]}, h = H[t, Subscript[q, 1], Subscript[q, 2], Subscript[p, 1], Subscript[p, 2]]}, With[{vf = Join[D[h, {ps}], -D[h, {qs}]], vars = Join[qs, ps]}, Simplify[Sum[D[vf[[i]], vars[[i]]], {i, 4}]]]]`
```

$$
\nabla_{(q, p)} \cdot \mathbf{V}_H = 0
$$

{{< marginnote >}}Section 3.9 (**Chirikov–Taylor Standard Map**): Computing the Jacobian matrix $DT_K(\theta, I)$ of $T_K(\theta, I) = (\theta + I + K\sin\theta,\, I + K\sin\theta)$, its unit determinant (exact area preservation), and its trace $2 + K\cos\theta$ (which determines linear stability of the fixed points $(0, 0)$ and $(\pi, 0)$)!{{< /marginnote >}}

```js
await show`With[{map = {\[Theta] + pI + K Sin[\[Theta]], pI + K Sin[\[Theta]]}}, With[{j = D[map, {{\[Theta], pI}}]}, {j, Simplify[Det[j]], Tr[j]}]]`
```

$$
\bigl\{DT_K(\theta, I),\; \det DT_K,\; \operatorname{tr} DT_K\bigr\} = \left\{\left(
\begin{array}{cc}
 1+K \cos (\theta ) & 1 \\
 K \cos (\theta ) & 1 \\
\end{array}
\right),1,2+K \cos (\theta )\right\}
$$

## Exercises {#sec:ham-exercises}

{{< thm kind="exercise" note="Fixed Helical Wire Hamiltonian (cf. SICM Exercises 1.17 & 3.6)" label="ex:ham-helix" >}}
A bead of mass $m$ slides without friction along a fixed circular helix of radius $R$ and pitch parameter $h$ (so $x = R\cos\phi$, $y = R\sin\phi$, $z = h\phi$, the fixed-cylinder limit of {{< xref "fig:sicm-3-2" "full" >}}) in uniform downward gravity $g$. Form the Lagrangian $L(\phi, \dot\phi)$, compute its Legendre transform $H(\phi, p_\phi)$, and obtain Hamilton's equations.
{{< /thm >}}

{{< details summary="Solution" >}}
Since $\dot{x}^2 + \dot{y}^2 + \dot{z}^2 = (R^2 + h^2)\dot\phi^2$, we have $L = \frac{1}{2}m(R^2 + h^2)\dot\phi^2 - mgh\phi$, momentum $p_\phi = m(R^2 + h^2)\dot\phi$, and Hamiltonian $H(\phi, p_\phi) = \frac{p_\phi^2}{2m(R^2 + h^2)} + mgh\phi$. Hamilton's equations give $\dot\phi = \frac{p_\phi}{m(R^2+h^2)}$ and $\dot{p}_\phi = -mgh$, hence constant angular acceleration $\ddot\phi = -\frac{gh}{R^2+h^2}$.

{{< marginnote >}}Verifying the helical-track Hamiltonian and Hamilton's equations directly via `${legToH}` and `${hamFlow}`.{{< /marginnote >}}

```js
await show`With[{hHelix = ${legToH}[Function[{t, q, v}, (1/2) m (R^2 + h^2) v[[1]]^2 - m g h q[[1]]], {\[Phi]}, {pph}]}, {hHelix, Simplify[${hamFlow}[hHelix, {\[Phi]}, {pph}]]}]`
```

$$
\bigl\{H_{\text{helix}},\; D_H[H_{\text{helix}}]\bigr\} = \left\{\frac{\text{pph}^2}{2 h^2 m+2 m R^2}+g h m \phi ,\left\{1,\left\{\frac{\text{pph}}{h^2 m+m R^2}\right\},\{-g h m\}\right\}\right\}
$$
{{< /details >}}
