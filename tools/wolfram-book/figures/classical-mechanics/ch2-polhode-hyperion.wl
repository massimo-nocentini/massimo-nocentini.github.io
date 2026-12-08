(* Chapter 2 Wolfram SVG: Free rigid body polhodes on inertia sphere & spin-orbit phase portrait (e = 0). *)
Module[{
    blue = RGBColor[0.15, 0.35, 0.65],
    red = RGBColor[0.75, 0.2, 0.1],
    font = {FontFamily -> "Times", 9.0},
    proj, depth, frontLines, p1, p2},

  proj[{x_, y_, z_}] := {-Sin[0.65] x + Cos[0.65] y, -Sin[0.42] (Cos[0.65] x + Sin[0.65] y) + Cos[0.42] z};
  depth[{x_, y_, z_}] := Cos[0.42] (Cos[0.65] x + Sin[0.65] y) + Sin[0.42] z;
  frontLines[pts_] := Map[Line, Select[SplitBy[pts, depth[#] >= -0.02 &], Length[#] > 1 && depth[First[#]] >= -0.02 &] /. pt : {_?NumericQ, _?NumericQ, _?NumericQ} :> proj[pt]];

  (* Left: Polhode contours on constant-L sphere for A = 1, B = 2, C = 3.5 *)
  p1 = Module[{iA = 1.0, iB = 2.0, iC = 3.5, kSep, ly0 = 0.996, lz0, lx0, regIcs, sepIcs, makeCurve},
    kSep = Sqrt[(iA (iC - iB))/(iC (iB - iA))];
    lz0 = Sqrt[(1 - ly0^2)/(1 + kSep^2)];
    lx0 = kSep lz0;
    makeCurve[ic_, col_, thick_, tmax_] := With[{sol = NDSolveValue[{
        Lx'[t] == (1/iC - 1/iB) Ly[t] Lz[t],
        Ly'[t] == (1/iA - 1/iC) Lz[t] Lx[t],
        Lz'[t] == (1/iB - 1/iA) Lx[t] Ly[t],
        Lx[0] == ic[[1]], Ly[0] == ic[[2]], Lz[0] == ic[[3]]},
        {Lx[t], Ly[t], Lz[t]}, {t, 0, tmax}]},
      {col, AbsoluteThickness[thick], frontLines[Table[sol /. t -> s, {s, 0, tmax, 0.08}]]}];
    regIcs = {{0.97, 0.24, 0}, {0.85, 0.52, 0}, {0.0, 0.55, 0.835}, {0.0, 0.25, 0.968}};
    sepIcs = {{lx0, ly0, lz0}, {-lx0, ly0, lz0}, {lx0, ly0, -lz0}, {-lx0, ly0, -lz0}};
    Graphics[{
      {GrayLevel[0.82], AbsoluteThickness[0.9], Circle[{0, 0}, 1]},
      Map[makeCurve[#, blue, 0.95, 18] &, regIcs],
      Map[makeCurve[#, red, 1.35, 16] &, sepIcs],
      {Black, PointSize[0.032], Point[proj[{0, 1, 0}]]},
      Text[Style["unstable axis B", Sequence @@ font, red], {0.14, -0.35}]},
      PlotRange -> {{-1.22, 1.22}, {-1.15, 1.22}}, PlotRangeClipping -> True,
      Frame -> True, FrameTicks -> None, FrameStyle -> GrayLevel[0.35],
      PlotLabel -> Style["Polhodes on L^2 = const sphere", Sequence @@ font],
      AspectRatio -> Automatic, ImageSize -> 210]];

  (* Right: Spin-orbit phase portrait for zero eccentricity (omega_s = 0.89, e = 0) *)
  p2 = ContourPlot[(1/2) phd^2 - (0.89^2/4) Cos[2 ph], {ph, -Pi/2, Pi/2}, {phd, -1.6, 1.6},
    Contours -> {-0.18, -0.1, 0.0, 0.1, 0.198, 0.35, 0.65, 1.05},
    ContourShading -> None,
    ContourStyle -> Table[If[Abs[c - 0.198] < 0.01, Directive[red, AbsoluteThickness[1.5]], Directive[blue, AbsoluteThickness[0.95]]],
      {c, {-0.18, -0.1, 0.0, 0.1, 0.198, 0.35, 0.65, 1.05}}],
    Frame -> True, FrameStyle -> GrayLevel[0.35],
    FrameLabel -> {"\[Phi]", "\[Phi]'"},
    PlotLabel -> Style["Spin-orbit phase plane (e = 0)", Sequence @@ font],
    LabelStyle -> font, AspectRatio -> 0.82, ImageSize -> 210];

  GraphicsRow[{p1, p2}, Spacings -> 12, ImageSize -> 440]]
