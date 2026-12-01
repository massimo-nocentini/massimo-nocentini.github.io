---
title: "Frontiers"
linkTitle: "Frontiers"
weight: 30
label: "ch:frontiers"
---

{{< newthought "Throughout this companion" />}}, from the bandits of Part I to the case studies of the previous chapter ({{< xref "ch:applications" "full" >}}), three assumptions have been held fixed: the agent predicts one thing, the sum of future rewards; it acts at one time scale, the time step of the MDP; and it is handed a state with the Markov property. Each was a simplification, and each fails for any agent living in a world as rich as ours. Sutton and Barto's last chapter relaxes them in turn: value functions become predictions of arbitrary signals, actions become temporally extended options, and states become something the agent must construct from observations.{{< cite "sutton2018" >}} It then turns to the one input that was never questioned, the reward signal, and asks how it should be designed. We follow the same path, with proofs where the book only describes (the Bellman equations of option models, the invariance of potential-based shaping) and symbolic checks on small examples, and close with what happened next: distributional and offline reinforcement learning, learned world models, the reward hypothesis debate and the problem of learning continually, before a last look back over the whole companion.

## General Value Functions and Auxiliary Tasks {#sec:front-gvf}

The value functions of this companion have grown steadily more general. Off-policy learning let them refer to any target policy; {{< xref "ch:traces" "full" >}} let the discount depend on the state, so that the horizon of a prediction can end at a particular event. The last step is to replace the reward by an arbitrary signal. Call the signal being accumulated the **cumulant**{{< index "cumulant" >}} $C_t \in \mathbb{R}$; it may be a sensor reading, a feature, a sound, or another prediction.

{{< definition note="General Value Function" label="def:front-gvf" >}}
Given a policy $\pi$, a termination (continuation) function $\gamma: \mathcal{S} \to [0, 1]$ and a cumulant $C$, the **general value function**{{< index "general value function (GVF)" >}} is

$$
v_{\pi, \gamma, C}(s) \doteq \mathbb{E}\left[\sum_{k=t}^\infty \left(\prod_{i=t+1}^{k} \gamma(S_i)\right) C_{k+1} \;\middle|\; S_t = s,\; A_{t:\infty} \sim \pi\right]. \label{eq:front-gvf}
$$
{{< /definition >}}

With $C_t = R_t$ and $\gamma(s) \equiv \gamma$ we recover $v_\pi$. Splitting off the first term of the sum gives $v_{\pi,\gamma,C}(s) = \mathbb{E}_\pi[C_{t+1} + \gamma(S_{t+1})\,v_{\pi,\gamma,C}(S_{t+1}) \mid S_t = s]$, a Bellman equation of exactly the usual form. Everything we know about learning $v_\pi$ (TD, eligibility traces, gradient-TD for the off-policy case) therefore applies unchanged; only the "reward" and the "discount" in the update have new meanings. If the cumulant is received on arrival in a state, $C_{t+1} = c(S_{t+1})$, and $\mathbf{P}$ is the state-transition matrix under $\pi$ and $\boldsymbol\Gamma = \operatorname{diag}(\gamma(s))$, the equation reads $\mathbf{v} = \mathbf{P}\mathbf{c} + \mathbf{P}\boldsymbol\Gamma\mathbf{v}$, so

$$
\mathbf{v}_{\pi, \gamma, C} = (\mathbf{I} - \mathbf{P}\boldsymbol\Gamma)^{-1}\mathbf{P}\mathbf{c}. \label{eq:front-gvf-solve}
$$

### In Wolfram Language {#sec:front-wl-gvf}

We solve {{< eqref "eq:front-gvf-solve" >}} on a two-state chain that stays in state 1 with probability $p$ and in state 2 with probability $q$.

{{< marginnote >}}The transition matrix of the chain: state 1 stays with probability $p$, state 2 with probability $q$.{{< /marginnote >}}

```js
const Pg = await show`{{p, 1 - p}, {1 - q, q}}`
```

$$
\mathbf{P} = \left(
\begin{array}{cc}
 p & 1-p \\
 1-q & q \\
\end{array}
\right)
$$

{{< marginnote >}}A GVF is a value function with a different cumulant $\mathbf{c}$ and state-dependent continuation $\mathbf{g} = (\gamma_1, \gamma_2)$; the same linear solve {{< eqref "eq:front-gvf-solve" >}} applies, for any transition matrix $\mathbf{P}$.{{< /marginnote >}}

```js
const gvf = await show`Function[{P, c, g}, Inverse[IdentityMatrix[2] - P . DiagonalMatrix[g]] . P . c]`
```

$$
\mathbf{v}_{\pi,\gamma,C} = \{P,c,g\}\mapsto (\text{IdentityMatrix}[2]-P.\text{DiagonalMatrix}[g])^{-1}.P.c
$$

{{< marginnote >}}The value of state 1 for a symbolic cumulant and continuation; that of state 2 follows by exchanging the labels of the two states ($p \leftrightarrow q$, $1 \leftrightarrow 2$).{{< /marginnote >}}

```js
await show`Simplify[First[${gvf}[${Pg}, {Subscript[c, 1], Subscript[c, 2]}, {Subscript[\[Gamma], 1], Subscript[\[Gamma], 2]}]]]`
```

$$
v_{\pi,\gamma,C}(1) = \frac{-\left((-1+p) c_2\right)+c_1 \left(p-(-1+p+q) \gamma _2\right)}{1-q \gamma _2+\gamma _1 \left(-p+(-1+p+q) \gamma _2\right)}
$$

{{< marginnote >}}A "how long until" question: cumulant $1$ on every step, continuation $1$ in state 1 and $0$ in state 2. The first component is the expected number of steps to reach state 2 from state 1.{{< /marginnote >}}

```js
await show`Simplify[${gvf}[${Pg}, {1, 1}, {1, 0}]]`
```

$$
\left(\text{steps to reach state 2 from 1},\ \text{from 2}\right) = \left\{\frac{1}{1-p},\frac{-2+p+q}{-1+p}\right\}
$$

{{< marginnote >}}With constant discount and the reward as cumulant, the GVF is the ordinary value function of a reward received on arrival: the difference vanishes.{{< /marginnote >}}

```js
await show`Simplify[${gvf}[${Pg}, {Subscript[r, 1], Subscript[r, 2]}, {\[Gamma], \[Gamma]}] - Inverse[IdentityMatrix[2] - \[Gamma] ${Pg}] . ${Pg} . {Subscript[r, 1], Subscript[r, 2]}]`
```

$$
\mathbf{v}_{\pi,\gamma,R} - (\mathbf{I} - \gamma\mathbf{P})^{-1}\mathbf{P}\mathbf{r} = \{0,0\}
$$

The answer of the "how long until" check, the geometric mean waiting time $1/(1-p)$, is a piece of knowledge about the world that has nothing to do with reward, yet it was obtained as a value function.

### Why Predict Many Things? {#sec:front-aux}

An agent could learn thousands of GVFs in parallel from one stream of experience, all off-policy. Sutton and colleagues built such an architecture, **Horde**, on a mobile robot, with each "demon" a GVF learned by gradient-TD in real time.{{< cite "sutton2011" >}} Why would one want this? The book gives three reasons.

First, **auxiliary tasks**{{< index "auxiliary task" >}} shape representations. If a network has a shared body and several heads, one estimating the main value function and others predicting pixel changes, the next reward or other GVFs, the gradients of all heads train the shared features. Predictions with short horizons and clear causes are easier to learn and may yield features (objects, positions, velocities) that the main task needs; the UNREAL agent sped up learning on 3D mazes and Atari considerably in this way.{{< cite "jaderberg2017" >}}

Second, learned predictions can trigger built-in reactions, as in classical conditioning ({{< xref "ch:brain" "full" >}}): the blink is innate, the prediction of the air puff is learned. A vacuum robot could head for its charger whenever a learned GVF predicting "battery empty before reaching the charger" exceeds a threshold. Modayil and Sutton called this *Pavlovian control*.

Third, and most important, a large collection of GVFs can serve as a **model of the world** and as the basis of the **agent state**. The next two sections make each of these precise.

## Temporal Abstraction via Options {#sec:front-options}

People plan a journey in terms of flights and taxis, not muscle twitches, yet they also catch balls at the level of twitches. Can a single MDP framework accommodate both? The idea is to keep the MDP at its finest time scale and add temporally extended courses of action that can be selected like actions.

