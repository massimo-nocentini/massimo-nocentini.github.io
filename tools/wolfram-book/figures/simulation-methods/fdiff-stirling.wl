(* Chapter 1: Monomials x^n vs falling factorials (x)_n and Stirling II triangle heatmap. *)
Module[{
    blue = RGBColor[0.15, 0.35, 0.65],
    red = RGBColor[0.75, 0.2, 0.1],
    font = {FontFamily -> "Times", 10.2},
    pLeft, pRight, s2, mx, colfn},
  pLeft = Plot[{x^2, FactorialPower[x, 2], x^3, FactorialPower[x, 3]}, {x, 0, 3.6},
    PlotStyle -> {
      Directive[blue, Dashed, AbsoluteThickness[1.3]],
      Directive[blue, AbsoluteThickness[1.8]],
      Directive[red, Dashed, AbsoluteThickness[1.3]],
      Directive[red, AbsoluteThickness[1.8]]},
    Epilog -> {
      {blue, PointSize[0.025], Point[{{0, 0}, {1, 0}}]},
      {red, PointSize[0.025], Point[{{0, 0}, {1, 0}, {2, 0}}]},
      Text[Style["x^3", Sequence @@ font, red], {2.75, 28}],
      Text[Style["(x)_3", Sequence @@ font, red], {3.2, 11.5}],
      Text[Style["x^2", Sequence @@ font, blue], {2.45, 8.5}],
      Text[Style["(x)_2", Sequence @@ font, blue], {3.2, 5.0}]},
    PlotRange -> {{0, 3.6}, {-2.5, 32}},
    Frame -> True, FrameStyle -> GrayLevel[0.35],
    FrameLabel -> {"x", "value"}, LabelStyle -> font,
    PlotLabel -> Style["Powers x^n (dashed) vs. falling (x)_n", Sequence @@ font],
    AspectRatio -> 0.82, ImageSize -> 252];
  s2 = Table[If[k > n, 0., N[Log10[1 + StirlingS2[n, k]]]], {n, 0, 7}, {k, 0, 7}];
  mx = Max[s2];
  colfn = Blend[{White, RGBColor[0.78, 0.86, 0.95], blue, RGBColor[0.08, 0.18, 0.38]}, #/mx] &;
  pRight = Graphics[{
    Table[With[{v = s2[[n + 1, k + 1]]},
      {If[v == 0., White, colfn[v]], EdgeForm[GrayLevel[0.85]],
       Rectangle[{k, 7 - n}, {k + 1, 8 - n}],
       If[k <= n && StirlingS2[n, k] > 0,
         Text[Style[ToString[StirlingS2[n, k]], FontFamily -> "Times", 7.8, If[v/mx > 0.55, White, Black]], {k + 0.5, 7.5 - n}], {}]}],
      {n, 0, 7}, {k, 0, 7}]},
    Frame -> True, FrameStyle -> GrayLevel[0.35],
    FrameTicks -> {{{7.5, "0"}, {5.5, "2"}, {3.5, "4"}, {0.5, "7"}}, {{0.5, "0"}, {2.5, "2"}, {4.5, "4"}, {7.5, "7"}}},
    FrameLabel -> {"k", "n"}, LabelStyle -> font,
    PlotRange -> {{0, 8}, {0, 8}},
    PlotLabel -> Style["Stirling II triangle S_{n,k}", Sequence @@ font],
    AspectRatio -> 0.82, ImageSize -> 244];
  GraphicsRow[{pLeft, pRight}, Spacings -> 12, ImageSize -> 520]]
