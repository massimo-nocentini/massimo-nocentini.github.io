---
title: "Backgrounds"
weight: 10
label: "ch:backgrounds"
---

{{< newthought "In this introductory section" />}} we review theoretical concepts about the *Riordan group* that will be useful in subsequent chapters; additionally, we provide a very short introduction to symbolic computation using the `sympy` module implemented using the Python programming language, giving a taste of our programming style.

## Riordan Arrays, formally {#sec:bg-riordan-formally}

A *Riordan array* is an infinite lower triangular array $(d_{n,k})_{n,k \in \mathbb{N}}$, defined by a pair of formal power series $(d(t),h(t))$ such that $d(0)\neq 0$, $h(0)=0$ and $h^\prime(0)\neq 0$; furthermore, each element

$$
d_{n,k}=[t^n]d(t)h(t)^k, \qquad n,k \geq 0,
$$

is the coefficient of monomial $t^{n}$ in the series expansion of $d(t)h(t)^{k}$ and the bivariate generating function

$$
R(t,w) = \sum_{n,k \in\mathbb{N}}{d_{n,k} t^n w^k} = {d(t) \over 1-wh(t)} \label{bgf}
$$

enumerates the sequence $(d_{n,k})_{n,k \in\mathbb{N}}$.

These arrays were introduced in{{< cite "SHAPIRO1991229" >}} with the aim of defining a class of infinite, lower triangular arrays and since then they have attracted, and continue to attract, a lot of attention in the literature and recent applications can be found in{{< cite "LUZON201475" >}}.

{{< example >}}
The most simple Riordan matrix could be the *Pascal triangle*

$$
\mathcal{R}\left(\frac{1}{1-t}, \frac{t}{1-t}\right)\quad\text{where}\quad d_{n,k}={n\choose k};
$$

moreover, another remarkable matrix is the *Catalan triangle*

$$
\mathcal{R}\left(\frac{1-\sqrt{1-4\,t}}{2\,t}, \frac{1-\sqrt{1-4\,t}}{2\,t}\right)
$$

where $\displaystyle d_{n,k}={{2n-k}\choose{n-k}} - {{2n-k}\choose{n-k-1}}$.
{{< /example >}}

An important property of Riordan arrays concerns the computation of combinatorial sums; precisely, it is encoded by the identity

$$
\sum_{k=0}^n d_{n,k}f_k=[t^n]d(t)f(h(t)) \label{somme}
$$

and it is extensively commented in{{< cite "LUZON2012631,Merlini:2009:CSI:2653507.2654195,SPRUGNOLI1994267" >}} It states that every combinatorial sum involving a Riordan array can be computed by extracting the coefficient of $t^n$ from the series expansion of $d(t)f(h(t))$, where $f(t)=\mathcal{G}(f_k)=\sum_{k\geq 0}f_kt^k$ denotes the generating function of the sequence $(f_k)_{k \in\mathbb{N}}$ and the symbol $\mathcal{G}$ denotes the generating function operator. Due to its importance, relation {{< eqref "somme" >}} is commonly known as the *fundamental rule* of Riordan arrays. For short and when no confusion arises, the notation $(f_k)_{k}$ will be used as an abbreviation of $(f_k)_{k\in\mathbb{N}}$.

As it is well-known (see, e.g.,{{< cite "LUZON201475,MRSV97,SHAPIRO1991229" >}}), Riordan arrays constitute an *algebraic group* with respect to the usual row-by-column product between matrices; formally, the group operation $\cdot$ applied to two Riordan arrays $D_1(d_1(t),\ h_1(t))$ and $D_2(d_2(t),\ h_2(t))$ is carried out as

$$
D_1 \cdot D_2 =(d_1(t)d_2(h_1(t)),\ h_2(h_1(t))). \label{eq:riordan:group:op}
$$

Moreover, the Riordan array $I = (1,\ t)$ acts as the identity element and the inverse of $D =(d(t), h(t))$ is the Riordan array

$$
D^{-1} = \left( \frac{1}{d(\overline{h}(t))}, \overline{h}(t) \right) \label{eq:riordan:group:inverse}
$$

where $\overline{h}(t)$ denotes the compositional inverse of $h(t)$.

An equivalent characterization of a each matrix $\mathcal{R}(d(t), h(t))$ in the Riordan group is given by two sequences of coefficients $\left(a_{n}\right)_{n\in\mathbb{N}}$ and $\left(z_{n}\right)_{n\in\mathbb{N}}$ called $A$-sequence and $Z$-sequence, respectively. The former one can be used to define every coefficient $d_{n,k}$ with $k>0$,

$$
d_{n+1, k+1} = a_{0}d_{n,k} + a_{1}d_{n,k+1} + a_{2}d_{n,k+2} + \ldots + a_{j}d_{n,k+j} + \ldots
$$

where the sum is finite because exists $j\in\mathbb{N}$ such that $n=k+j$; on the other hand, the latter one can be used to define every coefficient $d_{n,0}$ lying on the first column,

$$
d_{n+1, 0} = z_{0}d_{n,0} + z_{1}d_{n,1} + z_{2}d_{n,2} + \ldots + z_{n}d_{n,n}
$$

where the sum is finite because $d_{n,k+j}=0$ for $j>n-k$.

Moreover, let $A(t)$ and $Z(t)$ be the generating functions of the $A$-sequence and $Z$-sequence respectively, then relations

$$
h(t) = tA(h(t)) \quad\text{and}\quad d(t)=\frac{d_{0,0}}{1-tZ(h(t))}
$$

connect them with functions $d(t)$ and $h(t)$, where $d_{0,0}$ is the very first element of $\mathcal{R}$; for the sake of completeness,{{< cite "MRSV97" >}} collects more alternative characterizations.

## Symbolic computation {#sec:bg-symbolic-computation}

The main part of the symbolic computations supporting the topics discussed in this dissertation has been coded using the Python language, relying on the module `sympy` for what concerns mathematical stuff. Quoting from <http://www.sympy.org/>:

{{< blockquote url="http://www.sympy.org/" >}}
*“SymPy is a Python library for symbolic mathematics. It aims to become a full-featured computer algebra system (CAS) while keeping the code as simple as possible in order to be comprehensible and easily extensible.”*
{{< /blockquote >}}

The paper{{< cite "10.7717/peerj-cs.103" >}} explains it and many other resources can be found online; for example, a comprehensive documentation is{{< cite "sympy:doc" >}} and a well written, understandable tutorial{{< cite "sympy:tutorial" >}} is provided by the original development team.

Here we avoid to duplicate the tutorial with similar examples, instead we state the methodology used while coding our definitions. Python is a very expressive language allowing programmers to use both the object-oriented and functional paradigms. It can tackle different application domains by means of *modules* and `sympy` is an example that targets the manipulation of symbolic terms. Contrary to other proprietary software like Maple and Mathematica which ship their own languages, `sympy` is implemented entirely in Python, allowing a transparent and easy integration in other Python programs, as we will see in later chapters.

The main point to grasp in our opinion is the difference between the *meta language*, which is Python, and the *object language*, which is the mathematical expressions denoted by `sympy` objects.

{{< example >}}
`Symbol` is a fundamental class of objects that introduces arbitrary mathematical symbols.

```python
>>> from sympy import Symbol
>>> a_sym = Symbol('a')
>>> a_sym
a
```

The previous snippet allows us to clarify the duality among meta and object languages; precisely, the mathematical expression $a$ is denoted by the Python object `a_sym`.
{{< /example >}}

The above example is the first one found by the reader and it shows a common pattern used through this document to illustrate *computations*; in particular, when a line starts with (i) `>>>` then it is an *input* line holding code to be executed, (ii) `...` then it is a *continuation* line holding an unfinished code expression, otherwise (iii) it is an *output* line reporting the result of the evaluation.

A second fundamental methodology that we embrace in our symbolic manipulations is *equational reasoning*, namely we use equations denoted by `Eq` objects to express identities to reason about, used both to define things and to be solved with respect to a desired symbol.

{{< example >}}
Introduction of `Eq`, `solve` and `symbols` functions:

```python
>>> from sympy import Eq, solve, symbols
>>> a, t = symbols('a t')
>>> a_def = Eq(a, 3)
>>> at_eq = Eq(a+5*t, 1/(1-t))
>>> a_def, at_eq
```

$$
\left( a=3,\quad a + 5 t = \frac{1}{- t + 1} \right)
$$

```python
>>> sols = [Eq(t, s) for s in solve(at_eq, t)]
>>> sols
```

$$
\begin{array}{c}
\left [ t = - \frac{a}{10} - \frac{1}{10} \sqrt{a^{2} + 10 a + 5} + \frac{1}{2}, \right . \\
\left. t = - \frac{a}{10} + \frac{1}{10} \sqrt{a^{2} + 10 a + 5} + \frac{1}{2}\right ]
\end{array}
$$
{{< /example >}}

Due to the importance of equations in our code, we introduce two helper functions. First, `define` builds a definition:

```python
def define(let, be, ctor=Eq, **kwds,):

    if 'evaluate' not in kwds:       # If `evaluate` is already given, use it # as it is,
        kwds['evaluate'] = False     # otherwise set to `False` to preevent evaluation
                                     # by `Eq`, which implicitly do simplifications;
```

{{< example >}}
Introduction of `Function` objects:

```python
>>> from sympy import Function, sqrt
>>> f = Function('f')
>>> f(3)
f(3)
>>> t = symbols('t')
>>> define(let=f(t), be=(1-sqrt(1-4*t))/(2*t), ctor=FEq)
```

$$
f{\left (t \right )} = \frac{1}{2 t} \left(- \sqrt{- 4 t + 1} + 1\right)
$$
{{< /example >}}

The keyword argument `ctor=FEq` asks `define` to promote the equation we are defining as a `callable` object by means of the `FEq` class,

```python
    first, *rest = lst                                              # Destructure `lst` into car and cdr.
    accumulated = key(first)                                        # Init the accumulator with the first element.
    while rest:                                                     # While there is element in the cdr,
        current, *rest = rest                                       # take the next element to combine
        accumulated = f(accumulated, key(current))                  # with the accumulated value via the function `f`.

    return accumulated                                              # Finally, return the accumulated value.


class FEq(Eq):

    def __call__(self, *args, **kwds):
        with lift_to_Lambda(self, **kwds) as feq:
            applied = feq(*args)
            if isinstance(applied, Eq):
                subs = Subs(applied, self.lhs, self.rhs)
                setattr(subs, 'substitution', partial(
                    lambda inner_self, *args, **kwds: self, subs))
                return subs
            else:
                return applied

    def swap(self):
        return self.__class__(self.rhs, self.lhs)

    def __iter__(self):
        yield self.lhs, self.rhs

    def as_substitution(self):
        return dict(self)

    def __mod__(self, arg):
```

which provides methods that allows it to be used as a substitution too; in turn, it depends on

```python
@contextmanager
def lift_to_Lambda(eq, return_eq=False, lhs_handler=lambda args: []):

    lhs = eq.lhs
    args = (lhs.args[1:] if isinstance(lhs, Indexed) else    # get arguments wrt the type of `lhs` object;
            lhs.args     if isinstance(lhs, Function) else   # here we handle both function and subscript
            lhs_handler(lhs))                                # notations. Finally, `Lambda` is the
```

{{< example >}}
Introduction of `IndexedBase` objects:

```python
>>> from commons import lift_to_Lambda
>>> from sympy import IndexedBase
>>> a = IndexedBase('a')
>>> aeq = Eq(a[n], n+a[n-1])
>>> aeq(n+1)
```

$$
a_{n + 1} = n + a_{n} + 1
$$

