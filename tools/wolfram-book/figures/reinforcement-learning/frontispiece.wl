(* Frontispiece: the 5x5 gridworld of Sutton & Barto (Example 3.5/3.8), gamma = 9/10.
   v_* by exact value iteration to convergence of the greedy policy, then the greedy policy as
   arrows over the shaded values. A = {1,2} -> A' = {5,2} with reward 10; B = {1,4} -> B' = {3,4}
   with reward 5; moves off the grid leave the state unchanged with reward -1. *)
Module[{n = 5, g = 9/10, states, moves, step, backup, v, greedy, vs, cell, arrows, lo, hi},
  states = Tuples[Range[n], 2];
  moves = {{-1, 0}, {1, 0}, {0, -1}, {0, 1}};
  step[s_, a_] := Which[
    s == {1, 2}, {{5, 2}, 10},
    s == {1, 4}, {{3, 4}, 5},
    And @@ Thread[1 <= s + a <= n], {s + a, 0},
    True, {s, -1}];
  backup[vv_] := Association[Table[s -> Max[Table[With[{t = step[s, a]}, t[[2]] + g vv[t[[1]]]], {a, moves}]], {s, states}]];
  v = Nest[backup, Association[Table[s -> 0., {s, states}]], 400];
  greedy[s_] := With[{qs = Table[With[{t = step[s, a]}, t[[2]] + g v[t[[1]]]], {a, moves}]},
    Pick[moves, Thread[qs >= Max[qs] - 10^-6]]];
  {lo, hi} = MinMax[Values[v]];
  cell[{i_, j_}] := {GrayLevel[0.97 - 0.55 (v[{i, j}] - lo)/(hi - lo)], EdgeForm[GrayLevel[0.55]],
    Rectangle[{j - 1, n - i}, {j, n - i + 1}],
    Text[Style[NumberForm[v[{i, j}], {3, 1}], 11, If[v[{i, j}] > (lo + hi)/2, White, Black],
      FontFamily -> "Times"], {j - 0.5, n - i + 0.28}]};
  arrows[{i_, j_}] := With[{c = {j - 0.5, n - i + 0.62}},
    Table[{If[v[{i, j}] > (lo + hi)/2, White, GrayLevel[0.15]], Thickness[0.006], Arrowheads[0.025],
      Arrow[{c, c + 0.22 {a[[2]], -a[[1]]}}]}, {a, greedy[{i, j}]}]];
  Graphics[{
    Table[cell[s], {s, states}], Table[arrows[s], {s, states}],
    {RGBColor[0.75, 0.2, 0.15], Text[Style["A", 13, Bold, FontFamily -> "Times"], {1.15, 4.85}],
     Text[Style["A\[Prime]", 13, Bold, FontFamily -> "Times"], {1.15, 0.85}],
     Text[Style["B", 13, Bold, FontFamily -> "Times"], {3.15, 4.85}],
     Text[Style["B\[Prime]", 13, Bold, FontFamily -> "Times"], {3.15, 2.85}]}},
   ImageSize -> 420, PlotRangePadding -> 0.05]]
