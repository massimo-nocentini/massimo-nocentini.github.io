---
title: "Sequential Decisions"
linkTitle: "Sequential Decisions"
weight: 10
label: "ch:intro"
---

{{< newthought "Reinforcement learning is the discipline" />}} of learning to act when decisions are made in sequence: each choice changes the situation in which the next one is made, so a decision maker must weigh its immediate effect against its consequences for everything that follows.{{< cite "mannor2025" >}} The name comes from psychology, where it meant learning by trial and error, but the field's mathematical roots are in optimal control and operations research, and its methods today are those of machine learning; the same ideas have also been called approximate or neuro-dynamic programming.{{< cite "bertsekas1996,sutton2018" >}} This chapter introduces the central model, the Markov decision process, discusses the modeling choices it embodies, and outlines the book.

## Why Reinforcement Learning {#sec:intro-why}

The field's most visible successes are games requiring long-horizon planning. Samuel's checkers program learned to play at a strong amateur level in the 1950s with several of the ingredients of modern reinforcement learning;{{< cite "samuel1959" >}} Tesauro's TD-Gammon learned backgammon by playing against itself with temporal-difference learning and a small neural network, and found opening moves that experts later adopted;{{< cite "tesauro1995" >}} DeepMind's AlphaGo, AlphaGo Zero and AlphaZero defeated the best human and computer players of Go and chess, combining self-play, deep networks and tree search;{{< cite "silver2016,silver2017,silver2018" >}} and the deep Q-network learned dozens of Atari games from raw pixels and the score alone.{{< cite "mnih2015" >}} Robotics followed, learning control directly from sensor data,{{< cite "levine2016" >}} and most recently reinforcement learning became a key step in fine-tuning large language models — to follow human preferences and to reason.{{< cite "ouyang2022,deepseekai2025" >}} The implementations differ enormously; the models and algorithmic ideas underneath are surprisingly few, and they are the subject of this book.

## The Markov Decision Process {#sec:intro-mdp}

An **agent** interacts with an **environment** in discrete steps. The **Markov decision process** (MDP) describes the environment by four components:{{< cite "bellman1957,howard1960,puterman1994" >}}

1. **States.** The state contains all the information needed to predict future transitions and rewards, given the future actions; the agent observes it.
2. **Actions.** At each step the agent chooses an action.
3. **Rewards.** Each step yields a numerical, possibly random, reward whose distribution depends only on the state and the action; the agent wants to collect as much as possible over time.
4. **Dynamics.** The probability distribution of the next state depends only on the current state and action — and on nothing earlier.

A **policy** maps what the agent knows — in general its whole history — to an action, possibly at random; the goal is a policy that maximizes an objective built from the rewards. In **planning**, the subject of {{< xref "part:planning" "full" >}}, the model is known and finding a good policy is a computation; in **learning**, the subject of {{< xref "part:learning" "full" >}} and {{< xref "part:large" "full" >}}, the model is unknown, or too large to enumerate, and the agent learns from the transitions and rewards it observes.

Learning to act differs from supervised learning in three ways. The feedback is *evaluative* — a reward says how good an action was, not which action would have been right. The data are not independent samples: the agent's actions decide which states it visits next, and so which data it gets. And the agent is trained and judged on the same problem, while collecting reward. Together these create the **exploration–exploitation** trade-off: an action that looks worse may be worth trying, because only trying it reveals whether it is.

The MDP is a model, not reality — "all models are wrong, but some are useful" — and its usefulness rests on a set of simplifying assumptions, each of which has well-studied relaxations:

- *Time is discrete and regular.* Decision epochs at irregular times lead to semi-Markov models, and continuous time to optimal control; digital systems discretize time anyway.
- *Actions are finite.* Continuous actions are natural in robotics and need structure: the linear–quadratic regulator of {{< xref "sec:ddp-lqr" "full" >}} is the main exactly solvable case.
- *States are finite and unstructured.* This is mostly a convenience — a bounded continuous space can be finely discretized, although the number of cells grows exponentially with the dimension and the approximation needs smoothness — and the learning chapters handle very large state spaces by approximation. Planning formalisms such as STRIPS and PDDL instead exploit states made of logical variables.
- *There is one reward.* Several competing objectives lead to multi-objective MDPs, and a budget on a secondary cost to constrained MDPs ({{< xref "sec:lp-cmdp" "full" >}}); risk-sensitive criteria look at more than the mean ({{< xref "sec:fh-criteria" "full" >}}).
- *The horizon or the discount is known* and part of the problem.
- *The dynamics are Markov and fixed.* This rules out adversarial environments and other agents that learn at the same time.

The lack of built-in structure, a limitation for planning, is an advantage for learning: a general learner can pick up structure from data when it is hard to model by hand. Two assumptions deserve a closer look: that all uncertainty is in the random transitions, and that the objective is expressed by rewards.

