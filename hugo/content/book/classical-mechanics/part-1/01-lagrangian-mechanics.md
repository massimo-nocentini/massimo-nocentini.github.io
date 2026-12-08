---
title: "Lagrangian Mechanics"
linkTitle: "Lagrangian Mechanics"
weight: 10
label: "ch:lagrangian"
---

{{< newthought "Motion is everywhere around us," />}} yet our everyday intuition mistakes friction-dominated rest for the natural state of matter. Classical mechanics begins with a startling structural discovery: the trajectory actually followed by a mechanical system between two configurations is a **stationary point** of a single scalar functional — the *action* — built from a function of time, position, and velocity alone.{{< cite "sussman2015,lanczos1970,landau1976" >}} Following Sussman and Wisdom's Chapter 1, we replace ambiguous index manipulations with strict functional operators, derive the Euler–Lagrange equations, transform Lagrangians across moving frames and rigid constraints, establish Noether's theorem, and formulate both holonomic and nonholonomic constrained motion via augmented Lagrangians.

## Configuration Spaces and Generalized Coordinates {#sec:lag-config}

A mechanical system's instantaneous **configuration**{{< index "configuration space" >}} specifies the spatial placement of all of its constituent parts. The set of all accessible configurations forms the **configuration space** $Q$, whose dimension $n$ is the number of **degrees of freedom**.{{< index "degrees of freedom" >}} A free particle in $\mathbb{R}^3$ has $n = 3$; two particles joined by a rigid massless rod of length $l$ in $\mathbb{R}^3$ have $6 - 1 = 5$ degrees of freedom (three for center of mass, two for orientation); a planar pendulum has $n = 1$.

Any smooth parameterization of $Q$ by $n$ independent real numbers $q = (q^0, \dots, q^{n-1})$ provides **generalized coordinates**.{{< index "generalized coordinates" >}} A motion of the system over a time interval $[t_1, t_2]$ is a smooth **configuration path** $q : \mathbb{R} \to Q$. Its first derivative $Dq(t)$ is the generalized velocity, and the triple

$$
\Gamma[q](t) := \bigl(t,\, q(t),\, Dq(t)\bigr) \label{eq:lag-local-tuple}
$$

is the **local tuple**{{< index "local tuple" >}} (1-jet) of $q$ at time $t$. Unlike traditional notation that blurs $q(t)$ with a coordinate variable $q$, the operator $\Gamma$ takes a *function* $q$ and returns a *function* $\Gamma[q]$ of time whose output feeds directly into a multi-argument **Lagrangian** $L(t, q, v)$.

## The Principle of Stationary Action {#sec:lag-action}

{{< definition note="Lagrangian Action and Principle of Stationary Action" label="def:lag-action" >}}
Given a Lagrangian $L : \mathbb{R} \times \mathbb{R}^n \times \mathbb{R}^n \to \mathbb{R}$, the **action**{{< index "action" >}} of a configuration path $q$ over $[t_1, t_2]$ is the functional

$$
S[q](t_1, t_2) := \int_{t_1}^{t_2} \bigl(L \circ \Gamma[q]\bigr)(t)\,dt = \int_{t_1}^{t_2} L\bigl(t,\, q(t),\, Dq(t)\bigr)\,dt. \label{eq:lag-action}
$$

