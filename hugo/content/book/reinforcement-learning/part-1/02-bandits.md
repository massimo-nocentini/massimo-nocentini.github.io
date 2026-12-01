---
title: "Multi-armed Bandits"
linkTitle: "Bandits"
weight: 20
label: "ch:bandits"
---

{{< newthought "Strip away states and delayed consequences" />}}, and what remains of reinforcement learning is a single question asked over and over: which action is best, when the only way to find out is to try them and see what they pay? That is the $k$-armed bandit problem. It isolates the feature that most distinguishes reinforcement learning from supervised learning, **evaluative feedback**{{< index "evaluative feedback" >}}: a reward says how good the chosen action was, not which action would have been best (see {{< xref "sec:intro-evaluative" "full" >}}). This chapter builds the estimators and the exploration rules that later chapters reuse everywhere: sample averages and their incremental form, constant step sizes and the bias–variance trade-off they imply, optimistic initial values, upper confidence bounds, and gradient ascent on action preferences, which is the first policy-gradient method of the book. A final section goes beyond Sutton and Barto to the theory of *regret* and optimal exploration.

## The k-armed Bandit Problem {#sec:bandit-problem}

You face, repeatedly, a choice among $k$ actions. After each choice you receive a numerical reward drawn from a stationary distribution that depends on the action chosen, and your goal is to maximize the expected total reward over some horizon, say $1000$ steps. The name comes from the slot machine, the "one-armed bandit", here with $k$ levers; a doctor choosing among experimental treatments for successive patients faces the same problem.

{{< definition note="The k-armed Bandit" label="def:bandit-bandit" >}}
At each step $t = 1, 2, \dots$ the agent selects an action $A_t \in \{1, \dots, k\}$ and receives a reward $R_t$. The **value**{{< index "action value" >}} of action $a$ is its expected reward,

$$
q_*(a) \doteq \mathbb{E}[R_t \mid A_t = a], \label{eq:bandit-qstar}
$$

unknown to the agent, which maintains estimates $Q_t(a)$ of it. An action maximizing $Q_t$ is **greedy**{{< index "greedy action" >}}; choosing one is **exploiting**, choosing any other is **exploring**.
{{< /definition >}}

If the $q_*(a)$ were known, the problem would be trivial. Since they are not, exploitation maximizes the expected reward of the *next* step, while exploration may give more total reward by revealing a better action that can then be exploited many times. A single choice cannot do both, which is the conflict of {{< xref "sec:intro-exploration" "full" >}}. Whether to explore depends in a complicated way on the estimates, their uncertainties and the remaining horizon; sophisticated methods exist for particular formulations (see {{< xref "sec:bandit-beyond" "full" >}}), but their guarantees rest on assumptions (stationarity, known reward families, priors) that the full reinforcement learning problem violates. The chapter's methods aim lower and more robustly: to balance exploration and exploitation *at all*.

The problem is **nonassociative**{{< index "nonassociative task" >}}: there is a single situation, so the agent looks for one best action rather than a mapping from situations to actions. {{< xref "sec:bandit-contextual" "full" >}} adds situations, and {{< xref "ch:mdp" "full" >}} lets actions change them.

## Action-Value Methods {#sec:bandit-action-value}

Since $q_*(a)$ is a mean, the natural estimate is the average of the rewards received when $a$ was chosen,

$$
Q_t(a) \doteq \frac{\sum_{i=1}^{t-1} R_i \,\mathbb{1}_{A_i = a}}{\sum_{i=1}^{t-1} \mathbb{1}_{A_i = a}}, \label{eq:bandit-sample-average}
$$

with a default value (say $0$) when the denominator $N_t(a)$ is zero. By the law of large numbers, $Q_t(a) \to q_*(a)$ whenever $N_t(a) \to \infty$. Methods that estimate action values and select actions from the estimates are **action-value methods**{{< index "action-value methods" >}}. The simplest selection rule is greedy, $A_t \doteq \operatorname{argmax}_a Q_t(a)$ with ties broken at random; it never samples an action that currently looks inferior, and so it may never discover that it is not. The simplest repair is to behave greedily with probability $1 - \varepsilon$ and, with probability $\varepsilon$, to choose uniformly among *all* $k$ actions: **$\varepsilon$-greedy**{{< index "epsilon-greedy@$\varepsilon$-greedy" >}} selection. The greedy action is then chosen with probability $1 - \varepsilon + \varepsilon/k$, and every action infinitely often, so every estimate converges to its true value.

{{< proposition note="Long-Run Performance of ε-Greedy" label="prop:bandit-eps-limit" >}}
With sample-average estimates and a fixed $\varepsilon > 0$, the probability of selecting an optimal action converges to $1 - \varepsilon + \varepsilon/k$ (assuming a unique optimum), and the expected reward per step converges to

$$
(1 - \varepsilon)\max_a q_*(a) + \frac{\varepsilon}{k}\sum_a q_*(a). \label{eq:bandit-eps-limit}
$$
{{< /proposition >}}

{{< proof >}}
For each action $a$, the events "step $t$ explores and picks $a$" are independent, each of probability $\varepsilon/k$, so by the second Borel–Cantelli lemma infinitely many of them occur: every $N_t(a) \to \infty$ almost surely and every $Q_t(a) \to q_*(a)$. Hence the greedy action is eventually the optimal one, and from then on the selection probabilities are $1 - \varepsilon + \varepsilon/k$ for it and $\varepsilon/k$ for each other action. Averaging $q_*$ under these probabilities gives {{< eqref "eq:bandit-eps-limit" >}}.
{{< /proof >}}

Sutton and Barto's **10-armed testbed**{{< index "10-armed testbed" >}} draws $2000$ bandit problems with $q_*(a) \sim \mathcal{N}(0, 1)$ independently and rewards $R_t \sim \mathcal{N}(q_*(A_t), 1)$, and averages the learning curves of each method over them. On it the greedy method improves fastest at first, then levels off near reward $1$ per step: in about two thirds of the problems its first samples of the optimal action were disappointing and it never returned. The $\varepsilon$-greedy methods keep improving. The proposition predicts their limits: averaged over problems, $\max_a q_*(a)$ is the expected maximum of ten standard normals, and $\sum_a q_*(a)$ has mean zero.

{{< marginnote >}}The best possible reward per step on the testbed: the expected maximum of ten standard normals, $\int x \cdot 10\,\phi(x)\Phi(x)^9\,dx$, with $\phi$ and $\Phi$ the normal density and distribution function.{{< /marginnote >}}

```js
const bestTestbed = await show`NIntegrate[x 10 PDF[NormalDistribution[], x] CDF[NormalDistribution[], x]^9, {x, -Infinity, Infinity}]`
```

$$
\mathbb{E}[\max_a q_*(a)] = 1.53875
$$

{{< marginnote >}}The long-run reward $(1-\varepsilon)\,\mathbb{E}[\max_a q_*(a)]$ and probability $1 - \varepsilon + \varepsilon/10$ of the optimal action, for $\varepsilon = 0.1$ (first row) and $\varepsilon = 0.01$.{{< /marginnote >}}

```js
await show`Table[{(1 - e) ${bestTestbed}, 1 - e + e/10}, {e, {1/10, 1/100}}]`
```

$$
\bigl(\lim \mathbb{E}[R_t],\ \lim \Pr\{A_t = a_*\}\bigr)_{\varepsilon} = \left(
\begin{array}{cc}
 1.38488 & \frac{91}{100} \\
 1.52337 & \frac{991}{1000} \\
\end{array}
\right)
$$

So $\varepsilon = 0.1$ never selects the optimal action more than $91\%$ of the time and earns at most about $1.38$ per step, while $\varepsilon = 0.01$ eventually reaches $99.1\%$ and $1.52$, but takes roughly ten times longer to get there. The advantage of exploration depends on the task: noisier rewards call for more of it; deterministic rewards in a stationary problem call for almost none. But nonstationarity, the normal condition in reinforcement learning (where the policy itself changes the values being estimated), always calls for some.

