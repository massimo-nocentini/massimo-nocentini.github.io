(* Expected pseudo-regret of greedy (each arm once, then best empirical mean), explore-then-commit
   (M = 200 pulls per arm) and UCB (radius sqrt(2 log T / n)) on a two-armed Bernoulli bandit with
   means 0.5 and 0.4, horizon 10^4, averaged over 200 runs (SeedRandom[1]). *)
Module[{T = 10000, runs = 200, run, curves, pts, blue = RGBColor[0.15, 0.35, 0.65], font = {FontFamily -> "Times", 12}},
  run = Compile[{{alg, _Integer}, {T, _Integer}},
    Module[{mu = {0.5, 0.4}, n = {0., 0.}, s = {0., 0.}, reg = Table[0., {T}], acc = 0., a = 1, r = 0., lg = Log[1. T]},
      Do[
        a = Which[
          t <= 2, t,
          alg == 1, If[s[[1]]/n[[1]] >= s[[2]]/n[[2]], 1, 2],
          alg == 2, If[t <= 400, If[OddQ[t], 1, 2], If[s[[1]]/n[[1]] >= s[[2]]/n[[2]], 1, 2]],
          True, If[s[[1]]/n[[1]] + Sqrt[2 lg/n[[1]]] >= s[[2]]/n[[2]] + Sqrt[2 lg/n[[2]]], 1, 2]];
        r = If[RandomReal[] < mu[[a]], 1., 0.];
        If[alg != 2 || t <= 400, n[[a]] += 1; s[[a]] += r];
        If[a == 2, acc += 0.1]; reg[[t]] = acc, {t, T}];
      reg]];
  SeedRandom[1];
  curves = Table[Mean[Table[run[alg, T], {runs}]], {alg, 3}];
  pts = Union[Round[10^Range[0., 4., 0.04]]];
  ListLogLinearPlot[Map[Transpose[{pts, #[[pts]]}] &, curves], Joined -> True,
    PlotStyle -> {{Black, AbsoluteThickness[1.6]}, {GrayLevel[0.55], AbsoluteThickness[1.6]}, {blue, AbsoluteThickness[1.8]}},
    Frame -> True, Axes -> False, FrameLabel -> {"round t", "regret"}, FrameStyle -> GrayLevel[0.3], LabelStyle -> font,
    PlotRange -> {{1, T}, {0, All}},
    Epilog -> {Text[Style["greedy", Sequence @@ font, Black], Scaled[{0.85, 0.9}]],
      Text[Style["explore-then-commit", Sequence @@ font, GrayLevel[0.45]], Scaled[{0.55, 0.22}]],
      Text[Style["UCB", Sequence @@ font, blue], Scaled[{0.9, 0.3}]]},
    AspectRatio -> 0.62, ImageSize -> 440]]
