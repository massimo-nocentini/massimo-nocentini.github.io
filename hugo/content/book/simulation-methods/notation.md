---
title: "Notation and Conventions"
matter: front
unnumbered: true
weight: 20
label: "ch:notation"
---

{{< newthought "Three mathematical traditions meet in this book" />}} — finite calculus,{{< cite "graham1994" >}} matrix functions and Riordan arrays,{{< cite "brugnano2016,higham2008,barry2016" >}} and symbolic combinatorics via algebraic types.{{< cite "burge1975,flajolet2009" >}} We keep the original notation of Massimo Nocentini's `simulation-methods` notebooks{{< cite "nocentini2018" >}} while standardizing indexing ($0$-based for Riordan arrays and power series, $1$-based for eigenvalue indices and Wolfram `Part` access) and distinguishing ordinary from exponential and non-commutative objects unambiguously.

## Finite Differences and Matrix Functions (Chapters 1–3) {#sec:notation-part1}

| Symbol | Meaning |
|---|---|
| $I, E, \Delta, \Delta^{-1}$ | identity, forward shift $E f(x)=f(x+1)$, forward difference $\Delta = E - I$, and anti-difference |
| $(x)_n, (x)_{-n}$ | falling factorial $x(x-1)\cdots(x-n+1)$ and reciprocal $(x)_{-n} = 1/(x+n)_n$ |
| $\left\{n \atop k\right\}, s(n,k)$ | Stirling numbers of the second kind and signed Stirling numbers of the first kind |
| $\sigma(A) = \{(\lambda_i, m_i)\}$ | spectrum of $A$ with distinct eigenvalues $\lambda_i$ and algebraic multiplicities $m_i$ |
| $\Phi_{i,j}(z)$ | osculatory Hermite component polynomial satisfying $\partial^{(r-1)}\Phi_{i,j}(\lambda_\ell)=\delta_{\ell,i}\delta_{r,j}$ |
| $Z^{[A]}_{i,j} = \Phi_{i,j}(A)$ | $j$-th component matrix associated with eigenvalue $\lambda_i$ of $A$ |
| $g_m(z) = f_m(z)$ | degree-$(m-1)$ Hermite interpolating polynomial of $f$ on $\sigma(A)$ |
| $\mathcal{R}(d,h), \mathcal{R}_{\text{exp}}(d,h)$ | ordinary and exponential Riordan arrays with $[t^n]d(t)h(t)^k$ and $\frac{n!}{k!}[t^n]d(t)h(t)^k$ |
| $A(t), Z(t)$ | generating functions of the $A$-sequence and $Z$-sequence of an ordinary Riordan array |
| $P_M, P_M^{\text{exp}}$ | ordinary production matrix $M^{-1}UM$ and exponential production matrix of $M$ |
| $\bar{h}(t)$ | compositional inverse of a delta series $h(t)$ ($\bar{h}(h(t)) = t$) |

## Riordan Matrix Functions and Jordan Canonical Forms (Chapters 4–7) {#sec:notation-part2}

| Symbol | Meaning |
|---|---|
| $M_{\text{expt}}, M_{\text{ord}}$ | coefficient matrices linking monomials $\mathbf{z}_{\text{expt}}$ or $\mathbf{z}_{\text{ord}}$ to $\boldsymbol{\Phi}(z)$ |
| $D_f, DE$ | diagonal derivative matrix $\operatorname{diag}(f^{(k)}(\lambda_1))$ and product $DE = D_f M_{\text{expt}}$ |
| $\mathcal{P}_m, \mathcal{C}_m, \mathcal{S}_m$ | $m\times m$ Pascal, Catalan, and shifted Stirling II ($\left\{n+1\atop k+1\right\}$) Riordan arrays |
| $\mathcal{S}_{\text{pure}}$ | $m\times m$ pure Stirling II matrix $\bigl[\left\{n\atop k\right\}\bigr] = [1]\oplus\mathcal{S}_{m-1}$ |
| $\mathcal{H}_m, \mathcal{H}_m^{(2)}$ | nilpotent subdiagonal generator matrix and its aerated (offset-$2$) counterpart |
| $T_n(\alpha), B_n, H_n$ | Touchard polynomials $\sum_k \left\{n\atop k\right\}\alpha^k$, Bell numbers $T_n(1)$, harmonic numbers $\sum_{j=1}^n 1/j$ |
| $I_{\text{exp}}$ | factorial diagonal matrix $\operatorname{diag}(0!, 1!, \dots, (m-1)!)$ |
| $J = \lambda_1 I + N$ | lower-triangular Jordan block with $1$s on the first subdiagonal |
| $\boldsymbol{x}_{i,j}, X_A$ | $M$-space Jordan chain vectors and generalized eigenvector matrix satisfying $AX_A = X_A J$ |

## Set-Based Type Systems and Generating Functions (Chapters 8–11) {#sec:notation-part3}

| Symbol | Meaning |
|---|---|
| $\Gamma, [\![ a ]\!]$ | type grammar term and its denotational generating-function semantics |
| $\textbf{unit}, \textbf{tyvar}\,\alpha, a_z$ | empty unit type ($1$), type variable ($\alpha$), and subscript counting marker ($a \times z$) |
| $a \cup b, a \times b, \textbf{rec}\,\gamma.\,a$ | disjoint union ($+$), Cartesian/Cauchy product ($\cdot$), and algebraic recursion |
| $\textbf{truth}, \textbf{falsehood}, \textbf{boolean}$ | logical types with markers $w_1$, $w_0$, and $w_0 + w_1$ |
| $\textbf{maybe}\,a$ | optional occupancy type $\sqcup \cup a$ with empty-cell marker $\sqcup$ |
| $u_i, o_i, \bullet, \circ$ | commuting objects, non-commuting objects, indistinguishable unlike-box and like-box markers |
| $\mathcal{L}, \mathcal{L}_+, \mathcal{B}, \mathcal{B}_+$ | lists, non-empty lists, binary trees, and non-empty binary trees |
| $2^a, \sim a, (-2)^a$ | labelled powerset/set ($e^{[\![ a ]\!]}$), cycle ($\ln[\![ a ]\!]$), and derangement ($e^{-[\![ a ]\!]}/(1-[\![ a ]\!])$) |
| $[z^n]F(z), \varepsilon = e^{2\pi i/3}$ | coefficient-extraction operator and primitive cube root of unity for multisection |

## The Wolfram Language Checks {#sec:notation-wolfram}

Every code block is a single one-line Wolfram Language expression evaluated through `wolfram-ws-bridge` via `await show\`...\`` (or `const name = await show\`...\`` so later blocks can splice `${name}`). Immediately after each block, a KaTeX display writes `LHS = RHS`, where the left-hand side states the exact mathematical object or identity being evaluated and the right-hand side reproduces the Wolfram kernel's `TeXForm` verbatim (broken across aligned lines with `\\ &\qquad` only when needed for page width). All operators are pure functions (`Function[...]`) with zero `Global` side effects, and every chapter is verified automatically by `tools/wolfram-book/check.mjs`.