## Incremental Implementation {#sec:bandit-incremental}

Averages need not be computed from stored rewards. Focus on one action, let $R_i$ be the reward after its $i$-th selection and $Q_n$ the average of the first $n - 1$ rewards. Then

$$
Q_{n+1} = \frac{1}{n}\sum_{i=1}^n R_i = \frac{1}{n}\bigl(R_n + (n-1)Q_n\bigr) = Q_n + \frac{1}{n}\bigl[R_n - Q_n\bigr], \label{eq:bandit-incremental}
$$

valid even for $n = 1$, where it gives $Q_2 = R_1$ whatever $Q_1$ was. Memory and time per step are constant. The update has the shape that recurs throughout the book,

$$
\textit{NewEstimate} \leftarrow \textit{OldEstimate} + \textit{StepSize}\,\bigl[\textit{Target} - \textit{OldEstimate}\bigr], \label{eq:bandit-general-update}
$$

in which the bracket is an *error* and the estimate takes a step toward a target that indicates, perhaps noisily, a desirable direction. Here the target is the reward and the step size is $1/n$; in general we write $\alpha$ or $\alpha_t(a)$. In later chapters the target becomes a return (Monte Carlo), or a reward plus a discounted value estimate (TD), and the error becomes the TD error {{< eqref "eq:td-error" >}}.

{{< thm kind="algorithm" note="A Simple Bandit Algorithm" label="alg:bandit-simple" >}}
**Parameters:** $\varepsilon \in [0, 1]$. **Initialization:** for $a = 1, \dots, k$: $Q(a) \leftarrow 0$, $N(a) \leftarrow 0$.

**Loop** forever:

1. $A \leftarrow \operatorname{argmax}_a Q(a)$ with probability $1 - \varepsilon$ (ties broken at random), otherwise a uniformly random action.
2. $R \leftarrow \text{bandit}(A)$.
3. $N(A) \leftarrow N(A) + 1$.
4. $Q(A) \leftarrow Q(A) + \frac{1}{N(A)}\bigl[R - Q(A)\bigr]$.
{{< /thm >}}

## Constant Step Sizes and Nonstationary Problems {#sec:bandit-nonstationary}

Sample averages weigh every reward equally, which is right when the reward distributions never change and wrong when they drift: a reward from long ago says little about the present. The standard remedy is a constant step size $\alpha \in (0, 1]$,

$$
Q_{n+1} \doteq Q_n + \alpha\bigl[R_n - Q_n\bigr]. \label{eq:bandit-constant-alpha}
$$

{{< proposition note="Exponential Recency-Weighted Average" label="prop:bandit-recency" >}}
The constant-$\alpha$ estimate is a weighted average of the initial estimate and the past rewards,

$$
Q_{n+1} = (1-\alpha)^n Q_1 + \sum_{i=1}^n \alpha(1-\alpha)^{n-i}R_i, \label{eq:bandit-recency}
$$

with nonnegative weights summing to one. The weight of $R_i$ decays geometrically with its age $n - i$.
{{< /proposition >}}

{{< proof >}}
Write {{< eqref "eq:bandit-constant-alpha" >}} as $Q_{n+1} = \alpha R_n + (1-\alpha)Q_n$ and substitute the same expression for $Q_n$, then $Q_{n-1}$, down to $Q_1$; induction on $n$ gives {{< eqref "eq:bandit-recency" >}}. For $\alpha \in (0, 1]$ the weights are nonnegative (with the convention $0^0 = 1$, $\alpha = 1$ puts all the weight on $R_n$). Their sum telescopes: with $\beta = 1 - \alpha$,

$$
\beta^n + \sum_{i=1}^n (1 - \beta)\beta^{n-i} = \beta^n + \sum_{j=0}^{n-1}\bigl(\beta^j - \beta^{j+1}\bigr) = \beta^n + 1 - \beta^n = 1.
$$
{{< /proof >}}

The estimate is therefore called an **exponential recency-weighted average**{{< index "exponential recency-weighted average" >}}; the same weights describe the tic-tac-toe update of {{< xref "sec:intro-recency" "full" >}}. What does forgetting cost when the problem is in fact stationary? Suppose the rewards of the action are i.i.d. with mean $q$ and variance $\sigma^2$.

{{< proposition note="Bias and Variance of the Constant-α Estimate" label="prop:bandit-bias-variance" >}}
For i.i.d. rewards with mean $q$ and variance $\sigma^2$, and a deterministic $Q_1$,

$$
\begin{aligned}
\mathbb{E}[Q_{n+1}] &= q + (1-\alpha)^n(Q_1 - q), \\
\operatorname{Var}[Q_{n+1}] &= \frac{\alpha}{2 - \alpha}\bigl(1 - (1-\alpha)^{2n}\bigr)\sigma^2 \;\xrightarrow[n \to \infty]{}\; \frac{\alpha\,\sigma^2}{2 - \alpha}.
\end{aligned} \label{eq:bandit-bias-variance}
$$

The sample average, by contrast, is unbiased from $n = 1$ on, with variance $\sigma^2/n \to 0$.
{{< /proposition >}}

The proof is linearity of expectation and independence applied to {{< eqref "eq:bandit-recency" >}}; we let the kernel do the sums.

### In Wolfram Language {#sec:bandit-wl-recency}

{{< marginnote >}}The weights of {{< eqref "eq:bandit-recency" >}} sum to one for every $n$ and every $\alpha$, symbolically.{{< /marginnote >}}

```js
await show`Simplify[(1 - \[Alpha])^n + Sum[\[Alpha] (1 - \[Alpha])^(n - i), {i, 1, n}]]`
```

$$
(1-\alpha)^n + \sum_{i=1}^n \alpha(1-\alpha)^{n-i} = 1
$$

{{< marginnote >}}Mean and variance of $Q_{n+1}$: the weights times $q$ plus $(1-\alpha)^n Q_1$, and the squared weights times $\sigma^2$.{{< /marginnote >}}

```js
const meanVar = await show`FullSimplify[{(1 - \[Alpha])^n Subscript[Q, 1] + Sum[\[Alpha] (1 - \[Alpha])^(n - i) q, {i, 1, n}], Sum[\[Alpha]^2 (1 - \[Alpha])^(2 (n - i)) \[Sigma]^2, {i, 1, n}]}]`
```

$$
\begin{aligned}
&\bigl(\mathbb{E}[Q_{n+1}],\ \operatorname{Var}[Q_{n+1}]\bigr) \\
&= \left\{q+(1-\alpha )^n \left(-q+Q_1\right),\frac{\left(-1+(-1+\alpha )^{2 n}\right) \alpha  \sigma ^2}{-2+\alpha }\right\}
\end{aligned}
$$

{{< marginnote >}}As $n \to \infty$ the bias vanishes but the variance does not: it settles at $\alpha\sigma^2/(2-\alpha)$.{{< /marginnote >}}

```js
await show`Limit[${meanVar}, n -> Infinity, Assumptions -> 0 < \[Alpha] < 1]`
```

$$
\lim_{n\to\infty}\bigl(\mathbb{E}[Q_{n+1}],\ \operatorname{Var}[Q_{n+1}]\bigr) = \left\{q,-\frac{\alpha  \sigma ^2}{-2+\alpha }\right\}
$$

The constant-$\alpha$ estimate never converges: it keeps fluctuating around $q$ with a standard deviation of about $\sigma\sqrt{\alpha/2}$. That residual noise is the price of being able to *track* a value that moves, and in reinforcement learning, where even a stationary task looks nonstationary to a learner whose policy keeps changing, the price is usually worth paying. {{< xref "fig:bandit-mse" "full" >}} shows the trade-off.

