---
title: "Labelled Structures, Exponential Types, Calculus, and Multisection"
linkTitle: "Labelled Types & Multisection"
weight: 40
label: "ch:labelled"
---

{{< newthought "When atomic objects carry distinct labels" />}}, ordinary generating functions step aside for **exponential generating functions** (EGFs), and three transcendentally rich type constructors enter our grammar: **sets** $2^T \mapsto e^{[\![ T ]\!]}$, **cycles** $\sim T \mapsto \ln[\![ T ]\!]$, and **derangements** $(-2)^T \mapsto e^{-[\![ T ]\!]}/(1 - [\![ T ]\!])$.{{< cite "flajolet2009,wilf2006" >}} In this final chapter we assemble the labelled half of our set-based type system, prove the cycle decomposition of permutations in a single symbolic identity, apply the analytic operators $\partial_z$, $\int_z$, and cyclotomic partial fractions (`Apart`), and culminate with **non-commutative roots-of-unity multisection** — filtering all $334$ three-digit multiples of $3$ simultaneously as ordered digit words, commuting digit multisets, and symmetric counts.{{< cite "nocentini2018" >}}

## Exponential Generating Functions and Binomial Convolution {#sec:labelled-egf}

By {{< xref "prop:types-convolution" "full" >}}, reading any formal power series $F(z) = \sum_{n \ge 0} f_n \frac{z^n}{n!}$ through the **exponential series kernel** $n!\,[z^n]$ automatically converts Cauchy multiplication into binomial convolution — the exact algebraic law for partitioning $n$ distinct labels $\{1, \dots, n\}$ across a Cartesian product of labelled structures!{{< cite "flajolet2009" >}}

Under the exponential kernel, the very same list types of {{< xref "ch:lists" "full" >}} immediately enumerate **permutations**:

- **Permutations**: $[\![ \mathcal{L}(z) ]\!] = \frac{1}{1 - z} = \sum_{n \ge 0} n!\,\frac{z^n}{n!}$, counting the $n!$ linear orderings of $\{1, \dots, n\}$.
- **Signed (colored) permutations**: $[\![ \mathcal{L}(\textbf{boolean}_z) ]\!] = \frac{1}{1 - (w_0 + w_1)z} = \sum_{n \ge 0} n!(w_0 + w_1)^n \frac{z^n}{n!}$. Setting $w_0 = w_1 = 1$ yields the hyperoctahedral group sizes $2^n n!$ ($1, 2, 8, 48, 384, 3840, 46080, \dots$), while dividing $[z^n]$ back by $n!$ recovers Pascal's triangle $(w_0 + w_1)^n$.

The following dictionary recaps the elementary exponential generating functions collected in our notebooks{{< cite "nocentini2018" >}} (each checked under the kernel $n!\,[z^n]$):

| EGF $F(z)$ | Sequence $a_n = n!\,[z^n]F(z)$ | Combinatorial Interpretation |
|---|---|---|
| $z^3$ | $0, 0, 0, 6, 0, \dots$ | Permutations of a fixed $3$-element set ($3! = 6$) |
| $e^z$ | $1, 1, 1, 1, 1, \dots$ | Unordered labelled sets (one set of size $n$) |
| $z e^z$ | $0, 1, 2, 3, 4, \dots$ | Pointed labelled sets (exponential dual of OGF $\frac{z}{(1-z)^2}$) |
| $\frac{z^k e^z}{k!}$ | $\binom{n}{k}$ ($k=2$: $0,0,1,3,6,10,\dots$; $k=3$: $0,0,0,1,4,10,20,\dots$) | Labelled $k$-subsets of $\{1, \dots, n\}$ |
| $\cosh z = \frac{e^z + e^{-z}}{2}$ | $1, 0, 1, 0, 1, 0, \dots$ | Even-sized labelled sets |
| $e^{mz}$ | $1, m, m^2, m^3, \dots$ ($m=2$: $2^n$) | Functions $\{1, \dots, n\} \to \{1, \dots, m\}$ |
| $\frac{e^z - 1}{z}$ | $1, \frac{1}{2}, \frac{1}{3}, \frac{1}{4}, \dots$ | Reciprocal naturals $\frac{1}{n+1}$ |
| $\frac{1}{(1 - z)^2}$ | $1, 2, 6, 24, 120, 720, \dots$ | $(n + 1)!$ (ordered pairs of permutations) |

