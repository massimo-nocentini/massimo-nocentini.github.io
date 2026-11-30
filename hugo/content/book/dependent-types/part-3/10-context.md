---
title: "Pie among type theories, and building your own"
weight: 40
label: "sec:context"
math: true
draft: false
---

Pie is small on purpose. This last section lists what it leaves out and what it takes for granted, compares it with four larger systems, and ends with a recipe for a checker of the same kind, exercises that change Pie itself, and further reading.

## What Pie leaves out, and what it assumes {#sub:context-omits}

{{< paragraph >}}User-defined datatypes.{{< /paragraph >}} A Pie file contains only `claim`, `define`, `check-same` and expressions: the declaration parser `parse-pie-decl` has exactly these four cases (`parser.rkt:395–423`), and the type formers are a fixed list of keywords (`basics.rkt:39–51`). A would-be declaration is read as an expression, an application of an unknown variable:

`no-datatype.pie`

```scheme
;; no data declarations: (data Bool) parses as an application
(data Bool)
```

```text
Unknown variable data 
  location...:
   no-datatype.pie:3:1
```

A new type must be encoded with the types that exist. Bool can be `(Either Trivial Trivial)`, and negation an `ind-Either` (`bool-encoding.pie`, shown with its line numbers):

```scheme {linenos=inline,linenostart=2}
;; encode Bool as a sum of two units instead of declaring it
(claim Bool U)
(define Bool (Either Trivial Trivial))
(claim not (-> Bool Bool))
(define not
  (λ (b)
    (ind-Either b (λ (x) Bool)
      (λ (t) (right sole))
      (λ (t) (left sole)))))
(not (left sole))
(check-same (-> Bool Bool) (λ (b) (not (not b))) (λ (b) b))
```

The expression on line 11 normalizes to `(right sole)`, but the `check-same` on line 12 fails:

```text
The expressions
  (λ (b)
    (ind-Either (ind-Either b
[…]
and
  (λ (b)
    b)
are not the same
[…]
```

The encoding computes on constructors, but `(not (not b))` is stuck on the neutral `b`, and there is no η-rule for `Either` that would split `b` into its two cases ({{< xref "tab:eta" "full" >}}). As with `(+ n 0)` in {{< xref "sub:equality-defvsprop" "full" >}}, the law holds propositionally, by a case analysis with `ind-Either`.

{{< paragraph >}}Implicit arguments and unification.{{< /paragraph >}} Core has no form for a metavariable (`basics.rkt:138–182`), and nothing in the code solves constraints, so every type argument is passed by hand. Leaving one out is not an arity error but a type error at the first argument, which is checked against `U`:

`no-implicit.pie`

```scheme
;; no implicit arguments: the type argument must be passed explicitly
(claim length (Π ((E U)) (-> (List E) Nat)))
(define length (λ (E es) (rec-List es 0 (λ (e es ih) (add1 ih)))))
(length Atom (:: 'a (:: 'b nil)))
(length (:: 'a (:: 'b nil)))
```

The first call prints `(the Nat 2)`; the second fails:

```text
Expected U but given
  (List Atom)

  location...:
   no-implicit.pie:6:8
```

The mode switch (`typechecker.rkt:772–774`) handed the synthesized type to `same-type` (782–790), which compared it with `U`. Where a miniKanren programmer would leave a fresh logic variable for `E` and let unification find `Atom`, Pie has nothing to bind it to ({{< xref "sub:programs-annotate" "full" >}}).

{{< paragraph >}}General recursion and a universe hierarchy.{{< /paragraph >}} A definition cannot mention itself, because a claimed name is invisible until its definition has been checked ({{< xref "sub:programs-norec" "full" >}}); all recursion goes through eliminators. There is one universe, `U`, and `U` is not in `U` ({{< xref "sub:logic-universe" "full" >}}).

{{< paragraph >}}Smaller omissions.{{< /paragraph >}} No eliminator branches on an `Atom` (`basics.rkt:39–51`), so atoms can be compared with `=` and `same` but not cased on. No definition is opaque. `ctx->env` puts every `def`’s value into the environment (`basics.rkt:477–488`), so normal forms show definitions unfolded ({{< xref "sub:repr-ctx" "full" >}}), where Rocq’s `Qed` and Agda’s `abstract` blocks hide a body. Finally, pointwise equal functions are not definitionally equal, and two proofs of the same equation need not be; neither function extensionality nor UIP can be proved in general from an identity type like Pie’s `=` ({{< xref "sub:equality-missing" "full" >}}).

{{< paragraph >}}What Pie assumes but does not prove.{{< /paragraph >}} The implementation takes three properties of the type theory for granted.