**Kinds of uncertainty.** *Aleatoric* uncertainty — from the Latin *alea*, a die — is randomness that is part of the model, like the dice of backgammon. *Epistemic* uncertainty is lack of knowledge of the model's parameters: it shrinks with data, which is what learning is about, or it is handled by robust MDPs, which optimize for the worst model in a set. *Partial observability* means that the agent sees only part of the state; taking the full history of observations and actions as the state restores the Markov property, at the cost of a state space that grows exponentially with the horizon (and is infinite without one); equivalently, a posterior belief over the hidden state gives an MDP with continuous states. The MDP models only aleatoric uncertainty, yet it is the basis for handling the others: learning reduces epistemic uncertainty by updating a model or a value function from data, and a fixed, possibly randomized, opponent can be folded into a stochastic environment — self-play iterates this idea against ever-improving copies of the agent itself.

**Objectives as rewards.** The planner's life is easy once a reward is given, but in applications much of the work is designing it. Rewards may be *sparse* — a game is won or lost only at the end — which is no conceptual problem but slows learning; intermediate *shaping* rewards help, and potential-based shaping — adding a difference of potentials, discounted by $\gamma$ in discounted problems, with zero potential at terminal states — provably changes no optimal decision ({{< xref "sec:ddp-astar" "full" >}} proves the shortest-path case). Rewards may be inferred from demonstrations (*inverse reinforcement learning*) or from human comparisons, and the discount factor itself encodes a preference between the near and the far future. Many preferences over trajectories can be written as an expected reward on a state that includes the history — over deterministic trajectories any total order of finite ones, over random outcomes those satisfying the axioms of von Neumann and Morgenstern — but that state may be huge, and risk-sensitive or constrained preferences are not of this form even with the history; the scalar reward is a design choice.

**Small models.** The first chapters assume finite and even small models. This is not only pedagogy: small models are interpretable, and their exact solution often reveals the structure of good policies — in inventory control, for instance, dynamic programming shows that an $(s, S)$ policy, which orders up to level $S$ whenever the stock falls below $s$, is optimal for many problems, a two-parameter family that then guides the design of policies for larger ones.{{< cite "scarf1960" >}} The concepts developed for small models — value functions, value and policy iteration, stochastic approximation — are the ones that scale.

## Objectives {#sec:intro-objectives}

Rewards $r_0, r_1, \dots$ can be aggregated in several ways, always in expectation when they are random: a sum over a finite horizon $T$; a discounted sum $\sum_t\gamma^t r_t$ with $0 < \gamma < 1$; an average $\lim_T\frac1T\sum_{t<T}r_t$ (a $\liminf$ when the limit fails to exist); or a sum until a goal is reached. The first three criteria already meet on a simple deterministic example; the goal criterion contains finite-horizon and discounted returns as special cases of termination ({{< xref "ch:epi" "full" >}}). On a deterministic cycle that alternates between two states with rewards $r(1)$ and $r(2)$, the discounted value approaches the average reward as the discount approaches one, after division by $1/(1 - \gamma)$, the "effective number of steps" ({{< xref "sec:mb-problem" "full" >}}).

{{< marginnote >}}The discounted values $V_\gamma$ of the two states of the cycle, solving $V_\gamma = r + \gamma\mathbf{P}V_\gamma$ with $\mathbf{P}$ the swap.{{< /marginnote >}}

```js
const introV = await show`Simplify[Inverse[IdentityMatrix[2] - \[Gamma] {{0, 1}, {1, 0}}] . {r[1], r[2]}]`
```

$$
V_\gamma =
\left\{\frac{r(1)+\gamma  r(2)}{1-\gamma ^2},\frac{\gamma  r(1)+r(2)}{1-\gamma ^2}\right\}
$$

{{< marginnote >}}The rescaled values $(1 - \gamma)V_\gamma$ tend, as $\gamma \to 1$, to the average reward $(r(1) + r(2))/2$ from both states; the undiscounted sum over a horizon $T = 2n$, here from state $1$ (from state $2$ it is the same), is $n(r(1) + r(2))$, the same average per step.{{< /marginnote >}}

```js
await show`{Limit[(1 - \[Gamma]) ${introV}, \[Gamma] -> 1], Simplify[Sum[(1 + (-1)^t)/2 r[1] + (1 - (-1)^t)/2 r[2], {t, 0, 2 n - 1}], Element[n, Integers]]}`
```

$$
\Bigl(\lim_{\gamma \to 1}(1 - \gamma)V_\gamma,\ \textstyle\sum_{t<2n}r_t\Bigr) =
\left\{\left\{\frac{1}{2} (r(1)+r(2)),\frac{1}{2} (r(1)+r(2))\right\},n (r(1)+r(2))\right\}
$$

