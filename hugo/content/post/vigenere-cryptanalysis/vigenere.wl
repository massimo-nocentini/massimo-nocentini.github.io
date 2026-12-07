(* ::Package:: *)
(*
   Vigenere Cipher Cryptanalysis — Symbolic Rework in Wolfram Language
   Reworks https://github.com/massimo-nocentini/crypto-and-codes/blob/master/vigenere-cryptoanalysis.ipynb
   Runs inside the wlengine (Wolfram Engine 15.0) container and exports all bundle figures.
*)

$dir = DirectoryName[$InputFileName];
If[$dir === "", $dir = Directory[]];

Print["=== 1. ALPHABET & GROUP Z_27 ==="];
alphabet = Append[CharacterRange["a", "z"], " "];
n = Length[alphabet];
toInt = AssociationThread[alphabet -> Range[0, n - 1]];
toChar = AssociationThread[Range[0, n - 1] -> alphabet];

encode[s_String] := Lookup[toInt, Characters[s]];
decode[v_List] := StringJoin[Lookup[toChar, v]];

cleanText[raw_String] := Module[{s},
  s = ToLowerCase[raw];
  s = StringReplace[s, {",", ".", ";", ":", "-", "(", ")", "'", "\""} -> ""];
  s = StringReplace[s, "\n" -> " "];
  StringDelete[s, DigitCharacter]
];

rawText = Import[FileNameJoin[{$dir, "rest_plain_text.txt"}], "Text"];
plainText = cleanText[rawText];
encodedPlain = encode[plainText];
Nlen = Length[encodedPlain];

Print["Alphabet size n = ", n];
Print["Plaintext length N = ", Nlen];
Print["Roundtrip decode[encode[plainText]] === plainText: ", decode[encodedPlain] === plainText];
Print["Plaintext head (200 chars): ", StringTake[plainText, 200]];

Print["\n=== 2. VIGENERE ENCRYPTION & DECRYPTION OVER Z_27 ==="];
vigenereEncrypt[msg_List, key_List, mod_Integer: 27] :=
  Mod[msg + PadRight[{}, Length[msg], key], mod];

vigenereDecrypt[cip_List, key_List, mod_Integer: 27] :=
  Mod[cip - PadRight[{}, Length[cip], key], mod];

(* Use the exact 17-character key from the 2016 notebook so every number is directly comparable *)
secretKeyStr = "aayfcgecxycmojzvy";
secretKey = encode[secretKeyStr];
mTrue = Length[secretKey];
cipherVec = vigenereEncrypt[encodedPlain, secretKey];
cipherText = decode[cipherVec];

Print["Secret key (m = ", mTrue, "): ", secretKeyStr, " -> ", secretKey];
Print["Ciphertext head (200 chars): ", StringTake[cipherText, 200]];
Print["Roundtrip decrypt === plain: ", decode[vigenereDecrypt[cipherVec, secretKey]] === plainText];

Print["\n=== 3. SYMBOLIC COINCIDENCE INDEX & SHIFT-INVARIANCE PROOF ==="];
freqVector[seq_List, mod_Integer: 27] :=
  Lookup[Counts[seq], Range[0, mod - 1], 0];

coincidenceIndex[freqs_List] := Module[{tot = Total[freqs]},
  Total[freqs * (freqs - 1)] / (tot * (tot - 1))
];

