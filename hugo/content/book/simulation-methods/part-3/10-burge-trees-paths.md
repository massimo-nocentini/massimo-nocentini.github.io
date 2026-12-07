---
title: "Burge Recursive Structures, Trees, and Lattice Paths"
linkTitle: "Burge Structures, Trees & Paths"
weight: 30
label: "ch:trees"
---

{{< newthought "Linear recursion produces rational generating functions" />}}; branching recursion — where a structure splits into two or more recursive substructures — crosses from rational series into **algebraic generating functions**, unlocking the Catalan, Schröder, Motzkin, and Fuss–Catalan families.{{< cite "burge1975,flajolet2009" >}} Following Chapter 3 of Burge's *Recursive Programming Techniques*{{< cite "burge1975" >}} and our symbolic notebooks,{{< cite "nocentini2018" >}} we compile binary trees and their Catalan series kernel, expose an ill-founded recursion whose series has complex constant terms, prove Burge's isomorphic specifications for the Little Schröder numbers (while resolving a subtle stale-cell pitfall from the original notebook), derive Fuss–Catalan ternary trees, establish classical tree bijections, and enumerate Dyck, Motzkin, Fibonacci, and Large Schröder lattice paths and words.

## Binary Trees, the Catalan Kernel, and Well-Foundedness {#sec:trees-binary}

A rooted plane binary tree is either empty ($\textbf{unit}$) or a root node carrying a datum $\alpha$ paired with an ordered pair of left and right binary subtrees.

{{< definition note="Binary Trees and Non-Empty Binary Trees" label="def:trees-binary" >}}
For any type $a \in \Gamma$ and fresh recursion variable $B \in \mathcal{V}$, define the **binary tree**{{< index "binary tree" >}} and **non-empty binary tree** constructors by

$$
\begin{aligned}
\mathcal{B}(a) &:= \textbf{rec}\,B.\,\bigl(\textbf{unit} \cup (a \times B \times B)\bigr), & [\![ \mathcal{B}(a) ]\!] &= \frac{1 - \sqrt{1 - 4[\![ a ]\!]}}{2[\![ a ]\!]}, \\
\mathcal{B}_+(a) &:= \textbf{rec}\,B.\,\bigl(a \cup (a \times B \times B)\bigr), & [\![ \mathcal{B}_+(a) ]\!] &= \frac{1 - \sqrt{1 - 4[\![ a ]\!]^2}}{2[\![ a ]\!]}.
\end{aligned}
\label{eq:trees-binary}
$$
{{< /definition >}}

Notice how the quadratic equation $a B^2 - B + 1 = 0$ yields *two* formal branches, $\frac{1 \mp \sqrt{1 - 4a}}{2a}$. Only the minus branch is analytic at $a = 0$, expanding as the **Catalan generating function**{{< index "Catalan numbers" >}} (previously met as the Riordan array $\mathcal{C}$ in {{< xref "ch:catstir" "full" >}}):

$$
[\![ \mathcal{B}(\alpha_z) ]\!] = \frac{1 - \sqrt{1 - 4\alpha z}}{2\alpha z} = \sum_{n=0}^{\infty} C_n\,\alpha^n z^n = 1 + \alpha z + 2\alpha^2 z^2 + 5\alpha^3 z^3 + 14\alpha^4 z^4 + 42\alpha^5 z^5 + \cdots,
$$

where $C_n = \frac{1}{n+1}\binom{2n}{n}$ (OEIS A000108{{< cite "oeis" >}}). The plus branch carries a pole $\frac{1}{\alpha z} - 1 - \alpha z - \cdots$ and is discarded by the analyticity selection rule of {{< xref "def:types-semantics" "full" >}}. For $\mathcal{B}_+(\alpha)$, every leaf and internal node carries an $\alpha$, forcing every non-empty binary tree to have an odd number $2n + 1$ of nodes: $[\![ \mathcal{B}_+(\alpha) ]\!] = \alpha C(\alpha^2) = \alpha + \alpha^3 + 2\alpha^5 + 5\alpha^7 + \cdots$.

In our symbolic engine, series extraction accepts a selectable **series kernel** (`ordinary`, `exponential`, or `catalan`).{{< cite "nocentini2018" >}} Whereas the exponential kernel multiplies $[z^n]$ by $n!$, the **Catalan series kernel**{{< index "Catalan series kernel" >}} multiplies $[z^n]$ by $1/C_n = \frac{n+1}{\binom{2n}{n}}$, collapsing $C(\alpha z)$ directly back to the geometric series $\frac{1}{1 - \alpha z} = \sum_{n \ge 0} \alpha^n z^n$ — an instant algebraic test for whether a sequence grows purely like Catalan numbers.

Composing $\mathcal{B}$ with $\textbf{maybe}$ gives **optionally labelled binary trees** $\mathcal{B}((\textbf{maybe}\,\alpha)_z)$, whose generating function is

$$
[\![ \mathcal{B}((\textbf{maybe}\,\alpha)_z) ]\!] = \frac{1 - \sqrt{1 - 4(\alpha + \sqcup)z}}{2(\alpha + \sqcup)z} = \sum_{n=0}^{\infty} C_n (\alpha + \sqcup)^n z^n.
$$

