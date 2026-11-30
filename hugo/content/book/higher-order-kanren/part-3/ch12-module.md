---
title: "The module (aux kanren lambda)"
weight: 30
label: "ch:module"
math: true
draft: false
---

## What and why {.unnumbered}

{{< xref "ch:micro" "full" >}} took `(aux kanren micro)` apart and ended, in {{< xref "sec:micro-ext" "full" >}}, with the list of points an extension
cannot reach from outside: the state has no free slot, and the unifier, the walkers and the reifier are closed.
{{< xref "ch:design" "full" >}} opened exactly those points with a small, λ-agnostic protocol of hooks and explained why the
proposal is a client module of that protocol rather than a native engine. This chapter is about the client
itself: the module `(aux kanren lambda)`, which brings into `(aux kanren micro)` the three ingredients of Part I,

- λ-tree syntax ({{< xref "ch:lambdatree" "full" >}}): object-level binders are meta-level abstractions;
- higher-order pattern unification, $L_\lambda$ ({{< xref "ch:hounif" "full" >}}), with universe levels in place of the
  mixed prefix and with non-patterns suspended (“dynamic $L_\lambda$”);
- universal and hypothetical goals, {{< sc "generic" />}} and {{< sc "augment" />}}, over hereditary Harrop formulas ({{< xref "ch:hh" "full" >}}).

The chapter is the formal heart of the proposal. It states what the terms are ({{< xref "sec:module-terms" "full" >}}),
what the module keeps in the state ({{< xref "sec:module-state" "full" >}}), the unification rules with their side
conditions and the termination argument ({{< xref "sec:module-unif" "full" >}}), the rules for `∀°` and `⊃°` and
why levels make them sound ({{< xref "sec:module-hh" "full" >}}), how micro's disequality, absence and type constraints
read λ-terms ({{< xref "sec:module-stores" "full" >}}), how answers are printed ({{< xref "sec:module-reify" "full" >}}), and, as a
reference, the exported API ({{< xref "sec:module-api" "full" >}}). The curated book examples are the subject of
{{< xref "ch:examples" "full" >}}; the known limits, the costs and the merge are in {{< xref "ch:roadmap" "full" >}}.

The module is `src/aux.kanren.lambda.scm`, 1427 lines, 984 of them neither blank nor
comment, on `master` since the commits of {{< xref "sec:roadmap-merge" "full" >}}. Its suites are
`src/test/microkanren-lambda.scm` (93 cases, 421 assertions) and
`src/test/microkanren-lambda-limits.scm` (6 cases), with the book's
programs in `src/test/microkanren-lambda-programs.scm`; the prototype it was
ported from stays in `doc/hol-kanren/prototype/`, frozen at
`f84cf9c`. Every Scheme snippet below was run on the merged tree, `master` at
`c0ff08c`; its output is pasted verbatim under it. The snippets import

```scheme {.fullwidth}
(import scheme (chicken base) (chicken pretty-print)
        (chicken condition) (chicken memory representation)
        (aux base) (aux stream) (aux kanren micro) (aux kanren micro show)
        (aux kanren lambda))
```

Several of them use a *probe*: a goal that prints part of the state and succeeds. A goal of `(aux kanren micro)` is a
procedure from a state to a stream of states ({{< xref "def:micro-goal" "full" >}}), so a probe is three lines; each snippet
shows the one it uses.

## Terms {#sec:module-terms}

### Four records

First-order structure stays Scheme data, exactly as in `(aux kanren micro)`: pairs, vectors, foreign records and atoms
({{< xref "def:micro-term" "full" >}}). The module adds four record types, defined at the top of the file:

```scheme {.fullwidth}
(define-record μkanren-lam hint body)        ; λ.body, locally nameless
(define-record μkanren-app head args)        ; head applied to a list of arguments
(define-record μkanren-eigen name level id)  ; a scoped constant of GENERIC
(define-record μkanren-bvar index)           ; a de Bruijn index, only inside bodies
```

{{< definition note="λ-terms of the module" label="def:module-terms" >}}

Extend the terms of `(aux kanren micro)` ({{< xref "def:micro-term" "full" >}}) with

$$
  t \;::=\; \dots \;\mid\; c^{\ell} \;\mid\; \#i \;\mid\; \lambda^{h}.\,t \;\mid\; t\;@\;\langle t_1,\dots,t_n\rangle
$$

where $c^\ell$ is an eigenvariable of level $\ell\in\mathbb N\cup\{\infty\}$ (`μkanren-eigen`), $\#i$ a
bound variable with de Bruijn index $i\ge 0$ (`μkanren-bvar`), $\lambda^h.t$ an abstraction whose binder
carries the printing hint $h$, a symbol (`μkanren-lam`), and $t\,@\,\bar t$ an application with $n\ge 1$
(`μkanren-app`). A term is *locally closed* when every $\#i$ in it lies below at least $i+1$
abstractions. Only locally closed terms are ever bound to variables or stored in constraints.

{{< /definition >}}

The representation is *locally nameless* {{< cite "Chargueraud2012" >}}: bound variables are de Bruijn indices
{{< cite "deBruijn1972" >}}, free ones are names (logic variables and eigenvariables). Three design choices follow
from it.

- **The hint is only for printing**, and it is an *interned* symbol. The binder's identity is
  its position. Two terms built alike are therefore `equal?`, so λ-terms can be grouped by
  `groupby°` and compared by the host.
- **An eigenvariable's identity is its `id`**, an uninterned symbol, compared with `eq?`.
  Its `name` is a hint and its `level` is the universe it lives in ({{< xref "sec:module-state" "full" >}}).
  Level $\infty$ (`+inf.0`) marks the names that the unifier opens when it descends under binders and
  the placeholders that `ƛ` uses while building a body.
- **The first 64 bound variables are preallocated** in a vector, so the common indices allocate
  nothing.

The de Bruijn operations (shift, instantiate, close) never walk the substitution: a term bound to a variable
is locally closed, so a binding never contributes a loose index. Instantiation shifts the substituted term
only when it has loose indices itself, which is decided once per instantiation.

### The constructors `ƛ` and `@`

The user never builds these records by hand. Two constructors give the surface syntax of λ-tree terms:

```scheme {.fullwidth}
(define-syntax ƛ
  (syntax-rules ()
    ((_ () body) body)
    ((_ (x y ...) body) (μkanren-abstract 'x (λ (x) (ƛ (y ...) body))))))

; λ.(f p), with the placeholder p closed into #0
(define (μkanren-abstract name f)
  (let1 (p (μkanren-eigen* name +inf.0))
    (μkanren-lam/η name (μkanren-close (f p) p))))

(define (@ f . args) (μkanren-beta f args))   ; β at once on an abstraction
```

`(ƛ (x) body)` binds the *Scheme* variable `x` to a fresh placeholder eigenvariable while
`body` is evaluated, then closes that placeholder into the index #0. The object binder is thus a Scheme
binder: shadowing, lexical scope and quasiquotation all behave as a Scheme programmer expects, which is the
point of λ-tree syntax [MN p. 177]. Two invariants are enforced at construction.

- **η-short.** `μkanren-lam/η` builds $\lambda x.\,(h\,\bar a\,x)$ as $h\,\bar a$ when $x$ is not
  free in $h\,\bar a$. The unifier builds its abstractions the same way. This matters because micro's own
  occurs check runs before any hook can see an equation: $\lambda x.\,(F\,x) = F$ holds by η, but in
  η-long form micro would see $F$ inside the value it binds $F$ to and fail; built η-short, the left side
  *is* $F$ and the equation is trivial.
- **β at construction.** `@` applied to an abstraction β-reduces at once, and nested
  applications are flattened: `(@ (@ f a) b)` is `(@ f a b)`.

{{< example note="Construction and printing" label="ex:module-construct" >}}

Every record has a printer that shows its term as data. The raw record of $\lambda x.\,(f\ x)$ shows the hint
`x` and the index in the body:

```scheme {.fullwidth}
(ƛ (x y) (cons x y))
(record->vector (ƛ (x) `(f ,x)))     ; from (chicken memory representation)
(equal? (ƛ (x) `(f ,x)) (ƛ (x) `(f ,x)))
(equal? (ƛ (x) x) (ƛ (y) y))
(μkanren-α=? (ƛ (x) x) (ƛ (y) y))
(@ (ƛ (x) `(g ,x ,x)) 'a)
(ƛ (x) (@ 'g x))
(ƛ (x) `(g ,x))
(@ 'g 'a)
(equal? (@ 'g 'a) '(g a))
(ƛ (a) (ƛ (a) a))
```

```text {.fullwidth}
  => (ƛ (x y) (x . y))
  => #(aux.kanren.lambda#μkanren-lam x (f #<aux.kanren.lambda#μkanren-bvar>))
  => #t
  => #f
  => #t
  => (g a a)
  => g
  => (ƛ (x) (g x))
  => (@ g a)
  => #f
  => (ƛ (a a1) a1)
```

Line by line: nested binders print merged, `(ƛ (x y) ...)`; the body of a `μkanren-lam` holds an
index, not the name; terms built alike are `equal?`; α-variants with *different* hints are not
`equal?` but are α-equal; `@` reduced the redex; $\lambda x.\,(g\,x)$ written with `@` is the
η-redex of $g$ and was built as `g`; written with a quasiquoted list it is no η-redex (the list
`(g x)` is data, not an application), so it stays an abstraction; the λ-tree application of a constant
prints with `@` and is not the list `(g a)`; shadowing is lexical, and the printer renames the
inner binder apart ({{< xref "sec:module-reify" "full" >}}).

{{< /example >}}

### Three kinds of application

An application is classified by its head *after walking it* in the current substitution:

{{< definition note="Flexible, β-redex, rigid; head normal form" label="def:module-hnf" >}}

An application $h\,@\,\bar t$ is *flexible* if $h$ walks to an unbound logic variable, a
*β-redex* if $h$ walks to an abstraction, and *rigid* otherwise (a constant, an eigenvariable, a
bound variable). The *head normal form* $\mathrm{hnf}(t)$ (`μkanren-hnorm`) walks $t$, flattens
nested applications, contracts head β-redexes, and contracts an abstraction whose body has *become* an
η-redex through a binding (e.g. $\lambda x.\,F\,(G\,x)$ once $G:=\lambda z.z$).

{{< /definition >}}

Under the $L_\lambda$ restriction every contraction hnf performs is a $\beta_0$ renaming
({{< xref "def:lambdatree-beta0" "full" >}}). On instantiated heads `@` gives full β, which is what the book calls
dynamic $L_\lambda$ [MN p. 225–226].

```scheme {.fullwidth}
(μkanren-hnorm (@ (ƛ (x) (@ x 'b)) (ƛ (y) `(g ,y ,y))) μkanren-state-empty)
(°->list #f (fresh° (q F) (=° q (@ F 'a))))
(°->list/datum (fresh° (q F) (=° q (list F (@ F 'a))) (=° F (ƛ (z) `(h ,z)))))
```

```text {.fullwidth}
(g b b)
((λ (α) (@ α 'a)))
(((ƛ (z) (h z)) (h a)))
```

The second answer is a flexible term, printed as `(@ α 'a)`; once $F$ is bound (third line) the same
term is a β-redex and its value is `(h a)`.

### Scheme lists versus λ-tree application

The object language of the book's programs is written with Scheme lists, as `(aux kanren micro)` always did:
$\mathtt{abs}\ M$ is `` `(abs ,M) ``, $\mathtt{app}\ M\ N$ is `` `(app ,M ,N) ``, with $M$ a meta-level
abstraction for a binder. The λ-tree application `(@ 'g 'a)` and the list `'(g a)` are distinct terms
and never unify:

```scheme {.fullwidth}
(°->list #f (fresh° (q) (=° (@ 'g 'a) '(g a))))
```

```text {.fullwidth}
  => ()
```

This is deliberate. One of the three prototypes identified the two (a spine notation for lists) and lost
commutativity of conjunction: with η, the same pair of goals gave different answers in the two orders. Keeping
lists as data and `@` as the only application keeps `(aux kanren micro)`'s first-order unification untouched for lists,
and confines the higher-order rules to terms that contain a λ-record.

{{< thm kind="pitfall" note="What is and is not an η-redex" >}}

η-contraction applies to λ-tree applications only. `(ƛ (x) (@ 'g x))` *is* `g`, but
`` (ƛ (x) `(g ,x)) `` is an abstraction over a two-element list, and stays one. The module is untyped, so it
cannot η-*expand* a term against its type: η-expansion happens only on demand, when one side of an
equation is an abstraction (rule {{< sc "η" />}} below), as in Miller's untyped treatment
{{< cite keys="Miller1991" note="§9.3" >}}. A rigid list such as `'(g a)` therefore equals an abstraction only when the
abstraction's body equals the λ-tree application `(@ '(g a) x)` of the list to the bound variable (and
`ƛ` already builds such an η-redex as the list itself); never when the body is a list such as
`` `(g a ,x) ``.

{{< /thm >}}

## The extension's state {#sec:module-state}

### The record in `X`

The protocol gives `(aux kanren micro)`'s state a slot `X` that micro copies but never reads
({{< xref "ch:design" "full" >}}). The module keeps one record in it (`aux.kanren.lambda.scm:231–240`):

```scheme {.fullwidth}
(define-record μkanren-hh depth top L Ln Γ E N W)
(define μkanren-hh0 (make-μkanren-hh 0 0 empty/sbral 0 '() '() '() empty/sbral))
(define (μkanren-hh s) (let1 (x (μkanren-state-X s)) (if (null? x) μkanren-hh0 x)))
```

`X` = `'()`, the value in `μkanren-state-empty`, reads as “everything empty”, so the
initial state of every runner works unchanged.

{{< definition note="The λ state" label="def:module-state" >}}

The record $\langle d,\ \mathit{top},\ L,\ L_n,\ \Gamma,\ E,\ N,\ W\rangle$ holds:

- **$d$ (`depth`)**\
  the current universe level, raised by `∀°` for the extent of its body;
- **$\mathit{top}$**\
  the highest level reached so far in this branch;
- **$L,\,L_n$**\
  the levels of the logic variables: $L$ is a skew-binary random-access list (`aux`'s
  `sbral`) indexed like the substitution $S$, holding the levels of the variables with index
  $<L_n$. The level of variable $i$ is

  $$
    \ell(i) \;=\; \begin{cases} 0 & i<0 \text{ (a reified variable)}\\
                                 L[L_n-1-i] & 0\le i<L_n\\
                                 d & i \ge L_n \end{cases}
  $$

  so a variable created since $L$ was last extended has the current depth. $L$ is padded with $d$ exactly
  when the depth changes and whenever the unifier creates a variable of another level; lookup is
  $O(\log n)$;
- **$\Gamma$**\
  the assumed clauses: an alist from a relation to its clauses, most recent first, one entry
  per distinct relation;
- **$E$**\
  the suspended constraints: equations `(= u v)` outside $L_\lambda$ (or bindings whose scope check
  a non-pattern decides), types `(tag tag u)` on flexible terms, and absentos `(absent d u)` whose
  datum outlived its eigenvariable's scope;
- **$N$**\
  the disequalities that involve λ-terms or eigenvariables, as `(reading u . v)`. micro's D never
  holds one ({{< xref "sec:module-stores" "full" >}});
- **$W$**\
  an sbral indexed like $S$: for each variable, the ids of the prefixes of D that reach it where
  micro's records do not list them, below a compound side or through a binding. It lets the
  `post` hook find the prefixes a binding reaches without walking D ({{< xref "sec:module-stores" "full" >}}).

{{< /definition >}}

Levels are the module's whole account of quantifier order. A logic variable created at depth $d$ stands for
an $\exists$ placed after the first $d$ universals of its branch; an eigenvariable created by the $(d{+}1)$-th
`∀°` has level $d+1$. The binding conditions of Nadathur, Jayaraman and Kwon {{< cite "NadathurJayaramanKwon1995" >}}
({{< xref "def:rules-binding" "full" >}} and {{< xref "def:lkanren-ui" "full" >}}) are then stated on levels: a variable of level $\ell$ may be bound
only to a term whose eigenvariables have level $\le\ell$, and the variables of level $>\ell$ in that term are
*lowered* to $\ell$.

### Copied, never mutated

The record is immutable. Every change builds a new one with `μkanren-hh-with`, a keyword-argument copy, and
installs it with `(μkanren-state-with s X: x)`. Since a state is a value and `or°` gives each branch the
state it was given, two branches can never see each other's depth, Γ or suspended constraints. What needs
care is the *end* of a scope: `∀°` and `⊃°` change the record for their body only, and each
answer of the body must give the change back. Both do so on every answer state ({{< xref "sec:module-hh" "full" >}}). The
following probe shows depth and levels through two nested `∀°`:

```scheme {.fullwidth}
(define ((probe label . vars) s)
  (display label) (display ": depth ") (display (μkanren-λ-depth s))
  (display ", levels ") (write (map (λ (v) (μkanren-λ-level v s)) vars))
  (display ", E ") (write (μkanren-λ-delayed s))
  (display ", N ") (write (μkanren-λ-disequalities s)) (newline)
  (✓° s))
(°->list #f
  (fresh° (q)
    (probe "start" q)
    (∀° (x)
      (fresh° (Y)
        (probe "inside ∀x" q Y)
        (∀° (z) (fresh° (W) (probe "inside ∀x∀z" q Y W)))
        (probe "back in ∀x" q Y)
        (=° (@ q x) (@ Y x x))
        (probe "after q x = Y x x" q Y)))
    (probe "after ∀x" q)))
(°->list #f (fresh° (q) (or° (∀° (x) (probe "branch 1" q) (=° q 1))
                              (and° (probe "branch 2" q) (=° q 2)))))
```

```text {.fullwidth}
start: depth 0, levels (0), E (), N ()
inside ∀x: depth 1, levels (0 1), E (), N ()
inside ∀x∀z: depth 2, levels (0 1 2), E (), N ()
back in ∀x: depth 1, levels (0 1), E (), N ()
after q x = Y x x: depth 1, levels (0 1), E (), N ()
after ∀x: depth 0, levels (0), E (), N ()
((λ (α) (ƛ (x) (@ α x x x))))
branch 1: depth 1, levels (0), E (), N ()
branch 2: depth 0, levels (0), E (), N ()
((λ () 1) (λ () 2))
```

{{< thm kind="tutorial" note="Reading the probe" >}}

$q$ is created at depth 0, $Y$ inside `∀° (x)` at depth 1, $W$ at depth 2; after each `∀°` the depth
is back where it was. Written as a mixed prefix, the goal is $\exists q\,\forall x\,\exists Y\,\forall z\,\exists W$,
and each level is the number of universals to the left of the quantifier: $q{:}0$, $x{:}1$, $Y{:}1$, $z{:}2$,
$W{:}2$. The equation $q\,x \doteq Y\,x\,x$ is solved inside the scope, and its answer shows the
levels at work. $q$ has level 0 and its argument $x$ (level 1) is a pattern for it, so the unifier eliminates
$q$: $q := \lambda x.\,t'$ where $t'$ is $Y\,x\,x$ with $x$ turned into the bound variable. But $Y$ has
level 1 and $q$ level 0: $q$'s value may not mention a variable that could see $x$ unless $x$ is passed
explicitly. $Y\,x\,x$ is no pattern ($x$ is repeated), but both its arguments are $q$'s own argument $x$,
so none of them has to be dropped. $Y$ is therefore *lowered* and *raised* at once, $Y := \lambda a\,b.\,Y'\,a\,b\,x$ with
$\ell(Y')=0$, and $q := \lambda x.\,Y'\,x\,x\,x$. The answer `(ƛ (x) (@ α x x x))` is that binding; the
rules responsible are {{< sc "FR" />}} and case (6c) of variable elimination, {{< xref "def:module-elim" "full" >}}. The last
two lines show the branches: `∀°` raised the depth in branch 1 only.

{{< /thm >}}

The module's hooks keep the protocol invariants E1–E6 of {{< xref "def:design-invariants" "full" >}}; in particular, every
function of the module that may leave the state unchanged is written to return it `eq?` (E1).

## Unification {#sec:module-unif}

### Where the rules run

`(aux kanren micro)`'s unifier `μkanren-state-unify` still does all first-order work: variables, pairs, vectors, foreign
records and atoms. Through the protocol's `unify` hook it hands any pair with a walked λ-record on one
side, neither side a variable, to `μkanren-λ-unify`, which applies the rules of {{< xref "fig:module-rules" "full" >}}.
The rules call back into `μkanren-state-unify` for subterms, so the two unifiers interleave freely. After
`=°` has made its bindings, the `post` hook `μkanren-λ-post` runs before micro verifies D, A
and T:

1. *settle*: the scope check **Check** of every new binding, then the wake-up of $E$, in rounds
   while a round binds ({{< xref "sec:module-wake" "full" >}});
2. *migrate*: the prefixes of D that a new binding has brought a λ-term or an eigenvariable into move
   to N, found from the bound variables, and the types of A on variables just bound to λ-terms go to the
   `tag` hook when micro hands them on ({{< xref "sec:module-stores" "full" >}});
3. *verify N*: every λ-disequality is tried again.

### Notation

Write $\ell(X)$ for the level of a logic variable and $\ell(c)$ for that of an eigenvariable; the names the
unifier opens under binders have $\ell(c)=\infty$. A *name* is an eigenvariable or, inside variable
elimination, a bound variable of the term being walked.

{{< definition note="Pattern, read off levels" label="def:module-pattern" >}}

A list of arguments $\bar a = a_1\dots a_n$ is a *pattern for* a variable $F$ if every $\mathrm{hnf}(a_i)$
is an eigenvariable, the $a_i$ are pairwise distinct, and $\ell(a_i) > \ell(F)$ for every $i$
(`μkanren-pattern?`). A flexible term $F\,\bar a$ is a pattern when $\bar a$ is a pattern for $F$.

{{< /definition >}}

For example, inside `(∀° (x y) ...)` with $\ell(F)=0$, $\ell(x)=1$, $\ell(y)=2$, the lists $\langle x,y\rangle$
and $\langle y\rangle$ are patterns for $F$, while $\langle x,x\rangle$ (repeated), $\langle \mathtt{a}\rangle$ (a
constant) and $\langle Y\rangle$ (a variable) are not. The same definition, with a bound variable of the
term being walked counted as an eigenvariable of level $\infty$, is used inside variable elimination (case (6b)
below).
This is Miller's $L_\lambda$ condition ({{< xref "def:hounif-llambda" "full" >}}): the arguments are distinct variables
“quantified inside the scope of $F$”. With a prefix, “inside the scope” means “to the
right of $F$”; with levels it means “of a level above $F$'s”, which is how Nadathur and Linnell read the
condition without a prefix {{< cite keys="NadathurLinnell2005" note="§4" >}}. An eigenvariable $F$ could already see is not a
pattern argument: in $\forall x\,\exists F.\ F\,x = \dots$ the term $F\,x$ is no pattern, since $F$ may use
$x$ directly and the equation has several incomparable solutions.

Throughout, $\lambda.b$ is an abstraction with body $b$, $b[c/0]$ its body with #0 instantiated to $c$,
$h\,\bar u$ an application, and $F,G,H,X,Y$ logic variables. Both sides are put in hnf before a rule is
chosen.

### The rules

The rules of {{< xref "fig:module-rules" "full" >}} are transformations, read top-down as in {{< xref "fig:rules-fo" "full" >}} and {{< xref "fig:rules-pattern" "full" >}}: the equation above the
line is replaced by the equations, bindings or suspension below it. They are the rules of {{< xref "fig:rules-pattern" "full" >}}
with the prefix erased into levels; {{< xref "sec:hounif-algo" "full" >}} gives the same rules under other names, recalled
in parentheses. {{< sc "ξ" />}} is {{< sc "abs" />}} ({{< sc "Abs" />}}), {{< sc "η" />}} is {{< sc "eta" />}}
({{< sc "Eta" />}}), {{< sc "Rigid" />}} is {{< sc "rr-dec" />}} and {{< sc "rr-clash" />}} ({{< sc "Dec" />}} and
{{< sc "Clash" />}}), {{< sc "FF-same" />}} is {{< sc "ff-same" />}} (the same-head case of {{< sc "FlexFlex" />}}),
{{< sc "Delay" />}} is {{< sc "delay" />}}. {{< sc "FR" />}} covers {{< sc "elim" />}} ({{< sc "Elim" />}}) with its pruning,
{{< sc "occurs" />}} and {{< sc "scope" />}}, and also {{< sc "ff-diff" />}} ({{< sc "FlexFlex" />}} with distinct heads): instead of binding both heads to a new $H$,
it eliminates $F$ and prunes $G$ only where needed, which gives the same mgu up to the name of $H$
({{< xref "ex:module-ff" "full" >}}). {{< sc "Var" />}} and {{< sc "Occurs" />}} are {{< sc "elim" />}} and {{< sc "occurs" />}} for a
variable with no arguments, a case that micro's first-order unifier meets first, and they are where the
eager scope check, **Check**, enters; {{< sc "FF-one" />}} orients a flexible–flexible pair as
{{< sc "swap" />}} orients a flexible–rigid one.

{{< thm kind="rules" label="fig:module-rules" note="Unification rules of μkanren-λ-unify" >}}

$$
\dfrac{X \doteq t}{X := t\ \ \text{(micro, occurs check)}\quad\textbf{Check}(X := t)}\;(\text{Var})
\qquad\qquad
\dfrac{\lambda.b \doteq \lambda.b'}{b[c/0] \doteq b'[c/0]\quad \textbf{Check}\ \text{its bindings}}\;(\xi)
$$

$$
\dfrac{\lambda.b \doteq t}{b[c/0] \doteq t\;@\;c\quad \textbf{Check}\ \text{its bindings}}\;(\eta)
$$

$$
\dfrac{h\,\bar u \doteq h'\,\bar v}{h \doteq h' \quad \bar u \doteq \bar v}\;(\text{Rigid})
\qquad\qquad
\dfrac{F\,\bar a \doteq F\,\bar b}{F := \lambda\bar x.\,H\,\langle x_i \mid a_i = b_i\rangle}\;(\text{FF-same})
$$

$$
\dfrac{F\,\bar a \doteq t}{F := \lambda\bar x.\,t'\qquad t' = \mathrm{Elim}(\ell(F),F,\bar a,t)}\;(\text{FR})
\qquad\qquad
\dfrac{F\,\bar a \doteq G\,\bar b}{G\,\bar b \doteq F\,\bar a\ \ \text{by FR}}\;(\text{FF-one})
$$

$$
\dfrac{u \doteq v}{E := E \cup \{\lambda L.\,u \doteq \lambda L.\,v\}}\;(\text{Delay})
$$

$$
\dfrac{X \doteq t \qquad X \text{ occurs in } t}{\top\ \text{if } \mathrm{hnf}(t)=X;\ \text{else } X := \mathrm{Elim}(\ell(X),X,\langle\rangle,t)}\;(\text{Occurs})
$$

The unification rules of `μkanren-λ-unify`, applied after hnf of both sides; above the line
the equation, below what is done with it. In {{< sc "ξ" />}} and {{< sc "η" />}}, $c$ is a new eigenvariable of level
$\infty$. In {{< sc "FF-same" />}} and {{< sc "FR" />}}, $\bar x$ are new binders, one per argument $a_i$, and Elim
replaces each $a_i$ in $t$ by the bound variable of $x_i$. Variable elimination, Elim, is
{{< xref "def:module-elim" "full" >}}; **Check** is {{< xref "def:module-check" "full" >}}. Each rule may also answer $\bot$ or suspend,
as its side conditions say.

{{< /thm >}}

The side conditions, in the order the code tests them (`μkanren-λ-unify` and the functions it calls):

- **{{< sc "Var" />}}**\
  One side is an unbound variable. micro binds it, with its occurs check; the scope check
  **Check** runs afterwards, in the `post` hook. Variable–variable pairs are micro's as well.
- **{{< sc "ξ" />}}**\
  Both sides are abstractions. $c$ is a new eigenvariable of level $\infty$, so no variable
  can capture it except through its own pattern arguments. Because $c$ is local to this very unification,
  the bindings made under it are checked at once (`μkanren-scoped`), not at the end of `=°`.
- **{{< sc "η" />}}**\
  One side is an abstraction and the other is not. The other side is applied to the new
  $c$. This is the only η-expansion the module performs.
- **{{< sc "Rigid" />}}**\
  Both sides are rigid applications with the same number of arguments: heads and
  argument lists are unified by micro. Two eigenvariables unify iff they are the same (`eq?` ids), two
  bound variables iff their indices agree. Any other pair with a λ-term on one side fails: different rigid
  heads, different arities (untyped), a λ-record against a pair or an atom.
- **{{< sc "FF-same" />}}**\
  Same head on both sides, both argument lists patterns. Equal lists: success with
  no binding. Different lengths: $\bot$. Otherwise $F$ keeps the positions where the arguments agree, with a
  new $H$ of level $\ell(F)$ [MN p. 222]. If $\bar b$ is no pattern, {{< sc "Delay" />}}.
- **{{< sc "FR" />}}**\
  One side is a pattern $F\,\bar a$; the other side $t$ is rigid, or flexible with another
  head (“FF-diff”: variable elimination prunes $G$ as needed [MN p. 222]). If Elim fails the rule
  fails; if Elim suspends, {{< sc "Delay" />}}. The binding $\lambda\bar x.\,t'$ is built η-short, its binders
  named after the eigenvariables $\bar a$.
- **{{< sc "FF-one" />}}**\
  Two flexible terms, only the right one a pattern: {{< sc "FR" />}} on $G$.
- **{{< sc "Delay" />}}**\
  No side is a usable pattern. The equation is pushed on $E$, closed over the names $L$
  that the unifier had opened so far ($\lambda L.u \doteq \lambda L.v$, so no $\infty$-level name escapes the
  unification that created it), *unless* $u$ and $v$ are already α-equal, in which case it is dropped.
- **{{< sc "Occurs" />}}**\
  Not a rule of `μkanren-λ-unify` but of the protocol's `occurs` hook: micro's
  occurs check failed on $X := t$ and $t$ holds a λ-term. If $\mathrm{hnf}(t)$ is $X$ itself the equation
  holds ($q = F\,q$ with $F := \lambda z.z$); otherwise $X$ is eliminated with no arguments, which may fail,
  succeed, or suspend ($F = \lambda x.\,G\,(F\,x)$ holds with $G := \lambda z.z$). A first-order cycle,
  $X = f\,X$, holds no λ-term and fails in micro as before.

### Variable elimination

{{< sc "FR" />}} is the book's variable elimination [MN p. 223] ({{< xref "def:hounif-elim" "full" >}}) with levels in place of the
prefix. It walks the right-hand side once and builds the body of $F$'s binding, pruning, lowering and raising the
variables it meets on the way. Compared with {{< xref "def:hounif-elim" "full" >}}, three things are added: *lowering*
with delayed raising (case (4)), where {{< xref "def:hounif-elim" "full" >}} assumes a prefix already raised into
$\forall\exists$ form (the eager raising of {{< xref "ex:hounif-8k" "full" >}}); the treatment of *non-patterns* inside the right-hand side (cases (6c) and (7)), which the book never meets since
it stays in $L_\lambda$; and a finer *occurs* test (case (6a)), since an occurrence of $F$ is fatal only when no
instance can make it smaller. The contexts below exist to decide these three cases.

{{< definition note="Variable elimination" label="def:module-elim" >}}

$\mathrm{Elim}(\ell, F, \bar a, t)$, with $\bar a$ a pattern for $F$ and $\ell=\ell(F)$ (or $F$ absent and
$\bar a$ empty, for **Check**), walks $\mathrm{hnf}(t)$ at a local depth $k$ (the binders crossed inside
$t$) and in a *context*: *strict* (`top`: below binders only; `rigid`: below a first rigid
constructor that is an application headed by a bound variable or by an $a_i$; `firm`: below a first rigid
constructor that is a constant, an eigenvariable not in $\bar a$, a pair, a vector or a record, a root no instance
of $F$ can project onto) or *soft* (inside an argument of a flexible term that is no pattern, or
`weak`: below a flexible head inside such an argument). It answers a term $t'$ with new bindings,
$\bot$, or *suspend*. By cases on the walked subterm:

1. *Eigenvariable $c$*: if $c = a_i$, the bound variable of $a_i$; else if $\ell(c)\le\ell$, $c$
   itself; else $\bot$ (scope failure, {{< xref "ex:hounif-8j" "full" >}}). In a weak context the last case is trouble, not
   $\bot$.
2. *Bound variable*: itself.
3. *Abstraction* $\lambda.b$: $\lambda.\mathrm{Elim}(b)$ at depth $k+1$.
4. *Unbound variable $Y$*: if $Y=F$, $\bot$ when $\bar a$ is empty (the first-order occurs check) and
   suspend otherwise; if $\ell(Y)\le\ell$, $Y$; in a soft context, trouble; otherwise *lower and raise*:
   $Y := Y'\,\bar a_Y$ with $\ell(Y')=\ell$ and $\bar a_Y = \langle a_i \mid \ell(a_i)\le\ell(Y)\rangle$, the
   arguments of $F$ that $Y$ could see; the result is $Y'$ applied to their bound variables
   (“delayed raising”, {{< xref "ex:hounif-8k" "full" >}}).
5. *Rigid application, pair, vector, record*: homomorphic. A `top` context becomes
   `rigid` below an application whose head is a bound variable or in $\bar a$, and `firm` below
   any other head, a pair, a vector or a record; any other context is passed on unchanged.
6. *Flexible $G\,\bar b$ in a strict context*:
   - (a) if $G=F$: $\bot$ (occurs failure) when the context is not `top`, no $b_j$ is
     *functional* (an abstraction, a variable or a flexible term, which may become an abstraction), and
     either the context is `firm` or $|\bar b| = |\bar a| + k_{\mathrm{top}}$, with $k_{\mathrm{top}}$
     the binders on top of $t$; otherwise suspend;
   - (b) if $\bar b$ is a pattern for $G$ (each $b_j$ a local bound variable or an eigenvariable of level
     $>\ell(G)$, pairwise distinct): keep $b_j$ iff it is local, or in $\bar a$, or $\ell(b_j)\le\ell$; let
     $\mathit{extra}=\langle a_i \mid \ell(a_i)\le\ell(G)\rangle$ if $\ell(G)>\ell$, else empty. If every
     $b_j$ is kept, $\mathit{extra}$ is empty and $\ell(G)\le\ell$, $G\,\bar b$ is unchanged. Otherwise
     *prune*: $G := \lambda\bar y.\,G'\,\bar y|_{\mathit{keep}}\,\mathit{extra}$ with
     $\ell(G')=\min(\ell,\ell(G))$, and the result is $G'$ applied to the images of the kept arguments and of
     $\mathit{extra}$ ({{< xref "ex:hounif-8h" "full" >}});
   - (c) if $\bar b$ is no pattern: each $b_j$ is walked on its own in a soft context, binding nothing; it is
     *kept*, as the walk rebuilt it (its $a_i$ turned into bound variables), if the walk succeeds, *dropped* if it fails by scope on a rigid path (it holds a
     forbidden eigenvariable that every instance keeps), and any other trouble suspends the whole equation.
     Then, if nothing was dropped and $G$ needs no lowering, $G\,\bar b$ stays as it is; otherwise, if some
     $b_j$ is functional, suspend; else prune and lower as in (b).
7. *Flexible $G\,\bar b$ in a soft context*: $G=F$ or $\ell(G)>\ell$ is trouble; otherwise the
   arguments are walked in a weak context and kept as they are. Inside an argument, the application of a
   variable bound inside that argument is treated as flexible too.

Inside an argument of a non-pattern, case (6c) reinterprets every failure: a scope failure of case (1) in
a soft, non-weak context drops the argument, and any other $\bot$ or *trouble* suspends the equation.

{{< /definition >}}

{{< thm kind="tutorial" note="Reading the contexts" >}}

The context answers one question about the subterm being walked: *will every instance of the right-hand
side still contain it?* At `top` and below rigid constructors (`rigid`, `firm`) the answer is
yes, because no substitution can remove a rigid constructor; so a forbidden eigenvariable there is a definite
failure, and a variable there can be lowered or pruned without losing solutions. Inside an argument of a
non-pattern $G\,\bar b$ the answer is “not necessarily”, since $G$ may become a function that ignores
that argument; so nothing is bound there and doubts turn into a suspension. `firm` and `rigid`
differ only in the occurs test (6a): below a constant, an eigenvariable outside $\bar a$ or a pair, $F$'s instance
cannot be a projection, so an inner $F\,\bar b$ with rigid arguments is fatal whatever their number; below a
bound variable or an $a_i$ at the head, the number matters. The next two tutorials give the reasons in detail.

{{< /thm >}}

{{< thm kind="tutorial" note="Strict and non-strict occurrences" >}}

Pruning removes an argument from a variable; lowering makes a variable forget the eigenvariables it could see.
Both are sound only on *strict* occurrences, those not inside an argument of a flexible term that is no
pattern (Dowek, Hardin, Kirchner and Pfenning {{< cite "DowekHardinKirchnerPfenning1996" >}}). The reason is that
the flexible head $G$ may later turn out to drop that argument. Take
$\exists q\,\exists G\,\forall y\,\exists Y.\ q = G\,Y \wedge Y = y \wedge G = \lambda a.\,k$: it has the solution
$q=k$. If elimination of $q$ lowered $Y$ inside the argument of $G\,Y$, the later $Y=y$ would fail by scope
and the answer would be lost in that goal order, which breaks the commutativity of conjunction. So nothing is
bound inside such an argument: a variable to lower (case (4)) or a flexible term to prune (case (7)) is trouble
there, and trouble suspends the equation. The exception of case
(6c) is the one pruning that *is* strict: an argument that holds, on a rigid path, an eigenvariable that $F$
may not see is held by every instance of that argument, so $G$ must drop it. This makes
$\exists q\,\exists F\,\forall x.\ q = F\,x\,x$ solvable as $F := \lambda a\,b.\,F'$, $q := F'$. Even that
pruning waits when an argument is, or may become, an abstraction: $G$ could apply it to another argument and
drop that one ({{< xref "sec:module-traces" "full" >}} shows $\exists q\,\forall x\,\exists G.\ q = G\,(\lambda w.\,k)\wedge G =
\lambda y.\,y\,x$, solved in both orders).

{{< /thm >}}

{{< thm kind="tutorial" note="When an occurrence of *F* is fatal" >}}

Case (6a) is Nipkow's size argument {{< cite "Nipkow1993" >}}: $F\,\bar b$ inside the body of $F\,\bar a$ makes the
equation unsolvable only if no instance of $F\,\bar b$ can be smaller than the instance of $F\,\bar a$. That
holds when the $b_j$ are rigid (no substitution makes them reduce) and are as many as $\bar a$ plus the
binders on top ($F\,\bar a = \lambda\bar y.\,t'$ is $F\,\bar a\,\bar y = t'$ by η), as in
$F = \lambda x.\,g\,(F\,x)$ and {{< xref "ex:hounif-8i" "full" >}}. The count does not matter when the root of the body is a
constant, an eigenvariable not in $\bar a$ or a pair (context `firm`): no instance $\lambda\bar x.M$ of
$F$ can then be a projection, so $M$ has that root and $F\,\bar b$ sits strictly inside it. So the η-short
$F = \lambda x\,y.\,g\,(F\,y)$ fails as Miller and Nipkow fail it. Otherwise the instance may shrink and the
equation is outside $L_\lambda$: it is suspended. For instance $\forall x.\ F\,x = x\,(F\,(\lambda z.z))$ holds
with $F := \lambda a.\,a\,c$, and $\forall x\,\forall y.\ F\,x\,y = x\,(F\,y)$ holds with $F := \lambda w.w$.

{{< /thm >}}

### The eager scope check

{{< definition note="Check" label="def:module-check" >}}

For a binding $X := t$ that micro has just made, $\textbf{Check}(X:=t)$ is $\mathrm{Elim}(\ell(X), -,
\langle\rangle, t)$ with no head to eliminate (`μkanren-enforce`). If it answers $\bot$, `=°` fails.
If it suspends, the binding is *taken back*: `μkanren-state-forget` unbinds $X$ and the equation
$X \doteq t$ is pushed on $E$. Otherwise its own bindings (lowerings, prunings) are kept.

{{< /definition >}}

**Check** is NJK's binding rule with its lowering ({{< xref "def:rules-binding" "full" >}}): “$t$ contains no
constant with tag $>i$; change to $i$ the tags of the variables in $t$ whose tag is $>i$”
{{< cite keys="NadathurJayaramanKwon1995" note="p. 16" >}}, extended from variables to flexible terms by pruning. Taking a binding
back is what Teyjus does with a binding whose check depends on a non-pattern. Its effect is an invariant:

{{< proposition note="No captured eigenvariable" label="prop:module-nocapture" >}}

After every `=°`, no binding $X := t$ in the substitution has an eigenvariable of level $>\ell(X)$ in the
value of $t$.

{{< /proposition >}}

*Argument.* Every binding made by micro goes through **Check** unless the fast paths of
{{< xref "sec:module-fast" "full" >}} prove it unnecessary; **Check** either fails, or rewrites the variables of $t$ so
that it holds, or unbinds $X$. The bindings that **Check** itself makes are lowerings and prunings,
which by construction respect the levels. The remaining gap is host code (`project°` and `set!`),
discussed in {{< xref "ch:roadmap" "full" >}}. □

### Fast paths {#sec:module-fast}

**Check** on every binding would be costly on first-order search, so three cheap tests come first.

- **No `∀°` yet.** While no `∀°` has run, the depth is 0 and $L$ is empty
  (`μkanren-levels?` is false): every level is 0, no check can fail, none runs.
- **Plain terms.** `μkanren-plain?` is an allocation-free walk, like micro's occurs check. It
  accepts $t$ when $t$ holds no eigenvariable or variable of a level above $\ell(X)$ and no application with a
  variable or abstraction head (which Elim might prune, lower or reduce). Only otherwise does Elim run.
- **Top-level variables.** A variable of level $\mathit{top}$, the highest level reached, can see
  every eigenvariable and every variable there is, so its bindings are skipped. The bindings made under
  {{< sc "ξ" />}} or {{< sc "η" />}} are checked anyway, by `μkanren-scoped`.

The protocol's `atom?` hook belongs here as well: it tells micro's occurs check that an eigenvariable or
a bound variable holds no variable, so micro does not rebuild it as a slot list. On the type inference of the
Church numeral 400 these steps took the prototype from 463 ms to 330 ms (`plain?`), 311 ms (the
`top` skip) and 254 ms (`atom?`); the merged tree takes 210 ms ({{< xref "sec:roadmap-perf-lambda" "full" >}}).

{{< thm kind="pitfall" note="The first `∀°` switches the check on for good" >}}

The first fast path is about the whole branch, not the current scope: once a `∀°` has run, levels exist
and every binding below `top` is checked, even after the `∀°` has exited. First-order search that
follows a `∀°` pays for it, measured on the merged tree at $+125\%$ on `append°` backwards and
$+122\%$ on open `append°`. Skipping the check at depth 0 would be unsound against host escapes; the
fix planned is to spare the scope check where micro spares its occurs check ({{< xref "sec:roadmap-later-walk" "full" >}}).

{{< /thm >}}

### Wake-up and termination {#sec:module-wake}

When `=°` binds something and $E$ is not empty, `μkanren-settle` retries every suspended item, oldest
first (`μkanren-wake`). An item is retried by its kind:

- an equation $u\doteq v$: if one side is now an unbound variable $X$ and the other no variable, $X$ is
  bound *only once its check passes* (`μkanren-retry/bind`); otherwise the equation is unified
  again, which may solve it, fail, or suspend it again;
- a type on a flexible term: decided if the head is now known, else suspended again;
- an absento: decided, kept, or dropped when levels entail it ({{< xref "sec:module-stores" "full" >}}).

The new bindings of a round are checked like those of `=°`, and rounds repeat while a round binds. A
constraint still undecided is suspended again *without* binding anything.

{{< proposition note="Wake-up terminates" label="prop:module-wake" >}}

Suppose every hnf computed during the wake-up terminates. Then the loop of `μkanren-settle` terminates.

{{< /proposition >}}

*Argument* (a sketch, not a mechanised proof). A round that binds nothing ends the loop, so it
suffices that only finitely many rounds bind. A round that binds does so for good: the only binding ever taken back is the one
that **Check** has just examined, and a retried $X \doteq t$ binds $X$ only after its check passed, so the
retry does not bind and unbind the same variable forever. The variables a round may create come from lowering
(case (4)), whose new variable has a strictly smaller level than the one it replaces, and from pruning
(cases (6b) and (6c)), whose new variable either has a strictly smaller level (when $G$ is lowered, possibly with
*extra* arguments) or the same level and strictly fewer arguments ({{< sc "FF-same" />}} likewise creates
$H$ at the level of $F$ with fewer arguments). So every new variable *replaces* exactly one variable that
is bound for good, and is below it in the lexicographic order on (level, number of arguments), which is well
founded. A chain of replacements (a variable, the one that replaces it, the one that replaces that, …) is
therefore finite; with finitely many variables at the start, finitely many variables are ever created, each is
bound at most once, and only finitely many rounds can bind. This is the decreasing measure the design relies on.
One point a full proof would have to settle: the number of arguments is that of the occurrence being pruned,
which an untyped term does not fix once and for all. □

The hypothesis on hnf is not a formality: `@` gives full β, and on untyped meta-terms full β may diverge
({{< xref "ch:roadmap" "full" >}}). On pattern problems no such reduction happens (every contraction is a $\beta_0$ renaming),
and the rules are Miller's and Nipkow's algorithm with the prefix erased into levels: it terminates, fails only
when there is no unifier, and otherwise computes a most general one {{< cite keys="Miller1991" note="Thm 7.1, Prop. 7.3" >}},
{{< cite keys="NadathurLinnell2005" note="Thm 2" >}}. The suite checks the book's mgus verbatim: $U = \lambda x\,y.\,g\,(V'\,y)$ and
$V = \lambda y\,w.\,V'\,y$ for {{< xref "ex:hounif-8h" "full" >}}, $U = \lambda x.\,f\,(V'\,x)$ for {{< xref "ex:hounif-8k" "full" >}}, and
$G, H := \lambda w.\,T$ for $\lambda x\,\lambda y.\,G\,x = \lambda x\,\lambda y.\,H\,y$ ({{< xref "ex:hounif-ch4" "full" >}}).

{{< thm kind="pitfall" note="Suspended is not solved" >}}

Non-patterns are suspended, never enumerated: there is no Huet search [MN p. 213]. An answer may therefore be
conditional on residual equations that are jointly unsatisfiable. $F\,a = b$ and $F\,a = c$ ($a$ a constant,
so no pattern) are both suspended, and the answer is printed with the two residuals; only a binding of $F$
reveals the conflict:

```scheme {.fullwidth}
(°->list #f (fresh° (q F) (=° q F) (=° (@ F 'a) 'b) (=° (@ F 'a) 'c)))
(°->list/datum (fresh° (q F) (=° q F) (=° (@ F 'a) 'b) (=° (@ F 'a) 'c)
                        (=° F (ƛ (z) 'b))))
```

```text {.fullwidth}
((λ (α) (assert (≐ (@ α 'a) 'b)) (assert (≐ (@ α 'a) 'c)) α))
()
```

This is floundering reported, not detected. The residuals are the honest output: they say exactly which
equations the search did not decide.

{{< /thm >}}

### Worked traces {#sec:module-traces}

Each trace below poses a problem, follows the rules, and ends with the module's actual output. The probe used
here prints the depth, the levels of the given variables and $E$:

```scheme {.fullwidth}
(define ((probe label . vars) s)
  (display label) (display ": depth ") (display (μkanren-λ-depth s))
  (display ", levels ") (write (map (λ (v) (μkanren-λ-level v s)) vars))
  (display ", E ") (write (μkanren-λ-delayed s)) (newline)
  (✓° s))
```

{{< example note="Warm-up: flexible–rigid, and ξ" label="ex:module-warmup" >}}

Two equations that touch no pruning or lowering: $\exists q\,\forall x\,\forall y.\ q\,x\,y = g\,y\,x$, and
$\exists q.\ \lambda x.\,(g\ x) = \lambda y.\,(g\ (q\,y))$, where both $(g\ \dots)$ are Scheme lists.

```scheme {.fullwidth}
(°->list/datum (fresh° (q) (∀° (x y) (=° (@ q x y) `(g ,y ,x)))))
(°->list/datum (fresh° (q) (=° (ƛ (x) `(g ,x)) (ƛ (y) `(g ,(@ q y))))))
```

```text {.fullwidth}
((ƛ (x y) (g y x)))
((ƛ (x) x))
```

*Trace of the first.* $\ell(q)=0$, $\ell(x)=1$, $\ell(y)=2$. The left side is flexible and $\langle x,y\rangle$
is a pattern for $q$; the right side is the list `(g y x)`, rigid: {{< sc "FR" />}}. Elim walks the list in
context `firm`: `g` is an atom and stays; $y$ is $a_2$ and becomes the bound variable of the second
binder; $x$ is $a_1$ and becomes that of the first (case (1)). Nothing was bound on the way, and
$q := \lambda x\,y.\,(g\ y\ x)$, the binders named after the eigenvariables.

*Trace of the second.* Both sides are abstractions: {{< sc "ξ" />}} opens them with one new eigenvariable $c$
of level $\infty$ (hint `x`), leaving `(g c)` $\doteq$ `(g (@ q c))`. These are lists, so micro
decomposes them and hands $c \doteq q\,c$ back to the hook. $\langle c\rangle$ is a pattern for $q$
($\infty > 0$), and Elim turns $c$ into the bound variable: $q := \lambda x.\,x$, a projection. The binding
was made under {{< sc "ξ" />}}, so `μkanren-scoped` checks it at once; it holds no eigenvariable and passes.

{{< /example >}}

{{< example note="Pruning: problem 8.H [MN p. 223–224]" label="ex:module-8h" >}}

The problem ({{< xref "ex:hounif-8h" "full" >}}) is

$$
  \exists U\,\exists V\,\forall w\,\forall x\,\forall y.\ f\,(U\,x\,y) = f\,(g\,(V\,y\,w)).
$$

```scheme {.fullwidth}
(°->list/datum (fresh° (q u v) (=° q (list u v))
  (∀° (w x y) (probe "before" u v)
              (=° `(f ,(@ u x y)) `(f (g ,(@ v y w))))
              (probe "after" u v))))
```

```text {.fullwidth}
before: depth 3, levels (0 0), E ()
after: depth 3, levels (0 0), E ()
(((ƛ (x y) (g (@ α y))) (ƛ (y w) (@ α y))))
```

*Trace.* $U$, $V$ have level 0 and $w,x,y$ levels 1, 2, 3. Both sides are lists, so micro decomposes
them: `f` against `f`, then $U\,x\,y \doteq g\,(V\,y\,w)$ with a λ-record on the left, handed to the
hook. The left side is a pattern ($x$, $y$ distinct, levels $2,3>0$) and the right is rigid: {{< sc "FR" />}},
$\mathrm{Elim}(0, U, \langle x,y\rangle, g\,(V\,y\,w))$. The root is the list `(g ...)`: case (5),
context `firm`. Inside, $V\,y\,w$ is flexible with a pattern for $V$ (levels $3,1>0$): case (6b). Keep $y$
(it is in $\bar a$, it becomes the bound variable of $y$); drop $w$ (not local, not in $\bar a$, and
$\ell(w)=1>0$); $\mathit{extra}$ is empty since $\ell(V)=0$ is not above $\ell=0$. Something was dropped, so
prune: $V := \lambda y\,w.\,V'\,y$, $\ell(V')=0$, and the body of $U$ is $g\,(V'\,y)$. Finally
$U := \lambda x\,y.\,g\,(V'\,y)$. Both are the book's mgu, with `α` for $V'$. The binders of $V$ are
named after the eigenvariables $y$, $w$ it was applied to.

{{< /example >}}

{{< example note="Flexible–flexible" label="ex:module-ff" >}}

Different heads, $\forall x\,\forall y.\ F\,x\,y = G\,y\,x$, and the same head, $\forall x\,\forall y.\ F\,x\,y =
F\,y\,x$:

```scheme {.fullwidth}
(°->list #f (fresh° (q f g) (=° q (list f g)) (∀° (x y) (=° (@ f x y) (@ g y x)))))
(°->list #f (fresh° (q) (∀° (x y) (=° (@ q x y) (@ q y x)))))
```

```text {.fullwidth}
((λ (α) (cons (ƛ (x y) (@ α y x)) (cons α '()))))
((λ (α) (ƛ (x y) α)))
```

*Trace.* In the first, both sides are patterns with different heads: {{< sc "FR" />}} on $F$. In Elim, $G\,y\,x$
is case (6b) with both arguments in $\bar a$, kept; $\ell(G)=0$ is not above $\ell(F)=0$, so nothing is
pruned or lowered and $G$ stays unbound: $F := \lambda x\,y.\,G\,y\,x$. That is the book's mgu for different
heads [MN p. 222] with the common variables listed as $y,x$: $F := \lambda x\,\lambda y.\,H\,y\,x$ and
$G := \lambda y\,\lambda x.\,H\,y\,x$, which is $H$ by η, up to the name of $H$. In the second, {{< sc "FF-same" />}}: the
positions where $x\,y$ and $y\,x$ agree are none, so $F := \lambda x\,y.\,H$ with $H$ new.

{{< /example >}}

{{< example note="A non-pattern, suspended and woken" label="ex:module-nonpattern" >}}

$\exists F\,\forall x.\ F\,(g\,x) = h\,(g\,x)$ is not in $L_\lambda$: the argument $g\,x$ is not an eigenvariable. It
has two solutions, $F := \lambda z.\,h\,z$ and $F := \lambda z.\,h\,(g\,x)$, but the second is illegal here
because $F$ is quantified outside $x$. The module neither guesses nor fails:

```scheme {.fullwidth}
(°->list #f (fresh° (q) (∀° (x) (=° (@ q `(g ,x)) `(h (g ,x))) (probe "inside" q))
                        (probe "after ∀" q)))
(°->list/datum (fresh° (q) (∀° (x) (=° (@ q `(g ,x)) `(h (g ,x))))
                           (probe "before F :=" q)
                           (=° q (ƛ (z) `(h ,z)))
                           (probe "after F :=" q)))
(°->list/datum (fresh° (q) (∀° (x) (=° (@ q `(g ,x)) `(h (g ,x))))
                           (=° q (ƛ (z) 'k))))
(°->list/datum (fresh° (q) (=° q (ƛ (z) `(h ,z)))
                           (∀° (x) (=° (@ q `(g ,x)) `(h (g ,x))))))
```

```text {.fullwidth}
inside: depth 1, levels (0), E ((= (@ _0 (g (eigen x))) (h (g (eigen x)))))
after ∀: depth 0, levels (0), E ((= (ƛ (x) (@ _0 (g x))) (ƛ (x) (h (g x)))))
((λ (α)
    (assert
      (≐ (ƛ (x) (@ α (cons 'g (cons x '()))))
         (ƛ (x) (cons 'h (cons (cons 'g (cons x '())) '())))))
    α))
before F :=: depth 0, levels (0), E ((= (ƛ (x) (@ _0 (g x))) (ƛ (x) (h (g x)))))
after F :=: depth 0, levels (0), E ()
((ƛ (z) (h z)))
()
((ƛ (z) (h z)))
```

*Trace.* Inside the scope the left side is flexible but no pattern and the right is rigid:
{{< sc "Delay" />}}, and $E$ holds the equation, with the eigenvariable $x$ in it. At the exit of `∀° (x)`
the equation mentions $x$, so it is *discharged* ({{< xref "sec:module-discharge" "full" >}}): no variable in it has a
level $\ge\ell(x)=1$, so nothing is raised, and the equation is closed into
$\lambda x.\,F\,(g\,x) \doteq \lambda x.\,h\,(g\,x)$, equivalent by {{< sc "ξ" />}}. It is retried at once, opens
$x$ again as an $\infty$-level name, is still no pattern, and is suspended again. The run ends with it, and
the answer carries it as a residual `(assert (≐ ...))`. In the second run the binding $F := \lambda z.\,h\,z$
wakes it: {{< sc "ξ" />}}, then β turns the left side into $h\,(g\,c)$, which equals the right side, and $E$ is
empty. In the third run $F := \lambda z.\,k$ makes the retry compare $k$ with $h\,(g\,c)$: a clash, so `=°`
fails and there is no answer. In the fourth run the binding comes first and the equation is a plain β-redex,
solved with no suspension. The answer is the same in both goal orders.

{{< /example >}}

{{< example note="A binding taken back" label="ex:module-forget" >}}

$\exists q\,\exists G\,\exists H\,\forall y.\ q = G\,(H\,y)$. micro binds $q := G\,(H\,y)$ at once, as
{{< sc "Var" />}}. **Check** at level $\ell(q)=0$ then meets $G\,(H\,y)$, a flexible term whose argument
$H\,y$ is no eigenvariable: case (6c), walking $H\,y$ in a soft context. There $y$ (level 1, not allowed for a
level-0 variable) sits below the flexible head $H$, a weak context: trouble, not $\bot$, since $H$ may drop
$y$, and $G$ may drop all of $H\,y$. So the check suspends, the binding is taken back, and $q \doteq G\,(H\,y)$
waits in $E$:

```scheme {.fullwidth}
(°->list #f (fresh° (q G H) (∀° (y) (=° q (@ G (@ H y))) (probe "inside" q G H))))
(°->list/datum (fresh° (q G H) (∀° (y) (=° q (@ G (@ H y)))) (=° G (ƛ (a) 'k))))
```

```text {.fullwidth}
inside: depth 1, levels (0 0 0), E ((= _0 (@ _1 (@ _2 (eigen y)))))
((λ (α β γ) (assert (≐ (ƛ (y) α) (ƛ (y) (@ β (@ γ y))))) α))
(k)
```

At the exit of the scope the equation is closed over $y$ and reported, $q$ unbound, which is all one can say.
With $G := \lambda a.\,k$ the retry binds $q := k$, a plain term, and the residual is gone. The same happens in
every order of the goals.

{{< /example >}}

{{< example note="Occurs and scope failures, and a soft occurrence" label="ex:module-occurs" >}}

```scheme {.fullwidth}
(°->list #f (fresh° (q) (=° q `(f ,q))))                              ; X = f X
(°->list #f (fresh° (q) (∀° (w x y) (=° (@ q x y) `(g ,(@ q y w))))))  ; 8.I
(°->list #f (fresh° (q) (∀° (w x y) (=° (@ q x y) `(g ,w)))))          ; 8.J
(°->list #f (fresh° (F) (=° F (ƛ (x) `(g ,(@ F x))))))         ; F = λx.g (F x)
(°->list #f (fresh° (q F G) (=° q (list F G))
              (∀° (x) (=° (@ F x) (@ G (@ F x))))))
```

```text {.fullwidth}
()
()
()
()
((λ (α β) (assert (≐ α (ƛ (x) (@ β (@ α x))))) (cons α (cons β '()))))
```

The first is micro's occurs check, unchanged. In 8.I, $U\,y\,w$ occurs below the list `(g ...)`, a
`firm` context, and its arguments are rigid: case (6a), $\bot$ ({{< xref "ex:hounif-8i" "full" >}}); it also has as
many arguments as $U\,x\,y$, so the count alone would fail it. In 8.J, $w$ has level 1, is not
an argument of $U$, and $U$ has level 0: case (1), $\bot$ by scope ({{< xref "ex:hounif-8j" "full" >}}). The fourth fails
micro's occurs check, the `occurs` hook passes it to Elim with no arguments, and $F\,x$ below `g`
is case (6a) again. The last is the *soft* occurs check: $F\,x$ occurs inside the argument of $G$, which may
be $\lambda z.z$, so the equation is suspended (and is closed over $x$ at the exit of the scope) instead of
failing.

{{< /example >}}

{{< example note="An argument that may be an abstraction" label="ex:module-functional" >}}

$\exists q\,\forall x\,\exists G.\ q = G\,(\lambda w.\,k) \wedge G = \lambda y.\,y\,x$ in both orders:

```scheme {.fullwidth}
(°->list/datum (fresh° (q) (∀° (x) (fresh° (G) (=° q (@ G (ƛ (w) 'k)))
                                               (=° G (ƛ (y) (@ y x)))))))
(°->list/datum (fresh° (q) (∀° (x) (fresh° (G) (=° G (ƛ (y) (@ y x)))
                                               (=° q (@ G (ƛ (w) 'k)))))))
```

```text {.fullwidth}
(k)
(k)
```

In the first order, **Check** of $q := G\,(\lambda w.k)$ at level 0 finds $G$ of level 1, which must be
lowered; but its argument is an abstraction that $G$ may apply to $x$ and so drop $G$'s own $x$. Lowering $G$
would not be strict, so case (6c) suspends. Then $G := \lambda y.\,y\,x$ wakes the equation, β gives
$(\lambda w.k)\,x = k$, and $q := k$. In the other order β happens at once. A version that lowered $G$ here
lost the answer in the first order.{{< sidenote >}}Third adversarial review.{{< /sidenote >}}

{{< /example >}}

## `∀°` and `⊃°` {#sec:module-hh}

The book's goal-directed search for hereditary Harrop formulas consists of the rules {{< sc "and" />}}, {{< sc "or" />}}, {{< sc "instan" />}},
{{< sc "generic" />}}, {{< sc "augment" />}} and {{< sc "backchain" />}} [MN p. 77], [MN p. 82], [MN p. 124] ({{< xref "fig:hh-rules" "full" >}}; the names are those of {{< xref "fig:rules-right" "full" >}}). Uniform proofs are
complete for intuitionistic provability of these formulas {{< cite "MillerNadathurPfenningScedrov1991" >}}
({{< xref "thm:hh-intuitionistic" "full" >}}), so implementing the rules faithfully *is* the semantics. {{< sc "and" />}}, {{< sc "or" />}} and
$\exists$ are micro's `and°`, `or°` (interleaving) and `fresh°`. This section gives the other
three as the module implements them.

### {{< sc "generic" />}}

$$
\dfrac{\Sigma\cup\{c\}; \mathcal{P} \longrightarrow G[c/x]}{\Sigma; \mathcal{P} \longrightarrow \forall x.\,G}\;(\text{generic})\quad(c\notin\Sigma)
$$

`(∀° (x) g ...)` expands into `(∀ª 'x (λ (x) (and° g ...)))`, and `(∀° (x y) g ...)` into one
`∀ª` per name, nested, so `(∀° (w x y) ...)` gives $w,x,y$ the levels $d+1$, $d+2$, $d+3$. The Scheme
variable `x` is bound to the eigenvariable, as `ƛ` binds its placeholder. `∀ª` takes a state $s$
whose λ record has depth $d$ and does the following.

1. Record the level $d$ of every variable created so far (pad $L$ up to the variable count).
2. Run the body `(f c)` for a new eigenvariable $c$ of level $d+1$, in the state with depth $d+1$ and
   $\mathit{top} := \max(\mathit{top}, d+1)$.
3. For each answer state $s_1$ of the body: record the level $d+1$ of the variables created inside (pad
   $L$ again), set the depth back to $d$, and *discharge* the constraints on $c$
   ({{< xref "sec:module-discharge" "full" >}}); if discharge fails, drop the answer.

```scheme {.fullwidth}
(define ((∀ª name f) s)
  (let* ((x  (μkanren-hh s))
         (d  (μkanren-hh-depth x))
         (x* (μkanren-hh-with (μkanren-hh-pad x (μkanren-state-vars-count s))
                              depth: (add1 d) top: (max (add1 d) (μkanren-hh-top x))))
         (c  (μkanren-eigen* name (add1 d))))
    (append-map§
      (λ (s1)
        (let1 (s2 (μkanren-with s1
                    (μkanren-hh-with (μkanren-hh-pad (μkanren-hh s1)
                                                     (μkanren-state-vars-count s1))
                                     depth: d)))
          (match/first (μkanren-discharge s2 c d)
            (#f (✗° s2))
            (,s3 (✓° s3)))))
      (δ ((f c) (μkanren-with s x*))))))
```

The shape is that of micro's `andª` ({{< xref "ch:micro" "full" >}}): the body's stream is delayed with `δ`, and
`append-map§` post-processes it answer by answer, so the restoring step runs on every answer, however
late the stream produces it. Steps 1 and 3 pad $L$ because a variable's level is *implicit* (the current
depth) until $L$ is extended past it: padding fixes it before the depth changes.

The signature $\Sigma$ is not carried. What carries the quantifier structure is the level of each variable:
a variable created at depth $d$ stands for an $\exists$ after the first $d$ universals of its branch (Miller's
mixed prefix {{< cite "Miller1991" >}}, linearised by creation), and **Check** forbids exactly the substitutions
that would violate that prefix. NJK prove this tagging sound and complete ({{< xref "prop:rules-ui" "full" >}},
{{< cite keys="NadathurJayaramanKwon1995" note="Prop. 4.1" >}}).

{{< thm kind="tutorial" note="Why the depth must be restored on every answer" >}}

A creation timestamp would tell a variable created before $c$ from one created after it, and one might think
that suffices: older variables may not see $c$. But a variable created *after* the `∀°` has exited
may not see $c$ either. With the depth restored on every answer, such a variable gets level $d < \ell(c)$, so
it cannot take $c$. This is λProlog's universe register {{< cite "NadathurJayaramanKwon1995" >}}. The two classic
cases, [MN p. 85]:

```scheme {.fullwidth}
(list (°->list #f (fresh° (q) (∀° (x) (=° q x))))         ; ∃Y∀x. Y = x
      (°->list #f (fresh° (q) (∀° (x) (fresh° (y) (=° y x)))
                              (=° q 'ok))))                ; ∀x∃Y. Y = x
```

```text {.fullwidth}
(() ((λ () 'ok)))
```

In the first, $q$ has level 0 and $x$
level 1: **Check** fails by case (1). In the second, $y$ is created inside, at level 1, and may take $x$.

{{< /thm >}}

{{< example note="Lowering, seen from the state" label="ex:module-lower" >}}

A variable created inside the scope and placed inside the value of an outer one must forget the scope:

```scheme {.fullwidth}
(define ((probe . vars) s)
  (for-each (λ (v) (let1 (w (μkanren-state-find v s))
                     (write v) (display " ↦ ") (write w)
                     (when (μkanren-var? w)
                       (display " level ") (display (μkanren-λ-level w s)))
                     (display "; ")))
            vars)
  (newline) (✓° s))
(°->list #f (fresh° (A) (∀° (x) (fresh° (B) (probe A B)
                                             (=° A `(arr ,B c))
                                             (probe A B)))))
```

```text {.fullwidth}
_0 ↦ _0 level 0; _1 ↦ _1 level 1;
_0 ↦ (arr _1 c); _1 ↦ _2 level 0;
((λ (α) (cons 'arr (cons α (cons 'c '())))))
```

$A$ (`_0`) has level 0 and $B$ (`_1`) level 1. Binding $A := (\mathtt{arr}\ B\ c)$ triggers
**Check** at level 0, which meets the unbound $B$ of level $1>0$: case (4), lower. A new variable
`_2` of level 0 is created and $B := \mathtt{\_2}$; **Check** eliminates no head and has no
arguments $\bar a$ to raise over, so the raising part is empty. This is NJK's “change to $i$ the tags of the variables in $t$ whose tag is $>i$”, done by a
binding instead of a mutation, so that it is undone by backtracking for free.

{{< /example >}}

### Discharge at the exit of a scope {#sec:module-discharge}

When `∀°` exits, some constraints may still mention $c$: suspended equations, generic disequalities of N,
absentos of micro's T. A residual that mentions $c$ outside its scope would be meaningless, and the printer
must never show an eigenvariable free. `μkanren-discharge` closes them, back at depth $d$:

1. **Raise.** Every unbound variable $Y$ of the equations and disequalities to be closed with
   $\ell(Y)\ge\ell(c)$ is raised:
   $Y := Y'\,c$ with $\ell(Y')=d$. Inside the scope $Y$ could depend on $c$; $Y'$ lives outside it, so the
   dependency becomes an explicit argument: $\forall c\,\exists Y$ is turned into $\exists Y'\,\forall c$
   with $Y = Y'\,c$. This is Miller's raising [MN p. 107] ({{< xref "prop:lambda-raising" "full" >}}), a bijection
   on solutions.
2. **Close.** A suspended equation $u \doteq v$ that mentions $c$ stands for
   $\forall c\,(u = v)$ and becomes $\lambda c.u \doteq \lambda c.v$, equivalent by {{< sc "ξ" />}}. A generic
   disequality is closed the same way, under {{< sc "generic" />}}'s reading of $c$ as a new name. An absento of T whose
   *term* mentions $c$ is closed too, since absence in $\lambda c.u$ is absence in $u$. An absento whose
   *datum* mentions $c$ moves to $E$ as `(absent d u)`, unless the levels entail it: if $u$ does not
   hold $c$ and all its variables have levels below $\ell(c)$, no instance of $u$ can ever hold $c$, and the
   constraint is dropped.
3. **Retry.** The raise bindings go through `μkanren-post-unify`, which wakes $E$, so the closed
   constraints are retried. With no raise, the closed equations are retried anyway.
4. **Repeat.** A raise may bring $c$ into more constraints (an absento of T on a raised $Y$ now
   watches $Y'\,c$; a prefix of D on $Y$ moves to N holding $c$). Discharge repeats until no raise is left.

The constraints that cannot be closed by an abstraction (a type on $F\,x$; an absento whose datum is $c$ on a
term that may still hold $c$) keep $c$ and print under a `∀` ({{< xref "sec:module-reify" "full" >}}).

{{< example note="Discharge: raising, closing, retrying" label="ex:module-discharge" >}}

```scheme {.fullwidth}
(define ((probe label . vars) s)   ; prints values and the levels of unbound variables
  (display label) (display ": depth ") (display (μkanren-λ-depth s))
  (for-each (λ (v) (display ", ") (write v) (display " ↦ ")
                   (write (μkanren-state-find/value v s))
                   (let1 (w (μkanren-state-find v s))
                     (when (μkanren-var? w)
                       (display " level ") (display (μkanren-λ-level w s)))))
            vars)
  (display ", E ") (write (μkanren-λ-delayed s)) (newline)
  (✓° s))
(°->list #f (fresh° (q) (∀° (a) (fresh° (f) (=° (@ f a) `(g ,a ,a))
                                             (probe "inside" f)))
                        (=° q 'ok)))
(°->list #f (fresh° (q) (∀° (x) (=° (@ q x) `(g ,q)) (probe "inside" q))))
```

```text {.fullwidth}
inside: depth 1, _1 ↦ _1 level 1, E ((= (@ _1 (eigen a)) (g (eigen a) (eigen a))))
((λ (α)
    (assert (≐ (ƛ (a) (@ α a a)) (ƛ (a) (cons 'g (cons a (cons a '()))))))
    'ok))
inside: depth 1, _0 ↦ _0 level 0, E ((= (@ _0 (eigen x)) (g _0)))
()
```

In the first, $f$ is created inside the scope of $a$ (level 1), so $f\,a$ is no pattern (the book's 8.A, four
unifiers and no mgu, [MN p. 213]) and is suspended. At the exit, $f$ has level $1\ge\ell(a)$: it is raised,
$f := f'\,a$ with $\ell(f')=0$, and the equation closes into $\lambda a.\,f'\,a\,a \doteq \lambda a.\,g\,a\,a$. That is
still no pattern (the argument $a$ is repeated), so it is reported. In the second, $F\,x \doteq g\,F$ is a pattern
equation, but $F$ itself occurs with no argument in its own body, case (4) with $\bar a \neq \langle\rangle$:
suspend. At the exit nothing needs raising ($\ell(F)=0$), the equation closes into
$\lambda x.\,F\,x \doteq \lambda x.\,g\,F$, which by η is $F \doteq \lambda x.\,g\,F$, and the retry fails the occurs
check: no answer, as it must be.

{{< /example >}}

### {{< sc "augment" />}}

$$
\dfrac{\Sigma; \mathcal{P}\cup\{D\} \longrightarrow G}{\Sigma; \mathcal{P} \longrightarrow D\supset G}\;(\text{augment})
$$

`(⊃° (D ...) g ...)` expands into `⊃ª`, which pushes the clauses on Γ for the body and gives the old Γ
back to every answer of the body:

```scheme {.fullwidth}
(define ((⊃ª clauses g) s)
  (let* ((x (μkanren-hh s))
         (Γ (μkanren-hh-Γ x))
         (Γ* (fold-right
               (λ (c Γ*)
                 (let1 (old (cond ((assq (car c) Γ*) => cdr) (else '())))
                   (cons (cons (car c) (cons (cdr c) old))
                         (if (null? old) Γ* (alist-delete (car c) Γ* eq?)))))
               Γ clauses)))
    (append-map§
      (λ (s1) (✓° (μkanren-with s1 (μkanren-hh-with (μkanren-hh s1) Γ: Γ))))
      (δ (g (μkanren-with s (μkanren-hh-with x Γ: Γ*)))))))
```

A clause is a pair `(relation . procedure)`: the relation is the dynamic relation's own procedure, used
as an `eq?` key, and the procedure maps the list of a call's arguments to the goal that the clause makes of
them. Since Γ lives in the state, `or°` branches cannot interfere, and restoring it on every answer is the
stack discipline of the book [MN p. 78], [MN p. 83]. Assuming a clause for a relation already in Γ replaces that
relation's entry by one with the new clause in front of the old ones, so a lookup costs the number of distinct
assumed relations, not the number of clauses. The `fold-right` puts the first clause of a list on top.

### {{< sc "backchain" />}} and `define-dynamic-relation`

In λProlog every predicate can be extended by an assumption. Here only relations made by
`define-dynamic-relation` can:

```scheme {.fullwidth}
(define-syntax define-dynamic-relation
  (syntax-rules ()
    ((_ (name arg ...))
     (define name
       (μkanren-dynamic
         (λ (arg ...) (λ (s) (δ ((μkanren-hyps° name (list arg ...) #f) s)))))))
    ((_ (name arg ...) g ...)
     (define name
       (μkanren-dynamic
         (λ (arg ...)
           (λ (s) (δ ((μkanren-hyps° name (list arg ...) (and° g ...)) s)))))))))

(define ((μkanren-hyps° key args static) s)
  (let* ((gs (map (λ (c) (c args))
                  (cond ((assq key (μkanren-hh-Γ (μkanren-hh s))) => cdr) (else '()))))
         (gs (if static (append gs (list static)) gs)))
    (if (null? gs) '() ((reduce-right orª #f gs) s))))
```

A call disjoins, in one flat `or°`, the assumed clauses for the relation, *most recent first*, and then
the static body. If $C_1,\dots,C_m$ are the clauses assumed for $r$ in the current Γ, in the order they were
assumed, and $B_r$ is the static body of $r$ (absent when it has none), then

$$
  r\,\bar t \;\rightsquigarrow\; C_m(\bar t) \;\vee\; \dots \;\vee\; C_1(\bar t) \;\vee\; B_r(\bar t),
$$

where $C_i(\bar t)$ unifies $\bar t$ with the head of $C_i$, its own `∀` variables renamed and its free
variables shared (see the clause syntax below), and runs its body. This is
{{< sc "backchain" />}} ({{< xref "fig:hh-rules" "full" >}}) with the choice of clause made by `or°` instead of by a selection rule; a
relation with neither hypotheses nor static body fails. When every clause answers at once, the answers come in λProlog's order; otherwise
interleaving decides. The relation is tagged with CHICKEN's `extend-procedure`, so `μkanren-dynamic?`
is an $O(1)$ test and no global registry is needed. Assuming a clause for a relation that is not dynamic is an
error, not a silent no-op:

```scheme {.fullwidth}
(define-dynamic-relation (n° x) (=° x 1))
(list (°->list/datum (fresh° (q) (⊃° ((n° 2)) (⊃° ((n° 3)) (n° q)))))
      (°->list/datum (fresh° (q) (⊃° ((n° 2) (n° 3)) (n° q)))))
(define (error-message thunk)     ; the message of the error `thunk` raises
  (handle-exceptions exn ((condition-property-accessor 'exn 'message #f) exn)
    (begin (thunk) #f)))
(define-relation (r° x) (=° x 1))
(error-message (λ () (°->list #f (fresh° (q) (⊃° ((r° 2)) (r° q))))))
```

```text {.fullwidth}
((3 2 1) (2 3 1))
"not a dynamic relation, see define-dynamic-relation"
```

The two orders are the book's [MN p. 78]: `p 2 => p 3 => p X` gives 3, 2, 1, and
`(p 2 & p 3) => p X` gives 2, 3, 1. In the first query the inner `⊃°` runs last, so Γ maps `n°` to
the clauses for 3 and 2, in this order, and the call disjoins $q=3$, $q=2$ and the static $q=1$. In the second,
`fold-right` puts the first clause of the list on top, so the clause for 2 comes before the one for 3.

### Clause syntax

{{< fullwidth >}}

| clause $D$ | meaning and expansion |
|---|---|
| `(rel t ...)` | a fact; `(λ (args) (fresh° (v ...) (=° args (list t ...))))` |
| `((rel t ...) ← g ...)` | a rule, infix |
| `(← (rel t ...) g ...)` | the same rule, prefix; rewritten to the infix form |
| `(∀ (w ...) D)` | $D$ with its own variables `w ...`, accumulated into the `fresh°` of the expansion |

{{< /fullwidth >}}

A rule expands to `(μkanren-clause* rel (λ (args) (fresh° (v ...) (=° args (list t ...)) g ...)))`,
and `μkanren-clause*` raises the error above when `rel` is not dynamic. Two kinds of variables appear
in a clause, as in the book [MN p. 86–88]:

- its *free* logic variables are those of the closure: shared with the context, and among all uses of
  the clause;
- its *own* `∀` variables are made by the `fresh°` inside the procedure, so they are renamed at
  each use, at the current level. That is NJK's “new tagged instance” of a clause
  {{< cite keys="NadathurJayaramanKwon1995" note="p. 14" >}}.

```scheme {.fullwidth}
(define-dynamic-relation (h° x))
(list (°->list/datum (fresh° (q y) (⊃° ((h° `(,y ,y))) (h° '(1 1)) (h° '(2 2)))))
      (°->list/datum (fresh° (q) (⊃° ((∀ (z) (h° `(,z ,z)))) (h° '(1 1)) (h° '(2 2)))
                                 (=° q 'ok))))
```

```text {.fullwidth}
(() (ok))
```

With the shared $y$, the first use binds $y:=1$ and the second use cannot match `(2 2)`; with the clause's
own $z$, each use gets a new $z$.

{{< example note="Levels reach into clauses, p. 16" cite="NadathurJayaramanKwon1995" label="ex:module-njk" >}}

With the program $\forall z\,(q\,z \supset p\,(d\,z))$, the goal $\exists x\,\forall y\,(q\,y \supset p\,x)$ must fail
and $\forall y\,\exists x\,(q\,y \supset p\,x)$ must succeed ({{< xref "ex:rules-scope" "full" >}}):

```scheme {.fullwidth}
(define-dynamic-relation (q° z))
(define-dynamic-relation (p° x) (fresh° (z) (=° x `(d ,z)) (q° z)))
(list (°->list #f (fresh° (x) (∀° (y) (⊃° ((q° y)) (p° x)))))
      (°->list #f (fresh° (r) (∀° (y) (fresh° (x) (⊃° ((q° y)) (p° x)))) (=° r 'ok))))
```

```text {.fullwidth}
(() ((λ () 'ok)))
```

In the first goal, $x$ has level 0. Backchaining on `p°` creates the clause variable $z$ inside the scope of
$y$ (level 1) and binds $x := (d\ z)$; **Check** lowers $z$ to level 0. The hypothesis `(q° y)` then
asks $z = y$, a level-0 variable against a level-1 eigenvariable: scope failure. Without lowering, $z$ would
keep level 1 and take $y$, and $x = (d\ y)$ would leak $y$ out of its scope.

{{< /example >}}

### Worked example: type inference {#sec:module-typeof}

The book's type inference for untyped λ-terms ({{< xref "sec:lambdatree-typeof" "full" >}}, [MN p. 190–191]) uses all three
rules at once:

```prolog {.fullwidth}
typeof (app M N) A :- typeof M (arr B A), typeof N B.
typeof (abs M) (arr A B) :- pi x\ typeof x A => typeof (M x) B.
```

In the module's syntax (`src/test/microkanren-lambda-programs.scm`):

```scheme {.fullwidth}
(define-dynamic-relation (typeof° m t)
  (cond°
    ((fresh° (M N B) (=° m `(app ,M ,N)) (typeof° M `(arr ,B ,t)) (typeof° N B)))
    ((fresh° (R A B) (=° m `(abs ,R)) (=° t `(arr ,A ,B))
       (∀° (x) (⊃° ((typeof° x A)) (typeof° (@ R x) B)))))))
```

The object term `abs x\ M` is `` `(abs ,(ƛ (x) M)) ``; `(M x)` is `(@ R x)`, a β-redex once $R$ is
bound. The answers for S, I and $\lambda x.\,x\,x$ (from the prototype's `examples.out`, which its
`examples.scm` prints byte for byte on the merged tree):

```text {.fullwidth}
(((arr (arr α (arr β γ)) (arr (arr α β) (arr α γ)))) ((arr α α)) ())
```

To see the rules at work, here is the same program with a trace goal that prints the depth and the walked
arguments, with the level of each unbound variable after `@`. The trace in the static body runs only
when the static clauses are tried, after the hypotheses:

```scheme {.fullwidth}
(define ((trace label . ts) s)
  (display label) (display " [depth ") (display (μkanren-λ-depth s)) (display "]")
  (for-each (λ (t) (display " ") (write (μkanren-state-find/value t s))
                   (let1 (w (μkanren-state-find t s))
                     (when (μkanren-var? w)
                       (display "@") (display (μkanren-λ-level w s)))))
            ts)
  (newline) (✓° s))
(define-dynamic-relation (typeof° m t)
  (trace "static typeof°" m t)
  (cond°
    ((fresh° (M N B) (=° m `(app ,M ,N)) (trace " app" M N B)
       (typeof° M `(arr ,B ,t)) (typeof° N B)))
    ((fresh° (R A B) (=° m `(abs ,R)) (=° t `(arr ,A ,B)) (trace " abs" R A B)
       (∀° (x) (⊃° ((typeof° x A)) (typeof° (@ R x) B)))))))
(°->list/datum (fresh° (q) (typeof° `(abs ,(ƛ (x) `(abs ,(ƛ (y) x)))) q)))
(°->list/datum (fresh° (q) (typeof° `(abs ,(ƛ (x) `(app ,x ,x))) q)))
```

```text {.fullwidth}
static typeof° [depth 0] (abs (ƛ (x) (abs (ƛ (y) x)))) _0@0
 abs [depth 0] (ƛ (x) (abs (ƛ (y) x))) _2@0 _3@0
static typeof° [depth 1] (abs (ƛ (y) (eigen x))) _3@0
 abs [depth 1] (ƛ (y) (eigen x)) _7@0 _8@0
static typeof° [depth 2] (eigen x) _8@0
((arr α (arr β α)))
static typeof° [depth 0] (abs (ƛ (x) (app x x))) _0@0
 abs [depth 0] (ƛ (x) (app x x)) _2@0 _3@0
static typeof° [depth 1] (app (eigen x) (eigen x)) _3@0
 app [depth 1] (eigen x) (eigen x) _6@1
static typeof° [depth 1] (eigen x) (arr _6 _3)
static typeof° [depth 1] (eigen x) _7@0
()
```

{{< thm kind="tutorial" note="λx.λy.x, step by step" >}}

1. *Depth 0, Γ empty.* The query $T$ is `_0`. No hypothesis for `typeof°`, so the static
   body runs. The `abs` clause creates $R,A,B$ (`_1`, `_2`, `_3`, level 0),
   binds $R := \lambda x.\,\mathtt{abs}\,(\lambda y.\,x)$ and $T := (\mathtt{arr}\ A\ B)$.
2. {{< sc "generic" />}}. `∀° (x)` records levels, raises the depth to 1 and makes the eigenvariable $x$ of
   level 1.
3. {{< sc "augment" />}}. `⊃°` pushes $\langle\texttt{typeof}^{\circ}, \lambda\mathit{args}.\ \mathit{args} \doteq (x\ A)\rangle$ on Γ.
4. *β.* The goal is `(typeof° (@ R x) B)`; `@` reduces the redex to
   $\mathtt{abs}\,(\lambda y.\,x)$, with $x$ now the eigenvariable, printed `(eigen x)`.
5. {{< sc "backchain" />}}, depth 1. The hypothesis is tried first: $(\mathtt{abs}\ \dots) \doteq x$ clashes.
   Then the static body: the `abs` clause creates $R',A',B'$ at level 1 and binds
   $B := (\mathtt{arr}\ A'\ B')$. Here **Check** runs: $B$ has level 0, $A'$ and $B'$ level 1, so both are
   *lowered*, to new variables `_7`, `_8` of level 0 (the trace shows
   `_7@0 _8@0`, the walked values). This is right: the type of the inner abstraction is part of the
   outer type, which lives outside the scope of $x$.
6. {{< sc "generic" />}}, {{< sc "augment" />}} again. Depth 2, eigenvariable $y$ of level 2, Γ now holds two clauses for
   `typeof°`, $(y\ A')$ on top of $(x\ A)$.
7. {{< sc "backchain" />}}, depth 2. The goal is `(typeof° x B')`. The most recent hypothesis gives
   $x \doteq y$, a clash of two eigenvariables. The older one gives $B' \doteq A$: a level-0 variable bound to
   another, fine. The static body is tried as well (the last trace line) and fails, since $x$ is neither an
   application nor an abstraction.
8. *Exits.* Each `∀°` gives its answers back their depth and discharges nothing (no constraint
   mentions $x$ or $y$); each `⊃°` gives Γ back. The answer is
   $T = \mathtt{arr}\ A\ (\mathtt{arr}\ A'\ A)$, printed `(arr α (arr β α))`.

{{< /thm >}}

{{< thm kind="tutorial" note="λx.x x fails by the occurs check" >}}

At depth 1, with the hypothesis $\mathtt{typeof}\ x\ A$, the goal is
$\mathtt{typeof}\ (\mathtt{app}\ x\ x)\ B$. The `app` clause binds $M,N := x$ and creates its $B''$
(`_6`) at level 1. The first subgoal $\mathtt{typeof}\ x\ (\mathtt{arr}\ B''\ B)$ uses the hypothesis:
$A := (\mathtt{arr}\ B''\ B)$, and since $\ell(A)=0$, **Check** lowers $B''$ to the level-0
`_7`. The second subgoal $\mathtt{typeof}\ x\ B''$ (printed with $B''$ walked to `_7`) asks
$\mathtt{\_7} \doteq A = (\mathtt{arr}\ \mathtt{\_7}\ B)$: micro's occurs check fails, and since the term holds
no λ-term, the `occurs` hook does not intervene. The static attempts fail too, and there is no answer,
the book's “no” [MN p. 191].

{{< /thm >}}

## micro's stores on λ-terms {#sec:module-stores}

λProlog has no disequality, no absento and no type constraints such as `symbol°` (its types are
static). `(aux kanren micro)` has all three ({{< xref "sec:micro-stores" "full" >}}), and
every relation built on them must keep working when its arguments are λ-terms. The readings adopted here extend
micro's semantics over λProlog's term model: equality is $\alpha\beta\eta$-equality, a flexible term is
undecided until its head is known, and an eigenvariable is, by default, a new name.

### Disequality: the `diseq` hook and the store N

{{< definition note="Trial" label="def:module-trial" >}}

The module *claims* a disequality $u \neq v$ when either side, walked, holds a λ-record or an
eigenvariable, and also, under the extensional reading once a `∀°` has run, a first-order one (in D an
absento of T could absorb it, and absence reads eigenvariables generically). Its *trial* unifies $u \doteq v$ in the current state, with **Check**, and classifies
the result (`μkanren-trial`):

- **`unsat`**\
  no unifier: the disequality holds for good and is dropped;
- **`entailed`**\
  a unifier that binds no variable older than the trial (or binds older variables only
  to distinct variables the trial itself created) and suspends nothing: $u=v$ already holds, and `≠°`
  fails;
- **kept**\
  otherwise: the pair is stored in N as `(reading u . v)` and re-tried after every `=°`.

{{< /definition >}}

The variables a trial creates (by pruning, by {{< sc "FF-same" />}}, by lowering) are *existential inside the
negation*: $\lambda x\,y.\,F\,x \neq \lambda x\,y.\,G\,y$ means $\neg\exists H.\ F = \lambda x.H \wedge G =
\lambda y.H$. A prefix of micro's D would wrongly store them as free variables, which is one reason N is a
separate store.

```scheme {.fullwidth}
(°->list #f (fresh° (q) (=° q (ƛ (x) x)) (≠° q (ƛ (y) y))))     ; entailed mod α
(°->list #f (fresh° (q) (≠° (@ (ƛ (x) `(g ,x)) 'a) '(g a))))    ; entailed mod β
(°->list #f (fresh° (q) (≠° (ƛ (x) x) (ƛ (x) 'k)) (=° q 'ok)))  ; holds for good
(°->list/datum (fresh° (q F) (=° q F) (≠° (@ F 'a) 'a)
                        (=° F (ƛ (z) z))))                 ; woken, violated
(°->list/datum (fresh° (q F) (=° q F) (≠° (@ F 'a) 'a)
                        (=° F (ƛ (z) 'b))))                ; woken, holds
(°->list #f (fresh° (q f g) (=° q (list f g))
              (≠° (ƛ (x y) (@ f x)) (ƛ (x y) (@ g y)))))
```

```text {.fullwidth}
()
()
((λ () 'ok))
()
((ƛ (z) b))
((λ (α β)
    (begin (deny (∃ (_3) (and (equal? α (ƛ (x) _3)) (equal? β (ƛ (y) _3))))))
    (cons α (cons β '()))))
```

Line by line: the first trial succeeds under {{< sc "ξ" />}} binding nothing, so it is `entailed` and
`≠°` fails; the second never reaches the module, since `@` has already β-reduced its left side to the
list `(g a)` and micro's own `≠°` fails on two equal terms; the third trial clashes ($x$ against $k$ under {{< sc "ξ" />}}), so the disequality is `unsat` and
dropped. In the fourth and fifth the trial $F\,a \doteq a$ is no pattern ($a$ is a constant) and suspends, so the
pair is kept in N; the binding of $F$ retries it, and it is violated by $\lambda z.z$ and holds for good
with $\lambda z.b$. In the last, the trial is the flexible–flexible problem of {{< xref "ex:module-ff" "full" >}} under two
binders: it binds the older $F$ and $G$ to $\lambda x.H$ and $\lambda y.H$ with a new $H$, so the pair is kept,
and the answer denies exactly that mgu, with $H$ (`_3`) existential inside the `deny`.

{{< paragraph "Migration from D to N." />}} A prefix of D born first-order may come to hold a λ-term or an eigenvariable
later, at any depth below its variables. The `post` hook moves it to N, as the tuple disequality it
stands for, *before* micro posts it again (E4 of {{< xref "def:design-invariants" "full" >}}). So D never holds a λ-term,
and micro's plain trial never decides a λ-equation without the scope check and the reading. The probe prints
N, D and E:

```scheme {.fullwidth}
(define ((probe label) s)
  (display label) (display ": N ") (write (μkanren-λ-disequalities s))
  (display ", D ") (write (μkanren-state-D s))
  (display ", E ") (write (μkanren-λ-delayed s))
  (newline) (✓° s))
(°->list #f (fresh° (q Y) (≠° q (list Y)) (probe "before")
                          (=° Y (ƛ (z) z)) (probe "after")))
```

```text {.fullwidth}
before: N (), D (((_0 _1))), E ()
after: N ((generic (_0) (_1))), D (), E ()
((λ (α) (begin (deny (equal? α (cons (ƛ (z) z) '())))) α))
```

The hook finds such prefixes from the new bindings, never by walking D (`μkanren-migrate`,
`aux.kanren.lambda.scm:895–944`). D held no λ-term before the binding, and every binding is in the
`assocs` the hook receives (E2), so a prefix holds one after the binding exactly when the value of a
binding that reaches it does. A prefix reaches a bound variable in one of two ways: micro's records list it
under the variable, as a side of one of its pairs (`μkanren-state-prefix-ids`), or the variable lies below
a compound side of the prefix, or below a value bound since, and then W lists it, which micro's `watch`
hook fills for every new prefix (`μkanren-λ-watch`). For each bound variable that either lists, the hook
walks the bound value once. If the value holds no λ-term, the variables it reaches go to W under the ids of
the prefixes that W listed and that are still live; if it holds one, each listed prefix is walked once and
moves. A first look of at most 64 nodes (`μkanren-new-terms?`) tells most first-order bindings at once
that they hold no λ-term, and then only the W-listed prefixes are looked at, since micro posts the
record-listed ones again anyway; with W empty the hook does nothing. Walking the prefixes themselves at every
binding, as the prototype did, made a store of $n$ disequalities cost $n^2$ walks.{{< sidenote >}}{{< xref "sec:roadmap-perf" "full" >}}
has the measurements.{{< /sidenote >}}

{{< paragraph "Subsumption by A." />}} A trial that binds a variable typed in A to a rigid λ-term or an eigenvariable
of which the type's predicate is false has no solution; `symbol°` and `number°` hold of neither. So the disequality is dropped, as micro
drops `(≠° q 5)` under `(symbol° q)`:

```scheme {.fullwidth}
(°->list #f (fresh° (q) (symbol° q) (≠° q (ƛ (x) x))))
```

```text {.fullwidth}
((λ (α) (assert (every (μ v (symbol? v)) (list α))) α))
```

{{< paragraph "Two readings of ∀." />}} What does $\forall x.\ q \neq x$ mean? λProlog has no $\neq$, but it has
`pi x\ not (q = x)`, which succeeds: $x$ is a new name, distinct from everything. The parameter
`μkanren-λ-reading` chooses, and each disequality keeps the reading in force when it was posted.

- `'generic` (the default) reads an eigenvariable as {{< sc "generic" />}}'s new name, ∇-like, as αKanren's noms
  {{< cite "ByrdFriedman2007" >}}. At the exit of the scope the constraint is closed: $\forall x.\ F\,x \neq x$
  becomes $F \neq \lambda x.x$, consistently whichever comes first, the binding or the $\neq$.
- `'extensional` reads an eigenvariable as any term of its universe, as in the miniKanren work on
  universal quantification {{< cite "Moiseenko2019,JinEtAl2021" >}}. The trial replaces each eigenvariable by a new
  variable of its level, after raising the variables that may depend on it, and counts as entailed when it
  binds older variables only to distinct such variables. Then $\forall x.\ q \neq x$ fails, since $x$ could
  be $q$.

```scheme {.fullwidth}
(°->list #f (fresh° (q) (∀° (x) (≠° q x))))
(°->list #f (fresh° (q F) (=° q F) (∀° (x) (≠° (@ F x) x))))
(°->list #f (fresh° (q F) (=° q F) (∀° (x) (≠° (@ F x) x)) (=° F (ƛ (z) z))))
(°->list #f (fresh° (q F) (=° q F) (∀° (x) (≠° (@ F x) x)) (=° F (ƛ (z) 'c))))
(parameterize ((μkanren-λ-reading 'extensional))
  (list (°->list #f (fresh° (q) (∀° (x) (≠° q x))))
        (°->list #f (fresh° (q F) (=° q F) (∀° (x) (≠° (@ F x) x))))
        (°->list #f (fresh° (q F) (=° q F) (∀° (x) (≠° (@ F x) x))
                                (=° F (ƛ (z) 'c))))))
```

```text {.fullwidth}
((λ (α) α))
((λ (α) (begin (deny (equal? α (ƛ (x) x)))) α))
()
((λ () (ƛ (z) 'c)))
(() ((λ (α) (∀ (x) (begin (deny (≐ (@ α x) x)))) α)) ())
```

Under the generic reading,
$\forall x.\ F\,x\neq x$ is the disequality $F \neq \lambda x.x$: violated by $F := \lambda z.z$, satisfied by
$F:=\lambda z.c$. Under the extensional reading it says that $F\,t \neq t$ for *every* $t$ of the
universe, so $F := \lambda z.c$ violates it ($t = c$); since it cannot be closed by an abstraction, it is printed
under a `∀`.

{{< paragraph "Projection." />}} micro drops a disequality over a variable that is out of the answer, since such a
variable can always be chosen to keep the sides apart. That fails for a variable inside an argument of a flexible
term: $\exists Y.\ G \neq F\,Y$ is $F \neq \lambda z.G$, since $F$ may ignore its argument. Such an entry is kept,
and its variable prints as a working variable, read existentially:

```scheme {.fullwidth}
(°->pretty (fresh° (q) (fresh° (F G Y) (=° q (list F G)) (≠° G (@ F Y)))))
```

```text {.fullwidth}
(((α β) : (≠ β (@ α _3))))
```

### Absence: the `parts` hook

`absent°` looks for its datum in the *parts* of a λ-term (`μkanren-λ-parts`), never in binder names
or indices. A flexible term has no parts yet: it is `'stuck` and watched whole, like a variable, and decided
once its head is known. Below a binder, the parts that mention the binder stay closed ($\lambda x.(a\,.\,b)$ is
looked into as $\lambda x.a$ and $\lambda x.b$), so a watched term never has a loose index.

```scheme {.fullwidth}
(°->list #f (fresh° (q F) (=° q F) (absent° 'c (@ F 'c))))
(°->list/datum (fresh° (q F) (=° q F) (absent° 'c (@ F 'c)) (=° F (ƛ (z) 'b))))
(°->list #f (fresh° (q) (absent° 'x (ƛ (x) `(g ,x))) (=° q 'ok)))
(°->list #f (fresh° (q F) (=° q F) (absent° 'c (ƛ (x) `(,(@ F x) c)))))
(°->list #f (fresh° (q F) (=° q F) (∀° (x) (absent° x (@ F x)))))
(°->list #f (fresh° (q) (∀° (x) (absent° x q))))
```

```text {.fullwidth}
((λ (α) (assert (absent? 'c (@ α 'c))) α))
((ƛ (z) b))
((λ () 'ok))
()
((λ (α) (∀ (x) (assert (absent? x (@ α x)))) α))
((λ (α) α))
```

In order: $c \notin F\,c$ waits; $F := \lambda z.b$ drops the argument, so it holds; the binder name `x`
is not the symbol `'x`; $c$ is found at once outside the flexible part; an absento of an eigenvariable on a
term that may still hold it keeps $x$ and prints under `∀`; and $\forall x.\ x \notin q$ is entailed by the
levels ($q$ has level $0<1$, so no instance of $q$ can hold $x$) and dropped. The datum may itself be a λ-term,
or reduce to an atom (`(@ G 'b)` is `a` once $G := \lambda z.a$): it is then unified, modulo βη, as micro
unifies a compound datum.

### Types: the `tag` hook

A type on a flexible term waits in E as `(tag tag u)`; the `post` hook does the same for a variable of
A just bound to one. A rigid λ-term or an eigenvariable is decided by the type's predicate: abstractions and
eigenvariables are neither symbols nor numbers, while a type of the user's made with `define-μkanren-tag`
may hold of them. micro's types are disjoint, so two different types on the same flexible term fail at once:

```scheme {.fullwidth}
(°->list #f (fresh° (q F) (=° q (@ F 'a)) (symbol° q)))
(°->list/datum (fresh° (q F) (=° q (@ F 'a)) (symbol° q) (=° F (ƛ (z) z))))
(°->list #f (fresh° (q F) (=° q (@ F 'a)) (symbol° q) (number° q)))
(°->list #f (fresh° (q) (∀° (x) (symbol° x))))
(°->list #f (fresh° (q F) (=° q F) (∀° (x) (symbol° (@ F x)))))
```

```text {.fullwidth}
((λ (α) (assert (every (μ v (symbol? v)) (list (@ α 'a)))) (@ α 'a)))
(a)
()
()
((λ (α) (∀ (x) (assert (every (μ v (symbol? v)) (list (@ α x))))) α))
```

{{< thm kind="pitfall" note="Readings are per constraint, and only for ≠" >}}

The extensional reading applies to `≠°` only; `absent°` and the types always read an eigenvariable as
{{< sc "generic" />}} does. A disequality keeps the reading in force when it was posted; a first-order disequality that
migrates from D to N later takes the reading in force when it migrates, since D records none. The two can differ
only if the program changes `μkanren-λ-reading` between the two goals.

{{< /thm >}}

## Reification {#sec:module-reify}

micro reifies an answer as a λ-expression whose parameters name the answer's variables and whose body lists the
constraints and ends with the value ({{< xref "sec:micro-reify" "full" >}}). The module plugs into that through the hooks
`value`, `repr`, `terms`, `forms` and `environment` ({{< xref "ch:design" "full" >}}).

{{< paragraph "Values." />}} Deep values are β-normal and η-short (`μkanren-λ-value`). They are used by answers, by
D, A and T, by `project°` and by aggregation.

{{< paragraph "Binders." />}} An abstraction prints as `(ƛ (x y) body)`, nested binders merged. A binder is named
after its hint, renamed apart from the binders around it, from every symbol of its body, and from the operators
of the rebuilding code (`cons`, `quote`, `vector`, `make-record-instance`, `ƛ`, `@`,
`eigen`, `bvar`). So neither capture nor shadowing can mislead the reader (Ma and Friedman's
“true = false”, {{< xref "sec:lkanren-merge" "full" >}}), and a ground answer evaluates back to the same term:

```scheme {.fullwidth}
(°->list/datum (fresh° (q) (=° q (ƛ (a) (ƛ (a) a)))))
(μkanren-datum (μkanren-abstract 'cons (λ (c) `(a ,c))))
```

```text {.fullwidth}
((ƛ (a a1) a1))
(ƛ (cons1) (a cons1))
```

{{< paragraph "Applications" />}} print as `(@ h a ...)`, so a flexible application `(@ α x)` cannot be mistaken
for the list `(α x)`.

{{< paragraph "Residual forms." />}} The constraints of the λ layer print as Scheme forms that can be evaluated:

{{< fullwidth >}}

| constraint | form in the answer |
|---|---|
| suspended equation (E) | `(assert (≐ u v))` |
| type on a flexible term (E) | `(assert (every (μ v (symbol? v)) (list u)))` |
| absento with a pending term (E, T) | `(assert (absent? d u))` |
| disequality whose trial binds (N) | `(begin (deny (equal? α t)))`, with `(∃ (_3) ...)` inside `deny` when the trial creates variables |
| disequality whose trial only suspends (N) | `(begin (deny (≐ u v)))` |
| any of them still holding an eigenvariable | wrapped in `(∀ (x) form)` |

{{< /fullwidth >}}

The forms of E and of N are sorted by their printed form, as micro sorts D and T, and a form that says what
an earlier one says, up to the names of the binders of `ƛ`, `∀` and `∃`, is kept once
(`μkanren-sort-forms`, `μkanren-form-α-key`; both came with the merge, commit `5be5f35`). So
the printed answer depends far less on the order of the goals that posted its constraints, and the same
disequality posted as $q\ne\lambda x.\, x$ and, through $q=F$, as $F\ne\lambda y.\, y$ prints once:

```scheme {.fullwidth}
(°->list #f (fresh° (q F) (=° q F) (≠° q (ƛ (x) x)) (≠° F (ƛ (y) y))))
(°->list #f (fresh° (q F) (=° q F) (≠° (@ F 'b) 'a) (≠° (@ F 'a) 'b)))
(°->list #f (fresh° (q F) (=° q F) (≠° (@ F 'a) 'b) (≠° (@ F 'b) 'a)))
```

```text {.fullwidth}
((λ (α) (begin (deny (equal? α (ƛ (x) x)))) α))
((λ (α) (begin (deny (≐ (@ α 'a) 'b))) (begin (deny (≐ (@ α 'b) 'a))) α))
((λ (α) (begin (deny (≐ (@ α 'a) 'b))) (begin (deny (≐ (@ α 'b) 'a))) α))
```

On 12,000 random λ programs, each run in its order, reversed and shuffled, the printed answers of 578
depended on the order of the goals in the prototype, and of 165 on the merged tree; 161 of those have a
residual `≐` in some order, the limit of {{< xref "sec:roadmap-lim-huet" "full" >}}.
`≐` is exported: it decides αβη-equality of closed terms by unifying them in the empty state, so the forms
evaluate. Through the `terms` hook, the variables of residual equations are reified *after* those of
the answer, so they are named `α`, `β`, … rather than `_2`
({{< xref "ex:module-forget" "full" >}}). micro's show module gives the αKanren-style view `°->pretty`:

```scheme {.fullwidth}
(°->pretty (fresh° (q) (∀° (x) (=° (@ q `(g ,x)) `(h (g ,x))))))
(°->pretty (fresh° (q) (∀° (x) (=° (@ q x x) x))))
```

```text {.fullwidth}
((α : (= (ƛ (x) (@ α (g x))) (ƛ (x) (h (g x))))))
((α : (= (ƛ (x) (@ α x x)) (ƛ (x) x))))
```

{{< paragraph "No free eigenvariable." />}} Every constraint that holds an eigenvariable past its scope is closed, by
`ƛ` or by `∀`, so no eigenvariable ever appears free in an answer. The one value that could hold one is the
answer itself, when the variable that `°->list` reifies is created inside a `∀°`. λProlog reports no binding
for a variable quantified inside `pi x\ `, and this answer cannot be told without $x$, so reifying it is an error:

```scheme {.fullwidth}
(error-message (λ () (°->list #f (∀° (x) (fresh° (q) (=° q x))))))
```

```text {.fullwidth}
"the answer holds the eigenvariable of a ∀° it was created in: create the variable it reifies outside every ∀°"
```

{{< paragraph "Live ground answers." />}} `ƛ`, `@` and `≐` are bound in the module's environment, which the
`environment` hook hands to `°->list/ground`. A ground answer is therefore a λ-term one can apply:

```scheme {.fullwidth}
(@ (car (°->list/ground (fresh° (q) (=° q (ƛ (x y) `(g ,x ,y)))))) 'b 'b)
```

```text {.fullwidth}
(g b b)
```

`°->list/datum` answers plain data instead, comparable with `equal?` against quoted book answers; that is what
the suite uses, and `μkanren-repr->datum` of `(aux kanren micro show)` turns micro's rebuilding code
into such data.

{{< thm kind="pitfall" note="Hints are not part of equality" >}}

`equal?` sees hints, the unifier does not. `(ƛ (x) x)` and `(ƛ (y) y)` unify and are `μkanren-α=?`,
but they are not `equal?`: `equal?` compares records slot by slot, hint included, and the hint is
kept in the record so that answers print the user's binder names. When comparing λ-terms in host code, use `μkanren-α=?` or `≐`.
A related trap is Scheme's own: `(ƛ (quote) 'a)` shadows `quote` while the body is built; terms built through
`μkanren-abstract` with such a hint print and evaluate correctly.

{{< /thm >}}

## API reference {#sec:module-api}

{{< fullwidth >}}

| name | meaning |
|---|---|
| ***Terms*** | |
| `(ƛ (x ...) body)` | λ-abstraction over Scheme binders, η-short |
| `(@ f a ...)` | application; β at once on an abstraction, nested applications flattened |
| `(≐ u v)` | αβη-equality of closed terms, for residual forms |
| `(μkanren-abstract name f)` | the abstraction of the term `(f p)`, `p` a placeholder; binder hinted `name` |
| `(μkanren-apply f args)` | `@` on a list of arguments |
| `(μkanren-hnorm t s)` | head normal form of `t` in state `s` ({{< xref "def:module-hnf" "full" >}}) |
| `(μkanren-α=? u v)` | α-equivalence of deep values, hints ignored |
| `(μkanren-datum t)` | a term as data, printed without a state |
| `μkanren-lam?` `μkanren-app?` `μkanren-eigen?` `μkanren-bvar?` `μkanren-λ-term?` | record predicates; the last is their union |
| `μkanren-lam-hint` `μkanren-eigen-name` `μkanren-eigen-level` | accessors |
| ***Goals*** | |
| `(∀° (x ...) g ...)` | {{< sc "generic" />}}; `(∀ª name f)` its procedural form, `f` taking the eigenvariable |
| `(⊃° (D ...) g ...)` | {{< sc "augment" />}}; `(⊃ª clauses g)` its procedural form |
| `(define-dynamic-relation (r a ...) g ...)` | a relation that hypotheses can extend; with no `g`, no static clauses |
| `(μkanren-dynamic f)` `(μkanren-dynamic? f)` | tag a procedure as dynamic, test the tag |
| `μkanren-hyps°` `μkanren-clause` `μkanren-clause/vars` `μkanren-clause*` | what the macros expand to |
| ***Clauses $D$*** | |
| `(r t ...)` `((r t ...) ← g ...)` `(← (r t ...) g ...)` `(∀ (v ...) D)` | fact, rule (infix and prefix), own variables |
| ***Answers*** | |
| `(°->list/datum g)` | the answers of `g` as plain data, constraints dropped |
| `μkanren-λ-show-extension` | how the show module reads the module's answers, registered at load time |
| ***Engine*** | |
| `μkanren-λ-reading` | parameter, `'generic` (default) or `'extensional` |
| `(μkanren-λ-depth s)` | the current universe level |
| `(μkanren-λ-level α s)` | the level of variable `α` |
| `(μkanren-λ-delayed s)` | the suspended constraints E |
| `(μkanren-λ-disequalities s)` | the λ-disequalities N |
| `μkanren-λ-extension` | the registered extension record |
| ***In `(aux kanren micro show)`*** | |
| `(°->pretty g)` `μkanren-answer->pretty` | αKanren-style answers, `(value : constraint ...)` |
| `(μkanren-repr->datum r)` | micro's rebuilding code as data; no longer exported by the module, where it clashed with this one |

{{< /fullwidth >}}

## Summary {#sec:module-summary}

- **Terms.** Four records, locally nameless: `μkanren-lam` (interned hint, body),
  `μkanren-app`, `μkanren-eigen` (name, level, uninterned id), `μkanren-bvar`. `ƛ` uses
  Scheme binders and builds η-short; `@` β-reduces at once. Terms built alike are `equal?`; α-equality is
  `μkanren-α=?` and `≐`. Lists remain data: `(@ 'g 'a)` is not `'(g a)`.
- **State.** One immutable record in micro's slot `X`: depth, top, the levels $L$/$L_n$ (an
  sbral, lazily padded), Γ (one entry per relation), E (suspended constraints), N (λ-disequalities), W
  (the prefixes of D that reach each variable). `∀°` and `⊃°` restore depth and Γ on every answer;
  branches never share it.
- **Unification.** micro does the first-order part; the hook applies {{< sc "ξ" />}}, {{< sc "η" />}},
  {{< sc "Rigid" />}}, {{< sc "FF-same" />}}, {{< sc "FR" />}}/FF-diff by variable elimination, and suspends
  non-patterns: the rules of {{< xref "fig:rules-pattern" "full" >}} with the prefix erased into levels. Patterns are read
  off levels. Elim prunes and lowers only strict occurrences, fails an
  occurrence of $F$ only by Nipkow's size argument, and suspends whatever a later binding could decide.
- **Check.** Every binding is scope-checked at its variable's level (NJK's binding rule with pruning),
  or taken back into E when a non-pattern decides it. Fast paths skip it before any `∀°`, on plain terms and
  for top-level variables. Wake-up retries E in rounds while a round binds, and terminates when hnf does.
- **∀° and ⊃°.** {{< sc "generic" />}} runs its body one universe deeper with a new eigenvariable and discharges
  the residuals on exit (raise, close by ξ, retry, repeat). {{< sc "augment" />}} pushes closures on Γ. Dynamic relations
  backchain on hypotheses first, most recent first, then on their static body; a clause's free variables are
  shared, its `∀` variables renamed per use.
- **Stores.** `≠°` on λ-terms goes to N with a trial whose new variables are existential;
  D never holds a λ-term, and the prefixes a binding brings one into move to N, found per binding;
  two readings of $\forall$, generic (default) and extensional. `absent°` looks into
  parts and watches flexible terms; types wait on flexible terms and are decided by their predicate.
- **Answers.** β-normal, η-short, binders renamed apart; residual forms sorted, each kept once up to
  α; residuals as `(assert (≐ u v))`,
  `(deny ...)`, `(absent? ...)`, closed with `∀` when they keep an eigenvariable; never a free
  eigenvariable; ground answers are live terms.
