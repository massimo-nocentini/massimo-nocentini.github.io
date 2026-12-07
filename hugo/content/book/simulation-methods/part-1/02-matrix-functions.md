---
title: "Matrix Functions via Hermite Interpolation"
linkTitle: "Matrix Functions"
weight: 20
label: "ch:matfn"
---

{{< newthought "How does a scalar function $f(z)$" />}} — a square root, a logarithm, an exponential, a reciprocal, or an arbitrary power $z^r$ — act on a square matrix $A \in \mathbb{C}^{n \times n}$?{{< cite "brugnano2016,higham2008,horn2013,nocentini2018" >}} A polynomial $p(z) = \sum_{k=0}^{d} c_k z^k$ lifts effortlessly via $p(A) = \sum_{k=0}^{d} c_k A^k$, and the Cayley–Hamilton theorem guarantees that every power $A^k$ ($k \ge n$) reduces to a polynomial in $A$ of degree strictly less than $n$. Consequently, *any* analytic function $f(A)$ must collapse to a polynomial $g_m(A)$ whose values — and, at repeated eigenvalues, whose derivatives — match those of $f$ on the spectrum $\sigma(A)$. This chapter develops that osculatory Hermite interpolation machinery, constructs the canonical component matrices $Z^{[A]}_{i,j}$, and puts them to work on four benchmarks: a tutorial $2 \times 2$ matrix $\mathcal{R}$, symmetric tridiagonal Toeplitz matrices $R_m(\rho)$, the Fibonacci generation matrix $\mathcal{F}$, and a $3 \times 3$ matrix $\mathcal{A}$ with a repeated eigenvalue.

## Spectrum, Component Polynomials, and the Sylvester–Hermite Formula {#sec:matfn-hermite}

Let $A \in \mathbb{C}^{n \times n}$ have distinct eigenvalues $\lambda_1, \dots, \lambda_s \in \mathbb{C}$, and let $m_i \ge 1$ be the multiplicity of $\lambda_i$ in a chosen annihilating polynomial $\psi(z) = \prod_{i=1}^{s} (z - \lambda_i)^{m_i}$ of degree $m = \sum_{i=1}^{s} m_i$ (taking $\psi$ to be the minimal polynomial gives the smallest possible degree $m$; taking the characteristic polynomial gives $m = n$ and works identically without computing Jordan structure in advance). We record this spectral data as

$$
\sigma(A) = \bigl\{(\lambda_1, m_1), (\lambda_2, m_2), \dots, (\lambda_s, m_s)\bigr\}.
$$

A scalar function $f$ is said to be **defined on the spectrum** $\sigma(A)$ if the values $f^{(j-1)}(\lambda_i)$ exist for every $1 \le i \le s$ and $1 \le j \le m_i$. The bridge from $f(z)$ to $f(A)$ is built from an osculatory polynomial basis that isolates one eigenvalue and one derivative order at a time.{{< index "component polynomials" >}}{{< index "component matrices" >}}

{{< definition note="Component Polynomials and Component Matrices" label="def:matfn-comp" >}}
Given spectral data $\sigma(A) = \{(\lambda_i, m_i)\}_{i=1}^{s}$ with $m = \sum_{i=1}^{s} m_i$, the **component polynomial** $\Phi_{i,j}(z) \in \Pi_{m-1}$ ($1 \le i \le s$, $1 \le j \le m_i$) is the unique polynomial of degree at most $m - 1$ satisfying the $m$ osculatory Hermite conditions

$$
\partial^{(r-1)} \Phi_{i,j}(\lambda_\ell) = \delta_{\ell, i}\, \delta_{r, j} \qquad (1 \le \ell \le s,\; 1 \le r \le m_\ell), \label{eq:matfn-osculatory}
$$

where $\partial^{(0)} = I$ and $\delta$ is the Kronecker delta. Evaluating $\Phi_{i,j}$ at $A$ defines the **component matrix**

$$
Z^{[A]}_{i,j} := \Phi_{i,j}(A) \in \mathbb{C}^{n \times n}. \label{eq:matfn-zij}
$$
{{< /definition >}}

Because the Hermite interpolation map from $\Pi_{m-1}$ to $\mathbb{C}^m$ sending $p \mapsto \bigl(p^{(r-1)}(\lambda_\ell)\bigr)$ is a linear bijection (its kernel consists of polynomials divisible by $\psi(z)$ of degree $m$, hence $\{0\}$), the $m$ component polynomials $\Phi_{i,j}(z)$ exist uniquely and form a basis of $\Pi_{m-1}$.

{{< theorem note="Sylvester–Hermite Matrix Function Formula" label="thm:matfn-sylvester" >}}
Let $f$ be defined on $\sigma(A) = \{(\lambda_i, m_i)\}_{i=1}^{s}$ with $m = \sum_{i=1}^{s} m_i$. The unique Hermite interpolating polynomial{{< index "Hermite interpolating polynomial" >}} $g_m(z) = f_m(z) \in \Pi_{m-1}$ matching $f^{(j-1)}(\lambda_i)$ for all $1 \le i \le s$ and $1 \le j \le m_i$ is

$$
g_m(z) = \sum_{i=1}^{s} \sum_{j=1}^{m_i} f^{(j-1)}(\lambda_i)\, \Phi_{i,j}(z), \label{eq:matfn-gm}
$$

and the matrix function $f(A)$ is defined by

$$
f(A) := g_m(A) = \sum_{i=1}^{s} \sum_{j=1}^{m_i} f^{(j-1)}(\lambda_i)\, Z^{[A]}_{i,j}. \label{eq:matfn-sylvester}
$$
{{< /theorem >}}

{{< proof >}}
By linearity of differentiation and {{< eqref "eq:matfn-osculatory" >}},

$$
\partial^{(r-1)} g_m(\lambda_\ell) = \sum_{i=1}^{s} \sum_{j=1}^{m_i} f^{(j-1)}(\lambda_i)\, \delta_{\ell, i}\, \delta_{r, j} = f^{(r-1)}(\lambda_\ell)
$$

for every $1 \le \ell \le s$ and $1 \le r \le m_\ell$, proving that {{< eqref "eq:matfn-gm" >}} is the unique degree-$(m-1)$ Hermite interpolant. If any other polynomial $p(z)$ agrees with $f$ on $\sigma(A)$, then $p(z) - g_m(z)$ vanishes to order at least $m_i$ at each $\lambda_i$, so $\psi(z)$ divides $p(z) - g_m(z)$ and hence $p(A) = g_m(A)$ because $\psi(A) = 0$. Evaluating {{< eqref "eq:matfn-gm" >}} at $A$ yields {{< eqref "eq:matfn-sylvester" >}}.
{{< /proof >}}

