---
title: "The Optimal Inventory Equation"
linkTitle: "Optimal Inventory"
weight: 50
label: "ch:inv"
---

{{< newthought "In Chapter V, Bellman turns" />}} to the stochastic inventory model of Arrow, Harris, and Marschak{{< cite "arrow1951" >}} and Dvoretzky, Kiefer, and Wolfowitz,{{< cite "dvoretzky1952" >}} solved jointly with Glicksberg and Gross.{{< cite "bellman1955inv" >}} Here the method of successive approximations is no longer merely an existence proof; it becomes a sharp microscope for uncovering the geometry of optimal policies. Along the way Bellman states his **envelope theorem** ("a simple observation"), observes that *derivatives* (marginal shadow prices) satisfy simpler equations than values themselves, proves **multi-item decoupling** under arbitrarily correlated demands, connects inventory values to the **renewal equation**, and leaves open the fixed-cost $(s, S)$ problem that would inspire Scarf's $K$-convexity three years later.{{< cite "bellman1957" >}}

## The Arrow–Harris–Marschak Functional Equation {#sec:inv-model}

At the start of each period, we hold stock $x \ge 0$ and may order up to a post-order stock level $y \ge x$ at cost $k(y - x)$. Random demand $s \ge 0$ then arrives with density $\phi(s)$ ($\int_0^\infty \phi(s)\,ds = 1$, $\int_0^\infty s\phi(s)\,ds < \infty$). If $s \le y$, remaining stock $y - s$ carries into the next period; if $s > y$, stock drops to $0$ and an emergency penalty $p(s - y)$ is paid. Discounting future costs by $a \in (0, 1)$, the minimum expected discounted cost $f(x)$ satisfies the quasi-linear integral equation

$$
f(x) = \min_{y \ge x}\Bigl[k(y - x) + a\Bigl(\int_y^\infty p(s - y)\,\phi(s)\,ds + f(0)\int_y^\infty \phi(s)\,ds + \int_0^y f(y - s)\,\phi(s)\,ds\Bigr)\Bigr]. \label{eq:inv-bellman}
$$

By Chapter 4's Type-Two contraction (Ch. IV, §9, Theorem 6), {{< eqref "eq:inv-bellman" >}} has a unique continuous solution bounded on every finite interval whenever $k(z) \to \infty$ as $z \to \infty$.

## Bellman's Envelope Observation and Base-Stock Optimality {#sec:inv-basestock}

Section 3 states the analytic key to the whole chapter: if $u(x) = \min_{y \in R(x)} v(x, y)$ attains its minimum strictly inside $R(x)$ at a differentiable branch $y(x)$ where $v_y(x, y) = 0$, then

$$
u'(x) = v_x(x, y) + v_y(x, y)\frac{dy}{dx} = v_x(x, y). \label{eq:inv-envelope}
$$

