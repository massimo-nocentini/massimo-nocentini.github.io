---
title: "Functions of the Catalan and Stirling Arrays: The Closure Landscape"
linkTitle: "Catalan & Stirling Closure"
weight: 30
label: "ch:catstir"
---

{{< newthought "Pascal was deceptively forgiving." />}} Because $\mathcal{P}$ belongs to *both* the ordinary and exponential Riordan groups — and even more narrowly to the commutative exponential Appell subgroup — every analytic function $f(\mathcal{P})$ stayed safely inside the exponential Riordan group. What happens when we leave that privileged intersection and lift the same function catalog onto a *purely ordinary* Riordan array (the Catalan triangle $\mathcal{C}$) and a *purely exponential* Riordan array (the shifted Stirling triangle $\mathcal{S}$)? A striking closure landscape emerges: powers preserve each group, exponentials shatter both, and shifted logarithms land unexpectedly inside the **exponential** Riordan world across all three arrays.{{< cite "barry2016,nocentini2018" >}}

## The Catalan Riordan Array $\mathcal{C}_m$ {#sec:catstir-catalan}

The lower-triangular **Catalan array**{{< index "Catalan array" >}} $\mathcal{C}_m$ is the $m \times m$ truncation of the ordinary Bell-subgroup Riordan array $\mathcal{R}\bigl(C(t),\, t C(t)\bigr)$, where $C(t) = \frac{1 - \sqrt{1 - 4t}}{2t} = \sum_{n=0}^{\infty} C_n t^n$ is the Catalan generating function:

$$
(\mathcal{C}_m)_{n,k} = [t^{n-k}]\,C(t)^{k+1} = \frac{k + 1}{n + 1}\binom{2n - k}{n - k}, \qquad 0 \le k \le n < m. \label{eq:catstir-C}
$$

Its first two columns both display the Catalan numbers $1, 1, 2, 5, 14, 42, 132, 429, \dots$ (since $t C(t)^2 = C(t) - 1$), and its spectrum is unipotent: $\sigma(\mathcal{C}_m) = \{(1, m)\}$. Because $\mathcal{C}_m$ is an ordinary (non-exponential) Riordan array, lifting the Hermite function catalog onto $\mathcal{C}_m$ tests the exact boundaries of ordinary Riordan closure.

{{< theorem note="Functions of the Catalan Riordan Array" label="thm:catstir-catalan" >}}
For the $m \times m$ Catalan array $\mathcal{C}_m = \mathcal{R}(C(t), t C(t))$:

1. **Symbolic powers and square root:** Every symbolic power $\mathcal{C}_m^r$ ($r \in \mathbb{C}$) — including $\mathcal{C}_m^{1/2}$ — is an **ordinary-only** Riordan array in the Bell subgroup $\mathcal{R}(g_r(t), t g_r(t))$. Its entries are polynomials in $r$ (beginning in column $0$ with $1,\; r,\; r(r+1),\; \frac{r}{2}(r+1)(2r+3),\; \frac{r}{3}(r+1)(r+2)(3r+4)$), and its ordinary production matrix $P_{\mathcal{C}_m^r}$ is **Toeplitz–Hessenberg** (constant along every diagonal, with $1$s on the first superdiagonal).
2. **Inverse:** $\mathcal{C}_m^{-1} = \mathcal{R}\bigl(1 - t,\, t(1 - t)\bigr)$ has entries $(\mathcal{C}_m^{-1})_{n,k} = (-1)^{n-k}\binom{k+1}{n-k}$, and its Toeplitz–Hessenberg production matrix $P_{\mathcal{C}_m^{-1}}$ carries the **negative Catalan numbers** $-C_j = -1, -1, -2, -5, -14, -42, \dots$ along its $j$-th subdiagonal ($j \ge 0$).
3. **Exponential:** For $\alpha \ne 0$, $e^{\alpha \mathcal{C}_m}$ exits **both** Riordan groups (neither ordinary nor exponential), though it still satisfies the exact round-trip $\log(e^{\mathcal{C}_m}) = \mathcal{C}_m$ via the Hermite logarithm around $\lambda_1 = e$.
4. **Logarithm (exponential closure!):** Writing $c_1, c_2, c_3, \dots = 1, 1, \frac{3}{2}, \frac{8}{3}, \frac{31}{6}, \frac{157}{15}, \frac{649}{30}, \dots$ for column $0$ of $\log\mathcal{C}_m$, every strictly lower-triangular entry obeys the exact multiplicative factorization

$$
(\log \mathcal{C}_m)_{n,k} = (k + 1)\, c_{n-k}, \qquad 0 \le k < n < m. \label{eq:catstir-logC}
$$

Consequently, the shifted logarithm $(\log\mathcal{C}_m)[1{:},{:}{-1}]$ has an ordinary production matrix with superdiagonal $\frac{k+2}{k+1}$, nontrivial column $0$ ($1, \frac{1}{4}, \frac{2}{9}, \frac{13}{48}, \frac{113}{300}, \dots$), and **zeros everywhere else** — placing $(\log\mathcal{C}_m)[1{:},{:}{-1}]$ inside the **exponential** (non-ordinary) Riordan production-matrix class!
5. **Trigonometric identity:** $\sin^2 \mathcal{C}_m + \cos^2 \mathcal{C}_m = I$.
{{< /theorem >}}

