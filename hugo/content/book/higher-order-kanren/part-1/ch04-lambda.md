---
title: "Typed λ-terms and unification problems"
weight: 30
label: "ch:lambda"
math: true
draft: false
---

{{< xref "ch:horn" "full" >}} and {{< xref "ch:hh" "full" >}} did logic programming over *first-order* terms. {{< xref "ch:hh" "full" >}} added
universal quantifiers and implications to goals (*fohh*), and with them eigenvariables: constants made
up during the search that no logic variable created earlier may capture. Chapter 4 of the book
{{< cite "MillerNadathur2012" >}} keeps the logic and changes the *terms*. First-order terms give way to
*simply typed λ-terms*. This chapter studies those terms on their own and leaves the higher-order
logic built on them to {{< xref "ch:hoprog" "full" >}} [MN p. 96].

The change has three consequences, and each of them touches a different part of a miniKanren:

1. *What equality means.* Two terms are equal when they are λ-convertible (α, β, η), not
   only when they are identical. This affects the term representation and the unifier.
2. *What a logic variable may be bound to.* A unification problem becomes a
   *quantified formula*. Its prefix mixes ∀ and ∃, and the order of the quantifiers decides
   which symbols a variable may use. This affects the state, which has to track scope.
3. *How hard unification is.* There may be several, infinitely many, or no most general
   unifiers, and the problem is undecidable. This affects the search: unification has to become a
   stream of answers.

The chapter follows the book's order. {{< xref "sec:lambda-syntax" "full" >}}, {{< xref "sec:lambda-conversion" "full" >}} and {{< xref "sec:lambda-normal" "full" >}}
cover the calculus. {{< xref "sec:lambda-unifprob" "full" >}}, {{< xref "sec:lambda-raising" "full" >}}, {{< xref "sec:lambda-solutions" "full" >}} and {{< xref "sec:lambda-examples" "full" >}}
recast unification as quantified equalities. {{< xref "sec:lambda-vocab" "full" >}} fixes the vocabulary that
{{< xref "ch:hounif" "full" >}} uses for the unification procedure, and {{< xref "sec:lambda-undecidable" "full" >}} proves
undecidability.

## Syntax and types of λ-terms {#sec:lambda-syntax}

Typed λ-terms are built from typed constants and variables with two operations. The first is
*application*, written as juxtaposition and associating to the left, exactly as for first-order terms.
The second is *abstraction*, which is new: from an expression $t$ in which a variable $x{:}\alpha$
may occur free, it forms the function $\lambda(x{:}\alpha)\,t$ [MN p. 97]. In λProlog this is written
`(x:A)\ T`. The type annotation can be dropped (`x\ T`), and the type is then inferred.

{{< paragraph "Parsing." />}} The body of an abstraction extends as far to the right as possible. So
application binds tighter than abstraction, and abstraction associates to the right [MN p. 97]:

| mathematical | λProlog concrete syntax |
|---|---|
| $\lambda f\,\lambda x\,(f\,(f\,(f\,x)))$ | `f\x\ f (f (f x))` |
| $\lambda x\,(f\,(g\,\lambda y\,(h\,x\,y))\,x)$ | `x\ f (g y\ h x y) x` |
| $\lambda x\,\lambda y\,x$ | `x\y\ x` |

A backslash cannot occur inside an identifier, so no spaces are needed around it.

{{< definition note="Types and terms" label="def:lambda-syntax" >}}

Types are generated from primitive types (sorts such as $\mathsf{i}$, and the type $\mathsf{o}$ of
propositions), type variables $A$, type constructors such as $\mathsf{list}\,A$, and the arrow
$\tau_1\to\tau_2$, which associates to the right. Terms are

$$
  t \;::=\; c \;\mid\; x \;\mid\; (t\;t) \;\mid\; \lambda(x{:}\tau)\,t .
$$

(The book introduces the grammar in prose [MN p. 97–99]. This compact form is ours.)

{{< /definition >}}

{{< paragraph "Typing." />}} The judgement $\Sigma;\Gamma\Vdash t:\tau$ (in the book, with a double turnstile) says
that $t$ has type $\tau$ when $\Sigma$ gives the types of the constants and $\Gamma$ those of the
variables. It is defined by the rules of Figure 4.1 [MN p. 98]:

$$
\dfrac{c:\sigma\in\Sigma \qquad \tau\triangleleft\sigma}{\Sigma;\Gamma\Vdash c:\tau}
\qquad\qquad
\dfrac{x:\tau\in\Gamma}{\Sigma;\Gamma\Vdash x:\tau}
\qquad\qquad
\dfrac{\Sigma;\Gamma\Vdash g:\tau_1\to\tau_2 \qquad \Sigma;\Gamma\Vdash t:\tau_1}{\Sigma;\Gamma\Vdash (g\;t):\tau_2}
$$

$$
\dfrac{\Sigma;\Gamma,x:\tau\Vdash t:\sigma}{\Sigma;\Gamma\Vdash \lambda(x{:}\tau)\,t:\tau\to\sigma}\;(\dagger)
\qquad\qquad
\dfrac{\Sigma;\Gamma\Vdash B:\tau}{\Sigma;\Gamma\Vdash C:\tau}\;(\ddagger)
$$

Proviso $(\dagger)$: $x$ is not declared as a type or kind in $\Sigma$ or $\Gamma$. Proviso $(\ddagger)$:
$B$ and $C$ differ only in the names of bound variables. $\tau\triangleleft\sigma$ means that $\tau$ is a
substitution instance of $\sigma$, so a polymorphic constant is instantiated afresh at every use
[MN p. 97]. Compared with the first-order rules of {{< xref "ch:horn" "full" >}}, the restrictions on the types in
$\Sigma$ and $\Gamma$ are gone: a constant may have any type, including a functional type that ends in
$\mathsf{o}$. There is one new rule, for abstraction. And there are *no special rules for the
quantifiers*, because the quantifiers have become ordinary constants (see below) [MN p. 97–98].

{{< definition note="Well-formed, closed, simply typed [MN p. 98]" label="def:lambda-wf" >}}

A term $t$ is a *well-formed λ-term over $\Sigma$* if $\Sigma;\Gamma\Vdash t:\tau$ is derivable for
some $\Gamma$ and $\tau$. It is *closed* if this holds with $\Gamma$ empty, and *open*
otherwise. It is *simply typed* if neither its type nor the types of its subterms contain type
variables.

{{< /definition >}}

When every bound variable carries its annotation, the type of a well-formed term is unique up to
renaming of type variables. When annotations are omitted, type inference gives each bound variable a
fresh type variable and refines it “in as minimal a way as possible”. The type found this
way is again unique up to renaming, the principal type [MN p. 98–99]. The unification theory of
{{< xref "ch:hounif" "full" >}} is stated for simply typed terms.

{{< example note="A typing derivation" label="ex:lambda-typing" >}}

The Church numeral `f\x\ f (f x)` has type $(\mathsf{i}\to\mathsf{i})\to\mathsf{i}\to\mathsf{i}$. Write
$\Gamma=f{:}\mathsf{i}\to\mathsf{i},\,x{:}\mathsf{i}$:

$$
\dfrac{
  \dfrac{
    \dfrac{
      \dfrac{f:\mathsf{i}\to\mathsf{i}\in\Gamma}{\Sigma;\Gamma\Vdash f:\mathsf{i}\to\mathsf{i}}
      \qquad
      \dfrac{\Sigma;\Gamma\Vdash f:\mathsf{i}\to\mathsf{i} \qquad \Sigma;\Gamma\Vdash x:\mathsf{i}}{\Sigma;\Gamma\Vdash f\,x:\mathsf{i}}\;\text{\small APP}
    }{\Sigma;\Gamma\Vdash f\,(f\,x):\mathsf{i}}\;\text{\small APP}
  }{\Sigma;f{:}\mathsf{i}\to\mathsf{i}\Vdash \lambda x\,f\,(f\,x):\mathsf{i}\to\mathsf{i}}\;(\dagger)
}{\Sigma;\emptyset\Vdash \lambda f\,\lambda x\,f\,(f\,x):(\mathsf{i}\to\mathsf{i})\to\mathsf{i}\to\mathsf{i}}\;(\dagger)
$$

Read the derivation bottom up. Each abstraction rule $(\dagger)$ moves one binder into the context.
The application rule {{< sc "app" />}} then checks $f$ against a functional type twice, and the leaves are
instances of the variable rule (the two leaves above $f\,x$ are left implicit). Because the derivation
ends with an empty context, the term is closed. No constant was used, so this derivation works for
every $\Sigma$, including one with no constant of type $\mathsf{i}$, a case that matters in
{{< xref "sec:lambda-church" "full" >}} and {{< xref "sec:lambda-solutions" "full" >}}.

{{< /example >}}

### Formulas are terms of type o {#sec:lambda-formulas}

A *formula* is a well-formed term of type $\mathsf{o}$. The connectives are constants such as
$\wedge:\mathsf{o}\to\mathsf{o}\to\mathsf{o}$. The quantifiers become constants too
[MN p. 99]:

$$
  \forall : (A\to\mathsf{o})\to\mathsf{o}, \qquad \exists : (A\to\mathsf{o})\to\mathsf{o}
  \qquad\text{(concretely \texttt{pi} and \texttt{sigma})},
$$

and $\forall x\,B$ abbreviates $\forall(\lambda x\,B)$, written $\forall_\tau x\,B$ when the type of $x$
matters. A quantified formula is typed with the ordinary rules. From $\Sigma;\Gamma,x{:}\sigma\Vdash B:\mathsf{o}$
the abstraction rule gives $\lambda x\,B:\sigma\to\mathsf{o}$, the instance
$\forall:(\sigma\to\mathsf{o})\to\mathsf{o}$ of the constant gives the rest, and so $\forall(\lambda x\,B):\mathsf{o}$.
For example, applying `pi` at type `(list int -> o) -> o` to an abstraction of type
`list int -> o` [MN p. 99]:

```prolog {.fullwidth}
y\ append (1::2::nil) y X.
pi y\ append (1::2::nil) y X.
```

Since signatures are no longer restricted, logical symbols may now appear *inside the arguments of
non-logical ones* [MN p. 99–100]:

```prolog {.fullwidth}
type foreach  (A -> o) -> list A -> o.
foreach (x\ x > 5, x < 9) (3::10::6::8::nil).
```

Here the conjunction `,` sits inside an argument of `foreach`. Higher-order programming
({{< xref "ch:hoprog" "full" >}}) rests on this possibility. One more fact matters a lot later. *The logic has a
single binder, λ-abstraction*: ∀, ∃ and every object-level binder ({{< xref "ch:lambdatree" "full" >}}) are encoded
with it [MN p. 100].

{{< thm kind="kanren" note="terms are data, goals are procedures" >}}

In `(aux kanren micro)` a goal is a Scheme procedure from a state to a stream of states. A procedure is opaque to
the unifier: it cannot be walked, compared or reified. So a formula on which one wants to
*unify*, for example to solve for a predicate variable, has to be represented as
*data*, such as a record for $\wedge$ or for `pi` applied to an abstraction, and then
interpreted by a meta-level relation. This is the design of {{< xref "ch:hoprog" "full" >}} and {{< xref "ch:lkanren" "full" >}}. For
`foreach` with a ground Scheme predicate, ordinary higher-order Scheme is enough. Note also that
the term language now needs a representation of λ itself, which Scheme closures cannot provide:
{{< xref "sec:lambda-normal" "full" >}} and {{< xref "sec:lambda-unifprob" "full" >}} use de Bruijn terms {{< cite "deBruijn1972" >}} (lists in the first, records in the second), and {{< xref "ch:design" "full" >}}
discusses the options.

{{< /thm >}}

## λ-conversion: the equality of the logic {#sec:lambda-conversion}

An abstraction is meant to denote a function, and an application of an abstraction is meant to denote
the result of the function. The conversion rules make this intended meaning part of the equality.
They rely on substitution, which must not capture variables.

{{< definition note="Free for; substitution [MN p. 100]" label="def:lambda-subst" >}}

$t$ is *free for* $x$ in $s$ if no free occurrence of $x$ in $s$ lies in the scope of an
abstraction that binds a free variable of $t$. If $t$ is free for $x$ in $s$ and both have the same
type, $s[t/x]$ is $s$ with every free occurrence of $x$ replaced by $t$.

{{< /definition >}}

For example, $(f\,x)$ is free for $u$ in $\lambda w\,(g\,u\,w)$, but $(f\,w)$ is not: substituting it
would put its free $w$ under the binder $\lambda w$. Ignoring the proviso is logically unsound, for the
same reason as with quantified formulas in {{< xref "ch:hh" "full" >}}.

{{< definition note="The rules of λ-conversion [MN p. 100–101]" label="def:lambda-conv" >}}

The following rewrites may be applied to any subterm:

| rule | redex $\Rightarrow$ contractum | proviso |
|---|---|---|
| α-rewriting | $\lambda x\,s\;\Rightarrow\;\lambda y\,s[y/x]$ | $y$ free for $x$ in $s$, $y$ not free in $s$ |
| β-contraction | $(\lambda x\,s)\,t\;\Rightarrow\;s[t/x]$ | $t$ free for $x$ in $s$ (lifted below) |
| η-contraction | $\lambda x\,(s\,x)\;\Rightarrow\;s$ | $x$ not free in $s$ |

The converses are β-expansion and η-expansion. *α-conversion* is the reflexive, symmetric,
transitive closure of α-rewriting. *β-reduction* is the reflexive, transitive closure of
α-conversion together with β-contraction, and *β-conversion* is its symmetric, transitive closure.
η-reduction and η-conversion are defined in the same way. *λ-conversion* is the transitive
closure of α-, β- and η-conversion.

{{< /definition >}}

λ-conversion is an equivalence and a congruence, and *it is the equality of higher-order logic*
[MN p. 101]. Two consequences stand out. First, terms related by λ-conversion cannot be told apart in
the logic. Second, *no specification can determine the name of a bound variable*, because that
name can always be changed by α-conversion without changing the term. {{< xref "ch:lambdatree" "full" >}} builds
λ-tree syntax on this second fact.

{{< example note="Four equal terms [MN p. 101]" label="ex:lambda-four" >}}

```prolog
x\y\ f (g x) y
X\Y\ f (g X) Y
x\ f (g x)
x\y\ f ((u\v\v) (2 + 3) (g x)) y
```

The first two terms are α-convertible. The third is the first after an η-contraction:

$$
\lambda y\,(f\,(g\,x)\,y)\;\Rightarrow\;f\,(g\,x).
$$

A β-contraction of the fourth gives

```prolog
x\y\ f ((v\v) (g x)) y
```

and a second one gives back the first. Note that `(2 + 3)` disappears entirely, because $u$ does
not occur in the body `v\v`.

{{< /example >}}

{{< thm kind="pitfall" note="capital letters are not always logic variables" >}}

In `X\Y\ f (g X) Y` the tokens `X` and `Y` are *bound* names, not logic variables. In
λProlog only *free* capitalised tokens are logic variables. A Scheme reader of λProlog code has to
look at where a name is bound before deciding what it is.

{{< /thm >}}

{{< paragraph "Liberalised substitution." />}} From now on $s[t/x]$ is defined even when $t$ is not free
for $x$ in $s$. First α-rename $s$ to some $s'$ in which $t$ is free for $x$, then substitute. The result
depends on the renaming only up to α, so modulo equality it is well defined. β-contraction then becomes
$(\lambda x\,s)\,t\Rightarrow s[t/x]$ with no proviso [MN p. 101]. This is ordinary
capture-avoiding substitution.

{{< thm kind="tutorial" note="capture-avoiding β, by hand" >}}

Contract $(\lambda u\,\lambda w\,(g\,u\,w))\,(f\,w)$. The argument has a free $w$. A naive textual
replacement would give $\lambda w\,(g\,(f\,w)\,w)$, where the outer $w$ has been *captured* and now
refers to the bound variable. This is a different function. Liberalised substitution first renames the
binder, $\lambda u\,\lambda w'\,(g\,u\,w')$, and then substitutes:

$$
  (\lambda u\,\lambda w\,(g\,u\,w))\,(f\,w)\;\Rightarrow\;\lambda w'\,(g\,(f\,w)\,w').
$$

With de Bruijn indices ({{< xref "sec:lambda-normal" "full" >}}) the renaming becomes index arithmetic: the argument
is shifted by one when it goes under a binder.

{{< /thm >}}

## Normal forms and the power of β {#sec:lambda-normal}

A *β-redex* is a term $(\lambda x\,s)\,t$. An *η-redex* is a term $\lambda x\,(t\,x)$ with $x$
not free in $t$. A term with no β-redexes is in *β-normal form*. If it has no η-redexes either, it
is in *λ-normal form* (also called βη-normal form) [MN p. 101–102].

{{< theorem note="Normal forms [MN p. 102]" label="thm:lambda-nf" >}}

Every term of the typed language has a λ-normal form, unique up to α-conversion. It is written
$\lambda\mathrm{norm}(s)$. It can be computed by contracting β-redexes until none is left and then
contracting η-redexes.

{{< /theorem >}}

{{< corollary note="Decidable equality [MN p. 102]" label="cor:lambda-eq" >}}

Two terms of the same type are λ-convertible if and only if their λ-normal forms are α-equivalent.

{{< /corollary >}}

{{< remark note="Background the book does not spell out" >}}

The book states {{< xref "thm:lambda-nf" "full" >}} as “well known”. In the literature it rests on two
classical properties of the simply typed λ-calculus. *Strong normalisation* says that every
reduction sequence terminates, which gives existence. The *Church–Rosser property* (confluence)
says that diverging reductions can be joined again, which gives uniqueness. The algorithm also
relies on a standard fact the book uses without proof: η-contracting a β-normal term creates no new
β-redex, so doing η after β is enough.

{{< /remark >}}

{{< thm kind="pitfall" note="equality is intensional" >}}

Logical equivalences do not affect term equality. With $p,q:\mathsf{i}\to\mathsf{o}$, the term
$\lambda x\,(p\,x)\wedge(q\,x)$ is *not* equal to $\lambda x\,(q\,x)\wedge(p\,x)$ [MN p. 102]. Types
are inhabited by *expressions*, not by sets. A syntactic unifier gets this right automatically. A
unifier that knew about commutativity of $\wedge$ would be wrong.

{{< /thm >}}

### Computing with β: Church numerals {#sec:lambda-church}

The rule $(\lambda x\,s)\,t\Rightarrow s[t/x]$ can copy $t$ many times or throw it away. Even when
$s$ and $t$ are both normal, the result need not be, because $x$ may sit in head position
[MN p. 102]. So normalisation is a model of computation. Let the sort $\mathsf{i}$ have *no constants*.
Then the closed λ-normal forms of type $(\mathsf{i}\to\mathsf{i})\to\mathsf{i}\to\mathsf{i}$ are exactly
the *Church numerals* $\ulcorner n\urcorner=\lambda f\,\lambda x\,(f^n\,x)$ [MN p. 102]. Arithmetic
is then definable [MN p. 103]:

$$
\begin{gathered}
  \mathit{succ}=\lambda n\,\lambda f\,\lambda x\,f\,(n\,f\,x),\\
  \mathit{add}=\lambda n\,\lambda m\,\lambda f\,\lambda x\,n\,f\,(m\,f\,x),\\
  \mathit{mul}=\lambda n\,\lambda m\,\lambda f\,\lambda x\,n\,(m\,f)\,x .
