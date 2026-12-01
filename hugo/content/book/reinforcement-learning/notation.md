---
title: "Notation and Conventions"
matter: front
unnumbered: true
weight: 20
label: "ch:notation"
---

{{< newthought "The notation is Sutton and Barto’s" />}} throughout, so that a reader can move between this companion and the original without translation.{{< cite "sutton2018" >}} Capital letters are random variables and lower-case letters their values or scalar functions; vectors are bold lower case, even when random, and matrices bold capitals. The symbol $\doteq$ marks an equality that holds by definition, and $\leftarrow$ an assignment inside an algorithm.

## General Symbols {#sec:notation-general}

| Symbol | Meaning |
|---|---|
| $\Pr\{X = x\}$ | probability that the random variable $X$ takes the value $x$ |
| $X \sim p$ | $X$ is drawn from the distribution $p$, $p(x) \doteq \Pr\{X = x\}$ |
| $\mathbb{E}[X]$, $\mathbb{E}_\pi[X]$ | expectation; the subscript names the policy that generates the data |
| $\operatorname{argmax}_a f(a)$ | a value of $a$ at which $f$ is maximal (ties broken arbitrarily) |
| $\mathbb{1}_{\text{predicate}}$ | indicator: $1$ if the predicate is true, else $0$ |
| $\varepsilon$ | probability of a random action in an $\varepsilon$-greedy policy |
| $\alpha, \beta$ | step-size parameters |
| $\gamma$ | discount rate, $0 \le \gamma \le 1$ |
| $\lambda$ | decay rate of eligibility traces |

## Bandits {#sec:notation-bandits}

| Symbol | Meaning |
|---|---|
| $k$ | number of actions (arms) |
| $q_*(a)$ | true value (expected reward) of action $a$ |
| $Q_t(a)$ | estimate at time $t$ of $q_*(a)$ |
| $N_t(a)$ | number of times $a$ was selected before time $t$ |
| $H_t(a)$ | learned preference for $a$ at time $t$ |
| $\pi_t(a)$ | probability of selecting $a$ at time $t$ |
| $\bar R_t$ | running estimate of the expected reward |

## Markov Decision Processes {#sec:notation-mdp}

| Symbol | Meaning |
|---|---|
| $s, s'$; $a$; $r$ | states; an action; a reward |
| $\mathcal{S}$, $\mathcal{S}^+$ | nonterminal states; all states including the terminal one |
| $\mathcal{A}(s)$, $\mathcal{R}$ | actions available in $s$; the finite set of possible rewards |
| $S_t, A_t, R_t$ | state, action and reward at time $t$ ($R_{t+1}$ follows $A_t$) |
| $T$ | final time step of an episode |
| $p(s', r \mid s, a)$ | probability of moving to $s'$ with reward $r$ after taking $a$ in $s$ |
| $p(s' \mid s, a)$, $r(s, a)$ | state-transition probability; expected reward |
| $\pi(a \mid s)$, $\pi(s)$ | stochastic policy; action of a deterministic policy |
| $G_t$ | return following time $t$ |
| $G_{t:t+n}$ | $n$-step return (bootstrapped from step $t+n$) |
| $G_t^\lambda$ | $\lambda$-return |
| $v_\pi(s)$, $q_\pi(s, a)$ | state and action values under $\pi$ |
| $v_*(s)$, $q_*(s, a)$ | optimal state and action values |
| $V, V_t$; $Q, Q_t$ | tabular estimates of state and action values |
| $\delta_t$ | temporal-difference error at time $t$ |
| $\rho_{t:h}$ | importance-sampling ratio from time $t$ through $h$ |
| $b(a \mid s)$ | behavior policy, when learning about a target policy $\pi$ |
| $r(\pi)$ | average reward of $\pi$ |
| $\mu(s)$ | on-policy distribution over states |
| $\eta(s)$ | expected number of visits to $s$ per episode |

## Function Approximation {#sec:notation-fa}

| Symbol | Meaning |
|---|---|
| $\mathbf{w}$, $d$ | weight vector of a value function and its dimension |
| $\hat v(s, \mathbf{w})$, $\hat q(s, a, \mathbf{w})$ | approximate state and action values |
| $\mathbf{x}(s)$, $\mathbf{x}_t$ | feature vector of $s$; shorthand for $\mathbf{x}(S_t)$ |
| $\mathbf{w}^\top\mathbf{x}$ | inner product |
| $\mathbf{z}_t$ | eligibility trace vector |
| $\boldsymbol{\theta}$, $d'$ | policy parameter vector and its dimension |
| $\pi(a \mid s, \boldsymbol{\theta})$, $J(\boldsymbol{\theta})$ | parameterized policy; its performance |
| $\mathbf{P}$, $\mathbf{D}$, $\mathbf{X}$ | transition matrix under $\pi$; $\operatorname{diag}(\mu)$; matrix whose rows are the $\mathbf{x}(s)^\top$ |
| $\mathbf{A}$, $\mathbf{b}$, $\mathbf{w}_{\mathrm{TD}}$ | $\mathbb{E}[\mathbf{x}_t(\mathbf{x}_t - \gamma\mathbf{x}_{t+1})^\top]$, $\mathbb{E}[R_{t+1}\mathbf{x}_t]$, and the TD fixed point $\mathbf{A}^{-1}\mathbf{b}$ |
| $T_\pi$, $T_*$ | Bellman operator of $\pi$ and Bellman optimality operator ($\mathbf{B}_\pi$ in the off-policy chapters, as in the original) |
| $\Pi$ | projection onto representable value functions |
| $\lVert v \rVert_\mu^2$ | $\sum_s \mu(s) v(s)^2$ |
| $\overline{\mathrm{VE}}$, $\overline{\mathrm{BE}}$, $\overline{\mathrm{PBE}}$, $\overline{\mathrm{TDE}}$ | mean squared value, Bellman, projected Bellman and TD errors |

## Conventions of This Companion {#sec:notation-companion}

Numbered **algorithms** are written as compact pseudo-code: parameters, initialization, then the loop; they correspond to the boxed algorithms of the original. **Theorems** are stated with the hypotheses they need and proved, or their proof is sketched with a reference. A sidenote that begins with **Beyond Sutton and Barto (2018)** introduces material that is not in the book: later results, or classic results it leaves out, always with the primary source.

The **Wolfram Language checks** are code blocks in the JavaScript mode of `wolfram-ws-bridge`, one expression per block, like the cells of a notebook. The block is the input: `` show`…` `` sends one line of Wolfram Language text to the kernel, `const name = …` keeps the result for later blocks, and `${name}` inserts the value of an earlier step. Right below the block is the output, exactly as the kernel typeset it, after a left-hand side in the notation of the text that says what it is; a function definition comes back as $x \mapsto \dots$, and a long output is broken over lines. The margin note beside each block says what the expression means. No check assigns a Wolfram symbol: values live in JavaScript constants and functions are pure `Function`s, so each chapter’s checks are self-contained and run in order.
