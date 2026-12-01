---
title: "On-policy Prediction with Approximation"
linkTitle: "Prediction with Approximation"
weight: 10
label: "ch:vfa"
---

{{< newthought "A table cannot generalize." />}} Every method of Part I, up to the Dyna and tree-search planners of {{< xref "ch:planning" "full" >}}, stores one number per state (or per state–action pair), and learning about one state teaches nothing about any other. In a game of backgammon, a camera image or a robot's sensor readings, almost every state the agent meets is new, so this is no longer a question of memory alone: a table would never be filled. In this chapter we replace the table by a parameterized function $\hat v(s, \mathbf{w}) \approx v_\pi(s)$ with a weight vector $\mathbf{w} \in \mathbb{R}^d$, $d \ll |\mathcal{S}|$, and ask what happens to the prediction problem of {{< xref "ch:td" "full" >}} when changing one weight changes the estimated value of many states at once.{{< cite "sutton2018" >}} The answer has three parts: an objective that says which errors matter, the *semi-gradient* methods that bootstrap towards it, and, for linear functions, a complete theory of where semi-gradient TD converges and how far that point can be from the best possible one.

The policy $\pi$ is fixed throughout; control is the subject of {{< xref "ch:control-approx" "full" >}}. One consequence of approximation is worth stating at once. If $\hat v$ cannot depend on some aspect of the state, the agent behaves as if that aspect were unobservable; all results of this chapter therefore hold unchanged for partially observable problems, in which the "state" is whatever the features see. What approximation cannot do is *add* memory of past observations to the state.

## Value Prediction as Supervised Learning {#sec:vfa-supervised}

Every prediction method of Part I can be written as a sequence of individual updates $s \mapsto u$: the estimated value of state $s$ is moved towards an **update target**{{< index "update target" >}} $u$. Monte Carlo uses $S_t \mapsto G_t$, TD(0) uses $S_t \mapsto R_{t+1} + \gamma\hat v(S_{t+1}, \mathbf{w}_t)$, $n$-step TD uses $S_t \mapsto G_{t:t+n}$, and the DP backup uses $s \mapsto \mathbb{E}_\pi[R_{t+1} + \gamma\hat v(S_{t+1}, \mathbf{w}_t) \mid S_t = s]$. In the tabular case an update touched one entry; now we hand the pair $(s, u)$ to a learning method as a *training example* of the input–output behavior we want, and let it decide how to change $\mathbf{w}$. Value prediction becomes regression, and in principle any method of supervised learning may be used.

Two features of reinforcement learning restrict the choice. First, data arrive one at a time while the agent acts, so the learner must be incremental and online; methods that need a fixed training set and many passes over it fit poorly. Second, the targets are **nonstationary**{{< index "nonstationary target" >}}. In control the policy, and with it $v_\pi$, changes as learning proceeds; and even for a fixed policy every bootstrapped target contains the current estimate $\hat v(\cdot, \mathbf{w}_t)$, so the regression problem moves as we solve it. Supervised learning with moving targets is the theme of the chapter.

## The Prediction Objective {#sec:vfa-objective}

With fewer weights than states we cannot make every value right: improving one state makes others worse. We must say which states we care about, through a distribution $\mu(s) \ge 0$, $\sum_s \mu(s) = 1$, and measure the **mean squared value error**{{< index "mean squared value error" >}}

$$
\overline{\mathrm{VE}}(\mathbf{w}) \doteq \sum_{s \in \mathcal{S}} \mu(s)\bigl[v_\pi(s) - \hat v(s, \mathbf{w})\bigr]^2 . \label{eq:vfa-ve}
$$

Its square root is a typical size of the error in value units. The natural weighting, and the only one studied in this chapter, is the fraction of time spent in each state while following $\pi$: the **on-policy distribution**{{< index "on-policy distribution" >}}. In a continuing task it is the stationary distribution of the Markov chain that $\pi$ induces, $\mu^\top = \mu^\top\mathbf{P}$ with $\mathbf{P}_{s s'} = \sum_a \pi(a \mid s)\,p(s' \mid s, a)$ (see {{< xref "sec:toolkit-markov" "full" >}}). In an episodic task, let $h(s)$ be the probability that an episode starts in $s$ and $\eta(s)$ the expected number of visits to $s$ in one episode. Time is spent in $s$ either by starting there or by arriving from a state $\bar s$ in which time was spent:

$$
\eta(s) = h(s) + \sum_{\bar s} \eta(\bar s)\sum_a \pi(a \mid \bar s)\,p(s \mid \bar s, a), \qquad
\mu(s) = \frac{\eta(s)}{\sum_{s'} \eta(s')} . \label{eq:vfa-eta}
$$

In matrix form $\eta^\top = h^\top(\mathbf{I} - \mathbf{P})^{-1}$, where $\mathbf{P}$ is now substochastic (rows of states that may terminate sum to less than one). Discounting can be folded in as a probability $1 - \gamma$ of terminating at each step, by writing $\gamma\mathbf{P}$ in place of $\mathbf{P}$.

{{< marginnote >}}A weight vector $\mathbf{w}^*$ is a *global* optimum if $\overline{\mathrm{VE}}(\mathbf{w}^*) \le \overline{\mathrm{VE}}(\mathbf{w})$ for all $\mathbf{w}$, a *local* one if this holds in a neighborhood of $\mathbf{w}^*$. For linear $\hat v$ the two coincide; for neural networks a local optimum is usually the best that can be promised.{{< /marginnote >}}

It is not obvious that $\overline{\mathrm{VE}}$ is the right objective: we learn values in order to choose better actions, and the value function that ranks actions best need not have the smallest squared error. Other objectives, built on the Bellman error, appear in {{< xref "ch:offpolicy-approx" "full" >}}. For on-policy prediction $\overline{\mathrm{VE}}$ is clear and measurable, and it will turn out that the bootstrapping methods we use do not even minimize it; they come provably close.

## Stochastic-Gradient and Semi-Gradient Methods {#sec:vfa-sgd}

Assume for a moment that each training example carries the true value, $S_t \mapsto v_\pi(S_t)$, with $S_t \sim \mu$. **Stochastic gradient descent**{{< index "stochastic gradient descent" >}} (SGD) moves the weights a small step against the gradient of the squared error on that one example:

$$
\begin{aligned}
\mathbf{w}_{t+1} &\doteq \mathbf{w}_t - \tfrac{1}{2}\alpha\nabla\bigl[v_\pi(S_t) - \hat v(S_t, \mathbf{w}_t)\bigr]^2 \\
&= \mathbf{w}_t + \alpha\bigl[v_\pi(S_t) - \hat v(S_t, \mathbf{w}_t)\bigr]\nabla\hat v(S_t, \mathbf{w}_t),
\end{aligned}
$$

where $\nabla f(\mathbf{w}) = (\partial f/\partial w_1, \dots, \partial f/\partial w_d)^\top$. Its expectation over $S_t \sim \mu$ is exactly $-\frac{\alpha}{2}\nabla\overline{\mathrm{VE}}(\mathbf{w}_t)$: the per-example step is an unbiased sample of the full gradient step. The step is small on purpose: correcting each example completely would undo the balance between states that an approximation must strike.

The true value is unknown, so we substitute a target $U_t$:

$$
\mathbf{w}_{t+1} \doteq \mathbf{w}_t + \alpha\bigl[U_t - \hat v(S_t, \mathbf{w}_t)\bigr]\nabla\hat v(S_t, \mathbf{w}_t). \label{eq:vfa-semigradient}
$$

The derivation above needed only $\mathbb{E}[U_t \mid S_t = s] = v_\pi(s)$ *and* that $U_t$ does not depend on $\mathbf{w}_t$. The Monte Carlo return satisfies both.

{{< proposition note="Gradient Monte Carlo Descends the Value Error" label="prop:vfa-gradient-mc" >}}
Let $U_t = G_t$ in {{< eqref "eq:vfa-semigradient" >}}, with the weights held fixed during each episode and the accumulated update applied at its end. The expected update of one episode is
$$
\mathbb{E}\Bigl[\sum_{t=0}^{T-1}\bigl(G_t - \hat v(S_t, \mathbf{w})\bigr)\nabla\hat v(S_t, \mathbf{w})\Bigr]
= -\frac{1}{2}\Bigl(\sum_{s}\eta(s)\Bigr)\nabla\overline{\mathrm{VE}}(\mathbf{w}),
$$
with $\mu$ the episodic on-policy distribution {{< eqref "eq:vfa-eta" >}}. Consequently, under the step-size conditions of {{< xref "thm:toolkit-robbins-monro" "full" >}} and standard regularity (bounded rewards, smooth $\hat v$, bounded iterates), gradient Monte Carlo converges with probability one to a stationary point, in practice a local minimum, of $\overline{\mathrm{VE}}$.
{{< /proposition >}}

{{< proof >}}
Write the sum over time as a sum over states visited: $\sum_t f(S_t) = \sum_s \sum_t \mathbb{1}\{S_t = s\}f(s)$. By the Markov property, given $S_t = s$ the return $G_t$ has mean $v_\pi(s)$ whatever happened before $t$, so
$$
\mathbb{E}\Bigl[\sum_t \mathbb{1}\{S_t = s\}\bigl(G_t - \hat v(s, \mathbf{w})\bigr)\Bigr] = \eta(s)\bigl(v_\pi(s) - \hat v(s, \mathbf{w})\bigr).
$$
Multiplying by $\nabla\hat v(s, \mathbf{w})$ and summing over $s$ gives $\sum_s \eta(s)(v_\pi(s) - \hat v(s, \mathbf{w}))\nabla\hat v(s, \mathbf{w}) = -\frac{1}{2}(\sum_{s'}\eta(s'))\nabla\overline{\mathrm{VE}}(\mathbf{w})$. The update is therefore a noisy gradient step whose noise has conditional mean zero given the past episodes, which is the setting of the Robbins–Monro theorem for stochastic gradient descent.
{{< /proof >}}

{{< thm kind="algorithm" note="Gradient Monte Carlo Prediction" label="alg:vfa-gradient-mc" >}}
**Input:** the policy $\pi$; a differentiable $\hat v : \mathcal{S} \times \mathbb{R}^d \to \mathbb{R}$. **Parameter:** step size $\alpha > 0$. **Initialize:** $\mathbf{w} \in \mathbb{R}^d$ arbitrarily (e.g. $\mathbf{w} = \mathbf{0}$).

1. Loop for each episode:
   1. Generate $S_0, A_0, R_1, S_1, \dots, R_T, S_T$ following $\pi$.
   2. For $t = 0, 1, \dots, T-1$: $\mathbf{w} \leftarrow \mathbf{w} + \alpha\,[G_t - \hat v(S_t, \mathbf{w})]\,\nabla\hat v(S_t, \mathbf{w})$.
{{< /thm >}}

### Why "Semi" {#sec:vfa-semi}

Now let the target bootstrap, $U_t = R_{t+1} + \gamma\hat v(S_{t+1}, \mathbf{w}_t)$. The target depends on $\mathbf{w}_t$, so {{< eqref "eq:vfa-semigradient" >}} is no longer the gradient of the squared error on the example. Differentiating $\frac{1}{2}[R_{t+1} + \gamma\hat v(S_{t+1}, \mathbf{w}) - \hat v(S_t, \mathbf{w})]^2$ honestly would give

$$
-\delta_t\bigl[\nabla\hat v(S_t, \mathbf{w}) - \gamma\nabla\hat v(S_{t+1}, \mathbf{w})\bigr],
$$

