(* The noiseless error Q_n = prod_{i <= n} (1 - alpha_i (1 - gamma)) from Q_0 = 1, gamma = 0.9, for
   the step sizes alpha_i = 1/i and alpha_i = i^(-2/3), on log-log axes up to n = 10^6. *)
Module[{g = 0.9, nmax = 10^6, pts, lin, pol, blue = RGBColor[0.15, 0.35, 0.65], font = {FontFamily -> "Times", 12}},
  pts = Union[Round[10^Range[0., 6., 0.05]]];
  lin = Exp[Accumulate[Log[1. - (1 - g)/Range[nmax]]]];
  pol = Exp[Accumulate[Log[1. - (1 - g) Range[nmax]^(-2./3)]]];
  ListLogLogPlot[{Transpose[{pts, lin[[pts]]}], Select[Transpose[{pts, pol[[pts]]}], #[[2]] > 10^-12 &]}, Joined -> True,
    PlotStyle -> {{Black, AbsoluteThickness[1.8]}, {blue, AbsoluteThickness[1.8]}},
    PlotRange -> {{1, nmax}, {10^-12, 1.5}}, Frame -> True, Axes -> False,
    FrameLabel -> {"updates n", "error"}, FrameStyle -> GrayLevel[0.3], LabelStyle -> font,
    Epilog -> {Text[Style["\[Alpha] = 1/n", Sequence @@ font, Black], Scaled[{0.75, 0.88}]],
      Text[Style["\[Alpha] = n^(\[Minus]2/3)", Sequence @@ font, blue], Scaled[{0.36, 0.3}]]},
    AspectRatio -> 0.62, ImageSize -> 440]]
