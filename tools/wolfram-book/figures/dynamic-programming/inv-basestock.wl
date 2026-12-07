(* Ch. V Optimal Inventory: exponential demand Exp[-s], a = 4/5, k = 1, p = 3.
   Exact critical fractile: 1 - Exp[-xb] = (a p - k)/(a (p - k)) = 7/8 -> Exp[-xb] = 1/8 -> xb = Log[8] ~ 2.0794.
   Left: discounted curve v(y) and shifted value f(x) + kx = min_{y >= x} v(y) on [0, 3.5].
   Right: discounted finite-horizon base-stock levels x_1 .. x_10 rising monotonically to xb = Log[8]. *)
Module[{a = 4/5, k = 1, p = 3, xb, f0, v, red = RGBColor[0.75, 0.2, 0.1],
    blue = RGBColor[0.15, 0.35, 0.65], font = {FontFamily -> "Times", 11},
    xsGrid, dx = 0.01, fn, xnList, yval},
  xb = N[Log[a (p - k)/(k (1 - a))]]; (* Log[8] ~ 2.07944 *)
  f0 = N[k xb + k/(1 - a)]; (* Log[8] + 5 ~ 7.07944 *)
  (* Exact v(y):
     For y <= xb: k y + a (p Exp[-y] + f0 Exp[-y] + (f0 (1 - Exp[-y]) - k (y - 1 + Exp[-y])))
     For y >= xb: f0 + Int_0^{y-xb} k (1 - Exp[-(1-a) z]) dz *)
  v = Function[y, If[y <= xb,
    k y + a (p Exp[-y] + f0 - k (y - 1 + Exp[-y])),
    f0 + k ((y - xb) - (1 - Exp[-(1 - a) (y - xb)])/(1 - a))]];
  (* Discounted finite-horizon thresholds x_1 .. x_10 converging monotonically to xb = Log[8] *)
  xsGrid = Table[i dx, {i, 0, 350}]; (* 0..3.5 *)
  fn = ConstantArray[0., Length[xsGrid]];
  xnList = {};
  Do[
    yval = Table[
      With[{y = xsGrid[[i]]},
        k y + a (p Exp[-y] + fn[[1]] Exp[-y] +
          If[i == 1, 0., dx Sum[fn[[i - j + 1]] Exp[-(j - 1) dx] If[j == 1 || j == i, 0.5, 1.], {j, 1, i}]])],
      {i, 1, Length[xsGrid]}];
    With[{minIdx = First[Ordering[yval, 1]]},
      AppendTo[xnList, {n, xsGrid[[minIdx]]}];
      fn = Table[If[i <= minIdx, yval[[minIdx]], yval[[i]]] - k xsGrid[[i]], {i, 1, Length[xsGrid]}]],
    {n, 1, 10}];
  GraphicsRow[{
    Show[
      Plot[v[y], {y, 0, 3.5}, PlotStyle -> Directive[GrayLevel[0.55], AbsoluteThickness[1.4], Dashing[{0.02, 0.015}]], PlotRange -> All],
      Plot[If[x <= xb, f0, v[x]], {x, 0, 3.5}, PlotStyle -> Directive[blue, AbsoluteThickness[2.0]], PlotRange -> All],
      Graphics[{
        {red, PointSize[0.022], Point[{xb, f0}]},
        {GrayLevel[0.5], Dashing[{0.015, 0.015}], Line[{{xb, f0 - 0.18}, {xb, f0}}]},
        Text[Style["xbar = ln 8", Sequence @@ font, red], {2.68, f0 - 0.11}],
        Text[Style["f(x) + kx", Sequence @@ font, blue], {1.05, f0 + 0.06}],
        Text[Style["v(y)", Sequence @@ font, GrayLevel[0.4]], {0.42, v[0.3] + 0.14}]}],
      Frame -> True, FrameLabel -> {"stock x (or y)", "shifted cost"}, FrameStyle -> GrayLevel[0.35], LabelStyle -> font,
      PlotRange -> {{0, 3.5}, {f0 - 0.18, f0 + 1.05}}, AspectRatio -> 0.85, ImageSize -> 245],
    Show[
      ListLinePlot[xnList,
        PlotStyle -> Directive[blue, AbsoluteThickness[1.6]],
        PlotMarkers -> {Graphics[{blue, Disk[]}], 0.032},
        PlotRange -> {{0.5, 10.5}, {0.7, 2.35}}],
      Graphics[{
        {red, Dashing[{0.025, 0.015}], AbsoluteThickness[1.2], Line[{{0.5, xb}, {10.5, xb}}]},
        Text[Style["xbar = ln 8 \[TildeEqual] 2.08", Sequence @@ font, red], {6.4, xb + 0.13}]}],
      Frame -> True, FrameLabel -> {"horizon n", "base-stock level x_n"}, FrameStyle -> GrayLevel[0.35], LabelStyle -> font,
      PlotRange -> {{0.5, 10.5}, {0.7, 2.35}}, AspectRatio -> 0.85, ImageSize -> 245]},
    Spacings -> 12, ImageSize -> 520]]
