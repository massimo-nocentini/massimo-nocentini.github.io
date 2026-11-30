Module[{P = {{9/10, 1/10}, {3/10, 7/10}}, r = {0, 1}, mu = {3/4, 1/4}, v, blue, red, font},
 (* discounted values of a two-state chain, rescaled by (1 - gamma) *)
 v = Function[g, Inverse[IdentityMatrix[2] - g P] . r];
 blue = RGBColor[0.15, 0.35, 0.7]; red = RGBColor[0.75, 0.2, 0.1]; font = {FontFamily -> "Times", 13};
 Plot[Evaluate[{(1 - g) v[g][[1]], (1 - g) v[g][[2]], (1 - g) mu . v[g]}], {g, 0, 0.999},
  PlotStyle -> {Directive[blue, AbsoluteThickness[1.6]], Directive[red, AbsoluteThickness[1.6]],
    Directive[Black, AbsoluteThickness[1.2]]},
  PlotLegends -> Placed[LineLegend[{"state 1:  (1\[Minus]\[Gamma]) \!\(\*SubscriptBox[\(v\), \(\[Gamma]\)]\)(1)",
      "state 2:  (1\[Minus]\[Gamma]) \!\(\*SubscriptBox[\(v\), \(\[Gamma]\)]\)(2)", "\[Mu]-average = r(\[Pi]) = 1/4"},
     LabelStyle -> font], {0.3, 0.75}],
  Frame -> True, FrameLabel -> {"discount rate \[Gamma]", "rescaled discounted value"}, FrameStyle -> GrayLevel[0.3],
  LabelStyle -> font, PlotRange -> {{0, 1}, {0, 1}}, AspectRatio -> 0.55, ImageSize -> 500]]