The **Principle of Stationary Action**{{< index "Principle of Stationary Action" >}} (Hamilton's principle) states that for every realizable path $q$, the action $S[q](t_1, t_2)$ is stationary with respect to all smooth variations $\eta$ that vanish at the endpoints:

$$
\left.\frac{d}{d\epsilon}\, S[q + \epsilon\eta](t_1, t_2)\right|_{\epsilon = 0} = 0 \qquad \forall\,\eta \text{ with } \eta(t_1) = \eta(t_2) = 0. \label{eq:lag-stationary}
$$
{{< /definition >}}

For a free particle of mass $m$, $L_{\text{free}}(t, \mathbf{r}, \mathbf{v}) = \frac{1}{2}m\|\mathbf{v}\|^2$; adding a smooth endpoint-vanishing bump $\epsilon\eta(t)$ to a straight-line path $q(t) = \mathbf{a}t + \mathbf{b}$ increases the action by $\frac{1}{2}m\epsilon^2 \int_{t_1}^{t_2} \|D\eta(t)\|^2\,dt \ge 0$, proving directly that straight uniform motion is the unique global minimum. Even more dramatically, minimizing $S[q](t_1, t_2)$ numerically over a finite family of interpolating polynomials passing through $(t_1, q_1)$ and $(t_2, q_2)$ recovers the true dynamical trajectory *without ever forming differential equations*!

{{< fig src="images/classical-mechanics/fig-1-1.jpg" label="fig:sicm-1-1" alt="Plot of the difference between a minimum-action polynomial approximation and the exact harmonic oscillator trajectory over [0, pi/2], with residual amplitude of order 10^-5." short="SICM Fig. 1.1: Minimum-action polynomial residual for the harmonic oscillator" >}}SICM Figure 1.1 (CC BY-NC-SA 3.0, MIT Press). The difference between the polynomial approximation with minimum action and the actual harmonic oscillator trajectory $q(t) = \cos t$ on $[0, \pi/2]$; the residual is on the order of $10^{-5}$.{{< /fig >}}

## The Euler–Lagrange Equations {#sec:lag-eul}

To turn the global variational condition {{< eqref "eq:lag-stationary" >}} into local differential equations, define the **variation operator**{{< index "variation operator" >}} $\delta_\eta$ acting on any path-dependent functional $f[q]$ by $\delta_\eta f[q] := \lim_{\epsilon\to 0}\frac{1}{\epsilon}(f[q + \epsilon\eta] - f[q])$. By linearity and the chain rule on local tuples, $\delta_\eta(L\circ\Gamma[q]) = (\partial_1 L \circ \Gamma[q])\,\eta + (\partial_2 L \circ \Gamma[q])\,D\eta$.

{{< theorem note="Functional Euler–Lagrange Equations" label="thm:lag-eul" >}}
A smooth path $q : [t_1, t_2] \to \mathbb{R}^n$ makes the action $S[q](t_1, t_2)$ stationary for every smooth variation $\eta$ vanishing at $t_1$ and $t_2$ if and only if $q$ annihilates the **Euler–Lagrange operator**{{< index "Euler–Lagrange equations" >}}

$$
\mathcal{E}[L][q] := D\bigl(\partial_2 L \circ \Gamma[q]\bigr) - \partial_1 L \circ \Gamma[q] = 0. \label{eq:lag-eul}
$$
{{< /theorem >}}

{{< proof >}}
Differentiating $g(\epsilon) = S[q + \epsilon\eta](t_1, t_2)$ at $\epsilon = 0$ and integrating the velocity-variation term by parts gives

$$
\begin{aligned}
\delta_\eta S[q](t_1, t_2)
&= \int_{t_1}^{t_2} \Bigl[\bigl(\partial_1 L \circ \Gamma[q]\bigr)\,\eta + \bigl(\partial_2 L \circ \Gamma[q]\bigr)\,D\eta\Bigr]\,dt \\
&= \Bigl[\bigl(\partial_2 L \circ \Gamma[q]\bigr)(t)\,\eta(t)\Bigr]_{t_1}^{t_2} - \int_{t_1}^{t_2} \Bigl[D\bigl(\partial_2 L \circ \Gamma[q]\bigr) - \partial_1 L \circ \Gamma[q]\Bigr](t)\,\eta(t)\,dt.
\end{aligned}
$$

The boundary term vanishes because $\eta(t_1) = \eta(t_2) = 0$. By the fundamental lemma of the calculus of variations, the remaining integral vanishes for every compactly supported smooth $\eta$ on $(t_1, t_2)$ if and only if the bracketed integrand $\mathcal{E}[L][q](t)$ is identically zero on $[t_1, t_2]$.
{{< /proof >}}

Notice how {{< eqref "eq:lag-eul" >}} resolves the classical type error completely: $\partial_1 L$ and $\partial_2 L$ differentiate the multi-argument function $L$ in its coordinate and velocity slots, composition with $\Gamma[q]$ turns them into single-variable functions of $t$, and only then does $D$ differentiate with respect to time. For a system of $N$ particles with kinetic energy $T$ and configuration-dependent potential energy $V$, taking $L = T - V$ reproduces Newton's equations $m_\alpha D^2\mathbf{r}_\alpha = -\nabla_\alpha V$.

## Coordinate Transformations, Rigid Constraints, and Gauge Freedom {#sec:lag-finding}

The practical superpower of Lagrangian mechanics is **coordinate invariance**: if $q = F(t, q')$ expresses rectangular (or old) coordinates in terms of new generalized coordinates $q'$, we never need to transform Newton's force equations by hand. Instead, we lift $F$ to a state transformation $C[F]$ (SICM's `F->C`) acting on local tuples:

$$
C[F](t, q', v') := \Bigl(t,\; F(t, q'),\; \partial_0 F(t, q') + \partial_1 F(t, q')\,v'\Bigr), \label{eq:lag-ftoc}
$$

so that $\Gamma[q] = C[F] \circ \Gamma[q']$. Defining $L' := L \circ C[F]$ preserves the action value on every path, $S'[q'] = S[q]$, and therefore $q'$ satisfies $\mathcal{E}[L'][q'] = 0$ if and only if $q$ satisfies $\mathcal{E}[L][q] = 0$!

### Rotating Frames and Rigid Constraints {#sec:lag-constraints}

Applying $C[F]$ to a frame rotating at angular speed $\Omega$ via $F(t, (x', y')) = (x'\cos\Omega t - y'\sin\Omega t,\, x'\sin\Omega t + y'\cos\Omega t)$ immediately generates the **Coriolis** ($2m\Omega\dot{y}'$, $-2m\Omega\dot{x}'$) and **centrifugal** ($m\Omega^2 x'$, $m\Omega^2 y'$) fictitious forces in two lines of algebra.

The same lift handles **rigid (holonomic) constraints**{{< index "holonomic constraint" >}}: express the Cartesian coordinates of every particle as a function $F(t, q')$ of the unconstrained generalized coordinates $q'$ and compose $L' = (T - V) \circ C[F]$. SICM illustrates this across four canonical mechanical systems:

{{< fig src="images/classical-mechanics/fig-1-2.jpg" label="fig:sicm-1-2" alt="Diagram of a planar pendulum whose pivot slides vertically along the y-axis according to a prescribed function y_s(t)." short="SICM Fig. 1.2: Pendulum driven at the pivot" >}}SICM Figure 1.2 (CC BY-NC-SA 3.0, MIT Press). A pendulum of mass $m$ and length $l$ driven by vertical motion $y_s(t)$ of its pivot along the $y$-axis.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-1-3.jpg" label="fig:sicm-1-3" alt="Diagram of a planar two-bar linkage of three point masses connected by rigid massless struts in uniform gravity." short="SICM Fig. 1.3: Two-bar linkage" >}}SICM Figure 1.3 (CC BY-NC-SA 3.0, MIT Press). A two-bar linkage modeled by three point masses joined by rigid massless struts in uniform gravity.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-1-4.jpg" label="fig:sicm-1-4" alt="Diagram of a pendulum bob of mass m2 pivoted on a mass m1 that slides frictionlessly along a horizontal rail." short="SICM Fig. 1.4: Pendulum on a sliding horizontal rail" >}}SICM Figure 1.4 (CC BY-NC-SA 3.0, MIT Press). A pendulum bob of mass $m_2$ pivoted on a point mass $m_1$ sliding freely along a horizontal rail.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-1-5.jpg" label="fig:sicm-1-5" alt="Diagram of two massive particles in a plane constrained by a rigid massless rod of length l." short="SICM Fig. 1.5: Two particles joined by a rigid rod" >}}SICM Figure 1.5 (CC BY-NC-SA 3.0, MIT Press). Two massive particles in a plane constrained by a rigid massless rod of length $l$.{{< /fig >}}

### Non-Uniqueness of the Lagrangian {#sec:lag-gauge}

{{< proposition note="Total Time-Derivative Gauge Invariance" label="prop:lag-gauge" >}}
For any smooth scalar function $F(t, q)$, define its total time derivative on local tuples by $D_t F(t, q, v) := \partial_0 F(t, q) + \partial_1 F(t, q)\,v$. Then $L'(t, q, v) = L(t, q, v) + D_t F(t, q, v)$ has identically the same Euler–Lagrange equations as $L$: $\mathcal{E}[L'] = \mathcal{E}[L]$.
{{< /proposition >}}

