---
title: "Introduction"
weight: 50
label: "ch:intro"
math: true
draft: false
---

`(aux kanren micro)` is a small, fast miniKanren. Its terms are first-order Scheme data, its unifier is first-order unification with an occurs check, and its goals are conjunctions, disjunctions and existentials. In logical terms it runs first-order Horn clauses ({{< xref "sec:horn-micro" "full" >}}). λProlog, the language of Miller and Nadathur’s *Programming with Higher-Order Logic* {{< cite "MillerNadathur2012" >}}, runs a much larger logic. Goals may say “for every new name $x$” and “assuming $D$”, terms may contain λ-binders, and unification works modulo α, β and η. With these three features, programs over syntax with binders (type checkers, evaluators, provers, program transformations) contain no code for renaming, fresh names or capture-avoiding substitution, because the logic does that work.

This document asks what it would take to give `(aux kanren micro)` the same power, and it ends with a concrete answer: a module, `(aux kanren lambda)`, prototyped, tested, benchmarked, and merged into `aux`. This chapter says what the document is for ({{< xref "sec:intro-goal" "full" >}}), runs one example through the whole story ({{< xref "sec:intro-brief" "full" >}}), maps the chapters ({{< xref "sec:intro-map" "full" >}}), proposes three ways to read them ({{< xref "sec:intro-paths" "full" >}}), and fixes the conventions ({{< xref "sec:intro-conventions" "full" >}}).

## What this document is for {#sec:intro-goal}

{{< paragraph "The goal." />}} The goal is to bring three ideas of λProlog into `(aux kanren micro)`:

1. **hereditary Harrop goals**, that is the universal goal $\forall x\,G$ (`pi x\ G`, proved with a new scoped constant) and the hypothetical goal $D\supset G$ (`D => G`, proved with the program temporarily extended by the clause $D$);
2. **λ-tree syntax**: object-level binders represented by meta-level λ-abstractions, so that α-equivalence is built in and object-level substitution is meta-level β-reduction;
3. **higher-order pattern unification** ($L_\lambda$): unification of λ-terms restricted to the fragment where it is decidable and has most general unifiers, with the other equations delayed.

The three are not independent. `pi` is what lets a program walk under a λ-binder, and pattern unification is what lets it build a λ-term back. The book’s programs use all three together.

{{< paragraph "The sources." />}} There are two. The first is the book itself, which Part I summarizes chapter by chapter, with its core examples run on `(aux kanren micro)` wherever that is possible today. The second is the miniKanren literature on these features, which Part II surveys. Its center is Ma and Friedman’s *A New Higher-order Unification Algorithm for λKanren* {{< cite "MaFriedman2021" >}}, read together with its predecessor λKanren {{< cite "MaLuFriedman2020" >}}, nominal unification and αKanren {{< cite "UrbanPittsGabbay2004,ByrdFriedman2007" >}}, the eigenvariable and negation work {{< cite "HemannByrdFriedman2013,Moiseenko2019,JinEtAl2021" >}}, and the techniques of real λProlog systems: universe levels {{< cite "NadathurJayaramanKwon1995" >}}, Miller’s and Nipkow’s pattern unification {{< cite "Miller1991,Nipkow1993" >}}, delayed equations {{< cite "DowekHardinKirchnerPfenning1996" >}}, Teyjus {{< cite "NadathurLinnell2005" >}} and ELPI {{< cite "DunchevEtAl2015" >}}.

{{< paragraph "The outcome." />}} Part III is a proposal in two pieces, now merged.

- A **generic extension protocol** in `(aux kanren micro)` (commit `26b4708`, $+286/{-}65$ lines, comments included, and $+31/{-}9$ in `d501822`). The state gains one slot that `(aux kanren micro)` never reads, and a registry of hooks opens the points that are closed in `(aux kanren micro)`’s core: the unifier’s structural clause, the occurs check, the step after each `=°`, the disequality, type and absento stores, and reification. Nothing in the edit mentions λ, levels or clauses.
- A **client module**, `(aux kanren lambda)`, `src/aux.kanren.lambda.scm`, 1427 lines, which registers one extension. It provides λ-terms (`ƛ`, `@`), the goals `∀°` and `⊃°` with `define-dynamic-relation`, and $L_\lambda$ unification with universe levels and delayed non-patterns. Through the hooks it also makes `(aux kanren micro)`’s own `≠°`, `absent°`, `symbol°` and `number°` λ-aware; it exports no second version of them.

