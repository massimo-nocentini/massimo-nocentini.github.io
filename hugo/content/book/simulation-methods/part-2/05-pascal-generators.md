---
title: "Functions of the Pascal Array and Nilpotent Generators H"
linkTitle: "Pascal & Nilpotent Generators"
weight: 20
label: "ch:pascal"
---

{{< newthought "No single triangle" />}} tests the Hermite matrix-function calculus more incisively than the lower-triangular Pascal array $\mathcal{P}_m = \bigl[\binom{n}{k}\bigr]_{0 \le n, k < m}$. Sitting at the exact intersection of the ordinary and exponential Riordan groups — simultaneously $\mathcal{R}\bigl(\frac{1}{1-t}, \frac{t}{1-t}\bigr)$ and $\mathcal{R}_{\text{exp}}(e^t, t)$ — Pascal acts as a Rosetta Stone: lifting powers, exponentials, logarithms, and trigonometric functions onto $\mathcal{P}_m$ generates Touchard polynomials, Bell numbers, Stirling conjugations, and an entire family of nilpotent subdiagonal generators $\mathcal{H}$ whose exponentials build combinatorial arrays from arbitrary integer sequences.{{< cite "barry2016,nocentini2018" >}}

## The Function Catalog on the Pascal Array {#sec:pascal-catalog}

Because $\mathcal{P}_m$ is unipotent ($\sigma(\mathcal{P}_m) = \{(1, m)\}$), its component matrices are $Z^{[\mathcal{P}_m]}_{1,j} = \frac{1}{(j-1)!}(\mathcal{P}_m - I)^{j-1}$ ({{< xref "prop:hermite-comp" "full" >}}), and every analytic function $f$ lifts via $f(\mathcal{P}_m) = \sum_{j=0}^{m-1} \frac{f^{(j)}(1)}{j!} (\mathcal{P}_m - I)^j$. Even better, because $\mathcal{P}_m$ belongs to the exponential Appell subgroup $\mathcal{R}_{\text{exp}}(d(t), t)$ with $d(t) = e^t$, every function $f(\mathcal{P}_m)$ has a closed-form exponential generating function $f(\mathcal{P}) = \mathcal{R}_{\text{exp}}(f(e^t), t)$:

$$
\bigl(f(\mathcal{P}_m)\bigr)_{n,k} = \frac{n!}{k!}[t^n]\,f(e^t)\,t^k = \binom{n}{k}\,\bigl((n - k)!\,[t^{n-k}]\,f(e^t)\bigr). \label{eq:pascal-appell}
$$

Evaluating the complete classical catalog on $\mathcal{P}_m$ exposes a clean structural hierarchy across ordinary and exponential Riordan arrays.

{{< theorem note="Classical Matrix Functions of the Pascal Array" label="thm:pascal-catalog" >}}
For every integer $m \ge 1$, symbolic parameters $r, \alpha \in \mathbb{C}$, and indices $0 \le k \le n < m$:

1. **Symbolic powers:** $\mathcal{P}_m^r = \bigl[\binom{n}{k} r^{n-k}\bigr] = \mathcal{R}\bigl(\frac{1}{1-rt}, \frac{t}{1-rt}\bigr) = \mathcal{R}_{\text{exp}}(e^{rt}, t)$ belongs to **both** the ordinary and exponential Riordan groups. Its ordinary production matrix is bidiagonal, with $r$ on the main diagonal and $1$ on the first superdiagonal. In particular, $\mathcal{P}_m^{-1} = \bigl[(-1)^{n-k}\binom{n}{k}\bigr]$, $\mathcal{P}_m^{1/2} = \bigl[\binom{n}{k} 2^{-(n-k)}\bigr]$, and $\mathcal{P}_m^{1/4} = \bigl[\binom{n}{k} 4^{-(n-k)}\bigr]$.
2. **Exponential (Touchard and Bell triangles):**
   $$
   e^{\alpha\mathcal{P}_m} = e^{\alpha}\left[\binom{n}{k} T_{n-k}(\alpha)\right]_{0 \le n, k < m} = \mathcal{R}_{\text{exp}}\bigl(e^{\alpha e^t},\, t\bigr), \label{eq:pascal-exp}
   $$
   where $T_n(\alpha) = \sum_{j=0}^{n}\left\{n \atop j\right\}\alpha^j$ are the **Touchard polynomials**{{< index "Touchard polynomials" >}} and $T_n(1) = B_n$ are the **Bell numbers**{{< index "Bell numbers" >}} ($1, 1, 2, 5, 15, 52, 203, 877, \dots$). For $\alpha \ne 0$, $e^{\alpha\mathcal{P}_m}$ is an **exponential-only** Riordan array (not ordinary), and its ordinary production matrix $P_{e^{\alpha\mathcal{P}_m}}$ has $1$s on the first superdiagonal and **lower triangle equal to $\alpha\mathcal{P}_{m-1}$** (literally $\mathcal{P}_{m-1}$ when $\alpha = 1$).
3. **Logarithm:**
   $$
   (\log \mathcal{P}_m)_{n,k} = n\,\delta_{n, k+1} = \begin{cases} n, & n = k + 1, \\ 0, & \text{otherwise}, \end{cases} \label{eq:pascal-log}
   $$
   whose only nonzero entries are $1, 2, \dots, m - 1$ along the first subdiagonal. The shifted submatrix $(\log\mathcal{P}_m)[1{:},{:}{-1}] = \operatorname{diag}(1, 2, \dots, m - 1)$ has exponential production matrix with a single nonzero diagonal — the superdiagonal $k + 2$ ($k \ge 0$) — placing it inside the shifted exponential Riordan structure (not ordinary).
