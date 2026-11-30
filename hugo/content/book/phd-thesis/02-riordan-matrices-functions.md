---
title: "Functions and Jordan Canonical Forms of Riordan Matrices"
weight: 20
label: "ch:Riordan-matrices-function"
---

This chapter is an extended version of the recently published paper{{< cite "MERLINI2019177" >}} which collects results about Riordan arrays in the framework of *matrix functions*; actually, the following methodology applies to any square matrix $m\times m$ with *exactly one* eigenvalue $\lambda$ of *algebraic* multiplicity $m \in\mathbb{N}$. Generalized Lagrange bases are used to construct Hermite polynomials that interpolate a family of functions; moreover, we show a parallel application of such functions via Jordan canonical forms and case studies are given.

## Introduction {#sec:matrices:functions:introduction}

This work started as an educational effort to construct a practical framework that allows us to lift a scalar function $f: \mathbb{R}\rightarrow\mathbb{R}$ to a matrix function $g_{f}: \mathbb{R}^{m\times m}\rightarrow\mathbb{R}^{m\times m}, m\in\mathbb{N}$. Although many books{{< cite "Gantmacher1959,GL1996,HJ1991,LT1985" >}} study this argument, our approach is in the spirit of{{< cite "Higham2008" >}}, thus it does not include elementwise operations, functions producing a scalar result (such as the trace, the determinant, the spectral radius, the condition number), or matrix transformations (such as the transpose, the adjugate, the slice of a submatrix).

We provide two equivalent characterizations of the lifting process: let $f$ be the function to be applied to a square matrix $A$, then the former is based on $A$'s eigenvalues, its *algebraic* multiplicities and $f$'s derivatives, according to{{< cite "RUNCKEL1983161,VERDESTAR2005285" >}}; the latter is based on $A$'s *Jordan Canonical Form*, an established approach to apply a function to a matrix.

We restrict ourselves to a class of matrices belonging to the *Riordan group*{{< cite "MRSV97,SHAPIRO1991229,SPRUGNOLI1994267,HE201515" >}}, namely lower triangular infinite matrices that can be also manipulated algebraically using generating functions. Riordan arrays are powerful tools in combinatorics and in the analysis of algorithms, but here we focus on common properties arising from their structure to build polynomials interpolating desired functions; in fact, each minor $m\times m$ of a Riordan array $\mathcal{R}$ shares the *same and unique* eigenvalue $\lambda_{1}$ with algebraic multiplicity $m$.

We report application of a class of differentiable functions to the matrices of binomial coefficients, Catalan and Stirling numbers; for example, starting with $8 \times 8$ minors of the Pascal and Catalan triangles

$$
\mathcal{P}_{8}=\begin{bmatrix}1 &   &   &   &   &   &   &  \\1 & 1 &   &   &   &   &   &  \\1 & 2 & 1 &   &   &   &   &  \\1 & 3 & 3 & 1 &   &   &   &  \\1 & 4 & 6 & 4 & 1 &   &   &  \\1 & 5 & 10 & 10 & 5 & 1 &   &  \\1 & 6 & 15 & 20 & 15 & 6 & 1 &  \\1 & 7 & 21 & 35 & 35 & 21 & 7 & 1\end{bmatrix}
\quad\text{and}\quad
$$

$$
\mathcal{C}_{8}=\begin{bmatrix}1 &   &   &   &   &   &   &  \\1 & 1 &   &   &   &   &   &  \\2 & 2 & 1 &   &   &   &   &  \\5 & 5 & 3 & 1 &   &   &   &  \\14 & 14 & 9 & 4 & 1 &   &   &  \\42 & 42 & 28 & 14 & 5 & 1 &   &  \\132 & 132 & 90 & 48 & 20 & 6 & 1 &  \\429 & 429 & 297 & 165 & 75 & 27 & 7 & 1\end{bmatrix}
$$

respectively, which are two of the most commonly known Riordan arrays, we find matrices

$$
\sqrt[3]{\mathcal{P}_{8}}= \begin{bmatrix}1 &  &  &  &  &  &  & \\\frac{1}{3} & 1 &  &  &  &  &  & \\\frac{1}{9} & \frac{2}{3} & 1 &  &  &  &  & \\\frac{1}{27} & \frac{1}{3} & 1 & 1 &  &  &  & \\\frac{1}{81} & \frac{4}{27} & \frac{2}{3} & \frac{4}{3} & 1 &  &  & \\\frac{1}{243} & \frac{5}{81} & \frac{10}{27} & \frac{10}{9} & \frac{5}{3} & 1 &  & \\\frac{1}{729} & \frac{2}{81} & \frac{5}{27} & \frac{20}{27} & \frac{5}{3} & 2 & 1 & \\\frac{1}{2187} & \frac{7}{729} & \frac{7}{81} & \frac{35}{81} & \frac{35}{27} & \frac{7}{3} & \frac{7}{3} & 1\end{bmatrix}
\quad\text{and}\quad
$$

$$
e^{\mathcal{C}_{8}} = e \begin{bmatrix}1 &   &   &   &   &   &   &  \\1 & 1 &   &   &   &   &   &  \\3 & 2 & 1 &   &   &   &   &  \\\frac{23}{2} & 8 & 3 & 1 &   &   &   &  \\\frac{154}{3} & 37 & 15 & 4 & 1 &   &   &  \\\frac{1027}{4} & \frac{572}{3} & \frac{163}{2} & 24 & 5 & 1 &   &  \\\frac{7046}{5} & \frac{6439}{6} & 478 & 150 & 35 & 6 & 1 &  \\\frac{502481}{60} & \frac{390899}{60} & \frac{12005}{4} & \frac{2965}{3} & \frac{495}{2} & 48 & 7 & 1\end{bmatrix}
$$

such that $\sqrt[3]{\mathcal{P}_8} \cdot \sqrt[3]{\mathcal{P}_8} \cdot \sqrt[3]{\mathcal{P}_8} =\mathcal{P}_8$ and $L_{8}\left({e^{\mathcal{C}_{8}}}\right) = \mathcal{C}_{8}$, where

$$
{L_{ 8 }}{\left (z \right )} = \frac{z^{7}}{7 e^{7}} - \frac{7 z^{6}}{6 e^{6}} + \frac{21 z^{5}}{5 e^{5}} - \frac{35 z^{4}}{4 e^{4}} + \frac{35 z^{3}}{3 e^{3}} - \frac{21 z^{2}}{2 e^{2}} + \frac{7 z}{e} - \frac{223}{140}
$$

is a polynomial that interpolates the $\log$ function; moreover, matrices $\sin(\mathcal{P}_8)$ and $\cos(\mathcal{P}_8)$ satisfying the classic identity

$$
\sin(\mathcal{P}_8)\cdot \sin(\mathcal{P}_8)+ \cos(\mathcal{P}_8)\cdot \cos(\mathcal{P}_8)=I_{8}, \label{eq:matrices:functions:sin:cos:identity}
$$

where $I$ is the identity matrix, the $r$-th power with $r\in\mathbb{Q}$ and the $\log$ functions are studied in details.

Moreover, we show how to build matrices $X$ and $Y$ to factor pairs of Riordan matrices $\mathcal{A}$ and $\mathcal{B}$ in Jordan canonical forms $\mathcal{A}\,X=X\,J$ and $\mathcal{B}\,Y=Y\,J$ respectively, both sharing matrix $J$ which has a simple and interesting structure. First, we study the application of a function $f$ to matrix $J$ to ease the computation of $f(\mathcal{A})$ and $f(\mathcal{B})$; second, we prove that it is always possible to write a Riordan array $\mathcal{A}$ as a linear transformation of any other Riordan array $\mathcal{B}$ by means of matrices $X$ and $Y$ appearing in their Jordan canonical forms (in particular, there are *uncountably many* such transformations since $X$ and $Y$ are defined on top of arbitrary vectors $\boldsymbol{v},\boldsymbol{w}\in\mathbb{R}^{m}$).

Finally, to compare and contrast the study of a matrix with a single eigenvalue with the study of a matrix with at least two different eigenvalues, we show an example concerning the Fibonacci numbers' generator matrix. All theorems and facts have been tested and confirmed by reproducible artifacts using a symbolic module on top of the Python programming language, fully available online in{{< cite "MN:simulation:method:repo" >}}.

## Basic definitions and notations

Let $A\in\mathbb{R}^{m\times m}$ be a matrix and denote with $\sigma(A)$ the spectrum of $A$, namely the set of $A$'s eigenvalues $\sigma(A) = \left\lbrace \lambda_{i}: A\boldsymbol{v}_{i}=\lambda_{i}\boldsymbol{v}_{i}, \boldsymbol{v}_{i}\in\mathbb{R}^{m}\right\rbrace$ with corresponding multiplicities $m_{i}$ such that $\sum_{i=1}^{\nu}{m_{i}}=m$.

Let $\nu=\left|\sigma(A)\right|$ and define the *characteristic polynomial* $p(\lambda)=\det{\left(A-\lambda I\right)}=\prod_{i=1}^{\nu}{(\lambda - \lambda_{i})^{m_{i}}}$ of matrix $A$. The degree of $p$ is $m$ and any polynomial $h$ of degree greater than $m$ can be divided as $h(\lambda) = q(\lambda)p(\lambda)+r(\lambda)$ where $\deg{r(\lambda) < m}$; by the Cayley-Hamilton theorem $p(A)=O$ where $O$ is the zero matrix, therefore $h(A) = r(A)$ holds, namely polynomials $h$ and $r$ (possibly of *different degrees*) yield the same matrix when applied to $A$. Moreover, $\displaystyle \left. \frac{\partial^{(j)}{p}}{\partial{\lambda}^{j}} \right|_{\lambda=\lambda_{i}}=0$ implies

$$
\left.\frac{\partial^{(j)}\left(h(\lambda) - r(\lambda)\right)}{\partial\lambda^{j}}\right|_{\lambda=\lambda_{i}} =
\left.\frac{\partial^{(j)}\left(q(\lambda)p(\lambda)\right)}{\partial\lambda^{j}}\right|_{\lambda=\lambda_{i}} = 0,
$$

so polynomials $h$ and $r$ satisfy $h(A)=r(A)$ if and only if

$$
\left.\frac{\partial^{(j)}h}{\partial\lambda^{j}}=\frac{\partial^{(j)}r}{\partial\lambda^{j}}\right|_{\lambda=\lambda_{i}},
\quad
\begin{array}{l}
i\in \lbrace 1, \ldots, \nu \rbrace \\
j \in \lbrace 0, \ldots, m_{i}-1 \rbrace
\end{array};
$$

in words, *polynomials* $h$ *and* $r$ *take the same values on* $\sigma(A)$.

Let $f:\mathbb{R}\rightarrow \mathbb{R}$ be a function on the formal variable $z$; we say that $f$ *is defined on $\sigma(A)$* if exists

$$
\left. \frac{\partial^{(j)}{f}}{\partial{z}^{j}} \right|_{z=\lambda_{i}},
\quad
\begin{array}{l}
i\in \lbrace 1, \ldots, \nu \rbrace \\
j \in \lbrace 0, \ldots, m_{i}-1 \rbrace
\end{array}.
$$

Given a function $f$ defined on $\sigma(A)$, a polynomial $g$ can be defined such that $f$ and $g$ take the same values on $\sigma(A)$; in particular, $g$ can be written using the base of *generalized Lagrange polynomials* $\Phi_{i,j}\in \prod_{m-1}$, where $\prod_{r}$ denotes the set of polynomials of degree $r\in\mathbb{N}$. Coefficients of each polynomial $\Phi_{i,j}$ are implicitly defined to be the solutions of the system with $m$ constraints

$$
\left. \frac{\partial^{(r-1)}{\Phi_{i,j}}}{\partial{z}^{r-1}} \right|_{z=\lambda_{l}} = \delta_{i,l}\delta_{j,r},
\quad
\begin{array}{l}
l\in \lbrace 1, \ldots, \nu \rbrace \\
r \in \lbrace 1, \ldots, m_{l} \rbrace
\end{array}, \label{eq:Phi-polys-defining-constraints}
$$

$\delta$ being the Kroneker delta, defined as $\delta_{i,j}=1$ if and only if $i=j$, otherwise $0$; finally, polynomial $g$ is called an *Hermite interpolating polynomial* and is formally defined as

$$
g(z) = \sum_{i=1}^{\nu}{\sum_{j=1}^{m_{i}}{ \left.
\frac{\partial^{(j-1)}{f}}{\partial{z}^{j-1}} \right|_{z=\lambda_{i}}\Phi_{i,j}(z) }}. \label{eq:Hermite-interpolating-polynomial}
$$

{{< remark >}}

Observe that if $m_{i}=1$ for all $i\in\lbrace 1, \ldots, \nu\rbrace$ then $m=\nu$ and polynomials $\Phi_{i,1}$ reduce to the usual Lagrange base; let $\nu=4$, then polynomials $\Phi_{i,1},\Phi_{i,2},\Phi_{i,3},\Phi_{i,4} \in\prod_{3}$ defined as

$$
\begin{aligned}
\Phi_{ 1, 1 }{\left (z \right )} &= \frac{\left(z - \lambda_{2}\right) \left(z - \lambda_{3}\right) \left(z - \lambda_{4}\right)}{\left(\lambda_{1} - \lambda_{2}\right) \left(\lambda_{1} - \lambda_{3}\right) \left(\lambda_{1} - \lambda_{4}\right)}, \\
\Phi_{ 2, 1 }{\left (z \right )} &= - \frac{\left(z - \lambda_{1}\right) \left(z - \lambda_{3}\right) \left(z - \lambda_{4}\right)}{\left(\lambda_{1} - \lambda_{2}\right) \left(\lambda_{2} - \lambda_{3}\right) \left(\lambda_{2} - \lambda_{4}\right)}, \\
\Phi_{ 3, 1 }{\left (z \right )} &= \frac{\left(z - \lambda_{1}\right) \left(z - \lambda_{2}\right) \left(z - \lambda_{4}\right)}{\left(\lambda_{1} - \lambda_{3}\right) \left(\lambda_{2} - \lambda_{3}\right) \left(\lambda_{3} - \lambda_{4}\right)}\quad\text{and} \\
\Phi_{ 4, 1 }{\left (z \right )} &= - \frac{\left(z - \lambda_{1}\right) \left(z - \lambda_{2}\right) \left(z - \lambda_{3}\right)}{\left(\lambda_{1} - \lambda_{4}\right) \left(\lambda_{2} - \lambda_{4}\right) \left(\lambda_{3} - \lambda_{4}\right)}
\end{aligned}
$$

are a Lagrange base with respect to eigenvalues $\lambda_{1}, \lambda_{2},\lambda_{3}$ and $\lambda_{4}$, respectively. On the other hand, if $\nu=1$ then there is only one eigenvalue $\lambda_{1}$ with algebraic multiplicity $m_{1}=m$; let $m=8$, then polynomials $\Phi_{1,1},\Phi_{1,2},\Phi_{1,3},\Phi_{1,4},\Phi_{1,5},\Phi_{1,6},\Phi_{1,7},\Phi_{1,8}\in\prod_{7}$ defined as

$$
\begin{array}{c}
\Phi_{ 1, 1 }{\left (z \right )} = 1, \\
\Phi_{ 1, 2 }{\left (z \right )} = z - \lambda_{1}, \\
\Phi_{ 1, 3 }{\left (z \right )} = \frac{z^{2}}{2} - z \lambda_{1} + \frac{\lambda_{1}^{2}}{2},\\
\Phi_{ 1, 4 }{\left (z \right )} = \frac{z^{3}}{6} - \frac{z^{2} \lambda_{1}}{2} + \frac{z \lambda_{1}^{2}}{2} - \frac{\lambda_{1}^{3}}{6}, \\
\Phi_{ 1, 5 }{\left (z \right )} = \frac{z^{4}}{24} - \frac{z^{3} \lambda_{1}}{6} + \frac{z^{2} \lambda_{1}^{2}}{4} - \frac{z \lambda_{1}^{3}}{6} + \frac{\lambda_{1}^{4}}{24}, \\
\Phi_{ 1, 6 }{\left (z \right )} = \frac{z^{5}}{120} - \frac{z^{4} \lambda_{1}}{24} + \frac{z^{3} \lambda_{1}^{2}}{12} - \frac{z^{2} \lambda_{1}^{3}}{12} + \frac{z \lambda_{1}^{4}}{24} - \frac{\lambda_{1}^{5}}{120}, \\
\Phi_{ 1, 7 }{\left (z \right )} = \frac{z^{6}}{720} - \frac{z^{5} \lambda_{1}}{120} + \frac{z^{4} \lambda_{1}^{2}}{48} - \frac{z^{3} \lambda_{1}^{3}}{36} + \frac{z^{2} \lambda_{1}^{4}}{48} - \frac{z \lambda_{1}^{5}}{120} + \frac{\lambda_{1}^{6}}{720}, \\
\Phi_{ 1, 8 }{\left (z \right )} = \frac{z^{7}}{5040} - \frac{z^{6} \lambda_{1}}{720} + \frac{z^{5} \lambda_{1}^{2}}{240} - \frac{z^{4} \lambda_{1}^{3}}{144} + \frac{z^{3} \lambda_{1}^{4}}{144} - \frac{z^{2} \lambda_{1}^{5}}{240} + \frac{z \lambda_{1}^{6}}{720} - \frac{\lambda_{1}^{7}}{5040}
\end{array} \label{eq:generalized-Lagrange-base}
$$

are a *generalized* Lagrange base with respect to the *unique* eigenvalue $\lambda_{1}$.

{{< /remark >}}

Now we apply this framework to the Riordan group.

## Riordan matrices

From here on, $\mathcal{R}_{m}\in\mathbb{R}^{m\times m}$ denotes a *finite Riordan matrix*, namely a chunk of the infinite matrix $\mathcal{R}$ composed of the first $m$ rows and the first $m$ columns, see{{< cite "LUZON2016239" >}} for a study of finite Riordan matrices. Due to its triangular shape, $\mathcal{R}_{m}$ admits the characteristic polynomial $p(\lambda) = \det{\left(\mathcal{R}_{m}-\lambda\,I_{m} \right)} = \left(\lambda_{1}-\lambda \right)^{m}$, so $\sigma(\mathcal{R}_{m})= \lbrace \lambda_{1} \rbrace$ entails $\nu=1$ and eigenvalue $\lambda_{1}$ gets multiplicity $m_{1}=m$; usually, functions $d$ and $h$ satisfy $d(0)=1$ and $h'(0)=1$ respectively, therefore $\lambda_{1}=1$. We relax the condition $\lambda_{1}=1$ in order to use $\lambda_{1}$ as a pure symbol to spot structures with respect to $\lambda_{1}$ and, lately, perform the substitution to specialize non-ground terms.

