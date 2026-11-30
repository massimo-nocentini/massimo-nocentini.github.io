---
title: "Eligibility Traces"
linkTitle: "Eligibility Traces"
weight: 40
label: "ch:traces"
---

{{< newthought "An eligibility trace is" />}} the mechanism that turns the one-step methods of the last three chapters into multi-step ones without waiting for the future: a short-term memory vector $\mathbf{z}_t \in \mathbb{R}^d$ that runs alongside the long-term weight vector $\mathbf{w}_t$. When a component of $\mathbf{w}$ helps to produce an estimate, the matching component of $\mathbf{z}$ is bumped up and then fades; if a TD error arrives before it has faded, that component learns. The $n$-step methods of {{< xref "ch:nstep" "full" >}} already interpolate between one-step TD and Monte Carlo, but they must store the last $n$ feature vectors and they learn $n$ steps late. A trace needs one vector and learns at once. The chapter develops one idea in several layers. First we define an ideal *forward view*, the $\lambda$-return, which looks ahead from each state to a geometric mixture of all $n$-step returns. Then we find *backward views*, algorithms that look back from the current TD error along the trace, and prove that they implement the forward view, approximately for TD($\lambda$) and exactly for true online TD($\lambda$). Finally we generalize the forward view, to variable bootstrapping and discounting and to off-policy data, and read off the corresponding traces.{{< cite "sutton2018" >}}

## The $\lambda$-return {#sec:tr-lambda-return}

Write the $n$-step return of {{< eqref "eq:nstep-return" >}} for a general approximator, bootstrapping from the most recent weights,

$$
G_{t:t+n} \doteq R_{t+1} + \gamma R_{t+2} + \dots + \gamma^{n-1}R_{t+n} + \gamma^n\hat v(S_{t+n}, \mathbf{w}_{t+n-1}),
$$

with $G_{t:t+n} = G_t$ when $t + n \ge T$. Each $G_{t:t+n}$ is a valid target, and so is any average of them with nonnegative weights summing to one, since averaging preserves the error-reduction property that makes $n$-step targets work. Such a target is a **compound update**{{< index "compound update" >}}. The **$\lambda$-return**{{< index "lambda-return" >}} gives weight proportional to $\lambda^{n-1}$, $\lambda \in [0, 1]$, to the $n$-step return:

$$
G_t^\lambda \doteq (1 - \lambda)\sum_{n=1}^\infty \lambda^{n-1}G_{t:t+n}. \label{eq:tr-lambda-return}
$$

In an episode ending at $T$ every return with $n \ge T - t$ equals $G_t$, and their weights add to $(1 - \lambda)\sum_{n \ge T-t}\lambda^{n-1} = \lambda^{T-t-1}$, so

$$
G_t^\lambda = (1 - \lambda)\sum_{n=1}^{T-t-1}\lambda^{n-1}G_{t:t+n} + \lambda^{T-t-1}G_t. \label{eq:tr-lambda-episodic}
$$

At $\lambda = 0$ only the one-step return survives and the target is TD(0)'s; at $\lambda = 1$ only $G_t$ survives and the target is Monte Carlo's. The weight on $G_{t:t+n}$ halves every $\tau_\lambda = \ln 2/\ln(1/\lambda)$ steps ({{< xref "ex:tr-half-life" "full" >}}). The **offline $\lambda$-return algorithm**{{< index "lambda-return algorithm!offline" >}} waits for the end of an episode and then makes the semi-gradient updates

$$
\mathbf{w}_{t+1} = \mathbf{w}_t + \alpha\bigl[G_t^\lambda - \hat v(S_t, \mathbf{w}_t)\bigr]\nabla\hat v(S_t, \mathbf{w}_t), \qquad t = 0, \dots, T - 1. \label{eq:tr-offline-lambda}
$$

On the 19-state random walk of {{< xref "ch:nstep" "full" >}} it performs about as well as the best $n$-step method, with the best results, again, at intermediate $\lambda$.

Two identities turn this forward view into something computable. They hold for a fixed weight vector, written $V_k \doteq \hat v(S_k, \mathbf{w})$ with $V_T = 0$, and $\delta_k = R_{k+1} + \gamma V_{k+1} - V_k$ the TD error {{< eqref "eq:td-error" >}}.

{{< proposition note="Recursion and TD-error form of the $\lambda$-return" label="prop:tr-lambda-recursion" >}}
For a fixed value function,

$$
G_t^\lambda = R_{t+1} + \gamma\bigl[(1 - \lambda)V_{t+1} + \lambda G_{t+1}^\lambda\bigr], \label{eq:tr-lambda-recursion}
$$

$$
G_t^\lambda - V_t = \sum_{k=t}^{T-1}(\gamma\lambda)^{k-t}\delta_k, \label{eq:tr-lambda-error}
$$

with the convention $G_T^\lambda = 0$.
{{< /proposition >}}

{{< proof >}}
Each $n$-step return splits as $G_{t:t+n} = R_{t+1} + \gamma G_{t+1:t+1+n-1}$ for $n \ge 2$, while $G_{t:t+1} = R_{t+1} + \gamma V_{t+1}$. Substituting in {{< eqref "eq:tr-lambda-return" >}},

$$
\begin{aligned}
G_t^\lambda &= (1 - \lambda)\bigl(R_{t+1} + \gamma V_{t+1}\bigr) + (1 - \lambda)\sum_{n=2}^\infty\lambda^{n-1}\bigl(R_{t+1} + \gamma G_{t+1:t+n}\bigr) \\
&= R_{t+1} + \gamma(1 - \lambda)V_{t+1} \\
&\quad + \gamma\lambda\,(1 - \lambda)\sum_{m=1}^\infty\lambda^{m-1}G_{t+1:t+1+m},
\end{aligned}
$$

using $(1 - \lambda)\sum_{n \ge 1}\lambda^{n-1} = 1$; the last sum is $G_{t+1}^\lambda$. For {{< eqref "eq:tr-lambda-error" >}}, subtract $V_t$ from the recursion and add and subtract $\gamma\lambda V_{t+1}$: $G_t^\lambda - V_t = \delta_t + \gamma\lambda\,(G_{t+1}^\lambda - V_{t+1})$. Unrolling to $T$, where $G_T^\lambda - V_T = 0$, gives the sum.
{{< /proof >}}

The recursion is the $\lambda$-analogue of $G_t = R_{t+1} + \gamma G_{t+1}$ ({{< eqref "eq:mdp-return" >}}): at the next state the target bootstraps with probability $1 - \lambda$ and continues with probability $\lambda$. The TD-error form says that the $\lambda$-return error is a sum of future one-step errors, each discounted by $\gamma\lambda$ per step of delay. That sum is what a trace will deliver.

### In Wolfram Language {#sec:tr-wl-lambda}

We check the definitions on an episode of length $T = 4$ with symbolic rewards $R_k$ and values $V_k$.

{{< marginnote >}}The weights of the episodic $\lambda$-return {{< eqref "eq:tr-lambda-episodic" >}} sum to one for any horizon $m = T - t$.{{< /marginnote >}}

```js
await show`Simplify[(1 - \[Lambda]) Sum[\[Lambda]^(n - 1), {n, 1, m - 1}] + \[Lambda]^(m - 1)]`
```

$$
(1 - \lambda)\sum_{n=1}^{m-1}\lambda^{n-1} + \lambda^{m-1} = 1
$$

{{< marginnote >}}$n$-step returns and the $\lambda$-return as pure functions; for $t = 2$ only the one-step return and the full return remain.{{< /marginnote >}}

```js
const gn = await wl`Function[{t, n}, Sum[\[Gamma]^(k - 1) Subscript[R, t + k], {k, 1, Min[n, 4 - t]}] + If[t + n < 4, \[Gamma]^n Subscript[V, t + n], 0]]`
const glam = await wl`Function[{t}, (1 - \[Lambda]) Sum[\[Lambda]^(n - 1) ${gn}[t, n], {n, 1, 3 - t}] + \[Lambda]^(3 - t) ${gn}[t, 4 - t]]`
await show`Collect[Expand[${glam}[2]], \[Lambda]]`
```

$$
G_2^\lambda = R_3+\gamma  V_3+\lambda  \left(\gamma  R_4-\gamma  V_3\right)
$$

{{< marginnote >}}The recursion {{< eqref "eq:tr-lambda-recursion" >}}: the difference of the two sides vanishes at every $t = 0, \dots, 3$.{{< /marginnote >}}

```js
await show`Table[Simplify[${glam}[t] - (Subscript[R, t + 1] + \[Gamma] ((1 - \[Lambda]) If[t + 1 < 4, Subscript[V, t + 1], 0] + \[Lambda] If[t + 1 < 4, ${glam}[t + 1], 0]))], {t, 0, 3}]`
```

$$
\{0,0,0,0\}
$$

