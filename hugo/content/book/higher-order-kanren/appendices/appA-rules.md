---
title: "Reference card: rules and algorithms"
weight: 10
matter: "appendix"
label: "app:rules"
math: true
draft: false
---

This appendix lists the formal rules used in the document, each with the page where its source states it; {{< xref "ch:horn" "full" >}}, {{< xref "ch:hh" "full" >}}, {{< xref "ch:lambda" "full" >}}, {{< xref "ch:hoprog" "full" >}} and {{< xref "ch:hounif" "full" >}} explain them.
Page references [MN p. n] use the printed page numbers of{{< cite "MillerNadathur2012" >}}; papers are cited with their own page numbers.

## λProlog concrete syntax and its logical reading {#sec:rules-syntax}

{{< xref "tab:rules-syntax" "full" >}} maps every λProlog construct used in the document to the logical formula it denotes.

{{< table type="fullwidth" label="tab:rules-syntax" caption="λProlog syntax and logic." >}}

| λProlog | logic | notes |
|---------|-------|-------|
| `true` | $\top$ | type $\mathsf{o}$ [MN p. 35] |
| `G1, G2` | $G_1\wedge G_2$ | infix, left assoc.; joins goals [MN p. 35,47–48] |
| `D1 & D2` | $D_1\wedge D_2$ | infix, right assoc.; joins clauses [MN p. 35,47–48] |
| `G1 ; G2` | $G_1\vee G_2$ | infix, left assoc. [MN p. 35] |
| `D => G` | $D\supset G$ | infix, right assoc.; implication in goals [MN p. 35,79] |
| `A :- G` | $G\supset A$ | infix, non-assoc.; “is implied by”, used in clauses [MN p. 35,47–48] |
| `pi x\ B`, `pi (x:T)\ B` | $\forall x\,B$, $\forall_\tau x\,B$ | $\forall:(A\to\mathsf{o})\to\mathsf{o}$ applied to $\lambda x.\, B$ [MN p. 36–37,99] |
| `sigma x\ B` | $\exists x\,B$ | $\exists:(A\to\mathsf{o})\to\mathsf{o}$ applied to $\lambda x.\, B$ [MN p. 36–37,99] |
| `x\ t`, `(x:T)\ t` | $\lambda x.\, t$, $\lambda(x{:}\tau)\,t$ | body extends as far right as possible [MN p. 97] |
| `t1 t2` | $(t_1\,t_2)$ | application, left assoc., binds tightest [MN p. 97] |
| `X`, `L1` (free, uppercase) | $\forall$ at clause top; $\exists$ in a query | implicit quantification [MN p. 43,46–47] |
| `_` | a fresh variable per occurrence | anonymous, $\forall$ over the clause [MN p. 46–47] |
| `X = Y` | $X = Y$ | built-in equality, solved by unification [MN p. 106,287] |
| `false` (user constant) | $\bot$ of minimal logic | no ex falso for it; $\neg B$ is $B\supset\bot$ [MN p. 89–90] |
| `A -> B` (in types) | $\tau\to\sigma$ | right assoc. [MN p. 12–13] |
| `o` | $\mathsf{o}$ | the type of propositions [MN p. 34–35] |
| `kind c type -> type.` | a type constructor of arity 1 | kind declaration [MN p. 11–12] |
| `type c T.` | $c:\tau\in\Sigma$ | constant declaration [MN p. 47] |

{{< /table >}}

Binding strength, tightest first: application $>$ `=>` $>$ `&` $>$ `,` $>$ `;` $>$ `:-` [MN p. 35]; the scope of `x\ ` extends as far right as possible [MN p. 37,97].

{{< thm kind="pitfall" note="precedence" >}}

`D => G1, G2` parses as `(D => G1), G2`, so a hypothesis meant for a whole conjunction needs parentheses [MN p. 35].

{{< /thm >}}

## Goal and clause grammars {#sec:rules-grammars}

The four languages share one top-level shape and differ in which connectives goals may contain and in what an atom may be ({{< xref "tab:rules-grammars" "full" >}}).

{{< table label="tab:rules-grammars" >}}

| language | grammar | source |
|----------|---------|--------|
| *fohc* | $G ::= \top \mid A \mid G\wedge G \mid G\vee G \mid \exists_\tau x\,G$ | [MN p. 43] |
| | $D ::= A \mid G\supset D \mid D\wedge D \mid \forall_\tau x\,D$ | |
| *fohh* | $G ::= \top \mid A \mid G\wedge G \mid G\vee G \mid \exists_\tau x\,G \mid D\supset G \mid \forall_\tau x\,G$ | [MN p. 75] |
| | $D ::= A \mid G\supset D \mid D\wedge D \mid \forall_\tau x\,D$ | |
| *hohc* | as *fohc*, with $A\in\mathcal H_1^\Sigma$ in goals and heads $A_r\in\mathcal H_1^\Sigma$ | [MN p. 122–123] |
| *hohh* | as *fohh*, with $A\in\mathcal H_2^\Sigma$ in goals and heads $A_r\in\mathcal H_2^\Sigma$ | [MN p. 124] |
| $\textit{hohh}^+$ | *hohh*, plus atomic heads whose head is a variable bound by an essentially universal quantifier that has the clause in its scope | [MN p. 125] |

Goal formulas $G$ and program clauses $D$. $A$: atom; $A_r$: rigid atom.

{{< /table >}}

{{< definition note="Herbrand universes [MN p. 122]" label="def:rules-herbrand" >}}

$\mathcal H_1^\Sigma$ is the set of (possibly open) λ-normal terms over $\Sigma$ that contain neither $\forall$ nor $\supset$; $\mathcal H_2^\Sigma$ is the set of those that do not contain $\supset$.

{{< /definition >}}

{{< definition note="rigid and flexible atoms [MN p. 119]" label="def:rules-rigidatom" >}}

An atom is *flexible* if the head $h$ of its λ-normal form $(h\,t_1\dots t_n)$ is a variable, and *rigid* if $h$ is a non-logical constant.

{{< /definition >}}

{{< definition note="polarity; hereditary Harrop [MN p. 76]" label="def:rules-polarity" >}}

