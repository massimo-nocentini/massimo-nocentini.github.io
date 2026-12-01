---
title: "Learning a Model"
linkTitle: "Model-Based Learning"
weight: 80
label: "ch:mb"
---

{{< newthought "From here on the model is unknown." />}} The agent observes states, takes actions and receives rewards, and must learn to act well from these samples alone.{{< cite "mannor2025" >}} The most direct strategy is to estimate the model — the rewards and transition probabilities — and plan in the estimate. This chapter asks how many samples that takes, and how an agent that must collect its own samples should choose where to go. The answers rest on two ideas: **concentration** controls the error of each estimate, and the **simulation lemma** controls how model errors become value errors; and, for exploration, **optimism in the face of uncertainty** — treat what you have not seen as if it were as good as possible — makes an agent go where it can learn.

## The Learning Problem {#sec:mb-problem}

The agent interacts with an MDP whose $p$ and $r$ it does not know: at time $t$ it observes $s_t$, chooses $a_t$, and receives a reward $R_t$, with mean $r(s_t, a_t)$, and the next state $s_{t+1} \sim p(\cdot \mid s_t, a_t)$. Its data are the tuples $(s_t, a_t, R_t, s_{t+1})$. Three access models are common: a **generative model**, a simulator that can be queried at any pair $(s, a)$ and returns a sample $(R, s')$; **offline** data, logged by some other policy; and **online** interaction, in which the agent's own choices determine which pairs it samples. Almost all successes of reinforcement learning in games and control ran online algorithms against a simulator of trajectories rather than against the real world.

Two yardsticks measure a learner. A **PAC**{{< index "PAC" >}} (probably approximately correct) guarantee bounds the number of samples after which, with probability at least $1 - \delta$, the learned policy is $\varepsilon$-optimal. The **regret**{{< index "regret" >}} after $N$ steps,

$$
\mathrm{Regret}(N) = \sum_{t=1}^N r^*_t - \sum_{t=1}^N r(s_t, a_t),
$$

where $r^*_t$ is the expected reward of an optimal policy at step $t$ (formally, $N$ times the optimal average reward, or a sum of value gaps over episodes), compares the reward actually collected with what an optimal policy would have collected, and so also charges the learner for its mistakes *during* learning; sublinear regret means that the average reward approaches the optimal one. Minimizing regret forces a balance between **exploration**, acting to gain information, and **exploitation**, acting on the information already gained. The model also has well-known limits — rewards must be specified, which is often the hard part (reinforcement learning from human feedback replaces them by comparisons); the agent is evaluated on the MDP it was trained on; Bayesian, offline, robust, meta- and lifelong variants all relax one assumption or another — but the core questions are already present in their simplest form.

Rewards beyond the **effective horizon** hardly matter. Since $\lvert\sum_{t \ge T}\gamma^t r_t\rvert \le \gamma^T R_{\max}/(1 - \gamma)$ and $\log(1/\gamma) \ge 1 - \gamma$, for $0 < \varepsilon \le R_{\max}/(1 - \gamma)$ truncating a discounted return after

$$
T = \Bigl\lceil\frac{1}{1 - \gamma}\log\frac{R_{\max}}{\varepsilon(1 - \gamma)}\Bigr\rceil \label{eq:mb-effective-horizon}
$$

steps changes it by at most $\varepsilon$. Bounds for the discounted criterion therefore look like finite-horizon bounds with $T \approx 1/(1 - \gamma)$, and we derive both side by side.

## Estimating Rewards {#sec:mb-rewards}

The basic tool is **Hoeffding's inequality** ({{< xref "thm:toolkit-hoeffding" "full" >}}): if $R_1, \dots, R_m$ are independent with values in $[0, 1]$ and mean $\mu$, their average $\hat\mu$ satisfies $\Pr(\lvert\hat\mu - \mu\rvert \ge \varepsilon) \le 2e^{-2m\varepsilon^2}$. So $m \ge \frac{1}{2\varepsilon^2}\log\frac2\delta$ samples give accuracy $\varepsilon$ with probability $1 - \delta$, and, by the **union bound**, $m \ge \frac{R_{\max}^2}{2\varepsilon^2}\log\frac{2\lvert\mathcal{S}\rvert\lvert\mathcal{A}\rvert}{\delta}$ samples per pair make *all* reward estimates $\varepsilon$-accurate at once for rewards in $[0, R_{\max}]$.

{{< proposition note="Reward Errors" label="prop:mb-reward-error" >}}
If $\lvert \hat r(s, a) - r(s, a) \rvert \le \varepsilon$ for all pairs, then for every stationary policy $\lvert \hat V^\pi - V^\pi \rvert \le \varepsilon/(1 - \gamma)$, where $\hat V^\pi$ is the value with rewards $\hat r$ and the true transitions; and the policy $\hat\pi^*$ optimal for $\hat r$ satisfies $V^{\hat\pi^*} \ge V^* - 2\varepsilon/(1 - \gamma)$. With a horizon $T$, if also the time-dependent and terminal rewards are $\varepsilon$-accurate, the same holds for every Markov policy with $T + 1$ in place of $1/(1 - \gamma)$.
{{< /proposition >}}

{{< proof >}}
$\hat V^\pi - V^\pi = (\mathbf{I} - \gamma\mathbf{P}_\pi)^{-1}(\hat r_\pi - r_\pi)$, and the rows of $(\mathbf{I} - \gamma\mathbf{P}_\pi)^{-1}$ are nonnegative and sum to $1/(1 - \gamma)$. Then $V^{\pi^*} - V^{\hat\pi^*} = (V^{\pi^*} - \hat V^{\pi^*}) + (\hat V^{\pi^*} - \hat V^{\hat\pi^*}) + (\hat V^{\hat\pi^*} - V^{\hat\pi^*})$; the middle term is at most $0$ by optimality of $\hat\pi^*$ for $\hat r$, and the other two are at most $\varepsilon/(1 - \gamma)$ each. In the finite-horizon case the $T + 1$ reward errors along any trajectory add up to at most $(T + 1)\varepsilon$.
{{< /proof >}}

The three-term decomposition in this proof is the template of every planning-in-the-model argument in this chapter: *evaluation error of the optimal policy, plus optimization error in the model, plus evaluation error of the learned policy*.

## Estimating Transitions: the Simulation Lemma {#sec:mb-transitions}

Two MDPs $M$ and $\hat M$ on the same states and actions are **$\alpha$-close** if $\lvert\hat r(s, a) - r(s, a)\rvert \le \alpha R_{\max}$ and $\lVert\hat p(\cdot \mid s, a) - p(\cdot \mid s, a)\rVert_1 \le \alpha$ for all pairs. How far apart are their values?

{{< lemma note="Simulation Lemma" label="lem:mb-simulation" >}}
For every stationary policy $\pi$, with values in the two models,

$$
\hat V^\pi - V^\pi = (\mathbf{I} - \gamma\hat{\mathbf{P}}_\pi)^{-1}\bigl[(\hat r_\pi - r_\pi) + \gamma(\hat{\mathbf{P}}_\pi - \mathbf{P}_\pi)V^\pi\bigr], \label{eq:mb-simulation}
$$

and if the models are $\alpha$-close and $0 \le r \le R_{\max}$, then $\lVert \hat V^\pi - V^\pi \rVert_\infty \le \frac{\alpha R_{\max}}{1 - \gamma} + \frac{\gamma\alpha R_{\max}}{2(1 - \gamma)^2}$.
{{< /lemma >}}

{{< proof >}}
Subtract $V^\pi = r_\pi + \gamma\mathbf{P}_\pi V^\pi$ from $\hat V^\pi = \hat r_\pi + \gamma\hat{\mathbf{P}}_\pi\hat V^\pi$ and add and subtract $\gamma\hat{\mathbf{P}}_\pi V^\pi$: $(\mathbf{I} - \gamma\hat{\mathbf{P}}_\pi)(\hat V^\pi - V^\pi) = (\hat r_\pi - r_\pi) + \gamma(\hat{\mathbf{P}}_\pi - \mathbf{P}_\pi)V^\pi$. For the bound, the inverse has induced max-norm (largest row sum) $1/(1 - \gamma)$, and each entry of $(\hat{\mathbf{P}}_\pi - \mathbf{P}_\pi)V^\pi$ is a difference of two expectations of $V^\pi$, which takes values in $[0, R_{\max}/(1 - \gamma)]$: such a difference is at most half the $\ell_1$ distance times the range of the function, because the vector of probability differences sums to zero.
{{< /proof >}}

The factor $1/(1 - \gamma)^2$ is the product of two horizons: errors in the transitions are made at every step, and each changes the value of everything that follows. In the finite-horizon case the analogous argument, through the drift of the state distributions $\lVert q_t - \hat q_t\rVert_1 \le \alpha t$, gives an error of order $\alpha T^2 R_{\max}$.

To make an estimated transition distribution $\alpha$-accurate in $\ell_1$ we need a concentration inequality for the whole distribution. Since $\lVert\hat p - p\rVert_1 = 2\max_{B \subseteq \mathcal{S}}(\hat p(B) - p(B))$, the one-sided Hoeffding inequality $\Pr(\hat p(B) - p(B) \ge \alpha/2) \le e^{-m\alpha^2/2}$ for each of the $2^{\lvert\mathcal{S}\rvert}$ events $B$ and a union bound give the **Bretagnolle–Huber–Carol inequality**{{< index "Bretagnolle–Huber–Carol inequality" >}}

$$
\Pr\bigl(\lVert \hat p - p \rVert_1 \ge \alpha\bigr) \le 2^{\lvert\mathcal{S}\rvert}e^{-m\alpha^2/2}, \label{eq:mb-bhc}
$$

so $m = O\bigl((\lvert\mathcal{S}\rvert + \log(\lvert\mathcal{S}\rvert\lvert\mathcal{A}\rvert/\delta))/\alpha^2\bigr)$ samples per pair suffice for all pairs at once. Choosing $\alpha$ so that the simulation lemma gives $\varepsilon$, the plug-in policy is $2\varepsilon$-optimal after

$$
m\,\lvert\mathcal{S}\rvert\lvert\mathcal{A}\rvert = O\Bigl(\frac{R_{\max}^2\,\lvert\mathcal{S}\rvert\lvert\mathcal{A}\rvert}{\varepsilon^2(1 - \gamma)^4}\bigl(\lvert\mathcal{S}\rvert + \log\tfrac{\lvert\mathcal{S}\rvert\lvert\mathcal{A}\rvert}{\delta}\bigr)\Bigr)
$$

samples in all from a generative model. The factor $\lvert\mathcal{S}\rvert^2\lvert\mathcal{A}\rvert$ is the number of parameters of the model. But we do not need the model to be accurate for *every* function of the next state, only for the value function.

## Approximate Value Iteration {#sec:mb-avi}

**Approximate value iteration** (AVI) replaces the expectation in value iteration by an average over sampled next states:

$$
\hat V_{n+1}(s) = \max_a\Bigl[\hat r(s, a) + \frac{\gamma}{m}\sum_{i=1}^m \hat V_n(s'_{i,n})\Bigr], \qquad s'_{i,n} \sim p(\cdot \mid s, a). \label{eq:mb-avi}
$$

{{< theorem note="Approximate Value Iteration with Fresh Samples" label="thm:mb-avi" >}}
Let rewards lie in $[0, R_{\max}]$, estimate $\hat r(s, a)$ from $m$ samples per pair in advance, and run {{< eqref "eq:mb-avi" >}} for $N$ iterations from $\hat V_0 = 0$, drawing new next-state samples at every iteration. If

$$
m \ge \frac{2R_{\max}^2}{(1 - \gamma)^4\varepsilon^2}\log\frac{4N\lvert\mathcal{S}\rvert\lvert\mathcal{A}\rvert}{\delta},
$$

then with probability at least $1 - \delta$, $\lVert \hat V_N - V^* \rVert_\infty \le \varepsilon + \gamma^N R_{\max}/(1 - \gamma)$; with $N$ the effective horizon {{< eqref "eq:mb-effective-horizon" >}}, the error is at most $2\varepsilon$, after $\tilde O\bigl(\lvert\mathcal{S}\rvert\lvert\mathcal{A}\rvert R_{\max}^2/((1 - \gamma)^5\varepsilon^2)\bigr)$ samples in all.
{{< /theorem >}}

{{< proof >}}
At iteration $n$, $\hat V_n$ is fixed before the new samples are drawn, and takes values in $[0, R_{\max}/(1 - \gamma)]$. Conditioned on $\hat V_n$, Hoeffding's inequality and a union bound over the $N\lvert\mathcal{S}\rvert\lvert\mathcal{A}\rvert$ triples $(n, s, a)$ and the $\lvert\mathcal{S}\rvert\lvert\mathcal{A}\rvert$ reward estimates give, with probability $1 - \delta$, both $\lvert\hat r - r\rvert \le \varepsilon'$ and $\bigl\lvert\frac1m\sum_i\hat V_n(s'_{i,n}) - \mathbb{E}_{s' \sim p(\cdot \mid s, a)}\hat V_n(s')\bigr\rvert \le \varepsilon'$ everywhere, with $\varepsilon' = (1 - \gamma)\varepsilon/2$. Then $\lVert \hat V_{n+1} - T^*\hat V_n \rVert \le (1 + \gamma)\varepsilon' \le 2\varepsilon'$, and with $V_n = (T^*)^n 0$,
$\lVert \hat V_{n+1} - V_{n+1} \rVert \le 2\varepsilon' + \gamma\lVert \hat V_n - V_n \rVert$, so $\lVert \hat V_N - V_N \rVert \le 2\varepsilon'/(1 - \gamma) = \varepsilon$. Finally $\lVert V_N - V^* \rVert \le \gamma^N R_{\max}/(1 - \gamma)$.
{{< /proof >}}

The dependence on $\lvert\mathcal{S}\rvert$ has dropped from quadratic to linear: AVI never estimates a distribution, only $N\lvert\mathcal{S}\rvert\lvert\mathcal{A}\rvert$ expectations of fixed functions.{{< cite "kearns1999" >}}{{< sidenote >}}The source reuses one sample of size $m$ in every iteration and applies the union bound to the functions $\hat V_1, \dots, \hat V_N$. Those functions are computed *from* the sample, so Hoeffding's inequality does not apply to them directly; fresh samples, as here, cost a factor $N = \tilde O(1/(1 - \gamma))$. Showing that a single sample suffices requires a finer argument, which the minimax results cited below provide.{{< /sidenote >}} The sharp answer is known: with a generative model, $\Theta\bigl(\frac{\lvert\mathcal{S}\rvert\lvert\mathcal{A}\rvert}{(1 - \gamma)^3\varepsilon^2}\log\frac{\lvert\mathcal{S}\rvert\lvert\mathcal{A}\rvert}{\delta}\bigr)$ samples are necessary and sufficient for $\varepsilon$-accuracy of $V^*$ and $Q^*$ (with $R_{\max} = 1$), attained by value iteration in the empirical model;{{< cite "azar2013" >}} the plain plug-in approach — estimate $\hat p$ from one sample, solve $\hat M$ exactly — also finds an $\varepsilon$-optimal *policy* at this rate for small $\varepsilon$,{{< cite "agarwal2020" >}} and a slightly perturbed empirical model does so for every $\varepsilon$ up to $1/(1 - \gamma)$.{{< cite "li2020" >}} The extra factors of $1/(1 - \gamma)$ in the bounds above come from crude variance estimates: the return lies in an interval of length $R_{\max}/(1 - \gamma)$, so its variance is at most $R_{\max}^2/(1 - \gamma)^2$ *in total* over the horizon — the *law of total variance* — whereas the crude bounds charge that much at every step; Bernstein's inequality can exploit the difference.

### In Wolfram Language {#sec:mb-wl-simulation}

{{< marginnote >}}The identity {{< eqref "eq:mb-simulation" >}} for arbitrary two-state models with symbolic transition and reward entries: the difference between its two sides simplifies to zero.{{< /marginnote >}}

```js
await show`With[{P = {{1 - a, a}, {b, 1 - b}}, Q = {{1 - c, c}, {d, 1 - d}}, r = {Subscript[r, 1], Subscript[r, 2]}, q = {Subscript[q, 1], Subscript[q, 2]}}, With[{V = Inverse[IdentityMatrix[2] - \[Gamma] P] . r, W = Inverse[IdentityMatrix[2] - \[Gamma] Q] . q}, Simplify[(W - V) - Inverse[IdentityMatrix[2] - \[Gamma] Q] . ((q - r) + \[Gamma] (Q - P) . V)]]]`
```

$$
(\hat V - V) - \text{right side} =
\{0,0\}
$$

{{< marginnote >}}Tightness of the transition term: state $1$ pays $R$ and is absorbing, state $2$ pays nothing and is absorbing; the perturbed model leaks probability $\alpha/2$ (an $\ell_1$ error $\alpha$) from $1$ to $2$. The value error at state $1$, expanded in $\alpha$: its first-order term is exactly the bound $\gamma\alpha R/(2(1 - \gamma)^2)$.{{< /marginnote >}}

```js
await show`Series[R/(1 - \[Gamma]) - R/(1 - \[Gamma] (1 - \[Alpha]/2)), {\[Alpha], 0, 1}]`
```

$$
V(1) - \hat V(1) =
\frac{R \gamma  \alpha }{2 (-1+\gamma )^2}+O\left(\alpha ^2\right)
$$

{{< marginnote >}}Samples for a single pair (with $R_{\max} = 1$) from Hoeffding's inequality, $\lceil\log(2/\delta)/(2\varepsilon^2)\rceil$, for $\varepsilon = 0.1, 0.01$ and $\delta = 0.05$: the $1/\varepsilon^2$ law.{{< /marginnote >}}

```js
await show`Table[Ceiling[Log[2/(5/100)]/(2 e^2)], {e, {1/10, 1/100}}]`
```

$$
m =
\{185,18445\}
$$

## Exploration {#sec:mb-exploration}

Without a simulator, the agent can only sample the pairs it reaches, and it must decide which to reach. The danger is **myopic** behavior: an agent that always acts greedily with respect to its current estimates can settle on a mediocre policy because the better one requires passing through states it has no reason to visit. The remedy is to make the unknown attractive.

### Deterministic Systems {#sec:mb-ddp}

In a deterministic decision process a single visit to $(s, a)$ reveals its reward and successor. Call a pair **known** once it has been tried, and define the **optimistic model**: known pairs behave as observed; an unknown pair is a self-loop with the maximal reward $R_{\max}$. For the average-reward criterion, acting optimally in the optimistic model means either collecting the true optimal reward on known territory, or heading for an unknown pair — which then becomes known. (Setting the rewards of all known pairs to $0$ instead gives *pure exploration*, which walks the shortest known path to the nearest unknown pair and recovers the whole system.)

{{< theorem note="Optimistic Exploration of a Deterministic System" label="thm:mb-ddp" >}}
In a strongly connected deterministic decision process, consider the agent that follows a stationary deterministic policy optimal for the average reward in the optimistic model, and recomputes it only when the model changes. It changes its model at most $\lvert\mathcal{S}\rvert\lvert\mathcal{A}\rvert$ times, and after at most $\lvert\mathcal{S}\rvert^2\lvert\mathcal{A}\rvert$ steps its policy never changes again and attains the optimal average reward of the true system.
{{< /theorem >}}

{{< proof >}}
The model changes only when an unknown pair is tried for the first time, at most $\lvert\mathcal{S}\rvert\lvert\mathcal{A}\rvert$ times. Between changes, the policy is fixed and deterministic, so within $\lvert\mathcal{S}\rvert$ steps it either tries a new pair or enters a cycle of known pairs, which it then follows forever: no further change. So after $\lvert\mathcal{S}\rvert^2\lvert\mathcal{A}\rvert$ steps the policy $\hat\pi$ is fixed and loops on known pairs, and its average reward in the optimistic model equals its true one. The optimistic model over-estimates every *stationary deterministic* policy — once such a policy reaches an unknown pair it stays there, paid $R_{\max}$ forever — and an average-reward optimal policy $\pi^*$ of the true system can be taken stationary and deterministic, so $V^{\hat\pi}_{\text{true}} = V^{\hat\pi}_{\text{opt}} \ge V^{\pi^*}_{\text{opt}} \ge V^{\pi^*}_{\text{true}}$. By strong connectivity the optimal average reward is the same from every state, so $\hat\pi$ is optimal.
{{< /proof >}}

The argument has three steps that recur in every optimistic algorithm: *optimism* (the model's value is an upper bound), *self-correction* (a policy that is over-estimated visits what makes it over-estimated, and so learns), and *accuracy on the visited part* (where the policy goes, the model is right).

### E³ and R-MAX {#sec:mb-rmax}

In a stochastic MDP a pair must be sampled $m$ times, with $m$ chosen by the Bretagnolle–Huber–Carol inequality, before its estimate can be trusted, and a policy reaches unknown pairs only with some probability. Two classical algorithms handle this for a horizon $T$ (or the effective horizon), from a fixed initial state.

**E³** (*explicit explore or exploit*) keeps the two activities apart.{{< cite "kearns2002" >}} It builds an *exploration model* in which every known pair has reward $0$ and its estimated transitions, and every unknown pair leads with reward $1$ to an absorbing state with reward $0$; the value of a policy in this model is the probability that it reaches an unknown pair within the horizon. While some policy reaches unknown pairs with probability at least $\varepsilon/2$ (in the model), E³ runs it — every such episode samples an unknown pair with probability at least about $\varepsilon/4$, and unknown pairs can be sampled at most $m\lvert\mathcal{S}\rvert\lvert\mathcal{A}\rvert$ times in all. When no policy explores with that probability, the unknown part is irrelevant to every policy's value up to $\varepsilon T R_{\max}$, and E³ exploits the empirical model of the known part. The expected number of steps is $O(mT\lvert\mathcal{S}\rvert\lvert\mathcal{A}\rvert/\varepsilon)$ for a value error $O(\varepsilon TR_{\max})$, that is $O(mT^2R_{\max}\lvert\mathcal{S}\rvert\lvert\mathcal{A}\rvert/\varepsilon)$ steps for $\varepsilon$-optimality.

**R-MAX**{{< index "R-MAX" >}} merges the two phases through optimism.{{< cite "brafman2002" >}}

{{< thm kind="algorithm" note="R-MAX" label="alg:mb-rmax" >}}
**Input:** the threshold $m$, the horizon $T$, the bound $R_{\max}$.
**Initialize:** every pair unknown; in the model $\hat M$, every unknown pair pays $R_{\max}$ and leads to a fictitious absorbing state $s_{\mathrm{opt}}$ in which every action pays $R_{\max}$.

1. For episodes $k = 1, 2, \dots$:
   1. compute an optimal policy $\hat\pi_k$ for $\hat M$ with horizon $T$, and run it for one episode;
   2. for every unknown pair that has now been tried $m$ times: set its transitions and reward in $\hat M$ to the empirical ones from its first $m$ samples, and mark it known.
{{< /thm >}}

{{< theorem note="R-MAX" label="thm:mb-rmax" >}}
Let rewards lie in $[0, R_{\max}]$, with no terminal reward. With $m$ large enough that every known pair is $\alpha$-accurate with probability $1 - \delta$, where the simulation lemma turns $\alpha$ into a value error $\lambda \le \varepsilon/4$, R-MAX follows an $\varepsilon$-optimal policy in all but $O\bigl(\frac{TR_{\max}}{\varepsilon}\bigl(m\lvert\mathcal{S}\rvert\lvert\mathcal{A}\rvert + \log\frac1\delta\bigr)\bigr)$ episodes, with probability $1 - 2\delta$.
{{< /theorem >}}

{{< proof >}}
Let $\mathrm{NEW}_k$ be the event that episode $k$ tries an unknown pair, and let $M'_k$ be $\hat M_k$ with the true transitions and rewards on the known pairs. Then

$$
V^{\hat\pi_k}_M \ge V^{\hat\pi_k}_{M'_k} - \Pr(\mathrm{NEW}_k)\,TR_{\max} \ge V^{\hat\pi_k}_{\hat M_k} - \lambda - \Pr(\mathrm{NEW}_k)\,TR_{\max} \ge V^{\pi^*}_{\hat M_k} - \lambda - \Pr(\mathrm{NEW}_k)\,TR_{\max} \ge V^*_M - 2\lambda - \Pr(\mathrm{NEW}_k)\,TR_{\max}.
$$

The first inequality holds because $M$ and $M'_k$ agree until an unknown pair is tried; the second and fourth are the simulation lemma ($M'_k$ and $\hat M_k$ are $\alpha$-close), the fourth combined with optimism (in $M'_k$, every policy is paid $R_{\max}$ at every step after it first tries an unknown pair, at least what it would get in $M$, so $V^\pi_{M'_k} \ge V^\pi_M$ for *every* policy $\pi$, including the nonstationary $\pi^*$); the third is the optimality of $\hat\pi_k$ in $\hat M_k$. Since $2\lambda \le \varepsilon/2$, an episode is $\varepsilon$-suboptimal only if $\Pr(\mathrm{NEW}_k) > \varepsilon/(2TR_{\max})$. In such episodes an unknown pair is tried with that probability, given the past, and unknown pairs can be tried at most $m\lvert\mathcal{S}\rvert\lvert\mathcal{A}\rvert$ times in all, so a martingale form of the Chernoff bound limits the number of such episodes to $O\bigl(\frac{TR_{\max}}{\varepsilon}(m\lvert\mathcal{S}\rvert\lvert\mathcal{A}\rvert + \log\frac1\delta)\bigr)$.
{{< /proof >}}

Unlike E³, R-MAX never decides to stop exploring: the probability of reaching unknown pairs need not decrease monotonically, since a new policy may head for a different unknown region, so the guarantee bounds the *number* of suboptimal episodes rather than a stopping time — the **PAC-MDP** criterion.{{< cite "kakade2003,strehl2009" >}} The figure shows what optimism buys on the *RiverSwim* chain, a standard hard case for exploration.{{< cite "strehl2008" >}}

{{< fig src="images/rl-foundations/mb-riverswim.svg" label="fig:mb-riverswim" alt="Cumulative reward against time steps from 0 to 5000 for two agents on the six-state RiverSwim chain, averaged over runs. A blue curve for R-MAX starts flat for a few hundred steps, then rises almost linearly to about 2000. A black curve for greedy certainty equivalence stays near zero, reaching only about 25." short="R-MAX against greedy certainty equivalence on RiverSwim" >}}Cumulative reward on RiverSwim (six states, $\gamma = 0.95$ for planning; action *left* moves left surely and pays $0.005$ at the left bank, action *right* fights the current and reaches the right bank, which pays $1$, only after many tries). Blue: R-MAX with $m = 10$, in its continuing form, where unknown pairs are self-loops paying $R_{\max} = 1$ (valid here, since the planner returns stationary deterministic policies). Black: the greedy agent that plans in its empirical model, trusting each pair after one visit and treating unvisited pairs as worthless. Mean over four runs with different seeds. The greedy agent finds the small reward first and never leaves it; R-MAX spends its first steps on systematic exploration, then collects about eighty times more.{{< /fig >}}

### In Wolfram Language {#sec:mb-wl-exploration}

Pure exploration of a deterministic system — the optimistic model with the rewards of known pairs set to $0$ — is easy to run exactly. On a strongly connected graph, it either tries an unknown action where it stands, or walks the shortest known path to the nearest state that has one.

{{< marginnote >}}A deterministic system with $5$ states and $2$ actions: $\mathrm{next}[s, a]$, a ring ($a = 1$) with shortcuts ($a = 2$).{{< /marginnote >}}

```js
const ddpNext = await show`{{2, 4}, {3, 1}, {4, 5}, {5, 2}, {1, 3}}`
```

$$
\mathrm{next} =
\left(
\begin{array}{cc}
 2 & 4 \\
 3 & 1 \\
 4 & 5 \\
 5 & 2 \\
 1 & 3 \\
\end{array}
\right)
$$

{{< marginnote >}}One step of pure exploration on the state (current state, set of known pairs, steps taken): try an unknown action here if there is one; otherwise take the first edge of a shortest path, over known edges, to a state with an unknown action.{{< /marginnote >}}

```js
const explore = await show`Function[{nx, st}, With[{s = st[[1]], known = st[[2]], unk = Select[Tuples[{Range[Length[nx]], Range[Length[First[nx]]]}], ! MemberQ[st[[2]], #] &]}, If[MemberQ[unk[[All, 1]], s], With[{a = First[Select[unk, First[#] == s &]][[2]]}, {nx[[s, a]], Append[known, {s, a}], st[[3]] + 1}], With[{g = Map[DirectedEdge[#[[1]], nx[[#[[1]], #[[2]]]]] &, known]}, With[{path = First[MinimalBy[Select[Map[FindShortestPath[g, s, #] &, DeleteDuplicates[unk[[All, 1]]]], Length[#] > 1 &], Length]]}, {path[[2]], known, st[[3]] + 1}]]]]]`
```

$$
\begin{aligned}
\operatorname{step} = {} & \{\text{nx},\text{st}\}\mapsto \text{With}[\{s=\text{st}[[1]],\text{known}=\text{st}[[2]],
\\ &\qquad \text{unk}=\text{Select}[\text{Tuples}[\{\text{Range}[\text{Length}[\text{nx}]],
\\ &\qquad \text{Range}[\text{Length}[\text{First}[\text{nx}]]]\}],\neg \text{MemberQ}[\text{st}[[2]],
\\ &\qquad \text{$\#$1}]\&]\},\text{If}[\text{MemberQ}[\text{unk}[[\text{All},1]],s],
\\ &\qquad \text{With}[\{a=\text{First}[\text{Select}[\text{unk},
\\ &\qquad \text{First}[\text{$\#$1}]=s\&]][[2]]\},\{\text{nx}[[s,a]],\text{Append}[\text{known},
\\ &\qquad \{s,a\}],\text{st}[[3]]+1\}],
\\ &\qquad \text{With}[\{g=(\text{$\#$1}[[1]]\square \text{nx}[[\text{$\#$1}[[1]],
\\ &\qquad \text{$\#$1}[[2]]]]\&)\text{/@}\text{known}\},
\\ &\qquad \text{With}[\{\text{path}=\text{First}[\text{MinimalBy}[\text{Select}[(\text{FindShortestPath}[g,
\\ &\qquad s,\text{$\#$1}]\&)\text{/@}\text{DeleteDuplicates}[\text{unk}[[\text{All},1]]],
\\ &\qquad \text{Length}[\text{$\#$1}]>1\&],\text{Length}]]\},\{\text{path}[[2]],\text{known},
\\ &\qquad \text{st}[[3]]+1\}]]]]
\end{aligned}
$$

{{< marginnote >}}Run until all ten pairs are known: $12$ steps, against the bound $\lvert\mathcal{S}\rvert^2\lvert\mathcal{A}\rvert = 50$. The bound is a worst case; here only two steps are spent walking over known edges.{{< /marginnote >}}

```js
await show`{Last[NestWhile[Function[st, ${explore}[${ddpNext}, st]], {1, {}, 0}, Length[#[[2]]] < 10 &]], 5^2 2}`
```

$$
(\text{steps},\ \lvert\mathcal{S}\rvert^2\lvert\mathcal{A}\rvert) =
\{12,50\}
$$

## Beyond the Book {#sec:mb-beyond}

**Regret-optimal exploration.** R-MAX and E³ achieve polynomial sample complexity, but with loose dependence on the size of the problem. Optimism through *confidence sets* over models (UCRL2) or *confidence bonuses* on values (UCBVI), instead of a known/unknown dichotomy, gives regret bounds of order $\sqrt{N}$; Azar, Osband and Munos's UCBVI reached the minimax regret $\tilde O(\sqrt{H\lvert\mathcal{S}\rvert\lvert\mathcal{A}\rvert N})$ for stationary episodic problems with horizon $H$, rewards in $[0, 1]$ and $N$ steps, using Bernstein-type bonuses that exploit the law of total variance,{{< cite "jaksch2010,azar2017" >}} and Zhang, Chen, Lee and Du settled the time-inhomogeneous case, with minimax regret $\tilde O(\min\{\sqrt{H^2\lvert\mathcal{S}\rvert\lvert\mathcal{A}\rvert N}, N\})$, without any lower-order "burn-in" terms.{{< cite "zhang2024" >}} The bandit special case is the subject of {{< xref "ch:regret" "full" >}}.

**Reward-free exploration.** An agent can explore first and receive the reward afterwards: Jin, Krishnamurthy, Simchowitz and Yu showed that $\tilde O(\lvert\mathcal{S}\rvert^2\lvert\mathcal{A}\rvert H^5/\varepsilon^2)$ exploration episodes suffice to plan $\varepsilon$-optimally for *any* reward function given later, the modern form of the E³ idea of learning the dynamics alone.{{< cite "jin2020rf" >}}

**Learned models at scale.** In large problems the model is a neural network trained to predict what matters for planning: MuZero learns a latent model that predicts rewards, values and policies and plans in it with Monte Carlo tree search, and DreamerV3 learns a world model and trains its policy on imagined trajectories, with fixed hyperparameters across very different domains.{{< cite "schrittwieser2020,hafner2025" >}}

## Exercises {#sec:mb-exercises}

{{< thm kind="exercise" label="ex:mb-horizon" >}}
Compute the effective horizon {{< eqref "eq:mb-effective-horizon" >}} for $\gamma = 0.9$ and $\gamma = 0.99$, with $R_{\max} = 1$ and $\varepsilon = 0.01$.
{{< /thm >}}

{{< details summary="Solution" >}}
$T = \frac{1}{1 - \gamma}\log\frac{1}{\varepsilon(1 - \gamma)}$: about $70$ for $\gamma = 0.9$ and $922$ for $\gamma = 0.99$. The horizon grows a little faster than $1/(1 - \gamma)$.

{{< marginnote >}}$\lceil T \rceil$ for the two discount factors.{{< /marginnote >}}

```js
await show`Table[Ceiling[Log[1/((1/100) (1 - g))]/(1 - g)], {g, {9/10, 99/100}}]`
```

$$
\lceil T \rceil =
\{70,922\}
$$
{{< /details >}}

{{< thm kind="exercise" label="ex:mb-optimism" >}}
In the optimistic model of {{< xref "sec:mb-ddp" "full" >}}, why must unknown pairs be self-loops with reward $R_{\max}$, rather than simply pay $R_{\max}$ once?
{{< /thm >}}

{{< details summary="Solution" >}}
Optimism must hold for the whole *future* after an unknown pair, not just for its immediate reward: the true successor of an unknown pair is unknown and could lead to the best part of the system. A self-loop with reward $R_{\max}$ gives value $R_{\max}/(1 - \gamma)$ (or average reward $R_{\max}$), the largest possible, so the optimistic value dominates the true value of every stationary deterministic policy, which stays on the loop once it reaches it; for general policies one uses a fictitious absorbing state paying $R_{\max}$ under every action, as in R-MAX. A one-time bonus followed by, say, termination would not upper-bound policies whose continuation is valuable, and the agent could rationally ignore the unknown pair.
{{< /details >}}