{{< lemma >}}

Let $\mathcal{R}$ be a Riordan array and $m_{1}\in\mathbb{N}$, then a base of *generalized Lagrange polynomials* $\Phi_{1,j}\in\prod_{m_1-1}$ for the finite Riordan matrix $\mathcal{R}_{m_{1}}$ is

$$
\Phi_{1,j}(z) = \frac{\left(z-\lambda_{1}\right)^{j-1}}{(j-1)!},
\quad j\in \lbrace 1,\ldots, m_{1} \rbrace. \label{eq:generalized-Lagrange-polynomials-RA}
$$

{{< /lemma >}}

{{< proof >}}

Reasoning on Equation {{< eqref "eq:generalized-Lagrange-base" >}} we write polynomials $\Phi_{i,j}$ in matrix notation

$$
\begin{bmatrix}1 &  &  &  &  &  &  & \\- \lambda_{1} & 1 &  &  &  &  &  & \\\frac{\lambda_{1}^{2}}{2} & - \lambda_{1} & 1 &  &  &  &  & \\- \frac{\lambda_{1}^{3}}{6} & \frac{\lambda_{1}^{2}}{2} & - \lambda_{1} & 1 &  &  &  & \\\frac{\lambda_{1}^{4}}{24} & - \frac{\lambda_{1}^{3}}{6} & \frac{\lambda_{1}^{2}}{2} & - \lambda_{1} & 1 &  &  & \\- \frac{\lambda_{1}^{5}}{120} & \frac{\lambda_{1}^{4}}{24} & - \frac{\lambda_{1}^{3}}{6} & \frac{\lambda_{1}^{2}}{2} & - \lambda_{1} & 1 &  & \\\frac{\lambda_{1}^{6}}{720} & - \frac{\lambda_{1}^{5}}{120} & \frac{\lambda_{1}^{4}}{24} & - \frac{\lambda_{1}^{3}}{6} & \frac{\lambda_{1}^{2}}{2} & - \lambda_{1} & 1 & \\- \frac{\lambda_{1}^{7}}{5040} & \frac{\lambda_{1}^{6}}{720} & - \frac{\lambda_{1}^{5}}{120} & \frac{\lambda_{1}^{4}}{24} & - \frac{\lambda_{1}^{3}}{6} & \frac{\lambda_{1}^{2}}{2} & - \lambda_{1} & 1 \\ \vdots & \vdots & \vdots & \vdots & \vdots & \vdots & \vdots & \vdots & \ddots  \end{bmatrix} \begin{bmatrix}1\\z\\\frac{z^{2}}{2!}\\\frac{z^{3}}{3!}\\\frac{z^{4}}{4!}\\\frac{z^{5}}{5!}\\\frac{z^{6}}{6!}\\\frac{z^{7}}{7!}\\\vdots\end{bmatrix} = \begin{bmatrix}\phi_{ 1, 1 }{\left (z \right )}\\\phi_{ 1, 2 }{\left (z \right )}\\\phi_{ 1, 3 }{\left (z \right )}\\\phi_{ 1, 4 }{\left (z \right )}\\\phi_{ 1, 5 }{\left (z \right )}\\\phi_{ 1, 6 }{\left (z \right )}\\\phi_{ 1, 7 }{\left (z \right )}\\\phi_{ 1, 8 }{\left (z \right )}\\\vdots\end{bmatrix} \label{eq:Ez-product}
$$

where the generic coefficient $d_{n,k}$ has the closed form

$$
d_{n,k} = \frac{\left(-\lambda_{1}\right)^{n-k}}{\left(n-k\right)!},\quad k\leq n;
$$

therefore, we define

$$
\begin{aligned}
\Phi_{1,j}(z) &= \sum_{k=0}^{j-1}{\frac{(-\lambda_{1})^{j-1-k}}{(j-1-k)!}\frac{z^{k}}{k!}}\\
&= \frac{1}{(j-1)!}\sum_{k=0}^{j-1}{{ {j-1}\choose{k} }{z^{k}}{(-\lambda_{1})^{j-1-k}}}
= \frac{\left(z-\lambda_{1}\right)^{j-1}}{(j-1)!}
\end{aligned}
$$

which are required to satisfy the set of constraints

$$
\left.  \frac{\partial^{(r-1)}{\Phi_{1,j}}}{\partial{z}} \right|_{z=\lambda_{1}} =
\delta_{j,r}\quad\text{where}\quad r \in \lbrace 1, \ldots, m_{1} \rbrace ,
$$

obtained by instantiating Equation {{< eqref "eq:Phi-polys-defining-constraints" >}}. We proceed by cases, (i) if $j<r$ then it holds because the derivative vanishes, (ii) if $j=r$ then it holds because the derivative equals $1$; otherwise, (iii) if $j>r$ then

$$
\left. \frac{\partial^{(r-1)}{\Phi_{1,j}}}{\partial{z}^{r-1}}
\right|_{z=\lambda_{1}} =
\left. \frac{(r-1)!}{(j-1)!}(z-\lambda_{1})^{j-r}
\right|_{z=\lambda_{1}} = 0
$$

as required.

{{< /proof >}}

Observing that the outer sum in Equation {{< eqref "eq:Hermite-interpolating-polynomial" >}} does exactly *one* iteration because $\nu=1$ and by using polynomials in Equation {{< eqref "eq:generalized-Lagrange-polynomials-RA" >}} we state the following

{{< theorem label="thm:Hermite-interpolating-polynomial-Riordan" >}}

Let $\mathcal{R}$ be a Riordan array, $m\in\mathbb{N}$ and $f: \mathbb{R}\rightarrow\mathbb{R}$; then the polynomial

$$
g_{m}(z) = {\sum_{j=1}^{m}{ \left.
\frac{\partial^{(j-1)}{f}}{\partial{z}^{j-1}} \right|_{z=\lambda_{1}}}}
\frac{\left(z-\lambda_{1}\right)^{j-1}}{(j-1)!} \label{eq:Hermite-interpolating-polynomial-RA}
$$

is a Hermite interpolating polynomial of function $f$ defined on $\sigma\left(\mathcal{R}_{m}\right)$.

{{< /theorem >}}

{{< remark >}}

For *any* Riordan array $\mathcal{R}$, the polynomial

$$
\begin{aligned}
g_{8}{\left (z \right )}
&= \frac{1}{5040} \left.\frac{d^{7}}{d z^{7}}  f{\left (z \right )}\right|_{z=1} z^{7}\\
&+ \left. \left(\frac{1}{720} \frac{d^{6}}{d z^{6}}  f{\left (z \right )} - \frac{1}{720} \frac{d^{7}}{d z^{7}}  f{\left (z \right )}\right)\right|_{z=1} z^{6} \\
&+ \left. \left(\frac{1}{120} \frac{d^{5}}{d z^{5}}  f{\left (z \right )} - \frac{1}{120} \frac{d^{6}}{d z^{6}}  f{\left (z \right )} + \frac{1}{240} \frac{d^{7}}{d z^{7}}  f{\left (z \right )}\right)\right|_{z=1} z^{5}\\
&+ \left. \left(\frac{1}{24} \frac{d^{4}}{d z^{4}}  f{\left (z \right )} - \frac{1}{24} \frac{d^{5}}{d z^{5}}  f{\left (z \right )} + \frac{1}{48} \frac{d^{6}}{d z^{6}}  f{\left (z \right )} - \frac{1}{144} \frac{d^{7}}{d z^{7}}  f{\left (z \right )}\right)\right|_{z=1} z^{4}\\
&+ \left. \left(\frac{1}{6} \frac{d^{3}}{d z^{3}}  f{\left (z \right )} - \frac{1}{6} \frac{d^{4}}{d z^{4}}  f{\left (z \right )} + \frac{1}{12} \frac{d^{5}}{d z^{5}}  f{\left (z \right )} - \frac{1}{36} \frac{d^{6}}{d z^{6}}  f{\left (z \right )} + \frac{1}{144} \frac{d^{7}}{d z^{7}}  f{\left (z \right )}\right)\right|_{z=1} z^{3}\\
&+ \left. \left(\frac{1}{2} \frac{d^{2}}{d z^{2}}  f{\left (z \right )} - \frac{1}{2} \frac{d^{3}}{d z^{3}}  f{\left (z \right )} + \frac{1}{4} \frac{d^{4}}{d z^{4}}  f{\left (z \right )} - \frac{1}{12} \frac{d^{5}}{d z^{5}}  f{\left (z \right )} + \frac{1}{48} \frac{d^{6}}{d z^{6}}  f{\left (z \right )} - \frac{1}{240} \frac{d^{7}}{d z^{7}}  f{\left (z \right )}\right)\right|_{z=1} z^{2}\\
&+ \left. \left(\frac{d}{d z} f{\left (z \right )} - \frac{d^{2}}{d z^{2}}  f{\left (z \right )} + \frac{1}{2} \frac{d^{3}}{d z^{3}}  f{\left (z \right )} - \frac{1}{6} \frac{d^{4}}{d z^{4}}  f{\left (z \right )} + \frac{1}{24} \frac{d^{5}}{d z^{5}}  f{\left (z \right )} - \frac{1}{120} \frac{d^{6}}{d z^{6}}  f{\left (z \right )} + \frac{1}{720} \frac{d^{7}}{d z^{7}}  f{\left (z \right )}\right)\right|_{z=1} z\\
&+ \left. \left(f{\left (z \right )} - \frac{d}{d z} f{\left (z \right )} + \frac{1}{2} \frac{d^{2}}{d z^{2}}  f{\left (z \right )} - \frac{1}{6} \frac{d^{3}}{d z^{3}}  f{\left (z \right )} + \frac{1}{24} \frac{d^{4}}{d z^{4}}  f{\left (z \right )} - \frac{1}{120} \frac{d^{5}}{d z^{5}}  f{\left (z \right )} + \frac{1}{720} \frac{d^{6}}{d z^{6}}  f{\left (z \right )} - \frac{1}{5040} \frac{d^{7}}{d z^{7}}  f{\left (z \right )}\right)\right|_{z=1}
\end{aligned}
$$

interpolates a function $f$ defined on $\sigma(\mathcal{R}_{8})$.

{{< /remark >}}

## Functions and polynomials

In this section we instantiate the abstract framework just described to functions

$$
\begin{aligned}
f(z)&=z^{r},\,{f(z)=\frac{1}{z}},\,{f(z)=\sqrt{z}},\,{f(z)=e^{\alpha z}},\\
f(z)&=\log\,{z},\,f(z)=\sin\,{z}\quad\text{and}\quad f(z)=\cos\,{z},
\end{aligned}
$$

where $r,\alpha\in\mathbb{R}$; in parallel, we construct and show corresponding Hermite interpolating polynomials in a sequence of theorems, respectively. From now on, we use $m$ and $\lambda$ instead of $m_{1}$ and $\lambda_{1}$ to simplify the notation; moreover, we instantiate $\lambda=1$ which is the natural eigenvalue for Riordan arrays.

We start by generalizing the $r$-th power $A^{r}$, usually carried out as $\underbrace{A\cdots A}_{r\text{ times}}$, to *rational* powers $r\in\mathbb{Q}$.

{{< theorem label="thm:pow-Hermite-interpolating-poly-implicit" >}}

Let $f(z)=z^{r}$, where $r\in\mathbb{Q}$, and $\mathcal{R}$ be a Riordan array; then

$$
\begin{aligned}
P_{m}(z) &= \sum_{j=0}^{m-1}{\binom{r}{j}}{(z-1)^{j} }
\quad\text{and, explicitly,}\\
P_{m}(z) &= \sum_{k=0}^{m-1}{\left(\sum_{j=k}^{m-1}{(-1)^{j}{{r}\choose{j}}{{j}\choose{k}}}\right)(-z)^{k}}
\end{aligned} \label{eq:pow-Hermite-interpolating-poly}
$$

are both Hermite interpolating polynomials of the $r$-th power function for the minor $\mathcal{R}_{m}, m\in\mathbb{N}$.

{{< /theorem >}}

{{< proof >}}

The closed form of the $j$-th derivative of function $f$ is

$$
\frac{\partial^{(j)}{f}(z)}{\partial{z}} = (r)_{(j)} z^{r-j}, \quad j\in\mathbb{N}
$$

where $(r)_{(j)} = r(r-1)\cdots(r-j+1)$ denotes the falling factorial; therefore,

$$
\begin{aligned}
P_{m}(z)  &= \sum_{j=1}^{m}{ \left. (r)_{(j-1)} z^{r-j+1} \right|_{z=1}\Phi_{1,j}(z)} \\
&= \sum_{j=1}^{m}{\frac{(r)_{(j-1)}}{(j-1)_{(j-1)}}\left(z-\lambda_{1}\right)^{j-1}}
= \sum_{j=0}^{m-1}{{r \choose j}\left(z-\lambda_{1}\right)^{j}}
\end{aligned}
$$

restoring $\lambda_{1}=1$ proves the first identity. On the other hand,

$$
\begin{aligned}
P_{m}(z)  &= \sum_{j=1}^{m}{\sum_{k=0}^{j-1}{\frac{(r)_{(j-1)}}{(j-1)_{(j-1)}}\frac{(j-1)!(-1)^{j-1-k}}{(j-1-k)!}\frac{z^{k}}{k!}}}\\
&= \sum_{j=1}^{m}{\sum_{k=0}^{j-1}{(-1)^{j-1}{{r}\choose{j-1}}{{j-1}\choose{k}}(-z)^{k}}} \\
&= \sum_{k=0}^{m-1}{\left(\sum_{j=k+1}^{m}{(-1)^{j-1}{{r}\choose{j-1}}{{j-1}\choose{k}}}\right)(-z)^{k}}\\
&= \sum_{k=0}^{m-1}{\left(\sum_{j=k}^{m-1}{(-1)^{j}{{r}\choose{j}}{{j}\choose{k}}}\right)(-z)^{k}}
\end{aligned}
$$

proves the explicit one.

{{< /proof >}}

Instantiation $r=-1$ in the previous theorem yields a Hermite interpolating polynomial for the inverse function which, in the explicit form, reduces to a binomial transform.

{{< theorem label="thm:inverse-Hermite-interpolating-poly-implicit" >}}

Let $f(z)=\frac{1}{z}$ and $\mathcal{R}$ be a Riordan array; then

$$
\begin{aligned}
I_{m}(z) &= \sum_{j=0}^{m-1}{(-1)^{j}\,\left(z-1\right)^{j}} \quad\text{and, explicitly,}\\
I_{m}(z) &= \sum_{k=0}^{m-1}{{ {m}\choose{k+1}}(-z)^{k}}
\end{aligned} \label{eq:inverse-Hermite-interpolating-poly}
$$

are both Hermite interpolating polynomials of the inverse function for the minor $\mathcal{R}_{m}, m\in\mathbb{N}$.

{{< /theorem >}}

{{< proof >}}

The closed form of the $j$-th derivative of function $f$ is

$$
\frac{\partial^{(j)}{f}(z)}{\partial{z}^{j}} = \frac{(-1)^{j}j!}{z^{j+1}},\quad j\in\mathbb{N};
$$

therefore, restoring $\lambda_{1}=1$ in

$$
\begin{aligned}
I_{m}(z) &= \sum_{j=1}^{m}{ \left. \frac{(-1)^{j-1}(j-1)!}{z^{j}} \right|_{z=1}\Phi_{1,j}(z)} \\
&= \sum_{j=1}^{m}{(-1)^{j-1}\left(z-\lambda_{1}\right)^{j-1}}
= \sum_{j=0}^{m-1}{(-1)^{j}\left(z-\lambda_{1}\right)^{j}}
\end{aligned}
$$

proves the first identity. On the other hand, in

$$
\begin{aligned}
I_{m}(z)  &= \sum_{j=1}^{m}{\sum_{k=0}^{j-1}{{{j-1}\choose{k}}(-z)^{k}}} \\
&= \sum_{k=0}^{m-1}{\left(\sum_{j=k+1}^{m}{{{j-1}\choose{k}}}\right)(-z)^{k}} \\
&= \sum_{k=0}^{m-1}{\left(\sum_{j=k}^{m-1}{{{j}\choose{k}}}\right)(-z)^{k}}
\end{aligned}
$$

the inner sum admits the closed expression ${{m}\choose{k+1}}$, proving the explicit one.

{{< /proof >}}

Instantiation $r=\frac{1}{2}$ yields the interpolation of the square root function, we report its derivation for completeness.

{{< theorem label="thm:sqrt-Hermite-interpolating-poly-implicit" >}}

Let $f(z)=\sqrt{z}$ and $\mathcal{R}$ be a Riordan array and ${\frac{1}{2}\choose {j}} = \frac{(-1)^{j-1}}{4^{j}(2j-1)}{ {2j}\choose{j} }$; then,

$$
\begin{aligned}
R_{m}(z) &= \sum_{j=0}^{m-1}{{\frac{1}{2} \choose j}\left(z-1\right)^{j}}
\quad\text{and, explicitly,}\\
R_{m}(z) &= \sum_{k=0}^{m-1}{\left(\sum_{j=k}^{m-1}{(-1)^{j}{{\frac{1}{2}}\choose{j}}{{j}\choose{k}}}\right)(-z)^{k}}
\end{aligned} \label{eq:sqrt-Hermite-interpolating-poly}
$$

are both Hermite interpolating polynomials of the square root function for the minor $\mathcal{R}_{m}, m\in\mathbb{N}$.

{{< /theorem >}}

{{< proof >}}

The closed form of the $j$-th derivative of function $f$ is

$$
\frac{\partial^{(j)}{f}(z)}{\partial{z}^{j}} =\frac{(-1)^{j-1}}{2}\frac{(j-1)!}{4^{j-1}}{{2(j-1)}\choose{j-1}}\frac{1}{z^{\frac{2(j-1)+1}{2}}}, \quad 0 < j \in\mathbb{N};
$$

