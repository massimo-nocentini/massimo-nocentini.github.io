(* Ch. X Games of Survival (d = 8, M = {{-1, 2}, {1, -2}}) &
   Ratio Min-Max Convergence for A = {{4, 1}, {1, 4}}, B = {{2, 3}, {2, 1}} (exact mixed value u* = 5/4). *)
Module[{val2, d = 8, step, fSurv, fStatic, At, Bt, uIter, uStar = 5/4,
    red = RGBColor[0.75, 0.2, 0.1], blue = RGBColor[0.15, 0.35, 0.65],
    font = {FontFamily -> "Times", 11}},
  val2 = Function[M, With[{a = M[[1, 1]], b = M[[1, 2]], c = M[[2, 1]], dd = M[[2, 2]]},
    With[{mm = Max[Min[a, b], Min[c, dd]], mx = Min[Max[a, c], Max[b, dd]]},
      If[mm == mx, mm, (a dd - b c)/(a + dd - b - c)]]]];
  (* Survival value iteration for d = 8, M = {{-1, 2}, {1, -2}} *)
  step = Function[v, Table[
    With[{get = Function[k, Which[k <= 0, 0., k >= d, 1., True, v[[k]]]]},
      val2[{{get[x - 1], get[x + 2]}, {get[x + 1], get[x - 2]}}]],
    {x, 1, d - 1}]];
  fSurv = Join[{0.}, Nest[step, ConstantArray[0., d - 1], 120], {1.}];
  (* Static single-stage minimax strategy: p = (1/2, 1/2), q = (2/3, 1/3) -> transition probs:
     -1 w.p. 1/3, +2 w.p. 1/6, +1 w.p. 1/3, -2 w.p. 1/6 *)
  fStatic = Join[{0.}, Nest[Function[v, Table[
    With[{get = Function[k, Which[k <= 0, 0., k >= d, 1., True, v[[k]]]]},
      (1/3) get[x - 1] + (1/6) get[x + 2] + (1/3) get[x + 1] + (1/6) get[x - 2]],
    {x, 1, d - 1}]], ConstantArray[0., d - 1], 150], {1.}];
  (* Ratio minimax iteration for genuine mixed saddle point u* = 5/4 *)
  At = {{4, 1}, {1, 4}}/4.; Bt = {{2, 3}, {2, 1}}/4.;
  uIter = NestList[Function[u, val2[At + (1. - Bt) u]], 0., 16];
  GraphicsRow[{
    ListLinePlot[{
      Table[{x, fSurv[[x + 1]]}, {x, 0, d}],
      Table[{x, fStatic[[x + 1]]}, {x, 0, d}]},
      PlotStyle -> {Directive[blue, AbsoluteThickness[1.8]], Directive[GrayLevel[0.45], AbsoluteThickness[1.3], Dashing[{0.025, 0.015}]]},
      PlotMarkers -> {{Graphics[{blue, Disk[]}], 0.032}, None},
      Frame -> True, FrameLabel -> {"initial wealth x", "survival probability f(x)"},
      FrameStyle -> GrayLevel[0.35], LabelStyle -> font,
      PlotRange -> {{-0.2, 8.2}, {-0.04, 1.05}}, AspectRatio -> 0.85, ImageSize -> 245,
      Epilog -> {
        Text[Style["optimal survival f(x)", Sequence @@ font, blue], {2.8, 0.85}],
        Text[Style["static 1-stage strategy", Sequence @@ font, GrayLevel[0.4]], {5.2, 0.35}]}],
    ListLogPlot[Table[{n, Abs[uIter[[n + 1]] - N[uStar]]}, {n, 0, 14}],
      Joined -> True,
      PlotStyle -> Directive[red, AbsoluteThickness[1.8]],
      PlotMarkers -> {Graphics[{red, Disk[]}], 0.032},
      Frame -> True, FrameLabel -> {"iteration n", "|u_n - u*|"},
      FrameStyle -> GrayLevel[0.35], LabelStyle -> font,
      PlotRange -> {{0, 14.5}, {10^-6, 3}}, AspectRatio -> 0.85, ImageSize -> 245,
      Epilog -> {Text[Style["u* = 5/4 (mixed)", Sequence @@ font, red], {9.8, 0.18}]}]},
    Spacings -> 12, ImageSize -> 520]]