### Step-Size Conditions {#sec:bandit-step-size}

Between $1/n$ and a constant lie many step-size sequences $\alpha_n$ (indexed by the number of times the action has been selected). The classical result of stochastic approximation ({{< xref "thm:toolkit-robbins-monro" "full" >}}) guarantees convergence with probability one if

$$
\sum_{n=1}^\infty \alpha_n = \infty \qquad\text{and}\qquad \sum_{n=1}^\infty \alpha_n^2 < \infty. \label{eq:bandit-robbins-monro}
$$

The first condition makes the steps large enough to overcome any initial condition and any run of bad luck; the second makes them eventually small enough to average the noise away.{{< cite "robbins1951" >}} For the family $\alpha_n = n^{-p}$ the kernel decides when each series converges:

{{< marginnote >}}The two series of {{< eqref "eq:bandit-robbins-monro" >}} for $\alpha_n = n^{-p}$: the first must diverge ($p \le 1$), the second converge ($p > 1/2$).{{< /marginnote >}}

```js
await show`Assuming[p \[Element] Reals, {SumConvergence[n^-p, n], SumConvergence[n^(-2 p), n]}]`
```

$$
\Bigl(\textstyle\sum_n n^{-p} < \infty,\ \sum_n n^{-2p} < \infty\Bigr) \iff \{p>1,2 p>1\}
$$

So the conditions hold exactly for $1/2 < p \le 1$, which includes the sample average $p = 1$, and fail for a constant step size ($p = 0$), whose squares do not sum. The theory therefore says that constant-$\alpha$ estimates never converge, and the previous subsection says by how much. In practice, sequences satisfying {{< eqref "eq:bandit-robbins-monro" >}} often converge slowly or need tuning, and are rarely used in applications.

## Initial Values: Bias and Optimism {#sec:bandit-optimism}

All these methods depend on the initial estimates $Q_1(a)$: in statistical language they are **biased** by them. For sample averages the bias disappears once the action has been selected; for constant $\alpha$ it decays as $(1-\alpha)^n$ by {{< eqref "eq:bandit-bias-variance" >}} but never vanishes. The bias is a parameter to set (if only to zero), and also a way to inject prior knowledge about the level of rewards.

It is also a cheap way to explore. Set every $Q_1(a) = +5$ on the testbed, where the $q_*(a)$ are around $0$, and act greedily. Whichever action is tried first disappoints, its estimate drops below the others, and the learner moves on; all actions get tried several times before the estimates settle. This trick of **optimistic initial values**{{< index "optimistic initial values" >}} makes a purely greedy method explore systematically at the start, and on the stationary testbed it eventually beats $\varepsilon$-greedy. But its drive to explore is temporary: the beginning of time occurs only once, and if the task changes later, nothing renews the exploration. The same objection applies, as Sutton and Barto note, to sample averages, which treat the beginning of time as special by weighing all later rewards equally.

Can we keep the recency weighting of a constant step size without its initial bias? Sutton and Barto's Exercise 2.7 gives a neat construction. Process the $n$-th reward with the step size

$$
\beta_n \doteq \frac{\alpha}{\bar o_n}, \qquad \bar o_n \doteq \bar o_{n-1} + \alpha(1 - \bar o_{n-1}), \quad \bar o_0 \doteq 0, \label{eq:bandit-unbiased-step}
$$

where $\bar o_n$ is a "trace of one": the constant-$\alpha$ average of a sequence of ones, started at zero.

{{< proposition note="Unbiased Constant-Step-Size Trick" label="prop:bandit-unbiased" >}}
With the step sizes {{< eqref "eq:bandit-unbiased-step" >}}, $\bar o_n = 1 - (1-\alpha)^n$, and the estimate $Q_{n+1}$ does not depend on $Q_1$:

$$
Q_{n+1} = \frac{\sum_{i=1}^n \alpha(1-\alpha)^{n-i}R_i}{1 - (1-\alpha)^n}, \label{eq:bandit-unbiased}
$$

an exponential recency-weighted average with weights renormalized to sum to one. Hence $\mathbb{E}[Q_{n+1}] = q$ for i.i.d. rewards of mean $q$, and $\beta_n \to \alpha$.
{{< /proposition >}}

{{< proof >}}
The recursion for $\bar o_n$ is {{< eqref "eq:bandit-constant-alpha" >}} applied to targets equal to $1$ from $\bar o_0 = 0$, so {{< eqref "eq:bandit-recency" >}} gives $\bar o_n = \sum_{i=1}^n \alpha(1-\alpha)^{n-i} = 1 - (1-\alpha)^n$. In particular $\bar o_1 = \alpha$ and $\beta_1 = 1$: the first update sets $Q_2 = R_1$ and erases $Q_1$. Now let $S_n = \bar o_n Q_{n+1}$. From $Q_{n+1} = Q_n + \beta_n(R_n - Q_n)$ and $\bar o_n \beta_n = \alpha$,

$$
\begin{aligned}
S_n &= \bar o_n Q_n + \alpha(R_n - Q_n) = (\bar o_n - \alpha)Q_n + \alpha R_n \\
&= (1-\alpha)\bar o_{n-1}Q_n + \alpha R_n = (1-\alpha)S_{n-1} + \alpha R_n,
\end{aligned}
$$

using $\bar o_n - \alpha = (1-\alpha)\bar o_{n-1}$. With $S_0 = \bar o_0 Q_1 = 0$ this unrolls to $S_n = \sum_{i=1}^n \alpha(1-\alpha)^{n-i}R_i$, which is {{< eqref "eq:bandit-unbiased" >}}. The weights sum to $\bar o_n / \bar o_n = 1$, giving unbiasedness, and $\bar o_n \to 1$ gives $\beta_n \to \alpha$.
{{< /proof >}}

The trick behaves like a sample average at first ($\beta_1 = 1$, $\beta_2 = 1/(2-\alpha) \approx 1/2$) and like a constant step size later, which is exactly what one wants on a nonstationary problem whose initial values are unknown.

### In Wolfram Language {#sec:bandit-wl-unbiased}

{{< marginnote >}}Solve the trace-of-one recursion exactly.{{< /marginnote >}}

```js
await show`RSolve[{o[n] == o[n - 1] + \[Alpha] (1 - o[n - 1]), o[0] == 0}, o[n], n]`
```

$$
\bar o_n = \left\{\left\{o(n)\to 1-(1-\alpha )^n\right\}\right\}
$$

{{< marginnote >}}Run three updates with $\beta_n = \alpha / (1 - (1-\alpha)^n)$ from a symbolic $Q_1$: its coefficient is zero, and the rewards carry the renormalized weights of {{< eqref "eq:bandit-unbiased" >}}.{{< /marginnote >}}

```js
await show`Collect[Simplify[Fold[Function[{qq, nr}, qq + \[Alpha]/(1 - (1 - \[Alpha])^nr[[1]]) (nr[[2]] - qq)], Subscript[Q, 1], Table[{i, Subscript[R, i]}, {i, 3}]]], {Subscript[Q, 1], Subscript[R, 1], Subscript[R, 2], Subscript[R, 3]}, Factor]`
```

$$
Q_4 = \frac{(-1+\alpha )^2 R_1}{3-3 \alpha +\alpha ^2}-\frac{(-1+\alpha ) R_2}{3-3 \alpha +\alpha ^2}+\frac{R_3}{3-3 \alpha +\alpha ^2}
$$

{{< marginnote >}}Variance of the unbiased estimate for i.i.d. rewards: the sum of its squared weights times $\sigma^2$. It equals $\sigma^2$ at $n = 1$ and tends to the constant-$\alpha$ floor $\alpha\sigma^2/(2-\alpha)$.{{< /marginnote >}}

