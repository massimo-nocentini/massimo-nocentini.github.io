---
title: "Building Abstractions with Procedures"
linkTitle: "Abstractions with Procedures"
weight: 10
label: "ch:procedures"
---

{{< newthought "Computational processes are abstract beings" />}} that inhabit computers: as they evolve, they manipulate other abstract things called data, directed by a pattern of rules called a program.{{< cite "abelson1996,perlis1982" >}} Abelson and Sussman open *Structure and Interpretation of Computer Programs* by stripping programming down to its epistemological core. Every powerful language provides three mechanisms for organizing complexity: **primitive expressions** representing the simplest entities, **means of combination** by which compound elements are built from simpler ones, and **means of abstraction** by which compound elements can be named and manipulated as units.{{< cite "mccarthy1960" >}} In this chapter we formalize the substitution model of evaluation, distinguish linear recursive, iterative, and tree-recursive processes by their asymptotic orders of growth, analyze logarithmic algorithms for exponentiation, greatest common divisors, and probabilistic primality testing, and elevate procedures to first-class mathematical objects — constructing numerical integration, bisection, fixed-point search, continued fractions, and Newton's method as composable higher-order operators.

## The Elements of Programming and the Substitution Model {#sec:proc-elements}

In Lisp-family languages — both Scheme and Wolfram Language — compound expressions are trees: an operator applied to zero or more operands. Evaluating a compound combination proceeds recursively: evaluate the subexpressions of the combination, and then apply the procedure denoted by the operator to the arguments denoted by the operands. Because this rule applies identically at every internal node, evaluation flows upward from leaves to root by **tree accumulation**.{{< index "tree accumulation" >}}

{{< fig src="images/computer-programs/sicp-fig-1-1.gif" label="fig:sicp-1-1" alt="Expression tree for (* (+ 2 (* 4 6)) (+ 3 5 7)) showing bottom-up evaluation to 390." short="SICP Fig. 1.1: Tree accumulation of a compound combination" >}}SICP Figure 1.1 (CC BY-SA 4.0, MIT Press). Tree representation of the combination `(* (+ 2 (* 4 6)) (+ 3 5 7))`: values percolate upward from primitive numerals at the leaves to the root value $390$.{{< /fig >}}

To understand what happens when a **compound procedure**{{< index "compound procedure" >}} is applied to arguments, SICP introduces the **substitution model**{{< index "substitution model" >}}: to apply a compound procedure to arguments, evaluate the body of the procedure with each formal parameter replaced by the corresponding argument. Yet even this elementary model bifurcates into two distinct reduction strategies depending on *when* arguments are evaluated.

{{< definition note="Applicative-Order vs. Normal-Order Evaluation" label="def:proc-eval-order" >}}
Let $f(x_1, \dots, x_k) \equiv E(x_1, \dots, x_k)$ be a pure compound procedure applied to operand expressions $e_1, \dots, e_k$:

1. **Applicative-order evaluation**{{< index "applicative-order evaluation" >}} (*evaluate the arguments and then apply*): first reduce each $e_i \Downarrow v_i$ to a value, then evaluate the substituted body $E[x_1 \mapsto v_1, \dots, x_k \mapsto v_k]$.
2. **Normal-order evaluation**{{< index "normal-order evaluation" >}} (*fully expand and then reduce*): substitute the unevaluated operand expressions directly into the body, forming $E[x_1 \mapsto e_1, \dots, x_k \mapsto e_k]$, and reduce subexpressions only when their values are required by primitive operators.
{{< /definition >}}

By the Church–Rosser theorem of the $\lambda$-calculus,{{< cite "church1941" >}} whenever both orders terminate on a purely functional expression without side effects, they yield the identical value. However, they differ sharply on two counts:

- **Termination.** Consider Exercise 1.5's pathological definition $p() \equiv p()$ and $\mathrm{test}(x, y) \equiv \text{if } x = 0 \text{ then } 0 \text{ else } y$. Under applicative order, $\mathrm{test}(0, p())$ loops forever trying to evaluate $p()$ before entering $\mathrm{test}$; under normal order, $x = 0$ succeeds immediately and returns $0$ without ever touching $p()$.
- **Work duplication.** If a formal parameter appears multiple times in $E$, normal-order substitution recomputes the same operand expression repeatedly (unless memoized as call-by-need, which we meet in Part II).

This distinction also explains why conditional expressions (`if` and `cond` in Scheme; `If` and `Which` in Wolfram Language with attribute `HoldRest`) *must* be **special forms**{{< index "special form" >}} rather than ordinary applicative-order procedures. If Alyssa P. Hacker tries to define `new-if` as an ordinary procedure (Exercise 1.6), every recursive `sqrt-iter` call eagerly evaluates its recursive `else`-branch before `new-if` can inspect the predicate, causing infinite recursion.

### Black-Box Abstraction and Newton's Method for Roots {#sec:proc-sqrt}

Declarative mathematics defines $\sqrt{x}$ by the predicate $y \ge 0 \text{ and } y^2 = x$, telling us *what* a square root is without telling us *how* to find one. Imperative computation bridges that gap via Heron of Alexandria's specialization of Newton's method: given a positive guess $y_k$ for $\sqrt{x}$, the average of $y_k$ and $x/y_k$ yields a strictly better guess,

$$
y_{k+1} = \frac{1}{2}\!\left(y_k + \frac{x}{y_k}\right), \qquad y_{k+1} - \sqrt{x} = \frac{(y_k - \sqrt{x})^2}{2y_k}. \label{eq:proc-heron}
$$

The error identity in {{< eqref "eq:proc-heron" >}} is remarkable: for any positive $y_0$, $y_1 \ge \sqrt{x}$ by the AM–GM inequality, and every subsequent step squares the relative error — doubling the number of accurate significant digits at each iteration (**quadratic convergence**).{{< index "quadratic convergence" >}} By the same principle, cube roots $y^3 = x$ follow the iteration $y_{k+1} = \frac{1}{3}(x/y_k^2 + 2y_k)$ (Exercise 1.8).