therefore, first observing that $f(1)\Phi_{1,1}(z)=1$ entails

$$
\begin{aligned}
R_{m}(z)  &= \sum_{j=0}^{m-1}{ \left. \frac{\partial^{(j)}{f}}{\partial{z}^{j}} \right|_{z=1}\Phi_{1,j+1}(z)}\\
&= 1 + \sum_{j=1}^{m-1}{ \left. \frac{(-1)^{j-1}}{2}\frac{(j-1)!}{4^{j-1}}{{2(j-1)}\choose{j-1}}\frac{1}{z^{\frac{2(j-1)+1}{2}}} \right|_{z=1}\Phi_{1,j+1}(z)};
\end{aligned}
$$

second, identities ${ {v}\choose{w}} = \frac{v}{w} { {v-1}\choose{w-1} }$ and ${ {-\frac{1}{2}}\choose{j} } = \frac{(-1)^{j}}{4^{j}}{ {2j}\choose{j} }$ allow us to rewrite

$$
\begin{aligned}
R_{m}(z)  &= 1 + \frac{1}{2}\sum_{j=1}^{m-1}{ \frac{(-1)^{j-1}}{j\,4^{j-1}}{{2(j-1)}\choose{j-1}} \left(z-1\right)^{j}}\\
&= 1 + \frac{1}{2}\sum_{j=1}^{m-1}{ \frac{1}{j}{-\frac{1}{2}\choose{j-1}} \left(z-1\right)^{j}}
= 1 + \sum_{j=1}^{m-1}{ {\frac{1}{2}\choose{j}} \left(z-1\right)^{j}};
\end{aligned}
$$

finally, sum's coefficient equals $1$ for $j=0$, hence summation can be extended to start from index $0$ incorporating the outer value $1$, proving the first identity. On the other hand,

$$
\begin{aligned}
R_{m}(z)  &= \sum_{j=0}^{m-1}{ {\frac{1}{2}\choose{j}} \left(z-1\right)^{j}}
= \sum_{j=0}^{m-1}{\sum_{k=0}^{j}{(-1)^{j}{\frac{1}{2}\choose{j}}{ {j}\choose{k} } \left(-z\right)^{k}}}\\
&= \sum_{k=0}^{m-1}{\left(\sum_{j=k}^{m-1}{(-1)^{j}{\frac{1}{2}\choose{j}}{ {j}\choose{k} } }\right)\left(-z\right)^{k}}
\end{aligned}
$$

proves the explicit one.

{{< /proof >}}

Matrix exponentiation is a well studied problem{{< cite "MOLERLOAN2003" >}}, here we show another way in the Riordan arrays domain.

{{< theorem label="thm:exp-Hermite-interpolating-poly" >}}

Let $f(z)=e^{\alpha z}$, where $\alpha\in\mathbb{Q}$, and $\mathcal{R}$ be a Riordan array; then

$$
\begin{aligned}
E_{m}(z) &= e^{\alpha} \sum_{j=0}^{m-1}{\frac{\alpha^{j}}{j!}\left(z-1\right)^{j}}
\quad\text{and, explicitly,}\\
E_{m}(z) &= e^{\alpha}\sum_{k=0}^{m-1}{\left(\sum_{j=k}^{m-1}{\frac{(-\alpha)^{j}}{j!}{{j}\choose{k}}}\right)(-z)^{k}}
\end{aligned}
$$

are both Hermite interpolating polynomials of the exponential function for the minor $\mathcal{R}_{m}, m\in\mathbb{N}$.

{{< /theorem >}}

{{< proof >}}

The closed form of $j$th derivative of function $f$ is

$$
\frac{\partial^{(j)}{f}(z)}{\partial{z}^{j}} = \alpha^{j} e^{\alpha z}, \quad j\in\mathbb{N};
$$

therefore, restoring $\lambda_{1}=1$ in

$$
\begin{aligned}
E_{m}(z)  &= \sum_{j=1}^{m}{ \left. \alpha^{j-1} e^{\alpha z} \right|_{z=1}\Phi_{1,j}(z)}\\
&= e^{\alpha}\sum_{j=1}^{m}{\frac{\alpha^{j-1}}{(j-1)!} \left(z-\lambda_{1}\right)^{j-1}}
= e^{\alpha}\sum_{j=0}^{m-1}{\frac{\alpha^{j}}{j!} \left(z-\lambda_{1}\right)^{j}}
\end{aligned}
$$

proves the first identity. On the other hand,

$$
\begin{aligned}
E_{m}(z)  &= e^{\alpha}\sum_{j=1}^{m}{\sum_{k=0}^{j-1}{\frac{(-\alpha)^{j-1}}{(j-1)!}{{j-1}\choose{k}}(-z)^{k}}} \\
&= e^{\alpha}\sum_{k=0}^{m-1}{\left(\sum_{j=k+1}^{m}{\frac{(-\alpha)^{j-1}}{(j-1)!}{{j-1}\choose{k}}}\right)(-z)^{k}}
\end{aligned}
$$

and moving the index $j$ in the inner summation backward by $1$ closes the proof.

{{< /proof >}}

We show a dual theorem of the previous one concerning the interpolation of the logarithm function.

{{< theorem label="thm:log-Hermite-interpolating-poly-implicit" >}}

Let $f(z)=\log{z}$ and $\mathcal{R}$ be a Riordan array; let $H_{n}$ be the $n$-th harmonic number, then

$$
\begin{aligned}
L_{m}(z) &= \sum_{j=1}^{m-1}{\frac{(-1)^{j-1}}{j}{\left(z-1\right)^{j} }}
\quad\text{and, explicitly,}\\
L_{m}(z) &= - \sum_{k=1}^{m-1}\frac{1}{k}{{m-1}\choose{k}}{(-z)^{k}}- H_{m-1}
\end{aligned} \label{eq:log-Hermite-interpolating-poly}
$$

are both Hermite interpolating polynomials of the logarithm function for the minor $\mathcal{R}_{m}, m\in\mathbb{N}$.

{{< /theorem >}}

{{< proof >}}

The closed form of the $j$-th derivative of function $f$ is

$$
\frac{\partial^{(j)}{f}(z)}{\partial{z}^{j}} =\frac{(-1)^{j-1}(j-1)!}{z^{j}}, \quad 0<j\in\mathbb{N};
$$

therefore, observing that $f(1)\Phi_{1,1}(z)=0$ entails

$$
\begin{aligned}
L_{m}(z)  &= \sum_{j=0}^{m-1}{ \left. \frac{\partial^{(j)}{f}}{\partial{z}^{j}} \right|_{z=1}\Phi_{1,j+1}(z)}\\
&= \sum_{j=1}^{m-1}{ \left. \frac{(-1)^{j-1}(j-1)!}{z^{j}} \right|_{z=1}\Phi_{1,j+1}(z)}\\
&= \sum_{j=1}^{m-1}{ \frac{(-1)^{j-1}}{j} (z-1)^{j}},
\end{aligned}
$$

proving the first identity. On the other hand,

$$
\begin{aligned}
L_{m}(z)  &= - \sum_{j=1}^{m-1}{\sum_{k=0}^{j}{\frac{1}{j}{{j}\choose{k}}(-z)^{k}}}\\
&= - \sum_{k=1}^{m-1}{\left(\sum_{j=k}^{m-1}{\frac{1}{j}{{j}\choose{k}}}\right)}(-z)^{k} - \sum_{j=1}^{m-1}{\frac{1}{j}}\\
&= - \sum_{k=1}^{m-1}\frac{1}{k}{{m-1}\choose{k}}{(-z)^{k}}- H_{m-1}
\end{aligned}
$$

proves the explicit one.

{{< /proof >}}

{{< remark >}}

For the sake of completeness, a Hermite interpolating polynomial $g$ could also be studied by relaxing the condition $\lambda=1$ thus considering $\hat{g}(z,\lambda)$ which subsumes $g(z)=\hat{g}(z,1)$. Here are one of these augmented polynomials interpolating the $\log$ function

$$
\begin{aligned}
\hat{L}_{8}{\left (z,\lambda \right )} &= \frac{z^{7}}{7 \lambda^{7}} \\
&+ z^{6} \left(- \frac{1}{6 \lambda^{6}} - \frac{1}{\lambda^{7}}\right) \\
&+ z^{5} \left(\frac{1}{5 \lambda^{5}} + \frac{1}{\lambda^{6}} + \frac{3}{\lambda^{7}}\right) \\
&+ z^{4} \left(- \frac{1}{4 \lambda^{4}} - \frac{1}{\lambda^{5}} - \frac{5}{2 \lambda^{6}} - \frac{5}{\lambda^{7}}\right) \\
&+ z^{3} \left(\frac{1}{3 \lambda^{3}} + \frac{1}{\lambda^{4}} + \frac{2}{\lambda^{5}} + \frac{10}{3 \lambda^{6}} + \frac{5}{\lambda^{7}}\right) \\
&+ z^{2} \left(- \frac{1}{2 \lambda^{2}} - \frac{1}{\lambda^{3}} - \frac{3}{2 \lambda^{4}} - \frac{2}{\lambda^{5}} - \frac{5}{2 \lambda^{6}} - \frac{3}{\lambda^{7}}\right) \\
&+ z \left(\frac{1}{\lambda} + \frac{1}{\lambda^{2}} + \frac{1}{\lambda^{3}} + \frac{1}{\lambda^{4}} + \frac{1}{\lambda^{5}} + \frac{1}{\lambda^{6}} + \frac{1}{\lambda^{7}}\right) \\
&+ \log{\left (\lambda \right )} - \frac{1}{\lambda} - \frac{1}{2 \lambda^{2}} - \frac{1}{3 \lambda^{3}} - \frac{1}{4 \lambda^{4}} - \frac{1}{5 \lambda^{5}} - \frac{1}{6 \lambda^{6}} - \frac{1}{7 \lambda^{7}}.
\end{aligned}
$$

{{< /remark >}}

{{< theorem label="thm:sin-Hermite-interpolating-polys" >}}

Let $f_{1}(z)=\sin\,{z}$, $f_{2}(z)=\cos\,{z}$ and $\mathcal{R}$ be a Riordan array; then

$$
\begin{aligned}
S_{m}(z)  &= \sin\,{1}\,\sum_{k=0}^{2\,\left\lceil \frac{m}{2} \right\rceil-2}{\left(\sum_{j=\left\lceil \frac{k}{2}\right\rceil}^{\left\lceil \frac{m}{2} \right\rceil -1}{\frac{(-1)^{3j}}{(2j)!}{2j\choose k}}\right) {(-z)^{k}}}\\
&+ \cos\,{1}\,\sum_{k=0}^{2\,\left\lfloor \frac{m}{2} \right\rfloor-1}{\left(\sum_{j=\left\lfloor \frac{k}{2}\right\rfloor}^{\left\lfloor \frac{m}{2} \right\rfloor -1}{\frac{(-1)^{3j+1}}{(2j + 1)!} {2j+1\choose k}}\right){(-z)^{k}}}
\end{aligned} \label{eq:sin-Hermite-interpolating-poly}
$$

and

$$
\begin{aligned}
C_{m}(z)  &= \cos\,{1}\,\sum_{k=0}^{2\,\left\lceil \frac{m}{2} \right\rceil-2}{\left(\sum_{j=\left\lceil \frac{k}{2}\right\rceil}^{\left\lceil \frac{m}{2} \right\rceil -1}{\frac{(-1)^{3j}}{(2j)!}{2j\choose k}}\right) {(-z)^{k}}}\\
&+ \sin\,{1}\,\sum_{k=0}^{2\,\left\lfloor \frac{m}{2} \right\rfloor-1}{\left(\sum_{j=\left\lfloor \frac{k}{2}\right\rfloor}^{\left\lfloor \frac{m}{2} \right\rfloor -1}{\frac{(-1)^{3j+2}}{(2j + 1)!} {2j+1\choose k}}\right){(-z)^{k}}}
\end{aligned} \label{eq:cos-Hermite-interpolating-poly-implicit}
$$

are Hermite interpolating polynomials, explicitly written, of the sine and cosine functions for the minor $\mathcal{R}_{m}, m\in\mathbb{N}$, respectively.

{{< /theorem >}}

{{< proof >}}

The closed form of the $j$-th derivative of function $f_1$ is

$$
\frac{\partial^{(j)}{f}(z)}{\partial{z}^{j}} = \alpha_{j}\sin\,{z} +
\alpha_{j-1}\cos\,{z}, \quad 0<j\in\mathbb{N},
$$

where $\alpha_{2k} = (-1)^{k}$ and $\alpha_{2k+1} = 0$ for $k\in\mathbb{N}$, with $\alpha_{-1}=0$ required when $j=0$. We rewrite

$$
\begin{aligned}
S_{m}(z) &= \sum_{j=1}^{m}{ \left. \left(\alpha_{j-1}\sin\,{z} + \alpha_{j-2}\cos\,{z}\right) \right|_{z=1}\Phi_{1,j}(z)} \\
&= \sin\,{1}\,\sum_{j=1}^{m}{ \alpha_{j-1}\Phi_{1,j}(z)} + \cos\,{1}\,\sum_{j=1}^{m}{ \alpha_{j-2}\Phi_{1,j}(z)} \\
&= \sin\,{1}\,\sum_{j=1}^{\left\lceil \frac{m}{2} \right\rceil}{ (-1)^{j-1}\Phi_{1,2j-1}(z)}
+ \cos\,{1}\,\sum_{j=1}^{\left\lfloor \frac{m}{2} \right\rfloor}{ (-1)^{j-1}\Phi_{1,2j}(z)} \\
&= \sin\,{1}\,\sum_{j=1}^{\left\lceil \frac{m}{2} \right\rceil}{\sum_{k=0}^{2j-2}{ \frac{(-1)^{3j-3}}{k!(2j-2-k)!}{(-z)^{k}}} }\\
&+ \cos\,{1}\,\sum_{j=1}^{\left\lfloor \frac{m}{2} \right\rfloor}{\sum_{k=0}^{2j-1}{ \frac{(-1)^{3j-2}}{k!(2j-1-k)!}{(-z)^{k}}}}.
\end{aligned}
$$

Then, by swapping the sums and moving indices backwards in the inner sums we finally get

$$
\begin{aligned}
S_{m}(z)  &= \sin\,{1}\,\sum_{k=0}^{2 \left\lceil \frac{m}{2} \right\rceil-2}{\left(\sum_{j=1+\left\lceil \frac{k}{2}\right\rceil}^{\left\lceil \frac{m}{2} \right\rceil}{\frac{(-1)^{3j-3}}{(2j-2)!}{2j-2\choose k}}\right) {(-z)^{k}}}\\
&+ \cos\,{1}\,\sum_{k=0}^{2 \left\lfloor \frac{m}{2} \right\rfloor-1}{\left(\sum_{j=1+\left\lfloor \frac{k}{2}\right\rfloor}^{\left\lfloor \frac{m}{2} \right\rfloor}{ \frac{(-1)^{3j-2}}{(2j-1)!} {2j-1\choose k}}\right){(-z)^{k}}} \\
&= \sin\,{1}\,\sum_{k=0}^{2\,\left\lceil \frac{m}{2} \right\rceil-2}{\left(\sum_{j=\left\lceil \frac{k}{2}\right\rceil}^{\left\lceil \frac{m}{2} \right\rceil -1}{\frac{(-1)^{3j}}{(2j)!}{2j\choose k}}\right) {(-z)^{k}}}\\
&+ \cos\,{1}\,\sum_{k=0}^{2\,\left\lfloor \frac{m}{2} \right\rfloor-1}{\left(\sum_{j=\left\lfloor \frac{k}{2}\right\rfloor}^{\left\lfloor \frac{m}{2} \right\rfloor -1}{\frac{(-1)^{3j+1}}{(2j + 1)!} {2j+1\choose k}}\right){(-z)^{k}}}.
\end{aligned}
$$

{{< /proof >}}

{{< proof >}}

The closed form of the $j$-th derivative of function $f_{2}$ is

$$
\frac{\partial^{(j)}{f}(z)}{\partial{z}^{j}} = \alpha_{j+1}\sin\,{z} +
\alpha_{j}\cos\,{z}, \quad j\in\mathbb{N},
$$

where coefficients $\alpha_{i}$ are defined in the sine function's proof, hence

$$
\begin{aligned}
C_{m}(z) &= \sum_{j=1}^{m}{ \left. \left(\alpha_{j}\sin\,{z} + \alpha_{j-1}\cos\,{z}\right) \right|_{z=1}\Phi_{1,j}(z)} \\
&= \sin\,{1}\,\sum_{j=1}^{m}{ \alpha_{j}\Phi_{1,j}(z)} + \cos\,{1}\,\sum_{j=1}^{m}{ \alpha_{j-1}\Phi_{1,j}(z)} \\
&= \cos\,{1}\,\sum_{j=1}^{\left\lceil \frac{m}{2} \right\rceil}{ (-1)^{j-1}\Phi_{1,2j-1}(z)}
+ \sin\,{1}\,\sum_{j=1}^{\left\lfloor \frac{m}{2} \right\rfloor}{ (-1)^{j}\Phi_{1,2j}(z)} \\
&= \cos\,{1}\,\sum_{j=1}^{\left\lceil \frac{m}{2} \right\rceil}{\sum_{k=0}^{2j-2}{ \frac{(-1)^{3j-3}}{k!(2j-2-k)!}{(-z)^{k}}} }\\
&+ \sin\,{1}\,\sum_{j=1}^{\left\lfloor \frac{m}{2} \right\rfloor}{\sum_{k=0}^{2j-1}{ \frac{(-1)^{3j-1}}{k!(2j-1-k)!}{(-z)^{k}}}};
\end{aligned}
$$

finally, repeating manipulations done in the previous proof we rewrite

