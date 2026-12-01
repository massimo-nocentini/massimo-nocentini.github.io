---
title: "Finite Markov Decision Processes"
linkTitle: "Finite MDPs"
weight: 30
label: "ch:mdp"
---

{{< newthought "A bandit has one situation" />}} and many actions; the problems Sutton and Barto study have many situations, and the action taken in one of them decides which ones come next. The **Markov decision process** (MDP) is the mathematical form of that problem: rewards are still evaluative, as in {{< xref "ch:bandits" "full" >}}, but they are now *delayed*, because an action changes the state and therefore every reward that follows.{{< cite "sutton2018" >}} This chapter sets up the objects that every later chapter manipulates — dynamics, returns, policies, value functions — and derives the two families of equations that tie them together: the Bellman equations for a fixed policy, which are linear, and the Bellman optimality equations, which are not. Everything in the rest of the book is a way of solving one of them, exactly or approximately, with or without a model.

## The Agent–Environment Interface {#sec:mdp-interface}

An **agent**{{< index "agent" >}} interacts with an **environment**{{< index "environment" >}} at discrete times $t = 0, 1, 2, \dots$. At time $t$ it observes a state $S_t \in \mathcal{S}$, chooses an action $A_t \in \mathcal{A}(S_t)$, and one step later receives a reward $R_{t+1} \in \mathcal{R} \subset \mathbb{R}$ together with the next state $S_{t+1}$. The interaction produces a **trajectory**

$$
S_0, A_0, R_1, S_1, A_1, R_2, S_2, A_2, R_3, \dots \label{eq:mdp-trajectory}
$$

Reward and next state carry the same index $t+1$ because they are produced *jointly* by the environment's response to $A_t$.{{< sidenote >}}Both conventions, $R_t$ and $R_{t+1}$ for the reward due to $A_t$, are common in the literature. Sutton and Barto's choice makes the joint distribution of $(S_{t+1}, R_{t+1})$ the primitive object, which is what sample-based methods observe.{{< /sidenote >}}

{{< definition note="Finite Markov Decision Process" label="def:mdp-mdp" >}}
A **finite MDP**{{< index "Markov decision process" >}} consists of finite sets of states $\mathcal{S}$ (with $\mathcal{S}^+ = \mathcal{S} \cup \{\text{terminal}\}$ in episodic tasks), actions $\mathcal{A}(s)$ for each $s \in \mathcal{S}$, and rewards $\mathcal{R} \subset \mathbb{R}$, together with a **dynamics function**{{< index "dynamics function" >}} $p : \mathcal{S}^+ \times \mathcal{R} \times \mathcal{S} \times \mathcal{A} \to [0, 1]$,

$$
\begin{gathered}
p(s', r \mid s, a) \doteq \Pr\{S_t = s', R_t = r \mid S_{t-1} = s, A_{t-1} = a\}, \\
\sum_{s' \in \mathcal{S}^+} \sum_{r \in \mathcal{R}} p(s', r \mid s, a) = 1 \quad \text{for all } s, a,
\end{gathered} \label{eq:mdp-dynamics}
$$

such that the conditional law of $(S_t, R_t)$ given the *whole* past $S_0, A_0, R_1, \dots, S_{t-1}, A_{t-1}$ depends on it only through $(S_{t-1}, A_{t-1})$, and is given by $p$.
{{< /definition >}}

The last clause is the **Markov property**{{< index "Markov property" >}}. It is best read as a requirement on the *state*, not on the world: the state must summarize everything about the past interaction that matters for the future. A robot whose state is its position but not its velocity lives in a non-Markov process; adding the velocity restores the property. Throughout Part I we assume that the state given to the agent is Markov; {{< xref "ch:frontiers" "full" >}} returns to what can be done when it is not.

The four-argument $p$ determines every other quantity one might want, and three of them recur:

