---
title: "Monte Carlo Methods"
linkTitle: "Monte Carlo"
weight: 50
label: "ch:mc"
---

{{< newthought "Dynamic programming needs" />}} the full distribution $p(s', r \mid s, a)$; the methods of this chapter need only *episodes*. A value is an expected return, so it can be estimated the way any expectation is estimated: run the policy, record what happened, and average.{{< cite "sutton2018" >}} That idea, applied state by state, is all of Monte Carlo prediction. Turning it into a control method requires two more ingredients met in earlier chapters. From {{< xref "ch:bandits" "full" >}} comes the need to *keep exploring*, because an action that is never tried is never evaluated. From {{< xref "ch:dp" "full" >}} comes generalized policy iteration ({{< xref "sec:dp-gpi" "full" >}}), the alternation of evaluation and improvement that works even when neither is carried out completely. The new difficulty, and the theme of the second half of the chapter, is learning about one policy while behaving according to another. Its tool is importance sampling, and its two variants, ordinary and weighted, trade bias against variance in a way that will reappear in every off-policy method of the book.

Throughout, tasks are episodic and every episode terminates, so that every return $G_t = R_{t+1} + \gamma R_{t+2} + \dots + \gamma^{T-t-1}R_T$ is a finite sum ({{< eqref "eq:mdp-return" >}}). Monte Carlo methods change their estimates only at the end of an episode: they are incremental episode by episode, not step by step.

## Monte Carlo Prediction {#sec:mc-prediction}

Fix a policy $\pi$ and a state $s$. Each occurrence of $s$ in an episode is a **visit**{{< index "visit (to a state)" >}}; the first occurrence is the **first visit**. **First-visit Monte Carlo**{{< index "first-visit Monte Carlo" >}} estimates $v_\pi(s)$ by averaging the returns that follow first visits to $s$; **every-visit Monte Carlo**{{< index "every-visit Monte Carlo" >}} averages the returns that follow all visits.

{{< thm kind="algorithm" note="First-visit Monte Carlo prediction" label="alg:mc-first-visit" >}}
**Input:** a policy $\pi$. **Initialize:** $V(s) \in \mathbb{R}$ arbitrary and $N(s) \leftarrow 0$ for all $s \in \mathcal{S}$.

Loop for each episode:

1. Generate an episode following $\pi$: $S_0, A_0, R_1, S_1, \dots, S_{T-1}, A_{T-1}, R_T$.
2. $G \leftarrow 0$.
3. For $t = T-1, T-2, \dots, 0$:
   - $G \leftarrow \gamma G + R_{t+1}$;
   - if $S_t \notin \{S_0, \dots, S_{t-1}\}$: $N(S_t) \leftarrow N(S_t) + 1$ and $V(S_t) \leftarrow V(S_t) + \frac{1}{N(S_t)}\bigl[G - V(S_t)\bigr]$.

Every-visit Monte Carlo omits the test in step 3.
{{< /thm >}}

The backward loop computes all returns of an episode in one pass using $G_t = R_{t+1} + \gamma G_{t+1}$, and the update is the incremental sample average of {{< xref "ch:bandits" "full" >}}. Compared with the backup diagrams of {{< xref "ch:dp" "full" >}}, the Monte Carlo diagram is a single path: one sampled branch at every level, all the way to termination. Two consequences follow. First, the estimate of $V(s)$ never uses the estimate of any other state: Monte Carlo does not **bootstrap**{{< index "bootstrapping" >}}. Second, the cost of estimating one state is independent of the size of $\mathcal{S}$, so a few states of interest can be evaluated by starting many episodes there and ignoring the rest.{{< sidenote >}}This is the original use of the method. Kakutani (1945) observed that the solution of the Dirichlet problem at a point equals the expected boundary value hit by a Brownian motion started there; Sutton and Barto's soap-bubble example is a discrete version, in which the height of a soap film at a grid point is the average boundary height reached by a symmetric random walk.{{< /sidenote >}}

How good are the two estimators? The answer depends on a single fact: what happens after a visit to $s$ is distributed as an episode started in $s$, whatever happened before. This is the Markov property applied at a random time (a *stopping time*, since whether time $t$ is the $j$-th visit is decided by $S_0, \dots, S_t$).

{{< proposition note="First-visit and every-visit Monte Carlo" label="prop:mc-first-every" >}}
Suppose $\mathbb{E}_\pi[G_t^2 \mid S_t = s] < \infty$ and that $s$ is visited in infinitely many of the episodes.

1. The returns after first visits are independent and identically distributed with mean $v_\pi(s)$. Hence the first-visit estimate after $n$ first visits is **unbiased**, has variance $\sigma^2/n$ with $\sigma^2 = \operatorname{Var}_\pi[G_t \mid S_t = s]$, and converges to $v_\pi(s)$ with probability one.
2. Let $N_i$ be the number of visits to $s$ in episode $i$ and $\Sigma_i$ the sum of the returns after them, and suppose $\mathbb{E}[N_i] < \infty$. The every-visit estimate $\sum_{i \le n}\Sigma_i / \sum_{i \le n}N_i$ converges to $v_\pi(s)$ with probability one, but for finite $n$ it is in general **biased**.
{{< /proposition >}}

{{< proof >}}
(1) Episodes are independent, and within an episode the first visit is a stopping time; by the Markov property the return after it has the conditional law of $G_t$ given $S_t = s$, so its mean is $v_\pi(s)$. The sample mean of $n$ such variables has mean $v_\pi(s)$ and variance $\sigma^2/n$, and the strong law of large numbers gives convergence.

(2) Within one episode the returns after successive visits share a common tail and are dependent, which is why every-visit Monte Carlo is not a plain sample mean. The pairs $(\Sigma_i, N_i)$ are, however, independent across episodes, so by the strong law the ratio converges to $\mathbb{E}[\Sigma_i]/\mathbb{E}[N_i]$. The $j$-th visit, when it occurs, is again a stopping time, so the return after it has mean $v_\pi(s)$ and $\mathbb{E}[\Sigma_i] = \sum_{j \ge 1}\Pr\{N_i \ge j\}\,v_\pi(s) = \mathbb{E}[N_i]\,v_\pi(s)$. The limit is therefore $v_\pi(s)$. A ratio of averages is not the average of ratios, and the example below shows that its expectation differs from $v_\pi(s)$ for $n = 1$.
{{< /proof >}}

Singh and Sutton{{< cite "singh1996" >}} analyzed both estimators and showed that every-visit Monte Carlo can have *lower* mean squared error in the first few episodes despite its bias; every-visit is also the variant that extends to function approximation and eligibility traces ({{< xref "ch:vfa" "full" >}}, {{< xref "ch:traces" "full" >}}).

### In Wolfram Language {#sec:mc-wl-visits}

The cleanest example has a single nonterminal state that the policy leaves with probability $1 - p$ at each step, collecting reward $+1$ on every step, with $\gamma = 1$. The return from $s$ is the episode length $L$, a geometric random variable with $\Pr\{L = k\} = (1-p)p^{k-1}$, so $v_\pi(s) = \mathbb{E}[L]$. In one episode $s$ is visited $L$ times, with returns $L, L-1, \dots, 1$.

{{< marginnote >}}The distribution of the episode length $L$.{{< /marginnote >}}

```js
const geomPmf = await show`(1 - p) p^(k - 1)`
```

$$
\Pr\{L = k\} =
(1-p) p^{-1+k}
$$

{{< marginnote >}}The one-episode estimates: first visit gives $L$, every visit gives the mean of $L, L-1, \dots, 1$, that is $(L+1)/2$. Their expectations are $v_\pi(s) = 1/(1-p)$ and something smaller.{{< /marginnote >}}

```js
const geomEst = await show`FullSimplify[{Sum[${geomPmf} k, {k, 1, Infinity}], Sum[${geomPmf} (k + 1)/2, {k, 1, Infinity}]}, 0 < p < 1]`
```

$$
\bigl(\mathbb{E}[\text{first visit}],\ \mathbb{E}[\text{every visit}]\bigr) = \left\{\frac{1}{1-p},\frac{-2+p}{2 (-1+p)}\right\}
$$

{{< marginnote >}}With many episodes every visit converges to $\mathbb{E}[\Sigma]/\mathbb{E}[N]$, here $\mathbb{E}[L(L+1)/2]/\mathbb{E}[L]$: the bias disappears in the limit, as the proposition says.{{< /marginnote >}}

```js
const geomLimit = await show`FullSimplify[Sum[${geomPmf} k (k + 1)/2, {k, 1, Infinity}]/Sum[${geomPmf} k, {k, 1, Infinity}], 0 < p < 1]`
```

$$
\lim_{n \to \infty} \frac{\sum_{i \le n}\Sigma_i}{\sum_{i \le n} N_i} = \frac{\mathbb{E}[L(L+1)/2]}{\mathbb{E}[L]} = \frac{1}{1-p}
$$


## Action Values and Exploring Starts {#sec:mc-action-values}

With a model, state values suffice for control: one step of lookahead with $p$ turns $V$ into a greedy policy. Without a model, that lookahead is impossible, and the useful object is the action-value function $q_\pi(s, a)$, the expected return after taking $a$ in $s$ and following $\pi$ thereafter. Its Monte Carlo estimation is the same as before with pairs $(s, a)$ in place of states: a pair is visited when $s$ occurs and $a$ is taken there.

The trouble is that a deterministic $\pi$ takes only one action in each state, so the returns of all other actions are never observed and their estimates never improve. This is the exploration problem of {{< xref "ch:bandits" "full" >}}, now in every state at once. One remedy is to assume **exploring starts**{{< index "exploring starts" >}}: every episode begins in a pair $(S_0, A_0)$ chosen so that every pair has positive probability, after which $\pi$ is followed. In a simulator this costs nothing; in the real world it is rarely possible, and the rest of the chapter removes it in two different ways.

## Monte Carlo Control {#sec:mc-control}

Monte Carlo control is generalized policy iteration with Monte Carlo evaluation of $q_\pi$. The improvement step needs no model: given $q_{\pi_k}$, the greedy policy $\pi_{k+1}(s) \doteq \arg\max_a q_{\pi_k}(s, a)$ satisfies

$$
q_{\pi_k}\bigl(s, \pi_{k+1}(s)\bigr) = \max_a q_{\pi_k}(s, a) \ge \sum_a \pi_k(a \mid s)\,q_{\pi_k}(s, a) = v_{\pi_k}(s)
$$

for every $s$, so the policy improvement theorem ({{< xref "thm:dp-policy-improvement" "full" >}}) gives $v_{\pi_{k+1}} \ge v_{\pi_k}$, with equality only if both are optimal. Two idealizations make this argument airtight: exploring starts, and an infinite number of episodes per evaluation. The second one is dropped exactly as value iteration drops it in dynamic programming: evaluation is not completed, but merely advanced by one episode before the policy is improved at the states that episode visited. With exploring starts this gives **Monte Carlo ES**{{< index "Monte Carlo ES" >}}.

{{< thm kind="algorithm" note="Monte Carlo ES (exploring starts)" label="alg:mc-es" >}}
**Initialize:** $\pi(s) \in \mathcal{A}(s)$ arbitrary; $Q(s, a) \in \mathbb{R}$ arbitrary and $N(s, a) \leftarrow 0$ for all $s, a$.

Loop for each episode:

1. Choose $S_0, A_0$ so that every pair has positive probability; generate $S_0, A_0, R_1, \dots, S_{T-1}, A_{T-1}, R_T$ following $\pi$ from $S_1$ on.
2. $G \leftarrow 0$. For $t = T-1, \dots, 0$:
   - $G \leftarrow \gamma G + R_{t+1}$;
   - if the pair $(S_t, A_t)$ does not occur among $(S_0, A_0), \dots, (S_{t-1}, A_{t-1})$:
     $N(S_t, A_t) \leftarrow N(S_t, A_t) + 1$, $Q(S_t, A_t) \leftarrow Q(S_t, A_t) + \frac{1}{N(S_t, A_t)}\bigl[G - Q(S_t, A_t)\bigr]$, and $\pi(S_t) \leftarrow \arg\max_a Q(S_t, a)$.
{{< /thm >}}

Monte Carlo ES cannot settle on a suboptimal policy: if it did, $Q$ would converge to that policy's action values and the greedy step would change it. Yet, because the averages mix returns of many different policies, convergence to $q_*$ resisted proof for decades; Sutton and Barto call it one of the most fundamental open theoretical questions of the field.{{< sidenote >}}**Beyond Sutton and Barto (2018).** Bertsekas and Tsitsiklis had shown that a variant updating all pairs at different rates can fail, and Tsitsiklis (2002) proved convergence when all pairs are updated at the same rate and $\gamma < 1$. Wang, Yuan, Shao and Ross (ICLR 2022) proved almost sure convergence of the original algorithm for *optimal policy feed-forward* MDPs, in which no state is revisited within an episode under an optimal policy, with an induction based only on the strong law of large numbers; Liu (2020) treats undiscounted stochastic shortest path problems. The general case is still open.{{< /sidenote >}}{{< cite "tsitsiklis2002,wang2022,liu2020" >}} On blackjack, with 200 states and exploring starts that deal random cards, Monte Carlo ES finds a policy that matches Thorp's basic strategy except for one cell.

## On-Policy Control without Exploring Starts {#sec:mc-epsilon-soft}

The only general way to make sure every action is tried infinitely often is for the agent to keep trying them. **On-policy**{{< index "on-policy method" >}} methods evaluate and improve the very policy that generates the data, which must therefore remain exploratory; **off-policy**{{< index "off-policy method" >}} methods, treated next, evaluate one policy while following another.

A policy is **$\varepsilon$-soft**{{< index "epsilon-soft policy" >}} if $\pi(a \mid s) \ge \varepsilon/|\mathcal{A}(s)|$ for all $s$ and $a$. The **$\varepsilon$-greedy**{{< index "epsilon-greedy policy" >}} policy with respect to $q$ gives every action $\varepsilon/|\mathcal{A}(s)|$ and the rest, $1 - \varepsilon$, to a greedy action; among $\varepsilon$-soft policies it is the closest to greedy.

{{< thm kind="algorithm" note="On-policy first-visit Monte Carlo control" label="alg:mc-onpolicy-control" >}}
**Parameter:** $\varepsilon > 0$. **Initialize:** $\pi$ an arbitrary $\varepsilon$-soft policy; $Q(s, a)$ arbitrary, $N(s, a) \leftarrow 0$.

Loop for each episode:

1. Generate an episode following $\pi$.
2. $G \leftarrow 0$. For $t = T-1, \dots, 0$: $G \leftarrow \gamma G + R_{t+1}$, and if $(S_t, A_t)$ is a first visit,
   - update $Q(S_t, A_t)$ toward $G$ by the sample average, as in {{< xref "alg:mc-es" "full" >}};
   - $A^* \leftarrow \arg\max_a Q(S_t, a)$ (ties broken arbitrarily);
   - for all $a \in \mathcal{A}(S_t)$: $\pi(a \mid S_t) \leftarrow 1 - \varepsilon + \varepsilon/|\mathcal{A}(S_t)|$ if $a = A^*$, and $\varepsilon/|\mathcal{A}(S_t)|$ otherwise.
{{< /thm >}}

Generalized policy iteration only requires the policy to move *toward* the greedy one, and the next theorem says that moving to the $\varepsilon$-greedy policy is an improvement, ending only at the best $\varepsilon$-soft policy.

{{< theorem note="Policy improvement within ε-soft policies" label="thm:mc-epsilon-greedy" >}}
Let $\pi$ be $\varepsilon$-soft and let $\pi'$ be $\varepsilon$-greedy with respect to $q_\pi$. Then $v_{\pi'}(s) \ge v_\pi(s)$ for all $s$. Equality holds for all $s$ if and only if $\pi$ is optimal among the $\varepsilon$-soft policies.
{{< /theorem >}}

