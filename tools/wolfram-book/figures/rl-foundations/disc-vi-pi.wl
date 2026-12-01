(* Value iteration and policy iteration on the two-state MDP of Mannor, Mansour and Tamar's
   Example 6.1 (gamma = 1/2), in the plane (V(s1), V(s2)): the curve of all policy values
   V^{pi_x}, 0 <= x <= 1, the policy-iteration step from x = 0 to x = 1, and value iteration from
   (5, -1), with triangles where the greedy policy is not optimal and circles where it is.
   Left: the whole run; right: the region near the policy curve. *)
Module[{g = 1/2, V, T, vi, greedyOpt, panel, red = RGBColor[0.75, 0.2, 0.1], blue = RGBColor[0.15, 0.35, 0.65],
    font = {FontFamily -> "Times", 11}},
  V = Function[x, Inverse[IdentityMatrix[2] - g {{9/10 (1 - x), x + (1 - x)/10}, {1/10, 9/10}}] . {0, 1}];
  T = Function[v, {Max[g v[[2]], g (v[[2]]/10 + 9 v[[1]]/10)], 1 + g (9 v[[2]]/10 + v[[1]]/10)}];
  vi = NestList[T, {5, -1}, 14];
  greedyOpt = Function[v, v[[2]] >= v[[2]]/10 + 9 v[[1]]/10];
  panel = Function[{range, sz, labels}, Graphics[{
    {Black, AbsoluteThickness[2.4], Line[Table[N[V[x]], {x, 0, 1, 1/50}]]},
    {blue, AbsoluteThickness[0.9], Line[N[vi]]},
    {blue, Map[If[greedyOpt[#], Disk[N[#], sz], Polygon[N[{# + {0, 1.5 sz}, # + {-1.4 sz, -sz}, # + {1.4 sz, -sz}}]]] &, vi]},
    {red, AbsoluteThickness[1.2], Dashing[{0.02, 0.012}], Arrowheads[0.04], Arrow[N[{V[0] + {0, 0.012}, V[1] + {0, 0.012}}]]},
    {red, PointSize[0.02], Point[N[{V[0], V[1]}]]}, labels},
   Frame -> True, FrameLabel -> {"V(s1)", "V(s2)"}, FrameStyle -> GrayLevel[0.3], LabelStyle -> font,
   PlotRange -> range, AspectRatio -> 0.9, ImageSize -> 250]];
  GraphicsRow[{
    panel[{{-0.3, 5.4}, {-1.3, 2.4}}, 0.09, {Text[Style["value iteration", Sequence @@ font, blue], {3.4, 0.9}]}],
    panel[{{0.05, 1.1}, {1.4, 1.98}}, 0.012, {
      Text[Style["policies x \[Element] [0, 1]", Sequence @@ font, Black], {0.5, 1.93}],
      Text[Style["x = 0", Sequence @@ font, red], N[V[0]] + {0.0, -0.05}],
      Text[Style["x = 1", Sequence @@ font, red], N[V[1]] + {0.03, -0.07}]}]}, Spacings -> 10, ImageSize -> 520]]