Equally important is how the program is *structured*. A complex task like `sqrt` decomposes into subproblems — `good-enough?`, `improve`, `average` — each treated as a **procedural abstraction** (black box) whose internal parameter names are invisible to callers. By nesting helper definitions inside `sqrt` via **block structure**,{{< index "block structure" >}} the target $x$ remains free in the inner procedures and is captured automatically through **lexical scoping**,{{< index "lexical scoping" >}} eliminating redundant parameter threading.

{{< fig src="images/computer-programs/sicp-fig-1-2.gif" label="fig:sicp-1-2" alt="Hierarchical decomposition diagram of sqrt into sqrt-iter, good-enough?, improve, square, abs, and average." short="SICP Fig. 1.2: Procedural decomposition of sqrt" >}}SICP Figure 1.2 (CC BY-SA 4.0, MIT Press). Procedural decomposition of the square-root program into a hierarchy of black-box abstractions.{{< /fig >}}

## Procedures and the Processes They Generate {#sec:proc-processes}

A procedure is a local syntactic pattern; a **process**{{< index "computational process" >}} is the global evolution of space and time that unfolds when the procedure executes. Two syntactically recursive procedures can generate radically different computational shapes.

### Linear Recursion, Iteration, and Tail Calls {#sec:proc-rec-iter}

Consider computing $n!$. The direct mathematical identity $n! = n \cdot (n-1)!$ generates a **linear recursive process**:{{< index "linear recursive process" >}} an expanding chain of $n$ deferred multiplications builds up before contracting back to the final product, requiring $\Theta(n)$ time and $\Theta(n)$ deferred-operation space ({{< xref "fig:sicp-1-3" "full" >}}).

{{< fig src="images/computer-programs/sicp-fig-1-3.gif" label="fig:sicp-1-3" alt="Expansion and contraction shape of a linear recursive process computing factorial(6)." short="SICP Fig. 1.3: Linear recursive process for 6!" >}}SICP Figure 1.3 (CC BY-SA 4.0, MIT Press). A linear recursive process for computing $6!$: the interpreter must maintain a growing chain of deferred multiplications of length proportional to $n$.{{< /fig >}}

By contrast, maintaining a running product $p$ and counter $k$ under the transition $(p, k) \mapsto (k \cdot p,\, k + 1)$ from $(1, 1)$ until $k > n$ generates a **linear iterative process**:{{< index "linear iterative process" >}} at every step, the entire state of the computation is captured by a fixed number of state variables, requiring $\Theta(n)$ time and $\Theta(1)$ space ({{< xref "fig:sicp-1-4" "full" >}}).

{{< fig src="images/computer-programs/sicp-fig-1-4.gif" label="fig:sicp-1-4" alt="Constant-width trace of a linear iterative process computing fact-iter(1, 1, 6)." short="SICP Fig. 1.4: Linear iterative process for 6!" >}}SICP Figure 1.4 (CC BY-SA 4.0, MIT Press). A linear iterative process for computing $6!$: state transitions have constant width, requiring only $\Theta(1)$ space in a tail-recursive implementation.{{< /fig >}}

Crucially, SICP distinguishes a **recursive procedure** (a syntactic property: the definition refers to itself) from a **recursive process** (an execution property: deferred operations accumulate). In a **tail-recursive**{{< index "tail recursion" >}} language such as Scheme,{{< cite "steele1977" >}} a self-call in tail position executes in constant space without growing the call stack — eliminating any need for special looping constructs (`for`, `while`, `do`) as primitives.

{{< definition note="Asymptotic Order of Growth" label="def:proc-theta" >}}
Let $R(n)$ be the amount of a resource (time steps or memory cells) consumed by a process on a problem of size $n$. We say $R(n)$ has **order of growth** $\Theta(f(n))$,{{< index "order of growth" >}} written $R(n) = \Theta(f(n))$, if there exist positive constants $k_1, k_2$ independent of $n$ such that

$$
k_1 f(n) \le R(n) \le k_2 f(n) \label{eq:proc-theta}
$$

for all sufficiently large $n$.
{{< /definition >}}

### Tree Recursion, Fibonacci Numbers, and Counting Change {#sec:proc-tree}

When a procedure invokes itself more than once per activation, it generates a **tree-recursive process**.{{< index "tree-recursive process" >}} The canonical example is the Fibonacci sequence $F_0 = 0$, $F_1 = 1$, $F_n = F_{n-1} + F_{n-2}$. Directly translating the recurrence produces a binary call tree whose leaves are all $0$s and $1$s ({{< xref "fig:sicp-1-5" "full" >}}).

{{< fig src="images/computer-programs/sicp-fig-1-5.gif" label="fig:sicp-1-5" alt="Binary call tree for computing fib(5) showing massive redundant recomputation of fib(3), fib(2), and fib(1)." short="SICP Fig. 1.5: Tree-recursive process for Fib(5)" >}}SICP Figure 1.5 (CC BY-SA 4.0, MIT Press). The tree-recursive process generated by computing `fib(5)`: the entire subcomputation `fib(3)` is duplicated, driving total calls to grow exponentially.{{< /fig >}}

By Binet's closed-form formula,

$$
F_n = \frac{\varphi^n - \psi^n}{\sqrt{5}}, \qquad \varphi = \frac{1 + \sqrt{5}}{2} \approx 1.61803, \qquad \psi = \frac{1 - \sqrt{5}}{2} = 1 - \varphi, \label{eq:proc-binet}
$$

the number of leaves in the call tree for $F_n$ is $F_{n+1}$, and the total number of procedure calls satisfies $C(n) = C(n-1) + C(n-2) + 1$ with $C(0) = C(1) = 1$, giving the exact formula $C(n) = 2F_{n+1} - 1 = \Theta(\varphi^n)$! Yet the *maximum depth* of the tree is only $n$, so tree-recursive Fibonacci requires $\Theta(\varphi^n)$ time but only $\Theta(n)$ space. Reformulating the computation as the simultaneous state update $(a, b) \mapsto (a + b,\, a)$ collapses the time to $\Theta(n)$ and space to $\Theta(1)$.

