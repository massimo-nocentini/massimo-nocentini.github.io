(* Chapter 5: Two-dimensional Stokes's theorem and interior edge cancellation. *)
Module[{
    blue = RGBColor[0.15, 0.35, 0.65],
    lightBlue = RGBColor[0.89, 0.93, 0.98],
    red = RGBColor[0.75, 0.2, 0.1],
    font = {FontFamily -> "Times", 9.5},
    p1, p2, cell},
  cell[i_, j_] := With[{d = 0.09}, {
    GrayLevel[0.52], AbsoluteThickness[0.85], Arrowheads[0.032],
    Arrow[{{i + d, j + d}, {i + 1 - d, j + d}}],
    Arrow[{{i + 1 - d, j + d}, {i + 1 - d, j + 1 - d}}],
    Arrow[{{i + 1 - d, j + 1 - d}, {i + d, j + 1 - d}}],
    Arrow[{{i + d, j + 1 - d}, {i + d, j + d}}]}];

  p1 = Graphics[{
    Table[{lightBlue, EdgeForm[Directive[GrayLevel[0.82], AbsoluteThickness[0.5]]], Rectangle[{i, j}, {i + 1, j + 1}]}, {i, 0, 3}, {j, 0, 3}],
    Table[cell[i, j], {i, 0, 3}, {j, 0, 3}],
    (* Outer counterclockwise boundary *)
    {red, AbsoluteThickness[1.8], Arrowheads[0.05],
      Arrow[{{0, 0}, {4, 0}}], Arrow[{{4, 0}, {4, 4}}],
      Arrow[{{4, 4}, {0, 4}}], Arrow[{{0, 4}, {0, 0}}]},
    Text[Style["interior arrows cancel", Sequence @@ font, GrayLevel[0.3]], {2.0, -0.45}]},
    PlotRange -> {{-0.45, 4.45}, {-0.75, 4.45}}, PlotRangeClipping -> True,
    Frame -> True, FrameTicks -> None,
    FrameStyle -> GrayLevel[0.35], PlotLabel -> Style["Oriented 2D cell tiling", Sequence @@ font],
    AspectRatio -> 0.88, ImageSize -> 215];

  p2 = Graphics[{
    {lightBlue, Polygon[{{0.3, 0.3}, {2.1, 0.5}, {2.4, 2.0}, {0.6, 1.8}}]},
    {red, AbsoluteThickness[1.7], Arrowheads[0.055],
      Arrow[{{0.3, 0.3}, {2.1, 0.5}}],
      Arrow[{{2.1, 0.5}, {2.4, 2.0}}],
      Arrow[{{2.4, 2.0}, {0.6, 1.8}}],
      Arrow[{{0.6, 1.8}, {0.3, 0.3}}]},
    {Black, PointSize[0.032], Point[{0.3, 0.3}]},
    Text[Style["m", Sequence @@ font, Black], {0.14, 0.18}],
    Text[Style["X", Sequence @@ font, red], {1.2, 0.16}],
    Text[Style["Y", Sequence @@ font, red], {0.20, 1.1}],
    Text[Style["d theta(X, Y)", Sequence @@ font, blue], {1.35, 1.15}]},
    PlotRange -> {{-0.15, 2.75}, {-0.15, 2.35}}, PlotRangeClipping -> True,
    Frame -> True, FrameTicks -> None,
    FrameStyle -> GrayLevel[0.35], PlotLabel -> Style["Infinitesimal cell circulation", Sequence @@ font],
    AspectRatio -> 0.88, ImageSize -> 215];

  GraphicsRow[{p1, p2}, Spacings -> 12, ImageSize -> 445]]
