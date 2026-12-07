---
title: "Continuous Stochastic Decision Processes and Relaxed Controls"
linkTitle: "Continuous Stochastic Processes"
weight: 80
label: "ch:cgold"
---

{{< newthought "In Chapter II, the discrete three-choice gold-mining problem" />}} defied clean analysis: Karlin and Shapiro's counterexample fractured the $(x, y)$-quadrant into disconnected decision regions. In Chapter VIII (developed with R. S. Lehman{{< cite "bellman1954gold" >}}), Bellman passes to a **continuous-time limit** — and confronts a foundational phenomenon of optimal control: **chattering along a switching ray**, whose limit cannot be realized by any pure control and forces the invention of **relaxed (time-shared) controls**. Armed with variational switching functions $K_i(t)$, Bellman solves the continuous two-choice, finite-horizon, three-choice, and nonlinear-utility problems completely — and uncovers an astonishing invariance that warns against naive continuous approximations!{{< cite "bellman1957" >}}

## Why Naive PDEs Stall and Why Mixing Is Forced {#sec:cgold-relaxed}

Rescaling Chapter 2's survival probabilities to $1 - q_1\delta$ and $1 - q_2\delta$ and mining fractions to $r_1\delta$ and $r_2\delta$ ($q_i, r_i > 0$), formal Taylor expansion as $\delta \to 0$ yields the degenerate first-order HJB PDE (§2)

$$
0 = \max\Bigl\{r_1 x - q_1 f - r_1 x \frac{\partial f}{\partial x},\;\; r_2 y - q_2 f - r_2 y \frac{\partial f}{\partial y}\Bigr\}, \label{eq:cgold-pde}
$$

which lacked a rigorous existence–uniqueness theory in 1957 (non-smooth kinks across switching rays!). Meanwhile, the discrete switching ray $(1 - q_1\delta) r_1 x / q_1 = (1 - q_2\delta) r_2 y / q_2$ converges as $\delta \to 0$ to

$$
L\!: \quad q_1 r_2 y = q_2 r_1 x. \label{eq:cgold-L}
$$

Look closely at what a discrete optimal path does near $L$ (§4): below $L$ it moves horizontally left (mine $A$) until it crosses $L$, then vertically down (mine $B$) until it crosses back, **zig-zagging (chattering)** tightly along $L$ toward the origin! As $\delta \to 0$, this chattering path converges to smooth motion *directly along $L$* — a direction that **no pure policy ($A$ alone or $B$ alone) can follow**!

Bellman's remedy (§5–7) is **mixing over infinitesimal intervals** (what optimal control later called **relaxed controls**{{< index "relaxed controls" >}}): over each $[k\Delta, (k+1)\Delta]$, devote fraction $\phi_1(k\Delta)$ to $A$ and $\phi_2(k\Delta) = 1 - \phi_1(k\Delta)$ to $B$. Because permuting $A$ and $B$ within an interval of length $\Delta$ changes the state only at $O(\Delta^2)$, letting $\Delta \to 0$ yields the smooth controlled ODE system for reserves $(x, y)$, survival probability $p(t)$, and expected cumulative gold $f(t)$:

$$
\dot x = -\phi_1 r_1 x, \qquad \dot y = -\phi_2 r_2 y, \qquad \dot p = -p(\phi_1 q_1 + \phi_2 q_2), \qquad \dot f = p(\phi_1 r_1 x + \phi_2 r_2 y), \label{eq:cgold-ode}
$$

with $x(0) = x_0$, $y(0) = y_0$, $p(0) = 1$, $f(0) = 0$, and relaxed controls $\phi_1, \phi_2 \ge 0$, $\phi_1 + \phi_2 = 1$.

## Variational Switching Functions and the Singular Sliding Arc {#sec:cgold-var}

