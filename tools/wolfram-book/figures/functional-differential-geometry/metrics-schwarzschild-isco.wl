(* Chapter 9: Schwarzschild radial effective potential (ISCO at r = 6M) & FLRW scale factor. *)
Module[{
    blue = RGBColor[0.15, 0.35, 0.65],
    red = RGBColor[0.75, 0.2, 0.1],
    green = RGBColor[0.18, 0.52, 0.32],
    font = {FontFamily -> "Times", 9.5},
    p1, p2},
  p1 = Plot[{
      (1/2) (1 - 2/r) (1 + 18/r^2),
      (1/2) (1 - 2/r) (1 + 14.5/r^2),
      (1/2) (1 - 2/r) (1 + 12/r^2),
      (1/2) (1 - 2/r) (1 + 9/r^2)},
    {r, 2.15, 20},
    PlotStyle -> {
      Directive[blue, AbsoluteThickness[1.3]],
      Directive[green, AbsoluteThickness[1.3]],
      Directive[red, AbsoluteThickness[1.8]],
      Directive[GrayLevel[0.55], Dashed, AbsoluteThickness[1.1]]},
    Epilog -> {
      {red, PointSize[0.036], Point[{6, 4/9}]},
      {GrayLevel[0.6], Dashed, AbsoluteThickness[0.8], Line[{{6, 0.35}, {6, 4/9}}]},
      Text[Style["ISCO r = 6M", Sequence @@ font, red], {10.5, 0.388}],
      Text[Style["L^2 = 18", Sequence @@ font, blue], {6.4, 0.548}]},
    PlotRange -> {{2, 20}, {0.35, 0.58}}, PlotRangeClipping -> True,
    Frame -> True, FrameStyle -> GrayLevel[0.35],
    FrameLabel -> {"r / (GM/c^2)", "V_eff(r)"},
    PlotLabel -> Style["Schwarzschild effective potential", Sequence @@ font],
    LabelStyle -> font, AspectRatio -> 0.85, ImageSize -> 215];

  (* Matter-dominated FLRW parametric trajectories clipped geometrically to R <= 2.2 *)
  p2 = Show[
    ParametricPlot[{(u - Sin[u])/2, (1 - Cos[u])/2}, {u, 0, 2 Pi},
      PlotStyle -> Directive[red, AbsoluteThickness[1.6]],
      PlotRange -> {{0, 3.2}, {0, 2.2}}, PlotRangeClipping -> True,
      Frame -> True, FrameStyle -> GrayLevel[0.35],
      FrameLabel -> {"cosmic time t", "scale factor R(t)"},
      PlotLabel -> Style["Matter-dominated FLRW", Sequence @@ font],
      LabelStyle -> font, AspectRatio -> 0.85, ImageSize -> 215],
    ParametricPlot[{(Sinh[u] - u)/2, (Cosh[u] - 1)/2}, {u, 0, ArcCosh[5.4]},
      PlotStyle -> Directive[blue, AbsoluteThickness[1.6]]],
    Plot[(3 t/2)^(2/3), {t, 0, (2/3) 2.2^(3/2)},
      PlotStyle -> Directive[Black, AbsoluteThickness[1.6]]],
    Graphics[{
      Text[Style["open (k = -1)", Sequence @@ font, blue], {0.62, 1.92}],
      Text[Style["flat (k = 0)", Sequence @@ font, Black], {2.45, 1.72}],
      Text[Style["closed (k = +1)", Sequence @@ font, red], {1.56, 0.52}]}]];

  GraphicsRow[{p1, p2}, Spacings -> 12, ImageSize -> 445]]
