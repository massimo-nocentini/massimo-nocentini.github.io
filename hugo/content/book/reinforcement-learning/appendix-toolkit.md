---
title: "Mathematical Toolkit"
linkTitle: "Toolkit"
matter: appendix
weight: 400
label: "app:toolkit"
---

{{< newthought "A handful of mathematical tools" />}} carry almost every argument in this companion: conditional expectations turn the recursive definition of the return into Bellman equations; contraction mappings make dynamic programming converge; Markov chains supply the distributions over which approximation errors are measured; stochastic approximation explains why sample-based updates with decreasing step sizes find what their expectations point to; importance sampling and the log-derivative trick turn expectations under one distribution into expectations under another, or into gradients; and the Sherman–Morrison formula makes least-squares TD incremental. This appendix states each tool precisely, proves it (or sketches the proof where the full argument belongs to a specialist text), and checks it in the Wolfram Language.

## Expectations and Conditioning {#sec:toolkit-expectation}

All random variables in the book live on finite or countable sets unless stated otherwise, so expectations are sums: $\mathbb{E}[X] = \sum_x x\Pr\{X = x\}$. For an event or a random variable $Y$ with $\Pr\{Y = y\} > 0$, the **conditional expectation**{{< index "conditional expectation" >}} is $\mathbb{E}[X \mid Y = y] = \sum_x x\Pr\{X = x \mid Y = y\}$, and $\mathbb{E}[X \mid Y]$ denotes the random variable $g(Y)$ with $g(y) = \mathbb{E}[X \mid Y = y]$.

{{< lemma note="Law of Total Expectation" label="lem:toolkit-tower" >}}
$\mathbb{E}\bigl[\mathbb{E}[X \mid Y]\bigr] = \mathbb{E}[X]$. More generally, if $Y$ is a function of $Z$ (so that $Z$ carries more information), then $\mathbb{E}\bigl[\mathbb{E}[X \mid Z] \mid Y\bigr] = \mathbb{E}[X \mid Y]$, and for any function $h$, $\mathbb{E}[h(Y)\,X \mid Y] = h(Y)\,\mathbb{E}[X \mid Y]$.
{{< /lemma >}}

{{< proof >}}
$\sum_y \Pr\{Y = y\}\sum_x x\Pr\{X = x \mid Y = y\} = \sum_x x\sum_y \Pr\{X = x, Y = y\} = \sum_x x\Pr\{X = x\}$, the exchange of sums being legitimate when $\mathbb{E}\lvert X\rvert < \infty$. The general form is the same computation restricted to the event $\{Y = y\}$, which is a union of events $\{Z = z\}$. The last identity holds because $h(Y)$ is constant on $\{Y = y\}$.
{{< /proof >}}

**How it produces the Bellman equation.** Starting from $G_t = R_{t+1} + \gamma G_{t+1}$ ({{< eqref "eq:mdp-return" >}}), condition on $S_t = s$ and then on the finer information $(S_t, A_t, R_{t+1}, S_{t+1})$, writing $\mathcal{H}$ for the event $\{S_t = s, A_t = a, R_{t+1} = r, S_{t+1} = s'\}$:

$$
\begin{aligned}
v_\pi(s) &= \mathbb{E}_\pi[R_{t+1} + \gamma G_{t+1} \mid S_t = s] \\
&= \sum_a \pi(a \mid s)\sum_{s', r}p(s', r \mid s, a)\bigl[r + \gamma\,\mathbb{E}_\pi[G_{t+1} \mid \mathcal{H}]\bigr].
\end{aligned}
$$

The **Markov property** says that the last conditional expectation depends on $s'$ only, and equals $v_\pi(s')$; this gives {{< eqref "eq:mdp-bellman-v" >}}. The same two steps, total expectation and the Markov property, produce every Bellman equation in the book, the policy gradient theorem ({{< xref "thm:pg-theorem" "full" >}}) included. A second use, in Monte Carlo and TD methods, is that $\mathbb{E}[X \mid Y]$ is the best predictor of $X$ from $Y$ in mean square: $\mathbb{E}[(X - f(Y))^2] = \mathbb{E}[(X - \mathbb{E}[X \mid Y])^2] + \mathbb{E}[(\mathbb{E}[X \mid Y] - f(Y))^2]$ (expand and apply the lemma to the cross term), which is why averaging sampled returns estimates values.

{{< marginnote >}}A symbolic joint distribution $p_{y,x}$ of $(Y, X)$ on $\{1,2\}^2$: row $y$, column $j$ holds $\Pr\{Y = y, X = x_j\}$.{{< /marginnote >}}

```js
const towJoint = await show`{{Subscript[p, 1, 1], Subscript[p, 1, 2]}, {Subscript[p, 2, 1], Subscript[p, 2, 2]}}`
```

$$
(p_{y,x}) = \left(
\begin{array}{cc}
 p_{1,1} & p_{1,2} \\
 p_{2,1} & p_{2,2} \\
\end{array}
\right)
$$

{{< marginnote >}}The two values of $X$.{{< /marginnote >}}

```js
const towX = await show`{Subscript[x, 1], Subscript[x, 2]}`
```

$$
\mathbf{x} = \left\{x_1,x_2\right\}
$$

{{< marginnote >}}$\sum_y \Pr\{Y = y\}\,\mathbb{E}[X \mid Y = y] - \mathbb{E}[X]$, with $\Pr\{Y = y\}$ the row sum and $\mathbb{E}[X \mid Y = y]$ the row average.{{< /marginnote >}}

```js
await show`Simplify[Sum[Total[${towJoint}[[y]]] (${towJoint}[[y]] . ${towX})/Total[${towJoint}[[y]]], {y, 2}] - Total[${towJoint} . ${towX}]]`
```

$$
\sum_y \Pr\{Y=y\}\,\mathbb{E}[X \mid Y=y] - \mathbb{E}[X] = 0
$$

