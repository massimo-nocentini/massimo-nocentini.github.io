(* Chapter 1 Wolfram SVG: Variational action minimization error (harmonic oscillator) & driven pendulum trajectories. *)
Module[{
    blue = RGBColor[0.15, 0.35, 0.65],
    red = RGBColor[0.75, 0.2, 0.1],
    font = {FontFamily -> "Times", 9.0},
    p1, p2, sol1, sol2},

  (* Left: Difference between quartic action-minimizing path and exact harmonic oscillator cos(t) on [0, Pi/2] *)
  Module[{c1, c2, c3, poly, action, coeffs, diffFn},
    poly[t_] := (1 - t/(Pi/2)) + t (t - Pi/2) (c1 + c2 t + c3 t^2);
    action = Integrate[(1/2) D[poly[t], t]^2 - (1/2) poly[t]^2, {t, 0, Pi/2}];
    coeffs = First[Solve[Table[D[action, v] == 0, {v, {c1, c2, c3}}], {c1, c2, c3}]];
    diffFn[t_] := (poly[t] /. coeffs) - Cos[t];
    p1 = Plot[10^4 diffFn[t], {t, 0, Pi/2},
      PlotStyle -> Directive[blue, AbsoluteThickness[1.5]],
      PlotRange -> {{0, Pi/2}, {-1.9, 1.9}},
      Frame -> True, FrameStyle -> GrayLevel[0.35],
      FrameLabel -> {"t", "10^4 (q_poly - cos t)"},
      PlotLabel -> Style["Action-minimizing polynomial error", Sequence @@ font],
      GridLines -> {None, {0}}, GridLinesStyle -> Directive[GrayLevel[0.78], Dashed],
      LabelStyle -> font, AspectRatio -> 0.78, ImageSize -> 210]];

  (* Right: Two driven pendulum orbits (g = 9.8, l = 1, A = 0.05, omega = 2 sqrt(9.8)) *)
  Module[{g = 9.8, l = 1.0, amp = 0.05, om = 2.0 Sqrt[9.8]},
    sol1 = NDSolveValue[{th''[t] + (g/l - (amp/l) om^2 Cos[om t]) Sin[th[t]] == 0, th[0] == 1.0, th'[0] == 0.0}, th, {t, 0, 16}];
    sol2 = NDSolveValue[{th''[t] + (g/l - (amp/l) om^2 Cos[om t]) Sin[th[t]] == 0, th[0] == 3.05, th'[0] == 0.0}, th, {t, 0, 16}];
    p2 = Plot[{sol1[t], sol2[t]}, {t, 0, 16},
      PlotStyle -> {Directive[blue, AbsoluteThickness[1.3]], Directive[red, AbsoluteThickness[1.3]]},
      PlotRange -> {{0, 16}, {-3.4, 3.4}},
      Frame -> True, FrameStyle -> GrayLevel[0.35],
      FrameLabel -> {"t", "\[Theta](t)"},
      PlotLabel -> Style["Driven pendulum: regular vs erratic", Sequence @@ font],
      LabelStyle -> font, AspectRatio -> 0.78, ImageSize -> 210]];

  GraphicsRow[{p1, p2}, Spacings -> 12, ImageSize -> 440]]