{{< marginnote >}}Verifying five fundamental EGFs under the exponential kernel $n!\,[z^n]$: permutations $\frac{1}{1-z}$, signed permutations $\frac{1}{1-2z}$, $2$-subsets $\frac{z^2 e^z}{2!}$, even sets $\cosh z$, and $\frac{1}{(1-z)^2} \leftrightarrow (n+1)!$.{{< /marginnote >}}

```js
await show`With[{egf = Function[{f, m}, Table[k! SeriesCoefficient[f, {z, 0, k}], {k, 0, m}]]}, {egf[1/(1 - z), 6], egf[1/(1 - 2 z), 6], egf[z^2 Exp[z]/2!, 6], egf[Cosh[z], 6], egf[1/(1 - z)^2, 6]}]`
```

$$
\bigl\{\text{EGF}\!\left(\tfrac{1}{1-z}\right),\; \text{EGF}\!\left(\tfrac{1}{1-2z}\right),\; \text{EGF}\!\left(\tfrac{z^2 e^z}{2!}\right),\; \text{EGF}(\cosh z),\; \text{EGF}\!\left(\tfrac{1}{(1-z)^2}\right)\bigr\}_{0 \le k \le 6} = \left(
\begin{array}{ccccccc}
 1 & 1 & 2 & 6 & 24 & 120 & 720 \\
 1 & 2 & 8 & 48 & 384 & 3840 & 46080 \\
 0 & 0 & 1 & 3 & 6 & 10 & 15 \\
 1 & 0 & 1 & 0 & 1 & 0 & 1 \\
 1 & 2 & 6 & 24 & 120 & 720 & 5040 \\
\end{array}
\right)
$$

## Labelled Constructors: Sets, Cycles, and Derangements {#sec:labelled-ctors}

We now adjoin three labelled constructors to the grammar $\Gamma$ of {{< xref "def:types-grammar" "full" >}}, corresponding to Flajolet–Sedgewick's $\operatorname{Set}$, $\operatorname{Cyc}$, and fixed-point-free permutation operators.{{< cite "flajolet2009" >}}

{{< definition note="Labelled Set, Cycle, and Derangement Constructors" label="def:labelled-ctors" >}}
For any type $T \in \Gamma$ (with $[\![ T ]\!](0) = 0$ for combinatorial well-foundedness of $2^T$ and $(-2)^T$), extend the denotational semantics $[\![ \cdot ]\!]$ by

$$
\begin{aligned}
[\![ 2^T ]\!] &= \exp\bigl([\![ T ]\!]\bigr) && \text{(powerset / labelled set } \operatorname{Set}(T)\text{),} \\
[\![ \sim T ]\!] &= \ln\bigl([\![ T ]\!]\bigr) && \text{(cycle logarithm; on } \mathcal{L}(a)\text{, } \ln\tfrac{1}{1 - [\![ a ]\!]}\text{),} \\
[\![ (-2)^T ]\!] &= \frac{\exp\bigl(-[\![ T ]\!]\bigr)}{1 - [\![ T ]\!]} && \text{(derangements: } \text{ipowerset}(T) \times \mathcal{L}(T)\text{).}
\end{aligned}
\label{eq:labelled-ctors}
$$
{{< /definition >}}

Let us watch each constructor compile classic combinatorial sequences in one line!

### Powerset ($2^T$): Lah Numbers, Forests of Binary Trees, and Iterated Sets

1. **Lah numbers / fragmented permutations**{{< index "Lah numbers" >}} (OEIS A000262{{< cite "oeis" >}}): a set of non-empty labelled lists has type $2^{\mathcal{L}_+(\alpha)}$, compiling to
   $$[\![ 2^{\mathcal{L}_+(\alpha)} ]\!] = \exp\!\left(\frac{\alpha}{1 - \alpha}\right) = \sum_{n=0}^{\infty} a_n \frac{\alpha^n}{n!}, \qquad (a_n)_{n \ge 0} = (1, 1, 3, 13, 73, 501, 4051, 37633, 394353, 4596553, \dots),$$
   where $a_n = \sum_{k=1}^{n} \binom{n - 1}{k - 1}\frac{n!}{k!}$ counts partitions of $\{1, \dots, n\}$ into non-empty linearly ordered lists! Replacing $\alpha$ by $\textbf{boolean}_x$ gives **signed Lah numbers** $2^{\mathcal{L}_+(\textbf{boolean}_x)} \mapsto \exp\!\left(\frac{(w_0 + w_1)x}{1 - (w_0 + w_1)x}\right)$, specializing at $w_0 = w_1 = 1$ to $2^n a_n = (1, 2, 12, 104, 1168, \dots)$.
