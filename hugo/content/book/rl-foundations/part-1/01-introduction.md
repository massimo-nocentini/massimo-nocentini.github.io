---
title: "Sequential Decisions"
linkTitle: "Sequential Decisions"
weight: 10
label: "ch:intro"
---

{{< newthought "Reinforcement learning is the discipline" />}} of learning to act when decisions are made in sequence: each choice changes the situation in which the next one is made, so a decision maker must weigh its immediate effect against its consequences for everything that follows.{{< cite "mannor2025" >}} The name comes from psychology, where it meant learning by trial and error, but the field's mathematical roots are in optimal control and operations research, and its methods today are those of machine learning; the same ideas have also been called approximate or neuro-dynamic programming.{{< cite "bertsekas1996,sutton2018" >}} This chapter introduces the central model, the Markov decision process, discusses the modeling choices it embodies, and outlines the book.

## Why Reinforcement Learning {#sec:intro-why}

The field's most visible successes are games requiring long-horizon planning. Samuel's checkers program learned to play at a strong amateur level in the 1950s with several of the ingredients of modern reinforcement learning;{{< cite "samuel1959" >}} Tesauro's TD-Gammon learned backgammon by playing against itself with temporal-difference learning and a small neural network, and found opening moves that experts later adopted;{{< cite "tesauro1995" >}} DeepMind's AlphaGo and AlphaZero defeated the best human and computer players of Go and chess, combining self-play, deep networks and tree search;{{< cite "silver2016,silver2018" >}} and the deep Q-network learned dozens of Atari games from raw pixels and the score alone.{{< cite "mnih2015" >}} Robotics followed, learning control directly from sensor data, and most recently reinforcement learning became a key step in fine-tuning large language models — to follow human preferences and to reason.{{< cite "ouyang2022,deepseekai2025" >}} The implementations differ enormously; the models and algorithmic ideas underneath are surprisingly few, and they are the subject of this book.

## The Markov Decision Process {#sec:intro-mdp}

An **agent** interacts with an **environment** in discrete steps. The **Markov decision process** (MDP) describes the environment by four components:{{< cite "puterman1994" >}}

1. **States.** The state contains all the information needed to predict the future; the agent observes it.
2. **Actions.** At each step the agent chooses an action.
3. **Rewards.** Each step yields a numerical reward that depends on the state and the action; the agent wants to collect as much as possible over time.
4. **Dynamics.** The next state depends on the current state and action — and on nothing earlier.

A **policy** maps what the agent knows — in general its whole history — to an action, possibly at random; the goal is a policy that maximizes an objective built from the rewards. In **planning**, the subject of {{< xref "part:planning" "full" >}}, the model is known and finding a good policy is a computation; in **learning**, the subject of {{< xref "part:learning" "full" >}} and {{< xref "part:large" "full" >}}, the model is unknown and the agent learns from the transitions it observes.

The MDP is a model, not reality — "all models are wrong, but some are useful" — and its usefulness rests on a set of simplifying assumptions, each of which has well-studied relaxations:

- *Time is discrete and regular.* Decision epochs at irregular times lead to semi-Markov models, and continuous time to optimal control; digital systems discretize time anyway.
- *Actions are finite.* Continuous actions are natural in robotics and need structure: the linear–quadratic regulator of {{< xref "sec:ddp-lqr" "full" >}} is the main exactly solvable case.
- *States are finite and unstructured.* This is mostly a convenience — a bounded continuous space can be finely discretized — and the learning chapters handle very large state spaces by approximation. Planning formalisms such as STRIPS and PDDL instead exploit states made of logical variables.
- *There is one reward.* Several competing objectives, or a constraint on a cost, lead to constrained MDPs ({{< xref "sec:lp-cmdp" "full" >}}); risk-sensitive criteria look at more than the mean ({{< xref "sec:fh-criteria" "full" >}}).
- *The horizon or the discount is known* and part of the problem.
- *The dynamics are Markov and fixed.* This rules out adversarial environments and other agents that learn at the same time.

Two assumptions deserve a closer look: that all uncertainty is in the random transitions, and that the objective is expressed by rewards.

