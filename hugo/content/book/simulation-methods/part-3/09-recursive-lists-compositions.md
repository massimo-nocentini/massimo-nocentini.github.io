---
title: "Recursive List Types, Coin Change, and Integer Compositions"
linkTitle: "Lists, Coins & Compositions"
weight: 20
label: "ch:lists"
---

{{< newthought "Linear types live in finitely many boxes" />}}; the moment we unlock the recursion combinator $\textbf{rec}\,L.\,\Phi(L)$ from {{< xref "def:types-grammar" "full" >}}, we step into *countably many* boxes and watch rational generating functions emerge automatically from one-line algebraic specifications.{{< cite "burge1975,flajolet2009" >}} In this chapter we compile lists $\mathcal{L}(a)$ and non-empty lists $\mathcal{L}_+(a)$, trace the fourfold occupancy dispatch across optional-truth lists, positive naturals, and binary words, enumerate all $31$ ways to change $42$¢ and verify all $292$ ways to change one dollar, derive integer compositions from a single nested non-empty list type, and conclude with a brief remark on finite truncation for uniform random variables.{{< cite "nocentini2018" >}}

## Algebraic Recursion and List Types {#sec:lists-recursion}

Suppose a box may either be empty ($\textbf{unit}$) or hold one element of type $a$ followed recursively by another box of the exact same shape. In our type grammar $\Gamma$, this self-similar specification writes itself in one line.

{{< definition note="List and Non-Empty List Types" label="def:lists-def" >}}
For any type $a \in \Gamma$ with fresh recursion variable $L \in \mathcal{V}$ (and assuming $[z^0][\![ a ]\!] = 0$ so that the recursion is well-founded in $\mathbb{Z}[[z]]$), define the **list**{{< index "list type" >}} and **non-empty list**{{< index "non-empty list type" >}} constructors by

$$
\begin{aligned}
\mathcal{L}(a) &:= \textbf{rec}\,L.\,\bigl(\textbf{unit} \cup (a \times L)\bigr), & [\![ \mathcal{L}(a) ]\!] &= \frac{1}{1 - [\![ a ]\!]}, \\
\mathcal{L}_+(a) &:= \textbf{rec}\,L.\,\bigl(a \cup (a \times L)\bigr), & [\![ \mathcal{L}_+(a) ]\!] &= \frac{[\![ a ]\!]}{1 - [\![ a ]\!]}.
\end{aligned}
\label{eq:lists-def}
$$
{{< /definition >}}

Indeed, applying the semantic rules of {{< xref "def:types-semantics" "full" >}} transforms $\mathcal{L}(a)$ into the linear fixed-point equation $L = 1 + [\![ a ]\!]\,L$, whose unique formal power-series solution is $L = (1 - [\![ a ]\!])^{-1} = \sum_{n \ge 0} [\![ a ]\!]^n$; similarly, $L_+ = [\![ a ]\!] + [\![ a ]\!]\,L_+$ solves to $L_+ = [\![ a ]\!](1 - [\![ a ]\!])^{-1} = \sum_{n \ge 1} [\![ a ]\!]^n = [\![ a ]\!]\cdot[\![ \mathcal{L}(a) ]\!]$. In Flajolet–Sedgewick notation, $\mathcal{L}$ is the **sequence construction** $\operatorname{Seq}$ and $\mathcal{L}_+$ is $\operatorname{Seq}_{\ge 1}$.{{< cite "flajolet2009" >}}

{{< marginnote >}}Solving the linear fixed-point equations for $\mathcal{L}(\alpha_z)$ and $\mathcal{L}_+(\alpha_z)$ and expanding both series through $O(z^6)$.{{< /marginnote >}}

```js
await show`{First[l /. Solve[l == 1 + \[Alpha] z l, l]], Normal[Series[1/(1 - \[Alpha] z), {z, 0, 5}]], First[lp /. Solve[lp == \[Alpha] z + \[Alpha] z lp, lp]], Normal[Series[(\[Alpha] z)/(1 - \[Alpha] z), {z, 0, 5}]]}`
```

$$
\begin{aligned}
\bigl\{[\![ \mathcal{L}(\alpha_z) ]\!],\; \text{ser}_5[\![ \mathcal{L}(\alpha_z) ]\!],\; [\![ \mathcal{L}_+(\alpha_z) ]\!],\; \text{ser}_5[\![ \mathcal{L}_+(\alpha_z) ]\!]\bigr\} = {} & \left\{\frac{1}{1-z \alpha },1+z \alpha +z^2 \alpha ^2+z^3 \alpha ^3+ \right.
\\ &\qquad \left. z^4 \alpha ^4+z^5 \alpha ^5,-\frac{z \alpha }{-1+z \alpha },z \alpha + \right.
\\ &\qquad \left. z^2 \alpha ^2+z^3 \alpha ^3+z^4 \alpha ^4+z^5 \alpha ^5\right\}
\end{aligned}
$$

