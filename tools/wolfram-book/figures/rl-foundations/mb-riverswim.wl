(* R-MAX (m = 10, unknown pairs are self-loops paying R_max = 1) against greedy certainty
   equivalence (each pair trusted after one visit, unvisited pairs worthless) on the six-state
   RiverSwim chain of Strehl and Littman, planning with gamma = 0.95 by value iteration, ties broken
   at random. Cumulative reward over 5000 steps, mean over seeds 1..4. *)
Module[{n = 6, P, R, vi, agent, steps = 5000, curves, blue = RGBColor[0.15, 0.35, 0.65], font = {FontFamily -> "Times", 12}},
  P = Table[Which[a == 1, UnitVector[n, Max[s - 1, 1]], s == 1, 0.4 UnitVector[n, 1] + 0.6 UnitVector[n, 2],
      s == n, 0.6 UnitVector[n, n] + 0.4 UnitVector[n, n - 1],
      True, 0.05 UnitVector[n, s - 1] + 0.6 UnitVector[n, s] + 0.35 UnitVector[n, s + 1]], {s, n}, {a, 2}];
  R = Table[Which[s == 1 && a == 1, 0.005, s == n && a == 2, 1., True, 0.], {s, n}, {a, 2}];
  vi = Function[{PP, RR}, With[{v = Nest[Function[v, Map[Max, RR + 0.95 Map[Function[row, row . v], PP, {2}]]], ConstantArray[0., n], 400]},
      Map[Function[q, RandomChoice[Flatten[Position[q, _?(# >= Max[q] - 10^-9 &)]]]], RR + 0.95 Map[Function[row, row . v], PP, {2}]]]];
  agent = Function[{m, optimistic, seed}, Module[{cnt, nxt, rew, s = 1, pol, total = 0., trace = {}, model, a, s2, r},
      SeedRandom[seed]; cnt = ConstantArray[0, {n, 2}]; nxt = ConstantArray[0, {n, 2, n}]; rew = ConstantArray[0., {n, 2}];
      model = Function[{}, {Table[If[cnt[[x, b]] >= m, nxt[[x, b]]/cnt[[x, b]], UnitVector[n, x]], {x, n}, {b, 2}],
          Table[If[cnt[[x, b]] >= m, rew[[x, b]]/cnt[[x, b]], If[optimistic, 1., 0.]], {x, n}, {b, 2}]}];
      pol = vi @@ model[];
      Do[a = pol[[s]]; s2 = RandomChoice[P[[s, a]] -> Range[n]]; r = R[[s, a]]; total += r;
        If[cnt[[s, a]] < m, cnt[[s, a]]++; nxt[[s, a, s2]]++; rew[[s, a]] += r; If[cnt[[s, a]] == m || ! optimistic, pol = vi @@ model[]]];
        s = s2; If[Mod[t, 25] == 0, AppendTo[trace, {t, total}]], {t, steps}];
      trace]];
  curves = {Mean[Table[agent[10, True, seed], {seed, 4}]], Mean[Table[agent[1, False, seed], {seed, 4}]]};
  ListLinePlot[curves, PlotStyle -> {{blue, AbsoluteThickness[1.8]}, {Black, AbsoluteThickness[1.8]}},
    Frame -> True, Axes -> False, FrameLabel -> {"time step", "cumulative reward"}, FrameStyle -> GrayLevel[0.3], LabelStyle -> font,
    PlotRange -> {{0, steps}, {0, 2200}},
    Epilog -> {Text[Style["R-MAX", Sequence @@ font, blue], Scaled[{0.62, 0.62}]],
      Text[Style["greedy certainty equivalence", Sequence @@ font, Black], Scaled[{0.62, 0.08}]]},
    AspectRatio -> 0.62, ImageSize -> 440]]