Even more astonishing growth arises in **Ackermann's function**{{< index "Ackermann function" >}} (Exercise 1.10), defined for integers $x, y \ge 0$ by $A(x, 0) = 0$, $A(0, y) = 2y$, $A(x, 1) = 2$, and $A(x, y) = A(x - 1,\, A(x, y - 1))$ otherwise. Fixing $x = 0, 1, 2$ yields $2n$, $2^n$, and the power tower $\underbrace{2^{2^{\cdot^{\cdot^2}}}}_{n}$ (tetration), illustrating how rapidly simple nested recursion escapes polynomial and exponential bounds.

Tree recursion is not merely a cautionary tale — it is often the clearest way to formulate combinatorial decompositions. Consider SICP's **counting change** problem: the number of ways $W(a, k)$ to make change for amount $a$ using the first $k$ coin denominations $\{d_1, \dots, d_k\}$ splits cleanly into ways that do *not* use coin $d_k$ plus ways that use *at least one* coin $d_k$:

$$
W(a, k) = W(a, k - 1) + W(a - d_k, k), \label{eq:proc-cc}
$$

with base cases $W(0, k) = 1$, $W(a, k) = 0$ for $a < 0$ or $k = 0$. Algebraically, $W(a, k)$ is the coefficient $[x^a]$ in the ordinary generating function $\prod_{j=1}^k (1 - x^{d_j})^{-1}$; for US coins $\{1, 5, 10, 25, 50\}$ and $a = 100$ cents, $W(100, 5) = 292$. Similarly, **Pascal's triangle** (Exercise 1.12) obeys the tree recurrence $\binom{n}{k} = \binom{n-1}{k-1} + \binom{n-1}{k}$ with boundary values $1$ along the edges.

### Logarithmic Processes: Repeated Squaring, Matrix Doubling, and Euclid's GCD {#sec:proc-log}

When each step reduces the problem size by a constant *factor* rather than a constant *difference*, running time drops from $\Theta(n)$ to $\Theta(\log n)$.

1. **Fast exponentiation.** Splitting $b^n$ by parity — $b^n = (b^{n/2})^2$ when $n$ is even and $b^n = b \cdot b^{n-1}$ when $n$ is odd — evaluates $b^n$ in $\Theta(\log n)$ multiplications. Maintaining the invariant $a \cdot b^n = \text{const}$ yields an iterative $\Theta(\log n)$-time, $\Theta(1)$-space algorithm (Exercise 1.16).
2. **Logarithmic Fibonacci (Exercise 1.19).** Because the linear recurrence $(a, b) \mapsto (a + b, a)$ is a special case ($p = 0, q = 1$) of the affine-linear family $T_{p,q}(a, b) = (bq + aq + ap,\, bp + aq)$, applying $T_{p,q}$ twice yields another member $T_{p',q'}$ of the exact same family with

$$
p' = p^2 + q^2, \qquad q' = 2pq + q^2. \label{eq:proc-fib-log}
$$

Equivalently, $\begin{pmatrix}F_{n+1} & F_n \\ F_n & F_{n-1}\end{pmatrix} = \begin{pmatrix}1 & 1 \\ 1 & 0\end{pmatrix}^n$, so repeated squaring computes $F_n$ in $\Theta(\log n)$ arithmetic operations!
3. **Euclid's Algorithm.** For integers $a > b > 0$, $\gcd(a, b) = \gcd(b,\, a \bmod b)$, terminating at $\gcd(a, 0) = a$. How fast does it converge?

{{< theorem note="Lamé's Theorem" label="thm:proc-lame" >}}
If Euclid's algorithm requires $k \ge 1$ remainder steps to compute $\gcd(a, b)$ with $a \ge b > 0$, then the smaller input satisfies $b \ge F_{k+1}$. Consequently, the number of steps satisfies $k = O(\log b)$ — specifically, $k$ never exceeds five times the number of decimal digits of $b$.{{< cite "knuth1981" >}}
{{< /theorem >}}

{{< proof >}}
Let $r_0 = a, r_1 = b, r_2, \dots, r_k > 0, r_{k+1} = 0$ be the sequence of remainders generated by the algorithm, so $r_{i-1} = q_i r_i + r_{i+1}$ with quotients $q_i \ge 1$ for $1 \le i \le k$, and $q_k \ge 2$ since $r_{k-1} > r_k$ and $r_{k+1} = 0$. Working backward from the bottom: $r_k \ge 1 = F_2$ and $r_{k-1} = q_k r_k \ge 2 = F_3$. By backward induction, $r_{k-j} = q_{k-j+1} r_{k-j+1} + r_{k-j+2} \ge F_{j+1} + F_j = F_{j+2}$. Setting $j = k - 1$ gives $b = r_1 \ge F_{k+1} \approx \varphi^{k+1}/\sqrt{5}$, and taking logarithms yields $k \le \log_\varphi(\sqrt{5}\,b) - 1 = O(\log b)$. Consecutive Fibonacci pairs $(F_{k+2}, F_{k+1})$ achieve equality at every step.
{{< /proof >}}

### Testing for Primality: Fermat vs. Miller–Rabin {#sec:proc-prime}

Testing whether $n$ is prime by searching for its smallest divisor $d \ge 2$ terminates as soon as $d^2 > n$, giving a deterministic $\Theta(\sqrt{n})$ test. To leap to $\Theta(\log n)$, SICP turns to **Fermat's Little Theorem**: if $n$ is prime and $1 \le a < n$, then $a^n \equiv a \pmod n$ (equivalently $a^{n-1} \equiv 1 \pmod n$).

{{< thm kind="algorithm" note="Fermat and Miller–Rabin Probabilistic Primality Tests" label="alg:proc-primality" >}}
Given an odd integer $n > 2$ and a random base $a \in \{1, \dots, n-1\}$:

1. **Fermat test:** Compute $a^n \bmod n$ via $\Theta(\log n)$ modular repeated squaring (`expmod`). If $a^n \not\equiv a \pmod n$, then $n$ is definitely composite; otherwise $n$ passes the test for base $a$.
2. **Miller–Rabin refinement (Exercise 1.28):**{{< cite "miller1976,rabin1980" >}} Compute $a^{n-1} \bmod n$, checking at every squaring step $x \mapsto x^2 \bmod n$ whether $x \not\equiv 1, n - 1 \pmod n$ yet $x^2 \equiv 1 \pmod n$. Any such $x$ is a **nontrivial square root of $1 \pmod n$**, which cannot exist when $n$ is prime and immediately signals compositeness.
{{< /thm >}}

