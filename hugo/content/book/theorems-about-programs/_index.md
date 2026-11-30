---
title: "Theorems About Programs, Read Through J-Bob"
subtitle: "How the proof checker of The Little Prover rewrites, measures and inducts, and what ACL2 makes of the same code"
author: "Massimo Nocentini"
publisher: "massimo-nocentini.github.io"
description: "A hands-on tutorial to Boyer–Moore theorem proving read through the 879-line proof assistant J-Bob of Friedman and Eastlund’s The Little Prover: total primitives, rewriting at a path, the 21 axioms, conditional theorems, totality and measures, induction from recursion, the 37 proofs of the book, checker internals, two soundness holes, and the ACL2 counterpart."
book: true
font: "etbook"
mathFont: "euler"
cascade:
  params:
    mathFont: "euler"
bibliography: "refs.bib"
outputs: ["html", "rss", "print"]
halftitle: true
copyrightPage: |
  *Theorems About Programs, Read Through J-Bob* — October 2026, by Massimo Nocentini.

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
      background:
        name: "Background — not run here"
        style: "remark"
        numbered: false
  print:
    paper: "a4"
---
