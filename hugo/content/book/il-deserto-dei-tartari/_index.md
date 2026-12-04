---
# Ported from the LaTeX edition (aurea.sty): each \section{Capitolo …} is a
# chapter (unnumbered by tufte-book since the titles carry their ordinal),
# \begin{sommario} is the front-matter Sommario, and \detto becomes Italian
# guillemets in italics.
title: "Il deserto dei Tartari"
author: "Dino Buzzati"
publisher: "1940"
description: "Romanzo di Dino Buzzati, pubblicato nel 1940."
keywords: ["Dino Buzzati", "Giovanni Drogo", "Fortezza Bastiani", "Tartari", "attesa", "tempo", "fortezza", "confine", "speranza", "occasione", "dovere", "solitudine", "illusione", "nemico", "morte", "giovinezza"]
book: true
font: "etbook"
outputs: ["html", "rss", "print"]
halftitle: true
copyrightPage: |
  *Il deserto dei Tartari* — Dino Buzzati (1940).

  Porting dal sorgente LaTeX (`aurea.sty`). Composto in **ET Book** con `tufte.hugo`.
tufte:
  style: "latex"
  book:
    numberChapters: false
    continuous: false
    tocDepth: 0
  print:
    paper: "a4"
---