$$
\begin{aligned}
C_{m}(z)  &= \cos\,{1}\,\sum_{k=0}^{2 \left\lceil \frac{m}{2} \right\rceil-2}{\left(\sum_{j=1+\left\lceil \frac{k}{2}\right\rceil}^{\left\lceil \frac{m}{2} \right\rceil}{\frac{(-1)^{3j-3}}{(2j-2)!}{2j-2\choose k}}\right) {(-z)^{k}}}\\
&+ \sin\,{1}\,\sum_{k=0}^{2 \left\lfloor \frac{m}{2} \right\rfloor-1}{\left(\sum_{j=1+\left\lfloor \frac{k}{2}\right\rfloor}^{\left\lfloor \frac{m}{2} \right\rfloor}{ \frac{(-1)^{3j-1}}{(2j-1)!} {2j-1\choose k}}\right){(-z)^{k}}} \\
&= \cos\,{1}\,\sum_{k=0}^{2\,\left\lceil \frac{m}{2} \right\rceil-2}{\left(\sum_{j=\left\lceil \frac{k}{2}\right\rceil}^{\left\lceil \frac{m}{2} \right\rceil -1}{\frac{(-1)^{3j}}{(2j)!}{2j\choose k}}\right) {(-z)^{k}}}\\
&+ \sin\,{1}\,\sum_{k=0}^{2\,\left\lfloor \frac{m}{2} \right\rfloor-1}{\left(\sum_{j=\left\lfloor \frac{k}{2}\right\rfloor}^{\left\lfloor \frac{m}{2} \right\rfloor -1}{\frac{(-1)^{3j+2}}{(2j + 1)!} {2j+1\choose k}}\right){(-z)^{k}}}.
\end{aligned}
$$

{{< /proof >}}

### Case studies

Before showing explicit Hermite interpolating polynomials, we point out that evaluation of a polynomial $\Phi_{i,j}\in\prod_{m-1}$ belonging to a generalized Lagrange base will be carried out using the Horner algorithm for the sake of efficiency. Let $m=8$, each polynomial can be written in abstract form as

$$
\begin{aligned}
\Phi_{i,j}{\left (z \right )} &= z^{7} \phi_{i,j,0} + z^{6} \phi_{i,j,1} + z^{5} \phi_{i,j,2} + z^{4} \phi_{i,j,3} \\
&+ z^{3} \phi_{i,j,4} + z^{2} \phi_{i,j,5} + z \phi_{i,j,6} + \phi_{i,j,7}
\end{aligned}
$$

and can be computed as

$$
\Phi_{i,j}{\left (z \right )} = z \left(z \left(z \left(z \left(z \left(z \left(z \phi_{i,j,0} + \phi_{i,j,1}\right) + \phi_{i,j,2}\right) + \phi_{i,j,3}\right) + \phi_{i,j,4}\right) + \phi_{i,j,5}\right) + \phi_{i,j,6}\right) + \phi_{i,j,7},
$$

where each coefficient $\phi_{i,j,k}\in\mathbb{R}$ has to be interpreted as $\phi_{i,j,k}\,I$, namely a $0$-filled matrix with $\phi_{i,j,k}$ on the main diagonal. Such approach requires $m-2$ matrix products and $m-1$ additions. We use this scheme in all subsequent polynomial evaluations to a Riordan matrix.

In order to apply the functions described in the previous section to Riordan arrays $\mathcal{P}_{8}, \mathcal{C}_{8}$ and $\mathcal{S}_{8}$ concerning binomial coefficients, Catalan and Stirling numbers, we list the corresponding Hermite interpolating polynomials for the

**$r$-th power function**

$$
\begin{aligned}
P_{8}\left (z \right )  &= \left(z - 1\right)^{7} {\binom{r}{7}} + \left(z - 1\right)^{6} {\binom{r}{6}} + \left(z - 1\right)^{5} {\binom{r}{5}} + \left(z - 1\right)^{4} {\binom{r}{4}}\\
&+ \left(z - 1\right)^{3} {\binom{r}{3}} + \left(z - 1\right)^{2} {\binom{r}{2}} + \left(z - 1\right) {\binom{r}{1}} + {\binom{r}{0}} \\
&= z^{7} {\binom{r}{7}} \\
&+ z^{6} \left({\binom{r}{6}} - 7 {\binom{r}{7}}\right) \\
&+ z^{5} \left({\binom{r}{5}} - 6 {\binom{r}{6}} + 21 {\binom{r}{7}}\right) \\
&+ z^{4} \left({\binom{r}{4}} - 5 {\binom{r}{5}} + 15 {\binom{r}{6}} - 35 {\binom{r}{7}}\right) \\
&+ z^{3} \left({\binom{r}{3}} - 4 {\binom{r}{4}} + 10 {\binom{r}{5}} - 20 {\binom{r}{6}} + 35 {\binom{r}{7}}\right) \\
&+ z^{2} \left({\binom{r}{2}} - 3 {\binom{r}{3}} + 6 {\binom{r}{4}} - 10 {\binom{r}{5}} + 15 {\binom{r}{6}} - 21 {\binom{r}{7}}\right) \\
&+ z \left({\binom{r}{1}} - 2 {\binom{r}{2}} + 3 {\binom{r}{3}} - 4 {\binom{r}{4}} + 5 {\binom{r}{5}} - 6 {\binom{r}{6}} + 7 {\binom{r}{7}}\right) \\
&- {\binom{r}{1}} + {\binom{r}{2}} - {\binom{r}{3}} + {\binom{r}{4}} - {\binom{r}{5}} + {\binom{r}{6}} - {\binom{r}{7}} + 1;
\end{aligned}
$$

**inverse function**

$$
\begin{aligned}
I_{8}{\left (z \right )} &= - \left(z - 1\right)^{7} + \left(z - 1\right)^{6} - \left(z - 1\right)^{5} + \left(z - 1\right)^{4} - \left(z - 1\right)^{3} + \left(z - 1\right)^{2} - (z-1) + 1\\
&= - z^{7} + 8 z^{6} - 28 z^{5} + 56 z^{4} - 70 z^{3} + 56 z^{2} - 28 z + 8;
\end{aligned}
$$

**square root function**

$$
\begin{aligned}
R_{8}{\left (z \right )}  &= \frac{33}{2048} \left(z - 1\right)^{7} - \frac{21}{1024} \left(z - 1\right)^{6} + \frac{7}{256} \left(z - 1\right)^{5} - \frac{5}{128} \left(z - 1\right)^{4}\\
&+ \frac{1}{16} \left(z - 1\right)^{3} - \frac{1}{8} \left(z - 1\right)^{2} + \frac{1}{2}(z-1) + 1 \\
&= \frac{33 z^{7}}{2048} - \frac{273 z^{6}}{2048} + \frac{1001 z^{5}}{2048} - \frac{2145 z^{4}}{2048} + \frac{3003 z^{3}}{2048} - \frac{3003 z^{2}}{2048} + \frac{3003 z}{2048} + \frac{429}{2048};
\end{aligned}
$$

**exponential function**

$$
\begin{aligned}
E_{8}{\left (z \right )}    &= e^{\alpha} \left(\frac{\alpha^{7} }{5040} \left(z - 1\right)^{7} + \frac{\alpha^{6} }{720} \left(z - 1\right)^{6} + \frac{\alpha^{5} }{120} \left(z - 1\right)^{5} + \frac{\alpha^{4} }{24} \left(z - 1\right)^{4}\right.\\
&+ \left. \frac{\alpha^{3} }{6} \left(z - 1\right)^{3} + \frac{\alpha^{2} }{2} \left(z - 1\right)^{2} + \alpha \left(z - 1\right)  + 1\right)\\
&= e^{\alpha}\left(\frac{\alpha^{7} z^{7}}{5040}\right. \\
&+ \frac{\alpha^{6} z^{6}}{720} \left(- \alpha + 1\right) \\
&+ \frac{\alpha^{5} z^{5}}{240} \left(\alpha^{2} - 2 \alpha + 2\right) \\
&+ \frac{\alpha^{4} z^{4}}{144} \left(- \alpha^{3} + 3 \alpha^{2} - 6 \alpha + 6\right) \\
&+ \frac{\alpha^{3} z^{3}}{144} \left(\alpha^{4} - 4 \alpha^{3} + 12 \alpha^{2} - 24 \alpha + 24\right) \\
&+ \frac{\alpha^{2} z^{2}}{240} \left(- \alpha^{5} + 5 \alpha^{4} - 20 \alpha^{3} + 60 \alpha^{2} - 120 \alpha + 120\right) \\
&+ \frac{\alpha z}{720} \left(\alpha^{6} - 6 \alpha^{5} + 30 \alpha^{4} - 120 \alpha^{3} + 360 \alpha^{2} - 720 \alpha + 720\right) \\
&- \left.\frac{\alpha^{7}}{5040} + \frac{\alpha^{6}}{720} - \frac{\alpha^{5}}{120} + \frac{\alpha^{4}}{24} - \frac{\alpha^{3}}{6} + \frac{\alpha^{2}}{2} -\alpha + 1\right), \\
\left.E_{8}{\left (z \right )}\right|_{\alpha=1} &= e \left(\frac{z^{7}}{5040} + \frac{z^{5}}{240} + \frac{z^{4}}{72} + \frac{z^{3}}{16} + \frac{11 z^{2}}{60} + \frac{53 z}{144} + \frac{103}{280}\right)\quad\text{and}\\
\left.E_{8}{\left (z \right )}\right|_{\alpha=-1} &=\frac{1}{e} \left( - \frac{z^{7}}{5040} + \frac{z^{6}}{360} - \frac{z^{5}}{48} + \frac{z^{4}}{9}\right. - \left.\frac{65 z^{3}}{144} + \frac{163 z^{2}}{120} - \frac{1957 z}{720} + \frac{685}{252}\right);
\end{aligned} \label{eq:exp:interpolating:polynomial}
$$

**logarithm function**

$$
\begin{aligned}
L_{8}{\left (z \right )}    &= \frac{1}{7} \left(z - 1\right)^{7} - \frac{1}{6} \left(z - 1\right)^{6} + \frac{1}{5} \left(z - 1\right)^{5} - \frac{1}{4} \left(z - 1\right)^{4} + \frac{1}{3} \left(z - 1\right)^{3} - \frac{1}{2} \left(z - 1\right)^{2} + (z - 1)\\
&= \frac{z^{7}}{7} - \frac{7 z^{6}}{6} + \frac{21 z^{5}}{5} - \frac{35 z^{4}}{4} + \frac{35 z^{3}}{3} - \frac{21 z^{2}}{2} + 7 z - \frac{363}{140};
\end{aligned}
$$

**sine function**

$$
\begin{aligned}
S_{8}{\left (z \right )} &= - \frac{1}{5040} \left(z - 1\right)^{7} \cos\,{\left (1 \right )} - \frac{1}{720} \left(z - 1\right)^{6} \sin\,{\left (1 \right )} + \frac{1}{120} \left(z - 1\right)^{5} \cos\,{\left (1 \right )} + \frac{1}{24} \left(z - 1\right)^{4} \sin\,{\left (1 \right )} \\
&- \frac{1}{6} \left(z - 1\right)^{3} \cos\,{\left (1 \right )} - \frac{1}{2} \left(z - 1\right)^{2} \sin\,{\left (1 \right )} + \left(z - 1\right) \cos\,{\left (1 \right )} + \sin\,{\left (1 \right )}\\
&= \frac{1}{720} \left(- z^{6} + 6 z^{5} + 15 z^{4} - 100 z^{3} - 195 z^{2} + 606 z + 389\right) \sin\,{\left (1 \right )} \\
&+ \frac{1}{5040} \left(- z^{7} + 7 z^{6} + 21 z^{5} - 175 z^{4} - 455 z^{3} + 2121 z^{2} + 2723 z - 4241\right) \cos\,{\left (1 \right )} \\
&= - \frac{z^{7}}{5040} \cos\,{\left (1 \right )} + z^{6} \left(- \frac{1}{720} \sin\,{\left (1 \right )} + \frac{1}{720} \cos\,{\left (1 \right )}\right) + z^{5} \left(\frac{1}{120} \sin\,{\left (1 \right )} + \frac{1}{240} \cos\,{\left (1 \right )}\right) \\
&+ z^{4} \left(\frac{1}{48} \sin\,{\left (1 \right )} - \frac{5}{144} \cos\,{\left (1 \right )}\right) + z^{3} \left(- \frac{5}{36} \sin\,{\left (1 \right )} - \frac{13}{144} \cos\,{\left (1 \right )}\right)\\
&+ z^{2} \left(- \frac{13}{48} \sin\,{\left (1 \right )} + \frac{101}{240} \cos\,{\left (1 \right )}\right) + z \left(\frac{101}{120} \sin\,{\left (1 \right )} + \frac{389}{720} \cos\,{\left (1 \right )}\right) \\
&+ \frac{389}{720} \sin\,{\left (1 \right )} - \frac{4241}{5040} \cos\,{\left (1 \right )};
\end{aligned}
$$

**cosine function**

$$
\begin{aligned}
C_{8}{\left (z \right )} &= \frac{1}{5040} \left(z - 1\right)^{7} \sin\,{\left (1 \right )} - \frac{1}{720} \left(z - 1\right)^{6} \cos\,{\left (1 \right )} - \frac{1}{120} \left(z - 1\right)^{5} \sin\,{\left (1 \right )} + \frac{1}{24} \left(z - 1\right)^{4} \cos\,{\left (1 \right )} \\
&+ \frac{1}{6} \left(z - 1\right)^{3} \sin\,{\left (1 \right )} - \frac{1}{2} \left(z - 1\right)^{2} \cos\,{\left (1 \right )} - \left(z - 1\right) \sin\,{\left (1 \right )} + \cos\,{\left (1 \right )} \\
&= \frac{1}{720} \left(- z^{6} + 6 z^{5} + 15 z^{4} - 100 z^{3} - 195 z^{2} + 606 z + 389\right) \cos\,{\left (1 \right )} \\
&+ \frac{1}{5040} \left(z^{7} - 7 z^{6} - 21 z^{5} + 175 z^{4} + 455 z^{3} - 2121 z^{2} - 2723 z + 4241\right) \sin\,{\left (1 \right )}\\
&= \frac{z^{7}}{5040} \sin\,{\left (1 \right )} + z^{6} \left(- \frac{1}{720} \sin\,{\left (1 \right )} - \frac{1}{720} \cos\,{\left (1 \right )}\right) + z^{5} \left(- \frac{1}{240} \sin\,{\left (1 \right )} + \frac{1}{120} \cos\,{\left (1 \right )}\right) \\
&+ z^{4} \left(\frac{5}{144} \sin\,{\left (1 \right )} + \frac{1}{48} \cos\,{\left (1 \right )}\right) + z^{3} \left(\frac{13}{144} \sin\,{\left (1 \right )} - \frac{5}{36} \cos\,{\left (1 \right )}\right)\\
&+ z^{2} \left(- \frac{101}{240} \sin\,{\left (1 \right )} - \frac{13}{48} \cos\,{\left (1 \right )}\right) + z \left(- \frac{389}{720} \sin\,{\left (1 \right )} + \frac{101}{120} \cos\,{\left (1 \right )}\right) \\
&+ \frac{4241}{5040} \sin\,{\left (1 \right )} + \frac{389}{720} \cos\,{\left (1 \right )}.
\end{aligned}
$$

{{< example >}}

Let $\mathcal{P}$ be the matrix of binomial coefficients, also known as the *Pascal matrix*,

$$
\mathcal{P}_{8}=\begin{bmatrix}1 &   &   &   &   &   &   &  \\1 & 1 &   &   &   &   &   &  \\1 & 2 & 1 &   &   &   &   &  \\1 & 3 & 3 & 1 &   &   &   &  \\1 & 4 & 6 & 4 & 1 &   &   &  \\1 & 5 & 10 & 10 & 5 & 1 &   &  \\1 & 6 & 15 & 20 & 15 & 6 & 1 &  \\1 & 7 & 21 & 35 & 35 & 21 & 7 & 1\end{bmatrix}
$$

where $\displaystyle\mathcal{P} = \left(\frac{1}{1-t}, \frac{t}{1-t} \right)$. Then, the application of Hermite interpolating polynomials yields the following matrices:

$$
\mathcal{P}_{8}^{r} = P_{8}\left( \mathcal{P}_{8}\right) = \begin{bmatrix}1 &   &   &   &   &   &   &  \\r & 1 &   &   &   &   &   &  \\r^{2} & 2 r & 1 &   &   &   &   &  \\r^{3} & 3 r^{2} & 3 r & 1 &   &   &   &  \\r^{4} & 4 r^{3} & 6 r^{2} & 4 r & 1 &   &   &  \\r^{5} & 5 r^{4} & 10 r^{3} & 10 r^{2} & 5 r & 1 &   &  \\r^{6} & 6 r^{5} & 15 r^{4} & 20 r^{3} & 15 r^{2} & 6 r & 1 &  \\r^{7} & 7 r^{6} & 21 r^{5} & 35 r^{4} & 35 r^{3} & 21 r^{2} & 7 r & 1\end{bmatrix}
$$

the special cases $r=\frac{1}{2}$ and $r=\frac{1}{3}$ have been illustrated in {{< xref "sec:matrices:functions:introduction" "full" >}} while $r=2$ and $r=-1$ yield

$$
\mathcal{P}_{8}^{2} = \begin{bmatrix}1 &  &  &  &  &  &  & \\2 & 1 &  &  &  &  &  & \\4 & 4 & 1 &  &  &  &  & \\8 & 12 & 6 & 1 &  &  &  & \\16 & 32 & 24 & 8 & 1 &  &  & \\32 & 80 & 80 & 40 & 10 & 1 &  & \\64 & 192 & 240 & 160 & 60 & 12 & 1 & \\128 & 448 & 672 & 560 & 280 & 84 & 14 & 1\end{bmatrix}
$$

where $\displaystyle\mathcal{P}^{2} = \mathcal{R}\left(\frac{1}{1-2\,t},\frac{t}{1-2\,t} \right)$, and

$$
\mathcal{P}_{8}^{-1} = I_{8}\left( \mathcal{P}_{8}\right) = \begin{bmatrix}1 &   &   &   &   &   &   &  \\-1 & 1 &   &   &   &   &   &  \\1 & -2 & 1 &   &   &   &   &  \\-1 & 3 & -3 & 1 &   &   &   &  \\1 & -4 & 6 & -4 & 1 &   &   &  \\-1 & 5 & -10 & 10 & -5 & 1 &   &  \\1 & -6 & 15 & -20 & 15 & -6 & 1 &  \\-1 & 7 & -21 & 35 & -35 & 21 & -7 & 1\end{bmatrix}
$$

