---
title: "Mathematical Toolkit"
linkTitle: "Toolkit"
matter: appendix
weight: 400
label: "app:toolkit"
---

{{< newthought "Four kinds of tools" />}}, and one matrix identity, carry the arguments of this book: **fixed-point theorems** make dynamic programming converge; **concentration inequalities** turn samples into guarantees; **divergences between distributions** turn indistinguishability into lower bounds; and the **stability of linear differential equations** decides whether stochastic approximation converges; the **Sherman–Morrison formula** makes least-squares methods incremental. This appendix states each tool precisely, proves the ones that are short, and checks them in the Wolfram Language. (The source's appendix on dynamic programming beyond decision problems — knapsacks, edit distances and the like — is omitted; {{< xref "ch:ddp" "full" >}} covers the principle.)

## Contractions {#sec:toolkit-banach}

A map $T$ of a metric space $(X, d)$ into itself is a **contraction** with modulus $\beta \in [0, 1)$ if $d(Tx, Ty) \le \beta\,d(x, y)$ for all $x, y$.

{{< theorem note="Banach Fixed-Point Theorem" label="thm:toolkit-banach" >}}
If $(X, d)$ is a nonempty complete metric space and $T$ is a contraction with modulus $\beta$, then $T$ has exactly one fixed point $x^*$, and for every $x_0$ the iterates $x_{k+1} = Tx_k$ satisfy

$$
d(x_k, x^*) \le \beta^k d(x_0, x^*), \qquad d(x_k, x^*) \le \frac{\beta}{1 - \beta}\,d(x_k, x_{k-1}) \quad (k \ge 1). \label{eq:toolkit-banach}
$$
{{< /theorem >}}

{{< proof >}}
By induction $d(x_{k+1}, x_k) \le \beta^k d(x_1, x_0)$, so for $m > k$ the triangle inequality gives $d(x_m, x_k) \le \sum_{j \ge k}\beta^j d(x_1, x_0) = \frac{\beta^k}{1 - \beta}d(x_1, x_0)$: the sequence is Cauchy and has a limit $x^*$. A contraction is continuous, so $Tx^* = \lim Tx_k = x^*$; a second fixed point $y^*$ would satisfy $d(x^*, y^*) \le \beta\,d(x^*, y^*)$, so $y^* = x^*$. The first bound iterates $d(x_k, x^*) = d(Tx_{k-1}, Tx^*) \le \beta\,d(x_{k-1}, x^*)$; the second follows from $d(x_k, x^*) \le d(x_k, x_{k+1}) + d(x_{k+1}, x^*) \le \beta\,d(x_{k-1}, x_k) + \beta\,d(x_k, x^*)$.
{{< /proof >}}

The theorem applies to $\mathbb{R}^n$ with any norm, in particular the max norm used for the Bellman operators ({{< xref "thm:disc-contraction" "full" >}}), and to the probability simplex with the total-variation distance ({{< xref "thm:mc-convergence" "full" >}}). Undiscounted problems need a weaker hypothesis.

{{< corollary note="A Contracting Power" label="cor:toolkit-power" >}}
If $X$ is nonempty and complete and some power $T^n$, $n \ge 1$, is a contraction, then $T$ has a unique fixed point $x^*$, and $T^kx_0 \to x^*$ for every $x_0$.
{{< /corollary >}}

{{< proof >}}
$T^n$ has a unique fixed point $x^*$. Since $T^n(Tx^*) = T(T^nx^*) = Tx^*$, the point $Tx^*$ is also a fixed point of $T^n$, hence equal to $x^*$; and every fixed point of $T$ is one of $T^n$. For convergence, apply the theorem to $T^n$ from each of the $n$ starting points $x_0, Tx_0, \dots, T^{n-1}x_0$: each of the $n$ subsequences $T^{jn + r}x_0$ converges to $x^*$.
{{< /proof >}}

{{< marginnote >}}For the affine contraction $x \mapsto ax + b$ with $\lvert a\rvert < 1$ and fixed point $x^* = b/(1 - a)$: the iterate $x_k$ solved in closed form for symbolic $k$, minus $x^* + a^k(x_0 - x^*)$, is zero — the error shrinks exactly by $a$ per step.{{< /marginnote >}}

```js
await show`Simplify[RSolveValue[{f[k + 1] == a f[k] + b, f[0] == Subscript[x, 0]}, f[k], k] - b/(1 - a) - a^k (Subscript[x, 0] - b/(1 - a))]`
```

$$
(x_k - x^*) - a^k(x_0 - x^*) =
0
$$

## Concentration {#sec:toolkit-concentration}

{{< theorem note="Hoeffding's Inequality" label="thm:toolkit-hoeffding" >}}
Let $X_1, \dots, X_m$ be independent with $X_i \in [a_i, b_i]$, $a_i < b_i$, and $\bar X = \frac1m\sum_i X_i$. For every $\varepsilon > 0$,

$$
\Pr\bigl(\bar X - \mathbb{E}\bar X \ge \varepsilon\bigr) \le \exp\Bigl(-\frac{2m^2\varepsilon^2}{\sum_i(b_i - a_i)^2}\Bigr),
$$

and the same bound holds for the lower tail. For variables in $[0, 1]$ the two-sided bound is $2e^{-2m\varepsilon^2}$, so $m \ge \frac{1}{2\varepsilon^2}\log\frac2\delta$ samples give $\lvert\bar X - \mathbb{E}\bar X\rvert \le \varepsilon$ with probability at least $1 - \delta$.
{{< /theorem >}}

{{< proof >}}
The key is **Hoeffding's lemma**: a variable $X \in [a, b]$ with mean zero satisfies $\mathbb{E}e^{\lambda X} \le e^{\lambda^2(b - a)^2/8}$. (Its cumulant function $\psi(\lambda) = \log\mathbb{E}e^{\lambda X}$ has $\psi(0) = \psi'(0) = 0$ and $\psi''(\lambda)$ equal to the variance of $X$ under a tilted distribution on $[a, b]$, at most $(b - a)^2/4$; Taylor's theorem does the rest.) Then, for $\lambda > 0$, by Markov's inequality applied to $e^{\lambda m(\bar X - \mathbb{E}\bar X)}$ and independence, the probability is at most $\exp\bigl(-\lambda m\varepsilon + \lambda^2\sum_i(b_i - a_i)^2/8\bigr)$; optimizing over $\lambda$ gives the bound.
{{< /proof >}}

Four relatives are used in the text. The **union bound** $\Pr(\bigcup_j A_j) \le \sum_j\Pr(A_j)$ turns a bound for one estimate into a bound for many, at the price of a logarithm of their number. The **multiplicative Chernoff bound** for a sum $S$ of independent $[0, 1]$ variables with mean $\mu$ gives $\Pr(S \le (1 - \eta)\mu) \le e^{-\eta^2\mu/2}$ and $\Pr(S \ge (1 + \eta)\mu) \le e^{-\eta^2\mu/3}$ for $\eta \in (0, 1)$, which is sharper than Hoeffding's bound when $\mu \ll m$. **Bernstein's inequality** replaces the range by the variance $\sigma^2$: $\Pr(\bar X - \mathbb{E}\bar X \ge \varepsilon) \le \exp\bigl(-\frac{m\varepsilon^2}{2\sigma^2 + 2\varepsilon/3}\bigr)$ for independent variables with $\lvert X_i - \mathbb{E}X_i\rvert \le 1$ (in particular, variables in $[0, 1]$) and $\sigma^2 = \frac1m\sum_i\operatorname{Var}X_i$, which is how minimax sample complexities exploit the law of total variance. Finally, the **Azuma–Hoeffding inequality** extends Hoeffding's bound to martingale differences lying, given the past, in intervals of deterministic width $c_i$ (replacing $b_i - a_i$), which is what adaptively collected data require.

{{< marginnote >}}Hoeffding's lemma for a Bernoulli($p$) variable: the second derivative of $\psi(\lambda) = \log(1 - p + pe^\lambda) - \lambda p$ equals $q(1 - q)$ with $q = pe^\lambda/(1 - p + pe^\lambda)$, the variance of the tilted Bernoulli, hence at most $1/4$.{{< /marginnote >}}

```js
await show`With[{psi = Log[1 - p + p Exp[\[Lambda]]] - \[Lambda] p, q = p Exp[\[Lambda]]/(1 - p + p Exp[\[Lambda]])}, Simplify[D[psi, {\[Lambda], 2}] - q (1 - q)]]`
```

$$
\psi'' - q(1 - q) =
0
$$

## Divergences and Lower Bounds {#sec:toolkit-divergence}

The **Kullback–Leibler divergence** of distributions $P$ and $Q$ on a finite set is $\mathrm{KL}(P, Q) = \sum_x P(x)\log\frac{P(x)}{Q(x)}$ (infinite if $P$ charges a point $Q$ does not). It is nonnegative and vanishes only when $P = Q$; for Bernoulli distributions we write $\mathrm{kl}(p, q)$.

{{< lemma note="Bretagnolle–Huber and the Divergence Decomposition" label="lem:toolkit-bretagnolle-huber" >}}
(i) For any event $A$, $P(A) + Q(A^c) \ge \tfrac12\exp(-\mathrm{KL}(P, Q))$. (ii) If a bandit algorithm interacts for $T$ rounds with two instances $\nu, \nu'$ whose arm $i$ returns independent rewards from $D_i$, respectively $D'_i$, on each pull, and $n_T(i)$ is the number of pulls of arm $i$, the laws $\Pr_\nu, \Pr_{\nu'}$ of the whole interaction satisfy $\mathrm{KL}(\Pr_\nu, \Pr_{\nu'}) = \sum_i\mathbb{E}_\nu[n_T(i)]\,\mathrm{KL}(D_i, D'_i)$, with $0 \cdot \infty = 0$.
{{< /lemma >}}

{{< proof >}}
(i) $P(A) + Q(A^c) \ge \sum_x\min(P(x), Q(x))$, and by Cauchy–Schwarz $\bigl(\sum_x\sqrt{P(x)Q(x)}\bigr)^2 \le \sum_x\min(P, Q)\sum_x\max(P, Q) \le 2\sum_x\min(P, Q)$; finally, if $\mathrm{KL}(P, Q) < \infty$ (otherwise there is nothing to prove), Jensen's inequality over $\{x : P(x) > 0\}$ gives $\sum_x\sqrt{PQ} = \sum_{P(x) > 0}P\,e^{-\frac12\log(P/Q)} \ge e^{-\frac12\mathrm{KL}(P, Q)}$. (ii) The probability of a history factors into the algorithm's choices, identical in both instances, and the rewards, so the log-likelihood ratio is a sum over rounds of the ratio for the arm $a_t$ pulled; conditioning each term on the history and on $a_t$ (the tower property) turns its expectation under $\nu$ into $\mathrm{KL}(D_{a_t}, D'_{a_t})$, which counts each arm's divergence once per pull.
{{< /proof >}}

{{< marginnote >}}The Bretagnolle–Huber inequality for two Bernoulli distributions and the event $\{1\}$: $p + (1 - q) - \tfrac12 e^{-\mathrm{kl}(p, q)}$ is nonnegative on a grid of $81$ pairs.{{< /marginnote >}}

```js
await show`Min[Flatten[Table[p + (1 - q) - Exp[-(p Log[p/q] + (1 - p) Log[(1 - p)/(1 - q)])]/2, {p, 1/10, 9/10, 1/10}, {q, 1/10, 9/10, 1/10}]]] >= 0`
```

$$
\min(\dots) \ge 0:
\text{True}
$$

## Linear Differential Equations and Stability {#sec:toolkit-ode}

The ODE method of stochastic approximation ({{< xref "thm:mf-ode" "full" >}}) compares iterates with the flow of $\dot x = f(x)$. If $f$ is globally Lipschitz, the Picard–Lindelöf theorem gives, for every initial condition, a unique solution defined for all times. An equilibrium $x^*$, $f(x^*) = 0$, is **globally asymptotically stable** if it is stable — solutions starting near it stay near it — and every solution converges to it; for linear systems the second property implies the first, but not in general. For a linear system $\dot x = \mathbf{A}x$, the solution is $x(t) = e^{\mathbf{A}t}x(0)$ with the matrix exponential $e^{\mathbf{A}t} = \sum_k(\mathbf{A}t)^k/k!$; if $\mathbf{A} = \mathbf{V}\boldsymbol{\Lambda}\mathbf{V}^{-1}$ is diagonalizable, $e^{\mathbf{A}t} = \mathbf{V}e^{\boldsymbol{\Lambda}t}\mathbf{V}^{-1}$, and in general the Jordan form adds polynomial factors $t^j e^{\lambda t}$. Hence:{{< sidenote >}}In its proof of stability the source writes $\mathbf{A}y_0 = \sum_i\lambda_i v_i^\top y_0$ and hence the solution as $e^{\mathbf{A}x}y_0 = \sum_i e^{\lambda_i x}v_i^\top y_0$, both scalars, which also assumes orthonormal eigenvectors; the correct expansion is $x(t) = \sum_i c_i e^{\lambda_i t}v_i$ with $x(0) = \sum_i c_i v_i$, the coefficients $c_i$ coming from $\mathbf{V}^{-1}x(0)$.{{< /sidenote >}}

{{< theorem note="Stability of Linear Systems" label="thm:toolkit-hurwitz" >}}
For a real matrix $\mathbf{A}$, the equilibrium $0$ of $\dot x = \mathbf{A}x$ is globally asymptotically stable if and only if every eigenvalue of $\mathbf{A}$ has negative real part ($\mathbf{A}$ is **Hurwitz**). Equivalently, the **Lyapunov equation** $\mathbf{A}^\top\mathbf{P} + \mathbf{P}\mathbf{A} = -\mathbf{I}$ has a symmetric positive definite solution $\mathbf{P}$; then $V(x) = x^\top\mathbf{P}x$ strictly decreases along every nonzero trajectory, $\dot V = -\lVert x\rVert_2^2$. For the affine system $\dot x = \mathbf{A}x + b$ with $\mathbf{A}$ Hurwitz, hence invertible, the unique equilibrium is $x^* = -\mathbf{A}^{-1}b$ and $x(t) = x^* + e^{\mathbf{A}t}(x(0) - x^*)$: the same criterion applies.
{{< /theorem >}}

The Lyapunov function makes the link with contractions: for a Hurwitz $\mathbf{A}$ and small enough $\alpha > 0$, the map $x \mapsto x + \alpha\mathbf{A}x$ is a contraction in the norm $\sqrt{x^\top\mathbf{P}x}$, even when it is not one in the Euclidean norm. For nonlinear systems with an equilibrium $x^*$, a continuously differentiable $V \ge 0$ that vanishes only at $x^*$ and satisfies $\dot V(x) = \nabla V(x)^\top f(x) < 0$ for $x \ne x^*$ (a **Lyapunov function**) certifies global asymptotic stability of $x^*$, provided its sublevel sets are bounded.

{{< marginnote >}}The non-contracting stable matrix of {{< xref "sec:mf-wl-sa" "full" >}}: the solution $\mathbf{P}$ of the Lyapunov equation, which is positive definite (both eigenvalues positive), and $\mathbf{A}^\top\mathbf{P} + \mathbf{P}\mathbf{A}$, which equals $-\mathbf{I}$.{{< /marginnote >}}

```js
await show`With[{A = {{-3, -3}, {21/10, 19/10}}}, With[{P = LyapunovSolve[Transpose[A], -IdentityMatrix[2]]}, {P, N[Eigenvalues[P], 4], Transpose[A] . P + P . A}]]`
```

$$
\bigl(\mathbf{P},\ \operatorname{eig}\mathbf{P},\ \mathbf{A}^\top\mathbf{P} + \mathbf{P}\mathbf{A}\bigr) =
\left\{\left(
\begin{array}{cc}
 \frac{431}{66} & \frac{100}{11} \\
 \frac{100}{11} & \frac{155}{11} \\
\end{array}
\right),\{20.16,0.4650\},\left(
\begin{array}{cc}
 -1 & 0 \\
 0 & -1 \\
\end{array}
\right)\right\}
$$

## The Sherman–Morrison Formula {#sec:toolkit-sherman}

{{< lemma note="Sherman–Morrison" label="lem:toolkit-sherman" >}}
If $\mathbf{M} \in \mathbb{R}^{d \times d}$ is invertible, $u, v \in \mathbb{R}^d$ and $1 + v^\top\mathbf{M}^{-1}u \ne 0$, then $(\mathbf{M} + uv^\top)^{-1} = \mathbf{M}^{-1} - \frac{\mathbf{M}^{-1}uv^\top\mathbf{M}^{-1}}{1 + v^\top\mathbf{M}^{-1}u}$.
{{< /lemma >}}

{{< proof >}}
Multiply the right side by $\mathbf{M} + uv^\top$ and simplify, using that $v^\top\mathbf{M}^{-1}u$ is a scalar.
{{< /proof >}}

Computing $\mathbf{M}^{-1}u$ and $v^\top\mathbf{M}^{-1}$ as matrix–vector products, it updates an inverse in $O(d^2)$ operations. This makes LSTD ({{< xref "sec:vfa-td-algorithms" "full" >}}) incremental: initialize the unnormalized sum $\epsilon\mathbf{I} + \sum_t\phi(s_t)(\phi(s_t) - \gamma\phi(s_{t+1}))^\top$ at $\epsilon\mathbf{I}$ and add one rank-one term per sample, as long as the denominators stay nonzero — which, the terms being neither symmetric nor positive semidefinite, must be checked.

{{< marginnote >}}The formula for a symbolic $2 \times 2$ matrix and vectors: the product of $\mathbf{M} + uv^\top$ with the right side, minus the identity, simplifies to zero.{{< /marginnote >}}

```js
await show`With[{M = {{m11, m12}, {m21, m22}}, u = {u1, u2}, v = {v1, v2}}, Simplify[(M + Outer[Times, u, v]) . (Inverse[M] - (Inverse[M] . Outer[Times, u, v] . Inverse[M])/(1 + v . Inverse[M] . u)) - IdentityMatrix[2]]]`
```

$$
\text{residual} =
\left(
\begin{array}{cc}
 0 & 0 \\
 0 & 0 \\
\end{array}
\right)
$$