## Contractions and Banach’s Fixed-Point Theorem {#sec:toolkit-banach}

A **norm**{{< index "norm" >}} on $\mathbb{R}^n$ is a function $\lVert\cdot\rVert$ that is positive except at $\mathbf{0}$, homogeneous ($\lVert c\mathbf{x}\rVert = \lvert c\rvert\lVert\mathbf{x}\rVert$) and satisfies the triangle inequality. Three appear in the book: the max norm $\lVert\mathbf{v}\rVert_\infty = \max_s\lvert v(s)\rvert$, natural for dynamic programming; the weighted Euclidean norm $\lVert\mathbf{v}\rVert_\mu^2 = \sum_s \mu(s)v(s)^2$, natural for approximation ({{< xref "ch:vfa" "full" >}}); and the induced matrix norm $\lVert\mathbf{A}\rVert_\infty = \max_i\sum_j\lvert A_{ij}\rvert$, the largest factor by which $\mathbf{A}$ can stretch a vector in max norm. In particular $\lVert\mathbf{P}\rVert_\infty = 1$ for every stochastic matrix. All norms on $\mathbb{R}^n$ are equivalent and make it **complete**: every Cauchy sequence converges.

{{< definition note="Contraction" label="def:toolkit-contraction" >}}
A map $T$ from a metric space $(X, d)$ to itself is a **contraction**{{< index "contraction mapping" >}} with modulus $\gamma \in [0, 1)$ if $d(T x, T y) \le \gamma\,d(x, y)$ for all $x, y \in X$.
{{< /definition >}}

{{< theorem note="Banach Fixed-Point Theorem" label="thm:toolkit-banach" >}}
Let $(X, d)$ be a complete metric space{{< cite "banach1922" >}} and $T$ a contraction with modulus $\gamma$. Then $T$ has exactly one fixed point $x^* = Tx^*$; for every $x_0$ the iterates $x_{k+1} = Tx_k$ converge to $x^*$, and

$$
\begin{aligned}
d(x_k, x^*) &\le \gamma^k d(x_0, x^*), \\
d(x_k, x^*) &\le \frac{\gamma^k}{1 - \gamma}\,d(x_1, x_0), \\
d(x_k, x^*) &\le \frac{\gamma}{1 - \gamma}\,d(x_k, x_{k-1}).
\end{aligned} \label{eq:toolkit-banach-bounds}
$$
{{< /theorem >}}

{{< proof >}}
By induction $d(x_{k+1}, x_k) \le \gamma^k d(x_1, x_0)$, so for $m > k$, by the triangle inequality and the geometric series,

$$
d(x_m, x_k) \le \sum_{j=k}^{m-1}\gamma^j d(x_1, x_0) \le \frac{\gamma^k}{1 - \gamma}\,d(x_1, x_0).
$$

The sequence is Cauchy, hence converges to some $x^*$. A contraction is continuous, so $Tx^* = \lim Tx_k = \lim x_{k+1} = x^*$. If $y^*$ is another fixed point, $d(x^*, y^*) = d(Tx^*, Ty^*) \le \gamma\,d(x^*, y^*)$ forces $d(x^*, y^*) = 0$. The first bound is $d(x_k, x^*) = d(Tx_{k-1}, Tx^*) \le \gamma\,d(x_{k-1}, x^*)$ iterated; the second (*a priori*) follows by letting $m \to \infty$ in the display; the third (*a posteriori*) is the second applied with $x_{k-1}$ as the starting point and one step.
{{< /proof >}}

The *a priori* bound says how many iterations will suffice before starting; the *a posteriori* bound gives a stopping rule from observed quantities: if $\lVert\mathbf{v}_k - \mathbf{v}_{k-1}\rVert_\infty < \varepsilon(1 - \gamma)/\gamma$ then $\lVert\mathbf{v}_k - \mathbf{v}_*\rVert_\infty < \varepsilon$, which is how value iteration ({{< xref "alg:dp-value-iteration" "full" >}}) should be stopped.

{{< proposition note="The Bellman Operators Are Max-Norm Contractions" label="prop:toolkit-bellman" >}}
For $\gamma < 1$, the operators $(T_\pi\mathbf{v})(s) = \sum_a \pi(a \mid s)\sum_{s', r}p(s', r \mid s, a)[r + \gamma v(s')]$ and $(T_*\mathbf{v})(s) = \max_a\sum_{s', r}p(s', r \mid s, a)[r + \gamma v(s')]$ are contractions with modulus $\gamma$ in $\lVert\cdot\rVert_\infty$. Their fixed points are $v_\pi$ and $v_*$.
{{< /proposition >}}

{{< proof >}}
$T_\pi\mathbf{v} - T_\pi\mathbf{u} = \gamma\mathbf{P}_\pi(\mathbf{v} - \mathbf{u})$, and $\lVert\gamma\mathbf{P}_\pi\rVert_\infty = \gamma$. For $T_*$, use the elementary inequality $\lvert\max_a f(a) - \max_a g(a)\rvert \le \max_a\lvert f(a) - g(a)\rvert$ (if the first maximum is the larger and is attained at $a_0$, the difference is at most $f(a_0) - g(a_0)$), with $f(a) - g(a) = \gamma\sum_{s'}p(s' \mid s, a)(v(s') - u(s'))$, which is at most $\gamma\lVert\mathbf{v} - \mathbf{u}\rVert_\infty$ in absolute value. The fixed points are the solutions of the Bellman equations {{< eqref "eq:mdp-bellman-v" >}} and {{< eqref "eq:mdp-bellman-opt-v" >}}, unique by the theorem.
{{< /proof >}}

The first check iterates $T_\pi$ symbolically on a two-state chain from an arbitrary start $\mathbf{u}$ and confirms that the error after $k$ steps is exactly $(\gamma\mathbf{P})^k(\mathbf{u} - \mathbf{v}_\pi)$, whence the rate $\gamma^k$. The second proves the inequality used for $T_*$ by quantifier elimination over the reals.

