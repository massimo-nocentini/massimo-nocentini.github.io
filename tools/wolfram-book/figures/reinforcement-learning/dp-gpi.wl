(* Generalized policy iteration in the value plane of the recycling robot (alpha = 4/5,
   beta = 3/5, r_search = 2, r_wait = 1, gamma = 9/10): the values of the six deterministic
   policies, the path of policy iteration started at (wait, wait), and value iteration from 0. *)
Module[{P = {{{4/5, 1/5}, {1, 0}}, {{2/5, 3/5}, {0, 1}, {1, 0}}}, R = {{2, 1}, {0, 1, 0}}, g = 9/10,
    q, ev, pols, names, pts, pi, vi, red = RGBColor[0.75, 0.2, 0.1], blue = RGBColor[0.15, 0.35, 0.65],
    font = {FontFamily -> "Times", 12}},
  q = Function[v, Table[R[[s, a]] + g P[[s, a]] . v, {s, 2}, {a, Length[R[[s]]]}]];
  ev = Function[pol, LinearSolve[IdentityMatrix[2] - g Table[P[[s, pol[[s]]]], {s, 2}], Table[R[[s, pol[[s]]]], {s, 2}]]];
  pols = Tuples[{{1, 2}, {1, 2, 3}}];
  names = {"search", "wait", "recharge"};
  pts = Map[ev, pols];
  pi = Map[ev, {{2, 2}, {1, 2}, {1, 3}}];
  vi = NestList[Function[v, Map[Max, q[v]]], {0, 0}, 40];
  Graphics[{
    {GrayLevel[0.85], Line[{{0, 0}, {18, 18}}]},
    {blue, AbsoluteThickness[1], Line[N[vi]], PointSize[0.009], Point[N[vi]]},
    {red, AbsoluteThickness[1.6], Arrowheads[0.03], Arrow[N[{pi[[1]], pi[[2]]}]], Arrow[N[{pi[[2]], pi[[3]]}]]},
    {Black, PointSize[0.016], Point[N[pts]]},
    MapThread[Text[Style[Row[{names[[#1[[1]]]], ", ", names[[#1[[2]]]]}], Sequence @@ font, GrayLevel[0.25]], N[#2], #3] &,
      {pols, pts, {{-1.1, 0}, {-1.1, 0.4}, {-0.2, 1.8}, {-1.1, 0}, {0, -1.7}, {-1.1, 0}}}],
    Text[Style["policy iteration", Sequence @@ font, red], {11.2, 13.4}],
    Text[Style["value iteration", Sequence @@ font, blue], {6.5, 3.2}]},
   Frame -> True, FrameLabel -> {"v(high)", "v(low)"}, FrameStyle -> GrayLevel[0.3], LabelStyle -> font,
   PlotRange -> {{-0.5, 21.5}, {-0.5, 17}}, AspectRatio -> 0.8, ImageSize -> 480]
]
