(* Backup diagrams for v_pi, q_pi, v_*, q_*: open circles are states, filled dots are
   state-action pairs, arcs mark a maximum over the agent's choice. *)
Module[{state, action, edge, lbl, arc, vTree, qTree, panel, rs = 0.11, ra = 0.055},
  state[p_] := {EdgeForm[{Black, AbsoluteThickness[1.2]}], White, Disk[p, rs]};
  action[p_] := {Black, Disk[p, ra]};
  edge[p_, q_] := {GrayLevel[0.35], AbsoluteThickness[1], Line[{p, q}]};
  lbl[t_, p_, off_ : {0, 0}] := Text[Style[t, 13, FontFamily -> "Times"], p, off];
  arc[c_, r_, {t1_, t2_}] := {Black, AbsoluteThickness[1.1], Circle[c, r, {t1, t2}]};
  (* state root: actions below, then next states *)
  vTree[max_] := Module[{root = {0, 0}, acts = {{-0.7, -0.8}, {0, -0.8}, {0.7, -0.8}}, nexts},
    nexts = Flatten[Table[a + {d, -0.8}, {a, acts}, {d, {-0.22, 0.22}}], 1];
    {Table[edge[root, a], {a, acts}], Table[edge[a, a + {d, -0.8}], {a, acts}, {d, {-0.22, 0.22}}],
     If[max, arc[root, 0.42, {-Pi/2 - 0.83, -Pi/2 + 0.83}], {}],
     state[root], action /@ acts, state /@ nexts,
     lbl[Style["s", Italic], root + {0.22, 0.05}],
     lbl[Style["a", Italic], {0.7, -0.8} + {0.14, 0.1}],
     lbl[Style["r", Italic], {0.7, -0.8} + {0.25, -0.38}],
     lbl[Row[{Style["s", Italic], "'"}], {0.92, -1.6} + {0.2, -0.02}],
     If[max, lbl["max", {-0.66, -0.3}], lbl[Style["\[Pi]", Italic], {-0.47, -0.3}]],
     lbl[Style["p", Italic], {-0.84, -1.2}]}];
  (* state-action root: next states below, then actions *)
  qTree[max_] := Module[{root = {0, 0}, nexts = {{-0.55, -0.8}, {0.55, -0.8}}},
    {Table[edge[root, n], {n, nexts}], Table[edge[n, n + {d, -0.8}], {n, nexts}, {d, {-0.28, 0, 0.28}}],
     If[max, Table[arc[n, 0.4, {-Pi/2 - 0.5, -Pi/2 + 0.5}], {n, nexts}], {}],
     action[root], state /@ nexts, Table[action[n + {d, -0.8}], {n, nexts}, {d, {-0.28, 0, 0.28}}],
     lbl[Row[{Style["s", Italic], ", ", Style["a", Italic]}], root + {0.3, 0.04}],
     lbl[Style["r", Italic], {0.55, -0.4} + {0.1, 0.05}],
     lbl[Style["p", Italic], {-0.42, -0.35}],
     lbl[Row[{Style["s", Italic], "'"}], {0.55, -0.8} + {0.24, 0.04}],
     lbl[Row[{Style["a", Italic], "'"}], {0.83, -1.6} + {0.18, -0.02}],
     If[max, lbl["max", {-1.0, -1.2}], lbl[Style["\[Pi]", Italic], {-0.97, -1.2}]]}];
  panel[g_, title_] := Graphics[{g, lbl[title, {0, -2.05}]},
    PlotRange -> {{-1.15, 1.15}, {-2.25, 0.2}}, ImageSize -> 150];
  GraphicsRow[{
    panel[vTree[False], Subscript[Style["v", Italic], Style["\[Pi]", Italic]]],
    panel[qTree[False], Subscript[Style["q", Italic], Style["\[Pi]", Italic]]],
    panel[vTree[True], Subscript[Style["v", Italic], "*"]],
    panel[qTree[True], Subscript[Style["q", Italic], "*"]]}, Spacings -> 10, ImageSize -> 640]
]