2. **Labelled sets of binary trees**: compiling $2^{\mathcal{B}(\alpha)}$ yields $\exp(C(\alpha)) = e \cdot \exp(C(\alpha) - 1)$, where the prefactor $e = e^{C(0)}$ reflects the formal presence of the empty tree in $\mathcal{B}(\alpha)$ (removing it via $\mathcal{B}(\alpha) - \mathbf{1}$ cancels $e$ cleanly):
   $$e^{-1}[\![ 2^{\mathcal{B}(\alpha)} ]\!] = \exp\bigl(C(\alpha) - 1\bigr) = 1 + \alpha + 5\frac{\alpha^2}{2!} + 43\frac{\alpha^3}{3!} + 529\frac{\alpha^4}{4!} + 8501\frac{\alpha^5}{5!} + 169021\frac{\alpha^6}{6!} + \cdots.$$
3. **Iterated powerset**: $2^{2^{\mathcal{L}_+(\alpha)}} \mapsto \exp(\exp(\frac{\alpha}{1 - \alpha})) = e \cdot \exp(e^{\alpha/(1-\alpha)} - 1)$ yields $e\bigl(1 + \alpha + 4\frac{\alpha^2}{2!} + 23\frac{\alpha^3}{3!} + 171\frac{\alpha^4}{4!} + 1552\frac{\alpha^5}{5!} + 16583\frac{\alpha^6}{6!} + \cdots\bigr)$ — sets of fragmented permutations!

{{< marginnote >}}Four exponential powerset families verified via $k!\,[z^k]$: Lah fragmented permutations (OEIS A000262), signed Lah numbers, sets of non-empty binary trees $e^{C(z)-1}$, and iterated sets $e^{e^{z/(1-z)} - 1}$.{{< /marginnote >}}

```js
await show`With[{egf = Function[{f, m}, Table[k! SeriesCoefficient[f, {z, 0, k}], {k, 0, m}]]}, {egf[Exp[z/(1 - z)], 7], egf[Exp[2 z/(1 - 2 z)], 5], egf[Exp[(1 - Sqrt[1 - 4 z])/(2 z) - 1], 6], egf[Exp[Exp[z/(1 - z)] - 1], 6]}]`
```

$$
\begin{aligned}
\bigl\{\text{Lah},\; \text{SignedLah},\; \text{EGF}(e^{C(z)-1}),\; \text{EGF}(e^{e^{z/(1-z)}-1})\bigr\} = {} & \{\{1,1,3,13,73,501,4051,37633\},\{1,2,12,104,1168,16032\},\{1,1,5,43,529,8501,
\\ &\qquad 169021\},\{1,1,4,23,171,1552,16583\}\}
\end{aligned}
$$

### Cycles ($\sim T$) and Symbolic Cycle Decomposition of Permutations

Applying $\sim$ to the list type $\mathcal{L}(\alpha)$ compiles to

$$
[\![ \sim \mathcal{L}(\alpha) ]\!] = \ln\!\left(\frac{1}{1 - \alpha}\right) = \sum_{n=1}^{\infty} \frac{\alpha^n}{n} = \sum_{n=1}^{\infty} (n - 1)!\,\frac{\alpha^n}{n!},
\label{eq:labelled-cycles}
$$

whose $n$-th EGF coefficient is $(n - 1)!$ ($1, 1, 2, 6, 24, 120, 720, \dots$) — the exact number of directed cycles on $n$ labelled elements! Replacing $\alpha$ by $\textbf{boolean}_x$ gives **signed cycles** $\sim \mathcal{L}(\textbf{boolean}_x) \mapsto \ln\frac{1}{1 - (w_0 + w_1)x}$, specializing at $w_0 = w_1 = 1$ to $2^n (n - 1)!$ ($2, 4, 16, 96, 768, 7680, 92160, \dots$).

Composing powerset $2^{\,\cdot}$ with cycle $\sim$ delivers a one-line symbolic proof of Cauchy's fundamental theorem of symmetric groups.

{{< theorem note="Symbolic Cycle Decomposition of Permutations" label="thm:labelled-cycle-decomp" >}}
In the labelled type system $\Gamma$, sets of cycles are canonically isomorphic to permutations:

$$
[\![ 2^{\sim \mathcal{L}(\alpha)} ]\!] = \exp\!\left(\ln\frac{1}{1 - \alpha}\right) = \frac{1}{1 - \alpha} = [\![ \mathcal{L}(\alpha) ]\!].
\label{eq:labelled-cycle-decomp}
$$

Consequently, every permutation of $\{1, \dots, n\}$ decomposes uniquely into a set of disjoint labelled cycles.
{{< /theorem >}}