4. **Round-trip identities:** Since $\sigma(e^{\mathcal{P}_m}) = \{(e, m)\}$ and $\sigma(\log\mathcal{P}_m) = \{(0, m)\}$, evaluating the Hermite logarithm around $\lambda_1 = e$ recovers $\log(e^{\mathcal{P}_m}) = \mathcal{P}_m$, and evaluating the Hermite exponential around $\lambda_1 = 0$ recovers $e^{\alpha\log\mathcal{P}_m} = \mathcal{P}_m^{\alpha}$.
{{< /theorem >}}

{{< proof >}}
For (1), $f(e^t) = e^{rt} = \sum_{j=0}^{\infty}\frac{r^j}{j!}t^j$ in {{< eqref "eq:pascal-appell" >}} gives $\binom{n}{k}r^{n-k}$, which satisfies the ordinary Pascal recurrence $d_{n+1,k} = r\,d_{n,k} + d_{n,k-1}$ (hence bidiagonal $P_{\mathcal{P}_m^r}$ with diagonal $r$ and superdiagonal $1$).

For (2), Dobinski's exponential generating function $e^{\alpha(e^t - 1)} = \sum_{j=0}^{\infty} T_j(\alpha)\frac{t^j}{j!}$ yields $f(e^t) = e^{\alpha e^t} = e^{\alpha} e^{\alpha(e^t - 1)}$, establishing {{< eqref "eq:pascal-exp" >}}. Because $h(t) = t$ and $d'(t)/d(t) = \alpha e^t = \sum_{j=0}^{\infty} \frac{\alpha}{j!} t^j$, the exponential production matrix $P^{\text{exp}}_{e^{\alpha\mathcal{P}_m}}$ has superdiagonal $1, 2, 3, \dots$ and constant $j$-th subdiagonal $\alpha/j!$. Conjugating back to the ordinary production matrix via $P_{e^{\alpha\mathcal{P}_m}} = I_{\text{exp}} P^{\text{exp}}_{e^{\alpha\mathcal{P}_m}} I_{\text{exp}}^{-1}$ multiplies entry $(n, k)$ by $n!/k!$: the superdiagonal becomes $(n+1)\frac{n!}{(n+1)!} = 1$, and every lower-triangular entry ($k \le n$) becomes $\frac{\alpha}{(n-k)!}\frac{n!}{k!} = \alpha\binom{n}{k}$ — proving that the lower triangle of $P_{e^{\alpha\mathcal{P}_m}}$ is identically $\alpha\mathcal{P}_{m-1}$. Since columns $k \ge 1$ of $P_{e^{\alpha\mathcal{P}_m}}$ are not shifts of each other (entry $(n, k) = \alpha\binom{n}{k}$ grows with $k$), $e^{\alpha\mathcal{P}_m}$ is not an ordinary Riordan array.

For (3), $f(e^t) = \log(e^t) = t$ has only $[t^1] t = 1$ nonzero, so {{< eqref "eq:pascal-appell" >}} yields $\binom{n}{k}(n-k)!\,\delta_{n-k,1} = n\,\delta_{n,k+1}$. For the shifted diagonal matrix $D = \operatorname{diag}(1, 2, \dots, m - 1)$, $P_D = D^{-1} U D$ has superdiagonal $(k+2)/(k+1)$, so $P^{\text{exp}}_D = I_{\text{exp}}^{-1} P_D I_{\text{exp}}$ multiplies $(k, k+1)$ by $(k+1)!/k! = k + 1$, giving the arithmetic progression $k + 2$. Part (4) follows immediately from composition of analytic functions on spectra ({{< xref "ch:matfn" "full" >}}), as $e^{\alpha\log(e^t)} = e^{\alpha t}$ and $\log(e^{e^t}) = e^t$.
{{< /proof >}}

## The Stirling–Pascal Conjugation Theorems {#sec:pascal-stirling}

In {{< xref "ch:fdiff" "full" >}}, the pure Stirling matrix of the second kind $\mathcal{S}_{\text{pure}} = \bigl[\left\{n \atop k\right\}\bigr]_{0 \le n, k < m}$ transformed falling factorials into ordinary monomials. When $\mathcal{S}_{\text{pure}}$ conjugates the Pascal matrix $\mathcal{P}_m$, two startling identities link the Bell triangle $e^{-1}e^{\mathcal{P}_m}$ and the logarithmic shift $I + \log\mathcal{P}_m$ directly to $\mathcal{P}_m$ itself.{{< cite "nocentini2018" >}}

{{< theorem note="Stirling–Pascal Conjugation Theorems" label="thm:pascal-stirling" >}}
Let $S := \mathcal{S}_{\text{pure}} = \bigl[\left\{n \atop k\right\}\bigr]_{0 \le n, k < m}$ be the $m \times m$ Stirling matrix of the second kind. Then

$$
S^{-1}\mathcal{P}_m S = I + \log\mathcal{P}_m, \qquad S\mathcal{P}_m S^{-1} = e^{-1} e^{\mathcal{P}_m}. \label{eq:pascal-conj}
$$
{{< /theorem >}}

{{< proof >}}
Multiply the first identity on the left by $S$ to obtain the equivalent equation $\mathcal{P}_m S = S(I + \log\mathcal{P}_m)$. Comparing the $(n, k)$ entries on both sides:

$$
(\mathcal{P}_m S)_{n,k} = \sum_{j=k}^{n}\binom{n}{j}\left\{j \atop k\right\} = \left\{n + 1 \atop k + 1\right\},
$$

