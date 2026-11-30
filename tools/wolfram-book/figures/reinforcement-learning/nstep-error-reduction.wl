Module[{walk, surv, ns = Range[1, 200, 1], blue = RGBColor[0.13, 0.4, 0.75]},
  walk[m_] := Normal[SparseArray[{{i_, j_} /; Abs[i - j] == 1 -> 1/2}, {m, m}]];
  surv[m_] := Module[{p = walk[m]}, Rest[FoldList[#1 . p &, IdentityMatrix[m], ns]]];
  ListLinePlot[{Transpose[{ns, N[Max[Total[#, {2}]] & /@ surv[5]]}], Transpose[{ns, N[Max[Total[#, {2}]] & /@ surv[19]]}]},
    PlotStyle -> {{blue, AbsoluteThickness[1.6]}, {Black, AbsoluteThickness[1.6]}},
    PlotRange -> {0, 1.02}, Frame -> True, Axes -> False,
    FrameLabel -> {"n (steps before bootstrapping)", "max probability of no termination"},
    FrameStyle -> Directive[Black, 11], ImageSize -> 500, AspectRatio -> 0.55,
    Epilog -> {Text[Style["19 states", 11, Black], {120, 0.55}, {-1, 0}],
      Text[Style["5 states", 11, blue], {22, 0.12}, {-1, 0}]}]]