where $\displaystyle\mathcal{P}^{-1} = \mathcal{R}\left(\frac{1}{1+t},\frac{t}{1+t} \right)$, corresponding to the product and inverse operations in the Riordan group defined in Equations {{< eqref "eq:riordan:group:op" >}} and {{< eqref "eq:riordan:group:inverse" >}}, respectively. Additionally, matrices $e^{\mathcal{P}_{8}}= E_{8}\left( \mathcal{P}_{8}\right)$, which is known as $A056857$ in the Online Encyclopedia of Integer Sequences{{< cite "OEIS" >}}, and $\log{\mathcal{P}_{8}}= L_{8}\left( \mathcal{P}_{8}\right)$ defined by

$$
e^{\mathcal{P}_{8}} = e \begin{bmatrix}1 &   &   &   &   &   &   &  \\1 & 1 &   &   &   &   &   &  \\2 & 2 & 1 &   &   &   &   &  \\5 & 6 & 3 & 1 &   &   &   &  \\15 & 20 & 12 & 4 & 1 &   &   &  \\52 & 75 & 50 & 20 & 5 & 1 &   &  \\203 & 312 & 225 & 100 & 30 & 6 & 1 &  \\877 & 1421 & 1092 & 525 & 175 & 42 & 7 & 1\end{bmatrix}
$$

$$
\text{and}\quad \log{\mathcal{P}_{8}} = \begin{bmatrix} 0 &   &   &   &   &   &   &  \\1 & 0   &   &   &   &   &   &  \\  & 2 &  0  &   &   &   &   &  \\  &   & 3 &  0  &   &   &   &  \\  &   &   & 4 &  0  &   &   &  \\  &   &   &   & 5 &  0  &   &  \\  &   &   &   &   & 6 &  0  &  \\  &   &   &   &   &   & 7 &  0 \end{bmatrix}
$$

have eigenvalues $e$ and $0$; therefore, in order to check the (expected) identities $\log\left(e^{\mathcal{P}_{8}}\right) = e^{\log{\mathcal{P}_{8}}} = \mathcal{P}_{8}$ it is required to compute new Hermite interpolating polynomials using {{< xref "thm:Hermite-interpolating-polynomial-Riordan" "full" >}} on eigenvalues $\lambda_{1}=0$ and $\lambda_{1}=e$, in place of $L_{8}(z)$ and $E_{8}(z)$ which depend on eigenvalue $\lambda=1$ instead.

{{< /example >}}

{{< remark >}}

For the sake of completeness, in order to recover $\mathcal{P}_{8}$ back from $\log{\mathcal{P}_{8}}$ we have to (i) to find its spectrum

$$
\sigma{\left ({L_{ 8 }}{\left (\mathcal{P}_{ 8 } \right )} \right )} = \left ( \left \{ 1 : \left ( \lambda_{1}, \quad m_{1}\right )\right \}, \quad \left \{ \lambda_{1} : 0\right \}, \quad \left \{ m_{1} : 8\right \}\right ),
$$

(ii) to compute the generalized Lagrange base

$$
\begin{aligned}
\Phi_{ 1, 1 }{\left (z \right )} &= 1, \Phi_{ 1, 2 }{\left (z \right )} = z, \Phi_{ 1, 3 }{\left (z \right )} = \frac{z^{2}}{2}, \Phi_{ 1, 4 }{\left (z \right )} = \frac{z^{3}}{6},\\
\Phi_{ 1, 5 }{\left (z \right )} &= \frac{z^{4}}{24}, \Phi_{ 1, 6 }{\left (z \right )} = \frac{z^{5}}{120}, \Phi_{ 1, 7 }{\left (z \right )} = \frac{z^{6}}{720}, \Phi_{ 1, 8 }{\left (z \right )} = \frac{z^{7}}{5040}
\end{aligned}
$$

and (iii) to build the Hermite interpolating polynomial

$$
{E_{ 8 }}{\left (z \right )} = \frac{\alpha^{7} z^{7}}{5040} + \frac{\alpha^{6} z^{6}}{720} + \frac{\alpha^{5} z^{5}}{120} + \frac{\alpha^{4} z^{4}}{24} + \frac{\alpha^{3} z^{3}}{6} + \frac{\alpha^{2} z^{2}}{2} + \alpha z + 1
$$

that interpolates the function $f(z)=e^{\alpha\,z}$, which is different from the corresponding polynomials show in Equation {{< eqref "eq:exp:interpolating:polynomial" >}}; finally, $\alpha=1$ closes.

{{< /remark >}}

{{< example >}}

Let $\mathcal{C}$ be the matrix of Catalan numbers,

$$
\mathcal{C}_{8}=\begin{bmatrix}1 &   &   &   &   &   &   &  \\1 & 1 &   &   &   &   &   &  \\2 & 2 & 1 &   &   &   &   &  \\5 & 5 & 3 & 1 &   &   &   &  \\14 & 14 & 9 & 4 & 1 &   &   &  \\42 & 42 & 28 & 14 & 5 & 1 &   &  \\132 & 132 & 90 & 48 & 20 & 6 & 1 &  \\429 & 429 & 297 & 165 & 75 & 27 & 7 & 1\end{bmatrix}
$$

where $\displaystyle\mathcal{C} = \left(\frac{1-\sqrt{1-4t}}{2t}, \frac{1-\sqrt{1-4t}}{2} \right)$. Then, the application of Hermite interpolating polynomials yields matrices

$$
\mathcal{C}_{8}^{r}\boldsymbol{e}_{1} = P_{8}\left( \mathcal{C}_{8}\right)\boldsymbol{e}_{1} = \begin{bmatrix}1 \\r \\r \left(r + 1\right) \\\frac{r}{2} \left(2 r^{2} + 5 r + 3\right) \\\frac{r}{3} \left(3 r^{3} + 13 r^{2} + 18 r + 8\right) \\\frac{r}{12} \left(12 r^{4} + 77 r^{3} + 178 r^{2} + 175 r + 62\right) \\\frac{r}{30} \left(30 r^{5} + 261 r^{4} + 875 r^{3} + 1405 r^{2} + 1075 r + 314\right) \\\frac{r}{60} \left(60 r^{6} + 669 r^{5} + 3002 r^{4} + 6900 r^{3} + 8510 r^{2} + 5301 r + 1298\right) \end{bmatrix},
$$

$$
\mathcal{C}_{8}^{-1} = I_{8}\left( \mathcal{C}_{8}\right) = \begin{bmatrix}1 &   &   &   &   &   &   &  \\-1 & 1 &   &   &   &   &   &  \\  & -2 & 1 &   &   &   &   &  \\  & 1 & -3 & 1 &   &   &   &  \\  &   & 3 & -4 & 1 &   &   &  \\  &   & -1 & 6 & -5 & 1 &   &  \\  &   &   & -4 & 10 & -6 & 1 &  \\  &   &   & 1 & -10 & 15 & -7 & 1\end{bmatrix},
$$

$$
\sqrt{\mathcal{C}_{8}} = R_{8}\left( \mathcal{C}_{8}\right) = \begin{bmatrix}1 &   &   &   &   &   &   &  \\\frac{1}{2} & 1 &   &   &   &   &   &  \\\frac{3}{4} & 1 & 1 &   &   &   &   &  \\\frac{3}{2} & \frac{7}{4} & \frac{3}{2} & 1 &   &   &   &  \\\frac{55}{16} & \frac{15}{4} & 3 & 2 & 1 &   &   &  \\\frac{545}{64} & \frac{143}{16} & \frac{55}{8} & \frac{9}{2} & \frac{5}{2} & 1 &   &  \\\frac{709}{32} & \frac{727}{32} & \frac{273}{16} & 11 & \frac{25}{4} & 3 & 1 &  \\\frac{15249}{256} & \frac{3855}{64} & \frac{2853}{64} & \frac{455}{16} & \frac{65}{4} & \frac{33}{4} & \frac{7}{2} & 1\end{bmatrix}
\quad\text{and}
$$

$$
\log{\mathcal{C}_{8}} = L_{8}\left( \mathcal{C}_{8}\right) = \begin{bmatrix}  0 &   &   &   &   &   &   &  \\1 & 0  &   &   &   &   &   &  \\1 & 2 & 0  &   &   &   &   &  \\\frac{3}{2} & 2 & 3 & 0  &   &   &   &  \\\frac{8}{3} & 3 & 3 & 4 & 0  &   &   &  \\\frac{31}{6} & \frac{16}{3} & \frac{9}{2} & 4 & 5 & 0  &   &  \\\frac{157}{15} & \frac{31}{3} & 8 & 6 & 5 & 6 & 0  &  \\\frac{649}{30} & \frac{314}{15} & \frac{31}{2} & \frac{32}{3} & \frac{15}{2} & 6 & 7 & 0 \end{bmatrix},
$$

where the $r$-th power $\mathcal{C}_{8}^{r}$ is a rather complex matrix of which we report the first column only, formally multiplying on the right by indicator vector $\boldsymbol{e}_{1}=\left[1,0,\ldots, 0\right]$.

{{< /example >}}

{{< example >}}

Let $\mathcal{S}$ be the matrix of Stirling numbers of the second kind,

$$
\mathcal{S}_{ 8 } = \begin{bmatrix}1 &  &  &  &  &  &  & \\1 & 1 &  &  &  &  &  & \\1 & 3 & 1 &  &  &  &  & \\1 & 7 & 6 & 1 &  &  &  & \\1 & 15 & 25 & 10 & 1 &  &  & \\1 & 31 & 90 & 65 & 15 & 1 &  & \\1 & 63 & 301 & 350 & 140 & 21 & 1 & \\1 & 127 & 966 & 1701 & 1050 & 266 & 28 & 1\end{bmatrix}
$$

where $\displaystyle d_{n,k}\in\mathcal{S}\,\leftrightarrow\,d_{n,k}=\frac{n!}{k!}[t^{n}]e^{t}(e^{t}-1)^{k}$. Then, the application of Hermite interpolating polynomials yields matrices

$$
\mathcal{S}_{8}^{r}\boldsymbol{e}_{1} = {P_{ 8 }}{\left (\mathcal{S}_{ 8 } \right )}\boldsymbol{e}_{1}  =\begin{bmatrix}1\\r\\\frac{r}{2} \left(3 r - 1\right)\\\frac{r}{2} \left(6 r^{2} - 5 r + 1\right)\\\frac{r}{6} \left(45 r^{3} - 65 r^{2} + 30 r - 4\right)\\\frac{r}{24} \left(540 r^{4} - 1155 r^{3} + 890 r^{2} - 273 r + 22\right)\\\frac{r}{24} \left(1890 r^{5} - 5481 r^{4} + 6125 r^{3} - 3129 r^{2} + 637 r - 18\right)\\\frac{r}{12} \left(3780 r^{6} - 14049 r^{5} + 21014 r^{4} - 15540 r^{3} + 5474 r^{2} - 645 r - 22\right)\end{bmatrix},
$$

$$
\mathcal{S}_{8}^{-1} ={I_{ 8 }}{\left (\mathcal{S}_{ 8 } \right )} = \begin{bmatrix}1 &  &  &  &  &  &  & \\-1 & 1 &  &  &  &  &  & \\2 & -3 & 1 &  &  &  &  & \\-6 & 11 & -6 & 1 &  &  &  & \\24 & -50 & 35 & -10 & 1 &  &  & \\-120 & 274 & -225 & 85 & -15 & 1 &  & \\720 & -1764 & 1624 & -735 & 175 & -21 & 1 & \\-5040 & 13068 & -13132 & 6769 & -1960 & 322 & -28 & 1\end{bmatrix},
$$

$$
\sqrt{\mathcal{S}_{8}} = {R_{ 8 }}{\left (\mathcal{S}_{ 8 } \right )} = \begin{bmatrix}1 &  &  &  &  &  &  & \\\frac{1}{2} & 1 &  &  &  &  &  & \\\frac{1}{8} & \frac{3}{2} & 1 &  &  &  &  & \\0 & \frac{5}{4} & 3 & 1 &  &  &  & \\\frac{1}{32} & \frac{5}{8} & 5 & 5 & 1 &  &  & \\- \frac{7}{128} & \frac{11}{32} & \frac{45}{8} & \frac{55}{4} & \frac{15}{2} & 1 &  & \\\frac{1}{128} & - \frac{7}{128} & \frac{161}{32} & \frac{105}{4} & \frac{245}{8} & \frac{21}{2} & 1 & \\\frac{159}{256} & - \frac{31}{64} & \frac{105}{32} & \frac{623}{16} & \frac{175}{2} & \frac{119}{2} & 14 & 1\end{bmatrix},
$$

$$
e^{\mathcal{S}_{8}} = E_{8}\left( \mathcal{S}_{8}\right) = e \begin{bmatrix}1 &  &  &  &  &  &  & \\1 & 1 &  &  &  &  &  & \\\frac{5}{2} & 3 & 1 &  &  &  &  & \\\frac{21}{2} & 16 & 6 & 1 &  &  &  & \\\frac{203}{3} & \frac{235}{2} & 55 & 10 & 1 &  &  & \\\frac{14681}{24} & 1176 & \frac{1245}{2} & 140 & 15 & 1 &  & \\\frac{22018}{3} & \frac{367745}{24} & 8911 & \frac{4515}{2} & \frac{595}{2} & 21 & 1 & \\\frac{1348799}{12} & \frac{3014485}{12} & \frac{946043}{6} & \frac{131173}{3} & 6475 & 560 & 28 & 1\end{bmatrix}
\quad\text{and}
$$

$$
\log{\mathcal{S}_{8}} = {L_{ 8 }}{\left (\mathcal{S}_{ 8 } \right )} = \begin{bmatrix}0 &  &  &  &  &  &  & \\1 & 0  &  &  &  &  &  & \\- \frac{1}{2} & 3 & 0 &  &  &  &  & \\\frac{1}{2} & -2 & 6 & 0 &  &  &  & \\- \frac{2}{3} & \frac{5}{2} & -5 & 10 & 0 &  &  & \\\frac{11}{12} & -4 & \frac{15}{2} & -10 & 15 & 0 &  & \\- \frac{3}{4} & \frac{77}{12} & -14 & \frac{35}{2} & - \frac{35}{2} & 21 & 0 & \\- \frac{11}{6} & -6 & \frac{77}{3} & - \frac{112}{3} & 35 & -28 & 28 & 0 \end{bmatrix}.
$$

The matrix $\mathcal{S}_{8}$ is related to matrix $e^{\mathcal{P}_{8}}$ by the identity $e^{\mathcal{P}_{8}}=e\cdot\left(\mathcal{S}_{8}\cdot \mathcal{P}_{8}\cdot \mathcal{S}_{8}^{-1}\right)$ and even more connections involving these matrices can be found in{{< cite "CHEON200149" >}}.

{{< /example >}}

Finally, we report sine and cosine function applications in {{< xref "table:sin:cos:matrices:functions" "full" >}}; finally, Equation {{< eqref "eq:matrices:functions:sin:cos:identity" >}} shows that the identity $\sin^{2}\,z + \cos^{2}\,z=1$ is preserved by the framework of matrices functions and even more trigonometric identities can be checked; for example, the polynomial

$$
\begin{aligned}
{SS_{ 8 }}{\left (z \right )} &= - \frac{z^{7}}{5040} \cos{\left (2 \right )} + z^{6} \left(- \frac{1}{720} \sin{\left (2 \right )} + \frac{1}{360} \cos{\left (2 \right )}\right) \\
&+ z^{5} \left(- \frac{1}{120} \cos{\left (2 \right )} + \frac{1}{60} \sin{\left (2 \right )}\right) + z^{4} \left(- \frac{1}{24} \sin{\left (2 \right )} - \frac{1}{36} \cos{\left (2 \right )}\right) \\
&+ z^{3} \left(- \frac{1}{9} \sin{\left (2 \right )} + \frac{1}{18} \cos{\left (2 \right )}\right)  + z^{2} \left(\frac{7}{15} \cos{\left (2 \right )} + \frac{1}{6} \sin{\left (2 \right )}\right) \\
&+ z \left(- \frac{19}{45} \cos{\left (2 \right )} + \frac{14}{15} \sin{\left (2 \right )}\right) - \frac{19}{45} \sin{\left (2 \right )} - \frac{286}{315} \cos{\left (2 \right )}
\end{aligned}
$$

interpolates the function $f(\theta)=\sin(2\,\theta)$ which allows us to check the identity $\sin(2\,\theta)=2\,\sin\theta\,\cos\theta$ for a Riordan matrix $\theta$, formally $SS(\theta) = 2\,S(\theta)\,C(\theta)$.

{{< fullwidthtable label="table:sin:cos:matrices:functions" >}}

