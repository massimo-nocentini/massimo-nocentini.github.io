---
title: "Reinforcement Learning: Foundations"
author: "Shie Mannor, Yishay Mansour and Aviv Tamar"
description: "Reinforcement Learning: Foundations by Shie Mannor, Yishay Mansour and Aviv Tamar (2025): a concise study companion with proofs, the central algorithms reproduced symbolically in the Wolfram Language, the state of the art that followed, and exercises."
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
  src: "images/rl-foundations/frontispiece.svg"
  alt: "A plane of value functions. Forty-nine gray dots on a square grid, each the start of a thin gray polyline; all the polylines bend toward a single red point near the center-left, from above along the edges of a light blue wedge and from below in a fan. A short thick black segment ends at the red point."
  caption: "*Frontispiece.* Value iteration on the two-state MDP of Mannor, Mansour and Tamar's Example 6.1 with $\\gamma = \\tfrac12$, started from a grid of forty-nine value functions in the plane $(V(s_1), V(s_2))$. Every trajectory contracts to the same point, the optimal value $V^* = (20/21, 40/21)$ (red), which is also the lowest corner of the feasible region $V \\ge T^*V$ of the value linear program (blue) and the end of the segment of the values of all stationary policies (black). Computed and drawn by the Wolfram kernel."
epigraphs:
  - quote: "An optimal policy has the property that whatever the initial state and initial decision are, the remaining decisions must constitute an optimal policy with regard to the state resulting from the first decision."
    author: "Richard Bellman"
    work: "Dynamic Programming (1957)"
  - quote: "All models are wrong, but some are useful."
    author: "George E. P. Box"
    work: "Empirical Model-Building and Response Surfaces (1987)"
copyrightPage: |
  *Study companion and conceptual exposition* of Shie Mannor, Yishay Mansour and Aviv Tamar, *Reinforcement Learning: Foundations* (lecture-notes book, version of October 2025), prepared by Massimo Nocentini.

  This Hugo book is an independent pedagogical guide written to clarify the ideas, proofs and algorithms of the original and to connect them to later developments; it is not a reproduction of the original work. Every Wolfram Language output shown was produced by the Wolfram Engine through `wolfram-ws-bridge`.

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