because partitioning $\{1, \dots, n + 1\}$ into $k + 1$ nonempty blocks is equivalent to choosing $j$ elements not in the block of $n + 1$ and partitioning them into $k$ blocks. Meanwhile, using {{< eqref "eq:pascal-log" >}} ($(\log\mathcal{P}_m)_{j,k} = (k + 1)\delta_{j, k+1}$),

$$
\bigl(S(I + \log\mathcal{P}_m)\bigr)_{n,k} = \left\{n \atop k\right\} + (k + 1)\left\{n \atop k + 1\right\} = \left\{n + 1 \atop k + 1\right\},
$$

by the fundamental Stirling II recurrence. Thus $\mathcal{P}_m S = S(I + \log\mathcal{P}_m)$, proving $S^{-1}\mathcal{P}_m S = I + \log\mathcal{P}_m$. Now apply the matrix exponential to both sides and use similarity invariance $e^{S^{-1} A S} = S^{-1} e^A S$:

$$
S^{-1} e^{\mathcal{P}_m} S = e^{S^{-1}\mathcal{P}_m S} = e^{I + \log\mathcal{P}_m} = e\cdot e^{\log\mathcal{P}_m} = e\,\mathcal{P}_m.
$$

Conjugating by $S$ and dividing by $e$ gives $S\mathcal{P}_m S^{-1} = e^{-1} e^{\mathcal{P}_m}$.
{{< /proof >}}

{{< remark >}}
The proof of {{< xref "thm:pascal-stirling" "full" >}} reveals why the pure Stirling matrix $\mathcal{S}_{\text{pure}}$ and the shifted Stirling matrix $\mathcal{S}_m = \bigl[\left\{n+1 \atop k+1\right\}\bigr]$ of {{< xref "ch:catstir" "full" >}} are inseparable: $\mathcal{S}_m = \mathcal{P}_m \mathcal{S}_{\text{pure}}$. In {{< xref "ch:jordan" "full" >}}, we will uncover an even deeper reason for {{< eqref "eq:pascal-conj" >}}: scaling the columns of $\mathcal{S}_{\text{pure}}$ by factorials produces the canonical Jordan eigenvector matrix $X_{\mathcal{P}}(\boldsymbol{e}_0) = \mathcal{S}_{\text{pure}} I_{\text{exp}}$ of $\mathcal{P}_m$!
{{< /remark >}}

## Trigonometric Identities on $\mathcal{P}_m$ {#sec:pascal-trig}

Applying the Hermite sine and cosine polynomials from {{< xref "thm:hermite-catalog" "full" >}} to $\mathcal{P}_m$ yields the exponential Appell matrices $\sin(\mathcal{P}_m) = \mathcal{R}_{\text{exp}}(\sin(e^t), t)$ and $\cos(\mathcal{P}_m) = \mathcal{R}_{\text{exp}}(\cos(e^t), t)$, whose entries are integer linear combinations of $\sin(1)$ and $\cos(1)$ — for instance, column $0$ of $\sin(\mathcal{P}_m)$ begins $\sin 1,\; \cos 1,\; \cos 1 - \sin 1,\; -3\sin 1,\; -6\sin 1 - 5\cos 1$. Because functional calculus on a single matrix is an algebra homomorphism ({{< xref "ch:matfn" "full" >}}), every scalar trigonometric identity transfers verbatim into matrix identities:

$$
\sin^2 \mathcal{P}_m + \cos^2 \mathcal{P}_m = I, \qquad \sin(2\mathcal{P}_m) = 2\sin\mathcal{P}_m \cos\mathcal{P}_m. \label{eq:pascal-trig}
$$

Notice that evaluating $\sin(2\mathcal{P}_m)$ independently requires recomputing the Hermite polynomial around the scaled spectrum $\sigma(2\mathcal{P}_m) = \{(2, m)\}$ — providing a stringent cross-check between two distinct Hermite interpolants ($\lambda_1 = 1$ versus $\lambda_1 = 2$).

## The Nilpotent Subdiagonal Generator $\mathcal{H}$ {#sec:pascal-H}

Equation {{< eqref "eq:pascal-log" >}} showed that $\mathcal{P}_m = e^{\log\mathcal{P}_m}$ is generated by exponentiating a single nilpotent matrix whose first subdiagonal holds the positive integers $1, 2, \dots, m - 1$. Replacing those integers by an arbitrary symbolic sequence $(h_0, h_1, \dots, h_{n-2})$ — and pairing a reversed, negated copy in the upper-left block with the forward copy in the lower-right block — defines the $2n \times 2n$ **block-signed nilpotent generator** $\mathcal{H}_{2n} = \mathcal{H}^{(-)}_n \oplus \mathcal{H}^{(+)}_n$:{{< cite "nocentini2018" >}}

$$
\bigl(\mathcal{H}^{(+)}_n\bigr)_{r,c} = h_c\,\delta_{r, c+1}, \qquad
\bigl(\mathcal{H}^{(-)}_n\bigr)_{r,c} = -h_{n-2-c}\,\delta_{r, c+1}, \qquad 0 \le r, c < n. \label{eq:pascal-H}
$$

Since $\mathcal{H}_{2n}$ is strictly lower triangular, its spectrum is $\sigma(\mathcal{H}_{2n}) = \{(0, 2n)\}$, its component polynomials simplify to the pure monomials $\Phi_{1,j}(z) = z^{j-1}/(j-1)!$, and $e^{\mathcal{H}_{2n}} = e^{\mathcal{H}^{(-)}_n} \oplus e^{\mathcal{H}^{(+)}_n}$ terminates after at most $n - 1$ powers.

