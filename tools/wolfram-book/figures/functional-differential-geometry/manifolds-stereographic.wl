(* Chapter 2: Stereographic projection of S^2 & Cardioid / Lemniscate. *)
Module[{
    blue = RGBColor[0.15, 0.35, 0.65],
    red = RGBColor[0.75, 0.2, 0.1],
    font = {FontFamily -> "Times", 9.5},
    p1, p2},
  (* Panel 1: Cross-section of stereographic projection from North Pole N=(0,1) onto y=0 *)
  p1 = Graphics[{
    (* Equatorial plane line *)
    {GrayLevel[0.35], AbsoluteThickness[1.2], Line[{{-2.4, 0}, {2.4, 0}}]},
    (* Unit circle (true circle with AspectRatio -> Automatic) *)
    {blue, AbsoluteThickness[1.6], Circle[{0, 0}, 1]},
    (* Rays from North Pole (0,1) through points at theta = pi/3, pi/2, 2pi/3 *)
    Table[With[{px = Sin[th], py = Cos[th], rho = Cot[th/2]}, {
      {red, Dashed, AbsoluteThickness[1.0], Line[{{0, 1}, {rho, 0}}]},
      {blue, PointSize[0.028], Point[{px, py}]},
      {red, PointSize[0.028], Point[{rho, 0}]}}],
      {th, {Pi/3, Pi/2, 2 Pi/3}}],
    With[{px = -Sin[Pi/3], py = Cos[Pi/3], rho = -Cot[Pi/6]}, {
      {red, Dashed, AbsoluteThickness[1.0], Line[{{0, 1}, {rho, 0}}]},
      {blue, PointSize[0.028], Point[{px, py}]},
      {red, PointSize[0.028], Point[{rho, 0}]}}],
    {Black, PointSize[0.036], Point[{0, 1}]},
    Text[Style["N", Sequence @@ font, Black], {0.0, 1.24}],
    Text[Style["rho = cot(theta/2)", Sequence @@ font, red], {0.0, -1.48}],
    Text[Style["equator", Sequence @@ font, GrayLevel[0.3]], {-1.78, -0.28}]},
    PlotRange -> {{-2.55, 2.55}, {-1.92, 1.78}}, PlotRangeClipping -> True,
    Frame -> True, FrameTicks -> None,
    FrameStyle -> GrayLevel[0.35], PlotLabel -> Style["Stereographic projection", Sequence @@ font],
    AspectRatio -> Automatic, ImageSize -> 215];

  (* Panel 2: Cardioid and Lemniscate of Bernoulli *)
  p2 = ParametricPlot[{
      {2 (1 + Cos[t]) Cos[t], 2 (1 + Cos[t]) Sin[t]},
      {Sqrt[Max[0, 2 Cos[2 t]]] Cos[t], Sqrt[Max[0, 2 Cos[2 t]]] Sin[t]}},
    {t, 0, 2 Pi},
    PlotStyle -> {Directive[blue, AbsoluteThickness[1.6]], Directive[red, AbsoluteThickness[1.6]]},
    Exclusions -> {Cos[2 t] == 0},
    PlotRange -> {{-1.6, 4.3}, {-2.8, 2.8}}, PlotRangeClipping -> True,
    Epilog -> {
      Text[Style["Cardioid", Sequence @@ font, blue], {1.88, 1.98}],
      Text[Style["Lemniscate", Sequence @@ font, red], {0.2, -1.6}]},
    Frame -> True, FrameStyle -> GrayLevel[0.35],
    FrameLabel -> {"x", "y"}, PlotLabel -> Style["Curves across charts (a = 1)", Sequence @@ font],
    LabelStyle -> font, AspectRatio -> 0.80, ImageSize -> 215];

  GraphicsRow[{p1, p2}, Spacings -> 12, ImageSize -> 445]]