with $\delta_t$ the TD error {{< eqref "eq:td-error" >}} computed with $\hat v$. The update {{< eqref "eq:vfa-semigradient" >}} keeps only the first term: it accounts for the effect of $\mathbf{w}$ on the estimate but ignores its effect on the target. It includes only part of a gradient, and we call such methods **semi-gradient methods**{{< index "semi-gradient method" >}}.{{< sidenote >}}The name is new in the second edition of Sutton and Barto. The observation that bootstrapping methods are not gradient descent goes back at least to Barnard (1993).{{< /sidenote >}}{{< cite "barnard1993" >}} Worse, the expected semi-gradient TD update is in general not the gradient of *any* function of $\mathbf{w}$, as we will see for linear $\hat v$ in {{< xref "sec:vfa-linear" "full" >}}: the matrix that drives it is not symmetric. So the convergence theory of SGD does not apply, and a different argument is needed. What semi-gradient methods offer in exchange is what we valued in Part I: lower variance and faster learning, and the ability to learn online and in continuing tasks without waiting for returns.

{{< thm kind="algorithm" note="Semi-gradient TD(0) Prediction" label="alg:vfa-semigradient-td0" >}}
**Input:** the policy $\pi$; a differentiable $\hat v : \mathcal{S}^+ \times \mathbb{R}^d \to \mathbb{R}$ with $\hat v(\text{terminal}, \cdot) = 0$. **Parameter:** step size $\alpha > 0$. **Initialize:** $\mathbf{w}$ arbitrarily.