{{< proposition note="Exponential of the Nilpotent Generator and Difference-Driven Production Matrix" label="prop:pascal-H" >}}
Let $\mathcal{H}^{(+)}_n$ and $\mathcal{H}^{(-)}_n$ be the $n \times n$ nilpotent subdiagonal blocks in {{< eqref "eq:pascal-H" >}} associated with a sequence $(h_0, h_1, \dots, h_{n-2})$. Then for $0 \le c \le r < n$:

$$
\bigl(e^{\mathcal{H}^{(+)}_n}\bigr)_{r,c} = \frac{1}{(r - c)!}\prod_{j=c}^{r-1} h_j, \qquad
\bigl(e^{\mathcal{H}^{(-)}_n}\bigr)_{r,c} = \frac{(-1)^{r-c}}{(r - c)!}\prod_{j=c}^{r-1} h_{n-2-j}. \label{eq:pascal-Hexp}
$$

Moreover, the ordinary production matrix $P_{e^{\mathcal{H}^{(+)}_n}}$ has $1$s on the first superdiagonal and, in columns $k \ge 1$ below the superdiagonal ($s := r - k \ge 0$), entries proportional to the $(s + 1)$-st forward difference $\Delta^{s+1} h_{k-1}$:

$$
\bigl(P_{e^{\mathcal{H}^{(+)}_n}}\bigr)_{r, k} = \frac{1}{(s + 1)!}\left(\prod_{j=k}^{r-1} h_j\right)\Delta^{s+1} h_{k-1}, \qquad 1 \le k \le r. \label{eq:pascal-Hprod}
$$
{{< /proposition >}}

{{< proof >}}
Multiplying by $\mathcal{H}^{(+)}_n$ shifts entries down by one row and multiplies column $c$ at step $j$ by $h_{c+j}$, so $(\mathcal{H}^{(+)}_n)^s$ has nonzero entries only along the $s$-th subdiagonal $(c + s, c)$ with value $\prod_{j=c}^{c+s-1} h_j$. Dividing by $s!$ and summing over $s = 0, \dots, n - 1$ gives {{< eqref "eq:pascal-Hexp" >}} for both blocks. For {{< eqref "eq:pascal-Hprod" >}}, note that the inverse of $e^{\mathcal{H}^{(+)}_n}$ is $e^{-\mathcal{H}^{(+)}_n}$ with $(r, c)$-entry $\frac{(-1)^{r-c}}{(r-c)!}\prod_{j=c}^{r-1} h_j$. Evaluating $(e^{-\mathcal{H}^{(+)}_n} U e^{\mathcal{H}^{(+)}_n})_{r, k}$ for $1 \le k \le r$ sums over $j = k - 1, \dots, r$:

$$
\sum_{j=k-1}^{r}\frac{(-1)^{r-j}}{(r - j)!}\left(\prod_{t=j}^{r-1} h_t\right)\frac{1}{(j + 1 - k)!}\left(\prod_{t=k}^{j} h_t\right) = \frac{1}{(r - k + 1)!}\left(\prod_{t=k}^{r-1} h_t\right)\sum_{j=k-1}^{r}(-1)^{r-j}\binom{r - k + 1}{j - k + 1} h_j,
$$

where the inner alternating binomial sum is precisely $\Delta^{r - k + 1} h_{k-1}$ from {{< xref "ch:fdiff" "full" >}}!
{{< /proof >}}

Equation {{< eqref "eq:pascal-Hprod" >}} unites Part I's finite-difference calculus with Part II's Riordan matrix theory: whenever $h_k$ is a polynomial of degree $d$ in $k$, all differences $\Delta^{s+1} h_k$ vanish for $s \ge d$, so $P_{e^{\mathcal{H}^{(+)}_n}}$ becomes **banded** of lower bandwidth $d - 1$! Varying the generator sequence $(h_k)$ sweeps through a remarkable gallery of triangles:

- **All-ones** ($h_k = 1$, degree $0$): $e^{\mathcal{H}^{(+)}_n} = M_{\text{expt}}(-1) = \mathcal{R}(e^t, t)$ and $e^{\mathcal{H}^{(-)}_n} = M_{\text{expt}}(1) = \mathcal{R}(e^{-t}, t)$ from {{< xref "ch:hermite" "full" >}}, with $\Delta h_k = 0$ forcing $P$ to be purely superdiagonal (plus column $0$).
- **Positive integers** ($h_k = k + 1$, degree $1$): $e^{\mathcal{H}^{(+)}_n} = \mathcal{P}_n$ and $e^{\mathcal{H}^{(-)}_n}$ is the anti-transposed inverse Pascal matrix $\bigl[(-1)^{r-c}\binom{n-1-c}{r-c}\bigr]$, with $\Delta h_k = 1$ and $\Delta^2 h_k = 0$ reproducing Pascal's bidiagonal production matrix!
- **Triangular numbers** ($h_k = \binom{k+2}{2} = 1, 3, 6, 10, 15, \dots$, degree $2$): $\Delta^3 h_k = 0$ forces $P_{e^{\mathcal{H}^{(+)}_n}}$ to be tridiagonal (in columns $k \ge 1$).
- **Combinatorial sequences**: Fibonacci ($h_k = F_{k+1}$), Catalan ($h_k = C_k$), factorials ($h_k = k!$), and powers of $2$ ($h_k = 2^k$, where $(e^{\mathcal{H}^{(+)}})_{r,c} = \frac{1}{(r-c)!} 2^{\binom{r}{2} - \binom{c}{2}}$) produce rapid super-exponentially growing triangles whose first columns we compare in {{< xref "fig:pascal-gen" "full" >}}.

