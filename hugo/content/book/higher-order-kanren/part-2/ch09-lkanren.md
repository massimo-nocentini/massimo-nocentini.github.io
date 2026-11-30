---
title: "Higher-order miniKanren: the literature"
weight: 10
label: "ch:lkanren"
math: true
draft: false
---

The previous chapters described what λProlog is. It has a logic, higher-order hereditary Harrop
formulas ({{< xref "ch:hh" "full" >}}). It has a term language, simply typed λ-terms used as λ-tree syntax
({{< xref "ch:lambda" "full" >}} and {{< xref "ch:lambdatree" "full" >}}). It has a unifier, Huet's procedure or its decidable core, pattern
unification ({{< xref "ch:hounif" "full" >}}). And it has a style of programming ({{< xref "ch:apps" "full" >}}). This chapter
changes the point of view. Several people have tried to put these ideas into a miniKanren, and
several systems implement λProlog efficiently. What did they actually do, and what went wrong?

The user named one paper as the key reference: Ma and Friedman, *A New Higher-order
Unification Algorithm for λKanren* {{< cite "MaFriedman2021" >}}. We present it in full in
{{< xref "sec:lkanren-mf21" "full" >}}, followed by a critical assessment against pattern unification and nominal
unification ({{< xref "sec:lkanren-assess" "full" >}}). Then we survey the rest of the literature. The earlier
λKanren paper {{< cite "MaLuFriedman2020" >}} comes first ({{< xref "sec:lkanren-mk20" "full" >}}). Then nominal unification
and αKanren {{< cite "UrbanPittsGabbay2004,ByrdFriedman2007" >}} ({{< xref "sec:lkanren-nominal" "full" >}}). Then
eigenvariables, negation and ∀ inside miniKanren
{{< cite "HemannByrdFriedman2013,Moiseenko2019,JinEtAl2021" >}} ({{< xref "sec:lkanren-eigen" "full" >}}). Last come the
techniques used by real λProlog systems, Teyjus, ELPI and Makam ({{< xref "sec:lkanren-impl" "full" >}}). The chapter
ends with a comparison table of the design options ({{< xref "sec:lkanren-compare" "full" >}}). It does
*not* choose between them: the choice is made in {{< xref "ch:design" "full" >}}.

## The map of the territory {#sec:lkanren-map}

The book gives the logic and an operational semantics. It has the search rules {{< sc "and" />}},
{{< sc "augment" />}}, {{< sc "generic" />}} and {{< sc "backchain" />}}, plus unification of λ-terms. A
miniKanren that wants to host this must answer six concrete questions. The rest of the chapter is
organized around them.

- **Q1. Representation of λ-terms.** The options are named binders, de Bruijn indices, de
  Bruijn levels, locally nameless terms, nominal atoms, or explicit substitutions. The goal is to
  make α-equivalence cheap and to avoid β as far as possible.
- **Q2. Which unification runs inside `=°`.** There are five candidates: first-order (today),
  nominal (αKanren), Miller's pattern unification $L_\lambda$ (λKanren 2020, Teyjus 2, ELPI), Huet's full
  pre-unification, or the “static closures” of Ma and Friedman 2021.
- **Q3. How to implement {{< sc "generic" />}} ($\forall x.G$).** You need fresh eigen-constants
  plus a *scope check*. The check can use an explicit quantifier prefix
  {{< cite "Miller1991,MaLuFriedman2020" >}}, numeric universe indices or levels
  {{< cite "NadathurJayaramanKwon1995,DunchevEtAl2015" >}}, or an absento-like constraint over the
  variables in scope {{< cite "HemannByrdFriedman2013" >}}.
- **Q4. How to implement {{< sc "augment" />}} ($D\supset G$).** A hypothetical clause must be visible
  to every relation call made during the proof of $G$, and only there. In a shallow embedding this
  clashes with the lexical scope of host-language procedures.
- **Q5. What to do outside the decidable fragment.** You can fail, delay the equation as a
  constraint, or enumerate unifiers.
- **Q6. How the new features meet the other constraints** `≠°`, `absent°` and the
  type tags. Eigen-constants and disequality do not mix naively.

The historical arc, in the notes' order: Miller 1991 ($L_\lambda$, mixed prefixes, raising and pruning)
{{< cite "Miller1991" >}}; Nipkow 1993 (functional, de Bruijn) {{< cite "Nipkow1993" >}}; Nadathur, Jayaraman and Kwon
1995 (universe indices) {{< cite "NadathurJayaramanKwon1995" >}}; Dowek, Hardin, Kirchner and Pfenning 1996
(explicit substitutions) {{< cite "DowekHardinKirchnerPfenning1996" >}}; Urban, Pitts and Gabbay 2004 (nominal
unification) {{< cite "UrbanPittsGabbay2004" >}}; Nadathur and Linnell 2005 (on-the-fly raising)
{{< cite "NadathurLinnell2005" >}}; αKanren 2007 {{< cite "ByrdFriedman2007" >}}; ELPI 2015 {{< cite "DunchevEtAl2015" >}};
then the miniKanren papers of 2019–2021
{{< cite "Moiseenko2019,MaLuFriedman2020,MaFriedman2021,JinEtAl2021" >}}.

## Ma and Friedman 2021: static closures {#sec:lkanren-mf21}

### What kind of paper this is

The paper is a ten-page workshop paper, presented at the miniKanren Workshop 2021. Its abstract states
the thesis (p. 1):

{{< blockquote >}}

“λKanren, adapted from λProlog, extends miniKanren with higher-order logic programming.
The existing higher-order unification algorithms, however, are neither sound nor complete w.r.t. an
“intuitive” understanding of α-equivalence. This paper shows these gaps and proposes a new method to
handle α-equivalence in higher-order unification.”

{{< /blockquote >}}

It opens provocatively: “Is there a world where true is equal to false? Indeed, there is, if
higher-order unification and miniKanren meet each other” (p. 1).

The background section recalls the one notion from {{< xref "ch:hounif" "full" >}} that the whole paper argues
about, in its own words (p. 1): “For an application form $Fa$, if $F$ is a unification
variable, then $a$ must be a list of zero or more distinct bound variables. Such restricted application
forms are called *patterns* and we hereafter refer to the problem identified by Miller as
*pattern unification*.” The related work (p. 7–8) adds Huet's vocabulary: a term is *rigid*
“if its head symbol is a bound variable or a constant”, and *flex* “if its head symbol
is a unification variable”. Keep in mind one fact for later: in every query of §2–4, the unknown
$X$ sits under a λ but is *not* applied to anything. It is a pattern with zero arguments, so
pattern unification lets it depend on none of the bound variables.

{{< thm kind="pitfall" note="a preview, not an algorithm" >}}

The conclusion says: “This paper shows a preview of static closures” (p. 9). The paper has
**no algorithm listing, no inference rules for unification, no theorems and no proofs**. Its
formal content is two grammars, three operations on scopes and three worked examples. Its code is a
set of REPL transcripts. Soundness and completeness are explicitly future work: “We
anticipate extending the formulation of higher-order unification with static closures and derive a
sound and complete algorithm for α-equivalence” (p. 9). The rules in {{< xref "sec:lkanren-recon" "full" >}} below
are our own *reconstruction*, not the paper's, and we flag them as such. (Where this chapter
says “the notes”, it means the unpublished working notes from which this survey was written.)

{{< /thm >}}

The paper has seven sections. §1 gives background. §2 asks “grafting or substitution?”
(p. 2–4). §3 shows how one can “turn false to true” (p. 4). §4 introduces static closures
(p. 5–6). §5 describes a shallow-embedding implementation of the language (p. 6–7). §6 is related
work (p. 7–8) and §7 the conclusion. The paper uses two box styles for examples: “solid
boxes for examples that are complete and dash boxes for examples that are incomplete or somewhat
questionable” (footnote 2, p. 2). In every `(run 1 X ...)` of the paper, `X` is simply
existentially quantified at the top, outside every λ (footnote 1, p. 2).

### Grafting versus substitution {#sec:lkanren-graft}

First-order miniKanren already has a word for what unification produces. For

```scheme {.fullwidth}
> (run 1 X
    (== X 'cat))
'(cat)
```