$$
\begin{aligned}
p(s' \mid s, a) &= \sum_{r} p(s', r \mid s, a), \\
r(s, a) &= \sum_{r} r \sum_{s'} p(s', r \mid s, a), \\
r(s, a, s') &= \frac{\sum_{r} r\, p(s', r \mid s, a)}{p(s' \mid s, a)}.
\end{aligned} \label{eq:mdp-derived}
$$

These are the state-transition probabilities, the expected reward of a state–action pair, and the expected reward of a transition. Classical MDP texts start from $p(s' \mid s, a)$ and $r(s, a)$; the four-argument form is preferred in reinforcement learning because learning methods see *sampled* rewards, not their expectations.{{< sidenote >}}The theory of MDPs is older than reinforcement learning by three decades: Bellman's *Dynamic Programming* (1957) and Howard's policy iteration (1960) are the sources, and Puterman (1994) is the standard modern reference for the finite case.{{< /sidenote >}}{{< cite "bellman1957,howard1960,puterman1994" >}}

Where to draw the boundary between agent and environment is a modeling choice with one firm rule: anything the agent cannot change arbitrarily belongs to the environment. A robot's motors, its sensors, and even the computation of its reward are outside the agent. The boundary marks the limit of the agent's *control*, not of its *knowledge* — an agent may know its environment completely, as we know the rules of chess, and still face a hard problem.

{{< example note="The Recycling Robot" label="ex:mdp-robot" >}}
A can-collecting robot has two battery levels, $\mathcal{S} = \{\mathsf{high}, \mathsf{low}\}$, with $\mathcal{A}(\mathsf{high}) = \{\mathsf{search}, \mathsf{wait}\}$ and $\mathcal{A}(\mathsf{low}) = \{\mathsf{search}, \mathsf{wait}, \mathsf{recharge}\}$. Searching yields $r_{\text{search}}$ cans, waiting $r_{\text{wait}} < r_{\text{search}}$; recharging yields nothing. A search from $\mathsf{high}$ keeps the battery high with probability $\alpha$; a search from $\mathsf{low}$ keeps it low with probability $\beta$, and otherwise the battery dies, the robot is rescued (reward $-3$), and it restarts with a full battery. Treating the number of cans as deterministic for simplicity, the dynamics $p(s', r \mid s, a)$ have these nonzero entries:

| $s$ | $a$ | $(s', r)$ with probability |
|---|---|---|
| $\mathsf{high}$ | $\mathsf{search}$ | $(\mathsf{high}, r_{\text{search}})$: $\alpha$; $(\mathsf{low}, r_{\text{search}})$: $1 - \alpha$ |
| $\mathsf{high}$ | $\mathsf{wait}$ | $(\mathsf{high}, r_{\text{wait}})$: $1$ |
| $\mathsf{low}$ | $\mathsf{search}$ | $(\mathsf{high}, -3)$: $1 - \beta$; $(\mathsf{low}, r_{\text{search}})$: $\beta$ |
| $\mathsf{low}$ | $\mathsf{wait}$ | $(\mathsf{low}, r_{\text{wait}})$: $1$ |
| $\mathsf{low}$ | $\mathsf{recharge}$ | $(\mathsf{high}, 0)$: $1$ |
{{< /example >}}

### In Wolfram Language {#sec:mdp-wl-robot}

We encode the robot once, as a table of outcomes $(s, a, s', r, p)$, one row per line of the table above (states numbered $1 = \mathsf{high}$, $2 = \mathsf{low}$, actions numbered in the order of the table), and let the kernel derive {{< eqref "eq:mdp-derived" >}} from it.

{{< marginnote >}}The dynamics of the robot: each row is an outcome $(s', r)$ of a pair $(s, a)$, with its probability $p$.{{< /marginnote >}}

```js
const robotDyn = await show`{{1, 1, 1, Subscript[r, search], \[Alpha]}, {1, 1, 2, Subscript[r, search], 1 - \[Alpha]}, {1, 2, 1, Subscript[r, wait], 1}, {2, 1, 1, -3, 1 - \[Beta]}, {2, 1, 2, Subscript[r, search], \[Beta]}, {2, 2, 2, Subscript[r, wait], 1}, {2, 3, 1, 0, 1}}`
```

$$
\bigl(s,\ a,\ s',\ r,\ p(s', r \mid s, a)\bigr) =
\left(
\begin{array}{ccccc}
 1 & 1 & 1 & r_{\text{search}} & \alpha  \\
 1 & 1 & 2 & r_{\text{search}} & 1-\alpha  \\
 1 & 2 & 1 & r_{\text{wait}} & 1 \\
 2 & 1 & 1 & -3 & 1-\beta  \\
 2 & 1 & 2 & r_{\text{search}} & \beta  \\
 2 & 2 & 2 & r_{\text{wait}} & 1 \\
 2 & 3 & 1 & 0 & 1 \\
\end{array}
\right)
$$

{{< marginnote >}}For each pair $(s, a)$, gathering its rows: total probability, the transition row $\bigl(p(\mathsf{high} \mid s, a), p(\mathsf{low} \mid s, a)\bigr)$, and the expected reward $r(s, a)$. Every row sums to $1$, as {{< eqref "eq:mdp-dynamics" >}} demands.{{< /marginnote >}}

```js
const robotDerived = await show`Map[Function[o, {Total[o[[All, 5]]], Total[Select[o, Function[x, x[[3]] == 1]][[All, 5]]], Total[Select[o, Function[x, x[[3]] == 2]][[All, 5]]], Simplify[o[[All, 4]] . o[[All, 5]]]}], GatherBy[${robotDyn}, Function[x, Take[x, 2]]]]`
```

$$
\begin{aligned}
&\Bigl(\textstyle\sum p,\ p(\mathsf{high} \mid s, a),\ p(\mathsf{low} \mid s, a),\ r(s, a)\Bigr)_{(s, a)} \\
&= \left(
\begin{array}{cccc}
 1 & \alpha  & 1-\alpha  & r_{\text{search}} \\
 1 & 1 & 0 & r_{\text{wait}} \\
 1 & 1-\beta  & \beta  & -3+3 \beta +\beta  r_{\text{search}} \\
 1 & 0 & 1 & r_{\text{wait}} \\
 1 & 1 & 0 & 0 \\
\end{array}
\right)
\end{aligned}
$$

## Goals, Rewards, and Returns {#sec:mdp-returns}

The goal of the agent is encoded entirely in the scalar reward. Sutton and Barto, crediting Michael Littman, state this as the **reward hypothesis**{{< index "reward hypothesis" >}}: “all of what we mean by goals and purposes can be well thought of as the maximization of the expected value of the cumulative sum of a received scalar signal (called reward).”{{< cite "sutton2018" >}} A corollary is a discipline in designing rewards: they should say *what* we want achieved, not *how*. A chess program rewarded for capturing pieces will learn to capture pieces, even at the price of the game; prior knowledge about how to win belongs in the initial policy or value function, not in the reward. Whether the hypothesis is actually true turns out to be a mathematical question, answered only recently ({{< xref "sec:mdp-beyond" "full" >}}).

What exactly is maximized is the expected **return**{{< index "return" >}} $G_t$, a function of the rewards after $t$. In **episodic tasks**{{< index "episodic task" >}} the interaction breaks into episodes that end at a random time $T$ in a terminal state, and the return can be the plain sum $R_{t+1} + \dots + R_T$. In **continuing tasks**{{< index "continuing task" >}} there is no end, and a plain sum may diverge; the remedy is **discounting**{{< index "discounting" >}} with a rate $0 \le \gamma \le 1$:

$$
G_t \doteq R_{t+1} + \gamma R_{t+2} + \gamma^2 R_{t+3} + \dots = \sum_{k=0}^\infty \gamma^k R_{t+k+1}. \label{eq:mdp-discounted-return}
$$

With $\gamma < 1$ and rewards bounded by $R_{\max}$, $\lvert G_t \rvert \le R_{\max}/(1 - \gamma)$. A reward $k$ steps ahead is worth $\gamma^{k}$ times its face value; $\gamma = 0$ makes the agent myopic, and $\gamma \to 1$ makes it far-sighted. The single most useful fact about returns is that they are recursive:

$$
G_t = R_{t+1} + \gamma G_{t+1}. \label{eq:mdp-return}
$$

Every bootstrapping method in the book — dynamic programming, TD learning, Q-learning — is an expectation, or a sample, of this identity.

### One Notation for Both Kinds of Task {#sec:mdp-unified}

The two cases merge if termination is treated as entry into an **absorbing state**{{< index "absorbing state" >}} that loops on itself with reward $0$. The sequence $+1, +1, +1$ then becomes $+1, +1, +1, 0, 0, \dots$, and its sum, discounted or not, is unchanged. So we may always write

$$
G_t \doteq \sum_{k = t+1}^{T} \gamma^{k - t - 1} R_k, \label{eq:mdp-unified-return}
$$

allowing $T = \infty$ or $\gamma = 1$, but not both; {{< eqref "eq:mdp-return" >}} then holds for all $t < T$ with the convention $G_T = 0$. With the absorbing state the terminal value is automatically $0$, which is why every algorithm in the book initializes $V(\text{terminal}) = 0$ and never updates it.{{< sidenote >}}The MDP literature speaks of finite-horizon, indefinite-horizon (terminating, but at no fixed time), and infinite-horizon problems. Episodic and continuing tasks are close to the last two; the book prefers its terms because they describe the interaction rather than the objective. {{< xref "ch:control-approx" "full" >}} adds a third objective, the average reward, for continuing tasks without discounting.{{< /sidenote >}}

## Policies and Value Functions {#sec:mdp-values}

A **policy**{{< index "policy" >}} $\pi$ maps each state to a distribution over actions: $\pi(a \mid s)$ is the probability that $A_t = a$ when $S_t = s$. Together with $p$ it determines the distribution of the whole trajectory, and we write $\mathbb{E}_\pi$ for expectations under it. The **state-value function**{{< index "state-value function" >}} and **action-value function**{{< index "action-value function" >}} of $\pi$ are

$$
v_\pi(s) \doteq \mathbb{E}_\pi[G_t \mid S_t = s], \qquad
q_\pi(s, a) \doteq \mathbb{E}_\pi[G_t \mid S_t = s, A_t = a], \label{eq:mdp-values}
$$

for $s \in \mathcal{S}$, $a \in \mathcal{A}(s)$; the terminal state has value $0$. By the Markov property and the stationarity of $\pi$ and $p$, neither depends on $t$. Conditioning on the first action, and then on the first transition, gives the two relations that connect them:

$$
\begin{aligned}
v_\pi(s) &= \sum_a \pi(a \mid s)\, q_\pi(s, a), \\
q_\pi(s, a) &= \sum_{s', r} p(s', r \mid s, a)\bigl[r + \gamma v_\pi(s')\bigr].
\end{aligned} \label{eq:mdp-v-q}
$$

The first is an average over the agent's choice, the second an average over the environment's response. Substituting each into the other gives the central equations of the chapter.

{{< proposition note="Bellman Equations for a Policy" label="prop:mdp-bellman" >}}
For every policy $\pi$, every $s \in \mathcal{S}$, and every $a \in \mathcal{A}(s)$,

$$
v_\pi(s) = \sum_a \pi(a \mid s) \sum_{s', r} p(s', r \mid s, a)\bigl[r + \gamma v_\pi(s')\bigr], \label{eq:mdp-bellman-v}
$$

$$
q_\pi(s, a) = \sum_{s', r} p(s', r \mid s, a)\Bigl[r + \gamma \sum_{a'} \pi(a' \mid s')\, q_\pi(s', a')\Bigr]. \label{eq:mdp-bellman-q}
$$
{{< /proposition >}}

{{< proof >}}
By {{< eqref "eq:mdp-return" >}} and linearity, $v_\pi(s) = \mathbb{E}_\pi[R_{t+1} \mid S_t = s] + \gamma\, \mathbb{E}_\pi[G_{t+1} \mid S_t = s]$. Condition both terms on $(A_t, S_{t+1}, R_{t+1}) = (a, s', r)$, which has probability $\pi(a \mid s)\,p(s', r \mid s, a)$ given $S_t = s$. The first term becomes $\sum_{a, s', r} \pi(a \mid s)\,p(s', r \mid s, a)\, r$. For the second we need

$$
\mathbb{E}_\pi[G_{t+1} \mid S_t = s, A_t = a, R_{t+1} = r, S_{t+1} = s'] = \mathbb{E}_\pi[G_{t+1} \mid S_{t+1} = s'] = v_\pi(s').
$$

This is where the Markov property enters: $G_{t+1}$ is a function of $A_{t+1}, R_{t+2}, S_{t+2}, \dots$, whose joint law given the past is generated by $\pi$ and $p$ from $S_{t+1}$ alone, so the extra conditioning on $(s, a, r)$ is irrelevant; and since $\pi$ and $p$ do not depend on time, the result is the same function $v_\pi$ evaluated at $s'$. Adding the two terms gives {{< eqref "eq:mdp-bellman-v" >}}. The same argument started from $q_\pi(s, a)$, with $A_t = a$ fixed rather than averaged, gives $q_\pi(s, a) = \sum_{s', r} p(s', r \mid s, a)[r + \gamma v_\pi(s')]$, and substituting the first relation of {{< eqref "eq:mdp-v-q" >}} for $v_\pi(s')$ gives {{< eqref "eq:mdp-bellman-q" >}}.
{{< /proof >}}

Read {{< eqref "eq:mdp-bellman-v" >}} as an expectation over the triple $(a, s', r)$ with probability $\pi(a \mid s)p(s', r \mid s, a)$: the value of a state is the expected immediate reward plus the discounted value of where you land. A **backup diagram**{{< index "backup diagram" >}} draws this as a two-level tree: an open circle for the state $s$ at the root, filled dots for the actions it may take (branching by $\pi$), and open circles for the successor states (branching by $p$, each edge carrying a reward). Value information flows *up* the tree, from leaves to root; that transfer is a **backup**, and every algorithm of Part I is characterized by the shape of the tree it backs up and by whether it averages over all branches or samples one ({{< xref "fig:mdp-backup" "full" >}}).

{{< fig src="images/reinforcement-learning/mdp-backup.svg" type="fullwidth" label="fig:mdp-backup" alt="Four tree diagrams. The v-pi tree has an open state circle at the top, three filled action dots below it, and two open successor-state circles under each action. The q-pi tree starts at a filled state-action dot, branches to two successor states, and each of these to three actions. The v-star and q-star trees have the same shapes with an arc drawn across the branches at the agent's choice points, labeled max." short="Backup diagrams for the four value functions" >}}Backup diagrams. Open circles are states, filled dots are state–action pairs; branching below a state is the agent's choice (weighted by $\pi$, or maximized where an arc is drawn), branching below a state–action pair is the environment's response $p$, which also emits the reward $r$. From left to right: the Bellman equations {{< eqref "eq:mdp-bellman-v" >}} and {{< eqref "eq:mdp-bellman-q" >}}, and the optimality equations {{< eqref "eq:mdp-bellman-opt-v" >}} and {{< eqref "eq:mdp-bellman-opt-q" >}}.{{< /fig >}}

### The Bellman Equation as a Linear System {#sec:mdp-matrix}

For a fixed $\pi$, write $\mathbf{r}_\pi(s) = \sum_a \pi(a \mid s)\, r(s, a)$ for the expected one-step reward and $\mathbf{P}_\pi(s, s') = \sum_a \pi(a \mid s)\, p(s' \mid s, a)$ for the state-to-state transition matrix of the Markov chain that $\pi$ induces (restricted to nonterminal states in episodic tasks). Then {{< eqref "eq:mdp-bellman-v" >}} is the linear system

$$
\mathbf{v}_\pi = \mathbf{r}_\pi + \gamma \mathbf{P}_\pi \mathbf{v}_\pi. \label{eq:mdp-matrix}
$$

{{< proposition note="Unique Solution of the Bellman Equation" label="prop:mdp-unique" >}}
If $\gamma < 1$, the matrix $\mathbf{I} - \gamma\mathbf{P}_\pi$ is invertible and

$$
\mathbf{v}_\pi = (\mathbf{I} - \gamma\mathbf{P}_\pi)^{-1}\mathbf{r}_\pi = \sum_{k=0}^\infty \gamma^k \mathbf{P}_\pi^k\, \mathbf{r}_\pi. \label{eq:mdp-neumann}
$$

The same holds for $\gamma = 1$ in an episodic task if $\pi$ is **proper**, that is, reaches the terminal state with probability one from every state.
{{< /proposition >}}

{{< proof >}}
Rows of $\mathbf{P}_\pi$ are nonnegative and sum to at most $1$, so $\lVert \mathbf{P}_\pi \mathbf{x} \rVert_\infty \le \lVert \mathbf{x} \rVert_\infty$. If $(\mathbf{I} - \gamma \mathbf{P}_\pi)\mathbf{x} = \mathbf{0}$, then $\lVert \mathbf{x} \rVert_\infty = \gamma \lVert \mathbf{P}_\pi \mathbf{x} \rVert_\infty \le \gamma \lVert \mathbf{x} \rVert_\infty$, forcing $\mathbf{x} = \mathbf{0}$; and $\lVert \gamma^k \mathbf{P}_\pi^k \rVert_\infty \le \gamma^k$ makes the Neumann series converge to the inverse. In the proper case, $\mathbf{P}_\pi^k(s, \cdot)$ sums to the probability of not having terminated after $k$ steps; properness of a finite chain makes this decay geometrically, so again $\sum_k \mathbf{P}_\pi^k$ converges and inverts $\mathbf{I} - \mathbf{P}_\pi$.
{{< /proof >}}

The series is just the definition of $v_\pi$ read again: $(\mathbf{P}_\pi^k \mathbf{r}_\pi)(s) = \mathbb{E}_\pi[R_{t+k+1} \mid S_t = s]$, so {{< eqref "eq:mdp-neumann" >}} is $\sum_k \gamma^k \mathbb{E}_\pi[R_{t+k+1} \mid S_t = s]$. Solving $\lvert\mathcal{S}\rvert$ linear equations costs $O(\lvert\mathcal{S}\rvert^3)$; {{< xref "ch:dp" "full" >}} replaces the direct solution by iteration, and the rest of the book replaces the known $\mathbf{P}_\pi$ and $\mathbf{r}_\pi$ by samples.

It is convenient to name the right-hand sides of the Bellman equations as operators on value functions $v : \mathcal{S} \to \mathbb{R}$:

$$
\begin{aligned}
(T_\pi v)(s) &\doteq \sum_a \pi(a \mid s) \sum_{s', r} p(s', r \mid s, a)\bigl[r + \gamma v(s')\bigr], \\
(T_* v)(s) &\doteq \max_a \sum_{s', r} p(s', r \mid s, a)\bigl[r + \gamma v(s')\bigr].
\end{aligned} \label{eq:mdp-operators}
$$

In vector form $T_\pi \mathbf{v} = \mathbf{r}_\pi + \gamma\mathbf{P}_\pi\mathbf{v}$, and $v_\pi$ is the unique fixed point of $T_\pi$. Two properties are immediate: both operators are **monotone** ($v \le u$ pointwise implies $Tv \le Tu$, since $\mathbf{P}_\pi \ge 0$), and iterating $T_\pi$ from any $v$ gives

$$
T_\pi^k \mathbf{v} = \sum_{j=0}^{k-1} \gamma^j \mathbf{P}_\pi^j \mathbf{r}_\pi + \gamma^k \mathbf{P}_\pi^k \mathbf{v} \;\longrightarrow\; \mathbf{v}_\pi \quad (k \to \infty), \label{eq:mdp-iterate}
$$

the expected $k$-step return with $v$ as a terminal payoff. The second operator, $T_*$, is the subject of {{< xref "sec:mdp-optimal" "full" >}}.

### In Wolfram Language {#sec:mdp-wl-values}

We first evaluate a policy of the recycling robot in closed form. Actions are numbered as in the table, so the policy “search when high, recharge when low” is $\{1, 3\}$.

{{< marginnote >}}The transition rows $p(\cdot \mid s, a)$ of the table, grouped by state: two actions in $\mathsf{high}$, three in $\mathsf{low}$.{{< /marginnote >}}

```js
const robotP = await show`{{{\[Alpha], 1 - \[Alpha]}, {1, 0}}, {{1 - \[Beta], \[Beta]}, {0, 1}, {1, 0}}}`
```

$$
\bigl(p(\cdot \mid s, a)\bigr)_{s, a} =
\left\{\left(
\begin{array}{cc}
 \alpha  & 1-\alpha  \\
 1 & 0 \\
\end{array}
\right),\left(
\begin{array}{cc}
 1-\beta  & \beta  \\
 0 & 1 \\
 1 & 0 \\
\end{array}
\right)\right\}
$$

{{< marginnote >}}The expected rewards $r(s, a)$, grouped the same way.{{< /marginnote >}}

```js
const robotR = await show`{{Subscript[r, search], Subscript[r, wait]}, {\[Beta] Subscript[r, search] - 3 (1 - \[Beta]), Subscript[r, wait], 0}}`
```

$$
\bigl(r(s, a)\bigr)_{s, a} =
\left\{\left\{r_{\text{search}},r_{\text{wait}}\right\},\left\{-3 (1-\beta )+\beta  r_{\text{search}},r_{\text{wait}},0\right\}\right\}
$$

{{< marginnote >}}A generic evaluator $\operatorname{eval}$: for a deterministic policy $\pi$, given as the action index in each state, pick the rows $\mathbf{P}_\pi$ and rewards $\mathbf{r}_\pi$ and return $(\mathbf{I} - \gamma\mathbf{P}_\pi)^{-1}\mathbf{r}_\pi$.{{< /marginnote >}}

```js
const robotEval = await show`Function[{\[Pi], P, r}, Inverse[IdentityMatrix[2] - \[Gamma] Table[P[[s, \[Pi][[s]]]], {s, 2}]] . Table[r[[s, \[Pi][[s]]]], {s, 2}]]`
```

$$
\begin{aligned}
\operatorname{eval} = {} & \{\pi ,P,r\}\mapsto (\text{IdentityMatrix}[2]-\gamma  \text{Table}[P[[s,\pi [[s]]]],\{s,2\}])^{-1} \\ &\qquad .\text{Table}[r[[s,\pi [[s]]]],\{s,2\}]
\end{aligned}
$$

{{< marginnote >}}The values of $\pi = (\mathsf{search}, \mathsf{recharge})$.{{< /marginnote >}}

```js
const vSearchRecharge = await show`Simplify[${robotEval}[{1, 3}, ${robotP}, ${robotR}]]`
```

$$
\mathbf{v}_{(\mathsf{search}, \mathsf{recharge})} =
\left\{\frac{r_{\text{search}}}{(-1+\gamma ) (-1+(-1+\alpha ) \gamma )},\frac{\gamma  r_{\text{search}}}{(-1+\gamma ) (-1+(-1+\alpha ) \gamma )}\right\}
$$

Recharging when low gives $v_\pi(\mathsf{low}) = \gamma\, v_\pi(\mathsf{high})$ exactly — one step of delay, no reward — and $v_\pi(\mathsf{high})$ is the per-step reward $r_{\text{search}}$ inflated by $1/(1 - \gamma)$ and deflated by the factor $1 + \gamma(1 - \alpha)$ that accounts for the steps spent recharging. From $v_\pi$ we get $q_\pi$ by the second relation of {{< eqref "eq:mdp-v-q" >}}, and the differences $q_\pi(s, a) - v_\pi(s)$ for the actions $\pi$ does *not* take tell us whether a single deviation would pay.

{{< marginnote >}}The one-step lookahead $\operatorname{look}$ of a value vector $v$: $q(s, a) = r(s, a) + \gamma\sum_{s'} p(s' \mid s, a)\,v(s')$ for every state and every action available in it.{{< /marginnote >}}

```js
const robotQ = await show`Function[{v, P, r}, Table[r[[s, a]] + \[Gamma] P[[s, a]] . v, {s, 2}, {a, Length[r[[s]]]}]]`
```

$$
\operatorname{look} =
\{v,P,r\}\mapsto \text{Table}[r[[s,a]]+\gamma  P[[s,a]].v,\{s,2\},\{a,\text{Length}[r[[s]]]\}]
$$

{{< marginnote >}}$q_\pi(s, a) - v_\pi(s)$ for $(\mathsf{high}, \mathsf{wait})$, $(\mathsf{low}, \mathsf{search})$, $(\mathsf{low}, \mathsf{wait})$, with $r_{\text{search}}$ written as $r_{\text{eff}}\bigl(1 + \gamma(1 - \alpha)\bigr)$. If all three are $\le 0$, no one-step deviation helps; we shall see that this makes $\pi$ optimal.{{< /marginnote >}}

```js
const robotAdv = await show`With[{q = ${robotQ}[${vSearchRecharge}, ${robotP}, ${robotR}], v = ${vSearchRecharge}}, FullSimplify[{q[[1, 2]] - v[[1]], q[[2, 1]] - v[[2]], q[[2, 2]] - v[[2]]} /. Subscript[r, search] -> Subscript[r, eff] (1 + \[Gamma] (1 - \[Alpha]))]]`
```

$$
\begin{aligned}
&\bigl(q_\pi(h, \mathsf{w}) - v_\pi(h),\ q_\pi(l, \mathsf{s}) - v_\pi(l),\ q_\pi(l, \mathsf{w}) - v_\pi(l)\bigr) \\
&= \left\{-r_{\text{eff}}+r_{\text{wait}},3 (-1+\beta )+(\beta -\alpha  \beta  \gamma ) r_{\text{eff}},-\gamma  r_{\text{eff}}+r_{\text{wait}}\right\}
\end{aligned}
$$

Each condition is readable: waiting when high is worse if $r_{\text{wait}}$ is below the effective per-step reward $r_{\text{eff}} = r_{\text{search}}/(1 + \gamma(1-\alpha))$ of the search–recharge cycle, waiting when low is worse if $r_{\text{wait}} < \gamma\, r_{\text{eff}}$, and searching when low is worse if the expected rescue penalty $3(1 - \beta)$ exceeds $\beta(1 - \alpha\gamma)\, r_{\text{eff}}$. The general two-state chain shows the structure of {{< eqref "eq:mdp-neumann" >}} with nothing specific to robots.

{{< marginnote >}}A two-state chain that stays in state $1$ with probability $p$ and in state $2$ with probability $q$.{{< /marginnote >}}

```js
const chainP = await show`{{p, 1 - p}, {1 - q, q}}`
```

$$
\mathbf{P} =
\left(
\begin{array}{cc}
 p & 1-p \\
 1-q & q \\
\end{array}
\right)
$$

{{< marginnote >}}Its expected rewards, one per state.{{< /marginnote >}}

```js
const chainR = await show`{Subscript[r, 1], Subscript[r, 2]}`
```

$$
\mathbf{r} =
\left\{r_1,r_2\right\}
$$

{{< marginnote >}}$\mathbf{v}_\pi = (\mathbf{I} - \gamma\mathbf{P})^{-1}\mathbf{r}$ for the chain.{{< /marginnote >}}

```js
const chainV = await show`Simplify[Inverse[IdentityMatrix[2] - \[Gamma] ${chainP}] . ${chainR}]`
```

$$
\mathbf{v}_\pi =
\left\{\frac{(1-q \gamma ) r_1-(-1+p) \gamma  r_2}{(-1+\gamma ) (-1+(-1+p+q) \gamma )},\frac{(\gamma -q \gamma ) r_1+(1-p \gamma ) r_2}{(-1+\gamma ) (-1+(-1+p+q) \gamma )}\right\}
$$

The common factor $1/(1 - \gamma)$ says that the values blow up as $\gamma \to 1$, at a rate set by the long-run average reward. Multiplying by $1 - \gamma$ isolates that rate.

{{< marginnote >}}$\lim_{\gamma \to 1}(1 - \gamma)\mathbf{v}_\pi$: both components tend to the same number, the reward averaged over the chain's stationary distribution $\bigl(\tfrac{1-q}{2-p-q}, \tfrac{1-p}{2-p-q}\bigr)$.{{< /marginnote >}}

```js
const chainAvg = await show`Assuming[0 < p < 1 && 0 < q < 1, FullSimplify[Limit[(1 - \[Gamma]) ${chainV}, \[Gamma] -> 1]]]`
```

$$
\lim_{\gamma \to 1}(1 - \gamma)\,\mathbf{v}_\pi =
\left\{\frac{(-1+q) r_1+(-1+p) r_2}{-2+p+q},\frac{(-1+q) r_1+(-1+p) r_2}{-2+p+q}\right\}
$$

This is the first appearance of the **average reward**{{< index "average reward" >}} $r(\pi)$ of {{< xref "sec:ctl-average-reward" "full" >}}: as $\gamma \to 1$, $v_\pi(s) = r(\pi)/(1 - \gamma) + h_\pi(s) + o(1)$, a constant that is the same in every state plus a state-dependent correction.{{< sidenote >}}This expansion is the starting point of Blackwell's (1962) analysis of the discounted problem for $\gamma$ near $1$. He proved that a finite MDP has a stationary deterministic policy that is optimal *simultaneously* for all discount factors in some interval $(\gamma_0, 1)$, now called a Blackwell-optimal policy; such a policy is in particular optimal for the average-reward criterion.{{< /sidenote >}}{{< cite "blackwell1962" >}}

Finally, the gridworld of the book's Example 3.5: a $5 \times 5$ grid, four deterministic moves, reward $-1$ for bumping into the edge, and two special cells $A$ (row 1, column 2) and $B$ (row 1, column 4) that teleport the agent to $A'$ and $B'$ with rewards $+10$ and $+5$. For the equiprobable random policy and $\gamma = 9/10$, {{< eqref "eq:mdp-matrix" >}} is a $25 \times 25$ system with rational coefficients, which the kernel solves exactly.

{{< marginnote >}}The dynamics $\operatorname{step}$ of the gridworld: from cell $s = (\text{row}, \text{column})$ with move $a$, the next cell and the reward. $A$ and $B$ teleport whatever the move; otherwise the move is clipped to the grid, and a move off the grid leaves the agent in place with reward $-1$.{{< /marginnote >}}

```js
const gridStep = await show`Function[{s, a}, Which[s == {1, 2}, {{5, 2}, 10}, s == {1, 4}, {{3, 4}, 5}, True, {Clip[s + a, {1, 5}], If[Clip[s + a, {1, 5}] == s + a, 0, -1]}]]`
```

$$
\begin{aligned}
\operatorname{step} = {} & \{s,a\}\mapsto \text{Which}[s=\{1,2\},\{\{5,2\},10\},s=\{1,4\},\{\{3,4\},5\}, \\ &\qquad \text{True},\{\text{Clip}[s+a,\{1,5\}],\text{If}[\text{Clip}[s+a,\{1,5\}]=s+a,0,-1]\}]
\end{aligned}
$$

{{< marginnote >}}The four moves: up, down, right, left.{{< /marginnote >}}

```js
const gridMoves = await show`{{-1, 0}, {1, 0}, {0, 1}, {0, -1}}`
```

$$
\mathcal{A} =
\left(
\begin{array}{cc}
 -1 & 0 \\
 1 & 0 \\
 0 & 1 \\
 0 & -1 \\
\end{array}
\right)
$$

{{< marginnote >}}The expected one-step reward of the uniform random policy in each cell: $+10$ and $+5$ at $A$ and $B$, and a penalty of $-1/4$ per wall next to a cell.{{< /marginnote >}}

```js
const gridR = await show`Table[Mean[Table[${gridStep}[{i, j}, a][[2]], {a, ${gridMoves}}]], {i, 5}, {j, 5}]`
```

$$
\mathbf{r}_\pi =
\left(
\begin{array}{ccccc}
 -\frac{1}{2} & 10 & -\frac{1}{4} & 5 & -\frac{1}{2} \\
 -\frac{1}{4} & 0 & 0 & 0 & -\frac{1}{4} \\
 -\frac{1}{4} & 0 & 0 & 0 & -\frac{1}{4} \\
 -\frac{1}{4} & 0 & 0 & 0 & -\frac{1}{4} \\
 -\frac{1}{2} & -\frac{1}{4} & -\frac{1}{4} & -\frac{1}{4} & -\frac{1}{2} \\
\end{array}
\right)
$$

{{< marginnote >}}Build $\mathbf{P}_\pi$ for the uniform random policy (cell $(i, j)$ is state $5(i-1) + j$), solve {{< eqref "eq:mdp-matrix" >}} exactly in rationals, and print to one decimal: these are the book's values for Figure 3.2, now verified.{{< /marginnote >}}

```js
const gridShow = await show`NumberForm[N[Partition[LinearSolve[IdentityMatrix[25] - 9/10 Table[Mean[Table[UnitVector[25, {5, 1} . ${gridStep}[s, a][[1]] - 5], {a, ${gridMoves}}]], {s, Tuples[{Range[5], Range[5]}]}], Flatten[${gridR}]], 5]], {3, 1}]`
```

$$
v_\pi =
\left(
\begin{array}{ccccc}
 3.3 & 8.8 & 4.4 & 5.3 & 1.5 \\
 1.5 & 3.0 & 2.3 & 1.9 & 0.5 \\
 0.1 & 0.7 & 0.7 & 0.4 & -0.4 \\
 -1.0 & -0.4 & -0.4 & -0.6 & -1.2 \\
 -1.9 & -1.3 & -1.2 & -1.4 & -2.0 \\
\end{array}
\right)
$$

The exact value of $A$ is the ratio of a 27-digit integer to a 26-digit one, about $8.789$: less than the immediate $+10$, because $A'$ sits on the bottom edge where the random walk keeps bumping into the wall.

## Optimal Policies and Optimal Value Functions {#sec:mdp-optimal}

Value functions order policies: $\pi \ge \pi'$ if $v_\pi(s) \ge v_{\pi'}(s)$ for *every* state. This is only a partial order — one policy may be better in some states and worse in others — so it is not obvious that a single policy can be best everywhere. Define the **optimal value functions**{{< index "optimal value function" >}}

$$
v_*(s) \doteq \max_\pi v_\pi(s), \qquad q_*(s, a) \doteq \max_\pi q_\pi(s, a), \label{eq:mdp-vstar}
$$

pointwise, and call $\pi_*$ an **optimal policy**{{< index "optimal policy" >}} if $v_{\pi_*} = v_*$ in every state. Acting optimally after a first action $a$ gives

$$
q_*(s, a) = \sum_{s', r} p(s', r \mid s, a)\bigl[r + \gamma v_*(s')\bigr], \qquad v_*(s) = \max_{a} q_*(s, a). \label{eq:mdp-qstar-vstar}
$$

Combining the two in both orders gives the **Bellman optimality equations**{{< index "Bellman optimality equation" >}}:

$$
v_*(s) = \max_{a \in \mathcal{A}(s)} \sum_{s', r} p(s', r \mid s, a)\bigl[r + \gamma v_*(s')\bigr], \label{eq:mdp-bellman-opt-v}
$$

$$
q_*(s, a) = \sum_{s', r} p(s', r \mid s, a)\Bigl[r + \gamma \max_{a'} q_*(s', a')\Bigr]. \label{eq:mdp-bellman-opt-q}
$$

The first says $v_* = T_* v_*$. Unlike {{< eqref "eq:mdp-bellman-v" >}}, it contains no policy at all, and because of the $\max$ it is a *nonlinear* system of $\lvert\mathcal{S}\rvert$ equations. The heuristic derivation just given assumes that an optimal policy exists, which is what we must prove. The theorem below does the half that needs only this chapter's tools; the other half, existence of a solution, is constructive and is the business of {{< xref "ch:dp" "full" >}}.

{{< theorem note="Verification Theorem for the Bellman Optimality Equation" label="thm:mdp-verification" >}}
Let $\gamma < 1$, and let $v$ be any function satisfying $v = T_* v$, that is, {{< eqref "eq:mdp-bellman-opt-v" >}} with $v$ in place of $v_*$. Then:

1. $v \ge v_\pi$ for every policy $\pi$;
2. every policy $\pi$ that is **greedy**{{< index "greedy policy" >}} with respect to $v$ — that puts positive probability only on actions attaining the maximum in $(T_* v)(s)$ — satisfies $v_\pi = v$.

Hence $v = v_*$, the optimality equation has at most one solution, and any greedy policy, in particular a deterministic one, is optimal in every state simultaneously.
{{< /theorem >}}

{{< proof >}}
(1) For any $\pi$, the average $\sum_a \pi(a \mid s)(\cdot)$ never exceeds the maximum, so $v = T_* v \ge T_\pi v$. Applying the monotone operator $T_\pi$ repeatedly, $v \ge T_\pi v \ge T_\pi^2 v \ge \dots \ge T_\pi^k v$, and by {{< eqref "eq:mdp-iterate" >}} the right side tends to $v_\pi$. (2) If $\pi$ is greedy with respect to $v$, the average equals the maximum: $T_\pi v = T_* v = v$. Then $v$ is a fixed point of $T_\pi$, whose only fixed point is $v_\pi$ ({{< xref "prop:mdp-unique" "full" >}}). Together, $v = v_\pi \ge v_{\pi'}$ for every $\pi'$, so $v = \max_{\pi'} v_{\pi'} = v_*$ and $\pi$ is optimal. If $v$ and $u$ both solve the equation, both equal $v_*$.
{{< /proof >}}

{{< remark >}}
For $\gamma = 1$ the argument needs every policy to be proper. Without that assumption greedy policies can fail: if some action leaves the state and reward unchanged (a “do nothing” move with reward $0$), it attains the maximum in any undiscounted optimality equation, yet the policy that always takes it never terminates and collects nothing. The gambler's problem of {{< xref "ch:dp" "full" >}} has exactly this trap.
{{< /remark >}}

The theorem also explains why we restrict attention to stationary policies $\pi(a \mid s)$: part (1) holds just as well for policies that depend on the entire history, by the same induction on the horizon, so nothing is gained by remembering the past when the state is Markov.{{< sidenote >}}For finite discounted MDPs the optimal value over *all* history-dependent randomized policies equals $v_*$ and is attained by a stationary deterministic policy; see Puterman (1994), Chapter 6.{{< /sidenote >}} The practical message is the one to remember: **once $v_*$ is known, acting optimally is a one-step lookahead.** The greedy action $\operatorname{argmax}_a \sum_{s', r} p(s', r \mid s, a)[r + \gamma v_*(s')]$ looks only at immediate consequences, yet is optimal in the long run, because $v_*$ has already folded all of the future into a number available locally. With $q_*$ even the lookahead disappears: $\operatorname{argmax}_a q_*(s, a)$ needs no model of the environment at all. This is why model-free control methods such as Q-learning ({{< xref "ch:td" "full" >}}) estimate action values rather than state values: $q_*$ caches the result of every one-step search.

### In Wolfram Language {#sec:mdp-wl-optimal}

The recycling robot has $2 \times 3 = 6$ deterministic policies, so we can check the theorem by brute force. We fix $\alpha = 4/5$, $\beta = 3/5$, $r_{\text{search}} = 2$, $r_{\text{wait}} = 1$, $\gamma = 9/10$ and evaluate every policy exactly.

{{< marginnote >}}The numbers $\vartheta$ of the example.{{< /marginnote >}}

```js
const robotNums = await show`{\[Alpha] -> 4/5, \[Beta] -> 3/5, Subscript[r, search] -> 2, Subscript[r, wait] -> 1, \[Gamma] -> 9/10}`
```

$$
\vartheta =
\left\{\alpha \to \frac{4}{5},\beta \to \frac{3}{5},r_{\text{search}}\to 2,r_{\text{wait}}\to 1,\gamma \to \frac{9}{10}\right\}
$$

{{< marginnote >}}Rows: the policy as (action in $\mathsf{high}$, action in $\mathsf{low}$) with $1 = \mathsf{search}$, $2 = \mathsf{wait}$, $3 = \mathsf{recharge}$, then $v_\pi(\mathsf{high})$ and $v_\pi(\mathsf{low})$ in exact arithmetic. One row, $(1, 3)$, dominates all others in *both* states.{{< /marginnote >}}

```js
const robotTable = await show`Table[Join[pol, ${robotEval}[pol, ${robotP}, ${robotR}] /. ${robotNums}], {pol, Tuples[{{1, 2}, {1, 2, 3}}]}]`
```

$$
\bigl(\pi(\mathsf{high}),\ \pi(\mathsf{low}),\ v_\pi(\mathsf{high}),\ v_\pi(\mathsf{low})\bigr) =
\left(
\begin{array}{cccc}
 1 & 1 & \frac{115}{8} & \frac{45}{4} \\
 1 & 2 & \frac{95}{7} & 10 \\
 1 & 3 & \frac{1000}{59} & \frac{900}{59} \\
 2 & 1 & 10 & \frac{180}{23} \\
 2 & 2 & 10 & 10 \\
 2 & 3 & 10 & 9 \\
\end{array}
\right)
$$

That a single policy wins in every state at once is the content of the theorem: here $v_* = (1000/59, 900/59) \approx (16.95, 15.25)$. Plugging it into the optimality equation confirms that it is a fixed point of $T_*$ and that the greedy policy is the winner of the table.

{{< marginnote >}}The residual $T_* v - v$ at $v = v_{(1,3)}$, and the greedy action in each state: $\{0, 0\}$ and $\{1, 3\}$.{{< /marginnote >}}

```js
const robotBOE = await show`With[{q = ${robotQ}[${vSearchRecharge}, ${robotP}, ${robotR}] /. ${robotNums}, v = ${vSearchRecharge} /. ${robotNums}}, {Map[Max, q] - v, Map[First[Ordering[#, -1]] &, q]}]`
```

$$
\begin{matrix} T_* v - v \\ \operatorname{greedy}(v) \end{matrix} \;=\;
\left(
\begin{array}{cc}
 0 & 0 \\
 1 & 3 \\
\end{array}
\right)
$$

## Optimality and Approximation {#sec:mdp-approximation}

Solving {{< eqref "eq:mdp-bellman-opt-v" >}} exactly requires three things that are rarely available together: an accurate model $p$, a Markov state, and enough computation. Backgammon has a known model and a Markov state, but some $10^{20}$ states, so its optimality equations cannot even be written down. Two constraints shape everything that follows. Computation per time step is limited, so exact solutions must be replaced by iterative approximations that can be interrupted. Memory is limited, so the **tabular**{{< index "tabular methods" >}} representation with one entry per state, used throughout Part I, must eventually give way to parameterized functions $\hat v(s, \mathbf{w})$ in Part II.

Reinforcement learning has one structural advantage in this situation: because it learns from the agent's own experience, it spends its effort where the agent actually goes. Tesauro's backgammon player plays superbly although its evaluations of positions that never arise between strong players may be poor. An approximation that is accurate on the states visited under good play and crude elsewhere is often all that is needed; this focusing by the on-policy distribution reappears as the weighting $\mu(s)$ of the prediction objective in {{< xref "ch:vfa" "full" >}}.

## Beyond the Book: What Rewards Can Express {#sec:mdp-beyond}

The reward hypothesis of {{< xref "sec:mdp-returns" "full" >}} was, in the book, a working assumption. Since 2021 it has become a theorem with precise hypotheses, and with known counterexamples when they fail.{{< sidenote >}}**Beyond Sutton and Barto (2018).** Abel et al. (NeurIPS 2021) characterized which tasks a Markov reward can express; Bowling, Martin, Abel and Dabney (ICML 2023) gave axioms that are necessary and sufficient for goals to be representable as expected cumulative reward. Neither result is in the book.{{< /sidenote >}}

**What a Markov reward cannot say.** Abel and coauthors formalize a “task” in three ways: a set of acceptable policies, a partial order on policies, or a partial order on trajectories. For each, they show that some environment–task pairs admit *no* Markov reward function $r(s, a, s')$ under which exactly the desired policies or orderings come out optimal.{{< cite "abel2021" >}} Their simplest example is “always move in the same direction” in a grid. The intuition comes from {{< xref "thm:mdp-verification" "full" >}}: a Markov reward judges actions state by state, so the policies it makes optimal are closed under combining optimal actions from different states, whereas combining “always up” in some cells with “always left” in others yields an unacceptable policy. The positive side is constructive: for a finite environment, a reward that realizes a given task, or a certificate that none exists, can be found in polynomial time by linear programming (when rewards may take arbitrarily many values; with a fixed finite set of reward values the problem is NP-hard).

**When the hypothesis is exactly right.** Bowling and coauthors start from preferences $\succeq$ over lotteries of finite histories.{{< cite "bowling2023" >}} If $\succeq$ satisfies the four von Neumann–Morgenstern axioms (completeness, transitivity, independence, continuity), it has a utility $u$. Their new fifth axiom, *temporal $\gamma$-indifference*, ties the utility of a history to that of its continuation, and the main theorem states that the five axioms hold if and only if there are a reward $r(t)$ and a discount $\gamma(t) \in [0, 1]$ for each transition $t$ with

$$
u(\text{empty history}) = 0, \qquad u(t \cdot h) = r(t) + \gamma(t)\, u(h), \label{eq:mdp-markov-reward-theorem}
$$

which is the return recursion {{< eqref "eq:mdp-return" >}} with a transition-dependent discount; $r$ is unique up to a positive scale. So goals are expressible as expected cumulative reward precisely when the agent's preferences are rational in the vNM sense *and* obey this temporal axiom; the episodic, discounted and total-reward settings of this chapter are special choices of $\gamma(t)$. A fixed $\gamma < 1$ for all transitions is a further restriction, not a consequence.

At the other extreme, Silver, Singh, Precup and Sutton conjecture that reward maximization is not just *sufficient* to express goals but *enough* to produce intelligence: that perception, language, social skills and generalization can all be understood as serving the maximization of reward by an agent acting in a rich environment.{{< cite "silver2021" >}} That is a research hypothesis, not a theorem; the two results above mark where its formal counterpart is known to hold.

With the problem and its Bellman equations in place, {{< xref "ch:dp" "full" >}} solves them when the dynamics $p$ are known, turning each equation into an iterative update and proving that the iteration converges; the existence of a solution of the optimality equation, left open by {{< xref "thm:mdp-verification" "full" >}}, comes out of that analysis.

## Exercises {#sec:mdp-exercises}

{{< thm kind="exercise" label="ex:mdp-shift" >}}
(a) In a continuing task with discount $\gamma < 1$, show that adding a constant $c$ to every reward adds the same constant $v_c$ to every state value under every policy, and find $v_c$. (b) In an episodic task such as running a maze, does adding $c$ to every reward leave the task unchanged? Give an example.
{{< /thm >}}

{{< details summary="Solution" >}}
(a) The new return is $\sum_k \gamma^k (R_{t+k+1} + c) = G_t + \sum_k \gamma^k c$, so every value increases by $v_c = c/(1 - \gamma)$, independently of the state and the policy; relative values, hence the ordering of policies, are unchanged.

{{< marginnote >}}The constant added to every value by a constant reward shift $c$.{{< /marginnote >}}

```js
const shiftSum = await show`Sum[\[Gamma]^k c, {k, 0, Infinity}, Assumptions -> 0 < \[Gamma] < 1]`
```

$$
v_c = \sum_{k=0}^\infty \gamma^k c =
\frac{c}{1-\gamma }
$$

(b) In an episodic task the shift is $c\,(1 - \gamma^{T-t})/(1 - \gamma)$ (or $c\,(T - t)$ for $\gamma = 1$), which depends on the remaining episode length. With reward $-1$ per step in a maze the agent hurries to the exit; adding $c = 2$ makes every step worth $+1$ and the agent now prefers to wander forever. The task has changed, because termination interacts with the shift.
{{< /details >}}

{{< thm kind="exercise" label="ex:mdp-leftright" >}}
A continuing MDP has a single decision state. Action $\mathsf{left}$ gives reward $+1$ and leads to a state that returns with reward $0$; action $\mathsf{right}$ gives $0$ and leads to a state that returns with reward $+2$. For which $\gamma$ is each of the two deterministic policies optimal?
{{< /thm >}}

{{< details summary="Solution" >}}
From the decision state the reward sequences are $1, 0, 1, 0, \dots$ and $0, 2, 0, 2, \dots$, so $v_{\mathsf{left}} = 1/(1 - \gamma^2)$ and $v_{\mathsf{right}} = 2\gamma/(1 - \gamma^2)$. In the two other states there is no choice. Hence $\mathsf{right}$ is optimal if and only if $2\gamma \ge 1$:

{{< marginnote >}}Solve $v_{\mathsf{right}} > v_{\mathsf{left}}$ for $\gamma \in [0, 1)$.{{< /marginnote >}}

```js
const lrReduce = await show`Reduce[2 \[Gamma]/(1 - \[Gamma]^2) > 1/(1 - \[Gamma]^2) && 0 <= \[Gamma] < 1, \[Gamma]]`
```

$$
v_{\mathsf{right}} > v_{\mathsf{left}} \iff
\frac{1}{2}<\gamma <1
$$

So $\mathsf{left}$ is optimal for $\gamma = 0$, both are optimal at $\gamma = 1/2$, and $\mathsf{right}$ is optimal for $\gamma = 0.9$. The optimal policy depends on $\gamma$, which is part of the problem specification.
{{< /details >}}

{{< thm kind="exercise" label="ex:mdp-grid-a" >}}
In the gridworld of {{< xref "sec:mdp-wl-values" "full" >}}, an optimal policy from $A$ jumps to $A'$ and walks straight back up to $A$ in four steps. Express $v_*(A)$ symbolically and evaluate it at $\gamma = 0.9$.
{{< /thm >}}

{{< details summary="Solution" >}}
The reward sequence from $A$ is $10, 0, 0, 0, 0, 10, 0, \dots$ with period $5$, so $v_*(A) = 10\sum_{k} \gamma^{5k} = 10/(1 - \gamma^5)$.

{{< marginnote >}}The exact value at $\gamma = 9/10$ and its decimal expansion; the book reports $24.4$.{{< /marginnote >}}

```js
const gridA = await show`With[{v = 10/(1 - (9/10)^5)}, {v, N[v, 6]}]`
```

$$
v_*(A) = \frac{10}{1 - (9/10)^5} =
\left\{\frac{1000000}{40951},24.4194\right\}
$$

That no better policy exists from $A$ follows from the theorem: this value, together with the values of the other cells under the same policy, satisfies {{< eqref "eq:mdp-bellman-opt-v" >}}, which {{< xref "ch:dp" "full" >}} checks by value iteration.
{{< /details >}}

{{< thm kind="exercise" label="ex:mdp-qstar-robot" >}}
Write the Bellman optimality equation {{< eqref "eq:mdp-bellman-opt-q" >}} for the recycling robot as five equations in the five unknowns $q_*(s, a)$, and verify it for the numerical instance of {{< xref "sec:mdp-wl-optimal" "full" >}}.
{{< /thm >}}

{{< details summary="Solution" >}}
Abbreviating $h, l$ and $\mathsf{s}, \mathsf{w}, \mathsf{re}$ and writing $m(x) = \max_{a} q_*(x, a)$,

$$
\begin{aligned}
q_*(h, \mathsf{s}) &= r_{\text{search}} + \gamma[\alpha\, m(h) + (1 - \alpha)\, m(l)], \\
q_*(h, \mathsf{w}) &= r_{\text{wait}} + \gamma\, m(h), \\
q_*(l, \mathsf{s}) &= \beta r_{\text{search}} - 3(1 - \beta) + \gamma[(1 - \beta)\, m(h) + \beta\, m(l)], \\
q_*(l, \mathsf{w}) &= r_{\text{wait}} + \gamma\, m(l), \\
q_*(l, \mathsf{re}) &= \gamma\, m(h).
\end{aligned}
$$

By {{< eqref "eq:mdp-qstar-vstar" >}}, $q_*$ is the one-step lookahead of $v_*$; the check is that its row maxima reproduce $v_*$ and that it is a fixed point of the right-hand side.

{{< marginnote >}}$q_*$ from $v_* = (1000/59, 900/59)$, and the residual of the $q_*$ optimality equation (all zeros).{{< /marginnote >}}

```js
const robotQstar = await show`With[{q = ${robotQ}[${vSearchRecharge}, ${robotP}, ${robotR}] /. ${robotNums}}, {q, (${robotQ}[Map[Max, q], ${robotP}, ${robotR}] /. ${robotNums}) - q}]`
```

$$
\bigl(q_*,\ \text{residual}\bigr) =
\left\{\left\{\left\{\frac{1000}{59},\frac{959}{59}\right\},\left\{\frac{846}{59},\frac{869}{59},\frac{900}{59}\right\}\right\},\{\{0,0\},\{0,0,0\}\}\right\}
$$
{{< /details >}}
