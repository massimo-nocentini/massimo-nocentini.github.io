(* Second-order conditioning in the TD model (Proposition prop:brain-second-order): exact curves
   w_A(n) = gamma b0 alpha n (1 - alpha)^(n - 1), w_B(n) = b0 (1 - alpha)^n; b0 = 1, gamma = 0.95, alpha = 0.1. *)
Module[{g = 95/100, a = 1/10, b0 = 1, col = RGBColor[0.12, 0.38, 0.66], wa, wb},
  wa = Table[{n, g b0 a n (1 - a)^(n - 1)}, {n, 0, 60}];
  wb = Table[{n, b0 (1 - a)^n}, {n, 0, 60}];
  ListLinePlot[N[{wb, wa}], PlotStyle -> {Directive[GrayLevel[0.5], Thickness[0.006]], Directive[col, Thickness[0.008]]},
    PlotRange -> {{0, 60}, {0, 1.05}}, Frame -> True, FrameLabel -> {"second-order trial n", "associative strength"},
    Epilog -> {Text[Style["B (first-order)", 10, GrayLevel[0.35]], {12, 0.75}],
      Text[Style["A (second-order)", 10, col], {33, 0.42}]},
    BaseStyle -> {FontFamily -> "Helvetica", FontSize -> 10}, ImageSize -> 300, AspectRatio -> 0.75]
]
