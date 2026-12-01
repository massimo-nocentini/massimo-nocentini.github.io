---
title: "Markov Decision Processes"
linkTitle: "Markov Decision Processes"
weight: 40
label: "ch:fh"
---

{{< newthought "Put a deterministic decision process under a die," />}} and decisions must be made without knowing where they lead. A **Markov decision process** (MDP) adds exactly this to the model of {{< xref "ch:ddp" "full" >}}: the next state is drawn from a distribution that depends only on the current state and action.{{< cite "mannor2025,puterman1994" >}} This chapter sets up the model and its performance criteria, shows that the stochastic shortest-path criterion contains the finite-horizon and discounted ones, and proves the finite-horizon dynamic programming theorem in full. The proof needs one new idea compared with the deterministic case: the maximization must now range over *closed-loop* policies, which react to the states actually reached, since no fixed sequence of actions can do as well.

## The Model {#sec:fh-model}

A **Markov decision process**{{< index "Markov decision process" >}} consists of finite state sets $\mathcal{S}_t \subseteq \mathcal{S}$, finite nonempty action sets $\mathcal{A}_t(s) \subseteq \mathcal{A}$, **transition probabilities** $p_t(s' \mid s, a)$ — a distribution over $\mathcal{S}_{t+1}$ for each $s \in \mathcal{S}_t$, $a \in \mathcal{A}_t(s)$ — and rewards $r_t(s, a)$. Implicit in the notation is the **controlled Markov property**,

$$
\Pr(s_{t+1} = s' \mid s_0, a_0, \dots, s_t, a_t) = p_t(s' \mid s_t, a_t).
$$

The model is **stationary** if $p_t$, $r_t$, $\mathcal{S}_t$ and $\mathcal{A}_t$ do not depend on $t$. Equivalently, $s_{t+1} = f_t(s_t, a_t, w_t)$ with noise variables $w_t$ that are mutually independent and each independent of $s_0$ and of the policy's randomization; this form is convenient for continuous states, and with $w_t$ constant it is the deterministic system of {{< xref "ch:ddp" "full" >}}. The policy classes are those of {{< xref "sec:ddp-policies" "full" >}}. A policy $\pi \in \Pi_{\mathrm{HS}}$ and an initial distribution $p_0$ induce a probability on histories,

$$
\Pr\nolimits^{\pi, p_0}(s_0, a_0, \dots, a_{T-1}, s_T) = p_0(s_0)\prod_{t=0}^{T-1}\pi_t(a_t \mid h_t)\,p_t(s_{t+1} \mid s_t, a_t), \label{eq:fh-trajectory}
$$

by the chain rule and the controlled Markov property, and hence a stochastic process $(s_t, a_t)_{t \ge 0}$ with expectation $\mathbb{E}^{\pi, p_0}$; we write $\mathbb{E}^{\pi}_s$ when $s_0 = s$. Under a Markov policy the states alone form a Markov chain, with transition matrix

$$
\mathbf{P}_{\pi_t}(s, s') = \sum_a \pi_t(a \mid s)\,p_t(s' \mid s, a), \label{eq:fh-induced-chain}
$$

which is stationary when both the model and the policy are. This is the bridge to {{< xref "ch:mc" "full" >}}. We assume throughout that the state is observed before the action is chosen; when it is not, the problem is a partially observed MDP, which is outside our scope.

## Performance Criteria {#sec:fh-criteria}

The **finite-horizon return** with horizon $T$ is

$$
V^\pi(s) = \mathbb{E}^\pi_s\Bigl[\sum_{t=0}^{T-1} r_t(s_t, a_t) + r_T(s_T)\Bigr], \label{eq:fh-return}
$$

with $\lvert r_t \rvert, \lvert r_T \rvert \le R_{\max}$. Two generalizations reduce to it. A reward $\tilde r_t(s, a, s')$ that depends on the next state can be replaced by its mean $r_t(s, a) = \sum_{s'} p_t(s' \mid s, a)\tilde r_t(s, a, s')$, and a *random* reward by its conditional mean, without changing any expected return. More strikingly, an MDP with random rewards taking finitely many values can be converted into one with deterministic rewards and the same distribution of reward sequences, by recording the last reward in the state: the reward sequence is shifted by one step, over horizon $T + 1$ with an initial zero reward, for policies that ignore the recorded coordinate. Stochasticity in rewards adds nothing essential; the difficulty of MDPs lies in the transitions.

For stationary models with no natural end, three criteria are standard:

- the **discounted return** $V^\pi_\gamma(s) = \mathbb{E}^\pi_s\bigl[\sum_{t \ge 0}\gamma^t r(s_t, a_t)\bigr]$ with $0 < \gamma < 1$, the subject of {{< xref "ch:disc" "full" >}};
- the **average return** $V^\pi_{\mathrm{avg}}(s) = \liminf_{T \to \infty}\mathbb{E}^\pi_s\bigl[\frac1T\sum_{t<T} r(s_t, a_t)\bigr]$, whose theory rests on the Markov chains of {{< xref "ch:mc" "full" >}};
- the **stochastic shortest-path** (or **episodic**) return $V^\pi_{\mathrm{ssp}}(s) = \mathbb{E}^\pi_s\bigl[\sum_{t<\tau} r(s_t, a_t) + r_G(s_\tau)\bigr]$, where $\tau$ is the first time a goal state is reached; the goal states are absorbing and pay nothing after arrival, so the return is $\sum_{t \ge 0}\mathbb{E}^\pi_s[r(s_t, a_t)]$ whenever this is well defined. It is the subject of {{< xref "ch:epi" "full" >}}.

The stochastic shortest path contains both the finite-horizon and the discounted criteria. A finite horizon $T$ becomes a goal by layering: the states are pairs $(s, t)$ with $t = 0, \dots, T$, the transitions go from layer $t$ to layer $t + 1$, and the goal is layer $T$, with reward $r_T(s)$ on arrival at $(s, T)$. Discounting becomes a goal by **killing**:{{< index "discount as termination" >}} add an absorbing goal state $g$ with reward $0$, and from every state and action move to $g$ with probability $1 - \gamma$ and follow $p$ otherwise, $p'(s' \mid s, a) = \gamma\,p(s' \mid s, a)$. The killing is independent of everything else, so the process survives to time $t$ with probability $\gamma^t$, and conditioned on survival it behaves like the original one; hence the expected total reward before absorption is $\sum_t \gamma^t\,\mathbb{E}^\pi_s[r(s_t, a_t)]$, the discounted return. The discount factor is thus the probability that the world goes on for one more step.

Other criteria are not sums of expected rewards. The **entropic** or exponential-utility criterion $\frac1\lambda\log\mathbb{E}^\pi_s\bigl[e^{\lambda\sum_t R_t}\bigr]$ penalizes ($\lambda < 0$) or rewards ($\lambda > 0$) variability: to first order in $\lambda$ it is the mean plus $\tfrac{\lambda}{2}$ times the variance of the return. For $\lambda \ne 0$ and deterministic rewards (replacing a random reward by its mean does not preserve this criterion) it still has a dynamic programming recursion, $V_T = r_T$ and $V_t(s) = \max_a\bigl[r_t(s, a) + \frac1\lambda\log\sum_{s'} p_t(s' \mid s, a)\,e^{\lambda V_{t+1}(s')}\bigr]$, because the exponential turns sums into products.

## Markov Policies Suffice {#sec:fh-markov}

Every criterion above except the entropic one is built from the expectations $\mathbb{E}^\pi[r_t(s_t, a_t)]$ (weighted by $\gamma^t$, averaged, or summed, with terminal terms depending on the state alone), so it depends on $\pi$ only through the **occupancy measures** $\rho^\pi_t(s, a) = \Pr^{\pi, p_0}(s_t = s, a_t = a)$. The proof of {{< xref "thm:ddp-markov" "full" >}} used the dynamics only through $\Pr(s_{t+1} = s \mid s_t, a_t)$, so it applies verbatim:

{{< proposition note="Markov Policies Suffice" label="prop:fh-markov" >}}
For every initial distribution and every $\pi \in \Pi_{\mathrm{HS}}$ there is $\pi' \in \Pi_{\mathrm{MS}}$ with $\rho^{\pi'}_t = \rho^\pi_t$ for all $t$; in particular $\pi$ and $\pi'$ have the same finite-horizon, discounted, average and stochastic shortest-path returns (with absorbing goals), for every reward function.
{{< /proposition >}}

Randomization does not help either, as the next section will show by constructing an optimal policy that is deterministic and Markov; but here the contrast with the entropic criterion is instructive. A nonlinear functional of the return distribution cannot be computed from the marginals $\rho_t$, and for some risk measures — the conditional value at risk, for instance — the optimal policy must remember the reward accumulated so far.{{< cite "bauerle2011" >}}

## Finite-Horizon Dynamic Programming {#sec:fh-dp}

The **value function** of a Markov policy $\pi \in \Pi_{\mathrm{MS}}$, or of a tail policy $(\pi_t, \dots, \pi_{T-1})$ started at time $t$, is the expected reward-to-go,

$$
V^\pi_t(s) = \mathbb{E}^\pi\Bigl[\sum_{k=t}^{T-1} r_k(s_k, a_k) + r_T(s_T) \Bigm| s_t = s\Bigr],
$$

so that $V^\pi_0 = V^\pi$. For a Markov policy it obeys a backward recursion.

{{< lemma note="Policy Evaluation" label="lem:fh-evaluation" >}}
For $\pi \in \Pi_{\mathrm{MS}}$, $V^\pi_T = r_T$ and, for $t = T - 1, \dots, 0$,

$$
V^\pi_t(s) = \sum_a \pi_t(a \mid s)\Bigl[r_t(s, a) + \sum_{s'} p_t(s' \mid s, a)\,V^\pi_{t+1}(s')\Bigr]. \label{eq:fh-evaluation}
$$
{{< /lemma >}}

{{< proof >}}
Split the reward-to-go into the immediate reward and the rest, and condition the rest on $(s_t, a_t, s_{t+1})$. By the Markov property of the controlled chain and of the policy, given $s_{t+1} = s'$ the future does not depend on $s_t$ or $a_t$, so the conditional expectation of the rest is $V^\pi_{t+1}(s')$. Averaging over $a_t \sim \pi_t(\cdot \mid s)$ and $s_{t+1} \sim p_t(\cdot \mid s, a_t)$ gives {{< eqref "eq:fh-evaluation" >}}.
{{< /proof >}}

The **optimal value function** is $V^*_t(s) = \sup V^{\pi}_t(s)$, the supremum over all *tail policies* $\pi = (\pi_t, \dots, \pi_{T-1})$ that may depend on the history from time $t$ on and may randomize.

{{< theorem note="Finite-Horizon Dynamic Programming" label="thm:fh-dp" >}}
Define $V_T = r_T$ and, for $t = T - 1, \dots, 0$,

$$
V_t(s) = \max_{a \in \mathcal{A}_t(s)} Q_t(s, a), \qquad Q_t(s, a) = r_t(s, a) + \sum_{s'} p_t(s' \mid s, a)\,V_{t+1}(s'). \label{eq:fh-bellman}
$$

Then $V_t = V^*_t$ for all $t$, and every deterministic Markov policy with $\pi^*_t(s) \in \operatorname{argmax}_a Q_t(s, a)$ is optimal: $V^{\pi^*}_t = V^*_t$ for all $t$, simultaneously for every initial state.
{{< /theorem >}}

{{< proof >}}
*$V^{\pi^*}_t = V_t$.* By {{< xref "lem:fh-evaluation" "full" >}} with a deterministic $\pi^*$, $V^{\pi^*}_t(s) = r_t(s, \pi^*_t(s)) + \sum_{s'}p_t(s' \mid s, \pi^*_t(s))V^{\pi^*}_{t+1}(s')$. If $V^{\pi^*}_{t+1} = V_{t+1}$, the right side is $Q_t(s, \pi^*_t(s)) = \max_a Q_t(s, a) = V_t(s)$; backward induction from $V^{\pi^*}_T = r_T = V_T$ gives equality at every $t$. In particular $V^*_t \ge V_t$.

*$V^\pi_t \le V_t$ for every tail policy $\pi$.* Backward induction on $t$; at $t = T$ both sides are $r_T$. Fix $s$ and a general tail policy $\pi$ from time $t$. It chooses $a_t$ with some probability $\pi_t(a \mid s)$, and after observing $(s, a, s')$ it continues with a tail policy from time $t + 1$, call it $\pi^{s,a,s'}$, which may depend on what happened at time $t$. Conditioning as in the lemma,

$$
V^\pi_t(s) = \sum_a \pi_t(a \mid s)\Bigl[r_t(s, a) + \sum_{s'} p_t(s' \mid s, a)\,V^{\pi^{s,a,s'}}_{t+1}(s')\Bigr]
\le \sum_a \pi_t(a \mid s)\,Q_t(s, a) \le V_t(s),
$$

using the induction hypothesis $V^{\pi^{s,a,s'}}_{t+1} \le V_{t+1}$, then that an average is at most a maximum. Hence $V^*_t \le V_t$.
{{< /proof >}}

{{< thm kind="algorithm" note="Finite-Horizon Dynamic Programming (Backward Induction)" label="alg:fh-dp" >}}
**Input:** a finite MDP $(p_t, r_t)$ with horizon $T$ and terminal reward $r_T$.

1. $V_T(s) \leftarrow r_T(s)$ for all $s \in \mathcal{S}_T$.
2. For $t = T - 1, \dots, 0$ and every $s \in \mathcal{S}_t$:
   $Q_t(s, a) \leftarrow r_t(s, a) + \sum_{s'} p_t(s' \mid s, a)\,V_{t+1}(s')$ for $a \in \mathcal{A}_t(s)$;
   $V_t(s) \leftarrow \max_a Q_t(s, a)$; $\pi^*_t(s) \leftarrow$ a maximizing action.
3. Return $V_0, \dots, V_T$ and $\pi^*$.
{{< /thm >}}

The work is $O(T\,\lvert\mathcal{S}\rvert^2\lvert\mathcal{A}\rvert)$, one expectation over next states for each time, state and action. The function $Q_t$, the **state–action value function**{{< index "Q-function" >}} or Q-function, is the expected return of taking $a$ in $s$ at time $t$ and acting optimally afterwards; it is the object that Q-learning will estimate without a model ({{< xref "ch:mf" "full" >}}). Optimal actions are those that maximize it, and $V_t = \max_a Q_t$.

The proof also gives the **principle of optimality** for MDPs: if a policy is optimal from $s_0$, the inequalities in the second part must be equalities along every trajectory of positive probability, so its tail is optimal for the tail problem from every state that it reaches with positive probability. The converse fails: the *prefix* of an optimal policy is not optimal for a shorter horizon. With a long horizon it can pay to forgo an immediate reward and invest in a better state, as the next example shows.

### In Wolfram Language {#sec:fh-wl}

{{< example note="Machine Maintenance" label="ex:fh-machine" >}}
A machine is *good* (state 1) or *worn* (state 2). Running a good machine earns $2$ and wears it out with probability $p$; running a worn machine earns $1$ and it stays worn. Repairing earns nothing and leaves the machine good. Repairing a worn machine sacrifices this period's reward for higher rewards later — when there is enough time left to collect them. The terminal reward is $r_T \equiv 0$.
{{< /example >}}

{{< marginnote >}}The transition matrices of the two actions, run ($a = 1$) and repair ($a = 2$): row $s$ of matrix $a$ is $p(\cdot \mid s, a)$.{{< /marginnote >}}

```js
const mP = await show`{{{1 - p, p}, {0, 1}}, {{1, 0}, {1, 0}}}`
```

$$
(\mathbf{P}_{\text{run}}, \mathbf{P}_{\text{repair}}) =
\left\{\left(
\begin{array}{cc}
 1-p & p \\
 0 & 1 \\
\end{array}
\right),\left(
\begin{array}{cc}
 1 & 0 \\
 1 & 0 \\
\end{array}
\right)\right\}
$$

{{< marginnote >}}The rewards $r(s, a)$: rows are states, columns actions.{{< /marginnote >}}

```js
const mR = await show`{{2, 0}, {1, 0}}`
```

$$
r =
\left(
\begin{array}{cc}
 2 & 0 \\
 1 & 0 \\
\end{array}
\right)
$$

{{< marginnote >}}The one-step lookahead $Q(s, a) = r(s, a) + \sum_{s'}p(s' \mid s, a)\,v(s')$ for a value vector $v$.{{< /marginnote >}}

```js
const bellQ = await show`Function[{P, R, v}, Table[R[[s, a]] + P[[a, s]] . v, {s, Length[R]}, {a, Length[First[R]]}]]`
```

$$
\begin{aligned}
Q = {} & \{P,R,v\}\mapsto \text{Table}[R[[s,a]]+P[[a,s]].v,\{s,
\\ &\qquad \text{Length}[R]\},\{a,\text{Length}[\text{First}[R]]\}]
\end{aligned}
$$

{{< marginnote >}}Backward induction, Algorithm {{< xref "alg:fh-dp" >}}: the list $V_T, V_{T-1}, \dots, V_0$ for a stationary model.{{< /marginnote >}}

```js
const fhdp = await show`Function[{P, R, vT, T}, NestList[Function[v, Map[Max, ${bellQ}[P, R, v]]], vT, T]]`
```

$$
\begin{aligned}
\operatorname{dp} = {} & \{P,R,\text{vT},T\}\mapsto \text{NestList}[v\mapsto \text{Max}\text{/@}(\{P,R,
\\ &\qquad v\}\mapsto \text{Table}[R[[s,a]]+P[[a,s]].v,\{s,\text{Length}[R]\},\{a,
\\ &\qquad \text{Length}[\text{First}[R]]\}])(P,R,v),\text{vT},T]
\end{aligned}
$$

{{< marginnote >}}$V_0$ for horizons $T = 5, 4, \dots, 0$, one row per horizon, symbolically in $p$: (value of a good machine, value of a worn one). With $k$ periods to go, a worn machine is worth exactly what a good one is worth with $k - 1$ periods to go, from $k = 2$ on: repairing costs one period.{{< /marginnote >}}

```js
await show`Simplify[Reverse[${fhdp}[${mP}, ${mR}, {0, 0}, 5]], 0 < p < 1]`
```

$$
\begin{pmatrix} V_0^{(T=5)} \\ \vdots \\ V_0^{(T=0)} \end{pmatrix} =
\left(
\begin{array}{cc}
 10-7 p+5 p^2-3 p^3+p^4 & 8-5 p+3 p^2-p^3 \\
 8-5 p+3 p^2-p^3 & 6-3 p+p^2 \\
 6-3 p+p^2 & 4-p \\
 4-p & 2 \\
 2 & 1 \\
 0 & 0 \\
\end{array}
\right)
$$

{{< marginnote >}}For $k = 1, \dots, 6$ periods to go, the advantage $Q(\text{worn}, \text{repair}) - Q(\text{worn}, \text{run})$, factored: $-1$ with one period left, $0$ (a tie) with two, and then $1 - p$, $(1 - p)^2$, $(1 - p)(1 - p + p^2)$, $(1 - p)^2(1 + p^2)$, all positive on $0 < p < 1$. The greedy action (run) is optimal only with one or two periods left, strictly so only in the last.{{< /marginnote >}}

```js
await show`Table[With[{v = Simplify[Last[${fhdp}[${mP}, ${mR}, {0, 0}, k - 1]], 0 < p < 1]}, Factor[${bellQ}[${mP}, ${mR}, v][[2, 2]] - ${bellQ}[${mP}, ${mR}, v][[2, 1]]]], {k, 1, 6}]`
```

$$
\begin{aligned}
\bigl(Q_0^{(T=k)}(2, 2) - Q_0^{(T=k)}(2, 1)\bigr)_{k=1}^{6} = {} & \left\{-1,0,1-p,(-1+p)^2,-\left((-1+p) \left(1-p+p^2\right)\right), \right.
\\ &\qquad \left. (-1+p)^2 \left(1+p^2\right)\right\}
\end{aligned}
$$

{{< marginnote >}}With $p = 1/3$ and $T = 4$: the best of all $2^{2 \cdot 4} = 256$ deterministic Markov policies, each evaluated by {{< eqref "eq:fh-evaluation" >}}, and the value $V_0(\text{good})$ from backward induction. They agree.{{< /marginnote >}}

```js
await show`With[{P = ${mP} /. p -> 1/3, T = 4}, {Max[Map[Function[pol, First[Fold[Function[{v, t}, Table[${mR}[[s, pol[[t, s]]]] + P[[pol[[t, s]], s]] . v, {s, 2}]], {0, 0}, Reverse[Range[T]]]]], Tuples[Tuples[{1, 2}, 2], T]]], First[Last[${fhdp}[P, ${mR}, {0, 0}, T]]]}]`
```

$$
\Bigl(\max_{\pi \in \Pi_{\mathrm{M}}} V^\pi_0(1),\ V_0(1)\Bigr) =
\left\{\frac{179}{27},\frac{179}{27}\right\}
$$

{{< marginnote >}}A *stochastic* Markov policy that runs in state $s$ in period $t$ with probability $x_{t,s}$, evaluated from a good machine with $T = 3$ (periods numbered $1, 2, 3$; $x_{1,2}$ is absent because the machine starts good). The value is a polynomial of degree at most one in each $x_{t,s}$ — multilinear — so its maximum over the box $[0, 1]^6$ is attained at a vertex, a deterministic policy: another proof that randomization does not help.{{< /marginnote >}}

```js
await show`With[{T = 3}, Expand[First[Fold[Function[{v, t}, Table[Sum[If[a == 1, Subscript[x, t, s], 1 - Subscript[x, t, s]] (${mR}[[s, a]] + ${mP}[[a, s]] . v), {a, 2}], {s, 2}]], {0, 0}, Reverse[Range[T]]]]]]`
```

$$
V^{x}_0(1) =
2 x_{1,1}+2 x_{2,1}-2 p x_{1,1} x_{2,1}+p x_{1,1} x_{2,2}+2 x_{3,1}-2 p x_{2,1} x_{3,1}+2 p^2 x_{1,1} x_{2,1} x_{3,1}-2 p x_{1,1} x_{2,2} x_{3,1}+p x_{2,1} x_{3,2}-p^2 x_{1,1} x_{2,1} x_{3,2}+p x_{1,1} x_{2,2} x_{3,2}
$$

{{< marginnote >}}The entropic criterion for a return taking three values $v_i$ with probabilities $q_i$ ($q_3 = 1 - q_1 - q_2$): the coefficient of $\lambda^0$ in $\frac1\lambda\log\sum_i q_i e^{\lambda v_i}$ minus the mean, and the coefficient of $\lambda$ minus half the variance, both vanish: the criterion is mean $+ \tfrac\lambda2$ variance $+ O(\lambda^2)$.{{< /marginnote >}}

```js
await show`With[{q = {Subscript[q, 1], Subscript[q, 2], 1 - Subscript[q, 1] - Subscript[q, 2]}, v = {Subscript[v, 1], Subscript[v, 2], Subscript[v, 3]}}, Simplify[{SeriesCoefficient[Log[q . Exp[\[Lambda] v]]/\[Lambda], {\[Lambda], 0, 0}] - q . v, SeriesCoefficient[Log[q . Exp[\[Lambda] v]]/\[Lambda], {\[Lambda], 0, 1}] - (q . v^2 - (q . v)^2)/2}]]`
```

$$
\text{residuals} =
\{0,0\}
$$

## Beyond the Book {#sec:fh-beyond}

**Distributions instead of expectations.** The expected return discards the shape of the return distribution, which matters for risk and, it turned out, for learning. **Distributional reinforcement learning** replaces the value $V^\pi(s)$ by the whole law of the random return $Z(s)$, which satisfies the distributional Bellman equation $Z(s) \overset{d}{=} r(s, a) + \gamma Z(s')$ with $a \sim \pi(\cdot \mid s)$ and $s' \sim p(\cdot \mid s, a)$. Bellemare, Dabney and Munos showed that the discounted policy-evaluation operator is a $\gamma$-contraction in the supremum Wasserstein metric, and agents that learn the distribution performed markedly better on Atari games even when they acted on its mean alone.{{< cite "bellemare2017,dabney2018" >}} The control operator, which acts greedily on the means, is not a contraction: near ties, a tiny change of the means switches the greedy action and with it the whole distribution. Risk-sensitive objectives such as the conditional value at risk can be optimized by dynamic programming on a state augmented with the accumulated reward, combined with a scalar optimization over the risk threshold.{{< cite "bauerle2011" >}}

## Exercises {#sec:fh-exercises}

{{< thm kind="exercise" label="ex:fh-killing" >}}
In the killing construction of {{< xref "sec:fh-criteria" "full" >}}, compute for a fixed stationary Markov policy the expected number of steps before absorption, from any nongoal state, and show that the expected total reward before absorption equals the discounted value $(\mathbf{I} - \gamma\mathbf{P}_\pi)^{-1}r_\pi$.
{{< /thm >}}

{{< details summary="Solution" >}}
The time of absorption is geometric: at each step the process is killed with probability $1 - \gamma$, independently, so the expected number of steps (counting the first) is $1/(1 - \gamma)$, from every nongoal state. With $r_\pi(s) = \sum_a \pi(a \mid s)r(s, a)$, the value $u$ of the killed chain satisfies the first-step equation $u = r_\pi + \gamma\mathbf{P}_\pi u$, because the next state is $g$ (value $0$) with probability $1 - \gamma$ and distributed as $\mathbf{P}_\pi(s, \cdot)$ otherwise; its unique solution is $(\mathbf{I} - \gamma\mathbf{P}_\pi)^{-1}r_\pi$ (the inverse exists because $\lVert\gamma\mathbf{P}_\pi\rVert_\infty = \gamma < 1$), the discounted value ({{< xref "ch:disc" "full" >}}). The kernel checks the identity on a two-state chain by solving the killed chain's equations with the goal as a third state.

{{< marginnote >}}The killed chain with states $1, 2$ and goal $3$: its expected total reward minus the discounted value $(\mathbf{I} - \gamma\mathbf{P})^{-1}r$ is zero.{{< /marginnote >}}

```js
await show`With[{P = {{1 - a, a}, {b, 1 - b}}, r = {Subscript[r, 1], Subscript[r, 2]}}, With[{K = Join[Map[Append[\[Gamma] #, 1 - \[Gamma]] &, P], {{0, 0, 1}}]}, Simplify[Take[LinearSolve[IdentityMatrix[3] - K + DiagonalMatrix[{0, 0, 1}], Append[r, 0]], 2] - Inverse[IdentityMatrix[2] - \[Gamma] P] . r]]]`
```

$$
u_{\text{killed}} - (\mathbf{I} - \gamma\mathbf{P})^{-1}r =
\{0,0\}
$$
{{< /details >}}

{{< thm kind="exercise" label="ex:fh-greedy-loss" >}}
In the machine-maintenance example with $T = 3$, how much does the **myopic** policy, which always takes the action with the largest immediate reward, lose from a worn machine compared with the optimal policy?
{{< /thm >}}

{{< details summary="Solution" >}}
The myopic policy always runs the machine, so from a worn machine it earns $1$ per period, $3$ in all. The optimal policy repairs at $t = 0$ and then runs for the remaining two periods, earning $2$ at $t = 1$, then $2$ if the machine stays good (probability $1 - p$) or $1$ if it wears out (probability $p$): $V_0(2) = 4 - p$, the second entry of the row for $T = 3$ in the table above. The loss is $1 - p$: positive for every $p < 1$, and vanishing when a good machine is sure to wear out immediately.

{{< marginnote >}}The myopic value (always run) minus the optimal value, from a worn machine with $T = 3$.{{< /marginnote >}}

```js
await show`Simplify[Fold[Function[{v, t}, Table[${mR}[[s, 1]] + ${mP}[[1, s]] . v, {s, 2}]], {0, 0}, {3, 2, 1}][[2]] - Last[${fhdp}[${mP}, ${mR}, {0, 0}, 3]][[2]], 0 < p < 1]`
```

$$
V^{\text{myopic}}_0(2) - V_0(2) =
-1+p
$$
{{< /details >}}
