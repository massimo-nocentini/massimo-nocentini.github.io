Module[{ns = Range[100], emax, bound},
  emax = Table[{n, If[n == 1, 0., NIntegrate[n x PDF[NormalDistribution[], x] CDF[NormalDistribution[], x]^(n - 1), {x, -Infinity, Infinity}]]}, {n, ns}];
  bound = Table[{n, N[Sqrt[2 Log[n]]]}, {n, ns}];
  ListLinePlot[{emax, bound},
    PlotStyle -> {{Black, AbsoluteThickness[1.6]}, {Gray, Dashed, AbsoluteThickness[1.2]}},
    PlotRange -> {0, 3.2}, Frame -> True, Axes -> False,
    FrameLabel -> {"number of actions n", "expected maximum estimate"},
    FrameStyle -> Directive[Black, 11], ImageSize -> 500, AspectRatio -> 0.55,
    Epilog -> {Text[Style["E[max of n standard normals]", 11, Black], {62, 2.05}],
      Text[Style["\!\(\*SqrtBox[\(2 log n\)]\)", 11, Gray], {75, 3.05}]}]]
