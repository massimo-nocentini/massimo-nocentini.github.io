---
title: "Types that mention values"
weight: 10
label: "sec:intro"
math: true
draft: false
---

Pie is the small dependently typed language that accompanies *The Little Typer*{{< cite "littletyper" >}}. In the terms of type theory it is a small intensional Martin-Löf type theory{{< cite "martinlof1975,martinlof1984" >}}: dependent functions and pairs, natural numbers, atoms, lists, vectors, sums, an identity type, the empty and unit types and a single universe, all built in, with no way to declare more ({{< xref "sec:context" "full" >}} lists what it leaves out). Its implementation is a Racket package of about 6700 lines, counting the top-level `.rkt` files and the language reference `pie.scrbl` ({{< xref "tab:files" "full" >}}). We read it side by side with Pie programs that we run, assuming that the reader knows Scheme (closures, environments, an eval/apply interpreter) and miniKanren (relations, modes, unification) but not dependent types.

## What makes a type dependent {#sub:intro-dependent}

We begin with an error. In Scheme, `(car '())` fails only when the program runs. Pie rejects the analogous program, `head-empty.pie`, before it runs.

```scheme
#lang pie
(claim h (-> (Vec Nat 0) Nat))
(define h (λ (es) (head es)))
```

```text
Expected a Vec with add1 at the top of the length, got zero 
  location...:
   head-empty.pie:3:18
```

The type `(Vec Nat 0)` describes lists of natural numbers whose length is exactly zero. `head` requires a vector whose length has `add1` at the top, so the checker sees from the type alone that this vector has no first entry (`typechecker.rkt:506–517`). With the claim `(-> (Vec Nat 1) Nat)` the same definition is accepted, and `(h (vec:: 7 vecnil))` prints `(the Nat 7)` (`head-one.pie`).

`(Vec Nat 0)` is a *dependent type*: a type that contains an expression which is not itself a type, here the number `0`. Other examples are `(Vec Atom 3)`, the vectors of exactly three atoms; `(= Nat (+ 2 2) 4)`, the type of evidence that `(+ 2 2)` and `4` are equal, a statement written as a type; and `(Π ((n Nat)) (Vec Atom n))`, the type of functions that return, given `n`, a vector of length `n`, so that the result type depends on the *value* of the argument. The program `dependent.pie` uses all three. It defines `+` by iteration and `peas` by induction ({{< xref "sec:programs" "full" >}} and {{< xref "sec:motives" "full" >}}); the comments `; (1)` to `; (4)` number the four results.

```scheme
#lang pie
(claim + (-> Nat Nat Nat))
(define + (λ (n m) (iter-Nat n m (λ (k) (add1 k)))))
(the (= Nat (+ 2 2) 4) (same 4)) ; (1)
(Vec Atom (+ 2 2)) ; (2)
(claim peas (Π ((n Nat)) (Vec Atom n)))
(define peas
  (λ (n)
    (ind-Nat n (λ (k) (Vec Atom k)) vecnil
      (λ (n-1 so-far) (vec:: 'pea so-far)))))
(peas 2) ; (3)
(the (Vec Atom (+ 2 2)) (peas 4)) ; (4)
```

```text
(the (= Nat 4 4)
  (same 4))
(the U
  (Vec Atom 4))
(the (Vec Atom 2)
  (vec:: 'pea
    (vec:: 'pea vecnil)))
(the (Vec Atom 4)
  (vec:: 'pea
[…]
```

