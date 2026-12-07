---
title: "Unipotent Riordan Matrices and Matricial Hermite Decomposition"
linkTitle: "Matricial Hermite Decomposition"
weight: 10
label: "ch:hermite"
---

{{< newthought "Part I built two independent machines" />}} — the osculatory Hermite calculus for matrix functions ({{< xref "ch:matfn" "full" >}}) and the algebra of ordinary and exponential Riordan arrays ({{< xref "ch:riordan" "full" >}}). Now the two machines interlock. Every unipotent lower-triangular Riordan matrix $\mathcal{R}_m$ carries the single collapsed spectrum $\sigma(\mathcal{R}_m) = \{(\lambda_1 = 1, m)\}$, which strips away all multi-eigenvalue interpolation overhead and reveals a hidden Riordan matrix sitting *inside* the Hermite interpolating polynomial itself.{{< cite "brugnano2016,nocentini2018" >}}

## Component Polynomials of a Generic Unipotent Riordan Matrix {#sec:hermite-generic}

Let $\mathcal{R}_m$ be the most abstract $m \times m$ unipotent lower-triangular matrix, with $1$s on the main diagonal and indeterminate entries $d_{n,k}$ below it ($0 \le k < n < m$). Because $\mathcal{R}_m$ is triangular with identical diagonal entries, its characteristic polynomial is $(z - \lambda_1)^m$ with $\lambda_1 = 1$, so its spectrum consists of a single eigenvalue of full algebraic multiplicity:

$$
\sigma(\mathcal{R}_m) = \bigl\{(\lambda_1, m)\bigr\}, \qquad \lambda_1 = 1. \label{eq:hermite-spec}
$$

Recall from {{< xref "ch:matfn" "full" >}} that the osculatory component polynomials $\Phi_{1,j}(z)$ ($1 \le j \le m$) of degree at most $m - 1$ are uniquely determined by the $m$ derivative conditions

$$
\left.\frac{d^{r-1}}{dz^{r-1}} \Phi_{1,j}(z)\right|_{z=\lambda_1} = \delta_{r,j}, \qquad 1 \le r, j \le m. \label{eq:hermite-osc}
$$

When only one eigenvalue is present, the Vandermonde–Hermite system is already triangular in the shifted basis $(z - \lambda_1)^{j-1}$, and the entire family collapses to a single closed form.

{{< proposition note="Unipotent Component Polynomials and Matrices" label="prop:hermite-comp" >}}
For any $m \times m$ matrix $A$ with single-eigenvalue spectrum $\sigma(A) = \{(\lambda_1, m)\}$ — in particular any unipotent lower-triangular Riordan matrix $\mathcal{R}_m$ ($\lambda_1 = 1$) — the osculatory component polynomials and component matrices are

$$
\Phi_{1,j}(z) = \frac{(z - \lambda_1)^{j-1}}{(j-1)!}, \qquad Z^{[A]}_{1,j} = \Phi_{1,j}(A) = \frac{1}{(j-1)!}(A - \lambda_1 I)^{j-1}, \qquad 1 \le j \le m. \label{eq:hermite-phi}
$$

Consequently, $Z^{[\mathcal{R}_m]}_{1,1} = I$, $Z^{[\mathcal{R}_m]}_{1,2} = \mathcal{R}_m - I$ is strictly lower triangular (hence nilpotent with $(Z^{[\mathcal{R}_m]}_{1,2})^m = 0$), and every higher component matrix is a scaled power of $Z^{[\mathcal{R}_m]}_{1,2}$.
{{< /proposition >}}

{{< proof >}}
Differentiating $\Phi_{1,j}(z) = (z - \lambda_1)^{j-1}/(j-1)!$ $(r-1)$ times gives $(z - \lambda_1)^{j-r}/(j-r)!$ for $r \le j$ and $0$ for $r > j$; evaluating at $z = \lambda_1$ leaves $1$ when $r = j$ and $0$ otherwise, satisfying {{< eqref "eq:hermite-osc" >}}. Since $\deg \Phi_{1,j} = j - 1 \le m - 1$, uniqueness of Hermite interpolation completes the first identity, and substituting $z = A$ gives $Z^{[A]}_{1,j} = \frac{1}{(j-1)!}(A - \lambda_1 I)^{j-1}$. For $\mathcal{R}_m$, subtracting $I$ zeroes the main diagonal, so each multiplication by $Z^{[\mathcal{R}_m]}_{1,2}$ pushes nonzero entries down by at least one subdiagonal; in particular, $(Z^{[\mathcal{R}_m]}_{1,3})_{n,k} = \frac{1}{2}\sum_{s=k+1}^{n-1} d_{n,s} d_{s,k}$ vanishes unless $n \ge k + 2$, and $(Z^{[\mathcal{R}_m]}_{1,2})^m = 0$.
{{< /proof >}}

Because $Z_{1,2} = \mathcal{R}_m - I$ is nilpotent of index at most $m$, evaluating the degree-$(m-1)$ Hermite interpolating polynomial $g_m(z) = \sum_{j=0}^{m-1} f^{(j)}(\lambda_1)\Phi_{1,j+1}(z)$ at $z = \mathcal{R}_m$ is equivalent to truncating the Taylor series of $f(\lambda_1 + w)$ at order $m - 1$ and evaluating at the strictly lower-triangular matrix $w = Z_{1,2}$:

$$
f(\mathcal{R}_m) = g_m(\mathcal{R}_m) = \sum_{j=0}^{m-1} \frac{f^{(j)}(1)}{j!} (\mathcal{R}_m - I)^j. \label{eq:hermite-taylor}
$$

Expanding $(z - \lambda_1)^j$ in powers of $z$, however, reveals a richer matricial structure linking the component polynomials directly to the Riordan group.

## The Matricial Characterization Theorem {#sec:hermite-matricial}

Collect the $m$ component polynomials and the exponential monomial basis into column vectors:

$$
\boldsymbol{\Phi}_{\text{expt}}(z) := \begin{pmatrix} \Phi_{1,1}(z) \\ \Phi_{1,2}(z) \\ \vdots \\ \Phi_{1,m}(z) \end{pmatrix}, \qquad
\mathbf{z}_{\text{expt}} := \begin{pmatrix} 1 \\ z \\ z^2/2! \\ \vdots \\ z^{m-1}/(m-1)! \end{pmatrix}, \qquad
\mathbf{z}_{\text{ord}} := \begin{pmatrix} 1 \\ z \\ z^2 \\ \vdots \\ z^{m-1} \end{pmatrix}.
$$

Expanding $\Phi_{1,n+1}(z) = \frac{(z-\lambda_1)^n}{n!} = \sum_{k=0}^{n} \frac{(-\lambda_1)^{n-k}}{(n-k)!} \frac{z^k}{k!}$ expresses the transition from monomials to osculatory basis polynomials as a single matrix-vector product.

{{< theorem note="Matricial Characterization of Unipotent Hermite Polynomials" label="thm:hermite-matricial" >}}
Let $M_{\text{expt}}(\lambda_1)$ be the $m \times m$ ordinary Riordan array{{< index "M_expt@$M_{\text{expt}}$" >}}

$$
M_{\text{expt}}(\lambda_1) = \mathcal{R}(e^{-\lambda_1 t},\, t) = \left[\frac{(-\lambda_1)^{n-k}}{(n-k)!}\right]_{0 \le n, k < m}, \label{eq:hermite-mexpt}
$$

and let $M_{\text{ord}}(\lambda_1) := M_{\text{expt}}(\lambda_1)\, I_{\text{exp}}^{-1} = \bigl[\frac{(-\lambda_1)^{n-k}}{k!(n-k)!}\bigr]_{0 \le n, k < m}$, where $I_{\text{exp}} = \operatorname{diag}(0!, 1!, \dots, (m-1)!)$. Then:

1. $\boldsymbol{\Phi}_{\text{expt}}(z) = M_{\text{expt}}(\lambda_1)\,\mathbf{z}_{\text{expt}} = M_{\text{ord}}(\lambda_1)\,\mathbf{z}_{\text{ord}}$.
2. The inverse $M_{\text{expt}}(\lambda_1)^{-1} = \mathcal{R}(e^{\lambda_1 t},\, t) = \bigl[\frac{\lambda_1^{n-k}}{(n-k)!}\bigr]$ has strictly nonnegative entries for all $\lambda_1 > 0$.
3. The ordinary production matrix $P_{M_{\text{expt}}}$ has $1$s on the first superdiagonal, column $0$ equal to $(-\lambda_1, -\lambda_1^2/2!, -\lambda_1^3/3!, \dots)^T$, and zeros elsewhere.
4. For any function $f$ analytic at $\lambda_1$, setting $D_f := \operatorname{diag}\bigl(f(\lambda_1), f'(\lambda_1), \dots, f^{(m-1)}(\lambda_1)\bigr)$ and $DE := D_f M_{\text{expt}}(\lambda_1)$ yields the matricial representation

$$
g_m(z) = \mathbf{1}^T D_f \boldsymbol{\Phi}_{\text{expt}}(z) = \mathbf{1}^T DE\, \mathbf{z}_{\text{expt}}, \label{eq:hermite-de}
$$

where $\mathbf{1} = (1, 1, \dots, 1)^T \in \mathbb{R}^m$.
{{< /theorem >}}

{{< proof >}}
By the binomial theorem, the $n$-th entry of $M_{\text{expt}}(\lambda_1)\mathbf{z}_{\text{expt}}$ is

$$
\sum_{k=0}^{n} \frac{(-\lambda_1)^{n-k}}{(n-k)!}\frac{z^k}{k!} = \frac{1}{n!}\sum_{k=0}^{n}\binom{n}{k}(-\lambda_1)^{n-k}z^k = \frac{(z - \lambda_1)^n}{n!} = \Phi_{1,n+1}(z),
$$

which is also the coefficient of $t^n$ in the Riordan Fundamental Theorem identity $e^{-\lambda_1 t}\cdot e^{zt} = e^{(z-\lambda_1)t}$ for $\mathcal{R}(e^{-\lambda_1 t}, t)$ acting on the exponential monomial vector $\mathbf{z}_{\text{expt}}$. Since $\mathbf{z}_{\text{expt}} = I_{\text{exp}}^{-1}\mathbf{z}_{\text{ord}}$, replacing $M_{\text{expt}}$ by $M_{\text{ord}} = M_{\text{expt}} I_{\text{exp}}^{-1}$ yields the ordinary representation, whose denominators $k!(n-k)!$ at $\lambda_1 = 1$ form the symmetric factorial triangle OEIS A098361.{{< cite "oeis" >}} In the Riordan group ({{< xref "ch:riordan" "full" >}}), $(e^{-\lambda_1 t}, t)^{-1} = (1/e^{-\lambda_1 t}, t) = (e^{\lambda_1 t}, t)$, proving (2). Its $A$-sequence is $A(t) = t/\bar{h}(t) = 1$, and its $Z$-sequence is

$$
Z(t) = \frac{d(t) - d(0)}{t\,d(t)} = \frac{e^{-\lambda_1 t} - 1}{t\,e^{-\lambda_1 t}} = \frac{1 - e^{\lambda_1 t}}{t} = -\sum_{j=0}^{\infty}\frac{\lambda_1^{j+1}}{(j+1)!}t^j,
$$

which gives the exact entries of $P_{M_{\text{expt}}}$ in (3). Finally, left-multiplying $\boldsymbol{\Phi}_{\text{expt}}(z) = M_{\text{expt}}(\lambda_1)\mathbf{z}_{\text{expt}}$ by $D_f$ scales row $j$ by $f^{(j)}(\lambda_1)$, and summing the rows via $\mathbf{1}^T$ produces $g_m(z) = \sum_{j=0}^{m-1} f^{(j)}(\lambda_1)\Phi_{1,j+1}(z)$.
{{< /proof >}}

Notice the dual interpretation of {{< eqref "eq:hermite-de" >}}: multiplying $DE$ on the right by $\mathbf{z}_{\text{expt}}$ first produces the Taylor-term vector $\bigl(f^{(j)}(\lambda_1)(z-\lambda_1)^j/j!\bigr)_{0 \le j < m}$, whereas summing the columns of $DE$ first ($\mathbf{1}^T DE$) produces the exact coefficients of $g_m(z)$ in the exponential monomial basis $z^k/k!$.

## Production Matrices and Recurrences of $DE = D_f M_{\text{expt}}$ {#sec:hermite-de}

Specializing $f$ in $DE = D_f M_{\text{expt}}(\lambda_1)$ turns analytical differentiation rules into algebraic production matrices $P_{DE} = DE^{-1} U\, DE$ and linear recurrences across the entries of $DE$.{{< cite "deutsch2005,nocentini2018" >}} Remarkably, even though $DE$ itself is seldom a Riordan array, its production matrix remains sparse and structured across the entire classical function catalog.

- **Reciprocal $f(z) = 1/z$.** Since $f^{(n)}(\lambda_1) = (-1)^n n!/\lambda_1^{n+1}$, the entries are $(DE_{\text{inv}})_{n,k} = \frac{(-1)^k n!}{(n-k)!\lambda_1^{k+1}} = (-1)^k (n)_k \lambda_1^{-(k+1)}$. Its production matrix is **bidiagonal**: $1$ along the main diagonal and $-(k+1)/\lambda_1$ on the first superdiagonal $(k, k+1)$, yielding the two-term recurrence $d_{n,0} = 1/\lambda_1$ and $d_{n,k} = d_{n-1,k} - \frac{k}{\lambda_1} d_{n-1,k-1}$ for $k \ge 1$. Moreover, reversing each row's lower-triangular entries (`columns_symmetry`: entry $(n, n-k)$ of $DE_{\text{inv}}$) gives $\frac{n!}{k!}(-1)^{n-k}\lambda_1^{-(n-k+1)}$, which is the **exponential Riordan array** $\mathcal{R}_{\text{exp}}\bigl(\frac{1}{\lambda_1 + t},\, t\bigr)$!
- **Symbolic power $f(z) = z^r$.** Here $f^{(n)}(\lambda_1) = (r)_n \lambda_1^{r-n}$, so $(DE_{\text{pow}})_{n,k} = \frac{(-1)^{n-k}(r)_n}{(n-k)!}\lambda_1^{r-k}$. Its production matrix $P_{DE_{\text{pow}}}$ has $(0,0)$-entry $-r$, subdiagonal column-$0$ entries $-\frac{(r+1)\lambda_1^j}{(j+1)!}$ ($j \ge 1$), main diagonal $1$ for $k \ge 1$, and first superdiagonal $(r - k)/\lambda_1$ at $(k, k+1)$. Notice that setting $r = -1$ kills the factor $(r+1)$ in column $0$ and collapses $P_{DE_{\text{pow}}}$ cleanly to the bidiagonal matrix $P_{DE_{\text{inv}}}$!
- **Square root $f(z) = \sqrt{z}$.** Setting $r = 1/2$ in $DE_{\text{pow}}$ yields $(DE_{\text{sqrt}}\,\mathbf{z}_{\text{expt}})_n = \binom{1/2}{n}\lambda_1^{\frac{1}{2}-n}(z-\lambda_1)^n$. At $\lambda_1 = 1$, the absolute numerators of the binomial coefficients $\binom{1/2}{n}$ ($1, 1, 1, 1, 5, 7, 21, 33, 429, 715, \dots$, from $n \ge 1$ giving $1, 1, 1, 5, 7, 21, 33, 429, \dots$) reproduce OEIS A002596,{{< cite "oeis" >}} and $P_{DE_{\text{sqrt}}}$ has column $0$ equal to $-\frac{1}{2}$ (row $0$) and $-\frac{3\lambda_1^j}{2(j+1)!}$ ($j \ge 1$), main diagonal $1$ ($k \ge 1$), and superdiagonal $(\frac{1}{2} - k)/\lambda_1$.
- **Exponential $f(z) = e^{\alpha z}$.** Since $D_{\exp} = e^{\alpha\lambda_1}\operatorname{diag}(1, \alpha, \alpha^2, \dots)$, multiplying $M_{\text{expt}}$ on the left by $D_{\exp}$ simply conjugates its production matrix by $\operatorname{diag}(\alpha^k)$: $P_{DE_{\exp}} = \alpha\, P_{M_{\text{expt}}}$, with column $0$ equal to $-\alpha\lambda_1^{j+1}/(j+1)!$ and constant superdiagonal $\alpha$.
- **Logarithm $f(z) = \log z$.** Here $(DE_{\log})_{0,0} = \log\lambda_1$ and $(DE_{\log})_{n,k} = \frac{(-1)^{k-1}(n-1)!}{(n-k)!\lambda_1^k}$ for $n \ge 1$. Because $(\log z)' = 1/z$, rows and columns $k \ge 2$ of $P_{DE_{\log}}$ inherit the exact bidiagonal $(1, -k/\lambda_1)$ structure of $P_{DE_{\text{inv}}}$, while columns $0$ and $1$ carry $1/\log\lambda_1$ denominators reflecting the singularity of $DE_{\log}$ at $\lambda_1 = 1$ (where $\log 1 = 0$ annihilates row $0$).
- **Trigonometric functions $f(z) = \sin z, \cos z$.** The $4$-periodic derivative cycle $(\sin, \cos, -\sin, -\cos)$ produces $(DE_{\sin}\mathbf{z}_{\text{expt}})_n = \frac{1}{n!}\sin(\lambda_1 + \frac{n\pi}{2})(z-\lambda_1)^n$ and $(DE_{\cos}\mathbf{z}_{\text{expt}})_n = \frac{1}{n!}\cos(\lambda_1 + \frac{n\pi}{2})(z-\lambda_1)^n$.

## The Complete Catalog of Unipotent Hermite Interpolants at $\lambda_1 = 1$ {#sec:hermite-catalog}

Setting $\lambda_1 = 1$ and reordering the double sum $g_m(z) = \sum_{j=0}^{m-1} \frac{f^{(j)}(1)}{j!} \sum_{k=0}^{j}\binom{j}{k}(-1)^{j-k} z^k$ by powers of $(-z)^k$ yields

$$
g_m(z) = \sum_{k=0}^{m-1} (-z)^k \sum_{j=k}^{m-1} (-1)^j \frac{f^{(j)}(1)}{j!}\binom{j}{k}. \label{eq:hermite-double}
$$

For several foundational functions, the inner sum collapses in closed form via classical binomial identities;{{< cite "graham1994" >}} for others, evaluating $g_m$ on $\mathcal{P}_m$ uncovers unexpected combinatorial families — Eulerian numbers, derangements, and probabilists' Hermite polynomials.

{{< theorem note="Closed-Form Unipotent Hermite Polynomials at $\lambda_1 = 1$" label="thm:hermite-catalog" >}}
For an $m \times m$ unipotent matrix ($\lambda_1 = 1$), the degree-$(m-1)$ Hermite interpolating polynomials $g_m(z)$ take the following explicit forms:

1. **Symbolic power** $f(z) = z^r$:
   $$
   g_m(z) = \sum_{j=0}^{m-1}\binom{r}{j}(z - 1)^j = \sum_{k=0}^{m-1}(-z)^k \sum_{j=k}^{m-1}(-1)^j\binom{r}{j}\binom{j}{k}.
   $$
2. **Reciprocal** $f(z) = 1/z$:
   $$
   g_m(z) = \sum_{j=0}^{m-1}(-1)^j(z - 1)^j = \sum_{k=0}^{m-1}\binom{m}{k+1}(-z)^k. \label{eq:hermite-inv}
   $$
3. **Square root** $f(z) = \sqrt{z}$:
   $$
   g_m(z) = \sum_{j=0}^{m-1}\binom{1/2}{j}(z - 1)^j = 1 - \frac{1}{2}\sum_{k=0}^{m-1}(-z)^k \sum_{j=\max(1,k)}^{m-1}\frac{1}{j\,4^{j-1}}\binom{2j-2}{j-1}\binom{j}{k}.
   $$
4. **Exponential** $f(z) = e^{\alpha z}$:
   $$
   g_m(z) = e^{\alpha}\sum_{j=0}^{m-1}\frac{\alpha^j}{j!}(z - 1)^j = e^{\alpha}\sum_{k=0}^{m-1}\frac{(\alpha z)^k}{k!}\sum_{j=0}^{m-1-k}\frac{(-\alpha)^j}{j!}. \label{eq:hermite-exp}
   $$
5. **Logarithm** $f(z) = \log z$:
   $$
   g_m(z) = \sum_{j=1}^{m-1}\frac{(-1)^{j-1}}{j}(z - 1)^j = -\left(H_{m-1} + \sum_{k=1}^{m-1}\frac{1}{k}\binom{m-1}{k}(-z)^k\right), \label{eq:hermite-log}
   $$
   where $H_{m-1} = \sum_{j=1}^{m-1} \frac{1}{j}$ is the $(m-1)$-th harmonic number.
6. **Sine and cosine**:
   $$
   g_m^{(\sin)}(z) = \sin(1)\sum_{k=0}^{2\lceil m/2\rceil - 2}(-z)^k\sum_{j=\lceil k/2\rceil}^{\lceil m/2\rceil - 1}\frac{(-1)^j}{(2j)!}\binom{2j}{k} + \cos(1)\sum_{k=0}^{2\lfloor m/2\rfloor - 1}(-z)^k\sum_{j=\lfloor k/2\rfloor}^{\lfloor m/2\rfloor - 1}\frac{(-1)^{j+1}}{(2j+1)!}\binom{2j+1}{k},
   $$
   with $g_m^{(\cos)}(z)$ obtained by replacing $(\sin 1, \cos 1)$ with $(\cos 1, -\sin 1)$.
{{< /theorem >}}

{{< proof >}}
Identity (1) follows immediately from {{< eqref "eq:hermite-double" >}} since $f^{(j)}(1)/j! = \binom{r}{j}$. For (2), setting $r = -1$ gives $(-1)^j\binom{-1}{j} = 1$, and the hockey-stick identity $\sum_{j=k}^{m-1}\binom{j}{k} = \binom{m}{k+1}$ collapses the inner sum. For (3), the central binomial identity $\binom{1/2}{j} = \frac{(-1)^{j-1}}{2j\,4^{j-1}}\binom{2j-2}{j-1}$ ($j \ge 1$) converts (1) at $r = 1/2$ into the displayed double sum. For (4), re-indexing $j \mapsto k + j$ in {{< eqref "eq:hermite-double" >}} uses $\frac{1}{(k+j)!}\binom{k+j}{k} = \frac{1}{k!j!}$; notice that at $\alpha = 1$, the inner sum $\sum_{j=0}^{m-1-k}\frac{(-1)^j}{j!} = \frac{!(m-1-k)}{(m-1-k)!}$ is a normalized **derangement** (subfactorial) number — explaining why the $z^{m-2}$ coefficient vanishes identically ($!1 = 0$) and linking directly to the derangement grammar of {{< xref "ch:labelled" "full" >}}! For (5), $f^{(0)}(1) = 0$ and $f^{(j)}(1)/j! = (-1)^{j-1}/j$ for $j \ge 1$; the constant term ($k = 0$) is $-\sum_{j=1}^{m-1}\frac{1}{j} = -H_{m-1}$, while for $k \ge 1$ the absorption identity $\frac{1}{j}\binom{j}{k} = \frac{1}{k}\binom{j-1}{k-1}$ followed by the hockey-stick sum $\sum_{j=k}^{m-1}\binom{j-1}{k-1} = \binom{m-1}{k}$ yields $-\frac{1}{k}\binom{m-1}{k}$. Finally, (6) splits {{< eqref "eq:hermite-double" >}} into even indices $2j$ and odd indices $2j+1$, noting $(-1)^{3j} = (-1)^j$.
{{< /proof >}}

{{< fig src="images/simulation-methods/hermite-conv.svg" label="fig:hermite-conv" alt="Two side-by-side convergence plots around the unipotent eigenvalue lambda equals 1. Left: the natural logarithm ln(z) on (0, 2.3) together with its unipotent Hermite interpolating polynomials g_m(z) for m = 2, 4, 6, 8, osculating tightly at z = 1 and diverging outside the disk |z - 1| < 1. Right: sqrt(z) on (0, 2.3) with its Hermite interpolants g_m(z) for m = 2, 4, 6, 8, showing rapid convergence on [0, 2]." short="Convergence of unipotent Hermite polynomials around lambda = 1" >}}Convergence of the degree-$(m-1)$ unipotent Hermite interpolating polynomials $g_m(z)$ ($m = 2, 4, 6, 8$) around $\lambda_1 = 1$. Left: $f(z) = \log z$ from {{< eqref "eq:hermite-log" >}}. Right: $f(z) = \sqrt{z}$ from {{< xref "thm:hermite-catalog" "full" >}}. Both polynomials agree with $f$ to order $m - 1$ at $z = 1$, yet for a nilpotent perturbation $Z_{1,2} = \mathcal{R}_m - I$ the matrix evaluation $g_m(\mathcal{R}_m)$ is *exact* regardless of the radius of convergence $|z - 1| < 1$. Computed and drawn by the Wolfram kernel.{{< /fig >}}

Three further entries in the catalog deserve special attention because they expose phenomena invisible in purely real, polynomial examples:

1. **The Catalan generating function** $C(z) = \frac{1 - \sqrt{1 - 4z}}{2z}$. Its Maclaurin series $\sum_{n \ge 0} C_n z^n$ diverges outside $|z| \le 1/4$, yet $C(z)$ is holomorphic in a neighborhood of $\lambda_1 = 1$ on the principal branch where $\sqrt{1 - 4(1)} = i\sqrt{3}$. Its Hermite polynomial therefore lives in the quadratic number field $\mathbb{Q}(i\sqrt{3})$ — for instance, $C(1) = \frac{1 - i\sqrt{3}}{2}$ — and evaluating $C(\mathcal{P}_m)$ produces a well-defined complex lower-triangular matrix solving $\mathcal{P}_m C(\mathcal{P}_m)^2 - C(\mathcal{P}_m) + I = 0$.
2. **Möbius transformations and Eulerian numbers.** For $f(z) = \frac{az + b}{cz + d}$ with $c + d \ne 0$, the derivatives at $z = 1$ are $f^{(n)}(1) = (-1)^{n-1} n! c^{n-1} \frac{ad - bc}{(c + d)^{n+1}}$ ($n \ge 1$). Lifting $f$ onto the Pascal matrix $\mathcal{P}_m$ yields $f(\mathcal{P}_m) = (a\mathcal{P}_m + b I)(c\mathcal{P}_m + d I)^{-1}$ with diagonal $\frac{a+b}{c+d}$ and strictly lower-triangular entries

$$
\bigl(f(\mathcal{P}_m)\bigr)_{n,k} = \binom{n}{k}\frac{ad - bc}{(c + d)^{n-k+1}}\sum_{j=0}^{n-k-1}\left\langle n - k \atop j \right\rangle (-c)^j d^{n-k-1-j}, \qquad n > k, \label{eq:hermite-mobius}
$$

where $\left\langle r \atop j \right\rangle$ are the **Eulerian numbers**{{< index "Eulerian numbers" >}} ($1;\; 1, 1;\; 1, 4, 1;\; 1, 11, 11, 1;\; \dots$). Why do Eulerian numbers appear here? Because $\mathcal{P} = \mathcal{R}_{\text{exp}}(e^t, t)$ belongs to the exponential Appell subgroup, so $f(\mathcal{P}) = \mathcal{R}_{\text{exp}}\bigl(\frac{ae^t + b}{ce^t + d},\, t\bigr)$, and the exponential generating function of $\frac{1}{ce^t + d} = \frac{1}{d}\cdot\frac{1}{1 + (c/d)e^t}$ is the classical Frobenius generating function for Eulerian polynomials!
3. **The Gaussian density and Hermite polynomials.** For $f_{\text{normal}}(z) = \frac{1}{\sqrt{2\pi}}e^{-z^2/2}$, the $n$-th derivative is $(-1)^n \operatorname{He}_n(z)\,f_{\text{normal}}(z)$, where $\operatorname{He}_n(z) = 1, z, z^2 - 1, z^3 - 3z, \dots$ are the probabilists' **Hermite polynomials**.{{< index "Hermite polynomials" >}} Evaluating on $\mathcal{P}_m$ and stripping the scalar factor $f_{\text{normal}}(1) = (2\pi e)^{-1/2}$ produces the integer unipotent array $N_{\mathcal{P}} := \sqrt{2\pi e}\, f_{\text{normal}}(\mathcal{P}_m) = e^{-\frac{1}{2}(\mathcal{P}_m^2 - I)}$. Remarkably, its inverse $N_{\mathcal{P}}^{-1} = e^{\frac{1}{2}(\mathcal{P}_m^2 - I)}$ has all positive integer entries ($1, 1, 3, 11, 49, 257, 1539, 10299, \dots$ in column $0$) and belongs to the **exponential Riordan Appell subgroup** $\mathcal{R}_{\text{exp}}\bigl(e^{\frac{1}{2}(e^{2t} - 1)},\, t\bigr)$. Because its $d$-series satisfies $d'(t)/d(t) = e^{2t} = \sum_{j=0}^{\infty} \frac{2^j}{j!} t^j$, the exponential production matrix $P^{\text{exp}}_{N_{\mathcal{P}}^{-1}}$ has superdiagonal $1, 2, 3, \dots$ and **constant subdiagonals $2^j/j!$** for every $j \ge 0$.

## In Wolfram Language {#sec:hermite-wl}

We verify the matricial characterization {{< xref "thm:hermite-matricial" "full" >}}, the production matrices of $M_{\text{expt}}$, $DE_{\text{inv}}$, and $DE_{\text{pow}}$, the closed-form interpolants of {{< xref "thm:hermite-catalog" "full" >}}, the complex Catalan branch, the Möbius–Eulerian formula {{< eqref "eq:hermite-mobius" >}}, and the Gaussian Appell production matrix.

{{< marginnote >}}Constructing the $5 \times 5$ ordinary Riordan matrix $M_{\text{expt}}(\lambda_1) = \mathcal{R}(e^{-\lambda_1 t}, t)$ with symbolic eigenvalue `lam`; we bind it to `mExpt` for reuse in the checks below.{{< /marginnote >}}

```js
const mExpt = await show`Table[If[n >= k, (-lam)^(n - k)/(n - k)!, 0], {n, 0, 4}, {k, 0, 4}]`
```

$$
M_{\text{expt}}(\lambda_1) = \left(
\begin{array}{ccccc}
 1 & 0 & 0 & 0 & 0 \\
 -\text{lam} & 1 & 0 & 0 & 0 \\
 \frac{\text{lam}^2}{2} & -\text{lam} & 1 & 0 & 0 \\
 -\frac{\text{lam}^3}{6} & \frac{\text{lam}^2}{2} & -\text{lam} & 1 & 0 \\
 \frac{\text{lam}^4}{24} & -\frac{\text{lam}^3}{6} & \frac{\text{lam}^2}{2} & -\text{lam} & 1 \\
\end{array}
\right)
$$

{{< marginnote >}}Verifying {{< xref "thm:hermite-matricial" "full" >}} parts (1) and (2): multiplying $M_{\text{expt}}(\lambda_1)$ by the exponential monomial vector $\mathbf{z}_{\text{expt}}$ yields $\Phi_{1,j}(z) = (z - \lambda_1)^{j-1}/(j-1)!$, and $M_{\text{expt}}(\lambda_1)^{-1} = \mathcal{R}(e^{\lambda_1 t}, t)$ has strictly positive entries for $\lambda_1 > 0$.{{< /marginnote >}}

```js
await show`{Factor[${mExpt} . Table[z^k/k!, {k, 0, 4}]], Simplify[Inverse[${mExpt}]]}`
```

$$
\bigl(M_{\text{expt}}(\lambda_1)\mathbf{z}_{\text{expt}},\; M_{\text{expt}}(\lambda_1)^{-1}\bigr) = \left\{\left\{1,-\text{lam}+z,\frac{1}{2} (\text{lam}-z)^2,-\frac{1}{6} (\text{lam}-z)^3,\frac{1}{24} (\text{lam}-z)^4\right\},\left(
\begin{array}{ccccc}
 1 & 0 & 0 & 0 & 0 \\
 \text{lam} & 1 & 0 & 0 & 0 \\
 \frac{\text{lam}^2}{2} & \text{lam} & 1 & 0 & 0 \\
 \frac{\text{lam}^3}{6} & \frac{\text{lam}^2}{2} & \text{lam} & 1 & 0 \\
 \frac{\text{lam}^4}{24} & \frac{\text{lam}^3}{6} & \frac{\text{lam}^2}{2} & \text{lam} & 1 \\
\end{array}
\right)\right\}
$$

{{< marginnote >}}Ordinary production matrix $P_{M_{\text{expt}}}$ ($4 \times 4$): $1$s on the first superdiagonal and $-\lambda_1^{j+1}/(j+1)!$ down column $0$, matching $A(t) = 1$ and $Z(t) = (1 - e^{\lambda_1 t})/t$.{{< /marginnote >}}

```js
await show`Simplify[Inverse[${mExpt}][[1 ;; 4, 1 ;; 4]] . ${mExpt}[[2 ;; 5, 1 ;; 4]]]`
```

$$
P_{M_{\text{expt}}(\lambda_1)} = \left(
\begin{array}{cccc}
 -\text{lam} & 1 & 0 & 0 \\
 -\frac{\text{lam}^2}{2} & 0 & 1 & 0 \\
 -\frac{\text{lam}^3}{6} & 0 & 0 & 1 \\
 -\frac{\text{lam}^4}{24} & 0 & 0 & 0 \\
\end{array}
\right)
$$

{{< marginnote >}}Production matrix of $DE_{\text{inv}} = D_{1/z} M_{\text{expt}}(\lambda_1)$: completely bidiagonal with $1$ on the main diagonal and $-(k+1)/\lambda_1$ on the first superdiagonal.{{< /marginnote >}}

```js
await show`With[{de = DiagonalMatrix[Table[D[1/t, {t, j}] /. t -> lam, {j, 0, 4}]] . ${mExpt}}, Simplify[Inverse[de][[1 ;; 4, 1 ;; 4]] . de[[2 ;; 5, 1 ;; 4]]]]`
```

$$
P_{DE_{\text{inv}}}(\lambda_1) = \left(
\begin{array}{cccc}
 1 & -\frac{1}{\text{lam}} & 0 & 0 \\
 0 & 1 & -\frac{2}{\text{lam}} & 0 \\
 0 & 0 & 1 & -\frac{3}{\text{lam}} \\
 0 & 0 & 0 & 1 \\
\end{array}
\right)
$$

{{< marginnote >}}Production matrix of $DE_{\text{pow}} = D_{z^r} M_{\text{expt}}(\lambda_1)$ for symbolic exponent $r$: notice how setting $r = -1$ annihilates the factor $(r + 1)$ in column $0$ and recovers $P_{DE_{\text{inv}}}$ above.{{< /marginnote >}}

```js
await show`With[{de = DiagonalMatrix[Table[D[t^r, {t, j}] /. t -> lam, {j, 0, 4}]] . ${mExpt}}, Simplify[Inverse[de][[1 ;; 4, 1 ;; 4]] . de[[2 ;; 5, 1 ;; 4]]]]`
```

$$
P_{DE_{\text{pow}}}(\lambda_1, r) = \left(
\begin{array}{cccc}
 -r & \frac{r}{\text{lam}} & 0 & 0 \\
 -\frac{1}{2} \text{lam} (1+r) & 1 & \frac{-1+r}{\text{lam}} & 0 \\
 -\frac{1}{6} \text{lam}^2 (1+r) & 0 & 1 & \frac{-2+r}{\text{lam}} \\
 -\frac{1}{24} \text{lam}^3 (1+r) & 0 & 0 & 1 \\
\end{array}
\right)
$$

{{< marginnote >}}Verifying the closed-form single-sum Hermite polynomials of {{< xref "thm:hermite-catalog" "full" >}} at $m = 6$: both differences for $1/z$ and $\log z$ vanish identically, and the degree-$5$ interpolant for $\sqrt{z}$ exhibits the OEIS A002596 rational coefficients.{{< /marginnote >}}

```js
await show`{Expand[Sum[(-1)^j (z - 1)^j, {j, 0, 5}] - Sum[Binomial[6, k + 1] (-z)^k, {k, 0, 5}]], Expand[Sum[(-1)^(j - 1)/j (z - 1)^j, {j, 1, 5}] + HarmonicNumber[5] + Sum[Binomial[5, k]/k (-z)^k, {k, 1, 5}]], Expand[Sum[Binomial[1/2, j] (z - 1)^j, {j, 0, 5}]]}`
```

$$
\begin{aligned}
\bigl(\Delta_{\text{inv}},\; \Delta_{\log},\; g_6^{(\sqrt{\cdot})}(z)\bigr) = {} & \left\{0,0,\frac{63}{256}+\frac{315 z}{256}-\frac{105 z^2}{128}+\frac{63 z^3}{128} \right.
\\ &\qquad \left. -\frac{45 z^4}{256}+\frac{7 z^5}{256}\right\}
\end{aligned}
$$

{{< marginnote >}}Degree-$3$ unipotent Hermite polynomial of the Catalan generating function $C(z) = (1 - \sqrt{1 - 4z})/(2z)$ around $\lambda_1 = 1$: every coefficient lies in the imaginary quadratic field $\mathbb{Q}(i\sqrt{3})$.{{< /marginnote >}}

```js
await show`Collect[Expand[Normal[Series[(1 - Sqrt[1 - 4 z])/(2 z), {z, 1, 3}]]], z]`
```

$$
g_4^{(C)}(z) = \begin{cases}
 2-\frac{19 i}{9 \sqrt{3}}+\left(-3+\frac{2 i}{3 \sqrt{3}}\right) z+2 z^2+\left(-\frac{1}{2}-\frac{i}{18 \sqrt{3}}\right) z^3 & \Im(z)\leq 0 \\
 2+\frac{19 i}{9 \sqrt{3}}+\left(-3-\frac{2 i}{3 \sqrt{3}}\right) z+2 z^2+\left(-\frac{1}{2}+\frac{i}{18 \sqrt{3}}\right) z^3 & \text{True}
\end{cases}
$$

{{< marginnote >}}Möbius transformation $(a\mathcal{P}_4 + b I)(c\mathcal{P}_4 + d I)^{-1}$ on the $4 \times 4$ Pascal triangle: the numerators in column $0$ factor cleanly into $(ad - bc)$ times the alternating Eulerian polynomials $1$, $d - c$, and $d^2 - 4cd + c^2$.{{< /marginnote >}}

```js
await show`With[{p = Table[Binomial[n, k], {n, 0, 3}, {k, 0, 3}]}, Factor[(a p + b IdentityMatrix[4]) . Inverse[c p + d IdentityMatrix[4]]]]`
```

$$
(a\mathcal{P}_4 + b I)(c\mathcal{P}_4 + d I)^{-1} = \left(
\begin{array}{cccc}
 \frac{a+b}{c+d} & 0 & 0 & 0 \\
 \frac{-b c+a d}{(c+d)^2} & \frac{a+b}{c+d} & 0 & 0 \\
 -\frac{(c-d) (-b c+a d)}{(c+d)^3} & \frac{2 (-b c+a d)}{(c+d)^2} & \frac{a+b}{c+d} & 0 \\
 \frac{(-b c+a d) \left(c^2-4 c d+d^2\right)}{(c+d)^4} & -\frac{3 (c-d) (-b c+a d)}{(c+d)^3} & \frac{3 (-b c+a d)}{(c+d)^2} & \frac{a+b}{c+d} \\
\end{array}
\right)
$$

{{< marginnote >}}Exponential production matrix of the inverse normalized Gaussian array $N_{\mathcal{P}}^{-1} = e^{\frac{1}{2}(\mathcal{P}_6^2 - I)}$: superdiagonal $1, 2, 3, 4$ and constant $j$-th subdiagonals $2^j/j! = 1, 2, 2, \frac{4}{3}, \frac{2}{3}$.{{< /marginnote >}}

```js
await show`With[{p = Table[Binomial[n, k], {n, 0, 5}, {k, 0, 5}]}, With[{nmat = (p . p - IdentityMatrix[6])/2, f = DiagonalMatrix[Range[0, 4]!]}, With[{inv = IdentityMatrix[6] + Sum[MatrixPower[nmat, j]/j!, {j, 1, 5}]}, Simplify[Inverse[f] . Inverse[inv][[1 ;; 5, 1 ;; 5]] . inv[[2 ;; 6, 1 ;; 5]] . f]]]]`
```

$$
P^{\text{exp}}_{N_{\mathcal{P}}^{-1}} = \left(
\begin{array}{ccccc}
 1 & 1 & 0 & 0 & 0 \\
 2 & 1 & 2 & 0 & 0 \\
 2 & 2 & 1 & 3 & 0 \\
 \frac{4}{3} & 2 & 2 & 1 & 4 \\
 \frac{2}{3} & \frac{4}{3} & 2 & 2 & 1 \\
\end{array}
\right)
$$

## Beyond the Notebooks {#sec:hermite-beyond}

**Appell sequences and Sheffer umbral calculus.** The matrix $M_{\text{expt}}(\lambda_1) = \mathcal{R}(e^{-\lambda_1 t}, t)$ is the prototype of an **Appell matrix** in Rota's umbral calculus,{{< cite "barry2016" >}} where $d(t)$ is an arbitrary invertible formal power series and $h(t) = t$. Because any two exponential Appell matrices $\mathcal{R}_{\text{exp}}(d_1(t), t)$ and $\mathcal{R}_{\text{exp}}(d_2(t), t)$ commute and satisfy $\mathcal{R}_{\text{exp}}(d_1, t)\mathcal{R}_{\text{exp}}(d_2, t) = \mathcal{R}_{\text{exp}}(d_1 d_2, t)$, lifting *any* analytic function $f$ onto an Appell matrix $\mathcal{R}_{\text{exp}}(d(t), t)$ stays inside the Appell subgroup via $f(\mathcal{R}_{\text{exp}}(d(t), t)) = \mathcal{R}_{\text{exp}}(f(d(t)), t)$ — a single structural fact that simultaneously explains the Eulerian numerators of $f_{\text{Möbius}}(\mathcal{P})$, the $2^j/j!$ subdiagonals of $N_{\mathcal{P}}^{-1}$, and the Touchard polynomials of $e^{\alpha\mathcal{P}}$ in {{< xref "ch:pascal" "full" >}}.

**Numerical stability of unipotent matrix functions.** Expanding $f(I + E)$ in powers of $E = \mathcal{R}_m - I$ is exact in symbolic arithmetic, yet in floating-point arithmetic the alternating binomial coefficients in {{< eqref "eq:hermite-inv" >}}–{{< eqref "eq:hermite-log" >}} suffer severe cancellation when $\|E\|$ is large. Higham's Schur–Parlett and inverse scaling-and-squaring algorithms{{< cite "higham2008" >}} overcome this by reducing the norm of the departure from identity before applying Padé approximants rather than raw truncated Taylor polynomials.

## Exercises {#sec:hermite-exercises}

{{< thm kind="exercise" label="ex:hermite-sym" >}}
Prove that reversing each lower-triangular row of $DE_{\text{inv}}(\lambda_1)$ — replacing $(DE_{\text{inv}})_{n,k}$ with $(DE_{\text{inv}})_{n, n-k}$ for $0 \le k \le n$ — yields the exponential Riordan array $\mathcal{R}_{\text{exp}}\bigl(\frac{1}{\lambda_1 + t},\, t\bigr)$, and compute its exponential production matrix.
{{< /thm >}}

{{< details summary="Solution" >}}
Since $(DE_{\text{inv}})_{n,k} = (-1)^k \frac{n!}{(n-k)!}\lambda_1^{-(k+1)}$, substituting $k \mapsto n - k$ gives

$$
\widetilde{D}_{n,k} = (-1)^{n-k}\frac{n!}{k!}\lambda_1^{-(n-k+1)} = \frac{n!}{k!}[t^n]\left(\frac{t^k}{\lambda_1 + t}\right),
$$

because $\frac{1}{\lambda_1 + t} = \sum_{j=0}^{\infty}(-1)^j \lambda_1^{-(j+1)} t^j$. Thus $\widetilde{D} = \mathcal{R}_{\text{exp}}\bigl(\frac{1}{\lambda_1 + t}, t\bigr)$. Since $h(t) = t$ and $d'(t)/d(t) = -\frac{1}{\lambda_1 + t} = \sum_{j=0}^{\infty}(-1)^{j+1}\lambda_1^{-(j+1)}t^j$, its exponential production matrix $P^{\text{exp}}_{\widetilde{D}}$ has superdiagonal $1, 2, 3, \dots$ and constant $j$-th subdiagonal $(-1)^{j+1}\lambda_1^{-(j+1)}$.
{{< /details >}}

{{< thm kind="exercise" label="ex:hermite-derange" >}}
Using {{< eqref "eq:hermite-exp" >}} at $\alpha = 1$, prove that for every $m \ge 2$ the coefficient of $z^{m-2}$ in the degree-$(m-1)$ Hermite interpolant $g_m(z)$ of $e^z$ around $\lambda_1 = 1$ is identically zero, and express the coefficient of $z^k$ ($0 \le k \le m - 1$) in terms of the derangement numbers $!r = r!\sum_{j=0}^{r}\frac{(-1)^j}{j!}$.
{{< /thm >}}

{{< details summary="Solution" >}}
In {{< eqref "eq:hermite-exp" >}} with $\alpha = 1$, the coefficient of $z^k$ in $g_m(z)$ is

$$
[z^k]\,g_m(z) = \frac{e}{k!}\sum_{j=0}^{m-1-k}\frac{(-1)^j}{j!} = e\,\frac{!(m - 1 - k)}{k!(m - 1 - k)!} = \frac{e}{(m-1)!}\binom{m-1}{k}\,!(m - 1 - k).
$$

For $k = m - 2$, we have $m - 1 - k = 1$ and $!1 = 1 - 1 = 0$, so $[z^{m-2}]\,g_m(z) = 0$ for every $m \ge 2$.
{{< /details >}}

{{< thm kind="exercise" label="ex:hermite-eulerian" >}}
Verify {{< eqref "eq:hermite-mobius" >}} for $f(z) = \frac{1}{z + 1}$ ($a = 0, b = 1, c = 1, d = 1$) by computing the first five entries of column $0$ of $(\mathcal{P} + I)^{-1}$ and identifying them with the alternating Eulerian polynomial values $A_n(-1)$ (the tangent/Bernoulli numbers).
{{< /thm >}}

{{< details summary="Solution" >}}
With $a = 0, b = 1, c = d = 1$, we have $ad - bc = -1$ and $c + d = 2$, so {{< eqref "eq:hermite-mobius" >}} gives diagonal entry $1/2$ and, for $n \ge 1$,

$$
\bigl((\mathcal{P} + I)^{-1}\bigr)_{n,0} = -\frac{1}{2^{n+1}}\sum_{j=0}^{n-1}\left\langle n \atop j \right\rangle (-1)^j.
$$

For $n = 0, 1, 2, 3, 4$, the Eulerian sums $\sum_j \left\langle n \atop j \right\rangle (-1)^j$ evaluate to $1$ ($n=1$), $1 - 1 = 0$ ($n=2$), $1 - 4 + 1 = -2$ ($n=3$), $1 - 11 + 11 - 1 = 0$ ($n=4$), giving column $0$: $\frac{1}{2}, -\frac{1}{4}, 0, \frac{1}{8}, 0$ — matching the Taylor coefficients of $\frac{1}{e^t + 1} = \frac{1}{2} - \frac{1}{4}t + \frac{1}{48}t^3 - \cdots$ multiplied by $n!$.
{{< /details >}}
