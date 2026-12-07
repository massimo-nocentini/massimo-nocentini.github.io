---
title: "Notation and Conventions"
matter: front
unnumbered: true
weight: 20
label: "ch:notation"
---

{{< newthought "Bellman's notation shifts slightly across chapters" />}} to suit each domain — scalar resources $x, y$ in allocation and gold-mining, abstract state vectors $p$ and decisions $q$ in the general theory, stock levels $x, y$ and demand density $\phi(s)$ in inventory, capacity–stockpile vectors $x(t)$ and rates $z(t)$ in bottlenecks, and dual multipliers $w(t)$ in continuous linear programming. We preserve Bellman's symbols so the reader can cross-reference the 1957 text directly, while tightening ambiguities (for example, distinguishing the discount factor $\alpha$ or $a$ from resource retention rates, and writing boldface $\mathbf{A}, \mathbf{B}, \mathbf{C}$ for matrices when clarity benefits).{{< cite "bellman1957" >}}

## Allocation, Gold-Mining, and General Structure (Chapters 1–4) {#sec:notation-part1}

| Symbol | Meaning |
|---|---|
| $x, y$ | available resource (Ch. 1) or mine reserves $(x, y)$ (Ch. 2, Ch. 8) |
| $g(y), h(x - y)$ | single-stage returns from the two allocation activities (Ch. 1) |
| $a, b \in (0, 1)$ | fractional resource retention rates after one allocation stage (Ch. 1) |
| $f_N(x), f(x)$ | $N$-stage and infinite-horizon optimal return functions |
| $T(f, y)$ | one-stage Bellman return expression $g(y) + h(x-y) + f(ay + b(x-y))$ |
| $p_1, p_2; r_1, r_2$ | machine survival probabilities and mining fractions in Anaconda ($A$) and Bonanza ($B$) |
| $L$ | switching ray (decision-region boundary) in the $(x, y)$-plane |
| $p \in D$, $q \in S$ | abstract state vector and decision variable (Ch. 3–4) |
| $T_q(p) = T(p, q)$ | deterministic state transformation under decision $q$ |
| $dG_q(p, z)$ | stochastic transition distribution from state $p$ under decision $q$ |
| $S_1, S_2$ | one-stage functional operators in Bellman's fundamental inequality (Ch. 4) |

## Inventory, Bottlenecks, and Continuous Stochastic Control (Chapters 5–8) {#sec:notation-part2}

| Symbol | Meaning |
|---|---|
| $\phi(s)$ | probability density of one-period demand $s \ge 0$ (Ch. 5) |
| $k(z), p(z)$ | initial ordering cost and shortage penalty cost; linear constants $k, p$ |
| $a \in (0, 1)$ | per-period cost discount factor in the inventory equation (Ch. 5) |
| $\bar x, x_n$ | infinite-horizon and $n$-stage optimal constant stock levels (base-stock levels) |
| $x(t), z(t)$ | stockpile/capacity state vector and allocation-rate control vector (Ch. 6–7) |
| $c = x(0)$, $T$ | initial state vector and planning horizon |
| $w(t), l_i(t)$ | dual multiplier vector and complementary-slackness residuals in continuous LP (Ch. 6–7) |
| $\delta(t - t_0)$ | Dirac impulse measure representing instantaneous stockpile conversion (Ch. 7) |
| $q_i, r_i$ | continuous hazard rates and depletion rates in continuous gold-mining (Ch. 8) |
| $\phi_i(t)$ | relaxed-control time-sharing proportions ($\phi_i \ge 0$, $\sum_i \phi_i = 1$) |
| $K_i(t), C_i, D$ | variational switching functions, switching lines, and three-choice discriminant (Ch. 8) |

## Calculus of Variations, Games, and Markovian Systems (Chapters 9–11) {#sec:notation-part3}

| Symbol | Meaning |
|---|---|
| $J(y) = \int_0^T F(x, y)\,dt$ | variational objective with dynamics $\dot x = G(x, y)$, $x(0) = c$ |
| $f(c, T)$ | optimal value as a function of initial state $c$ and remaining horizon $T$ |
| $v = y(0) = v(c, T)$ | optimal initial (feedback) control; $P = -F_v/G_v$, $Q = F - G F_v/G_v$ |
| $\mathbf{M}_A = (a_{ij}), \mathbf{M}_B = (b_{ij})$ | payoff matrices of players $A$ and $B$ in a matrix game (Ch. 10) |
| $p, q$; $G(u), G'(v)$ | discrete mixed-strategy vectors and continuous strategy distributions |
| $\operatorname{val}(\mathbf{M})$ | minimax value $\max_p \min_q p^\top \mathbf{M} q = \min_q \max_p p^\top \mathbf{M} q$ |
| $\mathbf{A}(q)$, $\rho(\mathbf{A}(q))$ | controlled positive matrix and its Perron–Frobenius spectral radius (Ch. 11) |
| $\lambda, y$ | nonlinear Perron–Frobenius eigenvalue and positive eigenvector $\lambda y = \max_q \mathbf{A}(q) y$ |

## The Wolfram Language Checks {#sec:notation-wolfram}

Each code block is one Wolfram Language expression, sent to the kernel through `wolfram-ws-bridge` and written as a JavaScript template literal: `${name}` splices the result of an earlier block, so that a Bellman operator, recurrence, dual multiplier, or payoff matrix built once can be composed and verified symbolically in later blocks. The display after each block contains the kernel's TeX output verbatim, optionally prefixed with a mathematical label and broken across lines inside `aligned`. Every helper is a pure function, `Function[{x, y}, ...]`, and no values are assigned to `Global` symbols, so every chapter is self-contained and verified automatically by `tools/wolfram-book/check.mjs`. Subscripted symbols denote exact symbolic parameters; rational numbers stay exact; floating-point numbers appear only where a root or numerical simulation is intrinsically non-algebraic.