```python
>>> b = Function('b')
>>> beq = Eq(b(n), n+b(n-1))
>>> beq(n+1)
```

$$
b{\left (n + 1 \right )} = n + b{\left (n \right )} + 1
$$
{{< /example >}}

## Riordan Arrays, computationally {#sec:bg-riordan-computationally}

In this section we describe a little framework that implements parts of the concepts seen in the previous section; in particular, we provide some strategies to build Riordan arrays, to find corresponding production matrices and their group inverse elements, respectively.

First of all we introduce (i) *function symbols* `d_fn` and `h_fn` to denote arbitrary symbolic functions $d$ and $h$, (ii) *indexed symbols* `d` and `h` to denote arbitrary symbolic and indexed coefficients

```python
>>> d_fn, h_fn = Function('d'), Function('h')
>>> d, h = IndexedBase('d'), IndexedBase('h')
```

respectively. To build Riordan matrices we use `Matrix` objects; in particular, the expression `Matrix(r, c, ctor)` denotes a matrix with `r` rows and `c` columns where each coefficient $d_{n,k}$ in the matrix is defined according to `ctor` which is a *callable*{{< marginnote >}}From the official doc at <https://docs.python.org/3/library/functions.html#callable>: `callable(object)` return `True` if the `object` argument appears callable, `False` if not. If this returns true, it is still possible that a call fails, but if it is false, calling object will never succeed. Note that classes are callable (calling a class returns a new instance); instances are callable if their class has a `__call__` method.{{< /marginnote >}} object consuming two arguments $n$ and $k$, its row and column coordinates. We call it `ctor` as abbreviation for *constructor*, because it allows us to code the definition of each coefficient with a Python callable object.

Here we show how to build a pure symbolic matrix:

```python
>>> from sympy import Matrix
>>> rows, cols = 5, 5
>>> ctor = lambda i,j: d[i,j]
>>> Matrix(rows, cols, ctor)
```

$$
\left[\begin{matrix}d_{0,0} & d_{0,1} & d_{0,2} & d_{0,3} & d_{0,4}\\d_{1,0} & d_{1,1} & d_{1,2} & d_{1,3} & d_{1,4}\\d_{2,0} & d_{2,1} & d_{2,2} & d_{2,3} & d_{2,4}\\d_{3,0} & d_{3,1} & d_{3,2} & d_{3,3} & d_{3,4}\\d_{4,0} & d_{4,1} & d_{4,2} & d_{4,3} & d_{4,4}\end{matrix}\right]
$$

In the following sections we show a collection of such `ctor`s, each one of them implements one theoretical characterization used to denote Riordan arrays and corresponding examples are given.

### Convolution ctor {#sec:bg-convolution-ctor}

The following definition implements a ctor that allows us to build Riordan arrays by convolution of their $d$ and $h$ functions; here it is,

```python
def riordan_matrix_by_convolution(dim, d, h):

    t = symbols('t')                                      # Local symbol to denote a formal variable `t`.

    with lift_to_Lambda(d, return_eq=True) as D:          # Lift equations `d` and `h` to become callables
      with lift_to_Lambda(h, return_eq=True) as H:        # objects, returning equations as well, in order
        d_eq, h_eq = D(t), H(t)                           # to let both of them depend on variable `t`.

    @lru_cache(maxsize=None)
    def column(j):                                        # Columns are memoized for the sake of efficiency.
        if not j: return d_eq                             # Base case.
        lhs = column(j-1).lhs * h_eq.lhs                  # Otherwise, use already computed column to build
        rhs = column(j-1).rhs * h_eq.rhs                  # the current `lhs` and `rhs`.
        return Eq(lhs, rhs)

    @lru_cache(maxsize=None)
    def C(j):                                             # Local function that performs Taylor expansion
        return column(j).rhs.series(t, n=dim).removeO()   # of columns, which are symbolic terms up to now.

    return lambda i, j: C(j).coeff(t, i).expand()         # Return a lambda to be plugged in a `Matrix` ctor.
```

{{< example >}}
Symbolic Riordan array built by two polynomials with symbolic coefficients:

```python
>>> d_series = Eq(d_fn(t), 1+sum(d[i]*t**i for i in range(1,m)))
>>> h_series = Eq(h_fn(t), t*(1+sum(h[i]*t**i for i in range(1,m-1)))).expand()
>>> d_series, h_series
```

$$
\left ( d{\left (t \right )} = t^{4} d_{4} + t^{3} d_{3} + t^{2} d_{2} + t d_{1} + 1, \quad h{\left (t \right )} = t^{4} h_{3} + t^{3} h_{2} + t^{2} h_{1} + t\right )
$$

```python
>>> R = Matrix(m, m, riordan_matrix_by_convolution(m, d_series, h_series))
>>> R
```

$$
\left[\begin{matrix}1 &   &   &   &  \\d_{1} & 1 &   &   &  \\d_{2} & d_{1} + h_{1} & 1 &   &  \\d_{3} & d_{1} h_{1} + d_{2} + h_{2} & d_{1} + 2 h_{1} & 1 &  \\d_{4} & d_{1} h_{2} + d_{2} h_{1} + d_{3} + h_{3} & 2 d_{1} h_{1} + d_{2} + h_{1}^{2} + 2 h_{2} & d_{1} + 3 h_{1} & 1\end{matrix}\right]
$$
{{< /example >}}

{{< example >}}
The Pascal triangle built using closed generating functions:

```python
>>> d_series = Eq(d_fn(t), 1/(1-t))
>>> h_series = Eq(h_fn(t), t*d_series.rhs)
>>> d_series, h_series
```

$$
\left ( d{\left (t \right )} = \frac{1}{1-t}, \quad h{\left (t \right )} = \frac{t}{1-t}\right )
$$

```python
>>> R = Matrix(10, 10, riordan_matrix_by_convolution(10, d_series, h_series))
>>> R
```

