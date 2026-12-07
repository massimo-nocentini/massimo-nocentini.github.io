(* Chapter 9: US coin-change ways for 0..100 cents and integer composition counts. *)
Module[{
    blue = RGBColor[0.15, 0.35, 0.65],
    red = RGBColor[0.75, 0.2, 0.1],
    green = RGBColor[0.18, 0.52, 0.32],
    font = {FontFamily -> "Times", 10.2},
    gf, coins, pLeft, pRight, compRows},
  gf = Series[1/((1 - z) (1 - z^5) (1 - z^10) (1 - z^25) (1 - z^50)), {z, 0, 100}];
  coins = Table[{k, SeriesCoefficient[gf, k]}, {k, 0, 100}];
  pLeft = ListLinePlot[coins,
    PlotStyle -> Directive[blue, AbsoluteThickness[1.7]],
    Filling -> Axis, FillingStyle -> Opacity[0.12, blue],
    Epilog -> {
      {red, PointSize[0.028], Point[{{42, 31}, {100, 292}}]},
      Text[Style["42c -> 31", Sequence @@ font, red], {36, 72}],
      Text[Style["$1 -> 292", Sequence @@ font, red], {74, 275}]},
    Frame -> True, FrameStyle -> GrayLevel[0.35],
    FrameLabel -> {"cents n", "ways [z^n]"}, LabelStyle -> font,
    PlotLabel -> Style["US coin change: [z^n] prod 1/(1 - z^c)", Sequence @@ font],
    PlotRange -> {{0, 105}, {0, 315}}, AspectRatio -> 0.80, ImageSize -> 248];
  compRows = Table[Binomial[5, k - 1], {k, 1, 6}];
  pRight = Graphics[{
    Table[{green, EdgeForm[White], Rectangle[{k - 0.36, 0}, {k + 0.36, compRows[[k]]}],
      Text[Style[ToString[compRows[[k]]], FontFamily -> "Times", 9.0, GrayLevel[0.2]], {k, compRows[[k]] + 0.6}]},
      {k, 1, 6}],
    Text[Style["sum = 2^5 = 32", Sequence @@ font, green], {4.7, 10.4}]},
    PlotRange -> {{0.35, 6.65}, {0, 11.8}},
    Frame -> True, FrameStyle -> GrayLevel[0.35],
    FrameTicks -> {{Automatic, None}, {Table[{k, ToString[k]}, {k, 1, 6}], None}},
    FrameLabel -> {"number of parts k", "C(5, k-1)"}, LabelStyle -> font,
    PlotLabel -> Style["Compositions of n = 6 by parts k", Sequence @@ font],
    AspectRatio -> 0.80, ImageSize -> 248];
  GraphicsRow[{pLeft, pRight}, Spacings -> 12, ImageSize -> 520]]
