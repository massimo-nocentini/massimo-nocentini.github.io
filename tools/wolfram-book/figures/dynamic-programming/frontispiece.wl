(* Frontispiece: Bellman's stochastic gold-mining process (Ch. II and Ch. VIII) in the reserve
   plane (x, y) with p1 = 4/5, r1 = 1/4, p2 = 3/5, r2 = 1/3. Switching ray L: (p1 r1/(1-p1)) x =
   (p2 r2/(1-p2)) y (red, slope 2). Discrete zig-zag trajectories (blue) vs continuous relaxed
   sliding trajectories moving straight down L (black), plus faint commensurate-like sector rays. *)
Module[{p1 = 4/5, r1 = 1/4, p2 = 3/5, r2 = 1/3, slopeL, discStep, discPath, contPath,
    red = RGBColor[0.75, 0.2, 0.1], blue = RGBColor[0.15, 0.35, 0.65],
    font = {FontFamily -> "Times", 11}},
  slopeL = (p1 r1/(1 - p1))/(p2 r2/(1 - p2)); (* = 2 *)
  discStep = Function[{pt}, With[{x = pt[[1]], y = pt[[2]]},
    If[slopeL x >= y, {(1 - r1) x, y}, {x, (1 - r2) y}]]];
  discPath = Function[start, NestList[discStep, N[start], 26]];
  contPath = Function[start, With[{x0 = N[start[[1]]], y0 = N[start[[2]]]},
    If[slopeL x0 >= y0,
      {{x0, y0}, {y0/slopeL, y0}, {0, 0}},
      {{x0, y0}, {x0, slopeL x0}, {0, 0}}]]];
  Graphics[{
    (* Faint sector rays: L1 = A^{-1}L, L2 = A^{-2}L below L; M1 = B^{-1}L, M2 = B^{-2}L above L *)
    {GrayLevel[0.82], AbsoluteThickness[0.7],
      Line[{{0, 0}, {5, slopeL (1 - r1) 5}}],
      Line[{{0, 0}, {5, slopeL (1 - r1)^2 5}}],
      Line[{{0, 0}, {5 (1 - r2)/slopeL, 5}}],
      Line[{{0, 0}, {5 (1 - r2)^2/slopeL, 5}}]},
    (* Switching ray L *)
    {red, AbsoluteThickness[1.6], Line[{{0, 0}, {5/slopeL, 5}}]},
    (* Discrete zig-zag trajectories *)
    {blue, AbsoluteThickness[1.1],
      Line[discPath[{4.6, 1.8}]],
      Line[discPath[{4.3, 3.6}]],
      Line[discPath[{1.2, 4.6}]]},
    {blue, PointSize[0.013], Point[{{4.6, 1.8}, {4.3, 3.6}, {1.2, 4.6}}]},
    (* Continuous relaxed sliding trajectories *)
    {Black, AbsoluteThickness[1.6],
      Line[contPath[{4.6, 1.8}]],
      Line[contPath[{1.2, 4.6}]]},
    {Black, PointSize[0.013], Point[{{0.9, 1.8}, {1.2, 2.4}}]},
    Text[Style["B-region", Sequence @@ font, GrayLevel[0.35]], {0.75, 4.0}],
    Text[Style["A-region", Sequence @@ font, GrayLevel[0.35]], {3.8, 0.7}],
    Text[Style["L: gain/hazard ray", Sequence @@ font, red], {2.85, 4.55}]},
   Frame -> True, FrameLabel -> {"x (Anaconda)", "y (Bonanza)"},
   FrameStyle -> GrayLevel[0.45], LabelStyle -> font,
   PlotRange -> {{0, 5}, {0, 5}}, AspectRatio -> 1, ImageSize -> 420]]