$$
\left[\begin{matrix}1 &   &   &   &   &   &   &   &   &  \\1 & 1 &   &   &   &   &   &   &   &  \\1 & 2 & 1 &   &   &   &   &   &   &  \\1 & 3 & 3 & 1 &   &   &   &   &   &  \\1 & 4 & 6 & 4 & 1 &   &   &   &   &  \\1 & 5 & 10 & 10 & 5 & 1 &   &   &   &  \\1 & 6 & 15 & 20 & 15 & 6 & 1 &   &   &  \\1 & 7 & 21 & 35 & 35 & 21 & 7 & 1 &   &  \\1 & 8 & 28 & 56 & 70 & 56 & 28 & 8 & 1 &  \\1 & 9 & 36 & 84 & 126 & 126 & 84 & 36 & 9 & 1\end{matrix}\right]
$$
{{< /example >}}

### Recurrence ctor {#sec:bg-recurrence-ctor}

The following definition implements a ctor that allows us to build Riordan arrays by a recurrence relation over coefficients $d_{n+1, k+1}$; here it is,

```python
def riordan_matrix_by_recurrence(dim, rec, init={(0,0):1},
                                 ctor=zeros, post=expand,
                                 lattice=None):

    if not lattice:
        lattice = [(n, k) for n in range(1, dim)   # `lattice` denotes the order in which coeffs in
                          for k in range(n+1)]     # the array will be computed; it can be plugged in.

    R = ctor(dim)                                  # Initial array as base for recursive construction.

    for cell, i in init.items(): R[cell] = i       # Set boundary values for the recurrence `rec`.

    for cell in lattice:                           # Visit cells as they appear in the order `lattice`;
        for comb_cell, v in rec(*cell).items():    # then, get dependencies with respect the each cell.

            try:
                comb = (1 if cell == comb_cell
                        else R[comb_cell])         # If it is possible to access the dependee cell,
                combined = v * comb                # then perform the combination using the given `v`.
            except IndexError:
                combined = 0                       # Otherwise, take `0` because combination fails.

            R[cell] += combined                    # Finally, accumulate the current combination.

    if callable(post): R = R.applyfunc(post)       # If some post processing is desired, do it.

    return lambda n, k: R[n, k]                    # Return a lambda that uses the computed `R`.
```

{{< example >}}
Symbolic Riordan Array built according to the recurrence:

$$
\begin{aligned}
d_{n+1, 0} &= \bar{b}\,d_{n, 0} + c\,d_{n,1}, \quad n \in\mathbb{N} \\
d_{n+1, k+1} &= a\,d_{n, k} + b\,d_{n, k} + c\,d_{n,k+1}, \quad n,k \in\mathbb{N}
\end{aligned}
$$

```python
>>> dim = 5
>>> a, b, b_bar, c = symbols(r'a b \bar{b} c')
>>> M = Matrix(dim, dim,
...            riordan_matrix_by_recurrence(
...               dim, lambda n, k: {(n-1, k-1):a,
...                                  (n-1, k): b if k else b_bar,
...                                  (n-1, k+1):c}))
>>> M
```

$$
\footnotesize
\left[\begin{matrix}1 &   &   &   &  \\\bar{b} & a &   &   &  \\\bar{b}^{2} + a c & \bar{b} a + a b & a^{2} &   &  \\\bar{b}^{3} + 2 \bar{b} a c + a b c & \bar{b}^{2} a + \bar{b} a b + 2 a^{2} c + a b^{2} & \bar{b} a^{2} + 2 a^{2} b & a^{3} &  \\\bar{b}^{4} + 3 \bar{b}^{2} a c + 2 \bar{b} a b c + 2 a^{2} c^{2} + a b^{2} c & \bar{b}^{3} a + \bar{b}^{2} a b + 3 \bar{b} a^{2} c + \bar{b} a b^{2} + 5 a^{2} b c + a b^{3} & \bar{b}^{2} a^{2} + 2 \bar{b} a^{2} b + 3 a^{3} c + 3 a^{2} b^{2} & \bar{b} a^{3} + 3 a^{3} b & a^{4}\end{matrix}\right]
$$

```python
>>> production_matrix(M)
```

$$
\left[\begin{matrix}\bar{b} & a &   &  \\c & b & a &  \\  & c & b & a\\  &   & c & b\end{matrix}\right]
$$

Forcing $a=1$ and $\bar{b} = b$ yield the easier matrix `Msubs`

```python
>>> Msubs = M.subs({a:1, b_bar:b})
>>> Msubs, production_matrix(Msubs)
```

$$
\left ( \left[\begin{matrix}1 &   &   &   &  \\b & 1 &   &   &  \\b^{2} + c & 2 b & 1 &   &  \\b^{3} + 3 b c & 3 b^{2} + 2 c & 3 b & 1 &  \\b^{4} + 6 b^{2} c + 2 c^{2} & 4 b^{3} + 8 b c & 6 b^{2} + 3 c & 4 b & 1\end{matrix}\right], \quad \left[\begin{matrix}b & 1 &   &  \\c & b & 1 &  \\  & c & b & 1\\  &   & c & b\end{matrix}\right]\right )
$$

and the correspoding production matrix checks the substitution.
{{< /example >}}

Previous examples uses the function `production_matrix` to compute the *production matrix*{{< cite "DEUTSCH2005101,Deutsch2009" >}} of a Riordan array, here is its definition with two helper `ctor`s:

```python
def columns_symmetry(M):
    return lambda i, j: M[i, i-j]

def rows_shift_matrix(by):
    return lambda i, j: 1 if i + by == j else 0

def diagonal_func_matrix(f):
    return lambda i, j: f(i) if i == j else 0

def production_matrix(M, exp=False):

    f = factorial if exp else one
    U = Matrix(M.rows, M.cols, rows_shift_matrix(by=1))
    F = Matrix(M.rows, M.cols, diagonal_func_matrix(f))
    F_inv = F**(-1)
    V = F_inv * U * F
    O = F_inv * M * F
    O_inv = O**(-1)
    PM = F * O_inv * V * O * F_inv
    PM = F_inv * PM * F if exp else PM
    PM = PM[:-1, :-1]
    return PM.applyfunc(simplify)
```

