---
# Ported from the LaTeX book (aurea.sty, indicebiblico): each \incontro is a
# numbered chapter, each \subsection an h2, quotations (citazione) are blockquotes
# in italics with their source in a margin note, \rif, \cfr and \incipit link
# to the site's Bibbia di Gerusalemme, artwork figures live in hugo/assets/images,
# and the back matter reproduces the biblical index.
title: "La via della bellezza"
subtitle: "Quaresimale 2026 alla Santa Casa di Loreto"
author: "Autori vari"
publisher: "a cura di Massimo Nocentini"
description: "Le cinque catechesi del Quaresimale 2026 alla Santa Casa di Loreto: la bellezza che risplende, che risana, che apre gli occhi, che risorge e che perdona."
keywords: ["Quaresima", "Loreto", "Santa Casa", "bellezza", "sguardo", "luce", "conversione", "Trasfigurazione", "Samaritana", "acqua viva", "sete", "cieco nato", "verità", "Lazzaro", "risurrezione", "comunità", "perdono", "Maria Maddalena", "Pietro", "Giovanni", "fede", "Eucaristia", "adorazione", "Emmaus", "Compieta", "Franco Nembrini", "padre Ermes Ronchi", "suor Maria Gloria Riva", "don Alessandro Bonetti", "Dante", "Paradiso XXXIII", "san Bernardo", "von Balthasar", "Simone Weil", "Pascal", "Dostoevskij", "Magritte", "Caravaggio", "Savoldo", "Burnand"]
bible_refs: ["Gen 1", "Gen 3", "Gen 4", "Gen 15", "Es 22", "Sal 30", "Sal 118", "Sal 143", "Sap 3", "Mt 4", "Mt 5", "Mt 7", "Mt 10", "Mt 13", "Mt 17", "Mc 7", "Mc 16", "Lc 2", "Lc 8", "Lc 18", "Lc 24", "Gv 2", "Gv 4", "Gv 9", "Gv 11", "Gv 12", "Gv 13", "Gv 16", "Gv 18", "Gv 19", "Gv 20", "At 9", "Eb 1", "Eb 12", "1Gv 4"]
book: true
font: "etbook"
outputs: ["html", "rss", "print"]
halftitle: true
copyrightPage: |
  *La via della bellezza. Quaresimale 2026 alla Santa Casa di Loreto* — Autori vari (24 febbraio – 31 marzo 2026), a cura di Massimo Nocentini.

  Le cinque catechesi del Quaresimale 2026 alla Santa Casa di Loreto. Porting dal sorgente LaTeX (`aurea.sty`), con tutti i riferimenti scritturistici collegati alla [Bibbia di Gerusalemme](/book/bibbia-di-gerusalemme/) di questo sito.

  Composto in **ET Book** con `tufte.hugo`.
tufte:
  style: "latex"
  book:
    numberChapters: true
    continuous: false
    tocDepth: 1
  headings:
    number: 2
  print:
    paper: "a4"
---
