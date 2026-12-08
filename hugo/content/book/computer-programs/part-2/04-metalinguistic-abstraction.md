---
title: "Metalinguistic Abstraction"
linkTitle: "Metalinguistic Abstraction"
weight: 40
label: "ch:meta"
---

{{< newthought "When a problem domain grows sufficiently rich," />}} even the most expressive library of procedures and data abstractions begins to chafe against the vocabulary of the host language. Chapter 4 of *Structure and Interpretation of Computer Programs* crosses the supreme threshold of computer science — **metalinguistic abstraction**:{{< index "metalinguistic abstraction" >}} establishing *new programming languages* tailored to the structure of the problems we wish to solve, by building **evaluators** that determine the meaning of expressions in those languages.{{< cite "abelson1996,mccarthy1960,steele1978" >}} Following Abelson and Sussman's progression, we construct a pure metacircular Scheme evaluator, separate syntactic analysis from execution, transform applicative order into normal-order lazy evaluation, explore the $Y$- and $Z$-combinators, build a nondeterministic backtracking evaluator (`amb`), and arrive at declarative logic programming driven by Robinson's unification algorithm.{{< cite "church1941,robinson1965,kowalski1979" >}}

## The Metacircular Evaluator {#sec:meta-eval}

An evaluator written in the very language it evaluates is called **metacircular**.{{< index "metacircular evaluator" >}} Far from being circular reasoning, a metacircular evaluator is a *fixed point* of language definition: it exposes the complete operational semantics of lexical scoping, closures, special forms, and procedure invocation in a single page of mutually recursive rules.{{< cite "mccarthy1960,mccarthy1978" >}}

### The Core `eval`–`apply` Cycle {#sec:meta-eval-apply}

Evaluation rests on the mutual recursion of two fundamental operations — `eval` and `apply` — portrayed in SICP's iconic yin–yang diagram ({{< xref "fig:sicp-4-1" "full" >}}).

{{< definition note="The Eval–Apply Operational Semantics" label="def:meta-eval-apply" >}}
Given an expression $e$ and a lexical environment $E$ (a chain of variable-binding frames):
1. **$\operatorname{eval}(e, E)$** classifies $e$ syntactically:
   - *Self-evaluating atoms* (numbers, booleans) return $e$ unchanged;
   - *Variables* look up their binding in $E$;
   - *Special forms* obey non-strict rules (`quote` returns its literal operand; `if` evaluates its predicate first and only one chosen branch; `lambda` packages parameters, body, and $E$ into a closure $\langle \bar{x}, b, E \rangle$; derived forms such as `cond` and `let` desugar into primitive forms);
   - *Combinations* `(f e_1 ... e_k)` evaluate the operator and all operands in $E$ (under **applicative order**) and delegate to $\operatorname{apply}$.
2. **$\operatorname{apply}(p, \bar{v})$** invokes a procedure $p$ on evaluated arguments $\bar{v} = (v_1, \dots, v_k)$:
   - *Primitives* execute directly in the underlying host machine;
   - *Compound closures* $\langle \bar{x}, b, E_{\text{def}} \rangle$ extend $E_{\text{def}}$ with a fresh frame $\{\bar{x} \mapsto \bar{v}\}$ and call $\operatorname{eval}(b, \{\bar{x} \mapsto \bar{v}\} \triangleright E_{\text{def}})$.
{{< /definition >}}

{{< fig src="images/computer-programs/sicp-fig-4-1.gif" label="fig:sicp-4-1" alt="Yin-yang style circular diagram showing eval passing procedure and arguments to apply, and apply passing expressions and an extended environment back to eval." short="SICP Fig. 4.1: The eval–apply cycle" >}}SICP Figure 4.1 (CC BY-SA 4.0, MIT Press). The mutually recursive `eval`–`apply` cycle: `eval` reduces expressions in environments to procedures and argument values, while `apply` reduces compound procedure applications back to evaluating bodies in extended lexical environments.{{< /fig >}}

### Derived Expressions, Internal Definitions, and Syntactic Analysis {#sec:meta-analysis}

A clean evaluator keeps its kernel minimal by implementing rich surface syntax as **derived expressions**{{< index "derived expression" >}} — purely syntactic AST transformations executed before (or during) dispatch:
- `(cond (p_1 e_1) (p_2 e_2) ... (else e_n))` desugars recursively into nested `(if p_1 e_1 (if p_2 e_2 ... e_n))`;
- `(let ((x_1 v_1) ... (x_k v_k)) body)` desugars directly into the immediately invoked lambda application `((lambda (x_1 ... x_k) body) v_1 ... v_k)`;
- Internal recursive definitions (`letrec`, SICP §4.1.6) are desugared via simultaneous lexical binding so mutually recursive local procedures (`even?`, `odd?`) see one another in the same frame without leaking into enclosing scopes.

A naive metacircular evaluator pays an unnecessary tax: every time a recursive procedure runs, `eval` re-parses the exact same syntax tree. SICP Section 4.1.7 eliminates this overhead with an **analyzing evaluator**{{< index "analyzing evaluator" >}} — a two-stage compiler-like split:

$$
\operatorname{eval}(e, E) = \bigl(\operatorname{analyze}(e)\bigr)(E), \label{eq:meta-analyze}
$$

where $\operatorname{analyze} : \text{Expr} \to (\text{Env} \to \text{Val})$ traverses the syntax tree *once* and returns a compiled execution procedure (closure over the host language) that accepts only a runtime environment $E$.

{{< fig src="images/computer-programs/ch4-eval-unify.svg" label="fig:ch4-eval-unify" alt="Two-panel Wolfram-computed architecture diagram: left panel illustrates the metacircular eval-apply fixed point and syntax-analysis split into compile-time AST analysis and runtime environment execution; right panel illustrates Robinson unification resolving f(x, g(y)) with f(g(z), x) into the most general unifier substitution tree." short="Metacircular eval–apply architecture and Robinson unification tree" >}}Left: the metacircular `eval`–`apply` fixed point alongside the Section 4.1.7 analyzing-evaluator factorization $\operatorname{eval}(e, E) = \operatorname{analyze}(e)(E)$. Right: structural decomposition and substitution composition during Robinson's unification of $f(?x, g(?y))$ with $f(g(?z), ?x)$, producing the most general unifier $\{?x \mapsto g(?z),\; ?y \mapsto ?z\}$. Computed and drawn by the Wolfram kernel.{{< /fig >}}

## Variations on a Scheme — Lazy Evaluation and Fixed-Point Combinators {#sec:meta-lazy}

Having written our own evaluator, changing the fundamental evaluation strategy of the language becomes a surgical edit to `eval` and `apply`.

### Normal Order, Thunks, and the Church–Rosser Theorem {#sec:meta-normal}

Under **applicative-order** (strict) evaluation, arguments to a procedure are evaluated *before* entering its body; under **normal-order** (lazy) evaluation,{{< index "lazy evaluation" >}} arguments are delayed into **thunks** $\operatorname{thunk}(e, E)$ and forced only when demanded by a strict primitive, an `if` predicate, or top-level output.{{< cite "church1941,friedman1976" >}}

