With[{j = Function[p, 2 (2 - p)/(p (p - 1))], ps = 2 - Sqrt[2],
  red = RGBColor[0.75, 0.2, 0.1], font = {FontFamily -> "Times", 13}},
 Show[
  Plot[j[p], {p, 0.03, 0.97}, PlotRange -> {{0, 1}, {-100, 0}},
   PlotStyle -> Directive[Black, AbsoluteThickness[1.5]], Frame -> True,
   FrameLabel -> {"probability p of choosing right", "J(p) = value of the start state"},
   FrameStyle -> GrayLevel[0.3], LabelStyle -> font,
   GridLines -> {{N[ps]}, {N[j[ps]]}}, GridLinesStyle -> Directive[GrayLevel[0.7], Dashed],
   AspectRatio -> 0.55, ImageSize -> 500],
  Graphics[{
    {red, PointSize[0.018], Point[{N[ps], N[j[ps]]}]},
    {GrayLevel[0.35], PointSize[0.014], Point[{{0.05, j[0.05]}, {0.95, j[0.95]}}]},
    Text[Style["optimum p* = 2 \[Minus] \[Sqrt]2 \[TildeTilde] 0.586", Sequence @@ font, red], {0.5, -30}],
    Text[Style["J(p*) = \[Minus]6 \[Minus] 4\[Sqrt]2 \[TildeTilde] \[Minus]11.66", Sequence @@ font, red], {0.5, -38}],
    Text[Style["\[Epsilon]-greedy left, p = 0.05", Sequence @@ font, GrayLevel[0.3]], {0.08, j[0.05]}, {-1, 0}],
    Text[Style["\[Epsilon]-greedy right, p = 0.95", Sequence @@ font, GrayLevel[0.3]], {0.92, j[0.95]}, {1, 0}]
  }]]]
