---
title: "Psychology and Neuroscience"
linkTitle: "Mind and Brain"
weight: 10
label: "ch:brain"
---

{{< newthought "Temporal-difference learning was invented" />}} to solve a computational problem, and only afterwards did it turn out to describe, with uncomfortable precision, what rabbits learn about tones and air puffs and what dopamine neurons in a monkey's midbrain do when juice arrives. Part II ended with actor–critic methods ({{< xref "ch:pg" "full" >}}), in which one TD error trains both a critic and an actor; Part III opens by finding that architecture, and that error, in animals. This chapter condenses Sutton and Barto's two chapters on psychology and neuroscience into one argument.{{< cite "sutton2018" >}} Its thread is a single equation, the TD error {{< eqref "eq:td-error" >}}, read three times: as a theory of *classical conditioning* that generalizes the Rescorla–Wagner model, as a theory of the *phasic activity of dopamine neurons*, and as the *reinforcement signal* of an actor–critic architecture spread over the striatum. Around this thread we place the rest of the correspondences: instrumental conditioning and the law of effect, eligibility traces and delayed reinforcement, cognitive maps and the split between habitual and goal-directed behavior, and a TD model of addiction. Our aim is to derive what the book shows by simulation: blocking, second-order conditioning, the backward migration of the TD error, and the unbounded values of Redish's addiction model all follow from short exact calculations.

The correspondences are not perfect, and both of the book's chapters insist on it. Reinforcement learning is an engineering theory of idealized agents, not a model of rats. Where the brain departs from the theory we say so, and the last section reports what has been learned since 2018, cautiously, because several of those questions are still open.

## Prediction and Control in Animal Learning {#sec:brain-prediction-control}

Psychologists distinguish two families of laboratory experiments, and they line up with the two halves of every reinforcement learning algorithm. In **classical** (or **Pavlovian**) **conditioning**{{< index "classical conditioning" >}} the experimenter delivers a biologically significant stimulus whatever the animal does: Pavlov's dog hears a metronome, and food follows. The innate trigger (food) is the *unconditioned stimulus* (US) and the innate response (salivation) the *unconditioned response* (UR); after a few pairings the formerly neutral metronome becomes a *conditioned stimulus* (CS) that elicits a *conditioned response* (CR) of its own. Nothing the animal does changes what happens next, so what it learns is a *prediction*: classical conditioning is policy evaluation. In **instrumental** (or **operant**) **conditioning**{{< index "instrumental conditioning" >}} the reinforcing stimulus is *contingent* on behavior: a cat escapes from a puzzle box by pulling a loop and gets the food outside. What the animal learns is a *policy*; instrumental conditioning is control.

The two experimental designs differ in *timing* as well. In *delay conditioning* the CS lasts until the US; in *trace conditioning* the CS ends and an empty *trace interval* separates it from the US. The interval from CS onset to US onset is the **interstimulus interval** (ISI). Learning depends strongly on the ISI: it is negligible when the US comes first or simultaneously, peaks at a short positive ISI, and decays for long ones. A model of conditioning that ignores time inside a trial cannot say anything about this.

The words need care.{{< sidenote >}}The book's comments on terminology (end of its Chapter 14) are worth reading in full. Three warnings matter here. *Reinforcement* in psychology means strengthening (and, by extension, weakening) of behavior, whatever caused it; *control* in psychology usually means control of the animal *by* the stimuli, the reverse of the engineer's sense; and Skinner's *negative reinforcement* (removal of an aversive stimulus that increases behavior) is not a negative reinforcement signal in our sense.{{< /sidenote >}} The split between prediction and control is a first approximation: Pavlovian responses are themselves actions (an eyeblink is a well-timed protective act, sometimes called *Pavlovian control*), and in most real experiments classical and instrumental learning run at once.

## Classical Conditioning and the Rescorla–Wagner Model {#sec:brain-classical}

Two experimental facts shaped every modern model of classical conditioning.

**Blocking**{{< index "blocking" >}} (Kamin, 1968–1969).{{< cite "kamin1969" >}} First train a tone A until it reliably predicts an air puff to a rabbit's eye. Then present a compound of the tone and a light, AX, followed by the same puff. Finally test the light X alone: the rabbit barely responds. A control group that sees only the AX phase learns about X normally. Pairing X with the US was not enough; the prior learning about A *blocked* learning about X. Temporal contiguity of CS and US is therefore not sufficient for conditioning.

**Higher-order conditioning**{{< index "higher-order conditioning" >}}. After the metronome predicts food, Pavlov's assistant showed a black square followed by the metronome, *never* by food; within ten trials the dog salivated to the square. The metronome acted as a US for the square: second-order conditioning. In instrumental settings the same phenomenon makes a stimulus that predicts reward a **conditioned reinforcer**{{< index "conditioned reinforcement" >}} (money is the human example). A conditioned reinforcer slowly loses its power during second-order trials, because those trials are also extinction trials for it; this is why higher-order conditioning is hard to demonstrate.

### The Rescorla–Wagner Model as an LMS Rule {#sec:brain-rw}

Rescorla and Wagner proposed that animals learn only when they are *surprised*.{{< cite "rescorla1972" >}} Each component CS$_i$ of a compound has an associative strength, the compound's aggregate strength is the *sum* of the components', and every present component moves by the same error: the asymptote the US can support minus the aggregate prediction. In the language of {{< xref "ch:vfa" "full" >}}, let a trial type $s$ be described by the binary feature vector $\mathbf{x}(s) \in \{0,1\}^d$, with $x_i(s) = 1$ if CS$_i$ is present.

{{< definition note="Rescorla–Wagner Model" label="def:brain-rw" >}}
With associative strengths $\mathbf{w} \in \mathbb{R}^d$, the **US prediction** of trial type $s$ is $\hat v(s, \mathbf{w}) = \mathbf{w}^\top\mathbf{x}(s)$. On trial $t$ (here $t$ counts *trials*, not time steps), with trial type $S_t$ and US magnitude $R_t$,

$$
\delta_t = R_t - \mathbf{w}_t^\top\mathbf{x}(S_t), \qquad
\mathbf{w}_{t+1} = \mathbf{w}_t + \alpha\,\delta_t\,\mathbf{x}(S_t). \label{eq:brain-rw}
$$
{{< /definition >}}

This is the **Rescorla–Wagner model**{{< index "Rescorla–Wagner model" >}}, and it is exactly the least-mean-square (LMS) or Widrow–Hoff rule{{< cite "widrow1960" >}} restricted to binary inputs, an identity first pointed out by Sutton and Barto in 1981.{{< cite "sutton1981" >}} (Rescorla and Wagner allowed a separate step size $\alpha_i\beta$ for each CS and US; we take a common $\alpha$ until it matters.) Only the strengths of components *present* on a trial change, because of the factor $\mathbf{x}(S_t)$. Being an LMS rule, its long-run behavior is governed by a linear system.

{{< proposition note="Expected Rescorla–Wagner Dynamics" label="prop:brain-rw-fixed" >}}
Let trial types be drawn independently from a fixed distribution, and write $\mathbf{A} = \mathbb{E}[\mathbf{x}(S)\mathbf{x}(S)^\top]$, $\mathbf{b} = \mathbb{E}[R\,\mathbf{x}(S)]$. The expected update is $\mathbb{E}[\mathbf{w}_{t+1} - \mathbf{w}_t \mid \mathbf{w}_t] = \alpha(\mathbf{b} - \mathbf{A}\mathbf{w}_t)$, whose fixed points are the solutions of the normal equations $\mathbf{A}\mathbf{w} = \mathbf{b}$, that is, the minimizers of $\mathbb{E}[(R - \mathbf{w}^\top\mathbf{x}(S))^2]$. If $\mathbf{A} \succ 0$ and $0 < \alpha < 2/\lambda_{\max}(\mathbf{A})$, the mean iteration converges to $\mathbf{w}^* = \mathbf{A}^{-1}\mathbf{b}$.
{{< /proposition >}}

{{< proof >}}
Take expectations of {{< eqref "eq:brain-rw" >}}: $\mathbb{E}[\delta_t\mathbf{x}(S_t) \mid \mathbf{w}_t] = \mathbb{E}[R\mathbf{x}] - \mathbb{E}[\mathbf{x}\mathbf{x}^\top]\mathbf{w}_t$. The gradient of $\frac{1}{2}\mathbb{E}[(R - \mathbf{w}^\top\mathbf{x})^2]$ is $\mathbf{A}\mathbf{w} - \mathbf{b}$, so the fixed points are its stationary points, minimizers because $\mathbf{A} \succeq 0$. The mean iteration is $\mathbf{w} \mapsto (\mathbf{I} - \alpha\mathbf{A})\mathbf{w} + \alpha\mathbf{b}$, a contraction in the eigenbasis of $\mathbf{A}$ when every eigenvalue of $\mathbf{I} - \alpha\mathbf{A}$ lies in $(-1, 1)$.
{{< /proof >}}

The animal, in this reading, is doing regression: it assigns to each cue the weight that best predicts the US *jointly* with the other cues present. Blocking is the regression fact that a redundant predictor receives no weight once the first one fits. The dynamics show exactly how this happens.

{{< proposition note="Blocking in the Rescorla–Wagner Model" label="prop:brain-blocking" >}}
Phase 1: $m$ trials with A alone, $\mathbf{x} = (1, 0)^\top$, starting from $\mathbf{w} = \mathbf{0}$. Phase 2: trials with the compound AX, $\mathbf{x} = (1, 1)^\top$, both with US magnitude $R$ and $0 < \alpha < 1$. Then (i) after phase 1, $w_A = R\bigl(1 - (1-\alpha)^m\bigr)$ and $w_X = 0$; (ii) during phase 2 the difference $w_A - w_X$ is invariant and the sum satisfies $(w_A + w_X) - R \mapsto (1 - 2\alpha)\bigl((w_A + w_X) - R\bigr)$; (iii) consequently

$$
w_X \to \frac{R}{2}\,(1 - \alpha)^m, \qquad w_A \to R - \frac{R}{2}\,(1-\alpha)^m. \label{eq:brain-blocking}
$$

Without pretraining ($m = 0$) the two cues share the prediction equally (*overshadowing*); with long pretraining ($m \to \infty$) X learns nothing (*blocking*).
{{< /proposition >}}

{{< proof >}}
(i) In phase 1, $w_A \mapsto w_A + \alpha(R - w_A)$, so $R - w_A$ shrinks by $1-\alpha$ per trial. (ii) In phase 2 both components receive the *same* increment $\alpha\delta$, so their difference is unchanged, and the sum receives $2\alpha\delta = 2\alpha(R - w_A - w_X)$. (iii) The sum converges to $R$ since $\lvert 1 - 2\alpha\rvert < 1$; solving $w_A + w_X = R$, $w_A - w_X = R(1 - (1-\alpha)^m)$ gives {{< eqref "eq:brain-blocking" >}}.
{{< /proof >}}

