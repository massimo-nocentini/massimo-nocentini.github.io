---
title: "Building Abstractions with Data"
linkTitle: "Abstractions with Data"
weight: 20
label: "ch:data"
---

{{< newthought "Procedural abstraction lets us hide how an operation is computed;" />}} **data abstraction**{{< index "data abstraction" >}} applies the exact same isolation principle to the representation of compound objects.{{< cite "abelson1996,perlis1982" >}} Rather than forcing every program to manipulate raw numbers or memory layouts directly, we elevate our vocabulary to rational numbers, uncertainty intervals, nested trees, geometric painters, algebraic expressions, Huffman prefix trees, complex numbers, and symbolic polynomials. The key architectural discipline of SICP Chapter 2 is the **abstraction barrier**: separating *how* a compound datum is used from *how* it is constructed out of simpler pieces, while exploiting **closure** and **conventional sequence interfaces** so complex systems snap together like modular signal-processing pipelines.

## Introduction to Data Abstraction {#sec:data-intro}

Consider building an exact arithmetic of rational numbers $\frac{n}{d} \in \mathbb{Q}$. We begin by *wishful thinking*: assume we already have a constructor `make-rat(n, d)` and two selectors `numer(x)` and `denom(x)`. Above this interface, addition, subtraction, multiplication, division, and equality follow purely from the axioms of fractions:

$$
\frac{n_1}{d_1} + \frac{n_2}{d_2} = \frac{n_1 d_2 + n_2 d_1}{d_1 d_2}, \qquad \frac{n_1}{d_1} \cdot \frac{n_2}{d_2} = \frac{n_1 n_2}{d_1 d_2}, \qquad \frac{n_1}{d_1} = \frac{n_2}{d_2} \iff n_1 d_2 = n_2 d_1. \label{eq:data-rat}
$$

Beneath the interface, `make-rat` glues two integers into a pair using `cons` (reducing by $g = \gcd(n, d)$ and normalizing the denominator sign so $d > 0$). Each horizontal layer communicates with the layers below it *solely* through the procedures sitting on the boundary ({{< xref "fig:sicp-2-1" "full" >}}). If we later move GCD reduction from the constructor to the selectors (Exercise 2.1), or switch the underlying pair representation altogether, not a single line of rational-arithmetic client code changes.

{{< fig src="images/computer-programs/sicp-fig-2-1.gif" label="fig:sicp-2-1" alt="Horizontal abstraction barriers separating rational-number application programs, rational arithmetic operations, constructor/selectors make-rat/numer/denom, and pair primitives cons/car/cdr." short="SICP Fig. 2.1: Data-abstraction barriers in the rational-number package" >}}SICP Figure 2.1 (CC BY-SA 4.0, MIT Press). Data-abstraction barriers in the rational-number system: horizontal lines isolate each level of use from the representation choices underneath.{{< /fig >}}

### What Is Meant by Data? Procedural Pairs and Church Numerals {#sec:data-what-is-data}

SICP pushes abstraction barriers to a philosophical climax by asking: *what actually is a pair?* The answer is purely behavioral — an algebraic specification rather than a memory layout.

{{< definition note="Axiomatic Specification of Pairs" label="def:data-pair" >}}
Any triple of procedures $(\mathrm{cons}, \mathrm{car}, \mathrm{cdr})$ constitutes a valid implementation of **pairs**{{< index "pair" >}} if and only if for all objects $x$ and $y$,

$$
\mathrm{car}\bigl(\mathrm{cons}(x, y)\bigr) = x \qquad \text{and} \qquad \mathrm{cdr}\bigl(\mathrm{cons}(x, y)\bigr) = y. \label{eq:data-pair-axioms}
$$
{{< /definition >}}

Because procedures are first-class values, pairs need *no primitive data structure at all*: defining $\mathrm{cons}(x, y) := \lambda m.\, m(x, y)$ with $\mathrm{car}(z) := z(\lambda p\, q.\, p)$ and $\mathrm{cdr}(z) := z(\lambda p\, q.\, q)$ satisfies {{< eqref "eq:data-pair-axioms" >}} purely through lexical closure (message passing)! For nonnegative integers, the fundamental theorem of arithmetic gives yet another valid pair representation: $\mathrm{cons}(a, b) := 2^a 3^b$, with $\mathrm{car}$ and $\mathrm{cdr}$ extracting the $2$-adic and $3$-adic valuations (Exercise 2.5).

Going one step further, Alonzo Church showed that even the nonnegative integers themselves can be built purely from procedures.{{< cite "church1941" >}} The **Church numeral**{{< index "Church numerals" >}} $\overline{n}$ is the higher-order procedure that takes a function $f$ and returns its $n$-fold iterate $f^n$:

$$
\overline{0} := \lambda f.\,\lambda x.\, x, \qquad \overline{n} := \lambda f.\,\lambda x.\, f^n(x), \qquad \mathrm{succ}(\overline{n}) := \lambda f.\,\lambda x.\, f\bigl((\overline{n}\, f)\, x\bigr). \label{eq:data-church}
$$

Addition, multiplication, and exponentiation become breathtakingly compact $\lambda$-terms: $\overline{m} + \overline{n} = \lambda f.\,\lambda x.\, (\overline{m}\, f)\bigl((\overline{n}\, f)\, x\bigr)$, $\overline{m} \cdot \overline{n} = \lambda f.\, \overline{m}(\overline{n}\, f)$, and $\overline{m}^{\overline{n}} = \overline{n}\,\overline{m}$ (Exercise 2.6).

### Extended Exercise: Interval Arithmetic and the Dependency Paradox {#sec:data-interval}

Alyssa P. Hacker's extended exercise (Exercises 2.7–2.16) models physical resistors whose true value lies within a closed interval $[a, b] \subset \mathbb{R}$, following Ramon Moore's interval analysis.{{< cite "moore1966" >}} Interval addition, subtraction, multiplication, and division satisfy

$$
\begin{aligned}
[a, b] + [c, d] &= [a + c,\, b + d], \\
[a, b] \cdot [c, d] &= \bigl[\min(ac, ad, bc, bd),\, \max(ac, ad, bc, bd)\bigr], \\
[a, b] / [c, d] &= [a, b] \cdot [1/d,\, 1/c] \qquad (0 \notin [c, d]).
\end{aligned} \label{eq:data-interval}
$$

Dividing by an interval spanning zero ($c \le 0 \le d$) is undefined because the reciprocal jumps across $\pm\infty$ (Exercise 2.10). Engineers often specify components in **center–percent** form $c \pm p\%$, where for small tolerances $p_1, p_2 \ll 1$ the product tolerance is approximately $p_1 + p_2$ (Exercise 2.13).

Yet Lem E. Tweakit uncovers a deep algebraic trap (Exercises 2.14–2.16). For two resistors $R_1, R_2$ in parallel, the formulas