1. Loop for each episode: initialize $S$; then repeat until $S$ is terminal:
   1. Choose $A \sim \pi(\cdot \mid S)$, take it, observe $R, S'$.
   2. $\mathbf{w} \leftarrow \mathbf{w} + \alpha\,[R + \gamma\hat v(S', \mathbf{w}) - \hat v(S, \mathbf{w})]\,\nabla\hat v(S, \mathbf{w})$.
   3. $S \leftarrow S'$.
{{< /thm >}}

This is tabular TD(0), {{< xref "alg:td-td0" "full" >}}, with the table entry replaced by $\hat v$ and the unit change of one entry replaced by the gradient. The simplest generalizing approximator shows the connection most plainly. In **state aggregation**{{< index "state aggregation" >}} the states are partitioned into groups, each group has one weight, and $\hat v(s, \mathbf{w})$ is the weight of $s$'s group. The gradient is the indicator of that group, so an update changes exactly one weight, which is shared by all the states in the group.

## Linear Methods {#sec:vfa-linear}

The most important special case, and the one with a complete theory, represents each state by a **feature vector**{{< index "feature vector" >}} $\mathbf{x}(s) = (x_1(s), \dots, x_d(s))^\top$ and sets

$$
\hat v(s, \mathbf{w}) \doteq \mathbf{w}^\top\mathbf{x}(s) = \sum_{i=1}^d w_i x_i(s), \qquad \nabla\hat v(s, \mathbf{w}) = \mathbf{x}(s).
$$

The functions $x_i : \mathcal{S} \to \mathbb{R}$ are the *basis functions* of the approximation. Tabular methods are the special case of one-hot features, $\mathbf{x}(s) = \mathbf{e}_s$ ({{< xref "ex:vfa-tabular" "full" >}}), and state aggregation is the case of one-hot group indicators. $\overline{\mathrm{VE}}$ is a convex quadratic in $\mathbf{w}$, so its local minima are global, and gradient Monte Carlo finds the global minimum.

### The TD Fixed Point {#sec:vfa-td-fixed-point}

Consider a continuing task and write $\mathbf{x}_t = \mathbf{x}(S_t)$. Linear semi-gradient TD(0) reads

$$
\begin{aligned}
\mathbf{w}_{t+1} &= \mathbf{w}_t + \alpha\bigl(R_{t+1} + \gamma\mathbf{w}_t^\top\mathbf{x}_{t+1} - \mathbf{w}_t^\top\mathbf{x}_t\bigr)\mathbf{x}_t \\
&= \mathbf{w}_t + \alpha\bigl(R_{t+1}\mathbf{x}_t - \mathbf{x}_t(\mathbf{x}_t - \gamma\mathbf{x}_{t+1})^\top\mathbf{w}_t\bigr).
\end{aligned}
$$

The update is linear in $\mathbf{w}_t$. Once the chain is in its stationary regime, $S_t \sim \mu$, the expected next weight is

$$
\begin{aligned}
\mathbb{E}[\mathbf{w}_{t+1} \mid \mathbf{w}_t] &= \mathbf{w}_t + \alpha(\mathbf{b} - \mathbf{A}\mathbf{w}_t), \\
\mathbf{A} &\doteq \mathbb{E}\bigl[\mathbf{x}_t(\mathbf{x}_t - \gamma\mathbf{x}_{t+1})^\top\bigr], \\
\mathbf{b} &\doteq \mathbb{E}[R_{t+1}\mathbf{x}_t]. \label{eq:vfa-ab}
\end{aligned}
$$

If the iteration converges, it can only converge to the point where the expected update vanishes, the **TD fixed point**{{< index "TD fixed point" >}}

$$
\mathbf{w}_{\mathrm{TD}} \doteq \mathbf{A}^{-1}\mathbf{b}. \label{eq:vfa-td-fixed-point}
$$

To study $\mathbf{A}$, collect the features as the rows of the $|\mathcal{S}| \times d$ matrix $\mathbf{X}$, put $\mu$ on the diagonal of $\mathbf{D}$, and let $\mathbf{P}$ be the state-transition matrix under $\pi$ and $\mathbf{r}_\pi(s) = \sum_a \pi(a \mid s)\sum_{s', r} p(s', r \mid s, a)\,r$ the expected reward. Conditioning on $S_t = s$ and then on $S_{t+1} = s'$,

$$
\begin{aligned}
\mathbf{A} &= \sum_s \mu(s)\sum_{s'}\mathbf{P}_{s s'}\,\mathbf{x}(s)\bigl(\mathbf{x}(s) - \gamma\mathbf{x}(s')\bigr)^\top \\
&= \mathbf{X}^\top\mathbf{D}(\mathbf{I} - \gamma\mathbf{P})\mathbf{X}, \\
\mathbf{b} &= \mathbf{X}^\top\mathbf{D}\,\mathbf{r}_\pi . \label{eq:vfa-a-matrix}
\end{aligned}
$$

Everything about linear TD is in the **key matrix**{{< index "key matrix" >}} $\mathbf{D}(\mathbf{I} - \gamma\mathbf{P})$. A real (not necessarily symmetric) matrix $\mathbf{M}$ is called *positive definite* if $\mathbf{y}^\top\mathbf{M}\mathbf{y} > 0$ for every $\mathbf{y} \neq \mathbf{0}$; since $\mathbf{y}^\top\mathbf{M}\mathbf{y} = \frac{1}{2}\mathbf{y}^\top(\mathbf{M} + \mathbf{M}^\top)\mathbf{y}$, this holds exactly when the symmetric part $\mathbf{M} + \mathbf{M}^\top$ is positive definite in the usual sense.

{{< theorem note="Stability of On-policy Linear TD(0)" label="thm:vfa-stability" >}}
Let $\gamma < 1$, let $\mu$ be the stationary distribution of $\mathbf{P}$ with $\mu(s) > 0$ for all $s$, and let $\mathbf{X}$ have linearly independent columns. Then the key matrix $\mathbf{D}(\mathbf{I} - \gamma\mathbf{P})$ and $\mathbf{A} = \mathbf{X}^\top\mathbf{D}(\mathbf{I} - \gamma\mathbf{P})\mathbf{X}$ are positive definite. Hence $\mathbf{A}$ is invertible, every eigenvalue of $\mathbf{A}$ has positive real part, and the expected iteration $\mathbf{w} \mapsto \mathbf{w} + \alpha(\mathbf{b} - \mathbf{A}\mathbf{w})$ converges to $\mathbf{w}_{\mathrm{TD}}$ for every sufficiently small $\alpha > 0$.
{{< /theorem >}}

{{< proof >}}
*The key matrix.* Let $\mathbf{M} = \mathbf{D}(\mathbf{I} - \gamma\mathbf{P})$ and $\mathbf{S} = \mathbf{M} + \mathbf{M}^\top$. The diagonal entries of $\mathbf{S}$ are $2\mu(s)(1 - \gamma\mathbf{P}_{ss}) > 0$ and the off-diagonal entries $-\gamma(\mu(s)\mathbf{P}_{s s'} + \mu(s')\mathbf{P}_{s' s})$ are $\le 0$. A symmetric matrix whose diagonal entries are positive and exceed the sum of the absolute values of the other entries in their row is positive definite: by Gershgorin's theorem each eigenvalue lies in a disc centered at a diagonal entry with radius smaller than that entry. Because the off-diagonal entries are nonpositive, this *strict diagonal dominance* says precisely that every row sum of $\mathbf{S}$ is positive, and the row sums of $\mathbf{S}$ are the row sums of $\mathbf{M}$ plus its column sums. The row sums are $\mu(s)(1 - \gamma\sum_{s'}\mathbf{P}_{s s'}) = (1 - \gamma)\mu(s)$. The column sums form the row vector
$$
\mathbf{1}^\top\mathbf{D}(\mathbf{I} - \gamma\mathbf{P}) = \mu^\top - \gamma\mu^\top\mathbf{P} = \mu^\top - \gamma\mu^\top = (1 - \gamma)\mu^\top,
$$
where stationarity $\mu^\top\mathbf{P} = \mu^\top$ is used exactly once. Each row of $\mathbf{S}$ sums to $2(1 - \gamma)\mu(s) > 0$, so $\mathbf{S}$, and with it $\mathbf{M}$, is positive definite.

*The matrix $\mathbf{A}$.* For $\mathbf{y} \neq \mathbf{0}$, $\mathbf{X}\mathbf{y} \neq \mathbf{0}$ by independence of the columns, so $\mathbf{y}^\top\mathbf{A}\mathbf{y} = (\mathbf{X}\mathbf{y})^\top\mathbf{M}(\mathbf{X}\mathbf{y}) > 0$.

*Eigenvalues and the iteration.* If $\mathbf{A}\mathbf{v} = \lambda\mathbf{v}$ with complex $\mathbf{v} = \mathbf{y} + i\mathbf{z} \neq \mathbf{0}$, then $\operatorname{Re}(\bar{\mathbf{v}}^\top\mathbf{A}\mathbf{v}) = \mathbf{y}^\top\mathbf{A}\mathbf{y} + \mathbf{z}^\top\mathbf{A}\mathbf{z} > 0$ while $\bar{\mathbf{v}}^\top\mathbf{A}\mathbf{v} = \lambda\lVert\mathbf{v}\rVert^2$; so $\operatorname{Re}\lambda > 0$, and in particular $\lambda \neq 0$. The error $\mathbf{e}_k = \mathbf{w}_k - \mathbf{w}_{\mathrm{TD}}$ of the expected iteration obeys $\mathbf{e}_{k+1} = (\mathbf{I} - \alpha\mathbf{A})\mathbf{e}_k$, and the eigenvalues $1 - \alpha\lambda$ of $\mathbf{I} - \alpha\mathbf{A}$ satisfy $|1 - \alpha\lambda|^2 = 1 - 2\alpha\operatorname{Re}\lambda + \alpha^2|\lambda|^2 < 1$ as soon as $\alpha < 2\operatorname{Re}\lambda/|\lambda|^2$ for all $\lambda$. Then $\mathbf{e}_k \to \mathbf{0}$.
{{< /proof >}}

The proof never asked $\mathbf{A}$ to be symmetric, and it is not. That settles the remark of {{< xref "sec:vfa-semi" "full" >}}: the expected update field $\mathbf{b} - \mathbf{A}\mathbf{w}$ has Jacobian $-\mathbf{A}$, and a vector field is the gradient of a function only if its Jacobian is symmetric. Linear TD follows no objective's gradient, yet the field still points inwards, which is all stability needs. Two remarks on the hypotheses. Stationarity of $\mu$ entered only through the column sums; if states are updated with some *other* distribution, the column sums can be negative and TD can diverge, the phenomenon studied in {{< xref "sec:off-deadly-triad" "full" >}}. And the theorem is about the *expected* update; with probability one convergence of the stochastic iterates requires in addition decreasing step sizes and mixing of the chain, and was proved by Tsitsiklis and Van Roy.{{< cite "tsitsiklis1997" >}}

### How Good Is the TD Fixed Point? {#sec:vfa-td-quality}

Gradient Monte Carlo finds $\min_{\mathbf{w}}\overline{\mathrm{VE}}$; TD finds $\mathbf{w}_{\mathrm{TD}}$. To compare them, it helps to look at functions on $\mathcal{S}$ as vectors in $\mathbb{R}^{|\mathcal{S}|}$ with the inner product $\langle\mathbf{u}, \mathbf{v}\rangle_\mu = \mathbf{u}^\top\mathbf{D}\mathbf{v}$ and norm $\lVert\mathbf{v}\rVert_\mu^2 = \sum_s \mu(s)v(s)^2$, so that $\overline{\mathrm{VE}}(\mathbf{w}) = \lVert\mathbf{v}_\pi - \mathbf{X}\mathbf{w}\rVert_\mu^2$. The representable functions form the subspace $\{\mathbf{X}\mathbf{w}\}$, and the closest one to any $\mathbf{v}$ is its orthogonal **projection**{{< index "projection operator" >}}

$$
\Pi\mathbf{v} \doteq \mathbf{X}\,\mathbf{w}_{\mathbf{v}}, \quad \mathbf{w}_{\mathbf{v}} = \arg\min_{\mathbf{w}}\lVert\mathbf{v} - \mathbf{X}\mathbf{w}\rVert_\mu^2, \qquad
\Pi = \mathbf{X}(\mathbf{X}^\top\mathbf{D}\mathbf{X})^{-1}\mathbf{X}^\top\mathbf{D}. \label{eq:vfa-projection}
$$

So $\min_{\mathbf{w}}\overline{\mathrm{VE}}(\mathbf{w}) = \lVert\mathbf{v}_\pi - \Pi\mathbf{v}_\pi\rVert_\mu^2$, the best that any method can do with these features. The Bellman operator $T_\pi\mathbf{v} = \mathbf{r}_\pi + \gamma\mathbf{P}\mathbf{v}$ has $\mathbf{v}_\pi$ as its fixed point; TD has its own:

{{< proposition note="TD Solves the Projected Bellman Equation" label="prop:vfa-pbe" >}}
$\mathbf{A}\mathbf{w} = \mathbf{b}$ if and only if $\mathbf{X}\mathbf{w} = \Pi T_\pi\mathbf{X}\mathbf{w}$.
{{< /proposition >}}

{{< proof >}}
$\mathbf{b} - \mathbf{A}\mathbf{w} = \mathbf{X}^\top\mathbf{D}(\mathbf{r}_\pi + \gamma\mathbf{P}\mathbf{X}\mathbf{w} - \mathbf{X}\mathbf{w}) = \mathbf{X}^\top\mathbf{D}(T_\pi\mathbf{X}\mathbf{w} - \mathbf{X}\mathbf{w})$. This vanishes iff the residual $T_\pi\mathbf{X}\mathbf{w} - \mathbf{X}\mathbf{w}$ is $\mu$-orthogonal to every column of $\mathbf{X}$, that is, iff $\mathbf{X}\mathbf{w}$ is the projection of $T_\pi\mathbf{X}\mathbf{w}$.
{{< /proof >}}

TD does not look for the representable function nearest to $\mathbf{v}_\pi$; it looks for the representable function that reproduces itself when backed up once and projected back. Two inequalities show that this is a well-posed and nearly optimal request.

{{< lemma note="Nonexpansiveness in the μ-norm" label="lem:vfa-nonexpansive" >}}
If $\mu$ is stationary for $\mathbf{P}$, then $\lVert\mathbf{P}\mathbf{y}\rVert_\mu \le \lVert\mathbf{y}\rVert_\mu$ for every $\mathbf{y}$, and $\lVert\Pi\mathbf{y}\rVert_\mu \le \lVert\mathbf{y}\rVert_\mu$. Consequently $\Pi T_\pi$ is a $\gamma$-contraction in $\lVert\cdot\rVert_\mu$.
{{< /lemma >}}

{{< proof >}}
By Jensen's inequality $\bigl(\sum_{s'}\mathbf{P}_{s s'}y(s')\bigr)^2 \le \sum_{s'}\mathbf{P}_{s s'}y(s')^2$; multiplying by $\mu(s)$, summing over $s$ and using $\sum_s \mu(s)\mathbf{P}_{s s'} = \mu(s')$ gives $\lVert\mathbf{P}\mathbf{y}\rVert_\mu^2 \le \sum_{s'}\mu(s')y(s')^2$. The gap is exactly $\sum_s\mu(s)\sum_{s'}\mathbf{P}_{s s'}\bigl(y(s') - (\mathbf{P}\mathbf{y})(s)\bigr)^2$, a weighted variance. An orthogonal projection never increases a norm: $\lVert\mathbf{y}\rVert_\mu^2 = \lVert\Pi\mathbf{y}\rVert_\mu^2 + \lVert\mathbf{y} - \Pi\mathbf{y}\rVert_\mu^2$. Finally $\lVert\Pi T_\pi\mathbf{u} - \Pi T_\pi\mathbf{v}\rVert_\mu \le \lVert T_\pi\mathbf{u} - T_\pi\mathbf{v}\rVert_\mu = \gamma\lVert\mathbf{P}(\mathbf{u} - \mathbf{v})\rVert_\mu \le \gamma\lVert\mathbf{u} - \mathbf{v}\rVert_\mu$.
{{< /proof >}}

By {{< xref "thm:toolkit-banach" "full" >}} the projected Bellman operator has a unique fixed point in the subspace, which by {{< xref "prop:vfa-pbe" "full" >}} is $\mathbf{X}\mathbf{w}_{\mathrm{TD}}$: a second proof that the TD fixed point exists, and one that explains *why* the on-policy distribution matters. In any other norm $\mathbf{P}$ can expand, and $\Pi T_\pi$ need not contract.

{{< theorem note="Error Bound at the TD Fixed Point" label="thm:vfa-td-bound" >}}
Under the hypotheses of {{< xref "thm:vfa-stability" "full" >}},
$$
\overline{\mathrm{VE}}(\mathbf{w}_{\mathrm{TD}}) \le \frac{1}{1 - \gamma^2}\min_{\mathbf{w}}\overline{\mathrm{VE}}(\mathbf{w}) \le \frac{1}{1 - \gamma}\min_{\mathbf{w}}\overline{\mathrm{VE}}(\mathbf{w}). \label{eq:vfa-td-bound}
$$
{{< /theorem >}}

{{< proof >}}
Write $\mathbf{v} = \mathbf{v}_\pi$ and $\hat{\mathbf{v}} = \mathbf{X}\mathbf{w}_{\mathrm{TD}}$. The vector $\hat{\mathbf{v}} - \Pi\mathbf{v}$ lies in the subspace and $\Pi\mathbf{v} - \mathbf{v}$ is orthogonal to it, so by Pythagoras
$$
\lVert\hat{\mathbf{v}} - \mathbf{v}\rVert_\mu^2 = \lVert\Pi\mathbf{v} - \mathbf{v}\rVert_\mu^2 + \lVert\hat{\mathbf{v}} - \Pi\mathbf{v}\rVert_\mu^2 .
$$
For the second term use the two fixed points, $\hat{\mathbf{v}} = \Pi T_\pi\hat{\mathbf{v}}$ and $\mathbf{v} = T_\pi\mathbf{v}$, and the lemma: $\lVert\hat{\mathbf{v}} - \Pi\mathbf{v}\rVert_\mu = \lVert\Pi T_\pi\hat{\mathbf{v}} - \Pi T_\pi\mathbf{v}\rVert_\mu \le \gamma\lVert\hat{\mathbf{v}} - \mathbf{v}\rVert_\mu$. Hence $(1 - \gamma^2)\lVert\hat{\mathbf{v}} - \mathbf{v}\rVert_\mu^2 \le \lVert\Pi\mathbf{v} - \mathbf{v}\rVert_\mu^2 = \min_{\mathbf{w}}\overline{\mathrm{VE}}(\mathbf{w})$. The second inequality is $1 - \gamma^2 = (1 - \gamma)(1 + \gamma) \ge 1 - \gamma$.
{{< /proof >}}

Sutton and Barto state the weaker factor $\frac{1}{1-\gamma}$; the Pythagorean step gives $\frac{1}{1-\gamma^2}$ for free.{{< sidenote >}}Tsitsiklis and Van Roy (1997) proved, for linear TD($\lambda$), the bound $\lVert\hat{\mathbf{v}} - \mathbf{v}_\pi\rVert_\mu \le \frac{1 - \lambda\gamma}{1 - \gamma}\lVert\Pi\mathbf{v}_\pi - \mathbf{v}_\pi\rVert_\mu$ on the *root* error. The Pythagorean refinement used here, giving the factor $1/\sqrt{1 - \gamma^2}$ on the root error for $\lambda = 0$, is standard in the later literature on projected equations (Bertsekas's books, for instance).{{< /sidenote >}} Either way the factor blows up as $\gamma \to 1$, and this is the asymptotic price of bootstrapping: the representation errors made at successor states are backed up and accumulate. Monte Carlo pays no such price but learns slowly; as in Part I the right compromise is usually in between. The same argument applies to every on-policy bootstrapping method that solves a projected Bellman equation: linear semi-gradient DP with updates distributed according to $\mu$ converges to the same point, $n$-step methods replace $\gamma$ by $\gamma^n$ ({{< xref "ex:vfa-nstep" "full" >}}), and semi-gradient Sarsa with a fixed policy has the analogous bound for action values.

### In Wolfram Language {#sec:vfa-wl-linear}

All of this can be computed exactly on a three-state chain. From state 1 the agent moves to state 2 with probability $p$ and otherwise stays; from state 2 it moves to 1 or 3 with equal probability; state 3 returns to state 1 and pays a reward of 1. Two features, $\mathbf{x}(1) = (1, 0)^\top$, $\mathbf{x}(2) = (1, 1)^\top$, $\mathbf{x}(3) = (0, 1)^\top$, cannot represent every value function. We first find the on-policy distribution, then build $\mathbf{A}$ from its definition as an expectation and check it against $\mathbf{X}^\top\mathbf{D}(\mathbf{I} - \gamma\mathbf{P})\mathbf{X}$.

{{< marginnote >}}The transition matrix of the chain, with $p$ the probability of leaving state 1.{{< /marginnote >}}

```js
const P = await show`{{1 - p, p, 0}, {1/2, 0, 1/2}, {1, 0, 0}}`
```

$$
\mathbf{P} = \left(
\begin{array}{ccc}
 1-p & p & 0 \\
 \frac{1}{2} & 0 & \frac{1}{2} \\
 1 & 0 & 0 \\
\end{array}
\right)
$$

{{< marginnote >}}The stationary distribution $\mu$ spans the left null space of $\mathbf{P} - \mathbf{I}$; normalize it to sum to one.{{< /marginnote >}}

```js
const mu = await show`With[{n = First[NullSpace[Transpose[${P}] - IdentityMatrix[3]]]}, Simplify[n/Total[n]]]`
```

$$
\mu = \left\{\frac{2}{2+3 p},\frac{2 p}{2+3 p},\frac{p}{2+3 p}\right\}
$$

{{< marginnote >}}The feature matrix, one row $\mathbf{x}(s)^\top$ per state.{{< /marginnote >}}

```js
const X = await show`{{1, 0}, {1, 1}, {0, 1}}`
```

$$
\mathbf{X} = \left(
\begin{array}{cc}
 1 & 0 \\
 1 & 1 \\
 0 & 1 \\
\end{array}
\right)
$$

{{< marginnote >}}The expected reward, as a column: only leaving state 3 pays.{{< /marginnote >}}

```js
const rpi = await show`{{0}, {0}, {1}}`
```

$$
\mathbf{r}_\pi = \left(
\begin{array}{c}
 0 \\
 0 \\
 1 \\
\end{array}
\right)
$$

{{< marginnote >}}The on-policy weights $\mu$ on the diagonal.{{< /marginnote >}}

```js
const Dmu = await show`DiagonalMatrix[${mu}]`
```

$$
\mathbf{D} = \left(
\begin{array}{ccc}
 \frac{2}{2+3 p} & 0 & 0 \\
 0 & \frac{2 p}{2+3 p} & 0 \\
 0 & 0 & \frac{p}{2+3 p} \\
\end{array}
\right)
$$

{{< marginnote >}}$\mathbf{A}$ computed from its definition as an expectation, $\sum_s\mu(s)\sum_{s'}\mathbf{P}_{ss'}\mathbf{x}(s)(\mathbf{x}(s) - \gamma\mathbf{x}(s'))^\top$. Note $\mathbf{A}_{12} \ne \mathbf{A}_{21}$: no objective has this field as its gradient.{{< /marginnote >}}

```js
const A = await show`Simplify[Sum[${mu}[[s]] ${P}[[s, s2]] Outer[Times, ${X}[[s]], ${X}[[s]] - \[Gamma] ${X}[[s2]]], {s, 3}, {s2, 3}]]`
```

$$
\mathbf{A} = \left(
\begin{array}{cc}
 \frac{2+2 p-2 \gamma -p \gamma }{2+3 p} & \frac{p (2-3 \gamma )}{2+3 p} \\
 -\frac{2 p (-1+\gamma )}{2+3 p} & -\frac{p (-3+\gamma )}{2+3 p} \\
\end{array}
\right)
$$

{{< marginnote >}}It agrees with the matrix form $\mathbf{X}^\top\mathbf{D}(\mathbf{I} - \gamma\mathbf{P})\mathbf{X}$.{{< /marginnote >}}

```js
await show`Simplify[${A} - Transpose[${X}] . ${Dmu} . (IdentityMatrix[3] - \[Gamma] ${P}) . ${X}]`
```

$$
\mathbf{A} - \mathbf{X}^\top\mathbf{D}(\mathbf{I} - \gamma\mathbf{P})\mathbf{X} = \left(
\begin{array}{cc}
 0 & 0 \\
 0 & 0 \\
\end{array}
\right)
$$

{{< marginnote >}}$\mathbf{b} = \mathbf{X}^\top\mathbf{D}\mathbf{r}_\pi$: the reward is collected only in state 3, where only the second feature is active.{{< /marginnote >}}

```js
const bvec = await show`Transpose[${X}] . ${Dmu} . ${rpi}`
```

$$
\mathbf{b} = \left(
\begin{array}{c}
 0 \\
 \frac{p}{2+3 p} \\
\end{array}
\right)
$$

{{< marginnote >}}The TD fixed point $\mathbf{w}_{\mathrm{TD}} = \mathbf{A}^{-1}\mathbf{b}$ as a function of $\gamma$ and $p$.{{< /marginnote >}}

```js
const wTD = await show`Simplify[Inverse[${A}] . ${bvec}]`
```

$$
\mathbf{w}_{\mathrm{TD}} = \left(
\begin{array}{c}
 \frac{p (2-3 \gamma )}{-2 \left(3-4 \gamma +\gamma ^2\right)+p \left(-2-5 \gamma +5 \gamma ^2\right)} \\
 \frac{2+2 p-2 \gamma -p \gamma }{6+2 p-8 \gamma +5 p \gamma +2 \gamma ^2-5 p \gamma ^2} \\
\end{array}
\right)
$$

The stability argument rests on the row and column sums of the key matrix, both $(1 - \gamma)\mu$, and on the positive definiteness of its symmetric part, which we confirm for *all* $0 < \gamma < 1$ and $0 < p < 1$ through the leading principal minors (Sylvester's criterion).

{{< marginnote >}}The key matrix $\mathbf{M} = \mathbf{D}(\mathbf{I} - \gamma\mathbf{P})$.{{< /marginnote >}}

```js
const M = await show`Simplify[${Dmu} . (IdentityMatrix[3] - \[Gamma] ${P})]`
```

$$
\mathbf{M} = \left(
\begin{array}{ccc}
 \frac{2+2 (-1+p) \gamma }{2+3 p} & -\frac{2 p \gamma }{2+3 p} & 0 \\
 -\frac{p \gamma }{2+3 p} & \frac{2 p}{2+3 p} & -\frac{p \gamma }{2+3 p} \\
 -\frac{p \gamma }{2+3 p} & 0 & \frac{p}{2+3 p} \\
\end{array}
\right)
$$

{{< marginnote >}}Its column sums (first row of the output) and row sums (second row): both equal $(1 - \gamma)\mu$.{{< /marginnote >}}

```js
await show`Simplify[{Total[${M}], Total[${M}, {2}]}]`
```

$$
\begin{pmatrix} \mathbf{1}^\top\mathbf{M} \\ (\mathbf{M}\mathbf{1})^\top \end{pmatrix} = \left(
\begin{array}{ccc}
 \frac{2-2 \gamma }{2+3 p} & -\frac{2 p (-1+\gamma )}{2+3 p} & \frac{p-p \gamma }{2+3 p} \\
 \frac{2-2 \gamma }{2+3 p} & -\frac{2 p (-1+\gamma )}{2+3 p} & \frac{p-p \gamma }{2+3 p} \\
\end{array}
\right)
$$

{{< marginnote >}}A quantifier elimination over the whole parameter square: the three leading minors of $\mathbf{M} + \mathbf{M}^\top$ are positive.{{< /marginnote >}}

```js
await show`With[{S = ${M} + Transpose[${M}]}, Resolve[ForAll[{\[Gamma], p}, 0 < \[Gamma] < 1 && 0 < p < 1, And @@ Table[Det[S[[1 ;; k, 1 ;; k]]] > 0, {k, 3}]], Reals]]`
```

$$
\Bigl[\forall\,\gamma, p \in (0, 1):\ \det\bigl(\mathbf{M} + \mathbf{M}^\top\bigr)_{1:k,\,1:k} > 0,\ k = 1, 2, 3\Bigr] \equiv \text{True}
$$

The contraction lemma hides an identity: the loss of $\mu$-norm under $\mathbf{P}$ is a variance. With a symbolic vector $\mathbf{y}$ we check that $\lVert\mathbf{y}\rVert_\mu^2 - \lVert\mathbf{P}\mathbf{y}\rVert_\mu^2 - \sum_s\mu(s)\sum_{s'}\mathbf{P}_{ss'}(y(s') - (\mathbf{P}\mathbf{y})(s))^2$ vanishes identically, and that $\mathbf{X}\mathbf{w}_{\mathrm{TD}}$ is the fixed point of the projected Bellman operator.

{{< marginnote >}}The gap $\lVert\mathbf{y}\rVert_\mu^2 - \lVert\mathbf{P}\mathbf{y}\rVert_\mu^2$ equals a $\mu$-weighted conditional variance, hence is $\ge 0$; this uses $\mu^\top\mathbf{P} = \mu^\top$.{{< /marginnote >}}

```js
await show`With[{y = {Subscript[y, 1], Subscript[y, 2], Subscript[y, 3]}}, Simplify[y . ${Dmu} . y - (${P} . y) . ${Dmu} . (${P} . y) - Sum[${mu}[[s]] ${P}[[s, s2]] (y[[s2]] - (${P} . y)[[s]])^2, {s, 3}, {s2, 3}]]]`
```

$$
\lVert\mathbf{y}\rVert_\mu^2 - \lVert\mathbf{P}\mathbf{y}\rVert_\mu^2 - \sum_s \mu(s)\sum_{s'}\mathbf{P}_{ss'}\bigl(y(s') - (\mathbf{P}\mathbf{y})(s)\bigr)^2 = 0
$$

{{< marginnote >}}The $\mu$-orthogonal projection $\Pi = \mathbf{X}(\mathbf{X}^\top\mathbf{D}\mathbf{X})^{-1}\mathbf{X}^\top\mathbf{D}$ onto the span of the features.{{< /marginnote >}}

```js
const Proj = await show`Simplify[${X} . Inverse[Transpose[${X}] . ${Dmu} . ${X}] . Transpose[${X}] . ${Dmu}]`
```

$$
\Pi = \left(
\begin{array}{ccc}
 \frac{3}{3+p} & \frac{p}{3+p} & -\frac{p}{3+p} \\
 \frac{1}{3+p} & \frac{2+p}{3+p} & \frac{1}{3+p} \\
 -\frac{2}{3+p} & \frac{2}{3+p} & \frac{1+p}{3+p} \\
\end{array}
\right)
$$

{{< marginnote >}}$\Pi$ is idempotent, and $\mathbf{X}\mathbf{w}_{\mathrm{TD}} - \Pi(\mathbf{r}_\pi + \gamma\mathbf{P}\mathbf{X}\mathbf{w}_{\mathrm{TD}}) = \mathbf{0}$.{{< /marginnote >}}

```js
await show`Simplify[{${Proj} . ${Proj} - ${Proj}, ${X} . ${wTD} - ${Proj} . (${rpi} + \[Gamma] ${P} . ${X} . ${wTD})}]`
```

$$
\bigl(\Pi^2 - \Pi,\ \mathbf{X}\mathbf{w}_{\mathrm{TD}} - \Pi T_\pi\mathbf{X}\mathbf{w}_{\mathrm{TD}}\bigr) = \left\{\left(
\begin{array}{ccc}
 0 & 0 & 0 \\
 0 & 0 & 0 \\
 0 & 0 & 0 \\
\end{array}
\right),\left(
\begin{array}{c}
 0 \\
 0 \\
 0 \\
\end{array}
\right)\right\}
$$

Finally the bound. We compute $\mathbf{v}_\pi = (\mathbf{I} - \gamma\mathbf{P})^{-1}\mathbf{r}_\pi$, the best weights $(\mathbf{X}^\top\mathbf{D}\mathbf{X})^{-1}\mathbf{X}^\top\mathbf{D}\mathbf{v}_\pi$, and the ratio $\overline{\mathrm{VE}}(\mathbf{w}_{\mathrm{TD}})/\min_{\mathbf{w}}\overline{\mathrm{VE}}$ for $p = \frac{1}{2}$.

{{< marginnote >}}The true values $\mathbf{v}_\pi = (\mathbf{I} - \gamma\mathbf{P})^{-1}\mathbf{r}_\pi$.{{< /marginnote >}}

```js
const vpi = await show`Simplify[Inverse[IdentityMatrix[3] - \[Gamma] ${P}] . ${rpi}]`
```

$$
\mathbf{v}_\pi = \left(
\begin{array}{c}
 -\frac{p \gamma ^2}{(-1+\gamma ) (2+p \gamma  (2+\gamma ))} \\
 \frac{\gamma  (-1+\gamma -p \gamma )}{(-1+\gamma ) (2+p \gamma  (2+\gamma ))} \\
 \frac{-2-2 (-1+p) \gamma +p \gamma ^2}{(-1+\gamma ) (2+p \gamma  (2+\gamma ))} \\
\end{array}
\right)
$$

{{< marginnote >}}The squared $\mu$-norm $\mathbf{y}^\top\mathbf{D}\mathbf{y}$ of a column $\mathbf{y}$; the trace turns the $1 \times 1$ product into a number. $\overline{\mathrm{VE}}(\mathbf{w})$ is its value at $\mathbf{y} = \mathbf{v}_\pi - \mathbf{X}\mathbf{w}$.{{< /marginnote >}}

```js
const normMu = await show`Function[{y, d}, Tr[Transpose[y] . d . y]]`
```

$$
\lVert\cdot\rVert_\mu^2 = \{y,d\}\mapsto \text{Tr}\left[y^T.d.y\right]
$$

{{< marginnote >}}The best weights, $(\mathbf{X}^\top\mathbf{D}\mathbf{X})^{-1}\mathbf{X}^\top\mathbf{D}\mathbf{v}_\pi$.{{< /marginnote >}}

```js
const wMin = await show`Simplify[Inverse[Transpose[${X}] . ${Dmu} . ${X}] . Transpose[${X}] . ${Dmu} . ${vpi}]`
```

$$
\arg\min_{\mathbf{w}}\overline{\mathrm{VE}}(\mathbf{w}) = \left(
\begin{array}{c}
 -\frac{p \left(-2+(3-2 p) \gamma +2 (1+p) \gamma ^2\right)}{(3+p) (-1+\gamma ) (2+p \gamma  (2+\gamma ))} \\
 \frac{p^2 (-2+\gamma ) \gamma +p \left(-2+\gamma ^2\right)+2 \left(-1+\gamma ^2\right)}{(3+p) (-1+\gamma ) (2+p \gamma  (2+\gamma ))} \\
\end{array}
\right)
$$

{{< marginnote >}}The ratio is $1$ at $\gamma = 0$, where the TD target is the reward itself, and grows with $\gamma$.{{< /marginnote >}}

```js
const ratio = await show`Factor[(${normMu}[${vpi} - ${X} . ${wTD}, ${Dmu}]/${normMu}[${vpi} - ${X} . ${wMin}, ${Dmu}]) /. p -> 1/2]`
```

$$
\left.\frac{\overline{\mathrm{VE}}(\mathbf{w}_{\mathrm{TD}})}{\min_{\mathbf{w}}\overline{\mathrm{VE}}(\mathbf{w})}\right|_{p = 1/2} = \frac{7 \left(56-88 \gamma +51 \gamma ^2-22 \gamma ^3+17 \gamma ^4\right)}{2 \left(-14+11 \gamma +\gamma ^2\right)^2}
$$

{{< marginnote >}}The bound $1/(1 - \gamma^2)$ holds on all of $(0, 1)$, and at $\gamma = 0.9$ the ratio $4.28$ is not far below it ($5.26$), while $1/(1-\gamma) = 10$.{{< /marginnote >}}

```js
await show`{Resolve[ForAll[\[Gamma], 0 < \[Gamma] < 1, ${ratio} <= 1/(1 - \[Gamma]^2)], Reals], N[{${ratio}, 1/(1 - \[Gamma]^2), 1/(1 - \[Gamma])} /. \[Gamma] -> 9/10, 3]}`
```

$$
\begin{aligned}
&\Bigl(\bigl[\text{ratio} \le \tfrac{1}{1 - \gamma^2}\ \forall\gamma \in (0, 1)\bigr],\ \bigl(\text{ratio}, \tfrac{1}{1 - \gamma^2}, \tfrac{1}{1 - \gamma}\bigr)_{\gamma = 0.9}\Bigr) \\
&\quad = \{\text{True},\{4.28,5.26,10.0\}\}
\end{aligned}
$$

### State Aggregation on a Long Random Walk {#sec:vfa-aggregation}

The same linear algebra applies to episodic tasks, with $\gamma = 1$, the substochastic $\mathbf{P}$ and the episodic $\mu$ of {{< eqref "eq:vfa-eta" >}}. Sutton and Barto's running example is a random walk on states $1, \dots, 1000$ that starts in state 500 and jumps uniformly to one of the 100 states on either side; a jump past either end terminates with reward $-1$ on the left and $+1$ on the right. Aggregating the states into ten groups of 100 gives ten weights. Rather than simulate, we solve for $\eta$ (an episode lasts $83.2$ steps on average; the start state gets $\mu = 0.0137$ of the time, its neighbors about $0.0017$ each and the end states $0.00015$), $\mathbf{v}_\pi$, the minimizer of $\overline{\mathrm{VE}}$ (the $\mu$-weighted average of $v_\pi$ within each group) and $\mathbf{w}_{\mathrm{TD}} = \mathbf{A}^{-1}\mathbf{b}$ exactly ({{< xref "fig:vfa-aggregation" "full" >}}).

{{< fig src="images/reinforcement-learning/vfa-aggregation.svg" label="fig:vfa-aggregation" alt="True value of the 1000-state random walk, an increasing S-shaped curve from about -0.92 to 0.92, with two ten-step staircases: the Monte Carlo fixed point follows the curve closely, while the TD fixed point is flatter, above the curve on the left and below it on the right" short="Monte Carlo and TD fixed points under state aggregation" >}}The 1000-state random walk with ten aggregated groups, computed exactly rather than by sampling. Gray: the weights that minimize $\overline{\mathrm{VE}}$, to which gradient Monte Carlo converges. Blue: the TD fixed point $\mathbf{A}^{-1}\mathbf{b}$, to which semi-gradient TD(0) converges. Bootstrapping from the neighboring groups pulls each TD value towards its neighbors', flattening the staircase: the root $\overline{\mathrm{VE}}$ is $0.054$ for Monte Carlo and $0.117$ for TD, a ratio of $4.6$ in $\overline{\mathrm{VE}}$.{{< /fig >}}

The TD staircase is visibly shrunk towards zero. Each group's TD value is built from the values of the groups it jumps into, which are themselves averages, so representation error propagates inwards from both ends. Within each Monte Carlo group, by contrast, the weight is pulled towards the states that $\mu$ weights most, which near the ends are the inner ones.

### n-step Semi-gradient TD {#sec:vfa-nstep}

The $n$-step return of {{< eqref "eq:nstep-return" >}}, with $\hat v$ in place of $V$,

$$
G_{t:t+n} \doteq R_{t+1} + \gamma R_{t+2} + \dots + \gamma^{n-1}R_{t+n} + \gamma^n\hat v(S_{t+n}, \mathbf{w}_{t+n-1}), \label{eq:vfa-nstep-return}
$$

used as $U_t$ in {{< eqref "eq:vfa-semigradient" >}}, interpolates between TD(0) ($n = 1$) and gradient Monte Carlo ($n \ge T - t$). With state aggregation on the random walk, the error curves as a function of $\alpha$ and $n$ look strikingly like the tabular ones of {{< xref "ch:nstep" "full" >}}, with intermediate $n$ best.

{{< thm kind="algorithm" note="n-step Semi-gradient TD Prediction" label="alg:vfa-nstep-td" >}}
**Input:** $\pi$; differentiable $\hat v$ with $\hat v(\text{terminal}, \cdot) = 0$. **Parameters:** $\alpha > 0$, integer $n \ge 1$. **Initialize:** $\mathbf{w}$ arbitrarily. Indices of stored $S_t, R_t$ may be taken mod $n + 1$.

1. Loop for each episode: store $S_0$; $T \leftarrow \infty$.
2. For $t = 0, 1, 2, \dots$:
   1. If $t < T$: act with $\pi(\cdot \mid S_t)$, store $R_{t+1}, S_{t+1}$; if $S_{t+1}$ is terminal, $T \leftarrow t + 1$.
   2. $\tau \leftarrow t - n + 1$ (the time being updated). If $\tau \ge 0$:
      1. $G \leftarrow \sum_{i=\tau+1}^{\min(\tau+n, T)}\gamma^{i-\tau-1}R_i$; if $\tau + n < T$, $G \leftarrow G + \gamma^n\hat v(S_{\tau+n}, \mathbf{w})$.
      2. $\mathbf{w} \leftarrow \mathbf{w} + \alpha\,[G - \hat v(S_\tau, \mathbf{w})]\,\nabla\hat v(S_\tau, \mathbf{w})$.
   3. Stop when $\tau = T - 1$.
{{< /thm >}}

## Feature Construction for Linear Methods {#sec:vfa-features}

The theory above holds for any features; how well a linear method works depends almost entirely on which features it is given. Features are the main channel for prior knowledge: they should vary along the directions in which values vary, and coincide along the directions in which generalization is safe. Their great limitation is that a linear function cannot express *interactions* by itself. In pole balancing a high angular velocity is good when the pole is falling back to vertical and bad when it is falling away; a value linear in separate angle and velocity features cannot say this, so we need features of combinations.

### Polynomials and the Fourier Basis {#sec:vfa-fourier}

If the state is a vector of $k$ numbers $s = (s_1, \dots, s_k)$, the order-$n$ **polynomial basis**{{< index "polynomial basis" >}} consists of the monomials $x_i(s) = \prod_{j=1}^k s_j^{c_{i,j}}$ with exponents $c_{i,j} \in \{0, \dots, n\}$; the constant feature allows affine functions and the mixed monomials express interactions. There are $(n+1)^k$ of them, exponential in $k$, so in practice a subset is chosen. Polynomials generalize globally and poorly in online learning, and are not recommended.

The **Fourier basis**{{< index "Fourier basis" >}} of Konidaris, Osentoski and Thomas does better.{{< cite "konidaris2011" >}} On a bounded interval rescaled to $[0, 1]$, extend a function evenly to $[-1, 1]$ and then periodically: the extension is continuous at the boundary, so its Fourier series contains cosines only and converges well. The order-$n$ cosine basis in $k$ dimensions is

$$
x_i(s) = \cos\bigl(\pi\,\mathbf{c}^{i\top}s\bigr), \qquad s \in [0, 1]^k, \quad \mathbf{c}^i \in \{0, \dots, n\}^k, \label{eq:vfa-fourier}
$$

again $(n+1)^k$ features. A zero in $\mathbf{c}^i$ makes the feature constant along that coordinate; nonzero entries in several coordinates encode an interaction, with frequencies $c^i_j$ and a direction given by their ratios. Sine features would be odd, and an odd function is generally discontinuous at the origin, which is why cosines are preferred. Konidaris et al. suggest the per-feature step size $\alpha_i = \alpha/\lVert\mathbf{c}^i\rVert$ (with $\alpha_i = \alpha$ for $\mathbf{c}^i = \mathbf{0}$), so that high frequencies learn more slowly. The cosine features are orthogonal on $[0, 1]$, so with uniform $\mu$ the least-squares weights decouple into Fourier coefficients:

{{< marginnote >}}$\int_0^1\cos(i\pi s)\cos(j\pi s)\,ds$ for $i, j = 0, \dots, 3$: the Gram matrix of the 1-D basis is diagonal.{{< /marginnote >}}

```js
await show`Table[Integrate[Cos[i Pi s] Cos[j Pi s], {s, 0, 1}], {i, 0, 3}, {j, 0, 3}]`
```

$$
\Bigl(\int_0^1 \cos(i\pi s)\cos(j\pi s)\,ds\Bigr)_{i, j = 0}^{3} = \left(
\begin{array}{cccc}
 1 & 0 & 0 & 0 \\
 0 & \frac{1}{2} & 0 & 0 \\
 0 & 0 & \frac{1}{2} & 0 \\
 0 & 0 & 0 & \frac{1}{2} \\
\end{array}
\right)
$$

Being nonzero almost everywhere, Fourier features describe global properties of a state; they struggle with discontinuities (ringing) and with sharply local structure, which is what the next family is for.

### Coarse Coding and Tile Coding {#sec:vfa-tile-coding}

Cover a continuous state space with overlapping regions, say circles, and give each region a binary feature that is $1$ when the state lies inside it. This is **coarse coding**{{< index "coarse coding" >}}. Training at one state changes the weights of all regions containing it, so the value changes at every state sharing a region with it, in proportion to the number of shared regions. The size and shape of the regions determine *generalization* (wide regions generalize far; elongated ones generalize along their long axis), but the finest discrimination finally achievable, the *acuity*, is governed by the number of features. Wide receptive fields do not doom the approximation to be coarse.

**Tile coding**{{< index "tile coding" >}} is coarse coding organized for speed.{{< cite "albus1971" >}} Each **tiling** is a partition of the state space into tiles (a grid, say), and several tilings are used, each offset from the others by a fraction of the tile width. A state activates exactly one tile in each tiling, so with $m$ tilings exactly $m$ features are $1$ and the rest $0$. Computing $\hat v$ amounts to summing $m$ weights found by index arithmetic; and since $\mathbf{x}^\top\mathbf{x} = m$ for every state, the step size has a simple meaning: $\alpha = 1/m$ moves the trained state's value all the way to the target, and $\alpha = 1/(10m)$ one tenth of the way.

The generalization from a trained state $s$ to another state $s'$ is proportional to the number of tiles they share. In one dimension with $m$ tilings of width $w$ offset by $w/m$, two points at distance $\Delta$ share, on average over the position of $s$, $m\max(0, 1 - \Delta/w)$ tiles: a triangular kernel, and exactly $m - j$ tiles, wherever $s$ lies, when $\Delta = jw/m$ with $j \le m$: the interval between the two points contains $j$ tile boundaries, each from a different tiling.

{{< marginnote >}}The number of tiles shared by $s$ and $s + d$ when $m$ tilings of unit width are offset by $1/m$: tiling $k$ counts if both points fall in the same of its tiles.{{< /marginnote >}}

```js
const shared = await show`Function[{s, d, m}, Sum[Boole[Floor[s + k/m] == Floor[s + d + k/m]], {k, 0, m - 1}]]`
```

$$
\#\text{shared} = \{s,d,m\}\mapsto \sum _{k=0}^{m-1} \text{Boole}\left[\left\lfloor s+\frac{k}{m}\right\rfloor =\left\lfloor s+d+\frac{k}{m}\right\rfloor \right]
$$

{{< marginnote >}}With $m = 4$ tilings of unit width: first, the tiles shared by $s = 1/8$ and $s + \Delta$ for $\Delta = 0, \frac{1}{4}, \dots, \frac{5}{4}$; second, the exact average over $s \in [0, 1]$ for $\Delta = 0, 0.1, 0.3, 0.5, 0.9, 1.2$, which is $4(1 - \Delta)^+$.{{< /marginnote >}}

```js
await show`{Table[${shared}[1/8, d, 4], {d, 0, 5/4, 1/4}], Table[Integrate[${shared}[s, d, 4], {s, 0, 1}], {d, {0, 1/10, 3/10, 1/2, 9/10, 6/5}}]}`
```

$$
\begin{pmatrix} \#\text{shared}(\tfrac{1}{8}, \tfrac{1}{8} + \Delta)_{\Delta = 0, \frac{1}{4}, \dots, \frac{5}{4}} \\ \int_0^1 \#\text{shared}(s, s + \Delta)\,ds_{\,\Delta = 0, 0.1, 0.3, 0.5, 0.9, 1.2} \end{pmatrix} = \left(
\begin{array}{cccccc}
 4 & 3 & 2 & 1 & 0 & 0 \\
 4 & \frac{18}{5} & \frac{14}{5} & 2 & \frac{2}{5} & 0 \\
\end{array}
\right)
$$

In several dimensions the *offsets* shape the kernel. Offsetting every tiling by the same displacement along each axis, the vector $(1, 1)$ in units of $w/m$, produces generalization patterns elongated along the diagonal; Miller and Glanz recommend the displacement vector of the first odd integers $(1, 3, 5, \dots, 2k-1)$ with $m$ a power of two at least $4k$, which gives nearly isotropic patterns. Tiles need not be squares: stripes promote generalization along one dimension (ignoring others), log-spaced stripes give finer resolution where needed, and mixing stripe tilings with conjunctive ones lets a learner both generalize along each dimension and represent specific conjunctions. Finally **hashing**{{< index "hashing" >}} collapses a huge tiling pseudo-randomly onto a much smaller table: each table entry then stands for many scattered tiles, but since high resolution matters in only a small part of the state space, memory can track the needs of the task instead of growing exponentially with $k$.

### Radial Basis Functions {#sec:vfa-rbf}

A **radial basis function**{{< index "radial basis function" >}} feature responds by degree, $x_i(s) = \exp\bigl(-\lVert s - c_i\rVert^2/(2\sigma_i^2)\bigr)$, with center $c_i$ and width $\sigma_i$. RBFs are the graded version of coarse coding and give smooth, differentiable approximations, which rarely matters in practice and costs computation; in more than two dimensions tile coding usually works at least as well. Learning the centers and widths too turns an RBF network into a nonlinear approximator.

### Choosing the Step Size {#sec:vfa-step-size}

The classical conditions of {{< xref "thm:toolkit-robbins-monro" "full" >}} guarantee convergence but learn too slowly, and $\alpha_t = 1/t$ suits neither bootstrapping nor nonstationarity. In the tabular case $\alpha = 1/\tau$ means that a state's estimate approaches the recent average of its targets after about $\tau$ visits. For linear methods, the same intuition gives a rule of thumb. One update at $s$ with target $U$ changes the value of $s$ itself by
$$
\hat v(s, \mathbf{w}_{t+1}) - \hat v(s, \mathbf{w}_t) = \alpha\bigl[U - \hat v(s, \mathbf{w}_t)\bigr]\mathbf{x}(s)^\top\mathbf{x}(s),
$$
so the fraction of the error removed is $\alpha\,\mathbf{x}^\top\mathbf{x}$. To learn in about $\tau$ presentations of similar feature vectors, set

$$
\alpha \doteq \bigl(\tau\,\mathbb{E}[\mathbf{x}^\top\mathbf{x}]\bigr)^{-1}, \label{eq:vfa-step-size}
$$

with the expectation over the feature vectors met in training. The rule is exact when $\mathbf{x}^\top\mathbf{x}$ is constant, as in tile coding.

## Nonlinear Function Approximation: Neural Networks {#sec:vfa-ann}

An **artificial neural network**{{< index "artificial neural network" >}} computes $\hat v(s, \mathbf{w})$ through layers of units, each applying a nonlinearity (logistic, tanh, rectifier) to a weighted sum of the previous layer's outputs; $\mathbf{w}$ collects all the connection weights. One hidden layer of enough units can approximate any continuous function on a compact set,{{< cite "cybenko1989" >}} but deep networks, with many layers composing simple features into abstract ones, are far more economical for the functions that matter, and their hidden layers *learn the features* that linear methods must be given.

Nothing in {{< eqref "eq:vfa-semigradient" >}} needs to change: backpropagation computes $\nabla\hat v(S_t, \mathbf{w})$, and semi-gradient TD, gradient Monte Carlo and $n$-step methods run as before. What changes is the theory. Gradient Monte Carlo still descends $\overline{\mathrm{VE}}$ towards a local minimum, but semi-gradient TD with a nonlinear $\hat v$ has no general convergence guarantee, and classic counterexamples diverge. The practical toolkit of deep learning (careful initialization, rectifiers, batch normalization, residual connections, dropout against overfitting, convolutional layers that share weights across positions in an image) is what made the large applications of {{< xref "ch:applications" "full" >}} possible. Deep Q-networks, which combine semi-gradient Q-learning with a convolutional network, a replay memory and a periodically frozen *target network*, are off-policy learners and are described in {{< xref "sec:app-dqn" "full" >}}; why their training tricks are needed is the subject of {{< xref "ch:offpolicy-approx" "full" >}}.

## Least-Squares TD {#sec:vfa-lstd}

Semi-gradient TD reaches $\mathbf{w}_{\mathrm{TD}} = \mathbf{A}^{-1}\mathbf{b}$ by small steps, discarding each transition after one use. Why not estimate $\mathbf{A}$ and $\mathbf{b}$ from all the data and solve? This is **least-squares TD**{{< index "least-squares TD" >}} (LSTD) of Bradtke and Barto:{{< cite "bradtke1996" >}}

$$
\begin{aligned}
\widehat{\mathbf{A}}_t &\doteq \sum_{k=0}^{t-1}\mathbf{x}_k(\mathbf{x}_k - \gamma\mathbf{x}_{k+1})^\top + \varepsilon\mathbf{I}, \\
\widehat{\mathbf{b}}_t &\doteq \sum_{k=0}^{t-1}R_{k+1}\mathbf{x}_k, \qquad
\mathbf{w}_t \doteq \widehat{\mathbf{A}}_t^{-1}\widehat{\mathbf{b}}_t . \label{eq:vfa-lstd}
\end{aligned}
$$

Both sums estimate $t$ times their expectations {{< eqref "eq:vfa-ab" >}}, and the factors $t$ cancel; the small $\varepsilon\mathbf{I}$ keeps $\widehat{\mathbf{A}}_t$ invertible. Maintaining $\widehat{\mathbf{A}}_t$ costs $O(d^2)$ per step, but inverting it afresh would cost $O(d^3)$. Because each step adds a rank-one matrix, the inverse can be updated directly by the **Sherman–Morrison formula**{{< index "Sherman–Morrison formula" >}}{{< cite "sherman1950" >}}

$$
(\mathbf{B} + \mathbf{u}\mathbf{v}^\top)^{-1} = \mathbf{B}^{-1} - \frac{\mathbf{B}^{-1}\mathbf{u}\,\mathbf{v}^\top\mathbf{B}^{-1}}{1 + \mathbf{v}^\top\mathbf{B}^{-1}\mathbf{u}}, \label{eq:vfa-sherman-morrison}
$$

which needs only matrix–vector products. Proof: multiply the right-hand side by $\mathbf{B} + \mathbf{u}\mathbf{v}^\top$; the scalar $\mathbf{v}^\top\mathbf{B}^{-1}\mathbf{u}$ factors out and everything except $\mathbf{I}$ cancels. The kernel confirms it on a general $2 \times 2$ matrix:

{{< marginnote >}}The difference between the two sides of the Sherman–Morrison formula, for symbolic $\mathbf{B}$, $\mathbf{u}$, $\mathbf{v}$.{{< /marginnote >}}

```js
await show`Simplify[With[{B = {{Subscript[b, 11], Subscript[b, 12]}, {Subscript[b, 21], Subscript[b, 22]}}, u = {Subscript[u, 1], Subscript[u, 2]}, v = {Subscript[v, 1], Subscript[v, 2]}}, Inverse[B + Outer[Times, u, v]] - (Inverse[B] - Inverse[B] . Outer[Times, u, v] . Inverse[B]/(1 + v . Inverse[B] . u))]]`
```

$$
(\mathbf{B} + \mathbf{u}\mathbf{v}^\top)^{-1} - \Bigl(\mathbf{B}^{-1} - \frac{\mathbf{B}^{-1}\mathbf{u}\mathbf{v}^\top\mathbf{B}^{-1}}{1 + \mathbf{v}^\top\mathbf{B}^{-1}\mathbf{u}}\Bigr) = \left(
\begin{array}{cc}
 0 & 0 \\
 0 & 0 \\
\end{array}
\right)
$$

{{< thm kind="algorithm" note="LSTD, O(d²) Version" label="alg:vfa-lstd" >}}
**Input:** features $\mathbf{x} : \mathcal{S}^+ \to \mathbb{R}^d$ with $\mathbf{x}(\text{terminal}) = \mathbf{0}$. **Parameter:** small $\varepsilon > 0$. **Initialize:** $\widehat{\mathbf{A}^{-1}} \leftarrow \varepsilon^{-1}\mathbf{I}$, $\widehat{\mathbf{b}} \leftarrow \mathbf{0}$.

1. Loop for each episode: initialize $S$, $\mathbf{x} \leftarrow \mathbf{x}(S)$; repeat until $S'$ is terminal:
   1. Choose and take $A \sim \pi(\cdot \mid S)$; observe $R, S'$; $\mathbf{x}' \leftarrow \mathbf{x}(S')$.
   2. $\mathbf{v} \leftarrow \widehat{\mathbf{A}^{-1}}{}^\top(\mathbf{x} - \gamma\mathbf{x}')$.
   3. $\widehat{\mathbf{A}^{-1}} \leftarrow \widehat{\mathbf{A}^{-1}} - (\widehat{\mathbf{A}^{-1}}\mathbf{x})\mathbf{v}^\top/(1 + \mathbf{v}^\top\mathbf{x})$.
   4. $\widehat{\mathbf{b}} \leftarrow \widehat{\mathbf{b}} + R\,\mathbf{x}$; $\mathbf{w} \leftarrow \widehat{\mathbf{A}^{-1}}\widehat{\mathbf{b}}$.
   5. $S \leftarrow S'$, $\mathbf{x} \leftarrow \mathbf{x}'$.
{{< /thm >}}

The recursion is exact, not an approximation of {{< eqref "eq:vfa-lstd" >}}. We run it on a short trajectory of the three-state chain, with exact rationals, and compare it with the direct solution:

{{< marginnote >}}A trajectory $S_0, \dots, S_8$ of the chain: eight transitions, one of them rewarded (from state 3).{{< /marginnote >}}

```js
const traj = await show`{1, 2, 3, 1, 1, 2, 1, 2, 3}`
```

$$
(S_0, \dots, S_8) = \{1,2,3,1,1,2,1,2,3\}
$$

{{< marginnote >}}Step 3 of {{< xref "alg:vfa-lstd" "full" >}}: the Sherman–Morrison update of $\mathrm{Ai} = \widehat{\mathbf{A}^{-1}}$ for a transition with features $\mathbf{x}$, given $\mathbf{v}$ of step 2.{{< /marginnote >}}

```js
const smUpdate = await show`Function[{Ai, x, v}, Ai - KroneckerProduct[Ai . x, v]/(1 + v . x)]`
```

$$
\operatorname{SM} = \{\text{Ai},x,v\}\mapsto \text{Ai}-\frac{\text{KroneckerProduct}[\text{Ai}.x,v]}{1+v.x}
$$

{{< marginnote >}}Steps 2 to 4 folded over the eight transitions, with $\gamma = \frac{9}{10}$ and $\varepsilon = \frac{1}{100}$: the pair $(\widehat{\mathbf{A}^{-1}}, \widehat{\mathbf{b}})$ at the end.{{< /marginnote >}}

```js
const lstdFold = await show`Fold[Function[{acc, k}, With[{x = ${X}[[${traj}[[k]]]], y = ${X}[[${traj}[[k + 1]]]]}, {${smUpdate}[acc[[1]], x, Transpose[acc[[1]]] . (x - 9/10 y)], acc[[2]] + ${rpi}[[${traj}[[k]], 1]] x}]], {100 IdentityMatrix[2], {0, 0}}, Range[8]]`
```

$$
\bigl(\widehat{\mathbf{A}^{-1}}, \widehat{\mathbf{b}}\bigr)_8 = \left\{\left(
\begin{array}{cc}
 \frac{22100}{73471} & \frac{15000}{73471} \\
 -\frac{12000}{73471} & \frac{25100}{73471} \\
\end{array}
\right),\{0,1\}\right\}
$$

{{< marginnote >}}The same $\widehat{\mathbf{A}}_8$ summed directly, with $\varepsilon\mathbf{I}$ added.{{< /marginnote >}}

```js
const lstdA = await show`IdentityMatrix[2]/100 + Sum[Outer[Times, ${X}[[${traj}[[k]]]], ${X}[[${traj}[[k]]]] - 9/10 ${X}[[${traj}[[k + 1]]]]], {k, 8}]`
```

$$
\widehat{\mathbf{A}}_8 = \left(
\begin{array}{cc}
 \frac{251}{100} & -\frac{3}{2} \\
 \frac{6}{5} & \frac{221}{100} \\
\end{array}
\right)
$$

{{< marginnote >}}And $\widehat{\mathbf{b}}_8$, the features of the rewarded state.{{< /marginnote >}}

```js
const lstdB = await show`Sum[${rpi}[[${traj}[[k]], 1]] ${X}[[${traj}[[k]]]], {k, 8}]`
```

$$
\widehat{\mathbf{b}}_8 = \{0,1\}
$$

{{< marginnote >}}$\mathbf{w}_8$ from the recursion, and its difference from $\widehat{\mathbf{A}}_8^{-1}\widehat{\mathbf{b}}_8$.{{< /marginnote >}}

```js
await show`{${lstdFold}[[1]] . ${lstdFold}[[2]], ${lstdFold}[[1]] . ${lstdFold}[[2]] - Inverse[${lstdA}] . ${lstdB}}`
```

$$
\begin{pmatrix} \mathbf{w}_8^\top \text{ (Sherman–Morrison)} \\ \mathbf{w}_8^\top - (\widehat{\mathbf{A}}_8^{-1}\widehat{\mathbf{b}}_8)^\top \end{pmatrix} = \left(
\begin{array}{cc}
 \frac{15000}{73471} & \frac{25100}{73471} \\
 0 & 0 \\
\end{array}
\right)
$$

LSTD is the most data-efficient form of linear TD(0), and it has no step size; but it has $\varepsilon$ instead (too small and the early inverses swing wildly, too large and learning slows), its cost is $O(d^2)$ against $O(d)$, and having no step size it never forgets, which is a defect once the policy changes, as in control.{{< sidenote >}}LSTD was extended to control as least-squares policy iteration by Lagoudakis and Parr (2003), which evaluates each policy by LSTD on action values.{{< /sidenote >}}{{< cite "lagoudakis2003" >}}

## Memory-based and Kernel-based Approximation {#sec:vfa-kernel}

Parametric methods compress experience into $\mathbf{w}$ and discard the examples. **Memory-based**{{< index "memory-based function approximation" >}} methods do the opposite: they store the examples $s' \mapsto g$ and, when a *query* state needs a value, compute one from the stored examples near it. Nearest-neighbor returns the target of the closest stored state; weighted averaging combines several neighbors with weights decreasing in distance; locally weighted regression fits a small parametric surface around the query and discards it after answering. Such **nonparametric** methods are not confined to a fixed functional form, so their accuracy keeps improving with data; they concentrate effort on the states that trajectories actually visit, which is all that matters in many problems; and their memory grows with the number of examples, not exponentially with the dimension. The price is query time, mitigated by data structures such as $k$-d trees.

The function that weights stored examples is a **kernel**{{< index "kernel function" >}} $k(s, s')$, the strength of generalization from $s'$ to $s$, and **kernel regression** sets

$$
\hat v(s, \mathcal{D}) = \sum_{s' \in \mathcal{D}} k(s, s')\,g(s'), \label{eq:vfa-kernel-regression}
$$

with $\mathcal{D}$ the stored examples and $g(s')$ their targets. The link with linear methods is immediate. One linear update at $s'$ changes the value at every $s$ by
$$
\hat v(s, \mathbf{w}_{t+1}) - \hat v(s, \mathbf{w}_t) = \alpha\bigl[U_t - \hat v(s', \mathbf{w}_t)\bigr]\,\mathbf{x}(s)^\top\mathbf{x}(s'),
$$
so a linear method generalizes according to the kernel $k(s, s') = \mathbf{x}(s)^\top\mathbf{x}(s')$; the shared-tile counts of {{< xref "sec:vfa-tile-coding" "full" >}} are exactly this kernel for tile coding. Conversely, any linear regression can be rewritten as kernel regression with this inner-product kernel, and for many feature maps the kernel has a closed form that never builds the (possibly huge) feature vectors: the **kernel trick**.

## Interest and Emphasis {#sec:vfa-emphasis}

On-policy methods weight every visited state equally. Sometimes we care about some states more: the start state of a discounted episodic task, say, or the greedy action rather than the poor ones. Let the **interest**{{< index "interest and emphasis" >}} $I_t \ge 0$ express how much we care about valuing $S_t$ accurately (set causally, possibly from the trajectory so far), and let $\mu$ in {{< eqref "eq:vfa-ve" >}} be the on-policy distribution weighted by interest. The **emphasis** $M_t$ multiplies the update,

$$
\begin{aligned}
\mathbf{w}_{t+n} &\doteq \mathbf{w}_{t+n-1} + \alpha M_t\bigl[G_{t:t+n} - \hat v(S_t, \mathbf{w}_{t+n-1})\bigr] \\
&\qquad \times \nabla\hat v(S_t, \mathbf{w}_{t+n-1}), \\
M_t &= I_t + \gamma^n M_{t-n}, \label{eq:vfa-emphasis}
\end{aligned}
$$

with $M_t = 0$ for $t < 0$; in the Monte Carlo case $M_t = I_t$. The recursion is the point: a state of no interest still receives emphasis if an interesting state *bootstraps* from it $n$ steps earlier, because the accuracy of the interesting state depends on it. {{< xref "ex:vfa-emphasis" "full" >}} works through Sutton and Barto's four-state example. Emphasis returns in off-policy learning, where emphatic TD uses it to restore stability ({{< xref "ch:offpolicy-approx" "full" >}}).

## Beyond the Book: Finite-Time Theory, Deep TD and Learned Representations {#sec:vfa-beyond}

### How Fast Does Linear TD Converge? {#sec:vfa-beyond-finite-time}

The results above are asymptotic. Bhandari, Russo and Singal gave a short finite-time analysis of linear TD(0) that mirrors textbook SGD proofs.{{< cite "bhandari2021,srikant2019" >}}{{< sidenote >}}**Beyond Sutton and Barto (2018).** Bhandari, Russo and Singal's analysis appeared on arXiv in June 2018, as a COLT 2018 extended abstract, and in full in *Operations Research* 69(3), 2021. Srikant and Ying (COLT 2019) soon obtained constant-step-size bounds under Markovian sampling without the projection step, by Lyapunov drift arguments.{{< /sidenote >}} The key is an inequality we have essentially proved: with $\bar g(\mathbf{w}) = \mathbf{b} - \mathbf{A}\mathbf{w}$ the expected TD direction and features scaled so that $\lVert\mathbf{x}(s)\rVert \le 1$,

$$
\begin{aligned}
(\mathbf{w}_{\mathrm{TD}} - \mathbf{w})^\top\bar g(\mathbf{w}) &\ge (1 - \gamma)\lVert\mathbf{X}\mathbf{w}_{\mathrm{TD}} - \mathbf{X}\mathbf{w}\rVert_\mu^2, \\
\lVert\bar g(\mathbf{w})\rVert &\le 2\lVert\mathbf{X}\mathbf{w}_{\mathrm{TD}} - \mathbf{X}\mathbf{w}\rVert_\mu . \label{eq:vfa-bhandari}
\end{aligned}
$$

The first is {{< xref "lem:vfa-nonexpansive" "full" >}} in disguise: with $\mathbf{y} = \mathbf{X}(\mathbf{w}_{\mathrm{TD}} - \mathbf{w})$, the left side is $\mathbf{y}^\top\mathbf{D}(\mathbf{I} - \gamma\mathbf{P})\mathbf{y} \ge \lVert\mathbf{y}\rVert_\mu^2 - \gamma\lVert\mathbf{y}\rVert_\mu\lVert\mathbf{P}\mathbf{y}\rVert_\mu \ge (1 - \gamma)\lVert\mathbf{y}\rVert_\mu^2$, by Cauchy–Schwarz. This is a *quantitative* version of {{< xref "thm:vfa-stability" "full" >}}: the symmetric part of $\mathbf{A}$ dominates $(1 - \gamma)\mathbf{X}^\top\mathbf{D}\mathbf{X}$. Together the two inequalities say that the TD direction behaves like the gradient of a strongly convex function, even though it is no gradient. From them follow, with i.i.d. sampling of $S_t \sim \mu$ and $\omega$ the smallest eigenvalue of $\mathbf{X}^\top\mathbf{D}\mathbf{X}$: an $O(1/\sqrt{T})$ bound on the value error of the averaged iterate with step size $1/\sqrt{T}$, independent of $\omega$; geometric decay, at rate $e^{-\alpha(1-\gamma)\omega T}$, down to a noise floor proportional to $\alpha$ with a small constant step; and $\mathbb{E}\lVert\mathbf{w}_T - \mathbf{w}_{\mathrm{TD}}\rVert^2 = O\bigl(1/((1-\gamma)^2\omega^2 T)\bigr)$ with steps decaying like $1/t$. For Markovian data analogous bounds hold, inflated by the mixing time of the chain, for a variant that projects the iterates onto a ball containing $\mathbf{w}_{\mathrm{TD}}$.

### Deep TD and the Tangent Kernel {#sec:vfa-beyond-deep}

Linearize a network around its current weights: $\hat v(s, \mathbf{w} + \Delta) \approx \hat v(s, \mathbf{w}) + \nabla\hat v(s, \mathbf{w})^\top\Delta$. Locally, semi-gradient TD on the network *is* linear TD with the features $\mathbf{x}(s) = \nabla\hat v(s, \mathbf{w})$, and by {{< xref "sec:vfa-kernel" "full" >}} it generalizes through the kernel $k(s, s') = \nabla\hat v(s, \mathbf{w})^\top\nabla\hat v(s', \mathbf{w})$, the *neural tangent kernel*.{{< cite "jacot2018" >}} The stability question of {{< xref "thm:vfa-stability" "full" >}} therefore becomes a question about this kernel: when it generalizes too strongly between a state and its successor, a TD update can raise the target as much as the estimate and the iteration runs away.{{< sidenote >}}**Beyond Sutton and Barto (2018).** Achiam, Knight and Abbeel (arXiv, 2019) analyzed divergence of deep Q-learning through this first-order expansion and proposed PreQN, which preconditions the TD errors with the inverse Gram matrix of gradients. Cai, Yang, Lee and Wang (NeurIPS 2019) proved that for sufficiently overparameterized two-layer networks, which stay close to their linearization, neural TD converges at a sublinear rate to the global optimum of the projected Bellman error.{{< /sidenote >}} Achiam et al. used this expansion to explain divergence in deep Q-learning,{{< cite "achiam2019" >}} and Cai et al. proved that sufficiently wide networks, which barely leave their linearization, inherit convergence to a projected-Bellman fixed point.{{< cite "cai2019" >}} For narrow networks trained far from initialization the linear picture breaks down, and there is still no general theory.

### Learning the Representation {#sec:vfa-beyond-representation}

A network learns its own features, but the value signal is a single scalar per step, often sparse, and a poor teacher for a large representation. Jaderberg et al.'s UNREAL agent trains the shared layers on several **auxiliary tasks** at once: predicting immediate rewards, controlling changes in the pixels of the input, and replaying the value loss, with the auxiliary predictions thrown away and only the representation kept.{{< cite "jaderberg2017" >}}{{< sidenote >}}**Beyond Sutton and Barto (2018).** Jaderberg et al. (ICLR 2017) reported mean expert-human-normalized performance of 880% on Atari and a tenfold mean speed-up in learning on 3-D Labyrinth tasks from auxiliary tasks alone. The general lesson, that predictions about many signals shape features good for value, is also the motivation of Sutton's general value functions, discussed in {{< xref "ch:frontiers" "full" >}}.{{< /sidenote >}} In the language of this chapter, the auxiliary tasks choose the feature map $\mathbf{x}(s)$ on which the final, nearly linear, value layer runs.

Everything in this chapter evaluated a fixed policy. {{< xref "ch:control-approx" "full" >}} lets the policy change: semi-gradient methods carry over to action values almost verbatim, but continuing control without discounting needs a new objective, the average reward.

## Exercises {#sec:vfa-exercises}

{{< thm kind="exercise" label="ex:vfa-tabular" >}}
Show that tabular TD(0) is linear semi-gradient TD(0) with one-hot features $\mathbf{x}(s) = \mathbf{e}_s \in \mathbb{R}^{|\mathcal{S}|}$. What are $\mathbf{A}$, $\mathbf{b}$ and $\mathbf{w}_{\mathrm{TD}}$, and what does {{< xref "thm:vfa-td-bound" "full" >}} say in this case?
{{< /thm >}}

{{< details summary="Solution" >}}
With $\mathbf{x}(s) = \mathbf{e}_s$ the update {{< eqref "eq:vfa-semigradient" >}} changes only component $S_t$ of $\mathbf{w}$, by $\alpha\delta_t$: this is tabular TD(0) with $V(s) = w_s$. Now $\mathbf{X} = \mathbf{I}$, so $\mathbf{A} = \mathbf{D}(\mathbf{I} - \gamma\mathbf{P})$ and $\mathbf{b} = \mathbf{D}\mathbf{r}_\pi$, and $\mathbf{w}_{\mathrm{TD}} = (\mathbf{I} - \gamma\mathbf{P})^{-1}\mathbf{D}^{-1}\mathbf{D}\mathbf{r}_\pi = \mathbf{v}_\pi$. Since $\Pi = \mathbf{I}$, the minimum of $\overline{\mathrm{VE}}$ is $0$, and the bound says $\overline{\mathrm{VE}}(\mathbf{w}_{\mathrm{TD}}) = 0$: TD's fixed point is exact. On the chain of {{< xref "sec:vfa-wl-linear" "full" >}}:

{{< marginnote >}}With $\mathbf{X} = \mathbf{I}$, the TD fixed point minus $\mathbf{v}_\pi$ is zero for all $\gamma$ and $p$.{{< /marginnote >}}

```js
await show`Simplify[Inverse[${Dmu} . (IdentityMatrix[3] - \[Gamma] ${P})] . (${Dmu} . ${rpi}) - ${vpi}]`
```

$$
\bigl(\mathbf{D}(\mathbf{I} - \gamma\mathbf{P})\bigr)^{-1}\mathbf{D}\mathbf{r}_\pi - \mathbf{v}_\pi = \left(
\begin{array}{c}
 0 \\
 0 \\
 0 \\
\end{array}
\right)
$$

{{< /details >}}

{{< thm kind="exercise" label="ex:vfa-step" >}}
A seven-dimensional state is tile coded with eight stripe tilings of each dimension separately ($56$ tilings) and two conjunctive tilings of each of the $\binom{7}{2} = 21$ pairs of dimensions ($42$ tilings). You want learning to approach its asymptote after about ten presentations of the same feature vector. Which step size should you use?
{{< /thm >}}

{{< details summary="Solution" >}}
Each tiling contributes exactly one active binary feature, so $\mathbf{x}^\top\mathbf{x} = 56 + 42 = 98$ for every state. By {{< eqref "eq:vfa-step-size" >}} with $\tau = 10$, $\alpha = 1/(10 \cdot 98) = 1/980 \approx 0.001$. Each update then removes one tenth of the error at the trained state, and less at states sharing only some of its tiles.
{{< /details >}}

{{< thm kind="exercise" label="ex:vfa-emphasis" >}}
Episodes of a four-state chain start in the leftmost state and move one state right on each step, with reward $+1$, until termination after the fourth state; $\gamma = 1$, so the true values are $4, 3, 2, 1$. The approximation is $\hat v = w_1$ for the first two states and $\hat v = w_2$ for the last two. Only the first state is of interest: $I = 1, 0, 0, 0$. Find the limits of gradient Monte Carlo and of two-step semi-gradient TD, each without and with emphasis.
{{< /thm >}}

{{< details summary="Solution" >}}
Each state is visited once per episode, so the expected update is the sum over states of $M\,(U - \hat v)\nabla\hat v$, and the limit is where it vanishes. *Monte Carlo, no emphasis:* $w_1$ averages the returns $4$ and $3$, $w_2$ averages $2$ and $1$: $\mathbf{w} = (3.5, 1.5)$. *Monte Carlo with emphasis:* $M_t = I_t$, only the first state updates, $w_1 = 4$. *Two-step TD, no emphasis:* states 1 and 2 have targets $2 + \hat v(S_{t+2}) = 2 + w_2$; state 3 has target $2$ and state 4 target $1$. *With emphasis:* $M_0 = 1$, $M_1 = 0$, $M_2 = I_2 + M_0 = 1$, $M_3 = I_3 + M_1 = 0$: state 3 is emphasized because state 1 bootstraps from it.

{{< marginnote >}}The features of the four states: $w_1$ for the first two, $w_2$ for the last two.{{< /marginnote >}}

```js
const emFeat = await show`{{1, 0}, {1, 0}, {0, 1}, {0, 1}}`
```

$$
\mathbf{X} = \left(
\begin{array}{cc}
 1 & 0 \\
 1 & 0 \\
 0 & 1 \\
 0 & 1 \\
\end{array}
\right)
$$

{{< marginnote >}}The two-step targets of the four states: two rewards plus $\hat v(S_{t+2}) = w_2$ for the first two, the remaining rewards for the last two.{{< /marginnote >}}

```js
const emTargets = await show`{2 + Subscript[w, 2], 2 + Subscript[w, 2], 2, 1}`
```

$$
(U_1, U_2, U_3, U_4) = \left\{2+w_2,2+w_2,2,1\right\}
$$

{{< marginnote >}}Zero of the expected two-step update, without and with emphasis $M = (1, 0, 1, 0)$.{{< /marginnote >}}

```js
await show`Table[Solve[Thread[Sum[em[[s]] (${emTargets}[[s]] - ${emFeat}[[s]] . {Subscript[w, 1], Subscript[w, 2]}) ${emFeat}[[s]], {s, 4}] == 0], {Subscript[w, 1], Subscript[w, 2]}], {em, {{1, 1, 1, 1}, {1, 0, 1, 0}}}]`
```

$$
\bigl(\mathbf{w}_{\text{no emphasis}},\ \mathbf{w}_{\text{emphasis}}\bigr) = \left\{\left\{\left\{w_1\to \frac{7}{2},w_2\to \frac{3}{2}\right\}\right\},\left\{\left\{w_1\to 4,w_2\to 2\right\}\right\}\right\}
$$

Without emphasis two-step TD also converges to $(3.5, 1.5)$; with emphasis it converges to $(4, 2)$, exact for the first state and for the state it bootstraps from, while states 2 and 4 are never updated.
{{< /details >}}

{{< thm kind="exercise" label="ex:vfa-nstep" >}}
Show that the expected update of linear $n$-step semi-gradient TD (continuing case, $S_t \sim \mu$) vanishes exactly when $\mathbf{X}\mathbf{w} = \Pi T_\pi^n\mathbf{X}\mathbf{w}$, with $T_\pi^n\mathbf{v} = \sum_{k<n}\gamma^k\mathbf{P}^k\mathbf{r}_\pi + \gamma^n\mathbf{P}^n\mathbf{v}$, and deduce $\overline{\mathrm{VE}} \le (1 - \gamma^{2n})^{-1}\min_{\mathbf{w}}\overline{\mathrm{VE}}$ at the fixed point.
{{< /thm >}}

{{< details summary="Solution" >}}
Conditioning on $S_t = s$, the expected $n$-step return with fixed $\mathbf{w}$ is $(T_\pi^n\mathbf{X}\mathbf{w})(s)$, so the expected update is $\alpha\mathbf{X}^\top\mathbf{D}(T_\pi^n\mathbf{X}\mathbf{w} - \mathbf{X}\mathbf{w})$, which vanishes iff $\mathbf{X}\mathbf{w}$ is the $\mu$-projection of $T_\pi^n\mathbf{X}\mathbf{w}$, as in {{< xref "prop:vfa-pbe" "full" >}}. By {{< xref "lem:vfa-nonexpansive" "full" >}}, $\lVert T_\pi^n\mathbf{u} - T_\pi^n\mathbf{v}\rVert_\mu = \gamma^n\lVert\mathbf{P}^n(\mathbf{u} - \mathbf{v})\rVert_\mu \le \gamma^n\lVert\mathbf{u} - \mathbf{v}\rVert_\mu$, and $\mathbf{v}_\pi = T_\pi^n\mathbf{v}_\pi$. The proof of {{< xref "thm:vfa-td-bound" "full" >}} goes through with $\gamma^n$ in place of $\gamma$. As $n \to \infty$ the factor tends to one, the Monte Carlo limit.
{{< /details >}}