Finally, shifting the generator entries down to the **second subdiagonal** ($r = c + 2$) produces the **aerated generator** $\mathcal{H}^{(2)}_n$ with $(\mathcal{H}^{(2)}_n)_{r,c} = h_c\,\delta_{r, c+2}$. Its exponential $e^{\mathcal{H}^{(2)}_n}$ exhibits a checkerboard zero pattern separating even and odd parities:

$$
\bigl(e^{\mathcal{H}^{(2)}_n}\bigr)_{r,c} = \begin{cases} \dfrac{1}{s!}\displaystyle\prod_{j=0}^{s-1} h_{c+2j}, & r - c = 2s \text{ even}, \\ 0, & r - c \text{ odd}. \end{cases} \label{eq:pascal-aerated}
$$

At $h_k = k + 1$, the odd-row/odd-column submatrix recovers the scaled Pascal entries $2^s \binom{k+s}{k}$ ($1;\; 2, 1;\; 4, 4, 1;\; 8, 12, 6, 1;\; \dots$, i.e. $\mathcal{P}^2$), while the even-row/even-column submatrix carries odd-double-factorial ratios $(2k + 2s - 1)!! / (s!(2k - 1)!!)$.

{{< fig src="images/simulation-methods/pascal-gen.svg" label="fig:pascal-gen" alt="Log-10 scale growth plot of column 0 entries (rows n = 0 to 10) for functions of Pascal and nilpotent generators: exponential of all-ones H (1/n!, decaying), P^(1/2) (2^(-n), decaying), P^2 (2^n), Bell numbers from e^(-1) e^P, and e^H generated by Fibonacci, triangular, and Catalan sequences rising super-exponentially." short="Growth of first columns of Pascal powers, Bell numbers, and nilpotent generators" >}}Log-scale growth ($\log_{10}$ magnitude) of column $0$ ($n = 0, \dots, 10$) across Pascal functions and nilpotent generators $e^{\mathcal{H}}$: decaying sequences $M_{\text{expt}}(-1)$ ($1/n!$, from $h_k = 1$) and $\mathcal{P}^{1/2}$ ($2^{-n}$); geometric growth $\mathcal{P}^2$ ($2^n$); Bell numbers $B_n$ from $e^{-1}e^{\mathcal{P}}$; and super-exponential columns of $e^{\mathcal{H}}$ driven by triangular numbers, Fibonacci numbers, and Catalan numbers. Computed and drawn by the Wolfram kernel.{{< /fig >}}

## In Wolfram Language {#sec:pascal-wl}

We verify the full Pascal function catalog, the production matrix $P_{e^{\mathcal{P}}}$, both Stirling–Pascal conjugation theorems {{< eqref "eq:pascal-conj" >}}, the trigonometric identities {{< eqref "eq:pascal-trig" >}}, and the nilpotent generators $\mathcal{H}$ and $\mathcal{H}^{(2)}$.

{{< marginnote >}}Constructing the $6 \times 6$ Pascal triangle $\mathcal{P}_6$ and binding it to `pMat` for reuse across the chapter's checks.{{< /marginnote >}}

```js
const pMat = await show`Table[Binomial[n, k], {n, 0, 5}, {k, 0, 5}]`
```

$$
\mathcal{P}_6 = \left(
\begin{array}{cccccc}
 1 & 0 & 0 & 0 & 0 & 0 \\
 1 & 1 & 0 & 0 & 0 & 0 \\
 1 & 2 & 1 & 0 & 0 & 0 \\
 1 & 3 & 3 & 1 & 0 & 0 \\
 1 & 4 & 6 & 4 & 1 & 0 \\
 1 & 5 & 10 & 10 & 5 & 1 \\
\end{array}
\right)
$$

{{< marginnote >}}Symbolic power $\mathcal{P}_5^r$ computed by the nilpotent Hermite polynomial $\sum_{j=0}^4 \binom{r}{j}(\mathcal{P}_5 - I)^j$, together with its bidiagonal ordinary production matrix $P_{\mathcal{P}_5^r}$.{{< /marginnote >}}

```js
await show`With[{p5 = ${pMat}[[1 ;; 5, 1 ;; 5]]}, With[{pr = Expand[IdentityMatrix[5] + Sum[Binomial[r, j] MatrixPower[p5 - IdentityMatrix[5], j], {j, 1, 4}]]}, {pr, Simplify[Inverse[pr][[1 ;; 4, 1 ;; 4]] . pr[[2 ;; 5, 1 ;; 4]]]}]]`
```

$$
\bigl(\mathcal{P}_5^r,\; P_{\mathcal{P}_5^r}\bigr) = \left\{\left(
\begin{array}{ccccc}
 1 & 0 & 0 & 0 & 0 \\
 r & 1 & 0 & 0 & 0 \\
 r^2 & 2 r & 1 & 0 & 0 \\
 r^3 & 3 r^2 & 3 r & 1 & 0 \\
 r^4 & 4 r^3 & 6 r^2 & 4 r & 1 \\
\end{array}
\right),\left(
\begin{array}{cccc}
 r & 1 & 0 & 0 \\
 0 & r & 1 & 0 \\
 0 & 0 & r & 1 \\
 0 & 0 & 0 & r \\
\end{array}
\right)\right\}
$$