In the *unlike/unlike* regime, each of the $C_n$ tree shapes of size $n$ is paired with all $2^n$ non-commuting words over $\{\alpha, \sqcup\}$ (one binary choice per node visited in traversal order).

### Well-Foundedness and Unguarded Recursion

Not every syntactic $\textbf{rec}$ expression defines a valid combinatorial class. Consider the deceptively innocent specification `lst_structure_w`:

$$
\mathcal{L}_w(\alpha) := \textbf{rec}\,L.\,\bigl(\alpha \cup \mathcal{L}(L)\bigr) \implies L = \alpha + \frac{1}{1 - L} \iff L^2 - (1 + \alpha)L + (1 + \alpha) = 0.
\label{eq:trees-illfounded}
$$

Solving {{< eqref "eq:trees-illfounded" >}} yields $L(\alpha) = \frac{1 + \alpha \mp \sqrt{(\alpha - 3)(\alpha + 1)}}{2}$, whose constant terms at $\alpha = 0$ are the **complex conjugate roots** $\frac{1 \mp i\sqrt{3}}{2}$! Why did the semantics collapse into complex numbers? Because $\mathcal{L}(L) = \mathbf{1} \cup L \cup L^2 \cup \cdots$ contains both the zero-size unit $\mathbf{1}$ and an *unguarded* self-reference $L$ without multiplying by any size-increasing atom $\alpha$, violating the Flajolet–Sedgewick well-foundedness condition (the Jacobian $1 - \partial_L \Phi(0, 0)$ vanishes or fails to admit a nonnegative solution with $L(0) = 0$).{{< cite "flajolet2009" >}}

{{< marginnote >}}Binary tree Catalan counts $C_0, \dots, C_7$, Catalan-kernel normalization reducing $C(z)$ to $(1,1,1,1,1,1)$, and the complex constant terms $\frac{1 \mp i\sqrt{3}}{2}$ exposing the ill-foundedness of $\mathcal{L}_w(\alpha) = \alpha \cup \mathcal{L}(\mathcal{L}_w)$.{{< /marginnote >}}

```js
await show`With[{c = (1 - Sqrt[1 - 4 z])/(2 z)}, {Table[SeriesCoefficient[c, {z, 0, k}], {k, 0, 7}], Table[((k + 1)/Binomial[2 k, k]) SeriesCoefficient[c, {z, 0, k}], {k, 0, 5}], Simplify[(l /. Solve[l == \[Alpha] + 1/(1 - l), l]) /. \[Alpha] -> 0]}]`
```

$$
\bigl\{(C_k)_{k=0}^{7},\; (C_k / C_k)_{k=0}^{5},\; \mathcal{L}_w(0)\bigr\} = \left\{\{1,1,2,5,14,42,132,429\},\{1,1,1,1,1,1\},\left\{\frac{1}{2} \left(1-i \sqrt{3}\right),\frac{1}{2} \left(1+i \sqrt{3}\right)\right\}\right\}
$$

## Burge's Isomorphic Specifications for the Little Schröder Numbers {#sec:trees-schroder}

Guarding the recursion in {{< eqref "eq:trees-illfounded" >}} by multiplying $\mathcal{L}(L)$ by $L^2$ — so every internal node has *at least two* children — immediately restores well-foundedness and recovers one of the oldest sequences in combinatorics: **Hipparchus's / Little Schröder numbers** (OEIS A001003{{< cite "oeis" >}}), which count plane rooted trees with $n$ leaves and no unary internal nodes, or equivalently bracketings of $n$ letters.{{< cite "burge1975,flajolet2009" >}}

{{< theorem note="Burge's Three Isomorphic Specifications for Little Schröder Numbers" label="thm:trees-schroder" >}}
The following three recursive types compile to the exact same quadratic equation $2L^2 - (1 + \alpha)L + \alpha = 0$:

1. $\mathcal{L}_s^{(1)}(\alpha) := \textbf{rec}\,L.\,\bigl(\alpha \cup (\mathcal{L}(L) \times L \times L)\bigr)$,
2. $\mathcal{L}_s^{(2)}(\alpha) := \textbf{rec}\,L.\,\bigl(\alpha \cup (\mathcal{L}_+(L) \times L)\bigr)$,
3. $\mathcal{L}_s^{(3)}(\alpha) := \textbf{rec}\,L.\,\bigl(\alpha \times \mathcal{L}(\mathcal{L}_+(L))\bigr)$.

Their common analytic solution is the **Little Schröder generating function**{{< index "Little Schröder numbers" >}}

$$
s(\alpha) = \frac{1 + \alpha - \sqrt{1 - 6\alpha + \alpha^2}}{4}
= \alpha + \alpha^2 + 3\alpha^3 + 11\alpha^4 + 45\alpha^5 + 197\alpha^6 + 903\alpha^7 + 4279\alpha^8 + 20793\alpha^9 + O(\alpha^{10}).
\label{eq:trees-schroder}
$$
{{< /theorem >}}