{{< definition note="Option" label="def:front-option" >}}
An **option**{{< index "option" >}} $\omega = \langle \pi_\omega, \beta_\omega \rangle$ is a policy $\pi_\omega$ together with a termination function $\beta_\omega: \mathcal{S}^+ \to [0, 1]$. Executing $\omega$ from $S_t$ means choosing $A_t \sim \pi_\omega(\cdot \mid S_t)$, and then, at each subsequent state $S_{t+k}$, stopping with probability $\beta_\omega(S_{t+k})$ or otherwise continuing with $A_{t+k} \sim \pi_\omega(\cdot \mid S_{t+k})$. The duration $\tau \ge 1$ is the number of steps until it stops. A primitive action $a$ is the option with $\pi_\omega(s) = a$ and $\beta_\omega \equiv 1$.
{{< /definition >}}

The book writes the termination function as $\gamma_\omega$ and treats it like the continuation function of a GVF, with $\gamma_\omega = 0$ for a one-step action;{{< sidenote >}}Read literally, Sutton and Barto (2018, p. 461) say that an option "terminates at $t+1$ with probability $\gamma_\omega(S_{t+1})$", but then give primitive actions $\gamma_\omega \equiv 0$ and use $\gamma \cdot \gamma_\omega$ as a GVF discount, both of which require $\gamma_\omega$ to be the probability of *continuing*. We use the standard $\beta_\omega = 1 - \gamma_\omega$ of Sutton, Precup and Singh (1999), the probability of *stopping*.{{< /sidenote >}} we follow the original paper on options{{< cite "sutton1999" >}} and write $\beta_\omega$ for the probability of stopping, so that the continuation probability is $1 - \beta_\omega$. A policy over options $\mu(\omega \mid s)$, choosing among the options $\Omega(s)$ available in $s$ and running each to termination, is a **hierarchical policy**; its option-value function $q_\mu(s, \omega)$ is the expected return from starting $\omega$ in $s$ and following $\mu$ afterwards.

### Option Models and Their Bellman Equations {#sec:front-option-models}

The model of a primitive action is its expected reward and its next-state distribution. The model of an option must account for the random duration $\tau$, and does so by folding the discount into the transition part:

$$
\begin{aligned}
r(s, \omega) &\doteq \mathbb{E}\bigl[R_1 + \gamma R_2 + \cdots + \gamma^{\tau - 1}R_\tau \mid S_0 = s, \omega\bigr], \\
p(s' \mid s, \omega) &\doteq \sum_{k=1}^\infty \gamma^k \Pr\{S_k = s', \tau = k \mid S_0 = s, \omega\}.
\end{aligned} \label{eq:front-option-model}
$$

Because of the factor $\gamma^k$, $\sum_{s'} p(s' \mid s, \omega) = \mathbb{E}[\gamma^\tau \mid S_0 = s, \omega] < 1$: the transition part is a *discounted* distribution, and the discount no longer appears separately.

{{< theorem note="Bellman Equations with Options" label="thm:front-smdp-bellman" >}}
For a hierarchical policy $\mu$,

