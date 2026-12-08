(* Chapter 4 Wolfram SVG: Standard map Poincare-Birkhoff island chains & KAM breakup (K = 0.6 vs K = 1.35). *)
Module[{
    blue = RGBColor[0.15, 0.35, 0.65],
    red = RGBColor[0.75, 0.2, 0.1],
    font = {FontFamily -> "Times", 9.0},
    smOrbit, makePanel, p1, p2},

  smOrbit[k_, {th0_, i0_}, n_] := NestList[
    Function[{pt}, With[{in = Mod[pt[[2]] + k Sin[pt[[1]]], 2 Pi]}, {Mod[pt[[1]] + in, 2 Pi], in}]],
    {th0, i0}, n];

  makePanel[k_, title_, ics_, chaosIc_, nChaos_] := Graphics[{
      {blue, AbsolutePointSize[1.3], Point[Flatten[Map[smOrbit[k, #, 360] &, ics], 1]]},
      {red, AbsolutePointSize[1.35], Point[smOrbit[k, chaosIc, nChaos]]}},
    PlotRange -> {{0, 2 Pi}, {0, 2 Pi}}, PlotRangeClipping -> True,
    Frame -> True, FrameStyle -> GrayLevel[0.35],
    FrameLabel -> {"\[Theta]", "I"},
    PlotLabel -> Style[title, Sequence @@ font],
    LabelStyle -> font, AspectRatio -> 0.88, ImageSize -> 210];

  p1 = makePanel[0.6, "Standard map (K = 0.6): KAM curves",
    {{3.14, 0.3}, {3.14, 0.9}, {3.14, 1.5}, {3.14, 2.2}, {3.14, 2.8},
     {3.14, 3.14}, {3.14, 3.6}, {3.14, 4.2}, {3.14, 4.9}, {3.14, 5.6},
     {0.8, 3.14}, {1.6, 3.14}, {0.3, 1.8}, {0.3, 4.4}},
    {0.05, 0.05}, 1200];

  p2 = makePanel[1.35, "Standard map (K = 1.35): global chaos",
    {{3.14, 0.4}, {3.14, 0.8}, {3.14, 1.2}, {3.14, 5.1}, {3.14, 5.5},
     {3.14, 5.9}, {2.6, 3.14}, {3.6, 3.14}, {0.4, 3.14}},
    {0.05, 0.05}, 3200];

  GraphicsRow[{p1, p2}, Spacings -> 12, ImageSize -> 440]]