## Fourfold Enumerations of Fundamental List Types {#sec:lists-fourfold}

Feeding the linear building blocks of {{< xref "ch:types" "full" >}} into $\mathcal{L}$ immediately generates three classical combinatorial families, each illuminated by the fourfold occupancy dispatch.

### Optional-Truth Lists: $\mathcal{L}((\textbf{maybe}\,\textbf{truth})_z)$

Placing an optional truth value into every cell of a list gives

$$
[\![ \mathcal{L}((\textbf{maybe}\,\textbf{truth})_z) ]\!] = \frac{1}{1 - (w_1 + \sqcup)z} = \sum_{n=0}^{\infty} (w_1 + \sqcup)^n z^n.
\label{eq:lists-maybe-truth}
$$

- *Unlike objects in unlike boxes*: at degree $n$, we obtain all $2^n$ non-commuting words over $\{w_1, \sqcup\}$ — for $n = 2$, $w_1^2 + w_1 \sqcup + \sqcup w_1 + \sqcup^2$; for $n = 3$, all $8$ three-cell occupancy words.
- *Unlike objects in like boxes*: commuting $w_1$ and $\sqcup$ collapses the words into the binomial expansion $\sum_{k=0}^{n} \binom{n}{k} w_1^k \sqcup^{n-k}$.
- *Like objects in unlike boxes*: identical to *unlike/unlike* with $w_1 \mapsto \bullet$.
- *Like objects in like boxes*: erasing $\sqcup \mapsto 1$ and setting $w_1 \mapsto \circ$ yields $\frac{1}{1 - (\circ + 1)z} = \sum_{n \ge 0}(\circ + 1)^n z^n$.

### Positive Naturals: $\textbf{nat}_+ = \mathcal{L}(\textbf{truth}_z) \times \mathcal{L}(\textbf{falsehood}_z)$

Concatenating a list of truths with a list of falsehoods defines the natural-number type

$$
\textbf{nat}_+ := \mathcal{L}(\textbf{truth}_z) \times \mathcal{L}(\textbf{falsehood}_z), \qquad
[\![ \textbf{nat}_+ ]\!] = \frac{1}{(1 - w_1 z)(1 - w_0 z)}.
\label{eq:lists-nat}
$$

Here a striking simplification occurs in the fourfold dispatch: because the empty-cell symbol $\sqcup$ does **not** appear, and because every factor of $\mathcal{L}(\textbf{truth}_z)$ strictly precedes every factor of $\mathcal{L}(\textbf{falsehood}_z)$ in the Cartesian product, the $n$-th coefficient in *both* `unlike/unlike` and `unlike/like` contains the exact same $n + 1$ terms

$$
[z^n][\![ \textbf{nat}_+ ]\!] = \sum_{k=0}^{n} w_1^k w_0^{n-k} = w_0^n + w_1 w_0^{n-1} + \cdots + w_1^{n-1} w_0 + w_1^n.
$$

Likewise, *both* `like/unlike` and `like/like` collapse to $\frac{1}{(1 - \bullet z)^2} = \sum_{n \ge 0} (n + 1)\bullet^n z^n$, counting the $n + 1$ ways to split $n$ indistinguishable tokens into two ordered piles!

{{< marginnote >}}Series expansion of $\textbf{nat}_+ = \mathcal{L}(\textbf{truth}_z) \times \mathcal{L}(\textbf{falsehood}_z)$ through $O(z^5)$ in multivariate form and specialized at $w_0 = w_1 = 1$, recovering $(1, 2, 3, 4, 5, 6)$.{{< /marginnote >}}

```js
await show`With[{nat = 1/((1 - Subscript[w, 1] z) (1 - Subscript[w, 0] z))}, {Table[Expand[SeriesCoefficient[nat, {z, 0, k}]], {k, 0, 4}], CoefficientList[Series[nat /. {Subscript[w, 0] -> 1, Subscript[w, 1] -> 1}, {z, 0, 5}], z]}]`
```