{{< marginnote >}}Verifying cycle counts $(n-1)!$, signed cycle counts $2^n (n-1)!$, and the symbolic identity $[\![ 2^{\sim\mathcal{L}(z)} ]\!] - [\![ \mathcal{L}(z) ]\!] = 0$.{{< /marginnote >}}

```js
await show`With[{egf = Function[{f, m}, Table[k! SeriesCoefficient[f, {z, 0, k}], {k, 0, m}]]}, {egf[-Log[1 - z], 7], egf[-Log[1 - 2 z], 6], Simplify[Exp[-Log[1 - z]] - 1/(1 - z)]}]`
```

$$
\bigl\{\text{EGF}(\sim\mathcal{L}(z)),\; \text{EGF}(\sim\mathcal{L}(\textbf{boolean}_z)),\; [\![ 2^{\sim\mathcal{L}(z)} ]\!] - [\![ \mathcal{L}(z) ]\!]\bigr\} = \{\{0,1,1,2,6,24,120,720\},\{0,2,4,16,96,768,7680\},0\}
$$

### Derangements ($(-2)^T$): Inclusion–Exclusion in One Exponent

Why does the derangement constructor $(-2)^T$ compile to `ipowerset(T) * lst(T)` $= e^{-[\![ T ]\!]}/(1 - [\![ T ]\!])$? Because every permutation splits uniquely into its **set of fixed points** (type $2^{\alpha}$, EGF $e^\alpha$) paired with a **derangement** (fixed-point-free permutation, type $\mathcal{D}$):

$$
\mathcal{L}(\alpha) \cong 2^\alpha \times \mathcal{D}(\alpha) \implies [\![ \mathcal{D}(\alpha) ]\!] = \frac{[\![ \mathcal{L}(\alpha) ]\!]}{[\![ 2^\alpha ]\!]} = \frac{e^{-\alpha}}{1 - \alpha}.
\label{eq:labelled-derange}
$$

Reading {{< eqref "eq:labelled-derange" >}} under the exponential kernel recovers the **derangement numbers**{{< index "derangements" >}} $D_n = n!\sum_{k=0}^{n}\frac{(-1)^k}{k!}$ (OEIS A000166{{< cite "oeis" >}}): $1, 0, 1, 2, 9, 44, 265, 1854, 14833, 133496, \dots$ — matching our $D_3 = 2$ discovery from forbidden-own-box occupancy in {{< xref "ch:types" "full" >}}! Lifting the exact same constructor to **non-empty lists** $T = \mathcal{L}_+(\alpha)$ yields derangements of non-empty labelled blocks:

$$
[\![ (-2)^{\mathcal{L}_+(\alpha)} ]\!] = \frac{\exp\!\left(-\frac{\alpha}{1 - \alpha}\right)}{1 - \frac{\alpha}{1 - \alpha}} = \frac{1 - \alpha}{1 - 2\alpha}\,e^{-\frac{\alpha}{1 - \alpha}} = 1 + 0\alpha + 1\frac{\alpha^2}{2!} + 8\frac{\alpha^3}{3!} + 69\frac{\alpha^4}{4!} + 704\frac{\alpha^5}{5!} + 8485\frac{\alpha^6}{6!} + \cdots.
$$

{{< marginnote >}}Classical derangements $D_n$ (OEIS A000166) from $(-2)^z = e^{-z}/(1-z)$ alongside derangements of non-empty lists $(-2)^{\mathcal{L}_+(z)}$ yielding $(1, 0, 1, 8, 69, 704, 8485)$.{{< /marginnote >}}

```js
await show`With[{egf = Function[{f, m}, Table[k! SeriesCoefficient[f, {z, 0, k}], {k, 0, m}]]}, {egf[Exp[-z]/(1 - z), 7], egf[((1 - z)/(1 - 2 z)) Exp[-z/(1 - z)], 6]}]`
```

$$
\bigl\{(D_k)_{k=0}^{7},\; \bigl(k!\,[z^k][\![ (-2)^{\mathcal{L}_+(z)} ]\!]\bigr)_{k=0}^{6}\bigr\} = \{\{1,0,1,2,9,44,265,1854\},\{1,0,1,8,69,704,8485\}\}
$$

## Analytic Operators: Pointing, Integration, and Cyclotomic Partial Fractions {#sec:labelled-analytic}

The grammar {{< xref "def:types-grammar" "full" >}} also includes the calculus operators $\partial_z$ and $\int_z$, together with algebraic decomposition (`Apart`):{{< cite "nocentini2018" >}}