{{< marginnote >}}The transition matrix of a two-state chain under $\pi$,{{< /marginnote >}}

```js
const bnP = await show`{{p, 1 - p}, {1 - q, q}}`
```

$$
\mathbf{P} = \left(
\begin{array}{cc}
 p & 1-p \\
 1-q & q \\
\end{array}
\right)
$$

{{< marginnote >}}its expected rewards,{{< /marginnote >}}

```js
const bnR = await show`{Subscript[r, 1], Subscript[r, 2]}`
```

$$
\mathbf{r} = \left\{r_1,r_2\right\}
$$

{{< marginnote >}}and the Bellman operator $T_\pi\mathbf{v} = \mathbf{r} + \gamma\mathbf{P}\mathbf{v}$.{{< /marginnote >}}

```js
const bnT = await show`Function[{v, r, P}, r + \[Gamma] P . v]`
```

$$
T_\pi = \{v,r,P\}\mapsto r+\gamma  P.v
$$

{{< marginnote >}}Its fixed point $\mathbf{v}_\pi = (\mathbf{I} - \gamma\mathbf{P})^{-1}\mathbf{r}$.{{< /marginnote >}}

```js
const bnV = await show`Simplify[Inverse[IdentityMatrix[2] - \[Gamma] ${bnP}] . ${bnR}]`
```

$$
\mathbf{v}_\pi = \left\{\frac{(1-q \gamma ) r_1-(-1+p) \gamma  r_2}{(-1+\gamma ) (-1+(-1+p+q) \gamma )},\frac{(\gamma -q \gamma ) r_1+(1-p \gamma ) r_2}{(-1+\gamma ) (-1+(-1+p+q) \gamma )}\right\}
$$

{{< marginnote >}}Three applications of $T_\pi$ from $\mathbf{u}$, minus $\mathbf{v}_\pi + (\gamma\mathbf{P})^3(\mathbf{u} - \mathbf{v}_\pi)$.{{< /marginnote >}}

