---
title: "On-policy Control with Approximation"
linkTitle: "Control with Approximation"
weight: 20
label: "ch:control-approx"
---

{{< newthought "Control with a function approximator" />}} looks at first like a routine extension of {{< xref "ch:vfa" "full" >}}: approximate action values $\hat q(s, a, \mathbf{w}) \approx q_\pi(s, a)$ instead of state values, act $\varepsilon$-greedily with respect to them, and let generalized policy iteration do the rest.{{< cite "sutton2018" >}} For episodic tasks this is exactly what we do, and the result is semi-gradient Sarsa. For continuing tasks the extension forces a surprising retreat. Once states can no longer be told apart, the discounted formulation stops defining a sensible problem: averaged over the states the policy visits, the discounted value of *every* policy is its average reward divided by $1 - \gamma$, whatever $\gamma$ is. We therefore replace discounting by the **average-reward** setting, with *differential* returns, values, Bellman equations and TD errors. This chapter develops both halves and proves the facts on which the change of setting rests.

## Episodic Semi-gradient Control {#sec:ctl-episodic}

Training examples now have the form $S_t, A_t \mapsto U_t$, where $U_t$ is any approximation of $q_\pi(S_t, A_t)$: a Monte Carlo return, a one-step or an $n$-step Sarsa target. The semi-gradient update {{< eqref "eq:vfa-semigradient" >}} carries over word for word,

$$
\mathbf{w}_{t+1} \doteq \mathbf{w}_t + \alpha\bigl[U_t - \hat q(S_t, A_t, \mathbf{w}_t)\bigr]\nabla\hat q(S_t, A_t, \mathbf{w}_t), \label{eq:ctl-q-update}
$$

and with the one-step target it becomes **episodic semi-gradient Sarsa**{{< index "semi-gradient Sarsa" >}}, the function-approximation form of {{< xref "alg:td-sarsa" "full" >}}:

$$
\begin{aligned}
\mathbf{w}_{t+1} \doteq \mathbf{w}_t &+ \alpha\bigl[R_{t+1} + \gamma\hat q(S_{t+1}, A_{t+1}, \mathbf{w}_t) - \hat q(S_t, A_t, \mathbf{w}_t)\bigr] \\
&\times \nabla\hat q(S_t, A_t, \mathbf{w}_t). \label{eq:ctl-sarsa}
\end{aligned}
$$

For a *fixed* policy this is nothing new. The pairs $(S_t, A_t)$ form a Markov chain with transition probabilities $p(s' \mid s, a)\,\pi(a' \mid s')$, and with linear $\hat q(s, a, \mathbf{w}) = \mathbf{w}^\top\mathbf{x}(s, a)$ the update is linear TD(0) on that chain. Everything in {{< xref "sec:vfa-linear" "full" >}} applies with state–action pairs in place of states: convergence to a TD fixed point, and the error bound {{< xref "thm:vfa-td-bound" "full" >}} in the norm weighted by the on-policy distribution of pairs.

Control couples this evaluation with improvement. If the action set is finite and small, we compute $\hat q(S_t, a, \mathbf{w}_t)$ for every $a$, find the greedy action, and act $\varepsilon$-greedily; the same policy generates the data and is evaluated, so the method is on-policy. Large or continuous action sets make the maximization itself a problem, one of the reasons for the policy-gradient methods of {{< xref "ch:pg" "full" >}}.

{{< thm kind="algorithm" note="Episodic Semi-gradient Sarsa" label="alg:ctl-sarsa" >}}
**Input:** a differentiable $\hat q : \mathcal{S} \times \mathcal{A} \times \mathbb{R}^d \to \mathbb{R}$. **Parameters:** $\alpha > 0$, small $\varepsilon > 0$. **Initialize:** $\mathbf{w}$ arbitrarily (e.g. $\mathbf{w} = \mathbf{0}$).

1. Loop for each episode: choose initial $S$ and $A$ (e.g. $\varepsilon$-greedy w.r.t. $\hat q(S, \cdot, \mathbf{w})$). Repeat:
   1. Take $A$, observe $R, S'$.
   2. If $S'$ is terminal: $\mathbf{w} \leftarrow \mathbf{w} + \alpha[R - \hat q(S, A, \mathbf{w})]\nabla\hat q(S, A, \mathbf{w})$, and go to the next episode.
   3. Choose $A'$ $\varepsilon$-greedily w.r.t. $\hat q(S', \cdot, \mathbf{w})$.
   4. $\mathbf{w} \leftarrow \mathbf{w} + \alpha[R + \gamma\hat q(S', A', \mathbf{w}) - \hat q(S, A, \mathbf{w})]\nabla\hat q(S, A, \mathbf{w})$.
   5. $S \leftarrow S'$, $A \leftarrow A'$.
{{< /thm >}}

With a *changing* policy the guarantees weaken. The $\varepsilon$-greedy policy is a discontinuous function of $\mathbf{w}$: an arbitrarily small change of weights can flip the greedy action, which changes the on-policy distribution, which changes the fixed point. Gordon showed that linear Sarsa with $\varepsilon$-greedy improvement need not converge, but stays in a bounded region where it may *chatter*{{< index "chattering" >}} among policies;{{< cite "gordon2001" >}} Perkins and Precup proved convergence when the improvement operator is a sufficiently smooth (Lipschitz) function of the action values.{{< cite "perkins2003" >}} The deeper reason, discussed in {{< xref "sec:ctl-deprecating" "full" >}}, is that with approximation the policy improvement theorem is lost.

### The Mountain Car {#sec:ctl-mountain-car}

An underpowered car{{< index "mountain car" >}} sits in a valley and must reach the top of the hill on its right. Gravity is stronger than the engine, so the car must first back up the left slope and then use the momentum gained. Things have to get worse (farther from the goal) before they can get better, a structure on which many control methods fail without help. The state is position $x_t \in [-1.2, 0.5]$ and velocity $\dot x_t \in [-0.07, 0.07]$; the actions are $A_t \in \{-1, 0, +1\}$ (full reverse, zero, full forward throttle); and the simplified physics is

$$
\begin{aligned}
\dot x_{t+1} &\doteq \operatorname{bound}\bigl[\dot x_t + 0.001A_t - 0.0025\cos(3x_t)\bigr], \\
x_{t+1} &\doteq \operatorname{bound}\bigl[x_t + \dot x_{t+1}\bigr],
\end{aligned}
$$

where $\operatorname{bound}$ clips to the intervals, the velocity is reset to zero at the left wall, and reaching $x = 0.5$ ends the episode. The reward is $-1$ per step, so $-q_*$ is the number of steps to go. Episodes start at a random $x_0 \in [-0.6, -0.4)$ with zero velocity.

Sutton and Barto tile-code the two continuous variables with eight $8 \times 8$ grid tilings, asymmetrically offset, separately for each action, and run semi-gradient Sarsa with $\hat q = \mathbf{w}^\top\mathbf{x}(s, a)$. The interesting part is exploration. All true values are negative, so initial weights $\mathbf{w} = \mathbf{0}$ are *optimistic*{{< index "optimistic initial values" >}}: every state–action pair the car has tried soon looks worse than those it has not, and even with $\varepsilon = 0$ the car is driven to new parts of state space, spiraling outwards in the $(x, \dot x)$ plane until it swings high enough to escape. Optimistic initialization, a tabular trick of {{< xref "ch:bandits" "full" >}}, survives generalization here because tile coding generalizes only locally. With step sizes $\alpha$ around $0.1/8$ to $0.5/8$ (that is, $0.1$ to $0.5$ divided by the number of tilings, as {{< eqref "eq:vfa-step-size" >}} suggests), episodes shrink from about a thousand steps to a couple of hundred or fewer within a few hundred episodes.

