Module[{bs = {2, 10, 100, 1000}, shades = {GrayLevel[0.05], GrayLevel[0.3], GrayLevel[0.5], GrayLevel[0.65]},
   blue = RGBColor[0.13, 0.4, 0.75], sample, without, expected, labels},
  sample[b_] := Prepend[Table[{t/b, Sqrt[(b - 1)/(b t)]}, {t, 1, 2 b}], {0, 1}];
  without[b_] := Join[{{0, 1}}, Table[{t/b, Sqrt[(b - t)/(b t)]}, {t, 1, b}], {{2, 0}}];
  expected = {{0, 1}, {1, 1}, {1, 0}, {2, 0}};
  labels = MapThread[Text[Style["b = " <> ToString[#1], 10, #2], #3, {-1, 0}] &, {bs, shades, {{0.78, 0.68}, {0.42, 0.53}, {0.42, 0.21}, {1.05, 0.062}}}];
  ListLinePlot[Join[N[sample /@ bs], {N[without[100]], expected}],
    PlotStyle -> Join[Map[{#, AbsoluteThickness[1.4]} &, shades], {{blue, Dashed, AbsoluteThickness[1.4]}, {Black, AbsoluteThickness[2.2]}}],
    PlotRange -> {{0, 2}, {0, 1.05}}, Frame -> True, Axes -> False,
    FrameLabel -> {"computation, in units of one expected update (t / b)", "RMS error in the value estimate"},
    FrameStyle -> Directive[Black, 11], ImageSize -> 500, AspectRatio -> 0.55,
    Epilog -> Join[labels, {Text[Style["expected update", 10, Black], {1.04, 0.9}, {-1, 0}],
      Text[Style["b = 100, without replacement", 10, blue], {0.14, 0.36}, {-1, 0}]}]]]