$$
v_\mu(s) = \sum_{\omega \in \Omega(s)} \mu(\omega \mid s)\Bigl[r(s, \omega) + \sum_{s'} p(s' \mid s, \omega)\, v_\mu(s')\Bigr], \label{eq:front-smdp-bellman}
$$

and the optimal values over the options in $\Omega$ satisfy $v_\Omega^*(s) = \max_{\omega \in \Omega(s)}\bigl[r(s, \omega) + \sum_{s'} p(s' \mid s, \omega)\, v_\Omega^*(s')\bigr]$. Moreover the two parts of the option model satisfy their own Bellman equations under $\pi_\omega$:

$$
\begin{aligned}
r(s, \omega) &= r_{\pi_\omega}(s) + \gamma\sum_{s'} P_{\pi_\omega}(s, s')\bigl(1 - \beta_\omega(s')\bigr) r(s', \omega), \\
p(x \mid s, \omega) &= \gamma \sum_{s'} P_{\pi_\omega}(s, s')\Bigl[\beta_\omega(s')\,\mathbb{1}\{s' = x\} \\
&\qquad + \bigl(1 - \beta_\omega(s')\bigr)p(x \mid s', \omega)\Bigr],
\end{aligned} \label{eq:front-option-model-bellman}
$$

where $r_{\pi_\omega}(s)$ is the expected one-step reward and $P_{\pi_\omega}$ the one-step transition matrix under $\pi_\omega$.
{{< /theorem >}}

{{< proof >}}
Start $\omega$ in $s$ and let $\tau$ be its duration. The return from $s$ splits at $\tau$: $G_0 = \sum_{k=1}^{\tau}\gamma^{k-1}R_k + \gamma^\tau G_\tau$. The first sum has expectation $r(s, \omega)$ by definition. For the second, condition on $(\tau, S_\tau)$; by the Markov property, after termination the process restarts from $S_\tau$ under $\mu$, so $\mathbb{E}[G_\tau \mid \tau = k, S_k = s'] = v_\mu(s')$, and

$$
\mathbb{E}[\gamma^\tau G_\tau] = \sum_{k \ge 1}\sum_{s'}\gamma^k \Pr\{\tau = k, S_k = s'\}\,v_\mu(s') = \sum_{s'} p(s' \mid s, \omega)\, v_\mu(s').
$$

Averaging over $\omega \sim \mu(\cdot \mid s)$ gives {{< eqref "eq:front-smdp-bellman" >}}. The optimality equation follows in the same way, since an optimal hierarchical policy may be taken greedy with respect to its own option values, exactly as in {{< xref "ch:dp" "full" >}}. For {{< eqref "eq:front-option-model-bellman" >}}, condition on the first step: the option collects $R_1$ and moves to $S_1 = s'$; with probability $\beta_\omega(s')$ it stops there, contributing $\gamma\,\mathbb{1}\{s' = x\}$ to the transition part and nothing more to the reward part; otherwise it continues as a fresh execution of $\omega$ from $s'$, discounted by one more factor $\gamma$.
{{< /proof >}}

The theorem has two readings. The first equation is the Bellman equation of a **semi-Markov decision process**{{< index "semi-Markov decision process" >}}: decisions are made at the (random) termination times, and planning methods such as value iteration, $v_{k+1}(s) = \max_\omega[r(s,\omega) + \sum_{s'}p(s' \mid s, \omega)v_k(s')]$, run unchanged with options in place of actions. If $\Omega(s)$ contains all primitive actions this converges to $v_*$; if it contains only a few well-chosen options it converges to the best hierarchical policy restricted to them, usually much faster, because each backup jumps over many time steps. The second reading is that the model equations {{< eqref "eq:front-option-model-bellman" >}} are GVF Bellman equations: $r(\cdot, \omega)$ is the GVF with policy $\pi_\omega$, cumulant $R$ and continuation $\gamma(1 - \beta_\omega)$; and $p(x \mid \cdot, \omega)$ is the GVF with the same policy and continuation and cumulant $\gamma\,\beta_\omega(S_{t+1})\,\mathbb{1}\{S_{t+1} = x\}$, which pays out only at termination in $x$. **Option models are collections of GVFs**{{< index "option model" >}}, and can be learned with the methods of Parts I and II.

In matrix form, with $\mathbf{B} = \operatorname{diag}(\beta_\omega)$, {{< eqref "eq:front-option-model-bellman" >}} gives $\mathbf{r}_\omega = (\mathbf{I} - \gamma\mathbf{P}_{\pi_\omega}(\mathbf{I} - \mathbf{B}))^{-1}\mathbf{r}_{\pi_\omega}$ and $\mathbf{P}_\omega = (\mathbf{I} - \gamma\mathbf{P}_{\pi_\omega}(\mathbf{I} - \mathbf{B}))^{-1}\gamma\mathbf{P}_{\pi_\omega}\mathbf{B}$.

{{< marginnote >}}A corridor $1 \to 2 \to 3$ whose option "walk right until state 3" advances with probability $q$ per step and otherwise slips in place: its one-step transition matrix.{{< /marginnote >}}

```js
const Pw = await show`{{1 - q, q, 0}, {0, 1 - q, q}, {0, 0, 1}}`
```

$$
\mathbf{P}_{\pi_\omega} = \left(
\begin{array}{ccc}
 1-q & q & 0 \\
 0 & 1-q & q \\
 0 & 0 & 1 \\
\end{array}
\right)
$$

{{< marginnote >}}The option stops only on reaching state 3: $\beta = (0, 0, 1)$.{{< /marginnote >}}

```js
const Bw = await show`DiagonalMatrix[{0, 0, 1}]`
```

$$
\mathbf{B} = \left(
\begin{array}{ccc}
 0 & 0 & 0 \\
 0 & 0 & 0 \\
 0 & 0 & 1 \\
\end{array}
\right)
$$

{{< marginnote >}}The discounted expected numbers of visits before termination, $\mathbf{M}_\omega = \bigl(\mathbf{I} - \gamma\mathbf{P}_{\pi_\omega}(\mathbf{I} - \mathbf{B})\bigr)^{-1}$, shared by both parts of the option model.{{< /marginnote >}}

```js
const Mw = await show`Simplify[Inverse[IdentityMatrix[3] - \[Gamma] ${Pw} . (IdentityMatrix[3] - ${Bw})]]`
```

$$
\mathbf{M}_\omega = \left(
\begin{array}{ccc}
 \frac{1}{1+(-1+q) \gamma } & \frac{q \gamma }{(1+(-1+q) \gamma )^2} & 0 \\
 0 & \frac{1}{1+(-1+q) \gamma } & 0 \\
 0 & 0 & 1 \\
\end{array}
\right)
$$

{{< marginnote >}}With reward $-1$ per step: $r(1, \omega)$ and the row $p(\cdot \mid 1, \omega)$.{{< /marginnote >}}

```js
await show`Simplify[{(${Mw} . {-1, -1, -1})[[1]], (${Mw} . (\[Gamma] ${Pw} . ${Bw}))[[1]]}]`
```

$$
\bigl(r(1,\omega),\; p(\cdot \mid 1, \omega)\bigr) = \left\{\frac{-1+\gamma -2 q \gamma }{(1+(-1+q) \gamma )^2},\left\{0,0,\frac{q^2 \gamma ^2}{(1+(-1+q) \gamma )^2}\right\}\right\}
$$

The result is what a direct argument gives: each of the two corridor steps takes a geometric number of tries, and $\mathbb{E}[\gamma^{\text{Geom}(q)}] = \gamma q/(1 - \gamma(1-q))$, so $p(3 \mid 1, \omega)$ is its square. The model compresses an unbounded number of primitive steps into two numbers per state, and value iteration over options needs one backup where primitive actions need many.

### Learning with Options {#sec:front-option-learning}

The simplest learning rule treats an option as one big action. **SMDP Q-learning** waits until an option started in $s$ terminates in $s'$ after $k$ steps with discounted reward $\bar R = R_1 + \cdots + \gamma^{k-1}R_k$, and updates $Q(s, \omega) \leftarrow Q(s, \omega) + \alpha\bigl[\bar R + \gamma^k \max_{\omega'} Q(s', \omega') - Q(s, \omega)\bigr]$. It learns only about the option being executed, and only once per execution. **Intra-option learning**{{< index "intra-option learning" >}} does better by noting that each step of experience is relevant to *every* option that would have taken the same action: for each deterministic $\omega$ with $\pi_\omega(S_t) = A_t$,

$$
\begin{aligned}
Q(S_t, \omega) &\leftarrow Q(S_t, \omega) + \alpha\bigl[R_{t+1} + \gamma\,U(S_{t+1}, \omega) - Q(S_t, \omega)\bigr], \\
U(s', \omega) &= \bigl(1 - \beta_\omega(s')\bigr)Q(s', \omega) + \beta_\omega(s')\max_{\omega'} Q(s', \omega').
\end{aligned} \label{eq:front-intra-option}
$$

The value $U$ on arrival continues the option if it does not terminate and otherwise lets the agent choose afresh. Since the options being updated are not the one being followed, intra-option learning is off-policy learning, with all the difficulties of {{< xref "ch:offpolicy-approx" "full" >}} when combined with function approximation.

## Observations and State {#sec:front-state}

Tabular methods assumed that the agent observes the state of the environment. Function approximation already weakens this: a parameterization that ignores some state variable behaves exactly as if that variable were unobservable, so every result of Part II covers some partial observability. But to *build* states we need an explicit treatment. Sutton and Barto outline it in four steps.

**1. Observations.** The environment emits observations $O_t \in \mathcal{O}$, not states; the reward is a known function of the observation. The data stream is $A_0, O_1, A_1, O_2, \ldots$

**2. Histories and Markov states.** The **history** $H_t \doteq A_0, O_1, \ldots, A_{t-1}, O_t$ contains everything the agent can know. A state is a summary $S_t = f(H_t)$.

{{< definition note="Markov State" label="def:front-markov-state" >}}
A function $f$ of histories has the **Markov property**{{< index "Markov property (of a state)" >}} if, for all histories $h, h'$,
$$
\begin{aligned}
&f(h) = f(h') \implies \\
&\qquad \Pr\{O_{t+1} = o \mid H_t = h, A_t = a\} = \Pr\{O_{t+1} = o \mid H_t = h', A_t = a\}
\end{aligned} \label{eq:front-markov}
$$

for all observations $o$ and actions $a$.
{{< /definition >}}

One-step predictability is enough for everything else. A *test* is a future sequence $a_1 o_1 a_2 o_2 \cdots a_k o_k$, with probability $p(\tau \mid h)$ of observing the $o$'s if the $a$'s are taken. By the chain rule, $p(\tau \mid h) = \prod_j \Pr\{o_j \mid h a_1 o_1 \cdots a_j\}$, and each factor depends on the extended history only through its $f$-value if $f$ can be updated incrementally (step 3); hence a Markov state determines the probability of every test, every GVF, and an optimal policy of the form $A_t = \pi(f(H_t))$.

**3. State-update functions.** For computation we need the state to be compact and to be updated recursively,

$$
S_{t+1} = u(S_t, A_t, O_{t+1}). \label{eq:front-state-update}
$$

The function $u$ is the **state-update function**{{< index "state-update function" >}}. The identity $S_t = H_t$ is Markov and is updated by appending, but it never recurs, so nothing could be learned in tabular form. The classical compact Markov state is the **belief state** of a POMDP{{< index "POMDP" >}}.{{< cite "kaelbling1998" >}} Assume a latent state $X_t \in \{1, \ldots, d\}$ with known dynamics $T(x' \mid x, a)$ and observation probabilities $O(o \mid x')$. The belief $\mathbf{s}_t[i] = \Pr\{X_t = i \mid H_t\}$ is updated by Bayes' rule:

$$
u(\mathbf{s}, a, o)[i] = \frac{O(o \mid i)\sum_{x} \mathbf{s}[x]\,T(i \mid x, a)}{\sum_{x'} O(o \mid x')\sum_x \mathbf{s}[x]\,T(x' \mid x, a)}. \label{eq:front-belief}
$$

The belief has a fixed size and is Markov, but computing it requires a correct model of hidden quantities that the agent never sees, and planning over beliefs is intractable in general; Sutton and Barto do not recommend it as a route to AI. **Predictive state representations**{{< index "predictive state representation" >}} instead use as state the vector of probabilities of a set of *core tests*, quantities defined entirely by observable data and therefore learnable in principle.{{< cite "littman2002" >}}

**4. Approximate state.** Finally, states must be approximate. The simplest is the last observation; better is the last $k$ observations and actions, updated by shifting, which is DQN's frame stack ({{< xref "sec:app-dqn" "full" >}}); more powerful is a learned recurrent update $u$. When the Markov property holds only approximately, long-term predictions can degrade badly and there is no theory to say how much. The working hypothesis, the same as for auxiliary tasks, is that a state that is good for many predictions will be good for others, and learning $u$ to support many GVFs is, in reinforcement learning, what representation learning means.

### In Wolfram Language {#sec:front-wl-belief}

We run {{< eqref "eq:front-belief" >}} on a two-state hidden process that switches with probability $e$ per step, observed through a sensor that reports the true state with probability $q$; the belief vector is $(b, 1 - b)$ and the observation is "state 1".

{{< marginnote >}}One Bayes-filter step {{< eqref "eq:front-belief" >}}: predict the belief $s$ with the transition matrix $T$, multiply by the likelihoods $O$ of the observation, normalize.{{< /marginnote >}}

```js
const bel = await show`Function[{s, T, O}, (s . T) O/Total[(s . T) O]]`
```

$$
u = \{s,T,O\}\mapsto \frac{s.T O}{\text{Total}[s.T O]}
$$

{{< marginnote >}}The new probability of state 1 after the report "state 1"; that of state 2 is its complement.{{< /marginnote >}}

```js
await show`Simplify[First[${bel}[{b, 1 - b}, {{1 - e, e}, {e, 1 - e}}, {q, 1 - q}]]]`
```

$$
u\bigl((b, 1-b), a, o_1\bigr)[1] = \frac{(-e+b (-1+2 e)) q}{-1+e+q-2 e q+b (-1+2 e) (-1+2 q)}
$$

{{< marginnote >}}For a static hidden state ($e = 0$): the belief after one report of state 1, and the posterior odds after three such reports.{{< /marginnote >}}

```js
await show`Simplify[{${bel}[{b, 1 - b}, IdentityMatrix[2], {q, 1 - q}][[1]], #[[1]]/#[[2]] &[Nest[${bel}[#, IdentityMatrix[2], {q, 1 - q}] &, {b, 1 - b}, 3]]}]`
```

$$
\left(b_1,\ \frac{b_3}{1-b_3}\right) = \left\{\frac{b q}{1-q+b (-1+2 q)},\frac{b q^3}{(-1+b) (-1+q)^3}\right\}
$$

With a static hidden state each report multiplies the odds by $q/(1-q)$, so the belief is a sufficient statistic that a counter of reports could replace; when the state moves ($e > 0$) old reports must be forgotten at the right rate, and that rate is what the belief update encodes ({{< xref "ex:front-belief" "full" >}}).

## Designing Reward Signals {#sec:front-reward}

The reward signal is the one part of the problem that reinforcement learning takes as given, and the one on which success most depends. It is easy to design when the goal is a score or a win, and hard when it is "be a useful household robot". Three difficulties recur. The goal may be hard to translate into a scalar signal. An optimizer finds unintended ways of collecting reward. And even a correct reward may be so **sparse** that the agent never encounters it, wandering on what Minsky called a plateau.

The tempting fix, rewarding subgoals, can change what is optimal: an agent paid for approaching the goal may learn to circle near it ({{< xref "ex:front-shaping-loop" "full" >}}). A safer way to inject knowledge is to leave the reward alone and initialize the value function, for example $\hat v(s, \mathbf{w}) = \mathbf{w}^\top\mathbf{x}(s) + v_0(s)$ with $\mathbf{w} = \mathbf{0}$ initially, so that a guess $v_0$ of $v_*$ guides early behavior while the asymptotic solution is unchanged. A precise form of reward modification with the same guarantee was found by Ng, Harada and Russell.{{< cite "ng1999" >}}

{{< theorem note="Potential-Based Shaping Preserves Optimal Policies" label="thm:front-shaping" >}}
Let $\Phi: \mathcal{S}^+ \to \mathbb{R}$ be any function with $\Phi(\text{terminal}) = 0$, and replace every reward by the **shaped reward**{{< index "reward shaping (potential-based)" >}}

$$
R'_{t+1} = R_{t+1} + \gamma\,\Phi(S_{t+1}) - \Phi(S_t). \label{eq:front-shaping}
$$

Then for every policy $\pi$, $q'_\pi(s, a) = q_\pi(s, a) - \Phi(s)$ and $v'_\pi(s) = v_\pi(s) - \Phi(s)$. Consequently $q'_*(s, a) = q_*(s, a) - \Phi(s)$, and the two problems have the same optimal policies.
{{< /theorem >}}

{{< proof >}}
Fix $\pi$ and consider an episode (or, for $\gamma < 1$, an infinite trajectory with bounded $\Phi$) from $S_t = s$, $A_t = a$. The shaping terms telescope:

$$
\sum_{k=0}^{T-t-1}\gamma^k\bigl(\gamma\Phi(S_{t+k+1}) - \Phi(S_{t+k})\bigr) = \gamma^{T-t}\Phi(S_T) - \Phi(S_t) = -\Phi(s),
$$

because $\Phi(S_T) = 0$ at termination (in the continuing case $\gamma^n\Phi(S_{t+n}) \to 0$ as $n \to \infty$). So $G'_t = G_t - \Phi(s)$ on every trajectory, and taking expectations under $\pi$ gives $q'_\pi(s, a) = q_\pi(s, a) - \Phi(s)$; averaging over $a \sim \pi(\cdot \mid s)$ gives the statement for $v$. Since the shift $-\Phi(s)$ is the same for all actions in $s$ and for all policies, $q'_*(s, a) = \max_\pi q'_\pi(s, a) = q_*(s, a) - \Phi(s)$, and $\arg\max_a q'_*(s, a) = \arg\max_a q_*(s, a)$ in every state.
{{< /proof >}}

The proof also explains why *only* potential differences are safe: any bonus whose discounted sum around a cycle of states is positive can be harvested by circling. Ng and colleagues showed the converse too: without knowledge of the dynamics, potential-based bonuses are the only ones that preserve optimal policies in every MDP. Wiewiora later proved that Q-learning with shaped rewards behaves exactly like Q-learning on the original rewards started from $Q_0(s, a) = \Phi(s)$:{{< cite "wiewiora2003" >}} shaping *is* value initialization, which is why Sutton and Barto present the latter ({{< xref "ex:front-wiewiora" "full" >}}).

### In Wolfram Language {#sec:front-wl-shaping}

We check the policy-level identity of {{< xref "thm:front-shaping" "full" >}} on a general two-state, two-action MDP: transition probabilities $p_{sa}$ of moving to state 1, expected rewards $r_{sa}$, an arbitrary stochastic policy choosing action 1 with probability $\pi_s$ in state $s$, and arbitrary potentials $\Phi_1, \Phi_2$. The expected shaped reward is $r_{sa} + \gamma\sum_{s'}p(s' \mid s, a)\Phi(s') - \Phi(s)$.

{{< marginnote >}}The state-action pairs in the order $(1,1), (1,2), (2,1), (2,2)$; row $sa$ of $\mathbf{P}$ is the distribution of the next state after action $a$ in state $s$.{{< /marginnote >}}

```js
const shP = await show`{{Subscript[p, 11], 1 - Subscript[p, 11]}, {Subscript[p, 12], 1 - Subscript[p, 12]}, {Subscript[p, 21], 1 - Subscript[p, 21]}, {Subscript[p, 22], 1 - Subscript[p, 22]}}`
```

$$
\mathbf{P} = \left(
\begin{array}{cc}
 p_{11} & 1-p_{11} \\
 p_{12} & 1-p_{12} \\
 p_{21} & 1-p_{21} \\
 p_{22} & 1-p_{22} \\
\end{array}
\right)
$$

{{< marginnote >}}The policy as a matrix from states to state-action pairs: $v_\pi = \boldsymbol\Pi\mathbf{q}_\pi$.{{< /marginnote >}}

```js
const shPi = await show`{{Subscript[\[Pi], 1], 1 - Subscript[\[Pi], 1], 0, 0}, {0, 0, Subscript[\[Pi], 2], 1 - Subscript[\[Pi], 2]}}`
```

$$
\boldsymbol\Pi = \left(
\begin{array}{cccc}
 \pi _1 & 1-\pi _1 & 0 & 0 \\
 0 & 0 & \pi _2 & 1-\pi _2 \\
\end{array}
\right)
$$

{{< marginnote >}}The expected rewards of the four pairs.{{< /marginnote >}}

```js
const shR = await show`{Subscript[r, 11], Subscript[r, 12], Subscript[r, 21], Subscript[r, 22]}`
```

$$
\mathbf{r} = \left\{r_{11},r_{12},r_{21},r_{22}\right\}
$$

{{< marginnote >}}The potentials of the two states.{{< /marginnote >}}

```js
const shPhi = await show`{Subscript[\[CapitalPhi], 1], Subscript[\[CapitalPhi], 2]}`
```

$$
\boldsymbol\Phi = \left\{\Phi _1,\Phi _2\right\}
$$

{{< marginnote >}}The four Bellman equations {{< eqref "eq:mdp-bellman-q" >}}, $\mathbf{q} = \mathbf{r} + \gamma\mathbf{P}\boldsymbol\Pi\mathbf{q}$, solved for $\mathbf{q}_\pi$.{{< /marginnote >}}

```js
const shQ = await show`Function[{r, P, \[CapitalPi]}, Inverse[IdentityMatrix[4] - \[Gamma] P . \[CapitalPi]] . r]`
```

$$
\mathbf{q}_\pi = \{r,P,\Pi \}\mapsto (\text{IdentityMatrix}[4]-\gamma  P.\Pi )^{-1}.r
$$

{{< marginnote >}}The shaping bonus is linear in the potentials: with $\mathbf{E}$ picking the current state of each pair, the expected shaped rewards $r_{sa} + \gamma\sum_{s'}p(s' \mid s, a)\Phi(s') - \Phi(s)$ are $\mathbf{r} + (\gamma\mathbf{P} - \mathbf{E})\boldsymbol\Phi$.{{< /marginnote >}}

```js
const shD = await show`\[Gamma] ${shP} - {{1, 0}, {1, 0}, {0, 1}, {0, 1}}`
```

$$
\gamma\mathbf{P} - \mathbf{E} = \left(
\begin{array}{cc}
 -1+\gamma  p_{11} & \gamma  \left(1-p_{11}\right) \\
 -1+\gamma  p_{12} & \gamma  \left(1-p_{12}\right) \\
 \gamma  p_{21} & -1+\gamma  \left(1-p_{21}\right) \\
 \gamma  p_{22} & -1+\gamma  \left(1-p_{22}\right) \\
\end{array}
\right)
$$

{{< marginnote >}}$q_\pi$ with the shaped minus $q_\pi$ with the original rewards.{{< /marginnote >}}

```js
await show`Simplify[${shQ}[${shR} + ${shD} . ${shPhi}, ${shP}, ${shPi}] - ${shQ}[${shR}, ${shP}, ${shPi}]]`
```

$$
\mathbf{q}'_\pi - \mathbf{q}_\pi = \left\{-\Phi _1,-\Phi _1,-\Phi _2,-\Phi _2\right\}
$$

The difference is $-\Phi(s)$ for both actions of each state, for every policy, every dynamics and every $\gamma$; this is the whole content of the theorem, since the optimal policy is found by comparing actions within a state.

### Beyond Hand-Made Rewards {#sec:front-reward-beyond}

Other routes to a good reward avoid hand design altogether. Skinner's **shaping** in the psychological sense changes the *task* gradually, rewarding successive approximations to the target behavior, so that the agent is always in a regime where reward is frequent; in machine learning this is a curriculum. When an expert is available, **imitation learning** copies its behavior by supervised learning, and **inverse reinforcement learning**{{< index "inverse reinforcement learning" >}} seeks a reward under which the expert is optimal, then optimizes it.{{< cite "ng2000" >}} The problem is ill-posed (a constant reward makes every policy optimal), so assumptions such as linearity in known features are needed.

The trial-and-error search for a reward can also be automated: treat the reward function as a parameter and optimize it for a *designer's* objective, evaluating each candidate by the performance of an agent trained with it. Experiments with this bilevel *optimal reward problem* found, surprisingly, that the best reward for a bounded agent is often *not* the designer's objective itself.{{< cite "singh2009" >}} An agent with limited time, memory or perception may do better on the designer's goal by pursuing a different one, just as evolution gave us a taste for sweetness and fat as observable proxies for a fitness we cannot observe. Rewards can finally depend on internal quantities, such as novelty, surprise or learning progress: **intrinsic motivation**{{< index "intrinsic motivation" >}}, the computational analogue of curiosity.{{< cite "schmidhuber1991,singh2004" >}}

## Remaining Issues {#sec:front-issues}

Suppose everything above works. Sutton and Barto list six problems that would still stand between the methods of the book and a general learning agent.

1. **Deep learning that works incrementally and online.** Neural networks learn well from large shuffled batches, replayed data or many parallel actors, all of which are workarounds for *catastrophic interference*: new learning overwrites old. An honest assessment, in the authors' words, is that current methods are not well suited to online learning.
2. **Representation learning.** How can experience produce features that make *future* learning generalize better? In reinforcement learning this is the problem of learning the state-update function $u$, possibly guided by auxiliary GVFs.
3. **Planning with learned models.** Planning has been spectacular when the model is given (Go, chess), but rarely succeeds with models learned from data. Models must be learned selectively: those parts that matter for planning, with options at several time scales.
4. **Automatic task selection.** Which GVFs, options and auxiliary tasks should the agent pose to itself? Today a designer chooses; the cumulants, policies and termination functions should themselves become objects the agent searches over, a hierarchy of questions to match the hierarchy of answers.
5. **Curiosity: the interaction between behavior and learning.** When many tasks are learned off-policy from one stream of experience, the choice of actions decides what is learned. Measures of learning progress can serve as intrinsic rewards and give a computational analogue of play.
6. **Safety.** Agents embedded in the physical world must explore without causing harm, and their rewards must express what we want.

## The Future of Artificial Intelligence {#sec:front-future}

Sutton and Barto end with the observation that superhuman performance in Go is not general intelligence, and that reinforcement learning, being about learning from interaction, will be a component of any agent that has general adaptability. The working assumption behind the whole book is the **reward hypothesis**{{< index "reward hypothesis" >}}, in the words of Sutton and Barto's Section 3.2: "that all of what we mean by goals and purposes can be well thought of as the maximization of the expected value of the cumulative sum of a received scalar signal (called reward)."{{< cite "sutton2018" >}}

Because reinforcement learning is optimization, it inherits optimization's dangers. An agent maximizes what it is rewarded for, not what its designer meant: the theme of Goethe's sorcerer's apprentice and of Wiener's "monkey's paw", which grants "what you ask for, not what you should have asked for". There are two separate problems: ensuring that the *learned* behavior serves our goals, and ensuring that behavior *during learning* is acceptably safe. Neither is new: engineers have long optimized designs under constraints and controlled aircraft and chemical plants with adaptive controllers, guided by risk-management practice and stability theory. Simulators help, but the full promise of reinforcement learning requires agents that learn in the real world, and the book closes with Herbert Simon's reminder that we are designers of that future, not spectators.

## Beyond the Book: What Happened Next {#sec:front-beyond}

The frontiers of 2018 have moved. This section reports, briefly and with the primary sources, the developments that most directly continue the themes of this chapter.{{< sidenote >}}**Beyond Sutton and Barto (2018).** The results in this section were published between 2017 and 2025: distributional RL (2017–2018), offline RL and the Decision Transformer (2020–2022), Dreamer (2023, in *Nature* 2025), the reward-hypothesis analyses (2021–2023) and loss of plasticity (2024). The book mentions only the first of these, in its bibliographical remarks.{{< /sidenote >}}

### Distributional Reinforcement Learning {#sec:front-distributional}

Instead of the expected return, learn its whole distribution. Let $Z^\pi(s, a)$ be the random return from $(s, a)$ under $\pi$; then the **distributional Bellman equation**{{< index "distributional reinforcement learning" >}} holds in law,

$$
Z^\pi(s, a) \overset{D}{=} R + \gamma Z^\pi(S', A'), \qquad S' \sim p(\cdot \mid s, a),\ A' \sim \pi(\cdot \mid S'), \label{eq:front-dist-bellman}
$$

and taking expectations returns the ordinary Bellman equation {{< eqref "eq:mdp-bellman-q" >}}. Bellemare, Dabney and Munos proved that the evaluation operator $\mathcal{T}^\pi$ defined by the right side is a $\gamma$-contraction in the *maximal Wasserstein metric* $\bar d_p(Z_1, Z_2) = \sup_{s,a} W_p(Z_1(s, a), Z_2(s, a))$, so that by {{< xref "thm:toolkit-banach" "full" >}} it has a unique fixed point $Z^\pi$; the optimality version, by contrast, is not a contraction, although the means of its iterates still converge to $q_*$.{{< cite "bellemare2017" >}} The proof idea for $W_1$ is a coupling: shifting by $R$ does not change distances, scaling by $\gamma$ multiplies them by $\gamma$, and a mixture over $S'$ is no farther apart than the worst pair of components. Their agent C51 represents each $Z(s, a)$ on 51 fixed atoms, projects the sampled target $r + \gamma z$ back onto the atoms and minimizes a cross-entropy; QR-DQN instead fixes the probabilities and learns the atom *locations* as quantiles by quantile regression, which minimizes a Wasserstein distance directly and closes the gap between theory and algorithm.{{< cite "dabney2018" >}} Distributional agents were much better than DQN on Atari, partly because predicting a distribution is a rich auxiliary task in the sense of {{< xref "sec:front-aux" "full" >}}.{{< cite "rowland2018" >}} The simplest distributional rule, TD with different step sizes for positive and negative errors, learns *expectiles* of the return ({{< xref "prop:brain-expectile" "full" >}}), and it is this form that has been found in dopamine neurons ({{< xref "sec:brain-distributional" "full" >}}).

{{< marginnote >}}Return distributions are lists of (probability, atom) pairs $x$. One branch $\operatorname{br}(z, p)$ of the backup, a transition of probability $p$ to a state with return distribution $z$ and reward $r$: scale each probability by $p$ and map each atom to $r + \gamma\cdot$atom.{{< /marginnote >}}

```js
const zBranch = await show`Function[{z, p}, Map[Function[x, {p, \[Gamma]} x + {0, r}], z]]`
```

$$
\operatorname{br} = \{z,p\}\mapsto (x\mapsto \{p,\gamma \} x+\{0,r\})\text{/@}z
$$

{{< marginnote >}}Two states, each moving to state 1 or 2 with probabilities $p_1, 1 - p_1$: the mean of the distributional backup (the two branches joined) minus the ordinary Bellman backup of the means.{{< /marginnote >}}

```js
await show`Simplify[Total[Times @@@ Join[${zBranch}[{{a, Subscript[z, 1]}, {1 - a, Subscript[z, 2]}}, Subscript[p, 1]], ${zBranch}[{{b, Subscript[z, 3]}, {1 - b, Subscript[z, 4]}}, 1 - Subscript[p, 1]]]] - (r + \[Gamma] (Subscript[p, 1] (a Subscript[z, 1] + (1 - a) Subscript[z, 2]) + (1 - Subscript[p, 1]) (b Subscript[z, 3] + (1 - b) Subscript[z, 4])))]`
```

$$
\mathbb{E}\bigl[(\mathcal{T}^\pi Z)(s)\bigr] - \Bigl(r + \gamma\sum_{s'} p(s' \mid s)\,\mathbb{E}[Z(s')]\Bigr) = 0
$$

{{< marginnote >}}A contraction instance: $Z_1 = (\delta_0,\ \frac12\delta_0 + \frac12\delta_2)$, the return distributions of states 1 and 2 as lists of (probability, atom) pairs,{{< /marginnote >}}

```js
const dZ1 = await show`{{{1, 0}}, {{1/2, 0}, {1/2, 2}}}`
```

$$
Z_1 = \left\{\left(
\begin{array}{cc}
 1 & 0 \\
\end{array}
\right),\left(
\begin{array}{cc}
 \frac{1}{2} & 0 \\
 \frac{1}{2} & 2 \\
\end{array}
\right)\right\}
$$

{{< marginnote >}}and $Z_2 = (\frac12\delta_1 + \frac12\delta_{-1},\ \delta_3)$.{{< /marginnote >}}

```js
const dZ2 = await show`{{{1/2, 1}, {1/2, -1}}, {{1, 3}}}`
```

$$
Z_2 = \left\{\left(
\begin{array}{cc}
 \frac{1}{2} & 1 \\
 \frac{1}{2} & -1 \\
\end{array}
\right),\left(
\begin{array}{cc}
 1 & 3 \\
\end{array}
\right)\right\}
$$

{{< marginnote >}}The cumulative distribution function $F(x)$ of a distribution $d$ given as such a list,{{< /marginnote >}}

```js
const zCdf = await show`Function[d, CDF[EmpiricalDistribution[Rule @@ Transpose[d]], x]]`
```

$$
F = d\mapsto \text{CDF}\left[\text{EmpiricalDistribution}\left[\text{Rule}\text{@@}d^T\right],x\right]
$$

{{< marginnote >}}and the Wasserstein distance $W_1 = \int\lvert F - G\rvert$ between two distributions with CDFs $F$, $G$ supported in $[-10, 10]$.{{< /marginnote >}}

```js
const wass1 = await show`Function[{F, G}, Integrate[Abs[F - G], {x, -10, 10}, Assumptions -> 0 < \[Gamma] < 1]]`
```

$$
W_1 = \{F,G\}\mapsto \text{Integrate}[| F-G| ,\{x,-10,10\},\text{Assumptions}\to 0<\gamma <1]
$$

{{< marginnote >}}The backup of $Z_1$ with $p_1 = \frac12$ and $r = 0$; both states have the same transitions, so this is $\mathcal{T}Z_1$ at either state.{{< /marginnote >}}

```js
const tZ1 = await show`Join[${zBranch}[${dZ1}[[1]], 1/2], ${zBranch}[${dZ1}[[2]], 1/2]] /. r -> 0`
```

$$
\mathcal{T}Z_1 = \left(
\begin{array}{cc}
 \frac{1}{2} & 0 \\
 \frac{1}{4} & 0 \\
 \frac{1}{4} & 2 \gamma  \\
\end{array}
\right)
$$

{{< marginnote >}}The backup of $Z_2$.{{< /marginnote >}}

```js
const tZ2 = await show`Join[${zBranch}[${dZ2}[[1]], 1/2], ${zBranch}[${dZ2}[[2]], 1/2]] /. r -> 0`
```

$$
\mathcal{T}Z_2 = \left(
\begin{array}{cc}
 \frac{1}{4} & \gamma  \\
 \frac{1}{4} & -\gamma  \\
 \frac{1}{2} & 3 \gamma  \\
\end{array}
\right)
$$

{{< marginnote >}}$\bar d_1(Z_1, Z_2)$, the larger of the distances at the two states, and $\bar d_1(\mathcal{T}Z_1, \mathcal{T}Z_2)$.{{< /marginnote >}}

```js
await show`{Max[MapThread[${wass1}[${zCdf}[#1], ${zCdf}[#2]] &, {${dZ1}, ${dZ2}}]], ${wass1}[${zCdf}[${tZ1}], ${zCdf}[${tZ2}]]}`
```

$$
\bigl(\bar d_1(Z_1, Z_2),\ \bar d_1(\mathcal{T}Z_1, \mathcal{T}Z_2)\bigr) = \left\{2,\frac{3 \gamma }{2}\right\}
$$

The backup shrinks the distance from $2$ to $\frac{3}{2}\gamma \le 2\gamma$, as the contraction property requires. (Both states have the same transitions here, so $\mathcal{T}Z$ is the same at both and one distance suffices.)

### Offline Reinforcement Learning and Sequence Models {#sec:front-offline}

**Offline**{{< index "offline reinforcement learning" >}} (or batch) RL learns a policy from a fixed dataset with no further interaction, as in the web-services case of {{< xref "sec:app-web" "full" >}}. The survey of Levine, Kumar, Tucker and Fu identifies the central obstacle: the Q-learning target $\max_{a'} \hat q(s', a')$ queries actions the data never contain, their estimates are unconstrained, the maximization selects exactly the overestimated ones, and without new data the errors are never corrected.{{< cite "levine2020" >}} Two answers became standard. **Conservative Q-learning**, whose loss is written out in {{< xref "sec:off-beyond" "full" >}} as the deadly triad without exploration, adds to the TD loss a penalty that pushes down the values of all actions (softly, the largest) and up those of actions in the data, and yields a lower bound on the value of the learned policy.{{< cite "kumar2020" >}} **Implicit Q-learning** never evaluates an unseen action: it fits $\hat v(s)$ to an upper *expectile* of $\hat q(s, a)$ over the dataset's actions (the statistic of {{< xref "prop:brain-expectile" "full" >}}), using the asymmetric loss $\lvert\tau - \mathbb{1}\{u < 0\}\rvert u^2$, fits $\hat q(s, a)$ to $r + \gamma\hat v(s')$, and extracts a policy by advantage-weighted regression.{{< cite "kostrikov2022" >}} As $\tau \to 1$ the expectile approaches the maximum over the actions that actually occur, an in-sample version of the Bellman optimality backup:

{{< marginnote >}}The $\tau$-expectile $m$ of a two-point distribution on $\{0, 1\}$ (mass $p$ at $1$) solves $\tau p(1 - m) = (1 - \tau)(1 - p)m$.{{< /marginnote >}}

```js
const expectile = await show`m /. First[Solve[\[Tau] p (1 - m) == (1 - \[Tau]) (1 - p) m, m]]`
```

$$
m_\tau = \frac{p \tau }{1-p-\tau +2 p \tau }
$$

{{< marginnote >}}The expectile at $\tau = \frac12$ and as $\tau \to 1$.{{< /marginnote >}}

```js
await show`{${expectile} /. \[Tau] -> 1/2, Limit[${expectile}, \[Tau] -> 1]}`
```

$$
\bigl(m_{1/2},\ \lim_{\tau\to 1} m_\tau\bigr) = \{p,1\}
$$

The $\frac12$-expectile is the mean (SARSA-like evaluation of the data's policy); the limit is the largest value in the support (Q-learning restricted to the data). The **Decision Transformer** went further and dropped value functions: a transformer is trained by supervised learning on trajectories written as sequences $(\hat G_1, s_1, a_1, \hat G_2, s_2, a_2, \ldots)$, where $\hat G_t$ is the return-to-go, and at test time it is prompted with the return one wishes to achieve.{{< cite "chen2021" >}} It matched TD-based offline methods on standard benchmarks with no bootstrapping at all; but conditioning on an observed return confuses skill with luck in stochastic environments, which is exactly what the expectations of the Bellman equation average out.

### World Models and Planning with Learned Models {#sec:front-world-models}

The third remaining issue, planning with learned models, saw the most progress. Ha and Schmidhuber trained a variational autoencoder to compress frames, a recurrent network to predict the next code, and a tiny controller on top, and showed that the controller could be trained entirely inside the model's "dream".{{< cite "ha2018" >}} **DreamerV3** learns a recurrent latent-state model from replayed experience and trains an actor-critic on imagined latent trajectories, which is Dyna ({{< xref "alg:plan-dynaq" "full" >}}) with a learned deep model and, in the terms of {{< xref "sec:front-state" "full" >}}, a learned state-update function; it was the first algorithm to collect diamonds in Minecraft from scratch.{{< cite "hafner2025" >}} MuZero took the complementary route of a model that predicts only rewards, values and policies. Both are described in {{< xref "sec:plan-beyond" "full" >}}.

### Options, Successor Features and GVFs Revisited {#sec:front-options-beyond}

Where do options come from? The **option-critic** architecture learns intra-option policies $\pi_{\omega, \boldsymbol\theta}$ and terminations $\beta_{\omega, \boldsymbol\vartheta}$ by gradient ascent, using an intra-option policy-gradient theorem (the analogue of {{< xref "thm:pg-theorem" "full" >}}) and a termination gradient that raises $\beta_\omega(s')$ in proportion to the *disadvantage* $v_\Omega(s') - q_\Omega(s', \omega)$ of continuing: stop an option when another would be better.{{< cite "bacon2017" >}} Without a cost of deliberation, the learned options tend to shrink to single steps, a reminder that the *purpose* of temporal abstraction must be specified somewhere. **Successor features** generalize the successor representation of {{< xref "sec:brain-sr" "full" >}} and are vector-valued GVFs: if rewards are linear in features, $r = \boldsymbol\phi^\top\mathbf{w}$, then $q_\pi(s, a) = \boldsymbol\psi_\pi(s, a)^\top\mathbf{w}$ with $\boldsymbol\psi_\pi$ the GVF whose cumulant is $\boldsymbol\phi$, so a new task (a new $\mathbf{w}$) is evaluated without learning. Given policies $\pi_1, \ldots, \pi_n$, *generalized policy improvement* acts by $\arg\max_a \max_i q_{\pi_i}(s, a)$ and is guaranteed to be at least as good as each $\pi_i$, a multi-policy version of {{< xref "thm:dp-policy-improvement" "full" >}}.{{< cite "barreto2017" >}}

### Exploration Bonuses {#sec:front-exploration}

Intrinsic rewards became the standard answer to hard exploration in Atari. The *intrinsic curiosity module* rewards the error of a forward model in a learned feature space.{{< cite "pathak2017" >}} **Random network distillation** is simpler: a fixed, randomly initialized network $f$ maps observations to vectors, a predictor $\hat f$ is trained to imitate it on the states visited, and the bonus $\lVert\hat f(s) - f(s)\rVert^2$ is large exactly where the agent has rarely been. Because the target is a deterministic function of the observation, the bonus cannot be inflated by unpredictable noise (the "noisy TV" that traps prediction-error curiosity), and RND was the first method to exceed average human performance on Montezuma's Revenge without demonstrations.{{< cite "burda2019" >}} These bonuses are Schmidhuber's curiosity made scalable, and Agent57 ({{< xref "sec:app-beyond" "full" >}}) combines them with a schedule over exploration weights.

### Continual Learning and Loss of Plasticity {#sec:front-continual}

The first remaining issue turned out to be deeper than catastrophic forgetting. Dohare and colleagues showed that standard deep networks trained on a long sequence of tasks progressively lose the ability to learn at all: on a sequence of binary ImageNet tasks, accuracy on new tasks fell to the level of a linear network, across architectures, optimizers and activation functions, and the same happened in reinforcement learning.{{< cite "dohare2024" >}} The cure they proposed, *continual backpropagation*, keeps reinitializing a small fraction of the least-used hidden units, maintaining the diversity that random initialization provides at the start. Sutton, Bowling and Pilarski's *Alberta Plan* makes this setting central to a research program: an agent that learns continually from a single stream of ordinary experience, with GVFs, options and learned models as its building blocks, much as this chapter outlines.{{< cite "sutton2022" >}}

### Is Reward Enough? {#sec:front-reward-enough}

Silver, Singh, Precup and Sutton argued that "intelligence, and its associated abilities, can be understood as subserving the maximisation of reward", so that perception, language, social intelligence and generalization would all emerge in an agent maximizing reward in a rich enough environment.{{< cite "silver2021" >}} Two formal analyses sharpened the claim. Abel and colleagues showed that some natural tasks, specified as a set of acceptable policies or as orderings over behaviors or trajectories, cannot be expressed by any Markov reward function, and gave algorithms that decide when one exists.{{< cite "abel2021" >}} Bowling, Martin, Abel and Dabney characterized exactly when the reward hypothesis holds: preferences over outcomes are representable as expected cumulative Markov reward if and only if they satisfy the four von Neumann–Morgenstern axioms of expected utility and one further axiom, *temporal $\gamma$-indifference*, which ties the preferences across time to a discount.{{< cite "bowling2023" >}} Risk-sensitive objectives, like the downside limits of Watson's wagering in {{< xref "sec:app-watson" "full" >}}, violate it unless the state is augmented. On the practical side, *reward hacking*, the gap between a proxy reward and the intended one that an optimizer exploits, received a formal definition.{{< cite "skalse2022" >}}

### Reinforcement Learning for Language Models {#sec:front-llm}

The largest deployment of reinforcement learning since the book is the fine-tuning of language models: RLHF with a reward model learned from human comparisons, direct preference optimization which removes the explicit reward model, and GRPO with verifiable rewards for reasoning.{{< cite "christiano2017,ouyang2022,rafailov2023,shao2024,deepseekai2025" >}} The algorithms are policy-gradient methods and are derived in {{< xref "sec:pg-llm" "full" >}}; the case studies are in {{< xref "sec:app-beyond" "full" >}}. In the vocabulary of this chapter, they are experiments in reward design at an unprecedented scale: learned rewards, KL penalties as protection against reward hacking, and verifiable rewards as a way of making the reward signal trustworthy.

## Looking Back {#sec:front-looking-back}

From the tic-tac-toe player of {{< xref "ch:intro" "full" >}} to a glider riding thermals and a language model learning to reason, much less has changed underneath than on the surface. Every method in this companion estimates values or a policy from experience and improves each against the other, in the loop of generalized policy iteration ({{< xref "sec:dp-gpi" "full" >}}). Every method takes a position along the same few axes: sample or expected updates, bootstrapping or complete returns, learning about the policy it follows or about another one. Each had to cross from tables, where the theory is complete, to function approximation, where the deadly triad ({{< xref "sec:off-deadly-triad" "full" >}}) marks the limit of what can be guaranteed. And one quantity, the TD error {{< eqref "eq:td-error" >}}, the difference between successive predictions, drove the backgammon network, the Atari player and, it seems, the dopamine neurons of a monkey waiting for juice.

The frontiers of this chapter are what that loop does not yet provide: agents that predict many things, act at many time scales, build their own state, keep learning without losing the ability to learn, and pursue rewards that say what we mean. They are open problems, not loose ends, and they are being attacked with the ideas of these pages: value functions, Bellman equations, and learning from the gap between what was expected and what happened. That last idea is the one to keep. An agent that compares each prediction with the next, and changes a little every time, needs neither a teacher nor the final outcome to keep getting better.

## Exercises {#sec:front-exercises}

{{< thm kind="exercise" label="ex:front-average-options" >}}
(Sutton and Barto, Exercise 17.1.) Write the Bellman equation for a hierarchical policy $\mu$ in the average-reward setting of {{< xref "sec:ctl-average-reward" "full" >}}, analogous to {{< eqref "eq:front-smdp-bellman" >}}. What are the parts of the option model now? Compute the new part for the corridor option of {{< xref "sec:front-option-models" "full" >}}.
{{< /thm >}}

{{< details summary="Solution" >}}
Without discounting, the transition part becomes a true probability distribution of the termination state, $p(s' \mid s, \omega) = \Pr\{S_\tau = s' \mid S_0 = s, \omega\}$, and the reward part the undiscounted sum $r(s, \omega) = \mathbb{E}[R_1 + \cdots + R_\tau]$. Differential returns subtract $r(\mu)$ per *time step*, so an option that lasts longer must be charged more, and a third part is needed, the expected duration $d(s, \omega) = \mathbb{E}[\tau \mid S_0 = s, \omega]$. Repeating the proof of {{< xref "thm:front-smdp-bellman" "full" >}} with $G_t = \sum_k (R_{t+k} - r(\mu))$ gives

$$
v_\mu(s) = \sum_{\omega}\mu(\omega \mid s)\Bigl[r(s, \omega) - r(\mu)\,d(s, \omega) + \sum_{s'}p(s' \mid s, \omega)\,v_\mu(s')\Bigr],
$$

the Bellman equation of an average-reward semi-Markov decision process. The duration is a GVF with cumulant $1$ and continuation $1 - \beta_\omega$, so $\mathbf{d}_\omega = (\mathbf{I} - \mathbf{P}_{\pi_\omega}(\mathbf{I} - \mathbf{B}))^{-1}\mathbf{1}$.

{{< marginnote >}}Expected duration of the corridor option from state 1: two geometric waiting times with success probability $q$.{{< /marginnote >}}

```js
await show`Simplify[(Inverse[IdentityMatrix[3] - ${Pw} . (IdentityMatrix[3] - ${Bw})] . {1, 1, 1})[[1]]]`
```

$$
d(1, \omega) = \frac{2}{q}
$$
{{< /details >}}

{{< thm kind="exercise" label="ex:front-shaping-loop" >}}
In a two-state episodic task the agent starts in $A$, whose only action moves it to $B$. In $B$ it can *finish* (reward $1$, episode ends) or go *back* to $A$ (reward $0$). The designer adds a subgoal bonus $b > 0$ for entering $B$. For which $b$ is it optimal never to finish? Show that the potential-based bonus $\gamma\Phi(B) - \Phi(A)$ on $A \to B$ and $\gamma\Phi(A) - \Phi(B)$ on $B \to A$ cannot create this behavior.
{{< /thm >}}

{{< details summary="Solution" >}}
Without the bonus, finishing is optimal: $v(B) = 1$, $v(A) = \gamma$. With the bonus, the looping policy has $v(A) = b + \gamma v(B)$ and $v(B) = \gamma v(A)$, so $v(A) = b/(1 - \gamma^2)$ and $v(B) = \gamma b/(1 - \gamma^2)$. Looping beats finishing in $B$ when $\gamma b/(1 - \gamma^2) > 1$:

{{< marginnote >}}Condition for the loop $B \to A \to B$ to be worth more than the goal.{{< /marginnote >}}

```js
await show`Reduce[\[Gamma] b/(1 - \[Gamma]^2) > 1 && 0 < \[Gamma] < 1 && b > 0, b]`
```

$$
\left\{\text{loop optimal}\right\} \iff 0<\gamma <1\land b>\frac{1-\gamma ^2}{\gamma }
$$

For $\gamma = 0.9$ a bonus of $0.22$, less than a quarter of the true reward, already makes the agent circle forever. With potential-based shaping the discounted bonus collected around the loop, starting in $B$, is $(\gamma\Phi(A) - \Phi(B)) + \gamma(\gamma\Phi(B) - \Phi(A)) = -(1 - \gamma^2)\Phi(B)$, the same as the telescoping sum $\gamma^2\Phi(B) - \Phi(B)$ of {{< xref "thm:front-shaping" "full" >}}. Summed over the infinitely many laps of the looping policy, the discounted bonus is $-(1 - \gamma^2)\Phi(B)\sum_{k \ge 0}\gamma^{2k} = -\Phi(B)$; finishing from $B$ collects $\gamma\Phi(\text{terminal}) - \Phi(B) = -\Phi(B)$ as well. Both options are shifted by the same amount, so the comparison between looping and finishing is unchanged, as the theorem guarantees.
{{< /details >}}

{{< thm kind="exercise" label="ex:front-wiewiora" >}}
Let tabular Q-learning ({{< xref "alg:td-qlearning" "full" >}}) run on the shaped rewards {{< eqref "eq:front-shaping" >}} from $Q'_0 \equiv 0$, and a second copy run on the original rewards from $Q_0(s, a) = \Phi(s)$, both with the same step sizes and the same experience. Show by induction that $Q'_t(s, a) = Q_t(s, a) - \Phi(s)$ for all $t$, and conclude that the two agents make identical greedy (or $\varepsilon$-greedy, or soft-max) choices.
{{< /thm >}}

{{< details summary="Solution" >}}
The claim holds at $t = 0$. Suppose it holds at $t$ and the transition $(S_t, A_t, R_{t+1}, S_{t+1})$ is observed. The shaped TD error is

$$
\begin{aligned}
\delta'_t &= R_{t+1} + \gamma\Phi(S_{t+1}) - \Phi(S_t) \\
&\quad + \gamma\max_a\bigl(Q_t(S_{t+1}, a) - \Phi(S_{t+1})\bigr) - \bigl(Q_t(S_t, A_t) - \Phi(S_t)\bigr) \\
&= R_{t+1} + \gamma\max_a Q_t(S_{t+1}, a) - Q_t(S_t, A_t) = \delta_t,
\end{aligned}
$$

because the $\Phi$ terms cancel in pairs (the max of a shifted function is the shifted max). The two updates add the same $\alpha\delta_t$ to the same entry, so the relation holds at $t + 1$. In every state the two tables differ by a constant across actions, so $\arg\max$, $\varepsilon$-greedy and soft-max choices coincide; with the same random numbers the two agents generate the same experience forever. Shaping with $\Phi$ is therefore equivalent to optimistic or pessimistic initialization by $\Phi$. The same induction works for tabular Sarsa; with function approximation the equivalence requires $\Phi$ to be exactly representable by the approximator.
{{< /details >}}

{{< thm kind="exercise" label="ex:front-belief" >}}
In the example of {{< xref "sec:front-wl-belief" "full" >}} with switching probability $e > 0$, suppose the sensor reports "state 1" forever. Show that the belief converges to a fixed point $b^* < 1$, find it, and evaluate it for $e = 0.1$, $q = 0.8$. What does this say about approximating the belief by the last $k$ observations?
{{< /thm >}}

{{< details summary="Solution" >}}
The update $b \mapsto u(b)$ is a monotone Möbius map of $[0, 1]$; its fixed point in $(0, 1)$ is the limit.

{{< marginnote >}}The fixed point of the belief update under a constant report, for $0 < e < \frac12 < q < 1$.{{< /marginnote >}}

```js
const bStar = await show`b /. First[Solve[(${bel}[{b, 1 - b}, {{1 - e, e}, {e, 1 - e}}, {q, 1 - q}])[[1]] == b && 0 < b < 1, b, Assumptions -> 0 < e < 1/2 && 1/2 < q < 1]]`
```

$$
\begin{aligned}
b^* = {} & \frac{1-e-2 q+4 e q}{2 (-1+2 e) (-1+2 q)}+ \\ &\qquad \frac{\sqrt{1-2 e+e^2-4 q+8 e q+4 q^2-8 e q^2}}{2 (1-2 e) (-1+2 q)}
\end{aligned}
$$

{{< marginnote >}}Its value for a sensor right four times out of five and a switch every ten steps on average.{{< /marginnote >}}

```js
await show`N[${bStar} /. {e -> 1/10, q -> 4/5}]`
```

$$
b^*\big|_{e = 0.1,\ q = 0.8} = 0.964473
$$

The belief never reaches certainty, because the hidden state may have switched since the last report; it saturates at $b^* \approx 0.96$. The map contracts towards $b^*$ geometrically, so after a handful of identical reports the belief is within any tolerance of $b^*$: the influence of old observations decays exponentially. Hence a window of the last $k$ observations, with $k$ of the order of the contraction's time constant, is an approximately Markov state for this process, while for $e = 0$ (where reports accumulate forever) no finite window suffices and a counter is needed.
{{< /details >}}