Why is Miller–Rabin essential? Because there exist infinitely many **Carmichael numbers**{{< index "Carmichael number" >}} — composite numbers $n$ (the smallest being $561 = 3 \cdot 11 \cdot 17$, followed by $1105, 1729, 2465, 2821, 6601$) satisfying $a^n \equiv a \pmod n$ for *every* integer $a$! Carmichael numbers fool the basic Fermat test with probability $1$ on every coprime base. By contrast, Rabin proved that for *every* odd composite $n$ (including every Carmichael number), at least $3/4$ of all bases $a \in \{1, \dots, n-1\}$ are Miller–Rabin witnesses;{{< cite "rabin1980" >}} running $t$ independent trials reduces false-positive probability below $4^{-t}$.

{{< fig src="images/computer-programs/ch1-convergence.svg" label="fig:ch1-convergence" alt="Two-panel Wolfram vector figure: left panel compares log, linear, quadratic, and golden-ratio exponential order-of-growth curves; right panel compares Newton quadratic convergence versus average-damped fixed-point convergence for sqrt(2)." short="Orders of growth and Newton vs. average-damped convergence for sqrt(2)" >}}Wolfram-computed comparison of Chapter 1's two central quantitative themes: *Left*, asymptotic separation among $\Theta(\log n)$, $\Theta(n)$, $\Theta(n^2)$, and tree-recursive Fibonacci's $\Theta(\varphi^n)$ growth. *Right*, error decay $|y_k - \sqrt{2}|$ on a logarithmic scale showing Newton's method ($y \mapsto \frac{1}{2}(y + 2/y)$) doubling accurate digits every iteration to reach machine precision in 5 steps, compared against geometric convergence of damped fixed-point iterations.{{< /fig >}}

## Formulating Abstractions with Higher-Order Procedures {#sec:proc-hop}

Procedures that manipulate only numbers are too weak to express general mathematical patterns. Just as $\sum_{i=a}^b f(i)$ abstracts the common skeleton of summing integers, cubes, and Leibniz's series for $\pi/8$, a language must support **higher-order procedures**:{{< index "higher-order procedure" >}} procedures that accept procedures as arguments or return procedures as values.{{< cite "church1941,landin1965,backus1978" >}}

### Accumulation, Quadrature, and Anonymous Functions {#sec:proc-accum}

Both `sum` and `product` are special cases of a single monoid-like combiner `accumulate`{{< index "accumulate" >}}:

$$
\mathrm{accumulate}(\oplus, e, f, a, \mathrm{next}, b) = f(a) \oplus f(\mathrm{next}(a)) \oplus \dots \oplus e, \label{eq:proc-accum}
$$

which immediately expresses:

- **Simpson's rule** (Exercise 1.29): partitioning $[a, b]$ into an even number $n$ of subintervals of width $h = (b - a)/n$ with $y_k = f(a + kh)$ yields

$$
\int_a^b f(x)\,dx \approx \frac{h}{3}\!\left(y_0 + 4y_1 + 2y_2 + 4y_3 + \dots + 2y_{n-2} + 4y_{n-1} + y_n\right), \label{eq:proc-simpson}
$$

which integrates every cubic polynomial *exactly* (error $O(h^4)$), far outperforming the midpoint rectangle rule ($O(h^2)$).
- **Wallis's product** (Exercise 1.31): $\frac{\pi}{4} = \frac{2 \cdot 4 \cdot 4 \cdot 6 \cdot 6 \cdot 8 \cdots}{3 \cdot 3 \cdot 5 \cdot 5 \cdot 7 \cdot 7 \cdots}$.
- **Filtered accumulation** (Exercise 1.33): restricting terms by a predicate $P$, unifying the sum of squares of primes in $[a, b]$ and the product of integers less than $n$ coprime to $n$.

Passing small one-off functions cleanly motivates **anonymous functions** (`lambda` in Scheme, `Function` in Wolfram Language) and local lexical bindings `let` — which SICP reveals to be pure syntactic sugar for an immediately applied `lambda`: `(let ((x e)) body)` is literally `((lambda (x) body) e)`.

### Half-Interval Search, Fixed Points, and Continued Fractions {#sec:proc-fp}

Higher-order procedures let us package general numerical algorithms directly as mathematical operators:

1. **Half-interval (bisection) method.** If $f$ is continuous on $[a, b]$ with $f(a) < 0 < f(b)$, testing the midpoint $m = (a+b)/2$ halves the bracketing interval at every step, guaranteeing a root to tolerance $\varepsilon$ in $\lceil \log_2((b-a)/\varepsilon) \rceil = \Theta(\log(1/\varepsilon))$ evaluations.
2. **Fixed-point search.** A number $x^*$ is a **fixed point**{{< index "fixed point" >}} of $f$ if $f(x^*) = x^*$. Starting from $x_0$, iterating $x_{k+1} = f(x_k)$ converges locally whenever $|f'(x^*)| < 1$. For instance, $x \mapsto \cos x$ converges to the Dottie number $0.739085\dots$, and $x \mapsto 1 + 1/x$ converges to the golden ratio $\varphi$.

{{< proposition note="Contraction and Average Damping" label="prop:proc-damping" >}}
To find the $n$-th root $x^{1/n}$ as a fixed point of $g_0(y) = x / y^{n-1}$, naive iteration diverges or oscillates because $g_0'(x^{1/n}) = -(n - 1)$ has magnitude $\ge 1$ for every $n \ge 2$. Applying the **average-damping operator**{{< index "average damping" >}} $(\mathcal{A}g)(y) := \frac{1}{2}(y + g(y))$ repeatedly $k$ times produces $g_k = \mathcal{A}^k g_0$ with fixed-point derivative

$$
g_k'\!\left(x^{1/n}\right) = 1 - \frac{n}{2^k}. \label{eq:proc-damp-deriv}
$$

Hence $|g_k'(x^{1/n})| < 1$ if and only if $2^k > n/2$, i.e., $k \ge \lfloor \log_2 n \rfloor$ (with $k = \lfloor \log_2 n \rfloor$ strictly contractive whenever $n$ is not a power of $2$, and $k = \log_2 n$ giving superlinear/quadratic convergence $g_k'(x^{1/n}) = 0$ whenever $n = 2^k$!).
{{< /proposition >}}