Notice the decisive structural separation in {{< eqref "eq:matfn-sylvester" >}}: the component matrices $Z^{[A]}_{i,j}$ depend *only* on $A$ (never on $f$), while $f$ enters solely through the scalar numbers $f^{(j-1)}(\lambda_i)$. Once $Z^{[A]}_{i,j}$ are computed, lifting an entire catalog of analytic functions to $A$ reduces to taking linear combinations. Moreover, the component matrices obey a tight algebra.

{{< proposition note="Algebraic Properties of Component Matrices" label="prop:matfn-comp-props" >}}
For any $A \in \mathbb{C}^{n \times n}$ with component matrices $Z^{[A]}_{i,j} = \Phi_{i,j}(A)$, the following identities hold:

1. **Resolution of the identity:**{{< index "resolution of the identity" >}} $\sum_{i=1}^{s} Z^{[A]}_{i,1} = I_n$.
2. **Commutativity:** $A\, Z^{[A]}_{i,j} = Z^{[A]}_{i,j}\, A$ for all $i, j$.
3. **Orthogonal idempotence:** $Z^{[A]}_{i,1}\, Z^{[A]}_{\ell,1} = \delta_{i,\ell}\, Z^{[A]}_{i,1}$; in particular each $Z^{[A]}_{i,1}$ is a spectral projector, $(Z^{[A]}_{i,1})^2 = Z^{[A]}_{i,1}$.
4. **Nilpotent ladder:** $(A - \lambda_i I_n)\, Z^{[A]}_{i,j} = j\, Z^{[A]}_{i, j+1}$ for $1 \le j < m_i$, and $(A - \lambda_i I_n)\, Z^{[A]}_{i, m_i} = 0$.
{{< /proposition >}}

{{< proof >}}
For (1), take $f(z) \equiv 1$: then $f(\lambda_i) = 1$ and $f^{(j-1)}(\lambda_i) = 0$ for all $j \ge 2$, so {{< eqref "eq:matfn-sylvester" >}} gives $I_n = \sum_{i=1}^{s} Z^{[A]}_{i,1}$. Property (2) is immediate because $Z^{[A]}_{i,j} = \Phi_{i,j}(A)$ is a polynomial in $A$. For (3), the product $\Phi_{i,1}(z)\Phi_{\ell,1}(z)$ has derivative of order $r - 1$ at $\lambda_q$ given by Leibniz's rule:

$$
\partial^{(r-1)}\bigl(\Phi_{i,1}\Phi_{\ell,1}\bigr)(\lambda_q) = \sum_{k=0}^{r-1} \binom{r-1}{k} \bigl(\delta_{q,i}\delta_{k+1,1}\bigr)\bigl(\delta_{q,\ell}\delta_{r-k,1}\bigr) = \delta_{i,\ell}\,\delta_{q,i}\,\delta_{r,1},
$$

which matches $\delta_{i,\ell}\Phi_{i,1}(z)$ on $\sigma(A)$; hence $\Phi_{i,1}(z)\Phi_{\ell,1}(z) \equiv \delta_{i,\ell}\Phi_{i,1}(z) \pmod{\psi(z)}$, yielding $Z^{[A]}_{i,1} Z^{[A]}_{\ell,1} = \delta_{i,\ell} Z^{[A]}_{i,1}$. Finally, for (4), Leibniz's rule on $(z - \lambda_i)\Phi_{i,j}(z)$ gives

$$
\partial^{(r-1)}\bigl[(z - \lambda_i)\Phi_{i,j}(z)\bigr]\Big|_{z=\lambda_\ell} = (\lambda_\ell - \lambda_i)\delta_{\ell,i}\delta_{r,j} + (r - 1)\delta_{\ell,i}\delta_{r-1,j} = j\,\delta_{\ell,i}\delta_{r,j+1},
$$

which equals $j\,\partial^{(r-1)}\Phi_{i,j+1}(\lambda_\ell)$ for $j < m_i$ and vanishes identically on $\sigma(A)$ when $j = m_i$. Passing modulo $\psi(z)$ and evaluating at $A$ yields (4).
{{< /proof >}}

## Complete Tutorial on the $2 \times 2$ Matrix $\mathcal{R}$ {#sec:matfn-tutorial}

To see every piece of {{< xref "thm:matfn-sylvester" "full" >}} in motion, consider the symmetric $2 \times 2$ tutorial matrix{{< cite "brugnano2016,nocentini2018" >}}

$$
\mathcal{R} = \begin{pmatrix} 3 & 1 \\ 1 & 3 \end{pmatrix}. \label{eq:matfn-R}
$$

Its characteristic polynomial is $(z - 3)^2 - 1 = (z - 4)(z - 2)$, giving two simple eigenvalues $\sigma(\mathcal{R}) = \{(4, 1), (2, 1)\}$ ($\lambda_1 = 4, \lambda_2 = 2, m_1 = m_2 = 1$). For any $2 \times 2$ matrix with distinct eigenvalues $\lambda_1 \ne \lambda_2$, the degree-$1$ component polynomials are the classical Lagrange basis polynomials

$$
\Phi_{1,1}(z) = \frac{z - \lambda_2}{\lambda_1 - \lambda_2}, \qquad \Phi_{2,1}(z) = \frac{\lambda_1 - z}{\lambda_1 - \lambda_2}. \label{eq:matfn-phi2}
$$

Evaluating {{< eqref "eq:matfn-phi2" >}} at $\mathcal{R}$ produces the symbolic and numerical component matrices

$$
Z^{[\mathcal{R}]}_{1,1} = \frac{1}{\lambda_1 - \lambda_2}\begin{pmatrix} 3 - \lambda_2 & 1 \\ 1 & 3 - \lambda_2 \end{pmatrix} = \frac{1}{2}\begin{pmatrix} 1 & 1 \\ 1 & 1 \end{pmatrix}, \qquad
Z^{[\mathcal{R}]}_{2,1} = \frac{1}{\lambda_1 - \lambda_2}\begin{pmatrix} \lambda_1 - 3 & -1 \\ -1 & \lambda_1 - 3 \end{pmatrix} = \frac{1}{2}\begin{pmatrix} 1 & -1 \\ -1 & 1 \end{pmatrix}, \label{eq:matfn-ZR}
$$

