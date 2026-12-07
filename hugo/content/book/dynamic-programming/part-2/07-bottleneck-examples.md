---
title: "Primal–Dual Pairing and Impulsive Controls: The Auto–Steel Bottleneck"
linkTitle: "Bottleneck Examples"
weight: 70
label: "ch:botex"
---

{{< newthought "Chapter VII is a tour de force" />}} of explicit continuous-time optimization, worked out jointly by Bellman and R. S. Lehman.{{< cite "bellman1957" >}} Taking a four-state, two-industry economy (autos and steel) with *no* finite upper bound on capacity-expansion rates, they construct the **exact global optimum for every horizon $T$ and every initial state $(c_1, c_2, c_3, c_4)$** by pairing primal trajectories with four canonical families of dual $w$-solutions — and show why **Dirac delta-function impulses** at $t = 0$ are mathematically unavoidable when stockpiles can be converted instantaneously into factory capacity.

## The Auto–Steel Continuous Linear Program {#sec:botex-model}

The four states are auto stockpile $x_1(t)$, auto capacity $x_2(t)$, steel stockpile $x_3(t)$, and steel capacity $x_4(t)$, with initial vector $(c_1, c_2, c_3, c_4)$ and nonnegative allocation rates $z_1$ (auto production), $z_2$ (auto-factory building), $z_3$ (steel production), and $z_4$ (steel-mill building). One unit of auto production requires $b_1$ units of steel, one unit of auto capacity requires $b_2$ units of steel, and one unit of steel capacity requires $b_4$ units of steel ($b_1, b_2, b_4 > 0$):

$$
\dot x_1 = z_1, \quad \dot x_2 = z_2, \quad \dot x_3 = z_3 - b_1 z_1 - b_2 z_2 - b_4 z_4, \quad \dot x_4 = z_4, \label{eq:botex-ode}
$$

subject to $z_1 \le x_2$, $z_3 \le x_4$, $x_3 \ge 0$, and $z_i \ge 0$. Maximizing terminal auto output $x_1(T) - c_1 = \int_0^T z_1(t)\,dt$ casts directly into Chapter 6's integral CLP {{< eqref "eq:bot-primal" >}} with three constraints ($z_1 - \int_0^t z_2 \le c_2$, $\int_0^t (b_1 z_1 + b_2 z_2 - z_3 + b_4 z_4) \le c_3$, $z_3 - \int_0^t z_4 \le c_4$).

Introducing dual multipliers $w_2(t), w_3(t), w_4(t) \ge 0$ (indexed to match the constraints on $x_2, x_3, x_4$), it is always optimal to run steel mills at full capacity ($z_3 = x_4$), forcing the third dual residual $l_3 = w_4(t) - \int_t^T w_3(s)\,ds = 0$, so $w_3(t) = -\dot w_4(t)$ and $w_4(T) = 0$ (or a terminal delta atom). Eliminating $w_3$ reduces the dual system to **three inequalities** (§4, eq. 4.1):

$$
l_1(t) = w_2(t) + b_1 w_4(t) - 1 \ge 0, \qquad
l_2(t) = b_2 w_4(t) - \int_t^T w_2(s)\,ds \ge 0, \qquad
l_4(t) = b_4 w_4(t) - \int_t^T w_4(s)\,ds \ge 0, \label{eq:botex-dual}
$$

with $w_2 \ge 0$, $w_4 \ge 0$, and $\dot w_4 \le 0$ (so $w_3 \ge 0$). Complementary slackness says: $z_i(t) > 0 \implies l_i(t) = 0$; $w_2(t) > 0 \implies z_1(t) = x_2(t)$; $w_3(t) > 0 \implies x_3(t) = 0$; and $w_4(t) > 0 \implies z_3(t) = x_4(t)$.

## Impulsive Controls and the Basic Three-Phase Turnpike {#sec:botex-basic}

