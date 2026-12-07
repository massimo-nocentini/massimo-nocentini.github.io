(* Ch. XI: Left: Riccati quasilinearization u' = 1 + u^2, u(0) = 0 (monotone quadratic convergence to Tan[t]).
   Right: Nonlinear Perron-Frobenius turnpike convergence of x(n)/lambda^n for r1={{1,4},{3,1}}, r2={{2,1},{1,3}}. *)
Module[{red = RGBColor[0.75, 0.2, 0.1], blue = RGBColor[0.15, 0.35, 0.65],
    font = {FontFamily -> "Times", 11},
    f1, f2, f3, r1, r2, stepPF, lam, traj, norm1, norm2},
  f1 = Interpolation[Table[{t, t}, {t, 0, 1.3, 0.01}]];
  f2 = NDSolveValue[{u'[t] == 2 f1[t] u[t] - f1[t]^2 + 1, u[0] == 0}, u, {t, 0, 1.3}];
  f3 = NDSolveValue[{u'[t] == 2 f2[t] u[t] - f2[t]^2 + 1, u[0] == 0}, u, {t, 0, 1.3}];
  r1 = {{1., 4.}, {3., 1.}};
  r2 = {{2., 1.}, {1., 3.}};
  stepPF = Function[v, {Max[r1[[1]] . v, r1[[2]] . v], Max[r2[[1]] . v, r2[[2]] . v]}];
  lam = N[2 + Sqrt[5]];
  traj = NestList[stepPF, {10., 1.}, 12];
  norm1 = Table[{n, traj[[n + 1, 1]]/lam^n}, {n, 0, 12}];
  norm2 = Table[{n, traj[[n + 1, 2]]/lam^n}, {n, 0, 12}];
  GraphicsRow[{
    Plot[{f1[t], f2[t], f3[t], Tan[t]}, {t, 0, 1.3},
      PlotStyle -> {
        Directive[GrayLevel[0.6], AbsoluteThickness[1.2], Dashing[{0.02, 0.015}]],
        Directive[blue, AbsoluteThickness[1.4], Dashing[{0.025, 0.015}]],
        Directive[blue, AbsoluteThickness[1.8]],
        Directive[red, AbsoluteThickness[1.6]]},
      Frame -> True, FrameLabel -> {"t", "u_n(t)"}, FrameStyle -> GrayLevel[0.35], LabelStyle -> font,
      PlotRange -> {{0, 1.32}, {0, 3.8}}, AspectRatio -> 0.85, ImageSize -> 245,
      Epilog -> {
        Text[Style["u1 = t", Sequence @@ font, GrayLevel[0.45]], {1.05, 0.85}],
        Text[Style["u2", Sequence @@ font, blue], {1.12, 1.7}],
        Text[Style["u3 \[TildeEqual] tan(t)", Sequence @@ font, red], {0.82, 3.25}]}],
    ListLinePlot[{norm1, norm2},
      PlotStyle -> {Directive[blue, AbsoluteThickness[1.8]], Directive[red, AbsoluteThickness[1.8]]},
      PlotMarkers -> {{Graphics[{blue, Disk[]}], 0.028}, {Graphics[{red, Disk[]}], 0.028}},
      Frame -> True, FrameLabel -> {"stage n", "x_i(n) / \[Lambda]^n"}, FrameStyle -> GrayLevel[0.35], LabelStyle -> font,
      PlotRange -> {{-0.3, 12.3}, {0, 10.5}}, AspectRatio -> 0.85, ImageSize -> 245,
      Epilog -> {
        {blue, Dashing[{0.025, 0.015}], AbsoluteThickness[1.0], Line[{{0, norm1[[-1, 2]]}, {12, norm1[[-1, 2]]}}]},
        {red, Dashing[{0.025, 0.015}], AbsoluteThickness[1.0], Line[{{0, norm2[[-1, 2]]}, {12, norm2[[-1, 2]]}}]},
        Text[Style["x1(n) / \[Lambda]^n", Sequence @@ font, blue], {7.5, norm1[[-1, 2]] + 0.9}],
        Text[Style["x2(n) / \[Lambda]^n", Sequence @@ font, red], {7.5, norm2[[-1, 2]] - 0.9}]}]},
    Spacings -> 12, ImageSize -> 520]]