- *Normalization*: every well-typed term has a normal form. Conversion reads both sides back completely (`typechecker.rkt:795–807`), so it terminates only if normalization holds (“Pie is a total language”, `normalize.rkt:15–18`).
- *Consistency*: no closed term without holes has type `Absurd`.
- *Canonicity*: a closed term of type `Nat` without holes normalizes to a numeral, and a closed proof of `(= A a b)` without holes normalizes to `same` ({{< xref "sub:equality-defvsprop" "full" >}}).

The words “without holes” matter. A `TODO` checks against any type and evaluates to a neutral, an unknown constant ({{< xref "sub:todo-neutral" "full" >}}), so `(the Absurd TODO)` and `(the (= Nat 2 3) TODO)` are both accepted, with a hole report each (`todo-closed.pie`). Consistency and canonicity are therefore statements about complete programs, and theorems about the type theory, proved in the literature for theories close to Pie’s{{< cite "martinlof1975,abel2007" >}}, not properties of this code. Pie’s rules are not exactly the ones those papers treat (its η-rule for `Absurd` is unusual), and the runs found three places where the implementation departs from its own specification. `cong` accepts dependent functions ({{< xref "sub:equality-cong" "full" >}}), a `Pair` synthesized as an element of `U` can capture a free variable ({{< xref "sub:repr-names" "full" >}}), and the η-rule for empty vectors is not matched by computation ({{< xref "sub:nbe-corners" "full" >}}). None was shown to yield a proof of `Absurd`. Smaller defects, in comments, error messages and the printer, are noted where they come up ({{< xref "sub:todo-compare" "full" >}}, {{< xref "sub:repr-delay" "full" >}}, {{< xref "sub:nbe-corners" "full" >}}, {{< xref "sub:checking-toplevel" "full" >}}, {{< xref "sub:checking-printing" "full" >}}).

## Pie and four larger systems {#sub:context-compare}

{{< xref "tab:compare" "full" >}} sets Pie next to Agda, Rocq, Lean 4 and Idris 2. The other columns come from the documentation of those systems and the literature ({{< xref "sub:intro-running" "full" >}}), not from runs.

{{< table type="fullwidth" label="tab:compare" caption="Pie next to four larger systems. Only the Pie column was tested; “—” marks a cell we do not state." >}}
| | Pie | Agda | Rocq | Lean 4 | Idris 2 |
|:--|:--|:--|:--|:--|:--|
| Datatypes | fixed menu ({{< xref "tab:types" "full" >}}); no declarations | inductive families, records | inductive families, records | inductive families, structures | inductive families |
| Recursion | none; eliminators only | pattern matching with a termination checker | `fix` with a syntactic guard condition | structural or well-founded recursion; `partial` | totality checking optional |
| Universes | one `U`, `U` not in `U` | `Set` $\ell$ hierarchy, universe polymorphism | cumulative `Type` hierarchy, impredicative `Prop` | `Sort u`, impredicative `Prop`, universe polymorphism | — |
| Implicit arguments | none | yes, by unification | yes, by unification | yes, by unification | yes, by unification |
| Holes | `TODO`: a neutral, never solved; goal printed | interaction points; metavariables solved by unification | proof mode goals; existential variables | `sorry`, `_`, tactic goals | named holes `?h`, interactive editing |
| Definitional η | Π, Σ, `Trivial`, `Absurd`, `(Vec E zero)` | functions, records | functions, records with primitive projections | functions, structures; proof irrelevance in `Prop` | — |
| Equality and K | `=` with based J (`ind-=`); no K | K by default, `--without-K` to turn it off | `eq`; no K without an axiom | `Eq` in `Prop`, so UIP is definitional | — |
| Case analysis | eliminators only | dependent pattern matching | `match` and `fix` | pattern matching compiled to recursors | dependent pattern matching |
| Conversion | full normalization of both sides, then $\alpha$ | on-demand unfolding | on-demand unfolding | on-demand unfolding | — |
| Variables | names, renaming, $\alpha$ by de Bruijn levels | de Bruijn indices | de Bruijn indices | locally nameless | well-scoped de Bruijn indices |
{{< /table >}}

All five share a core in the spirit of intensional Martin-Löf type theory: Π, Σ and an identity type, inductive types whose elimination principles carry a motive, and definitional equality checked by computing. Rocq and Lean 4 extend this core to the Calculus of Inductive Constructions, with an impredicative `Prop`. In Lean 4, whose `Prop` has definitional proof irrelevance, definitional equality is not decidable in general{{< cite "carneiro2019,abel2020" >}}, and its checker is incomplete there. The larger systems add declarations of inductive families, pattern matching compiled to or checked against eliminators{{< cite "coquand1992,goguen2006" >}}, unification to fill in implicit arguments, universe hierarchies, and conversion checkers that unfold definitions only when a comparison needs it. Pie keeps the core and drops the rest; its checker is one file of 897 lines.

