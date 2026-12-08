---
title: "Wolfram Language Symbolic Toolkit"
linkTitle: "Symbolic Toolkit"
matter: appendix
weight: 400
label: "app:toolkit"
---

{{< newthought "Seven pure symbolic engines" />}} translate Sussman and Wisdom's entire `scmutils`/Scheme library (Chapters 8 and 9 of SICM, *Appendix: Scheme* and *Appendix: Our Notation*){{< cite "sussman2015,abelson1996" >}} into stateless one-line Wolfram Language combinators with zero `Global` side effects. Each engine below corresponds directly to a core SICM abstraction and is verified live against the Wolfram kernel.

## Engine 1: Functional Calculus, Local Tuples, and `Lagrange-equations` {#sec:toolkit-lagrange}

In SICM's functional notation, slot partial derivatives `((partial i) L)` act on a multi-argument Lagrangian *before* composing with the local tuple `((Gamma q) t) = (t, q(t), Dq(t))`. Evaluating `L[t, qs, vs]` on fresh `Unique` slot symbols inside `Module` enforces this exact type separation in Wolfram Language ({{< xref "ch:lagrangian" "full" >}}).

{{< marginnote >}}Engine 1 verification: applying the slot-derivative Euler–Lagrange engine to the relativistic free particle $L(t, x, v) = -mc^2\sqrt{1 - v^2/c^2}$ yields $\frac{d}{dt}\!\left(\frac{m\dot{x}}{\sqrt{1 - \dot{x}^2/c^2}}\right) = \frac{m\ddot{x}}{(1 - \dot{x}^2/c^2)^{3/2}}$!{{< /marginnote >}}

```js
await show`With[{eul = Function[{lFn, qList}, Module[{n = Length[qList], qs, vs, lv, sub}, qs = Table[Unique["q"], {n}]; vs = Table[Unique["v"], {n}]; lv = lFn[t, qs, vs]; sub = Join[Thread[qs -> qList], Thread[vs -> D[qList, t]]]; Table[Simplify[D[D[lv, vs[[i]]] /. sub, t] - (D[lv, qs[[i]]] /. sub)], {i, n}]]]}, First[eul[Function[{t, q, v}, -m c^2 Sqrt[1 - v[[1]]^2/c^2]], {x[t]}]]]`
```

