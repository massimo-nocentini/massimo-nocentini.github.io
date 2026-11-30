---
title: "Glossary and reference card"
weight: 130
matter: "appendix"
label: "sec:reference"
math: true
draft: false
---

This appendix collects what a reader needs to look up while reading {{< xref "sec:rewriting" "full" >}} to {{< xref "sec:acl2" "full" >}}: the axioms, the prelude, the primitives, the values of the entry points, and a glossary. Every value printed here comes from one of five programs in `examples/13-reference/`; every line number refers to the vendored J-Bob sources. After `=>`, a value that is an expression of J-Bob's language, such as the answer of an entry point, prints its constants quoted.

## The axioms {#sub:ref-axioms}

{{< xref "tab:ref-axioms" "full" >}} lists the axioms in the order of `(axioms)` (`scheme/j-bob.scm:798–854`), each an ordinary `dethm` that a step uses as it uses a proved theorem ({{< xref "sec:axioms" "full" >}}). The reading says what the conclusion does left to right; it can also be used right to left (*backwards*). With the premise “A `P`” the body is `(if P C 't)`, and a step may use the conclusion `C` only when the path to the focus passes through the `A` branch of an enclosing `if` whose question is, letter for letter, `P`; with “E `P`” the body is `(if P 't C)` and the `E` branch is needed (`follow-prems`, `scheme/j-bob.scm:604–611`; {{< xref "sec:theorems" "full" >}}). The groups are those of {{< xref "tab:axioms" "full" >}}, with `+` for arithmetic. The readings hold for the intended data, symbols, naturals and conses, where {{< xref "sec:axioms" "full" >}} tests them.

{{< table type="fullwidth" label="tab:ref-axioms" >}}
| axiom | conclusion | premises | group | reading |
|:------|:-----------|:---------|:------|:--------|
| `atom/cons` | `(equal (atom (cons x y)) 'nil)` | — | `cons` | a cons is not an atom |
| `car/cons` | `(equal (car (cons x y)) x)` | — | `cons` | `car` of a cons is its first part |
| `cdr/cons` | `(equal (cdr (cons x y)) y)` | — | `cons` | `cdr` of a cons is its second part |
| `equal-same` | `(equal (equal x x) 't)` | — | `equal` | closes a claim `(equal a a)` |
| `equal-swap` | `(equal (equal x y) (equal y x))` | — | `equal` | swaps the sides of an `equal` |
| `if-same` | `(equal (if x y y) y)` | — | `if` | drops (backwards: adds) a question |
| `if-true` | `(equal (if 't x y) x)` | — | `if` | an `if` on `'t` is its `A` branch |
| `if-false` | `(equal (if 'nil x y) y)` | — | `if` | an `if` on `'nil` is its `E` branch |
| `if-nest-E` | `(equal (if x y z) z)` | E `x` | `if` | a nested `(if x y z)` is `z` |
| `if-nest-A` | `(equal (if x y z) y)` | A `x` | `if` | a nested `(if x y z)` is `y` |
| `cons/car+cdr` | `(equal (cons (car x) (cdr x)) x)` | E `(atom x)` | `cons` | a cons of the parts of `x` is `x` |
| `equal-if` | `(equal x y)` | A `(equal x y)` | `equal` | `x` may be replaced by `y` |
| `natp/size` | `(equal (natp (size x)) 't)` | — | `size` | a size is a natural |
| `size/car` | `(equal (< (size (car x)) (size x)) 't)` | E `(atom x)` | `size` | a `car` is smaller than its cons |
| `size/cdr` | `(equal (< (size (cdr x)) (size x)) 't)` | E `(atom x)` | `size` | a `cdr` is smaller than its cons |
| `associate-+` | `(equal (+ (+ a b) c) (+ a (+ b c)))` | — | `+` | `+` is associative |
| `commute-+` | `(equal (+ x y) (+ y x))` | — | `+` | `+` is commutative |
| `natp/+` | `(equal (natp (+ x y)) 't)` | A `(natp x)`, A `(natp y)` | `+` | a sum of naturals is a natural |
| `positives-+` | `(equal (< '0 (+ x y)) 't)` | A `(< '0 x)`, A `(< '0 y)` | `+` | a sum of positives is positive |
| `common-addends-<` | `(equal (< (+ x z) (+ y z)) (< x y))` | — | `+` | adding `z` to both sides keeps `<` |
| `identity-+` | `(equal (+ '0 x) x)` | A `(natp x)` | `+` | `'0` is a left identity |

