---
title: "Regret Minimization"
linkTitle: "Regret Minimization"
weight: 120
label: "ch:regret"
---

{{< newthought "The simplest decision problem with uncertainty" />}} has one state and many actions. In the **multi-armed bandit**, each pull of an arm returns a random reward from an unknown distribution, and the learner must earn while it learns: every pull of a bad arm costs, but never trying an arm risks missing the best one.{{< cite "mannor2025,lattimore2020" >}} This chapter measures that tension by the **regret** and asks how small it can be. A lower bound shows that some regret, logarithmic in the horizon for a fixed problem and of order $\sqrt{T}$ in the worst case, is unavoidable; explore-then-commit, successive elimination and the upper confidence bound algorithm approach it, the last by the principle of optimism already met in R-MAX ({{< xref "ch:mb" "full" >}}). The same principle extends to MDPs, and a different objective — identifying a near-best arm with few samples — closes the chapter.

## The Multi-Armed Bandit {#sec:regret-model}

There are $k$ arms. Pulling arm $i$ at round $t$ yields a reward $r_t(i) \in [0, 1]$ drawn independently from a distribution $D_i$ with mean $\mu_i$. The best mean is $\mu^* = \max_i\mu_i$, and the **gap** of arm $i$ is $\Delta_i = \mu^* - \mu_i$. In each of $T$ rounds the learner chooses an arm $a_t$ based on what it has seen, and with **bandit feedback** it observes only the reward of that arm. Its performance is measured by the **pseudo-regret**{{< index "pseudo-regret" >}}

$$
R_T = T\mu^* - \mathbb{E}\Bigl[\sum_{t=1}^T\mu_{a_t}\Bigr] = \sum_{i=1}^k\Delta_i\,\mathbb{E}[n_T(i)], \label{eq:regret-decomposition}
$$

where $n_T(i)$ is the number of pulls of arm $i$: each pull of arm $i$ costs $\Delta_i$ in expectation. (The *expected regret* proper compares with the expected realized reward of the best arm in hindsight, $\mathbb{E}[\max_i\sum_tr_t(i)]$; the two differ by $O(\sqrt{T\log k})$, and we work with the pseudo-regret.) A learner whose regret is sublinear, $R_T/T \to 0$, earns asymptotically as much as if it had known the best arm. Bandits model clinical trials, online advertising, route selection and, as the name says, slot machines.

With **full information** — all rewards revealed every round — learning is easy: the greedy rule, which plays the arm with the best empirical mean, errs after $t$ rounds with probability at most $e^{-\Delta^2t/2}$ (by Hoeffding's inequality applied to the differences of the two arms' rewards, which have range $2$), so with two arms and gap $\Delta > 0$ its regret is at most $\Delta + \sum_{t \ge 1}\Delta e^{-\Delta^2t/2} \le \Delta + 2/\Delta$ — the first term for the uninformed first round — bounded independently of $T$. Bandit feedback changes this: an arm that is not pulled teaches nothing.

## Lower Bounds {#sec:regret-lower}

Why must regret grow with $T$? Suppose arm $1$ is known to pay with mean $\tfrac12$ and arm $2$ has mean either $\tfrac12 - \Delta$ or $\tfrac12 + \Delta$. To tell the two worlds apart the learner must pull arm $2$ about $1/\Delta^2$ times — each pull costing $\Delta$ in the first world — and if it stops early it risks losing $\Delta$ per round for the rest of the game in the second world. The cost of these two errors is balanced by the **Kullback–Leibler divergence**{{< index "Kullback–Leibler divergence" >}} between the reward distributions, $\mathrm{kl}(p, q) = p\log\frac pq + (1 - p)\log\frac{1 - p}{1 - q}$ for Bernoulli rewards.

{{< theorem note="Minimax Lower Bound" label="thm:regret-minimax-lower" >}}
For every algorithm and every $T \ge 16$ there is a two-armed Bernoulli bandit with $R_T \ge c\sqrt{T}$, for a universal constant $c > 0$; with $k \ge 2$ arms and $T \ge k$ the bound becomes $c\sqrt{kT}$.
{{< /theorem >}}