$B$ is positive in $B$; a positive (negative) occurrence in $B$ stays positive (negative) in $B\wedge B'$, $B'\wedge B$, $B\vee B'$, $B'\vee B$, $B'\supset B$, $\forall x\,B$, $\exists x\,B$, and becomes negative (positive) in $B\supset B'$.
A hereditary Harrop formula is one in which no positive subformula occurrence is a disjunction or an existential quantification.

{{< /definition >}}

{{< definition note="essentially universal / existential [MN p. 205]" label="def:rules-essential" >}}

In a goal, a bound-variable occurrence is *essentially universal* if it is bound by a positive $\forall$, a negative $\exists$ or a term-level $\lambda$, and *essentially existential* otherwise; in a clause the classification is dual (negative $\forall$, positive $\exists$ or $\lambda$ are essentially universal).

{{< /definition >}}

{{< definition note="Lλ [MN p. 205–206,220]" label="def:rules-llambda" >}}

A goal or clause $B$ is in $L_\lambda$ if all quantification in $B$ is over non-predicate types and every subterm $(x\,t_1\dots t_n)$ of $B$ with $x$ essentially existential has $t_1,\dots,t_n$ distinct essentially universal variables bound within the scope of $x$.

{{< /definition >}}

## Uniform proofs {#sec:rules-uniform}

A sequent $\Sigma;\mathcal{P}\longrightarrow G$ says that $G$ is provable from program $\mathcal{P}$ over signature $\Sigma$; $\Sigma;\mathcal{P}\xrightarrow{\;D\;}A$ says that $A$ is proved by backchaining on the clause $D$ [MN p. 39,45].
Read bottom-up, the right rules (goal reduction) and the left rules (backchaining) are the two phases of a *uniform*, i.e. goal-directed, proof; a logic in which such proofs are complete is an *abstract logic programming language* [MN p. 73].

{{< thm kind="rules" label="fig:rules-right" note="Right rules" >}}

$$\dfrac{}{\Sigma;\mathcal{P}\longrightarrow\top}\;\text{true}
\qquad
\dfrac{\Sigma;\mathcal{P}\longrightarrow B_1 \qquad \Sigma;\mathcal{P}\longrightarrow B_2}{\Sigma;\mathcal{P}\longrightarrow B_1\wedge B_2}\;\text{and}
\qquad
\dfrac{\Sigma;\mathcal{P}\longrightarrow B_i}{\Sigma;\mathcal{P}\longrightarrow B_1\vee B_2}\;\text{or}\ (i=1,2)$$

$$\dfrac{\Sigma;\mathcal{P}\longrightarrow B[t/x] \qquad \Sigma;\emptyset\Vdash t:\tau}{\Sigma;\mathcal{P}\longrightarrow \exists_\tau x\,B}\;\text{instan}
\qquad
\dfrac{\Sigma;\mathcal{P},B_1\longrightarrow B_2}{\Sigma;\mathcal{P}\longrightarrow B_1\supset B_2}\;\text{augment}$$

$$\dfrac{c{:}\tau,\Sigma;\mathcal{P}\longrightarrow B[c/x]}{\Sigma;\mathcal{P}\longrightarrow \forall_\tau x\,B}\;\text{generic}\ (c\notin\Sigma)$$

Right rules (search semantics of the connectives) [MN p. 39–40]. In the book they are $\top R$, $\wedge R$, $\vee R$, $\exists R$, $\supset R$, $\forall R$; $\mathcal{P},B$ is $\mathcal{P}\cup\{B\}$.

{{< /thm >}}

{{< thm kind="rules" label="fig:rules-left" note="Backchaining (left) rules" >}}

$$\dfrac{\Sigma;\mathcal{P}\xrightarrow{\;D\;}A}{\Sigma;\mathcal{P}\longrightarrow A}\;\text{decide}\ (D\in\mathcal{P})
\qquad
\dfrac{}{\Sigma;\mathcal{P}\xrightarrow{\;A\;}A}\;\text{initial}
\qquad
\dfrac{\Sigma;\mathcal{P}\xrightarrow{\;D\;}A \qquad \Sigma;\mathcal{P}\longrightarrow G}{\Sigma;\mathcal{P}\xrightarrow{\;G\supset D\;}A}\;{\supset}L$$

$$\dfrac{\Sigma;\mathcal{P}\xrightarrow{\;D_i\;}A}{\Sigma;\mathcal{P}\xrightarrow{\;D_1\wedge D_2\;}A}\;{\wedge}L\ (i=1,2)
\qquad
\dfrac{\Sigma;\mathcal{P}\xrightarrow{\;D[t/x]\;}A \qquad \Sigma;\emptyset\Vdash t:\tau}{\Sigma;\mathcal{P}\xrightarrow{\;\forall_\tau x\,D\;}A}\;{\forall}L$$

$$\dfrac{\Sigma;\mathcal{P}\longrightarrow A_1\theta \qquad \cdots \qquad \Sigma;\mathcal{P}\longrightarrow A_n\theta}{\Sigma;\mathcal{P}\xrightarrow{\;\forall\bar x\,(A_1\wedge\dots\wedge A_n\supset A_0)\;}A}\;\text{backchain}$$

$$\text{($\theta$ maps each $x_i$ to a $\Sigma$-term of type $\tau_i$, and $A=A_0\theta$)}$$

Backchaining (left) rules [MN p. 45]; {{< sc "backchain" />}} is the compiled form for Prolog-shaped clauses [MN p. 45].

{{< /thm >}}

{{< definition note="O-proof [MN p. 45,77]" label="def:rules-oproof" >}}

A derivation built from the typing rules of terms and the rules of {{< xref "fig:rules-right" "full" >}} and {{< xref "fig:rules-left" "full" >}}.

{{< /definition >}}

