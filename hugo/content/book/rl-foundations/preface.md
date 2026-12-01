---
title: "Preface"
matter: front
unnumbered: true
weight: 10
label: "ch:preface"
---

{{< newthought "Reinforcement learning has many introductions" />}} and few books that are both rigorous and self-contained. Shie Mannor, Yishay Mansour and Aviv Tamar's *Reinforcement Learning: Foundations* grew out of a decade of advanced undergraduate courses at Tel Aviv University and the Technion to fill that gap: it develops the theory from deterministic decision processes to policy gradients and regret, proving what it states.{{< cite "mannor2025" >}} This companion follows its plan and its standard of proof, in a shorter form, and adds two things: every central algorithm and theorem is reproduced *symbolically* in the Wolfram Language, and each chapter ends with the developments that came after.

The book is organized around a handful of ideas:

- **Dynamic programming and the principle of optimality.** Backward induction, shortest paths and the Riccati recursion of the linear–quadratic regulator are one idea in three settings ({{< xref "ch:ddp" "full" >}}); in min-plus algebra it is literally the distributive law.
- **Occupancy measures.** The expected return depends on a policy only through how often it visits each state–action pair, so neither memory nor randomization helps ({{< xref "sec:ddp-policies" "full" >}}); the set of occupancy measures is a polytope, and optimizing over it is linear programming ({{< xref "ch:lp" "full" >}}).
- **Contraction.** The Bellman operators contract — in the max norm with discounting, after a fixed number of steps when termination is certain, in a weighted Euclidean norm when projected on features — so they have unique fixed points that iteration finds ({{< xref "ch:disc" "full" >}}, {{< xref "ch:epi" "full" >}}, {{< xref "ch:vfa" "full" >}}).
- **Concentration and optimism.** Samples estimate a model or a value with an error that concentration inequalities control, and the simulation lemma turns model errors into value errors; to explore, treat the unknown as favorably as it can be ({{< xref "ch:mb" "full" >}}, {{< xref "ch:regret" "full" >}}).
- **Stochastic approximation.** Model-free algorithms are noisy fixed-point iterations, which converge by the theory of Robbins and Monro, through contraction or through an ordinary differential equation ({{< xref "ch:mf" "full" >}}).
- **Performance difference.** How much better one policy is than another is a sum of advantages weighted by where the new policy goes; its infinitesimal form is the policy gradient theorem ({{< xref "ch:pg" "full" >}}).

The chapters follow the source's order, in three parts: planning (deterministic decision processes, Markov chains, MDPs with finite horizon, discounting and goals, and linear programming), learning (model-based and model-free), and large problems and online learning (value approximation, policy gradients, regret). The source's two prefaces, on modeling and on learning, are merged into the first chapter and the first section of {{< xref "ch:mb" "full" >}}. Proofs are written out, often by a shorter route than the source's, and where the source's argument has a gap or an error — a handful of cases, from a mixing-time constant to a misnamed algorithm — the text gives a correct version and a sidenote says what changed. Each chapter ends with exercises and their solutions.

## Algorithms, Reproduced Symbolically {#sec:preface-wolfram}

The central algorithms and results are reproduced in the Wolfram Language, *symbolically* wherever possible: dynamic programming is shown to be the distributive law of min-plus algebra on a graph with symbolic costs; the Riccati recursion is checked against brute-force minimization; the stationary distribution of the general two-state chain, the value of every policy of a small MDP, and the fixed point of temporal-difference learning are computed in closed form as functions of their parameters; the policy gradient theorem is verified against direct differentiation; forward and backward TD($\lambda$) are shown to agree on a symbolic episode. Where simulation is unavoidable — R-MAX exploring a river, bandit algorithms accumulating regret — it is run with fixed seeds and shown in a figure. These checks run in the JavaScript mode of [`wolfram-ws-bridge`](https://github.com/massimo-nocentini/wolfram-ws-bridge), one expression at a time, so that every intermediate object is displayed as it is built; every formula shown under a code block is the kernel's own output, typeset with KaTeX, and a margin note says what it means. {{< xref "ch:notation" "full" >}} explains the conventions.

## Beyond the Book {#sec:preface-beyond}

The source's bibliography stops around 2024. Where a chapter's ideas have grown into something important — strongly polynomial policy iteration and anchored value iteration, minimax sample complexities and regret bounds, the shortest-path algorithms that broke the sorting barrier, finite-time analyses of temporal-difference learning, the theory of policy gradient methods and their use in aligning language models — a closing section says so, briefly and with the primary sources. Each chapter was reviewed by a second model, Gemini, acting as co-author; its findings, checked one by one, corrected several mistakes of both the source and the first drafts.