## n-step Semi-gradient Sarsa {#sec:ctl-nstep}

Replacing the one-step target by the $n$-step return of {{< eqref "eq:nstep-return" >}}, now bootstrapping from $\hat q$,

$$
\begin{aligned}
G_{t:t+n} \doteq{} &R_{t+1} + \gamma R_{t+2} + \dots + \gamma^{n-1}R_{t+n} \\
&+ \gamma^n\hat q(S_{t+n}, A_{t+n}, \mathbf{w}_{t+n-1}), \label{eq:ctl-nstep-return}
\end{aligned}
$$

for $t + n < T$, with $G_{t:t+n} \doteq G_t$ if $t + n \ge T$, gives the update $\mathbf{w}_{t+n} \doteq \mathbf{w}_{t+n-1} + \alpha[G_{t:t+n} - \hat q(S_t, A_t, \mathbf{w}_{t+n-1})]\nabla\hat q(S_t, A_t, \mathbf{w}_{t+n-1})$.

{{< thm kind="algorithm" note="Episodic Semi-gradient n-step Sarsa" label="alg:ctl-nstep-sarsa" >}}
**Input:** differentiable $\hat q$; a policy $\pi$ if evaluating. **Parameters:** $\alpha > 0$, $\varepsilon > 0$, integer $n \ge 1$. **Initialize:** $\mathbf{w}$ arbitrarily; stored $S_t, A_t, R_t$ may be indexed mod $n + 1$.

1. Loop for each episode: store $S_0$ and $A_0$ ($\sim\pi$ or $\varepsilon$-greedy w.r.t. $\hat q(S_0, \cdot, \mathbf{w})$); $T \leftarrow \infty$.
2. For $t = 0, 1, 2, \dots$:
   1. If $t < T$: take $A_t$, store $R_{t+1}, S_{t+1}$. If $S_{t+1}$ is terminal, $T \leftarrow t + 1$; else store $A_{t+1}$ chosen as in step 1.
   2. $\tau \leftarrow t - n + 1$. If $\tau \ge 0$:
      1. $G \leftarrow \sum_{i=\tau+1}^{\min(\tau+n, T)}\gamma^{i-\tau-1}R_i$; if $\tau + n < T$, $G \leftarrow G + \gamma^n\hat q(S_{\tau+n}, A_{\tau+n}, \mathbf{w})$.
      2. $\mathbf{w} \leftarrow \mathbf{w} + \alpha[G - \hat q(S_\tau, A_\tau, \mathbf{w})]\nabla\hat q(S_\tau, A_\tau, \mathbf{w})$.
   3. Stop when $\tau = T - 1$.
{{< /thm >}}

