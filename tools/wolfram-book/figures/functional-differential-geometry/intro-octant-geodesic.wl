(* Chapter 1: Octant parallel transport & great-circle geodesics on S^2. *)
Module[{
    blue = RGBColor[0.15, 0.35, 0.65],
    red = RGBColor[0.75, 0.2, 0.1],
    green = RGBColor[0.18, 0.52, 0.32],
    font = {FontFamily -> "Times", 9.5},
    proj, depth, frontLines, sphPt, p1, p2},
  proj[{x_, y_, z_}] := {-Sin[0.62] x + Cos[0.62] y, -Sin[0.38] (Cos[0.62] x + Sin[0.62] y) + Cos[0.38] z};
  depth[{x_, y_, z_}] := Cos[0.38] (Cos[0.62] x + Sin[0.62] y) + Sin[0.38] z;
  frontLines[pts_] := Map[Line, Select[SplitBy[pts, depth[#] >= -0.01 &], Length[#] > 1 && depth[First[#]] >= -0.01 &] /. p : {_?NumericQ, _?NumericQ, _?NumericQ} :> proj[p]];
  sphPt[th_, ph_] := {Sin[th] Cos[ph], Sin[th] Sin[ph], Cos[th]};

  p1 = Graphics[{
    {GrayLevel[0.75], AbsoluteThickness[1.0], Circle[{0, 0}, 1]},
    Table[{GrayLevel[0.88], AbsoluteThickness[0.5],
      frontLines[Table[sphPt[th, ph], {ph, 0, 2 Pi, 0.05}]]}, {th, {Pi/6, Pi/3, Pi/2, 2 Pi/3}}],
    Table[{GrayLevel[0.88], AbsoluteThickness[0.5],
      frontLines[Table[sphPt[th, ph], {th, 0, Pi, 0.04}]]}, {ph, {0, Pi/4, Pi/2, 3 Pi/4}}],
    {blue, AbsoluteThickness[1.8],
      Line[Table[proj[sphPt[th, 0]], {th, 0, Pi/2, 0.04}]],
      Line[Table[proj[sphPt[Pi/2, ph]], {ph, 0, Pi/2, 0.04}]],
      Line[Table[proj[sphPt[th, Pi/2]], {th, 0, Pi/2, 0.04}]]},
    {red, AbsoluteThickness[1.5], Arrowheads[0.05],
      Arrow[{proj[sphPt[0.02, 0]], proj[sphPt[0.02, 0] + 0.36 {0, 1, 0}]}],
      Arrow[{proj[sphPt[Pi/4, 0]], proj[sphPt[Pi/4, 0] + 0.34 {0, 1, 0}]}],
      Arrow[{proj[sphPt[Pi/2, 0]], proj[sphPt[Pi/2, 0] + 0.34 {0, 1, 0}]}],
      Arrow[{proj[sphPt[Pi/2, Pi/4]], proj[sphPt[Pi/2, Pi/4] + 0.34 {-Sin[Pi/4], Cos[Pi/4], 0}]}],
      Arrow[{proj[sphPt[Pi/2, Pi/2]], proj[sphPt[Pi/2, Pi/2] + 0.34 {-1, 0, 0}]}],
      Arrow[{proj[sphPt[Pi/4, Pi/2]], proj[sphPt[Pi/4, Pi/2] + 0.34 {-1, 0, 0}]}],
      Arrow[{proj[sphPt[0.02, Pi/2]], proj[sphPt[0.02, Pi/2] + 0.36 {-1, 0, 0}]}]},
    {Black, PointSize[0.032], Point[proj[{0, 0, 1}]]},
    Text[Style["North Pole", Sequence @@ font, Black], {0.0, 1.13}],
    Text[Style["Equator", Sequence @@ font, blue], {0.0, -0.58}]},
    PlotRange -> {{-1.25, 1.25}, {-1.22, 1.26}}, PlotRangeClipping -> True,
    Frame -> True, FrameTicks -> None,
    FrameStyle -> GrayLevel[0.35], PlotLabel -> Style["Parallel transport around octant", Sequence @@ font],
    AspectRatio -> Automatic, ImageSize -> 215];

  p2 = Graphics[{
    {GrayLevel[0.75], AbsoluteThickness[1.0], Circle[{0, 0}, 1]},
    (* Front-hemisphere meridians *)
    Table[{blue, AbsoluteThickness[1.1],
      frontLines[Table[sphPt[th, ph], {th, 0, Pi, 0.03}]]}, {ph, {-Pi/4, 0, Pi/4, Pi/2, 3 Pi/4}}],
    (* Front-hemisphere Equator *)
    {green, AbsoluteThickness[1.6],
      frontLines[Table[sphPt[Pi/2, ph], {ph, 0, 2 Pi, 0.03}]]},
    (* Tilted great circle (rotated nicely across front hemisphere) *)
    With[{tilt = Table[{Cos[t] Cos[0.62] - Sin[t] Cos[0.72] Sin[0.62],
                        Cos[t] Sin[0.62] + Sin[t] Cos[0.72] Cos[0.62],
                        Sin[t] Sin[0.72]}, {t, 0, 2 Pi, 0.03}]},
      {red, AbsoluteThickness[1.9], frontLines[tilt]}],
    {Black, PointSize[0.03], Point[proj[{0, 0, 1}]]},
    Text[Style["Tilted great circle", Sequence @@ font, red], {0.0, 1.13}],
    Text[Style["Meridians", Sequence @@ font, blue], {-0.58, -1.08}],
    Text[Style["Equator", Sequence @@ font, green], {0.62, -1.08}]},
    PlotRange -> {{-1.25, 1.25}, {-1.22, 1.26}}, PlotRangeClipping -> True,
    Frame -> True, FrameTicks -> None,
    FrameStyle -> GrayLevel[0.35], PlotLabel -> Style["Great-circle geodesics on S^2", Sequence @@ font],
    AspectRatio -> Automatic, ImageSize -> 215];

  GraphicsRow[{p1, p2}, Spacings -> 12, ImageSize -> 445]]
