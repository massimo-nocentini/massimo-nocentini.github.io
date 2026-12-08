---
title: "Computing with Register Machines"
linkTitle: "Register Machines"
weight: 50
label: "ch:register-machines"
---

{{< newthought "Up to this point, every computational process" />}} has floated atop a preexisting Lisp evaluator: even the metacircular evaluator of Chapter 4 inherits recursion, tail-call discipline, environment lookup, and automatic memory reclamation from its host Scheme implementation. In Chapter 5 of SICP, Abelson and Sussman remove that last veil of abstraction by descending directly to the hardware level of **register machines** — finite-state controllers driving a fixed set of storage registers, a single auxiliary stack, and linear vector memory — and then climbing back up by constructing a register-machine simulator, a **stop-and-copy garbage collector**, an **explicit-control evaluator** for Scheme, and a full **Scheme-to-register-machine compiler**.{{< cite "abelson1996,mccarthy1960,steele1977,steele1978,fenichel1969" >}}

## Designing Register Machines {#sec:rm-design}

A register machine makes every hidden cost of execution — every temporary value, every control transfer, and every deferred continuation — completely explicit. Rather than relying on an invisible call stack or an ambient runtime, we specify both the *data paths* (registers, constants, primitive operations, and test predicates) and the *controller* (a finite sequence of labeled instructions that sequence transfers along those paths).

{{< definition note="Register Machine" label="def:rm-machine" >}}
A **register machine**{{< index "register machine" >}} is a six-tuple $M = (R, \Sigma, \mathcal{O}, \mathcal{P}, C, \ell_0)$ consisting of:
1. a finite set of named **registers** $R = \{r_1, \dots, r_k\}$, each holding a single machine value (number, symbol, tagged pointer, or controller label);
2. an unbounded LIFO **stack** $\Sigma$ manipulated solely through `save` (push) and `restore` (pop);
3. a finite set of primitive **operations** $\mathcal{O}$ and boolean **predicates** $\mathcal{P}$ reading from registers or constants;
4. a finite **controller** $C = (I_1, \dots, I_m)$ of labeled instructions (`assign`, `test`, `branch`, `goto`, `save`, `restore`, `perform`) beginning at entry label $\ell_0$.
{{< /definition >}}

### Data Paths and Controllers: Euclid's GCD Machine {#sec:rm-gcd}

The simplest non-trivial register machine computes Euclid's greatest common divisor $\gcd(a, b)$ using three registers (`a`, `b`, `t`), one primitive remainder operation `rem`, and one equality test `=`. Its data paths ({{< xref "fig:sicp-5-1" "full" >}}) wire the remainder unit between `a`, `b`, and temporary register `t`, while its controller ({{< xref "fig:sicp-5-2" "full" >}}) repeatedly tests whether `b = 0` and shifts `(a, b) <- (b, a mod b)`. Because the algorithm is purely **iterative**, its state fits in a fixed set of registers and requires **zero stack operations** regardless of the magnitude of $a$ and $b$.{{< cite "knuth1981,abelson1996" >}}

{{< fig src="images/computer-programs/sicp-fig-5-1.gif" label="fig:sicp-5-1" alt="Data-path diagram for Euclid's GCD register machine showing registers a, b, and t, remainder operation rem, equality test against constant 0, and register transfer buttons." short="SICP Fig. 5.1: Data paths for a GCD register machine" >}}SICP Figure 5.1 (CC BY-SA 4.0, MIT Press). Data paths of the Euclid GCD register machine: registers `a`, `b`, `t`, the primitive `rem` operator, and the zero test `= 0`.{{< /fig >}}

{{< fig src="images/computer-programs/sicp-fig-5-2.gif" label="fig:sicp-5-2" alt="Controller state diagram for the GCD register machine looping from test-b through rem, a<-b, and b<-t until b equals 0." short="SICP Fig. 5.2: Controller for the GCD register machine" >}}SICP Figure 5.2 (CC BY-SA 4.0, MIT Press). Controller flow diagram for the GCD machine: a single finite loop requiring zero stack storage.{{< /fig >}}

### Subroutines and Using a Stack to Implement Recursion {#sec:rm-recursion}

To share a single controller sequence across multiple call sites — a **subroutine** — we dedicate a **continuation register**{{< index "continuation register" >}} `continue` holding the return label, so the subroutine exits with `(goto (reg continue))`.{{< sidenote >}}Guy Steele's classic 1977 paper *LAMBDA: The Ultimate GOTO* showed that procedure calls with explicit continuations are literally register assignments followed by jumps — the unifying insight behind both Scheme's tail-call guarantee and modern continuation-passing compilers.{{< cite "steele1977" >}}{{< /sidenote >}}

A recursive process, however, re-enters the *same* controller before earlier activations have finished. Because a machine possesses only finitely many registers, we save every register whose value will be needed after the recursive subcomputation — specifically `continue` and any live operands such as `n` or intermediate result `val` — onto the LIFO stack $\Sigma$, and restore them in reverse order upon return. Figure {{< xref "fig:sicp-5-11" >}} shows the resulting data paths and controller for recursive factorial $n! = n \cdot (n-1)!$.

{{< fig src="images/computer-programs/sicp-fig-5-11.gif" label="fig:sicp-5-11" alt="Recursive factorial register machine showing registers n, val, and continue connected to a stack via save and restore operations, with subtraction and multiplication units." short="SICP Fig. 5.11: Recursive factorial register machine" >}}SICP Figure 5.11 (CC BY-SA 4.0, MIT Press). A recursive factorial register machine: every recursive descent pushes `continue` and `n` onto the stack and restores them during the multiplicative unwind.{{< /fig >}}

Comparing iterative factorial, recursive factorial, and tree-recursive Fibonacci on dedicated register machines makes the space–time geometry of Chapter 1 completely concrete at the instruction level.

{{< theorem note="Stack Complexity of Special-Purpose Recursive Machines" label="thm:rm-stack-special" >}}
Let $S(n)$ denote the total number of `save` (stack push) instructions and $D(n)$ the maximum stack depth attained during execution of SICP's special-purpose register machines on integer input $n$:
1. **Iterative factorial** ($n \ge 0$):
   $$S_{\text{iter}}(n) = 0, \qquad D_{\text{iter}}(n) = 0. \label{eq:rm-iter-fact}$$
2. **Recursive factorial** (SICP Fig. 5.11, $n \ge 1$): each step $k > 1$ saves `continue` and `n` before recursing on $k - 1$, yielding
   $$S_{\text{fact}}(n) = 2(n - 1), \qquad D_{\text{fact}}(n) = 2(n - 1). \label{eq:rm-rec-fact}$$
3. **Tree-recursive Fibonacci** (SICP Section 5.1.4, $n \ge 1$): each internal node $k \ge 2$ saves `continue` and `n` before computing $\mathrm{Fib}(k-1)$, restores both, then saves `continue` and `val` before computing $\mathrm{Fib}(k-2)$, giving the inhomogeneous recurrence $S_{\text{fib}}(n) = S_{\text{fib}}(n-1) + S_{\text{fib}}(n-2) + 4$ ($S_{\text{fib}}(0) = S_{\text{fib}}(1) = 0$) and depth recurrence $D_{\text{fib}}(n) = 2 + D_{\text{fib}}(n-1)$, with exact closed forms
   $$S_{\text{fib}}(n) = 4\bigl(\mathrm{Fib}(n + 1) - 1\bigr), \qquad D_{\text{fib}}(n) = 2(n - 1) \quad (n \ge 1). \label{eq:rm-rec-fib}$$
{{< /theorem >}}

Notice the striking contrast in {{< eqref "eq:rm-rec-fib" >}}: even though tree-recursive Fibonacci executes exponentially many stack pushes $S_{\text{fib}}(n) = \Theta(\varphi^n)$ (where $\varphi = \frac{1+\sqrt{5}}{2}$), its maximum stack depth $D_{\text{fib}}(n) = 2(n - 1)$ grows only **linearly** with $n$, because the first branch's frames are completely popped before the second branch descends!

## A Register-Machine Simulator {#sec:rm-simulator}

