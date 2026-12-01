---
title: "Notation and Conventions"
matter: front
unnumbered: true
weight: 20
label: "ch:notation"
---

{{< newthought "The notation follows the source" />}} where it is standard, with a few changes for consistency across chapters.{{< cite "mannor2025" >}} Value functions and rewards are column vectors indexed by states, and matrices are bold capitals. Distributions are row vectors, as in $\mu\mathbf{P} = \mu$, except in the linear programs of {{< xref "ch:lp" "full" >}}, where they are column vectors like the other variables and are transposed explicitly, as in $\mu^\top V$. Inequalities between vectors hold componentwise, $\lVert v \rVert_\infty = \max_s\lvert v(s)\rvert$ is the max norm (written $\lVert v \rVert$ when no other norm is in sight), and $\mathbb{1}[\cdot]$ is an indicator.

## Decision Processes {#sec:notation-mdp}

| Symbol | Meaning |
|---|---|
| $\mathcal{S}$, $\mathcal{A}$, $\mathcal{A}(s)$ | states; actions; actions available in $s$ |
| $s_t, a_t, r_t$ | state, action and reward at time $t$ |
| $f_t(s, a)$ | next state of a deterministic system |
| $p(s' \mid s, a)$, $r(s, a)$ | transition probability; expected reward |
| $T$, $\gamma$, $\tau$ | horizon; discount factor; termination time |
| $\pi(a \mid s)$, $\pi(s)$ | stochastic policy; action of a deterministic policy |
| $\Pi_{\mathrm{H}}, \Pi_{\mathrm{M}}, \Pi_{\mathrm{S}}$ | history-dependent, Markov and stationary deterministic policies (with $\mathrm{S}$ appended: stochastic) |
| $\mathbf{P}_\pi$, $r_\pi$ | transition matrix and expected reward vector of a stationary policy |
| $V^\pi$, $V^*$; $Q^\pi$, $Q^*$ | value and optimal value; action values |
| $A^\pi(s, a)$ | advantage $Q^\pi(s, a) - V^\pi(s)$ |
| $T^\pi$, $T^*$ | Bellman operators of a policy and of optimality |
| $\rho^\pi_t(s, a)$, $x^\pi(s, a)$, $d^\pi(s)$ | occupancy measures: at time $t$, discounted, and visitation frequencies |
| $p_0$, $\mu$ | initial distribution ($p_0$ for Markov chains and finite horizons; $\mu$ also for state weights in the linear programs) |

## Markov Chains {#sec:notation-mc}

| Symbol | Meaning |
|---|---|
| $\mathbf{P} = (p_{ij})$, $p^{(m)}_{ij}$ | transition matrix; $m$-step transition probabilities |
| $T_i$, $\Pr_i$, $\mathbb{E}_i$ | return time to $i$; probability and expectation from $X_0 = i$ |
| $\mu$ | stationary distribution |
| $\lVert\cdot\rVert_{\mathrm{TV}}$, $\delta(\mathbf{A})$ | total-variation distance; Dobrushin coefficient |
| $d(t)$, $t_{\mathrm{mix}}$ | distance to stationarity after $t$ steps; mixing time |

## Learning and Approximation {#sec:notation-learning}

| Symbol | Meaning |
|---|---|
| $\hat r, \hat p, \hat V, \hat Q$ | estimates |
| $\alpha_t$ | step size |
| $\Delta_t$ | temporal difference $r_t + \gamma\hat V(s_{t+1}) - \hat V(s_t)$ |
| $e_t(s)$, $\lambda$ | eligibility trace; trace-decay parameter |
| $\phi(s)$, $\boldsymbol{\Phi}$, $w$ | feature vector; feature matrix; weights |
| $\xi$, $\boldsymbol{\Xi}$, $\Pi_\xi$ | state distribution; its diagonal matrix; weighted projection |
| $\theta$, $J(\theta)$ | policy parameters; their objective |

## Bandits {#sec:notation-bandits}

| Symbol | Meaning |
|---|---|
| $k$, $\mu_i$, $\mu^*$ | number of arms; mean reward of arm $i$; best mean |
| $\Delta_i$ | gap $\mu^* - \mu_i$ |
| $n_t(i)$, $\hat\mu_t(i)$ | pulls of arm $i$ up to round $t$; their average |
| $R_T$ | pseudo-regret after $T$ rounds |
| $\mathrm{kl}(p, q)$ | Kullback–Leibler divergence of two Bernoulli distributions |

## The Wolfram Language Checks {#sec:notation-wolfram}

Each code block is one Wolfram Language expression, sent to the kernel through `wolfram-ws-bridge` and written as a JavaScript template literal: `${name}` splices the result of an earlier block, so that a function defined once — a Bellman operator, a backward pass, an exploration step — can be applied in later blocks. The display after a block is the kernel's TeX output, verbatim; a label on its left names the object, and long outputs are broken over lines. Functions are written as pure functions, `Function[{x, y}, ...]`, and nothing is assigned to global symbols, so every block can be read, and rerun, on its own terms. Subscripted symbols such as $c_t(i, j)$ or $\theta_{s,a}$ are symbolic parameters; exact rationals are kept exact; decimals appear only where a computation is numerical by nature.