{{< theorem note="Church–Rosser Confluence and Standardization" label="thm:meta-church-rosser" >}}
In the pure untyped $\lambda$-calculus:
1. (**Confluence.**) If a term $M$ reduces to both $N_1$ and $N_2$ via $\beta$-reduction ($M \twoheadrightarrow_\beta N_1$ and $M \twoheadrightarrow_\beta N_2$), then there exists a common reduct $P$ such that $N_1 \twoheadrightarrow_\beta P$ and $N_2 \twoheadrightarrow_\beta P$. In particular, normal forms are unique whenever they exist.
2. (**Normal-order completeness.**) If $M$ possesses a normal form $N$, then leftmost-outermost (**normal-order**) reduction is guaranteed to reach $N$, even when applicative-order reduction diverges.
{{< /theorem >}}

SICP's decisive illustration is `(define (try a b) (if (= a 0) 1 b))` evaluated on `(try 0 (/ 1 0))`: applicative order crashes immediately by dividing by zero, whereas the lazy evaluator wraps `(/ 1 0)` in a thunk, tests `(= 0 0)`, returns `1`, and discards the unforced thunk. Furthermore, in a lazy evaluator, Church's procedural pair `(define (cons x y) (lambda (m) (m x y)))` automatically turns *all* lists into infinite lazy streams without special forms!{{< cite "friedman1976" >}}

### Anonymous Recursion: The $Y$- and $Z$-Combinators {#sec:meta-ycomb}

Can a language with only anonymous `lambda` — no `define`, no `letrec`, no assignment — still express arbitrary recursion? SICP Exercise 4.21 reveals the celebrated affirmative answer from Church and Curry's $\lambda$-calculus.{{< cite "church1941,landin1965" >}}

{{< proposition note="Fixed-Point Combinators Y (Normal Order) and Z (Applicative Order)" label="prop:meta-yz" >}}
Define Curry's **normal-order fixed-point combinator**{{< index "Y-combinator" >}} $Y$ and its $\eta$-expanded **applicative-order counterpart** $Z$ by

$$
Y := \lambda f.\,\bigl(\lambda x.\,f(x\,x)\bigr)\bigl(\lambda x.\,f(x\,x)\bigr), \qquad
Z := \lambda f.\,\bigl(\lambda x.\,f(\lambda v.\,x\,x\,v)\bigr)\bigl(\lambda x.\,f(\lambda v.\,x\,x\,v)\bigr). \label{eq:meta-yz}
$$

For every functional $F$, normal-order reduction satisfies $Y\,F \twoheadrightarrow_\beta F(Y\,F)$, while under strict applicative-order evaluation $Z\,F$ terminates cleanly as a value satisfying $(Z\,F)(a) = F(Z\,F)(a)$ for every argument $a$.
{{< /proposition >}}

{{< proof >}}
Let $W_F := \lambda x.\,F(x\,x)$. One $\beta$-step yields $Y\,F = W_F\,W_F \to_\beta F(W_F\,W_F) = F(Y\,F)$. Under applicative order, $W_F\,W_F$ would diverge immediately by expanding $W_F\,W_F$ before passing it to $F$; wrapping the self-application inside the value $\lambda v.\,(x\,x)\,v$ suspends expansion until an actual argument $v$ arrives, yielding $(Z\,F)(a) = F(\lambda v.\,(Z\,F)\,v)(a) = F(Z\,F)(a)$.
{{< /proof >}}

## Variations on a Scheme — Nondeterministic Computing (`amb`) {#sec:meta-amb}

SICP Section 4.3 introduces **nondeterministic computing**:{{< index "nondeterministic computing" >}} expressions may possess *multiple* possible values selected by the special form `(amb e_1 e_2 ... e_k)`. The empty choice `(amb)` signals failure, and `(require pred)` fails whenever `pred` is false, triggering **chronological backtracking** to the most recent unexplored branch.

From a mathematical and functional perspective, nondeterministic computation is cleanly modeled by the **list monad** (or continuation-passing success/failure pair `(succeed val fail)`):
- `(amb e_1 ... e_k)` returns the list of all candidate values `[v_1, ..., v_k]`;
- `(require p)` maps `True` to `[()]` (continue) and `False` to `[]` (prune branch);
- Sequencing two nondeterministic choices corresponds to monadic bind (`flatmap` / `Catenate[Map[...]]`), systematically exploring the entire search tree in depth-first order.

This tiny abstraction turns combinatorial search, logic puzzles (the Baker–Cooper–Fletcher–Miller–Smith multiple-dwelling problem and the Liars puzzle), and **context-free natural-language parsing** into concise declarative specifications — automatically uncovering all $5$ distinct structural parse trees of the ambiguous sentence *"the professor lectures to the student in the class with the cat"* (SICP Exercise 4.45)!

## Logic Programming and Unification {#sec:meta-logic}

Functional procedures compute in one direction (inputs to outputs); **logic programming**{{< index "logic programming" >}} generalizes both constraint networks (Chapter 3) and nondeterministic search (§4.3) into a unified declarative paradigm based on *relations*, *Horn clauses*, and *unification*.{{< cite "robinson1965,kowalski1979" >}}

### Frames, Pattern Matching, and Compound Queries {#sec:meta-queries}

In SICP's query language, a database stores ground assertions (such as `(job (Bitdiddle Ben) (computer wizard))`) and logical **rules** of the form `(rule conclusion body)`. Queries operate on **streams of frames** — where each **frame** $\theta$ is a finite substitution mapping pattern variables `?x` to terms:
- **Simple queries** match a pattern against every database assertion, extending each incoming frame $\theta$ whenever matching succeeds and dropping frames on mismatch.
- **Compound `and` queries** pipe the stream of frames through the first sub-query and feed its output stream sequentially into the second sub-query ({{< xref "fig:sicp-4-5" "full" >}}).
- **Compound `or` queries** feed the input frame stream into both sub-queries in parallel and interleave their resulting streams ({{< xref "fig:sicp-4-6" "full" >}}).

{{< fig src="images/computer-programs/sicp-fig-4-5.gif" label="fig:sicp-4-5" alt="Stream pipeline diagram for a query AND combination: an input stream of frames passes sequentially through query q1 and then through query q2." short="SICP Fig. 4.5: Series pipeline for query AND" >}}SICP Figure 4.5 (CC BY-SA 4.0, MIT Press). Evaluating `(and q1 q2)` pipes the input stream of substitution frames through `q1` and feeds the surviving extended frames serially into `q2`.{{< /fig >}}

{{< fig src="images/computer-programs/sicp-fig-4-6.gif" label="fig:sicp-4-6" alt="Parallel stream diagram for a query OR combination: an input stream of frames splits into both q1 and q2 whose output streams are merged." short="SICP Fig. 4.6: Parallel merge for query OR" >}}SICP Figure 4.6 (CC BY-SA 4.0, MIT Press). Evaluating `(or q1 q2)` fans the input stream of frames into both branches independently and interleaves the two resulting frame streams.{{< /fig >}}

### Robinson's Unification Algorithm and the Occurs Check {#sec:meta-unify}