Perturbing $\bar\phi_i = \phi_i + \varepsilon\beta_i$ ($\beta_1 + \beta_2 = 0$), setting $B_i(t) = \int_0^t \beta_i(s)\,ds$, and integrating by parts (§8) gives $\bar f(T) - f(T) = \varepsilon\int_0^T (K_1 \beta_1 + K_2 \beta_2)\,dt + o(\varepsilon)$, where the **switching functions**{{< index "switching functions" >}} $K_i(t)$ satisfy the remarkably clean commutator identity (§9):

$$
\frac{d}{dt}\bigl(K_1(t) - K_2(t)\bigr) = p(t)\bigl(q_1 r_2 y(t) - q_2 r_1 x(t)\bigr). \label{eq:cgold-Kdiff}
$$

Whenever $K_1(t) > K_2(t)$ we must set $\phi_1 = 1$; whenever $K_2(t) > K_1(t)$, $\phi_2 = 1$; and a **mixed (singular) policy** $0 < \phi_1, \phi_2 < 1$ can occur *only* where $K_1(t) \equiv K_2(t)$, forcing $K_1' - K_2' = 0$ — that is, **precisely on the ray $L$ of {{< eqref "eq:cgold-L" >}}**! To keep the slope $s(t) = y(t)/x(t)$ constant along $L$, $\frac{d}{dt}(y/x) = (r_1 \phi_1 - r_2 \phi_2)(y/x) = 0$ forces the unique **sliding-mode mixture**{{< index "sliding mode" >}}

$$
\phi_1^* = \frac{r_2}{r_1 + r_2}, \qquad \phi_2^* = \frac{r_1}{r_1 + r_2}. \label{eq:cgold-slide}
$$

{{< theorem note="Continuous Two-Choice Gold-Mining (Ch. VIII, Theorem 1)" label="thm:cgold-two" >}}
For $T = \infty$, the essentially unique optimal relaxed control for {{< eqref "eq:cgold-ode" >}} uses pure $A$ ($\phi_1 = 1$) below $L$ ($q_1 r_2 y < q_2 r_1 x$), pure $B$ ($\phi_2 = 1$) above $L$ ($q_1 r_2 y > q_2 r_1 x$), and the exact sliding mixture {{< eqref "eq:cgold-slide" >}} once $(x, y)$ reaches $L$, sliding straight down $L$ to the origin.
{{< /theorem >}}

{{< proof >}}
Above $L$, {{< eqref "eq:cgold-Kdiff" >}} gives $(K_1 - K_2)' > 0$: if $A$ ($\phi_1 = 1$) were ever used above $L$, $x$ would decrease while $y$ stayed fixed, keeping the trajectory above $L$ and keeping $K_1 > K_2$ forever; yet pure $A$ eventually drives $y/x \to \infty$, where pure $B$ ($f_B(\infty) = \frac{r_2 y}{q_2 + r_2}$) strictly beats pure $A$ ($f_A(\infty) = \frac{r_1 x}{q_1 + r_1}$). Hence $B$ must be used everywhere above $L$ and symmetrically $A$ everywhere below $L$. On $L$, leaving into either half-plane immediately contradicts optimality, forcing the sliding mixture {{< eqref "eq:cgold-slide" >}}.
{{< /proof >}}

For **finite horizon $T$** (§11), the short-time myopic ray $r_2 y = r_1 x$ splits the quadrant together with $L$ into *three* wedges (when $q_1 \ne q_2$), producing six possible optimal policy chains (e.g., $B \to \text{sliding } AB \to A$ as the remaining horizon runs short and immediate extraction rate overrides hazard risk).

## Complete Resolution of the Three-Choice Problem {#sec:cgold-three}

Adding a compromise choice $C$ (proportion $\phi_3$, depleting $x$ at rate $r_3$, $y$ at rate $r_4$, with hazard $q_3$, §12–17) yields three switching functions $K_1, K_2, K_3$ whose derivatives obey the antisymmetric skew-linear system

