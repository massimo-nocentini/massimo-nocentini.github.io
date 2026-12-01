---
title: "Planning and Learning with Tabular Methods"
linkTitle: "Planning and Learning"
weight: 80
label: "ch:planning"
---

{{< newthought "Dynamic programming needs a model" />}} of the environment, and Monte Carlo and TD learning do not. Up to now this has been presented as the line that separates two families: **model-based**{{< index "model-based reinforcement learning" >}} methods, which *plan*, and **model-free**{{< index "model-free reinforcement learning" >}} methods, which *learn*. This chapter argues that the line is thin. Both kinds of method compute value functions, and both do it by backing values up along possible trajectories. They differ in where the trajectories come from: a model or the world. Once this is seen, a learning rule can be used as a planner just by feeding it simulated experience, and planning, acting and learning can run together in one agent. The previous chapters joined Monte Carlo and TD learning through the $n$-step methods of {{< xref "ch:nstep" "full" >}}; this one joins both to dynamic programming. The second half of the chapter is about *where* to spend computation: which states to update, in which order, with which kind of update, and whether to plan in the background or at the moment of decision. That last question leads to Monte Carlo Tree Search and, beyond the book, to the learned-model search of AlphaZero and MuZero.

## Models and Planning {#sec:plan-models}

A **model**{{< index "model of the environment" >}} is anything the agent can use to predict how the environment will respond to an action. There are two kinds. A **distribution model**{{< index "distribution model" >}} returns all possible next states and rewards with their probabilities, $p(s', r \mid s, a)$. This is what dynamic programming ({{< xref "ch:dp" "full" >}}) assumes. A **sample model**{{< index "sample model" >}} returns one outcome, drawn with those probabilities. A distribution model can always produce samples, but the converse is often far easier to build. Think of the time a delivery takes through a city. A simulator that draws traffic at every junction and adds up the delays takes an afternoon to write. The exact distribution of the total time is a convolution over every route and every traffic state, and nobody would want to write it down.

Either kind of model can generate **simulated experience**: single transitions, whole episodes, or, for a distribution model, all episodes with their probabilities. **Planning**{{< index "planning" >}} is any computation that takes a model as input and produces or improves a policy. Here, as in Sutton and Barto, planning means *state-space* planning: a search through states, with values attached to states or state–action pairs.{{< sidenote >}}The alternative, *plan-space* planning, searches the space of plans themselves, as partial-order planners in classical AI do. It does not fit stochastic sequential decision problems well, and Sutton and Barto set it aside.{{< /sidenote >}} The unifying view of this chapter rests on two observations. First, state-space planning methods compute value functions as an intermediate step toward a better policy. Second, they compute them with backups applied to simulated experience, so the pipeline is: model, simulated experience, backups, values, policy.

Dynamic programming fits this pipeline. It sweeps the states, asks the distribution model for all transitions out of each state, and uses them in an expected backup. Learning fits it as well, with real experience in place of simulated experience. So a learning rule becomes a planning rule as soon as it is fed with the output of a model.

{{< thm kind="algorithm" note="Random-sample One-step Tabular Q-planning" label="alg:plan-qplanning" >}}
**Input:** a sample model. **Parameters:** step size $\alpha \in (0, 1]$. **Initialization:** $Q(s, a)$ arbitrary.

Repeat forever:

1. Select a state $S \in \mathcal{S}$ and an action $A \in \mathcal{A}(S)$ at random.
2. Ask the sample model for a next reward $R$ and next state $S'$.
3. Apply one-step Q-learning to the simulated transition: $Q(S, A) \leftarrow Q(S, A) + \alpha\bigl[R + \gamma\max_aQ(S', a) - Q(S, A)\bigr]$.
{{< /thm >}}

Q-planning converges to the optimal action values *of the model* under the same conditions that make Q-learning converge in the world: every pair chosen infinitely often in step 1, and step sizes decreasing appropriately ({{< xref "thm:toolkit-robbins-monro" "full" >}}). The convergence proof of Q-learning never asks whether a transition is real.

## Dyna: Planning, Acting and Learning Together {#sec:plan-dyna}

An agent that plans while it interacts with the world can use real experience in two ways. It can improve the model so that it matches the world better (**model learning**). It can also improve the value function and policy directly, with the learning methods of the previous chapters (**direct reinforcement learning**{{< index "direct reinforcement learning" >}}). Improving the policy through the model is called **indirect reinforcement learning**{{< index "indirect reinforcement learning" >}}. The indirect route squeezes more out of each real transition. The direct route is simpler and does not inherit the model's mistakes. Sutton and Barto refuse to choose between them.{{< cite "sutton2018" >}} Their **Dyna**{{< index "Dyna" >}} architecture runs both at once, together with acting and model learning, and uses the *same* update rule for real and simulated experience.{{< cite "sutton1990a" >}} The learning rule is the "final common path" of learning and planning. What remains is **search control**{{< index "search control" >}}, the process that decides which states and actions the simulated experiences start from.

{{< thm kind="algorithm" note="Tabular Dyna-Q" label="alg:plan-dynaq" >}}
**Parameters:** step size $\alpha \in (0, 1]$, small $\varepsilon > 0$, number $n$ of planning updates per real step. **Initialization:** $Q(s, a)$ arbitrary and $\mathit{Model}(s, a)$ empty for all $s, a$.

Repeat forever:

1. $S \leftarrow$ current nonterminal state.
2. $A \leftarrow \varepsilon$-greedy$(S, Q)$.
3. Take action $A$; observe reward $R$ and next state $S'$.
4. **Direct RL:** $Q(S, A) \leftarrow Q(S, A) + \alpha\bigl[R + \gamma\max_aQ(S', a) - Q(S, A)\bigr]$.
5. **Model learning:** $\mathit{Model}(S, A) \leftarrow (R, S')$ (the environment is assumed deterministic).
6. **Planning:** repeat $n$ times:
   - $S \leftarrow$ a random previously observed state; $A \leftarrow$ a random action previously taken in $S$;
   - $(R, S') \leftarrow \mathit{Model}(S, A)$;
   - $Q(S, A) \leftarrow Q(S, A) + \alpha\bigl[R + \gamma\max_aQ(S', a) - Q(S, A)\bigr]$.
{{< /thm >}}

Without steps 5 and 6 this is Q-learning ({{< xref "alg:td-qlearning" "full" >}}). Planning only queries pairs that have actually been tried, so the model never has to answer a question it knows nothing about. Sutton and Barto's test is a $47$-state maze with $\gamma = 0.95$ and reward $1$ only on reaching the goal. The non-planning agent ($n = 0$) needs about $25$ episodes to settle on a near-optimal path, the agent with $n = 5$ about $5$, and with $n = 50$ only $3$. The reason is clear from the backups. After the first episode, Q-learning knows the value of one transition only, the one into the goal, and each later episode pushes this knowledge back by one more step. With planning, the model already contains every transition seen in the first episode. During the second episode, planning updates replay those transitions and spread the goal's value backwards, while the agent is still wandering near the start. Planning is incremental and can stop at any time, so the agent is always ready to act and always planning in the background.

## When the Model Is Wrong {#sec:plan-model-wrong}

A model can be wrong because the environment is stochastic and has been sampled too little, because function approximation has generalized badly, or because the world has changed. Errors in the two directions behave very differently. An **optimistic** model promises more reward than the world gives. The planned policy goes to collect it, finds that it is not there, and the model is corrected: the error is self-revealing. Sutton and Barto's *blocking maze*, in which the short path is closed after $1000$ steps and a long one opened, shows a Dyna-Q agent recovering in this way after a flat period. A **pessimistic** error, where the world has become *better* than the model thinks, may never be discovered. In the *shortcut maze* a shorter path opens after $3000$ steps. Dyna-Q's model says that there is no shortcut. The more it plans, the more firmly its policy avoids the region, and $\varepsilon$-greedy exploration is far too weak to stumble on a path that needs several exploratory steps in a row.

This is the exploration–exploitation conflict of {{< xref "ch:bandits" "full" >}} again. Here exploring means trying actions that would improve the *model*. **Dyna-Q+**{{< index "Dyna-Q+" >}} uses a simple heuristic. For each pair it records how many real steps $\tau$ have passed since the pair was last tried. In *planning* updates it pretends that the modeled reward $r$ comes with a bonus that grows with that time:

$$
r \;\longrightarrow\; r + \kappa\sqrt{\tau}, \qquad \kappa > 0 \text{ small}. \label{eq:plan-bonus}
$$

Because the bonus enters the planning updates rather than only the choice of action, it propagates. States from which a long-untested pair can be *reached* also gain value, so the agent will carry out multi-step excursions to test the model. Sutton and Barto's Dyna-Q+ also lets planning consider actions never tried in a state, modeled as leading back to the same state with reward $0$. How long must a pair go untested before the bonus outweighs a known alternative? Take an untested self-loop whose planned value is that of collecting the bonus forever, $\kappa\sqrt\tau/(1-\gamma)$, competing with an action of value $v$.

{{< marginnote >}}Solve $\kappa\sqrt\tau/(1-\gamma) = v$, squared to $\kappa^2\tau = (1-\gamma)^2v^2$, for $\tau$. The waiting time grows quadratically with the value at stake and shrinks quadratically with $\kappa$.{{< /marginnote >}}

```js
const retestTime = await show`Factor[\[Tau] /. First[Solve[\[Kappa]^2 \[Tau] == (1 - \[Gamma])^2 v^2, \[Tau]]]]`
```

$$
\tau^* = \frac{v^2 (-1+\gamma )^2}{\kappa ^2}
$$

Better paths are therefore tested at a rate that depends on how much is at stake. The tests cost real reward, but in a world that changes that cost is often well spent ({{< xref "ex:plan-bonus-updates" "full" >}}).

## Prioritized Sweeping {#sec:plan-prioritized}

Dyna-Q chooses the pairs for its planning updates uniformly at random. In the maze, early in the second episode, that is almost always wasted: all values but one are zero, and a backup from a zero-valued state to a zero-valued state changes nothing. The useful updates are those *into* states whose values have just changed. After each of them, the predecessors of the updated state become useful in turn. Working backward from changes in this way is **backward focusing**. The order of the updates matters a great deal. On a chain of four states ending in a reward of $1$, a single sweep of exact backups ($\alpha = 1$) in backward order computes every value, while the same sweep in forward order learns only the last one.

{{< marginnote >}}One exact backup of state $s$ on a four-state chain: $V(s) \leftarrow \gamma V(s+1)$, except for the last state, whose backup $V(4) \leftarrow 1$ collects the reward.{{< /marginnote >}}

```js
const chainBackup = await show`Function[{v, s}, ReplacePart[v, s -> If[s == 4, 1, \[Gamma] v[[s + 1]]]]]`
```

$$
\operatorname{backup} = \{v,s\}\mapsto \text{ReplacePart}[v,s\to \text{If}[s=4,1,\gamma  v[[s+1]]]]
$$

{{< marginnote >}}One sweep of these backups from all-zero values, first in the order $4, 3, 2, 1$, then in the order $1, 2, 3, 4$.{{< /marginnote >}}

```js
const sweepOrders = await show`{Fold[${chainBackup}, {0, 0, 0, 0}, {4, 3, 2, 1}], Fold[${chainBackup}, {0, 0, 0, 0}, {1, 2, 3, 4}]}`
```

$$
\bigl(V_{\text{backward}},\; V_{\text{forward}}\bigr) = \left(
\begin{array}{cccc}
 \gamma ^3 & \gamma ^2 & \gamma  & 1 \\
 0 & 0 & 0 & 1 \\
\end{array}
\right)
$$

Uniform random selection among $N$ pairs needs on average $N$ draws for each useful update along a chain of length $L$, that is $LN$ updates in all, against $L$ in the right order. **Prioritized sweeping**{{< index "prioritized sweeping" >}} finds a good order automatically.{{< cite "moore1993,peng1993" >}} It keeps a priority queue of pairs whose value would change by more than a threshold $\theta$ if updated, ranked by the size of that change. It always updates the top pair and then re-examines that pair's predecessors.

{{< thm kind="algorithm" note="Prioritized Sweeping, Deterministic Environment" label="alg:plan-prioritized" >}}
**Parameters:** $\alpha \in (0, 1]$, threshold $\theta > 0$, $n$ planning updates per step. **Initialization:** $Q(s, a)$ and $\mathit{Model}(s, a)$ for all $s, a$; $\mathit{PQueue}$ empty.

Repeat forever:

1. $S \leftarrow$ current nonterminal state; $A \leftarrow$ policy$(S, Q)$; take $A$, observe $R, S'$.
2. $\mathit{Model}(S, A) \leftarrow (R, S')$.
3. $P \leftarrow \lvert R + \gamma\max_aQ(S', a) - Q(S, A)\rvert$; if $P > \theta$, insert $(S, A)$ into $\mathit{PQueue}$ with priority $P$.
4. Repeat $n$ times while $\mathit{PQueue}$ is not empty:
   - $(S, A) \leftarrow$ the pair of highest priority, removed from the queue; $(R, S') \leftarrow \mathit{Model}(S, A)$;
   - $Q(S, A) \leftarrow Q(S, A) + \alpha\bigl[R + \gamma\max_aQ(S', a) - Q(S, A)\bigr]$;
   - for every $(\bar S, \bar A)$ predicted to lead to $S$, with predicted reward $\bar R$: $P \leftarrow \lvert\bar R + \gamma\max_aQ(S, a) - Q(\bar S, \bar A)\rvert$; if $P > \theta$, insert $(\bar S, \bar A)$ with priority $P$ (keeping only the higher priority if it is already queued).
{{< /thm >}}

On mazes like the one above, prioritized sweeping finds optimal solutions with 5 to 10 times fewer updates than Dyna-Q, and the advantage grows with the size of the grid.{{< cite "peng1993" >}} Moore and Atkeson used it to steer a rod through obstacles in a space of $14{,}400$ states, a problem too large for unfocused planning.{{< cite "moore1993" >}} In stochastic environments the model keeps transition counts, and the natural update becomes an *expected* update over all successors. This exposes a weakness. An expected update spends as much computation on rare successors as on likely ones. The next section shows that sample updates can be the better buy. **Small backups** take the idea to its limit: an update along a single transition that uses its probability instead of sampling it.{{< cite "vanseijen2013" >}}

## Expected versus Sample Updates {#sec:plan-expected-sample}

The one-step updates of Part I vary along three binary dimensions. They estimate state values or action values. They estimate the values of a given policy or optimal values. And they are **expected updates**{{< index "expected update" >}}, which average over all possible next events, or **sample updates**{{< index "sample update" >}}, which use one sampled event. Seven of the eight combinations are familiar algorithms:

| | expected (needs a distribution model) | sample (one transition) |
|---|---|---|
| $v_\pi$ | policy evaluation | TD(0) |
| $v_*$ | value iteration | — |
| $q_\pi$ | $q$-policy evaluation | Sarsa |
| $q_*$ | $q$-value iteration | Q-learning |

(The sample version of $v_*$ would need the maximum over actions *inside* the expectation over next states, and a single sample cannot provide it.) For $q_*$ and an estimated model $\hat p$, the two updates of a pair $(s, a)$ are

$$
\begin{aligned}
\text{expected:}\quad Q(s, a) &\leftarrow \sum_{s', r}\hat p(s', r \mid s, a)\Bigl[r + \gamma\max_{a'}Q(s', a')\Bigr], \\
\text{sample:}\quad Q(s, a) &\leftarrow Q(s, a) + \alpha\Bigl[R + \gamma\max_{a'}Q(S', a') - Q(s, a)\Bigr],
\end{aligned} \label{eq:plan-updates}
$$

where in the sample update $(R, S') \sim \hat p(\cdot \mid s, a)$.

With a deterministic environment they coincide (for $\alpha = 1$). Otherwise the expected update is exact up to the errors of the successors' values, and the sample update adds sampling error. But the expected update costs about $b$ times as much, where the **branching factor**{{< index "branching factor" >}} $b$ is the number of successors with $\hat p(s' \mid s, a) > 0$. The fair question is therefore not which update is better, but what a fixed amount of computation buys.

Consider the idealized case analyzed by Sutton and Barto. The $b$ successors are equally likely, their values $x_1, \dots, x_b$ are correct, and the target is their mean $\bar x$. Sample updates with $\alpha = 1/t$ make the estimate after $t$ updates equal to the average of $t$ sampled values. Normalize the spread of the successor values so that $\frac{1}{b-1}\sum_i(x_i - \bar x)^2 = 1$.

{{< proposition note="Error of Sample Updates" label="prop:plan-sample-error" >}}
Let $\sigma^2 = \frac{1}{b}\sum_i(x_i - \bar x)^2 = \frac{b-1}{b}$ be the variance of a single sampled successor value. After $t$ sample updates with $\alpha = 1/t$, the root-mean-square error of the estimate is
$$
\begin{aligned}
&\sqrt{\frac{b-1}{b\,t}} && \text{(successors drawn independently)}, \\
&\sqrt{\frac{b-t}{b\,t}} && \text{(drawn without replacement, } t \le b\text{)}.
\end{aligned} \label{eq:plan-sample-error}
$$
{{< /proposition >}}

{{< proof >}}
The estimate is the average $\frac{1}{t}\sum_{j=1}^{t}X_j$ of the sampled values. It is unbiased, because each $X_j$ is uniform over the $x_i$, so its mean squared error is its variance. With independent draws, the variance is $\sigma^2/t = (b-1)/(bt)$. Without replacement, $\operatorname{Var}X_j = \sigma^2$ still holds, but distinct draws are negatively correlated. Writing $S_1 = \sum_ix_i$ and $S_2 = \sum_ix_i^2$,
$$
\operatorname{Cov}(X_j, X_k) = \frac{S_1^2 - S_2}{b(b-1)} - \frac{S_1^2}{b^2} = -\frac{\sigma^2}{b-1}, \qquad j \ne k,
$$
so $\operatorname{Var}\bigl(\frac{1}{t}\sum_jX_j\bigr) = \frac{1}{t^2}\bigl(t\sigma^2 - t(t-1)\frac{\sigma^2}{b-1}\bigr) = \frac{\sigma^2}{t}\cdot\frac{b-t}{b-1}$. This is the finite-population correction. Substituting $\sigma^2 = (b-1)/b$ gives $(b-t)/(bt)$.
{{< /proof >}}

### In Wolfram Language {#sec:plan-wl-sample}

{{< marginnote >}}The variance of one sampled successor value, in terms of the power sums $S_1 = \sum_ix_i$ and $S_2 = \sum_ix_i^2$.{{< /marginnote >}}

```js
const popVar = await show`Subscript[S, 2]/b - (Subscript[S, 1]/b)^2`
```

$$
\sigma^2 = -\frac{S_1^2}{b^2}+\frac{S_2}{b}
$$

{{< marginnote >}}The covariance of two distinct draws without replacement: the mean of $x_ix_j$ over the $b(b-1)$ ordered pairs $i \ne j$, minus the square of the mean.{{< /marginnote >}}

```js
const covWo = await show`(Subscript[S, 1]^2 - Subscript[S, 2])/(b (b - 1)) - (Subscript[S, 1]/b)^2`
```

$$
\operatorname{Cov}(X_j, X_k) = -\frac{S_1^2}{b^2}+\frac{S_1^2-S_2}{(-1+b) b}
$$

{{< marginnote >}}Both divided by $\sigma^2$: the covariance, and the variance of the $t$-sample mean. The second is $1/t$ times the finite-population correction $(b-t)/(b-1)$.{{< /marginnote >}}

```js
const fpc = await show`Simplify[{${covWo}/${popVar}, (t ${popVar} + t (t - 1) ${covWo})/t^2/${popVar}}]`
```

$$
\Bigl(\frac{\operatorname{Cov}(X_j, X_k)}{\sigma^2},\; \frac{\operatorname{Var}\bigl(\frac{1}{t}\sum_jX_j\bigr)}{\sigma^2}\Bigr)_{\text{without replacement}} = \left\{\frac{1}{1-b},\frac{b-t}{(-1+b) t}\right\}
$$

{{< marginnote >}}A brute-force check for $b = 4$, $t = 2$, with symbolic successor values.{{< /marginnote >}}

```js
const succVals = await show`Array[Subscript[x, #] &, 4]`
```

$$
\mathbf{x} = \left\{x_1,x_2,x_3,x_4\right\}
$$

{{< marginnote >}}The unnormalized sample variance $S^2 = \frac{1}{b-1}\sum_i(x_i - \bar x)^2$ of a list of values.{{< /marginnote >}}

```js
const sampleVar = await show`Function[x, Sum[(x[[i]] - Mean[x])^2, {i, Length[x]}]/(Length[x] - 1)]`
```

$$
S^2 = x\mapsto \frac{\sum _i^{\text{Length}[x]} (x[[i]]-\text{Mean}[x])^2}{\text{Length}[x]-1}
$$

{{< marginnote >}}The squared error of the estimate that averages the values at the sampled indices.{{< /marginnote >}}

```js
const sqErr = await show`Function[{x, idx}, (Mean[x[[idx]]] - Mean[x])^2]`
```

$$
\operatorname{err}^2 = \{x,\text{idx}\}\mapsto (\text{Mean}[x[[\text{idx}]]]-\text{Mean}[x])^2
$$

{{< marginnote >}}The squared error averaged over all $16$ ordered pairs of indices drawn with replacement and over all $12$ drawn without, minus $S^2\frac{b-1}{bt}$ and $S^2\frac{b-t}{bt}$.{{< /marginnote >}}

```js
const enumCheck = await show`Simplify[{Mean[Map[Function[i, ${sqErr}[${succVals}, i]], Tuples[Range[4], 2]]] - ${sampleVar}[${succVals}] (4 - 1)/(4*2), Mean[Map[Function[i, ${sqErr}[${succVals}, i]], Permutations[Range[4], {2}]]] - ${sampleVar}[${succVals}] (4 - 2)/(4*2)}]`
```

$$
\Bigl(\overline{\text{err}^2}_{\text{with}} - S^2\tfrac{b-1}{bt},\; \overline{\text{err}^2}_{\text{without}} - S^2\tfrac{b-t}{bt}\Bigr)_{b=4,\,t=2} = \{0,0\}
$$

{{< xref "fig:plan-expected-vs-sample" "full" >}} draws {{< eqref "eq:plan-sample-error" >}} against computation, measured in units of one expected update, so that $t$ sample updates cost $t/b$. The expected update does nothing useful until it has finished, and then it is exact. The sample updates are useful at once. For large $b$, a small fraction of the cost of one expected update already removes most of the error. For $b = 100$, ten samples ($t/b = 0.1$) leave an RMS error of about $0.31$. The without-replacement curve makes the comparison fair at the end as well: it reaches zero exactly when it has seen every successor, at the cost of one expected update.

{{< fig src="images/reinforcement-learning/plan-expected-vs-sample.svg" label="fig:plan-expected-vs-sample" alt="RMS error against computation measured in expected-update units from 0 to 2: the expected update is a black step from 1 to 0 at 1; sample-update curves for branching factors 2, 10, 100 and 1000 drop steeply, more steeply for larger b; a dashed blue curve for b equal to 100 without replacement reaches zero at 1" short="Expected versus sample updates" >}}Error of the estimate of one state–action value against computation, from {{< eqref "eq:plan-sample-error" >}}. Gray curves: sample updates with independently drawn successors, $\sqrt{(b-1)/(bt)}$, for $b = 2, 10, 100, 1000$ (darker for smaller $b$). Black: the expected update, exact once its $b$ successor evaluations are done. Dashed blue: $b = 100$ with successors drawn without replacement, $\sqrt{(b-t)/(bt)}$, which also reaches zero after $b$ evaluations. Sutton and Barto drew the gray curves; the without-replacement curve is added here.{{< /fig >}}

In a real problem the advantage of sampling is probably larger. The successor values are themselves estimates being improved, and cheap sample updates make them accurate sooner, so everything backed up from them improves too. For large stochastic branching factors and more states than can be solved exactly, sample updates are likely to win ({{< xref "ex:plan-skewed" "full" >}} looks at non-uniform successors).

## Trajectory Sampling {#sec:plan-trajectory}

Which states should planning update? Dynamic programming sweeps the whole state space, giving every state equal time. In a large problem most states are irrelevant, reached only under bad policies or with negligible probability, and a single sweep may not even be affordable. The alternative is to sample states from a distribution. Uniform sampling has the same defect as a sweep. The **on-policy distribution**{{< index "on-policy distribution" >}} $\mu$, the distribution of states visited while following the current policy, focuses on the states that matter now, and it is easy to sample from: simulate trajectories with the model and the current policy, and update the states along the way. This is **trajectory sampling**{{< index "trajectory sampling" >}}. It is hard to think of another efficient way to sample from $\mu$, which is rarely known explicitly and changes with every change of policy.

Is it a good distribution? Sutton and Barto test it on random tasks with expected updates in both conditions: two actions per state, $b$ equally likely successors, and a $0.1$ chance of terminating on every transition. On-policy focusing makes planning much faster at first and somewhat slower in the long run. The early gain is larger and lasts longer when $b$ is small and the state space is large. For $10{,}000$ states and $b = 1$ the advantage is large and long-lasting. The explanation is natural. Early on, the states near the start matter most, and on-policy sampling concentrates on them. Later those states are already correct, and updating them again is wasted, while a sweep still does useful work elsewhere. For large problems in which the policy visits a small part of the space, on-policy focusing is a large win. In Part II it gains a further, decisive advantage: with function approximation, it is the distribution under which semi-gradient methods are stable ({{< xref "ch:vfa" "full" >}}).

## Real-time Dynamic Programming {#sec:plan-rtdp}

**Real-time dynamic programming**{{< index "real-time dynamic programming" >}} (RTDP) is value iteration with on-policy trajectory sampling. It follows real or simulated trajectories, always acting greedily with respect to the current values, and applies the expected value-iteration update to the states it visits:

$$
V(S_t) \leftarrow \max_a\sum_{s', r}p(s', r \mid S_t, a)\bigl[r + \gamma V(s')\bigr]. \label{eq:plan-rtdp}
$$

It is an asynchronous DP algorithm ({{< xref "sec:dp-gpi" "full" >}}): states are updated in the order in which trajectories visit them, using whatever values their successors happen to have. For prediction, a fixed policy never reaches some states from the start states, and those states can be ignored. For control, we need an optimal **partial policy**, optimal on the **relevant states**, those reachable from some start state under some optimal policy. In general, finding one still requires visiting every state–action pair infinitely often, for example with exploring starts. RTDP's interesting property is that in a natural class of problems it does not.

{{< theorem note="Barto, Bradtke and Singh, 1995" label="thm:plan-rtdp" >}}
Consider an undiscounted episodic task with absorbing goal states that yield zero reward. Suppose that (1) every goal state has initial value $0$; (2) there is a policy that reaches a goal with probability one from every start state; (3) every reward on transitions from non-goal states is strictly negative; and (4) every initial value is at least its optimal value, $V_0(s) \ge v_*(s)$ (for instance $V_0 \equiv 0$). If each episode starts in a random start state and RTDP acts greedily (breaking ties randomly), then with probability one it converges to a policy that is optimal on all relevant states, without necessarily visiting the other states infinitely often, or even at all.
{{< /theorem >}}

{{< proof >}}
We sketch the argument of Barto, Bradtke and Singh, who combine asynchronous DP with Korf's analysis of learning real-time A*.{{< cite "barto1995,korf1990" >}} The Bellman optimality operator is monotone, so $V \ge v_*$ implies that the updated value is at least $v_*(s)$. Optimism is therefore preserved forever. An optimistic greedy agent is drawn toward states it overvalues, and each visit lowers the overvalued estimate toward the truth. Strictly negative rewards rule out trajectories that never reach a goal, because an endless one would drive the values on it to $-\infty$, below $v_*$. Hence the states visited infinitely often form a set closed under the greedy policy, on which the values converge to a fixed point of the optimality equation. With optimism, these values must be $v_*$, and the greedy actions are optimal there. States outside this set may keep their optimistic initial values. They are never worth visiting, because the true values reachable through them are no better.
{{< /proof >}}

Sutton and Barto illustrate this on a racetrack with $9{,}115$ reachable states, only $599$ of them relevant. Sweep-based value iteration needed about $250{,}000$ updates to converge, while RTDP reached equally good policies with about half as many. It updated about $80\%$ of the states at most ten times and about $3\%$ of them never. A second advantage is that RTDP's policy is greedy with respect to the current values at all times. It improves while values are still converging, whereas value iteration gives no sign that its greedy policy became optimal long before the values settled.

## Planning at Decision Time {#sec:plan-decision-time}

So far planning has been **background planning**{{< index "background planning" >}}: it improves a table (or later a function) that is consulted when an action is needed, and it is not focused on the current state. The alternative is **decision-time planning**{{< index "decision-time planning" >}}. After each new state $S_t$, planning starts from $S_t$, ends with the choice of $A_t$, and its results are usually discarded. The pipeline from simulated experience to values to policy is the same, but the values are specific to the present state and its choices. Decision-time planning suits problems with time to think, such as a board game with seconds or minutes per move, and visits to the same state are rare. When actions must be chosen with low latency, background planning is better. The two combine naturally: plan around the current state, and keep what was learned in case the state returns.

### Heuristic Search {#sec:plan-heuristic}

Classical AI planning is **heuristic search**{{< index "heuristic search" >}}. From the current state, build a tree of possible continuations, evaluate the leaves with an approximate value function, and back the values up to the root with max-backups, the expected updates for $v_*$ and $q_*$. Then choose the best action at the root and throw the tree away. A greedy policy is the depth-one case: comparing $r + \gamma V(s')$ over actions is a one-step search. Searching deeper helps when the model is good and the value function is not. The error-reduction property of {{< xref "thm:nstep-error-reduction" "full" >}} has a control analog: $k$ steps of max-backups shrink the error of the leaf values by $\gamma^k$, and a search to the end of the episode needs no value function at all. How much does an error in the leaf values cost?

{{< theorem note="Loss of a Greedy Policy" label="thm:plan-greedy-loss" >}}
If $\max_s\lvert V(s) - v_*(s)\rvert \le \epsilon$ and $\pi$ is greedy with respect to $V$ (using the true model), then $v_*(s) - v_\pi(s) \le 2\gamma\epsilon/(1-\gamma)$ for all $s$.
{{< /theorem >}}

{{< proof >}}
Write $T_*$ for the Bellman optimality operator and $T_\pi$ for the Bellman operator of $\pi$. Both are $\gamma$-contractions in the max norm, and greediness means $T_\pi V = T_*V$. Then
$$
\begin{aligned}
\lVert v_* - v_\pi\rVert &\le \lVert T_*v_* - T_*V\rVert + \lVert T_\pi V - T_\pi v_*\rVert + \lVert T_\pi v_* - T_\pi v_\pi\rVert \\
&\le 2\gamma\epsilon + \gamma\lVert v_* - v_\pi\rVert,
\end{aligned}
$$
and solving for $\lVert v_* - v_\pi\rVert$ gives the bound.
{{< /proof >}}

This is Singh and Yee's bound.{{< cite "singh1994" >}} {{< xref "ex:plan-lookahead" "full" >}} shows that depth-$k$ lookahead multiplies it by $\gamma^{k-1}$. In practice, much of heuristic search's power has another source: **focus**. The search tree concentrates computation and memory on the states that can follow the current one, where accuracy matters most. TD-Gammon's selective search a few moves ahead made its play markedly better, at the price of slower moves.{{< sidenote >}}Searching deeper does not always help: Pearl's 1984 book on heuristics discusses on game trees "pathological" games in which deeper minimax search gives worse decisions. Such cases are rare in practice.{{< /sidenote >}} A tree search can even be run as a sequence of one-step backups ordered from the leaves to the root. The improvement then comes from where the updates are focused, not from any multi-step update.

### Rollout Algorithms {#sec:plan-rollout}

A **rollout algorithm**{{< index "rollout algorithm" >}} is decision-time Monte Carlo control.{{< cite "tesauro1997" >}} From the current state $s$, for each action $a$, simulate many trajectories that start with $a$ and then follow a fixed **rollout policy** $\pi$, and average their returns to estimate $q_\pi(s, a)$. Take the action with the highest estimate, and repeat from the next state. The name comes from backgammon, where a position is evaluated by "rolling out" the dice many times to the end of the game.

{{< thm kind="algorithm" note="Rollout Algorithm" label="alg:plan-rollout" >}}
**Input:** a sample model, a rollout policy $\pi$, a simulation budget. At each real state $s$:

1. For each $a \in \mathcal{A}(s)$: run $m$ simulated episodes from $s$ that take $a$ first and then follow $\pi$, possibly truncated and completed with a stored value estimate. Let $\hat q(s, a)$ be the average return.
2. Take $A = \arg\max_a\hat q(s, a)$, and discard the estimates.
{{< /thm >}}

What does this achieve? By the policy improvement theorem ({{< xref "thm:dp-policy-improvement" "full" >}}), the policy that plays $\arg\max_aq_\pi(s, a)$ at the current state and $\pi$ afterwards is at least as good as $\pi$. The rollout policy, which does this at *every* state it meets, is therefore an improvement on $\pi$, one step of policy iteration carried out only where it is needed. The aim of a rollout algorithm is to beat its rollout policy, not to be optimal. A matrix identity makes the improvement quantitative. For any two deterministic policies,

$$
v_{\pi'} - v_\pi = (\mathbf{I} - \gamma\mathbf{P}_{\pi'})^{-1}\bigl[q_\pi(\cdot, \pi'(\cdot)) - v_\pi\bigr], \label{eq:plan-perf-diff}
$$

and $(\mathbf{I} - \gamma\mathbf{P}_{\pi'})^{-1} = \sum_k\gamma^k\mathbf{P}_{\pi'}^k$ has nonnegative entries. If the advantages $q_\pi(s, \pi'(s)) - v_\pi(s)$ are nonnegative, so is the gain in value. We check the identity on a general two-state, two-action MDP, in which $\pi$ plays action $1$ everywhere and $\pi'$ switches state $1$ to action $2$.

{{< marginnote >}}Rewards $r_{s,a}$ and probabilities $p_{s,a}$ of moving to state $1$ are free symbols. Under $\pi$, which plays action $1$ in both states, row $s$ of the transition matrix is $(p_{s,1}, 1 - p_{s,1})$.{{< /marginnote >}}

```js
const rollP = await show`{{Subscript[p, 1, 1], 1 - Subscript[p, 1, 1]}, {Subscript[p, 2, 1], 1 - Subscript[p, 2, 1]}}`
```

$$
\mathbf{P}_\pi = \left(
\begin{array}{cc}
 p_{1,1} & 1-p_{1,1} \\
 p_{2,1} & 1-p_{2,1} \\
\end{array}
\right)
$$

{{< marginnote >}}Under $\pi'$ only the first row changes, to the probabilities of action $2$.{{< /marginnote >}}

```js
const rollPNew = await show`{{Subscript[p, 1, 2], 1 - Subscript[p, 1, 2]}, {Subscript[p, 2, 1], 1 - Subscript[p, 2, 1]}}`
```

$$
\mathbf{P}_{\pi'} = \left(
\begin{array}{cc}
 p_{1,2} & 1-p_{1,2} \\
 p_{2,1} & 1-p_{2,1} \\
\end{array}
\right)
$$

{{< marginnote >}}The value $(\mathbf{I} - \gamma\mathbf{P})^{-1}\mathbf{r}$ of a policy with transition matrix $\mathbf{P}$ and reward vector $\mathbf{r}$.{{< /marginnote >}}

```js
const vOfPol = await show`Function[{P, r}, Inverse[IdentityMatrix[2] - \[Gamma] P] . r]`
```

$$
v = \{P,r\}\mapsto (\text{IdentityMatrix}[2]-\gamma  P)^{-1}.r
$$

{{< marginnote >}}The value of $\pi$, one state per row.{{< /marginnote >}}

```js
await show`Column[Simplify[${vOfPol}[${rollP}, {Subscript[r, 1, 1], Subscript[r, 2, 1]}]]]`
```

$$
v_\pi = \left(
\begin{array}{l}
 \frac{\left(1-\gamma +\gamma  p_{2,1}\right) r_{1,1}-\gamma  \left(-1+p_{1,1}\right) r_{2,1}}{(-1+\gamma ) \left(-1+\gamma  p_{1,1}-\gamma  p_{2,1}\right)} \\
 \frac{\gamma  p_{2,1} r_{1,1}+\left(1-\gamma  p_{1,1}\right) r_{2,1}}{(-1+\gamma ) \left(-1+\gamma  p_{1,1}-\gamma  p_{2,1}\right)} \\
\end{array}
\right)
$$

{{< marginnote >}}The advantage $q_\pi(1, a) - v_\pi(1)$ of taking, in state $1$, an action with reward $r$ and probability $p$ of staying, and then following $\pi$, whose values are $v$.{{< /marginnote >}}

```js
const advRoll = await show`Function[{v, r, p}, r + \[Gamma] {p, 1 - p} . v - v[[1]]]`
```

$$
\operatorname{adv} = \{v,r,p\}\mapsto r+\gamma  \{p,1-p\}.v-v[[1]]
$$

{{< marginnote >}}$v_{\pi'} - v_\pi$ minus the right-hand side of {{< eqref "eq:plan-perf-diff" >}}, whose advantage vector is $(q_\pi(1, 2) - v_\pi(1), 0)$.{{< /marginnote >}}

```js
const perfDiff = await show`Simplify[${vOfPol}[${rollPNew}, {Subscript[r, 1, 2], Subscript[r, 2, 1]}] - ${vOfPol}[${rollP}, {Subscript[r, 1, 1], Subscript[r, 2, 1]}] - Inverse[IdentityMatrix[2] - \[Gamma] ${rollPNew}] . {${advRoll}[${vOfPol}[${rollP}, {Subscript[r, 1, 1], Subscript[r, 2, 1]}], Subscript[r, 1, 2], Subscript[p, 1, 2]], 0}]`
```

$$
v_{\pi'} - v_\pi - (\mathbf{I} - \gamma\mathbf{P}_{\pi'})^{-1}\bigl[q_\pi(\cdot, \pi'(\cdot)) - v_\pi\bigr] = \{0,0\}
$$

Better rollout policies and more simulations give better decisions but cost more time, and decisions are usually on a deadline. The trials are independent, so they parallelize trivially. Trajectories can be truncated and completed with a stored evaluation, which brings back the $n$-step returns of {{< xref "ch:nstep" "full" >}}. And candidate actions that are clearly worse can be pruned early.

## Monte Carlo Tree Search {#sec:plan-mcts}

**Monte Carlo Tree Search**{{< index "Monte Carlo Tree Search" >}} (MCTS) is a rollout algorithm with a memory.{{< cite "coulom2006,kocsis2006" >}} It keeps value estimates for a tree of state–action pairs rooted at the current state and grows the tree toward the trajectories that have done well, so that later simulations go where earlier ones found reward. MCTS raised computer Go from weak amateur level in 2005 to strong amateur level (6 dan or more) by 2015. Inside the tree, actions are chosen by a **tree policy** that balances exploration and exploitation using the stored statistics. Beyond the tree, a cheap rollout policy finishes the simulation. Each iteration has four steps:

1. **Selection.** From the root, follow the tree policy down to a leaf of the tree.
2. **Expansion.** On some iterations, add one or more children of that leaf, reached by untried actions.
3. **Simulation.** From the leaf (or a new child), simulate to the end of the episode with the rollout policy.
4. **Backup.** Use the return to update the statistics of the edges traversed in the tree. Nothing is stored for the part of the trajectory beyond the tree.

When time runs out, the agent acts, usually with the most visited root action, which is more robust than the one with the highest mean. The subtree below the chosen action can be kept for the next search. The classic tree policy is **UCT**{{< index "UCT" >}} (Upper Confidence bounds applied to Trees), which runs the UCB rule of {{< xref "ch:bandits" "full" >}} at every node.{{< cite "kocsis2006,auer2002" >}} With $N(s)$ visits of node $s$, $N(s, a)$ of edge $(s, a)$, and $Q(s, a)$ the mean return through that edge,

$$
A = \arg\max_a\Bigl[Q(s, a) + c\sqrt{\frac{\ln N(s)}{N(s, a)}}\Bigr], \label{eq:plan-uct}
$$

with untried actions chosen first. With returns in $[0, 1]$, the constant $c = \sqrt2$ gives the UCB1 index of Auer, Cesa-Bianchi and Fischer.

{{< thm kind="algorithm" note="Monte Carlo Tree Search with UCT" label="alg:plan-mcts" >}}
**Input:** the current state $s_0$, a sample model, a rollout policy, exploration constant $c$, a time budget. **Initialization:** a tree with root $s_0$; for every edge, $N(s, a) = 0$ and $W(s, a) = 0$, and $Q = W/N$.

While time remains:

1. **Selection:** $s \leftarrow s_0$; while $s$ is in the tree, nonterminal and has no untried action, choose $a$ by {{< eqref "eq:plan-uct" >}}, sample $(r, s')$ from the model, record the edge and reward, and set $s \leftarrow s'$.
2. **Expansion:** if $s$ is nonterminal and has an untried action $a$, add the edge $(s, a)$, sample $(r, s')$, record them, and add $s'$ to the tree.
3. **Simulation:** from the last state, follow the rollout policy to termination, collecting rewards.
4. **Backup:** for each recorded edge $(s, a)$, from the deepest up, let $G$ be the return from that edge onward; set $N(s, a) \leftarrow N(s, a) + 1$, $W(s, a) \leftarrow W(s, a) + G$, $N(s) \leftarrow N(s) + 1$.

Act with $\arg\max_aN(s_0, a)$.
{{< /thm >}}

Why the logarithm and the square root? Hoeffding's inequality bounds the chance that a mean of $n_a$ returns in $[0, 1]$ overshoots its expectation by $\epsilon$ by $e^{-2n_a\epsilon^2}$.{{< cite "hoeffding1963" >}} With $\epsilon$ equal to the exploration bonus, this failure probability is a power of the visit count $n$ of the node. And an edge whose value is $\Delta$ below the best stops being selected once its bonus falls below $\Delta$, which happens after logarithmically many visits.

{{< marginnote >}}With bonus $\epsilon = c\sqrt{\ln n/n_a}$, Hoeffding's bound $e^{-2n_a\epsilon^2}$ becomes $n^{-2c^2}$, which is $n^{-4}$ for UCB1's $c = \sqrt2$. Solving $\Delta^2n_a = c^2\ln n$ gives the number of visits after which a $\Delta$-suboptimal edge stops being chosen.{{< /marginnote >}}

```js
const uctFacts = await show`{Simplify[Exp[-2 Subscript[n, a] (c Sqrt[Log[n]/Subscript[n, a]])^2], Subscript[n, a] > 0], Subscript[n, a] /. First[Solve[\[CapitalDelta]^2 Subscript[n, a] == c^2 Log[n], Subscript[n, a]]]}`
```

$$
\Bigl(e^{-2n_a\epsilon^2}\big|_{\epsilon = c\sqrt{\ln n/n_a}},\; n_a\big|_{\Delta = c\sqrt{\ln n/n_a}}\Bigr) = \left\{n^{-2 c^2},\frac{c^2 \log (n)}{\Delta ^2}\right\}
$$

Suboptimal edges thus receive $O(\ln n)$ of the $n$ simulations, and the most visited root action is, in the long run, the best one. Kocsis and Szepesvári proved that UCT's probability of choosing a wrong action at the root goes to zero at a polynomial rate.{{< cite "kocsis2006" >}} Their analysis has to cope with a difficulty that plain bandits do not have: the returns seen by a node drift as the subtree below it improves.

Seen this way, MCTS combines most of Part I's ideas. It is Monte Carlo control on simulated trajectories from the root, so it is a rollout algorithm and inherits policy improvement. It stores the action values of the first part of the trajectories in a lookup table that grows where returns have been high, so it never needs a global value function. It updates those values with sample updates, chooses actions in the tree with a bandit rule, and focuses all its computation on the current decision.

## Part I in Retrospect: Dimensions of Methods {#sec:plan-dimensions}

Every method in Part I estimates value functions, backs values up along actual or possible trajectories, and follows generalized policy iteration ({{< xref "sec:dp-gpi" "full" >}}). They differ along a few dimensions. The two most important concern the update itself. Its **width** ranges from sample updates (one trajectory) to expected updates (all branches). Its **depth** ranges from one-step bootstrapping to full returns. TD learning (narrow, shallow), dynamic programming (wide, shallow) and Monte Carlo (narrow, deep) occupy three corners of this square. Exhaustive search (wide, deep) occupies the fourth. $n$-step methods fill the narrow edge, heuristic search the wide one, and tree backup and $Q(\sigma)$ the interior. Further dimensions are: on- or off-policy; episodic or continuing, discounted or not; state, action or afterstate values; how actions are chosen and how exploration is ensured; synchronous or asynchronous updates; real or simulated experience; which states to update, when to update them (in the background or at decision time), and how long to keep the results. The most important dimension missing from Part I is function approximation, which Part II adds.

## Beyond the Book: Learned Models and Search {#sec:plan-beyond}

Sutton and Barto end with MCTS and with AlphaGo, which combined MCTS with learned value and policy networks ({{< xref "sec:app-go" "full" >}}). The years after the book went to press closed the loop of this chapter: search was used to *train* the networks that guide it, the model itself became learned, and search learned to work with tiny budgets.

### AlphaGo Zero and AlphaZero: Search as Policy Improvement {#sec:plan-alphazero}

AlphaGo Zero learned Go from self-play alone, without human games.{{< cite "silver2017" >}}{{< sidenote >}}**Beyond Sutton and Barto (2018).** AlphaGo Zero (Silver et al., *Nature*, 2017) and AlphaZero (Silver et al., *Science*, 2018; preprint 2017), which applied the same algorithm to chess and shogi, appeared too late for the book's main text. The selection rule is a variant of Rosin's PUCB (2011).{{< /sidenote >}} A single network $f_{\boldsymbol\theta}(s) = (\mathbf{p}, v)$ outputs move probabilities and a value. MCTS uses no rollouts. A leaf is evaluated by $v$, and the tree policy is the **PUCT**{{< index "PUCT" >}} rule

$$
a = \arg\max_a\Bigl[Q(s, a) + c_{\text{puct}}\,P(s, a)\,\frac{\sqrt{\sum_bN(s, b)}}{1 + N(s, a)}\Bigr], \label{eq:plan-puct}
$$

where the prior $P(s, a)$ from the network replaces UCT's uniform optimism. The visit counts at the root define an improved policy $\boldsymbol\pi \propto N(s_0, \cdot)^{1/\tau}$, and the network is trained to match it and to predict the game outcome $z$:

$$
\ell = (z - v)^2 - \boldsymbol\pi^\top\log\mathbf{p} + c\lVert\boldsymbol\theta\rVert^2 .
$$

This is generalized policy iteration in which MCTS is the policy-improvement operator: the search policy is better than the raw network policy, and the network is regressed onto it. Search makes the network better, and the network makes the next search better.{{< cite "silver2018,rosin2011" >}}

### MuZero: Planning with a Learned Model {#sec:plan-muzero}

AlphaZero needs the rules of the game as its model. MuZero learns one, but not a model of observations.{{< cite "schrittwieser2020" >}}{{< sidenote >}}**Beyond Sutton and Barto (2018).** MuZero (Schrittwieser et al., *Nature*, 2020; arXiv 2019) matched AlphaZero in Go, chess and shogi without being given the rules, and set a new state of the art on Atari.{{< /sidenote >}} It has three functions: a *representation* $s^0 = h_{\boldsymbol\theta}(o_1, \dots, o_t)$, a deterministic *dynamics* function $(r^k, s^k) = g_{\boldsymbol\theta}(s^{k-1}, a^k)$, and a *prediction* function $(\mathbf{p}^k, v^k) = f_{\boldsymbol\theta}(s^k)$. Unrolled for $K = 5$ steps along the actions actually taken, the model is trained to predict only what planning needs: rewards, values ($n$-step bootstrapped targets, as in {{< eqref "eq:nstep-return" >}}) and the search policies. The hidden state need not resemble the environment's state at all. It is a model in exactly the sense of {{< xref "sec:plan-models" "full" >}}, something that predicts the consequences of actions, but a *value-equivalent* one. MCTS runs inside the learned model, with the pUCT rule $Q + P\frac{\sqrt{\sum_bN}}{1 + N}\bigl(c_1 + \log\frac{\sum_bN + c_2 + 1}{c_2}\bigr)$ ($c_1 = 1.25$, $c_2 = 19652$) and values normalized to $[0, 1]$ over the tree.

### Gumbel AlphaZero and MuZero: Policy Improvement with Few Simulations {#sec:plan-gumbel}

Visit-count targets are a poor policy improvement when the budget is small: with $2$ simulations at the root, most actions are never visited, and AlphaZero's targets need not improve on the prior. Danihelka, Guez, Schrittwieser and Silver replaced the root of the search by a procedure with a guarantee.{{< cite "danihelka2022" >}}{{< sidenote >}}**Beyond Sutton and Barto (2018).** Gumbel AlphaZero and Gumbel MuZero (Danihelka et al., ICLR 2022) learn reliably with as few as $2$ simulations on $9 \times 9$ Go, a budget at which the original MuZero fails to learn.{{< /sidenote >}} It rests on the **Gumbel-max trick**: if $g(a)$ are independent standard Gumbel variables, $\arg\max_a[g(a) + \text{logits}(a)]$ is distributed as $\operatorname{softmax}(\text{logits})$. Taking the top $m$ actions of $g + \text{logits}$ samples $m$ actions *without replacement*. Sequential Halving then shares the simulations among them, and the action played is $\arg\max_a[g(a) + \text{logits}(a) + \sigma(\hat q(a))]$ with an increasing transformation $\sigma$. Because the same $g$ is used, the expected $q$ of the chosen action is at least that of the prior policy when the $q$ estimates are correct. The training target becomes $\boldsymbol\pi' = \operatorname{softmax}(\text{logits} + \sigma(\text{completed } Q))$, where unvisited actions are given a value estimate, and $\sigma(\hat q) = (c_{\text{visit}} + \max_bN(b))\,c_{\text{scale}}\,\hat q$. The trick itself is a one-line check for two actions.

{{< marginnote >}}With $X, Y$ independent standard Gumbel (maximum) variables, in Wolfram's `ExtremeValueDistribution[0, 1]`, the probability that $X + a$ beats $Y + b$ is the softmax probability of the first logit.{{< /marginnote >}}

```js
const gumbelMax = await show`Probability[x + a > y + b, {x \[Distributed] ExtremeValueDistribution[0, 1], y \[Distributed] ExtremeValueDistribution[0, 1]}]`
```

$$
\Pr\{X + a > Y + b\} = \frac{e^a}{e^a+e^b}
$$

### Dyna Revisited: Dreamer and MBPO {#sec:plan-dreamer}

Background planning with a learned model, which is the Dyna idea, has also grown up. Two questions matter: what to model, and how far to trust it. **Dreamer**{{< index "Dreamer" >}} learns a latent world model from pixels and trains an actor and a critic purely on trajectories *imagined* in latent space, $H = 15$ steps long, starting from states of replayed real sequences.{{< cite "hafner2020" >}} The critic regresses on $\lambda$-returns ({{< xref "ch:traces" "full" >}}) computed from imagined rewards and values. The first Dreamer trained the actor by backpropagating value gradients through the learned dynamics. DreamerV3 uses a single fixed set of hyperparameters for more than $150$ tasks, made possible by robustness devices such as the $\operatorname{symlog}(x) = \operatorname{sign}(x)\ln(\lvert x\rvert + 1)$ squashing of targets. It was the first algorithm to collect diamonds in Minecraft from scratch, without human data or curricula.{{< cite "hafner2023,hafner2025" >}}{{< sidenote >}}**Beyond Sutton and Barto (2018).** Dreamer (Hafner, Lillicrap, Ba and Norouzi, ICLR 2020) and DreamerV3 (Hafner, Pasukonis, Ba and Lillicrap, arXiv 2023; *Nature* 2025, under the title "Mastering diverse control tasks through world models") are Dyna-style agents whose model is a learned latent dynamics network.{{< /sidenote >}}

**Model-based policy optimization**{{< index "model-based policy optimization" >}} (MBPO) answers the trust question.{{< cite "janner2019" >}}{{< sidenote >}}**Beyond Sutton and Barto (2018).** MBPO (Janner, Fu, Zhang and Levine, NeurIPS 2019) bounds the true return of a policy trained in a model by its model return minus terms that grow with the model error, the policy shift, and the rollout length.{{< /sidenote >}} Model errors compound along long simulated trajectories, so MBPO generates only short **branched rollouts** of $k$ steps from states sampled from real experience, and trains a model-free learner on the mixture. Its analysis bounds the true return by the model return minus a penalty that grows linearly with $k$ times the model error. Dyna-Q's planning updates are the case $k = 1$. MBPO shows that a few more steps pay when the model is accurate, and that long imagined trajectories rarely do.

All of these agents replace tables by neural networks. That is the step Part II takes, starting with the prediction problem in {{< xref "ch:vfa" "full" >}}.

## Exercises {#sec:plan-exercises}

{{< thm kind="exercise" label="ex:plan-skewed" >}}
The analysis of {{< xref "prop:plan-sample-error" "full" >}} assumed that the $b$ successors were equally likely. Suppose instead that they have probabilities $p_1, \dots, p_b$, and that their values are independent draws with mean $\mu$ and variance $\sigma^2$. Show that the expected variance of one sampled successor value, $\mathbb{E}\bigl[\sum_ip_i(x_i - \sum_jp_jx_j)^2\bigr]$, equals $\sigma^2\bigl(1 - \sum_ip_i^2\bigr)$. Does a skewed distribution strengthen or weaken the case for sample updates?
{{< /thm >}}

{{< details summary="Solution" >}}
Expanding the square, with $\mathbb{E}[x_ix_j] = \mu^2 + \sigma^2\mathbf{1}(i = j)$, gives $\sigma^2\bigl(1 - 2\sum_ip_i^2 + \sum_ip_i^2\bigr) = \sigma^2(1 - \sum_ip_i^2)$. For $b = 3$ with normal values:

{{< marginnote >}}The expectation $D = \mathbb{E}\bigl[\sum_ip_i(x_i - \sum_jp_jx_j)^2\bigr]$ computed exactly for three normal successor values, with $p_3 = 1 - p_1 - p_2$, in factored form.{{< /marginnote >}}

```js
const skewVar = await show`Factor[Expectation[Sum[Subscript[p, i] (Subscript[x, i] - Sum[Subscript[p, j] Subscript[x, j], {j, 3}])^2, {i, 3}] /. Subscript[p, 3] -> 1 - Subscript[p, 1] - Subscript[p, 2], {Subscript[x, 1] \[Distributed] NormalDistribution[\[Mu], \[Sigma]], Subscript[x, 2] \[Distributed] NormalDistribution[\[Mu], \[Sigma]], Subscript[x, 3] \[Distributed] NormalDistribution[\[Mu], \[Sigma]]}]]`
```

$$
D = -2 \sigma ^2 \left(-p_1+p_1^2-p_2+p_1 p_2+p_2^2\right)
$$

{{< marginnote >}}Its difference from $\sigma^2(1 - \sum_ip_i^2)$ vanishes identically.{{< /marginnote >}}

```js
const skewCheck = await show`Simplify[${skewVar} - \[Sigma]^2 (1 - Subscript[p, 1]^2 - Subscript[p, 2]^2 - (1 - Subscript[p, 1] - Subscript[p, 2])^2)]`
```

$$
D - \sigma^2\bigl(1 - \textstyle\sum_ip_i^2\bigr) = 0
$$


The uniform case gives $\sigma^2(1 - 1/b)$, the largest possible value. If one successor carries probability $1 - \varepsilon$, the variance is about $2\varepsilon\sigma^2$. Sampling naturally spends its effort on the likely successors, while the expected update still pays for all $b$ of them. Skew therefore *strengthens* the case for sample updates. The error after $t$ samples is $\sigma\sqrt{(1 - \sum_ip_i^2)/t}$ and does not depend on $b$, whereas the cost of the expected update grows with $b$.
{{< /details >}}

{{< thm kind="exercise" label="ex:plan-bonus-updates" >}}
Dyna-Q+ adds the bonus $\kappa\sqrt\tau$ to rewards in *planning updates*. An alternative adds it only when choosing actions, selecting $\arg\max_a[Q(S_t, a) + \kappa\sqrt{\tau(S_t, a)}]$. Consider a state $s_0$ whose only action leads deterministically to $s_1$ with reward $0$. In $s_1$, a long-untried action is modeled as a self-loop with reward $0$, and the other action ends the episode with reward $0$. Find the planned values of $s_0$ and $s_1$ in each variant, with the bonus held fixed at $\beta = \kappa\sqrt\tau$. What does the comparison say about the strengths and weaknesses of each variant?
{{< /thm >}}

{{< details summary="Solution" >}}
With the bonus in the updates, the planning fixed point satisfies $q_1 = \beta + \gamma\max(q_1, 0)$ for the untried action and $v_0 = \gamma\max(q_1, 0)$.

{{< marginnote >}}Fixed point of the planning updates with the bonus in the reward: the untried self-loop is worth $\beta/(1-\gamma)$, and one step upstream $s_0$ inherits $\gamma\beta/(1-\gamma)$.{{< /marginnote >}}

```js
const bonusFixed = await show`Solve[{Subscript[q, 1] == \[Beta] + \[Gamma] Subscript[q, 1], Subscript[v, 0] == \[Gamma] Subscript[q, 1]}, {Subscript[q, 1], Subscript[v, 0]}]`
```

$$
(q_1, v_0) : \quad \left\{\left\{q_1\to -\frac{\beta }{-1+\gamma },v_0\to -\frac{\beta  \gamma }{-1+\gamma }\right\}\right\}
$$

In the action-selection variant all planned values stay $0$. The bonus acts only when the agent is already in $s_1$, so nothing draws it toward $s_1$ from $s_0$ or from farther away. Bonuses in updates therefore produce *directed*, multi-step exploration toward untested parts of the world. The price is that the values themselves are distorted, by an amount that grows over time and must be relearned after each test. Bonuses in action selection leave the values honest but explore only locally, one step at a time. This is the same distinction as between optimistic initial values and UCB in {{< xref "ch:bandits" "full" >}}, in a sequential setting.
{{< /details >}}

{{< thm kind="exercise" label="ex:plan-lookahead" >}}
Extend {{< xref "thm:plan-greedy-loss" "full" >}} to search. Let $\pi_k$ choose, in each state, the root action of a depth-$k$ max-backup search with exact model and leaf values $V$, $\lVert V - v_*\rVert \le \epsilon$. Show that $\lVert v_* - v_{\pi_k}\rVert \le 2\gamma^k\epsilon/(1-\gamma)$. What does this say about how search depth trades against the accuracy of the value function?
{{< /thm >}}

{{< details summary="Solution" >}}
A depth-$k$ search with leaf values $V$ is the same as acting greedily with respect to $V_{k-1} = T_*^{k-1}V$, the values after $k-1$ levels of max-backups below the root. Since $T_*$ is a $\gamma$-contraction with fixed point $v_*$, $\lVert V_{k-1} - v_*\rVert \le \gamma^{k-1}\epsilon$. Applying {{< xref "thm:plan-greedy-loss" "full" >}} to $V_{k-1}$ gives the bound $2\gamma\cdot\gamma^{k-1}\epsilon/(1-\gamma)$. Each extra level of search is worth a factor $\gamma$ in value accuracy. To halve the loss, one can either halve $\epsilon$ (learning) or search $\ln 2/\ln(1/\gamma)$ levels deeper (planning). With branching factor $B$, the search costs $B^k$ evaluations, so for $\gamma$ close to $1$ deeper search is an expensive substitute for a better value function. This is why AlphaZero couples a moderate search with a learned evaluation.
{{< /details >}}

{{< thm kind="exercise" label="ex:plan-dyna-vs-nstep" >}}
The non-planning agent of the Dyna maze is one-step Q-learning. Could an $n$-step method from {{< xref "ch:nstep" "full" >}} do as well as Dyna-Q with $n = 50$ planning steps? Consider the second episode of the maze.
{{< /thm >}}

{{< details summary="Solution" >}}
Partly. After the first episode, an $n$-step method has propagated the goal reward $n$ steps back along the path of that episode, against one step for Q-learning. That helps a great deal if the second episode follows the same route. But $n$-step methods only learn along trajectories as they are experienced, and only once. Dyna's model lets it *replay* every transition ever seen, as often as it likes and in any order. In particular, it can combine pieces of different episodes: a state visited early in episode $1$, from which a transition led into a region whose value became known only later, receives that value through planning without being visited again. With many planning steps per real step, Dyna effectively runs value iteration on the part of the maze explored so far, which no method limited to the current trajectory can match. The two ideas combine, too: multi-step returns can be computed on simulated trajectories, as MuZero and Dreamer do.
{{< /details >}}
