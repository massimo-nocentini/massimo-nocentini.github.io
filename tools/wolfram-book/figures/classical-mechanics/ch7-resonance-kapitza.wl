(* Chapter 7 Wolfram SVG: First-order Lie perturbation of pendulum-as-rotor & exact Mathieu-Kapitza stability region. *)
Module[{
    blue = RGBColor[0.15, 0.35, 0.65],
    red = RGBColor[0.75, 0.2, 0.1],
    green = RGBColor[0.12, 0.48, 0.30],
    font = {FontFamily -> "Times", 9.0},
    p1, p2},

  (* Left: Exact pendulum trajectories vs 1st-order Lie perturbation p(th) = p0 + (1/p0) Cos[th] for alpha=beta=1 *)
  p1 = Show[
    ContourPlot[(1/2) p^2 - Cos[th], {th, -Pi, Pi}, {p, 0.2, 3.4},
      Contours -> {1.0, 1.5, 2.5, 4.0},
      ContourShading -> None,
      ContourStyle -> Table[If[c == 1.0, Directive[red, AbsoluteThickness[1.5]], Directive[Black, AbsoluteThickness[1.1]]],
        {c, {1.0, 1.5, 2.5, 4.0}}],
      Frame -> True, FrameStyle -> GrayLevel[0.35],
      FrameLabel -> {"\[Theta]", "p"},
      PlotLabel -> Style["Exact vs 1st-order Lie rotor", Sequence @@ font],
      LabelStyle -> font, AspectRatio -> 0.82, ImageSize -> 210],
    Plot[{
        Sqrt[3.0] + Cos[th]/Sqrt[3.0],
        Sqrt[5.0] + Cos[th]/Sqrt[5.0],
        Sqrt[8.0] + Cos[th]/Sqrt[8.0]},
      {th, -Pi, Pi},
      PlotStyle -> Directive[blue, Dashed, AbsoluteThickness[1.3]]]];

  (* Right: Exact Mathieu-Floquet stability region for inverted pendulum: a_0(2 A/l) < -4/(om/om0)^2 < b_1(2 A/l) *)
  p2 = Show[
    RegionPlot[
      MathieuCharacteristicA[0, 2 a] < -4/om^2 && -4/om^2 < MathieuCharacteristicB[1, 2 a],
      {om, 2, 18}, {a, 0, 0.6},
      PlotPoints -> 55,
      PlotStyle -> Directive[Opacity[0.24], green],
      BoundaryStyle -> Directive[green, AbsoluteThickness[1.2]],
      Frame -> True, FrameStyle -> GrayLevel[0.35],
      FrameLabel -> {"\[Omega] / \[Omega]_0", "A / l"},
      PlotLabel -> Style["Inverted pendulum stability", Sequence @@ font],
      LabelStyle -> font, AspectRatio -> 0.82, ImageSize -> 210],
    Plot[{Sqrt[2]/om, 0.45402}, {om, 2, 18},
      PlotStyle -> {Directive[green, Dashed, AbsoluteThickness[1.1]], Directive[red, Dashed, AbsoluteThickness[1.1]]}],
    Graphics[{
      Text[Style["stable inverted", Sequence @@ font, green], {11.5, 0.28}],
      Text[Style["unstable", Sequence @@ font, red], {4.5, 0.12}],
      Text[Style["period-doubling", Sequence @@ font, red], {11.5, 0.53}]}],
    PlotRange -> {{2, 18}, {0, 0.6}}];

  GraphicsRow[{p1, p2}, Spacings -> 12, ImageSize -> 440]]