## Build your own {#sub:context-recipe}

The parts of Pie read in {{< xref "sec:repr" "full" >}}, {{< xref "sec:nbe" "full" >}} and {{< xref "sec:checking" "full" >}} make a recipe of eight steps, each with the place in Pie that implements it.

1. *Two syntaxes.* A surface syntax with locations and sugar, and a Core syntax for the rest of the system (`basics.rkt:54–182`); elaboration translates one into the other while checking.
2. *Values.* One representation for types and terms, so that types can be computed (`basics.rkt:185–243`), and closures for bodies waiting for an argument (`basics.rkt:504–529`).
3. *Neutrals that carry types.* Each stuck elimination keeps its non-target arguments with their types, as `THE` (`basics.rkt:246–320`).
4. *An evaluator.* `val-of` plus one `do-` function per eliminator, with a case for constructors and one for neutrals (`normalize.rkt:105–484`).
5. *Type-directed read-back*, where the η-rules live (`normalize.rkt:527–711`).
6. *Conversion.* Read both sides back at the same type and compare up to α (`typechecker.rkt:782–807`; `alpha.rkt`).
7. *A bidirectional elaborator.* One function per judgment, returning Core inside an error monad (`typechecker.rkt`, `basics.rkt:325–354`).
8. *A top level.* `claim` and `define`, with the claimed name kept out of scope while its definition is checked (`typechecker.rkt:810–853`).

Some of Pie’s choices can be simplified. Call-by-need is an optimization; because Pie is total, any order of evaluation is acceptable (`normalize.rkt:15–18`). One kind of closure would do (`basics.rkt:507–510`). Names with freshening and renamings could be replaced by de Bruijn indices or levels. What should not be dropped are the types inside neutrals and inside `THE`. Without them, read-back of a neutral term cannot be type-directed, and the η-rules for the arguments of a neutral would be lost (`basics.rkt:316–320`).

## A port to CHICKEN Scheme {#sub:context-port}

Pie has been ported to CHICKEN Scheme as the modules `(aux pie …)` of the library aux{{< marginnote >}}<https://github.com/massimo-nocentini/aux.scm>, commit `0803a7b`. The port is derived from Pie and, like Pie, is AGPL-3.0.{{< /marginnote >}}. Each Racket file that the port covers becomes one module, `normalize.rkt` becoming `(aux pie normalize)` and so on, with the same definitions in the same order, so the citations of this tutorial can be followed in either. `(aux pie)` plays the part of `main.rkt`. The files that serve only DrRacket (`gui/`, the tooltips, the slides and the editing commands) are left out. A file runs with `csi -s src/test/pie-run.scm file.pie`.

The eight steps of {{< xref "sub:context-recipe" "full" >}} were the smaller part of the work. The 4315 lines of Racket that were ported became 4564 lines of Scheme. Three more modules, 3874 lines in all, have no Pie file behind them: `(aux pie racket)`, `(aux pie syntax)` and `(aux pie syntax-parse)` imitate what Pie takes from Racket: transparent structs, a reader that records source locations, syntax objects, Racket’s printer, and the wording of the errors that `syntax-parse` reports for malformed programs. They are needed because the port’s goal is to print what Pie prints, and much of what Pie prints, every location and every message about bad syntax, is written by Racket rather than by Pie.

The port is tested against Pie itself. The 121 checks of `tests.rkt` are ported, and 931 programs are run by both implementations: the examples of this tutorial, one program per form of Pie’s reference manual, and about 720 programs written to probe eliminators, equality, errors, holes, printing and binding. All of them print the same standard output and standard error and exit the same way, except the five that give `cong` a function whose type depends on its argument.

There the port departs from Pie on purpose{{< marginnote >}}Commit `0dc1f8a`, `non-dependent-codomain` in `(aux pie typechecker)`.{{< /marginnote >}}, and makes the change of the first exercise below. Pie types `(cong p f)` with the codomain of `f` at the left end of `p` only, so a dependent `f` has `(f to)` read back at the wrong type. The crash of `cong-dep-closed.pie` in {{< xref "sub:equality-cong" "full" >}} is one outcome. The other is a wrong answer without any error: for a proof `p` of `(= Nat 0 3)` and an `f` of type `(Π ((n Nat)) (Vec Atom (add1 n)))`, Pie prints the type `(= (Vec Atom 1) …)` for a vector of length 4. The port follows the book’s rule, where the function is an `(→ X Y)`. It instantiates the codomain at two fresh variables, requires the two read-backs to be α-equivalent, and otherwise rejects the function. On `cong-dep-closed.pie` it prints

