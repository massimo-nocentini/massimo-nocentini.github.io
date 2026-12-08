---
title: "Modularity, Objects, and State"
linkTitle: "Modularity, Objects, and State"
weight: 30
label: "ch:state-streams"
---

{{< newthought "Up to this point our computational universe has been timeless:" />}} every expression denoted a fixed mathematical value, and every procedure computed a pure function whose output depended solely on its arguments. Yet the physical world we wish to model is composed of objects whose behavior evolves over time — bank accounts whose balances rise and fall, logic gates whose voltages settle after propagation delays, mechanical and electrical networks that exchange forces and currents, and concurrent agents competing for shared resources.{{< cite "abelson1996" >}} Chapter 3 of *Structure and Interpretation of Computer Programs* confronts time through two radically different architectural lenses: **local mutable state** (organized around objects, lexical environments, mutable pointers, and synchronization) and **delayed infinite streams** (which restore referential transparency by representing an entire history of values as a single timeless coinductive sequence).{{< cite "friedman1976,backus1978" >}}

## Assignment, Local State, and the Costs of Mutation {#sec:state-assignment}

To package a program as a system of communicating objects, each object must maintain **local state variables**{{< index "local state" >}} that change in response to incoming messages without exposing internal representation details to the rest of the system. In Scheme, the special form `(set! name value)` introduces mutation, allowing a procedure to remember its past history.

### State Transitions and the Breakdown of Referential Transparency {#sec:state-transparency}

{{< definition note="Stateful Object as a Transition System" label="def:state-transition" >}}
A **stateful object**{{< index "stateful object" >}} with state space $\Sigma$, message alphabet $M$, and response alphabet $R$ is a pair $(\sigma_0, \delta)$ consisting of an initial state $\sigma_0 \in \Sigma$ and a transition map

