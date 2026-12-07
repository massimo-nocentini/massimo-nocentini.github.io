(* Chapter 6: Riordan closure landscape across P, C, S and heatmap of shifted log(C). *)
Module[{
    blue = RGBColor[0.15, 0.35, 0.65],
    red = RGBColor[0.75, 0.2, 0.1],
    amber = RGBColor[0.85, 0.55, 0.12],
    font = {FontFamily -> "Times", 9.8},
    m = 7, matC, logC, shiftLogC, grid, cols, labs, pLeft, pRight, vals, mx},
  grid = {
    {3, 3, 3, 1, 1},
    {2, 2, 2, 0, 1},
    {1, 1, 1, 0, 1}};
  cols = <|3 -> RGBColor[0.18, 0.52, 0.32], 2 -> blue, 1 -> amber, 0 -> RGBColor[0.82, 0.82, 0.84]|>;
  labs = <|3 -> "Ord+Exp", 2 -> "Ord", 1 -> "Exp", 0 -> "Neither"|>;
  pLeft = Graphics[{
    Table[With[{v = grid[[r, c]]},
      {cols[v], EdgeForm[White], Rectangle[{c - 1, 3 - r}, {c, 4 - r}],
       Text[Style[labs[v], FontFamily -> "Times", 8.5, If[v == 0, GrayLevel[0.25], White]], {c - 0.5, 3.5 - r}]}],
      {r, 1, 3}, {c, 1, 5}],
    MapIndexed[Text[Style[#1, Sequence @@ font, Black], {-0.38, 3.5 - First[#2]}] &, {"P", "C", "S"}],
    MapIndexed[Text[Style[#1, Sequence @@ font, Black], {First[#2] - 0.5, 3.22}] &, {"A^r", "A^-1", "sqrt A", "e^A", "log* A"}]},
    PlotRange -> {{-0.75, 5.15}, {-0.2, 3.55}},
    PlotLabel -> Style["Riordan closure landscape", Sequence @@ font],
    AspectRatio -> 0.72, ImageSize -> 268];
  matC = Table[If[n == 0, If[k == 0, 1, 0], If[k <= n, (k + 1)/(n + 1) Binomial[2 n - k, n - k], 0]], {n, 0, m - 1}, {k, 0, m - 1}];
  logC = Sum[(-1)^(j + 1) MatrixPower[matC - IdentityMatrix[m], j]/j, {j, 1, m - 1}];
  shiftLogC = logC[[2 ;; m, 1 ;; m - 1]];
  vals = Map[If[# == 0, 0., N[Log10[1 + Abs[#]]]] &, shiftLogC, {2}];
  mx = Max[1., Max[vals]];
  pRight = Graphics[{
    Table[With[{v = shiftLogC[[r, c]], nv = vals[[r, c]]/mx},
      {If[v == 0, White, Blend[{RGBColor[0.98, 0.90, 0.76], amber, red}, nv]],
       EdgeForm[GrayLevel[0.82]], Rectangle[{c - 1, (m - 1) - r}, {c, (m - 1) - r + 1}],
       If[v != 0, Text[Style[ToString[InputForm[v]], FontFamily -> "Times", 6.8, If[nv > 0.58, White, Black]], {c - 0.5, (m - 1) - r + 0.5}], {}]}],
      {r, 1, m - 1}, {c, 1, m - 1}]},
    PlotRange -> {{0, m - 1}, {0, m - 1}}, Frame -> True, FrameTicks -> None,
    FrameStyle -> GrayLevel[0.35],
    PlotLabel -> Style["Shifted (log C)[1:,:-1] (Exp. RA)", Sequence @@ font],
    AspectRatio -> 0.88, ImageSize -> 230];
  GraphicsRow[{pLeft, pRight}, Spacings -> 10, ImageSize -> 520]]
