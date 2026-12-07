---
title: "The Riordan Group: Constructors, Production Matrices, and Inverses"
linkTitle: "The Riordan Group"
weight: 30
label: "ch:riordan"
---

{{< newthought "Lower-triangular matrices of combinatorial numbers" />}} — Pascal's triangle $\mathcal{P}$, the Catalan triangle $\mathcal{C}$, the Stirling triangles $\mathcal{S}$ and $\mathfrak{s}$ of {{< xref "ch:fdiff" "full" >}}, and the unsigned Laguerre triangle — are not isolated curiosities. They are elements of the **Riordan group**,{{< cite "shapiro1991,sprugnoli1994,barry2016,nocentini2018" >}} an infinite-dimensional group of matrices parameterized by pairs of formal power series $(d(t), h(t))$. This chapter builds the Riordan group from the ground up through three equivalent constructors (series convolution, recurrence relations, and $(A, Z)$-sequences), establishes the Fundamental Theorem of Riordan Arrays and group inversion, and proves the **Production-Matrix Inspection Theorem**{{< cite "deutsch2005" >}} that instantaneously separates ordinary from exponential Riordan arrays — uncovering Bernoulli numbers and Stirling powers inside the strictly lower Pascal matrix along the way.

## Ordinary and Exponential Riordan Arrays {#sec:riordan-defs}

Let $\mathbb{C}[\![t]\!]$ be the ring of formal power series, let $\mathcal{F}_0 = \{d(t) = \sum_{n \ge 0} d_n t^n : d_0 \ne 0\}$ be the set of multiplicatively invertible series, and let $\mathcal{F}_1 = \{h(t) = \sum_{n \ge 1} h_n t^n : h_0 = 0,\; h_1 \ne 0\}$ be the set of *delta series* (series invertible under formal composition). Indexing rows and columns from $0$, a pair $(d, h) \in \mathcal{F}_0 \times \mathcal{F}_1$ defines two canonical infinite lower-triangular matrices.{{< index "Riordan array" >}}{{< index "exponential Riordan array" >}}

{{< definition note="Ordinary and Exponential Riordan Arrays" label="def:riordan-array" >}}
For $d \in \mathcal{F}_0$ and $h \in \mathcal{F}_1$:

1. The **ordinary Riordan array** $\mathcal{R}(d, h) = (d_{n,k})_{n,k \ge 0}$ has $k$-th column generating function $d(t) h(t)^k$, meaning

$$
d_{n,k} = [t^n]\, d(t)\, h(t)^k \qquad (n, k \ge 0). \label{eq:riordan-ord-def}
$$

2. The **exponential Riordan array** $\mathcal{R}_{\text{exp}}(d, h) = (d_{n,k}^{\text{exp}})_{n,k \ge 0}$ has $k$-th column exponential generating function $d(t)\,\frac{h(t)^k}{k!}$, meaning

$$
d_{n,k}^{\text{exp}} = \frac{n!}{k!}\, [t^n]\, d(t)\, h(t)^k = \frac{n!}{k!}\, d_{n,k} \qquad (n, k \ge 0). \label{eq:riordan-exp-def}
$$
{{< /definition >}}

Because $h(t) = h_1 t + O(t^2)$ starts at order $1$, $[t^n] d(t) h(t)^k = 0$ whenever $k > n$, so both $\mathcal{R}(d, h)$ and $\mathcal{R}_{\text{exp}}(d, h)$ are lower triangular with non-zero diagonal entries $d_{n,n} = d_{n,n}^{\text{exp}} = d_0 h_1^n$ (in particular, every $m \times m$ leading principal submatrix is invertible; when $d_0 = h_1 = 1$ the matrix is *unipotent*, with all $1$s on the main diagonal). Introducing the factorial diagonal matrix

$$
F = \operatorname{diag}(0!, 1!, 2!, \dots),
$$

equation {{< eqref "eq:riordan-exp-def" >}} reads as a pure diagonal similarity:

$$
\mathcal{R}_{\text{exp}}(d, h) = F\, \mathcal{R}(d, h)\, F^{-1}. \label{eq:riordan-Fconj}
$$

This conjugation makes the ordinary and exponential Riordan groups isomorphic as abstract groups, while dramatically changing the numerical entries and production-matrix structure of their matrices.

## Three Equivalent Constructions {#sec:riordan-ctors}

In symbolic simulation we encounter lower-triangular triangles from three different directions: as power-series convolutions, as local lattice-path recurrences, and as $(A, Z)$-sequence generators. All three construct the same algebraic object.{{< cite "merlini2007,barry2016,nocentini2018" >}}

### Construction I: Series Convolution

Writing $d(t) = 1 + \sum_{i \ge 1} d_i t^i$ and $h(t) = t\bigl(1 + \sum_{i \ge 1} h_i t^i\bigr)$ directly expands {{< eqref "eq:riordan-ord-def" >}} into the generic unipotent Riordan array:

$$
\mathcal{R}(d, h) = \begin{pmatrix}
1 & 0 & 0 & 0 & \cdots \\
d_1 & 1 & 0 & 0 & \cdots \\
d_2 & d_1 + h_1 & 1 & 0 & \cdots \\
d_3 & d_1 h_1 + d_2 + h_2 & d_1 + 2h_1 & 1 & \cdots \\
d_4 & d_1 h_2 + d_2 h_1 + d_3 + h_3 & 2d_1 h_1 + d_2 + h_1^2 + 2h_2 & d_1 + 3h_1 & \cdots \\
\vdots & \vdots & \vdots & \vdots & \ddots
\end{pmatrix}. \label{eq:riordan-generic}
$$

Specializing $d(t) = \frac{1}{1 - t}$ and $h(t) = \frac{t}{1 - t}$ gives $[t^n]\frac{t^k}{(1 - t)^{k+1}} = \binom{n}{k}$, recovering Pascal's triangle $\mathcal{P} = \mathcal{R}\!\left(\frac{1}{1-t}, \frac{t}{1-t}\right)$.

### Construction II: Recurrence Relations

Many combinatorial triangles arise from local weighted step rules on the lattice $\mathbb{N}^2$. A canonical four-parameter family — encompassing Motzkin, Delannoy, and Schröder triangles — is generated from $d_{0,0} = 1$ by the three-term recurrence

$$
d_{n,k} = a\, d_{n-1, k-1} + b_k\, d_{n-1, k} + c\, d_{n-1, k+1} \quad (n \ge 1), \qquad
b_k = \begin{cases} \bar{b}, & k = 0, \\ b, & k \ge 1, \end{cases} \label{eq:riordan-rec}
$$

with $d_{n, -1} = 0$. The leading $4 \times 4$ block is