{{< marginnote >}}Normalized matrix exponential $e^{-\alpha} e^{\alpha \mathcal{P}_5}$: column $0$ exhibits the Touchard polynomials $T_n(\alpha) = 1, \alpha, \alpha^2 + \alpha, \alpha^3 + 3\alpha^2 + \alpha, \alpha^4 + 6\alpha^3 + 7\alpha^2 + \alpha$, weighted across columns by $\binom{n}{k}$.{{< /marginnote >}}

```js
await show`With[{p5 = ${pMat}[[1 ;; 5, 1 ;; 5]]}, Expand[IdentityMatrix[5] + Sum[al^j/j! MatrixPower[p5 - IdentityMatrix[5], j], {j, 1, 4}]]]`
```

$$
e^{-\alpha} e^{\alpha \mathcal{P}_5} = \left(
\begin{array}{ccccc}
 1 & 0 & 0 & 0 & 0 \\
 \text{al} & 1 & 0 & 0 & 0 \\
 \text{al}+\text{al}^2 & 2 \text{al} & 1 & 0 & 0 \\
 \text{al}+3 \text{al}^2+\text{al}^3 & 3 \text{al}+3 \text{al}^2 & 3 \text{al} & 1 & 0 \\
 \text{al}+7 \text{al}^2+6 \text{al}^3+\text{al}^4 & 4 \text{al}+12 \text{al}^2+4 \text{al}^3 & 6 \text{al}+6 \text{al}^2 & 4 \text{al} & 1 \\
\end{array}
\right)
$$

{{< marginnote >}}Ordinary production matrix of $e^{\mathcal{P}_6}$ ($5 \times 5$): $1$s along the first superdiagonal and literally $\mathcal{P}_5$ in the lower triangle, confirming {{< xref "thm:pascal-catalog" "full" >}}(2).{{< /marginnote >}}

```js
await show`With[{ep = IdentityMatrix[6] + Sum[MatrixPower[${pMat} - IdentityMatrix[6], j]/j!, {j, 1, 5}]}, Simplify[Inverse[ep][[1 ;; 5, 1 ;; 5]] . ep[[2 ;; 6, 1 ;; 5]]]]`
```

$$
P_{e^{\mathcal{P}_6}} = \left(
\begin{array}{ccccc}
 1 & 1 & 0 & 0 & 0 \\
 1 & 1 & 1 & 0 & 0 \\
 1 & 2 & 1 & 1 & 0 \\
 1 & 3 & 3 & 1 & 1 \\
 1 & 4 & 6 & 4 & 1 \\
\end{array}
\right)
$$

{{< marginnote >}}Matrix logarithm $\log \mathcal{P}_6$ (subdiagonal $1, 2, 3, 4, 5$) and the round-trip exponential $e^{\alpha \log \mathcal{P}_5} = \mathcal{P}_5^{\alpha}$ evaluated around $\lambda_1 = 0$.{{< /marginnote >}}

```js
await show`With[{lp = Sum[(-1)^(j - 1)/j MatrixPower[${pMat} - IdentityMatrix[6], j], {j, 1, 5}]}, {lp, Expand[IdentityMatrix[5] + Sum[al^j/j! MatrixPower[lp[[1 ;; 5, 1 ;; 5]], j], {j, 1, 4}]]}]`
```

$$
\bigl(\log \mathcal{P}_6,\; e^{\alpha \log \mathcal{P}_5}\bigr) = \left\{\left(
\begin{array}{cccccc}
 0 & 0 & 0 & 0 & 0 & 0 \\
 1 & 0 & 0 & 0 & 0 & 0 \\
 0 & 2 & 0 & 0 & 0 & 0 \\
 0 & 0 & 3 & 0 & 0 & 0 \\
 0 & 0 & 0 & 4 & 0 & 0 \\
 0 & 0 & 0 & 0 & 5 & 0 \\
\end{array}
\right),\left(
\begin{array}{ccccc}
 1 & 0 & 0 & 0 & 0 \\
 \text{al} & 1 & 0 & 0 & 0 \\
 \text{al}^2 & 2 \text{al} & 1 & 0 & 0 \\
 \text{al}^3 & 3 \text{al}^2 & 3 \text{al} & 1 & 0 \\
 \text{al}^4 & 4 \text{al}^3 & 6 \text{al}^2 & 4 \text{al} & 1 \\
\end{array}
\right)\right\}
$$

{{< marginnote >}}Both Stirling–Pascal Conjugation Theorems ({{< xref "thm:pascal-stirling" "full" >}}) verified at $m = 6$: $\mathcal{S}_{\text{pure}}\mathcal{P}_6\mathcal{S}_{\text{pure}}^{-1}$ is the Bell triangle $e^{-1}e^{\mathcal{P}_6}$ (column $0$: $1, 1, 2, 5, 15, 52$), and $\mathcal{S}_{\text{pure}}^{-1}\mathcal{P}_6\mathcal{S}_{\text{pure}}$ is $I + \log\mathcal{P}_6$.{{< /marginnote >}}

```js
await show`With[{st = Table[StirlingS2[n, k], {n, 0, 5}, {k, 0, 5}]}, {st . ${pMat} . Inverse[st], Inverse[st] . ${pMat} . st}]`
```