Because $z_2$ and $z_4$ have no rate cap whenever $x_3 > 0$, no integrable control achieves the maximum when $c_3 > 0$: Bellman and Lehman enlarge $Z$ and $W$ to include **Dirac delta functions**{{< index "Dirac delta control" >}} $w_0 \delta(t - t_0)$ (rigorously, Radon measures / Stieltjes integrals, §3). Remarkably, *for the primal control $z$, a delta impulse is never needed anywhere except at $t = 0$*: any initial steel stockpile $c_3 > 0$ is instantaneously converted at $t = 0$ into steel capacity (or auto capacity) to bring $x_3(0^+) = 0$, after which all rates remain finite!

Working *backward* from $t = T$, Bellman and Lehman construct the **basic $w$-solution** (§4) in three exact phases:

1. **Final phase $[t_0, T]$ (produce autos & expand auto capacity: $l_1 = l_2 = 0$, $l_4 > 0$, so $z_4 = 0$):** Differentiating $l_2 = 0$ with $w_2 = 1 - b_1 w_4$ and $w_4(T) = 0$ yields the linear ODE $b_2 \dot w_4 = -w_2 = b_1 w_4 - 1$, with closed-form solution

$$
w_4(t) = \frac{1}{b_1}\bigl(1 - e^{-b_1(T - t)/b_2}\bigr), \qquad w_2(t) = e^{-b_1(T - t)/b_2}. \label{eq:botex-phase3}
$$

Checking $l_4(t) = b_4 w_4(t) - \int_t^T w_4(s)\,ds \ge 0$ shows that $l_4$ starts positive near $T$ and hits zero at the unique switching time $t_0$ solving the **transcendental equation**

$$
T - t_0 = \Bigl(b_4 + \frac{b_2}{b_1}\Bigr)\bigl(1 - e^{-b_1(T - t_0)/b_2}\bigr). \label{eq:botex-t0}
$$

Furthermore, substituting $T - t = b_4$ into $l_4$ proves the strict inequality $T - t_0 > b_4$ for all positive parameters!

2. **Middle phase $[t_1, t_0]$ (produce autos & expand steel capacity: $l_1 = l_4 = 0$, $l_2 > 0$, so $z_2 = 0$):** Differentiating $l_4 = 0$ gives $b_4 \dot w_4 = -w_4$, so

$$
w_4(t) = w_4(t_0)\,e^{(t_0 - t)/b_4}, \qquad w_2(t) = 1 - b_1 w_4(t_0)\,e^{(t_0 - t)/b_4}. \label{eq:botex-phase2}
$$

Here $w_2(t)$ decreases as $t$ moves backward, hitting zero at the second switching time $t_1$ defined by $w_4(t_1) = 1/b_1$, i.e.,

$$
e^{(t_0 - t_1)/b_4} = \frac{1}{b_1 w_4(t_0)} = \frac{b_4 + b_2/b_1}{T - t_0}. \label{eq:botex-t1}
$$

3. **Initial growth phase $[0, t_1]$ (expand steel capacity exclusively: $w_2 = 0$, $l_4 = 0$, $l_1, l_2 > 0$, so $z_1 = z_2 = 0$):** Here $w_4(t) = \frac{1}{b_1} e^{(t_1 - t)/b_4}$ continues growing exponentially backward to $t = 0$, while on the primal side *every* unit of steel goes into building steel mills ($\dot x_4 = x_4/b_4$, exponential turnpike growth!).

Notice the profound turnpike invariance: **$T - t_0$ and $T - t_1$ depend ONLY on the technology constants $(b_1, b_2, b_4)$, never on the horizon $T$ or the initial capacities!**

## The Four Dual Families and Complete Synthesis {#sec:botex-four}

The basic $w$-solution handles long horizons whenever steel capacity at $t_1$ can feed auto capacity ($x_4(t_1) \ge b_1 x_2(t_1)$). To cover *all* initial states and horizons (§5–8), Bellman and Lehman construct three companion dual families:

- **Modified $w$-solution (§5):** Parameterized by $u_0 \in [t_1, T]$, setting $w_2 = 0$ before $u_0$ and letting $w_3$ have an interior impulse $\delta(t - u_0)$ (forcing $x_3(u_0) = 0$) when steel capacity is initially too small to supply auto factories at $t_1$.
- **Equilibrium $w$-solution (§6, valid for $b_4 \le T \le T - t_0$):** Uses $w_4(t) = \alpha e^{-b_1(T-t)/b_2} + \beta$ solving $l_2(0) = l_4(0) = 0$ (non-empty because $T - t_0 > b_4$), allowing simultaneous initial impulses in *both* $z_2$ and $z_4$ at $t = 0$ to balance $x_4(0^+) = b_1 x_2(0^+)$ immediately and then produce autos flat-out on $(0, T]$.
- **Short-time $w$-solution (§7, valid for $T < b_4$):** Sets constant $w_4(t) = \gamma = \frac{T}{b_2 + b_1 T}$ and $w_2 = 1 - b_1 \gamma$, with $w_3 = 0$ on $(0, T)$ and a terminal impulse at $T$ ($x_3(T) = 0$), meaning when $T < b_4$ we never build steel mills at all — we convert just enough steel into auto capacity at $t = 0$ so that the remaining stockpile runs out right at $t = T$!

{{< fig src="images/dynamic-programming/bot-autosteel.svg" label="fig:bot-autosteel" alt="Two-panel plot of the Bellman-Lehman auto-steel bottleneck solution for b1 = 1, b2 = 1, b4 = 1, T = 6. Left: dual shadow prices w2(t) (blue) and w4(t) (red) across the three phases [0, t1], [t1, t0], [t0, T], with vertical dashed lines at t1 and t0. Right: primal steel capacity x4(t) (red, growing exponentially on [0, t0]) and auto capacity x2(t) (blue, jumping up during [t0, T])." short="Bellman–Lehman auto–steel dual shadow prices and primal capacities" >}}The Bellman–Lehman auto–steel bottleneck solution (Ch. VII, §4 & §8) for $b_1 = b_2 = b_4 = 1$, $T = 6$, and initial state $(c_1, c_2, c_3, c_4) = (0, 1, 0, 2)$. Switching times are $T - t_0 \approx 1.5936$ ($t_0 \approx 4.4064$) and $t_0 - t_1 \approx 0.2271$ ($t_1 \approx 4.1793$). Left: dual shadow prices $w_2(t)$ (auto capacity, blue) and $w_4(t)$ (steel capacity, red) satisfy $w_2 + w_4 = 1$ on $[t_1, T]$ and $w_2 = 0$ on $[0, t_1]$. Right: primal capacities follow the exact three-phase turnpike — pure steel expansion on $[0, t_1]$, autos plus steel expansion on $[t_1, t_0]$, and autos plus auto-factory expansion on $[t_0, T]$. Computed and drawn by the Wolfram kernel.{{< /fig >}}

## In Wolfram Language {#sec:botex-wl}

We derive and verify Bellman–Lehman's basic $w$-solution, the exact transcendental equation {{< eqref "eq:botex-t0" >}}, the universal bound $T - t_0 > b_4$, the equilibrium $w$-solution determinant $\Delta > 0$ (§6), and exact **zero duality gap** between primal auto output $x_1(T)$ and dual cost $\int_0^T (w, c)\,dt$!

{{< marginnote >}}Solving the Phase-3 dual ODE $b_2 w_4'(t) = b_1 w_4(t) - 1$, $w_4(T) = 0$ symbolically reproduces {{< eqref "eq:botex-phase3" >}}, and integrating $l_4(t) = b_4 w_4(t) - \int_t^T w_4(s)\,ds$ reproduces eq. (4.3) and the transcendental equation {{< eqref "eq:botex-t0" >}} verbatim.{{< /marginnote >}}

