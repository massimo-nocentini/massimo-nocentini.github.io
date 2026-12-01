(* Expected linear TD(0) updates on the two-state example (features 1 and 2, both states move to
   state 2, zero rewards), gamma = 0.9, step 0.1, from w0 = 1: on-policy (weights of the stationary
   distribution (0, 1), A = 4 (1 - gamma)) and off-policy (updates at state 1 only, A = 1 - 2 gamma). *)
Module[{g = 0.9, al = 0.1, on, off, red = RGBColor[0.75, 0.2, 0.1], blue = RGBColor[0.15, 0.35, 0.65], font = {FontFamily -> "Times", 12}},
  on = NestList[# (1 - al 4 (1 - g)) &, 1., 60];
  off = NestList[# (1 - al (1 - 2 g)) &, 1., 60];
  ListLogPlot[{on, off}, DataRange -> {0, 60}, Joined -> True, PlotStyle -> {{blue, AbsoluteThickness[1.8]}, {red, AbsoluteThickness[1.8]}},
    Frame -> True, Axes -> False, FrameLabel -> {"iteration", "w"}, FrameStyle -> GrayLevel[0.3], LabelStyle -> font,
    PlotRange -> {{0, 60}, {0.05, 200}},
    Epilog -> {Text[Style["off-policy", Sequence @@ font, red], Scaled[{0.75, 0.82}]], Text[Style["on-policy", Sequence @@ font, blue], Scaled[{0.75, 0.18}]]},
    AspectRatio -> 0.62, ImageSize -> 440]]