{{< proof >}}
For $\mathcal{L}_s^{(1)}$, $L = \alpha + \frac{1}{1 - L} L^2$, and for $\mathcal{L}_s^{(2)}$, $L = \alpha + \frac{L}{1 - L} L = \alpha + \frac{L^2}{1 - L}$ — identically the same equation! Clearing the denominator $(1 - L)$ gives $L(1 - L) = \alpha(1 - L) + L^2$, i.e. $2L^2 - (1 + \alpha)L + \alpha = 0$. For $\mathcal{L}_s^{(3)}$, substituting $[\![ \mathcal{L}_+(L) ]\!] = \frac{L}{1 - L}$ into $[\![ \mathcal{L}(\cdot) ]\!] = \frac{1}{1 - \cdot}$ yields

$$
L = \alpha \cdot \frac{1}{1 - \frac{L}{1 - L}} = \frac{\alpha(1 - L)}{1 - 2L} \iff L(1 - 2L) = \alpha(1 - L) \iff 2L^2 - (1 + \alpha)L + \alpha = 0.
$$

Applying the quadratic formula and selecting the branch vanishing at $\alpha = 0$ gives {{< eqref "eq:trees-schroder" >}}.
{{< /proof >}}

{{< marginnote >}}Verifying that all three Burge specifications $\mathcal{L}_s^{(1)}, \mathcal{L}_s^{(2)}, \mathcal{L}_s^{(3)}$ vanish identically on $s(\alpha) = \frac{1 + \alpha - \sqrt{1 - 6\alpha + \alpha^2}}{4}$, and extracting the first nine Little Schröder numbers (OEIS A001003).{{< /marginnote >}}

```js
await show`With[{ls = (1 + \[Alpha] - Sqrt[1 - 6 \[Alpha] + \[Alpha]^2])/4}, {Simplify[{ls - (\[Alpha] + ls^2/(1 - ls)), ls - (\[Alpha] + (ls/(1 - ls)) ls), ls - \[Alpha]/(1 - ls/(1 - ls))}], Table[SeriesCoefficient[ls, {\[Alpha], 0, k}], {k, 1, 9}]}]`
```

$$
\bigl\{\text{residuals}(\mathcal{L}_s^{(1)}, \mathcal{L}_s^{(2)}, \mathcal{L}_s^{(3)}),\; (s_k)_{k=1}^{9}\bigr\} = \{\{0,0,0\},\{1,1,3,11,45,197,903,4279,20793\}\}
$$

{{< remark note="Resolution of a Stale-Cell Pitfall in the Original Notebook" label="rem:trees-nn-structure" >}}
In the exploratory notebook `set-based-type-system.ipynb`,{{< cite "nocentini2018" >}} a fourth candidate specification `nn_structure` — defined as $\mathcal{N}(\alpha) := \textbf{rec}\,L.\,\bigl(\alpha \times \mathcal{B}(\mathcal{B}_+(L))\bigr)$ — appeared to produce {{< eqref "eq:trees-schroder" >}} because its `.gf()` cell was left unexecuted and the subsequent `_[0].series(...)` cell echoed the previous output of `nnlst_structure` ($\mathcal{L}_s^{(3)}$). In truth, $\mathcal{N}(\alpha)$ is **not** isomorphic to Little Schröder! Setting $B_+(L) = \frac{1 - \sqrt{1 - 4L^2}}{2L}$ and $B(t) = \frac{1 - \sqrt{1 - 4t}}{2t}$, the functional equation $L = \alpha\,B(B_+(L))$ inverts via $\alpha = L / B(B_+(L))$ to

$$
[\![ \mathcal{N}(\alpha) ]\!] = \alpha + \alpha^2 + 3\alpha^3 + 13\alpha^4 + 63\alpha^5 + 330\alpha^6 + 1817\alpha^7 + O(\alpha^8),
$$

which agrees with Little Schröder for $n \le 3$ ($1, 1, 3$) before jumping to $13 > 11$ at $n = 4$! Replacing lists by binary trees adds extra planar branching at degree $4$ and beyond.
{{< /remark >}}

{{< marginnote >}}Series inversion of $\alpha = L / \mathcal{B}(\mathcal{B}_+(L))$ proving that $\mathcal{N}(\alpha) = \alpha\,\mathcal{B}(\mathcal{B}_+(\mathcal{N}))$ generates $(0, 1, 1, 3, 13, 63, 330, 1817)$, diverging from Little Schröder at $\alpha^4$.{{< /marginnote >}}

```js
await show`With[{bp = (1 - Sqrt[1 - 4 l^2])/(2 l)}, With[{b = (1 - Sqrt[1 - 4 bp])/(2 bp)}, CoefficientList[Normal[InverseSeries[Series[l/b, {l, 0, 7}], \[Alpha]]], \[Alpha]]]]`
```

$$
\bigl([\alpha^k][\![ \alpha\,\mathcal{B}(\mathcal{B}_+(\mathcal{N})) ]\!]\bigr)_{k=0}^{7} = \{0,1,1,3,13,63,330,1817\}
$$

## Fuss–Catalan Ternary Trees and Companion Structures {#sec:trees-fuss}

Replacing the list constructor $\mathcal{L}$ in $\mathcal{L}_s^{(1)} = \alpha \cup \mathcal{L}(L) L^2$ by the binary tree constructor $\mathcal{B}$ lifts the algebraic degree from quadratic to **cubic** — landing squarely on the **Fuss–Catalan ternary trees**!

