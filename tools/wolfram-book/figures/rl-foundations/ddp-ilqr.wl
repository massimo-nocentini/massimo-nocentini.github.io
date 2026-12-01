(* Excess cost J_k - J* of gradient descent (with backtracking), iLQR (Gauss-Newton) and DDP
   (Newton) for the overdamped pendulum s' = s + (a - sin s)/10, cost a^2/10 per step, terminal
   10 (s_T - Pi)^2, T = 30 steps from s_0 = 0 and zero initial controls. *)
Module[{f, c, cT, roll, cost, back, fwd, step, grad, gdstep, init, jstar, il, dd, gd, curve,
    red = RGBColor[0.75, 0.2, 0.1], blue = RGBColor[0.15, 0.35, 0.65], font = {FontFamily -> "Times", 12}},
  f = Function[{s, a}, s + (a - Sin[s])/10]; c = Function[{s, a}, a^2/10]; cT = Function[s, 10 (s - Pi)^2];
  roll = Function[as, FoldList[f, 0., as]];
  cost = Function[{ss, as}, Total[MapThread[c, {Most[ss], as}]] + cT[Last[ss]]];
  back = Function[{ss, as, w}, Fold[Function[{acc, t}, With[{s = ss[[t]], a = as[[t]], Vx = acc[[1]], Vxx = acc[[2]]},
      With[{fx = Derivative[1, 0][f][s, a], fu = Derivative[0, 1][f][s, a]},
        With[{Qx = Derivative[1, 0][c][s, a] + fx Vx, Qu = Derivative[0, 1][c][s, a] + fu Vx,
            Qxx = Derivative[2, 0][c][s, a] + fx^2 Vxx + w Vx Derivative[2, 0][f][s, a],
            Quu = Derivative[0, 2][c][s, a] + fu^2 Vxx + w Vx Derivative[0, 2][f][s, a],
            Qux = Derivative[1, 1][c][s, a] + fu fx Vxx + w Vx Derivative[1, 1][f][s, a]},
          {Qx - Qux Qu/Quu, Qxx - Qux^2/Quu, Prepend[acc[[3]], -Qu/Quu], Prepend[acc[[4]], -Qux/Quu]}]]]],
    {cT'[Last[ss]], cT''[Last[ss]], {}, {}}, Reverse[Range[Length[as]]]]];
  fwd = Function[{ss, as, k, K, al}, With[{ns = FoldList[Function[{s, t}, f[s, as[[t]] + al k[[t]] + K[[t]] (s - ss[[t]])]], First[ss], Range[Length[as]]]},
      {ns, Table[as[[t]] + al k[[t]] + K[[t]] (ns[[t]] - ss[[t]]), {t, Length[as]}]}]];
  step = Function[{tr, w}, With[{b = back[tr[[1]], tr[[2]], w], J = cost @@ tr},
      First[Append[Select[Table[fwd[tr[[1]], tr[[2]], b[[3]], b[[4]], 2^-j], {j, 0, 12}], cost @@ # < J &, 1], tr]]]];
  grad = Function[{ss, as}, With[{lam = Reverse[FoldList[Function[{l, t}, Derivative[1, 0][c][ss[[t]], as[[t]]] + Derivative[1, 0][f][ss[[t]], as[[t]]] l],
        cT'[Last[ss]], Reverse[Range[2, Length[as]]]]]},
      Table[Derivative[0, 1][c][ss[[t]], as[[t]]] + Derivative[0, 1][f][ss[[t]], as[[t]]] lam[[t]], {t, Length[as]}]]];
  gdstep = Function[tr, With[{g = grad @@ tr, J = cost @@ tr},
      First[Append[Select[Table[With[{na = tr[[2]] - 2^-j g}, {roll[na], na}], {j, 0, 40}], cost @@ # < J &, 1], tr]]]];
  init = {roll[ConstantArray[0., 30]], ConstantArray[0., 30]};
  dd = Map[cost @@ # &, NestList[step[#, 1] &, init, 30]];
  il = Map[cost @@ # &, NestList[step[#, 0] &, init, 30]];
  gd = Map[cost @@ # &, NestList[gdstep, init, 30]];
  jstar = Min[dd] - 10^-12;
  curve = Function[js, Transpose[{Range[0, Length[js] - 1], js - jstar}]];
  ListLogPlot[{curve[gd], curve[il], curve[dd]}, Joined -> True, PlotMarkers -> None,
    PlotStyle -> {{Black, AbsoluteThickness[1.4]}, {blue, AbsoluteThickness[1.6]}, {red, AbsoluteThickness[1.6]}},
    PlotRange -> {{0, 30}, {10^-10, 200}}, Frame -> True, Axes -> False,
    FrameLabel -> {"iteration k", "J(k) \[Minus] J*"}, FrameStyle -> GrayLevel[0.3], LabelStyle -> font,
    Epilog -> {Text[Style["gradient descent", Sequence @@ font, Black], Scaled[{0.72, 0.8}]],
      Text[Style["iLQR", Sequence @@ font, blue], Scaled[{0.62, 0.42}]],
      Text[Style["DDP", Sequence @@ font, red], Scaled[{0.2, 0.12}]]},
    AspectRatio -> 0.62, ImageSize -> 440]
]