Every type here is computed. `(same 4)` is evidence for `(= Nat (+ 2 2) 4)` because the checker evaluates `(+ 2 2)` to `4`. The type `(Vec Atom (+ 2 2))` is itself an expression, of type `U` ({{< xref "sub:logic-universe" "full" >}}) and value `(Vec Atom 4)`. The type of `(peas 2)` is `(Vec Atom n)` with `2` put in for `n`, and `(peas 4)` matches the annotation `(Vec Atom (+ 2 2))` only once `(+ 2 2)` has been computed.{{< marginnote >}}With `5` in place of `4` in the claimed equation, the same file stops with the error `The expressions 5 and 4 are not the same Nat` (`same-wrong.pie`; the printer's line breaks removed).{{< /marginnote >}}

This is the theme of the tutorial. To check a term against a dependent type, the checker must evaluate expressions inside types, and some of them are *open*: they mention variables that have no value yet. When Pie checks the step `(λ (n-1 so-far) (vec:: 'pea so-far))` of `peas`, it expects a vector of length `(add1 n-1)`, where `n-1` is bound by the `λ`, and must see `add1` at the top of that length before it accepts `vec::` (`typechecker.rkt:733–747`; {{< xref "sub:motives-indnat" "full" >}} and {{< xref "sub:nbe-idea" "full" >}}).

Types and terms are therefore evaluated by the same machinery, and their values have a single representation. The comment that opens the values section of `basics.rkt:187–199` explains the approach (η-rules come in {{< xref "sec:nbe" "full" >}}):

```racket {linenos=inline,linenostart=187}
;; In order to type check Pie, it is necessary to find the normal
;; forms of expressions and compare them with each other. The normal
;; form of an expression is determined by its type - types that have
;; η-rules (such as Π, Σ, Trivial, and Absurd) impose requirements on
;; the normal form. For instance, every normal function has λ at the
;; top, and every normal pair has cons at the top.

;; Finding normal forms has two steps: first, programs are evaluated,
;; much as they are with the Scheme interpreter at the end of The
;; Little Schemer. Then, these values are "read back" into the syntax
;; of their normal forms. This happens in normalize.rkt. This file
;; defines the values that expressions can have. Structures or symbols
;; that represent values are written in ALL-CAPS.
```

A stuck computation, such as an elimination whose target is a variable with no value, is a value too, called *neutral* ({{< xref "sec:repr" "full" >}}).

## Running Pie {#sub:intro-running}

A Pie program is a file that starts with `#lang pie`. We run every example with Racket 8.15 and the Pie package (`raco pkg install pie`), from the folder that holds the example:

```scheme
racket file.pie
```

A file is a sequence of top-level forms. `claim` gives a name a type, and a later `define` gives it a value, checked against the claimed type ({{< xref "sub:checking-toplevel" "full" >}}). A bare expression is printed as `(the T NF)`, its type `T` and its normal form `NF`, the value written back as syntax. Normal forms unfold definitions and compute even under `λ`, and the printers restore Pie's own spelling, such as `→` for `->` and `5` for a chain of five `add1`s ({{< xref "sec:programs" "full" >}} and {{< xref "sub:checking-printing" "full" >}}).

{{< paragraph "How programs and outputs are quoted." />}} Every example is a file that was run, named in the sentence that introduces it or in small type above it. These files and their outputs are in the folder `examples/` of the document's sources, one subfolder per section. Its `README.md` tells how to install Racket and Pie, and its script `run.sh` runs every example and compares the outputs with the files. Programs are shown whole in this section. From {{< xref "sec:programs" "full" >}} on, program blocks leave out the line `#lang pie`, which locations still count: `loop.pie:3:21` is the second line shown. They also leave out definitions shown earlier when the text says so, and a line […] marks any other forms left out. A short one-line file is quoted inline instead. Outputs, marked by a rule on the left, are copied from the run with three edits only: `context...:` backtrace lines are deleted, absolute file names are shortened to base names, and any other omission is marked […]. Line breaks are the pretty-printer's own. A block quoting a Racket script that calls Pie's modules shows selected calls, so it may start or end partway through the script's output. Statements about other systems (Agda, Rocq, Lean 4, Idris 2) come from their documentation and the literature; nothing was run on them for this tutorial.

Three rules of the top level are easy to trip over. `toplevel.pie` illustrates the first two.

```scheme
#lang pie
Nat
U
(Π ((A U)) (-> A A))
(check-same Nat (add1 (add1 zero)) 2)
'done
```

```text
(the U Nat)
U
(Π ((A U))
 (→ A
   A))
(the Atom 'done)
```

1. A type such as `Nat` has type `U` and prints as `(the U Nat)`. `U` itself, and types with `U` as a component, such as `(List U)` or a Π over `U`, have no type ({{< xref "sub:logic-universe" "full" >}}), so they print as types alone, without `the` ({{< xref "sub:checking-toplevel" "full" >}}).
2. `(check-same T a b)` checks that `a` and `b` are the same `T` (`rep.rkt:50–58`) and prints nothing when it succeeds.
3. The first error ends the file. The loop in `main.rkt:119–159` raises an exception at the first failure (`raise-pie-error`, `pie-err.rkt:25–30`). In `abort.pie` the fourth form is ill-typed.

```scheme
#lang pie
(claim five Nat)
(define five 5)
five
(the Nat 'five)
(add1 five)
```

```text
Expected Nat but given Atom 
  location...:
   abort.pie:5:9
(the Nat 5)
```

`(add1 five)` is never reached. The error appears *before* `(the Nat 5)` because it goes to standard error and the result to standard output, captured in one file. So each error example has a file of its own.

## A map of the implementation {#sub:intro-map}

{{< xref "tab:files" "full" >}} lists the files of the repository. Seven of them (`basics`, `typechecker`, `normalize`, `alpha`, `fresh`, `rep` and `serialization`) are in Typed Racket, and `tests.rkt` in `typed/racket/no-check`, which ignores type annotations. The parser, the `#lang` driver and the printers are plain Racket.

{{< paragraph "Reading the Racket." />}} Excerpts keep the repository's line numbers and use few Typed Racket idioms. `(: f (-> A B))` declares the type of `f`. `match` with quasiquote patterns such as `` `(the ,t ,e) `` takes apart a Core S-expression, binding `t` and `e`. `go-on` is `let*` in an error monad: it stops at the first failed step ({{< xref "sub:repr-perhaps" "full" >}}). `(!! p)` inside a pattern forces a delayed value before matching it against `p` ({{< xref "sub:repr-delay" "full" >}}). `Π-type` is a macro that builds a Π type value whose body is a Racket procedure ({{< xref "sub:repr-values" "full" >}}).

{{< table label="tab:files" caption="The top-level files of the Pie repository. Line counts are from `wc -l`; the nine small modules are `locations`, `pie-err`, `pie-info`, `serialization`, `tooltip`, `interactive-editing`, `slideshow`, `info` and `test-todo-output`. Not counted: the subdirectory `gui`, four Racket files of 1296 lines in all: an editor widget that checks Pie text on slides (used by `slideshow.rkt`), with its styles and printer, and the lexer that colors Pie syntax in DrRacket (loaded at `main.rkt:345`)." >}}
| File | Lines | Role |
|:-----|------:|:-----|
| `basics.rkt` | 665 | Src and Core syntax, values, neutrals, closures, contexts, environments, fresh names, errors |
| `parser.rkt` | 797 | syntax objects to Src |
| `typechecker.rkt` | 897 | elaboration: `is-type`, `synth`, `check`; sameness: `same-type`, `convert`; `claim`/`define` |
| `normalize.rkt` | 753 | call-by-need evaluator, eliminators, read-back |
| `alpha.rkt` | 142 | α-equivalence of Core terms |
| `fresh.rkt` | 126 | fresh variable names |
| `rep.rkt` | 61 | drivers: `norm`, `rep`, `check-same` |
| `main.rkt` | 355 | `#lang pie`: top-level loop, TODO reports, REPL |
| `resugar.rkt` | 173 | Core back to readable Pie syntax |
| `pretty.rkt` | 200 | pretty-printer for terms and error messages |
| `show-goal.rkt` | 70 | layout of TODO goals |
| `tests.rkt` | 1653 | 121 rackunit tests, all of which pass |
| `pie.scrbl` | 543 | the language reference (Scribble) |
| nine small modules | 286 | locations, error structs, tooltips, editor support |
| total | 6721 | |
{{< /table >}}

{{< xref "fig:pipeline" "full" >}} follows an expression through these files. The parser turns the text into Src, a surface syntax in which every node carries its source location (`basics.rkt:59–62`). Elaboration checks the Src and, at the same time, translates it into Core, a smaller syntax without locations or abbreviations (`basics.rkt:138–182`). The evaluator turns Core into a value. Read-back turns the value into Core again, now in normal form, and the printers make that Core readable.

{{< fig src="/images/dependent-types/pie-pipeline.png" type="fullwidth" label="fig:pipeline" >}}The path of an expression through Pie. Solid arrows: the pipeline for a top-level expression, from text to printed normal form. Dashed: conversion. When elaboration must decide whether two types or two values are the same, it reads both back and compares the normal forms with `α-equiv?`.{{< /fig >}}

## How to read this tutorial {#sub:intro-plan}

{{< xref "sec:programs" "full" >}} and {{< xref "sec:motives" "full" >}} use Pie as a programming language, {{< xref "sec:equality" "full" >}}, {{< xref "sec:logic" "full" >}} and {{< xref "sec:todo" "full" >}} prove with it, and {{< xref "sec:repr" "full" >}}, {{< xref "sec:nbe" "full" >}} and {{< xref "sec:checking" "full" >}} read its implementation. {{< xref "sec:context" "full" >}} compares Pie with other systems, gives a recipe for building a checker of this kind and describes a port of Pie to CHICKEN Scheme. A reader mainly interested in the implementation can read {{< xref "sec:programs" "full" >}}, {{< xref "sub:motives-indnat" "full" >}}, {{< xref "sub:equality-same" "full" >}}, {{< xref "sub:equality-defvsprop" "full" >}} and {{< xref "sub:equality-cong" "full" >}}, {{< xref "sub:logic-eta" "full" >}} and {{< xref "sub:logic-universe" "full" >}} and {{< xref "sub:todo-impl" "full" >}} and {{< xref "sub:todo-neutral" "full" >}}, which the implementation sections refer back to, and then go to {{< xref "sec:repr" "full" >}}.

{{< paragraph "Reading a rule." />}} From {{< xref "sub:programs-nat-elims" "full" >}} on we state Pie's typing rules as inference rules: if the premises above the line hold, the conclusion below it holds. Three arrows occur in them. $\Gamma \vdash e \Leftarrow V$, read “$e$ checks against $V$”, is asked with the type $V$ given. $\Gamma \vdash e \Rightarrow A$, read “$e$ synthesizes $A$”, finds the type $A$. And $\rightsquigarrow c$ after a judgment names its output, the Core term $c$ into which the expression is translated ({{< xref "sub:intro-map" "full" >}}). This is the rule for a type annotation `(the T e)`:{{< label "rule:Ann" >}}

$$
\dfrac{\Gamma \vdash T\ \mathsf{type} \rightsquigarrow T' \qquad \Gamma \vdash e \Leftarrow \mathsf{val}(\rho_\Gamma, T') \rightsquigarrow e'}{\Gamma \vdash (\texttt{the}\ T\ e) \Rightarrow T' \rightsquigarrow e'} \; (\text{Ann})
$$

In words: in the context $\Gamma$ of variables in scope and their types, if $T$ is a type that elaborates to the Core type $T'$, and $e$ checks against the value of $T'$ and elaborates to $e'$, then `(the T e)` synthesizes $T'$ and elaborates to $e'$. Here $\mathsf{val}(\rho_\Gamma, T')$ is the value of $T'$ in the environment $\rho_\Gamma$ built from $\Gamma$ (`ctx->env`, `basics.rkt:477–488`).{{< marginnote >}}Pie follows the rules in the appendix of *The Little Typer*{{< cite "littletyper" >}}. Each judgment function in `typechecker.rkt` is headed by a comment that names its judgment form (lines 89, 198, 656, 780 and 793), and `basics.rkt:534–540` records one deliberate departure: when it makes a fresh name, the implementation accepts a suggestion, so that elaborated code keeps the user's names. Christiansen's tutorial on checking dependent types with normalization by evaluation{{< cite "christiansen2019" >}} builds a smaller checker of the same design.{{< /marginnote >}} The code is `typechecker.rkt:591–594`:

```racket {linenos=inline,linenostart=591}
     [`(the ,t ,e)
      (go-on ((t-out (is-type Γ r t))
              (e-out (check Γ r e (val-in-ctx Γ t-out))))
        (go `(the ,t-out ,e-out)))]
```

The two premises are the two bindings of `go-on`, in the same order, and the conclusion is the result, the list `(the T' e')` of type and term. The argument `r` is a renaming of bound variables ({{< xref "sub:repr-names" "full" >}}).

{{< paragraph "Modes." />}} In $\Gamma \vdash e \Leftarrow V$ the type is an *input*; in $\Gamma \vdash e \Rightarrow A$ it is an *output*. Think of a single miniKanren relation `(typeo Γ e T)`. Checking runs it with `T` ground, synthesis with `T` fresh. Pie writes each mode as its own Racket function (`check` and `synth`) and arranges the rules so that every premise receives inputs that are already known, so the checker needs no unification. {{< xref "sub:checking-modes" "full" >}} develops this, and {{< xref "sub:programs-annotate" "full" >}} shows what it costs in annotations.