{{< proposition note="Fuss–Catalan Ternary Trees (OEIS A001764) and Companion Quadratic" label="prop:trees-fuss" >}}
Consider the two recursive tree types

$$
\mathcal{S}(\alpha) := \textbf{rec}\,S.\,\bigl(\alpha \cup (\mathcal{B}(S) \times S \times S)\bigr), \qquad
\mathcal{S}_2(\alpha) := \textbf{rec}\,S.\,\bigl(\alpha \cup (\mathcal{B}_+(S) \times S)\bigr).
\label{eq:trees-fuss-types}
$$

1. $[\![ \mathcal{S}(\alpha) ]\!]$ satisfies the cubic equation $S^3 - \alpha S + \alpha^2 = 0$; putting $S(\alpha) = \alpha\,T(\alpha)$ gives the ternary-tree equation $T = 1 + \alpha T^3$, whose coefficients are the **Fuss–Catalan numbers**{{< index "Fuss–Catalan numbers" >}} (OEIS A001764{{< cite "oeis" >}}):
   $$[\![ \mathcal{S}(\alpha) ]\!] = \sum_{n=0}^{\infty} \frac{1}{2n + 1}\binom{3n}{n}\alpha^{n+1} = \alpha + \alpha^2 + 3\alpha^3 + 12\alpha^4 + 55\alpha^5 + 273\alpha^6 + 1428\alpha^7 + \cdots.$$
2. $[\![ \mathcal{S}_2(\alpha) ]\!]$ satisfies the quadratic equation $2S_2^2 - (1 + 2\alpha)S_2 + \alpha(\alpha + 1) = 0$, giving
   $$[\![ \mathcal{S}_2(\alpha) ]\!] = \frac{1 + 2\alpha - \sqrt{1 - 4\alpha - 4\alpha^2}}{4} = \alpha + \alpha^2 + 2\alpha^3 + 6\alpha^4 + 20\alpha^5 + 72\alpha^6 + 272\alpha^7 + 1064\alpha^8 + \cdots.$$
{{< /proposition >}}

{{< proof >}}
For $\mathcal{S}$, let $B = [\![ \mathcal{B}(S) ]\!]$, so $B = 1 + S B^2$. From $S = \alpha + B S^2$ we isolate $B = \frac{S - \alpha}{S^2}$; substituting into $B = 1 + S B^2$ gives

$$
\frac{S - \alpha}{S^2} = 1 + S\frac{(S - \alpha)^2}{S^4} \iff S(S - \alpha) = S^3 + (S - \alpha)^2 \iff S^3 - \alpha S + \alpha^2 = 0.
$$

Setting $S = \alpha T$ yields $\alpha T^3 - T + 1 = 0$, and Lagrange inversion on $T - 1 = \alpha T^3$ gives $[ \alpha^n ] T = \frac{1}{n}[u^{n-1}](1 + u)^{3n} = \frac{1}{n}\binom{3n}{n-1} = \frac{1}{2n+1}\binom{3n}{n}$.

For $\mathcal{S}_2$, let $B_+ = [\![ \mathcal{B}_+(S_2) ]\!]$, so $B_+ = S_2 + S_2 B_+^2$. From $S_2 = \alpha + B_+ S_2$ we have $B_+ = \frac{S_2 - \alpha}{S_2}$, whence

$$
\frac{S_2 - \alpha}{S_2} = S_2 + \frac{(S_2 - \alpha)^2}{S_2} \iff S_2 - \alpha = S_2^2 + (S_2^2 - 2\alpha S_2 + \alpha^2) \iff 2S_2^2 - (1 + 2\alpha)S_2 + \alpha(\alpha + 1) = 0.
$$

Taking the minus branch vanishing at $\alpha = 0$ yields the stated closed form.
{{< /proof >}}

{{< marginnote >}}Lagrange series inversion of $\alpha = u/(1+u)^3$ verifying that $[\![ \mathcal{S}(\alpha) ]\!]$ reproduces the Fuss–Catalan numbers $\frac{1}{2k+1}\binom{3k}{k}$ ($1, 1, 3, 12, 55, 273, 1428$), alongside the companion sequence $[\![ \mathcal{S}_2(\alpha) ]\!]$ ($1, 1, 2, 6, 20, 72, 272, 1064$).{{< /marginnote >}}

```js
await show`With[{s1 = \[Alpha] (1 + Normal[InverseSeries[Series[u/(1 + u)^3, {u, 0, 7}], \[Alpha]]]), s2 = (1 + 2 \[Alpha] - Sqrt[1 - 4 \[Alpha] - 4 \[Alpha]^2])/4}, {Table[Coefficient[s1, \[Alpha], k], {k, 1, 7}], Table[Binomial[3 k, k]/(2 k + 1), {k, 0, 6}], Table[SeriesCoefficient[s2, {\[Alpha], 0, k}], {k, 1, 8}]}]`
```

