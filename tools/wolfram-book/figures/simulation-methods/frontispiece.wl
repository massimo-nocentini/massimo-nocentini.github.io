(* Frontispiece: Four signatures of Symbolic Simulation Methods. *)
Module[{
    blue = RGBColor[0.15, 0.35, 0.65],
    red = RGBColor[0.75, 0.2, 0.1],
    green = RGBColor[0.18, 0.52, 0.32],
    amber = RGBColor[0.82, 0.52, 0.1],
    purple = RGBColor[0.48, 0.24, 0.58],
    font = {FontFamily -> "Times", 9.5},
    p1, p2, p3, p4, gLog, xs, harm, seqs, eps},
  gLog[m_, z_] := Sum[(-1)^(j + 1) (z - 1)^j/j, {j, 1, m - 1}];
  p1 = Plot[{Log[z], gLog[2, z], gLog[4, z], gLog[8, z]}, {z, 0.15, 2.2},
    PlotStyle -> {
      Directive[Black, AbsoluteThickness[1.8]],
      Directive[GrayLevel[0.6], Dashed, AbsoluteThickness[1.1]],
      Directive[blue, AbsoluteThickness[1.3]],
      Directive[red, AbsoluteThickness[1.5]]},
    Epilog -> {red, PointSize[0.032], Point[{1, 0}]},
    PlotRange -> {{0.15, 2.2}, {-2.0, 1.0}},
    Frame -> True, FrameStyle -> GrayLevel[0.35],
    FrameLabel -> {"z", "g_m(z)"}, PlotLabel -> Style["Hermite g_m(z) -> ln z", Sequence @@ font],
    LabelStyle -> font, AspectRatio -> 0.78, ImageSize -> 205];
  harm = Table[{k, N[HarmonicNumber[k]]}, {k, 0, 7}];
  p2 = ListPlot[harm,
    Joined -> True, Mesh -> All,
    PlotStyle -> Directive[blue, AbsoluteThickness[1.5]],
    MeshStyle -> Directive[red, PointSize[0.032]],
    Filling -> Axis, FillingStyle -> Opacity[0.12, blue],
    Frame -> True, FrameStyle -> GrayLevel[0.35],
    FrameLabel -> {"k", "H_k"}, PlotLabel -> Style["Harmonic diagonal of X_C X_P^{-1}", Sequence @@ font],
    LabelStyle -> font, PlotRange -> {{-0.3, 7.3}, {0, 2.9}}, AspectRatio -> 0.78, ImageSize -> 205];
  seqs = {
    Table[{n, Log10[Fibonacci[n + 2]]}, {n, 1, 10}],
    Table[{n, Log10[Sum[Binomial[n, 2 k] CatalanNumber[k], {k, 0, Floor[n/2]}]]}, {n, 1, 10}],
    Table[{n, Log10[CatalanNumber[n]]}, {n, 1, 10}],
    Table[{n, Log10[SeriesCoefficient[(1 + x - Sqrt[1 - 6 x + x^2])/4, {x, 0, n}]]}, {n, 1, 10}],
    Table[{n, Log10[Binomial[3 n, n]/(2 n + 1)]}, {n, 1, 10}]};
  p3 = ListLinePlot[seqs,
    PlotStyle -> {
      Directive[GrayLevel[0.45], AbsoluteThickness[1.2]],
      Directive[green, AbsoluteThickness[1.3]],
      Directive[blue, AbsoluteThickness[1.5]],
      Directive[amber, AbsoluteThickness[1.5]],
      Directive[red, AbsoluteThickness[1.6]]},
    Frame -> True, FrameStyle -> GrayLevel[0.35],
    FrameLabel -> {"n", "log10 a_n"}, PlotLabel -> Style["Recursive type growth", Sequence @@ font],
    LabelStyle -> font, PlotRange -> {{1, 10}, {0, 6.2}}, AspectRatio -> 0.78, ImageSize -> 205];
  eps = Table[{Cos[2 Pi k/3], Sin[2 Pi k/3]}, {k, 0, 2}];
  p4 = Graphics[{
    {GrayLevel[0.75], AbsoluteThickness[0.9], Circle[{0, 0}, 1]},
    {GrayLevel[0.82], AbsoluteThickness[0.6], Line[{{-1.28, 0}, {1.28, 0}}], Line[{{0, -1.25}, {0, 1.25}}]},
    {blue, Opacity[0.12], Polygon[eps]},
    {blue, AbsoluteThickness[1.4], Line[Append[eps, First[eps]]]},
    {red, PointSize[0.042], Point[eps]},
    Text[Style["1", Sequence @@ font, Black], {1.15, 0.14}],
    Text[Style["w", Sequence @@ font, Black], {-0.62, 1.04}],
    Text[Style["w^2", Sequence @@ font, Black], {-0.64, -1.04}],
    Text[Style["1 + w + w^2 = 0", Sequence @@ font, GrayLevel[0.3]], {0.0, -1.32}]},
    PlotRange -> {{-1.4, 1.4}, {-1.45, 1.32}},
    Frame -> True, FrameTicks -> None, FrameStyle -> GrayLevel[0.35],
    PlotLabel -> Style["Mod-3 multisection roots", Sequence @@ font],
    AspectRatio -> 0.78, ImageSize -> 205];
  GraphicsGrid[{{p1, p2}, {p3, p4}}, Spacings -> {10, 10}, ImageSize -> 430]]
