(* Frontispiece: Four dynamical signatures of Structure and Interpretation of Classical Mechanics. *)
Module[{
    blue = RGBColor[0.15, 0.35, 0.65],
    red = RGBColor[0.75, 0.2, 0.1],
    green = RGBColor[0.12, 0.48, 0.30],
    font = {FontFamily -> "Times", 8.8},
    p1, p2, p3, p4, smPts, smOrbit, proj, depth, frontLines},

  (* Panel 1: Undriven pendulum phase portrait & separatrix (Chapters 1 & 3) *)
  p1 = ContourPlot[(1/2) p^2 - Cos[th], {th, -Pi, Pi}, {p, -2.8, 2.8},
    Contours -> {-0.85, -0.4, 0.1, 0.6, 1.0, 1.45, 2.1, 2.9},
    ContourShading -> None,
    ContourStyle -> Table[If[c == 1.0, Directive[red, AbsoluteThickness[1.5]], Directive[blue, AbsoluteThickness[0.9]]], {c, {-0.85, -0.4, 0.1, 0.6, 1.0, 1.45, 2.1, 2.9}}],
    Frame -> True, FrameStyle -> GrayLevel[0.35],
    FrameLabel -> {"\[Theta]", "p"},
    PlotLabel -> Style["Pendulum phase plane & separatrix", Sequence @@ font],
    LabelStyle -> font, AspectRatio -> 0.82, ImageSize -> 205];

  (* Panel 2: Free rigid body polhodes on the angular-momentum sphere (Chapter 2) *)
  proj[{x_, y_, z_}] := {-Sin[0.65] x + Cos[0.65] y, -Sin[0.42] (Cos[0.65] x + Sin[0.65] y) + Cos[0.42] z};
  depth[{x_, y_, z_}] := Cos[0.42] (Cos[0.65] x + Sin[0.65] y) + Sin[0.42] z;
  frontLines[pts_] := Map[Line, Select[SplitBy[pts, depth[#] >= -0.02 &], Length[#] > 1 && depth[First[#]] >= -0.02 &] /. pt : {_?NumericQ, _?NumericQ, _?NumericQ} :> proj[pt]];
  p2 = Module[{iA = 1.0, iB = 2.0, iC = 3.5, kSep, ly0 = 0.996, lz0, lx0, regIcs, sepIcs, makeCurve},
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
    regIcs = {{0.96, 0.28, 0}, {0.82, 0.57, 0}, {0, 0.55, 0.835}, {0, 0.25, 0.968}};
    sepIcs = {{lx0, ly0, lz0}, {-lx0, ly0, lz0}, {lx0, ly0, -lz0}, {-lx0, ly0, -lz0}};
    Graphics[{
      {GrayLevel[0.82], AbsoluteThickness[0.9], Circle[{0, 0}, 1]},
      Map[makeCurve[#, blue, 0.95, 18] &, regIcs],
      Map[makeCurve[#, red, 1.3, 16] &, sepIcs],
      {Black, PointSize[0.032], Point[proj[{0, 1, 0}]]},
      Text[Style["unstable B", Sequence @@ font, red], {0.26, -0.58}]},
      PlotRange -> {{-1.22, 1.22}, {-1.15, 1.22}}, PlotRangeClipping -> True,
      Frame -> True, FrameTicks -> None, FrameStyle -> GrayLevel[0.35],
      PlotLabel -> Style["Rigid-body polhodes (A < B < C)", Sequence @@ font],
      AspectRatio -> Automatic, ImageSize -> 205]];

  (* Panel 3: Chirikov-Taylor Standard Map at K = 0.97 (Chapters 3 & 4) *)
  smOrbit[k_, {th0_, i0_}, n_] := NestList[
    Function[{pt}, With[{in = Mod[pt[[2]] + k Sin[pt[[1]]], 2 Pi]}, {Mod[pt[[1]] + in, 2 Pi], in}]],
    {th0, i0}, n];
  smPts = Flatten[Table[smOrbit[0.97, ic, 320],
    {ic, {{0.05, 0.05}, {3.14, 0.4}, {3.14, 1.1}, {3.14, 2.0}, {3.14, 2.6},
          {3.14, 3.14}, {3.14, 3.8}, {3.14, 4.6}, {3.14, 5.4}, {1.2, 3.14},
          {0.5, 2.3}, {0.5, 4.0}, {2.0, 1.5}, {2.0, 4.8}}}], 1];
  p3 = Graphics[{
      {blue, AbsolutePointSize[1.3], Point[smPts]}},
    PlotRange -> {{0, 2 Pi}, {0, 2 Pi}}, PlotRangeClipping -> True,
    Frame -> True, FrameStyle -> GrayLevel[0.35],
    FrameLabel -> {"\[Theta]", "I"},
    PlotLabel -> Style["Standard map (K = 0.97)", Sequence @@ font],
    LabelStyle -> font, AspectRatio -> 0.82, ImageSize -> 205];

  (* Panel 4: Kapitza inverted pendulum effective Hamiltonian H'_V = p^2/2 - Cos[th] + 0.85 Sin[th]^2 (Chapter 7, stabilized at th = +-Pi) *)
  With[{cSep = 0.85 + 1/(4 0.85)},
    p4 = ContourPlot[(1/2) p^2 - Cos[th] + 0.85 Sin[th]^2, {th, -Pi, Pi}, {p, -2.5, 2.5},
      Contours -> {-0.85, -0.4, 0.1, 0.6, 1.03, 1.09, cSep, 1.45, 2.0, 2.6},
      ContourShading -> None,
      ContourStyle -> Table[If[Abs[c - cSep] < 10^-6, Directive[red, AbsoluteThickness[1.4]], Directive[green, AbsoluteThickness[0.9]]],
        {c, {-0.85, -0.4, 0.1, 0.6, 1.03, 1.09, cSep, 1.45, 2.0, 2.6}}],
      Frame -> True, FrameStyle -> GrayLevel[0.35],
      FrameLabel -> {"\[Theta]", "p"},
      PlotLabel -> Style["Inverted pendulum stabilization", Sequence @@ font],
      LabelStyle -> font, AspectRatio -> 0.82, ImageSize -> 205]];

  GraphicsGrid[{{p1, p2}, {p3, p4}}, Spacings -> {10, 10}, ImageSize -> 435]]
