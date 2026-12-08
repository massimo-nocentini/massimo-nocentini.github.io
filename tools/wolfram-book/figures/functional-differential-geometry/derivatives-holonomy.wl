(* Chapter 7: Parallel-transport holonomy around latitude circles on S^2. *)
Module[{
    blue = RGBColor[0.15, 0.35, 0.65],
    lightBlue = RGBColor[0.86, 0.91, 0.97],
    red = RGBColor[0.75, 0.2, 0.1],
    font = {FontFamily -> "Times", 9.5},
    proj, depth, frontLines, sphPt, eTh, ePh, p1, p2},
  proj[{x_, y_, z_}] := {-Sin[0.62] x + Cos[0.62] y, -Sin[0.45] (Cos[0.62] x + Sin[0.62] y) + Cos[0.45] z};
  depth[{x_, y_, z_}] := Cos[0.45] (Cos[0.62] x + Sin[0.62] y) + Sin[0.45] z;
  frontLines[pts_] := Map[Line, Select[SplitBy[pts, depth[#] >= -0.01 &], Length[#] > 1 && depth[First[#]] >= -0.01 &] /. p : {_?NumericQ, _?NumericQ, _?NumericQ} :> proj[p]];
  sphPt[th_, ph_] := {Sin[th] Cos[ph], Sin[th] Sin[ph], Cos[th]};
  eTh[th_, ph_] := {Cos[th] Cos[ph], Cos[th] Sin[ph], -Sin[th]};
  ePh[th_, ph_] := {-Sin[ph], Cos[ph], 0};

  (* Panel 1: Latitude circle at theta0 = pi/3 with parallel-transported vector rotating by t*cos(pi/3) = t/2 *)
  p1 = Graphics[{
    {GrayLevel[0.75], AbsoluteThickness[1.0], Circle[{0, 0}, 1]},
    Table[{GrayLevel[0.88], AbsoluteThickness[0.5],
      frontLines[Table[sphPt[th, ph], {th, 0, Pi, 0.04}]]}, {ph, {0, Pi/2, Pi, 3 Pi/2}}],
    {blue, AbsoluteThickness[1.6],
      Line[Table[proj[sphPt[Pi/3, ph]], {ph, 0, 2 Pi, 0.04}]]},
    Table[With[{p = sphPt[Pi/3, ph], v = Cos[ph/2] eTh[Pi/3, ph] - Sin[ph/2] ePh[Pi/3, ph]},
      {red, AbsoluteThickness[1.3], Arrowheads[0.045], Arrow[{proj[p], proj[p + 0.33 v]}]}],
      {ph, 0, 2 Pi, Pi/3}],
    {Black, PointSize[0.03], Point[proj[{0, 0, 1}]]},
    Text[Style["theta0 = pi/3 (180 deg twist)", Sequence @@ font, red], {0.0, -1.14}]},
    PlotRange -> {{-1.28, 1.28}, {-1.28, 1.18}}, PlotRangeClipping -> True,
    Frame -> True, FrameTicks -> None,
    FrameStyle -> GrayLevel[0.35], PlotLabel -> Style["Parallel transport on latitude", Sequence @@ font],
    AspectRatio -> Automatic, ImageSize -> 215];

  (* Panel 2: Holonomy defect Delta alpha = 2 pi (1 - cos theta0) *)
  p2 = Plot[2 Pi (1 - Cos[th]), {th, 0, Pi/2},
    PlotStyle -> Directive[blue, AbsoluteThickness[1.7]],
    Filling -> Axis, FillingStyle -> lightBlue,
    Epilog -> {
      {red, PointSize[0.034], Point[{Pi/3, Pi}], Point[{Pi/2, 2 Pi}]},
      Text[Style["(pi/3, pi)", Sequence @@ font, red], {0.74, 3.6}],
      Text[Style["equator: 2 pi", Sequence @@ font, red], {1.08, 6.15}]},
    PlotRange -> {{0, Pi/2 + 0.08}, {0, 6.8}}, PlotRangeClipping -> True,
    Frame -> True, FrameStyle -> GrayLevel[0.35],
    FrameLabel -> {"colatitude theta0", "holonomy 2 pi (1 - cos theta0)"},
    PlotLabel -> Style["Holonomy defect = cap area", Sequence @@ font],
    LabelStyle -> font, AspectRatio -> 0.85, ImageSize -> 215];

  GraphicsRow[{p1, p2}, Spacings -> 12, ImageSize -> 445]]