| Function | Matrix |
|:--|:--|
| $\sin{\mathcal{P}_{8}} = S_{8}\left( \mathcal{P}_{8}\right)$ | $\displaystyle \begin{bmatrix}\sin{\,1} &  &  &  &  &  &  & \\\cos\,{\,1} & \sin{\,1} &  &  &  &  &  & \\- \sin{\,1} + \cos\,{\,1} & 2 \cos\,{\,1} & \sin{\,1} &  &  &  &  & \\- 3 \sin{\,1} & 3 \sqrt{2} \cos\,{\left (\frac{\pi}{4} + 1 \right )} & 3 \cos\,{\,1} & \sin{\,1} &  &  &  & \\- 6 \sin{\,1} - 5 \cos\,{\,1} & - 12 \sin{\,1} & 6 \sqrt{2} \cos\,{\left (\frac{\pi}{4} + 1 \right )} & 4 \cos\,{\,1} & \sin{\,1} &  &  & \\- 23 \cos\,{\,1} - 5 \sin{\,1} & - 30 \sin{\,1} - 25 \cos\,{\,1} & - 30 \sin{\,1} & 10 \sqrt{2} \cos\,{\left (\frac{\pi}{4} + 1 \right )} & 5 \cos\,{\,1} & \sin{\,1} &  & \\- 74 \cos\,{\,1} + 33 \sin{\,1} & - 138 \cos\,{\,1} - 30 \sin{\,1} & - 90 \sin{\,1} - 75 \cos\,{\,1} & - 60 \sin{\,1} & 15 \sqrt{2} \cos\,{\left (\frac{\pi}{4} + 1 \right )} & 6 \cos\,{\,1} & \sin{\,1} & \\- 161 \cos\,{\,1} + 266 \sin{\,1} & - 518 \cos\,{\,1} + 231 \sin{\,1} & - 483 \cos\,{\,1} - 105 \sin{\,1} & - 210 \sin{\,1} - 175 \cos\,{\,1} & - 105 \sin{\,1} & 21 \sqrt{2} \cos\,{\left (\frac{\pi}{4} + 1 \right )} & 7 \cos\,{\,1} & \sin{\,1}\end{bmatrix}$ |
| $\cos\,{\mathcal{P}_{8}} = C_{8}\left( \mathcal{P}_{8}\right)$ | $\displaystyle \begin{bmatrix}\cos\,{\,1} &  &  &  &  &  &  & \\- \sin{\,1} & \cos\,{\,1} &  &  &  &  &  & \\- \sin{\,1} - \cos\,{\,1} & - 2 \sin{\,1} & \cos\,{\,1} &  &  &  &  & \\- 3 \cos\,{\,1} & - 3 \sqrt{2} \sin{\left (\frac{\pi}{4} + 1 \right )} & - 3 \sin{\,1} & \cos\,{\,1} &  &  &  & \\- 6 \cos\,{\,1} + 5 \sin{\,1} & - 12 \cos\,{\,1} & - 6 \sqrt{2} \sin{\left (\frac{\pi}{4} + 1 \right )} & - 4 \sin{\,1} & \cos\,{\,1} &  &  & \\- 5 \cos\,{\,1} + 23 \sin{\,1} & - 30 \cos\,{\,1} + 25 \sin{\,1} & - 30 \cos\,{\,1} & - 10 \sqrt{2} \sin{\left (\frac{\pi}{4} + 1 \right )} & - 5 \sin{\,1} & \cos\,{\,1} &  & \\33 \cos\,{\,1} + 74 \sin{\,1} & - 30 \cos\,{\,1} + 138 \sin{\,1} & - 90 \cos\,{\,1} + 75 \sin{\,1} & - 60 \cos\,{\,1} & - 15 \sqrt{2} \sin{\left (\frac{\pi}{4} + 1 \right )} & - 6 \sin{\,1} & \cos\,{\,1} & \\161 \sin{\,1} + 266 \cos\,{\,1} & 231 \cos\,{\,1} + 518 \sin{\,1} & - 105 \cos\,{\,1} + 483 \sin{\,1} & - 210 \cos\,{\,1} + 175 \sin{\,1} & - 105 \cos\,{\,1} & - 21 \sqrt{2} \sin{\left (\frac{\pi}{4} + 1 \right )} & - 7 \sin{\,1} & \cos\,{\,1}\end{bmatrix}$ |
| $\sin{\mathcal{C}_{8}} = {S_{ 8 }}{\left (\mathcal{C}_{ 8 } \right )}$ | $\displaystyle \begin{bmatrix}\sin{\,1} &  &  &  &  &  &  & \\\cos\,{\,1} & \sin{\,1} &  &  &  &  &  & \\- \sin{\,1} + 2 \cos\,{\,1} & 2 \cos\,{\,1} & \sin{\,1} &  &  &  &  & \\- \frac{11}{2} \sin{\,1} + 4 \cos\,{\,1} & - 3 \sin{\,1} + 5 \cos\,{\,1} & 3 \cos\,{\,1} & \sin{\,1} &  &  &  & \\- 25 \sin{\,1} + \frac{11}{3} \cos\,{\,1} & - 19 \sin{\,1} + 10 \cos\,{\,1} & - 6 \sin{\,1} + 9 \cos\,{\,1} & 4 \cos\,{\,1} & \sin{\,1} &  &  & \\- \frac{1231}{12} \sin{\,1} - \frac{106}{3} \cos\,{\,1} & - 93 \sin{\,1} - \frac{11}{3} \cos\,{\,1} & - \frac{87}{2} \sin{\,1} + 18 \cos\,{\,1} & - 10 \sin{\,1} + 14 \cos\,{\,1} & 5 \cos\,{\,1} & \sin{\,1} &  & \\- \frac{2171}{6} \sin{\,1} - \frac{11209}{30} \cos\,{\,1} & - \frac{775}{2} \sin{\,1} - \frac{698}{3} \cos\,{\,1} & - 231 \sin{\,1} - 37 \cos\,{\,1} & - 82 \sin{\,1} + 28 \cos\,{\,1} & - 15 \sin{\,1} + 20 \cos\,{\,1} & 6 \cos\,{\,1} & \sin{\,1} & \\- \frac{156113}{60} \cos\,{\,1} - \frac{12301}{15} \sin{\,1} & - \frac{61583}{30} \cos\,{\,1} - \frac{14863}{12} \sin{\,1} & - \frac{3953}{4} \sin{\,1} - \frac{1595}{2} \cos\,{\,1} & - 472 \sin{\,1} - \frac{349}{3} \cos\,{\,1} & - \frac{275}{2} \sin{\,1} + 40 \cos\,{\,1} & - 21 \sin{\,1} + 27 \cos\,{\,1} & 7 \cos\,{\,1} & \sin{\,1}\end{bmatrix}$ |
| $\cos\,{\mathcal{C}_{8}} = {C_{ 8 }}{\left (\mathcal{C}_{ 8 } \right )}$ | $\displaystyle \begin{bmatrix}\cos\,{\,1} &  &  &  &  &  &  & \\- \sin{\,1} & \cos\,{\,1} &  &  &  &  &  & \\- 2 \sin{\,1} - \cos\,{\,1} & - 2 \sin{\,1} & \cos\,{\,1} &  &  &  &  & \\- 4 \sin{\,1} - \frac{11}{2} \cos\,{\,1} & - 5 \sin{\,1} - 3 \cos\,{\,1} & - 3 \sin{\,1} & \cos\,{\,1} &  &  &  & \\- 25 \cos\,{\,1} - \frac{11}{3} \sin{\,1} & - 19 \cos\,{\,1} - 10 \sin{\,1} & - 9 \sin{\,1} - 6 \cos\,{\,1} & - 4 \sin{\,1} & \cos\,{\,1} &  &  & \\- \frac{1231}{12} \cos\,{\,1} + \frac{106}{3} \sin{\,1} & - 93 \cos\,{\,1} + \frac{11}{3} \sin{\,1} & - \frac{87}{2} \cos\,{\,1} - 18 \sin{\,1} & - 14 \sin{\,1} - 10 \cos\,{\,1} & - 5 \sin{\,1} & \cos\,{\,1} &  & \\- \frac{2171}{6} \cos\,{\,1} + \frac{11209}{30} \sin{\,1} & - \frac{775}{2} \cos\,{\,1} + \frac{698}{3} \sin{\,1} & - 231 \cos\,{\,1} + 37 \sin{\,1} & - 82 \cos\,{\,1} - 28 \sin{\,1} & - 20 \sin{\,1} - 15 \cos\,{\,1} & - 6 \sin{\,1} & \cos\,{\,1} & \\- \frac{12301}{15} \cos\,{\,1} + \frac{156113}{60} \sin{\,1} & - \frac{14863}{12} \cos\,{\,1} + \frac{61583}{30} \sin{\,1} & - \frac{3953}{4} \cos\,{\,1} + \frac{1595}{2} \sin{\,1} & - 472 \cos\,{\,1} + \frac{349}{3} \sin{\,1} & - \frac{275}{2} \cos\,{\,1} - 40 \sin{\,1} & - 27 \sin{\,1} - 21 \cos\,{\,1} & - 7 \sin{\,1} & \cos\,{\,1}\end{bmatrix}$ |
| $\sin{\mathcal{S}_{8}} = {S_{ 8 }}{\left (\mathcal{S}_{ 8 } \right )}$ | $\displaystyle \begin{bmatrix}\sin{\,1} &  &  &  &  &  &  & \\\cos\,{\,1} & \sin{\,1} &  &  &  &  &  & \\- \frac{3}{2} \sin{\,1} + \cos\,{\,1} & 3 \cos\,{\,1} & \sin{\,1} &  &  &  &  & \\- \frac{13}{2} \sin{\,1} - 2 \cos\,{\,1} & - 9 \sin{\,1} + 7 \cos\,{\,1} & 6 \cos\,{\,1} & \sin{\,1} &  &  &  & \\- \frac{199}{6} \cos\,{\,1} - \frac{35}{2} \sin{\,1} & - \frac{145}{2} \sin{\,1} - 15 \cos\,{\,1} & - 30 \sin{\,1} + 25 \cos\,{\,1} & 10 \cos\,{\,1} & \sin{\,1} &  &  & \\- \frac{862}{3} \cos\,{\,1} + \frac{611}{8} \sin{\,1} & - \frac{725}{2} \sin{\,1} - \frac{1053}{2} \cos\,{\,1} & - \frac{765}{2} \sin{\,1} - 60 \cos\,{\,1} & - 75 \sin{\,1} + 65 \cos\,{\,1} & 15 \cos\,{\,1} & \sin{\,1} &  & \\- \frac{14601}{8} \cos\,{\,1} + \frac{61775}{24} \sin{\,1} & - \frac{43337}{6} \cos\,{\,1} + \frac{7399}{8} \sin{\,1} & - \frac{5915}{2} \sin{\,1} - \frac{7553}{2} \cos\,{\,1} & - \frac{2765}{2} \sin{\,1} - 175 \cos\,{\,1} & - \frac{315}{2} \sin{\,1} + 140 \cos\,{\,1} & 21 \cos\,{\,1} & \sin{\,1} & \\\frac{24757}{12} \cos\,{\,1} + \frac{128564}{3} \sin{\,1} & - \frac{145395}{2} \cos\,{\,1} + \frac{921235}{12} \sin{\,1} & - \frac{221977}{3} \cos\,{\,1} + \frac{8211}{2} \sin{\,1} & - 15120 \sin{\,1} - \frac{53557}{3} \cos\,{\,1} & - 3955 \sin{\,1} - 420 \cos\,{\,1} & - 294 \sin{\,1} + 266 \cos\,{\,1} & 28 \cos\,{\,1} & \sin{\,1}\end{bmatrix}$ |
| $\cos\,{\mathcal{S}_{8}} = {C_{ 8 }}{\left (\mathcal{S}_{ 8 } \right )}$ | $\displaystyle \begin{bmatrix}\cos\,{\,1} &  &  &  &  &  &  & \\- \sin{\,1} & \cos\,{\,1} &  &  &  &  &  & \\- \sin{\,1} - \frac{3}{2} \cos\,{\,1} & - 3 \sin{\,1} & \cos\,{\,1} &  &  &  &  & \\- \frac{13}{2} \cos\,{\,1} + 2 \sin{\,1} & - 7 \sin{\,1} - 9 \cos\,{\,1} & - 6 \sin{\,1} & \cos\,{\,1} &  &  &  & \\- \frac{35}{2} \cos\,{\,1} + \frac{199}{6} \sin{\,1} & - \frac{145}{2} \cos\,{\,1} + 15 \sin{\,1} & - 25 \sin{\,1} - 30 \cos\,{\,1} & - 10 \sin{\,1} & \cos\,{\,1} &  &  & \\\frac{611}{8} \cos\,{\,1} + \frac{862}{3} \sin{\,1} & - \frac{725}{2} \cos\,{\,1} + \frac{1053}{2} \sin{\,1} & - \frac{765}{2} \cos\,{\,1} + 60 \sin{\,1} & - 65 \sin{\,1} - 75 \cos\,{\,1} & - 15 \sin{\,1} & \cos\,{\,1} &  & \\\frac{61775}{24} \cos\,{\,1} + \frac{14601}{8} \sin{\,1} & \frac{7399}{8} \cos\,{\,1} + \frac{43337}{6} \sin{\,1} & - \frac{5915}{2} \cos\,{\,1} + \frac{7553}{2} \sin{\,1} & - \frac{2765}{2} \cos\,{\,1} + 175 \sin{\,1} & - 140 \sin{\,1} - \frac{315}{2} \cos\,{\,1} & - 21 \sin{\,1} & \cos\,{\,1} & \\- \frac{24757}{12} \sin{\,1} + \frac{128564}{3} \cos\,{\,1} & \frac{921235}{12} \cos\,{\,1} + \frac{145395}{2} \sin{\,1} & \frac{8211}{2} \cos\,{\,1} + \frac{221977}{3} \sin{\,1} & - 15120 \cos\,{\,1} + \frac{53557}{3} \sin{\,1} & - 3955 \cos\,{\,1} + 420 \sin{\,1} & - 266 \sin{\,1} - 294 \cos\,{\,1} & - 28 \sin{\,1} & \cos\,{\,1}\end{bmatrix}$ |

$\sin{\mathcal{P}_{8}}$, $\cos{\mathcal{P}_{8}}$, $\sin{\mathcal{C}_{8}}$, $\cos{\mathcal{C}_{8}}$, $\sin{\mathcal{S}_{8}}$ and $\cos{\mathcal{S}_{8}}$

{{< /fullwidthtable >}}

## Jordan canonical form

We begin this section with necessary definitions about Jordan canonical forms to help the computation of matrices functions.

Let $A\in\mathbb{R}^{m\times m}$ be a square matrix and $\Phi_{i,j} \in\prod_{m-1}$ a generalized Lagrange base, so $Z_{i,j}^{[A]} = \Phi_{i,j}(A)$ denotes the $j$-th *component matrix* of $A$ relative to its $i$-th eigenvalue (from here on, we just write $Z_{i,j}$ to keep clean the notation when no confusion arises).

Component matrices enjoy the properties

- they are linearly independent and don't depend on function $f$,
- they commute respect the product, $Z_{ij}Z_{kr}= Z_{kr}Z_{ij}$,
- $Z_{ij}Z_{kr}=O$ if $i\neq k$,
- $Z_{i1}Z_{ij}=Z_{ij}$ if $j > 0$,
- $Z_{i2}Z_{ij}=jZ_{i,j+1}$ if $j > 0$,
- $Z_{ij}=\frac{Z_{i2}^{j-1}}{(j-1)!}$ if $j > 1$,
- $Z_{i2}^{m_{i}}=O$ for $i\in\lbrace 1,\ldots,\nu\rbrace$,
- $I = \sum_{i=1}^{\nu}{Z_{i1}}$ from $f(z)=1$, and
- $Z_{i2} = Z_{i1}(A-\lambda_{i}I)$ from $f(z)=z-\lambda_{i}$, for $i\in\lbrace 1,\ldots,\nu\rbrace$,

whose proofs can be found in{{< cite "BT1998,LT2002" >}} together with more arguments and applications.

{{< example >}}

Component matrices relative to $\mathcal{P}_{8}$ are

$$
Z_{1,1} = \begin{bmatrix}1 &  &  &  &  &  &  & \\ & 1 &  &  &  &  &  & \\ &  & 1 &  &  &  &  & \\ &  &  & 1 &  &  &  & \\ &  &  &  & 1 &  &  & \\ &  &  &  &  & 1 &  & \\ &  &  &  &  &  & 1 & \\ &  &  &  &  &  &  & 1\end{bmatrix},
$$

$$
Z_{1,2} = \begin{bmatrix} &  &  &  &  &  &  & \\1 &  &  &  &  &  &  & \\1 & 2 &  &  &  &  &  & \\1 & 3 & 3 &  &  &  &  & \\1 & 4 & 6 & 4 &  &  &  & \\1 & 5 & 10 & 10 & 5 &  &  & \\1 & 6 & 15 & 20 & 15 & 6 &  & \\1 & 7 & 21 & 35 & 35 & 21 & 7 & \end{bmatrix},
$$

$$
Z_{1,3} = \begin{bmatrix} &  &  &  &  &  &  & \\ &  &  &  &  &  &  & \\1 &  &  &  &  &  &  & \\3 & 3 &  &  &  &  &  & \\7 & 12 & 6 &  &  &  &  & \\15 & 35 & 30 & 10 &  &  &  & \\31 & 90 & 105 & 60 & 15 &  &  & \\63 & 217 & 315 & 245 & 105 & 21 &  & \end{bmatrix},
$$

$$
Z_{1,4} = \begin{bmatrix} &  &  &  &  &  &  & \\ &  &  &  &  &  &  & \\ &  &  &  &  &  &  & \\1 &  &  &  &  &  &  & \\6 & 4 &  &  &  &  &  & \\25 & 30 & 10 &  &  &  &  & \\90 & 150 & 90 & 20 &  &  &  & \\301 & 630 & 525 & 210 & 35 &  &  & \end{bmatrix},
$$

$$
Z_{1,5} = \begin{bmatrix} &  &  &  &  &  &  & \\ &  &  &  &  &  &  & \\ &  &  &  &  &  &  & \\ &  &  &  &  &  &  & \\1 &  &  &  &  &  &  & \\10 & 5 &  &  &  &  &  & \\65 & 60 & 15 &  &  &  &  & \\350 & 455 & 210 & 35 &  &  &  & \end{bmatrix},
$$

$$
Z_{1,6} = \begin{bmatrix} &  &  &  &  &  &  & \\ &  &  &  &  &  &  & \\ &  &  &  &  &  &  & \\ &  &  &  &  &  &  & \\ &  &  &  &  &  &  & \\1 &  &  &  &  &  &  & \\15 & 6 &  &  &  &  &  & \\140 & 105 & 21 &  &  &  &  & \end{bmatrix},
$$

$$
Z_{1,7} = \begin{bmatrix} &  &  &  &  &  &  & \\ &  &  &  &  &  &  & \\ &  &  &  &  &  &  & \\ &  &  &  &  &  &  & \\ &  &  &  &  &  &  & \\ &  &  &  &  &  &  & \\1 &  &  &  &  &  &  & \\21 & 7 &  &  &  &  &  & \end{bmatrix}
\quad\text{and}\quad Z_{1,8} = \begin{bmatrix} &  &  &  &  &  &  & \\ &  &  &  &  &  &  & \\ &  &  &  &  &  &  & \\ &  &  &  &  &  &  & \\ &  &  &  &  &  &  & \\ &  &  &  &  &  &  & \\ &  &  &  &  &  &  & \\1 &  &  &  &  &  &  & \end{bmatrix};
$$

in parallel, corresponding component matrices for $\mathcal{C}_{8}$ and $\mathcal{S}_{8}$ can be computed in a similar way.

{{< /example >}}

Let $\boldsymbol{v}\in\mathbb{R}^{m}$ be a *non-zero* vector to define a set of subspaces

