(* Chapter 7: Jordan similarity diagram P <-> J <-> C and harmonic diagonal of X_C X_P^{-1}. *)
Module[{
    blue = RGBColor[0.15, 0.35, 0.65],
    red = RGBColor[0.75, 0.2, 0.1],
    green = RGBColor[0.18, 0.52, 0.32],
    font = {FontFamily -> "Times", 10.2},
    pLeft, pRight, harm},
  pLeft = Graphics[{
    {EdgeForm[Directive[blue, AbsoluteThickness[1.4]]], RGBColor[0.93, 0.96, 1.0],
      RoundedRectangle[{0.0, 2.0}, {1.2, 2.8}, 0.12],
      RoundedRectangle[{2.8, 2.0}, {4.0, 2.8}, 0.12]},
    {EdgeForm[Directive[red, AbsoluteThickness[1.5]]], RGBColor[1.0, 0.94, 0.93],
      RoundedRectangle[{1.4, 0.2}, {2.6, 1.0}, 0.12]},
    Text[Style["P (Pascal)", Sequence @@ font, blue], {0.6, 2.4}],
    Text[Style["C (Catalan)", Sequence @@ font, blue], {3.4, 2.4}],
    Text[Style["J = I + N", Sequence @@ font, red], {2.0, 0.6}],
    {AbsoluteThickness[1.4], Arrowheads[0.04],
      blue, Arrow[{{1.25, 2.4}, {2.75, 2.4}}],
      GrayLevel[0.25], Arrow[{{0.75, 1.95}, {1.6, 1.05}}],
      Arrow[{{3.25, 1.95}, {2.4, 1.05}}]},
    Text[Style["X_C X_P^{-1}", Sequence @@ font, blue], {2.0, 2.66}],
    Text[Style["X_P = S_pure I_exp", Sequence @@ font, GrayLevel[0.2]], {0.55, 1.38}],
    Text[Style["X_C", Sequence @@ font, GrayLevel[0.2]], {3.15, 1.38}],
    Text[Style["Non-derogatory: single block J_m(1)", FontFamily -> "Times", 9.0, GrayLevel[0.35]], {2.0, -0.18}]},
    PlotRange -> {{-0.2, 4.2}, {-0.45, 3.05}},
    PlotLabel -> Style["Jordan similarity of unipotent RAs", Sequence @@ font],
    AspectRatio -> 0.80, ImageSize -> 252];
  harm = Table[{k, N[HarmonicNumber[k]]}, {k, 0, 7}];
  pRight = ListPlot[harm,
    Joined -> True, Mesh -> All,
    PlotStyle -> Directive[blue, AbsoluteThickness[1.7]],
    MeshStyle -> Directive[red, PointSize[0.028]],
    Filling -> Axis, FillingStyle -> Opacity[0.14, blue],
    Epilog -> {
      Text[Style["H_k = 0, 1, 3/2, 11/6, 25/12, ...", FontFamily -> "Times", 9.2, red], {3.8, 0.55}]},
    Frame -> True, FrameStyle -> GrayLevel[0.35],
    FrameLabel -> {"diagonal index k", "H_k"}, LabelStyle -> font,
    PlotLabel -> Style["Production diagonal of X_C(e_0) X_P(e_0)^{-1}", Sequence @@ font],
    PlotRange -> {{-0.3, 7.3}, {0, 2.9}}, AspectRatio -> 0.80, ImageSize -> 252];
  GraphicsRow[{pLeft, pRight}, Spacings -> 12, ImageSize -> 520]]
