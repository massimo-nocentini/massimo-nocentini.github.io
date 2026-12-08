(* Chapter 6 Wolfram SVG: Lie-series evolution of harmonic oscillator vs exact flow & phase-space shear under H = p^2/2 - Cos[q]. *)
Module[{
    blue = RGBColor[0.15, 0.35, 0.65],
    red = RGBColor[0.75, 0.2, 0.1],
    green = RGBColor[0.12, 0.48, 0.30],
    font = {FontFamily -> "Times", 9.0},
    p1, p2},

  (* Left: Truncated Lie series e^{t L_H} q0 for H = (p^2 + q^2)/2 starting at (q0=1, p0=0) *)
  p1 = Plot[{
      Cos[t],
      1 - t^2/2,
      1 - t^2/2 + t^4/24,
      1 - t^2/2 + t^4/24 - t^6/720},
    {t, 0, 4.2},
    PlotStyle -> {
      Directive[Black, AbsoluteThickness[1.6]],
      Directive[red, Dashed, AbsoluteThickness[1.1]],
      Directive[green, Dotted, AbsoluteThickness[1.3]],
      Directive[blue, AbsoluteThickness[1.3]]},
    PlotRange -> {{0, 4.2}, {-1.6, 1.5}}, PlotRangeClipping -> True,
    Frame -> True, FrameStyle -> GrayLevel[0.35],
    FrameLabel -> {"t", "q(t)"},
    PlotLabel -> Style["Lie series e^(t L_H) q (orders 2, 4, 6)", Sequence @@ font],
    Epilog -> {
      Text[Style["exact cos t", Sequence @@ font, Black], {3.45, -0.58}],
      Text[Style["ord 6", Sequence @@ font, blue], {2.75, -1.42}]},
    LabelStyle -> font, AspectRatio -> 0.82, ImageSize -> 210];

  (* Right: Canonical time evolution of a phase-space disc under the pendulum Hamiltonian H = p^2/2 - Cos[q] *)
  Module[{pts0, evolve, pts1, pts2, close},
    close[pts_] := Append[pts, First[pts]];
    pts0 = Table[{0.85 + 0.25 Cos[s], 0.35 + 0.25 Sin[s]}, {s, 0, 2 Pi - 0.14, 0.14}];
    evolve[tEnd_] := Map[
      Function[{ic},
        With[{sol = NDSolveValue[{q'[t] == p[t], p'[t] == -Sin[q[t]], q[0] == ic[[1]], p[0] == ic[[2]]}, {q[tEnd], p[tEnd]}, {t, 0, tEnd}]},
          sol]],
      pts0];
    pts1 = evolve[1.8];
    pts2 = evolve[3.6];
    p2 = Graphics[{
        {Directive[Opacity[0.18], blue], Polygon[pts0]},
        {blue, AbsoluteThickness[1.4], Line[close[pts0]]},
        {Directive[Opacity[0.18], green], Polygon[pts1]},
        {green, AbsoluteThickness[1.4], Line[close[pts1]]},
        {Directive[Opacity[0.18], red], Polygon[pts2]},
        {red, AbsoluteThickness[1.4], Line[close[pts2]]},
        Text[Style["t=0", Sequence @@ font, blue], {0.85, 0.76}],
        Text[Style["t=1.8", Sequence @@ font, green], {-0.28, -1.08}],
        Text[Style["t=3.6", Sequence @@ font, red], {-0.92, 0.32}]},
      PlotRange -> {{-1.6, 1.5}, {-1.4, 1.4}}, PlotRangeClipping -> True,
      Frame -> True, FrameStyle -> GrayLevel[0.35],
      FrameLabel -> {"q", "p"},
      PlotLabel -> Style["Canonical flow preserves area", Sequence @@ font],
      LabelStyle -> font, AspectRatio -> 0.82, ImageSize -> 210]];

  GraphicsRow[{p1, p2}, Spacings -> 12, ImageSize -> 440]]