{{< proof >}}
Because $\mathcal{A}$ fixes every fixed point of $g$ and acts linearly on derivatives at $y^* = x^{1/n}$ via $(\mathcal{A}g)'(y^*) = \frac{1}{2}(1 + g'(y^*))$, induction on $k$ gives $g_k'(y^*) - 1 = 2^{-k}(g_0'(y^*) - 1) = 2^{-k}(-n) = -n/2^k$, yielding {{< eqref "eq:proc-damp-deriv" >}}. The strict contraction condition $-1 < 1 - n/2^k < 1$ simplifies immediately to $0 < n/2^k < 2$, i.e., $2^k > n/2$. For $n = 2$ and $k = 1$, $g_1'(y^*) = 0$, recovering the quadratic convergence of Heron's formula {{< eqref "eq:proc-heron" >}}.
{{< /proof >}}

3. **Infinite continued fractions** (Exercises 1.37–1.39). A $k$-term finite **continued fraction**{{< index "continued fraction" >}}

$$
\mathrm{CF}_k(N, D) = \cfrac{N_1}{D_1 + \cfrac{N_2}{D_2 + \ddots + \cfrac{N_k}{D_k}}} \label{eq:proc-cf}
$$

is evaluated cleanly either top-down recursively or bottom-up iteratively in $\Theta(k)$ steps. Setting $N_i = D_i = 1$ yields $1/\varphi$; setting $N_i = 1$ and $D_i = 1, 2, 1, 1, 4, 1, 1, 6, \dots$ yields Euler's expansion of $e - 2$; and setting $N_1 = x$, $N_i = -x^2$ ($i \ge 2$), $D_i = 2i - 1$ yields Lambert's continued fraction for $\tan x$.

### Procedures as Returned Values and First-Class Status {#sec:proc-return}

Returning procedures as values turns calculus itself into executable code. Defining the derivative operator $(Dg)(x) \approx \frac{g(x + dx) - g(x)}{dx}$ lets us write **Newton's transform**{{< index "Newton's method" >}} as a higher-order function $g \mapsto \bigl(x \mapsto x - g(x)/Dg(x)\bigr)$, so solving $g(x) = 0$ is simply finding a fixed point of the Newton-transformed function! Both average damping and Newton's transform are instances of a still higher abstraction: `fixed-point-of-transform(g, transform, guess)`.

SICP closes Chapter 1 by citing Christopher Strachey's four rights of **first-class elements**{{< index "first-class procedure" >}} in a programming language: they may be named by variables, passed as arguments to procedures, returned as the results of procedures, and included in data structures. Giving procedures full first-class status unlocks function composition (`compose`), $n$-fold iteration (`repeated`), discrete smoothing (`smooth`), and generic iterative improvement (`iterative-improve`) — setting the stage for Chapter 2, where procedures themselves will be used to *construct* data.

## In Wolfram Language {#sec:proc-wl}

Every algorithm and higher-order operator of SICP Chapter 1 translates directly into pure, stateless one-line Wolfram Language expressions with zero `Global` side effects. We verify each construction live against the Wolfram kernel, pairing the mathematical left-hand side with the kernel's verbatim `TeXForm`.

