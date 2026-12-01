---
title: "Applications and Case Studies"
linkTitle: "Applications"
weight: 20
label: "ch:applications"
---

{{< newthought "Every case study in this chapter" />}} is assembled from parts we already own. The previous chapter ({{< xref "ch:brain" "full" >}}) found the TD error at work in animals; here it is at work in machines built to play, wager, schedule and fly. TD-Gammon is semi-gradient TD($\lambda$) with a neural network; DQN is semi-gradient Q-learning; AlphaGo Zero is policy iteration in which Monte Carlo tree search performs the improvement step; Watson's wagering is the identity "an action value is the expected value of the next state". None of the algorithms is new. What is new is the engineering around them: how the state is presented to the learner, what the reward actually rewards, where the experience comes from (self-play, a simulator, a log of past interactions), and how learned values are combined with search at decision time. Sutton and Barto put it plainly: applications "typically require as much art as science".{{< cite "sutton2018" >}} We read each case study with the same five questions in mind: what is the problem, how are states, actions and rewards defined, which algorithm of the earlier chapters is being run, what made it work, and what it taught the field. The chapter closes with a survey of the case studies that came after the book was published.

| System | State | Reward | Core algorithm | Source of experience |
|---|---|---|---|---|
| Samuel's checkers (1959) | hand-made features | none (piece advantage, fixed) | minimax search + TD-like backup | self-play |
| TD-Gammon (1992–95) | 198 board units | $+1$ on a win | semi-gradient TD($\lambda$), afterstates | self-play |
| Watson DD wagering (2011) | scores, clues left | $+1$ on a win | TD($\lambda$) + one-step lookahead | simulated opponents |
| DRAM controller (2008) | 6 queue features | $+1$ per read/write | Sarsa, tile coding | online, on chip |
| DQN (2015) | 4 stacked frames | sign of score change | semi-gradient Q-learning + replay | emulator |
| AlphaGo Zero (2017) | 17 board planes | $\pm 1$ at game end | MCTS-driven policy iteration | self-play |
| Web services (2010–15) | user features | click | contextual bandits, fitted Q iteration | logged data |
| Thermal soaring (2016) | 2 wind cues, 3 bins each | wind velocity and acceleration | Sarsa, state aggregation | simulator |

## TD-Gammon {#sec:app-tdgammon}

Backgammon is a race of fifteen pieces per player around 24 points, driven by two dice and complicated by the possibility of hitting a lone opposing piece and sending it back to the start. The number of positions is astronomically large, and because each move depends on a dice roll the effective branching factor of the game tree is around 400, which rules out the deep search that works in chess. On the other hand the state is fully observed, every game ends, and the outcome is a natural target for prediction. Gerald Tesauro's TD-Gammon learned to play at the level of the best human players by doing nothing more than predicting that outcome.{{< cite "tesauro1994,tesauro1995" >}}

**Value and reward.** The reward is $0$ on every step except a win, where it is $1$, and $\gamma = 1$. Then the value of a position under the current policy is exactly the probability of winning from it, $v_\pi(s) = \Pr_\pi\{\text{win} \mid S_t = s\}$, and the TD error reduces to $\hat v(S_{t+1}, \mathbf{w}) - \hat v(S_t, \mathbf{w})$ before the end of the game.

**Representation.** The network had 198 input units: for each of the 24 points and each color, four units coding "one piece" (a vulnerable *blot*), "at least two" (a *made point*), "exactly three" (one spare) and $(n-3)/2$ for further spares; then units for the pieces on the bar and borne off, and two for the side to move. This is a nearly raw description of the board, but one designed by someone who knew that a network learns faster from inputs of comparable scale that switch on at qualitatively meaningful thresholds. A hidden layer of 40–160 sigmoid units fed one sigmoid output,

$$
\hat v(s, \mathbf{w}) = \sigma\Bigl(\sum_j u_j\, h_j\Bigr), \qquad h_j = \sigma\Bigl(\sum_i w_{ij}\, x_i(s)\Bigr), \label{eq:app-tdg-net}
$$

with the logistic function $\sigma(z) = 1/(1 + e^{-z})$, so that the output lies in $(0, 1)$, as a probability should.

**Algorithm.** Learning was the semi-gradient TD($\lambda$) of {{< xref "alg:tr-td-lambda" "full" >}} with the gradient $\nabla \hat v$ computed by backpropagation, applied after every move. Moves were chosen greedily by one-step lookahead over **afterstates**{{< index "afterstate" >}}: for each of the roughly twenty legal ways of playing the dice, evaluate the resulting position and pick the best.

{{< thm kind="algorithm" note="Self-Play TD($\lambda$) over Afterstates (TD-Gammon)" label="alg:app-tdgammon" >}}
**Parameters:** step size $\alpha > 0$, trace decay $\lambda \in [0, 1]$; network {{< eqref "eq:app-tdg-net" >}} with small random weights $\mathbf{w}$.

1. Loop for each game:
   1. Set $S_0$ to the initial position (from the point of view of the player to move) and $\mathbf{z} \leftarrow \mathbf{0}$.
   2. Loop for $t = 0, 1, 2, \dots$ until the game ends:
      1. Roll the dice; for each legal move compute the afterstate $s'$ and $\hat v(s', \mathbf{w})$; play the move with the largest value. Let $S_{t+1}$ be the resulting position and $R_{t+1}$ the reward ($1$ if it wins the game, else $0$).
      2. $\mathbf{z} \leftarrow \lambda\,\mathbf{z} + \nabla \hat v(S_t, \mathbf{w})$.
      3. $\delta \leftarrow R_{t+1} + \hat v(S_{t+1}, \mathbf{w}) - \hat v(S_t, \mathbf{w})$, with $\hat v(\text{terminal}) \doteq 0$.
      4. $\mathbf{w} \leftarrow \mathbf{w} + \alpha\,\delta\,\mathbf{z}$.
{{< /thm >}}

Both sides are played by the same network, so the opponent improves with the learner: this is **self-play**{{< index "self-play" >}}. The early games, played by a random network, lasted thousands of moves; after a few dozen they became sensible, and after about 300,000 games TD-Gammon 0.0, which knew essentially nothing about backgammon, played as well as Neurogammon, Tesauro's own champion program trained by supervised learning on expert moves with hand-crafted features. Adding those features as extra inputs (TD-Gammon 1.0), larger hidden layers and selective two- and three-ply search at decision time (versions 2.0 to 3.1) produced a program that played on equal terms with world-class grandmasters and changed how humans play several openings.{{< cite "tesauro2002" >}}

### In Wolfram Language {#sec:app-wl-tdgammon}

The only nontrivial computation in {{< xref "alg:app-tdgammon" "full" >}} is the gradient of {{< eqref "eq:app-tdg-net" >}}. Backpropagation is the chain rule organized around the identity $\sigma' = \sigma(1-\sigma)$; we check both on a network with two inputs and two hidden units.

{{< marginnote >}}The logistic sigmoid's derivative is a function of its own output, which is why a backward pass needs only the activations stored during the forward pass.{{< /marginnote >}}

```js
await show`D[LogisticSigmoid[z], z]`
```

$$
\sigma'(z) = (1-\sigma (z)) \sigma (z)
$$

{{< marginnote >}}The first hidden unit, $h_1 = \sigma(w_{11}x_1 + w_{21}x_2)$.{{< /marginnote >}}

```js
const tdgH1 = await show`LogisticSigmoid[Subscript[w, 11] Subscript[x, 1] + Subscript[w, 21] Subscript[x, 2]]`
```

$$
h_1 = \sigma \left(w_{11} x_1+w_{21} x_2\right)
$$

{{< marginnote >}}The second hidden unit, $h_2$, with the weights $w_{12}, w_{22}$.{{< /marginnote >}}

