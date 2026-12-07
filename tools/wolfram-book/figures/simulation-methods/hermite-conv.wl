(* Chapter 4: Convergence of unipotent Hermite polynomials g_m(z) to ln(z) and sqrt(z). *)
Module[{
    blue = RGBColor[0.15, 0.35, 0.65],
    red = RGBColor[0.75, 0.2, 0.1],
    green = RGBColor[0.18, 0.52, 0.32],
    amber = RGBColor[0.82, 0.52, 0.1],
    font = {FontFamily -> "Times", 10.5},
    gLog, gSqrt, pLeft, pRight},
  gLog[m_, z_] := Sum[(-1)^(j + 1) (z - 1)^j/j, {j, 1, m - 1}];
  gSqrt[m_, z_] := Sum[Binomial[1/2, j] (z - 1)^j, {j, 0, m - 1}];
  pLeft = Plot[{Log[z], gLog[2, z], gLog[4, z], gLog[6, z], gLog[8, z]}, {z, 0.12, 2.25},
    PlotStyle -> {
      Directive[Black, AbsoluteThickness[1.9]],
      Directive[GrayLevel[0.55], Dashed, AbsoluteThickness[1.1]],
      Directive[green, AbsoluteThickness[1.3]],
      Directive[blue, AbsoluteThickness[1.4]],
      Directive[red, AbsoluteThickness[1.6]]},
    Epilog -> {
      {red, PointSize[0.025], Point[{1, 0}]},
      Text[Style["ln z", Sequence @@ font, Black], {0.42, -1.25}],
      Text[Style["m = 2", Sequence @@ font, GrayLevel[0.45]], {2.0, 1.1}],
      Text[Style["m = 8", Sequence @@ font, red], {2.05, 0.58}]},
    PlotRange -> {{0.12, 2.25}, {-2.2, 1.35}},
    Frame -> True, FrameStyle -> GrayLevel[0.35],
    FrameLabel -> {"z", "g_m(z)"}, LabelStyle -> font,
    PlotLabel -> Style["Hermite g_m(z) for f(z) = ln z at lam = 1", Sequence @@ font],
    AspectRatio -> 0.82, ImageSize -> 248];
  pRight = Plot[{Sqrt[z], gSqrt[2, z], gSqrt[4, z], gSqrt[6, z], gSqrt[8, z]}, {z, 0.05, 2.3},
    PlotStyle -> {
      Directive[Black, AbsoluteThickness[1.9]],
      Directive[GrayLevel[0.55], Dashed, AbsoluteThickness[1.1]],
      Directive[green, AbsoluteThickness[1.3]],
      Directive[blue, AbsoluteThickness[1.4]],
      Directive[red, AbsoluteThickness[1.6]]},
    Epilog -> {
      {red, PointSize[0.025], Point[{1, 1}]},
      Text[Style["sqrt(z)", Sequence @@ font, Black], {0.35, 0.42}],
      Text[Style["m = 2", Sequence @@ font, GrayLevel[0.45]], {2.05, 1.62}],
      Text[Style["m = 8", Sequence @@ font, red], {2.05, 1.25}]},
    PlotRange -> {{0.05, 2.3}, {0.1, 1.75}},
    Frame -> True, FrameStyle -> GrayLevel[0.35],
    FrameLabel -> {"z", "g_m(z)"}, LabelStyle -> font,
    PlotLabel -> Style["Hermite g_m(z) for f(z) = sqrt(z) at lam = 1", Sequence @@ font],
    AspectRatio -> 0.82, ImageSize -> 248];
  GraphicsRow[{pLeft, pRight}, Spacings -> 12, ImageSize -> 520]]
