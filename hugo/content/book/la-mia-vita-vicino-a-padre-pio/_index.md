---
# Ported from the LaTeX book (aurea.sty, nonumbers, indicebiblico): each
# \section is an unnumbered chapter (titles carry their ordinal), \begin{quote}
# is a Markdown blockquote, \sectionbreak becomes a horizontal rule, \rif and
# \cfr are sidenotes linking to the site's Bibbia di Gerusalemme, and the back
# matter reproduces the biblical index.
title: "La mia vita vicino a Padre Pio"
subtitle: "Appunti spirituali"
author: "Cleonice Morcaldi"
publisher: "figlia spirituale di Padre Pio da Pietrelcina"
description: "Appunti spirituali di Cleonice Morcaldi, figlia spirituale di Padre Pio da Pietrelcina"
keywords: ["Padre Pio", "direzione spirituale", "maternità spirituale", "sofferenza", "stimmate", "messa", "persecuzioni", "Sant'Uffizio", "Casa Sollievo della Sofferenza", "purgatorio", "Satana", "san Michele", "Madonna Addolorata", "morte di Padre Pio"]
bible_refs: ["Gen 3", "Gen 22", "Es 14", "Es 16", "Es 17", "Es 19", "Es 32", "Es 33", "Dt 32", "Dt 34", "2Re 2", "Tb 11", "Gdt 13", "Gb 1", "Sal 5", "Sal 17", "Sal 18", "Sal 22", "Sal 30", "Sal 37", "Sal 40", "Sal 42", "Sal 43", "Sal 46", "Sal 50", "Sal 51", "Sal 56", "Sal 69", "Sal 70", "Sal 71", "Sal 77", "Sal 91", "Sal 116", "Pr 8", "Pr 31", "Ct 2", "Ct 4", "Ct 8", "Is 1", "Is 5", "Is 29", "Is 38", "Is 40", "Is 53", "Lam 3", "Os 2", "Mt 3", "Mt 6", "Mt 8", "Mt 9", "Mt 10", "Mt 11", "Mt 12", "Mt 13", "Mt 14", "Mt 15", "Mt 17", "Mt 19", "Mt 21", "Mt 24", "Mt 25", "Mt 26", "Mt 27", "Mt 28", "Mc 5", "Mc 6", "Mc 9", "Mc 10", "Mc 14", "Mc 15", "Mc 16", "Lc 1", "Lc 2", "Lc 4", "Lc 7", "Lc 8", "Lc 9", "Lc 10", "Lc 12", "Lc 15", "Lc 16", "Lc 17", "Lc 19", "Lc 22", "Lc 24", "Gv 1", "Gv 3", "Gv 4", "Gv 6", "Gv 7", "Gv 8", "Gv 9", "Gv 10", "Gv 11", "Gv 12", "Gv 13", "Gv 14", "Gv 15", "Gv 16", "Gv 17", "Gv 19", "Gv 20", "Gv 21", "At 1", "At 2", "At 4", "At 6", "At 7", "Rm 5", "Rm 8", "Rm 9", "Rm 12", "1Cor 1", "1Cor 3", "2Cor 2", "2Cor 12", "Gal 2", "Gal 4", "Ef 4", "Col 3", "Eb 4", "Eb 5", "Gc 2", "1Gv 4", "Ap 6", "Ap 12", "Ap 14", "Ap 19", "Ap 21"]
book: true
font: "etbook"
outputs: ["html", "rss", "print"]
halftitle: true
copyrightPage: |
  *La mia vita vicino a Padre Pio. Appunti spirituali* — Cleonice Morcaldi, figlia spirituale di Padre Pio da Pietrelcina.

  Porting dal sorgente LaTeX (`aurea.sty`), con tutti i riferimenti scritturistici collegati alla [Bibbia di Gerusalemme](/book/bibbia-di-gerusalemme/) di questo sito.

  Composto in **ET Book** con `tufte.hugo`.
tufte:
  style: "latex"
  book:
    numberChapters: false
    continuous: false
    tocDepth: 0
  headings:
    number: 0
  print:
    paper: "a4"
---