```js
const tdgH2 = await show`LogisticSigmoid[Subscript[w, 12] Subscript[x, 1] + Subscript[w, 22] Subscript[x, 2]]`
```

$$
h_2 = \sigma \left(w_{12} x_1+w_{22} x_2\right)
$$

{{< marginnote >}}The network's output $\hat v = \sigma(u_1h_1 + u_2h_2)$, written out in the inputs and all six weights.{{< /marginnote >}}

```js
const tdgV = await show`LogisticSigmoid[Subscript[u, 1] ${tdgH1} + Subscript[u, 2] ${tdgH2}]`
```

$$
\hat v = \sigma \left(\sigma \left(w_{11} x_1+w_{21} x_2\right) u_1+\sigma \left(w_{12} x_1+w_{22} x_2\right) u_2\right)
$$

{{< marginnote >}}Differentiate the whole network symbolically and subtract the backpropagation formulas $\partial\hat v/\partial u_1 = \hat v(1-\hat v)h_1$ and $\partial\hat v/\partial w_{11} = \hat v(1-\hat v)\,u_1\,h_1(1-h_1)\,x_1$: both differences vanish.{{< /marginnote >}}

```js
await show`Simplify[{D[${tdgV}, Subscript[u, 1]] - ${tdgV} (1 - ${tdgV}) ${tdgH1}, D[${tdgV}, Subscript[w, 11]] - ${tdgV} (1 - ${tdgV}) Subscript[u, 1] ${tdgH1} (1 - ${tdgH1}) Subscript[x, 1]}]`
```

$$
\Bigl(\tfrac{\partial \hat v}{\partial u_1} - \text{backprop},\; \tfrac{\partial \hat v}{\partial w_{11}} - \text{backprop}\Bigr) = \{0,0\}
$$

### What Made It Work {#sec:app-tdgammon-lessons}

Three features of backgammon conspired in TD-Gammon's favor, and each is a lesson. First, the dice supply exploration for free: a purely greedy self-play policy still visits a broad and changing set of positions, whereas in a deterministic game it could lock into a narrow repertoire. Second, the value function is smooth in the board description, because a single dice roll rarely turns a won position into a lost one, so a network with a few dozen hidden units generalizes well. Third, afterstate values are learned directly, and the move generator is known exactly, so no model of the dynamics has to be learned. The theory of {{< xref "ch:vfa" "full" >}} says nothing about nonlinear TD with a moving self-play target; TD-Gammon showed that the combination could nonetheless be stable and strong, and it remained the reference point for the next two decades.

## Samuel's Checkers Player {#sec:app-samuel}

Arthur Samuel's checkers programs of 1952–1967 contain, in embryo, most of the ideas of Sutton and Barto's book.{{< cite "samuel1959" >}} They played by minimax lookahead, scoring the leaves of the search tree with a *scoring polynomial*, a linear function of hand-designed features. Samuel's **rote learning** cached the backed-up minimax value of every position encountered, which effectively extended the search depth whenever a cached position reappeared as a leaf. To make the program prefer the shortest win, he reduced a value slightly each time it was backed up one ply: in effect a discount factor.

His second method, **learning by generalization**, is the direct ancestor of TD-Gammon. After each move, the value of the previous on-move position was adjusted towards the minimax value of a search launched from the current one: a backup over one real move followed by a search over hypothetical ones, which is exactly the combination of sampling and search that {{< xref "sec:plan-mcts" "full" >}} develops. The program reached "better-than-average" amateur play.

What it lacked is instructive. Samuel used no reward and gave the terminal positions no special value; instead he fixed the weight of the piece-advantage feature and let the others learn.

{{< proposition note="Consistency Without an Anchor" label="prop:app-anchor" >}}
In an episodic task with no rewards, if terminal positions receive the same estimated value as any other position, every constant value function satisfies the TD consistency condition $\hat v(s) = \mathbb{E}[\hat v(S_{t+1}) \mid S_t = s]$, whatever the policy.
{{< /proposition >}}

{{< proof >}}
If $\hat v \equiv c$ then $\mathbb{E}[\hat v(S_{t+1}) \mid S_t = s] = c = \hat v(s)$ for every $s$, so every TD error is zero. A reward on termination, or the convention $\hat v(\text{terminal}) = 0$ used throughout this companion, breaks the symmetry: the Bellman equation {{< eqref "eq:mdp-bellman-v" >}} then has a unique solution.
{{< /proof >}}

A fixed weight on one feature does not prevent such degenerate solutions: the learned weights can cancel it ({{< xref "ex:app-samuel" "full" >}}). Samuel did observe his program getting *worse* during long self-play sessions, and he repaired it by resetting the largest weight to zero. Sutton and Barto suggest that the program may have been drifting towards evaluations that were self-consistent but unrelated to winning. TD learning makes a value function agree with itself; only rewards and terminal values tie it to the task.

## Watson's Daily-Double Wagering {#sec:app-watson}

IBM's Watson won a televised *Jeopardy!* exhibition match against two human champions in 2011. Its question answering is not reinforcement learning, but its wagering strategy is, and it was built by Tesauro and colleagues with the TD-Gammon recipe.{{< cite "tesauro2013" >}} When a contestant finds a *Daily Double* square, they must bet any amount up to their current score before seeing the clue; a correct answer adds the bet, a wrong one subtracts it.

A network $\hat v(\cdot, \mathbf{w})$, trained by nonlinear TD($\lambda$) over millions of simulated games, estimated Watson's probability of winning from a game state described by the three scores, the number of remaining Daily Doubles, the value of the remaining clues and similar quantities. A second estimate $p_{\mathrm{DD}}$, the probability of answering the hidden clue correctly, was conditioned on Watson's right and wrong answers so far in that category. The action values were then computed at decision time, for every legal bet, as

$$
\hat q(s, \text{bet}) = p_{\mathrm{DD}}\,\hat v(S_W + \text{bet}, \dots) + (1 - p_{\mathrm{DD}})\,\hat v(S_W - \text{bet}, \dots), \label{eq:app-watson}
$$

where $S_W$ is Watson's score: an action value as the expected value of the afterstate, one step of the Bellman equation {{< eqref "eq:mdp-bellman-q" >}} evaluated with a learned $\hat v$.

Two departures from TD-Gammon are worth noting. Self-play would have been useless, because Watson's abilities were so unlike a human's that games against itself would have explored the wrong part of the state space; the team instead built stochastic models of average, champion and grand-champion contestants from an archive of about 300,000 clues, and trained against those. And maximizing {{< eqref "eq:app-watson" >}} turned out to take "a frightening amount of risk", so the final bet subtracted a small multiple of the standard deviation of the two afterstate values and forbade bets whose wrong-answer value fell below a threshold: a **risk-sensitive**{{< index "risk-sensitive control" >}} modification that gave up a little expected value for a large reduction of the downside. Near the end of a game, where the network's errors matter most and the remaining game is short, Monte Carlo rollouts to the end replaced $\hat v$. In simulation, learned wagering raised Watson's win rate from 61% to 67%, from a decision taken fewer than twice per game.

## Optimizing Memory Control {#sec:app-dram}

A DRAM memory controller decides, at every memory clock cycle, which command to issue to the memory chips: *activate* a row (copy it into the row buffer), *read* or *write* a word of the open row, *precharge* (write the row back), or do nothing. Reads and writes to an already open row are fast; switching rows costs time; and hundreds of timing constraints restrict which commands are legal at any moment. The best hand-designed policy of the time, FR-FCFS, served ready column commands first and otherwise the oldest request.