$$
\mathcal{M}_{i} = \left\lbrace \boldsymbol{x}_{i,j} = Z_{i,2}^{j-1}\,Z_{i,1}\,\boldsymbol{v},\,j\in\lbrace1,\ldots,m_{i}\rbrace\right\rbrace, \quad i\in \lbrace 1,\ldots,\nu \rbrace,
$$

where $\dim(\mathcal{M}_{i})=m_{i}$; moreover, vectors $\boldsymbol{x}_{i,j}$ are linearly independent, therefore $\mathcal{M}_{q}\cap\mathcal{M}_{w}=\emptyset$ if $q\neq w$.

{{< lemma >}}

Let $\lambda_{i}\in\sigma(A)$, then vectors $\boldsymbol{x}_{i,j}\in\mathcal{M}_{i}$ satisfy the recurrences

$$
\begin{aligned}
A\,\boldsymbol{x}_{i,j} &= \lambda_{i}\,\boldsymbol{x}_{i,j} + \boldsymbol{x}_{i,j+1} , \quad j\in \lbrace 1,\ldots,m_{i}-1 \rbrace  \\
A\,\boldsymbol{x}_{i,m_{i}} &= \lambda_{i}\,\boldsymbol{x}_{i,m_{i}};
\end{aligned}
$$

for this reason, they are also called *generalized eigenvectors*.

{{< /lemma >}}

{{< proof >}}

Recall that $Z_{i2} = Z_{i,1}\,(A-\lambda_{i}I)$, then let $j\in \lbrace 1,\ldots,m_{i}-1 \rbrace$ in

$$
\begin{aligned}
\boldsymbol{x}_{i,j+1} &= Z_{i,2}^{j}\,Z_{i,1}\,\boldsymbol{v} = Z_{i,2}^{j-1}\,Z_{i,2}\,Z_{i,1}\,\boldsymbol{v} \\
&= Z_{i,2}^{j-1}\,Z_{i,1}\,Z_{i,2}\,\boldsymbol{v}
= Z_{i,2}^{j-1}\,Z_{i,1}\,Z_{i,1}\,(A-\lambda_{i}I)\,\boldsymbol{v} \\
&= Z_{i,2}^{j-1}\,Z_{i,1}\,(A-\lambda_{i}I)\,\boldsymbol{v}
= (A-\lambda_{i}I)\,Z_{i,2}^{j-1}\,Z_{i,1}\,\boldsymbol{v} \\
&= (A-\lambda_{i}I)\,\boldsymbol{x}_{i,j}
\end{aligned}
$$

where the facts (i) $Z_{ij}Z_{kr}= Z_{kr}Z_{ij}$, (ii) $Z_{i1}Z_{ij}=Z_{ij}$ and (iii) the linear independence of component matrices justify the derivation steps in the branches above, respectively. This proves the first recurrence; on the other hand, consider

$$
Z_{i,2}\,\boldsymbol{x}_{i,m_{i}} =  Z_{i,2}\,Z_{i,2}^{m_{i}-1}\,Z_{i,1}\,\boldsymbol{v} = Z_{i,2}^{m_{i}}\,Z_{i,1}\,\boldsymbol{v} = \boldsymbol{0}
$$

which holds because $Z_{i,2}^{m_{i}}=O$, proving the second recurrence.

{{< /proof >}}

{{< example label="example:pascal:generalized:eigenvectors" >}}

$\mathcal{P}_{8}$'s component matrices are used to build the set of *generalized eigenvectors*

$$
\boldsymbol{x}_{1,1} = \begin{bmatrix}\alpha_{0}\\\alpha_{1}\\\alpha_{2}\\\alpha_{3}\\\alpha_{4}\\\alpha_{5}\\\alpha_{6}\\\alpha_{7}\end{bmatrix}, \quad \boldsymbol{x}_{1,2} = \begin{bmatrix}0\\\alpha_{0}\\\alpha_{0} + 2 \alpha_{1}\\\alpha_{0} + 3 \alpha_{1} + 3 \alpha_{2}\\\alpha_{0} + 4 \alpha_{1} + 6 \alpha_{2} + 4 \alpha_{3}\\\alpha_{0} + 5 \alpha_{1} + 10 \alpha_{2} + 10 \alpha_{3} + 5 \alpha_{4}\\\alpha_{0} + 6 \alpha_{1} + 15 \alpha_{2} + 20 \alpha_{3} + 15 \alpha_{4} + 6 \alpha_{5}\\\alpha_{0} + 7 \alpha_{1} + 21 \alpha_{2} + 35 \alpha_{3} + 35 \alpha_{4} + 21 \alpha_{5} + 7 \alpha_{6}\end{bmatrix},
$$

$$
\boldsymbol{x}_{1,3} = \begin{bmatrix}0\\0\\2 \alpha_{0}\\6 \alpha_{0} + 6 \alpha_{1}\\14 \alpha_{0} + 24 \alpha_{1} + 12 \alpha_{2}\\30 \alpha_{0} + 70 \alpha_{1} + 60 \alpha_{2} + 20 \alpha_{3}\\62 \alpha_{0} + 180 \alpha_{1} + 210 \alpha_{2} + 120 \alpha_{3} + 30 \alpha_{4}\\126 \alpha_{0} + 434 \alpha_{1} + 630 \alpha_{2} + 490 \alpha_{3} + 210 \alpha_{4} + 42 \alpha_{5}\end{bmatrix},
$$

$$
\boldsymbol{x}_{1,4} = \begin{bmatrix}0\\0\\0\\6 \alpha_{0}\\36 \alpha_{0} + 24 \alpha_{1}\\150 \alpha_{0} + 180 \alpha_{1} + 60 \alpha_{2}\\540 \alpha_{0} + 900 \alpha_{1} + 540 \alpha_{2} + 120 \alpha_{3}\\1806 \alpha_{0} + 3780 \alpha_{1} + 3150 \alpha_{2} + 1260 \alpha_{3} + 210 \alpha_{4}\end{bmatrix},
$$

$$
\boldsymbol{x}_{1,5} = \begin{bmatrix}0\\0\\0\\0\\24 \alpha_{0}\\240 \alpha_{0} + 120 \alpha_{1}\\1560 \alpha_{0} + 1440 \alpha_{1} + 360 \alpha_{2}\\8400 \alpha_{0} + 10920 \alpha_{1} + 5040 \alpha_{2} + 840 \alpha_{3}\end{bmatrix},
$$

$$
\boldsymbol{x}_{1,6} = \begin{bmatrix}0\\0\\0\\0\\0\\120 \alpha_{0}\\1800 \alpha_{0} + 720 \alpha_{1}\\16800 \alpha_{0} + 12600 \alpha_{1} + 2520 \alpha_{2}\end{bmatrix},
$$

$$
\boldsymbol{x}_{1,7} = \begin{bmatrix}0\\0\\0\\0\\0\\0\\720 \alpha_{0}\\15120 \alpha_{0} + 5040 \alpha_{1}\end{bmatrix}
\quad\text{and}\quad \boldsymbol{x}_{1,8} = \begin{bmatrix}0\\0\\0\\0\\0\\0\\0\\5040 \alpha_{0}\end{bmatrix},
$$

where $\boldsymbol{v} = [\alpha_{0}, \ldots, \alpha_{7}]^{T} \in \mathbb{C}^{8}$.

{{< /example >}}

The recurrences can be merged in matrix notation as $A\,X_{i} = X_{i}\,J_{i}$ where $\displaystyle X_{i}  = \left[\boldsymbol{x}_{i,1},\ldots,\boldsymbol{x}_{i,m_{i}} \right]\in\mathbb{R}^{m\times m_{i}}$ and

$$
J_{i}   = \left[ \begin{array}{cccc}
\lambda_{i} \\
1 & \lambda_{i} \\
& \ddots & \ddots \\
& & 1 &\lambda_{i}
\end{array} \right] \in\mathbb{R}^{m_{i}\times m_{i}};
$$

at last, each $J_{i}$ is called the *Jordan block* of the eigenvalue $\lambda_{i}$. Collecting matrices $X_{i}$ and $J_{i}$ for $i\in \lbrace 1,\ldots,\nu \rbrace$, the *Jordan canonical form* of $A$ is defined by the relation $A\,X = X\, J$, where $\displaystyle X = \left[X_{1},\ldots,X_{\nu} \right]\in\mathbb{R}^{m\times m}$ and

$$
J = \left[ \begin{array}{ccc}
J_{1} \\
& \ddots \\
& & J_{\nu}
\end{array} \right] \in\mathbb{R}^{m\times m}
$$

with respect to an arbitrary vector $\boldsymbol{v}\in\mathbb{R}^{m}$; finally, if $X$ is non-singular then matrices $A$ and $X^{-1}\,A\,X = J$ are *similar*, $A \sim_{X} J$ in symbols.

{{< remark >}}

Column composition of vectors in {{< xref "example:pascal:generalized:eigenvectors" "full" >}} yields the matrix $\displaystyle X = \left[\boldsymbol{x}_{1,1}\quad\boldsymbol{x}_{1,2}\quad \boldsymbol{x}_{1,3}\quad\boldsymbol{x}_{1,4}\quad \boldsymbol{x}_{1,5}\quad\boldsymbol{x}_{1,6}\quad\boldsymbol{x}_{1,7}\quad \boldsymbol{x}_{1,8}\right]$ which is the most abstract matrix such that $\mathcal{P}_{8}~\sim_{X}~J$. In fact, it shows that there are *uncountably many* matrices $\hat{X}$ such that $\mathcal{P}_{8} \sim_{\hat{X}} J$ by choosing different real values for the components of the vector $\boldsymbol{v}$.

{{< /remark >}}

This derivations allow us to compute functions of matrices in a easier way, with the help of the following

{{< lemma >}}

Let $f$ be a function defined on $\sigma(A)$ and $g$ the corresponding Hermite interpolating polynomial. Then

$$
A \sim_{X} J \rightarrow g(A) \sim_{X} g(J),
$$

for a matrix $X$ which depends on an arbitrary vector $\boldsymbol{v}\in\mathbb{R}^{m}$.

{{< /lemma >}}

{{< proof >}}

By definition of similarity relation $X^{-1}\,A\,X = J$, application of $g$ to both members preserves the identity $g(X^{-1}\,A\,X) = g(J)$; finally, since $g$ is a linear combination of powers being a polynomial, $\left(X^{-1}\,A\,X\right)^{i} = X^{-1}\,A^{i}\,X$ entails $X^{-1}\,g(A)\,X = g(J)$, as required.

{{< /proof >}}

Previous lemma ensures that $A \sim_{X} J\rightarrow g(A) = X\,g(J)\,X^{-1}$ and allows us to compute $f(A)$: in words, the procedure consists of, first, finding matrices $X$ and $J$; second, compute $g(J)$; third, multiply it by $X$ on the left side and by $X^{-1}$ on the right side. Now, to study the application of $f$ to $J$ we can focus on the application of $f$ to the Jordan block $J_{i}$ due to the block-wise structure of matrix $J$ and, lately, compose results block-wise as well.

{{< remark >}}

Since the Jordan block $J_{i}$ is a $m_{i}$-minor of the Riordan array $\left(\lambda_{i}+t, t\right)$ then it shares the same base of polynomials shown in Equation {{< eqref "eq:generalized-Lagrange-polynomials-RA" >}}, hence for a function $f$ defined on $\sigma(J_{i})$, the application $f(J_{i})$ yields the Toeplitz matrix

$$
\begin{bmatrix}f{\left (\lambda_{i} \right )} &  &  &  &  &  &  & \\\frac{d}{d \lambda_{i}} f{\left (\lambda_{i} \right )} & f{\left (\lambda_{i} \right )} &  &  &  &  &  & \\\frac{1}{2} \frac{d^{2}}{d \lambda_{i}^{2}}  f{\left (\lambda_{i} \right )} & \frac{d}{d \lambda_{i}} f{\left (\lambda_{i} \right )} & f{\left (\lambda_{i} \right )} &  &  &  &  & \\\frac{1}{6} \frac{d^{3}}{d \lambda_{i}^{3}}  f{\left (\lambda_{i} \right )} & \frac{1}{2} \frac{d^{2}}{d \lambda_{i}^{2}}  f{\left (\lambda_{i} \right )} & \frac{d}{d \lambda_{i}} f{\left (\lambda_{i} \right )} & f{\left (\lambda_{i} \right )} &  &  &  & \\\frac{1}{24} \frac{d^{4}}{d \lambda_{i}^{4}}  f{\left (\lambda_{i} \right )} & \frac{1}{6} \frac{d^{3}}{d \lambda_{i}^{3}}  f{\left (\lambda_{i} \right )} & \frac{1}{2} \frac{d^{2}}{d \lambda_{i}^{2}}  f{\left (\lambda_{i} \right )} & \frac{d}{d \lambda_{i}} f{\left (\lambda_{i} \right )} & f{\left (\lambda_{i} \right )} &  &  & \\\frac{1}{120} \frac{d^{5}}{d \lambda_{i}^{5}}  f{\left (\lambda_{i} \right )} & \frac{1}{24} \frac{d^{4}}{d \lambda_{i}^{4}}  f{\left (\lambda_{i} \right )} & \frac{1}{6} \frac{d^{3}}{d \lambda_{i}^{3}}  f{\left (\lambda_{i} \right )} & \frac{1}{2} \frac{d^{2}}{d \lambda_{i}^{2}}  f{\left (\lambda_{i} \right )} & \frac{d}{d \lambda_{i}} f{\left (\lambda_{i} \right )} & f{\left (\lambda_{i} \right )} &  & \\ \vdots &  \vdots &  \vdots &  \vdots &  \vdots &  \vdots & \ddots & \\\frac{1}{(m_{i}-1)!} \frac{d^{m_{i}-1}}{d \lambda_{i}^{m_{i}-1}}  f{\left (\lambda_{i} \right )} & \frac{1}{(m_{i}-2)!} \frac{d^{m_{i}-2}}{d \lambda_{i}^{m_{i}-2}}  f{\left (\lambda_{i} \right )} & \ldots & \ldots & \ldots & \ldots & \frac{d}{d \lambda_{i}} f{\left (\lambda_{i} \right )} & f{\left (\lambda_{i} \right )}\end{bmatrix}.
$$

{{< /remark >}}

We show columns for the family of functions studied in previous sections for a minor $8\times8$:

$$
J_{i}^{r} \boldsymbol{e}_{1}        = \begin{bmatrix}\frac{{\left(r\right)}_{1} \lambda_{i}^{r}}{0!}\\\frac{{\left(r\right)}_{i}}{1!} \lambda_{i}^{r - 1}\\\frac{{\left(r\right)}_{2}}{2!} \lambda_{i}^{r - 2}\\\frac{{\left(r\right)}_{3}}{3!} \lambda_{i}^{r - 3}\\\frac{{\left(r\right)}_{4}}{4!} \lambda_{i}^{r - 4}\\\frac{{\left(r\right)}_{5}}{5!} \lambda_{i}^{r - 5}\\\frac{{\left(r\right)}_{6}}{6!} \lambda_{i}^{r - 6}\\\frac{{\left(r\right)}_{7}}{7!} \lambda_{i}^{r - 7}\end{bmatrix},\quad
\frac{\boldsymbol{e}_{1}}{J_{i}}    = \begin{bmatrix}\frac{1}{\lambda_{i}}\\- \frac{1}{\lambda_{i}^{2}}\\\frac{1}{\lambda_{i}^{3}}\\- \frac{1}{\lambda_{i}^{4}}\\\frac{1}{\lambda_{i}^{5}}\\- \frac{1}{\lambda_{i}^{6}}\\\frac{1}{\lambda_{i}^{7}}\\- \frac{1}{\lambda_{i}^{8}}\end{bmatrix},\quad
\sqrt{J_{i}} \boldsymbol{e}_{1}     = \begin{bmatrix}\sqrt{\lambda_{i}}\\\frac{1}{2 \sqrt{\lambda_{i}}}\\- \frac{1}{8 \lambda_{i}^{\frac{3}{2}}}\\\frac{1}{16 \lambda_{i}^{\frac{5}{2}}}\\- \frac{5}{128 \lambda_{i}^{\frac{7}{2}}}\\\frac{7}{256 \lambda_{i}^{\frac{9}{2}}}\\- \frac{21}{1024 \lambda_{i}^{\frac{11}{2}}}\\\frac{33}{2048 \lambda_{i}^{\frac{13}{2}}}\end{bmatrix},
$$

$$
e^{J_{i} \alpha} \boldsymbol{e}_{1} = \begin{bmatrix}e^{\alpha \lambda_{i}}\\\alpha e^{\alpha \lambda_{i}}\\\frac{\alpha^{2}}{2} e^{\alpha \lambda_{i}}\\\frac{\alpha^{3}}{6} e^{\alpha \lambda_{i}}\\\frac{\alpha^{4}}{24} e^{\alpha \lambda_{i}}\\\frac{\alpha^{5}}{120} e^{\alpha \lambda_{i}}\\\frac{\alpha^{6}}{720} e^{\alpha \lambda_{i}}\\\frac{\alpha^{7}}{5040} e^{\alpha \lambda_{i}}\end{bmatrix}, \quad
\log{\left (J_{i} \right )} \boldsymbol{e}_{1} = \begin{bmatrix}\log{\left (\lambda_{i} \right )}\\\frac{1}{\lambda_{i}}\\- \frac{1}{2 \lambda_{i}^{2}}\\\frac{1}{3 \lambda_{i}^{3}}\\- \frac{1}{4 \lambda_{i}^{4}}\\\frac{1}{5 \lambda_{i}^{5}}\\- \frac{1}{6 \lambda_{i}^{6}}\\\frac{1}{7 \lambda_{i}^{7}}\end{bmatrix},
$$

