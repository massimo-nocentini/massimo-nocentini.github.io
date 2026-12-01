(* Dijkstra (h = 0) versus A* with the Manhattan heuristic on a 9x9 grid of unit moves from
   (9, 1) to (9, 9) around a wall in column 5 (rows 2-9): expanded cells shaded, the shortest
   path in red. Cells are (row, column), drawn with row 1 at the top. *)
Module[{free, nb, astar, run, panel, red = RGBColor[0.75, 0.2, 0.1], blue = RGBColor[0.15, 0.35, 0.65],
    font = {FontFamily -> "Times", 12}},
  free = Function[x, 1 <= x[[1]] <= 9 && 1 <= x[[2]] <= 9 && ! (x[[2]] == 5 && x[[1]] >= 2)];
  nb = Function[c, Select[Map[c + # &, {{1, 0}, {-1, 0}, {0, 1}, {0, -1}}], free]];
  astar = Function[{src, dst, h}, NestWhile[Function[st, With[{u = First[MinimalBy[st[[3]], N[{st[[1]][#] + h[#], h[#]}] &]]},
      Fold[Function[{s, v}, If[MemberQ[s[[4]], v] || (KeyExistsQ[s[[1]], v] && s[[1]][v] <= s[[1]][u] + 1), s,
          {Append[s[[1]], v -> s[[1]][u] + 1], Append[s[[2]], v -> u], Union[s[[3]], {v}], s[[4]]}]],
        {st[[1]], st[[2]], DeleteCases[st[[3]], u], Append[st[[4]], u]}, If[u === dst, {}, nb[u]]]]],
      {<|{9, 1} -> 0|>, <||>, {src}, {}}, ! MemberQ[#[[4]], dst] &]];
  run = Function[h, With[{r = astar[{9, 1}, {9, 9}, h]},
      {r[[4]], Reverse[NestWhileList[r[[2]][#] &, {9, 9}, KeyExistsQ[r[[2]], #] &]]}]];
  panel = Function[{h, title}, With[{res = run[h], xy = Function[c, {c[[2]] - 1/2, 10 - c[[1]] - 1/2}]},
      Graphics[{
        {GrayLevel[0.92], Rectangle[{0, 0}, {9, 9}]},
        {RGBColor[0.72, 0.8, 0.9], Map[Rectangle[xy[#] - 1/2, xy[#] + 1/2] &, res[[1]]]},
        {Black, Map[Rectangle[xy[#] - 1/2, xy[#] + 1/2] &, Select[Tuples[Range[9], 2], ! free[#] &]]},
        {GrayLevel[1], AbsoluteThickness[0.6], Table[Line[{{i, 0}, {i, 9}}], {i, 0, 9}], Table[Line[{{0, i}, {9, i}}], {i, 0, 9}]},
        {red, AbsoluteThickness[2.2], Line[Map[xy, res[[2]]]]},
        {Black, Disk[xy[{9, 1}], 0.28]}, {Black, Text[Style["\[FivePointedStar]", 16], xy[{9, 9}]]},
        Text[Style[Row[{title, " \[LongDash] ", Length[res[[1]]], " expanded"}], Sequence @@ font], {4.5, 9.6}]},
       PlotRange -> {{-0.1, 9.1}, {-0.1, 10.1}}, ImageSize -> 240]]];
  GraphicsRow[{panel[Function[c, 0], "Dijkstra"], panel[Function[c, Total[Abs[c - {9, 9}]]], "A* (Manhattan)"]}, Spacings -> 20, ImageSize -> 520]
]