{{< proof >}}
For every path $q$, $(D_t F \circ \Gamma[q])(t) = D(F \circ (\mathrm{id}, q))(t)$, so the added action is $\int_{t_1}^{t_2} D(F(t, q(t)))\,dt = F(t_2, q(t_2)) - F(t_1, q(t_1))$, which depends only on the fixed endpoints and has identically zero variation under endpoint-fixing perturbations. Equivalently, $\mathcal{E}[D_t F] \equiv 0$ by equality of mixed partial derivatives.
{{< /proof >}}

For the vertically driven pendulum of {{< xref "fig:sicm-1-2" "full" >}}, dropping the pure-time term $\frac{1}{2}m\dot{y}_s^2 - mgy_s$ and subtracting $D_t(ml\dot{y}_s\cos\theta) = ml\ddot{y}_s\cos\theta - ml\dot{y}_s\sin\theta\,\dot\theta$ collapses the driven pendulum Lagrangian cleanly to the famous form

$$
L_{\text{dp}}(t, \theta, \dot\theta) = \frac{1}{2}ml^2\dot\theta^2 + m\bigl(g + \ddot{y}_s(t)\bigr)l\cos\theta. \label{eq:lag-dp-clean}
$$

## Dynamical State Evolution {#sec:lag-evolution}

Expanding the time derivative in $\mathcal{E}[L][q] = 0$ exposes the second-order system explicitly:

$$
\bigl(\partial_2\partial_2 L \circ \Gamma[q]\bigr)\,D^2 q + \bigl(\partial_1\partial_2 L \circ \Gamma[q]\bigr)\,Dq + \bigl(\partial_0\partial_2 L \circ \Gamma[q]\bigr) - \partial_1 L \circ \Gamma[q] = 0. \label{eq:lag-accel}
$$

Whenever the velocity Hessian $\partial_2\partial_2 L$ is nonsingular (the **Legendre regularity condition**), we solve for the generalized acceleration $A(t, q, v) = (\partial_2\partial_2 L)^{-1}(\partial_1 L - \partial_0\partial_2 L - (\partial_1\partial_2 L)v)$ and package the dynamics as a first-order **state derivative** $D_L(t, q, v) = (1, v, A(t, q, v))$.

{{< fig src="images/classical-mechanics/fig-1-6.jpg" label="fig:sicm-1-6" alt="Block diagram showing the Lagrangian state derivative taking state (t, q, v) and outputting (1, v, A(t, q, v)) where A is the acceleration." short="SICM Fig. 1.6: Lagrangian state derivative" >}}SICM Figure 1.6 (CC BY-NC-SA 3.0, MIT Press). The Lagrangian state derivative maps the state $(t, q, v)$ to $(1, v, A(t, q, v))$, turning the second-order Euler–Lagrange equations into a first-order vector field ready for numerical integration.{{< /fig >}}

Integrating $D_L$ for the periodically driven pendulum ($y_s(t) = A\cos\omega t$) immediately reveals the central theme of SICM: even a single degree of freedom with periodic forcing exhibits both regular quasiperiodic motion and wildly irregular, sensitive trajectories.

{{< fig src="images/classical-mechanics/fig-1-7.jpg" label="fig:sicm-1-7" alt="Two time-series plots of theta(t) for the periodically driven pendulum: top panel regular oscillations; bottom panel chaotic switching between libration and rotation." short="SICM Fig. 1.7: Regular and chaotic orbits of the driven pendulum" >}}SICM Figure 1.7 (CC BY-NC-SA 3.0, MIT Press). Two trajectories of the periodically driven pendulum showing regular oscillation (top) versus erratic, chaotic transitions between oscillation and rotation (bottom).{{< /fig >}}

{{< fig src="images/classical-mechanics/ch1-action-driven.svg" label="fig:wl-ch1-action-driven" alt="Two-panel Wolfram vector graphic: left shows the 10^4-scaled difference between the action-minimizing quartic polynomial and cos(t) on [0, pi/2] peaking near 1.6 x 10^-4; right compares a regular driven pendulum orbit from theta=1.0 with an erratic orbit from theta=3.05." short="Wolfram check: action-minimizing polynomial and driven pendulum orbits" >}}Wolfram kernel reproduction of the two computational pillars of Chapter 1: left, symbolic quartic polynomial action minimization for the harmonic oscillator on $[0, \pi/2]$ matching $\cos t$ to $\approx 1.6\times 10^{-4}$; right, numerical integration of the driven pendulum equation {{< eqref "eq:lag-dp-clean" >}} contrasting a regular orbit ($\theta(0) = 1.0$) with an erratic separatrix-skirting orbit ($\theta(0) = 3.05$).{{< /fig >}}