(* Symbolic proof: for any symbolic frequency vector f_0..f_26 and any shift v in Z_27 *)
symF = Array[Subscript[f, #] &, n, 0];
shiftInvarianceAll = And @@ Table[
  TrueQ[Simplify[coincidenceIndex[RotateRight[symF, v]] == coincidenceIndex[symF]]],
  {v, 0, n - 1}
];
Print["Symbolic shift-invariance proof over all v in Z_27: ", shiftInvarianceAll];

(* Symbolic Friedman equation & key-length estimator *)
Clear[NN, mm, IcLang, IcRand, IcObs];
friedmanEq = IcObs == ((NN - mm)/(mm (NN - 1))) IcLang + ((NN (mm - 1))/(mm (NN - 1))) IcRand;
friedmanSolved = Simplify[Solve[friedmanEq, mm]];
Print["Symbolic Friedman estimator: ", InputForm[friedmanSolved]];

plainFreqs = freqVector[encodedPlain];
cipherFreqs = freqVector[cipherVec];
icPlain = coincidenceIndex[plainFreqs];
icCipher = coincidenceIndex[cipherFreqs];

Print["I_c(plaintext)  = ", icPlain, " = ", N[icPlain, 10]];
Print["I_c(ciphertext) = ", icCipher, " = ", N[icCipher, 10]];
Print["Uniform 1/27    = ", N[1/n, 10]];

(* Friedman estimate using observed ciphertext I_c and English+space I_c ~ 0.0772 (and textbook ~0.076) *)
mFriedmanExact = mm /. First[friedmanSolved] /. {
  NN -> Nlen, IcLang -> N[icPlain], IcRand -> 1/n, IcObs -> N[icCipher]
};
Print["Friedman m-hat (using plaintext I_c): ", N[mFriedmanExact, 6]];

(* Also with generic textbook English+space distribution *)
englishProbs = <|
  " " -> 0.1829, "e" -> 0.1027, "t" -> 0.0752, "a" -> 0.0653, "o" -> 0.0616,
  "n" -> 0.0571, "i" -> 0.0567, "s" -> 0.0532, "r" -> 0.0499, "h" -> 0.0498,
  "l" -> 0.0332, "d" -> 0.0328, "u" -> 0.0228, "c" -> 0.0223, "m" -> 0.0203,
  "f" -> 0.0198, "w" -> 0.0170, "g" -> 0.0162, "p" -> 0.0150, "y" -> 0.0143,
  "b" -> 0.0126, "v" -> 0.0080, "k" -> 0.0056, "x" -> 0.0014, "j" -> 0.0010,
  "q" -> 0.0008, "z" -> 0.0005
|>;
pEN = Normalize[Lookup[englishProbs, alphabet], Total];
icEN = Total[pEN^2];
mFriedmanBook = mm /. First[friedmanSolved] /. {
  NN -> Nlen, IcLang -> icEN, IcRand -> 1/n, IcObs -> N[icCipher]
};
Print["Textbook English+space sum(p_i^2) = ", N[icEN, 8]];
Print["Friedman m-hat (using textbook p_EN): ", N[mFriedmanBook, 6]];

Print["\n=== 4. COSET SPREADING & KEY-LENGTH DETECTION ==="];
cosets[seq_List, d_Integer] := Table[seq[[i ;; ;; d]], {i, d}];
cosetICs[seq_List, d_Integer] := N[coincidenceIndex[freqVector[#]]] & /@ cosets[seq, d];

maxD = 30;
icByD = Table[d -> cosetICs[cipherVec, d], {d, 1, maxD}] // Association;
meanICByD = KeyValueMap[{#1, Mean[#2], Min[#2], Max[#2]} &, icByD];

Print["d | Mean(I_c) | Min(I_c) | Max(I_c)"];
Do[
  Print[StringPadLeft[ToString[row[[1]]], 2], " | ",
        NumberForm[row[[2]], {6, 5}], " | ",
        NumberForm[row[[3]], {6, 5}], " | ",
        NumberForm[row[[4]], {6, 5}]],
  {row, meanICByD}
];

candidateD = First[First[MaximalBy[Rest[meanICByD], #[[2]] &]]];
Print["Detected key length m = ", candidateD];
Print["Column I_c values at d = 17: ", NumberForm[#, {6, 5}] & /@ icByD[candidateD]];

Print["\n=== 5. SYMBOLIC MUTUAL COINCIDENCE INDEX & CYCLIC CORRELATION ==="];
mutualCI[f1_List, f2_List, g_Integer] :=
  (f1 . RotateLeft[f2, g]) / (Total[f1] * Total[f2]);

(* Symbolic verification: when f1 = RotateRight[p, va], f2 = RotateRight[p, vb],
   mutualCI[f1, f2, g] at g = Mod[vb - va, n] equals (p.p)/Total[p]^2 *)
symP = Array[Subscript[p, #] &, n, 0];
mciShiftCheck = And @@ Flatten[Table[
  TrueQ[Simplify[
    mutualCI[RotateRight[symP, va], RotateRight[symP, vb], Mod[vb - va, n]] ==
    (symP . symP) / Total[symP]^2
  ]],
  {va, {0, 3, 11}}, {vb, {0, 5, 24}}
]];
Print["Symbolic I_mc peak identity I_mc(R_va p, R_vb p; vb-va) == ||p||^2: ", mciShiftCheck];

cols = cosets[cipherVec, candidateD];
colFreqs = freqVector /@ cols;

(* Full MCI table for all pairs (c, a) and ALL offsets g in 0..26 *)
mciProfile[c_Integer, a_Integer] :=
  Table[N[mutualCI[colFreqs[[c + 1]], colFreqs[[a + 1]], g]], {g, 0, n - 1}];

(* Verify 2016 notebook bug: g = 0 matches equal key letters *)
equalPairs = Select[
  Flatten[Table[{c, a}, {c, 0, candidateD - 2}, {a, c + 1, candidateD - 1}], 1],
  Mod[secretKey[[#[[2]] + 1]] - secretKey[[#[[1]] + 1]], n] == 0 &
];
Print["True equal-key-letter pairs (k_a - k_c == 0 mod 27): ", equalPairs];
Print["I_mc(col 0, col 1; g = 0) = ", N[mutualCI[colFreqs[[1]], colFreqs[[2]], 0], 8]];

(* Extract all difference congruences k_a - k_c == g (mod 27) above threshold 0.06 *)
threshold = 0.06;
allPairs = Flatten[Table[{c, a}, {c, 0, candidateD - 2}, {a, c + 1, candidateD - 1}], 1];
extracted = Table[
  Module[{c = pair[[1]], a = pair[[2]], prof, hits},
    prof = mciProfile[c, a];
    hits = Select[Table[{g, prof[[g + 1]]}, {g, 0, n - 1}], #[[2]] > threshold &];
    {c, a, hits}
  ],
  {pair, allPairs}
];

multiHits = Select[extracted, Length[#[[3]]] != 1 &];
Print["Total column pairs C(17,2) = ", Length[allPairs]];
Print["Pairs with unique hit > 0.06: ", Length[allPairs] - Length[multiHits], " / ", Length[allPairs]];
Print["Pairs with != 1 hit: ", multiHits];

(* Build symbolic congruence system over Z_27 and solve with Solve[..., Modulus -> 27] *)
Clear[k];
kVars = Table[k[i], {i, 0, candidateD - 1}];
symEqs = Table[
  k[item[[2]]] - k[item[[1]]] == item[[3, 1, 1]],
  {item, extracted}
];

(* Solve all 136 equations simultaneously modulo 27! *)
solMod27 = Solve[symEqs, Rest[kVars], Modulus -> n];
Print["Symbolic Solve of all 136 congruences mod 27 (parameterized by k[0]):"];
Print[InputForm[solMod27]];

(* Extract relative shifts delta_j so k[j] == Mod[k[0] + delta_j, 27] *)
deltas = Prepend[
  Table[Mod[(k[i] /. First[solMod27]) /. k[0] -> 0, n], {i, 1, candidateD - 1}],
  0
];
Print["Relative shifts delta = k - k[0] (mod 27): ", deltas];
Print["True    shifts delta = k - k[0] (mod 27): ", Mod[secretKey - secretKey[[1]], n]];
Print["Exact match of all 17 relative shifts: ", deltas === Mod[secretKey - secretKey[[1]], n]];

Print["\n=== 6. RESOLVING THE FREE PARAMETER k[0] VIA ENGLISH FREQUENCY MODEL ==="];
(* Score each of the 27 shifts k[0] = s against textbook English+space probabilities pEN *)
shiftScores = Table[
  Module[{candKey, decVec, decFreqs, score},
    candKey = Mod[s + deltas, n];
    decVec = vigenereDecrypt[cipherVec, candKey];
    decFreqs = freqVector[decVec];
    score = N[(decFreqs / Total[decFreqs]) . pEN];
    <|"s" -> s, "char" -> toChar[s], "key" -> decode[candKey], "score" -> score|>
  ],
  {s, 0, n - 1}
];

sortedScores = ReverseSortBy[shiftScores, #["score"] &];
Print["Top 5 candidate keys ranked by I_mc(decryption, p_EN):"];
Do[
  Print["  k[0] = ", StringPadLeft[ToString[r["s"]], 2], " ('", r["char"], "') | key = ",
        r["key"], " | score = ", NumberForm[r["score"], {6, 5}]],
  {r, Take[sortedScores, 5]}
];

best = First[sortedScores];
recoveredKeyStr = best["key"];
recoveredPlain = decode[vigenereDecrypt[cipherVec, encode[recoveredKeyStr]]];
Print["Recovered key: ", recoveredKeyStr];
Print["Matches secret key: ", recoveredKeyStr === secretKeyStr];
Print["Matches entire plaintext (", Nlen, " chars): ", recoveredPlain === plainText];
Print["Decrypted opening (240 chars): ", StringTake[recoveredPlain, 240]];

Print["\n=== 7. EXPORTING TUFTE-STYLED SVG FIGURES ==="];
(* Shared Tufte typography & muted palette *)
tufteBlue = RGBColor[0.16, 0.36, 0.56];
tufteRed  = RGBColor[0.68, 0.18, 0.16];
tufteGray = GrayLevel[0.45];
tufteLight = GrayLevel[0.82];
baseFont = {FontFamily -> "Times", FontSize -> 11};
symLabels = Replace[alphabet, " " -> "sp", {1}];

(* Figure 1: Plaintext vs Ciphertext symbol frequency distributions *)
pPlain = N[plainFreqs / Nlen];
pCipher = N[cipherFreqs / Nlen];

fig1 = GraphicsRow[{
  BarChart[pPlain,
    ChartStyle -> Directive[tufteBlue, EdgeForm[None]],
    PlotRange -> {{0.3, n + 0.7}, {0, 0.19}},
    Frame -> {{True, False}, {True, False}},
    FrameTicks -> {{Automatic, None}, {Transpose[{Range[n], Style[#, 9] & /@ symLabels}], None}},
    FrameLabel -> {"Alphabet symbol", "Relative frequency"},
    PlotLabel -> Style[Row[{"Plaintext  (", Style["I", Italic], Subscript["", "c"], " = ", NumberForm[N[icPlain], {5, 4}], ")"}], 12],
    GridLines -> {None, {{1/n, Directive[tufteRed, Dashed, Thickness[0.003]]}}},
    BaseStyle -> baseFont,
    ImageSize -> 445,
    AspectRatio -> 0.54,
    ImagePadding -> {{48, 8}, {38, 24}}
  ],
  BarChart[pCipher,
    ChartStyle -> Directive[GrayLevel[0.48], EdgeForm[None]],
    PlotRange -> {{0.3, n + 0.7}, {0, 0.19}},
    Frame -> {{True, False}, {True, False}},
    FrameTicks -> {{Automatic, None}, {Transpose[{Range[n], Style[#, 9] & /@ symLabels}], None}},
    FrameLabel -> {"Alphabet symbol", None},
    PlotLabel -> Style[Row[{"Ciphertext  (", Style["I", Italic], Subscript["", "c"], " = ", NumberForm[N[icCipher], {5, 4}], ")"}], 12],
    GridLines -> {None, {{1/n, Directive[tufteRed, Dashed, Thickness[0.003]]}}},
    Epilog -> {
      Text[Style["uniform 1/27 = 0.0370", 10, tufteRed], {19, 0.072}]
    },
    BaseStyle -> baseFont,
    ImageSize -> 445,
    AspectRatio -> 0.54,
    ImagePadding -> {{36, 10}, {38, 24}}
  ]
}, Spacings -> 8, ImageSize -> 910];
Export[FileNameJoin[{$dir, "freq-comparison.svg"}], fig1];
Print["Exported freq-comparison.svg"];

(* Figure 2: Coincidence Index vs Candidate Key Length d = 1..30 *)
colDots = Flatten[KeyValueMap[Function[{d, vals}, {d, #} & /@ vals], icByD], 1];
meanPts = {#[[1]], #[[2]]} & /@ meanICByD;

fig2 = Show[
  ListPlot[colDots,
    PlotStyle -> Directive[GrayLevel[0.65], PointSize[0.008]],
    PlotRange -> {{0.5, 30.5}, {0.025, 0.095}},
    Frame -> {{True, False}, {True, False}},
    FrameTicks -> {{Automatic, None}, {Range[1, 30, 2], None}},
    FrameLabel -> {"Candidate key length d", "Column coincidence index"},
    GridLines -> {None, {
      {1/n, Directive[tufteGray, Dashed, Thickness[0.002]]},
      {N[icPlain], Directive[tufteBlue, Dotted, Thickness[0.0025]]}
    }},
    BaseStyle -> baseFont,
    ImageSize -> 860,
    AspectRatio -> 0.36
  ],
  ListLinePlot[meanPts,
    PlotRange -> All,
    PlotStyle -> Directive[tufteBlue, Thickness[0.003]]
  ],
  ListPlot[{{17, Mean[icByD[17]]}},
    PlotStyle -> Directive[tufteRed, PointSize[0.015]]
  ],
  Graphics[{
    Text[Style[Row[{"d = 17  (mean ", NumberForm[Mean[icByD[17]], {5, 4}], ", all 17 columns > 0.070)"}], 11, tufteRed, Bold], {17, 0.0915}],
    Text[Style[Row[{"English plaintext  ", NumberForm[N[icPlain], {5, 4}]}], 10, tufteBlue], {6.0, 0.0805}],
    Text[Style["uniform  1/27 = 0.0370", 10, tufteGray], {25.0, 0.0325}]
  }]
];
Export[FileNameJoin[{$dir, "ic-keylength.svg"}], fig2];
Print["Exported ic-keylength.svg"];

(* Figure 3: Mutual Coincidence Index heatmap for column 0 vs columns 1..16 across offsets g = 0..26 *)
mciGrid = Table[N[mutualCI[colFreqs[[1]], colFreqs[[a + 1]], g]], {a, 1, candidateD - 1}, {g, 0, n - 1}];

fig3 = ArrayPlot[mciGrid,
  ColorFunction -> (Blend[{White, RGBColor[0.82, 0.89, 0.96], tufteBlue, tufteRed}, Rescale[#, {0.028, 0.084}]] &),
  ColorFunctionScaling -> False,
  Frame -> True,
  FrameTicks -> {
    {Table[{a, "col " <> ToString[a]}, {a, 1, candidateD - 1}], None},
    {Table[{g + 1, ToString[g]}, {g, 0, n - 1, 2}], None}
  },
  FrameLabel -> {"Column index a (paired with column 0)", Row[{"Candidate shift ", Style["g", Italic], " \[Congruent] ", Subscript[Style["k", Italic], Style["a", Italic]], " - ", Subscript[Style["k", Italic], "0"], " (mod 27)"}]},
  PlotLegends -> Placed[
    BarLegend[
      {Blend[{White, RGBColor[0.82, 0.89, 0.96], tufteBlue, tufteRed}, Rescale[#, {0.028, 0.084}]] &, {0.028, 0.084}},
      LegendLabel -> Style[Subscript[Style["I", Italic], "mc"], 11]
    ],
    Right
  ],
  Mesh -> All,
  MeshStyle -> Directive[GrayLevel[0.92], Thickness[0.001]],
  BaseStyle -> baseFont,
  ImageSize -> 860,
  AspectRatio -> 0.56
];
Export[FileNameJoin[{$dir, "mci-matrix.svg"}], fig3];
Print["Exported mci-matrix.svg"];

(* Figure 4: Resolving the final degree of freedom k_0 in Z_27 *)
scoreVals = #["score"] & /@ shiftScores;
barStyles = Table[
  If[s == best["s"], Directive[tufteRed, EdgeForm[None]], Directive[GrayLevel[0.62], EdgeForm[None]]],
  {s, 0, n - 1}
];

fig4 = BarChart[scoreVals,
  ChartStyle -> barStyles,
  PlotRange -> {{0.3, n + 0.7}, {0, 0.088}},
  Frame -> {{True, False}, {True, False}},
  FrameTicks -> {{Automatic, None}, {Transpose[{Range[n], symLabels}], None}},
  FrameLabel -> {Row[{"Free parameter ", Subscript[Style["k", Italic], "0"], " (symbol)"}], "Mutual coincidence with English model"},
  GridLines -> {None, {{1/n, Directive[tufteGray, Dashed, Thickness[0.0025]]}}},
  Epilog -> {
    Text[Style[Row[{Subscript[Style["k", Italic], "0"], " = 0 ('a')  \[RightArrow]  key = ", recoveredKeyStr, "  (score ", NumberForm[best["score"], {5, 4}], ")"}], 11, tufteRed, Bold], {12.5, 0.081}],
    Text[Style["uniform baseline 1/27 = 0.0370", 10, tufteGray], {21.5, 0.056}]
  },
  BaseStyle -> baseFont,
  ImageSize -> 840,
  AspectRatio -> 0.36,
  ImagePadding -> {{52, 12}, {38, 12}}
];
Export[FileNameJoin[{$dir, "shift-score.svg"}], fig4];
Print["Exported shift-score.svg"];

Print["\nALL DONE."];
Exit[];