With unequal saliences $\alpha_A \neq \alpha_X$ the invariant becomes $w_A/\alpha_A - w_X/\alpha_X$, and the more salient cue takes the larger share, which is the Rescorla–Wagner account of overshadowing by a salient stimulus. The same arithmetic predicts *overexpectation* and *conditioned inhibition* ({{< xref "ex:brain-inhibition" "full" >}}), both observed in animals, which is why the model was so influential: a simple, mechanical error-correction rule accounted for results that seemed to require the animal to reason about redundancy.

### In Wolfram Language: Blocking {#sec:brain-wl-rw}

We verify the two phases symbolically: the single-cue learning curve, the invariant of phase 2, and the limit {{< eqref "eq:brain-blocking" >}}.

{{< marginnote >}}Phase 1 is a scalar linear recursion for $w_A$; `RSolve` returns the acquisition curve $R(1-(1-\alpha)^n)$.{{< /marginnote >}}

```js
const acq = await show`RSolve[{v[n + 1] == v[n] + \[Alpha] (R - v[n]), v[0] == 0}, v[n], n][[1, 1, 2]] // Simplify`
```

$$
w_A(n) = R-R (1-\alpha )^n
$$

{{< marginnote >}}One Rescorla–Wagner step {{< eqref "eq:brain-rw" >}} as a pure function of the strengths $\mathbf{w}$, the features $\mathbf{x}$ of the trial and the US magnitude $r$.{{< /marginnote >}}

```js
const rw = await show`Function[{w, x, r}, w + \[Alpha] (r - w . x) x]`
```

$$
\operatorname{RW} = \{w,x,r\}\mapsto w+\alpha  (r-w.x) x
$$

{{< marginnote >}}The step applied to symbolic strengths on a compound AX trial: both components receive the same increment $\alpha(R - w_A - w_X)$.{{< /marginnote >}}

```js
const rwAX = await show`${rw}[{Subscript[w, A], Subscript[w, X]}, {1, 1}, R]`
```

$$
\mathbf{w}' = \left\{w_A+\alpha  \left(R-w_A-w_X\right),\alpha  \left(R-w_A-w_X\right)+w_X\right\}
$$

{{< marginnote >}}The difference $w_A - w_X$ changes by $0$, and the sum's distance from $R$ is multiplied by $1 - 2\alpha$: both residuals vanish.{{< /marginnote >}}

```js
const blockInv = await show`Simplify[{${rwAX} . {1, -1} - (Subscript[w, A] - Subscript[w, X]), ${rwAX} . {1, 1} - R - (1 - 2 \[Alpha]) (Subscript[w, A] + Subscript[w, X] - R)}]`
```

$$
\bigl(\Delta(w_A - w_X),\; (w_A' + w_X' - R) - (1-2\alpha)(w_A + w_X - R)\bigr) = \{0,0\}
$$

{{< marginnote >}}At the end of phase 2 the sum is $R$ and the difference is what phase 1 left after $m$ trials; solving gives the blocked strength of X.{{< /marginnote >}}

```js
const blockLim = await show`Solve[{Subscript[w, A] + Subscript[w, X] == R, Subscript[w, A] - Subscript[w, X] == (${acq} /. n -> m)}, {Subscript[w, A], Subscript[w, X]}] // Simplify`
```

$$
(w_A, w_X) = \left\{\left\{w_A\to R-\frac{1}{2} R (1-\alpha )^m,w_X\to \frac{1}{2} R (1-\alpha )^m\right\}\right\}
$$

## The TD Model of Classical Conditioning {#sec:brain-td-model}

The Rescorla–Wagner model is a *trial-level* model: one step is one whole trial, so it cannot represent the ISI, the shape of the CR within a trial, or a CS that predicts another CS. Sutton and Barto's **TD model**{{< index "TD model of classical conditioning" >}} makes the model *real-time*:{{< cite "sutton1981,sutton1990" >}} $t$ now counts small time steps (say $10$ ms), each moment has a state $S_t$ with features $\mathbf{x}(S_t)$ describing how the stimuli are currently represented inside the animal, and the target of the prediction is no longer the US on this trial but the discounted sum of all future USs. Trials disappear from the theory; they are just fragments of a continuing stream of experience.

{{< thm kind="algorithm" note="TD Model of Classical Conditioning" label="alg:brain-td-model" >}}
**Parameters:** step size $\alpha > 0$, discount $\gamma \in [0, 1)$, trace decay $\lambda \in [0, 1]$; a stimulus representation $s \mapsto \mathbf{x}(s) \in \mathbb{R}^d$.
**Initialize:** $\mathbf{w} = \mathbf{0}$, $\mathbf{z} = \mathbf{0}$.
**At every time step** $t$, observe $\mathbf{x}(S_t)$, the US intensity $R_{t+1}$ and $\mathbf{x}(S_{t+1})$:

1. $\mathbf{z} \leftarrow \gamma\lambda\,\mathbf{z} + \mathbf{x}(S_t)$ (stimulus trace).
2. $\delta_t \leftarrow R_{t+1} + \gamma\,\mathbf{w}^\top\mathbf{x}(S_{t+1}) - \mathbf{w}^\top\mathbf{x}(S_t)$ (TD error).
3. $\mathbf{w} \leftarrow \mathbf{w} + \alpha\,\delta_t\,\mathbf{z}$.

The US prediction $\hat v(S_t, \mathbf{w}) = \mathbf{w}^\top\mathbf{x}(S_t)$ is taken as the strength of the CR at time $t$.
{{< /thm >}}

This is linear semi-gradient TD($\lambda$) with accumulating traces, {{< xref "alg:tr-td-lambda" "full" >}}, except that $R$ is the intensity of a US that need not be rewarding: the model predicts air puffs as readily as food. One special case connects it with the past. With $\gamma = 0$ the trace collapses to $\mathbf{z} = \mathbf{x}(S_t)$ (because $\gamma\lambda = 0$) and the error to $R_{t+1} - \hat v(S_t, \mathbf{w})$: the Rescorla–Wagner rule, applied at every time step instead of once per trial, with the target one step ahead. Eligibility traces in the model are Pavlov's *stimulus traces*, the persisting after-effect of a stimulus that lets a CS that has ended still be associated with a later US.

### Stimulus Representations {#sec:brain-representations}

The TD model deliberately leaves $\mathbf{x}$ open, because how the brain represents elapsed time since a stimulus is an empirical question. Three choices have been studied in depth.{{< cite "ludvig2008,ludvig2012" >}}

- The **complete serial compound**{{< index "complete serial compound" >}} (CSC): the onset of a CS starts a cascade of non-overlapping internal signals, one feature for each time step since onset, a tapped delay line. Every moment after the CS is a separate state, so with the CSC the TD model is *tabular* TD in time. Ludvig, Sutton and Kehoe call it a "useful fiction": unrealistic as neural hypothesis, but the cleanest view of what TD does.
- The **presence representation**: one feature per CS, equal to $1$ while the CS is on. No timing information at all.
- **Microstimuli**: each stimulus starts a slowly decaying memory trace and a family of overlapping bumps on that trace, later ones wider and lower. This sits between the two extremes in temporal generalization and is the most plausible of the three.

What the representation can express limits what can be predicted. With the CSC the asymptotic prediction rises exponentially, $\hat v = \gamma^{k}R$ at $k$ steps before the US ({{< xref "thm:brain-csc" "full" >}} below), peaking exactly at the US, like the well-timed eyeblink of a trained rabbit. With the presence representation one weight must serve the whole CS, and the compromise is a flat prediction whose level depends on the ISI.

{{< proposition note="The Presence Representation Cannot Time the US" label="prop:brain-presence" >}}
A single CS is on for $T \ge 1$ steps (times $0, \dots, T-1$) and the US of intensity $R$ arrives at its offset, at the step into time $T$; nothing else predicts anything, so the CS feature is $x_t = 1$ for $0 \le t < T$ and $0$ otherwise, and traces start at zero each trial. The TD($\lambda$) fixed point, the weight at which the update $\sum_t \delta_t z_t$ summed over a trial vanishes, is, with $\mu = \gamma\lambda$ and $Z_t = \sum_{j=0}^{t}\mu^j$,

$$
w^* = \frac{R\,Z_{T-1}}{Z_{T-1} + (1-\gamma)\sum_{t=0}^{T-2} Z_t}. \label{eq:brain-presence}
$$

For $\lambda = 0$ it is $w = R/\bigl(1 + (T-1)(1-\gamma)\bigr)$: the CR is flat during the CS, and it is weaker for longer ISIs. At the fixed point $\delta = (\gamma - 1)w < 0$ during the CS and $\delta = R - w > 0$ at the US. For $\lambda = 1$ it is $R(1-\gamma^T)/\bigl(T(1-\gamma)\bigr)$, the average of the Monte Carlo returns over the CS.
{{< /proposition >}}

{{< proof >}}
Within a trial, $\delta_t = \gamma w - w$ for $0 \le t \le T-2$, $\delta_{T-1} = R - w$, and the trace is $z_t = \sum_{j=0}^{t}(\gamma\lambda)^{t-j}$. So $z_t = Z_t$, and $\sum_{t=0}^{T-1}\delta_t z_t = (\gamma - 1)w\sum_{t=0}^{T-2}Z_t + (R - w)Z_{T-1} = 0$ is one linear equation for $w$, with solution {{< eqref "eq:brain-presence" >}}. At $\lambda = 0$ every $Z_t = 1$; at $\lambda = 1$, $(1-\gamma)Z_t = 1 - \gamma^{t+1}$, the denominator telescopes to $T$, and $w^* = R\,Z_{T-1}/T$, as the check below confirms.
{{< /proof >}}

Even with this crude representation, the TD model reproduces everything the Rescorla–Wagner model does (it is error-correcting) and more. Its predictions about *timing within a trial* follow from bootstrapping, and several were confirmed after the model made them.{{< sidenote >}}The book reproduces Sutton and Barto's 1990 simulations of four such effects. *Facilitation of remote associations*: filling the gap between a CS A and the US with a second CS B speeds and strengthens conditioning to A (Kehoe, 1982). *The Egger–Miller effect*: an earlier, overlapping CS A reduces conditioning to a CS B that is better placed in time. *Temporal primacy overrides blocking*: if the added CS starts *before* the pretrained one, it is not blocked and the pretrained CS loses strength, a prediction of the model confirmed by Kehoe, Schreurs and Graham (1987). *Second-order conditioning*, below.{{< /sidenote >}}{{< cite "kehoe1987" >}} The mechanism is visible in the TD error: $\gamma\hat v(S_{t+1}) - \hat v(S_t)$ enters $\delta_t$ on exactly the same footing as $R_{t+1}$. As far as learning is concerned, *a rise in prediction is indistinguishable from the arrival of a US*. An earlier stimulus is trained by the prediction of a later one, which is why temporal primacy wins and why second-order conditioning happens.

{{< proposition note="Second-Order Conditioning and Its Extinction" label="prop:brain-second-order" >}}
Let CS B have strength $b_0$ after first-order training, and run second-order trials: a brief A, then a brief B one step later, no US. Let each brief stimulus be one state with its own feature, so A and B have weights $a$ and $b$, and let the step out of B lead to an empty state; take $\lambda = 0$. With $a_0 = 0$, after $n$ trials

$$
b_n = b_0(1-\alpha)^n, \qquad a_n = \gamma\,b_0\,\alpha\, n\,(1-\alpha)^{n-1}. \label{eq:brain-second-order}
$$

The second-order strength $a_n$ rises, peaks near $n^* = -1/\log(1-\alpha)$ (for small $\alpha$ at about $\gamma b_0/e$), and then decays to zero together with $b_n$.
{{< /proposition >}}

{{< proof >}}
On each trial, A is updated first with $\delta = \gamma b_n - a_n$ and then B with $\delta = 0 - b_n$. So $b_{n+1} = (1-\alpha)b_n$ and $a_{n+1} = (1-\alpha)a_n + \alpha\gamma b_0(1-\alpha)^n$; the second recursion is solved by {{< eqref "eq:brain-second-order" >}}, as the check below confirms. Maximizing $n(1-\alpha)^{n-1}$ over real $n$ gives $n^*$, and as $\alpha \to 0$, $\alpha n^* \to 1$ and $(1-\alpha)^{n^*} \to e^{-1}$.
{{< /proof >}}

{{< fig src="images/reinforcement-learning/brain-second-order.svg" type="margin" label="fig:brain-second-order" alt="Two curves over 60 trials: the strength of the first-order cue B decays geometrically from 1 while the strength of the second-order cue A rises from zero to a peak near trial 10 and then decays" short="Second-order conditioning in the TD model" >}}Exact second-order learning curves {{< eqref "eq:brain-second-order" >}} with $b_0 = 1$, $\gamma = 0.95$, $\alpha = 0.1$: the secondary reinforcer B (gray) extinguishes while it trains A (color), so A's strength peaks and then fades.{{< /fig >}}

This rise and fall is what animal experiments show, and it is why higher-order conditioning needs occasional first-order "refresher" trials ({{< xref "fig:brain-second-order" "full" >}}). The Rescorla–Wagner model has no such mechanism: a cue never followed by a US can only lose strength.

### In Wolfram Language: Timing and Second-Order Conditioning {#sec:brain-wl-td-model}

Both propositions reduce to one linear equation and one linear recursion, solved here in closed form.

{{< marginnote >}}The presence-representation fixed point: the trial sum of $\delta_t z_t$, with $z_t = Z_t = (1-\mu^{t+1})/(1-\mu)$ and $\mu = \gamma\lambda$, set to zero and solved for the single weight $w$.{{< /marginnote >}}

```js
const presence = await show`Simplify[Solve[(\[Gamma] - 1) w Sum[(1 - \[Mu]^(t + 1))/(1 - \[Mu]), {t, 0, T - 2}] + (R - w) (1 - \[Mu]^T)/(1 - \[Mu]) == 0, w][[1, 1, 2]]]`
```

$$
w^* = \frac{R (-1+\mu ) \left(-1+\mu ^T\right)}{T (-1+\gamma ) (-1+\mu )-(\gamma -\mu ) \left(-1+\mu ^T\right)}
$$

{{< marginnote >}}The two ends of the $\lambda$ range, $\mu = 0$ and $\mu = \gamma$: TD(0) gives $R/(1+(T-1)(1-\gamma))$; TD(1) gives the average of the Monte Carlo returns $\gamma^{T-1-t}R$ over the CS.{{< /marginnote >}}

```js
const presenceEnds = await show`Simplify[{${presence} /. \[Mu] -> 0, ${presence} /. \[Mu] -> \[Gamma]}, T > 1]`
```

$$
\bigl(w^*_{\lambda=0},\ w^*_{\lambda=1}\bigr) = \left\{\frac{R}{T+\gamma -T \gamma },\frac{R \left(-1+\gamma ^T\right)}{T (-1+\gamma )}\right\}
$$

{{< marginnote >}}Second-order conditioning as a pair of coupled recursions for $a_n = w_A(n)$ and $b_n = w_B(n)$, solved exactly: B extinguishes geometrically while it drives A.{{< /marginnote >}}

```js
const second = await show`RSolve[{Subscript[w, A][n + 1] == Subscript[w, A][n] + \[Alpha] (\[Gamma] Subscript[w, B][n] - Subscript[w, A][n]), Subscript[w, B][n + 1] == (1 - \[Alpha]) Subscript[w, B][n], Subscript[w, A][0] == 0, Subscript[w, B][0] == Subscript[b, 0]}, {Subscript[w, A][n], Subscript[w, B][n]}, n] // FullSimplify`
```

$$
(a_n, b_n) = \left\{\left\{w_A(n)\to n (1-\alpha )^{-1+n} \alpha  \gamma  b_0,w_B(n)\to (1-\alpha )^n b_0\right\}\right\}
$$

## Instrumental Conditioning, Delay, and Cognitive Maps {#sec:brain-instrumental}

Thorndike placed hungry cats in puzzle boxes and timed their escapes, which fell over successive trials from minutes to seconds. He summarized such data in the **law of effect**{{< index "law of effect" >}}: responses followed by satisfaction are "stamped in", responses followed by discomfort "stamped out".{{< cite "thorndike1911" >}} In computational terms the law describes learning that is *selectional* (try alternatives, keep what works, unlike supervised learning) and *associative* (what works is tied to the situation, unlike natural selection), the two ingredients of every reinforcement learning algorithm since {{< xref "ch:bandits" "full" >}}. It combines search with memory. Several features of the book's formalism have direct counterparts. The cats explored only among their "instinctual impulses", like a state-dependent action set $\mathcal{A}(s)$; Skinner's **shaping**, reinforcing successive approximations of a target behavior, is the curriculum strategy that makes sparse-reward problems learnable; and an animal's *motivational state* (hunger, satiety) is part of the state on which the reward signal depends.

### Delayed Reinforcement {#sec:brain-delay}

The law of effect requires the present to act on the past: how can a reward strengthen a response emitted seconds or minutes before? This is Minsky's *credit-assignment problem*, and the theory of animal learning proposed the same two remedies reinforcement learning uses. The first is a *trace*. Hull postulated that every action leaves a decaying internal "molar stimulus trace" and derived from it a **goal gradient**, the decline of learning with the delay of reinforcement;{{< cite "hull1943" >}} eligibility traces ({{< xref "ch:traces" "full" >}}) are such traces. The second is *conditioned reinforcement*. Hull also argued that longer gradients arise because stimuli present during the delay become secondary reinforcers, passing reinforcement backwards step by step; experiments confirmed that learning tolerates long delays much better when the delay is filled with regular stimuli. A learned value function does exactly this: the critic of an actor–critic method ({{< xref "alg:pg-actor-critic" "full" >}}) delivers at every step a TD error that evaluates the last action long before primary reward arrives. Traces bridge short gaps, values bridge long ones, and both are needed.

### Cognitive Maps and Latent Learning {#sec:brain-maps}

In Blodgett's 1929 **latent learning**{{< index "latent learning" >}} experiment, rats explored a maze for several days with no food in it and showed little sign of learning; when food was then placed in the goal box they caught up almost at once with rats that had been rewarded all along.{{< cite "blodgett1929" >}} Tolman concluded that the unrewarded rats had built a **cognitive map**{{< index "cognitive map" >}} and used it as soon as there was a reason to.{{< cite "tolman1948" >}} In our terms, they learned an environment model without reward, by learning stimulus–stimulus (S–S′) and situation–action–situation (SA–S′) associations, which is supervised learning, and they planned with it when a reward model appeared. This is the model-based architecture of {{< xref "ch:planning" "full" >}}: model learning needs no reward, and planning converts a change in the reward model into a change of policy without new experience on the affected paths.

### Habitual and Goal-Directed Behavior {#sec:brain-habits}

Psychologists distinguish **habits**{{< index "habit" >}}, controlled by antecedent stimuli and executed more or less automatically, from **goal-directed behavior**{{< index "goal-directed behavior" >}}, controlled by knowledge of action–outcome relations and of the current value of outcomes. Daw, Niv and Dayan proposed that this is the distinction between model-free and model-based reinforcement learning.{{< cite "daw2005" >}} A model-free agent caches values $Q(s, a)$ or a policy, and to change them it must revisit the states and experience the consequences again. A model-based agent recomputes values from its model at decision time, so a changed reward propagates immediately.

**Outcome devaluation** is the decisive experiment. Adams and Dickinson trained rats to press a lever for sucrose pellets, then, with the lever removed, paired free pellets with nausea induced by lithium chloride.{{< cite "adams1981" >}} Back in the chamber, under extinction (lever present, no pellets), the poisoned rats pressed less *from the first minute*, although they had never experienced pressing followed by sickness. They must have chained "press → pellet" with "pellet → bad", a two-step model lookup. Adams then showed that rats *overtrained* on the lever (500 rewarded presses instead of 100) were insensitive to devaluation: extended practice turns goal-directed behavior into habit.{{< cite "adams1982" >}} Daw, Niv and Dayan explained the shift normatively: each system's recommendation comes with an uncertainty, and control goes to the more reliable one. Early on, the model chains short, quickly learned predictions and wins; with experience the cached values become accurate while planning keeps paying for model errors and for the pruning that makes it tractable, so the habit takes over.

## Reward, Reinforcement, Value, and Prediction Error {#sec:brain-signals}

Before looking for these quantities in the brain we must say precisely what each one is, because neural signals related to reward are found almost everywhere and are strongly correlated with one another.

- The **reward signal** $R_t$ defines the problem. It is a number inside the agent, not an object in the world, and there is probably no single neural "master" reward signal; $R_t$ abstracts the net effect of many systems that evaluate sensations and states.
- A **reinforcement signal**{{< index "reinforcement signal" >}} is the scalar that multiplies a vector in a learning rule to produce a parameter update: in $\mathbf{w} \leftarrow \mathbf{w} + \alpha\,\delta_t\,\mathbf{z}_t$ it is $\delta_t$. For REINFORCE without baseline it is the return itself; for most algorithms in this companion it is a TD error.
- A **value signal** is a prediction of future reward, $V(s)$ or $Q(s, a)$.
- A **reward prediction error**{{< index "reward prediction error" >}} (RPE) is a difference between received and expected reward. The TD error is a particular RPE, between successive *long-term* predictions.

The TD error carries both kinds of reinforcement at once,

$$
\delta_t = \underbrace{R_{t+1}}_{\text{primary}} + \underbrace{\gamma V(S_{t+1}) - V(S_t)}_{\text{conditioned}}, \label{eq:brain-delta-split}
$$

and it is "pure" conditioned reinforcement when $R_{t+1} = 0$, as in second-order conditioning. One indexing remark avoids confusion. The book's $\delta_t$ becomes available only at time $t+1$; in the neuroscience literature the signal emitted at time $t$ is our $\delta_{t-1} = R_t + \gamma V(S_t) - V(S_{t-1})$. With time steps of a few milliseconds the shift is immaterial, and below we simply attach each TD error to the moment it is computed.

## Dopamine and the Reward Prediction Error Hypothesis {#sec:brain-rpe}

Only a little neuroscience is needed. Neurons communicate through **synapses**: an action potential (spike) of the presynaptic neuron releases a neurotransmitter that excites or inhibits the postsynaptic neuron, with a strength, the synaptic *efficacy*, that can change with experience; synaptic efficacies play the role of weights. A **neuromodulator** is a transmitter with slower, broader effects, often altering plasticity rather than firing. A neuron's *phasic* activity is a brief burst or pause, its *tonic* activity a slowly varying level. **Dopamine**{{< index "dopamine" >}} is a neuromodulator made by neurons in two midbrain nuclei, the substantia nigra pars compacta (SNpc) and the ventral tegmental area (VTA). Their axons branch enormously, each making on the order of hundreds of thousands of synaptic contacts, many on the *medium spiny neurons* of the **striatum**{{< index "striatum" >}}, the input structure of the basal ganglia, which receives input from almost the whole cortex. There, a cortical axon contacts the tip of a dendritic spine while dopamine is released at its stem: presynaptic activity, postsynaptic activity and dopamine meet at one place. A system built this way can broadcast something like a scalar signal to a large part of the brain.

The traditional view, going back to Olds and Milner's discovery in 1954 that rats work relentlessly for electrical stimulation of certain brain sites, was that dopamine signals *reward*. Recordings by Wolfram Schultz's group in the late 1980s and 1990s told a different story. Monkeys received juice after a cue; dopamine neurons in SNpc and VTA showed three regularities.

1. Early in training, they burst when the juice arrived unpredicted.
2. As the cue came to predict the juice, the burst moved to the *cue* and disappeared from the fully predicted juice. When an instruction cue was added one second before the trigger cue, the response moved again, to the *earliest* reliable predictor.
3. When a predicted reward was withheld (the monkey pressed the wrong lever), firing dropped *below baseline* shortly after the time the reward was due, without any external event to mark that time.

Montague, Dayan and Sejnowski recognized the TD error in these data and stated the **reward prediction error hypothesis**{{< index "reward prediction error hypothesis" >}}: the phasic activity of dopamine neurons conveys TD errors to their targets.{{< cite "montague1996,schultz1997" >}} Because firing rates cannot be negative, the dopamine signal is modeled as $b_t + \delta_{t-1}$ with a background rate $b_t$, which leaves less room for negative errors (pauses) than for positive ones (bursts). Montague and colleagues used the CSC representation and an essentially tabular TD learner, and with these choices the correspondence can be derived exactly, for *every* trial, not only at the start and the end of learning.

### The TD Error Along a Trial, Exactly {#sec:brain-csc-theorem}

Idealize the monkey task as a prediction problem. The policy is fixed, a trial is an episode, and the CSC turns the time steps after the cue into a chain of states $s_0, s_1, \dots, s_K$ visited at times $0, \dots, K$; from $s_K$ the transition at time $K+1$ delivers reward $R$ and ends the trial. Before the cue the animal is in an inter-trial state whose value we fix at $0$, because the moment the cue appears is unpredictable (the *earliest reward-predicting state* is an unpredicted predictor). Index the states by their distance to the reward, $k = K - j$ for $s_j$, write $V_n(k)$ for the value after $n$ trials of tabular TD(0) ({{< xref "alg:td-td0" "full" >}}) from $V_0 \equiv 0$, and let $B_n \sim \operatorname{Binomial}(n, \alpha)$.

{{< theorem note="TD Errors under the Complete Serial Compound" label="thm:brain-csc" >}}
For $0 < \alpha \le 1$, $0 < \gamma \le 1$, every $n \ge 0$ and $0 \le k \le K$,

$$
V_n(k) = \gamma^{k}R\,\Pr\{B_n \ge k+1\}. \label{eq:brain-csc-values}
$$

In trial $n \ge 1$ the TD errors are: at the cue (entering $s_0$ from the inter-trial state), and on leaving the state at distance $k$,

$$
\delta^{\text{cue}}_n = \gamma^{K+1}R\,\Pr\{B_{n-1} \ge K+1\}, \qquad
\delta_n(k) = \gamma^{k}R\,\Pr\{B_{n-1} = k\}. \label{eq:brain-csc-deltas}
$$

Hence: (i) in the first trial $\delta = R$ at the reward and $0$ elsewhere; (ii) as $n \to \infty$, $V(k) \to \gamma^k R$, the error vanishes at the reward and everywhere inside the interval, and only $\delta^{\text{cue}} \to \gamma^{K+1}R$ remains; (iii) if the reward is omitted after learning, the error at the usual reward time is $-V(0) = -R$; (iv) during learning, the error is a bump located around distance $k \approx (n-1)\alpha$ from the reward, traveling back towards the cue at $\alpha$ states per trial.
{{< /theorem >}}

{{< proof >}}
In a trial the states are visited forward in time, and the update of $s_j$ uses the value of $s_{j+1}$, which has not yet been updated in that trial. So every TD error of trial $n$ uses the values $V_{n-1}$. With the convention $\gamma V_{n-1}(-1) := R$ (the "next value" of the last state is the reward),

$$
\begin{aligned}
\delta_n(k) &= \gamma V_{n-1}(k-1) - V_{n-1}(k), \\
V_n(k) &= (1-\alpha)V_{n-1}(k) + \alpha\gamma V_{n-1}(k-1).
\end{aligned}
$$

We prove {{< eqref "eq:brain-csc-values" >}} by induction on $n$; it holds at $n = 0$, since $\Pr\{B_0 \ge 1\} = 0$. Writing $B_n = B_{n-1} + \xi_n$ with an independent $\xi_n \sim \operatorname{Bernoulli}(\alpha)$, we have $\Pr\{B_n \ge k+1\} = (1-\alpha)\Pr\{B_{n-1} \ge k+1\} + \alpha\Pr\{B_{n-1} \ge k\}$. Multiplying by $\gamma^k R$, the right side becomes $(1-\alpha)V_{n-1}(k) + \alpha\gamma V_{n-1}(k-1)$ by the induction hypothesis (for $k = 0$, $\Pr\{B_{n-1} \ge 0\} = 1$ and the convention gives $\alpha R$), which is the update. For the errors, $\gamma V_{n-1}(k-1) - V_{n-1}(k) = \gamma^{k}R\bigl(\Pr\{B_{n-1} \ge k\} - \Pr\{B_{n-1} \ge k+1\}\bigr) = \gamma^k R\Pr\{B_{n-1} = k\}$, and at the cue the error is $\gamma V_{n-1}(K) - 0$. Claims (i)–(iii) follow by letting $n = 1$ and $n \to \infty$; (iv) is the location of the mode of the binomial.
{{< /proof >}}

The four regularities of Schultz's recordings are (i)–(iii) and the transfer from the later to the earlier cue, which is (ii) applied to a chain that starts earlier ({{< xref "fig:brain-td-error" "full" >}}). The theorem also says something less often stated: the discounted *mass* of the error is conserved,

$$
\gamma^{-(K+1)}\delta^{\text{cue}}_n + \sum_{k=0}^{K}\gamma^{-k}\delta_n(k) = R\Bigl(\Pr\{B_{n-1} \ge K+1\} + \Pr\{B_{n-1} \le K\}\Bigr) = R,
$$

so learning does not destroy the burst, it moves it. The *gradual* migration in (iv), however, is a prediction of TD(0) with the CSC that dopamine recordings do *not* show: responses to the cue grow while responses to the reward shrink, with no wave traveling through the delay. Pan, Schmidt, Wickens and Hyland pointed out that eligibility traces remove the wave: with $\lambda = 1$ every state is updated directly towards the return, and the intermediate errors are zero throughout learning ({{< xref "ex:brain-lambda-one" "full" >}}).{{< cite "pan2005" >}} The data thus favor TD($\lambda$) with long traces over TD(0), one of several places where neural data constrain the algorithm.

{{< fig src="images/reinforcement-learning/brain-td-error.svg" type="fullwidth" label="fig:brain-td-error" alt="Four stem plots of the TD error against time in a trial with the cue at time 0 and the reward at time 10. First trial: a single spike of height 1 at the reward. Trial 25: a low bump spread over the middle of the interval. After learning: a single spike of height about 0.82 at the cue. Reward omitted: a spike at the cue and a negative spike of minus 1 at the reward time" short="TD error along a trial: before, during and after learning, and with omitted reward" >}}The TD error along a trial of the CSC model, computed from the exact formulas {{< eqref "eq:brain-csc-deltas" >}} with $K + 1 = 10$ cue states, $R = 1$, $\gamma = 0.98$, $\alpha = 0.2$; the cue (CS) appears at time $0$ and the reward (US) at time $10$ (dashed lines). (a) First trial: the error is the unpredicted reward. (b) Trial 25: a binomial bump, centered about $24\alpha \approx 5$ steps before the reward, travels backwards through the delay. (c) After learning: the error has moved to the cue, $\gamma^{10}R \approx 0.82$, and the fully predicted reward produces none. (d) Reward omitted after learning: the burst at the cue remains and a dip of $-R$ appears at the time the reward was due.{{< /fig >}}

### In Wolfram Language: the TD Error/Dopamine Correspondence {#sec:brain-wl-csc}

We reproduce the theorem in two steps on a short trial with four cue states ($K = 3$): first the asymptotic values and the three iconic error profiles, then the exact intermediate trials against the binomial formula.

{{< marginnote >}}`delta` maps the values $v$ of the cue states (earliest first) and the reward $r$ delivered at the end to the TD errors along the trial: $\gamma v_1$ at cue onset, then $\gamma v_{t+1} - v_t$ on each transition, with $r$ in place of $\gamma v_{K+2}$ at the last one.{{< /marginnote >}}

```js
const delta = await show`Function[{v, r}, Prepend[Append[\[Gamma] Rest[v], r] - v, \[Gamma] First[v]]]`
```

$$
\operatorname{delta} = \{v,r\}\mapsto \text{Prepend}[\text{Append}[\gamma  \text{Rest}[v],r]-v,\gamma  \text{First}[v]]
$$

{{< marginnote >}}The asymptotic values solve the CSC Bellman equations $V(0) = R$, $V(k) = \gamma V(k-1)$, listed from the cue ($k = 3$) to the last state before the reward ($k = 0$).{{< /marginnote >}}

```js
const vstar = await show`Table[Subscript[v, k], {k, 3, 0, -1}] /. First[Solve[{Subscript[v, 0] == R, Subscript[v, 1] == \[Gamma] Subscript[v, 0], Subscript[v, 2] == \[Gamma] Subscript[v, 1], Subscript[v, 3] == \[Gamma] Subscript[v, 2]}, Table[Subscript[v, k], {k, 0, 3}]]]`
```

$$
V^* = \left\{R \gamma ^3,R \gamma ^2,R \gamma ,R\right\}
$$

{{< marginnote >}}The three iconic profiles: in the first trial the error is the unpredicted reward; after learning it has moved to the cue; and when the reward is omitted a dip of $-R$ appears at the time it was due.{{< /marginnote >}}

```js
const cscTable = await show`{${delta}[{0, 0, 0, 0}, R], ${delta}[${vstar}, R], ${delta}[${vstar}, 0]}`
```

$$
\begin{pmatrix} \delta_{\text{first trial}} \\ \delta_{\text{learned}} \\ \delta_{\text{omitted}} \end{pmatrix} = \left(
\begin{array}{ccccc}
 0 & 0 & 0 & 0 & R \\
 R \gamma ^4 & 0 & 0 & 0 & 0 \\
 R \gamma ^4 & 0 & 0 & 0 & -R \\
\end{array}
\right)
$$

{{< marginnote >}}One trial of tabular TD(0) moves each value by $\alpha$ times its own error; since the states are visited forward in time, every error uses the values of the previous trial.{{< /marginnote >}}

```js
const tdSweep = await show`Function[{v, r}, v + \[Alpha] (Append[\[Gamma] Rest[v], r] - v)]`
```

$$
\operatorname{sweep} = \{v,r\}\mapsto v+\alpha  (\text{Append}[\gamma  \text{Rest}[v],r]-v)
$$

{{< marginnote >}}The values after two trials from zero: only the last two states have learned anything yet.{{< /marginnote >}}

```js
const v2 = await show`Factor[Nest[${tdSweep}[#, R] &, {0, 0, 0, 0}, 2]]`
```

$$
V_2 = \left\{0,0,R \alpha ^2 \gamma ,-R (-2+\alpha ) \alpha \right\}
$$

{{< marginnote >}}The errors of trial 3 are binomial weights $(1-\alpha)^2$, $2\alpha(1-\alpha)$, $\alpha^2$ times $\gamma^k R$.{{< /marginnote >}}

```js
const third = await show`Factor[${delta}[${v2}, R]]`
```

$$
\delta_{\text{trial }3} = \left\{0,0,R \alpha ^2 \gamma ^2,-2 R (-1+\alpha ) \alpha  \gamma ,R (-1+\alpha )^2\right\}
$$

{{< marginnote >}}The closed form {{< eqref "eq:brain-csc-deltas" >}} of the error of trial $n$ on leaving the state at distance $k$ from the reward.{{< /marginnote >}}

```js
const waveIn = await show`Function[{n, k}, R \[Gamma]^k Binomial[n - 1, k] \[Alpha]^k (1 - \[Alpha])^(n - 1 - k)]`
```

$$
\delta_n(k) = \{n,k\}\mapsto R \gamma ^k \binom{n-1}{k} \alpha ^k (1-\alpha )^{n-1-k}
$$

{{< marginnote >}}And at the cue, for $K = 3$: the probability that more than $3$ of the $n - 1$ earlier trials moved the bump one state further.{{< /marginnote >}}

```js
const waveCue = await show`Function[n, R \[Gamma]^4 Sum[Binomial[n - 1, j] \[Alpha]^j (1 - \[Alpha])^(n - 1 - j), {j, 4, n - 1}]]`
```

$$
\delta^{\text{cue}}_n = n\mapsto R \gamma ^4 \sum _{j=4}^{n-1} \binom{n-1}{j} \alpha ^j (1-\alpha )^{n-1-j}
$$

{{< marginnote >}}The simulated errors of trials $1$ to $8$, minus the closed form, for symbolic $\alpha$, $\gamma$, $R$: every difference expands to $0$.{{< /marginnote >}}

```js
const waveCheck = await show`Union[Flatten[Table[Expand[${delta}[Nest[${tdSweep}[#, R] &, {0, 0, 0, 0}, n - 1], R] - Prepend[Table[${waveIn}[n, k], {k, 3, 0, -1}], ${waveCue}[n]]], {n, 1, 8}]]]`
```

$$
\Bigl\{\delta^{\text{simulated}}_n - \delta^{\text{binomial}}_n\Bigr\}_{n=1}^{8} = \{0\}
$$

### Where the Hypothesis Strains, and How It Was Tested {#sec:brain-rpe-limits}

Not every dopamine neuron behaves like this, and the fit depends on the representation. The best-known discrepancy concerns a reward delivered *earlier* than expected: dopamine neurons burst at the early reward, as TD predicts, but do not pause at the usual time, whereas TD with the CSC predicts a dip there, because the clock started by the cue keeps running ({{< xref "ex:brain-early" "full" >}}).{{< cite "hollerman1998" >}} Representations in which a reward resets the cascade, microstimuli, or belief states over hidden task states computed by sensory cortex repair this and other timing details.{{< cite "ludvig2008,daw2006" >}} None of these refinements touches the core claim that phasic dopamine activity behaves like a TD error. A more radical alternative should be mentioned as well: it has been argued that dopamine signals RPEs but not specifically *TD* errors, citing, among other things, how rarely conditioning beyond the second order is observed.

Correlation is not causation, and the decisive tests are recent. Optogenetics makes it possible to excite or silence genetically identified neurons with light on a millisecond scale. Phasic (but not tonic) optogenetic activation of dopamine neurons suffices to condition a place preference in mice.{{< cite "tsai2009" >}} Steinberg and colleagues then used the two paradigms where the theory says learning *requires* a prediction error.{{< cite "steinberg2013" >}} In a blocking design, they activated dopamine neurons at the moment of the fully predicted reward on compound trials; the added cue, normally blocked, was learned. In extinction, they activated the neurons when the expected reward was omitted, replacing the natural pause by a burst, and reward seeking declined more slowly. An artificial positive $\delta$ produced exactly the learning a real one would. These experiments show that phasic dopamine *acts as* a reinforcement signal; they do not by themselves show that it is computed as a TD error.

## Actor and Critic in the Striatum {#sec:brain-actor-critic}

If dopamine broadcasts $\delta$, which algorithm uses it? Actor–critic methods ({{< xref "ch:pg" "full" >}}) are attractive candidates for two reasons. They have two components, and the striatum has two major divisions: the **ventral striatum**, implicated in assigning value, and the **dorsal striatum**, implicated in action selection. And in actor–critic methods the *same* $\delta$ trains both components, while dopamine axons reach both divisions. The hypothesis, made precise by Takahashi, Schoenbaum and Niv, places the critic's value learning in the ventral striatum and the actor in the dorsal striatum; the ventral striatum sends value information to VTA and SNpc, where dopamine neurons combine it with reward information into $\delta$.{{< cite "takahashi2008" >}} Imaging in humans pointed the same way: in an instrumental task the dorsal striatum showed prediction-error activity linked to action selection, while the ventral striatum showed it in both instrumental and Pavlovian versions.{{< cite "odoherty2004" >}} A consequence of this picture is that $R_t$ is not any single neural signal: it is the net reward information converging on dopamine neurons from many areas.

The neural reading is cleanest for the network actor–critic of Barto, Sutton and Anderson,{{< cite "barto1983" >}} which we write in the notation of {{< xref "alg:pg-actor-critic" "full" >}}. Cortical features $\mathbf{x}(S_t)$ reach a single linear critic unit and $k$ stochastic actor units through modifiable synapses.

{{< thm kind="algorithm" note="Neural Actor–Critic with Two- and Three-Factor Rules" label="alg:brain-neural-ac" >}}
**Parameters:** $\alpha^{\mathbf{w}}, \alpha^{\boldsymbol\theta} > 0$, $\gamma \in [0,1)$, $\lambda^{\mathbf{w}}, \lambda^{\boldsymbol\theta} \in [0,1]$.
**Units:** critic $\hat v(s, \mathbf{w}) = \mathbf{w}^\top\mathbf{x}(s)$; actor units $j = 1, \dots, k$, each a Bernoulli-logistic unit that fires ($A_{j} = 1$) with probability $\pi_j(1 \mid s) = \sigma(\boldsymbol\theta_j^\top\mathbf{x}(s))$, $\sigma(u) = 1/(1 + e^{-u})$.
**Initialize** $\mathbf{w}, \boldsymbol\theta_j$, and traces $\mathbf{z}^{\mathbf{w}} = \mathbf{z}^{\boldsymbol\theta}_j = \mathbf{0}$. **Each step**, in state $S_t$:

1. Each actor unit fires, $A_{j,t} \sim \operatorname{Bernoulli}\bigl(\sigma(\boldsymbol\theta_j^\top\mathbf{x}(S_t))\bigr)$; the collective action is executed, and $R_{t+1}, S_{t+1}$ are observed.
2. Dopamine: $\delta_t = R_{t+1} + \gamma\hat v(S_{t+1}, \mathbf{w}) - \hat v(S_t, \mathbf{w})$.
3. Critic synapses (non-contingent trace): $\mathbf{z}^{\mathbf{w}} \leftarrow \gamma\lambda^{\mathbf{w}}\mathbf{z}^{\mathbf{w}} + \mathbf{x}(S_t)$, then $\mathbf{w} \leftarrow \mathbf{w} + \alpha^{\mathbf{w}}\delta_t\,\mathbf{z}^{\mathbf{w}}$.
4. Actor synapses (contingent trace): $\mathbf{z}^{\boldsymbol\theta}_j \leftarrow \gamma\lambda^{\boldsymbol\theta}\mathbf{z}^{\boldsymbol\theta}_j + \bigl(A_{j,t} - \sigma(\boldsymbol\theta_j^\top\mathbf{x}(S_t))\bigr)\mathbf{x}(S_t)$, then $\boldsymbol\theta_j \leftarrow \boldsymbol\theta_j + \alpha^{\boldsymbol\theta}\delta_t\,\mathbf{z}^{\boldsymbol\theta}_j$.
{{< /thm >}}

The actor's trace is a trace of $\nabla\ln\pi_j(A_{j,t} \mid S_t)$, which for a logistic unit is $(A_{j,t} - \pi_j(1 \mid S_t))\,\mathbf{x}(S_t)$ (checked below). The *only* difference between the two learning rules is in the eligibility traces, and it is the difference between prediction and control.

- The critic's trace depends only on *presynaptic* activity $x_i$: a **non-contingent eligibility trace**{{< index "eligibility trace!non-contingent" >}}. Its update is a *two-factor* rule (presynaptic activity × dopamine), the TD model of classical conditioning in neural form. The critic works to drive $\delta$ to zero.
- The actor's trace depends on presynaptic activity *and* on whether the postsynaptic unit fired: a **contingent eligibility trace**{{< index "eligibility trace!contingent" >}}. Its update is a **three-factor learning rule**{{< index "three-factor learning rule" >}} (presynaptic × postsynaptic × dopamine), a law of effect for a single synapse. The actor works to make $\delta$ large.

Is there such plasticity in the striatum? Hebb's postulate is two-factor (pre × post). *Spike-timing-dependent plasticity* (STDP) makes it causal: a synapse strengthens when its input spike shortly precedes a postsynaptic spike, and weakens in the reverse order, which is the "presynaptic activity contributed to the output" condition of a contingent trace. In *reward-modulated* STDP the change also needs a neuromodulator to arrive within a window after the pairing. At corticostriatal synapses, Yagishita and colleagues found that dopamine enlarged dendritic spines of striatal neurons only when it arrived within a window of roughly $0.3$ to $2$ seconds after the glutamatergic (cortical) input, and identified a molecular mechanism for the window.{{< cite "yagishita2014" >}} That is a contingent eligibility trace with a lifetime of about a second.{{< sidenote >}}**Beyond Sutton and Barto (2018).** Gerstner, Lehmann, Liakoni, Corneil and Brea (2018) review four experiments, in striatum, cortex and hippocampus, that support synaptic eligibility traces lasting seconds combined with a third factor (reward, surprise or novelty, carried by a neuromodulator), and they connect them with the "neoHebbian" three-factor rules of theory. They also stress the time-scale problem the traces solve: spikes take milliseconds, behavior takes seconds.{{< /sidenote >}}{{< cite "gerstner2018" >}}

### In Wolfram Language: the Contingent Trace {#sec:brain-wl-eligibility}

{{< marginnote >}}Gradient of $\ln\pi$ for a logistic unit, for both outputs: $(1-\sigma)\mathbf{x}$ if it fired and $-\sigma\mathbf{x}$ if it did not, that is, $(a - \sigma)\mathbf{x}$.{{< /marginnote >}}

```js
const elig = await show`Simplify[{D[Log[LogisticSigmoid[\[Theta] x]], \[Theta]], D[Log[1 - LogisticSigmoid[\[Theta] x]], \[Theta]]} - {(1 - LogisticSigmoid[\[Theta] x]) x, (0 - LogisticSigmoid[\[Theta] x]) x}]`
```

$$
\nabla_\theta\ln\pi(a \mid x) - (a - \sigma(\theta x))\,x\ \text{for } a = 1, 0: \quad \{0,0\}
$$

## Hedonistic Neurons and Collective Reinforcement Learning {#sec:brain-collective}

The term *eligibility* and the actor's learning rule come from Klopf's **hedonistic neuron**{{< index "hedonistic neuron" >}} hypothesis: each neuron is itself a reinforcement learning agent, which adjusts its synapses to increase rewarding input and decrease punishing input that follow its own spikes.{{< cite "klopf1982" >}} A synapse that contributed to a spike becomes *eligible*, and a later reinforcing signal changes it only while it remains eligible. Klopf imagined the trace as a histogram of the delays of the feedback loops a neuron is embedded in; the geometric traces of {{< xref "ch:traces" "full" >}} are a simplified placeholder for that idea. The hypothesis is less strange than it sounds. *E. coli* finds food by *run and twiddle*: keep swimming while things improve, tumble into a random new direction when they get worse, a trial-and-error strategy of a single cell with a short memory.

If dopamine reaches the synapses of millions of actor-like striatal neurons with the same $\delta$, the striatum is a **team**{{< index "team problem" >}}: many agents, one common reinforcement signal that evaluates their *collective* action. Each unit sees the others only as part of its environment, cannot observe their actions, and finds its own influence on the reward buried in their noise. That such a team can learn at all rests on a short theorem of Williams.{{< cite "williams1992" >}}

{{< proposition note="A Team of REINFORCE Units Follows the Team Gradient" label="prop:brain-team" >}}
Let units $j = 1, \dots, k$ fire independently given the input $\mathbf{x}$, unit $j$ with probability $\sigma(\boldsymbol\theta_j^\top\mathbf{x})$, and let the common reward $R$ depend on the joint action $\mathbf{A}$ (and possibly on $\mathbf{x}$ and noise). Then for each $j$

$$
\mathbb{E}\bigl[R\,(A_j - \sigma(\boldsymbol\theta_j^\top\mathbf{x}))\,\mathbf{x} \bigm| \mathbf{x}\bigr] = \nabla_{\boldsymbol\theta_j}\,\mathbb{E}[R \mid \mathbf{x}], \label{eq:brain-team}
$$

so the local, contingent updates of all units together form an unbiased estimate of the gradient of the team's expected reward. A non-contingent rule $\Delta\boldsymbol\theta_j \propto R\,\mathbf{x}$ has expectation $\mathbb{E}[R \mid \mathbf{x}]\,\mathbf{x}$, which carries no information about how unit $j$ affects $R$.
{{< /proposition >}}

{{< proof >}}
The joint policy factorizes, $\pi(\mathbf{a} \mid \mathbf{x}) = \prod_i \pi_i(a_i \mid \mathbf{x})$, so $\nabla_{\boldsymbol\theta_j}\ln\pi(\mathbf{a} \mid \mathbf{x}) = \nabla_{\boldsymbol\theta_j}\ln\pi_j(a_j \mid \mathbf{x}) = (a_j - \sigma(\boldsymbol\theta_j^\top\mathbf{x}))\mathbf{x}$. The score-function identity of {{< xref "alg:pg-reinforce" "full" >}}, $\nabla\mathbb{E}[R] = \mathbb{E}[R\,\nabla\ln\pi(\mathbf{A})]$, gives {{< eqref "eq:brain-team" >}}. In the non-contingent rule $\mathbf{x}$ is constant under the conditioning, so its expectation is $\mathbb{E}[R \mid \mathbf{x}]\,\mathbf{x}$.
{{< /proof >}}

Two requirements emerge, matching the book's discussion: the units must use *contingent* traces, which remember their own action, and they must *vary* their actions, since a deterministic team cannot explore its collective action space. Williams also showed that the result extends to multilayer networks of such units with the reward broadcast to all of them; the team then performs gradient ascent like backpropagation but without a backward pass, far slower in practice but much easier to imagine in neural tissue. A population of *critic*-like units, by contrast, is not a team at all: with non-contingent traces they would all learn to predict the same quantity.

{{< marginnote >}}A two-unit team with logistic units and input $x = 1$: the probability of the joint action $(a_1, a_2)$, using $1 - \sigma(\theta) = \sigma(-\theta)$.{{< /marginnote >}}

```js
const teamPr = await show`Function[{a1, a2}, LogisticSigmoid[(2 a1 - 1) Subscript[\[Theta], 1]] LogisticSigmoid[(2 a2 - 1) Subscript[\[Theta], 2]]]`
```

$$
\pi = \{\text{a1},\text{a2}\}\mapsto \sigma \left((2 \text{a1}-1) \theta _1\right) \sigma \left((2 \text{a2}-1) \theta _2\right)
$$

{{< marginnote >}}The team's expected reward $J$ for an arbitrary reward table $r_{a_1a_2}$, with $\sigma(\pm\theta_i)$ the probability that unit $i$ fires or stays silent.{{< /marginnote >}}

```js
const teamJ = await show`Sum[${teamPr}[a1, a2] Subscript[r, a1, a2], {a1, 0, 1}, {a2, 0, 1}]`
```

$$
\begin{aligned}
J = {} & \sigma \left(-\theta _1\right) \sigma \left(-\theta _2\right) r_{0,0}+\sigma \left(-\theta _1\right) \sigma \left(\theta _2\right) r_{0,1} \\ &\qquad +\sigma \left(\theta _1\right) \sigma \left(-\theta _2\right) r_{1,0}+\sigma \left(\theta _1\right) \sigma \left(\theta _2\right) r_{1,1}
\end{aligned}
$$

{{< marginnote >}}The expected contingent update of unit 1 minus $\partial J/\partial\theta_1$ is $0$, while the expected non-contingent update is $J$ itself.{{< /marginnote >}}

```js
const team = await show`FullSimplify[{Sum[${teamPr}[a1, a2] Subscript[r, a1, a2] (a1 - LogisticSigmoid[Subscript[\[Theta], 1]]), {a1, 0, 1}, {a2, 0, 1}] - D[${teamJ}, Subscript[\[Theta], 1]], Sum[${teamPr}[a1, a2] Subscript[r, a1, a2], {a1, 0, 1}, {a2, 0, 1}] - ${teamJ}}]`
```

$$
\Bigl(\mathbb{E}[R(A_1 - \sigma(\theta_1))] - \tfrac{\partial J}{\partial\theta_1},\ \mathbb{E}[R] - J\Bigr) = \{0,0\}
$$

## Model-Based Control in the Brain {#sec:brain-model-based}

Basic actor–critic is model-free, so the hypothesis above concerns habits. Lesion and inactivation studies in rats refine it: inactivating the *dorsolateral* striatum impairs habits and leaves behavior goal-directed, while inactivating the *dorsomedial* striatum does the opposite, so the dorsal striatum is not one actor but at least two systems. The orbitofrontal cortex carries signals of the subjective value of outcomes and may hold the reward part of a model. The hippocampus, long known as necessary for flexible spatial navigation (Tolman's maps), provides the most direct evidence of *planning*: when a rat pauses at a choice point, decoded hippocampal activity sweeps *forward* along the possible paths,{{< cite "johnson2007" >}} and sequences generated before a run depict the path the rat then takes to a remembered goal.{{< cite "pfeiffer2013" >}} This looks like decision-time planning with a transition model, a rollout, rather than background planning in the style of Dyna ({{< xref "alg:plan-dynaq" "full" >}}), although nothing rules out both.

The clean separation suggested by these results does not survive closer inspection. In a two-step task designed to separate the two systems, human choices *and* striatal prediction-error signals reflected a mixture of model-free and model-based evaluation.{{< cite "daw2011" >}} As Doll, Simon and Daw put it, "model-based influences appear ubiquitous more or less wherever the brain processes reward information," including the dopamine signal itself.{{< cite "doll2012" >}} Intermediate algorithms, cached in some respects and computed in others, are therefore of special interest; the successor representation in {{< xref "sec:brain-beyond" "full" >}} is the leading example.

## Addiction as TD Learning Gone Awry {#sec:brain-addiction}

Many drugs of abuse, cocaine among them, raise dopamine levels pharmacologically. If dopamine is $\delta$, a drug injects an error that the value function *cannot predict away*. Redish turned this into a model:{{< cite "redish2004" >}} on transitions into a state $s'$ where the drug acts, with a pharmacological surge $D(s') > 0$,

$$
\delta_t = \max\bigl\{R_{t+1} + \gamma V(S_{t+1}) - V(S_t) + D(S_{t+1}),\; D(S_{t+1})\bigr\}, \label{eq:brain-redish}
$$

and the ordinary TD error elsewhere. For a natural reward the error is driven to zero by learning; for the drug it never falls below $D$.{{< sidenote >}}Redish's equation is written in a semi-Markov form with a delay-dependent discount $\gamma^{d}$; the one-step form {{< eqref "eq:brain-redish" >}} keeps its essential feature, the floor $D$. He notes himself that biological compensation would bound values in reality.{{< /sidenote >}}

{{< proposition note="No Finite Values for Drug-Predicting States" label="prop:brain-redish" >}}
In tabular TD(0) with constant $\alpha > 0$, let $s$ be a state visited infinitely often from which every transition leads to a state $s'$ with $D(s') \ge D > 0$ (the state in which the drug is taken). Then $V(s) \to \infty$. Equivalently, the fixed-point condition $\delta = 0$ has no solution in $V(s)$, while for a natural reward ($D \equiv 0$, ordinary $\delta$) it has the unique solution $V(s) = R + \gamma V(s')$.
{{< /proposition >}}

{{< proof >}}
By {{< eqref "eq:brain-redish" >}}, $\delta \ge D(s') \ge D > 0$ whatever the values, so every visit increases $V(s)$ by at least $\alpha D$, and $V(s)$ changes only on visits to $s$; after $n$ visits $V(s) \ge V_0(s) + n\alpha D$. A fixed point would need $\delta = 0 < D$.
{{< /proof >}}

The hypothesis that *every* transition out of $s$ carries the drug matters. If the drug follows $s$ only with probability $p < 1$, and otherwise the agent receives $R$ and moves to $s''$, then once $V(s)$ is large the drug transitions contribute an error of exactly $D$, while the others contribute $R + \gamma V(s'') - V(s)$, more and more negative. The expected update $pD + (1-p)\bigl(R + \gamma V(s'') - V(s)\bigr)$ vanishes at the finite value $V(s) = R + \gamma V(s'') + pD/(1-p)$: the drug inflates the value without making it infinite.

Bootstrapping then propagates the unbounded value backwards to every cue and action leading to the drug, and the drug option comes to dominate a fixed natural alternative, at a rate that depends on how large the alternative is, as in choice experiments; the model also predicts that drug seeking becomes *less sensitive to cost* with experience. It made a sharp prediction as well: since the drug always produces a positive error, cues added to a drug-predicting cue should *not* be blocked. The prediction failed: in rats self-administering cocaine, pretraining with a tone blocked conditioning to an added light.{{< cite "panlilio2007" >}}{{< sidenote >}}**Beyond Sutton and Barto (2018).** The book presents Redish's model without this test. Panlilio, Thorndike and Schindler (2007) ran the blocking experiment with cocaine as reinforcer and found ordinary blocking, contrary to the model; drug reinforcers seem to obey most of the standard laws of conditioning.{{< /sidenote >}} The model is best read as Sutton and Barto present it: one possible piece of a complex disorder, and an illustration of how RL theory feeds the young field of *computational psychiatry*.

{{< marginnote >}}The fixed-point equations side by side: for a natural reward $\delta = 0$ has the unique solution $V(s) = R + \gamma V(s')$; with a drug surge $D > 0$, $\delta = 0$ has no real solution at all.{{< /marginnote >}}

```js
const redish = await show`{Solve[R + \[Gamma] Subscript[v, 2] - Subscript[v, 1] == 0, Subscript[v, 1]], Reduce[Max[R + \[Gamma] Subscript[v, 2] - Subscript[v, 1] + d, d] == 0 && d > 0, Subscript[v, 1], Reals]}`
```

$$
\bigl(\delta = 0 \text{ without drug},\ \delta = 0 \text{ with } D > 0\bigr): \quad \left\{\left\{\left\{v_1\to R+\gamma  v_2\right\}\right\},\text{False}\right\}
$$

## Beyond the Book: Distributions, Predictive Maps, and Ramps {#sec:brain-beyond}

Three lines of work since the book's preparation have sharpened the dopamine–TD correspondence; each also complicates it.

### A Distributional Code in Dopamine Neurons {#sec:brain-distributional}

TD learning estimates a *mean*. Distributional RL ({{< xref "sec:front-distributional" "full" >}}) learns the whole distribution of the return, and one of its simplest forms needs only a small change to the TD rule: give a family of predictors $V_i$ different step sizes $\alpha_i^+$ and $\alpha_i^-$ for positive and negative errors.{{< cite "bellemare2017" >}}{{< sidenote >}}**Beyond Sutton and Barto (2018).** Distributional RL (Bellemare, Dabney and Munos, ICML 2017) appeared as the book went to press, which mentions it only in a bibliographical remark on auxiliary tasks. Dabney et al. (*Nature*, 2020) proposed that dopamine neurons implement its expectile form and tested the predictions in mouse VTA.{{< /sidenote >}}

{{< proposition note="Asymmetric TD Learns Expectiles" label="prop:brain-expectile" >}}
For a one-step prediction of a random reward $R$ with update $V \leftarrow V + \alpha^+\delta$ if $\delta = R - V > 0$ and $V \leftarrow V + \alpha^-\delta$ otherwise, the expected update vanishes exactly when

$$
\tau\,\mathbb{E}[(R - V)^+] = (1 - \tau)\,\mathbb{E}[(V - R)^+], \qquad \tau = \frac{\alpha^+}{\alpha^+ + \alpha^-}, \label{eq:brain-expectile}
$$

that is, when $V$ is the $\tau$-**expectile**{{< index "expectile" >}} of $R$. For $\tau = \frac12$ this is the mean; larger $\tau$ (an "optimistic" cell) gives larger $V$.
{{< /proposition >}}

{{< proof >}}
The expected update is $\alpha^+\mathbb{E}[(R-V)^+] - \alpha^-\mathbb{E}[(V-R)^+]$; divide by $\alpha^+ + \alpha^-$. The left side of {{< eqref "eq:brain-expectile" >}} decreases and the right side increases in $V$, so the solution is unique, and it equals $\mathbb{E}[R]$ when $\tau = \frac12$.
{{< /proof >}}

The theory predicts that dopamine neurons differ in their asymmetry and that each neuron's *reversal point*, the reward magnitude at which its response changes sign, is its expectile: cells that amplify positive errors relative to negative ones should reverse at larger rewards. Dabney and colleagues recorded 40 optogenetically identified dopamine neurons in mouse VTA while rewards of seven magnitudes (from $0.1$ to $20\ \mu$L) were delivered at random.{{< cite "dabney2020" >}} Reversal points were diverse and correlated with the asymmetry $\tau$, estimated on separate halves of the data to avoid circularity; treating the population's reversal points as expectiles, they decoded a reward distribution that recovered the multiple modes of the true one, which a classical single-mean TD model cannot do. The population, not the single neuron, would then carry the code.

{{< marginnote >}}A two-point reward, $1$ with probability $p$ and $0$ otherwise: the asymmetric fixed point is $\tau p/(\tau p + (1-\tau)(1-p))$, which is the mean $p$ only when $\tau = \frac12$.{{< /marginnote >}}

```js
const expectile = await show`With[{sol = Solve[\[Tau] p (1 - V) == (1 - \[Tau]) (1 - p) V, V][[1, 1, 2]]}, {sol, Simplify[sol /. \[Tau] -> 1/2]}]`
```

$$
\bigl(V_\tau,\ V_{1/2}\bigr) = \left\{\frac{p \tau }{1-p-\tau +2 p \tau },p\right\}
$$

A related result extends the idea from reward magnitude to time: dopamine neurons in mice were found to carry RPEs with a *diversity of discount factors*, so that the population could represent when, not only how much, reward is expected.{{< cite "masset2025" >}}{{< sidenote >}}**Beyond Sutton and Barto (2018).** Masset, Tano, Kim, Malik, Pouget and Uchida (*Nature*, 2025) report multi-timescale reinforcement learning in mouse dopamine neurons, with heterogeneous discount time constants across neurons, and argue for its computational benefits.{{< /sidenote >}}

### The Successor Representation and the Hippocampus {#sec:brain-sr}

Between caching values (model-free) and recomputing them from a one-step model (model-based) lies the **successor representation**{{< index "successor representation" >}} (SR) of Dayan.{{< cite "dayan1993" >}} For a fixed policy with transition matrix $\mathbf{P}_\pi$, cache the expected discounted future occupancy of every state,

$$
\mathbf{M} = \sum_{t=0}^{\infty}\gamma^t\mathbf{P}_\pi^t = (\mathbf{I} - \gamma\mathbf{P}_\pi)^{-1}, \qquad \mathbf{v}_\pi = \mathbf{M}\,\mathbf{r}_\pi. \label{eq:brain-sr}
$$

$\mathbf{M}$ can itself be learned by TD, row by row, with a vector of "state occupancy" targets in place of rewards. When rewards change, $\mathbf{v}_\pi$ is recomputed by one matrix–vector product, as in model-based control; when *transitions* change, $\mathbf{M}$ must be relearned from experience, as in model-free control. Stachenfeld, Botvinick and Gershman proposed that hippocampal place cells encode rows of $\mathbf{M}$, a *predictive* map, which explains why place fields skew backwards along habitual paths, cluster near rewards and depend on the policy, and that entorhinal grid cells encode a low-dimensional eigenvector basis of it.{{< cite "stachenfeld2017" >}} In humans, Momennejad and colleagues found the asymmetry the SR predicts: people adapted better to changed rewards than to changed transitions.{{< cite "momennejad2017" >}}{{< sidenote >}}**Beyond Sutton and Barto (2018).** The SR is older (Dayan, 1993) but absent from the book. Its revival as a theory of the hippocampus (Stachenfeld, Botvinick and Gershman, *Nature Neuroscience*, 2017) and of semi-flexible human choice (Momennejad et al., *Nature Human Behaviour*, 2017) postdates the book's draft. {{< xref "ex:brain-sr" "full" >}} works through a revaluation.{{< /sidenote >}}

### Ramps: Value or Prediction Error? {#sec:brain-ramps}

As a rat approaches a reward, dopamine *concentration* in the nucleus accumbens often ramps up over seconds. Hamid and colleagues found that this release tracked a temporally discounted estimate of future reward, a value, while minute-by-minute levels tracked reward rate and vigor, and argued that dopamine conveys a single evolving decision variable used for both learning and motivation.{{< cite "hamid2016" >}} Mohebi and colleagues then recorded identified VTA dopamine neurons and accumbens release in the same task: release ramped with reward expectation *without* a corresponding ramp in the cells' firing, suggesting local control of release at the axons.{{< cite "mohebi2019" >}} Value or prediction error?

Kim and colleagues designed virtual-reality experiments that separate the two.{{< cite "kim2020" >}} Mice ran a virtual track to a reward; occasionally the scene *teleported* them closer. A value signal should step up and keep rising; a TD error, $\delta \approx \gamma V(s') - V(s)$, should burst at the jump. Dopamine burst, more strongly for teleports closer to the goal, which is what a *convex* value function predicts. Ramps followed the speed of the visual scene rather than the animal's running, vanished without informative visual cues, and appeared at every stage measured, from somatic spiking to dopamine concentration. Their conclusion is that ramps are consistent with RPEs: dopamine neurons compute a moment-by-moment, derivative-like quantity of a convex value function, and a TD error ramps whenever the learned value rises faster than the discount curve, for instance because state uncertainty shrinks as the goal comes into view.{{< sidenote >}}**Beyond Sutton and Barto (2018).** Hamid et al. (2016) and Mohebi et al. (2019) argued for value-like dopamine release; Kim et al. (*Cell*, 2020) reconciled ramps with the RPE hypothesis. A more radical challenge, that accumbens dopamine signals a retrospective causal association rather than a prospective RPE (Jeong et al., *Science*, 2022), remains debated.{{< /sidenote >}} The debate is not closed. Jeong and colleagues proposed that accumbens dopamine signals *retrospective* causal associations, learned by asking which cues precede rewards rather than which rewards follow cues, and reported experiments in which it did not behave like an RPE.{{< cite "jeong2022" >}} Whatever the outcome, the questions are being asked in the vocabulary of this companion: values, discounting, state representations, and the difference between a reward, a value and an error.

The same vocabulary, and often the same algorithm, runs the engineered systems of the next chapter. TD-Gammon's network learns by the TD($\lambda$) rule that models the rabbit's eyeblink, and the deep Q-network is driven by the same kind of error that dopamine neurons appear to broadcast; {{< xref "ch:applications" "full" >}} looks at what it took to make these methods work at scale.

## Exercises {#sec:brain-exercises}

{{< thm kind="exercise" label="ex:brain-inhibition" >}}
*Conditioned inhibition and overexpectation in the Rescorla–Wagner model.* (a) Trials A$+$ (A alone, US of magnitude $R$) and AX$-$ (compound, no US) are randomly intermixed with equal probability. Use {{< xref "prop:brain-rw-fixed" "full" >}} to find the asymptotic strengths and interpret the sign of $w_X$. (b) Cues A and B are each trained separately to asymptote $R$; then the compound AB is reinforced with the same $R$. What does the model predict, and why is it surprising?
{{< /thm >}}

{{< details summary="Solution" >}}
(a) With $\mathbf{x} = (1, 0)$ and $(1, 1)$ each with probability $\frac12$, $\mathbf{A} = \frac12\begin{pmatrix}1 & 0 \\ 0 & 0\end{pmatrix} + \frac12\begin{pmatrix}1 & 1 \\ 1 & 1\end{pmatrix}$ and $\mathbf{b} = \frac12(R, 0)^\top$. The normal equations give $w_A = R$, $w_X = -R$: X becomes a **conditioned inhibitor**, a stimulus that predicts the *absence* of an otherwise expected US, and the compound predicts $0$, as observed. (b) On AB trials $\delta = R - 2R = -R < 0$ at first, so *both* cues lose strength although every trial is reinforced. The difference $w_A - w_B = 0$ is invariant ({{< xref "prop:brain-blocking" "full" >}}) and the sum goes to $R$, so each ends at $R/2$. This *overexpectation* effect was predicted by the model and confirmed in animals; no theory based on contiguity alone predicts loss of strength on reinforced trials.

{{< marginnote >}}The normal equations $\mathbf{A}\mathbf{w} = \mathbf{b}$ for intermixed A$+$/AX$-$ trials.{{< /marginnote >}}

```js
const inhib = await show`LinearSolve[1/2 {{1, 0}, {0, 0}} + 1/2 {{1, 1}, {1, 1}}, 1/2 {R, 0}]`
```

$$
(w_A, w_X) = \{R,-R\}
$$
{{< /details >}}

{{< thm kind="exercise" label="ex:brain-lambda-one" >}}
*No traveling wave with $\lambda = 1$.* In the setting of {{< xref "thm:brain-csc" "full" >}}, replace TD(0) by its offline $\lambda = 1$ version, which moves each $V(k)$ towards the Monte Carlo return $\gamma^k R$ at the end of every trial. Find $V_n(k)$ and the TD errors of trial $n$, and compare them with dopamine data.
{{< /thm >}}

{{< details summary="Solution" >}}
Each value obeys $V_n(k) = V_{n-1}(k) + \alpha(\gamma^k R - V_{n-1}(k))$, so $V_n(k) = \gamma^kR\,c_n$ with $c_n = 1 - (1-\alpha)^n$: all states learn *in parallel*, in proportion. Inside the interval $\delta_n(k) = \gamma V_{n-1}(k-1) - V_{n-1}(k) = \gamma^k R(c_{n-1} - c_{n-1}) = 0$ for $k \ge 1$; at the reward $\delta_n(0) = R(1 - c_{n-1}) = R(1-\alpha)^{n-1}$, and at the cue $\delta^{\text{cue}}_n = \gamma^{K+1}R\,c_{n-1}$. The response to the reward decays while the response to the cue grows, with nothing in between, as Pan et al. (2005) observed in dopamine neurons; intermediate $\lambda$ interpolates between this and the binomial wave of TD(0).

{{< marginnote >}}The $\lambda = 1$ value of the state at distance $k$ after $n - 1$ trials: all states learn in proportion to their Monte Carlo targets $\gamma^k R$.{{< /marginnote >}}

```js
const mcV = await show`Function[k, R \[Gamma]^k (1 - (1 - \[Alpha])^(n - 1))]`
```

$$
V_{n-1} = k\mapsto R \gamma ^k \left(1-(1-\alpha )^{n-1}\right)
$$

{{< marginnote >}}Fed to `delta` for $k = 3, \dots, 0$, these values give errors at the cue and the reward only.{{< /marginnote >}}

```js
const mcErrors = await show`Simplify[${delta}[Table[${mcV}[k], {k, 3, 0, -1}], R]]`
```

$$
\delta^{\lambda = 1}_n = \left\{R \left(1-(1-\alpha )^{-1+n}\right) \gamma ^4,0,0,0,R (1-\alpha )^{-1+n}\right\}
$$
{{< /details >}}

{{< thm kind="exercise" label="ex:brain-early" >}}
*Early reward.* After learning in {{< xref "thm:brain-csc" "full" >}} (CSC, values $\gamma^k R$), the reward is delivered one step early, on leaving the state at distance $k = 1$, and the cascade of CSC states continues to $s_K$ without reward. Assume the trial still ends after $s_K$. Compute the TD errors at the early reward and at the usual time, and compare with Hollerman and Schultz (1998). What modification of the representation removes the discrepancy?
{{< /thm >}}

{{< details summary="Solution" >}}
Leaving the state at distance $1$ the agent receives $R$ and moves to the state at distance $0$: $\delta = R + \gamma V(0) - V(1) = R + \gamma R - \gamma R = R > 0$, a burst, as observed. At the usual time the agent leaves the state at distance $0$ with no reward: $\delta = 0 - V(0) = -R$, a full dip, which dopamine neurons do *not* show. The CSC clock keeps predicting a reward that has already come. If the reward instead *resets* the representation (the cascade of the cue is canceled, as proposed by Suri and Schultz, or the animal's belief about the hidden task state switches to "reward received", as in the belief-state models of Daw, Courville and Touretzky), the post-reward state has value $0$, and both the reward-time and the later errors are $0$.
{{< /details >}}

{{< thm kind="exercise" label="ex:brain-sr" >}}
*Reward and transition revaluation with the successor representation.* A policy moves deterministically along $1 \to 2 \to 3$ and from $3$ to a terminal state; rewards $r_1 = r_2 = 0$, $r_3 = r$ are received on leaving each state. Compute $\mathbf{M}$ and $\mathbf{v}_\pi$ from {{< eqref "eq:brain-sr" >}}. Then (a) the reward at $3$ changes to $r'$; (b) state $2$ now leads to the terminal state directly. Which change can an SR agent handle without new experience of the affected transitions, and what does its cached $\mathbf{M}$ predict after (b)?
{{< /thm >}}

{{< details summary="Solution" >}}
With $\mathbf{P}_\pi$ the chain matrix (row 3 is zero, since leaving 3 terminates), $\mathbf{M}$ is upper triangular with entries $\gamma^{j-i}$ for $j \ge i$, and $\mathbf{v}_\pi = (\gamma^2 r, \gamma r, r)^\top$. (a) A new reward vector only requires $\mathbf{M}\mathbf{r}'$: the agent revalues states $1$ and $2$ at once, like a model-based agent, although it never revisited them. (b) The true values become $(0, 0, r)$, because state $3$ is no longer reachable from $1$ and $2$; but the cached $\mathbf{M}$ still predicts visits to $3$ and keeps $\mathbf{v} = (\gamma^2 r, \gamma r, r)$ until TD relearns the rows of $\mathbf{M}$ from new experience, like a model-free agent. This asymmetry is what Momennejad et al. (2017) found in human choices.

{{< marginnote >}}The SR of the three-state chain, $\mathbf{M} = (\mathbf{I} - \gamma\mathbf{P}_\pi)^{-1}$: upper triangular, with $\gamma^{j-i}$ discounted visits to $j$ from $i$.{{< /marginnote >}}

```js
const srM = await show`Inverse[IdentityMatrix[3] - \[Gamma] {{0, 1, 0}, {0, 0, 1}, {0, 0, 0}}]`
```

$$
\mathbf{M} = \left(
\begin{array}{ccc}
 1 & \gamma  & \gamma ^2 \\
 0 & 1 & \gamma  \\
 0 & 0 & 1 \\
\end{array}
\right)
$$

{{< marginnote >}}The values under the original reward $\mathbf{r} = (0, 0, r)$ and the revalued one $\mathbf{r}'$, each a single product with $\mathbf{M}$.{{< /marginnote >}}

```js
const srCheck = await show`{${srM} . {0, 0, r}, ${srM} . {0, 0, Subscript[r, new]}}`
```

$$
\begin{pmatrix} (\mathbf{M}\mathbf{r})^\top \\ (\mathbf{M}\mathbf{r}')^\top \end{pmatrix} = \left(
\begin{array}{ccc}
 r \gamma ^2 & r \gamma  & r \\
 \gamma ^2 r_{\text{new}} & \gamma  r_{\text{new}} & r_{\text{new}} \\
\end{array}
\right)
$$
{{< /details >}}