**Kinds of uncertainty.** *Aleatoric* uncertainty — from the Latin *alea*, a die — is randomness that is part of the model, like the dice of backgammon. *Epistemic* uncertainty is lack of knowledge of the model's parameters: it shrinks with data, which is what learning is about, or it is handled by robust MDPs, which optimize for the worst model in a set. *Partial observability* means that the agent sees only part of the state; taking the whole history as the state restores the Markov property at the cost of an enormous state space. The MDP models only aleatoric uncertainty, yet it is the basis for handling the others: learning reduces epistemic uncertainty by updating a model or a value function from data, and self-play treats an opponent as part of a stochastic environment.

**Objectives as rewards.** The planner's life is easy once a reward is given, but in applications much of the work is designing it. Rewards may be *sparse* — a game is won or lost only at the end — which is no conceptual problem but slows learning; intermediate *shaping* rewards help, and potential-based shaping provably changes no optimal decision ({{< xref "sec:ddp-astar" "full" >}}). Rewards may be inferred from demonstrations (*inverse reinforcement learning*) or from human comparisons, and the discount factor itself encodes a preference between the near and the far future. Any preference over trajectories can be written as a reward on a state that includes the history, but that state may be huge; the scalar reward is a design choice.

**Small models.** The first chapters assume finite and even small models. This is not only pedagogy: small models are interpretable, and their exact solution often reveals the structure of good policies — in inventory control, for instance, dynamic programming shows that an $(s, S)$ policy, which orders up to level $S$ whenever the stock falls below $s$, is optimal for many problems, a two-parameter family that then guides the design of policies for larger ones.{{< cite "scarf1960" >}} The concepts developed for small models — value functions, value and policy iteration, stochastic approximation — are the ones that scale.

## Objectives {#sec:intro-objectives}

Rewards $r_0, r_1, \dots$ can be aggregated in several ways: a sum over a finite horizon $T$; a discounted sum $\sum_t\gamma^t r_t$ with $0 < \gamma < 1$; an average $\lim_T\frac1T\sum_{t<T}r_t$; or a sum until a goal is reached. The four criteria are related, and a simple example shows how. On a deterministic cycle that alternates between two states with rewards $r_1$ and $r_2$, the discounted value approaches the average reward as the discount approaches one, after rescaling by $1 - \gamma$, which is the "effective number of steps" ({{< xref "sec:mb-problem" "full" >}}).

{{< marginnote >}}The discounted values of the two states of the cycle, solving $V = r + \gamma\mathbf{P}V$ with $\mathbf{P}$ the swap.{{< /marginnote >}}

```js
const introV = await show`Simplify[Inverse[IdentityMatrix[2] - \[Gamma] {{0, 1}, {1, 0}}] . {Subscript[r, 1], Subscript[r, 2]}]`
```

$$
V_\gamma =
\left\{\frac{r_1+\gamma  r_2}{1-\gamma ^2},\frac{\gamma  r_1+r_2}{1-\gamma ^2}\right\}
$$

{{< marginnote >}}The rescaled values $(1 - \gamma)V$ tend, as $\gamma \to 1$, to the average reward $(r_1 + r_2)/2$ from both states; the undiscounted sum over a horizon $T = 2n$ is $n(r_1 + r_2)$, the same average per step.{{< /marginnote >}}

```js
await show`{Limit[(1 - \[Gamma]) ${introV}, \[Gamma] -> 1], Simplify[Sum[(1 + (-1)^t)/2 Subscript[r, 1] + (1 - (-1)^t)/2 Subscript[r, 2], {t, 0, 2 n - 1}], Element[n, Integers]]}`
```

$$
\Bigl(\lim_{\gamma \to 1}(1 - \gamma)V_\gamma,\ \textstyle\sum_{t<2n}r_t\Bigr) =
\left\{\left\{\frac{1}{2} \left(r_1+r_2\right),\frac{1}{2} \left(r_1+r_2\right)\right\},n \left(r_1+r_2\right)\right\}
$$