Chapter by chapter, the book develops these criteria and their algorithms. The planning part begins with deterministic decision processes ({{< xref "ch:ddp" "full" >}}), where dynamic programming, shortest paths and the linear–quadratic regulator already contain the main ideas, and with Markov chains ({{< xref "ch:mc" "full" >}}); it then treats MDPs with a finite horizon ({{< xref "ch:fh" "full" >}}), with discounting ({{< xref "ch:disc" "full" >}}) and with a goal ({{< xref "ch:epi" "full" >}}), and their linear-programming formulation ({{< xref "ch:lp" "full" >}}). The learning part covers model-based learning and exploration ({{< xref "ch:mb" "full" >}}) and model-free learning ({{< xref "ch:mf" "full" >}}). The last part handles large problems, by value function approximation ({{< xref "ch:vfa" "full" >}}) and policy gradients ({{< xref "ch:pg" "full" >}}), and studies the price of learning online in the multi-armed bandit, an MDP with a single state ({{< xref "ch:regret" "full" >}}). A toolkit of fixed-point theorems, concentration inequalities and stability results closes the book ({{< xref "app:toolkit" "full" >}}).

{{< fig src="images/rl-foundations/intro-dependencies.svg" label="fig:intro-dependencies" alt="A directed graph of the chapters. Deterministic decision processes and Markov chains point to Markov decision processes, which points to discounted MDPs; discounted MDPs point to episodic MDPs, linear programming and model-based learning; model-based learning points to model-free learning; model-free learning points to value function approximation; episodic MDPs and value function approximation point to policy gradients; model-based learning points to regret minimization." short="Chapter dependencies" >}}Dependencies between the chapters: an arrow from one chapter to another means that the second uses the first. Sequential Decisions, this chapter, and the toolkit appendix are used throughout.{{< /fig >}}

## Beyond the Book {#sec:intro-beyond}

**Learning models beyond the MDP.** Several alternatives to the basic model have become central. *Offline* reinforcement learning learns from a fixed dataset collected by another policy, without exploration; the danger is to trust state–action pairs the data cover poorly, and pessimistic methods such as conservative Q-learning counter it.{{< cite "levine2020,kumar2020" >}} *Bayesian* reinforcement learning maintains a posterior over MDPs, which makes the value of information explicit;{{< cite "ghavamzadeh2015" >}} *meta*-reinforcement learning trains on a distribution of MDPs to adapt quickly to an unseen one;{{< cite "beck2023" >}} and *contextual* MDPs index a family of environments by an observed or latent context that the agent must exploit or identify.{{< cite "hallak2016" >}} *Learning from human feedback* replaces rewards by preference comparisons between trajectories, the basis of how language models are aligned today.{{< cite "christiano2017,ouyang2022" >}} The core questions of this book — how to represent values and policies, how to explore, how much data is needed — reappear in each of them.

## Exercises {#sec:intro-exercises}

{{< thm kind="exercise" label="ex:intro-history" >}}
A process is not Markov in its observations $o_t$ but is Markov in the pairs $(o_{t-1}, o_t)$. How can it be cast as an MDP, and what is the cost?
{{< /thm >}}

{{< details summary="Solution" >}}
Take the state to be $s_t = (o_{t-1}, o_t)$, with a dummy $o_{-1} = \bot$ at the start: the next state $(o_t, o_{t+1})$ then depends only on $s_t$ and the action (we assume the rewards do too). The cost is the size of the state space: for a finite observation space $\mathcal{O}$ it grows from $\lvert\mathcal{O}\rvert$ to $\lvert\mathcal{O}\rvert^2 + \lvert\mathcal{O}\rvert$; in general, keeping $k$ past observations raises it to the power $k + 1$, and the full history of observations and actions, which always restores the Markov property in a controlled process, makes it grow exponentially with the horizon. This is the trade-off between faithful and tractable models discussed in {{< xref "sec:intro-mdp" "full" >}}.
{{< /details >}}

{{< thm kind="exercise" label="ex:intro-discount" >}}
On the two-state cycle, for which $\gamma$ does an agent starting in state $1$ prefer an alternative that pays $c$ immediately and then nothing to staying on the cycle, when $r(1) = 0$ and $r(2) = 1$?
{{< /thm >}}

{{< details summary="Solution" >}}
The cycle is worth $V_\gamma(1) = \gamma r(2)/(1 - \gamma^2) = \gamma/(1 - \gamma^2)$ from state $1$. The one-shot alternative is preferred when $c > \gamma/(1 - \gamma^2)$, which never happens if $c \le 0$; for $c > 0$ it is $c\gamma^2 + \gamma - c < 0$, that is $\gamma < (\sqrt{1 + 4c^2} - 1)/(2c)$ — for $c = 1$, $\gamma < (\sqrt5 - 1)/2 \approx 0.618$. A patient agent, with $\gamma$ close to one, prefers the cycle's stream of rewards: the discount factor is a preference, part of the problem's definition.

{{< marginnote >}}The values of $\gamma \in (0, 1)$ for which a one-shot reward $c > 0$ beats the cycle.{{< /marginnote >}}

```js
await show`Reduce[c > \[Gamma]/(1 - \[Gamma]^2) && 0 < \[Gamma] < 1 && c > 0, \[Gamma]]`
```

$$
c>0\land 0<\gamma <-\frac{1}{2 c}+\frac{1}{2} \sqrt{\frac{1+4 c^2}{c^2}}
$$
{{< /details >}}