{{< paragraph "Logic-variable versions [MN p. 61]." />}} {{< sc "instan" />}} and $\forall L$ replace the guessed $t$ by a new logic variable $X$ with $\Sigma;\emptyset\Vdash X:\tau$, and {{< sc "initial" />}} becomes $\Sigma;\mathcal{P}\xrightarrow{\;A'\;}A$ provided $A$ and $A'$ unify, the unifier being applied to the whole derivation built so far.

{{< paragraph "Higher-order versions [MN p. 123–124]." />}} (i) Formulas are taken in λ-normal form when matched against a rule; (ii) {{< sc "initial" />}} requires $A'$ and $A$ to be α-convertible; (iii) the term $t$ of {{< sc "instan" />}} and $\forall L$ is a λ-term with $\Sigma;\emptyset\Vdash t:\tau$ and $t\in\mathcal H_1^\Sigma$ (*hohc*) or $t\in\mathcal H_2^\Sigma$ for the current $\Sigma$ (*hohh*).

{{< paragraph >}}Backchaining by elaboration{{< cite keys="Miller1991" note="p. 9" >}}.{{< /paragraph >}}
With $\langle\emptyset,D\rangle\in|\Gamma|_\Sigma$ for $D\in\Gamma$, conjunctions split, $\langle\Delta,G\supset D\rangle\mapsto\langle\Delta\cup\{G\},D\rangle$ and $\langle\Delta,\forall x\,D\rangle\mapsto\langle\Delta,\lambda\mathrm{norm}(D[t/x])\rangle$:

$$\dfrac{\{\Sigma;\Gamma\longrightarrow G\}_{G\in\Delta}}{\Sigma;\Gamma\longrightarrow A}\;\text{bc}\ (A\text{ atomic},\ \langle\Delta,A\rangle\in|\Gamma|_\Sigma)$$

{{< paragraph "Search conventions of λProlog [MN p. 60,78]." />}} Conjunctive goals left to right; the left disjunct of a goal and the left conjunct of a clause first; clauses tried in program order (the program is a list); {{< sc "augment" />}} adds its clauses at the *front*; signature and program grow and shrink in a stack discipline.

{{< paragraph "Flexible goals [MN p. 134]." />}} A goal $(P\,t_1\dots t_n)$ with $P$ unbound can be (1) suspended until rigid, and if only flexible goals remain each head is bound to $\lambda x_1\dots\lambda x_n\,\top$ (complete for intuitionistic higher-order logic); (2) bound eagerly to $\lambda x_1\dots\lambda x_n\,\top$; or (3) reported as an error; (2) and (3) are incomplete, yet experience favours (3), since a flexible goal is usually a programming mistake such as a capitalised predicate name.

{{< table label="tab:rules-completeness" caption="What O-proofs are complete for." >}}

| language | $\Sigma;\mathcal{P}\longrightarrow G$ has an O-proof iff it is provable in | source |
|----------|-----------------------------------------------------------------------------|--------|
| *fohc* | classical logic, iff intuitionistic logic | [MN p. 45,62] |
| *fohh* | minimal logic, equivalently intuitionistic logic (classical logic is not sound for this operational semantics) | [MN p. 89,91] |
| *hohc* | classical, equivalently intuitionistic, Simple Theory of Types without extensionality, infinity and choice | [MN p. 124,148] |
| *hohh* | higher-order intuitionistic logic | [MN p. 124] |

{{< /table >}}

{{< proposition note="flatness of *fohc* [MN p. 46]" label="prop:rules-flat" >}}

Every sequent in an O-proof of an *fohc* sequent $\Sigma;\mathcal{P}\longrightarrow G$ has the form $\Sigma;\mathcal{P}\longrightarrow G'$ or $\Sigma;\mathcal{P}\xrightarrow{\;D\;}A$: signature and program never change.

{{< /proposition >}}

{{< thm kind="kanren" note="which rules a miniKanren already has" >}}

`(aux kanren micro)` has goals for {{< sc "true" />}} (`✓°`), {{< sc "and" />}} (`and°`), {{< sc "or" />}} (`or°`) and logic-variable {{< sc "instan" />}} (`fresh°`); a relation defined as a Scheme procedure plays the role of {{< sc "decide" />}}/{{< sc "backchain" />}}, and its unifier is the first-order one of {{< xref "fig:rules-fo" "full" >}}, occurs check included.
Two differences matter: `or°` interleaves its branches instead of following the depth-first order above, and {{< sc "augment" />}} and {{< sc "generic" />}} have no counterpart, so `(aux kanren micro)` covers *fohc* but not *fohh*; see {{< xref "ch:design" "full" >}}.

{{< /thm >}}

## Typed λ-terms {#sec:rules-typing}

The typing judgement $\Sigma;\Gamma\Vdash t:\tau$ assigns types to λ-terms; quantifiers need no rule of their own because they are constants applied to abstractions [MN p. 98–99].

{{< thm kind="rules" label="fig:rules-typing" note="Typing rules" >}}

$$\dfrac{c:\sigma\in\Sigma}{\Sigma;\Gamma\Vdash c:\tau}\;(\tau\triangleleft\sigma)
\qquad
\dfrac{x:\tau\in\Gamma}{\Sigma;\Gamma\Vdash x:\tau}
\qquad
\dfrac{\Sigma;\Gamma\Vdash g:\tau_1\to\tau_2 \qquad \Sigma;\Gamma\Vdash t:\tau_1}{\Sigma;\Gamma\Vdash (g\,t):\tau_2}$$

$$\dfrac{\Sigma;\Gamma,x:\tau\Vdash t:\sigma}{\Sigma;\Gamma\Vdash \lambda(x{:}\tau)\,t:\tau\to\sigma}\;(\dagger)
\qquad
\dfrac{\Sigma;\Gamma\Vdash B:\tau}{\Sigma;\Gamma\Vdash C:\tau}\;(\ddagger)$$

Typing rules [MN p. 98]. $\tau\triangleleft\sigma$: $\tau$ is an instance of $\sigma$; ($\dagger$) $x$ not declared in $\Sigma$ or $\Gamma$; ($\ddagger$) $B$ and $C$ differ only in bound-variable names.

{{< /thm >}}

{{< definition note="order of a type [MN p. 13]" label="def:rules-order" >}}

$\mathrm{ord}(\tau)=0$ if $\tau$ is non-functional; $\mathrm{ord}(\tau_1\to\tau_2)=\max(\mathrm{ord}(\tau_1)+1,\mathrm{ord}(\tau_2))$.

{{< /definition >}}

## λ-conversion and normal forms {#sec:rules-conversion}

λ-conversion is the equality of the logic, and every typed term has a unique normal form, so equality is decidable [MN p. 101–102].

{{< definition note="free for; substitution [MN p. 85,100]" label="def:rules-freefor" >}}

$t$ is *free for* $x$ in $s$ if no free occurrence of $x$ in $s$ is in the scope of an abstraction (or quantifier) binding a variable free in $t$.
$s[t/x]$ replaces the free occurrences of $x$ in $s$ by $t$, after α-renaming $s$ so that $t$ is free for $x$ (capture-avoiding substitution) [MN p. 101].

{{< /definition >}}

{{< table label="tab:rules-conv" caption="Rewrite rules on subterms [MN p. 100–101]." >}}

| rule | redex $\Rightarrow$ contractum | proviso |
|------|--------------------------------|---------|
| α-rewriting | $\lambda x.\, s \Rightarrow \lambda y.\, s[y/x]$ | $y$ free for $x$ in $s$, $y$ not free in $s$ |
| β-contraction | $(\lambda x.\, s)\,t \Rightarrow s[t/x]$ | none (capture-avoiding $s[t/x]$) |
| η-contraction | $\lambda x.\, (s\,x) \Rightarrow s$ | $x$ not free in $s$ |
| $\beta_0$ [MN p. 206] | $(\lambda x.\, s)\,x \Rightarrow s$; up to α: $(\lambda y.\, s)\,x\Rightarrow s[x/y]$ | (second form) $x$ not free in $\lambda y.\, s$ |

{{< /table >}}

{{< definition note="closures [MN p. 100–101]" label="def:rules-closures" >}}

α-conversion: reflexive, symmetric, transitive closure of α-rewriting.
β-reduction: reflexive, transitive closure of α-conversion $\cup$ β-contraction; β-conversion: its symmetric, transitive closure.
η-reduction / η-conversion: likewise from η-contraction.
λ-conversion ($=_{\beta\eta}$): transitive closure of α-, β- and η-conversion; it is a congruence and is the equality of higher-order logic.

{{< /definition >}}

{{< definition note="normal forms [MN p. 101–102,111]" label="def:rules-nf" >}}

A term is *β-normal* if it has no β-redex, *λ-normal* (βη-normal) if it is β-normal with no η-redex.
Every β-normal term has the shape $\lambda x_1\dots\lambda x_n\,(h\,t_1\dots t_p)$ ($n,p\ge0$), with *binder* $x_1\dots x_n$, *head* $h$ (a constant or variable), *arguments* $t_i$ (β-normal) and *body* $(h\,t_1\dots t_p)$.
It is in *βη-long normal form* if moreover each $t_i$ is βη-long and the body has non-functional (for simple types: primitive) type.

{{< /definition >}}

{{< theorem note="normalisation [MN p. 102]" label="thm:rules-norm" >}}

Every typed λ-term has a λ-normal form, unique up to α-conversion; it is computed by β-contracting until β-normal and then η-contracting.
Two terms of the same type are λ-convertible iff their λ-normal forms are α-equivalent.
Every β-normal form can be η-expanded to an equal βη-long form [MN p. 111].

{{< /theorem >}}

{{< example note="η-long expansion [MN p. 111]" >}}

With $f:(i\to i)\to i$: $f \;\rightsquigarrow\; \lambda w.\, f\,w$ ($w:i\to i$) $\;\rightsquigarrow\; \lambda w.\, f\,(\lambda u.\, w\,u)$ ($u:i$), which is βη-long.

{{< /example >}}

{{< definition note="rigid and flexible terms [MN p. 111–112,214]" label="def:rules-rigid" >}}

A β-normal term $\lambda\bar x\,(h\,\bar t)$ in a unification problem is *rigid* if $h$ is universally quantified in the prefix (a constant) or a member of its binder $\bar x$, and *flexible* if $h$ is existentially quantified; equations are rigid-rigid, flexible-rigid, rigid-flexible or flexible-flexible [MN p. 113].

{{< /definition >}}

## Unification problems, raising, Skolemization {#sec:rules-raising}

Higher-order unification problems carry a mixed quantifier prefix, which raising normalises to $\forall\exists\forall$ [MN p. 105–108,212].

{{< definition note="unification problem [MN p. 105,211]" label="def:rules-problem" >}}

A formula $Q_1x_1\dots Q_nx_n\,[t_1=s_1\wedge\dots\wedge t_m=s_m]$ with $Q_i\in\{\forall,\exists\}$ and $t_j,s_j$ λ-terms of the same type; the quantifiers form the *prefix*, the conjunction the *matrix*.

{{< /definition >}}

{{< definition note="unifier, solution [MN p. 109]" label="def:rules-solution" >}}

For $\forall u_1\dots\forall u_p\,\exists x_1\dots\exists x_n\,\forall w_1\dots\forall w_q\,[t_1=s_1\wedge\dots\wedge t_m=s_m]$, a substitution $\theta$ for $x_1,\dots,x_n$ is *legitimate* if no $w_j$ is free in its range; a *unifier* is a legitimate $\theta$ with $\theta(t_j)=_{\beta\eta}\theta(s_j)$ for all $j$; a *solution* is a unifier whose range has free variables only among $u_1,\dots,u_p$.
Only a solution guarantees provability, since types are not assumed inhabited [MN p. 109–110].

{{< /definition >}}

{{< example note="the prefix order matters [MN p. 110,213]" label="ex:rules-prefix" >}}

With $g:i\to i\to i$, $\forall a\,\exists F\,[(F\,a)=(g\,a\,a)]$ has the four unifiers $F:=\lambda x.\, g\,a\,a$, $\lambda x.\, g\,x\,a$, $\lambda x.\, g\,a\,x$, $\lambda x.\, g\,x\,x$, none an instance of another, so there is no most general unifier; in $\exists F\,\forall a\,[(F\,a)=(g\,a\,a)]$ the solution $F$ cannot mention $a$, and $\lambda a.\, g\,a\,a$ is the only one.

{{< /example >}}

{{< proposition note="raising [MN p. 107]" label="prop:rules-raising" >}}

With $x:\tau$, $y:\sigma$ and $h:\sigma\to\tau$: $\forall y\,\exists x\,G$ is provable iff $\exists h\,\forall y\,G[(h\,y)/x]$ is provable.

{{< /proposition >}}

As a rewrite on prefixes, for a block of universals:

{{< fullwidth >}}

$$\forall y_1{:}\sigma_1\dots\forall y_k{:}\sigma_k\;\exists x{:}\tau\;G \;\rightsquigarrow\; \exists h{:}\sigma_1\to\dots\to\sigma_k\to\tau\;\forall y_1\dots\forall y_k\;G[(h\,y_1\dots y_k)/x].$$

{{< /fullwidth >}}

Repeated raising turns any prefix into $\forall\exists\forall$ or even $\exists\forall$ form [MN p. 108], and it preserves $L_\lambda$ [MN p. 208].
Miller's transition form{{< cite keys="Miller1991" note="p. 14–16" >}}: if $\exists v$ is to the left of $\exists u$ with universals $\bar w$ in between, replace $u$ by $(u'\,\bar w)$ and move $\exists u'$ next to $\exists v$.

