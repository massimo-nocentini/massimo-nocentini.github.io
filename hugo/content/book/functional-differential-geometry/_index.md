---
title: "Functional Differential Geometry"
author: "Gerald Jay Sussman and Jack Wisdom (with Will Farr)"
publisher: "MIT Press (2013) — Symbolic Study Companion"
description: "A symbolic study companion to Sussman and Wisdom's Functional Differential Geometry: manifolds, charts, vector and one-form fields, non-coordinate bases and SO(3), exterior calculus and Stokes's theorem, pushforwards and pullbacks, Lie and covariant derivatives, Riemann curvature, Levi-Civita metrics and General Relativity (Schwarzschild, ISCO, FLRW), Hodge star and Maxwell's electrodynamics, and Special Relativity — every symbolic computation rewritten as verified one-line Wolfram Language expressions."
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
  src: "images/functional-differential-geometry/frontispiece.svg"
  alt: "Four coupled differential-geometry panels on a clean white background: top-left, parallel transport of a tangent stick around an octant of the 2-sphere S^2 showing the 90-degree holonomy defect at the North Pole; top-right, the cardioid and Lemniscate of Bernoulli plotted across rectangular and polar charts; bottom-left, the Schwarzschild radial effective potential showing stable circular orbits, the innermost stable circular orbit at r = 6GM/c^2, and the unstable branch; bottom-right, the Minkowski spacetime diagram of the Twin Paradox at v/c = 24/25 showing 50 years home proper time versus 14 years traveller proper time and the simultaneity jump at turnaround."
  caption: "*Frontispiece.* Four geometric signatures of *Functional Differential Geometry* unified in this companion: parallel-transport holonomy around a spherical octant on $S^2$ (Chapters 1, 7, and 8), coordinate-independent curves across overlapping charts (Chapter 2), the Schwarzschild effective potential and the innermost stable circular orbit at $r = 6GM/c^2$ (Chapter 9), and the Minkowski spacetime geometry of the $24/25\\,c$ Twin Paradox with its $46.08$-year simultaneity jump at turnaround (Chapter 11). Computed and drawn by the Wolfram kernel."
epigraphs:
  - quote: "Philosophy is written in that great book which ever lies before our eyes — I mean the Universe — but we cannot understand it if we do not learn the language and grasp the symbols in which it is written."
    author: "Galileo Galilei"
    work: "Il Saggiatore (1623)"
  - quote: "By programming a computer to interpret our formulas we soon learn whether or not a formula is correct. If a formula is not clear, it will not be interpretable. If it is wrong, we will get a wrong answer."
    author: "Gerald Jay Sussman and Jack Wisdom"
    work: "Functional Differential Geometry (2013), Preface"
copyrightPage: |
  *Symbolic study companion and conceptual exposition* of Gerald Jay Sussman and Jack Wisdom (with Will Farr), *Functional Differential Geometry* (MIT Press, 2013), prepared by Massimo Nocentini.

  This Hugo book is an independent pedagogical companion written to clarify the coordinate-free definitions, proofs, physical applications, and exercises of the original text, rewriting every `scmutils`/Scheme symbolic computation into pure, self-contained one-line Wolfram Language expressions executed through [`wolfram-ws-bridge`](https://github.com/massimo-nocentini/wolfram-ws-bridge) and verified mechanically by `tools/wolfram-book/check.mjs`. Each display pairs the mathematical expression being evaluated on the left with the Wolfram kernel's verbatim `TeXForm` on the right.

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