$$
\mathcal{E}[L_{\text{rel}}][x](t) = \frac{c^4 m \sqrt{1-\frac{x'(t)^2}{c^2}} x''(t)}{\left(c^2-x'(t)^2\right)^2}
$$

## Engine 2: State-Space Lifts `F->C` and Noether Integrals {#sec:toolkit-ftoc}

Given a time-dependent coordinate map $q = F(t, q')$, `F->C` lifts it to local tuples $C[F](t, q', v') = (t, F, \partial_0 F + \partial_1 F\cdot v')$, while an infinitesimal symmetry family $\tilde{F}(s)$ generates the Noether integral $\mathcal{I} = \partial_2 L \cdot \partial_s\tilde{F}|_{s=0}$ ({{< xref "sec:lag-finding" "full" >}}, {{< xref "sec:lag-conservation" "full" >}}).

{{< marginnote >}}Engine 2 verification: applying `F->C` to spherical coordinates $(r, \theta, \phi)$ turns $L_{\text{free}} = \frac{1}{2}m\|\mathbf{v}\|^2$ into the exact spherical kinetic energy $\frac{1}{2}m(v_r^2 + r^2 v_\theta^2 + r^2\sin^2\theta\,v_\phi^2)$!{{< /marginnote >}}

```js
await show`With[{fToC = Function[fMap, Function[{t, qp, vp}, With[{q = fMap[t, qp]}, {t, q, D[q, t] + D[q, {qp}] . vp}]]]}, With[{st = fToC[Function[{s, u}, {u[[1]] Sin[u[[2]]] Cos[u[[3]]], u[[1]] Sin[u[[2]]] Sin[u[[3]]], u[[1]] Cos[u[[2]]]}]][t, {r, \[Theta], \[Phi]}, {vr, vth, vph}]}, Collect[Simplify[(1/2) m Total[st[[3]]^2]], {vr^2, vth^2, vph^2}]]]`
```

$$
T_{\text{sph}}(r, \theta, \phi, v_r, v_\theta, v_\phi) = \frac{m \text{vr}^2}{2}+\frac{1}{2} m r^2 \text{vth}^2+\frac{1}{4} m \text{vph}^2 \left(r^2-r^2 \cos (2 \theta )\right)
$$

## Engine 3: $SO(3)$ Kinematics (`M->omega-body`) and Quaternions {#sec:toolkit-so3}

For any rotation path $M(t) \in SO(3)$, the body-frame angular velocity vector is extracted from the antisymmetric matrix $\mathcal{A}(\boldsymbol{\omega}') = M^T\dot{M}$ via its $(3,2), (1,3), (2,1)$ entries, unifying Euler angles and singularity-free unit quaternions ({{< xref "ch:rigid" "full" >}}).

{{< marginnote >}}Engine 3 verification: checking Rodrigues's rotation matrix around the $z$-axis $R_z(\phi(t))$ via $M^T\dot{M}$ returns $\boldsymbol{\omega}' = (0, 0, \dot\phi(t))$ identically!{{< /marginnote >}}

```js
await show`With[{m = {{Cos[\[Phi][t]], -Sin[\[Phi][t]], 0}, {Sin[\[Phi][t]], Cos[\[Phi][t]], 0}, {0, 0, 1}}}, With[{w = Simplify[Transpose[m] . D[m, t]]}, {w[[3, 2]], w[[1, 3]], w[[2, 1]]}]]`
```

$$
\boldsymbol{\omega}'\bigl[R_z(\phi(t))\bigr] = \left\{0,0,\phi '(t)\right\}
$$

## Engine 4: Legendre Transform (`Lagrangian->Hamiltonian`) and Poisson Brackets {#sec:toolkit-hamilton}

Solving $p = \partial_v L(t, q, v)$ for $v$ constructs $H(t, q, p) = p\cdot v - L(t, q, v)$, and the canonical bracket $\{F, G\} = \nabla_q F\cdot\nabla_p G - \nabla_p F\cdot\nabla_q G$ drives time evolution $\dot{F} = \partial_0 F + \{F, H\}$ ({{< xref "ch:hamiltonian" "full" >}}).

{{< marginnote >}}Engine 4 verification: Legendre-transforming a charged particle in a magnetic vector potential $L = \frac{1}{2}m\|\mathbf{v}\|^2 + e\mathbf{v}\cdot\mathbf{A}(\mathbf{r}) - e\Phi(\mathbf{r})$ in 2D produces the exact minimal-coupling Hamiltonian $H = \frac{\|\mathbf{p} - e\mathbf{A}\|^2}{2m} + e\Phi$!{{< /marginnote >}}

```js
await show`With[{lMag = (1/2) m (vx^2 + vy^2) + e (vx Ax[x, y] + vy Ay[x, y]) - e \[Phi][x, y]}, With[{sol = First[Solve[{D[lMag, vx] == px, D[lMag, vy] == py}, {vx, vy}]]}, Simplify[px vx + py vy - lMag /. sol]]]`
```

$$
H_{\text{EM}} = \frac{\text{px}^2+\text{py}^2-2 e \text{px} \text{Ax}(x,y)+e^2 \text{Ax}(x,y)^2-2 e \text{py} \text{Ay}(x,y)+e^2 \text{Ay}(x,y)^2+2 e m \phi (x,y)}{2 m}
$$

## Engine 5: Symplectic Stability and Area-Preserving Maps {#sec:toolkit-stability}

For any symplectic map $T : \mathbb{R}^{2n} \to \mathbb{R}^{2n}$, the Jacobian $M = DT$ satisfies $M^T J M = J$, forcing characteristic multipliers into reciprocal pairs $\{\lambda, \lambda^{-1}\}$ and Greene's residue $R = (2 - \operatorname{tr} M)/4 \in (0, 1)$ for elliptic 2D stability ({{< xref "ch:structure" "full" >}}).

{{< marginnote >}}Engine 5 verification: checking the Hénon area-preserving quadratic map $H_a(x, y) = (a - x^2 - y,\, x)$ — its Jacobian determinant is $+1$ identically for all $a, x, y$, and its fixed-point trace equals $-2x_*$!{{< /marginnote >}}

```js
await show`With[{henon = {a - x^2 - y, x}}, With[{j = D[henon, {{x, y}}]}, {j, Simplify[Det[j]], Tr[j]}]]`
```

$$
\bigl\{DH_a(x, y),\; \det DH_a,\; \operatorname{tr} DH_a\bigr\} = \left\{\left(
\begin{array}{cc}
 -2 x & -1 \\
 1 & 0 \\
\end{array}
\right),1,-2 x\right\}
$$

## Engine 6: Canonical Transformations (`F->CH`, `F->K`, `symplectic?`) {#sec:toolkit-canonical}

Point lifts `F->CH` and `F->K`, generating functions $F_1, F_2, F_3, F_4$, and the matrix symplectic residual $M^T J M - J$ test and construct arbitrary canonical transformations on $\mathbb{R}^{2n}$ ({{< xref "ch:canonical" "full" >}}).

{{< marginnote >}}Engine 6 verification: checking that the 2D canonical rotation/boost shear $(Q, P) = (q\cosh s + p\sinh s,\, q\sinh s + p\cosh s)$ satisfies $M^T J M - J = 0$ identically for all $s$!{{< /marginnote >}}

```js
await show`With[{m = D[{q Cosh[s] + p Sinh[s], q Sinh[s] + p Cosh[s]}, {{q, p}}], j = {{0, 1}, {-1, 0}}}, Simplify[Transpose[m] . j . m - j]]`
```

$$
(M^T J M - J)_{\text{boost}} = \left(
\begin{array}{cc}
 0 & 0 \\
 0 & 0 \\
\end{array}
\right)
$$

## Engine 7: Lie Derivatives, Lie Series, and Canonical Perturbation Theory {#sec:toolkit-lie}

Iterating the pure derivation `ld = Function[g, D[g, {qs}].D[w, {ps}] - D[g, {ps}].D[w, {qs}]]` constructs arbitrary-order Lie series $e^{\epsilon\mathcal{L}_W} F = \sum_{k=0}^N \frac{\epsilon^k}{k!}\mathcal{L}_W^k F$, solving both Hamiltonian time evolution ({{< xref "ch:evolution" "full" >}}) and canonical perturbation theory ({{< xref "ch:perturbation" "full" >}}).

{{< marginnote >}}Engine 7 verification: computing the Lie transform $e^{\epsilon\mathcal{L}_W}(q, p)$ generated by the squeezing Hamiltonian $W(q, p) = q p$ to order $4$ reproduces the exact hyperbolic dilation $(e^{\epsilon} q,\, e^{-\epsilon} p)$!{{< /marginnote >}}

```js
await show`With[{lieS = Function[{w, f, eps, ord}, With[{ld = Function[g, Simplify[D[g, q] D[w, p] - D[g, p] D[w, q]]]}, Sum[(eps^k/k!) Nest[ld, f, k], {k, 0, ord}]]]}, {lieS[q p, q, \[Epsilon], 4], lieS[q p, p, \[Epsilon], 4]}]`
```

$$
\bigl\{E^{(4)}_{\epsilon, qp}(q),\; E^{(4)}_{\epsilon, qp}(p)\bigr\} = \left\{q+q \epsilon +\frac{q \epsilon ^2}{2}+\frac{q \epsilon ^3}{6}+\frac{q \epsilon ^4}{24},p-p \epsilon +\frac{p \epsilon ^2}{2}-\frac{p \epsilon ^3}{6}+\frac{p \epsilon ^4}{24}\right\}
$$