$$
M(a, b, \bar{b}, c) = \begin{pmatrix}
1 & 0 & 0 & 0 \\
\bar{b} & a & 0 & 0 \\
\bar{b}^2 + ac & \bar{b}a + ab & a^2 & 0 \\
\bar{b}^3 + 2\bar{b}ac + abc & \bar{b}^2 a + \bar{b}ab + 2a^2 c + ab^2 & \bar{b}a^2 + 2a^2 b & a^3
\end{pmatrix}.
$$

Setting $a = 1$ and $\bar{b} = b$ yields the **Toeplitz specialization** $d_{n,k} = d_{n-1,k-1} + b\, d_{n-1,k} + c\, d_{n-1,k+1}$: for $(b, c) = (1, 1)$ its zero-th column holds the Motzkin numbers $1, 1, 2, 4, 9, \dots$; for $(b, c) = (2, 1)$ it yields the central-binomial-style triangle $1, 2, 5, 14, 42, \dots$ (the Catalan numbers!).

### Construction III: $(A, Z)$-Sequences

The Rogers–Merlini–Sprugnoli theorem characterizes *every* ordinary Riordan array by two sequences governing how row $n + 1$ is synthesized from row $n$.{{< cite "merlini2007" >}}{{< index "A-sequence" >}}{{< index "Z-sequence" >}}

{{< theorem note="A- and Z-Sequence Characterization" label="thm:riordan-az" >}}
A proper lower-triangular matrix $M = (d_{n,k})_{n,k \ge 0}$ with $d_{0,0} = d_0 \ne 0$ is an ordinary Riordan array $\mathcal{R}(d, h)$ if and only if there exist formal power series $A(t) = \sum_{j \ge 0} a_j t^j$ ($a_0 \ne 0$) and $Z(t) = \sum_{j \ge 0} z_j t^j$ such that for all $n, k \ge 0$,

$$
d_{n+1, 0} = \sum_{j \ge 0} z_j\, d_{n, j}, \qquad d_{n+1, k+1} = \sum_{j \ge 0} a_j\, d_{n, k+j}. \label{eq:riordan-az-rec}
$$

The generating functions $(d, h)$ and $(A, Z)$ uniquely determine one another through the functional equations

$$
h(t) = t\, A\bigl(h(t)\bigr), \qquad d(t) = \frac{d_0}{1 - t\, Z\bigl(h(t)\bigr)}. \label{eq:riordan-az-gf}
$$
{{< /theorem >}}

{{< proof >}}
Multiply the second relation in {{< eqref "eq:riordan-az-rec" >}} by $t^{n+1}$ and sum over $n \ge 0$: the left-hand side is $d(t) h(t)^{k+1}$ (since $d_{0, k+1} = 0$), while the right-hand side is

$$
t\sum_{j \ge 0} a_j \sum_{n \ge 0} d_{n, k+j} t^n = t\sum_{j \ge 0} a_j\, d(t) h(t)^{k+j} = t\, d(t) h(t)^k A\bigl(h(t)\bigr).
$$

