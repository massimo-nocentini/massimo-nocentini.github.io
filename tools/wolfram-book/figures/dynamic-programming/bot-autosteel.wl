(* Ch. VII Bellman-Lehman Auto-Steel Bottleneck Solution (b1=b2=b4=1, T=6, c={0,1,0,2}):
   Left: dual multipliers w2(t) (blue) and w4(t) (red) across [0,t1], [t1,t0], [t0,T].
   Right: primal capacities x2(t) (blue) and x4(t) (red). *)
Module[{T = 6., tau0, t0, t1, w4t0, w2, w4, x4t1, x4t0, x2, x4,
    red = RGBColor[0.75, 0.2, 0.1], blue = RGBColor[0.15, 0.35, 0.65],
    font = {FontFamily -> "Times", 11}},
  tau0 = N[2 + ProductLog[-2 Exp[-2]]];
  t0 = T - tau0;
  t1 = t0 - Log[2./tau0];
  w4t0 = 1. - Exp[-tau0];
  w4 = Function[t, Which[
    t >= t0, 1. - Exp[-(T - t)],
    t >= t1, w4t0 Exp[t0 - t],
    True, Exp[t1 - t]]];
  w2 = Function[t, Which[
    t >= t0, Exp[-(T - t)],
    t >= t1, 1. - w4t0 Exp[t0 - t],
    True, 0.]];
  x4t1 = 2. Exp[t1];
  x4t0 = 1. + (x4t1 - 1.) Exp[t0 - t1];
  x4 = Function[t, Which[
    t <= t1, 2. Exp[t],
    t <= t0, 1. + (x4t1 - 1.) Exp[t - t1],
    True, x4t0]];
  x2 = Function[t, Which[
    t <= t0, 1.,
    True, x4t0 - (x4t0 - 1.) Exp[-(t - t0)]]];
  GraphicsRow[{
    Show[
      Plot[{w2[t], w4[t]}, {t, 0, T},
        PlotStyle -> {Directive[blue, AbsoluteThickness[1.8]], Directive[red, AbsoluteThickness[1.8]]},
        PlotRange -> {{0, T}, {0, 4.5}}],
      Graphics[{
        {GrayLevel[0.55], Dashing[{0.02, 0.015}], Line[{{t1, 0}, {t1, 4.5}}], Line[{{t0, 0}, {t0, 4.5}}]},
        Text[Style["t1", Sequence @@ font, GrayLevel[0.35]], {t1 - 0.25, 4.15}],
        Text[Style["t0", Sequence @@ font, GrayLevel[0.35]], {t0 + 0.25, 4.15}],
        Text[Style["w4 (steel)", Sequence @@ font, red], {2.1, 3.6}],
        Text[Style["w2 (auto)", Sequence @@ font, blue], {5.18, 1.12}]}],
      Frame -> True, FrameLabel -> {"time t", "dual shadow prices"}, FrameStyle -> GrayLevel[0.35], LabelStyle -> font,
      AspectRatio -> 0.85, ImageSize -> 245],
    Show[
      Plot[{x2[t], x4[t]}, {t, 0, T},
        PlotStyle -> {Directive[blue, AbsoluteThickness[1.8]], Directive[red, AbsoluteThickness[1.8]]},
        PlotRange -> {{0, T}, {0, 175}}],
      Graphics[{
        {GrayLevel[0.55], Dashing[{0.02, 0.015}], Line[{{t1, 0}, {t1, 175}}], Line[{{t0, 0}, {t0, 175}}]},
        Text[Style["x4 (steel cap.)", Sequence @@ font, red], {2.9, 130}],
        Text[Style["x2 (auto cap.)", Sequence @@ font, blue], {2.15, 62}]}],
      Frame -> True, FrameLabel -> {"time t", "capacities"}, FrameStyle -> GrayLevel[0.35], LabelStyle -> font,
      AspectRatio -> 0.85, ImageSize -> 245]},
    Spacings -> 12, ImageSize -> 520]]
