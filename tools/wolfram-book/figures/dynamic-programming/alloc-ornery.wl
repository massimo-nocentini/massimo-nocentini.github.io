(* Bellman's "ornery" example (Ch. I, Sec. 15, Figs. 1-2):
   f(x) = max_{0 <= y <= x} [Exp[-10/y] + Exp[-15/(x-y)] + f(0.8 y + 0.9 (x-y))].
   Left: smooth value function f(x) on [20, 50].
   Right: discontinuous optimal policy y(x) with fine grid + continuous local refinement. *)
Module[{dx = 0.1, xs, n, g, h, f, fnew, fInt, yopt, yLeft, yRight, jumpIdx,
    blue = RGBColor[0.15, 0.35, 0.65], red = RGBColor[0.75, 0.2, 0.1],
    font = {FontFamily -> "Times", 11}},
  xs = Range[0., 50., dx];
  n = Length[xs];
  g = Function[z, If[z <= 10^-9, 0., Exp[-10./z]]];
  h = Function[z, If[z <= 10^-9, 0., Exp[-15./z]]];
  f = ConstantArray[0., n];
  Do[
    fnew = Table[
      With[{x = xs[[i]]},
        If[i == 1, 0.,
          Max[Table[
            With[{y = xs[[j]], nx = 0.8 xs[[j]] + 0.9 (x - xs[[j]])},
              With[{idx = Floor[nx/dx] + 1},
                g[y] + h[x - y] + If[idx >= n, f[[n]], f[[idx]] + (nx/dx - (idx - 1)) (f[[idx + 1]] - f[[idx]])]]],
            {j, 1, i}]]]],
      {i, 1, n}];
    f = fnew,
    {50}];
  fInt = Interpolation[Transpose[{xs, f}], InterpolationOrder -> 3];
  (* Refine y*(x) continuously on x in [20, 50] by comparing corner y=0 with interior optimum *)
  yopt = Table[
    With[{val0 = h[x] + fInt[0.9 x],
      gridBest = First[MaximalBy[Table[{g[y] + h[x - y] + fInt[0.8 y + 0.9 (x - y)], y}, {y, 2., x - 2., 0.25}], First]]},
      With[{loc = Quiet[FindMaximum[{g[y] + h[x - y] + fInt[0.8 y + 0.9 (x - y)], 0.5 <= y <= x - 0.5}, {y, gridBest[[2]]}]]},
        If[ListQ[loc] && loc[[1]] > val0, {x, y /. loc[[2]]}, {x, 0.}]]],
    {x, 20., 50., 0.15}];
  yLeft = Select[yopt, Last[#] < 0.5 &];
  yRight = Select[yopt, Last[#] >= 0.5 &];
  GraphicsRow[{
    ListLinePlot[Table[{xs[[i]], f[[i]]}, {i, Round[20/dx] + 1, n}],
      PlotStyle -> Directive[blue, AbsoluteThickness[1.8]],
      Frame -> True, FrameLabel -> {"x", "f(x)"}, FrameStyle -> GrayLevel[0.35], LabelStyle -> font,
      PlotRange -> {{20, 50}, {0, 10}}, AspectRatio -> 0.85, ImageSize -> 245],
    Show[
      ListLinePlot[{yLeft, yRight},
        PlotStyle -> {Directive[red, AbsoluteThickness[1.8]], Directive[red, AbsoluteThickness[1.8]]},
        PlotRange -> {{20, 50}, {-0.5, 22}}],
      Graphics[{
        {GrayLevel[0.55], Dashing[{0.02, 0.015}], AbsoluteThickness[1.0],
          Line[{{Last[yLeft][[1]], 0}, {First[yRight][[1]], First[yRight][[2]]}}]},
        {red, PointSize[0.022], Point[Last[yLeft]], Point[First[yRight]]},
        Text[Style["jump at x \[TildeEqual] 27.6", Sequence @@ font, GrayLevel[0.35]], {35.5, 4.5}]}],
      Frame -> True, FrameLabel -> {"x", "y(x)"}, FrameStyle -> GrayLevel[0.35], LabelStyle -> font,
      PlotRange -> {{20, 50}, {-0.5, 22}}, AspectRatio -> 0.85, ImageSize -> 245]},
    Spacings -> 12, ImageSize -> 520]]