Cancelling the invertible factor $d(t) h(t)^k$ leaves $h(t) = t\, A(h(t))$. Doing the same for the first relation gives $d(t) - d_0 = t\sum_{j \ge 0} z_j d(t) h(t)^j = t\, d(t) Z(h(t))$, which solves directly for $d(t) = d_0 / (1 - t\, Z(h(t)))$. Conversely, given $(d, h) \in \mathcal{F}_0 \times \mathcal{F}_1$, composing with $\bar{h}$ defines $A(y) = y/\bar{h}(y)$ (with $a_0 = 1/\bar{h}'(0) = h_1 \ne 0$) and $Z(y) = \bigl(1 - d_0/d(\bar{h}(y))\bigr)/\bar{h}(y)$, reversing every step.
{{< /proof >}}

Three benchmark instantiations illustrate {{< xref "thm:riordan-az" "full" >}} immediately:

- **Pascal's triangle $\mathcal{P}$:** $A(t) = 1 + t$ and $Z(t) = 1$ give $d_{n+1,0} = d_{n,0}$ and $d_{n+1,k+1} = d_{n,k} + d_{n,k+1}$, recovering $\binom{n}{k}$.
- **Catalan's triangle $\mathcal{C}$:** $A(t) = Z(t) = \frac{1}{1 - t}$ give $h(t) = \frac{t}{1 - h(t)} \implies h(t) = \frac{1 - \sqrt{1 - 4t}}{2} = t C(t)$ and $d(t) = C(t) = \frac{1 - \sqrt{1 - 4t}}{2t}$ (Exercise {{< xref "ex:riordan-cat-az" >}}), generating the Catalan numbers $1, 1, 2, 5, 14, 42, 132, \dots$ in both column $0$ and column $1$.
- **Generic symbolic $\mathcal{R}_{A,Z}$:** Taking $A(t) = 1 + \sum_{j \ge 1} a_j t^j$ and $Z(t) = 1 + \sum_{j \ge 1} z_j t^j$ synthesizes a universal symbolic Riordan triangle whose recurrence coefficients appear directly in its production matrix {{< eqref "eq:riordan-P-az" >}} below.

## The Fundamental Theorem and the Riordan Group Inverse {#sec:riordan-group}

How does a Riordan array act on a column vector of sequence coefficients? The answer — Sprugnoli's **Fundamental Theorem of Riordan Arrays (FTRA)**{{< cite "sprugnoli1994" >}}{{< index "Fundamental Theorem of Riordan Arrays" >}} — converts combinatorial sums into formal power-series substitutions.

{{< theorem note="Fundamental Theorem of Riordan Arrays (FTRA)" label="thm:riordan-ftra" >}}
Let $\mathcal{R}(d, h) = (d_{n,k})_{n,k \ge 0}$ be an ordinary Riordan array and let $f(t) = \sum_{k \ge 0} f_k t^k$ be any formal power series. Then for every $n \ge 0$,

$$
\sum_{k=0}^{n} d_{n,k}\, f_k = [t^n]\, d(t)\, f\bigl(h(t)\bigr). \label{eq:riordan-ftra}
$$
{{< /theorem >}}

{{< proof >}}
Since $d_{n,k} = 0$ for $k > n$, we may extend the sum to all $k \ge 0$ and pull out $[t^n]$ by linearity (only finitely many terms contribute to $t^n$ because $h(t)^k = O(t^k)$):

$$
\sum_{k=0}^{n} d_{n,k}\, f_k = \sum_{k \ge 0} f_k\, [t^n]\bigl(d(t) h(t)^k\bigr) = [t^n]\, d(t) \sum_{k \ge 0} f_k\, h(t)^k = [t^n]\, d(t)\, f\bigl(h(t)\bigr). \qedhere
$$
{{< /proof >}}

Applying {{< eqref "eq:riordan-ftra" >}} column by column to the product of two Riordan arrays establishes the **Riordan group law** and exact inversion formula.{{< index "Riordan group" >}}{{< index "compositional inverse" >}}

{{< corollary note="Riordan Group Law and Group Inverse" label="cor:riordan-group" >}}
Under matrix multiplication, the set of ordinary Riordan arrays forms a non-abelian group with identity $I = \mathcal{R}(1, t)$, multiplication law

$$
\mathcal{R}(d_1, h_1)\, \mathcal{R}(d_2, h_2) = \mathcal{R}\bigl(d_1(t)\, d_2(h_1(t)),\; h_2(h_1(t))\bigr), \label{eq:riordan-mult}
$$

and inverse

$$
\mathcal{R}(d, h)^{-1} = \mathcal{R}\!\left(\frac{1}{d(\bar{h}(t))},\; \bar{h}(t)\right), \label{eq:riordan-inv}
$$

where $\bar{h} \in \mathcal{F}_1$ is the compositional inverse of $h$ satisfying $\bar{h}(h(t)) = h(\bar{h}(t)) = t$. By the conjugation {{< eqref "eq:riordan-Fconj" >}}, the exponential Riordan arrays obey the identical multiplication and inversion laws:

$$
\mathcal{R}_{\text{exp}}(d_1, h_1)\, \mathcal{R}_{\text{exp}}(d_2, h_2) = \mathcal{R}_{\text{exp}}\bigl(d_1(t)\, d_2(h_1(t)),\; h_2(h_1(t))\bigr), \qquad
\mathcal{R}_{\text{exp}}(d, h)^{-1} = \mathcal{R}_{\text{exp}}\!\left(\frac{1}{d(\bar{h}(t))},\; \bar{h}(t)\right).
$$
{{< /corollary >}}

{{< proof >}}
The $k$-th column of $\mathcal{R}(d_1, h_1)\mathcal{R}(d_2, h_2)$ is the action of $\mathcal{R}(d_1, h_1)$ on the $k$-th column of $\mathcal{R}(d_2, h_2)$, whose generating function is $f(t) = d_2(t) h_2(t)^k$. By {{< xref "thm:riordan-ftra" "full" >}}, its generating function is $d_1(t) d_2(h_1(t))\bigl[h_2(h_1(t))\bigr]^k$, proving {{< eqref "eq:riordan-mult" >}}. Setting $d_2(t) = 1/d_1(\bar{h}_1(t))$ and $h_2(t) = \bar{h}_1(t)$ gives $d_1(t) / d_1(\bar{h}_1(h_1(t))) = 1$ and $\bar{h}_1(h_1(t)) = t$, proving {{< eqref "eq:riordan-inv" >}}. For exponential arrays, $\bigl(F\mathcal{R}_1 F^{-1}\bigr)\bigl(F\mathcal{R}_2 F^{-1}\bigr) = F(\mathcal{R}_1 \mathcal{R}_2)F^{-1}$.
{{< /proof >}}

Applying {{< eqref "eq:riordan-inv" >}} to our two ordinary benchmarks gives closed-form matrix inverses instantaneously:

- **Pascal inverse $\mathcal{P}^{-1}$:** For $h(t) = \frac{t}{1 - t}$, solving $y = \frac{t}{1 - t}$ yields the compositional inverse $\bar{h}(y) = \frac{y}{1 + y}$ (with $\bar{\bar{h}}(t) = \frac{t}{1 - t}$), and $1/d(\bar{h}(t)) = 1 - \frac{t}{1 + t} = \frac{1}{1 + t}$. Thus

$$
\mathcal{P}^{-1} = \mathcal{R}\!\left(\frac{1}{1 + t},\; \frac{t}{1 + t}\right) = \Bigl((-1)^{n-k}\binom{n}{k}\Bigr)_{n,k \ge 0}.
$$

- **Catalan inverse $\mathcal{C}^{-1}$:** For $h(t) = t C(t) = \frac{1 - \sqrt{1 - 4t}}{2}$, solving $y = \frac{1 - \sqrt{1 - 4t}}{2}$ yields the polynomial compositional inverse $\bar{h}(y) = y(1 - y)$. Since $d(t) = C(t) = h(t)/t$, we have $d(\bar{h}(t)) = t/\bar{h}(t) = \frac{1}{1 - t}$, whence $1/d(\bar{h}(t)) = 1 - t$ and

$$
\mathcal{C}^{-1} = \mathcal{R}\bigl(1 - t,\; t(1 - t)\bigr), \qquad (\mathcal{C}^{-1})_{n,k} = [t^{n-k}](1 - t)^{k+1} = (-1)^{n-k}\binom{k + 1}{n - k},
$$

a sparse banded triangle whose columns are alternating rows of Pascal's triangle!

## Production Matrices and the Inspection Theorem {#sec:riordan-prod}

Given a raw lower-triangular matrix $M$ — say, the output of a matrix function $f(\mathcal{P})$ or $f(\mathcal{C})$ in Part II — how can we tell immediately whether $M$ belongs to the ordinary Riordan group, the exponential Riordan group, or neither? The diagnostic instrument is the **production matrix**{{< cite "deutsch2005,barry2016" >}}{{< index "production matrix" >}} (also called the *Stieltjes matrix*).

Let $U = (\delta_{i+1, j})_{i,j \ge 0}$ be the infinite upper-shift matrix with $1$s on the first superdiagonal and $0$s elsewhere. Left-multiplying any matrix $M$ by $U$ deletes row $0$ and shifts every subsequent row up by one: $(UM)_{n,k} = d_{n+1,k}$.

{{< definition note="Ordinary and Exponential Production Matrices" label="def:riordan-prod" >}}
For any invertible lower-triangular matrix $M$:

1. Its **ordinary production matrix** is

$$
P_M := M^{-1} U M, \label{eq:riordan-pm-ord}
$$

uniquely characterized by $M P_M = U M$ (right-multiplication by $P_M$ generates each row of $M$ from the previous row).

2. Its **exponential production matrix** is the factorial conjugate

$$
P_M^{\text{exp}} := F^{-1} P_M F = F^{-1} M^{-1} U M F = B^{-1} (F^{-1} U F) B, \qquad B := F^{-1} M F, \label{eq:riordan-pm-exp}
$$

where $(F^{-1} U F)_{i, j} = (i + 1)\delta_{i+1, j}$ is the differentiation shift matrix with superdiagonal $(1, 2, 3, \dots)$.
{{< /definition >}}

When working with an $m \times m$ finite truncation of $M$, the last row of $U_m$ is identically zero, which contaminates only the last row of $M_m^{-1} U_m M_m$; discarding the last row and last column therefore yields the exact $(m - 1) \times (m - 1)$ leading principal submatrix of the infinite production matrix $P_M$ (or $P_M^{\text{exp}}$).

Because $M$ is lower triangular and $U$ shifts up by one, both $P_M$ and $P_M^{\text{exp}}$ are **lower Hessenberg** matrices (all entries above the first superdiagonal vanish). Inside this Hessenberg shell, ordinary and exponential Riordan arrays leave unmistakable visual fingerprints.

{{< theorem note="Production-Matrix Inspection Theorem" label="thm:riordan-inspect" >}}
Let $M = (d_{n,k})_{n,k \ge 0}$ be a proper lower-triangular matrix ($d_{n,n} \ne 0$ for all $n \ge 0$), with ordinary production matrix $P_M = (p_{i,j})$ and exponential production matrix $P_M^{\text{exp}} = (q_{i,j}) = F^{-1} P_M F$. Then:

1. **Ordinary criterion:** $M$ is an ordinary Riordan array $\mathcal{R}(d, h)$ if and only if columns $j \ge 1$ of $P_M$ are downward-shifted copies of column $1$:

$$
P_M = \begin{pmatrix}
z_0 & a_0 & 0 & 0 & \cdots \\
z_1 & a_1 & a_0 & 0 & \cdots \\
z_2 & a_2 & a_1 & a_0 & \cdots \\
z_3 & a_3 & a_2 & a_1 & \cdots \\
\vdots & \vdots & \vdots & \vdots & \ddots
\end{pmatrix}, \label{eq:riordan-P-az}
$$

where $(z_i)$ and $(a_i)$ are precisely the $Z$- and $A$-sequences of {{< xref "thm:riordan-az" "full" >}} (with $p_{i,j} = p_{i-j+1, 1} = a_{i-j+1}$ for $j \ge 1$, $i \ge j - 1$).

2. **Exponential criterion:** $M$ is an exponential Riordan array $\mathcal{R}_{\text{exp}}(d, h)$ if and only if every diagonal of $P_M^{\text{exp}}$ is an arithmetic progression — equivalently, there exist sequences $(c_r)_{r \ge 0}$ and $(\tilde{r}_s)_{s \ge 0}$ ($\tilde{r}_0 \ne 0$) such that

$$
q_{i, k} = c_{i-k} + k\, \tilde{r}_{i-k+1} \qquad (i \ge k - 1,\; \text{with } c_{-1} = 0), \label{eq:riordan-P-exp-ap}
$$

so the second difference vanishes identically along every diagonal: $q_{i+2, k+2} - 2 q_{i+1, k+1} + q_{i, k} = 0$.
{{< /theorem >}}

{{< proof >}}
**Part 1 (Ordinary).** Writing out the $(n, k)$ entry of $M P_M = U M$ gives

$$
d_{n+1, k} = \sum_{i \ge 0} d_{n, i}\, p_{i, k}.
$$

Comparing directly with {{< eqref "eq:riordan-az-rec" >}}, the matrix $P_M$ has column $0$ equal to $(z_0, z_1, z_2, \dots)^\top$ and column $k \ge 1$ equal to $(0, \dots, 0, a_0, a_1, a_2, \dots)^\top$ (starting at row $k - 1$) if and only if $M$ obeys the $(A, Z)$-recurrence {{< eqref "eq:riordan-az-rec" >}}, which by {{< xref "thm:riordan-az" "full" >}} holds if and only if $M = \mathcal{R}(d, h)$.

**Part 2 (Exponential).** Set $B := F^{-1} M F$, so $M = \mathcal{R}_{\text{exp}}(d, h)$ if and only if $B = \mathcal{R}(d, h)$, and {{< eqref "eq:riordan-pm-exp" >}} reads $(F^{-1} U F) B = B P_M^{\text{exp}}$. Left-multiplying any column vector $(f_0, f_1, f_2, \dots)^\top$ by $F^{-1} U F$ yields $(1 f_1, 2 f_2, 3 f_3, \dots)^\top$, which is the action of formal differentiation $\frac{d}{dt}$ on the generating function $f(t) = \sum_{n \ge 0} f_n t^n$. If $B = \mathcal{R}(d, h)$, differentiating its $k$-th column generating function $d(t) h(t)^k$ produces

$$
\frac{d}{dt}\bigl(d(t) h(t)^k\bigr) = d(t) h(t)^k\,\frac{d'(t)}{d(t)} + k\, d(t) h(t)^{k-1}\, h'(t).
$$

Because $h \in \mathcal{F}_1$ has compositional inverse $\bar{h}$, we expand $d'(t)/d(t) = C(h(t)) = \sum_{r \ge 0} c_r h(t)^r$ and $h'(t) = R(h(t)) = \sum_{s \ge 0} \tilde{r}_s h(t)^s$ (with $\tilde{r}_0 = h'(0) = h_1 \ne 0$). Substituting gives

$$
\frac{d}{dt}\bigl(d(t) h(t)^k\bigr) = \sum_{i \ge k - 1} \bigl(c_{i-k} + k\,\tilde{r}_{i-k+1}\bigr)\, d(t) h(t)^i,
$$

with $c_{-1} := 0$. Comparing with the $k$-th column of $B P_M^{\text{exp}}$ — whose generating function is $\sum_{i \ge k-1} q_{i,k}\, d(t) h(t)^i$ — yields {{< eqref "eq:riordan-P-exp-ap" >}} uniquely. Conversely, if $P_M^{\text{exp}}$ satisfies {{< eqref "eq:riordan-P-exp-ap" >}} with $\tilde{r}_0 \ne 0$, solving the formal differential equations $h'(t) = R(h(t))$ ($h(0) = 0$) and $d'(t)/d(t) = C(h(t))$ ($d(0) = d_{0,0}$) constructs unique series $(d, h) \in \mathcal{F}_0 \times \mathcal{F}_1$ whose exponential Riordan array shares the same initial row and production matrix as $M$, hence equals $M$.
{{< /proof >}}

## Showcase of Classical Triangles and the Strictly Lower Pascal Matrix {#sec:riordan-showcase}

Four canonical triangles showcase the full diagnostic power of {{< xref "thm:riordan-inspect" "full" >}} (visualized together in {{< xref "fig:riordan-prod" "full" >}}):

1. **Pascal's triangle $\mathcal{P} = \mathcal{R}\!\left(\frac{1}{1-t}, \frac{t}{1-t}\right)$:** $P_{\mathcal{P}}$ is the shifted bidiagonal matrix with $1$s on the main diagonal and first superdiagonal ($A(t) = 1 + t$, $Z(t) = 1$). Remarkably, $\mathcal{P}$ is *simultaneously* an exponential Riordan array $\mathcal{P} = \mathcal{R}_{\text{exp}}(e^t, t)$ (since $\frac{n!}{k!}[t^n]e^t t^k = \binom{n}{k}$), whose $P_{\mathcal{P}}^{\text{exp}}$ has $1$s on the main diagonal and $(1, 2, 3, \dots)$ on the superdiagonal ($C(y) = 1$, $R(y) = 1$).
2. **Catalan's triangle $\mathcal{C} = \mathcal{R}(C(t), t C(t))$:** $P_{\mathcal{C}}$ is the lower-Hessenberg Toeplitz matrix of all $1$s on and below the first superdiagonal ($A(t) = Z(t) = \frac{1}{1-t}$), confirming $\mathcal{C}$ is ordinary (and not exponential).
3. **Pure Stirling II triangle $\mathcal{S}_{\text{pure}} = \mathcal{R}_{\text{exp}}(1, e^t - 1)$:** Here $C(y) = 0$ and $h'(t) = e^t = 1 + h(t)$, so $R(y) = 1 + y$ ($\tilde{r}_0 = \tilde{r}_1 = 1$). Thus $P_{\mathcal{S}_{\text{pure}}}^{\text{exp}}$ has main diagonal $(0, 1, 2, 3, \dots)$ and superdiagonal $(1, 2, 3, 4, \dots)$ — pure arithmetic progressions — while its ordinary production matrix has diagonal $(0, 1, 2, 3, \dots)$ and superdiagonal $(1, 1, 1, \dots)$, failing the shifted-column test. Thus $\mathcal{S}_{\text{pure}}$ is exponential and *not* ordinary.
4. **Exponential Pascal / Unsigned Laguerre triangle (OEIS A021009{{< cite "oeis" >}}):** Applying the exponential lifting {{< eqref "eq:riordan-Fconj" >}} to Pascal's generating functions $d(t) = \frac{1}{1-t}, h(t) = \frac{t}{1-t}$ produces{{< cite "barry2016,nocentini2018" >}}

$$
\mathcal{L}_{\text{Lag}} := \mathcal{R}_{\text{exp}}\!\left(\frac{1}{1 - t},\; \frac{t}{1 - t}\right) = F \mathcal{P} F^{-1} = \left(\frac{n!}{k!}\binom{n}{k}\right)_{n,k \ge 0}. \label{eq:riordan-laguerre}
$$

Here $d'(t)/d(t) = \frac{1}{1-t} = 1 + h(t)$ ($c_0 = c_1 = 1$) and $h'(t) = \frac{1}{(1-t)^2} = (1 + h(t))^2 = 1 + 2h(t) + h(t)^2$ ($\tilde{r}_0 = 1, \tilde{r}_1 = 2, \tilde{r}_2 = 1$). By {{< eqref "eq:riordan-P-exp-ap" >}}, $P_{\mathcal{L}_{\text{Lag}}}^{\text{exp}}$ is the tridiagonal matrix with three simultaneous arithmetic progressions — superdiagonal $k$ ($1, 2, 3, \dots$), main diagonal $2k + 1$ ($1, 3, 5, \dots$), and subdiagonal $k + 1$ ($1, 2, 3, \dots$) — whereas its ordinary production matrix has squares $(1, 4, 9, 16, \dots)$ on the subdiagonal.

{{< fig src="images/simulation-methods/riordan-prod.svg" label="fig:riordan-prod" alt="Four side-by-side matrix-structure panels displaying the 6 by 6 production matrices of four classical triangles. Top-left: ordinary production matrix of Pascal P, bidiagonal with 1s on main and superdiagonals. Top-right: ordinary production matrix of Catalan C, lower Hessenberg filled uniformly with 1s. Bottom-left: exponential production matrix of pure Stirling II, bidiagonal with arithmetic progressions 0..5 on main diagonal and 1..5 on superdiagonal. Bottom-right: exponential production matrix of Laguerre A021009, tridiagonal with arithmetic progressions 1..5 on sub- and superdiagonals and odd numbers 1, 3, 5, 7, 9, 11 on the main diagonal." short="Production-matrix signatures of ordinary and exponential Riordan arrays" >}}The Production-Matrix Inspection Theorem ({{< xref "thm:riordan-inspect" "full" >}}) in visual form. Top row (ordinary $P_M$): Pascal $\mathcal{P}$ (shifted bidiagonal, $A = 1 + t, Z = 1$) and Catalan $\mathcal{C}$ (Toeplitz lower-Hessenberg of all $1$s, $A = Z = \frac{1}{1-t}$), both showing exact downward-shifted copies of column $1$. Bottom row (exponential $P_M^{\text{exp}}$): pure Stirling II $\mathcal{S}_{\text{pure}}$ and the exponential Pascal / unsigned Laguerre triangle A021009, both showing pure arithmetic progressions along every diagonal. Computed and drawn by the Wolfram kernel.{{< /fig >}}

### Strictly Lower Pascal $\bar{\mathcal{P}} = \mathcal{P} - I$: Bernoulli Numbers and Stirling Powers

A remarkable bridge back to {{< xref "ch:fdiff" "full" >}} appears when we strip the main diagonal from Pascal's matrix to form the strictly lower-triangular matrix $\bar{\mathcal{P}} := \mathcal{P} - I$, with entries $\bar{\mathcal{P}}_{i,j} = \binom{i}{j}$ for $j < i$ and $0$ otherwise.{{< cite "nocentini2018" >}} Two independent structures emerge at once:

1. **Bernoulli numbers in the production matrix.** Deleting the zero top row and zero rightmost column of $\bar{\mathcal{P}}$ produces the invertible lower-triangular matrix $\widetilde{\mathcal{P}} = \bigl(\binom{n+1}{k}\bigr)_{n,k \ge 0}$. Because the classical Bernoulli numbers satisfy $\sum_{k=0}^{n}\binom{n+1}{k} B_k = \delta_{n,0}$, column $0$ of $\widetilde{\mathcal{P}}^{-1}$ consists precisely of $B_0, B_1, B_2, \dots$. Passing to the exponential production matrix $P_{\widetilde{\mathcal{P}}}^{\text{exp}}$ reveals the scaled Bernoulli numbers $B_r^+/r!$ ($B_1^+ = +\frac{1}{2}$, $B_2/2! = \frac{1}{12}$, $B_3/3! = 0$, $B_4/4! = -\frac{1}{720}$, $B_5/5! = 0$, $B_6/6! = \frac{1}{30240}, \dots$) marching down every column $k \ge 1$ below the superdiagonal $(2, 3, 4, 5, \dots)$! Notice that row $0$, column $0$ equals $1$ while the rest of the main diagonal equals $\frac{1}{2}$, immediately alerting us via {{< xref "thm:riordan-inspect" "full" >}} that $\widetilde{\mathcal{P}}$ is *not* an exponential Riordan array.
2. **Stirling II numbers in every power $\bar{\mathcal{P}}^j / j!$.** Viewing $\mathcal{P} = \mathcal{R}_{\text{exp}}(e^t, t)$ inside the exponential Appell subgroup ($h(t) = t$) shows that $\bar{\mathcal{P}} = \mathcal{P} - I = \mathcal{R}_{\text{exp}}(e^t - 1, t)$ (an improper exponential Appell array with $d_0 = 0$). Because multiplication in the Appell subgroup simply multiplies the first series, taking the $j$-th matrix power and dividing by $j!$ yields

$$
\frac{\bar{\mathcal{P}}^j}{j!} = \mathcal{R}_{\text{exp}}\!\left(\frac{(e^t - 1)^j}{j!},\; t\right)
\implies
\left(\frac{\bar{\mathcal{P}}^j}{j!}\right)_{n, k} = \frac{n!}{k!}\,[t^{n-k}]\frac{(e^t - 1)^j}{j!} = \binom{n}{k}\left\{n - k \atop j\right\} \qquad (n \ge k). \label{eq:riordan-pbar-pow}
$$

In particular, column $k = 0$ of $\bar{\mathcal{P}}^j / j!$ is *literally* the $j$-th column of the Stirling II triangle $\left\{n \atop j\right\}$ — for $j = 3$, reading down column $0$ from row $3$ gives $1, 6, 25, 90, 301, 966, 3025, \dots$ — foreshadowing the deep algebraic entanglement between $\mathcal{P}$ and $\mathcal{S}$ that will dominate Part II.

## In Wolfram Language {#sec:riordan-wl}

We implement pure one-line Riordan constructors, production matrices, group inverses, and the strictly lower Pascal identities directly in the Wolfram kernel.

{{< marginnote >}}Construction I (series convolution): building the symbolic $4 \times 4$ unipotent ordinary Riordan array {{< eqref "eq:riordan-generic" >}} directly from truncated power series $d(t)$ and $h(t)$.{{< /marginnote >}}

```js
await show`With[{df = 1 + Sum[Subscript[d, j] t^j, {j, 1, 3}], hf = t + Sum[Subscript[h, j] t^(j + 1), {j, 1, 2}]}, Table[SeriesCoefficient[df hf^k, {t, 0, n}], {n, 0, 3}, {k, 0, 3}]]`
```

$$
\mathcal{R}_4(d, h) = \left(
\begin{array}{cccc}
 1 & 0 & 0 & 0 \\
 d_1 & 1 & 0 & 0 \\
 d_2 & d_1+h_1 & 1 & 0 \\
 d_3 & d_2+d_1 h_1+h_2 & d_1+2 h_1 & 1 \\
\end{array}
\right)
$$

{{< marginnote >}}Construction II (recurrence relation): synthesizing the four-parameter $(a, b, \bar{b}, c)$ triangle {{< eqref "eq:riordan-rec" >}} by iterating row multiplication against its tridiagonal production matrix.{{< /marginnote >}}

```js
await show`With[{p = {{OverBar[b], a, 0, 0}, {c, b, a, 0}, {0, c, b, a}, {0, 0, c, b}}}, Expand[NestList[Function[row, row . p], {1, 0, 0, 0}, 3]]]`
```

$$
M_4(a, b, \bar{b}, c) = \left(
\begin{array}{cccc}
 1 & 0 & 0 & 0 \\
 \bar{b} & a & 0 & 0 \\
 a c+\bar{b}^2 & a b+a \bar{b} & a^2 & 0 \\
 a b c+2 a c \bar{b}+\bar{b}^3 & a b^2+2 a^2 c+a b \bar{b}+a \bar{b}^2 & 2 a^2 b+a^2 \bar{b} & a^3 \\
\end{array}
\right)
$$

{{< marginnote >}}Constructing the $6 \times 6$ Catalan Riordan array $\mathcal{C}_6 = \mathcal{R}(C(t), t C(t))$ by series convolution.{{< /marginnote >}}

```js
const matC = await show`With[{cf = (1 - Sqrt[1 - 4 t])/(2 t)}, Table[SeriesCoefficient[cf (t cf)^k, {t, 0, n}], {n, 0, 5}, {k, 0, 5}]]`
```

$$
\mathcal{C}_6 = \left(
\begin{array}{cccccc}
 1 & 0 & 0 & 0 & 0 & 0 \\
 1 & 1 & 0 & 0 & 0 & 0 \\
 2 & 2 & 1 & 0 & 0 & 0 \\
 5 & 5 & 3 & 1 & 0 & 0 \\
 14 & 14 & 9 & 4 & 1 & 0 \\
 42 & 42 & 28 & 14 & 5 & 1 \\
\end{array}
\right)
$$

{{< marginnote >}}Inspecting the ordinary production matrix $P_{\mathcal{C}} = (\mathcal{C}_6^{-1} U_6 \mathcal{C}_6)_{1..5, 1..5}$: every column is a downward-shifted copy of $(1, 1, 1, \dots)^\top$, verifying $A(t) = Z(t) = \frac{1}{1 - t}$.{{< /marginnote >}}

```js
await show`With[{u = Table[Boole[j == i + 1], {i, 1, 6}, {j, 1, 6}]}, (Inverse[${matC}] . u . ${matC})[[1 ;; 5, 1 ;; 5]]]`
```

$$
P_{\mathcal{C}} = \left(
\begin{array}{ccccc}
 1 & 1 & 0 & 0 & 0 \\
 1 & 1 & 1 & 0 & 0 \\
 1 & 1 & 1 & 1 & 0 \\
 1 & 1 & 1 & 1 & 1 \\
 1 & 1 & 1 & 1 & 1 \\
\end{array}
\right)
$$

{{< marginnote >}}Verifying the Riordan group inverse {{< eqref "eq:riordan-inv" >}} on Catalan's triangle: $\mathcal{C}_6^{-1} = \mathcal{R}(1 - t, t(1 - t))$ and $\mathcal{C}_6 \mathcal{C}_6^{-1} = I_6$.{{< /marginnote >}}

```js
await show`With[{cinv = Table[SeriesCoefficient[(1 - t) (t (1 - t))^k, {t, 0, n}], {n, 0, 5}, {k, 0, 5}]}, {cinv, ${matC} . cinv == IdentityMatrix[6]}]`
```

$$
\left\{\mathcal{C}_6^{-1},\; \mathcal{C}_6 \mathcal{C}_6^{-1} = I_6\right\} = \left\{\left(
\begin{array}{cccccc}
 1 & 0 & 0 & 0 & 0 & 0 \\
 -1 & 1 & 0 & 0 & 0 & 0 \\
 0 & -2 & 1 & 0 & 0 & 0 \\
 0 & 1 & -3 & 1 & 0 & 0 \\
 0 & 0 & 3 & -4 & 1 & 0 \\
 0 & 0 & -1 & 6 & -5 & 1 \\
\end{array}
\right),\text{True}\right\}
$$

{{< marginnote >}}Computing the exponential production matrix $P_{\mathcal{S}_{\text{pure}}}^{\text{exp}}$ of pure Stirling II $\mathcal{R}_{\text{exp}}(1, e^t - 1)$: arithmetic progressions $0, 1, 2, 3, 4$ on the main diagonal and $1, 2, 3, 4$ on the superdiagonal.{{< /marginnote >}}

```js
await show`With[{m = 6}, With[{mat = Table[(n!/k!) SeriesCoefficient[(Exp[t] - 1)^k, {t, 0, n}], {n, 0, m - 1}, {k, 0, m - 1}], u = Table[Boole[j == i + 1], {i, 1, m}, {j, 1, m}], f = DiagonalMatrix[Table[k!, {k, 0, m - 1}]]}, (Inverse[f] . Inverse[mat] . u . mat . f)[[1 ;; m - 1, 1 ;; m - 1]]]]`
```

$$
P_{\mathcal{S}_{\text{pure}}}^{\text{exp}} = \left(
\begin{array}{ccccc}
 0 & 1 & 0 & 0 & 0 \\
 0 & 1 & 2 & 0 & 0 \\
 0 & 0 & 2 & 3 & 0 \\
 0 & 0 & 0 & 3 & 4 \\
 0 & 0 & 0 & 0 & 4 \\
\end{array}
\right)
$$

{{< marginnote >}}Computing the exponential Pascal / unsigned Laguerre triangle $\mathcal{L}_{\text{Lag}}$ (OEIS A021009) and its tridiagonal exponential production matrix $P_{\mathcal{L}_{\text{Lag}}}^{\text{exp}}$ with arithmetic progressions $(1,2,3,4)$, $(1,3,5,7,9)$, and $(1,2,3,4)$.{{< /marginnote >}}

```js
await show`With[{m = 6}, With[{mat = Table[(n!/k!) Binomial[n, k], {n, 0, m - 1}, {k, 0, m - 1}], u = Table[Boole[j == i + 1], {i, 1, m}, {j, 1, m}], f = DiagonalMatrix[Table[k!, {k, 0, m - 1}]]}, {mat[[1 ;; 5, 1 ;; 5]], (Inverse[f] . Inverse[mat] . u . mat . f)[[1 ;; 5, 1 ;; 5]]}]]`
```

$$
\left\{\mathcal{L}_{\text{Lag}, 5},\; P_{\mathcal{L}_{\text{Lag}}}^{\text{exp}}\right\} = \left\{\left(
\begin{array}{ccccc}
 1 & 0 & 0 & 0 & 0 \\
 1 & 1 & 0 & 0 & 0 \\
 2 & 4 & 1 & 0 & 0 \\
 6 & 18 & 9 & 1 & 0 \\
 24 & 96 & 72 & 16 & 1 \\
\end{array}
\right),\left(
\begin{array}{ccccc}
 1 & 1 & 0 & 0 & 0 \\
 1 & 3 & 2 & 0 & 0 \\
 0 & 2 & 5 & 3 & 0 \\
 0 & 0 & 3 & 7 & 4 \\
 0 & 0 & 0 & 4 & 9 \\
\end{array}
\right)\right\}
$$

{{< marginnote >}}Inspecting the exponential production matrix of the shifted strictly lower Pascal matrix $\widetilde{\mathcal{P}} = \bigl(\binom{n+1}{k}\bigr)$: the scaled Bernoulli numbers $B_1^+ = \frac{1}{2}$, $B_2/2! = \frac{1}{12}$, $B_3/3! = 0$, $B_4/4! = -\frac{1}{720}$ appear down every column $k \ge 1$.{{< /marginnote >}}

```js
await show`With[{m = 7}, With[{pt = Table[Binomial[n + 1, k], {n, 0, m - 1}, {k, 0, m - 1}], u = Table[Boole[j == i + 1], {i, 1, m}, {j, 1, m}], f = DiagonalMatrix[Table[k!, {k, 0, m - 1}]]}, (Inverse[f] . Inverse[pt] . u . pt . f)[[1 ;; 6, 1 ;; 6]]]]`
```

$$
P_{\widetilde{\mathcal{P}}}^{\text{exp}} = \left(
\begin{array}{cccccc}
 0 & -7 & -56 & -336 & -1680 & -6720 \\
 1 & 9 & 58 & 336 & 1680 & 6720 \\
 -\frac{1}{2} & -4 & -27 & -165 & -840 & -3360 \\
 \frac{1}{6} & \frac{4}{3} & \frac{28}{3} & 57 & 284 & 1120 \\
 -\frac{1}{24} & -\frac{1}{3} & -\frac{7}{3} & -14 & -69 & -275 \\
 \frac{1}{120} & \frac{1}{15} & \frac{7}{15} & \frac{14}{5} & 14 & 57 \\
\end{array}
\right)
$$

{{< marginnote >}}Checking {{< eqref "eq:riordan-pbar-pow" >}} at $j = 3$: the lower block of $\bar{\mathcal{P}}^3 / 3!$ exhibits Stirling II numbers $1, 6, 25, 90$ in column $0$ and matches $\binom{n}{k}\left\{n - k \atop 3\right\}$ entrywise across the entire $7 \times 7$ matrix.{{< /marginnote >}}

```js
await show`With[{pbar = Table[If[k < n, Binomial[n, k], 0], {n, 0, 6}, {k, 0, 6}]}, With[{p3 = MatrixPower[pbar, 3]/3!}, {p3[[4 ;; 7, 1 ;; 4]], p3 == Table[If[k <= n, Binomial[n, k] StirlingS2[n - k, 3], 0], {n, 0, 6}, {k, 0, 6}]}]]`
```

$$
\left\{\bigl(\bar{\mathcal{P}}^3/3!\bigr)_{3..6, 0..3},\; \text{exact match}\right\} = \left\{\left(
\begin{array}{cccc}
 1 & 0 & 0 & 0 \\
 6 & 4 & 0 & 0 \\
 25 & 30 & 10 & 0 \\
 90 & 150 & 90 & 20 \\
\end{array}
\right),\text{True}\right\}
$$

## Beyond the Notebooks {#sec:riordan-beyond}

**Distinguished subgroups of the Riordan group.** The group law {{< eqref "eq:riordan-mult" >}} immediately isolates five classical subgroups: the **Appell subgroup** $\{(d(t), t)\}$ (Toeplitz matrices in the ordinary case; Sheffer Appell polynomials in the exponential case, containing $\mathcal{P} = \mathcal{R}_{\text{exp}}(e^t, t)$), the **Lagrange (associated) subgroup** $\{(1, h(t))\}$ (containing $\mathcal{S}_{\text{pure}} = \mathcal{R}_{\text{exp}}(1, e^t - 1)$), the **Bell subgroup** $\{(d(t), t\,d(t))\}$ (containing both $\mathcal{P}$ and $\mathcal{C}$ in the ordinary group!), the **Checkerboard subgroup** ($d$ even, $h$ odd), and the **Hitting-time subgroup** ($d(t) = t h'(t)/h(t)$).{{< cite "shapiro1991,barry2016" >}}

**Continued fractions and orthogonal polynomials.** Whenever the production matrix $P_M$ (or $P_M^{\text{exp}}$) is tridiagonal — as in the $(a, b, \bar{b}, c)$ recurrence family {{< eqref "eq:riordan-rec" >}} and the unsigned Laguerre triangle {{< eqref "eq:riordan-laguerre" >}} — the zero-th column generating function admits a Jacobi continued-fraction expansion (Flajolet's theory of lattice paths{{< cite "flajolet2009,barry2016" >}}), and the rows of $M^{-1}$ form a family of orthogonal polynomials (such as Laguerre and Chebyshev polynomials). In Part II ({{< xref "ch:hermite" "full" >}}–{{< xref "ch:jordan" "full" >}}), we turn our Chapter 2 matrix-function machinery directly onto $\mathcal{P}$, $\mathcal{C}$, and $\mathcal{S}$, using {{< xref "thm:riordan-inspect" "full" >}} to chart which matrix functions stay inside the ordinary or exponential Riordan groups and which escape both.

## Exercises {#sec:riordan-exercises}

{{< thm kind="exercise" label="ex:riordan-cat-az" >}}
Use the $(A, Z)$-sequence functional equations {{< eqref "eq:riordan-az-gf" >}} to prove that $A(t) = Z(t) = \frac{1}{1 - t}$ (with $d_0 = 1$) uniquely generates the Catalan Riordan array $\mathcal{C} = \mathcal{R}(C(t), t C(t))$, where $C(t) = \frac{1 - \sqrt{1 - 4t}}{2t}$.
{{< /thm >}}

{{< details summary="Solution" >}}
From $h(t) = t A(h(t)) = \frac{t}{1 - h(t)}$, we obtain the quadratic $h(t)^2 - h(t) + t = 0$. Choosing the root vanishing at $t = 0$ gives $h(t) = \frac{1 - \sqrt{1 - 4t}}{2} = t C(t)$. Substituting into $d(t) = \frac{1}{1 - t Z(h(t))}$ and using $\frac{t}{1 - h(t)} = h(t)$ yields

$$
d(t) = \frac{1}{1 - \frac{t}{1 - h(t)}} = \frac{1}{1 - h(t)} = \frac{h(t)}{t} = C(t).
$$
{{< /details >}}

{{< thm kind="exercise" label="ex:riordan-ftra" >}}
Apply {{< xref "thm:riordan-ftra" "full" >}} to prove:

1. the **binomial inversion theorem**: $b_n = \sum_{k=0}^{n} \binom{n}{k} a_k$ for all $n \ge 0$ if and only if $a_n = \sum_{k=0}^{n} (-1)^{n-k}\binom{n}{k} b_k$ for all $n \ge 0$;
2. the **Catalan row-sum identity**: $\sum_{k=0}^{n} \mathcal{C}_{n,k} = C_{n+1}$ for all $n \ge 0$.
{{< /thm >}}

{{< details summary="Solution" >}}
1. In generating-function notation, $b_n = \sum_{k=0}^n \binom{n}{k} a_k$ states $B(t) = \mathcal{P} * A(t) = \frac{1}{1-t} A\!\left(\frac{t}{1-t}\right)$. Multiplying on the left by $\mathcal{P}^{-1} = \mathcal{R}\!\left(\frac{1}{1+t}, \frac{t}{1+t}\right)$ gives $A(t) = \mathcal{P}^{-1} * B(t)$, whose $n$-th coefficient is $\sum_{k=0}^n (-1)^{n-k}\binom{n}{k} b_k$.
2. Taking $f_k \equiv 1$, so $f(t) = \frac{1}{1 - t}$, the FTRA gives

$$
\sum_{k=0}^{n} \mathcal{C}_{n,k} = [t^n]\, C(t)\,\frac{1}{1 - t C(t)} = [t^n]\, C(t)^2 = [t^n]\,\frac{C(t) - 1}{t} = C_{n+1},
$$

using the Catalan functional equation $1 + t C(t)^2 = C(t) \implies \frac{1}{1 - t C(t)} = C(t)$.
{{< /details >}}

{{< thm kind="exercise" label="ex:riordan-stirling-inv" >}}
Use the exponential group inverse formula of {{< xref "cor:riordan-group" "full" >}} to invert $\mathcal{S}_{\text{pure}} = \mathcal{R}_{\text{exp}}(1, e^t - 1)$, identify the resulting matrix as the signed Stirling I triangle $\mathfrak{s}$ of {{< xref "ch:fdiff" "full" >}}, and compute its exponential production matrix $P_{\mathfrak{s}}^{\text{exp}}$ via {{< eqref "eq:riordan-P-exp-ap" >}}.
{{< /thm >}}

{{< details summary="Solution" >}}
For $h(t) = e^t - 1$, solving $y = e^t - 1$ gives $\bar{h}(y) = \ln(1 + y)$, and $d(t) \equiv 1$ gives $1/d(\bar{h}(t)) = 1$. Hence $\mathcal{S}_{\text{pure}}^{-1} = \mathcal{R}_{\text{exp}}(1, \ln(1 + t))$, whose $(n, k)$ entry is $\frac{n!}{k!}[t^n]\bigl(\ln(1 + t)\bigr)^k = s(n, k)$ (the exponential generating function of the signed Stirling numbers of the first kind). For its exponential production matrix, $C(y) = 0$ and $\bar{h}'(t) = \frac{1}{1 + t} = e^{-\bar{h}(t)} = \sum_{s \ge 0} \frac{(-1)^s}{s!}\bar{h}(t)^s$, so $\tilde{r}_s = (-1)^s / s!$ and {{< eqref "eq:riordan-P-exp-ap" >}} yields

$$
\bigl(P_{\mathfrak{s}}^{\text{exp}}\bigr)_{i, k} = k\,\frac{(-1)^{i - k + 1}}{(i - k + 1)!} \qquad (i \ge k - 1).
$$
{{< /details >}}