Rather than soldering custom silicon for every algorithm, SICP Section 5.2 builds a **register-machine simulator**{{< index "register-machine simulator" >}} that interprets controller descriptions directly — an operational semantics for machine language. In Scheme, `make-machine` assembles controller instructions into mutable closures updating local register and stack state; in pure functional Wolfram Language, the entire machine state is an immutable tuple $(\mathrm{pc}, \rho, \Sigma, f, p, d, \tau)$, and execution is a single `NestWhile` transition loop.

{{< thm kind="algorithm" note="Pure Functional Register-Machine Transition Step" label="alg:rm-step" >}}
Given an assembled instruction list $C = (I_1, \dots, I_m)$, a label index map $L : \text{Label} \to \{1, \dots, m\}$, and current state $s = (\mathrm{pc}, \rho, \Sigma, f, p, d)$ (program counter, register map $\rho$, stack $\Sigma$, condition flag $f$, total pushes $p$, maximum depth $d$), one transition step $\delta(s)$ dispatches on $I_{\mathrm{pc}}$:
- `label[l]`: advance $\mathrm{pc} \leftarrow \mathrm{pc} + 1$.
- `assign[r, op]`: update $\rho \leftarrow \rho[r \mapsto \mathrm{op}(\rho)]$, $\mathrm{pc} \leftarrow \mathrm{pc} + 1$.
- `test[pred]`: set $f \leftarrow \mathrm{pred}(\rho)$, $\mathrm{pc} \leftarrow \mathrm{pc} + 1$.
- `branch[l]`: set $\mathrm{pc} \leftarrow L(l)$ if $f$ is true, else $\mathrm{pc} + 1$.
- `goto[l]` / `gotoReg[r]`: set $\mathrm{pc} \leftarrow L(l)$ or $\mathrm{pc} \leftarrow L(\rho(r))$.
- `save[r]`: set $\Sigma' \leftarrow \rho(r) :: \Sigma$, $p' \leftarrow p + 1$, $d' \leftarrow \max(d, |\Sigma'|)$, $\mathrm{pc} \leftarrow \mathrm{pc} + 1$.
- `restore[r]`: set $\rho \leftarrow \rho[r \mapsto \mathrm{head}(\Sigma)]$, $\Sigma' \leftarrow \mathrm{tail}(\Sigma)$, $\mathrm{pc} \leftarrow \mathrm{pc} + 1$.

Execution halts as soon as $\mathrm{pc} > m$, returning the final registers $\rho$ together with exact stack instrumentation $(p, d)$.
{{< /thm >}}

This purely functional simulator doubles as a performance profiler: by recording $p$ (total pushes) and $d$ (peak depth) inside the state tuple, every register machine automatically emits exact resource measurements with zero side effects.

## Storage Allocation and Garbage Collection {#sec:rm-gc}

Primitive registers hold fixed-width words, yet Lisp programs construct arbitrary graphs of nested pairs (`cons`, `car`, `cdr`). SICP Section 5.3 bridges this gap in two stages: first representing pointer structures inside flat linear arrays, and then recycling unreachable memory automatically so the machine sustains the illusion of infinite storage.

### Representing List Structure as Memory Vectors {#sec:rm-vectors}

Linear random-access memory is modeled by two parallel vectors `the-cars` and `the-cdrs` indexed by nonnegative integer addresses, together with a **free pointer** `free` marking the next unallocated slot. Every machine value carries a **type tag** — distinguishing numbers (`n`), symbols (`s`), empty lists (`e0`), and pair pointers (`p` followed by a vector index) — so `vector-ref` and `vector-set!` implement `car`, `cdr`, `set-car!`, `set-cdr!`, and `cons` in $O(1)$ time ({{< xref "fig:sicp-5-14" "full" >}}).

{{< fig src="images/computer-programs/sicp-fig-5-14.gif" label="fig:sicp-5-14" alt="Box-and-pointer diagram of a nested list alongside its concrete representation in parallel memory vectors the-cars and the-cdrs using typed pointers." short="SICP Fig. 5.14: Box-and-pointer diagram versus memory-vector representation" >}}SICP Figure 5.14 (CC BY-SA 4.0, MIT Press). Translating a box-and-pointer list structure into parallel `the-cars` and `the-cdrs` vectors with typed pointers `p`, numbers `n`, and empty-list marker `e0`.{{< /fig >}}

### Stop-and-Copy Garbage Collection {#sec:rm-stop-and-copy}

Because `free` advances monotonically on every `cons`, finite memory eventually fills with pairs no longer reachable from the active registers or stack. In 1969, Fenichel and Yochelson{{< cite "fenichel1969" >}} (refined by Cheney's breadth-first two-pointer scan) introduced **stop-and-copy garbage collection**:{{< index "garbage collection" >}} divide memory into two equal halves, **working memory** and **free memory**. When working memory fills, we copy *only* the live graph reachable from the `root` pointer into contiguous addresses at the bottom of free memory, then swap the two halves ({{< xref "fig:sicp-5-15" "full" >}}).

{{< fig src="images/computer-programs/sicp-fig-5-15.gif" label="fig:sicp-5-15" alt="Before and after diagrams of stop-and-copy garbage collection showing root relocation, scan and free pointers, and broken-heart forwarding pointers in old memory." short="SICP Fig. 5.15: Reconfiguration of memory during stop-and-copy garbage collection" >}}SICP Figure 5.15 (CC BY-SA 4.0, MIT Press). Stop-and-copy garbage collection: relocating reachable cells from working memory to contiguous new space while installing **broken-heart** forwarding pointers in old memory to preserve shared structure and cycles.{{< /fig >}}

{{< thm kind="algorithm" note="Stop-and-Copy Garbage Collection (Fenichel–Yochelson / Cheney)" label="alg:rm-gc" >}}
Maintain two indices into new memory — `scan` (the next copied cell whose fields have not yet been updated) and `free` (the next unallocated new-memory slot), both initialized to $0$ — and define the relocation helper $\mathrm{relocate}(v)$:
1. If $v$ is not a pair pointer, return $v$ unchanged.
2. If $v = \mathrm{ptr}(a)$ and $\mathrm{oldCars}[a] = \mathrm{brokenHeart}(a')$, the pair was already moved; return $\mathrm{ptr}(a')$ immediately.
3. Otherwise, copy $(\mathrm{oldCars}[a], \mathrm{oldCdrs}[a])$ into $(\mathrm{newCars}[\mathrm{free}], \mathrm{newCdrs}[\mathrm{free}])$, overwrite $\mathrm{oldCars}[a] \leftarrow \mathrm{brokenHeart}(\mathrm{free})$, record $a' = \mathrm{free}$, increment $\mathrm{free} \leftarrow \mathrm{free} + 1$, and return $\mathrm{ptr}(a')$.

Begin by setting $\mathrm{root}' \leftarrow \mathrm{relocate}(\mathrm{root})$. While $\mathrm{scan} < \mathrm{free}$, replace $\mathrm{newCars}[\mathrm{scan}] \leftarrow \mathrm{relocate}(\mathrm{newCars}[\mathrm{scan}])$ and $\mathrm{newCdrs}[\mathrm{scan}] \leftarrow \mathrm{relocate}(\mathrm{newCdrs}[\mathrm{scan}])$, then increment $\mathrm{scan} \leftarrow \mathrm{scan} + 1$. When $\mathrm{scan} = \mathrm{free}$, all reachable pairs reside contiguously in $[0, \mathrm{free})$, and old memory is discarded wholesale.
{{< /thm >}}

