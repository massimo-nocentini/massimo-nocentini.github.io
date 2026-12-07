#!/usr/bin/env node
// Reproduces every symbolic derivation, modular congruence solve, decryption check,
// and dark-mode-aware SVG figure of "Vigenère Cipher Cryptanalysis in Wolfram Language"
// using the wolfram-ws-bridge JavaScript bundle (wxf.js + wxf.wasm + wolfram-socket.js + js-helpers.js).
//
// Usage:
//   WSBRIDGE_URL="ws://127.0.0.1:18210/ws?token=vigenere" node vigenere.mjs

import { readFile, writeFile } from 'node:fs/promises'
import path from 'node:path'
import { fileURLToPath } from 'node:url'
import { WXF, toInputForm } from '/data/bitcoin/mnocentini-home/Developer/working-copies/wolfram-ws-bridge/web/wxf.js'
import { WolframSocket } from '/data/bitcoin/mnocentini-home/Developer/working-copies/wolfram-ws-bridge/web/wolfram-socket.js'
import { W, requestOf, toJS, wlText } from '/data/bitcoin/mnocentini-home/Developer/working-copies/wolfram-ws-bridge/web/js-helpers.js'

const __dirname = path.dirname(fileURLToPath(import.meta.url))
const BRIDGE_DIR = process.env.WSBRIDGE_DIR || '/data/bitcoin/mnocentini-home/Developer/working-copies/wolfram-ws-bridge'
const URL_WS = process.env.WSBRIDGE_URL || 'ws://127.0.0.1:18210/ws?token=vigenere'
const WASM_PATH = path.join(BRIDGE_DIR, 'web/wxf.wasm')

// Tufte light -> dark CSS palette (same pattern as bayesian-hoff/generate_figures_wolfram.mjs)
const PALETTE = [
  ['#111111', '#dddddd'], // INK
  ['#555555', '#aaaaaa'], // MUTED
  ['#888888', '#8f8f8f'], // FAINT
  ['#e3e3e3', '#333333'], // GRID
  ['#295c8f', '#6ca4dc'], // TUFTE BLUE
  ['#ad2e29', '#e26a64'], // TUFTE RED
  ['#fffff8', '#151515'], // PAPER
]

const DARK_CSS =
  '<style>@media (prefers-color-scheme: dark){' +
  PALETTE.map(([light, dark]) =>
    `[style*="fill:${light}"]{fill:${dark}!important}[style*="stroke:${light}"]{stroke:${dark}!important}` +
    `[style*="fill: ${light}"]{fill:${dark}!important}[style*="stroke: ${light}"]{stroke:${dark}!important}`
  ).join('') +
  '}</style>'

const PALETTE_RGB = PALETTE.map(([hex]) => {
  const n = parseInt(hex.slice(1), 16)
  return { hex, pct: [(n >> 16) & 255, (n >> 8) & 255, n & 255].map(v => (v / 255) * 100) }
})

function postprocessSvg(rawSvg) {
  let svg = rawSvg.replace(/rgb\(\s*([\d.]+)%\s*,\s*([\d.]+)%\s*,\s*([\d.]+)%\s*\)/g, (match, r, g, b) => {
    const rv = parseFloat(r), gv = parseFloat(g), bv = parseFloat(b)
    if (rv < 0.5 && gv < 0.5 && bv < 0.5) return '#111111'
    for (const { hex, pct } of PALETTE_RGB) {
      if (Math.abs(rv - pct[0]) < 0.45 && Math.abs(gv - pct[1]) < 0.45 && Math.abs(bv - pct[2]) < 0.45) return hex
    }
    return match
  })
  svg = svg.replace(/<(?:rect|path)[^>]*fill:\s*rgb\(100%,\s*99\.99\d*%,\s*100%\)[^>]*\/>/g, '')
  svg = svg.replace(/<(?:rect|path)[^>]*fill:\s*rgb\(100%,\s*100%,\s*100%\)[^>]*\/>/g, '')
  svg = svg.replace(/(<svg\b[^>]*>)/, `$1${DARK_CSS}`)
  return svg
}

const wxf = await WXF.load(await readFile(WASM_PATH))
const socket = await WolframSocket.open(URL_WS, wxf)

