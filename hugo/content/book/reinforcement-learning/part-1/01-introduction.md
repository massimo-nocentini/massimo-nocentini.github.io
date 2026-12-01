---
title: "The Reinforcement Learning Problem"
linkTitle: "Introduction"
weight: 10
label: "ch:intro"
---

{{< newthought "Nobody tells an infant" />}} which muscle to move. It moves anyway, and the world answers: a toy rattles, a hand reaches the mouth, the bottle comes or does not. Out of that stream of consequences it learns what to do. **Reinforcement learning**{{< index "reinforcement learning" >}} is the computational study of this kind of learning: an agent that acts, observes how good the outcome was, and adjusts its behavior so as to collect as much reward as possible over time.{{< cite "sutton2018" >}} This chapter fixes the vocabulary of everything that follows, shows on a small game the first temporal-difference update, and sketches the three historical threads that produced the field. The formal machinery (Markov decision processes, Bellman equations) waits for {{< xref "ch:mdp" "full" >}}.

## Learning from Evaluative Interaction {#sec:intro-rl}

Sutton and Barto open with a deliberately loose definition: reinforcement learning is learning *what to do*, a mapping from situations to actions, so as to maximize a numerical reward signal. Two features set the problem apart. First, the learner is never shown the right action; it must discover good actions by trying them, which is **trial-and-error search**. Second, an action may influence not only the reward that follows it but also the next situation, and through it every later reward: the consequences are **delayed**{{< index "delayed reward" >}}. Trial and error together with delayed reward are the two hallmarks the rest of the book keeps returning to.

The same name covers three things, and it pays to keep them apart: a *problem* (an agent interacting over time with an environment to achieve a goal), a *class of solution methods* that work well on it, and the *field* that studies both. Many confusions in the literature come from mixing a property of a method with a property of the problem. Sutton and Barto count any method that solves the problem well as a reinforcement learning method, including the dynamic programming of {{< xref "ch:dp" "full" >}}, which needs a complete model of the environment and learns nothing at all.

{{< definition note="The Reinforcement Learning Problem, Informally" label="def:intro-rl-problem" >}}
An **agent** and an **environment** interact at discrete times $t = 0, 1, 2, \dots$. At each step the agent observes a state $S_t$, selects an action $A_t$, and one step later receives a numerical reward $R_{t+1}$ and finds itself in a new state $S_{t+1}$. The agent's objective is to choose actions so as to maximize the reward it accumulates in the long run. The environment is not known in advance: the agent can sense it to some extent, can affect it through actions, and has a goal expressed only through the rewards.
{{< /definition >}}

Sensation, action and goal are the three ingredients that the Markov decision processes of {{< xref "ch:mdp" "full" >}} capture in their simplest non-trivial form, and that is why the book adopts them as its formal setting.

### Evaluative versus Instructive Feedback {#sec:intro-evaluative}

The contrast with **supervised learning**{{< index "supervised learning" >}} is the heart of the matter. A supervised learner receives, for each input, a label saying what the correct output would have been, *whatever output it actually produced*. That feedback is **instructive**. A reinforcement learner receives a reward that tells it how good the action it *took* was, and nothing about the actions it did not take. That feedback is **evaluative**{{< index "evaluative feedback" >}}: it depends entirely on the action chosen and does not say whether a better one existed. In interactive problems it is rarely possible to collect correct and representative examples of desired behavior for all the situations an agent will meet; in uncharted territory, the agent has only its own experience.

Nor is reinforcement learning a form of **unsupervised learning**, which looks for hidden structure in unlabeled data. Discovering structure in experience can help an agent, but by itself it does not maximize a reward signal. Sutton and Barto therefore treat reinforcement learning as a third paradigm of machine learning, alongside the other two.

### Exploration and Exploitation {#sec:intro-exploration}

Evaluative feedback creates a difficulty that has no counterpart in the other paradigms. To collect reward, the agent should repeat actions that have paid well in the past: it should **exploit**. But it only learns which actions pay well by trying actions it has not tried enough: it must **explore**. Neither can be pursued exclusively without failing at the task, and on a stochastic task every action must be tried many times before its average payoff is known reliably. This **exploration–exploitation dilemma**{{< index "exploration–exploitation dilemma" >}} gets a whole chapter in its simplest setting, a single situation with $k$ actions ({{< xref "ch:bandits" "full" >}}), and it returns whenever an agent must decide whether to trust its current estimates.

A last distinctive trait is that reinforcement learning studies the *complete* agent. Rather than isolating a subproblem such as classification or planning and asking how to solve it in the abstract, it starts from a goal-seeking agent embedded in an uncertain environment and asks which subproblems matter and why. The agent need not be a robot or an organism: a module monitoring a robot's battery, which issues commands to the rest of the robot, is an agent whose environment is the robot together with the robot's world.{{< sidenote >}}The book's examples range from a chess master, whose moves combine look-ahead with intuitive judgments of positions, to a refinery controller, a newborn gazelle learning to run, a trash-collecting robot deciding whether to recharge, and a person making breakfast. All share an active decision maker, uncertainty about the environment, delayed consequences, and a goal that can be judged by what the agent senses.{{< /sidenote >}}

## The Elements of a Reinforcement Learning System {#sec:intro-elements}

Besides agent and environment, four subelements recur in almost every system of the book. We introduce them with the notation that later chapters make precise.

