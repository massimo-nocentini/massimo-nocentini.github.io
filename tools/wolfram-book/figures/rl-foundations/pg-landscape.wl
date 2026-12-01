(* The performance J = t1 (1 - t2) + (1 - t1) t2 of the aliased example, with its gradient field,
   the current policy (1/4, 1/4), the jump to (1, 1) suggested by the surrogate built with the
   current visitation, and the gradient-ascent path from (1/4, 1/4) (step 0.05, projected to [0,1]^2). *)
Module[{J, g, path, path2, red = RGBColor[0.75, 0.2, 0.1], blue = RGBColor[0.15, 0.35, 0.65], font = {FontFamily -> "Times", 12}},
  J = Function[{x, y}, x (1 - y) + (1 - x) y];
  g = Function[{x, y}, {1 - 2 y, 1 - 2 x}];
  path = NestList[Function[p, Clip[p + 0.05 g @@ p, {0, 1}]], {0.25, 0.25}, 60];
  path2 = NestList[Function[p, Clip[p + 0.05 g @@ p, {0, 1}]], {0.25, 0.2}, 200];
  Show[
    ContourPlot[J[x, y], {x, 0, 1}, {y, 0, 1}, Contours -> 10, ColorFunction -> (GrayLevel[0.35 + 0.6 #] &), ContourStyle -> GrayLevel[0.5, 0.4], PlotPoints -> 30],
    VectorPlot[g[x, y], {x, 0.05, 0.95}, {y, 0.05, 0.95}, VectorPoints -> 7, VectorStyle -> GrayLevel[0.3], VectorColorFunction -> None, VectorScaling -> Automatic],
    Graphics[{{blue, AbsoluteThickness[2.4], Line[path]}, {blue, AbsoluteThickness[1.4], Dashing[{0.008, 0.008}], Line[path2]}, {Black, Disk[{0.25, 0.2}, 0.012]},
      {red, AbsoluteThickness[1.6], Dashing[{0.02, 0.012}], Arrowheads[0.04], Arrow[{{0.25, 0.25}, {0.97, 0.97}}]},
      {Black, Disk[{0.25, 0.25}, 0.02]},
      Text[Style["surrogate", Sequence @@ font, red], {0.72, 0.6}], Text[Style["to the saddle", Sequence @@ font, blue], {0.36, 0.56}], Text[Style["to a maximum", Sequence @@ font, blue], {0.7, 0.12}]}],
    Frame -> True, FrameLabel -> {"\[Theta]1", "\[Theta]2"}, FrameStyle -> GrayLevel[0.3], LabelStyle -> font, ImageSize -> 340, AspectRatio -> 1]]