which visibly satisfy $Z^{[\mathcal{R}]}_{1,1} + Z^{[\mathcal{R}]}_{2,1} = I_2$, $(Z^{[\mathcal{R}]}_{1,1})^2 = Z^{[\mathcal{R}]}_{1,1}$, $(Z^{[\mathcal{R}]}_{2,1})^2 = Z^{[\mathcal{R}]}_{2,1}$, and $Z^{[\mathcal{R}]}_{1,1} Z^{[\mathcal{R}]}_{2,1} = 0$.

For any scalar function $h(z)$ defined at $2$ and $4$, the degree-$1$ Hermite interpolant is

$$
g_2(z) = \frac{h(4) - h(2)}{2}\, z + 2h(2) - h(4),
$$

and evaluating at $\mathcal{R}$ collapses every matrix function $h(\mathcal{R})$ into one master formula:

$$
h(\mathcal{R}) = h(4)\, Z^{[\mathcal{R}]}_{1,1} + h(2)\, Z^{[\mathcal{R}]}_{2,1} = \frac{1}{2}\begin{pmatrix} h(4) + h(2) & h(4) - h(2) \\ h(4) - h(2) & h(4) + h(2) \end{pmatrix}. \label{eq:matfn-hR}
$$

Instantiating {{< eqref "eq:matfn-hR" >}} across the standard function catalog yields exact closed forms in one line each:

- **Constant and identity.** $h(z) = r$ gives $g_2(z) = r$ and $r I_2$; $h(z) = z$ gives $\lambda_1 Z^{[\mathcal{R}]}_{1,1} + \lambda_2 Z^{[\mathcal{R}]}_{2,1} = \mathcal{R}$.
- **Principal square root.** $h(z) = \sqrt{z}$ yields $g_2(z) = \bigl(1 - \frac{\sqrt{2}}{2}\bigr)z + 2\sqrt{2} - 2$ and

$$
\sqrt{\mathcal{R}} = \begin{pmatrix} 1 + \frac{\sqrt{2}}{2} & 1 - \frac{\sqrt{2}}{2} \\ 1 - \frac{\sqrt{2}}{2} & 1 + \frac{\sqrt{2}}{2} \end{pmatrix}, \qquad \bigl(\sqrt{\mathcal{R}}\bigr)^2 = \mathcal{R}.
$$

- **Arbitrary power.** $h(z) = z^r$ yields $g_2(z) = \frac{4^r - 2^r}{2} z + 2^{r+1} - 4^r$ and

$$
\mathcal{R}^r = \frac{1}{2}\begin{pmatrix} 4^r + 2^r & 4^r - 2^r \\ 4^r - 2^r & 4^r + 2^r \end{pmatrix}.
$$

- **Base-$2$ logarithm.** Because both eigenvalues are powers of $2$, $h(z) = \log_2 z$ evaluates to $\log_2 4 = 2$ and $\log_2 2 = 1$, producing the exact rational matrix

$$
\log_2 \mathcal{R} = \begin{pmatrix} \frac{3}{2} & \frac{1}{2} \\ \frac{1}{2} & \frac{3}{2} \end{pmatrix}.
$$

- **Matrix inverse.** $h(z) = 1/z$ gives the symbolic form $\frac{1}{\lambda_1\lambda_2}\begin{pmatrix}\lambda_1+\lambda_2-3 & -1 \\ -1 & \lambda_1+\lambda_2-3\end{pmatrix}$ and numerically

$$
\mathcal{R}^{-1} = \begin{pmatrix} \frac{3}{8} & -\frac{1}{8} \\ -\frac{1}{8} & \frac{3}{8} \end{pmatrix}.
$$

- **Matrix exponential.** $h(z) = e^z$ yields $g_2(z) = \frac{e^4 - e^2}{2} z + 2e^2 - e^4$ and

$$
e^{\mathcal{R}} = \frac{e^2}{2}\begin{pmatrix} e^2 + 1 & e^2 - 1 \\ e^2 - 1 & e^2 + 1 \end{pmatrix}.
$$

- **Finite geometric sum.** For $h(z) = \frac{1 - z^{r+1}}{1 - z} = \sum_{k=0}^{r} z^k$, substituting $h(4) = \frac{4^{r+1} - 1}{3}$ and $h(2) = 2^{r+1} - 1$ into {{< eqref "eq:matfn-hR" >}} gives

$$
(I_2 - \mathcal{R}^{r+1})(I_2 - \mathcal{R})^{-1} = \begin{pmatrix} \frac{1}{6} 4^{r+1} + \frac{1}{2} 2^{r+1} - \frac{2}{3} & \frac{1}{6} 4^{r+1} - \frac{1}{2} 2^{r+1} + \frac{1}{3} \\ \frac{1}{6} 4^{r+1} - \frac{1}{2} 2^{r+1} + \frac{1}{3} & \frac{1}{6} 4^{r+1} + \frac{1}{2} 2^{r+1} - \frac{2}{3} \end{pmatrix},
$$

which at $r = 4$ collapses immediately to $I_2 + \mathcal{R} + \mathcal{R}^2 + \mathcal{R}^3 + \mathcal{R}^4 = \begin{pmatrix} 186 & 155 \\ 155 & 186 \end{pmatrix}$.

## Symmetric Tridiagonal Matrices $R_m(\rho)$ and the Fibonacci Generator $\mathcal{F}$ {#sec:matfn-tridiag-fib}

Two parameterized and combinatorial matrices demonstrate how symbolic Hermite interpolation remains effortless even when eigenvalues carry parameters or irrational radicals.

### Symmetric Tridiagonal Toeplitz Matrices $R_m(\rho)$

Let $R_m(\rho)$ be the $m \times m$ symmetric tridiagonal Toeplitz matrix{{< index "tridiagonal Toeplitz matrix" >}} with $1$ on the main diagonal and a symbolic parameter $\rho$ on the first super- and subdiagonals:

$$
R_2(\rho) = \begin{pmatrix} 1 & \rho \\ \rho & 1 \end{pmatrix}, \qquad
R_3(\rho) = \begin{pmatrix} 1 & \rho & 0 \\ \rho & 1 & \rho \\ 0 & \rho & 1 \end{pmatrix}.
$$

For $m = 2$, the spectrum is $\sigma(R_2(\rho)) = \{(1 + \rho, 1), (1 - \rho, 1)\}$, so for $\rho \ne 0$ the component polynomials {{< eqref "eq:matfn-phi2" >}} simplify to

$$
\Phi_{1,1}(z) = \frac{z + \rho - 1}{2\rho}, \qquad \Phi_{2,1}(z) = \frac{-z + \rho + 1}{2\rho},
$$