$$
\bigl(\mathcal{S}_{\text{pure}}\mathcal{P}_6\mathcal{S}_{\text{pure}}^{-1},\; \mathcal{S}_{\text{pure}}^{-1}\mathcal{P}_6\mathcal{S}_{\text{pure}}\bigr) = \left\{\left(
\begin{array}{cccccc}
 1 & 0 & 0 & 0 & 0 & 0 \\
 1 & 1 & 0 & 0 & 0 & 0 \\
 2 & 2 & 1 & 0 & 0 & 0 \\
 5 & 6 & 3 & 1 & 0 & 0 \\
 15 & 20 & 12 & 4 & 1 & 0 \\
 52 & 75 & 50 & 20 & 5 & 1 \\
\end{array}
\right),\left(
\begin{array}{cccccc}
 1 & 0 & 0 & 0 & 0 & 0 \\
 1 & 1 & 0 & 0 & 0 & 0 \\
 0 & 2 & 1 & 0 & 0 & 0 \\
 0 & 0 & 3 & 1 & 0 & 0 \\
 0 & 0 & 0 & 4 & 1 & 0 \\
 0 & 0 & 0 & 0 & 5 & 1 \\
\end{array}
\right)\right\}
$$

{{< marginnote >}}Trigonometric identities {{< eqref "eq:pascal-trig" >}} verified on $\mathcal{P}_5$ by independent Hermite expansions around $\lambda_1 = 1$ and $\lambda_1 = 2$: both residuals vanish identically.{{< /marginnote >}}

```js
await show`With[{p5 = ${pMat}[[1 ;; 5, 1 ;; 5]], z5 = ${pMat}[[1 ;; 5, 1 ;; 5]] - IdentityMatrix[5]}, With[{sp = Sin[1] IdentityMatrix[5] + Sum[Sin[1 + j Pi/2]/j! MatrixPower[z5, j], {j, 1, 4}], cp = Cos[1] IdentityMatrix[5] + Sum[Cos[1 + j Pi/2]/j! MatrixPower[z5, j], {j, 1, 4}], s2p = Sin[2] IdentityMatrix[5] + Sum[Sin[2 + j Pi/2]/j! MatrixPower[2 p5 - 2 IdentityMatrix[5], j], {j, 1, 4}]}, {Simplify[TrigReduce[sp . sp + cp . cp - IdentityMatrix[5]]], Simplify[TrigReduce[s2p - 2 sp . cp]]}]]`
```

