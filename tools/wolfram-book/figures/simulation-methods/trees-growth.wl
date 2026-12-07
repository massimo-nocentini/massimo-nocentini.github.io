(* Chapter 10: Log-scale combinatorial growth of recursive algebraic types. *)
Module[{
    blue = RGBColor[0.15, 0.35, 0.65],
    red = RGBColor[0.75, 0.2, 0.1],
    green = RGBColor[0.18, 0.52, 0.32],
    amber = RGBColor[0.82, 0.52, 0.1],
    purple = RGBColor[0.48, 0.24, 0.58],
    font = {FontFamily -> "Times", 10.5},
    ns = Range[1, 12], fib, motz, cat, lsch, bsch, fuss},
  fib = Table[{n, Log10[Fibonacci[n + 2]]}, {n, ns}];
  motz = Table[{n, Log10[Sum[Binomial[n, 2 k] CatalanNumber[k], {k, 0, Floor[n/2]}]]}, {n, ns}];
  cat = Table[{n, Log10[CatalanNumber[n]]}, {n, ns}];
  lsch = Table[{n, Log10[SeriesCoefficient[(1 + x - Sqrt[1 - 6 x + x^2])/4, {x, 0, n}]]}, {n, ns}];
  bsch = Table[{n, Log10[SeriesCoefficient[(1 - x - Sqrt[1 - 6 x + x^2])/2, {x, 0, n}]]}, {n, ns}];
  fuss = Table[{n, Log10[Binomial[3 n, n]/(2 n + 1)]}, {n, ns}];
  ListLinePlot[{fuss, bsch, lsch, cat, motz, fib},
    PlotStyle -> {
      Directive[red, AbsoluteThickness[1.9]],
      Directive[purple, Dashed, AbsoluteThickness[1.6]],
      Directive[amber, AbsoluteThickness[1.7]],
      Directive[blue, AbsoluteThickness[1.7]],
      Directive[green, AbsoluteThickness[1.6]],
      Directive[GrayLevel[0.45], AbsoluteThickness[1.4]]},
    Mesh -> All, MeshStyle -> PointSize[0.014],
    Epilog -> {
      Text[Style["Fuss-Catalan (6.75^n)", Sequence @@ font, red], {9.1, 8.7}],
      Text[Style["Large Schroder (5.83^n)", Sequence @@ font, purple], {9.2, 7.65}],
      Text[Style["Little Schroder", Sequence @@ font, amber], {10.2, 6.25}],
      Text[Style["Catalan (4^n)", Sequence @@ font, blue], {10.4, 5.05}],
      Text[Style["Motzkin (3^n)", Sequence @@ font, green], {10.4, 3.65}],
      Text[Style["Fibonacci (1.62^n)", Sequence @@ font, GrayLevel[0.35]], {10.0, 1.85}]},
    Frame -> True, FrameStyle -> GrayLevel[0.35],
    FrameLabel -> {"size n", "log10 [x^n]"}, LabelStyle -> font,
    PlotLabel -> Style["Growth rates of Burge recursive type specifications", Sequence @@ font],
    PlotRange -> {{1, 12.6}, {0, 9.6}}, AspectRatio -> 0.56, ImageSize -> 520]]
