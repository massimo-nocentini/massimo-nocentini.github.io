(* Dependencies between the chapters of the companion (an arrow from A to B: B uses A). *)
Module[{pos, names, edges, box, w = 1.15, h = 0.28, font = {FontFamily -> "Times", 11}},
  pos = <|2 -> {-0.3, 5}, 3 -> {2.5, 5}, 4 -> {1.1, 4}, 5 -> {1.1, 3}, 6 -> {-0.7, 2}, 7 -> {2.0, 2}, 8 -> {4.7, 2},
    9 -> {4.7, 1}, 12 -> {7.4, 1}, 10 -> {4.7, 0}, 11 -> {1.1, -1}|>;
  names = <|2 -> "2 Deterministic", 3 -> "3 Markov Chains", 4 -> "4 MDPs", 5 -> "5 Discounted", 6 -> "6 Episodic",
    7 -> "7 Linear Programming", 8 -> "8 Model-Based", 9 -> "9 Model-Free", 10 -> "10 Value Approx.", 11 -> "11 Policy Gradients", 12 -> "12 Regret"|>;
  edges = {2 -> 4, 3 -> 4, 4 -> 5, 5 -> 6, 5 -> 7, 5 -> 8, 8 -> 9, 9 -> 10, 6 -> 11, 10 -> 11, 8 -> 12};
  box = Function[k, {EdgeForm[GrayLevel[0.4]], White, Rectangle[pos[k] - {w, h}, pos[k] + {w, h}, RoundingRadius -> 0.08],
     Black, Text[Style[names[k], Sequence @@ font], pos[k]]}];
  Graphics[{
    {GrayLevel[0.35], Arrowheads[0.022], Map[Function[e, With[{a = pos[e[[1]]], b = pos[e[[2]]]}, With[{u = Normalize[b - a]},
      Arrow[{a + u Min[h/Max[Abs[u[[2]]], 10^-6], w/Max[Abs[u[[1]]], 10^-6]], b - u Min[h/Max[Abs[u[[2]]], 10^-6], w/Max[Abs[u[[1]]], 10^-6]]}]]]], edges]},
    Map[box, Keys[pos]]}, ImageSize -> 540, PlotRange -> {{-2.0, 8.7}, {-1.5, 5.5}}]]