Pattern matching permits variables on only one side (the pattern). Rule application requires solving equations between *two* patterns that may both contain variables — the problem of **first-order syntactic unification**.{{< cite "robinson1965" >}}

{{< definition note="Unifier and Most General Unifier (MGU)" label="def:meta-mgu" >}}
A substitution $\theta$ is a **unifier**{{< index "unification" >}} of two first-order terms $t_1$ and $t_2$ if $t_1\theta = t_2\theta$. A unifier $\mu$ is a **most general unifier (MGU)**{{< index "most general unifier" >}} if for every unifier $\theta$ of $t_1$ and $t_2$, there exists a substitution $\sigma$ such that $\theta = \sigma \circ \mu$.
{{< /definition >}}

{{< thm kind="algorithm" note="Robinson's Unification Algorithm with Occurs Check" label="alg:meta-robinson" >}}
Given terms $t_1, t_2$ and a current substitution frame $\theta$:
1. If $\theta = \bot$ (failure), return $\bot$.
2. Dereference both terms by chasing existing bindings in $\theta$. If $t_1 = t_2$, return $\theta$.
3. If $t_1$ is a variable `?x`: perform the **occurs check**{{< index "occurs check" >}} — test whether `?x` appears anywhere inside $t_2$ (after expanding bindings in $\theta$). If so, return $\bot$ (rejecting cyclic infinite terms such as $?x = f(?x)$); otherwise return $\theta \cup \{?x \mapsto t_2\}$. Symmetrically if $t_2$ is a variable.
4. If both $t_1 = f(a_1, \dots, a_k)$ and $t_2 = g(b_1, \dots, b_m)$ are compound terms with $f = g$ and $k = m$, thread unification across all argument pairs: $\theta_0 = \theta$, $\theta_i = \operatorname{unify}(a_i, b_i, \theta_{i-1})$, returning $\theta_k$.
5. Otherwise (head symbol or arity mismatch), return $\bot$.
{{< /thm >}}

{{< theorem note="Soundness, Completeness, and Uniqueness of Robinson Unification" label="thm:meta-robinson" >}}
For any two finite first-order terms $t_1, t_2$, {{< xref "alg:meta-robinson" "full" >}} always terminates. It succeeds if and only if $t_1$ and $t_2$ are unifiable, and whenever it succeeds, the returned substitution is a most general unifier, unique up to bijective variable renaming.
{{< /theorem >}}