{{< paragraph "Skolemization [MN p. 108]." />}} An assumption $\forall x\,\exists y\,D$ becomes $\forall x\,D[(f\,x)/y]$ with $f:\sigma\to\tau$ a new constant; dually a goal $\exists x\,\forall y\,G$ becomes $\forall f\,\exists x\,G[(f\,x)/y]$.
Skolemization moves an $\exists$ inwards and introduces a constant of raised type; raising moves a $\forall$ inwards and introduces an existential variable of raised type; relating unifiers of Skolemized problems to the original ones is problematic for higher-order variables, whereas raising is an exact equivalence [MN p. 107–108].

{{< paragraph "Normal form of problems [MN p. 212]." />}} Before solving, (1) the prefix is raised to $\forall\bar a\,\exists\bar X\,\forall\bar y$, with $\forall\bar a$ the signature; (2) $\theta(t)$ is defined as $((\lambda x_1\dots\lambda x_n\,t)\,t_1\dots t_n)$ for $\theta=\{\langle x_i,t_i\rangle\}$, so terms may be taken β-normal; (3) η-expansion makes the two sides of each equation have binders of the same length; (4) by $(\lambda x.\, t=\lambda x.\, s)\equiv\forall x\,(t=s)$ the binders are moved into the inner $\forall$ block:

$$\dfrac{\langle\mathcal Q;\ \{\lambda x.\, s=\lambda x.\, t\}\uplus E\rangle}{\langle\mathcal Q\,\forall x;\ \{s=t\}\uplus E\rangle}\;\text{abs}
\qquad
\dfrac{\langle\mathcal Q;\ \{\lambda x.\, s=t\}\uplus E\rangle}{\langle\mathcal Q;\ \{\lambda x.\, s=\lambda x.\, (t\,x)\}\uplus E\rangle}\;\text{eta}\ (t\text{ not an abstraction})$$

Here and below a rule is read downwards as one transformation step, $\uplus$ is multiset union, $x$ is fresh, and {{< sc "eta" />}} also applies with the two sides exchanged.

## First-order unification {#sec:rules-fo}

Term reduction, reorientation and variable elimination with occurs check; higher-order pattern unification has the same two critical parts, simplification and variable elimination [MN p. 224].

{{< thm kind="rules" label="fig:rules-fo" note="First-order unification" >}}

$$\dfrac{E\uplus\{f\,t_1\dots t_n=f\,s_1\dots s_n\}}{E\uplus\{t_1=s_1,\dots,t_n=s_n\}}\;\text{decompose}
\qquad
\dfrac{E\uplus\{f\,\bar t=g\,\bar s\}}{\bot}\;\text{clash}\ (f\neq g\text{ or different types})$$

$$\dfrac{E\uplus\{t=x\}}{E\uplus\{x=t\}}\;\text{orient}\ (t\text{ not a variable})
\qquad
\dfrac{E\uplus\{x=x\}}{E}\;\text{delete}
\qquad
\dfrac{E\uplus\{x=t\}}{\bot}\;\text{check}\ (x\in\mathrm{fv}(t),\ t\neq x)$$

$$\dfrac{E\uplus\{x=t\}}{E[t/x]\uplus\{x=t\}}\;\text{eliminate}\ (x\notin\mathrm{fv}(t),\ x\in\mathrm{fv}(E))$$

Term reduction, reorientation and variable elimination [MN p. 28]; the occurs check is mandatory [MN p. 32].

{{< /thm >}}

{{< theorem note="[MN p. 28–29]" label="thm:rules-fo" >}}

Every sequence of steps (never eliminating twice on the same unchanged equation) terminates in $\bot$ or in a *solved form* (each left side a variable occurring nowhere else), which is a most general unifier, unique up to renaming.

{{< /theorem >}}

## Huet's procedure {#sec:rules-huet}

On a normalised problem ({{< xref "sec:rules-raising" "full" >}}) Huet's procedure simplifies rigid-rigid equations and guesses the head of a flexible term facing a rigid one [MN p. 214–216].

{{< thm kind="rules" label="fig:rules-huet" note="Huet’s transformation rules" >}}

$$\dfrac{\langle\mathcal Q;\ \{c\,s_1\dots s_n=c\,t_1\dots t_n\}\uplus E\rangle}{\langle\mathcal Q;\ \{s_1=t_1,\dots,s_n=t_n\}\uplus E\rangle}\;\text{simp}\ (c\text{ universal})
\qquad
\dfrac{\langle\mathcal Q;\ \{c\,\bar s=d\,\bar t\}\uplus E\rangle}{\bot}\;\text{clash}\ (c\neq d\text{ universal})$$

$$\dfrac{\langle\mathcal Q;\ \{r=f\}\uplus E\rangle}{\langle\mathcal Q;\ \{f=r\}\uplus E\rangle}\;\text{swap}\ (r\text{ rigid, }f\text{ flexible})$$

$$\dfrac{\langle\mathcal Q_1\,\exists F\,\mathcal Q_2;\ \{F\,t_1\dots t_n=c\,s_1\dots s_m\}\uplus E\rangle}{\langle\mathcal Q_1\,\exists H_1\dots\exists H_m\,\mathcal Q_2;\ \theta(\{F\,\bar t=c\,\bar s\}\uplus E)\!\downarrow_\beta\rangle}\;\text{imitate}$$

$$\theta=\{\langle F,\ \lambda x_1\dots\lambda x_n\,(c\,(H_1\,x_1\dots x_n)\cdots(H_m\,x_1\dots x_n))\rangle\},\quad \forall c\in\mathcal Q_1,\quad H_i:\tau_1\to\dots\to\tau_n\to\sigma_i$$

