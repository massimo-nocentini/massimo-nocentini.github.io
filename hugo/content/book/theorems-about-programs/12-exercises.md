---
title: "Exercises and further reading"
weight: 120
label: "sec:exercises"
math: true
draft: false
---

This last section has fifteen exercises and a list of further reading. The exercises write new proofs (1–6, 14), build tools around the checker (7, 9, 15), probe its soundness and its two hosts (8, 12, 13), and read code and output (10, 11). Each exercise whose answer can be run has a solution in `examples/12-exercises/`, in a file named after its number, such as `ex04-natp-len.scm`. The exercises name the files but do not print them; {{< xref "sub:ex-check" "full" >}} shows what J-Bob made of each one.{{< sidenote >}}Several solutions define host functions; those of 7, 9 and 15 are tools. As in `jbob.scm`, they never use `if`, which once J-Bob's language is imported is J-Bob's macro, where only `'nil` is false and `#f` counts as true (`scheme/j-bob-lang.scm:7–8, 20–23`); they use `cond` and compare J-Bob's answers with `'t`. Solution 13 redefines the J-Bob functions `num` and `natp`, and `summary.scm` puts the originals back after it.{{< /sidenote >}}

## Exercises {#sub:ex-list}

1. *Inner first.* The book proves `first-of-pair` by unfolding the inner `pair` first (`scheme/little-prover.scm:139–147`) and `second-of-pair` by unfolding the outer `second-of` first (`scheme/little-prover.scm:149–158`). Prove `second-of-pair` inner first, with the definitions `(defun.second-of)`, starting with `((1 1) (pair a b))`, and compare the number of steps. (`ex01-second-of-pair.scm`)

2. *Fewest steps.* Prove `(dethm cadr-cons (a b c) (equal (car (cdr (cons a (cons b c)))) b))` against `(prelude)` in as few steps as you can, and argue that no shorter proof exists. A step replaces its focus by the other side of one instance of one equation: a theorem, a definition read as `(equal (f x …) body)`, or the evaluation of a primitive (`equality/def`, `scheme/j-bob.scm:684–702`; `equality`, `scheme/j-bob.scm:662–667`). (`ex02-cadr-cons.scm`)

3. *A total `len`.* Define `(defun len (x) (if (atom x) '0 (+ '1 (len (cdr x)))))` with the measure `(size x)`, print its claim with `totality/claim` (`scheme/j-bob.scm:480–492`), prove it (the proof of `list?`, `scheme/little-prover.scm:233–241`, has the same shape), and add `len` with `J-Bob/define`. What is the claim with the seed `nil`? ({{< xref "sub:induction-natp-len" "full" >}} uses these steps in `natp-len.scm`; redo them without looking.) (`ex03-len.scm`)

4. *`natp/len`.* Finish the proof that {{< xref "sub:induction-natp-len" "full" >}} leaves stuck, where step 3 of the second trace of `07-induction/natp-len.out` is a no-op: with `len` defined, prove `(dethm natp/len (x) (equal (natp (len x)) 't))` with the seed `(list-induction x)`. In the step case the focus becomes `(natp (+ '1 (len (cdr x))))`, which `natp/+` (`scheme/j-bob.scm:839–844`) fits only if the focus lies in the A branch of an `if` asking `(natp '1)` and of one asking `(natp (len (cdr x)))`: these are its premises (`follow-prems`, `scheme/j-bob.scm:604–611`; {{< xref "sec:theorems" "full" >}}). Build them backwards. `if-true` read from right to left turns a claim `G` into `(if 't G 't)`. That `'t` can be rewritten, again backwards, into `(natp '1)` by evaluation, or into `(natp (len (cdr x)))` by `equal-if`, with the induction hypothesis as premise. (`ex04-natp-len.scm`)

5. *Measures.* {{< xref "sub:totality-limits" "full" >}} showed that `(defun f (x) (if (atom x) x (f (cdr x))))` is total by `(size x)`, with the four steps of the proof of `list?`, and that the measure `x` gives a claim that is false at a cons. Show that `(size (cdr x))` cannot work either: print its totality claim and evaluate it at a cons (in the host, `eval` a claim inside a `let` that binds `x`). Then prove totality with another measure, such as `(+ '1 (size x))`, which needs `natp/+` as in exercise 4, then `commute-+` and `common-addends-<` (`scheme/j-bob.scm:837–838`, `scheme/j-bob.scm:851–852`). (`ex05-measure.scm`)

6. *Associativity of append.* Define `(defun app (x y) (if (atom x) y (cons (car x) (app (cdr x) y))))` and prove `(dethm app/app (a b c) (equal (app (app a b) c) (app a (app b c))))` with the seed `(list-induction a)`.{{< sidenote >}}**Background.** As we remember it, the associativity of a function `app` is the first theorem of the introductory tours of the ACL2 documentation {{< cite "acl2doc" >}}. We did not check the current text.{{< /sidenote >}} In the step case, unfold the inner `app` and drop its `if` with `if-nest-E`, then unfold the outer one, clean up with `atom/cons`, `if-false`, `car/cons` and `cdr/cons`, unfold the right side and drop its `if` the same way, and use the hypothesis with `equal-if`. The base case is the same with `if-nest-A`. (`ex06-app.scm`)

7. *Which step stopped?* `rewrite/continue` (`scheme/j-bob.scm:708–714`) stops silently at the first step that changes nothing, and `J-Bob/step` (`scheme/j-bob.scm:775–782`) returns the claim unchanged if any step fails `step?` (`scheme/j-bob.scm:289–294`). Write a host function `(diagnose defs claim steps)` that reports the first ill-formed step, or else the first step that changes nothing, or else the final claim, using J-Bob's `step?` and `rewrite/step` (`scheme/j-bob.scm:704–706`). (`ex07-first-no-op.scm`)

8. *Reserved names.* {{< xref "sub:sound-shadow" "full" >}} makes `undefined?` (`scheme/j-bob.scm:138–141`) refuse the names of the nine primitives. Should it refuse `if`, `quote`, `defun` and `dethm` too? Admit `(defun quote (x) x)`, `(defun quote (x y) x)`, `(defun if (x y z) x)`, `(defun if (x y) x)`, `(defun defun (x) x)` and `(defun dethm (x) x)`, and try to use each of the first four to rewrite a constant or an `if`. Read `quote?`, `if?` and `app?` (`scheme/j-bob.scm:27–28`, `scheme/j-bob.scm:32–33`, `scheme/j-bob.scm:39–46`), `step?` and `quoted-exprs?` (`scheme/j-bob.scm:262–267`). (`ex08-keywords.scm`)

9. *An untrusted tactic.* Write a host function `(auto defs claim)` that finds a focus where `car/cons`, `cdr/cons`, `if-true`, `if-false`, `if-same`, `equal-same` or the evaluation of a primitive on quoted arguments fits, applies it with `rewrite/step`, repeats, and returns the steps it found. Finish `first-of-pair` with it after the book's first two steps, which unfold `pair` and `first-of` (`scheme/little-prover.scm:139–147`), check the whole proof with `J-Bob/prove`, then spoil a found step and check again.{{< sidenote >}}**Background.** Keeping proof search out of the trusted checker is the de Bruijn criterion: proofs can be checked by a program small enough to verify by hand {{< cite "barendregtwiedijk2005" >}}. ACL2 searches for proofs itself ({{< xref "sec:acl2" "full" >}}).{{< /sidenote >}} (`ex09-auto.scm`)

10. *Read the attempt.* `dethm.set?/atoms.attempt` (`scheme/little-prover.scm:676–687`) gives `J-Bob/prove` proofs of `set?/add-atoms` and `set?/atoms`, and returns a claim that is not `'t` ({{< xref "sec:book" "full" >}}). Which proof is it the residual claim of, and why? Read `rewrite/prove+` (`scheme/j-bob.scm:739–745`) and `rewrite/prove+1` (`scheme/j-bob.scm:733–737`). (On paper; `ex10-attempt.scm` checks the answer.)

11. *Rules ACL2 might refuse.* The ACL2 `dethm` macro (`acl2/j-bob-lang.lisp:15–19`) turns every `equal` leaf of a theorem into a `:rewrite` rule (`if->implies`, `acl2/j-bob-lang.lisp:3–13`). Start from `11-acl2/dethm-expand.out` ({{< xref "sub:acl2-dethm" "full" >}}), which lists the rules by the shape of their left-hand side. Which of the rules generated from the 21 axioms would ACL2 likely reject or treat specially? Look at `equal-if`, at the axioms whose left-hand side is an `if`, and at `equal-swap` and `commute-+`. The answer is background, to be checked against the documentation of rule classes {{< cite "acl2doc" >}}; nothing here runs ACL2. (On paper.)

12. *`'nil` is not `'()`.* In the Scheme host the symbol `nil` and the empty list are different data, and `equal` on constants is the host's `equal?` (`scheme/j-bob-lang.scm:13`, through `binary-op`, `scheme/j-bob.scm:626–635`).{{< sidenote >}}**Background.** In ACL2 the symbol `nil` is the empty list, and the only false value {{< cite "kmm2000" >}}.{{< /sidenote >}} Find a theorem without variables that J-Bob proves in the Scheme host but that is false when read in ACL2. (`ex12-nil.scm`)

13. *A second float proof.* {{< xref "sub:sound-float" "full" >}} proves `boom`, `(equal 't 'nil)`, with floats and `associate-+`. Prove `boom` with `common-addends-<` (`scheme/j-bob.scm:851–852`); look for a float `z` for which `(+ '0 z)` and `(+ '1 z)` evaluate to the same constant. Then apply Fix 2 of {{< xref "sub:sound-float" "full" >}} to `num` and `natp` (`scheme/j-bob-lang.scm:6`, `scheme/j-bob-lang.scm:14–15`) and check that the proof fails. (`ex13-float-less.scm` redefines `num` and `natp`.)

14. *Not an equation.* {{< xref "sub:theorems-equal" "full" >}} admitted `(dethm nat-size (x) (natp (size x)))` and found that a step with it changes nothing. Explain this with `app-of-equal?` and `equality/equation` (`scheme/j-bob.scm:657–660`, `scheme/j-bob.scm:669–674`). Then admit the theorem restated with `equal`, as `nat-size=`, and use it at the question of `(if (natp (size a)) 'yes 'no)` to reach `'yes`. (`ex14-nat-size.scm`)

15. *Two kinds of `'nil`.* `J-Bob/prove` (`scheme/j-bob.scm:784–789`) returns `'nil` both for ill-formed input and for a proof that leaves the claim `'nil` ({{< xref "sec:theorems" "full" >}}). Write `(prove/why defs pfs)`, which runs `defs?` (`scheme/j-bob.scm:364–370`) and `proofs?` (`scheme/j-bob.scm:389–396`) itself before `rewrite/prove+` and says which case occurred. (`ex15-prove-why.scm`)

## Checking the solutions {#sub:ex-check}

A proof in a solution is right when J-Bob accepts it, whatever this text says; a tool is checked by the cases its `.out` prints. Each solution ends by defining a short `verdict`, and `summary.scm` runs all of them again and prints the verdicts, one line per solution:

`summary.scm`

```text {.fullwidth}
ex01 ('t steps 5 book 5)
ex02 ('t steps 3)
ex03 ('t steps 4 added (len))
ex04 ('t steps 16 added (len natp/len))
ex05 (x nil cdr nil 't steps 13)
ex06 ('t steps 18 added (app app/app))
ex07 ((proved 4) (no-op-step 2) (ill-formed-step 3) (stuck-after 3))
ex08 ((quote quote if if) no no no no)
ex09 (found 2 't wrong (equal (car (cons a (cons b '()))) a))
ex10 (second 't first-residual? #t)
ex12 ('t steps 2)
ex13 (before 't after (equal (< '0 '1) 'nil))
ex14 ((natp (size a)) 't)
ex15 (proved stuck stuck ill-formed ill-formed ill-formed)
```

A `'t` is the answer of `J-Bob/prove`, `steps N` is the length of the solution's proof (`book 5`: the book's), and `added` lists the names that `J-Bob/define` adds to `(prelude)`; `no` and `#t` are host answers to the questions the solution asks. Exercise 11 is on paper and has no line.

*1.* The inner-first proof is as long as the book's.

*2.* Two steps are not enough, by an argument rather than a run. The claim has no `if`, so no premise can be met. A proof ends at `'t`, which has no subexpression, so the last step rewrites the whole claim with an equation without premises. The claim before it is then an instance of `(equal X X)`, `(natp (size X))`, `(car (cons 't Y))`, `(cdr (cons X 't))`, `(if X 't 't)`, `(if 't 't Y)` or `(if 'nil X 't)`, or a primitive applied to constants with the value `'t`. One step cannot make the claim one of these. Below the top, a step changes one side of the `equal` and leaves the other, which holds a variable; the sides become the same only if the step turns one into the other, and no equation without premises has `(car (cdr (cons a (cons b c))))` and `b` as its two sides. At the top, the equations that fit are `equal-swap`, which only swaps the sides, and `car/cons`, `cdr/cons`, `if-same`, `if-true` and `if-false` read backwards, which leave the claim itself where those shapes need `'t`.

*3.* With the seed `nil`, the claim is `'nil` (`scheme/j-bob.scm:481–486`), which is false.

*4.* The first six steps of the solution repeat those of `natp-len.scm`: its four base-case steps and the first two of its step case. Step 7 wraps the focus in `(if 't G 't)`, and step 8 turns that `'t` into the first premise:

`ex04-natp-len.scm`

```text {.fullwidth}
;; step 7: ((E A) (if-true (equal (natp (+ '1 (len (cdr x)))) 't) 't))
[…]
;; step 8: ((E A Q) (equal-if (natp (len (cdr x))) 't))
(if (atom x)
  't
  (if (equal (natp (len (cdr x))) 't)
    (if (natp (len (cdr x)))
      (equal (natp (+ '1 (len (cdr x)))) 't)
      't)
    't))
```

Steps 9 and 10 build `(natp '1)` the same way, `natp/+` fits at step 11, and `equal-same` and `if-same` close the proof.

*5.* In the verdict, `x` and `cdr` name the measures `x` and `(size (cdr x))`. At `'(a)` both claims evaluate to the symbol `nil`, a host value, so it prints without a quote. The first fails at its test `(natp x)`; the second at `(< (size (cdr (cdr x))) (size (cdr x)))`, since both sizes are `0`:

`ex05-measure.scm`

```text
;; totality claim, measure x
(if (natp x) (if (atom x) 't (< (cdr x) x)) 'nil)
[…]
;; at x = '(a): (natp x) (atom x) (size (cdr x)) (size (cdr (cdr x)))
(nil nil 0 0)
;; J-Bob/prove, measure (size x)
't
```

If every axiom holds for the host's values, a claim that is false at `'(a)` has no proof (an inference; {{< xref "sub:sound-float" "full" >}} shows axioms that floats falsify). The last two lines are the proof by `(size x)`. The measure `(+ '1 (size x))` takes 13 steps.

*7.* The four verdicts diagnose, in order, the book's steps, the same steps with step 2 aimed at `(2)`, with step 3 naming an unknown `car/kons`, and with the last step left out. For the second and the third, `J-Bob/step` returns

`ex07-first-no-op.scm`

```text
;; J-Bob/step, step 2 aimed at (2)
(equal (first-of (cons a (cons b '()))) a)
;; J-Bob/step, unknown theorem
(equal (first-of (pair a b)) a)
```

the claim after step 1 in one case and the original claim in the other, and nothing says which step was at fault.

*8.* All six definitions are admitted (the verdict lists the names of the first four), and `no` means that the claim did not change. The four attempts fail: a step naming `(quote a)` (a constant, not an application, so it fails `step?`), the evaluation of `(car (quote 'a 'b))` (its argument is an application of the new `quote`, not a constant), the unfolding of `(if 'nil 'a 'b)` (an `if` with three arms is never an application), and `if-same` on the two-armed `(if 'a 'b)` (the sides of `if-same` have three arms). We found no exploit, and we infer that none goes through expressions: `exprs?` tests `quote?` and `if?`, which look at shape only, before it looks anything up (`scheme/j-bob.scm:166–187`). Refusing these names would close no hole that we found.

*9.* The tactic finds 2 steps and J-Bob accepts the proof; a wrong instance, `car/cons` applied to `b`, changes nothing, and J-Bob returns the claim at that point.

*10.* `rewrite/prove+` recurses into the later proofs first, with the definitions extended by the earlier theorem, proved or not (`scheme/j-bob.scm:743–744`), and `rewrite/prove+1` rewrites a proof only when everything after it gave `'t` (`scheme/j-bob.scm:734`). So `set?/atoms` passes first, using the unproved `set?/add-atoms`, and the residual claim of `set?/add-atoms` is returned.

*11.* The run shows only which rules have a variable (`equal-if`) or an `if` (the five `if` axioms) as their left-hand side. What ACL2 does with them, and with `equal-swap` and `commute-+`, is the unchecked background of the sidenote in {{< xref "sub:acl2-dethm" "full" >}}.

*12.* `(dethm nil-is-not-empty () (equal (equal 'nil '()) 'nil))` takes two evaluations. In ACL2 `'nil` and `'()` are one constant (background), so we infer that the ACL2 copy of J-Bob would evaluate the first step to `(equal 't 'nil)` and stop; we did not run it.

*13.* With `z` the float `1e16`, both sums are the same float in CHICKEN, so `(< (+ '0 z) (+ '1 z))` evaluates to `'nil`:

`ex13-float-less.scm`

```text
;; host: (+ 0 1e16) (+ 1 1e16)
(10000000000000000.0 10000000000000000.0)
```

After the fix, `num` reads the float as `0`, so the sums evaluate to `'0` and `'1`, and step 5 finds `(< '0 '1)` at its path:

```text {.fullwidth}
;; step 4: ((1 2) (+ '1 '10000000000000000.0))
(equal (< '0 '1) 'nil)
;; step 5: ((1) (< '10000000000000000.0 '10000000000000000.0))  [no change: J-Bob stops here]
```

*14.* The step with `nat-size` changes nothing (the verdict's first entry): `equality/equation` returns the focus when the body of the theorem, past its premises, is not an `equal` ({{< xref "sub:rewriting-kinds" "full" >}} and {{< xref "sub:theorems-equal" "full" >}}). With the body `(equal (natp (size x)) 't)`, as `nat-size=`, the same step gives `'t` (the second entry); `ex14-nat-size.out` also shows `nat-size=` and `if-true` turning `(if (natp (size a)) 'yes 'no)` into `'yes`.

*15.* The two `stuck` cases are `(dethm z () 'nil)` without steps and a recursive `defun` with the seed `nil`; the `ill-formed` ones are an unknown theorem in a step, a name already defined, and definitions with a duplicate. `J-Bob/prove` answers `'nil` to all five.

## Further reading {#sub:ex-reading}

{{< thm kind="background" >}}

The descriptions are ours, from memory. *The book*: Friedman and Eastlund {{< cite "littleprover" >}}; `little-prover.scm` transcribes its proofs ({{< xref "sec:book" "full" >}}). *The Boyer–Moore logic*: Boyer and Moore {{< cite "boyermoore1979" >}}, a logic of total recursive functions with induction, and the manual of their prover, Nqthm {{< cite "boyermoore1998" >}}. *ACL2*: Kaufmann, Manolios and Moore {{< cite "kmm2000" >}}, a textbook; Kaufmann and Moore {{< cite "kaufmannmoore1997" >}}, a precise description of the logic; and the ACL2 documentation {{< cite "acl2doc" >}}, in particular the topics DEFUN, DEFTHM, RULE-CLASSES, INDUCTION, ORDINALS and PROOF-BUILDER. The proof-builder is the part of ACL2 closest to J-Bob's paths and steps ({{< xref "sec:acl2" "full" >}}). *Dracula*: {{< cite "dracula" >}}, a Racket package for ACL2, which according to the J-Bob README includes J-Bob (`README.md:6–7`). *Trusted checkers*: Barendregt and Wiedijk {{< cite "barendregtwiedijk2005" >}}, on the de Bruijn criterion. *Dependent types*, for contrast: Friedman and Christiansen {{< cite "littletyper" >}}, where a proof is a program whose type is the theorem, and the author's tutorial on its checker, Pie {{< cite "nocentini2026pie" >}}, whose form this tutorial follows.

{{< /thm >}}
