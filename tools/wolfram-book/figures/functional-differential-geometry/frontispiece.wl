(* Frontispiece: Four geometric signatures of Functional Differential Geometry. *)
Module[{
    blue = RGBColor[0.15, 0.35, 0.65],
    red = RGBColor[0.75, 0.2, 0.1],
    font = {FontFamily -> "Times", 9.0},
    proj, depth, frontLines, sphPt, p1, p2, p3, p4},
  (* Orthographic 3D projection looking from azimuth 35 deg, elevation 24 deg *)
  proj[{x_, y_, z_}] := {-Sin[0.62] x + Cos[0.62] y, -Sin[0.42] (Cos[0.62] x + Sin[0.62] y) + Cos[0.42] z};
  depth[{x_, y_, z_}] := Cos[0.42] (Cos[0.62] x + Sin[0.62] y) + Sin[0.42] z;
  frontLines[pts_] := Map[Line, Select[SplitBy[pts, depth[#] >= -0.01 &], Length[#] > 1 && depth[First[#]] >= -0.01 &] /. p : {_?NumericQ, _?NumericQ, _?NumericQ} :> proj[p]];
  sphPt[th_, ph_] := {Sin[th] Cos[ph], Sin[th] Sin[ph], Cos[th]};

  (* Panel 1: Octant parallel transport on S^2 *)
  p1 = Graphics[{
    {GrayLevel[0.80], AbsoluteThickness[0.9], Circle[{0, 0}, 1]},
    Table[{GrayLevel[0.88], AbsoluteThickness[0.5],
      frontLines[Table[sphPt[th, ph], {ph, 0, 2 Pi, 0.05}]]}, {th, {Pi/4, Pi/2, 3 Pi/4}}],
    Table[{GrayLevel[0.88], AbsoluteThickness[0.5],
      frontLines[Table[sphPt[th, ph], {th, 0, Pi, 0.04}]]}, {ph, {0, Pi/4, Pi/2}}],
    (* Octant boundary *)
    {blue, AbsoluteThickness[1.6],
      Line[Table[proj[sphPt[th, 0]], {th, 0, Pi/2, 0.05}]],
      Line[Table[proj[sphPt[Pi/2, ph]], {ph, 0, Pi/2, 0.05}]],
      Line[Table[proj[sphPt[th, Pi/2]], {th, 0, Pi/2, 0.05}]]},
    (* Transported tangent arrows *)
    {red, AbsoluteThickness[1.4], Arrowheads[0.055],
      Arrow[{proj[sphPt[0.02, 0]], proj[sphPt[0.02, 0] + 0.35 {0, 1, 0}]}],
      Arrow[{proj[sphPt[Pi/4, 0]], proj[sphPt[Pi/4, 0] + 0.32 {0, 1, 0}]}],
      Arrow[{proj[sphPt[Pi/2, 0]], proj[sphPt[Pi/2, 0] + 0.32 {0, 1, 0}]}],
      Arrow[{proj[sphPt[Pi/2, Pi/4]], proj[sphPt[Pi/2, Pi/4] + 0.32 {-Sin[Pi/4], Cos[Pi/4], 0}]}],
      Arrow[{proj[sphPt[Pi/2, Pi/2]], proj[sphPt[Pi/2, Pi/2] + 0.32 {-1, 0, 0}]}],
      Arrow[{proj[sphPt[Pi/4, Pi/2]], proj[sphPt[Pi/4, Pi/2] + 0.32 {-1, 0, 0}]}],
      Arrow[{proj[sphPt[0.02, Pi/2]], proj[sphPt[0.02, Pi/2] + 0.35 {-1, 0, 0}]}]},
    {Black, PointSize[0.032], Point[proj[{0, 0, 1}]]},
    Text[Style["N (90 deg twist)", Sequence @@ font, Black], {0.0, 1.13}]},
    PlotRange -> {{-1.32, 1.32}, {-1.12, 1.28}}, PlotRangeClipping -> True,
    Frame -> True, FrameTicks -> None,
    FrameStyle -> GrayLevel[0.35], PlotLabel -> Style["S^2 octant holonomy", Sequence @@ font],
    AspectRatio -> Automatic, ImageSize -> 205];

  (* Panel 2: Cardioid & Lemniscate across charts *)
  p2 = Show[
    ParametricPlot[{
      {2 (1 + Cos[t]) Cos[t], 2 (1 + Cos[t]) Sin[t]},
      {Sqrt[Max[0, 2 Cos[2 t]]] Cos[t], Sqrt[Max[0, 2 Cos[2 t]]] Sin[t]}},
      {t, 0, 2 Pi},
      PlotStyle -> {Directive[blue, AbsoluteThickness[1.5]], Directive[red, AbsoluteThickness[1.5]]},
      Exclusions -> {Cos[2 t] == 0},
      PlotRange -> {{-1.6, 4.3}, {-2.8, 2.8}}, PlotRangeClipping -> True,
      Frame -> True, FrameStyle -> GrayLevel[0.35],
      FrameLabel -> {"x", "y"}, PlotLabel -> Style["Cardioid & Lemniscate", Sequence @@ font],
      LabelStyle -> font, AspectRatio -> 0.82, ImageSize -> 205],
    Graphics[{GrayLevel[0.82], Dashed, AbsoluteThickness[0.6], Circle[{0, 0}, 2]}],
    PlotRangeClipping -> True];

  (* Panel 3: Schwarzschild effective potential & ISCO *)
  p3 = Plot[{
      (1/2) (1 - 2/r) (1 + 16/r^2),
      (1/2) (1 - 2/r) (1 + 12/r^2),
      (1/2) (1 - 2/r) (1 + 9/r^2)},
    {r, 2.2, 18},
    PlotStyle -> {
      Directive[blue, AbsoluteThickness[1.4]],
      Directive[red, AbsoluteThickness[1.6]],
      Directive[GrayLevel[0.5], Dashed, AbsoluteThickness[1.1]]},
    Epilog -> {
      {red, PointSize[0.035], Point[{6, 4/9}]},
      Text[Style["ISCO r = 6M", Sequence @@ font, red], {11.8, 0.388}]},
    PlotRange -> {{2, 18}, {0.35, 0.56}}, PlotRangeClipping -> True,
    Frame -> True, FrameStyle -> GrayLevel[0.35],
    FrameLabel -> {"r / M", "V_eff"}, PlotLabel -> Style["Schwarzschild ISCO", Sequence @@ font],
    LabelStyle -> font, AspectRatio -> 0.82, ImageSize -> 205];

  (* Panel 4: Twin Paradox Minkowski diagram *)
  p4 = Graphics[{
    {GrayLevel[0.82], Dashed, AbsoluteThickness[0.8], Line[{{0, 0}, {28, 28}}], Line[{{0, 50}, {28, 22}}]},
    {blue, Dashed, AbsoluteThickness[0.9], Line[{{0, 49/25}, {24, 25}}]},
    {red, Dashed, AbsoluteThickness[0.9], Line[{{0, 1201/25}, {24, 25}}]},
    {Black, AbsoluteThickness[1.6], Line[{{0, 0}, {0, 50}}]},
    {blue, AbsoluteThickness[1.6], Line[{{0, 0}, {24, 25}}]},
    {red, AbsoluteThickness[1.6], Line[{{24, 25}, {0, 50}}]},
    {Black, PointSize[0.032], Point[{{0, 0}, {24, 25}, {0, 50}}]},
    {blue, PointSize[0.028], Point[{0, 49/25}]},
    {red, PointSize[0.028], Point[{0, 1201/25}]},
    Text[Style["50 yr", Sequence @@ font, Black], {5.2, 49.5}],
    Text[Style["7+7 yr", Sequence @@ font, red], {21.5, 36.5}]},
    PlotRange -> {{-3, 30}, {-2, 53}}, PlotRangeClipping -> True,
    Frame -> True, FrameStyle -> GrayLevel[0.35],
    FrameLabel -> {"x (ly)", "ct (yr)"}, PlotLabel -> Style["Twin Paradox (v/c = 24/25)", Sequence @@ font],
    LabelStyle -> font, AspectRatio -> 0.82, ImageSize -> 205];

  GraphicsGrid[{{p1, p2}, {p3, p4}}, Spacings -> {10, 10}, ImageSize -> 430]]