{{< proof >}}
For (1), the Bell subgroup $\mathcal{B} = \{\mathcal{R}(g(t), t g(t)) : g(0) = 1\}$ is a Lie subgroup of the ordinary Riordan group, so the continuous one-parameter family $r \mapsto \mathcal{C}_m^r = \mathcal{R}(g_r(t), t g_r(t))$ stays in $\mathcal{B}$ for all $r \in \mathbb{C}$. Every Bell-subgroup array satisfies $Z(t) = (A(t) - 1)/t$, which forces column $0$ of $P_{\mathcal{C}_m^r}$ to match the shifted $A$-sequence in columns $k \ge 1$ — i.e. $P_{\mathcal{C}_m^r}$ is Toeplitz–Hessenberg.

For (2), since $C(t) = 1 + t C(t)^2$, the delta series $h(t) = t C(t)$ satisfies $h(t)(1 - h(t)) = t C(t) - t^2 C(t)^2 = t C(t) - t(C(t) - 1) = t$, so its compositional inverse is $\bar{h}(t) = t(1 - t)$ and $1/C(\bar{h}(t)) = 1 - t$. Hence $\mathcal{C}^{-1} = \mathcal{R}(1 - t,\, t(1 - t))$, whose $(n, k)$-entry is $[t^{n-k}](1 - t)^{k+1} = (-1)^{n-k}\binom{k+1}{n-k}$. For its production matrix, the compositional inverse of $t(1 - t)$ is back to $t C(t)$, giving $A(t) = t/(t C(t)) = 1/C(t) = 1 - t C(t)$ and $Z(t) = (A(t) - 1)/t = -C(t) = -\sum_{j \ge 0} C_j t^j$. Thus every subdiagonal $j \ge 0$ of $P_{\mathcal{C}_m^{-1}}$ is identically $-C_j$.

For (4), differentiate $(\mathcal{C}_m^r)_{n,k} = [t^{n-k}]\, g_r(t)^{k+1}$ with respect to $r$ at $r = 0$ (where $g_0(t) = 1$):

$$
(\log \mathcal{C}_m)_{n,k} = \left.\frac{d}{dr}\right|_{r=0} [t^{n-k}]\, g_r(t)^{k+1} = (k + 1)\,[t^{n-k}]\,\dot{g}_0(t) = (k + 1)\,c_{n-k}.
$$

Thus the shifted matrix $L := (\log\mathcal{C}_m)[1{:},{:}{-1}]$ factors as $L = T D$, where $T = [c_{n-k+1}]_{0 \le n, k < m-1}$ is lower-triangular Toeplitz (an ordinary Appell matrix $\mathcal{R}(\dot{g}_0(t)/t,\, t)$) and $D = \operatorname{diag}(1, 2, \dots, m - 1)$. Since $P_T$ has $1$s on the first superdiagonal, a single nontrivial column $0$, and zeros elsewhere, conjugating by $D$ gives $P_L = D^{-1} P_T D$, which has superdiagonal $\frac{k+2}{k+1}$, nontrivial column $0$, and zeros elsewhere. Passing to the exponential production matrix $P^{\text{exp}}_L = I_{\text{exp}}^{-1} P_L I_{\text{exp}}$ multiplies $(k, k+1)$ by $(k + 1)!/k! = k + 1$, converting the superdiagonal into the linear arithmetic progression $k + 2$ ($2, 3, 4, \dots$) while keeping all other diagonals outside column $0$ identically zero — satisfying the exponential Riordan production-matrix criterion. Parts (3) and (5) follow directly from production-matrix inspection and functional-calculus homomorphism.
{{< /proof >}}

## The Shifted Stirling II Array $\mathcal{S}_m$ {#sec:catstir-stirling}

Before lifting functions onto the Stirling numbers of the second kind, a subtle structural obstacle must be removed. The pure Stirling triangle $\mathcal{S}_{\text{pure}} = \bigl[\left\{n \atop k\right\}\bigr]_{0 \le n, k < m}$ has row $0$ and column $0$ both equal to $(1, 0, \dots, 0)$, so it decouples into a block direct sum:

$$
\mathcal{S}_{\text{pure}} = [1] \oplus \mathcal{S}_{m-1}, \qquad (\mathcal{S}_m)_{n,k} := \left\{n + 1 \atop k + 1\right\}, \quad 0 \le k \le n < m. \label{eq:catstir-shift}
$$

As we will prove in {{< xref "ch:jordan" "full" >}}, this direct-sum splitting makes $\mathcal{S}_{\text{pure}}$ **derogatory** — its Jordan canonical form splits into two blocks $J_1(1) \oplus J_{m-1}(1)$ rather than a single unipotent block $J_m(1)$. Deleting row $0$ and column $0$ eliminates the isolated $1 \times 1$ block and yields the non-derogatory **shifted Stirling II array**{{< index "Stirling array (shifted)" >}} $\mathcal{S}_m = \mathcal{R}_{\text{exp}}(e^t,\, e^t - 1)$, an **exponential-only** Riordan array whose ordinary production matrix is bidiagonal with $(1, 2, 3, \dots, m - 1)$ on the main diagonal and $1$s on the first superdiagonal.

{{< theorem note="Functions of the Shifted Stirling II Array" label="thm:catstir-stirling" >}}
For the $m \times m$ shifted Stirling II array $\mathcal{S}_m = \mathcal{R}_{\text{exp}}(e^t,\, e^t - 1) = \bigl[\left\{n+1 \atop k+1\right\}\bigr]$:

1. **Symbolic powers:** Every symbolic power $\mathcal{S}_m^r$ ($r \in \mathbb{C}$) is an **exponential-only** Riordan array. Its entries are polynomials in $r$ (column $0$: $1,\; r,\; \frac{r}{2}(3r - 1),\; \frac{r}{2}(2r - 1)(3r - 1),\; \frac{r}{6}(45r^3 - 65r^2 + 30r - 4)$), and its ordinary production matrix $P_{\mathcal{S}_m^r}$ has main diagonal $(k + 1)r$, superdiagonal $1$, and every subdiagonal divisible by $r(r - 1)$.
2. **Inverse (shifted Stirling I):** $\mathcal{S}_m^{-1} = \mathcal{R}_{\text{exp}}\bigl((1+t)^{-1},\, \log(1+t)\bigr) = \bigl[s(n + 1, k + 1)\bigr]$ is exponential-only, and its ordinary production matrix is the **signed shifted Pascal triangle**:
   $$
   \bigl(P_{\mathcal{S}_m^{-1}}\bigr)_{n,k} = (-1)^{n-k+1}\binom{n + 1}{k}, \qquad 0 \le n, k < m - 1. \label{eq:catstir-Sinv-prod}
   $$
3. **Square root and vanishing $(3, 0)$ entry:** $\mathcal{S}_m^{1/2}$ is exponential-only, and its $(3, 0)$ entry vanishes identically — $(\mathcal{S}_m^{1/2})_{3,0} = 0$ — because $(2r - 1)$ divides $(\mathcal{S}_m^r)_{3,0} = \frac{r}{2}(2r - 1)(3r - 1)$.
4. **Exponential:** For $\alpha \ne 0$, $e^{\alpha \mathcal{S}_m}$ exits **both** Riordan groups (neither ordinary nor exponential).
5. **Logarithm (constant $-1/6$ production diagonal!):** The shifted logarithm $L_{\mathcal{S}} := (\log\mathcal{S}_m)[1{:},{:}{-1}]$ is an **exponential** (non-ordinary) Riordan array whose first two subdiagonals of $\log\mathcal{S}_m$ are $\binom{k+2}{2}$ and $-\frac{1}{2}\binom{k+3}{3}$. Consequently, its ordinary production matrix $P_{L_{\mathcal{S}}}$ has superdiagonal $\frac{k+3}{k+1}$, $(0, 0)$-entry $-\frac{1}{2}$, and a **constant main diagonal equal to $-\frac{1}{6}$** for every $k \ge 1$!
6. **Trigonometric identity:** $\sin^2 \mathcal{S}_m + \cos^2 \mathcal{S}_m = I$.
{{< /theorem >}}

{{< proof >}}
For (1), the exponential Riordan group is closed under real and complex powers around the identity, so $\mathcal{S}_m^r$ stays inside the exponential Riordan group for all $r$, with diagonal production entries $(k+1)r$ inherited from $P_{\mathcal{S}_m} = \operatorname{diag}(1, 2, \dots, m-1) + U$ and all subdiagonals vanishing at $r = 0, 1$ (hence divisible by $r(r - 1)$). For (2), the compositional inverse of $h(t) = e^t - 1$ is $\bar{h}(t) = \log(1 + t)$ and $1/d(\bar{h}(t)) = (1 + t)^{-1}$, so $\mathcal{S}^{-1} = \mathcal{R}_{\text{exp}}((1+t)^{-1}, \log(1+t))$. Its $(n, k)$-entry is $s(n + 1, k + 1)$, which satisfies the classical Stirling I recurrence $s(n+2, k+1) = s(n+1, k) - (n+1)s(n+1, k+1)$, and inverting the relation yields the signed shifted Pascal production matrix {{< eqref "eq:catstir-Sinv-prod" >}} (equivalently, its exponential production matrix has $c(t) = -e^{-t}$ and $r(t) = e^{-t}$, so $(P_{\mathcal{S}^{-1}})_{n,k} = \frac{n!}{k!}\bigl[\frac{(-1)^{n-k+1}}{(n-k)!} + k\frac{(-1)^{n-k+1}}{(n+1-k)!}\bigr] = (-1)^{n-k+1}\binom{n+1}{k}$).

For (3), evaluating the Hermite power formula $(\mathcal{S}_m^r)_{3,0} = \binom{r}{1}(Z_{1,2})_{3,0} + \binom{r}{2}(Z_{1,2}^2)_{3,0} + \binom{r}{3}(Z_{1,2}^3)_{3,0}$ uses $(Z_{1,2})_{3,0} = 1$, $(Z_{1,2}^2)_{3,0} = 13$, and $(Z_{1,2}^3)_{3,0} = 18$, giving $r + \frac{13}{2}r(r-1) + 3r(r-1)(r-2) = \frac{r}{2}(6r^2 - 5r + 1) = \frac{r}{2}(2r - 1)(3r - 1)$, which vanishes at $r = 1/2$ (and at $r = 1/3$).

For (5), in $L_{\mathcal{S}} = (\log\mathcal{S}_m)[1{:},{:}{-1}]$, the diagonal $(L_{\mathcal{S}})_{k,k} = (\log\mathcal{S}_m)_{k+1,k} = (Z_{1,2})_{k+1,k} = \binom{k+2}{2}$ and the first subdiagonal is