the paper says “internally, the answer is a grafting … written as $\{X\mapsto
\texttt{'cat}\}$” (p. 2).

{{< definition note="Grafting and substitution, p. 2–3" cite="MaFriedman2021" label="def:lkanren-graft" >}}

A *grafting* $\{X\mapsto t\}$ is a purely textual replacement of the unification variable $X$
by $t$. It is *not* capture-avoiding: grafting $X\mapsto a$ into $\lambda a.\, X$ yields
$\lambda a.\, a$, so the name $a$ gets captured. A *substitution* is the capture-avoiding
instantiation of standard higher-order unification: “Standard higher-order unification relies
on substitution, but not grafting, to instantiate unification variables. Substitution is
capture-avoiding, whereas grafting is not” (p. 3).

{{< /definition >}}

In first-order unification the two notions coincide, because there are no binders. They part ways
as soon as terms have binders. The paper follows a “novice” through three queries. The first
one, α-equivalence of closed terms, is unproblematic:

```scheme {.fullwidth}
> (run 1 X
    (== (λ (a) a) (λ (b) b)))
'(_0)
```

(`_0` means that $X$ is unrestricted). Then, “out of curiosity”, the novice
puts the query variable under a binder and asks “Does this query succeed?”:

```scheme {.fullwidth}
> (run 1 X
    (== (λ (a) X) (λ (b) b)))
'()
```

“Surprisingly enough, with higher-order unification, there is no answer.” The novice
expects $X = a$. The reason is the *scope restriction*.

{{< definition note="Scope restriction, p. 3" cite="MaFriedman2021" label="def:lkanren-scope" >}}

“Unification variables are ∃-quantified and lambda variables are ∀-quantified. A scope is a
list of those quantifiers. Further, a ∀-quantified variable may instantiate (or occurs in the
instantiation of) an ∃-quantified variable, only if the ∀ variable precedes the ∃ variable in the
scope.” As a side condition on a binding in a mixed prefix $Q$:

$$
  \dfrac{X \text{ is } \exists\text{-quantified in } Q \qquad \forall y\in FV_\forall(t).\; y \prec_Q X}
        {X\mapsto t \text{ is allowed}}
$$

{{< /definition >}}

For `λa.X =? λb.b` the scope is `'((∃ X) (∀ a))`. The variable $a$ comes *after* $X$, so
it cannot instantiate $X$. This is exactly λProlog's behaviour: it is the eigenvariable condition of
{{< sc "generic" />}} ({{< xref "ch:hh" "full" >}}), and in unification it is what raising and pruning enforce
({{< xref "ch:hounif" "full" >}}). The paper draws the opposite conclusion (p. 3): “It is fair to say that
the existing pattern unification algorithms are not complete w.r.t. the natural sense of
α-equivalence.” It also says (p. 3): “For beginners who are not familiar with higher-order
unification, α-equivalence is only decided by the binder positions. But pattern unification imposes
an appendage limitation by taking unification variables into account.”

A conjunction shows why the restriction has a reason to exist (dashed box, p. 3):

```scheme {.fullwidth}
> (run 1 X
    (== (λ (a) X) (λ (b) b))
    (== (λ (c) X) (λ (d) d)))
```

“Associating X with a cannot work, neither does c. If we text-replace X with either,
then the other one fails.” The paper's first proposal is to stop treating λ-variables as names:
“We first propose to treat unification variables and lambda variables differently. In
particular, lambda variables are effectively constants if they are represented by de Bruijn levels”
(p. 3).

{{< definition note="de Bruijn levels and indices, footnote 3, p. 4" cite="MaFriedman2021" label="def:lkanren-levels" >}}

“There are two ways to implement de Bruijn's nameless syntax, indices and levels. Both use
numbers to represent variables” {{< cite "deBruijn1972" >}}. A *level* counts binders from the
*outside*: the outermost binder is $0$. An *index* counts binders from the *inside*:
the nearest binder is $0$.

{{< /definition >}}

{{< example >}}

In $\lambda c.\, \lambda d.\, c$, the variable $c$ has level $0$ and index $1$, and $d$ has level $1$ and
index $0$. The term is $\lambda.\lambda.\,0$ with levels and $\lambda.\lambda.\,1$ with indices. The
paper writes the level $\ell$ as `d`$\ell$. So `d0` names the outermost enclosing
binder, whatever it is called, and the answer `'(d0)` reads: “these two terms can be made
α-equal, if X corresponds to de Bruijn level 0” (p. 3).

{{< /example >}}

With levels, the two problematic queries succeed (solid boxes, p. 3):

```scheme {.fullwidth}
> (run 1 X
    (== (λ (a) X) (λ (b) b)))
'(d0)
> (run 1 X
    (== (λ (a) X) (λ (b) b))
    (== (λ (c) X) (λ (d) d)))
'(d0)
```

“If we instantiate X with d0 and reify these levels w.r.t. their binders, we have
the problem solved with no surprise”: the two equations become `(== (λ (a) a) (λ (b) b))` and
`(== (λ (c) c) (λ (d) d))`. The paper goes on (p. 3–4): “using grafting with de Bruijn
levels captures the essence of α-equivalence: names don't matter. A unification algorithm based on de
Bruijn levels would also be more straightforward because it's practically first-order. But, we cannot
yet lift the scope restriction on lambda variables and drop in de Bruijn levels, because sometimes
names do matter and …”. The sentence continues in the title of §3.

{{< thm kind="kanren" note="(aux kanren micro) already grafts" >}}

Grafting is what a first-order unifier does on nameless terms. Today's `(aux kanren micro)` unifies records slot
by slot, so a `define-record` is a new term constructor for free. If we write λ-terms with de
Bruijn indices as records, `=°` grafts. It reproduces the paper's answers, and also the problems
discussed below. The demonstration uses indices, not levels; for the examples here only the
outermost binder matters, and it is index $0$ under one λ.

```scheme {.fullwidth}
(import scheme (chicken base) (chicken pretty-print)
        (aux base) (aux stream) (aux kanren micro))

(define-syntax-rule (show label expr)
  (begin (display ";; ") (display label) (newline)
         (pretty-print expr)))

;; 1. Named binders as plain lists: syntactic unification ignores alpha.
(show "named: (λ a a) = (λ b b)"
  (°->list #f (fresh° (q) (=° '(λ a a) '(λ b b)))))

;; 2. Nameless binders as records with de Bruijn indices.
(define-record lam body)
(define-record dbi n)
(define (λ. t) (make-lam t))
(define (ix n) (make-dbi n))

(show "de Bruijn: λ.0 = λ.0"
  (°->list #f (fresh° (q) (=° (λ. (ix 0)) (λ. (ix 0))))))
(show "grafting: λa.X = λb.b"
  (°->list #f (fresh° (x) (=° (λ. x) (λ. (ix 0))))))
(show "grafting: λa.X = λb.b  and  λc.X = λd.d"
  (°->list #f (fresh° (x) (=° (λ. x) (λ. (ix 0)))
                          (=° (λ. x) (λ. (ix 0))))))
(show "true = false: λa.λa.X = λc.λd.c"
  (°->list #f (fresh° (x) (=° (λ. (λ. x)) (λ. (λ. (ix 1)))))))
(show "dangling: λa.X = λb.b, then Q = X at top level"
  (°->list #f (fresh° (q) (fresh° (x) (=° (λ. x) (λ. (ix 0)))
                                      (=° q x)))))
```

```text {.fullwidth}
;; named: (λ a a) = (λ b b)
()
;; de Bruijn: λ.0 = λ.0
((λ (α) α))
;; grafting: λa.X = λb.b
((λ () (make-record-instance 'dbi 0)))
;; grafting: λa.X = λb.b  and  λc.X = λd.d
((λ () (make-record-instance 'dbi 0)))
;; true = false: λa.λa.X = λc.λd.c
((λ () (make-record-instance 'dbi 1)))
;; dangling: λa.X = λb.b, then Q = X at top level
((λ () (make-record-instance 'dbi 0)))
```

The first query shows that named binders as plain data are useless: α-equivalent terms do not
unify. The next three reproduce the paper's `'(_0)`, `'(d0)`, `'(d0)`. The fifth
is the “true = false” problem of the next subsection. The answer `(dbi 1)` is
perfectly correct for the nameless terms, but it denotes the *outer* binder. In the user's
named term $\lambda a.\, \lambda a.\, X$ that binder is shadowed. The last query shows a *dangling*
index: $Q$ lives at top level, outside every binder, yet it is bound to “the nearest
binder”. {{< xref "sec:lkanren-assess" "full" >}} returns to it.

{{< /thm >}}

### Binder-merging and “true = false” {#sec:lkanren-merge}

{{< definition note="Binder-merging, p. 4" cite="MaFriedman2021" label="def:lkanren-merge" >}}

“When two terms are unified, one term's binders are replaced by the other's. Then
α-equivalence is as simple as structural equivalence.” The paper says that it is “used in
all pattern unification algorithms, except for those with de Bruijn numbers”.

{{< /definition >}}

{{< example note="binder-merging at work, p. 4" >}}

$$
  \lambda x.\, \lambda y.\, X\,x\,y \stackrel{?}{=} \lambda a.\, \lambda b.\, a\,b
  \;\longrightarrow\;
  \lambda a.\, \lambda b.\, X\,a\,b \stackrel{?}{=} \lambda a.\, \lambda b.\, a\,b
$$

This is solved by $\{X\mapsto \lambda a.\, \lambda b.\, a\,b\}$. Instantiating gives

$$
\lambda a.\, \lambda b.\, ((\lambda a.\, \lambda b.\, a\,b)\,a\,b),
$$

which β-reduces to $\lambda a.\, \lambda b.\, a\,b$.

{{< /example >}}

Now take a binder name that is reused, i.e. *shadowing* (dashed box, p. 4):

```scheme {.fullwidth}
> (run 1 X
    (== (λ (a) (λ (a) X)) (λ (c) (λ (d) c))))
```

“With either binder-merging or de Bruijn syntax, the unification problem is
effectively reduced to” $\lambda c.\, \lambda d.\, X\stackrel{?}{=}\lambda c.\, \lambda d.\, c$. “Then it appears to be
solvable by $\{X\mapsto c\}$, or equivalently $\{X\mapsto \texttt{d0}\}$, that associates $X$ with the
outer-binder.” Naive reification, which writes each level back as the name of its binder, then gives

```scheme {.fullwidth}
(== (λ (a) (λ (a) a)) (λ (c) (λ (d) c)))
```

“which claims that the λ-encoded false is true!” With Church booleans
$\mathsf{true}=\lambda t.\, \lambda f.\, t$ and $\mathsf{false}=\lambda t.\, \lambda f.\, f$, the left-hand side
$\lambda a.\, \lambda a.\, a$ is α-equivalent to $\mathsf{false}$, because the occurrence $a$ refers to the inner
binder. The right-hand side is $\mathsf{true}$.

The paper argues that binder-merging goes wrong “even without lifting the scope
restrictions”:

$$
  \lambda x.\, \lambda y.\, x\,y \stackrel{?}{=} \lambda a.\, \lambda a.\, a\,a
  \quad\text{is converted to}\quad
  \lambda a.\, \lambda a.\, a\,a \stackrel{?}{=} \lambda a.\, \lambda a.\, a\,a,
$$

“which then ends up with another false positive”. The correct answer is failure:
$\lambda a.\, \lambda a.\, a\,a\equiv_\alpha\lambda a.\, \lambda b.\, b\,b$ applies the *inner* variable to itself.
The paper's claim: “binder-merging does not handle the name shadowing problem. This is
overlooked by all pattern unification algorithms. Algorithms that use what we call binder-merging state
upfront that they don't consider name shadowing”. Nipkow–Prehofer and Qian are cited as examples. The
existing remedies are “a pre-processor that adds gensyms to lambda variables to make each
individual unique or a smart reifier that detects name shadowing” (p. 4). Their downsides are
unreadable gensyms and extra complexity. The related work gives a real case (p. 8): Agda uses de Bruijn
numbers in its core language, so it “must make all variable names unique in a “gensym” manner”,
which “bloats type checking with randomly generated symbols and makes the error messages painful to
read”.

### Static closures {#sec:lkanren-static}

“We propose a simple and efficient alternative, static closures. Static closures are
integrated into the unification process and they decide α-equivalence while correctly handling name
shadowing. We obtain a new algorithm by extending traditional pattern unification with static
closures” (p. 5). No efficiency evidence or complexity bound is given.

{{< definition note="Terms, scopes, static closures, Fig. 1, p. 5" cite="MaFriedman2021" label="def:lkanren-closure" >}}

$$
\begin{array}{rcll}
t & ::= & X & \text{unification variable}\\
  & \mid & t\;t & \text{function application}\\
  & \mid & \lambda a.\, t & \text{named binder}\\
  & \mid & a & \text{name}\\
  & \mid & \lambda\,t & \text{nameless binder (derived)}\\
  & \mid & \ell & \text{level (derived)}\\[2pt]
\phi & ::= & \epsilon \mid a,\phi & \text{scope}\\
\kappa & ::= & \langle \phi;\,t\rangle & \text{static closure}
\end{array}
$$

“The nameless syntax, i.e., nameless-binders and levels are derived during unification”
(p. 5): the user writes only $X$, $t\,t$, $\lambda a.\, t$ and $a$. “A static closure is a pair
of a scope and a unification term. A scope is a list of binders. In essence, a static closure
captures the surrounding binders of a term. E.g., the term λa.λb.X reduces to the static closure
$\langle a,b;\,X\rangle$.”

{{< /definition >}}

Two remarks from our notes. First, the grammar has no constants, although the examples use them
(`'cat`); read “name” as covering free constants too. Second, the grammar conses on
the left ($a,\phi$), but the example writes the scope of $\lambda a.\, \lambda b.\, X$ as $a,b$, outermost
first. We adopt *outermost first*: then the level of a binder is its position in the scope.

{{< definition note="Operations on scopes, p. 5" cite="MaFriedman2021" label="def:lkanren-extdb" >}}

In the paper's words:

- “$\mathrm{ext}(\phi,a)$ adds the name $a$ to the scope $\phi$. If $a$ has been
  previously added to $\phi$, then this older one is shadowed and its corresponding level becomes
  unusable.”
- “$\mathrm{db}(\phi,a)$ is $\mathsf{Just}\;\ell$ where $\ell$ is the de Bruijn level of $a$
  w.r.t. the scope $\phi$, if $a$ is not shadowed in $\phi$; otherwise, the result is
  $\mathsf{Nothing}$.”
- “$\mathrm{db}(\phi,\ell)$ is $\mathsf{Just}\;\ell$, if $\ell$ is available in $\phi$;
  otherwise, the result is $\mathsf{Nothing}$.”

{{< /definition >}}

So $\mathrm{db}$ is overloaded. On a name it converts the name to a level; on a level it checks that
the level is available. The notes make this precise. Write $\phi=a_0,\dots,a_{n-1}$ outermost first:

$$
  \mathrm{ext}(\phi,a)=\phi,a\qquad
  \mathrm{avail}(\phi)=\{\ell<|\phi| \;:\; a_\ell\notin\{a_{\ell+1},\dots,a_{n-1}\}\}
$$

$$
  \mathrm{db}(\phi,a)=\begin{cases}\mathsf{Just}\;\max\{\ell : a_\ell=a\} & a\in\phi\\ \mathsf{Nothing} & a\notin\phi\end{cases}
$$

$$
  \mathrm{db}(\phi,\ell)=\begin{cases}\mathsf{Just}\;\ell & \ell\in\mathrm{avail}(\phi)\\ \mathsf{Nothing}&\text{otherwise}\end{cases}
$$

In words: a level is *available* if its binder's name is not rebound further in. The
name-to-level case needs an interpretation. An *occurrence* of a name always refers to its
innermost binder, which is never shadowed, so the paper's “if $a$ is not shadowed” can only
mean “the innermost $a$”. The other reading would make $\lambda a.\, \lambda a.\, a$ impossible to
convert, which is absurd. This remains an interpretation.

{{< thm kind="tutorial" note="the three examples of §4, step by step" >}}

**Example 1** (p. 5). Both sides are turned into closures:

$$
  \lambda a.\, \lambda b.\, X \stackrel{?}{=} \lambda c.\, \lambda d.\, c
  \;\longrightarrow\; \langle a,b;\,X\rangle \stackrel{?}{=} \langle c,d;\,c\rangle.
$$

“We first apply db on the right-hand side”: $\mathrm{db}((c,d),c)=\mathsf{Just}\;0$, so the problem
is $\langle a,b;\,X\rangle\stackrel{?}{=}\mathsf{Just}\;0$. “Then we try to solve X by applying db on the scope of the
left-hand side and 0”: $\mathrm{db}((a,b),0)=\mathsf{Just}\;0$, because $a$ is not rebound. Then
$\mathsf{Just}\;0\stackrel{?}{=}\mathsf{Just}\;0$. “It works. So, the solution is $\{X\mapsto\texttt{d0}\}$.”

**Example 2** (p. 5–6), the shadowing case:

$$
  \lambda a.\, \lambda a.\, X \stackrel{?}{=} \lambda c.\, \lambda d.\, c
  \;\longrightarrow\; \langle a,a;\,X\rangle \stackrel{?}{=} \langle c,d;\,c\rangle.
$$

As before, the right side gives $\mathsf{Just}\;0$. “This time, db($\langle a, a; 0\rangle$) is
Nothing because the outer binder a is shadowed”. Here the paper puts the $0$ inside the closure
brackets, an abuse of notation for $\mathrm{db}((a,a),0)$. We get $\mathsf{Nothing}\stackrel{?}{=}\mathsf{Just}\;0$,
“and we know the unification fails”. True is not false any more.

**Example 3** (p. 6), two unknowns:

$$
  \lambda a.\, \lambda b.\, X \stackrel{?}{=} \lambda c.\, \lambda d.\, Y
  \;\longrightarrow\; \langle a,b;\,X\rangle \stackrel{?}{=} \langle c,d;\,Y\rangle.
$$

“Here, the grafting itself is not able to describe the solution. Now our solution needs a
context: the set of equations between static closures of unification variables. This problem has the
solution: the grafting being empty and the context being $\{\langle a,b;\,X\rangle\stackrel{?}{=}\langle c,d;\,Y\rangle\}$.”
The paper adds that, in practice, “the accumulated equations between closures of one
unification problem are usually solved and reduced to grafting, during the unification on other
problems”.

{{< /thm >}}

So a solution is a pair $(\theta,C)$: a grafting $\theta$ and a *context* $C$ of postponed
flex-flex equations between closures. This is analogous to the flex-flex pairs that Huet's procedure
leaves unsolved ({{< xref "ch:hounif" "full" >}}).

### A reconstruction of the rules (not in the paper) {#sec:lkanren-recon}

To check that the three examples fit together, we wrote a minimal rule system that
reproduces all of them. It was implemented as a standalone CHICKEN program of about 150 lines, which
does not use `(aux kanren micro)`. We repeat that this is **our reconstruction, not the authors'
algorithm**.

{{< paragraph "Level form." />}} A surface term $t$ under scope $\phi$ is converted to internal syntax
$\llbracket t\rrbracket_\phi$:

$$
  \llbracket X\rrbracket_\phi=\langle \phi;\,X\rangle\qquad
  \llbracket a\rrbracket_\phi=\begin{cases}\ell & \mathrm{db}(\phi,a)=\mathsf{Just}\;\ell\\ a&\text{otherwise (a constant)}\end{cases}
$$

$$
  \llbracket \lambda a.\, t\rrbracket_\phi=\lambda\,\llbracket t\rrbracket_{\mathrm{ext}(\phi,a)}\qquad
  \llbracket t\,u\rrbracket_\phi=\llbracket t\rrbracket_\phi\,\llbracket u\rrbracket_\phi
$$

Both sides of an equation are converted from $\epsilon$, so they are always compared at equal depth.
A binding is $\theta(X)=(\phi_0,t)$, where $t$ is in level form at depth $|\phi_0|$. Levels below
$|\phi_0|$ are *free* (scope) levels; the others are bound inside $t$. To *instantiate*
$\theta(X)$ at an occurrence $\langle \phi;\,X\rangle$:

- a free level $\ell$ must satisfy $\mathrm{db}(\phi,\ell)=\mathsf{Just}\;\ell$, or else the
  occurrence fails;
- a local level $\ell\ge|\phi_0|$ is shifted to $\ell+|\phi|-|\phi_0|$;
- a nested closure is re-rooted at $\phi$.

{{< paragraph "Rules." />}} The judgement is $\theta;C\vdash t\stackrel{?}{=} u\Rightarrow\theta';C'$. Terms are walked
first, i.e. a bound closure is replaced by its instance. Any pair of head constructors not listed
fails.

{{< fullwidth >}}

$$
\dfrac{}{\theta;C\vdash \ell\stackrel{?}{=}\ell \Rightarrow \theta;C}\;\text{Lvl}
\qquad\qquad
\dfrac{c\text{ a constant}}{\theta;C\vdash c\stackrel{?}{=} c \Rightarrow \theta;C}\;\text{Const}
\qquad\qquad
\dfrac{\theta;C\vdash t\stackrel{?}{=} u\Rightarrow\theta';C'}{\theta;C\vdash \lambda t\stackrel{?}{=}\lambda u\Rightarrow\theta';C'}\;\text{Lam}
$$

$$
\dfrac{\theta;C\vdash t_1\stackrel{?}{=} u_1\Rightarrow\theta_1;C_1 \qquad \theta_1;C_1\vdash t_2\stackrel{?}{=} u_2\Rightarrow\theta_2;C_2}
      {\theta;C\vdash t_1\,t_2\stackrel{?}{=} u_1\,u_2\Rightarrow\theta_2;C_2}\;\text{App}
$$

$$
\dfrac{X\notin\mathrm{dom}\,\theta \qquad FL_{<|\phi|}(t)\subseteq\mathrm{avail}(\phi) \qquad X\notin FV(t) \qquad
       \theta[X\mapsto(\phi,t)];\emptyset\vdash C\Rightarrow\theta';C'}
      {\theta;C\vdash\langle \phi;\,X\rangle\stackrel{?}{=} t\Rightarrow\theta';C'}\;\text{Graft}
$$

$$
\dfrac{}{\theta;C\vdash\langle \phi;\,X\rangle\stackrel{?}{=}\langle \phi;\,X\rangle\Rightarrow\theta;C}\;\text{Refl}
\qquad\qquad
\dfrac{X,Y\notin\mathrm{dom}\,\theta \qquad (X,\phi)\neq(Y,\psi)}
      {\theta;C\vdash\langle \phi;\,X\rangle\stackrel{?}{=}\langle \psi;\,Y\rangle\Rightarrow\theta;C\cup\{\langle \phi;\,X\rangle\stackrel{?}{=}\langle \psi;\,Y\rangle\}}\;\text{Postpone}
$$

{{< /fullwidth >}}

In {{< sc "Graft" />}}, $t$ is not an unbound closure. $FV(t)$ is the set of unification variables of
$t$ (the occurs check). $FL_{<|\phi|}(t)$ is the set of levels below $|\phi|$ that occur in $t$: those
that point into the scope $\phi$ rather than to a nameless binder inside $t$. The availability premise
says that a solution may mention only scope binders that are visible, i.e. not shadowed, at the
occurrence of $X$. The premise “$\vdash C$” means that every postponed equation is solved
again, the *wake-up*. Example 2 fails in the availability premise of {{< sc "Graft" />}}:
$FL(0)=\{0\}\not\subseteq\mathrm{avail}(a,a)=\{1\}$.

{{< thm kind="tutorial" note="a wake-up, step by step" >}}

Take Example 3 and then bind $Y$, in two variants. Both start from
$\lambda a.\, \lambda b.\, X\stackrel{?}{=}\lambda c.\, \lambda d.\, Y$ (first variant) or
$\lambda a.\, \lambda a.\, X\stackrel{?}{=}\lambda c.\, \lambda d.\, Y$ (second variant).

1. Conversion gives $\lambda\lambda\langle a,b;\,X\rangle\stackrel{?}{=}\lambda\lambda\langle c,d;\,Y\rangle$. {{< sc "Lam" />}}
   twice, then {{< sc "Postpone" />}}: $\theta=\emptyset$, $C=\{\langle a,b;\,X\rangle\stackrel{?}{=}\langle c,d;\,Y\rangle\}$. This is the
   line `(X ctx: 1)` below.
2. The second equation $\lambda c.\, \lambda d.\, Y\stackrel{?}{=}\lambda c.\, \lambda d.\, c$ converts to
   $\lambda\lambda\langle c,d;\,Y\rangle\stackrel{?}{=}\lambda\lambda\,0$. {{< sc "Graft" />}} checks
   $FL(0)=\{0\}\subseteq\mathrm{avail}(c,d)=\{0,1\}$ and binds $Y\mapsto((c,d),0)$.
3. Wake-up: $C$ is solved again. Walking $\langle c,d;\,Y\rangle$ instantiates $Y$'s solution at
   $(c,d)$, giving $0$. The equation becomes $\langle a,b;\,X\rangle\stackrel{?}{=} 0$, and {{< sc "Graft" />}} checks
   $0\in\mathrm{avail}(a,b)$. It holds, so $X\mapsto((a,b),0)$, printed `d0`.
4. In the second variant the same wake-up yields $\langle a,a;\,X\rangle\stackrel{?}{=} 0$, but
   $\mathrm{avail}(a,a)=\{1\}$, so the whole conjunction fails.

The second variant is “true = false” again, smuggled through the context. A wake-up that only
re-unified, without the availability check, would accept it.

{{< /thm >}}

Running the prototype gives the following results. In `(λ d1)` the level is printed absolute,
at the depth where $X$ was solved.

```text {.fullwidth}
X = cat                               => (cat ctx: 0)
λa.a = λb.b                           => (X ctx: 0)
λa.X = λb.b                           => (d0 ctx: 0)
λa.X = λb.b ∧ λc.X = λd.d             => (d0 ctx: 0)
λa.λa.X = λc.λd.c  (true=false)       => FAIL
λx.λy.(x y) = λa.λa.(a a)             => FAIL
Ex1 λa.λb.X = λc.λd.c                 => (d0 ctx: 0)
Ex2 λa.λa.X = λc.λd.c                 => FAIL
Ex3 λa.λb.X = λc.λd.Y                 => (X ctx: 1)
Ex3 then λc.λd.Y = λc.λd.c            => (d0 ctx: 0)
λa.λa.X = λc.λd.Y then Y = d0         => FAIL
λa.X = λb.λc.c ; λa.λb.X = λ_.λ_.λc.c => ((λ d1) ctx: 0)
λa.X = λb.λc.b                        => ((λ d0) ctx: 0)
λa.X = λb.b ∧ X = cat                 => FAIL
λa.X = λb.b ∧ λa.λa.X = λc.λd.d       => FAIL
λa.λb.X = λa.λb.a ∧ λb.λa.X = λc.λd.c => (d0 ctx: 0)
```

Three lines are worth reading closely. In “λa.λa.X = λc.λd.Y then Y = d0”, the
wake-up must re-run the availability check, or the shadowing bug comes back through the context. In
“λa.X = λb.λc.c ; …”, a binder *inside* a grafted solution must be shifted when the
solution is used at a different depth. The last line shows that the semantics is *positional*:
the binder names above $X$ are irrelevant as long as no level is shadowed.

### The language: Horn clauses, `assume`, `all` {#sec:lkanren-mf21-lang}

§5 of the paper (p. 6–7) recalls the logic from the 2020 paper {{< cite "MaLuFriedman2020" >}}. Its Fig. 2
contrasts Horn clauses with hereditary Harrop formulas. In the figure the shared rows are
$D::=G\supset D\mid D\wedge D\mid\forall x\,D$ and $G::=G\wedge G\mid G\vee G\mid\exists x\,G$, and the
HH-only rows are $D\supset G$ and $\forall x\,G$ for goals. The atoms $A$ and $\top$ are missing from the
figure. With them it is exactly the book's grammar (3.1) [MN p. 91]:

$$
\begin{gathered}
  G ::= \top \mid A \mid G\wedge G \mid G\vee G \mid \exists x\,G \mid D\supset G \mid \forall x\,G\\
  D ::= A \mid G\supset D \mid D\wedge D \mid \forall x\,D .
\end{gathered}
$$

The four code boxes are these (all solid, p. 6–7):

```scheme {.fullwidth}
> (run* (X Y)
    (conde
      [(== X Y) (== X 'cat)]
      [(== X 'cat) (== Y 'dog)]))
'((cat cat) (cat dog))

(define (empty? X)
  (== X '()))

>(run 2 X
   (assume (== 'apple 'orange)
     (== 'apple X)))
'(apple orange)

>(run 1 F
   (all (A)
     (== A (F A))))
'((lambda (_0) _0))
```

The paper prints `conde` with a superscript *e*. The first box is
$\exists X\exists Y((X=Y\wedge X=\texttt{'cat})\vee(X=\texttt{'cat}\wedge Y=\texttt{'dog}))$. The
`define` is the clause $\forall X\,(X=\texttt{'()})\supset(\texttt{empty?}\;X)$. `assume`
“introduces hypotheses in its clause. As an example, we may use the assume operator to
temporarily extend the == relation”. Our reading, inferred because the paper gives no operational
account: the first answer comes from ordinary unification, and the second from the hypothesis used as
a clause whose head matches `(== 'apple X)` with $X=\texttt{orange}$. For `all`,
“we may synthesize a function that yields whatever it takes in”. Also, “the ==
operator recognizes β-equivalence. Indeed, it will be powered by the unification algorithm proposed
in the last section and recognize αβ-equivalence” (p. 7). Note that `(F A)` is a Miller pattern
({{< xref "ch:hounif" "full" >}}): a variable applied to a distinct eigenvariable.

## A critical assessment of static closures {#sec:lkanren-assess}

The paper attacks pattern unification. The fair comparison also includes nominal unification
({{< xref "sec:lkanren-nominal" "full" >}}), which the paper mentions only in related work. This section gives our own
analysis. In the λProlog column, $X$ (and $Y$) are quantified outside the λ, as in the paper's
queries.

{{< table type="fullwidth" label="tab:lkanren-three" >}}

| problem | λProlog (patterns) | αKanren (nominal) | static closures |
|---|---|---|---|
| $\lambda a.\, a\stackrel{?}{=}\lambda b.\, b$ | ✓ | ✓ | ✓ |
| $\lambda a.\, X\stackrel{?}{=}\lambda b.\, b$ | ✗ (scope) | ✓ $X=a$ | ✓ $X=\texttt{d0}$ |
| … $\wedge\ \lambda c.\, X\stackrel{?}{=}\lambda d.\, d$ | ✗ | ✗ ($a\neq c$) | ✓ `d0` |
| $\lambda a.\, \lambda a.\, X\stackrel{?}{=}\lambda c.\, \lambda d.\, c$ | ✗ | ✗ (needs $a\#a$) | ✗ |
| $\lambda x.\, \lambda y.\, x\,y\stackrel{?}{=}\lambda a.\, \lambda a.\, a\,a$ | ✗ | ✗ | ✗ |
| $\lambda a.\, \lambda b.\, X\stackrel{?}{=}\lambda c.\, \lambda d.\, Y$ | ✓ $X=Y$ (neither may depend on $a,b,c,d$) | $X=(a\,c)(b\,d)\cdot Y$ with $a\#Y$, $b\#Y$ | postponed |

The paper's examples under three semantics (our analysis, after {{< cite "MaFriedman2021" >}}).

{{< /table >}}

{{< thm kind="tutorial" note="what λProlog offers the novice instead: make the dependency explicit" >}}

The paper calls the failure of $\lambda a.\, X\stackrel{?}{=}\lambda b.\, b$ counter-intuitive. Miller's 1991 paper
{{< cite keys="Miller1991" note="p. 4–5" >}} explains why it is the intended behaviour, and how to get the novice's
answer anyway. Its program is the usual `append`, and its goal is
$\forall y\,(\mathtt{append}\;(\mathtt{cons}\;a\;(\mathtt{cons}\;b\;\mathtt{nil}))\;y\;X)$.
{{< sc "generic" />}} replaces $y$ by a new constant $k$, and backchaining twice would need
$X=\mathtt{cons}\;a\;(\mathtt{cons}\;b\;k)$. This is rejected, and Miller says why: “Such a failure
here is quite sensible since the value of $X$ should be independent of the choice of the constant used
to instantiate $\forall y$.” If we do want a value that depends on $y$, we must say so, by writing
$(H\;y)$ instead of $X$. Then $(H\;k)$ must equal $\mathtt{cons}\;a\;(\mathtt{cons}\;b\;k)$. Two λ-terms
would do, $\lambda w.\, \mathtt{cons}\;a\;(\mathtt{cons}\;b\;k)$ and
$\lambda w.\, \mathtt{cons}\;a\;(\mathtt{cons}\;b\;w)$, but “since $H$ cannot contain $k$ free, only
the second” is legal. Miller calls this “discharging the constant $k$”.

The same move answers the novice. Write $\lambda a.\, (X\;a)\stackrel{?}{=}\lambda b.\, b$: this is a pattern ($X$ applied
to one bound variable), and its most general unifier is $X\mapsto\lambda x.\, x$. The conjunction with
$\lambda c.\, (X\;c)\stackrel{?}{=}\lambda d.\, d$ is solved by the same $X$, and a top-level $Q=X$ gets the closed term
$\lambda x.\, x$, with nothing dangling. Both λKanren papers show this style of query:
`(== (tie (a b) (app a b)) (tie (x y) (app f x y)))` of 2020 and
`(all (A) (== A (F A)))` of 2021 ({{< xref "sec:lkanren-mf21-lang" "full" >}} and {{< xref "sec:lkanren-mk20" "full" >}}). Static closures
make this dependency *implicit*: $\langle \phi;\,X\rangle$ behaves like $X$ applied to the available
levels of $\phi$ (observation 1 below).

{{< /thm >}}

### Three counter-examples {#sec:lkanren-counter}

The notes isolate three examples that pin down what static closures really are. They are worth
keeping as regression tests for any implementation, whatever it chooses.

{{< thm kind="tutorial" note="Counter-example 1: the conjunction separates static closures from nominal unification" >}}

Problem: $\lambda a.\, X\stackrel{?}{=}\lambda b.\, b\ \wedge\ \lambda c.\, X\stackrel{?}{=}\lambda d.\, d$.

*Nominal*, using the rule $a.t\approx^? b.s\Rightarrow t\approx^?(a\,b)\cdot s,\ a\#^? s$ of
{{< xref "sec:lkanren-nominal" "full" >}}. The first equation gives $X\approx^?(a\,b)\cdot b=a$ with $a\#b$, which
holds, so $X:=a$. The second becomes $c.a\approx^?d.d$, i.e. $a\approx^?(c\,d)\cdot d=c$, which
fails. Nominal unification thus agrees with static closures on the single equation ($X$ is the bound
name) and disagrees on the conjunction.

*Pattern*: both equations fail at once, by the scope restriction.

*Static closures*: $X\mapsto\texttt{d0}$ satisfies both.

So static closures are *neither* pattern unification *nor* nominal unification. $X$ denotes
an open term *relative to the binder depth*. This is grafting on de Bruijn terms *without*
the “pre-cooking” step of Dowek et al. ({{< xref "sec:lkanren-dhkp" "full" >}}).

{{< /thm >}}

{{< thm kind="tutorial" note="Counter-example 2: the same variable at two depths dangles" >}}

Problem: `(== Q X)` together with `(== (λ (a) X) (λ (b) b))`.

Under static closures, $X\mapsto\texttt{d0}$, so the top-level answer is $Q=\texttt{d0}$. That is a
level which is *not available* in the empty scope where $Q$ lives. The answer is meaningful only
relative to the occurrence of $X$ under one binder. The reading becomes incoherent as soon as the same
variable occurs at different depths. Our `(aux kanren micro)` run above shows the same thing with indices. The
prototype chooses to check availability inside unification, so “λa.X = λb.b then top-level
Y = X” fails there. But it skips the check when printing, which is how the paper can print
`'(d0)`. Dowek et al. fix this with $X[\uparrow^n]$; Teyjus and ELPI fix it with levels on
variables. The 2021 paper does not address it. It also gives no rules for application and β, nor for
flex-flex closures beyond postponing them.

{{< /thm >}}

{{< thm kind="tutorial" note="Counter-example 3: “true = false” is a bug of binder-merging, not of pattern unification" >}}

Problem: $\lambda a.\, \lambda a.\, X\stackrel{?}{=}\lambda c.\, \lambda d.\, c$.

*Pattern*: $X$ cannot depend on the bound variables at all, so this fails.

*Nominal*: $a.(a.X)\approx^? c.(d.c)$ gives $a.X\approx^?(a\,c)\cdot(d.c)=d.a$, with
$a\#(d.c)$, which holds. Then $a.X\approx^?d.a$ gives $X\approx^?(a\,d)\cdot a=d$, with
**$a\#a$**, which is false. So it fails.

*Static closures*: fails (Example 2).

All three agree. The “false = true” danger is specific to *binder-merging*
implementations that do not rename apart. The earlier λKanren paper renames apart: its ξ step uses
gensyms ({{< xref "sec:lkanren-mk20" "full" >}}), so it does not have the bug.

{{< /thm >}}

### Further observations

The notes add several observations that a porter must know. The paper does not say them.

1. **The meaning of a unification variable changes.** In λProlog, $X$ in $\lambda a.\, X$
   cannot mention $a$. With static closures, $X$ implicitly depends on the *positions* of its
   enclosing binders. Logically, $\langle \phi;\,X\rangle$ behaves like Miller's raising
   $X\,\ell_{i_1}\cdots\ell_{i_k}$ over the available levels of $\phi$, with one twist: the
   “function” is indexed by absolute position, so occurrences under scopes of different
   lengths share it. The paper's related work quotes Huet's “elementary substitution”:
   “Each unification variable should capture all its visible bound variables” (p. 8).
   Static closures make that idea implicit, minus the shadowed binders.
2. **α-equivalence is no longer a congruence on open terms.** $\lambda a.\, \lambda a.\, X$ and
   $\lambda a.\, \lambda b.\, X$ are α-equivalent in the usual sense, because $X$ is a metavariable with no
   free names. Yet against the same $\lambda c.\, \lambda d.\, c$, Example 2 fails and Example 1 succeeds.
   With grafting, the names of the binders above a metavariable matter. Nominal logic manages exactly
   this with suspended permutations $\pi\cdot X$ and freshness $a\#X$. The paper's “names
   don't matter” holds for the levels, not for the closures.
3. **Levels are stable for scope variables, not for binders inside solutions.** A grafted
   $\lambda.\ell_1$ solved at depth 1 must become $\lambda.\ell_2$ at depth 2. A locally nameless
   representation avoids the shift {{< cite "McBrideMcKinna2004,Chargueraud2012" >}}: levels for scope
   variables, indices for binders inside solutions.
4. **Flex-flex need not be postponed.** With levels, $\langle \phi;\,X\rangle\stackrel{?}{=}\langle \psi;\,Y\rangle$
   at equal depth has a most general solution: $X\mapsto Y$, plus the restriction that $Y$ may use
   only levels in $\mathrm{avail}(\phi)\cap\mathrm{avail}(\psi)$. This is Miller-style pruning,
   phrased as a freshness-like constraint.
5. **The trick must not reach `all`.** For ∀-goals the eigenvariable must respect the
   scope restriction, or `(run 1 X (all (A) (== X A)))` would succeed. That is unsound for ∀.
   The level semantics is meant only for λ-binders inside terms.
6. **β brings undecidability back.** Once `==` “recognizes αβ-equivalence”,
   unification outside the pattern fragment is undecidable ({{< xref "ch:hounif" "full" >}}). One must restrict to
   patterns, delay, or enumerate.

The paper's related work (p. 8) recalls that “nominal unification and pattern unification are
equally expressive”. Cheney reduces pattern unification to nominal unification {{< cite "Cheney2005" >}}, and
Levy and Villaret give the converse reduction {{< cite "LevyVillaret2008" >}}. Pattern unification is linear
(Qian, although the paper notes that Qian's algorithm “has not been implemented”); for nominal
unification “$O(n^2)$ is the state-of-the-art” (p. 8). The notes summarize the correspondence like this:
the static closure $\langle \phi;\,X\rangle$ is close to the nominal suspension $\pi\cdot X$ (both record the
context around an unknown); $\mathrm{db}$ is close to the action of $\pi$ on names; and “level
unavailable in $\phi$” is close to the freshness $\ell\#X$. But static closures are
*positional* where nominal terms are *name-based*, as counter-example 1 shows. The design is
closer to de Bruijn-level “contextual” metavariables than to nominal logic.

{{< thm kind="kanren" note="what static closures would demand of a miniKanren" >}}

The notes list what a static-closure layer on `(aux kanren micro)` would need. This is a requirements list, not a
design (see {{< xref "ch:design" "full" >}}):

- **New term kinds, dispatched early.** λ, level and closure records must be handled
  *before* the generic record branch. Today `μkanren-structure?` matches any record
  instance and unifies it slot by slot, names included. The same applies to every walker: the occurs
  check, `μkanren-state-find/value`, reification, `μkanren-hasvar?`, and so on.
- **Conversion at the boundary.** Converting both sides of `=°` to level form under
  $\epsilon$ leaves a unifier that is “practically first-order” except for closures.
- **A walk that can fail.** Walking $\langle \phi;\,X\rangle$ instantiates $X$ at $\phi$, which can
  fail on an unavailable level. So the walk needs a third outcome besides “value” and
  “unbound”. The first-order hot path should stay untouched.
- **A context store with wake-up.** The postponed equations must be re-checked when their
  variables get bound. The `μkanren-verify-D/touched` idiom, which re-runs only the entries that
  mention a just-bound variable, already does this for disequalities.
- **Disequality.** With postponement, a tentative unification inside `≠°` may succeed
  by only adding a context equation, producing no bindings. An empty prefix in D means
  “already equal”, so this would be wrong. A disequality entry would then have to carry
  its postponed part as well.

{{< /thm >}}

## λKanren 2020: Miller's algorithm in a shallow embedding {#sec:lkanren-mk20}

The earlier paper, *Higher-order Logic Programming with λKanren* {{< cite "MaLuFriedman2020" >}}, is the
“[17]” of the 2021 paper. Its workshop title is “λKanren: Higher-order Logic
Programming with Shallow Embedding”. It adds four operators to μKanren {{< cite "HemannFriedman2013" >}}:
`tie` (a binder), `app` (application), `assume-rel` (an implication goal $D\supset G$) and
`all` (a universal goal $\forall x\,G$). In it, `==` “recognizes αβ-conversions”. The
paper claims “about 40 lines” added to μKanren (p. 7); the repository's `unify.rkt`
has 648 lines.

{{< paragraph "Terms and state." />}} The terms are
$\mathit{Term}::=\mathit{Constant}\mid\mathit{Var}\mid\mathsf{App}(\mathit{rator},\mathit{rand})\mid
\mathsf{Tie}(\mathit{var},\mathit{body})\mid(\mathit{Term}\,.\,\mathit{Term})$. Pairs stay a separate
first-order constructor. The state is the list `(qs es σ name->idx)`. Here `qs` is an
**explicit quantifier prefix** of `(∃ x)` and `(∀ x)` entries, appended at the end
by `fresh` and `all`. `es` holds postponed equations and σ is the substitution.

{{< paragraph "The unifier" />}} is a direct transcription of Miller 1991 §6 {{< cite "Miller1991" >}}: ξ, rigid-rigid,
raising, pruning, flex-flex and flex-rigid ({{< xref "sec:lkanren-miller" "full" >}}). Its ξ step strips the
`Tie`s on both sides and renames both binder lists to the same *fresh* gensyms by
capture-avoiding substitution. It then pushes a `(∀ w)` onto the prefix for each name. So
shadowing is handled by renaming apart, and the 2021 problem does not arise. Non-pattern applications
are **not delayed**; they make the unifier fail.

```scheme {.fullwidth}
(define-syntax tie
  (syntax-rules ()
    [(_ () t) t]
    [(_ (x0 x ...) body)
     (let ([x0 (Var 'x0)])
       (Tie x0 (tie (x ...) body)))]))

(define-syntax app
  (syntax-rules ()
    [(_ rator rand) (App rator rand)]
    [(_ rator rand0 rand ...)
     (app (App rator rand0) rand ...)]))
```

(The paper prints `[(_ () t) body]`; the repository has `t`.) The paper reports
these unification queries (p. 2–3):

```scheme {.fullwidth}
(run 1 q (== (tie (a b) (app a b)) (tie (x y) (app x y))))      ; ⇒ '(_0)
(run 2 f (== (tie (a b) (app a b)) (tie (x y) (app f x y))))    ; ⇒ '((tie (_0) (tie (_1) (app _0 _1))))
(run 1 f (== (tie (a) a) (tie (b) (app f b b))))                ; ⇒ '()   not a pattern
(run 1 q (== (tie (a b) (app a b)) (tie (x y) (app x q))))      ; ⇒ '()   scope restriction
```

The second query is a pattern, so `run 2` still finds one answer, the most general
unifier: “There is only one instantiation” (p. 3). Binders and unification variables are both
reified as `_`$n$ symbols. The third is not a pattern ($f$ is applied to $b$ twice) and fails,
even though it has solutions ($\lambda x.\, \lambda y.\, x$ and $\lambda x.\, \lambda y.\, y$); in the paper's words,
“we cannot decide which b takes control”. The fourth fails by the scope restriction, which the
paper phrases as visibility: “A binding variable x is visible to a unification variable q if the
introduction of x lexically precedes that of q” (p. 3). Here $q$ would have to be the bound $y$, which
is introduced after $q$.

{{< paragraph "Implication and the shallow-embedding problem." />}} The motivating program is a curriculum:

```scheme {.fullwidth}
(defrel (taken name class)
  (conde
    [(== 'Josh name) (== 'B521 class)]
    [(== 'Josh name) (== 'B522 class)]))
(defrel (pl-major name)
  (taken name 'B521)
  (taken name 'B523)
  (taken name 'B522))
> (run 1 q
    (assume-rel [(taken name class) (== 'Josh name) (== q class)]
      (pl-major 'Josh)))
'(B523)
```

The hypothetical clause extends `taken`, and `pl-major`, which was defined
*before*, must see it. In a shallow embedding, relation definitions live in the host language's
lexical scope, so `pl-major` cannot see the new clause. The paper describes a
**dynamic-scope layer**: a map `name->idx` threaded through the query, a global
`idx->def`, and calls that go through both.{{< sidenote >}}Our notes write `(== q class)`; the extracted
text has a quote, `'q`, which could not produce `B523`.{{< /sidenote >}} Concretely, before the query
`name->idx` is `((pl-major . 2) (taken . 1))`; `assume-rel` pushes a new index, so
inside it the map is `((taken . 3) (pl-major . 2) (taken . 1))`, and the newer pair shadows the
older one when `pl-major` calls `taken` (p. 5).

The paper also offers `assume`, “a shorter version of the assume-rel operator” that
“only takes an atomic hypothesis” (p. 5), and uses it on a relation `eq` that is
reflexive, transitive and symmetric. Plain `(run 1 q (eq 'apple 'orange))` does not terminate in
μKanren, because the recursive clauses never run out (p. 5). With hypotheses (p. 5–6):

```scheme {.fullwidth}
(defrel (eq x y)
  (conde
    [(== x y)]
    [(fresh (z) (eq x z) (eq z y))]
    [(eq y x)]))
> (run 5 q (assume (eq 'orange 'apple) (assume (eq 'orange 'dog) (eq 'orange q))))
'(dog apple orange orange dog)
> (run 1 q (assume (eq 'orange q) (eq 'apple 'orange)))
'(apple)
```

In the first query the answers come from the two hypotheses (`dog`, `apple`) and
from reflexivity (`orange`); `run 5` reports repetitions, because the recursive clauses
derive the same facts again along different paths. The second query “runs backward”: “the
hypothesis can be inferred as well” (p. 6). The hypothesis `(eq 'orange q)` mentions the query
variable $q$, and it is *not* renamed when it is used. The goal `(eq 'apple 'orange)` can use the
symmetry clause to become `(eq 'orange 'apple)`, which matches the hypothesis with $q=\texttt{apple}$.
This is the book's semantics for a clause with a free logic variable ({{< xref "ch:hh" "full" >}}): only a clause's own
∀-bound variables are freshened per use.

{{< paragraph "Universal goals." />}} “the all operator effectively creates a constant … we create
an all variable as a free binding variable. Thus, the all variable cannot be unified with anything
but itself” (p. 6). The scope restriction is enforced by the prefix. The examples (p. 6–7):

```scheme {.fullwidth}
> (run 1 q (all (x)
             (assume-rel (taken x 'B521)
               (assume-rel (taken x 'B522)
                 (assume-rel (taken x 'B523)
                   (pl-major x))))))
'(_0)
> (run 1 f (all (x) (== x (app f x))))
'((tie (_0) _0))
(defrel (proved x) (== x 'trivial))
> (run 1 g (all (p) (proved p)))            '()
> (run 1 g (proved g))                      '(trivial)
> (run 1 g (all (p q) (assume ((proved p) (proved q)) (proved q) (proved p))))   '(_0)
> (run 1 goal (all (p q) (assume ((proved p)) (conde [(proved p)] [(proved q)]))))  '(_0)
```

The query `(all (p) (proved p))` shows {{< sc "generic" />}} at work. `proved` holds only of
`trivial`, and a generic $p$ is not `trivial`, so $\forall p.\,\texttt{proved}\;p$ is not
provable, whereas the same goal without `all` succeeds with $g=\texttt{trivial}$. The last two queries
use λKanren “as a theorem prover” (§5, p. 6–7). The first proves the commutativity of
conjunction, $\forall p,q\,(p\wedge q)\supset(q\wedge p)$: {{< sc "generic" />}} makes $p$ and $q$ new
constants, {{< sc "augment" />}} adds `(proved p)` and `(proved q)` as hypotheses, and the two
conjuncts of the body are then proved by backchaining on them. The second proves disjunction introduction,
$\forall p,q\;p\supset(p\vee q)$, by the first `conde` branch. The answers `'(_0)` only say that
the query variable was left unconstrained: the information is in the success.

{{< thm kind="pitfall" note="hypotheses in a host dynamic parameter get lost" >}}

The repository's active code does not use the described state-threaded design. It uses Racket
parameters: `defrel` makes each body a `make-parameter`, and `assume` is a
`parameterize` that extends it. We reproduced this structure in CHICKEN. The body
of `pl-major` is only *constructed* when the goal is applied to a state, which happens
after `parameterize` has returned. So the inner call to `taken` reads the
*original* parameter, and the output was `(orig Josh B523)`. Relation calls nested inside
other relations' delayed bodies therefore lose the hypotheses. The described `name->idx` design
does not have this problem.

{{< /thm >}}

{{< thm kind="kanren" note="hypotheses belong to the state" >}}

`(aux kanren micro)`'s `define-relation` is inverse-η-delayed: it expands to
`(λ (s) (δ ((and° g ...) s)))`. This is exactly the situation of the experiment above. A
hypothetical clause database for {{< sc "augment" />}} must therefore be a *field of the state*,
pushed on entry to $G$ and invisible outside it. It can never be a host parameter. A further remark
from the notes: a hypothetical clause $\forall\bar x(G\supset A)$ can be a host closure whose body runs
`fresh°`. Each use then renames the clause's own variables, while the variables captured from
the enclosing scope stay shared. This is exactly λProlog's semantics for clauses with free logic
variables. How the module does this is shown in {{< xref "sec:module-hh" "full" >}}.

{{< /thm >}}

## Nominal unification and αKanren {#sec:lkanren-nominal}

Nominal unification {{< cite "UrbanPittsGabbay2004" >}} takes a different route to α-equivalence. Bound names
stay names, called *atoms*. Metavariables are holes, and substitution of a term for a
metavariable is *capturing*, i.e. grafting. Capture is controlled by two devices:
*permutations* suspended on variables, and *freshness* constraints. Our presentation of the
rules follows Urban's survey {{< cite "Urban2010" >}}.

{{< definition note="Nominal terms and permutations" label="def:lkanren-nominal" >}}

$$
  t ::= \langle\rangle \mid \langle t_1,t_2\rangle \mid f\,t \mid a \mid a.t \mid \pi\cdot X
$$

where $a.t$ abstracts the atom $a$ in $t$, and $\pi\cdot X$ is a variable with a suspended
permutation. A permutation $\pi$ is a list of swappings $(a\,b)$:

$$
  []\cdot a=a,\qquad ((a_1\,a_2)::\pi)\cdot a=\begin{cases}a_2 & \pi\cdot a=a_1\\ a_1 & \pi\cdot a=a_2\\ \pi\cdot a&\text{otherwise.}\end{cases}
$$

Composition is list append and the inverse is reversal. The *disagreement set* is
$ds(\pi,\pi')=\{a\mid \pi\cdot a\neq\pi'\cdot a\}$. A permutation acts on an abstraction on
*both* the binder and the body, and it suspends on variables:
$\pi\cdot(\pi'\cdot X)=(\pi @ \pi')\cdot X$. Substitution is capturing: $\sigma(a.t)=a.\sigma(t)$ with
no side condition, and $\sigma(\pi\cdot X)=\pi\cdot\sigma(X)$.

{{< /definition >}}

{{< definition note="Freshness and α-equality, Fig. 1" cite="Urban2010" label="def:lkanren-fresh" >}}

With a freshness context $\nabla$, a set of pairs $a\#X$:

$$
\dfrac{}{\nabla\vdash a\#\langle\rangle}
\qquad
\dfrac{\nabla\vdash a\#t_1 \qquad \nabla\vdash a\#t_2}{\nabla\vdash a\#\langle t_1,t_2\rangle}
\qquad
\dfrac{\nabla\vdash a\#t}{\nabla\vdash a\#f\,t}
\qquad
\dfrac{}{\nabla\vdash a\#a.t}
$$

$$
\dfrac{\nabla\vdash a\#t \qquad a\neq b}{\nabla\vdash a\#b.t}
\qquad
\dfrac{a\neq b}{\nabla\vdash a\#b}
\qquad
\dfrac{(\pi^{-1}\cdot a,X)\in\nabla}{\nabla\vdash a\#\pi\cdot X}
$$

$$
\dfrac{\nabla\vdash t_1\approx t_2}{\nabla\vdash a.t_1\approx a.t_2}
\qquad
\dfrac{a\neq b \qquad \nabla\vdash a\# t_2 \qquad \nabla\vdash t_1\approx(a\,b)\cdot t_2}{\nabla\vdash a.t_1\approx b.t_2}
\qquad
\dfrac{\forall c\in ds(\pi,\pi').\ (c,X)\in\nabla}{\nabla\vdash\pi\cdot X\approx\pi'\cdot X}
$$

plus the congruence rules for unit, pairs, function symbols and atoms.

{{< /definition >}}

The intuition: $a\#t$ says that $a$ does not occur *free* in $t$, also after any later
instantiation of the variables of $t$. To compare $a.t_1$ with $b.t_2$, rename $b$ to $a$ in $t_2$ by
a *swapping*, which is always safe because it is a bijection, and require that $a$ was not
already free in $t_2$.

{{< definition note="Nominal unification, p. 9" cite="Urban2010" >}}

{{< fullwidth >}}

$$
  \{\langle t_1,t_2\rangle\approx^?\langle s_1,s_2\rangle,\dots\}\Rightarrow\{t_1\approx^?s_1,\ t_2\approx^?s_2,\dots\}\qquad
  \{a.t\approx^?a.s,\dots\}\Rightarrow\{t\approx^?s,\dots\}
$$

$$
  \{a.t\approx^?b.s,\dots\}\Rightarrow\{t\approx^?(a\,b)\cdot s,\ a\#^?s,\dots\}\qquad
  \{\pi\cdot X\approx^?\pi'\cdot X,\dots\}\Rightarrow\{a\#^?X\mid a\in ds(\pi,\pi')\}\cup\{\dots\}
$$

{{< /fullwidth >}}

and $\pi\cdot X\approx^?t$, with $X$ not in $t$, gives $X:=\pi^{-1}\cdot t$. A solution is a pair
$(\nabla,\sigma)$ with $\nabla\vdash\sigma(t_1)\approx\sigma(t_2)$. For example, $a.X\approx^?b.X$ has
the solution $(\{a\#X,\,b\#X\},[\,])$.

{{< /definition >}}

Most general solutions exist, and **no fresh names are ever generated**: every atom of a solution
occurs in the problem. Naive rules are exponential; quadratic algorithms exist.

### αKanren

αKanren {{< cite "ByrdFriedman2007,Byrd2009" >}} embeds nominal unification in miniKanren. `fresh`
introduces *noms*: “a nom behaves more like a constant than a variable, since it only
unifies with itself or with an unassociated variable”. The constructor `(tie a t)`, typeset
$\bowtie$, binds the nom $a$ in $t$; it delimits scope and does not create noms. `(# a t)`,
entered `hash`, asserts that $a$ does not occur free in $t$. Ordinary logic variables are
introduced by `exist`. The thesis examples (ch. 9; `◃▹` is the thesis glyph for tie):

```scheme {.fullwidth}
(run* (q) (fresh (a b) (≡ (◃▹ a a) (◃▹ b b))))      ⇒ (_.0)
(run* (q) (fresh (a b) (≡ (◃▹ a q) (◃▹ b b))))      ⇒ (a.0)
(run* (q) (fresh (a b) (# a (◃▹ b a))))             ⇒ ()
(run* (q) (fresh (a) (# a (◃▹ a a))))               ⇒ (_.0)
(run* (q) (fresh (a b) (exist (x y) (≡ (◃▹ a (◃▹ a x)) (◃▹ a (◃▹ b y))) (≡ `(,x ,y) q))))
  ⇒ ((((susp ((a.0 a.1)) _.0) _.0) : ((a.0 . _.0))))
```

The second line is counter-example 1's single equation: $q$ becomes the bound nom. The last
line shows a suspension in an answer, with a freshness constraint printed after the colon. The
capture-avoiding substitution relation shows the programming style:

```scheme {.fullwidth}
(define substo
  (λ (e new a out)
    (matche (e out)
      (((var ,a) ,new))
      (((var ,y) (var ,y)) (# a y))
      (((app ,rator ,rand) (app ,rator-res ,rand-res))
       (substo rator new a rator-res)
       (substo rand new a rand-res))
      (((lam ,(◃▹ @c body)) (lam ,(◃▹ c body-res)))
       (# c a)
       (# c new)
       (substo body new a body-res)))))
(run* (q) (fresh (a b) (substo `(lam ,(◃▹ a `(app (var ,a) (var ,b)))) `(var ,b) a q)))
  ⇒ ((lam (tie a.0 (app (var a.0) (var a.1)))))     ; [b/a]λa.ab = λc.cb
```

(`@c` in a `matche` pattern introduces $c$ as a nom.) The unifier works in two
phases. First the σ-rules turn equations into a substitution plus pending freshness constraints. Then
the ∇-rules reduce freshness constraints until each is $a\#x$ with $x$ an unbound variable. Variables
are suspensions with an empty permutation. A triangular-substitution version, due to Joe Near, is
reported “as much as ten times faster”. The thesis states a limitation (p. 178): “neither
currently supports disequality constraints”. αKanren also powers αleanTAP {{< cite "NearByrdFriedman2008" >}},
where ∀-bound variables of the object logic are noms. There, “Universally quantified formulas
are used as templates, rather than instantiated directly”.

{{< thm kind="kanren" note="what nominal unification asks of a miniKanren" >}}

It needs three new term kinds (nom, `tie`, suspension $\pi\cdot X$) and a freshness store ∇ of
$a\#X$ pairs, re-reduced after each unification. That re-reduction works like `(aux kanren micro)`'s
post-`=°` verification of D, A and T. Note that `absent°` is *not* freshness: freshness is
about *free* occurrences, so `(# a (◃▹ a a))` succeeds, whereas absento forbids any
occurrence. Nominal unification has no function variables and no β, so it is a different logic from
λProlog's. Noms are distinct constants, not eigenvariables, and ∀-goals still need their own
mechanism (see {{< xref "ch:design" "full" >}}).

{{< /thm >}}

## Eigenvariables, negation and ∀ inside miniKanren {#sec:lkanren-eigen}

### The scope-extrusion problem

{{< sc "generic" />}} proves $\forall x.G$ by proving $G[c/x]$ for a *new* constant $c$. If the
constant is only a gensym, nothing stops an older logic variable from being bound to it later. That
“proves” $\exists X\forall y.\,X=y$, which must fail. Contrast $\forall y\exists X.\,X=y$,
which must succeed. The fixes in the literature are exactly four:
(i) an explicit prefix {{< cite "Miller1991,MaLuFriedman2020" >}}; (ii) universe indices or levels {{< cite "NadathurJayaramanKwon1995,DunchevEtAl2015" >}}; (iii) an absento-like eigen constraint over the variables in scope {{< cite "HemannByrdFriedman2013" >}}; (iv) an end-of-scope check.
The notes call (iv) the weakest. It is sound only if nothing created inside the scope survives it in a
form that can be bound later, and its failures are detected late.

### `eigen` in miniKanren with symbolic constraints

Hemann, Byrd and Friedman added `eigen` to miniKanren-with-symbolic-constraints in 2013
{{< cite "HemannByrdFriedman2013" >}}. The header comment of `mk.scm` reads: “E = (e* . x*)*,
where e* is a list of eigens and x* is a list of variables. Each e in e* is checked for any of its
eigens be in any of its x*. Then it fails.” The state carries B, the list of all variables created so
far. `eigen` creates fresh eigen objects and installs an eigen-absento constraint $(e^*\,.\,B)$:
*none of the variables that existed before the eigen may ever walk to a term containing it*.

```scheme {.fullwidth}
(define-syntax eigen
  (syntax-rules ()
    ((_ (x ...) g0 g ...)
     (lambdag@ (c : B E S)
       (let ((x (eigen-var)) ...)
         ((fresh () (eigen-absento `(,x ...) B) g0 g ...) c))))))

(define eigen-absento
  (lambda (e* x*)
    (lambdag@ (c : B E S D Y N T)
      (cond
        ((eigen-occurs-check e* x* S) (mzero))
        (else (unit `(,B ((,e* . ,x*) . ,E) ,S ,D ,Y ,N ,T)))))))
```

This is the universe-index check implemented with explicit sets instead of numbers. Its
cost is $O(|B|\cdot|\text{term}|)$ per check. The README warns: “Beware: this implementation
does *not* support use of `eigen` with constraints other than `==`.”

{{< thm kind="kanren" note="the eigen-absento idea, by hand, on today's engine" >}}

`(aux kanren micro)` already has `absent°`, which takes any datum as its tag, including a record. So the
Hemann–Byrd–Friedman check can be written by hand. Here there is one outer variable $Q$, and the
eigen is a fresh record that $Q$ may never contain. This illustrates the idea; it is not an API
proposal.

```scheme {.fullwidth}
(import scheme (chicken base) (chicken pretty-print)
        (aux base) (aux stream) (aux kanren micro))

(define-syntax-rule (show label expr)
  (begin (display ";; ") (display label) (newline)
         (pretty-print expr)))

;; A generic constant as a fresh, unique record: no scope check at all.
(define-record eigen id)
(show "naive: exists Q forall x. Q = x"
  (°->list #f (fresh° (q) (=° q (make-eigen 1)))))

;; The eigen-absento idea, by hand with absent°: the constant
;; may never occur in a variable that existed before it.
(show "with absent°: exists Q forall x. Q = x"
  (°->list #f
    (fresh° (q)
      (let ((c (make-eigen 1)))
        (and° (absent° c q) (=° q c))))))
(show "with absent°: forall x exists Y. Y = x, then Q = ok"
  (°->list #f
    (fresh° (q)
      (let ((c (make-eigen 1)))
        (and° (absent° c q) (fresh° (y) (=° y c)) (=° q 'ok))))))
(show "with absent°: escape through an alias is caught"
  (°->list #f
    (fresh° (q)
      (let ((c (make-eigen 1)))
        (and° (absent° c q)
              (fresh° (y) (=° q (list y)) (=° y c)))))))
```

```text {.fullwidth}
;; naive: exists Q forall x. Q = x
((λ () (make-record-instance 'eigen 1)))
;; with absent°: exists Q forall x. Q = x
()
;; with absent°: forall x exists Y. Y = x, then Q = ok
((λ () 'ok))
;; with absent°: escape through an alias is caught
()
```

Three cautions come from the notes on `(aux kanren micro)`. First, `μkanren-state-find/value` rebuilds records,
so eigens must be compared by an identifier (with `equal?`), never by `eq?`; and two eigens
must never share an identifier. Second, `(aux kanren micro)` binds the *older* variable to the *newer*
one in a variable-variable equation. So “rank = creation index” is not a scope discipline by
itself, and creation time is not scope depth. Third, the check is first-order only: there is no
higher-order unification here.

{{< /thm >}}

### Moiseenko 2019: constructive negation

Moiseenko {{< cite "Moiseenko2019" >}} builds the answers to $\neg g$ by collecting *all* answers of $g$
and negating them. To make this closed under negation, states become formulas (eq. (1), p. 6):

$$
  \exists\bar x.\Big(\bigwedge_i v_i=t_i\ \wedge\ \bigwedge_j\forall\bar y_j.\bigvee_k w_{jk}\neq u_{jk}\Big).
$$

This needs a solver for *universally quantified disequalities*:

{{< lemma note="Lemma 3, p. 9" cite="Moiseenko2019" >}}

$t\neq u$ is satisfiable iff $\mathrm{mgu}(t,u)\neq\top$.

{{< /lemma >}}

This is exactly what `(aux kanren micro)`'s `≠°` implements.

{{< lemma note="Def. 11, Lemma 4, p. 10" cite="Moiseenko2019" >}}

Let $\theta=\mathrm{mgu}(t,u)$, oriented so that $\bar x\not\subseteq\mathrm{codom}\,\theta$. Then
$\forall\bar x.\,t\neq u$ is satisfiable iff $\theta=\bot$ or $\mathrm{dom}(\theta)\not\subseteq\bar x$,
and unsatisfiable iff $\mathrm{dom}(\theta)\subseteq\bar x$.

{{< /lemma >}}

The orientation is a normalization: if the mgu maps an outer variable $v$ to some $x\in\bar x$,
flip that binding to $x\mapsto v$. In words: $\forall\bar x.\,t\neq u$ is unsatisfiable exactly when $t$
and $u$ can be made equal by choosing values for the universal variables alone. Example: for
$\forall x.\,x\neq\alpha$, the mgu is $\{x\mapsto\alpha\}$, its domain is $\{x\}\subseteq\bar x$, so the
constraint is unsatisfiable. For $\forall x.\,\alpha\neq(1,x)$ the mgu $\{\alpha\mapsto(1,x)\}$ binds the
outer $\alpha$, so it is satisfiable (by any $\alpha$ that is not a pair with first component $1$).

{{< lemma note="Def. 12, Lemma 5, p. 10–11" cite="Moiseenko2019" >}}

For $\forall\bar x\exists\bar y.\,t\equiv u$, let $\theta$ be idempotent and $\hat\theta$ its restriction
to the non-$\bar y$ variables. The formula is satisfiable iff $\mathrm{dom}(\hat\theta)\cap\bar x=\emptyset$
and no $p\in\mathrm{codom}(\hat\theta)$ has $\mathrm{Vars}(p)\cap\bar x\neq\emptyset$.

{{< /lemma >}}

The notes observe that Lemma 5 is exactly the eigenvariable condition. Universal variables
may not be bound, and they may not appear in the bindings of outer variables. With negation one gets
$\mathit{ifte}\;c\;t\;e=(c\wedge t)\vee(\neg c\wedge e)$, $g_1\Rightarrow g_2=\neg g_1\vee(g_1\wedge g_2)$
and $\mathit{forall}\;g=\neg\,\mathit{fresh}\,(x)\,(\neg\,g\,x)$. The price: *stratification* is
required, negating a goal with infinitely many answers diverges, and infinitely many constructors of
each arity are assumed. A remark on p. 4: “there is no sound implementation of eigen variables
with the support of disequality constraints. We observed that our implementation of universal
quantifications through double negation works nicely with disequalities”.

{{< thm kind="pitfall" note="eigen-constants and disequality" >}}

λProlog's generic ∀ is sound because λProlog has no negation. Add `≠°` and consider
$\forall x.\,x\neq\alpha$, with $\alpha$ an outer variable. It must *fail*: take $x:=\alpha$.
Moiseenko's Lemma 4 agrees, since the mgu $\{x\mapsto\alpha\}$ has domain $\subseteq\{x\}$. A naive
eigen-constant $c$ makes $c\neq\alpha$ hold forever, because $\alpha$ can never be bound to $c$, and
the query wrongly succeeds. The same issue arises for type constraints: $c$ stands for an arbitrary
term, so `symbol°` of $c$ should not be provable unless assumed. It also arises for
`absent°`.

{{< /thm >}}

### Jin, Rosenblatt, Might and Zhang 2021: ∀ and ⇒ by relative complement

Jin et al. {{< cite "JinEtAl2021" >}} build on the *first-order miniKanren representation*
{{< cite "RosenblattEtAl2019" >}}, where goals are data that can be inspected. `(forall (v) domain goal)`
works in four steps: it checks the domain's satisfiability; it extracts candidates by running
`(exists (v) (conj domain body))` and splitting the states into disjunction-free ones; it
computes a *relative complement*, recursing on `(forall (v) (conj relcomp domain) body)`;
and it applies a domain relative negation. This is an *extensional* ∀ over the universe of
literal values: the classical “for every value” reading, not λProlog's generic one.
`(implies A B)` combines *semantic* solving, which rewrites to $\neg A\vee B$ when $A$ is
negatable, with *syntactic* solving. In the latter, an assumptions list is threaded through, a
user-relation call can be solved by an assumed call, and relations are unfolded under a
*closed-world* reading. The paper's opening examples (p. 1):

```scheme {.fullwidth}
> (run 1 (a) (forall (v) () (== v a)))                                   '()
> (run 1 () (forall (a) () (exists (v) () (== v a))))                    '(())
> (run 1 (a b) (forall (v) () (disj* (== v a) (=/= v b))))              '((_.0 _.0))
> (run 1 (b) (forall (a) () (disj* (not-symbolo a) (=/= a b))))         '((#f))
> (run 1 (f) (implies (evalo f 1) (exists (a) (evalo f a))))            '((_.0))
```

The third query is the instructive one. $\forall v.\,(v=a\vee v\neq b)$ holds when $a=b$.
That is a classical case split on $v$, which λProlog's generic ∀ cannot do; λProlog has no $\neq$ at
all. The authors list the limitations themselves (§7): the system is slow, produces duplicates, is
incomplete, and soundness is unproven. Their related work notes that λKanren 2020 supports only
relation calls and equalities in antecedents, with “no unfolding … consistent with an
open-world interpretation”.

{{< thm kind="pitfall" note="three different ∀" >}}

λProlog's ∀ is {{< sc "generic" />}}: intuitionistic, proved by a new constant, with no case analysis
({{< xref "ch:hh" "full" >}}). Jin et al.'s ∀ is extensional: “for every value in the universe”, by relative
complements. Moiseenko's ∀ is $\neg\exists\neg$: classical, stratified, and it needs finitely many
answers. A query that succeeds in one may fail or diverge in another. For instance, Jin et al.'s §6.6
shows that `(forall (expr) () (disj (neg (halto expr)) (halto expr)))` does not terminate. Only the
first ∀ is the book's.

{{< /thm >}}

## How λProlog systems do it {#sec:lkanren-impl}

### Miller 1991: $L_\lambda$ by transitions over a mixed prefix {#sec:lkanren-miller}

{{< xref "ch:hounif" "full" >}} presents pattern unification as the book does. Here we recall only the shape of
Miller's original formulation {{< cite "Miller1991" >}}, because both λKanren 2020 and Nipkow transcribe it.
The book's statement of the restriction is: “a program clause or goal formula $B$ is in
$L_\lambda$ if all quantification in $B$ is over nonpredicate types and every subterm of $B$ of the form
$(x\;t_1\dots t_n)$ in which $x$ is an essentially existentially quantified variable is such that
$t_1,\dots,t_n$ are distinct variables that are universally quantified within the scope of the
quantifier binding $x$” [MN p. 220]. Then only β$_0$ is needed: $(\lambda y.\, s)\,x=s[x/y]$ when $x$ is a
variable not free in $\lambda y.\, s$.

Miller's interpreter turns {{< sc "generic" />}} into a *meta-level* universal quantifier, and
{{< sc "backchain" />}} turns the clause's ∀s into ∃s placed at the point of use. This is why mixed
prefixes $\forall\exists\forall\dots$ arise dynamically. The unification transitions are ξ (descend
under binders, renaming apart), rigid-rigid, *raising*, *pruning*, flex-flex and flex-rigid.
The algorithm terminates (Theorem 7.1), and when it succeeds it yields a most general unifier
(Proposition 7.3). One of Miller's worked examples (p. 14–15):

{{< fullwidth >}}

$$
  Q\exists u\exists v\forall y\,[f(\lambda x.\, f(u\,x\,y))=f(\lambda w.\, v\,y)]
  \xrightarrow{\text{rigid}}\lambda x.\, f(u\,x\,y)=\lambda w.\, v\,y
  \xrightarrow{\xi}\forall y\forall x\,[f(u\,x\,y)=v\,y]
$$

$$
  \xrightarrow{\text{pruning}}[u\mapsto\lambda x.\, \lambda y.\, u'\,y]
  \xrightarrow{\text{flex-rigid}}[v\mapsto\lambda y.\, f(u'\,y)].
$$

{{< /fullwidth >}}

Read the last two steps with the prefix in mind, which is now $Q\exists u\exists v\forall y\forall x$. The
equation is flex-rigid: $v\,y$ against $f(u\,x\,y)$. The universal $x$ is quantified after $v$ and is not
among $v$'s arguments, so $v$'s solution may not mention it. Every occurrence of $x$ sits under the
flexible head $u$, so the problem is not hopeless: *pruning* removes $u$'s dependency on its first
argument, $u\mapsto\lambda x.\, \lambda y.\, u'\,y$. After that the rigid side is $f(u'\,y)$, and flex-rigid
abstracts $v$'s argument: $v\mapsto\lambda y.\, f(u'\,y)$. Had $x$ occurred *outside* any flexible
head, pruning would fail and so would the equation.

In the untyped version (§9.3), rigid-rigid with different arities fails, and η-expansion is used only
on terms that must have functional type. This matters for an untyped Scheme term language. Miller also
shows how to stay inside $L_\lambda$ by replacing meta-level β with *copy clauses* and hypothetical
reasoning, as in the book's Figure 7.10 [MN p. 200]:

```prolog {.fullwidth}
subst M T S :- pi x\ copy x T => copy (M x) S.
```

The same trick encodes a *non-pattern* problem inside $L_\lambda$ {{< cite keys="Miller1991" note="§10.3, p. 30–31" >}}.
With copy clauses `copyterm a a`, `copyterm (f X) (f U) :- copyterm X U.` and so on for the
signature, define

```prolog {.fullwidth}
substterm M T N :- pi c\(copyterm c T => copyterm (M c) N).
```

The unifiers of $F\,a\stackrel{?}{=} g\,a\,a$, which is not a pattern because $a$ is a constant, are exactly
the $F$ that make `substterm F a (g a a)` provable. Miller lists the four answers an $L_\lambda$
interpreter should return: `w\(g w w)`, `w\(g w a)`, `w\(g a w)`, `w\(g a a)`. The choice
“is this $a$ the argument or the constant?” is made by backchaining, either on the hypothesis
`copyterm c a` or on the clause `copyterm a a`. Huet's branching has become ordinary proof
search, which a miniKanren would interleave.

The book's position on programs outside $L_\lambda$ is pragmatic. A common resolution is
“to not impose the $L_\lambda$ restriction on program clauses statically but rather to expect the
condition to be satisfied by the unification problems that are encountered dynamically”. One
“might defer further consideration of this equation until such time that substitutions
resulting from solving other parts of the problem have altered its status” [MN p. 225–226].

### Nipkow 1993: functional pattern unification on de Bruijn terms

Nipkow {{< cite "Nipkow1993" >}} restricts attention to $\forall\exists\forall$ problems, where raising is never
needed. Existential variables are global (`V F`), outer universals are constants (`C c`),
and inner universals are loose de Bruijn indices (`B i`). The substitution is triangular. From
the author's ML code, the algorithm is:

1. head-normalize both sides through the substitution, with β$_0$ done by renaming indices;
2. $\lambda s=\lambda t\Rightarrow s=t$; η on demand, $\lambda s=t\Rightarrow s=(\uparrow t)\,0$;
3. rigid-rigid: equal heads give pairwise unification, different heads fail;
4. flex-rigid $F\,\bar y=t$: occurs check, then *invert* $t$ with respect to $\bar y$ and
   prune the flexible subterms that mention indices outside $\bar y$;
5. flex-flex, same head: $F\,\bar y=F\,\bar z\Rightarrow F:=\lambda^{|\bar y|}.H\,(\text{positions where }y_i=z_i)$;
6. flex-flex, different heads: if $\bar\imath\subseteq\bar\jmath$ then $G:=\lambda\bar\jmath.F\,\bar\imath$,
   symmetrically in the other case, and otherwise both are bound to a fresh $H$ applied to
   $\bar\imath\cap\bar\jmath$.

### Dowek, Hardin, Kirchner, Pfenning 1996: explicit substitutions {#sec:lkanren-dhkp}

DHKP {{< cite "DowekHardinKirchnerPfenning1996" >}} work in the λσ-calculus, where substitution $a[s]$ is
syntax. Meta-variables are *grafted*, i.e. replaced first-order. To recover the logical,
capture-avoiding reading, terms are **pre-cooked**:
$F(\lambda a,n)=\lambda F(a,n+1)$, $F(a\,b,n)=F(a,n)\,F(b,n)$, $F(k,n)=1[\uparrow^{k-1}]$,
$F(X,n)=X[\uparrow^n]$. A metavariable under $n$ binders is explicitly *shifted past them*. This
is precisely the step that makes grafting agree with substitution, and that static closures omit
(counter-example 1). In a λσ-pattern, every $X[s]\,b_1\dots b_q$ has $s=a_1\dots a_p\cdot\uparrow^n$
with the $a$'s and $b$'s distinct indices. Pattern substitutions are injective and have a right
inverse, so $X[s]=b$ is solved by $X:=b[s^{-1}]$ when every index of $b$ occurs in $s$ (Prop. 8,
inversion). Unification of λσ-patterns is decidable and unitary (Theorem 17), and “our
presentation does not need mixed prefixes”: raising is just a rule. Outside the fragment, §5.4 says
that equations “should be postponed as constraints in the hope that they will be instantiated
further”, which “avoids all branching during constraint simplification”. Empirically,
“almost all dynamically arising equations fall within the pattern fragment” (p. 2).

### Universe indices: Nadathur, Jayaraman and Kwon 1995

The idea behind every efficient implementation of {{< sc "generic" />}} is numeric
{{< cite "NadathurJayaramanKwon1995" >}}: “Each time a universal quantifier is encountered, a new
constant must be introduced, giving rise to the next universe in the hierarchy. This requirement can be
accounted for by increasing the “universe index” by 1 and introducing a new constant tagged with this
index. … When an existential quantifier is encountered, it is instantiated by a logic variable.
This variable may be tagged with the current value of the universe index, the intended interpretation
of the tag being that a term may be substituted for the variable only if all the constants appearing in
the term have a smaller or identical tag” (p. 15–16).

{{< definition note="Binding with universe indices, p. 16" cite="NadathurJayaramanKwon1995" label="def:lkanren-ui" >}}

To bind a variable $X$ with tag $i$ to $t$:
(1) perform the usual occurs check; (2) check that $t$ contains no constant with tag $>i$; (3) *before binding*, change to $i$ the tags of the variables of $t$ whose tag is $>i$.

{{< /definition >}}

Step (3) is *lowering*. It is “required in order to prevent a later instantiation of
these variables from violating the restrictions on instantiations for X”.

{{< thm kind="tutorial" note="why lowering is needed" >}}

Program: $\forall z(q(z)\supset p(d(z)))$. Goal: $\exists x\forall y(q(y)\supset p(x))$.

1. $\exists x$ creates $X$ with tag 1. $\forall y$ raises the index to 2 and creates $c$ with
   tag 2. {{< sc "augment" />}} adds $q(c)$. The goal is now $p(X^1)$.
2. {{< sc "backchain" />}} on the clause gives a new variable $Z$ tagged with the current index, 2.
   Unifying $p(X^1)=p(d(Z^2))$ binds $X:=d(Z)$, and **lowers** $Z$ to tag 1.
3. The subgoal $q(Z^1)$ meets the hypothesis $q(c^2)$. Binding $Z^1:=c^2$ violates step (2), so
   it fails.

Without lowering, $Z^2:=c$ would be accepted and $X$ would become $d(c)$. That smuggles the
eigen-constant into a variable quantified outside its scope. The failure is correct: the goal would
need $x=d(y)$, but $x$ is quantified before $y$.

{{< /thm >}}

The abstract interpreter works on tuples $\langle G,P,I\rangle$. A ∃-goal tags its new variable with
$I$; a ∀-goal goes to $\langle[c/x]G,P,I{+}1\rangle$; and backchaining instantiates the clause's
variables with tag $I$. The interpreter is sound and complete with respect to intuitionistic
provability, and goal selection order is irrelevant (Prop. 4.1). In the WAM, a *UI register* is
incremented on entering a universal goal and decremented on its completion, and choice points save
it.

### Teyjus: suspensions and on-the-fly raising

Teyjus represents term-bound variables by de Bruijn indices and logic variables by mutable cells
{{< cite "Nadathur2005" >}}. β-reduction is made lazy with the *suspension notation*
$[[t,ol,nl,e]]$: “a term $t$ that used to occur inside $ol$ abstractions but now appears within
$nl$ of them”, with an environment $e$. Some of the rules:

$$
\begin{gathered}
  (\beta_s)\ (\lambda t_1)\,t_2\to[[t_1,1,0,(t_2,0)::nil]]\qquad
  (r_9)\ [[t,0,0,nil]]\to t\\
  (r_7)\ [[\lambda t,ol,nl,e]]\to\lambda[[t,ol{+}1,nl{+}1,@nl::e]]
\end{gathered}
$$

Terms also carry a closed/open annotation bit; empirically, substitution walks were reduced to
“a third to an eighth”.

Nadathur and Linnell {{< cite "NadathurLinnell2005" >}} eliminate the explicit prefix. Each variable gets a
tag $l(y)$, the number of ∃-followed-by-∀ alternations up to its quantifier, and “a universal
variable $u$ is quantified within the scope of the quantifier for an existential variable $x$ just in
case $l(x)<l(u)$”. Raising is restricted to the universals that actually appear as arguments. A single
traversal of the rigid side (`mksubst`/`bnd`) computes the binding, i.e. the inversion,
and does pruning and raising on the fly. A non-pattern subterm met during the traversal can be replaced
by a fresh $h(\bar y)$ with the equation $h(\bar y)=t$ **deferred**. The book describes the same
idea of “attaching numerical indices to the quantified variables” [MN p. 225]. It also notes that
Teyjus 2 implements only $L_\lambda$ unification [MN p. 228].

{{< example note="no mgu outside the fragment, p. 5" cite="NadathurLinnell2005" >}}

The problem $\forall u_1\forall u_2\exists x\,(x(u_2)=u_1(u_2))$ is not a pattern: $u_2$ is quantified
*outside* the scope of $x$, so it is a constant for $x$. It has “two incomparable solutions”,
$x\mapsto\lambda w.\, u_1(w)$ and $x\mapsto\lambda w.\, u_1(u_2)$ (written $\lambda(1,u_1(1))$ and
$\lambda(1,u_1(u_2))$ in the paper's de Bruijn notation), and no most general one. Move the quantifier,
$\forall u_1\exists x\forall u_2\,(x(u_2)=u_1(u_2))$, and it becomes a pattern with the single solution
$x\mapsto\lambda w.\, u_1(w)$. A unifier that must return one mgu can only defer the first problem. An
enumerating one would return both answers, as Miller's `substterm` does for
$F\,a\stackrel{?}{=} g\,a\,a$ ({{< xref "sec:lkanren-miller" "full" >}}).

{{< /example >}}

### ELPI: de Bruijn levels and a reduction-free fragment

ELPI {{< cite "DunchevEtAl2015" >}} starts from an observation about the two roles of β:

```prolog {.fullwidth}
of (lam F) (arr A B) :- pi x\ of x A => of (F x) B.
cbn (app (lam F) N) M :- cbn (F N) M.
```

In `of`, β only replaces a bound name with a fresh constant. In `cbn`, β is genuine
object-level substitution. The design has three parts.

{{< paragraph "Levels for the prefix." />}} “When a clause's head is unified with the goal in a context
of length $n$, the universally quantified variables of the clause are instantiated to unification
variables $X^n$ where the level $n$ records that $X$ has only visibility of the initial prefix of length
$n$ of the context. If later a fresh constant is added by the pi rule, the constant occupies position
$n+1$ … and it will not be allowed to occur in instances of the variable $X^n$” (p. 4). Level
lowering is done by pruning: the higher-level variable is bound to a fresh lower-level one.

{{< paragraph "De Bruijn levels, not indices." />}} The example is $\lambda x.\, (\lambda y.\, \lambda z.\, f\,x\,y\,z)\,x$:

{{< fullwidth >}}

$$
\begin{aligned}
  \text{indices:}\quad& \lambda x.(\lambda y.\lambda z.f\,x_2\,y_1\,z_0)\,x_0\to_\beta\lambda x.\lambda z.f\,x_1\,x_1\,z_0
    && (x \text{ is renumbered}),\\
  \text{levels:}\quad& \lambda x.(\lambda y.\lambda z.f\,x_0\,y_1\,z_2)\,x_0\to_\beta\lambda x.\lambda z.f\,x_0\,x_0\,z_1
    && (x \text{ keeps its number}).
\end{aligned}
$$

{{< /fullwidth >}}

Three properties follow. A variable bound in Γ keeps its name in any extension
of Γ (DBL1) and in a β-reduct (DBL2), and pushing a binder into the context needs no lifting (DBL3).
“variables already pushed in the context are treated exactly as constants, and … the two
notions of level — De Bruijn's and the position in the context — coincide”. Terms are
$t::=x_i\mid X^j\mid\lambda x_i.t\mid t\,t$, with global constants as negative $i$; $X^j$ sees the names
below $j$.

{{< definition note="Reduction-free fragment Lλβ, Def. 1" cite="DunchevEtAl2015" >}}

Every occurrence of a unification variable $X^j$ is applied to $x_j\dots x_{j+k-1}$, for $k\ge0$: exactly
the next $k$ context names, in order.

{{< /definition >}}

This fragment is contained in $L_\lambda$ (Property 1). Head reductions of
$(X^j\,x_j\dots x_{j+k-1})\sigma$ take constant time (Property 2), and so does solving
$X^j\,x_j\dots x_{j+k-1}\equiv t$ when no occurs check is needed and the maximum level of $t$ is cached
(Property 3). But $L^\beta_\lambda$ is **not stable under resolution** (p. 7), so the fast path
must fall back to general pattern unification. ELPI reports large speed-ups: typeof in 0.27 s versus
5.64 s for Teyjus, reduce-cbv in 0.15 s versus 11.11 s.

{{< paragraph "Outside the fragment," />}} ELPI's default is an **error**: “Unification problem
outside the pattern fragment. … Pass -delay-problems-outside-pattern-fragment … in order to
delay (deprecated, for Teyjus compatibility)”. Delay is offered instead through *syntactic
constraints*. `declare_constraint (even X) [X]` suspends a goal on variables, and the goal is resumed
when any of them is assigned, so `declare_constraint (even X) [X], X = 1.` fails. Suspended goals keep
their hypothetical context. The documentation's example (`ELPI.md`, “Syntactic
constraints”):

```text {.fullwidth}
goal> pi x\ sigma Y\ even x => declare_constraint (even Y) [Y].
Success:
Constraints:
 {x} : even x ?- even (W x)  /* suspended on W */
```

The residual constraint remembers the eigenvariable `x` and the hypothesis
`even x`. Note also the automatic raising: `Y` was created inside the scope of `x`, so
it is printed as `W x`. Constraint Handling Rules can operate on suspended goals.

### Makam

Makam {{< cite "StampoulisChlipala2018" >}} is a λProlog dialect with polymorphism, used to prototype type
systems. Two idioms are relevant for us. `bindmany` is a binder over a *list* of
variables, with `openmany`/`applymany` to open many binders at once. And reflective
predicates such as `refl.isunif` test whether a term is an uninstantiated unification
variable. That test is non-logical, and is the analogue of `(aux kanren micro)`'s `project°`.

{{< thm kind="kanren" note="what the implementations ask of a miniKanren" >}}

The real systems agree on three mechanisms:
(i) a *level* on every logic variable and eigen-constant, with the binding check and lowering
of {{< xref "def:lkanren-ui" "full" >}}; (ii) pattern unification with inversion and pruning (Nipkow, Nadathur–Linnell, ELPI); (iii) a store of *delayed* equations or goals, woken on assignment (DHKP §5.4, Teyjus, ELPI's
syntactic constraints).
`(aux kanren micro)` has no notion of level. Its creation index is a time stamp, not a scope depth: a variable
created after a ∀-scope has closed has a larger index, but it must not see that scope's constant. On
the other hand, the `assocs`-driven re-verification of D is exactly the wake-up hook that a delay
store needs. Search is unchanged: `or°`'s fair interleaving can host Huet's branching. That fits
Miller's remark that a breadth-first search could compute the converse of his `prenex`
relation, which the depth-first interpretation cannot {{< cite "Miller1991" >}}. The design itself is in {{< xref "ch:design" "full" >}}.

{{< /thm >}}

## Comparison of the design options {#sec:lkanren-compare}

{{< xref "tab:lkanren-options" "full" >}} sets the four candidate meanings of `=°` on λ-terms side by side. The
rows summarize the analysis of {{< xref "sec:lkanren-mf21" "full" >}}, {{< xref "sec:lkanren-assess" "full" >}}, {{< xref "sec:lkanren-nominal" "full" >}} and {{< xref "sec:lkanren-impl" "full" >}}. The table records trade-offs and does not rank the options: the choice,
and the reasons for it, are the subject of {{< xref "ch:design" "full" >}}.

{{< table type="fullwidth" label="tab:lkanren-options" >}}

| | **A. Pattern unification, de Bruijn + levels** (Miller, Nipkow, Nadathur–Linnell, ELPI) | **B. Nominal** (Urban–Pitts–Gabbay, αKanren) | **C. Static closures** (Ma–Friedman 2021) | **D. Huet pre-unification, enumerated by the stream** |
|---|---|---|---|---|
| Fidelity to the book | exact: $L_\lambda$ is what Teyjus 2 and ELPI run | a different logic (nominal); no function variables, no β | non-standard grafting semantics: $\lambda a.\, X\stackrel{?}{=}\lambda b.\, b$ succeeds, unlike λProlog | exact for full higher-order unification (pre-unifiers) |
| Decidable / unitary | yes / yes (mgu) | yes / yes, with a freshness context | claimed; no full algorithm published (a “preview”) | semi-decidable; possibly infinitely many pre-unifiers |
| New term forms | λ node (indices), eigen-constant with level, flexible application $X\,\bar y$ | nom, `tie`, suspension $\pi\cdot X$ | named and nameless binders, levels, closures | as A, plus imitation and projection |
| New state | a level per variable, current depth, delayed-equation store | freshness store ∇ of $a\#X$ | a “context” of closure equations | as A; branching via `or°` |
| Cost of α | free (syntactic on indices) | swappings on the fly, suspensions | levels | free |
| β | only β$_0$; general β via copy/subst relations, or delayed | none (write `substo`) | “will be powered” (not given) | full |
| ∀-goals ({{< sc "generic" />}}) | eigen-constant + level check + lowering | a separate mechanism is still needed: noms are distinct constants, not eigenvariables | `all` from λKanren 2020 (prefix) | as A |
| With `≠°`, `absent°`, types | eigens need a ∀-aware check (Moiseenko) | αKanren has no disequality at all | not discussed | as A |
| Effort in `aux` | medium–high: a Nipkow-size core, plus levels and a delay store | medium: Byrd's ch. 11 is about 300 lines; a triangular version exists | unclear | high, plus control of infinite branching |

Design options for higher-order unification in a miniKanren. No option is
chosen here; see {{< xref "ch:design" "full" >}}.

{{< /table >}}

Some combinations are possible and appear in the literature. Option D can sit on top of A as a
separate, explicitly nondeterministic relation; the book itself presents Huet's procedure as a
search over a matching tree ({{< xref "ch:hounif" "full" >}}), and miniKanren's interleaving could explore it
fairly. Option B can live beside A, for users who want names as data. Option C behaves differently
from all the others on the three counter-examples of {{< xref "sec:lkanren-counter" "full" >}}; any implementation
should state its answers to them explicitly. The smaller alternatives for ∀ alone are the explicit
prefix of λKanren 2020 (simplest, but each check walks the prefix and the prefix only grows), the
eigen-absento of Hemann–Byrd–Friedman (smallest change, $O(|B|)$ per check, first-order only), and
the end-of-scope check (weakest). The constructive ∀/⇒/¬ of Moiseenko and Jin et al. is orthogonal:
it has a classical, extensional reading and does not implement the book's {{< sc "generic" />}} and
{{< sc "augment" />}}.

## Summary {#sec:lkanren-summary}

- Ma and Friedman 2021 {{< cite "MaFriedman2021" >}} is a workshop *preview*. It has two grammars,
  the operations $\mathrm{ext}$ and $\mathrm{db}$, three examples, and no algorithm, rules or
  theorems.
- Its first complaint is that pattern unification rejects $\lambda a.\, X\stackrel{?}{=}\lambda b.\, b$. That is
  the scope restriction, which λProlog needs for the soundness of ∀. Its fix is to graft de Bruijn
  levels, giving $X\mapsto\texttt{d0}$. λProlog's own answer is to make the dependency explicit:
  $\lambda a.\, (X\,a)\stackrel{?}{=}\lambda b.\, b$ is a pattern with mgu $X\mapsto\lambda x.\, x$ (Miller's
  “discharging a constant”).
- Its second complaint is that binder-merging plus naive reification makes
  $\lambda a.\, \lambda a.\, X\stackrel{?}{=}\lambda c.\, \lambda d.\, c$ succeed, so “true = false”. Static closures
  $\langle \phi;\,t\rangle$ make shadowed levels unavailable, and the equation fails. Flex-flex closure
  equations are postponed in a *context*.
- The assessment uses three counter-examples. The conjunction separates static closures from
  nominal unification. The dangling `d0` at top level shows that $X$ has no
  depth-independent meaning. “True = false” also fails under pattern and nominal
  unification, so it is a bug of binder-merging only. Static closures are grafting on de Bruijn
  terms without DHKP's pre-cooking, and α is no longer a congruence on open terms.
- λKanren 2020 transcribes Miller 1991 with an explicit prefix and gensym renaming. Non-patterns
  fail. Hypotheses must be threaded in the state, because a host parameter loses them under delayed
  relation bodies.
- Nominal unification (αKanren) handles α with swappings and freshness, using capturing
  substitution. It has no function variables, no β and no disequality, and noms are not
  eigenvariables.
- Eigenvariables in miniKanren: a fresh constant without a scope check is unsound. Hemann, Byrd
  and Friedman implement the check as an absento over the earlier variables. Disequality and
  eigen-constants conflict (Moiseenko). Jin et al.'s ∀ is extensional, not generic.
- Real λProlog systems use universe indices or levels with lowering (Nadathur et al., Teyjus,
  ELPI), pattern unification with inversion and pruning (Nipkow, Nadathur–Linnell), and delayed
  non-pattern equations (DHKP, Teyjus, ELPI's syntactic constraints). Teyjus adds the suspension
  calculus; ELPI uses de Bruijn levels and the $L^\beta_\lambda$ fast path.
- The options are pattern+levels, nominal, static closures, and Huet enumerated by the stream
  ({{< xref "tab:lkanren-options" "full" >}}). The choice is made in {{< xref "ch:design" "full" >}}.
