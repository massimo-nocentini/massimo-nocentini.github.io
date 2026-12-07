---
title: "Markovian Decision Processes, Quasilinearization, and Nonlinear Perron–Frobenius Theory"
linkTitle: "Markovian Processes"
weight: 110
label: "ch:mdp"
---

{{< newthought "Bellman's final chapter" />}} bears the famous title *Markovian Decision Processes* — yet readers expecting Howard's 1960 discounted finite-state MDP are in for a delightful surprise. Chapter XI studies **controlled positive linear dynamical systems** in continuous and discrete time:

$$
\frac{dx}{dt} = \max_q \bigl[\mathbf{A}(q, t) x + b(q, t)\bigr], \qquad x_i(n + 1) = \max_q \sum_{j=1}^N a_{ij}(q) x_j(n), \label{eq:mdp-sys}
$$

where the maximization is taken row by row (independent controls $q_i$ per component). Out of these deceptively compact equations, Bellman extracts three mathematical gems of enduring power: **quasilinearization of the Riccati equation** (representing a nonlinear ODE as the envelope of linear ODEs via Legendre–Fenchel duality), **monotone policy-space convergence under Metzler positivity**, and a **nonlinear Perron–Frobenius and turnpike theorem** generalizing von Neumann's expanding economy.{{< cite "bellman1957" >}}

## Existence, Bellman–Gronwall, and the Coupled Non-Uniqueness Trap {#sec:mdp-exist}