implemented according to{{< cite keys="barry2017riordan" page="215" >}}.

### $A$ and $Z$ sequences ctor {#sec:bg-AZ-sequences-ctor}

The following definition implements a ctor that allows us to build Riordan arrays by their $Z$ and $A$ sequences; here it is,

```python
def riordan_matrix_by_AZ_sequences(dim, seqs, init={(0,0):1},
                                   ctor=zeros, post=expand,
                                   lattice=None):

    if not lattice: lattice = [(n, k) for n in range(1, dim)
                                      for k in range(n+1)]

    Zseq, Aseq = seqs
    t = symbols('t')

    with lift_to_Lambda(Zseq) as Z, lift_to_Lambda(Aseq) as A:
        Z_series = Z(t).series(t, n=dim).removeO()
        A_series = A(t).series(t, n=dim).removeO()

    R = ctor(dim)

    for cell, i in init.items(): R[cell] = i

    for n, k in lattice:

        if k:
            v = sum(R[n-1, j] * A_series.coeff(t, n=i)
                    for i, j in enumerate(range(k-1, dim)))
        else:
            v = sum(R[n-1, j] * Z_series.coeff(t, n=j)
                    for j in range(dim))

        R[n, k] = v

    if callable(post): R = R.applyfunc(post)

    return lambda n, k: R[n, k]
```

in words, (i) it deconstructs `seqs` into objs denoting Z and A seqs, promoting both of them as callables, (ii) it introduces the formal variable `t`, (iii) it performs two Taylor expansions with respect to `t`. In order to build the resulting matrix, it visits each cell according to the order given by `lattice` then if the cell lies not on the first column, it combines using `A_series` coefficients up to the cell in position `(k-1, dim-1)`; otherwise, it combine using `Z_series` coefficients up to the cell in position `(k-1, dim-1)`. Finally, it stores the combination and if some post processing is desired, it does so; at last, it returns a lambda that uses the computed matrix `R`.

{{< example >}}
Again the Pascal triangle built using $A$ and $Z$ sequences

```python
>>> A, Z = Function('A'), Function('Z')
>>> A_eq = Eq(A(t), 1 + t)
>>> Z_eq = Eq(Z(t),1)
>>> A_eq, Z_eq
```

$$
\left ( A{\left (t \right )} = t + 1, \quad Z{\left (t \right )} = 1\right )
$$

```python
>>> R = Matrix(10, 10, riordan_matrix_by_AZ_sequences(10, (Z_eq, A_eq)))
>>> R, production_matrix(R)
```

$$
\left ( \left[\begin{matrix}1 &   &   &   &   &   &   &   &   &  \\1 & 1 &   &   &   &   &   &   &   &  \\1 & 2 & 1 &   &   &   &   &   &   &  \\1 & 3 & 3 & 1 &   &   &   &   &   &  \\1 & 4 & 6 & 4 & 1 &   &   &   &   &  \\1 & 5 & 10 & 10 & 5 & 1 &   &   &   &  \\1 & 6 & 15 & 20 & 15 & 6 & 1 &   &   &  \\1 & 7 & 21 & 35 & 35 & 21 & 7 & 1 &   &  \\1 & 8 & 28 & 56 & 70 & 56 & 28 & 8 & 1 &  \\1 & 9 & 36 & 84 & 126 & 126 & 84 & 36 & 9 & 1\end{matrix}\right], \quad \left[\begin{matrix}1 & 1 &   &   &   &   &   &   &  \\  & 1 & 1 &   &   &   &   &   &  \\  &   & 1 & 1 &   &   &   &   &  \\  &   &   & 1 & 1 &   &   &   &  \\  &   &   &   & 1 & 1 &   &   &  \\  &   &   &   &   & 1 & 1 &   &  \\  &   &   &   &   &   & 1 & 1 &  \\  &   &   &   &   &   &   & 1 & 1\\  &   &   &   &   &   &   &   & 1\end{matrix}\right]\right )
$$
{{< /example >}}

{{< example >}}
Catalan triangle built using $A$ and $Z$ sequences,

```python
>>> A_ones = Eq(A(t), 1/(1-t)) # A is defined as in the previous example
>>> R = Matrix(10, 10, riordan_matrix_by_AZ_sequences(10, (A_ones, A_ones)))
>>> R, production_matrix(R)
```

$$
\left ( \left[\begin{matrix}1 &   &   &   &   &   &   &   &   &  \\1 & 1 &   &   &   &   &   &   &   &  \\2 & 2 & 1 &   &   &   &   &   &   &  \\5 & 5 & 3 & 1 &   &   &   &   &   &  \\14 & 14 & 9 & 4 & 1 &   &   &   &   &  \\42 & 42 & 28 & 14 & 5 & 1 &   &   &   &  \\132 & 132 & 90 & 48 & 20 & 6 & 1 &   &   &  \\429 & 429 & 297 & 165 & 75 & 27 & 7 & 1 &   &  \\1430 & 1430 & 1001 & 572 & 275 & 110 & 35 & 8 & 1 &  \\4862 & 4862 & 3432 & 2002 & 1001 & 429 & 154 & 44 & 9 & 1\end{matrix}\right], \quad \left[\begin{matrix}1 & 1 &   &   &   &   &   &   &  \\1 & 1 & 1 &   &   &   &   &   &  \\1 & 1 & 1 & 1 &   &   &   &   &  \\1 & 1 & 1 & 1 & 1 &   &   &   &  \\1 & 1 & 1 & 1 & 1 & 1 &   &   &  \\1 & 1 & 1 & 1 & 1 & 1 & 1 &   &  \\1 & 1 & 1 & 1 & 1 & 1 & 1 & 1 &  \\1 & 1 & 1 & 1 & 1 & 1 & 1 & 1 & 1\\1 & 1 & 1 & 1 & 1 & 1 & 1 & 1 & 1\end{matrix}\right]\right )
$$
{{< /example >}}

