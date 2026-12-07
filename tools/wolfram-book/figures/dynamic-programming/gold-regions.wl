(* Ch. II Gold-Mining Geometry:
   Left: commensurate sector decomposition L, L1, L2, M1, M2 for p1=4/5, p2=3/5, r1=r2=1/3.
   Right: exact finite-horizon boundary stabilization L1 (5/4), L2 (9/16), L3 = L (1/2)
          for p1=1/2, r1=1/2, p2=4/5, r2=1/4. *)
Module[{red = RGBColor[0.75, 0.2, 0.1], blue = RGBColor[0.15, 0.35, 0.65],
    font = {FontFamily -> "Times", 11}, small = {FontFamily -> "Times", 10},
    sL = 8/3, c = 2/3, ray},
  ray = Function[{s, maxv}, If[s <= 1, {{0, 0}, {maxv, s maxv}}, {{0, 0}, {maxv/s, maxv}}]];
  GraphicsRow[{
    Graphics[{
      {red, AbsoluteThickness[1.8], Line[ray[sL, 5]]},
      {blue, AbsoluteThickness[1.1],
        Line[ray[sL c, 5]], Line[ray[sL c^2, 5]],
        Line[ray[sL/c, 5]], Line[ray[sL/c^2, 5]]},
      Text[Style["L", Sequence @@ font, red], {2.05, 4.72}],
      Text[Style["L1 (AB)", Sequence @@ small, blue], {3.35, 4.65}],
      Text[Style["L2 (A^2B)", Sequence @@ small, blue], {4.28, 3.85}],
      Text[Style["M1", Sequence @@ small, blue], {1.12, 4.72}],
      Text[Style["M2", Sequence @@ small, blue], {0.55, 4.72}],
      Text[Style["A-region", Sequence @@ font, GrayLevel[0.35]], {3.85, 1.0}],
      Text[Style["B-region", Sequence @@ font, GrayLevel[0.35]], {0.72, 2.3}, Background -> White]},
     Frame -> True, FrameLabel -> {"x", "y"}, FrameStyle -> GrayLevel[0.35], LabelStyle -> font,
     PlotRange -> {{0, 5}, {0, 5}}, AspectRatio -> 0.95, ImageSize -> 245],
    Graphics[{
      {GrayLevel[0.55], AbsoluteThickness[1.3], Dashing[{0.025, 0.015}], Line[ray[5/4, 5]]},
      {blue, AbsoluteThickness[1.5], Line[ray[9/16, 5]]},
      {red, AbsoluteThickness[1.8], Line[ray[1/2, 5]]},
      Text[Style["L1 (N = 1, slope 5/4)", Sequence @@ small, GrayLevel[0.4]], {2.25, 4.55}],
      Text[Style["L2 (N = 2, slope 9/16)", Sequence @@ small, blue], {3.55, 3.25}],
      Text[Style["L = L3 = L4 = ... (slope 1/2)", Sequence @@ small, red], {3.35, 0.72}],
      {Black, AbsoluteThickness[1.0], Arrowheads[0.04],
        Arrow[{{2.3, 2.65}, {2.8, 1.72}}]}},
     Frame -> True, FrameLabel -> {"x", "y"}, FrameStyle -> GrayLevel[0.35], LabelStyle -> font,
     PlotRange -> {{0, 5}, {0, 5}}, AspectRatio -> 0.95, ImageSize -> 245]},
    Spacings -> 12, ImageSize -> 520]]