Converting $\dot x = \max_q [\mathbf{A}(q, t)x + b(q, t)]$, $x(0) = c$ into the integral equation $x(t) = c + \int_0^t \max_q[\mathbf{A}(q, s)x(s) + b(q, s)]\,ds$ lets Bellman apply his contraction lemma (§4): $\lVert T_1(x) - T_2(y)\rVert \le \max_q \lVert b_1 - b_2\rVert + \int_0^t \max_q \lVert \mathbf{A}(q, s)\rVert \lVert x(s) - y(s)\rVert\,ds$. Under the integrability bound $\lVert \mathbf{A}(q, t)\rVert, \lVert b(q, t)\rVert \le f(t) \in L^1[0, T]$, Picard iterates converge uniformly like $\frac{1}{(n+1)!}\bigl(\int_0^t f(s)\,ds\bigr)^{n+1}$ (Theorem 1, §5), and uniqueness follows from the **Bellman–Gronwall inequality**{{< index "Bellman–Gronwall inequality" >}} (Bellman's own 1943 lemma{{< cite "bellman1943" >}}): $u(t) \le a + \int_0^t f(s)u(s)\,ds \implies u(t) \le a\exp\bigl(\int_0^t f(s)\,ds\bigr)$.

Why did Bellman insist on *row-by-row* maximization (independent controls $q_i$ per row)? Section 6 gives a devastating counterexample when a single shared maximizer $q^*$ enters other rows:

$$
\dot x_1 = \max_q \bigl[1 - q^2(1 - q)^2\bigr] + x_2, \quad x_1(0) = 0; \qquad \dot x_2 = q^* x_2, \quad x_2(0) = 1. \label{eq:mdp-nonuniq}
$$

Because $1 - q^2(1 - q)^2$ attains its maximum $1$ at *both* $q^* = 0$ and $q^* = 1$, there are infinitely many solutions — ranging from $(x_1, x_2) = (2t, 1)$ ($q^* \equiv 0$) to $(t + e^t - 1, e^t)$ ($q^* \equiv 1$)! Row-by-row independence (the "rectangularity" property of MDPs) is precisely what guarantees uniqueness!

## Quasilinearization of the Riccati Equation (§8) {#sec:mdp-riccati}

Transforming $u'' + p(t)u' + q(t)u = 0$ via $v = u'/u$ yields the nonlinear **Riccati equation** $v' + v^2 + p(t)v + q(t) = 0$, $v(0) = c$. Bellman's stroke of pure genius (§8) is to invoke the elementary **Legendre–Fenchel identity**{{< index "quasilinearization" >}}

$$
-v^2 = \min_{w \in \mathbb{R}} \bigl(w^2 - 2wv\bigr) \qquad \text{(attained uniquely at } w = v\text{),} \label{eq:mdp-fenchel}
$$

rewriting the nonlinear Riccati ODE as a **minimum over linear ODEs**:

$$
v' = \min_w \bigl[w^2 - 2wv - p(t)v - q(t)\bigr], \qquad v(0) = c. \label{eq:mdp-ric-min}
$$

{{< theorem note="Quasilinearization Representation of the Riccati Equation (Ch. XI, §8)" label="thm:mdp-riccati" >}}
For any continuous policy function $w(t)$, let $V(w, t)$ solve the linear ODE $V' + (p(t) + 2w(t))V = w(t)^2 - q(t)$, $V(0) = c$ explicitly by integrating factors:

$$
V(w, t) = c\,e^{-\int_0^t (p + 2w)\,ds} + \int_0^t \bigl(w(s)^2 - q(s)\bigr)\,e^{-\int_s^t (p + 2w)\,d\tau}\,ds. \label{eq:mdp-Vquad}
$$

Then on its interval of existence, the Riccati solution is the **exact pointwise lower envelope** of these linear solutions:

$$
v(t) = \min_{w(\cdot)} V(w, t). \label{eq:mdp-envelope}
$$
{{< /theorem >}}

{{< proof >}}
For every function $w(t)$, {{< eqref "eq:mdp-fenchel" >}} implies $v' + (p + 2w)v \le w^2 - q = V' + (p + 2w)V$. Multiplying $(v - V)' + (p + 2w)(v - V) \le 0$ by the strictly positive integrating factor $\exp\bigl(\int_0^t (p + 2w)\,ds\bigr)$ gives $\frac{d}{dt}\bigl[(v - V)e^{\int(p+2w)}\bigr] \le 0$ with $v(0) - V(0) = 0$, hence $v(t) \le V(w, t)$ everywhere! Equality holds identically when $w(t) = v(t)$, proving {{< eqref "eq:mdp-envelope" >}}.
{{< /proof >}}

Look at Exercises 12–15 at the end of Chapter XI: starting from any $w_0(t)$ and setting $u_{n+1}' = 2 u_{n+1} u_n - u_n^2 + a(t)$ (for $u' = u^2 + a(t)$, where $u^2 = \max_w(2uw - w^2)$) is **simultaneously approximation in policy space AND Newton–Kantorovich iteration in function space** — converging *both monotonically and quadratically*!

For a general vector ODE $\dot x = \max_q[\mathbf{A}(q, t)x + b(q, t)]$ (§9), policy-space iteration $\dot x_{n+1} = \mathbf{A}(q_{n+1}, t)x_{n+1} + b(q_{n+1}, t)$ is monotone ($x_0 \le x_1 \le \cdots$) if and only if the fundamental matrix satisfies $\mathbf{Y}(t)\mathbf{Y}^{-1}(s) \ge 0$ for all $t \ge s \ge 0$, for which Bellman notes the clean sufficient condition $a_{ij}(q, t) \ge 0$ for all $i \ne j$ — the **Metzler (cooperative / positive-semigroup) condition**{{< index "Metzler matrix" >}}!

## Nonlinear Perron–Frobenius and the Multiplicative Turnpike (§§10–11) {#sec:mdp-pf}

Turning to discrete positive matrices $x_i(n + 1) = \max_q \sum_{j=1}^N a_{ij}(q) x_j(n)$ with $0 < a_{ij}(q) \le m < \infty$ (where each row $i$ chooses its own $q_i$ independently), Bellman asks: *what is the asymptotic growth rate of $x(n)$ as $n \to \infty$?* Writing $\rho(q)$ for the classical Perron–Frobenius spectral radius of $\mathbf{A}(q)$, he proves two landmark theorems:

{{< theorem note="Nonlinear Perron–Frobenius Theorem (Ch. XI, Theorem 2)" label="thm:mdp-pf" >}}
Assume $0 < a_{ij}(q) \le m < \infty$ for all $i, j, q$, that the row maxima are attained for every positive vector $y$, and that $\lambda := \max_q \rho(q)$ is attained. Then the nonlinear eigenvalue problem

$$
\lambda y_i = \max_q \sum_{j=1}^N a_{ij}(q) y_j \qquad (i = 1, \dots, N) \label{eq:mdp-eig}
$$

has a **unique** positive eigenvalue $\lambda$ — equal to $\max_q \rho(q)$ — and a **unique** positive eigenvector $y > 0$ up to positive scalar multiplication.
{{< /theorem >}}

{{< proof >}}
**Existence:** The normalized map $y_i' = \bigl(\max_q \sum_j a_{ij}(q)y_j\bigr) / \sum_{k=1}^N \max_q \sum_j a_{kj}(q)y_j$ is continuous from the simplex $\{y \ge 0 : \sum y_i = 1\}$ into itself; by **Brouwer's fixed-point theorem**, it has a fixed point $y$ (strictly positive since $a_{ij} > 0$), with $\lambda$ equal to the denominator.

**Uniqueness:** Suppose $(\mu, z)$ is another positive eigenpair with $\lambda \le \mu$ and $y, z$ not proportional. Let $\xi = \min_i (y_i/z_i) > 0$, so $y - \xi z \ge 0$ with equality at some index $i$ and strict positivity at some index $j$. Letting $\bar q$ attain the max for $z$, we get the contradiction

$$
0 = \mu(y_i - \xi z_i) \ge \lambda y_i - \xi \mu z_i \ge \sum_{j=1}^N a_{ij}(\bar q)(y_j - \xi z_j) > 0.
$$

Thus $y$ and $z$ are proportional and $\lambda = \mu$. Finally, $\lambda \le \mu^* := \max_q \rho(q)$ since $\lambda = \rho(q_{\text{opt}})$; conversely, if $\lambda < \mu^* = \rho(q^*)$ with positive eigenvector $z^*$ of $\mathbf{A}(q^*)$, choosing $m > 0$ with $z^* \le m y$ gives $\mu^* z^* = \mathbf{A}(q^*) z^* \le \max_q \mathbf{A}(q)(m y) = m\lambda y$, whence $z^* \le m(\lambda/\mu^*)^k y \to 0$, contradiction! Hence $\lambda = \max_q \rho(q)$.
{{< /proof >}}

{{< theorem note="Multiplicative Turnpike Asymptotics (Ch. XI, Theorem 3)" label="thm:mdp-turnpike" >}}
If the Perron-maximizing policy $q^*$ in {{< xref "thm:mdp-pf" "full" >}} is unique and $x(0) = c > 0$, then any non-optimal policy $q \ne q^*$ can be chosen at most a **bounded number of times** along the entire optimal recursion $x(n+1) = \max_q \mathbf{A}(q)x(n)$, and therefore

$$
x_i(n) \sim \alpha(c)\,y_i\,\lambda^n \qquad (n \to \infty). \label{eq:mdp-asymp}
$$
{{< /theorem >}}

{{< proof >}}
Sandwich $k y \le c \le K y$ ($k, K > 0$); by induction, $k\lambda^n y \le x(n) \le K\lambda^n y$ for all $n$. Every step that uses a policy $q \ne q^*$ satisfies $\sum_j a_{ij}(q) y_j < \lambda y_i$ for at least one component $i$ (otherwise $\rho(q) \ge \lambda$ by Perron–Frobenius, contradicting uniqueness of $q^*$), shrinking that component below $\theta K\lambda^{n+1} y_i$ ($\theta < 1$). Because all entries $a_{ij}(q^*) > 0$ are strictly positive, one subsequent step mixes that shortfall into *every* component, shrinking the entire vector below $\theta_1 K\lambda^{n+2} y$ ($\theta_1 < 1$). Using $q \ne q^*$ $R$ times would force $x(n) \le \theta_1^R K\lambda^n y$, contradicting the lower bound $k\lambda^n y$ once $\theta_1^R K < k$!
{{< /proof >}}