The design was not chosen on paper. Three prototypes were built: one that leaves `(aux kanren micro)` untouched, one with a hook protocol, one with λ-terms native in the core. They were compared by three reviews, on engineering, on fidelity to the book and on pedagogy. The hook design, ranked first by two of the three, became the base, and about twenty grafts proposed from the other two were each adopted or explicitly declined. Three adversarial review rounds then attacked the result and sent thirteen, eight and twelve reports. All were real. Every defect but one was fixed and pinned by a regression case{{< sidenote >}}A cost reported by the third round among them.{{< /sidenote >}}; the exception, the cost of the scope check on first-order search once a `∀°` has run, reported by the second round, is measured and documented as a limitation. The prototype, frozen at commit `f84cf9c` in `doc/hol-kanren/prototype/`, was then ported onto a `(aux kanren micro)` that had changed under it and merged in five commits, whose reviews found and fixed more defects ({{< xref "sec:roadmap-bugs" "full" >}}). The merged suite has 93 cases with 421 hand-written assertions, plus 6 cases that pin the known limits, and `(aux kanren micro)`’s own 187 cases pass unchanged, with and without the module loaded: with the protocol’s 6, 479 cases, no failures. The protocol costs 0–2.2% on first-order search when no extension is loaded, and 1 ms more on three rows of about 30 ms. The module and its suites are `src/aux.kanren.lambda.scm` and `src/test/microkanren-lambda*.scm`.

## The whole story in brief {#sec:intro-brief}

This section follows one program from the book through the whole document: type inference for the untyped λ-calculus [MN p. 190–191]. It is two clauses of λProlog, and it uses every feature at once.

### The program, twice

Object-level λ-terms are built with two constructors, `app` for application and `abs` for abstraction. `abs` takes a *meta-level* abstraction: the identity is `abs x\ x`. Types are built with `arr`. The relation `typeof M T` says that term `M` has type `T`:

```prolog {.fullwidth}
typeof (app M N) A :- typeof M (arr B A), typeof N B.
typeof (abs M) (arr A B) :- pi x\ typeof x A => typeof (M x) B.
```

The second clause reads: “to type `abs M`, take a new constant `x`, assume that `x` has type `A`, and type the body `(M x)` with `B`”. There is no clause for variables and no context argument. The hypothesis `typeof x A` *is* the context, and it disappears when the proof of the body is over. In the proposed module the same program reads:

```scheme {.fullwidth}
(define-dynamic-relation (typeof° m t)
  (cond°
    ((fresh° (M N B) (=° m `(app ,M ,N)) (typeof° M `(arr ,B ,t)) (typeof° N B)))
    ((fresh° (R A B) (=° m `(abs ,R)) (=° t `(arr ,A ,B))
       (∀° (x) (⊃° ((typeof° x A)) (typeof° (@ R x) B)))))))
```

The dictionary is short. `pi x\ G` is `(∀° (x) G)`, `D => G` is `(⊃° (D) G)`, the application `(M x)` of a logic variable is `(@ R x)`, and `x\ t` is `(ƛ (x) t)`. The relation is made by `define-dynamic-relation` instead of `define-relation` because it receives hypotheses. The first-order structure (`abs`, `app`, `arr`) stays ordinary Scheme data, as everywhere in `(aux kanren micro)`.

### Running it forwards

The book types the identity and fails on self-application [MN p. 191]:

```prolog {.fullwidth}
?- typeof (abs x\x) Ty.          Ty = arr T1 T1
?- typeof (abs x\ app x x) Ty.   no
```

The module gives the same answers. `°->list/datum` lists the answers as plain data, and `α` is a variable that the answer leaves unbound:

```scheme {.fullwidth}
(°->list/datum (fresh° (q) (typeof° `(abs ,(ƛ (x) x)) q)))
(°->list/datum (fresh° (q) (typeof° `(abs ,(ƛ (x) `(app ,x ,x))) q)))
```

```text {.fullwidth}
((arr α α))
()
```

Two rules of the book’s proof search are at work, GENERIC for $\forall$ and AUGMENT for $\supset$ ({{< xref "sec:hh-rules" "full" >}}). In the sequent $\Sigma; \mathcal{P} \longrightarrow G$, $\Sigma$ is the signature, the constants in scope, and $\mathcal{P}$ is the program:

$$
\dfrac{\Sigma\cup\{c\}; \mathcal{P} \longrightarrow G[c/x]}{\Sigma; \mathcal{P} \longrightarrow \forall x\,G}\;\text{\small GENERIC}
\quad (c\notin\Sigma)
\qquad\qquad
\dfrac{\Sigma; \mathcal{P}\cup\{D\} \longrightarrow G}{\Sigma; \mathcal{P} \longrightarrow D\supset G}\;\text{\small AUGMENT}
$$

Read bottom-up, GENERIC proves a universal goal by inventing a constant, and AUGMENT proves an implication by assuming its antecedent. Both changes are local: they hold for the proof of the premise only.

{{< thm kind="tutorial" note="What happens to the state while `typeof°` types λx.x" >}}

Write $d$ for the current *depth*, the number of enclosing `∀°`, and $\Gamma$ for the assumed clauses. Both live in the search state, in the slot that the protocol adds; the substitution is `(aux kanren micro)`’s, as before. Each row of the table below is one step towards the first answer, and two of them carry the ideas. At step 5, $R$ is already bound to $\lambda x.\, x$, so `(@ R c)` reduces by β to $c$ itself: object-level substitution is meta-level β. At step 6 the dynamic relation tries its hypotheses first, most recent first, and then its two static clauses, which both fail on $c$, since an eigenvariable is neither an `app` nor an `abs`. The hypothesis `typeof° c A` mentions the variable $A$ of the enclosing clause, and $A$ is *shared*, not renamed. That is how typing the body tells the outer goal what $A$ is ({{< xref "sec:hh-link" "full" >}}).

|   | goal | $d$ | effect |
|--:|------|:---:|--------|
| 1 | `typeof° (abs (ƛ (x) x)) q` | 0 | the `app` clause fails; the `abs` clause applies |
| 2 | `(abs R) = (abs (ƛ (x) x))` | 0 | first-order: $R := \lambda x.\, x$, `q := (arr A B)` |
| 3 | `∀° (x)` | 1 | a new eigenvariable $c$, of level 1 |
| 4 | `⊃° ((typeof° c A))` | 1 | $\Gamma = \{$`typeof° c A`$\}$ |
| 5 | `typeof° (@ R c) B` | 1 | `(@ R c)` head-normalizes by β to $c$ |
| 6 | backchain on the hypothesis | 1 | `typeof° c A = typeof° c B`: $A$, $B$ unified |
| 7 | answer leaves `⊃°` and `∀°` | 0 | $\Gamma=\emptyset$; `q = (arr A A)`, printed `(arr α α)` |

Self-application fails at the same step. For `(abs (ƛ (x) (app x x)))`, the body needs `typeof° c (arr B′ B)` and `typeof° c B′`, so the hypothesis forces $A =$ `(arr B′ B)` and $A = B'$: first-order unification fails on its occurs check, as in the book.

{{< /thm >}}

The book explains this program in {{< xref "sec:lambdatree-typeof" "full" >}}; {{< xref "sec:module-typeof" "full" >}} traces it again at the level of the module’s state, and {{< xref "sec:examples-typeof" "full" >}} runs it on the book’s whole session, the combinator S included.

### Running it backwards

Ask instead for terms of type $i\to i$. λProlog’s depth-first search loops on this query, because it tries the `app` clause first and descends forever. The interleaving search of `(aux kanren micro)` does not:

```scheme {.fullwidth}
(°->list/datum (take° 3 (fresh° (q) (typeof° q '(arr i i)))))
```

```text {.fullwidth}
((abs (ƛ (x) x))
 (abs (ƛ (x) (app (abs (ƛ (x1) x1)) x)))
 (abs (ƛ (x) (app (abs (ƛ (x1) x)) x))))
```

The second answer is $\lambda x.\,(\lambda x_1.x_1)\,x$. The printer renames the inner binder to `x1`, apart from the outer one. The first answer is the instructive one. Now $R$ is unknown when step 5 is reached, so backchaining on the hypothesis must solve the equation $R\,c \doteq c$, where $R$ was created outside the `∀°` and $c$ inside it. That is a *higher-order* unification problem, and it is one of the easy ones.

{{< definition note="Levels and patterns" label="def:intro-levels" >}}

Every logic variable $X$ has a *level* $\ell(X)$, the depth at which it was created. Every eigenvariable $c$ has the level $\ell(c)$ of the `∀°` that made it, one more than the depth outside.

1. *Scope check.* A binding $X := t$, made by any `=°`, is accepted only if every eigenvariable $c$ in $t$ has $\ell(c)\le\ell(X)$. Each unbound variable $Y$ of $t$ with $\ell(Y)>\ell(X)$ is then *lowered*: replaced by a new variable of level $\ell(X)$ or, when $Y$ occurs applied, *pruned* of the arguments that $X$ may not see.
2. *Pattern.* An application $F\,a_1\dots a_n$ of an unbound variable $F$ is a *pattern* when its arguments, after head normalization, are distinct eigenvariables, each with $\ell(a_i)>\ell(F)$.

The full rule, including the cases that must wait for a later binding, is in {{< xref "sec:module-unif" "full" >}}.

{{< /definition >}}

The first condition is the *scope check*. It is the operational content of the order of quantifiers in $\exists R\,\forall c$: $R$ was chosen before $c$ existed, so its value cannot mention $c$ ({{< xref "sec:hh-scope" "full" >}} and {{< xref "sec:lambda-unifprob" "full" >}}). Levels replace the book’s explicit quantifier prefix, as Teyjus does {{< cite "NadathurJayaramanKwon1995" >}}. The second condition defines Miller’s fragment $L_\lambda$, in which unification is decidable and has most general unifiers {{< cite "Miller1991" >}} ({{< xref "sec:hounif-llambda" "full" >}}).

{{< example note="Scope and patterns" label="ex:intro-scope" >}}

Here $\ell(R)=0$ and $\ell(c)=1$. The equation $R\doteq c$ violates the scope check and fails. The equation $R\,c\doteq c$ is a pattern: abstracting $c$ out of the right-hand side gives the most general unifier $R := \lambda x.\, x$. In the module, with `q` in the role of $R$:

```scheme {.fullwidth}
(°->list #f (fresh° (q) (∀° (x) (=° q x))))
(°->list/datum (fresh° (q) (∀° (x) (=° (@ q x) x))))
```

```text {.fullwidth}
()
((ƛ (x) x))
```

The first is the book’s `sigma x\ pi y\ x = y`, which is not provable [MN p. 85]: no single term equals every new constant.

{{< /example >}}

The other two answers of the backwards run come from the `app` clause under the binder: the body `(@ R c)` must unify with `(app M N)`, where $M$ and $N$ were created inside the `∀°`, at level 1. Variable elimination ({{< xref "sec:hounif-algo" "full" >}}) builds $R := \lambda y.\, \mathtt{(app\ (M'\ y)\ (N'\ y))}$ and *lowers* $M$ and $N$ to new variables $M'$, $N'$ of level 0, applied to $c$: $M := M'\,c$, $N := N'\,c$. Scheme code built none of these λ-terms; unification did.

{{< paragraph "When an equation is not a pattern." />}} Some equations have no most general unifier. The book’s $\forall x.\,F\,x\,x\doteq x$ [MN p. 208] has two incomparable solutions, $\lambda a.\, \lambda b.\, a$ and $\lambda a.\, \lambda b.\, b$, and $F\,x\,x$ is not a pattern, since its arguments repeat. The module does what Teyjus does, “dynamic $L_\lambda$” ({{< xref "sec:hounif-dynamic" "full" >}}): it suspends the equation, retries it after every later binding, which may have turned it into a pattern, and reports it in the answer if it is still there at the end. Under `°->pretty`, which prints constraints in the style of αKanren, the residual equation is closed over $x$ when it leaves the scope of the `∀°`. A later binding decides it:

```scheme {.fullwidth}
(°->pretty (fresh° (q) (∀° (x) (=° (@ q x x) x))))
(°->list/datum (fresh° (q) (∀° (x) (=° (@ q x x) x)) (=° q (ƛ (a b) b))))
```

```text {.fullwidth}
((α : (= (ƛ (x) (@ α x x)) (ƛ (x) x))))
((ƛ (a b) b))
```

### What the engine had to learn

None of the above runs on today’s `(aux kanren micro)`. {{< xref "tab:intro-concepts" "full" >}} lists what the example needed, where the book explains it, and where this document builds it.

{{< table type="fullwidth" label="tab:intro-concepts" caption="The running example, concept by concept." >}}

| concept | in the example | theory / in the module |
|---------|----------------|------------------------|
| λ-tree syntax, α-equivalence | `(abs (ƛ (x) x))`, binders printed apart | {{< xref "ch:lambdatree" "full" >}} / {{< xref "ch:module" "full" >}} |
| β-reduction, application | `(@ R x)` is `x` once `R := (ƛ (x) x)` | {{< xref "ch:lambda" "full" >}} / {{< xref "ch:module" "full" >}} |
| GENERIC, eigenvariables | `(∀° (x) …)` | {{< xref "ch:hh" "full" >}} / {{< xref "ch:design" "full" >}} and {{< xref "ch:module" "full" >}} |
| AUGMENT, dynamic relations | `(⊃° ((typeof° x A)) …)` | {{< xref "ch:hh" "full" >}} / {{< xref "ch:module" "full" >}} |
| scope check and levels | `R = x` fails | {{< xref "ch:hh" "full" >}} and {{< xref "ch:hounif" "full" >}} / {{< xref "ch:module" "full" >}} |
| pattern unification | `R x = x` gives `R := λx.x` | {{< xref "ch:hounif" "full" >}} / {{< xref "ch:module" "full" >}} |
| dynamic $L_\lambda$, residuals | `F x x = x` waits | {{< xref "ch:hounif" "full" >}} / {{< xref "ch:module" "full" >}} |
| interleaving search | typing backwards terminates | {{< xref "ch:horn" "full" >}} / {{< xref "ch:micro" "full" >}} |

{{< /table >}}

The state of `(aux kanren micro)` has a fixed set of fields, and its unifier, walks and reifier are closed ({{< xref "sec:micro-ext" "full" >}}). The proposal opens them once, generically, and puts everything λ-specific in a client module. In the state’s new slot the module keeps the depth, the level of each variable, the assumed clauses $\Gamma$, the suspended constraints (equations, and types or absentos on flexible terms), and the disequalities that involve λ-terms or eigenvariables. Through the hooks it receives every unification problem that contains one of its terms, it checks the scope of the bindings that `=°` makes, and it takes part in printing. Because the hooks sit inside `(aux kanren micro)`’s own `=°`, every relation built on `=°`, such as `(aux kanren micro)`’s `cons°` or the user’s own, respects the scope of `∀°` with no change. A prototype that wrapped `(aux kanren micro)` from the outside instead let eigenvariables escape through exactly such relations ({{< xref "ch:design" "full" >}}).

{{< thm kind="kanren" note="Why not just use Scheme closures?" >}}

A Scheme procedure can stand for a binder as long as it is only *called*: `mappred` and continuation passing work on today’s `(aux kanren micro)` ({{< xref "sec:hoprog-free" "full" >}}). The backwards run above needs more: unification must look *inside* the abstraction, compare it modulo α, and build one. A closure can do none of these, so `ƛ` builds a data structure, a locally nameless term whose binders are de Bruijn indices {{< cite "deBruijn1972,Chargueraud2012" >}}, which prints with the user’s names.

{{< /thm >}}

{{< thm kind="pitfall" note="Hypotheses need a dynamic relation" >}}

In λProlog every predicate can receive clauses through `=>`. In the module only a relation made by `define-dynamic-relation` can, because a relation made by `define-relation` is a closed Scheme procedure. Assuming a clause for it is an error, not a silent no-op:

```scheme
(define-relation (static° x) (=° x 1))
(define-dynamic-relation (dynamic° x) (=° x 1))
(°->list/datum (fresh° (q) (⊃° ((static° 2)) (static° q))))   ; an error
(°->list/datum (fresh° (q) (⊃° ((dynamic° 2)) (dynamic° q))))
```

```text
Error: (⊃°) not a dynamic relation, see define-dynamic-relation: #<procedure (static° x)>
(2 1)
```

The first line is what `csi` prints for the error, which stops the script; the last query was run on its own. In the second answer the hypothesis comes first, then the static clause, as in the book [MN p. 78].

{{< /thm >}}

## Map of the document {#sec:intro-map}

The document has three parts and two appendices. Part I follows the book, Part II the literature, and Part III builds the proposal.

### Part I: the book {.unnumbered}

{{< paragraph >}}{{< xref "ch:horn" "full" >}}, Logic programming as proof search.{{< /paragraph >}} The book’s Introduction and Chapters 1–2: typed first-order terms, first-order unification, the search semantics of goals, and backchaining on Horn clauses (*fohc*). It establishes that pure miniKanren *is* *fohc* without types and with an interleaving search, and it shows where the interleaving finds answers that depth-first search misses.

{{< paragraph >}}{{< xref "ch:hh" "full" >}}, Hereditary Harrop formulas.{{< /paragraph >}} Chapter 3 of the book: AUGMENT and GENERIC, hypothetical reasoning on a course database, scoped constants, why $\exists\forall$ and $\forall\exists$ differ, and how assumed clauses share variables with their context. The logic is intuitionistic, indeed minimal, not classical. Its last section lists what $\forall$ and $\supset$ ask of a miniKanren: the program context must live in the search state, and scoped constants need a scope check.

{{< paragraph >}}{{< xref "ch:lambda" "full" >}}, Typed λ-terms and unification problems.{{< /paragraph >}} Chapter 4: simply typed λ-terms, conversion by α, β and η as the equality of the logic, normal forms, unification problems as quantified formulas, raising, and why higher-order unification is undecidable (Post’s correspondence problem, Hilbert’s tenth problem).

{{< paragraph >}}{{< xref "ch:hoprog" "full" >}}, Higher-order programming.{{< /paragraph >}} Chapters 5–6: rigid and flexible atoms, the languages *hohc* and *hohh*, predicate variables (`mappred`, folds, continuation passing), function variables solved by unification (functional difference lists), and modules as logic. It sorts the book’s programs into those that run on today’s `(aux kanren micro)` (they only *call* a predicate) and those that need λ-terms (they look *inside* one).

{{< paragraph >}}{{< xref "ch:lambdatree" "full" >}}, λ-tree syntax.{{< /paragraph >}} Chapter 7, the chapter that motivates the proposal: object-level binders as meta-level abstractions, substitution as β, the *mobility* of binders (term-level λ, then `pi`, then an eigenvariable), and the book’s programs over λ-terms and formulas: evaluators, type inference, de Bruijn translation, normal forms, prenex forms, copy clauses, and substitution run backwards. It ends with the $L_\lambda$ subset.

{{< paragraph >}}{{< xref "ch:hounif" "full" >}}, Unification of λ-terms and higher-order patterns.{{< /paragraph >}} Chapter 8: Huet’s procedure and its matching trees, the pattern fragment, the pattern unification algorithm as one walk of variable elimination (inversion, pruning, occurs and scope checks), traces of the book’s examples, Nipkow’s de Bruijn algorithm with a running Scheme transliteration, and the pragmatics of real systems: universe levels in place of raising, and delayed non-patterns.

{{< paragraph >}}{{< xref "ch:apps" "full" >}}, Applications.{{< /paragraph >}} Chapters 9–11: provers for intuitionistic and classical logic, natural deduction with proof terms, tactics, typing and evaluation of functional programs, partial evaluation, CPS conversion, and the π-calculus. For each application it records which of $\forall$, $\supset$ and λ-term unification it needs, and which parts run on `(aux kanren micro)` today.

### Part II: the literature {.unnumbered}

{{< paragraph >}}{{< xref "ch:lkanren" "full" >}}, Higher-order miniKanren.{{< /paragraph >}} Ma and Friedman 2021 in full: grafting versus substitution, binder merging and its “true = false” hazard, static closures, and a critical assessment with three counter-examples. Then λKanren 2020, nominal unification and αKanren, eigenvariables and negation inside miniKanren, and the implementation techniques of Miller, Nipkow, Dowek et al., Nadathur et al., Teyjus, ELPI and Makam. It ends with a comparison of the design options ({{< xref "sec:lkanren-compare" "full" >}}) and deliberately does not choose.

### Part III: the proposal {.unnumbered}

{{< paragraph >}}{{< xref "ch:micro" "full" >}}, Anatomy of `(aux kanren micro)`.{{< /paragraph >}} The engine’s first-order core, on `master` after the merge (commit `c0ff08c`): terms and variables, the state with its records of the variables, the walk, unification and its spared occurs check, the stores D (disequalities), A (type tags) and T (absento), the interleaving search, reification and aggregation. It closes with what the core leaves open to extension and what it closes, and with three tricks that need no edit (including working AUGMENT and GENERIC prototypes) together with their limits.

{{< paragraph >}}{{< xref "ch:design" "full" >}}: requirements, design space, protocol.{{< /paragraph >}} The nine acceptance items A1–A9 collected from Parts I and II (the scope of $\forall$ at every binding, AUGMENT with the book’s clause order, type inference, λ-tree syntax, $L_\lambda$ with delay, λProlog’s answers where Ma and Friedman differ, the book’s programs, `(aux kanren micro)`’s stores on λ-terms, and `(aux kanren micro)`’s own suites unchanged). Then the design space, the four meanings of `=°` on λ-terms left open by {{< xref "sec:lkanren-compare" "full" >}}, of which pattern unification with levels is retained; the three prototypes (a layer on top of `(aux kanren micro)`, hooks in `(aux kanren micro)`, a native engine) and the three reviews that ranked them; and the extension protocol that came out of it, as merged: the state’s slot `X`, the registry, the fourteen hooks with their contracts and call sites, the invariants every client must keep, what changed from the prototype’s patch, and its cost. It ends with the history of the adversarial review rounds.

{{< paragraph >}}{{< xref "ch:module" "full" >}}: the module.{{< /paragraph >}} `(aux kanren lambda)` in detail: locally nameless terms built by `ƛ` and `@`; the extension’s state (depth, levels, $\Gamma$, suspended constraints, λ-disequalities), copied and never mutated; the unification rules with variable elimination, the eager scope check, the fast paths and the wake-up loop, with worked traces; `∀°` and `⊃°`, including the discharge of constraints at the exit of a scope and backchaining in `define-dynamic-relation`; disequality, absento and types on λ-terms; reification; and the API reference.

{{< paragraph >}}{{< xref "ch:examples" "full" >}}: the book’s examples in the module.{{< /paragraph >}} The core programs of Part I, each beside its λProlog original and with its actual output: α, β and shadowing; the scope of eigenvariables; the course database, jars and bugs, and reverse with assumed clauses; type inference; call-by-name evaluation, copy and substitution, existential generalization; de Bruijn translation and prenex forms; `mappred` and palindromes with functional difference lists; Fischer’s CPS transformation; and the unification examples of the book’s Chapter 8 one by one. It also runs Ma and Friedman’s queries and explains each difference, and closes with a table of all the examples.

{{< paragraph >}}{{< xref "ch:roadmap" "full" >}}: tests, limitations, performance, the merge.{{< /paragraph >}} How the module is tested (three layers of tests, and `(aux kanren micro)`’s suites run twice); nine documented limitations and deviations from λProlog, each pinned by a test (among them: only dynamic relations take hypotheses, terms are untyped, non-patterns are suspended and never enumerated, answers come in `(aux kanren micro)`’s interleaving order); the performance measurements of the merged tree; the merge as it was done, in five commits, with what changed against the prototype, the defects it found and fixed, the whole test and what stays open; six later work items; and ten questions only the maintainer of `aux` can answer.

### Appendices {.unnumbered}

{{< paragraph >}}{{< xref "app:rules" "full" >}}, Reference card.{{< /paragraph >}} The formal rules on a few pages: λProlog syntax and its logical reading, the goal and clause grammars, uniform proofs, typing, λ-conversion, raising, first-order unification, Huet’s procedure, pattern unification and universe levels, each with its page in the book.

{{< paragraph >}}{{< xref "app:glossary" "full" >}}, Glossary.{{< /paragraph >}} The vocabulary of the three communities (proof theory, unification, miniKanren) in one alphabetical list, with pointers to the chapters and to the book, and a bridge between their names for the same idea.

## Reading paths {#sec:intro-paths}

The chapters are written to be read in order, but they need not be. {{< xref "tab:intro-paths" "full" >}} summarizes the three paths below; page counts are approximate.

{{< paragraph "The fast path." />}} The minimum to understand the proposal, about 45 pages before {{< xref "ch:design" "full" >}} and {{< xref "ch:module" "full" >}}:

1. {{< xref "sec:intro-brief" "full" >}} of this chapter (4 pages);
2. the two rules, the scope condition, and how quantification links goals and clauses: {{< xref "sec:hh-rules" "full" >}}, {{< xref "sec:hh-scope" "full" >}} and {{< xref "sec:hh-link" "full" >}} (5 pages);
3. λ-tree syntax: {{< xref "sec:lambdatree-encoding" "full" >}}, {{< xref "sec:lambdatree-beta" "full" >}}, {{< xref "sec:lambdatree-mobility" "full" >}} and {{< xref "sec:lambdatree-typeof" "full" >}} (9 pages);
4. what rigid and flexible terms and the normal form of a unification problem are: {{< xref "sec:hounif-intro" "full" >}} and {{< xref "sec:hounif-problems" "full" >}} (the introduction says enough about imitation and projection to skip {{< xref "sec:hounif-huet" "full" >}}); then patterns, their unification, the worked traces and what real systems do: {{< xref "sec:hounif-llambda" "full" >}}, {{< xref "sec:hounif-algo" "full" >}}, {{< xref "sec:hounif-traces" "full" >}} and {{< xref "sec:hounif-pragmatics" "full" >}} (13 pages in all);
5. the options: {{< xref "sec:lkanren-compare" "full" >}} and {{< xref "sec:lkanren-summary" "full" >}} (3 pages; the summary defines each term the comparison uses);
6. the engine’s state, its constraint stores and its extension points: {{< xref "sec:micro-state" "full" >}}, {{< xref "sec:micro-stores" "full" >}} and {{< xref "sec:micro-ext" "full" >}} (11 pages; skip {{< xref "sec:micro-stores" "full" >}} if you know micro’s D/A/T chain);
7. then {{< xref "ch:design" "full" >}} and {{< xref "ch:module" "full" >}} (about 60 pages), the limitations in {{< xref "sec:roadmap-limits" "full" >}}, and the merge in {{< xref "sec:roadmap-merge" "full" >}} (5 pages), which says what each commit brought and what stays open.

{{< paragraph "The λProlog path." />}} Part I alone, {{< xref "ch:horn" "full" >}} to {{< xref "ch:apps" "full" >}}, about 185 pages, is a self-contained reading of the book. The *Kanren angle* boxes can be skipped. {{< xref "app:rules" "full" >}} serves as a reference card along the way.

{{< paragraph "The implementer path." />}} For whoever will merge or extend the code: {{< xref "ch:hounif" "full" >}} (the algorithm), {{< xref "ch:micro" "full" >}} (the engine), {{< xref "ch:design" "full" >}} (the protocol), {{< xref "ch:module" "full" >}} (the module), and {{< xref "ch:roadmap" "full" >}} (tests, costs, the merge), about 135 pages, with {{< xref "sec:rules-pattern" "full" >}} and {{< xref "sec:rules-levels" "full" >}} at hand. {{< xref "ch:examples" "full" >}} then serves as a set of worked tests.

{{< table label="tab:intro-paths" caption="Three reading paths. A filled bullet means read in full, a hollow one read the sections named in the text. Pages are those of this document." captionpos="top" >}}

| chapter | pages | fast | λProlog | implementer |
|---------|------:|:----:|:-------:|:-----------:|
| {{< xref "ch:intro" "full" >}}, Introduction | 12 | $\circ$ | $\bullet$ | $\bullet$ |
| {{< xref "ch:horn" "full" >}}, proof search | 28 | | $\bullet$ | |
| {{< xref "ch:hh" "full" >}}, hereditary Harrop | 24 | $\circ$ | $\bullet$ | |
| {{< xref "ch:lambda" "full" >}}, λ-terms | 22 | | $\bullet$ | |
| {{< xref "ch:hoprog" "full" >}}, higher-order programming | 30 | | $\bullet$ | |
| {{< xref "ch:lambdatree" "full" >}}, λ-tree syntax | 30 | $\circ$ | $\bullet$ | |
| {{< xref "ch:hounif" "full" >}}, pattern unification | 24 | $\circ$ | $\bullet$ | $\bullet$ |
| {{< xref "ch:apps" "full" >}}, applications | 28 | | $\bullet$ | |
| {{< xref "ch:lkanren" "full" >}}, the literature | 30 | $\circ$ | | |
| {{< xref "ch:micro" "full" >}}, the engine | 24 | $\circ$ | | $\bullet$ |
| {{< xref "ch:design" "full" >}}, design and protocol | 30 | $\bullet$ | | $\bullet$ |
| {{< xref "ch:module" "full" >}}, the module | 32 | $\bullet$ | | $\bullet$ |
| {{< xref "ch:examples" "full" >}}, the examples | 28 | | | $\bullet$ |
| {{< xref "ch:roadmap" "full" >}}, limits, costs, the merge | 24 | $\circ$ | | $\bullet$ |
| {{< xref "app:rules" "full" >}}, reference card | 12 | | $\circ$ | $\circ$ |

{{< /table >}}

## Conventions {#sec:intro-conventions}

{{< paragraph "Boxes." />}} Three kinds of box interrupt the text, and each can be skipped on a first reading. A **Tutorial** box walks through a computation step by step: a trace of unification, of a $\forall$ or $\supset$ step, of the changes of a state (see the box in {{< xref "sec:intro-brief" "full" >}}). A **Kanren angle** box says how a concept maps to `(aux kanren micro)`, what runs there today, and what the proposal changes. A **Pitfall** box marks a trap: one the book stresses, or one that a Scheme programmer is likely to fall into.

{{< paragraph "Code." />}} Three environments, told apart by the color of the rule on their left:

```prolog {.fullwidth}
typeof (abs M) (arr A B) :- pi x\ typeof x A => typeof (M x) B.   % λProlog
```

```scheme {.fullwidth}
(°->list/datum (fresh° (q) (typeof° `(abs ,(ƛ (x) x)) q)))       ; aux Scheme
```

```text {.fullwidth}
((arr α α))
```

The last one, `answers`, is always the *actual output* of a run of the Scheme code above it, pasted verbatim, never written by hand. Inline, `pi x\ G` is λProlog and `(∀° (x) g)` is Scheme. Answers come in three forms. `°->list/datum` gives plain data, comparable with `equal?`. `°->list #f` gives `(aux kanren micro)`’s own form, a closed λ-expression whose parameters are the answer’s unbound variables, such as `(λ () (ƛ (x) x))`. `°->pretty`, from `(aux kanren micro show)`, gives the αKanren-style view with constraints, such as `(α : (= …))`. Reified variables print as `α`, `β`, `γ`; a working variable that a constraint keeps prints as `_3`. Names follow `aux`: goals end in `°`, their applicative forms in `ª`, term constructors carry no suffix (`ƛ`, `@`), and internals carry the prefix `μkanren-`.

{{< paragraph "Pages of the book." />}} [MN p. n] refers to the *printed* page $n$ of {{< cite "MillerNadathur2012" >}}, the number at the top of the page, which is the PDF page minus 16.

{{< thm kind="pitfall" note="Two page numberings" >}}

The comments in the module’s files (its header, its test suites, the prototype’s `examples.scm`) cite the book as `p.N` with the *PDF* page. So `p.207` in `examples.scm`, next to the `typeof` queries, is [MN p. 191] here.

{{< /thm >}}

{{< paragraph "Notation." />}} A sequent $\Sigma; \mathcal{P} \longrightarrow G$ asks for a proof of goal $G$ from program $\mathcal{P}$ over signature $\Sigma$. Implication is written $\supset$, as in the book, and $D\supset G$ is `D => G`. The logics are *fohc* and *fohh* (first-order Horn and hereditary Harrop) and *hohc* and *hohh* (their higher-order versions). $L_\lambda$ is the pattern fragment, $=_{\beta\eta}$ is λ-convertibility, $t[s/x]$ substitutes $s$ for $x$ in $t$, and $\doteq$ is an equation to be solved. $\ell(X)$ and $\ell(c)$ are the levels of {{< xref "def:intro-levels" "full" >}}. Logic variables are upper case ($F$, $X$, $R$), eigenvariables lower case ($c$, $x$, $y$). Rules of proof search are set in small capitals ({{< sc "generic" />}}, {{< sc "augment" />}}, {{< sc "backchain" />}}).

{{< paragraph "Where the outputs come from." />}} Snippets in Parts I and II, and in {{< xref "ch:micro" "full" >}}, run on `(aux kanren micro)` alone, with no extension loaded, unless a box says otherwise; some define a small throwaway interpreter first ({{< xref "sec:hh-interp" "full" >}}). In Parts I and II “today’s `(aux kanren micro)`” means `(aux kanren micro)` alone. Those snippets were first run at commit `f53bdcb` of the `aux-lambdakanren` branch; run again on `master` after the merge, at commit `c0ff08c`, they print the same, but for a few `gensym` counters, which the outputs now show as printed there. The outputs of the module, in this chapter and from {{< xref "ch:design" "full" >}} on, come from that same merged tree: `(aux kanren micro)` with its protocol, the show module and `(aux kanren lambda)`. The prototype’s `examples.scm`, run on it, prints its recorded `examples.out` byte for byte. Every snippet was run by `csi` from CHICKEN 6.0.1pre1 (rev `55615603`), as installed; the benchmarks were compiled with `csc -O2 -d1`.{{< marginnote >}}The document was typeset with LuaLaTeX, in Libertinus and Euler.{{< /marginnote >}}

## Summary {#sec:intro-summary}

- The goal is to bring λProlog’s universal and hypothetical goals, λ-tree syntax and higher-order pattern unification into `(aux kanren micro)`, following Miller and Nadathur’s book (Part I) and the miniKanren literature, Ma and Friedman 2021 first (Part II).
- The outcome (Part III) is a generic extension protocol in `(aux kanren micro)` plus the client module `(aux kanren lambda)`, merged into `aux` in five commits. Three prototypes were compared by three reviews, three adversarial rounds hardened the result, and the merge’s own reviews fixed more defects: 99 λ cases and `(aux kanren micro)`’s 187 cases, run with and without the module, pass, and the protocol costs 0–2.2% on first-order search (1 ms more on three rows of about 30 ms).
- The running example is `typeof`. `∀°` gives the body an eigenvariable one level deeper, and `⊃°` assumes its type. Backchaining on that hypothesis unifies the types, and the assumption disappears with the answer.
- Run backwards, the same program needs $R\,c\doteq c$: a pattern, solved by $R:=\lambda x.\, x$, while $R\doteq c$ fails the scope check. Non-patterns wait and are reported as residual equations.
- Three reading paths: a fast path of about 45 pages before the design and the module, the λProlog path (Part I), and the implementer path.
- Answers are actual outputs, run on the merged tree; [MN p. n] is a printed page; the comments of the module and of the prototype use PDF pages (printed $+16$).