1. **Differentiation (pointing and deleting atoms)**: applying $\partial_z$ shifts and weights $[z^n]F(z) \mapsto (n + 1)[z^{n+1}]F(z)$. Iterating three times on the Catalan series yields
   $$\partial_z^3 C(z) = \sum_{n=0}^{\infty} (n + 3)(n + 2)(n + 1)\,C_{n+3}\,z^n = 30 + 336z + 2520z^2 + 15840z^3 + 90090z^4 + \cdots,$$
   while iterating four times on $\mathcal{L}(z) = (1 - z)^{-1}$ gives $\partial_z^4 (1 - z)^{-1} = \frac{24}{(1 - z)^5} = \sum_{n \ge 0} \frac{(n+4)!}{n!} z^n = 24 + 120z + 360z^2 + 840z^3 + 1680z^4 + 3024z^5 + 5040z^6 + \cdots$ (note that dividing by $4! = 24$ recovers the binomial column $\binom{n + 4}{4}$, e.g. $5040/24 = 210 = \binom{10}{4}$!).
2. **Integration (dividing by size)**: integrating from $0$ to $z$ maps $\mathcal{L}(t) = (1 - t)^{-1}$ directly to the cycle logarithm
   $$\int_0^z \frac{dt}{1 - t} = -\ln(1 - z) = [\![ \sim \mathcal{L}(z) ]\!],$$
   (notice how specifying $0 < z < 1$ avoids the principal-branch artifact $-\ln(z - 1) + i\pi$ encountered in naive symbolic integration!), while integrating the Catalan series yields
   $$\int_0^z C(t)\,dt = \sum_{n=0}^{\infty} \frac{C_n}{n + 1}\,z^{n+1} = z + \frac{z^2}{2} + \frac{2z^3}{3} + \frac{5z^4}{4} + \frac{14z^5}{5} + 7z^6 + \frac{132z^7}{7} + \cdots.$$

{{< marginnote >}}Analytic calculus on generating functions: $\partial_z^3 C(z)$, $\partial_z^4 (1-z)^{-1}$, $\int_0^z (1-t)^{-1}\,dt = -\ln(1-z)$, and the term-by-term integral $\int_0^z C(t)\,dt$ through $z^7$.{{< /marginnote >}}

```js
await show`With[{cat = (1 - Sqrt[1 - 4 z])/(2 z)}, {Table[SeriesCoefficient[D[cat, {z, 3}], {z, 0, k}], {k, 0, 5}], Table[SeriesCoefficient[D[1/(1 - z), {z, 4}], {z, 0, k}], {k, 0, 6}], Integrate[1/(1 - t), {t, 0, z}, Assumptions -> 0 < z < 1], Normal[Integrate[Series[cat, {z, 0, 6}], z]]}]`
```

$$
\begin{aligned}
\bigl\{\text{coeff}(\partial_z^3 C),\; \text{coeff}(\partial_z^4(1-z)^{-1}),\; \textstyle\int_0^z (1-t)^{-1}\,dt,\; \text{ser}_7\!\int_0^z C(t)\,dt\bigr\} = {} & \left\{\{30,336,2520,15840,90090,480480\},\{24,120,360,840,1680,3024,5040\}, \right.
\\ &\qquad \left. -\log (1-z),z+\frac{z^2}{2}+\frac{2 z^3}{3}+\frac{5 z^4}{4}+\frac{14 z^5}{5}+ \right.
\\ &\qquad \left. 7 z^6+\frac{132 z^7}{7}\right\}
\end{aligned}
$$

3. **Cyclotomic partial-fraction decomposition of coin change**: Returning to the coin-change series of {{< xref "ch:lists" "full" >}} for denominations $\{1, 5, 10\}$ cents, $\frac{1}{(1 - t)(1 - t^5)(1 - t^{10})}$, rational partial-fraction decomposition (`Apart`) exposes its exact analytic anatomy: a triple pole at $t = 1$ (generating the dominant quadratic term $\frac{n^2}{100}$), a simple pole at $t = -1$, and the fifth and tenth **cyclotomic polynomials** $\Phi_5(t) = 1 + t + t^2 + t^3 + t^4$ (multiplicity $2$) and $\Phi_{10}(t) = 1 - t + t^2 - t^3 + t^4$ (multiplicity $1$), which encode the exact period-$10$ oscillation of the coin-change quasi-polynomial!

{{< marginnote >}}Cyclotomic partial-fraction decomposition (`Apart`) of the $1$¢–$5$¢–$10$¢ coin-change generating function: triple pole at $t = 1$, simple pole at $t = -1$, and cyclotomic denominators $\Phi_5(t)^2$, $\Phi_5(t)$, and $\Phi_{10}(t)$.{{< /marginnote >}}