producing the exact same projectors $Z^{[R_2(\rho)]}_{1,1} = \frac{1}{2}\begin{pmatrix}1 & 1 \\ 1 & 1\end{pmatrix}$ and $Z^{[R_2(\rho)]}_{2,1} = \frac{1}{2}\begin{pmatrix}1 & -1 \\ -1 & 1\end{pmatrix}$ as $\mathcal{R} = 3 R_2(1/3)$. Hence for any analytic $f$,

$$
f\bigl(R_2(\rho)\bigr) = \frac{1}{2}\begin{pmatrix} f(1 + \rho) + f(1 - \rho) & f(1 + \rho) - f(1 - \rho) \\ f(1 + \rho) - f(1 - \rho) & f(1 + \rho) + f(1 - \rho) \end{pmatrix}, \qquad
R_2(\rho)^{-1} = \frac{1}{1 - \rho^2}\begin{pmatrix} 1 & -\rho \\ -\rho & 1 \end{pmatrix} \quad (\rho \ne \pm 1).
$$

For $m = 3$, the characteristic polynomial $(z - 1)\bigl[(z - 1)^2 - 2\rho^2\bigr]$ yields three distinct eigenvalues $\sigma(R_3(\rho)) = \{(1 + \sqrt{2}\rho, 1), (1, 1), (1 - \sqrt{2}\rho, 1)\}$ for $\rho \ne 0$. Applying {{< xref "thm:matfn-sylvester" "full" >}} to $f(z) = 1/z$ cancels every $\sqrt{2}$ radical automatically and produces the exact symbolic inverse ($\rho \ne \pm 1/\sqrt{2}$):

$$
R_3(\rho)^{-1} = \frac{1}{2\rho^2 - 1}\begin{pmatrix} \rho^2 - 1 & \rho & -\rho^2 \\ \rho & -1 & \rho \\ -\rho^2 & \rho & \rho^2 - 1 \end{pmatrix}. \label{eq:matfn-R3inv}
$$

### The Fibonacci Generation Matrix $\mathcal{F}$

The $2 \times 2$ **Fibonacci generation matrix**{{< index "Fibonacci generation matrix" >}}

$$
\mathcal{F} = \begin{pmatrix} 1 & 1 \\ 1 & 0 \end{pmatrix} \label{eq:matfn-F}
$$

encodes the recurrence $F_{r+1} = F_r + F_{r-1}$ ($F_0 = 0, F_1 = 1$) as matrix multiplication: $\mathcal{F}\binom{F_r}{F_{r-1}} = \binom{F_{r+1}}{F_r}$. Its characteristic polynomial $z^2 - z - 1$ has distinct roots

$$
\lambda_1 = \frac{1 - \sqrt{5}}{2} = \bar{\varphi}, \qquad \lambda_2 = \frac{1 + \sqrt{5}}{2} = \varphi,
$$

satisfying $\lambda_1 + \lambda_2 = 1$, $\lambda_1 \lambda_2 = -1$, and $\lambda_1 - \lambda_2 = -\sqrt{5}$. Substituting $\mathcal{F}$ into {{< eqref "eq:matfn-phi2" >}} gives the symbolic component matrices

$$
Z^{[\mathcal{F}]}_{1,1} = \frac{1}{\lambda_1 - \lambda_2}\begin{pmatrix} 1 - \lambda_2 & 1 \\ 1 & -\lambda_2 \end{pmatrix}, \qquad
Z^{[\mathcal{F}]}_{2,1} = \frac{1}{\lambda_1 - \lambda_2}\begin{pmatrix} \lambda_1 - 1 & -1 \\ -1 & \lambda_1 \end{pmatrix}. \label{eq:matfn-ZF}
$$

{{< theorem note="Binet Matrix Formula for the Fibonacci Generator" label="thm:matfn-fib" >}}
For every integer $r \ge 0$, the $r$-th power of the Fibonacci generation matrix $\mathcal{F}$ is

$$
\mathcal{F}^r = \frac{1}{\sqrt{5}}\begin{pmatrix} \varphi^{r+1} - \bar{\varphi}^{r+1} & \varphi^r - \bar{\varphi}^r \\ \varphi^r - \bar{\varphi}^r & \varphi^{r-1} - \bar{\varphi}^{r-1} \end{pmatrix} = \begin{pmatrix} F_{r+1} & F_r \\ F_r & F_{r-1} \end{pmatrix}. \label{eq:matfn-binet}
$$
{{< /theorem >}}

{{< proof >}}
Using $\lambda_1 + \lambda_2 = 1$ and $\lambda_1 \lambda_2 = -1$, we have $1 - \lambda_2 = \lambda_1$, $\lambda_1 - 1 = -\lambda_2$, $-\lambda_2 = \lambda_1^{-1}$, and $\lambda_1 = -\lambda_2^{-1}$. Together with $\lambda_1 - \lambda_2 = -\sqrt{5}$, the component matrices {{< eqref "eq:matfn-ZF" >}} simplify to

$$
Z^{[\mathcal{F}]}_{1,1} = -\frac{1}{\sqrt{5}}\begin{pmatrix} \bar{\varphi} & 1 \\ 1 & \bar{\varphi}^{-1} \end{pmatrix}, \qquad
Z^{[\mathcal{F}]}_{2,1} = \frac{1}{\sqrt{5}}\begin{pmatrix} \varphi & 1 \\ 1 & \varphi^{-1} \end{pmatrix}.
$$

Applying {{< xref "thm:matfn-sylvester" "full" >}} to $f(z) = z^r$ yields $\mathcal{F}^r = \bar{\varphi}^r Z^{[\mathcal{F}]}_{1,1} + \varphi^r Z^{[\mathcal{F}]}_{2,1}$, which expands directly to the middle matrix of {{< eqref "eq:matfn-binet" >}}. Since $\mathcal{F}^0 = I_2$ and $\mathcal{F}\binom{F_r}{F_{r-1}} = \binom{F_{r+1}}{F_r}$, induction identifies the entries as $\begin{pmatrix}F_{r+1} & F_r \\ F_r & F_{r-1}\end{pmatrix}$, recovering Binet's formula $F_r = (\varphi^r - \bar{\varphi}^r)/\sqrt{5}$ simultaneously in all four entries.
{{< /proof >}}

At $r = 8$, {{< eqref "eq:matfn-binet" >}} simplifies all $\sqrt{5}$ powers to the exact integer matrix $\mathcal{F}^8 = \begin{pmatrix} 34 & 21 \\ 21 & 13 \end{pmatrix} = \begin{pmatrix} F_9 & F_8 \\ F_8 & F_7 \end{pmatrix}$.

## Eigenvalues with Multiplicity Greater than One {#sec:matfn-mult}

