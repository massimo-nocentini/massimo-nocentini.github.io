Module[{n = 1000, k = 100, groups = 10, start = 500, P, r, eta, mu, v, X, D, wMC, wTD, blue, font, step},
 (* 1000-state random walk: jumps of 1..100 left or right with equal probability; overflow terminates *)
 P = SparseArray[Flatten[Table[If[1 <= s + j <= n && j != 0, {s, s + j} -> 1/(2 k), Nothing],
      {s, n}, {j, -k, k}]], {n, n}];
 r = Table[(Max[0, s + k - n] - Max[0, k + 1 - s])/(2 k), {s, n}];
 eta = LinearSolve[Transpose[IdentityMatrix[n, SparseArray] - P], UnitVector[n, start]];
 mu = eta/Total[eta];
 v = LinearSolve[IdentityMatrix[n, SparseArray] - P, r];
 X = SparseArray[Table[{s, Ceiling[s groups/n]} -> 1, {s, n}], {n, groups}];
 D = SparseArray[Band[{1, 1}] -> mu];
 wMC = LinearSolve[Transpose[X].D.X, Transpose[X].D.v];
 wTD = LinearSolve[Transpose[X].D.(IdentityMatrix[n, SparseArray] - P).X, Transpose[X].D.r];
 blue = RGBColor[0.15, 0.35, 0.7]; font = {FontFamily -> "Times", 13};
 step = Function[w, Flatten[Table[{{(g - 1) n/groups + 1/2, w[[g]]}, {g n/groups + 1/2, w[[g]]}}, {g, groups}], 1]];
 ListLinePlot[{N[Transpose[{Range[n], v}]], N[step[wMC]], N[step[wTD]]},
  PlotStyle -> {Directive[Black, AbsoluteThickness[1.2]], Directive[GrayLevel[0.55], AbsoluteThickness[2]],
    Directive[blue, AbsoluteThickness[1.6]]},
  PlotLegends -> Placed[LineLegend[{"true value \!\(\*SubscriptBox[\(v\), \(\[Pi]\)]\)", "Monte Carlo fixed point (min VE)", "TD fixed point"},
     LabelStyle -> font], {0.3, 0.8}],
  Frame -> True, FrameLabel -> {"state", "value"}, FrameStyle -> GrayLevel[0.3], LabelStyle -> font,
  PlotRange -> {{1, n}, {-1, 1}}, AspectRatio -> 0.55, ImageSize -> 500]]