$$
\delta : \Sigma \times M \longrightarrow R \times \Sigma, \qquad \delta(\sigma, m) = (r, \sigma'). \label{eq:state-transition}
$$

Given a message history $m_1, m_2, \dots, m_k \in M$, the object generates states $\sigma_i$ and replies $r_i$ inductively via $(r_i, \sigma_i) = \delta(\sigma_{i-1}, m_i)$.
{{< /definition >}}

Even a single mutable variable shatters the **substitution model** of Chapter 1. Consider a withdrawal procedure `W` initialized with balance $100$: evaluating `(W 25)` yields `75`, while evaluating the *syntactically identical* expression `(W 25)` a second time yields `50`.

{{< proposition note="Loss of Referential Transparency" label="prop:state-ref-trans" >}}
In any language supporting assignment to shared or captured variables, **referential transparency**{{< index "referential transparency" >}} fails: there exist expressions $e$ and contexts $C[\,\cdot\,]$ such that two occurrences of $e$ denote different values, and replacing a variable by its defining expression alters observable program behavior. Consequently, the notion of **sameness** splits into *structural equality* (identical current values) and *pointer identity* (aliasing of the same mutable location).
{{< /proposition >}}

{{< proof >}}
Let $A_1$ and $A_2$ be two distinct bank accounts initialized to $100$, and let $B_1 = A_1$ be an alias for $A_1$. Before any transaction, $A_1$, $A_2$, and $B_1$ have identical observable state ($100$). Sending `(withdraw 25)` to $A_1$ changes the subsequent response of $B_1$ to `(withdraw 25)` from $75$ to $50$, whereas $A_2$ still responds $75$. Thus no purely value-based substitution can distinguish $(A_1, B_1)$ from $(A_1, A_2)$ without modeling storage locations explicitly.
{{< /proof >}}

### The Benefits of Assignment: Monte Carlo Simulation {#sec:state-monte-carlo}

Assignment is not merely an inconvenience; it enables clean modularity whenever a hidden evolving state should remain invisible to callers. SICP's canonical example is a pseudorandom number generator (`rand`) encapsulating a seed $x_k$ updated by a linear congruential recurrence $x_{k+1} = (a x_k + c) \bmod m$.{{< cite "knuth1981" >}} By isolating the seed inside `rand`, a **Monte Carlo simulation**{{< index "Monte Carlo simulation" >}} estimates probabilities without threading explicit seeds through every layer of a program.

{{< theorem note="Cesàro's Coprimality Theorem" label="thm:state-cesaro" >}}
If two positive integers $a, b$ are chosen independently and uniformly from $\{1, 2, \dots, N\}$, the probability that they are coprime converges as $N \to \infty$ to

$$
\lim_{N \to \infty} \mathbb{P}\bigl(\gcd(a, b) = 1\bigr) = \prod_{p \text{ prime}} \left(1 - \frac{1}{p^2}\right) = \frac{1}{\zeta(2)} = \frac{6}{\pi^2}. \label{eq:state-cesaro}
$$

Hence an empirical coprimality fraction $\hat{p}_T$ across $T$ independent trials estimates $\pi$ via $\hat{\pi} = \sqrt{6 / \hat{p}_T}$, with standard error $\Theta(T^{-1/2})$.
{{< /theorem >}}

{{< proof >}}
For each prime $p$, the probability that $p$ divides a uniformly chosen integer approaches $1/p$, so the probability that $p$ divides both independent integers approaches $1/p^2$, and the probability that $p$ does not divide both is $1 - p^{-2}$. Because divisibility by distinct primes is asymptotically independent (by the Chinese Remainder Theorem), the event $\gcd(a, b) = 1$ — no prime divides both $a$ and $b$ — has limiting probability $\prod_p (1 - p^{-2})$. By Euler's product formula for the Riemann zeta function, $\prod_p (1 - p^{-2})^{-1} = \sum_{n=1}^\infty n^{-2} = \zeta(2) = \pi^2/6$, giving {{< eqref "eq:state-cesaro" >}}.
{{< /proof >}}

The same modular framework performs **Monte Carlo integration**{{< index "Monte Carlo integration" >}}: given a predicate $P(x, y)$ defining a measurable region $\Omega \subseteq [x_1, x_2] \times [y_1, y_2]$, sampling $T$ uniform points in the bounding rectangle estimates $\operatorname{Area}(\Omega) \approx (x_2 - x_1)(y_2 - y_1)\,\hat{p}_T$. For the unit disk $x^2 + y^2 \le 1$ inside $[-1, 1]^2$, four times the hit fraction estimates $\pi$.

## The Environment Model of Evaluation {#sec:state-env}

Because mutation breaks textual substitution, SICP replaces the substitution model with the **environment model of evaluation**.{{< cite "abelson1996,steele1978" >}} An **environment**{{< index "environment" >}} is a sequence (linked chain) of **frames**; each frame is a finite table mapping variable names to storage locations (bindings) together with a pointer to its **enclosing environment** (except for the global environment, which has no enclosing frame).

{{< definition note="Closure and the Two Rules of the Environment Model" label="def:state-env-rules" >}}
1. **Procedure creation (closures).** Evaluating `(lambda (x_1 ... x_k) body)` in an environment $E$ constructs a **closure**{{< index "closure" >}} $\langle (x_1, \dots, x_k),\,\text{body},\,E \rangle$ — a pair consisting of the procedure's text and a pointer to the defining environment $E$.
2. **Procedure application.** Applying a closure $\langle (x_1, \dots, x_k),\,\text{body},\,E_{\text{def}} \rangle$ to evaluated arguments $(v_1, \dots, v_k)$ constructs a fresh frame $F = \{x_1 \mapsto v_1, \dots, x_k \mapsto v_k\}$ whose enclosing environment is $E_{\text{def}}$ (not the caller's environment!), and evaluates `body` in the extended environment $F \triangleright E_{\text{def}}$.
3. **Lookup and mutation.** Looking up a symbol $x$ in $E$ traverses frames outward until the first binding for $x$ is found; `(set! x v)` mutates that binding in place, while `(define x v)` creates or updates a binding in the *first* frame of $E$.
{{< /definition >}}

{{< fig src="images/computer-programs/sicp-fig-3-2.gif" label="fig:sicp-3-2" alt="Environment diagram showing the global environment binding square to a closure and a newly created frame E1 binding x to 5 during evaluation of (square 5)." short="SICP Fig. 3.2: Environment created by evaluating (square 5)" >}}SICP Figure 3.2 (CC BY-SA 4.0, MIT Press). Evaluating `(square 5)` constructs a fresh frame $E_1$ binding `x` to `5` whose enclosing pointer targets the global environment where `square` was defined.{{< /fig >}}

Lexical scoping (`E_def` rather than the dynamic call site) is the mechanism that gives objects private, persistent state. When `(make-withdraw 100)` is invoked twice to produce `W1` and `W2`, each call allocates a distinct frame (`E1` and `E2`) holding its own `balance` binding, and returns an inner `lambda` whose environment pointer locks onto that frame permanently ({{< xref "fig:sicp-3-7" "full" >}}).

{{< fig src="images/computer-programs/sicp-fig-3-7.gif" label="fig:sicp-3-7" alt="Environment diagram showing W1 and W2 pointing to two separate closures whose environment pointers reference distinct frames E1 and E2 each holding an independent balance variable." short="SICP Fig. 3.7: Environment model for two independent withdraw objects" >}}SICP Figure 3.7 (CC BY-SA 4.0, MIT Press). Two objects `W1` and `W2` produced by `make-withdraw` share the same procedure code while pointing to independent lexical frames $E_1$ and $E_2$, isolating each object's `balance` from the other.{{< /fig >}}

## Modeling with Mutable Data {#sec:state-mutable}

Extending mutation to compound data via `set-car!` and `set-cdr!` transforms trees into arbitrary directed graphs — enabling $O(1)$ queues, memoizing tables, event-driven circuit simulators, and constraint propagation networks, while introducing subtle hazards of **sharing** and **cycles**.

### Mutable Lists, Queues, and Floyd's Cycle Detection {#sec:state-queues}

A plain singly linked list supports $O(1)$ insertion at the front but requires $\Theta(n)$ traversal to append at the rear. Maintaining a **queue**{{< index "queue" >}} as a header pair `(front-ptr . rear-ptr)` pointing to both ends of a mutable spine reduces both `insert-queue!` and `delete-queue!` to worst-case $\Theta(1)$ time ({{< xref "fig:sicp-3-19" "full" >}}).

{{< fig src="images/computer-programs/sicp-fig-3-19.gif" label="fig:sicp-3-19" alt="Box-and-pointer diagram of a queue q whose front-ptr points to the first cons cell a and whose rear-ptr points to the last cons cell c of the list (a b c)." short="SICP Fig. 3.19: Representation of a queue as front and rear pointers" >}}SICP Figure 3.19 (CC BY-SA 4.0, MIT Press). A queue represented as a pair of pointers (`front-ptr` and `rear-ptr`) into a single mutable list backbone, achieving $O(1)$ enqueue and dequeue operations.{{< /fig >}}

Once `set-cdr!` can redirect a tail pointer back onto an ancestor cell, a list may cease to terminate and become a $\rho$-shaped lasso consisting of an acyclic prefix of length $\mu$ followed by a directed cycle of length $\lambda$. Detecting cycles without modifying cells or allocating $\Theta(n)$ visited sets is achieved by Floyd's tortoise-and-hare algorithm (SICP Exercises 3.18–3.19).

{{< thm kind="algorithm" note="Floyd's Tortoise-and-Hare Cycle Detection" label="alg:state-floyd" >}}
Given a starting node $v_0$ and next-pointer map $\operatorname{next}$ (returning $\bot$ at the end of a list):
1. Initialize slow pointer $t \leftarrow v_0$ and fast pointer $h \leftarrow v_0$.
2. Repeat $t \leftarrow \operatorname{next}(t)$ and $h \leftarrow \operatorname{next}(\operatorname{next}(h))$ until either $h = \bot$ (no cycle) or $t = h$ (cycle detected at step $k$, a positive multiple of the cycle length $\lambda$).
3. To locate the cycle entry $v_\mu$, reset $t \leftarrow v_0$ and advance both $t$ and $h$ one step at a time; they meet first at $v_\mu$ after exactly $\mu$ steps.
4. To measure $\lambda$, hold $t$ fixed at $v_\mu$ and step $h$ around the cycle until $h = t$.
{{< /thm >}}

Because $h$ gains one node per step on $t$ once both lie inside the cycle, meeting occurs within at most $\mu + \lambda$ steps, using strictly $\Theta(1)$ auxiliary space.

### A Simulator for Digital Circuits {#sec:state-circuits}

SICP Section 3.3.4 builds an **event-driven digital circuit simulator**{{< index "digital circuit simulator" >}} from three primitives: **wires** (mutable signal objects holding values in $\{0, 1\}$ and a list of callback actions), **primitive function boxes** (`inverter`, `and-gate`, `or-gate`) with propagation delays $\delta_{\text{inv}}, \delta_{\text{and}}, \delta_{\text{or}}$, and a priority-ordered **agenda** of timed future signal changes.

Composing primitive gates hierarchically constructs a **half-adder** ({{< xref "fig:sicp-3-25" "full" >}}) with sum $S = (A \lor B) \land \neg(A \land B) = A \oplus B$ and carry $C = A \land B$, and chaining two half-adders with an `or-gate` builds a **full-adder** ({{< xref "fig:sicp-3-26" "full" >}}) computing $A + B + C_{\text{in}} = 2 C_{\text{out}} + S$.

{{< fig src="images/computer-programs/sicp-fig-3-25.gif" label="fig:sicp-3-25" alt="Logic gate schematic of a half-adder combining an OR gate, two AND gates, and an inverter to compute sum S and carry C from bits A and B." short="SICP Fig. 3.25: Half-adder digital circuit" >}}SICP Figure 3.25 (CC BY-SA 4.0, MIT Press). The half-adder circuit computing $S = A \oplus B$ and $C = A \land B$ from primitive OR, AND, and inverter boxes.{{< /fig >}}

{{< fig src="images/computer-programs/sicp-fig-3-26.gif" label="fig:sicp-3-26" alt="Block diagram of a full-adder constructed from two half-adders and an OR gate taking inputs A, B, and carry-in to produce sum and carry-out." short="SICP Fig. 3.26: Full-adder digital circuit" >}}SICP Figure 3.26 (CC BY-SA 4.0, MIT Press). A full-adder composed from two half-adders and an OR gate; chaining $n$ full-adders forms an $n$-bit ripple-carry adder.{{< /fig >}}

{{< proposition note="Propagation Delay of an n-Bit Ripple-Carry Adder" label="prop:state-ripple-delay" >}}
Let $\delta_{\text{inv}}, \delta_{\text{and}}, \delta_{\text{or}}$ denote the primitive gate delays. In the SICP half-adder ({{< xref "fig:sicp-3-25" "full" >}}), the carry settles in $\delta_{\text{and}}$ and the sum settles in $T_{\text{HA}, S} = \max(\delta_{\text{or}},\, \delta_{\text{and}} + \delta_{\text{inv}}) + \delta_{\text{and}}$. In a full-adder ({{< xref "fig:sicp-3-26" "full" >}}), the carry-out delay from $C_{\text{in}}$ is $T_{\text{FA}, C} = T_{\text{HA}, S} + \delta_{\text{and}} + \delta_{\text{or}}$ (if driven through both half-adders) or, along the critical carry path of an $n$-bit ripple-carry adder where $C_{\text{in}}$ feeds the first half-adder, the worst-case carry-chain settling time scales linearly as

$$
T_{\text{ripple}}(n) = n \cdot \bigl(\max(\delta_{\text{or}},\, \delta_{\text{and}} + \delta_{\text{inv}}) + 2\delta_{\text{and}} + \delta_{\text{or}}\bigr) = \Theta(n). \label{eq:state-ripple-delay}
$$
{{< /proposition >}}

### Propagation of Constraints {#sec:state-constraints}

Conventional expressions compute in a single direction: a procedure converting Celsius to Fahrenheit cannot run backward to infer Celsius from Fahrenheit. Sussman and Steele's **constraint propagation networks**{{< index "constraint propagation" >}}{{< cite "sussman1980" >}} represent algebraic relations as nondirectional networks of **connectors** joined by primitive constraints (`adder`, `multiplier`, `constant`). Whenever a connector receives a value from an informant, it notifies every attached constraint; any constraint with $k - 1$ known terminals immediately deduces and propagates the remaining terminal!

{{< fig src="images/computer-programs/sicp-fig-3-28.gif" label="fig:sicp-3-28" alt="Constraint network implementing 9C = 5(F - 32) using two multipliers, one adder, and three constant boxes (9, 5, 32) connected by internal wires u, v, w, x, y." short="SICP Fig. 3.28: Celsius–Fahrenheit constraint network" >}}SICP Figure 3.28 (CC BY-SA 4.0, MIT Press). The Celsius–Fahrenheit constraint network expressing $9C = 5(F - 32)$ symmetrically; assigning either $C$ or $F$ propagates values through internal connectors $u, v, w, x, y$ to determine the other.{{< /fig >}}

## Concurrency: Time Is of the Essence {#sec:state-concurrency}

Once assignment makes order of evaluation observable, **concurrent execution**{{< index "concurrency" >}} of multiple processes sharing mutable state introduces nondeterministic interleavings.{{< cite "dijkstra1968" >}} Even two single-line assignments can interact disastrously when decomposed into their atomic read and write events.

Consider SICP's classic shared variable $x = 10$ accessed concurrently by process $P_1$: `(set! x (* x x))` — comprising two reads $R_1^{(1)}, R_1^{(2)}$ and one write $W_1$ — and process $P_2$: `(set! x (+ x 1))` — comprising one read $R_2$ and one write $W_2$. Because $P_1$ has $3$ atomic events and $P_2$ has $2$, there are $\binom{3+2}{2} = 10$ valid topological interleavings preserving intra-process order. Only the **serialized** schedules ($P_1$ wholly before $P_2$, yielding $101$, or $P_2$ wholly before $P_1$, yielding $121$) are consistent with sequential execution; the remaining $8$ interleaved schedules also produce the anomalous values $11$, $100$, and $110$!

{{< definition note="Serializer, Mutex, and Deadlock Avoidance" label="def:state-serializer" >}}
A **serializer**{{< index "serializer" >}} partitions procedures into mutually exclusive sets so that at most one procedure in a serialized group executes at any instant. Internally, a serializer is built on a binary **mutex**{{< index "mutex" >}} (a special case of Dijkstra's semaphore{{< cite "dijkstra1968" >}}) backed by an atomic hardware `test-and-set!` instruction. When a transaction must acquire multiple serializers (such as swapping balances between two accounts $A_i$ and $A_j$), acquiring locks in strictly increasing **total account-ID order** ($i < j$) eliminates circular wait and guarantees freedom from **deadlock**.{{< index "deadlock" >}}
{{< /definition >}}

## Streams and Delayed Evaluation {#sec:state-streams}

SICP Section 3.5 reveals a profound alternative to local mutable state: instead of modeling a time-varying quantity $x(t)$ as a storage cell overwritten at every tick, model the *entire trajectory* $x = (x_0, x_1, x_2, \dots)$ as a single immutable **infinite stream**.{{< cite "landin1965,friedman1976" >}}

### Coinductive Streams and Memoized Thunks {#sec:state-stream-def}

{{< definition note="Lazy Stream (Coinductive Sequence)" label="def:state-stream" >}}
A **stream**{{< index "stream" >}} over an alphabet $A$ is either the empty stream $\emptyset$ or a pair $(a, \operatorname{delay}(s'))$ where $a \in A$ is evaluated immediately (`stream-car`) and $s'$ is a **promise (thunk)**{{< index "thunk" >}} evaluated on demand by `force` (`stream-cdr`). Memoizing the result of the first `force` turns call-by-name into **call-by-need**, preventing exponential recomputation in recursive stream definitions.
{{< /definition >}}

In pure Wolfram Language, `Hold[expr]` and `ReleaseHold[thunk]` provide exact syntactic counterparts to Scheme's `(delay expr)` and `(force thunk)`, letting us represent an infinite stream cleanly as `stream[head, Hold[tailExpr]]`.

Delayed evaluation allows **infinite objects** to be manipulated with ordinary higher-order sequence operations (`stream-map`, `stream-filter`, `add-streams`):
- **Sieve of Eratosthenes.** Starting from `integers-from 2`, emit the head $p$, filter out all multiples of $p$ from the tail, and recursively sieve the filtered tail.
- **Implicit (coinductive) definitions.** Defining `fibs` as $0, 1$ followed by `add-streams (stream-cdr fibs) fibs` — and `factorials` as $1$ followed by `mul-streams integers factorials` — expresses recurrences as fixed-point equations on entire sequences.
- **Formal power series** (SICP Exercises 3.59–3.62). Representing $A(x) = \sum_{n=0}^\infty a_n x^n$ as the coefficient stream $(a_0, a_1, a_2, \dots)$, term-by-term integration is simply $\int A = (a_0/1,\, a_1/2,\, a_2/3, \dots)$. Then the differential equations $e^x = 1 + \int e^x$, $\cos x = 1 - \int \sin x$, and $\sin x = \int \cos x$ define all Taylor coefficients of $e^x$, $\cos x$, $\sin x$ automatically, and series inversion $X = 1 - S_R \cdot X$ yields $\tan x = \sin x / \cos x$ directly!

### Exploiting the Stream Paradigm: Euler Acceleration and Weighted Pairs {#sec:state-euler}

Representing the sequence of partial sums of a slowly converging alternating series as a stream allows us to build **sequence accelerators** — stream-to-stream transformers that dramatically sharpen convergence.

{{< theorem note="Euler–Aitken Sequence Transformation" label="thm:state-euler" >}}
Let $(S_n)_{n \ge 0}$ be a sequence converging linearly with geometric error $S_n = L + c\,r^n$ ($|r| < 1$, $r \neq 1$). Define the **Euler transform**{{< index "Euler transform" >}} (Aitken's $\Delta^2$ process) by

$$
\mathcal{T}(S)_n := S_{n+1} - \frac{(S_{n+1} - S_n)^2}{S_{n-1} - 2 S_n + S_{n+1}}. \label{eq:state-euler}
$$

Then $\mathcal{T}(S)_n = L$ *identically* for every $n \ge 1$. For alternating series with algebraically decaying terms such as Leibniz's series $\pi/4 = \sum_{k=0}^\infty \frac{(-1)^k}{2k+1}$, iterating $\mathcal{T}$ to form the **tableau** $(S, \mathcal{T}(S), \mathcal{T}^2(S), \dots)$ and extracting the first element of each row (the **super-accelerator**) achieves super-exponential convergence: $8$ terms of the tableau match $\pi$ to ten significant digits, whereas raw partial sums require $10^{10}$ terms.
{{< /theorem >}}

{{< proof >}}
Substitute $S_{n-1} = L + c r^{n-1}$, $S_n = L + c r^n$, and $S_{n+1} = L + c r^{n+1}$ into {{< eqref "eq:state-euler" >}}. The numerator is $(S_{n+1} - S_n)^2 = c^2 r^{2n}(r - 1)^2$, while the denominator is $S_{n-1} - 2 S_n + S_{n+1} = c r^{n-1}(1 - 2r + r^2) = c r^{n-1}(r - 1)^2$. Their quotient equals $c r^{n+1}$, so subtracting it from $S_{n+1} = L + c r^{n+1}$ cancels the error term identically, leaving $\mathcal{T}(S)_n = L$.
{{< /proof >}}

{{< fig src="images/computer-programs/ch3-streams-euler.svg" label="fig:ch3-streams-euler" alt="Two-panel Wolfram-computed figure: left panel shows log-error convergence of Leibniz pi/4 raw partial sums, single Euler transform, and recursive Euler super-accelerator tableau; right panel shows the stream-integrated damped RLC circuit capacitor voltage and inductor current trajectories." short="Euler stream acceleration on Leibniz's pi series and RLC stream integration" >}}Left: logarithmic error $|S_n - \pi|$ on Leibniz's series for raw partial sums ($\Theta(n^{-1})$), single Euler transform $\mathcal{T}(S)$ ($\Theta(n^{-3})$), and the recursive super-accelerator tableau diagonal (reaching $\sim 10^{-10}$ in 8 terms). Right: capacitor voltage $v_C(t)$ and inductor current $i_L(t)$ produced by SICP's delayed stream integrator for a damped $RLC$ circuit. Computed and drawn by the Wolfram kernel.{{< /fig >}}

Infinite streams also unify combinatorial search over Cartesian products $S \times T$ without trapping an enumeration in an infinite first row: **interleaving** or **weight-ordered merging** (`merge-weighted`) enumerates all pairs $(i, j)$ with $i \le j$ in monotonically increasing order of a weight function $W(i, j)$. Choosing $W(i, j) = i^3 + j^3$ and scanning for consecutive pairs with identical weight streams out the **Hardy–Ramanujan taxicab numbers**{{< index "Ramanujan numbers" >}} $1729 = 1^3 + 12^3 = 9^3 + 10^3$, $4104 = 2^3 + 16^3 = 9^3 + 15^3$, and $13832 = 2^3 + 24^3 = 18^3 + 20^3$.

### Streams and Delayed Evaluation: Signals and Differential Equations {#sec:state-ode}

Electrical engineers model continuous-time dynamical systems with feedback loops built from integrators, adders, and scalers. In the stream paradigm, a time-sampled signal is an infinite stream $(x_0, x_1, x_2, \dots)$ with step size $dt$, and the **stream integrator** ({{< xref "fig:sicp-3-32" "full" >}}) implements Euler's forward recurrence

$$
S_0 = v_0, \qquad S_{k+1} = S_k + dt \cdot x_k, \label{eq:state-integral}
$$

which models the continuous integral $S(t) = v_0 + \int_0^t x(\tau)\,d\tau$. To close a feedback loop such as $\dot{y} = f(y)$ (where the integrand stream $dy$ depends on the output stream $y$ itself), the integrand argument of `integral` must itself be **delayed** so that $y_0$ is available before $dy_0 = f(y_0)$ is demanded!

{{< fig src="images/computer-programs/sicp-fig-3-32.gif" label="fig:sicp-3-32" alt="Signal-processing block diagram of the stream integrator: integrand stream is scaled by dt, added to the delayed feedback output stream initialized to initial-value, producing the integral stream." short="SICP Fig. 3.32: Stream integrator signal-processing diagram" >}}SICP Figure 3.32 (CC BY-SA 4.0, MIT Press). The stream `integral` box viewed as a discrete feedback signal processor: scaling the integrand by $dt$ and summing into its own shifted output stream.{{< /fig >}}

Applied to electrical networks, a series $RC$ circuit ({{< xref "fig:sicp-3-33a" "full" >}}) satisfies $v(t) = v_0 + \frac{1}{C}\int_0^t i(\tau)\,d\tau + R\,i(t)$, translating directly into the signal-flow diagram of {{< xref "fig:sicp-3-33b" "full" >}}; adding an inductor $L$ yields the coupled second-order $RLC$ system $\dot{v}_C = i_L/C$, $\dot{i}_L = -(v_C + R i_L)/L$ plotted in {{< xref "fig:ch3-streams-euler" "full" >}}.

{{< fig src="images/computer-programs/sicp-fig-3-33a.gif" label="fig:sicp-3-33a" alt="Circuit diagram of a resistor R and capacitor C connected in series carrying current i with total terminal voltage v." short="SICP Fig. 3.33a: Series RC circuit schematic" >}}SICP Figure 3.33a (CC BY-SA 4.0, MIT Press). A series resistor–capacitor ($RC$) circuit carrying current $i(t)$ with voltage drop $v(t)$.{{< /fig >}}

{{< fig src="images/computer-programs/sicp-fig-3-33b.gif" label="fig:sicp-3-33b" alt="Signal-flow diagram computing v from current stream i by summing R times i with the integral of (1/C) times i initialized to v0." short="SICP Fig. 3.33b: Signal-flow diagram for the RC circuit" >}}SICP Figure 3.33b (CC BY-SA 4.0, MIT Press). Translating the $RC$ circuit equation directly into a stream signal-flow graph combining two scalers, an integrator, and an adder.{{< /fig >}}

{{< remark note="Objects versus Streams: The Grand Tension of Chapter 3" label="rem:state-tension" >}}
SICP closes Chapter 3 with a philosophical duality: modeling the world as **stateful objects** mirrors our intuition of separate interacting entities, yet forces us to wrestle with aliasing, time-dependent evaluation order, and concurrency hazards; modeling the world as **timeless streams** preserves pure functional algebra, yet struggles to merge independent asynchronous event streams (such as two users accessing a joint bank account) without reintroducing nondeterministic timing at the merge boundary.
{{< /remark >}}

## In Wolfram Language {#sec:state-wl}

We now realize every major architecture of Chapter 3 — stateful closures, Monte Carlo estimation, lexical environments, Floyd cycle detection, digital circuits, bidirectional constraint propagation, concurrent interleavings, lazy `Hold` streams, formal power series, Euler sequence acceleration, Hardy–Ramanujan taxicab numbers, and delayed $RLC$ differential-equation integrators — as pure, self-contained one-line Wolfram Language expressions verified live against the kernel.

{{< marginnote >}}Section 3.1.1: Modeling `make-account` as a pure state-transition system $\delta(\sigma, m) = (r, \sigma')$ folded across a sequence of withdrawals and deposits: identical messages `{"withdraw", 25}` yield different replies ($75$, then $50$, then `"Insufficient funds"`), demonstrating how history breaks referential transparency.{{< /marginnote >}}

```js
await show`With[{step = Function[{st, msg}, Switch[msg[[1]], "withdraw", If[st >= msg[[2]], {st - msg[[2]], st - msg[[2]]}, {"Insufficient funds", st}], "deposit", {st + msg[[2]], st + msg[[2]]}]]}, Rest[FoldList[Function[{acc, m}, step[acc[[2]], m]], {None, 100}, {{"withdraw", 25}, {"withdraw", 25}, {"withdraw", 60}, {"deposit", 40}, {"withdraw", 60}}]][[All, 1]]]`
```

$$
\operatorname{trace}\bigl(\delta_{\text{acct}}, 100\bigr) = \{75,50,\text{Insufficient funds},90,30\}
$$

{{< marginnote >}}Section 3.1.2 (Theorem): Verifying Euler's product $1/\zeta(2) = 6/\pi^2$, the exact coprimality fraction over $\{1,\dots,100\}^2$, and a deterministic-seed Monte Carlo Cesàro trial of $T = 10000$ random integer pairs estimating $\pi \approx \sqrt{6/\hat{p}}$.{{< /marginnote >}}

```js
await show`BlockRandom[SeedRandom[42]; With[{exact = 6/Pi^2, grid = Mean[Boole[Flatten[Table[CoprimeQ[a, b], {a, 100}, {b, 100}]]]], mcP = Mean[Boole[CoprimeQ @@@ RandomInteger[{1, 10^6}, {10000, 2}]]]}, {exact, N[grid, 5], N[Sqrt[6/mcP], 5]}]]`
```

$$
\bigl\{\zeta(2)^{-1},\; \hat{p}_{\text{grid}},\; \hat{\pi}_{\text{Cesàro}}\bigr\} = \left\{\frac{6}{\pi ^2},0.60870,3.1235\right\}
$$

{{< marginnote >}}Section 3.1.2 (Exercise 3.5): Monte Carlo integration of the unit disk $x^2 + y^2 \le 1$ inside $[-1, 1]^2$ using $20000$ deterministic-seed uniform samples, comparing the estimate $4\hat{p}$ with $\pi$.{{< /marginnote >}}

```js
await show`BlockRandom[SeedRandom[7]; With[{pts = RandomReal[{-1, 1}, {20000, 2}]}, With[{est = 4.0 Mean[Boole[(#[[1]]^2 + #[[2]]^2 <= 1) & /@ pts]]}, {NumberForm[est, 5], NumberForm[Abs[est - Pi], 3]}]]]`
```

$$
\bigl\{\hat{\pi}_{\text{disk}},\; |\hat{\pi}_{\text{disk}} - \pi|\bigr\} = \{3.1168,0.0248\}
$$

{{< marginnote >}}Section 3.2 (Fig. 3.7): Pure environment-model engine (`lookup`, `setVar`, `extend`) operating on a linked chain of frame `Association`s; verifying that mutating `balance` inside `W1`'s frame leaves `W2`'s frame untouched while both inherit `rate` from the global frame.{{< /marginnote >}}

```js
const envOps = await show`Association["lookup" -> Function[{var, env}, FirstCase[env, f_Association /; KeyExistsQ[f, var] :> f[var], failed]], "setVar" -> Function[{var, val, env}, With[{pos = FirstPosition[env, f_Association /; KeyExistsQ[f, var], Missing[], {1}, Heads -> False]}, If[MissingQ[pos], failed, MapAt[Append[#, var -> val] &, env, pos]]]], "extend" -> Function[{frame, env}, Prepend[env, frame]]]`
```

$$
\begin{aligned}
\mathcal{E}_{\text{ops}} = {} & \langle|\text{lookup}\to \{\text{var},\text{env}\}\mapsto \text{FirstCase}[\text{env},\text{f$\_$Association}\text{/;}\text{KeyExistsQ}[f,\text{var}]:\to f(\text{var}),\text{failed}],
\\ &\qquad \text{setVar}\to \{\text{var},\text{val},\text{env}\}\mapsto \text{With}[\{\text{pos}=\text{FirstPosition}[\text{env},\text{f$\_$Association}\text{/;}\text{KeyExistsQ}[f,\text{var}],---,\{1\},\text{Heads}\to \text{False}]\},
\\ &\qquad \text{If}[\text{MissingQ}[\text{pos}],\text{failed},\text{MapAt}[\text{Append}[\text{$\#$1},\text{var}\to \text{val}]\&,\text{env},\text{pos}]]],
\\ &\qquad \text{extend}\to \{\text{frame},\text{env}\}\mapsto \text{Prepend}[\text{env},\text{frame}]|\rangle
\end{aligned}
$$

{{< marginnote >}}Section 3.2 (Fig. 3.7): Running `${envOps}` on two independent `make-withdraw` frames `w1` and `w2` extending a shared global frame `{rate -> 1/20}`: mutating `w1`'s `balance` to `50` leaves `w2`'s `balance` at `100` while both look up the shared global `rate`.{{< /marginnote >}}

```js
await show`With[{ops = ${envOps}, g = {<|"rate" -> 1/20|>}}, With[{w1 = ops["extend"][<|"balance" -> 100|>, g], w2 = ops["extend"][<|"balance" -> 100|>, g]}, With[{w1p = ops["setVar"]["balance", 50, w1]}, {ops["lookup"]["balance", w1p], ops["lookup"]["balance", w2], ops["lookup"]["rate", w1p]}]]]`
```

$$
\bigl\{\operatorname{balance}(W_1'),\; \operatorname{balance}(W_2),\; \operatorname{rate}(W_1')\bigr\} = \left\{50,100,\frac{1}{20}\right\}
$$

{{< marginnote >}}Section 3.3.1 (Algorithm — Exercises 3.18–3.19): Floyd's $O(1)$-space tortoise-and-hare cycle detector applied to an acyclic chain $1 \to 2 \to 3 \to 4 \to \bot$ and a $\rho$-shaped cyclic graph $1 \to 2 \to 3 \to 4 \to 5 \to 3$ (prefix $\mu = 2$, entry node $3$, cycle length $\lambda = 3$).{{< /marginnote >}}

```js
await show`With[{floyd = Function[{next, start}, Catch[Module[{s = start, f = start, step = Function[x, Lookup[next, x, None]], mu = 0, lam = 1}, While[True, s = step[s]; f = step[step[f]]; If[f === None, Throw[{"acyclic", 0, 0}]]; If[s === f, Break[]]]; s = start; While[s =!= f, s = step[s]; f = step[f]; mu++]; f = step[s]; While[s =!= f, f = step[f]; lam++]; {"cyclic", s, mu, lam}]]]}, {floyd[<|1 -> 2, 2 -> 3, 3 -> 4|>, 1], floyd[<|1 -> 2, 2 -> 3, 3 -> 4, 4 -> 5, 5 -> 3|>, 1]}]`
```

$$
\bigl\{\operatorname{Floyd}(G_{\text{acyclic}}),\; \operatorname{Floyd}(G_{\rho})\bigr\} = \{\{\text{acyclic},0,0\},\{\text{cyclic},3,2,3\}\}
$$

{{< marginnote >}}Section 3.3.4 (Figs. 3.25–3.26): Pure half-adder and full-adder logic circuits verifying all $8$ rows of the full-adder truth table $(A, B, C_{\text{in}}) \mapsto (C_{\text{out}}, S)$, and 4-bit ripple-carry binary addition $11 + 7 = 18$: $(1011)_2 + (0111)_2 = (10010)_2$ including the carry-out bit.{{< /marginnote >}}

```js
await show`With[{fa = Function[{a, b, cin}, Module[{s1, c1, s2, c2}, {s1, c1} = {BitXor[a, b], BitAnd[a, b]}; {s2, c2} = {BitXor[s1, cin], BitAnd[s1, cin]}; {BitOr[c1, c2], s2}]]}, With[{ripple = Function[{xs, ys}, Module[{c = 0, bits = {}, res}, Do[res = fa[xs[[i]], ys[[i]], c]; c = res[[1]]; PrependTo[bits, res[[2]]], {i, Length[xs], 1, -1}]; Prepend[bits, c]]]}, {Length[Select[Tuples[{0, 1}, 3], (2 fa[##][[1]] + fa[##][[2]] == Plus[##]) & @@ # &]], ripple[{1, 0, 1, 1}, {0, 1, 1, 1}]}]]`
```

$$
\bigl\{\#\{\text{valid FA rows}\},\; (1011)_2 + (0111)_2\bigr\} = \{8,\{1,0,0,1,0\}\}
$$

{{< marginnote >}}Section 3.3.5 (Fig. 3.28): Bidirectional fixed-point constraint propagator for SICP's Celsius–Fahrenheit network $9C = 5(F - 32)$ (`u = 9 C`, `v = F - 32`, `u = 5 v`), verifying forward propagation $C = 25 \implies F = 77$ and backward propagation $F = 212 \implies C = 100$ through the exact same constraint graph!{{< /marginnote >}}

```js
await show`With[{prop = Function[init, FixedPoint[Function[st, Module[{m = st, add, mul}, add = Function[{a, b, s}, If[KeyExistsQ[m, a] && KeyExistsQ[m, b], m[s] = m[a] + m[b]]; If[KeyExistsQ[m, a] && KeyExistsQ[m, s], m[b] = m[s] - m[a]]; If[KeyExistsQ[m, b] && KeyExistsQ[m, s], m[a] = m[s] - m[b]]]; mul = Function[{a, b, p}, If[KeyExistsQ[m, a] && KeyExistsQ[m, b], m[p] = m[a] m[b]]; If[KeyExistsQ[m, a] && KeyExistsQ[m, p] && m[a] != 0, m[b] = m[p]/m[a]]; If[KeyExistsQ[m, b] && KeyExistsQ[m, p] && m[b] != 0, m[a] = m[p]/m[b]]]; mul["c", "w", "u"]; mul["v", "x", "u"]; add["v", "y", "f"]; m]], Join[<|"w" -> 9, "x" -> 5, "y" -> 32|>, init]]]}, {prop[<|"c" -> 25|>]["f"], prop[<|"f" -> 212|>]["c"]}]`
```

$$
\bigl\{F(C = 25),\; C(F = 212)\bigr\} = \{77,100\}
$$

{{< marginnote >}}Section 3.4.1 (Concurrency): Enumerating all $\binom{5}{2} = 10$ atomic interleavings of $P_1$: `(set! x (* x x))` (events $R_1^a, R_1^b, W_1$) and $P_2$: `(set! x (+ x 1))` (events $R_2, W_2$) starting from $x = 10$, recovering all $5$ unserialized outcomes $\{11, 100, 101, 110, 121\}$ versus the $2$ serialized outcomes $\{101, 121\}$!{{< /marginnote >}}

```js
await show`With[{runSched = Function[seq, Module[{x = 10, a, b, c, i = 0, j = 0}, Do[If[ev == 1, i++; Which[i == 1, a = x, i == 2, b = x, i == 3, x = a b], j++; Which[j == 1, c = x, j == 2, x = c + 1]], {ev, seq}]; x]], scheds = Permutations[{1, 1, 1, 2, 2}]}, {Length[scheds], Union[runSched /@ scheds], Union[runSched /@ {{1, 1, 1, 2, 2}, {2, 2, 1, 1, 1}}]}]`
```

$$
\bigl\{\binom{5}{2},\; \mathcal{V}_{\text{unserialized}},\; \mathcal{V}_{\text{serialized}}\bigr\} = \{10,\{11,100,101,110,121\},\{101,121\}\}
$$

{{< marginnote >}}Section 3.5.1: Pure `Hold`-based lazy stream primitives (`cons`, `car`, `cdr`, `take`, `map`, `filter`, `add`, `ints`) packaged as a reusable `Association`; level-0 `Replace[t, Hold[e_] :> e]` implements exact single-step `force` without prematurely stripping nested inner thunks.{{< /marginnote >}}

```js
const streamOps = await show`Association["cons" -> Function[{a, b}, stream[a, Hold[b]], HoldRest], "car" -> Function[s, First[s]], "cdr" -> Function[s, Replace[Last[s], Hold[e_] :> e]], "take" -> Function[{s, n}, NestList[Replace[Last[#], Hold[e_] :> e] &, s, n - 1][[All, 1]]], "map" -> Function[{f, s}, Module[{go}, go = Function[st, With[{h = First[st], t = Last[st]}, stream[f[h], Hold[go[Replace[t, Hold[e_] :> e]]]]]]; go[s]]], "filter" -> Function[{pred, s}, Module[{go}, go = Function[st, Module[{cur = st}, While[! pred[First[cur]], cur = Replace[Last[cur], Hold[e_] :> e]]; With[{h = First[cur], t = Last[cur]}, stream[h, Hold[go[Replace[t, Hold[e_] :> e]]]]]]]; go[s]]], "add" -> Function[{s1, s2}, Module[{go}, go = Function[{a, b}, With[{h = First[a] + First[b], t1 = Last[a], t2 = Last[b]}, stream[h, Hold[go[Replace[t1, Hold[e_] :> e], Replace[t2, Hold[e_] :> e]]]]]]; go[s1, s2]]], "ints" -> Function[n, Module[{go}, go = Function[k, stream[k, Hold[go[k + 1]]]]; go[n]]]]`
```

$$
\begin{aligned}
\mathcal{S}_{\text{ops}} = {} & \langle|\text{cons}\to \text{Function}[\{a,b\},\text{stream}(a,\text{Hold}[b]),\text{HoldRest}],\text{car}\to s\mapsto \text{First}[s],
\\ &\qquad \text{cdr}\to s\mapsto \text{Replace}[\text{Last}[s],\text{Hold}[\text{e$\_$}]:\to e],
\\ &\qquad \text{take}\to \{s,n\}\mapsto \text{NestList}[\text{Replace}[\text{Last}[\text{$\#$1}],\text{Hold}[\text{e$\_$}]:\to e]\&,s,n-1][[\text{All},1]],
\\ &\qquad \text{map}\to \{f,s\}\mapsto \text{Module}[\{\text{go}\},\text{go}=\text{st}\mapsto \text{With}[\{h=\text{First}[\text{st}],t=\text{Last}[\text{st}]\},\text{stream}(f(h),\text{Hold}[\text{go}(\text{Replace}[t,\text{Hold}[\text{e$\_$}]:\to e])])];\text{go}(s)],
\\ &\qquad \text{filter}\to \{\text{pred},s\}\mapsto \text{Module}[\{\text{go}\},\text{go}=\text{st}\mapsto \text{Module}[\{\text{cur}=\text{st}\},\text{While}[\neg \text{pred}(\text{First}[\text{cur}]),\text{cur}=\text{Replace}[\text{Last}[\text{cur}],\text{Hold}[\text{e$\_$}]:\to e]];\text{With}[\{h=\text{First}[\text{cur}],t=\text{Last}[\text{cur}]\},\text{stream}(h,\text{Hold}[\text{go}(\text{Replace}[t,\text{Hold}[\text{e$\_$}]:\to e])])]];\text{go}(s)],
\\ &\qquad \text{add}\to \{\text{s1},\text{s2}\}\mapsto \text{Module}[\{\text{go}\},\text{go}=\{a,b\}\mapsto \text{With}[\{h=\text{First}[a]+\text{First}[b],\text{t1}=\text{Last}[a],\text{t2}=\text{Last}[b]\},\text{stream}(h,\text{Hold}[\text{go}(\text{Replace}[\text{t1},\text{Hold}[\text{e$\_$}]:\to e],\text{Replace}[\text{t2},\text{Hold}[\text{e$\_$}]:\to e])])];\text{go}(\text{s1},\text{s2})],
\\ &\qquad \text{ints}\to n\mapsto \text{Module}[\{\text{go}\},\text{go}=k\mapsto \text{stream}(k,\text{Hold}[\text{go}(k+1)]);\text{go}(n)]|\rangle
\end{aligned}
$$

{{< marginnote >}}Section 3.5.1–3.5.2: Testing `${streamOps}` on the lazy stream of squares of odd integers and the coinductive Sieve of Eratosthenes (extracting the first $12$ primes directly from the infinite filtered stream).{{< /marginnote >}}

```js
await show`Module[{ops = ${streamOps}, sieve}, sieve = Function[s0, With[{pr = First[s0], tl = Last[s0]}, stream[pr, Hold[sieve[ops["filter"][Not[Divisible[#, pr]] &, Replace[tl, Hold[e_] :> e]]]]]]]; {ops["take"][ops["map"][#^2 &, ops["filter"][OddQ, ops["ints"][1]]], 6], ops["take"][sieve[ops["ints"][2]], 12]}]`
```

$$
\bigl\{\text{odd}^2_{1..6},\; \text{primes}_{1..12}\bigr\} = \{\{1,9,25,49,81,121\},\{2,3,5,7,11,13,17,19,23,29,31,37\}\}
$$

{{< marginnote >}}Section 3.5.2: Implicit coinductive definitions of the Fibonacci stream ($\text{fibs} = 0, 1, \text{add}(\text{cdr}(\text{fibs}), \text{fibs})$) and the factorial stream ($\text{fact} = 1, \text{mul}(\text{ints}(1), \text{fact})$) realized with `Hold` thunks.{{< /marginnote >}}

```js
await show`With[{ops = ${streamOps}}, Module[{fibs, facts, mulS}, mulS = Function[{a, b}, With[{h = First[a] First[b], t1 = Last[a], t2 = Last[b]}, stream[h, Hold[mulS[Replace[t1, Hold[e_] :> e], Replace[t2, Hold[e_] :> e]]]]]]; fibs = Function[{}, stream[0, Hold[stream[1, Hold[ops["add"][ops["cdr"][fibs[]], fibs[]]]]]]]; facts = Function[{}, stream[1, Hold[mulS[ops["ints"][1], facts[]]]]]; {ops["take"][fibs[], 10], ops["take"][facts[], 8]}]]`
```

$$
\bigl\{\operatorname{fibs}_{0..9},\; \operatorname{facts}_{0..7}\bigr\} = \{\{0,1,1,2,3,5,8,13,21,34\},\{1,1,2,6,24,120,720,5040\}\}
$$

{{< marginnote >}}Section 3.5.2 (Exercises 3.59–3.62): Formal power-series stream integration and coinductive definitions of $e^x = 1 + \int e^x$, $\cos x = 1 - \int \sin x$, $\sin x = \int \cos x$, plus series division $\tan x = \sin x / \cos x$ through degree $9$!{{< /marginnote >}}

```js
await show`With[{intS = Function[c, MapIndexed[#1/First[#2] &, c]], mulP = Function[{a, b}, Table[Sum[a[[k + 1]] b[[n - k + 1]], {k, 0, n}], {n, 0, Min[Length[a], Length[b]] - 1}]]}, With[{expC = Nest[Prepend[intS[#], 1] &, {1}, 7], cosC = Nest[Function[cs, Prepend[-intS[Prepend[intS[cs], 0]], 1]], {1}, 5], sinC = Prepend[intS[Nest[Function[cs, Prepend[-intS[Prepend[intS[cs], 0]], 1]], {1}, 5]], 0]}, With[{invCos = Nest[Function[x, Prepend[-mulP[Rest[Take[cosC, 10]], x], 1]], {1}, 9]}, {Take[expC, 6], Take[mulP[Take[sinC, 10], invCos], 10]}]]]`
```

$$
\bigl\{[x^{0..5}]\,e^x,\; [x^{0..9}]\tan x\bigr\} = \left\{\left\{1,1,\frac{1}{2},\frac{1}{6},\frac{1}{24},\frac{1}{120}\right\},\left\{0,1,0,\frac{1}{3},0,\frac{2}{15},0,\frac{17}{315},0,\frac{62}{2835}\right\}\right\}
$$

{{< marginnote >}}Section 3.5.3 (Theorem & Fig. 3.30 / `ch3-streams-euler`): Reusable pure Euler–Aitken sequence transformer `${eulerTrans}` applied once and recursively (forming the super-accelerator tableau diagonal) to Leibniz's series $4\sum_{k=0}^n \frac{(-1)^k}{2k+1}$, contrasting errors at $n = 8$!{{< /marginnote >}}

```js
const eulerTrans = await show`Function[seq, Table[With[{s0 = seq[[n]], s1 = seq[[n + 1]], s2 = seq[[n + 2]]}, s2 - (s2 - s1)^2/(s0 - 2 s1 + s2)], {n, 1, Length[seq] - 2}]]`
```

$$
\mathcal{T} = \text{seq}\mapsto \text{Table}\left[\text{With}\left[\{\text{s0}=\text{seq}[[n]],\text{s1}=\text{seq}[[n+1]],\text{s2}=\text{seq}[[n+2]]\},\text{s2}-\frac{(\text{s2}-\text{s1})^2}{\text{s0}-2 \text{s1}+\text{s2}}\right],\{n,1,\text{Length}[\text{seq}]-2\}\right]
$$

{{< marginnote >}}Section 3.5.3: Comparing Leibniz's $\pi$ approximation after $15$ raw terms, one Euler transform, and the $7$-th super-accelerator tableau entry (computed from the exact same $15$ raw terms): error drops from $0.067$ to $1.68 \times 10^{-14}$!{{< /marginnote >}}

```js
await show`With[{raw = Accumulate[Table[4 (-1)^k/(2 k + 1), {k, 0, 14}]]}, With[{e1 = ${eulerTrans}[raw], tab = NestList[${eulerTrans}, raw, 7][[All, 1]]}, N[{Abs[Last[raw] - Pi], Abs[Last[e1] - Pi], Abs[Last[tab] - Pi]}, 3]]]`
```

$$
\bigl\{|S_{14} - \pi|,\; |\mathcal{T}(S)_{12} - \pi|,\; |\mathcal{T}^7(S)_0 - \pi|\bigr\} = \left\{0.0666,0.0000905,1.68\times 10^{-14}\right\}
$$

{{< marginnote >}}Section 3.5.3 (Exercise 3.65): Applying `${eulerTrans}` and the super-accelerator tableau to alternating harmonic partial sums for $\ln 2 = \sum_{k=1}^\infty (-1)^{k-1}/k$ over $13$ terms, showing super-exponential error collapse.{{< /marginnote >}}

```js
await show`With[{raw = Accumulate[Table[(-1)^(k - 1)/k, {k, 1, 13}]]}, With[{tab = NestList[${eulerTrans}, raw, 6][[All, 1]]}, N[{Abs[Last[raw] - Log[2]], Abs[Last[${eulerTrans}[raw]] - Log[2]], Abs[Last[tab] - Log[2]]}, 3]]]`
```

$$
\bigl\{|H_{13} - \ln 2|,\; |\mathcal{T}(H)_{11} - \ln 2|,\; |\mathcal{T}^6(H)_0 - \ln 2|\bigr\} = \left\{0.0370,0.0000635,4.59\times 10^{-13}\right\}
$$

{{< marginnote >}}Section 3.5.3 (Exercises 3.70–3.71): Weight-ordered pair enumeration with $W(i, j) = i^3 + j^3$ discovering the first three Hardy–Ramanujan taxicab numbers ($1729$, $4104$, $13832$) together with their twin cubic decompositions!{{< /marginnote >}}

```js
await show`Take[SortBy[Select[GatherBy[Flatten[Table[{i^3 + j^3, {i, j}}, {i, 1, 25}, {j, i, 25}], 1], First], Length[#] >= 2 &], #[[1, 1]] &], 3] /. grp : {{w_, _} ..} :> {w, grp[[All, 2]]}`
```

$$
\operatorname{Taxicab}_{1..3} = \left\{\left\{1729,\left(
\begin{array}{cc}
 1 & 12 \\
 9 & 10 \\
\end{array}
\right)\right\},\left\{4104,\left(
\begin{array}{cc}
 2 & 16 \\
 9 & 15 \\
\end{array}
\right)\right\},\left\{13832,\left(
\begin{array}{cc}
 2 & 24 \\
 18 & 20 \\
\end{array}
\right)\right\}\right\}
$$

{{< marginnote >}}Section 3.5.4 (Figs. 3.32–3.33 & Exercise 3.80): Delayed stream Euler integration for $dy/dt = y$ ($y(0) = 1$, converging to $e$) alongside the coupled damped $RLC$ circuit ($R = 1$, $L = 1$, $C = 1/5$, $v_C(0) = 10$, $i_L(0) = 0$): comparing the discrete stream integrator at $t = 1$ ($dt = 1/1000$) against the exact symbolic `DSolve` trajectory!{{< /marginnote >}}

```js
await show`With[{expEuler = Nest[# + (1/1000) # &, 1.0, 1000], rlcStream = Nest[Function[{vc, il}, {vc + (1/1000) (5 il), il + (1/1000) (-vc - il)}] @@ # &, {10.0, 0.0}, 1000], rlcExact = DSolveValue[{vc'[t] == 5 il[t], il'[t] == -vc[t] - il[t], vc[0] == 10, il[0] == 0}, {vc[1], il[1]}, t]}, {NumberForm[expEuler, 6], NumberForm[rlcStream[[1]], 5], NumberForm[N[rlcExact[[1]]], 5]}]`
```

$$
\bigl\{y_{\text{Euler}}(1),\; v_{C,\text{stream}}(1),\; v_{C,\text{exact}}(1)\bigr\} = \{2.71692,-2.3379,-2.3263\}
$$

## Exercises {#sec:state-exercises}

{{< thm kind="exercise" note="Exercise 3.72 — Sums of Two Squares in Three Ways" label="ex:state-three-squares" >}}
Using weight-ordered pair enumeration with weight $W(i, j) = i^2 + j^2$ ($1 \le i \le j$), find the smallest three positive integers that can be expressed as a sum of two squares in **three** distinct ways, exhibiting all three decompositions for each number.
{{< /thm >}}

{{< details summary="Solution" >}}
Grouping pairs $(i, j)$ with $1 \le i \le j \le 30$ by $W(i, j) = i^2 + j^2$, retaining groups of cardinality at least $3$, and sorting by weight immediately yields $325$, $425$, and $650$.

{{< marginnote >}}Verifying Exercise 3.72: the first three integers expressible as $i^2 + j^2$ ($1 \le i \le j$) in at least three distinct ways.{{< /marginnote >}}

```js
await show`Take[SortBy[Select[GatherBy[Flatten[Table[{i^2 + j^2, {i, j}}, {i, 1, 30}, {j, i, 30}], 1], First], Length[#] >= 3 &], #[[1, 1]] &], 3] /. grp : {{w_, _} ..} :> {w, grp[[All, 2]]}`
```

$$
\operatorname{SumSq3}_{1..3} = \left\{\left\{325,\left(
\begin{array}{cc}
 1 & 18 \\
 6 & 17 \\
 10 & 15 \\
\end{array}
\right)\right\},\left\{425,\left(
\begin{array}{cc}
 5 & 20 \\
 8 & 19 \\
 13 & 16 \\
\end{array}
\right)\right\},\left\{650,\left(
\begin{array}{cc}
 5 & 25 \\
 11 & 23 \\
 17 & 19 \\
\end{array}
\right)\right\}\right\}
$$
{{< /details >}}