$$
(L_{\mathcal{S}})_{k+1,k} = (\log\mathcal{S}_m)_{k+2,k} = (Z_{1,2})_{k+2,k} - \frac{1}{2}(Z_{1,2}^2)_{k+2,k} = \left\{k + 3 \atop k + 1\right\} - \frac{1}{2}\binom{k+2}{2}\binom{k+3}{2} = -\frac{1}{2}\binom{k+3}{3},
$$

using the elementary identity $\left\{k+3 \atop k+1\right\} = \frac{1}{24}(k+1)(k+2)(k+3)(3k+8)$ and $\frac{1}{2}\binom{k+2}{2}\binom{k+3}{2} = \frac{1}{8}(k+1)(k+2)^2(k+3)$, whose difference is $-\frac{1}{12}(k+1)(k+2)(k+3) = -\frac{1}{2}\binom{k+3}{3}$. For *any* invertible lower-triangular matrix $L$, equating entry $(k, k)$ of $L P_L = U L$ gives $(P_L)_{k, k+1} = L_{k+1,k+1}/L_{k,k}$ and

$$
(P_L)_{0,0} = \frac{L_{1,0}}{L_{0,0}}, \qquad (P_L)_{k,k} = \frac{L_{k+1,k}}{L_{k,k}} - \frac{L_{k,k-1}}{L_{k-1,k-1}} \quad (k \ge 1).
$$

Here $L_{k+1,k}/L_{k,k} = -\frac{1}{2}\binom{k+3}{3}/\binom{k+2}{2} = -\frac{k+3}{6}$, so $(P_{L_{\mathcal{S}}})_{0,0} = -\frac{1}{2}$, $(P_{L_{\mathcal{S}}})_{k,k+1} = \binom{k+3}{2}/\binom{k+2}{2} = \frac{k+3}{k+1}$, and for *every* $k \ge 1$,

$$
(P_{L_{\mathcal{S}}})_{k,k} = \left(-\frac{k + 3}{6}\right) - \left(-\frac{k + 2}{6}\right) = -\frac{1}{6}. \qedhere
$$
{{< /proof >}}

## The Master Closure Theorem {#sec:catstir-master}

Putting Chapters {{< xref "ch:pascal" >}} and {{< xref "ch:catstir" >}} side by side crystallizes one of the central structural discoveries of the `simulation-methods` notebooks into a single classification table.{{< cite "nocentini2018" >}}

{{< theorem note="Master Closure Theorem for Unipotent Riordan Matrix Functions" label="thm:catstir-master" >}}
Across the three canonical unipotent Riordan arrays — Pascal $\mathcal{P}$ (both ordinary and exponential), Catalan $\mathcal{C}$ (ordinary only), and shifted Stirling $\mathcal{S}$ (exponential only) — the matrix-function catalog obeys the following exact Riordan closure classification:

| Matrix Function | Pascal $\mathcal{P}$ | Catalan $\mathcal{C}$ | Shifted Stirling $\mathcal{S}$ |
|---|---|---|---|
| $M$ (base array) | Ordinary & Exponential | Ordinary only | Exponential only |
| $M^r$ (symbolic $r$) | Ordinary & Exponential | Ordinary only | Exponential only |
| $M^{-1}$ | Ordinary & Exponential | Ordinary only | Exponential only |
| $M^{1/2}$ | Ordinary & Exponential | Ordinary only | Exponential only |
| $e^{\alpha M}$ ($\alpha \ne 0$) | **Exponential only** | **Neither** | **Neither** |
| $(\log M)[1{:},{:}{-1}]$ | **Exponential only** | **Exponential only** | **Exponential only** |
{{< /theorem >}}

Three structural lessons jump out of {{< xref "thm:catstir-master" "full" >}}:
1. **Group powers preserve Riordan type:** $M^r$, $M^{-1}$, and $M^{1/2}$ stay inside the exact Riordan group(s) containing $M$, because each Riordan group is a closed Lie group of infinite lower-triangular matrices.
2. **Matrix exponentiation breaks group closure** except inside the commutative Appell subgroup (where $e^{\alpha \mathcal{R}_{\text{exp}}(d(t), t)} = \mathcal{R}_{\text{exp}}(e^{\alpha d(t)}, t)$ saves $e^{\alpha \mathcal{P}}$ inside the exponential group). Both $\mathcal{C}$ and $\mathcal{S}$ have non-identity delta series $h(t) \ne t$, and exponentiating them destroys both ordinary and exponential Riordan structure.
3. **Shifted logarithms universally enter the exponential world:** even though $\mathcal{C}$ is purely ordinary, differentiating the one-parameter subgroup $\mathcal{C}^r$ multiplies column $k$ by $(k + 1)$ (via the chain rule on $h(t)^k$), injecting a linear factor in $k$ that pushes $(\log M)[1{:},{:}{-1}]$ into the exponential production-matrix class for all three arrays!

{{< fig src="images/simulation-methods/catstir-closure.svg" label="fig:catstir-closure" alt="Three-panel summary figure for Chapter 6. Left: color-coded closure classification grid showing Ordinary & Exponential, Ordinary only, Exponential only, and Neither across Pascal, Catalan, and shifted Stirling for M^r, M^(-1), M^(1/2), exp(alpha M), and shifted log(M). Center: log-magnitude heatmap of the lower-triangular entries of C^(1/2). Right: log-magnitude heatmap of the shifted logarithm (log C)[1:, :-1] highlighting the exact (k+1) column scaling." short="The Riordan closure landscape and log-magnitude structure of C^(1/2) and log(C)" >}}The Riordan closure landscape of {{< xref "thm:catstir-master" "full" >}}. Left: classification grid across $\mathcal{P}, \mathcal{C}, \mathcal{S}$ and the five core matrix functions. Center: log-magnitude matrix heatmap of the ordinary Riordan square root $\mathcal{C}_8^{1/2}$. Right: log-magnitude heatmap of the shifted logarithm $(\log\mathcal{C}_8)[1{:},{:}{-1}]$, whose entries $(k + 1)c_{n-k}$ lift a purely ordinary array into the exponential Riordan production-matrix class. Computed and drawn by the Wolfram kernel.{{< /fig >}}