{{< marginnote >}}Section 1.1.7 (Heron's square-root iteration): Exact rational iterates $y_0, \dots, y_4$ of $y \mapsto \frac{1}{2}(y + 2/y)$ starting from $y_0 = 1$, together with the exact residual $y_4^2 - 2$: the denominator squares every step, showcasing quadratic convergence.{{< /marginnote >}}

```js
await show`With[{ys = NestList[(# + 2/#)/2 &, 1, 4]}, {ys, Last[ys]^2 - 2}]`
```

$$
\bigl\{\{y_k\}_{k=0}^4,\; y_4^2 - 2\bigr\} = \left\{\left\{1,\frac{3}{2},\frac{17}{12},\frac{577}{408},\frac{665857}{470832}\right\},\frac{1}{221682772224}\right\}
$$

{{< marginnote >}}Section 1.1.7 (Exercise 1.8 — Cube root): Five Newton iterates $y \mapsto \frac{1}{3}(2/y^2 + 2y)$ for $\sqrt[3]{2}$ starting from $y_0 = 1$, displaying the first four exact rationals and the numerical error $|y_5 - 2^{1/3}|$.{{< /marginnote >}}

```js
await show`With[{ys = NestList[(2/#^2 + 2 #)/3 &, 1, 5]}, {ys[[1 ;; 4]], N[Abs[Last[ys] - 2^(1/3)], 4]}]`
```

$$
\bigl\{\{y_k\}_{k=0}^3,\; |y_5 - 2^{1/3}|\bigr\} = \left\{\left\{1,\frac{4}{3},\frac{91}{72},\frac{1126819}{894348}\right\},1.199\times 10^{-20}\right\}
$$

{{< marginnote >}}Section 1.2.1 (Linear recursion vs. iteration & Exercise 1.10 Ackermann): Verifying $6! = 720$ via both linear recursion and tail-iterative `Nest`, alongside exact evaluation of Ackermann's function $\{A(1, 10), A(2, 4), A(3, 3)\}$ using anonymous self-recursion `#0`.{{< /marginnote >}}

```js
await show`With[{factRec = If[# == 1, 1, # #0[# - 1]] &, factIter = First[Nest[{#[[1]] #[[2]], #[[2]] + 1} &, {1, 1}, #]] &, ack = If[#2 == 0, 0, If[#1 == 0, 2 #2, If[#2 == 1, 2, #0[#1 - 1, #0[#1, #2 - 1]]]]] &}, {{factRec[6], factIter[6]}, {ack[1, 10], ack[2, 4], ack[3, 3]}}]`
```

$$
\bigl\{\{6!_{\text{rec}},\, 6!_{\text{iter}}\},\; \{A(1,10),\, A(2,4),\, A(3,3)\}\bigr\} = \{\{720,720\},\{1024,65536,65536\}\}
$$

{{< marginnote >}}Section 1.2.2 (Tree recursion & Binet's formula): Exact simplification of Binet's formula $(\varphi^n - \psi^n)/\sqrt{5}$ for $n = 0, \dots, 9$ alongside the exact tree-recursive call counts $C(n) = 2F_{n+1} - 1$ for `fib(0)` through `fib(9)` (note `fib(5)` executes $15$ calls, matching {{< xref "fig:sicp-1-5" "full" >}}!).{{< /marginnote >}}

```js
await show`With[{phi = GoldenRatio, psi = 1 - GoldenRatio, calls = If[# <= 1, 1, 1 + #0[# - 1] + #0[# - 2]] &}, {Table[FullSimplify[(phi^n - psi^n)/Sqrt[5]], {n, 0, 9}], Table[calls[n], {n, 0, 9}]}]`
```

$$
\begin{pmatrix} F_n \\ C(n) \end{pmatrix}_{n=0}^{9} = \left(
\begin{array}{cccccccccc}
 0 & 1 & 1 & 2 & 3 & 5 & 8 & 13 & 21 & 34 \\
 1 & 1 & 3 & 5 & 9 & 15 & 25 & 41 & 67 & 109 \\
\end{array}
\right)
$$

{{< marginnote >}}Section 1.2.2 (Counting change): Exact count of ways to make change for $100$ cents using US coins $\{1, 5, 10, 25, 50\}$, verified both by SICP's recursive partition tree and by extracting $[x^{100}]$ from the generating function $\prod_{d}(1 - x^d)^{-1}$.{{< /marginnote >}}

```js
await show`With[{coins = {1, 5, 10, 25, 50}, cc = If[#1 == 0, 1, If[#1 < 0 || #2 == 0, 0, #0[#1, #2 - 1] + #0[#1 - {1, 5, 10, 25, 50}[[#2]], #2]]] &}, {cc[100, 5], SeriesCoefficient[Times @@ (1/(1 - x^coins)), {x, 0, 100}]}]`
```

$$
\bigl\{W(100, 5),\; [x^{100}]\prod_{d}(1 - x^d)^{-1}\bigr\} = \{292,292\}
$$

{{< marginnote >}}Section 1.2.2 (Exercise 1.12 — Pascal's triangle): Generating rows $0$ through $5$ of Pascal's triangle via SICP's edge-and-sum recurrence and verifying that row sums equal $2^n$.{{< /marginnote >}}

```js
await show`With[{pascal = If[#2 == 0 || #2 == #1, 1, #0[#1 - 1, #2 - 1] + #0[#1 - 1, #2]] &}, With[{tri = Table[pascal[n, k], {n, 0, 5}, {k, 0, n}]}, {tri, Total /@ tri}]]`
```

$$
\begin{aligned}
\left\{\left\{\binom{n}{k}\right\}_{0 \le k \le n \le 5},\; \left\{\sum_{k=0}^n \binom{n}{k}\right\}_{n=0}^5\right\} = {} & \left\{\{\{1\},\{1,1\},\{1,2,1\},\{1,3,3,1\},\{1,4,6,4,1\},\{1,5,10,10,5,1\}\},\right.
\\ &\qquad \left.\{1,2,4,8,16,32\}\right\}
\end{aligned}
$$

{{< marginnote >}}Section 1.2.4 (Exercise 1.19 — $\Theta(\log n)$ Fibonacci via $T_{p,q}$ squaring): Applying SICP's logarithmic $(p, q)$ transformation {{< eqref "eq:proc-fib-log" >}} to compute $F_{50}$ and checking exact agreement with the $(1, 2)$ entry of $\begin{pmatrix}1&1\\1&0\end{pmatrix}^{50}$.{{< /marginnote >}}

```js
await show`With[{fibLog = If[#5 == 0, #2, If[EvenQ[#5], #0[#1, #2, #3^2 + #4^2, 2 #3 #4 + #4^2, #5/2], #0[#2 #4 + #1 #4 + #1 #3, #2 #3 + #1 #4, #3, #4, #5 - 1]]] &}, {fibLog[1, 0, 0, 1, 50], MatrixPower[{{1, 1}, {1, 0}}, 50][[1, 2]]}]`
```

$$
\bigl\{F_{50}^{\text{log}},\; \bigl(\begin{smallmatrix}1&1\\1&0\end{smallmatrix}\bigr)^{50}_{1,2}\bigr\} = \{12586269025,12586269025\}
$$

{{< marginnote >}}Section 1.2.5 (Euclid's GCD and Lamé's Theorem): Exact remainder trace of SICP's $\gcd(206, 40)$ alongside the worst-case consecutive Fibonacci input $(F_{11}, F_{10}) = (89, 55)$ requiring $9$ remainder steps to reach $1$.{{< /marginnote >}}

```js
await show`With[{traceGcd = NestWhileList[{#[[2]], Mod[#[[1]], #[[2]]]} &, {#, #2}, #[[2]] != 0 &] &}, {traceGcd[206, 40], Length[traceGcd[89, 55]] - 1}]`
```

$$
\bigl\{\text{trace}_{\gcd}(206, 40),\; \text{steps}_{\gcd}(89, 55)\bigr\} = \left\{\left(
\begin{array}{cc}
 206 & 40 \\
 40 & 6 \\
 6 & 4 \\
 4 & 2 \\
 2 & 0 \\
\end{array}
\right),9\right\}
$$

{{< marginnote >}}Section 1.2.6 (Exercise 1.28 — Carmichael $561$ fools Fermat, caught by Miller–Rabin): Verifying $561 = 3 \cdot 11 \cdot 17$ satisfies $a^{560} \equiv 1 \pmod{561}$ for every $a$ coprime to $561$ (100% Fermat false positives!), yet squaring $2^{35} \equiv 263 \pmod{561}$ reveals the nontrivial square root $67$ of $1 \pmod{561}$ ($67^2 \equiv 1 \pmod{561}$).{{< /marginnote >}}

```js
await show`With[{n = 561}, {FactorInteger[n], AllTrue[Select[Range[n - 1], CoprimeQ[#, n] &], PowerMod[#, n - 1, n] == 1 &], NestList[Mod[#^2, n] &, PowerMod[2, 35, n], 4]}]`
```

$$
\bigl\{\text{factors}(561),\; \text{FermatAllCoprime}(561),\; \{2^{35\cdot 2^k} \bmod 561\}_{k=0}^4\bigr\} = \left\{\left(
\begin{array}{cc}
 3 & 1 \\
 11 & 1 \\
 17 & 1 \\
\end{array}
\right),\text{True},\{263,166,67,1,1\}\right\}
$$

{{< marginnote >}}Section 1.3.1 (Higher-order `accumulate`): Defining the reusable right-associative sequence combiner `accumulate` unifying `sum`, `product`, Wallis's product, and Simpson's quadrature.{{< /marginnote >}}

```js
const accumulate = await show`Function[{comb, nullVal, term, a, next, b}, With[{xs = NestWhileList[next, a, # <= b &]}, Fold[comb, nullVal, Reverse[term /@ Most[xs]]]]]`
```

$$
\begin{aligned}
\text{accumulate} = {} & \{\text{comb},\text{nullVal},\text{term},a,\text{next},b\}\mapsto \text{With}[\{\text{xs}=\text{NestWhileList}[\text{next},a,\text{$\#$1}\leq b\&]\},
\\ &\qquad \text{Fold}[\text{comb},\text{nullVal},\text{Reverse}[\text{term}\text{/@}\text{Most}[\text{xs}]]]]
\end{aligned}
$$

{{< marginnote >}}Applying `${accumulate}` to Wallis's product (for $n = 10$ factors) and exact Simpson's rule on $f(x) = x^3$ over $[0, 1]$ with $n = 2$ and $n = 4$ panels (both recover the exact integral $\frac{1}{4}$!).{{< /marginnote >}}

```js
await show`With[{simpson = Function[{f, a, b, n}, With[{h = (b - a)/n}, (h/3) ${accumulate}[Plus, 0, (If[# == 0 || # == n, 1, If[OddQ[#], 4, 2]]) f[a + # h] &, 0, # + 1 &, n]]], wallis = 4 ${accumulate}[Times, 1, (2 # (2 # + 2))/(2 # + 1)^2 &, 1, # + 1 &, 10]}, {N[wallis, 6], simpson[#^3 &, 0, 1, 2], simpson[#^3 &, 0, 1, 4]}]`
```

$$
\bigl\{\pi_{\text{Wallis},10},\; S_2(x^3, 0, 1),\; S_4(x^3, 0, 1)\bigr\} = \left\{3.21378,\frac{1}{4},\frac{1}{4}\right\}
$$

{{< marginnote >}}Section 1.3.3 (Half-interval bisection method): Pure bisection solver locating the root of $\sin x = 0$ on $[2, 4]$ ($\pi$) and $x^3 - 2x - 3 = 0$ on $[1, 2]$ to precision $10^{-10}$.{{< /marginnote >}}

```js
const halfInterval = await show`Function[{f, a, b, tol}, Mean[NestWhile[With[{m = Mean[#]}, If[f[m] > 0, {#[[1]], m}, {m, #[[2]]}]] &, {N[a, 14], N[b, 14]}, Abs[#[[2]] - #[[1]]] > tol &]]]`
```

$$
\begin{aligned}
\text{halfInterval} = {} & \{f,a,b,\text{tol}\}\mapsto \text{Mean}[\text{NestWhile}[\text{With}[\{m=\text{Mean}[\text{$\#$1}]\},
\\ &\qquad \text{If}[f(m)>0,\{\text{$\#$1}[[1]],m\},\{m,\text{$\#$1}[[2]]\}]]\&,\{N[a,14],N[b,14]\},| \text{$\#$1}[[2]]-\text{$\#$1}[[1]]| >\text{tol}\&]]
\end{aligned}
$$

{{< marginnote >}}Evaluating `${halfInterval}` on $f(x) = -\sin x$ over $[2, 4]$ (where $f(2) < 0 < f(4)$) and $g(x) = x^3 - 2x - 3$ over $[1, 2]$.{{< /marginnote >}}

```js
await show`{N[${halfInterval}[-Sin[#] &, 2, 4, 10^-10], 8], N[${halfInterval}[#^3 - 2 # - 3 &, 1, 2, 10^-10], 8]}`
```

$$
\bigl\{\text{root}_{[2,4]}(\sin x),\; \text{root}_{[1,2]}(x^3 - 2x - 3)\bigr\} = \{3.1415927,1.8932892\}
$$

{{< marginnote >}}Section 1.3.3 (Fixed-point search, average damping, and Exercise 1.36): Defining reusable `fixedPt` and `avgDamp`, finding the Dottie number ($\cos x = x$), golden ratio ($1 + 1/x = x$), and comparing undamped vs. average-damped iteration counts for $x^x = 1000$ ($x = \ln 1000 / \ln x$).{{< /marginnote >}}

```js
const fixedPt = await show`Function[{f, x0, tol}, FixedPointList[f, N[x0, 12], SameTest -> (Abs[#1 - #2] < tol &)]]`
```

$$
\text{fixedPt} = \{f,\text{x0},\text{tol}\}\mapsto \text{FixedPointList}[f,N[\text{x0},12],\text{SameTest}\to (| \text{$\#$1}-\text{$\#$2}| <\text{tol}\&)]
$$

{{< marginnote >}}Running `${fixedPt}` on $\cos x$, $1 + 1/x$, and Exercise 1.36's $x^x = 1000$: average damping slashes convergence at tolerance $10^{-6}$ from $40$ steps down to just $11$ steps!{{< /marginnote >}}

```js
await show`With[{avgDamp = Function[f, Function[x, (x + f[x])/2]], g = Log[1000]/Log[#] &}, With[{u = ${fixedPt}[g, 2, 10^-6], d = ${fixedPt}[avgDamp[g], 2, 10^-6]}, {N[Last[${fixedPt}[Cos, 1, 10^-8]], 7], N[Last[${fixedPt}[1 + 1/# &, 1, 10^-8]], 7], N[Last[d], 7], Length[u] - 1, Length[d] - 1}]]`
```

$$
\bigl\{x_{\cos}^*,\; \varphi,\; x_{x^x=1000}^*,\; N_{\text{undamped}},\; N_{\text{damped}}\bigr\} = \{0.7390851,1.618034,4.555536,40,11\}
$$

{{< marginnote >}}Section 1.3.3 (Exercises 1.37–1.39 — Continued fractions): Reusable iterative `contFrac` evaluating 12-term rational convergents for $1/\varphi$, Euler's $e - 2$, and Lambert's continued fraction for $\tan(\pi/4) = 1$.{{< /marginnote >}}

```js
await show`With[{cf = Function[{nFn, dFn, k}, Fold[nFn[#2]/(dFn[#2] + #1) &, 0, Reverse[Range[k]]]]}, {cf[1 &, 1 &, 12], N[2 + cf[1 &, If[Mod[#, 3] == 2, 2 (# + 1)/3, 1] &, 12], 9], N[cf[If[# == 1, Pi/4, -(Pi/4)^2] &, 2 # - 1 &, 8], 9]}]`
```

$$
\bigl\{\mathrm{CF}_{12}(1/\varphi),\; 2 + \mathrm{CF}_{12}(e - 2),\; \mathrm{CF}_{8}(\tan\tfrac{\pi}{4})\bigr\} = \left\{\frac{144}{233},2.71828182,1.0000000\right\}
$$

{{< marginnote >}}Section 1.3.4 (Procedures as returned values — Newton's transform, `compose`, `repeated`, `smooth`, and $n$-th roots): Verifying symbolically that Newton's transform of $g(y) = y^2 - x$ collapses identically to Heron's map $\frac{1}{2}(y + x/y)$, checking `((repeated square 2) 5) = 625`, expanding $2$-fold `smooth`, and computing $2^{1/16}$ via $\lfloor \log_2 16 \rfloor = 4$ average dampings!{{< /marginnote >}}

```js
await show`With[{newtonT = Function[g, Function[y, Simplify[y - g[y]/g'[y]]]], rep = Function[{f, n}, Function[x, Nest[f, x, n]]], smooth = Function[f, Function[x, (f[x - h] + f[x] + f[x + h])/3]], avgDamp = Function[f, Function[x, (x + f[x])/2]]}, {newtonT[#^2 - x &][y], rep[#^2 &, 2][5], Expand[rep[smooth, 2][f][x]], N[Last[${fixedPt}[rep[avgDamp, 4][2/#^15 &], 1, 10^-9]], 8]}]`
```

$$
\begin{aligned}
\bigl\{\mathcal{N}[y^2 - x](y),\; \mathrm{sq}^{\circ 2}(5),\; \mathcal{S}^2[f](x),\; 2^{1/16}\bigr\} = {} & \left\{\frac{x+y^2}{2 y},625,\frac{f(x)}{3}+\frac{1}{9} f(-2 h+x)+\frac{2}{9} f(-h+x)+\frac{2}{9} f(h+x)\right.
\\ &\qquad \left.+\frac{1}{9} f(2 h+x),1.0442738\right\}
\end{aligned}
$$

## Exercises {#sec:proc-exercises}

{{< thm kind="exercise" note="Exercise 1.11 — Three-Term Recurrence: Tree, Iteration, and Matrix Power" label="ex:proc-ex111" >}}
A function $f$ is defined by $f(n) = n$ if $n < 3$, and $f(n) = f(n - 1) + 2f(n - 2) + 3f(n - 3)$ if $n \ge 3$. Contrast the tree-recursive, $\Theta(n)$ three-state iterative, and $\Theta(\log n)$ companion-matrix processes for computing $f(n)$, and evaluate $f(0), \dots, f(10)$ as well as $f(20)$.
{{< /thm >}}

{{< details summary="Solution" >}}
The tree-recursive translation takes $\Theta(\lambda^n)$ steps where $\lambda \approx 2.3744$ is the dominant real root of $\lambda^3 - \lambda^2 - 2\lambda - 3 = 0$. Packaging three consecutive values $(a, b, c) = (f(k+2), f(k+1), f(k))$ under the state transition $(a, b, c) \mapsto (a + 2b + 3c,\, a,\, b)$ from $(2, 1, 0)$ yields a $\Theta(n)$-time, $\Theta(1)$-space iterative process. Expressing that same linear map as the $3 \times 3$ companion matrix $M = \begin{pmatrix}1 & 2 & 3 \\ 1 & 0 & 0 \\ 0 & 1 & 0\end{pmatrix}$ gives $f(n) = (M^n \cdot (2, 1, 0)^\top)_3$ in $\Theta(\log n)$ arithmetic operations.

{{< marginnote >}}Verifying the 3-state iterative process and $\Theta(\log n)$ companion-matrix power for SICP Exercise 1.11 on $n = 0, \dots, 10$ and $n = 20$.{{< /marginnote >}}

```js
await show`With[{fIter = Function[n, Last[Nest[{#[[1]] + 2 #[[2]] + 3 #[[3]], #[[1]], #[[2]]} &, {2, 1, 0}, n]]], M = {{1, 2, 3}, {1, 0, 0}, {0, 1, 0}}}, {Table[fIter[n], {n, 0, 10}], fIter[20], (MatrixPower[M, 20] . {2, 1, 0})[[3]]}]`
```

$$
\bigl\{\{f(n)\}_{n=0}^{10},\; f_{\text{iter}}(20),\; (M^{20} v_0)_3\bigr\} = \{\{0,1,2,4,11,25,59,142,335,796,1892\},10771211,10771211\}
$$
{{< /details >}}

{{< thm kind="exercise" note="Exercise 1.46 — Unifying Iterative Improvement" label="ex:proc-iter-improve" >}}
Design a single higher-order generator `iterative-improve(goodEnoughQ, improve)` that returns a procedure starting from an initial guess and iterating `improve` until `goodEnoughQ` holds. Show that both Heron's square root and general fixed-point search arise as one-line specializations of `iterative-improve`.
{{< /thm >}}

{{< details summary="Solution" >}}
In Wolfram Language, `Function[{goodQ, imp}, Function[x0, NestWhile[imp, x0, !goodQ[#] &]]]` captures `iterative-improve` directly. Specializing `goodQ` to `Abs[#^2 - x] < tol` and `imp` to `(# + x/#)/2` produces `sqrt`; specializing `goodQ` to `Abs[f[#] - #] < tol` and `imp` to `f` produces `fixed-point`.
{{< /details >}}
