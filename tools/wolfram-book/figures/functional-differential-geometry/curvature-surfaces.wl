(* Chapter 8: Constant positive curvature (S^2) vs constant negative curvature (pseudosphere). *)
Module[{
    blue = RGBColor[0.15, 0.35, 0.65],
    red = RGBColor[0.75, 0.2, 0.1],
    font = {FontFamily -> "Times", 9.5},
    proj, sphPt, pseudoPt, p1, p2},
  proj[{x_, y_, z_}] := {-Sin[0.55] x + Cos[0.55] y, -Sin[0.30] (Cos[0.55] x + Sin[0.55] y) + Cos[0.30] z};
  sphPt[th_, ph_] := {Sin[th] Cos[ph], Sin[th] Sin[ph], Cos[th]};
  pseudoPt[t_, ph_] := {Sech[t] Cos[ph], Sech[t] Sin[ph], t - Tanh[t]};

  p1 = Graphics[{
    {GrayLevel[0.72], AbsoluteThickness[1.0], Circle[{0, 0}, 1]},
    Table[{GrayLevel[0.86], AbsoluteThickness[0.5],
      Line[Table[proj[sphPt[th, ph]], {ph, -0.3, Pi + 0.2, 0.06}]]}, {th, {Pi/6, Pi/3, Pi/2, 2 Pi/3, 5 Pi/6}}],
    Table[{red, AbsoluteThickness[1.3],
      Line[Table[proj[sphPt[th, ph]], {th, 0, Pi, 0.04}]]}, {ph, {0.1, 0.45, 0.8, 1.15, 1.5}}],
    {Black, PointSize[0.032], Point[{proj[{0, 0, 1}], proj[{0, 0, -1}]}]},
    Text[Style["meridians converge", Sequence @@ font, red], {0.0, -1.14}]},
    PlotRange -> {{-1.25, 1.25}, {-1.28, 1.18}}, Frame -> True, FrameTicks -> None,
    FrameStyle -> GrayLevel[0.35], PlotLabel -> Style["Sphere S^2 (K = +1)", Sequence @@ font],
    AspectRatio -> 0.88, ImageSize -> 215];

  p2 = Graphics[{
    (* Pseudosphere rings t = 0.02..2.8 *)
    Table[{GrayLevel[0.72], AbsoluteThickness[0.75],
      Line[Table[proj[pseudoPt[t, ph]], {ph, 0, 2 Pi, 0.06}]]}, {t, {0.01, 0.5, 1.0, 1.5, 2.0, 2.5}}],
    (* Tractrix meridians *)
    Table[{blue, AbsoluteThickness[1.1],
      Line[Table[proj[pseudoPt[t, ph]], {t, 0.01, 2.7, 0.04}]]}, {ph, 0, 2 Pi - 0.1, Pi/6}],
    (* Highlighted diverging pair *)
    Table[{red, AbsoluteThickness[1.6],
      Line[Table[proj[pseudoPt[t, ph]], {t, 0.01, 2.7, 0.04}]]}, {ph, {0.5, 1.0}}],
    Text[Style["tractrix meridians diverge", Sequence @@ font, red], {0.0, -0.58}]},
    PlotRange -> {{-1.25, 1.25}, {-0.75, 1.85}}, Frame -> True, FrameTicks -> None,
    FrameStyle -> GrayLevel[0.35], PlotLabel -> Style["Pseudosphere (K = -1)", Sequence @@ font],
    AspectRatio -> 0.88, ImageSize -> 215];

  GraphicsRow[{p1, p2}, Spacings -> 12, ImageSize -> 445]]
