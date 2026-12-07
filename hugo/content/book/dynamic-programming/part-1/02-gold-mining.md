---
title: "Stochastic Gold-Mining and Decision Regions"
linkTitle: "Stochastic Gold-Mining"
weight: 20
label: "ch:gold"
---

{{< newthought "With a single delicate machine" />}} and two gold mines, Anaconda and Bonanza, Bellman introduces three concepts that reverberate across stochastic control, scheduling, and bandit theory: **positive homogeneity** reducing a two-dimensional state space to conical **decision regions**; the **commutator (interchange) trick** that eliminates an unknown value function to reveal an exact priority index; and the surprising breakdown of simple geometry when a third compromise action is added.{{< cite "bellman1957" >}}

## The Gold-Mining Functional Equation {#sec:gold-model}

Mine $A$ (Anaconda) holds gold $x \ge 0$ and mine $B$ (Bonanza) holds gold $y \ge 0$. Sending our single mining machine into $A$ succeeds with probability $p_1 \in (0, 1)$, extracting $r_1 x$ ($0 < r_1 < 1$) and leaving the machine intact with reserves $((1 - r_1)x, y)$, and fails with probability $1 - p_1$, extracting nothing and destroying the machine permanently. Mine $B$ has parameters $(p_2, r_2)$. Because future rewards vanish on breakdown, maximizing the expected gold extracted over at most $N$ operations yields the recurrence

$$
f_1(x, y) = \max(p_1 r_1 x,\; p_2 r_2 y), \qquad
f_{N+1}(x, y) = \max\Bigl\{p_1\bigl[r_1 x + f_N\bigl((1 - r_1)x, y\bigr)\bigr],\; p_2\bigl[r_2 y + f_N\bigl(x, (1 - r_2)y\bigr)\bigr]\Bigr\}, \label{eq:gold-rec}
$$

and in the infinite-horizon limit the stationary functional equation

$$
f(x, y) = \max\Bigl\{p_1\bigl[r_1 x + f\bigl((1 - r_1)x, y\bigr)\bigr],\; p_2\bigl[r_2 y + f\bigl(x, (1 - r_2)y\bigr)\bigr]\Bigr\}. \label{eq:gold-inf}
$$

Unlike Chapter 1, where convergence came from shrinking the state $(a, b < 1)$, here mine $A$ leaves $y$ untouched and mine $B$ leaves $x$ untouched. Instead, contraction enters through the **survival probabilities** $q := \max(\lvert p_1\rvert, \lvert p_2\rvert) < 1$: setting $u_N(x, y) = \max_{0 \le s \le x,\, 0 \le t \le y} \lvert f_N(s, t) - f_{N+1}(s, t)\rvert$ gives $u_{N+1}(x, y) \le q\,u_N(x, y)$, establishing a unique solution $f(x, y)$ that is bounded and continuous on every rectangle $[0, X] \times [0, Y]$ (Theorem 1), together with the perturbation stability bound $\lvert f - g\rvert \le \max\lvert h\rvert / \min(1 - p_1, 1 - p_2)$ when an additive perturbation $h(x, y)$ is introduced (Theorem 7).

## Decision Regions and the Commutator Index Rule {#sec:gold-index}

Because the dynamics and rewards are linear in $(x, y)$, the uniqueness theorem immediately implies **positive homogeneity**: $f(kx, ky) = k f(x, y)$ for every $k > 0$. Consequently, the optimal first choice depends only on the ratio $y/x$, so the positive quadrant splits into conical **decision regions**{{< index "decision regions" >}} bounded by rays through the origin.

Suppose there is a single switching ray $L$ separating a lower $A$-region from an upper $B$-region. On $L$ both actions are optimal, yet equating $f_A(x, y) = f_B(x, y)$ still contains the unknown $f$. Bellman's stroke of genius (§8) is to look *two steps ahead*: from a point on $L$, action $A$ decreases $x$ while fixing $y$, pushing the state strictly into the $B$-region (so $B$ follows $A$); symmetrically, action $B$ pushes the state strictly into the $A$-region (so $A$ follows $B$). Therefore on $L$, $f_{AB}(x, y) = f_{BA}(x, y)$, where

