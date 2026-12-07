(* Chapter 11: Cube roots of unity and digit-sum distribution of 334 three-digit multiples of 3. *)
Module[{
    blue = RGBColor[0.15, 0.35, 0.65],
    red = RGBColor[0.75, 0.2, 0.1],
    font = {FontFamily -> "Times", 10.0},
    eps, pLeft, pRight, poly, counts},
  eps = Table[{Cos[2 Pi k/3], Sin[2 Pi k/3]}, {k, 0, 2}];
  pLeft = Graphics[{
    {GrayLevel[0.75], AbsoluteThickness[1.0], Circle[{0, 0}, 1]},
    {GrayLevel[0.82], AbsoluteThickness[0.6], Line[{{-1.3, 0}, {1.3, 0}}], Line[{{0, -1.25}, {0, 1.25}}]},
    {blue, Opacity[0.12], Polygon[eps]},
    {blue, AbsoluteThickness[1.5], Line[Append[eps, First[eps]]]},
    {red, PointSize[0.036], Point[eps]},
    Text[Style["1", Sequence @@ font, Black], {1.15, 0.12}],
    Text[Style["w = e^{2pi i/3}", Sequence @@ font, Black], {-0.58, 1.07}],
    Text[Style["w^2 = e^{4pi i/3}", Sequence @@ font, Black], {-0.58, -1.07}],
    Text[Style["1 + w + w^2 = 0", Sequence @@ font, red], {0.0, -1.32}]},
    PlotRange -> {{-1.45, 1.45}, {-1.48, 1.32}},
    Frame -> True, FrameTicks -> None, FrameStyle -> GrayLevel[0.35],
    PlotLabel -> Style["Cube roots of unity (multisection)", Sequence @@ font],
    AspectRatio -> 0.80, ImageSize -> 238];
  poly = Expand[Sum[z^d, {d, 0, 9}]^3];
  counts = Table[Coefficient[poly, z, 3 k], {k, 0, 9}];
  pRight = Graphics[{
    Table[{blue, EdgeForm[White], Rectangle[{k - 0.36, 0}, {k + 0.36, counts[[k]]}],
      Text[Style[ToString[counts[[k]]], FontFamily -> "Times", 8.5, GrayLevel[0.2]], {k, counts[[k]] + 4.5}]},
      {k, 1, 10}],
    Text[Style["total = 334", Sequence @@ font, red], {8.3, 76}]},
    PlotRange -> {{0.35, 10.65}, {0, 88}},
    Frame -> True, FrameStyle -> GrayLevel[0.35],
    FrameTicks -> {{Automatic, None}, {Table[{k, ToString[3 (k - 1)]}, {k, 1, 10}], None}},
    FrameLabel -> {"digit sum 3k", "3-digit multiples of 3"}, LabelStyle -> font,
    PlotLabel -> Style["Multisection mod 3 of (sum z^d)^3", Sequence @@ font],
    AspectRatio -> 0.80, ImageSize -> 266];
  GraphicsRow[{pLeft, pRight}, Spacings -> 10, ImageSize -> 520]]
