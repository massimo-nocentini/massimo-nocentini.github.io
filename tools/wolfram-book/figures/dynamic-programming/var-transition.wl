(* Ch. IX, Sec. 10 Constrained Variational Problem: max Int_0^T (x - y) dt, dx/dt = 2 Sqrt[y], 0 <= y <= x.
   In the (c, T) plane, transition curve T = Sqrt[c] separates boundary region (v = c, shaded blue)
   from interior Euler region (v = T^2). Trajectories move downward in remaining horizon T. *)
Module[{red = RGBColor[0.75, 0.2, 0.1], blue = RGBColor[0.15, 0.35, 0.65],
    font = {FontFamily -> "Times", 11}, traj},
  traj = Function[{c0, T0},
    If[T0 <= Sqrt[c0],
      (* Interior: dx/ds = 2 (T0 - s) -> x(s) = c0 + 2 T0 s - s^2, T(s) = T0 - s *)
      Table[{c0 + 2 T0 s - s^2, T0 - s}, {s, 0, T0, T0/40}],
      (* Boundary until tau = (T0 - Sqrt[c0])/2: x(s) = (Sqrt[c0] + s)^2, T(s) = T0 - s; then interior *)
      With[{tau = (T0 - Sqrt[c0])/2., c1 = ((T0 + Sqrt[c0])/2.)^2, T1 = (T0 + Sqrt[c0])/2.},
        Join[
          Table[{(Sqrt[c0] + s)^2, T0 - s}, {s, 0, tau, tau/25}],
          Table[{c1 + 2 T1 s - s^2, T1 - s}, {s, 0, T1, T1/35}]]]]];
  Show[
    Graphics[{
      {RGBColor[0.88, 0.92, 0.97], Polygon[Join[Table[{c, Sqrt[c]}, {c, 0, 9, 0.08}], {{9, 3.4}, {0, 3.4}}]]}}],
    Plot[Sqrt[c], {c, 0, 9}, PlotStyle -> Directive[red, AbsoluteThickness[2.0]]],
    Graphics[{
      {Black, AbsoluteThickness[1.4],
        Line[traj[0.25, 2.5]],
        Line[traj[0.5, 1.8]],
        Line[traj[2.5, 1.2]]},
      {Black, PointSize[0.016], Point[{{0.25, 2.5}, {0.5, 1.8}, {2.5, 1.2}}]},
      {red, PointSize[0.016], Point[{{((2.5 + 0.5)/2)^2, (2.5 + 0.5)/2}, {((1.8 + Sqrt[0.5])/2)^2, (1.8 + Sqrt[0.5])/2}}]},
      Text[Style["constrained: v = c", Sequence @@ font, blue], {2.15, 3.05}],
      Text[Style["interior: v = T^2", Sequence @@ font, GrayLevel[0.3]], {6.3, 1.0}],
      Text[Style["transition T = Sqrt[c]", Sequence @@ font, red], {6.45, 2.88}]}],
    Frame -> True, FrameLabel -> {"state c", "remaining horizon T"},
    FrameStyle -> GrayLevel[0.35], LabelStyle -> font,
    PlotRange -> {{0, 9}, {0, 3.4}}, AspectRatio -> 0.62, ImageSize -> 440]]
