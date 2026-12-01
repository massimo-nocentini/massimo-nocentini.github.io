---
title: "Markov Chains"
linkTitle: "Markov Chains"
weight: 30
label: "ch:mc"
---

{{< newthought "A Markov decision process with its policy fixed" />}} is a Markov chain, so the long-run behavior of a policy is a question about chains: which states it keeps visiting, how often, and how fast the distribution of the state settles. This chapter answers these questions for finite chains and indicates what changes on countable ones.{{< cite "mannor2025,levin2017" >}} We take a more direct route than usual to the main theorem: a single contraction inequality, due to Dobrushin, gives existence and uniqueness of the stationary distribution and geometric convergence to it, in the same way as the Banach fixed-point theorem will later give the solution of the Bellman equations ({{< xref "ch:disc" "full" >}}).

## Transition Matrices {#sec:mc-basics}

A **Markov chain**{{< index "Markov chain" >}} $(X_t)_{t \ge 0}$ on a finite or countable set $\mathcal{X}$ is a process whose next state depends on the past only through the present,

$$
\Pr(X_{t+1} = j \mid X_t = i, X_{t-1}, \dots, X_0) = \Pr(X_{t+1} = j \mid X_t = i).
$$

We consider **time-homogeneous** chains, where this probability $p_{ij}$ does not depend on $t$. The **transition matrix** $\mathbf{P} = (p_{ij})$ is **row-stochastic**: its entries are nonnegative and each row sums to $1$. With the initial distribution $p_0$, written as a row vector,

$$
\Pr(X_0 = i_0, X_1 = i_1, \dots, X_t = i_t) = p_0(i_0)\,p_{i_0 i_1}\cdots p_{i_{t-1}i_t}, \qquad
p_t = p_0\mathbf{P}^t, \label{eq:mc-chapman}
$$

and the $m$-step transition probabilities $p^{(m)}_{ij} = \Pr(X_m = j \mid X_0 = i)$ are the entries of $\mathbf{P}^m$. Distributions are row vectors and evolve by multiplication on the right; functions of the state are column vectors and evolve by multiplication on the left, $\mathbb{E}[f(X_{t+1}) \mid X_t = i] = (\mathbf{P}f)(i)$.

### In Wolfram Language {#sec:mc-wl-two-state}

The general two-state chain has two parameters, the probabilities $a$ and $b$ of leaving states $1$ and $2$, and everything about it can be computed in closed form.

{{< marginnote >}}The two-state transition matrix.{{< /marginnote >}}

```js
const mcP = await show`{{1 - a, a}, {b, 1 - b}}`
```

$$
\mathbf{P} =
\left(
\begin{array}{cc}
 1-a & a \\
 b & 1-b \\
\end{array}
\right)
$$

{{< marginnote >}}Its $t$-th power, for $a + b > 0$: when $0 < a + b < 2$ the chain forgets its initial state at the geometric rate $\lvert 1 - a - b\rvert^t$, where $1 - a - b$ is the second eigenvalue of $\mathbf{P}$.{{< /marginnote >}}

```js
const mcPt = await show`Simplify[MatrixPower[${mcP}, t]]`
```

$$
\mathbf{P}^t =
\left(
\begin{array}{cc}
 \frac{a (1-a-b)^t+b}{a+b} & \frac{a-a (1-a-b)^t}{a+b} \\
 \frac{b-(1-a-b)^t b}{a+b} & \frac{a+(1-a-b)^t b}{a+b} \\
\end{array}
\right)
$$

{{< marginnote >}}For $a + b > 0$, the unique stationary distribution $\mu$, the normalized solution of $\mu\mathbf{P} = \mu$: each state is weighted by the probability of entering it.{{< /marginnote >}}

```js
const mcMu = await show`With[{v = First[NullSpace[Transpose[${mcP}] - IdentityMatrix[2]]]}, Simplify[v/Total[v]]]`
```

$$
\mu =
\left\{\frac{b}{a+b},\frac{a}{a+b}\right\}
$$

{{< marginnote >}}The total-variation distance $\tfrac12\lVert e_1\mathbf{P}^t - \mu\rVert_1$ (defined in {{< xref "sec:mc-stationary" "full" >}}) from the stationary distribution, starting in state $1$, $e_1 = (1, 0)$, for $0 < a, b < 1$.{{< /marginnote >}}

```js
await show`Simplify[Total[Abs[First[${mcPt}] - ${mcMu}]]/2, 0 < a < 1 && 0 < b < 1 && t > 0]`
```

$$
\lVert e_1\mathbf{P}^t - \mu\rVert_{\mathrm{TV}} =
\frac{a | 1-a-b| ^t}{a+b}
$$

{{< marginnote >}}The source's example, $a = 3/5$, $b = 1/5$, from $p_0 = (\tfrac12, \tfrac12)$: the distributions $p_1$, $p_2$ and their limit $(\tfrac14, \tfrac34)$.{{< /marginnote >}}

```js
await show`With[{P = ${mcP} /. {a -> 3/5, b -> 1/5}}, {{1/2, 1/2} . P, {1/2, 1/2} . MatrixPower[P, 2], ${mcMu} /. {a -> 3/5, b -> 1/5}}]`
```