$$
\bigl\{\bigl([\alpha^k][\![ \mathcal{S} ]\!]\bigr)_{k=1}^{7},\; (F_k^{(3)})_{k=0}^{6},\; \bigl([\alpha^k][\![ \mathcal{S}_2 ]\!]\bigr)_{k=1}^{8}\bigr\} = \{\{1,1,3,12,55,273,1428\},\{1,1,3,12,55,273,1428\},\{1,1,2,6,20,72,272,1064\}\}
$$

## Classical Tree Bijections and Leaf–Node Duality {#sec:trees-bijections}

Two foundational tree classes compile to the **exact same** shifted Catalan generating function $\frac{1 - \sqrt{1 - 4\alpha}}{2} = \alpha C(\alpha)$:

- **General rooted plane trees** (`tree`): $\mathcal{T}(\alpha) := \textbf{rec}\,T.\,\bigl(\alpha \times \mathcal{L}(T)\bigr) \implies T = \frac{\alpha}{1 - T} \iff T^2 - T + \alpha = 0$.
- **Full binary trees / parenthesizations** (`combination`): $\mathcal{C}(\alpha) := \textbf{rec}\,C.\,\bigl(\alpha \cup (C \times C)\bigr) \implies C = \alpha + C^2 \iff C^2 - C + \alpha = 0$.

Seeing identical algebraic equations immediately signals a bijection — the celebrated Knuth rotation correspondence mapping ordered forests of plane trees to full binary trees!

Refining $\mathcal{C}$ by marking internal nodes with $\alpha$ and leaves with $\beta$ defines the bivariate **$\alpha,\beta$-tree** (`ab_tree`):

$$
\mathcal{T}_{a,b}(\alpha, \beta) := \textbf{rec}\,T.\,\bigl(\beta \cup (\alpha \times T \times T)\bigr) \implies
[\![ \mathcal{T}_{a,b}(\alpha, \beta) ]\!] = \frac{1 - \sqrt{1 - 4\alpha\beta}}{2\alpha} = \sum_{n=0}^{\infty} C_n\,\alpha^n \beta^{n+1}.
\label{eq:trees-ab}
$$

Look at the monomials $\alpha^n \beta^{n+1}$: every single term satisfies $\deg_\beta = \deg_\alpha + 1$, giving an algebraic one-line proof of the classic binary-tree invariant **$\#\text{leaves} = \#\text{internal nodes} + 1$**! Moreover, setting $A(x) := [\![ \mathcal{T}_{a,b}(x, 1) ]\!] = C(x)$ (counting internal nodes) and $B(x) := [\![ \mathcal{T}_{a,b}(1, x) ]\!] = x C(x)$ (counting leaves) immediately yields the shift identity discovered in `set-based-type-system.ipynb`:{{< cite "nocentini2018" >}}

$$
A(x) + B(x) = (1 + x)\,A(x),
$$

while setting $\alpha = \beta = x$ counts total vertices $2n + 1$ via $\sum_{n \ge 0} C_n x^{2n+1}$ (aerated Catalan series!).

{{< marginnote >}}Verifying the plane-tree / full-binary-tree isomorphism $T = \frac{\alpha}{1-T} = \alpha + T^2$, the bivariate leaf–node expansion $\sum C_n \alpha^n \beta^{n+1}$, and the identity $A(x) + B(x) = (1 + x)A(x)$.{{< /marginnote >}}

```js
await show`With[{t = (1 - Sqrt[1 - 4 \[Alpha]])/2, tab = (1 - Sqrt[1 - 4 \[Alpha] \[Beta]])/(2 \[Alpha])}, {Simplify[{t - \[Alpha]/(1 - t), t - (\[Alpha] + t^2)}], Table[SeriesCoefficient[tab, {\[Beta], 0, k}], {k, 1, 5}], Simplify[(tab /. {\[Alpha] -> x, \[Beta] -> 1}) + (tab /. {\[Alpha] -> 1, \[Beta] -> x}) - (1 + x) (tab /. {\[Alpha] -> x, \[Beta] -> 1})]}]`
```

$$
\bigl\{\text{tree residuals},\; \bigl([\beta^k][\![ \mathcal{T}_{a,b} ]\!]\bigr)_{k=1}^{5},\; (A + B) - (1 + x)A\bigr\} = \left\{\{0,0\},\left\{1,\alpha ,2 \alpha ^2,5 \alpha ^3,14 \alpha ^4\right\},0\right\}
$$

## Lattice Paths, Words, and Functional Composition {#sec:trees-paths}

First-return decomposition translates lattice paths directly into recursive types in $\Gamma$:

1. **Bivariate Dyck paths**{{< index "Dyck paths" >}} ($\alpha$: up-step $\nearrow$, $\beta$: down-step $\searrow$):
   $$\mathcal{D}(\alpha_x, \beta_x) := \textbf{rec}\,D.\,\bigl(\textbf{unit} \cup (\alpha_x \times D \times \beta_x \times D)\bigr) \implies [\![ \mathcal{D} ]\!] = \frac{1 - \sqrt{1 - 4\alpha\beta x^2}}{2\alpha\beta x^2} = \sum_{n=0}^{\infty} C_n (\alpha\beta)^n x^{2n}.$$
   Only even powers of $x$ survive, with equal numbers of up-steps and down-steps.
