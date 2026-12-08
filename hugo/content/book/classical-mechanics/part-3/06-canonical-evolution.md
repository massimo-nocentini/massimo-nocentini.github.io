---
title: "Canonical Evolution"
linkTitle: "Canonical Evolution"
weight: 20
label: "ch:evolution"
---

{{< newthought "Time evolution itself is a canonical transformation." />}} In Chapter 6 of SICM, Sussman and Wisdom reveal two complementary ways to generate and manipulate Hamiltonian evolution directly inside the canonical group: first through the **Hamilton–Jacobi partial differential equation**, where a single generating function $W(t, q, \alpha)$ straightens all trajectories into constant momenta and coordinates (and where the classical action $S(t_2, q_2; t_1, q_1)$ is revealed to be the exact Type-1 generator of time evolution!); and second through **Lie transforms and Lie series**, which exponentiate the Poisson-bracket derivation $\mathcal{L}_W = \{\cdot, W\}$ to construct explicit, manifestly canonical power series without solving implicit generating-function equations.{{< cite "sussman2015,arnold1980,steinberg1986,wisdom1991" >}}

## The Hamilton–Jacobi Equation {#sec:evol-hj}

Suppose we seek a Type-2 generating function $W(t, q, \alpha)$ (with new momenta $p' = \alpha$ and new coordinates $q' = \beta$) that transforms a given Hamiltonian $H(t, q, p)$ into an identically zero new Hamiltonian $H'(t, \beta, \alpha) \equiv 0$. Since $H' \equiv 0$ implies $\dot\alpha = 0$ and $\dot\beta = 0$, the new phase-space coordinates $(\beta, \alpha)$ are simply constants of integration! By the Type-2 relation $H' - H\circ C = \partial_0 W$ with $p = \partial_1 W$, this requires $W$ to satisfy the **Hamilton–Jacobi equation**{{< index "Hamilton–Jacobi equation" >}}:

$$
\partial_0 W(t, q, \alpha) + H\bigl(t,\, q,\, \partial_1 W(t, q, \alpha)\bigr) = 0. \label{eq:evol-hj}
$$

{{< theorem note="Jacobi's Complete-Integral Theorem" label="thm:evol-jacobi" >}}
If $W(t, q, \alpha)$ is a complete solution of the Hamilton–Jacobi equation {{< eqref "eq:evol-hj" >}} depending on $n$ independent constants $\alpha = (\alpha_1, \dots, \alpha_n)$ with $\det(\partial_1\partial_2 W) \ne 0$, then solving the $n$ algebraic equations $\beta = \partial_2 W(t, q, \alpha)$ for $q(t; \alpha, \beta)$ and setting $p(t) = \partial_1 W(t, q(t), \alpha)$ yields the general solution of Hamilton's equations for $H$.
{{< /theorem >}}

{{< proof >}}
Because $\det(\partial_1\partial_2 W) \ne 0$, $W$ defines a valid Type-2 canonical transformation $(t, q, p) = C(t, \beta, \alpha)$ with transformed Hamiltonian $H' = H\circ C + \partial_0 W = 0$ by {{< eqref "eq:evol-hj" >}}. Every solution of $H' = 0$ has constant $(\beta, \alpha)$; pushing this constant path forward through the canonical map $C$ yields a solution $(q(t), p(t))$ of Hamilton's equations for $H$.
{{< /proof >}}

When $H(q, p)$ is time-independent, separating time via $W(t, q, \alpha) = W_s(q, \alpha) - E(\alpha)t$ reduces {{< eqref "eq:evol-hj" >}} to the time-independent Hamilton–Jacobi equation $H(q, \partial_1 W_s) = E$:

- **Harmonic oscillator** ($H = \frac{p^2}{2m} + \frac{1}{2}m\omega^2 q^2$): setting $\alpha = E$, $(\partial_q W_s)^2 = 2mE - m^2\omega^2 q^2$ integrates to $W_s(q, E) = \int \sqrt{2mE - m^2\omega^2 q^2}\,dq$, and $\beta = \partial_E W = \frac{1}{\omega}\arcsin\bigl(\sqrt{\frac{m\omega^2}{2E}} q\bigr) - t$ inverts immediately to $q(t) = \sqrt{\frac{2E}{m\omega^2}}\sin\bigl(\omega(t + \beta)\bigr)$!
- **Kepler problem in spherical coordinates** ($H = \frac{1}{2m}(p_r^2 + \frac{p_\theta^2}{r^2} + \frac{p_\phi^2}{r^2\sin^2\theta}) - \frac{\mu}{r}$): separating $W(t, r, \theta, \phi; E, L, L_z) = -Et + L_z\phi + W_\theta(\theta) + W_r(r)$ decouples all three coordinates completely!
- **Action as generator:** Along any solution path, $D(W\circ\sigma) = \partial_0 W + \partial_1 W\cdot Dq = -H + p\cdot Dq = L\circ\Gamma[q]$, so the classical action $S(t_2, q_2; t_1, q_1)$ evaluated on the realized trajectory between $(t_1, q_1)$ and $(t_2, q_2)$ satisfies $\partial_{q_2} S = p_2$, $\partial_{q_1} S = -p_1$, $\partial_{t_2} S = -H_2$ — it is literally the Type-1 generating function $F_1$ of finite-time evolution!

## Time Evolution Is Canonical {#sec:evol-canonical}

Because the classical action generates finite-time Hamiltonian evolution (equivalently, because $\dot{M} = J(D^2 H)M$ gives $\frac{d}{dt}(M^T J M) = M^T\bigl((D^2 H)J^T J + J^2(D^2 H)\bigr)M = M^T(D^2 H - D^2 H)M \equiv 0$ along any linearized flow), the time-$\Delta$ evolution operator $\Phi^H_\Delta$ is a canonical transformation for every $\Delta$. This immediately re-proves Liouville's theorem AND proves that **Poincaré surfaces of section are area-preserving**!

{{< fig src="images/classical-mechanics/fig-6-1.jpg" label="fig:sicm-6-1" alt="A 2D region R' in phase space at time t' evolved forward by time interval Delta to region R at time t' + Delta, preserving the Poincare integral invariant." short="SICM Fig. 6.1: Canonical time evolution preserves Poincaré integral invariants" >}}SICM Figure 6.1 (CC BY-NC-SA 3.0, MIT Press). Time evolution maps a 2D phase-space region $R'$ at time $t'$ canonically to $R$ at time $t' + \Delta$, preserving the Poincaré integral invariant $\iint \omega$.{{< /fig >}}

## Lie Transforms, Lie Series, and Exponential Identities {#sec:evol-lie}

Generating functions $F_1, F_2$ suffer from a practical flaw: they mix old and new variables implicitly, requiring nonlinear inversion to obtain $(q, p)$ from $(q', p')$. **Lie transforms**{{< index "Lie transform" >}} overcome this completely by flowing along an auxiliary autonomous Hamiltonian $W(q, p)$ for parameter $\epsilon$. Define the **Lie derivative**{{< index "Lie derivative" >}} operator $\mathcal{L}_W$ acting on any phase-space function $F$ (SICM convention) by

$$
\mathcal{L}_W F := \{F, W\}, \label{eq:evol-lie-deriv}
$$

and its exponential, the **Lie series**{{< index "Lie series" >}} (or **Lie transform**), by

$$
E_{\epsilon, W} F := e^{\epsilon \mathcal{L}_W} F := \sum_{k=0}^\infty \frac{\epsilon^k}{k!}\,\mathcal{L}_W^k F = F + \epsilon\{F, W\} + \frac{\epsilon^2}{2!}\{\{F, W\}, W\} + \cdots. \label{eq:evol-lie-series}
$$

