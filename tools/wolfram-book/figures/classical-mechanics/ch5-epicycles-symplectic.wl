(* Chapter 5 Wolfram SVG: Epicyclic orbits for central forces F ~ r^(1-n) & symplectic area preservation. *)
Module[{
    blue = RGBColor[0.15, 0.35, 0.65],
    red = RGBColor[0.75, 0.2, 0.1],
    green = RGBColor[0.12, 0.48, 0.30],
    font = {FontFamily -> "Times", 9.0},
    p1, p2, epOrbit},

  (* Left: Epicyclic orbits r(t) = 1 + eps Cos[w t], phi(t) = t - 2 (eps/w) Sin[w t] for n=3 (Kepler w=1), n=0 (Hooke w=2), n=7/4 (w=3/2) *)
  epOrbit[w_, eps_, tmax_] := Table[
    With[{r = 1 + eps Cos[w t], ph = t - (2 eps/w) Sin[w t]}, {r Cos[ph], r Sin[ph]}],
    {t, 0, tmax, 0.03}];

  p1 = Graphics[{
      {GrayLevel[0.78], Dashed, AbsoluteThickness[0.8], Circle[{0, 0}, 1]},
      {blue, AbsoluteThickness[1.4], Line[epOrbit[1.0, 0.22, 2 Pi]]},
      {red, AbsoluteThickness[1.3], Line[epOrbit[2.0, 0.16, 2 Pi]]},
      {green, AbsoluteThickness[1.2], Line[epOrbit[1.5, 0.18, 4 Pi]]},
      {Black, PointSize[0.03], Point[{0, 0}]},
      Text[Style["Kepler (\[Omega]/\[CapitalOmega] = 1)", Sequence @@ font, blue], {0.0, 1.38}],
      Text[Style["Hooke (2)", Sequence @@ font, red], {-0.72, -1.36}],
      Text[Style["r^(-3/4) (3/2)", Sequence @@ font, green], {0.65, -1.36}]},
    PlotRange -> {{-1.55, 1.55}, {-1.55, 1.55}}, PlotRangeClipping -> True,
    Frame -> True, FrameStyle -> GrayLevel[0.35],
    FrameLabel -> {"x", "y"},
    PlotLabel -> Style["Epicyclic orbits (F \[Proportional] r^(1-n))", Sequence @@ font],
    LabelStyle -> font, AspectRatio -> Automatic, ImageSize -> 210];

  (* Right: Symplectic canonical map (q', p') = (q + a p, p - b Sin[q + a p]) preserving area of a phase-space disc *)
  Module[{disc, step, d1, d2, close},
    close[pts_] := Append[pts, First[pts]];
    disc = Table[{0.4 + 0.32 Cos[s], 0.5 + 0.32 Sin[s]}, {s, 0, 2 Pi, 0.05}];
    step[{q_, p_}] := With[{qn = q + 0.85 p}, {qn, p - 0.55 Sin[qn]}];
    d1 = Map[step, disc];
    d2 = Map[step, d1];
    p2 = Graphics[{
        {Directive[Opacity[0.18], blue], Polygon[disc]},
        {blue, AbsoluteThickness[1.4], Line[close[disc]]},
        {Directive[Opacity[0.18], green], Polygon[d1]},
        {green, AbsoluteThickness[1.4], Line[close[d1]]},
        {Directive[Opacity[0.18], red], Polygon[d2]},
        {red, AbsoluteThickness[1.4], Line[close[d2]]},
        Text[Style["R_0", Sequence @@ font, blue], {0.4, 0.5}],
        Text[Style["C(R_0)", Sequence @@ font, green], {0.85, 0.12}],
        Text[Style["C^2(R_0)", Sequence @@ font, red], {0.95, -0.74}]},
      PlotRange -> {{-0.2, 2.0}, {-1.1, 1.15}}, PlotRangeClipping -> True,
      Frame -> True, FrameStyle -> GrayLevel[0.35],
      FrameLabel -> {"q", "p"},
      PlotLabel -> Style["Symplectic map preserves phase area", Sequence @@ font],
      LabelStyle -> font, AspectRatio -> 0.88, ImageSize -> 210]];

  GraphicsRow[{p1, p2}, Spacings -> 12, ImageSize -> 440]]