2. **Trivariate Motzkin paths**{{< index "Motzkin paths" >}} ($\gamma$: horizontal step $\rightarrow$):
   $$\mathcal{M}(\alpha_x, \beta_x, \gamma_x) := \textbf{rec}\,M.\,\bigl(\textbf{unit} \cup (\alpha_x \times M \times \beta_x \times M) \cup (\gamma_x \times M)\bigr),$$
   yielding
   $$[\![ \mathcal{M} ]\!] = \frac{1 - \gamma x - \sqrt{1 - 2\gamma x + (\gamma^2 - 4\alpha\beta)x^2}}{2\alpha\beta x^2}.$$
   Setting $\alpha = \beta = \gamma = 1$ yields the **Motzkin numbers** (OEIS A001006{{< cite "oeis" >}}): $1, 1, 2, 4, 9, 21, 51, 127, 323, 835, \dots$.
3. **2-colored Motzkin paths** ($\gamma, \eta$: two distinct colors of horizontal step):
   $$\mathcal{M}^+(\alpha_x, \beta_x, \gamma_x, \eta_x) := \textbf{rec}\,M.\,\bigl(\textbf{unit} \cup (\alpha_x \times M \times \beta_x \times M) \cup (\gamma_x \times M) \cup (\eta_x \times M)\bigr).$$
   Remarkably, setting $\alpha = \beta = \gamma = \eta = 1$ cancels the quadratic term inside the discriminant — $(1 - 2x)^2 - 4x^2 = 1 - 4x$ — giving
   $$[\![ \mathcal{M}^+ ]\!] = \frac{1 - 2x - \sqrt{1 - 4x}}{2x^2} = \sum_{n=0}^{\infty} C_{n+1}\,x^n = 1 + 2x + 5x^2 + 14x^3 + 42x^4 + 132x^5 + \cdots,$$
   a symbolic proof of the famous bijection between $2$-colored Motzkin paths of length $n$ and Dyck paths of semilength $n + 1$!
4. **Fibonacci words without $\alpha\alpha$** (`fibo`):
   $$\mathcal{F}(\alpha_x, \beta_x) := \textbf{rec}\,F.\,\bigl(\textbf{unit} \cup \alpha_x \cup ((\beta_x \cup (\alpha_x \times \beta_x)) \times F)\bigr) \implies [\![ \mathcal{F} ]\!] = \frac{1 + \alpha x}{1 - \beta x - \alpha\beta x^2}.$$
   Setting $\alpha = \beta = 1$ gives $\frac{1 + x}{1 - x - x^2} = 1 + 2x + 3x^2 + 5x^3 + 8x^4 + 13x^5 + 21x^6 + \cdots = \sum_{n \ge 0} F_{n+2} x^n$.
5. **Large Schröder paths** (OEIS A006318{{< cite "oeis" >}}): allowing up/down steps and horizontal double-steps gives the recursive specification $\mathcal{S}_{\text{lg}}(x) = x \cup (x \times \mathcal{S}_{\text{lg}}) \cup \mathcal{S}_{\text{lg}}^2$, solving to
   $$[\![ \mathcal{S}_{\text{lg}}(x) ]\!] = \frac{1 - x - \sqrt{1 - 6x + x^2}}{2} = 2 s(x) - x = x + 2x^2 + 6x^3 + 22x^4 + 90x^5 + 394x^6 + 1806x^7 + 8558x^8 + 41586x^9 + \cdots,$$
   linking Little and Large Schröder numbers cleanly via $S_n = 2 s_n$ for all $n \ge 2$.

{{< marginnote >}}Bivariate Dyck paths $\mathcal{D}$ (even degrees) and trivariate Motzkin paths $\mathcal{M}$ through degree $4$, plus the specialized Motzkin sequence (OEIS A001006) through $x^9$.{{< /marginnote >}}

```js
await show`With[{dyck = (1 - Sqrt[1 - 4 \[Alpha] \[Beta] x^2])/(2 \[Alpha] \[Beta] x^2), motz = (1 - \[Gamma] x - Sqrt[1 - 2 \[Gamma] x + (\[Gamma]^2 - 4 \[Alpha] \[Beta]) x^2])/(2 \[Alpha] \[Beta] x^2)}, {Table[SeriesCoefficient[dyck, {x, 0, 2 k}], {k, 0, 4}], Table[Expand[SeriesCoefficient[motz, {x, 0, k}]], {k, 0, 4}], Table[SeriesCoefficient[motz /. {\[Alpha] -> 1, \[Beta] -> 1, \[Gamma] -> 1}, {x, 0, k}], {k, 0, 9}]}]`
```

$$
\begin{aligned}
\bigl\{\bigl([x^{2k}][\![ \mathcal{D} ]\!]\bigr)_{k=0}^{4},\; \bigl([x^k][\![ \mathcal{M} ]\!]\bigr)_{k=0}^{4},\; (M_k)_{k=0}^{9}\bigr\} = {} & \left\{\left\{1,\alpha  \beta ,2 \alpha ^2 \beta ^2,5 \alpha ^3 \beta ^3,14 \alpha ^4 \beta ^4\right\}, \right.
\\ &\qquad \left. \left\{1,\gamma ,\alpha  \beta +\gamma ^2,3 \alpha  \beta  \gamma +\gamma ^3,2 \alpha ^2 \beta ^2+6 \alpha  \beta  \gamma ^2+\gamma ^4\right\}, \right.
\\ &\qquad \left. \{1,1,2,4,9,21,51,127,323,835\}\right\}
\end{aligned}
$$

