---
title: "Higher-Order Logic Programming for (aux kanren micro)"
subtitle: "A reading of Miller & Nadathur’s Programming with Higher-Order Logic and of λKanren, with a proposal for (aux kanren lambda), and its merge"
author: "Massimo Nocentini, with Claude (Anthropic)"
publisher: "massimo-nocentini.github.io"
description: "A reading of Miller and Nadathur’s Programming with Higher-Order Logic and of λKanren, followed by a concrete extension protocol for (aux kanren micro) and the (aux kanren lambda) module providing λ-terms, universal and hypothetical goals, and higher-order pattern unification."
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
  *Higher-Order Logic Programming for `(aux kanren micro)`* — October 2026, prepared for Massimo Nocentini, with Claude (Anthropic).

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
      tutorial:
        name: "Tutorial"
        style: "definition"
        numbered: false
      kanren:
        name: "Kanren angle"
        style: "definition"
        numbered: false
      pitfall:
        name: "Pitfall"
        style: "remark"
        numbered: false
      rules:
        name: "Rules"
        style: "definition"
        numbered: true
  print:
    paper: "a4"
---
