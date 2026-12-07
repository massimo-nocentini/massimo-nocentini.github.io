(* Ch. IV Type-Three belief-space inspection-control problem:
   f(p) = min(1 + 4 p, 2 + 2 p) for c = 1/2 on p in (0, 1], with f(0) = 0. *)
Module[{red = RGBColor[0.75, 0.2, 0.1], blue = RGBColor[0.15, 0.35, 0.65],
    font = {FontFamily -> "Times", 11}},
  Graphics[{
    (* Dashed extensions of the two affine branches *)
    {GrayLevel[0.72], Dashing[{0.02, 0.015}], AbsoluteThickness[0.9],
      Line[{{0.5, 3}, {1.0, 5}}],
      Line[{{0, 2}, {0.5, 3}}]},
    (* Optimal branches *)
    {blue, AbsoluteThickness[2.2], Line[{{0, 1}, {0.5, 3}}]},
    {red, AbsoluteThickness[2.2], Line[{{0.5, 3}, {1, 4}}]},
    (* Kink and endpoints *)
    {GrayLevel[0.5], Dashing[{0.015, 0.015}], Line[{{0.5, 0}, {0.5, 3}}]},
    {Black, PointSize[0.018], Point[{{0.5, 3}, {1, 4}}]},
    (* Circular open and closed markers using PointSize so AspectRatio never distorts them *)
    {blue, PointSize[0.022], Point[{0, 1}]},
    {White, PointSize[0.013], Point[{0, 1}]},
    {blue, PointSize[0.020], Point[{0, 0}]},
    Text[Style["Look (L): 1 + 4p", Sequence @@ font, blue], {0.26, 1.55}],
    Text[Style["Act (A): 2 + 2p", Sequence @@ font, red], {0.77, 3.05}],
    Text[Style["p* = 1/2", Sequence @@ font, GrayLevel[0.3]], {0.61, 0.32}],
    Text[Style["f(1) = 4", Sequence @@ font, Black], {0.93, 3.55}]},
   Frame -> True, FrameLabel -> {"belief p = Pr(state 1)", "expected time f(p)"},
   FrameStyle -> GrayLevel[0.35], LabelStyle -> font,
   PlotRange -> {{-0.05, 1.06}, {-0.15, 4.8}}, AspectRatio -> 0.62, ImageSize -> 440]]
