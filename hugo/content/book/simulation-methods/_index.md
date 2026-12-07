---
title: "Symbolic Simulation Methods"
author: "Massimo Nocentini"
publisher: "University of Florence — Symbolic Research Monograph"
description: "Finite differences, matrix functions via osculatory Hermite interpolation, the Riordan group and production matrices, Jordan canonical forms and similarity of combinatorial triangles, and a set-based algebraic type system translating unlabelled and labelled data structures into generating functions — every identity verified symbolically in the Wolfram Language."
book: true
font: "etbook"
mathFont: "euler"
cascade:
  params:
    mathFont: "euler"
bibliography: "refs.bib"
outputs: ["html", "rss", "print"]
halftitle: true
frontispiece:
  src: "images/simulation-methods/frontispiece.svg"
  alt: "Four coupled mathematical panels on a clean white background: top-left, log-magnitude heatmap of the Pascal-to-Catalan Jordan similarity matrix whose production diagonal equals the harmonic numbers; top-right, osculatory Hermite polynomials converging to log(z) at the single eigenvalue lambda = 1; bottom-left, log-scale combinatorial growth curves for Fibonacci, Motzkin, Catalan, Little Schroder, and Fuss-Catalan type specifications; bottom-right, the three cube roots of unity on the unit circle governing multisection modulo 3."
  caption: "*Frontispiece.* Four signatures of symbolic simulation methods unified in this monograph: the matrix-function Hermite approximation $g_m(z) \\to \\ln z$ at the unipotent eigenvalue $\\lambda_1 = 1$ (Chapter 4), the harmonic production spectrum of the Pascal–Catalan Jordan similarity conjugator $X_{\\mathcal{C}} X_{\\mathcal{P}}^{-1}$ (Chapter 7), the exponential growth hierarchy of recursive algebraic types from Fibonacci words to Fuss–Catalan ternary trees (Chapter 10), and the cube roots of unity filtering three-digit multiples of $3$ via non-commutative multisection (Chapter 11). Computed and drawn by the Wolfram kernel."
epigraphs:
  - quote: "A generating function is a clothesline on which we hang up a sequence of numbers for display."
    author: "Herbert S. Wilf"
    work: "Generatingfunctionology (2006), Chapter 1"
  - quote: "The main thesis of this book is that a great many of the techniques used in programming are really special cases of a few general algebraic principles."
    author: "William H. Burge"
    work: "Recursive Programming Techniques (1975), Preface"
copyrightPage: |
  *Symbolic Simulation Methods: Finite Differences, Matrix Functions, Riordan Arrays, Jordan Forms, and Set-Based Generating Functions*, by Massimo Nocentini.

  This monograph unifies and rewrites symbolically the notebooks, Python/SymPy modules, and LaTeX research notes originally developed in [`massimo-nocentini/simulation-methods`](https://github.com/massimo-nocentini/simulation-methods) (2016–2018), growing out of Prof. Luigi Brugnano's *Numerical Methods for Simulation* course at the University of Florence, the Florentine Riordan-array school, and William Burge's recursive data structures. Every symbolic check is executed as a pure one-line Wolfram Language expression through [`wolfram-ws-bridge`](https://github.com/massimo-nocentini/wolfram-ws-bridge) and verified automatically by `tools/wolfram-book/check.mjs`, with each display pairing the evaluated mathematical expression and the kernel's verbatim TeX output.

  Typeset in **ET Book** and Hermann Zapf’s **Euler Math** with `tufte.hugo`.
tufte:
  style: "latex"
  book:
    numberChapters: true
    continuous: false
    tocDepth: 1
  headings:
    number: 2
  theorems:
    look: "amsthm"
    within: "chapter"
    shared: true
    qed: "openbox"
    kinds:
      algorithm:
        name: "Algorithm"
        style: "definition"
  print:
    paper: "a4"
---