{{< proof >}}
Let $\nu$ have means $(\tfrac12, \tfrac12 - \Delta)$ and $\nu'$ have means $(\tfrac12, \tfrac12 + \Delta)$, with $\Delta = 1/\sqrt T \le \tfrac14$, and let $N = n_T(2)$. In $\nu$ each pull of arm $2$ costs $\Delta$; in $\nu'$ each pull of arm $1$ does. With the event $A = \{N \ge T/2\}$,
$R_T(\nu) + R_T(\nu') \ge \frac{T\Delta}{2}\bigl(\Pr_\nu(A) + \Pr_{\nu'}(A^c)\bigr) \ge \frac{T\Delta}{4}\exp\bigl(-\mathrm{KL}(\Pr_\nu, \Pr_{\nu'})\bigr)$
by the Bretagnolle–Huber inequality ({{< xref "lem:toolkit-bretagnolle-huber" "full" >}}). The two worlds differ only in arm $2$, so the divergence between the laws of the whole interaction is $\mathbb{E}_\nu[N]\,\mathrm{kl}(\tfrac12 - \Delta, \tfrac12 + \Delta)$ (the divergence decomposition), and $\mathrm{kl}(\tfrac12 - \Delta, \tfrac12 + \Delta) \le 12\Delta^2$ for $\Delta \le \tfrac14$. Since $\mathbb{E}_\nu[N] \le T$, the divergence is at most $12\Delta^2 T = 12$, and $\max(R_T(\nu), R_T(\nu')) \ge \frac{T\Delta}{8}e^{-12} = \frac{e^{-12}}{8}\sqrt T$. With $k$ arms, start from the instance with means $(\tfrac12, \tfrac12 - \Delta, \dots, \tfrac12 - \Delta)$, raise the mean of the suboptimal arm $j$ that the algorithm pulls least — at most $T/(k - 1)$ times on average — to $\tfrac12 + \Delta$, and take $\Delta = \tfrac14\sqrt{(k - 1)/T} \le \tfrac14$: the divergence is at most $\tfrac{T}{k-1}\cdot 12\Delta^2 = \tfrac34$, and the same argument gives $R_T \ge \tfrac{T\Delta}{8}e^{-3/4}$, of order $\sqrt{kT}$.
{{< /proof >}}

For a *fixed* problem the regret can be much smaller than $\sqrt T$, but not bounded. Lai and Robbins proved that any algorithm whose regret is $o(T^a)$ on every Bernoulli bandit, for every $a > 0$, satisfies on each instance

$$
\liminf_{T \to \infty}\frac{\mathbb{E}[n_T(i)]}{\log T} \ge \frac{1}{\mathrm{kl}(\mu_i, \mu^*)} \quad\text{for every suboptimal arm } i, \qquad\text{hence}\qquad R_T \gtrsim \sum_{i: \Delta_i > 0}\frac{\Delta_i\log T}{\mathrm{kl}(\mu_i, \mu^*)}. \label{eq:regret-lai-robbins}
$$

{{< cite "lai1985" >}} Since $\mathrm{kl}(\mu_i, \mu^*) \approx \Delta_i^2/(2\mu^*(1 - \mu^*))$ for small gaps, the instance-dependent regret is of order $\sum_{i:\Delta_i > 0}\log T/\Delta_i$.

### In Wolfram Language {#sec:regret-wl-lower}

{{< marginnote >}}The divergence $\mathrm{kl}(\tfrac12 - \Delta, \tfrac12 + \Delta)$ to fourth order, and its value at $\Delta = \tfrac14$ compared with $12\Delta^2$: the bound used in the lower-bound proof holds with room to spare. Since all the even Taylor coefficients of $\mathrm{kl}(\tfrac12 - \Delta, \tfrac12 + \Delta)/\Delta^2$ are positive, the ratio increases with $\Delta$, so checking $\Delta = \tfrac14$ suffices.{{< /marginnote >}}

```js
await show`With[{kl = Function[{p, q}, p Log[p/q] + (1 - p) Log[(1 - p)/(1 - q)]]}, {Series[kl[1/2 - \[CapitalDelta], 1/2 + \[CapitalDelta]], {\[CapitalDelta], 0, 4}], N[{kl[1/4, 3/4], 12/16}, 4]}]`
```

$$
\Bigl(\mathrm{kl}(\tfrac12 - \Delta, \tfrac12 + \Delta),\ \bigl(\mathrm{kl}(\tfrac14, \tfrac34),\ 12/16\bigr)\Bigr) =
\left\{8 \Delta ^2+\frac{32 \Delta ^4}{3}+O\left(\Delta ^5\right),\{0.5493,0.7500\}\right\}
$$

## Explore-Then-Commit {#sec:regret-etc}

The simplest algorithm separates the two activities: pull every arm $M$ times, for a positive integer $M$ with $kM \le T$, then commit to the arm with the best empirical mean for the remaining $T - kM$ rounds. With the confidence radius $\lambda = \sqrt{2\log T/M}$, Hoeffding's inequality and a union bound give $\lvert\hat\mu_i - \mu_i\rvert < \lambda$ for all arms except with probability $2k/T^4$; on that event the committed arm has gap at most $2\lambda$, since its empirical mean beats that of the best arm. Hence

$$
R_T \le kM + 2T\sqrt{\frac{2\log T}{M}} + \frac{2k}{T^3}. \label{eq:regret-etc}
$$

Balancing the first two terms gives $M = \lceil(2\log T)^{1/3}(T/k)^{2/3}\rceil$ and $R_T = O\bigl(k^{1/3}T^{2/3}(\log T)^{1/3}\bigr)$ (if this $M$ violates $kM \le T$, the bound holds trivially since $R_T \le T$) — sublinear, but far from $\sqrt{kT}$. The weakness is that the exploration budget is fixed in advance: arms with large gaps are recognized after a few pulls and need no more, while arms with tiny gaps need many. **Adaptive** algorithms let the data decide.

### In Wolfram Language {#sec:regret-wl-etc}

{{< marginnote >}}The exploration length minimizing $kM + 2T\sqrt{2\log T/M}$, written with $M = u^2$ and $L = \log T$: the derivative vanishes at $u^* = (T\sqrt{2L}/k)^{1/3}$, and $M^* = u^{*2}$ gives the bound $3(2L)^{1/3}k^{1/3}T^{2/3}$.{{< /marginnote >}}

```js
await show`With[{f = k u^2 + 2 T Sqrt[2 L]/u, us = (T Sqrt[2 L]/k)^(1/3)}, Simplify[{D[f, u] /. u -> us, us^2, f /. u -> us}, k > 0 && T > 0 && L > 0]]`
```

$$
\bigl(f'(u^*),\ M^*,\ f(u^*)\bigr) =
\left\{0,\sqrt[3]{2} \sqrt[3]{\frac{L T^2}{k^2}},3 \sqrt[3]{2} \sqrt[3]{k L T^2}\right\}
$$

## Confidence Bounds and Adaptive Algorithms {#sec:regret-ucb}

Assume $2 \le k \le T$. Let $n_t(i)$ be the number of pulls of arm $i$ in rounds $1, \dots, t$, $\hat\mu_t(i)$ their average, and $\lambda_t(i) = \sqrt{2\log T/n_t(i)}$. The **upper** and **lower confidence bounds** are $\mathrm{UCB}_t(i) = \hat\mu_t(i) + \lambda_t(i)$ and $\mathrm{LCB}_t(i) = \hat\mu_t(i) - \lambda_t(i)$. Since $n_t(i)$ is random, Hoeffding's inequality does not apply to $\hat\mu_t(i)$ directly. The fix is a thought experiment: imagine all $T$ rewards of every arm drawn in advance, arm $i$'s $m$-th pull returning the $m$-th entry of its list. The algorithm's behavior is unchanged, and the **good event** $G$ that, for every arm $i$ and every $m \le T$, the average of the first $m$ entries is within $\sqrt{2\log T/m}$ of $\mu_i$, has probability at least $1 - 2kT\cdot T^{-4} \ge 1 - 2/T^2$ by Hoeffding and a union bound over $kT$ fixed averages. On $G$, every confidence interval ever computed contains its mean.

**Successive elimination** pulls all surviving arms in rotation and eliminates arm $j$ as soon as $\mathrm{UCB}(j) < \mathrm{LCB}(i)$ for some surviving $i$. On $G$ the best arm is never eliminated, and a surviving arm $i$ after $n$ rounds of rotation satisfies $\mu^* - 2\lambda \le \mathrm{LCB}(a^*) \le \mathrm{UCB}(i) \le \mu_i + 2\lambda$, so $\Delta_i \le 4\lambda = 4\sqrt{2\log T/n}$, that is, $n \le 32\log T/\Delta_i^2$. Arm $i$ is therefore pulled at most $32\log T/\Delta_i^2 + 1$ times on $G$, and successive elimination has regret of the same orders as UCB below.{{< cite "evendar2006" >}}

The **upper confidence bound** algorithm is simpler still: it plays the arm whose upper confidence bound is largest, acting as if each arm were as good as it can plausibly be.{{< cite "auer2002" >}}

{{< thm kind="algorithm" note="UCB" label="alg:regret-ucb" >}}
1. Pull each arm once.
2. For $t = k + 1, \dots, T$: pull $a_t \in \operatorname{argmax}_i\bigl[\hat\mu_{t-1}(i) + \sqrt{2\log T/n_{t-1}(i)}\bigr]$.
{{< /thm >}}

{{< theorem note="Regret of UCB" label="thm:regret-ucb" >}}
UCB satisfies $R_T \le \sum_{i:\Delta_i > 0}\Bigl(\frac{8\log T}{\Delta_i} + \Delta_i\Bigr) + \frac2T$, and, independently of the gaps, $R_T = O\bigl(\sqrt{kT\log T}\bigr)$.
{{< /theorem >}}

{{< proof >}}
On $G$, if UCB pulls a suboptimal arm $i$ at round $t > k$, then $\mu_i + 2\lambda_{t-1}(i) \ge \mathrm{UCB}_{t-1}(i) \ge \mathrm{UCB}_{t-1}(a^*) \ge \mu^*$: optimism makes the best arm look at least as good as it is, so a chosen arm must have a confidence radius at least half its gap, $\lambda_{t-1}(i) \ge \Delta_i/2$, which requires $n_{t-1}(i) \le 8\log T/\Delta_i^2$. At the last round $t$ in which arm $i$ is pulled, $n_T(i) = n_{t-1}(i) + 1 \le 8\log T/\Delta_i^2 + 1$, and {{< eqref "eq:regret-decomposition" >}} gives the first bound, the bad event adding at most $T\cdot 2/T^2$. For the second, split the arms at a threshold $\Delta$: arms with $\Delta_i < \Delta$ cost at most $T\Delta$ in total, the others at most $8k\log T/\Delta + k$ on $G$, and the bad event adds at most $2/T$; with $\Delta = \sqrt{8k\log T/T}$ the total is at most $2\sqrt{8kT\log T} + k + 2/T = O(\sqrt{kT\log T})$, since $k \le T$.
{{< /proof >}}

The instance-dependent bound matches the Lai–Robbins rate $\log T/\Delta_i$ up to the constant, and the minimax bound matches $\sqrt{kT}$ up to $\sqrt{\log T}$. Optimism is the mechanism: an arm that is pulled too little has a wide interval, an inflated index, and so gets pulled; an arm that is pulled enough has an index close to its mean and is abandoned if that mean is low.

### In Wolfram Language {#sec:regret-wl-ucb}

{{< marginnote >}}The threshold argument for the gap-free bound: minimizing $T\Delta + 8k\log T/\Delta$ over $\Delta$ gives $\Delta^* = \sqrt{8kL/T}$ and the leading term $2\sqrt{8kLT}$ of the bound, with $L = \log T$.{{< /marginnote >}}

```js
await show`With[{f = T \[CapitalDelta] + 8 k L/\[CapitalDelta]}, With[{ds = \[CapitalDelta] /. First[Solve[D[f, \[CapitalDelta]] == 0, \[CapitalDelta], PositiveReals]]}, Simplify[{ds, f /. \[CapitalDelta] -> ds}, T > 0 && k > 0 && L > 0]]]`
```

$$
\bigl(\Delta^*,\ \text{leading term}\bigr) =
\left\{2 \sqrt{2} \sqrt{\frac{k L}{T}},4 \sqrt{2} \sqrt{k L T}\right\}
$$

{{< fig src="images/rl-foundations/regret-bandits.svg" label="fig:regret-bandits" alt="Regret against rounds from 1 to 10000 on a logarithmic horizontal axis, for a two-armed Bernoulli bandit with means 0.5 and 0.4. All three curves stay near zero until about 100 rounds. A black curve for greedy then climbs steeply, reaching about 285 at 10000. A gray curve for explore-then-commit rises to 20 by round 400, the end of its exploration, then grows slowly to about 35. A blue curve for UCB grows steadily to about 90." short="Regret of greedy, explore-then-commit and UCB" >}}Expected regret of three algorithms on a two-armed Bernoulli bandit with means $0.5$ and $0.4$ (gap $0.1$), averaged over $200$ runs. Greedy, which pulls each arm once and then plays the best empirical mean (black), locks onto the worse arm in a sizable fraction of the runs and so has linear regret. Explore-then-commit with $M = 200$ pulls per arm (gray), tuned by hand to this gap and horizon, pays $20$ for exploration and then a little more for the runs in which it commits to the wrong arm. UCB (blue), which knows neither the gap nor which horizon it is tuned for beyond $\log T$ in its radius, keeps exploring at a logarithmic rate and ends near $90$ — more than the hand-tuned baseline here, but without any tuning, and it is the only one of the three whose regret is $O(\log T)$ on every instance.{{< /fig >}}

## Optimism in MDPs {#sec:regret-mdp}

The UCB principle extends to MDPs. Consider $K$ episodes of length $T$, each starting in a fixed state $s_1$, in an MDP with known transitions but unknown mean rewards $\mu(s, a) \in [0, 1]$, and, to keep the counting simple, a **layered** MDP, whose states record the time step, so that each pair $(s, a)$ is visited at most once per episode. Before episode $t$, with $n_t(s, a)$ the visits to $(s, a)$ in the previous episodes and $\hat\mu_t(s, a)$ the average of their rewards ($0$ if there are none), form the optimistic rewards $\bar R_t(s, a) = \hat\mu_t(s, a) + \lambda_t(s, a)$, with $\lambda_t(s, a) = \sqrt{2\log(K\lvert\mathcal{S}\rvert\lvert\mathcal{A}\rvert)/\max(n_t(s, a), 1)}$ (at least $1$ for unvisited pairs once $K\lvert\mathcal{S}\rvert\lvert\mathcal{A}\rvert \ge 2$), and play the policy $\pi_t$ optimal for them (computable, since the dynamics are known). The regret is $\sum_t\bigl(V^*(s_1) - V^{\pi_t}(s_1)\bigr)$.

{{< theorem note="UCB for MDPs with Known Dynamics" label="thm:regret-ucb-mdp" >}}
If $K\lvert\mathcal{S}\rvert\lvert\mathcal{A}\rvert \ge 2$, the expected regret over $K$ episodes is at most $4\sqrt{2KT\lvert\mathcal{S}\rvert\lvert\mathcal{A}\rvert L} + 2\lvert\mathcal{S}\rvert\lvert\mathcal{A}\rvert\sqrt{2L} + 2/K^2$, with $L = \log(K\lvert\mathcal{S}\rvert\lvert\mathcal{A}\rvert)$.
{{< /theorem >}}

{{< proof >}}
Let $G_t$ be the event that all confidence intervals used before episode $t$ hold; it is determined by the past, and by Hoeffding's inequality and a union bound over pairs and visit counts it fails with probability at most $2/(K\lvert\mathcal{S}\rvert\lvert\mathcal{A}\rvert)^3$. On $G_t$, $\bar R_t \ge \mu$, so by optimism $V^{\pi_t}(s_1 \mid \bar R_t) \ge V^{\pi^*}(s_1 \mid \bar R_t) \ge V^*(s_1 \mid \mu)$. Hence the regret of episode $t$ is at most $V^{\pi_t}(s_1 \mid \bar R_t) - V^{\pi_t}(s_1 \mid \mu) = \mathbb{E}^{\pi_t}[\sum_\tau(\bar R_t - \mu)(s_\tau, a_\tau)] \le \mathbb{E}^{\pi_t}[\sum_\tau 2\lambda_t(s_\tau, a_\tau)]$, an expectation over episode $t$ given the past. Taking expectations, the expected regret on the events $G_t$ is at most the expectation of the realized sum $\sum_t\sum_\tau 2\lambda_t(s^t_\tau, a^t_\tau)$, which we bound for every outcome. Regrouped by pairs — the $j$-th visit to $(s, a)$ has radius $\sqrt{2L/\max(j - 1, 1)}$ with $L = \log(K\lvert\mathcal{S}\rvert\lvert\mathcal{A}\rvert)$, because the layering allows at most one visit per episode — the total is at most $\sum_{s,a}2\sqrt{2L}\,\bigl(1 + 2\sqrt{N(s, a)}\bigr)$, with $N(s, a)$ the visits over all $K$ episodes; since $\sum_{s,a}N(s, a) = KT$, concavity of the square root bounds $\sum_{s,a}\sqrt{N(s, a)}$ by $\sqrt{\lvert\mathcal{S}\rvert\lvert\mathcal{A}\rvert KT}$. Off the events $G_t$ an episode costs at most $T$, adding at most $KT\cdot 2/(K\lvert\mathcal{S}\rvert\lvert\mathcal{A}\rvert)^3 \le 2/K^2$, since layering gives $\lvert\mathcal{S}\rvert \ge T$.{{< sidenote >}}The source states this bound with high probability; turning the conditional expectations into the realized sum then needs a martingale concentration step that adds a deviation term of order $T\sqrt{K\log(1/\delta)}$. The expected-regret form avoids it.{{< /sidenote >}}
{{< /proof >}}

With unknown transitions, optimism needs bonuses on the transitions too, or confidence sets over models. Hoeffding-type bonuses and $L_1$ confidence sets lose factors in $T$ or in the number of states per layer; *variance-aware* (Bernstein) bonuses reach the minimax regret $\tilde O(\sqrt{T^2\lvert\mathcal{S}\rvert\lvert\mathcal{A}\rvert K})$, where $\lvert\mathcal{S}\rvert$ already counts the $T$ layers — the bound of {{< xref "sec:mb-beyond" "full" >}} in its own notation.

## Best-Arm Identification {#sec:regret-bai}

Sometimes only the final choice matters — a recommendation after a testing phase. An arm is **$\varepsilon$-optimal** if $\mu_i \ge \mu^* - \varepsilon$, and an $(\varepsilon, \delta)$-PAC algorithm returns one with probability at least $1 - \delta$, using as few samples as possible. The naive algorithm samples every arm $m = \bigl\lceil\frac{2}{\varepsilon^2}\log\frac{2k}{\delta}\bigr\rceil$ times and returns the best empirical mean: all estimates are $\varepsilon/2$-accurate with probability $1 - \delta$, so the returned arm is $\varepsilon$-optimal, after $O\bigl(\frac{k}{\varepsilon^2}\log\frac{k}{\delta}\bigr)$ samples. The factor $\log k$ comes from the union bound, and it can be removed by eliminating arms in rounds.

{{< thm kind="algorithm" note="Median Elimination" label="alg:regret-median" >}}
**Input:** $\varepsilon, \delta > 0$. **Initialize:** $S_1 = \{1, \dots, k\}$, $\varepsilon_1 = \varepsilon/4$, $\delta_1 = \delta/2$.

1. For phases $l = 1, 2, \dots$ until $\lvert S_l\rvert = 1$:
   1. sample every arm of $S_l$ $\bigl\lceil\frac{4}{\varepsilon_l^2}\log\frac{3}{\delta_l}\bigr\rceil$ times, with fresh samples, and compute the averages $\hat\mu_i$;
   2. keep the arms whose average is at least the median: $S_{l+1} = \{i \in S_l : \hat\mu_i \ge \operatorname{median}_l\}$;
   3. $\varepsilon_{l+1} = \tfrac34\varepsilon_l$, $\delta_{l+1} = \delta_l/2$.
2. Return the remaining arm.
{{< /thm >}}

{{< theorem note="Median Elimination" label="thm:regret-median" >}}
Median elimination returns an $\varepsilon$-optimal arm with probability at least $1 - \delta$ after $O\bigl(\frac{k}{\varepsilon^2}\log\frac1\delta\bigr)$ samples.{{< cite "evendar2006" >}}
{{< /theorem >}}

{{< proof >}}
*One phase.* Let $a^*_l$ be a best arm of $S_l$, with mean $\mu^*_l$. With probability at least $1 - \delta_l/3$ its average is at least $\mu^*_l - \varepsilon_l/2$ (Hoeffding). Call an arm *bad* if its mean is below $\mu^*_l - \varepsilon_l$; on that event, a bad arm beats $a^*_l$'s average only if its own average exceeds its mean by $\varepsilon_l/2$, which has probability at most $\delta_l/3$. So the expected number of bad arms that beat $a^*_l$ is at most $\lvert S_l\rvert\delta_l/3$, and by Markov's inequality at least half of $S_l$ do so with probability at most $\frac23\delta_l$. Otherwise some arm that is not bad survives, because the survivors are half of $S_l$ and include every arm at least as good as $a^*_l$'s average. Hence, with probability $1 - \delta_l$, $\max_{S_{l+1}}\mu \ge \max_{S_l}\mu - \varepsilon_l$.

*All phases.* There are $\lceil\log_2 k\rceil$ phases, $\sum_l\delta_l \le \delta$ and $\sum_l\varepsilon_l \le \frac{\varepsilon}{4}\sum_{l \ge 0}(\tfrac34)^l = \varepsilon$, so the returned arm is $\varepsilon$-optimal with probability $1 - \delta$. The number of samples is $\sum_l\frac{k}{2^{l-1}}\cdot\frac{64}{\varepsilon^2}\bigl(\tfrac{16}{9}\bigr)^{l-1}\log\frac{3\cdot 2^l}{\delta}$, a geometric series of ratio $\tfrac89$ in which the $\log 2^l$ terms add a convergent $\sum_l l(\tfrac89)^l$, for a total of $O\bigl(\frac{k}{\varepsilon^2}\log\frac1\delta\bigr)$.
{{< /proof >}}

The source presents this algorithm under the name *sequential halving*; it is median elimination, a fixed-confidence method, while sequential halving is the fixed-budget algorithm of Karnin, Koren and Somekh, which also halves the arms in each round but with a given total number of samples and no $\varepsilon$.{{< cite "karnin2013" >}}{{< sidenote >}}The source's proof of the one-phase lemma also bounds the expected number of bad arms by a multiple of $\lvert\mathrm{Bad}\rvert$ itself and divides by it in Markov's inequality; the bound must be stated in terms of $\lvert S_l\rvert$, as above.{{< /sidenote >}}

{{< marginnote >}}The sample count of median elimination: the series $\sum_{l \ge 1}2^{1-l}(\tfrac{16}{9})^{l-1}\bigl(\log\tfrac3\delta + l\log 2\bigr)$, times $64k/\varepsilon^2$, summed in closed form — a constant times $\log(1/\delta)$ plus a constant.{{< /marginnote >}}

```js
await show`Simplify[Sum[2^(1 - l) (16/9)^(l - 1) (Log[3/\[Delta]] + l Log[2]), {l, 1, Infinity}]]`
```

$$
\textstyle\sum_l(\dots) =
9 \log \left(\frac{1536}{\delta }\right)
$$

## Beyond the Book {#sec:regret-beyond}

**Matching the lower bounds.** UCB's constant $8$ and its $\sqrt{\log T}$ excess are artifacts. KL-UCB, which builds its confidence bounds from the Kullback–Leibler divergence instead of Hoeffding's inequality, attains the Lai–Robbins bound {{< eqref "eq:regret-lai-robbins" >}} exactly for Bernoulli rewards,{{< cite "garivier2011" >}} and MOSS attains the minimax $\sqrt{kT}$ without the logarithm.{{< cite "audibert2009" >}} **Thompson sampling** — pull each arm with the posterior probability that it is the best, by sampling a mean for each arm from its posterior — dates from 1933 and is asymptotically optimal too, with excellent practical performance.{{< cite "thompson1933,agrawal2012,kaufmann2012" >}} For identification, Garivier and Kaufmann characterized the optimal fixed-confidence sample complexity by an optimization over alternative instances and achieved it with the *track-and-stop* strategy.{{< cite "garivier2016" >}}

**Beyond stochastic rewards.** If the rewards are chosen by an adversary, deterministic algorithms fail, but randomized ones such as EXP3, which samples arms by exponential weights on importance-weighted reward estimates, still achieve regret $O(\sqrt{kT\log k})$ against the best fixed arm.{{< cite "auer2002exp3" >}} With side information, *contextual bandits* choose an arm given a context; LinUCB, with linear rewards in features, was deployed for news recommendation.{{< cite "li2010" >}} Bandits are, in this sense, both the simplest reinforcement learning problem and a practical tool in their own right.{{< cite "slivkins2019" >}}

## Exercises {#sec:regret-exercises}

{{< thm kind="exercise" label="ex:regret-full-info" >}}
Show that with full information and two arms with gap $\Delta > 0$, the greedy rule's regret is at most $\Delta + 2/\Delta$ for every horizon.
{{< /thm >}}

{{< details summary="Solution" >}}
Greedy errs at round $t + 1$ only if $\hat\mu_t(2) \ge \hat\mu_t(1)$, that is, if the average of the $t$ independent variables $r_\tau(2) - r_\tau(1) + \Delta$, which have mean $0$ and lie in an interval of length $2$, is at least $\Delta$; Hoeffding's inequality gives probability at most $e^{-2t\Delta^2/2^2} = e^{-t\Delta^2/2}$. The first round, played before any reward is seen, costs at most $\Delta$, so $R_T \le \Delta + \sum_{t \ge 1}\Delta e^{-\Delta^2 t/2} \le \Delta + \int_0^\infty\Delta e^{-\Delta^2t/2}\,dt = \Delta + 2/\Delta$.{{< sidenote >}}The source applies Hoeffding's inequality for $[0, 1]$-valued variables to these differences, obtaining $e^{-2\Delta^2t}$ and the bound $1/(2\Delta)$; the range of the differences is $2$, which costs a factor $4$ in the exponent. It also omits the first round.{{< /sidenote >}}

{{< marginnote >}}$\int_0^\infty\Delta e^{-\Delta^2t/2}\,dt$, the integral bound on the series.{{< /marginnote >}}

```js
await show`Integrate[\[CapitalDelta] Exp[-\[CapitalDelta]^2 t/2], {t, 0, Infinity}, Assumptions -> \[CapitalDelta] > 0]`
```

$$
\int_0^\infty\Delta e^{-\Delta^2t/2}\,dt =
\frac{2}{\Delta }
$$
{{< /details >}}

{{< thm kind="exercise" label="ex:regret-ucb-pulls" >}}
In the proof of {{< xref "thm:regret-ucb" "full" >}}, why does it not matter that UCB uses $\log T$ rather than $\log t$ in its radius, and what changes if the horizon is unknown?
{{< /thm >}}

{{< details summary="Solution" >}}
With $\log T$, the good event holds simultaneously for all rounds with probability $1 - 2/T^2$, which is all the proof needs. If $T$ is unknown, one uses $\lambda_t(i) = \sqrt{2\log t/n_t(i)}$ (or the slightly larger $\sqrt{3\log t/n_t(i)}$); the confidence intervals now fail with probability about $t^{-3}$ at round $t$, a summable sequence, and the same argument, with a union bound over rounds, gives $\mathbb{E}[n_T(i)] \le 8\log T/\Delta_i^2 + O(1)$. This is the original UCB1 of Auer, Cesa-Bianchi and Fischer.
{{< /details >}}
