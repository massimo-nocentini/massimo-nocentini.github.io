---
title: "Preface"
matter: front
unnumbered: true
weight: 10
label: "ch:preface"
---

{{< newthought "Classical mechanics is deceptively simple." />}} Generations of physicists have manipulated $\frac{d}{dt}\frac{\partial L}{\partial \dot{q}} - \frac{\partial L}{\partial q} = 0$ without noticing that traditional notation conflates a multi-argument function $L(t, q, v)$ with its composition along a path $q(t)$, or that the focus on the tiny island of analytically integrable systems conceals the true landscape of Hamiltonian dynamics: divided phase spaces, homoclinic tangles, nonlinear resonances, and chaotic tumbling of moons.{{< cite "sussman2015,arnold1980" >}}

In *Structure and Interpretation of Classical Mechanics* (SICM), Gerald Jay Sussman and Jack Wisdom (with Meinhard E. Mayer) rebuild analytical mechanics from the ground up on two twin pillars:

- **Unambiguous functional notation.** Every Lagrangian, Hamiltonian, coordinate transformation, Poisson bracket, canonical map, and Lie transform is formulated as a first-class mathematical function whose domain and codomain types compose strictly. A computer will not accept a type error disguised by physics shorthand.
- **Phenomena of motion beyond integrability.** Deriving equations of motion is only the starting line. Using numerical integration, stroboscopic and autonomous Poincaré surfaces of section, linear stability analysis, Poincaré–Birkhoff fixed-point constructions, KAM curves, and Lie-series canonical perturbation theory, the book makes the qualitative geometry of both regular and chaotic trajectories concrete and computable.

In this deep symbolic study companion we work through all seven chapters of SICM (2nd edition, 2015) plus its two appendices (*Scheme* and *Our Notation*, synthesized here into our *Notation and Conventions* and *Wolfram Language Symbolic Toolkit*). We preserve and include **all 102 original figures** from the MIT Press second edition (reproduced under CC BY-NC-SA 3.0) together with **8 newly computed Wolfram Language vector SVG figures**, and rewrite every symbolic computation in the text as **pure, self-contained one-line Wolfram Language expressions**.

The volume is organized into three parts following Sussman and Wisdom's progression:

1. **Part I — Lagrangian and Rigid-Body Mechanics** (Chapters 1–2): configuration spaces, the principle of stationary action, functional Euler–Lagrange equations, coordinate transformations, rigid constraints, gauge freedom, conserved momenta, energy, central forces, the restricted three-body problem, Noether's theorem, holonomic and nonholonomic constraints, rigid-body kinematics, inertia tensors, Euler angles, polhodes and intermediate-axis instability, Euler's equations, axisymmetric tops, spin-orbit coupling and Hyperion's chaos, and nonsingular quaternion dynamics.
2. **Part II — Hamiltonian Mechanics and Phase-Space Structure** (Chapters 3–4): Hamilton's equations, Legendre transformations, Poisson brackets, phase-space reduction, stroboscopic and autonomous surfaces of section, the driven pendulum, the Hénon–Heiles potential, the non-axisymmetric top, exponential divergence and Lyapunov exponents, Liouville's theorem, the Chirikov–Taylor standard map, linear stability of equilibria and symplectic maps, homoclinic tangles, integrable action-angle tori, the Poincaré–Birkhoff theorem, and KAM invariant curves.
3. **Part III — Canonical Transformations, Evolution, and Perturbation Theory** (Chapters 5–7): point transformations, time-dependent canonical transformations, symplectic matrices and the symplectic 2-form, Poincaré integral invariants, generating functions ($F_1, F_2, F_3, F_4$), two-body reduction, epicyclic orbits, extended and reduced phase space, the Hamilton–Jacobi equation (harmonic oscillator and Kepler problem), canonical time evolution, Lie derivatives and Lie series, canonical perturbation theory for the pendulum-as-rotor and driven pendulum, elimination of secular terms, single-resonance pendulum approximations, the Chirikov resonance-overlap criterion, and dynamical stabilization of the inverted pendulum.

An appendix (*Wolfram Language Symbolic Toolkit*, {{< xref "app:toolkit" "full" >}}) collects the seven stateless symbolic engines that replace SICM's `scmutils`/Scheme library (`up`/`down` tuples, `D`, `partial`, `Gamma`, `Lagrange-equations`, `F->C`, `Lagrangian->Hamiltonian`, `Poisson-bracket`, `symplectic?`, `Lie-transform`).

## Pure One-Line Symbolic Verification {#sec:preface-wolfram}

Every symbolic computation in this companion is written as a single pure one-line `` await show`...` `` (or `` const name = await show`...` ``) expression evaluated live by the Wolfram Engine through the JavaScript mode of [`wolfram-ws-bridge`](https://github.com/massimo-nocentini/wolfram-ws-bridge) and verified mechanically by `tools/wolfram-book/check.mjs` with zero `Global` side effects. Immediately beneath each code block, a KaTeX display writes $\text{LHS} = \text{RHS}$, pairing the mathematical expression being evaluated on the left with the Wolfram kernel's verbatim `TeXForm` output on the right. {{< xref "ch:notation" "full" >}} summarizes our notation and conventions.