```js
const varUnbiased = await show`FullSimplify[Sum[(\[Alpha] (1 - \[Alpha])^(n - i)/(1 - (1 - \[Alpha])^n))^2 \[Sigma]^2, {i, 1, n}], Assumptions -> 0 < \[Alpha] < 1 && n >= 1]`
```

$$
\operatorname{Var}[Q_{n+1}] = \frac{\left(-1+(-1+\alpha )^{2 n}\right) \alpha  \sigma ^2}{\left(-1+(1-\alpha )^n\right)^2 (-2+\alpha )}
$$

{{< fig src="images/reinforcement-learning/bandit-mse.svg" label="fig:bandit-mse" alt="Log-log plot of mean squared error against the number of rewards n from 1 to 300. The sample average falls as 1/n. Constant step size 0.1 with initial estimate 2 above the truth starts high, falls, and flattens at about 0.053. Constant step size 0.3 falls faster and flattens higher, near 0.18. The unbiased constant-step trick with alpha 0.1 starts at 1, follows the sample average for a while, and flattens at the same floor as constant step 0.1." short="Mean squared error of four action-value estimators" >}}Exact mean squared error $\mathbb{E}[(Q_{n+1} - q)^2]$ of four estimators of a stationary action value, for rewards of variance $\sigma^2 = 1$ and an initial estimate $Q_1 = q + 2$. The sample average (black) and the unbiased trick of {{< xref "prop:bandit-unbiased" "full" >}} (orange, $\alpha = 0.1$) are free of the initial bias; the constant step sizes (blue, $\alpha = 0.1$; gray, $\alpha = 0.3$) pay for it early, and every recency-weighted estimate levels off at the variance floor $\alpha\sigma^2/(2-\alpha)$, the price of being able to track change.{{< /fig >}}

## Upper-Confidence-Bound Action Selection {#sec:bandit-ucb}

$\varepsilon$-greedy explores indiscriminately: a random action is as likely to be one known to be terrible as one that is nearly greedy and barely tried. It would be better to explore according to each action's *potential* to be optimal, which depends both on how high its estimate is and on how uncertain. The **upper-confidence-bound**{{< index "upper confidence bound (UCB)" >}} rule selects

$$
A_t \doteq \operatorname{argmax}_a \left[Q_t(a) + c\sqrt{\frac{\ln t}{N_t(a)}}\,\right], \label{eq:bandit-ucb}
$$

with $c > 0$ and any action with $N_t(a) = 0$ treated as maximizing. The square root measures the uncertainty of $Q_t(a)$, so the bracket is an optimistic but plausible value for the action: *optimism in the face of uncertainty*. Choosing $a$ increases $N_t(a)$ and shrinks its bonus; not choosing it lets $\ln t$ grow, slowly but without bound, so every action is eventually retried, and actions that look poor or are well known are retried ever more rarely.

Where does the formula come from? Suppose rewards lie in $[0, 1]$. Hoeffding's inequality bounds the probability that the mean of $N$ independent rewards underestimates $q_*(a)$ by more than $u$: $\Pr\{q_*(a) \ge Q + u\} \le e^{-2Nu^2}$. Choose $u$ so that this failure probability shrinks with time like $t^{-4}$, small enough that summed over all steps and actions it stays bounded. Then the upper confidence bound is $Q + u$ with $u = \sqrt{2\ln t/N}$, that is {{< eqref "eq:bandit-ucb" >}} with $c = \sqrt 2$: the **UCB1** rule of Auer, Cesa-Bianchi and Fischer.{{< cite "auer2002" >}} The same calculation tells how often a suboptimal action can still be chosen. If $\Delta_a = \max_b q_*(b) - q_*(a)$ is its gap, then once its bonus drops below $\Delta_a/2$ and both confidence intervals hold, its upper bound falls below the optimal action's, so it can be chosen only while $N_t(a)$ is below the threshold where the bonus equals $\Delta_a/2$.

{{< marginnote >}}Solve the Hoeffding tail $e^{-2Nu^2} = t^{-4}$ for the confidence width $u$, and the condition $c\sqrt{\ln t/N} = \Delta/2$ for the number of pulls after which a gap-$\Delta$ arm is no longer chosen.{{< /marginnote >}}

```js
await show`{u /. First[Solve[Exp[-2 n u^2] == t^-4 && u > 0, u, Assumptions -> n > 0 && t > 1]], n /. First[Solve[c^2 Log[t]/n == \[CapitalDelta]^2/4, n]] /. c -> Sqrt[2]}`
```

$$
\bigl(u,\ N_{\Delta}\bigr) = \left\{\sqrt{2} \sqrt{\frac{\log (t)}{n}},\frac{8 \log (t)}{\Delta ^2}\right\}
$$

A suboptimal action is thus selected about $8\ln t/\Delta_a^2$ times up to time $t$, and each selection costs $\Delta_a$ in expected reward: the loss grows only *logarithmically*, against the linear loss $\varepsilon\Delta_a t/k$ of $\varepsilon$-greedy. {{< xref "sec:bandit-beyond" "full" >}} turns this into a theorem and shows that logarithmic growth is the best possible.

{{< thm kind="algorithm" note="UCB Action Selection" label="alg:bandit-ucb" >}}
**Parameter:** $c > 0$ (UCB1: $c = \sqrt 2$ for rewards in $[0, 1]$). **Initialization:** $Q(a) \leftarrow 0$, $N(a) \leftarrow 0$ for all $a$.

**Loop** for $t = 1, 2, \dots$:

1. If some action has $N(a) = 0$, let $A$ be such an action; otherwise $A \leftarrow \operatorname{argmax}_a \bigl[Q(a) + c\sqrt{\ln t / N(a)}\bigr]$.
2. $R \leftarrow \text{bandit}(A)$; $N(A) \leftarrow N(A) + 1$; $Q(A) \leftarrow Q(A) + \frac{1}{N(A)}\bigl[R - Q(A)\bigr]$.
{{< /thm >}}

On the testbed UCB with $c = 2$ beats $\varepsilon$-greedy after the first $k$ steps. It is harder to extend beyond bandits: nonstationarity requires more complex machinery than the constant step sizes of {{< xref "sec:bandit-nonstationary" "full" >}}, and with large state spaces and function approximation the counts $N_t(a)$ lose their meaning. The *idea*, an exploration bonus for what is uncertain, does survive: it reappears in the tree policy of Monte Carlo tree search ({{< xref "sec:plan-mcts" "full" >}}) and in count-based exploration bonuses for deep reinforcement learning.

## Gradient Bandit Algorithms {#sec:bandit-gradient}

Instead of estimating values, an agent can learn a numerical **preference**{{< index "action preference" >}} $H_t(a)$ for each action and select actions by the **soft-max**{{< index "soft-max distribution" >}} (Gibbs, Boltzmann) distribution

$$
\pi_t(a) \doteq \Pr\{A_t = a\} \doteq \frac{e^{H_t(a)}}{\sum_{b=1}^k e^{H_t(b)}}. \label{eq:bandit-softmax}
$$

Only differences of preferences matter: adding the same constant to all of them leaves $\pi_t$ unchanged. Preferences have no interpretation as rewards. The learning rule is

$$
H_{t+1}(a) \doteq H_t(a) + \alpha\bigl(R_t - \bar R_t\bigr)\bigl(\mathbb{1}_{a = A_t} - \pi_t(a)\bigr) \qquad \text{for all } a, \label{eq:bandit-gradient-update}
$$

where $\bar R_t$, the average of the rewards so far, serves as a **baseline**{{< index "baseline" >}}. If the reward beats the baseline, the chosen action's preference rises and all others fall, in proportion to their probabilities; if it falls short, the reverse.