When $W = H$ is the system's autonomous Hamiltonian and $\epsilon = t - t_0$, Hamilton's law $\dot{F} = \{F, H\} = \mathcal{L}_H F$ implies that $e^{(t-t_0)\mathcal{L}_H} F$ is the exact Taylor expansion in time of $F$ evaluated along the trajectory! More generally, for any smooth generator $W$, the map $C_\epsilon := E_{\epsilon, W}\,\mathrm{id}$ is an **explicit, manifestly canonical transformation** whose inverse is simply $C_\epsilon^{-1} = E_{-\epsilon, W}\,\mathrm{id}$!

{{< fig src="images/classical-mechanics/fig-6-2.jpg" label="fig:sicm-6-2" alt="Commutative diagram showing how a Lie transform maps an initial state and transforms trajectories of H into trajectories of H' = E_{eps,W} H." short="SICM Fig. 6.2: Transforming trajectories via a Lie transform" >}}SICM Figure 6.2 (CC BY-NC-SA 3.0, MIT Press). Transforming a Hamiltonian trajectory via a Lie transform: the transformed observable obeys $E_{\epsilon, W}(F\circ\Phi^H_t) = (E_{\epsilon, W} F)\circ\Phi^{E_{\epsilon, W}H}_t$.{{< /fig >}}

{{< proposition note="Homomorphism and Canonicity of Lie Transforms" label="prop:evol-lie-hom" >}}
Because $\mathcal{L}_W = \{\cdot, W\}$ is a derivation of both the pointwise product (Leibniz rule) and the Poisson bracket (Jacobi identity), its exponential $E_{\epsilon, W} = e^{\epsilon\mathcal{L}_W}$ satisfies, wherever the series converges:
1. $E_{\epsilon, W}(F G) = (E_{\epsilon, W} F)(E_{\epsilon, W} G)$ and $E_{\epsilon, W}(f \circ F) = f \circ (E_{\epsilon, W} F)$;
2. $E_{\epsilon, W}\{F, G\} = \{E_{\epsilon, W} F,\, E_{\epsilon, W} G\}$;
3. In particular, applying $E_{\epsilon, W}$ to the canonical coordinates $(q, p)$ preserves all fundamental brackets $\{q', p'\} = \{q, p\} = I$, proving every Lie transform is canonical!
{{< /proposition >}}

{{< proof >}}
By induction using the Leibniz rule $\mathcal{L}_W(FG) = (\mathcal{L}_W F)G + F(\mathcal{L}_W G)$, we obtain the binomial identity $\mathcal{L}_W^n(FG) = \sum_{k=0}^n \binom{n}{k}(\mathcal{L}_W^k F)(\mathcal{L}_W^{n-k} G)$. Multiplying by $\epsilon^n/n!$ and summing over $n \ge 0$ gives the Cauchy product $(e^{\epsilon\mathcal{L}_W}F)(e^{\epsilon\mathcal{L}_W}G)$. The Jacobi identity makes $\mathcal{L}_W\{F, G\} = \{\mathcal{L}_W F, G\} + \{F, \mathcal{L}_W G\}$ an identical derivation of the Poisson bracket, so the exact same Cauchy-product argument proves (2) and hence (3).
{{< /proof >}}

{{< fig src="images/classical-mechanics/ch6-lie-flow.svg" label="fig:wl-ch6-lie-flow" alt="Two-panel Wolfram vector graphic: left compares orders 2, 4, and 6 of the Lie series e^{t L_H} q0 against exact cos(t) for the harmonic oscillator; right shows a phase-space disc sheared along the nonlinear pendulum flow at t=0, 1.8, 3.6 preserving exact area." short="Wolfram check: Lie-series convergence and canonical pendulum flow" >}}Wolfram kernel illustration of Chapter 6: left, progressive convergence of truncated Lie series $e^{t\mathcal{L}_H} q_0$ (orders 2, 4, 6) to the exact harmonic-oscillator trajectory $\cos t$; right, canonical time evolution of a phase-space disc under the pendulum Hamiltonian $H = \frac{1}{2}p^2 - \cos q$ at $t = 0, 1.8, 3.6$ preserving phase area identically.{{< /fig >}}

Finally, SICM Section 6.5 records the **Baker–Campbell–Hausdorff (BCH)** identity for non-commuting operators $A, B$:

$$
e^{\epsilon A} e^{\epsilon B} = \exp\!\left(\epsilon(A + B) + \frac{\epsilon^2}{2}[A, B] + \frac{\epsilon^3}{12}\bigl([A, [A, B]] + [B, [B, A]]\bigr) + \cdots\right), \label{eq:evol-bch}
$$

which explains why splitting a Hamiltonian $H = H_A + H_B$ into integrable kinetic and potential flows $e^{\Delta t\,\mathcal{L}_{H_A}} e^{\Delta t\,\mathcal{L}_{H_B}}$ (a **symplectic integrator**{{< index "symplectic integrator" >}}) evolves an exact nearby shadow Hamiltonian $\tilde{H} = H + O(\Delta t)$ without secular energy drift!

## In Wolfram Language {#sec:evol-wl}

We verify every Hamilton–Jacobi, canonical-evolution, Lie-series, and BCH identity of SICM Chapter 6 as pure one-line Wolfram expressions!

{{< marginnote >}}Section 6.1.1 (Harmonic Oscillator Hamilton–Jacobi): Integrating $W_s(q, E) = \int \sqrt{2mE - m^2\omega^2 q^2}\,dq$ and verifying that $W(t, q, E) = W_s(q, E) - Et$ satisfies $\partial_t W + \frac{(\partial_q W)^2}{2m} + \frac{1}{2}m\omega^2 q^2 = 0$, while $\beta = \partial_E W$ solves to $q(t) = \sqrt{\frac{2E}{m\omega^2}}\sin(\omega(t + \beta))$!{{< /marginnote >}}

```js
await show`With[{w = Integrate[Sqrt[2 m eE - m^2 \[Omega]^2 q^2], q] - eE t}, {Simplify[D[w, t] + D[w, q]^2/(2 m) + (1/2) m \[Omega]^2 q^2], Simplify[D[w, eE], m > 0 && \[Omega] > 0 && eE > 0]}]`
```

$$
\bigl\{\partial_t W + H(q, \partial_q W),\; \partial_E W\bigr\}_{\text{HO}} = \left\{0,-t+\frac{\tan ^{-1}\left(\frac{q \omega }{\sqrt{\frac{2 \text{eE}}{m}-q^2 \omega ^2}}\right)}{\omega }\right\}
$$

{{< marginnote >}}Section 6.1.2 (Kepler Problem Hamilton–Jacobi): Verifying that the separated principal function $W(t, r, \theta, \phi) = -Et + L_z\phi + W_\theta(\theta) + W_r(r)$ with $W'_\theta = \sqrt{L^2 - L_z^2/\sin^2\theta}$ and $W'_r = \sqrt{2m(E + \mu/r) - L^2/r^2}$ annihilates the full 3D spherical Kepler Hamilton–Jacobi equation identically!{{< /marginnote >}}

```js
await show`With[{pr = Sqrt[2 m (eE + \[Mu]/r) - L^2/r^2], pth = Sqrt[L^2 - Lz^2/Sin[\[Theta]]^2], pph = Lz}, Simplify[-eE + (1/(2 m)) (pr^2 + pth^2/r^2 + pph^2/(r^2 Sin[\[Theta]]^2)) - \[Mu]/r]]`
```

$$
\bigl(\partial_t W + H_{\text{Kepler}}(\partial_1 W)\bigr) = 0
$$

{{< marginnote >}}Section 6.1.4 (The Action Generates Time Evolution): Evaluating the free-particle action $S(t_2, q_2; t_1, q_1) = \frac{m(q_2 - q_1)^2}{2(t_2 - t_1)}$ as a Type-1 generating function yields $p_2 = \partial_{q_2} S$, $p_1 = -\partial_{q_1} S$, and exact free-particle evolution $(q_2, p_2) = (q_1 + \frac{p_1}{m}(t_2 - t_1),\, p_1)$ with $-\partial_{t_2} S = \frac{p_2^2}{2m} = H$!{{< /marginnote >}}