```text
Expected a function whose type does not depend on its argument, got
  (Π ((n Nat))
   (which-Nat n
      (the U Atom)
      (λ (k)
        Nat)))

  location...:
   cong-dep-closed.pie:8:53
```

The check is stricter than soundness needs. A codomain that agrees at the two ends, as when `p` is `(same 2)`, would be harmless, and the port rejects it anyway.

## Exercises {#sub:context-exercises}

These are not solved here, except that the port of {{< xref "sub:context-port" "full" >}} makes the change of the first one. Each changes a copy of Pie; re-run `tests.rkt` after each change (its 121 checks pass on the unmodified code). They can be done on the port of {{< xref "sub:context-port" "full" >}} as well, with `make test-pie` in place of `tests.rkt`.

1. Make `cong` reject a dependent function (`typechecker.rkt:459–475`), for instance by instantiating the closure at two different fresh neutrals and requiring the results to be the same type. Re-run the dependent-`cong` program of {{< xref "sub:equality-cong" "full" >}}.
2. Quote the bare `UNIVERSE` and `ABSURD` in the match patterns at `normalize.rkt:561` and `normalize.rkt:241`, and check whether any test changes.
3. `N-ind-Vec1` is declared (`basics.rkt:278–283`) and read back (`normalize.rkt:684–689`) but never built. Either remove it, or argue which well-typed terms could produce it.
4. Make `(ind-Vec zero es …)` compute to the base when `es` is neutral, so that computation matches the η-rule of `normalize.rkt:602`. Widen the first clause of `do-ind-Vec`, `[('ZERO 'VECNIL) b-v]` (`normalize.rkt:334`); today such a vector is caught by the clause at `normalize.rkt:349–359`, which builds a stuck `N-ind-Vec2`. Re-run the empty-vector programs of {{< xref "sub:nbe-corners" "full" >}}.
5. Add a type `Bool` with constructors and an eliminator `if`. Touch the keywords (`basics.rkt:39–51`) and `var-name?` (`basics.rkt:373–393`); `Src-Stx` and Core (`basics.rkt:83–182`); `Value` and `Neutral` (`basics.rkt:230–243`, `basics.rkt:303–312`); the parser’s literals and clauses (`parser.rkt:235–393`) and its binders for DrRacket (`parser.rkt:433–752`); the rules in `is-type`, `synth` and `check`; `val-of`, a `do-if`, `read-back` and `read-back-neutral`; and the keyword macros of `pie-info.rkt:22–35`. `alpha.rkt` and `resugar.rkt` recognize keywords through `var-name?` (`alpha.rkt:72–79`, `resugar.rkt:172–173`), so a form that binds no variable may need no change there; find out.

## Further reading {#sub:context-reading}

*The book*, Friedman and Christiansen{{< cite "littletyper" >}}, whose appendix gives the rules mirrored in `typechecker.rkt`. *NbE for checkers*, Christiansen{{< cite "christiansen2019" >}}, with the same evaluator, read-back and bidirectional checker built step by step for Tartlet, a small relative of Pie. *Type theory*, Martin-Löf{{< cite "martinlof1975,martinlof1984" >}}, and Nordström, Petersson and Smith{{< cite "nps1990" >}} for programmers. *Propositions as types*, Howard{{< cite "howard1980" >}}, behind {{< xref "sec:logic" "full" >}}. *Normalization by evaluation*, Berger and Schwichtenberg{{< cite "berger1991" >}}, its origin, and Abel, Coquand and Dybjer{{< cite "abel2007" >}}, NbE for dependent types with η. *Checking algorithms*, Coquand{{< cite "coquand1996" >}}, an ancestor of this design, and Löh, McBride and Swierstra{{< cite "loh2010" >}}, a small λΠ checker in the same spirit. *Bidirectional typing*, Pierce and Turner{{< cite "pierce2000" >}} and the survey by Dunfield and Krishnaswami{{< cite "dunfield2021" >}}. *Inductive families and equality*, Paulin-Mohring{{< cite "paulin1993" >}}, with the based eliminator that `ind-=` follows, and Dybjer{{< cite "dybjer1994" >}}, the theory behind `Vec`. *UIP and identity types*, Hofmann and Streicher{{< cite "hofmann1998" >}} and the HoTT book{{< cite "hott2013" >}}. *Universes and totality*, Girard{{< cite "girard1972" >}} and Hurkens{{< cite "hurkens1995" >}} for the paradox that `U` not in `U` avoids, and Turner{{< cite "turner2004" >}} on giving up general recursion. *Larger systems*, Norell{{< cite "norell2007" >}} for Agda, Brady{{< cite "brady2013" >}} for the first Idris, and de Moura and Ullrich{{< cite "demoura2021" >}} for Lean 4.