```js
const botW4 = await show`With[{w4 = w[t] /. First[DSolve[{b2 w'[t] == b1 w[t] - 1, w[T] == 0}, w[t], t]]}, With[{l4 = Simplify[b4 w4 - Integrate[w4 /. t -> s, {s, t, T}]]}, {w4, l4}]]`
```

$$
\begin{aligned}
\bigl(w_4(t), l_4(t)\bigr) = \left\{\frac{e^{-\frac{\text{b1} T}{\text{b2}}} \left(-e^{\frac{\text{b1} t}{\text{b2}}}+e^{\frac{\text{b1} T}{\text{b2}}}\right)}{\text{b1}},\right.
\\ &\qquad \left.\frac{\text{b2}-\text{b2} e^{\frac{\text{b1} (t-T)}{\text{b2}}}-\text{b1} \left(\text{b4} \left(-1+e^{\frac{\text{b1} (t-T)}{\text{b2}}}\right)-t+T\right)}{\text{b1}^2}\right\}
\end{aligned}
$$

{{< marginnote >}}Verifying Bellman–Lehman's inequality $T - t_0 > b_4$ (Ch. VII, eq. 4.8): substituting $T - t = b_4$ into $l_4$ gives $\frac{b_2}{b_1^2}\bigl(1 - e^{-b_1 b_4/b_2} - \frac{b_1 b_4}{b_2} e^{-b_1 b_4/b_2}\bigr) = \frac{b_2}{b_1^2} e^{-u}(e^u - 1 - u) > 0$ for every $u = b_1 b_4/b_2 > 0$!{{< /marginnote >}}

```js
await show`With[{l4AtB4 = Simplify[${botW4}[[2]] /. t -> T - b4]}, Simplify[(l4AtB4 b1^2/b2 Exp[b1 b4/b2]) /. b4 -> u b2/b1]]`
```

$$
-1+e^u-u
$$

{{< marginnote >}}For $b_1 = b_2 = b_4 = 1$, $T = 6$, the switching lag $\tau_0 = T - t_0$ solves $\tau_0 = 2(1 - e^{-\tau_0})$ in closed form via the Lambert $W$ function: $\tau_0 = 2 + W_0(-2 e^{-2})$, and $t_0 - t_1 = \ln(2/\tau_0)$.{{< /marginnote >}}

```js
const botTimes = await show`With[{tau0 = 2 + ProductLog[-2 Exp[-2]]}, With[{t0 = 6 - tau0, t1 = 6 - tau0 - Log[2/tau0]}, {N[tau0, 6], N[t0, 6], N[t1, 6]}]]`
```

$$
\{1.59362,4.40638,4.17924\}
$$

{{< marginnote >}}Exact primal–dual pairing check (Case IA, $b_1 = b_2 = b_4 = 1$, $T = 6$, $c_1 = 0, c_2 = 1, c_3 = 0, c_4 = 2$): integrating primal auto output $x_1(T) = \int_{t_1}^T x_2(t)\,dt$ and comparing with the dual objective $\int_0^T (c_2 w_2(t) + c_4 w_4(t))\,dt$ gives agreement to all digits (zero duality gap)!{{< /marginnote >}}

```js
await show`With[{tau0 = 2 + ProductLog[-2 Exp[-2]]}, With[{t0 = 6 - tau0, t1 = 6 - tau0 - Log[2/tau0]}, With[{x4t1 = 2 Exp[t1], w4t0 = 1 - Exp[-tau0]}, With[{x4t0 = 1 + (x4t1 - 1) Exp[t0 - t1]}, With[{primal = (t0 - t1) + Integrate[x4t0 - (x4t0 - 1) Exp[-(t - t0)], {t, t0, 6}], dual = Integrate[2 Exp[t1 - t], {t, 0, t1}] + Integrate[1 (1 - w4t0 Exp[t0 - t]) + 2 w4t0 Exp[t0 - t], {t, t1, t0}] + Integrate[1 Exp[-(6 - t)] + 2 (1 - Exp[-(6 - t)]), {t, t0, 6}]}, {N[primal, 8], N[dual, 8], FullSimplify[primal - dual]}]]]]]`
```

$$
\{131.45307,131.45307,0\}
$$

{{< marginnote >}}Verifying the Equilibrium $w$-solution determinant $\Delta$ of §6 (eqs. 6.4–6.7) with $E = e^{-b_1 T/b_2}$: $\Delta = (b_2 + b_1 b_4)(b_2 - b_2 E - b_1 E T) = (b_2 + b_1 b_4) b_2 E (e^{b_1 T/b_2} - 1 - b_1 T/b_2) > 0$ for every $T > 0$, proving the equilibrium multipliers $(\alpha, \beta)$ always exist uniquely!{{< /marginnote >}}

```js
await show`Factor[Det[{{b2, b2 + b1 T}, {(b2 + b1 b4) E0, b2 + b1 b4}}]]`
```

$$
-((\text{b2}+\text{b1} \text{b4}) (-\text{b2}+\text{b2} \text{E0}+\text{b1} \text{E0} T))
$$

## Beyond the Book {#sec:botex-beyond}

**Impulsive optimal control and Radon-measure controls.** Bellman and Lehman's §3 apology for introducing Dirac delta functions informally was turned into a rigorous branch of optimal control by Bressan and Rampazzo,{{< cite "bressan1988" >}} who formalized **impulsive differential systems** via graph completions and time-reparameterization (replacing instantaneous jumps in $x$ by auxiliary arc-length time along which the control stays bounded), and by modern measure-theoretic optimal control where controls live in the space of vector-valued Radon measures.

**Multi-phase turnpike structure.** Notice that the auto–steel solution has the exact three-stage architecture of modern **turnpike theory**:{{< cite "trelat2015" >}} an initial impulse/transient aligns the state to the maximal-growth ray ($x_3 = 0$, pure steel-capacity compounding at rate $1/b_4$), the economy rides that turnpike until a horizon-independent distance $T - t_1$ from the end, and then executes a fixed-length terminal maneuver converting capital into the final consumption good (autos).

## Exercises {#sec:botex-exercises}

{{< thm kind="exercise" label="ex:botex-short" >}}
Verify the short-time $w$-solution of §7 for $T < b_4$: starting from $(c_1, c_2, c_3, c_4) = (0, 0, c_3, 0)$ (only an initial steel stockpile $c_3 > 0$ and zero capacities), find the optimal initial auto-capacity impulse $z_2 = \alpha\delta(t)$ that maximizes $x_1(T) = \alpha T$ subject to $b_2 \alpha + b_1 \alpha T \le c_3$, and show that it matches Bellman–Lehman's dual bound $c_3 w_4(0) = c_3 \frac{T}{b_2 + b_1 T}$ identically!
{{< /thm >}}

{{< details summary="Solution" >}}
Converting $\alpha$ units of auto capacity at $t = 0$ consumes $b_2\alpha$ units of steel immediately, leaving $c_3 - b_2\alpha$ units of steel to produce autos at rate $\alpha$ over $[0, T]$ (consuming $b_1 \alpha T$ units of steel). Setting $b_2\alpha + b_1\alpha T = c_3$ gives $\alpha = \frac{c_3}{b_2 + b_1 T}$ and total auto output $x_1(T) = \alpha T = \frac{c_3 T}{b_2 + b_1 T}$. Meanwhile, the short-time dual has $w_4(t) = \gamma = \frac{T}{b_2 + b_1 T}$, $w_2(t) = 1 - b_1\gamma = \frac{b_2}{b_2 + b_1 T}$, and $w_3(t) = \gamma\delta(t - T)$, so the dual objective $\int_0^T c_3 w_3(t)\,dt = c_3 \gamma = \frac{c_3 T}{b_2 + b_1 T}$ equals the primal value identically!

{{< marginnote >}}Check of Bellman–Lehman's short-time $w$-solution ($T < b_4$): $l_1(t) = 0$, $l_2(0) = 0$, and $l_4(0) = (b_4 - T)\gamma > 0$ precisely when $T < b_4$.{{< /marginnote >}}

```js
await show`With[{gam = T/(b2 + b1 T)}, With[{w2 = 1 - b1 gam}, Simplify[{w2 + b1 gam - 1, b2 gam - Integrate[w2, {s, 0, T}], b4 gam - Integrate[gam, {s, 0, T}]}]]]`
```

$$
\left\{0,0,\frac{(\text{b4}-T) T}{\text{b2}+\text{b1} T}\right\}
$$

{{< /details >}}
