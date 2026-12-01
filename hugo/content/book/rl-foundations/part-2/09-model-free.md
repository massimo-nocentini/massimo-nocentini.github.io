---
title: "Learning without a Model"
linkTitle: "Model-Free Learning"
weight: 90
label: "ch:mf"
---

{{< newthought "An agent need not learn the model" />}} in order to act well: it can learn the value function directly. Model-free methods either average sampled returns, or replace each expectation of the dynamic programming operators by a single sampled transition and average the noise away by small steps.{{< cite "mannor2025,sutton2018" >}} This chapter builds them in order of sophistication: Q-learning on a deterministic system, where no averaging is needed; Monte Carlo evaluation, which averages complete returns; **stochastic approximation**, the theory of noisy fixed-point iterations that underlies everything else; and the **bootstrapping** methods built on it — TD(0), Q-learning, SARSA, and their multi-step versions — ending with off-policy evaluation by importance sampling.

## Q-Learning on a Deterministic System {#sec:mf-ddp}

On a deterministic system $s' = f(s, a)$ the optimal action-value function satisfies $Q^*(s, a) = r(s, a) + \gamma\max_{a'}Q^*(f(s, a), a')$, and each observed transition $(s_t, a_t, r_t, s'_t)$ yields one exact application of the right side at one pair:

$$
\hat Q_{t+1}(s_t, a_t) = r_t + \gamma\max_{a'}\hat Q_t(s'_t, a'), \qquad \hat Q_{t+1}(s, a) = \hat Q_t(s, a) \text{ otherwise}. \label{eq:mf-q-ddp}
$$

The estimate on the right is itself being learned, so the update pulls the algorithm up by its own **bootstrap**{{< index "bootstrapping" >}}; the discount factor makes this safe, because the uncertain part is shrunk by $\gamma$.

{{< theorem note="Q-Learning on a Deterministic System" label="thm:mf-q-ddp" >}}
If every pair $(s, a)$ is updated infinitely often, then $\hat Q_t \to Q^*$.
{{< /theorem >}}

{{< proof >}}
Let $\delta_t = \lVert\hat Q_t - Q^*\rVert_\infty$. At the updated pair, $\lvert\hat Q_{t+1}(s_t, a_t) - Q^*(s_t, a_t)\rvert = \gamma\lvert\max_{a'}\hat Q_t(s'_t, a') - \max_{a'}Q^*(s'_t, a')\rvert \le \gamma\delta_t$, and other pairs do not change, so $\delta_t$ never increases. Over any interval in which every pair is updated at least once, every pair ends with error at most $\gamma$ times the error at the start of the interval, so $\delta$ shrinks by $\gamma$; there are infinitely many disjoint such intervals.
{{< /proof >}}

The transitions can come from anywhere — Q-learning is **off-policy**{{< index "off-policy" >}}, and only requires that every pair keeps being tried. A common way to ensure it is the **$\varepsilon$-greedy** rule: with probability $1 - \varepsilon$ take an action maximizing $\hat Q_t(s_t, \cdot)$, otherwise a uniformly random one. It tries every action infinitely often at every state visited infinitely often, and hence every pair when the system is communicating or episodes restart across the states.

## Monte Carlo Evaluation {#sec:mf-mc}

To evaluate a policy $\pi$ in an episodic problem (in this section returns are undiscounted, $\gamma = 1$), the most direct estimate of $V^\pi(s)$ averages the returns observed after visits to $s$. **First-visit** Monte Carlo{{< index "Monte Carlo" >}} uses, in each episode, the return from the first visit to $s$; these returns are independent and unbiased. **Every-visit** Monte Carlo uses the returns from all visits, which are dependent and, as we will see, biased in small samples; it pools all of them, $\hat V(s) = \sum_{i,j}G_{i,j}/\sum_i n_i$, where $G_{i,j}$ is the return after the $j$-th of the $n_i$ visits to $s$ in episode $i$ (averaging the per-episode averages instead would stay biased even in the limit). Monte Carlo does not use the Markov property to compute its estimates — it averages what happens; without it, though, the average estimates the return given the distribution of histories at the first visit rather than a function of the state alone. It must wait for the end of the episode, and it learns nothing about a state from episodes that do not visit it.

{{< theorem note="Sample Complexity of First-Visit Monte Carlo" label="thm:mf-mc" >}}
Run $n$ episodes of $\pi$, each of length at most $T$ with rewards in $[0, 1]$, and call a state **$\alpha$-good** if an episode visits it with probability at least $\alpha$. If $n \ge 2m/\alpha$ with $m = \max\bigl(\frac{T^2}{2\lambda^2}\log\frac{4\lvert\mathcal{S}\rvert}{\delta},\ 4\log\frac{2\lvert\mathcal{S}\rvert}{\delta}\bigr)$, then with probability at least $1 - \delta$ the first-visit estimate is $\lambda$-accurate at every $\alpha$-good state.
{{< /theorem >}}

{{< proof >}}
An $\alpha$-good state is visited in at least $2m$ episodes on average; by the multiplicative Chernoff bound, it is visited in fewer than $m$ with probability at most $e^{-m/4} \le \delta/(2\lvert\mathcal{S}\rvert)$. Conditioned on any number $k \ge m$ of visiting episodes, the first-visit returns are independent, in $[0, T]$, with mean $V^\pi(s)$, so Hoeffding's inequality bounds the failure probability by $2e^{-2k\lambda^2/T^2} \le \delta/(2\lvert\mathcal{S}\rvert)$; a union bound over the states completes the proof.
{{< /proof >}}

The two estimators differ on a simple example. In a chain where state $s_1$ pays $1$ per step and moves to the terminal state with probability $p$, the return from $s_1$ is the episode length $\tau$, geometric with mean $V(s_1) = 1/p$. From the single episode $(s_1, s_1, s_1, s_1, \text{end})$, first visit estimates $4$; every visit averages $4, 3, 2, 1$ into $2.5$. First visit agrees with the **maximum-likelihood** model of the chain induced by $\pi$, which estimates $\hat p = 1/4$ from the four observed transitions and predicts $1/\hat p = 4$. This is no accident: the first-visit estimate of $s$ is the undiscounted value of $s$ in the maximum-likelihood chain fitted to the **reduced sample** of $s$ — the episodes that visit $s$, each with the prefix before its first visit dropped — because in that model the expected number of visits to each state $v$ equals its empirical frequency $n(v)/N$, and the value is then $\sum_v (n(v)/N)\hat r(v)$, the average return. Every visit, on the other hand, minimizes the squared error $\sum_{i,j}(\hat V(s) - G_{i,j})^2$, and its bias, which comes from the dependence between returns of the same episode, vanishes as the number of episodes grows.

### Monte Carlo Control {#sec:mf-mc-control}

To improve a policy without a model, Monte Carlo estimates $Q^\pi$ instead of $V^\pi$ and acts $\varepsilon$-greedily with respect to it, so that every action keeps being tried. An **$\varepsilon$-greedy policy** plays a preferred action $\bar a_s$ with probability $1 - \varepsilon + \varepsilon/\lvert\mathcal{A}\rvert$ and every other action with probability $\varepsilon/\lvert\mathcal{A}\rvert$.

{{< theorem note="Policy Improvement among ε-Greedy Policies" label="thm:mf-esoft" >}}
In a discounted problem, or an episodic one in which every policy is proper, if $\pi_1$ is $\varepsilon$-greedy and $\pi_2$ is $\varepsilon$-greedy with respect to $Q^{\pi_1}$, then $V^{\pi_2} \ge V^{\pi_1}$.
{{< /theorem >}}

{{< proof >}}
Let $\bar a_s$ maximize $Q^{\pi_1}(s, \cdot)$. Since $\pi_1(a \mid s) - \varepsilon/\lvert\mathcal{A}\rvert \ge 0$ and these numbers sum to $1 - \varepsilon$,

$$
\sum_a \pi_2(a \mid s)Q^{\pi_1}(s, a) = \frac{\varepsilon}{\lvert\mathcal{A}\rvert}\sum_a Q^{\pi_1}(s, a) + (1 - \varepsilon)Q^{\pi_1}(s, \bar a_s)
\ge \frac{\varepsilon}{\lvert\mathcal{A}\rvert}\sum_a Q^{\pi_1}(s, a) + \sum_a\Bigl(\pi_1(a \mid s) - \frac{\varepsilon}{\lvert\mathcal{A}\rvert}\Bigr)Q^{\pi_1}(s, a) = V^{\pi_1}(s),
$$

that is, $T^{\pi_2}V^{\pi_1} \ge V^{\pi_1}$; by monotonicity, as in {{< xref "lem:disc-improvement" "full" >}}, $V^{\pi_2} = \lim_k (T^{\pi_2})^k V^{\pi_1} \ge V^{\pi_1}$.
{{< /proof >}}

The iteration converges to the best $\varepsilon$-greedy policy, not to an optimal one; we quantify the loss below for SARSA.

## Stochastic Approximation {#sec:mf-sa}

Bootstrapping methods update an estimate toward a *noisy* sample of a fixed-point operator. Their analysis is that of the **stochastic approximation**{{< index "stochastic approximation" >}} iteration of Robbins and Monro,{{< cite "robbins1951" >}}

$$
X_{t+1} = X_t + \alpha_t\bigl(f(X_t) + \omega_t\bigr), \label{eq:mf-sa}
$$

where $f$ is the expected update and $\omega_t$ zero-mean noise. The step sizes, nonnegative and determined by the past, must be large enough for the iterates to travel anywhere and small enough to average the noise away: for each component $s$, counting only the rounds at which it is updated,

$$
\sum_t \alpha_t(s)\,\mathbb{1}[s_t = s] = \infty, \qquad \sum_t \alpha_t(s)^2\,\mathbb{1}[s_t = s] < \infty \quad \text{almost surely}. \label{eq:mf-robbins-monro}
$$

Two kinds of structure in $f$ guarantee convergence.

**Contraction.** In the asynchronous form used by tabular methods, only the component $s_t$ is updated at time $t$: $X_{t+1}(s_t) = (1 - \alpha_t)X_t(s_t) + \alpha_t\bigl((HX_t)(s_t) + \omega_t\bigr)$.

{{< theorem note="Stochastic Approximation with a Contraction" label="thm:mf-sa-contraction" >}}
Suppose the step sizes of every component satisfy {{< eqref "eq:mf-robbins-monro" >}} with probability one (so every component is updated infinitely often), the noise satisfies $\mathbb{E}[\omega_t \mid \text{past}] = 0$ and $\lvert\omega_t\rvert \le B$, and $H$ is a max-norm pseudo-contraction: $\lVert HX - X^* \rVert_\infty \le \gamma\lVert X - X^* \rVert_\infty$ for some $X^*$ and $\gamma < 1$. Then $X_t \to X^*$ with probability one. The same conclusion holds if the bound on the noise is replaced by $\mathbb{E}[\omega_t^2 \mid \text{past}] \le A + B\lVert X_t\rVert_\infty^2$.
{{< /theorem >}}

The proof works in phases.{{< cite "jaakkola1994,tsitsiklis1994,bertsekas1996" >}} If at the start of a phase $\lVert X_t - X^* \rVert \le D$, then without noise each component would move toward the box of radius $\gamma D$ around $X^*$ at a rate set by the step sizes; the noise, a martingale with bounded increments weighted by square-summable steps, has an accumulated effect that tends to zero; so after a long enough phase the error is below $\frac{1 + \gamma}{2}D$, and the radii shrink geometrically to zero.

**The ODE method.** When $X \mapsto X + f(X)$ is not a contraction, the iterates can still be compared with the ordinary differential equation $\dot\theta = f(\theta)$: on the time scale $\tau_t = \sum_{k<t}\alpha_k$, the noise averages out and the iterates follow the flow.{{< cite "borkar2000" >}}

{{< theorem note="The ODE Method" label="thm:mf-ode" >}}
Suppose {{< eqref "eq:mf-robbins-monro" >}} holds, $\mathbb{E}[\omega_t \mid \text{past}] = 0$ with $\mathbb{E}[\lVert\omega_t\rVert^2 \mid \text{past}] \le A + B\lVert X_t \rVert^2$, $f$ is Lipschitz, the ODE $\dot\theta = f(\theta)$ has a globally asymptotically stable equilibrium $X^*$, and the iterates remain bounded with probability one. Then $X_t \to X^*$ with probability one. If $f(X) = \mathbf{A}X + b$ is affine and every eigenvalue of $\mathbf{A}$ has negative real part, both the stability and the boundedness hold automatically.
{{< /theorem >}}

The two methods are not interchangeable. A contraction gives convergence without any boundedness assumption, while the ODE method covers updates that are stable without being contractions in the max norm or in any Euclidean norm with diagonal weights, as linear temporal-difference learning will be ({{< xref "ch:vfa" "full" >}}). (A stable linear iteration always contracts in *some* quadratic norm, given by a Lyapunov function, but that norm depends on the unknown matrix.) The stability theory of linear ODEs is in {{< xref "sec:toolkit-ode" "full" >}}.

### In Wolfram Language {#sec:mf-wl-sa}

{{< marginnote >}}A linear iteration $X_{t+1} = X_t + \alpha\mathbf{A}X_t$ that is not a Euclidean contraction: with $\alpha = 0.2$, the first step from $X_0 = (0, 1)$ lengthens the vector.{{< /marginnote >}}

```js
const saA = await show`{{-3, -3}, {21/10, 19/10}}`
```

$$
\mathbf{A} =
\left(
\begin{array}{cc}
 -3 & -3 \\
 \frac{21}{10} & \frac{19}{10} \\
\end{array}
\right)
$$

{{< marginnote >}}The lengths $\lVert X_1\rVert$ and $\lVert X_0 \rVert$, the eigenvalues of $\mathbf{A}$ (negative real part $-0.55$, so the ODE $\dot X = \mathbf{A}X$ is stable) and the spectral radius of $\mathbf{I} + 0.2\mathbf{A}$, below one: the iteration converges although the one-step map is not a contraction in the Euclidean norm, so individual steps can lengthen the iterate.{{< /marginnote >}}

```js
await show`{N[Norm[(IdentityMatrix[2] + 1/5 ${saA}) . {0, 1}], 4], Norm[{0, 1}], Eigenvalues[${saA}], N[Max[Abs[Eigenvalues[IdentityMatrix[2] + 1/5 ${saA}]]], 4]}`
```

$$
\bigl(\lVert X_1\rVert,\ \lVert X_0\rVert,\ \operatorname{eig}\mathbf{A},\ \rho(\mathbf{I} + 0.2\mathbf{A})\bigr) =
\left\{1.505,1,\left\{\frac{1}{20} \left(-11+i \sqrt{119}\right),\frac{1}{20} \left(-11-i \sqrt{119}\right)\right\},0.8967\right\}
$$

The step-size conditions say nothing about *speed*, and the popular choice $\alpha_n = 1/n$ can be very slow. Consider a single state and action with reward $0$ and $\hat Q_0 = 1$: the noiseless update is $\hat Q_n = (1 - \alpha_n(1 - \gamma))\hat Q_{n-1}$.{{< cite "evendar2003" >}}

{{< marginnote >}}With $\alpha_n = 1/n$, $\hat Q_n = \prod_{i=1}^n(1 - (1 - \gamma)/i)$ in closed form, with the Pochhammer symbol $(\gamma)_n = \Gamma(\gamma + n)/\Gamma(\gamma)$.{{< /marginnote >}}

```js
const qLin = await show`Product[1 - (1 - \[Gamma])/i, {i, 1, n}]`
```

$$
\hat Q_n =
\frac{(\gamma )_n}{n!}
$$

{{< marginnote >}}Its decay rate: $\hat Q_n\,n^{1-\gamma}$ tends to $1/\Gamma(\gamma)$. So $\hat Q_n \approx n^{-(1-\gamma)}$, and reaching accuracy $\varepsilon$ takes about $\varepsilon^{-1/(1-\gamma)}$ updates — $10^{20}$ for $\varepsilon = 0.01$ and $\gamma = 0.9$.{{< /marginnote >}}

```js
await show`Limit[${qLin} n^(1 - \[Gamma]), n -> Infinity, Assumptions -> 0 < \[Gamma] < 1]`
```

$$
\lim_{n\to\infty}\hat Q_n\,n^{1-\gamma} =
\frac{1}{\Gamma (\gamma )}
$$

{{< fig src="images/rl-foundations/mf-stepsize.svg" label="fig:mf-stepsize" alt="A log-log plot of the error against the number of updates from 1 to one million. A black line for step size 1 over n descends very slowly, still above 0.2 at one million. A blue curve for step size 1 over n to the two thirds bends downward, passing one thousandth near ten thousand updates and one millionth near a hundred thousand." short="Linear versus polynomial step sizes" >}}The error $\hat Q_n$ of the noiseless update $\hat Q_n = (1 - \alpha_n(1 - \gamma))\hat Q_{n-1}$ from $\hat Q_0 = 1$ with $\gamma = 0.9$, for $\alpha_n = 1/n$ (black), which decays like $n^{-0.1}$, and $\alpha_n = n^{-2/3}$ (blue), which decays like $\exp(-3(1-\gamma)n^{1/3})$. Both satisfy the Robbins–Monro conditions.{{< /fig >}}

With $\alpha_n = n^{-\theta}$ and $\tfrac12 < \theta < 1$ the product behaves like $\exp\bigl(-\frac{1 - \gamma}{1 - \theta}n^{1-\theta}\bigr)$, and accuracy $\varepsilon$ takes only polylogarithmically many updates in $1/\varepsilon$; both choices satisfy {{< eqref "eq:mf-robbins-monro" >}}.

## Temporal-Difference Learning {#sec:mf-td}

Policy evaluation by bootstrapping replaces the expectation in $V^\pi = T^\pi V^\pi$ by one sampled transition. Given $(s_t, a_t, r_t, s_{t+1})$ with $a_t \sim \pi(\cdot \mid s_t)$, **TD(0)**{{< index "TD(0)" >}} updates

$$
\hat V_{t+1}(s_t) = \hat V_t(s_t) + \alpha_t(s_t)\,\Delta_t, \qquad \Delta_t = r_t + \gamma\hat V_t(s_{t+1}) - \hat V_t(s_t), \label{eq:mf-td}
$$

where $\Delta_t$ is the **temporal difference**: the error between the old prediction and a one-step-better one.{{< cite "sutton1988" >}}

{{< theorem note="Convergence of TD(0)" label="thm:mf-td" >}}
If rewards are bounded, $\lvert r_t \rvert \le R_{\max}$, and the step sizes lie in $[0, 1]$ and satisfy {{< eqref "eq:mf-robbins-monro" >}} for every state, then $\hat V_t \to V^\pi$ with probability one.
{{< /theorem >}}

{{< proof >}}
Write the update as $\hat V_{t+1}(s_t) = (1 - \alpha_t)\hat V_t(s_t) + \alpha_t\bigl((T^\pi\hat V_t)(s_t) + \omega_t\bigr)$ with $\omega_t = r_t + \gamma\hat V_t(s_{t+1}) - (T^\pi\hat V_t)(s_t)$, which has conditional mean zero. It is bounded: each update is a convex combination of $\hat V_t(s_t)$ and $r_t + \gamma\hat V_t(s_{t+1})$, so by induction $\lVert\hat V_t\rVert_\infty \le \max(\lVert\hat V_0\rVert_\infty, R_{\max}/(1 - \gamma))$, and $\lvert\omega_t\rvert$ is at most twice that bound plus $R_{\max}$. $T^\pi$ is a $\gamma$-contraction ({{< xref "thm:disc-contraction" "full" >}}), so {{< xref "thm:mf-sa-contraction" "full" >}} applies.
{{< /proof >}}

What does TD(0) learn from a *fixed* batch of data? Store the transitions in a **replay buffer**{{< index "replay buffer" >}} and replay them, uniformly, until convergence. At the limit the expected temporal difference is zero at every state in the buffer, $\hat V(s) = \hat r(s) + \gamma\sum_{s'}\hat p(s' \mid s)\hat V(s')$: batch TD(0) computes the value in the **maximum-likelihood chain** of the data (the maximum-likelihood MDP, when $\pi$ is deterministic) — the certainty-equivalence estimate of {{< xref "ch:mb" "full" >}}, without ever building the model. Monte Carlo, in contrast, fits a separate model to the reduced sample of each state, and so ignores what the other states' data say. In the example below, from Sutton and Barto (undiscounted, $\gamma = 1$), eight episodes are observed: $A \to B$ (reward $0$) $\to$ end (reward $0$) once, $B \to$ end with reward $0$ once and with reward $1$ six times. Monte Carlo estimates $\hat V(A) = 0$ from the single episode through $A$; TD(0), which uses that $A$ always leads to $B$, estimates $\hat V(A) = \hat V(B) = 3/4$.

{{< marginnote >}}The fixed point of batch TD(0) on the eight episodes: the expected temporal difference at $A$ and at $B$, over the transitions stored for each state, set to zero.{{< /marginnote >}}

```js
await show`Solve[{(0 + vB - vA) == 0, (1/8) ((0 + 0 - vB) + 6 (1 + 0 - vB) + (0 + 0 - vB)) == 0}, {vA, vB}]`
```

$$
\left\{\left\{\text{vA}\to \frac{3}{4},\text{vB}\to \frac{3}{4}\right\}\right\}
$$

When some states are rarely visited, the difference is a matter of sample complexity: Monte Carlo needs many visits to *each* state, while TD needs many visits to the states that determine its value and only *some* data at the rare state, to know where it leads — provided the rare state's own reward and transition have little variance, while the noise is downstream.

### Q-Learning {#sec:mf-q}

**Q-learning**{{< index "Q-learning" >}} applies the same idea to the optimality equation:{{< cite "watkins1992" >}}

$$
\hat Q_{t+1}(s_t, a_t) = \hat Q_t(s_t, a_t) + \alpha_t(s_t, a_t)\Bigl[r_t + \gamma\max_{a'}\hat Q_t(s_{t+1}, a') - \hat Q_t(s_t, a_t)\Bigr]. \label{eq:mf-q}
$$

{{< theorem note="Convergence of Q-Learning" label="thm:mf-q" >}}
If rewards are bounded and every pair is updated infinitely often with step sizes in $[0, 1]$ satisfying {{< eqref "eq:mf-robbins-monro" >}}, then $\hat Q_t \to Q^*$ with probability one.
{{< /theorem >}}

{{< proof >}}
The operator $(Hq)(s, a) = r(s, a) + \gamma\sum_{s'}p(s' \mid s, a)\max_{a'}q(s', a')$ has $Q^*$ as fixed point and is a $\gamma$-contraction in the max norm, because a maximum is 1-Lipschitz ({{< xref "thm:disc-contraction" "full" >}}). The sampled target $r_t + \gamma\max_{a'}\hat Q_t(s_{t+1}, a')$ equals $(H\hat Q_t)(s_t, a_t)$ plus zero-mean noise, bounded because $\hat Q_t$ stays bounded by the same convex-combination argument as for TD(0), so {{< xref "thm:mf-sa-contraction" "full" >}} applies.
{{< /proof >}}

Because it is off-policy, Q-learning can learn from any stored transition: a replay buffer can hold all past experience and each transition can be reused many times, which is the basis of the deep Q-network of {{< xref "ch:vfa" "full" >}}. In undiscounted episodic problems ($\gamma = 1$) the target is $r_t$ when $s_{t+1}$ is terminal, the value of the goal being zero, and convergence requires that every policy terminates.

### SARSA {#sec:mf-sarsa}

An on-policy agent must also decide how to act. **SARSA**{{< index "SARSA" >}} learns the values of the policy it follows, from the quintuple $(s_t, a_t, r_t, s_{t+1}, a_{t+1})$:{{< cite "rummery1994" >}}

$$
\hat Q_{t+1}(s_t, a_t) = \hat Q_t(s_t, a_t) + \alpha_t(s_t, a_t)\bigl[r_t + \gamma\hat Q_t(s_{t+1}, a_{t+1}) - \hat Q_t(s_t, a_t)\bigr], \qquad a_{t+1} \sim \pi(\cdot \mid s_{t+1}; \hat Q_t). \label{eq:mf-sarsa}
$$

Acting greedily is dangerous: with a single state, two Bernoulli actions of means $1/3$ and $3/4$ and initial estimates $0.01$ and $0$, the greedy agent plays the first action, sees its estimate stay positive, and never tries the second. Exploration must be built in — $\varepsilon$-greedy, or **softmax** $\pi(a \mid s) \propto e^{\beta Q(s, a)}$ with an inverse temperature $\beta$ that grows slowly. With a fixed $\varepsilon$, bounded rewards, every pair visited infinitely often and step sizes as in {{< eqref "eq:mf-robbins-monro" >}}, SARSA converges to the fixed point $Q^{*,\varepsilon}$ of the operator

$$
(T^{*,\varepsilon}q)(s, a) = r(s, a) + \gamma\,\mathbb{E}_{s'}\Bigl[(1 - \varepsilon)\max_{a'}q(s', a') + \frac{\varepsilon}{\lvert\mathcal{A}\rvert}\sum_{b}q(s', b)\Bigr],
$$

again a $\gamma$-contraction, and the price of the fixed exploration rate is small.

{{< theorem note="Near-Optimality of ε-Greedy SARSA" label="thm:mf-sarsa" >}}
Let rewards lie in $[0, R_{\max}]$ and $V_{\max} = R_{\max}/(1 - \gamma)$. Then $0 \le Q^* - Q^{*,\varepsilon} \le \frac{\varepsilon\gamma V_{\max}}{1 - \gamma}$, and the $\varepsilon$-greedy policy $\pi_\varepsilon$ with respect to $Q^{*,\varepsilon}$ satisfies

$$
V^{\pi_\varepsilon} \ge V^* - \frac{2\varepsilon\gamma V_{\max}}{(1 - \gamma)^2} - \frac{\varepsilon R_{\max}}{(1 - \gamma)(1 - \gamma(1 - \varepsilon))}.
$$
{{< /theorem >}}

{{< proof >}}
*The fixed points.* $T^{*,\varepsilon}q \le T^*q$ because an average is at most a maximum, so $Q^{*,\varepsilon} \le Q^*$. With $\Delta = \lVert Q^* - Q^{*,\varepsilon}\rVert_\infty$, and $Q^{*,\varepsilon}$ taking values in $[0, V_{\max}]$,
$Q^* - Q^{*,\varepsilon} = \gamma\,\mathbb{E}_{s'}\bigl[\max Q^* - \max Q^{*,\varepsilon} + \varepsilon(\max Q^{*,\varepsilon} - \operatorname{avg}Q^{*,\varepsilon})\bigr] \le \gamma\Delta + \gamma\varepsilon V_{\max}$, so $\Delta \le \varepsilon\gamma V_{\max}/(1 - \gamma)$.

*The greedy policy.* If $\lVert Q - Q^* \rVert_\infty \le \Delta$ and $\pi$ is greedy for $Q$, then $Q^*(s, \pi(s)) \ge Q^*(s, a^*) - 2\Delta$, that is $T^\pi V^* \ge V^* - 2\Delta$, and iterating, $V^\pi \ge V^* - 2\Delta/(1 - \gamma)$.

*The exploration.* Let $\pi_\varepsilon$ play $\pi$ with probability $1 - \varepsilon$ and something else otherwise. Couple the two policies so that they act identically until $\pi_\varepsilon$ first deviates; the actions at times $0, \dots, t$ all agree with probability $(1 - \varepsilon)^{t+1}$, and only after a deviation can the rewards differ, by at most $R_{\max}$ each. Hence $\lvert V^{\pi_\varepsilon} - V^\pi\rvert \le R_{\max}\sum_t\gamma^t\bigl(1 - (1 - \varepsilon)^{t+1}\bigr) = \frac{\varepsilon R_{\max}}{(1 - \gamma)(1 - \gamma(1 - \varepsilon))}$. Adding the three bounds proves the theorem.
{{< /proof >}}

The bound is linear in $\varepsilon$, so a small fixed exploration rate costs little; with $\varepsilon_n \to 0$ slowly enough that every state–action pair is still visited infinitely often ("greedy in the limit with infinite exploration"), SARSA converges to $Q^*$ itself.{{< cite "singh2000" >}}{{< sidenote >}}The source's perturbation bound has $\varepsilon\gamma R_{\max}$ in the numerator, which vanishes at $\gamma = 0$, where the immediate reward alone already differs by up to $\varepsilon R_{\max}$: its proof uses $(1 - \varepsilon)^t$ for the probability of agreeing up to time $t$, which should be $(1 - \varepsilon)^{t+1}$, since the action at time $t$ must also agree. Its bound on the fixed points estimates $Q^{*,\varepsilon} - Q^*$, which is never positive, instead of $Q^* - Q^{*,\varepsilon}$.{{< /sidenote >}}

{{< marginnote >}}The coupling sum $\sum_t\gamma^t(1 - (1 - \varepsilon)^{t+1})$ in closed form, minus $\varepsilon/((1 - \gamma)(1 - \gamma(1 - \varepsilon)))$: zero.{{< /marginnote >}}

```js
await show`Simplify[Sum[\[Gamma]^t (1 - (1 - \[Epsilon])^(t + 1)), {t, 0, Infinity}, Assumptions -> 0 < \[Gamma] < 1 && 0 < \[Epsilon] < 1] - \[Epsilon]/((1 - \[Gamma]) (1 - \[Gamma] (1 - \[Epsilon])))]`
```

$$
\text{coupling sum} - \text{bound} =
0
$$

## Multi-Step Methods {#sec:mf-multistep}

TD(0) looks one step ahead and Monte Carlo to the end. Let $\lambda \in [0, 1)$. In between, the **$n$-step return** $R^{(n)}_t = \sum_{i<n}\gamma^i r_{t+i} + \gamma^n\hat V(s_{t+n})$ corresponds to the operator $(T^\pi)^n$, a $\gamma^n$-contraction, and its error telescopes into one-step temporal differences, $R^{(n)}_t - \hat V(s_t) = \sum_{i<n}\gamma^i\Delta_{t+i}$ (for a fixed $\hat V$). **TD($\lambda$)**{{< index "TD(lambda)" >}} averages all of them with weights $(1 - \lambda)\lambda^{n-1}$:

$$
\hat V(s_t) \leftarrow \hat V(s_t) + \alpha\Bigl[(1 - \lambda)\sum_{n \ge 1}\lambda^{n-1}R^{(n)}_t - \hat V(s_t)\Bigr] = \hat V(s_t) + \alpha\sum_{k \ge t}(\gamma\lambda)^{k-t}\Delta_k. \label{eq:mf-td-lambda-forward}
$$

The parameter $\lambda$ belongs to the algorithm, not to the problem: $\lambda = 0$ is TD(0), the limit $\lambda \to 1$ is every-visit Monte Carlo on finite episodes, and intermediate values usually learn fastest. This **forward view** needs the future. The **backward view** distributes each temporal difference, as it arrives, to all past visits through an **eligibility trace**{{< index "eligibility trace" >}}:

$$
e_t(s) = \gamma\lambda\,e_{t-1}(s) + \mathbb{1}[s = s_t], \quad e_{-1}(s) = 0, \qquad \hat V(s) \leftarrow \hat V(s) + \alpha\,e_t(s)\,\Delta_t \quad \text{for all } s. \label{eq:mf-traces}
$$

{{< theorem note="Forward and Backward Views" label="thm:mf-forward-backward" >}}
With $\hat V$ and a constant step size $\alpha$ held fixed during an episode (offline updating), the total backward update of each state equals its total forward update: $\sum_t \alpha\,e_t(s)\Delta_t = \sum_t \alpha\,\mathbb{1}[s_t = s]\sum_{k \ge t}(\gamma\lambda)^{k-t}\Delta_k$.
{{< /theorem >}}

{{< proof >}}
Substitute $e_k(s) = \sum_{t \le k}(\gamma\lambda)^{k-t}\mathbb{1}[s_t = s]$ and exchange the order of the double sum over $t \le k$.
{{< /proof >}}

When $\hat V$ changes within the episode the two views differ slightly; *true online* TD($\lambda$) modifies the trace so that the backward view reproduces an online forward view exactly.{{< cite "vanseijen2016" >}} SARSA($\lambda$) applies the same traces to state–action pairs.

{{< marginnote >}}The two views computed from their definitions on a symbolic four-step episode through states $s_1, s_2, s_1, s_3$ and then the terminal state, with symbolic rewards, values, $\gamma$, $\lambda$ and $\alpha$: the forward update of $s_1$ from the $\lambda$-returns at its visits at times $0$ and $2$ (the $n$-step returns, cut at the end of the episode), minus the backward update from the traces of {{< eqref "eq:mf-traces" >}} built by a fold: zero.{{< /marginnote >}}

```js
await show`With[{st = {1, 2, 1, 3, 4}, rw = Table[Subscript[r, k], {k, 0, 3}], v = Function[x, If[x == 4, 0, Subscript[V, x]]]}, With[{R = Function[{t, n}, Sum[\[Gamma]^i rw[[t + i + 1]], {i, 0, n - 1}] + \[Gamma]^n v[st[[t + n + 1]]]], G = Function[t, Sum[\[Gamma]^(i - t) rw[[i + 1]], {i, t, 3}]], d = Table[rw[[k + 1]] + \[Gamma] v[st[[k + 2]]] - v[st[[k + 1]]], {k, 0, 3}]}, With[{Rl = Function[t, (1 - \[Lambda]) Sum[\[Lambda]^(n - 1) R[t, n], {n, 1, 3 - t}] + \[Lambda]^(3 - t) G[t]], e = Rest[FoldList[Function[{e, k}, \[Gamma] \[Lambda] e + If[st[[k + 1]] == 1, 1, 0]], 0, Range[0, 3]]]}, Expand[\[Alpha] Sum[If[st[[t + 1]] == 1, Rl[t] - v[st[[t + 1]]], 0], {t, 0, 3}] - \[Alpha] e . d]]]]`
```

$$
\text{forward} - \text{backward} =
0
$$

## Off-Policy Evaluation and Importance Sampling {#sec:mf-offpolicy}

On-policy methods learn about the policy that generates the data; off-policy methods learn about another. Q-learning does so implicitly, because its target does not depend on the behavior. To evaluate a target policy $\pi$ from trajectories of a behavior policy $\pi_b$, reweight by **importance sampling**{{< index "importance sampling" >}}, $\mathbb{E}_{x \sim P}[f(x)] = \mathbb{E}_{x \sim Q}[\frac{P(x)}{Q(x)}f(x)]$. The transition probabilities cancel in the likelihood ratio of a trajectory, which is the product of the per-step ratios $\rho_t = \pi(a_t \mid s_t)/\pi_b(a_t \mid s_t)$:

$$
G^{\pi/\pi_b} = \Bigl(\prod_{t=1}^T\rho_t\Bigr)\sum_{t=1}^T r_t \quad\text{(Monte Carlo)}, \qquad
\rho_t\bigl(r_t + \gamma\hat V(s_{t+1})\bigr) \quad\text{(TD)}. \label{eq:mf-is}
$$

They require **coverage**: $\pi_b(a \mid s) > 0$ whenever $\pi(a \mid s) > 0$. The Monte Carlo weight gives an unbiased estimate of $V^\pi(s_1)$ (here undiscounted, over a horizon $T$); the TD target is unbiased for $(T^\pi\hat V)(s_t)$ and is used as $\hat V(s_t) \leftarrow \hat V(s_t) + \alpha\rho_t\Delta_t$. But the variance of a product of $T$ ratios can grow exponentially in $T$. If $\pi_b$ picks one of two actions uniformly and $\pi$ always picks the first, the trajectory weight is $2^T$ with probability $2^{-T}$ and $0$ otherwise: Monte Carlo needs about $2^T$ episodes to see one useful trajectory, while the per-step correction uses every step on which the actions agree.

{{< marginnote >}}The second moment of the Monte Carlo trajectory weight $\prod_t\rho_t$ for this pair of policies: $\mathbb{E}[\prod\rho_t^2] = \prod_t\mathbb{E}[\rho_t^2] = 2^T$, for $T = 1, 2, 5, 10$, while its mean is always one.{{< /marginnote >}}

```js
await show`Table[{Product[Sum[1/2 (If[a == 1, 1, 0]/(1/2))^2, {a, 2}], {t, T}], Product[Sum[1/2 If[a == 1, 1, 0]/(1/2), {a, 2}], {t, T}]}, {T, {1, 2, 5, 10}}]`
```

$$
\Bigl(\mathbb{E}\bigl[\textstyle\prod_t\rho_t^2\bigr],\ \mathbb{E}\bigl[\textstyle\prod_t\rho_t\bigr]\Bigr)_{T = 1, 2, 5, 10} =
\left(
\begin{array}{cc}
 2 & 1 \\
 4 & 1 \\
 32 & 1 \\
 1024 & 1 \\
\end{array}
\right)
$$

## Beyond the Book {#sec:mf-beyond}

**How many samples does Q-learning need?** With a generative model and rescaled linear step sizes, Li, Cai, Chen, Wei and Chi showed that Q-learning needs $\tilde\Theta\bigl(\frac{\lvert\mathcal{S}\rvert\lvert\mathcal{A}\rvert}{(1 - \gamma)^4\varepsilon^2}\bigr)$ samples to learn $Q^*$ to accuracy $\varepsilon \le 1$, with rewards in $[0, 1]$ — tight, and a factor $1/(1 - \gamma)$ worse than the minimax rate of {{< xref "sec:mb-avi" "full" >}} as soon as there are two actions, because the maximum in the target over-estimates when estimates are noisy.{{< cite "li2024" >}} Variance reduction, which recenters the targets on a reference function estimated from a larger batch, recovers the minimax rate.{{< cite "wainwright2019" >}} The over-estimation bias also hurts in practice, and *double Q-learning*, which selects the maximizing action with one estimate and evaluates it with another, eliminates it, at the cost of a slight under-estimation.{{< cite "vanhasselt2010" >}}

**Finite-time analyses.** The asymptotic theorems of {{< xref "sec:mf-sa" "full" >}} say nothing about rates. Modern analyses give non-asymptotic bounds for TD learning and linear stochastic approximation with Markovian samples, in which the mixing time of {{< xref "sec:mc-mixing" "full" >}} discounts the effective number of samples,{{< cite "bhandari2021,srikant2019" >}} and for asynchronous Q-learning along a single trajectory.{{< cite "qu2020" >}}

## Exercises {#sec:mf-exercises}

{{< thm kind="exercise" label="ex:mf-every-visit" >}}
In the geometric chain of {{< xref "sec:mf-mc" "full" >}}, show that the every-visit estimate from a single episode has expectation $(1/p + 1)/2$, and that pooling many episodes removes the bias.
{{< /thm >}}

{{< details summary="Solution" >}}
An episode of length $\tau$ visits $s_1$ $\tau$ times with returns $\tau, \tau - 1, \dots, 1$, whose average is $(\tau + 1)/2$, with expectation $(\mathbb{E}\tau + 1)/2 = (1/p + 1)/2$. Pooling $N$ episodes gives $\sum_i\tau_i(\tau_i + 1)/2 \big/ \sum_i\tau_i$, which converges almost surely to $\mathbb{E}[\tau(\tau + 1)/2]/\mathbb{E}[\tau] = 1/p$ by the law of large numbers (and in expectation, by uniform integrability).

{{< marginnote >}}With $\Pr(\tau = k) = (1 - p)^{k-1}p$: the expectation of the single-episode estimate, and the pooled limit $\mathbb{E}[\tau(\tau + 1)/2]/\mathbb{E}[\tau]$.{{< /marginnote >}}

```js
await show`Simplify[{Sum[(1 - p)^(k - 1) p (k + 1)/2, {k, 1, Infinity}], Sum[(1 - p)^(k - 1) p k (k + 1)/2, {k, 1, Infinity}]/Sum[(1 - p)^(k - 1) p k, {k, 1, Infinity}]}, 0 < p < 1]`
```

$$
\Bigl(\mathbb{E}\bigl[\tfrac{\tau + 1}{2}\bigr],\ \tfrac{\mathbb{E}[\tau(\tau + 1)/2]}{\mathbb{E}[\tau]}\Bigr) =
\left\{\frac{1+p}{2 p},\frac{1}{p}\right\}
$$
{{< /details >}}

{{< thm kind="exercise" label="ex:mf-polynomial" >}}
Show that with $\alpha_n = n^{-\theta}$, $\tfrac12 < \theta < 1$, the noiseless error $\prod_{i \le n}(1 - (1 - \gamma)i^{-\theta})$ is at most $\exp\bigl(-\frac{1 - \gamma}{1 - \theta}(n^{1-\theta} - 1)\bigr)$.
{{< /thm >}}

{{< details summary="Solution" >}}
Use $1 - x \le e^{-x}$ and $\sum_{i=1}^n i^{-\theta} \ge \int_1^{n+1}x^{-\theta}\,dx \ge \frac{n^{1-\theta} - 1}{1 - \theta}$. Accuracy $\varepsilon$ then needs only $n \approx \bigl(\frac{1 - \theta}{1 - \gamma}\log\frac1\varepsilon\bigr)^{1/(1-\theta)}$ updates, polylogarithmic in $1/\varepsilon$.

{{< marginnote >}}The integral lower bound for $\theta = 2/3$.{{< /marginnote >}}

```js
await show`Integrate[x^(-2/3), {x, 1, n + 1}, Assumptions -> n > 0]`
```

$$
\int_1^{n+1}x^{-2/3}\,dx =
3 \left(-1+\sqrt[3]{1+n}\right)
$$
{{< /details >}}
