(* Chapter 3: Circular vector field and truncated exponential evolution operators. *)
Module[{
    blue = RGBColor[0.15, 0.35, 0.65],
    red = RGBColor[0.75, 0.2, 0.1],
    amber = RGBColor[0.82, 0.52, 0.1],
    font = {FontFamily -> "Times", 9.5},
    p1, p2},
  p1 = Show[
    VectorPlot[{-y, x}, {x, -2.2, 2.2}, {y, -2.2, 2.2},
      VectorPoints -> 9, VectorStyle -> Directive[GrayLevel[0.55], AbsoluteThickness[0.9]],
      Frame -> True, FrameStyle -> GrayLevel[0.35],
      FrameLabel -> {"x", "y"}, PlotLabel -> Style["Circular field x d/dy - y d/dx", Sequence @@ font],
      LabelStyle -> font, AspectRatio -> 0.88, ImageSize -> 215],
    Graphics[{
      {blue, AbsoluteThickness[1.3], Circle[{0, 0}, 0.7], Circle[{0, 0}, 1.3], Circle[{0, 0}, 1.9]},
      {red, PointSize[0.032], Point[{1.3, 0}]}}],
    PlotRangeClipping -> True];

  p2 = Show[
    ParametricPlot[{Cos[t], Sin[t]}, {t, 0, 2.8},
      PlotStyle -> Directive[Black, AbsoluteThickness[1.8]],
      PlotRange -> {{-1.5, 1.35}, {-0.3, 2.0}}, PlotRangeClipping -> True,
      Frame -> True, FrameStyle -> GrayLevel[0.35],
      FrameLabel -> {"x(t)", "y(t)"}, PlotLabel -> Style["Evolution series from (1, 0)", Sequence @@ font],
      LabelStyle -> font, AspectRatio -> 0.88, ImageSize -> 215],
    ParametricPlot[{1 - t^2/2, t}, {t, 0, 2.0},
      PlotStyle -> Directive[amber, Dashed, AbsoluteThickness[1.2]]],
    ParametricPlot[{1 - t^2/2 + t^4/24, t - t^3/6}, {t, 0, 2.55},
      PlotStyle -> Directive[blue, AbsoluteThickness[1.3]]],
    ParametricPlot[{1 - t^2/2 + t^4/24 - t^6/720, t - t^3/6 + t^5/120}, {t, 0, 2.8},
      PlotStyle -> Directive[red, AbsoluteThickness[1.5]]],
    Graphics[{
      {Black, PointSize[0.032], Point[{1, 0}]},
      Text[Style["exact", Sequence @@ font, Black], {-0.62, 0.42}],
      Text[Style["ord 2", Sequence @@ font, amber], {-0.75, 1.55}],
      Text[Style["ord 4", Sequence @@ font, blue], {-0.12, 0.52}],
      Text[Style["ord 6", Sequence @@ font, red], {-1.08, 0.82}]}]];

  GraphicsRow[{p1, p2}, Spacings -> 12, ImageSize -> 445]]
