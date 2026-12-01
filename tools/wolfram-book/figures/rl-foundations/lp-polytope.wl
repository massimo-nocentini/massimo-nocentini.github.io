(* The value linear program of the two-state MDP of Example 6.1 (gamma = 1/2): the feasible set
   V >= T*V (shaded), the policy values V^{pi_x} for 0 <= x <= 1 (black), the optimum V* and the
   descent direction -mu of the objective (red). *)
Module[{V, red = RGBColor[0.75, 0.2, 0.1], blue = RGBColor[0.15, 0.35, 0.65], font = {FontFamily -> "Times", 12}},
  V = Function[x, Inverse[IdentityMatrix[2] - 1/2 {{9/10 (1 - x), x + (1 - x)/10}, {1/10, 9/10}}] . {0, 1}];
  Show[
    Graphics[{Directive[RGBColor[0.15, 0.35, 0.65], Opacity[0.18]], EdgeForm[Directive[RGBColor[0.15, 0.35, 0.65], AbsoluteThickness[1.2]]],
      Polygon[{{20/21, 40/21}, {5/4, 5/2}, {8/5, 5/2}, {8/5, (8/5 + 20)/11}}]}],
    Graphics[{
      {Black, AbsoluteThickness[2.2], Line[Table[N[V[x]], {x, 0, 1, 1/50}]]},
      {red, PointSize[0.022], Point[N[V[1]]]},
      {red, AbsoluteThickness[1.4], Arrowheads[0.04], Arrow[{N[V[1]] + {0.35, 0.3}, N[V[1]] + {0.12, 0.08}}]},
      Text[Style["V* = (20/21, 40/21)", Sequence @@ font, red], N[V[1]] + {0.38, -0.07}],
      Text[Style["feasible: V \[GreaterEqual] T*V", Sequence @@ font, blue], {1.1, 2.4}],
      Text[Style["policy values", Sequence @@ font, Black], {0.45, 1.79}]}],
    Frame -> True, FrameLabel -> {"V(s1)", "V(s2)"}, FrameStyle -> GrayLevel[0.3], LabelStyle -> font,
    PlotRange -> {{0, 1.6}, {1.6, 2.5}}, AspectRatio -> 0.62, ImageSize -> 440]]