## Conserved Quantities and Noether's Theorem {#sec:lag-conservation}

Symmetries of a Lagrangian generate exact constants of the motion along every realizable path:

1. **Cyclic coordinates & conserved momenta.** Define the **generalized momentum**{{< index "generalized momentum" >}} $p := \partial_2 L$. If $\partial_{1,i} L = 0$ (coordinate $q^i$ is *cyclic*), then $\mathcal{E}_i[L][q] = 0$ immediately gives $D(p_i \circ \Gamma[q]) = 0$.
2. **Energy function.** Define the **energy function**{{< index "energy function" >}} $\mathcal{H}_L(t, q, v) := \partial_2 L(t, q, v)\cdot v - L(t, q, v)$. Differentiating along a realizable path gives $D(\mathcal{H}_L \circ \Gamma[q]) = -\partial_0 L \circ \Gamma[q]$. Thus whenever $L$ has no explicit time dependence ($\partial_0 L = 0$), energy is conserved — even in a rotating frame, where $\mathcal{H}_L$ becomes the **Jacobi constant** of the **restricted three-body problem**!{{< index "restricted three-body problem" >}}
3. **Noether's theorem.** Continuous one-parameter symmetries unify all such conservation laws.

{{< theorem note="Noether's Theorem" label="thm:lag-noether" >}}
Let $\tilde{F}(s)(t, q)$ be a smooth one-parameter family of coordinate transformations with $\tilde{F}(0)(t, q) = q$ that leaves a Lagrangian $L$ invariant: $L \circ C[\tilde{F}(s)] = L$ for all $s$ near $0$. Then the **Noether integral**{{< index "Noether's theorem" >}}

$$
\mathcal{I}(t, q, v) := \partial_2 L(t, q, v) \cdot \left.\frac{\partial \tilde{F}(s)(t, q)}{\partial s}\right|_{s=0} \label{eq:lag-noether}
$$

is conserved along every realizable path $q$: $D(\mathcal{I} \circ \Gamma[q]) = 0$.
{{< /theorem >}}

{{< proof >}}
For any realizable path $q$, let $q_s(t) := \tilde{F}(s)(t, q(t))$ and $\eta(t) := \left.\frac{\partial}{\partial s} q_s(t)\right|_{s=0}$. Invariance $L\circ\Gamma[q_s] = L\circ\Gamma[q]$ implies $0 = \left.\frac{d}{ds}(L\circ\Gamma[q_s])\right|_{s=0} = (\partial_1 L \circ \Gamma[q])\cdot\eta + (\partial_2 L \circ \Gamma[q])\cdot D\eta$. Substituting $\partial_1 L \circ \Gamma[q] = D(\partial_2 L \circ \Gamma[q])$ (since $q$ satisfies $\mathcal{E}[L][q] = 0$) collapses the right-hand side by the product rule to $D\bigl((\partial_2 L \circ \Gamma[q])\cdot\eta\bigr) = D(\mathcal{I}\circ\Gamma[q]) = 0$.
{{< /proof >}}

Applying {{< xref "thm:lag-noether" "full" >}} to $SO(3)$ rotations around the $x$-, $y$-, and $z$-axes for a central-force potential $V(\|\mathbf{r}\|)$ yields the three components of conserved angular momentum $\mathbf{L} = \mathbf{r}\times m\mathbf{v}$.

## Path Abstraction and Constrained Motion {#sec:lag-constrained}

Sussman and Wisdom introduce the **path-abstraction operator** $\bar\Gamma$ (`Gamma-bar`), which lifts a path-dependent operator $f[q](t)$ back to a state function on tuples whenever $f[q](t)$ depends only on finite-order derivatives of $q$ at $t$. This permits verifying total time derivatives, higher-order Lagrangians $L(t, q, \dot{q}, \ddot{q})$ with Euler–Lagrange equations $\partial_1 L - D(\partial_2 L) + D^2(\partial_3 L) = 0$, and **augmented Lagrangians** for constrained systems.

### Coordinate Constraints and Building Systems from Parts {#sec:lag-coord-constraints}

Suppose a system with unconstrained Lagrangian $L_0(t, q, v)$ must obey a smooth **coordinate (holonomic) constraint** $\varphi(t, q) = 0$. Introducing an additional coordinate $\lambda(t)$ (a **Lagrange multiplier**{{< index "Lagrange multiplier" >}} with no velocity dependence) forms the **augmented Lagrangian**

$$
L_{\text{aug}}\bigl(t,\, (q, \lambda),\, (v, \dot\lambda)\bigr) := L_0(t, q, v) + \lambda\,\varphi(t, q). \label{eq:lag-aug}
$$

The Euler–Lagrange equation for $\lambda$ enforces the constraint $\varphi(t, q) = 0$, while the Euler–Lagrange equations for $q$ supply the exact constraint force $\lambda\,\partial_1\varphi$ (such as the tension in a pendulum rod or the coupling force between subsystems!).

{{< fig src="images/classical-mechanics/fig-1-8.jpg" label="fig:sicm-1-8" alt="Pendulum formulated as a particle in the (x,y) plane constrained to a circle of radius l about the pivot." short="SICM Fig. 1.8: Pendulum as constrained planar motion" >}}SICM Figure 1.8 (CC BY-NC-SA 3.0, MIT Press). Formulating the planar pendulum as an unconstrained particle in $\mathbb{R}^2$ plus the circle constraint $\sqrt{x^2+y^2} - l = 0$ via a Lagrange multiplier yields the radial rod tension directly.{{< /fig >}}