{{< example >}}
Symbolic Riordan arrays built using $A$ and $Z$ sequences,

```python
>>> dim = 5
>>> a = IndexedBase('a')
>>> A_gen = Eq(A(t), sum((a[j] if j else 1)*t**j for j in range(dim)))
>>> R = Matrix(dim, dim, riordan_matrix_by_AZ_sequences(dim, (A_gen, A_gen)))
>>> R
```

$$
\footnotesize
\left[\begin{matrix}1 &   &   &   &  \\1 & 1 &   &   &  \\a_{1} + 1 & a_{1} + 1 & 1 &   &  \\a_{1}^{2} + 2 a_{1} + a_{2} + 1 & a_{1}^{2} + 2 a_{1} + a_{2} + 1 & 2 a_{1} + 1 & 1 &  \\a_{1}^{3} + 3 a_{1}^{2} + 3 a_{1} a_{2} + 3 a_{1} + 2 a_{2} + a_{3} + 1 & a_{1}^{3} + 3 a_{1}^{2} + 3 a_{1} a_{2} + 3 a_{1} + 2 a_{2} + a_{3} + 1 & 3 a_{1}^{2} + 3 a_{1} + 2 a_{2} + 1 & 3 a_{1} + 1 & 1\end{matrix}\right]
$$

```python
>>> z = IndexedBase('z')
>>> A_gen = Eq(A(t), sum((a[j] if j else 1)*t**j for j in range(dim)))
>>> Z_gen = Eq(Z(t), sum((z[j] if j else 1)*t**j for j in range(dim)))
>>> Raz = Matrix(dim, dim, riordan_matrix_by_AZ_sequences(dim, (Z_gen, A_gen)))
>>> Raz
```

$$
\footnotesize
\left[\begin{matrix}1 &   &   &   &  \\1 & 1 &   &   &  \\z_{1} + 1 & a_{1} + 1 & 1 &   &  \\a_{1} z_{1} + 2 z_{1} + z_{2} + 1 & a_{1}^{2} + a_{1} + a_{2} + z_{1} + 1 & 2 a_{1} + 1 & 1 &  \\ \left(\begin{aligned} a_{1}^{2} z_{1} &+ 2 a_{1} z_{1} + 2 a_{1} z_{2} + a_{2} z_{1} +\\ z_{1}^{2} &+ 3 z_{1} + 2 z_{2} + z_{3} + 1\end{aligned}\right) & a_{1}^{3} + a_{1}^{2} + 3 a_{1} a_{2} + 2 a_{1} z_{1} + a_{1} + a_{2} + a_{3} + 2 z_{1} + z_{2} + 1 & 3 a_{1}^{2} + 2 a_{1} + 2 a_{2} + z_{1} + 1 & 3 a_{1} + 1 & 1\end{matrix}\right]
$$

```python
>>> production_matrix(R), production_matrix(Raz)
```

$$
\left ( \left[\begin{matrix}1 & 1 &   &  \\a_{1} & a_{1} & 1 &  \\a_{2} & a_{2} & a_{1} & 1\\a_{3} & a_{3} & a_{2} & a_{1}\end{matrix}\right], \quad \left[\begin{matrix}1 & 1 &   &  \\z_{1} & a_{1} & 1 &  \\z_{2} & a_{2} & a_{1} & 1\\z_{3} & a_{3} & a_{2} & a_{1}\end{matrix}\right]\right )
$$
{{< /example >}}

### Exponential ctor {#sec:bg-exponential-ctor}

The following definition implements a ctor that allows us to build an exponential Riordan array; here it is,

```python
def riordan_matrix_exponential(RA):
    return lambda i,j: factorial(i)*RA(i,j)/factorial(j)
```

{{< example >}}
Build the triangle of Stirling numbers of the II kind:

```python
>>> d_series = Eq(d_fn(t), 1)
>>> h_series = Eq(h_fn(t), exp(t)-1)
>>> d_series, h_series
```

$$
\left ( d{\left (t \right )} = 1, \quad h{\left (t \right )} = e^{t} - 1\right )
$$

```python
>>> R = matrix(10, 10, riordan_matrix_exponential(
...                     riordan_matrix_by_convolution(
...                       10, d_series, h_series)))
>>> R
```

$$
\left[\begin{matrix}1 &   &   &   &   &   &   &   &   &  \\  & 1 &   &   &   &   &   &   &   &  \\  & 1 & 1 &   &   &   &   &   &   &  \\  & 1 & 3 & 1 &   &   &   &   &   &  \\  & 1 & 7 & 6 & 1 &   &   &   &   &  \\  & 1 & 15 & 25 & 10 & 1 &   &   &   &  \\  & 1 & 31 & 90 & 65 & 15 & 1 &   &   &  \\  & 1 & 63 & 301 & 350 & 140 & 21 & 1 &   &  \\  & 1 & 127 & 966 & 1701 & 1050 & 266 & 28 & 1 &  \\  & 1 & 255 & 3025 & 7770 & 6951 & 2646 & 462 & 36 & 1\end{matrix}\right]
$$

```python
>>> production_matrix(R), production_matrix(R, exp=True)
```