$$
\mathrm{par}_1(R_1, R_2) = \frac{R_1 R_2}{R_1 + R_2} \qquad \text{and} \qquad \mathrm{par}_2(R_1, R_2) = \frac{1}{1/R_1 + 1/R_2} \label{eq:data-parallel}
$$

are algebraically identical over $\mathbb{R}$, yet yield *strictly different interval widths*! In $\mathrm{par}_1$, each uncertain variable $R_1$ and $R_2$ appears twice; naive interval arithmetic treats the two occurrences as independent, allowing $R_1$ to simultaneously take its upper bound in the numerator and its lower bound in the denominator — inflating the uncertainty (the **dependency problem**{{< index "dependency problem" >}} of interval arithmetic). Because $\mathrm{par}_2$ mentions each uncertain variable only once, it computes the exact sharp image of $[a_1, b_1] \times [a_2, b_2]$!

## Hierarchical Data and the Closure Property {#sec:data-closure}

Pairs derive their real expressive power from the **closure property**{{< index "closure property" >}} (used in its abstract-algebra sense, not to be confused with lexical closures): the result of combining data objects with `cons` can itself be combined with `cons`. Closure immediately yields **sequences** (null-terminated chains of pairs) and **hierarchical trees** (lists whose elements may themselves be lists), pictured as **box-and-pointer diagrams** ({{< xref "fig:sicp-2-5" "full" >}}).

{{< fig src="images/computer-programs/sicp-fig-2-5.gif" label="fig:sicp-2-5" alt="Box-and-pointer diagram and tree structure for the nested list ((1 2) 3 4)." short="SICP Fig. 2.5: Box-and-pointer representation of a hierarchical tree" >}}SICP Figure 2.5 (CC BY-SA 4.0, MIT Press). Box-and-pointer diagram of `((1 2) 3 4)`: because `cons` satisfies the closure property, nested pairs naturally represent arbitrary ordered trees.{{< /fig >}}

Tree recursion mirrors tree structure: `count-leaves`, `fringe` (collecting leaves left-to-right), `tree-map` (applying a function to every leaf while preserving shape), and `subsets` (recursively generating the $2^n$-element power set $\mathcal{P}(S)$ of an $n$-element set by partitioning subsets into those excluding and those including the first element, Exercise 2.32).

### Sequences as Conventional Interfaces {#sec:data-sequences}

Compare two seemingly unrelated tasks: summing the squares of odd leaves of a tree (`sum-odd-squares`), and listing all even Fibonacci numbers $F_k$ for $k \le n$ (`even-fibs`). When written directly as monolithic recursions, their shared computational structure is buried in bookkeeping. Rewriting both with sequences as a **conventional interface**{{< index "conventional interface" >}} exposes a universal **signal-flow pipeline**{{< index "signal-flow architecture" >}} ({{< xref "fig:sicp-2-7" "full" >}}):{{< cite "backus1978" >}}

$$
\text{enumerate} \longrightarrow \text{filter} \longrightarrow \text{map} \longrightarrow \text{accumulate}. \label{eq:data-pipeline}
$$

{{< fig src="images/computer-programs/sicp-fig-2-7.gif" label="fig:sicp-2-7" alt="Signal-flow block diagrams comparing sum-odd-squares (enumerate leaves -> filter odd -> map square -> accumulate +) and even-fibs (enumerate integers -> map fib -> filter even -> accumulate cons)." short="SICP Fig. 2.7: Signal-flow structure of sequence pipelines" >}}SICP Figure 2.7 (CC BY-SA 4.0, MIT Press). Signal-flow decomposition of `sum-odd-squares` and `even-fibs`: standardizing on sequences lets four small combinators replace dozens of ad-hoc recursions.{{< /fig >}}

Once `accumulate` (right fold `fold-right`), `fold-left`, `map`, `filter`, and `flatmap` (monadic list bind: map and concatenate) are in hand, classical algorithms compress into single lines:

- **Horner's rule** (Exercise 2.34): evaluating $P(x) = \sum_{k=0}^n a_k x^k = a_0 + x(a_1 + x(\dots + x a_n))$ in $n$ multiplications is literally a right fold `accumulate((coeff, higher) -> coeff + x * higher, 0, coeffs)`.
- **Matrix algebra** (Exercise 2.37): dot product, matrix-vector multiplication, matrix transpose, and matrix-matrix multiplication follow directly from `accumulate-n` (folding elementwise across parallel sequences).
- **Fold equivalence** (Exercise 2.38): `fold-right` and `fold-left` produce identical results for every sequence if the binary operator $\oplus$ is associative and commutative (or more generally, satisfies $(a \oplus b) \oplus c = a \oplus (b \oplus c)$ and $e \oplus a = a \oplus e$).
- **Nested mappings and the $N$-queens puzzle** (Exercises 2.40–2.42): enumerating pairs $(i, j)$ with $1 \le j < i \le n$ and filtering by `prime?(i + j)` is a single `flatmap`; placing $N$ mutually non-attacking queens on an $N \times N$ chessboard extends every safe $(k-1)$-column configuration across rows $1, \dots, N$ via `flatmap` and filters by column/diagonal safety, yielding the classic count of $92$ solutions for $N = 8$.

### Example: Henderson's Functional Picture Language {#sec:data-picture}

To show how closure and stratified design empower domain-specific languages, SICP adapts Peter Henderson's **functional geometry**{{< cite "henderson1982" >}} (the picture language behind Escher's *Square Limit*, {{< xref "fig:sicp-2-9b" "full" >}}). There is only *one* kind of data object: a **painter**{{< index "painter" >}}, represented as a procedure that takes a **frame** — an affine coordinate map $\mathbf{F}(u, v) = \mathbf{o} + u\,\mathbf{e}_1 + v\,\mathbf{e}_2$ transforming the unit square $[0, 1]^2$ into a parallelogram with origin $\mathbf{o}$ and edge vectors $\mathbf{e}_1, \mathbf{e}_2$ — and draws its image shifted and scaled inside that frame.

{{< fig src="images/computer-programs/sicp-fig-2-9b.gif" label="fig:sicp-2-9b" alt="Recursive tiling of Escher-style interlocked fishes constructed by square-limit." short="SICP Fig. 2.9b: Escher Square Limit built from a single painter" >}}SICP Figure 2.9b (CC BY-SA 4.0, MIT Press). A recursive `square-limit` composition built from a single primitive painter using affine frame combinators.{{< /fig >}}

Because transforming a painter merely precomposes it with an affine transformation of its frame, operations such as `flip-vert`, `rotate90`, `beside`, and `below` are **closed** on the set of painters. Higher-order recursive combinators like `right-split` ({{< xref "fig:sicp-2-13a" "full" >}}) and `corner-split` ({{< xref "fig:sicp-2-13b" "full" >}}) then generate intricate self-similar tilings in four lines of code!