{{< fig src="images/classical-mechanics/fig-1-9.jpg" label="fig:sicm-1-9" alt="Two masses coupled by two springs on a horizontal line, decomposed into two subsystems connected by a Lagrange multiplier constraint." short="SICM Fig. 1.9: Compound spring-mass decomposition" >}}SICM Figure 1.9 (CC BY-NC-SA 3.0, MIT Press). Modular system composition: decomposing a compound spring-mass system into independent subsystems linked by coordinate equality constraints via Lagrange multipliers.{{< /fig >}}

### Derivative Constraints and Nonholonomic Systems {#sec:lag-nonholonomic}

What if a constraint depends on velocities, $\psi(t, q, v) = 0$? If $\psi$ is **integrable** (equivalent to $D_t\varphi(t, q, v) = 0$ for some coordinate constraint $\varphi(t, q) = c$, as for a hoop rolling without slipping down an inclined plane, $R\dot\theta - \dot{x} = 0$), then the augmented Lagrangian $L_0 + \lambda\psi$ produces the correct physical equations (with $-\dot\lambda$ playing the role of the coordinate multiplier).

{{< fig src="images/classical-mechanics/fig-1-10.jpg" label="fig:sicm-1-10" alt="A massive hoop of radius R rolling without slipping down an inclined plane at angle phi." short="SICM Fig. 1.10: Rolling hoop on an inclined plane" >}}SICM Figure 1.10 (CC BY-NC-SA 3.0, MIT Press). A massive hoop of radius $R$ rolling without slipping down an inclined plane of angle $\phi$; the rolling constraint $R\dot\theta = \dot{x}$ is an integrable derivative constraint.{{< /fig >}}

Crucially, however, Sussman and Wisdom warn that for genuinely **nonholonomic**{{< index "nonholonomic constraint" >}} (non-integrable) velocity constraints $\psi(t, q, v) = a(t, q)\cdot v + b(t, q) = 0$ (such as a knife-edge skate or rolling sphere in 3D), extremizing the augmented action $\int (L_0 + \lambda\psi)\,dt$ (*vakonomic mechanics*) does **not** agree with physical d'Alembert mechanics! Physical nonholonomic equations instead enforce virtual displacements satisfying $a(t, q)\cdot\delta q = 0$, giving

$$
\mathcal{E}[L_0][q](t) = \lambda(t)\,a\bigl(t, q(t)\bigr), \qquad \psi\bigl(t, q(t), Dq(t)\bigr) = 0. \label{eq:lag-nonholonomic}
$$

Finally, SICM's Chapter 1 projects examine the **double pendulum**, a two-degree-of-freedom holonomic system whose chaotic sensitivity to initial conditions is explored by direct state-derivative integration.

{{< fig src="images/classical-mechanics/fig-1-11.jpg" label="fig:sicm-1-11" alt="Diagram of a planar double pendulum pinned at two joints with angles theta1 and theta2." short="SICM Fig. 1.11: Planar double pendulum" >}}SICM Figure 1.11 (CC BY-NC-SA 3.0, MIT Press). The planar double pendulum pinned at two joints — a classic two-degree-of-freedom Lagrangian system exhibiting both regular small oscillations and chaotic tumbling at higher energy.{{< /fig >}}

## In Wolfram Language {#sec:lag-wl}

We now rewrite every symbolic derivation from SICM Chapter 1 as pure, composable one-line Wolfram Language expressions with zero `Global` side effects — building the functional Euler–Lagrange operator, `F->C`, energy function, Noether integral, and augmented-Lagrangian builders as stateless `Function`s and verifying them live against the Wolfram kernel.

{{< marginnote >}}Multi-coordinate functional Euler–Lagrange operator $\mathcal{E}[L][q](t)$: evaluates $L(t, q, v)$ on fresh slot symbols so $\partial_1 L$ and $\partial_2 L$ are true slot partial derivatives before composing with $\Gamma[q](t) = (t, q(t), Dq(t))$.{{< /marginnote >}}

```js
const eulVec = await show`Function[{lFn, qList}, Module[{n = Length[qList], qs, vs, lv, sub}, qs = Table[Unique["q"], {n}]; vs = Table[Unique["v"], {n}]; lv = lFn[t, qs, vs]; sub = Join[Thread[qs -> qList], Thread[vs -> D[qList, t]]]; Table[Simplify[D[D[lv, vs[[i]]] /. sub, t] - (D[lv, qs[[i]]] /. sub)], {i, n}]]]`
```

$$
\begin{aligned}
\mathcal{E} = {} & \{\text{lFn},\text{qList}\}\mapsto \text{Module}\left[\{n=\text{Length}[\text{qList}],\text{qs},\text{vs},\text{lv},\text{sub}\},\right.
\\ &\qquad \left.\text{qs}=\text{Table}[\text{Unique}[\text{q}],\{n\}];\text{vs}=\text{Table}[\text{Unique}[\text{v}],\{n\}];\text{lv}=\text{lFn}(t,\text{qs},\text{vs});\right.
\\ &\qquad \left.\text{sub}=\text{Join}\left[\text{Thread}[\text{qs}\to \text{qList}],\text{Thread}\left[\text{vs}\to \frac{\partial \text{qList}}{\partial t}\right]\right];\right.
\\ &\qquad \left.\text{Table}\left[\text{Simplify}\left[\frac{\partial }{\partial t}\left(\frac{\partial \text{lv}}{\partial \text{vs}[[i]]}\text{/.}\, \text{sub}\right)-\left(\frac{\partial \text{lv}}{\partial \text{qs}[[i]]}\text{/.}\, \text{sub}\right)\right],\{i,n\}\right]\right]
\end{aligned}
$$

{{< marginnote >}}Section 1.4: Computing the free-particle action $S[q + \epsilon\eta](0, 10)$ along SICM's test straight path $q(t) = (4t+7, 3t+5, 2t+1)$ perturbed by $\eta(t) = t(t-10)(1, 2, -1)$: the $\epsilon$-linear term vanishes identically and the $\epsilon^2$ coefficient is strictly positive!{{< /marginnote >}}

