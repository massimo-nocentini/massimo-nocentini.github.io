---
# Ported from the Tufte-LaTeX book (tufte-book, pinocchio.sty): each \puntata
# is an unnumbered chapter, quotations (citazione) are italic blockquotes with
# their source in a margin note, \rif, \cfr and \footcite are sidenotes,
# every Bible reference links to the site's Bibbia di Gerusalemme, and the back
# matter holds the bibliography and biblical index.
title: "L’avventura di Pinocchio"
subtitle: "Rileggere le *Avventure di Pinocchio* in dieci puntate"
author: "Franco Nembrini"
publisher: "TV2000, 2016–2017"
description: "Le dieci puntate del ciclo televisivo di TV2000 in cui Franco Nembrini rilegge Le avventure di Pinocchio di Collodi sulla traccia di Contro Maestro Ciliegia del cardinale Giacomo Biffi: la storia di un figlio che fugge dal padre ed è cercato fino al ritorno a casa."
keywords: ["Franco Nembrini", "Pinocchio", "Carlo Collodi", "Giacomo Biffi", "Contro Maestro Ciliegia", "Geppetto", "Mastro Ciliegia", "Grillo parlante", "Mangiafuoco", "Gatto e Volpe", "Fata Turchina", "Lucignolo", "Paese dei balocchi", "Pesce-cane", "origine", "mistero", "razionalismo", "paura", "nemico", "creazione", "nome", "figlio", "padre", "padrone", "orgoglio", "peccato originale", "libertà", "giustizia", "potere", "coscienza", "cuore", "incarnazione", "gratitudine", "dolore", "educazione", "obbedienza", "menzogna", "morte e resurrezione", "Chiesa", "principio sacramentale", "confessione", "misericordia", "perdono", "responsabilità", "lavoro", "battesimo", "Aleksandr Filonenko", "Thomas Stearns Eliot", "Dante", "Luigi Giussani", "TV2000"]
bible_refs: ["Gen 1", "Gen 2", "Gen 11", "Es 3", "Es 32", "Sal 19", "Is 43", "Is 49", "Os 11", "Mt 4", "Mt 8", "Mt 10", "Mt 13", "Mt 14", "Mt 16", "Mt 19", "Mt 21", "Mt 22", "Mt 25", "Mt 26", "Mt 27", "Mc 6", "Mc 12", "Mc 15", "Lc 12", "Lc 15", "Lc 16", "Lc 20", "Lc 22", "Lc 23", "Lc 24", "Gv 1", "Gv 2", "Gv 6", "Gv 12", "Gv 13", "Gv 19", "Gv 20", "Rm 8", "Rm 13", "1Cor 13", "Fil 2", "2Ts 3", "1Pt 5", "2Pt 3", "1Gv 3", "Ap 3"]
book: true
font: "etbook"
outputs: ["html", "rss", "print"]
halftitle: true
epigraphs:
  - quote: |
      C’era una volta…\
      — Un re! — diranno subito i miei piccoli lettori.\
      No, ragazzi, avete sbagliato.\
      C’era una volta un pezzo di legno.
    author: "Carlo Collodi"
    work: "Le avventure di Pinocchio, I"
copyrightPage: |
  Franco Nembrini, *L’avventura di Pinocchio* — Le puntate trasmesse da TV2000, 2016–2017.

  Il testo delle puntate è la trascrizione rivista del parlato; i riferimenti ai video e alle opere citate sono raccolti nella bibliografia, e tutti i riferimenti scritturistici sono collegati alla [Bibbia di Gerusalemme](/book/bibbia-di-gerusalemme/) di questo sito.

  Composto in **ET Book** con `tufte.hugo`.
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
