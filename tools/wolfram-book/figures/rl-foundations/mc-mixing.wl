(* Mixing of the lazy random walk on a cycle of 12 states: d(t) = max_x ||P^t(x,.) - mu||_TV,
   dbar(t) = max_{x,y} ||P^t(x,.) - P^t(y,.)||_TV, and the bound 2^-floor(t/tmix). *)
Module[{n = 12, P, rows, d, dbar, tm, ts = Range[0, 120], red = RGBColor[0.75, 0.2, 0.1],
    blue = RGBColor[0.15, 0.35, 0.65], font = {FontFamily -> "Times", 12}},
  P = N[Table[Which[i == j, 1/2, Mod[i - j, n] == 1 || Mod[j - i, n] == 1, 1/4, True, 0], {i, n}, {j, n}]];
  rows = NestList[# . P &, IdentityMatrix[n], Last[ts]];
  d = Map[Max[Total[Abs[# - 1./n], {2}]/2] &, rows];
  dbar = Map[Function[M, Max[Table[Total[Abs[M[[x]] - M[[y]]]]/2, {x, n}, {y, n}]]], rows];
  tm = First[FirstPosition[d, _?(# <= 1/4 &)]] - 1;
  ListLogPlot[{Transpose[{ts, dbar}], Transpose[{ts, d}], Transpose[{ts, 2.^-Floor[ts/tm]}]}, Joined -> True,
    PlotStyle -> {{blue, AbsoluteThickness[1.6]}, {Black, AbsoluteThickness[1.6]}, {red, AbsoluteThickness[1.3]}},
    PlotRange -> {{0, 120}, {10^-4, 1.2}}, Frame -> True, Axes -> False, FrameLabel -> {"t", "distance"},
    FrameStyle -> GrayLevel[0.3], LabelStyle -> font,
    Epilog -> {Text[Style["bound", Sequence @@ font, red], Scaled[{0.66, 0.8}]],
      Text[Style[Row[{OverBar["d"], "(t)"}], Sequence @@ font, blue], Scaled[{0.4, 0.66}]],
      Text[Style["d(t)", Sequence @@ font, Black], Scaled[{0.38, 0.28}]]},
    AspectRatio -> 0.62, ImageSize -> 440]]