{{< proposition note="Complexity and Structural Invariance of Stop-and-Copy GC" label="prop:rm-gc-complexity" >}}
Let $G = (V, E)$ be the heap graph of allocated pairs and $V_{\text{live}} \subseteq V$ the set of pairs reachable from `root`. Algorithm {{< xref "alg:rm-gc" >}} terminates in $\Theta(|V_{\text{live}}|)$ operations — completely independent of the number $|V \setminus V_{\text{live}}|$ of dead garbage pairs — uses $O(1)$ auxiliary stack space (Cheney's `scan`–`free` interval serves as an implicit breadth-first queue), compacts all live pairs contiguously, and induces a graph isomorphism on $G[V_{\text{live}}]$ preserving both DAG sharing and arbitrary reference cycles.
{{< /proposition >}}

## The Explicit-Control Evaluator {#sec:rm-eceval}

With registers, a stack, and list-structured vector memory in hand, SICP Section 5.4 translates the metacircular evaluator of Chapter 4 directly into a register machine — the **explicit-control evaluator**{{< index "explicit-control evaluator" >}} (`eceval`). Its entire execution state resides in just **seven registers**:

- `exp`: the expression currently being evaluated;
- `env`: the lexical environment frame chain in which `exp` is evaluated;
- `val`: the value returned by the most recent subevaluation;
- `continue`: the return label for the current evaluation or application;
- `proc`: the operator procedure being applied;
- `argl`: the list of evaluated operand arguments;
- `unev`: the list of unevaluated operands or sequence expressions still pending.

Every syntactic form in `eval-dispatch` mirrors a clause of Chapter 4's `eval`, saving only the registers that survive across recursive subevaluations (`env`, `unev`, `argl`, `proc`, `continue`) and restoring them in exact LIFO symmetry.

### Tail Recursion and Constant-Space Iteration {#sec:rm-tail-recursion}

The central architectural lesson of `eceval` appears in `ev-sequence`, which evaluates a sequence of expressions $(e_1, e_2, \dots, e_k)$ in a procedure body. For every non-final expression $e_i$ ($i < k$), the machine *must* save `unev` and `env` before jumping to `eval-dispatch`, because later expressions still need them. For the **final expression** $e_k$ (`ev-sequence-last-exp`), however, nothing remains to be done after $e_k$ produces its value! The controller therefore executes:

```text
ev-sequence-last-exp
  (restore continue)
  (goto (label eval-dispatch))
```

By restoring `continue` *before* jumping directly to `eval-dispatch` — without pushing a single register — a procedure whose last action is a call to itself (or to another procedure) reuses the current stack frame instead of allocating a new one.{{< cite "steele1977,abelson1996" >}} Consequently, **iterative algorithms written using recursive procedure-call syntax execute in strictly $\Theta(1)$ stack space**. Removing that single optimization (saving `continue` around the last expression, as in SICP Exercise 5.28) immediately degrades every iterative loop into $\Theta(n)$ stack growth!

### Exact Stack Recurrences of `eceval` {#sec:rm-eceval-math}

Instrumenting `eceval`'s stack reveals exact linear and Fibonacci recurrences for push counts and peak depth across SICP Section 5.4.4 (Exercises 5.26–5.29), illustrating precisely how interpretation overhead scales relative to special-purpose machines.

{{< theorem note="Exact Stack Recurrences of the Explicit-Control Evaluator" label="thm:rm-eceval-recurrences" >}}
Under SICP's tail-recursive explicit-control evaluator `eceval`, evaluating factorial and Fibonacci on integer $n$ obeys the exact stack push counts $S(n)$ and maximum stack depths $D(n)$:
1. **Iterative factorial** ($n \ge 1$, Exercise 5.26):
   $$S_{\text{iter}}^{\text{ev}}(n) = 35n + 29, \qquad D_{\text{iter}}^{\text{ev}}(n) = 10 \quad (\text{constant!}). \label{eq:eceval-iter}$$
2. **Recursive factorial** ($n \ge 1$, Exercise 5.27):
   $$S_{\text{fact}}^{\text{ev}}(n) = 32n - 16, \qquad D_{\text{fact}}^{\text{ev}}(n) = 5n + 3. \label{eq:eceval-fact}$$
3. **Tree-recursive Fibonacci** ($n \ge 2$, Exercise 5.29): each recursive call incurs $40$ extra evaluator pushes beyond its two subcalls ($S(n) = S(n-1) + S(n-2) + 40$ with $S(0) = S(1) = 16$), solving uniquely to
   $$S_{\text{fib}}^{\text{ev}}(n) = 56\,\mathrm{Fib}(n + 1) - 40, \qquad D_{\text{fib}}^{\text{ev}}(n) = 5n + 3. \label{eq:eceval-fib}$$
{{< /theorem >}}

{{< fig src="images/computer-programs/ch5-stack-scaling.svg" label="fig:wl-ch5-stack-scaling" alt="Wolfram vector graphic comparing register-machine stack pushes and maximum stack depth for iterative factorial, recursive factorial, and tree-recursive Fibonacci, alongside compiled versus interpreted speedup ratios." short="Wolfram check: Register-machine stack scaling and compiled-vs-interpreted speedups" >}}Wolfram kernel analysis of Chapter 5's stack complexity laws: exact push counts and maximum depths across iterative factorial ($\Theta(1)$ depth), linear-recursive factorial ($\Theta(n)$), and tree-recursive Fibonacci ($\Theta(\varphi^n)$ pushes with $\Theta(n)$ depth), together with the compiler speedup over `eceval`.{{< /fig >}}

## Compilation {#sec:rm-compiler}

Why does `eceval` perform $32n - 16$ stack pushes for recursive factorial when a special-purpose machine needs only $2n - 2$ — a **16-fold** gap? Because an interpreter repeatedly inspects syntax trees at runtime, saves registers conservatively without knowing what subexpressions will actually overwrite, and searches environments dynamically by variable name.

SICP Section 5.5 shows how a **compiler**{{< index "compiler" >}} closes most of that gap by shifting syntactic analysis, register-liveness analysis, and lexical-environment addressing from *run time* to *compile time*. Whereas an interpreter raises the machine to the level of the source language, a compiler lowers the source language into the native instruction set of the register machine — using the very same register conventions (`env`, `proc`, `argl`, `val`, `continue`) so compiled code and interpreted code interoperate seamlessly!

### Target, Linkage, and Instruction-Sequence Algebra {#sec:rm-inst-seq}

The compiler entry point `compile[exp, target, linkage]` takes three arguments: the source expression `exp`, the destination register `target` that must receive its value, and a `linkage` descriptor specifying where control goes next (`next` to fall through, `return` to execute `(goto (reg continue))`, or an explicit jump `label`).

Rather than emitting flat lists of instructions blindly, every code generator returns an **instruction sequence** annotated with its static register footprint — turning register preservation into a clean, composable algebra.

{{< definition note="Instruction-Sequence Monoid and Register Preservation" label="def:rm-inst-seq" >}}
An **instruction sequence**{{< index "instruction sequence" >}} is a triple $s = (N, M, I)$ where $N \subseteq R$ is the set of registers **needed** (read before being assigned) by $s$, $M \subseteq R$ is the set of registers **modified** by $s$, and $I$ is its list of machine instructions. Sequential composition $s_1 \cdot s_2$ (`append-instruction-sequences`) is defined by
$$N(s_1 \cdot s_2) = N(s_1) \cup \bigl(N(s_2) \setminus M(s_1)\bigr), \qquad M(s_1 \cdot s_2) = M(s_1) \cup M(s_2), \qquad I(s_1 \cdot s_2) = I(s_1) \mathbin{\Vert} I(s_2). \label{eq:comp-append}$$
For a set of candidate registers $P \subseteq R$, the **preserving combinator**{{< index "preserving combinator" >}} $\mathrm{preserving}(P, s_1, s_2)$ wraps $s_1$ in `(save r)` / `(restore r)` *if and only if*
$$r \in P \cap M(s_1) \cap N(s_2), \label{eq:comp-preserve}$$
updating $N'(s_1) = N(s_1) \cup \{r\}$ and $M'(s_1) = M(s_1) \setminus \{r\}$ before composing with $s_2$. For parallel branches of an `if` expression (`parallel-instruction-sequences`), $N(s_1 \parallel s_2) = N(s_1) \cup N(s_2)$ and $M(s_1 \parallel s_2) = M(s_1) \cup M(s_2)$.
{{< /definition >}}

Equation {{< eqref "eq:comp-preserve" >}} is the heart of the SICP compiler's elegance: whenever a subexpression does *not* modify a register (e.g., evaluating a constant `1` or variable `n` leaves `env` and `proc` untouched), or whenever the subsequent code no longer needs it, `preserving` statically **elides** the `save`/`restore` pair with zero runtime cost — and naturally preserves tail recursion whenever the linkage is `return` and `continue` need not be saved!

### Lexical Addressing and Open-Coding Primitives {#sec:rm-lexical}

Two further compile-time analyses eliminate the remaining overhead of `eceval`:

1. **Lexical addressing**{{< index "lexical addressing" >}} (SICP Section 5.5.6): Because Scheme is lexically scoped, the chain of enclosing `lambda` parameter lists — the **compile-time environment** `ct-env` — is known statically at compile time. Every lexically bound variable resolves to a fixed coordinate pair `(frame, displacement)` counting enclosing frames outward ($0, 1, 2, \dots$) and parameter offsets within that frame ($0, 1, 2, \dots$). Runtime `lookup-variable-value` symbol scanning is replaced by direct indexed lookup `lexical-address-lookup`, reducing dynamic symbol comparisons to zero.
2. **Open-coding primitives**{{< index "open-coding primitives" >}} (SICP Exercise 5.38): Calls to known primitive arithmetic operators (`+`, `-`, `*`, `=`) need not build an argument list `argl` or dispatch through `proc`; compiling them directly into inline register assignments `arg1`, `arg2`, and `(op +)` eliminates argument-list consing and intermediate saves entirely.

### Interpreted versus Compiled versus Special-Purpose Performance {#sec:rm-benchmarks}

Collecting the exact stack formulas from SICP Section 5.5.7 and Exercise 5.45 reveals the full performance hierarchy spanning interpretation, general compilation, open-coded compilation, and hand-crafted special-purpose hardware:

| Computation | Execution Strategy | Total Stack Pushes $S(n)$ | Max Stack Depth $D(n)$ | Asymptotic Push Ratio vs. Special |
| :--- | :--- | :--- | :--- | :--- |
| **Recursive `factorial`** | Interpreted (`eceval`) | $32n - 16$ | $5n + 3$ | $16\times$ |
| **Recursive `factorial`** | Compiled (standard) | $6n + 1$ | $3n - 1$ | $3\times$ |
| **Recursive `factorial`** | Compiled (open-coded) | $2n$ | $2n - 2$ | $1\times$ |
| **Recursive `factorial`** | Special-purpose (Fig. 5.11) | $2n - 2$ | $2n - 2$ | $1\times$ |
| **Tree-recursive `fib`** | Interpreted (`eceval`) | $56\,\mathrm{Fib}(n+1) - 40$ | $5n + 3$ | $14\times$ |
| **Tree-recursive `fib`** | Compiled (standard) | $10\,\mathrm{Fib}(n+1) - 3$ | $3n - 1$ | $2.5\times$ |
| **Tree-recursive `fib`** | Special-purpose (Sec. 5.1.4) | $4\,\mathrm{Fib}(n+1) - 4$ | $2n - 2$ | $1\times$ |

Standard compilation alone slashes stack pushes by a factor of $16/3 \approx 5.33\times$ on `factorial` and $28/5 = 5.6\times$ on `fib`, while open-coding primitives drives compiled factorial asymptotically down to the exact $2n$ stack-push floor of a dedicated hardware machine!

## In Wolfram Language {#sec:rm-wl}

We now build and verify every architecture of SICP Chapter 5 as pure, stateless one-line Wolfram Language expressions — from a full instrumented register-machine simulator and stop-and-copy garbage collector to exact `RSolve` recurrence proofs, tail-recursion verification, instruction-sequence combinators, open-coded compilation, lexical addressing, and asymptotic speedup limits.

{{< marginnote >}}Section 5.2 (Pure Register-Machine Simulator `runRM`): A stateless transition engine executing `label`, `assign`, `test`, `branch`, `goto`, `gotoReg`, `save`, `restore`, and `record`, returning `{pc, regs, stack, flag, pushes, maxDepth, trace}` with zero global mutation.{{< /marginnote >}}

```js
const runRM = await show`Function[{prog, init}, Module[{lbls = Association @@ Cases[MapIndexed[{#1, First[#2]} &, prog], {label[l_], i_} :> (l -> i)], m = Length[prog]}, NestWhile[Function[{s}, Module[{pc = s[[1]], r = s[[2]], sk = s[[3]], fl = s[[4]], pu = s[[5]], md = s[[6]], tr = s[[7]], ins}, ins = prog[[pc]]; Switch[Head[ins], label, {pc + 1, r, sk, fl, pu, md, tr}, assign, {pc + 1, Append[r, ins[[1]] -> ins[[2]][r]], sk, fl, pu, md, tr}, test, {pc + 1, r, sk, TrueQ[ins[[1]][r]], pu, md, tr}, branch, {If[fl, lbls[ins[[1]]], pc + 1], r, sk, fl, pu, md, tr}, goto, {lbls[ins[[1]]], r, sk, fl, pu, md, tr}, gotoReg, {lbls[r[ins[[1]]]], r, sk, fl, pu, md, tr}, save, With[{ns = Prepend[sk, r[ins[[1]]]]}, {pc + 1, r, ns, fl, pu + 1, Max[md, Length[ns]], tr}], restore, {pc + 1, Append[r, ins[[1]] -> First[sk]], Rest[sk], fl, pu, md, tr}, record, {pc + 1, r, sk, fl, pu, md, Append[tr, ins[[1]][r]]}]]], {1, init, {}, False, 0, 0, {}}, #[[1]] <= m &]]]`;
```

$$
\begin{aligned}
\mathrm{runRM} = {} & \{\text{prog},\text{init}\}\mapsto \text{Module}[\{\text{lbls}=\text{Association}\text{@@}\text{Cases}[\text{MapIndexed}[\{\text{$\#$1},\text{First}[\text{$\#$2}]\}\&,\text{prog}],
\\ &\qquad \{\text{label}(\text{l$\_$}),\text{i$\_$}\}:\to l\to i],m=\text{Length}[\text{prog}]\},\text{NestWhile}[\{s\}\mapsto \text{Module}[\{\text{pc}=s[[1]],
\\ &\qquad r=s[[2]],\text{sk}=s[[3]],\text{fl}=s[[4]],\text{pu}=s[[5]],\text{md}=s[[6]],\text{tr}=s[[7]],\text{ins}\},\text{ins}=\text{prog}[[\text{pc}]];
\\ &\qquad \text{Switch}[\text{Head}[\text{ins}],\text{label},\{\text{pc}+1,r,\text{sk},\text{fl},\text{pu},\text{md},\text{tr}\},
\\ &\qquad \text{assign},\{\text{pc}+1,\text{Append}[r,\text{ins}[[1]]\to \text{ins}[[2]][r]],\text{sk},\text{fl},\text{pu},\text{md},\text{tr}\},
\\ &\qquad \text{test},\{\text{pc}+1,r,\text{sk},\text{TrueQ}[\text{ins}[[1]][r]],\text{pu},\text{md},\text{tr}\},
\\ &\qquad \text{branch},\{\text{If}[\text{fl},\text{lbls}(\text{ins}[[1]]),\text{pc}+1],r,\text{sk},\text{fl},\text{pu},\text{md},\text{tr}\},
\\ &\qquad \text{goto},\{\text{lbls}(\text{ins}[[1]]),r,\text{sk},\text{fl},\text{pu},\text{md},\text{tr}\},
\\ &\qquad \text{gotoReg},\{\text{lbls}(r(\text{ins}[[1]])),r,\text{sk},\text{fl},\text{pu},\text{md},\text{tr}\},
\\ &\qquad \text{save},\text{With}[\{\text{ns}=\text{Prepend}[\text{sk},r(\text{ins}[[1]])]\},\{\text{pc}+1,r,\text{ns},\text{fl},\text{pu}+1,\max (\text{md},\text{Length}[\text{ns}]),\text{tr}\}],
\\ &\qquad \text{restore},\{\text{pc}+1,\text{Append}[r,\text{ins}[[1]]\to \text{First}[\text{sk}]],\text{Rest}[\text{sk}],\text{fl},\text{pu},\text{md},\text{tr}\},
\\ &\qquad \text{record},\{\text{pc}+1,r,\text{sk},\text{fl},\text{pu},\text{md},\text{Append}[\text{tr},\text{ins}[[1]][r]]\}]],
\\ &\qquad \{1,\text{init},\{\},\text{False},0,0,\{\}\},\text{$\#$1}[[1]]\leq m\&]]
\end{aligned}
$$

{{< marginnote >}}Section 5.1.1 (Euclid's GCD Machine, Figs. 5.1–5.2): Running `${runRM}` on `(a = 206, b = 40)` yields $\gcd(206, 40) = 2$ with `0` stack pushes and reproduces the exact Euclidean remainder trace `(206, 40) -> (40, 6) -> (6, 4) -> (4, 2) -> (2, 0)`!{{< /marginnote >}}

```js
await show`With[{res = ${runRM}[{label[testB], record[{#[a], #[b]} &], test[#[b] == 0 &], branch[gcdDone], assign[t, Mod[#[a], #[b]] &], assign[a, #[b] &], assign[b, #[t] &], goto[testB], label[gcdDone]}, <|a -> 206, b -> 40, t -> 0|>]}, {res[[2]][a], res[[5]], res[[6]], res[[7]]}]`;
```

$$
\bigl\{\gcd(206, 40),\; S,\; D,\; \text{trace}(a, b)\bigr\} = \left\{2,0,0,\left(
\begin{array}{cc}
 206 & 40 \\
 40 & 6 \\
 6 & 4 \\
 4 & 2 \\
 2 & 0 \\
\end{array}
\right)\right\}
$$

{{< marginnote >}}Section 5.1.4 (Iterative Factorial Register Machine): Executing iterative factorial across $n = 1, \dots, 6$ returns `{n, n!, pushes, maxDepth}`, confirming {{< eqref "eq:rm-iter-fact" >}} with `0` pushes and `0` stack depth for all $n$!{{< /marginnote >}}

```js
await show`With[{prog = {label[iterLoop], test[#[c] > #[n] &], branch[iterDone], assign[p, #[p] #[c] &], assign[c, #[c] + 1 &], goto[iterLoop], label[iterDone]}}, Table[With[{res = ${runRM}[prog, <|n -> k, p -> 1, c -> 1|>]}, {k, res[[2]][p], res[[5]], res[[6]]}], {k, 1, 6}]]`;
```

$$
\bigl[n,\; n!,\; S_{\text{iter}}(n),\; D_{\text{iter}}(n)\bigr]_{n=1}^{6} = \left(
\begin{array}{cccc}
 1 & 1 & 0 & 0 \\
 2 & 2 & 0 & 0 \\
 3 & 6 & 0 & 0 \\
 4 & 24 & 0 & 0 \\
 5 & 120 & 0 & 0 \\
 6 & 720 & 0 & 0 \\
\end{array}
\right)
$$

{{< marginnote >}}Section 5.1.4 (Recursive Factorial Register Machine, Fig. 5.11): Executing the stack-based recursive factorial machine for $n = 1, \dots, 6$ confirms {{< eqref "eq:rm-rec-fact" >}} — exact `pushes = 2(n - 1)` and `maxDepth = 2(n - 1)`!{{< /marginnote >}}

```js
await show`With[{prog = {assign[continue, factDone &], label[factLoop], test[#[n] == 1 &], branch[baseCase], save[continue], save[n], assign[n, #[n] - 1 &], assign[continue, afterFact &], goto[factLoop], label[afterFact], restore[n], restore[continue], assign[val, #[n] #[val] &], gotoReg[continue], label[baseCase], assign[val, 1 &], gotoReg[continue], label[factDone]}}, Table[With[{res = ${runRM}[prog, <|n -> k, val -> 0, continue -> factDone|>]}, {k, res[[2]][val], res[[5]], res[[6]]}], {k, 1, 6}]]`;
```

$$
\bigl[n,\; n!,\; S_{\text{fact}}(n),\; D_{\text{fact}}(n)\bigr]_{n=1}^{6} = \left(
\begin{array}{cccc}
 1 & 1 & 0 & 0 \\
 2 & 2 & 2 & 2 \\
 3 & 6 & 4 & 4 \\
 4 & 24 & 6 & 6 \\
 5 & 120 & 8 & 8 \\
 6 & 720 & 10 & 10 \\
\end{array}
\right)
$$

{{< marginnote >}}Section 5.1.4 (Tree-Recursive Fibonacci Register Machine): Executing SICP's double-recursive `fib-machine` across $n = 0, \dots, 7$ confirms {{< eqref "eq:rm-rec-fib" >}} — exponential pushes $4(\mathrm{Fib}(n+1)-1) \in \{0,0,4,8,16,28,48,80\}$ alongside linear depth $2(n-1)$!{{< /marginnote >}}

```js
await show`With[{prog = {assign[continue, fibDone &], label[fibLoop], test[#[n] < 2 &], branch[immAns], save[continue], assign[continue, afterN1 &], save[n], assign[n, #[n] - 1 &], goto[fibLoop], label[afterN1], restore[n], restore[continue], assign[n, #[n] - 2 &], save[continue], assign[continue, afterN2 &], save[val], goto[fibLoop], label[afterN2], assign[n, #[val] &], restore[val], restore[continue], assign[val, #[val] + #[n] &], gotoReg[continue], label[immAns], assign[val, #[n] &], gotoReg[continue], label[fibDone]}}, Table[With[{res = ${runRM}[prog, <|n -> k, val -> 0, continue -> fibDone|>]}, {k, res[[2]][val], res[[5]], res[[6]]}], {k, 0, 7}]]`;
```

$$
\bigl[n,\; \mathrm{Fib}(n),\; S_{\text{fib}}(n),\; D_{\text{fib}}(n)\bigr]_{n=0}^{7} = \left(
\begin{array}{cccc}
 0 & 0 & 0 & 0 \\
 1 & 1 & 0 & 0 \\
 2 & 1 & 4 & 2 \\
 3 & 2 & 8 & 4 \\
 4 & 3 & 16 & 6 \\
 5 & 5 & 28 & 8 \\
 6 & 8 & 48 & 10 \\
 7 & 13 & 80 & 12 \\
\end{array}
\right)
$$

{{< marginnote >}}Section 5.1.4 (Symbolic `RSolve` of Special-Purpose Fibonacci Push Recurrence): Solving $S(n) = S(n-1) + S(n-2) + 4$ with $S(0) = S(1) = 0$ via `RSolve` and verifying identity with $4(\mathrm{Fib}(n+1) - 1)$!{{< /marginnote >}}

```js
await show`With[{sol = s[n] /. First[RSolve[{s[n] == s[n - 1] + s[n - 2] + 4, s[0] == 0, s[1] == 0}, s[n], n]]}, {FullSimplify[sol], FullSimplify[sol - 4 (Fibonacci[n + 1] - 1)], Table[4 (Fibonacci[k + 1] - 1), {k, 0, 7}]}]`;
```

$$
\bigl\{S_{\text{fib}}(n),\; S_{\text{fib}}(n) - 4(\mathrm{Fib}(n+1)-1),\; (S_{\text{fib}}(k))_{k=0}^{7}\bigr\} = \left\{2 \left(-2+F_n+L_n\right),0,\{0,0,4,8,16,28,48,80\}\right\}
$$

{{< marginnote >}}Section 5.3.1 (Vector-Memory Pair Allocator, Fig. 5.14): Allocating a 5-cell heap containing two unreachable garbage cells (indices `0`, `2`) and a live shared DAG `(let ((x (cons 10 20))) (cons x (cons x '())))` rooted at `ptr[4]`, then dereferencing `car(car(root))` and `cdr(car(root))` directly from `the-cars` and `the-cdrs`!{{< /marginnote >}}

```js
await show`With[{consV = Function[{a, d, mem}, {ptr[mem[[3]]], {Append[mem[[1]], a], Append[mem[[2]], d], mem[[3]] + 1}}]}, Module[{m = {{}, {}, 0}, g0, x, g2, tail, root}, {g0, m} = consV[99, 88, m]; {x, m} = consV[10, 20, m]; {g2, m} = consV[77, g0, m]; {tail, m} = consV[x, nil, m]; {root, m} = consV[x, tail, m]; {m[[1]], m[[2]], root, m[[1]][[m[[1]][[root[[1]] + 1]][[1]] + 1]], m[[2]][[m[[1]][[root[[1]] + 1]][[1]] + 1]]}]]`;
```

$$
\begin{aligned}
\bigl\{\text{cars},\; \text{cdrs},\; \text{root},\; \mathrm{caar}(\text{root}),\; \mathrm{cdar}(\text{root})\bigr\} = {} & \{\{99,10,77,\text{ptr}(1),\text{ptr}(1)\},
\\ &\qquad \{88,20,\text{ptr}(0),\text{nil},\text{ptr}(3)\},\text{ptr}(4),10,20\}
\end{aligned}
$$

{{< marginnote >}}Section 5.3.2 (**Fenichel–Yochelson / Cheney Stop-and-Copy Garbage Collector**, Fig. 5.15): Running pure stop-and-copy GC on the fragmented 5-cell heap above compacts the 3 live cells into addresses `0, 1, 2`, installs `brokenHeart` forwarding pointers to preserve the shared pair `ptr[1]` without duplication, and reclaims both dead cells!{{< /marginnote >}}

```js
await show`With[{gc = Function[{oC, oD, rt}, Module[{reloc, st}, reloc = Function[{v, oc, od, nc, nd, fr}, If[MatchQ[v, ptr[_]], With[{a = v[[1]] + 1}, If[MatchQ[oc[[a]], brokenHeart[_]], {ptr[oc[[a, 1]]], oc, od, nc, nd, fr}, {ptr[fr], ReplacePart[oc, a -> brokenHeart[fr]], od, Append[nc, oc[[a]]], Append[nd, od[[a]]], fr + 1}]], {v, oc, od, nc, nd, fr}]]; st = reloc[rt, oC, oD, {}, {}, 0]; st = FixedPoint[Function[{s}, Module[{r = s[[1]], oc = s[[2]], od = s[[3]], nc = s[[4]], nd = s[[5]], fr = s[[6]], sc = s[[7]], v1, v2}, If[sc >= fr, s, {v1, oc, od, nc, nd, fr} = reloc[nc[[sc + 1]], oc, od, nc, nd, fr]; nc = ReplacePart[nc, sc + 1 -> v1]; {v2, oc, od, nc, nd, fr} = reloc[nd[[sc + 1]], oc, od, nc, nd, fr]; nd = ReplacePart[nd, sc + 1 -> v2]; {r, oc, od, nc, nd, fr, sc + 1}]]], Append[st, 0]]; {st[[1]], st[[4]], st[[5]], st[[6]], st[[2]]}]]}, gc[{99, 10, 77, ptr[1], ptr[1]}, {88, 20, ptr[0], nil, ptr[3]}, ptr[4]]]`;
```

$$
\begin{aligned}
\bigl\{\text{root}',\; \text{newCars},\; \text{newCdrs},\; \text{free},\; \text{oldCars}'\bigr\} = {} & \{\text{ptr}(0),\{\text{ptr}(1),10,\text{ptr}(1)\},\{\text{ptr}(2),20,\text{nil}\},3,
\\ &\qquad \{99,\text{brokenHeart}(1),77,\text{brokenHeart}(2),\text{brokenHeart}(0)\}\}
\end{aligned}
$$

{{< marginnote >}}Section 5.3.2 (Garbage Collecting a Cyclic Graph): Applying stop-and-copy GC to a 3-cell heap containing a self-referential circular pair `(set-cdr! p p)` at `ptr[1]` flanked by garbage cells `0` and `2` proves termination in 1 relocation, collapsing memory to the single live cycle `{42} / {ptr[0]}`!{{< /marginnote >}}

```js
await show`With[{gc = Function[{oC, oD, rt}, Module[{reloc, st}, reloc = Function[{v, oc, od, nc, nd, fr}, If[MatchQ[v, ptr[_]], With[{a = v[[1]] + 1}, If[MatchQ[oc[[a]], brokenHeart[_]], {ptr[oc[[a, 1]]], oc, od, nc, nd, fr}, {ptr[fr], ReplacePart[oc, a -> brokenHeart[fr]], od, Append[nc, oc[[a]]], Append[nd, od[[a]]], fr + 1}]], {v, oc, od, nc, nd, fr}]]; st = reloc[rt, oC, oD, {}, {}, 0]; st = FixedPoint[Function[{s}, Module[{r = s[[1]], oc = s[[2]], od = s[[3]], nc = s[[4]], nd = s[[5]], fr = s[[6]], sc = s[[7]], v1, v2}, If[sc >= fr, s, {v1, oc, od, nc, nd, fr} = reloc[nc[[sc + 1]], oc, od, nc, nd, fr]; nc = ReplacePart[nc, sc + 1 -> v1]; {v2, oc, od, nc, nd, fr} = reloc[nd[[sc + 1]], oc, od, nc, nd, fr]; nd = ReplacePart[nd, sc + 1 -> v2]; {r, oc, od, nc, nd, fr, sc + 1}]]], Append[st, 0]]; {st[[1]], st[[4]], st[[5]], st[[6]]}]]}, gc[{99, 42, 88}, {ptr[0], ptr[1], ptr[2]}, ptr[1]]]`;
```

$$
\bigl\{\text{root}',\; \text{newCars},\; \text{newCdrs},\; \text{free}\bigr\}_{\text{cycle}} = \{\text{ptr}(0),\{42\},\{\text{ptr}(0)\},1\}
$$

{{< marginnote >}}Section 5.4.4 (Symbolic `RSolve` of `eceval` Recurrences, Theorem {{< xref "thm:rm-eceval-recurrences" >}}): Solving $S(n) = S(n-1) + S(n-2) + 40$ ($S(0) = S(1) = 16$) symbolically yields SICP Exercise 5.29's exact law $56\,\mathrm{Fib}(n+1) - 40$, tabulated alongside `eceval` iterative factorial ($35n + 29$, depth $10$) and recursive factorial ($32n - 16$, depth $5n + 3$) for $n = 1, \dots, 5$!{{< /marginnote >}}

```js
await show`With[{sol = s[n] /. First[RSolve[{s[n] == s[n - 1] + s[n - 2] + 40, s[0] == 16, s[1] == 16}, s[n], n]]}, {FullSimplify[sol - (56 Fibonacci[n + 1] - 40)], Table[{k, {35 k + 29, 10}, {32 k - 16, 5 k + 3}, {56 Fibonacci[k + 1] - 40, 5 k + 3}}, {k, 1, 5}]}]`;
```

$$
\begin{aligned}
\bigl\{\text{residual},\; \text{eceval}(n)\bigr\} = {} & \{0,\left\{\{1,\{64,10\},\{16,8\},\{16,8\}\},\{2,\{99,10\},\{48,13\},\{72,13\}\},\right.
\\ &\qquad \left.\{3,\{134,10\},\{80,18\},\{128,18\}\},\{4,\{169,10\},\{112,23\},\{240,23\}\},\right.
\\ &\qquad \left.\{5,\{204,10\},\{144,28\},\{408,28\}\}\right\}\}
\end{aligned}
$$

{{< marginnote >}}Section 5.4.2 (Tail Recursion vs. Non-Tail-Recursive Evaluation): Running `sum-iter(n, acc)` = $\sum_{j=1}^n j$ through `${runRM}` with tail-call jumps (top) versus saving `continue` before tail returns (bottom, Exercise 5.28) contrasts constant stack depth `0` against linear stack growth `n` for $n = 1, \dots, 6$!{{< /marginnote >}}

```js
await show`With[{tailP = {assign[continue, done &], label[loop], test[#[n] == 0 &], branch[base], assign[acc, #[acc] + #[n] &], assign[n, #[n] - 1 &], goto[loop], label[base], assign[val, #[acc] &], gotoReg[continue], label[done]}, nonTailP = {assign[continue, done &], label[loop], test[#[n] == 0 &], branch[base], save[continue], assign[continue, afterCall &], assign[acc, #[acc] + #[n] &], assign[n, #[n] - 1 &], goto[loop], label[afterCall], restore[continue], gotoReg[continue], label[base], assign[val, #[acc] &], gotoReg[continue], label[done]}}, Table[With[{rT = ${runRM}[tailP, <|n -> k, acc -> 0, val -> 0, continue -> done|>], rN = ${runRM}[nonTailP, <|n -> k, acc -> 0, val -> 0, continue -> done|>]}, {k, rT[[2]][val], rT[[6]], rN[[6]]}], {k, 1, 6}]]`;
```

$$
\bigl[n,\; \textstyle\sum_{j=1}^{n} j,\; D_{\text{tail}}(n),\; D_{\text{non-tail}}(n)\bigr]_{n=1}^{6} = \left(
\begin{array}{cccc}
 1 & 1 & 0 & 1 \\
 2 & 3 & 0 & 2 \\
 3 & 6 & 0 & 3 \\
 4 & 10 & 0 & 4 \\
 5 & 15 & 0 & 5 \\
 6 & 21 & 0 & 6 \\
\end{array}
\right)
$$

{{< marginnote >}}Section 5.5.4 (Instruction-Sequence Combinators `appendSeq` & `preserving`): Pure implementation of Definition {{< xref "def:rm-inst-seq" >}} returning `{appendSeq, preserving}` as stateless Wolfram `Function`s over `seq[needs, modifies, stmts]`.{{< /marginnote >}}

```js
const instSeq = await show`{Function[{s1, s2}, seq[Union[s1[[1]], Complement[s2[[1]], s1[[2]]]], Union[s1[[2]], s2[[2]]], Join[s1[[3]], s2[[3]]]]], Function[{regs, s1, s2}, With[{ap = Function[{a, b}, seq[Union[a[[1]], Complement[b[[1]], a[[2]]]], Union[a[[2]], b[[2]]], Join[a[[3]], b[[3]]]]]}, Fold[Function[{sq, r}, If[MemberQ[sq[[2]], r] && MemberQ[s2[[1]], r], seq[Union[{r}, sq[[1]]], Complement[sq[[2]], {r}], Join[{save[r]}, sq[[3]], {restore[r]}]], sq]], s1, Reverse[regs]] // (ap[#, s2] &)]]}`;
```

$$
\begin{aligned}
\bigl\{\mathrm{appendSeq},\; \mathrm{preserving}\bigr\} = {} & \{\{\text{s1},\text{s2}\}\mapsto \text{seq}(\text{s1}[[1]]\cup \text{Complement}[\text{s2}[[1]],\text{s1}[[2]]],
\\ &\qquad \text{s1}[[2]]\cup \text{s2}[[2]],\text{Join}[\text{s1}[[3]],\text{s2}[[3]]]),
\\ &\qquad \{\text{regs},\text{s1},\text{s2}\}\mapsto \text{With}[\{\text{ap}=\{a,b\}\mapsto \text{seq}(a[[1]]\cup \text{Complement}[b[[1]],a[[2]]],
\\ &\qquad a[[2]]\cup b[[2]],\text{Join}[a[[3]],b[[3]]])\},(\text{ap}(\text{$\#$1},\text{s2})\&)(\text{Fold}[\{\text{sq},r\}\mapsto \text{If}[\text{MemberQ}[\text{sq}[[2]],r]
\\ &\qquad \land \text{MemberQ}[\text{s2}[[1]],r],\text{seq}(\{r\}\cup \text{sq}[[1]],\text{Complement}[\text{sq}[[2]],\{r\}],
\\ &\qquad \text{Join}[\{\text{save}(r)\},\text{sq}[[3]],\{\text{restore}(r)\}]),\text{sq}],\text{s1},\text{Reverse}[\text{regs}]])]\}
\end{aligned}
$$

{{< marginnote >}}Section 5.5.4 (Static Register-Save Elision Test): Calling `preserving[{env}, s1, s2]` via `${instSeq}` wraps `s1` with `save[env]`/`restore[env]` when `s1` modifies `env` (first result), and statically elides both stack instructions when `s1` leaves `env` untouched (second result)!{{< /marginnote >}}

```js
await show`With[{pres = ${instSeq}[[2]]}, {pres[{env}, seq[{env}, {env, val}, {assign[env, extend]}], seq[{env, val}, {val}, {assign[val, lookup]}]], pres[{env}, seq[{}, {val}, {assign[val, 1]}], seq[{env, val}, {val}, {assign[val, lookup]}]]}]`;
```

$$
\begin{aligned}
\bigl\{\text{save emitted},\; \text{save elided}\bigr\} = {} & \{\text{seq}(\{\text{env}\},\{\text{val}\},\{\text{save}(\text{env}),\text{assign}(\text{env},\text{extend}),
\\ &\qquad \text{restore}(\text{env}),\text{assign}(\text{val},\text{lookup})\}),
\\ &\qquad \text{seq}(\{\text{env}\},\{\text{val}\},\{\text{assign}(\text{val},1),\text{assign}(\text{val},\text{lookup})\})\}
\end{aligned}
$$

{{< marginnote >}}Section 5.5.1–5.5.4 (Pure Scheme-to-Register-Machine Compiler): Compiling the body of recursive factorial `if[call[eq, {var[n], const[1]}], const[1], call[mul, {var[n], call[fact, {call[sub, {var[n], const[1]}]}]}]]` into target `val` with linkage `return` via `preserving`, reporting `{needs, modifies, totalInsts, saveCount}`!{{< /marginnote >}}

```js
await show`With[{ap = ${instSeq}[[1]], pres = ${instSeq}[[2]]}, Module[{comp, endLink, par, res}, endLink = Function[{link, s}, Which[link === next, s, link === return, pres[{continue}, s, seq[{continue}, {}, {gotoReg[continue]}]], True, ap[s, seq[{}, {}, {goto[link]}]]]]; par = Function[{s1, s2}, seq[Union[s1[[1]], s2[[1]]], Union[s1[[2]], s2[[2]]], Join[s1[[3]], s2[[3]]]]]; comp = Function[{e, tgt, link}, Switch[Head[e], const, endLink[link, seq[{}, {tgt}, {assign[tgt, e]}]], var, endLink[link, seq[{env}, {tgt}, {assign[tgt, lookup[e[[1]]]]}]], if, With[{pCode = comp[e[[1]], val, next], cCode = comp[e[[2]], tgt, link], aCode = comp[e[[3]], tgt, link]}, pres[{env, continue}, pCode, ap[seq[{val}, {}, {test[falseQ], branch[fBranch]}], par[ap[seq[{}, {}, {label[tBranch]}], cCode], ap[seq[{}, {}, {label[fBranch]}], aCode]]]]], call, With[{pCode = comp[var[e[[1]]], proc, next], argCodes = Map[comp[#, val, next] &, Reverse[e[[2]]]]}, With[{argsSeq = Fold[Function[{acc, ac}, pres[{env}, ac, pres[{argl}, acc, seq[{val, argl}, {argl}, {assign[argl, cons[val, argl]]}]]]], seq[{}, {argl}, {assign[argl, nil]}], argCodes]}, pres[{env, continue}, pCode, pres[{proc, continue}, argsSeq, endLink[link, seq[{proc, argl}, {val, proc, argl, env}, {applyProc[tgt]}]]]]]]]]; res = comp[if[call[eq, {var[n], const[1]}], const[1], call[mul, {var[n], call[fact, {call[sub, {var[n], const[1]}]}]}]], val, return]; {res[[1]], res[[2]], Length[res[[3]]], Count[res[[3]], save[_]]}]]`;
```

$$
\bigl\{N,\; M,\; |I|,\; \#\text{saves}\bigr\}_{\text{fact}} = \{\{\text{argl},\text{continue},\text{env}\},\{\text{argl},\text{env},\text{proc},\text{val}\},51,10\}
$$

{{< marginnote >}}Section 5.5.5 / Exercise 5.38 (Open-Coding Primitives vs. Standard Procedure Calls): Compiling `(+ (* a b) c)` via standard `proc`/`argl` calls versus open-coded inline register operations (`arg1`, `arg2`, `op[*]`, `op[+]`) cuts total instructions from `13` to `5`, drops stack saves from `1` to `0`, and eliminates all procedure-application overhead!{{< /marginnote >}}

```js
await show`With[{std = {assign[proc, lookup[add]], save[proc], assign[proc, lookup[mul]], assign[val, lookup[b]], assign[argl, list[val]], assign[val, lookup[a]], assign[argl, cons[val, argl]], applyProc[val], restore[proc], assign[argl, list[val]], assign[val, lookup[c]], assign[argl, cons[val, argl]], applyProc[val]}, open = {assign[arg1, lookup[a]], assign[arg2, lookup[b]], assign[arg1, op[mul, arg1, arg2]], assign[arg2, lookup[c]], assign[val, op[add, arg1, arg2]]}}, {{Length[std], Count[std, save[_]]}, {Length[open], Count[open, save[_]]}, open}]`;
```

$$
\begin{aligned}
\bigl\{(|I|, \#\text{saves})_{\text{std}},\; (|I|, \#\text{saves})_{\text{open}},\; I_{\text{open}}\bigr\} = {} & \{\{13,1\},\{5,0\},\{\text{assign}(\text{arg1},\text{lookup}(a)),\text{assign}(\text{arg2},\text{lookup}(b)),
\\ &\qquad \text{assign}(\text{arg1},\text{op}(\text{mul},\text{arg1},\text{arg2})),\text{assign}(\text{arg2},\text{lookup}(c)),
\\ &\qquad \text{assign}(\text{val},\text{op}(\text{add},\text{arg1},\text{arg2}))\}\}
\end{aligned}
$$

{{< marginnote >}}Section 5.5.6 (Compile-Time Lexical Addressing): Resolving `{x, b, z, w}` against a 3-deep compile-time environment `{{z}, {a, b, c}, {x, y}}` produces exact `(frame, displacement)` coordinates `{{2, 0}, {1, 1}, {0, 0}, notFound}`, and `lexLookup` fetches `{1, 20, 100}` directly from runtime frames `{{100}, {10, 20, 30}, {1, 2}}` with zero symbol comparisons!{{< /marginnote >}}

```js
await show`With[{findVar = Function[{v, ctEnv}, Module[{pos = FirstPosition[ctEnv, v, notFound, {2}]}, If[pos === notFound, notFound, pos - 1]]], lexLookup = Function[{addr, rtEnv}, rtEnv[[addr[[1]] + 1, addr[[2]] + 1]]], ct = {{z}, {a, b, c}, {x, y}}, rt = {{100}, {10, 20, 30}, {1, 2}}}, With[{addrs = Map[findVar[#, ct] &, {x, b, z, w}]}, {addrs, Map[lexLookup[#, rt] &, Most[addrs]]}]]`;
```

$$
\bigl\{\text{addrs}(x, b, z, w),\; \text{lexLookup}(x, b, z)\bigr\} = \{\{\{2,0\},\{1,1\},\{0,0\},\text{notFound}\},\{1,20,100\}\}
$$

{{< marginnote >}}Section 5.5.7 & Exercise 5.45 (Exact Asymptotic Speedup Ratios): Computing symbolic `Limit` ratios as $n \to \infty$ for interpreted (`eceval`), compiled, and special-purpose machines confirms the exact speedups $16/3$ (factorial pushes), $5/3$ (factorial depth), $28/5$ (Fibonacci pushes), and $2.5$ (compiled vs. special Fibonacci)!{{< /marginnote >}}

```js
await show`{Limit[(32 n - 16)/(6 n + 1), n -> Infinity], Limit[(6 n + 1)/(2 n - 2), n -> Infinity], Limit[(5 n + 3)/(3 n - 1), n -> Infinity], Limit[FunctionExpand[(56 Fibonacci[n + 1] - 40)/(10 Fibonacci[n + 1] - 3)], n -> Infinity], Limit[FunctionExpand[(10 Fibonacci[n + 1] - 3)/(4 Fibonacci[n + 1] - 4)], n -> Infinity]}`;
```

$$
\left\{\frac{S_{\text{fact}}^{\text{ev}}}{S_{\text{fact}}^{\text{comp}}},\; \frac{S_{\text{fact}}^{\text{comp}}}{S_{\text{fact}}^{\text{spec}}},\; \frac{D_{\text{fact}}^{\text{ev}}}{D_{\text{fact}}^{\text{comp}}},\; \frac{S_{\text{fib}}^{\text{ev}}}{S_{\text{fib}}^{\text{comp}}},\; \frac{S_{\text{fib}}^{\text{comp}}}{S_{\text{fib}}^{\text{spec}}}\right\}_{\!n\to\infty} = \left\{\frac{16}{3},3,\frac{5}{3},\frac{28}{5},\frac{5}{2}\right\}
$$

## Exercises {#sec:rm-exercises}

{{< thm kind="exercise" note="Companion Exercise — Optimizing the Fibonacci Machine Stack (SICP Exercise 5.11a)" label="ex:rm-fib-opt" >}}
In SICP's `fib-machine` (Section 5.1.4), look closely at the four instructions immediately around label `afterfib-n-1`:
```text
afterfib-n-1
  (restore n)
  (restore continue)
  (assign n (op -) (reg n) (const 2))
  (save continue)
```
Because `continue` is popped and immediately pushed back unchanged, removing both `(restore continue)` and `(save continue)` eliminates one stack push per internal recursion node! Derive the new exact recurrence $S_{\text{opt}}(n)$ and its closed form via `RSolve`, compute the asymptotic percentage reduction in stack pushes compared with {{< eqref "eq:rm-rec-fib" >}}, and verify by executing the optimized machine directly through `${runRM}` for $n = 0, \dots, 7$.
{{< /thm >}}

{{< details summary="Solution" >}}
Removing the redundant `restore[continue]` / `save[continue]` pair leaves 3 pushes per internal node ($n \ge 2$): `save[continue]` and `save[n]` before `Fib(n-1)`, and `save[val]` before `Fib(n-2)`. Hence $S_{\text{opt}}(n) = S_{\text{opt}}(n-1) + S_{\text{opt}}(n-2) + 3$ with $S_{\text{opt}}(0) = S_{\text{opt}}(1) = 0$, whose exact closed form is
$$S_{\text{opt}}(n) = 3\bigl(\mathrm{Fib}(n + 1) - 1\bigr),$$
saving exactly **25%** of all stack pushes asymptotically while keeping the maximum stack depth $D_{\text{opt}}(n) = 2(n - 1)$ unchanged!

{{< marginnote >}}Solving the optimized recurrence symbolically via `RSolve` and executing the 3-push-per-node `fib-machine` through `${runRM}` for $n = 0, \dots, 7$ verifies `pushes = {0, 0, 3, 6, 12, 21, 36, 60}` and exact 25% push reduction!{{< /marginnote >}}

```js
await show`With[{sol = s[n] /. First[RSolve[{s[n] == s[n - 1] + s[n - 2] + 3, s[0] == 0, s[1] == 0}, s[n], n]], optProg = {assign[continue, fibDone &], label[fibLoop], test[#[n] < 2 &], branch[immAns], save[continue], assign[continue, afterN1 &], save[n], assign[n, #[n] - 1 &], goto[fibLoop], label[afterN1], restore[n], assign[n, #[n] - 2 &], assign[continue, afterN2 &], save[val], goto[fibLoop], label[afterN2], assign[n, #[val] &], restore[val], restore[continue], assign[val, #[val] + #[n] &], gotoReg[continue], label[immAns], assign[val, #[n] &], gotoReg[continue], label[fibDone]}}, {FullSimplify[sol - 3 (Fibonacci[n + 1] - 1)], Limit[1 - sol/(4 (Fibonacci[n + 1] - 1)), n -> Infinity], Table[With[{res = ${runRM}[optProg, <|n -> k, val -> 0, continue -> fibDone|>]}, {k, res[[2]][val], res[[5]], res[[6]]}], {k, 0, 7}]}]`;
```

$$
\bigl\{\text{residual},\; \text{savings},\; \bigl[n, \mathrm{Fib}(n), S_{\text{opt}}(n), D_{\text{opt}}(n)\bigr]_{n=0}^{7}\bigr\} = \left\{0,\frac{1}{4},\left(
\begin{array}{cccc}
 0 & 0 & 0 & 0 \\
 1 & 1 & 0 & 0 \\
 2 & 1 & 3 & 2 \\
 3 & 2 & 6 & 4 \\
 4 & 3 & 12 & 6 \\
 5 & 5 & 21 & 8 \\
 6 & 8 & 36 & 10 \\
 7 & 13 & 60 & 12 \\
\end{array}
\right)\right\}
$$
{{< /details >}}