```js
await show`Simplify[Nest[${bnT}[#, ${bnR}, ${bnP}] &, {Subscript[u, 1], Subscript[u, 2]}, 3] - ${bnV} - MatrixPower[\[Gamma] ${bnP}, 3] . ({Subscript[u, 1], Subscript[u, 2]} - ${bnV})]`
```

$$
T_\pi^3\mathbf{u} - \mathbf{v}_\pi - (\gamma\mathbf{P})^3(\mathbf{u} - \mathbf{v}_\pi) = \{0,0\}
$$

{{< marginnote >}}The maximum is non-expansive in the max norm: a statement about all real $a, b, c, d$, decided exactly.{{< /marginnote >}}

```js
await show`Resolve[ForAll[{a, b, c, d}, Abs[Max[a, b] - Max[c, d]] <= Max[Abs[a - c], Abs[b - d]]], Reals]`
```

$$
\begin{aligned}
&\Bigl(\forall a,b,c,d \in \mathbb{R}:\ \lvert\max(a,b) - \max(c,d)\rvert \le \max(\lvert a-c\rvert, \lvert b-d\rvert)\Bigr) \\
&= \text{True}
\end{aligned}
$$

## Finite Markov Chains {#sec:toolkit-markov}

Fixing a policy turns an MDP into a **Markov chain**{{< index "Markov chain" >}} on the states, with transition matrix $\mathbf{P}_\pi(s, s') = \sum_a \pi(a \mid s)\,p(s' \mid s, a)$. Distributions are row vectors and evolve by $\mathbf{d}_{t+1} = \mathbf{d}_t\mathbf{P}$. Two structures occur in the book: *continuing* chains, which run forever and settle into a stationary distribution, and *episodic* chains, which are absorbed in a terminal state and are described by expected numbers of visits.

### Stationary Distributions and the Ergodic Theorem {#sec:toolkit-stationary}

A distribution $\boldsymbol{\mu}$ is **stationary**{{< index "stationary distribution" >}} if $\boldsymbol{\mu}\mathbf{P} = \boldsymbol{\mu}$: starting from it, the chain stays in it. The chain is **irreducible**{{< index "irreducible chain" >}} if every state can reach every other with positive probability, and **aperiodic**{{< index "aperiodic chain" >}} if, for every state, the greatest common divisor of the lengths of the paths returning to it is $1$ (a self-loop suffices).

{{< theorem note="Ergodic Theorem for Finite Chains" label="thm:toolkit-ergodic" >}}
Let $\mathbf{P}$ be the transition matrix of an irreducible chain on a finite set. Then (i) there is a unique stationary distribution $\boldsymbol{\mu}$, and $\mu(s) > 0$ for every $s$; (ii) for every function $f$ and every initial state, $\frac{1}{n}\sum_{t=0}^{n-1}f(S_t) \to \sum_s \mu(s)f(s)$ almost surely; (iii) if the chain is also aperiodic, $\Pr\{S_t = s' \mid S_0 = s\} \to \mu(s')$ for all $s, s'$, geometrically fast.
{{< /theorem >}}

We do not reprove it; see Levin and Peres for a complete treatment.{{< cite "levin2017" >}} Part (i) is linear algebra (Perron–Frobenius: $1$ is a simple eigenvalue of $\mathbf{P}$ with a positive left eigenvector). Part (ii) is the strong law of large numbers applied to the independent excursions between visits to a fixed state, with $\mu(s) = 1/\mathbb{E}[\text{return time to } s]$. Part (iii) is where aperiodicity enters: the chain $\begin{pmatrix}0 & 1\\ 1 & 0\end{pmatrix}$ has $\boldsymbol{\mu} = (\frac{1}{2}, \frac{1}{2})$ and satisfies (ii), but its distribution oscillates forever. Part (ii) is what the book needs for the average-reward setting ({{< xref "sec:ctl-average-reward" "full" >}}): it guarantees that $r(\pi)$ does not depend on the start state, and that time averages of rewards along one trajectory estimate it. A useful shortcut for computing $\boldsymbol{\mu}$ is balance across a cut: in stationarity the probability flow from a set $B$ to its complement equals the flow back. For two states with $\Pr\{1 \to 2\} = a$ and $\Pr\{2 \to 1\} = b$ this gives $\mu(1)\,a = \mu(2)\,b$.

{{< marginnote >}}A two-state chain with $\Pr\{1 \to 2\} = a$ and $\Pr\{2 \to 1\} = b$.{{< /marginnote >}}

```js
const mkP = await show`{{1 - a, a}, {b, 1 - b}}`
```

$$
\mathbf{P} = \left(
\begin{array}{cc}
 1-a & a \\
 b & 1-b \\
\end{array}
\right)
$$

{{< marginnote >}}Its normalized left eigenvector for eigenvalue $1$.{{< /marginnote >}}

```js
await show`Simplify[With[{m = First[NullSpace[Transpose[${mkP}] - IdentityMatrix[2]]]}, m/Total[m]]]`
```

$$
\boldsymbol{\mu} = \left\{\frac{b}{a+b},\frac{a}{a+b}\right\}
$$

### The Neumann Series and Expected Visits {#sec:toolkit-neumann}

{{< proposition note="Neumann Series" label="prop:toolkit-neumann" >}}
If $\mathbf{A}$ is a square matrix with $\lVert\mathbf{A}^m\rVert < 1$ for some $m \ge 1$ and some induced norm (equivalently, spectral radius $< 1$), then $\mathbf{I} - \mathbf{A}$ is invertible and $(\mathbf{I} - \mathbf{A})^{-1} = \sum_{k=0}^\infty \mathbf{A}^k$.
{{< /proposition >}}

{{< proof >}}
Grouping the terms in blocks of $m$, $\lVert\mathbf{A}^{jm + i}\rVert \le \lVert\mathbf{A}^m\rVert^j\lVert\mathbf{A}^i\rVert$, so the series converges absolutely. The telescoping identity $(\mathbf{I} - \mathbf{A})\sum_{k=0}^{n-1}\mathbf{A}^k = \mathbf{I} - \mathbf{A}^n$ and $\mathbf{A}^n \to \mathbf{0}$ give the result in the limit.
{{< /proof >}}

Two cases cover the book. **Discounting:** for any stochastic $\mathbf{P}$ and $\gamma < 1$, $\lVert\gamma\mathbf{P}\rVert_\infty = \gamma < 1$, so $(\mathbf{I} - \gamma\mathbf{P})^{-1} = \sum_k\gamma^k\mathbf{P}^k$ has nonnegative entries and row sums $1/(1 - \gamma)$, and $\mathbf{v}_\pi = (\mathbf{I} - \gamma\mathbf{P}_\pi)^{-1}\mathbf{r}_\pi$ is the expected discounted sum of rewards term by term. **Episodes:** let $\mathbf{Q}$ be the transition matrix restricted to the non-terminal states, substochastic because rows lose the probability of terminating. If from every state termination happens within $m$ steps with probability at least $\epsilon > 0$, then every row of $\mathbf{Q}^m$ sums to at most $1 - \epsilon$, so $\lVert\mathbf{Q}^m\rVert_\infty < 1$ and the proposition applies even with $\gamma = 1$. The entry $(\mathbf{Q}^k)_{ss'}$ is the probability of being in $s'$ at time $k$, not yet terminated, having started in $s$, so

$$
\boldsymbol{\eta} = \mathbf{h}(\mathbf{I} - \mathbf{Q})^{-1}, \qquad \eta(s') = \mathbb{E}\bigl[\text{number of visits to } s'\bigr], \label{eq:toolkit-visits}
$$

for a start distribution $\mathbf{h}$ (row vector); summing over $s'$ gives the expected episode length, $\sum_{s'}\eta(s') = \mathbb{E}[T]$. Equivalently $\boldsymbol{\eta} = \mathbf{h} + \boldsymbol{\eta}\mathbf{Q}$, the "expected visits" equation from which the book defines the on-policy distribution $\mu(s) = \eta(s)/\sum_{s'}\eta(s')$ of episodic tasks ({{< xref "ch:vfa" "full" >}}). The matrix $(\mathbf{I} - \mathbf{Q})^{-1}$ is the *fundamental matrix* of the absorbing chain. With discounting, $\mathbf{h}(\mathbf{I} - \gamma\mathbf{Q})^{-1}$ gives the discounted visit counts used in the policy gradient theorem.

{{< marginnote >}}$\sum_{k \ge 0}(\gamma\mathbf{P})^k$ summed in closed form, minus $(\mathbf{I} - \gamma\mathbf{P})^{-1}$.{{< /marginnote >}}

```js
await show`Assuming[0 < \[Gamma] < 1 && 0 < a < 1 && 0 < b < 1, Simplify[Sum[MatrixPower[\[Gamma] ${mkP}, k], {k, 0, Infinity}] - Inverse[IdentityMatrix[2] - \[Gamma] ${mkP}]]]`
```

$$
\sum_{k=0}^\infty(\gamma\mathbf{P})^k - (\mathbf{I} - \gamma\mathbf{P})^{-1} = \left(
\begin{array}{cc}
 0 & 0 \\
 0 & 0 \\
\end{array}
\right)
$$

The random walk of {{< xref "ch:td" "full" >}} (five non-terminal states, start in the center, left or right with probability $\frac{1}{2}$) is a clean example of {{< eqref "eq:toolkit-visits" >}}.

{{< marginnote >}}The transitions among the five non-terminal states; the end rows lose probability $\frac12$ to termination.{{< /marginnote >}}

```js
const rwQ = await show`Normal[SparseArray[{Band[{1, 2}] -> 1/2, Band[{2, 1}] -> 1/2}, {5, 5}]]`
```

$$
\mathbf{Q} = \left(
\begin{array}{ccccc}
 0 & \frac{1}{2} & 0 & 0 & 0 \\
 \frac{1}{2} & 0 & \frac{1}{2} & 0 & 0 \\
 0 & \frac{1}{2} & 0 & \frac{1}{2} & 0 \\
 0 & 0 & \frac{1}{2} & 0 & \frac{1}{2} \\
 0 & 0 & 0 & \frac{1}{2} & 0 \\
\end{array}
\right)
$$

{{< marginnote >}}Expected visits $\mathbf{e}_3^\top(\mathbf{I} - \mathbf{Q})^{-1}$ for the walk started in the center.{{< /marginnote >}}

```js
const rwEta = await show`UnitVector[5, 3] . Inverse[IdentityMatrix[5] - ${rwQ}]`
```

$$
\boldsymbol{\eta} = \{1,2,3,2,1\}
$$

The episode lasts $1 + 2 + 3 + 2 + 1 = 9$ steps on average, and the on-policy distribution is $\boldsymbol{\eta}/9$: the center state receives a third of the visits, which is the weighting under which $\overline{\mathrm{VE}}$ is measured for this task.

## Stochastic Approximation {#sec:toolkit-sa}

Almost every learning rule in the book has the form

$$
\mathbf{x}_{n+1} = \mathbf{x}_n + \alpha_n\bigl(h(\mathbf{x}_n) + \mathbf{M}_{n+1}\bigr), \label{eq:toolkit-sa}
$$

where $h(\mathbf{x})$ is the *expected* update direction and $\mathbf{M}_{n+1}$ is zero-mean noise from sampling. The sample average is the simplest instance: with $h(x) = \mathbb{E}[R] - x$ and $\alpha_n = 1/n$, $Q_{n+1} = Q_n + \frac{1}{n}(R_n - Q_n)$ ({{< xref "ch:bandits" "full" >}}). TD(0) is another, with $h(\mathbf{w}) = \mathbf{b} - \mathbf{A}\mathbf{w}$ ({{< xref "ch:vfa" "full" >}}), and so are Q-learning, REINFORCE and the actor–critics. The question is when $\mathbf{x}_n$ converges to a zero of $h$ despite the noise. Robbins and Monro answered it in 1951 for root finding in one dimension;{{< cite "robbins1951" >}} the following version, with a Lyapunov-function proof, is the one used most often in reinforcement learning.

{{< theorem note="Robbins–Monro Conditions" label="thm:toolkit-robbins-monro" >}}
Let $\mathcal{F}_n$ be the history up to step $n$ and consider {{< eqref "eq:toolkit-sa" >}} under the following assumptions.

1. **Step sizes:** $\alpha_n \ge 0$ is determined by $\mathcal{F}_n$, and almost surely
   $$
   \sum_{n=1}^\infty \alpha_n = \infty, \qquad \sum_{n=1}^\infty \alpha_n^2 < \infty. \label{eq:toolkit-rm}
   $$
2. **Noise:** $\mathbb{E}[\mathbf{M}_{n+1} \mid \mathcal{F}_n] = \mathbf{0}$ and $\mathbb{E}[\lVert\mathbf{M}_{n+1}\rVert^2 \mid \mathcal{F}_n] \le K(1 + \lVert\mathbf{x}_n\rVert^2)$.
3. **Drift:** $\lVert h(\mathbf{x})\rVert^2 \le K(1 + \lVert\mathbf{x}\rVert^2)$, and there is $\mathbf{x}^*$ such that $(\mathbf{x} - \mathbf{x}^*)^\top h(\mathbf{x}) < 0$ for $\mathbf{x} \ne \mathbf{x}^*$, uniformly on every set $\{\varepsilon \le \lVert\mathbf{x} - \mathbf{x}^*\rVert \le 1/\varepsilon\}$.

Then $\mathbf{x}_n \to \mathbf{x}^*$ almost surely.
{{< /theorem >}}

{{< proof >}}
*Sketch.* Let $V_n = \lVert\mathbf{x}_n - \mathbf{x}^*\rVert^2$. Expanding the square and using assumption 2 to remove the cross term with $\mathbf{M}_{n+1}$,

$$
\begin{aligned}
\mathbb{E}[V_{n+1} \mid \mathcal{F}_n] &= V_n + 2\alpha_n(\mathbf{x}_n - \mathbf{x}^*)^\top h(\mathbf{x}_n) \\
&\quad + \alpha_n^2\,\mathbb{E}\bigl[\lVert h(\mathbf{x}_n) + \mathbf{M}_{n+1}\rVert^2 \mid \mathcal{F}_n\bigr] \\
&\le (1 + C\alpha_n^2)V_n + C\alpha_n^2 - 2\alpha_n D_n,
\end{aligned}
$$

where $D_n = -(\mathbf{x}_n - \mathbf{x}^*)^\top h(\mathbf{x}_n) \ge 0$ and the growth bounds were used with $1 + \lVert\mathbf{x}\rVert^2 \le C'(1 + V)$. The Robbins–Siegmund theorem on almost supermartingales{{< cite "robbins1971" >}} applies because $\sum\alpha_n^2 < \infty$: $V_n$ converges almost surely to a finite limit $V_\infty$ and $\sum_n \alpha_n D_n < \infty$. If $V_\infty > 0$, then eventually $\mathbf{x}_n$ stays in a shell $\{\varepsilon \le \lVert\mathbf{x} - \mathbf{x}^*\rVert \le 1/\varepsilon\}$ where $D_n \ge c > 0$ by assumption 3, and $\sum\alpha_n D_n \ge c\sum\alpha_n = \infty$, a contradiction. Hence $V_\infty = 0$.
{{< /proof >}}

The two conditions {{< eqref "eq:toolkit-rm" >}} have transparent roles. $\sum\alpha_n = \infty$ lets the iterates travel any distance, so the initial condition is eventually forgotten; $\sum\alpha_n^2 < \infty$ makes the total noise injected, whose variance is of order $\sum\alpha_n^2$, finite, so it averages out. Steps $\alpha_n = 1/n^p$ satisfy both exactly when $\frac{1}{2} < p \le 1$. A constant step size violates the second condition: the iterates then do not converge but keep fluctuating in a neighborhood of size $O(\sqrt{\alpha})$ around $\mathbf{x}^*$, which is precisely what one wants when tracking a nonstationary target.

{{< marginnote >}}The harmonic series diverges (its convergence test is false), $\sum 1/n^2 = \pi^2/6$, and the conditions for $\alpha_n = n^{-p}$: $\sum n^{-p} < \infty$ iff $p > 1$, $\sum n^{-2p} < \infty$ iff $p > \frac{1}{2}$.{{< /marginnote >}}

```js
await show`{SumConvergence[1/n, n], Sum[1/n^2, {n, 1, Infinity}], SumConvergence[1/n^p, n, Assumptions -> Element[p, Reals]], SumConvergence[1/n^(2 p), n, Assumptions -> Element[p, Reals]]}`
```

$$
\begin{aligned}
&\Bigl(\textstyle\sum \frac{1}{n} < \infty,\ \sum \frac{1}{n^2},\ \sum n^{-p} < \infty \Leftrightarrow,\ \sum n^{-2p} < \infty \Leftrightarrow\Bigr) \\
&= \left\{\text{False},\frac{\pi ^2}{6},p>1,2 p>1\right\}
\end{aligned}
$$

{{< marginnote >}}The incremental rule $Q \leftarrow Q + (R_n - Q)/n$, folded over four symbolic rewards: the result is the sample mean, whatever $Q_1$ was.{{< /marginnote >}}

```js
await show`Simplify[First[Fold[{#1[[1]] + (#2 - #1[[1]])/#1[[2]], #1[[2]] + 1} &, {Subscript[Q, 1], 1}, Table[Subscript[R, i], {i, 4}]]]]`
```

$$
Q_5 = \frac{1}{4} \left(R_1+R_2+R_3+R_4\right)
$$

**The ODE method.** The theorem asks for a global Lyapunov function, which is often unavailable. The more general and more useful view, developed by Kushner, Ljung and others{{< cite "kushner2003" >}} and given a clean form by Borkar and Meyn,{{< cite "borkar2000" >}} is that with small steps the noise averages out and the iterates follow the trajectories of the **ordinary differential equation**{{< index "ODE method" >}}

$$
\dot{\mathbf{x}}(\tau) = h(\mathbf{x}(\tau)), \label{eq:toolkit-ode}
$$

with $\alpha_n$ as the time increment. Informally: if the iterates remain bounded and the ODE has a globally asymptotically stable equilibrium $\mathbf{x}^*$, then $\mathbf{x}_n \to \mathbf{x}^*$ almost surely under the step-size conditions {{< eqref "eq:toolkit-rm" >}}. Borkar and Meyn’s contribution is a test for boundedness: it suffices that the *scaled* ODE $\dot{\mathbf{x}} = h_\infty(\mathbf{x})$, with $h_\infty(\mathbf{x}) = \lim_{c \to \infty}h(c\mathbf{x})/c$, has the origin as globally asymptotically stable equilibrium. For linear TD(0), $h(\mathbf{w}) = \mathbf{b} - \mathbf{A}\mathbf{w}$, so $h_\infty(\mathbf{w}) = -\mathbf{A}\mathbf{w}$, and everything reduces to the stability of $-\mathbf{A}$: on-policy, $\mathbf{A}$ is positive definite and TD converges to the TD fixed point {{< eqref "eq:vfa-td-fixed-point" >}}; off-policy it may not be, which is the deadly triad of {{< xref "ch:offpolicy-approx" "full" >}}. Two learning processes running at different speeds, such as a critic and an actor, are handled by *two-timescale* versions in which the slow iterate sees the fast one at its equilibrium.{{< sidenote >}}A thorough reference for the classical theory, including the convergence of TD and Q-learning, is Bertsekas and Tsitsiklis (1996); the ODE method is developed in full by Kushner and Yin (2003).{{< /sidenote >}}{{< cite "bertsekas1996" >}}

## Importance Sampling {#sec:toolkit-is}

To estimate an expectation under a *target* distribution $\pi$ from samples drawn from a *behavior* distribution $b$, reweight by the likelihood ratio $\rho(x) = \pi(x)/b(x)$. If $b(x) > 0$ wherever $\pi(x)f(x) \ne 0$ (**coverage**{{< index "coverage" >}}),

$$
\begin{aligned}
\mathbb{E}_b[\rho(X)f(X)] &= \sum_x b(x)\frac{\pi(x)}{b(x)}f(x) = \mathbb{E}_\pi[f(X)], \\
\mathbb{E}_b[\rho(X)] &= 1, \\
\operatorname{Var}_b[\rho f] &= \mathbb{E}_\pi[\rho f^2] - \bigl(\mathbb{E}_\pi f\bigr)^2.
\end{aligned} \label{eq:toolkit-is}
$$

The estimator is unbiased, but the second moment $\mathbb{E}_\pi[\rho f^2]$ involves $\rho = \pi/b$ and is large, possibly infinite, when $b$ puts little mass where $\pi$ puts much. For trajectories, the probability of $A_t, S_{t+1}, \dots, S_T$ under a policy is a product of policy and dynamics factors; the dynamics factors are the same under $\pi$ and $b$ and cancel, leaving the ratio $\rho_{t:T-1} = \prod_k \pi(A_k \mid S_k)/b(A_k \mid S_k)$ of {{< eqref "eq:mc-is-ratio" >}}, computable without a model. Its variance grows exponentially with the horizon in general, which is the motivation for weighted importance sampling (biased, consistent, of bounded variance) and for the per-decision and control-variate methods of {{< xref "ch:offpolicy-approx" "full" >}}.

{{< marginnote >}}Two outcomes: the target distribution,{{< /marginnote >}}

```js
const isPi = await show`{\[Pi], 1 - \[Pi]}`
```

$$
\boldsymbol\pi = \{\pi ,1-\pi \}
$$

{{< marginnote >}}the behavior distribution,{{< /marginnote >}}

```js
const isB = await show`{\[Beta], 1 - \[Beta]}`
```

$$
\mathbf{b} = \{\beta ,1-\beta \}
$$

{{< marginnote >}}and the values of $f$.{{< /marginnote >}}

```js
const isF = await show`{Subscript[f, 1], Subscript[f, 2]}`
```

$$
\mathbf{f} = \left\{f_1,f_2\right\}
$$

{{< marginnote >}}$\mathbb{E}_b[\rho f] - \mathbb{E}_\pi[f]$, $\mathbb{E}_b[\rho]$, and $\mathbb{E}_b[(\rho f)^2] - \mathbb{E}_\pi[f^2]$, the excess second moment.{{< /marginnote >}}

```js
await show`Simplify[{${isB} . (${isPi}/${isB} ${isF}) - ${isPi} . ${isF}, ${isB} . (${isPi}/${isB}), ${isB} . (${isPi}/${isB} ${isF})^2 - ${isPi} . ${isF}^2}]`
```

$$
\begin{aligned}
&\Bigl(\mathbb{E}_b[\rho f] - \mathbb{E}_\pi[f],\ \mathbb{E}_b[\rho],\ \mathbb{E}_b[(\rho f)^2] - \mathbb{E}_\pi[f^2]\Bigr) \\
&= \left\{0,1,\frac{(\pi -\beta ) \left(\pi  (-1+\beta ) f_1^2-(-1+\pi ) \beta  f_2^2\right)}{(-1+\beta ) \beta }\right\}
\end{aligned}
$$

The excess second moment vanishes when $b = \pi$ and blows up as $\beta \to 0$ or $\beta \to 1$ whenever the corresponding outcome matters under $\pi$.

## The Log-Derivative Trick {#sec:toolkit-score}

For a family of distributions $p_{\boldsymbol{\theta}}$ and a function $f$ that does not depend on $\boldsymbol{\theta}$,

$$
\begin{aligned}
\nabla_{\boldsymbol{\theta}}\,\mathbb{E}_{X \sim p_{\boldsymbol{\theta}}}[f(X)] &= \sum_x f(x)\nabla p_{\boldsymbol{\theta}}(x) = \sum_x p_{\boldsymbol{\theta}}(x)\,f(x)\,\nabla\ln p_{\boldsymbol{\theta}}(x) \\
&= \mathbb{E}_{X \sim p_{\boldsymbol{\theta}}}\bigl[f(X)\,\nabla\ln p_{\boldsymbol{\theta}}(X)\bigr],
\end{aligned} \label{eq:toolkit-score}
$$

using $\nabla p = p\,\nabla\ln p$ wherever $p > 0$ (for densities, under the usual conditions for differentiating under the integral). The vector $\nabla\ln p_{\boldsymbol{\theta}}(X)$ is the **score**{{< index "score function" >}}; taking $f \equiv 1$ shows that it has mean zero, so any constant can be subtracted from $f$ without bias (the baseline of {{< xref "prop:pg-baseline" "full" >}}). Its covariance is the **Fisher information**{{< index "Fisher information" >}} $\mathbf{F}(\boldsymbol{\theta}) = \mathbb{E}[\nabla\ln p\,\nabla\ln p^\top] = -\mathbb{E}[\nabla^2\ln p]$. The estimator $f(X)\nabla\ln p_{\boldsymbol{\theta}}(X)$ needs only samples of $X$ and the ability to differentiate $\ln p_{\boldsymbol{\theta}}$, not $f$: this is why it works with unknown environments. Applied to a trajectory, whose probability is $\prod_t \pi(A_t \mid S_t, \boldsymbol{\theta})\,p(S_{t+1}, R_{t+1} \mid S_t, A_t)$, the logarithm turns the product into a sum and the dynamics, independent of $\boldsymbol{\theta}$, drop out of the gradient: $\nabla\ln\Pr\{\text{trajectory}\} = \sum_t\nabla\ln\pi(A_t \mid S_t, \boldsymbol{\theta})$. That is REINFORCE ({{< xref "alg:pg-reinforce" "full" >}}). When $X$ can instead be written as a differentiable function $X = g_{\boldsymbol{\theta}}(\xi)$ of parameter-free noise $\xi$, and $f$ is differentiable, the *reparameterization* (pathwise) estimator $\mathbb{E}[\nabla_{\boldsymbol{\theta}}f(g_{\boldsymbol{\theta}}(\xi))]$ is an alternative, usually of much lower variance; deterministic policy gradients and soft actor–critic rely on it.

{{< marginnote >}}For $X \sim \mathcal{N}(\mu, \sigma^2)$: $\partial_\mu\mathbb{E}[X^2]$, its score-function form $\mathbb{E}[X^2\,\partial_\mu\ln p]$, and the Fisher information computed as $\mathbb{E}[(\partial_\mu\ln p)^2]$ and as $-\mathbb{E}[\partial_\mu^2\ln p]$.{{< /marginnote >}}

```js
await show`Assuming[\[Sigma] > 0, Simplify[With[{d = NormalDistribution[\[Mu], \[Sigma]]}, {D[Expectation[x^2, x \[Distributed] d], \[Mu]], Expectation[x^2 D[Log[PDF[d, x]], \[Mu]], x \[Distributed] d], Expectation[D[Log[PDF[d, x]], \[Mu]]^2, x \[Distributed] d], -Expectation[D[Log[PDF[d, x]], {\[Mu], 2}], x \[Distributed] d]}]]]`
```

$$
\Bigl(\partial_\mu\mathbb{E}[X^2],\ \mathbb{E}[X^2\,\partial_\mu\ln p],\ \mathbb{E}[(\partial_\mu\ln p)^2],\ -\mathbb{E}[\partial^2_\mu\ln p]\Bigr) = \left\{2 \mu ,2 \mu ,\frac{1}{\sigma ^2},\frac{1}{\sigma ^2}\right\}
$$

## The Sherman–Morrison Formula {#sec:toolkit-sherman}

{{< lemma note="Sherman–Morrison" label="lem:toolkit-sherman" >}}
Let $\mathbf{A}$ be invertible and $\mathbf{u}, \mathbf{v}$ vectors with $1 + \mathbf{v}^\top\mathbf{A}^{-1}\mathbf{u} \ne 0$. Then{{< cite "sherman1950" >}}

$$
\begin{aligned}
\bigl(\mathbf{A} + \mathbf{u}\mathbf{v}^\top\bigr)^{-1} &= \mathbf{A}^{-1} - \frac{\mathbf{A}^{-1}\mathbf{u}\,\mathbf{v}^\top\mathbf{A}^{-1}}{1 + \mathbf{v}^\top\mathbf{A}^{-1}\mathbf{u}}, \\
\det\bigl(\mathbf{A} + \mathbf{u}\mathbf{v}^\top\bigr) &= \det\mathbf{A}\,\bigl(1 + \mathbf{v}^\top\mathbf{A}^{-1}\mathbf{u}\bigr).
\end{aligned} \label{eq:toolkit-sherman}
$$
{{< /lemma >}}

{{< proof >}}
Multiply $\mathbf{A} + \mathbf{u}\mathbf{v}^\top$ by the right-hand side and write $c = \mathbf{v}^\top\mathbf{A}^{-1}\mathbf{u}$, a scalar:

$$
\mathbf{I} + \mathbf{u}\mathbf{v}^\top\mathbf{A}^{-1} - \frac{\mathbf{u}\mathbf{v}^\top\mathbf{A}^{-1} + c\,\mathbf{u}\mathbf{v}^\top\mathbf{A}^{-1}}{1 + c}
= \mathbf{I} + \mathbf{u}\mathbf{v}^\top\mathbf{A}^{-1} - \mathbf{u}\mathbf{v}^\top\mathbf{A}^{-1} = \mathbf{I}.
$$

For the determinant, $\det(\mathbf{A} + \mathbf{u}\mathbf{v}^\top) = \det\mathbf{A}\,\det(\mathbf{I} + \mathbf{A}^{-1}\mathbf{u}\mathbf{v}^\top)$, and $\mathbf{I} + \mathbf{a}\mathbf{v}^\top$ has eigenvalue $1 + \mathbf{v}^\top\mathbf{a}$ on $\mathbf{a}$ and $1$ on the hyperplane $\mathbf{v}^\perp$.
{{< /proof >}}

A rank-one change to a matrix costs a rank-one change to its inverse: $O(d^2)$ operations instead of $O(d^3)$. Least-squares TD ({{< xref "ch:vfa" "full" >}}) accumulates $\widehat{\mathbf{A}}_t = \widehat{\mathbf{A}}_{t-1} + \mathbf{x}_t(\mathbf{x}_t - \gamma\mathbf{x}_{t+1})^\top$, a rank-one update with $\mathbf{u} = \mathbf{x}_t$ and $\mathbf{v} = \mathbf{x}_t - \gamma\mathbf{x}_{t+1}$, so its inverse can be maintained incrementally; the same device gives recursive least squares.

{{< marginnote >}}A generic $2 \times 2$ matrix,{{< /marginnote >}}

```js
const smA = await show`{{Subscript[a, 1, 1], Subscript[a, 1, 2]}, {Subscript[a, 2, 1], Subscript[a, 2, 2]}}`
```

$$
\mathbf{A} = \left(
\begin{array}{cc}
 a_{1,1} & a_{1,2} \\
 a_{2,1} & a_{2,2} \\
\end{array}
\right)
$$

{{< marginnote >}}a symbolic vector $\mathbf{u}$,{{< /marginnote >}}

```js
const smU = await show`{Subscript[u, 1], Subscript[u, 2]}`
```

$$
\mathbf{u} = \left\{u_1,u_2\right\}
$$

{{< marginnote >}}and another, $\mathbf{v}$.{{< /marginnote >}}

```js
const smV = await show`{Subscript[v, 1], Subscript[v, 2]}`
```

$$
\mathbf{v} = \left\{v_1,v_2\right\}
$$

{{< marginnote >}}Both identities of the lemma: the differences simplify to zero.{{< /marginnote >}}

```js
await show`Simplify[{Inverse[${smA} + Outer[Times, ${smU}, ${smV}]] - (Inverse[${smA}] - Inverse[${smA}] . Outer[Times, ${smU}, ${smV}] . Inverse[${smA}]/(1 + ${smV} . Inverse[${smA}] . ${smU})), Det[${smA} + Outer[Times, ${smU}, ${smV}]] - Det[${smA}] (1 + ${smV} . Inverse[${smA}] . ${smU})}]`
```

$$
\Bigl((\mathbf{A}+\mathbf{u}\mathbf{v}^\top)^{-1} - \text{RHS},\ \det(\mathbf{A}+\mathbf{u}\mathbf{v}^\top) - \text{RHS}\Bigr) = \left\{\left(
\begin{array}{cc}
 0 & 0 \\
 0 & 0 \\
\end{array}
\right),0\right\}
$$
