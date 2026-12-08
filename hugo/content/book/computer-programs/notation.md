---
title: "Notation and Scheme–Wolfram Correspondence"
matter: "front"
unnumbered: true
weight: 2
---

{{< newthought "Both Scheme and Wolfram Language are descendants of McCarthy's Lisp," />}} sharing homoiconic tree-structured syntax, lexical scoping, first-class functions, and symbolic data.{{< cite "mccarthy1960,abelson1996" >}} Where Scheme represents code and data uniformly as nested `cons` lists, Wolfram Language represents every expression — code, algebra, list, or AST — uniformly as an M-expression `Head[e1, e2, ...]`.

## Core Correspondence Table

| SICP / Scheme Idiom | Mathematical Meaning | Pure Wolfram Language Idiom |
| :--- | :--- | :--- |
| `(lambda (x) e)` | Anonymous function $x \mapsto e$ | `Function[x, e]` or `e &` (`#`) |
| `(define (f x) e)` | Named binding | `With[{f = Function[x, e]}, ...]` |
| `(let ((x a) (y b)) e)` | Local lexical binding | `With[{x = a, y = b}, e]` or `Module` |
| `(cons a b)`, `(car p)`, `(cdr p)` | Pair constructor & selectors | `{a, b}`, `First[p]`, `Rest[p]` (or `pair[a, b]`) |
| `(list a b c)`, `'()` | Linked sequence & empty list | `{a, b, c}`, `{}` |
| `(map f s)`, `(filter p s)` | Functorial map & predicate filter | `Map[f, s]`, `Select[s, p]` |
| `(accumulate op init s)` | Right / left fold | `Fold[op, init, s]` |
| `(flatmap f s)` | Monadic bind on lists | `Catenate[Map[f, s]]` |
| `f(f(...f(x)...))` ($n$ times) | $n$-fold iteration | `Nest[f, x, n]` / `NestList[f, x, n]` |
| `(fixed-point f x0)` | Limit of $x_{k+1} = f(x_k)$ | `FixedPoint[f, x0]` |
| `(delay e)` / `(force p)` | Memoized call-by-need thunk | `Hold[e]` / `ReleaseHold[p]` |
| `(cons-stream a b)` | Coinductive lazy pair | `stream[a, Hold[b]]` |
| `(amb e1 e2 ...)` | Nondeterministic choice | List monad / `Select` / `Tuples` |
| `eval` / `apply` | Metacircular interpreter | Pure `Function` / `ReplaceAll` rules |
| Register machine state | Tuple of register values & stack | `Association["reg" -> val, "stack" -> {...}]` |

## Conventions Used in This Book

1. **One-line verified evaluations.** Every `js` code block contains a single `await show\`...\`` (or `const name = await show\`...\``) statement evaluated live by the Wolfram kernel via `wolfram-ws-bridge`.
2. **Stateless purity.** Following SICP's emphasis on referential transparency, reusable operators are bound as JavaScript `const` values (e.g. `${fixedPt}`, `${deriv}`, `${unify}`) and interpolated directly into later expressions without mutating Wolfram's `Global` context.
3. **Verbatim output pairing.** Every mathematical display immediately following a `js` block has the form $\text{LHS} = \text{RHS}$, where $\text{RHS}$ is the Wolfram kernel's exact `TeXForm` output verified mechanically by `tools/wolfram-book/check.mjs`.
4. **Asymptotic notation.** We write $R(n) = \Theta(f(n))$ when there exist positive constants $k_1, k_2$ such that $k_1 f(n) \le R(n) \le k_2 f(n)$ for all sufficiently large $n$.
