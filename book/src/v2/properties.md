# Mathematical properties · v2

Section numbers refer to the [formal definitions](formal-model.md).

## The board test is finite

The region <span class="math-inline">&#92;(Q&#92;)</span> restricts placements. Liberties and captures use the whole board <span class="math-inline">&#92;(X&#92;)</span>, including stones outside <span class="math-inline">&#92;(Q&#92;)</span>. In a hypothetical attack sequence only A places stones. Each step adds one A stone in <span class="math-inline">&#92;(Q&#92;)</span> and removes none of A's stones. Its length is therefore at most <span class="math-inline">&#92;(|Q|&#92;)</span>.

## Termination and the game value

The main game ends in at most <span class="math-inline">&#92;(&#124;&#92;mathcal C&#124;&#92;)</span> moves.

Each main-game move has a distinct source by section 5. The tree is finite and every choice has a legal move. Backward induction therefore determines a unique value. Selecting an attaining move at each choice gives the following strategy guarantee.

Let <span class="math-inline">&#92;(U&#95;s&#92;)</span> be the outcome of the main game from <span class="math-inline">&#92;(s&#92;)</span> under pure policies <span class="math-inline">&#92;(&#92;sigma&#95;A&#92;)</span> and <span class="math-inline">&#92;(&#92;sigma&#95;D&#92;)</span>. Policies may use the entire history. The auxiliary ruling is part of the terminal score. There exist policies <span class="math-inline">&#92;(&#92;sigma&#95;A^&#42;&#92;)</span> and <span class="math-inline">&#92;(&#92;sigma&#95;D^&#42;&#92;)</span> that guarantee the following bounds against every legal opponent.

<div class="math-display">
\[
U_s(\sigma_A^*,\sigma_D)\le U_s(\sigma_A^*,\sigma_D^*)=V(s)\le U_s(\sigma_A,\sigma_D^*).
\]
</div>

## Why finite proofs suffice

Fix a strategy that forces capture. Keep only its chosen move at each A node and all permitted replies at each D node. Stop each branch on capture. Every node has finitely many children. If the depths were unbounded, there would be a child with unbounded remaining depth at each step. Choosing such children gives an infinite play avoiding capture, contradicting the guarantee. This is König’s lemma.

Thus one finite height suffices for every response to that strategy. Conversely, a finite proof tree prescribes a winning move at each of its choices. The argument also applies to capture with <span class="math-inline">&#92;(g(&#92;lambda)&#92;le k&#92;)</span> and, exchanging roles and stopping at the first exit from <span class="math-inline">&#92;(F&#92;)</span>, to escape. A single repeated configuration never proves capture or escape.

When identifying moves with the same successor, retain all information relevant to the objective. For example, until the first payment the threshold test also tracks the number of defender passes. Merging only moves with the same resulting state preserves the set of successor choices at each step. Induction on the height of the tree then preserves the ability to force capture or escape.

## Ordering the two delays

If <span class="math-inline">&#92;(c=a&#92;)</span>, A can pass to <span class="math-inline">&#92;(d&#92;)</span> without adding a D pass. If <span class="math-inline">&#92;(c=d&#92;)</span>, a successful strategy must cover a D pass to <span class="math-inline">&#92;(a&#92;)</span>. Either way <span class="math-inline">&#92;(&#92;delta(a)&#92;le&#92;delta(d)&#92;)</span>. [Finite evaluation](calculation.md) gives finiteness on <span class="math-inline">&#92;(C&#92;)</span>.
