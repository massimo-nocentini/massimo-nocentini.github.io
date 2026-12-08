(* Chapter 11: Exact Minkowski spacetime diagram of Sussman & Wisdom's 24/25 c Twin Paradox. *)
Module[{
    blue = RGBColor[0.15, 0.35, 0.65],
    red = RGBColor[0.75, 0.2, 0.1],
    pastelYellow = RGBColor[0.98, 0.94, 0.72],
    font = {FontFamily -> "Times", 9.5}},
  Graphics[{
    (* Light cones from start and reunion *)
    {GrayLevel[0.82], Dashed, AbsoluteThickness[0.9],
      Line[{{0, 0}, {32, 32}}], Line[{{0, 50}, {32, 18}}]},
    (* Shaded simultaneity jump along home worldline *)
    {pastelYellow, Polygon[{{0, 49/25}, {24, 25}, {0, 1201/25}}]},
    (* Outgoing and incoming lines of simultaneity from turnaround (24, 25) *)
    {blue, Dashed, AbsoluteThickness[1.2], Line[{{0, 49/25}, {24, 25}}]},
    {red, Dashed, AbsoluteThickness[1.2], Line[{{0, 1201/25}, {24, 25}}]},
    (* Home half-way simultaneity line *)
    {GrayLevel[0.65], Dotted, AbsoluteThickness[1.0], Line[{{0, 25}, {24, 25}}]},
    (* Worldlines: Homebody (black), Outgoing traveller (blue), Incoming traveller (red) *)
    {Black, AbsoluteThickness[2.0], Line[{{0, 0}, {0, 50}}]},
    {blue, AbsoluteThickness[2.0], Line[{{0, 0}, {24, 25}}]},
    {red, AbsoluteThickness[2.0], Line[{{24, 25}, {0, 50}}]},
    (* Key spacetime events *)
    {Black, PointSize[0.022], Point[{{0, 0}, {0, 25}, {24, 25}, {0, 50}}]},
    {blue, PointSize[0.022], Point[{0, 49/25}]},
    {red, PointSize[0.022], Point[{0, 1201/25}]},
    (* Clean non-overlapping labels *)
    Text[Style["Start (0, 0)", Sequence @@ font, Black], {4.5, -0.6}],
    Text[Style["Reunion (0, 50 yr)", Sequence @@ font, Black], {6.4, 50.8}],
    Text[Style["Turnaround (24 ly, 25 yr)\ntau_out = 7 yr", Sequence @@ font, Black], {30.4, 25.0}],
    Text[Style["Home: 49/25 = 1.96 yr", Sequence @@ font, blue], {5.6, 15.8}],
    Text[Style["Home: 1201/25 = 48.04 yr", Sequence @@ font, red], {6.1, 34.2}],
    Text[Style["46.08 yr simultaneity jump", Sequence @@ font, RGBColor[0.52, 0.34, 0.04]], {9.6, 27.2}],
    Text[Style["outgoing (7 yr)", Sequence @@ font, blue], {18.6, 12.8}],
    Text[Style["incoming (7 yr)", Sequence @@ font, red], {18.6, 37.2}]},
    PlotRange -> {{-3, 38.5}, {-3, 53.5}}, PlotRangeClipping -> True,
    Frame -> True, FrameStyle -> GrayLevel[0.35],
    FrameLabel -> {"spatial position x (light-years)", "home coordinate time ct (years)"},
    PlotLabel -> Style["Twin Paradox Minkowski diagram (v/c = 24/25, gamma = 25/7)", Sequence @@ font],
    LabelStyle -> font, AspectRatio -> 0.72, ImageSize -> 435]]