When an eigenvalue carries multiplicity $m_i > 1$, ordinary Lagrange interpolation lacks enough distinct nodes; the osculatory conditions {{< eqref "eq:matfn-osculatory" >}} supply the missing equations by enforcing tangency (matching derivatives) at the repeated eigenvalue. Consider the $3 \times 3$ matrix{{< cite "nocentini2018" >}}

$$
\mathcal{A} = \begin{pmatrix} 1 & 0 & 0 \\ 1 & 1 & -1 \\ -2 & 0 & 3 \end{pmatrix}. \label{eq:matfn-A}
$$

Expanding along the second column immediately yields the characteristic polynomial $(1 - z)(1 - z)(3 - z) = -(z - 3)(z - 1)^2$, so $\sigma(\mathcal{A}) = \{(3, 1), (1, 2)\}$ with $\lambda_1 = 3$ ($m_1 = 1$) and $\lambda_2 = 1$ ($m_2 = 2$). Because $m = 1 + 2 = 3$, each component polynomial has the quadratic form $\Phi_{i,j}(z) = \phi_{i,j,0} z^2 + \phi_{i,j,1} z + \phi_{i,j,2}$ determined by the $3 \times 3$ osculatory system $\bigl(\Phi(\lambda_1),\, \Phi(\lambda_2),\, \Phi'(\lambda_2)\bigr) = \mathbf{e}_k$. Solving symbolically in $(\lambda_1, \lambda_2)$ gives

$$
\begin{aligned}
\Phi_{1,1}(z) &= \frac{(z - \lambda_2)^2}{(\lambda_1 - \lambda_2)^2}, \\
\Phi_{2,1}(z) &= \frac{-z^2 + 2\lambda_2 z + \lambda_1(\lambda_1 - 2\lambda_2)}{(\lambda_1 - \lambda_2)^2} = 1 - \Phi_{1,1}(z), \\
\Phi_{2,2}(z) &= \frac{-(z - \lambda_1)(z - \lambda_2)}{\lambda_1 - \lambda_2}.
\end{aligned}
\label{eq:matfn-phiA}
$$

Evaluating {{< eqref "eq:matfn-phiA" >}} at $\mathcal{A}$ with $\lambda_1 = 3$ and $\lambda_2 = 1$ produces the three component matrices

$$
Z^{[\mathcal{A}]}_{1,1} = \frac{1}{4}(\mathcal{A} - I_3)^2 = \begin{pmatrix} 0 & 0 & 0 \\ \frac{1}{2} & 0 & -\frac{1}{2} \\ -1 & 0 & 1 \end{pmatrix}, \qquad
Z^{[\mathcal{A}]}_{2,1} = I_3 - Z^{[\mathcal{A}]}_{1,1} = \begin{pmatrix} 1 & 0 & 0 \\ -\frac{1}{2} & 1 & \frac{1}{2} \\ 1 & 0 & 0 \end{pmatrix}, \qquad
Z^{[\mathcal{A}]}_{2,2} = -\frac{1}{2}(\mathcal{A} - 3I_3)(\mathcal{A} - I_3) = 0. \label{eq:matfn-ZA}
$$

Two phenomena stand out in {{< eqref "eq:matfn-ZA" >}}. First, the resolution of the identity $Z^{[\mathcal{A}]}_{1,1} + Z^{[\mathcal{A}]}_{2,1} = I_3$ holds identically — even symbolically in $(\lambda_1, \lambda_2)$ before substituting $\lambda_1 = 3, \lambda_2 = 1$. Second, the nilpotent component $Z^{[\mathcal{A}]}_{2,2}$ vanishes identically because $\operatorname{rank}(\mathcal{A} - I_3) = 1$, meaning $\lambda_2 = 1$ has geometric multiplicity $2$ and the minimal polynomial of $\mathcal{A}$ is only $(z - 3)(z - 1)$ (derogatory case). Even without knowing this in advance, using the characteristic-polynomial multiplicities $(1, 2)$ in {{< xref "thm:matfn-sylvester" "full" >}} automatically remains exact: the derivative term $f'(\lambda_2) Z^{[\mathcal{A}]}_{2,2}$ simply drops out when $A$ is diagonalizable, and turns on automatically when $A$ has a genuine $2 \times 2$ Jordan block (Exercise {{< xref "ex:matfn-defective" >}}).

For the reciprocal function $f(z) = 1/z$, the spectral values are $f(3) = \frac{1}{3}$, $f(1) = 1$, and $f'(1) = -1$. Substituting into {{< eqref "eq:matfn-gm" >}} yields the osculatory Hermite parabola

$$
f_3(z) = \frac{1}{3}\frac{(z - 1)^2}{4} + 1 \cdot \frac{-z^2 + 2z + 3}{4} + (-1)\frac{-(z - 3)(z - 1)}{2} = \frac{1}{3}z^2 - \frac{5}{3}z + \frac{7}{3}, \label{eq:matfn-f3}
$$

which passes through $(3, \frac{1}{3})$ and $(1, 1)$ while matching the tangent slope $-1$ of $1/z$ at $z = 1$. Evaluating $f_3(\mathcal{A})$ recovers the exact inverse without Gaussian elimination:

$$
\mathcal{A}^{-1} = f_3(\mathcal{A}) = \frac{1}{3}\mathcal{A}^2 - \frac{5}{3}\mathcal{A} + \frac{7}{3}I_3 = \begin{pmatrix} 1 & 0 & 0 \\ -\frac{1}{3} & 1 & \frac{1}{3} \\ \frac{2}{3} & 0 & \frac{1}{3} \end{pmatrix}.
$$

{{< fig src="images/simulation-methods/matfn-hermite.svg" label="fig:matfn-hermite" alt="Two side-by-side interpolation plots. Left: the curve y = sqrt(z) on [0.5, 5] and the secant Lagrange line g_2(z) = (1 - sqrt(2)/2) z + 2 sqrt(2) - 2 interpolating it at the simple eigenvalues lambda_2 = 2 and lambda_1 = 4 of R. Right: the hyperbola y = 1/z on [0.4, 4] and the osculatory Hermite parabola f_3(z) = (1/3) z^2 - (5/3) z + 7/3 passing through (3, 1/3) and kissing 1/z tangentially with slope -1 at the double eigenvalue lambda_2 = 1 of A." short="Lagrange interpolation of square root and osculatory Hermite interpolation of reciprocal" >}}Scalar interpolation behind matrix functions. Left: for $\mathcal{R}$ with simple spectrum $\sigma(\mathcal{R}) = \{2, 4\}$, the linear interpolant $g_2(z) = (1 - \frac{\sqrt{2}}{2})z + 2\sqrt{2} - 2$ pins $\sqrt{z}$ at the two eigenvalues, yielding $\sqrt{\mathcal{R}} = g_2(\mathcal{R})$. Right: for $\mathcal{A}$ with spectrum $\sigma(\mathcal{A}) = \{(3, 1), (1, 2)\}$, the osculatory Hermite parabola $f_3(z) = \frac{1}{3}z^2 - \frac{5}{3}z + \frac{7}{3}$ matches $1/z$ at $\lambda_1 = 3$ and matches both value and first derivative (tangent slope $-1$) at the double eigenvalue $\lambda_2 = 1$, yielding $\mathcal{A}^{-1} = f_3(\mathcal{A})$. Computed and drawn by the Wolfram kernel.{{< /fig >}}

## In Wolfram Language {#sec:matfn-wl}

We verify the component matrices and function catalog of $\mathcal{R}$, the symbolic tridiagonal inverse $R_3(\rho)^{-1}$, the Fibonacci Binet power $\mathcal{F}^r$, and the osculatory Hermite inverse of $\mathcal{A}$.

{{< marginnote >}}Constructing the component matrices $Z^{[\mathcal{R}]}_{1,1} = \frac{1}{2}(\mathcal{R} - 2I_2)$ and $Z^{[\mathcal{R}]}_{2,1} = \frac{1}{2}(4I_2 - \mathcal{R})$ for $\mathcal{R} = \begin{pmatrix}3 & 1 \\ 1 & 3\end{pmatrix}$.{{< /marginnote >}}

```js
const compR = await show`With[{mat = {{3, 1}, {1, 3}}, id = IdentityMatrix[2]}, {(mat - 2 id)/2, (4 id - mat)/2}]`
```

$$
\left\{Z^{[\mathcal{R}]}_{1,1},\; Z^{[\mathcal{R}]}_{2,1}\right\} = \left\{\left(
\begin{array}{cc}
 \frac{1}{2} & \frac{1}{2} \\
 \frac{1}{2} & \frac{1}{2} \\
\end{array}
\right),\left(
\begin{array}{cc}
 \frac{1}{2} & -\frac{1}{2} \\
 -\frac{1}{2} & \frac{1}{2} \\
\end{array}
\right)\right\}
$$

{{< marginnote >}}Checking {{< xref "prop:matfn-comp-props" "full" >}} on $\mathcal{R}$: resolution of identity, idempotence, orthogonality, and commutativity with $\mathcal{R}$.{{< /marginnote >}}

```js
await show`With[{z1 = ${compR}[[1]], z2 = ${compR}[[2]], mat = {{3, 1}, {1, 3}}}, {z1 + z2 == IdentityMatrix[2], z1 . z1 == z1, z1 . z2 == ConstantArray[0, {2, 2}], mat . z1 == z1 . mat}]`
```

$$
\text{projector checks on }\mathcal{R} = \{\text{True},\text{True},\text{True},\text{True}\}
$$

{{< marginnote >}}Evaluating $\sqrt{\mathcal{R}}$ and $\log_2 \mathcal{R}$ via {{< eqref "eq:matfn-hR" >}} and confirming $(\sqrt{\mathcal{R}})^2 = \mathcal{R}$.{{< /marginnote >}}

```js
await show`With[{z1 = ${compR}[[1]], z2 = ${compR}[[2]]}, With[{sr = Simplify[Sqrt[4] z1 + Sqrt[2] z2]}, {sr, Simplify[sr . sr] == {{3, 1}, {1, 3}}, Simplify[Log[2, 4] z1 + Log[2, 2] z2]}]]`
```

$$
\left\{\sqrt{\mathcal{R}},\; (\sqrt{\mathcal{R}})^2 = \mathcal{R},\; \log_2 \mathcal{R}\right\} = \left\{\left(
\begin{array}{cc}
 1+\frac{1}{\sqrt{2}} & 1-\frac{1}{\sqrt{2}} \\
 1-\frac{1}{\sqrt{2}} & 1+\frac{1}{\sqrt{2}} \\
\end{array}
\right),\text{True},\left(
\begin{array}{cc}
 \frac{3}{2} & \frac{1}{2} \\
 \frac{1}{2} & \frac{3}{2} \\
\end{array}
\right)\right\}
$$

{{< marginnote >}}Evaluating $\mathcal{R}^{-1}$, $e^{\mathcal{R}}$, and the finite geometric sum $(I_2 - \mathcal{R}^5)(I_2 - \mathcal{R})^{-1} = \sum_{k=0}^4 \mathcal{R}^k$ via component matrices.{{< /marginnote >}}

```js
await show`With[{z1 = ${compR}[[1]], z2 = ${compR}[[2]]}, {Simplify[(1/4) z1 + (1/2) z2], Simplify[Exp[4] z1 + Exp[2] z2], Simplify[((1 - 4^5)/(1 - 4)) z1 + ((1 - 2^5)/(1 - 2)) z2]}]`
```

$$
\left\{\mathcal{R}^{-1},\; e^{\mathcal{R}},\; \sum_{k=0}^{4}\mathcal{R}^k\right\} = \left\{\left(
\begin{array}{cc}
 \frac{3}{8} & -\frac{1}{8} \\
 -\frac{1}{8} & \frac{3}{8} \\
\end{array}
\right),\left(
\begin{array}{cc}
 \frac{1}{2} \left(e^2+e^4\right) & \frac{1}{2} e^2 \left(-1+e^2\right) \\
 \frac{1}{2} e^2 \left(-1+e^2\right) & \frac{1}{2} \left(e^2+e^4\right) \\
\end{array}
\right),\left(
\begin{array}{cc}
 186 & 155 \\
 155 & 186 \\
\end{array}
\right)\right\}
$$

{{< marginnote >}}Deriving the symbolic inverse $R_3(\rho)^{-1}$ of {{< eqref "eq:matfn-R3inv" >}} directly by Sylvester–Lagrange interpolation of $1/z$ on $\sigma(R_3(\rho)) = \{1 + \sqrt{2}\rho, 1, 1 - \sqrt{2}\rho\}$.{{< /marginnote >}}

```js
await show`With[{mat = {{1, \[Rho], 0}, {\[Rho], 1, \[Rho]}, {0, \[Rho], 1}}, id = IdentityMatrix[3], l1 = 1 + Sqrt[2] \[Rho], l2 = 1, l3 = 1 - Sqrt[2] \[Rho]}, Simplify[(1/l1) ((mat - l2 id) . (mat - l3 id))/((l1 - l2) (l1 - l3)) + (1/l2) ((mat - l1 id) . (mat - l3 id))/((l2 - l1) (l2 - l3)) + (1/l3) ((mat - l1 id) . (mat - l2 id))/((l3 - l1) (l3 - l2))]]`
```

$$
R_3(\rho)^{-1} = \left(
\begin{array}{ccc}
 \frac{-1+\rho ^2}{-1+2 \rho ^2} & \frac{\rho }{-1+2 \rho ^2} & \frac{\rho ^2}{1-2 \rho ^2} \\
 \frac{\rho }{-1+2 \rho ^2} & \frac{1}{1-2 \rho ^2} & \frac{\rho }{-1+2 \rho ^2} \\
 \frac{\rho ^2}{1-2 \rho ^2} & \frac{\rho }{-1+2 \rho ^2} & \frac{-1+\rho ^2}{-1+2 \rho ^2} \\
\end{array}
\right)
$$

{{< marginnote >}}Checking {{< xref "thm:matfn-fib" "full" >}} for $\mathcal{F} = \begin{pmatrix}1 & 1 \\ 1 & 0\end{pmatrix}$: extracting Binet's formula from entry $(1, 2)$ of $\mathcal{F}^r$ and verifying $\mathcal{F}^8 = \begin{pmatrix}34 & 21 \\ 21 & 13\end{pmatrix}$.{{< /marginnote >}}

```js
await show`With[{fmat = {{1, 1}, {1, 0}}, id = IdentityMatrix[2], l1 = (1 - Sqrt[5])/2, l2 = (1 + Sqrt[5])/2}, With[{fr = l1^r (fmat - l2 id)/(l1 - l2) + l2^r (l1 id - fmat)/(l1 - l2)}, {FullSimplify[fr[[1, 2]]], Simplify[fr /. r -> 8]}]]`
```

$$
\left\{F_r,\; \mathcal{F}^8\right\} = \left\{\frac{-\left(\frac{1}{2} \left(1-\sqrt{5}\right)\right)^r+\left(\frac{1}{2} \left(1+\sqrt{5}\right)\right)^r}{\sqrt{5}},\left(
\begin{array}{cc}
 34 & 21 \\
 21 & 13 \\
\end{array}
\right)\right\}
$$

{{< marginnote >}}Solving the osculatory Hermite conditions {{< eqref "eq:matfn-osculatory" >}} for $\sigma(\mathcal{A}) = \{(3, 1), (1, 2)\}$ to obtain the three component polynomials $\Phi_{1,1}(z), \Phi_{2,1}(z), \Phi_{2,2}(z)$.{{< /marginnote >}}

```js
const phiA = await show`With[{p = Function[z, a2 z^2 + a1 z + a0]}, Map[Function[rhs, Expand[p[z] /. First[Solve[Thread[{p[3], p[1], p'[1]} == rhs], {a2, a1, a0}]]]], {{1, 0, 0}, {0, 1, 0}, {0, 0, 1}}]]`
```

$$
\begin{aligned}
\left\{\Phi_{1,1}(z),\; \Phi_{2,1}(z),\; \Phi_{2,2}(z)\right\} = {} & \left\{\frac{1}{4}-\frac{z}{2}+\frac{z^2}{4},\frac{3}{4}+\frac{z}{2} \right.
\\ &\qquad \left. -\frac{z^2}{4},-\frac{3}{2}+2 z-\frac{z^2}{2}\right\}
\end{aligned}
$$

{{< marginnote >}}Building the osculatory parabola $f_3(z) = \frac{1}{3}\Phi_{1,1}(z) + \Phi_{2,1}(z) - \Phi_{2,2}(z)$ and verifying that $f_3(\mathcal{A}) = \mathcal{A}^{-1}$.{{< /marginnote >}}

```js
await show`With[{amat = {{1, 0, 0}, {1, 1, -1}, {-2, 0, 3}}, id = IdentityMatrix[3], f3 = Expand[(1/3) ${phiA}[[1]] + ${phiA}[[2]] - ${phiA}[[3]]]}, With[{ainv = Coefficient[f3, z, 2] (amat . amat) + Coefficient[f3, z, 1] amat + Coefficient[f3, z, 0] id}, {f3, ainv, ainv . amat == id}]]`
```

$$
\left\{f_3(z),\; f_3(\mathcal{A}),\; f_3(\mathcal{A})\mathcal{A} = I_3\right\} = \left\{\frac{7}{3}-\frac{5 z}{3}+\frac{z^2}{3},\left(
\begin{array}{ccc}
 1 & 0 & 0 \\
 -\frac{1}{3} & 1 & \frac{1}{3} \\
 \frac{2}{3} & 0 & \frac{1}{3} \\
\end{array}
\right),\text{True}\right\}
$$

{{< marginnote >}}Verifying the resolution of identity $Z^{[\mathcal{A}]}_{1,1} + Z^{[\mathcal{A}]}_{2,1} = I_3$ and the vanishing of $Z^{[\mathcal{A}]}_{2,2} = 0$ (confirming that $\lambda_2 = 1$ is non-defective in $\mathcal{A}$).{{< /marginnote >}}

```js
await show`With[{amat = {{1, 0, 0}, {1, 1, -1}, {-2, 0, 3}}, id = IdentityMatrix[3]}, With[{z11 = MatrixPower[amat - id, 2]/4, z21 = (-amat . amat + 2 amat + 3 id)/4, z22 = -(amat - 3 id) . (amat - id)/2}, {z11 + z21 == id, z22 == ConstantArray[0, {3, 3}]}]]`
```

$$
\left\{Z^{[\mathcal{A}]}_{1,1} + Z^{[\mathcal{A}]}_{2,1} = I_3,\; Z^{[\mathcal{A}]}_{2,2} = 0\right\} = \{\text{True},\text{True}\}
$$

## Beyond the Notebooks {#sec:matfn-beyond}

**Three equivalent definitions of $f(A)$.** Higham{{< cite "higham2008" >}} and Horn–Johnson{{< cite "horn2013" >}} establish the exact equivalence of three constructions of $f(A)$ for functions analytic on a neighborhood of $\sigma(A)$: the **Hermite interpolation formula** {{< eqref "eq:matfn-sylvester" >}} used throughout this monograph; the **Jordan canonical form** definition $f(A) = X f(J) X^{-1}$ where $f(J_k(\lambda))_{i,j} = \frac{f^{(i-j)}(\lambda)}{(i-j)!}$ on lower-triangular Jordan blocks (developed explicitly in {{< xref "ch:jordan" "full" >}}); and the **Cauchy contour integral** $f(A) = \frac{1}{2\pi i}\oint_\Gamma f(z)(zI - A)^{-1}\,dz$ around a contour $\Gamma$ enclosing $\sigma(A)$.

**Symbolic clarity versus numerical conditioning.** In floating-point computation on large matrices, forming explicit Hermite interpolating polynomials can be severely ill-conditioned when eigenvalues cluster — motivating Schur–Parlett block recurrence algorithms and Padé approximants.{{< cite "higham2008" >}} In exact symbolic algebra, however, Hermite interpolation is unmatched in transparency: as we will discover in {{< xref "ch:hermite" "full" >}}, when a matrix has a single eigenvalue $\lambda_1$ of full multiplicity $m$ — as every unipotent Riordan matrix does — the component polynomials collapse to the Taylor basis $\Phi_{1,j}(z) = \frac{(z - \lambda_1)^{j-1}}{(j - 1)!}$, turning matrix functions into truncated Taylor series in the nilpotent shift $A - \lambda_1 I$.

## Exercises {#sec:matfn-exercises}

{{< thm kind="exercise" label="ex:matfn-trig" >}}
Using {{< eqref "eq:matfn-hR" >}}, compute $\cos(\frac{\pi}{4}\mathcal{R})$ and $\sin(\frac{\pi}{4}\mathcal{R})$ for $\mathcal{R} = \begin{pmatrix}3 & 1 \\ 1 & 3\end{pmatrix}$ and verify directly that $\cos^2(\frac{\pi}{4}\mathcal{R}) + \sin^2(\frac{\pi}{4}\mathcal{R}) = I_2$.
{{< /thm >}}

{{< details summary="Solution" >}}
Evaluating $\cos(\frac{\pi}{4} z)$ at $z = 4$ and $z = 2$ gives $\cos\pi = -1$ and $\cos\frac{\pi}{2} = 0$; evaluating $\sin(\frac{\pi}{4} z)$ gives $\sin\pi = 0$ and $\sin\frac{\pi}{2} = 1$. Substituting into {{< eqref "eq:matfn-hR" >}} yields

$$
\cos\!\left(\frac{\pi}{4}\mathcal{R}\right) = \frac{1}{2}\begin{pmatrix} -1 & -1 \\ -1 & -1 \end{pmatrix} = -Z^{[\mathcal{R}]}_{1,1}, \qquad
\sin\!\left(\frac{\pi}{4}\mathcal{R}\right) = \frac{1}{2}\begin{pmatrix} 1 & -1 \\ -1 & 1 \end{pmatrix} = Z^{[\mathcal{R}]}_{2,1}.
$$

Because $Z^{[\mathcal{R}]}_{1,1}$ and $Z^{[\mathcal{R}]}_{2,1}$ are idempotent and sum to $I_2$, we immediately obtain $\cos^2(\frac{\pi}{4}\mathcal{R}) + \sin^2(\frac{\pi}{4}\mathcal{R}) = Z^{[\mathcal{R}]}_{1,1} + Z^{[\mathcal{R}]}_{2,1} = I_2$.
{{< /details >}}

{{< thm kind="exercise" label="ex:matfn-defective" >}}
Consider the defective $3 \times 3$ matrix $\mathcal{B} = \begin{pmatrix}3 & 0 & 0 \\ 0 & 1 & 0 \\ 0 & 1 & 1\end{pmatrix}$, which shares the exact spectrum $\sigma(\mathcal{B}) = \{(3, 1), (1, 2)\}$ of $\mathcal{A}$ in {{< eqref "eq:matfn-A" >}}. Compute the component matrices $Z^{[\mathcal{B}]}_{1,1}, Z^{[\mathcal{B}]}_{2,1}, Z^{[\mathcal{B}]}_{2,2}$ using {{< eqref "eq:matfn-phiA" >}}, verify that $Z^{[\mathcal{B}]}_{2,2} \ne 0$, and compute $\mathcal{B}^{-1}$ via the same Hermite parabola $f_3(z) = \frac{1}{3}z^2 - \frac{5}{3}z + \frac{7}{3}$.
{{< /thm >}}

{{< details summary="Solution" >}}
Since $\mathcal{B} - I_3 = \begin{pmatrix}2 & 0 & 0 \\ 0 & 0 & 0 \\ 0 & 1 & 0\end{pmatrix}$ and $\mathcal{B} - 3I_3 = \begin{pmatrix}0 & 0 & 0 \\ 0 & -2 & 0 \\ 0 & 1 & -2\end{pmatrix}$, evaluating {{< eqref "eq:matfn-phiA" >}} at $\mathcal{B}$ gives

$$
Z^{[\mathcal{B}]}_{1,1} = \begin{pmatrix} 1 & 0 & 0 \\ 0 & 0 & 0 \\ 0 & 0 & 0 \end{pmatrix}, \qquad
Z^{[\mathcal{B}]}_{2,1} = \begin{pmatrix} 0 & 0 & 0 \\ 0 & 1 & 0 \\ 0 & 0 & 1 \end{pmatrix}, \qquad
Z^{[\mathcal{B}]}_{2,2} = -\frac{1}{2}(\mathcal{B} - 3I_3)(\mathcal{B} - I_3) = \begin{pmatrix} 0 & 0 & 0 \\ 0 & 0 & 0 \\ 0 & 1 & 0 \end{pmatrix} \ne 0.
$$

Thus {{< eqref "eq:matfn-sylvester" >}} gives $\mathcal{B}^{-1} = \frac{1}{3}Z^{[\mathcal{B}]}_{1,1} + Z^{[\mathcal{B}]}_{2,1} - Z^{[\mathcal{B}]}_{2,2} = \begin{pmatrix}\frac{1}{3} & 0 & 0 \\ 0 & 1 & 0 \\ 0 & -1 & 1\end{pmatrix} = f_3(\mathcal{B})$.
{{< /details >}}

{{< thm kind="exercise" label="ex:matfn-cassini" >}}
Use {{< xref "thm:matfn-fib" "full" >}} and multiplicativity of the determinant to prove Cassini's identity $F_{r+1} F_{r-1} - F_r^2 = (-1)^r$ for every integer $r \ge 1$.
{{< /thm >}}

{{< details summary="Solution" >}}
Taking determinants on both sides of $\mathcal{F}^r = \begin{pmatrix}F_{r+1} & F_r \\ F_r & F_{r-1}\end{pmatrix}$ gives

$$
F_{r+1} F_{r-1} - F_r^2 = \det(\mathcal{F}^r) = (\det \mathcal{F})^r = (-1)^r.
$$
{{< /details >}}
