---
title: "Reinforcement Learning: An Introduction"
author: "Richard S. Sutton and Andrew G. Barto"
publisher: "MIT Press"
description: "Reinforcement Learning: An Introduction by Richard S. Sutton and Andrew G. Barto (second edition, 2018): a concise study companion with derivations, proofs, algorithms reproduced symbolically in the Wolfram Language, the state of the art that followed the book, and exercises."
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
  src: "images/reinforcement-learning/frontispiece.svg"
  alt: "A five-by-five grid of shaded cells, each showing its optimal value and arrows for the optimal actions; the darkest cell, A, has value 24.4 and arrows in all four directions"
  caption: "*Frontispiece.* The gridworld of Sutton and Barto’s Example 3.5 solved: every action from $A$ jumps to $A'$ with reward $+10$, every action from $B$ jumps to $B'$ with reward $+5$, bumping into the border costs $-1$, and $\\gamma = 0.9$. Each cell shows the optimal value $v_*(s)$, computed by value iteration in the Wolfram Language, and arrows for all the actions greedy with respect to it — the optimal policies."
epigraphs:
  - quote: "Of several responses made to the same situation, those which are accompanied or closely followed by satisfaction to the animal will, other things being equal, be more firmly connected with the situation, so that, when it recurs, they will be more likely to recur."
    author: "Edward L. Thorndike"
    work: "Animal Intelligence (1911)"
  - quote: "An optimal policy has the property that whatever the initial state and initial decision are, the remaining decisions must constitute an optimal policy with regard to the state resulting from the first decision."
    author: "Richard Bellman"
    work: "Dynamic Programming (1957)"
copyrightPage: |
  *Study companion and conceptual exposition* of Richard S. Sutton and Andrew G. Barto, *Reinforcement Learning: An Introduction*, second edition (MIT Press, 2018, ISBN 978-0-262-03924-6), prepared by Massimo Nocentini. The original book is freely available from its authors at [incompleteideas.net](http://incompleteideas.net/book/the-book-2nd.html).

  This Hugo book is an independent pedagogical guide written to clarify the ideas, derivations and algorithms of the original and to connect them to later developments; it is not a reproduction of the original work. Every Wolfram Language output shown was produced by the Wolfram Engine through `wolfram-ws-bridge`.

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