```js
await show`With[{sAct = m (q2 - q1)^2/(2 (t2 - t1))}, With[{sol = First[Solve[{p2 == D[sAct, q2], p1 == -D[sAct, q1]}, {q2, p2}]]}, {{q2, p2} /. sol, Simplify[-D[sAct, t2] /. sol]}]]`
```

$$
\bigl\{(q_2, p_2),\; -\partial_{t_2} S\bigr\}_{\text{free}} = \left\{\left\{-\frac{-m \text{q1}+\text{p1} \text{t1}-\text{p1} \text{t2}}{m},\text{p1}\right\},\frac{\text{p1}^2}{2 m}\right\}
$$

{{< marginnote >}}Section 6.2 (Harmonic Oscillator Finite-Time Evolution Is Canonical): Verifying directly that the time-$\Delta t$ evolution matrix $M(\Delta t)$ of the harmonic oscillator satisfies $M(\Delta t)^T J M(\Delta t) - J = 0$ for all $\Delta t$!{{< /marginnote >}}

```js
await show`With[{m = {{Cos[\[Omega] dt], Sin[\[Omega] dt]/(m0 \[Omega])}, {-m0 \[Omega] Sin[\[Omega] dt], Cos[\[Omega] dt]}}, j = {{0, 1}, {-1, 0}}}, {Simplify[Transpose[m] . j . m - j], Simplify[Det[m]]}]`
```

$$
\bigl\{M(\Delta t)^T J M(\Delta t) - J,\; \det M(\Delta t)\bigr\}_{\text{HO}} = \left\{\left(
\begin{array}{cc}
 0 & 0 \\
 0 & 0 \\
\end{array}
\right),1\right\}
$$

