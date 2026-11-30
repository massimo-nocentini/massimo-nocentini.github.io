---
title: "Preface"
matter: front
unnumbered: true
weight: 10
label: "ch:preface"
---

{{< newthought "Pie is the small dependently typed language" />}} of Friedman and Christiansen’s *The Little Typer*, implemented in about 6,700 lines of Racket, Typed Racket and Scribble. This tutorial teaches dependent type theory by reading that implementation alongside programs that have been run. It is written for a reader who knows Scheme and miniKanren but has not met dependent types.

- **Part I** ({{< xref "part:using-pie" "full" >}}) uses Pie: types that mention values, the fixed menu of types, when Pie needs an annotation, and the eliminators with their motives.
- **Part II** ({{< xref "part:proving" "full" >}}) proves things: definitional and propositional equality, induction, the constructor `same` and the eliminators `cong`, `replace`, `symm`, `trans` and `ind-=`, propositions as types, the empty and unit types, the universe, and proofs developed hole by hole with `TODO`.
- **Part III** ({{< xref "part:implementation" "full" >}}) opens the implementation: syntax, values and neutral terms, evaluation and read-back (normalization by evaluation), and the bidirectional checker that translates programs into a core language.

Every claim about the code cites file and line in the Pie repository, and every example is quoted with the output it actually produced. The last chapter ({{< xref "sec:context" "full" >}}) compares Pie with Agda, Rocq, Lean and Idris, lists what Pie leaves out and the defects found while running the examples, gives a recipe for building a checker of this kind, and describes a port of Pie to CHICKEN Scheme that prints what Pie prints, except where it fixes the defect of `cong`.