$$
\begin{pmatrix} p_1 \\ p_2 \\ \mu \end{pmatrix} =
\left(
\begin{array}{cc}
 \frac{3}{10} & \frac{7}{10} \\
 \frac{13}{50} & \frac{37}{50} \\
 \frac{1}{4} & \frac{3}{4} \\
\end{array}
\right)
$$

## Classification of States {#sec:mc-classes}

State $j$ is **accessible**{{< index "accessible state" >}} from $i$, written $i \to j$, if $p^{(m)}_{ij} > 0$ for some $m \ge 0$ (with $\mathbf{P}^0 = \mathbf{I}$, so $i \to i$); equivalently, in the graph with an edge $(i, j)$ whenever $p_{ij} > 0$, there is a path from $i$ to $j$. Accessibility is transitive, since $p^{(m_1 + m_2)}_{ik} \ge p^{(m_1)}_{ij}\,p^{(m_2)}_{jk}$. States **communicate** if $i \to j$ and $j \to i$; a maximal set of communicating states is a **class**, a strongly connected component of the graph, and the chain is **irreducible**{{< index "irreducible chain" >}} if it has a single class.

The **period**{{< index "period" >}} of state $i$ is $d_i = \gcd\{m \ge 1 : p^{(m)}_{ii} > 0\}$ (undefined if no return is possible); $i$ is **aperiodic** if $d_i = 1$, and a chain is aperiodic if all its states are.

{{< proposition note="Period Is a Class Property" label="prop:mc-period" >}}
Communicating states have the same period.
{{< /proposition >}}

{{< proof >}}
If $i = j$ there is nothing to prove; otherwise let $i \leftrightarrow j$, with paths $i \to j$ of length $m_1 \ge 1$ and $j \to i$ of length $m_2 \ge 1$. Then $i$ returns to itself in $m_1 + m_2$ steps, so $d_i$ divides $m_1 + m_2$. For any $m$ with $p^{(m)}_{jj} > 0$, $i$ also returns in $m_1 + m + m_2$ steps, so $d_i$ divides $m$. Hence $d_i$ divides every return time of $j$, so $d_i \mid d_j$; by symmetry $d_j \mid d_i$.
{{< /proof >}}

Aperiodicity has a useful consequence. For an aperiodic state $i$ the set $\{m \ge 1 : p^{(m)}_{ii} > 0\}$ is closed under addition and has greatest common divisor $1$, so by an elementary number-theoretic lemma it contains every integer beyond some $m_0$. If the chain is also irreducible and finite, adding paths between states shows that $\mathbf{P}$ is **primitive**{{< index "primitive matrix" >}}: some power $\mathbf{P}^m$ has *all* entries positive. Wielandt stated the bound $m = (n - 1)^2 + 1$ for $n$ states and gave the extremal matrix that shows it is tight.{{< cite "wielandt1950" >}}

### Recurrence and Transience {#sec:mc-recurrence}

We write $\Pr_i$ and $\mathbb{E}_i$ for probabilities and expectations of the chain started at $X_0 = i$. State $i$ is **recurrent**{{< index "recurrent state" >}} if the chain started at $i$ returns to $i$ with probability $1$, and **transient** otherwise. Let $T_i = \inf\{t \ge 1 : X_t = i\}$ be the **return time**, and $N_i = \sum_{t \ge 1}\mathbb{1}[X_t = i]$ the number of returns.

{{< proposition note="Counting Returns" label="prop:mc-returns" >}}
Let $q_i = \Pr_i(T_i < \infty)$. Then $\mathbb{E}_i[N_i] = \sum_{m \ge 1} p^{(m)}_{ii} = q_i/(1 - q_i)$ (infinite if $q_i = 1$). Hence $i$ is transient if and only if $\sum_m p^{(m)}_{ii} < \infty$.
{{< /proposition >}}

{{< proof >}}
The first equality is monotone convergence applied to the nonnegative series. By the Markov property at the successive return times (the strong Markov property), each return is followed by another with probability $q_i$, independently of the past, so $\Pr_i(N_i \ge k) = q_i^k$ and $\mathbb{E}_i[N_i] = \sum_{k \ge 1}\Pr_i(N_i \ge k) = \sum_{k \ge 1} q_i^k$, which is $q_i/(1 - q_i)$ if $q_i < 1$ and infinite if $q_i = 1$.
{{< /proof >}}