$$
\begin{aligned}
\bigl\{\bigl([z^k][\![ \textbf{nat}_+ ]\!]\bigr)_{k=0}^{4},\; \bigl([z^k][\![ \textbf{nat}_+ ]\!]\big|_{w_0=w_1=1}\bigr)_{k=0}^{5}\bigr\} = {} & \left\{\left\{1,w_0+w_1,w_0^2+w_0 w_1+w_1^2,w_0^3+w_0^2 w_1+w_0 w_1^2+w_1^3,w_0^4+w_0^3 w_1+w_0^2 w_1^2+w_0 w_1^3+w_1^4\right\}, \right.
\\ &\qquad \left. \{1,2,3,4,5,6\}\right\}
\end{aligned}
$$

### Binary Words: $\mathcal{L}(\textbf{boolean}_z)$

Interleaving truths and falsehoods freely in every cell gives the binary-word type $\mathcal{L}(\textbf{boolean}_z)$:

$$
[\![ \mathcal{L}(\textbf{boolean}_z) ]\!] = \frac{1}{1 - (w_0 + w_1)z}.
\label{eq:lists-boolean}
$$

Across the fourfold dispatch, {{< eqref "eq:lists-boolean" >}} unfolds three pillars of elementary combinatorics:

1. *Unlike/unlike*: all $2^n$ binary strings of length $n$ over $\{w_0, w_1\}$ (for $n = 3$, $w_0^3 + w_0^2 w_1 + w_0 w_1 w_0 + w_0 w_1^2 + w_1 w_0^2 + w_1 w_0 w_1 + w_1^2 w_0 + w_1^3$).
2. *Unlike/like*: commuting $w_0, w_1$ yields $\sum_{n \ge 0} (w_0 + w_1)^n z^n = \sum_{n \ge 0} z^n \sum_{k=0}^{n} \binom{n}{k} w_0^{n-k} w_1^k$, recovering every row of **Pascal's triangle** ({{< xref "ch:pascal" "full" >}})!
3. *Like/unlike* and *like/like*: collapsing $w_0, w_1 \mapsto \circ$ yields $\frac{1}{1 - 2\circ z} = \sum_{n \ge 0} 2^n \circ^n z^n$, counting the $2^n$ binary words of length $n$.

{{< marginnote >}}Binary words $\mathcal{L}(\textbf{boolean}_z)$ at degree $3$: all $8$ non-commutative words over $\{w_0, w_1\}$ (via `CenterDot`) beside the commuting Pascal row $(w_0 + w_1)^3$ and total counts $2^n$ ($0 \le n \le 6$).{{< /marginnote >}}