The 21 axioms in source order, read from lines 29–49 of `axioms.out`, which print one axiom per line.
{{< /table >}}

`13-reference/axioms.scm` prints the names of `(axioms)` (`def.name`, `scheme/j-bob.scm:98–103`), their number, what `(prelude)` adds, and one axiom per line. All 21 hold on symbols, naturals and conses; five are false on some host floats ({{< xref "sub:axioms-validity" "full" >}} and {{< xref "sub:sound-float" "full" >}}).

## The prelude and its induction schemes {#sub:ref-prelude}

`(prelude)` (`scheme/j-bob.scm:856–879`) is `(axioms)` plus two functions, admitted by `J-Bob/define` with the measure `(size x)`. Taken out of their proofs (`scheme/j-bob.scm:858–862` and `scheme/j-bob.scm:868–872`) and reformatted:

```scheme
(defun list-induction (x)
  (if (atom x) '() (cons (car x) (list-induction (cdr x)))))
(defun star-induction (x)
  (if (atom x) x
      (cons (star-induction (car x)) (star-induction (cdr x)))))
```

Their values are never used. They exist to be named as seeds: a theorem proved with the seed `(list-induction x)` gets one case per branch of the body, and one induction hypothesis per recursive call ({{< xref "sec:induction" "full" >}}). `schemes.scm` calls `induction/claim`, without the checks of the entry points, on the placeholder theorem `(dethm thm (x) (C x))` with each seed, then `totality/claim` on each function with the measure `(size x)`:{{< sidenote >}}The block leaves out the last 12 lines of `schemes.out`, the two totality claims.{{< /sidenote >}}

`schemes.scm`

```text
;; seed (list-induction x)
(if (atom x) (C x) (if (C (cdr x)) (C x) 't))
;; seed (star-induction x)
(if (atom x)
  (C x)
  (if (C (car x)) (if (C (cdr x)) (C x) 't) 't))
[…]
```

J-Bob writes “`H` implies `C`” as `(if H C 't)` (`implication`, `scheme/j-bob.scm:124–129`) and “`A` and `B`” as `(if A B 'nil)` (`conjunction`, `scheme/j-bob.scm:115–122`). So list induction proves `(C x)` for an atom, and for a cons assuming `(C (cdr x))`. Star induction assumes the claim for both the `car` and the `cdr`. The totality claim of `list-induction`, `(if (natp (size x)) (if (atom x) 't (< (size (cdr x)) (size x))) 'nil)`, says that `(size x)` is a natural and that, for a cons, `(size (cdr x))` is smaller; that of `star-induction` has one `<` per recursive call, for the `car` and for the `cdr`. These claims come from `induction/claim` (`scheme/j-bob.scm:519–524`) and `totality/claim` (`scheme/j-bob.scm:480–492`); the steps that prove the two totality claims follow each definition in the source, after its seed (`scheme/j-bob.scm:864–867` and `scheme/j-bob.scm:874–879`). {{< xref "tab:schemes" "full" >}} lists the other schemes of the book.

## The primitives {#sub:ref-prims}

A primitive (a *rator* in the code) is one of the nine names in `rator?` (`scheme/j-bob.scm:87–89`). It needs no definition in the defs, and a step whose app is a primitive applied to quoted values evaluates it (`eval-op`, `scheme/j-bob.scm:652–655`). {{< xref "tab:ref-prims" "full" >}} gives the formals, from `rator.formals` (`scheme/j-bob.scm:91–96`), the line of `scheme/j-bob-lang.scm` that defines each primitive, and its value on one input outside the intended data, computed by `prims.scm` with the one-step list `((() app))` of `J-Bob/step`, where `app` is the expression itself. The table copies `prims.out`, whose first 12 lines print the formals and the answer `(nil nil nil)` of `rator?` on `if`, `quote` and `list-induction`.

