(* TD error along a CSC trial (Theorem thm:brain-csc): exact formulas, K + 1 = 10 cue states,
   cue at time 0, reward at time 10, R = 1, gamma = 49/50, alpha = 1/5. *)
Module[{K = 9, g = 49/50, a = 1/5, R = 1, col = RGBColor[0.12, 0.38, 0.66], pmf, tail, dTrial, dAsym, dOmit, panel},
  pmf = Function[{m, k}, Binomial[m, k] a^k (1 - a)^(m - k)];
  tail = Function[{m, k}, Sum[pmf[m, j], {j, k, m}]];
  dTrial = Function[n, Table[{t, Which[
      t == 0, R g^(K + 1) tail[n - 1, K + 1],
      1 <= t <= K + 1, R g^(K + 1 - t) pmf[n - 1, K + 1 - t],
      True, 0]}, {t, -2, 12}]];
  dAsym = Table[{t, If[t == 0, R g^(K + 1), 0]}, {t, -2, 12}];
  dOmit = Table[{t, Which[t == 0, R g^(K + 1), t == K + 1, -R, True, 0]}, {t, -2, 12}];
  panel = Function[{data, lab},
    ListPlot[N[data], Filling -> Axis, FillingStyle -> Directive[col, Thickness[0.012]],
      PlotStyle -> Directive[col, PointSize[0.025]], PlotRange -> {{-2.5, 12.5}, {-1.2, 1.25}},
      Frame -> True, Axes -> {True, False}, AxesStyle -> GrayLevel[0.6],
      FrameLabel -> {"time step", "TD error \[Delta]"}, FrameTicks -> {{{-1, 0, 1}, None}, {{0, 5, 10}, None}},
      GridLines -> {{0, 10}, None}, GridLinesStyle -> Directive[GrayLevel[0.55], Dashed],
      Epilog -> {Text[Style[lab, 12, Bold], Scaled[{0.1, 0.92}]],
        Text[Style["CS", 9, GrayLevel[0.4]], {0.9, -1.05}], Text[Style["US", 9, GrayLevel[0.4]], {11, -1.05}]},
      BaseStyle -> {FontFamily -> "Helvetica", FontSize -> 10}, ImageSize -> 250, AspectRatio -> 0.8]];
  GraphicsRow[{panel[dTrial[1], "(a)"], panel[dTrial[25], "(b)"], panel[dAsym, "(c)"], panel[dOmit, "(d)"]},
    Spacings -> 10, ImageSize -> 1000]
]