On the mountain car the familiar pattern of {{< xref "ch:nstep" "full" >}} returns: $n = 8$ learns faster and reaches shorter episodes than $n = 1$, and over the first fifty episodes an intermediate $n$ (four in Sutton and Barto's sweep over $n$ and $\alpha$) does best. Large $n$ also brings larger variance across runs, because long returns sum many random rewards. A Monte Carlo version ($n = \infty$) is possible in principle but nearly useless here: the first episodes are long, and nothing is learned until one of them ends.

## Average Reward: A New Problem Setting for Continuing Tasks {#sec:ctl-average-reward}

Alongside the episodic and the discounted formulations of {{< xref "ch:mdp" "full" >}} there is a third classical one for continuing tasks, standard in dynamic programming: the agent cares about delayed rewards as much as immediate ones, and judges a policy by its **average reward**{{< index "average reward" >}}

$$
\begin{aligned}
r(\pi) &\doteq \lim_{h \to \infty}\frac{1}{h}\sum_{t=1}^h \mathbb{E}\bigl[R_t \mid S_0, A_{0:t-1} \sim \pi\bigr] \\
&= \sum_s \mu_\pi(s)\sum_a \pi(a \mid s)\sum_{s', r}p(s', r \mid s, a)\,r . \label{eq:ctl-average-reward}
\end{aligned}
$$

Here $\mu_\pi(s) \doteq \lim_{t \to \infty}\Pr\{S_t = s \mid A_{0:t-1} \sim \pi\}$ is the **steady-state distribution**{{< index "steady-state distribution" >}}, assumed to exist for every $\pi$ and not to depend on $S_0$. This assumption on the MDP is called **ergodicity**{{< index "ergodicity" >}}: where the process starts, and any early decision, has only a transient effect. For a finite MDP it holds when every policy induces an irreducible, aperiodic chain, and we assume this throughout. The steady-state distribution is the one that reproduces itself under the policy,

$$
\sum_s \mu_\pi(s)\sum_a \pi(a \mid s)\,p(s' \mid s, a) = \mu_\pi(s'), \qquad \text{i.e.}\quad \mu_\pi^\top\mathbf{P}_\pi = \mu_\pi^\top . \label{eq:ctl-stationary}
$$

Policies are ordered by $r(\pi)$, and those attaining the maximum are optimal.{{< sidenote >}}Finer distinctions are possible among the policies with maximal average reward: one may also compare the transient rewards collected on the way to the steady state, which is what the differential values below measure. The sharpest criterion is Blackwell's; see {{< xref "sec:ctl-beyond-blackwell" "full" >}}.{{< /sidenote >}} Returns measure rewards relative to the average, through the **differential return**{{< index "differential return" >}}

$$
G_t \doteq R_{t+1} - r(\pi) + R_{t+2} - r(\pi) + R_{t+3} - r(\pi) + \cdots, \label{eq:ctl-differential-return}
$$

and the **differential value functions**{{< index "differential value function" >}} $v_\pi(s) \doteq \mathbb{E}_\pi[G_t \mid S_t = s]$, $q_\pi(s, a) \doteq \mathbb{E}_\pi[G_t \mid S_t = s, A_t = a]$, with the same notation as before. The series converges: by ergodicity $\mathbb{E}[R_{t+1} \mid S_0 = s] - r(\pi) = \bigl((\mathbf{P}_\pi^t - \mathbf{1}\mu_\pi^\top)\mathbf{r}_\pi\bigr)(s)$ tends to zero geometrically. A one-step analysis, exactly as in {{< xref "ch:mdp" "full" >}} but with every $\gamma$ removed and every reward replaced by its excess over the average, gives the **differential Bellman equations**

$$
\begin{aligned}
v_\pi(s) &= \sum_a \pi(a \mid s)\sum_{r, s'}p(s', r \mid s, a)\bigl[r - r(\pi) + v_\pi(s')\bigr], \\
q_\pi(s, a) &= \sum_{r, s'}p(s', r \mid s, a)\Bigl[r - r(\pi) + \sum_{a'}\pi(a' \mid s')\,q_\pi(s', a')\Bigr], \\
v_*(s) &= \max_a\sum_{r, s'}p(s', r \mid s, a)\bigl[r - \max_\pi r(\pi) + v_*(s')\bigr], \\
q_*(s, a) &= \sum_{r, s'}p(s', r \mid s, a)\Bigl[r - \max_\pi r(\pi) + \max_{a'}q_*(s', a')\Bigr].
\end{aligned} \label{eq:ctl-diff-bellman}
$$

They differ from the discounted ones in a way that matters: they do not determine $v_\pi$ by themselves.

{{< proposition note="Differential Bellman Equations Determine Values up to a Constant" label="prop:ctl-diff-bellman" >}}
Let $\mathbf{P} = \mathbf{P}_\pi$ be irreducible with stationary distribution $\mu$, and $\mathbf{r} = \mathbf{r}_\pi$. The system $\mathbf{v} = \mathbf{r} - \rho\mathbf{1} + \mathbf{P}\mathbf{v}$ in the unknowns $(\rho, \mathbf{v})$ has solutions, every solution has $\rho = \mu^\top\mathbf{r} = r(\pi)$, and the solutions in $\mathbf{v}$ are exactly $\mathbf{v}_\pi + c\mathbf{1}$, $c \in \mathbb{R}$. The differential value function is the unique solution with $\mu^\top\mathbf{v} = 0$.
{{< /proposition >}}

{{< proof >}}
Multiply the equation by $\mu^\top$ and use $\mu^\top\mathbf{P} = \mu^\top$: $\mu^\top\mathbf{v} = \mu^\top\mathbf{r} - \rho + \mu^\top\mathbf{v}$, so $\rho = \mu^\top\mathbf{r}$. The difference of two solutions satisfies $\mathbf{u} = \mathbf{P}\mathbf{u}$; at a state where $u$ is largest, $u(s) = \sum_{s'}\mathbf{P}_{ss'}u(s')$ forces $u(s') = u(s)$ for every successor, and by irreducibility the maximum spreads to all states, so $\mathbf{u} = c\mathbf{1}$. The differential value function solves the system: splitting off the first reward in {{< eqref "eq:ctl-differential-return" >}} gives the first line of {{< eqref "eq:ctl-diff-bellman" >}}. It is centered, because $\mu^\top(\mathbf{P}^t - \mathbf{1}\mu^\top) = \mathbf{0}^\top$ for every $t$, so each term of $\mu^\top\mathbf{v}_\pi = \sum_t\mu^\top(\mathbf{P}^t - \mathbf{1}\mu^\top)\mathbf{r}$ vanishes.
{{< /proof >}}

Only differences of differential values matter for choosing actions, so the additive constant is harmless; but it means that a learning algorithm may converge to $\mathbf{v}_\pi$ *plus an offset* that depends on its initialization, and for linear approximation that the matrix $\mathbf{X}^\top\mathbf{D}(\mathbf{I} - \mathbf{P})\mathbf{X}$ is singular whenever the constant function is representable.

### Discounted Values Near γ = 1 {#sec:ctl-laurent}

How do the discounted values $\mathbf{v}_\gamma \doteq (\mathbf{I} - \gamma\mathbf{P})^{-1}\mathbf{r}$ of {{< xref "ch:mdp" "full" >}} relate to these new objects? They blow up as $\gamma \to 1$, and the way they blow up contains the whole average-reward theory.

{{< theorem note="Laurent Expansion of Discounted Values" label="thm:ctl-laurent" >}}{{< index "Laurent expansion" >}}
Let $\mathbf{P}$ be irreducible and aperiodic with stationary distribution $\mu$, let $\mathbf{P}^* = \mathbf{1}\mu^\top$, and define the **deviation matrix**{{< index "deviation matrix" >}} $\mathbf{H} \doteq (\mathbf{I} - \mathbf{P} + \mathbf{P}^*)^{-1} - \mathbf{P}^*$. Then $\mathbf{v}_\pi = \mathbf{H}\mathbf{r}$, and as $\gamma \to 1^-$
$$
\mathbf{v}_\gamma = \frac{r(\pi)}{1 - \gamma}\mathbf{1} + \mathbf{v}_\pi + O(1 - \gamma). \label{eq:ctl-laurent}
$$
{{< /theorem >}}

{{< proof >}}
Since $\mathbf{P}\mathbf{P}^* = \mathbf{P}^*\mathbf{P} = \mathbf{P}^*\mathbf{P}^* = \mathbf{P}^*$, induction gives $\mathbf{P}^t - \mathbf{P}^* = (\mathbf{P} - \mathbf{P}^*)^t$ for $t \ge 1$. For an irreducible aperiodic chain $\mathbf{P}^t \to \mathbf{P}^*$, so the spectral radius of $\mathbf{Q} = \mathbf{P} - \mathbf{P}^*$ is less than one. Expanding the Neumann series,
$$
\begin{aligned}
(\mathbf{I} - \gamma\mathbf{P})^{-1} &= \sum_{t \ge 0}\gamma^t\mathbf{P}^t = \frac{\mathbf{P}^*}{1 - \gamma} + \sum_{t \ge 0}\gamma^t(\mathbf{P}^t - \mathbf{P}^*) \\
&= \frac{\mathbf{P}^*}{1 - \gamma} + (\mathbf{I} - \gamma\mathbf{Q})^{-1} - \mathbf{P}^*,
\end{aligned}
$$
where the $t = 0$ term $\mathbf{I} - \mathbf{P}^*$ was rewritten as $\mathbf{Q}^0 - \mathbf{P}^*$. The last two terms are analytic in $\gamma$ on a neighborhood of $\gamma = 1$, where they equal $(\mathbf{I} - \mathbf{Q})^{-1} - \mathbf{P}^* = \mathbf{H}$; so they are $\mathbf{H} + O(1 - \gamma)$. Multiply by $\mathbf{r}$ and use $\mathbf{P}^*\mathbf{r} = (\mu^\top\mathbf{r})\mathbf{1} = r(\pi)\mathbf{1}$. Finally $\mathbf{H}\mathbf{r} = \sum_{t \ge 0}(\mathbf{P}^t - \mathbf{P}^*)\mathbf{r}$, which is $\mathbf{v}_\pi$ term by term.
{{< /proof >}}

The leading term is the average reward, the same for all states; the constant term is the differential value; only higher-order terms distinguish discount rates. Equation {{< eqref "eq:ctl-laurent" >}} also gives the alternative definition $v_\pi(s) = \lim_{\gamma \to 1}\bigl(v_\gamma(s) - r(\pi)/(1 - \gamma)\bigr)$, which remains meaningful for periodic chains where the series {{< eqref "eq:ctl-differential-return" >}} oscillates ({{< xref "ex:ctl-periodic" "full" >}}).

### Differential Semi-gradient Sarsa {#sec:ctl-diff-sarsa}

To learn, we need an estimate $\bar R_t$ of $r(\pi)$ and the **differential TD errors**{{< index "differential TD error" >}}

$$
\begin{aligned}
\delta_t &\doteq R_{t+1} - \bar R_t + \hat v(S_{t+1}, \mathbf{w}_t) - \hat v(S_t, \mathbf{w}_t), \\
\delta_t &\doteq R_{t+1} - \bar R_t + \hat q(S_{t+1}, A_{t+1}, \mathbf{w}_t) - \hat q(S_t, A_t, \mathbf{w}_t),
\end{aligned} \label{eq:ctl-differential-td-error}
$$

for state and action values. With these in place of {{< eqref "eq:td-error" >}}, the algorithms and much of the theory carry over. In particular, at the true average reward and the true differential values the expected differential TD error is zero in every state, for every offset $c$ in {{< xref "prop:ctl-diff-bellman" "full" >}}. The update of the weights is $\mathbf{w}_{t+1} = \mathbf{w}_t + \alpha\delta_t\nabla\hat q(S_t, A_t, \mathbf{w}_t)$. The average-reward estimate is moved by the *TD error* too, $\bar R \leftarrow \bar R + \beta\delta_t$, rather than by $R_{t+1} - \bar R$; both converge, but $\delta_t$ has far lower variance once the values are roughly right, because it has the predictable part of the reward fluctuation removed ({{< xref "ex:ctl-delta" "full" >}}).

{{< thm kind="algorithm" note="Differential Semi-gradient Sarsa" label="alg:ctl-diff-sarsa" >}}
**Input:** differentiable $\hat q : \mathcal{S} \times \mathcal{A} \times \mathbb{R}^d \to \mathbb{R}$. **Parameters:** $\alpha, \beta > 0$, $\varepsilon > 0$. **Initialize:** $\mathbf{w}$ and $\bar R \in \mathbb{R}$ arbitrarily (e.g. $\mathbf{0}$ and $0$); state $S$ and action $A$.

1. Loop for each step:
   1. Take $A$, observe $R, S'$; choose $A'$ $\varepsilon$-greedily w.r.t. $\hat q(S', \cdot, \mathbf{w})$.
   2. $\delta \leftarrow R - \bar R + \hat q(S', A', \mathbf{w}) - \hat q(S, A, \mathbf{w})$.
   3. $\bar R \leftarrow \bar R + \beta\delta$.
   4. $\mathbf{w} \leftarrow \mathbf{w} + \alpha\delta\nabla\hat q(S, A, \mathbf{w})$.
   5. $S \leftarrow S'$, $A \leftarrow A'$.
{{< /thm >}}

This is the on-policy analogue of Schwartz's *R-learning*{{< index "R-learning" >}}.{{< cite "schwartz1993" >}} Sutton and Barto's test case is an **access-control queuing**{{< index "access-control queuing" >}} task: customers of four priorities, paying $1, 2, 4$ or $8$, arrive at a queue in front of ten servers; at each step the customer at the head is accepted (if a server is free) or rejected, and each busy server frees up with probability $0.06$. Tabular differential Sarsa ($\alpha = \beta = 0.01$, $\varepsilon = 0.1$, two million steps) learns to accept the highest priority whenever possible and the lower priorities only when enough servers are free, with $\bar R$ near $2.31$. The problem is too large to be worth reproducing exactly here; the mechanism is visible on a two-state chain.

### In Wolfram Language {#sec:ctl-wl-average}

Take two states and two actions, *stay* and *go* (to the other state). The policy goes with probability $a$ from state 1 and $b$ from state 2, and every step spent in state $s$ pays $r_s$, whatever the action. First the chain, the policy and the stationary distribution, then $r(\pi)$ as the triple sum of {{< eqref "eq:ctl-average-reward" >}}:

{{< marginnote >}}The state-to-state transition matrix of the policy: leave state 1 with probability $a$, state 2 with probability $b$.{{< /marginnote >}}

```js
const P2 = await show`{{1 - a, a}, {b, 1 - b}}`
```

$$
\mathbf{P}_\pi = \left(
\begin{array}{cc}
 1-a & a \\
 b & 1-b \\
\end{array}
\right)
$$

{{< marginnote >}}The policy itself, as the probability of *go* in each state; *stay* has the complementary probability.{{< /marginnote >}}

```js
const piGo = await show`{a, b}`
```

$$
\bigl(\pi(\text{go} \mid s)\bigr)_{s = 1, 2} = \{a,b\}
$$

{{< marginnote >}}$\mu$ is the normalized left null vector of $\mathbf{P}_\pi - \mathbf{I}$: each state is occupied in proportion to the rate of leaving the other.{{< /marginnote >}}

```js
const mu2 = await show`With[{n = First[NullSpace[Transpose[${P2}] - IdentityMatrix[2]]]}, Simplify[n/Total[n]]]`
```

$$
\mu = \left\{\frac{b}{a+b},\frac{a}{a+b}\right\}
$$

{{< marginnote >}}The triple sum over states, actions and next states, with deterministic transitions: *go* leads to $3 - s$, *stay* back to $s$.{{< /marginnote >}}

```js
const rho = await show`Simplify[Sum[${mu2}[[s]] Sum[If[act == 2, ${piGo}[[s]], 1 - ${piGo}[[s]]] Sum[Boole[s2 == If[act == 2, 3 - s, s]] Subscript[r, s], {s2, 2}], {act, 2}], {s, 2}]]`
```

$$
r(\pi) = \sum_s \mu(s)\sum_a \pi(a \mid s)\sum_{s', r} p(s', r \mid s, a)\, r = \frac{b r_1+a r_2}{a+b}
$$

Next the differential Bellman equations, solved for $\rho$ and $v_2$ with $v_1$ left free: $\rho$ is forced to be $r(\pi)$, and the values are fixed only up to the free constant, as {{< xref "prop:ctl-diff-bellman" "full" >}} says.

{{< marginnote >}}Two equations, three unknowns $(\rho, v_1, v_2)$: the solution leaves $v_1$ free.{{< /marginnote >}}

```js
await show`Solve[Thread[{Subscript[v, 1], Subscript[v, 2]} == {Subscript[r, 1], Subscript[r, 2]} - \[Rho] + ${P2} . {Subscript[v, 1], Subscript[v, 2]}], {\[Rho], Subscript[v, 2]}]`
```

$$
\bigl\{v = r - \rho\mathbf{1} + \mathbf{P}v\bigr\} \;\Longleftrightarrow\; \left\{\left\{\rho \to -\frac{-b r_1-a r_2}{a+b},v_2\to -\frac{r_1-r_2-a v_1-b v_1}{a+b}\right\}\right\}
$$

The deviation matrix gives the centered solution, and we check that it satisfies the equations with *any* offset $c$ and that $\mu^\top\mathbf{v}_\pi = 0$:

{{< marginnote >}}The limit matrix $\mathbf{P}^* = \mathbf{1}\mu^\top$: every row is the stationary distribution.{{< /marginnote >}}

```js
const Pstar = await show`{${mu2}, ${mu2}}`
```

$$
\mathbf{P}^* = \left(
\begin{array}{cc}
 \frac{b}{a+b} & \frac{a}{a+b} \\
 \frac{b}{a+b} & \frac{a}{a+b} \\
\end{array}
\right)
$$

{{< marginnote >}}The deviation matrix $\mathbf{H} = (\mathbf{I} - \mathbf{P} + \mathbf{P}^*)^{-1} - \mathbf{P}^*$; its rows sum to zero.{{< /marginnote >}}

```js
const H = await show`Simplify[Inverse[IdentityMatrix[2] - ${P2} + ${Pstar}] - ${Pstar}]`
```

$$
\mathbf{H} = \left(
\begin{array}{cc}
 \frac{a}{(a+b)^2} & -\frac{a}{(a+b)^2} \\
 -\frac{b}{(a+b)^2} & \frac{b}{(a+b)^2} \\
\end{array}
\right)
$$

{{< marginnote >}}The reward vector: $r_s$ for each step spent in state $s$.{{< /marginnote >}}

```js
const rvec = await show`{Subscript[r, 1], Subscript[r, 2]}`
```

$$
\mathbf{r} = \left\{r_1,r_2\right\}
$$

{{< marginnote >}}The differential value function $\mathbf{v}_\pi = \mathbf{H}\mathbf{r}$: the state with the larger reward is worth more, by an amount that grows as the chain mixes more slowly.{{< /marginnote >}}

```js
const vdiff = await show`Simplify[${H} . ${rvec}]`
```

$$
\mathbf{v}_\pi = \left\{\frac{a \left(r_1-r_2\right)}{(a+b)^2},\frac{b \left(-r_1+r_2\right)}{(a+b)^2}\right\}
$$

{{< marginnote >}}The expected differential TD error $\mathbf{r} - r(\pi)\mathbf{1} + \mathbf{P}(\mathbf{v}_\pi + c\mathbf{1}) - (\mathbf{v}_\pi + c\mathbf{1})$ at the true average reward, for an arbitrary offset $c$.{{< /marginnote >}}

```js
await show`Simplify[${rvec} - ${rho} + ${P2} . (${vdiff} + c) - (${vdiff} + c)]`
```

$$
\mathbb{E}[\delta \mid S = s]_{s = 1, 2} = \{0,0\}
$$

{{< marginnote >}}And $\mathbf{v}_\pi$ is centered: its $\mu$-average vanishes.{{< /marginnote >}}

```js
await show`Simplify[${mu2} . ${vdiff}]`
```

$$
\mu^\top\mathbf{v}_\pi = 0
$$

Now the Laurent expansion {{< eqref "eq:ctl-laurent" >}}. The kernel expands the discounted value of state 1 around $\gamma = 1$; the pole is $r(\pi)/(1 - \gamma)$ and the constant term is $v_\pi(1)$ computed above.

{{< marginnote >}}The discounted values $\mathbf{v}_\gamma = (\mathbf{I} - \gamma\mathbf{P})^{-1}\mathbf{r}$, with the pole at $\gamma = 1$ in the common denominator.{{< /marginnote >}}

```js
const vgam = await show`Simplify[Inverse[IdentityMatrix[2] - \[Gamma] ${P2}] . ${rvec}]`
```

$$
\mathbf{v}_\gamma = \left\{\frac{(-1+\gamma -b \gamma ) r_1-a \gamma  r_2}{(-1+\gamma ) (1+(-1+a+b) \gamma )},\frac{-b \gamma  r_1+(-1+\gamma -a \gamma ) r_2}{(-1+\gamma ) (1+(-1+a+b) \gamma )}\right\}
$$

{{< marginnote >}}`Series` of $v_\gamma(1)$ at $\gamma = 1$, up to the constant term; the kernel writes powers of $\gamma - 1$.{{< /marginnote >}}

```js
await show`Series[${vgam}[[1]], {\[Gamma], 1, 0}]`
```

$$
v_\gamma(1) = \frac{-b r_1-a r_2}{(a+b) (\gamma -1)}+\frac{a \left(r_1-r_2\right)}{(a+b)^2}+O\left((\gamma -1)^1\right)
$$


{{< marginnote >}}Both components at once: $\mathbf{v}_\gamma$ minus the first two Laurent terms vanishes at $\gamma = 1$.{{< /marginnote >}}

```js
await show`Simplify[Normal[Series[${vgam}, {\[Gamma], 1, 0}]] - (${rho}/(1 - \[Gamma]) + ${vdiff})]`
```

$$
\Bigl[\mathbf{v}_\gamma - \frac{r(\pi)}{1 - \gamma}\mathbf{1} - \mathbf{v}_\pi\Bigr]_{\gamma = 1} = \{0,0\}
$$

## Deprecating the Discounted Setting {#sec:ctl-deprecating}

Discounting served us well with tables, where each state's return can be identified and averaged separately. Now imagine a continuing task whose states are seen only through features that barely tell them apart; in the extreme, all feature vectors are equal. All we have is a stream of rewards. To judge a policy we can average the rewards over a long time, which is the average-reward criterion. Or we can compute the discounted return from each time step and average *those*. In a continuing problem no time step is special, so averaging over time is the only option, and it gives nothing new: every reward $R_t$ appears in the return from time $t-1$ with weight $1$, in the return from $t-2$ with weight $\gamma$, from $t-k-1$ with weight $\gamma^k$, for a total weight of $1/(1 - \gamma)$. Hence the average discounted return is $r(\pi)/(1 - \gamma)$.

{{< proposition note="The Futility of Discounting in Continuing Problems" label="prop:ctl-futility" >}}
For every policy $\pi$ with stationary distribution $\mu_\pi$ and every $\gamma \in [0, 1)$,
$$
J_\gamma(\pi) \doteq \sum_s \mu_\pi(s)\,v^\gamma_\pi(s) = \frac{r(\pi)}{1 - \gamma}. \label{eq:ctl-futility}
$$
Hence $J_\gamma$ orders policies exactly as $r(\pi)$ does, for every $\gamma$, including $\gamma = 0$.
{{< /proposition >}}

{{< proof >}}
By the discounted Bellman equation and then stationarity {{< eqref "eq:ctl-stationary" >}},
$$
\begin{aligned}
J_\gamma(\pi) &= \sum_s \mu_\pi(s)\sum_a\pi(a \mid s)\sum_{s', r}p(s', r \mid s, a)\bigl[r + \gamma v^\gamma_\pi(s')\bigr] \\
&= r(\pi) + \gamma\sum_{s'}v^\gamma_\pi(s')\sum_s\mu_\pi(s)\sum_a\pi(a \mid s)p(s' \mid s, a) \\
&= r(\pi) + \gamma J_\gamma(\pi).
\end{aligned}
$$
Solve for $J_\gamma(\pi)$. In matrix form: $\mu^\top(\mathbf{I} - \gamma\mathbf{P}) = (1 - \gamma)\mu^\top$, so $\mu^\top(\mathbf{I} - \gamma\mathbf{P})^{-1} = \mu^\top/(1 - \gamma)$, the column-sum identity of {{< xref "thm:vfa-stability" "full" >}} once more.
{{< /proof >}}

The proposition concerns true discounted values. The same identity holds for the *approximate* values that semi-gradient TD actually finds, as soon as the features can represent constants.

{{< corollary note="Average of the TD Fixed Point" label="cor:ctl-futility-td" >}}
Let $\hat v = \mathbf{X}\mathbf{w}$ be linear with features whose span contains the constant function, and let $\mathbf{w}_{\mathrm{TD}}$ be the TD fixed point {{< eqref "eq:vfa-td-fixed-point" >}} for policy $\pi$ under its on-policy distribution. Then $\sum_s \mu_\pi(s)\,\hat v(s, \mathbf{w}_{\mathrm{TD}}) = r(\pi)/(1 - \gamma)$.
{{< /corollary >}}

{{< proof >}}
The fixed point satisfies $\mathbf{X}^\top\mathbf{D}(\mathbf{r} + \gamma\mathbf{P}\mathbf{X}\mathbf{w} - \mathbf{X}\mathbf{w}) = \mathbf{0}$, so $\mathbf{y}^\top\mathbf{X}^\top\mathbf{D}(\cdots) = 0$ for every $\mathbf{y}$; choose $\mathbf{y}$ with $\mathbf{X}\mathbf{y} = \mathbf{1}$. Since $\mathbf{1}^\top\mathbf{D} = \mu^\top$ and $\mu^\top\mathbf{P} = \mu^\top$, this reads $\mu^\top\mathbf{r} + \gamma\mu^\top\mathbf{X}\mathbf{w} - \mu^\top\mathbf{X}\mathbf{w} = 0$.
{{< /proof >}}

In the extreme case of a single constant feature, $\hat v \equiv r(\pi)/(1 - \gamma)$: the approximate discounted value *is* the average reward, rescaled. On the two-state chain:

{{< marginnote >}}The $\mu$-average of the true discounted values: $r(\pi)/(1 - \gamma)$, whatever $\gamma$.{{< /marginnote >}}

```js
await show`Simplify[${mu2} . ${vgam}]`
```

$$
\mu^\top\mathbf{v}_\gamma = -\frac{b r_1+a r_2}{(a+b) (-1+\gamma )}
$$

{{< marginnote >}}The TD fixed point $\mathbf{A}^{-1}\mathbf{b}$ with the single feature $x(s) = 1$, i.e. $\mathbf{X} = \mathbf{1}$, $\mathbf{A} = 1 - \gamma$ and $\mathbf{b} = \mu^\top\mathbf{r}$: the same number.{{< /marginnote >}}

```js
await show`Simplify[Inverse[Transpose[{{1}, {1}}] . DiagonalMatrix[${mu2}] . (IdentityMatrix[2] - \[Gamma] ${P2}) . {{1}, {1}}] . (Transpose[{{1}, {1}}] . DiagonalMatrix[${mu2}] . ${rvec})]`
```

$$
\mathbf{w}_{\mathrm{TD}} = \left\{-\frac{b r_1+a r_2}{(a+b) (-1+\gamma )}\right\}
$$

{{< fig src="images/reinforcement-learning/ctl-discount.svg" label="fig:ctl-discount" alt="Two curves of the rescaled discounted value (1 - gamma) times v_gamma for the two states of a chain, starting at 0 and 1 at gamma equals 0 and both converging to 1/4 as gamma approaches 1, and a black horizontal line at 1/4 for their stationary average" short="Rescaled discounted values converge to the average reward" >}}The two-state chain with $a = 1/10$, $b = 3/10$, $r_1 = 0$, $r_2 = 1$, so that $\mu = (3/4, 1/4)$ and $r(\pi) = 1/4$. Solid: $(1 - \gamma)v_\gamma(s)$ for each state, which tends to $r(\pi)$ as $\gamma \to 1$ with a gap of order $(1 - \gamma)v_\pi(s)$ ({{< xref "thm:ctl-laurent" "full" >}}). Black: their $\mu$-weighted average, equal to $r(\pi)$ for every $\gamma$ ({{< xref "prop:ctl-futility" "full" >}}).{{< /fig >}}

If we optimized the discounted value averaged over the on-policy distribution, we would therefore be optimizing the average reward, and $\gamma$ would play no role at all. Discounting may still be useful *inside* solution methods, to keep bootstrapped values bounded or to reduce variance; $\gamma$ then changes from a parameter of the problem into a parameter of the algorithm. But a discounted control method with approximation is then no longer guaranteed to optimize anything in particular.{{< sidenote >}}**Beyond Sutton and Barto (2018).** Naik, Shariff, Yasui, Yao and Sutton (NeurIPS 2019 workshop on optimization foundations of RL) sharpened this into the claim that discounted reinforcement learning with function approximation in continuing tasks is *not an optimization problem*: with approximation there need not be any policy that maximizes the discounted values of all states at once, and the usual fixes (a start-state or on-policy-weighted objective) either do not apply to continuing tasks or collapse to the average reward, as above. They recommend the average-reward objective.{{< /sidenote >}}{{< cite "naik2019" >}}

The root of the difficulty is that with approximation we have lost the **policy improvement theorem**{{< index "policy improvement theorem" >}} ({{< xref "thm:dp-policy-improvement" "full" >}}). In the tabular case, making a policy greedy in one state could only help. With shared weights, improving the value of one state changes others, and there is no guarantee that $\varepsilon$-greedification improves the policy in any useful sense; it may chatter instead. This gap is shared by the episodic and the average-reward settings, and for methods that learn action values it is still largely open. The *policy-gradient theorem* of {{< xref "ch:pg" "full" >}} supplies a substitute for parameterized policies.

## Differential Semi-gradient n-step Sarsa {#sec:ctl-nstep-diff}

The differential version of the $n$-step return {{< eqref "eq:ctl-nstep-return" >}} subtracts the estimated average from each reward and does not discount:

$$
\begin{aligned}
G_{t:t+n} \doteq{} &R_{t+1} - \bar R_{t+1} + R_{t+2} - \bar R_{t+2} + \dots + R_{t+n} - \bar R_{t+n} \\
&+ \hat q(S_{t+n}, A_{t+n}, \mathbf{w}_{t+n-1}), \label{eq:ctl-diff-nstep-return}
\end{aligned}
$$

and the $n$-step differential TD error is $\delta_t \doteq G_{t:t+n} - \hat q(S_t, A_t, \mathbf{w})$, used both for $\mathbf{w}$ and for $\bar R$.

{{< thm kind="algorithm" note="Differential Semi-gradient n-step Sarsa" label="alg:ctl-diff-nstep-sarsa" >}}
**Input:** differentiable $\hat q$; a policy $\pi$ if evaluating. **Parameters:** $\alpha, \beta > 0$, integer $n \ge 1$. **Initialize:** $\mathbf{w}$, $\bar R$ arbitrarily; store $S_0$, $A_0$. Stored $S_t, A_t, R_t$ may be indexed mod $n + 1$.

1. For $t = 0, 1, 2, \dots$:
   1. Take $A_t$; store $R_{t+1}$ and $S_{t+1}$; store $A_{t+1} \sim \pi(\cdot \mid S_{t+1})$ or $\varepsilon$-greedy w.r.t. $\hat q(S_{t+1}, \cdot, \mathbf{w})$.
   2. $\tau \leftarrow t - n + 1$. If $\tau \ge 0$:
      1. $\delta \leftarrow \sum_{i=\tau+1}^{\tau+n}(R_i - \bar R) + \hat q(S_{\tau+n}, A_{\tau+n}, \mathbf{w}) - \hat q(S_\tau, A_\tau, \mathbf{w})$.
      2. $\bar R \leftarrow \bar R + \beta\delta$; $\mathbf{w} \leftarrow \mathbf{w} + \alpha\delta\nabla\hat q(S_\tau, A_\tau, \mathbf{w})$.
{{< /thm >}}

The step size $\beta$ must be small for $\bar R$ to be a good long-run average, which makes $\bar R$ slow to forget its initial value; {{< xref "ex:ctl-unbiased" "full" >}} removes that bias.

## Beyond the Book: Average-Reward Learning Revisited {#sec:ctl-beyond}

### Differential Q-learning {#sec:ctl-beyond-differential-q}

The tabular theory of average-reward *off-policy* control long rested on RVI Q-learning (Abounadi, Bertsekas and Borkar, 2001),{{< cite "abounadi2001" >}} which subtracts a *reference function* $f(Q)$, for instance the value of a fixed reference state–action pair, in place of an average-reward estimate. Its performance depends heavily on that choice, and the best reference is a frequently visited pair, which is hard to know in advance. Wan, Naik and Sutton removed the reference function.{{< cite "wan2021" >}}{{< sidenote >}}**Beyond Sutton and Barto (2018).** Wan, Naik and Sutton, *Learning and planning in average-reward Markov decision processes*, ICML 2021 (arXiv June 2020). Besides Differential Q-learning they give an off-policy prediction algorithm, Differential TD-learning, planning versions of both, and *centered* variants that converge to the differential values themselves rather than to values plus an offset.{{< /sidenote >}} Their **Differential Q-learning**{{< index "Differential Q-learning" >}} updates

$$
\begin{aligned}
\delta_t &= R_{t+1} - \bar R_t + \max_a Q_t(S_{t+1}, a) - Q_t(S_t, A_t), \\
Q_{t+1}(S_t, A_t) &= Q_t(S_t, A_t) + \alpha_t\delta_t, \\
\bar R_{t+1} &= \bar R_t + \eta\,\alpha_t\delta_t ,
\end{aligned}
$$

with $\eta > 0$: the average-reward estimate moves by the TD error, as in {{< xref "alg:ctl-diff-sarsa" "full" >}}. The proof of convergence is a neat reduction. Every increment of $\bar R$ is $\eta$ times an increment of $\Sigma_t = \sum_{s,a}Q_t(s, a)$, so $\bar R_t = \eta\Sigma_t - c$ with a constant $c$ fixed by the initial values; Differential Q-learning is therefore RVI Q-learning with the reference function $f(Q) = \eta\sum_{s,a}Q(s, a)$ on an MDP whose rewards are shifted by $c$. Wan et al. extend the RVI theory to cover this $f$ and prove that in communicating MDPs, under the usual step-size conditions, $\bar R_t$ converges almost surely to the optimal average reward $r_*$ and $Q_t$ to a solution of the differential Bellman optimality equation {{< eqref "eq:ctl-diff-bellman" >}}.

### Blackwell Optimality {#sec:ctl-beyond-blackwell}

Ordering policies by $r(\pi)$ ignores everything transient. The Laurent expansion {{< eqref "eq:ctl-laurent" >}} suggests a lexicographic refinement: among policies with maximal average reward (the *gain*), prefer larger differential values (the *bias*), then larger higher-order coefficients. Blackwell showed that a finite MDP has a stationary deterministic policy that is optimal for the discounted criterion simultaneously for *all* $\gamma$ in some interval $(\gamma_0, 1)$.{{< cite "blackwell1962" >}}{{< sidenote >}}**Beyond Sutton and Barto (2018).** Blackwell optimality is classical (Blackwell, *Annals of Mathematical Statistics*, 1962) and treated at length by Puterman (1994), but Sutton and Barto only allude to "subtle distinctions" among optimality criteria. It has recently been used to connect discounted and average-reward learning, for instance through the *Blackwell discount factor* above which discounted optimality implies Blackwell optimality (Grand-Clément and Petrik, 2023).{{< /sidenote >}}{{< cite "puterman1994,grandclement2023" >}} Such a **Blackwell-optimal**{{< index "Blackwell optimality" >}} policy is gain-optimal and, among gain-optimal policies, bias-optimal: dividing the difference of two Laurent expansions by the leading nonzero power of $1 - \gamma$ shows why. This is the precise sense in which "discounting with $\gamma$ close enough to one" solves the average-reward problem in the tabular case, and the reason it cannot be relied on with approximation: $\gamma_0$ depends on the whole MDP and can be arbitrarily close to one, and {{< xref "prop:ctl-futility" "full" >}} shows that the on-policy average cannot see anything beyond the gain.

### Deep Q-Networks {#sec:ctl-beyond-dqn}

The most visible use of semi-gradient control with a nonlinear approximator is the Deep Q-Network of Mnih et al., which learned to play 49 Atari games from pixels.{{< cite "mnih2015" >}} It is semi-gradient *Q-learning*, hence off-policy, and its replay memory and target network are described in {{< xref "sec:app-dqn" "full" >}}.

Q-learning is the natural next step from the Sarsa methods of this chapter, and the one that breaks them. {{< xref "ch:offpolicy-approx" "full" >}} shows that learning off-policy, with bootstrapping and function approximation together, can make semi-gradient methods diverge, and looks for objectives and algorithms that are stable again.

## Exercises {#sec:ctl-exercises}

{{< thm kind="exercise" label="ex:ctl-ring" >}}
Three states $A, B, C$ form a ring traversed deterministically, $A \to B \to C \to A$, with reward $+1$ on arrival in $A$ and $0$ otherwise. Find $r(\pi)$ and the differential values. The chain is periodic; is the differential value still well defined?
{{< /thm >}}

{{< details summary="Solution" >}}
Each state is occupied a third of the time and one transition in three pays $1$, so $r(\pi) = 1/3$. The differential Bellman equations are $v_A = -\frac{1}{3} + v_B$, $v_B = -\frac{1}{3} + v_C$, $v_C = \frac{2}{3} + v_A$; with the centering $v_A + v_B + v_C = 0$ they give $(v_A, v_B, v_C) = (-\frac{1}{3}, 0, \frac{1}{3})$. The series {{< eqref "eq:ctl-differential-return" >}} oscillates for a periodic chain, but the definition through {{< eqref "eq:ctl-laurent" >}}, $\lim_{\gamma \to 1}(v_\gamma - r(\pi)/(1 - \gamma))$, exists and agrees:

{{< marginnote >}}The ring's transition matrix, a cyclic permutation; the reward vector is $(0, 0, 1)$, paid on the step from $C$ into $A$.{{< /marginnote >}}

```js
const ring = await show`{{0, 1, 0}, {0, 0, 1}, {1, 0, 0}}`
```

$$
\mathbf{P}_\pi = \left(
\begin{array}{ccc}
 0 & 1 & 0 \\
 0 & 0 & 1 \\
 1 & 0 & 0 \\
\end{array}
\right)
$$

{{< marginnote >}}The differential Bellman equations with $r(\pi) = \frac{1}{3}$, plus the centering $v_A + v_B + v_C = 0$: a unique solution.{{< /marginnote >}}

```js
await show`With[{v = {Subscript[v, A], Subscript[v, B], Subscript[v, C]}}, Solve[Append[Thread[v == {0, 0, 1} - 1/3 + ${ring} . v], Total[v] == 0], v]]`
```

$$
(v_A, v_B, v_C) = \left\{\left\{v_A\to -\frac{1}{3},v_B\to 0,v_C\to \frac{1}{3}\right\}\right\}
$$

{{< marginnote >}}The limit of $\mathbf{v}_\gamma - \frac{1}{3}/(1 - \gamma)$ as $\gamma \to 1^-$: the same values.{{< /marginnote >}}

```js
await show`Limit[Simplify[Inverse[IdentityMatrix[3] - \[Gamma] ${ring}] . {0, 0, 1} - 1/3/(1 - \[Gamma])], \[Gamma] -> 1, Direction -> "FromBelow"]`
```

$$
\lim_{\gamma \to 1^-}\bigl(\mathbf{v}_\gamma - \tfrac{1/3}{1 - \gamma}\mathbf{1}\bigr) = \left\{-\frac{1}{3},0,\frac{1}{3}\right\}
$$

{{< /details >}}

{{< thm kind="exercise" label="ex:ctl-delta" >}}
In the ring of {{< xref "ex:ctl-ring" "full" >}}, suppose $\bar R$ already equals $1/3$ and the values are the true differential values. Write the sequences of errors $R_{t+1} - \bar R$ and $\delta_t$ starting from $A$. Which would give the more stable estimate of the average reward if $\bar R$ were allowed to change?
{{< /thm >}}

{{< details summary="Solution" >}}
{{< marginnote >}}Six steps from $A$: first $R_{t+1} - \bar R$, then the differential TD error with the true values.{{< /marginnote >}}

```js
await show`With[{v = {-1/3, 0, 1/3}, r = {0, 0, 1}, states = {1, 2, 3, 1, 2, 3, 1}}, {Table[r[[states[[t]]]] - 1/3, {t, 6}], Table[r[[states[[t]]]] - 1/3 + v[[states[[t + 1]]]] - v[[states[[t]]]], {t, 6}]}]`
```

$$
\begin{pmatrix} R_{t+1} - \bar R \\ \delta_t \end{pmatrix}_{t = 0, \dots, 5} = \left(
\begin{array}{cccccc}
 -\frac{1}{3} & -\frac{1}{3} & \frac{2}{3} & -\frac{1}{3} & -\frac{1}{3} & \frac{2}{3} \\
 0 & 0 & 0 & 0 & 0 & 0 \\
\end{array}
\right)
$$

The raw error cycles through $-\frac{1}{3}, -\frac{1}{3}, \frac{2}{3}$: an update $\bar R \leftarrow \bar R + \beta(R - \bar R)$ keeps oscillating around $1/3$ with amplitude proportional to $\beta$. The TD error is identically zero, so $\bar R$ stays put. In general $\delta_t$ removes from $R_{t+1} - \bar R$ the part that the current state predicts, $\hat v(S_{t+1}) - \hat v(S_t)$, which is exactly the regular, non-random part of the fluctuation.
{{< /details >}}

{{< thm kind="exercise" label="ex:ctl-periodic" >}}
An MDP produces the reward sequence $+1, 0, +1, 0, \dots$ from state $A$ and $0, +1, 0, +1, \dots$ from state $B$, under every policy. Show that $r(\pi) = 1/2$ even though the limit $\lim_t\mathbb{E}[R_t]$ does not exist, and compute the values of $A$ and $B$ under the definition $v_\pi(s) \doteq \lim_{\gamma \to 1}\lim_{h \to \infty}\sum_{t=0}^h\gamma^t\bigl(\mathbb{E}_\pi[R_{t+1} \mid S_0 = s] - r(\pi)\bigr)$.
{{< /thm >}}

{{< details summary="Solution" >}}
The Cesàro averages $\frac{1}{h}\sum_{t \le h}\mathbb{E}[R_t]$ tend to $1/2$, which is the first form of {{< eqref "eq:ctl-average-reward" >}}. From $A$ the centered rewards are $+\frac{1}{2}, -\frac{1}{2}, \dots$, i.e. $\frac{1}{2}(-1)^t$, and from $B$ their negatives:

{{< marginnote >}}The inner sums are $\frac{1}{2(1 + \gamma)}$ and its negative; their limits as $\gamma \to 1^-$.{{< /marginnote >}}

```js
await show`Limit[{Sum[\[Gamma]^t (-1)^t/2, {t, 0, Infinity}], Sum[-\[Gamma]^t (-1)^t/2, {t, 0, Infinity}]}, \[Gamma] -> 1, Direction -> "FromBelow"]`
```

$$
\bigl(v(A), v(B)\bigr) = \left\{\frac{1}{4},-\frac{1}{4}\right\}
$$

So $v(A) = \frac{1}{4}$ and $v(B) = -\frac{1}{4}$. They differ by $\frac{1}{2}$, the advantage of collecting the first reward one step earlier, and average to zero, as differential values should.
{{< /details >}}

{{< thm kind="exercise" label="ex:ctl-unbiased" >}}
The estimate $\bar R$ in {{< xref "alg:ctl-diff-nstep-sarsa" "full" >}} needs a small $\beta$ to average over the long run, but is then biased by its initial value for a long time; a sample average would adapt quickly at first but too slowly later, and cannot track a changing policy. Adapt the unbiased constant-step-size trick of {{< xref "ch:bandits" "full" >}} (step size $\beta/\bar o_t$ with $\bar o_t = \bar o_{t-1} + \beta(1 - \bar o_{t-1})$, $\bar o_0 = 0$) to the update of $\bar R$.
{{< /thm >}}

{{< details summary="Solution" >}}
Keep a scalar trace $\bar o$, initialized to $0$. Each time $\bar R$ is updated, first set $\bar o \leftarrow \bar o + \beta(1 - \bar o)$, then $\bar R \leftarrow \bar R + (\beta/\bar o)\,\delta$. At the first update $\bar o = \beta$, the step is $1$ and the initial $\bar R$ is forgotten completely; afterwards $\bar o \to 1$ geometrically and the step tends to $\beta$, so the estimate becomes an exponential recency-weighted average with no trace of its initialization, and it still tracks a slowly changing policy.
{{< /details >}}

{{< thm kind="exercise" label="ex:ctl-diff-q" >}}
Give pseudocode for a differential version of semi-gradient Q-learning, and explain why it is off-policy.
{{< /thm >}}

{{< details summary="Solution" >}}
Replace the Sarsa target in {{< xref "alg:ctl-diff-sarsa" "full" >}} by the greedy one: after taking $A$ (chosen $\varepsilon$-greedily) and observing $R, S'$, set $\delta \leftarrow R - \bar R + \max_{a}\hat q(S', a, \mathbf{w}) - \hat q(S, A, \mathbf{w})$, then $\bar R \leftarrow \bar R + \beta\delta$, $\mathbf{w} \leftarrow \mathbf{w} + \alpha\delta\nabla\hat q(S, A, \mathbf{w})$, and choose the next action $\varepsilon$-greedily in $S'$. The target evaluates the greedy policy while the data come from the $\varepsilon$-greedy one, so the method is off-policy: in the tabular case it is Differential Q-learning of {{< xref "sec:ctl-beyond-differential-q" "full" >}} with $\beta = \eta\alpha$, and with function approximation it inherits the difficulties of {{< xref "ch:offpolicy-approx" "full" >}}.
{{< /details >}}