Closing the book in §13 (Theorem 5), Bellman gives a dynamical proof of the **von Neumann fractional minimax theorem** ({{< xref "thm:games-ratio" "full" >}}): the scalar nonlinear ODE $\dot u = \max_p \min_q [(Ap, q) - (Bp, q) u]$ can have at most one turning point (which must occur at $u^* = \max_p \min_q \frac{(Ap, q)}{(Bp, q)}$), so $u(t)$ is ultimately monotone and converges to $u^*$ as $t \to \infty$!

{{< fig src="images/dynamic-programming/mdp-quasilin.svg" label="fig:mdp-quasilin" alt="Two-panel plot for Chapter XI. Left: Riccati quasilinearization for u' = 1 + u^2, u(0) = 0 on t in [0, 1.3]; the monotone policy-space iterates u0, u1, u2 (gray to blue) climb rapidly from below to the exact tangent curve tan(t) (red), already indistinguishable by u3. Right: nonlinear Perron-Frobenius turnpike convergence of x_i(n) / lambda^n on a controlled 2x2 positive matrix system, converging rapidly to a scalar multiple of the unique positive eigenvector y." short="Riccati quasilinearization and nonlinear Perron–Frobenius turnpike" >}}Left: Bellman's quasilinearization (policy-space / Newton iteration, Ch. XI, §8 & Exercise 12) for the Riccati ODE $u' = 1 + u^2$, $u(0) = 0$ on $[0, 1.3]$, starting from $u_0 \equiv 0$: the iterates $u_1, u_2, u_3$ increase monotonically and converge quadratically from below to the exact solution $\tan t$ (red). Right: normalized trajectories $x_1(n)/\lambda^n$ (blue) and $x_2(n)/\lambda^n$ (red) of the controlled positive system $x(n+1) = \max_q \mathbf{A}(q)x(n)$ of {{< xref "sec:mdp-wl" "full" >}}, locking onto the optimal Perron policy $q^*$ after the very first step and converging exponentially to $\alpha y$ (dashed lines). Computed and drawn by the Wolfram kernel.{{< /fig >}}

## In Wolfram Language {#sec:mdp-wl}

We check Bellman's Riccati quasilinearization on $u' = 1 + u^2$ ($u(t) = \tan t$) symbolically, verify the exact lower-envelope property {{< eqref "eq:mdp-envelope" >}}, solve a $2 \times 2$ **nonlinear Perron–Frobenius** eigenvalue problem {{< eqref "eq:mdp-eig" >}} in exact algebraic form, and verify Theorem 5's ODE convergence to the fractional minimax value!

{{< marginnote >}}Checking the Legendre–Fenchel identity $u^2 = \max_w (2uw - w^2)$ and running two exact symbolic steps of Bellman's Riccati quasilinearization (Ch. XI, Exercise 12) for $u' = 1 + u^2$, $u(0) = 0$ starting from $u_0(t) = 0$: $u_1(t) = t$ and $u_2(t)$ is already a closed-form error-function expression matching $\tan t$ through $t^6$, with leading error $-\frac{t^7}{63}$!{{< /marginnote >}}

