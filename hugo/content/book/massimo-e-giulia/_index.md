---
# Ported from the LaTeX wedding liturgy booklet (scrartcl, Euler + Libertine):
# the six liturgical sections become chapters of the book, hymns and responses
# use {{< verse >}}, the responsorial refrain symbol uses Euler math $\mathcal{R}$,
# and the Scripture readings link to the site's Bibbia di Gerusalemme.
title: "Massimo & Giulia"
subtitle: "1 Settembre 2020"
author: "Celebrazione del Matrimonio"
publisher: "Chiesa di S. Giovanni Evangelista — Empoli"
description: "Libretto della celebrazione del matrimonio di Massimo e Giulia, 1 settembre 2020, Chiesa di S. Giovanni Evangelista, Empoli."
keywords: ["Massimo", "Giulia", "matrimonio", "liturgia", "Empoli", "San Giovanni Evangelista", "1 settembre 2020"]
bible_refs: ["Dt 6", "Sal 127", "Col 3", "Gv 17"]
book: true
font: "etbook"
mathFont: "euler"
cascade:
  params:
    mathFont: "euler"
outputs: ["html", "rss", "print"]
halftitle: true
copyrightPage: |
  *Massimo & Giulia* — 1 Settembre 2020.

  Chiesa di S. Giovanni Evangelista — Empoli.

  Porting dal libretto originale in LaTeX. Composto in **ET Book** e **Euler Math** con `tufte.hugo`.
tufte:
  style: "latex"
  book:
    numberChapters: false
    continuous: false
    tocDepth: 1
  headings:
    number: 0
  print:
    paper: "a4"
---