{{< thm kind="algorithm" note="Gradient Bandit" label="alg:bandit-gradient" >}}
**Parameters:** step size $\alpha > 0$. **Initialization:** $H(a) \leftarrow 0$ for all $a$; $\bar R \leftarrow 0$; $t \leftarrow 0$.

**Loop** forever:

1. Compute $\pi(a) = e^{H(a)}/\sum_b e^{H(b)}$ and sample $A \sim \pi$.
2. $R \leftarrow \text{bandit}(A)$; $t \leftarrow t + 1$; $\bar R \leftarrow \bar R + \frac{1}{t}(R - \bar R)$ (or a constant step size for nonstationary problems).
3. For all $a$: $H(a) \leftarrow H(a) + \alpha(R - \bar R)\bigl(\mathbb{1}_{a = A} - \pi(a)\bigr)$.
{{< /thm >}}

The rule looks ad hoc; it is in fact stochastic gradient ascent on the expected reward. Since $\pi_t$ depends on all the preferences, gradient ascent on $\mathbb{E}[R_t] = \sum_x \pi_t(x)q_*(x)$ would update

$$
H_{t+1}(a) = H_t(a) + \alpha\frac{\partial\,\mathbb{E}[R_t]}{\partial H_t(a)}, \label{eq:bandit-exact-gradient}
$$

which is impossible because the $q_*(x)$ are unknown. The theorem says that the update {{< eqref "eq:bandit-gradient-update" >}} equals {{< eqref "eq:bandit-exact-gradient" >}} *in expectation*.

{{< lemma note="Soft-max Derivative" label="lem:bandit-softmax-derivative" >}}
For the soft-max {{< eqref "eq:bandit-softmax" >}}, $\dfrac{\partial \pi_t(x)}{\partial H_t(a)} = \pi_t(x)\bigl(\mathbb{1}_{a = x} - \pi_t(a)\bigr)$. In particular $\sum_x \partial\pi_t(x)/\partial H_t(a) = 0$.
{{< /lemma >}}

{{< proof >}}
Write $Z = \sum_y e^{H_t(y)}$, so that $\partial Z/\partial H_t(a) = e^{H_t(a)}$ and $\partial e^{H_t(x)}/\partial H_t(a) = \mathbb{1}_{a=x}e^{H_t(x)}$. By the quotient rule,

$$
\frac{\partial \pi_t(x)}{\partial H_t(a)} = \frac{\mathbb{1}_{a=x}e^{H_t(x)}Z - e^{H_t(x)}e^{H_t(a)}}{Z^2} = \mathbb{1}_{a=x}\pi_t(x) - \pi_t(x)\pi_t(a).
$$

Summing over $x$ gives $\pi_t(a) - \pi_t(a)\sum_x\pi_t(x) = 0$, as it must, since the probabilities always sum to one.
{{< /proof >}}

{{< theorem note="The Gradient Bandit Algorithm Is Stochastic Gradient Ascent" label="thm:bandit-sga" >}}
Let $B_t$ be any baseline that does not depend on $A_t$ (it may depend on the past). Then for every action $a$,

$$
\mathbb{E}\bigl[(R_t - B_t)(\mathbb{1}_{a = A_t} - \pi_t(a)) \,\big|\, H_t\bigr] = \frac{\partial\,\mathbb{E}[R_t \mid H_t]}{\partial H_t(a)}, \label{eq:bandit-sga}
$$

so the expected update of {{< eqref "eq:bandit-gradient-update" >}} (with $B_t = \bar R_{t-1}$, the average of the rewards *before* step $t$) is $\alpha$ times the gradient of the expected reward.
{{< /theorem >}}

{{< proof >}}
Condition throughout on the history up to the choice of $A_t$, which fixes $H_t$, $\pi_t$ and $B_t$. Differentiate $\mathbb{E}[R_t] = \sum_x \pi_t(x) q_*(x)$ and subtract the zero sum of {{< xref "lem:bandit-softmax-derivative" "full" >}} multiplied by $B_t$:

$$
\begin{aligned}
\frac{\partial\,\mathbb{E}[R_t]}{\partial H_t(a)} &= \sum_x q_*(x)\frac{\partial\pi_t(x)}{\partial H_t(a)} = \sum_x \bigl(q_*(x) - B_t\bigr)\frac{\partial\pi_t(x)}{\partial H_t(a)} \\
&= \sum_x \pi_t(x)\bigl(q_*(x) - B_t\bigr)\bigl(\mathbb{1}_{a=x} - \pi_t(a)\bigr),
\end{aligned}
$$

using the lemma in the last step. The right-hand side is an expectation over $x = A_t \sim \pi_t$: it equals $\mathbb{E}\bigl[(q_*(A_t) - B_t)(\mathbb{1}_{a=A_t} - \pi_t(a))\bigr]$. Finally, by the tower property and $\mathbb{E}[R_t \mid A_t] = q_*(A_t)$, we may replace $q_*(A_t)$ by $R_t$, since the factor $(\mathbb{1}_{a=A_t} - \pi_t(a))$ and $B_t$ are fixed once $A_t$ is: this gives {{< eqref "eq:bandit-sga" >}}.
{{< /proof >}}

Two remarks sharpen the theorem. First, the baseline is a free choice: it does not change the expected update, because the gradient of a total probability is zero. Sutton and Barto's rule uses the average $\bar R_t$ *including* the current reward, which does depend on $A_t$; but since $\bar R_t = \bar R_{t-1} + \frac{1}{t}(R_t - \bar R_{t-1})$, we have $R_t - \bar R_t = (1 - \frac1t)(R_t - \bar R_{t-1})$, so their update is the one of the theorem with the step size $\alpha(1 - 1/t)$, and it is still exactly stochastic gradient ascent. (The same holds for a constant-step baseline, with factor $1 - \beta$.) Second, though it does not affect the mean, the baseline strongly affects the *variance* of the update, and hence the speed of learning: on a testbed with $q_*(a) \sim \mathcal{N}(4, 1)$, dropping the baseline degrades the gradient bandit badly, while with it, shifting all rewards by $4$ has no effect at all. {{< xref "ch:pg" "full" >}} generalizes the theorem to the policy-gradient theorem ({{< xref "thm:pg-theorem" "full" >}}) and the update to REINFORCE with baseline ({{< xref "alg:pg-reinforce" "full" >}}); the gradient bandit is REINFORCE for a one-step episode.{{< cite "williams1992" >}}

### In Wolfram Language {#sec:bandit-wl-gradient}

We verify the lemma and the theorem for three actions with symbolic preferences, values and baseline, and then ask which baseline minimizes the variance.

{{< marginnote >}}The soft-max, mapping a vector of preferences to a probability distribution over the actions.{{< /marginnote >}}

```js
const softmax = await show`Function[h, Exp[h]/Total[Exp[h]]]`
```

$$
\pi = h\mapsto \frac{\exp (h)}{\text{Total}[\exp (h)]}
$$

{{< marginnote >}}Three symbolic preferences.{{< /marginnote >}}

```js
const hVec = await show`{Subscript[H, 1], Subscript[H, 2], Subscript[H, 3]}`
```

$$
\mathbf{H} = \left\{H_1,H_2,H_3\right\}
$$

{{< marginnote >}}The Jacobian of the soft-max minus $\pi(x)(\mathbb{1}_{a=x} - \pi(a))$, for $k = 3$: identically zero.{{< /marginnote >}}

```js
await show`Simplify[Table[D[${softmax}[${hVec}][[x]], ${hVec}[[a]]] - ${softmax}[${hVec}][[x]] (KroneckerDelta[a, x] - ${softmax}[${hVec}][[a]]), {x, 3}, {a, 3}]]`
```