```js
await show`With[{nc = Function[{f, g}, Expand[Distribute[CenterDot[f, g], Plus, CenterDot]] //. {CenterDot[a___, CenterDot[b__], c___] :> CenterDot[a, b, c], CenterDot[a___, Times[k_, b__], c___] /; FreeQ[k, Subscript | CenterDot] :> k CenterDot[a, Times[b], c], CenterDot[a___, k_, c___] /; FreeQ[k, Subscript | CenterDot] :> k CenterDot[a, c], CenterDot[x_] :> x, CenterDot[] :> 1}], a = Subscript[w, 0] + Subscript[w, 1]}, {Fold[nc, 1, {a, a, a}], Expand[a^3], Table[2^k, {k, 0, 6}]}]`
```

$$
\begin{aligned}
\bigl\{[z^3]_{\text{uu}}[\![ \mathcal{L}(\textbf{boolean}_z) ]\!],\; (w_0 + w_1)^3,\; (2^k)_{k=0}^{6}\bigr\} = {} & \left\{w_0\cdot w_0\cdot w_0+w_0\cdot w_0\cdot w_1+w_0\cdot w_1\cdot w_0+ \right.
\\ &\qquad \left. w_0\cdot w_1\cdot w_1+w_1\cdot w_0\cdot w_0+w_1\cdot w_0\cdot w_1+ \right.
\\ &\qquad \left. w_1\cdot w_1\cdot w_0+w_1\cdot w_1\cdot w_1,w_0^3+3 w_0^2 w_1+3 w_0 w_1^2+w_1^3, \right.
\\ &\qquad \left. \{1,2,4,8,16,32,64\}\right\}
\end{aligned}
$$

## Coin Change and Unbounded Power Partitions {#sec:lists-coins}

What happens when we replace the bounded $0/1$ factors $(1 + u_d z^d)$ of {{< xref "ch:types" "full" >}} by unbounded lists $\mathcal{L}(u_d z^d)$? We obtain **unbounded integer partitions** into parts drawn from a prescribed set of denominations — epitomized by George Pólya's classic dollar-change problem.{{< cite "graham1994,wilf2006" >}}

{{< example note="Making Change for 42¢ and One Dollar" label="ex:lists-coins" >}}
With US coin denominations $\{1, 5, 10, 25, 50\}$ cents tracked by commuting markers $u_1, u_5, u_{10}, u_{25}, u_{50}$, the set of all coin multisets is the Cartesian product of five lists:

$$
\mathcal{C}_{\text{US}} := \mathcal{L}(u_1 z) \times \mathcal{L}(u_5 z^5) \times \mathcal{L}(u_{10} z^{10}) \times \mathcal{L}(u_{25} z^{25}) \times \mathcal{L}(u_{50} z^{50}),
$$

with generating function

$$
[\![ \mathcal{C}_{\text{US}} ]\!] = \frac{1}{(1 - u_1 z)(1 - u_5 z^5)(1 - u_{10} z^{10})(1 - u_{25} z^{25})(1 - u_{50} z^{50})}.
\label{eq:lists-coins}
$$

Extracting $[z^{42}][\![ \mathcal{C}_{\text{US}} ]\!]$ in the *unlike/like* regime yields a sum of exactly **$31$ monomials** — one for every possible way to change $42$¢:

$$
\begin{aligned}
[z^{42}][\![ \mathcal{C}_{\text{US}} ]\!] &= u_1^{42} + u_1^{37} u_5 + u_1^{32} u_{10} + u_1^{32} u_5^2 + u_1^{27} u_{10} u_5 + u_1^{27} u_5^3 + u_1^{22} u_{10}^2 + u_1^{22} u_{10} u_5^2 + u_1^{22} u_5^4 \\
&\quad + u_1^{17} u_{10}^2 u_5 + u_1^{17} u_{10} u_5^3 + u_1^{17} u_{25} + u_1^{17} u_5^5 + u_1^{12} u_{10}^3 + u_1^{12} u_{10}^2 u_5^2 + u_1^{12} u_{10} u_5^4 \\
&\quad + u_1^{12} u_{25} u_5 + u_1^{12} u_5^6 + u_1^{7} u_{10}^3 u_5 + u_1^{7} u_{10}^2 u_5^3 + u_1^{7} u_{10} u_{25} + u_1^{7} u_{10} u_5^5 + u_1^{7} u_{25} u_5^2 \\
&\quad + u_1^{7} u_5^7 + u_1^{2} u_{10}^4 + u_1^{2} u_{10}^3 u_5^2 + u_1^{2} u_{10}^2 u_5^4 + u_1^{2} u_{10} u_{25} u_5 + u_1^{2} u_{10} u_5^6 + u_1^{2} u_{25} u_5^3 + u_1^{2} u_5^8.
\end{aligned}
$$

Each monomial is a human-readable receipt: $u_1^{12} u_5 u_{25}$, for instance, certifies $12(1) + 1(5) + 1(25) = 42$ cents. Setting $u_1 = u_5 = u_{10} = u_{25} = u_{50} = 1$ collapses the generating function to the pure counting series, and extracting $[z^{100}]$ proves that one dollar ($100$¢) can be changed in exactly **$292$ ways** (using coins up to $50$¢).
{{< /example >}}

{{< marginnote >}}Verifying the coin-change generating function {{< eqref "eq:lists-coins" >}}: exact counts at $42$¢ ($31$ ways) and $100$¢ ($292$ ways), confirmation that the monomial $u_1^{12} u_5 u_{25}$ appears with coefficient $1$ in $[z^{42}]$, and the complete $6$-term multivariate expansion for $17$¢.{{< /marginnote >}}

```js
await show`With[{gf = 1/((1 - Subscript[u, 1] z) (1 - Subscript[u, 5] z^5) (1 - Subscript[u, 10] z^10) (1 - Subscript[u, 25] z^25) (1 - Subscript[u, 50] z^50)), gf1 = 1/((1 - z) (1 - z^5) (1 - z^10) (1 - z^25) (1 - z^50))}, {SeriesCoefficient[gf1, {z, 0, 42}], SeriesCoefficient[gf1, {z, 0, 100}], Coefficient[SeriesCoefficient[gf, {z, 0, 42}], Subscript[u, 1]^12 Subscript[u, 5] Subscript[u, 25]], Expand[SeriesCoefficient[gf, {z, 0, 17}]]}]`
```

$$
\bigl\{[z^{42}]C_{\text{US}},\; [z^{100}]C_{\text{US}},\; [z^{42} u_1^{12} u_5 u_{25}][\![ \mathcal{C}_{\text{US}} ]\!],\; [z^{17}][\![ \mathcal{C}_{\text{US}} ]\!]\bigr\} = \left\{31,292,1,u_1^{17}+u_1^{12} u_5+u_1^7 u_5^2+u_1^2 u_5^3+u_1^7 u_{10}+u_1^2 u_5 u_{10}\right\}
$$

Replacing coin denominations by four powers $\{b^0, b^1, b^2, b^3\}$ of a base $b \in \{2, 3, 5\}$ gives the unbounded counterpart of {{< xref "ex:types-powers" "full" >}}:

$$
[\![ \mathcal{P}_b^{\infty} ]\!] = \prod_{i=0}^{3} \frac{1}{1 - \circ_{b^i} z^{b^i}}.
\label{eq:lists-power-part}
$$

For $b = 2$, $[z^n]$ enumerates partitions of $n$ into powers of $2$ up to $8$ (the beginning of the binary partition sequence OEIS A018819:{{< cite "oeis" >}} $1, 1, 2, 2, 4, 4, 6, 6, \dots$); for $b = 5$, $[z^9] = \circ_1^9 + \circ_1^4 \circ_5$ exhibits both representations $9 = 9 \cdot 1$ and $9 = 4 \cdot 1 + 5$.

{{< marginnote >}}Unbounded power partitions {{< eqref "eq:lists-power-part" >}}: explicit decompositions of $n = 0, \dots, 6$ into powers of $2$, and of $n = 9$ into powers of $5$ ($\circ_1^9 + \circ_1^4 \circ_5$).{{< /marginnote >}}

```js
await show`With[{pp = Function[b, 1/Product[1 - Subscript[c, b^i] z^(b^i), {i, 0, 3}]]}, {Table[Expand[SeriesCoefficient[pp[2], {z, 0, k}]], {k, 0, 6}], Expand[SeriesCoefficient[pp[5], {z, 0, 9}]]}]`
```

$$
\begin{aligned}
\bigl\{\bigl([z^k][\![ \mathcal{P}_2^\infty ]\!]\bigr)_{k=0}^{6},\; [z^9][\![ \mathcal{P}_5^\infty ]\!]\bigr\} = {} & \left\{\left\{1,c_1,c_1^2+c_2,c_1^3+c_1 c_2,c_1^4+c_1^2 c_2+c_2^2+c_4,c_1^5+c_1^3 c_2+c_1 c_2^2+c_1 c_4,c_1^6+c_1^4 c_2+c_1^2 c_2^2+c_2^3+c_1^2 c_4+c_2 c_4\right\}, \right.
\\ &\qquad \left. c_1^9+c_1^4 c_5\right\}
\end{aligned}
$$

{{< fig src="images/simulation-methods/lists-coins.svg" label="fig:lists-coins" alt="Two side-by-side panels. Left: step-like growth curve of the number of ways to make change for 0 to 100 cents using US coins (1, 5, 10, 25, 50 cents), with annotated callouts at 42 cents (31 ways) and 100 cents (292 ways). Right: log-scale comparison of coin-change growth versus the exponential integer-composition count 2^(n-1) for n from 1 to 15." short="US coin-change counts up to $1.00 and integer compositions" >}}Left: exact number of ways $[z^n][(1-z)(1-z^5)(1-z^{10})(1-z^{25})(1-z^{50})]^{-1}$ to make change for $n = 0, \dots, 100$ cents, highlighting the $31$ ways at $42$¢ and $292$ ways at $1.00. Right: contrast between polynomial-growth unordered partitions (coin change) and exponential-growth ordered integer compositions $2^{n-1}$. Computed and drawn by the Wolfram kernel.{{< /fig >}}

## Integer Compositions via Nested Non-Empty Lists {#sec:lists-compositions}

Whereas coin change enumerates *unordered* partitions (each denomination sits in its own list factor), an **integer composition**{{< index "integer composition" >}} of $n$ is an *ordered* tuple $(p_1, p_2, \dots, p_k)$ of positive integers summing to $n$. How do we express "a non-empty sequence of non-empty blocks of units, with a delimiter after each block" in $\Gamma$? Nest $\mathcal{L}_+$ inside $\mathcal{L}_+$ and place $\textbf{falsehood}$ ($w_0$) as the block separator!

{{< theorem note="Generating Function and Enumeration of Integer Compositions" label="thm:lists-compositions" >}}
Define the composition type

$$
\mathcal{K} := \mathcal{L}_+\bigl(\mathcal{L}_+(\textbf{truth}_z) \times \textbf{falsehood}\bigr).
\label{eq:lists-comp-type}
$$

Then its commuting generating function is

$$
[\![ \mathcal{K} ]\!] = \frac{w_0 w_1 z}{1 - (1 + w_0) w_1 z} = \sum_{n=1}^{\infty} w_1^n z^n \sum_{k=1}^{n} \binom{n - 1}{k - 1} w_0^k.
\label{eq:lists-comp-gf}
$$

In particular:

1. In the *unlike/like* regime, $[z^n w_1^n w_0^k][\![ \mathcal{K} ]\!] = \binom{n - 1}{k - 1}$ counts the compositions of $n$ into exactly $k$ parts, and setting $w_0 = w_1 = 1$ yields $\sum_{k=1}^{n} \binom{n - 1}{k - 1} = 2^{n-1}$ total compositions of $n$.
2. In the *unlike/unlike* regime (expanding the non-commutative nested block product directly, without commuting $w_0$ and $w_1$), each composition $(p_1, \dots, p_k)$ of $n$ appears uniquely as the explicit word $w_1^{p_1} w_0 w_1^{p_2} w_0 \cdots w_1^{p_k} w_0$.
{{< /theorem >}}

{{< proof >}}
By {{< xref "def:lists-def" "full" >}}, each single part followed by its delimiter has generating function $[\![ \mathcal{L}_+(\textbf{truth}_z) \times \textbf{falsehood} ]\!] = \frac{w_1 z}{1 - w_1 z}\,w_0$. Applying $\mathcal{L}_+$ a second time yields

$$
[\![ \mathcal{K} ]\!] = \frac{\frac{w_0 w_1 z}{1 - w_1 z}}{1 - \frac{w_0 w_1 z}{1 - w_1 z}} = \frac{w_0 w_1 z}{1 - w_1 z - w_0 w_1 z} = \frac{w_0 w_1 z}{1 - (1 + w_0)w_1 z}.
$$

Expanding the geometric series gives

$$
[\![ \mathcal{K} ]\!] = w_0 w_1 z \sum_{m=0}^{\infty} (1 + w_0)^m w_1^m z^m = \sum_{n=1}^{\infty} w_1^n z^n \sum_{j=0}^{n-1} \binom{n - 1}{j} w_0^{j+1} = \sum_{n=1}^{\infty} w_1^n z^n \sum_{k=1}^{n} \binom{n - 1}{k - 1} w_0^k.
$$

In the non-commutative algebra, each block $B = \bigl(\sum_{p \ge 1} w_1^p z^p\bigr) w_0$ terminates with a unique $w_0$, so the $k$-fold non-commutative power $B^k$ produces the exact sum of all $w_1^{p_1} w_0 \cdots w_1^{p_k} w_0$ over $p_1, \dots, p_k \ge 1$ with $\sum p_j = n$.
{{< /proof >}}

{{< remark note="Order of Simplification in Non-Commutative Expansion" label="rem:lists-nc-order" >}}
Notice a subtle algebraic point illustrated by the original notebook `lists-types.ipynb`.{{< cite "nocentini2018" >}} If one simplifies the rational fraction $\frac{\frac{w_1 z}{1 - w_1 z} w_0}{1 - \frac{w_1 z}{1 - w_1 z} w_0}$ to $\frac{w_1 w_0 z}{1 - w_1 z - w_1 w_0 z}$ *before* declaring $w_0, w_1$ non-commutative, then expanding $(w_1 w_0 z)\bigl(1 - (w_1 + w_1 w_0)z\bigr)^{-1}$ puts the delimiter $w_0$ *after the first $w_1$* rather than at the end of each block — yielding at $z^3$ the four words $w_1 w_0 w_1^2 + w_1 w_0 w_1^2 w_0 + w_1 w_0 w_1 w_0 w_1 + w_1 w_0 w_1 w_0 w_1 w_0$. Both expansions enumerate all $2^{n-1}$ compositions bijectively (one shifts the trailing $w_0$ to the left of the trailing run), but keeping multiplication strictly non-commutative *before* cancellation yields the cleaner block-delimited form $w_1^{p_1} w_0 \cdots w_1^{p_k} w_0$.
{{< /remark >}}

{{< marginnote >}}Commuting composition generating function {{< eqref "eq:lists-comp-gf" >}}: verifying the Pascal coefficients $\binom{n-1}{k-1}$ for $n = 1, \dots, 4$ and the total composition counts $2^{n-1}$ for $n = 1, \dots, 7$.{{< /marginnote >}}

```js
await show`With[{kGF = (Subscript[w, 0] Subscript[w, 1] z)/(1 - (1 + Subscript[w, 0]) Subscript[w, 1] z)}, {Table[Expand[SeriesCoefficient[kGF, {z, 0, n}]], {n, 1, 4}], Table[SeriesCoefficient[kGF /. {Subscript[w, 0] -> 1, Subscript[w, 1] -> 1}, {z, 0, n}], {n, 1, 7}]}]`
```

$$
\begin{aligned}
\bigl\{\bigl([z^n][\![ \mathcal{K} ]\!]\bigr)_{n=1}^{4},\; \bigl([z^n][\![ \mathcal{K} ]\!]\big|_{w_0=w_1=1}\bigr)_{n=1}^{7}\bigr\} = {} & \left\{\left\{w_0 w_1,w_0 w_1^2+w_0^2 w_1^2,w_0 w_1^3+2 w_0^2 w_1^3+w_0^3 w_1^3,w_0 w_1^4+3 w_0^2 w_1^4+3 w_0^3 w_1^4+w_0^4 w_1^4\right\}, \right.
\\ &\qquad \left. \{1,2,4,8,16,32,64\}\right\}
\end{aligned}
$$

{{< marginnote >}}Non-commutative block expansion of $\mathcal{K} = \mathcal{L}_+(\mathcal{L}_+(\textbf{truth}_z)\times\textbf{falsehood})$ at $n = 3$: the four words $w_1^3 w_0$, $w_1^2 w_0 w_1 w_0$, $w_1 w_0 w_1^2 w_0$, and $w_1 w_0 w_1 w_0 w_1 w_0$ read directly as the compositions $3$, $2+1$, $1+2$, and $1+1+1$.{{< /marginnote >}}

```js
await show`With[{nc = Function[{f, g}, Expand[Distribute[CenterDot[f, g], Plus, CenterDot]] //. {CenterDot[a___, CenterDot[b__], c___] :> CenterDot[a, b, c], CenterDot[a___, Times[k_, b__], c___] /; FreeQ[k, Subscript | CenterDot] :> k CenterDot[a, Times[b], c], CenterDot[a___, k_, c___] /; FreeQ[k, Subscript | CenterDot] :> k CenterDot[a, c], CenterDot[x_] :> x, CenterDot[] :> 1}], blk = z CenterDot[Subscript[w, 1], Subscript[w, 0]] + z^2 CenterDot[Subscript[w, 1], Subscript[w, 1], Subscript[w, 0]] + z^3 CenterDot[Subscript[w, 1], Subscript[w, 1], Subscript[w, 1], Subscript[w, 0]]}, Coefficient[blk + nc[blk, blk] + nc[nc[blk, blk], blk], z, 3]]`
```

$$
\begin{aligned}
[z^3]_{\text{uu}}\,[\![ \mathcal{L}_+(\mathcal{L}_+(\textbf{truth}_z) \times \textbf{falsehood}) ]\!] = {} & w_1\cdot w_1\cdot w_1\cdot w_0+w_1\cdot w_0\cdot w_1\cdot w_1\cdot w_0+
\\ &\qquad w_1\cdot w_1\cdot w_0\cdot w_1\cdot w_0+w_1\cdot w_0\cdot w_1\cdot w_0\cdot w_1\cdot w_0
\end{aligned}
$$

## Remark: Finite Uniform Random Variables and Truncation {#sec:lists-uniform}

Probability generating functions (PGFs) look deceptively close to combinatorial ordinary generating functions, yet they carry one extra normalization constraint: a valid PGF $P(x) = \sum_{k \ge 0} \mathbb{P}(X = k) x^k$ must satisfy $P(1) = 1$.

{{< remark note="Truncating the Uniform Random Variable Type" label="rem:lists-uniform" >}}
In the exploratory notebook `set-based-type-system.ipynb`,{{< cite "nocentini2018" >}} a discrete uniform random variable on $n$ outcomes was prototyped as $\frac{1}{n}\mathcal{L}(x) = \frac{1}{n(1-x)} = \frac{1}{n} + \frac{x}{n} + \frac{x^2}{n} + \cdots$, whose first $n$ coefficients indeed equal $\frac{1}{n}$ — but because the list $\mathcal{L}(x)$ is *infinite*, the total probability mass diverges at $x = 1$. Combining $\mathcal{L}(x)$ with the finite-difference truncation factor $\textbf{unit} \cup \textbf{tyvar}(-x^n)$ (generalizing {{< eqref "eq:types-diff" >}}) yields the exact probability generating function of a discrete uniform random variable $X \sim \operatorname{Unif}\{0, 1, \dots, n - 1\}$:

$$
P_n(x) = \frac{1}{n}\sum_{k=0}^{n-1} x^k = \frac{1 - x^n}{n(1 - x)}.
\label{eq:lists-uniform}
$$

L'Hôpital's rule immediately recovers $P_n(1) = 1$, mean $\mathbb{E}[X] = P_n'(1) = \frac{n - 1}{2}$, and variance $\operatorname{Var}(X) = P_n''(1) + P_n'(1) - P_n'(1)^2 = \frac{n^2 - 1}{12}$.
{{< /remark >}}

{{< marginnote >}}Symbolic verification of the truncated uniform PGF {{< eqref "eq:lists-uniform" >}}: total probability $P_n(1) = 1$, mean $\frac{n - 1}{2}$, and variance $\frac{n^2 - 1}{12}$ for arbitrary integer $n \ge 1$.{{< /marginnote >}}

```js
await show`With[{p = (1 - x^n)/(n (1 - x))}, Simplify[{Limit[p, x -> 1], Limit[D[p, x], x -> 1], Limit[D[p, {x, 2}] + D[p, x] - D[p, x]^2, x -> 1]}]]`
```

$$
\bigl\{P_n(1),\; \mathbb{E}[X],\; \operatorname{Var}(X)\bigr\} = \left\{1,\frac{1}{2} (-1+n),\frac{1}{12} \left(-1+n^2\right)\right\}
$$

## Beyond the Notebooks {#sec:lists-beyond}

Every rational generating function in this chapter sits at the gateway to two deeper theories. First, for coin-change generating functions $\prod_{j=1}^{r}(1 - z^{d_j})^{-1}$, Schur's theorem shows that $[z^n]$ is asymptotically $\frac{n^{r-1}}{(r-1)!\prod_j d_j}$ with exact periodic corrections governed by the cyclotomic partial-fraction decomposition — which we will compute explicitly with `Apart` in {{< xref "ch:labelled" "full" >}}. Second, passing from *linear* recursive equations $L = \alpha + \beta L$ (rational GFs, regular languages) to *nonlinear* recursive equations such as $B = 1 + \alpha B^2$ (algebraic GFs, context-free languages) opens the vast world of trees, Burge structures, and lattice paths in {{< xref "ch:trees" "full" >}}.{{< cite "flajolet2009" >}}

## Exercises {#sec:lists-exercises}

1. **Compositions with bounded part size.** Modify {{< eqref "eq:lists-comp-type" >}} so that every part of a composition of $n$ belongs to $\{1, 2\}$. Compute the generating function and prove that the total number of such compositions of $n$ is the Fibonacci number $F_{n+1}$ ($1, 2, 3, 5, 8, \dots$).

{{< details summary="Solution" >}}
Replace the inner non-empty list $\mathcal{L}_+(\textbf{truth}_z)$ by the finite type $\textbf{truth}_z \cup (\textbf{truth}_z \times \textbf{truth}_z)$, whose GF is $w_1 z + w_1^2 z^2$. Then $\mathcal{L}_+((w_1 z + w_1^2 z^2)w_0)$ has GF $\frac{w_0(w_1 z + w_1^2 z^2)}{1 - w_0(w_1 z + w_1^2 z^2)}$. Setting $w_0 = w_1 = 1$ gives $\frac{z + z^2}{1 - z - z^2} = \sum_{n=1}^{\infty} F_{n+1} z^n$.
{{< /details >}}

2. **Including the dollar coin.** How does the number of ways to change one dollar ($100$¢) change if a $100$¢ coin ($u_{100} z^{100}$) is added to $\mathcal{C}_{\text{US}}$? What about two dollars ($200$¢)?

{{< details summary="Solution" >}}
Multiplying $[\![ \mathcal{C}_{\text{US}} ]\!]$ by $\frac{1}{1 - z^{100}} = 1 + z^{100} + z^{200} + \cdots$ shifts the coefficient at $z^{100}$ by $+[z^0] = +1$, giving $292 + 1 = 293$ ways for $1.00. At $z^{200}$, the coefficient increases by $[z^{100}] + [z^0] = 292 + 1 = 293$ (from $2435$ without the dollar coin to $2728$ with it).
{{< /details >}}

3. **Sum of two independent dice.** Using the truncated uniform PGF {{< eqref "eq:lists-uniform" >}} shifted by $x$ (so outcomes are $\{1, \dots, 6\}$), compute the PGF of the sum of two fair six-sided dice and verify that its mean is $7$ and its variance is $\frac{35}{6}$.

{{< details summary="Solution" >}}
One fair die has PGF $D(x) = x P_6(x) = \frac{x(1 - x^6)}{6(1 - x)}$ with mean $1 + \frac{5}{2} = \frac{7}{2}$ and variance $\frac{35}{12}$. Independence multiplies PGFs: $D(x)^2 = \frac{x^2(1 - x^6)^2}{36(1 - x)^2}$, which adds means ($\frac{7}{2} + \frac{7}{2} = 7$) and adds variances ($\frac{35}{12} + \frac{35}{12} = \frac{35}{6}$).
{{< /details >}}
