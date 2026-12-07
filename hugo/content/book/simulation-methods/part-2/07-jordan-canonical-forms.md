---
title: "Jordan Canonical Forms and Similarity of Riordan Matrices"
linkTitle: "Jordan Canonical Forms"
weight: 40
label: "ch:jordan"
---

{{< newthought "Three chapters of matrix functions" />}} have left an unmistakable clue in plain sight: Pascal $\mathcal{P}_m$, Catalan $\mathcal{C}_m$, and shifted Stirling $\mathcal{S}_m$ all share the exact same collapsed spectrum $\sigma = \{(1, m)\}$ and strictly nonzero first subdiagonals. In linear algebra, that means all three matrices are **similar** to one another through the single lower Jordan block $J_m = I + N$. By building Brugnano's $M$-space Jordan chains explicitly from the component matrices $Z_{i,j}$, we obtain closed-form similarity matrices that explain the Stirling–Pascal conjugations of {{< xref "ch:pascal" "full" >}}, map $\mathcal{P}^r$ directly onto $\mathcal{C}^r$ with the **harmonic numbers $H_k$** etched along the production diagonal, and expose why the pure Stirling matrix $\mathcal{S}_{\text{pure}}$ suffers a derogatory block splitting that only shifting can cure.{{< cite "brugnano2016,horn2013,nocentini2018" >}}

## Brugnano's $M$-Space Construction {#sec:jordan-mspace}

Let $A \in \mathbb{C}^{m \times m}$ have spectrum $\sigma(A) = \{(\lambda_i, m_i)\}_{i=1}^{s}$ ($\sum_{i=1}^s m_i = m$) and osculatory component matrices $Z^{[A]}_{i,j} = \Phi_{i,j}(A)$ ($1 \le j \le m_i$) from {{< xref "ch:matfn" "full" >}}. Recall that $Z_{i,1}$ is the spectral projector onto the $i$-th generalized eigenspace $\ker(A - \lambda_i I)^{m_i}$, $Z_{i,2} = (A - \lambda_i I) Z_{i,1}$, and $Z_{i,j} = \frac{1}{(j-1)!} Z_{i,2}^{j-1} Z_{i,1}$. Starting from a seed vector $\boldsymbol{v} \in \mathbb{C}^m$, Brugnano's **$M$-space construction**{{< index "M-space construction@$M$-space construction" >}} generates a candidate Jordan chain for each eigenvalue $\lambda_i$:{{< cite "brugnano2016" >}}

$$
\boldsymbol{x}_{i,j} := Z_{i,2}^{j-1} Z_{i,1} \boldsymbol{v} = (j - 1)!\, Z_{i,j} \boldsymbol{v}, \qquad 1 \le i \le s,\quad 1 \le j \le m_i. \label{eq:jordan-chain}
$$

{{< proposition note="Generalized Eigenvector Relations and Lower Jordan Form" label="prop:jordan-mspace" >}}
For every eigenvalue $\lambda_i$ and arbitrary seed vector $\boldsymbol{v} \in \mathbb{C}^m$, the $M$-space vectors {{< eqref "eq:jordan-chain" >}} satisfy the exact generalized eigenvector chain relations

$$
A\boldsymbol{x}_{i,j} = \lambda_i \boldsymbol{x}_{i,j} + \boldsymbol{x}_{i, j+1} \quad (1 \le j < m_i), \qquad A\boldsymbol{x}_{i, m_i} = \lambda_i \boldsymbol{x}_{i, m_i}, \label{eq:jordan-rel}
$$

and obey the additive spectral splitting $\boldsymbol{v} = \sum_{i=1}^{s} Z_{i,1}\boldsymbol{v} = \sum_{i=1}^{s} \boldsymbol{x}_{i,1}$. Setting $X_i := \bigl[\boldsymbol{x}_{i,1}\;\cdots\;\boldsymbol{x}_{i,m_i}\bigr] \in \mathbb{C}^{m \times m_i}$ and assembling the block matrix $X := \bigl[X_1\;\cdots\;X_s\bigr]$ (equivalently $X = \sum_{i=1}^{s} \widetilde{X}_i$ where $\widetilde{X}_i$ embeds $X_i$ in columns of block $i$ and zeros elsewhere) gives

$$
A X = X J, \qquad J := \bigoplus_{i=1}^{s} J_{m_i}(\lambda_i), \qquad J_k(\lambda) := \lambda I_k + N_k, \label{eq:jordan-axxj}
$$

where $N_k$ is the $k \times k$ lower shift matrix with $1$s on the first subdiagonal. Whenever $A$ is **non-derogatory** (each eigenvalue has geometric multiplicity $1$) and $\boldsymbol{v}$ is chosen so that $\boldsymbol{x}_{i, m_i} \ne \mathbf{0}$ for every $i$, the matrix $X$ is invertible, yielding $A = X J X^{-1}$ and $f(A) = X f(J) X^{-1}$.
{{< /proposition >}}

{{< proof >}}
Using $Z_{i,2} = (A - \lambda_i I) Z_{i,1}$ and $Z_{i,1}^2 = Z_{i,1}$, we compute

$$
(A - \lambda_i I)\boldsymbol{x}_{i,j} = (A - \lambda_i I) Z_{i,2}^{j-1} Z_{i,1}\boldsymbol{v} = Z_{i,2}^{j} Z_{i,1}\boldsymbol{v} = \boldsymbol{x}_{i, j+1},
$$

and for $j = m_i$, $(A - \lambda_i I)^{m_i} Z_{i,1} = 0$ by the Cayley–Hamilton decomposition on the $i$-th generalized eigenspace, so $\boldsymbol{x}_{i, m_i + 1} = \mathbf{0}$. Reading {{< eqref "eq:jordan-rel" >}} column by column on $X_i$ gives $A X_i = X_i(\lambda_i I_{m_i} + N_{m_i})$, since post-multiplying $X_i$ by $N_{m_i}$ shifts column $j + 1$ into column $j$. Summing $\sum_{i=1}^s Z_{i,1} = I$ gives $\boldsymbol{v} = \sum_{i=1}^s \boldsymbol{x}_{i,1}$. Finally, if $A$ is non-derogatory, each chain of length $m_i$ terminating in a nonzero eigenvector $\boldsymbol{x}_{i, m_i} \ne \mathbf{0}$ is linearly independent (standard induction by applying $(A - \lambda_i I)^r$), and generalized eigenspaces for distinct eigenvalues are in direct sum; hence $X$ is nonsingular.
{{< /proof >}}

For a **single-eigenvalue** matrix $\sigma(A) = \{(\lambda_1, m)\}$, we have $Z_{1,1} = I$ and $Z_{1,2} = A - \lambda_1 I$, so {{< eqref "eq:jordan-chain" >}} simplifies to the Krylov-like chain

