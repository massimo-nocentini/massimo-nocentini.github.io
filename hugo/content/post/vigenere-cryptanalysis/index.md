+++
date = '2016-04-28T00:00:00+02:00'
lastmod = '2026-12-07T09:00:00+01:00'
title = 'Vigenère Cipher Cryptanalysis in Wolfram Language'
subtitle = 'A symbolic rework via coincidence indices, cyclic correlation, and linear congruences over $\mathbb{Z}_{27}$'
description = 'A symbolic rework in Wolfram Language (running in the wlengine container) of our 2016 Vigenère cryptanalysis notebook: exact shift-invariance proofs, Friedman key-length estimation, coset spreading, mutual coincidence index as cyclic cross-correlation, fixing the missing zero-shift edge case, solving all 136 congruences modulo 27 with Solve, and recovering the 17-character key without peeking at the plaintext.'
categories = ['symbolic', 'cryptography', 'wolfram']
tags = ['vigenere', 'cryptanalysis', 'wolfram-language', 'coincidence-index', 'modular-arithmetic']
toc = true
font = 'etbook'
mathFont = 'euler'
+++

<!--more-->

Ten years ago I wrote a Python/SymPy Jupyter notebook{{< sidenote >}}Original notebook: [`vigenere-cryptoanalysis.ipynb`](https://github.com/massimo-nocentini/crypto-and-codes/blob/master/vigenere-cryptoanalysis.ipynb) in `massimo-nocentini/crypto-and-codes` (April 2016), closely following a cryptography lecture by Prof. Orazio Puglisi at the University of Florence and Christophe Ritzenthaler’s lecture notes on the mutual coincidence index.{{< /sidenote >}} breaking a polyalphabetic Vigenère cipher from scratch. Revisiting that notebook today inside our local Wolfram Engine container{{< sidenote >}}All symbolic proofs, modular linear solves, and SVG plots in this post are generated headlessly by the self-contained script [`vigenere.wl`](vigenere.wl) running inside the `wlengine` (`udocker`, Wolfram Engine 15.0) container on the bundled plaintext [`rest_plain_text.txt`](rest_plain_text.txt).{{< /sidenote >}} turns an imperative sequence of loops into a compact algebraic narrative: shift invariance is verified symbolically, Friedman’s key-length formula is inverted in closed form, all $\binom{17}{2} = 136$ column-pair relations are solved simultaneously modulo $27$ in one call to `Solve`, and two subtle bugs in the 2016 notebook surface and disappear along the way.

## 1. The Group $(\mathbb{Z}_{27}, +)$ and Vigenère as a Periodic Shift {#sec:group-cipher}

Let $\mathcal{A} = \{\text{\texttt{a}}, \ldots, \text{\texttt{z}}, \text{\texttt{sp}}\}$ be the $27$-symbol alphabet of lowercase English letters plus the space character, identified bijectively with the cyclic group $\mathbb{Z}_{27} = \mathbb{Z}/27\mathbb{Z}$ via $\text{\texttt{a}} \mapsto 0, \ldots, \text{\texttt{z}} \mapsto 25, \text{\texttt{sp}} \mapsto 26$.

```mathematica
alphabet = Append[CharacterRange["a", "z"], " "];
n = Length[alphabet]; (* 27 *)
toInt  = AssociationThread[alphabet -> Range[0, n - 1]];
toChar = AssociationThread[Range[0, n - 1] -> alphabet];

encode[s_String] := Lookup[toInt, Characters[s]];
decode[v_List]   := StringJoin[Lookup[toChar, v]];
```

Given a plaintext vector $\mathbf{x} = (x_0, \ldots, x_{N-1}) \in \mathbb{Z}_{27}^N$ and a secret key $\mathbf{k} = (k_0, \ldots, k_{m-1}) \in \mathbb{Z}_{27}^m$ with $m \ll N$, Vigenère encryption adds the key periodically modulo $27$:
$$y_j \equiv x_j + k_{j \bmod m} \pmod{27}, \qquad x_j \equiv y_j - k_{j \bmod m} \pmod{27}.$$
In Wolfram Language, `PadRight[{}, Length[msg], key]` repeats `key` cyclically to match the exact message length, so encryption and decryption are one-liners:

```mathematica
vigenereEncrypt[msg_List, key_List, mod_Integer: 27] :=
  Mod[msg + PadRight[{}, Length[msg], key], mod];

vigenereDecrypt[cip_List, key_List, mod_Integer: 27] :=
  Mod[cip - PadRight[{}, Length[cip], key], mod];
```

As in the 2016 notebook, we strip punctuation and digits from W. P. Ker’s opening chapter of *Medieval English Literature*{{< sidenote >}}Bundled verbatim from the original repository as [`rest_plain_text.txt`](rest_plain_text.txt) (originally taken from Bartleby’s edition of W. P. Ker, *Medieval English Literature*, ch. I). After lowercasing and stripping punctuation and digits, the plaintext has length $N = 9407$.{{< /sidenote >}}, obtaining a plaintext of $N = 9407$ symbols:

> `the attraction of medieval literature comes perhaps more strongly from some other countries than from england in france and provence in germany and iceland there were literary adventurers more daring...`

To make every number directly comparable with the 2016 notebook, we encrypt with the exact same $17$-character key `aayfcgecxycmojzvy`—represented in $\mathbb{Z}_{27}^{17}$ as
$$\mathbf{k} = (0, 0, 24, 5, 2, 6, 4, 2, 23, 24, 2, 12, 14, 9, 25, 21, 24)$$
—and then hide $\mathbf{k}$ from the cryptanalysis until the final verification. The resulting ciphertext begins:

> `thbeczxtx vubwyic mbikkzchxnugnpvqurbeeuqgoxrqeqzjp mlwgfwvnlpszgy oomxxqsibkqjqeiairntongydvdyplt mgxendqcthbekbrejlxb akibvvqrbposighxgeorctbbxkflwlcfyndxyjkvgwtgcsijcqeryw fefrbpeh clp mlwgfhcnfpsn...`

## 2. Coincidence Index, Symbolic Shift-Invariance, and Friedman’s Estimator {#sec:coincidence-index}

For any sequence $\alpha$ of length $L$ over $\mathbb{Z}_n$ with symbol counts $\mathbf{f}^{(\alpha)} = (f_0, \ldots, f_{n-1})$ summing to $L$, the **index of coincidence** $I_c(\alpha)$ is the probability that two distinct positions drawn uniformly at random without replacement carry the same symbol:
$$I_c(\alpha) = \frac{1}{L(L-1)} \sum_{i=0}^{n-1} f_i (f_i - 1).$$

Because a monoalphabetic Caesar shift $\beta_j \equiv \alpha_j + v \pmod{n}$ simply cyclically permutes the frequency vector ($\mathbf{f}^{(\beta)} = \operatorname{RotateRight}(\mathbf{f}^{(\alpha)}, v)$), $I_c$ is strictly **shift-invariant**. Instead of only asserting this in prose, we prove it symbolically over an arbitrary symbolic frequency vector $(f_0, \ldots, f_{26})$ for every $v \in \mathbb{Z}_{27}$:

```mathematica
coincidenceIndex[freqs_List] := Module[{tot = Total[freqs]},
  Total[freqs * (freqs - 1)] / (tot * (tot - 1))
];

symF = Array[Subscript[f, #] &, n, 0];
And @@ Table[
  TrueQ[Simplify[coincidenceIndex[RotateRight[symF, v]] == coincidenceIndex[symF]]],
  {v, 0, n - 1}
]
(* True *)
```

Whereas a single shift leaves $I_c$ untouched, a polyalphabetic Vigenère key blends $m$ differently shifted copies of the language distribution, flattening the global histogram toward the uniform floor $1/27 \approx 0.03704$ ({{< xref "fig:freq-comparison" "full" >}}). On our $9407$-character text, Wolfram evaluates both indices as exact rationals:
$$I_c(\mathbf{x}) = \frac{3414584}{44241121} \approx 0.07718, \qquad I_c(\mathbf{y}) = \frac{1759830}{44241121} \approx 0.03978, \qquad \frac{1}{27} \approx 0.03704.$$

{{< fig src="freq-comparison.svg" type="fullwidth" label="fig:freq-comparison" alt="Two side-by-side bar charts of relative symbol frequencies over the 27-symbol alphabet a through z plus space. Left: English plaintext with pronounced peaks at space (0.172), e (0.106), and t (0.085), giving coincidence index 0.0772. Right: Vigenere ciphertext encrypted with a 17-character key, flattened near the dashed uniform reference line 1/27 = 0.0370 with coincidence index 0.0398." >}}Plaintext vs. ciphertext symbol distributions over $\mathbb{Z}_{27}$. The $17$-character polyalphabetic key washes out the characteristic English spikes (`sp`, `e`, `t`, `o`, `n`, `i`, `a`), pulling $I_c$ from $0.0772$ down to $0.0398$, just above the uniform floor $1/27 = 0.0370$.{{< /fig >}}

### Inverting Friedman’s equation symbolically

Before scanning candidate periods, William Friedman’s classic observation gives an immediate algebraic estimate of $m$ from the global ciphertext coincidence index alone. In a ciphertext of length $N$ with key length $m$, approximately $N/m$ positions share each residue class modulo $m$; pairs drawn from the *same* residue class coincide with probability $I_c^{(\text{lang})}$, while pairs from *different* residue classes (assuming distinct key shifts) coincide with probability $I_c^{(\text{rand})} = 1/n$:
$$I_c^{(\text{obs})} = \frac{N - m}{m(N - 1)}\, I_c^{(\text{lang})} + \frac{N(m - 1)}{m(N - 1)}\, I_c^{(\text{rand})}.$$
Solving symbolically for $m$ in Wolfram Language:

```mathematica
friedmanEq = IcObs == ((NN - mm)/(mm (NN - 1))) IcLang + ((NN (mm - 1))/(mm (NN - 1))) IcRand;
Simplify[Solve[friedmanEq, mm]]
(* {{mm -> ((IcLang - IcRand) NN) / (IcLang + IcObs (-1 + NN) - IcRand NN)}} *)
```

which yields the closed-form Friedman estimator
$$\hat{m} = \frac{N\bigl(I_c^{(\text{lang})} - I_c^{(\text{rand})}\bigr)}{(N - 1)\,I_c^{(\text{obs})} - N\,I_c^{(\text{rand})} + I_c^{(\text{lang})}}.$$

Plugging in $N = 9407$, $I_c^{(\text{obs})} = 0.03978$, $I_c^{(\text{rand})} = 1/27$, and a generic textbook English-plus-space coincidence index $I_c^{(\text{EN})} = \sum_i p_i^2 = 0.07754$ gives $\hat{m} \approx 14.75$ (or $14.62$ using the exact plaintext $I_c$). Why does Friedman slightly underestimate the true length $m = 17$?{{< sidenote >}}A subtle point rarely stressed in textbooks: Friedman’s model assumes all $m$ key letters are distinct. Our random key `aayfcgecxycmojzvy` repeats `a` twice, `c` three times, and `y` three times, creating $7$ equal-key column pairs out of $\binom{17}{2} = 136$. Pairs of ciphertext positions drawn from two *different* columns that share the *same* key letter still coincide at the English rate $0.0772$ rather than $1/27$, nudging $I_c(\mathbf{y})$ slightly upward and therefore pulling $\hat{m}$ downward from $17$ to $14.75$.{{< /sidenote >}} Because the random key happens to contain repeated letters, elevating the ciphertext’s $I_c$ slightly above the distinct-key expectation.

## 3. Finding the Key Length by Coset Spreading {#sec:key-length}

Friedman tells us to look in the neighborhood of $15$. To pinpoint the exact period $m$, we exploit the shift-invariance theorem proved in {{< xref "sec:coincidence-index" "full" >}}: if we arrange the ciphertext into $d$ columns (cosets modulo $d$),
$$C_r^{(d)} = (y_r, y_{r+d}, y_{r+2d}, \ldots), \qquad r = 0, \ldots, d-1,$$
then whenever $d$ is a multiple of the true key length $m$, every column $C_r^{(d)}$ is encrypted by a single constant shift $k_{r \bmod m}$, so its coincidence index snaps back up to the English value $\approx 0.077$. For every $d$ that is not a multiple of $m$, each column remains a polyalphabetic mixture hovering near $0.040$.

```mathematica
cosets[seq_List, d_Integer]   := Table[seq[[i ;; ;; d]], {i, d}];
cosetICs[seq_List, d_Integer] := N[coincidenceIndex[freqVector[#]]] & /@ cosets[seq, d];

icByD = Association @ Table[d -> cosetICs[cipherVec, d], {d, 1, 30}];
```

Scanning $d = 1, \ldots, 30$ ({{< xref "fig:ic-keylength" "full" >}}) produces an unmistakable, surgical spike at **$d = 17$**:

| Candidate $d$ | $\operatorname{Mean}(I_c)$ | $\operatorname{Min}(I_c)$ | $\operatorname{Max}(I_c)$ |
|---:|---:|---:|---:|
| $1$ | $0.03978$ | $0.03978$ | $0.03978$ |
| $15$ | $0.03963$ | $0.03785$ | $0.04102$ |
| $16$ | $0.03991$ | $0.03803$ | $0.04178$ |
| **$17$** | **$0.07708$** | **$0.07089$** | **$0.08838$** |
| $18$ | $0.03961$ | $0.03810$ | $0.04226$ |
| $30$ | $0.03966$ | $0.03685$ | $0.04416$ |

Every single one of the $17$ columns at $d = 17$ exceeds $0.0708$, while not a single column at any other $d \in \{1, \ldots, 30\} \setminus \{17\}$ exceeds $0.0442$. The key length $m = 17$ is established beyond doubt.

{{< fig src="ic-keylength.svg" type="fullwidth" label="fig:ic-keylength" alt="Scatter and line plot of column coincidence index versus candidate key length d from 1 to 30. Grey dots show individual column values and the blue line shows their mean. For every d except 17, all columns cluster tightly around 0.040 near the uniform dashed line 1/27 = 0.0370. At d = 17, the curve spikes sharply to a red dot at mean 0.0771, with all 17 individual column dots sitting between 0.0709 and 0.0884 right around the English plaintext dotted line 0.0772." >}}Column coincidence index across candidate key lengths $d = 1, \ldots, 30$. Grey points show individual cosets $C_r^{(d)}$ and the blue curve tracks their mean. At $d = 17$, every coset jumps cleanly onto the English plaintext line ($0.0772$).{{< /fig >}}

## 4. Mutual Coincidence Index as Cyclic Cross-Correlation {#sec:mci}

Now that $m = 17$ is fixed, each column $\eta = C_c^{(17)}$ is an English plaintext sample shifted by $k_c$, and each column $\gamma = C_a^{(17)}$ is an English plaintext sample shifted by $k_a$. To relate $k_a$ and $k_c$, define the **mutual coincidence index** at relative offset $g \in \mathbb{Z}_{27}$:
$$I_{mc}(\eta, \gamma; g) = \frac{1}{|\eta|\,|\gamma|} \sum_{i=0}^{n-1} f_i^{(\eta)} \, f_{(i+g)\bmod n}^{(\gamma)} = \frac{\mathbf{f}^{(\eta)} \cdot \operatorname{RotateLeft}\bigl(\mathbf{f}^{(\gamma)}, g\bigr)}{|\eta|\,|\gamma|}.$$

Recognizing $I_{mc}$ as the normalized **cyclic cross-correlation** of the two frequency histograms makes its extremal property transparent. Suppose $\mathbf{f}^{(\eta)}/|\eta| \approx \operatorname{RotateRight}(\mathbf{p}, v_\alpha)$ and $\mathbf{f}^{(\gamma)}/|\gamma| \approx \operatorname{RotateRight}(\mathbf{p}, v_\beta)$ for the same underlying language distribution $\mathbf{p}$. By the Cauchy–Schwarz inequality,
$$\mathbf{p} \cdot \operatorname{RotateRight}(\mathbf{p}, v_\beta - v_\alpha - g) \le \|\mathbf{p}\|_2^2 = I_c(\mathbf{p}),$$
with equality precisely when the net shift vanishes, i.e., when
$$g \equiv v_\beta - v_\alpha \pmod{n}.$$

Again, we verify this identity symbolically in Wolfram over a generic symbolic distribution $\mathbf{p} = (p_0, \ldots, p_{26})$:

```mathematica
mutualCI[f1_List, f2_List, g_Integer] :=
  (f1 . RotateLeft[f2, g]) / (Total[f1] * Total[f2]);

symP = Array[Subscript[p, #] &, n, 0];
And @@ Flatten @ Table[
  TrueQ[Simplify[
    mutualCI[RotateRight[symP, va], RotateRight[symP, vb], Mod[vb - va, n]] ==
      (symP . symP) / Total[symP]^2
  ]],
  {va, {0, 3, 11}}, {vb, {0, 5, 24}}
]
(* True *)
```

### Fixing a subtle omission from the 2016 notebook

In the 2016 Python notebook, `build_offsets_eqs` iterated over `for g in range(1, n):`, omitting $g = 0$.{{< sidenote >}}Because `secret_key` begins with two identical letters (`aayf...`), we have $k_1 - k_0 \equiv 0 \pmod{27}$, and likewise $k_9 \equiv k_2 \equiv k_{16}$ and $k_4 \equiv k_7 \equiv k_{10}$. Omitting $g = 0$ left `eqs_dict[0][1] = []`, which caused `explode_key_space` to discard 8 of the 17 base columns! Including $g = 0$ (`Range[0, n - 1]`) restores all 7 equal-key pairs immediately: e.g., $I_{mc}(C_0, C_1; 0) = 0.07966$.{{< /sidenote >}} Scanning the full group $g \in \{0, 1, \ldots, 26\}$ across all $\binom{17}{2} = 136$ column pairs $(c, a)$ with threshold $I_{mc} > 0.06$ yields a **unique** peak for **136 out of 136 pairs**—not a single missing pair and not a single false positive.

{{< fig src="mci-matrix.svg" type="fullwidth" label="fig:mci-matrix" alt="A 16-by-27 heatmap of the mutual coincidence index between column 0 and columns 1 through 16 across all candidate shifts g from 0 to 26. Every row contains a single bright crimson cell exceeding 0.074 against a pale background near 0.037, reading off the exact relative shift k_a - k_0 mod 27, including col 1 at g = 0." >}}Mutual coincidence profile $I_{mc}(C_0^{(17)}, C_a^{(17)}; g)$ for $a = 1, \ldots, 16$ and $g = 0, \ldots, 26$. Each row lights up at a single shift $\delta_a \equiv k_a - k_0 \pmod{27}$, including column $1$ right at $g = 0$ ($I_{mc} = 0.07966$), the exact entry missed by the 2016 notebook’s `range(1, n)` loop.{{< /fig >}}

## 5. Symbolic Collapse of the Key Space Modulo 27 {#sec:solve-mod27}

Every column pair $(c, a)$ with $0 \le c < a < 17$ contributes one linear congruence over $\mathbb{Z}_{27}$:
$$k_a - k_c \equiv g_{c,a} \pmod{27}.$$
Rather than manually chaining substitutions across a chosen reference column and enumerating Cartesian products, we hand **all 136 overdetermined congruences simultaneously** to Wolfram’s modular symbolic solver:

```mathematica
kVars  = Table[k[i], {i, 0, 16}];
symEqs = Table[k[item[[2]]] - k[item[[1]]] == item[[3, 1, 1]], {item, extracted}];

solMod27 = Solve[symEqs, Rest[kVars], Modulus -> 27]
```

Two remarkable things happen in a single line:

1. **Global consistency check**: If even one of the $136$ empirical peaks were spurious, the overdetermined system (136 equations in 16 differences) would be inconsistent and `Solve` would return `{}`. Instead, all 136 congruences agree identically.
2. **Exact 1-parameter symbolic family**: Because adding a constant shift to every $k_j$ preserves all differences $k_a - k_c$, the incidence matrix has rank $m - 1 = 16$, and `Solve` returns the exact affine solution parameterized symbolically by $k_0$:

```mathematica
{{k[1]  ->      k[0], k[2]  -> 24 + k[0], k[3]  ->  5 + k[0], k[4]  ->  2 + k[0],
  k[5]  ->  6 + k[0], k[6]  ->  4 + k[0], k[7]  ->  2 + k[0], k[8]  -> 23 + k[0],
  k[9]  -> 24 + k[0], k[10] ->  2 + k[0], k[11] -> 12 + k[0], k[12] -> 14 + k[0],
  k[13] ->  9 + k[0], k[14] -> 25 + k[0], k[15] -> 21 + k[0], k[16] -> 24 + k[0]}}
```

Algebraically, we have collapsed a key space of $27^{17} \approx 2.15 \times 10^{24}$ keys into **27 candidates**:
$$\mathbf{k}(k_0) \equiv (k_0, k_0, k_0 + 24, k_0 + 5, \ldots, k_0 + 24) \pmod{27}, \qquad k_0 \in \mathbb{Z}_{27}.$$

## 6. Resolving $k_0$ Without Peeking at the Plaintext {#sec:resolve-k0}

The final step of the 2016 notebook filtered candidate keys by comparing decrypted letter counts against `arbitrary_frequencies(len(cipher_text))`—which inadvertently loaded the same `rest_plain_text.txt` file! In a real ciphertext-only attack we never have the plaintext’s own counts.

Instead, we reuse the **exact same mutual coincidence inner product**, this time between each candidate decryption $\hat{\mathbf{x}}^{(s)} = D_{\mathbf{k}(s)}(\mathbf{y})$ and a standalone textbook English-plus-space probability vector $\mathbf{p}_{\text{EN}}$:{{< sidenote >}}Specifically, standard English letter frequencies scaled by $1 - p_{\text{sp}}$ with $p_{\text{sp}} = 0.1829$ (average English word length $\approx 4.5$ characters plus space), normalized so $\sum_{i=0}^{26} p_i^{(\text{EN})} = 1$ and $\sum_i (p_i^{(\text{EN})})^2 = 0.07754$.{{< /sidenote >}}
$$S(s) = \frac{\mathbf{f}^{(\hat{\mathbf{x}}^{(s)})}}{N} \cdot \mathbf{p}_{\text{EN}}, \qquad s \in \{0, 1, \ldots, 26\}.$$

```mathematica
shiftScores = Table[
  Module[{candKey = Mod[s + deltas, n], decFreqs},
    decFreqs = freqVector[vigenereDecrypt[cipherVec, candKey]];
    <|"s" -> s, "char" -> toChar[s], "key" -> decode[candKey],
      "score" -> N[(decFreqs / Total[decFreqs]) . pEN]|>
  ],
  {s, 0, n - 1}
];
```

Ranking all 27 values of $k_0$ ({{< xref "fig:shift-score" "full" >}}) isolates the true key by a wide margin:

| Rank | $k_0$ | Symbol | Candidate key | Score $S(k_0)$ |
|---:|---:|:---:|:---|---:|
| **1** | **$0$** | **`a`** | **`aayfcgecxycmojzvy`** | **$0.07713$** |
| 2 | $14$ | `o` | `ooltqusqklq bxmil` | $0.04491$ |
| 3 | $5$ | `f` | `ffckhljhbchrtod c` | $0.04401$ |
| 4 | $13$ | `n` | `nnksptrpjkpzawlhk` | $0.04352$ |
| 5 | $15$ | `p` | `ppmurvtrlmracynjm` | $0.04288$ |

{{< fig src="shift-score.svg" type="fullwidth" label="fig:shift-score" alt="Bar chart of the mutual coincidence score between each of the 27 candidate decryptions and a standard textbook English-plus-space frequency model. The bar for k_0 = 0 ('a') towers in crimson at 0.0771, recovering key aayfcgecxycmojzvy, while all 26 other grey bars sit between 0.025 and 0.045 around the uniform baseline 1/27 = 0.0370." >}}Scoring the 27 remaining keys $\mathbf{k}(k_0)$ against a textbook English-plus-space model. Only $k_0 = 0$ (`a`) aligns with English ($0.0771$ vs. runner-up $0.0449$), uniquely recovering `aayfcgecxycmojzvy`.{{< /fig >}}

Checking against the hidden secret key and plaintext confirms a **100% character-for-character recovery** of all $9407$ characters:

```mathematica
recoveredKeyStr === secretKeyStr                                    (* True *)
decode[vigenereDecrypt[cipherVec, encode[recoveredKeyStr]]] === plainText (* True *)
```

> `the attraction of medieval literature comes perhaps more strongly from some other countries than from england in france and provence in germany and iceland there were literary adventurers more daring and achievements more distinguished it w...`

## 7. Reproducing the Symbolic Run {#sec:reproduce}

Both the complete Wolfram Language source ([`vigenere.wl`](vigenere.wl)) and the plaintext ([`rest_plain_text.txt`](rest_plain_text.txt)) live in this post bundle. Inside the `wlengine` container (binding `~/.WolframEngine` for the license and the bundle directory at `/work`), a single command reproduces every symbolic proof, exact rational index, modular solve, and SVG plot:

```bash
udocker run --nobanner \
  -v "$HOME/.WolframEngine:/home/wolframengine/.WolframEngine" \
  -v "$(pwd):/work" \
  wlengine /usr/local/Wolfram/WolframEngine/15.0/Executables/WolframKernel \
  -noprompt -script /work/vigenere.wl
```