$$
\begin{aligned}
f_{AB}(x, y) &= p_1 r_1 x + p_1 p_2 r_2 y + p_1 p_2 f\bigl((1 - r_1)x, (1 - r_2)y\bigr), \\
f_{BA}(x, y) &= p_2 r_2 y + p_2 p_1 r_1 x + p_2 p_1 f\bigl((1 - r_1)x, (1 - r_2)y\bigr).
\end{aligned}
$$

Remarkably, the two surviving continuation states $((1 - r_1)x, (1 - r_2)y)$ **commute**! Subtracting cancels the unknown $f$ completely:

$$
f_{AB}(x, y) - f_{BA}(x, y) = p_1(1 - p_2) r_1 x - p_2(1 - p_1) r_2 y. \label{eq:gold-comm}
$$

{{< theorem note="The Gold-Mining Index Theorem (Ch. II, Theorems 2 and 4)" label="thm:gold-index" >}}
For $0 < p_1, p_2 < 1$ and $0 < r_1, r_2 < 1$, the optimal policy for {{< eqref "eq:gold-inf" >}} chooses mine $A$ when

$$
\frac{p_1 r_1 x}{1 - p_1} > \frac{p_2 r_2 y}{1 - p_2}, \label{eq:gold-ratio}
$$

mine $B$ when the reverse inequality holds, and either mine on the switching ray $L$ of equality. More generally, with $n$ mines where mining mine $i$ yields fractional outcomes $(c_{ik}, c_{ik}' = 1 - c_{ik})$ with probabilities $p_{ik}$ ($\sum_{k=1}^K p_{ik} < 1$), it is optimal at every state to mine an index maximizing

$$
D_i(x_i) = \frac{\sum_{k=1}^K p_{ik} c_{ik}}{1 - \sum_{k=1}^K p_{ik}}\,x_i. \label{eq:gold-nmines}
$$
{{< /theorem >}}

{{< proof >}}
At $y = 0$, $f(x, 0) = p_1 r_1 x / (1 - p_1(1 - r_1)) > 0$, while $B$ yields $p_2 f(x, 0) < f(x, 0)$, so by continuity $A$ is strictly optimal in some open sector $0 \le y < \kappa x$ adjoining the $x$-axis. Take any point $P = (x, y)$ strictly below $L$ whose $B$-image $(x, (1 - r_2)y)$ already lies in the known $A$-sector. If $B$ were optimal at $P$, then $A$ would follow immediately, giving $f(P) = f_{BA}(P)$; yet below $L$, {{< eqref "eq:gold-comm" >}} gives $f_{BA}(P) < f_{AB}(P) \le f(P)$, a contradiction. Hence $A$ is optimal at $P$. Iterating this bootstrap enlarges the $A$-sector by factors of $(1 - r_2)^{-1}$ until it fills the entire wedge below $L$. By symmetry, $B$ is optimal everywhere above $L$. The $n$-mine formula {{< eqref "eq:gold-nmines" >}} follows by the identical pairwise interchange between any two mines.
{{< /proof >}}

Bellman's interpretation (§9) is unforgettable: $p_1 r_1 x$ is the *immediate expected gain* and $1 - p_1$ is the *immediate expected loss* (hazard of machine destruction). The globally optimal infinite-horizon policy is completely myopic once each mine is scored by its **gain-to-hazard ratio** — the 1957 prototype of the Gittins index!

## Commensurate Closed Forms, Finite-Horizon Stabilization, and the Three-Choice Breakdown {#sec:gold-sectors}

Even though the policy {{< eqref "eq:gold-ratio" >}} is elementary, the value function $f(x, y)$ generally has infinitely many kinks. Yet when the retention factors are **commensurate**, $(1 - r_1)^m = (1 - r_2)^n$ for positive integers $m, n$, Bellman shows (§11) that $f(x, y)$ is **exact piecewise linear** on a fan of rays $L_k = A^{-k} L$ and $M_k = B^{-k} L$: in the simplest case $1 - r_1 = 1 - r_2 = c$, every point $(x, y)$ in the sector $L O L_1$ executes $A$ followed by $B$, landing at $(cx, cy)$, where homogeneity $f(cx, cy) = c f(x, y)$ closes the equation algebraically!

For finite horizons $N$, the boundary ray $L_N$ between the $A$- and $B$-regions starts at the myopic line $p_1 r_1 x = p_2 r_2 y$ for $N = 1$ (which ignores machine breakdown!) and sweeps monotonically toward $L$ as $N$ grows — and reaches $L$ in **finitely many steps**!

{{< theorem note="Finite-Horizon Stabilization (Ch. II, Theorems 5 and 6)" label="thm:gold-finite" >}}
For every horizon $N \ge 1$, the $N$-stage equation {{< eqref "eq:gold-rec" >}} has exactly two decision regions separated by a single ray $L_N$. Moreover, the rays $L_N$ converge monotonically to $L$, and there exists a finite horizon $N_0$ such that $L_N = L$ identically for all $N \ge N_0$.
{{< /theorem >}}

{{< proof >}}
On $x + y = 1$, each of the $2^N$ fixed policies $S_N \in \{A, B\}^N$ has an affine return $L_i(x, 1-x)$, so $f_N$ is convex and piecewise linear. Suppose $L_1$ lies above $L$ (meaning $p_1 < p_2$, so $A$ is riskier and more attractive at $N = 1$ than at $N = \infty$). At any point $Q$ above $L$ whose $A$-image $((1 - r_1)x, y)$ lies above $L_{N-1}$, choosing $A$ first would force $B$ second, which is strictly suboptimal above $L$ since $f_{AB} < f_{BA}$ for every horizon $N \ge 2$. Thus the $B$-region at stage $N$ contains the preimage $A^{-1}$ of the stage-$(N-1)$ $B$-region clipped at $L$. After $k$ steps such that $(1 - r_1)^k$ rotates $L_1$ past $L$, the boundary locks onto $L$ for all $N \ge k + 1$.
{{< /proof >}}

{{< fig src="images/dynamic-programming/gold-regions.svg" label="fig:gold-regions" alt="Two-panel figure of Bellman's stochastic gold-mining decision regions. Left: commensurate sectors L, L1, L2, M1, M2 in the (x, y) quadrant for equal depletion r1 = r2 = 1/3, where the value function is piecewise linear on each wedge. Right: finite-horizon switching rays L1, L2, L3 converging monotonically to the infinite-horizon ray L and locking onto L in finitely many stages." short="Commensurate sectors and finite-horizon boundary stabilization" >}}Geometry of Bellman's gold-mining equation {{< eqref "eq:gold-inf" >}}. Left: with $p_1 = 4/5$, $p_2 = 3/5$, and commensurate depletion $r_1 = r_2 = 1/3$, the preimages $L_k = A^{-k}L$ and $M_k = B^{-k}L$ partition the quadrant into sectors on each of which $f(x, y)$ is an exact linear function of $x$ and $y$. Right: with $p_1 = 1/2$, $r_1 = 1/2$, $p_2 = 4/5$, $r_2 = 1/4$, the finite-horizon boundary $L_N$ sweeps monotonically from the myopic ray $L_1$ ($p_1 r_1 x = p_2 r_2 y$) to the exact infinite-horizon ray $L$ and locks onto $L$ at $N_0 = 3$. Computed and drawn by the Wolfram kernel.{{< /fig >}}

**Why does this magic fail for three choices?** In §13, Bellman adds a compromise action $C$ mining both mines at once:

$$
C\!: \quad p_3\bigl[r_3 x + r_4 y + f\bigl((1 - r_3)x, (1 - r_4)y\bigr)\bigr].
$$

One might expect three neat conical sectors $A, C, B$. Yet Karlin and Shapiro constructed a counterexample with *disconnected* decision regions (alternating $A, C, A, B$ rays!), because $C$ changes *both* coordinates simultaneously and breaks the simple boundary-crossing property of $A$ and $B$. Whether the discrete three-choice problem always has finitely many sectors remained open in 1957; in {{< xref "ch:cgold" "full" >}}, Bellman resolves its continuous-time counterpart completely.

**Risk-sensitive exponential utility (Exercises 4–6).** If instead of expected gold $\mathbb{E}[R]$ we maximize $\mathbb{E}[e^{bR}]$ ($b > 0$), the functional equation $g(x, y) = \max\{p_1 e^{b r_1 x} g((1 - r_1)x, y) + 1 - p_1,\; p_2 e^{b r_2 y} g(x, (1 - r_2)y) + 1 - p_2\}$ still enjoys commutativity of $AB$ and $BA$! Equating $g_{AB}$ and $g_{BA}$ again cancels $g((1-r_1)x, (1-r_2)y)$ identically and yields the exact nonlinear switching curve

$$
\frac{p_1\bigl(e^{b r_1 x} - 1\bigr)}{1 - p_1} = \frac{p_2\bigl(e^{b r_2 y} - 1\bigr)}{1 - p_2}, \label{eq:gold-exp}
$$

which is no longer a straight ray, yet collapses smoothly to {{< eqref "eq:gold-ratio" >}} as $b \to 0$.

## In Wolfram Language {#sec:gold-wl}

We check Bellman's commutator cancellation, the exact commensurate-sector formula (§11), finite-horizon stabilization, and the risk-sensitive exponential index {{< eqref "eq:gold-exp" >}} symbolically.

{{< marginnote >}}Two-step commutator $f_{AB}(x, y) - f_{BA}(x, y)$ with an arbitrary unknown continuation function $F$: $F((1-r_1)x, (1-r_2)y)$ cancels identically, leaving $p_1(1-p_2)r_1 x - p_2(1-p_1)r_2 y$.{{< /marginnote >}}

```js
await show`Factor[(Subscript[p, 1] (Subscript[r, 1] x + Subscript[p, 2] (Subscript[r, 2] y + F[(1 - Subscript[r, 1]) x, (1 - Subscript[r, 2]) y]))) - (Subscript[p, 2] (Subscript[r, 2] y + Subscript[p, 1] (Subscript[r, 1] x + F[(1 - Subscript[r, 1]) x, (1 - Subscript[r, 2]) y])))]`
```

$$
x p_1 r_1-x p_1 p_2 r_1-y p_2 r_2+y p_1 p_2 r_2
$$

{{< marginnote >}}Commensurate sector closed form (§11) when $r_1 = r_2 = r$: in the sector $L O L_1$ (action $A$ then $B$), homogeneity $f((1-r)x, (1-r)y) = (1-r)f(x,y)$ solves for $f_{LOL_1}(x, y)$ in closed rational form.{{< /marginnote >}}

```js
const goldSector = await show`Function[{p1, p2, r, x, y}, Evaluate[Simplify[f /. First[Solve[f == p1 (r x + p2 (r y + (1 - r) f)), f]]]]]`
```

$$
f_{LOL_1} = \{\text{p1},\text{p2},r,x,y\}\mapsto \frac{\text{p1} r (x+\text{p2} y)}{1+\text{p1} \text{p2} (-1+r)}
$$

{{< marginnote >}}Check on the switching ray $L$: substituting $y = \frac{p_1(1-p_2)}{p_2(1-p_1)} x$ makes the $AB$-sector value $f_{LOL_1}$ equal the $BA$-sector value $f_{LOM_1}$ identically — the piecewise-linear value function is continuous across $L$.{{< /marginnote >}}

```js
await show`Simplify[${goldSector}[Subscript[p, 1], Subscript[p, 2], r, x, y] - ${goldSector}[Subscript[p, 2], Subscript[p, 1], r, y, x] /. y -> (Subscript[p, 1] (1 - Subscript[p, 2]))/(Subscript[p, 2] (1 - Subscript[p, 1])) x]`
```

$$
0
$$

{{< marginnote >}}Finite-horizon boundary convergence for $p_1 = 1/2, r_1 = 1/2, p_2 = 4/5, r_2 = 1/4$: the infinite-horizon switching slope $y/x = \frac{p_1 r_1/(1-p_1)}{p_2 r_2/(1-p_2)}$ is $1/2$, while for $N = 1, 2, 3, 4$ the exact slope $y/x$ where $f_{N, A}(1, s) = f_{N, B}(1, s)$ drops from $5/4$ to $9/16$ and locks onto $1/2$ from $N = 3$ onward!{{< /marginnote >}}

```js
await show`With[{step = Function[fn, Function[{x, y}, Max[1/2 (x/2 + fn[x/2, y]), 4/5 (y/4 + fn[x, 3 y/4])]]]}, With[{fs = NestList[step, Function[{x, y}, 0], 4]}, Table[s /. First[Solve[1/2 (1/2 + fs[[n]][1/2, s]) == 4/5 (s/4 + fs[[n]][1, 3 s/4]) && s > 0, s]], {n, 1, 4}]]]`
```

$$
\left\{\frac{5}{4},\frac{9}{16},\frac{1}{2},\frac{1}{2}\right\}
$$

{{< marginnote >}}Risk-sensitive exponential utility $\mathbb{E}[e^{bR}]$ (Exercises 4–6): computing $g_{AB} - g_{BA}$ cancels the unknown $G((1-r_1)x, (1-r_2)y)$ identically, isolating Bellman's nonlinear index difference; dividing by $b$ and taking $b \to 0$ recovers the exact linear index {{< eqref "eq:gold-comm" >}}.{{< /marginnote >}}

```js
await show`With[{diff = Factor[(Subscript[p, 1] Exp[b Subscript[r, 1] x] (Subscript[p, 2] Exp[b Subscript[r, 2] y] G[(1 - Subscript[r, 1]) x, (1 - Subscript[r, 2]) y] + 1 - Subscript[p, 2]) + 1 - Subscript[p, 1]) - (Subscript[p, 2] Exp[b Subscript[r, 2] y] (Subscript[p, 1] Exp[b Subscript[r, 1] x] G[(1 - Subscript[r, 1]) x, (1 - Subscript[r, 2]) y] + 1 - Subscript[p, 1]) + 1 - Subscript[p, 2])]}, {diff, Factor[Limit[diff/b, b -> 0]]}]`
```

$$
\left\{-p_1+e^{b x r_1} p_1+p_2-e^{b y r_2} p_2-e^{b x r_1} p_1 p_2+e^{b y r_2} p_1 p_2,x p_1 r_1-x p_1 p_2 r_1-y p_2 r_2+y p_1 p_2 r_2\right\}
$$

## Beyond the Book {#sec:gold-beyond}

**The Gittins index and multi-armed bandits.** Bellman's gold-mining theorem is the exact ancestor of one of the deepest results in stochastic scheduling: **Gittins's index theorem**.{{< cite "gittins1979" >}} When $n$ independent Markovian projects evolve *only when selected* (the rest frozen) under geometric discounting $\beta$, Gittins proved — and Whittle later gave a celebrated dynamic-programming proof via retirement options{{< cite "whittle1980" >}} — that the $n$-dimensional problem decouples completely: each project $i$ in state $x_i$ carries an intrinsic index $\nu_i(x_i) = \sup_{\tau > 0} \frac{\mathbb{E}[\sum_{t=0}^{\tau-1}\beta^t R_i(t)]}{\mathbb{E}[\sum_{t=0}^{\tau-1}\beta^t]}$, and it is optimal at every step to operate the project of highest index. In Bellman's gold-mining problem, mining mine $i$ shrinks its remaining gold monotonically, so the optimal stopping time $\tau$ in Gittins's ratio is $\tau = 1$, and $\nu_i(x_i)$ reduces verbatim to $p_i r_i x_i / (1 - p_i)$! When inactive projects also evolve (or when a compromise action $C$ touches multiple mines at once, as in §13), the problem becomes a **restless bandit**,{{< cite "whittle1988" >}} which is PSPACE-hard in general — explaining retrospectively why Bellman's three-choice discrete problem resisted a simple sector characterization.

**Risk-sensitive dynamic programming.** Exercises 4–6 of Chapter II — maximizing $\mathbb{E}[e^{bR}]$ — launched **risk-sensitive Markov decision theory**, later developed into a complete framework by Howard and Matheson{{< cite "howard1972" >}} and linked by Jacobson{{< cite "jacobson1973" >}} to zero-sum differential games and $H_\infty$ robust control.

## Exercises {#sec:gold-exercises}

{{< thm kind="exercise" label="ex:gold-delay" >}}
Verify Exercise 11 of Ch. II: if choosing $A$ yields $r_1 x$ and continues with probability $p_1$, yields nothing and continues with probability $p_2$, and terminates with probability $p_3 = 1 - p_1 - p_2$ (and similarly $q_1, q_2, q_3$ for $B$), show that the functional equation reduces to the standard two-mine equation with effective survival probabilities $\tilde p_1 = \frac{p_1}{1 - p_2}$ and $\tilde p_2 = \frac{q_1}{1 - q_2}$, and find the resulting switching ray.
{{< /thm >}}

{{< details summary="Solution" >}}
In $f(x, y) = \max\{p_1[r_1 x + f((1-r_1)x, y)] + p_2 f(x, y),\; q_1[s_1 y + f(x, (1-s_1)y)] + q_2 f(x, y)\}$, whenever the first branch attains the maximum we have $(1 - p_2)f(x, y) = p_1[r_1 x + f((1-r_1)x, y)]$, and in all cases $f(x, y) \ge p_1[r_1 x + f((1-r_1)x, y)] + p_2 f(x, y) \iff f(x, y) \ge \frac{p_1}{1 - p_2}[r_1 x + f((1-r_1)x, y)]$, with the analogous inequality for the second branch. Hence the equation is equivalent to {{< eqref "eq:gold-inf" >}} with $\tilde p_1 = p_1/(1 - p_2)$ and $\tilde p_2 = q_1/(1 - q_2)$. Since $1 - \tilde p_1 = p_3/(1 - p_2)$, the index $\frac{\tilde p_1 r_1 x}{1 - \tilde p_1} = \frac{p_1 r_1 x}{p_3}$ simplifies to expected immediate gold divided by the *exact termination probability* $p_3$, independent of the idle probability $p_2$!

{{< marginnote >}}Simplification of the effective Gittins index $\tilde p_1 r_1 x / (1 - \tilde p_1)$ with $p_3 = 1 - p_1 - p_2$: the factor $1 - p_2$ cancels completely.{{< /marginnote >}}

```js
await show`With[{pt = Subscript[p, 1]/(1 - Subscript[p, 2])}, Simplify[pt Subscript[r, 1] x/(1 - pt) /. Subscript[p, 1] -> 1 - Subscript[p, 2] - Subscript[p, 3]]]`
```

$$
-\frac{x \left(-1+p_2+p_3\right) r_1}{p_3}
$$

{{< /details >}}