```js
await show`With[{q = {4 t + 7, 3 t + 5, 2 t + 1}, eta = t (t - 10) {1, 2, -1}}, Expand[Integrate[(1/2) m Total[D[q + \[Epsilon] eta, t]^2], {t, 0, 10}]]]`
```

$$
S_{\text{free}}[q + \epsilon\eta](0, 10) = 145 m+1000 m \epsilon ^2
$$

{{< marginnote >}}Section 1.4 (Fig. 1.1): Exact symbolic action minimization over quartic polynomials $q(t) = (1 - \frac{2t}{\pi}) + t(t - \frac{\pi}{2})(c_1 + c_2 t + c_3 t^2)$ for the harmonic oscillator $L = \frac{1}{2}\dot{q}^2 - \frac{1}{2}q^2$ on $[0, \pi/2]$, measuring the midpoint error $q_{\text{poly}}(\pi/4) - \cos(\pi/4)$.{{< /marginnote >}}

```js
await show`With[{p = (1 - 2 t/Pi) + t (t - Pi/2) (c1 + c2 t + c3 t^2)}, With[{act = Integrate[(1/2) D[p, t]^2 - (1/2) p^2, {t, 0, Pi/2}]}, N[(p /. First[Solve[D[act, {{c1, c2, c3}}] == 0, {c1, c2, c3}]] /. t -> Pi/4) - Cos[Pi/4], 5]]]`
```

$$
q_{\text{poly}}\!\left(\tfrac{\pi}{4}\right) - \cos\!\left(\tfrac{\pi}{4}\right) = -0.000010898
$$

{{< marginnote >}}Section 1.5: Harmonic oscillator Euler–Lagrange residual on a generic path $x(t)$ and on the sinusoid $a\cos(\omega t + \phi)$ using `${eulVec}`.{{< /marginnote >}}

```js
await show`With[{lHarm = Function[{t, q, v}, (1/2) m v[[1]]^2 - (1/2) k q[[1]]^2]}, {First[${eulVec}[lHarm, {x[t]}]], Factor[First[${eulVec}[lHarm, {a Cos[\[Omega] t + \[Phi]]}]]]}]`
```

$$
\bigl\{\mathcal{E}[L_{\text{harm}}][x](t),\; \mathcal{E}[L_{\text{harm}}][a\cos(\omega t+\phi)]\bigr\} = \left\{k x(t)+m x''(t),a \left(k-m \omega ^2\right) \cos (\phi +t \omega )\right\}
$$

{{< marginnote >}}Section 1.6.1: Reusable pure state-transformation lift `F->C` mapping a coordinate transformation $F(t, q')$ to $C[F](t, q', v') = (t, F, \partial_0 F + \partial_1 F \cdot v')$.{{< /marginnote >}}

```js
const fToC = await show`Function[fMap, Function[{t, qp, vp}, With[{q = fMap[t, qp]}, {t, q, D[q, t] + D[q, {qp}] . vp}]]]`
```

$$
C = \text{fMap}\mapsto \{t,\text{qp},\text{vp}\}\mapsto \text{With}\left[\{q=\text{fMap}(t,\text{qp})\},\left\{t,q,\frac{\partial q}{\partial t}+\frac{\partial q}{\partial \text{qp}}.\text{vp}\right\}\right]
$$

{{< marginnote >}}Section 1.6.1: Applying `${fToC}` to the polar-to-rectangular map $F(t, (r, \phi)) = (r\cos\phi, r\sin\phi)$ transforms the planar central-force Lagrangian $L_{\text{rect}} = \frac{1}{2}m\|\mathbf{v}\|^2 - V(\|\mathbf{r}\|)$ and yields the radial and angular Lagrange equations!{{< /marginnote >}}

```js
await show`With[{lPolar = Function[{t, qp, vp}, With[{st = ${fToC}[Function[{s, u}, {u[[1]] Cos[u[[2]]], u[[1]] Sin[u[[2]]]}]][t, qp, vp]}, Simplify[(1/2) m Total[st[[3]]^2] - V[qp[[1]]]]]]}, {lPolar[t, {r, \[Phi]}, {Subscript[v, r], Subscript[v, \[Phi]]}], ${eulVec}[lPolar, {r[t], \[Phi][t]}]}]`
```

$$
\begin{aligned}
\bigl\{L_{\text{polar}},\; \mathcal{E}[L_{\text{polar}}][r, \phi]\bigr\} = {} & \left\{\frac{1}{2} \left(m v_r^2+m r^2 v_{\phi }^2-2 V(r)\right),\left\{V'(r(t))+m \left(-r(t) \phi '(t)^2+r''(t)\right),\right.\right.
\\ &\qquad \left.\left.m r(t) \left(2 r'(t) \phi '(t)+r(t) \phi ''(t)\right)\right\}\right\}
\end{aligned}
$$

{{< marginnote >}}Section 1.6.1: Rotating coordinate frame $F(t, (x', y')) = R(\Omega t)(x', y')$ via `${fToC}` automatically produces the Coriolis ($-2m\omega\dot{y}'$, $+2m\omega\dot{x}'$) and centrifugal ($-m\omega^2 x'$, $-m\omega^2 y'$) terms!{{< /marginnote >}}

```js
await show`With[{lRot = Function[{t, qp, vp}, With[{st = ${fToC}[Function[{s, u}, {u[[1]] Cos[\[Omega] s] - u[[2]] Sin[\[Omega] s], u[[1]] Sin[\[Omega] s] + u[[2]] Cos[\[Omega] s]}]][t, qp, vp]}, Simplify[(1/2) m Total[st[[3]]^2]]]]}, ${eulVec}[lRot, {x[t], y[t]}]]`
```

