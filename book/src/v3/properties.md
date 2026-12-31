# Mathematical properties

Fix a problem <span class="math-inline">&#92;(I&#92;)</span> satisfying section 1 of the [formal definitions](formal-model.md). Section numbers below refer to that chapter. Unless specified otherwise, strategies are pure and may use the full move history.

## Bounds on board tests and main play {#termination}

For an arrangement <span class="math-inline">&#92;(b&#92;in B&#92;)</span>, every sequence <span class="math-inline">&#92;(z&#92;)</span> in the test of section 3 and every main-game history <span class="math-inline">&#92;(H&#92;)</span> generated under section 6 satisfy the bounds

<div class="math-display">
\[
z\in\mathcal A_Q(b)\ \Longrightarrow\ |z|\le |Q\setminus b^{-1}(A)|,\qquad |H|\le|\mathcal C|
\]
</div>

Lean · [`attack_preserves_own`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proofs/lean/TsumegoSpecBoard.lean#L95) · [`attack_adds_stone`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proofs/lean/TsumegoSpecBoard.lean#L105) · [`history_bound`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proposals/pass-loop/ModelV2.lean#L196)

## Capture bounds in auxiliary games {#finite-tree}

Fix a payment condition <span class="math-inline">&#92;(&#92;Pi&#92;)</span> and a start <span class="math-inline">&#92;(x&#92;)</span> in section 8. The attacker can force capture exactly when it can force capture within a finite bound <span class="math-inline">&#92;(h&#92;)</span> common to all defender replies.

<div class="math-display">
\[
x\in\operatorname{Win}(\Pi)\iff
\exists\sigma_A\ \exists h\in\mathbb N_0\ \forall\sigma_D\
\exists i\le h:\ T(c^{(i)})=\mathrm{Dead}
\]
</div>

Lean · [`uniform`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proposals/pass-loop/Forcing.lean#L79) · [`forced_iff`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proposals/pass-loop/Forcing.lean#L179)

## Delay order and consistency of the ruling {#delay-order}

For the paired starts <span class="math-inline">&#92;((a,d)&#92;)</span> of section 8 and every <span class="math-inline">&#92;(k&#92;in&#92;mathbb N&#95;0&#92;)</span>,

<div class="math-display">
\[
\begin{aligned}
d\in L_k&amp;\Longrightarrow a\in L_k,\qquad \delta(a)\le\delta(d)\\
\operatorname{Kill}(d)&amp;\Longrightarrow \delta(d)=\delta(a)=0
\end{aligned}
\]
</div>

When the auxiliary ruling in section 10 gives ko, both delays are finite and the effective pass balance satisfies

<div class="math-display">
\[
\mu_{\mathrm p}+\frac{\delta(d)}4\ \le\ U=\mu_{\mathrm p}+\frac{\delta(a)+\delta(d)}4\ \le\ \mu_{\mathrm p}+\frac{\delta(d)}2
\]
</div>

Lean · [`ordered`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proposals/pass-loop/Delta.lean#L377) · [`kill_zero`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proposals/pass-loop/Ruling.lean#L85) · [`ruling_bounds`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proofs/lean/ModelV3.lean#L143)

## Resource streams and order {#prefix}

Fix the ruling and resistance of a ko terminal. Prepending finite words with balances <span class="math-inline">&#92;(b&#95;{&#92;mathrm p},b&#95;{&#92;mathrm k}&#92;)</span> to the pass and threat streams respectively gives the translation

<div class="math-display">
\[
(U,\mu_{\mathrm k})\longmapsto (U+b_{\mathrm p},\mu_{\mathrm k}+b_{\mathrm k})
\]
</div>

A common prefix preserves order and ties. For ko terminals with identical pass streams and identical threat streams, scores agree exactly when the resistances agree.

Lean · [`prefix_score`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proofs/lean/ModelV3.lean#L42) · [`common_prefix_preserves_order`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proofs/lean/ModelV3.lean#L50) · [`same_streams`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proofs/lean/ModelV3.lean#L117)

For two ko values, write <span class="math-inline">&#92;(&#92;Delta U,&#92;Delta&#92;mu&#95;{&#92;mathrm p},&#92;Delta&#92;rho&#92;)</span> for the first candidate minus the second. For a one-unit deficit in the mean pass balance,

<div class="math-display">
\[
\Delta\mu_{\mathrm p}=-1\quad\Longrightarrow\quad \Delta U=\frac{\Delta\rho-2}{2}
\]
</div>

At <span class="math-inline">&#92;(&#92;Delta&#92;rho=2&#92;)</span> the mean threat balances decide the comparison.

Lean · [`one_pass`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proofs/lean/ModelV3.lean#L161)

## A stationary strategy without a known deadline {#expiry}

Let <span class="math-inline">&#92;(F(x,N,&#92;sigma)&#92;)</span> mean that attacker strategy <span class="math-inline">&#92;(&#92;sigma&#92;)</span> forces capture against every defender strategy from <span class="math-inline">&#92;(x&#92;)</span> under <span class="math-inline">&#92;(&#92;Pi^D&#95;N&#92;)</span>. Here <span class="math-inline">&#92;(N&#92;)</span> is a nonnegative integer. The defender knows the deadline and may use the full history.

The definition <span class="math-inline">&#92;(&#92;operatorname{Kill}(x)&#92;iff&#92;forall N&#92;,&#92;exists&#92;sigma:&#92; F(x,N,&#92;sigma)&#92;)</span> allows the attacker to choose a strategy for each deadline.

A single stationary attacker strategy <span class="math-inline">&#92;(&#92;pi&#92;)</span>, using only the configuration and a flag indicating expiry, satisfies the following for every start.

<div class="math-display">
\[
\exists\pi\ \forall x\in\mathcal C:\quad
\bigl(\operatorname{Kill}(x)\iff \forall N:\ F(x,N,\pi)\bigr)
\]
</div>

Lean · [`A_iff_stationary`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proposals/pass-loop/Deadline.lean#L321) · [`uniform`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proposals/pass-loop/DeadlineV2.lean#L181)

## Main-game value and optimal moves {#solution}

For a legal main-game state <span class="math-inline">&#92;(s&#92;)</span>, write <span class="math-inline">&#92;(O&#95;s(&#92;sigma&#95;A,&#92;sigma&#95;D)&#92;)</span> for the terminal value induced by strategies <span class="math-inline">&#92;((&#92;sigma&#95;A,&#92;sigma&#95;D)&#92;)</span>. Use the order <span class="math-inline">&#92;(&#92;preceq&#92;)</span> of section 10.

Each state has a unique value <span class="math-inline">&#92;(V(s)&#92;)</span>. There is a single pair <span class="math-inline">&#92;((&#92;sigma&#95;A^&#42;,&#92;sigma&#95;D^&#42;)&#92;)</span> such that for all legal <span class="math-inline">&#92;(s,&#92;sigma&#95;A,&#92;sigma&#95;D&#92;)</span>,

<div class="math-display">
\[
O_s(\sigma_A^*,\sigma_D)\preceq
O_s(\sigma_A^*,\sigma_D^*)=V(s)\preceq O_s(\sigma_A,\sigma_D^*)
\]
</div>

The optimal move set is empty exactly at terminal main-game states.

Lean · [`root_value`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proofs/lean/ModelV3.lean#L93) · [`saddle`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proposals/pass-loop/Strategy.lean#L116) · [`root_saddle`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proofs/lean/ModelV3.lean#L97)

## Computability of the solution {#finite-evaluation}

For every problem satisfying section 1, the optimal value and the full set of optimal moves defined in section 11 can be computed exactly in finitely many steps.

Lean · [`coeffs_one_period`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proofs/lean/TsumegoSpecCesaro.lean#L369) · [`gap_bound`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proposals/pass-loop/Delta.lean#L230) · [`bounded`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proposals/pass-loop/DeadlineV2.lean#L190)