{{< proof >}}
Every variable-elimination step strictly reduces the finite number of unbound distinct variables in the remaining equation set (guaranteed acyclic by the occurs check), and every compound decomposition strictly reduces total term size while preserving the set of unifiers; hence termination follows by lexicographic induction on $(\#\text{free vars}, \text{term size})$. Soundness and MGU minimality hold because each binding $?x \mapsto t$ added to $\theta$ is forced by every unifier of the current pair.
{{< /proof >}}

{{< remark note="Negation as Failure and the Limits of Closed-World Logic" label="rem:meta-negation" >}}
SICP Section 4.4.3 highlights two fundamental subtleties separating executable logic programming from pure first-order predicate logic: (1) **infinite deduction loops** when left-recursive rules expand without base-case grounding, and (2) **negation as failure** (`not` filters out frames for which a sub-query succeeds), which makes `(and (not P) Q)` non-commutative with `(and Q (not P))` because `not` cannot generate bindings for unbound variables — it only tests bindings already produced by `Q`.
{{< /remark >}}

## In Wolfram Language {#sec:meta-wl}

We now construct every evaluator and inference engine of Chapter 4 — the metacircular `eval`/`apply` kernel, syntactic desugaring (`cond`, `let`), the analyzing evaluator, mutual `letrec` recursion, normal-order lazy thunks, the $Y$/$Z$-combinators, nondeterministic `amb` search, CFG natural-language parsing, pattern matching, Robinson's unification with occurs check, Microshaft database queries, and bidirectional relational `append-to-form` — as pure, self-contained one-line Wolfram Language expressions verified live against the kernel.

{{< marginnote >}}Section 4.1.1 (Fig. 4.1): Pure functional metacircular Scheme evaluator `${mcEval}` implementing mutually recursive `ev` and `ap` over ASTs (`num`, `var`, `quote`, `if`, `lam`, `fix`, `call`) with chained lexical frame `Association`s and arithmetic/list primitives.{{< /marginnote >}}

```js
const mcEval = await show`Function[{expr, initEnv}, Module[{ev, ap, lk}, lk = Function[{k, e}, FirstCase[e, f_Association /; KeyExistsQ[f, k] :> f[k], failed]]; ev = Function[{ex, e}, Switch[Head[ex], Integer | Rational | Symbol, If[ex === True || ex === False || NumberQ[ex], ex, lk[ex, e]], String, lk[ex, e], List, Switch[ex[[1]], "quote", ex[[2]], "if", If[ev[ex[[2]], e], ev[ex[[3]], e], ev[ex[[4]], e]], "lam", closure[ex[[2]], ex[[3]], e], "fix", closure[ex[[3]], ex[[4]], Prepend[e, <|ex[[2]] -> fixRef[ex[[2]], ex[[3]], ex[[4]], e]|>]], _, ap[ev[ex[[1]], e], ev[#, e] & /@ Rest[ex]]], _, ex]]; ap = Function[{fn, args}, Switch[Head[fn], closure, With[{raw = Prepend[fn[[3]], AssociationThread[fn[[1]] -> args]]}, ev[fn[[2]], raw /. fixRef[nm_, ps_, bd_, ee_] :> closure[ps, bd, Prepend[ee, <|nm -> fixRef[nm, ps, bd, ee]|>]]]], _, Switch[fn, "+", Plus @@ args, "-", Subtract @@ args, "*", Times @@ args, "/", Divide @@ args, "=", Equal @@ args, "<", Less @@ args, "cons", Prepend[args[[2]], args[[1]]], "car", First[args[[1]]], "cdr", Rest[args[[1]]], "null?", args[[1]] === {}]]]; ev[expr, initEnv]]]`
```

$$
\begin{aligned}
\operatorname{eval}_{\text{MC}} = {} & \{\text{expr},\text{initEnv}\}\mapsto \text{Module}[\{\text{ev},\text{ap},\text{lk}\},\text{lk}=\{k,e\}\mapsto \text{FirstCase}[e,\text{f$\_$Association}\text{/;}\text{KeyExistsQ}[f,k]:\to f(k),\text{failed}];
\\ &\qquad \text{ev}=\{\text{ex},e\}\mapsto \text{Switch}[\text{Head}[\text{ex}],\text{Integer}|\text{Rational}|\text{Symbol},\text{If}[\text{ex}\text{===}\text{True}\lor \text{ex}\text{===}\text{False}\lor \text{NumberQ}[\text{ex}],\text{ex},\text{lk}(\text{ex},e)],\text{String},\text{lk}(\text{ex},e),
\\ &\qquad \text{List},\text{Switch}[\text{ex}[[1]],\text{quote},\text{ex}[[2]],\text{if},\text{If}[\text{ev}(\text{ex}[[2]],e),\text{ev}(\text{ex}[[3]],e),\text{ev}(\text{ex}[[4]],e)],\text{lam},\text{closure}(\text{ex}[[2]],\text{ex}[[3]],e),
\\ &\qquad \text{fix},\text{closure}(\text{ex}[[3]],\text{ex}[[4]],\text{Prepend}[e,\langle|\text{ex}[[2]]\to \text{fixRef}(\text{ex}[[2]],\text{ex}[[3]],\text{ex}[[4]],e)|\rangle]),\_,\text{ap}(\text{ev}(\text{ex}[[1]],e),(\text{ev}(\text{$\#$1},e)\&)\text{/@}\text{Rest}[\text{ex}])],\_,\text{ex}];
\\ &\qquad \text{ap}=\{\text{fn},\text{args}\}\mapsto \text{Switch}[\text{Head}[\text{fn}],\text{closure},\text{With}[\{\text{raw}=\text{Prepend}[\text{fn}[[3]],\text{AssociationThread}[\text{fn}[[1]]\to \text{args}]]\},
\\ &\qquad \text{ev}(\text{fn}[[2]],\text{raw}\text{/.}\, \text{fixRef}(\text{nm$\_$},\text{ps$\_$},\text{bd$\_$},\text{ee$\_$}):\to \text{closure}(\text{ps},\text{bd},\text{Prepend}[\text{ee},\langle|\text{nm}\to \text{fixRef}(\text{nm},\text{ps},\text{bd},\text{ee})|\rangle]))],\_,
\\ &\qquad \text{Switch}[\text{fn},\text{+},\text{Plus}\text{@@}\text{args},\text{-},\text{Subtract}\text{@@}\text{args},\text{*},\text{Times}\text{@@}\text{args},\text{/},\text{Divide}\text{@@}\text{args},\text{=},\text{Equal}\text{@@}\text{args},\text{<},\text{Less}\text{@@}\text{args},\text{cons},\text{Prepend}[\text{args}[[2]],\text{args}[[1]]],\text{car},\text{First}[\text{args}[[1]]],\text{cdr},\text{Rest}[\text{args}[[1]]],\text{null?},\text{args}[[1]]\text{===}\{\}]];\text{ev}(\text{expr},\text{initEnv})]
\end{aligned}
$$

{{< marginnote >}}Section 4.1.1: Running recursive `factorial(6)` and higher-order `map` (squaring `{1, 2, 3, 4, 5}`) directly inside our metacircular interpreter `${mcEval}`!{{< /marginnote >}}

```js
await show`With[{g = {<|"+" -> "+", "-" -> "-", "*" -> "*", "=" -> "=", "cons" -> "cons", "car" -> "car", "cdr" -> "cdr", "null?" -> "null?"|>}, factAST = {"fix", "f", {"n"}, {"if", {"=", "n", 0}, 1, {"*", "n", {"f", {"-", "n", 1}}}}}, mapAST = {"fix", "m", {"fn", "xs"}, {"if", {"null?", "xs"}, {"quote", {}}, {"cons", {"fn", {"car", "xs"}}, {"m", "fn", {"cdr", "xs"}}}}}}, {${mcEval}[{factAST, 6}, g], ${mcEval}[{mapAST, {"lam", {"x"}, {"*", "x", "x"}}, {"quote", {1, 2, 3, 4, 5}}}, g]}]`
```

$$
\bigl\{\operatorname{eval}_{\text{MC}}(\texttt{(fact 6)}),\; \operatorname{eval}_{\text{MC}}(\texttt{(map sq '(1..5))})\bigr\} = \{720,\{1,4,9,16,25\}\}
$$

{{< marginnote >}}Section 4.1.2 (Exercise 4.6): Pure AST syntactic desugaring rules `condToIf` and `letToLambda`, verifying both the transformed syntax tree for `abs(x)` and live execution of desugared `(let ((a 3) (b 4)) (+ (* a a) (* b b)))` inside `${mcEval}`!{{< /marginnote >}}

```js
await show`With[{condToIf = Function[cl, Fold[Function[{alt, c}, If[c[[1]] === "else", c[[2]], {"if", c[[1]], c[[2]], alt}]], False, Reverse[cl]]], letToLam = Function[{binds, body}, Prepend[binds[[All, 2]], {"lam", binds[[All, 1]], body}]], g = {<|"+" -> "+", "*" -> "*", "<" -> "<", "-" -> "-"|>}}, With[{absAST = condToIf[{{{"<", "x", 0}, {"-", 0, "x"}}, {"else", "x"}}], hypAST = letToLam[{{"a", 3}, {"b", 4}}, {"+", {"*", "a", "a"}, {"*", "b", "b"}}]}, {absAST, ${mcEval}[absAST, Prepend[g, <|"x" -> -7|>]], ${mcEval}[hypAST, g]}]]`
```

$$
\bigl\{\operatorname{desugar}(\texttt{abs}),\; \operatorname{abs}(-7),\; \operatorname{let}(3, 4)\bigr\} = \{\{\text{if},\{\text{<},\text{x},0\},\{\text{-},0,\text{x}\},\text{x}\},7,25\}
$$

{{< marginnote >}}Section 4.1.7 (Fig. `ch4-eval-unify`): The analyzing evaluator `${analyze}` separating one-time syntax analysis ($\text{Expr} \to (\text{Env} \to \text{Val})$) from runtime execution, verified by compiling `factorial` once and invoking its compiled execution procedure at $n = 5$ and $n = 7$.{{< /marginnote >}}

```js
const analyze = await show`Function[rootExpr, Module[{an, lk}, lk = Function[{k, e}, FirstCase[e, f_Association /; KeyExistsQ[f, k] :> f[k], failed]]; an = Function[ex, Which[NumberQ[ex] || ex === True || ex === False, With[{v = ex}, Function[e, v]], StringQ[ex], With[{k = ex}, Function[e, lk[k, e]]], ListQ[ex] && ex[[1]] === "if", With[{pc = an[ex[[2]]], cc = an[ex[[3]]], ac = an[ex[[4]]]}, Function[e, If[pc[e], cc[e], ac[e]]]], ListQ[ex] && ex[[1]] === "lam", With[{ps = ex[[2]], bc = an[ex[[3]]]}, Function[e, aClos[ps, bc, e]]], ListQ[ex] && ex[[1]] === "fix", With[{nm = ex[[2]], ps = ex[[3]], bc = an[ex[[4]]]}, Function[e, Module[{self}, self = aClos[ps, bc, Prepend[e, <|nm -> Hold[self]|>]]; self]]], True, With[{fc = an[ex[[1]]], acs = an /@ Rest[ex]}, Function[e, With[{fn = Replace[fc[e], Hold[z_] :> z], vs = Through[acs[e]]}, If[Head[fn] === aClos, fn[[2]][Prepend[fn[[3]], AssociationThread[fn[[1]] -> vs]]], fn @@ vs]]]]]]; an[rootExpr]]]`
```

$$
\begin{aligned}
\operatorname{analyze} = {} & \text{rootExpr}\mapsto \text{Module}[\{\text{an},\text{lk}\},\text{lk}=\{k,e\}\mapsto \text{FirstCase}[e,\text{f$\_$Association}\text{/;}\text{KeyExistsQ}[f,k]:\to f(k),\text{failed}];
\\ &\qquad \text{an}=\text{ex}\mapsto \text{Which}[\text{NumberQ}[\text{ex}]\lor \text{ex}\text{===}\text{True}\lor \text{ex}\text{===}\text{False},\text{With}[\{v=\text{ex}\},e\mapsto v],\text{StringQ}[\text{ex}],\text{With}[\{k=\text{ex}\},e\mapsto \text{lk}(k,e)],
\\ &\qquad \text{ListQ}[\text{ex}]\land \text{ex}[[1]]\text{===}\text{if},\text{With}[\{\text{pc}=\text{an}(\text{ex}[[2]]),\text{cc}=\text{an}(\text{ex}[[3]]),\text{ac}=\text{an}(\text{ex}[[4]])\},e\mapsto \text{If}[\text{pc}(e),\text{cc}(e),\text{ac}(e)]],
\\ &\qquad \text{ListQ}[\text{ex}]\land \text{ex}[[1]]\text{===}\text{lam},\text{With}[\{\text{ps}=\text{ex}[[2]],\text{bc}=\text{an}(\text{ex}[[3]])\},e\mapsto \text{aClos}(\text{ps},\text{bc},e)],
\\ &\qquad \text{ListQ}[\text{ex}]\land \text{ex}[[1]]\text{===}\text{fix},\text{With}[\{\text{nm}=\text{ex}[[2]],\text{ps}=\text{ex}[[3]],\text{bc}=\text{an}(\text{ex}[[4]])\},e\mapsto \text{Module}[\{\text{self}\},\text{self}=\text{aClos}(\text{ps},\text{bc},\text{Prepend}[e,\langle|\text{nm}\to \text{Hold}[\text{self}]|\rangle]);\text{self}]],
\\ &\qquad \text{True},\text{With}[\{\text{fc}=\text{an}(\text{ex}[[1]]),\text{acs}=\text{an}\text{/@}\text{Rest}[\text{ex}]\},e\mapsto \text{With}[\{\text{fn}=\text{Replace}[\text{fc}(e),\text{Hold}[\text{z$\_$}]:\to z],\text{vs}=\text{Through}[\text{acs}(e)]\},\text{If}[\text{Head}[\text{fn}]\text{===}\text{aClos},\text{fn}[[2]][\text{Prepend}[\text{fn}[[3]],\text{AssociationThread}[\text{fn}[[1]]\to \text{vs}]]],\text{fn}\text{@@}\text{vs}]]]];\text{an}(\text{rootExpr})]
\end{aligned}
$$

{{< marginnote >}}Section 4.1.7: Compiling a recursive factorial AST *once* via `${analyze}` and evaluating the resulting pure environment-function at $n = 5$ and $n = 7$ without any further syntactic dispatch.{{< /marginnote >}}

```js
await show`With[{g = {<|"*" -> Times, "-" -> Subtract, "=" -> Equal|>}, compiledFact = ${analyze}[{"fix", "f", {"n"}, {"if", {"=", "n", 0}, 1, {"*", "n", {"f", {"-", "n", 1}}}}}]}, With[{fn = compiledFact[g]}, {fn[[2]][Prepend[fn[[3]], <|"n" -> 5|>]], fn[[2]][Prepend[fn[[3]], <|"n" -> 7|>]]}]]`
```

$$
\bigl\{\operatorname{fact}_{\text{an}}(5),\; \operatorname{fact}_{\text{an}}(7)\bigr\} = \{120,5040\}
$$

{{< marginnote >}}Section 4.1.6 (Exercise 4.16): Simultaneous lexical scoping (`letrec`) for mutually recursive internal definitions `even?` and `odd?`, evaluating `even?(10)`, `odd?(10)`, and `even?(11)` in one shared environment frame.{{< /marginnote >}}

```js
await show`Module[{evenQ, oddQ}, evenQ = Function[n, If[n == 0, True, oddQ[n - 1]]]; oddQ = Function[n, If[n == 0, False, evenQ[n - 1]]]; {evenQ[10], oddQ[10], evenQ[11]}]`
```

$$
\bigl\{\operatorname{even?}(10),\; \operatorname{odd?}(10),\; \operatorname{even?}(11)\bigr\} = \{\text{True},\text{False},\text{False}\}
$$

{{< marginnote >}}Section 4.2.1–4.2.2 (Theorem): Pure normal-order **lazy evaluator** `${lazyEval}` wrapping compound-procedure arguments in `thunk[expr, env]` and forcing them only at strict primitives and `if` predicates — evaluating `(try 0 (/ 1 0))` to `1` without dividing by zero!{{< /marginnote >}}

```js
const lazyEval = await show`Function[{rootExpr, initEnv}, Module[{ev, av, force, lk}, lk = Function[{k, e}, FirstCase[e, f_Association /; KeyExistsQ[f, k] :> f[k], failed]]; force = Function[v, If[Head[v] === thunk, av[v[[1]], v[[2]]], v]]; av = Function[{ex, e}, force[ev[ex, e]]]; ev = Function[{ex, e}, Which[NumberQ[ex] || ex === True || ex === False, ex, StringQ[ex], lk[ex, e], ListQ[ex] && ex[[1]] === "if", If[av[ex[[2]], e], ev[ex[[3]], e], ev[ex[[4]], e]], ListQ[ex] && ex[[1]] === "lam", lClos[ex[[2]], ex[[3]], e], ListQ[ex], With[{fn = av[ex[[1]], e], raws = Rest[ex]}, If[Head[fn] === lClos, ev[fn[[2]], Prepend[fn[[3]], AssociationThread[fn[[1]] -> (thunk[#, e] & /@ raws)]]], fn @@ (av[#, e] & /@ raws)]], True, ex]]; av[rootExpr, initEnv]]]`
```

$$
\begin{aligned}
\operatorname{eval}_{\text{lazy}} = {} & \{\text{rootExpr},\text{initEnv}\}\mapsto \text{Module}[\{\text{ev},\text{av},\text{force},\text{lk}\},\text{lk}=\{k,e\}\mapsto \text{FirstCase}[e,\text{f$\_$Association}\text{/;}\text{KeyExistsQ}[f,k]:\to f(k),\text{failed}];
\\ &\qquad \text{force}=v\mapsto \text{If}[\text{Head}[v]\text{===}\text{thunk},\text{av}(v[[1]],v[[2]]),v];\text{av}=\{\text{ex},e\}\mapsto \text{force}(\text{ev}(\text{ex},e));
\\ &\qquad \text{ev}=\{\text{ex},e\}\mapsto \text{Which}[\text{NumberQ}[\text{ex}]\lor \text{ex}\text{===}\text{True}\lor \text{ex}\text{===}\text{False},\text{ex},\text{StringQ}[\text{ex}],\text{lk}(\text{ex},e),
\\ &\qquad \text{ListQ}[\text{ex}]\land \text{ex}[[1]]\text{===}\text{if},\text{If}[\text{av}(\text{ex}[[2]],e),\text{ev}(\text{ex}[[3]],e),\text{ev}(\text{ex}[[4]],e)],
\\ &\qquad \text{ListQ}[\text{ex}]\land \text{ex}[[1]]\text{===}\text{lam},\text{lClos}(\text{ex}[[2]],\text{ex}[[3]],e),
\\ &\qquad \text{ListQ}[\text{ex}],\text{With}[\{\text{fn}=\text{av}(\text{ex}[[1]],e),\text{raws}=\text{Rest}[\text{ex}]\},\text{If}[\text{Head}[\text{fn}]\text{===}\text{lClos},\text{ev}(\text{fn}[[2]],\text{Prepend}[\text{fn}[[3]],\text{AssociationThread}[\text{fn}[[1]]\to (\text{thunk}(\text{$\#$1},e)\&)\text{/@}\text{raws}]]),\text{fn}\text{@@}(\text{av}(\text{$\#$1},e)\&)\text{/@}\text{raws}]],\text{True},\text{ex}];\text{av}(\text{rootExpr},\text{initEnv})]
\end{aligned}
$$

{{< marginnote >}}Section 4.2.2–4.2.3: Testing `${lazyEval}` on BOTH SICP's classic `(try 0 (/ 1 0))` (returning `1` safely) AND Church's procedural `(car (cons 42 (/ 1 0)))` (returning `42` automatically because `cons` is lazy under normal order)!{{< /marginnote >}}

```js
await show`With[{g = {<|"=" -> Equal, "/" -> Divide, "+" -> Plus|>}, tryAST = {"lam", {"a", "b"}, {"if", {"=", "a", 0}, 1, "b"}}, consAST = {"lam", {"x", "y"}, {"lam", {"m"}, {"m", "x", "y"}}}, carAST = {"lam", {"z"}, {"z", {"lam", {"p", "q"}, "p"}}}}, {${lazyEval}[{tryAST, 0, {"/", 1, 0}}, g], ${lazyEval}[{carAST, {consAST, 42, {"/", 1, 0}}}, g]}]`
```

$$
\bigl\{\operatorname{try}(0, 1/0),\; \operatorname{car}(\operatorname{cons}(42, 1/0))\bigr\}_{\text{lazy}} = \{1,42\}
$$

{{< marginnote >}}Section 4.1.6 / Exercise 4.21 (Proposition): Pure anonymous recursion via the applicative-order **$Z$-combinator** $Z = \lambda f.\,(\lambda x.\,f(\lambda v.\,x\,x\,v))(\lambda x.\,f(\lambda v.\,x\,x\,v))$ computing `factorial(7) = 5040` and `fib(10) = 55` with zero named recursive bindings!{{< /marginnote >}}

```js
await show`With[{Z = Function[f, Function[x, f[Function[v, x[x][v]]]][Function[x, f[Function[v, x[x][v]]]]]]}, {Z[Function[rec, Function[n, If[n == 0, 1, n rec[n - 1]]]]][7], Z[Function[rec, Function[n, If[n <= 1, n, rec[n - 1] + rec[n - 2]]]]][10]}]`
```

$$
\bigl\{(Z\,F_{\text{fact}})(7),\; (Z\,F_{\text{fib}})(10)\bigr\} = \{5040,55\}
$$

{{< marginnote >}}Section 4.3.1 (Nondeterministic `amb` search): List-monad formulation of `amb` and `require` enumerating all Pythagorean triples $(i, j, k)$ with $1 \le i \le j \le k \le 20$.{{< /marginnote >}}

```js
await show`Catenate[Table[If[i^2 + j^2 == k^2, {{i, j, k}}, {}], {i, 1, 20}, {j, i, 20}, {k, j, 20}] // Flatten[#, 2] &]`
```

$$
\operatorname{Pyth}_{k \le 20} = \left(
\begin{array}{ccc}
 3 & 4 & 5 \\
 5 & 12 & 13 \\
 6 & 8 & 10 \\
 8 & 15 & 17 \\
 9 & 12 & 15 \\
 12 & 16 & 20 \\
\end{array}
\right)
$$

{{< marginnote >}}Section 4.3.2 (Multiple-Dwelling Puzzle & Exercise 4.38): Nondeterministic search over permutations of floors $\{1,\dots,5\}$ for Baker, Cooper, Fletcher, Miller, and Smith — yielding the unique classical solution `{3, 2, 4, 5, 1}` and counting all $5$ solutions when Smith's adjacency constraint is relaxed!{{< /marginnote >}}

```js
await show`With[{base = Select[Permutations[Range[5]], Function[{b, c, f, m, s}, b != 5 && c != 1 && f != 1 && f != 5 && m > c && Abs[f - c] != 1] @@ # &]}, {AssociationThread[{"Baker", "Cooper", "Fletcher", "Miller", "Smith"} -> First[Select[base, Abs[#[[5]] - #[[3]]] != 1 &]]], Length[base]}]`
```

$$
\bigl\{\text{Dwelling}_{\text{strict}},\; \#\text{Dwelling}_{\text{Ex.\,4.38}}\bigr\} = \{\langle|\text{Baker}\to 3,\text{Cooper}\to 2,\text{Fletcher}\to 4,\text{Miller}\to 5,\text{Smith}\to 1|\rangle,5\}
$$

{{< marginnote >}}Section 4.3.2 (Exercise 4.42 — The Liars Puzzle): Finding the unique exam ranking of Betty, Ethel, Joan, Kitty, and Mary where each girl utters one true and one false statement (`Xor`).{{< /marginnote >}}

```js
await show`AssociationThread[{"Betty", "Ethel", "Joan", "Kitty", "Mary"} -> First[Select[Permutations[Range[5]], Function[{b, e, j, k, m}, Xor[k == 2, b == 3] && Xor[e == 1, j == 2] && Xor[j == 3, e == 5] && Xor[k == 2, m == 4] && Xor[m == 4, b == 1]] @@ # &]]]`
```

$$
\operatorname{Rank}_{\text{Liars}} = \langle|\text{Betty}\to 3,\text{Ethel}\to 5,\text{Joan}\to 2,\text{Kitty}\to 1,\text{Mary}\to 4|\rangle
$$

{{< marginnote >}}Section 4.3.2 (Exercise 4.45 — Nondeterministic CFG Parser): Parsing *"the professor lectures to the student in the class with the cat"* across SICP's noun-phrase / prepositional-phrase grammar, uncovering all $5$ distinct structural attachment trees (counted via Catalan number $C_3 = 5$)!{{< /marginnote >}}

```js
await show`Module[{parseNP, parsePP, parseVP, arts = {"the"}, nouns = {"professor", "student", "class", "cat"}, verbs = {"lectures"}, preps = {"to", "in", "with"}}, parseNP = Function[w, Module[{base = If[Length[w] >= 2 && MemberQ[arts, w[[1]]] && MemberQ[nouns, w[[2]]], {{np[w[[1]], w[[2]]], Drop[w, 2]}}, {}], cur, res}, cur = base; res = base; While[cur =!= {}, cur = Catenate[Function[{t, rem}, Function[{p, r2}, {np[t, p], r2}] @@@ parsePP[rem]] @@@ cur]; res = Join[res, cur]]; res]]; parsePP = Function[w, If[Length[w] >= 1 && MemberQ[preps, w[[1]]], Function[{n, rem}, {pp[w[[1]], n], rem}] @@@ parseNP[Rest[w]], {}]]; parseVP = Function[w, Module[{base = If[Length[w] >= 1 && MemberQ[verbs, w[[1]]], {{v[w[[1]]], Rest[w]}}, {}], cur, res}, cur = base; res = base; While[cur =!= {}, cur = Catenate[Function[{t, rem}, Function[{p, r2}, {vp[t, p], r2}] @@@ parsePP[rem]] @@@ cur]; res = Join[res, cur]]; res]]; With[{parses = Catenate[Function[{s, r1}, Select[Function[{vpTree, r2}, {sent[s, vpTree], r2}] @@@ parseVP[r1], #[[2]] === {} &]] @@@ parseNP[{"the", "professor", "lectures", "to", "the", "student", "in", "the", "class", "with", "the", "cat"}]]}, {Length[parses], parses[[1, 1]]}]]`
```

$$
\bigl\{\#\text{parses},\; T_1\bigr\} = \{5,\text{sent}(\text{np}(\text{the},\text{professor}),\text{vp}(v(\text{lectures}),\text{pp}(\text{to},\text{np}(\text{np}(\text{the},\text{student}),\text{pp}(\text{in},\text{np}(\text{np}(\text{the},\text{class}),\text{pp}(\text{with},\text{np}(\text{the},\text{cat}))))))))\}
$$

{{< marginnote >}}Section 4.4.4.3 (Pattern Matching): Pure frame-extending pattern matcher `${patMatch}` matching patterns with logic variables `var[x]` against ground assertions relative to an `Association` frame, returning the extended frame or `failed`.{{< /marginnote >}}

```js
const patMatch = await show`Function[{pat, dat, frame}, Module[{pm}, pm = Function[{p, d, f}, Which[f === failed, failed, p === d, f, Head[p] === var, If[KeyExistsQ[f, p[[1]]], pm[f[p[[1]]], d, f], Append[f, p[[1]] -> d]], ListQ[p] && ListQ[d] && Length[p] == Length[d], Fold[pm[#2[[1]], #2[[2]], #1] &, f, Transpose[{p, d}]], True, failed]]; pm[pat, dat, frame]]]`
```

$$
\begin{aligned}
\operatorname{match} = {} & \{\text{pat},\text{dat},\text{frame}\}\mapsto \text{Module}\left[\{\text{pm}\},\text{pm}=\{p,d,f\}\mapsto \text{Which}\left[f\text{===}\text{failed},\text{failed},p\text{===}d,f,\right.\right.
\\ &\qquad \left.\left.\text{Head}[p]\text{===}\text{var},\text{If}[\text{KeyExistsQ}[f,p[[1]]],\text{pm}(f(p[[1]]),d,f),\text{Append}[f,p[[1]]\to d]],\right.\right.
\\ &\qquad \left.\left.\text{ListQ}[p]\land \text{ListQ}[d]\land \text{Length}[p]=\text{Length}[d],\text{Fold}\left[\text{pm}(\text{$\#$2}[[1]],\text{$\#$2}[[2]],\text{$\#$1})\&,f,\{p,d\}^T\right],\text{True},\text{failed}\right];\text{pm}(\text{pat},\text{dat},\text{frame})\right]
\end{aligned}
$$

{{< marginnote >}}Section 4.4.4.4 (Algorithm & Theorem & Fig. `ch4-eval-unify`): Robinson's unification algorithm `${unify}` with substitution chasing and explicit `dependsOnQ` **occurs check**, verified on (1) $f(?x, g(?y)) = f(g(?z), ?x)$, (2) clash $\{?x, ?x\} = \{a, b\}$, and (3) cyclic infinite term $?x = f(?x)$!{{< /marginnote >}}

```js
const unify = await show`Function[{t1, t2, initFrame}, Module[{un, ext, dep}, dep = Function[{ex, v, f}, Which[Head[ex] === var, If[ex[[1]] === v, True, If[KeyExistsQ[f, ex[[1]]], dep[f[ex[[1]]], v, f], False]], AtomQ[ex], False, True, AnyTrue[List @@ ex, dep[#, v, f] &]]]; ext = Function[{v, val, f}, If[KeyExistsQ[f, v], un[f[v], val, f], If[Head[val] === var && KeyExistsQ[f, val[[1]]], ext[v, f[val[[1]]], f], If[val === var[v], f, If[dep[val, v, f], failed, Append[f, v -> val]]]]]]; un = Function[{a, b, f}, Which[f === failed, failed, a === b, f, Head[a] === var, ext[a[[1]], b, f], Head[b] === var, ext[b[[1]], a, f], ! AtomQ[a] && ! AtomQ[b] && Head[a] === Head[b] && Length[a] == Length[b], Fold[un[#2[[1]], #2[[2]], #1] &, f, Transpose[{List @@ a, List @@ b}]], True, failed]]; un[t1, t2, initFrame]]]`
```

$$
\begin{aligned}
\operatorname{unify} = {} & \{\text{t1},\text{t2},\text{initFrame}\}\mapsto \text{Module}\left[\{\text{un},\text{ext},\text{dep}\},\right.
\\ &\qquad \left.\text{dep}=\{\text{ex},v,f\}\mapsto \text{Which}[\text{Head}[\text{ex}]\text{===}\text{var},\text{If}[\text{ex}[[1]]\text{===}v,\text{True},\text{If}[\text{KeyExistsQ}[f,\text{ex}[[1]]],\text{dep}(f(\text{ex}[[1]]),v,f),\text{False}]],\text{AtomQ}[\text{ex}],\text{False},\text{True},\text{AnyTrue}[\text{List}\text{@@}\text{ex},\text{dep}(\text{$\#$1},v,f)\&]];\right.
\\ &\qquad \left.\text{ext}=\{v,\text{val},f\}\mapsto \text{If}[\text{KeyExistsQ}[f,v],\text{un}(f(v),\text{val},f),\text{If}[\text{Head}[\text{val}]\text{===}\text{var}\land \text{KeyExistsQ}[f,\text{val}[[1]]],\text{ext}(v,f(\text{val}[[1]]),f),\text{If}[\text{val}\text{===}\text{var}(v),f,\text{If}[\text{dep}(\text{val},v,f),\text{failed},\text{Append}[f,v\to \text{val}]]]]];\right.
\\ &\qquad \left.\text{un}=\{a,b,f\}\mapsto \text{Which}\left[f\text{===}\text{failed},\text{failed},a\text{===}b,f,\text{Head}[a]\text{===}\text{var},\text{ext}(a[[1]],b,f),\text{Head}[b]\text{===}\text{var},\text{ext}(b[[1]],a,f),\right.\right.
\\ &\qquad \left.\left.\neg \text{AtomQ}[a]\land \neg \text{AtomQ}[b]\land \text{Head}[a]\text{===}\text{Head}[b]\land \text{Length}[a]=\text{Length}[b],\text{Fold}\left[\text{un}(\text{$\#$2}[[1]],\text{$\#$2}[[2]],\text{$\#$1})\&,f,\{\text{List}\text{@@}a,\text{List}\text{@@}b\}^T\right],\text{True},\text{failed}\right];\text{un}(\text{t1},\text{t2},\text{initFrame})\right]
\end{aligned}
$$

{{< marginnote >}}Section 4.4.4.4: Executing `${unify}` on three canonical tests: computing the MGU of $f(?x, g(?y))$ with $f(g(?z), ?x)$, rejecting the clash $\{?x, ?x\} = \{a, b\}$, and rejecting the circular equation $?x = f(?x)$ via the occurs check!{{< /marginnote >}}

```js
await show`{${unify}[f[var["x"], g[var["y"]]], f[g[var["z"]], var["x"]], <||>], ${unify}[{var["x"], var["x"]}, {a, b}, <||>], ${unify}[var["x"], f[var["x"]], <||>]}`
```

$$
\bigl\{\operatorname{mgu},\; \text{clash},\; \text{occurs}\bigr\} = \{\langle|\text{x}\to g(\text{var}(\text{z})),\text{z}\to \text{var}(\text{y})|\rangle,\text{failed},\text{failed}\}
$$

{{< marginnote >}}Section 4.4.1–4.4.2 (Figs. 4.5–4.6): Logic-programming queries over SICP's Microshaft database using `${patMatch}`: executing a compound `and` query for computer-division programmers alongside the `lives-near` and `wheel` rules!{{< /marginnote >}}

```js
await show`With[{db = {{"job", "Bitdiddle", {"computer", "wizard"}}, {"job", "Hacker", {"computer", "programmer"}}, {"job", "Fect", {"computer", "programmer"}}, {"job", "Reasoner", {"computer", "trainee"}}, {"address", "Bitdiddle", {"Slumerville", "Ridge"}}, {"address", "Reasoner", {"Slumerville", "Pine"}}, {"address", "Hacker", {"Cambridge", "Mass"}}, {"supervisor", "Hacker", "Bitdiddle"}, {"supervisor", "Fect", "Bitdiddle"}, {"supervisor", "Reasoner", "Hacker"}, {"supervisor", "Bitdiddle", "Warbucks"}}, q = Function[{pat, fs, facts}, Catenate[Function[f, DeleteCases[${patMatch}[pat, #, f] & /@ facts, failed]] /@ fs]]}, With[{compNearBen = q[{"address", var["p"], {"Slumerville", var["st"]}}, q[{"job", var["p"], {"computer", var["role"]}}, {<||>}, db], db], wheels = Select[q[{"supervisor", var["m"], var["w"]}, q[{"supervisor", var["x"], var["m"]}, {<||>}, db], db], True &]}, {compNearBen[[All, "p"]], Union[wheels[[All, "w"]]]}]]`
```

$$
\begin{pmatrix} \text{Slumerville CS} \\ \text{Wheels} \end{pmatrix} = \left(
\begin{array}{cc}
 \text{Bitdiddle} & \text{Reasoner} \\
 \text{Bitdiddle} & \text{Warbucks} \\
\end{array}
\right)
$$

{{< marginnote >}}Section 4.4.1: Bidirectional relational `append-to-form` built directly on `${unify}` with variable freshening — running the *exact same* two Horn clauses forward (`append({a,b}, {c,d}, ?z)`), backward (`append({a,b}, ?y, {a,b,c,d})`), and to enumerate all $5$ splits (`append(?x, ?y, {a,b,c,d})`)!{{< /marginnote >}}

```js
await show`Module[{u = ${unify}, cnt = 0, subst, resolve, toList, fromList}, toList = Function[xs, Fold[pair[#2, #1] &, nil, Reverse[xs]]]; fromList = Function[t, If[t === nil, {}, Prepend[fromList[t[[2]]], t[[1]]]]]; subst = Function[{ex, f}, ex /. var[v_] :> If[KeyExistsQ[f, v], subst[f[v], f], var[v]]]; resolve = Function[{x, y, z, f}, Module[{r1, r2, uu, vv, zz, f1, f2}, f1 = u[app[x, y, z], app[nil, var[cnt++], var[cnt - 1]], f]; r1 = If[f1 === failed, {}, {f1}]; uu = var[cnt++]; vv = var[cnt++]; zz = var[cnt++]; f2 = u[app[x, y, z], app[pair[uu, vv], var[cnt++], pair[uu, zz]], f]; r2 = If[f2 === failed, {}, resolve[vv, var[cnt - 1], zz, f2]]; Join[r1, r2]]]; {fromList[subst[var["z"], First[resolve[toList[{a, b}], toList[{c, d}], var["z"], <||>]]]], fromList[subst[var["y"], First[resolve[toList[{a, b}], var["y"], toList[{a, b, c, d}], <||>]]]], ({fromList[subst[var["x"], #]], fromList[subst[var["y"], #]]} &) /@ resolve[var["x"], var["y"], toList[{a, b, c, d}], <||>]}]`
```

$$
\bigl\{\text{fwd},\; \text{bwd},\; \text{splits}\bigr\} = \{\{a,b,c,d\},\{c,d\},\left\{\{\{\},\{a,b,c,d\}\},\{\{a\},\{b,c,d\}\},\left(
\begin{array}{cc}
 a & b \\
 c & d \\
\end{array}
\right),\{\{a,b,c\},\{d\}\},\{\{a,b,c,d\},\{\}\}\right\}\}
$$

## Exercises {#sec:meta-exercises}

{{< thm kind="exercise" note="Exercise 4.44 — Nondeterministic Eight-Queens Solver" label="ex:meta-eight-queens" >}}
Formulate the classic eight-queens puzzle in the nondeterministic `amb` paradigm: place one queen per column $c \in \{1, \dots, 8\}$ at row $r_c \in \{1, \dots, 8\}$, requiring after each placement that the new queen attacks neither the same row nor either diagonal of any previously placed queen. Verify that exactly $92$ distinct solutions exist and exhibit the lexicographically first solution.
{{< /thm >}}

{{< details summary="Solution" >}}
Extending a partial board `(r_1, ..., r_{c-1})` by choosing $r_c \in \{1, \dots, 8\}$ subject to $r_c \neq r_j$ and $|r_c - r_j| \neq c - j$ for all $j < c$ prunes invalid prefixes immediately, enumerating all $92$ solutions cleanly via list-monad folding.

{{< marginnote >}}Verifying Exercise 4.44: nondeterministic column-by-column 8-queens search confirming $92$ solutions and displaying the lexicographically first valid placement `{1, 5, 8, 6, 3, 7, 2, 4}`.{{< /marginnote >}}

```js
await show`With[{sols = Nest[Function[boards, Catenate[Function[b, With[{c = Length[b] + 1}, Table[If[AllTrue[Range[c - 1], Function[j, b[[j]] != r && Abs[b[[j]] - r] != c - j]], {Append[b, r]}, {}], {r, 1, 8}] // Catenate]] /@ boards]], {{}}, 8]}, {Length[sols], First[sols]}]`
```

$$
\bigl\{\#\text{Queens}_8,\; q_{\text{first}}\bigr\} = \{92,\{1,5,8,6,3,7,2,4\}\}
$$
{{< /details >}}
