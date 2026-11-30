(* Gambler's problem, goal 100, p_h = 2/5. Left: synchronous value-iteration sweeps 1, 2, 3 from
   v_0 = 0 and the exact optimal value function (bold play, solved in rationals). Right: every
   optimal stake at every capital, found by exact comparison with v_*. *)
Module[{n = 100, ph = 2/5, vstar, sweep, sweeps, stakes, font = {FontFamily -> "Times", 12},
    red = RGBColor[0.75, 0.2, 0.1], left, right},
  vstar = Module[{v, eqs},
    eqs = Table[v[s] == If[s <= n - s, ph v[2 s], ph + (1 - ph) v[2 s - n]], {s, 1, n - 1}] /. {v[0] -> 0, v[n] -> 1};
    Join[{0}, Table[v[s], {s, 1, n - 1}] /. First[Solve[eqs, Table[v[s], {s, 1, n - 1}]]], {1}]];
  sweep = Function[w, Join[{0}, Table[Max[Table[ph w[[s + a + 1]] + (1 - ph) w[[s - a + 1]], {a, 1, Min[s, n - s]}]], {s, 1, n - 1}], {1}]];
  sweeps = NestList[sweep, N[Join[ConstantArray[0, n], {1}]], 3];
  stakes = Flatten[Table[With[{q = Table[ph vstar[[s + a + 1]] + (1 - ph) vstar[[s - a + 1]], {a, 1, Min[s, n - s]}]},
      Map[{s, #} &, Flatten[Position[q, Max[q]]]]], {s, 1, n - 1}], 1];
  left = ListLinePlot[Append[Table[Transpose[{Range[1, n - 1], sweeps[[k + 1, 2 ;; n]]}], {k, 3}], Transpose[{Range[1, n - 1], N[vstar[[2 ;; n]]]}]],
    PlotStyle -> {Directive[GrayLevel[0.75], AbsoluteThickness[1]], Directive[GrayLevel[0.55], AbsoluteThickness[1]],
      Directive[GrayLevel[0.35], AbsoluteThickness[1]], Directive[red, AbsoluteThickness[1.4]]},
    Frame -> True, FrameLabel -> {"capital s", "value"}, FrameStyle -> GrayLevel[0.3], LabelStyle -> font,
    PlotRange -> {{0, 100}, {0, 1}}, AspectRatio -> 0.75, ImageSize -> 330,
    Epilog -> {Text[Style["sweep 1", Sequence @@ font, GrayLevel[0.5]], {80, 0.32}],
      Text[Style["\!\(\*SubscriptBox[\(v\), \(*\)]\)", Sequence @@ font, red], {30, 0.38}]}];
  right = ListPlot[stakes, PlotStyle -> Directive[Black, PointSize[0.012]], Frame -> True,
    FrameLabel -> {"capital s", "optimal stakes"}, FrameStyle -> GrayLevel[0.3], LabelStyle -> font,
    PlotRange -> {{0, 100}, {0, 52}}, AspectRatio -> 0.75, ImageSize -> 330];
  GraphicsRow[{left, right}, Spacings -> 20, ImageSize -> 680]
]