{{< fig src="images/computer-programs/sicp-fig-2-13a.gif" label="fig:sicp-2-13a" alt="Schematic of right-split placing the original painter on the left and two stacked recursive copies on the right." short="SICP Fig. 2.13a: Recursive right-split layout" >}}SICP Figure 2.13a (CC BY-SA 4.0, MIT Press). Recursive layout of `right-split`: the painter fills the left half while two stacked smaller copies subdivide the right half.{{< /fig >}}

{{< fig src="images/computer-programs/sicp-fig-2-13b.gif" label="fig:sicp-2-13b" alt="Schematic of corner-split combining painter, up-split, right-split, and recursive corner-split in four quadrants." short="SICP Fig. 2.13b: Recursive corner-split layout" >}}SICP Figure 2.13b (CC BY-SA 4.0, MIT Press). Recursive layout of `corner-split`: four quadrants combine the base painter, two copies of `up-split`, two copies of `right-split`, and a smaller `corner-split` in the upper right.{{< /fig >}}

## Symbolic Data {#sec:data-symbolic}

Quotation (`'a` in Scheme; unevaluated symbols in Wolfram Language) lets programs manipulate *symbols* and algebraic expressions directly as first-class data.{{< cite "mccarthy1960,mccarthy1978" >}}

### Symbolic Differentiation {#sec:data-deriv}

Differentiating an algebraic expression with respect to a variable $x$ is structural recursion over an expression tree using the four basic rules of calculus:

$$
\frac{dc}{dx} = 0, \qquad \frac{dx}{dx} = 1, \qquad \frac{d(u + v)}{dx} = \frac{du}{dx} + \frac{dv}{dx}, \qquad \frac{d(u v)}{dx} = u\frac{dv}{dx} + v\frac{du}{dx}, \qquad \frac{d(u^n)}{dx} = n u^{n-1}\frac{du}{dx}. \label{eq:data-deriv}
$$

Just as in rational arithmetic, building simplification (`0 + e = e`, `1 * e = e`, `0 * e = 0`, `e^0 = 1`, `e^1 = e`, and constant folding) into the *constructors* `make-sum`, `make-product`, and `make-exponentiation` keeps the differentiation engine tiny and produces simplified algebraic expressions automatically without changing the recursion rules!

### Representing Sets {#sec:data-sets}

The same abstract data type — a mathematical set supporting `element-of-set?`, `adjoin-set`, `union-set`, and `intersection-set` — admits radically different performance profiles depending on representation:

- **Unordered lists:** `element-of-set?` is $\Theta(n)$; `intersection-set` is $\Theta(n^2)$.
- **Ordered lists:** `element-of-set?` averages $n/2$ steps (still $\Theta(n)$), while `intersection-set` and `union-set` merge two sorted lists in $\Theta(n)$ time!
- **Balanced binary search trees:** every node stores an entry greater than all entries in its left subtree and less than all entries in its right subtree. Lookup and insertion drop to $\Theta(\log n)$, and `list->tree` converts an ordered list of $n$ elements into a height-balanced tree in $\Theta(n)$ time (Exercise 2.64).

### Huffman Encoding Trees {#sec:data-huffman}

Fixed-length binary codes assign $\lceil \log_2 |\Sigma| \rceil$ bits to every symbol in an alphabet $\Sigma$. When symbol frequencies $w_1, \dots, w_n$ are skewed, **variable-length prefix codes**{{< index "prefix code" >}} — codes where no codeword is a prefix of another — achieve dramatic compression while remaining uniquely and instantaneously decodable by walking a binary tree from root to leaf ({{< xref "fig:sicp-2-18" "full" >}}).

{{< fig src="images/computer-programs/sicp-fig-2-18.gif" label="fig:sicp-2-18" alt="Huffman binary encoding tree for symbols A through H with weights 8, 3, 1, 1, 1, 1, 1, 1." short="SICP Fig. 2.18: Huffman encoding tree" >}}SICP Figure 2.18 (CC BY-SA 4.0, MIT Press). A Huffman prefix-code tree for an 8-symbol alphabet: frequent symbol `A` (weight $8$) sits at depth $1$ (code `0`), whereas rare symbols sit at depth $4$.{{< /fig >}}

{{< thm kind="algorithm" note="Huffman Tree Construction" label="alg:data-huffman" >}}
Given an alphabet of leaves $\{(s_1, w_1), \dots, (s_n, w_n)\}$ with positive weights $w_i$:

1. Maintain a priority queue (ordered list) of subtrees sorted by ascending weight.
2. Repeatedly remove the two subtrees $T_1, T_2$ of smallest weight and replace them with a merged internal node $\mathrm{Branch}(T_1, T_2)$ whose symbol set is $\mathrm{sym}(T_1) \cup \mathrm{sym}(T_2)$ and whose weight is $w(T_1) + w(T_2)$.
3. Stop when a single root tree remains; assign bit `0` to left edges and bit `1` to right edges.{{< cite "huffman1952" >}}
{{< /thm >}}

{{< theorem note="Optimality of Huffman Prefix Codes" label="thm:data-huffman-opt" >}}
Among all binary prefix codes for symbols with positive weights $w_1, \dots, w_n$, the tree $T^*$ produced by {{< xref "alg:data-huffman" "full" >}} minimizes the weighted external path length $L(T) = \sum_{i=1}^n w_i \ell_i$, where $\ell_i$ is the codeword length (leaf depth) of symbol $s_i$. Furthermore, letting $p_i = w_i / \sum_j w_j$, the average bit rate satisfies Shannon's bound $H(p) \le \sum_i p_i \ell_i < H(p) + 1$, where $H(p) = -\sum_i p_i \log_2 p_i$.{{< cite "huffman1952" >}}
{{< /theorem >}}

