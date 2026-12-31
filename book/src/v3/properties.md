# Mathematical properties

Section numbers refer to the [formal definitions](formal-model.md).

## The board test is finite

The region <span class="math-inline">&#92;(Q&#92;)</span> restricts placements. Liberties and captures use the whole board <span class="math-inline">&#92;(X&#92;)</span>, including stones outside <span class="math-inline">&#92;(Q&#92;)</span>. In a hypothetical attack sequence only A places stones. Each step adds one A stone in <span class="math-inline">&#92;(Q&#92;)</span> and removes none of A's stones. Its length is therefore at most <span class="math-inline">&#92;(|Q|&#92;)</span>.

## Termination and the game value

The main game ends in at most <span class="math-inline">&#92;(&#124;&#92;mathcal C&#124;&#92;)</span> moves.

Each main-game move has a distinct source by section 5. The tree is finite and every choice has a legal move. Backward induction therefore determines a unique value. Selecting an attaining move at each choice gives the following strategy guarantee.

Let <span class="math-inline">&#92;(&#92;operatorname{Outcome}&#95;s&#92;)</span> be the outcome of the main game from <span class="math-inline">&#92;(s&#92;)</span> under pure policies <span class="math-inline">&#92;(&#92;sigma&#95;A&#92;)</span> and <span class="math-inline">&#92;(&#92;sigma&#95;D&#92;)</span>. Policies may use the entire history. The auxiliary ruling is part of the terminal score. There exist policies <span class="math-inline">&#92;(&#92;sigma&#95;A^&#42;&#92;)</span> and <span class="math-inline">&#92;(&#92;sigma&#95;D^&#42;&#92;)</span> that guarantee the following bounds against every legal opponent.

<div class="math-display">
\[
\operatorname{Outcome}_s(\sigma_A^*,\sigma_D)\le \operatorname{Outcome}_s(\sigma_A^*,\sigma_D^*)=V(s)\le \operatorname{Outcome}_s(\sigma_A,\sigma_D^*).
\]
</div>

## Why finite proofs suffice

Fix a strategy that forces capture. Keep only its chosen move at each A node and all permitted replies at each D node. Stop each branch on capture. Every node has finitely many children. If the depths were unbounded, there would be a child with unbounded remaining depth at each step. Choosing such children gives an infinite play avoiding capture, contradicting the guarantee. This is König’s lemma.

For fixed <span class="math-inline">&#92;(k&#92;)</span> or <span class="math-inline">&#92;(N&#92;)</span>, one finite height therefore suffices for every response. Conversely, a finite proof tree gives a winning move at each choice. A revisit alone never proves capture.

When merging moves to the same configuration, retain what affects future choices. For <span class="math-inline">&#92;(L&#95;k&#92;)</span> record whether A has paid and, until then, the number of D passes. For <span class="math-inline">&#92;(W&#95;N&#92;)</span> record the remaining plies. The successor choices are preserved, so induction on proof height preserves the result.

## Expiry and a single stationary strategy {#expiry}

Write <span class="math-inline">&#92;(&#92;operatorname{Win}(x,N,&#92;sigma)&#92;)</span> if A’s strategy σ forces capture from x when only D may pay during the first N plies. D knows the exact time remaining. Both players may use the history.

<div class="math-display">
\[
\begin{aligned}
\operatorname{Kill}(x)
&amp;\iff \forall N\ \exists\sigma:\ \operatorname{Win}(x,N,\sigma)\\
&amp;\iff \exists\sigma\ \forall N:\ \operatorname{Win}(x,N,\sigma)
\end{aligned}
\]
</div>

In the first line A chooses a strategy after learning N. In the second A observes only whether access has expired. In fact **one stationary strategy** works for all winning configurations and all finite deadlines.

<div class="math-display">
\[
\exists\pi\ \forall x\ \forall N:\quad
\operatorname{Kill}(x)\Rightarrow\operatorname{Win}(x,N,\pi)
\]
</div>

The policy π uses only the current configuration and the expiry flag. The [fixed-point calculation](calculation.md#expiry-test) gives the following choices.

| Phase | A’s choice |
| --- | --- |
| Before expiry | Keep Kill true |
| After expiry | Decrease the minimum number of plies needed to guarantee free capture |

Before expiry every D reply preserves Kill. Thus play reaches expiry inside <span class="math-inline">&#92;(W&#95;0=L&#95;0&#92;)</span> unless capture has already occurred. The time to capture can depend on N.

In [bent four](examples.md#bent), Black can wait while White keeps passing, then initiate once access expires. This guarantee fails if White retains access forever.

## Ordering the two delays {#delay-order}

If <span class="math-inline">&#92;(c=a&#92;)</span>, A can pass to <span class="math-inline">&#92;(d&#92;)</span> without adding a D pass. If <span class="math-inline">&#92;(c=d&#92;)</span>, a winning strategy must cover a D pass to <span class="math-inline">&#92;(a&#92;)</span>. Consequently,

<div class="math-display">
\[
d\in L_k\implies a\in L_k,\qquad
\delta(a)\le\delta(d)
\]
</div>

In particular, <span class="math-inline">&#92;(&#92;delta(d)=0&#92;)</span> implies <span class="math-inline">&#92;(&#92;delta(a)=0&#92;)</span>, so a separate calculation from <span class="math-inline">&#92;(a&#92;)</span> is unnecessary.

## Prefixes and order

Fix each candidate’s first revisit and ruling. Prepending common finite resource words with balances a and b translates both ko scores by the same amount.

<div class="math-display">
\[
(U,\mu_k)\longmapsto(U+a,\mu_k+b)
\]
</div>

Thus ties and strict preferences are preserved. A different first revisit requires fresh adjudication. Equal event streams with the same resistance have equal values regardless of the prefix and period used to describe them. For example, +(-+) and (+-) describe the same pass stream.

A candidate one unit behind in μp overtakes the other in U exactly when its resistance is more than two units higher. At a difference of two, μk decides. For a finite ko ruling with known δ(d), the delay order also gives the following bounds.

<div class="math-display">
\[
\mu_p+\frac{\delta(d)}4\le U\le\mu_p+\frac{\delta(d)}2
\]
</div>
