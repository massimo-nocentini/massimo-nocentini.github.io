---
title: "Propositions as types, Absurd, Trivial and the universe"
weight: 20
label: "sec:logic"
math: true
draft: false
---

{{< xref "sec:equality" "full" >}} treated `=` as a type whose elements are proofs.
This section extends that reading to all of Pie's types, which is the
Curry–Howard correspondence.
It then looks at `Absurd`, which has no elements, and `Trivial`, which
has exactly one, and at their unusual equality rules.
It ends with the universe `U` and with what Pie does to keep `U` out of
itself.

## Curry–Howard {#sub:logic-ch}

A type can be read as a proposition, and an element of the type as a proof of
it{{< cite "howard1980" >}}.

{{< margintable caption="Reading Pie types as propositions. The arrow $→$ in the logic column is implication." label="tab:curry-howard" >}}
| logic | Pie type |
|:------|:---------|
| $\forall x{:}A.\,P$ | `(Π ((x A)) P)` |
| $P \rightarrow Q$ | `(→ P Q)` |
| $\exists x{:}A.\,P$ | `(Σ ((x A)) P)` |
| $P \wedge Q$ | `(Pair P Q)` |
| $P \vee Q$ | `(Either P Q)` |
| $\top$ | `Trivial` |
| $\bot$ | `Absurd` |
| $\neg P$ | `(→ P Absurd)` |
| $a = b$ | `(= A a b)` |
{{< /margintable >}}

{{< xref "tab:curry-howard" "full" >}} lists the translation.
Pie has no separate logic.
The checker that accepts a proof is the same checker that accepts a program,
and a proof normalizes like any other expression.

The proofs are constructive.
A proof of $\exists m.\, m = n+1$ is a pair whose `car` is the witness $m$,
so we can take the witness out of the proof and compute with it:

`succ-exists.pie`

```scheme
(claim succ-exists
  (Π ((n Nat))
    (Σ ((m Nat))
      (= Nat m (add1 n)))))
(define succ-exists
  (λ (n)
    (cons (add1 n) (same (add1 n)))))
(succ-exists 4)
(car (succ-exists 4))
```

```text
(the (Σ ((m Nat))
      (= Nat m 5))
  (cons 5
    (same 5)))
(the Nat 5)
```

A predicate is a function into `U`, such as `Even` of
{{< xref "sub:motives-either" "full" >}}, which sends $n$ to a Σ-type that pairs a
`half` with a proof that $n$ is its double.
A proof of a disjunction says which side holds, as the run of
`even-or-odd` there shows.
A proof of a negation is a function into `Absurd`, the subject of the next
subsection.

## Absurd and ex falso {#sub:logic-absurd}

`Absurd` is the empty type.
It synthesizes `U` like any other type
(`typechecker.rkt:415–416`), but it has no constructor, so a closed
expression of type `Absurd` must contain a hole, as
`(the Absurd TODO)` does ({{< xref "sub:context-omits" "full" >}}).
Its only eliminator is `ind-Absurd`, the principle *ex falso
quodlibet*:

$$
\dfrac{\Gamma \vdash t \Leftarrow \mathsf{Absurd} \rightsquigarrow t' \qquad \Gamma \vdash m \Leftarrow \mathsf{U} \rightsquigarrow m'}{\Gamma \vdash \texttt{(ind-Absurd}\ t\ m\texttt{)} \Rightarrow m' \rightsquigarrow \texttt{(ind-Absurd}\ t'\ m'\texttt{)}} \; (\text{IndAbsurd})
$$

The code follows the rule premise by premise
(`typechecker.rkt:417–420`):

```racket {linenos=inline,linenostart=417}
     [`(ind-Absurd ,tgt ,mot)
      (go-on ((tgt-out (check Γ r tgt 'ABSURD))
              (mot-out (check Γ r mot 'UNIVERSE)))
        (go `(the ,mot-out (ind-Absurd ,tgt-out ,mot-out))))]
```

The motive is a type, not a function from `Absurd` to types as in the other
`ind-` forms ({{< xref "tab:motives" "full" >}}).
When the result type should mention the target `x`, the motive can
mention `x` directly, because `x` is already in Γ.

There is no constructor to compute with, so `ind-Absurd` never reduces.
`do-ind-Absurd` has a clause for a neutral target and no other
(`normalize.rkt:239–243`):

```racket {linenos=inline,linenostart=239}
(define (do-ind-Absurd tgt-v mot-v)
  (match (now tgt-v)
    [(NEU (!! ABSURD) ne)
     (NEU mot-v
          (N-ind-Absurd ne (THE 'UNIVERSE mot-v)))]))
```

{{< marginnote >}}The bare `ABSURD` at line 241 is a pattern variable, not the
symbol `'ABSURD`, so the clause accepts a neutral of any type.
This is harmless on well-typed input ({{< xref "sub:nbe-corners" "full" >}}).{{< /marginnote >}}In a well-typed program the target is always a neutral value of type
`Absurd` (a variable, a hole, or a stuck elimination), so this single case
suffices.

`efq.pie`

```scheme
(claim efq (Π ((A U)) (→ Absurd A)))
(define efq (λ (A bot) (ind-Absurd bot A)))
efq
```

```text
[…]
  (λ (A bot)
    (ind-Absurd (the Absurd bot)
       A)))
```

Read-back inserted the annotation `(the Absurd bot)`, for a reason given
in {{< xref "sub:logic-eta" "full" >}}.

To refute an equation between distinct constructors, the standard technique
is to transport a trivial proof along it with `replace`
({{< xref "sub:equality-replace" "full" >}}).
The motive sends `0` to `Trivial` and every `add1` to
`Absurd`:

`zero-not-one.pie`

```scheme
(claim zero-not-one (→ (= Nat 0 1) Absurd))
(define zero-not-one
  (λ (p)
    (replace p
      (λ (n) (which-Nat n Trivial (λ (k) Absurd)))
      sole)))
zero-not-one
```

```text
(the (→ (= Nat 0 1)
       Absurd)
  (λ (p)
    (the Absurd
      (replace p
[…]
        sole))))
```

`replace` checks its base against the motive at `from`, which computes
to `Trivial`, so `sole` fits.
It synthesizes the motive at `to`, which computes to `Absurd`
(`typechecker.rkt:427–440`).
The motive has to be written with a non-dependent eliminator such as
`which-Nat`, which synthesizes the type of its base, and `Trivial`
synthesizes `U` (`typechecker.rkt:356–357`).
An `ind-Nat` motive would have to return `U`, which is impossible
({{< xref "sub:motives-large" "full" >}}).
The normal form keeps the `replace`, because its target `p` is a
variable, and wraps it in `(the Absurd …)` because its type is `Absurd`.

## η for Trivial and Absurd {#sub:logic-eta}

`Trivial` has one element, `sole`, which synthesizes `Trivial`
(`typechecker.rkt:358–359`).
It has no eliminator, since taking `sole` apart teaches nothing, but it
has an η-rule, which makes every expression of type `Trivial`, a variable
included, definitionally equal to `sole`.
The rule lives in read-back, which ignores the value entirely when the type is
`Trivial` (`normalize.rkt:592`):

```racket {linenos=inline,linenostart=592}
    [('TRIVIAL _) 'sole] ;; η-expansion
```

`trivial-eta.pie`

```scheme
(check-same (→ Trivial Trivial) (λ (x) sole) (λ (y) y))
(the (→ Trivial (Pair Trivial Trivial))
  (λ (x) (cons x x)))
(the (Π ((x Trivial) (y Trivial)) (= Trivial x y))
  (λ (x y) (same sole)))
```

```text
(the (→ Trivial
       (Pair Trivial Trivial))
  (λ (x)
    (cons sole sole)))
(the (→ Trivial Trivial
       (= Trivial sole sole))
  (λ (x y)
    (same sole)))
```

The `check-same` succeeds silently.
In the first result the body `(cons x x)` has become
`(cons sole sole)`.
In the second the variables have vanished from the printed type.
Read-back turned `x` and `y` into `sole`, and the resugarer then
printed the Π, which no longer mentions its variables, as an arrow
({{< xref "sub:checking-printing" "full" >}}).

`Absurd` has no closed elements, so a rule that makes all of its elements
equal only identifies hypothetical proofs, such as two variables of type
`Absurd`.
Pie has this rule, in two halves.
Read-back wraps every neutral of type `Absurd` in an annotation
(`normalize.rkt:596–599`, and the same for the target of a stuck
`ind-Absurd` at 656–659):

```racket {linenos=inline,linenostart=596}
    [('ABSURD (NEU _ ne))
     ;; This type annotation is half of the η law. See the
     ;; implementation of α-equiv? for the other half.
     `(the Absurd ,(read-back-neutral Γ ne))]
```

α-equivalence then equates any two annotated terms, whatever is inside
(`alpha.rkt:69–70`):

```racket {linenos=inline,linenostart=69}
    ;; η for Absurd relies on read-back inserting an annotation
    [(`(the Absurd ,_) `(the Absurd ,_)) #t]
```

{{< marginnote >}}Neither half works alone. Without the annotation, α-equivalence
would compare `x` with `y` by name. Without the α-rule, the annotation
would be inert.{{< /marginnote >}}So any two proofs of `Absurd` are equal. The next file uses the rule three
times:

`absurd-eta.pie`

```scheme
(check-same (→ (→ (= Nat 2 3) Absurd)
               (→ (= Nat 2 3) Absurd)
               (→ (= Nat 2 3) Absurd))
  (λ (f g) f)
  (λ (f g) g))
(check-same (→ Absurd Absurd Nat)
  (λ (x y) (ind-Absurd x Nat))
  (λ (x y) (ind-Absurd y Nat)))
(claim abs-eta (Π ((x Absurd) (y Absurd)) (= Absurd x y)))
(define abs-eta (λ (x y) (same x)))
abs-eta
```

```text
(the (Π ((x Absurd)
         (y Absurd))
      (= Absurd
        (the Absurd x)
        (the Absurd y)))
  (λ (x y)
    (same (the Absurd x))))
```

`same` needs `x` ≡ `x` and `y` ≡ `x` at `Absurd`,
and the second holds by the rule above.
The two `check-same`s succeed silently.
The first compares two proofs of a negation, `f` and `g`.
Π-η applies both to a fresh variable, and the two results are neutrals of type
`Absurd`.
The second compares two stuck `ind-Absurd`s, whose targets read back
inside the annotation.

The rule identifies elements of `Absurd`, not everything in a context that
contains one.
Under a hypothesis `x : Absurd`, `(ind-Absurd x Nat)` and `0`
are still different `Nat`s, and `check-same` rejects them
(`absurd-no-collapse.pie`).{{< marginnote >}}Other systems differ here.
Agda has η for record types, which covers its unit type, but no definitional η
for its empty type. In Lean 4, `False` lives in `Prop`, which has
definitional proof irrelevance, so any two proofs of `False` are
definitionally equal.{{< /marginnote >}} {{< xref "tab:eta" "full" >}} in {{< xref "sub:nbe-readback" "full" >}} collects all of Pie's η-rules.

## The universe U {#sub:logic-universe}

Types are values, so they need a type of their own.
That type is `U`.
Four rules govern it:

$$
\dfrac{}{\Gamma \vdash \mathsf{U}\ \mathsf{type}} \; (\text{UType})
\qquad\qquad
\dfrac{}{\Gamma \vdash \mathsf{Nat} \Rightarrow \mathsf{U}} \; (\text{NatU})
$$

$$
\dfrac{\Gamma \vdash A \Leftarrow \mathsf{U} \rightsquigarrow A' \qquad \Gamma, x{:}A' \vdash B \Leftarrow \mathsf{U} \rightsquigarrow B'}{\Gamma \vdash \texttt{(}\Pi\ \texttt{((}x\ A\texttt{))}\ B\texttt{)} \Rightarrow \mathsf{U} \rightsquigarrow \texttt{(}\Pi\ \texttt{((}x\ A'\texttt{))}\ B'\texttt{)}} \; (\text{PiU})
$$

$$
\dfrac{\Gamma \vdash e \Leftarrow \mathsf{U} \rightsquigarrow c}{\Gamma \vdash e\ \mathsf{type} \rightsquigarrow c} \; (\text{ElU})
$$

{{< sc "UType" />}} is the line `['U (go 'U)]` of `is-type`
(`typechecker.rkt:96`), {{< sc "NatU" />}} is at line 205, and the other
base types are alike.
{{< sc "PiU" />}} is at 226–235: a type former is in `U` only if its parts
are, and Σ, `List`, `=`, `Vec` and `Either` follow the same
pattern ({{< xref "tab:types" "full" >}}).
{{< sc "ElU" />}}, the last clause of `is-type`
(`typechecker.rkt:179–192`), applies when no type former matches and
asks whether the expression checks against `U`.{{< marginnote >}}Martin-Löf distinguishes universes “à la Russell”, whose elements
are themselves types, from universes “à la Tarski”, which need a decoding
function, often called $\mathsf{El}${{< cite "martinlof1984" >}}. Pie's `U` is of the
first kind.{{< /marginnote >}} There is no decoding step, so a defined `Pear : U` can appear after
`the`, as below.

What is missing is a rule that gives `U` itself a type.
`synth` has a clause for `U`, and it fails
(`typechecker.rkt:206–208`):

```racket {linenos=inline,linenostart=206}
     ['U (stop (src-loc e)
               `(U
                 "is a type, but it does not have a type."))]
```

`U-in-U.pie`

```scheme
(the U U)
```

```text
 U is a type, but it does not have a type.
  location...:
   U-in-U.pie:2:7
```

So there are two different judgments.
“$A$ type” says that $A$ may be used as a type.
“$A \Leftarrow \mathsf{U}$” says that $A$ is an element of the universe.
Every element of `U` is a type, by {{< sc "ElU" />}}, but the converse fails.
`U` is a type and not an element of `U`.
Any type built from `U`, such as `(List U)` or
`(Π ((A U)) (→ A A))`, is also a type and not an element of `U`.
For the `List` case, `is-type` checks the element type with
`is-type` (161–163), while the `U` rule checks it against `U`
(408–410).
The next program shows both sides; the comments number the forms that print.

`universe.pie`

```scheme
(claim Pear U)
(define Pear (Pair Nat Nat))
(the Pear (cons 3 5)) ; (1)
(claim types (List U))
(define types (:: Nat (:: Atom nil)))
types ; (2)
(Π ((A U)) (→ A A)) ; (3)
(the (Π ((A U)) U) (λ (B) B)) ; (4)
U ; (5)
(claim id (Π ((A U)) (→ A A)))
(define id (λ (A a) a))
(id Nat 3) ; (6)
```

```text
(the (Pair Nat Nat)
  (cons 3 5))
(the (List U)
  (:: Nat
    (:: Atom nil)))
(Π ((A U))
 (→ A
   A))
(the (→ U
       U)
  (λ (B)
    B))
U
(the Nat 3)
```

`(List U)` is a type with an inhabitant, a list of two types.
A function from types to types, `(λ (B) B)`, is fine too.
Its type `(→ U U)` is a type but not an element of `U`.
In (6), `id` takes the type `Nat` as its first argument.
`(Π ((A U)) (→ A A))` and `U` print without `the`, because
synthesis fails for them ({{< xref "sub:checking-toplevel" "full" >}}).

Treating such a type as an element of `U`, as in `(the U (List U))`,
fails with the same message, located at the inner `U`
(`List-U.pie`).

Pie is therefore *predicative*.
A type that quantifies over all types is not itself one of the types it
quantifies over, so the polymorphic `id` cannot be applied to its own type
(`id-self.pie`).
A universe that contains itself, $\mathsf{U} : \mathsf{U}$, makes the type
theory inconsistent.
This is Girard's paradox{{< cite "girard1972" >}}, simplified by Hurkens{{< cite "hurkens1995" >}}.
Martin-Löf's predicative type theory avoids it by keeping each
universe out of itself{{< cite "martinlof1975" >}}.

{{< marginnote >}}Agda has a hierarchy `Set` $\ell$ with universe polymorphism over levels.
Rocq has a cumulative hierarchy `Type@{i}` and, in
addition, an impredicative universe `Prop`.
Lean 4 has a non-cumulative hierarchy `Sort u` with universe
polymorphism, whose bottom `Sort 0` is the impredicative `Prop`.
{{< xref "tab:compare" "full" >}} in {{< xref "sec:context" "full" >}} compares the systems.{{< /marginnote >}}
Most systems then add a tower of universes $\mathsf{U}_0 : \mathsf{U}_1 : \mathsf{U}_2 : \cdots$, so that `(Π ((A U)) (→ A A))` would live in the
next universe up.
Pie stops at one.
It has no hierarchy, no cumulativity and no universe polymorphism.
Types built from `U` can be written and used, but nothing classifies them.
In exchange the checker needs no universe levels and no constraints between
them.