Chapter by chapter, the book develops these criteria and their algorithms. The planning part begins with deterministic decision processes ({{< xref "ch:ddp" "full" >}}), where dynamic programming, shortest paths and the linear–quadratic regulator already contain the main ideas, and with Markov chains ({{< xref "ch:mc" "full" >}}); it then treats MDPs with a finite horizon ({{< xref "ch:fh" "full" >}}), with discounting ({{< xref "ch:disc" "full" >}}) and with a goal ({{< xref "ch:epi" "full" >}}), and their linear-programming formulation ({{< xref "ch:lp" "full" >}}). The learning part covers model-based learning and exploration ({{< xref "ch:mb" "full" >}}) and model-free learning ({{< xref "ch:mf" "full" >}}). The last part handles large problems, by value function approximation ({{< xref "ch:vfa" "full" >}}) and policy gradients ({{< xref "ch:pg" "full" >}}), and studies the price of learning online in the multi-armed bandit ({{< xref "ch:regret" "full" >}}). A toolkit of fixed-point theorems, concentration inequalities and stability results closes the book ({{< xref "app:toolkit" "full" >}}).

{{< fig src="images/rl-foundations/intro-dependencies.svg" label="fig:intro-dependencies" alt="A directed graph of the chapters. Deterministic decision processes and Markov chains point to Markov decision processes, which points to discounted MDPs; discounted MDPs point to episodic MDPs, linear programming and model-based learning; model-based learning points to model-free learning; model-free learning points to value function approximation; episodic MDPs and value function approximation point to policy gradients; model-based learning points to regret minimization." short="Chapter dependencies" >}}Dependencies between the chapters: an arrow from one chapter to another means that the second uses the first. Sequential Decisions, this chapter, and the toolkit appendix are used throughout.{{< /fig >}}

## Beyond the Book {#sec:intro-beyond}

**Learning models beyond the MDP.** Several alternatives to the basic model have become central. *Offline* reinforcement learning learns from a fixed dataset collected by another policy, without exploration; the danger is to trust actions the data never tried, and pessimistic methods such as conservative Q-learning counter it.{{< cite "levine2020,kumar2020" >}} *Bayesian* reinforcement learning maintains a posterior over MDPs, which makes the value of information explicit, and *meta-* and *contextual* reinforcement learning train on a distribution of MDPs to adapt quickly to a new one. *Learning from human feedback* replaces rewards by preference comparisons between trajectories, the basis of how language models are aligned today.{{< cite "christiano2017,ouyang2022" >}} The core questions of this book — how to represent values and policies, how to explore, how much data is needed — reappear in each of them.

## Exercises {#sec:intro-exercises}

{{< thm kind="exercise" label="ex:intro-history" >}}
A process is not Markov in its observations $o_t$ but is Markov in the pairs $(o_{t-1}, o_t)$. How can it be cast as an MDP, and what is the cost?
{{< /thm >}}

{{< details summary="Solution" >}}
Take the state to be $s_t = (o_{t-1}, o_t)$: the next state $(o_t, o_{t+1})$ then depends only on $s_t$ and the action. The cost is the size of the state space, which is squared; in general, keeping $k$ past observations raises it to the power $k + 1$, and the full history, which always restores the Markov property, makes it grow without bound. This is the trade-off between faithful and tractable models discussed in {{< xref "sec:intro-mdp" "full" >}}.
{{< /details >}}

{{< thm kind="exercise" label="ex:intro-discount" >}}
On the two-state cycle, for which $\gamma$ does an agent starting in state $1$ prefer an alternative that pays $c$ once and then nothing to staying on the cycle, when $r_1 = 0$ and $r_2 = 1$?
{{< /thm >}}

{{< details summary="Solution" >}}
The cycle is worth $V(1) = \gamma r_2/(1 - \gamma^2) = \gamma/(1 - \gamma^2)$ from state $1$. The one-shot alternative is preferred when $c > \gamma/(1 - \gamma^2)$; for instance $c = 1$ wins exactly when $\gamma^2 + \gamma - 1 < 0$, that is $\gamma < (\sqrt5 - 1)/2 \approx 0.618$. A patient agent, with $\gamma$ close to one, prefers the cycle's stream of rewards: the discount factor is a preference, part of the problem's definition.

{{< marginnote >}}The values of $\gamma \in (0, 1)$ for which the one-shot reward $1$ beats the cycle.{{< /marginnote >}}

```js
await show`Reduce[1 > \[Gamma]/(1 - \[Gamma]^2) && 0 < \[Gamma] < 1, \[Gamma]]`
```

$$
0<\gamma <\frac{1}{2} \left(-1+\sqrt{5}\right)
$$
{{< /details >}}