$$
\Bigl(\frac{\partial \pi(x)}{\partial H(a)} - \pi(x)\bigl(\mathbb{1}_{a=x} - \pi(a)\bigr)\Bigr)_{x,a} = \left(
\begin{array}{ccc}
 0 & 0 & 0 \\
 0 & 0 & 0 \\
 0 & 0 & 0 \\
\end{array}
\right)
$$

{{< marginnote >}}Three symbolic action values $q_i = q_*(i)$.{{< /marginnote >}}

```js
const qVec = await show`{Subscript[q, 1], Subscript[q, 2], Subscript[q, 3]}`
```

$$
\mathbf{q}_* = \left\{q_1,q_2,q_3\right\}
$$

{{< marginnote >}}Expected gradient-bandit update minus the exact gradient of $\sum_x \pi(x) q_*(x)$, for each of the three preferences and an arbitrary baseline $B$: zero.{{< /marginnote >}}

```js
await show`Simplify[Table[Sum[${softmax}[${hVec}][[x]] (${qVec}[[x]] - B) (KroneckerDelta[a, x] - ${softmax}[${hVec}][[a]]), {x, 3}] - D[${softmax}[${hVec}] . ${qVec}, ${hVec}[[a]]], {a, 3}]]`
```

$$
\Bigl(\mathbb{E}\bigl[(R - B)(\mathbb{1}_{a=A} - \pi(a))\bigr] - \frac{\partial\,\mathbb{E}[R]}{\partial H(a)}\Bigr)_{a=1,2,3} = \{0,0,0\}
$$

{{< marginnote >}}For $k = 2$ with $\pi(1) = p$ and noise-free rewards, minimize the second moment of the update of $H(1)$ over the baseline $B$: the optimum weighs each action's value by the *other* action's probability.{{< /marginnote >}}

