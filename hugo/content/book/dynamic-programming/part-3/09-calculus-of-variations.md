---
title: "A New Formalism in the Calculus of Variations"
linkTitle: "Calculus of Variations"
weight: 90
label: "ch:var"
---

{{< newthought "Classical calculus of variations" />}} views an extremal curve as a *locus of points* $y(x)$ in function space, characterizing it by a second-order two-point boundary-value problem (Euler–Lagrange). In Chapter IX, Bellman flips the geometric perspective completely: an extremal is an **envelope of tangents** $y' = v(x, y)$ — a continuous-time feedback policy! This duality turns variational problems, constrained control problems, two-point boundary-value problems, **Sturm–Liouville eigenvalue problems**, and even **Chebyshev $L_\infty$ minimax control** into first-order **Hamilton–Jacobi–Bellman (HJB) partial differential equations** whose characteristics recover Euler–Lagrange, and whose iterative solution reveals why continuous time forces approximation in policy space.{{< cite "bellman1957" >}}

## Point Coordinates versus Tangential Coordinates {#sec:var-duality}

In the classical brachistochrone and isoperimetric problems (§2), the Principle of Optimality says that the optimal slope $dy/dx$ at any intermediate point depends only on the current state (position and velocity, or position and remaining arc length $L - L'$), not on how we arrived there. Formulating the general autonomous problem

$$
f(c) = \max_{y(\cdot)} \int_0^\infty F(x, y)\,dt, \qquad \dot x = G(x, y), \quad x(0) = c, \label{eq:var-inf}
$$

splitting the integral at $S > 0$ gives $f(c) = \max_{y[0,S]}\bigl[\int_0^S F(x, y)\,dt + f(x(S))\bigr]$, whose $S \to 0$ limit with $v := y(0)$ is the **stationary HJB equation** (§3)

$$
0 = \max_v \bigl[F(c, v) + G(c, v) f'(c)\bigr]. \label{eq:var-hjb-inf}
$$

At an interior maximum, $F(c, v) + G(c, v) f'(c) = 0$ and $F_v(c, v) + G_v(c, v) f'(c) = 0$. Eliminating $f'(c)$ yields Bellman's **determinantal first integral**

$$
\det\begin{pmatrix} F(c, v) & G(c, v) \\ F_v(c, v) & G_v(c, v) \end{pmatrix} = F G_v - G F_v = 0, \label{eq:var-det}
$$

which determines the feedback law $v = v(c)$ algebraically! When $G = -A < 0$ (resource depletion), {{< eqref "eq:var-hjb-inf" >}} rearranges immediately into the **marginal-efficiency law** (§4):

$$
f'(c) = \max_v \frac{F(c, v)}{A(c, v)} \qquad \text{(maximize rate of return per unit rate of resource expenditure),}
$$

connecting the Beltrami first integral of classical mechanics directly back to the gain-to-loss index rules of Chapters 1 and 2!

## Finite Horizon, Characteristics, and the Euler–Lagrange Equation {#sec:var-el}

For a finite horizon $T$, imbedding into $f(c, T) = \max_{y} \int_0^T F(x, y)\,dt$ yields the **time-dependent HJB PDE** (§6)

$$
\frac{\partial f}{\partial T} = \max_v \Bigl[F(c, v) + G(c, v)\frac{\partial f}{\partial c}\Bigr], \qquad f(c, 0) = 0, \label{eq:var-hjb}
$$

with boundary policy $v(c, 0) = \operatorname{argmax}_v F(c, v)$ (known immediately!). At an interior optimum, solving the two equations $f_T = F + G f_c$ and $0 = F_v + G_v f_c$ gives the **shadow price** and **Hamiltonian** purely as functions of $(c, v)$:

$$
f_c = -\frac{F_v(c, v)}{G_v(c, v)} =: P(c, v), \qquad f_T = F(c, v) - G(c, v)\frac{F_v(c, v)}{G_v(c, v)} =: Q(c, v). \label{eq:var-PQ}
$$

{{< theorem note="HJB Characteristics Recover the Euler–Lagrange Equation (Ch. IX, §§6, 13–14)" label="thm:var-char" >}}
Equating mixed partials $f_{cT} = f_{Tc}$ in {{< eqref "eq:var-PQ" >}} yields the first-order quasilinear PDE for the optimal feedback policy $v(c, T)$:

$$
P_v\,v_T = Q_v\,v_c + Q_c. \label{eq:var-quasilin}
$$

In the classical variational case $G(c, v) = v$ ($\dot x = y$), $P = -F_v$ and $Q = F - v F_v$, so the characteristic equations of {{< eqref "eq:var-quasilin" >}} along $dc/dt = v$ (with $T = T_0 - t$, so $d/dt = -\partial/\partial T + v\,\partial/\partial c$) are identically the **Euler–Lagrange equation** $\frac{d}{dt} F_{x'} - F_x = 0$, together with the **natural transversality condition** $F_{x'}(x(T_0), x'(T_0)) = 0$ at $T = 0$!
{{< /theorem >}}

{{< proof >}}
For $G(c, v) = v$, we have $P = -F_v$, $Q = F - v F_v$, hence $P_v = -F_{vv}$, $Q_v = -v F_{vv}$, and $Q_c = F_c - v F_{cv}$. Substituting into {{< eqref "eq:var-quasilin" >}} gives

$$
-F_{vv}\,v_T = -v F_{vv}\,v_c + F_c - v F_{cv} \iff F_{vv}(-v_T + v v_c) + v F_{cv} - F_c = 0.
$$

Along a trajectory $\dot x = v(x, T_0 - t)$, the total time derivative of $F_v(x, \dot x)$ is $\frac{d}{dt} F_v = F_{cv}\dot x + F_{vv}\ddot x = v F_{cv} + F_{vv}(v v_c - v_T)$, so the identity above is literally $\frac{d}{dt} F_{x'} - F_x = 0$. At $T = 0$, $v(c, 0)$ maximizes $F(c, v)$, so $F_v(c, v(c, 0)) = 0$ — the natural free-endpoint transversality condition!
{{< /proof >}}

## Constrained Extremals, Eigenvalues, Policy Iteration, and Chebyshev Control {#sec:var-gems}

Four further breakthroughs make Chapter IX astonishingly modern:

1. **Constrained variational switching (§7–12):** Maximizing $\int_0^T (x - y)\,dt$ subject to $\dot x = b(y)$, $x(0) = c$, and $0 \le y \le x$ (with $b(0) = 0, b' > 0, b'' < 0, b'(0^+) = \infty$, e.g. $b(y) = 2\sqrt{y}$, §10) yields $f_T = \max_{0 \le v \le c}[c - v + b(v) f_c]$. For small $T$, the constraint is inactive and $f_c = T$ with interior policy $b'(v) = 1/T$ (for $b(y) = 2\sqrt{y}$, $v = T^2$); the constraint $v \le c$ activates on the exact **transition curve** $b'(c) = 1/T$ (i.e. $T = \sqrt{c}$, {{< xref "fig:var-transition" "full" >}}), above which $v = c$ runs until the trajectory crosses $T = \sqrt{c}$! To bypass PDE regularity entirely, Bellman discretizes time into steps $\Delta = T/N$ (§11–12, Theorem 2) and proves $\lim_{n \to \infty} f(c, T, n) = f(c, T)$ directly via Lipschitz bounds.
2. **Sturm–Liouville eigenvalues via invariant imbedding (§17–21):** The eigenvalue problem $u'' + \lambda\phi(t)u = 0$, $u(0) = u(1) = 0$ is the Rayleigh quotient $\lambda_1 = \min \int_0^1 u'^2\,dt$ subject to $\int_0^1 \phi u^2\,dt = 1$. Since moving from $0$ to $a > 0$ breaks $u(0) = 0$, Bellman imbeds it into $f(a, k) = \min \int_a^1 u'^2\,dt$ subject to $u(a) = k$, $u(1) = 0$, $\int_a^1 \phi u^2\,dt = 1$. Renormalizing $w(t) = (1 + \frac{s}{2}\phi(a)k^2)u(t)$ over $[a + s, 1]$ preserves the unit $L^2$-norm to $O(s^2)$ and yields as $s \to 0$ the nonlinear HJB eigenvalue PDE (§18, eq. 18.8):

$$
f_a = \frac{1}{4} f_k^2 - \frac{1}{2}\phi(a) k^3 f_k + \phi(a) k^2 f, \qquad f(a, 0) = \lambda_1(a). \label{eq:var-sl}
$$

3. **Why continuous time forces policy iteration (§22–23):** Trying naive value iteration $f_1(c) = \max_{D[0,S]}[\int_0^S F\,dt + f_0(x(S))]$ and letting $S \to 0$ collapses to $f_1(c) = f_0(c)$! One *must* approximate in **policy space**: pick an initial feedback policy $v_0(c, T)$, evaluate its return $f_0$ via the linear transport PDE $f_{0T} = F(c, v_0) + G(c, v_0) f_{0c}$, choose $v_1 \in \operatorname{argmax}_v[F(c, v) + G(c, v) f_{0c}]$, and repeat. Then $(f_1 - f_0)_T \ge G(c, v_1)(f_1 - f_0)_c$ with zero initial data, proving **monotone improvement** $f_0 \le f_1 \le f_2 \le \cdots$ everywhere!
4. **Chebyshev ($L_\infty$) minimax control (§25):** Minimizing the maximum deviation $\min_{\lvert v\rvert \le 1} \max_{0 \le t \le T} \lvert u(t) - a\rvert$ for $\dot u = g(u, v)$ is non-additive, yet satisfies the exact max–min dynamic programming recurrence $f_{N+1}(c) = \max\bigl\{\lvert c - a\rvert,\; \min_{\lvert v\rvert \le 1} f_N(c + g(c, v)\Delta)\bigr\}$!

{{< fig src="images/dynamic-programming/var-transition.svg" label="fig:var-transition" alt="Phase diagram in the (c, T) plane for Bellman's constrained variational example max Integral (x - y) dt with dx/dt = 2 Sqrt[y] and 0 <= y <= x. A red parabola T = Sqrt[c] separates the upper-left saturated region (v = c, shaded light blue) from the lower-right interior region (v = T^2). Three optimal trajectories enter from the left, climb along x(t) = (Sqrt[c] + t)^2 until hitting the red parabola, then bend smoothly into the interior region and hit T = 0." short="Transition curve and optimal feedback trajectories in the (c, T) plane" >}}Bellman's constrained variational problem of Ch. IX, §10 with $b(y) = 2\sqrt{y}$: maximize $\int_0^T (x - y)\,dt$ subject to $\dot x = 2\sqrt{y}$ and $0 \le y \le x$. The exact transition parabola $T = \sqrt{c}$ (red) divides the $(c, T)$ state–horizon plane into the constrained boundary region $T > \sqrt{c}$ ($v = c$, shaded blue) and the unconstrained Euler region $T < \sqrt{c}$ ($v = T^2$). Optimal trajectories (black) start at $(c_0, T_0)$ and move downward in remaining horizon $T$; trajectories starting above the red parabola reinvest 100% of their resource ($v = x$) until hitting $T = \sqrt{x}$, where they switch continuously to the interior policy $v = T^2$. Computed and drawn by the Wolfram kernel.{{< /fig >}}

## In Wolfram Language {#sec:var-wl}

We verify the HJB-to-Euler–Lagrange characteristic derivation ({{< xref "thm:var-char" "full" >}}), solve the constrained variational problem of §10 ($b(y) = 2\sqrt{y}$) in exact closed form across *both* regimes and verify its HJB PDE, check Bellman's Sturm–Liouville eigenvalue PDE {{< eqref "eq:var-sl" >}} in power series around $k = 0$, and derive the continuous LQR Riccati ODE (Exercise 5)!

{{< marginnote >}}Symbolic check of {{< xref "thm:var-char" "full" >}} ($G(c, v) = v$): substituting $P = -F_v$, $Q = F - v F_v$ into Bellman's compatibility PDE $P_v v_T - Q_v v_c - Q_c = 0$ reproduces $\frac{d}{dt} F_{x'}(x, x') - F_x(x, x') = 0$ identically!{{< /marginnote >}}

```js
await show`With[{P = -Derivative[0, 1][F][c, v[c, T]], Q = F[c, v[c, T]] - v[c, T] Derivative[0, 1][F][c, v[c, T]]}, With[{Pv = -Derivative[0, 2][F][c, v[c, T]], Qv = -v[c, T] Derivative[0, 2][F][c, v[c, T]], Qc = Derivative[1, 0][F][c, v[c, T]] - v[c, T] Derivative[1, 1][F][c, v[c, T]]}, Simplify[(Pv D[v[c, T], T] - Qv D[v[c, T], c] - Qc) - ((D[Derivative[0, 1][F][x[t], x'[t]], t] - Derivative[1, 0][F][x[t], x'[t]]) /. {x''[t] -> v[c, T] D[v[c, T], c] - D[v[c, T], T], x'[t] -> v[c, T], x[t] -> c})]]] `
```

$$
0
$$

{{< marginnote >}}Constrained variational example of §10 with $b(y) = 2\sqrt{y}$: in the interior region $T \le \sqrt{c}$, $v = T^2$ gives $f_{\text{int}}(c, T) = c T + \frac{1}{3} T^3$; in the constrained region $T > \sqrt{c}$, $v = c$ runs for time $\tau = \frac{1}{2}(T - \sqrt{c})$ until $(x(\tau), T - \tau)$ hits the parabola $T - \tau = \sqrt{x(\tau)}$, giving the exact closed-form $f_{\text{bdry}}(c, T) = \frac{1}{6}(T + \sqrt{c})^3$! Both branches satisfy the HJB PDE $f_T = \max_{0 \le v \le c}[c - v + 2\sqrt{v}\,f_c]$ identically and join with continuous $f$, $f_c$, and $f_T$ on $T = \sqrt{c}$!{{< /marginnote >}}

```js
await show`With[{fInt = c T + T^3/3, fBdry = (T + Sqrt[c])^3/6}, {Simplify[D[fInt, T] - (c - T^2 + 2 T D[fInt, c])], Simplify[D[fBdry, T] - (2 Sqrt[c] D[fBdry, c])], Simplify[{fBdry - fInt, D[fBdry - fInt, c], D[fBdry - fInt, T]} /. T -> Sqrt[c]]}]`
```

$$
\{0,0,\{0,0,0\}\}
$$

{{< marginnote >}}Sturm–Liouville eigenvalue PDE {{< eqref "eq:var-sl" >}} with $\phi(a) \equiv 1$ (Ch. IX, §§18–19 & Exercise 3): since $f_0(a) = \pi^2/(1 - a)^2$ has $f_0'(a) = 2\pi^2/(1 - a)^3 > 0$, matching the $O(k^0)$ term of $f_a = f_k^2/4 - k^3 f_k/2 + k^2 f$ forces a nonzero linear term $c_1(a) = -2\sqrt{2}\,\pi/(1 - a)^{3/2}$ in $f(a, k) = f_0(a) + c_1(a) k + c_2(a) k^2 + O(k^3)$.{{< /marginnote >}}

```js
await show`With[{f = Pi^2/(1 - a)^2 + c1[a] k + c2[a] k^2}, With[{res = Series[D[f, a] - D[f, k]^2/4 + k^3 D[f, k]/2 - k^2 f, {k, 0, 1}]}, Simplify[{Coefficient[Normal[res], k, 0], Coefficient[Normal[res], k, 1]} /. c1 -> Function[t, -2 Sqrt[2] Pi/(1 - t)^(3/2)]]]]`
```

$$
\left\{0,-\frac{\sqrt{2} \pi  (3+2 (-1+a) \text{c2}(a))}{(1-a)^{5/2}}\right\}
$$

{{< marginnote >}}Solving the $O(k^1)$ coefficient for $c_2(a)$ yields $c_2(a) = \frac{3}{2(1 - a)}$: the minimum Dirichlet energy $\int_a^1 u'^2\,dt$ with $u(a) = k > 0$, $u(1) = 0$, $\int_a^1 u^2\,dt = 1$ drops linearly at $k = 0^+$ with exact expansion $f(a, k) = \frac{\pi^2}{(1-a)^2} - \frac{2\sqrt{2}\pi}{(1-a)^{3/2}} k + \frac{3}{2(1-a)} k^2 + O(k^3)$!{{< /marginnote >}}

```js
await show`With[{f = Pi^2/(1 - a)^2 - 2 Sqrt[2] Pi/(1 - a)^(3/2) k + c2[a] k^2}, Simplify[Solve[Coefficient[Normal[Series[D[f, a] - D[f, k]^2/4 + k^3 D[f, k]/2 - k^2 f, {k, 0, 1}]], k, 1] == 0, c2[a]]]]`
```

$$
\left\{\left\{\text{c2}(a)\to \frac{3}{2-2 a}\right\}\right\}
$$

{{< marginnote >}}Continuous LQR via Bellman's HJB PDE (Ch. IX, Exercise 5): minimizing $\int_0^T (x^2 + u^2)\,dt$ with $\dot x = -a x + u$, $x(0) = c$ gives $f_T = \min_u[c^2 + u^2 + (-a c + u)f_c] = c^2 - a c f_c - \frac{1}{4} f_c^2$; substituting the quadratic ansatz $f(c, T) = P(T) c^2$ collapses the PDE directly to the scalar **Riccati ODE** $P'(T) = 1 - 2 a P(T) - P(T)^2$, $P(0) = 0$, solved in closed form!{{< /marginnote >}}

```js
await show`With[{f = P[T] c^2}, With[{ric = Simplify[(D[f, T] - (c^2 - a c D[f, c] - D[f, c]^2/4))/c^2]}, {ric == 0, FullSimplify[ExpToTrig[TrigToExp[P[T] /. First[DSolve[{ric == 0, P[0] == 0}, P[T], T]]]], Element[a, Reals] && T >= 0]}]]`
```

$$
\begin{aligned}
\left\{-1+2 a P(T)+P(T)^2+P'(T)=0,\right.
\\ &\qquad \left.-a+\sqrt{1+a^2} \tanh \left(\sqrt{1+a^2} T+\sinh ^{-1}(a)\right)\right\}
\end{aligned}
$$

## Beyond the Book {#sec:var-beyond}

**Viscosity solutions of HJB PDEs.** Bellman carefully qualified Chapter IX as formal because HJB value functions typically develop corners (shocks in $v(c, T)$ where characteristics cross), breaking classical $C^1$ solutions and the uniqueness argument of §24. In 1983, Michael Crandall and Pierre-Louis Lions{{< cite "crandall1983" >}} invented **viscosity solutions** — testing the PDE from above and below with smooth tangent functions at corners — proving global existence, uniqueness, and stability for general HJB PDEs, while Barles and Souganidis{{< cite "barles1991" >}} proved that monotone, consistent, stable finite-difference schemes (generalizing Bellman's §8 and §11 discretizations) converge to the unique viscosity solution!

**Kalman's continuous LQR and $L_\infty$ viscosity control.** Exercise 5 of Chapter IX — quadratic cost with linear dynamics yielding the Riccati ODE — was elevated three years later by Rudolf Kalman{{< cite "kalman1960" >}} into the general multi-dimensional **Linear–Quadratic Regulator (LQR)** and duality with the Kalman filter. And Bellman's §25 Chebyshev minimax problem $\min \max_{0 \le t \le T} \lvert u(t) - a\rvert$ was rigorously solved in continuous time by Barron and Ishii,{{< cite "barron1989" >}} who proved that its value function is the unique viscosity solution of the degenerate HJB inequality $\max\{g(x) - f,\; f_T - H(x, f_x)\} = 0$.

## Exercises {#sec:var-exercises}

{{< thm kind="exercise" label="ex:var-beltrami" >}}
Apply Bellman's determinantal equation {{< eqref "eq:var-det" >}} to the autonomous infinite-horizon problem $\min \int_0^\infty F(x, \dot x)\,dt$ (so $G(x, v) = v$) and show that it yields the classical Beltrami identity $F - v F_v = 0$ (zero-energy first integral). Compute the optimal feedback $v(x) < 0$ for $F(x, v) = e^{-x}(1 + v^2)$ and check that it minimizes $F(x, v)/(-v)$.
{{< /thm >}}

{{< details summary="Solution" >}}
With $G(x, v) = v$, $G_v = 1$, so {{< eqref "eq:var-det" >}} reduces directly to the Beltrami identity $F(x, v) - v F_v(x, v) = 0$. For $F(x, v) = e^{-x}(1 + v^2)$, this becomes $e^{-x}(1 - v^2) = 0$, giving the unique negative optimal velocity $v = -1$ and marginal cost $f'(x) = \min_{v < 0}\frac{e^{-x}(1 + v^2)}{-v} = 2 e^{-x}$ (hence $f(c) = 2(1 - e^{-c})$).

{{< marginnote >}}Beltrami determinant $F G_v - G F_v = 0$ for minimizing $\int_0^\infty e^{-x}(1 + v^2)\,dt$ with $\dot x = v < 0$: yields $v = -1$ and $f'(x) = 2 e^{-x}$.{{< /marginnote >}}

```js
await show`With[{F = Exp[-x] (1 + v^2), G = v}, {Solve[F D[G, v] - G D[F, v] == 0 && v < 0, v], Simplify[(F/(-G)) /. v -> -1]}]`
```

$$
\left\{\{\{v\to -1\}\},2 e^{-x}\right\}
$$

{{< /details >}}