1. A **policy**{{< index "policy" >}} is the agent's way of behaving: a mapping from states to actions, or more generally to probabilities of actions, written $\pi(a \mid s)$. It may be a lookup table, a simple function, or an elaborate search procedure. The policy alone determines behavior; everything else exists to improve it.
2. A **reward signal**{{< index "reward signal" >}} defines the goal. At each step the environment sends the agent one number $R_{t+1}$, and the agent's sole objective is to maximize the total reward it receives over the long run. Rewards are the immediate, defining features of the problem, analogous to pleasure and pain, and they are the primary basis for changing the policy.
3. A **value function**{{< index "value function" >}} says what is good in the long run. The value of a state is the total reward an agent can expect to accumulate from that state onward. In {{< xref "ch:mdp" "full" >}} this becomes $v_\pi(s) \doteq \mathbb{E}_\pi[G_t \mid S_t = s]$, with $G_t$ the (possibly discounted) sum of future rewards. A state with a low immediate reward may have a high value because good states regularly follow it, and conversely.
4. A **model**{{< index "model of the environment" >}} of the environment, optionally, predicts how the environment will respond: given a state and an action, the next state and reward, ultimately the dynamics $p(s', r \mid s, a)$. Models are used for **planning**{{< index "planning" >}}, that is, deciding by considering possible futures before experiencing them. Methods that use models are **model-based**; trial-and-error methods that do without are **model-free**.

The relation between rewards and values organizes the whole subject. Rewards are primary: without them there would be no values, and the only purpose of estimating values is to obtain more reward. Yet decisions are made on values, because the action that is best in the long run is the one leading to states of highest value, not of highest immediate reward. And values are hard to obtain. Rewards are given by the environment; values must be *estimated*, and re-estimated, from the sequences of observations an agent makes over its whole lifetime. Sutton and Barto call efficient value estimation the most important component of almost all the algorithms they study, and the central lesson of six decades of research.

### State, and What the Book Leaves Out {#sec:intro-scope}

Policy, value function and model all take the **state**{{< index "state" >}} as input. Formally, state is defined by the Markov property in {{< xref "ch:mdp" "full" >}}; informally it is whatever information the agent has about its environment at a given time, produced by some preprocessing that we treat as part of the environment. The book deliberately does not study how to construct or learn that signal (except for a glance in {{< xref "ch:frontiers" "full" >}}): it asks what to do *given* the state, not how to perceive it. That is a choice of focus, not a judgment that representation is unimportant.

## Value Functions versus Evolutionary Search {#sec:intro-evolution}

Value functions are not the only route to good behavior. **Evolutionary methods**{{< index "evolutionary methods" >}}, such as genetic algorithms, genetic programming or simulated annealing, never estimate a value. They run many fixed policies, each for an extended period against its own copy of the environment, keep those that collect the most reward together with random variations of them, and repeat. When the space of policies is small or well structured, or when plenty of time is available, this works; it also copes well when the agent cannot sense the full state.

The objection is not that evolutionary search fails but that it wastes information. It treats each policy as a black box scored by its total reward, ignoring three facts that the reinforcement learning problem hands us for free: that a policy is a function from *states* to actions, which states a policy actually visited, and which actions it took there. A policy that wins a game is credited as a whole, including for moves that were blunders and even for moves it would have made in states never reached. A value-based learner instead evaluates individual states during play, and so assigns credit at the level where decisions are made. This **credit assignment problem**{{< index "credit assignment problem" >}} (how to distribute the merit of an outcome among the many decisions that led to it) is, in one form or another, what every method of the book addresses. Policy-gradient methods ({{< xref "ch:pg" "full" >}}) do search policy space directly, but they too exploit the state–action structure of the problem, and their best versions use a learned value function as a critic.

## Tic-Tac-Toe: A First Temporal-Difference Method {#sec:intro-tictactoe}

Take the child's game of tic-tac-toe, played against an *imperfect* opponent who sometimes errs; treat draws and losses as equally bad. How can a player learn to exploit the opponent's weaknesses and win as often as possible?

The classical answers do not fit. The **minimax** solution of game theory assumes an opponent who plays perfectly, so it would avoid positions from which it *could* lose, even positions from which this opponent always loses. Dynamic programming can compute the best reply to any opponent, but it needs the opponent's complete specification: the probability of each move in each position. We do not have it. We could estimate it by playing many games and then plan, which is essentially the model-based route of {{< xref "ch:planning" "full" >}}. An evolutionary method would hill-climb in the space of policies, scoring each by its winning frequency over many games. The value-function method does something simpler and, in a precise sense, more economical.

We play X. Set up a table with one number $V(s)$ per board position $s$, our current estimate of the probability of winning from $s$. Positions with three Xs in a row get $V(s) = 1$; positions with three Os in a row, or a full board, get $V(s) = 0$; all others start at $0.5$. To move, we look at every position our legal moves would produce and pick, most of the time, the one with the highest value: a **greedy** move. Occasionally we pick one of the others at random, an **exploratory move**{{< index "exploratory move" >}}, so as to see positions we would otherwise never meet. After each greedy move we *back up* value: the estimate of the position before the move is moved a fraction of the way toward the estimate of the position after it. With $S_t$ the position after our previous move and $S_{t+1}$ the position after our current greedy move,

$$
V(S_t) \leftarrow V(S_t) + \alpha\bigl[V(S_{t+1}) - V(S_t)\bigr], \label{eq:intro-td-update}
$$

where the **step-size parameter**{{< index "step-size parameter" >}} $\alpha \in (0, 1]$ sets the rate of learning. The change is driven by the difference between the estimates at two successive times, hence the name **temporal-difference learning**{{< index "temporal-difference learning" >}}. Note what the positions are: boards *after our move and before the opponent's reply*. Values of such **afterstates**{{< index "afterstate" >}} are convenient precisely because we know the rules of the game, so we can compute the afterstate of each of our moves, while the opponent's reply remains the unknown part of the environment.

{{< thm kind="algorithm" note="Tabular TD Learning of Winning Probabilities for Tic-Tac-Toe" label="alg:intro-tictactoe" >}}
**Parameters:** step size $\alpha \in (0, 1]$; exploration probability $\varepsilon \in [0, 1)$.

**Initialization:** for every afterstate $s$, set $V(s) \leftarrow 1$ if X has three in a row, $V(s) \leftarrow 0$ if O has three in a row or the board is full, and $V(s) \leftarrow 0.5$ otherwise.

**Loop** for each game:

1. Let $S$ be undefined (no previous afterstate yet).
2. **Loop** for each of our turns until the game ends:
   - Wait for the opponent's move (if any) and list the afterstates $s'$ reachable by our legal moves.
   - With probability $1 - \varepsilon$ choose the move whose afterstate maximizes $V(s')$ (ties at random): a *greedy* move. Otherwise choose a move uniformly at random among the others: an *exploratory* move.
   - If the move was greedy and $S$ is defined, update $V(S) \leftarrow V(S) + \alpha\bigl[V(S') - V(S)\bigr]$, where $S'$ is the chosen afterstate.
   - Set $S \leftarrow S'$.
3. When the game ends after the opponent's move, the final board is a terminal position $S'$ with value $1$ or $0$; update $V(S)$ toward it as in step 2.
{{< /thm >}}

Two features deserve emphasis. The player has a model of *the game* (it can foresee the board each of its moves produces), but none of *the opponent*: with respect to the opponent it is model-free. And it learns during play, from every greedy move, rather than from the final outcome only.

### How Large Is the Table? {#sec:intro-table-size}

Tabular methods need one entry per state, so it is worth knowing how many there are. The kernel can enumerate every position reachable from the empty board under the rules (X moves first, play stops at a win or a full board) and count those that follow a move of X, the afterstates our player evaluates.

{{< marginnote >}}The eight winning lines (three rows, three columns, two diagonals), as triples of cell indices; cells are numbered $1$ to $9$ row by row.{{< /marginnote >}}

```js
const tttLines = await show`{{1, 2, 3}, {4, 5, 6}, {7, 8, 9}, {1, 4, 7}, {2, 5, 8}, {3, 6, 9}, {1, 5, 9}, {3, 5, 7}}`
```

$$
L = \left(
\begin{array}{ccc}
 1 & 2 & 3 \\
 4 & 5 & 6 \\
 7 & 8 & 9 \\
 1 & 4 & 7 \\
 2 & 5 & 8 \\
 3 & 6 & 9 \\
 1 & 5 & 9 \\
 3 & 5 & 7 \\
\end{array}
\right)
$$

{{< marginnote >}}A board is a vector of nine entries in $\{1, -1, 0\}$ for X, O and empty. Its successors, given the list $L$ of lines: none if some line sums to $\pm 3$ (a win) or the board is full; otherwise one board per empty cell, filled by X ($1$) when the two counts are equal and by O ($-1$) otherwise.{{< /marginnote >}}

```js
const tttSucc = await show`Function[{b, L}, If[AnyTrue[L, Function[l, Abs[Total[b[[l]]]] == 3]] || FreeQ[b, 0], {}, Map[Function[i, ReplacePart[b, i -> If[Total[b] == 0, 1, -1]]], Flatten[Position[b, 0]]]]]`
```

$$
\begin{aligned}
\operatorname{succ} = {} & \{b,L\}\mapsto \text{If}[\text{AnyTrue}[L,l\mapsto | \text{Total}[b[[l]]]| =3]\lor \text{FreeQ}[b,0], \\ &\qquad \{\},(i\mapsto \text{ReplacePart}[b,i\to \text{If}[\text{Total}[b]=0,1,-1]]) \\ &\qquad \text{/@}\text{Flatten}[\text{Position}[b,0]]]
\end{aligned}
$$

{{< marginnote >}}Breadth-first generation from the empty board: the number of distinct positions after $0, 1, \dots, 9$ moves.{{< /marginnote >}}

```js
const tttPlies = await show`Map[Length, NestList[Function[s, Union[Flatten[Map[Function[b, ${tttSucc}[b, ${tttLines}]], s], 1]]], {ConstantArray[0, 9]}, 9]]`
```

$$
\bigl(\#\text{positions after } k \text{ moves}\bigr)_{k = 0}^{9} = \{1,9,72,252,756,1260,1520,1140,390,78\}
$$

{{< marginnote >}}All positions, and the X-afterstates among them: those after an odd number of moves, which have one more X than O.{{< /marginnote >}}

```js
await show`{Total[${tttPlies}], Total[${tttPlies}[[2 ;; ;; 2]]]}`
```

$$
(\#\text{positions},\ \#\text{X-afterstates}) = \{5478,2739\}
$$

A table of a few thousand numbers is tiny, which is why tic-tac-toe can be learned by a lookup table in a few thousand games. Backgammon's $10^{20}$ states, or the $10^{170}$ legal positions of Go, are another matter, and they are why Part II of the book replaces tables by parameterized functions.

### What the Update Converges To {#sec:intro-td-convergence}

The book states without proof that, with a step size decreasing appropriately over time and a fixed opponent, the table converges to the true winning probabilities of our best play, and the greedy moves become optimal against that opponent. The deterministic core of the statement is easy to see. Fix the policy we follow at our moves and let $P(s' \mid s)$ be the probability that afterstate $s$ is followed by afterstate (or terminal position) $s'$, which combines the opponent's reply and our own choice. The *expected* update of $V(s)$ is $\alpha\bigl[\sum_{s'} P(s' \mid s) V(s') - V(s)\bigr]$, which vanishes exactly when

$$
V(s) = \sum_{s'} P(s' \mid s)\, V(s') \qquad \text{for every nonterminal } s, \label{eq:intro-fixed-point}
$$

with $V = 1$ on wins and $V = 0$ on draws and losses. These equations say that $V(s)$ is the probability of winning from $s$ under the policy, and they have a unique solution: a game cannot revisit a position, so the afterstates can be ordered so that each points only to later ones, and {{< eqref "eq:intro-fixed-point" >}} is solved by backward induction from the end of the game.

{{< proposition note="Expected TD Iteration on an Acyclic Game" label="prop:intro-acyclic" >}}
Let $\mathbf{v}$ collect the values of the $m$ nonterminal afterstates, let $\mathbf{P}$ be the $m \times m$ matrix of transition probabilities among them and $\mathbf{b}$ the vector of one-step probabilities of reaching a winning terminal position. Applying the expected update to all states at once,

$$
\mathbf{v}_{n+1} = \mathbf{v}_n + \alpha\bigl(\mathbf{b} + \mathbf{P}\mathbf{v}_n - \mathbf{v}_n\bigr) = \mathbf{M}\mathbf{v}_n + \alpha\mathbf{b}, \qquad \mathbf{M} = (1 - \alpha)\mathbf{I} + \alpha\mathbf{P},
$$

converges from every initial table to the unique solution $\mathbf{v}_\infty = (\mathbf{I} - \mathbf{P})^{-1}\mathbf{b}$ of {{< eqref "eq:intro-fixed-point" >}} if and only if $0 < \alpha < 2$.
{{< /proposition >}}

{{< proof >}}
Order the afterstates so that transitions only go forward in the game. Then $\mathbf{P}$ is strictly upper triangular, hence nilpotent, and $\mathbf{M}$ is upper triangular with every diagonal entry equal to $1 - \alpha$; all its eigenvalues are $1 - \alpha$. The error $\mathbf{e}_n = \mathbf{v}_n - \mathbf{v}_\infty$ obeys $\mathbf{e}_{n+1} = \mathbf{M}\mathbf{e}_n$, and $\mathbf{M}^n \to \mathbf{0}$ if and only if the spectral radius $\lvert 1 - \alpha \rvert$ is less than one. Since $\mathbf{I} - \mathbf{P}$ is unit upper triangular it is invertible, which gives existence and uniqueness of $\mathbf{v}_\infty$.
{{< /proof >}}

The real algorithm updates one sampled state at a time, with sampled successors; making that step rigorous needs the stochastic-approximation conditions on $\alpha$ of {{< xref "thm:toolkit-robbins-monro" "full" >}}, and is the business of {{< xref "ch:td" "full" >}}. Here we check the proposition on the smallest interesting game.

### In Wolfram Language {#sec:intro-wl-td}

Consider two nonterminal afterstates $a \to b$. From $a$, the opponent blunders with probability $p$ and our greedy reply wins; otherwise our greedy reply leads to $b$. From $b$ the opponent blunders with probability $q$ and we win; otherwise the game is drawn. The expected update is a map of the pair $(V_a, V_b)$.

{{< marginnote >}}The expected TD update $U$ of the pair $(V_a, V_b)$: $a$ is pulled toward $p \cdot 1 + (1-p)V_b$, and $b$ toward $q \cdot 1 + (1 - q) \cdot 0$.{{< /marginnote >}}

```js
const ttExpected = await show`Function[{va, vb}, {va + \[Alpha] (p + (1 - p) vb - va), vb + \[Alpha] (q - vb)}]`
```

$$
U = \{\text{va},\text{vb}\}\mapsto \{\text{va}+\alpha  (p+(1-p) \text{vb}-\text{va}),\text{vb}+\alpha  (q-\text{vb})\}
$$

{{< marginnote >}}Its fixed point is the winning probability of the greedy policy, $V_b = q$ and $V_a = p + (1-p)q$.{{< /marginnote >}}

```js
const ttFixed = await show`Solve[${ttExpected}[Subscript[V, a], Subscript[V, b]] == {Subscript[V, a], Subscript[V, b]}, {Subscript[V, a], Subscript[V, b]}]`
```

$$
(V_a, V_b) = \left\{\left\{V_a\to p+q-p q,V_b\to q\right\}\right\}
$$

{{< marginnote >}}The iteration matrix $\mathbf{M} = (1-\alpha)\mathbf{I} + \alpha\mathbf{P}$, with $\mathbf{P}$ strictly upper triangular because $b$ never leads back to $a$.{{< /marginnote >}}

```js
const ttM = await show`(1 - \[Alpha]) IdentityMatrix[2] + \[Alpha] {{0, 1 - p}, {0, 0}}`
```

$$
\mathbf{M} = \left(
\begin{array}{cc}
 1-\alpha  & (1-p) \alpha  \\
 0 & 1-\alpha  \\
\end{array}
\right)
$$

{{< marginnote >}}$\mathbf{M}$ has the single eigenvalue $1 - \alpha$, whatever the opponent.{{< /marginnote >}}

```js
await show`Eigenvalues[${ttM}]`
```

$$
\operatorname{eig}\mathbf{M} = \{1-\alpha ,1-\alpha \}
$$

{{< marginnote >}}Iterate the expected update $n$ times in closed form, $\mathbf{M}^n\mathbf{v}_0 + \sum_{j<n}\mathbf{M}^j\alpha\mathbf{b}$, and let $n \to \infty$: the initial table is forgotten.{{< /marginnote >}}

```js
await show`FullSimplify[Limit[MatrixPower[${ttM}, n] . {Subscript[V, a], Subscript[V, b]} + Sum[MatrixPower[${ttM}, j] . (\[Alpha] {p, q}), {j, 0, n - 1}], n -> Infinity, Assumptions -> 0 < \[Alpha] < 1 && 0 < p < 1 && 0 < q < 1]]`
```

$$
\lim_{n\to\infty}(V_a, V_b)_n = \{p+q-p q,q\}
$$

### The Update as a Recency-Weighted Average {#sec:intro-recency}

Unrolling {{< eqref "eq:intro-td-update" >}} for a single state that receives targets $T_1, T_2, \dots$ (the successive values $V(S_{t+1})$ it is pulled toward) shows what a constant step size does: after $n$ updates the estimate is $(1-\alpha)^n V_0 + \sum_{i=1}^n \alpha(1-\alpha)^{n-i}T_i$, a weighted average in which the initial guess and old targets fade geometrically. {{< xref "ch:bandits" "full" >}} proves that the weights sum to one and studies the bias and variance this causes; it is the reason a constant-$\alpha$ player keeps adapting to an opponent who slowly changes style, while a step size decreasing to zero would eventually freeze.

{{< marginnote >}}Three constant-$\alpha$ updates toward symbolic targets $T_1, T_2, T_3$ from $V_0$: the weights are $(1-\alpha)^3$ and $\alpha(1-\alpha)^{3-i}$.{{< /marginnote >}}

```js
await show`Collect[Expand[Fold[Function[{v, g}, v + \[Alpha] (g - v)], Subscript[V, 0], {Subscript[T, 1], Subscript[T, 2], Subscript[T, 3]}]], {Subscript[V, 0], Subscript[T, 1], Subscript[T, 2], Subscript[T, 3]}, Factor]`
```

$$
V_3 = (-1+\alpha )^2 \alpha  T_1-(-1+\alpha ) \alpha  T_2+\alpha  T_3-(-1+\alpha )^3 V_0
$$

### Lessons of the Example {#sec:intro-lessons}

The tic-tac-toe player already shows most of what makes reinforcement learning distinctive. It learns while interacting with its environment (the opponent). It has a clear goal, and good play requires foresight: against a short-sighted opponent it learns to set multi-move traps. Yet it achieves the *effects* of look-ahead without a model of the opponent and without any explicit search over move sequences: the backed-up values carry the information that planning would compute.

The example is also misleadingly small, and the book is careful to say in which ways. Reinforcement learning does not need an adversary (a "game against nature" will do), nor episodes with reward only at the end, nor even discrete time. It does not need a small state set: Tesauro combined essentially this update with a neural network to play backgammon, which has about $10^{20}$ states, far beyond what any player can visit.{{< sidenote >}}TD-Gammon{{< cite "tesauro1995" >}} learned from self-play to a level comparable to the best human players; {{< xref "ch:applications" "full" >}} tells the story. Whenever states are too many to visit, generalization from visited to unvisited states becomes the crux, and this is where supervised learning methods, neural networks among them, enter reinforcement learning ({{< xref "ch:vfa" "full" >}}).{{< /sidenote >}} It does not require starting from scratch: prior knowledge can be built into the values, the features or the policy. It does not need the true state either; parts of it may be hidden. Finally, reinforcement learning works at every level of a system, from motor commands to choices among whole problem-solving procedures.

## Three Threads of History {#sec:intro-history}

The modern field formed in the late 1980s when three largely independent threads came together.

The first, **trial-and-error learning**, comes from the psychology of animal learning. Its classic statement is Thorndike's *Law of Effect*: responses followed by satisfaction become more firmly connected with the situation, those followed by discomfort less so.{{< cite "thorndike1911" >}} The law is *selectional* (it tries alternatives and keeps the better) and *associative* (it ties choices to situations), the two features of every method in the book.{{< sidenote >}}Turing's 1948 design of a "pleasure–pain system", the SNARC analog machine described in Minsky's 1954 dissertation, Michie's matchbox tic-tac-toe learner MENACE (1961–63) and the BOXES pole-balancer of Michie and Chambers (1968) are early machine embodiments. Minsky's "Steps Toward Artificial Intelligence" named the *credit-assignment problem*.{{< cite "minsky1961" >}} In the 1960s and 1970s much of this work drifted toward supervised pattern recognition, and genuine trial-and-error learning survived mainly in learning automata (Tsetlin), in Holland's classifier systems, and in Klopf's insistence on the "hedonic" side of learning, which led Barto and Sutton to the subject.{{< /sidenote >}}

The second thread is **optimal control**. In the mid-1950s Bellman and others extended Hamilton–Jacobi theory using the state of a dynamical system and a value (or "optimal return") function, obtaining a functional equation now called the *Bellman equation*; the methods solving it are **dynamic programming**{{< index "dynamic programming" >}}, and Bellman's discrete stochastic version is the Markov decision process.{{< cite "bellman1957" >}} Howard introduced policy iteration in 1960.{{< cite "howard1960" >}} Dynamic programming suffers from Bellman's *curse of dimensionality* (cost exponential in the number of state variables) but remains the only general method for stochastic optimal control. For decades it was seen as an offline computation on an exact model, running backwards in time, and its link with learning, which must run forwards, was slow to be recognized.

The third and smallest thread is **temporal-difference learning**: learning driven by the difference between successive estimates of the same quantity. Its roots are in the psychology of *secondary reinforcers*, stimuli that acquire value by being paired with primary ones. Samuel's checkers player (1959) was the first program to use the idea, inspired by Shannon's suggestion that a chess program could improve its evaluation function online.{{< cite "samuel1959" >}} Witten proposed what is now called tabular TD(0) as part of an adaptive controller in 1977,{{< cite "witten1977" >}} Barto, Sutton and Anderson combined TD learning with trial-and-error learning in the actor–critic architecture,{{< cite "barto1983" >}} and Sutton separated TD learning from control and treated it as a general prediction method, introducing TD($\lambda$).{{< cite "sutton1988" >}}

The threads were tied together in 1989 by Watkins's **Q-learning**, which joined temporal differences to the dynamic programming of MDPs;{{< cite "watkins1989" >}} TD-Gammon's success in 1992 brought wide attention. Since the first edition of the book, a further connection has grown into its own subfield: the activity of dopamine neurons in the brain closely resembles a TD error ({{< xref "ch:brain" "full" >}}).

### After 2018 {#sec:intro-after-2018}

The second edition of the book went to press as deep reinforcement learning was taking off; its last chapters already describe the Atari-playing DQN and AlphaGo. Since then reinforcement learning has moved from games to the training of general-purpose AI systems.{{< sidenote >}}**Beyond Sutton and Barto (2018).** AlphaZero (Silver et al., *Science*, 2018) learned chess, shogi and Go from self-play alone with one algorithm.{{< cite "silver2018" >}} *Reinforcement learning from human feedback* (RLHF) fits a reward model to human comparisons of behavior and optimizes a policy against it (Christiano et al., 2017);{{< cite "christiano2017" >}} applied to GPT-3, it produced InstructGPT (Ouyang et al., 2022),{{< cite "ouyang2022" >}} the template for aligning chat language models. In 2025 DeepSeek-R1 showed that RL with automatically checkable rewards (correct answers to mathematics and coding problems) can by itself elicit long chains of reasoning in a language model (Guo et al., *Nature*, 2025).{{< cite "deepseekai2025" >}}{{< /sidenote >}} These developments rest on the ideas of the book (policy gradients, value baselines, exploration, the reward signal as the definition of the goal); RLHF and its successors are treated in {{< xref "sec:pg-llm" "full" >}}, and the other developments in {{< xref "ch:applications" "full" >}} and {{< xref "ch:frontiers" "full" >}}. They also make one of the book's warnings concrete: an agent maximizes the reward it is given, not the one its designer meant, and with a learned reward model the gap between the two can be exploited.

## A Map of the Book {#sec:intro-roadmap}

The book is built around a few ideas that recur in every chapter, and it is worth naming them before the details begin.

- **Value functions and Bellman equations.** Almost every method estimates $v_\pi$, $q_\pi$, $v_*$ or $q_*$, and the Bellman equations of {{< xref "ch:mdp" "full" >}} express each value in terms of the values of successor states.
- **Generalized policy iteration.** Evaluation of the current policy and its improvement by acting greedily with respect to the values interact until both stabilize ({{< xref "sec:dp-gpi" "full" >}}). Dynamic programming, Monte Carlo, TD, planning and actor–critic methods are all instances.
- **Sampling and bootstrapping.** An update may use a full expectation over successors (dynamic programming) or a sample (Monte Carlo, TD), and it may wait for the actual return (Monte Carlo) or *bootstrap* from the current estimate of the next state's value (dynamic programming, TD). The tic-tac-toe rule {{< eqref "eq:intro-td-update" >}} samples *and* bootstraps.
- **On- and off-policy learning.** One may learn about the policy that generates the data, or about another one, typically the greedy policy, from data produced by an exploratory one.
- **From tables to approximation.** Part I stores one number per state; Part II replaces tables with parameterized functions $\hat v(s, \mathbf{w})$, which brings generalization and new instabilities.

**Part I, tabular methods.** {{< xref "ch:bandits" "full" >}} isolates evaluative feedback and exploration in a single-state problem. {{< xref "ch:mdp" "full" >}} defines the full problem, returns, value functions and Bellman equations. {{< xref "ch:dp" "full" >}} solves it with a perfect model; {{< xref "ch:mc" "full" >}} learns from complete episodes without a model; {{< xref "ch:td" "full" >}} combines the two ideas into TD learning, Sarsa and Q-learning. {{< xref "ch:nstep" "full" >}} interpolates between Monte Carlo and one-step TD, and {{< xref "ch:planning" "full" >}} unifies learning and planning with learned models, up to Monte Carlo tree search.

**Part II, approximate methods.** {{< xref "ch:vfa" "full" >}} develops prediction with function approximation (gradient and semi-gradient methods, linear features, neural networks), {{< xref "ch:control-approx" "full" >}} extends it to control and to the average-reward setting, and {{< xref "ch:offpolicy-approx" "full" >}} confronts the instability of off-policy learning with approximation, the "deadly triad". {{< xref "ch:traces" "full" >}} unifies the $n$-step ideas through eligibility traces and the $\lambda$-return, and {{< xref "ch:pg" "full" >}} learns parameterized policies directly, with the policy-gradient theorem and actor–critic methods.

**Part III, looking deeper.** {{< xref "ch:brain" "full" >}} relates the algorithms to animal learning and to the dopamine system, {{< xref "ch:applications" "full" >}} studies landmark applications from TD-Gammon to AlphaGo Zero, and {{< xref "ch:frontiers" "full" >}} surveys open problems. The appendix, {{< xref "app:toolkit" "full" >}}, collects the mathematical results used throughout: contraction mappings, stochastic approximation and stationary distributions of Markov chains.

The next chapter starts where Sutton and Barto start: with the simplest setting in which evaluative feedback and the need to explore can be studied in isolation, a single situation with $k$ actions and no delayed consequences.

## Exercises {#sec:intro-exercises}

{{< thm kind="exercise" label="ex:intro-selfplay" >}}
**Self-play** (Sutton and Barto, Exercise 1.1). Suppose the tic-tac-toe learner plays against a copy of itself, both sides learning. What happens? Does it learn a different policy from the one it learns against a fixed imperfect opponent?
{{< /thm >}}

{{< details summary="Solution" >}}
Against a fixed opponent the environment is stationary and the values converge to winning probabilities *against that opponent*; the policy exploits its specific mistakes. In self-play the opponent is the learner itself, so the environment changes as learning proceeds and neither side's mistakes persist. If both sides keep exploring and their values settle, the natural limit is a pair of mutually best responses, which for a finite, two-player zero-sum game of perfect information is minimax play: in tic-tac-toe a policy that never loses, with every game a draw. The learned policy is therefore different: it is safe against any opponent but no longer exploits a weak one, because it never met one. (Convergence of self-play is not guaranteed in general games; TD-Gammon and AlphaZero show that in practice it can work very well.) Note also that with draws and losses scored alike, the values are winning probabilities, so a minimax-like learner would value most positions near $0$; scoring a draw as $1/2$ would make the learned values more informative.
{{< /details >}}

{{< thm kind="exercise" label="ex:intro-symmetry" >}}
**Symmetries** (Exercise 1.2). Many tic-tac-toe positions are equivalent under the eight rotations and reflections of the board. How could the learner exploit this? Should it, if the opponent does not play symmetrically?
{{< /thm >}}

{{< details summary="Solution" >}}
Store one value per *equivalence class* of positions (map each board to a canonical representative before looking up or updating $V$). Every update then improves the estimate of up to eight positions at once, the table is about eight times smaller, and learning is correspondingly faster: this is the simplest instance of generalization, which {{< xref "ch:vfa" "full" >}} develops with function approximation. But the values we learn are winning probabilities *against this opponent*. If the opponent's behavior is not symmetric (say it always blocks threats on the left column but misses them on the right), two symmetric positions have different true values, and tying them together introduces bias: the learner would average the two and could no longer exploit the asymmetry. Symmetry of the rules does not imply symmetry of the values; only symmetry of the whole environment, opponent included, does.

{{< marginnote >}}The eight symmetries of the square as permutations of the cells: the identity, the two reflections and the half-turn, each composed with the transposition.{{< /marginnote >}}

```js
const tttPerms = await show`Flatten /@ Flatten[Table[f[g[Partition[Range[9], 3]]], {g, {Identity, Transpose}}, {f, {Identity, Reverse, Map[Reverse], Composition[Reverse, Map[Reverse]]}}], 1]`
```

$$
\bigl(\sigma(1), \dots, \sigma(9)\bigr)_{\sigma} = \left(
\begin{array}{ccccccccc}
 1 & 2 & 3 & 4 & 5 & 6 & 7 & 8 & 9 \\
 7 & 8 & 9 & 4 & 5 & 6 & 1 & 2 & 3 \\
 3 & 2 & 1 & 6 & 5 & 4 & 9 & 8 & 7 \\
 9 & 8 & 7 & 6 & 5 & 4 & 3 & 2 & 1 \\
 1 & 4 & 7 & 2 & 5 & 8 & 3 & 6 & 9 \\
 3 & 6 & 9 & 2 & 5 & 8 & 1 & 4 & 7 \\
 7 & 4 & 1 & 8 & 5 & 2 & 9 & 6 & 3 \\
 9 & 6 & 3 & 8 & 5 & 2 & 7 & 4 & 1 \\
\end{array}
\right)
$$

{{< marginnote >}}The eight permutations are distinct, so the group of the square acts with eight elements.{{< /marginnote >}}

```js
await show`Length[Union[${tttPerms}]]`
```

$$
\#\text{symmetries} = 8
$$

{{< marginnote >}}Map every legal position to the lexicographically smallest of its eight images and count the distinct canonical forms: the classes a symmetric table needs.{{< /marginnote >}}

```js
await show`Length[Union[Map[Function[b, First[Sort[Map[Function[p, b[[p]]], ${tttPerms}]]]], Union @@ NestList[Function[s, Union[Flatten[Map[Function[b, ${tttSucc}[b, ${tttLines}]], s], 1]]], {ConstantArray[0, 9]}, 9]]]]`
```

$$
\#\text{classes} = 765
$$


Symmetry reduces the $5478$ positions of {{< xref "sec:intro-table-size" "full" >}} to $765$ classes, a factor close to the ideal eight (positions with symmetries of their own, such as the empty board, have fewer than eight distinct images).
{{< /details >}}

{{< thm kind="exercise" label="ex:intro-greedy" >}}
**Greedy play** (Exercise 1.3). Suppose the learner always makes the greedy move. Might it play better or worse than an exploring player? What can go wrong?
{{< /thm >}}

{{< details summary="Solution" >}}
A purely greedy learner updates only the values of positions its current preferences lead to. If a good move initially looks bad (its afterstate starts at $0.5$ like all others, and an early unlucky game lowers it), the learner may never play it again, so its value is never corrected: the estimate stays wrong exactly where being right would matter. The learner then settles into a policy that is self-consistent but suboptimal. It can do better than an exploring player in the short run, since it never wastes moves, and in the long run too if its first impressions happen to be right; in general it will do worse, because the cost of exploration is bounded while the cost of never discovering the best move grows with the number of games. {{< xref "ch:bandits" "full" >}} quantifies this on the $k$-armed testbed, where a greedy method finds the best action in only about a third of the problems. Optimistic initial values (starting every nonterminal value above any achievable winning probability) are one way to make a greedy learner explore.
{{< /details >}}

{{< thm kind="exercise" label="ex:intro-exploration" >}}
**Learning from exploration** (Exercise 1.4). Suppose updates are also made after exploratory moves and the step size is reduced appropriately, while exploration continues with probability $\varepsilon$. To which values does the table converge, compared with learning only from greedy moves? Which set is better to learn, and which gives more wins? Answer in the two-afterstate game of {{< xref "sec:intro-wl-td" "full" >}}, assuming that at the position reached from $a$ we may move to $b$ (later win probability $q$) or, exploring, to $b'$ (later win probability $\tilde q < q$).
{{< /thm >}}

{{< details summary="Solution" >}}
Learning only from greedy moves, the target of $V(a)$ is always the value of the greedy successor, so the table estimates the winning probabilities of the *greedy* policy, here $V(a) = p + (1-p)q$. Learning from all moves, the target is the value of whichever successor was actually chosen, so the table estimates the winning probabilities of the *$\varepsilon$-greedy policy actually followed*:

{{< marginnote >}}Fixed point of the expected update when exploratory moves (probability $\varepsilon$) are learned from too.{{< /marginnote >}}

```js
await show`Collect[Subscript[V, a] /. First[Solve[Subscript[V, a] == Subscript[V, a] + \[Alpha] (p + (1 - p) ((1 - \[Epsilon]) q + \[Epsilon] OverTilde[q]) - Subscript[V, a]), Subscript[V, a]]], \[Epsilon], Factor]`
```

$$
V_a = p+q-p q+(-1+p) \epsilon  \left(q-\tilde{q}\right)
$$

The difference $(1-p)\varepsilon(q - \tilde q)$ is the price of exploring. This is exactly the distinction between *off-policy* and *on-policy* learning ({{< xref "ch:td" "full" >}}): the first set of values (Q-learning-like) describes the best policy and is the right one to *act greedily on*, while the second (Sarsa-like) describes the behavior actually followed. If exploration continues, the on-policy values are more accurate predictions of what will happen and can lead to safer choices, avoiding positions where an exploratory slip is costly (the cliff-walking example of {{< xref "ch:td" "full" >}}); if exploration is eventually turned off, the greedy values give more wins.
{{< /details >}}

{{< thm kind="exercise" label="ex:intro-improvements" >}}
**Other improvements** (Exercise 1.5). Suggest ways to improve the tic-tac-toe learner, and a better way to solve the problem as posed.
{{< /thm >}}

{{< details summary="Solution" >}}
Several improvements anticipate later chapters. (i) Initialize the values with prior knowledge, for instance $0.5$ adjusted by simple features such as open lines, instead of a uniform guess. (ii) Exploit symmetries ({{< xref "ex:intro-symmetry" "full" >}}) or, more generally, features that let one update generalize to similar positions ({{< xref "ch:vfa" "full" >}}). (iii) Back up value along the whole game rather than one step at a time, with $n$-step returns or eligibility traces ({{< xref "ch:nstep" "full" >}}, {{< xref "ch:traces" "full" >}}), so that a win propagates to early moves in one game instead of many. (iv) Learn a model of the opponent (the frequency of each reply in each position) and use it to plan: in the limit this is the "estimate a model, then apply dynamic programming" approach the chapter mentions, and with the model one can also replay simulated games, as Dyna does ({{< xref "ch:planning" "full" >}}). (v) Make exploration smarter than uniform, for example by preferring moves whose values are uncertain ({{< xref "ch:bandits" "full" >}}), and decay it over time if the opponent is stationary.

As for a better solution of the problem as posed: since the game tree is small (the counts of {{< xref "sec:intro-table-size" "full" >}}), the model-based route is attractive. Play enough games to estimate the opponent's move probabilities in the positions that matter, then compute the optimal reply by backward induction over the tree; positions never seen can be handled with an optimistic or a minimax assumption. With a stationary opponent this uses each game's information more efficiently than one-step TD updates, which is the trade-off between model-based and model-free methods studied in {{< xref "ch:planning" "full" >}}.
{{< /details >}}
