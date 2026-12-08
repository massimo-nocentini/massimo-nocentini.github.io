(* Chapter 4: Coordinate vs orthonormal polar frames and commutator non-closure. *)
Module[{
    blue = RGBColor[0.15, 0.35, 0.65],
    red = RGBColor[0.75, 0.2, 0.1],
    font = {FontFamily -> "Times", 9.5},
    p1, p2, pt},
  pt[r_, th_] := {r Cos[th], r Sin[th]};
  p1 = Graphics[{
    (* First-quadrant concentric arcs and radial rays (geometrically clipped inside frame) *)
    Table[{GrayLevel[0.85], AbsoluteThickness[0.6], Circle[{0, 0}, r, {0, Pi/2}]}, {r, {0.6, 1.2, 1.8}}],
    Table[{GrayLevel[0.85], AbsoluteThickness[0.6], Line[{{0, 0}, pt[2.05, th]}]}, {th, {0, Pi/4, Pi/2}}],
    (* Coordinate basis d/dr, d/dtheta at r=0.6 and r=1.5 along theta=pi/4 *)
    Table[With[{p = pt[r, Pi/4], er = {Cos[Pi/4], Sin[Pi/4]}, eth = {-Sin[Pi/4], Cos[Pi/4]}}, {
      {GrayLevel[0.45], AbsoluteThickness[1.2], Arrowheads[0.045],
        Arrow[{p, p + 0.45 er}], Arrow[{p, p + 0.45 r eth}]},
      {blue, AbsoluteThickness[1.5], Arrowheads[0.05], Arrow[{p, p + 0.45 er}]},
      {red, AbsoluteThickness[1.5], Arrowheads[0.05], Arrow[{p, p + 0.45 eth}]}}],
      {r, {0.6, 1.5}}],
    Text[Style["e_r = d/dr", Sequence @@ font, blue], {1.68, 1.48}],
    Text[Style["e_th = (1/r) d/dth", Sequence @@ font, red], {0.42, 1.62}],
    Text[Style["d/dth (grows with r)", Sequence @@ font, GrayLevel[0.4]], {0.62, 1.98}]},
    PlotRange -> {{-0.2, 2.25}, {-0.15, 2.2}}, PlotRangeClipping -> True,
    Frame -> True, FrameStyle -> GrayLevel[0.35],
    FrameLabel -> {"x", "y"}, PlotLabel -> Style["Coordinate vs orthonormal frame", Sequence @@ font],
    LabelStyle -> font, AspectRatio -> 0.88, ImageSize -> 215];

  (* Non-closing loop of orthonormal polar flows e_r (s=0.65) and e_theta (t=0.85) from r=0.9, th=0.18 *)
  p2 = With[{r0 = 0.9, th0 = 0.18, s = 0.65, t = 0.85},
    With[{
        pA = pt[r0, th0],
        pB = pt[r0 + s, th0],
        pC = pt[r0 + s, th0 + t/(r0 + s)],
        pD = pt[r0, th0 + t/(r0 + s)],
        pE = pt[r0, th0 + t/(r0 + s) - t/r0]},
      Graphics[{
        {GrayLevel[0.86], AbsoluteThickness[0.6],
          Circle[{0, 0}, r0, {-0.42, 0.95}], Circle[{0, 0}, r0 + s, {-0.18, 0.92}]},
        {blue, AbsoluteThickness[1.5], Arrowheads[0.045],
          Arrow[{pA, pB}],
          Arrow[Table[pt[r0 + s, th], {th, th0, th0 + t/(r0 + s), 0.03}]],
          Arrow[{pC, pD}],
          Arrow[Table[pt[r0, th], {th, th0 + t/(r0 + s), th0 + t/(r0 + s) - t/r0, -0.03}]]},
        {red, AbsoluteThickness[2.0], Arrowheads[0.055], Arrow[{pE, pA}]},
        {Black, PointSize[0.032], Point[pA]},
        {red, PointSize[0.032], Point[pE]},
        Text[Style["start", Sequence @@ font, Black], pA + {0.18, -0.10}],
        Text[Style["gap ~ [e_r, e_th]", Sequence @@ font, red], {0.82, -0.38}]},
        PlotRange -> {{0.1, 1.85}, {-0.55, 1.35}}, PlotRangeClipping -> True,
        Frame -> True, FrameStyle -> GrayLevel[0.35],
        FrameLabel -> {"x", "y"}, PlotLabel -> Style["Non-closing commutator loop", Sequence @@ font],
        LabelStyle -> font, AspectRatio -> 0.88, ImageSize -> 215]]];

  GraphicsRow[{p1, p2}, Spacings -> 12, ImageSize -> 445]]