\end{gathered}
$$

λProlog prints λ-normal forms, so it can run these functions{{< sidenote >}}The ambient signature has the
sort `i`.{{< /sidenote >}} [MN p. 103]:

```prolog {.fullwidth}
?- N = ((n\m\f\x\ n (m f) x) ((f:i -> i)\x\ f (f x)) (f\x\ f (f x))).
N = f\x\ f (f (f (f x)))
?-
```

The book adds that the functions definable this way are “limited to the polynomial ones”
[MN p. 103].{{< sidenote >}}The phrasing is informal. The precise class, a result outside the book due to
Schwichtenberg and Statman, is the *extended* polynomials, which also allow a test for zero.{{< /sidenote >}}

{{< paragraph "Blow-up." />}} Define the *size* of a term as its number of applications. Normalising can
increase the size enormously. The book's series [MN p. 104] is

```prolog {.fullwidth}
(g\e\ e)           (e\f\ e (e f)) (f\x\ f (f x)).
(g\e\ g e)         (e\f\ e (e f)) (f\x\ f (f x)).
(g\e\ g (g e))     (e\f\ e (e f)) (f\x\ f (f x)).
(g\e\ g (g (g e))) (e\f\ e (e f)) (f\x\ f (f x)).
```

with `x : i`, `f : i -> i`, `e : (i -> i) -> i -> i` and
`g : ((i -> i) -> i -> i) -> (i -> i) -> i -> i`. The `g\e\` parts are Church numerals one type
level up. `g\e\ g (g e)` has a *fourth-order* type. The $(n{+}1)$-th term has size $n+6$, and its
normal forms are the numerals 2, 4, 16 and 256 [MN p. 104].

{{< remark note="An erratum in the size formula" label="rem:lambda-erratum-size" >}}

The book says the $(n{+}1)$-th normal form has size $2^{2^{\cdot^{\cdot^{2}}}}$ with $n+1$ twos
[MN p. 104]. The term `e\f\ e (e f)` squares a numeral, and the outer numeral applies it $n$ times to
$\ulcorner 2\urcorner$. So the normal form is $\ulcorner 2^{2^n}\urcorner$, of size $2^{2^n}$: 2, 4, 16,
256, 65536. This matches the book's own “256” for the fourth term. A right-nested tower with
four twos is 65536, though, so the printed formula is right only if the tower is read
left-nested, $((2^2)^2)^{\cdots}$. The run below confirms the numbers. The point of the passage is
unaffected: sizes can explode (Statman {{< cite "Statman1979" >}} showed that λ-conversion is not elementary
recursive, as the book's notes cite [MN p. 116]).

{{< /remark >}}

{{< thm kind="kanren" note="de Bruijn terms and a β-normaliser in plain Scheme" >}}

With de Bruijn indices {{< cite "deBruijn1972" >}} a bound variable is the number of binders between its
occurrence and its binder. α-equivalent terms are then *the same data structure*, and
capture-avoidance turns into the index arithmetic of `shift`. The following illustration is plain
Scheme, not a proposed API (the design is in {{< xref "ch:design" "full" >}}). It converts named terms to de Bruijn
form and computes β-normal forms (file `norm-core.scm`):

```scheme
;; A tiny β-normaliser: de Bruijn inside, names outside.
;; Input: (λ (x y ...) body), applications (f a b ...), symbols.
(define (->db t env)                    ; named term -> de Bruijn
  (cond
    ((symbol? t) (let ((i (index-of t env))) (if i i t)))
    ((eq? (car t) 'λ)
     (let loop ((xs (cadr t)) (env env))
       (if (null? xs)
           (->db (caddr t) env)
           (list 'lam (loop (cdr xs) (cons (car xs) env))))))
    (else
     (let loop ((f (->db (car t) env)) (as (cdr t)))
       (if (null? as)
           f
           (loop (list 'app f (->db (car as) env)) (cdr as)))))))
(define (index-of x l)
  (let loop ((l l) (i 0))
    (cond ((null? l) #f)
          ((eq? (car l) x) i)
          (else (loop (cdr l) (+ i 1))))))
(define (shift d c t)                   ; add d to the indices >= c
  (cond ((integer? t) (if (>= t c) (+ t d) t))
        ((symbol? t) t)
        ((eq? (car t) 'lam) (list 'lam (shift d (+ c 1) (cadr t))))
        (else (list 'app (shift d c (cadr t)) (shift d c (caddr t))))))
(define (subst t j s)                   ; t[s/j], capture-free
  (cond ((integer? t) (if (= t j) s t))
        ((symbol? t) t)
        ((eq? (car t) 'lam)
         (list 'lam (subst (cadr t) (+ j 1) (shift 1 0 s))))
        (else (list 'app (subst (cadr t) j s) (subst (caddr t) j s)))))
(define (beta body arg) (shift -1 0 (subst body 0 (shift 1 0 arg))))
(define (nf t)                          ; β-normal form
  (cond ((or (integer? t) (symbol? t)) t)
        ((eq? (car t) 'lam) (list 'lam (nf (cadr t))))
        (else (let ((f (nf (cadr t))))
                (if (and (pair? f) (eq? (car f) 'lam))
                    (nf (beta (cadr f) (caddr t)))
                    (list 'app f (nf (caddr t))))))))
(define (size t)                        ; number of applications
  (cond ((not (pair? t)) 0)
        ((eq? (car t) 'lam) (size (cadr t)))
        (else (+ 1 (size (cadr t)) (size (caddr t))))))
(define (church t)                      ; λf λx f^n x -> n, else #f
  (and (pair? t) (eq? (car t) 'lam)
       (pair? (cadr t)) (eq? (car (cadr t)) 'lam)
       (let loop ((b (cadr (cadr t))) (n 0))
         (cond ((eqv? b 0) n)
               ((and (pair? b) (eq? (car b) 'app) (eqv? (cadr b) 1))
                (loop (caddr b) (+ n 1)))
               (else #f)))))
(define (run t) (church (nf (->db t '()))))
```

Running Church arithmetic and the blow-up series (file `church.scm`):

```scheme
(include "norm-core.scm")
(define two '(λ (f x) (f (f x))))
(define three '(λ (f x) (f (f (f x)))))
(define (show . xs) (display xs) (newline))
(show 'succ-3  (run `((λ (n f x) (f (n f x))) ,three)))
(show 'add-2-3 (run `((λ (n m f x) (n f (m f x))) ,two ,three)))
(show 'mul-2-2 (run `((λ (n m f x) (n (m f) x)) ,two ,two)))
(define (series n)        ; (g\e\ g^n e) (e\f\ e (e f)) (f\x\ f (f x))
  `((λ (g e) ,(let loop ((k n)) (if (= k 0) 'e `(g ,(loop (- k 1))))))
    (λ (e f) (e (e f)))
    ,two))
(do ((n 0 (+ n 1))) ((> n 4))
  (let* ((t (->db (series n) '())) (v (nf t)))
    (show 'n n 'size (size t) 'nf-size (size v) 'numeral (church v))))
```

```text
(succ-3 4)
(add-2-3 5)
(mul-2-2 4)
(n 0 size 6 nf-size 2 numeral 2)
(n 1 size 7 nf-size 4 numeral 4)
(n 2 size 8 nf-size 16 numeral 16)
(n 3 size 9 nf-size 256 numeral 256)
(n 4 size 10 nf-size 65536 numeral 65536)
```

The input sizes are $n+6$, as the book says, and the normal-form sizes are $2^{2^n}$, as
{{< xref "rem:lambda-erratum-size" "full" >}} says. For the unifier, the useful lesson is that a de Bruijn λ-term
built from Scheme records or lists is *already* handled by `(aux kanren micro)`'s structural `=°` up to α.
What `=°` cannot do is β: binding a logic variable that sits in head position creates a redex, so
some walk-and-normalise step has to be added ({{< xref "def:module-hnf" "full" >}}).

{{< /thm >}}

{{< paragraph "Why logic programs do not explode." />}} The book gives three reasons [MN p. 104–105]. (1)
Integers and data structures are built-in or made from non-logical constructors, not Church-encoded.
(2) Bound variables usually have primitive (order-0) types. If every bound variable in a term has a
primitive type and $s,t$ are λ-normal, then $s[t/x]$ is λ-normal: it may contain many copies of
$t$, but there are no new redexes. (3) In the sublanguage $L_\lambda$ ({{< xref "ch:lambdatree" "full" >}}), β is
restricted to *$\beta_0$-contraction* $(\lambda x\,s)\,x\Rightarrow s$, which only renames,
and normalisation then *shrinks* terms.

{{< remark note="Order of a type" >}}

The book uses “$n$-th order” without giving a formula. The usual definition, consistent with all
its uses, is $\mathrm{ord}(\tau)=0$ for primitive $\tau$ and
$\mathrm{ord}(\tau_1\to\tau_2)=\max(\mathrm{ord}(\tau_1)+1,\mathrm{ord}(\tau_2))$. Checks: the type
$(\mathsf{i}\to\mathsf{i})\to\mathsf{i}\to\mathsf{i}$ is called second-order [MN p. 102], and the type of
`g\e\ g (g e)` fourth-order [MN p. 104]. A unification problem whose variables have order at most
2 is called *third-order* [MN p. 116].

{{< /remark >}}

## Unification problems as quantified equalities {#sec:lambda-unifprob}

Section 1.5 of the book ({{< xref "ch:intro" "full" >}}) defined a unification problem as a multiset $\{t_1=s_1,\dots,t_p=s_p\}$ and related it
to the formula $\forall y_1\dots\forall y_m\,\exists x_1\dots\exists x_n\,[t_1=s_1\wedge\dots\wedge
t_p=s_p]$, with the $y$'s the constants and the $x$'s the logic variables [MN p. 105]. Following Miller
{{< cite "Miller1991,Miller1992" >}}, the book now makes the *formula* the official presentation and
allows any quantifier prefix.

{{< definition note="Generalised unification problem [MN p. 105]" label="def:lambda-unifprob" >}}

A unification problem is a formula

$$
  Q_1x_1\dots Q_nx_n\,[\,t_1=s_1\wedge\dots\wedge t_m=s_m\,]\qquad(n,m\ge 0,\ Q_i\in\{\forall,\exists\}),
$$

with $t_j$ and $s_j$ λ-terms of the same type. The bound variables $x_i$ may have types of any order.

{{< /definition >}}

Why mix the quantifiers? The book gives two reasons [MN p. 106], each with a query that fails.

*First,* fohh *proof search creates mixed prefixes.* A `pi` in a goal introduces an
eigenvariable *after* the logic variables already present:

```prolog {.fullwidth}
?- pi y\ X = y.
no
?-
```

The problem is $\exists x\,\forall y\,[x=y]$. It fails because no instance of `X` may contain the
eigenvariable that stands for $y$.

*Second, binders in terms behave like inner universal quantifiers.*

```prolog {.fullwidth}
?- (y\ X) = (y\ y).
no
?-
```

The problem is $\exists x\,[(\lambda y\,x)=(\lambda y\,y)]$. The equation $(\lambda y\,t)=(\lambda y\,s)$
is logically equivalent to $\forall y\,[t=s]$, so this is again $\exists x\,\forall y\,[x=y]$, and it
fails for the same reason: *no instance of `X` may contain a variable bound by an abstraction
inside whose body `X` occurs* [MN p. 106].

{{< thm kind="tutorial" note="reading a quantifier prefix" >}}

Every problem in this chapter can be read with one rule.

> *An existential variable may be instantiated only with a term built from symbols quantified to its*
> ***left*** (together with fresh logic variables when one is content with a unifier rather than a
> solution, {{< xref "sec:lambda-solutions" "full" >}}).

Here is where each quantifier of a λProlog problem comes from.

- **Constants of the signature** are outermost universals. They are to the left of everything,
  so every logic variable may use them.
- **Free variables of the query** (`X`) are existentials.
- **A `pi` in a goal** adds a universal *at that point*, to the right of the logic
  variables that already exist. Variables created later, for example by backchaining inside the
  scope of the `pi`, sit to its right and may use it ({{< xref "ch:hh" "full" >}}).
- **A λ inside an equation** is an innermost universal around that equation.

Four readings follow, with $g:\mathsf{i}\to\mathsf{i}\to\mathsf{i}$:

| problem | what the ∃ may use | verdict |
|---|---|---|
| $\forall y\,\exists x\,[x=y]$ | $y$ | solved by $x:=y$ |
| $\exists x\,\forall y\,[x=y]$ | nothing that mentions $y$ | no solution |
| $\forall a\,\exists F\,[(F\,a)=(g\,a\,a)]$ | $g$ and $a$ | four solutions |
| $\exists F\,\forall a\,[(F\,a)=(g\,a\,a)]$ | $g$ only | one solution |

The last two rows are worked out in {{< xref "sec:lambda-examples" "full" >}}. The same mechanism explains the
second failing query. In `(y\ X) = (y\ y)` the logic variable `X` was created
*outside* the binder, so it is to the left of the inner $\forall y$. It may be instantiated with
anything except a term that mentions that $y$.

{{< /thm >}}

{{< paragraph "From ∀∃ to ∀∃∀." />}} In *fohc* the natural class is ∀∃ problems: constants first, then logic
variables. With λ-terms the natural class is **∀∃∀** [MN p. 106]. The outer ∀'s are the
constants. The inner ∀'s come from the binders of the equations: an equation at type $\tau\to\sigma$
is replaced by $\forall(w{:}\tau)$ around an equation at type $\sigma$, and those quantifiers are moved
out over the whole conjunction.

{{< example note="Turning λ-equations into a ∀∃∀ prefix [MN p. 106–107]" label="ex:lambda-prenex" >}}

Let $f:\mathsf{i}\to\mathsf{i}$ and $a:\mathsf{i}$, and consider

$$
  \exists G\,\exists H\,[(\lambda w\,f\,a)=(\lambda w\,f\,(G\,w))\;\wedge\;(\lambda w\,f\,w)=(\lambda w\,H\,(H\,w))],
$$

where $G,H:\mathsf{i}\to\mathsf{i}$. The transformation has three steps.

1. Make the constants explicit:
   $\forall f\,\forall a\,\exists G\,\exists H\,[\dots]$.
2. Replace each λ-equation by a quantified one:

   $$
   \forall f\,\forall a\,\exists G\,\exists H\,[\forall w\,[(f\,a)=(f\,(G\,w))]\wedge\forall w\,[(f\,w)=(H\,(H\,w))]].
   $$

3. Prenex (one possibility):

   $$
   \forall f\,\forall a\,\exists G\,\exists H\,\forall w\,\forall w'\,[(f\,a)=(f\,(G\,w))\wedge(f\,w')=(H\,(H\,w'))].
   $$

Moving quantifiers to the prefix can introduce dependencies that are not really part of the problem:
$\forall w$ and $\forall w'$ now both scope over the whole conjunction, although each was attached to one equation. The book calls these “logically harmless”
and assumes prenex form from now on [MN p. 107].

{{< /example >}}

The example only illustrates the transformation. By a short check of ours (the book does not
discuss it), it has no solution. The first equation forces $G=\lambda w\,a$. But a closed $H$ over
$f,a$ is $\lambda z\,f^k z$ or $\lambda z\,f^k a$, so $H\,(H\,w')$ is $f^{2k}w'$ or $f^k a$, never $f\,w'$.

{{< thm kind="kanren" note="miniKanren has only ∃, and binders leak" >}}

`fresh°` is an existential, and there is no universal. The second failing query shows what this
costs once binders are present. Encode `(y\ X) = (y\ y)` with de Bruijn records (illustrative
records, file `scope.scm`):

```scheme
(import (aux kanren micro) (aux base) (aux stream))
;; de Bruijn records: α-equivalent terms are equal data
(define-record lam body)
(define-record dbi n)
(define (show x) (display x) (newline))
;; λx.λy.x and λu.λv.u are the same record tree
(show (°->list #f (fresh° (q) (=° (make-lam (make-lam (make-dbi 1)))
                                   (make-lam (make-lam (make-dbi 1))))
                               (=° q 'equal))))
;; ?- (y\ X) = (y\ y).   λProlog answers no; plain =° answers yes
(show (°->list #f (fresh° (q) (=° (make-lam q) (make-lam (make-dbi 0))))))
;; ∃x[x = x]: the answer is a unifier, not a closed witness
(show (°->list #f (fresh° (q) (=° q q))))
```

```text
((λ () (quote equal)))
((λ () (make-record-instance (quote dbi) 0)))
((λ (α) α))
```

The first line is what we want: α for free. The second is a *wrong yes*. `q` is bound to a
dangling index, which is exactly the forbidden capture of the inner $\forall y$. (The third line is
discussed in {{< xref "sec:lambda-solutions" "full" >}}.) For the prefix discipline, a miniKanren therefore needs
(i) eigenvariables, that is, fresh constants that are never bound, and (ii) a *scope check* on
every binding: a variable may not receive a symbol quantified to its right. In `(aux kanren micro)` the monotone
`vars-count` index already records the order in which things are created, which is almost the
prefix order. The open question is how a variable inherits the restriction of the variable it is
bound to. λProlog implementations answer it with *universe levels*
{{< cite "NadathurJayaramanKwon1995,DunchevEtAl2015" >}}, and {{< xref "ch:design" "full" >}} spells out the proposal.

{{< /thm >}}

## Simplifying prefixes: raising {#sec:lambda-raising}

A prefix can alternate as often as it likes. Raising is the tool that brings every prefix to the
∀∃∀ shape, or even to ∃∀. It moves an existential to the left of a universal and pays for it by making
the existential's type higher-order.

{{< proposition note="Raising [MN p. 107]" label="prop:lambda-raising" >}}

Let $x:\tau$, $y:\sigma$ and $h:\sigma\to\tau$. Then

$$
  \forall y\,\exists x\,G\quad\text{is provable iff}\quad\exists h\,\forall y\,G[(h\,y)/x].
$$

{{< /proposition >}}

{{< proof title="Proof (the book's argument)" >}}

($\Rightarrow$) A proof of the left formula replaces $y$ by a new constant $c$ and $x$ by a term $t$,
which may contain $c$. Prove the right formula with $h:=\lambda c\,t$ and $y:=c$. Note that $c$ is not
free in $\lambda c\,t$, as the order $\exists h\,\forall y$ requires. ($\Leftarrow$) A proof of the right
formula replaces $h$ by some $s$ and $y$ by a new $c$, and $c$ cannot be free in $s$. Prove the left
formula with $y:=c$ and $x:=(s\,c)$.

{{< /proof >}}

Applied repeatedly, raising moves every existential to the left of the universals before it. As a rule,
for a block of universals:

$$
\begin{aligned}
  &\forall y_1{:}\sigma_1\dots\forall y_k{:}\sigma_k\;\exists x{:}\tau\;G\\
  \rightsquigarrow\;&
  \exists h{:}\sigma_1\to\dots\to\sigma_k\to\tau\;\forall y_1\dots\forall y_k\;G[(h\,y_1\dots y_k)/x].
\end{aligned}
$$

The “cost” is that the type of the existential is *raised* by the types of the universals it
crosses [MN p. 108].

{{< thm kind="tutorial" note="raising, step by step" >}}

**Step 0: a problem whose answer depends on order.** Let $g:\mathsf{i}\to\mathsf{i}\to\mathsf{i}$ and
$a:\mathsf{i}$ be constants, and compare

$$
  (\mathrm{P}_1)\;\forall w\,\exists z\,[z=g\,a\,w]
  \qquad\text{and}\qquad
  (\mathrm{P}_2)\;\exists z\,\forall w\,[z=g\,a\,w].
$$

By the reading rule, in $\mathrm{P}_1$ $z$ may use $w$ and $z:=g\,a\,w$ solves it. In
$\mathrm{P}_2$ $z$ may not use $w$, and no term without $w$ equals $g\,a\,w$, so $\mathrm{P}_2$
has no solution.

**Step 1: raise $\mathrm{P}_1$.** Move $\exists z$ across $\forall w$. The new variable
$h:\mathsf{i}\to\mathsf{i}$ replaces $z$ by $(h\,w)$:

$$
  \exists h\,\forall w\,[h\,w=g\,a\,w].
$$

Now $h$ comes first and may not mention $w$. But it is *applied* to $w$, so it gets $w$ back as an
argument. The solution is $h:=\lambda c\,g\,a\,c$, and the check is $(\lambda c\,g\,a\,c)\,w\to_\beta g\,a\,w$.
Translating back with the proof of {{< xref "prop:lambda-raising" "full" >}} gives $z:=h\,w=g\,a\,w$, the solution of
Step 0. $\mathrm{P}_2$ cannot be raised, because its existential is already on the left. The
difference between the two problems is now visible in the syntax: $h$ is applied to $w$ in one, and
$z$ stands alone in the other.

**Step 2: raise over constants as well (∃∀ form).** Constants are outer universals, so one can
also raise across them. Take $\forall a\,\exists F\,[(F\,a)=(g\,a\,a)]$ with $F:\mathsf{i}\to\mathsf{i}$.
Raising $F$ across $\forall a$ gives $F':\mathsf{i}\to\mathsf{i}\to\mathsf{i}$, with $F$ replaced by $(F'\,a)$:

$$
  \exists F'\,\forall a\,[(F'\,a\,a)=(g\,a\,a)].
$$

$F'$ may not use $a$. It must be $\lambda y\,\lambda x\,(g\,s_1\,s_2)$ with each $s_i\in\{x,y\}$, so there
are *four* solutions. Mapped back by $F:=F'\,a$, they are the four solutions of the original
problem, which {{< xref "sec:lambda-examples" "full" >}} lists. For instance, $F'=\lambda y\,\lambda x\,g\,y\,x$ gives
$F=\lambda x\,g\,a\,x$.

**What to remember.** Raising is an exact logical equivalence. It replaces “may use the
universals to my left” by “is a closed function applied to those universals”. A logic variable
under binders, `X` inside `y\ ...`, can always be read as a raised variable applied to the bound
variables, `(H y)`. When the arguments are *distinct* bound variables, as in $h\,w$, the
application is a *higher-order pattern* ({{< xref "ch:lambdatree" "full" >}} and {{< xref "ch:hounif" "full" >}}), and pattern problems
have most general unifiers. In Step 2 the argument $a$ is repeated, $F'\,a\,a$, which is not a pattern,
and indeed there is no most general solution.

{{< /thm >}}

{{< paragraph "Skolemization, the dual." />}} Skolemizing an *assumption* $\forall x\,\exists y\,D$ with
$x:\sigma$ and $y:\tau$ gives $\forall x\,D[(f\,x)/y]$, where $f:\sigma\to\tau$ is a new
*Skolem constant*. For a *goal* the roles swap: $\exists x\,\forall y\,G$ becomes
$\exists x\,G[(f\,x)/y]$, that is, $\forall f\,\exists x\,G[(f\,x)/y]$ [MN p. 108]. The
two techniques are dual in two senses. Skolemization moves an *∃ to a smaller scope* and
introduces a new *constant* of raised type. Raising moves a *∀ to a smaller scope* and
introduces a new *existential variable* of raised type. Logically they differ: “relating
unifiers for Skolemized unification problems to original, un-Skolemized unification problems is
problematic, especially when unification involves variables of higher-order type” [MN p. 108]. Raising,
in contrast, is an equivalence ({{< xref "prop:lambda-raising" "full" >}}), which is why the book uses it to normalise
prefixes.

{{< thm kind="pitfall" note="raising creates higher-order variables" >}}

Raising a first-order problem gives a higher-order one: in Step 1, $z:\mathsf{i}$ became
$h:\mathsf{i}\to\mathsf{i}$. A first-order miniKanren with ∀-goals cannot implement scope by raising unless
it also has λ-terms and β. Prenexing ({{< xref "ex:lambda-prenex" "full" >}}) has a related cost: it may add spurious
dependencies. These are logically harmless, but a scope-tracking implementation becomes less
permissive than it needs to be.

{{< /thm >}}

{{< thm kind="kanren" note="raising versus levels" >}}

Raising is how the book *explains* logic variables under `pi` and λ. Implementations usually
do not raise up front. Nadathur, Jayaraman and Kwon tag each variable and constant with a *universe index*
{{< cite "NadathurJayaramanKwon1995" >}}. A binding is allowed only if the term's constants have tags no larger
than the variable's, and the tags of the term's variables are lowered to match. ELPI uses the same
*levels* {{< cite "DunchevEtAl2015" >}}. Nadathur and Linnell {{< cite "NadathurLinnell2005" >}} show how to erase
the prefix and raise *on the fly*, only over the universals that actually occur. For `(aux kanren micro)`,
the choice is between raising, which needs only terms (λ, application, β) but makes every existential
higher-order, and levels, which need a new per-variable piece of state and keep variables first-order.
The two must agree on the examples of this chapter. {{< xref "ch:design" "full" >}} makes the choice.

{{< /thm >}}

## Unifiers, solutions and empty types {#sec:lambda-solutions}

Once a problem is a formula, solving it should mean proving it. The connection is subtler than it
looks. The higher-order version of {{< sc "∃R" />}} [MN p. 108–109] is

$$
\dfrac{\Sigma; \mathcal{P} \longrightarrow B[t/x] \qquad \Sigma;\emptyset\Vdash t:\tau}{\Sigma; \mathcal{P} \longrightarrow \exists_\tau x\,B}\;\exists\text{\small R}
$$

The witness $t$ must be *closed*, because its context is empty. Proving $\exists x\,[x=x]$ with
$x:\mathsf{i}$ therefore needs a closed term of type $\mathsf{i}$, and whether one exists depends on
$\Sigma$. In the same way, $\exists x\,\exists y\,\exists z\,[x=(f\,y)\wedge y=(f\,z)]$ with
$f:\mathsf{i}\to\mathsf{i}$ has the most general unifier $\{\langle X,f\,(f\,Z)\rangle,\langle Y,f\,Z\rangle\}$
in the sense of the book's Section 1.5 ({{< xref "ch:intro" "full" >}}). The formula, however, is provable only if some closed term of type
$\mathsf{i}$ exists [MN p. 109].

{{< definition note="Legitimate substitution, unifier, solution [MN p. 109]" label="def:lambda-solution" >}}

Consider the ∀∃∀ problem

$$
\forall u_1\dots\forall u_p\,\exists x_1\dots\exists x_n\,\forall w_1\dots\forall w_q\,[t_1=s_1\wedge\dots\wedge t_m=s_m]
$$

and let $\theta$ be a substitution for $x_1,\dots,x_n$.

- $\theta$ is *legitimate* if no $w_j$ occurs free in any $\theta(x_i)$.
- A legitimate $\theta$ is a *unifier* if $\theta(t_j)$ and $\theta(s_j)$ are λ-convertible for
  every $j$.
- A unifier is a *solution* if the only free variables in the terms $\theta(x_i)$ are among
  $u_1,\dots,u_p$.

A problem can have a unifier and no solution. *It is a solution that makes the quantified formula
provable.*

{{< /definition >}}

In the book's Section 1.5 ({{< xref "ch:intro" "full" >}}) “solution” and “unifier” meant the same thing. They have to be separated
now because, unlike first-order classical logic, higher-order intuitionistic logic does not assume that
every type is *inhabited*. The Church numerals show why this matters. They are the closed terms of
type $(\mathsf{i}\to\mathsf{i})\to\mathsf{i}\to\mathsf{i}$ only if $\mathsf{i}$ has *no* closed term $t$, since
otherwise $\lambda f\,\lambda x\,t$ would be a further, non-numeral inhabitant [MN p. 109–110].

{{< example note="Unifier but no solution" >}}

Let $\Sigma$ contain only $u,v:\mathsf{i}\to\mathsf{i}$, so $\mathsf{i}$ is empty. The problem $\exists x\,[x=x]$
has the unifier $\{x\mapsto X\}$ with $X$ a fresh logic variable. It has no solution, because there is
no closed term of type $\mathsf{i}$. Add a constant $a:\mathsf{i}$ and $\{x\mapsto a\}$ becomes a solution.

{{< /example >}}

{{< thm kind="kanren" note="miniKanren answers are unifiers" >}}

The third answer of `scope.scm` above, `((λ (α) α))` for $\exists x\,[x=x]$, is a
*unifier* in the sense of {{< xref "def:lambda-solution" "full" >}}. The reified `α` is a fresh logic
variable, not a closed witness. This is also λProlog's practice: answers may contain variables, and
leftover flex–flex constraints ({{< xref "sec:lambda-vocab" "full" >}}). An untyped miniKanren cannot see empty types
at all. Obtaining *solutions* would need an explicit generator of closed inhabitants of a type
over a signature, itself a proof-search relation. {{< xref "sec:lambda-undecidable" "full" >}} shows that the gap
between unifiers and solutions is exactly where undecidability lives.

{{< /thm >}}

## Example problems and their solutions {#sec:lambda-examples}

These examples [MN p. 110–111] are the core intuition pump of the chapter. Each one shows a way in
which higher-order unification differs from the first-order kind.

### Quantifier order changes the answers {#sec:lambda-order}

Let $g:\mathsf{i}\to\mathsf{i}\to\mathsf{i}$ be a constructor of $\mathsf{i}$.

- $\forall a\,\exists F\,[(F\,a)=(g\,a\,a)]$ has **four** solutions:
  $F\in\{\lambda x\,g\,a\,a,\ \lambda x\,g\,x\,a,\ \lambda x\,g\,a\,x,\ \lambda x\,g\,x\,x\}$.
- $\exists F\,\forall a\,[(F\,a)=(g\,a\,a)]$ has the **unique** solution $F=\lambda a\,g\,a\,a$.

*Walk-through.* $F:\mathsf{i}\to\mathsf{i}$ is closed, so $F=\lambda x\,b$ with $b$ built from $g$, $x$ and
whatever $F$ may use. The β-normal form of $F\,a$ is $b[a/x]$, and it must be $g\,a\,a$. So $b$ is
$g\,s_1\,s_2$ where each $s_i$ either *is* $a$ or *becomes* $a$ under the substitution, that is,
$s_i\in\{a,x\}$. In the first problem $a$ is to the left of $F$, so both choices are allowed for each
position: $2\times 2=4$. In the second, $F$ may not mention $a$, only $s_i=x$ remains, and there is one
solution. ({{< xref "sec:lambda-raising" "full" >}} reached the same count of four by raising.)

{{< thm kind="kanren" note="a first-order simulation of both prefixes" >}}

In this example $F$ is applied to a single argument and its body is first-order, so the problem can be
simulated in today's `(aux kanren micro)`. Represent $F$'s body as a first-order term in which `x` stands for the
bound variable, and relate a body to its instance $b[a/x]$ with a relation `inst°`. The
universal $a$ is the symbol `a`. The ∃F∀a prefix, “$F$ may not mention $a$”, is then the
constraint `(absent° 'a body)`. This is an illustration, not general higher-order unification (file
`order.scm`):

```scheme
(import (aux kanren micro) (aux base) (aux stream))
;; F = λx.body, body a first-order term over g, a and x = (dbi 0)
(define-record dbi n)
(set-record-printer! dbi (λ (r port) (display "x" port)))
(define x (make-dbi 0))
(define (show x) (display x) (newline))
;; (inst° body arg out): out = body[arg/x], the normal form of (F arg)
(define-relation (inst° body arg out)
  (cond°
    ((=° body x) (=° out arg))
    ((symbol° body) (=° out body))
    ((null° body) (null° out))
    ((fresh° (h t h* t*)
       (=° body (cons h t)) (=° out (cons h* t*))
       (inst° h arg h*) (inst° t arg t*)))))
;; ∀a ∃F [(F a) = (g a a)]: F's body may mention the constant a
(show (°->list/ground
        (fresh° (body) (inst° body 'a '(g a a)))))
;; ∃F ∀a [(F a) = (g a a)]: a comes after F, F's body must avoid it
(show (°->list/ground
        (fresh° (body) (absent° 'a body) (inst° body 'a '(g a a)))))
```

```text
((g x x) (g a x) (g x a) (g a a))
((g x x))
```

These are the book's four answers and its one answer. Two points carry over to the real design. First,
the scope check is a *constraint* on what a variable may contain, like `absent°`, and it is
attached at the moment the variable is created. Second, a relation that runs substitution
*backwards* (`inst°` with `out` known) is what imitation and projection do in Huet's
procedure ({{< xref "ch:hounif" "full" >}}): each `a` in the output is either imitated or projected from the
argument.

{{< /thm >}}

### Words over a two-letter alphabet {#sec:lambda-words}

Let the only constructors with target $\mathsf{i}$ be $u,v:\mathsf{i}\to\mathsf{i}$. Then $\mathsf{i}$ has no closed
terms, and the closed terms of type $\mathsf{i}\to\mathsf{i}$ are *words*: $\lambda w\,w$ is the empty word
$\varepsilon$, $\lambda w\,u\,w$ is “u”, and $\lambda w\,u\,(v\,(u\,w))$ is “uvu”. Function
composition is concatenation [MN p. 110]. Three problems, all with $F,G:\mathsf{i}\to\mathsf{i}$:

1. $\exists F\,\exists G\,[(\lambda w\,F\,(G\,w))=(\lambda w\,u\,(v\,(u\,w)))]$ has **four**
   solutions, the four ways of splitting uvu:
   $(F,G)\in\{(\mathrm{uvu},\varepsilon),(\mathrm{uv},\mathrm{u}),(\mathrm{u},\mathrm{vu}),(\varepsilon,\mathrm{uvu})\}$.
   Replacing the right-hand side by any other closed term asks for all ways of splitting that word.
2. $\exists F\,[(\lambda w\,u\,(F\,(u\,w)))=(\lambda w\,u\,(v\,(v\,(u\,w))))]$ has the **only**
   solution $F=\lambda w\,v\,(v\,w)$. The left-hand side is a *pattern* that checks whether a word
   starts and ends with u.
3. $\exists F\,[(\lambda w\,u\,(F\,w))=(\lambda w\,F\,(u\,w))]$ is the word equation
   $\mathrm{u}\cdot F=F\cdot\mathrm{u}$. Its solutions are **infinitely many**:
   $F\in\{\lambda w\,w,\ \lambda w\,u\,w,\ \lambda w\,u\,(u\,w),\dots\}$, that is, $\mathrm{u}^k$ for every
   $k\ge 0$. They are closed and pairwise distinct, so none is an instance of another: *there is
   no most general solution*.

{{< thm kind="kanren" note="words are lists, composition is append" >}}

Because $\mathsf{i}$ is empty, a closed term of type $\mathsf{i}\to\mathsf{i}$ *is* a word, and in this one case
higher-order unification becomes ordinary relational list programming (file `words.scm`):

```scheme
(import (aux kanren micro) (aux base) (aux stream))
;; closed terms of type i -> i over u, v : i -> i are words,
;; and composition is concatenation
(define-relation (append° r s rs)
  (cond°
    ((null° r) (=° s rs))
    ((fresh° (a d c) (cons° a d r) (cons° a c rs) (append° d s c)))))
(define (show x) (display x) (newline))
;; ∃F ∃G [(λw F (G w)) = (λw u (v (u w)))]
(show (μkanren-run (q -1 #t)
        (fresh° (F G) (append° F G '(u v u)) (=° q (list F G)))))
;; ∃F [(λw u (F (u w))) = (λw u (v (v (u w))))]
(show (μkanren-run (q -1 #t)
        (fresh° (uF) (append° '(u) q uF) (append° uF '(u) '(u v v u)))))
;; ∃F [(λw u (F w)) = (λw (F (u w)))]: five of infinitely many
(show (μkanren-run (q 5 #t)
        (fresh° (W) (append° '(u) q W) (append° q '(u) W))))
```

```text
((() (u v u)) ((u) (v u)) ((u v) (u)) ((u v u) ()))
((v v))
(() (u) (u u) (u u u) (u u u u))
```

The third query shows the right attitude toward problems without an mgu. A miniKanren does not need
a single answer: it returns a *stream* of them, and `take°` (here `μkanren-run` with
$n=5$) cuts the stream. This is the shape a general higher-order unifier in `(aux kanren micro)` must have
({{< xref "sec:lambda-undecidable" "full" >}}).

{{< /thm >}}

### Weak functionality {#sec:lambda-weak}

Let $\mathsf{i}$ have at least the constants $a,b,c,d:\mathsf{i}$. Then
$\exists F\,[(F\,a)=b\wedge(F\,c)=d]$ has **no solution**. The first equation is solved only by
$F=\lambda x\,b$: $F$ cannot produce $b$ by projecting its argument $a$, so it must be the constant
function. That $F$ fails the second equation [MN p. 110–111]. A function that maps $a\mapsto b$ and
$c\mapsto d$ exists as a set-theoretic object, but it is *not expressible* by these λ-terms, which
have no case analysis on constants. The book calls this “a relatively weak notion of
functionality”.

{{< thm kind="pitfall" note="what a first-order intuition gets wrong" >}}

- *Quantifier order is semantic*: $\forall a\,\exists F$ and $\exists F\,\forall a$ give four
  answers and one answer.
- *There may be several incomparable solutions* (four splittings of uvu), *or
  infinitely many with no mgu* (u·F = F·u). A unifier returning one substitution, as
  `μkanren-state-unify` does, cannot express this.
- *λ-terms are not arbitrary functions*: no case analysis, so $F\,a=b\wedge F\,c=d$ is
  unsolvable.

{{< /thm >}}

## Vocabulary for a unification procedure {#sec:lambda-vocab}

{{< xref "ch:hounif" "full" >}} presents Huet's procedure {{< cite "Huet1975" >}}. The book prepares it with some vocabulary
and a few structural observations [MN p. 111–113].

{{< definition note="Binder, head, arguments, body [MN p. 111]" label="def:lambda-head" >}}

Every β-normal term has the shape

$$
  \lambda x_1\dots\lambda x_n\,(h\;t_1\cdots t_p)\qquad(n,p\ge 0),
$$

where $h$ is a constant or a variable and every $t_i$ is β-normal. $x_1,\dots,x_n$ is the
*binder*, $h$ the *head*, $t_1,\dots,t_p$ the *arguments*, and $(h\,t_1\cdots t_p)$ the
*body*.

{{< /definition >}}

{{< definition note="βη-long normal form [MN p. 111]" label="def:lambda-long" >}}

A term is in *βη-long normal form* if it has the shape above, every $t_i$ is βη-long, and the body
has a non-functional type. For simply typed terms, that means a primitive type. Every β-normal form
can be η-expanded into an equal βη-long form.

{{< /definition >}}

{{< example note="η-expanding to long form [MN p. 111]" >}}

Let $f:(\mathsf{i}\to\mathsf{i})\to\mathsf{i}$. The term $f$ is β-normal but not long, since its body has
functional type. One η-expansion gives $\lambda w\,f\,w$ with $w:\mathsf{i}\to\mathsf{i}$. This is still not
long, because the argument $w$ has a non-primitive type. Expanding $w$ gives $\lambda w\,f\,(\lambda u\,w\,u)$
with $u:\mathsf{i}$, which is βη-long. Note that deciding when to stop requires knowing the *types*.

{{< /example >}}

{{< definition note="Rigid and flexible [MN p. 111–113]" label="def:lambda-rigid" >}}

In a problem over β-normal terms, an occurrence $\lambda\bar x\,(h\,t_1\cdots t_p)$ is *rigid* if
$h$ is ∀-bound in the prefix (constants included) or belongs to the binder $\bar x$. It is
*flexible* if $h$ is ∃-bound in the prefix. Equations are rigid–rigid, rigid–flexible,
flexible–rigid or flexible–flexible, and a problem is *flexible–flexible* if all of its equations
are.

{{< /definition >}}

The names are meant to suggest what substitution can do. Substitution never changes the head of a rigid
term: every instance has a β-normal form with the same head. It can change the head of a flexible term
[MN p. 112].

{{< paragraph "Observation 1: rigid heads must agree." />}} By α and η, two rigid terms of the same type can be
given the same binder: $\lambda\bar x\,(h\,t_1\cdots t_p)$ and $\lambda\bar x\,(k\,s_1\cdots s_q)$. Since
neither head can change, a unifier can exist only if $h$ and $k$ are the same symbol [MN p. 112]. With $F,G$
logic variables and $c,d$ constants, none of the following has a unifier:

$$
\begin{gathered}
  \{(\lambda x\,(d\,(c\,(F\,x))))=(\lambda x\,(c\,(d\,(G\,x))))\}\qquad
  \{(\lambda x\,(x\,(F\,x)))=(\lambda x\,(c\,(G\,x)))\}\\
  \{(\lambda x\,\lambda y\,(x\,(F\,x\,y)))=(\lambda x\,\lambda y\,(y\,(G\,x\,y)))\}
\end{gathered}
$$

The first one, written precisely, is

$$
\forall c\,\forall d\,\exists F\,\exists G\,[\lambda x\,(d\,(c\,(F\,x)))=\lambda x\,(c\,(d\,(G\,x)))].
$$

Note that in the second and third problems one of the heads is a *bound* variable, which counts as
rigid.

{{< paragraph "Observation 2: substitution cannot create captured occurrences." />}} If a binder variable has
no free occurrence in the body of a β-normal form, it has none in any instance either, because
substitution avoids capture. So

$$
  \{(\lambda x\,\lambda y\,x\,(F\,x\,y))=(\lambda x\,\lambda y\,G\,y\,y)\}
$$

has no unifier [MN p. 112–113]. Every instance of the left side has head $x$. No instance of the right
side can contain the bound $x$: $G$ may be instantiated with a term containing a *free* $x$, but
that is a different $x$.

{{< paragraph "Observation 3: flexible terms are limited only in their use of the binder." />}} A flexible term
can become almost any term of its type, *except* in how it uses the binder variables. For
instance, $\lambda x\,\lambda y\,F\,(f\,x\,(G\,x))$ can become any $\lambda x\,\lambda y\,t$ with $x,y$ not
free in $t$: take $F:=\lambda z\,t$, which throws its argument away. Some instances also contain $x$,
such as $\lambda x\,\lambda y\,(f\,x\,x)$, obtained with $F:=\lambda z\,z$ and $G:=\lambda z\,z$. But no
instance contains $y$ [MN p. 113], because $y$ is passed to neither $F$ nor $G$, and by Observation 2
substitution cannot introduce it.

{{< paragraph "Observation 4: a flex–flex pair." />}} Unify $\lambda x\,\lambda y\,G\,x$ with
$\lambda x\,\lambda y\,H\,y$. Instances of the first ignore $y$, and instances of the second ignore $x$, so a
common instance is $\lambda x\,\lambda y\,t$ with neither variable free in $t$. The “most general”
unifier, derived in {{< xref "ch:hounif" "full" >}}, is $G:=\lambda w\,T$ and $H:=\lambda w\,T$, with $T$ a new variable
[MN p. 113]. (Pattern unification calls this step *pruning*, {{< xref "ch:hounif" "full" >}}.)

{{< thm kind="tutorial" note="classifying heads in practice" >}}

Take the prefix $\forall c\,\exists F\,\exists G$ and three occurrences:

| term | head | status |
|---|---|---|
| $\lambda x\,(c\,(F\,x))$ | $c$, ∀-bound | rigid: every instance starts with $c$ |
| $\lambda x\,(x\,(F\,x))$ | $x$, in the binder | rigid: every instance starts with the bound $x$ |
| $\lambda x\,(F\,(c\,x))$ | $F$, ∃-bound | flexible: $F:=\lambda z\,z$ makes the head $c$ |

A rigid–rigid equation either fails immediately or decomposes into equations between arguments
({{< xref "ch:hounif" "full" >}}). A flex–rigid equation is where the search branches (imitate the rigid head, or
project an argument). A flex–flex equation always has a unifier, as in Observation 4, so Huet's
procedure *postpones* it ({{< xref "ch:hounif" "full" >}}). It need not have a *solution*, as
{{< xref "sec:lambda-undecidable" "full" >}} shows.

{{< /thm >}}

{{< thm kind="kanren" note="what the vocabulary means for the unifier" >}}

`(aux kanren micro)`'s `=°` already performs “rigid–rigid”: two records or pairs with different
constructors fail at once, and the same constructor decomposes slot-wise. A de Bruijn representation
whose application node exposes head and arguments, as in {{< xref "def:lambda-head" "full" >}}, makes Observation 1
a constructor clash. Bound-variable heads (`dbi` records) are rigid automatically. Everything about
*flexible* heads is new: the unifier must recognise a logic variable in head position, normalise
after binding it, and either solve the equation deterministically (patterns, {{< xref "ch:lambdatree" "full" >}}) or
branch and delay it. Delayed flex–flex equations need a store in the state, next to the disequality
store, and {{< xref "ch:design" "full" >}} proposes one.

{{< /thm >}}

## Undecidability {#sec:lambda-undecidable}

Derivability from *fohc* programs is already undecidable, and so is unifiability of typed λ-terms
modulo λ-conversion [MN p. 113]. The book proves the second fact by two reductions. It also stresses that
the specifications of later chapters produce “much tamer” problems.

### The Post correspondence problem {#sec:lambda-pcp}

{{< definition note="PCP [MN p. 114]" >}}

Given $n\ge 1$ and two lists $s_1,\dots,s_n$ and $t_1,\dots,t_n$ of words over $\{u,v\}$, decide whether
there is a *non-empty* sequence $i_1,\dots,i_k$ with $1\le i_j\le n$ such that
$s_{i_1}\cdots s_{i_k}=t_{i_1}\cdots t_{i_k}$. This problem is undecidable.

{{< /definition >}}

Encode a word $r=r_1\cdots r_m$ as $\hat r=\lambda w\,(r_1\,(\cdots(r_m\,w)\cdots))$, as in
{{< xref "sec:lambda-words" "full" >}}. Concatenation is then $\lambda w\,(\hat r\,(\hat q\,w))$. Take a sort $\mathsf{i}$
*with no constructors*, and introduce $u,v:\mathsf{i}\to\mathsf{i}$ by universal quantifiers
[MN p. 114]:

$$
  \exists F\,\exists G\,\forall u\,\forall v\,
  [\,(F\,\hat s_1\cdots\hat s_n)=(F\,\hat t_1\cdots\hat t_n)\;\wedge\;(F\,u\cdots u)=\lambda w\,(u\,(G\,u\,w))\,],
$$

with $G:(\mathsf{i}\to\mathsf{i})\to\mathsf{i}\to\mathsf{i}$. For the lists $\mathrm{uv},\mathrm{u}$ and
$\mathrm{u},\mathrm{vu}$ [MN p. 114]:

$$
\begin{aligned}
  \exists F\,\exists G\,\forall u\,\forall v\,
  [\,&(F\,(\lambda w\,u\,(v\,w))\,u)=(F\,u\,(\lambda w\,v\,(u\,w)))\\
  {}\wedge{}&(F\,u\,u)=\lambda w\,(u\,(G\,u\,w))\,],
\end{aligned}
$$

where $F$ has the second-order type $(\mathsf{i}\to\mathsf{i})\to(\mathsf{i}\to\mathsf{i})\to\mathsf{i}\to\mathsf{i}$.

{{< thm kind="tutorial" note="why the encoding is correct" >}}

**Read the prefix.** $F$ and $G$ come *before* $\forall u\,\forall v$, so they may not mention
$u$ or $v$. They can only rearrange their arguments. $\mathsf{i}$ has no constructors, so a closed $F$
must be $\lambda x_1\dots\lambda x_n\,\lambda w\,d$ with $d:\mathsf{i}$ built only from $x_1,\dots,x_n,w$.
The only possible shape is $d=x_{i_1}(\cdots(x_{i_k}\,w)\cdots)$ with $k\ge 0$ [MN p. 114].

**Read off the index sequence.** $F\,\hat s_1\cdots\hat s_n$ normalises to the word
$s_{i_1}\cdots s_{i_k}$, and the right side to $t_{i_1}\cdots t_{i_k}$. So the first equation says
exactly that $i_1,\dots,i_k$ solves the PCP, except in the degenerate case $k=0$, where both sides are
$\lambda w\,w$.

**Exclude $k=0$.** The second equation says that $F\,u\cdots u$ starts with $u$, which forces
$k\ge 1$. In the other direction, a PCP solution gives a unification solution directly
[MN p. 114–115]. The argument extends to *unifiers* and to types $\mathsf{i}$ with constructors
[MN p. 115].

**Check the instance.** For $\mathrm{uv},\mathrm{u}$ / $\mathrm{u},\mathrm{vu}$, the sequence
$1,2$ works: $\mathrm{uv}\cdot\mathrm{u}=\mathrm{u}\cdot\mathrm{vu}=\mathrm{uvu}$. This suggests
$F=\lambda x_1\,\lambda x_2\,\lambda w\,x_1\,(x_2\,w)$ and $G=\lambda y\,\lambda w\,y\,w$. $G$ may not mention
$u$ and has to obtain it from its argument. The book does not print this solution. The normaliser of
{{< xref "sec:lambda-normal" "full" >}}, with $u,v$ as free symbols, confirms both equations, and also the Diophantine
gadget of the next subsection (file `checks.scm`):

```scheme
(include "norm-core.scm")
(define (same? s t) (equal? (nf (->db s '())) (nf (->db t '()))))
(define (show . xs) (display xs) (newline))
;; PCP instance uv,u / u,vu; u and v are free symbols
(define F '(λ (x1 x2 w) (x1 (x2 w))))
(define G '(λ (y w) (y w)))
(show 'pcp (same? `(,F (λ (w) (u (v w))) u) `(,F u (λ (w) (v (u w)))))
           (same? `(,F u u) `(λ (w) (u (,G u w)))))
;; gadget for x = 1: λf λx N f (N f x) = λf λx N f (f x)
(define (numeral n)
  `(λ (f x) ,(let loop ((k n)) (if (= k 0) 'x `(f ,(loop (- k 1)))))))
(define (gadget N)
  (same? `(λ (f x) (,N f (,N f x))) `(λ (f x) (,N f (f x)))))
(show 'numerals-0..3 (map (lambda (n) (gadget (numeral n))) '(0 1 2 3)))
(show 'λf.λx.U (gadget '(λ (f x) U)))
```

```text
(pcp #t #t)
(numerals-0..3 (#f #t #f #f))
(λf.λx.U #t)
```

{{< /thm >}}

Historically, Huet {{< cite "Huet1973" >}} gave the PCP reduction, which shows that *third-order*
unification is undecidable [MN p. 116].

### Hilbert's tenth problem {#sec:lambda-hilbert}

Hilbert's tenth problem asks for an algorithm that decides whether a system of Diophantine equations
(variables, numerals, $+$, $\times$ over $\mathbb N$) has a solution. No such algorithm exists
[MN p. 115]. It is enough to treat equations of the forms $x=1$, $x+y=z$ and $x\times y=z$. Take a sort
$\mathsf{i}$ without constructors, so that the closed terms of $(\mathsf{i}\to\mathsf{i})\to\mathsf{i}\to\mathsf{i}$ are
exactly the Church numerals $\ulcorner n\urcorner$, and give every existential this type. Then
[MN p. 115]:

1. The flex–flex problem $\exists N\,[(\lambda f\,\lambda x\,N\,f\,(N\,f\,x))=(\lambda f\,\lambda x\,(N\,f\,(f\,x)))]$
   has the unique solution $N=\ulcorner 1\urcorner$. With $N=\ulcorner n\urcorner$ the sides are
   $f^{2n}x$ and $f^{n+1}x$, so $2n=n+1$.
2. The flex–flex problem $\exists M\,\exists N\,\exists P\,[(\lambda f\,\lambda x\,N\,f\,(M\,f\,x))=(\lambda f\,\lambda x\,P\,f\,x)]$
   has the solution $\{(N,r),(M,s),(P,t)\}$ iff $r=\ulcorner n\urcorner$, $s=\ulcorner m\urcorner$ and
   $t=\ulcorner n+m\urcorner$ for some $n,m\ge 0$.
3. The flex–flex problem $\exists M\,\exists N\,\exists P\,[(\lambda f\,\lambda x\,N\,(M\,f)\,x)=(\lambda f\,\lambda x\,P\,f\,x)]$
   has the solution $\{(N,r),(M,s),(P,t)\}$ iff $r=\ulcorner n\urcorner$, $s=\ulcorner m\urcorner$ and
   $t=\ulcorner n\times m\urcorner$.

{{< remark note="An erratum in the addition gadget" >}}

The book prints the left side of item 2 as $\lambda f\,\lambda x\,(N\,f)\,(M\,f)\,x$ [MN p. 115]. This parses
as $((N\,f)\,(M\,f))\,x$, which is ill-typed, since $N\,f:\mathsf{i}\to\mathsf{i}$ is applied to
$M\,f:\mathsf{i}\to\mathsf{i}$. The intended term is the addition combinator of {{< xref "sec:lambda-church" "full" >}},
$\lambda f\,\lambda x\,N\,f\,(M\,f\,x)$, and that is the term shown above.

{{< /remark >}}

{{< theorem note="[MN p. 116]" label="thm:lambda-hilbert" >}}

A system of such equations becomes a flex–flex problem with one existential variable per
$\mathbb N$-variable and one equation per equation. The problem has a *solution* iff the system has
a solution in $\mathbb N$. The variables have order at most 2, so the problem is third-order, and the
construction extends to arbitrary Diophantine equations. Hence **it is undecidable whether a
third-order flex–flex problem has a solution.**

{{< /theorem >}}

{{< paragraph "Unifiers versus solutions, once more." />}} The encoding *always* has a unifier: pick a new
variable $U:\mathsf{i}$ and set every existential to $\lambda f\,\lambda x\,U$. Both sides of every gadget then
normalise to $\lambda f\,\lambda x\,U$. This term is not closed, so it is not a solution [MN p. 116]. The run
above confirms both facts for gadget 1. Among $\ulcorner 0\urcorner,\dots,\ulcorner 3\urcorner$ only
$\ulcorner 1\urcorner$ works, and $\lambda f\,\lambda x\,U$ works too. So the undecidable question concerns
*solutions*. Asking only for unifiers, a flex–flex problem is trivially unifiable, and this is why
Huet's procedure can leave flex–flex pairs for last. In the bibliographic notes [MN p. 116–117] the book
credits this reduction to Miller {{< cite "Miller1992" >}}. It differs from Goldfarb's {{< cite "Goldfarb1981" >}}, which
already shows that *second-order* unification, for unifiers, is undecidable.

{{< thm kind="kanren" note="undecidability and the search" >}}

Since unification is undecidable, no complete procedure terminates on every input. A complete
higher-order unifier is a *semi-decision procedure*: a search, some of whose branches never
finish. In a miniKanren this is a familiar situation. Such a unifier would be a *goal* that produces a
stream of unifiers. Huet's branching steps would become disjunctions, and `(aux kanren micro)`'s *interleaving*
`orª` would explore them fairly, which a depth-first exploration does not. Flex–flex pairs, which always
have unifiers, would be left in a constraint store and reified with the answer, which then is a unifier and
not necessarily a solution. The proposal keeps only the deterministic part: pattern problems are solved by
one `=°`, and non-patterns, flex–flex pairs included, wait in a store and are reported
({{< xref "sec:module-wake" "full" >}}). Huet's branching is left to an optional search over that store, which needs
types ({{< xref "sec:roadmap-later-huet" "full" >}}).

{{< /thm >}}

{{< remark note="Polymorphism" >}}

All the formal results of the book's chapter concern *simply typed* terms. Type variables are
allowed for convenience, for instance one declaration for `pi`, but *unification does not
instantiate type variables*: they behave like sorts, so the simply typed results still apply
[MN p. 117].

{{< /remark >}}

## Summary {#sec:lambda-summary}

- Terms are simply typed λ-terms (Figure 4.1). Formulas are terms of type $\mathsf{o}$, the quantifiers
  are constants $\forall,\exists:(A\to\mathsf{o})\to\mathsf{o}$ applied to abstractions, and λ is the
  *only* binder.
- The equality of the logic is λ-conversion (α, β, η). Bound names are unobservable, substitution
  avoids capture, and equality ignores logical equivalences.
- Every term has a λ-normal form, unique up to α, so equality is decidable. β is powerful (Church
  numerals) and normal forms can be huge ($2^{2^n}$ in the book's series, see the erratum).
  Practical programs avoid this through built-in data, order-0 binders and $L_\lambda$.
- A unification problem is a quantified formula $Q_1x_1\dots Q_nx_n\,[\bigwedge t_j=s_j]$.
  *An existential may use only what is quantified to its left.* `pi` and λ both introduce
  universals, which is why `pi y\ X = y` and `(y\ X) = (y\ y)` fail.
- *Raising* ($\forall y\,\exists x\,G\rightsquigarrow\exists h\,\forall y\,G[(h\,y)/x]$) is an
  exact equivalence that brings any prefix to ∀∃∀ or ∃∀, at the cost of higher-order types.
  Skolemization is its dual but does not preserve unifiers well.
- A *unifier* may leave free variables, while a *solution* uses only the outer universals.
  Only solutions give proofs, and empty types make the difference real. miniKanren answers are
  unifiers.
- Higher-order unification has several, infinitely many, or no solutions, and no mgu in general.
  Quantifier order changes the count (4 versus 1), and λ-terms cannot do case analysis.
- Vocabulary for {{< xref "ch:hounif" "full" >}}: binder, head, arguments, body; βη-long form; rigid and
  flexible terms; rigid heads must agree; vacuous binders stay vacuous; flex–flex pairs always
  have unifiers.
- Unifiability is undecidable (PCP, third order), and so is the existence of solutions of
  third-order flex–flex problems (Hilbert's tenth problem). Hence a miniKanren higher-order unifier
  must be a goal producing a fair stream of unifiers, with flex–flex pairs postponed.