$$
K_1' = p(C_1 \phi_2 + C_2 \phi_3), \qquad K_2' = p(-C_1 \phi_1 - C_3 \phi_3), \qquad K_3' = p(-C_2 \phi_1 + C_3 \phi_2), \label{eq:cgold-K3}
$$

governed by three rays through the origin:

$$
C_1 = q_1 r_2 y - q_2 r_1 x, \qquad C_2 = q_1 r_4 y - (q_3 r_1 - q_1 r_3)x, \qquad C_3 = (q_3 r_2 - q_2 r_4)y - q_2 r_3 x,
$$

whose cyclic order in the positive quadrant is controlled by a single **discriminant**

$$
D := q_1 r_2 r_3 + q_2 r_1 r_4 - q_3 r_1 r_2. \label{eq:cgold-D}
$$

{{< theorem note="Continuous Three-Choice Resolution (Ch. VIII, Lemma 4 and Theorems 2–3)" label="thm:cgold-three" >}}
1. **No triple mixture (Lemma 4):** No optimal policy ever mixes $A, B, C$ simultaneously ($\phi_1, \phi_2, \phi_3 > 0$), because $K_1' = K_2' = K_3'$ forces $(\phi_1, \phi_2, \phi_3) \propto (-C_3, -C_2, C_1)$, which can never have all three signs positive simultaneously!
2. **Case $D < 0$ (Theorem 3):** Action $C$ is *never used* anywhere in the quadrant; the solution reduces identically to the two-choice solution with sliding $AB$ along $C_1 = 0$.
3. **Case $D > 0$ with $r_3 > r_4$ (Theorem 2):** The quadrant partitions cleanly into **three** regions — $B$ above $C_3 = 0$, $C$ between a switching ray $L'$ (lying strictly below $C_2 = 0$, Lemma 8) and $C_3 = 0$, and $A$ below $L'$ — with all trajectories funneling onto the single sliding ray $C_3 = 0$ where the mixture $BC$ runs forever!
{{< /theorem >}}

{{< fig src="images/dynamic-programming/cont-gold.svg" label="fig:cont-gold" alt="Two-panel phase portrait of the three-choice continuous gold-mining problem. Left (D > 0): rays C3, C1, C2, and the exact blue A/C switching ray L' strictly below C2, with trajectories starting in B, C, and A all funneling onto the sliding ray C3 (BC mixture). Right (D < 0): rays C2, C1, C3 in reversed order; action C is strictly suboptimal everywhere and trajectories slide down C1 (AB mixture)." short="Continuous three-choice gold-mining: D > 0 versus D < 0" >}}Complete geometric resolution of the three-choice continuous gold-mining problem (Ch. VIII, §§15–16, Theorems 2 and 3) with $q_1 = 1, q_2 = 1, r_1 = 2, r_2 = 2, r_3 = 3/2, r_4 = 1$. Left: $q_3 = 1$ gives $D = q_1 r_2 r_3 + q_2 r_1 r_4 - q_3 r_1 r_2 = 1 > 0$; $C$ is genuinely valuable, trajectories starting in $A$ switch to $C$ across the exact ray $L'$ (blue, slope $\approx 0.4003$, strictly below $C_2$ of slope $1/2$ as proved in Bellman's Lemma 8), and all optimal paths converge to the sliding ray $C_3 = 0$ ($BC$ mixture, red). Right: $q_3 = 3/2$ gives $D = -1 < 0$; the compromise $C$ is too risky and is never used, collapsing the phase portrait to the two-choice sliding ray $C_1 = 0$ ($AB$ mixture, blue). Computed and drawn by the Wolfram kernel.{{< /fig >}}

## The Nonlinear-Utility Surprise (§18) {#sec:cgold-utility}

