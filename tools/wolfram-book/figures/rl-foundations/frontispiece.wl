(* Frontispiece: value iteration on the two-state MDP of Mannor, Mansour and Tamar's Example 6.1
   (gamma = 1/2) from a 7 x 7 grid of starting points in the value plane; every trajectory contracts
   to V* = (20/21, 40/21), the lowest corner of the feasible set V >= T*V of the value LP (shaded),
   where the segment of the values of all stationary policies (black) ends. *)
Module[{T, V, starts, trajs, blue = RGBColor[0.15, 0.35, 0.65], red = RGBColor[0.75, 0.2, 0.1]},
  T = Function[v, {Max[v[[2]]/2, (v[[2]]/10 + 9 v[[1]]/10)/2], 1 + (9 v[[2]]/10 + v[[1]]/10)/2}];
  V = Function[x, Inverse[IdentityMatrix[2] - 1/2 {{9/10 (1 - x), x + (1 - x)/10}, {1/10, 9/10}}] . {0, 1}];
  starts = Flatten[Table[{a, b}, {a, -2., 4., 1.}, {b, -1., 5., 1.}], 1];
  trajs = Map[NestList[T, #, 25] &, starts];
  Graphics[{
    {Opacity[0.12], blue, Polygon[{{20/21, 40/21}, {2.5, 5}, {5, 5}, {5, (5 + 20)/11}}]},
    {blue, AbsoluteThickness[0.9], Line[{{20/21, 40/21}, {2.5, 5}}], Line[{{20/21, 40/21}, {5, (5 + 20)/11}}]},
    {GrayLevel[0.35], AbsoluteThickness[0.6], Map[Line, trajs]},
    {GrayLevel[0.25], PointSize[0.009], Point[starts]},
    {Black, AbsoluteThickness[2.6], Line[Table[N[V[x]], {x, 0, 1, 1/20}]]},
    {red, Disk[{20/21, 40/21}, 0.09]}},
   Frame -> True, FrameTicks -> None, FrameStyle -> GrayLevel[0.55], PlotRange -> {{-2.3, 4.3}, {-1.3, 5.3}}, ImageSize -> 420]]