```js
await show`Apart[1/((1 - t) (1 - t^5) (1 - t^10)), t]`
```

$$
\begin{aligned}
\operatorname{Apart}\!\left[\frac{1}{(1 - t)(1 - t^5)(1 - t^{10})}\right] = {} & -\frac{1}{50 (-1+t)^3}+\frac{13}{100 (-1+t)^2}-\frac{77}{200 (-1+t)}+
\\ &\qquad \frac{1}{40 (1+t)}+\frac{2+t+t^2+2 t^3}{20 \left(1-t+t^2-t^3+t^4\right)}+
\\ &\qquad \frac{t+2 t^2+2 t^3}{10 \left(1+t+t^2+t^3+t^4\right)^2}+\frac{34+41 t+39 t^2+26 t^3}{100 \left(1+t+t^2+t^3+t^4\right)}
\end{aligned}
$$

## Non-Commutative Roots-of-Unity Multisection {#sec:labelled-multisect}

We close Part III with one of the gems of our exploratory notebooks (`Untitled.ipynb`): combining **non-commutative generating functions** with **roots-of-unity multisection**{{< index "multisection" >}} to filter three-digit multiples of $3$ directly out of the generating polynomial of all $1000$ three-digit base-$10$ strings!{{< cite "graham1994,nocentini2018" >}}

{{< proposition note="Roots-of-Unity Multisection Filter" label="prop:labelled-multisect" >}}
Let $r \ge 1$ be an integer and let $\varepsilon = e^{2\pi i / r}$ be a primitive $r$-th root of unity. For any formal power series $F(z) = \sum_{n \ge 0} a_n z^n$ (whose coefficients $a_n$ may lie in any commutative or non-commutative $\mathbb{C}$-algebra), the **$r$-section operator**

$$
\mathcal{M}_r[F](z) := \frac{1}{r}\sum_{j=0}^{r-1} F(z\,\varepsilon^j) = \sum_{m=0}^{\infty} a_{rm}\,z^{rm}
\label{eq:labelled-multisect}
$$

annihilates every term $a_n z^n$ with $r \nmid n$ and preserves every term with $r \mid n$ untouched.
{{< /proposition >}}

{{< proof >}}
By linearity, $[z^n]\mathcal{M}_r[F](z) = a_n \cdot \frac{1}{r}\sum_{j=0}^{r-1} (\varepsilon^n)^j$. If $r \mid n$, then $\varepsilon^n = 1$ and the average equals $\frac{1}{r} \cdot r = 1$. If $r \nmid n$, then $\varepsilon^n \ne 1$ while $(\varepsilon^n)^r = 1$, so the finite geometric sum $\sum_{j=0}^{r-1}(\varepsilon^n)^j = \frac{1 - (\varepsilon^n)^r}{1 - \varepsilon^n} = 0$.
{{< /proof >}}

Now represent all three-digit strings $d_1 d_2 d_3 \in \{0, 1, \dots, 9\}^3$ (from `000` to `999`) by the non-commutative polynomial

$$
F(z) = \Biggl(\sum_{d=0}^{9} o_d\,z^d\Biggr)^{\!3},
$$

where the exponent of $z$ records the **digit sum** $d_1 + d_2 + d_3 \in \{0, 1, \dots, 27\}$. Since $10 \equiv 1 \pmod{3}$, a three-digit integer is divisible by $3$ if and only if its digit sum is divisible by $3$. Applying the $3$-section operator {{< eqref "eq:labelled-multisect" >}} with $\varepsilon = e^{2\pi i / 3}$ (satisfying $1 + \varepsilon + \varepsilon^2 = 0$) filters out *precisely* the $\lfloor 999/3 \rfloor + 1 = 334$ three-digit multiples of $3$ — visible across three projections:

1. **Pure counts** ($o_d \mapsto 1$):
   $$\mathcal{M}_3[F](z)\big|_{o_d = 1} = 1 + 10z^3 + 28z^6 + 55z^9 + 73z^{12} + 73z^{15} + 55z^{18} + 28z^{21} + 10z^{24} + z^{27},$$
   a symmetric unimodal distribution peaking at digit sums $12$ and $15$ ($73$ multiples each) and summing to $1 + 10 + 28 + 55 + 73 + 73 + 55 + 28 + 10 + 1 = 334$!