{{< proof >}}
By induction on $n = |\Sigma|$. For $n = 2$, both symbols have depth $1$, which is trivially optimal. For $n \ge 3$, let $x, y$ be two symbols of minimum weight $w_x \le w_y$. In *any* optimal full binary tree $T$, let $a, b$ be sibling leaves at maximum depth $d$. Exchanging $x$ with $a$ and $y$ with $b$ changes the total path length by $(w_x - w_a)(d - \ell_x) + (w_y - w_b)(d - \ell_y) \le 0$ because $w_x \le w_a$, $w_y \le w_b$, and $d \ge \ell_x, \ell_y$; hence there exists an optimal tree $T'$ in which $x$ and $y$ are deepest siblings. Collapsing $(x, y)$ into a single merged leaf $z$ of weight $w_x + w_y$ reduces the cost of *every* tree having $(x, y)$ as siblings by exactly $w_x + w_y$: $L(T') = L(T'_{\text{merged}}) + w_x + w_y$. By the induction hypothesis, Huffman's algorithm builds an optimal tree on the $(n-1)$-symbol alphabet, and expanding $z$ back into $(x, y)$ therefore yields a globally optimal tree on all $n$ symbols.
{{< /proof >}}

On SICP's classic 1950s rock-song alphabet (Exercise 2.70) — 8 symbols (`NA:16`, `YIP:9`, `SHA:3`, `A:2`, `GET:2`, `JOB:2`, `BOOM:1`, `WAH:1`) over a 36-word lyric — a fixed-length 3-bit code requires $36 \times 3 = 108$ bits, whereas Huffman's tree compresses the identical lyric to $84$ bits (saving $22.2\%$, sitting just $1.17$ bits above the Shannon entropy floor of $82.83$ bits!).

{{< fig src="images/computer-programs/ch2-huffman-picture.svg" label="fig:ch2-huffman-picture" alt="Two-panel Wolfram vector figure: left panel shows recursive corner-split and square-limit affine frame subdivisions of Henderson's picture language; right panel compares fixed-length, Huffman, and Shannon entropy bit totals on the SICP rock-song alphabet." short="Affine picture-language subdivision and Huffman compression efficiency" >}}Wolfram-computed visual synthesis of Chapter 2's structural abstractions: *Left*, recursive affine frame subdivisions generated by `corner-split` and `square-limit` under the closure property of frames. *Right*, per-symbol bit lengths and total message length on SICP Exercise 2.70's 36-word rock-song lyric, comparing fixed-length 3-bit encoding ($108$ bits), Huffman coding ($84$ bits), and the Shannon entropy limit ($82.83$ bits).{{< /fig >}}

## Multiple Representations and Systems with Generic Operations {#sec:data-generic}

Large software systems must often support *multiple simultaneous representations* of the same mathematical abstraction. Complex numbers $z \in \mathbb{C}$ exemplify the dilemma: addition and subtraction are trivial in **rectangular form** $(x, y)$ while multiplication and division are trivial in **polar form** $(r, \theta)$ via $r_1 e^{i\theta_1} \cdot r_2 e^{i\theta_2} = (r_1 r_2) e^{i(\theta_1 + \theta_2)}$.

{{< fig src="images/computer-programs/sicp-fig-2-19.gif" label="fig:sicp-2-19" alt="Vertical and horizontal abstraction barriers isolating rectangular and polar complex-number packages below generic complex arithmetic." short="SICP Fig. 2.19: Vertical and horizontal barriers in complex arithmetic" >}}SICP Figure 2.19 (CC BY-SA 4.0, MIT Press). Horizontal barriers separate generic complex arithmetic from the underlying selectors, while a *vertical* barrier isolates Ben Bitdiddle's rectangular representation from Alyssa P. Hacker's polar representation.{{< /fig >}}

SICP compares three architectural strategies for organizing an operation–type dispatch matrix:

1. **Dispatch on type** (explicit `cond` branching on type tags): easy to add new operations, painful to add new types (every generic selector must be edited).
2. **Data-directed programming:**{{< index "data-directed programming" >}} store every `(operation, type) -> procedure` implementation in a single global dispatch table queried by `apply-generic`; both new types and new operations install additively without modifying existing code.
3. **Message passing:**{{< index "message passing" >}} represent each datum as a closure accepting an operation name (a column of the dispatch table); easy to add new types, harder to add binary multi-type operations.

Scaling data-directed programming across multiple numeric domains produces a **generic arithmetic system**{{< index "generic arithmetic" >}} ({{< xref "fig:sicp-2-23" "full" >}}) uniting ordinary numbers, rational numbers, and two-level tagged complex numbers.

{{< fig src="images/computer-programs/sicp-fig-2-23.gif" label="fig:sicp-2-23" alt="Architecture of the generic arithmetic system dispatching add, sub, mul, div across scheme-number, rational, and complex (rectangular/polar) packages." short="SICP Fig. 2.23: Generic arithmetic system architecture" >}}SICP Figure 2.23 (CC BY-SA 4.0, MIT Press). Architecture of the generic arithmetic package with nested two-level type tags (`complex` wrapping `rectangular` or `polar`).{{< /fig >}}

To mix arguments of different types — such as adding an integer to a complex number — SICP arranges numeric types into a linear **tower of types**{{< index "tower of types" >}} $\mathbb{Z} \hookrightarrow \mathbb{Q} \hookrightarrow \mathbb{R} \hookrightarrow \mathbb{C}$ ({{< xref "fig:sicp-2-25" "full" >}}). Instead of writing $O(k^2)$ pairwise coercion rules, each type needs only a single upward embedding `raise` (plus an optional `project`/`drop` to simplify results back down the tower, Exercises 2.83–2.85).

{{< fig src="images/computer-programs/sicp-fig-2-25.gif" label="fig:sicp-2-25" alt="Linear tower of types from integer up through rational and real to complex." short="SICP Fig. 2.25: Tower of numeric types" >}}SICP Figure 2.25 (CC BY-SA 4.0, MIT Press). The linear tower of types: each type embeds into its immediate supertype via a single `raise` coercion.{{< /fig >}}

### Symbolic Algebra: Polynomials, Pseudodivision, and GCD {#sec:data-poly}

The crowning example of Chapter 2 installs **univariate polynomials** $P(x) = \sum_{k} c_k x^k$ into the generic arithmetic system so that polynomial coefficients can themselves be ordinary numbers, rationals, complex numbers, or *other polynomials* (automatically yielding multivariate polynomials in $\mathbb{Z}[x, y, z]$!). Term lists can be represented as **sparse** lists of `(order, coeff)` pairs (ideal for $x^{100} + 2x^2 + 1$) or **dense** coefficient vectors (ideal for $x^5 + 2x^4 + 3x^3 - 2x^2 - 5$).

Polynomial addition merges term lists sorted by descending degree in $\Theta(n + m)$ time; polynomial multiplication convolves term lists; and `div-terms` (Exercise 2.91) performs Euclidean long division $A(x) = Q(x) B(x) + R(x)$ with $\deg R < \deg B$.

To reduce rational functions $P(x)/Q(x)$ to lowest terms (Exercises 2.94–2.97), we need **polynomial GCD**. Over $\mathbb{Z}[x]$, however, naive Euclidean division produces ugly rational fractions even when both inputs have integer coefficients! Following Donald Knuth,{{< cite "knuth1981" >}} SICP resolves this with **pseudodivision**{{< index "pseudodivision" >}}: before dividing $P$ (degree $O_1$) by $Q$ (degree $O_2 \le O_1$, leading coefficient $c$), multiply $P$ by the **integerizing factor**

$$
\gamma = c^{\,1 + O_1 - O_2}, \label{eq:data-pseudo}
$$

ensuring every intermediate quotient and remainder stays strictly inside $\mathbb{Z}[x]$, and finally divide the resulting GCD polynomial by the integer $\gcd$ of all its coefficients (its *content*) to recover the unique primitive integer GCD!

## In Wolfram Language {#sec:data-wl}

We now verify every data abstraction of SICP Chapter 2 as pure, stateless one-line Wolfram Language expressions — from rational barriers, Church numerals, and interval paradoxes through sequence pipelines, $N$-queens, affine picture frames, symbolic differentiation, Huffman trees, tagged complex numbers, and Knuth's polynomial pseudoremainder GCD.

{{< marginnote >}}Section 2.1.1 (Rational arithmetic above an abstraction barrier): Pure `makeRat` with GCD reduction and positive denominator normalization, paired with `addRat` and `mulRat` verifying $\frac{1}{3} + \frac{1}{3} = \frac{2}{3}$ and $\frac{1}{2} \cdot \frac{-2}{3} = -\frac{1}{3}$.{{< /marginnote >}}

```js
const makeRat = await show`Function[{n, d}, With[{g = GCD[n, d], s = If[d < 0, -1, 1]}, {s n/g, s d/g}]]`
```

$$
\text{makeRat} = \{n,d\}\mapsto \text{With}\left[\{g=\gcd (n,d),s=\text{If}[d<0,-1,1]\},\left\{\frac{s n}{g},\frac{s d}{g}\right\}\right]
$$

{{< marginnote >}}Applying `${makeRat}` inside `addRat` and `mulRat` to confirm canonical reduction across operations.{{< /marginnote >}}

```js
await show`With[{addRat = Function[{x, y}, ${makeRat}[x[[1]] y[[2]] + y[[1]] x[[2]], x[[2]] y[[2]]]], mulRat = Function[{x, y}, ${makeRat}[x[[1]] y[[1]], x[[2]] y[[2]]]], oneThird = ${makeRat}[1, 3], oneHalf = ${makeRat}[1, 2], negTwoThirds = ${makeRat}[2, -3]}, {addRat[oneThird, oneThird], mulRat[oneHalf, negTwoThirds]}]`
```

$$
\begin{pmatrix} \tfrac{1}{3} + \tfrac{1}{3} \\[2pt] \tfrac{1}{2} \cdot \tfrac{2}{-3} \end{pmatrix} = \left(
\begin{array}{cc}
 2 & 3 \\
 -1 & 3 \\
\end{array}
\right)
$$

{{< marginnote >}}Section 2.1.3 (Procedural pairs & Exercise 2.5 arithmetic pairs): Message-passing closure `cons[x, y] = m |-> m[x, y]` extracting `{a, b}` purely by function application, alongside $2^a 3^b$ encoding recovering `(7, 11)` via `IntegerExponent`.{{< /marginnote >}}

```js
await show`With[{cons = Function[{x, y}, Function[m, m[x, y]]], car = Function[z, z[#1 &]], cdr = Function[z, z[#2 &]], pairNum = 2^7 3^11}, {{car[cons[a, b]], cdr[cons[a, b]]}, {IntegerExponent[pairNum, 2], IntegerExponent[pairNum, 3]}}]`
```

$$
\begin{pmatrix} \mathrm{car}/\mathrm{cdr}(\mathrm{cons}(a, b)) \\ (\nu_2, \nu_3)(2^7 3^{11}) \end{pmatrix} = \left(
\begin{array}{cc}
 a & b \\
 7 & 11 \\
\end{array}
\right)
$$

{{< marginnote >}}Section 2.1.3 (Exercise 2.6 — Church numerals): Pure $\lambda$-calculus numerals `zero`, `succ`, `add`, `mul`, and `pow` acting on symbolic `(f, x)`: evaluating $\overline{2} + \overline{3} = \overline{5}$, $\overline{2} \cdot \overline{3} = \overline{6}$, and $\overline{2}^{\overline{3}} = \overline{8}$ produces $f^5(x)$, $f^6(x)$, and $f^8(x)$!{{< /marginnote >}}

```js
await show`With[{zero = Function[f, Function[x, x]], succ = Function[n, Function[f, Function[x, f[n[f][x]]]]], add = Function[{m, n}, Function[f, Function[x, m[f][n[f][x]]]]], mul = Function[{m, n}, Function[f, m[n[f]]]], pow = Function[{m, n}, n[m]]}, With[{two = succ[succ[zero]], three = succ[succ[succ[zero]]]}, {add[two, three][f][x], mul[two, three][f][x], pow[two, three][f][x]}]]`
```

$$
\begin{aligned}
\bigl\{(\overline{2} + \overline{3})\,f\,x,\; (\overline{2} \cdot \overline{3})\,f\,x,\; (\overline{2}^{\overline{3}})\,f\,x\bigr\} = {} & \{f(f(f(f(f(x))))),f(f(f(f(f(f(x)))))),
\\ &\qquad f(f(f(f(f(f(f(f(x))))))))\}
\end{aligned}
$$

{{< marginnote >}}Section 2.1.4 (Exercises 2.7–2.16 — Interval arithmetic & the dependency paradox): Comparing `par1 = (R1 R2)/(R1 + R2)` and `par2 = 1/(1/R1 + 1/R2)` on $R_1 = 100 \pm 5\%$ and $R_2 = 200 \pm 5\%$: `par1` falsely widens the interval to more than $3\times$ the exact width given by `par2`!{{< /marginnote >}}

```js
await show`With[{r1 = Interval[{95, 105}], r2 = Interval[{190, 210}]}, With[{p1 = (r1 r2)/(r1 + r2), p2 = 1/(1/r1 + 1/r2)}, {First[p1], First[p2], N[(Max[p1] - Min[p1])/(Max[p2] - Min[p2]), 5]}]]`
```

$$
\bigl\{\mathrm{par}_1(R_1, R_2),\; \mathrm{par}_2(R_1, R_2),\; \tfrac{w(\mathrm{par}_1)}{w(\mathrm{par}_2)}\bigr\} = \left\{\left\{\frac{3610}{63},\frac{1470}{19}\right\},\left\{\frac{190}{3},70\right\},3.0100\right\}
$$

{{< marginnote >}}Section 2.2.2 (Hierarchical trees — `tree-map`, `fringe`, and `subsets`): Squaring every leaf of `{1, {2, {3, 4}, 5}, {6, 7}}` while preserving tree shape, extracting its `fringe`, and generating all $2^3 = 8$ subsets of `{1, 2, 3}` via SICP's recursive partition.{{< /marginnote >}}

```js
await show`With[{t = {1, {2, {3, 4}, 5}, {6, 7}}, treeMap = If[ListQ[#2], With[{m = #0, fn = #1}, Map[m[fn, #] &, #2]], #1[#2]] &, subsets = If[# === {}, {{}}, With[{rest = #0[Rest[#]], h = First[#]}, Join[rest, Prepend[#, h] & /@ rest]]] &}, {treeMap[#^2 &, t], Flatten[t], subsets[{1, 2, 3}]}]`
```

$$
\begin{aligned}
\bigl\{\mathrm{treeMap}(\mathrm{sq}, T),\; \mathrm{fringe}(T),\; \mathcal{P}(\{1,2,3\})\bigr\} = {} & \{\{1,\{4,\{9,16\},25\},\{36,49\}\},\{1,2,3,4,5,6,7\},
\\ &\qquad \{\{\},\{3\},\{2\},\{2,3\},\{1\},\{1,3\},\{1,2\},\{1,2,3\}\}\}
\end{aligned}
$$

{{< marginnote >}}Section 2.2.3 (Signal-flow pipelines `sum-odd-squares` & `even-fibs`, {{< xref "fig:sicp-2-7" "full" >}}): Composing `Flatten`/`Range`, `Select`, `Map`, and `Fold` to sum squares of odd tree leaves and extract even Fibonacci numbers $F_0, \dots, F_{12}$.{{< /marginnote >}}

```js
await show`With[{t = {1, {2, {3, 4}, 5}, {6, 7}}}, {Fold[Plus, 0, Map[#^2 &, Select[Flatten[t], OddQ]]], Select[Map[Fibonacci, Range[0, 12]], EvenQ]}]`
```

$$
\bigl\{\mathrm{sumOddSquares}(T),\; \mathrm{evenFibs}(12)\bigr\} = \{84,\{0,2,8,34,144\}\}
$$

{{< marginnote >}}Section 2.2.3 (Exercise 2.34 — Horner's rule): Folding coefficients `{1, 3, 0, 5, 0, 1}` of $1 + 3x + 5x^3 + x^5$ right-to-left produces the nested Horner expression symbolically and evaluates to $79$ at $x = 2$.{{< /marginnote >}}

```js
await show`With[{horner = Function[{x, cs}, Fold[#2 + x #1 &, 0, Reverse[cs]]]}, {horner[x, {1, 3, 0, 5, 0, 1}], horner[2, {1, 3, 0, 5, 0, 1}]}]`
```

$$
\bigl\{P_{\text{Horner}}(x),\; P_{\text{Horner}}(2)\bigr\} = \left\{1+x \left(3+x^2 \left(5+x^2\right)\right),79\right\}
$$

{{< marginnote >}}Section 2.2.3 (Exercise 2.37 — Matrix algebra via `accumulate-n`): Defining dot product, matrix-vector product, transpose, and matrix-matrix multiplication purely from `MapThread` and `Fold`, verified on $A \in \mathbb{Z}^{2\times 3}$ and $B \in \mathbb{Z}^{3\times 2}$.{{< /marginnote >}}

```js
await show`With[{dot = Function[{v, w}, Fold[Plus, 0, MapThread[Times, {v, w}]]], trans = Function[m, MapThread[List, m]]}, With[{mv = Function[{m, v}, dot[#, v] & /@ m], mm = Function[{m, n}, With[{cols = trans[n]}, Map[Function[row, dot[row, #] & /@ cols], m]]]}, With[{A = {{1, 2, 3}, {4, 5, 6}}, B = {{1, 0}, {0, 1}, {2, -1}}}, {mv[A, {1, 2, 3}], trans[A], mm[A, B]}]]]`
```

$$
\bigl\{A v,\; A^\top,\; A B\bigr\} = \left\{\{14,32\},\left(
\begin{array}{cc}
 1 & 4 \\
 2 & 5 \\
 3 & 6 \\
\end{array}
\right),\left(
\begin{array}{cc}
 7 & -1 \\
 16 & -1 \\
\end{array}
\right)\right\}
$$

{{< marginnote >}}Section 2.2.3 (Nested mappings — `flatmap` prime-sum pairs): Enumerating all pairs $(i, j)$ with $1 \le j < i \le 6$ whose sum $i + j$ is prime, returning triples $\{i, j, i + j\}$.{{< /marginnote >}}

```js
await show`With[{flatmap = Function[{f, s}, Catenate[f /@ s]]}, Select[flatmap[Function[i, {i, #, i + #} & /@ Range[i - 1]], Range[6]], PrimeQ[#[[3]]] &]]`
```

$$
\bigl\{(i, j, i + j) : 1 \le j < i \le 6,\; i + j \text{ prime}\bigr\} = \left(
\begin{array}{ccc}
 2 & 1 & 3 \\
 3 & 2 & 5 \\
 4 & 1 & 5 \\
 4 & 3 & 7 \\
 5 & 2 & 7 \\
 6 & 1 & 7 \\
 6 & 5 & 11 \\
\end{array}
\right)
$$

{{< marginnote >}}Section 2.2.3 (Exercise 2.42 — The $N$-queens puzzle): Pure column-by-column `Fold` backtracking computing exact solution counts for $N = 1, \dots, 8$ (confirming $92$ solutions for $N = 8$) alongside the first lexicographic $8$-queens placement!{{< /marginnote >}}

```js
await show`With[{queens = Function[n, Fold[Function[{sols, col}, Catenate[Function[s, Select[Append[s, #] & /@ Range[n], Function[cand, With[{r = Last[cand]}, AllTrue[Range[col - 1], cand[[#]] != r && Abs[cand[[#]] - r] != col - # &]]]] ] /@ sols]], {{}}, Range[n]]]}, {Length[queens[#]] & /@ Range[8], First[queens[8]]}]`
```

$$
\begin{pmatrix} \#\text{queens}(N)_{N=1}^8 \\ \text{first } 8\text{-queens board} \end{pmatrix} = \left(
\begin{array}{cccccccc}
 1 & 0 & 0 & 2 & 10 & 4 & 40 & 92 \\
 1 & 5 & 8 & 6 & 3 & 7 & 2 & 4 \\
\end{array}
\right)
$$

{{< marginnote >}}Section 2.2.4 (Henderson's picture language — affine frame closure): Reusable `frameCoordMap` mapping unit-square $(u, v)$ into frame $(\mathbf{o}, \mathbf{e}_1, \mathbf{e}_2)$, verified by composing `rotate90` and `beside` (left half) symbolically on a generic unit-square point $(u, v)$.{{< /marginnote >}}

```js
const frameCoordMap = await show`Function[{origin, e1, e2}, Function[{u, v}, origin + u e1 + v e2]]`
```

$$
\text{frameCoordMap} = \{\text{origin},\text{e1},\text{e2}\}\mapsto \{u,v\}\mapsto \text{origin}+u \text{e1}+v \text{e2}
$$

{{< marginnote >}}Composing the `rotate90` frame map $(\mathbf{e}_1, \mathbf{e}_2 - \mathbf{e}_1, -\mathbf{e}_1)$ with the left-half `beside` split $(0, \frac{1}{2}\mathbf{e}_1, \mathbf{e}_2)$ via `${frameCoordMap}` proves exact affine closure!{{< /marginnote >}}

```js
await show`With[{rot90 = Function[{o, e1, e2}, {o + e1, e2, -e1}], leftHalf = Function[{o, e1, e2}, {o, e1/2, e2}]}, With[{f = leftHalf @@ rot90[{0, 0}, {1, 0}, {0, 1}]}, Simplify[(${frameCoordMap} @@ f)[u, v]]]]`
```

$$
(\mathbf{F}_{\text{leftHalf} \circ \text{rot90}})(u, v) = \left\{1-v,\frac{u}{2}\right\}
$$

{{< marginnote >}}Section 2.3.2 (Symbolic differentiation with simplifying constructors): Pure structural recursion implementing sum, product, and power rules {{< eqref "eq:data-deriv" >}} with algebraic simplification, differentiating $x^3 + 3 x^2 y + y^2$ and $(a x^2 + b x + c)^3$ with respect to $x$.{{< /marginnote >}}

```js
const symDeriv = await show`Which[NumberQ[#1], 0, #1 === #2, 1, AtomQ[#1], 0, Head[#1] === Plus, With[{d = #0, v = #2}, Plus @@ (d[#, v] & /@ List @@ #1)], Head[#1] === Times, With[{a = First[#1], b = Rest[#1]}, a #0[b, #2] + b #0[a, #2]], Head[#1] === Power, With[{b = #1[[1]], e = #1[[2]]}, e b^(e - 1) #0[b, #2]], True, 0] &`
```

$$
\begin{aligned}
\text{symDeriv} = {} & \text{Which}\left[\text{NumberQ}[\text{$\#$1}],0,\text{$\#$1}\text{===}\text{$\#$2},1,\text{AtomQ}[\text{$\#$1}],0,\right.
\\ &\qquad \left.\text{Head}[\text{$\#$1}]\text{===}\text{Plus},\text{With}[\{d=\text{$\#$0},v=\text{$\#$2}\},\text{Plus}\text{@@}(d(\text{$\#$1},v)\&)\text{/@}\text{List}\text{@@}\text{$\#$1}],\right.
\\ &\qquad \left.\text{Head}[\text{$\#$1}]\text{===}\text{Times},\text{With}[\{a=\text{First}[\text{$\#$1}],b=\text{Rest}[\text{$\#$1}]\},a \text{$\#$0}(b,\text{$\#$2})+b \text{$\#$0}(a,\text{$\#$2})],\right.
\\ &\qquad \left.\text{Head}[\text{$\#$1}]\text{===}\text{Power},\text{With}\left[\{b=\text{$\#$1}[[1]],e=\text{$\#$1}[[2]]\},e b^{e-1} \text{$\#$0}(b,\text{$\#$2})\right],\text{True},0\right]\&
\end{aligned}
$$

{{< marginnote >}}Testing `${symDeriv}` on $x^3 + 3 x^2 y + y^2$ and $(a x^2 + b x + c)^3$ and comparing with Wolfram's built-in `D`.{{< /marginnote >}}

```js
await show`{Expand[${symDeriv}[x^3 + 3 x^2 y + y^2, x]], Factor[${symDeriv}[(a x^2 + b x + c)^3, x]]}`
```

$$
\left\{\frac{\partial}{\partial x}(x^3 + 3 x^2 y + y^2),\; \frac{\partial}{\partial x}(a x^2 + b x + c)^3\right\} = \left\{3 x^2+6 x y,3 (b+2 a x) \left(c+b x+a x^2\right)^2\right\}
$$

{{< marginnote >}}Section 2.3.3 (Exercise 2.64 — Balanced binary tree sets): Pure recursive `listToTree` converting the sorted list `{1, 3, 5, 7, 9, 11}` into a balanced binary tree `node[entry, left, right]` in $\Theta(n)$ steps and verifying in-order traversal recovers the original sorted list.{{< /marginnote >}}

```js
await show`With[{l2t = If[# === {}, empty, With[{mid = Quotient[Length[#] + 1, 2]}, node[#[[mid]], #0[#[[1 ;; mid - 1]]], #0[#[[mid + 1 ;;]]]]]] &, inOrder = If[# === empty, {}, Join[#0[#[[2]]], {#[[1]]}, #0[#[[3]]]]] &}, With[{tr = l2t[{1, 3, 5, 7, 9, 11}]}, {tr, inOrder[tr]}]]`
```

$$
\begin{aligned}
\bigl\{T_{\text{bal}},\; \mathrm{inOrder}(T_{\text{bal}})\bigr\} = {} & \{\text{node}(5,\text{node}(1,\text{empty},\text{node}(3,\text{empty},\text{empty})),
\\ &\qquad \text{node}(9,\text{node}(7,\text{empty},\text{empty}),\text{node}(11,\text{empty},\text{empty}))),\{1,3,5,7,9,11\}\}
\end{aligned}
$$

{{< marginnote >}}Section 2.3.4 (Exercises 2.68–2.70 — Huffman tree & SICP rock-song compression): Running {{< xref "alg:data-huffman" "full" >}} on the 8-symbol rock-song alphabet (`NA:16`, `YIP:9`, `SHA:3`, `A:2`, `GET:2`, `JOB:2`, `BOOM:1`, `WAH:1`) to compute exact codeword bit lengths, total Huffman bits ($84$), fixed-length bits ($108$), and the Shannon entropy lower bound ($82.83$ bits)!{{< /marginnote >}}

```js
await show`With[{freqs = {{"NA", 16}, {"YIP", 9}, {"SHA", 3}, {"A", 2}, {"GET", 2}, {"JOB", 2}, {"BOOM", 1}, {"WAH", 1}}}, With[{tree = First[NestWhile[With[{s = SortBy[#, Last]}, Append[Drop[s, 2], {branch[s[[1, 1]], s[[2, 1]]], s[[1, 2]] + s[[2, 2]]}]] &, freqs, Length[#] > 1 &]][[1]], walk = If[Head[#1] === branch, Join[#0[#1[[1]], Append[#2, 0]], #0[#1[[2]], Append[#2, 1]]], {#1 -> Length[#2]}] &}, With[{lens = Association[walk[tree, {}]], tot = Total[Last /@ freqs]}, {Values[lens], Total[#[[2]] lens[#[[1]]] & /@ freqs], 3 tot, N[-Total[(#[[2]]/tot) Log2[#[[2]]/tot] & /@ freqs] tot, 4]}]]]`
```

$$
\bigl\{\{\ell_i\},\; L_{\text{Huffman}},\; L_{\text{fixed}},\; 36\,H(p)\bigr\} = \{\{1,2,4,5,5,4,5,5\},84,108,82.83\}
$$

{{< marginnote >}}Section 2.4.2–2.4.3 (Tagged complex arithmetic — rectangular & polar dispatch): Pure tagged constructors `rect[x, y]` and `polar[r, th]` with generic `addComplex` and `mulComplex` seamlessly combining rectangular $3 + 4i$ with polar $2 e^{i\pi/3}$.{{< /marginnote >}}

```js
await show`With[{re = If[Head[#] === rect, #[[1]], #[[1]] Cos[#[[2]]]] &, im = If[Head[#] === rect, #[[2]], #[[1]] Sin[#[[2]]]] &, mag = If[Head[#] === polar, #[[1]], Sqrt[#[[1]]^2 + #[[2]]^2]] &, ang = If[Head[#] === polar, #[[2]], ArcTan[#[[1]], #[[2]]]] &}, With[{addC = Function[{z1, z2}, rect[re[z1] + re[z2], im[z1] + im[z2]]], mulC = Function[{z1, z2}, polar[mag[z1] mag[z2], ang[z1] + ang[z2]]]}, {addC[rect[3, 4], polar[2, Pi/3]], mulC[rect[3, 4], polar[2, Pi/3]]}]]`
```

$$
\bigl\{(3 + 4i) + 2e^{i\pi/3},\; (3 + 4i) \cdot 2e^{i\pi/3}\bigr\} = \left\{\text{rect}\left(4,4+\sqrt{3}\right),\text{polar}\left(10,\frac{\pi }{3}+\tan ^{-1}\left(\frac{4}{3}\right)\right)\right\}
$$

{{< marginnote >}}Section 2.5.3 (Generic sparse polynomial arithmetic & Exercise 2.91 `div-terms`): Multiplying sparse term lists $(x^3 + 2x + 1)(x^2 - 3x + 4)$ directly as `{{order, coeff}, ...}` pairs, and computing exact quotient and remainder of $(x^5 - 1) \div (x^2 - 1)$!{{< /marginnote >}}

```js
await show`With[{mulTerms = Function[{l1, l2}, Reverse[SortBy[Select[KeyValueMap[{#1, #2} &, Merge[Flatten[Table[t1[[1]] + t2[[1]] -> t1[[2]] t2[[2]], {t1, l1}, {t2, l2}]], Total]], #[[2]] != 0 &], First]]], p1 = {{3, 1}, {1, 2}, {0, 1}}, p2 = {{2, 1}, {1, -3}, {0, 4}}}, {mulTerms[p1, p2], PolynomialQuotientRemainder[x^5 - 1, x^2 - 1, x]}]`
```

$$
\bigl\{\mathrm{mulTerms}(P_1, P_2),\; \mathrm{div}(x^5 - 1,\, x^2 - 1)\bigr\} = \left\{\left(
\begin{array}{cc}
 5 & 1 \\
 4 & -3 \\
 3 & 6 \\
 2 & -5 \\
 1 & 5 \\
 0 & 4 \\
\end{array}
\right),\left\{x+x^3,-1+x\right\}\right\}
$$

{{< marginnote >}}Section 2.5.3 (Exercises 2.94–2.96 — Knuth's pseudoremainder & polynomial GCD over $\mathbb{Z}[x]$): On SICP's classic polynomials $P_1 = x^2 - 2x + 1$, $P_2 = 11x^2 + 7$, $P_3 = 13x + 5$ with $Q_1 = P_1 P_2$ and $Q_2 = P_1 P_3$, naive `PolynomialRemainder` creates fractional coefficients ($\frac{1458}{169}$), whereas pseudodivision with integerizing factor $c^{1 + O_1 - O_2}$ followed by content GCD removal recovers the exact primitive integer GCD $P_1 = x^2 - 2x + 1$!{{< /marginnote >}}

```js
await show`With[{p1 = x^2 - 2 x + 1, p2 = 11 x^2 + 7, p3 = 13 x + 5, pseudoRem = Function[{a, b}, With[{c = Coefficient[b, x, Exponent[b, x]], o1 = Exponent[a, x], o2 = Exponent[b, x]}, PolynomialRemainder[Expand[c^(1 + o1 - o2) a], b, x]]]}, With[{q1 = Expand[p1 p2], q2 = Expand[p1 p3]}, With[{naiveR = PolynomialRemainder[q1, q2, x], rawG = First[NestWhile[{#[[2]], pseudoRem[#[[1]], #[[2]]]} &, {q1, q2}, #[[2]] =!= 0 &]]}, With[{g = Simplify[rawG / (GCD @@ CoefficientList[rawG, x])]}, {naiveR, Expand[g]}]]]]`
```

$$
\bigl\{\mathrm{rem}_{\text{naive}}(Q_1, Q_2),\; \gcd_{\mathbb{Z}[x]}(Q_1, Q_2)\bigr\} = \left\{\frac{1458}{169}-\frac{2916 x}{169}+\frac{1458 x^2}{169},1-2 x+x^2\right\}
$$

## Exercises {#sec:data-exercises}

{{< thm kind="exercise" note="Exercise 2.97 — Reducing Rational Functions to Lowest Terms" label="ex:data-reduce-poly" >}}
Given the four polynomials $p_1(x) = x + 1$, $p_2(x) = x^3 - 1$, $p_3(x) = x$, and $p_4(x) = x^2 - 1$, form the rational functions $r_1 = p_1/p_2$ and $r_2 = p_3/p_4$, compute $r_1 + r_2$ by cross-multiplication, and reduce numerator and denominator to lowest primitive integer terms via polynomial GCD (`reduce-poly`).
{{< /thm >}}

{{< details summary="Solution" >}}
Cross-multiplying gives numerator $N(x) = p_1(x) p_4(x) + p_3(x) p_2(x) = (x+1)(x^2-1) + x(x^3-1) = x^4 + x^3 + x^2 - 2x - 1$ and denominator $D(x) = p_2(x) p_4(x) = (x^3-1)(x^2-1) = x^5 - x^3 - x^2 + 1$. Both share the common factor $\gcd(N, D) = x - 1$; dividing out $x - 1$ yields the irreducible rational function $\frac{x^3 + 2x^2 + 3x + 1}{x^4 + x^3 - x - 1}$.

{{< marginnote >}}Verifying SICP Exercise 2.97's rational-function addition $r_1 + r_2 = \frac{x+1}{x^3-1} + \frac{x}{x^2-1}$ and exact reduction by `PolynomialGCD`.{{< /marginnote >}}

```js
await show`With[{p1 = x + 1, p2 = x^3 - 1, p3 = x, p4 = x^2 - 1}, With[{num = Expand[p1 p4 + p3 p2], den = Expand[p2 p4]}, With[{g = PolynomialGCD[num, den]}, {g, PolynomialQuotient[num, g, x]/PolynomialQuotient[den, g, x]}]]]`
```

$$
\bigl\{\gcd(N, D),\; (r_1 + r_2)_{\text{reduced}}\bigr\} = \left\{-1+x,\frac{1+3 x+2 x^2+x^3}{-1-x+x^3+x^4}\right\}
$$
{{< /details >}}