$$\dfrac{\langle\mathcal Q_1\,\exists F\,\mathcal Q_2;\ \{F\,t_1\dots t_n=c\,s_1\dots s_m\}\uplus E\rangle}{\langle\mathcal Q_1\,\exists H_1\dots\exists H_k\,\mathcal Q_2;\ \theta(\{F\,\bar t=c\,\bar s\}\uplus E)\!\downarrow_\beta\rangle}\;\text{project}_i$$

$$\theta=\{\langle F,\ \lambda x_1\dots\lambda x_n\,(x_i\,(H_1\,x_1\dots x_n)\cdots(H_k\,x_1\dots x_n))\rangle\},\quad \tau_i=\varphi_1\to\dots\to\varphi_k\to\beta,\quad H_j:\tau_1\to\dots\to\tau_n\to\varphi_j$$

Huet's transformation rules [MN p. 214–216], with $F:\tau_1\to\dots\to\tau_n\to\beta$, $c:\sigma_1\to\dots\to\sigma_m\to\beta$, $\beta$ primitive. {{< sc "imitate" />}} needs $F$ in the scope of $c$; {{< sc "project" />}}$_i$ needs the target of $\tau_i$ to be $\beta$; so at most $n+1$ choices exist per equation [MN p. 216]. The rewriting format is ours, in the style of the transformation-based presentation of Huet's procedure{{< cite "Huet1975" >}} mentioned on [MN p. 227]; side conditions and substitution terms are the book's.

{{< /thm >}}

{{< definition note="pre-unification; canonical substitution [MN p. 217–218]" label="def:rules-preunif" >}}

Reducing a problem to one with only flexible-flexible equations is *pre-unification*, and the composed substitution is a *pre-unifier*.
The *canonical substitution* maps each existential of type $\tau_1\to\dots\to\tau_n\to\sigma$ ($\sigma$ primitive) to $\lambda x_1\dots\lambda x_n\,H^\sigma$, with one fixed new existential $H^\sigma$ per primitive type; on a flexible-flexible problem it is a unifier.

{{< /definition >}}

{{< theorem note="matching trees [MN p. 219–220]" label="thm:rules-matching" >}}

In the matching tree (nodes: simplified matrices; arcs: imitation/projection substitutions for one selected flexible-rigid equation; leaves: failure, or success when only flexible-flexible equations remain), if the root problem has a unifier then a success node exists at finite depth, and that unifier is the composed pre-unifier followed by a unifier of the success node, whichever equation is selected at each node.
Since unifiability is undecidable, some trees have an infinite path and no success node [MN p. 220].
As a test for unifiability the procedure is nonredundant [MN p. 227]; mgus may not exist, complete sets of unifiers may be infinite, and searching for them must be redundant [MN p. 213,226].

{{< /theorem >}}

{{< example note="a matching tree [MN p. 216–219]" label="ex:rules-huet" >}}

For $\forall a\,\forall g\,\exists F\,[(F\,a)=(g\,a\,a)]$, {{< sc "project" />}}$_1$ ($F:=\lambda x.\, x$) gives $a=(g\,a\,a)$, a {{< sc "clash" />}}; {{< sc "imitate" />}} ($F:=\lambda x.\, g\,(H_1\,x)\,(H_2\,x)$) and {{< sc "simp" />}} give $\{(H_1\,a)=a,\ (H_2\,a)=a\}$, and each equation again has an imitation ($\lambda x.\, a$) and a projection ($\lambda x.\, x$), both succeeding.
The four leaves compose to the four unifiers of {{< xref "ex:rules-prefix" "full" >}}.
In $\forall g\,\exists F\,\forall x\,[(F\,(g\,x))=(g\,(F\,x))]$, imitation reproduces the same problem for a new $H$, so the tree has an infinite path, alongside the unifiers $\lambda x.\, x$, $\lambda x.\, g\,x$, $\lambda x.\, g\,(g\,x)$, … [MN p. 218].

{{< /example >}}

## Higher-order pattern unification {#sec:rules-pattern}

In $L_\lambda$ every flexible term is a pattern, at most one substitution is useful for each flexible-rigid equation, and the procedure becomes a deterministic algorithm with most general unifiers [MN p. 221–223].

{{< definition note="pattern [MN p. 220]" label="def:rules-pattern" >}}

A flexible term $(F\,c_1\dots c_n)$ ($n\ge0$) is a *pattern* if $c_1,\dots,c_n$ are distinct universal variables quantified to the right of $F$ (within its scope); $\bar c\cap\bar d$ denotes some listing of the variables common to $\bar c$ and $\bar d$.

{{< /definition >}}

{{< theorem note="[MN p. 208,221–224]" label="thm:rules-pattern" >}}

On $L_\lambda$ problems the rules of {{< xref "fig:rules-pattern" "full" >}} without {{< sc "delay" />}} terminate (thanks to the occurs check, [MN p. 222–223]) and return $\bot$ or a most general unifier: $L_\lambda$ unification is decidable and unitary{{< cite "Miller1991" >}}.
Types are never consulted to build the unifier [MN p. 224]; the untyped variant fails rigid-rigid equations of different arities{{< cite keys="Miller1991" note="§ 9.3" >}}.

{{< /theorem >}}

{{< thm kind="rules" label="fig:rules-pattern" note="Pattern unification" >}}

$$\dfrac{\langle\mathcal Q;\ \{\lambda x.\, s=\lambda x.\, t\}\uplus E\rangle}{\langle\mathcal Q\,\forall x;\ \{s=t\}\uplus E\rangle}\;\text{abs}
\qquad
\dfrac{\langle\mathcal Q;\ \{\lambda x.\, s=t\}\uplus E\rangle}{\langle\mathcal Q;\ \{\lambda x.\, s=\lambda x.\, (t\,x)\}\uplus E\rangle}\;\text{eta}\ (t\text{ not an abstraction})
\qquad
\dfrac{\langle\mathcal Q;\ \{r=F\,\bar c\}\uplus E\rangle}{\langle\mathcal Q;\ \{F\,\bar c=r\}\uplus E\rangle}\;\text{swap}$$

$$\dfrac{\langle\mathcal Q;\ \{h\,s_1\dots s_n=h\,t_1\dots t_n\}\uplus E\rangle}{\langle\mathcal Q;\ \{s_1=t_1,\dots,s_n=t_n\}\uplus E\rangle}\;\text{rr-dec}\ (h\text{ universal})
\qquad
\dfrac{\langle\mathcal Q;\ \{h\,\bar s=k\,\bar t\}\uplus E\rangle}{\bot}\;\text{rr-clash}\ (h\neq k)$$

