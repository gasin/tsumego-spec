# Finite evaluation

Both winning regions in [section 9](formal-model.md#9-delay) start with capture without payments.

<div class="math-display">
\[
\underbrace{\cdots\subseteq W_2\subseteq W_1}_{N}
\subseteq\boxed{W_0=L_0}\subseteq
\underbrace{L_1\subseteq L_2\subseteq\cdots}_{k}
\]
</div>

| Parameter increased | Effect | Result |
| --- | --- | --- |
| Plies of D access, N | Shrinks | Kill holds for survivors |
| Threshold for A’s first payment, k | Grows | First entry gives δ |

## One step backwards

Choose a finite set <span class="math-inline">&#92;(Y&#92;)</span> containing both starts and closed under every legal successor of a nonterminal, including paid moves. All sets below are relative to <span class="math-inline">&#92;(Y&#92;)</span>.

Given the permitted moves <span class="math-inline">&#92;(U(c)&#92;)</span> and a success condition <span class="math-inline">&#92;(E(c,m)&#92;)</span>, take the configurations where A can ensure success.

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

Write <span class="math-inline">&#92;(U&#95;0&#92;)</span> for moves without payments, <span class="math-inline">&#92;(U&#95;A&#92;)</span> for moves when only A may pay, and <span class="math-inline">&#92;(U&#95;D&#92;)</span> when only D may pay. Abbreviate the successor test by

<div class="math-display">
\[
E_Z(c,m)\iff \tau(c,m)\in Z,\qquad
\operatorname{Pre}_i(Z)=\operatorname{Pre}(U_i,E_Z)
\]
</div>

## Starting set and attainable captures

Write <span class="math-inline">&#92;(&#92;operatorname{lfp}&#92;)</span> for iteration from the empty set until equality. Dead enters first. Each round adds one level of play, eventually covering every [finite capture proof](properties.md).

<div class="math-display">
\[
\begin{aligned}
W_0=L_0&amp;=\operatorname{lfp}_Z\operatorname{Pre}_0(Z)\\
C&amp;=\operatorname{lfp}_Z\operatorname{Pre}_A(Z)
\end{aligned}
\]
</div>

In <span class="math-inline">&#92;(C&#92;)</span>, A can force capture when only A may pay, with unrestricted access from the start. Use this set after the first payment.

## Extending D’s access {#expiry-test}

With <span class="math-inline">&#92;(N+1&#92;)</span> plies left, take one step allowing only D to pay. This leaves <span class="math-inline">&#92;(N&#92;)</span> plies.

<div class="math-display">
\[
W_{N+1}=\operatorname{Pre}_D(W_N)
\]
</div>

Extra replies give <span class="math-inline">&#92;(W&#95;1&#92;subseteq W&#95;0&#92;)</span>. Monotonicity of Pre preserves this inclusion at every step. Equality persists, and there are at most <span class="math-inline">&#92;(&#124;W&#95;0&#124;&#92;)</span> strict decreases. Hence

<div class="math-display">
\[
\operatorname{Kill}(x)\iff x\in\bigcap_{N\ge0}W_N
\iff x\in W_{|W_0|}
\]
</div>

The limit is the largest region A can keep inside <span class="math-inline">&#92;(W&#95;0&#92;)</span>. If <span class="math-inline">&#92;(Z&#92;subseteq W&#95;0&#92;)</span> and <span class="math-inline">&#92;(Z&#92;subseteq&#92;operatorname{Pre}&#95;D(Z)&#92;)</span>, induction gives <span class="math-inline">&#92;(Z&#92;subseteq W&#95;N&#92;)</span> for all <span class="math-inline">&#92;(N&#92;)</span>. The limit itself satisfies both conditions.

## Allowing a later first payment by A {#delay-test}

Put <span class="math-inline">&#92;(y=&#92;tau(c,m)&#92;)</span>. After the first payment, only capture matters. A D pass lowers the remaining threshold by one. All other moves leave it unchanged.

<div class="math-display">
\[
\begin{aligned}
E_{k+1,Z}(c,m)&amp;\iff\begin{cases}
y\in C&amp;\operatorname{pay}(c,m)\\
y\in L_k&amp;t(c)=D,\ m=\mathrm{Pass}\\
y\in Z&amp;\text{otherwise}
\end{cases}\\
L_{k+1}&amp;=\operatorname{lfp}_Z\operatorname{Pre}(U_A,E_{k+1,Z})
\end{aligned}
\]
</div>

Each <span class="math-inline">&#92;(L&#95;k&#92;)</span> lies in <span class="math-inline">&#92;(C&#92;)</span>. Conversely, in <span class="math-inline">&#92;(C&#92;)</span> A can decrease the entry rank at every move and force capture in bounded time. This bounds D’s passes before the first payment, so some <span class="math-inline">&#92;(L&#95;k&#92;)</span> suffices.

The next set depends only on its predecessor and the fixed set <span class="math-inline">&#92;(C&#92;)</span>. If <span class="math-inline">&#92;(L&#95;k=L&#95;{k+1}&#92;)</span>, equality persists and this set must equal <span class="math-inline">&#92;(C&#92;)</span>. There are at most <span class="math-inline">&#92;(&#124;C&#92;setminus L&#95;0&#124;&#92;)</span> strict increases.

<div class="math-display">
\[
C=\bigcup_{k\ge0}L_k=L_{|C\setminus L_0|},\qquad
x\notin C\iff\delta(x)=+\infty
\]
</div>

In both directions the stopping criterion is **equality of the entire sets**. Membership of a single configuration can stay unchanged for several steps.

## Computing μ and β over one period {#period}

Let <span class="math-inline">&#92;(m&#92;)</span> be the prefix length and <span class="math-inline">&#92;(&#92;ell&#92;)</span> the period length. For a finite stream append repeating zeros and take <span class="math-inline">&#92;(&#92;ell=1&#92;)</span>. Accumulate <span class="math-inline">&#92;(S&#95;i,D&#95;i&#92;)</span> from the beginning of the prefix as in [section 7](formal-model.md#7-resource-valuation).

<div class="math-display">
\[
\mu=\frac1\ell\sum_{i=m+1}^{m+\ell}S_i,\qquad
\beta=\frac1\ell\sum_{i=m+1}^{m+\ell}D_i
\]
</div>

The net change over a period is zero, so <span class="math-inline">&#92;(S&#95;i&#92;)</span> repeats. Subtracting its mean gives a period sum of zero for <span class="math-inline">&#92;(S&#95;i-&#92;mu&#92;)</span>, so <span class="math-inline">&#92;(D&#95;i&#92;)</span> repeats as well. Both long-run averages equal the corresponding one-period means.

{{#include ../spec/formal-model.md:closed-forms}}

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

## Appendix B. Partial search and certificates {#escape}

**Infinite delay.** With only A allowed to pay, exhibit a set containing the query and excluding Dead. At nonterminals every A move must stay inside, and D must have at least one move staying inside.

**Zero delay.** Only this case requires a Kill test. Equivalently, let only D pay and ask if D can force a visit outside <span class="math-inline">&#92;(W&#95;0&#92;)</span> in finite time. This is the escape test. The configurations removed by round N are precisely those in <span class="math-inline">&#92;(W&#95;0&#92;)</span> where D can force escape within N plies.

A cyclic certificate for Kill must show both that A can keep play inside the set and that every member belongs to <span class="math-inline">&#92;(W&#95;0&#92;)</span>. A revisit or budget exhaustion alone proves neither.