$$
\boldsymbol{x}_{1,j} = (A - \lambda_1 I)^{j-1}\boldsymbol{v}, \qquad 1 \le j \le m. \label{eq:jordan-single}
$$

## Two Warm-Ups: Fibonacci and the Lower Jordan Block $\mathcal{J}_m$ {#sec:jordan-warmups}

**Diagonalizable warm-up: the Fibonacci matrix $\mathcal{F}$.** Consider $\mathcal{F} = \begin{pmatrix} 1 & 1 \\ 1 & 0 \end{pmatrix}$ with distinct simple eigenvalues $\lambda_1 = \frac{1-\sqrt{5}}{2}$ and $\lambda_2 = \frac{1+\sqrt{5}}{2}$ ($m_1 = m_2 = 1$). Its component projectors are $Z_{1,1} = \frac{\mathcal{F} - \lambda_2 I}{\lambda_1 - \lambda_2}$ and $Z_{2,1} = \frac{\mathcal{F} - \lambda_1 I}{\lambda_2 - \lambda_1}$, so any generic seed $\boldsymbol{\alpha} = (\alpha_0, \alpha_1)^T$ yields $X(\boldsymbol{\alpha}) = [Z_{1,1}\boldsymbol{\alpha} \mid Z_{2,1}\boldsymbol{\alpha}]$ and $J = \operatorname{diag}(\lambda_1, \lambda_2)$. Conjugating $J^r = \operatorname{diag}(\lambda_1^r, \lambda_2^r)$ cancels $\boldsymbol{\alpha}$ completely and reproduces Binet's formula for $\mathcal{F}^r$ — for example, $\mathcal{F}^8 = X J^8 X^{-1} = \begin{pmatrix} 34 & 21 \\ 21 & 13 \end{pmatrix}$ and $\mathcal{F}^{10} = X J^{10} X^{-1} = \begin{pmatrix} 89 & 55 \\ 55 & 34 \end{pmatrix}$.

**The lower Jordan block $\mathcal{J}_m = \lambda_1 I + N$.** Setting $A = \mathcal{J}_m$ in {{< eqref "eq:jordan-single" >}} with seed $\boldsymbol{\alpha} = (\alpha_0, \alpha_1, \dots, \alpha_{m-1})^T$ shifts $\boldsymbol{\alpha}$ downward by one entry at each step ($N^{j-1}\boldsymbol{\alpha}$), producing the **lower-triangular Toeplitz** eigenvector matrix

$$
X_{\mathcal{J}_m}(\boldsymbol{\alpha}) = \bigl[\alpha_{n - k}\bigr]_{0 \le n, k < m} = \sum_{k=0}^{m-1}\alpha_k N^k, \label{eq:jordan-toep}
$$

which is invertible if and only if $\alpha_0 \ne 0$ and sweeps out the *entire* centralizer of $\mathcal{J}_m$. Simultaneously, substituting $A = \mathcal{J}_m$ into the unipotent Hermite formula $f(\mathcal{J}_m) = \sum_{k=0}^{m-1} \frac{f^{(k)}(\lambda_1)}{k!} N^k$ yields the canonical Toeplitz Taylor matrix{{< cite "higham2008" >}}

$$
\bigl(f(\mathcal{J}_m)\bigr)_{n,k} = \frac{f^{(n-k)}(\lambda_1)}{(n - k)!}, \qquad 0 \le k \le n < m, \label{eq:jordan-fJ}
$$

