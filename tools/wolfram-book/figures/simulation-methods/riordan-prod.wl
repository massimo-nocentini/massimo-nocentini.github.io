(* Chapter 3: Production matrices of Pascal, Catalan, pure Stirling II, and Laguerre A021009. *)
Module[{
    blue = RGBColor[0.15, 0.35, 0.65],
    font = {FontFamily -> "Times", 9.0},
    m = 7, prodM, matP, matC, matS, matL, drawMat, mats, titles, panels},
  prodM[matM_, expQ_] := Module[{sz = Length[matM], matU, matF, matFi, matV, matO, matPM},
    matU = Table[If[i + 1 == j, 1, 0], {i, sz}, {j, sz}];
    matF = DiagonalMatrix[Table[If[expQ, (i - 1)!, 1], {i, sz}]];
    matFi = Inverse[matF];
    matV = matFi . matU . matF;
    matO = matFi . matM . matF;
    matPM = matF . Inverse[matO] . matV . matO . matFi;
    If[expQ, matFi . matPM . matF, matPM][[1 ;; sz - 1, 1 ;; sz - 1]]];
  matP = Table[Binomial[n, k], {n, 0, m - 1}, {k, 0, m - 1}];
  matC = Table[If[n == 0, If[k == 0, 1, 0], If[k <= n, (k + 1)/(n + 1) Binomial[2 n - k, n - k], 0]], {n, 0, m - 1}, {k, 0, m - 1}];
  matS = Table[StirlingS2[n, k], {n, 0, m - 1}, {k, 0, m - 1}];
  matL = Table[If[k <= n, (n!/k!) Binomial[n, k], 0], {n, 0, m - 1}, {k, 0, m - 1}];
  drawMat[mat_, title_] := Module[{sz = Length[mat], mx = Max[1., N[Max[Abs[mat]]]]},
    Graphics[{
      Table[With[{v = mat[[r, c]], nv = N[Abs[mat[[r, c]]]]/mx},
        {If[v == 0, White, Blend[{RGBColor[0.82, 0.90, 0.97], blue, RGBColor[0.08, 0.18, 0.42]}, nv]],
         EdgeForm[GrayLevel[0.82]], Rectangle[{c - 1, sz - r}, {c, sz - r + 1}],
         If[v != 0, Text[Style[ToString[v], FontFamily -> "Times", 7.8, If[nv > 0.55, White, Black]], {c - 0.5, sz - r + 0.5}], {}]}],
        {r, 1, sz}, {c, 1, sz}]},
      PlotRange -> {{0, sz}, {0, sz}}, Frame -> True, FrameTicks -> None,
      FrameStyle -> GrayLevel[0.35],
      PlotLabel -> Style[title, Sequence @@ font],
      AspectRatio -> 1, ImageSize -> 122]];
  mats = {prodM[matP, False], prodM[matC, False], prodM[matS, True], prodM[matL, True]};
  titles = {"P_P (shifted cols)", "P_C (all-ones)", "P_S^{exp} (arith.)", "P_L^{exp} (Laguerre)"};
  panels = MapThread[drawMat, {mats, titles}];
  GraphicsRow[panels, Spacings -> 8, ImageSize -> 520]]