{{< marginnote >}}Three growth benchmarks: $2$-colored Motzkin paths reproducing shifted Catalan numbers $C_{k+1}$, Fibonacci $\alpha\alpha$-free words reproducing $F_{k+2}$, and Large Schröder numbers $S_k = 2 s_k$ ($k \ge 2$, OEIS A006318).{{< /marginnote >}}

```js
await show`With[{mp = (1 - 2 x - Sqrt[1 - 4 x])/(2 x^2), fib = (1 + \[Alpha] x)/(1 - \[Beta] x - \[Alpha] \[Beta] x^2), slg = (1 - x - Sqrt[1 - 6 x + x^2])/2}, {Table[SeriesCoefficient[mp, {x, 0, k}], {k, 0, 7}], Table[SeriesCoefficient[fib /. {\[Alpha] -> 1, \[Beta] -> 1}, {x, 0, k}], {k, 0, 8}], Table[SeriesCoefficient[slg, {x, 0, k}], {k, 1, 9}]}]`
```

$$
\begin{aligned}
\bigl\{(M^+_k)_{k=0}^{7},\; (F_{k+2})_{k=0}^{8},\; (S_k)_{k=1}^{9}\bigr\} = {} & \{\{1,2,5,14,42,132,429,1430\},\{1,2,3,5,8,13,21,34,55\},\{1,2,6,22,90,394,1806,
\\ &\qquad 8558,41586\}\}
\end{aligned}
$$

{{< fig src="images/simulation-methods/trees-growth.svg" label="fig:trees-growth" alt="Log-scale plot comparing six combinatorial growth rates for n from 1 to 12: Fibonacci F_{n+2} (slowest, phi^n ~ 1.618^n), Motzkin M_n (3^n), Catalan C_n (4^n), Little Schröder s_n and Large Schröder S_n (parallel curves separated by a factor of 2, growing as (3+2*sqrt(2))^n ~ 5.828^n), and Fuss-Catalan ternary trees F^(3)_n (fastest, (27/4)^n = 6.75^n)." short="Log-scale growth rates of six recursive tree and path families" >}}Log-scale growth comparison of six families generated by $\textbf{rec}$ in this chapter for $n = 1, \dots, 12$: Fibonacci words $F_{n+2} \sim \varphi^n$ ($\varphi \approx 1.618$), Motzkin paths $M_n \sim 3^n$, Catalan trees $C_n \sim 4^n$, Little and Large Schröder structures $s_n, S_n \sim (3 + 2\sqrt{2})^n \approx 5.828^n$ (parallel lines offset by $\log 2$), and Fuss–Catalan ternary trees $F_n^{(3)} \sim (27/4)^n = 6.75^n$. Computed and drawn by the Wolfram kernel.{{< /fig >}}

### Functional Composition (`arrow`) and the Constant-Term Singularity

The substitution clause $a|_{z = b}$ in {{< xref "def:types-grammar" "full" >}} powers the functional-composition constructor `arrow`($A, B$), whose semantics is $[\![ B ]\!] \circ [\![ A ]\!]$. For finite linear types such as `arrow(boolean_x, boolean_x)`, $[\![ \textbf{boolean}_x ]\!](0) = 0$ and composition yields $(w_0 + w_1)^2 x$ ($4x$ at $w_0 = w_1 = 1$). When one carelessly composes `arrow(lst(boolean_x), lst(boolean_x))`, however, the inner series $F(x) = \frac{1}{1 - (w_0 + w_1)x}$ has **nonzero constant term** $F(0) = 1$, causing $F(F(x))$ at $w_0 = w_1 = 1$ to produce alternating signed coefficients

$$
\frac{1}{1 - \frac{2}{1 - 2x}} = -\frac{1 - 2x}{1 + 2x} = -1 + 4x - 8x^2 + 16x^3 - 32x^4 + O(x^5)
$$

— a second manifestation of the constant-term singularity! Replacing the inner $\mathcal{L}$ by the non-empty list $\mathcal{L}_+$ restores $F(0) = 0$ and yields the well-founded positive series $\frac{1 - 2x}{1 - 6x} = 1 + 4x + 24x^2 + 144x^3 + 864x^4 + O(x^5)$ (counting lists of non-empty binary words, where every bit beyond the first can either continue the current word or start a new one, weighted by $2$ choices of bit!).

{{< marginnote >}}Constant-term singularity of `arrow`($\mathcal{L}(\textbf{boolean}_x), \mathcal{L}(\textbf{boolean}_x)$) yielding alternating signs $-1 + 4x - 8x^2 + 16x^3 - 32x^4$, contrasted with the well-founded substitution $\mathcal{L} \circ \mathcal{L}_+$ giving $1 + 4x + 24x^2 + 144x^3 + 864x^4$.{{< /marginnote >}}

