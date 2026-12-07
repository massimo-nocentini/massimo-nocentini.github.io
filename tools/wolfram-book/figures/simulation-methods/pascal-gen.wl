(* Chapter 5: Growth of first columns of P^2, e^P (Bell), and e^H across generators. *)
Module[{
    blue = RGBColor[0.15, 0.35, 0.65],
    red = RGBColor[0.75, 0.2, 0.1],
    green = RGBColor[0.18, 0.52, 0.32],
    amber = RGBColor[0.82, 0.52, 0.1],
    purple = RGBColor[0.48, 0.24, 0.58],
    font = {FontFamily -> "Times", 10.5},
    colH, ns = Range[0, 7], bell, p2, hOnes, hTri, hFib, hCat, pLeft, pRight},
  colH[seq_] := Table[Product[seq[[j]], {j, 1, n}]/n!, {n, 0, 7}];
  bell = Table[{n, Log10[BellB[n]]}, {n, 0, 7}];
  p2 = Table[{n, Log10[2^n]}, {n, 0, 7}];
  hOnes = Table[{n, Log10[colH[ConstantArray[1, 7]][[n + 1]]]}, {n, 0, 7}];
  hTri = Table[{n, Log10[colH[Table[k (k + 1)/2, {k, 1, 7}]][[n + 1]]]}, {n, 0, 7}];
  hFib = Table[{n, Log10[colH[Table[Fibonacci[k], {k, 1, 7}]][[n + 1]]]}, {n, 0, 7}];
  hCat = Table[{n, Log10[colH[Table[CatalanNumber[k - 1], {k, 1, 7}]][[n + 1]]]}, {n, 0, 7}];
  pLeft = ListLinePlot[{bell, p2},
    PlotStyle -> {Directive[red, AbsoluteThickness[1.8]], Directive[blue, AbsoluteThickness[1.6]]},
    Mesh -> All,
    Epilog -> {
      Text[Style["Bell B_n (e^P/e)", Sequence @@ font, red], {4.6, 2.7}],
      Text[Style["2^n (P^2)", Sequence @@ font, blue], {5.3, 1.35}]},
    PlotRange -> {{0, 7.2}, {-0.1, 3.2}},
    Frame -> True, FrameStyle -> GrayLevel[0.35],
    FrameLabel -> {"n", "log10 entry"}, LabelStyle -> font,
    PlotLabel -> Style["First column of P^2 vs. e^P / e", Sequence @@ font],
    AspectRatio -> 0.82, ImageSize -> 248];
  pRight = ListLinePlot[{hTri, hCat, hFib, hOnes},
    PlotStyle -> {
      Directive[red, AbsoluteThickness[1.7]],
      Directive[purple, AbsoluteThickness[1.6]],
      Directive[green, AbsoluteThickness[1.6]],
      Directive[blue, Dashed, AbsoluteThickness[1.4]]},
    Mesh -> All,
    Epilog -> {
      Text[Style["triangular", Sequence @@ font, red], {5.0, 2.4}],
      Text[Style["Catalan", Sequence @@ font, purple], {5.5, 1.05}],
      Text[Style["Fibonacci", Sequence @@ font, green], {5.2, -0.35}],
      Text[Style["all-ones (1/n!)", Sequence @@ font, blue], {4.6, -2.5}]},
    PlotRange -> {{0, 7.2}, {-4.0, 3.0}},
    Frame -> True, FrameStyle -> GrayLevel[0.35],
    FrameLabel -> {"n", "log10 (e^H)_{n,0}"}, LabelStyle -> font,
    PlotLabel -> Style["First column of e^H across generators h_k", Sequence @@ font],
    AspectRatio -> 0.82, ImageSize -> 248];
  GraphicsRow[{pLeft, pRight}, Spacings -> 12, ImageSize -> 520]]