// Standard wolfram-ws-bridge JS-mode helpers: wl`...` / wl(expr) and show`...` / show(expr)
const evalReq = async (req, print = false, label = '') => {
  const reply = await socket.evaluate(req)
  if (!reply.success) {
    throw new Error(`Kernel error (${reply.failure}): ${reply.message} [${typeof req === 'string' ? req.slice(0, 120) : toInputForm(req).slice(0, 120)}]`)
  }
  if (reply.messages?.length) {
    console.error('  messages:', reply.messages.join(' | '))
  }
  if (print) {
    if (label) console.log(`\n--- ${label} ---`)
    console.log('  InputForm:', reply.inputForm)
    if (reply.tex) console.log('  TeXForm:  ', reply.tex)
  }
  return reply
}

const wl = async (...args) => (await evalReq(requestOf(args), false)).result
const show = async (...args) => (await evalReq(requestOf(args), true)).result
const showLabeled = async (label, ...args) => (await evalReq(requestOf(args), true, label)).result

try {
  // =========================================================================
  // 1. Alphabet, group Z_27, plaintext, and Vigenere cipher
  // =========================================================================
  const rawText = await readFile(path.join(__dirname, 'rest_plain_text.txt'), 'utf8')
  const plainText = rawText
    .toLowerCase()
    .replace(/[,.;:\-()'"]/g, '')
    .replace(/\n/g, ' ')
    .replace(/\d+/g, '')

  await wl`
    alphabet = Append[CharacterRange["a", "z"], " "];
    n = Length[alphabet];
    toInt  = AssociationThread[alphabet -> Range[0, n - 1]];
    toChar = AssociationThread[Range[0, n - 1] -> alphabet];
    encode[s_String] := Lookup[toInt, Characters[s]];
    decode[v_List]   := StringJoin[Lookup[toChar, v]];
    vigenereEncrypt[msg_List, key_List, mod_Integer: 27] :=
      Mod[msg + PadRight[{}, Length[msg], key], mod];
    vigenereDecrypt[cip_List, key_List, mod_Integer: 27] :=
      Mod[cip - PadRight[{}, Length[cip], key], mod];
    freqVector[seq_List, mod_Integer: 27] :=
      Lookup[Counts[seq], Range[0, mod - 1], 0];
    coincidenceIndex[freqs_List] := Module[{tot = Total[freqs]},
      Total[freqs * (freqs - 1)] / (tot * (tot - 1))];
    cosets[seq_List, d_Integer] := Table[seq[[i ;; ;; d]], {i, d}];
    cosetICs[seq_List, d_Integer] := N[coincidenceIndex[freqVector[#]]] & /@ cosets[seq, d];
    mutualCI[f1_List, f2_List, g_Integer] := (f1 . RotateLeft[f2, g]) / (Total[f1] * Total[f2]);
    Null
  `

  const secretKeyStr = 'aayfcgecxycmojzvy'
  await wl`plainText = ${plainText}; encodedPlain = encode[plainText]; msgLen = Length[encodedPlain];`
  await wl`secretKey = encode[${secretKeyStr}]; cipherVec = vigenereEncrypt[encodedPlain, secretKey];`

  const nVal = toJS(await showLabeled('Alphabet size & plaintext length', W.List(W.n, W.msgLen)))
  const keyVec = toJS(await showLabeled('Secret key vector in Z_27', W.secretKey))
  const roundtripOk = toJS(await showLabeled('Roundtrip decrypt === plainText', 'decode[vigenereDecrypt[cipherVec, secretKey]] === plainText'))
  if (!roundtripOk) throw new Error('Roundtrip failed')

  // =========================================================================
  // 2. Symbolic Coincidence Index, Shift-Invariance Proof & Friedman Estimator
  // =========================================================================
  const shiftInv = toJS(await showLabeled(
    'Symbolic shift-invariance proof over all v in Z_27',
    `With[{symF = Array[Subscript[f, #] &, 27, 0]},
      And @@ Table[TrueQ[Simplify[coincidenceIndex[RotateRight[symF, v]] == coincidenceIndex[symF]]], {v, 0, 26}]]`
  ))
  if (!shiftInv) throw new Error('Shift-invariance proof failed')

  const friedmanSol = await showLabeled(
    'Symbolic Friedman estimator (Solve)',
    `Simplify[Solve[icObs == ((msgN - keyM)/(keyM (msgN - 1))) icLang + ((msgN (keyM - 1))/(keyM (msgN - 1))) icRand, keyM]]`
  )

  await wl`plainFreqs = freqVector[encodedPlain]; cipherFreqs = freqVector[cipherVec];`
  await showLabeled('Exact rational I_c(plaintext), I_c(ciphertext), 1/27',
    `{coincidenceIndex[plainFreqs], coincidenceIndex[cipherFreqs], 1/27}`)
  await showLabeled('Decimal I_c(plaintext), I_c(ciphertext), 1/27',
    `N[{coincidenceIndex[plainFreqs], coincidenceIndex[cipherFreqs], 1/27}, 6]`)

  // Textbook English+space model (no peeking at plaintext)
  const englishProbs = {
    ' ': 0.1829, e: 0.1027, t: 0.0752, a: 0.0653, o: 0.0616, n: 0.0571, i: 0.0567,
    s: 0.0532, r: 0.0499, h: 0.0498, l: 0.0332, d: 0.0328, u: 0.0228, c: 0.0223,
    m: 0.0203, f: 0.0198, w: 0.0170, g: 0.0162, p: 0.0150, y: 0.0143, b: 0.0126,
    v: 0.0080, k: 0.0056, x: 0.0014, j: 0.0010, q: 0.0008, z: 0.0005,
  }
  const alphabetArr = [...'abcdefghijklmnopqrstuvwxyz', ' ']
  const pENRaw = alphabetArr.map(ch => englishProbs[ch])
  const pENSum = pENRaw.reduce((a, b) => a + b, 0)
  const pEN = pENRaw.map(v => v / pENSum)
  await wl`pEN = ${pEN};`

  await showLabeled('Friedman m-hat (textbook pEN vs exact plaintext I_c)',
    wlText`With[{fSol = ${friedmanSol}},
      N[{keyM /. First[fSol] /. {msgN -> msgLen, icLang -> Total[pEN^2], icRand -> 1/27, icObs -> coincidenceIndex[cipherFreqs]},
         keyM /. First[fSol] /. {msgN -> msgLen, icLang -> coincidenceIndex[plainFreqs], icRand -> 1/27, icObs -> coincidenceIndex[cipherFreqs]}}, 6]]`)

  // =========================================================================
  // 3. Coset Spreading (d = 1..30)
  // =========================================================================
  await wl`icByD = Association @ Table[d -> cosetICs[cipherVec, d], {d, 1, 30}];`
  const keyLength = toJS(await showLabeled(
    'Detected key length m (maximizing mean column I_c for d >= 2)',
    `First[First[MaximalBy[KeyValueMap[{#1, Mean[#2]} &, KeyDrop[icByD, 1]], Last]]]`
  ))
  if (keyLength !== 17) throw new Error(`Expected keyLength=17, got ${keyLength}`)
  await showLabeled('Summary at d = 17: {Mean, Min, Max}',
    `N[{Mean[icByD[17]], Min[icByD[17]], Max[icByD[17]]}, 6]`)

  // =========================================================================
  // 4. Symbolic Mutual Coincidence Index & Cyclic Cross-Correlation
  // =========================================================================
  const mciPeakOk = toJS(await showLabeled(
    'Symbolic I_mc peak identity I_mc(R_va p, R_vb p; vb - va) == ||p||^2 / (sum p)^2',
    `With[{symP = Array[Subscript[p, #] &, 27, 0]},
      And @@ Flatten @ Table[
        TrueQ[Simplify[mutualCI[RotateRight[symP, va], RotateRight[symP, vb], Mod[vb - va, 27]] == (symP . symP)/Total[symP]^2]],
        {va, {0, 3, 11}}, {vb, {0, 5, 24}}]]`
  ))
  if (!mciPeakOk) throw new Error('Symbolic MCI identity failed')

  await wl`
    cols = cosets[cipherVec, 17];
    colFreqs = freqVector /@ cols;
    allPairs = Flatten[Table[{c, a}, {c, 0, 15}, {a, c + 1, 16}], 1];
    extracted = Table[
      Module[{c = pair[[1]], a = pair[[2]], prof, hits},
        prof = Table[N[mutualCI[colFreqs[[c + 1]], colFreqs[[a + 1]], g]], {g, 0, 26}];
        hits = Select[Table[{g, prof[[g + 1]]}, {g, 0, 26}], #[[2]] > 0.06 &];
        {c, a, hits}
      ], {pair, allPairs}];
    Null
  `

  await showLabeled('Equal-key-letter hit I_mc(col 0, col 1; g = 0) & unique hits count',
    `{N[mutualCI[colFreqs[[1]], colFreqs[[2]], 0], 6], Count[extracted, {_, _, {_}}], Length[allPairs]}`)

  // =========================================================================
  // 5. Symbolic Collapse of All 136 Congruences via Solve[..., Modulus -> 27]
  // =========================================================================
  const solMod27 = await showLabeled(
    'Symbolic Solve of all 136 congruences modulo 27 (parameterized by k[0])',
    `With[{kVars = Table[k[i], {i, 0, 16}],
           symEqs = Table[k[item[[2]]] - k[item[[1]]] == item[[3, 1, 1]], {item, extracted}]},
      Solve[symEqs, Rest[kVars], Modulus -> 27]]`
  )

  const deltas = toJS(await showLabeled(
    'Relative shift vector delta = k - k[0] (mod 27)',
    wlText`Prepend[Table[Mod[(k[i] /. First[${solMod27}]) /. k[0] -> 0, 27], {i, 1, 16}], 0]`
  ))

  // =========================================================================
  // 6. Resolving Free Parameter k[0] Against Textbook English Model
  // =========================================================================
  const scores = toJS(await showLabeled(
    'Top 5 candidate keys ranked by I_mc(decryption, p_EN)',
    wlText`Take[ReverseSortBy[Table[
      Module[{candKey = Mod[s + ${deltas}, 27], df},
        df = freqVector[vigenereDecrypt[cipherVec, candKey]];
        {s, toChar[s], decode[candKey], N[(df / Total[df]) . pEN, 6]}
      ], {s, 0, 26}], Last], 5]`
  ))

  const recoveredKey = scores[0][2]
  if (recoveredKey !== secretKeyStr) throw new Error(`Key mismatch: ${recoveredKey}`)
  const exactPlainOk = toJS(await showLabeled(
    'Exact recovery of secret key and all 9408 plaintext characters',
    wlText`{${recoveredKey} === ${secretKeyStr}, decode[vigenereDecrypt[cipherVec, encode[${recoveredKey}]]] === plainText}`
  ))
  if (!exactPlainOk[0] || !exactPlainOk[1]) throw new Error('Final recovery verification failed')

  // =========================================================================
  // 7. Export all 4 dark-mode-aware SVG figures through wolfram-ws-bridge
  // =========================================================================
  console.log('\n=== Exporting dark-mode-aware SVGs via wolfram-ws-bridge ===')
  await wl`
    ink = RGBColor["#111111"];
    muted = RGBColor["#555555"];
    faint = RGBColor["#888888"];
    gridC = RGBColor["#e3e3e3"];
    tufteBlue = RGBColor["#295c8f"];
    tufteRed  = RGBColor["#ad2e29"];
    baseFont = {FontFamily -> "Times", FontSize -> 11, ink};
    symLabels = Replace[alphabet, " " -> "sp", {1}];
    pPlain = N[plainFreqs / msgLen];
    pCipher = N[cipherFreqs / msgLen];
    icPlain = coincidenceIndex[plainFreqs];
    icCipher = coincidenceIndex[cipherFreqs];
    Null
  `

  const figures = [
    {
      file: 'freq-comparison.svg',
      wlExpr: `GraphicsRow[{
        BarChart[pPlain,
          ChartStyle -> Directive[tufteBlue, EdgeForm[None]],
          PlotRange -> {{0.3, 27.7}, {0, 0.19}},
          Frame -> {{True, False}, {True, False}},
          FrameStyle -> Directive[muted, AbsoluteThickness[0.7]],
          FrameTicks -> {{Automatic, None}, {Transpose[{Range[27], Style[#, 9, ink] & /@ symLabels}], None}},
          FrameLabel -> {Style["Alphabet symbol", ink], Style["Relative frequency", ink]},
          PlotLabel -> Style[Row[{"Plaintext  (", Style["I", Italic], Subscript["", "c"], " = ", NumberForm[N[icPlain], {5, 4}], ")"}], 12, ink],
          GridLines -> {None, {{1/27, Directive[tufteRed, Dashed, Thickness[0.003]]}}},
          Background -> None, BaseStyle -> baseFont, ImageSize -> 445, AspectRatio -> 0.54,
          ImagePadding -> {{48, 8}, {38, 24}}],
        BarChart[pCipher,
          ChartStyle -> Directive[faint, EdgeForm[None]],
          PlotRange -> {{0.3, 27.7}, {0, 0.19}},
          Frame -> {{True, False}, {True, False}},
          FrameStyle -> Directive[muted, AbsoluteThickness[0.7]],
          FrameTicks -> {{Automatic, None}, {Transpose[{Range[27], Style[#, 9, ink] & /@ symLabels}], None}},
          FrameLabel -> {Style["Alphabet symbol", ink], None},
          PlotLabel -> Style[Row[{"Ciphertext  (", Style["I", Italic], Subscript["", "c"], " = ", NumberForm[N[icCipher], {5, 4}], ")"}], 12, ink],
          GridLines -> {None, {{1/27, Directive[tufteRed, Dashed, Thickness[0.003]]}}},
          Epilog -> {Text[Style["uniform 1/27 = 0.0370", 10, tufteRed], {19, 0.072}]},
          Background -> None, BaseStyle -> baseFont, ImageSize -> 445, AspectRatio -> 0.54,
          ImagePadding -> {{36, 10}, {38, 24}}]
      }, Spacings -> 8, ImageSize -> 910, Background -> None]`,
    },
    {
      file: 'ic-keylength.svg',
      wlExpr: `With[{
        colDots = Flatten[KeyValueMap[Function[{d, vals}, {d, #} & /@ vals], icByD], 1],
        meanPts = KeyValueMap[{#1, Mean[#2]} &, icByD]},
        Show[
          ListPlot[colDots,
            PlotStyle -> Directive[faint, PointSize[0.008]],
            PlotRange -> {{0.5, 30.5}, {0.025, 0.095}},
            Frame -> {{True, False}, {True, False}},
            FrameStyle -> Directive[muted, AbsoluteThickness[0.7]],
            FrameTicks -> {{Automatic, None}, {Range[1, 30, 2], None}},
            FrameLabel -> {Style["Candidate key length d", ink], Style["Column coincidence index", ink]},
            GridLines -> {None, {
              {1/27, Directive[muted, Dashed, Thickness[0.002]]},
              {N[icPlain], Directive[tufteBlue, Dotted, Thickness[0.0025]]}}},
            Background -> None, BaseStyle -> baseFont, ImageSize -> 860, AspectRatio -> 0.36],
          ListLinePlot[meanPts, PlotRange -> All, PlotStyle -> Directive[tufteBlue, Thickness[0.003]]],
          ListPlot[{{17, Mean[icByD[17]]}}, PlotStyle -> Directive[tufteRed, PointSize[0.015]]],
          Graphics[{
            Text[Style[Row[{"d = 17  (mean ", NumberForm[Mean[icByD[17]], {5, 4}], ", all 17 columns > 0.070)"}], 11, tufteRed, Bold], {17, 0.0915}],
            Text[Style[Row[{"English plaintext  ", NumberForm[N[icPlain], {5, 4}]}], 10, tufteBlue], {6.0, 0.0805}],
            Text[Style["uniform  1/27 = 0.0370", 10, muted], {25.0, 0.0325}]}]]]`,
    },
    {
      file: 'mci-matrix.svg',
      wlExpr: `With[{mciGrid = Table[N[mutualCI[colFreqs[[1]], colFreqs[[a + 1]], g]], {a, 1, 16}, {g, 0, 26}]},
        ArrayPlot[mciGrid,
          ColorFunction -> (Blend[{White, RGBColor[0.82, 0.89, 0.96], tufteBlue, tufteRed}, Rescale[#, {0.028, 0.084}]] &),
          ColorFunctionScaling -> False,
          Frame -> True,
          FrameStyle -> Directive[muted, AbsoluteThickness[0.7]],
          FrameTicks -> {
            {Table[{a, Style["col " <> ToString[a], ink]}, {a, 1, 16}], None},
            {Table[{g + 1, Style[ToString[g], ink]}, {g, 0, 26, 2}], None}},
          FrameLabel -> {
            Style["Column index a (paired with column 0)", ink],
            Style[Row[{"Candidate shift ", Style["g", Italic], " \\[Congruent] ", Subscript[Style["k", Italic], Style["a", Italic]], " - ", Subscript[Style["k", Italic], "0"], " (mod 27)"}], ink]},
          PlotLegends -> Placed[
            BarLegend[{Blend[{White, RGBColor[0.82, 0.89, 0.96], tufteBlue, tufteRed}, Rescale[#, {0.028, 0.084}]] &, {0.028, 0.084}},
              LegendLabel -> Style[Subscript[Style["I", Italic], "mc"], 11, ink],
              LabelStyle -> Directive[ink, FontFamily -> "Times", FontSize -> 10]], Right],
          Mesh -> All, MeshStyle -> Directive[gridC, Thickness[0.001]],
          Background -> None, BaseStyle -> baseFont, ImageSize -> 860, AspectRatio -> 0.56]]`,
    },
    {
      file: 'shift-score.svg',
      wlExpr: wlText`With[{
        scoreVals = Table[Module[{df = freqVector[vigenereDecrypt[cipherVec, Mod[s + ${deltas}, 27]]]}, N[(df / Total[df]) . pEN]], {s, 0, 26}]},
        BarChart[scoreVals,
          ChartStyle -> Table[If[s == 0, Directive[tufteRed, EdgeForm[None]], Directive[faint, EdgeForm[None]]], {s, 0, 26}],
          PlotRange -> {{0.3, 27.7}, {0, 0.088}},
          Frame -> {{True, False}, {True, False}},
          FrameStyle -> Directive[muted, AbsoluteThickness[0.7]],
          FrameTicks -> {{Automatic, None}, {Transpose[{Range[27], Style[#, ink] & /@ symLabels}], None}},
          FrameLabel -> {Style[Row[{"Free parameter ", Subscript[Style["k", Italic], "0"], " (symbol)"}], ink], Style["Mutual coincidence with English model", ink]},
          GridLines -> {None, {{1/27, Directive[muted, Dashed, Thickness[0.0025]]}}},
          Epilog -> {
            Text[Style[Row[{Subscript[Style["k", Italic], "0"], " = 0 ('a')  \[RightArrow]  key = aayfcgecxycmojzvy  (score ", NumberForm[First[scoreVals], {5, 4}], ")"}], 11, tufteRed, Bold], {12.5, 0.081}],
            Text[Style["uniform baseline 1/27 = 0.0370", 10, muted], {21.5, 0.056}]},
          Background -> None, BaseStyle -> baseFont, ImageSize -> 840, AspectRatio -> 0.36,
          ImagePadding -> {{52, 12}, {38, 12}}]]`,
    },
  ]

  for (const { file, wlExpr } of figures) {
    const rawSvg = toJS(await wl(`ExportString[${wlExpr}, "SVG"]`))
    if (typeof rawSvg !== 'string' || !rawSvg.includes('<svg')) {
      throw new Error(`SVG export failed for ${file}`)
    }
    const cleanSvg = postprocessSvg(rawSvg)
    await writeFile(path.join(__dirname, file), cleanSvg, 'utf8')
    console.log(`  wrote ${file} (${cleanSvg.length} bytes, dark-mode CSS injected)`)
  }

  console.log('\nALL JS-BUNDLE SYMBOLIC REPRODUCTIONS SUCCEEDED.')
} finally {
  socket.close()
}
