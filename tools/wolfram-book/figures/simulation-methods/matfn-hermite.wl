(* Chapter 2: Lagrange/Hermite interpolation on simple (R) and multiple (A) spectra. *)
Module[{
    blue = RGBColor[0.15, 0.35, 0.65],
    red = RGBColor[0.75, 0.2, 0.1],
    font = {FontFamily -> "Times", 10.5},
    pLeft, pRight, gSqrt, gInv},
  gSqrt[z_] := z (1 - Sqrt[2]/2) + 2 Sqrt[2] - 2;
  pLeft = Plot[{Sqrt[z], gSqrt[z]}, {z, 0.5, 5.0},
    PlotStyle -> {
      Directive[Black, AbsoluteThickness[1.7]],
      Directive[blue, Dashed, AbsoluteThickness[1.7]]},
    Epilog -> {
      {red, PointSize[0.028], Point[{{2, Sqrt[2]}, {4, 2}}]},
      Text[Style["sqrt(z)", Sequence @@ font, Black], {1.15, 1.38}],
      Text[Style["g_2(z)", Sequence @@ font, blue], {4.35, 1.85}],
      Text[Style["(2, sqrt(2))", Sequence @@ font, red], {2.35, 1.15}],
      Text[Style["(4, 2)", Sequence @@ font, red], {3.85, 2.22}]},
    PlotRange -> {{0.5, 5.0}, {0.6, 2.5}},
    Frame -> True, FrameStyle -> GrayLevel[0.35],
    FrameLabel -> {"z", "y"}, LabelStyle -> font,
    PlotLabel -> Style["Simple spectrum: sigma(R) = {2, 4}", Sequence @@ font],
    AspectRatio -> 0.82, ImageSize -> 248];
  gInv[z_] := z^2/3 - 5 z/3 + 7/3;
  pRight = Plot[{1/z, gInv[z]}, {z, 0.45, 3.6},
    PlotStyle -> {
      Directive[Black, AbsoluteThickness[1.7]],
      Directive[red, Dashed, AbsoluteThickness[1.7]]},
    Epilog -> {
      {blue, PointSize[0.028], Point[{{1, 1}, {3, 1/3}}]},
      Text[Style["1/z", Sequence @@ font, Black], {0.8, 1.85}],
      Text[Style["f_3(z)", Sequence @@ font, red], {2.3, 0.08}],
      Text[Style["tangent at lam_2=1 (m=2)", Sequence @@ font, blue], {2.0, 1.35}],
      Text[Style["(3, 1/3)", Sequence @@ font, blue], {3.15, 0.58}]},
    PlotRange -> {{0.45, 3.6}, {-0.15, 2.2}},
    Frame -> True, FrameStyle -> GrayLevel[0.35],
    FrameLabel -> {"z", "y"}, LabelStyle -> font,
    PlotLabel -> Style["Osculatory tangency: sigma(A) = {(3,1),(1,2)}", Sequence @@ font],
    AspectRatio -> 0.82, ImageSize -> 248];
  GraphicsRow[{pLeft, pRight}, Spacings -> 12, ImageSize -> 520]]
