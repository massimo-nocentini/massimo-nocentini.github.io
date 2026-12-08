---
title: "Notation and Conventions"
matter: front
unnumbered: true
weight: 20
label: "ch:notation"
---

{{< newthought "Sussman and Wisdom's notation" />}} separates coordinate-independent geometric objects on a manifold from their numerical coordinate representations, and adopts the sign conventions of Misner, Thorne, and Wheeler{{< cite "misner1973" >}} and Carroll{{< cite "carroll2003" >}} for curvature, metrics, and electrodynamics.{{< cite "sussman2013" >}} We follow every convention of *Functional Differential Geometry* consistently across all eleven chapters.

## Manifolds, Fields, Bases, and Forms (Chapters 1–5) {#sec:notation-part1}

| Symbol | Meaning |
|---|---|
| $M, N, m \in M$ | smooth manifolds and an intrinsic manifold point |
| $\chi : U \to \mathbb{R}^n$, $\chi^{-1}$ | coordinate chart (`chart`) and inverse point map (`point`) |
| $\chi \circ \chi'^{-1}$ | coordinate transition map from $\chi'$ to $\chi$ coordinates |
| $f : M \to \mathbb{R}$, $f_\chi = f \circ \chi^{-1}$ | manifold function and its coordinate representation |
| $D$, $\partial_i$ | total functional derivative and partial derivative w.r.t. slot $i$ (0-based in FDG) |
| $\Gamma[q](t) = (t, q(t), Dq(t))$ | local tuple (jet) of a configuration path $q$ at time $t$ |
| $v(f)$, $\partial/\partial x^i$ | vector field acting as directional derivative, and coordinate basis vectors |
| $\varphi^v_t$, $E_{\Delta t, v} = e^{\Delta t\, v}$ | flow (integral curve) of $v$ and exponential evolution operator |
| $\omega(v)$, $df$, $dx^i$ | one-form field, exterior derivative $df(v) = v(f)$, coordinate dual basis ($dx^i(\partial_j) = \delta^i_j$) |
| $(e_i, \tilde{e}^j)$, $J^i{}_j = \tilde{e}'^i(e_j)$ | general dual basis pair ($\tilde{e}^i(e_j) = \delta^i_j$) and change-of-basis Jacobian |
| $[u, v] = u\circ v - v\circ u$, $d^k_{ij}$ | Lie bracket (commutator) of vector fields and structure functions $[e_i, e_j] = d^k_{ij} e_k$ |
| $J_x, J_y, J_z$; $e_x, e_y, e_z$ | rotation generators in $\mathbb{R}^3$ and $SO(3)$ obeying $[J_x, J_y] = -J_z$ (cyclic) |
| $\alpha \wedge \beta$, $d\omega$, $\iota_v \omega$ | wedge product, exterior derivative ($d^2 = 0$), and interior product (contraction) |

## Maps, Derivatives, and Curvature (Chapters 6–8) {#sec:notation-part2}

| Symbol | Meaning |
|---|---|
| $\mu : N \to M$, $d\mu$ | smooth map between manifolds and its differential $d\mu(v)(f) = v(f\circ\mu)$ |
| $\mu^*$, $\mu_*$ | pullback of functions/forms ($\mu^*\omega$) and pushforward of vectors ($\mu_* v$) |
| $v_\mu$, $\omega_\mu$ | vector field and form field restricted over the map $\mu$ |
| $\mathcal{L}_v$ | Lie derivative: $\mathcal{L}_v f = v(f)$, $\mathcal{L}_v w = [v, w]$, $\mathcal{L}_v \omega = d(\iota_v\omega) + \iota_v(d\omega)$ |
| $\nabla_v$, $\varpi^i{}_j(v) = \Gamma^i{}_{jk} v^k$ | covariant derivative and Cartan connection 1-form matrix |
| $\Gamma^i{}_{jk}$, $\Gamma_{ijk}$ | Christoffel symbols of the second kind (index $i$ up) and first kind (all indices down) |
| $\nabla^\gamma_{\partial_t} d\gamma(\partial_t) = 0$ | geodesic equation along a manifold path $\gamma : \mathbb{R} \to M$ |
| $R(w, v) = [\nabla_w, \nabla_v] - \nabla_{[w, v]}$ | Riemann curvature operator (MTW / Carroll / Schutz / FDG convention) |
| $R(\omega, u, w, v) = \omega(R(w, v)u)$ | Riemann curvature $(1, 3)$-tensor evaluated on 1-form $\omega$ and vectors $u, w, v$ |
| $\operatorname{Ric}(u, v) = \sum_i R(\tilde{e}^i, u, e_i, v)$ | Ricci curvature tensor (contraction on 1st and 3rd slots of $R$) |
| $T(u, v) = \nabla_u v - \nabla_v u - [u, v]$ | torsion vector field of a connection $\nabla$ |

## Metrics, Electrodynamics, and Relativity (Chapters 9–11) {#sec:notation-part3}

| Symbol | Meaning |
|---|---|
| $g(u, v)$, $g^\flat(u)$, $g^\sharp(\omega)$ | metric tensor and musical isomorphisms (`lower` and `raise`) |
| $\eta = \operatorname{diag}(-1, +1, +1, +1)$ | Minkowski metric in $(ct, x, y, z)$ coordinates (signature $(-, +, +, +)$) |
| $R = g^{\mu\nu}\operatorname{Ric}_{\mu\nu}$, $G = \operatorname{Ric} - \tfrac12 R g$ | Ricci scalar curvature and Einstein tensor ($G + \Lambda g = \frac{8\pi G_N}{c^4} T$) |
| $r_s = 2GM/c^2$, $r_{\text{ISCO}} = 6GM/c^2$ | Schwarzschild radius and innermost stable circular orbit radius |
| $g^*$ (or $\star$) | Hodge star operator mapping $k$-forms to $(n - k)$-forms |
| $F$, $\star F$, $J$ | Faraday 2-form, Maxwell dual 2-form, and 4-current 1-form ($dF=0$, $d\star F = 4\pi \star J$) |
| $\beta = v/c$, $\gamma = (1 - \beta^2)^{-1/2}$ | dimensionless velocity and Lorentz factor |
| $\Delta s$, $\Delta\tau$ | proper space interval $\sqrt{\|\Delta\mathbf{x}\|^2 - (c\Delta t)^2}$ and proper time interval $\sqrt{(c\Delta t)^2 - \|\Delta\mathbf{x}\|^2}$ |

## The Wolfram Language Checks {#sec:notation-wolfram}

Every code block is a single one-line Wolfram Language expression evaluated through `wolfram-ws-bridge` via `await show\`...\`` (or `const name = await show\`...\`` so later blocks in the same chapter can splice `${name}`). Immediately after each block, a KaTeX display writes $\text{LHS} = \text{RHS}$, where the left-hand side states the exact mathematical object or identity being evaluated and the right-hand side reproduces the Wolfram kernel's `TeXForm` verbatim (broken across aligned lines with `\\ &\qquad` only when needed for page width). All operators are pure functions (`Function[...]`) with zero `Global` side effects, and every chapter is verified mechanically by `tools/wolfram-book/check.mjs`.