{{< proof >}}
Write $m = |\mathcal{A}(s)|$. Because $\pi$ is $\varepsilon$-soft, the numbers $w_a = \bigl(\pi(a \mid s) - \varepsilon/m\bigr)/(1 - \varepsilon)$ are nonnegative and sum to one, and a maximum dominates any weighted average:

$$
\begin{aligned}
&\sum_a \pi'(a \mid s)\,q_\pi(s, a) \\
&\quad= \frac{\varepsilon}{m}\sum_a q_\pi(s, a) + (1 - \varepsilon)\max_a q_\pi(s, a) \\
&\quad\ge \frac{\varepsilon}{m}\sum_a q_\pi(s, a) + (1 - \varepsilon)\sum_a w_a\,q_\pi(s, a) \\
&\quad= \sum_a \pi(a \mid s)\,q_\pi(s, a) = v_\pi(s).
\end{aligned} \label{eq:mc-eps-improve}
$$

The policy improvement theorem, which holds for stochastic policies, gives $v_{\pi'} \ge v_\pi$.

For the equality case, move the constraint into the environment. Let $\widetilde{\mathcal{M}}$ behave like the original MDP, except that when action $a$ is chosen, with probability $\varepsilon$ the environment replaces it by an action drawn uniformly from $\mathcal{A}(s)$. Choosing $a$ deterministically in $\widetilde{\mathcal{M}}$ is the same as playing the $\varepsilon$-soft policy with greedy mass on $a$ in the original MDP, and every $\varepsilon$-soft policy is a mixture of such choices, so the best that can be done in $\widetilde{\mathcal{M}}$ equals the best that can be done with $\varepsilon$-soft policies. The optimal value $\tilde v_*$ of $\widetilde{\mathcal{M}}$ is the unique solution of

$$
\begin{aligned}
\tilde v_*(s) = {}&(1 - \varepsilon)\max_a \sum_{s', r} p(s', r \mid s, a)\bigl[r + \gamma \tilde v_*(s')\bigr] \\
&+ \frac{\varepsilon}{m}\sum_a \sum_{s', r} p(s', r \mid s, a)\bigl[r + \gamma \tilde v_*(s')\bigr].
\end{aligned}
$$

If $v_{\pi'} = v_\pi$, then $\pi'$ is also $\varepsilon$-greedy with respect to $q_{\pi'} = q_\pi$, and the equality in the first line of {{< eqref "eq:mc-eps-improve" >}} becomes, after expanding $q_\pi$ with the dynamics, the same equation with $v_\pi$ in place of $\tilde v_*$. By uniqueness $v_\pi = \tilde v_*$. Conversely, if $v_\pi = \tilde v_*$ no $\varepsilon$-soft policy is better, so $v_{\pi'} = v_\pi$.
{{< /proof >}}

The theorem is a statement about exact action values; with Monte Carlo estimates it describes where generalized policy iteration is heading, not a step-by-step guarantee. The price of dropping exploring starts is visible in the statement: the method converges to the best policy *that still explores*, not to $\pi_*$. Off-policy learning removes that compromise.

### In Wolfram Language {#sec:mc-wl-epsilon}

The improvement inequality is checked on one state with three actions, ordered $q_1 \ge q_2 \ge q_3$. Any $\varepsilon$-soft policy has the form $\pi(a) = \varepsilon/3 + (1 - \varepsilon)\mu_a$ for a distribution $\mu$.

{{< marginnote >}}The $\varepsilon$-greedy policy $\pi'$, greedy with respect to $q$: action $1$.{{< /marginnote >}}

```js
const epsGreedy3 = await show`{\[Epsilon]/3 + 1 - \[Epsilon], \[Epsilon]/3, \[Epsilon]/3}`
```

$$
\pi' =
\left\{1-\frac{2 \epsilon }{3},\frac{\epsilon }{3},\frac{\epsilon }{3}\right\}
$$

{{< marginnote >}}The distribution $\mu$ of an arbitrary $\varepsilon$-soft policy $\pi = \varepsilon/3 + (1-\varepsilon)\mu$, written with $\mu_1 = 1 - \mu_2 - \mu_3$.{{< /marginnote >}}

```js
const epsMu = await show`{1 - Subscript[\[Mu], 2] - Subscript[\[Mu], 3], Subscript[\[Mu], 2], Subscript[\[Mu], 3]}`
```

$$
\mu = \left\{1-\mu _2-\mu _3,\mu _2,\mu _3\right\}
$$

{{< marginnote >}}The gain of $\pi'$ over $\pi$, $\sum_a (\pi'(a) - \pi(a))\,q_a$, divided by $1 - \varepsilon$: a sum of nonnegative terms.{{< /marginnote >}}

```js
const epsGain = await show`Collect[Simplify[((${epsGreedy3} - (\[Epsilon]/3 + (1 - \[Epsilon]) ${epsMu})) . {Subscript[q, 1], Subscript[q, 2], Subscript[q, 3]})/(1 - \[Epsilon])], {Subscript[\[Mu], 2], Subscript[\[Mu], 3]}, Factor]`
```

$$
\frac{\sum_a \bigl(\pi'(a) - \pi(a)\bigr)\,q_a}{1-\varepsilon} = \left(q_1-q_2\right) \mu _2+\left(q_1-q_3\right) \mu _3
$$


## Off-Policy Prediction via Importance Sampling {#sec:mc-importance-sampling}

All learning control methods face a dilemma: they want the values of optimal behavior, but must behave suboptimally to find it. The off-policy answer is to use two policies. The **target policy**{{< index "target policy" >}} $\pi$ is the one being learned about, possibly deterministic and greedy; the **behavior policy**{{< index "behavior policy" >}} $b$ generates the data and keeps exploring. For prediction, both are fixed and we want $v_\pi$ from episodes of $b$. This is possible only under **coverage**{{< index "coverage (off-policy)" >}}: $\pi(a \mid s) > 0$ must imply $b(a \mid s) > 0$, so that everything $\pi$ might do is seen sometimes.

Starting from $S_t$, the probability under $\pi$ of the remaining trajectory $A_t, S_{t+1}, R_{t+1}, A_{t+1}, \dots, S_T, R_T$ is

$$
\prod_{k=t}^{T-1}\pi(A_k \mid S_k)\,p(S_{k+1}, R_{k+1} \mid S_k, A_k),
$$

and the same with $b$ in place of $\pi$ under the behavior policy. Their ratio is the **importance-sampling ratio**{{< index "importance-sampling ratio" >}}

$$
\rho_{t:T-1} \doteq \frac{\prod_{k=t}^{T-1}\pi(A_k \mid S_k)\,p(S_{k+1}, R_{k+1} \mid S_k, A_k)}{\prod_{k=t}^{T-1}b(A_k \mid S_k)\,p(S_{k+1}, R_{k+1} \mid S_k, A_k)} = \prod_{k=t}^{T-1}\frac{\pi(A_k \mid S_k)}{b(A_k \mid S_k)}. \label{eq:mc-is-ratio}
$$

The unknown dynamics appear once upstairs and once downstairs and cancel: the ratio depends only on the two policies and the observed actions. This is what makes off-policy learning possible without a model.

{{< proposition note="Importance sampling corrects the expectation" label="prop:mc-is-unbiased" >}}
Under coverage, $\mathbb{E}_b[\rho_{t:T-1}\,G_t \mid S_t = s] = v_\pi(s)$, and $\mathbb{E}_b[\rho_{t:T-1} \mid S_t = s] = 1$.
{{< /proposition >}}

{{< proof >}}
Sum over the possible trajectories $\tau$ from $s$, writing $\Pr_\pi(\tau)$ and $\Pr_b(\tau)$ for their probabilities and $G(\tau)$ for the return. By {{< eqref "eq:mc-is-ratio" >}}, $\rho = \Pr_\pi(\tau)/\Pr_b(\tau)$ whenever $\Pr_b(\tau) > 0$, and coverage guarantees that every $\tau$ with $\Pr_\pi(\tau) > 0$ has $\Pr_b(\tau) > 0$. Hence

$$
\begin{aligned}
\mathbb{E}_b[\rho\,G] &= \sum_{\tau:\,\Pr_b(\tau) > 0} \Pr_b(\tau)\,\frac{\Pr_\pi(\tau)}{\Pr_b(\tau)}\,G(\tau) \\
&= \sum_{\tau} \Pr_\pi(\tau)\,G(\tau) = \mathbb{E}_\pi[G_t \mid S_t = s] = v_\pi(s),
\end{aligned}
$$

and the same computation with $G \equiv 1$ gives $\mathbb{E}_b[\rho] = 1$.
{{< /proof >}}

Number time steps consecutively across episodes, let $\mathcal{T}(s)$ be the set of times at which $s$ is visited (first visits only, for a first-visit method), and let $T(t)$ be the end of the episode containing $t$. Two estimators follow:

$$
V^{\mathrm{O}}(s) \doteq \frac{\sum_{t \in \mathcal{T}(s)}\rho_{t:T(t)-1}\,G_t}{|\mathcal{T}(s)|}, \qquad
V^{\mathrm{W}}(s) \doteq \frac{\sum_{t \in \mathcal{T}(s)}\rho_{t:T(t)-1}\,G_t}{\sum_{t \in \mathcal{T}(s)}\rho_{t:T(t)-1}}, \label{eq:mc-ordinary-weighted}
$$

**ordinary importance sampling**{{< index "ordinary importance sampling" >}} and **weighted importance sampling**{{< index "weighted importance sampling" >}} (with $V^{\mathrm{W}} = 0$ when the denominator vanishes). After a single first visit with ratio $\rho > 0$, the weighted estimate is the observed return itself, whose expectation is a behavior-policy quantity, not $v_\pi(s)$; the ordinary estimate is $\rho G$, unbiased but possibly ten times the observed return when $\rho = 10$.

{{< proposition note="Ordinary versus weighted importance sampling" label="prop:mc-ois-wis" >}}
Consider first-visit estimates from $n$ independent episodes, with $\rho_i$ and $G_i$ the ratio and return after the first visit to $s$ in episode $i$.

1. $V^{\mathrm{O}}_n$ is unbiased, with variance $\operatorname{Var}_b(\rho G)/n$, which is infinite whenever $\mathbb{E}_b[\rho^2 G^2] = \infty$.
2. $V^{\mathrm{W}}_n$ is biased for finite $n$ but consistent: $V^{\mathrm{W}}_n \to v_\pi(s)$ with probability one. If $|G| \le g_{\max}$, then $|V^{\mathrm{W}}_n| \le g_{\max}$ and its mean squared error tends to zero, even when $\operatorname{Var}_b(\rho) = \infty$.
3. If $\mathbb{E}_b[\rho^2(1 + G^2)] < \infty$, then $\sqrt{n}\,(V^{\mathrm{W}}_n - v_\pi(s))$ is asymptotically normal with variance $\mathbb{E}_b\bigl[\rho^2\,(G - v_\pi(s))^2\bigr]$, whereas $\operatorname{Var}_b(\rho G) = \mathbb{E}_b[\rho^2 G^2] - v_\pi(s)^2$.
{{< /proposition >}}

{{< proof >}}
(1) follows from {{< xref "prop:mc-is-unbiased" "full" >}} and independence. (2) Divide numerator and denominator by $n$; by the strong law they converge to $\mathbb{E}_b[\rho G] = v_\pi(s)$ and $\mathbb{E}_b[\rho] = 1$, and the ratio converges to $v_\pi(s)$. A weighted average with nonnegative weights lies between the smallest and the largest $G_i$, which gives the bound, and bounded convergence turns almost sure convergence into convergence of the mean squared error. (3) Write $V^{\mathrm{W}}_n - v_\pi = \frac{1}{n}\sum_i \rho_i(G_i - v_\pi) \big/ \frac{1}{n}\sum_i \rho_i$. The numerator is an average of independent terms with mean zero and variance $\mathbb{E}_b[\rho^2(G - v_\pi)^2]$, and the denominator tends to $1$; the central limit theorem and Slutsky's lemma finish the proof.
{{< /proof >}}

Item 3 explains why weighted importance sampling is "strongly preferred" in practice. Both estimators pay for the ratio $\rho^2$, but the weighted one pays it on the *centered* return $G - v_\pi$, so it is invariant to adding a constant to all rewards while the ordinary one is not. The ordinary estimator remains important because it is a plain average of unbiased terms, the form that extends to semi-gradient methods in {{< xref "ch:offpolicy-approx" "full" >}}. With every-visit counting both estimators are biased, and both remain consistent.{{< cite "precup2001" >}}

### In Wolfram Language {#sec:mc-wl-is}

The first check confirms the cancellation in {{< eqref "eq:mc-is-ratio" >}} for a two-step trajectory, with $p_1, p_2$ the probabilities of the two observed transitions and $\pi_k, b_k$ the probabilities of the two observed actions.

{{< marginnote >}}The trajectory probability under $\pi$ divided by the one under $b$: the transition factors $p_1, p_2$ cancel.{{< /marginnote >}}

```js
const rho2 = await show`With[{num = Subscript[\[Pi], 0]*Subscript[p, 1]*Subscript[\[Pi], 1]*Subscript[p, 2], den = Subscript[b, 0]*Subscript[p, 1]*Subscript[b, 1]*Subscript[p, 2]}, num/den]`
```

$$
\rho_{0:1} = \frac{\pi_0 p_1 \pi_1 p_2}{b_0 p_1 b_1 p_2} = \frac{\pi _0 \pi _1}{b_0 b_1}
$$

Next, the bias of the weighted estimator. Take a single state with two actions ending the episode with rewards $r_1, r_2$, target $\pi = (x, 1-x)$ and behavior $b = (y, 1-y)$, so that $v_\pi = x r_1 + (1-x) r_2$. With one episode the weighted estimate is the return, with bias $(y - x)(r_1 - r_2)$.

{{< marginnote >}}The behavior policy $b$ of the two-action example.{{< /marginnote >}}

```js
const banditB = await show`{y, 1 - y}`
```

$$
b =
\{y,1-y\}
$$

{{< marginnote >}}The importance-sampling ratio $\rho(a) = \pi(a)/b(a)$ of each action.{{< /marginnote >}}

```js
const banditRho = await show`{x, 1 - x}/${banditB}`
```

$$
\rho = \pi / b =
\left\{\frac{x}{y},\frac{1-x}{1-y}\right\}
$$

{{< marginnote >}}The return $G(a)$ of each action.{{< /marginnote >}}

```js
const banditG = await show`{Subscript[r, 1], Subscript[r, 2]}`
```

$$
G =
\left\{r_1,r_2\right\}
$$

{{< marginnote >}}Exact bias of $V^{\mathrm{W}}_2$: average the weighted estimate over the four equally structured outcomes of two episodes, weighted by their $b$-probabilities, and subtract $v_\pi$.{{< /marginnote >}}

```js
const wisBias2 = await show`Factor[Total[Map[Function[ij, Times @@ ${banditB}[[ij]]*(${banditRho}[[ij]] . ${banditG}[[ij]])/Total[${banditRho}[[ij]]]], Tuples[{1, 2}, 2]]] - (x Subscript[r, 1] + (1 - x) Subscript[r, 2])]`
```

$$
\mathbb{E}_b\bigl[V^{\mathrm{W}}_2\bigr] - v_\pi = -\frac{(x-y) \left(-x+2 x y-y^2\right) \left(r_1-r_2\right)}{-x-y+2 x y}
$$

{{< marginnote >}}The variance of a single ordinary importance-sampling term $\rho G$ in the same bandit. It vanishes only when $x = y$ or when the scaled returns $x r_1/y$ and $(1-x) r_2/(1-y)$ coincide.{{< /marginnote >}}

```js
const oisVar1 = await show`Factor[${banditB} . (${banditRho} ${banditG})^2 - (${banditB} . (${banditRho} ${banditG}))^2]`
```

$$
\operatorname{Var}_b(\rho G) = -\frac{\left(-x r_1+x y r_1+y r_2-x y r_2\right){}^2}{(-1+y) y}
$$

The bias of the weighted estimator shrinks with $n$ (it is halved, roughly, between one and two episodes when $x$ and $y$ are close), while the ordinary estimator's variance is fixed per episode. {{< xref "fig:mc-is-mse" "full" >}} compares the exact mean squared errors as functions of $n$ for a concrete case, computed by summing over the binomial number of times the first action is taken.

{{< fig src="images/reinforcement-learning/mc-is-mse.svg" label="fig:mc-is-mse" alt="Log-log plot of exact mean squared error against number of episodes from 1 to 200: ordinary importance sampling is a straight line 0.81 over n; weighted importance sampling starts at 0.41 and quickly falls below it, approaching 0.0324 over n; the squared bias of the weighted estimator falls much faster" short="Exact error of ordinary and weighted importance sampling" >}}Exact mean squared error of ordinary (black) and weighted (blue) importance sampling for the two-action bandit with $r_1 = 1$, $r_2 = 0$, target $\pi = (0.9, 0.1)$ and uniform behavior, so $v_\pi = 0.9$. The ordinary error is $0.81/n$. The weighted error starts at $0.41$ (the estimate is just the return) and approaches the delta-method value $\mathbb{E}_b[\rho^2(G - v_\pi)^2]/n = 0.0324/n$, twenty-five times smaller; the dashed gray curve is its squared bias, which falls faster than the variance and is a small part of the error after a few episodes.{{< /fig >}}

### Infinite Variance {#sec:mc-infinite-variance}

{{< example note="Infinite variance" label="exa:mc-infinite-variance" >}}
A single nonterminal state $s$ has two actions. *Right* terminates with reward $0$. *Left* returns to $s$ with probability $p$ and reward $0$, and terminates with probability $1 - p$ and reward $+1$; $\gamma = 1$. Sutton and Barto take $p = 0.9$, target $\pi(\text{left} \mid s) = 1$, so $v_\pi(s) = 1$, and uniform behavior. Ordinary importance sampling with first visits then fails to settle even after millions of episodes, while weighted importance sampling is exactly $1$ from the first episode that ends with *left*, since every return with nonzero weight equals $1$.
{{< /example >}}

The explanation is that $\rho G$ has infinite variance. Let us do the computation in general, with $\pi(\text{left}) = x$ and $b(\text{left}) = y$. An episode in which *left* is taken $k$ times without leaving and then once more to terminate has $b$-probability $(yp)^k\,y(1-p)$, ratio $(x/y)^{k+1}$ and return $1$; episodes ending with *right* have return $0$. So

$$
\begin{aligned}
\mathbb{E}_b[\rho G] &= \sum_{k \ge 0} (yp)^k\,y(1-p)\Bigl(\frac{x}{y}\Bigr)^{k+1}, \\
\mathbb{E}_b[\rho^2 G^2] &= \sum_{k \ge 0} (yp)^k\,y(1-p)\Bigl(\frac{x}{y}\Bigr)^{2k+2} \\
&= \frac{x^2(1-p)}{y}\sum_{k \ge 0}\Bigl(\frac{p\,x^2}{y}\Bigr)^k.
\end{aligned} \label{eq:mc-example-moments}
$$

{{< marginnote >}}The first moment: the series sums to $v_\pi(s) = x(1-p)/(1-xp)$, the probability of eventually terminating by *left* under $\pi$.{{< /marginnote >}}

```js
const loopMean = await show`Assuming[0 < x < 1 && 0 < y < 1 && 0 < p < 1, FullSimplify[Sum[(y p)^k y (1 - p) (x/y)^(k + 1), {k, 0, Infinity}]]]`
```

$$
\mathbb{E}_b[\rho G] = \frac{(-1+p) x}{-1+p x}
$$

{{< marginnote >}}The second moment is a geometric series in $p x^2/y$; Wolfram's convergence test returns the exact condition.{{< /marginnote >}}

```js
const loopConv = await show`SumConvergence[(p x^2/y)^k, k]`
```

$$
\sum_{k \ge 0}\Bigl(\frac{p x^2}{y}\Bigr)^k < \infty \iff \left| \frac{p x^2}{y}\right| <1
$$

{{< marginnote >}}For the book's numbers, $p\,x^2/y = 0.9/0.5 = 1.8$: the series diverges.{{< /marginnote >}}

```js
const loopConvBook = await show`SumConvergence[(p x^2/y)^k /. {p -> 9/10, x -> 1, y -> 1/2}, k]`
```

$$
\sum_{k \ge 0} 1.8^k < \infty \text{ is } \text{False}
$$

So the variance of the ordinary estimator is finite exactly when $p\,x^2 < y$. The behavior policy must take *left* more often than $p\,\pi(\text{left})^2$, which for $\pi(\text{left}) = 1$ means more often than the loop returns. The geometric growth of $\rho$ along a loop is the mechanism, and it is generic: long episodes make products of ratios explode. This **curse of horizon** motivates everything in {{< xref "sec:mc-return-structure" "full" >}} and {{< xref "sec:mc-beyond" "full" >}}.

## Incremental Implementation {#sec:mc-incremental}

On-policy and ordinary importance-sampling estimates are sample averages and use the incremental rule of {{< xref "ch:bandits" "full" >}}. The weighted average $V_n = \sum_{k<n} W_k G_k / \sum_{k<n} W_k$ of returns $G_k$ with weights $W_k$ needs a running sum of weights $C_n = \sum_{k \le n} W_k$:

$$
V_{n+1} = V_n + \frac{W_n}{C_n}\bigl[G_n - V_n\bigr], \qquad C_{n+1} = C_n + W_{n+1}, \qquad C_0 = 0. \label{eq:mc-incremental-wis}
$$

Indeed $C_n V_{n+1} = C_{n-1}V_n + W_n G_n$ is the definition, and dividing by $C_n = C_{n-1} + W_n$ gives {{< eqref "eq:mc-incremental-wis" >}}. The step size $W_n/C_n$ replaces the $1/n$ of plain averaging.

{{< marginnote >}}Fold the update over three returns with symbolic weights, starting from an arbitrary $V_1 = v_0$ and $C_0 = 0$: the first step overwrites $v_0$, and the result is the weighted average.{{< /marginnote >}}

```js
const incWis = await show`Together[First[Fold[Function[{vc, wg}, With[{c = vc[[2]] + wg[[1]]}, {vc[[1]] + wg[[1]]/c (wg[[2]] - vc[[1]]), c}]], {Subscript[v, 0], 0}, Table[{Subscript[W, k], Subscript[G, k]}, {k, 3}]]]]`
```

$$
V_4 = \frac{G_1 W_1+G_2 W_2+G_3 W_3}{W_1+W_2+W_3}
$$

{{< thm kind="algorithm" note="Off-policy Monte Carlo prediction (every visit, weighted)" label="alg:mc-offpolicy-prediction" >}}
**Input:** a target policy $\pi$. **Initialize:** $Q(s, a)$ arbitrary and $C(s, a) \leftarrow 0$ for all $s, a$.

Loop for each episode:

1. Choose any $b$ with coverage of $\pi$; generate an episode following $b$.
2. $G \leftarrow 0$, $W \leftarrow 1$.
3. For $t = T-1, \dots, 0$, while $W \ne 0$:
   - $G \leftarrow \gamma G + R_{t+1}$;
   - $C(S_t, A_t) \leftarrow C(S_t, A_t) + W$;
   - $Q(S_t, A_t) \leftarrow Q(S_t, A_t) + \frac{W}{C(S_t, A_t)}\bigl[G - Q(S_t, A_t)\bigr]$;
   - $W \leftarrow W\,\pi(A_t \mid S_t)/b(A_t \mid S_t)$.
{{< /thm >}}

The weight is updated *after* $Q(S_t, A_t)$: an action value conditions on $A_t$, so its ratio is $\rho_{t+1:T-1}$, not $\rho_{t:T-1}$. With $\pi = b$ every weight is $1$ and the algorithm is every-visit on-policy evaluation.

## Off-Policy Monte Carlo Control {#sec:mc-offpolicy-control}

For control, make the target policy greedy with respect to $Q$ and let the behavior policy be any soft policy, for instance $\varepsilon$-greedy with respect to the same $Q$. Since $\pi$ is deterministic, $\pi(A_t \mid S_t)$ is $1$ when the behavior action agrees with it and $0$ otherwise; in the second case the weight of every earlier step is zero and the episode can be abandoned.

{{< thm kind="algorithm" note="Off-policy Monte Carlo control" label="alg:mc-offpolicy-control" >}}
**Initialize:** $Q(s, a)$ arbitrary, $C(s, a) \leftarrow 0$, $\pi(s) \leftarrow \arg\max_a Q(s, a)$ (ties broken consistently).

Loop for each episode:

1. Choose any soft policy $b$; generate an episode following $b$.
2. $G \leftarrow 0$, $W \leftarrow 1$.
3. For $t = T-1, \dots, 0$:
   - $G \leftarrow \gamma G + R_{t+1}$;
   - $C(S_t, A_t) \leftarrow C(S_t, A_t) + W$;
   - $Q(S_t, A_t) \leftarrow Q(S_t, A_t) + \frac{W}{C(S_t, A_t)}\bigl[G - Q(S_t, A_t)\bigr]$;
   - $\pi(S_t) \leftarrow \arg\max_a Q(S_t, a)$ (ties broken consistently);
   - if $A_t \ne \pi(S_t)$, end the episode's updates;
   - $W \leftarrow W/b(A_t \mid S_t)$.
{{< /thm >}}

The algorithm learns only from the *tails* of episodes in which all remaining actions are greedy. With an $\varepsilon$-greedy $b$ over $m$ actions, the chance that the last $k$ actions are all greedy is about $(1 - \varepsilon + \varepsilon/m)^k$, so states early in long episodes are rarely updated, and learning is slow. The cure is to bootstrap, as temporal-difference methods do in {{< xref "ch:td" "full" >}}, or to exploit the structure of the return, as in the next section.

## Using the Structure of the Return {#sec:mc-return-structure}

So far the ratio multiplies the return as a whole. But $G_t$ is a sum of rewards, and a reward that arrives early cannot depend on actions taken after it. Two refinements exploit this.

### Per-decision Importance Sampling {#sec:mc-per-decision}

Expanding $\rho_{t:T-1}G_t = \sum_{k=1}^{T-t}\gamma^{k-1}\rho_{t:T-1}R_{t+k}$, each term carries factors for actions taken after its reward. They are useless in expectation.

{{< proposition note="Per-decision importance sampling" label="prop:mc-per-decision" >}}
Under coverage, for $1 \le k \le T - t$,

$$
\mathbb{E}_b[\rho_{t:T-1}R_{t+k} \mid S_t] = \mathbb{E}_b[\rho_{t:t+k-1}R_{t+k} \mid S_t]. \label{eq:mc-per-decision}
$$

Hence $\tilde G_t \doteq \sum_{k=1}^{T-t}\gamma^{k-1}\rho_{t:t+k-1}R_{t+k}$ has the same expectation as $\rho_{t:T-1}G_t$, namely $v_\pi(S_t)$.
{{< /proposition >}}

{{< proof >}}
Let $\mathcal{F}_j$ be the history up to $S_j$. For $j \ge t + k$, $\rho_{t:j-1}R_{t+k}$ is determined by $\mathcal{F}_j$, and $\mathbb{E}_b[\pi(A_j \mid S_j)/b(A_j \mid S_j) \mid \mathcal{F}_j] = \sum_a b(a \mid S_j)\,\pi(a \mid S_j)/b(a \mid S_j) = 1$. By the tower property, $\mathbb{E}_b[\rho_{t:j}R_{t+k}] = \mathbb{E}_b[\rho_{t:j-1}R_{t+k}]$, and peeling off the factors $j = T-1, T-2, \dots, t+k$ one at a time gives {{< eqref "eq:mc-per-decision" >}}. (A terminated episode contributes no further factors.)
{{< /proof >}}

The **per-decision**{{< index "per-decision importance sampling" >}} estimator $\sum_{t \in \mathcal{T}(s)}\tilde G_t/|\mathcal{T}(s)|$ is unbiased like ordinary importance sampling and often has smaller variance.{{< cite "precup2000" >}} Its recursive form, $\tilde G_t = \rho_t(R_{t+1} + \gamma\tilde G_{t+1})$ with $\rho_t \doteq \rho_{t:t}$, is the seed of off-policy temporal-difference learning ({{< xref "ch:nstep" "full" >}}, {{< xref "ch:traces" "full" >}}). No consistent per-decision version of *weighted* importance sampling is known.

{{< marginnote >}}A two-step check of {{< eqref "eq:mc-per-decision" >}}. The first action is as in the two-action example ($\pi_0 = \pi$, $b_0 = b$, reward $r_a$); the second is taken in the state reached after $a$ with behavior $b_1(\cdot) = (w_a, 1-w_a)$, row $a$ of this matrix.{{< /marginnote >}}

```js
const pdB1 = await show`{{Subscript[w, 1], 1 - Subscript[w, 1]}, {Subscript[w, 2], 1 - Subscript[w, 2]}}`
```

$$
\bigl(b_1(c \mid a)\bigr)_{a, c} =
\left(
\begin{array}{cc}
 w_1 & 1-w_1 \\
 w_2 & 1-w_2 \\
\end{array}
\right)
$$

{{< marginnote >}}The target policy at the second step, $\pi_1(\cdot) = (u_a, 1-u_a)$, in the same layout.{{< /marginnote >}}

```js
const pdPi1 = await show`{{Subscript[u, 1], 1 - Subscript[u, 1]}, {Subscript[u, 2], 1 - Subscript[u, 2]}}`
```

$$
\bigl(\pi_1(c \mid a)\bigr)_{a, c} =
\left(
\begin{array}{cc}
 u_1 & 1-u_1 \\
 u_2 & 1-u_2 \\
\end{array}
\right)
$$

{{< marginnote >}}The pair $\mathbb{E}_b[\rho_{0:1}R_1]$ and $\mathbb{E}_b[\rho_{0:0}R_1]$, summed over both actions.{{< /marginnote >}}

```js
const perDecision = await show`Simplify[{Sum[${banditB}[[a]] ${pdB1}[[a, c]] ${banditRho}[[a]] (${pdPi1}[[a, c]]/${pdB1}[[a, c]]) ${banditG}[[a]], {a, 2}, {c, 2}], Sum[${banditB}[[a]] ${pdB1}[[a, c]] ${banditRho}[[a]] ${banditG}[[a]], {a, 2}, {c, 2}]}]`
```

$$
\bigl(\mathbb{E}_b[\rho_{0:1}R_1],\ \mathbb{E}_b[\rho_{0:0}R_1]\bigr) = \left\{x r_1-(-1+x) r_2,x r_1-(-1+x) r_2\right\}
$$

### Discounting-aware Importance Sampling {#sec:mc-discounting-aware}

If $\gamma = 0$ and episodes last $100$ steps, $G_0 = R_1$ but the ordinary estimator multiplies it by $100$ ratios, $99$ of them irrelevant. Read the discount as a probability of termination: the return terminates after one step with degree $1 - \gamma$, after two with degree $(1-\gamma)\gamma$, and so on. With the undiscounted **flat partial returns**{{< index "flat partial return" >}} $\bar G_{t:h} \doteq R_{t+1} + \dots + R_h$,

$$
G_t = (1 - \gamma)\sum_{h=t+1}^{T-1}\gamma^{h-t-1}\,\bar G_{t:h} + \gamma^{T-t-1}\,\bar G_{t:T}, \label{eq:mc-flat-partial}
$$

and each $\bar G_{t:h}$ needs only the ratio $\rho_{t:h-1}$. Replacing $\rho_{t:T-1}G_t$ by $(1-\gamma)\sum_h \gamma^{h-t-1}\rho_{t:h-1}\bar G_{t:h} + \gamma^{T-t-1}\rho_{t:T-1}\bar G_{t:T}$ in the ordinary estimator, and normalizing by the analogous sum of truncated ratios in the weighted one, gives the **discounting-aware**{{< index "discounting-aware importance sampling" >}} estimators of Sutton, Mahmood, Precup and van Hasselt; for $\gamma = 1$ they reduce to the originals.

{{< marginnote >}}The identity {{< eqref "eq:mc-flat-partial" >}} for an episode of four steps: expand the right-hand side, built from flat partial returns, and recover the discounted return.{{< /marginnote >}}

```js
const flatPartial = await show`Expand[(1 - \[Gamma]) Sum[\[Gamma]^(h - 1) Sum[Subscript[R, k], {k, h}], {h, 1, 3}] + \[Gamma]^3 Sum[Subscript[R, k], {k, 4}]]`
```

$$
(1-\gamma)\sum_{h=1}^{3}\gamma^{h-1}\bar G_{0:h} + \gamma^3\bar G_{0:4} = R_1+\gamma  R_2+\gamma ^2 R_3+\gamma ^3 R_4
$$

## Beyond the Book: Off-Policy Evaluation since 2016 {#sec:mc-beyond}

Off-policy evaluation from logged data became a field of its own after 2015, driven by recommendation, healthcare and the rise of offline reinforcement learning. Two ideas dominate, and both answer the variance problem of {{< xref "sec:mc-infinite-variance" "full" >}}.

### Doubly Robust Estimators {#sec:mc-doubly-robust}

Importance sampling is unbiased but noisy; a learned model is low-variance but biased. A **doubly robust**{{< index "doubly robust estimator" >}} estimator uses the model as a *control variate* inside importance sampling.{{< sidenote >}}**Beyond Sutton and Barto (2018).** Dudík, Langford and Li (2011) introduced doubly robust estimation for contextual bandits; Jiang and Li (ICML 2016) extended it to sequential decisions and proved a Cramér–Rao-type lower bound that it attains when $\hat q = q_\pi$; Thomas and Brunskill (ICML 2016) gave its weighted version (WDR) and the MAGIC estimator, which blends model-based and importance-sampling estimates to minimize an estimate of mean squared error.{{< /sidenote >}}{{< cite "dudik2011,jiang2016,thomas2016" >}} Given any estimate $\hat q$ of $q_\pi$, fitted on separate data, and $\hat v(s) \doteq \sum_a \pi(a \mid s)\,\hat q(s, a)$, define backwards along an episode, with $\rho_t \doteq \pi(A_t \mid S_t)/b(A_t \mid S_t)$ and $V^{\mathrm{DR}}_T \doteq 0$,

$$
V^{\mathrm{DR}}_t \doteq \hat v(S_t) + \rho_t\bigl(R_{t+1} + \gamma V^{\mathrm{DR}}_{t+1} - \hat q(S_t, A_t)\bigr). \label{eq:mc-doubly-robust}
$$

With $\hat q \equiv 0$ this is exactly the recursive per-decision estimator of {{< xref "sec:mc-per-decision" "full" >}}. In general, since $\mathbb{E}_b[\rho_t\,\hat q(S_t, A_t) \mid S_t] = \hat v(S_t)$, the two model terms cancel in conditional expectation, so $V^{\mathrm{DR}}_0$ is unbiased for any $\hat q$, while its variance shrinks as $\hat q$ approaches $q_\pi$. Jiang and Li show that with $\hat q = q_\pi$ the remaining variance is only that of the environment's own randomness, weighted by $\rho_{0:t-1}^2$, and that no unbiased estimator can do better on tree-structured MDPs.

{{< marginnote >}}An arbitrary model of the two action values.{{< /marginnote >}}

```js
const drModel = await show`{Subscript[OverHat[q], 1], Subscript[OverHat[q], 2]}`
```

$$
\hat q =
\left\{\hat{q}_1,\hat{q}_2\right\}
$$

{{< marginnote >}}One step of {{< eqref "eq:mc-doubly-robust" >}} in the two-action bandit, with the model $\hat q$: the expectation under $b$ is $v_\pi$, whatever the model.{{< /marginnote >}}

```js
const drMean = await show`Simplify[${banditB} . ({x, 1 - x} . ${drModel} + ${banditRho} (${banditG} - ${drModel}))]`
```

$$
\mathbb{E}_b\bigl[\hat v + \rho\,(R - \hat q(A))\bigr] = x r_1-(-1+x) r_2
$$

### Marginalized Importance Sampling {#sec:mc-marginalized}

The variance of $\rho_{0:T-1}$ grows exponentially with the horizon, and {{< xref "exa:mc-infinite-variance" "full" >}} shows that it can be infinite. Liu, Li, Tang and Zhou named this the **curse of horizon**{{< index "curse of horizon" >}} and proposed to reweight *states* rather than trajectories.{{< sidenote >}}**Beyond Sutton and Barto (2018).** Marginalized (stationary) importance sampling: Liu, Li, Tang and Zhou (NeurIPS 2018) for a known behavior policy, then Nachum, Chow, Dai and Li (DualDICE, NeurIPS 2019) for data from unknown and possibly multiple behavior policies; a family of "DICE" estimators followed.{{< /sidenote >}}{{< cite "liu2018,nachum2019" >}} Let $d_\pi(s)$ be the normalized discounted (or, for $\gamma = 1$, stationary) visitation distribution of $\pi$ and $d_b$ that of the data. Then the normalized value is

$$
\begin{aligned}
(1-\gamma)\,\mathbb{E}_\pi\Bigl[\sum_t \gamma^t R_{t+1}\Bigr] &= \mathbb{E}_{s \sim d_b,\; a \sim b}\Bigl[w(s)\,\frac{\pi(a \mid s)}{b(a \mid s)}\,r(s, a)\Bigr], \\
w(s) &\doteq \frac{d_\pi(s)}{d_b(s)},
\end{aligned}
$$

where the importance weight involves *one* action ratio and a state ratio $w$ whose size does not grow with the horizon. The difficulty moves to estimating $w$. Liu et al. characterize it by a balance condition: in the average-reward case, $w$ is the ratio (up to a constant) if and only if $\mathbb{E}\bigl[w(S)\,\pi(A \mid S)/b(A \mid S) - w(S') \bigm| S' = s'\bigr] = 0$ for all $s'$, under transitions $(S, A, S')$ drawn from the data, a "backward" flow-conservation equation that is solved as a minimax problem. DualDICE avoids the action ratios altogether: minimizing

$$
\begin{aligned}
J(\nu) &= \tfrac{1}{2}\,\mathbb{E}_{(s,a) \sim d_{\mathcal{D}}}\bigl[(\nu - \mathcal{B}^\pi\nu)(s, a)^2\bigr] \\
&\quad - (1-\gamma)\,\mathbb{E}_{s_0,\;a_0 \sim \pi}\bigl[\nu(s_0, a_0)\bigr], \\
\mathcal{B}^\pi\nu(s, a) &\doteq \gamma\,\mathbb{E}\bigl[\nu(S', A') \mid s, a\bigr],
\end{aligned}
$$

over functions $\nu$ of state–action pairs gives an optimum whose zero-reward Bellman residual is exactly the correction, $(\nu^* - \mathcal{B}^\pi\nu^*)(s, a) = d_\pi(s, a)/d_{\mathcal{D}}(s, a)$. The proof is a one-line change of variables: the minimizer of $\frac{1}{2}\mathbb{E}_{d_{\mathcal{D}}}[x^2] - \mathbb{E}_{d_\pi}[x]$ is $x = d_\pi/d_{\mathcal{D}}$, and substituting $x = \nu - \mathcal{B}^\pi\nu$ telescopes $\mathbb{E}_{d_\pi}[x]$ into an expectation over initial states. These methods trade the exponential variance of trajectory ratios for the bias of a learned function, the same trade that temporal-difference learning makes in the next chapter.

## Exercises {#sec:mc-exercises}

{{< thm kind="exercise" label="ex:mc-first-every" >}}
(Sutton and Barto, Exercise 5.5.) A single nonterminal state has a single action that returns to it with probability $p$ and terminates otherwise; every reward is $+1$ and $\gamma = 1$. One observed episode lasts $10$ steps. What are the first-visit and every-visit estimates of the state's value? Relate your answer to {{< xref "prop:mc-first-every" "full" >}}.
{{< /thm >}}

{{< details summary="Solution" >}}
The state is visited at $t = 0, 1, \dots, 9$ with returns $10, 9, \dots, 1$. First visit uses only $G_0 = 10$. Every visit averages all ten returns, $(10 + 9 + \dots + 1)/10 = 5.5 = (L+1)/2$ with $L = 10$. Since $v_\pi = 1/(1-p)$, the every-visit estimate from one episode has expectation $\frac{2-p}{2(1-p)}$, the biased value found in {{< xref "sec:mc-wl-visits" "full" >}}. For long episodes ($p \to 1$) it is about half the true value, because most visits occur late in the episode, when little return remains; averaging over many episodes the ratio $\sum\Sigma_i/\sum N_i$ nevertheless converges to $1/(1-p)$.
{{< /details >}}

{{< thm kind="exercise" label="ex:mc-behavior-variance" >}}
In {{< xref "exa:mc-infinite-variance" "full" >}} keep $\pi(\text{left}) = 1$ but let $b(\text{left}) = \beta$. For which $\beta$ is the variance of the one-episode ordinary importance-sampling estimate finite, what is it, and which $\beta$ minimizes it?
{{< /thm >}}

{{< details summary="Solution" >}}
By {{< eqref "eq:mc-example-moments" >}} with $x = 1$, $y = \beta$, the second moment is $\frac{1-p}{\beta}\sum_k (p/\beta)^k$, finite if and only if $\beta > p$; then the variance is the second moment minus $v_\pi^2 = 1$.

{{< marginnote >}}The variance of $\rho G$ for $\pi(\text{left}) = 1$ and $b(\text{left}) = \beta > p$.{{< /marginnote >}}

```js
const exVarBeta = await show`Assuming[0 < p < \[Beta] < 1, FullSimplify[(1 - p)/\[Beta] Sum[(p/\[Beta])^k, {k, 0, Infinity}] - 1]]`
```

$$
\operatorname{Var}_b(\rho G) = \frac{-1+\beta }{p-\beta }
$$

The variance $(1-\beta)/(\beta - p)$ decreases in $\beta$, blows up as $\beta \downarrow p$, and vanishes at $\beta = 1$, the on-policy case. For $p = 0.9$ even $\beta = 0.95$ gives variance $1$ per episode, and the uniform $\beta = 0.5$ of the book is far inside the divergent region.
{{< /details >}}

{{< thm kind="exercise" label="ex:mc-every-visit-infinite" >}}
(Sutton and Barto, Exercise 5.8.) In {{< xref "exa:mc-infinite-variance" "full" >}} with the book's numbers, suppose every-visit ordinary importance sampling is used instead. Is the variance of the estimate from one episode still infinite?
{{< /thm >}}

{{< details summary="Solution" >}}
Yes. An episode with $k$ returns to $s$ followed by termination via *left* has probability $\frac{1}{20}(0.45)^k$ under $b$. It visits $s$ at times $j = 0, \dots, k$, each with return $1$ and ratio $\rho_{j:k} = 2^{k+1-j}$, so the every-visit estimate is $\bigl(\sum_{m=1}^{k+1}2^m\bigr)/(k+1) = (2^{k+2} - 2)/(k+1)$; episodes ending with *right* contribute $0$. The terms of $\mathbb{E}_b[V^2]$ grow like $1.8^k/(k+1)^2$.

{{< marginnote >}}The series of squared every-visit estimates, weighted by their $b$-probabilities, fails the convergence test.{{< /marginnote >}}

```js
const exEvery = await show`SumConvergence[(1/20) (45/100)^k ((2^(k + 2) - 2)/(k + 1))^2, k]`
```

$$
\mathbb{E}_b\bigl[(V^{\text{every}})^2\bigr] < \infty \text{ is } \text{False}
$$

Dividing by the number of visits tames the growth only polynomially, while the ratios grow geometrically, so the second moment, and with it the variance, is still infinite.
{{< /details >}}

{{< thm kind="exercise" label="ex:mc-one-over-b" >}}
(Sutton and Barto, Exercises 5.7 and 5.11.) (a) In {{< xref "alg:mc-offpolicy-control" "full" >}} the weight is updated by $W \leftarrow W/b(A_t \mid S_t)$ rather than by the ratio $\pi(A_t \mid S_t)/b(A_t \mid S_t)$. Why is this correct? (b) In learning curves for weighted importance sampling the error sometimes first *increases* and then decreases. Why?
{{< /thm >}}

{{< details summary="Solution" >}}
(a) The target policy is greedy and deterministic, so $\pi(A_t \mid S_t) \in \{0, 1\}$. The weight is multiplied only after the test $A_t = \pi(S_t)$ has passed, where $\pi(A_t \mid S_t) = 1$ and the ratio equals $1/b(A_t \mid S_t)$; when the test fails the ratio would be $0$, every earlier pair of the episode would receive weight $0$, and the loop exits instead.

(b) In Sutton and Barto's blackjack experiment the estimates start at $V = 0$, close to the true value $-0.277$, so the initial squared error is only about $0.08$. After the first episode with nonzero weight the weighted estimate *is* that episode's return, $-1$, $0$ or $+1$ (as in {{< xref "sec:mc-wl-is" "full" >}}), whose squared distance from $-0.277$ is on average much larger. Episodes whose actions are inconsistent with the target policy have weight zero and change nothing, so across the $100$ runs this replacement happens at different times, and the averaged error rises over the first episodes as more runs trade the lucky initial value for a raw return. Only then does it decay, as the bias (of order $1/n$) and the variance of the weighted average shrink.

{{< /details >}}
