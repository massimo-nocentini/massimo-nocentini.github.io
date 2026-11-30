(* Exact mean squared error E[(Q_{n+1} - q)^2] of four estimators of a stationary action value:
   rewards of variance 1, initial estimate Q_1 = q + 2 (bias 2). *)
With[{
   sa = Function[n, 1/n],
   const = Function[{a, n}, (1 - a)^(2 n) 4 + a/(2 - a) (1 - (1 - a)^(2 n))],
   unb = Function[{a, n}, a/(2 - a) (1 + (1 - a)^n)/(1 - (1 - a)^n)],
   blue = RGBColor[0.12, 0.38, 0.70], orange = RGBColor[0.85, 0.45, 0.10]},
  LogLogPlot[
   {sa[n], const[1/10, n], const[3/10, n], unb[1/10, n]}, {n, 1, 300},
   PlotStyle -> {{Black, AbsoluteThickness[1.6]}, {blue, AbsoluteThickness[1.6]},
     {GrayLevel[0.55], AbsoluteThickness[1.6]}, {orange, AbsoluteThickness[1.6], Dashing[{0.02, 0.012}]}},
   PlotRange -> {{1, 300}, {0.003, 5}},
   Frame -> True, Axes -> False,
   FrameLabel -> {"number of rewards n", "mean squared error"},
   FrameStyle -> Directive[GrayLevel[0.3], FontFamily -> "Times", FontSize -> 12],
   GridLines -> None,
   PlotLegends -> Placed[LineLegend[
      {"sample average", "constant \[Alpha] = 0.1", "constant \[Alpha] = 0.3", "unbiased trick, \[Alpha] = 0.1"},
      LabelStyle -> Directive[FontFamily -> "Times", FontSize -> 11]], {0.28, 0.25}],
   ImageSize -> 500, AspectRatio -> 0.62]]