$$
\left ( \left[\begin{matrix}0 & 1 &   &   &   &   &   &   &  \\  & 1 & 1 &   &   &   &   &   &  \\  &   & 2 & 1 &   &   &   &   &  \\  &   &   & 3 & 1 &   &   &   &  \\  &   &   &   & 4 & 1 &   &   &  \\  &   &   &   &   & 5 & 1 &   &  \\  &   &   &   &   &   & 6 & 1 &  \\  &   &   &   &   &   &   & 7 & 1\\  &   &   &   &   &   &   &   & 8\end{matrix}\right], \quad \left[\begin{matrix}0 & 1 &   &   &   &   &   &   &  \\  & 1 & 2 &   &   &   &   &   &  \\  &   & 2 & 3 &   &   &   &   &  \\  &   &   & 3 & 4 &   &   &   &  \\  &   &   &   & 4 & 5 &   &   &  \\  &   &   &   &   & 5 & 6 &   &  \\  &   &   &   &   &   & 6 & 7 &  \\  &   &   &   &   &   &   & 7 & 8\\  &   &   &   &   &   &   &   & 8\end{matrix}\right]\right )
$$

```python
>>> inspect(R)
nature(is_ordinary=False, is_exponential=True)
```
{{< /example >}}

In the above example we introduced another function `inspect` that studies the type of array it consumes. Before reporting its definition we remark that the matrix on the left is an usual production matrix (which tells us that $d_{6,4} = d_{5,3} + 4d_{5,4} = 25 + 4\cdot 10 = 65$, for example); on the other hand, the matrix on right helps to decide if the array is an exponential one by proving that each diagonal is an *arithmetic progression*, for more on this see{{< cite "barry2017riordan" >}}.

```python
def inspect(M):

    P = production_matrix(M, exp=False)                    # Ordinary production matrix.
    C = production_matrix(M, exp=True)                     # "Exponential" production matrix.

    is_ord = all(P[:1-i, 1] == P[i-1:, i]                  # A RA is ordinary if columns of its PM
                 for i in range(2, P.cols))                # are shifted but equals.

    diagonals = {d: [C[j+d,j] for j in range(1,C.rows-d)]  # Fetch matrix diagonals for the
                 for d in range(C.rows-3) }                # exponential case.

    is_exp = all(map(is_arithmetic_progression,            # A Riordan array is exponential if `diagonals`
                     diagonals.values()))                  # are arithmetic progressions, all of them.

    return nature(is_ord, is_exp)


def is_arithmetic_progression(prog):

    steps = len(prog)-1
    for _ in range(steps):
        prog = [(b-a).simplify()                   # Reduce the list by consecutive differences,
                for a, b in zip(prog, prog[1:])]   # till a single object survives.

    assert len(prog) == 1                          # Consistency check of the last comment.

    return prog.pop() == 0                         # Finally, the reduced object has to vanish.
```

