(* Chapter 6: Curve differential over a map into S^2 and pullback of area 2-form. *)
Module[{
    blue = RGBColor[0.15, 0.35, 0.65],
    lightBlue = RGBColor[0.86, 0.91, 0.97],
    red = RGBColor[0.75, 0.2, 0.1],
    font = {FontFamily -> "Times", 9.5},
    proj, depth, frontLines, sphPt, p1, p2},
  proj[{x_, y_, z_}] := {-Sin[0.62] x + Cos[0.62] y, -Sin[0.38] (Cos[0.62] x + Sin[0.62] y) + Cos[0.38] z};
  depth[{x_, y_, z_}] := Cos[0.38] (Cos[0.62] x + Sin[0.62] y) + Sin[0.38] z;
  frontLines[pts_] := Map[Line, Select[SplitBy[pts, depth[#] >= -0.01 &], Length[#] > 1 && depth[First[#]] >= -0.01 &] /. p : {_?NumericQ, _?NumericQ, _?NumericQ} :> 0.90 proj[p]];
  sphPt[th_, ph_] := {Sin[th] Cos[ph], Sin[th] Sin[ph], Cos[th]};

  p1 = Graphics[{
    (* Source real line R on left *)
    {GrayLevel[0.35], AbsoluteThickness[1.3], Line[{{-1.75, -0.82}, {-1.75, 0.82}}]},
    {red, AbsoluteThickness[1.6], Arrowheads[0.05], Arrow[{{-1.75, 0.0}, {-1.75, 0.48}}]},
    {Black, PointSize[0.03], Point[{-1.75, 0.0}]},
    Text[Style["d/dt", Sequence @@ font, red], {-2.08, 0.28}],
    Text[Style["R", Sequence @@ font, Black], {-1.75, -1.04}],
    (* Map arrow gamma *)
    {blue, Dashed, AbsoluteThickness[1.0], Arrowheads[0.045], Arrow[{{-1.55, 0.04}, {-0.52, 0.10}}]},
    Text[Style["gamma", Sequence @@ font, blue], {-1.05, 0.32}],
    (* Target sphere S^2 shifted right by +0.62 *)
    Translate[{
      {GrayLevel[0.75], AbsoluteThickness[0.9], Circle[{0, 0}, 0.90]},
      Table[{GrayLevel[0.88], AbsoluteThickness[0.5],
        frontLines[Table[sphPt[th, ph], {ph, 0, 2 Pi, 0.06}]]}, {th, {Pi/3, Pi/2, 2 Pi/3}}],
      (* Curve gamma(t) on S^2 *)
      {blue, AbsoluteThickness[1.7],
        Line[Table[0.90 proj[sphPt[0.4 + 0.65 t, 0.15 + 1.05 t]], {t, 0, 1.35, 0.04}]]},
      (* Tangent vector d gamma(d/dt) at t=0.65 *)
      With[{t0 = 0.65},
        With[{q = sphPt[0.4 + 0.65 t0, 0.15 + 1.05 t0],
              dq = (sphPt[0.4 + 0.65 (t0 + 0.01), 0.15 + 1.05 (t0 + 0.01)] - sphPt[0.4 + 0.65 t0, 0.15 + 1.05 t0])/0.01},
          {red, AbsoluteThickness[1.6], Arrowheads[0.055],
            Arrow[{0.90 proj[q], 0.90 proj[q + 0.35 dq]}],
            Black, PointSize[0.032], Point[0.90 proj[q]]}]],
      Text[Style["d gamma(d/dt)", Sequence @@ font, red], {0.0, -1.12}]}, {0.62, 0.06}]},
    PlotRange -> {{-2.42, 1.72}, {-1.38, 1.32}}, PlotRangeClipping -> True,
    Frame -> True, FrameTicks -> None,
    FrameStyle -> GrayLevel[0.35], PlotLabel -> Style["Differential over a curve", Sequence @@ font],
    AspectRatio -> Automatic, ImageSize -> 215];

  (* Panel 2: Pullback area density sin(theta) d theta ^ d phi *)
  p2 = Plot[Sin[th], {th, 0, Pi},
    PlotStyle -> Directive[blue, AbsoluteThickness[1.7]],
    Filling -> Axis, FillingStyle -> lightBlue,
    Epilog -> {
      {red, PointSize[0.032], Point[{Pi/2, 1}]},
      Text[Style["max area density at equator", Sequence @@ font, red], {1.57, 1.13}]},
    PlotRange -> {{0, Pi}, {0, 1.28}}, PlotRangeClipping -> True,
    Ticks -> {{0, Pi/2, Pi}, {0, 0.5, 1}},
    Frame -> True, FrameStyle -> GrayLevel[0.35],
    FrameLabel -> {"colatitude theta", "sin(theta)"},
    PlotLabel -> Style["Pullback mu*(omega) = sin(theta)", Sequence @@ font],
    LabelStyle -> font, AspectRatio -> 0.80, ImageSize -> 215];

  GraphicsRow[{p1, p2}, Spacings -> 12, ImageSize -> 445]]
