---
title: "Dynamic Programming"
author: "Richard Bellman"
publisher: "Princeton University Press"
description: "Dynamic Programming by Richard Bellman (1957): a deep conceptual study companion with complete proofs, every central functional equation and algorithm reproduced symbolically in the Wolfram Language, figures drawn by the kernel, the post-1957 theory that grew from each chapter, and exercises."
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
  src: "images/dynamic-programming/frontispiece.svg"
  alt: "The positive quadrant of gold-mine reserves (x, y) divided by a red ray from the origin. On either side, stepped blue trajectories zig-zag across the red ray in discrete mining steps, while smooth black trajectories move horizontally or vertically onto the red ray and then slide straight down it to the origin; faint gray rays mark commensurate sector boundaries."
  caption: "*Frontispiece.* Bellman's stochastic gold-mining process (Chapters II and VIII) in the reserve plane $(x, y)$, with $p_1 = 4/5$, $r_1 = 1/4$, $p_2 = 3/5$, $r_2 = 1/3$. The switching ray $L\\!: \\frac{p_1 r_1}{1 - p_1} x = \\frac{p_2 r_2}{1 - p_2} y$ (red) equalizes the ratios of immediate expected gain to expected hazard — Bellman's 1957 precursor to the Gittins index. Discrete trajectories (blue) zig-zag across $L$; in the continuous limit (black), chattering collapses into a relaxed sliding control that moves directly along $L$ toward the origin. Faint rays mark the commensurate sector boundaries along which the value function is piecewise linear. Computed and drawn by the Wolfram kernel."
epigraphs:
  - quote: "An optimal policy has the property that whatever the initial state and initial decision are, the remaining decisions must constitute an optimal policy with regard to the state resulting from the first decision."
    author: "Richard Bellman"
    work: "Dynamic Programming (1957), Chapter III, §3"
  - quote: "It follows that the Scientist, like the Pilgrim, must wend a straight and narrow path between the Pitfalls of Oversimplification and the Morass of Overcomplication."
    author: "Richard Bellman"
    work: "Dynamic Programming (1957), Preface"
copyrightPage: |
  *Study companion and conceptual exposition* of Richard Bellman, *Dynamic Programming* (Princeton University Press, 1957; A RAND Corporation Research Study, ISBN 0-691-07951-X), prepared by Massimo Nocentini.

  This Hugo book is an independent pedagogical guide written to clarify the deep mathematical structures, proofs and functional equations of Bellman's monograph and to trace the modern theories — contraction operators, $K$-convexity, Gittins indices, continuous linear programming, relaxed controls, viscosity solutions, stochastic games, quasilinearization, and nonlinear Perron–Frobenius theory — that grew from it; it is not a reproduction of the original work. Every Wolfram Language output shown was produced by the Wolfram Engine through `wolfram-ws-bridge`.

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