İpek, Mutlu, Martínez and Caruana cast scheduling as a continuing MDP.{{< cite "ipek2008" >}} The state was described by six integer features of the transaction queue (numbers of pending reads and writes, how many are waiting for their row to be opened, and so on), the actions were the five commands, and the reward was $1$ for a read or a write, $0$ otherwise: only these move data across the bus, so maximizing reward maximizes throughput. Activate and precharge earn nothing themselves but are required before reads and writes can follow, so the controller must learn delayed consequences. Learning used Sarsa ({{< xref "alg:td-sarsa" "full" >}}) with $\varepsilon = 0.05$ and a linear action-value function on hashed tile coding with 32 tilings, small enough to be laid out in hardware with two five-stage pipelines evaluating two actions per processor cycle.

The design detail with the widest relevance is how **safety**{{< index "safe exploration" >}} was obtained: the sets $\mathcal{A}(s)$ of legal actions were computed from timing and resource constraints that were *not* part of the learner's state features. Exploration could therefore never violate a hardware constraint; the learner only chose among safe commands. In simulation on nine parallel workloads the learned controller improved execution speed over FR-FCFS by 7% to 33%, 19% on average, and learning online added 8% over a policy trained in advance and then frozen. Since throughput per unit time is the real objective, this is naturally an average-reward problem ({{< xref "sec:ctl-average-reward" "full" >}}), approximated here with discounting.

## Human-Level Video Game Play {#sec:app-dqn}

Before 2013 every strong reinforcement learning application had been built on hand-crafted features; even TD-Gammon gained most of its strength from them. The deep Q-network (**DQN**{{< index "DQN (deep Q-network)" >}}) of Mnih and colleagues at DeepMind showed that a single agent, with one network architecture and one set of hyperparameters, could learn to play 49 different Atari 2600 games from the screen pixels and the score alone.{{< cite "mnih2015" >}} The games differ in nearly everything: the meaning of the actions, the dynamics, the time scale, the kind of skill required. A convolutional network learned, separately for each game, the features its action values needed.

**States.** Each $210 \times 160$ color frame was reduced to an $84 \times 84$ luminance image, and the four most recent images were stacked into an $84 \times 84 \times 4$ input. A single frame is not a Markov state (it does not show which way a ball is moving); four frames are much closer to one. Frame stacking is the simplest of the approximate state-update functions of {{< xref "sec:front-state" "full" >}}. **Actions** were up to 18 joystick commands, each repeated for four frames. **Rewards** were clipped to $\operatorname{sign}$ of the score change, $\{-1, 0, +1\}$, so that one step size suited every game, at the price of making the agent indifferent to the size of a reward. The network had three convolutional layers and one fully connected layer of 512 rectified units, with one output per action: $\hat q(s, a, \mathbf{w})$ for all $a$ in a single forward pass.

The starting point is semi-gradient Q-learning ({{< xref "alg:td-qlearning" "full" >}} with the update of {{< eqref "eq:vfa-semigradient" >}}):

$$
\begin{aligned}
\delta_t &= R_{t+1} + \gamma \max_a \hat q(S_{t+1}, a, \mathbf{w}) - \hat q(S_t, A_t, \mathbf{w}), \\
\mathbf{w} &\leftarrow \mathbf{w} + \alpha\,\delta_t\,\nabla \hat q(S_t, A_t, \mathbf{w}).
\end{aligned} \label{eq:app-semigrad-q}
$$

On its own this was unstable. Three modifications made it work.

{{< thm kind="algorithm" note="Deep Q-Network (DQN)" label="alg:app-dqn" >}}
**Parameters:** replay capacity $N$ (one million transitions), minibatch size $32$, target period $C$ (ten thousand updates), discount $\gamma = 0.99$, step size $\alpha$ (RMSProp), exploration $\varepsilon$ annealed linearly from $1$ to $0.1$ over the first million frames.

**Initialize:** replay memory $\mathcal{D} \leftarrow \emptyset$; network weights $\mathbf{w}$ at random; target weights $\mathbf{w}^- \leftarrow \mathbf{w}$.