{{< marginnote >}}Section 6.4 (SICM's `exp(eps D)` Taylor series): Verifying $\sum_{k=0}^5 \frac{\epsilon^k}{k!} D^k f(x)$ on $\sin(x)$ at $x = 0$ and $\sqrt{1 + x}$ at $x = 0$ — reproducing SICM Section 6.4's exact `series:for-each` displays!{{< /marginnote >}}

```js
await show`{Table[(\[Epsilon]^k/k!) (D[Sin[x], {x, k}] /. x -> 0), {k, 0, 5}], Table[(\[Epsilon]^k/k!) (D[Sqrt[1 + x], {x, k}] /. x -> 0), {k, 0, 5}]}`
```

$$
\begin{pmatrix} (e^{\epsilon D}\sin)(0) \\ (e^{\epsilon D}\sqrt{1+\cdot})(0) \end{pmatrix}_{k=0}^5 = \left(
\begin{array}{cccccc}
 0 & \epsilon  & 0 & -\frac{\epsilon ^3}{6} & 0 & \frac{\epsilon ^5}{120} \\
 1 & \frac{\epsilon }{2} & -\frac{\epsilon ^2}{8} & \frac{\epsilon ^3}{16} & -\frac{5 \epsilon ^4}{128} & \frac{7 \epsilon ^5}{256} \\
\end{array}
\right)
$$

{{< marginnote >}}Section 6.3–6.4: Reusable pure **Lie derivative** $\mathcal{L}_W F = \{F, W\}$ and order-$N$ **Lie series** $E^{(N)}_{\epsilon, W} F = \sum_{k=0}^N \frac{\epsilon^k}{k!}\mathcal{L}_W^k F$ on canonical coordinates `(qs, ps)`.{{< /marginnote >}}

```js
const lieSeries = await show`Function[{wExpr, fExpr, qs, ps, eps, ord}, With[{ld = Function[g, Simplify[D[g, {qs}] . D[wExpr, {ps}] - D[g, {ps}] . D[wExpr, {qs}]]]}, Sum[(eps^k/k!) Nest[ld, fExpr, k], {k, 0, ord}]]]`
```

$$
\begin{aligned}
E_{\epsilon, W}^{(N)} = {} & \{\text{wExpr},\text{fExpr},\text{qs},\text{ps},\text{eps},\text{ord}\}\mapsto \text{With}\left[\left\{\text{ld}=g\mapsto \text{Simplify}\left[\frac{\partial g}{\partial \text{qs}}.\frac{\partial \text{wExpr}}{\partial \text{ps}}\right.\right.\right.
\\ &\qquad \left.\left.\left.-\frac{\partial g}{\partial \text{ps}}.\frac{\partial \text{wExpr}}{\partial \text{qs}}\right]\right\},\sum _{k=0}^{\text{ord}} \frac{\text{eps}^k \text{Nest}[\text{ld},\text{fExpr},k]}{k!}\right]
\end{aligned}
$$

{{< marginnote >}}Section 6.4 (Harmonic Oscillator Evolution via Lie Series): Applying `${lieSeries}` with $H = \frac{p^2}{2m} + \frac{1}{2}m\omega^2 q^2$ to $(q, p)$ to order $4$ recovers the exact Taylor expansions of $q\cos\omega t + \frac{p}{m\omega}\sin\omega t$ and $p\cos\omega t - m\omega q\sin\omega t$!{{< /marginnote >}}

```js
await show`With[{hHo = p^2/(2 m) + (1/2) m \[Omega]^2 q^2}, {Collect[${lieSeries}[hHo, q, {q}, {p}, t, 4], {q, p}], Collect[${lieSeries}[hHo, p, {q}, {p}, t, 4], {q, p}]}]`
```

$$
\begin{aligned}
E^{(4)}_{t, H_{\text{HO}}}(q, p) = {} & \left\{p \left(\frac{t}{m}-\frac{t^3 \omega ^2}{6 m}\right)+q \left(1-\frac{t^2 \omega ^2}{2}+\frac{t^4 \omega ^4}{24}\right),\right.
\\ &\qquad \left.q \left(-m t \omega ^2+\frac{1}{6} m t^3 \omega ^4\right)+p \left(1-\frac{t^2 \omega ^2}{2}+\frac{t^4 \omega ^4}{24}\right)\right\}
\end{aligned}
$$

{{< marginnote >}}Section 6.4 (Nonlinear Pendulum Evolution via Lie Series): Computing the order-$3$ Lie-series evolution $e^{t\mathcal{L}_H}\theta$ for the nonlinear pendulum $H = \frac{p^2}{2\alpha} - \beta\cos\theta$, exposing the nonlinear $\sin\theta$ and $\cos\theta$ couplings!{{< /marginnote >}}

```js
await show`With[{hPend = p^2/(2 \[Alpha]) - \[Beta] Cos[\[Theta]]}, Collect[Expand[${lieSeries}[hPend, \[Theta], {\[Theta]}, {p}, t, 3]], t]]`
```

$$
E^{(3)}_{t, H_{\text{pend}}}(\theta) = \frac{p t}{\alpha }+\theta -\frac{p t^3 \beta  \cos (\theta )}{6 \alpha ^2}-\frac{t^2 \beta  \sin (\theta )}{2 \alpha }
$$

{{< marginnote >}}Section 6.3 (Proposition — Canonicity of Lie Transforms): For a nonlinear generator $W(q, p) = q^2 p + \frac{1}{3}p^3$, transforming $(q, p) \mapsto (Q, P) = E^{(4)}_{\epsilon, W}(q, p)$ preserves the fundamental Poisson bracket $\{Q, P\} = 1 + O(\epsilon^5)$ identically through order $\epsilon^4$!{{< /marginnote >}}

```js
await show`With[{w = q^2 p + (1/3) p^3}, With[{qn = ${lieSeries}[w, q, {q}, {p}, \[Epsilon], 4], pn = ${lieSeries}[w, p, {q}, {p}, \[Epsilon], 4]}, Series[D[qn, q] D[pn, p] - D[qn, p] D[pn, q], {\[Epsilon], 0, 4}] // Normal]]`
```

$$
\bigl\{E^{(4)}_{\epsilon, W}(q),\; E^{(4)}_{\epsilon, W}(p)\bigr\}_{(q, p)} \bmod \epsilon^5 = 1
$$

{{< marginnote >}}Section 6.5 (Baker–Campbell–Hausdorff Identity {{< eqref "eq:evol-bch" >}}): Expanding $\log(e^{\epsilon A} e^{\epsilon B})$ for two non-commuting $2\times 2$ matrices $A = \begin{pmatrix}0 & 1 \\ 0 & 0\end{pmatrix}$ and $B = \begin{pmatrix}0 & 0 \\ 1 & 0\end{pmatrix}$ matches $\epsilon(A+B) + \frac{\epsilon^2}{2}[A,B] + \frac{\epsilon^3}{12}([A,[A,B]]+[B,[B,A]])$ through $O(\epsilon^3)$!{{< /marginnote >}}

```js
await show`With[{a = {{0, 1}, {0, 0}}, b = {{0, 0}, {1, 0}}, comm = Function[{x, y}, x . y - y . x]}, With[{prod = MatrixExp[\[Epsilon] a] . MatrixExp[\[Epsilon] b], bch = MatrixExp[\[Epsilon] (a + b) + (\[Epsilon]^2/2) comm[a, b] + (\[Epsilon]^3/12) (comm[a, comm[a, b]] + comm[b, comm[b, a]])]}, Normal[Series[prod - bch, {\[Epsilon], 0, 3}]]]]`
```

$$
\bigl(e^{\epsilon A} e^{\epsilon B} - e^{\text{BCH}_3(\epsilon A, \epsilon B)}\bigr) \bmod \epsilon^4 = \left(
\begin{array}{cc}
 0 & 0 \\
 0 & 0 \\
\end{array}
\right)
$$

## Exercises {#sec:evol-exercises}

{{< thm kind="exercise" note="Companion Exercise — Exponential Homomorphism on a Product" label="ex:evol-hom" >}}
Verify explicitly through order $\epsilon^3$ that for the harmonic-oscillator generator $W = \frac{1}{2}(p^2 + q^2)$ and observables $F = q$, $G = p$, the Lie series obeys the algebra homomorphism property $E_{\epsilon, W}(FG) = (E_{\epsilon, W} F)(E_{\epsilon, W} G) + O(\epsilon^4)$.
{{< /thm >}}

{{< details summary="Solution" >}}
Since $\mathcal{L}_W(q) = p$, $\mathcal{L}_W(p) = -q$, and $\mathcal{L}_W(qp) = p^2 - q^2$, expanding both $E_{\epsilon, W}(qp)$ and $(E_{\epsilon, W} q)(E_{\epsilon, W} p)$ to order $\epsilon^3$ produces $qp + \epsilon(p^2 - q^2) - 2\epsilon^2 qp - \frac{2}{3}\epsilon^3(p^2 - q^2)$ with zero discrepancy!

{{< marginnote >}}Verifying the Lie-series product homomorphism $E_{\epsilon, W}(qp) - (E_{\epsilon, W} q)(E_{\epsilon, W} p) = O(\epsilon^4)$ via `${lieSeries}`.{{< /marginnote >}}

```js
await show`With[{w = (1/2) (p^2 + q^2)}, With[{lhs = ${lieSeries}[w, q p, {q}, {p}, \[Epsilon], 3], rhs = ${lieSeries}[w, q, {q}, {p}, \[Epsilon], 3] ${lieSeries}[w, p, {q}, {p}, \[Epsilon], 3]}, {Collect[Expand[lhs], \[Epsilon]], Normal[Series[lhs - rhs, {\[Epsilon], 0, 3}]]}]]`
```

$$
\bigl\{E^{(3)}_{\epsilon, W}(qp),\; E^{(3)}_{\epsilon, W}(qp) - E^{(3)}_{\epsilon, W}(q)E^{(3)}_{\epsilon, W}(p) \bmod \epsilon^4\bigr\} = \left\{p q+\left(p^2-q^2\right) \epsilon -2 p q \epsilon ^2+\left(-\frac{2 p^2}{3}+\frac{2 q^2}{3}\right) \epsilon ^3,0\right\}
$$
{{< /details >}}
