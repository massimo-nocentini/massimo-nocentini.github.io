Module[{ns = Range[200], wis, ois, bias, est, blue = RGBColor[0.13, 0.4, 0.75]},
  est[n_, k_] := 9 k/(8 k + n);
  wis = Table[{n, N[Sum[Binomial[n, k]/2^n (est[n, k] - 9/10)^2, {k, 0, n}]]}, {n, ns}];
  bias = Table[{n, N[(Sum[Binomial[n, k]/2^n est[n, k], {k, 0, n}] - 9/10)^2]}, {n, ns}];
  ois = Table[{n, 81/100/n}, {n, ns}];
  ListLogLogPlot[{ois, wis, bias}, Joined -> True,
    PlotStyle -> {{Black, AbsoluteThickness[1.6]}, {blue, AbsoluteThickness[1.6]}, {Gray, Dashed, AbsoluteThickness[1.2]}},
    PlotRange -> {10^-6, 1.2}, Frame -> True, Axes -> False,
    FrameLabel -> {"episodes n", "mean squared error"},
    FrameStyle -> Directive[Black, 11], ImageSize -> 500, AspectRatio -> 0.55,
    Epilog -> {Text[Style["ordinary", 11, Black], Log[{40, 0.06}]],
      Text[Style["weighted", 11, blue], Log[{12, 0.0012}]],
      Text[Style["weighted, squared bias", 11, Gray], Log[{9, 0.000012}]]}]]