$$
\bigl(\sin^2\mathcal{P}_5 + \cos^2\mathcal{P}_5 - I,\; \sin(2\mathcal{P}_5) - 2\sin\mathcal{P}_5\cos\mathcal{P}_5\bigr) = \left\{\left(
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

{{< marginnote >}}Exponentials of two nilpotent generators: left, $e^{\mathcal{H}_5}$ driven by triangular numbers $h_k = \binom{k+2}{2} = 1, 3, 6, 10$; right, the aerated generator $e^{\mathcal{H}_6^{(2)}}$ at $h_k = k + 1$, displaying its checkerboard parity decoupling.{{< /marginnote >}}

```js
await show`With[{hTri = Table[If[n == k + 1, Binomial[k + 2, 2], 0], {n, 0, 4}, {k, 0, 4}], hAer = Table[If[n == k + 2, k + 1, 0], {n, 0, 5}, {k, 0, 5}]}, {IdentityMatrix[5] + Sum[MatrixPower[hTri, j]/j!, {j, 1, 4}], IdentityMatrix[6] + Sum[MatrixPower[hAer, j]/j!, {j, 1, 5}]}]`
```

$$
\bigl(e^{\mathcal{H}_5^{(\text{tri})}},\; e^{\mathcal{H}_6^{(2)}}\bigr) = \left\{\left(
\begin{array}{ccccc}
 1 & 0 & 0 & 0 & 0 \\
 1 & 1 & 0 & 0 & 0 \\
 \frac{3}{2} & 3 & 1 & 0 & 0 \\
 3 & 9 & 6 & 1 & 0 \\
 \frac{15}{2} & 30 & 30 & 10 & 1 \\
\end{array}
\right),\left(
\begin{array}{cccccc}
 1 & 0 & 0 & 0 & 0 & 0 \\
 0 & 1 & 0 & 0 & 0 & 0 \\
 1 & 0 & 1 & 0 & 0 & 0 \\
 0 & 2 & 0 & 1 & 0 & 0 \\
 \frac{3}{2} & 0 & 3 & 0 & 1 & 0 \\
 0 & 4 & 0 & 4 & 0 & 1 \\
\end{array}
\right)\right\}
$$

## Beyond the Notebooks {#sec:pascal-beyond}

**Lie algebra of the Riordan group.** Writing $\mathcal{P}_m = e^{\log\mathcal{P}_m}$ places the Pascal array inside the one-parameter Lie subgroup $t \mapsto \mathcal{P}_m^t = e^{t \log\mathcal{P}_m}$ generated by the nilpotent differentiation matrix $L = \log\mathcal{P}_m$, which represents $\frac{d}{dx}$ on the monomial basis $x^n$ (so $e^{tL}$ represents the Taylor shift operator $f(x) \mapsto f(x + t)$). More generally, the Lie algebra of the entire Riordan group consists of strictly lower-triangular matrices whose exponential maps land inside the ordinary or exponential Riordan group — a perspective developed systematically in Cheon–Kim–Shapiro's Lie-theoretic treatment of Riordan arrays and Barry's monograph.{{< cite "barry2016,shapiro1991" >}}

**Generalized Pascal triangles and $q$-analogs.** Replacing $h_k = k + 1$ in $\mathcal{H}^{(+)}_n$ by the $q$-integer $[k + 1]_q = 1 + q + \cdots + q^k$ (or by arbitrary orthogonal-polynomial recurrence coefficients) produces deformed exponentials $e^{\mathcal{H}(q)}$ whose entries interpolate between $M_{\text{expt}}(-1)$ ($q = 0$) and $\mathcal{P}_n$ ($q = 1$), connecting subdiagonal nilpotent generators to $q$-combinatorics and quantum calculus.

## Exercises {#sec:pascal-exercises}

{{< thm kind="exercise" label="ex:pascal-exp-prod" >}}
Using {{< xref "thm:pascal-catalog" "full" >}}(2), compute the $(n, k)$-th entry of the ordinary production matrix $P_{e^{\alpha\mathcal{P}_m}}$ for general $\alpha \in \mathbb{C}$, and deduce the combinatorial recurrence satisfied by the Touchard polynomials $T_{n+1}(\alpha)$ in column $0$ of $e^{-\alpha} e^{\alpha\mathcal{P}_m}$.
{{< /thm >}}

{{< details summary="Solution" >}}
As proved in {{< xref "thm:pascal-catalog" "full" >}}, $(P_{e^{\alpha\mathcal{P}_m}})_{n,k} = \alpha\binom{n}{k}$ for $k \le n$, $1$ for $k = n + 1$, and $0$ for $k > n + 1$. Writing $M = e^{-\alpha} e^{\alpha\mathcal{P}_m}$ with $M_{n,k} = \binom{n}{k} T_{n-k}(\alpha)$, the defining relation $UM = M P_{e^{\alpha\mathcal{P}_m}}$ at column $0$ reads

$$
T_{n+1}(\alpha) = M_{n+1, 0} = \sum_{k=0}^{n} M_{n,k} (P_{e^{\alpha\mathcal{P}_m}})_{k, 0} = \sum_{k=0}^{n} \binom{n}{k} T_{n-k}(\alpha)\cdot \alpha\binom{k}{0} = \alpha\sum_{j=0}^{n}\binom{n}{j} T_j(\alpha),
$$

which is the classical binomial recurrence for Touchard polynomials (and for Bell numbers $B_{n+1} = \sum_{j=0}^n \binom{n}{j} B_j$ at $\alpha = 1$).
{{< /details >}}

{{< thm kind="exercise" label="ex:pascal-conj-pow" >}}
Extend {{< xref "thm:pascal-stirling" "full" >}} to arbitrary symbolic powers $r \in \mathbb{C}$ by proving that

$$
S^{-1} \mathcal{P}_m^r S = (I + \log\mathcal{P}_m)^r, \qquad S \mathcal{P}_m^r S^{-1} = e^{-r} e^{r\mathcal{P}_m} = \left[\binom{n}{k} T_{n-k}(r)\right]_{0 \le n, k < m}.
$$

In particular, explain why conjugating $\mathcal{P}_m^r$ by $\mathcal{S}_{\text{pure}}$ directly generates the entire Touchard polynomial triangle at argument $r$.
{{< /thm >}}

{{< details summary="Solution" >}}
By similarity invariance of analytic matrix functions applied to {{< eqref "eq:pascal-conj" >}},

$$
S^{-1}\mathcal{P}_m^r S = (S^{-1}\mathcal{P}_m S)^r = (I + \log\mathcal{P}_m)^r,
$$

and simultaneously

$$
S \mathcal{P}_m^r S^{-1} = (S \mathcal{P}_m S^{-1})^r = \bigl(e^{-1} e^{\mathcal{P}_m}\bigr)^r = e^{-r} e^{r\mathcal{P}_m} = \left[\binom{n}{k} T_{n-k}(r)\right],
$$

where the last equality follows from {{< eqref "eq:pascal-exp" >}} with $\alpha = r$. Thus the one-parameter Touchard family $e^{-r}e^{r\mathcal{P}_m}$ is simply the $\mathcal{S}_{\text{pure}}$-conjugate of the Pascal power group $\mathcal{P}_m^r$.
{{< /details >}}

{{< thm kind="exercise" label="ex:pascal-H-tri" >}}
Using {{< eqref "eq:pascal-Hprod" >}}, compute the explicit $4 \times 4$ ordinary production matrix of $e^{\mathcal{H}^{(+)}_5}$ for the triangular-number generator $h_k = \binom{k+2}{2} = (1, 3, 6, 10)$, and verify that the entire matrix is **tridiagonal** (including column $0$!).
{{< /thm >}}

{{< details summary="Solution" >}}
The forward differences of $h = (1, 3, 6, 10)$ are $\Delta h = (2, 3, 4)$, $\Delta^2 h = (1, 1)$, and $\Delta^3 h = (0)$. By {{< eqref "eq:pascal-Hprod" >}}, in columns $k \ge 1$ the superdiagonal is $1$, the main diagonal is $\Delta h_{k-1} = (2, 3, 4)$, the first subdiagonal is $\frac{1}{2} h_k \Delta^2 h_{k-1} = (\frac{3}{2}, 3)$, and all lower subdiagonals vanish because $\Delta^3 h \equiv 0$. Extending $h_k = \frac{(k+1)(k+2)}{2}$ to $k = -1$ gives $h_{-1} = 0$, so column $0$ also obeys the same degree-$2$ vanishing: direct multiplication of $e^{-\mathcal{H}^{(+)}_5}$ with column $0$ of $U e^{\mathcal{H}^{(+)}_5}$, namely $(1, \frac{3}{2}, 3, \frac{15}{2})^T$, yields column $0$ equal to $(1, \frac{1}{2}, 0, 0)^T$. Hence the entire $4 \times 4$ production matrix is tridiagonal:

$$
P_{e^{\mathcal{H}^{(+)}_5}} = \begin{pmatrix}
1 & 1 & 0 & 0 \\
\frac{1}{2} & 2 & 1 & 0 \\
0 & \frac{3}{2} & 3 & 1 \\
0 & 0 & 3 & 4
\end{pmatrix}.
$$
{{< /details >}}