completely determined by its first column $f(\mathcal{J}_m)\boldsymbol{e}_0 = \bigl(f(\lambda_1), f'(\lambda_1), \frac{f''(\lambda_1)}{2!}, \dots, \frac{f^{(m-1)}(\lambda_1)}{(m-1)!}\bigr)^T$.

## The Pascal Jordan Form Theorem {#sec:jordan-pascal}

Now apply {{< eqref "eq:jordan-single" >}} to the Pascal array $\mathcal{P}_m$. Because $(\mathcal{P}_m - I)_{k+1,k} = k + 1 > 0$ for every $0 \le k \le m - 2$, $\mathcal{P}_m$ is non-derogatory with Jordan canonical form $J_m = I + N$, and its $M$-space matrix $X_{\mathcal{P}}(\boldsymbol{\alpha})$ reveals an extraordinary factorization that explains every Stirling–Pascal identity of {{< xref "ch:pascal" "full" >}}.{{< cite "nocentini2018" >}}

{{< theorem note="Pascal Jordan Form Theorem" label="thm:jordan-pascal" >}}
Let $X_{\mathcal{P}}(\boldsymbol{\alpha}) = \bigl[\boldsymbol{\alpha} \mid (\mathcal{P}_m - I)\boldsymbol{\alpha} \mid \cdots \mid (\mathcal{P}_m - I)^{m-1}\boldsymbol{\alpha}\bigr]$ be the $M$-space eigenvector matrix of $\mathcal{P}_m$ with seed $\boldsymbol{\alpha} = (\alpha_0, \dots, \alpha_{m-1})^T$, and let $I_{\text{exp}} = \operatorname{diag}(0!, 1!, \dots, (m-1)!)$. Then:

1. **Exponential Riordan factorization:** $X_{\mathcal{P}}(\boldsymbol{\alpha}) = \widetilde{X}_{\mathcal{P}}(\boldsymbol{\alpha})\, I_{\text{exp}}$, where $\widetilde{X}_{\mathcal{P}}(\boldsymbol{\alpha})$ is an **exponential Riordan array** whenever $\alpha_0 \ne 0$, and $X_{\mathcal{P}}(\boldsymbol{\alpha})$ is invertible if and only if $\alpha_0 \ne 0$.
2. **Canonical Stirling factorization:** For the canonical seed $\boldsymbol{\alpha} = \boldsymbol{e}_0 = (1, 0, \dots, 0)^T$,
   $$
   X_{\mathcal{P}}(\boldsymbol{e}_0) = \mathcal{S}_{\text{pure}}\, I_{\text{exp}} = \left[k!\left\{n \atop k\right\}\right]_{0 \le n, k < m}. \label{eq:jordan-xp-stirling}
   $$
3. **Parameter independence:** For every $\boldsymbol{\alpha}$ with $\alpha_0 \ne 0$ and every function $f$ analytic at $\lambda_1 = 1$, $X_{\mathcal{P}}(\boldsymbol{\alpha})\, f(J_m)\, X_{\mathcal{P}}(\boldsymbol{\alpha})^{-1} = f(\mathcal{P}_m)$ is completely independent of $\boldsymbol{\alpha}$.
4. **Jordan derivation of Stirling–Pascal conjugation:** Writing $\mathcal{P}_m = X_{\mathcal{P}}(\boldsymbol{e}_0)\, J_m\, X_{\mathcal{P}}(\boldsymbol{e}_0)^{-1}$ immediately yields
   $$
   \mathcal{S}_{\text{pure}}^{-1}\, \mathcal{P}_m\, \mathcal{S}_{\text{pure}} = I_{\text{exp}}\, J_m\, I_{\text{exp}}^{-1} = I + \log\mathcal{P}_m \qquad\text{and}\qquad \mathcal{S}_{\text{pure}}\, \mathcal{P}_m\, \mathcal{S}_{\text{pure}}^{-1} = e^{-1} e^{\mathcal{P}_m}. \label{eq:jordan-stirling-conj}
   $$
{{< /theorem >}}

{{< proof >}}
Since $\mathcal{P}_m = \mathcal{R}_{\text{exp}}(e^t, t)$ belongs to the exponential Appell subgroup, $\mathcal{P}_m - I = \mathcal{R}_{\text{exp}}(e^t - 1, t)$ and $(\mathcal{P}_m - I)^k = \mathcal{R}_{\text{exp}}((e^t - 1)^k, t)$ for every $k \ge 0$. Applying $(\mathcal{P}_m - I)^k$ to $\boldsymbol{e}_0$ extracts its $0$-th column, whose $n$-th entry is

$$
\bigl((\mathcal{P}_m - I)^k \boldsymbol{e}_0\bigr)_n = n!\,[t^n](e^t - 1)^k = k!\left\{n \atop k\right\},
$$

proving {{< eqref "eq:jordan-xp-stirling" >}} and showing $\widetilde{X}_{\mathcal{P}}(\boldsymbol{e}_0) = \mathcal{S}_{\text{pure}} = \mathcal{R}_{\text{exp}}(1, e^t - 1)$. More generally, for any seed $\boldsymbol{\alpha}$ with exponential generating function $A(t) = \sum_{n=0}^{m-1} \alpha_n \frac{t^n}{n!}$, the $n$-th entry of $\frac{1}{k!}(\mathcal{P}_m - I)^k \boldsymbol{\alpha}$ is $n!\,[t^n]\,A(t)\frac{(e^t - 1)^k}{k!}$, so $\widetilde{X}_{\mathcal{P}}(\boldsymbol{\alpha}) = \mathcal{R}_{\text{exp}}(A(t), e^t - 1)$ — proving (1), with diagonal entries $\alpha_0 k!$ invertible iff $\alpha_0 \ne 0$.

For (3), since both $X_{\mathcal{P}}(\boldsymbol{\alpha})$ and $X_{\mathcal{P}}(\boldsymbol{e}_0)$ satisfy $\mathcal{P}_m X = X J_m$, the transition matrix $T := X_{\mathcal{P}}(\boldsymbol{e}_0)^{-1} X_{\mathcal{P}}(\boldsymbol{\alpha})$ commutes with $J_m = I + N$, hence is a polynomial in $N$ (a lower-triangular Toeplitz matrix of the form {{< eqref "eq:jordan-toep" >}}). Because $f(J_m)$ is also a polynomial in $N$, $T$ commutes with $f(J_m)$, whence $X_{\mathcal{P}}(\boldsymbol{\alpha}) f(J_m) X_{\mathcal{P}}(\boldsymbol{\alpha})^{-1} = X_{\mathcal{P}}(\boldsymbol{e}_0) T f(J_m) T^{-1} X_{\mathcal{P}}(\boldsymbol{e}_0)^{-1} = X_{\mathcal{P}}(\boldsymbol{e}_0) f(J_m) X_{\mathcal{P}}(\boldsymbol{e}_0)^{-1} = f(\mathcal{P}_m)$.

For (4), substituting $X_{\mathcal{P}}(\boldsymbol{e}_0) = \mathcal{S}_{\text{pure}} I_{\text{exp}}$ into $\mathcal{P}_m = X_{\mathcal{P}}(\boldsymbol{e}_0) J_m X_{\mathcal{P}}(\boldsymbol{e}_0)^{-1}$ gives $\mathcal{S}_{\text{pure}}^{-1}\mathcal{P}_m \mathcal{S}_{\text{pure}} = I_{\text{exp}}(I + N) I_{\text{exp}}^{-1}$. Conjugating the lower shift $N$ by $I_{\text{exp}} = \operatorname{diag}(0!, 1!, \dots, (m-1)!)$ multiplies subdiagonal entry $(k + 1, k)$ by $\frac{(k+1)!}{k!} = k + 1$, giving $I_{\text{exp}} N I_{\text{exp}}^{-1} = \log\mathcal{P}_m$ and recovering both conjugation identities of {{< xref "thm:pascal-stirling" "full" >}}!
{{< /proof >}}

## The Catalan–Pascal Similarity Theorem and Harmonic Numbers {#sec:jordan-catpas}

Just like $\mathcal{P}_m$, the Catalan array $\mathcal{C}_m$ has strictly positive first subdiagonal $(\mathcal{C}_m - I)_{k+1,k} = k + 1$, so it is non-derogatory with the **exact same Jordan block** $J_m = I + N$. Consequently, $\mathcal{P}_m$ and $\mathcal{C}_m$ are directly similar, and the canonical similarity matrix $Q_0 := X_{\mathcal{C}}(\boldsymbol{e}_0) X_{\mathcal{P}}(\boldsymbol{e}_0)^{-1}$ links $\log\mathcal{C}_m$ to the **harmonic numbers**{{< index "harmonic numbers" >}} $H_k = \sum_{j=1}^{k} \frac{1}{j}$!{{< cite "nocentini2018" >}}

{{< theorem note="Catalan–Pascal Similarity and the Harmonic Production Diagonal" label="thm:jordan-catpas" >}}
For any seed vectors $\boldsymbol{\alpha}, \boldsymbol{\beta} \in \mathbb{C}^m$ with $\alpha_0, \beta_0 \ne 0$, let $Q := X_{\mathcal{C}}(\boldsymbol{\beta}) X_{\mathcal{P}}(\boldsymbol{\alpha})^{-1}$. Then:

1. **Direct functional conjugation:** For every function $f$ analytic at $\lambda_1 = 1$ — and in particular every symbolic power $r \in \mathbb{C}$ —
   $$
   Q\, \mathcal{P}_m^r\, Q^{-1} = \mathcal{C}_m^r, \qquad Q\, f(\mathcal{P}_m)\, Q^{-1} = f(\mathcal{C}_m). \label{eq:jordan-sim-cp}
   $$
2. **Logarithmic column identity:** For the canonical choice $Q_0 := X_{\mathcal{C}}(\boldsymbol{e}_0) X_{\mathcal{P}}(\boldsymbol{e}_0)^{-1}$, column $0$ is $\boldsymbol{e}_0$ and **column $1$ equals column $0$ of $\log\mathcal{C}_m$**:
   $$
   Q_0\,\boldsymbol{e}_1 = (\log\mathcal{C}_m)\,\boldsymbol{e}_0 = \Bigl(0,\; 1,\; 1,\; \frac{3}{2},\; \frac{8}{3},\; \frac{31}{6},\; \frac{157}{15},\; \frac{649}{30},\; \dots\Bigr)^T. \label{eq:jordan-q0-col1}
   $$
3. **Harmonic production diagonal:** The first subdiagonal of $Q_0$ is $(Q_0)_{k+1,k} = (k + 1)H_k - k$, and the main diagonal of its ordinary (and exponential) production matrix $P_{Q_0}$ is **identically the sequence of harmonic numbers**:
   $$
   (P_{Q_0})_{k,k} = H_k = \sum_{j=1}^{k}\frac{1}{j}, \qquad 0 \le k < m - 1, \label{eq:jordan-harmonic}
   $$
   with $H_0 = 0$. Moreover, for any seeds with $\alpha_0 = \beta_0 \ne 0$, $(P_Q)_{k,k} = H_k$ remains invariant for all $k \ge 1$.
{{< /theorem >}}

{{< proof >}}
Part (1) follows immediately from $\mathcal{P}_m = X_{\mathcal{P}} J_m X_{\mathcal{P}}^{-1}$ and $\mathcal{C}_m = X_{\mathcal{C}} J_m X_{\mathcal{C}}^{-1}$: eliminating $J_m$ gives $Q \mathcal{P}_m Q^{-1} = \mathcal{C}_m$, and functional calculus commutes with similarity.

For (2), applying $f(z) = \log z$ in {{< eqref "eq:jordan-sim-cp" >}} gives $Q_0 (\log\mathcal{P}_m) = (\log\mathcal{C}_m) Q_0$. Since both $X_{\mathcal{C}}(\boldsymbol{e}_0)$ and $X_{\mathcal{P}}(\boldsymbol{e}_0)$ have first row $\boldsymbol{e}_0^T$ and first column $\boldsymbol{e}_0$, we have $Q_0 \boldsymbol{e}_0 = \boldsymbol{e}_0$. Evaluating both sides of $Q_0(\log\mathcal{P}_m) = (\log\mathcal{C}_m)Q_0$ on $\boldsymbol{e}_0$ and using $(\log\mathcal{P}_m)\boldsymbol{e}_0 = \boldsymbol{e}_1$ from {{< eqref "eq:pascal-log" >}} yields

$$
Q_0 \boldsymbol{e}_1 = Q_0 (\log\mathcal{P}_m)\boldsymbol{e}_0 = (\log\mathcal{C}_m) Q_0 \boldsymbol{e}_0 = (\log\mathcal{C}_m)\boldsymbol{e}_0,
$$

proving {{< eqref "eq:jordan-q0-col1" >}}.

For (3), write $q_k := (Q_0)_{k+1,k}$ ($q_0 = 0$) and note $(Q_0)_{k,k} = 1$ for all $k$ (since both $X_{\mathcal{C}}(\boldsymbol{e}_0)$ and $X_{\mathcal{P}}(\boldsymbol{e}_0)$ have identical diagonal $k!$). Equating entry $(k + 1, k - 1)$ on both sides of $Q_0(\log\mathcal{P}_m) = (\log\mathcal{C}_m)Q_0$ for $k \ge 1$, and substituting $(\log\mathcal{P}_m)_{k,k-1} = k$ and $(\log\mathcal{C}_m)_{n,j} = (j + 1)c_{n-j}$ with $c_1 = c_2 = 1$ from {{< eqref "eq:catstir-logC" >}}, gives

$$
k\,q_k = (\log\mathcal{C}_m)_{k+1,k-1}\cdot 1 + (\log\mathcal{C}_m)_{k+1,k}\cdot q_{k-1} = k + (k + 1) q_{k-1}.
$$

Dividing by $k(k + 1)$ yields the telescoping difference $\frac{q_k}{k+1} - \frac{q_{k-1}}{k} = \frac{1}{k+1}$. Summing from $1$ to $k$ with $q_0 = 0$ gives $\frac{q_k}{k+1} = H_{k+1} - 1$, hence $q_k = (k + 1)H_{k+1} - (k + 1) = (k + 1)H_k - k$. Applying the unit-triangular diagonal production formula $(P_{Q_0})_{k,k} = q_k - q_{k-1}$ ($k \ge 1$) and $(P_{Q_0})_{0,0} = q_0 = 0$ from {{< xref "ch:catstir" "full" >}} gives

$$
(P_{Q_0})_{k,k} = \bigl((k + 1)H_k - k\bigr) - \bigl(k H_{k-1} - (k - 1)\bigr) = (k + 1)H_k - k\Bigl(H_k - \frac{1}{k}\Bigr) - 1 = H_k.
$$

Finally, changing seeds replaces $Q_0$ by $Q = Q_0 T$ for a lower-triangular Toeplitz matrix $T$ with $T_{k,k} = \beta_0/\alpha_0 = 1$ and constant first subdiagonal $t_1$; this shifts every $q_k$ by $t_1$, leaving all differences $(q_k + t_1) - (q_{k-1} + t_1) = H_k$ ($k \ge 1$) untouched.
{{< /proof >}}

## Derogatory Degeneracy of Pure Stirling $\mathcal{S}_{\text{pure}}$ {#sec:jordan-stirling}

What happens when we apply the single-chain $M$-space construction {{< eqref "eq:jordan-single" >}} to the **pure** Stirling matrix $\mathcal{S}_{\text{pure}} = \bigl[\left\{n \atop k\right\}\bigr]_{0 \le n, k < m}$ instead of the shifted array $\mathcal{S}_m$? The computation hits a sharp algebraic wall that illuminates the crucial distinction between derogatory and non-derogatory matrices.

Because $\mathcal{S}_{\text{pure}} = [1] \oplus \mathcal{S}_{m-1}$ decouples into a $1 \times 1$ block and an $(m - 1) \times (m - 1)$ block, its nilpotent part $\mathcal{S}_{\text{pure}} - I = [0] \oplus (\mathcal{S}_{m-1} - I)$ has **nilpotency index $m - 1$** rather than $m$:

$$
(\mathcal{S}_{\text{pure}} - I)^{m-1} = 0, \qquad \dim\ker(\mathcal{S}_{\text{pure}} - I) = 2 \quad (\text{spanned by } \boldsymbol{e}_0 \text{ and } \boldsymbol{e}_{m-1}). \label{eq:jordan-derog}
$$

Hence $\mathcal{S}_{\text{pure}}$ is **derogatory**:{{< index "derogatory matrix" >}} its true Jordan canonical form splits into **two** Jordan blocks, $J_1(1) \oplus J_{m-1}(1)$, rather than a single block $J_m(1)$. Trying to force $\mathcal{S}_{\text{pure}}$ into a single chain {{< eqref "eq:jordan-single" >}} produces three immediate diagnostics observed in the notebooks:

1. **Singular final column:** The last column $\boldsymbol{x}_{1,m} = (\mathcal{S}_{\text{pure}} - I)^{m-1}\boldsymbol{\gamma} = \mathbf{0}$ vanishes identically for *every* seed vector $\boldsymbol{\gamma} \in \mathbb{C}^m$, so the single-chain matrix $X_{\mathcal{S}_{\text{pure}}}(\boldsymbol{\gamma})$ is **always singular** and cannot conjugate $\mathcal{S}_{\text{pure}}$ to $\mathcal{P}_m$ or $\mathcal{C}_m$!
2. **Collapse at $\boldsymbol{\gamma} = \boldsymbol{e}_0$ and shifted Bell numbers at $\boldsymbol{\gamma} = \mathbf{1}$:** Because $\boldsymbol{e}_0 \in \ker(\mathcal{S}_{\text{pure}} - I)$, choosing $\boldsymbol{\gamma} = \boldsymbol{e}_0$ zeroes columns $1, \dots, m - 1$ completely! Choosing $\boldsymbol{\gamma} = \mathbf{1} = (1, 1, \dots, 1)^T$ gives $(\mathcal{S}_{\text{pure}} - I)\mathbf{1}$ in column $1$ with $n$-th entry $\sum_{k=1}^{n-1}\left\{n \atop k\right\} = B_n - 1$ ($0, 0, 1, 4, 14, 51, 202, 876, \dots$), the **shifted Bell numbers** $B_n - 1$.
3. **Restoration via shifting:** Passing from $\mathcal{S}_{\text{pure}}$ to the shifted Stirling II array $\mathcal{S}_m = \bigl[\left\{n+1 \atop k+1\right\}\bigr]$ of {{< xref "ch:catstir" "full" >}} strips off the isolated $J_1(1)$ block. Its first subdiagonal $\binom{k+2}{2} = 1, 3, 6, 10, \dots$ is strictly positive everywhere, so $\operatorname{rank}(\mathcal{S}_m - I) = m - 1$, its Jordan canonical form is the single block $J_m(1)$, and $X_{\mathcal{S}_m}(\boldsymbol{e}_0)$ is nonsingular with diagonal $\prod_{j=0}^{k-1}\binom{j+2}{2} = \frac{k!(k+1)!}{2^k}$ — placing $\mathcal{P}_m$, $\mathcal{C}_m$, and $\mathcal{S}_m$ inside one unified similarity orbit!

{{< fig src="images/simulation-methods/jordan-sim.svg" label="fig:jordan-sim" alt="Two side-by-side panels for Chapter 7. Left: commutative similarity triangle linking Pascal P_m, Catalan C_m, and shifted Stirling S_m through the single lower Jordan block J_m = I + N, with direct conjugation Q_0 = X_C X_P^(-1). Right: discrete plot comparing the harmonic numbers H_k on the production diagonal of Q_0 (growing logarithmically as 0, 1, 3/2, 11/6, 25/12, 137/60, ...) against the block splitting J_1(1) + J_(m-1)(1) of derogatory pure Stirling S_pure." short="Similarity triangle for P, C, S and the harmonic production diagonal of Q_0" >}}Left: the commutative similarity triangle linking $\mathcal{P}_m$, $\mathcal{C}_m$, and the shifted Stirling array $\mathcal{S}_m$ through the single lower Jordan block $J_m = I + N$, with direct Catalan–Pascal intertwiner $Q_0 = X_{\mathcal{C}}(\boldsymbol{e}_0)X_{\mathcal{P}}(\boldsymbol{e}_0)^{-1}$. Right: the harmonic numbers $H_k$ appearing along the main diagonal of $P_{Q_0}$ ({{< eqref "eq:jordan-harmonic" >}}) contrasted with the derogatory block splitting $\mathcal{S}_{\text{pure}} = [1] \oplus \mathcal{S}_{m-1} \sim J_1(1) \oplus J_{m-1}(1)$. Computed and drawn by the Wolfram kernel.{{< /fig >}}

## In Wolfram Language {#sec:jordan-wl}

We verify the Fibonacci diagonalization, the Toeplitz Jordan block calculus {{< eqref "eq:jordan-toep" >}}–{{< eqref "eq:jordan-fJ" >}}, the Pascal–Stirling Jordan factorization {{< eqref "eq:jordan-xp-stirling" >}}–{{< eqref "eq:jordan-stirling-conj" >}}, the Catalan–Pascal similarity theorem {{< eqref "eq:jordan-sim-cp" >}}–{{< eqref "eq:jordan-harmonic" >}}, and the derogatory splitting of $\mathcal{S}_{\text{pure}}$ versus the restored single block of $\mathcal{S}_m$.

{{< marginnote >}}Diagonalizable Fibonacci warm-up: Brugnano's $M$-space matrix $X(\mathbf{1}) = [Z_{1,1}\mathbf{1} \mid Z_{2,1}\mathbf{1}]$ conjugates $J^8$ and $J^{10}$ directly to $\mathcal{F}^8$ and $\mathcal{F}^{10}$.{{< /marginnote >}}

```js
await show`With[{f = {{1, 1}, {1, 0}}, l1 = (1 - Sqrt[5])/2, l2 = (1 + Sqrt[5])/2}, With[{z1 = (f - l2 IdentityMatrix[2])/(l1 - l2), z2 = (f - l1 IdentityMatrix[2])/(l2 - l1)}, With[{xm = Transpose[{z1 . {1, 1}, z2 . {1, 1}}]}, {Simplify[xm . DiagonalMatrix[{l1^8, l2^8}] . Inverse[xm]], Simplify[xm . DiagonalMatrix[{l1^10, l2^10}] . Inverse[xm]]}]]]`
```

$$
\bigl(X J^8 X^{-1},\; X J^{10} X^{-1}\bigr) = \left\{\left(
\begin{array}{cc}
 34 & 21 \\
 21 & 13 \\
\end{array}
\right),\left(
\begin{array}{cc}
 89 & 55 \\
 55 & 34 \\
\end{array}
\right)\right\}
$$

{{< marginnote >}}Lower Jordan block $\mathcal{J}_4 = \lambda_1 I + N$: the $M$-space eigenvector matrix $X_{\mathcal{J}_4}(\boldsymbol{\alpha})$ is lower-triangular Toeplitz, and any analytic function $f(\mathcal{J}_4)$ evaluates to the Toeplitz Taylor matrix {{< eqref "eq:jordan-fJ" >}}.{{< /marginnote >}}

```js
await show`With[{j4 = lam IdentityMatrix[4] + Table[If[n == k + 1, 1, 0], {n, 0, 3}, {k, 0, 3}], alv = {a0, a1, a2, a3}}, {Transpose[NestList[(j4 - lam IdentityMatrix[4]) . # &, alv, 3]], f[lam] IdentityMatrix[4] + Sum[D[f[lam], {lam, k}]/k! MatrixPower[j4 - lam IdentityMatrix[4], k], {k, 1, 3}]}]`
```

$$
\bigl(X_{\mathcal{J}_4}(\boldsymbol{\alpha}),\; f(\mathcal{J}_4)\bigr) = \left\{\left(
\begin{array}{cccc}
 \text{a0} & 0 & 0 & 0 \\
 \text{a1} & \text{a0} & 0 & 0 \\
 \text{a2} & \text{a1} & \text{a0} & 0 \\
 \text{a3} & \text{a2} & \text{a1} & \text{a0} \\
\end{array}
\right),\left(
\begin{array}{cccc}
 f(\text{lam}) & 0 & 0 & 0 \\
 f'(\text{lam}) & f(\text{lam}) & 0 & 0 \\
 \frac{f''(\text{lam})}{2} & f'(\text{lam}) & f(\text{lam}) & 0 \\
 \frac{1}{6} f^{(3)}(\text{lam}) & \frac{f''(\text{lam})}{2} & f'(\text{lam}) & f(\text{lam}) \\
\end{array}
\right)\right\}
$$

{{< marginnote >}}Canonical Pascal eigenvector matrix $X_{\mathcal{P}_6}(\boldsymbol{e}_0) = \bigl[k!\left\{n \atop k\right\}\bigr]$ built directly by the $M$-space chain {{< eqref "eq:jordan-single" >}}; we bind it to `xP`.{{< /marginnote >}}

```js
const xP = await show`With[{p = Table[Binomial[n, k], {n, 0, 5}, {k, 0, 5}]}, Transpose[NestList[(p - IdentityMatrix[6]) . # &, UnitVector[6, 1], 5]]]`
```

$$
X_{\mathcal{P}_6}(\boldsymbol{e}_0) = \left(
\begin{array}{cccccc}
 1 & 0 & 0 & 0 & 0 & 0 \\
 0 & 1 & 0 & 0 & 0 & 0 \\
 0 & 1 & 2 & 0 & 0 & 0 \\
 0 & 1 & 6 & 6 & 0 & 0 \\
 0 & 1 & 14 & 36 & 24 & 0 \\
 0 & 1 & 30 & 150 & 240 & 120 \\
\end{array}
\right)
$$

{{< marginnote >}}Verifying {{< xref "thm:jordan-pascal" "full" >}}(2) and (4): scaling $X_{\mathcal{P}_6}(\boldsymbol{e}_0)$ on the right by $I_{\text{exp}}^{-1}$ yields $\mathcal{S}_{\text{pure}}$, and conjugating $J_6$ by $I_{\text{exp}}$ yields $I + \log\mathcal{P}_6$.{{< /marginnote >}}

```js
await show`With[{f = DiagonalMatrix[Range[0, 5]!], j6 = IdentityMatrix[6] + Table[If[n == k + 1, 1, 0], {n, 0, 5}, {k, 0, 5}]}, {${xP} . Inverse[f], f . j6 . Inverse[f]}]`
```

$$
\bigl(X_{\mathcal{P}_6}(\boldsymbol{e}_0) I_{\text{exp}}^{-1},\; I_{\text{exp}} J_6 I_{\text{exp}}^{-1}\bigr) = \left\{\left(
\begin{array}{cccccc}
 1 & 0 & 0 & 0 & 0 & 0 \\
 0 & 1 & 0 & 0 & 0 & 0 \\
 0 & 1 & 1 & 0 & 0 & 0 \\
 0 & 1 & 3 & 1 & 0 & 0 \\
 0 & 1 & 7 & 6 & 1 & 0 \\
 0 & 1 & 15 & 25 & 10 & 1 \\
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

{{< marginnote >}}Canonical Catalan eigenvector matrix $X_{\mathcal{C}_6}(\boldsymbol{e}_0)$ built by the single-eigenvalue $M$-space chain and bound to `xC`.{{< /marginnote >}}

```js
const xC = await show`With[{c = Table[If[n >= k, (k + 1) Binomial[2 n - k, n - k]/(n + 1), 0], {n, 0, 5}, {k, 0, 5}]}, Transpose[NestList[(c - IdentityMatrix[6]) . # &, UnitVector[6, 1], 5]]]`
```

$$
X_{\mathcal{C}_6}(\boldsymbol{e}_0) = \left(
\begin{array}{cccccc}
 1 & 0 & 0 & 0 & 0 & 0 \\
 0 & 1 & 0 & 0 & 0 & 0 \\
 0 & 2 & 2 & 0 & 0 & 0 \\
 0 & 5 & 11 & 6 & 0 & 0 \\
 0 & 14 & 52 & 62 & 24 & 0 \\
 0 & 42 & 238 & 470 & 394 & 120 \\
\end{array}
\right)
$$

{{< marginnote >}}Catalan–Pascal similarity matrix $Q_0 = X_{\mathcal{C}_6}(\boldsymbol{e}_0) X_{\mathcal{P}_6}(\boldsymbol{e}_0)^{-1}$ (notice column $1$ matches column $0$ of $\log\mathcal{C}_6$: $0, 1, 1, \frac{3}{2}, \frac{8}{3}, \frac{31}{6}$!) together with exact verification of $Q_0 \mathcal{P}_4^r Q_0^{-1} - \mathcal{C}_4^r = 0$ for symbolic $r$.{{< /marginnote >}}

```js
await show`With[{q0 = ${xC} . Inverse[${xP}], p4 = Table[Binomial[n, k], {n, 0, 3}, {k, 0, 3}], c4 = Table[If[n >= k, (k + 1) Binomial[2 n - k, n - k]/(n + 1), 0], {n, 0, 3}, {k, 0, 3}]}, With[{pr = IdentityMatrix[4] + Sum[Binomial[r, j] MatrixPower[p4 - IdentityMatrix[4], j], {j, 1, 3}], cr = IdentityMatrix[4] + Sum[Binomial[r, j] MatrixPower[c4 - IdentityMatrix[4], j], {j, 1, 3}]}, {q0, Simplify[q0[[1 ;; 4, 1 ;; 4]] . pr . Inverse[q0[[1 ;; 4, 1 ;; 4]]] - cr]}]]`
```

$$
\bigl(Q_0,\; Q_0 \mathcal{P}_4^r Q_0^{-1} - \mathcal{C}_4^r\bigr) = \left\{\left(
\begin{array}{cccccc}
 1 & 0 & 0 & 0 & 0 & 0 \\
 0 & 1 & 0 & 0 & 0 & 0 \\
 0 & 1 & 1 & 0 & 0 & 0 \\
 0 & \frac{3}{2} & \frac{5}{2} & 1 & 0 & 0 \\
 0 & \frac{8}{3} & 6 & \frac{13}{3} & 1 & 0 \\
 0 & \frac{31}{6} & \frac{175}{12} & \frac{89}{6} & \frac{77}{12} & 1 \\
\end{array}
\right),\left(
\begin{array}{cccc}
 0 & 0 & 0 & 0 \\
 0 & 0 & 0 & 0 \\
 0 & 0 & 0 & 0 \\
 0 & 0 & 0 & 0 \\
\end{array}
\right)\right\}
$$

{{< marginnote >}}Ordinary production matrix $P_{Q_0}$ ($5 \times 5$) and residual $\operatorname{diag}(P_{Q_0}) - (H_k)_{k=0}^4 = \mathbf{0}$, confirming {{< eqref "eq:jordan-harmonic" >}}: the harmonic numbers $0, 1, \frac{3}{2}, \frac{11}{6}, \frac{25}{12}$ line the main diagonal.{{< /marginnote >}}

```js
await show`With[{q0 = ${xC} . Inverse[${xP}]}, With[{pq = Inverse[q0][[1 ;; 5, 1 ;; 5]] . q0[[2 ;; 6, 1 ;; 5]]}, {pq, Diagonal[pq] - Table[HarmonicNumber[k], {k, 0, 4}]}]]`
```

$$
\bigl(P_{Q_0},\; \operatorname{diag}(P_{Q_0}) - (H_k)_{k=0}^4\bigr) = \left\{\left(
\begin{array}{ccccc}
 0 & 1 & 0 & 0 & 0 \\
 0 & 1 & 1 & 0 & 0 \\
 0 & \frac{1}{2} & \frac{3}{2} & 1 & 0 \\
 0 & -\frac{1}{12} & \frac{3}{4} & \frac{11}{6} & 1 \\
 0 & -\frac{5}{36} & -\frac{1}{3} & \frac{8}{9} & \frac{25}{12} \\
\end{array}
\right),\{0,0,0,0,0\}\right\}
$$

{{< marginnote >}}Derogatory pure Stirling vs. non-derogatory shifted Stirling: left, $X_{\mathcal{S}_{\text{pure}}}(\mathbf{1}) I_{\text{exp}}^{-1}$ has a zero final column and shifted Bell numbers $B_n - 1 = 0, 0, 1, 4, 14, 51$ in column $1$; right, $X_{\mathcal{S}_6}(\boldsymbol{e}_0)$ is nonsingular with strictly positive diagonal $\frac{k!(k+1)!}{2^k} = 1, 1, 3, 18, 180, 2700$.{{< /marginnote >}}

```js
await show`With[{sp = Table[StirlingS2[n, k], {n, 0, 5}, {k, 0, 5}], ss = Table[StirlingS2[n + 1, k + 1], {n, 0, 5}, {k, 0, 5}], f = DiagonalMatrix[Range[0, 5]!]}, {Transpose[NestList[(sp - IdentityMatrix[6]) . # &, ConstantArray[1, 6], 5]] . Inverse[f], Transpose[NestList[(ss - IdentityMatrix[6]) . # &, UnitVector[6, 1], 5]]}]`
```

$$
\bigl(X_{\mathcal{S}_{\text{pure}}}(\mathbf{1}) I_{\text{exp}}^{-1},\; X_{\mathcal{S}_6}(\boldsymbol{e}_0)\bigr) = \left\{\left(
\begin{array}{cccccc}
 1 & 0 & 0 & 0 & 0 & 0 \\
 1 & 0 & 0 & 0 & 0 & 0 \\
 1 & 1 & 0 & 0 & 0 & 0 \\
 1 & 4 & \frac{3}{2} & 0 & 0 & 0 \\
 1 & 14 & \frac{31}{2} & 3 & 0 & 0 \\
 1 & 51 & \frac{255}{2} & \frac{385}{6} & \frac{15}{2} & 0 \\
\end{array}
\right),\left(
\begin{array}{cccccc}
 1 & 0 & 0 & 0 & 0 & 0 \\
 0 & 1 & 0 & 0 & 0 & 0 \\
 0 & 1 & 3 & 0 & 0 & 0 \\
 0 & 1 & 13 & 18 & 0 & 0 \\
 0 & 1 & 50 & 205 & 180 & 0 \\
 0 & 1 & 201 & 1865 & 4245 & 2700 \\
\end{array}
\right)\right\}
$$

## Beyond the Notebooks {#sec:jordan-beyond}

**Weyr vs. Jordan forms and sensitivity of nilpotent chains.** In exact symbolic arithmetic over $\mathbb{Q}$, Brugnano's $M$-space construction computes exact Jordan bases for arbitrary unipotent Riordan arrays in a single pass of matrix-vector products. In floating-point arithmetic, however, Jordan canonical forms are famously discontinuous: perturbing entry $(0, m - 1)$ of $J_m = I + N$ by $\varepsilon = 10^{-16}$ splits the single multiplicity-$m$ eigenvalue $1$ into $m$ distinct eigenvalues on a circle of radius $\varepsilon^{1/m}$ around $1$.{{< cite "horn2013,higham2008" >}} This is why symbolic algebra (for exact combinatorial identities like {{< eqref "eq:jordan-harmonic" >}}) and unitary Schur decompositions (for numerical matrix functions) complement rather than replace one another.

**Generalizing the harmonic diagonal across the Riordan group.** Our proof of {{< eqref "eq:jordan-harmonic" >}} depended on only two coefficients: $c_1 = 1$ and $c_2 = 1$ in $\log\mathcal{C}_m$. For *any* non-derogatory Bell-subgroup ordinary Riordan array $\mathcal{B} = \mathcal{R}(g(t), t g(t))$ with $g(t) = 1 + g_1 t + g_2 t^2 + \cdots$ ($g_1 \ne 0$), the infinitesimal generator $\dot{g}_0(t) = c_1 t + c_2 t^2 + \cdots$ has $c_1 = g_1$ and $c_2 = g_2 - g_1^2$, and the canonical intertwiner $Q_{\mathcal{B}} = X_{\mathcal{B}}(\boldsymbol{e}_0) X_{\mathcal{P}}(\boldsymbol{e}_0)^{-1}$ carries the scaled harmonic numbers $\frac{c_2}{c_1} H_k = \frac{g_2 - g_1^2}{g_1} H_k$ along the main diagonal of its production matrix ({{< xref "ex:jordan-q0-gen" "full" >}}) — vanishing identically for Pascal ($g_1 = g_2 = 1$, where $Q_{\mathcal{P}} = I$) and yielding the exact unscaled harmonic numbers $H_k$ for Catalan ($g_1 = 1, g_2 = 2$).

## Exercises {#sec:jordan-exercises}

{{< thm kind="exercise" label="ex:jordan-sp-cat" >}}
Let $Q_{\mathcal{S}} := X_{\mathcal{S}_m}(\boldsymbol{e}_0)\, X_{\mathcal{P}_m}(\boldsymbol{e}_0)^{-1}$ be the canonical similarity matrix conjugating $\mathcal{P}_m$ to the shifted Stirling array $\mathcal{S}_m$ ($Q_{\mathcal{S}}\mathcal{P}_m Q_{\mathcal{S}}^{-1} = \mathcal{S}_m$). Compute the diagonal entries $(Q_{\mathcal{S}})_{k,k}$ in closed form, and explain why column $1$ of $Q_{\mathcal{S}}$ again equals column $0$ of $\log\mathcal{S}_m$.
{{< /thm >}}

{{< details summary="Solution" >}}
The diagonal of $X_{\mathcal{P}_m}(\boldsymbol{e}_0)$ is $k!$, while the diagonal of $X_{\mathcal{S}_m}(\boldsymbol{e}_0)$ is the product of the first $k$ subdiagonal entries $\binom{j+2}{2} = \frac{(j+1)(j+2)}{2}$ ($j = 0, \dots, k - 1$), namely $\frac{k!(k+1)!}{2^k}$. Taking the ratio yields

$$
(Q_{\mathcal{S}})_{k,k} = \frac{(k + 1)!}{2^k}, \qquad 0 \le k < m.
$$

Because $Q_{\mathcal{S}}\boldsymbol{e}_0 = \boldsymbol{e}_0$ and $Q_{\mathcal{S}}(\log\mathcal{P}_m) = (\log\mathcal{S}_m) Q_{\mathcal{S}}$, applying both sides to $\boldsymbol{e}_0$ uses $(\log\mathcal{P}_m)\boldsymbol{e}_0 = \boldsymbol{e}_1$ to give $Q_{\mathcal{S}}\boldsymbol{e}_1 = (\log\mathcal{S}_m)\boldsymbol{e}_0 = \bigl(0, 1, -\frac{1}{2}, \frac{1}{2}, -\frac{2}{3}, \frac{11}{12}, \dots\bigr)^T$.
{{< /details >}}

{{< thm kind="exercise" label="ex:jordan-bell-shift" >}}
Prove directly that for the pure Stirling matrix $\mathcal{S}_{\text{pure}} = \bigl[\left\{n \atop k\right\}\bigr]_{0 \le n, k < m}$ and the all-ones seed vector $\mathbf{1} = (1, 1, \dots, 1)^T$, the second column $\boldsymbol{x}_{1,2} = (\mathcal{S}_{\text{pure}} - I)\mathbf{1}$ of $X_{\mathcal{S}_{\text{pure}}}(\mathbf{1})$ has $n$-th entry $B_n - 1$ for every $n \ge 1$ (and $0$ for $n = 0$).
{{< /thm >}}

{{< details summary="Solution" >}}
For $n = 0$, row $0$ of $\mathcal{S}_{\text{pure}} - I$ is identically zero, so $(\boldsymbol{x}_{1,2})_0 = 0$. For $n \ge 1$, the $n$-th row of $\mathcal{S}_{\text{pure}}$ contains $\left\{n \atop k\right\}$ for $0 \le k \le n$ (with $\left\{n \atop 0\right\} = 0$ and $\left\{n \atop n\right\} = 1$). Subtracting $I$ removes the diagonal entry $\left\{n \atop n\right\} = 1$, so summing across row $n$ via $\mathbf{1}$ gives

$$
\bigl((\mathcal{S}_{\text{pure}} - I)\mathbf{1}\bigr)_n = \sum_{k=0}^{n}\left\{n \atop k\right\} - 1 = B_n - 1.
$$
{{< /details >}}

{{< thm kind="exercise" label="ex:jordan-q0-gen" >}}
Let $\mathcal{B}_m = \mathcal{R}(g(t), t g(t))$ be any ordinary Bell-subgroup Riordan array with $g(t) = 1 + g_1 t + g_2 t^2 + \cdots$ ($g_1 \ne 0$), so $\log\mathcal{B}_m$ has entries $(\log\mathcal{B}_m)_{n,j} = (j + 1)c_{n-j}$ with $c_1 = g_1$ and $c_2 = g_2 - g_1^2$. Following the proof of {{< xref "thm:jordan-catpas" "full" >}}(3), show that the canonical similarity matrix $Q_{\mathcal{B}} = X_{\mathcal{B}}(\boldsymbol{e}_0) X_{\mathcal{P}}(\boldsymbol{e}_0)^{-1}$ has $(Q_{\mathcal{B}})_{k,k} = g_1^k$ and production-matrix diagonal $(P_{Q_{\mathcal{B}}})_{k,k} = \frac{c_2}{c_1}\, H_k$ for all $k \ge 0$.
{{< /thm >}}

{{< details summary="Solution" >}}
Since $(\mathcal{B}_m - I)_{j+1,j} = (j + 1)g_1$, we have $(X_{\mathcal{B}}(\boldsymbol{e}_0))_{k,k} = k!\,g_1^k$, so $(Q_{\mathcal{B}})_{k,k} = g_1^k$. Writing $q_k := (Q_{\mathcal{B}})_{k+1,k}/g_1^k$ ($q_0 = 0$) and equating entry $(k + 1, k - 1)$ of $Q_{\mathcal{B}}(\log\mathcal{P}_m) = (\log\mathcal{B}_m) Q_{\mathcal{B}}$ gives

$$
k\, g_1^k q_k = (k c_2)\, g_1^{k-1} + (k + 1) c_1\, g_1^{k-1} q_{k-1}.
$$

Dividing by $g_1^k = c_1 g_1^{k-1}$ yields $k q_k = k(c_2/c_1) + (k + 1) q_{k-1}$, which telescopes to $q_k = \frac{c_2}{c_1}\bigl((k + 1) H_k - k\bigr)$. Finally, the general diagonal production formula $(P_{Q_{\mathcal{B}}})_{k,k} = \frac{(Q_{\mathcal{B}})_{k+1,k}}{(Q_{\mathcal{B}})_{k,k}} - \frac{(Q_{\mathcal{B}})_{k,k-1}}{(Q_{\mathcal{B}})_{k-1,k-1}} = q_k - q_{k-1}$ gives $(P_{Q_{\mathcal{B}}})_{k,k} = \frac{c_2}{c_1} H_k$ for every $k \ge 0$ (recovering $H_k$ for Catalan where $g_1 = 1, g_2 = 2, c_2/c_1 = 1$, and $0$ for Pascal where $g_1 = g_2 = 1, c_2 = 0$).
{{< /details >}}