{{< table label="tab:ref-prims" >}}
| rator | formals | line | input | value |
|:------|:--------|:-----|:------|:------|
| `equal` | `(x y)` | 13 | `(equal 'nil '())` | `'nil` |
| `atom` | `(x)` | 10 | `(atom '())` | `'t` |
| `car` | `(x)` | 11 | `(car 'a)` | `'()` |
| `cdr` | `(x)` | 12 | `(cdr 'a)` | `'()` |
| `cons` | `(x y)` | host | `(cons '1 '2)` | `'(1 . 2)` |
| `natp` | `(x)` | 14–15 | `(natp '-1)` | `'nil` |
| `size` | `(x)` | 35–38 | `(size 'a)` | `'0` |
| | | | `(size '((a) b))` | `'3` |
| `+` | `(x y)` | 16, 6 | `(+ 'a '1)` | `'1` |
| `<` | `(x y)` | 17–18, 6 | `(< 'a '1)` | `'t` |

The nine primitives in the order of `rator?`, from lines 1–10 and 13–22 of `prims.out`. “line”: of `scheme/j-bob-lang.scm`; `cons` is the host's, and line 6 is `num`, which counts a non-number as `0`.
{{< /table >}}

So `car` and `cdr` of an atom are `'()`, a non-number counts as `0` in `+` and `<`, `size` counts conses (`((a) b)` has three), and `'nil` and `'()` are different values in the Scheme host. Where the two runs share an input, these values agree with `host.out` of {{< xref "sec:language" "full" >}}, which calls the host functions directly ({{< xref "tab:primitives" "full" >}}). {{< xref "sec:soundness" "full" >}} shows what goes wrong with host numbers outside the naturals.

## What the entry points return {#sub:ref-entry}

{{< table type="fullwidth" label="tab:ref-entry" >}}
| entry point | arguments | proved | not proved | ill-formed |
|:------------|:----------|:-------|:-----------|:-----------|
| `J-Bob/step` | defs, a claim, a list of steps | `'t` | the claim after the last step that changed it | the claim unchanged$^{\text{a}}$ |
| `J-Bob/prove` | defs, a list of proofs | `'t` | the residual claim of the *last* failing proof | `'nil`$^{\text{b}}$ |
| `J-Bob/define` | defs, a list of proofs | the defs with every new definition added | the defs with the definitions before the *first* failing proof added | the defs unchanged |

The three entry points (`scheme/j-bob.scm:775–782`, `scheme/j-bob.scm:784–789` and `scheme/j-bob.scm:791–796`), as run in `entries.out`. “Not proved”: the steps run out, or one is a no-op. (a) The same value as a first step that is a no-op, and `'t` if the claim is `'t`. (b) The same value as a well-formed proof whose residual claim is `'nil`.
{{< /table >}}

{{< xref "tab:ref-entry" "full" >}} is the compact form of the results of {{< xref "sec:theorems" "full" >}}. `entries.scm` runs one claim through the three entry points: as it is for `J-Bob/step`, and as a theorem with seed `nil`, built by `pf`, for the other two. These are its inputs:

`entries.scm`

```scheme
[…]
(define claim '(equal (car (cons a b)) a))
(define good  '(((1) (car/cons a b)) (() (equal-same a))))
(define short '(((1) (car/cons a b))))
(define noop  '(((1) (cdr/cons a b))
                ((1) (car/cons a b)) (() (equal-same a))))
(define bad   '(((1) (car/cons a)) (() (equal-same a))))
(define (pf name steps)
  (cons (list 'dethm name '(a b) claim) (cons 'nil steps)))
(define zero '(((dethm z () 'nil) nil)))
[…]
```

`noop` starts with `cdr/cons`, which does not match the focus; `bad` gives `car/cons` one argument, which `step-args?` (`scheme/j-bob.scm:269–282`) rejects; `zero` proves `(dethm z () 'nil)`, whose claim is `'nil` from the start, with no steps. Each output row names the entry point and the step lists of its proofs (`p1`, `p2`, `p3` in order); for `J-Bob/define` it prints the names added to `(prelude)`:

```text
step   good        => 't
step   short       => (equal a a)
step   noop        => (equal (car (cons a b)) a)
step   bad         => (equal (car (cons a b)) a)
step   bad on 't    => 't
prove  good        => 't
prove  short       => (equal a a)
prove  noop        => (equal (car (cons a b)) a)
prove  bad         => 'nil
prove  z           => 'nil
prove  short, noop => (equal (car (cons a b)) a)
define good        => (p1)
define short       => ()
define bad         => ()
define z           => ()
define good, short, good => (p1)
```