## In Wolfram Language {#sec:catstir-wl}

We verify the Catalan and shifted Stirling function catalogs, their production matrices (negative Catalan numbers for $\mathcal{C}^{-1}$, signed shifted Pascal for $\mathcal{S}^{-1}$, sparse superdiagonal for $\log\mathcal{C}$, and constant $-1/6$ diagonal for $\log\mathcal{S}$), the vanishing $(3, 0)$ entry of $\mathcal{S}^{1/2}$, and $\sin^2 + \cos^2 = I$.

{{< marginnote >}}Constructing the $6 \times 6$ Catalan Riordan array $\mathcal{C}_6 = \mathcal{R}(C(t), t C(t))$ and binding it to `cMat`.{{< /marginnote >}}

```js
const cMat = await show`Table[If[n >= k, (k + 1) Binomial[2 n - k, n - k]/(n + 1), 0], {n, 0, 5}, {k, 0, 5}]`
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

{{< marginnote >}}Symbolic power $\mathcal{C}_4^r$ (factored) and the $4 \times 4$ Toeplitz–Hessenberg production matrix $P_{\mathcal{C}_5^r}$: every diagonal is constant, confirming membership in the Bell subgroup of the ordinary Riordan group.{{< /marginnote >}}

```js
await show`With[{c5 = ${cMat}[[1 ;; 5, 1 ;; 5]]}, With[{cr = Factor[IdentityMatrix[5] + Sum[Binomial[r, j] MatrixPower[c5 - IdentityMatrix[5], j], {j, 1, 4}]]}, {cr[[1 ;; 4, 1 ;; 4]], Factor[Inverse[cr][[1 ;; 4, 1 ;; 4]] . cr[[2 ;; 5, 1 ;; 4]]]}]]`
```

$$
\bigl(\mathcal{C}_4^r,\; P_{\mathcal{C}_5^r}\bigr) = \left\{\left(
\begin{array}{cccc}
 1 & 0 & 0 & 0 \\
 r & 1 & 0 & 0 \\
 r (1+r) & 2 r & 1 & 0 \\
 \frac{1}{2} r (1+r) (3+2 r) & r (2+3 r) & 3 r & 1 \\
\end{array}
\right),\left(
\begin{array}{cccc}
 r & 1 & 0 & 0 \\
 r & r & 1 & 0 \\
 -\frac{1}{2} (-3+r) r & r & r & 1 \\
 \frac{1}{3} (-4+r) (-2+r) r & -\frac{1}{2} (-3+r) r & r & r \\
\end{array}
\right)\right\}
$$

{{< marginnote >}}Inverse Catalan array $\mathcal{C}_6^{-1} = \mathcal{R}(1 - t, t(1 - t))$ and its $5 \times 5$ production matrix $P_{\mathcal{C}_6^{-1}}$, whose subdiagonals are literally the negative Catalan numbers $-1, -1, -2, -5, -14$.{{< /marginnote >}}

```js
await show`With[{ci = Inverse[${cMat}]}, {ci, Inverse[ci][[1 ;; 5, 1 ;; 5]] . ci[[2 ;; 6, 1 ;; 5]]}]`
```

$$
\bigl(\mathcal{C}_6^{-1},\; P_{\mathcal{C}_6^{-1}}\bigr) = \left\{\left(
\begin{array}{cccccc}
 1 & 0 & 0 & 0 & 0 & 0 \\
 -1 & 1 & 0 & 0 & 0 & 0 \\
 0 & -2 & 1 & 0 & 0 & 0 \\
 0 & 1 & -3 & 1 & 0 & 0 \\
 0 & 0 & 3 & -4 & 1 & 0 \\
 0 & 0 & -1 & 6 & -5 & 1 \\
\end{array}
\right),\left(
\begin{array}{ccccc}
 -1 & 1 & 0 & 0 & 0 \\
 -1 & -1 & 1 & 0 & 0 \\
 -2 & -1 & -1 & 1 & 0 \\
 -5 & -2 & -1 & -1 & 1 \\
 -14 & -5 & -2 & -1 & -1 \\
\end{array}
\right)\right\}
$$

{{< marginnote >}}Shifted Catalan logarithm $(\log\mathcal{C}_6)[1{:},{:}{-1}]$ (showing $(\log\mathcal{C})_{n,k} = (k+1)c_{n-k}$) and its sparse $4 \times 4$ production matrix (nontrivial column $0$, superdiagonal $\frac{k+2}{k+1}$, zeros elsewhere).{{< /marginnote >}}

```js
await show`With[{lc = Sum[(-1)^(j - 1)/j MatrixPower[${cMat} - IdentityMatrix[6], j], {j, 1, 5}]}, With[{sh = lc[[2 ;; 6, 1 ;; 5]]}, {sh, Inverse[sh][[1 ;; 4, 1 ;; 4]] . sh[[2 ;; 5, 1 ;; 4]]}]]`
```

$$
\bigl((\log\mathcal{C}_6)[1{:},{:}{-1}],\; P_{(\log\mathcal{C}_6)[1{:},{:}{-1}]}\bigr) = \left\{\left(
\begin{array}{ccccc}
 1 & 0 & 0 & 0 & 0 \\
 1 & 2 & 0 & 0 & 0 \\
 \frac{3}{2} & 2 & 3 & 0 & 0 \\
 \frac{8}{3} & 3 & 3 & 4 & 0 \\
 \frac{31}{6} & \frac{16}{3} & \frac{9}{2} & 4 & 5 \\
\end{array}
\right),\left(
\begin{array}{cccc}
 1 & 2 & 0 & 0 \\
 \frac{1}{4} & 0 & \frac{3}{2} & 0 \\
 \frac{2}{9} & 0 & 0 & \frac{4}{3} \\
 \frac{13}{48} & 0 & 0 & 0 \\
\end{array}
\right)\right\}
$$

{{< marginnote >}}Constructing the $6 \times 6$ shifted Stirling II array $\mathcal{S}_6 = \bigl[\left\{n+1 \atop k+1\right\}\bigr] = \mathcal{R}_{\text{exp}}(e^t, e^t - 1)$ and binding it to `sMat`.{{< /marginnote >}}

```js
const sMat = await show`Table[StirlingS2[n + 1, k + 1], {n, 0, 5}, {k, 0, 5}]`
```

$$
\mathcal{S}_6 = \left(
\begin{array}{cccccc}
 1 & 0 & 0 & 0 & 0 & 0 \\
 1 & 1 & 0 & 0 & 0 & 0 \\
 1 & 3 & 1 & 0 & 0 & 0 \\
 1 & 7 & 6 & 1 & 0 & 0 \\
 1 & 15 & 25 & 10 & 1 & 0 \\
 1 & 31 & 90 & 65 & 15 & 1 \\
\end{array}
\right)
$$

{{< marginnote >}}Inverse shifted Stirling array $\mathcal{S}_6^{-1} = [s(n+1, k+1)]$ and its $5 \times 5$ production matrix $P_{\mathcal{S}_6^{-1}}$, matching the signed shifted Pascal triangle {{< eqref "eq:catstir-Sinv-prod" >}}.{{< /marginnote >}}

```js
await show`With[{si = Inverse[${sMat}]}, {si, Inverse[si][[1 ;; 5, 1 ;; 5]] . si[[2 ;; 6, 1 ;; 5]]}]`
```

$$
\bigl(\mathcal{S}_6^{-1},\; P_{\mathcal{S}_6^{-1}}\bigr) = \left\{\left(
\begin{array}{cccccc}
 1 & 0 & 0 & 0 & 0 & 0 \\
 -1 & 1 & 0 & 0 & 0 & 0 \\
 2 & -3 & 1 & 0 & 0 & 0 \\
 -6 & 11 & -6 & 1 & 0 & 0 \\
 24 & -50 & 35 & -10 & 1 & 0 \\
 -120 & 274 & -225 & 85 & -15 & 1 \\
\end{array}
\right),\left(
\begin{array}{ccccc}
 -1 & 1 & 0 & 0 & 0 \\
 1 & -2 & 1 & 0 & 0 \\
 -1 & 3 & -3 & 1 & 0 \\
 1 & -4 & 6 & -4 & 1 \\
 -1 & 5 & -10 & 10 & -5 \\
\end{array}
\right)\right\}
$$

{{< marginnote >}}Factored symbolic power $\mathcal{S}_4^r$ (exhibiting $(2r - 1)(3r - 1)$ at entry $(3, 0)$) alongside $\mathcal{S}_6^{1/2}$, where the $(3, 0)$ entry vanishes identically!{{< /marginnote >}}

```js
await show`{Factor[IdentityMatrix[4] + Sum[Binomial[r, j] MatrixPower[${sMat}[[1 ;; 4, 1 ;; 4]] - IdentityMatrix[4], j], {j, 1, 3}]], IdentityMatrix[6] + Sum[Binomial[1/2, j] MatrixPower[${sMat} - IdentityMatrix[6], j], {j, 1, 5}]}`
```

$$
\bigl(\mathcal{S}_4^r,\; \mathcal{S}_6^{1/2}\bigr) = \left\{\left(
\begin{array}{cccc}
 1 & 0 & 0 & 0 \\
 r & 1 & 0 & 0 \\
 \frac{1}{2} r (-1+3 r) & 3 r & 1 & 0 \\
 \frac{1}{2} r (-1+2 r) (-1+3 r) & r (-2+9 r) & 6 r & 1 \\
\end{array}
\right),\left(
\begin{array}{cccccc}
 1 & 0 & 0 & 0 & 0 & 0 \\
 \frac{1}{2} & 1 & 0 & 0 & 0 & 0 \\
 \frac{1}{8} & \frac{3}{2} & 1 & 0 & 0 & 0 \\
 0 & \frac{5}{4} & 3 & 1 & 0 & 0 \\
 \frac{1}{32} & \frac{5}{8} & 5 & 5 & 1 & 0 \\
 -\frac{7}{128} & \frac{11}{32} & \frac{45}{8} & \frac{55}{4} & \frac{15}{2} & 1 \\
\end{array}
\right)\right\}
$$

{{< marginnote >}}Production matrix $P_{(\log\mathcal{S}_7)[1{:},{:}{-1}]}$ ($5 \times 5$): $(0,0)$-entry $-\frac{1}{2}$, superdiagonal $\frac{k+3}{k+1} = 3, 2, \frac{5}{3}, \frac{3}{2}$, and the constant main diagonal $-\frac{1}{6}$ for all $k \ge 1$ proved in {{< xref "thm:catstir-stirling" "full" >}}(5).{{< /marginnote >}}

```js
await show`With[{s7 = Table[StirlingS2[n + 1, k + 1], {n, 0, 6}, {k, 0, 6}]}, With[{ls = Sum[(-1)^(j - 1)/j MatrixPower[s7 - IdentityMatrix[7], j], {j, 1, 6}]}, With[{sh = ls[[2 ;; 7, 1 ;; 6]]}, Inverse[sh][[1 ;; 5, 1 ;; 5]] . sh[[2 ;; 6, 1 ;; 5]]]]]`
```

$$
P_{(\log\mathcal{S}_7)[1{:},{:}{-1}]} = \left(
\begin{array}{ccccc}
 -\frac{1}{2} & 3 & 0 & 0 & 0 \\
 \frac{1}{12} & -\frac{1}{6} & 2 & 0 & 0 \\
 -\frac{1}{24} & \frac{1}{9} & -\frac{1}{6} & \frac{5}{3} & 0 \\
 \frac{1}{60} & -\frac{37}{360} & \frac{1}{6} & -\frac{1}{6} & \frac{3}{2} \\
 \frac{5}{144} & \frac{41}{540} & -\frac{37}{180} & \frac{2}{9} & -\frac{1}{6} \\
\end{array}
\right)
$$

{{< marginnote >}}Verifying the Pythagorean matrix identity $\sin^2 M + \cos^2 M = I$ on both $\mathcal{C}_5$ and $\mathcal{S}_5$ via independent Hermite expansions around $\lambda_1 = 1$.{{< /marginnote >}}

```js
await show`With[{check = Function[mat, With[{zm = mat - IdentityMatrix[5]}, With[{sm = Sin[1] IdentityMatrix[5] + Sum[Sin[1 + j Pi/2]/j! MatrixPower[zm, j], {j, 1, 4}], cm = Cos[1] IdentityMatrix[5] + Sum[Cos[1 + j Pi/2]/j! MatrixPower[zm, j], {j, 1, 4}]}, Simplify[TrigReduce[sm . sm + cm . cm - IdentityMatrix[5]]]]]]}, {check[${cMat}[[1 ;; 5, 1 ;; 5]]], check[${sMat}[[1 ;; 5, 1 ;; 5]]]}]`
```

$$
\bigl(\sin^2\mathcal{C}_5 + \cos^2\mathcal{C}_5 - I,\; \sin^2\mathcal{S}_5 + \cos^2\mathcal{S}_5 - I\bigr) = \left\{\left(
\begin{array}{ccccc}
 0 & 0 & 0 & 0 & 0 \\
 0 & 0 & 0 & 0 & 0 \\
 0 & 0 & 0 & 0 & 0 \\
 0 & 0 & 0 & 0 & 0 \\
 0 & 0 & 0 & 0 & 0 \\
\end{array}
\right),\left(
\begin{array}{ccccc}
 0 & 0 & 0 & 0 & 0 \\
 0 & 0 & 0 & 0 & 0 \\
 0 & 0 & 0 & 0 & 0 \\
 0 & 0 & 0 & 0 & 0 \\
 0 & 0 & 0 & 0 & 0 \\
\end{array}
\right)\right\}
$$

## Beyond the Notebooks {#sec:catstir-beyond}

**Infinitesimal generators and Jabotinsky matrices.** The remarkable discovery that $(\log M)[1{:},{:}{-1}]$ lands in the exponential Riordan class even for ordinary arrays like $\mathcal{C}$ is explained in full generality by the theory of **Jabotinsky matrices** and continuous iteration of formal power series ($h^{\circ r}(t)$).{{< cite "barry2016,flajolet2009" >}} Whenever $h(t) = t + h_2 t^2 + \cdots$ is iterated continuously via the autonomous ODE $\frac{\partial h_r}{\partial r} = \phi(h_r)$ with infinitesimal generator $\phi(t) = \dot{h}_0(t)$, the derivative of $h_r(t)^k$ at $r = 0$ is $k t^{k-1} \phi(t)$ — a first-order differential operator $\phi(t)\frac{d}{dt}$ whose matrix representation inherently multiplies column $k$ by $k$, automatically introducing the linear-in-$k$ diagonal scaling that characterizes exponential production matrices.

**Fractional iteration of $e^t - 1$.** Because $\mathcal{S} = \mathcal{R}_{\text{exp}}(e^t, e^t - 1)$, computing $\mathcal{S}^{1/2}$ is equivalent to computing the formal **half-iterate** $h_{1/2}(t)$ solving $h_{1/2}(h_{1/2}(t)) = e^t - 1$! The vanishing of $(\mathcal{S}^{1/2})_{3,0} = 0$ reflects a classical cancellation in the formal half-iterate of $e^t - 1$, first studied in functional-iteration theory by Écalle, Baker, and Jabotinsky.

## Exercises {#sec:catstir-exercises}

{{< thm kind="exercise" label="ex:catstir-logC-coeff" >}}
Using {{< eqref "eq:catstir-logC" >}} and the power series $C(t) = 1 + t + 2t^2 + 5t^3 + 14t^4 + \cdots$, compute the first four entries $c_1, c_2, c_3, c_4$ of column $0$ of $\log\mathcal{C}_5$ directly from the nilpotent expansion $\log\mathcal{C}_5 = \sum_{j=1}^4 \frac{(-1)^{j-1}}{j}(\mathcal{C}_5 - I)^j$, and verify that row $4$ of $\log\mathcal{C}_5$ is indeed $(c_4, 2c_3, 3c_2, 4c_1, 0)$.
{{< /thm >}}

{{< details summary="Solution" >}}
Let $E = \mathcal{C}_5 - I$. Column $0$ of $E, E^2, E^3, E^4$ is:
- $E$: $(0, 1, 2, 5, 14)^T$,
- $E^2$: $(0, 0, 2, 11, 52)^T$,
- $E^3$: $(0, 0, 0, 6, 62)^T$,
- $E^4$: $(0, 0, 0, 0, 24)^T$.

Applying $\sum_{j=1}^{4}\frac{(-1)^{j-1}}{j} E^j$ to column $0$ gives:
- $c_1 = 1$,
- $c_2 = 2 - \frac{2}{2} = 1$,
- $c_3 = 5 - \frac{11}{2} + \frac{6}{3} = \frac{3}{2}$,
- $c_4 = 14 - \frac{52}{2} + \frac{62}{3} - \frac{24}{4} = \frac{8}{3}$.

Therefore $(c_4, 2c_3, 3c_2, 4c_1, 0) = \bigl(\frac{8}{3}, 3, 3, 4, 0\bigr)$, matching row $4$ of $\log\mathcal{C}_5$ verbatim.
{{< /details >}}

{{< thm kind="exercise" label="ex:catstir-S-third" >}}
From {{< xref "thm:catstir-stirling" "full" >}}(1), column $0$ of $\mathcal{S}_m^r$ begins $1,\; r,\; \frac{r}{2}(3r - 1),\; \frac{r}{2}(2r - 1)(3r - 1)$. Predict which entries in column $0$ of the cube root $\mathcal{S}_m^{1/3}$ vanish identically, and verify by evaluating $\mathcal{S}_4^{1/3}$ directly.
{{< /thm >}}

{{< details summary="Solution" >}}
Since $(3r - 1)$ divides both $(\mathcal{S}_m^r)_{2,0} = \frac{r}{2}(3r - 1)$ and $(\mathcal{S}_m^r)_{3,0} = \frac{r}{2}(2r - 1)(3r - 1)$, setting $r = 1/3$ forces *both* $(\mathcal{S}_4^{1/3})_{2,0} = 0$ and $(\mathcal{S}_4^{1/3})_{3,0} = 0$! Indeed,

$$
\mathcal{S}_4^{1/3} = \begin{pmatrix}
1 & 0 & 0 & 0 \\
\frac{1}{3} & 1 & 0 & 0 \\
0 & 1 & 1 & 0 \\
0 & \frac{1}{3} & 2 & 1
\end{pmatrix},
$$

and cubing this $4 \times 4$ matrix directly recovers $\mathcal{S}_4 = \bigl[\left\{n+1 \atop k+1\right\}\bigr]_{0 \le n, k \le 3}$.
{{< /details >}}

{{< thm kind="exercise" label="ex:catstir-prod-diag" >}}
Verify the general diagonal production-matrix identity $(P_L)_{k,k} = \frac{L_{k+1,k}}{L_{k,k}} - \frac{L_{k,k-1}}{L_{k-1,k-1}}$ ($k \ge 1$) used in the proof of {{< xref "thm:catstir-stirling" "full" >}}(5), and apply it to $L = (\log\mathcal{C}_m)[1{:},{:}{-1}]$ using {{< eqref "eq:catstir-logC" >}} to prove directly why the main diagonal of $P_{(\log\mathcal{C}_m)[1{:},{:}{-1}]}$ is $1$ at $k = 0$ and $0$ for every $k \ge 1$.
{{< /thm >}}

{{< details summary="Solution" >}}
Since $L$ is invertible lower-triangular and $P_L = L^{-1} U L$ is upper Hessenberg ($(P_L)_{j,k} = 0$ for $k > j + 1$), equating the $(k, k + 1)$ entries of $L P_L = U L$ gives $L_{k,k}(P_L)_{k, k+1} = (UL)_{k, k+1} = L_{k+1, k+1}$, hence $(P_L)_{k, k+1} = L_{k+1,k+1}/L_{k,k}$. Equating the $(k, k)$ entries for $k \ge 1$ gives

$$
L_{k, k-1}(P_L)_{k-1, k} + L_{k, k}(P_L)_{k, k} = L_{k+1, k} \implies (P_L)_{k,k} = \frac{L_{k+1,k}}{L_{k,k}} - \frac{L_{k, k-1}}{L_{k-1, k-1}}.
$$

For $L = (\log\mathcal{C}_m)[1{:},{:}{-1}]$, {{< eqref "eq:catstir-logC" >}} gives $L_{k,k} = (k + 1)c_1$ and $L_{k+1,k} = (k + 1)c_2$, so the ratio $L_{k+1,k}/L_{k,k} = c_2/c_1 = 1/1 = 1$ is *independent* of $k$. Therefore $(P_L)_{0,0} = c_2/c_1 = 1$, and for every $k \ge 1$, $(P_L)_{k,k} = 1 - 1 = 0$.
{{< /details >}}