Applying {{< eqref "eq:inv-envelope" >}} to {{< eqref "eq:inv-bellman" >}} with linear ordering cost $k(z) = kz$ and linear shortage penalty $p(z) = pz$ ($k, p > 0$) produces two magic consequences wherever $y > x$ is optimal:
1. The first-order condition $k + a\bigl[-p\int_y^\infty \phi(s)\,ds + \int_0^y f'(y - s)\,\phi(s)\,ds\bigr] = 0$ is **independent of $x$**!
2. The marginal cost of stock is constant: $f'(x) = -k$!

Substituting $f'(y - s) = -k$ back into the first-order condition ("pulling ourselves up by our bootstraps", §5) yields an explicit equation for the constant optimal stock level $\bar x$:

{{< theorem note="Base-Stock Optimality (Ch. V, Theorem 1)" label="thm:inv-basestock" >}}
Assume $k, p > 0$, $0 < a < 1$, $\phi(s) > 0$ on $(0, \infty)$ with finite mean, and $ap > k$. Let $\bar x > 0$ be the unique root of the critical-fractile equation

$$
k = ap\int_{\bar x}^\infty \phi(s)\,ds + ak\int_0^{\bar x}\phi(s)\,ds \iff \int_0^{\bar x} \phi(s)\,ds = \frac{ap - k}{a(p - k)} \iff \int_{\bar x}^\infty \phi(s)\,ds = \frac{k(1 - a)}{a(p - k)}. \label{eq:inv-fractile}
$$

Then the unique optimal policy orders up to the **constant stock level**{{< index "constant stock level" >}} (base-stock level) $\bar x$: $y = \bar x$ for $0 \le x \le \bar x$ and $y = x$ for $x > \bar x$. For $0 \le x \le \bar x$, $f(x) = f(0) - kx$, where

$$
f(0) = \frac{k\bar x + ap\int_{\bar x}^\infty (s - \bar x)\phi(s)\,ds - ak\int_0^{\bar x}(\bar x - s)\phi(s)\,ds}{1 - a}. \label{eq:inv-f0}
$$

If $ap \le k$, it is optimal never to order ($y = x$ for all $x \ge 0$).
{{< /theorem >}}

{{< proof >}}
Define $F(x) = C - kx$ on $[0, \bar x]$ (with $C = f(0)$ from {{< eqref "eq:inv-f0" >}}) and, for $x > \bar x$, define $F(x)$ as the unique solution of the no-order integral equation $F(x) = a\bigl[\int_x^\infty p(s - x)\phi(s)\,ds + C\int_x^\infty \phi(s)\,ds + \int_0^x F(x - s)\phi(s)\,ds\bigr]$. Differentiating for $x > \bar x$ and using $F'(x - s) = -k$ on $s \in [x - \bar x, x]$ yields a **renewal equation**{{< index "renewal equation" >}} for $g(z) := F'(\bar x + z) + k$ ($z \ge 0$):

$$
g(z) = u(\bar x + z) + a\int_0^z g(z - s)\phi(s)\,ds, \qquad u(x) := k - ap\int_x^\infty \phi(s)\,ds - ak\int_0^x \phi(s)\,ds. \label{eq:inv-renewal}
$$

Since $u(\bar x) = 0$ and $u(x) > 0$ for $x > \bar x$, the Liouville–Neumann series of {{< eqref "eq:inv-renewal" >}} has strictly positive terms, so $g(z) > 0$ for all $z > 0$ — meaning $F(x) + kx$ is strictly increasing on $[\bar x, \infty)$! Therefore, for $x > \bar x$, $\min_{y \ge x}[k(y - x) + F(y)] = F(x)$ is attained at $y = x$; and for $0 \le x \le \bar x$, the minimum over $y \ge x$ collapses to $y \in [x, \bar x]$, where $F(y - s) = C - k(y - s)$ and the exact derivative vanishes uniquely at $y = \bar x$. By uniqueness (Ch. IV, Theorem 6), $f = F$.
{{< /proof >}}

Pause to appreciate Bellman's remark on p. 162: *derivatives satisfy simpler equations than values, because they represent marginal returns, prices, and Lagrange multipliers*. Here $F$ itself satisfies an inhomogeneous integral equation with complicated boundary coupling, whereas $g(z) = F'(\bar x + z) + k$ satisfies the pure nonnegative renewal equation {{< eqref "eq:inv-renewal" >}}!

## Multi-Item Decoupling, Finite Horizons, Lags, and Convex Costs {#sec:inv-extensions}

Chapter V then probes what survives and what breaks as each assumption is relaxed:

- **Multi-item decoupling (sub-optimization, §6, Theorem 2):** Suppose we stock $N$ items $(x_1, \dots, x_N)$ facing an *arbitrarily correlated* joint demand density $\phi(s_1, \dots, s_N)$ with linear costs $k_i, p_i$ ($ap_i > k_i$). Because $\partial f/\partial x_i = -k_i$ on the ordering box $x_i \le \bar x_i$, differentiating the $N$-item Bellman equation with respect to $y_i$ integrates out all other demands $s_j$ ($j \ne i$): each optimal stock level $\bar x_i$ depends **only on the $i$-th marginal demand density** $\phi_i(s_i)$! Correlation affects the *total expected cost* $f(0, \dots, 0)$, but **never** the optimal ordering thresholds $\bar x_i$!
- **Finite horizon (§7, Theorem 3):** Without discounting ($a = 1$, $p > k$), the $n$-stage optimal policy is a constant stock level $x_n$ that increases monotonically, $x_1 < x_2 < \cdots$, because $f_n(x) + kx = \min_{y \ge x} v_n(y)$ is formed by extending the horizontal tangent at the minimum $x_n$ of the convex curve $v_n(y)$ left to the axis ({{< xref "fig:inv-basestock" "full" >}}), keeping $f_n'' > 0$ and $-f_n' \ge -f_{n-1}'$ by induction.
- **Non-proportional "red tape" penalty (§9–11, Theorem 4) and fixed ordering setup cost (§12):** Adding a fixed shortage fee $q$ whenever $s > y$ produces $(1 - a)k = a(p - k)\int_y^\infty \phi(s)\,ds + aq\phi(y)$, which keeps a single base-stock level whenever $\phi'(y) \le 0$ (e.g. exponential demand) or whenever the last local minimum is global. Adding a **fixed ordering cost** $K\,\mathbb{1}[y > x]$ ("red tape" in ordering, §12) invites the famous **$(s, S)$ policy** ($y = S$ for $x < s$, $y = x$ for $x \ge s$), which Bellman explicitly leaves unsolved in 1957 because arbitrary demand densities can violate it.
- **One-period supply lag (§14, Theorem 5) and strictly convex ordering cost (§15, Theorem 6):** When an order $z$ arrives one period later (condition $k < a^2 p$), or when ordering cost $g(y - x)$ is strictly convex ($g'' > 0$, $g'(0) < ap$), the constant-stock-level policy disappears: instead, there is a critical stock level $\bar x$ below which we order a *decreasing* amount $z(x)$ with $-1 < z'(x) < 0$ (equivalently, post-order stock $y(x) = x + z(x)$ is strictly increasing in $x$ rather than constant).

{{< fig src="images/dynamic-programming/inv-basestock.svg" label="fig:inv-basestock" alt="Two-panel figure for optimal inventory under exponential demand phi(s) = Exp[-s] with a = 4/5, k = 1, p = 3. Left: the convex discounted cost curve v(y) and its tangent-envelope construction f(x) + kx (blue flat to the left of xbar = ln 8, following v(x) to the right). Right: discounted finite-horizon base-stock levels x_1 through x_10 rising monotonically to the red horizontal asymptote xbar = ln 8." short="Base-stock tangent envelope and finite-horizon monotonicity" >}}Optimal inventory geometry for unit exponential demand $\phi(s) = e^{-s}$ ($a = 4/5$, $k = 1$, $p = 3$). Left: discounted infinite-horizon curve $v(y) = ky + a\mathbb{E}[p(s-y)_+ + f((y-s)_+)]$ (gray) and the optimal shifted value $f(x) + kx = \min_{y \ge x} v(y)$ (blue), constant to the left of the exact base-stock level $\bar x = \ln 8 \approx 2.08$ (red) and strictly increasing to its right. Right: discounted finite-horizon base-stock thresholds $x_1, \dots, x_{10}$ rising monotonically from $x_1 = \ln(12/5) \approx 0.88$ to the infinite-horizon asymptote $\bar x = \ln 8$ (red dashed line), illustrating the monotone finite-horizon convergence behind Theorem 3 (Ch. V, §7). Computed and drawn by the Wolfram kernel.{{< /fig >}}

## In Wolfram Language {#sec:inv-wl}

For exponential demand $\phi(s) = \lambda e^{-\lambda s}$ ($\lambda > 0$), we solve the entire Chapter V inventory equation — including the renewal equation {{< eqref "eq:inv-renewal" >}} on $x > \bar x$ via Laplace transforms — in exact symbolic closed form!

{{< marginnote >}}Critical-fractile base-stock level $\bar x$ of {{< xref "thm:inv-basestock" "full" >}} for exponential demand $\phi(s) = \lambda e^{-\lambda s}$ ($ap > k$, $0 < a < 1$): $e^{-\lambda\bar x} = \frac{k(1-a)}{a(p-k)}$ gives $\bar x = \frac{1}{\lambda}\ln\frac{a(p-k)}{k(1-a)}$ (so $\bar x \to 0$ as $ap \to k$ and $\bar x \to \infty$ as $a \to 1$ or $p \to \infty$, matching Bellman p. 161!).{{< /marginnote >}}

```js
const invXbar = await show`Simplify[x /. First[Solve[1 - Exp[-\[Lambda] x] == (a p - k)/(a (p - k)), x, Reals]], 0 < a < 1 && a p > k > 0 && \[Lambda] > 0]`
```

$$
\bar x = \frac{\log \left(\frac{a (k-p)}{(-1+a) k}\right)}{\lambda }
$$

{{< marginnote >}}Exact closed-form zero-stock value $f(0)$ from {{< eqref "eq:inv-f0" >}} under exponential demand $\phi(s) = \lambda e^{-\lambda s}$: substituting the exact $\bar x$ collapses all shortage integrals into $f(0) = k\bar x + \frac{k}{\lambda(1-a)}$ — initial stocking cost plus discounted infinite-horizon expected demand replacement!{{< /marginnote >}}

```js
const invF0 = await show`With[{xb = ${invXbar}}, Simplify[(k xb + a p Integrate[(s - xb) \[Lambda] Exp[-\[Lambda] s], {s, xb, Infinity}, Assumptions -> \[Lambda] > 0] - a k Integrate[(xb - s) \[Lambda] Exp[-\[Lambda] s], {s, 0, xb}, Assumptions -> \[Lambda] > 0])/(1 - a), 0 < a < 1 && a p > k > 0 && \[Lambda] > 0]]`
```

$$
f(0) = \frac{k \left(-1+(-1+a) \log \left(\frac{a (k-p)}{(-1+a) k}\right)\right)}{(-1+a) \lambda }
$$

{{< marginnote >}}Solving Bellman's renewal equation {{< eqref "eq:inv-renewal" >}} for $g(z) = F'(\bar x + z) + k$ via the Laplace transform (Ch. V Appendix, eq. 3) under exponential demand $\phi(s) = \lambda e^{-\lambda s}$: since $u(\bar x + z) = (1 - a)k(1 - e^{-\lambda z})$, the transform $\hat g(t) = \hat u(t)/(1 - a\hat\phi(t))$ inverts in closed form to an exact strictly positive expression for every $z > 0$!{{< /marginnote >}}

```js
const invG = await show`With[{u = Function[z, (1 - a) k (1 - Exp[-\[Lambda] z])]}, Simplify[InverseLaplaceTransform[LaplaceTransform[u[z], z, t]/(1 - a LaplaceTransform[\[Lambda] Exp[-\[Lambda] s], s, t]), t, z]]]`
```

$$
k-e^{(-1+a) z \lambda } k
$$

{{< marginnote >}}Direct verification of the renewal equation {{< eqref "eq:inv-renewal" >}} and positivity $g(z) > 0$: substituting the closed-form $g(z)$ back into $g(z) - u(\bar x + z) - a\int_0^z g(z - s)\lambda e^{-\lambda s}\,ds$ vanishes identically, proving $F'(x) + k > 0$ for all $x > \bar x$!{{< /marginnote >}}

```js
await show`With[{g = Function[z, ${invG} /. z -> z], u = Function[z, (1 - a) k (1 - Exp[-\[Lambda] z])]}, {Simplify[g[z] - u[z] - a Integrate[g[z - s] \[Lambda] Exp[-\[Lambda] s], {s, 0, z}]], Reduce[z > 0 && 0 < a < 1 && k > 0 && \[Lambda] > 0 && g[z] <= 0]}]`
```

$$
\{0,\text{False}\}
$$

{{< marginnote >}}Finite-horizon monotone base-stock levels (Ch. V, Theorem 3) for $\phi(s) = e^{-s}$, $k = 1$, $p = 3$: $x_1 = \ln 3 \approx 1.099$, and the two-stage level $x_2$ solves $1 = 3 e^{-x_2} - \int_0^{x_2} f_1'(x_2 - s)e^{-s}\,ds$, strictly exceeding $x_1$.{{< /marginnote >}}

```js
await show`With[{x1 = Log[3]}, With[{eq = Simplify[1 - 3 Exp[-y] - Integrate[Exp[-s], {s, y - x1, y}] - 3 Integrate[Exp[-(y - s)] Exp[-s], {s, 0, y - x1}]]}, {N[x1, 6], N[y /. FindRoot[eq == 0, {y, 2}], 6]}]]`
```

$$
\{1.09861,2.06783\}
$$

## Beyond the Book {#sec:inv-beyond}

**Scarf's $K$-convexity and $(s, S)$ optimality.** Three years after Bellman left the fixed-cost inventory equation (§12) unsolved, Herbert Scarf{{< cite "scarf1960" >}} invented **$K$-convexity**: a function $G$ is $K$-convex if $K + G(a + y) - G(y) - a G'(y) \ge 0$ for all $a \ge 0$. Scarf proved that $K$-convexity is preserved under expectation, addition of convex holding/shortage costs, and the fixed-cost Bellman minimization $\min_{y \ge x}[K\,\mathbb{1}[y > x] + G(y)]$ — establishing once and for all that an **$(s, S)$ policy is optimal** in every finite horizon (and, via Veinott,{{< cite "veinott1966" >}} in the infinite horizon) whenever one-period expected holding-plus-shortage cost is convex!

**Lead times and inventory position.** Bellman's Exercises 17–19 on multi-period supply lags were resolved by Karlin and Scarf:{{< cite "karlin1958" >}} when excess demand is *backlogged* (rather than lost, as in Bellman's §2D–E), a $k$-period lag collapses from a $k$-dimensional state vector back to a **one-dimensional state** — the *inventory position* (stock on hand plus all orders in the pipeline minus backorders) — restoring base-stock optimality! When unmet demand is *lost*, however, the state truly remains $k$-dimensional, just as Bellman's §2E anticipated; modern inventory theory{{< cite "zipkin2000" >}} still treats the lost-sales lead-time model via asymptotic and constant-order approximations.

## Exercises {#sec:inv-exercises}

{{< thm kind="exercise" label="ex:inv-redtape" >}}
Verify Bellman's Theorem 4 (§9–10) for exponential demand $\phi(s) = \lambda e^{-\lambda s}$ with a fixed shortage "red tape" penalty $q > 0$ in addition to proportional shortage cost $p(s - y)$. Find the exact base-stock level $\bar x$ and show when $\bar x > 0$.
{{< /thm >}}

{{< details summary="Solution" >}}
Equation (9.4) reads $(1 - a)k = a(p - k)\int_y^\infty \lambda e^{-\lambda s}\,ds + aq \lambda e^{-\lambda y} = a(p - k + q\lambda)e^{-\lambda y}$. Because $\phi'(y) = -\lambda^2 e^{-\lambda y} < 0$, the right-hand side is strictly decreasing in $y$, so there is a unique positive root $\bar x = \frac{1}{\lambda}\ln\frac{a(p - k + q\lambda)}{(1 - a)k}$ whenever $a(p + q\lambda) > k$ (reducing smoothly to {{< eqref "eq:inv-fractile" >}} at $q = 0$).

{{< marginnote >}}Exact base-stock level $\bar x$ with fixed shortage penalty $q$ under exponential demand $\phi(s) = \lambda e^{-\lambda s}$.{{< /marginnote >}}

```js
await show`Simplify[y /. First[Solve[(1 - a) k == a (p - k + q \[Lambda]) Exp[-\[Lambda] y], y, Reals]], 0 < a < 1 && a (p + q \[Lambda]) > k > 0 && \[Lambda] > 0 && p > k]`
```

$$
\frac{\log \left(\frac{a (k-p-q \lambda )}{(-1+a) k}\right)}{\lambda }\quad\text{if }q>0\lor (q<0\land k<p+q \lambda )
$$

{{< /details >}}