$$\dfrac{\langle\mathcal Q;\ \{F\,\bar c=G\,\bar d\}\uplus E\rangle}{\langle\mathcal Q\,\exists H;\ \theta(E)\rangle}\;\text{ff-diff}\ (F\neq G)
\quad \theta=\{\langle F,\lambda\bar c.\,H\,(\bar c\cap\bar d)\rangle,\ \langle G,\lambda\bar d.\,H\,(\bar c\cap\bar d)\rangle\}$$

$$\dfrac{\langle\mathcal Q;\ \{F\,c_1\dots c_n=F\,d_1\dots d_n\}\uplus E\rangle}{\langle\mathcal Q\,\exists H;\ \theta(E)\rangle}\;\text{ff-same}
\quad \theta=\{\langle F,\lambda\bar c.\,H\,\bar e\rangle\},\ \bar e=\text{the } c_i \text{ with } c_i=d_i$$

$$\dfrac{\langle\mathcal Q;\ \{F\,\bar c=t\}\uplus E\rangle}{\langle\mathcal Q\,\exists\bar G';\ \theta(\rho(E))\rangle}\;\text{elim}
\quad
\begin{array}{l}
t \text{ rigid};\ \rho=\{\langle G,\lambda\bar d.\,G'\,(\bar d\cap\bar c)\rangle \mid (G\,\bar d) \text{ flexible in } t\} \text{ (pruning)};\\
t'=\rho(t);\ F\notin\mathrm{fv}(t');\ \text{every universal of } t' \text{ in the scope of } F \text{ is in } \bar c;\\
\theta=\{\langle F,\lambda\bar c.\,t'\rangle\}
\end{array}$$

$$\dfrac{\langle\mathcal Q;\ \{F\,\bar c=t\}\uplus E\rangle}{\bot}\;\text{occurs}
\quad (t \text{ rigid},\ F\in\mathrm{fv}(\rho(t)))
\qquad
\dfrac{\langle\mathcal Q;\ \{F\,\bar c=t\}\uplus E\rangle}{\bot}\;\text{scope}
\quad (t \text{ rigid},\ \rho(t) \text{ has a universal in the scope of } F \text{ not in } \bar c)$$

$$\dfrac{\langle\mathcal Q;\ \{s=t\}\uplus E\rangle}{\langle\mathcal Q;\ E\rangle\ \text{ with } s=t \text{ deferred}}\;\text{delay}$$

$$\text{(a flexible side of $s=t$ is not a pattern; the equation is resumed when substitutions change its status)}$$

Pattern unification on $\forall\exists\forall$ problems [MN p. 212,214,221–223]; {{< sc "delay" />}} is the dynamic-$L_\lambda$ extension [MN p. 225–226]. $\mathcal Q\,\exists H$ means a new existential in the $\exists$ block; the bindings $\theta$ (and $\rho$) are composed into the answer substitution. Rule names are ours.

{{< /thm >}}

{{< example note="elim, occurs, scope [MN p. 223–224]" label="ex:rules-elim" >}}

In $\forall f\,\forall g\,\exists U\,\exists V\,\forall w\,\forall x\,\forall y\,[(f\,(U\,x\,y))=(f\,(g\,(V\,y\,w)))]$, {{< sc "rr-dec" />}} leaves $(U\,x\,y)=(g\,(V\,y\,w))$; {{< sc "elim" />}} prunes $V:=\lambda y.\, \lambda w.\, V'\,y$ (since $w\notin\{x,y\}$) and binds $U:=\lambda x.\, \lambda y.\, g\,(V'\,y)$, a most general unifier.
With right side $(g\,(U\,y\,w))$ instead, {{< sc "occurs" />}} fails; with $(g\,w)$, {{< sc "scope" />}} fails, because $w$ is not among the arguments of $U$ and is not inside a flexible subterm.

{{< /example >}}

{{< example note="elim with pruning [MN p. 224–225]" >}}

In $\forall f\,\exists U\,\forall x\,\forall y\,\forall z\,\exists V\,[(U\,x)=(f\,V)]$, raising $V$ over $x,y,z$ gives $(U\,x)=(f\,(V'\,x\,y\,z))$; {{< sc "elim" />}} prunes $V':=\lambda x\lambda y\lambda z\,(W\,x)$ and binds $U:=\lambda x\,(f\,(W\,x))$.

{{< /example >}}

{{< paragraph "Implementations of the same rules." />}}
Nipkow's functional version works on de Bruijn terms with a $\forall\exists\forall$ prefix{{< cite "Nipkow1993" >}}; Dowek, Hardin, Kirchner and Pfenning recast the rules (Invert, Pruning, Same-variable) in the λσ-calculus of explicit substitutions, where raising is the rule Anti-Exp-λ{{< cite keys="DowekHardinKirchnerPfenning1996" note="p. 8–9" >}}; Nadathur and Linnell drop the prefix in favour of level tags{{< cite "NadathurLinnell2005" >}} ({{< xref "sec:rules-levels" "full" >}}).

## Universe levels {#sec:rules-levels}

Tagging every eigenvariable and logic variable with a number replaces the explicit prefix: the tag records which constants a variable may see{{< cite keys="NadathurJayaramanKwon1995" note="p. 15–18" >}}.

{{< thm kind="rules" label="fig:rules-ui" note="The abstract interpreter on decorated goals" >}}

$$\dfrac{\langle G_1\wedge G_2,\mathcal{P},I\rangle}{\langle G_1,\mathcal{P},I\rangle,\ \langle G_2,\mathcal{P},I\rangle}\;(1)
\qquad
\dfrac{\langle G_1\vee G_2,\mathcal{P},I\rangle}{\langle G_i,\mathcal{P},I\rangle}\;(2)\ (i=1,2)
\qquad
\dfrac{\langle \exists x\,G,\mathcal{P},I\rangle}{\langle G[w/x],\mathcal{P},I\rangle}\;(3)\ (w\text{ new, tag }I)$$

$$\dfrac{\langle (D_1\wedge\dots\wedge D_n)\supset G,\mathcal{P},I\rangle}{\langle G,\mathcal{P}\cup\{D_1,\dots,D_n\},I\rangle}\;(4)
\qquad
\dfrac{\langle \forall x\,G,\mathcal{P},I\rangle}{\langle G[c/x],\mathcal{P},I+1\rangle}\;(5)\ (c\text{ new, tag }I+1)$$

$$\dfrac{\langle A,\mathcal{P},I\rangle}{\sigma(\langle G,\mathcal{P},I\rangle)}\;(6)\ (\text{instance }G\supset A')
\qquad
\dfrac{\langle A,\mathcal{P},I\rangle}{\text{solved}}\;(7)\ (\text{instance }A')$$

The abstract interpreter on decorated goals $\langle G,\mathcal{P},I\rangle${{< cite keys="NadathurJayaramanKwon1995" note="p. 17–18" >}}. In (6) and (7) the clause instance is a new tagged instance relative to $I$ of a clause of $\mathcal{P}$, and $\sigma=\mathrm{mgu}(A,A')$ is applied to all remaining goals. A new tagged instance relative to $I$ gives tag 1 to untagged constants and a new variable of tag $I$ to each $\forall x$ of the clause; the original goal starts at $I=1$ with its constants and free variables tagged 1.

{{< /thm >}}

{{< definition note="binding condition and lowering, p. 16" cite="NadathurJayaramanKwon1995" label="def:rules-binding" >}}

A logic variable $X$ of tag $i$ may be bound to $t$ only if (a) $X$ does not occur in $t$ (occurs check) and (b) no constant in $t$ has a tag greater than $i$.
Before the binding is made, every variable in $t$ with a tag greater than $i$ has its tag *lowered* to $i$, so that its own later instances respect the restriction on $X$.

{{< /definition >}}

{{< proposition note="Prop. 4.1" cite="NadathurJayaramanKwon1995" label="prop:rules-ui" >}}

Derivations of the interpreter are sound and complete with respect to intuitionistic provability, and the choice of the next decorated goal to reduce is immaterial.

{{< /proposition >}}

{{< example note="scope failure [MN p. 85,106]" label="ex:rules-scope" >}}

`?- sigma x\ pi y\ x = y.` fails: the query gives $X^1$, the $\forall$ gives $c^2$, and $X^1:=c^2$ violates (b).
With the program $\forall z\,(q(z)\supset p(d(z)))$, the goal $\exists x\,\forall y\,(q(y)\supset p(x))$ becomes $q(c^2)\supset p(X^1)$, at $I=2$; backchaining creates $Z^2$, unifying $p(d(Z^2))$ with $p(X^1)$ binds $X^1:=d(Z^2)$ and *lowers* $Z$ to tag 1, so the subgoal $q(Z^1)$ fails against the hypothesis $q(c^2)$; without lowering, $Z^2:=c^2$ would succeed and smuggle $c$ into $X${{< cite keys="NadathurJayaramanKwon1995" note="p. 16" >}}.

{{< /example >}}

{{< paragraph >}}Levels for higher-order patterns{{< cite keys="NadathurLinnell2005" note="p. 8–9" >}}.{{< /paragraph >}}
Let $l(y)$ count the times an $\exists$ is immediately followed by a $\forall$ in the prefix up to and including the quantifier of $y$; then a universal $u$ is in the scope of an existential $x$ iff $l(x)\lt l(u)$, which makes the pattern test of {{< xref "def:rules-pattern" "full" >}} local.
Raising of $g$ is restricted to $\bar y{\Uparrow}g=\{u\in\bar y\mid l(u)\le l(g)\}$.
New existentials created by imitation, projection, pruning or flexible-flexible steps are quantified “at the same place” as the variable they replace [MN p. 221–222,225], i.e. they take its level, not a new one.{{< sidenote >}}The book describes the same device as lists of universals “over which it can be raised”, initial segments of the prefix, represented by numerical indices [MN p. 225].{{< /sidenote >}}

{{< remark note="higher-order binding condition; reconstruction in our notes, not in the book" label="rem:rules-holevel" >}}

In {{< sc "elim" />}} for $X\,\bar c=t$ the tag test (b) applies to universals in rigid positions of $t$ not among $\bar c$ ({{< sc "scope" />}} in {{< xref "fig:rules-pattern" "full" >}}); inside the arguments of a flexible $(Y\,\bar d)$ such universals are pruned instead; and lowering a $Y$ of higher level binds $Y$ to $(Y'\,\bar a)$ with $Y'$ at the level of $X$, which is delayed raising [MN p. 225].

{{< /remark >}}

{{< thm kind="kanren" note="what levels require" >}}

A miniKanren with {{< sc "generic" />}} goals must record a level for every logic variable and eigenvariable and must enforce the binding condition, with lowering, inside its unifier; see {{< xref "ch:design" "full" >}}.

{{< /thm >}}

## Summary {#sec:rules-summary}

- Syntax: {{< xref "tab:rules-syntax" "full" >}}; grammars of *fohc*, *fohh*, *hohc*, *hohh*, $\textit{hohh}^+$ and $L_\lambda$: {{< xref "tab:rules-grammars" "full" >}} and {{< xref "def:rules-llambda" "full" >}}.
- Proof search: right rules {{< xref "fig:rules-right" "full" >}}, backchaining {{< xref "fig:rules-left" "full" >}}, completeness {{< xref "tab:rules-completeness" "full" >}}.
- Terms: typing {{< xref "fig:rules-typing" "full" >}}, conversion {{< xref "tab:rules-conv" "full" >}}, normal forms {{< xref "def:rules-nf" "full" >}} and {{< xref "thm:rules-norm" "full" >}}.
- Prefixes: unifier vs solution {{< xref "def:rules-solution" "full" >}}, prefix order {{< xref "ex:rules-prefix" "full" >}}, raising {{< xref "prop:rules-raising" "full" >}}, problem normal form {{< xref "sec:rules-raising" "full" >}}.
- Unification: first-order {{< xref "fig:rules-fo" "full" >}}, Huet {{< xref "fig:rules-huet" "full" >}} and {{< xref "ex:rules-huet" "full" >}}, patterns {{< xref "fig:rules-pattern" "full" >}} and {{< xref "ex:rules-elim" "full" >}}.
- Scope by numbers: {{< xref "fig:rules-ui" "full" >}} and {{< xref "def:rules-binding" "full" >}}; lowering is what makes the second half of {{< xref "ex:rules-scope" "full" >}} fail.