{{< marginnote >}}The TD-error form {{< eqref "eq:tr-lambda-error" >}}, again at every $t$.{{< /marginnote >}}

```js
const tdErr = await wl`Function[{k}, Subscript[R, k + 1] + \[Gamma] If[k + 1 < 4, Subscript[V, k + 1], 0] - Subscript[V, k]]`
await show`Table[Simplify[${glam}[t] - Subscript[V, t] - Sum[(\[Gamma] \[Lambda])^(k - t) ${tdErr}[k], {k, t, 3}]], {t, 0, 3}]`
```

$$
\{0,0,0,0\}
$$

{{< marginnote >}}The two ends of the family: at $\lambda = 0$ the TD(0) target, at $\lambda = 1$ the Monte Carlo return.{{< /marginnote >}}

```js
await show`{${glam}[0] /. \[Lambda] -> 0, Expand[${glam}[0] /. \[Lambda] -> 1]}`
```

$$
\bigl(G_0^\lambda\big|_{\lambda=0},\ G_0^\lambda\big|_{\lambda=1}\bigr) = \left\{R_1+\gamma  V_1,R_1+\gamma  R_2+\gamma ^2 R_3+\gamma ^3 R_4\right\}
$$

## TD($\lambda$) {#sec:tr-td-lambda}

**TD($\lambda$)**{{< index "TD(lambda)" >}} replaces the forward view by a backward one. It keeps an **eligibility trace**{{< index "eligibility trace" >}}, reset at the start of each episode, incremented by the value gradient and decaying by $\gamma\lambda$,

$$
\mathbf{z}_{-1} = \mathbf{0}, \qquad \mathbf{z}_t = \gamma\lambda\,\mathbf{z}_{t-1} + \nabla\hat v(S_t, \mathbf{w}_t), \label{eq:tr-accumulating}
$$

and moves the weights at every step along the trace, in proportion to the current TD error, $\mathbf{w}_{t+1} = \mathbf{w}_t + \alpha\delta_t\mathbf{z}_t$. This is the **accumulating trace**{{< index "eligibility trace!accumulating" >}}; with linear features $\mathbf{z}_t$ is simply a decaying sum of past feature vectors.

{{< thm kind="algorithm" note="Semi-gradient TD($\lambda$)" label="alg:tr-td-lambda" >}}
**Input:** the policy $\pi$ to evaluate; a differentiable $\hat v(s, \mathbf{w})$ with $\hat v(\text{terminal}, \cdot) = 0$. **Parameters:** step size $\alpha > 0$, trace decay $\lambda \in [0, 1]$. **Initialize:** $\mathbf{w} \in \mathbb{R}^d$ arbitrarily.

Loop for each episode:

1. Initialize $S$; $\mathbf{z} \leftarrow \mathbf{0}$.
2. Loop for each step until $S'$ is terminal:
   - choose $A \sim \pi(\cdot \mid S)$, take it, observe $R, S'$;
   - $\mathbf{z} \leftarrow \gamma\lambda\,\mathbf{z} + \nabla\hat v(S, \mathbf{w})$;
   - $\delta \leftarrow R + \gamma\hat v(S', \mathbf{w}) - \hat v(S, \mathbf{w})$;
   - $\mathbf{w} \leftarrow \mathbf{w} + \alpha\,\delta\,\mathbf{z}$; $S \leftarrow S'$.
{{< /thm >}}

At $\lambda = 0$ the trace is the current gradient and TD($\lambda$) is semi-gradient TD(0), hence the name. At $\lambda = 1$ the credit given to a state $k$ steps back falls by $\gamma^k$, exactly the discount that the reward $R_{t+1}$ inside $\delta_t$ deserves in that state's return; TD(1) is an incremental, online implementation of Monte Carlo that works for continuing tasks too and learns from an episode while it is still running.

### The Forward and the Backward View Agree Offline {#sec:tr-equivalence}

The link between the two views is an exchange of the order of summation.

{{< theorem note="Offline equivalence of TD($\lambda$) and the $\lambda$-return algorithm" label="thm:tr-offline-equivalence" >}}
Suppose that during an episode the weights are held fixed at $\mathbf{w}$, the TD($\lambda$) increments $\alpha\delta_t\mathbf{z}_t$ being accumulated and applied only at the end. Then the total TD($\lambda$) update equals the total update of the offline $\lambda$-return algorithm computed with the same fixed $\mathbf{w}$:

$$
\sum_{t=0}^{T-1}\alpha\,\delta_t\,\mathbf{z}_t = \sum_{t=0}^{T-1}\alpha\bigl[G_t^\lambda - \hat v(S_t, \mathbf{w})\bigr]\nabla\hat v(S_t, \mathbf{w}).
$$
{{< /theorem >}}

{{< proof >}}
With $\mathbf{w}$ fixed, $\mathbf{z}_t = \sum_{k=0}^{t}(\gamma\lambda)^{t-k}\nabla\hat v(S_k, \mathbf{w})$. Hence

$$
\begin{aligned}
\sum_{t=0}^{T-1}\delta_t\mathbf{z}_t &= \sum_{t=0}^{T-1}\sum_{k=0}^{t}(\gamma\lambda)^{t-k}\delta_t\,\nabla\hat v(S_k, \mathbf{w}) \\
&= \sum_{k=0}^{T-1}\nabla\hat v(S_k, \mathbf{w})\sum_{t=k}^{T-1}(\gamma\lambda)^{t-k}\delta_t \\
&= \sum_{k=0}^{T-1}\bigl[G_k^\lambda - \hat v(S_k, \mathbf{w})\bigr]\nabla\hat v(S_k, \mathbf{w}),
\end{aligned}
$$

where the last step is {{< eqref "eq:tr-lambda-error" >}}.
{{< /proof >}}

Online, the weights do change within the episode, and the equivalence becomes approximate, with an error of order $\alpha^2$ per episode. For small step sizes TD($\lambda$) and the offline $\lambda$-return algorithm are practically indistinguishable; for large ones TD($\lambda$) is markedly worse and can become unstable, because a state's value is adjusted repeatedly with stale TD errors. {{< xref "sec:tr-true-online" "full" >}} removes this defect.

{{< marginnote >}}Offline equivalence on a three-step episode with arbitrary linear features $\mathbf{x}_t \in \mathbb{R}^2$ and fixed weights: backward minus forward total update.{{< /marginnote >}}

```js
const xsT = await wl`Table[If[t < 3, {Subscript[x, t, 1], Subscript[x, t, 2]}, {0, 0}], {t, 0, 3}]`
const wFix = await wl`{Subscript[w, 1], Subscript[w, 2]}`
await show`Module[{v, d, z, gl, back, fwd}, v = Function[t, ${wFix} . ${xsT}[[t + 1]]]; d = Function[t, Subscript[R, t + 1] + \[Gamma] v[t + 1] - v[t]]; z = Function[t, Sum[(\[Gamma] \[Lambda])^(t - k) ${xsT}[[k + 1]], {k, 0, t}]]; gl = Function[t, (1 - \[Lambda]) Sum[\[Lambda]^(n - 1) (Sum[\[Gamma]^(j - 1) Subscript[R, t + j], {j, 1, n}] + \[Gamma]^n v[t + n]), {n, 1, 2 - t}] + \[Lambda]^(2 - t) Sum[\[Gamma]^(j - 1) Subscript[R, t + j], {j, 1, 3 - t}]]; back = Sum[\[Alpha] d[t] z[t], {t, 0, 2}]; fwd = Sum[\[Alpha] (gl[t] - v[t]) ${xsT}[[t + 1]], {t, 0, 2}]; Simplify[back - fwd]]`
```

$$
\{0,0\}
$$

### What TD($\lambda$) Converges To {#sec:tr-bound}

On-policy linear TD($\lambda$) converges with probability one under the usual step-size conditions, to a weight vector $\mathbf{w}_\lambda$ that depends on $\lambda$. It is the fixed point of a projected operator. Define the **TD($\lambda$) operator**{{< index "TD(lambda) operator" >}} as the $\lambda$-mixture of iterated Bellman operators,

$$
\begin{aligned}
\mathbf{T}^{(\lambda)}\mathbf{v} &\doteq (1 - \lambda)\sum_{n=0}^\infty\lambda^n\mathbf{B}_\pi^{n+1}\mathbf{v}, \\
\mathbf{T}^{(\lambda)}\mathbf{u} - \mathbf{T}^{(\lambda)}\mathbf{v} &= \mathbf{P}^{(\lambda)}(\mathbf{u} - \mathbf{v}), \\
\mathbf{P}^{(\lambda)} &= (1 - \lambda)\sum_{n=0}^\infty\lambda^n\gamma^{n+1}\mathbf{P}_\pi^{n+1}.
\end{aligned}
$$

Then $\mathbf{X}\mathbf{w}_\lambda = \Pi\mathbf{T}^{(\lambda)}\mathbf{X}\mathbf{w}_\lambda$, with $\Pi$ the $\mu$-projection of {{< xref "sec:off-geometry" "full" >}}.{{< cite "tsitsiklis1997" >}}

{{< theorem note="Error bound for linear TD($\lambda$)" label="thm:tr-td-lambda-bound" >}}
On-policy, with $\mu$ the stationary distribution of $\pi$ and $\gamma < 1$, let $\kappa = \gamma(1 - \lambda)/(1 - \gamma\lambda)$. Then

$$
\overline{\mathrm{VE}}(\mathbf{w}_\lambda) \le \frac{1}{1 - \kappa^2}\min_\mathbf{w}\overline{\mathrm{VE}}(\mathbf{w}) \le \frac{1 - \gamma\lambda}{1 - \gamma}\min_\mathbf{w}\overline{\mathrm{VE}}(\mathbf{w}).
$$
{{< /theorem >}}

{{< proof >}}
Stationarity gives $\lVert\mathbf{P}_\pi\mathbf{v}\rVert_\mu \le \lVert\mathbf{v}\rVert_\mu$ (Jensen's inequality row by row, then $\mu^\top\mathbf{P}_\pi = \mu^\top$), so $\lVert\mathbf{P}^{(\lambda)}\mathbf{v}\rVert_\mu \le (1 - \lambda)\sum_n\lambda^n\gamma^{n+1}\lVert\mathbf{v}\rVert_\mu = \kappa\lVert\mathbf{v}\rVert_\mu$: $\mathbf{T}^{(\lambda)}$ is a $\kappa$-contraction with fixed point $v_\pi$, and so is $\Pi\mathbf{T}^{(\lambda)}$, since $\Pi$ is non-expansive. Write $\mathbf{v}_\lambda = \mathbf{X}\mathbf{w}_\lambda$. The vector $\mathbf{v}_\lambda - \Pi v_\pi$ lies in the subspace and $\Pi v_\pi - v_\pi$ is $\mu$-orthogonal to it, so by Pythagoras

$$
\begin{aligned}
\lVert\mathbf{v}_\lambda - v_\pi\rVert_\mu^2 &= \lVert\Pi\mathbf{T}^{(\lambda)}\mathbf{v}_\lambda - \Pi\mathbf{T}^{(\lambda)}v_\pi\rVert_\mu^2 + \lVert\Pi v_\pi - v_\pi\rVert_\mu^2 \\
&\le \kappa^2\lVert\mathbf{v}_\lambda - v_\pi\rVert_\mu^2 + \lVert\Pi v_\pi - v_\pi\rVert_\mu^2 .
\end{aligned}
$$

Rearranging gives the first inequality, since $\lVert\Pi v_\pi - v_\pi\rVert_\mu^2 = \min_\mathbf{w}\overline{\mathrm{VE}}(\mathbf{w})$. The second follows from $1/(1 - \kappa^2) \le 1/(1 - \kappa)$ and $1 - \kappa = (1 - \gamma)/(1 - \gamma\lambda)$.
{{< /proof >}}

At $\lambda = 0$ this is the bound of {{< xref "thm:vfa-td-bound" "full" >}}; as $\lambda \to 1$ it tends to the Monte Carlo optimum. Yet in practice $\lambda = 1$ is rarely the best choice: the bound is about the limit, while the speed of learning, which bootstrapping improves, usually matters more.

{{< marginnote >}}The contraction factor of $\mathbf{T}^{(\lambda)}$ along an eigenvalue $p$ of $\mathbf{P}_\pi$: summing the series gives $\gamma(1 - \lambda)p/(1 - \gamma\lambda p)$, and $\kappa$ at $p = 1$.{{< /marginnote >}}

```js
const serP = await show`Assuming[0 < \[Gamma] < 1 && 0 <= \[Lambda] <= 1 && 0 < p <= 1, Simplify[Sum[(1 - \[Lambda]) \[Lambda]^n \[Gamma]^(n + 1) p^(n + 1), {n, 0, Infinity}]]]`
```

$$
(1-\lambda)\sum_{n \ge 0}\lambda^n\gamma^{n+1}p^{n+1} = \frac{p \gamma  (-1+\lambda )}{-1+p \gamma  \lambda }
$$

{{< marginnote >}}The gap between the book's factor $(1 - \gamma\lambda)/(1 - \gamma)$ and the sharper $1/(1 - \kappa^2)$ is a nonnegative rational function.{{< /marginnote >}}

```js
const kap = await wl`${serP} /. p -> 1`
await show`Factor[(1 - \[Gamma] \[Lambda])/(1 - \[Gamma]) - 1/(1 - ${kap}^2)]`
```

$$
\frac{1-\gamma\lambda}{1-\gamma} - \frac{1}{1-\kappa^2} = \frac{\gamma  (-1+\lambda ) (-1+\gamma  \lambda )}{(-1+\gamma ) (-1-\gamma +2 \gamma  \lambda )}
$$

## Truncated $\lambda$-returns and Redoing Updates {#sec:tr-truncated}

The offline $\lambda$-return is known only at the end of the episode, and never in a continuing task. Its dependence on distant rewards fades like $(\gamma\lambda)^n$, so it is natural to truncate it at a horizon $h$, giving the residual weight to the longest available $n$-step return:

$$
G_{t:h}^\lambda \doteq (1 - \lambda)\sum_{n=1}^{h-t-1}\lambda^{n-1}G_{t:t+n} + \lambda^{h-t-1}G_{t:h}, \qquad 0 \le t < h \le T. \label{eq:tr-truncated}
$$

**Truncated TD($\lambda$)**{{< index "truncated TD(lambda)" >}} updates $\mathbf{w}$ toward $G_{t:t+n}^\lambda$ with an $n$-step delay, like the methods of {{< xref "ch:nstep" "full" >}}, but with all $k$-step returns, $k \le n$, mixed geometrically. It is cheap because the truncated return is again a sum of TD errors, now with each TD error using the weights current at its time ({{< xref "ex:tr-truncated" "full" >}}).

Truncation forces a compromise: a long horizon approximates the $\lambda$-return well, a short one lets updates influence behavior sooner. The **online $\lambda$-return algorithm**{{< index "lambda-return algorithm!online" >}} avoids it by brute force. Whenever the horizon advances from $h - 1$ to $h$, it *redoes* every update of the episode so far, from the initial weights, with the new, better targets:

$$
\mathbf{w}_{t+1}^h = \mathbf{w}_t^h + \alpha\bigl[G_{t:h}^\lambda - \hat v(S_t, \mathbf{w}_t^h)\bigr]\nabla\hat v(S_t, \mathbf{w}_t^h), \label{eq:tr-online-lambda}
$$

for $0 \le t < h$, starting each row from $\mathbf{w}_0^h = \mathbf{w}_0$; its output is the diagonal $\mathbf{w}_h \doteq \mathbf{w}_h^h$, which is also the weight vector the truncated returns bootstrap from. It is fully online, it uses only data available at time $h$, and at the end of the episode it is at least as good as the offline algorithm, because its bootstrapping weights have received more informative updates. Its only defect is cost: $O(h)$ updates at step $h$.

## True Online TD($\lambda$) {#sec:tr-true-online}

For linear approximation, $\hat v(s, \mathbf{w}) = \mathbf{w}^\top\mathbf{x}(s)$, the diagonal of the online $\lambda$-return algorithm can be computed exactly with $O(d)$ work per step. The result is **true online TD($\lambda$)**{{< index "true online TD(lambda)" >}},{{< cite "vanseijen2014,vanseijen2016" >}}

$$
\begin{aligned}
\mathbf{w}_{t+1} &= \mathbf{w}_t + \alpha\delta_t\mathbf{z}_t + \alpha\bigl(\mathbf{w}_t^\top\mathbf{x}_t - \mathbf{w}_{t-1}^\top\mathbf{x}_t\bigr)(\mathbf{z}_t - \mathbf{x}_t), \\
\mathbf{z}_t &= \gamma\lambda\,\mathbf{z}_{t-1} + \bigl(1 - \alpha\gamma\lambda\,\mathbf{z}_{t-1}^\top\mathbf{x}_t\bigr)\mathbf{x}_t, \label{eq:tr-dutch}
\end{aligned}
$$

with $\delta_t$ as in TD($\lambda$). The trace in {{< eqref "eq:tr-dutch" >}} is the **dutch trace**{{< index "eligibility trace!dutch" >}}. Compared with the accumulating trace, the increment $\mathbf{x}_t$ is reduced along the direction in which the trace already points, $\mathbf{z}_t = (\mathbf{I} - \alpha\,\mathbf{x}_t\mathbf{x}_t^\top)\gamma\lambda\mathbf{z}_{t-1} + \mathbf{x}_t$: the matrix $\mathbf{I} - \alpha\mathbf{x}_t\mathbf{x}_t^\top$ is exactly what one LMS step on $\mathbf{x}_t$ does to the weights, so the trace already knows that the earlier contributions will be partly overwritten. The older **replacing trace**{{< index "eligibility trace!replacing" >}}, defined for binary features by $z_{i,t} = 1$ if $x_{i,t} = 1$ and $z_{i,t} = \gamma\lambda z_{i,t-1}$ otherwise, is a crude version of the same idea ({{< xref "ex:tr-replacing" "full" >}}).

{{< thm kind="algorithm" note="True online TD($\lambda$)" label="alg:tr-true-online" >}}
**Input:** $\pi$; features $\mathbf{x}(\cdot)$ with $\mathbf{x}(\text{terminal}) = \mathbf{0}$. **Parameters:** $\alpha > 0$, $\lambda \in [0, 1]$. **Initialize:** $\mathbf{w} \in \mathbb{R}^d$.

Loop for each episode:

1. Initialize $S$, $\mathbf{x} \leftarrow \mathbf{x}(S)$, $\mathbf{z} \leftarrow \mathbf{0}$, $V_{\text{old}} \leftarrow 0$.
2. Loop for each step until $\mathbf{x}' = \mathbf{0}$:
   - choose $A \sim \pi(\cdot \mid S)$, observe $R$ and $\mathbf{x}' = \mathbf{x}(S')$;
   - $V \leftarrow \mathbf{w}^\top\mathbf{x}$, $V' \leftarrow \mathbf{w}^\top\mathbf{x}'$, $\delta \leftarrow R + \gamma V' - V$;
   - $\mathbf{z} \leftarrow \gamma\lambda\,\mathbf{z} + (1 - \alpha\gamma\lambda\,\mathbf{z}^\top\mathbf{x})\,\mathbf{x}$;
   - $\mathbf{w} \leftarrow \mathbf{w} + \alpha(\delta + V - V_{\text{old}})\,\mathbf{z} - \alpha(V - V_{\text{old}})\,\mathbf{x}$;
   - $V_{\text{old}} \leftarrow V'$, $\mathbf{x} \leftarrow \mathbf{x}'$.
{{< /thm >}}

The update of $\mathbf{w}$ in the box is {{< eqref "eq:tr-dutch" >}} rearranged: $V_{\text{old}}$ is $\mathbf{w}_{t-1}^\top\mathbf{x}_t$, saved at the previous step. Memory is that of TD($\lambda$), and the cost per step grows by one inner product.

{{< theorem note="Equivalence of true online TD($\lambda$) and the online $\lambda$-return algorithm" label="thm:tr-true-online" >}}
For linear function approximation, the weight vectors $\mathbf{w}_t$ produced by {{< xref "alg:tr-true-online" "full" >}} coincide, for every $t \le T$, with the diagonal $\mathbf{w}_t^t$ of the online $\lambda$-return algorithm {{< eqref "eq:tr-online-lambda" >}}.
{{< /theorem >}}

The general proof (van Seijen et al., appendix) finds a recursion for $\mathbf{w}_{t+1}^{t+1} - \mathbf{w}_t^t$ by comparing two consecutive rows of the triangle $\{\mathbf{w}_k^h\}$ and expressing their difference through a trace. Rather than reproduce it, we verify the theorem symbolically. The script below runs the online $\lambda$-return algorithm literally, redoing all updates at each horizon and bootstrapping from the diagonal, and runs true online TD($\lambda$) on the same three-step episode with arbitrary features $\mathbf{x}_0, \mathbf{x}_1, \mathbf{x}_2 \in \mathbb{R}^2$, rewards, step size and initial weights.

{{< marginnote >}}The online $\lambda$-return algorithm, literally: for each horizon $h$, redo all updates from $\mathbf{w}_0$ with targets $G^\lambda_{t:h}$ that bootstrap from the diagonal weights; return the diagonal. The display checks the first row: at horizon $1$ the algorithm makes exactly one TD(0) step.{{< /marginnote >}}

```js
const xsO = await wl`{{Subscript[x, 0, 1], Subscript[x, 0, 2]}, {Subscript[x, 1, 1], Subscript[x, 1, 2]}, {Subscript[x, 2, 1], Subscript[x, 2, 2]}, {0, 0}}`
const w0O = await wl`{Subscript[w, 1], Subscript[w, 2]}`
const onlineDiag = await wl`Fold[Function[{diag, h}, With[{gn = Function[{t, n}, Sum[\[Gamma]^(j - 1) Subscript[R, t + j], {j, 1, n}] + If[t + n < 3, \[Gamma]^n diag[[t + n]] . ${xsO}[[t + n + 1]], 0]]}, With[{gl = Function[{t}, (1 - \[Lambda]) Sum[\[Lambda]^(n - 1) gn[t, n], {n, 1, h - t - 1}] + \[Lambda]^(h - t - 1) gn[t, h - t]]}, Append[diag, Expand[Fold[Function[{w, t}, w + \[Alpha] (gl[t] - w . ${xsO}[[t + 1]]) ${xsO}[[t + 1]]], ${w0O}, Range[0, h - 1]]]]]]], {${w0O}}, {1, 2, 3}]`
await show`Simplify[${onlineDiag}[[2]] - (${w0O} + \[Alpha] (Subscript[R, 1] + \[Gamma] ${w0O} . ${xsO}[[2]] - ${w0O} . ${xsO}[[1]]) ${xsO}[[1]])]`
```

$$
\{0,0\}
$$

{{< marginnote >}}True online TD($\lambda$) of {{< xref "alg:tr-true-online" "full" >}} on the same episode, and the difference of the two weight sequences: identically zero.{{< /marginnote >}}

```js
const trueOnline = await wl`FoldList[Function[{st, t}, Module[{w = st[[1]], z = st[[2]], vo = st[[3]], v, v1, d, zn}, v = w . ${xsO}[[t + 1]]; v1 = w . ${xsO}[[t + 2]]; d = Subscript[R, t + 1] + \[Gamma] v1 - v; zn = \[Gamma] \[Lambda] z + (1 - \[Alpha] \[Gamma] \[Lambda] z . ${xsO}[[t + 1]]) ${xsO}[[t + 1]]; {Expand[w + \[Alpha] (d + v - vo) zn - \[Alpha] (v - vo) ${xsO}[[t + 1]]], zn, v1}]], {${w0O}, {0, 0}, 0}, {0, 1, 2}][[All, 1]]`
await show`Expand[${trueOnline} - ${onlineDiag}]`
```

$$
\left(
\begin{array}{cc}
 0 & 0 \\
 0 & 0 \\
 0 & 0 \\
 0 & 0 \\
\end{array}
\right)
$$

### Dutch Traces in Monte Carlo Learning {#sec:tr-dutch-mc}

Dutch traces are not specific to TD learning: they appear as soon as one implements a forward view efficiently, even with no bootstrapping at all.{{< cite "vanhasselt2015" >}} Take linear gradient Monte Carlo (the LMS rule) on an episode whose only reward $G$ arrives at the end, with $\gamma = 1$:

$$
\mathbf{w}_{t+1} = \mathbf{w}_t + \alpha\bigl(G - \mathbf{w}_t^\top\mathbf{x}_t\bigr)\mathbf{x}_t, \qquad 0 \le t < T.
$$

Nothing can be done before $G$ is known, and the obvious implementation stores all $T$ feature vectors and spends $O(Td)$ at the end. Writing the update as $\mathbf{w}_{t+1} = \mathbf{F}_t\mathbf{w}_t + \alpha G\mathbf{x}_t$ with the **fading matrix** $\mathbf{F}_t = \mathbf{I} - \alpha\mathbf{x}_t\mathbf{x}_t^\top$ reveals a better way.

{{< proposition note="Dutch traces for Monte Carlo" label="prop:tr-dutch-mc" >}}
Let $\mathbf{a}_{-1} = \mathbf{w}_0$, $\mathbf{z}_{-1} = \mathbf{0}$ and, for $0 \le t < T$,

$$
\mathbf{a}_t = \mathbf{a}_{t-1} - \alpha\,\mathbf{x}_t\mathbf{x}_t^\top\mathbf{a}_{t-1}, \qquad
\mathbf{z}_t = \mathbf{z}_{t-1} + \bigl(1 - \alpha\,\mathbf{z}_{t-1}^\top\mathbf{x}_t\bigr)\mathbf{x}_t. \label{eq:tr-dutch-mc}
$$

Then the final LMS weights are $\mathbf{w}_T = \mathbf{a}_{T-1} + \alpha G\,\mathbf{z}_{T-1}$, computed with $O(d)$ work and memory per step.
{{< /proposition >}}

{{< proof >}}
Unrolling $\mathbf{w}_{t+1} = \mathbf{F}_t\mathbf{w}_t + \alpha G\mathbf{x}_t$ gives $\mathbf{w}_T = \mathbf{F}_{T-1}\cdots\mathbf{F}_0\mathbf{w}_0 + \alpha G\sum_{k=0}^{T-1}\mathbf{F}_{T-1}\cdots\mathbf{F}_{k+1}\mathbf{x}_k$. The first term is $\mathbf{a}_{T-1}$, because $\mathbf{a}_t = \mathbf{F}_t\mathbf{a}_{t-1}$. Call the sum $\mathbf{z}_{T-1}$; splitting off its last term, $\mathbf{z}_t = \mathbf{F}_t\mathbf{z}_{t-1} + \mathbf{x}_t = \mathbf{z}_{t-1} - \alpha\mathbf{x}_t(\mathbf{x}_t^\top\mathbf{z}_{t-1}) + \mathbf{x}_t$, which is {{< eqref "eq:tr-dutch-mc" >}}.
{{< /proof >}}

This $\mathbf{z}_t$ is the dutch trace {{< eqref "eq:tr-dutch" >}} with $\gamma\lambda = 1$.{{< sidenote >}}Sutton and Barto define $\mathbf{a}_t \doteq \mathbf{F}_t\mathbf{F}_{t-1}\cdots\mathbf{F}_0\mathbf{w}_0$ but initialize $\mathbf{a}_0 = \mathbf{w}_0$ and apply the recursion $\mathbf{a}_t = \mathbf{F}_t\mathbf{a}_{t-1}$ only for $1 \le t < T$. That produces $\mathbf{F}_{T-1}\cdots\mathbf{F}_1\mathbf{w}_0$, without the factor $\mathbf{F}_0$. Their own definition gives $\mathbf{a}_0 = \mathbf{F}_0\mathbf{w}_0 = \mathbf{w}_0 - \alpha\mathbf{x}_0\mathbf{x}_0^\top\mathbf{w}_0$, or equivalently the start $\mathbf{a}_{-1} = \mathbf{w}_0$ used in the proposition. The two coincide when $\mathbf{x}_0^\top\mathbf{w}_0 = 0$, in particular for the usual $\mathbf{w}_0 = \mathbf{0}$; the second check below gives the error otherwise.{{< /sidenote >}} Eligibility traces, it seems, are what any efficient implementation of a long-horizon prediction needs, TD or not.

{{< marginnote >}}LMS run to the end of a three-step episode versus the dutch-trace recursion {{< eqref "eq:tr-dutch-mc" >}}, with arbitrary $\mathbf{x}_t \in \mathbb{R}^2$: the difference vanishes.{{< /marginnote >}}

```js
const lms = await wl`Fold[Function[{w, t}, w + \[Alpha] (G - w . ${xsO}[[t + 1]]) ${xsO}[[t + 1]]], ${w0O}, {0, 1, 2}]`
const dutchMC = await wl`Fold[Function[{st, t}, {st[[1]] - \[Alpha] ${xsO}[[t + 1]] (${xsO}[[t + 1]] . st[[1]]), st[[2]] + (1 - \[Alpha] st[[2]] . ${xsO}[[t + 1]]) ${xsO}[[t + 1]]}], {${w0O}, {0, 0}}, {0, 1, 2}]`
await show`Expand[${lms} - (${dutchMC}[[1]] + \[Alpha] G ${dutchMC}[[2]])]`
```

$$
\{0,0\}
$$

{{< marginnote >}}The same comparison with the start $\mathbf{a}_0 = \mathbf{w}_0$ and the recursion run only for $t = 1, 2$: the result misses $\mathbf{F}_2\mathbf{F}_1(\mathbf{F}_0 - \mathbf{I})\mathbf{w}_0$, whose first-order term in $\alpha$ is $-\alpha\mathbf{x}_0(\mathbf{x}_0^\top\mathbf{w}_0)$, shown here.{{< /marginnote >}}

```js
const aBook = await wl`Fold[Function[{a, t}, a - \[Alpha] ${xsO}[[t + 1]] (${xsO}[[t + 1]] . a)], ${w0O}, {1, 2}]`
await show`Map[Factor, Normal[Series[${lms} - (${aBook} + \[Alpha] G ${dutchMC}[[2]]), {\[Alpha], 0, 1}]]]`
```

$$
\begin{aligned}
&\Bigl[\mathbf{w}_3 - \bigl(\mathbf{a}^{\text{book}}_2 + \alpha G\mathbf{z}_2\bigr)\Bigr]_{O(\alpha)} \\
&\quad = \left\{-\alpha  x_{0,1} \left(w_1 x_{0,1}+w_2 x_{0,2}\right),-\alpha  x_{0,2} \left(w_1 x_{0,1}+w_2 x_{0,2}\right)\right\}
\end{aligned}
$$

## Sarsa($\lambda$) {#sec:tr-sarsa}

For action values everything carries over with $\hat q(s, a, \mathbf{w})$ in place of $\hat v(s, \mathbf{w})$, the action-value $n$-step returns $G_{t:t+n} = R_{t+1} + \dots + \gamma^n\hat q(S_{t+n}, A_{t+n}, \mathbf{w}_{t+n-1})$, and state–action features $\mathbf{x}_t = \mathbf{x}(S_t, A_t)$. **Sarsa($\lambda$)**{{< index "Sarsa(lambda)" >}} is TD($\lambda$) with

$$
\begin{aligned}
\delta_t &= R_{t+1} + \gamma\hat q(S_{t+1}, A_{t+1}, \mathbf{w}_t) - \hat q(S_t, A_t, \mathbf{w}_t), \\
\mathbf{z}_t &= \gamma\lambda\,\mathbf{z}_{t-1} + \nabla\hat q(S_t, A_t, \mathbf{w}_t).
\end{aligned}
$$

The advantage over one-step and $n$-step control is easy to see in a gridworld where the only reward is at the goal. When it is reached, one-step Sarsa raises the value of the last action only, and $n$-step Sarsa the last $n$ equally; Sarsa($\lambda$) raises every action of the episode, fading with distance from the goal, which is usually the right credit assignment. With tile coding the features are binary and the loops over active features make each step cheap; with the true online construction one obtains the following algorithm, which on Mountain Car outperforms Sarsa($\lambda$) with accumulating and with replacing traces.

{{< thm kind="algorithm" note="True online Sarsa($\lambda$)" label="alg:tr-true-online-sarsa" >}}
**Input:** features $\mathbf{x}(s, a)$ with $\mathbf{x}(\text{terminal}, \cdot) = \mathbf{0}$; a policy $\pi$, or $\varepsilon$-greedy selection with respect to $\hat q$ for control. **Parameters:** $\alpha > 0$, $\lambda \in [0, 1]$. **Initialize:** $\mathbf{w} \in \mathbb{R}^d$.

Loop for each episode:

1. Initialize $S$; choose $A$ from $S$; $\mathbf{x} \leftarrow \mathbf{x}(S, A)$, $\mathbf{z} \leftarrow \mathbf{0}$, $Q_{\text{old}} \leftarrow 0$.
2. Loop for each step until $S'$ is terminal:
   - take $A$, observe $R, S'$; choose $A'$ from $S'$; $\mathbf{x}' \leftarrow \mathbf{x}(S', A')$;
   - $Q \leftarrow \mathbf{w}^\top\mathbf{x}$, $Q' \leftarrow \mathbf{w}^\top\mathbf{x}'$, $\delta \leftarrow R + \gamma Q' - Q$;
   - $\mathbf{z} \leftarrow \gamma\lambda\,\mathbf{z} + (1 - \alpha\gamma\lambda\,\mathbf{z}^\top\mathbf{x})\,\mathbf{x}$;
   - $\mathbf{w} \leftarrow \mathbf{w} + \alpha(\delta + Q - Q_{\text{old}})\,\mathbf{z} - \alpha(Q - Q_{\text{old}})\,\mathbf{x}$;
   - $Q_{\text{old}} \leftarrow Q'$, $\mathbf{x} \leftarrow \mathbf{x}'$, $A \leftarrow A'$.
{{< /thm >}}

## Variable $\lambda$ and $\gamma$ {#sec:tr-variable}

The last generalization of the forward view lets bootstrapping and discounting vary from step to step: $\lambda_t \doteq \lambda(S_t, A_t)$ and $\gamma_t \doteq \gamma(S_t)$. The function $\gamma : \mathcal{S} \to [0, 1]$ is a **termination function**{{< index "termination function" >}}, and it changes the problem, since the return becomes

$$
G_t \doteq R_{t+1} + \gamma_{t+1}G_{t+1} = \sum_{k=t}^\infty\Bigl(\prod_{i=t+1}^{k}\gamma_i\Bigr)R_{k+1}. \label{eq:tr-general-return}
$$

A terminal state is now just a state with $\gamma(s) = 0$ that transitions to the start distribution, so episodic and discounted continuing tasks become one stream of experience; pseudo-termination, predicting a quantity without altering the flow of the process, is included. Varying $\lambda$, on the other hand, changes only the solution method: how much to trust the estimate at each state. The state-based $\lambda$-return generalizes {{< eqref "eq:tr-lambda-recursion" >}} to

$$
G_t^{\lambda s} \doteq R_{t+1} + \gamma_{t+1}\bigl((1 - \lambda_{t+1})\hat v(S_{t+1}, \mathbf{w}_t) + \lambda_{t+1}G_{t+1}^{\lambda s}\bigr), \label{eq:tr-lambda-s}
$$

and the action-based one either bootstraps from $\hat q(S_{t+1}, A_{t+1}, \mathbf{w}_t)$ (Sarsa form) or from $\bar V_t(S_{t+1}) \doteq \sum_a\pi(a \mid S_{t+1})\hat q(S_{t+1}, a, \mathbf{w}_t)$ (Expected Sarsa form). Watkins already noted that cutting a return at a chosen time amounts to setting $\lambda = 0$ there.

## Off-policy Traces with Control Variates {#sec:tr-offpolicy}

For full $\lambda$-returns there is no practical way to apply importance sampling to the whole return; instead the ratio is applied per decision, with the **control variate**{{< index "control variate" >}} of {{< xref "ch:nstep" "full" >}}:

$$
\begin{aligned}
G_t^{\lambda s} \doteq{} &\rho_t\Bigl(R_{t+1} + \gamma_{t+1}\bigl((1 - \lambda_{t+1})\hat v(S_{t+1}, \mathbf{w}_t) + \lambda_{t+1}G_{t+1}^{\lambda s}\bigr)\Bigr) \\
&+ (1 - \rho_t)\hat v(S_t, \mathbf{w}_t). \label{eq:tr-offpolicy-return}
\end{aligned}
$$

The added term $(1 - \rho_t)\hat v(S_t)$ has expectation zero under $b$, because $\mathbb{E}_b[\rho_t \mid S_t] = 1$; it changes nothing on average but cancels much of the variance when $\rho_t$ is far from one: if $\rho_t = 0$ the target is the current estimate and no update occurs. For a fixed value function, with $\delta_t^s = R_{t+1} + \gamma_{t+1}\hat v(S_{t+1}) - \hat v(S_t)$, the same telescoping as in {{< xref "prop:tr-lambda-recursion" "full" >}} gives

$$
G_t^{\lambda s} = \hat v(S_t) + \rho_t\sum_{k=t}^\infty\delta_k^s\prod_{i=t+1}^{k}\gamma_i\lambda_i\rho_i, \label{eq:tr-offpolicy-sum}
$$

approximately when the weights change. Summing the forward-view updates over time and exchanging the sums, exactly as in {{< xref "thm:tr-offline-equivalence" "full" >}},

$$
\sum_t\rho_t\nabla\hat v(S_t)\sum_{k \ge t}\delta_k^s\prod_{i=t+1}^k\gamma_i\lambda_i\rho_i
= \sum_k\delta_k^s\underbrace{\sum_{t \le k}\rho_t\nabla\hat v(S_t)\prod_{i=t+1}^k\gamma_i\lambda_i\rho_i}_{\mathbf{z}_k},
$$

and the bracketed sum obeys a one-step recursion, the general accumulating trace

$$
\mathbf{z}_t = \rho_t\bigl(\gamma_t\lambda_t\mathbf{z}_{t-1} + \nabla\hat v(S_t, \mathbf{w}_t)\bigr). \label{eq:tr-offpolicy-trace}
$$

With $\mathbf{w}_{t+1} = \mathbf{w}_t + \alpha\delta_t^s\mathbf{z}_t$ this is TD($\lambda$) for on- or off-policy data; with $\rho_t \equiv 1$ it is {{< xref "alg:tr-td-lambda" "full" >}}. For action values, starting from the Expected Sarsa form, $G_t^{\lambda a} = R_{t+1} + \gamma_{t+1}\bigl(\bar V_t(S_{t+1}) + \lambda_{t+1}\rho_{t+1}[G_{t+1}^{\lambda a} - \hat q(S_{t+1}, A_{t+1}, \mathbf{w}_t)]\bigr)$, the same steps give the TD error $\delta_t^a = R_{t+1} + \gamma_{t+1}\bar V_t(S_{t+1}) - \hat q(S_t, A_t, \mathbf{w}_t)$ and the trace

$$
\mathbf{z}_t = \gamma_t\lambda_t\rho_t\,\mathbf{z}_{t-1} + \nabla\hat q(S_t, A_t, \mathbf{w}_t), \label{eq:tr-offpolicy-trace-q}
$$

an off-policy **Expected Sarsa($\lambda$)**. Two caveats. At $\lambda = 1$ these methods are related to Monte Carlo only in expectation, not episode by episode: they make irrevocable updates along the way, whereas an importance-sampled Monte Carlo update would be canceled entirely by a later zero ratio. Provisional-weight methods, PTD($\lambda$) and PQ($\lambda$), restore an exact equivalence. And for $\lambda < 1$ all of them bootstrap off-policy with function approximation: the deadly triad of {{< xref "sec:off-deadly-triad" "full" >}} applies. Off-policy traces correct the targets, not the distribution of updates.

{{< marginnote >}}The expansion {{< eqref "eq:tr-offpolicy-sum" >}} is exact for fixed values: an episode of length $3$ with arbitrary ratios $\rho_k$ and constant $\gamma, \lambda$ ($\gamma_3 = 0$ at termination).{{< /marginnote >}}

```js
const gOff = await wl`Function[{t}, Fold[Function[{g, k}, Subscript[\[Rho], k] (Subscript[R, k + 1] + If[k + 1 < 3, \[Gamma] ((1 - \[Lambda]) Subscript[V, k + 1] + \[Lambda] g), 0]) + (1 - Subscript[\[Rho], k]) Subscript[V, k]], 0, Range[2, t, -1]]]`
const dOff = await wl`Function[{k}, Subscript[R, k + 1] + If[k + 1 < 3, \[Gamma] Subscript[V, k + 1], 0] - Subscript[V, k]]`
await show`Table[Simplify[${gOff}[t] - (Subscript[V, t] + Subscript[\[Rho], t] Sum[${dOff}[k] Product[\[Gamma] \[Lambda] Subscript[\[Rho], i], {i, t + 1, k}], {k, t, 2}])], {t, 0, 2}]`
```

$$
\{0,0,0\}
$$

{{< marginnote >}}The control variate costs nothing in expectation: with two actions, $\rho = \pi/b$, action-conditional returns $g_1, g_2$ and any baseline $V$, the behavior expectation of the one-step target is the target-policy expectation.{{< /marginnote >}}

```js
await show`Simplify[Sum[{Subscript[b, 1], 1 - Subscript[b, 1]}[[a]] (({Subscript[\[Pi], 1], 1 - Subscript[\[Pi], 1]}[[a]]/{Subscript[b, 1], 1 - Subscript[b, 1]}[[a]]) {Subscript[g, 1], Subscript[g, 2]}[[a]] + (1 - {Subscript[\[Pi], 1], 1 - Subscript[\[Pi], 1]}[[a]]/{Subscript[b, 1], 1 - Subscript[b, 1]}[[a]]) V), {a, 1, 2}]]`
```

$$
-g_2 \left(-1+\pi _1\right)+g_1 \pi _1
$$

## Watkins's Q($\lambda$) and Tree-Backup($\lambda$) {#sec:tr-qlambda}

**Watkins's Q($\lambda$)**{{< index "Watkins's Q(lambda)" >}} extends Q-learning by decaying the traces normally while greedy actions are taken and cutting them to zero at the first exploratory action, after which the greedy target policy's return no longer applies. **Tree-Backup($\lambda$)**{{< index "Tree-Backup(lambda)" >}}, TB($\lambda$), is the trace version of the tree-backup algorithm of {{< xref "ch:nstep" "full" >}} and, like it, uses no importance sampling. Expanding the Expected Sarsa form of the $\lambda$-return with the tree-backup target,

$$
\begin{aligned}
G_t^{\lambda a} = R_{t+1} + \gamma_{t+1}\Bigl(&\bar V_t(S_{t+1}) \\
&+ \lambda_{t+1}\pi(A_{t+1} \mid S_{t+1})\bigl[G_{t+1}^{\lambda a} - \hat q(S_{t+1}, A_{t+1}, \mathbf{w}_t)\bigr]\Bigr),
\end{aligned}
$$

the derivation of the previous section goes through with $\rho$ replaced by $\pi(A \mid S)$:

$$
\mathbf{z}_t = \gamma_t\lambda_t\,\pi(A_t \mid S_t)\,\mathbf{z}_{t-1} + \nabla\hat q(S_t, A_t, \mathbf{w}_t). \label{eq:tr-tb-trace}
$$

For a greedy target policy $\pi(A_t \mid S_t)$ is $1$ for a greedy action and $0$ otherwise, so {{< eqref "eq:tr-tb-trace" >}} *is* Watkins's trace cutting; TB($\lambda$) is its natural generalization to stochastic target policies, and arguably the true successor of Q-learning. Both are semi-gradient methods and both can diverge with function approximation.

## Stable Off-policy Methods with Traces {#sec:tr-stable}

The Gradient-TD and Emphatic-TD ideas of {{< xref "ch:offpolicy-approx" "full" >}} extend to traces, giving linear off-policy methods with convergence guarantees. With $\delta_t^s$, $\rho_t$ and the trace {{< eqref "eq:tr-offpolicy-trace" >}} (linear case, $\nabla\hat v = \mathbf{x}_t$), and a secondary vector $\mathbf{v}$ with step size $\beta$:

- **GTD($\lambda$)**{{< index "GTD(lambda)" >}}, the trace version of TDC: $\mathbf{w}_{t+1} = \mathbf{w}_t + \alpha\delta_t^s\mathbf{z}_t - \alpha\gamma_{t+1}(1 - \lambda_{t+1})(\mathbf{z}_t^\top\mathbf{v}_t)\mathbf{x}_{t+1}$ and $\mathbf{v}_{t+1} = \mathbf{v}_t + \beta\delta_t^s\mathbf{z}_t - \beta(\mathbf{v}_t^\top\mathbf{x}_t)\mathbf{x}_t$. At $\lambda = 1$ the correction vanishes, as it should: without bootstrapping there is nothing to correct.
- **GQ($\lambda$)**, the action-value analogue, uses $\delta_t^a$, the trace {{< eqref "eq:tr-offpolicy-trace-q" >}} and the target-policy average feature $\bar{\mathbf{x}}_{t+1} = \sum_a\pi(a \mid S_{t+1})\mathbf{x}(S_{t+1}, a)$ in the correction term; with a target policy that is greedy-ish, it is a stable control method.
- **HTD($\lambda$)** adds a second, behavior-policy trace $\mathbf{z}_t^b = \gamma_t\lambda_t\mathbf{z}_{t-1}^b + \mathbf{x}_t$ and corrects with $(\mathbf{z}_t - \mathbf{z}_t^b)^\top\mathbf{v}_t$; when $b = \pi$ the two traces coincide and HTD($\lambda$) *is* TD($\lambda$), keeping its speed and single step size in the on-policy case.
- **Emphatic TD($\lambda$)**{{< index "emphatic TD(lambda)" >}} uses the followon trace $F_t = \rho_{t-1}\gamma_tF_{t-1} + I_t$, the emphasis $M_t = \lambda_tI_t + (1 - \lambda_t)F_t$ and the trace $\mathbf{z}_t = \rho_t(\gamma_t\lambda_t\mathbf{z}_{t-1} + M_t\mathbf{x}_t)$ in the ordinary update $\mathbf{w}_{t+1} = \mathbf{w}_t + \alpha\delta_t\mathbf{z}_t$. It is stable for any state-dependent $\lambda$, which is not true even of on-policy TD($\lambda$), at the price of high variance.

## Choosing $\lambda$ {#sec:tr-practice}

Traces cost little. In the tabular case only the few recently visited states have non-negligible traces, so an implementation can update only those and pay a small multiple of the one-step cost; with function approximation the overhead is roughly a doubling of memory and computation. Empirically, on tasks with many steps per episode, or many steps within the discount horizon, an intermediate $\lambda$ is clearly better than $\lambda = 0$, while $\lambda$ close to $1$ degrades sharply: traces should move TD toward Monte Carlo, not all the way. They are the first line of defense against long-delayed rewards and against partially non-Markov states, where pure bootstrapping is misled by a poor state representation. When data are cheap, as with a fast simulator, the per-sample gain of traces may not pay for their cost, and one-step methods on more data can win.

## Beyond the Book: Off-policy Returns at Scale {#sec:tr-beyond}

The off-policy traces of {{< xref "sec:tr-offpolicy" "full" >}} multiply ratios $\rho_i$ that can be large, and the tree-backup traces multiply probabilities $\pi(A_i \mid S_i)$ that cut learning short even on-policy. The modern answer is to **truncate** the ratios.{{< sidenote >}}**Beyond Sutton and Barto (2018).** Retrace (Munos et al., 2016) appears in the book only as a reference in its variance discussion, and V-trace (Espeholt et al., 2018) postdates it. The JMLR analysis of true online TD (van Seijen et al., 2016) is the source of {{< xref "thm:tr-true-online" "full" >}}.{{< /sidenote >}}

**Retrace($\lambda$).** Munos et al. write many return-based algorithms as one operator with "traces" $c_s \ge 0$,{{< cite "munos2016" >}}

$$
\begin{aligned}
\mathcal{R}Q(x, a) = Q(x, a) + \mathbb{E}_b\Bigl[&\sum_{t \ge 0}\gamma^t\Bigl(\prod_{s=1}^{t}c_s\Bigr) \\
&\times\bigl(r_t + \gamma\,\mathbb{E}_\pi Q(x_{t+1}, \cdot) - Q(x_t, a_t)\bigr)\Bigr],
\end{aligned}
$$

with $c_s = \rho_s$ for importance sampling, $c_s = \lambda\pi(a_s \mid x_s)$ for TB($\lambda$) and $c_s = \lambda$ for the uncorrected Q$^\pi$($\lambda$). **Retrace($\lambda$)**{{< index "Retrace" >}} takes $c_s = \lambda\min\bigl(1, \pi(a_s \mid x_s)/b(a_s \mid x_s)\bigr)$. They show that any traces with $0 \le c_s \le \pi/b$ give a $\gamma$-contraction around $q_\pi$ for arbitrary $b$ (safety), Retrace's traces are never cut on-policy (efficiency) and never exceed one (low variance), and in control, with increasingly greedy $\pi$, the sampled algorithm converges to $q_*$ without the GLIE assumption, which yields as a corollary the first convergence proof of Watkins's Q($\lambda$), open since 1989.

**V-trace.** In the distributed IMPALA architecture, actors run slightly stale policies $b$ and the learner corrects with the **V-trace**{{< index "V-trace" >}} target{{< cite "espeholt2018" >}}

$$
\begin{aligned}
v_s &= V(x_s) + \sum_{t=s}^{s+n-1}\gamma^{t-s}\Bigl(\prod_{i=s}^{t-1}c_i\Bigr)\rho_t\bigl(r_t + \gamma V(x_{t+1}) - V(x_t)\bigr), \\
\rho_t &= \min\Bigl(\bar\rho, \tfrac{\pi(a_t \mid x_t)}{b(a_t \mid x_t)}\Bigr), \qquad c_i = \lambda\min\Bigl(\bar c, \tfrac{\pi(a_i \mid x_i)}{b(a_i \mid x_i)}\Bigr),
\end{aligned}
$$

which is {{< eqref "eq:tr-offpolicy-sum" >}} with two separately clipped ratios. The truncation level $\bar c$ of the trace only affects speed (variance); $\bar\rho$ sets the fixed point, which is the value of the policy $\pi_{\bar\rho}(a \mid x) \propto \min\bigl(\bar\rho\,b(a \mid x), \pi(a \mid x)\bigr)$, between $b$ and $\pi$. On-policy, with $\bar c \ge 1$, V-trace is the ordinary $n$-step (or TD($\lambda$)) target.

**Generalized advantage estimation.** The advantage estimator GAE of policy-gradient methods, $\sum_{l \ge 0}(\gamma\lambda)^l\delta_{t+l}$, is by {{< eqref "eq:tr-lambda-error" >}} exactly the $\lambda$-return error $G_t^\lambda - V(S_t)$ used as an advantage, computed backward over a batch with the recursion $\hat A_t = \delta_t + \gamma\lambda\hat A_{t+1}$, a trace in all but name; it is treated in {{< xref "sec:pg-gae" "full" >}}.

**True online learning.** Van Seijen et al. gave the full proof of {{< xref "thm:tr-true-online" "full" >}}, showed how to derive true online versions from modified forward views, and found true online TD($\lambda$) and Sarsa($\lambda$) faster than their classic versions in many domains and never worse.{{< cite "vanseijen2016" >}}

Every method so far, with or without traces, has learned values and derived its policy from them. {{< xref "ch:pg" "full" >}} learns the policy directly; value functions and the traces of this chapter return there as the critic of actor–critic methods.

## Exercises {#sec:tr-exercises}

{{< thm kind="exercise" label="ex:tr-half-life" >}}
The weights of the $\lambda$-return decay by the factor $\lambda$ per step. Find the half-life $\tau_\lambda$, the number of steps after which the weight has halved, and evaluate it for $\lambda = 0.9$ and $\lambda = 0.99$. What is the half-life of the trace $\mathbf{z}_t$ in TD($\lambda$)?
{{< /thm >}}

{{< details summary="Solution" >}}
Solve $\lambda^{\tau} = \frac{1}{2}$, so $\tau_\lambda = \ln 2/\ln(1/\lambda)$.

{{< marginnote >}}The half-life and its value at $\lambda = 0.9$ and $0.99$.{{< /marginnote >}}

```js
const halfLife = await wl`Log[2]/Log[1/\[Lambda]]`
await show`{Simplify[(\[Lambda]^${halfLife}), 0 < \[Lambda] < 1], N[${halfLife} /. \[Lambda] -> {9/10, 99/100}]}`
```

$$
\left\{\frac{1}{2},\{6.57881,68.9676\}\right\}
$$

So $\tau_{0.9} \approx 6.6$ and $\tau_{0.99} \approx 69$ steps. The trace decays by $\gamma\lambda$ per step, so its half-life is $\ln 2/\ln(1/(\gamma\lambda))$, shorter than $\tau_\lambda$ when $\gamma < 1$: discounting and bootstrapping shorten the memory together.
{{< /details >}}

{{< thm kind="exercise" label="ex:tr-replacing" >}}
Take tabular (one-hot) features, $\mathbf{x}_t = \mathbf{e}_{S_t}$. Show that the dutch trace {{< eqref "eq:tr-dutch" >}} updates the visited component as $z_{s} \leftarrow (1 - \alpha)\gamma\lambda z_{s} + 1$ and decays all others by $\gamma\lambda$. Conclude that for $\alpha = 1$ it is the replacing trace, and that for small $\alpha$ it is close to the accumulating trace.
{{< /thm >}}

{{< details summary="Solution" >}}
{{< marginnote >}}One dutch-trace step with $\mathbf{x} = \mathbf{e}_1$ in three dimensions, then at $\alpha = 1$.{{< /marginnote >}}

```js
const dutchStep = await wl`Function[{z, x}, \[Gamma] \[Lambda] z + (1 - \[Alpha] \[Gamma] \[Lambda] z . x) x]`
await show`{Collect[${dutchStep}[{Subscript[z, 1], Subscript[z, 2], Subscript[z, 3]}, {1, 0, 0}], Subscript[z, 1], Factor], ${dutchStep}[{Subscript[z, 1], Subscript[z, 2], Subscript[z, 3]}, {1, 0, 0}] /. \[Alpha] -> 1}`
```

$$
\left(
\begin{array}{ccc}
 1-(-1+\alpha ) \gamma  \lambda  z_1 & \gamma  \lambda  z_2 & \gamma  \lambda  z_3 \\
 1 & \gamma  \lambda  z_2 & \gamma  \lambda  z_3 \\
\end{array}
\right)
$$

Only the visited component is affected by the correction: $z_1 \leftarrow \gamma\lambda z_1 + 1 - \alpha\gamma\lambda z_1 = (1 - \alpha)\gamma\lambda z_1 + 1$. With $\alpha = 1$ it is reset to $1$, the replacing trace; as $\alpha \to 0$ it becomes $\gamma\lambda z_1 + 1$, the accumulating trace. The dutch trace interpolates, with the step size deciding how much of the old credit the new update overwrites; in the tabular case with $\alpha = 1$ a visited state's value is overwritten completely, so its old eligibility is rightly forgotten.
{{< /details >}}

{{< thm kind="exercise" label="ex:tr-offpolicy-q" >}}
Prove that, for fixed action values $Q_k \doteq \hat q(S_k, A_k, \mathbf{w})$, the off-policy Expected Sarsa $\lambda$-return of {{< xref "sec:tr-offpolicy" "full" >}} satisfies $G_t^{\lambda a} = Q_t + \sum_{k \ge t}\delta_k^a\prod_{i=t+1}^k\gamma_i\lambda_i\rho_i$, and use it to derive the trace {{< eqref "eq:tr-offpolicy-trace-q" >}}.
{{< /thm >}}

{{< details summary="Solution" >}}
Subtract $Q_t$ from the recursion: $G_t^{\lambda a} - Q_t = \bigl(R_{t+1} + \gamma_{t+1}\bar V(S_{t+1}) - Q_t\bigr) + \gamma_{t+1}\lambda_{t+1}\rho_{t+1}(G_{t+1}^{\lambda a} - Q_{t+1}) = \delta_t^a + \gamma_{t+1}\lambda_{t+1}\rho_{t+1}(G_{t+1}^{\lambda a} - Q_{t+1})$, and unroll. A symbolic check for an episode of length $3$ with expected next values $\bar V_k$:

{{< marginnote >}}The action-value expansion is exact for fixed values; the episode terminates after the third reward.{{< /marginnote >}}

```js
const gQ = await wl`Function[{t}, Fold[Function[{g, k}, Subscript[R, k + 1] + If[k + 1 < 3, \[Gamma] (Subscript[Vbar, k + 1] + \[Lambda] Subscript[\[Rho], k + 1] (g - Subscript[Q, k + 1])), 0]], 0, Range[2, t, -1]]]`
const dQ = await wl`Function[{k}, Subscript[R, k + 1] + If[k + 1 < 3, \[Gamma] Subscript[Vbar, k + 1], 0] - Subscript[Q, k]]`
await show`Table[Simplify[${gQ}[t] - (Subscript[Q, t] + Sum[${dQ}[k] Product[\[Gamma] \[Lambda] Subscript[\[Rho], i], {i, t + 1, k}], {k, t, 2}])], {t, 0, 2}]`
```

$$
\{0,0,0\}
$$

The forward update $\alpha(G_t^{\lambda a} - Q_t)\nabla\hat q(S_t, A_t)$ summed over $t$ becomes, after exchanging the sums, $\alpha\sum_k\delta_k^a\mathbf{z}_k$ with $\mathbf{z}_k = \sum_{t \le k}\nabla\hat q(S_t, A_t)\prod_{i=t+1}^k\gamma_i\lambda_i\rho_i$, and splitting off the term $t = k$ gives $\mathbf{z}_k = \gamma_k\lambda_k\rho_k\mathbf{z}_{k-1} + \nabla\hat q(S_k, A_k)$. Unlike the state-value trace {{< eqref "eq:tr-offpolicy-trace" >}}, the ratio does not multiply the new gradient: the action $A_k$ whose value is updated needs no correction, as in one-step Expected Sarsa.
{{< /details >}}

{{< thm kind="exercise" label="ex:tr-truncated" >}}
Let $\delta_t' \doteq R_{t+1} + \gamma\hat v(S_{t+1}, \mathbf{w}_t) - \hat v(S_t, \mathbf{w}_{t-1})$, a TD error whose two values come from consecutive weight vectors. Show that the truncated $\lambda$-return {{< eqref "eq:tr-truncated" >}}, with $n$-step returns bootstrapping from $\mathbf{w}_{t+n-1}$, satisfies $G_{t:t+k}^\lambda = \hat v(S_t, \mathbf{w}_{t-1}) + \sum_{i=t}^{t+k-1}(\gamma\lambda)^{i-t}\delta_i'$, even though the weights change. Why does this make truncated TD($\lambda$) cheap?
{{< /thm >}}

{{< details summary="Solution" >}}
Write $V_{i,j} \doteq \hat v(S_i, \mathbf{w}_j)$; only the values $V_{i,i-1}$, each state valued by the weights in force when it was reached, appear in the $n$-step returns, and the sum telescopes in them. For $t = 0$, $k = 3$:

{{< marginnote >}}Truncated $\lambda$-return with three components, against the sum of the "shifted" TD errors $\delta'_i$.{{< /marginnote >}}

```js
const gTr = await wl`Function[{n}, Sum[\[Gamma]^(j - 1) Subscript[R, j], {j, 1, n}] + \[Gamma]^n Subscript[V, n, n - 1]]`
const dTr = await wl`Function[{i}, Subscript[R, i + 1] + \[Gamma] Subscript[V, i + 1, i] - Subscript[V, i, i - 1]]`
await show`Simplify[(1 - \[Lambda]) (${gTr}[1] + \[Lambda] ${gTr}[2]) + \[Lambda]^2 ${gTr}[3] - (Subscript[V, 0, -1] + Sum[(\[Gamma] \[Lambda])^i ${dTr}[i], {i, 0, 2}])]`
```

$$
0
$$

In general, $G^\lambda_{t:t+k} - V_{t,t-1} = \delta_t' + \gamma\lambda\,(G^\lambda_{t+1:t+k} - V_{t+1,t})$, by the argument of {{< xref "prop:tr-lambda-recursion" "full" >}} applied to the truncated return. Each $\delta_i'$ is computed once, when $R_{i+1}$ and $S_{i+1}$ arrive, and the target of the update at time $t + k$ is a running geometric sum of them: $O(1)$ work per step beyond the value computations, regardless of $k$.
{{< /details >}}