In Chapter 2, replacing expected gold $\mathbb{E}[R]$ by $\mathbb{E}[e^{bR}]$ bent the straight switching ray into a transcendental curve {{< eqref "eq:gold-exp" >}}. What happens in the continuous two-choice problem if we maximize $\mathbb{E}[u(R)] = -\int_0^\infty u(z(t))\dot p(t)\,dt$ for *any* smooth strictly increasing utility function $u$ ($u' > 0$), where $z(t) = x_0 + y_0 - x(t) - y(t)$ is gold mined by time $t$? Computing the variational switching functions $K_1, K_2$ (§18, eq. 18.7) delivers a shock:

$$
\frac{d}{dt}\bigl(K_1(t) - K_2(t)\bigr) = p(t)\,u'\bigl(z(t)\bigr)\,\bigl(q_1 r_2 y(t) - q_2 r_1 x(t)\bigr). \label{eq:cgold-util}
$$

Because $u'(z(t)) > 0$ everywhere, the sign of $(K_1 - K_2)'$ is **completely independent of $u$**! The optimal relaxed policy — including the exact threshold-probability problem $\max \Pr(R \ge R_0)$ — is **identical** to the linear-utility policy of {{< xref "thm:cgold-two" "full" >}}! Bellman flags this as a vital cautionary tale: passing to a continuous limit shrinks individual gambles to infinitesimal size, wiping out second-order risk aversion (local linearity of $u(z + \Delta z) \approx u(z) + u'(z)\Delta z$) that genuinely matters in discrete steps!

## In Wolfram Language {#sec:cgold-wl}

We check the sliding mixture {{< eqref "eq:cgold-slide" >}}, compute the **exact closed-form continuous value function** $f(x_0, y_0)$ and prove directly that it satisfies Bellman's HJB PDE {{< eqref "eq:cgold-pde" >}}, and verify Lemma 4 (no triple mixture) and the three-choice discriminant {{< eqref "eq:cgold-D" >}} symbolically!

{{< marginnote >}}Sliding-mode value along the ray $L$: with $y_0 = \frac{q_2 r_1}{q_1 r_2} x_0$ and $\phi_1 = \frac{r_2}{r_1+r_2}, \phi_2 = \frac{r_1}{r_1+r_2}$, both mines deplete at the common rate $\rho = \frac{r_1 r_2}{r_1 + r_2}$ while hazard runs at $\bar q = \frac{q_1 r_2 + q_2 r_1}{r_1 + r_2}$, giving the exact closed-form value on $L$.{{< /marginnote >}}

```js
const goldSlideVal = await show`With[{ph1 = r2/(r1 + r2), ph2 = r1/(r1 + r2)}, With[{rho = ph1 r1, qbar = ph1 q1 + ph2 q2}, Simplify[Integrate[Exp[-qbar t] (ph1 r1 x0 + ph2 r2 y0) Exp[-rho t], {t, 0, Infinity}] /. y0 -> (q2 r1)/(q1 r2) x0, r1 > 0 && r2 > 0 && q1 > 0 && q2 > 0]]]`
```

$$
\frac{\text{r1} (\text{q2} \text{r1}+\text{q1} \text{r2}) \text{x0}}{\text{q1} (\text{q2} \text{r1}+(\text{q1}+\text{r1}) \text{r2})}
$$

{{< marginnote >}}Below $L$ ($q_1 r_2 y_0 < q_2 r_1 x_0$), pure $A$ runs until $x(\tau) = x_0 e^{-r_1 \tau}$ hits $L$ at $x(\tau) = \frac{q_1 r_2}{q_2 r_1} y_0$; combining the pure-$A$ integral on $[0, \tau]$ with the survival-weighted sliding value $e^{-q_1 \tau} f_L(x(\tau), y_0)$ yields the exact closed-form value function $f_A(x_0, y_0)$ below $L$!{{< /marginnote >}}

```js
const goldContF = await show`With[{tau = Log[(q2 r1 x0)/(q1 r2 y0)]/r1, fL = Function[xs, ${goldSlideVal} /. x0 -> xs]}, Simplify[Integrate[Exp[-(q1 + r1) t] r1 x0, {t, 0, tau}] + Exp[-q1 tau] fL[(q1 r2)/(q2 r1) y0], r1 > 0 && r2 > 0 && q1 > 0 && q2 > 0 && q2 r1 x0 > q1 r2 y0 > 0]]`
```

$$
\begin{aligned}
f_A(x_0, y_0) = \frac{\text{r1} \text{x0} \left(1-\left(\frac{\text{q2} \text{r1} \text{x0}}{\text{q1} \text{r2} \text{y0}}\right)^{-\frac{\text{q1}+\text{r1}}{\text{r1}}}\right)}{\text{q1}+\text{r1}}
\\ &\qquad +\frac{\text{r2} (\text{q2} \text{r1}+\text{q1} \text{r2}) \left(\frac{\text{q2} \text{r1} \text{x0}}{\text{q1} \text{r2} \text{y0}}\right)^{-\frac{\text{q1}}{\text{r1}}} \text{y0}}{\text{q2} (\text{q2} \text{r1}+(\text{q1}+\text{r1}) \text{r2})}
\end{aligned}
$$

{{< marginnote >}}Direct PDE verification: substituting our exact closed-form $f_A(x_0, y_0)$ into Bellman's §2 HJB PDE {{< eqref "eq:cgold-pde" >}} confirms that the $A$-branch vanishes identically ($r_1 x_0 - q_1 f - r_1 x_0 f_{x_0} = 0$) while the $B$-branch is strictly negative below $L$!{{< /marginnote >}}

```js
await show`With[{f = ${goldContF}}, {FullSimplify[r1 x0 - q1 f - r1 x0 D[f, x0], r1 > 0 && r2 > 0 && q1 > 0 && q2 > 0 && q2 r1 x0 > q1 r2 y0 > 0], FullSimplify[(r2 y0 - q2 f - r2 y0 D[f, y0]) /. {q1 -> 1, q2 -> 2, r1 -> 1, r2 -> 1, x0 -> 4, y0 -> 1}]}]`
```

$$
\left\{0,-\frac{49}{16}\right\}
$$

{{< marginnote >}}Lemma 4 of Ch. VIII (no triple mixture $A, B, C$): solving $\phi_1 + \phi_2 + \phi_3 = 1$, $K_1' - K_2' = 0$, $K_1' - K_3' = 0$ from {{< eqref "eq:cgold-K3" >}} yields $\phi = (-C_3, -C_2, C_1)/(C_1 - C_2 - C_3)$ symbolically!{{< /marginnote >}}

```js
await show`Simplify[{ph1, ph2, ph3} /. First[Solve[{ph1 + ph2 + ph3 == 1, C1 ph2 + C2 ph3 == -C1 ph1 - C3 ph3, C1 ph2 + C2 ph3 == -C2 ph1 + C3 ph2}, {ph1, ph2, ph3}]]]`
```

$$
\left\{-\frac{\text{C3}}{\text{C1}-\text{C2}-\text{C3}},\frac{\text{C2}}{-\text{C1}+\text{C2}+\text{C3}},\frac{\text{C1}}{\text{C1}-\text{C2}-\text{C3}}\right\}
$$

{{< marginnote >}}Checking the ordering of the three switching rays $C_1 = 0, C_2 = 0, C_3 = 0$ via their slopes $s_i = y/x$: both slope differences $s_3 - s_1$ and $s_1 - s_2$ factor cleanly with Bellman's discriminant $D = q_1 r_2 r_3 + q_2 r_1 r_4 - q_3 r_1 r_2$ in the numerator!{{< /marginnote >}}

```js
await show`With[{s1 = (q2 r1)/(q1 r2), s2 = (q3 r1 - q1 r3)/(q1 r4), s3 = (q2 r3)/(q3 r2 - q2 r4)}, Factor[{s3 - s1, s1 - s2}]]`
```

$$
\left\{-\frac{\text{q2} (-\text{q3} \text{r1} \text{r2}+\text{q1} \text{r2} \text{r3}+\text{q2} \text{r1} \text{r4})}{\text{q1} \text{r2} (-\text{q3} \text{r2}+\text{q2} \text{r4})},\frac{-\text{q3} \text{r1} \text{r2}+\text{q1} \text{r2} \text{r3}+\text{q2} \text{r1} \text{r4}}{\text{q1} \text{r2} \text{r4}}\right\}
$$

## Beyond the Book {#sec:cgold-beyond}

**Relaxed controls and Young measures.** Bellman and Lehman's infinitesimal time-sharing device (§5) is one of the earliest explicit constructions of **relaxed controls** in optimal control, formalized shortly afterward in full generality by Filippov and Jack Warga{{< cite "warga1972" >}} using **Young measures** (probability-measure-valued controls $t \mapsto \mu_t \in \mathcal{P}(U)$) to guarantee existence of optimal controls whenever the velocity set fails to be convex and chattering occurs.

**Singular arcs and viscosity solutions.** The switching functions $K_i(t)$ of §8–9 are literally the **Pontryagin switching functions** (developed contemporaneously in Moscow by Pontryagin, Boltyanskii, Gamkrelidze, and Mishchenko{{< cite "pontryagin1962" >}}), and the sliding ray $L$ is a classical **singular arc** where the Hamiltonian's control coefficient vanishes identically over a positive time interval. Meanwhile, the first-order PDE {{< eqref "eq:cgold-pde" >}} that Bellman set aside in §2 for lack of an existence–uniqueness theory was finally tamed nearly thirty years later by **Crandall and Lions's viscosity solutions**{{< cite "crandall1983" >}} and Fleming and Soner's stochastic control theory.{{< cite "fleming2006" >}}

## Exercises {#sec:cgold-exercises}

{{< thm kind="exercise" label="ex:cgold-equalr" >}}
Verify §17 (the degenerate three-choice case $r_3 = r_4$): when action $C$ depletes both mines at the same rate $r_3$, show that $C$ leaves the slope $y/x$ constant, compute $f_{AB}(\infty)$ vs. $f_C(\infty)$ on $C_1 = 0$, and verify that $f_{AB}(\infty) > f_C(\infty) \iff D < 0$.
{{< /thm >}}

{{< details summary="Solution" >}}
When $r_3 = r_4$, pure $C$ gives $\dot x = -r_3 x$, $\dot y = -r_3 y$, so $y(t)/x(t) = y_0/x_0$ is constant and $f_C(\infty) = \frac{r_3(x_0 + y_0)}{q_3 + r_3}$. Along the sliding ray $C_1 = 0$, the $AB$ sliding mixture gives $f_{AB}(\infty) = \frac{\rho(x_0 + y_0)}{\bar q + \rho}$ with $\rho = \frac{r_1 r_2}{r_1 + r_2}$ and $\bar q = \frac{q_1 r_2 + q_2 r_1}{r_1 + r_2}$. Subtracting the two coefficients factors directly into $-D$ times a positive factor!

{{< marginnote >}}Comparing the $AB$ sliding return against pure $C$ when $r_3 = r_4$: the difference has $-D = -(q_1 r_2 r_3 + q_2 r_1 r_3 - q_3 r_1 r_2)$ as its exact numerator factor.{{< /marginnote >}}

```js
await show`With[{rho = r1 r2/(r1 + r2), qbar = (q1 r2 + q2 r1)/(r1 + r2)}, Factor[rho/(qbar + rho) - r3/(q3 + r3)]]`
```

$$
\frac{\text{q3} \text{r1} \text{r2}-\text{q2} \text{r1} \text{r3}-\text{q1} \text{r2} \text{r3}}{(\text{q2} \text{r1}+\text{q1} \text{r2}+\text{r1} \text{r2}) (\text{q3}+\text{r3})}
$$

{{< /details >}}