```js
await show`Solve[D[p (Subscript[q, 1] - B)^2 (1 - p)^2 + (1 - p) (Subscript[q, 2] - B)^2 p^2, B] == 0, B] // Simplify`
```

$$
B_\star = \left\{\left\{B\to -\left((-1+p) q_1\right)+p q_2\right\}\right\}
$$

The variance-minimizing baseline for two actions is $(1-p)q_*(1) + p\,q_*(2)$, not the expected reward $p\,q_*(1) + (1-p)q_*(2)$: the baseline matters most for the action that is rarely chosen, whose updates are large. The running average $\bar R_t$ is a simple, good, but not optimal choice; {{< xref "ch:pg" "full" >}} returns to the question.

## Associative Search (Contextual Bandits) {#sec:bandit-contextual}

Suppose that at each step you face one of several bandit problems, chosen at random, and that you are told which one (say, the slot machine changes the color of its display) but not its action values. Ignoring the signal, you face a single bandit whose values jump around from step to step, and the methods above will do poorly unless the jumps are slow. Using the signal, you can learn a *policy*: in red, pull arm 1; in green, arm 2. This is **associative search**{{< index "associative search" >}}, now usually called the **contextual bandit**{{< index "contextual bandit" >}} problem: like the full reinforcement learning problem it requires learning a policy, a mapping from situations to actions, but like the bandit each action affects only the immediate reward. When actions may also affect the next situation, we have the full problem of {{< xref "ch:mdp" "full" >}}. Thorndike's Law of Effect, with its bonds between situations and responses, already described associative search.

In the tabular case one simply runs a separate bandit algorithm per context. When contexts are many or continuous they must be generalized over, and the classical solution is to make the expected reward a linear function of a feature vector. The **LinUCB**{{< index "LinUCB" >}} algorithm of Li, Chu, Langford and Schapire models $\mathbb{E}[R_t \mid \mathbf{x}_{t,a}] = \boldsymbol{\theta}_a^\top\mathbf{x}_{t,a}$, estimates $\boldsymbol{\theta}_a$ by ridge regression, $\hat{\boldsymbol{\theta}}_a = \mathbf{A}_a^{-1}\mathbf{b}_a$ with $\mathbf{A}_a = \mathbf{I} + \sum \mathbf{x}\mathbf{x}^\top$ and $\mathbf{b}_a = \sum R\,\mathbf{x}$ over the steps on which $a$ was chosen, and selects $\operatorname{argmax}_a \hat{\boldsymbol{\theta}}_a^\top\mathbf{x}_{t,a} + c\sqrt{\mathbf{x}_{t,a}^\top\mathbf{A}_a^{-1}\mathbf{x}_{t,a}}$, the UCB rule with the standard deviation of a linear prediction in place of $1/\sqrt{N}$.{{< cite "li2010" >}}{{< sidenote >}}**Beyond Sutton and Barto (2018).** The book mentions contextual bandits only by name. Li et al. (WWW 2010) applied LinUCB to news recommendation on the Yahoo! front page, with more than 33 million logged events, and reported a $12.5\%$ click lift over a context-free bandit. Contextual bandits are now a standard tool for recommendation, advertising and adaptive clinical trials; Lattimore and Szepesvári's book covers their theory.{{< cite "lattimore2020" >}}{{< /sidenote >}}

## Beyond the Book: Regret and Optimal Exploration {#sec:bandit-beyond}

Sutton and Barto judge bandit methods by learning curves and by a parameter study on the testbed, where UCB comes out best. The bandit literature in statistics and machine learning judges them by **regret**{{< index "regret" >}}: the expected reward lost, over $T$ steps, relative to always playing an optimal action. With $q_\star = \max_a q_*(a)$, gaps $\Delta_a = q_\star - q_*(a)$ and $N_T(a)$ the number of selections of $a$ in the first $T$ steps,

$$
\mathcal{L}_T \doteq T q_\star - \mathbb{E}\Bigl[\sum_{t=1}^T R_t\Bigr] = \sum_a \Delta_a\,\mathbb{E}[N_T(a)], \label{eq:bandit-regret}
$$

the second form following from $\mathbb{E}[R_t \mid A_t] = q_*(A_t)$. Regret decomposes into how often each suboptimal arm is tried, times how much each trial costs. Any fixed-$\varepsilon$ method has linear regret; a greedy method too, with positive probability of locking onto a wrong arm.{{< sidenote >}}**Beyond Sutton and Barto (2018).** The book's bibliographical remarks mention Lai and Robbins (1985), UCB1 (Auer et al., 2002) and Thompson sampling, but do not develop the theory of regret. This section summarizes its main results; for a full treatment see Lattimore and Szepesvári (2020) and, for Thompson sampling, the tutorial of Russo et al. (2018).{{< cite "lattimore2020,russo2018" >}}{{< /sidenote >}}

### The Lai–Robbins Lower Bound {#sec:bandit-lai-robbins}

How small can regret be? Lai and Robbins answered for rewards from a one-parameter family (Bernoulli, for instance).{{< cite "lai1985" >}}

{{< theorem note="Lai–Robbins Lower Bound" label="thm:bandit-lai-robbins" >}}
Let the reward distribution of each arm belong to a regular one-parameter family, and let a policy be *consistent*: $\mathcal{L}_T = o(T^p)$ for every $p > 0$ and every bandit in the family. Then for every suboptimal arm $a$,

$$
\liminf_{T \to \infty}\frac{\mathbb{E}[N_T(a)]}{\ln T} \ge \frac{1}{\mathrm{KL}\bigl(q_*(a), q_\star\bigr)}, \label{eq:bandit-lai-robbins}
$$

and hence, by {{< eqref "eq:bandit-regret" >}},

$$
\liminf_{T \to \infty}\frac{\mathcal{L}_T}{\ln T} \ge \sum_{a : \Delta_a > 0}\frac{\Delta_a}{\mathrm{KL}\bigl(q_*(a), q_\star\bigr)},
$$

where $\mathrm{KL}(\mu, \mu')$ is the Kullback–Leibler divergence between the members of the family with means $\mu$ and $\mu'$.
{{< /theorem >}}

The intuition: to be sure that arm $a$ is not optimal, a policy must collect enough samples to distinguish its reward distribution from one with mean just above $q_\star$, and the number of samples needed to tell two distributions apart with error probability $1/T$ is about $\ln T$ divided by their KL divergence. Logarithmic regret is thus unavoidable, and the constant is set by information, not by the gap alone. For Bernoulli arms, $\mathrm{KL}(\mu, \mu') = \mu\ln\frac{\mu}{\mu'} + (1-\mu)\ln\frac{1-\mu}{1-\mu'}$; for small gaps it is quadratic in the gap.

{{< marginnote >}}The Bernoulli KL divergence between means $p$ and $p + \Delta$, to second order in $\Delta$: the Lai–Robbins constant for a nearly optimal arm is about $2p(1-p)/\Delta$.{{< /marginnote >}}

```js
await show`SeriesCoefficient[p Log[p/(p + \[CapitalDelta])] + (1 - p) Log[(1 - p)/(1 - p - \[CapitalDelta])], {\[CapitalDelta], 0, 2}]`
```

$$
[\Delta^2]\ \mathrm{KL}(p, p + \Delta) = \frac{1}{2 p-2 p^2}
$$

Since $\mathrm{KL} \ge 2\Delta^2$ (Pinsker's inequality), the bound is at most $\sum_a 1/(2\Delta_a)$ per unit of $\ln T$, attained when arms have means near $1/2$; arms with means near $0$ or $1$ have smaller variance, are easier to distinguish, and cost less.

### UCB1 and KL-UCB {#sec:bandit-ucb-theory}

The heuristic count of {{< xref "sec:bandit-ucb" "full" >}} is made rigorous by the first *finite-time* analysis of an index policy.

{{< theorem note="Auer, Cesa-Bianchi and Fischer (2002)" label="thm:bandit-ucb1" >}}
For $k$ arms with rewards in $[0, 1]$, UCB1 ({{< xref "alg:bandit-ucb" "full" >}} with $c = \sqrt 2$) has, for every $T$,

$$
\mathcal{L}_T \le 8\sum_{a : \Delta_a > 0}\frac{\ln T}{\Delta_a} + \Bigl(1 + \frac{\pi^2}{3}\Bigr)\sum_a \Delta_a. \label{eq:bandit-ucb1}
$$
{{< /theorem >}}

The bound has the optimal $\ln T$ rate, but its constant $8/\Delta_a$ exceeds the Lai–Robbins constant $\Delta_a/\mathrm{KL} \le 1/(2\Delta_a)$ by a factor of at least $16$, because Hoeffding's inequality uses only the range of the rewards, not their actual distribution.{{< cite "auer2002" >}} **KL-UCB**{{< index "KL-UCB" >}} closes the gap by building the confidence bound from the divergence itself: it selects the arm maximizing

$$
U_t(a) = \max\bigl\{\mu \in [0, 1] : N_t(a)\,\mathrm{KL}\bigl(Q_t(a), \mu\bigr) \le \ln t + c\ln\ln t\bigr\}, \label{eq:bandit-klucb}
$$

the largest mean still statistically compatible with the data. Garivier and Cappé proved that for Bernoulli rewards KL-UCB attains the Lai–Robbins constant, so it is asymptotically optimal, and that for general bounded rewards its regret bound is uniformly better than UCB1's.{{< cite "garivier2011" >}}{{< sidenote >}}**Beyond Sutton and Barto (2018).** KL-UCB (COLT 2011) is not in the book. Its analysis uses $c = 3$; the authors recommend $c = 0$ in practice. Solving {{< eqref "eq:bandit-klucb" >}} needs a one-dimensional root search per arm, since the KL divergence is increasing in $\mu$ above $Q_t(a)$.{{< /sidenote >}}

### Thompson Sampling {#sec:bandit-thompson}

The oldest bandit algorithm is Bayesian. Thompson (1933), thinking of clinical trials, asked for the probability that one unknown success rate exceeds another given the evidence, and proposed to allocate each new patient to a treatment *with that probability*.{{< cite "thompson1933" >}} **Thompson sampling**{{< index "Thompson sampling" >}} (or posterior sampling) does exactly this: sample one value from the posterior of each arm and play the arm whose sample is largest. Each arm is then chosen with its posterior probability of being optimal. For Bernoulli rewards with $\operatorname{Beta}(1, 1)$ priors, the posterior of an arm with $s$ successes and $f$ failures is $\operatorname{Beta}(1 + s, 1 + f)$, so the algorithm needs two counters per arm.

{{< thm kind="algorithm" note="Thompson Sampling for Bernoulli Bandits" label="alg:bandit-thompson" >}}
**Initialization:** $S(a) \leftarrow 0$, $F(a) \leftarrow 0$ for all $a$.

**Loop** forever:

1. For each $a$, sample $\theta_a \sim \operatorname{Beta}\bigl(1 + S(a),\, 1 + F(a)\bigr)$.
2. $A \leftarrow \operatorname{argmax}_a \theta_a$; $R \leftarrow \text{bandit}(A) \in \{0, 1\}$.
3. If $R = 1$ then $S(A) \leftarrow S(A) + 1$, else $F(A) \leftarrow F(A) + 1$.
{{< /thm >}}

Thompson's own question can be answered exactly. With uniform priors, an arm with two successes and one failure and an arm with one success and two failures have posteriors $\operatorname{Beta}(3, 2)$ and $\operatorname{Beta}(2, 3)$:

{{< marginnote >}}The probability that Thompson sampling plays the first arm: $\Pr\{\theta_1 > \theta_2\}$ for independent $\theta_1 \sim \operatorname{Beta}(3, 2)$, $\theta_2 \sim \operatorname{Beta}(2, 3)$.{{< /marginnote >}}

```js
await show`Probability[x > y, {x \[Distributed] BetaDistribution[3, 2], y \[Distributed] BetaDistribution[2, 3]}]`
```

$$
\Pr\{\theta_1 > \theta_2\} = \frac{53}{70}
$$

So the arm that looks better is played $53/70 \approx 76\%$ of the time, not always: the posterior spread *is* the exploration, and it shrinks automatically as evidence accumulates. For decades the method had no regret guarantee. Agrawal and Goyal (COLT 2012) gave the first logarithmic bound,{{< cite "agrawal2012" >}} and Kaufmann, Korda and Munos (ALT 2012) proved that for Bernoulli rewards Thompson sampling attains the Lai–Robbins constant, settling a question open since 1933.{{< cite "kaufmann2012" >}}{{< sidenote >}}**Beyond Sutton and Barto (2018).** The book mentions Thompson sampling in its summary as performing similarly to the best distribution-free methods. The optimality results (Agrawal and Goyal 2012; Kaufmann et al. 2012) predate the second edition but are not discussed there; since then, posterior sampling has been extended to linear and contextual bandits and to full MDPs, and is widely used in online experimentation.{{< /sidenote >}} In practice it is often the best performer, needs no tuning constant, and extends naturally to structured problems wherever a posterior can be sampled.

The Bayesian view also reaches the *exactly optimal* policy that the book alludes to: with a known prior and discounting, Gittins showed that the optimal policy plays the arm with the largest **Gittins index**{{< index "Gittins index" >}}, computed separately for each arm.{{< cite "gittins1979" >}} It needs the prior, does not extend to the full reinforcement learning problem, and is costly to compute; the frequentist index policies above approximate its behavior without those requirements. Everything in this chapter, however, lives in a single situation. {{< xref "ch:mdp" "full" >}} lets actions change the situation and so delay their consequences, which is the full reinforcement learning problem; the incremental estimates, step sizes and $\varepsilon$-greedy exploration built here reappear in almost every method that follows.

## Exercises {#sec:bandit-exercises}

{{< thm kind="exercise" label="ex:bandit-general-weights" >}}
(Sutton and Barto, Exercise 2.4.) If the step sizes $\alpha_n$ are not constant, $Q_{n+1}$ is still a weighted average of $Q_1$ and the rewards. Find the weights, and check that they sum to one.
{{< /thm >}}

{{< details summary="Solution" >}}
Unrolling $Q_{n+1} = (1 - \alpha_n)Q_n + \alpha_n R_n$ gives

$$
Q_{n+1} = \prod_{j=1}^n (1 - \alpha_j)\,Q_1 + \sum_{i=1}^n \alpha_i\prod_{j=i+1}^n(1 - \alpha_j)\,R_i :
$$

a reward is weighted by its step size times the product of the "forgetting factors" of all later steps. For $\alpha_j = \alpha$ this is {{< eqref "eq:bandit-recency" >}}; for $\alpha_j = 1/j$ the product telescopes to $i/n$ and every weight is $1/n$. The sum is one by induction: if the weights of $Q_n$ sum to one, those of $Q_{n+1}$ sum to $(1-\alpha_n)\cdot 1 + \alpha_n = 1$.

{{< marginnote >}}Three updates with symbolic step sizes $\alpha_1, \alpha_2, \alpha_3$, minus the weighted average with the product weights above: identically zero.{{< /marginnote >}}

```js
await show`Simplify[Fold[Function[{qq, ar}, qq + ar[[1]] (ar[[2]] - qq)], Subscript[Q, 1], Table[{Subscript[\[Alpha], i], Subscript[R, i]}, {i, 3}]] - (Product[1 - Subscript[\[Alpha], j], {j, 3}] Subscript[Q, 1] + Sum[Subscript[\[Alpha], i] Product[1 - Subscript[\[Alpha], j], {j, i + 1, 3}] Subscript[R, i], {i, 3}])]`
```

$$
Q_4 - \Bigl(\prod_{j=1}^{3}(1 - \alpha_j)\,Q_1 + \sum_{i=1}^{3}\alpha_i\prod_{j=i+1}^{3}(1 - \alpha_j)\,R_i\Bigr) =
0
$$
{{< /details >}}

{{< thm kind="exercise" label="ex:bandit-ucb-spike" >}}
(Exercise 2.8.) On the testbed, UCB with $c = 2$ shows a distinct spike in average reward at step $11$, followed by a drop. Explain both, and why the spike is smaller with $c = 1$.
{{< /thm >}}

{{< details summary="Solution" >}}
In the first $10$ steps every action has $N_t(a) = 0$ and is maximizing, so UCB plays each of the ten arms once, in random order: the average reward is about $0$. At step $11$ all arms have $N = 1$ and the same bonus $c\sqrt{\ln 11}$, so the choice is the greedy one on single samples, which picks the optimal arm, or a very good one, far more often than chance: the reward jumps. Now that arm has $N = 2$ and a bonus $c\sqrt{\ln 12/2}$, while every other arm still has $c\sqrt{\ln 12} \approx 1.58\,c$. With $c = 2$ the difference in bonuses, $2(1.58 - 1.11) \approx 0.93$, exceeds the typical gap between the best and the other single-sample estimates, so on step $12$ and the following ones UCB switches to other, mostly worse, arms to equalize uncertainty: the average reward drops. With $c = 1$ the bonus difference is half as large, fewer arms overcome the value gap, and both the jump and the drop are smaller.
{{< /details >}}

{{< thm kind="exercise" label="ex:bandit-logistic" >}}
(Exercise 2.9.) Show that for two actions the soft-max distribution is the logistic (sigmoid) function of the difference of preferences, and write the gradient bandit update for that difference.
{{< /thm >}}

{{< details summary="Solution" >}}
Dividing numerator and denominator by $e^{H(1)}$ gives $\pi(1) = 1/(1 + e^{-(H(1) - H(2))}) = \sigma(H(1) - H(2))$, with $\sigma$ the logistic function.

{{< marginnote >}}The two-action soft-max minus the logistic function of the preference difference.{{< /marginnote >}}

```js
await show`FullSimplify[Exp[Subscript[H, 1]]/(Exp[Subscript[H, 1]] + Exp[Subscript[H, 2]]) - LogisticSigmoid[Subscript[H, 1] - Subscript[H, 2]]]`
```

$$
\frac{e^{H_1}}{e^{H_1}+e^{H_2}} - \sigma(H_1 - H_2) = 0
$$

Only $D = H(1) - H(2)$ matters. By {{< eqref "eq:bandit-gradient-update" >}}, $H(1)$ changes by $\alpha(R - \bar R)(\mathbb{1}_{A=1} - \pi(1))$ and $H(2)$ by $\alpha(R - \bar R)(\mathbb{1}_{A=2} - \pi(2)) = -\alpha(R - \bar R)(\mathbb{1}_{A=1} - \pi(1))$, so $D \leftarrow D + 2\alpha(R - \bar R)(\mathbb{1}_{A=1} - \sigma(D))$: logistic regression of the event "action 1 was chosen" on a constant, weighted by the advantage $R - \bar R$, exactly the form of the policy-gradient updates of {{< xref "ch:pg" "full" >}}.
{{< /details >}}

{{< thm kind="exercise" label="ex:bandit-contextual" >}}
(Exercise 2.10.) A two-armed bandit has success probabilities $(0.1, 0.2)$ in case A and $(0.9, 0.8)$ in case B, each case occurring with probability $1/2$ independently at each step. What is the best expected success if you cannot tell the cases apart, and how should you behave? What if you are told the case at each step (but not the values)?
{{< /thm >}}

{{< details summary="Solution" >}}
Without the signal, action 1 succeeds with probability $\frac12(0.1 + 0.9) = 0.5$ and action 2 with $\frac12(0.2 + 0.8) = 0.5$. Every policy, even a randomized one, earns $0.5$, so nothing can be learned: any behavior is optimal. With the signal, the task is a contextual bandit with two contexts; the best policy plays action 2 in case A and action 1 in case B, earning $\frac12(0.2 + 0.9) = 0.55$. To find this policy one runs a separate bandit learner in each context, which is the simplest associative search method; the gain of $0.05$ per step is the value of the information in the signal.
{{< /details >}}

{{< thm kind="exercise" label="ex:bandit-regret-eps" >}}
Using {{< eqref "eq:bandit-regret" >}}, show that $\varepsilon$-greedy with a fixed $\varepsilon > 0$ has regret growing linearly in $T$, and find the slope. Show that the decreasing schedule $\varepsilon_t = \min\{1, C/t\}$ makes the expected number of exploratory steps grow only logarithmically.
{{< /thm >}}

{{< details summary="Solution" >}}
Each step explores with probability $\varepsilon$ and then picks every arm with probability $1/k$, so $\mathbb{E}[N_T(a)] \ge \varepsilon T/k$ for every suboptimal arm and $\mathcal{L}_T \ge \frac{\varepsilon T}{k}\sum_a \Delta_a$; by {{< xref "prop:bandit-eps-limit" "full" >}} the slope tends to exactly $\frac{\varepsilon}{k}\sum_a\Delta_a$, the gap between $q_\star$ and {{< eqref "eq:bandit-eps-limit" >}}. With $\varepsilon_t = C/t$ (for $t \ge C$) the expected number of exploratory steps up to $T$ is $\sum_t \varepsilon_t \approx C\ln T$, and each costs at most the average gap: the exploration regret is logarithmic. Auer et al. showed that with $C$ of order $k/\Delta_{\min}^2$ the greedy steps are then also correct with high enough probability, giving logarithmic regret overall; the catch is that $C$ must be tuned to the unknown smallest gap, which UCB and Thompson sampling do not need.{{< cite "auer2002" >}}
{{< /details >}}
