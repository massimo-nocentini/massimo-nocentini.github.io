(* Ch. VIII Continuous Three-Choice Gold-Mining Phase Portrait:
   q1=1, q2=1, r1=2, r2=2, r3=3/2, r4=1.
   Left: q3=1 -> D = 1 > 0 (C3 slope = 3/2, C1 slope = 1, C2 slope = 1/2;
         exact A-C switching ray L' strictly below C2 = 0 from Bellman Ch. VIII p. 239 eq. (4),
         sL' = 3/2 u ~ 0.4003 where -1/5 + 3/4 u - 21/220 u^5 = 0).
   Right: q3=3/2 -> D = -1 < 0 (C2 slope = 3/2, C1 slope = 1, C3 slope = 3/4; C never used, slide AB on C1). *)
Module[{red = RGBColor[0.75, 0.2, 0.1], blue = RGBColor[0.15, 0.35, 0.65],
    font = {FontFamily -> "Times", 11}, small = {FontFamily -> "Times", 10},
    ray, cTraj, uL, sLp},
  ray = Function[{s, maxv}, If[s <= 1, {{0, 0}, {maxv, s maxv}}, {{0, 0}, {maxv/s, maxv}}]];
  (* Exact A-C switching ray L' strictly below C2 = 0 (slope 0.4003 < 0.5) *)
  uL = u /. FindRoot[-1/5 + 3/4 u - 21/220 u^5 == 0, {u, 0.27}];
  sLp = 3/2 uL;
  (* Under C: dx/dt = -3/2 x, dy/dt = -y -> y/x = (y0/x0) Exp[t/2], hits C3 (slope 3/2) at t = 2 Log[(3 x0)/(2 y0)] *)
  cTraj = Function[{x0, y0}, With[{tf = 2 Log[(3 x0)/(2 y0)]},
    Append[Table[{x0 Exp[-1.5 t], y0 Exp[-t]}, {t, 0, tf, tf/30}], {0, 0}]]];
  GraphicsRow[{
    Graphics[{
      (* Rays for D > 0 *)
      {red, AbsoluteThickness[2.0], Line[ray[3/2, 5]]},
      {GrayLevel[0.65], AbsoluteThickness[1.0], Dashing[{0.02, 0.015}], Line[ray[1, 5]], Line[ray[1/2, 5]]},
      {blue, AbsoluteThickness[1.4], Dashing[{0.02, 0.015}], Line[ray[sLp, 5]]},
      (* Sample trajectories for D > 0 *)
      {Black, AbsoluteThickness[1.2],
        Line[{{1.4, 4.3}, {1.4, 2.1}, {0, 0}}], (* B -> BC *)
        Line[cTraj[4.0, 3.2]], (* C -> BC *)
        Line[Join[{{4.7, 1.0}, {1.0/sLp, 1.0}}, cTraj[1.0/sLp, 1.0]]]}, (* A -> C at L' -> BC *)
      Text[Style["D > 0", Sequence @@ font, red], {0.62, 4.65}],
      Text[Style["C3 = 0 (BC)", Sequence @@ small, red], {2.35, 4.65}],
      Text[Style["C1", Sequence @@ small, GrayLevel[0.45]], {4.55, 4.2}],
      Text[Style["C2", Sequence @@ small, GrayLevel[0.45]], {4.65, 2.68}],
      Text[Style["L' (A/C)", Sequence @@ small, blue], {4.25, 1.98}],
      Text[Style["B", Sequence @@ font, Black], {0.55, 3.4}],
      Text[Style["C", Sequence @@ font, Black], {3.45, 3.65}],
      Text[Style["A", Sequence @@ font, Black], {3.9, 0.48}]},
     Frame -> True, FrameLabel -> {"x", "y"}, FrameStyle -> GrayLevel[0.35], LabelStyle -> font,
     PlotRange -> {{0, 5}, {0, 5}}, AspectRatio -> 0.95, ImageSize -> 245],
    Graphics[{
      (* Rays for D < 0 *)
      {blue, AbsoluteThickness[2.0], Line[ray[1, 5]]},
      {GrayLevel[0.65], AbsoluteThickness[1.0], Dashing[{0.02, 0.015}], Line[ray[3/2, 5]], Line[ray[3/4, 5]]},
      (* Sample trajectories for D < 0: pure B or pure A to C1, then AB slide *)
      {Black, AbsoluteThickness[1.2],
        Line[{{1.6, 4.2}, {1.6, 1.6}, {0, 0}}],
        Line[{{4.5, 2.2}, {2.2, 2.2}, {0, 0}}],
        Line[{{4.5, 0.9}, {0.9, 0.9}, {0, 0}}]},
      Text[Style["D < 0 (C unused)", Sequence @@ small, blue], {1.38, 4.68}],
      Text[Style["C2", Sequence @@ small, GrayLevel[0.45]], {3.15, 4.18}],
      Text[Style["C1 = 0 (AB)", Sequence @@ small, blue], {3.72, 4.68}],
      Text[Style["C3", Sequence @@ small, GrayLevel[0.45]], {4.62, 3.12}],
      Text[Style["B", Sequence @@ font, Black], {0.65, 3.2}],
      Text[Style["A", Sequence @@ font, Black], {3.5, 0.45}]},
     Frame -> True, FrameLabel -> {"x", "y"}, FrameStyle -> GrayLevel[0.35], LabelStyle -> font,
     PlotRange -> {{0, 5}, {0, 5}}, AspectRatio -> 0.95, ImageSize -> 245]},
    Spacings -> 12, ImageSize -> 520]]