1. Loop for each episode:
   1. Observe the first frames and form the stacked state $S_0$.
   2. Loop for each step $t$ until the episode ends:
      1. With probability $\varepsilon$ choose $A_t$ uniformly at random, otherwise $A_t \leftarrow \arg\max_a \hat q(S_t, a, \mathbf{w})$.
      2. Repeat $A_t$ for four frames; observe the clipped reward $R_{t+1} \in \{-1, 0, 1\}$ and the next frame, and form $S_{t+1}$ by pushing it onto the stack.
      3. Store $(S_t, A_t, R_{t+1}, S_{t+1})$ in $\mathcal{D}$, discarding the oldest transition if $\lvert \mathcal{D} \rvert > N$.
      4. Sample a minibatch $\{(s_j, a_j, r_j, s'_j)\}_{j=1}^{32}$ uniformly from $\mathcal{D}$ and form the targets $y_j = r_j$ if $s'_j$ is terminal, else $y_j = r_j + \gamma \max_{a'} \hat q(s'_j, a', \mathbf{w}^-)$.
      5. Take one RMSProp step on $\sum_j L_H\bigl(y_j - \hat q(s_j, a_j, \mathbf{w})\bigr)$, where $L_H$ is the Huber loss {{< eqref "eq:app-huber" >}}; the targets $y_j$ are treated as constants.
      6. Every $C$ updates, set $\mathbf{w}^- \leftarrow \mathbf{w}$.
{{< /thm >}}

**Experience replay.**{{< index "experience replay" >}} Transitions are stored and later sampled at random, an idea of Lin's.{{< cite "lin1992" >}} Each transition is used many times, so learning is more data-efficient; consecutive updates are no longer strongly correlated, so their average has lower variance; and the data distribution is a slowly moving average over many past policies rather than the output of the current one, which removes one feedback loop between the weights and the data. Replay is possible only because Q-learning is off-policy: the stored action was chosen by an old policy, but the update target $\max_a \hat q$ is the value of the greedy policy whatever generated the data.

**Target network.**{{< index "target network" >}} The targets $y_j$ are computed with a copy $\mathbf{w}^-$ of the weights that is refreshed only every $C$ updates. Between refreshes, learning is ordinary regression onto fixed targets; across refreshes, it is an approximate value iteration $\mathbf{w}^- \mapsto \arg\min_{\mathbf{w}} \mathbb{E}\bigl[(r + \gamma \max_{a'} \hat q(s', a', \mathbf{w}^-) - \hat q(s, a, \mathbf{w}))^2\bigr]$, which is fitted Q iteration with $C$ gradient steps per iteration.

**Error clipping.** The TD error was clipped to $[-1, 1]$ in the gradient. This is exactly the gradient of the **Huber loss**{{< index "Huber loss" >}}

$$
L_H(\delta) = \begin{cases} \tfrac{1}{2}\delta^2, & \lvert \delta \rvert \le 1, \\ \lvert \delta \rvert - \tfrac{1}{2}, & \lvert \delta \rvert > 1, \end{cases} \label{eq:app-huber}
$$

quadratic near zero and linear beyond, so that a single surprising transition cannot produce a huge step.

### DQN and the Deadly Triad {#sec:app-dqn-triad}

DQN contains all three elements of the deadly triad of {{< xref "sec:off-deadly-triad" "full" >}}: nonlinear function approximation, bootstrapping, and off-policy data. Do its modifications remove the danger? The symbolic checks below say: they reduce it, but they do not remove it. We first verify the clipping identity, then compare the two gradients one could follow for a linear $\hat q(s, a, \mathbf{w}) = \mathbf{w}^\top \mathbf{x}(s, a)$, and finally run the target network on the two-state counterexample of {{< xref "ch:offpolicy-approx" "full" >}}.

{{< marginnote >}}The Huber loss {{< eqref "eq:app-huber" >}} of the error $\delta$, written with the branch $-\delta - \frac12$ for $\delta < -1$ separately.{{< /marginnote >}}

```js
const huber = await show`Piecewise[{{\[Delta]^2/2, -1 <= \[Delta] <= 1}, {\[Delta] - 1/2, \[Delta] > 1}}, -\[Delta] - 1/2]`
```

$$
L_H(\delta) = \begin{cases}
 \frac{\delta ^2}{2} & -1\leq \delta \leq 1 \\
 -\frac{1}{2}+\delta  & \delta >1 \\
 -\frac{1}{2}-\delta  & \text{True}
\end{cases}
$$

{{< marginnote >}}Differentiated piece by piece.{{< /marginnote >}}

```js
const dHuber = await show`D[${huber}, \[Delta]]`
```

$$
L_H'(\delta) = \begin{cases}
 -1 & \delta <-1\lor \delta =-1 \\
 \delta  & -1<\delta <1 \\
 1 & \text{True}
\end{cases}
$$

{{< marginnote >}}The derivative coincides with $\operatorname{clip}(\delta, -1, 1)$ for every real $\delta$: "clipping the error" and "using the Huber loss" are the same update.{{< /marginnote >}}

```js
await show`Simplify[PiecewiseExpand[${dHuber} - Clip[\[Delta], {-1, 1}]], Element[\[Delta], Reals]]`
```

$$
L_H'(\delta) - \operatorname{clip}(\delta, -1, 1) = 0
$$

Write $\mathbf{x} = \mathbf{x}(S_t, A_t)$ and $\mathbf{y} = \mathbf{x}(S_{t+1}, a^*)$ for the feature vector of the maximizing next action. With a frozen target the loss is $\frac{1}{2}(r + \gamma \mathbf{w}^{-\top}\mathbf{y} - \mathbf{w}^\top\mathbf{x})^2$; if instead the target is differentiated too, we obtain the residual-gradient loss of {{< xref "ch:offpolicy-approx" "full" >}}.

{{< marginnote >}}The TD error of a linear $\hat q$ with weights $\mathbf{w}$, features $\mathbf{x}$ of the current pair and $\mathbf{y}$ of the maximizing next pair.{{< /marginnote >}}

```js
const dqnDelta = await show`r + \[Gamma] {Subscript[w, 1], Subscript[w, 2]} . {Subscript[y, 1], Subscript[y, 2]} - {Subscript[w, 1], Subscript[w, 2]} . {Subscript[x, 1], Subscript[x, 2]}`
```

$$
\delta = r-w_1 x_1-w_2 x_2+\gamma  \left(w_1 y_1+w_2 y_2\right)
$$

{{< marginnote >}}The same error with a frozen target: the target network's weights $\mathbf{w}^- = (v_1, v_2)^\top$ replace $\mathbf{w}$ in the bootstrap term only.{{< /marginnote >}}

```js
const dqnFrozen = await show`r + \[Gamma] {Subscript[v, 1], Subscript[v, 2]} . {Subscript[y, 1], Subscript[y, 2]} - {Subscript[w, 1], Subscript[w, 2]} . {Subscript[x, 1], Subscript[x, 2]}`
```

$$
\delta_{\text{frozen}} = r-w_1 x_1-w_2 x_2+\gamma  \left(v_1 y_1+v_2 y_2\right)
$$

{{< marginnote >}}Negative gradients of the frozen-target loss (first row) and of the full residual loss (second row), evaluated at $\mathbf{w}^- = \mathbf{w}$ and divided by the common TD error $\delta$.{{< /marginnote >}}

```js
await show`Simplify[({-D[${dqnFrozen}^2/2, {{Subscript[w, 1], Subscript[w, 2]}}], -D[${dqnDelta}^2/2, {{Subscript[w, 1], Subscript[w, 2]}}]} /. {Subscript[v, 1] -> Subscript[w, 1], Subscript[v, 2] -> Subscript[w, 2]})/${dqnDelta}]`
```

$$
\frac{1}{\delta}\begin{pmatrix} -\nabla_{\mathbf{w}} \tfrac12\delta_{\text{frozen}}^2 \\ -\nabla_{\mathbf{w}} \tfrac12\delta^2 \end{pmatrix} = \left(
\begin{array}{cc}
 x_1 & x_2 \\
 x_1-\gamma  y_1 & x_2-\gamma  y_2 \\
\end{array}
\right)
$$

The target network turns the update into the semi-gradient $\delta\,\mathbf{x}$ of {{< eqref "eq:app-semigrad-q" >}}, not into a true gradient: the missing term $-\gamma\delta\,\mathbf{y}$ is precisely what the residual-gradient method keeps. So DQN is still a semi-gradient method, and the divergence examples of {{< xref "ch:offpolicy-approx" "full" >}} still apply to it. To see this, take the two states whose estimated values are $w$ and $2w$, with a zero reward on the transition between them, and update only on that transition, as an off-policy distribution may do. Plain semi-gradient TD multiplies $w$ by $1 + \alpha(2\gamma - 1)$ at every step. With a target network, the $C$ inner steps regress $w$ onto the fixed target $2\gamma w^-$:

{{< marginnote >}}Solve the inner recursion $w_{k+1} = w_k + \alpha(2\gamma w^- - w_k)$ from $w_0 = w^-$ for $m$ steps: $w_m$ is linear in $w^-$, written $w_{\text{-}}$ by the kernel.{{< /marginnote >}}

```js
const wInner = await show`RSolveValue[{y[k + 1] == y[k] + \[Alpha] (2 \[Gamma] Subscript[w, "-"] - y[k]), y[0] == Subscript[w, "-"]}, y[k], k] /. k -> m`
```

$$
w_m = -\left(\left(-(1-\alpha )^m-2 \gamma +2 (1-\alpha )^m \gamma \right) w_{\text{-}}\right)
$$

{{< marginnote >}}The multiplier $w_m / w^-$ applied at each target refresh, collected in $\gamma$.{{< /marginnote >}}

```js
const wMult = await show`Collect[Simplify[${wInner}/Subscript[w, "-"]], \[Gamma]]`
```

$$
\frac{w_m}{w^-} = (1-\alpha )^m-2 \left(-1+(1-\alpha )^m\right) \gamma
$$

{{< marginnote >}}The multiplier minus one, factored: $-\bigl((1-\alpha)^m - 1\bigr)$ is positive for $0 < \alpha < 1$ and $m \ge 1$, so the sign is that of $2\gamma - 1$.{{< /marginnote >}}

```js
const wGrowth = await show`Factor[${wMult} - 1]`
```

$$
\frac{w_m}{w^-} - 1 = -\left(\left(-1+(1-\alpha )^m\right) (-1+2 \gamma )\right)
$$

The multiplier per refresh is $(1-\alpha)^C + 2\gamma\bigl(1 - (1-\alpha)^C\bigr)$, and it exceeds $1$ exactly when $\gamma > \frac{1}{2}$, for every step size $0 < \alpha < 1$ and every period $C$; as $C \to \infty$ it tends to $2\gamma$, the factor by which the projected Bellman operator stretches this one-dimensional subspace. A target network slows divergence down and makes each inner problem a well-posed regression, but the outer iteration diverges whenever the projected operator is not a contraction (compare {{< xref "thm:toolkit-banach" "full" >}}). What saves DQN in practice is mostly the data distribution: a large replay memory filled by a slowly changing $\varepsilon$-greedy policy is close enough to on-policy that the bad cases rarely occur.

### Results and Limits {#sec:app-dqn-results}

DQN learned each game from 50 million frames (about 38 days of play), and was tested over 30 episodes of up to five minutes. It beat the best earlier learning system on 43 of the 49 games and reached at least 75% of a professional human tester's score on 29 of them. Ablations on five games showed that replay and the target network each helped substantially and that together they helped enormously, and that a linear network on the same input was far worse. The failures were as informative as the successes: on Montezuma's Revenge, where reward requires a long sequence of precise actions, DQN scored like a random player. $\varepsilon$-greedy exploration cannot find a reward that is hundreds of steps away; this is the problem that intrinsic motivation ({{< xref "sec:front-reward" "full" >}}) and the agents of {{< xref "sec:app-beyond" "full" >}} address.{{< sidenote >}}**Beyond Sutton and Barto (2018).** The $\max$ in the DQN target overestimates action values, because the maximum of noisy estimates is biased upward ({{< xref "ex:app-double" "full" >}}). *Double DQN* (van Hasselt, Guez and Silver, AAAI 2016) selects the maximizing action with the online weights and evaluates it with the target weights; it is treated with the other heirs of Double Q-learning in {{< xref "sec:td-beyond-double" "full" >}}.{{< cite "vanhasselt2016" >}}{{< /sidenote >}}

## Mastering the Game of Go {#sec:app-go}

Go is played on a $19 \times 19$ grid; about 250 legal moves per position and games of about 150 moves put exhaustive search out of reach, but the real obstacle was that nobody could write a decent evaluation function. Monte Carlo tree search{{< index "Monte Carlo tree search" >}} ({{< xref "sec:plan-mcts" "full" >}}) had lifted programs to strong amateur level by evaluating positions with random rollouts instead. DeepMind's AlphaGo (2016) and AlphaGo Zero (2017) added learned policies and values to MCTS and surpassed the best human players.{{< cite "silver2016,silver2017" >}}

### AlphaGo {#sec:app-alphago}

AlphaGo was trained in a pipeline of four networks before it ever played a match.

1. A 13-layer convolutional **SL policy network** $p_\sigma$ was trained by supervised learning to predict expert moves (30 million positions), reaching 57% accuracy.
2. An **RL policy network** $p_\rho$, initialized to $p_\sigma$, was improved by the REINFORCE policy gradient ({{< xref "alg:pg-reinforce" "full" >}}) with reward $\pm 1$ at the end of games against randomly chosen earlier versions of itself (a pool of opponents prevents overfitting to the current one). It won 80% of its games against $p_\sigma$.
3. A **value network** $v_\theta$ was trained by Monte Carlo policy evaluation ({{< xref "ch:mc" "full" >}}): regression of the outcome of self-play games of $p_\rho$ on the position, using one position per game (30 million games) to avoid the strong correlations within a game.
4. A small linear **rollout policy**, also trained on expert moves, was about a thousand times faster than $p_\sigma$.

At play time, AlphaGo's MCTS used $p_\sigma$ as the prior for expanding the tree, and evaluated a new leaf $s$ by mixing the value network with the return $G$ of a fast rollout,

$$
V(s) = (1 - \eta)\,v_\theta(s) + \eta\,G. \label{eq:app-alphago-mix}
$$

The value network alone ($\eta = 0$) already beat every other Go program; the best play came from $\eta = \frac{1}{2}$, which combines an accurate but biased evaluation of a strong policy with an unbiased but noisy evaluation of a weak one. Curiously, the SL policy was a better search prior than the stronger RL policy, presumably because it spread its probability over the variety of moves humans consider. AlphaGo beat the European champion Fan Hui 5–0 and, in March 2016, the world champion Lee Sedol 4–1.

### AlphaGo Zero {#sec:app-alphagozero}

AlphaGo Zero discarded human data, hand-crafted features, rollouts and the separate networks. Its input was 17 binary $19 \times 19$ planes: the stones of each player in the current and the seven previous positions (the history is needed because the repetition rule makes the board alone non-Markov), and the color to play. One residual network $f_{\boldsymbol\theta}(s) = (\mathbf{p}, v)$ had a *policy head* $\mathbf{p}$ over the 362 moves and a *value head* $v \in [-1, 1]$ predicting the outcome for the player to move. Training was a loop of self-play and fitting.

{{< thm kind="algorithm" note="AlphaGo Zero: Self-Play Policy Iteration with MCTS" label="alg:app-alphagozero" >}}
**Parameters:** simulations per move $n$ ($1600$), exploration constant $c_{\mathrm{puct}}$, root noise $\operatorname{Dir}(0.03)$ with weight $0.25$, temperature $\tau$, regularization $c$.

1. Initialize $\boldsymbol\theta$ at random. Repeat:
   1. **Self-play.** Play games with the current network. At each position $s_t$:
      1. Run $n$ simulations of MCTS from $s_t$. Each edge stores a visit count $N(s,a)$, a mean value $Q(s,a)$ and a prior $P(s,a)$. A simulation descends from the root choosing $a$ by the PUCT rule {{< eqref "eq:plan-puct" >}}, until it reaches a leaf $s_L$; it expands $s_L$, setting $P(s_L, \cdot) = \mathbf{p}$ from $(\mathbf{p}, v) = f_{\boldsymbol\theta}(s_L)$, and backs $v$ up along the path (with alternating sign), incrementing $N$ and updating $Q$ as a running mean. At the root, the prior is mixed with Dirichlet noise.
      2. Let $\boldsymbol\pi_t(a) \propto N(s_t, a)^{1/\tau}$ and play $a_t \sim \boldsymbol\pi_t$.
   2. When the game ends with winner known, set $z_t = \pm 1$ from the point of view of the player to move at $t$, and store every $(s_t, \boldsymbol\pi_t, z_t)$.
   3. **Fitting.** On minibatches sampled from the recent games, take SGD steps on
      $$
      \ell(\boldsymbol\theta) = (z - v)^2 - \boldsymbol\pi^\top \log \mathbf{p} + c\,\lVert\boldsymbol\theta\rVert^2. \label{eq:app-az-loss}
      $$
   4. (AlphaGo Zero only) Let the new network play the current best; it becomes the self-play network if it wins at least 55% of 400 games.
{{< /thm >}}

The selection rule is the PUCT rule {{< eqref "eq:plan-puct" >}} of {{< xref "sec:plan-alphazero" "full" >}}: UCB ({{< xref "ch:bandits" "full" >}}) with the network's prior in the exploration bonus $U(s, a) = c_{\mathrm{puct}}\,P(s, a)\sqrt{\textstyle\sum_b N(s, b)}\,/\,\bigl(1 + N(s, a)\bigr)$. The bonus is large for moves the network considers likely and that have been visited little, and it decays like $1/\sqrt{N}$ once a move's visits grow in proportion to the total, after which $Q$ dominates.

**Why it is policy iteration.** The same section explains why the loop is generalized policy iteration ({{< xref "sec:dp-gpi" "full" >}}) with search as the improvement operator. In the terms of {{< xref "alg:app-alphagozero" "full" >}}: the search policy $\boldsymbol\pi$, which Silver and colleagues call the output of "a powerful policy improvement operator", is (empirically) better than $\mathbf{p}$; the cross-entropy term of {{< eqref "eq:app-az-loss" >}} projects this improvement onto the network, and the squared error moves $v$ toward the Monte Carlo returns $z$ of games played by $\boldsymbol\pi$, which is policy evaluation of the improved policy. Unlike AlphaGo, AlphaGo Zero uses MCTS *during* training, not only at play time.

### In Wolfram Language {#sec:app-wl-puct}

How does PUCT allocate visits? If all moves at a node look equally good, so that their $Q$ values tie, the search keeps the bonus terms $U$ equal. For two moves with priors $P_1, P_2$ and $n$ visits in total, we solve for the visit counts that equalize the bonus.

{{< marginnote >}}Equalize $P_1/(1+n_1) = P_2/(1+n_2)$ subject to $n_1 + n_2 = n$; the common factor $c_{\mathrm{puct}}\sqrt{n}$ cancels.{{< /marginnote >}}

```js
const puctSol = await show`Solve[Subscript[P, 1]/(1 + Subscript[n, 1]) == Subscript[P, 2]/(1 + Subscript[n, 2]) && Subscript[n, 1] + Subscript[n, 2] == n, {Subscript[n, 1], Subscript[n, 2]}]`
```

$$
(n_1, n_2) = \left\{\left\{n_1\to -\frac{-P_1-n P_1+P_2}{P_1+P_2},n_2\to -\frac{P_1-P_2-n P_2}{P_1+P_2}\right\}\right\}
$$

{{< marginnote >}}The fraction of visits given to the first move tends to its share of the prior.{{< /marginnote >}}

```js
await show`Limit[(Subscript[n, 1] /. First[${puctSol}])/n, n -> Infinity]`
```

$$
\lim_{n \to \infty} \frac{n_1}{n} = \frac{P_1}{P_1+P_2}
$$

So in the absence of value information the visit distribution reproduces the network's prior; it departs from the prior exactly where the backed-up values disagree with it. The visit-count policy $\boldsymbol\pi$ is therefore the prior corrected by search, and training $\mathbf{p}$ on it is what makes the loop improve.

### Results {#sec:app-go-results}

After three days and 4.9 million self-play games, AlphaGo Zero beat the version of AlphaGo that had defeated Lee Sedol in 100 games out of 100. A larger version trained for 40 days reached an Elo rating of 5,185 and beat AlphaGo Master, which had used human data and had won 60–0 against top professionals online, by 89 games to 11. A network of the same architecture trained by supervised learning predicted human moves better but played worse: the self-play program had found its own way of playing, including new variations of classical sequences. The lesson is the one TD-Gammon taught at smaller scale, now without the help of dice: a learned value function and a learned policy, combined with decision-time search and improved by self-play, can exceed human knowledge in a domain where that knowledge had been accumulated for millennia.

## Personalized Web Services {#sec:app-web}

Choosing which news story, offer or advertisement to show a visitor is a decision under uncertainty with immediate, noisy feedback: a click. A/B testing is a two-armed bandit without context. Adding a feature vector $\mathbf{x}$ describing the user and the candidate items gives a **contextual bandit**{{< index "contextual bandit" >}} (the associative search of {{< xref "ch:bandits" "full" >}}). Li, Chu, Langford and Schapire applied one to the Yahoo! front page; their LinUCB algorithm models the click-through probability of item $a$ as linear, $\mathbf{x}^\top\boldsymbol\theta_a$, and chooses $\arg\max_a \bigl[\mathbf{x}^\top\hat{\boldsymbol\theta}_a + c\sqrt{\mathbf{x}^\top \mathbf{A}_a^{-1}\mathbf{x}}\bigr]$, where $\mathbf{A}_a$ is the regularized Gram matrix of the contexts in which $a$ was shown: UCB with the confidence width of ridge regression. It improved the click-through rate by 12.5% over a context-free bandit.{{< cite "li2010" >}}

A bandit treats each visit as if made by a new user. Theocharous, Thomas and Ghavamzadeh argued that, since many users come back, recommendation is an MDP whose return is the number of clicks a user makes over all visits, the *life-time value*: a policy that leads a customer "down a sales funnel" (first financing terms, then service, then the discount) can beat one that offers the discount at once.{{< cite "theocharous2015" >}} On banking data with up to four million interactions they trained a greedy click predictor (a random forest) and a policy by fitted Q iteration{{< index "fitted Q iteration" >}}, the batch analogue of Q-learning in which each iteration fits a regressor to the targets $r + \gamma\max_{a'}\hat q(s', a')$ computed from the previous fit. As expected, the greedy policy won on click-through rate (clicks per visit), the MDP policy on life-time value (clicks per visitor).

The decisive ingredient was not the learning algorithm but **off-policy evaluation**{{< index "off-policy evaluation" >}}. A company cannot deploy a policy to find out whether it is bad. Data logged under a behavior policy $b$ (here, uniformly random offers) can however estimate the value of a target policy $\pi$ by importance sampling ({{< eqref "eq:mc-is-ratio" >}}), and Thomas and colleagues turned such estimates into high-confidence lower bounds by applying concentration inequalities to the importance-weighted returns, so that a new policy is deployed only if, with probability at least $1 - \delta$, it beats the current one.{{< cite "thomas2015" >}} Adobe adopted the method in its marketing products in 2016. The basic fact underneath is unbiasedness, which we check for a one-step problem with two contexts and two offers.

{{< marginnote >}}The inverse-propensity estimate $\frac{\pi(A \mid X)}{b(A \mid X)}R$ averaged under the logging policy $b$, minus the value of $\pi$; contexts $x$ have probabilities $\rho_x$ and $r(x, a)$ is the expected click.{{< /marginnote >}}

```js
await show`Simplify[Sum[Subscript[\[Rho], x] Sum[b[a, x] (\[Pi][a, x]/b[a, x]) r[x, a], {a, 1, 2}], {x, 1, 2}] - Sum[Subscript[\[Rho], x] Sum[\[Pi][a, x] r[x, a], {a, 1, 2}], {x, 1, 2}]]`
```

$$
\mathbb{E}_b\!\left[\frac{\pi(A \mid X)}{b(A \mid X)}\,R\right] - \mathbb{E}_\pi[R] = 0
$$

Unbiasedness is cheap; variance is the problem. With sparse clicks and many possible offers, the importance ratios are large and rare ({{< xref "ex:app-ips-variance" "full" >}}), which is why the confidence bounds, and not the point estimates, determined what could be deployed.

## Thermal Soaring {#sec:app-soaring}

Birds and gliders climb in thermals, columns of rising warm air, without flapping or engines. Reddy, Celani, Sejnowski and Vergassola asked which sensory cues are sufficient to soar in the strong turbulence that surrounds a thermal, both to understand birds and to build autonomous gliders.{{< cite "reddy2016" >}} The environment was a cubic kilometer of air simulated by the fluid equations, with turbulent thermals arising from small perturbations, and a glider whose aerodynamics depend on its angle of attack and bank angle.

The case is a model of careful problem formulation. **Actions**: increase, decrease or keep the bank angle (by $5^\circ$, within $\pm 15^\circ$) and the angle of attack (by $2.5^\circ$): $3 \times 3 = 9$ actions. **States**: state aggregation ({{< xref "ch:vfa" "full" >}}) of candidate cues (vertical wind velocity, vertical wind acceleration, the *torque* produced by the difference of vertical wind between the two wing tips, temperature), each cut into three bins. **Reward**: the obvious choice, altitude gained at the end of an episode with a large penalty for touching the ground, did not lead to learning in episodes of realistic length, and eligibility traces did not help; what worked was a per-step reward combining the vertical wind velocity and acceleration just experienced, a dense signal correlated with climbing. **Algorithm**: one-step Sarsa ({{< xref "alg:td-sarsa" "full" >}}) with $\alpha = 0.1$, $\gamma = 0.98$, and a soft-max policy on action values normalized to $[0, 1]$ and divided by a temperature annealed from $2$ to $0.2$.

After a few hundred 2.5-minute episodes the glider spiralled upward inside thermals and almost never hit the ground. The scientific output was the comparison of cue sets: vertical wind *acceleration* and *torque* together were enough, because they measure the gradient of the updraft in the two directions the glider can act on (turning or not), while vertical velocity itself, temperature and control of the angle of attack added little for staying in a thermal. Policies learned in strong turbulence banked more conservatively than those learned in weak turbulence, and the altitude gained grew with $\gamma$ up to about $0.99$: soaring requires planning over tens of seconds.{{< sidenote >}}**Beyond Sutton and Barto (2018).** The same group later flew the approach on a real glider, learning in the field from measured vertical accelerations and wing-tip torques, and confirmed that these two cues suffice to climb in atmospheric thermals (Reddy et al., *Nature*, 2018).{{< cite "reddy2018" >}}{{< /sidenote >}}

## Lessons from the Case Studies {#sec:app-lessons}

Read side by side, the case studies say more than any one of them.

- **The reward is a design decision.** Samuel's program drifted without one; DQN clipped rewards to make one step size fit all games; the soaring agent learned only from a dense proxy of the real objective; Watson's designers added risk terms. {{< xref "sec:front-reward" "full" >}} takes this up in general.
- **Representation decides what is learnable.** TD-Gammon's thresholds, the six queue features of the DRAM controller and the two wind cues of the glider were hand-chosen; DQN and AlphaGo Zero learned theirs, but only with very large amounts of experience and an architecture suited to images or boards.
- **Experience must come from somewhere cheap.** Self-play, emulators and simulators supply the millions of episodes that deep networks need; where they cannot (web services), off-policy evaluation of logged data replaces experimentation.
- **Learning and search are complementary.** Samuel, TD-Gammon 2.0–3.1, Watson's endgame and AlphaGo all search at decision time using learned values; AlphaGo Zero also learns *from* search.
- **Safety can be built into the action sets.** The DRAM controller explored only among legal commands; risk-sensitive wagering limited Watson's losses.

## Beyond the Book: Case Studies after 2018 {#sec:app-beyond}

The years after the second edition turned these lessons into a series of landmark systems.{{< sidenote >}}**Beyond Sutton and Barto (2018).** Every system in this section appeared after the book went to press, between 2018 and 2025. Each paragraph names the paper that introduced it.{{< /sidenote >}}

**Rainbow (2018).** Hessel and colleagues combined six independent improvements of DQN in one agent: double Q-learning ({{< xref "sec:td-beyond-double" "full" >}}), prioritized replay (sampling transitions in proportion to their TD error), the dueling architecture ($\hat q = \hat v + $ a centered advantage), $n$-step returns ({{< eqref "eq:nstep-return" >}}), distributional value learning ({{< xref "sec:front-distributional" "full" >}}) and noisy networks for exploration.{{< cite "hessel2018" >}} The combination beat every component on the 57-game Atari benchmark by a wide margin, and the ablations showed that prioritized replay and multi-step targets mattered most. In the terms of this companion, half of the gains come from better targets (multi-step, double, distributional) and half from better use of data.

**AlphaZero and MuZero (2018, 2020).** AlphaZero is {{< xref "alg:app-alphagozero" "full" >}} without Go-specific details (no board symmetries, no evaluation gate, continuous updating of a single network); the same algorithm and hyperparameters reached superhuman strength in chess, shogi and Go.{{< cite "silver2018" >}} MuZero removed the last piece of given knowledge, the rules, by running the search inside a learned, value-equivalent model, and set a new state of the art on Atari, a first for a model-based agent.{{< cite "schrittwieser2020" >}} Both are described as planning methods in {{< xref "sec:plan-alphazero" "full" >}} and {{< xref "sec:plan-muzero" "full" >}}.

**AlphaStar and OpenAI Five (2019).** Real-time strategy games add partial observability, long horizons (tens of thousands of steps), huge structured action spaces and multiple agents. AlphaStar reached the Grandmaster level of StarCraft II, above 99.8% of ranked human players, by starting from imitation of human games and then training a *league* of agents, including "exploiters" whose only job is to find the weaknesses of the main agents, with an off-policy actor-critic ({{< xref "alg:pg-actor-critic" "full" >}}).{{< cite "vinyals2019" >}} OpenAI Five beat the Dota 2 world champions with PPO, a clipped policy-gradient method, run continuously for about ten months at very large scale, with "surgery" to carry weights across architecture changes.{{< cite "berner2019" >}} Both show that the self-play recipe of TD-Gammon extends to imperfect-information team games when the opponent population is managed explicitly.

**Agent57 (2020).** Badia and colleagues built the first agent to exceed the human baseline on all 57 Atari games, including Montezuma's Revenge and Pitfall.{{< cite "badia2020" >}} It learns a family of policies indexed by an exploration weight $\beta$ (on an intrinsic novelty reward combining episodic and lifelong novelty) and a discount $\gamma$, with separate value heads for extrinsic and intrinsic reward, and a bandit meta-controller that chooses which member of the family to run. It is DQN's descendant equipped with the intrinsic motivation and the GVF-like multiple predictions of {{< xref "ch:frontiers" "full" >}}.

**Control of real physical systems (2022–2023).** Three *Nature* papers moved deep RL from games to hardware, all following the same pattern: train an actor-critic in a high-fidelity simulator, then deploy the frozen policy. Degrave and colleagues controlled the plasma of the TCV tokamak in Lausanne, commanding all 19 magnetic coils directly from sensor measurements to hold several plasma shapes, including two droplets at once.{{< cite "degrave2022" >}} Gran Turismo Sophy beat the world's best drivers of the Gran Turismo racing simulator, with a reward that had to encode racing etiquette as well as speed.{{< cite "wurman2022" >}} Swift beat three human champions at first-person-view drone racing on a physical track, using a policy trained in simulation and corrected with residual models of perception and dynamics estimated from real flights.{{< cite "kaufmann2023" >}} The lesson echoes the DRAM controller: the decisive engineering lies in the simulator, the reward and the sim-to-real gap, not in the update rule.

**Algorithm discovery (2022–2023).** AlphaTensor cast the search for a matrix multiplication algorithm as a single-player game whose moves subtract rank-one tensors from the multiplication tensor; an AlphaZero-style agent found, for instance, a $4 \times 4$ algorithm in modular arithmetic with 47 multiplications, against 49 for Strassen's method applied twice.{{< cite "fawzi2022" >}} AlphaDev played a game of writing assembly instructions and discovered sorting routines for short sequences that were faster than the human benchmarks and were merged into the LLVM C++ standard library.{{< cite "mankowitz2023" >}} Here MCTS with learned values is a tool for combinatorial search in mathematics and software.

**Language models (2022–2025).** The largest deployment of reinforcement learning since the book is the fine-tuning of language models; its algorithms (RLHF with a learned reward model and PPO, DPO, GRPO) are derived in {{< xref "sec:pg-llm" "full" >}}, and here we note only what the case studies taught. When the goal is "be helpful" there is no score to read off, so the reward itself was learned from human comparisons; a 1.3-billion-parameter InstructGPT model tuned this way was preferred by labelers to the 175-billion-parameter GPT-3, and the KL penalty to the supervised model acts as a defense against exploiting the learned reward's errors.{{< cite "christiano2017,ouyang2022" >}} DeepSeek-R1 went the other way, training on problems whose answers can be checked automatically (mathematics with known results, code with tests) with rule-based rewards for correctness and format; starting from a pre-trained model without supervised reasoning examples, long chains of reasoning with self-verification emerged from reward alone.{{< cite "deepseekai2025" >}} This is the most visible instance of Sutton and Barto's thesis that a scalar reward can drive the acquisition of complex behavior, and of their warning that what is optimized is what is rewarded.

These systems also show where the methods of Parts I and II run out. Agent57 needed intrinsic rewards and many simultaneous predictions, MuZero a learned model, AlphaStar a memory of past observations in place of a Markov state, and the language models a reward that had to be learned or verified. Each of these is one of the frontiers that Sutton and Barto survey in their last chapter, and the subject of {{< xref "ch:frontiers" "full" >}}.

## Exercises {#sec:app-exercises}

{{< thm kind="exercise" label="ex:app-samuel" >}}
Let $\hat v(s, \mathbf{w}) = \beta f(s) + \mathbf{w}^\top \mathbf{x}(s)$, where $f$ is Samuel's piece-advantage feature with fixed weight $\beta \neq 0$ and $\mathbf{w}$ is learned by TD without rewards and without terminal values. Show that if $f$ lies in the span of the learnable features plus a constant (for instance $f = x_1 - x_2$ for two learnable features), there is a $\mathbf{w}$ for which $\hat v$ is constant, and hence a fixed point of TD learning by {{< xref "prop:app-anchor" "full" >}}. What change to the problem removes all such fixed points?
{{< /thm >}}

{{< details summary="Solution" >}}
If $f = \mathbf{c}^\top\mathbf{x} + k$ for some vector $\mathbf{c}$ and constant $k$, choose $\mathbf{w} = -\beta\mathbf{c}$. Then $\hat v(s, \mathbf{w}) = \beta(\mathbf{c}^\top\mathbf{x}(s) + k) - \beta\mathbf{c}^\top\mathbf{x}(s) = \beta k$ for every $s$, a constant, so every TD error $\hat v(S_{t+1}) - \hat v(S_t)$ is zero and the expected update vanishes. The fixed weight constrains the direction of $\hat v$ in weight space but not its values. Giving terminal positions their true values ($+1$ for a win, $0$ or $-1$ otherwise), or equivalently a reward at the end of the game, makes the TD target at the last step independent of $\mathbf{w}$; the Bellman equation then has the win probability as its unique solution, and a constant $\hat v$ produces nonzero TD errors at the end of every game.
{{< /details >}}

{{< thm kind="exercise" label="ex:app-double" >}}
Two actions have the same true value $\mu$, and their estimates $X_1, X_2$ are independent $\mathcal{N}(\mu, \sigma^2)$. Compute $\mathbb{E}[\max(X_1, X_2)]$ and explain why the target of {{< eqref "eq:app-semigrad-q" >}} is biased upward. How does Double DQN remove the bias in this example?
{{< /thm >}}

{{< details summary="Solution" >}}
Write $\max(X_1, X_2) = \frac{1}{2}(X_1 + X_2) + \frac{1}{2}\lvert X_1 - X_2 \rvert$. The first term has mean $\mu$; the difference $X_1 - X_2$ is $\mathcal{N}(0, 2\sigma^2)$.

{{< marginnote >}}The mean absolute value of the difference of two independent estimates.{{< /marginnote >}}

```js
await show`Expectation[Abs[d], d \[Distributed] NormalDistribution[0, Sqrt[2] \[Sigma]], Assumptions -> \[Sigma] > 0]`
```

$$
\mathbb{E}\lvert X_1 - X_2 \rvert = \frac{2 \sigma }{\sqrt{\pi }}
$$

Hence $\mathbb{E}[\max(X_1, X_2)] = \mu + \sigma/\sqrt{\pi} > \max(\mathbb{E}X_1, \mathbb{E}X_2) = \mu$. The target $\max_a \hat q(s', a)$ inherits this bias at every state, and bootstrapping propagates it backward. Double DQN uses one estimate to choose the action and an independent one to evaluate it: $\mathbb{E}[X'_{\arg\max_i X_i}] = \mu$ when $X'$ is independent of $X$, because the choice carries no information about the noise of the evaluating estimate. With the online and target networks the two estimates are only partly independent, so the bias is reduced rather than removed.
{{< /details >}}

{{< thm kind="exercise" label="ex:app-softmax" >}}
In AlphaGo Zero the policy head is $\mathbf{p} = \operatorname{softmax}(\mathbf{h})$ for logits $\mathbf{h}$. Show that the gradient of the cross-entropy term $-\boldsymbol\pi^\top\log\mathbf{p}$ of {{< eqref "eq:app-az-loss" >}} with respect to $\mathbf{h}$ is $\mathbf{p} - \boldsymbol\pi$. Compare with the REINFORCE update for a soft-max policy in {{< xref "ch:pg" "full" >}}: which target replaces the one-hot vector of the sampled action?
{{< /thm >}}

{{< details summary="Solution" >}}
{{< marginnote >}}The policy head for three moves, $\mathbf{p} = \operatorname{softmax}(\mathbf{h})$.{{< /marginnote >}}

```js
const smP = await show`Exp[{Subscript[h, 1], Subscript[h, 2], Subscript[h, 3]}]/Total[Exp[{Subscript[h, 1], Subscript[h, 2], Subscript[h, 3]}]]`
```

$$
\mathbf{p} = \left\{\frac{e^{h_1}}{e^{h_1}+e^{h_2}+e^{h_3}},\frac{e^{h_2}}{e^{h_1}+e^{h_2}+e^{h_3}},\frac{e^{h_3}}{e^{h_1}+e^{h_2}+e^{h_3}}\right\}
$$

{{< marginnote >}}A search distribution over the three moves, with $\pi_3 = 1 - \pi_1 - \pi_2$.{{< /marginnote >}}

```js
const smPi = await show`{Subscript[\[Pi], 1], Subscript[\[Pi], 2], 1 - Subscript[\[Pi], 1] - Subscript[\[Pi], 2]}`
```

$$
\boldsymbol\pi = \left\{\pi _1,\pi _2,1-\pi _1-\pi _2\right\}
$$

{{< marginnote >}}Gradient of the cross-entropy $-\boldsymbol\pi^\top\log\mathbf{p}$ in the logits, minus $\mathbf{p} - \boldsymbol\pi$.{{< /marginnote >}}

```js
await show`Simplify[D[-${smPi} . Log[${smP}], {{Subscript[h, 1], Subscript[h, 2], Subscript[h, 3]}}] - (${smP} - ${smPi})]`
```

$$
\nabla_{\mathbf{h}}\bigl(-\boldsymbol\pi^\top \log \operatorname{softmax}(\mathbf{h})\bigr) - (\mathbf{p} - \boldsymbol\pi) = \{0,0,0\}
$$

In general $-\sum_b \pi_b \log p_b = -\sum_b \pi_b h_b + \log\sum_c e^{h_c}$ (using $\sum_b \pi_b = 1$), whose derivative in $h_a$ is $-\pi_a + p_a$. A gradient step therefore moves the logits by $\alpha(\boldsymbol\pi - \mathbf{p})$. For a soft-max policy, REINFORCE moves them by $\alpha\,G\,(\mathbf{e}_{A} - \mathbf{p})$, where $\mathbf{e}_A$ is the one-hot vector of the sampled action, weighted by the return. AlphaGo Zero replaces the single sampled action, weighted by its return, with the whole search distribution $\boldsymbol\pi$, unweighted: the search has already done the credit assignment, which is why the policy update has much lower variance than a policy gradient.
{{< /details >}}

{{< thm kind="exercise" label="ex:app-ips-variance" >}}
A website shows one of $K$ offers uniformly at random ($b(a) = 1/K$) and logs clicks $R \in \{0, 1\}$. The target policy $\pi$ always shows offer $1$, whose click probability is $p_1$. Compute the mean and variance of the importance-sampling estimate $X = \frac{\pi(A)}{b(A)}R$. How many logged visits are needed for a standard error of $p_1/10$ when $p_1 = 0.01$ and $K = 12$?
{{< /thm >}}

{{< details summary="Solution" >}}
$X = K$ if the logged offer was $1$ and it was clicked, and $X = 0$ otherwise, so $X = K\,B$ with $B$ Bernoulli with success probability $p_1/K$.

{{< marginnote >}}Mean and variance of $X = K\,\mathrm{Bernoulli}(p_1/K)$.{{< /marginnote >}}

```js
await show`With[{d = TransformedDistribution[K x, x \[Distributed] BernoulliDistribution[Subscript[p, 1]/K]]}, Simplify[{Mean[d], Variance[d]}]]`
```

$$
\bigl(\mathbb{E}X,\; \operatorname{Var}X\bigr) = \left\{p_1,\left(K-p_1\right) p_1\right\}
$$

The estimate is unbiased, but its variance $p_1(K - p_1) \approx K p_1$ grows linearly with the number of offers. With $n$ visits the standard error is $\sqrt{p_1(K - p_1)/n}$; setting it to $p_1/10$ gives $n = 100\,(K - p_1)/p_1 = 100 \times 11.99/0.01 \approx 120{,}000$ visits to estimate a one-step policy to 10% relative accuracy. For multi-step policies the ratios multiply along the trajectory, which is why high-confidence off-policy evaluation needs millions of interactions, and why the bounds, not the estimates, govern deployment.
{{< /details >}}
