+++
date = '2016-04-28T00:00:00+02:00'
lastmod = '2026-12-07T12:10:00+01:00'
title = 'Vigenère Cipher Cryptanalysis in Wolfram Language'
subtitle = 'A symbolic rework via coincidence indices, cyclic correlation, and linear congruences over $\mathbb{Z}_{27}$'
description = 'A symbolic rework in Wolfram Language (verified line-by-line through wolfram-ws-bridge and tools/wolfram-book/check.mjs) of our 2016 Vigenère cryptanalysis notebook: exact shift-invariance proofs, Friedman key-length estimation, coset spreading, mutual coincidence index as cyclic cross-correlation, fixing the missing zero-shift edge case, solving the modular congruence system over Z_27 with Solve, and recovering the 17-character key without peeking at the plaintext.'
categories = ['symbolic', 'cryptography', 'wolfram']
tags = ['vigenere', 'cryptanalysis', 'wolfram-language', 'wolfram-ws-bridge', 'coincidence-index', 'modular-arithmetic']
toc = true
font = 'etbook'
mathFont = 'euler'
+++

<!--more-->

Ten years ago I wrote a Python/SymPy Jupyter notebook{{< sidenote >}}Original notebook: [`vigenere-cryptoanalysis.ipynb`](https://github.com/massimo-nocentini/crypto-and-codes/blob/master/vigenere-cryptoanalysis.ipynb) in `massimo-nocentini/crypto-and-codes` (April 2016), closely following a cryptography lecture by Prof. Orazio Puglisi at the University of Florence and Christophe Ritzenthaler’s lecture notes on the mutual coincidence index.{{< /sidenote >}} breaking a polyalphabetic Vigenère cipher from scratch. Revisiting that notebook today through our `wolfram-ws-bridge` JavaScript bundle{{< sidenote >}}Every single one-line `await show\`...\`` expression below is verified directly against the `wlengine` (Wolfram Engine 15.0) kernel by `tools/wolfram-book/check.mjs`—the exact same symbolic-verification pattern used in our *Reinforcement Learning* and *Dynamic Programming* books—with each display showing both the symbolic expression being evaluated and the kernel’s `TeXForm` result. The full corpus driver [`vigenere.mjs`](vigenere.mjs), standalone script [`vigenere.wl`](vigenere.wl), and plaintext [`rest_plain_text.txt`](rest_plain_text.txt) are bundled alongside this post.{{< /sidenote >}} turns an imperative sequence of loops into a compact algebraic narrative: shift invariance is verified symbolically, Friedman’s key-length formula is inverted in closed form, the column-pair congruences are solved simultaneously modulo $27$ in one call to `Solve`, and two subtle bugs in the 2016 notebook surface and disappear along the way.

## 1. The Group $(\mathbb{Z}_{27}, +)$ and Vigenère as a Periodic Shift {#sec:group-cipher}

Let $\mathcal{A} = \{\text{\texttt{a}}, \ldots, \text{\texttt{z}}, \text{\texttt{sp}}\}$ be the $27$-symbol alphabet of lowercase English letters plus the space character, identified bijectively with the cyclic group $\mathbb{Z}_{27} = \mathbb{Z}/27\mathbb{Z}$ via $\text{\texttt{a}} \mapsto 0, \ldots, \text{\texttt{z}} \mapsto 25, \text{\texttt{sp}} \mapsto 26$.

{{< marginnote >}}The $27$-symbol alphabet $\mathcal{A}$ ordered to match $\mathbb{Z}_{27} = \{0, 1, \ldots, 26\}$.{{< /marginnote >}}

```js
const vigAlpha = await show`Append[CharacterRange["a", "z"], " "]`
```

$$
\begin{aligned}
\mathcal{A} = {} & \{\text{a},\text{b},\text{c},\text{d},\text{e},\text{f},\text{g},\text{h},\text{i},\text{j},\text{k},\text{l},\text{m},\text{n}, \\ &\qquad \text{o},\text{p},\text{q},\text{r},\text{s},\text{t},\text{u},\text{v},\text{w},\text{x},\text{y},\text{z},\text{ }\}
\end{aligned}
$$

Given a plaintext vector $\mathbf{x} = (x_0, \ldots, x_{N-1}) \in \mathbb{Z}_{27}^N$ and a secret key $\mathbf{k} = (k_0, \ldots, k_{m-1}) \in \mathbb{Z}_{27}^m$ with $m \ll N$, Vigenère encryption adds the key periodically modulo $27$, and decryption subtracts it:
$$y_j \equiv x_j + k_{j \bmod m} \pmod{27}, \qquad x_j \equiv y_j - k_{j \bmod m} \pmod{27}.$$

{{< marginnote >}}Pure Vigenère encryption operator $E_{\mathbf{k}}(\mathbf{x})$: `PadRight` repeats $\mathbf{k}$ cyclically to the length of $\mathbf{x}$ before reducing modulo $27$.{{< /marginnote >}}

```js
const vigEnc = await show`Function[{msg, key}, Mod[msg + PadRight[{}, Length[msg], key], 27]]`
```

$$
E = \{\text{msg},\text{key}\}\mapsto ((\text{msg}+\text{PadRight}[\{\},\text{Length}[\text{msg}],\text{key}]) \bmod 27)
$$

{{< marginnote >}}Pure Vigenère decryption operator $D_{\mathbf{k}}(\mathbf{y})$: modular subtraction by the same cyclic key.{{< /marginnote >}}

```js
const vigDec = await show`Function[{cip, key}, Mod[cip - PadRight[{}, Length[cip], key], 27]]`
```

$$
D = \{\text{cip},\text{key}\}\mapsto ((\text{cip}-\text{PadRight}[\{\},\text{Length}[\text{cip}],\text{key}]) \bmod 27)
$$

As in the 2016 notebook, we strip punctuation and digits from W. P. Ker’s opening chapter of *Medieval English Literature*{{< sidenote >}}Bundled verbatim from the original repository as [`rest_plain_text.txt`](rest_plain_text.txt) (originally taken from Bartleby’s edition of W. P. Ker, *Medieval English Literature*, ch. I). After lowercasing and stripping punctuation and digits—preserving the trailing newline as a space exactly as Python’s `f.read()` does—the plaintext has length $N = 9408$ with $1620$ spaces.{{< /sidenote >}} and encrypt with the exact same $17$-character key `aayfcgecxycmojzvy` (kept hidden from the cryptanalysis until the final check).

{{< marginnote >}}Encoding the $17$-character key `aayfcgecxycmojzvy` into $\mathbb{Z}_{27}^{17}$.{{< /marginnote >}}

```js
const vigKey = await show`Lookup[AssociationThread[${vigAlpha} -> Range[0, 26]], Characters["aayfcgecxycmojzvy"]]`
```

$$
\mathbf{k}(\text{\texttt{aayfcgecxycmojzvy}}) = \{0,0,24,5,2,6,4,2,23,24,2,12,14,9,25,21,24\}
$$

{{< marginnote >}}Encrypting the $51$-character ($3$-period) opening excerpt with $E_{\mathbf{k}}$ and checking exact round-trip recovery $D_{\mathbf{k}}(E_{\mathbf{k}}(\mathbf{x})) = \mathbf{x}$.{{< /marginnote >}}

```js
await show`With[{toI = AssociationThread[${vigAlpha} -> Range[0, 26]], toC = AssociationThread[Range[0, 26] -> ${vigAlpha}], ex = "the attraction of medieval literature comes perhaps"}, With[{c = ${vigEnc}[Lookup[toI, Characters[ex]], ${vigKey}]}, {StringJoin[Lookup[toC, c]], StringJoin[Lookup[toC, ${vigDec}[c, ${vigKey}]]] === ex}]]`
```

$$
\begin{aligned}
\bigl(E_{\mathbf{k}}(\mathbf{x}_{1..51}),\; D_{\mathbf{k}}(E_{\mathbf{k}}(\mathbf{x}_{1..51})) \stackrel{?}{=} \mathbf{x}_{1..51}\bigr) = {} & \{\text{thbeczxtx vubwyic mbikkzchxnugnpvqurbeeuqgoxrqeqzjp}, \\ &\qquad \text{True}\}
\end{aligned}
$$

## 2. Coincidence Index, Symbolic Shift-Invariance, and Friedman’s Estimator {#sec:coincidence-index}

For any sequence $\alpha$ of length $L$ over $\mathbb{Z}_n$ with symbol counts $\mathbf{f}^{(\alpha)} = (f_0, \ldots, f_{n-1})$ summing to $L$, the **index of coincidence** $I_c(\alpha)$ is the probability that two distinct positions drawn uniformly at random without replacement carry the same symbol:
$$I_c(\alpha) = \frac{1}{L(L-1)} \sum_{i=0}^{n-1} f_i (f_i - 1).$$

{{< marginnote >}}Pure coincidence-index functional $I_c(\mathbf{f})$ acting directly on a symbol-count vector $\mathbf{f}$.{{< /marginnote >}}

```js
const vigIC = await show`Function[f, Total[f (f - 1)]/(Total[f] (Total[f] - 1))]`
```

$$
I_c = f\mapsto \frac{\text{Total}[f (f-1)]}{\text{Total}[f] (\text{Total}[f]-1)}
$$

Because a monoalphabetic Caesar shift $\beta_j \equiv \alpha_j + v \pmod{n}$ simply cyclically permutes the frequency vector ($\mathbf{f}^{(\beta)} = \operatorname{RotateRight}(\mathbf{f}^{(\alpha)}, v)$), $I_c$ is strictly **shift-invariant**. We verify this symbolically over an arbitrary symbolic vector $(f_0, \ldots, f_{26})$ for every $v \in \mathbb{Z}_{27}$:

{{< marginnote >}}Symbolic shift-invariance theorem: $I_c(\operatorname{RotateRight}(\mathbf{f}, v)) = I_c(\mathbf{f})$ holds identically for all $27$ shifts $v \in \mathbb{Z}_{27}$.{{< /marginnote >}}

```js
await show`With[{symF = Array[Subscript[f, #] &, 27, 0]}, And @@ Table[TrueQ[Simplify[${vigIC}[RotateRight[symF, v]] == ${vigIC}[symF]]], {v, 0, 26}]]`
```

$$
\bigwedge_{v=0}^{26} \bigl(I_c(\operatorname{RotateRight}(\mathbf{f}, v)) = I_c(\mathbf{f})\bigr) = \text{True}
$$

Whereas a single shift leaves $I_c$ untouched, a polyalphabetic Vigenère key blends $m$ differently shifted copies of the language distribution, flattening the global histogram toward the uniform floor $1/27 \approx 0.03704$ ({{< xref "fig:freq-comparison" "full" >}}). Here are the exact symbol-count vectors $\mathbf{f}^{(\mathbf{x})}$ and $\mathbf{f}^{(\mathbf{y})}$ of the $N = 9408$ plaintext and ciphertext:

{{< marginnote >}}Exact symbol counts $\mathbf{f}^{(\mathbf{x})}$ across the $9408$-character plaintext (`a` through `z`, then space = $1620$).{{< /marginnote >}}

```js
const plainFreqs = await show`{571, 90, 207, 272, 1001, 208, 162, 422, 594, 2, 46, 312, 184, 624, 633, 131, 8, 529, 490, 800, 158, 71, 129, 13, 129, 2, 1620}`
```

$$
\begin{aligned}
\mathbf{f}^{(\mathbf{x})} = {} & \{571,90,207,272,1001,208,162,422,594,2,46,312,184,624, \\ &\qquad 633,131,8,529,490,800,158,71,129,13,129,2,1620\}
\end{aligned}
$$

{{< marginnote >}}Exact symbol counts $\mathbf{f}^{(\mathbf{y})}$ of the $9408$-character Vigenère ciphertext.{{< /marginnote >}}

```js
const cipherFreqs = await show`{288, 649, 327, 267, 527, 396, 355, 192, 368, 294, 360, 355, 240, 443, 334, 359, 448, 285, 257, 314, 309, 318, 266, 488, 352, 232, 385}`
```

$$
\begin{aligned}
\mathbf{f}^{(\mathbf{y})} = {} & \{288,649,327,267,527,396,355,192,368,294,360,355,240,443, \\ &\qquad 334,359,448,285,257,314,309,318,266,488,352,232,385\}
\end{aligned}
$$

{{< marginnote >}}Exact rational coincidence indices $\bigl(I_c(\mathbf{x}),\, I_c(\mathbf{y}),\, 1/27\bigr)$ and their $6$-digit decimals—matching the 2016 Python notebook to every digit.{{< /marginnote >}}

```js
await show`{{${vigIC}[${plainFreqs}], ${vigIC}[${cipherFreqs}], 1/27}, N[{${vigIC}[${plainFreqs}], ${vigIC}[${cipherFreqs}], 1/27}, 6]}`
```

$$
\begin{pmatrix} I_c(\mathbf{x}) & I_c(\mathbf{y}) & 1/27 \\ \approx & \approx & \approx \end{pmatrix} = \left(
\begin{array}{ccc}
 \frac{488029}{6321504} & \frac{55003}{1382829} & \frac{1}{27} \\
 0.0772014 & 0.0397757 & 0.0370370 \\
\end{array}
\right)
$$

{{< fig src="freq-comparison.svg" type="fullwidth" label="fig:freq-comparison" alt="Two side-by-side bar charts of relative symbol frequencies over the 27-symbol alphabet a through z plus space. Left: English plaintext with pronounced peaks at space (0.172), e (0.106), and t (0.085), giving coincidence index 0.0772. Right: Vigenere ciphertext encrypted with a 17-character key, flattened near the dashed uniform reference line 1/27 = 0.0370 with coincidence index 0.0398." >}}Plaintext vs. ciphertext symbol distributions over $\mathbb{Z}_{27}$, exported as a dark-mode-aware SVG through `wolfram-ws-bridge`. The $17$-character polyalphabetic key washes out the characteristic English spikes (`sp`, `e`, `t`, `o`, `n`, `i`, `a`), pulling $I_c$ from $0.0772$ down to $0.0398$, just above the uniform floor $1/27 = 0.0370$.{{< /fig >}}

### Inverting Friedman’s equation symbolically

Before scanning candidate periods, William Friedman’s classic observation gives an immediate algebraic estimate of $m$ from the global ciphertext coincidence index alone. In a ciphertext of length $N$ with key length $m$, approximately $N/m$ positions share each residue class modulo $m$; pairs drawn from the *same* residue class coincide with probability $I_c^{(\text{lang})}$, while pairs from *different* residue classes (assuming distinct key shifts) coincide with probability $I_c^{(\text{rand})} = 1/n$:
$$I_c^{(\text{obs})} = \frac{N - m}{m(N - 1)}\, I_c^{(\text{lang})} + \frac{N(m - 1)}{m(N - 1)}\, I_c^{(\text{rand})}.$$

{{< marginnote >}}Symbolic inversion of Friedman’s equation for the key length `keyM`.{{< /marginnote >}}

```js
const friedmanSol = await show`Simplify[Solve[icObs == ((msgN - keyM)/(keyM (msgN - 1))) icLang + ((msgN (keyM - 1))/(keyM (msgN - 1))) icRand, keyM]]`
```

$$
\operatorname{Solve}_m\bigl(I_c^{(\text{obs})}\bigr) = \left\{\left\{\text{keyM}\to \frac{(\text{icLang}-\text{icRand}) \text{msgN}}{\text{icLang}+\text{icObs} (-1+\text{msgN})-\text{icRand} \text{msgN}}\right\}\right\}
$$

{{< marginnote >}}Standalone textbook English-plus-space probability model $\mathbf{p}_{\text{EN}}$ ($p_{\text{sp}} = 0.1829$, normalized to sum to $1$, with $\sum_i p_i^2 = 0.07754$).{{< /marginnote >}}

```js
const pEN = await show`Normalize[{653, 126, 223, 328, 1027, 198, 162, 498, 567, 10, 56, 332, 203, 571, 616, 150, 8, 499, 532, 752, 228, 80, 170, 14, 143, 5, 1829}/10000, Total]`
```

$$
\begin{aligned}
\mathbf{p}_{\text{EN}} = {} & \left\{\frac{653}{9980},\frac{63}{4990},\frac{223}{9980},\frac{82}{2495},\frac{1027}{9980},\frac{99}{4990},\frac{81}{4990},\frac{249}{4990},\frac{567}{9980}, \right. \\ &\qquad \left. \frac{1}{998},\frac{14}{2495},\frac{83}{2495},\frac{203}{9980},\frac{571}{9980},\frac{154}{2495},\frac{15}{998},\frac{2}{2495},\frac{1}{20}, \right. \\ &\qquad \left. \frac{133}{2495},\frac{188}{2495},\frac{57}{2495},\frac{4}{499},\frac{17}{998},\frac{7}{4990},\frac{143}{9980},\frac{1}{1996},\frac{1829}{9980}\right\}
\end{aligned}
$$

{{< marginnote >}}Instantiating Friedman’s closed-form $\hat{m}$ using (left) the standalone textbook model $\mathbf{p}_{\text{EN}}$ and (right) the exact plaintext $I_c(\mathbf{x})$.{{< /marginnote >}}

```js
await show`N[{keyM /. First[${friedmanSol}] /. {msgN -> Total[${plainFreqs}], icLang -> Total[${pEN}^2], icRand -> 1/27, icObs -> ${vigIC}[${cipherFreqs}]}, keyM /. First[${friedmanSol}] /. {msgN -> Total[${plainFreqs}], icLang -> ${vigIC}[${plainFreqs}], icRand -> 1/27, icObs -> ${vigIC}[${cipherFreqs}]}}, 6]`
```

$$
\bigl(\hat{m}(\mathbf{p}_{\text{EN}}),\; \hat{m}(\mathbf{x})\bigr) = \{14.7666,14.6444\}
$$

Why does Friedman slightly underestimate the true length $m = 17$?{{< sidenote >}}A subtle point rarely stressed in textbooks: Friedman’s model assumes all $m$ key letters are distinct. Our random key `aayfcgecxycmojzvy` repeats `a` twice, `c` three times, and `y` three times, creating $7$ equal-key column pairs out of $\binom{17}{2} = 136$. Pairs of ciphertext positions drawn from two *different* columns that share the *same* key letter still coincide at the English rate $0.0772$ rather than $1/27$, nudging $I_c(\mathbf{y})$ slightly upward and therefore pulling $\hat{m}$ downward from $17$ to $14.77$.{{< /sidenote >}} Because the random key happens to contain repeated letters, elevating the ciphertext’s $I_c$ slightly above the distinct-key expectation.

## 3. Finding the Key Length by Coset Spreading {#sec:key-length}

Friedman tells us to look in the neighborhood of $15$. To pinpoint the exact period $m$, we exploit the shift-invariance theorem proved in {{< xref "sec:coincidence-index" "full" >}}: if we arrange the ciphertext into $d$ columns (cosets modulo $d$),
$$C_r^{(d)} = (y_r, y_{r+d}, y_{r+2d}, \ldots), \qquad r = 0, \ldots, d-1,$$
then whenever $d$ is a multiple of the true key length $m$, every column $C_r^{(d)}$ is encrypted by a single constant shift $k_{r \bmod m}$, so its coincidence index snaps back up to the English value $\approx 0.077$. For every $d$ that is not a multiple of $m$, each column remains a polyalphabetic mixture hovering near $0.040$.

{{< marginnote >}}Pure coset-spreading operator splitting a ciphertext vector into its $d$ columns $C_0^{(d)}, \ldots, C_{d-1}^{(d)}$.{{< /marginnote >}}

```js
const vigCosets = await show`Function[{seq, d}, Table[seq[[i ;; ;; d]], {i, d}]]`
```

$$
\operatorname{cosets} = \{\text{seq},d\}\mapsto \text{Table}[\text{seq}[[i\text{;;}\text{All}\text{;;}d]],\{i,d\}]
$$

{{< marginnote >}}Scanning `vigCosets` over all $d = 1, \ldots, 30$ on the full $9408$-character ciphertext (in `vigenere.mjs`) isolates $m = 17$, where every single column exceeds $0.0708$ (mean $0.07710$, min $0.07089$, max $0.08838$). Here are the exact counts of the first two columns $C_0^{(17)}$ and $C_1^{(17)}$ and their coincidence indices.{{< /marginnote >}}

```js
const col0Freqs = await show`{40, 5, 15, 16, 63, 19, 10, 17, 38, 0, 3, 18, 12, 36, 36, 7, 0, 22, 20, 48, 9, 4, 5, 1, 11, 0, 99}`
```

$$
\begin{aligned}
\mathbf{f}^{(C_0^{(17)})} = {} & \{40,5,15,16,63,19,10,17,38,0,3,18,12,36, \\ &\qquad 36,7,0,22,20,48,9,4,5,1,11,0,99\}
\end{aligned}
$$

{{< marginnote >}}Exact symbol counts $\mathbf{f}^{(C_1^{(17)})}$ of column $1$ ($554$ symbols).{{< /marginnote >}}

```js
const col1Freqs = await show`{35, 6, 11, 19, 57, 14, 7, 26, 31, 0, 3, 14, 15, 48, 30, 10, 0, 36, 33, 31, 6, 4, 5, 1, 5, 0, 107}`
```

$$
\begin{aligned}
\mathbf{f}^{(C_1^{(17)})} = {} & \{35,6,11,19,57,14,7,26,31,0,3,14,15,48, \\ &\qquad 30,10,0,36,33,31,6,4,5,1,5,0,107\}
\end{aligned}
$$

{{< marginnote >}}Checking that both individual cosets $C_0^{(17)}$ and $C_1^{(17)}$ snap straight back onto the English coincidence index ($\approx 0.079$–$0.081$).{{< /marginnote >}}

```js
await show`N[{${vigIC}[${col0Freqs}], ${vigIC}[${col1Freqs}]}, 6]`
```

$$
\bigl(I_c(C_0^{(17)}),\; I_c(C_1^{(17)})\bigr) = \{0.0785541,0.0814461\}
$$

{{< fig src="ic-keylength.svg" type="fullwidth" label="fig:ic-keylength" alt="Scatter and line plot of column coincidence index versus candidate key length d from 1 to 30. Grey dots show individual column values and the blue line shows their mean. For every d except 17, all columns cluster tightly around 0.040 near the uniform dashed line 1/27 = 0.0370. At d = 17, the curve spikes sharply to a red dot at mean 0.0771, with all 17 individual column dots sitting between 0.0709 and 0.0884 right around the English plaintext dotted line 0.0772." >}}Column coincidence index across candidate key lengths $d = 1, \ldots, 30$. Grey points show individual cosets $C_r^{(d)}$ and the blue curve tracks their mean. At $d = 17$, every coset jumps cleanly onto the English plaintext line ($0.0772$).{{< /fig >}}

## 4. Mutual Coincidence Index as Cyclic Cross-Correlation {#sec:mci}

Now that $m = 17$ is fixed, each column $\eta = C_c^{(17)}$ is an English plaintext sample shifted by $k_c$, and each column $\gamma = C_a^{(17)}$ is an English plaintext sample shifted by $k_a$. To relate $k_a$ and $k_c$, define the **mutual coincidence index** at relative offset $g \in \mathbb{Z}_{27}$:
$$I_{mc}(\eta, \gamma; g) = \frac{1}{|\eta|\,|\gamma|} \sum_{i=0}^{n-1} f_i^{(\eta)} \, f_{(i+g)\bmod n}^{(\gamma)} = \frac{\mathbf{f}^{(\eta)} \cdot \operatorname{RotateLeft}\bigl(\mathbf{f}^{(\gamma)}, g\bigr)}{|\eta|\,|\gamma|}.$$

{{< marginnote >}}Pure mutual coincidence operator $I_{mc}(\mathbf{f}_1, \mathbf{f}_2; g)$ expressed as normalized cyclic cross-correlation.{{< /marginnote >}}

```js
const vigMCI = await show`Function[{f1, f2, g}, (f1 . RotateLeft[f2, g])/(Total[f1] Total[f2])]`
```

$$
I_{mc} = \{\text{f1},\text{f2},g\}\mapsto \frac{\text{f1}.\text{RotateLeft}[\text{f2},g]}{\text{Total}[\text{f1}] \text{Total}[\text{f2}]}
$$

Recognizing $I_{mc}$ as the normalized **cyclic cross-correlation** of the two frequency histograms makes its extremal property transparent. Suppose $\mathbf{f}^{(\eta)}/|\eta| \approx \operatorname{RotateRight}(\mathbf{p}, v_\alpha)$ and $\mathbf{f}^{(\gamma)}/|\gamma| \approx \operatorname{RotateRight}(\mathbf{p}, v_\beta)$ for the same underlying language distribution $\mathbf{p}$. By the Cauchy–Schwarz inequality,
$$\mathbf{p} \cdot \operatorname{RotateRight}(\mathbf{p}, v_\beta - v_\alpha - g) \le \|\mathbf{p}\|_2^2 = I_c(\mathbf{p}),$$
with equality precisely when the net shift vanishes, i.e., when $g \equiv v_\beta - v_\alpha \pmod{n}$.

{{< marginnote >}}Symbolic verification of the peak identity $I_{mc}\bigl(R_{v_\alpha}\mathbf{p},\, R_{v_\beta}\mathbf{p};\, (v_\beta - v_\alpha)\bmod 27\bigr) = \|\mathbf{p}\|_2^2 / (\sum p_i)^2$.{{< /marginnote >}}

```js
await show`With[{symP = Array[Subscript[p, #] &, 27, 0]}, And @@ Flatten @ Table[TrueQ[Simplify[${vigMCI}[RotateRight[symP, va], RotateRight[symP, vb], Mod[vb - va, 27]] == (symP . symP)/Total[symP]^2]], {va, {0, 3, 11}}, {vb, {0, 5, 24}}]]`
```

$$
\bigwedge_{v_\alpha, v_\beta} \left(I_{mc}\!\bigl(R_{v_\alpha}\mathbf{p},\, R_{v_\beta}\mathbf{p};\, (v_\beta - v_\alpha) \bmod 27\bigr) = \frac{\|\mathbf{p}\|_2^2}{\bigl(\sum_i p_i\bigr)^2}\right) = \text{True}
$$

### Fixing a subtle omission from the 2016 notebook

In the 2016 Python notebook, `build_offsets_eqs` iterated over `for g in range(1, n):`, omitting $g = 0$.{{< sidenote >}}Because `secret_key` begins with two identical letters (`aayf...`), we have $k_1 - k_0 \equiv 0 \pmod{27}$, and likewise $k_9 \equiv k_2 \equiv k_{16}$ and $k_4 \equiv k_7 \equiv k_{10}$. Omitting $g = 0$ left `eqs_dict[0][1] = []`, which caused `explode_key_space` to discard 8 of the 17 base columns! Including $g = 0$ (`Range[0, n - 1]`) restores all 7 equal-key pairs immediately, giving a unique peak above $0.06$ for all $\binom{17}{2} = 136$ pairs.{{< /sidenote >}} Testing our pure `vigMCI` on columns $0$ and $1$ across all $g \in \{0, \ldots, 26\}$ immediately reveals the $g = 0$ peak (`0.07966`) towering over every non-zero offset ($\le 0.0489$):

{{< marginnote >}}Maximizing $I_{mc}(C_0^{(17)}, C_1^{(17)}; g)$ over $g \in \{0, \ldots, 26\}$: argmax $g^* = 0$, peak $I_{mc}(0) = 0.07966$, and runner-up $\max_{g \ge 1} I_{mc}(g)$.{{< /marginnote >}}

```js
await show`With[{prof = Table[N[${vigMCI}[${col0Freqs}, ${col1Freqs}, g], 6], {g, 0, 26}]}, {First[Ordering[prof, -1]] - 1, Max[prof], Max[Rest[prof]]}]`
```

$$
\bigl(g^*,\; I_{mc}(g^*),\; \max_{g \ge 1} I_{mc}(g)\bigr) = \{0,0.0796602,0.0488603\}
$$

{{< fig src="mci-matrix.svg" type="fullwidth" label="fig:mci-matrix" alt="A 16-by-27 heatmap of the mutual coincidence index between column 0 and columns 1 through 16 across all candidate shifts g from 0 to 26. Every row contains a single bright crimson cell exceeding 0.074 against a pale background near 0.037, reading off the exact relative shift k_a - k_0 mod 27, including col 1 at g = 0." >}}Mutual coincidence profile $I_{mc}(C_0^{(17)}, C_a^{(17)}; g)$ for $a = 1, \ldots, 16$ and $g = 0, \ldots, 26$. Each row lights up at a single shift $\delta_a \equiv k_a - k_0 \pmod{27}$, including column $1$ right at $g = 0$ ($I_{mc} = 0.07966$), the exact entry missed by the 2016 notebook’s `range(1, n)` loop.{{< /fig >}}

## 5. Symbolic Collapse of the Key Space Modulo 27 {#sec:solve-mod27}

Every column pair $(c, a)$ with $0 \le c < a < 17$ contributes one linear congruence over $\mathbb{Z}_{27}$:
$$k_a - k_c \equiv g_{c,a} \pmod{27}.$$
Rather than manually chaining substitutions across a chosen reference column and enumerating Cartesian products, we hand the extracted congruences (including redundant cross-column checks such as $k_9 \equiv k_2$, $k_{16} \equiv k_9$, $k_7 \equiv k_4$, $k_{10} \equiv k_7$; in `vigenere.mjs`, all 136 pairs are solved simultaneously) directly to Wolfram’s modular symbolic solver `Solve[..., Modulus -> 27]`:

{{< marginnote >}}Solving the overdetermined congruence system modulo $27$ symbolically in one line: zero contradictions, rank $16$, parameterized cleanly by the single free variable $k(0)$.{{< /marginnote >}}

```js
const vigSolMod27 = await show`Solve[{k[1] - k[0] == 0, k[2] - k[0] == 24, k[3] - k[0] == 5, k[4] - k[0] == 2, k[5] - k[0] == 6, k[6] - k[0] == 4, k[7] - k[0] == 2, k[8] - k[0] == 23, k[9] - k[0] == 24, k[10] - k[0] == 2, k[11] - k[0] == 12, k[12] - k[0] == 14, k[13] - k[0] == 9, k[14] - k[0] == 25, k[15] - k[0] == 21, k[16] - k[0] == 24, k[9] - k[2] == 0, k[16] - k[9] == 0, k[7] - k[4] == 0, k[10] - k[7] == 0}, Table[k[i], {i, 1, 16}], Modulus -> 27]`
```

$$
\begin{aligned}
\operatorname{Solve}_{\mathbb{Z}_{27}}\!\bigl(\{k_a - k_c \equiv g_{c,a}\}\bigr) = {} & \{\{k(15)\to 21+k(0),k(14)\to 25+k(0),k(13)\to 9+k(0),k(12)\to 14+k(0), \\ &\qquad k(11)\to 12+k(0),k(8)\to 23+k(0),k(6)\to 4+k(0),k(5)\to 6+k(0), \\ &\qquad k(3)\to 5+k(0),k(1)\to k(0),k(16)\to 24+k(0),k(10)\to 2+k(0), \\ &\qquad k(4)\to 2+k(0),k(2)\to 24+k(0),k(9)\to 24+k(0),k(7)\to 2+k(0)\}\}
\end{aligned}
$$

{{< marginnote >}}Extracting the relative shift vector $\boldsymbol{\delta} \equiv \mathbf{k} - k(0)\mathbf{1} \pmod{27}$, collapsing $27^{17} \approx 2.15 \times 10^{24}$ keys to $27$ candidates $\mathbf{k}(k_0) \equiv k_0 + \boldsymbol{\delta} \pmod{27}$.{{< /marginnote >}}

```js
const vigDeltas = await show`Prepend[Table[Mod[(k[i] /. First[${vigSolMod27}]) /. k[0] -> 0, 27], {i, 1, 16}], 0]`
```

$$
\boldsymbol{\delta} \equiv \mathbf{k} - k_0\mathbf{1} \pmod{27} = \{0,0,24,5,2,6,4,2,23,24,2,12,14,9,25,21,24\}
$$

## 6. Resolving $k_0$ Without Peeking at the Plaintext {#sec:resolve-k0}

The final step of the 2016 notebook filtered candidate keys by comparing decrypted letter counts against `arbitrary_frequencies(len(cipher_text))`—which inadvertently loaded the same `rest_plain_text.txt` file! In a real ciphertext-only attack we never have the plaintext’s own counts.

Notice a clean algebraic shortcut: once we decrypt the ciphertext *once* with the zero-offset key $\boldsymbol{\delta} = \mathbf{k}(0)$ to obtain a single aligned symbol histogram $\mathbf{f}^{(0)} = \mathbf{f}^{(D_{\boldsymbol{\delta}}(\mathbf{y}))}$, decrypting with any shifted key $\mathbf{k}(s) \equiv \boldsymbol{\delta} + s\mathbf{1} \pmod{27}$ simply shifts every symbol back by $s$, i.e. $\mathbf{f}^{(D_{\mathbf{k}(s)}(\mathbf{y}))} = \operatorname{RotateLeft}(\mathbf{f}^{(0)}, s)$! Thus scoring all $27$ candidate keys against the standalone textbook English model $\mathbf{p}_{\text{EN}}$ is literally `vigMCI` evaluated at $g = s$:
$$S(s) = I_{mc}\bigl(\mathbf{p}_{\text{EN}},\, \mathbf{f}^{(0)};\, s\bigr), \qquad s \in \{0, 1, \ldots, 26\}.$$

{{< marginnote >}}Top $5$ candidate keys ranked by $S(s) = I_{mc}(\mathbf{p}_{\text{EN}}, \mathbf{f}^{(0)}; s)$: $k_0 = 0$ (`a`) towers at $0.07714$ over runner-up $0.04490$, uniquely pinpointing `aayfcgecxycmojzvy`.{{< /marginnote >}}

```js
await show`Take[ReverseSortBy[Table[{s, ${vigAlpha}[[s + 1]], StringJoin[${vigAlpha}[[Mod[s + ${vigDeltas}, 27] + 1]]], N[${vigMCI}[${pEN}, ${plainFreqs}, s], 6]}, {s, 0, 26}], Last], 5]`
```

$$
\operatorname{Top}_5\bigl(s,\; \mathcal{A}[s],\; \mathbf{k}(s),\; S(s)\bigr) = \left(
\begin{array}{cccc}
 0 & \text{a} & \text{aayfcgecxycmojzvy} & 0.0771416 \\
 14 & \text{o} & \text{ooltqusqklq bxmil} & 0.0449027 \\
 5 & \text{f} & \text{ffckhljhbchrtod c} & 0.0440012 \\
 13 & \text{n} & \text{nnksptrpjkpzawlhk} & 0.0435195 \\
 15 & \text{p} & \text{ppmurvtrlmracynjm} & 0.0428833 \\
\end{array}
\right)
$$

{{< fig src="shift-score.svg" type="fullwidth" label="fig:shift-score" alt="Bar chart of the mutual coincidence score between each of the 27 candidate decryptions and a standard textbook English-plus-space frequency model. The bar for k_0 = 0 ('a') towers in crimson at 0.0771, recovering key aayfcgecxycmojzvy, while all 26 other grey bars sit between 0.025 and 0.045 around the uniform baseline 1/27 = 0.0370." >}}Scoring the 27 remaining keys $\mathbf{k}(k_0)$ against a textbook English-plus-space model. Only $k_0 = 0$ (`a`) aligns with English ($0.0771$ vs. runner-up $0.0449$), uniquely recovering `aayfcgecxycmojzvy`.{{< /fig >}}

{{< marginnote >}}Recovering the key string from $\boldsymbol{\delta}$ at $s = 0$ and decrypting the $51$-character opening ciphertext back to English plaintext verbatim.{{< /marginnote >}}

```js
await show`With[{toI = AssociationThread[${vigAlpha} -> Range[0, 26]], toC = AssociationThread[Range[0, 26] -> ${vigAlpha}], recKey = StringJoin[${vigAlpha}[[Mod[0 + ${vigDeltas}, 27] + 1]]]}, {recKey, StringJoin[Lookup[toC, ${vigDec}[Lookup[toI, Characters["thbeczxtx vubwyic mbikkzchxnugnpvqurbeeuqgoxrqeqzjp"]], Lookup[toI, Characters[recKey]]]]]}]`
```

$$
\begin{aligned}
\bigl(\hat{\mathbf{k}},\; D_{\hat{\mathbf{k}}}(\mathbf{y}_{1..51})\bigr) = {} & \{\text{aayfcgecxycmojzvy}, \\ &\qquad \text{the attraction of medieval literature comes perhaps}\}
\end{aligned}
$$

## 7. Reproducing the Symbolic Run {#sec:reproduce}

Every one-line `await show\`...\`` block in this post can be checked directly with the site’s book verifier `tools/wolfram-book/check.mjs`, while [`vigenere.mjs`](vigenere.mjs) reproduces the full $9408$-character corpus run and all four dark-mode-aware SVG plots:

```bash
# 1. Start the wolfram-ws-bridge server (binds ~/.WolframEngine into wlengine)
WSBRIDGE_TOKEN=vigenere .venv/bin/python server/bridge.py --port 18210 --kernels 1

# 2. Verify every one-line symbolic expression in this post against the live kernel
WSBRIDGE_URL="ws://127.0.0.1:18210/ws?token=vigenere" \
  node tools/wolfram-book/check.mjs hugo/content/post/vigenere-cryptanalysis/index.md

# 3. Reproduce the full 9408-character corpus analysis and dark-mode SVGs
WSBRIDGE_URL="ws://127.0.0.1:18210/ws?token=vigenere" \
  node hugo/content/post/vigenere-cryptanalysis/vigenere.mjs
```