$$
\mathcal{E}[L_{\text{rot}}][x, y] = \left\{m \left(-\omega ^2 x(t)-2 \omega  y'(t)+x''(t)\right),m \left(-\omega ^2 y(t)+2 \omega  x'(t)+y''(t)\right)\right\}
$$

{{< marginnote >}}Section 1.6.2 (Fig. 1.2) & 1.6.4: Vertically driven pendulum via `${fToC}` with pivot at $(0, y_s(t))$: verifying both its exact equation of motion and that subtracting the total time derivative $D_t(ml\dot{y}_s\cos\theta)$ yields identically zero difference in Euler–Lagrange residuals!{{< /marginnote >}}

```js
await show`With[{lDpFull = Function[{t, qp, vp}, With[{st = ${fToC}[Function[{s, u}, {l Sin[u[[1]]], ys[s] - l Cos[u[[1]]]}]][t, qp, vp]}, Simplify[(1/2) m Total[st[[3]]^2] - m g st[[2, 2]]]]], lDpClean = Function[{t, qp, vp}, (1/2) m l^2 vp[[1]]^2 + m (g + ys''[t]) l Cos[qp[[1]]]]}, {First[${eulVec}[lDpFull, {\[Theta][t]}]], Simplify[${eulVec}[lDpFull, {\[Theta][t]}] - ${eulVec}[lDpClean, {\[Theta][t]}]]}]`
```

$$
\bigl\{\mathcal{E}[L_{\text{dp}}][\theta],\; \mathcal{E}[L_{\text{dp}}] - \mathcal{E}[L_{\text{dp,clean}}]\bigr\} = \left\{l m \left(g \sin (\theta (t))+\sin (\theta (t)) \text{ys}''(t)+l \theta ''(t)\right),\{0\}\right\}
$$

{{< marginnote >}}Section 1.6.4 (Proposition): Direct symbolic verification of total time-derivative gauge invariance $\mathcal{E}[D_t F][q] = 0$ for an arbitrary symbolic scalar function $F(t, q)$!{{< /marginnote >}}

```js
await show`With[{lGauge = Function[{t, qp, vp}, D[F[t, qp[[1]]], t] + D[F[t, qp[[1]]], qp[[1]]] vp[[1]]]}, First[${eulVec}[lGauge, {q[t]}]]]`
```

$$
\mathcal{E}[D_t F][q](t) = 0
$$

{{< marginnote >}}Section 1.8.2: Energy function $\mathcal{H}_L = (\partial_2 L)\cdot v - L$ for the rotating-frame free particle (the Jacobi integral core): even though $L_{\text{rot}}$ contains $t$ via $R(\Omega t)$, the transformed Lagrangian is autonomous, so $\mathcal{H}_L$ is conserved and equals $T_{\text{rel}} - \frac{1}{2}m\omega^2(x^2+y^2)$.{{< /marginnote >}}

```js
await show`With[{lRot = Function[{t, qp, vp}, With[{st = ${fToC}[Function[{s, u}, {u[[1]] Cos[\[Omega] s] - u[[2]] Sin[\[Omega] s], u[[1]] Sin[\[Omega] s] + u[[2]] Cos[\[Omega] s]}]][t, qp, vp]}, Simplify[(1/2) m Total[st[[3]]^2]]]]}, With[{lv = lRot[t, {x, y}, {vx, vy}]}, Expand[D[lv, {{vx, vy}}] . {vx, vy} - lv]]]`
```

$$
\mathcal{H}_{L_{\text{rot}}}(x, y, v_x, v_y) = \frac{m \text{vx}^2}{2}+\frac{m \text{vy}^2}{2}-\frac{1}{2} m x^2 \omega ^2-\frac{1}{2} m y^2 \omega ^2
$$

