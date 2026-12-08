---
title: "Preface"
matter: front
unnumbered: true
weight: 10
label: "ch:preface"
---

{{< newthought "Traditional differential geometry" />}} often hides geometric meaning beneath a forest of dummy indices and ambiguous notations where $f(x)$ blurs the distinction between a coordinate-independent function on a manifold and its numerical representation in a chart, or where $\frac{d}{dt}\frac{\partial L}{\partial \dot{q}}$ commits a type error by differentiating a multi-argument function with a single-variable operator.{{< cite "sussman2013,sussman2001" >}} In *Functional Differential Geometry*, Gerald Jay Sussman and Jack Wisdom (with Will Farr) replace index gymnastics with a **functional, coordinate-free discipline** in which every geometric entity — manifold point, chart, vector field, differential form, connection, curvature operator, metric, Hodge dual, and Lorentz frame — is an explicit mathematical function whose types must compose cleanly before a computer will accept it.

Two design choices make Sussman and Wisdom's exposition uniquely illuminating:

- **Deferring the metric until Chapter 9.** Most physics texts introduce a metric on page one, blending together topological, differential, affine, and metrical structure. By postponing metrics until after manifolds, vector and form fields, non-coordinate bases, exterior calculus, maps, Lie and covariant derivatives, parallel transport, geodesics, Riemann curvature, torsion, and Bianchi identities have all been developed, we see with razor-sharp clarity *exactly* which theorems belong to pure differentiable structure (Stokes's theorem, Lie derivatives, Cartan's magic formula), which belong to an affine connection (parallel transport, geodesics, curvature, torsion, Bianchi identities), and which genuinely require a metric (Levi-Civita connection, gradient/curl/divergence, Einstein's field equations, Hodge duality, and Maxwell's equations).
- **Executable mathematics.** Every definition is immediately tested by symbolic computation — replacing hand-waving with verifiable algebraic residuals that simplify to $0$.

In this companion volume we faithfully work through all eleven chapters of *Functional Differential Geometry* (plus its Prologue and Appendices A–C), proving the core geometric theorems, solving the book's central exercises (including the cardioid and lemniscate, stereographic projection, $SO(3)$ commutators, the pseudosphere, Newtonian gravity from Einstein's equation, Schwarzschild vacuum curvature, circular orbits and the innermost stable circular orbit at $r = 6GM/c^2$, the Friedmann–Lemaître–Robertson–Walker cosmological equations, Maxwell's equations and the relativistic Lorentz force, and the $24/25\,c$ Twin Paradox), and translating every Scheme/`scmutils` computation into **pure, self-contained one-line Wolfram Language expressions**.

The book is organized into three parts following Sussman and Wisdom's progression:

1. **Part I — Manifolds, Fields, and Differential Forms** (Chapters 1–5): functional notation and the Lagrange–geodesic equivalence preview, charts and coordinate independence, vector fields and integral curves, one-form fields, general and non-holonomic basis fields on $\mathbb{R}^3$ and $SO(3)$, wedge products, exterior derivatives, and Stokes's theorem.
2. **Part II — Maps, Directional Derivatives, and Curvature** (Chapters 6–8): fields over a map, differentials, pushforwards and pullbacks, a unified framework for Lie and covariant derivatives, Cartan connection forms, parallel transport holonomy, geodesic motion, Riemann curvature from explicit loop transport, torsion, geodesic deviation, and the Bianchi identities.
3. **Part III — Metrics, Electrodynamics, and Relativity** (Chapters 9–11): metrics and musical isomorphisms, metric compatibility and the Levi-Civita connection, Lagrangians and geodesics, General Relativity (Newtonian limit, Schwarzschild, ISCO, FLRW), the Hodge star operator, coordinate-free vector calculus, the wave equation and Maxwell's electrodynamics, and Special Relativity with Lorentz boosts and the Twin Paradox.

An appendix (*Wolfram Language Symbolic Toolkit*, {{< xref "app:toolkit" "full" >}}) collects the six pure symbolic engines that power the entire volume and maps Sussman and Wisdom's functional conventions (Appendices A–C of the original book) directly into stateless Wolfram Language combinators.

## Pure One-Line Symbolic Verification {#sec:preface-wolfram}

Every symbolic computation in this book is written as a single pure one-line `await show\`...\`` (or `const name = await show\`...\``) expression evaluated live by the Wolfram Engine through the JavaScript mode of [`wolfram-ws-bridge`](https://github.com/massimo-nocentini/wolfram-ws-bridge) and checked mechanically by `tools/wolfram-book/check.mjs` with zero `Global` side effects. Immediately beneath each code block, a KaTeX display writes $\text{LHS} = \text{RHS}$, showing the mathematical expression being evaluated on the left and the Wolfram kernel's verbatim `TeXForm` output on the right. Every figure is computed and rendered directly by the Wolfram kernel as a standalone vector SVG. {{< xref "ch:notation" "full" >}} summarizes the notation and sign conventions used throughout.
