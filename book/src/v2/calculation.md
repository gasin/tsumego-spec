# Finite evaluation

This procedure evaluates the auxiliary game in [sections 8–10 of the formal definitions](formal-model.md#8-auxiliary-game). Establish capture first, then compute delays or test escape as needed. See [mathematical properties](properties.md) for the correspondence between strategies and finite proofs.

## Computing the regions

Take a finite set <span class="math-inline">&#92;(Y&#92;subseteq&#92;mathcal C&#92;)</span> containing both starts and every legal successor of each of its nonterminal configurations, including paid moves. Write <span class="math-inline">&#92;(n=|Y|&#92;)</span>. In this section restrict <span class="math-inline">&#92;(F,C,S,L&#95;k&#92;)</span> and all complements to <span class="math-inline">&#92;(Y&#92;)</span>. Every play from <span class="math-inline">&#92;(Y&#92;)</span> remains inside it, so the restriction preserves these answers. For a move set <span class="math-inline">&#92;(U(c)&#92;)</span> and an edge predicate <span class="math-inline">&#92;(E(c,m)&#92;)</span> define

<div class="math-display">
\[
c\in\operatorname{Pre}(U,E)\iff
\begin{cases}
\text{true}&amp;T(c)=\mathrm{Dead}\\
\text{false}&amp;T(c)=\mathrm{Alive}\\
\exists m\in U(c):E(c,m)&amp;T(c)=\bot,\ t(c)=A\\
\forall m\in U(c):E(c,m)&amp;T(c)=\bot,\ t(c)=D
\end{cases}
\]
</div>

Use the permission sets of section 8 and write <span class="math-inline">&#92;(E&#95;Z(c,m)&#92;)</span> for <span class="math-inline">&#92;(&#92;tau(c,m)&#92;in Z&#92;)</span>. Compute a least fixed point <span class="math-inline">&#92;(&#92;operatorname{lfp}&#95;Z&#92;)</span> by iterating from the empty set until stable. Each iteration admits exactly the proofs available with one more level. Starting from Dead, A needs one successful choice and D must have only successful replies.

<div class="math-display">
\[
\begin{aligned}
F&amp;=\operatorname{lfp}_Z\operatorname{Pre}(U_0,E_Z)\\
C&amp;=\operatorname{lfp}_Z\operatorname{Pre}(U_A,E_Z)\\
S&amp;=\operatorname{gfp}_Z\bigl(F\cap\operatorname{Pre}(U_D,E_Z)\bigr)
\end{aligned}
\]
</div>

Capture needs a finite proof ending at Dead. For safety, retain Dead and compute the greatest fixed point by starting with <span class="math-inline">&#92;(F&#92;)</span> and removing configurations where A cannot stay in the set against every D reply. The complement grows by finite escape proofs. At most <span class="math-inline">&#92;(&#124;F&#124;&#92;)</span> strict removals are possible. A cycle inside the set can prevent escape even if it never reaches Dead.

Since <span class="math-inline">&#92;(S&#92;subseteq F&#92;)</span>, only <span class="math-inline">&#92;(&#92;delta(d)=0&#92;)</span> requires an escape test from <span class="math-inline">&#92;(d&#92;)</span>. Then <span class="math-inline">&#92;(&#92;delta(a)=0&#92;)</span> by section 9, so there is no need to run a separate delay test from <span class="math-inline">&#92;(a&#92;)</span>.

For <span class="math-inline">&#92;(k&#92;ge1&#92;)</span> and <span class="math-inline">&#92;(y=&#92;tau(c,m)&#92;)</span> use the following edge predicate. The first payment removes the remaining delay constraint. A defender pass consumes one unit of the threshold. Other moves use the current fixed point iteration.

<div class="math-display">
\[
\begin{aligned}
E_{k,Z}(c,m)&amp;\iff\begin{cases}
y\in C&amp;\operatorname{pay}(c,m)\\
y\in L_{k-1}&amp;t(c)=D,\ m=\mathrm{Pass}\\
y\in Z&amp;\text{otherwise}
\end{cases}\\
L_0&amp;=F,\qquad L_k=\operatorname{lfp}_Z\operatorname{Pre}(U_A,E_{k,Z})
\end{aligned}
\]
</div>

In <span class="math-inline">&#92;(C&#92;)</span> the first iteration that admits a configuration supplies a strictly decreasing rank along a forced capture. Capture therefore takes at most <span class="math-inline">&#92;(n&#92;)</span> moves. A first payment, if needed, follows fewer than <span class="math-inline">&#92;(n&#92;)</span> defender passes, so <span class="math-inline">&#92;(L&#95;n=C&#92;)</span>. This bounds the search for <span class="math-inline">&#92;(&#92;delta&#92;)</span> even when the graph contains cycles.

Outside <span class="math-inline">&#92;(C&#92;)</span>, return <span class="math-inline">&#92;(+&#92;infty&#92;)</span> immediately. Inside <span class="math-inline">&#92;(C&#92;)</span>, the first <span class="math-inline">&#92;(k&#92;)</span> with <span class="math-inline">&#92;(x&#92;in L&#95;k&#92;)</span> gives <span class="math-inline">&#92;(&#92;delta(x)&#92;)</span>. The bound <span class="math-inline">&#92;(n&#92;)</span> concerns a strategy chosen by decreasing rank. Other winning strategies may take longer.

<a id="appendix-a"></a>

## Appendix A. Equivalent fixed-point formulation

Equivalently, take the least family satisfying the following equations.
Start every set empty and write y for the successor after move m at c.
After the first payment any finite capture certificate suffices.
A defender pass at zero leaves
the budget at zero. The staged calculation above gives a finite
algorithm for this simultaneous definition.

<div class="math-display">
\[
\begin{aligned}
L_k &amp;= \operatorname{Pre}(U_A,H_k),\quad k\in\mathbb N_0\\
H_k(c,m)&amp;\iff\begin{cases}
k&gt;0\ \land\ \exists j\in\mathbb N_0:\ y\in L_j &amp; \operatorname{pay}(c,m)\\
y\in L_{\max(0,k-1)} &amp; t(c)=D,\ m=\mathrm{Pass}\\
y\in L_k &amp; \text{otherwise}
\end{cases}
\end{aligned}
\]
</div>

## Appendix B. Partial search and certificates

To prove infinite delay when only A may pay, exhibit a set containing the query and excluding Dead. At each nonterminal A position every permitted successor must remain inside. At each nonterminal D position one such successor suffices. Positions outside the set need not be enumerated.

At zero delay, only D may pay in the escape test. One move into S at an A position or all replies into S at a D position suffice to prove membership in S. A solver can reuse this fact during a free capture proof if it also covers all paid defensive replies.

To certify a cycle in S, independently check that every position of the proposed invariant belongs to F. Neither a revisit nor exhaustion of a search budget establishes either conclusion.

## Appendix C. Expiry and the fixed point {#expiry-test}

Let <span class="math-inline">&#92;(W&#95;N&#92;)</span> be the winning region for A when the deadline N is announced. Once access expires neither side may pay. With at least one ply left, take one step allowing only D to pay.

<div class="math-display">
\[
\begin{aligned}
W_0 &amp;= F\\
W_{N+1} &amp;= \operatorname{Pre}(U_D,E_{W_N})\\
S &amp;= \bigcap_{N\ge 0} W_N = W_{|F|}
\end{aligned}
\]
</div>

The extra defensive replies give W₁ ⊆ F. By monotonicity of Pre the sequence is decreasing. At most |F| steps strictly shrink the set. Equality of two successive sets persists. The limit is the largest subset of F in which A can keep play, namely S.

In S, A has a move staying in S and every D reply stays in S. At expiry play is therefore in F. From then on, decreasing the entry rank in F forces capture. This gives [one strategy for all deadlines](properties.md#expiry). Conversely, outside S even announcing a deadline of |F| plies cannot give A a forced win.