2. **Commuting digit multisets** ($o_d \mapsto u_d$): at digit sum $24$, $[z^{24}] = 3 u_6 u_9^2 + 6 u_7 u_8 u_9 + u_8^3$ ($3 + 6 + 1 = 10$).
3. **Non-commutative words** (keeping $o_d$ non-commutative): $[z^{24}]$ expands explicitly into all $10$ three-digit multiples of $3$ whose digits sum to $24$:
   $$o_6 o_9^2 + o_7 o_8 o_9 + o_7 o_9 o_8 + o_8 o_7 o_9 + o_8^3 + o_8 o_9 o_7 + o_9 o_6 o_9 + o_9 o_7 o_8 + o_9 o_8 o_7 + o_9^2 o_6,$$
   spelling out `699, 789, 798, 879, 888, 897, 969, 978, 987, 996`!

{{< marginnote >}}Cube roots of unity $1 + \varepsilon + \varepsilon^2 = 0$ and the $3$-section filter $\frac{1}{3}\sum_{j=0}^{2} F(z\varepsilon^j)$ producing the exact symmetric distribution $(1, 10, 28, 55, 73, 73, 55, 28, 10, 1)$ summing to $334$ three-digit multiples of $3$.{{< /marginnote >}}

```js
await show`With[{ep = Exp[2 Pi I/3], f = Function[x, Sum[x^d, {d, 0, 9}]^3]}, With[{m3 = Expand[FullSimplify[Sum[f[z ep^j], {j, 0, 2}]/3]]}, {FullSimplify[1 + ep + ep^2], m3, m3 /. z -> 1}]]`
```

$$
\begin{aligned}
\bigl\{1 + \varepsilon + \varepsilon^2,\; \mathcal{M}_3[F](z)\big|_{o_d=1},\; \mathcal{M}_3[F](1)\big|_{o_d=1}\bigr\} = {} & \left\{0,1+10 z^3+28 z^6+55 z^9+73 z^{12}+73 z^{15}+55 z^{18}+28 z^{21}+10 z^{24}+ \right.
\\ &\qquad \left. z^{27},334\right\}
\end{aligned}
$$

{{< marginnote >}}Digit-sum $24$ slice of $\mathcal{M}_3[F](z)$: all $10$ explicit non-commutative three-digit multiples of $3$ (`699` through `996`) beside the commuting multiset polynomial $3 u_6 u_9^2 + 6 u_7 u_8 u_9 + u_8^3$.{{< /marginnote >}}

