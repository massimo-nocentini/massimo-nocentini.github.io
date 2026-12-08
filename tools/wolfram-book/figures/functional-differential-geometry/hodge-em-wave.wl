(* Chapter 10: Electromagnetic plane wave illustrating Faraday 2-form F and Hodge dual *F. *)
Module[{
    blue = RGBColor[0.15, 0.35, 0.65],
    red = RGBColor[0.75, 0.2, 0.1],
    font = {FontFamily -> "Times", 9.5},
    proj},
  (* Oblique projection: z along right-up diagonal, E_x vertical, B_y angled horizontal *)
  proj[{x_, y_, z_}] := {z + 0.42 y, x - 0.32 y};
  Graphics[{
    (* Propagation z-axis *)
    {Black, AbsoluteThickness[1.1], Arrowheads[0.032], Arrow[{proj[{0, 0, -0.3}], proj[{0, 0, 4 Pi + 1.0}]}]},
    (* Reference E_x and B_y axes at origin *)
    {blue, AbsoluteThickness[1.0], Arrowheads[0.03], Arrow[{proj[{0, 0, 0}], proj[{1.42, 0, 0}]}]},
    {red, AbsoluteThickness[1.0], Arrowheads[0.03], Arrow[{proj[{0, 0, 0}], proj[{0, 1.42, 0}]}]},
    (* E_x wave envelope and field arrows *)
    {blue, AbsoluteThickness[1.7], Line[Table[proj[{Cos[z], 0, z}], {z, 0, 4 Pi, 0.06}]]},
    Table[{blue, AbsoluteThickness[0.9], Arrowheads[0.02],
      Arrow[{proj[{0, 0, z}], proj[{Cos[z], 0, z}]}]}, {z, 0, 4 Pi, Pi/6}],
    (* B_y wave envelope and field arrows *)
    {red, AbsoluteThickness[1.7], Line[Table[proj[{0, Cos[z], z}], {z, 0, 4 Pi, 0.06}]]},
    Table[{red, AbsoluteThickness[0.9], Arrowheads[0.02],
      Arrow[{proj[{0, 0, z}], proj[{0, Cos[z], z}]}]}, {z, 0, 4 Pi, Pi/6}],
    Text[Style["E_x (Faraday F)", Sequence @@ font, blue], {2.15, 1.48}],
    Text[Style["B_y (Hodge dual *F)", Sequence @@ font, red], {6.28, -1.42}],
    Text[Style["z (propagation)", Sequence @@ font, Black], {12.5, -1.42}]},
    PlotRange -> {{-0.8, 14.5}, {-1.72, 1.78}}, PlotRangeClipping -> True,
    Frame -> True, FrameTicks -> None, FrameStyle -> GrayLevel[0.35],
    PlotLabel -> Style["Vacuum plane wave solving dF = 0 and d(*F) = 0", Sequence @@ font],
    AspectRatio -> 0.42, ImageSize -> 445]]