```js
const qlIter = await show`With[{step = Function[un, u[t] /. First[DSolve[{u'[t] == 2 un u[t] - un^2 + 1, u[0] == 0}, u[t], t]]]}, With[{u1 = step[0]}, With[{u2 = Simplify[step[u1]]}, {u1, Normal[Series[u2 - Tan[t], {t, 0, 7}]]}]]]`
```

$$
\left\{t,-\frac{t^7}{63}\right\}
$$

{{< marginnote >}}Checking Bellman's non-uniqueness counterexample {{< eqref "eq:mdp-nonuniq" >}} (§6): both $q^* = 0$ and $q^* = 1$ maximize $1 - q^2(1 - q)^2$, producing two distinct solutions $(2t, 1)$ and $(t + e^t - 1, e^t)$ from the same initial condition $(0, 1)$.{{< /marginnote >}}

```js
await show`Table[Simplify[{x1[t], x2[t]} /. First[DSolve[{x1'[t] == (1 - q^2 (1 - q)^2) + x2[t], x2'[t] == q x2[t], x1[0] == 0, x2[0] == 1}, {x1[t], x2[t]}, t]]], {q, {0, 1}}]`
```

$$
\left(
\begin{array}{cc}
 2 t & 1 \\
 -1+e^t+t & e^t \\
\end{array}
\right)
$$

{{< marginnote >}}Nonlinear Perron–Frobenius problem {{< eqref "eq:mdp-eig" >}} on two row-1 choices $\{(1, 4), (3, 1)\}$ and two row-2 choices $\{(2, 1), (1, 3)\}$ (four policies $\mathbf{A}(q)$ in all): evaluating the Perron root $\rho(\mathbf{A}(q))$ of all four policies identifies the unique maximizer $q^* = (1, 2)$ with $\lambda = \max_q \rho(q) = 2 + \sqrt{5}$.{{< /marginnote >}}

```js
const pfBest = await show`With[{r1 = {{1, 4}, {3, 1}}, r2 = {{2, 1}, {1, 3}}}, With[{cands = Flatten[Table[With[{M = {r1[[i]], r2[[j]]}}, {{i, j}, Max[Eigenvalues[M]]}], {i, 2}, {j, 2}], 1]}, {cands, First[MaximalBy[cands, N[Last[#]] &]]}]]`
```

$$
\begin{aligned}
\left\{\left\{\left\{\{1,1\},1+2 \sqrt{2}\right\},\left\{\{1,2\},2+\sqrt{5}\right\},\left\{\{2,1\},2+\sqrt{3}\right\},\{\{2,2\},4\}\right\},\right.
\\ &\qquad \left.\left\{\{1,2\},2+\sqrt{5}\right\}\right\}
\end{aligned}
$$

{{< marginnote >}}Verifying {{< xref "thm:mdp-pf" "full" >}} symbolically: for the Perron-maximizing matrix $\mathbf{A}(q^*)$ above, its positive eigenvector $y = (y_1, 1)$ satisfies the *nonlinear* Bellman eigenvalue equation $\max_{i}\,(r_1^{(i)} \cdot y) = \lambda y_1$ and $\max_{j}\,(r_2^{(j)} \cdot y) = \lambda y_2$ identically!{{< /marginnote >}}

```js
await show`With[{M = {{1, 4}, {1, 3}}, r1 = {{1, 4}, {3, 1}}, r2 = {{2, 1}, {1, 3}}}, With[{lam = Max[Eigenvalues[M]]}, With[{y = {y1 /. First[Solve[(M . {y1, 1})[[1]] == lam y1, y1]], 1}}, FullSimplify[{Max[r1[[1]] . y, r1[[2]] . y] - lam y[[1]], Max[r2[[1]] . y, r2[[2]] . y] - lam y[[2]]}]]]]`
```

$$
\{0,0\}
$$

{{< marginnote >}}Dynamical proof of the ratio maximum (Ch. XI, §13, Theorem 5, scalar case): for $\dot u = \max\{1 - u,\, 3 - 2u\}$, $u(0) = 0$, the second branch $3 - 2u$ strictly dominates $1 - u$ for all $u < 2$, so $u(t) = \frac{3}{2}(1 - e^{-2t})$ climbs monotonically to $\max(1/1, 3/2) = 3/2$.{{< /marginnote >}}

```js
await show`With[{sol = u[t] /. First[DSolve[{u'[t] == 3 - 2 u[t], u[0] == 0}, u[t], t]]}, {sol, Limit[sol, t -> Infinity], Max[1/1, 3/2]}]`
```

$$
\left\{\frac{3}{2} e^{-2 t} \left(-1+e^{2 t}\right),\frac{3}{2},\frac{3}{2}\right\}
$$

## Beyond the Book {#sec:mdp-beyond}

**From Bellman's Chapter XI to Howard's MDPs.** Three years after Bellman (1957), Ronald Howard{{< cite "howard1960" >}} popularized the modern discrete-state Markov decision process with additive rewards and policy iteration (Bellman's approximation in policy space applied to finite stochastic matrices), which Martin Puterman{{< cite "puterman1994" >}} later unified into the standard textbook theory. Meanwhile, Bellman and Kalaba{{< cite "bellman1965quasilin" >}} expanded §8's Riccati trick into the full monograph *Quasilinearization and Nonlinear Boundary-Value Problems*, turning convex/concave nonlinear ODEs and PDEs into monotone quadratically convergent sequences of linear boundary-value problems.

**Nonlinear Perron–Frobenius theory and tropical spectral algebra.** Bellman's Theorem 2 ({{< xref "thm:mdp-pf" "full" >}}) is a cornerstone of modern **nonlinear Perron–Frobenius theory** for order-preserving homogeneous cone maps, developed systematically via **Hilbert's projective metric** by Roger Nussbaum and Bas Lemmens.{{< cite "nussbaum1988,lemmens2012" >}} Even more strikingly, taking logarithms of {{< eqref "eq:mdp-eig" >}} after scaling $a_{ij}(q) = e^{c_{ij}(q)/\varepsilon}$ and letting $\varepsilon \to 0^+$ (**Maslov dequantization**) turns Bellman's nonlinear Perron–Frobenius equation $\lambda y_i = \max_q \sum_j a_{ij}(q) y_j$ directly into the **max-plus (tropical) eigenvalue problem**{{< cite "baccelli1992" >}}

$$
\mu + z_i = \max_{q, j}\bigl[c_{ij}(q) + z_j\bigr],
$$

where the nonlinear spectral radius $\mu = \lim_{\varepsilon \to 0} \varepsilon \ln\lambda$ becomes the **maximum cycle mean** of the controlled graph — unifying Bellman's Chapter XI with Karp's cycle-mean formula and average-reward MDPs!

## Exercises {#sec:mdp-exercises}

{{< thm kind="exercise" label="ex:mdp-power" >}}
Verify Exercise 10 of Ch. XI: generalize Bellman's Riccati quasilinearization {{< eqref "eq:mdp-fenchel" >}} to $u' = u^k + p(t)u + q(t)$ for any $k > 1$ (and $u > 0$) by computing the Legendre–Fenchel conjugate of $u \mapsto u^k$ so that $u^k = \max_{w > 0}[k w^{k-1} u - (k - 1) w^k]$.
{{< /thm >}}

{{< details summary="Solution" >}}
Because $f(u) = u^k$ is strictly convex on $(0, \infty)$ for $k > 1$, its tangent line at any $w > 0$ lies globally below $f(u)$: $u^k \ge w^k + k w^{k-1}(u - w) = k w^{k-1} u - (k - 1) w^k$, with equality uniquely at $w = u$. Thus $u' = \max_{w > 0}[(p(t) + k w^{k-1}) u + q(t) - (k - 1) w^k]$ represents the nonlinear Bernoulli-type ODE as the exact upper envelope of linear ODEs!

{{< marginnote >}}Checking that $u^k - (k w^{k-1} u - (k - 1) w^k)$ vanishes with zero first derivative and positive second derivative at $w = u$ for $k > 1, u > 0$.{{< /marginnote >}}

```js
await show`With[{g = u^k - (k w^(k - 1) u - (k - 1) w^k)}, Simplify[{g, D[g, w], D[g, {w, 2}]} /. w -> u]]`
```

$$
\left\{0,0,(-1+k) k u^{-2+k}\right\}
$$

{{< /details >}}
