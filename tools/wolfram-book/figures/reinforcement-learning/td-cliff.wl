Module[{u, blue = RGBColor[0.13, 0.4, 0.75]},
  u[e_] := With[{f = e/4}, -2 - (1 + 99 f) ((1 - f)^-11 - 1)/f];
  Plot[{u[e], -13, -17}, {e, 0.0005, 0.2},
    PlotStyle -> {{Black, AbsoluteThickness[1.6]}, {blue, AbsoluteThickness[1.6]}, {Gray, Dashed, AbsoluteThickness[1.2]}},
    PlotRange -> {-100, -5}, Frame -> True, Axes -> False,
    FrameLabel -> {"\[Epsilon]", "value of edge route"},
    FrameStyle -> Directive[Black, 10], ImageSize -> 300, AspectRatio -> 0.8,
    Epilog -> {Text[Style["Q-learning", 10, blue], {0.15, -9}],
      Text[Style["safe route", 10, Gray], {0.15, -22}],
      Text[Style["on-policy", 10, Black], {0.09, -60}]}]]