The entry points tell a proof from a failure (`J-Bob/step` only when the claim is not already `'t`), but none says why it failed. `J-Bob/step` gives the same answer for a no-op first step and for ill-formed steps, `J-Bob/prove` gives `'nil` both for an ill-formed proof and for the claim `'nil`, and `J-Bob/define` adds nothing in each failing case. With two proofs, `J-Bob/prove` reports the residual of the second, `noop`, because `rewrite/prove+` checks the rest of the list first (`scheme/j-bob.scm:739–745`); with three, `J-Bob/define` keeps only `p1`, because `rewrite/define+1` stops when a proof adds nothing (`scheme/j-bob.scm:753–763`; {{< xref "sub:theorems-order" "full" >}}).

## Glossary {#sub:ref-glossary}

Each entry gives the section that explains the term (many are first met in {{< xref "sec:intro" "full" >}}) and, where there is one, the function that implements it. Unless another file is named, the outputs quoted come from `glossary.out`.

{{< fullwidth >}}

app (of a step)
: The second element of a step: an application `(name arg…)` whose name is a primitive, a `defun` or a `dethm` in the defs, with exactly as many arguments as that definition has formals; the arguments of a primitive must be quoted values (`step-args?` and `step-app?`, `scheme/j-bob.scm:269–287`). {{< xref "sec:rewriting" "full" >}}.

axiom
: One of the 21 `dethm`s of `(axioms)` (`scheme/j-bob.scm:798–854`; {{< xref "tab:ref-axioms" "full" >}}). It is used like any proved theorem. {{< xref "sec:axioms" "full" >}}.

backwards rewriting
: Using an equation `(equal a b)` from right to left: when the focus is `b`, it becomes `a`. There is no flag for it: `equality` (`scheme/j-bob.scm:662–667`) compares the focus with the left side first and then with the right side, so the direction follows from which side matches. The step `(() (car/cons a b))` turns the claim `a` into `(car (cons a b))`. {{< xref "sec:rewriting" "full" >}}.

chain
: The 31 entries of the transcript that call `J-Bob/define`, each on the defs returned by the `J-Bob/define` entry before it in the file: the first, `defun.pair`, starts from `(prelude)` (`scheme/little-prover.scm:121–125`), and the last is `dethm.align/align` (`scheme/little-prover.scm:1087`). Calling the last one reruns all 31 and so rechecks every definition of the book: `(book-defs)` has 60 definitions, 37 more than the prelude. The other 18 entries, 15 that call `J-Bob/step` and 3 that call `J-Bob/prove`, are not on the chain and are not rerun. {{< xref "sub:theorems-chain" "full" >}} and {{< xref "sec:book" "full" >}}.

claim
: The expression that the steps rewrite. For `J-Bob/step` it is the argument `e`. For a proof it is built from the definition and the seed by `rewrite/prove` (`scheme/j-bob.scm:722–731`): the totality claim of a `defun`, the induction claim of a `dethm`. A proof succeeds when the claim becomes exactly `'t`. {{< xref "sec:rewriting" "full" >}} and {{< xref "sec:theorems" "full" >}}.

defs
: The list of definitions a proof may use: axioms, functions and theorems, in order. `defs?` (`scheme/j-bob.scm:364–370`) checks, with `def?` (`scheme/j-bob.scm:346–362`), that each one is well-formed and has a new name; it checks neither totality nor that a theorem was proved ({{< xref "sub:theorems-order" "full" >}}). `lookup` (`scheme/j-bob.scm:131–136`) finds a definition by name. {{< xref "sec:theorems" "full" >}}.

direction
: One element of a path: `Q`, `A` or `E` picks the question, answer or else part of an `if`, and a number `n` picks the `n`th argument of an application, counting from 1 (`direction?`, `scheme/j-bob.scm:250–253`; `find-focus-at-direction`, `scheme/j-bob.scm:526–533`; `get-arg`, `scheme/j-bob.scm:191–198`; `<=len`, `scheme/j-bob.scm:211–218`). {{< xref "sec:rewriting" "full" >}}.