```js
await show`With[{lb = 1/(1 - 2 x), lpb = (2 x)/(1 - 2 x)}, {Normal[Series[lb /. x -> lb, {x, 0, 4}]], Normal[Series[lb /. x -> lpb, {x, 0, 4}]]}]`
```

$$
\bigl\{\text{ser}_4(\mathcal{L} \circ \mathcal{L}),\; \text{ser}_4(\mathcal{L} \circ \mathcal{L}_+)\bigr\} = \left\{-1+4 x-8 x^2+16 x^3-32 x^4,1+4 x+24 x^2+144 x^3+864 x^4\right\}
$$

## Beyond the Notebooks {#sec:trees-beyond}

Every exponential growth constant visible in {{< xref "fig:trees-growth" "full" >}} is governed by **dominant singularities** — the smallest modulus $\rho$ at which the algebraic radicand or denominator vanishes (giving asymptotic growth $\rho^{-n} n^{-3/2}$ for square-root tree singularities, as proved by the Flajolet–Odlyzko transfer theorem{{< cite "flajolet2009" >}}): $\rho_{\text{Fib}} = \frac{\sqrt{5}-1}{2}$ ($\rho^{-1} = \varphi$), $\rho_{\text{Motz}} = \frac{1}{3}$ ($\rho^{-1} = 3$), $\rho_{\text{Cat}} = \frac{1}{4}$ ($\rho^{-1} = 4$), $\rho_{\text{Schr}} = 3 - 2\sqrt{2}$ ($\rho^{-1} = 3 + 2\sqrt{2}$), and $\rho_{\text{Fuss}} = \frac{4}{27}$ ($\rho^{-1} = 6.75$). In {{< xref "ch:labelled" "full" >}} we turn from unlabelled algebraic trees to *labelled* structures, where exponential generating functions, sets, cycles, derangements, and roots-of-unity multisection complete our symbolic type system.

## Exercises {#sec:trees-exercises}

1. **General $m$-ary trees.** Generalize $\mathcal{B}(\alpha)$ to $m$-ary trees $\mathcal{B}^{(m)}(\alpha) := \textbf{rec}\,T.\,(\textbf{unit} \cup \alpha T^m)$. Use Lagrange inversion on $T - 1 = \alpha T^m$ to prove $[\alpha^n][\![ \mathcal{B}^{(m)}(\alpha) ]\!] = \frac{1}{(m-1)n + 1}\binom{mn}{n}$.

{{< details summary="Solution" >}}
Set $U = T - 1$, so $U = \alpha (1 + U)^m$. By Lagrange inversion, $[ \alpha^n ] U = \frac{1}{n} [u^{n-1}] (1 + u)^{mn} = \frac{1}{n}\binom{mn}{n-1} = \frac{1}{(m-1)n + 1}\binom{mn}{n}$ for $n \ge 1$, and $1$ at $n = 0$. Setting $m = 2$ recovers Catalan numbers $C_n$; $m = 3$ recovers the Fuss–Catalan ternary numbers $F_n^{(3)}$ of {{< xref "prop:trees-fuss" "full" >}}.
{{< /details >}}

2. **Motzkin numbers as binomial transforms of Catalan numbers.** From $[\![ \mathcal{M} ]\!] = \frac{1 - x - \sqrt{1 - 2x - 3x^2}}{2x^2}$, prove the classical identity $M_n = \sum_{k=0}^{\lfloor n/2 \rfloor} \binom{n}{2k} C_k$.

{{< details summary="Solution" >}}
Rewrite $M(x) = \frac{1}{1 - x}\,C\!\left(\frac{x^2}{(1 - x)^2}\right) = \sum_{k=0}^{\infty} C_k \frac{x^{2k}}{(1 - x)^{2k+1}}$. Extracting $[x^n]$ using $[x^{n-2k}](1 - x)^{-(2k+1)} = \binom{(n - 2k) + 2k}{2k} = \binom{n}{2k}$ yields $M_n = \sum_{k=0}^{\lfloor n/2 \rfloor} \binom{n}{2k} C_k$.
{{< /details >}}

3. **Dominant singularity of $\mathcal{S}_2$.** Find the dominant singularity $\rho$ and exponential growth rate $\rho^{-1}$ of the companion sequence $[\![ \mathcal{S}_2(\alpha) ]\!] = \frac{1 + 2\alpha - \sqrt{1 - 4\alpha - 4\alpha^2}}{4}$ from {{< xref "prop:trees-fuss" "full" >}}.

{{< details summary="Solution" >}}
The radicand $1 - 4\alpha - 4\alpha^2 = 0$ has roots $\alpha = \frac{4 \pm \sqrt{16 + 16}}{-8} = \frac{-1 \pm \sqrt{2}}{2}$. The smallest positive root is $\rho = \frac{\sqrt{2} - 1}{2} \approx 0.2071$, so $[\alpha^n][\![ \mathcal{S}_2 ]\!]$ grows exponentially like $\rho^{-n} = (2 + 2\sqrt{2})^n \approx 4.828^n$ (sitting neatly between Catalan $4^n$ and Schröder $5.828^n$).
{{< /details >}}
