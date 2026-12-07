+++
date = '2016-04-28T00:00:00+02:00'
lastmod = '2026-12-07T09:50:00+01:00'
title = 'Vigenère Cipher Cryptanalysis in Wolfram Language'
subtitle = 'A symbolic rework via coincidence indices, cyclic correlation, and linear congruences over $\mathbb{Z}_{27}$'
description = 'A symbolic rework in Wolfram Language (driven through the wolfram-ws-bridge JavaScript bundle and wlengine container) of our 2016 Vigenère cryptanalysis notebook: exact shift-invariance proofs, Friedman key-length estimation, coset spreading, mutual coincidence index as cyclic cross-correlation, fixing the missing zero-shift edge case, solving all 136 congruences modulo 27 with Solve, and recovering the 17-character key without peeking at the plaintext.'
categories = ['symbolic', 'cryptography', 'wolfram']
tags = ['vigenere', 'cryptanalysis', 'wolfram-language', 'wolfram-ws-bridge', 'coincidence-index', 'modular-arithmetic']
toc = true
font = 'etbook'
mathFont = 'euler'
+++

<!--more-->

Ten years ago I wrote a Python/SymPy Jupyter notebook{{< sidenote >}}Original notebook: [`vigenere-cryptoanalysis.ipynb`](https://github.com/massimo-nocentini/crypto-and-codes/blob/master/vigenere-cryptoanalysis.ipynb) in `massimo-nocentini/crypto-and-codes` (April 2016), closely following a cryptography lecture by Prof. Orazio Puglisi at the University of Florence and Christophe Ritzenthaler’s lecture notes on the mutual coincidence index.{{< /sidenote >}} breaking a polyalphabetic Vigenère cipher from scratch. Revisiting that notebook today through our `wolfram-ws-bridge` JavaScript bundle{{< sidenote >}}Every `await show\`...\`` expression, LaTeX output, and dark-mode-aware SVG figure in this post is reproduced end-to-end by [`vigenere.mjs`](vigenere.mjs) using the `wolfram-ws-bridge` JS bundle (`wxf.js`, `wxf.wasm`, `wolfram-socket.js`, `js-helpers.js`) talking over binary WXF/WebSocket to the `wlengine` (Wolfram Engine 15.0) container. A standalone Wolfram script [`vigenere.wl`](vigenere.wl) and the plaintext [`rest_plain_text.txt`](rest_plain_text.txt) are also bundled here.{{< /sidenote >}} turns an imperative sequence of loops into a compact algebraic narrative: shift invariance is verified symbolically, Friedman’s key-length formula is inverted in closed form, all $\binom{17}{2} = 136$ column-pair relations are solved simultaneously modulo $27$ in one call to `Solve`, and two subtle bugs in the 2016 notebook surface and disappear along the way.

## 1. The Group $(\mathbb{Z}_{27}, +)$ and Vigenère as a Periodic Shift {#sec:group-cipher}

Let $\mathcal{A} = \{\text{\texttt{a}}, \ldots, \text{\texttt{z}}, \text{\texttt{sp}}\}$ be the $27$-symbol alphabet of lowercase English letters plus the space character, identified bijectively with the cyclic group $\mathbb{Z}_{27} = \mathbb{Z}/27\mathbb{Z}$ via $\text{\texttt{a}} \mapsto 0, \ldots, \text{\texttt{z}} \mapsto 25, \text{\texttt{sp}} \mapsto 26$.

Given a plaintext vector $\mathbf{x} = (x_0, \ldots, x_{N-1}) \in \mathbb{Z}_{27}^N$ and a secret key $\mathbf{k} = (k_0, \ldots, k_{m-1}) \in \mathbb{Z}_{27}^m$ with $m \ll N$, Vigenère encryption adds the key periodically modulo $27$:
$$y_j \equiv x_j + k_{j \bmod m} \pmod{27}, \qquad x_j \equiv y_j - k_{j \bmod m} \pmod{27}.$$

In `wolfram-ws-bridge` JavaScript mode, we load the definitions once into the kernel via `wl\`...\``, using `PadRight[{}, Length[msg], key]` to repeat `key` cyclically to the message length:

```js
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
`
```

As in the 2016 notebook, we strip punctuation and digits from W. P. Ker’s opening chapter of *Medieval English Literature*{{< sidenote >}}Bundled verbatim from the original repository as [`rest_plain_text.txt`](rest_plain_text.txt) (originally taken from Bartleby’s edition of W. P. Ker, *Medieval English Literature*, ch. I). After lowercasing and stripping punctuation and digits—preserving the trailing newline as a space exactly as Python’s `f.read()` does—the plaintext has length $N = 9408$ with $1620$ spaces.{{< /sidenote >}} and encrypt with the exact same $17$-character key `aayfcgecxycmojzvy` (which we then hide from the attack until the final verification):

```js
const plainText = rawText
  .toLowerCase()
  .replace(/[,.;:\-()'"]/g, '')
  .replace(/\n/g, ' ')
  .replace(/\d+/g, '')

const secretKeyStr = 'aayfcgecxycmojzvy'
await wl`plainText = ${plainText}; encodedPlain = encode[plainText]; msgLen = Length[encodedPlain];`
await wl`secretKey = encode[${secretKeyStr}]; cipherVec = vigenereEncrypt[encodedPlain, secretKey];`

await show(W.List(W.n, W.msgLen))
await show(W.secretKey)
await show`decode[vigenereDecrypt[cipherVec, secretKey]] === plainText`
```

$$\{n, N\} = \{27,\, 9408\}, \qquad \mathbf{k} = \{0, 0, 24, 5, 2, 6, 4, 2, 23, 24, 2, 12, 14, 9, 25, 21, 24\}, \qquad \text{True}.$$

The plaintext and resulting ciphertext open as:

> `the attraction of medieval literature comes perhaps more strongly from some other countries than from england in france and provence in germany and iceland there were literary adventurers more daring...`
>
> `thbeczxtx vubwyic mbikkzchxnugnpvqurbeeuqgoxrqeqzjp mlwgfwvnlpszgy oomxxqsibkqjqeiairntongydvdyplt mgxendqcthbekbrejlxb akibvvqrbposighxgeorctbbxkflwlcfyndxyjkvgwtgcsijcqeryw fefrbpeh clp mlwgfhcnfpsn...`

## 2. Coincidence Index, Symbolic Shift-Invariance, and Friedman’s Estimator {#sec:coincidence-index}

For any sequence $\alpha$ of length $L$ over $\mathbb{Z}_n$ with symbol counts $\mathbf{f}^{(\alpha)} = (f_0, \ldots, f_{n-1})$ summing to $L$, the **index of coincidence** $I_c(\alpha)$ is the probability that two distinct positions drawn uniformly at random without replacement carry the same symbol:
$$I_c(\alpha) = \frac{1}{L(L-1)} \sum_{i=0}^{n-1} f_i (f_i - 1).$$

Because a monoalphabetic Caesar shift $\beta_j \equiv \alpha_j + v \pmod{n}$ simply cyclically permutes the frequency vector ($\mathbf{f}^{(\beta)} = \operatorname{RotateRight}(\mathbf{f}^{(\alpha)}, v)$), $I_c$ is strictly **shift-invariant**. We verify this symbolically over an arbitrary symbolic frequency vector $(f_0, \ldots, f_{26})$ for every $v \in \mathbb{Z}_{27}$:

```js
await show`With[{symF = Array[Subscript[f, #] &, 27, 0]},
  And @@ Table[
    TrueQ[Simplify[coincidenceIndex[RotateRight[symF, v]] == coincidenceIndex[symF]]],
    {v, 0, 26}
  ]]`
```

$$\text{True}$$

Whereas a single shift leaves $I_c$ untouched, a polyalphabetic Vigenère key blends $m$ differently shifted copies of the language distribution, flattening the global histogram toward the uniform floor $1/27 \approx 0.03704$ ({{< xref "fig:freq-comparison" "full" >}}). Evaluating both indices as exact rationals and decimals through the bridge matches the 2016 Python notebook to every decimal digit:

```js
await wl`plainFreqs = freqVector[encodedPlain]; cipherFreqs = freqVector[cipherVec];`
await show`{coincidenceIndex[plainFreqs], coincidenceIndex[cipherFreqs], 1/27}`
await show`N[{coincidenceIndex[plainFreqs], coincidenceIndex[cipherFreqs], 1/27}, 6]`
```

$$\left\{\frac{488029}{6321504},\; \frac{55003}{1382829},\; \frac{1}{27}\right\} \approx \{0.0772014,\; 0.0397757,\; 0.0370370\}.$$

{{< fig src="freq-comparison.svg" type="fullwidth" label="fig:freq-comparison" alt="Two side-by-side bar charts of relative symbol frequencies over the 27-symbol alphabet a through z plus space. Left: English plaintext with pronounced peaks at space (0.172), e (0.106), and t (0.085), giving coincidence index 0.0772. Right: Vigenere ciphertext encrypted with a 17-character key, flattened near the dashed uniform reference line 1/27 = 0.0370 with coincidence index 0.0398." >}}Plaintext vs. ciphertext symbol distributions over $\mathbb{Z}_{27}$, exported as a dark-mode-aware SVG through `wolfram-ws-bridge`. The $17$-character polyalphabetic key washes out the characteristic English spikes (`sp`, `e`, `t`, `o`, `n`, `i`, `a`), pulling $I_c$ from $0.0772$ down to $0.0398$, just above the uniform floor $1/27 = 0.0370$.{{< /fig >}}

### Inverting Friedman’s equation symbolically

Before scanning candidate periods, William Friedman’s classic observation gives an immediate algebraic estimate of $m$ from the global ciphertext coincidence index alone. In a ciphertext of length $N$ with key length $m$, approximately $N/m$ positions share each residue class modulo $m$; pairs drawn from the *same* residue class coincide with probability $I_c^{(\text{lang})}$, while pairs from *different* residue classes (assuming distinct key shifts) coincide with probability $I_c^{(\text{rand})} = 1/n$:
$$I_c^{(\text{obs})} = \frac{N - m}{m(N - 1)}\, I_c^{(\text{lang})} + \frac{N(m - 1)}{m(N - 1)}\, I_c^{(\text{rand})}.$$

Solving symbolically for `keyM` through `wolfram-ws-bridge` and instantiating against both a standalone textbook English-plus-space distribution `pEN` ($\sum_i p_i^2 = 0.07754$) and the exact plaintext $I_c$:

```js
const friedmanSol = await show`Simplify[Solve[
  icObs == ((msgN - keyM)/(keyM (msgN - 1))) icLang
         + ((msgN (keyM - 1))/(keyM (msgN - 1))) icRand, keyM]]`

await show`With[{fSol = ${friedmanSol}},
  N[{keyM /. First[fSol] /. {msgN -> msgLen, icLang -> Total[pEN^2], icRand -> 1/27, icObs -> coincidenceIndex[cipherFreqs]},
     keyM /. First[fSol] /. {msgN -> msgLen, icLang -> coincidenceIndex[plainFreqs], icRand -> 1/27, icObs -> coincidenceIndex[cipherFreqs]}}, 6]]`
```

$$\left\{\left\{\text{keyM} \to \frac{(\text{icLang} - \text{icRand})\,\text{msgN}}{\text{icLang} + \text{icObs}\,(\text{msgN} - 1) - \text{icRand}\,\text{msgN}}\right\}\right\} \quad\Longrightarrow\quad \{14.7666,\; 14.6444\}.$$

Why does Friedman slightly underestimate the true length $m = 17$?{{< sidenote >}}A subtle point rarely stressed in textbooks: Friedman’s model assumes all $m$ key letters are distinct. Our random key `aayfcgecxycmojzvy` repeats `a` twice, `c` three times, and `y` three times, creating $7$ equal-key column pairs out of $\binom{17}{2} = 136$. Pairs of ciphertext positions drawn from two *different* columns that share the *same* key letter still coincide at the English rate $0.0772$ rather than $1/27$, nudging $I_c(\mathbf{y})$ slightly upward and therefore pulling $\hat{m}$ downward from $17$ to $14.77$.{{< /sidenote >}} Because the random key happens to contain repeated letters, elevating the ciphertext’s $I_c$ slightly above the distinct-key expectation.

## 3. Finding the Key Length by Coset Spreading {#sec:key-length}

Friedman tells us to look in the neighborhood of $15$. To pinpoint the exact period $m$, we exploit the shift-invariance theorem proved in {{< xref "sec:coincidence-index" "full" >}}: if we arrange the ciphertext into $d$ columns (cosets modulo $d$),
$$C_r^{(d)} = (y_r, y_{r+d}, y_{r+2d}, \ldots), \qquad r = 0, \ldots, d-1,$$
then whenever $d$ is a multiple of the true key length $m$, every column $C_r^{(d)}$ is encrypted by a single constant shift $k_{r \bmod m}$, so its coincidence index snaps back up to the English value $\approx 0.077$. For every $d$ that is not a multiple of $m$, each column remains a polyalphabetic mixture hovering near $0.040$.

```js
await wl`icByD = Association @ Table[d -> cosetICs[cipherVec, d], {d, 1, 30}];`
const keyLength = toJS(await show`First[First[MaximalBy[
  KeyValueMap[{#1, Mean[#2]} &, KeyDrop[icByD, 1]], Last]]]`)
await show`N[{Mean[icByD[17]], Min[icByD[17]], Max[icByD[17]]}, 6]`
```

$$m = 17, \qquad \{\operatorname{Mean},\, \operatorname{Min},\, \operatorname{Max}\} = \{0.0771004,\; 0.0708913,\; 0.0883848\}.$$

Scanning $d = 1, \ldots, 30$ ({{< xref "fig:ic-keylength" "full" >}}) produces an unmistakable, surgical spike at **$d = 17$**: every single one of the $17$ columns exceeds $0.0708$, while not a single column at any other $d \in \{1, \ldots, 30\} \setminus \{17\}$ exceeds $0.0442$.

{{< fig src="ic-keylength.svg" type="fullwidth" label="fig:ic-keylength" alt="Scatter and line plot of column coincidence index versus candidate key length d from 1 to 30. Grey dots show individual column values and the blue line shows their mean. For every d except 17, all columns cluster tightly around 0.040 near the uniform dashed line 1/27 = 0.0370. At d = 17, the curve spikes sharply to a red dot at mean 0.0771, with all 17 individual column dots sitting between 0.0709 and 0.0884 right around the English plaintext dotted line 0.0772." >}}Column coincidence index across candidate key lengths $d = 1, \ldots, 30$. Grey points show individual cosets $C_r^{(d)}$ and the blue curve tracks their mean. At $d = 17$, every coset jumps cleanly onto the English plaintext line ($0.0772$).{{< /fig >}}

## 4. Mutual Coincidence Index as Cyclic Cross-Correlation {#sec:mci}

Now that $m = 17$ is fixed, each column $\eta = C_c^{(17)}$ is an English plaintext sample shifted by $k_c$, and each column $\gamma = C_a^{(17)}$ is an English plaintext sample shifted by $k_a$. To relate $k_a$ and $k_c$, define the **mutual coincidence index** at relative offset $g \in \mathbb{Z}_{27}$:
$$I_{mc}(\eta, \gamma; g) = \frac{1}{|\eta|\,|\gamma|} \sum_{i=0}^{n-1} f_i^{(\eta)} \, f_{(i+g)\bmod n}^{(\gamma)} = \frac{\mathbf{f}^{(\eta)} \cdot \operatorname{RotateLeft}\bigl(\mathbf{f}^{(\gamma)}, g\bigr)}{|\eta|\,|\gamma|}.$$

Recognizing $I_{mc}$ as the normalized **cyclic cross-correlation** of the two frequency histograms makes its extremal property transparent. Suppose $\mathbf{f}^{(\eta)}/|\eta| \approx \operatorname{RotateRight}(\mathbf{p}, v_\alpha)$ and $\mathbf{f}^{(\gamma)}/|\gamma| \approx \operatorname{RotateRight}(\mathbf{p}, v_\beta)$ for the same underlying language distribution $\mathbf{p}$. By the Cauchy–Schwarz inequality,
$$\mathbf{p} \cdot \operatorname{RotateRight}(\mathbf{p}, v_\beta - v_\alpha - g) \le \|\mathbf{p}\|_2^2 = I_c(\mathbf{p}),$$
with equality precisely when the net shift vanishes, i.e., when
$$g \equiv v_\beta - v_\alpha \pmod{n}.$$

We verify this peak identity symbolically over a generic symbolic distribution $\mathbf{p} = (p_0, \ldots, p_{26})$:

```js
await show`With[{symP = Array[Subscript[p, #] &, 27, 0]},
  And @@ Flatten @ Table[
    TrueQ[Simplify[
      mutualCI[RotateRight[symP, va], RotateRight[symP, vb], Mod[vb - va, 27]] ==
        (symP . symP) / Total[symP]^2
    ]],
    {va, {0, 3, 11}}, {vb, {0, 5, 24}}
  ]]`
```

$$\text{True}$$

### Fixing a subtle omission from the 2016 notebook

In the 2016 Python notebook, `build_offsets_eqs` iterated over `for g in range(1, n):`, omitting $g = 0$.{{< sidenote >}}Because `secret_key` begins with two identical letters (`aayf...`), we have $k_1 - k_0 \equiv 0 \pmod{27}$, and likewise $k_9 \equiv k_2 \equiv k_{16}$ and $k_4 \equiv k_7 \equiv k_{10}$. Omitting $g = 0$ left `eqs_dict[0][1] = []`, which caused `explode_key_space` to discard 8 of the 17 base columns! Including $g = 0$ (`Range[0, n - 1]`) restores all 7 equal-key pairs immediately: e.g., $I_{mc}(C_0, C_1; 0) = 0.07966$.{{< /sidenote >}} Scanning the full group $g \in \{0, 1, \ldots, 26\}$ across all $\binom{17}{2} = 136$ column pairs $(c, a)$ with threshold $I_{mc} > 0.06$ yields a **unique** peak for **136 out of 136 pairs**—not a single missing pair and not a single false positive:

```js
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
`
await show`{N[mutualCI[colFreqs[[1]], colFreqs[[2]], 0], 6], Count[extracted, {_, _, {_}}], Length[allPairs]}`
```

$$\bigl\{I_{mc}(C_0, C_1; 0),\; \text{unique hits},\; \text{total pairs}\bigr\} = \{0.0796602,\; 136,\; 136\}.$$

{{< fig src="mci-matrix.svg" type="fullwidth" label="fig:mci-matrix" alt="A 16-by-27 heatmap of the mutual coincidence index between column 0 and columns 1 through 16 across all candidate shifts g from 0 to 26. Every row contains a single bright crimson cell exceeding 0.074 against a pale background near 0.037, reading off the exact relative shift k_a - k_0 mod 27, including col 1 at g = 0." >}}Mutual coincidence profile $I_{mc}(C_0^{(17)}, C_a^{(17)}; g)$ for $a = 1, \ldots, 16$ and $g = 0, \ldots, 26$. Each row lights up at a single shift $\delta_a \equiv k_a - k_0 \pmod{27}$, including column $1$ right at $g = 0$ ($I_{mc} = 0.07966$), the exact entry missed by the 2016 notebook’s `range(1, n)` loop.{{< /fig >}}

## 5. Symbolic Collapse of the Key Space Modulo 27 {#sec:solve-mod27}

Every column pair $(c, a)$ with $0 \le c < a < 17$ contributes one linear congruence over $\mathbb{Z}_{27}$:
$$k_a - k_c \equiv g_{c,a} \pmod{27}.$$
Rather than manually chaining substitutions across a chosen reference column and enumerating Cartesian products, we hand **all 136 overdetermined congruences simultaneously** to Wolfram’s modular symbolic solver:

```js
const solMod27 = await show`With[{
    kVars  = Table[k[i], {i, 0, 16}],
    symEqs = Table[k[item[[2]]] - k[item[[1]]] == item[[3, 1, 1]], {item, extracted}]
  },
  Solve[symEqs, Rest[kVars], Modulus -> 27]]`

const deltas = toJS(await show`Prepend[
  Table[Mod[(k[i] /. First[${solMod27}]) /. k[0] -> 0, 27], {i, 1, 16}], 0]`)
```

Two remarkable things happen in a single line:

1. **Global consistency check**: If even one of the $136$ empirical peaks were spurious, the overdetermined system (136 equations in 16 differences) would be inconsistent and `Solve` would return `{}`. Instead, all 136 congruences agree identically.
2. **Exact 1-parameter symbolic family**: Because adding a constant shift to every $k_j$ preserves all differences $k_a - k_c$, the incidence matrix has rank $m - 1 = 16$, and `Solve` returns the exact affine solution parameterized symbolically by $k(0)$:

$$\begin{aligned}
k(1) &\equiv k(0), & k(2) &\equiv 24 + k(0), & k(3) &\equiv 5 + k(0), & k(4) &\equiv 2 + k(0), \\
k(5) &\equiv 6 + k(0), & k(6) &\equiv 4 + k(0), & k(7) &\equiv 2 + k(0), & k(8) &\equiv 23 + k(0), \\
k(9) &\equiv 24 + k(0), & k(10) &\equiv 2 + k(0), & k(11) &\equiv 12 + k(0), & k(12) &\equiv 14 + k(0), \\
k(13) &\equiv 9 + k(0), & k(14) &\equiv 25 + k(0), & k(15) &\equiv 21 + k(0), & k(16) &\equiv 24 + k(0) \pmod{27}.
\end{aligned}$$

Algebraically, we have collapsed a key space of $27^{17} \approx 2.15 \times 10^{24}$ keys into **27 candidates**:
$$\mathbf{k}(k_0) \equiv k_0 + \{0, 0, 24, 5, 2, 6, 4, 2, 23, 24, 2, 12, 14, 9, 25, 21, 24\} \pmod{27}, \qquad k_0 \in \mathbb{Z}_{27}.$$

## 6. Resolving $k_0$ Without Peeking at the Plaintext {#sec:resolve-k0}

The final step of the 2016 notebook filtered candidate keys by comparing decrypted letter counts against `arbitrary_frequencies(len(cipher_text))`—which inadvertently loaded the same `rest_plain_text.txt` file! In a real ciphertext-only attack we never have the plaintext’s own counts.

Instead, we reuse the **exact same mutual coincidence inner product**, this time between each candidate decryption $\hat{\mathbf{x}}^{(s)} = D_{\mathbf{k}(s)}(\mathbf{y})$ and a standalone textbook English-plus-space probability vector $\mathbf{p}_{\text{EN}}$:{{< sidenote >}}Specifically, standard English letter frequencies scaled by $1 - p_{\text{sp}}$ with $p_{\text{sp}} = 0.1829$ (average English word length $\approx 4.5$ characters plus space), normalized so $\sum_{i=0}^{26} p_i^{(\text{EN})} = 1$ and $\sum_i (p_i^{(\text{EN})})^2 = 0.07754$.{{< /sidenote >}}
$$S(s) = \frac{\mathbf{f}^{(\hat{\mathbf{x}}^{(s)})}}{N} \cdot \mathbf{p}_{\text{EN}}, \qquad s \in \{0, 1, \ldots, 26\}.$$

```js
const scores = toJS(await show`Take[ReverseSortBy[Table[
  Module[{candKey = Mod[s + ${deltas}, 27], df},
    df = freqVector[vigenereDecrypt[cipherVec, candKey]];
    {s, toChar[s], decode[candKey], N[(df / Total[df]) . pEN, 6]}
  ], {s, 0, 26}], Last], 5]`)
```

$$\left(
\begin{array}{cccc}
 0 & \text{a} & \text{aayfcgecxycmojzvy} & 0.0771416 \\
 14 & \text{o} & \text{ooltqusqklq bxmil} & 0.0449027 \\
 5 & \text{f} & \text{ffckhljhbchrtod c} & 0.0440012 \\
 13 & \text{n} & \text{nnksptrpjkpzawlhk} & 0.0435195 \\
 15 & \text{p} & \text{ppmurvtrlmracynjm} & 0.0428833 \\
\end{array}
\right)$$

{{< fig src="shift-score.svg" type="fullwidth" label="fig:shift-score" alt="Bar chart of the mutual coincidence score between each of the 27 candidate decryptions and a standard textbook English-plus-space frequency model. The bar for k_0 = 0 ('a') towers in crimson at 0.0771, recovering key aayfcgecxycmojzvy, while all 26 other grey bars sit between 0.025 and 0.045 around the uniform baseline 1/27 = 0.0370." >}}Scoring the 27 remaining keys $\mathbf{k}(k_0)$ against a textbook English-plus-space model. Only $k_0 = 0$ (`a`) aligns with English ($0.0771$ vs. runner-up $0.0449$), uniquely recovering `aayfcgecxycmojzvy`.{{< /fig >}}

Checking against the hidden secret key and plaintext confirms a **100% character-for-character recovery** of all $9408$ characters:

```js
const recoveredKey = scores[0][2]
await show`{${recoveredKey} === ${secretKeyStr},
  decode[vigenereDecrypt[cipherVec, encode[${recoveredKey}]]] === plainText}`
```

$$\{\text{True},\; \text{True}\}$$

> `the attraction of medieval literature comes perhaps more strongly from some other countries than from england in france and provence in germany and iceland there were literary adventurers more daring and achievements more distinguished it w...`

## 7. Reproducing the Symbolic Run {#sec:reproduce}

The complete JavaScript driver ([`vigenere.mjs`](vigenere.mjs)), standalone Wolfram script ([`vigenere.wl`](vigenere.wl)), and plaintext ([`rest_plain_text.txt`](rest_plain_text.txt)) live in this post bundle. With `wolfram-ws-bridge` running against the `wlengine` container, a single Node invocation reproduces every `InputForm`/`TeXForm` result and all four dark-mode-aware SVG plots:

```bash
# 1. Start the wolfram-ws-bridge server (binds ~/.WolframEngine into wlengine)
WSBRIDGE_TOKEN=vigenere .venv/bin/python server/bridge.py --port 18210 --kernels 1

# 2. Run the bundled JS reproduction script
WSBRIDGE_URL="ws://127.0.0.1:18210/ws?token=vigenere" node vigenere.mjs
```