Recurrence is a class property: if $i$ is recurrent and $i \leftrightarrow j$, choose $p^{(k)}_{ij} > 0$ and $p^{(k')}_{ji} > 0$; then $\sum_m p^{(k' + m + k)}_{jj} \ge p^{(k')}_{ji}\bigl(\sum_m p^{(m)}_{ii}\bigr)p^{(k)}_{ij} = \infty$. A recurrent state need not return *quickly*: it is **positive recurrent** if $\mathbb{E}_i[T_i] < \infty$ and **null recurrent** otherwise.

{{< proposition note="Finite Irreducible Chains Are Positive Recurrent" label="prop:mc-finite-positive" >}}
In a finite irreducible chain, every hitting and return time has a geometric tail, $\Pr_i(T_j > kn) \le (1 - \eta)^k$ for some $\eta > 0$, $n = \lvert\mathcal{X}\rvert$, and all $i, j$. In particular every state is positive recurrent.
{{< /proposition >}}

{{< proof >}}
For all $x, j \in \mathcal{X}$ there is a nonempty path from $x$ to $j$ of at most $n$ steps, followed with probability at least some $\eta_{x,j} > 0$; let $\eta = \min_{x,j}\eta_{x,j} > 0$. Whatever the current state, the next $n$ steps visit $j$ with probability at least $\eta$, so by the Markov property the chance of missing $j$ during $k$ consecutive blocks of $n$ steps is at most $(1 - \eta)^k$. Then $\mathbb{E}_i[T_j] \le \sum_{k \ge 0} n\Pr_i(T_j > kn) \le n/\eta$.
{{< /proof >}}

In a finite chain that is not irreducible the same argument, applied inside a closed class, shows that every recurrent state is positive recurrent.

On countable state spaces the three behaviors genuinely occur, and they are again class properties: in an irreducible chain either all states are positive recurrent, or all null recurrent, or all transient.{{< cite "levin2017" >}} Two random walks, on the integers and on the nonnegative integers, show the difference.

{{< example note="Random Walks" label="ex:mc-walks" >}}
(i) The **simple random walk** moves from $i$ to $i \pm 1$ with probability $\tfrac12$ each. It has period $2$, and $p^{(2k)}_{00} = \binom{2k}{k}4^{-k} \sim 1/\sqrt{\pi k}$, whose sum diverges: the walk is recurrent. Yet the expected return time is infinite: the walk is null recurrent.{{< cite "polya1921" >}} (ii) The **walk with resets** moves from $i \ge 0$ to $i + 1$ or back to $0$ with probability $\tfrac12$ each. It is aperiodic, $T_0$ is geometric with mean $2$, and every state is positive recurrent with $\mathbb{E}_i[T_i] = 2^{i+1}$, as Kac's formula below will show.
{{< /example >}}

### In Wolfram Language {#sec:mc-wl-walks}

Generating functions settle the simple random walk exactly. Let $U(x) = \sum_{k \ge 0} p^{(2k)}_{00}\,x^k$ and let $F(x) = \sum_{k \ge 1} f_{2k}\,x^k$, where $f_{2k}$ is the probability that the *first* return happens at time $2k$. Splitting a return at the first return gives the renewal equation $U = 1 + FU$, so $F = 1 - 1/U$.

{{< marginnote >}}$U(x)$ in closed form.{{< /marginnote >}}

```js
const walkU = await show`Sum[Binomial[2 k, k] (x/4)^k, {k, 0, Infinity}]`
```

$$
U(x) =
\frac{1}{\sqrt{1-x}}
$$

{{< marginnote >}}$F(x) = 1 - 1/U(x)$, and its first coefficients: the first-return probabilities $f_0 = 0, f_2, f_4, \dots, f_{12}$, where the $f_{2k}$ with $k \ge 1$ are Catalan numbers divided by powers of $2$.{{< /marginnote >}}

```js
await show`{1 - 1/${walkU}, CoefficientList[Series[1 - 1/${walkU}, {x, 0, 6}], x]}`
```

$$
\bigl(F(x),\ (f_{2k})_{k=0}^{6}\bigr) =
\left\{1-\sqrt{1-x},\left\{0,\frac{1}{2},\frac{1}{8},\frac{1}{16},\frac{5}{128},\frac{7}{256},\frac{21}{1024}\right\}\right\}
$$

{{< marginnote >}}$F(1) = \Pr_0(T_0 < \infty) = 1$: the walk returns for sure. The expected return time is $\sum_k 2k f_{2k} = 2F'(1^-)$, and $F'(x) \to \infty$ as $x \to 1^-$: null recurrence.{{< /marginnote >}}

```js
await show`{Limit[1 - 1/${walkU}, x -> 1, Direction -> "FromBelow"], Limit[D[1 - 1/${walkU}, x], x -> 1, Direction -> "FromBelow"]}`
```

$$
\bigl(F(1^-),\ F'(1^-)\bigr) =
\{1,\infty \}
$$

{{< marginnote >}}The local limit $p^{(2k)}_{00}\sqrt{\pi k} \to 1$.{{< /marginnote >}}

```js
await show`Limit[Binomial[2 k, k]/4^k Sqrt[Pi k], k -> Infinity]`
```

$$
\lim_{k\to\infty} p^{(2k)}_{00}\sqrt{\pi k} =
1
$$

For the walk with resets, the expected time $h_k$ to reach a fixed state $i$ from $k < i$ satisfies $h_k = 1 + \tfrac12 h_{k+1} + \tfrac12 h_0$ with $h_i = 0$, and from $i$ the chain either moves above $i$, whence it must return to $0$ first (mean time $2$) and then climb, or resets to $0$; so $\mathbb{E}_i[T_i] = 1 + \tfrac12(2 + h_0) + \tfrac12 h_0$.

{{< marginnote >}}$\mathbb{E}_i[T_i]$ for $i = 0, \dots, 7$ by solving the first-step equations exactly: $2^{i+1}$. The source's upper bound $2 + 2^{i+1}$ exceeds the exact value by the constant $2$.{{< /marginnote >}}

```js
await show`Table[With[{sol = First[Solve[Table[h[k] == 1 + h[k + 1]/2 + h[0]/2, {k, 0, i - 1}] /. h[i] -> 0, Table[h[k], {k, 0, i - 1}]]]}, 2 + (h[0] /. sol /. h[0] -> 0)], {i, 0, 7}]`
```

$$
\bigl(\mathbb{E}_i[T_i]\bigr)_{i=0}^{7} =
\{2,4,8,16,32,64,128,256\}
$$

## The Stationary Distribution {#sec:mc-stationary}

A probability row vector $\mu$ is a **stationary**{{< index "stationary distribution" >}} (or invariant) distribution if $\mu\mathbf{P} = \mu$, that is, $\mu_j = \sum_i \mu_i p_{ij}$ for all $j$. If $X_0 \sim \mu$ then $X_t \sim \mu$ for every $t$, and the chain is a stationary process. The central result is that an irreducible aperiodic finite chain has exactly one stationary distribution and converges to it from any start, geometrically fast. The proof rests on one inequality. Measure distributions in **total variation**,

$$
\lVert \nu - \nu' \rVert_{\mathrm{TV}} = \max_{B \subseteq \mathcal{X}} \lvert \nu(B) - \nu'(B) \rvert = \tfrac12\sum_x \lvert \nu(x) - \nu'(x) \rvert,
$$

and define the **Dobrushin coefficient**{{< index "Dobrushin coefficient" >}} of a stochastic matrix $\mathbf{A}$ as the largest distance between two of its rows,

$$
\delta(\mathbf{A}) = \max_{i, k}\, \lVert \mathbf{A}_{i\cdot} - \mathbf{A}_{k\cdot} \rVert_{\mathrm{TV}} = 1 - \min_{i,k}\sum_j \min(a_{ij}, a_{kj}) \in [0, 1].
$$

{{< lemma note="Dobrushin's Contraction" label="lem:mc-dobrushin" >}}
For any distributions $\nu, \nu'$ and $n \times n$ stochastic matrices $\mathbf{A}, \mathbf{B}$:
$\lVert \nu\mathbf{A} - \nu'\mathbf{A} \rVert_{\mathrm{TV}} \le \delta(\mathbf{A})\,\lVert \nu - \nu' \rVert_{\mathrm{TV}}$ and $\delta(\mathbf{A}\mathbf{B}) \le \delta(\mathbf{A})\,\delta(\mathbf{B})$. If every entry of $\mathbf{A}$ is at least $\varepsilon$, then $\delta(\mathbf{A}) \le 1 - n\varepsilon$.
{{< /lemma >}}

{{< proof >}}
Let $v = \nu - \nu'$ and $s = \lVert v \rVert_{\mathrm{TV}}$; if $s = 0$ there is nothing to prove. Since $v$ sums to zero, $v = s(\alpha - \beta)$ with $\alpha = v^+/s$ and $\beta = v^-/s$ probability vectors. Then $v\mathbf{A} = s\sum_{i,k}\alpha_i\beta_k(\mathbf{A}_{i\cdot} - \mathbf{A}_{k\cdot})$, and the triangle inequality gives $\lVert v\mathbf{A} \rVert_{\mathrm{TV}} \le s\sum_{i,k}\alpha_i\beta_k\,\delta(\mathbf{A}) = s\,\delta(\mathbf{A})$. Applying this to two rows of $\mathbf{A}\mathbf{B}$, which are $\mathbf{A}_{i\cdot}\mathbf{B}$ and $\mathbf{A}_{k\cdot}\mathbf{B}$, gives submultiplicativity. If all $a_{ij} \ge \varepsilon$, then $\sum_j \min(a_{ij}, a_{kj}) \ge n\varepsilon$.
{{< /proof >}}

{{< theorem note="Convergence of Finite Chains" label="thm:mc-convergence" >}}
Let $\mathbf{P}$ be irreducible and aperiodic on a finite $\mathcal{X}$, and let $\mathbf{P}^m$ have all entries positive. Then there is a unique stationary distribution $\mu$, it is strictly positive, and for every initial distribution $p_0$,

$$
\lVert p_0\mathbf{P}^t - \mu \rVert_{\mathrm{TV}} \le \delta(\mathbf{P}^m)^{\lfloor t/m \rfloor}, \qquad \delta(\mathbf{P}^m) < 1. \label{eq:mc-geometric}
$$
{{< /theorem >}}

{{< proof >}}
The probability simplex is a complete metric space under total variation, and by {{< xref "lem:mc-dobrushin" "full" >}} the map $\nu \mapsto \nu\mathbf{P}^m$ is a contraction with modulus $\delta(\mathbf{P}^m) < 1$. By the Banach fixed-point theorem ({{< xref "thm:toolkit-banach" "full" >}}) it has a unique fixed point $\mu$. Since $(\mu\mathbf{P})\mathbf{P}^m = (\mu\mathbf{P}^m)\mathbf{P} = \mu\mathbf{P}$, the distribution $\mu\mathbf{P}$ is also a fixed point, so $\mu\mathbf{P} = \mu$; and every stationary distribution of $\mathbf{P}$ is a fixed point of $\mathbf{P}^m$, hence equal to $\mu$. Positivity: $\mu_j = \sum_i \mu_i(\mathbf{P}^m)_{ij} > 0$. Finally, with $t = km + r$, the lemma and $\delta(\mathbf{P}^r) \le 1$ give $\lVert p_0\mathbf{P}^t - \mu\mathbf{P}^t \rVert_{\mathrm{TV}} \le \delta(\mathbf{P}^m)^k\,\lVert p_0 - \mu \rVert_{\mathrm{TV}} \le \delta(\mathbf{P}^m)^k$.
{{< /proof >}}

Aperiodicity is needed only for convergence. A periodic irreducible chain still has a unique stationary distribution — apply the theorem to the "lazy" chain $\tfrac12(\mathbf{I} + \mathbf{P})$, which has the same stationary distributions and is aperiodic — but $p_0\mathbf{P}^t$ oscillates: the chain that alternates deterministically between two states has $\mu = (\tfrac12, \tfrac12)$ and never approaches it from any other initial distribution. What survives is convergence of the time averages.

{{< theorem note="Kac's Formula and the Ergodic Theorem" label="thm:mc-kac" >}}
Let $\mathbf{P}$ be irreducible on a finite $\mathcal{X}$ with stationary distribution $\mu$. Then $\mu_j = 1/\mathbb{E}_j[T_j]$ for every $j$, and for every function $f$ and every initial state, with probability $1$,

$$
\lim_{t \to \infty}\frac{1}{t}\sum_{s=0}^{t-1} f(X_s) = \sum_i \mu_i f(i). \label{eq:mc-ergodic}
$$
{{< /theorem >}}

{{< proof >}}
Fix $j$. The successive times between visits to $j$ are independent copies of $T_j$ (strong Markov property), with finite mean by {{< xref "prop:mc-finite-positive" "full" >}}, and $j$ is reached in finite time from any start. Let $N_j(t) = \sum_{s<t}\mathbb{1}[X_s = j]$, let $T^{(0)}$ be the time of the first visit and $\tau_1, \tau_2, \dots$ the subsequent inter-visit times. Then $T^{(0)} + \sum_{k=1}^{N_j(t)-1}\tau_k \le t - 1 < T^{(0)} + \sum_{k=1}^{N_j(t)}\tau_k$; dividing by $N_j(t)$ and applying the strong law of large numbers gives $t/N_j(t) \to \mathbb{E}_j[T_j]$, that is $N_j(t)/t \to 1/\mathbb{E}_j[T_j]$, almost surely. On the other hand, start the chain from $\mu$: then $\mathbb{E}[N_j(t)/t] = \mu_j$ for every $t$, and bounded convergence turns the almost-sure limit into $\mu_j = 1/\mathbb{E}_j[T_j]$. The ergodic theorem follows by writing $\sum_s f(X_s) = \sum_i f(i) N_i(t)$ and taking the limit for each of the finitely many $i$.
{{< /proof >}}

For the walk with resets the stationary equations give $\mu_i = 2^{-(i+1)}$, so Kac's formula, which extends to positive recurrent countable chains, yields $\mathbb{E}_i[T_i] = 2^{i+1}$ in one line. The ergodic theorem is what makes the **average-reward** criterion computable: the long-run average of a reward $r(X_t)$ along *one* trajectory equals the expectation $\mu \cdot r$ under the stationary distribution, and in the policy-gradient and temporal-difference methods of {{< xref "part:large" "full" >}} the stationary distribution of the policy's chain is the distribution under which errors are weighted.

### Reversible Chains {#sec:mc-reversible}

A distribution $\mu$ satisfies the **detailed balance**{{< index "detailed balance" >}} equations if

$$
\mu_i p_{ij} = \mu_j p_{ji} \quad \text{for all } i, j. \label{eq:mc-detailed-balance}
$$

Summing over $i$ gives $\sum_i \mu_i p_{ij} = \mu_j\sum_i p_{ji} = \mu_j$, so $\mu$ is stationary; the chain is then **reversible**: run from $\mu$, it has the same law forwards and backwards in time. On $n$ states detailed balance imposes $n(n-1)/2$ pairwise equations, a stronger condition than the $n$ coupled stationary equations but easy to solve whenever it holds, as it does for every finite (or positive recurrent) **birth–death chain**, which moves only to neighboring integers or stays put.

{{< example note="A Discrete-Time Queue" label="ex:mc-queue" >}}
A queue holds $X_t \in \{0, 1, 2, \dots\}$ jobs. In each period one job arrives with probability $p \in (0, 1)$, and then one job is served with probability $q \in (0, 1)$ if the queue is not empty, independently. With $\lambda = p(1 - q)$ and $\eta = (1 - p)q$, the queue grows by one with probability $\lambda$, shrinks by one (if nonempty) with probability $\eta$, and otherwise stays. Detailed balance between $i$ and $i + 1$ reads $\mu_i\lambda = \mu_{i+1}\eta$, so $\mu_i = \mu_0\rho^i$ with $\rho = \lambda/\eta$; this is a distribution if and only if $\rho < 1$, that is $p < q$, and then $\mu_i = (1 - \rho)\rho^i$, a geometric distribution with mean $\rho/(1 - \rho)$.
{{< /example >}}

### In Wolfram Language {#sec:mc-wl-stationary}

{{< marginnote >}}The Dobrushin coefficient of a stochastic matrix: the largest total-variation distance between two rows.{{< /marginnote >}}

```js
const dob = await show`Function[A, Max[Map[Function[ik, Total[Abs[A[[ik[[1]]]] - A[[ik[[2]]]]]]/2], Tuples[Range[Length[A]], 2]]]]`
```

$$
\begin{aligned}
\delta = {} & A\mapsto \max \left(\left(\text{ik}\mapsto \frac{1}{2} \text{Total}[| A[[\text{ik}[[1]]]]-A[[\text{ik}[[2]]]]| ]\right)\text{/@}\text{Tuples}[\text{Range}[\text{Length}[A]], \right.
\\ &\qquad \left. 2]\right)
\end{aligned}
$$

{{< marginnote >}}For the two-state chain the coefficient is $\lvert 1 - a - b\rvert$, the modulus of the second eigenvalue, and the total-variation distance computed above decays at exactly this rate.{{< /marginnote >}}

```js
await show`Simplify[${dob}[${mcP}], 0 < a < 1 && 0 < b < 1]`
```

$$
\delta(\mathbf{P}) =
| 1-a-b|
$$

{{< marginnote >}}Wielandt's matrix on four states: the cycle $1 \to 2 \to 3 \to 4 \to 1$ with an extra edge $4 \to 2$. The pair (smallest $m$ with $\mathbf{P}^m > 0$, $\delta(\mathbf{P}^m)$): primitivity takes $(4 - 1)^2 + 1 = 10$ steps.{{< /marginnote >}}

```js
await show`With[{P = {{0, 1, 0, 0}, {0, 0, 1, 0}, {0, 0, 0, 1}, {1/2, 1/2, 0, 0}}}, With[{m = SelectFirst[Range[20], Min[MatrixPower[P, #]] > 0 &]}, {m, ${dob}[MatrixPower[P, m]]}]]`
```

$$
\bigl(m,\ \delta(\mathbf{P}^m)\bigr) =
\left\{10,\frac{3}{8}\right\}
$$

{{< marginnote >}}The queue's stationary equations, at an interior state $i \ge 1$ and at the boundary $0$, with $\mu_i = (1 - \rho)\rho^i$ and $\rho = \lambda/\eta$: both residuals vanish.{{< /marginnote >}}

```js
await show`With[{lam = p (1 - q), eta = (1 - p) q}, With[{mu = Function[i, (1 - lam/eta) (lam/eta)^i]}, Simplify[{mu[i - 1] lam + mu[i] (1 - lam - eta) + mu[i + 1] eta - mu[i], mu[0] (1 - lam) + mu[1] eta - mu[0]}]]]`
```

$$
\text{residuals} =
\{0,0\}
$$

{{< marginnote >}}The walk with resets: $\mu_i = 2^{-(i+1)}$ satisfies $\mu_{i} = \tfrac12\mu_{i-1}$ for $i \ge 1$ and $\mu_0 = \tfrac12\sum_i \mu_i$, and sums to one.{{< /marginnote >}}

```js
await show`{Simplify[2^-(i + 1) - 2^-i/2], Sum[2^-(i + 1)/2, {i, 0, Infinity}], Sum[2^-(i + 1), {i, 0, Infinity}]}`
```

$$
\left\{0,\frac{1}{2},1\right\}
$$

## Mixing Time {#sec:mc-mixing}

How long must the chain run before its state is nearly stationary, whatever the start? For a finite irreducible aperiodic chain with stationary distribution $\mu$, write $\mathbf{P}^t(x, \cdot)$ for the row $x$ of $\mathbf{P}^t$ and let

$$
d(t) = \max_{x}\, \lVert \mathbf{P}^t(x, \cdot) - \mu \rVert_{\mathrm{TV}}, \qquad
\bar d(t) = \max_{x, y}\, \lVert \mathbf{P}^t(x, \cdot) - \mathbf{P}^t(y, \cdot) \rVert_{\mathrm{TV}} = \delta(\mathbf{P}^t),
$$

and define the **mixing time**{{< index "mixing time" >}} $t_{\mathrm{mix}} = \min\{t : d(t) \le \tfrac14\}$. Since $\mu$ is an average of rows of $\mathbf{P}^t$, $d(t) \le \bar d(t) \le 2d(t)$, and $\bar d$ is submultiplicative by {{< xref "lem:mc-dobrushin" "full" >}}. Hence

$$
d(k\,t_{\mathrm{mix}}) \le \bar d(t_{\mathrm{mix}})^k \le \bigl(2\,d(t_{\mathrm{mix}})\bigr)^k \le 2^{-k}, \label{eq:mc-mixing}
$$

and $\varepsilon$-accuracy takes at most $\lceil\log_2(1/\varepsilon)\rceil\,t_{\mathrm{mix}}$ steps: the constant $\tfrac14$ is arbitrary, and the mixing time captures the time scale of convergence.{{< cite "levin2017" >}}{{< sidenote >}}The source argues that $d(k\tau) \le 4^{-k}$. Its induction applies the defining inequality $\lVert p\,\mathbf{P}^\tau - \mu \rVert_{\mathrm{TV}} \le \tfrac14\lVert p - \mu \rVert_{\mathrm{TV}}$ to the intermediate distributions $p = p_0\mathbf{P}^{j\tau}$, so it is valid when $\tau$ is defined by requiring that inequality for *every* initial distribution. With the usual definition $d(t_{\mathrm{mix}}) \le \tfrac14$ only $2^{-k}$ follows, and the factor is real: the two-state chain with $a = b = \tfrac14$ below has $d(1) = \tfrac14$ but $d(2) = \tfrac18 > \tfrac1{16}$.{{< /sidenote >}} For irreducible reversible chains the mixing time is governed by the **absolute spectral gap** $1 - \lambda_\star$, where $\lambda_\star$ is the largest modulus of an eigenvalue other than $1$: $d(t) \le \lambda_\star^t/(2\sqrt{\mu_{\min}})$ with $\mu_{\min} = \min_x \mu_x$, and $t_{\mathrm{rel}} = 1/(1 - \lambda_\star)$ is the **relaxation time**.

{{< marginnote >}}$d(t)$ for the two-state chain with $a = b = 1/4$, $t = 1, \dots, 4$: it halves at each step, so $t_{\mathrm{mix}} = 1$ and $d(2) = 1/8$, not $1/16$.{{< /marginnote >}}

```js
await show`With[{P = ${mcP} /. {a -> 1/4, b -> 1/4}}, Table[Max[Table[Total[Abs[MatrixPower[P, t][[x]] - {1/2, 1/2}]]/2, {x, 2}]], {t, 4}]]`
```

$$
\bigl(d(t)\bigr)_{t=1}^{4} =
\left\{\frac{1}{4},\frac{1}{8},\frac{1}{16},\frac{1}{32}\right\}
$$

{{< marginnote >}}The lazy random walk on a cycle of $12$ states (stay with probability $\tfrac12$, else move to a neighbor): $t_{\mathrm{mix}}$, then $d(k\,t_{\mathrm{mix}})$ against $2^{-k}$ for $k = 1, \dots, 4$; every value is within the bound {{< eqref "eq:mc-mixing" >}}.{{< /marginnote >}}

```js
await show`With[{P = Table[Which[i == j, 1/2, Mod[i - j, 12] == 1 || Mod[j - i, 12] == 1, 1/4, True, 0], {i, 12}, {j, 12}]}, With[{d = Function[t, Max[Table[Total[Abs[MatrixPower[P, t][[x]] - ConstantArray[1/12, 12]]]/2, {x, 12}]]]}, With[{tm = SelectFirst[Range[200], d[#] <= 1/4 &]}, {tm, N[Table[{d[k tm], 2^-k}, {k, 4}], 3]}]]]`
```

$$
\Bigl(t_{\mathrm{mix}},\ \bigl(d(k\,t_{\mathrm{mix}}),\ 2^{-k}\bigr)_{k=1}^{4}\Bigr) =
\left\{14,\left(
\begin{array}{cc}
 0.239 & 0.500 \\
 0.0893 & 0.250 \\
 0.0338 & 0.125 \\
 0.0128 & 0.0625 \\
\end{array}
\right)\right\}
$$

{{< fig src="images/rl-foundations/mc-mixing.svg" label="fig:mc-mixing" alt="A semilogarithmic plot of distance against time from 0 to 120 for the lazy random walk on a cycle of 12 states. A black curve d(t) and a blue curve d-bar(t) above it both decrease along nearly straight lines. A red staircase marks the bound 2 to the minus k at multiples of the mixing time and lies above both curves." short="Mixing of the lazy random walk on a 12-cycle" >}}Convergence of the lazy random walk on a cycle of $12$ states: the distance $d(t)$ to stationarity (black), the largest distance $\bar d(t)$ between two rows of $\mathbf{P}^t$ (blue), and the bound $2^{-\lfloor t/t_{\mathrm{mix}}\rfloor}$ of {{< eqref "eq:mc-mixing" >}} (red). After a short initial phase both distances decay at the rate $\lambda_\star^t$ set by the second eigenvalue $\lambda_\star = \tfrac12 + \tfrac12\cos(2\pi/12)$.{{< /fig >}}

## Beyond the Book {#sec:mc-beyond}

**Mixing times from data.** A learning agent observes one trajectory of an unknown chain, and many guarantees in reinforcement learning — for temporal-difference learning with Markovian samples, for instance — degrade with the mixing time.{{< cite "bhandari2021" >}} Can the mixing time itself be estimated from the trajectory? For reversible chains, Hsu, Kontorovich, Levin, Peres, Szepesvári and Wolfer showed that the absolute spectral gap, and hence the relaxation time $t_{\mathrm{rel}}$, can be estimated with data-dependent confidence intervals from a single sample path of length about $t_{\mathrm{rel}}/\mu_{\min}$, and that, up to logarithmic factors, this is necessary: an estimator must see each state about $t_{\mathrm{rel}}$ times;{{< cite "hsu2019" >}} Wolfer and Kontorovich extended the estimates to non-reversible chains through the pseudo-spectral gap.{{< cite "wolfer2019" >}} Concentration inequalities for sums along Markov trajectories — the Markov analogue of Hoeffding's inequality, with the sample size discounted by the mixing time — are the other half of these analyses.{{< cite "paulin2015" >}}

## Exercises {#sec:mc-exercises}

{{< thm kind="exercise" label="ex:mc-birth-death" >}}
Show that every irreducible birth–death chain on $\{0, \dots, n\}$, with $p_{i,i+1} = \lambda_i$, $p_{i+1,i} = \eta_{i+1}$ and the remaining mass on the diagonal, is reversible, and give its stationary distribution.
{{< /thm >}}

{{< details summary="Solution" >}}
Detailed balance holds trivially for non-neighbors and between $i$ and $i + 1$ reads $\mu_i\lambda_i = \mu_{i+1}\eta_{i+1}$. It is solved by $\mu_i = \mu_0\prod_{k=0}^{i-1}\lambda_k/\eta_{k+1}$, positive by irreducibility, and normalizing gives the stationary distribution. Since the solution of detailed balance is stationary and the stationary distribution is unique, the chain is reversible. For $n = 2$ the kernel checks stationarity directly.

{{< marginnote >}}$\mu\mathbf{P} - \mu$ for the three-state birth–death chain with $\mu \propto (1, \lambda_0/\eta_1, \lambda_0\lambda_1/(\eta_1\eta_2))$: zero.{{< /marginnote >}}

```js
await show`With[{P = {{1 - Subscript[\[Lambda], 0], Subscript[\[Lambda], 0], 0}, {Subscript[\[Eta], 1], 1 - Subscript[\[Eta], 1] - Subscript[\[Lambda], 1], Subscript[\[Lambda], 1]}, {0, Subscript[\[Eta], 2], 1 - Subscript[\[Eta], 2]}}, mu = {1, Subscript[\[Lambda], 0]/Subscript[\[Eta], 1], Subscript[\[Lambda], 0] Subscript[\[Lambda], 1]/(Subscript[\[Eta], 1] Subscript[\[Eta], 2])}}, Simplify[mu . P - mu]]`
```

$$
\mu\mathbf{P} - \mu =
\{0,0,0\}
$$
{{< /details >}}

{{< thm kind="exercise" label="ex:mc-periodic-two" >}}
For which $a, b \in [0, 1]$ is the two-state chain irreducible? When irreducible, when is it aperiodic? For which $a, b$ does $p_0\mathbf{P}^t$ converge for every $p_0$?
{{< /thm >}}

{{< details summary="Solution" >}}
Irreducible if and only if $a > 0$ and $b > 0$. Then it is periodic (period $2$) only when $a = b = 1$, the deterministic alternation. For $a = b = 0$, $\mathbf{P} = \mathbf{I}$ and $p_0\mathbf{P}^t = p_0$ converges trivially, to a limit that depends on $p_0$. For $a + b > 0$ the closed form of $\mathbf{P}^t$ converges for every $p_0$ if and only if $\lvert 1 - a - b \rvert < 1$, which fails only at $a = b = 1$, where the second eigenvalue is $-1$.
{{< /details >}}

{{< thm kind="exercise" label="ex:mc-kac-two" >}}
Verify Kac's formula $\mathbb{E}_1[T_1] = 1/\mu_1$ for the irreducible two-state chain ($a, b > 0$) directly.
{{< /thm >}}

{{< details summary="Solution" >}}
From state $1$ the chain returns at time $1$ with probability $1 - a$; otherwise it moves to $2$ and waits there a geometric time with mean $1/b$ before coming back. So $\mathbb{E}_1[T_1] = (1 - a) + a(1 + 1/b) = 1 + a/b = (a + b)/b = 1/\mu_1$.

{{< marginnote >}}$\mathbb{E}_1[T_1]$ as the series $\sum_t t\Pr_1(T_1 = t)$, with $\Pr_1(T_1 = 1) = 1 - a$ and $\Pr_1(T_1 = t) = a(1 - b)^{t-2}b$ for $t \ge 2$, times $\mu_1 = b/(a + b)$.{{< /marginnote >}}

```js
await show`Simplify[((1 - a) + Sum[t a (1 - b)^(t - 2) b, {t, 2, Infinity}, Assumptions -> 0 < b < 1]) ${mcMu}[[1]]]`
```

$$
\mathbb{E}_1[T_1]\,\mu_1 =
1
$$
{{< /details >}}