{{< example >}}
In this example we explore an exponential Riordan array starting from the generating functions of the Pascal triangle. Surprisingly the array we get back is known in the OEIS (<https://oeis.org/A021009>) and looking for some comments we quote the observation

{{< blockquote author="Peter Bala" url="https://oeis.org/A021009" >}}
*“the generalized Riordan array $(e^x, x)$ with respect to the sequence $n!$ is Pascal's triangle A007318”*
{{< /blockquote >}}

```python
>>> d_series, h_series = Eq(d_fn(t), 1/(1-t)), Eq(h_fn(t), t/(1-t))
>>> d_series, h_series
```

$$
\left ( d{\left (t \right )} = \frac{1}{1-t}, \quad h{\left (t \right )} = \frac{t}{1-t}\right )
$$

```python
>>> R = matrix(10, 10, riordan_matrix_exponential(
...                     riordan_matrix_by_convolution(
...                       10, d_series, h_series)))
>>> R
```

$$
\left[\begin{matrix}1 &   &   &   &   &   &   &   &   &  \\1 & 1 &   &   &   &   &   &   &   &  \\2 & 4 & 1 &   &   &   &   &   &   &  \\6 & 18 & 9 & 1 &   &   &   &   &   &  \\24 & 96 & 72 & 16 & 1 &   &   &   &   &  \\120 & 600 & 600 & 200 & 25 & 1 &   &   &   &  \\720 & 4320 & 5400 & 2400 & 450 & 36 & 1 &   &   &  \\5040 & 35280 & 52920 & 29400 & 7350 & 882 & 49 & 1 &   &  \\40320 & 322560 & 564480 & 376320 & 117600 & 18816 & 1568 & 64 & 1 &  \\362880 & 3265920 & 6531840 & 5080320 & 1905120 & 381024 & 42336 & 2592 & 81 & 1\end{matrix}\right]
$$

```python
>>> production_matrix(R), production_matrix(R, exp=True)
```

$$
\left ( \left[\begin{matrix}1 & 1 &   &   &   &   &   &   &  \\1 & 3 & 1 &   &   &   &   &   &  \\  & 4 & 5 & 1 &   &   &   &   &  \\  &   & 9 & 7 & 1 &   &   &   &  \\  &   &   & 16 & 9 & 1 &   &   &  \\  &   &   &   & 25 & 11 & 1 &   &  \\  &   &   &   &   & 36 & 13 & 1 &  \\  &   &   &   &   &   & 49 & 15 & 1\\  &   &   &   &   &   &   & 64 & 17\end{matrix}\right], \quad \left[\begin{matrix}1 & 1 &   &   &   &   &   &   &  \\1 & 3 & 2 &   &   &   &   &   &  \\  & 2 & 5 & 3 &   &   &   &   &  \\  &   & 3 & 7 & 4 &   &   &   &  \\  &   &   & 4 & 9 & 5 &   &   &  \\  &   &   &   & 5 & 11 & 6 &   &  \\  &   &   &   &   & 6 & 13 & 7 &  \\  &   &   &   &   &   & 7 & 15 & 8\\  &   &   &   &   &   &   & 8 & 17\end{matrix}\right]\right )
$$

```python
>>> inspect(R)
nature(is_ordinary=False, is_exponential=True)
```
{{< /example >}}

### Group inverse elements {#sec:bg-group-inverse-elements}

In this final section we show how to compute the compositional inverse of a function and then apply this procedure to find the inverse of a given Riordan array. By small steps, your task is to find the compositional inverse of Pascal array's $h$ function

$$
h(t)= \frac{t}{1-t},
$$

namely you want to find a function $\bar{h}$ such that $\bar{h}(h(t))=t$. Starting from this very last identity we use the substitution notation

$$
\bar{h}(h(t)) = t \leftrightarrow \left[ \bar{h}(y) = t\, | \, y = h(t) \right]
$$

that allows us to reduce the original problem to solve $y = h(t)$ with respect to $t$; formally, using the definition of $h$ we rewrite

$$
y = \frac{t}{1-t} \quad\text{that implies}\quad t = \frac{y}{1+y}.
$$

The latter identity can be used back in $\bar{h}(y) = t$ as substitution for $t$ yielding $\displaystyle \bar{h}(y)= \frac{y}{1+y}$ as required; this procedure is promptly implemented as

```python
def compositional_inverse(h_eq, y=symbols('y'), check=True):

    spec, body = h_eq.lhs, h_eq.rhs                   # Destructuring function $h$ denoted by `h_eq`,
    t, = spec.args                                    # let `t` be the formal var of function $h$.
                                                      # $\bar{h}(h(t)) = t \leftrightarrow \left[ \bar{h}(y) = t\, | \, y = h(t) \right]$ allows us
    sols = solve(Eq(y, body), t)                      # to solve $y = h(t)$ with respect to $t$ because
    for sol in sols:                                  # $h(t)$ is known, denoted by `body`. For each
        L = Lambda(y, sol)                            # solution `sol`, which depends on $y$, we build
        if L(0) == 0:                                 # a callable object `L`. If it vanishes in $0$ and
                                                      # $\bar{h}(h(t))=t$, then it is a compositional
            if check: assert L(body).simplify() == t  # inverse of $h$.

            h_bar = Function(r'\bar{{ {} }}'.format(  # Prepare the name for function $\bar{h}$ and
                str(spec.func)))
            eq = Eq(h_bar(y), sol.factor())           # build the corresponding equation that defines
            return eq                                 # $\bar{h}(y)$, compositional inverse of $h(t)$.

    raise ValueError                                  # If the above code fails to return, raise an error.
```

```python
def group_inverse(d_eq, h_eq, post=identity, check=True):

    t, y = symbols('t y')                                   # Formal symbols for symbolic functions $f$ and $g$.
    g_fn, f_fn = Function('g'), Function('f')

    with lift_to_Lambda(d_eq, return_eq=False) as D:        # Promote equations `d` and `h` to become
      with lift_to_Lambda(h_eq, return_eq=True) as H:       # callables objects, returning equations as well.
        f_eq = compositional_inverse(H(t), y, check)        # Let function $f$ be the compositional inverse of
        with lift_to_Lambda(f_eq, return_eq=False) as F:    # function $h$, then promote it as callable and
            F_t = F(t)                                      # (i) evaluate it at $t$;
            g = post(1/D(F_t))                              # (ii) build and refine $g$, the first function of
            f = post(F_t)                                   # the new Ra; (iii) refine $f$, the snd function.

    g_eq = Eq(g_fn(t), g.simplify())                        # Build corresponding equation objects with
    f_eq = Eq(f_fn(t), f.simplify())                        # simplified expressions.

    if check:                                               # If it is required to certify the computation,
        with lift_to_Lambda(g_eq, return_eq=False) as G:    # then promote the just built equations `g` and
          with lift_to_Lambda(f_eq, return_eq=False) as F:  # `f` to perform group operation in order to
            H_rhs = H(t).rhs                                # check that, it yields the identity element,
            assert (D(t)*G(H_rhs)).simplify() == 1          # which has (i) $1$ as first component and
            assert F(H_rhs).simplify() == t                 # (ii) $t$ as second component.

    return g_eq, f_eq
```

{{< example >}}
Compositional inverse of Catalan tringle's $h$ generating function:

```python
>>> catalan_term = (1-sqrt(1-4*t))/(2*t)
>>> d_series = Eq(d_fn(t), catalan_term)
>>> h_series = Eq(h_fn(t), t*catalan_term)
>>> h_series, compositional_inverse(h_series)
```

$$
\left ( h{\left (t \right )} = - \frac{1}{2} \sqrt{- 4 t + 1} + \frac{1}{2}, \quad \bar{ h }{\left (y \right )} = - y \left(y - 1\right)\right )
$$

```python
>>> C_inverse = group_inverse(d_series, h_series, post=radsimp)
>>> C_inverse
```

$$
\left ( g{\left (t \right )} = \frac{1}{2} \sqrt{4 t^{2} - 4 t + 1} + \frac{1}{2}, \quad f{\left (t \right )} = t \left(- t + 1\right)\right )
$$

```python
>>> R = Matrix(10, 10, riordan_matrix_by_convolution(
...                     10, C_inverse[0], C_inverse[1]))
>>> R
```

$$
\left[\begin{matrix}1 &   &   &   &   &   &   &   &   &  \\-1 & 1 &   &   &   &   &   &   &   &  \\  & -2 & 1 &   &   &   &   &   &   &  \\  & 1 & -3 & 1 &   &   &   &   &   &  \\  &   & 3 & -4 & 1 &   &   &   &   &  \\  &   & -1 & 6 & -5 & 1 &   &   &   &  \\  &   &   & -4 & 10 & -6 & 1 &   &   &  \\  &   &   & 1 & -10 & 15 & -7 & 1 &   &  \\  &   &   &   & 5 & -20 & 21 & -8 & 1 &  \\  &   &   &   & -1 & 15 & -35 & 28 & -9 & 1\end{matrix}\right]
$$
{{< /example >}}

## Conclusions {.unnumbered}

This chapter offers to the reader a concise review of the theory of Riordan Arrays by recalling definitions, characterizations and their fundamental properties; moreover, we pair these formal arguments with a set of software abstractions that allow us to mimic the theory with objects living in a computer. Coding our definitions using the Python programming language and taking advantage of the symbolic module *Sympy*, we provide a coherent and unified environment to experiment in.