entry (of the transcript)
: The *transcript* is `scheme/little-prover.scm`, the book's proofs; an entry is one of its 49 forms, such as `defun.first-of` (`scheme/little-prover.scm:127–131`), which calls `J-Bob/define` on the result of the entry `(defun.pair)`. All 49 are `defun`s with no formals. {{< xref "sec:theorems" "full" >}} and {{< xref "sec:book" "full" >}}.

equation
: What the app of a step stands for (`equality/def`, `scheme/j-bob.scm:684–702`): `(equal app (eval-op app))` for a primitive, `(equal (f a…) body)` with the arguments substituted for a `defun`, and the substituted body for a `dethm`. The step rewrites only if what is left after following the premises is an `(equal a b)`; otherwise it is a no-op (`app-of-equal?` and `equality/equation`, `scheme/j-bob.scm:657–674`). {{< xref "sec:rewriting" "full" >}} and {{< xref "sec:theorems" "full" >}}.

focus
: The subexpression of the claim that a path selects, and the only part a step replaces (`find-focus-at-path`, `scheme/j-bob.scm:564–568`). In `(atom (cdr (cons (car (cons p q)) '())))` the focus at `(1 1 1)` is `(car (cons p q))`. {{< xref "sec:rewriting" "full" >}}.

if-lifting
: Moving an `if` outward from inside an expression, so that each copy of the expression can be simplified knowing the answer to its question: `if-same` used backwards brings in the question, and `if-nest-A` and `if-nest-E` simplify the copies in the two branches. The steps `(() (if-same c (car (if c a b))))`, `((A 1) (if-nest-A c a b))` and `((E 1) (if-nest-E c a b))` turn `(car (if c a b))` into `(if c (car a) (car b))`. {{< xref "sub:axioms-lifting" "full" >}}.

ill-formed
: Input that fails one of the syntactic checks run before any rewriting: `defs?`, `expr?` and `steps?` in `J-Bob/step`, `defs?` and `proofs?` in the other two (`scheme/j-bob.scm:775–796`). J-Bob signals no error for it; the entry point returns the value in the last column of {{< xref "tab:ref-entry" "full" >}}. {{< xref "sec:theorems" "full" >}} and {{< xref "sec:internals" "full" >}}.

induction claim
: The claim of a `dethm` whose seed is `(f y…)`: the body of `f` with the variables `y…` substituted for its formals, where every branch becomes the theorem, under one hypothesis per recursive call in that branch or in the questions above it (`induction/claim`, `scheme/j-bob.scm:494–524`; {{< xref "sub:ref-prelude" "full" >}}). With seed `nil` the claim is the body itself. {{< xref "sec:induction" "full" >}}.

induction hypothesis
: One of those hypotheses: the theorem with the arguments of a recursive call substituted (`induction/prems`, `scheme/j-bob.scm:494–499`), such as `(C (cdr x))` for list induction. {{< xref "sec:induction" "full" >}}.

measure
: The seed of a `defun`: an expression in the formals (`seed?`, `scheme/j-bob.scm:320–329`) that must be a natural number and must decrease at every recursive call, such as `(size x)`; `totality/claim` (`scheme/j-bob.scm:480–492`) builds the claim that says so. **Background.** ACL2 takes a measure as `(declare (xargs :measure …))`, and its value may be any ordinal below ε₀, not only a natural ({{< xref "sec:acl2" "full" >}}). {{< xref "sec:totality" "full" >}}.

no-op step
: A step that leaves the claim unchanged: its path does not lead to a focus, its equation does not match the focus, its premises are not met, the theorem it names has a body that is not an `equal`, its name is unknown when the steps are rewritten (the function being defined, in its own totality proof), or it matches and gives back the same claim (`equal-swap` on `(equal x x)`). `rewrite/continue` (`scheme/j-bob.scm:708–714`) stops at the first one and ignores the later steps, as the *noop* rows of `entries.out` show. {{< xref "sec:rewriting" "full" >}}.

obligation
: One conjunct of a totality claim: for a recursive call `(f a…)`, the measure with the arguments `a…` substituted for the formals is smaller than the measure, `(< m[a/x] m)` (`totality/<`, `scheme/j-bob.scm:453–456`). {{< xref "sub:totality-claim" "full" >}}.