```js
await show`With[{p = Sum[Subscript[u, d] z^d, {d, 0, 9}]^3, w24 = Plus @@ (CenterDot @@ (Subscript[o, #] & /@ #) & /@ Select[Tuples[Range[0, 9], 3], Total[#] == 24 &])}, {w24, Expand[Coefficient[p, z, 24]]}]`
```

$$
\begin{aligned}
\bigl\{[z^{24}]_{\text{uu}}\,\mathcal{M}_3[F](z),\; [z^{24}]_{\text{ul}}\,\mathcal{M}_3[F](z)\bigr\} = {} & \left\{o_6\cdot o_9\cdot o_9+o_7\cdot o_8\cdot o_9+o_7\cdot o_9\cdot o_8+ \right.
\\ &\qquad \left. o_8\cdot o_7\cdot o_9+o_8\cdot o_8\cdot o_8+o_8\cdot o_9\cdot o_7+ \right.
\\ &\qquad \left. o_9\cdot o_6\cdot o_9+o_9\cdot o_7\cdot o_8+o_9\cdot o_8\cdot o_7+ \right.
\\ &\qquad \left. o_9\cdot o_9\cdot o_6,u_8^3+6 u_7 u_8 u_9+3 u_6 u_9^2\right\}
\end{aligned}
$$

{{< fig src="images/simulation-methods/labelled-multisect.svg" label="fig:labelled-multisect" alt="Two-panel figure. Left: unit circle in the complex plane highlighting the three cube roots of unity 1, epsilon = exp(2*pi*i/3), and epsilon^2 = exp(4*pi*i/3) forming an equilateral triangle whose vertices sum to 0. Right: symmetric bar chart of the 334 three-digit multiples of 3 grouped by digit sum 0, 3, 6, 9, 12, 15, 18, 21, 24, 27 with heights 1, 10, 28, 55, 73, 73, 55, 28, 10, 1." short="Cube roots of unity and digit-sum distribution of three-digit multiples of 3" >}}Left: the cube roots of unity $1, \varepsilon, \varepsilon^2$ on the complex unit circle cancel all non-multiples of $3$ via $1 + \varepsilon + \varepsilon^2 = 0$. Right: the resulting $3$-section of $(\sum_{d=0}^9 z^d)^3$ yields the symmetric distribution $(1, 10, 28, 55, 73, 73, 55, 28, 10, 1)$ of all $334$ three-digit multiples of $3$ by digit sum. Computed and drawn by the Wolfram kernel.{{< /fig >}}

## Beyond the Notebooks {#sec:labelled-beyond}

With labelled sets, cycles, derangements, calculus, and multisection in place, our set-based type system closes the circle back to Parts I and II of this monograph. Notice how every pillar we studied is a facet of one unified symbolic algebra: Stirling numbers of the second kind ({{< xref "ch:fdiff" "full" >}}, {{< xref "ch:catstir" "full" >}}) are simply the labelled set-of-non-empty-sets constructor $2^{\mathcal{L}_{\text{set}+}(z)} \mapsto \exp(e^z - 1)$ whose exponential Riordan matrix is $\mathcal{R}_{\text{exp}}(1, e^z - 1)$! Similarly, the signed Stirling numbers of the first kind arise from $2^{u \sim\mathcal{L}(z)} = (1 - z)^{-u}$, counting permutations by their number of cycles, while the Touchard polynomials $T_n(\alpha)$ of {{< xref "ch:pascal" "full" >}} are the EGF coefficients of $\exp(\alpha(e^z - 1))$.{{< cite "flajolet2009,barry2016" >}} {{< xref "app:toolkit" "full" >}} gathers every reusable pure Wolfram Language operator built across Chapters 1–11 into a single reference toolkit.

## Exercises {#sec:labelled-exercises}

1. **Bell numbers from iterated sets.** Show that the type $2^{\text{set}_+(\alpha)}$ — where $\text{set}_+(\alpha)$ has EGF $e^\alpha - 1$ (non-empty labelled sets) — compiles to $\exp(e^\alpha - 1)$, whose exponential coefficients are the Bell numbers $B_n = (1, 1, 2, 5, 15, 52, 203, \dots)$ previously encountered via $e^{\mathcal{P}}$ in {{< xref "ch:pascal" "full" >}}.

{{< details summary="Solution" >}}
Since $[\![ \text{set}_+(\alpha) ]\!] = e^\alpha - 1$ has zero constant term, the powerset constructor gives $[\![ 2^{\text{set}_+(\alpha)} ]\!] = \exp(e^\alpha - 1) = \sum_{k=0}^{\infty}\frac{(e^\alpha - 1)^k}{k!} = \sum_{n=0}^{\infty}\left(\sum_{k=0}^{n}\left\{n \atop k\right\}\right)\frac{\alpha^n}{n!} = \sum_{n=0}^{\infty} B_n \frac{\alpha^n}{n!}$.
{{< /details >}}

2. **Involution EGF.** An involution is a permutation whose cycles all have length $1$ or $2$. Write its specification using $2^{\,\cdot}$ and prove its EGF is $\exp(z + \frac{z^2}{2})$, with coefficients $1, 1, 2, 4, 10, 26, 76, \dots$ (OEIS A000085).

{{< details summary="Solution" >}}
A $1$-cycle has EGF $z$ and a $2$-cycle has EGF $\frac{z^2}{2}$ (a single cycle of length $2$ has $(2-1)! = 1$ orientation). A set of cycles of length $1$ or $2$ therefore has EGF $\exp(z + \frac{z^2}{2})$. Expanding gives $1 + z + 2\frac{z^2}{2!} + 4\frac{z^3}{3!} + 10\frac{z^4}{4!} + 26\frac{z^5}{5!} + 76\frac{z^6}{6!} + \cdots$.
{{< /details >}}

3. **Divisibility by $9$ via $9$-section.** Apply {{< xref "prop:labelled-multisect" "full" >}} with $r = 9$ to $F(z) = \bigl(\sum_{d=0}^9 z^d\bigr)^3$ to count the three-digit multiples of $9$ (`000` through `999`) grouped by digit sum ($0, 9, 18, 27$), and verify that the total is $1 + 55 + 55 + 1 = 112$.

{{< details summary="Solution" >}}
Every multiple of $9$ is a multiple of $3$, so $\mathcal{M}_9[F](z)$ simply keeps every third term of $\mathcal{M}_3[F](z)$: $z^0$ (coeff $1$), $z^9$ (coeff $55$), $z^{18}$ (coeff $55$), and $z^{27}$ (coeff $1$). Their sum is $1 + 55 + 55 + 1 = 112 = \lfloor 999/9 \rfloor + 1$.
{{< /details >}}
