(* Chapter 8: Fourfold occupancy counts (4 boxes) and Mahonian bounded-multiplicity distribution. *)
Module[{
    blue = RGBColor[0.15, 0.35, 0.65],
    red = RGBColor[0.75, 0.2, 0.1],
    font = {FontFamily -> "Times", 10.2},
    mah, bin4, drawBars, pLeft, pRight},
  drawBars[vals_, col_, xlab_, ylab_, title_] := Module[{len = Length[vals], mx = Max[vals]},
    Graphics[{
      Table[{col, EdgeForm[White], Rectangle[{i - 0.36, 0}, {i + 0.36, vals[[i]]}],
        Text[Style[ToString[vals[[i]]], FontFamily -> "Times", 9.0, GrayLevel[0.2]], {i, vals[[i]] + 0.06 mx}]},
        {i, 1, len}]},
      PlotRange -> {{0.35, len + 0.65}, {0, 1.18 mx}},
      Frame -> True, FrameStyle -> GrayLevel[0.35],
      FrameTicks -> {{Automatic, None}, {Table[{i, ToString[i - 1]}, {i, 1, len}], None}},
      FrameLabel -> {xlab, ylab}, LabelStyle -> font,
      PlotLabel -> Style[title, Sequence @@ font],
      AspectRatio -> 0.80, ImageSize -> 248]];
  bin4 = Table[Binomial[4, k], {k, 0, 4}];
  mah = CoefficientList[Expand[(1 + t) (1 + t + t^2) (1 + t + t^2 + t^3)], t];
  pLeft = drawBars[bin4, blue, "occupied boxes k", "configurations", "4-box maybe(u_i z): C(4, k)"];
  pRight = drawBars[mah, red, "total objects k", "[z^k] coeff", "Bounded multiplicity: Mahonian [4]_t!"];
  GraphicsRow[{pLeft, pRight}, Spacings -> 12, ImageSize -> 520]]
