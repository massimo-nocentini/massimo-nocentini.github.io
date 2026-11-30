(* Baird's counterexample: deterministic expected-update trajectories of semi-gradient TD (synchronous
   DP-style sweep), expected TDC and expected one-step emphatic TD. No sampling: each step applies the
   expectation of the update. gamma = 0.99, w0 = (1,1,1,1,1,1,10,1). *)
Module[{X, P, g = 99/100, A, C, Cp, f, w0, n = 1000, sg, tdc, etd, pbe, comp, panel,
   c1 = RGBColor[0.12, 0.38, 0.70], c2 = RGBColor[0.80, 0.33, 0.10]},
 X = N[Join[Table[2 UnitVector[8, i] + UnitVector[8, 8], {i, 6}], {UnitVector[8, 7] + 2 UnitVector[8, 8]}]];
 P = N[ConstantArray[UnitVector[7, 7], 7]];
 A = Transpose[X] . (IdentityMatrix[7]/7) . (IdentityMatrix[7] - g P) . X;
 C = Transpose[X] . (IdentityMatrix[7]/7) . X;
 Cp = PseudoInverse[C];
 f = N[ConstantArray[1/7, 7] . Inverse[IdentityMatrix[7] - g P]];
 w0 = {1., 1, 1, 1, 1, 1, 10, 1};
 sg = NestList[# - 0.01 A . # &, w0, n];
 tdc = NestList[{#[[1]] + 0.005 (-A . #[[1]] - (C - Transpose[A]) . #[[2]]),
     #[[2]] + 0.05 (-A . #[[1]] - C . #[[2]])} &, {w0, ConstantArray[0., 8]}, n][[All, 1]];
 etd = NestList[# + 0.005 Transpose[X] . DiagonalMatrix[f] . (g P . X . # - X . #) &, w0, n];
 pbe = Sqrt[(A . #) . Cp . (A . #)] & /@ tdc;
 comp = Function[{ws, k}, Transpose[{Range[0, n], ws[[All, k]]}]];
 panel = Function[{ws, extra, lab, rng},
   ListLinePlot[Join[{comp[ws, 1], comp[ws, 7], comp[ws, 8]}, extra],
    PlotStyle -> Join[{Directive[Gray, Thickness[0.006]], Directive[c1, Thickness[0.006]],
       Directive[c2, Thickness[0.006]]}, {Directive[Black, Dashed, Thickness[0.005]]}],
    PlotRange -> rng, Frame -> True, Axes -> False, AspectRatio -> 0.9, ImageSize -> 300,
    FrameLabel -> {"sweeps", None}, LabelStyle -> {FontFamily -> "Helvetica", 11},
    Epilog -> {}]];
 GraphicsRow[{
   panel[sg, {}, "semi-gradient TD", All],
   panel[tdc, {Transpose[{Range[0, n], pbe}]}, "TDC", All],
   panel[etd, {}, "emphatic TD", All]}, Spacings -> 10, ImageSize -> 920]]