$$
\sin\,{\left (J_{i} \right )} \boldsymbol{e}_{1} = \begin{bmatrix}\sin\,{\left (\lambda_{i} \right )}\\\cos\,{\left (\lambda_{i} \right )}\\- \frac{1}{2} \sin\,{\left (\lambda_{i} \right )}\\- \frac{1}{6} \cos\,{\left (\lambda_{i} \right )}\\\frac{1}{24} \sin\,{\left (\lambda_{i} \right )}\\\frac{1}{120} \cos\,{\left (\lambda_{i} \right )}\\- \frac{1}{720} \sin\,{\left (\lambda_{i} \right )}\\- \frac{1}{5040} \cos\,{\left (\lambda_{i} \right )}\end{bmatrix}
\quad\text{and}\quad
\cos\,{\left (J_{i} \right )} \boldsymbol{e}_{1} = \begin{bmatrix}\cos\,{\left (\lambda_{i} \right )}\\- \sin\,{\left (\lambda_{i} \right )}\\- \frac{1}{2} \cos\,{\left (\lambda_{i} \right )}\\\frac{1}{6} \sin\,{\left (\lambda_{i} \right )}\\\frac{1}{24} \cos\,{\left (\lambda_{i} \right )}\\- \frac{1}{120} \sin\,{\left (\lambda_{i} \right )}\\- \frac{1}{720} \cos\,{\left (\lambda_{i} \right )}\\\frac{1}{5040} \sin\,{\left (\lambda_{i} \right )}\end{bmatrix};
$$

moreover, observe that if $A$ is a Riordan array then its Jordan canonical form reduces to matrices $X = X_{1}$ and $J = J_{1}$ because of the unique eigenvalue $\lambda_{1}$ of algebraic multiplicity $m_{1} = m$.

{{< example >}}

Let $\mathcal{P}\sim_{X}J$, then Pascal triangle's inverse $\mathcal{P}^{-1}$ can be computed by $\mathcal{P}^{-1} = X\,J^{-1}\,X^{-1}$, where

$$
X = \alpha_{0} \begin{bmatrix}1 &  &  &  &  &  &  & \\0 & 1 &  &  &  &  &  & \\0 & 1 & 2 &  &  &  &  & \\0 & 1 & 6 & 6 &  &  &  & \\0 & 1 & 14 & 36 & 24 &  &  & \\0 & 1 & 30 & 150 & 240 & 120 &  & \\0 & 1 & 62 & 540 & 1560 & 1800 & 720 & \\0 & 1 & 126 & 1806 & 8400 & 16800 & 15120 & 5040\end{bmatrix}\,
$$

depends on $\displaystyle\boldsymbol{v}= \begin{bmatrix} \alpha_{0} & 0 & 0 & 0 & 0 & 0 & 0 & 0 \end{bmatrix}$, $\alpha_{0}\in\mathbb{R}$.

{{< /example >}}

Considering any two Riordan arrays $A$ and $B$ such that they share the same matrix $J$ in their Jordan canonical forms, the next theorem states that $A$ is a linear transformation of $B$ and viceversa; the same transformation is preserved even for matrices $f(A)$ and $f(B)$ where $f$ is a function defined on both $\sigma(A)$ and $\sigma(B)$.

{{< theorem >}}

Let $A$ and $B$ be two Riordan matrices and let $A\,X = X\,J$ and $B\,Y= Y\,J$ be their Jordan canonical forms, respectively, where matrices $X$ and $Y$ depend on complex vectors $\boldsymbol{v}$ and $\boldsymbol{w}$; then, $A \sim_{X\,Y^{-1}} B$. Moreover, $f(A) \sim_{X\,Y^{-1}} f(B)$ also holds, for any function $f$ defined on both $\sigma(A)$ and $\sigma(B)$.

{{< /theorem >}}

{{< proof >}}

By transitivity of the similarity relation, $X^{-1}\,A\,X = Y^{-1}\,B\,Y$ entails $Y\,X^{-1}\,A\,X\,Y^{-1} = B$. Finally, let $g$ be the Hermite interpolating polynomial of $f$, then $g(Y\,X^{-1}\,A\,X\,Y^{-1}) = g(B)$ implies $Y\,X^{-1}\,g(A)\,X\,Y^{-1} = g(B)$, as required.

{{< /proof >}}

{{< example >}}

Pascal and Catalan triangles are similar with respect to $\mathcal{P} \sim_{X\,Y^{-1}}\mathcal{C}$ and $\mathcal{C} \sim_{Y\,X^{-1}}\mathcal{P}$, where

$$
Y = \beta_{0} \begin{bmatrix}1 &  &  &  &  &  &  & \\0 & 1 &  &  &  &  &  & \\0 & 2 & 2 &  &  &  &  & \\0 & 5 & 11 & 6 &  &  &  & \\0 & 14 & 52 & 62 & 24 &  &  & \\0 & 42 & 238 & 470 & 394 & 120 &  & \\0 & 132 & 1084 & 3176 & 4348 & 2844 & 720 & \\0 & 429 & 4956 & 20323 & 40562 & 42874 & 23148 & 5040\end{bmatrix}
$$

depends on $\displaystyle\boldsymbol{w}= \begin{bmatrix} \beta_{0} & 0 & 0 & 0 & 0 & 0 & 0 & 0 \end{bmatrix}$, $\beta_{0}\in\mathbb{R}$, given $\mathcal{C}\sim_{Y}J$ and $\mathcal{P}\sim_{X}J$, as before.

{{< /example >}}

Finally, since the product of a Riordan matrix $\mathcal{R}\left(d(t), h(t)\right)$ and an infinite vector $\boldsymbol{b}=(b_{i})_{i\in\mathbb{N}}$, where $b(t) = \sum_{i\in\mathbb{N}}{b_{i}t^{i}}$, yields $\mathcal{R}\cdot\boldsymbol{b} = d(t)b(h(t))$ by the fundamental theorem of Riordan arrays, in the next theorem we show a connection to this result.

{{< theorem >}}

Let $A$ be a Riordan matrix, $\boldsymbol{b}$ a vector and $A\,X = X\,J$ be the $A$'s Jordan canonical form built on matrices $J$ and $X$ depending on $\boldsymbol{b}$. Let $f$ be a function defined on $\sigma(A)$, then $f(A)\cdot\boldsymbol{b} = X\,f(J)\,\boldsymbol{e}_{0}$.

{{< /theorem >}}

{{< proof >}}

Observe that $\left(X_{\boldsymbol{b}}\right)^{-1}\,\boldsymbol{b}=\boldsymbol{e}_{0}$ holds because $X_{\boldsymbol{b}}\,\boldsymbol{e}_{0}=\boldsymbol{x}_{1,1} = Z_{1,2}^{0}\,Z_{1,1}\boldsymbol{b}=\boldsymbol{b}$. Let $g$ be the Hermite interpolating polynomial of function $f$, then $f(A) = X\,g(J)\,X^{-1}$ entails $f(A)\cdot\boldsymbol{b} = X\,g(J)\,X^{-1}\cdot\boldsymbol{b}$, provided that $X$ depends on $\boldsymbol{b}$.

{{< /proof >}}

{{< example >}}

For the sake of clarity, here we lift the power function for application to the *generation matrix of Fibonacci numbers*, which *isn't* a Riordan array; on the other hand, its two eigenvalues are distinct and its shape is simple enough to compare and contrast $\Phi_{i,j}$ polynomials, component matrices and Jordan Canonical Form with respect to the main track.

Let $\mathcal{F}$ be a matrix having two eigenvalues $\lambda_{1}\neq \lambda_{2}$ defined as

$$
\mathcal{F} = \begin{bmatrix}1 & 1\\1 & 0\end{bmatrix},
\quad  \lambda_{1} =  \frac{1}{2}- \frac{\sqrt{5}}{2}
\quad\text{and}\quad \lambda_{2} = \frac{1}{2} + \frac{\sqrt{5}}{2},
$$

respectively; we need to use the generalized Lagrange base composed of

$$
\Phi_{ 1, 1 }{\left (z \right )} = \frac{z}{\lambda_{1} - \lambda_{2}} - \frac{\lambda_{2}}{\lambda_{1} - \lambda_{2}}
\quad\text{and}\quad \Phi_{ 2, 1 }{\left (z \right )} = - \frac{z}{\lambda_{1} - \lambda_{2}} + \frac{\lambda_{1}}{\lambda_{1} - \lambda_{2}}
$$

to define the polynomial

$$
g{\left (z \right )} = z \left(\frac{\lambda_{1}^{r}}{\lambda_{1} - \lambda_{2}} - \frac{\lambda_{2}^{r}}{\lambda_{1} - \lambda_{2}}\right) + \frac{\lambda_{1} \lambda_{2}^{r}}{\lambda_{1} - \lambda_{2}} - \frac{\lambda_{1}^{r} \lambda_{2}}{\lambda_{1} - \lambda_{2}}
$$

interpolating $f(z)=z^{r}$. Therefore $\mathcal{F}^{r} = g(\mathcal{F})$, in matrix notation

$$
\mathcal{F}^{r} = \begin{bmatrix}f_{r+1} & f_{r}\\f_{r} & f_{r-1}\end{bmatrix} =\begin{bmatrix}\frac{1}{\lambda_{1} - \lambda_{2}} \left(\lambda_{1} \lambda_{2}^{r} - \lambda_{1}^{r} \lambda_{2} + \lambda_{1}^{r} - \lambda_{2}^{r}\right) & \frac{\lambda_{1}^{r} - \lambda_{2}^{r}}{\lambda_{1} - \lambda_{2}}\\\frac{\lambda_{1}^{r} - \lambda_{2}^{r}}{\lambda_{1} - \lambda_{2}} & \frac{\lambda_{1} \lambda_{2}^{r} - \lambda_{1}^{r} \lambda_{2}}{\lambda_{1} - \lambda_{2}}\end{bmatrix}
$$

where $f_{n}$ is the $n$-th Fibonacci number within sequence $A000045$ in the OEIS; choosing $r=8$ yields

$$
\mathcal{F}^{8} = \begin{bmatrix}f_{9} & f_{8}\\f_{8} & f_{7}\end{bmatrix} = \begin{bmatrix}34 & 21\\21 & 13\end{bmatrix}.
$$

In order to find the Jordan normal form, we use the following component matrices

$$
Z_{1,1} = \begin{bmatrix}- \frac{\lambda_{2} - 1}{\lambda_{1} - \lambda_{2}} & \frac{1}{\lambda_{1} - \lambda_{2}}\\\frac{1}{\lambda_{1} - \lambda_{2}} & - \frac{\lambda_{2}}{\lambda_{1} - \lambda_{2}}\end{bmatrix}, \quad Z_{2,1} = \begin{bmatrix}\frac{\lambda_{1} - 1}{\lambda_{1} - \lambda_{2}} & - \frac{1}{\lambda_{1} - \lambda_{2}}\\- \frac{1}{\lambda_{1} - \lambda_{2}} & \frac{\lambda_{1}}{\lambda_{1} - \lambda_{2}}\end{bmatrix}
$$

which, in turn, generates subspaces $\mathcal{M}_{1}$ and $\mathcal{M}_{2}$ of generalized eigenvectors

$$
\boldsymbol{x}_{1,1} = \begin{bmatrix}- \frac{\left(\lambda_{2} - 1\right) \alpha_{0}}{\lambda_{1} - \lambda_{2}} + \frac{\alpha_{1}}{\lambda_{1} - \lambda_{2}}\\\frac{\alpha_{0}}{\lambda_{1} - \lambda_{2}} - \frac{\alpha_{1} \lambda_{2}}{\lambda_{1} - \lambda_{2}}\end{bmatrix}, \quad \boldsymbol{x}_{2,1} = \begin{bmatrix}\frac{\left(\lambda_{1} - 1\right) \alpha_{0}}{\lambda_{1} - \lambda_{2}} - \frac{\alpha_{1}}{\lambda_{1} - \lambda_{2}}\\- \frac{\alpha_{0}}{\lambda_{1} - \lambda_{2}} + \frac{\alpha_{1} \lambda_{1}}{\lambda_{1} - \lambda_{2}}\end{bmatrix}
$$

respectively, both depending on vector $\boldsymbol{v} = \left[\begin{array}{c}\alpha_{0}\\\alpha_{1}\end{array}\right]$; so $\mathcal{F}X=XJ$ is the Jordan normal form of matrix $\mathcal{F}$, where

$$
X = \begin{bmatrix}- \frac{\left(\lambda_{2} - 1\right) \alpha_{0}}{\lambda_{1} - \lambda_{2}} + \frac{\alpha_{1}}{\lambda_{1} - \lambda_{2}} & \frac{\left(\lambda_{1} - 1\right) \alpha_{0}}{\lambda_{1} - \lambda_{2}} - \frac{\alpha_{1}}{\lambda_{1} - \lambda_{2}}\\\frac{\alpha_{0}}{\lambda_{1} - \lambda_{2}} - \frac{\alpha_{1} \lambda_{2}}{\lambda_{1} - \lambda_{2}} & - \frac{\alpha_{0}}{\lambda_{1} - \lambda_{2}} + \frac{\alpha_{1} \lambda_{1}}{\lambda_{1} - \lambda_{2}}\end{bmatrix}
\quad\text{and}\quad J = \begin{bmatrix}\lambda_{1} & 0\\0 & \lambda_{2}\end{bmatrix}.
$$

Let $\boldsymbol{v} = \left[\begin{array}{c}1\\1\end{array}\right]$ in $\displaystyle \mathcal{F}^{r} = \left(X\,J\,X^{-1}\right)^{r} = X\,J^{r}\,X^{-1} = X\,\begin{bmatrix}\lambda_{1}^{r} & 0\\0 & \lambda_{2}^{r}\end{bmatrix}\,X^{-1}$ where $\displaystyle X = \begin{bmatrix}\frac{- \lambda_{2} + 2}{\lambda_{1} - \lambda_{2}} & \frac{\lambda_{1} - 2}{\lambda_{1} - \lambda_{2}}\\\frac{- \lambda_{2} + 1}{\lambda_{1} - \lambda_{2}} & \frac{\lambda_{1} - 1}{\lambda_{1} - \lambda_{2}}\end{bmatrix}$, so matrices $\mathcal{F}^{r}$ and $X\,J^{r}\,X^{-1}$, whose columns are

$$
\begin{aligned}
X\,J^{r}\,X^{-1}\boldsymbol{e}_{0}  &= \begin{bmatrix}\frac{2^{- r} \left(\left(1 + \sqrt{5}\right)^{r} \left(\lambda_{1} - 2\right) \left(\lambda_{2} - 1\right) - \left(- \sqrt{5} + 1\right)^{r} \left(\lambda_{1} - 1\right) \left(\lambda_{2} - 2\right)\right)}{\left(\lambda_{1} - 2\right) \left(\lambda_{2} - 1\right) - \left(\lambda_{1} - 1\right) \left(\lambda_{2} - 2\right)} \\\frac{2^{- r} \left(\left(1 + \sqrt{5}\right)^{r} - \left(- \sqrt{5} + 1\right)^{r}\right) \left(\lambda_{1} - 1\right) \left(\lambda_{2} - 1\right)}{\left(\lambda_{1} - 2\right) \left(\lambda_{2} - 1\right) - \left(\lambda_{1} - 1\right) \left(\lambda_{2} - 2\right)}  \end{bmatrix}\quad\text{and}\\
X\,J^{r}\,X^{-1}\boldsymbol{e}_{1}  &= \begin{bmatrix}\frac{2^{- r} \left(- \left(1 + \sqrt{5}\right)^{r} + \left(- \sqrt{5} + 1\right)^{r}\right) \left(\lambda_{1} - 2\right) \left(\lambda_{2} - 2\right)}{\left(\lambda_{1} - 2\right) \left(\lambda_{2} - 1\right) - \left(\lambda_{1} - 1\right) \left(\lambda_{2} - 2\right)}\\\frac{2^{- r} \left(- \left(1 + \sqrt{5}\right)^{r} \left(\lambda_{1} - 1\right) \left(\lambda_{2} - 2\right) + \left(- \sqrt{5} + 1\right)^{r} \left(\lambda_{1} - 2\right) \left(\lambda_{2} - 1\right)\right)}{\left(\lambda_{1} - 2\right) \left(\lambda_{2} - 1\right) - \left(\lambda_{1} - 1\right) \left(\lambda_{2} - 2\right)}\end{bmatrix},
\end{aligned}
$$

are *similar*; by the way, substituting $r=8$ yields

$$
X J^{8} X^{-1} = \begin{bmatrix}34 & 21\\21 & 13\end{bmatrix}
$$

as required.

{{< /example >}}

## Conclusions {.unnumbered}

In this chapter we studied Hermite interpolating polynomials for functions $f(z)=z^{r}$, ${f(z)=\frac{1}{z}}$, ${f(z)=\sqrt{z}}$, ${f(z)=e^{\alpha z}}$, ${f(z)=\log{z}}$, ${f(z)=\sin\,{z}}$ and ${f(z)=\cos\,{z}}$ for application to a well known class of matrices, namely Riordan arrays: in this context, the submatrix $m\times m$ of the array $\mathcal{R}$ has a unique eigenvalue $\lambda$ of algebraic multiplicity $m$, which simplify derivations sensibly. Other functions could be studied provided that they are defined on $\sigma(\mathcal{R}_{m})$; for example, the normal density function $\displaystyle f{\left (z \right )} = \frac{\sqrt{2} e^{- \frac{z^{2}}{2}}}{2 \sqrt{\pi}}$ admits the interpolating polynomial, for any Riordan matrix $\mathcal{R}_{8}$,

$$
\begin{aligned}
{N_{ 8 }}{\left (z \right )} &=
\frac{\sqrt{2} z^{7}}{504 \sqrt{\pi\,e} } - \frac{\sqrt{2} z^{6}}{360 \sqrt{\pi\,e} } - \frac{\sqrt{2} z^{5}}{20 \sqrt{\pi\,e} } + \frac{13 \sqrt{2} z^{4}}{72 \sqrt{\pi\,e} }\\
&- \frac{5 \sqrt{2} z^{3}}{72 \sqrt{\pi\,e} } - \frac{3 \sqrt{2} z^{2}}{8 \sqrt{\pi\,e} } - \frac{\sqrt{2} z}{90 \sqrt{\pi\,e} } + \frac{2081 \sqrt{2}}{2520 \sqrt{\pi\,e} }.
\end{aligned}
$$

Another aspect that could be of interest concerns examination of functions that, once applied to Riordan arrays, produces matrices that are Riordan arrays themselves; the Pascal triangle is a witness for the $r$-th power function, namely $\mathcal{P}_{m}^{r}$ is a Riordan array, where $r\in\mathbb{Q}$. To this purpose, we could approach the problem from an analytic point of view in terms of functions $d(t)$ and $h(t)$ defining the Riordan array under investigation.