path
: A list of directions, read from the outside in (`path?`, `scheme/j-bob.scm:255–260`; `focus-is-at-path?`, `scheme/j-bob.scm:556–562`). The empty path selects the whole claim. On the expression of *focus*, `focus-is-at-path?` answers `(t nil nil)` for the paths `(1 1 1)`, `(Q)` (not an `if`) and `(1 0)` (there is no argument 0). {{< xref "sec:rewriting" "full" >}}.

prelude
: `(prelude)` (`scheme/j-bob.scm:856–879`): the 21 axioms plus `list-induction` and `star-induction`, 23 definitions ({{< xref "sub:ref-prelude" "full" >}}). The first entry of the chain, `defun.pair`, starts from it. {{< xref "sec:axioms" "full" >}}.

premise
: A question of an `if` in a conditional theorem, such as `(atom x)` in `cons/car+cdr`. A step may use the conclusion under it only when the same question encloses the focus, on the matching branch (`follow-prems`, `prem-A?`, `prem-E?`, `scheme/j-bob.scm:578–611`). On `(if (atom x) 't (cons (car x) (cdr x)))` the step `((E) (cons/car+cdr x))` gives `(if (atom x) 't x)`; with the branches swapped, `((A) (cons/car+cdr x))` is a no-op. The `equal` under the premises is the *conclusion*. {{< xref "sec:theorems" "full" >}}.

primitive
: One of the nine operators of {{< xref "tab:ref-prims" "full" >}}, called a *rator* in the code (`rator?`, `scheme/j-bob.scm:87–89`). {{< xref "sec:language" "full" >}}.

proof
: A list `(def seed step…)` (`proof?`, `scheme/j-bob.scm:379–387`): a new `defun` or `dethm`, its seed, and the steps that rewrite its claim. {{< xref "sec:theorems" "full" >}}.

residual claim
: What is left of a claim when its steps run out or stop at a no-op without reaching `'t`, such as `(equal a a)` in `entries.out`. `J-Bob/prove` returns the residual claim of the last failing proof in its list (`rewrite/prove+1` and `rewrite/prove+`, `scheme/j-bob.scm:733–745`). {{< xref "sec:theorems" "full" >}}.

seed
: The second element of a proof: `nil`, a measure for a `defun`, or for a `dethm` an application of a `defun` to distinct variables of the theorem (`seed?`, `scheme/j-bob.scm:320–329`; `induction-scheme-for?`, `scheme/j-bob.scm:303–310`). {{< xref "sec:totality" "full" >}} and {{< xref "sec:induction" "full" >}}.

shadowing
: Defining a function whose name is a primitive. `undefined?` (`scheme/j-bob.scm:138–141`) looks only in the defs, where no primitive is, so it accepts the name: `(undefined? 'atom (prelude))` and `(undefined? 'car/cons (prelude))` give `(t nil)`. {{< xref "sec:soundness" "full" >}} shows how this proves `(equal 't 'nil)`.

spine
: The `if`s at the top of a body: the body itself and, recursively, the branches of every `if` on the spine. The totality claim follows the spine with `if`s and puts the obligations of every other expression into one conjunction (`totality/if`, `scheme/j-bob.scm:465–478`). {{< xref "sub:totality-claim" "full" >}}.

step
: A pair `(path app)` (`step?`, `scheme/j-bob.scm:289–294`): the path picks the focus, the app gives the equation, and the focus is replaced by the other side (`rewrite/step`, `scheme/j-bob.scm:704–706`). {{< xref "sec:rewriting" "full" >}}.

stub
: What `extend-rec` (`scheme/j-bob.scm:331–339`) adds to the defs while a `defun` is checked: the function with the body `(f x…)`, a call of itself on its formals, so that a recursive body is well-formed. Only syntax is checked against it. {{< xref "sec:totality" "full" >}}.

totality claim
: The claim of a `defun` with a measure: the measure is a natural, and under the questions that lead to each recursive call, the measure of the call's arguments is smaller (`totality/claim`, `scheme/j-bob.scm:453–492`; {{< xref "sub:ref-prelude" "full" >}}). With seed `nil` it is `'t` for a function that does not recur and `'nil` for one that does. {{< xref "sec:totality" "full" >}}.

{{< /fullwidth >}}