{{< marginnote >}}Section 1.8.5 (Noether's Theorem): Applying {{< eqref "eq:lag-noether" >}} to $z$-axis rotation $\tilde{F}(s)(x, y, z) = (x\cos s - y\sin s,\, x\sin s + y\cos s,\, z)$ for a 3D central-force Lagrangian recovers the conserved $z$-component of angular momentum $L_z = m(x v_y - y v_x)$!{{< /marginnote >}}

```js
await show`With[{lCent = (1/2) m (vx^2 + vy^2 + vz^2) - V[Sqrt[x^2 + y^2 + z^2]], fRot = {x Cos[s] - y Sin[s], x Sin[s] + y Cos[s], z}}, Simplify[D[lCent, {{vx, vy, vz}}] . (D[fRot, s] /. s -> 0)]]`
```

$$
\mathcal{I}_{R_z} = m (\text{vy} x-\text{vx} y)
$$

{{< marginnote >}}Section 1.10.1 (Fig. 1.8): Pendulum formulated via the augmented Lagrangian $L_{\text{aug}} = \frac{1}{2}m(\dot{x}^2 + \dot{y}^2) - mgy + \frac{\lambda}{2}(x^2 + y^2 - l^2)$: the Euler–Lagrange equations for $(x, y, \lambda)$ give Newton's equations with radial tension force and the circle constraint!{{< /marginnote >}}

```js
await show`With[{lAug = Function[{t, qp, vp}, (1/2) m (vp[[1]]^2 + vp[[2]]^2) - m g qp[[2]] + (1/2) qp[[3]] (qp[[1]]^2 + qp[[2]]^2 - l^2)]}, ${eulVec}[lAug, {x[t], y[t], \[Lambda][t]}]]`
```

$$
\mathcal{E}[L_{\text{aug}}][x, y, \lambda] = \left\{-x(t) \lambda (t)+m x''(t),-y(t) \lambda (t)+m \left(g+y''(t)\right),\frac{1}{2} \left(l^2-x(t)^2-y(t)^2\right)\right\}
$$

{{< marginnote >}}Section 1.10.2 (Fig. 1.10): Rolling hoop of mass $m$ and radius $R$ on an inclined plane of angle $\phi$ with derivative constraint $\psi = R\dot\theta - \dot{x} = 0$: solving the augmented Euler–Lagrange equations for $(\ddot{x}, \ddot\theta, \dot\lambda)$ gives the classic acceleration $\ddot{x} = \frac{1}{2}g\sin\phi$ (half of free sliding)!{{< /marginnote >}}

```js
await show`With[{lHoop = Function[{t, qp, vp}, (1/2) m vp[[1]]^2 + (1/2) m R^2 vp[[2]]^2 + m g qp[[1]] Sin[\[Phi]] + qp[[3]] (R vp[[2]] - vp[[1]])]}, With[{eqs = Append[${eulVec}[lHoop, {x[t], \[Theta][t], \[Lambda][t]}][[1 ;; 2]], R \[Theta]''[t] - x''[t]]}, Simplify[First[Solve[eqs == 0, {x''[t], \[Theta]''[t], \[Lambda]'[t]}]]]]]`
```

$$
\bigl\{\ddot{x},\; \ddot\theta,\; \dot\lambda\bigr\}_{\text{hoop}} = \left\{x''(t)\to \frac{1}{2} g \sin (\phi ),\theta ''(t)\to \frac{g \sin (\phi )}{2 R},\lambda '(t)\to -\frac{1}{2} g m \sin (\phi )\right\}
$$

{{< marginnote >}}Section 1.10.3: Nonholonomic velocity constraint $y\dot{x} - \dot{z} = 0$ on a unit-mass particle: contrasting physical d'Alembert equations ($\ddot{x} = \mu y$, $\ddot{y} = 0$, $\ddot{z} = -\mu$) with vakonomic Euler–Lagrange equations from $L + \lambda(y\dot{x} - \dot{z})$ (where $-\dot\lambda$ plays the role of $\mu$), which acquire extra unphysical coupling terms $+\lambda\dot{y}$ in the $x$-equation and $-\lambda\dot{x}$ in the $y$-equation!{{< /marginnote >}}

```js
await show`With[{lVak = Function[{t, qp, vp}, (1/2) (vp[[1]]^2 + vp[[2]]^2 + vp[[3]]^2) + qp[[4]] (qp[[2]] vp[[1]] - vp[[3]])]}, ${eulVec}[lVak, {x[t], y[t], z[t], \[Lambda][t]}][[1 ;; 3]]]`
```

$$
\mathcal{E}_{\text{vak}}[L + \lambda(y\dot{x}-\dot{z})] = \left\{\lambda (t) y'(t)+y(t) \lambda '(t)+x''(t),-\lambda (t) x'(t)+y''(t),-\lambda '(t)+z''(t)\right\}
$$

## Exercises {#sec:lag-exercises}

{{< thm kind="exercise" note="Exercise 1.20 — Sliding Pendulum" label="ex:lag-sliding-pendulum" >}}
For the pendulum of mass $m_2$ and length $l$ pivoted on a mass $m_1$ sliding freely on a horizontal rail ({{< xref "fig:sicm-1-4" "full" >}}), construct the Lagrangian in generalized coordinates $(x, \theta)$ via `F->C`, identify the cyclic coordinate and its conserved momentum, and derive the Euler–Lagrange equations.
{{< /thm >}}

{{< details summary="Solution" >}}
The Cartesian positions are $(x_1, y_1) = (x, 0)$ and $(x_2, y_2) = (x + l\sin\theta, -l\cos\theta)$. Since $x$ does not appear in $L$, the total horizontal momentum $p_x = (m_1 + m_2)\dot{x} + m_2 l\cos\theta\,\dot\theta$ is conserved.

{{< marginnote >}}Verifying the sliding-rail pendulum Lagrangian, conserved horizontal momentum $p_x$, and Euler–Lagrange equations via `${fToC}` and `${eulVec}`.{{< /marginnote >}}

```js
await show`With[{lSlide = Function[{t, qp, vp}, With[{st = ${fToC}[Function[{s, u}, {u[[1]], 0, u[[1]] + l Sin[u[[2]]], -l Cos[u[[2]]]}]][t, qp, vp]}, Simplify[(1/2) Subscript[m, 1] (st[[3, 1]]^2 + st[[3, 2]]^2) + (1/2) Subscript[m, 2] (st[[3, 3]]^2 + st[[3, 4]]^2) - Subscript[m, 2] g st[[2, 4]]]]]}, {Expand[lSlide[t, {x, \[Theta]}, {vx, vth}]], Simplify[D[lSlide[t, {x, \[Theta]}, {vx, vth}], vx]], ${eulVec}[lSlide, {x[t], \[Theta][t]}]}]`
```

$$
\begin{aligned}
\bigl\{L_{\text{slide}},\; p_x,\; \mathcal{E}[L_{\text{slide}}]\bigr\} = {} & \left\{\frac{\text{vx}^2 m_1}{2}+\frac{1}{2} l^2 \text{vth}^2 m_2+\frac{\text{vx}^2 m_2}{2}+g l \cos (\theta ) m_2+l \text{vth} \text{vx} \cos (\theta ) m_2,\right.
\\ &\qquad \left.\text{vx} m_1+(\text{vx}+l \text{vth} \cos (\theta )) m_2,\left\{m_1 x''(t)+m_2 \left(-l \sin (\theta (t)) \theta '(t)^2+x''(t)+l \cos (\theta (t)) \theta ''(t)\right),\right.\right.
\\ &\qquad \left.\left.l m_2 \left(g \sin (\theta (t))+\cos (\theta (t)) x''(t)+l \theta ''(t)\right)\right\}\right\}
\end{aligned}
$$
{{< /details >}}
