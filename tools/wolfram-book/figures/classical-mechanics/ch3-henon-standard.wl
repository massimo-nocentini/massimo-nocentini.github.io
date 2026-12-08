(* Chapter 3 Wolfram SVG: Henon-Heiles potential contours & Poincare section at E = 1/8. *)
Module[{
    blue = RGBColor[0.15, 0.35, 0.65],
    red = RGBColor[0.75, 0.2, 0.1],
    font = {FontFamily -> "Times", 9.0},
    p1, p2, hhSec},

  (* Left: Henon-Heiles potential V(x,y) = (x^2 + y^2)/2 + x^2 y - y^3/3 *)
  p1 = ContourPlot[(1/2) (x^2 + y^2) + x^2 y - (1/3) y^3, {x, -1.2, 1.2}, {y, -1.0, 1.3},
    Contours -> {1/48, 1/24, 1/12, 1/8, 1/6, 5/24},
    ContourShading -> None,
    ContourStyle -> Table[If[c == 1/6, Directive[red, AbsoluteThickness[1.5]], Directive[blue, AbsoluteThickness[0.95]]],
      {c, {1/48, 1/24, 1/12, 1/8, 1/6, 5/24}}],
    Frame -> True, FrameStyle -> GrayLevel[0.35],
    FrameLabel -> {"x", "y"},
    PlotLabel -> Style["H\[EAcute]non\[Dash]Heiles V(x,y); escape E = 1/6", Sequence @@ font],
    LabelStyle -> font, AspectRatio -> 0.88, ImageSize -> 210];

  (* Right: Henon-Heiles Poincare section x = 0, px > 0 at E = 1/8 *)
  hhSec[{y0_, py0_}, tmax_] := Module[{e = 1/8, px0},
    px0 = Sqrt[Max[0, 2 (e - (1/2) y0^2 + (1/3) y0^3) - py0^2]];
    Reap[NDSolve[{
        x'[t] == px[t], y'[t] == py[t],
        px'[t] == -x[t] - 2 x[t] y[t],
        py'[t] == -y[t] - x[t]^2 + y[t]^2,
        x[0] == 0, y[0] == y0, px[0] == px0, py[0] == py0,
        WhenEvent[x[t] == 0 && px[t] > 0, Sow[{y[t], py[t]}]]},
      {}, {t, 0, tmax}, MaxSteps -> 250000]][[2, 1]]];

  p2 = Module[{orbs},
    orbs = {
      {blue, hhSec[{0.22, 0.0}, 700]},
      {blue, hhSec[{0.12, 0.0}, 700]},
      {blue, hhSec[{-0.33, 0.0}, 700]},
      {blue, hhSec[{-0.26, 0.0}, 700]},
      {blue, hhSec[{0.06, 0.30}, 700]},
      {blue, hhSec[{0.06, -0.30}, 700]},
      {red,  hhSec[{-0.08, 0.0}, 3200]}};
    Graphics[
      Map[{#[[1]], AbsolutePointSize[1.5], Point[#[[2]]]} &, orbs],
      PlotRange -> {{-0.55, 0.68}, {-0.55, 0.55}},
      Frame -> True, FrameStyle -> GrayLevel[0.35],
      FrameLabel -> {"y", "p_y"},
      PlotLabel -> Style["H\[EAcute]non\[Dash]Heiles section (E = 1/8)", Sequence @@ font],
      LabelStyle -> font, AspectRatio -> 0.88, ImageSize -> 210]];

  GraphicsRow[{p1, p2}, Spacings -> 12, ImageSize -> 440]]
