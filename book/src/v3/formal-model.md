# Formal definitions

**3.0.0 · Normative English text** · [Introduction](model.md) · [Terminology](terminology.md)

<a id="topics"></a>

| Definitions | Specification topics |
| --- | --- |
| [§1 Problem](#1-primitives-and-problem) | [Playable region](problem.md) |
| [§2 Placement](#2-board-rules) · [§3 Board termination](#3-board-termination) | [Termination](board.md) |
| [§4 Legal moves](#4-configuration-and-legal-moves) · [§5 Resources and history](#5-resources-and-history) · [§6 First revisit](#6-first-revisit) | [First revisit](state.md) |
| [§8 Auxiliary game](#8-auxiliary-game) · [§9 Delay and guaranteed capture](#9-delay) · [§10 Adjudication](#10-adjudication) | [Auxiliary ruling](auxiliary.md) |
| [§7 Valuation](#7-resource-valuation) · [§10 Adjudication](#10-adjudication) | [Resistance](valuation.md) |
| [§11 Solution](#11-solution) | [Mathematical properties](properties.md) |
| [§7 Valuation](#7-resource-valuation) · [§9 Delay and guaranteed capture](#9-delay) | [Finite evaluation](calculation.md) |

{{#include ../spec/formal-model.md:board-rules}}

See also · [External liberties](problem.md) · [Termination](board.md)

## 4. Configuration and Legal Moves

Write <span class="math-inline">&#92;(c&#92;)</span> for a configuration, <span class="math-inline">&#92;(K&#92;)</span> for the set of banned points and <span class="math-inline">&#92;(&#92;mathcal C&#92;)</span> for the finite configuration space. The two resources remain enabled. Write <span class="math-inline">&#92;(&#92;tau&#92;)</span> for a move transition and reserve <span class="math-inline">&#92;(&#92;delta&#92;)</span> for delay.

<div class="math-display">
\[
\begin{aligned}
\mathcal C&amp;=\{(b,t,K,R)\mid b\in B,\ t\in P,\\
&amp;\qquad K\subseteq Q,\ R\subseteq G\cap b^{-1}(D)\}\\
c_0&amp;=(b_0,t_0,\varnothing,G)\\
M&amp;=\{\mathrm{Pass}\}\sqcup\{\mathrm{Play}(q)\mid q\in Q\}
\end{aligned}
\]
</div>

For <span class="math-inline">&#92;(c=(b,t,K,R)&#92;)</span> write <span class="math-inline">&#92;(t(c)=t&#92;)</span> and <span class="math-inline">&#92;(T(c)=T(b,R)&#92;)</span>. Set <span class="math-inline">&#92;(L(c)=&#92;varnothing&#92;)</span> at a board terminal. Otherwise the candidate moves are

<div class="math-display">
\[
L(c)=\{\mathrm{Pass}\}\cup
\{\mathrm{Play}(q)\mid q\in Q,\ \operatorname{Place}(b,t,q)\downarrow\}.
\]
</div>

For <span class="math-inline">&#92;(m&#92;in L(c)&#92;)</span>, <span class="math-inline">&#92;(&#92;operatorname{pay}(c,m)&#92;)</span> holds exactly when <span class="math-inline">&#92;(m=&#92;mathrm{Play}(q)&#92;)</span> and <span class="math-inline">&#92;(q&#92;in K&#92;)</span>. This move uses one external ko threat. In the main game either side may pay any number of times. Section 9 restricts who may pay in the auxiliary games. The following transitions apply only to legal moves.

<div class="math-display">
\[
\begin{aligned}
\tau(c,\mathrm{Pass})&amp;=(b,\bar t,\varnothing,R)\\
b'&amp;=\operatorname{Place}(b,t,q)\\
K'&amp;=\{r\in Q\mid \operatorname{Place}(b',\bar t,r)\downarrow,\ \operatorname{Place}(b',\bar t,r)=b\}\\
\tau(c,\mathrm{Play}(q))&amp;=(b',\bar t,K',\operatorname{Remain}(R,b'))
\end{aligned}
\]
</div>

## 5. Resources and History

Positive changes favor D. The first coordinate records passes and the second records ko threats. Each projection <span class="math-inline">&#92;(&#92;pi&#95;r&#92;)</span> keeps only the nonzero changes in coordinate <span class="math-inline">&#92;(r&#92;)</span>, in their original order.

<div class="math-display">
\[
\begin{aligned}
\epsilon(A)&amp;=-1,\qquad\epsilon(D)=+1\\
w(c,m)&amp;=\begin{cases}
(\epsilon(t),0)&amp;m=\mathrm{Pass}\\
(0,-\epsilon(t))&amp;\operatorname{pay}(c,m)\\
(0,0)&amp;\text{otherwise}
\end{cases}\\
\pi_r(z_0\cdots z_{n-1})&amp;=(z_{i,r}\mid 0\le i&lt;n,\ z_{i,r}\ne0),\quad r\in\{p,k\}
\end{aligned}
\]
</div>

A main-game state <span class="math-inline">&#92;(s&#92;)</span> pairs the history <span class="math-inline">&#92;(H&#92;)</span> with the current configuration <span class="math-inline">&#92;(c&#95;n&#92;)</span>. Write <span class="math-inline">&#92;(++&#92;)</span> for concatenation.

<div class="math-display">
\[
\begin{aligned}
s_0&amp;=([],c_0),\qquad s=(H,c_n)\\
H&amp;=[(c_i,m_i,z_i)]_{i=0}^{n-1},\quad z_i=w(c_i,m_i),\quad c_{i+1}=\tau(c_i,m_i)\\
\operatorname{Next}(s,m)&amp;=(H\mathbin{++}[(c_n,m,w(c_n,m))],\tau(c_n,m))
\end{aligned}
\]
</div>

Generate legal states from <span class="math-inline">&#92;(s&#95;0&#92;)</span>. Advance to <span class="math-inline">&#92;(&#92;operatorname{Next}(s,m)&#92;)</span> for <span class="math-inline">&#92;(m&#92;in L(c&#95;n)&#92;)</span> exactly when <span class="math-inline">&#92;(T(c&#95;n)=&#92;bot&#92;)</span> and <span class="math-inline">&#92;(c&#95;i&#92;ne c&#95;n&#92;)</span> for all <span class="math-inline">&#92;(i&lt;n&#92;)</span>.

## 6. First Revisit

On a revisit, section 5 gives a unique matching index <span class="math-inline">&#92;(j&#92;)</span>. The prefix ends before move <span class="math-inline">&#92;(j&#92;)</span>. The lap runs from <span class="math-inline">&#92;(j&#92;)</span> through <span class="math-inline">&#92;(n-1&#92;)</span> and has balance <span class="math-inline">&#92;(&#92;Delta&#92;)</span>.

<div class="math-display">
\[
\begin{aligned}
\operatorname{Revisit}(s)&amp;\iff \exists j&lt;n:\ c_j=c_n\\
\Delta&amp;=\sum_{i=j}^{n-1}z_i\\
u_r&amp;=\pi_r(z_0\cdots z_{j-1}),\qquad v_r=\pi_r(z_j\cdots z_{n-1})
\end{aligned}
\]
</div>

For <span class="math-inline">&#92;(&#92;Delta=(0,0)&#92;)</span>, close each stream separately. An empty period leaves the finite prefix intact. Otherwise repeat the period forever.

<div class="math-display">
\[
x_r=\begin{cases}u_r&amp;v_r=\varepsilon\\u_r v_r^\omega&amp;v_r\ne\varepsilon\end{cases}
\]
</div>

See also · [First revisit](state.md)

<a id="7-valuation"></a>

## 7. Resource Valuation {#7-resource-valuation}

Index the events of each stream <span class="math-inline">&#92;(x&#92;)</span> from 1. Pad finite streams with zeros. Write the long-run average as

<div class="math-display">
\[
\operatorname{avg}(y)=\lim_{N\to\infty}\frac{1}{N}\sum_{i=1}^{N}y_i
\]
</div>

For each resource take the long-run mean of the cumulative balance.

<div class="math-display">
\[
S_n=\sum_{i=1}^n x_i,\qquad \mu=\operatorname{avg}(S)
\]
</div>

The period has zero net balance, so this limit exists and equals the [mean over one period](calculation.md#period).

### Order of values

Let <span class="math-inline">&#92;(&#92;mathbb N&#95;0=&#92;{0,1,&#92;ldots&#92;}&#92;)</span>. Use the streams <span class="math-inline">&#92;(x&#95;p,x&#95;k&#92;)</span> of state <span class="math-inline">&#92;(s&#92;)</span> and the resistance <span class="math-inline">&#92;(&#92;rho&#92;in&#92;tfrac12&#92;mathbb N&#95;0&#92;)</span> from section 10.

<div class="math-display">
\[
\begin{aligned}
U&amp;=\mu_p+\frac{\rho}{2}\\
\mathrm{Ko}_s(\rho)&amp;=\mathrm{Ko}(U,\mu_k)\\
\mathrm{Dead}&amp;\prec\mathrm{Ko}_s(\rho)\prec\mathrm{Alive}
\end{aligned}
\]
</div>

The subscripts p and k denote passes and ko threats. Compute U once at each ko terminal. Compare the pair (U, μk) lexicographically with exact rational arithmetic. Equal pairs tie. Resistance contributes to U and has no separate priority.

See also · [Resistance](valuation.md)

## 8. Auxiliary Game

### Two starting configurations

For a balanced lap with passes and no payments, put <span class="math-inline">&#92;(c=c&#95;n&#92;)</span> and <span class="math-inline">&#92;(y=&#92;tau(c,&#92;mathrm{Pass})&#92;)</span>. Each start has empty history. The pairing pass counts in neither game.

<div class="math-display">
\[
(a,d)=\begin{cases}(c,y)&amp;t(c)=A\\(y,c)&amp;t(c)=D\end{cases}
\]
</div>

### Forced capture

Use the transitions of section 4 with the payment restrictions in section 9. Passing is always legal at a nonterminal. Play continues through revisits and stops only at a board terminal.

A pure strategy chooses a permitted move at each legal history on its turn. Let <span class="math-inline">&#92;(&#92;operatorname{Win}(&#92;Pi)&#92;)</span> be the configurations from which A can force capture under condition <span class="math-inline">&#92;(&#92;Pi&#92;)</span>. Both players know the condition and its parameter at the start.

<div class="math-display">
\[
\begin{aligned}
x\in\operatorname{Win}(\Pi)
&amp;\iff \exists\sigma_A\ \forall\sigma_D\ \exists i\ge 0:\\
&amp;\qquad T(c_i)=\mathrm{Dead}
\end{aligned}
\]
</div>

Here <span class="math-inline">&#92;(c&#95;i&#92;)</span> ranges over configurations on the resulting play, including <span class="math-inline">&#92;(c&#95;0=x&#92;)</span>. Infinite play fails capture.

## 9. Delay and guaranteed capture {#9-delay}

For <span class="math-inline">&#92;(k,N&#92;in&#92;mathbb N&#95;0&#92;)</span>, consider the two conditions separately.

| Condition | Who may pay | Restriction |
| --- | --- | --- |
| <span class="math-inline">&#92;(&#92;Pi^A&#95;k&#92;)</span> | A only | D must have passed fewer than <span class="math-inline">&#92;(k&#92;)</span> times before A’s first payment. No restriction thereafter. |
| <span class="math-inline">&#92;(&#92;Pi^D&#95;N&#92;)</span> | D only | Only during the first <span class="math-inline">&#92;(N&#92;)</span> plies. Count both players’ moves, including passes. |

Capture without payment always counts. There is no time limit on capture. Both zero settings prohibit all payments.

<div class="math-display">
\[
\begin{aligned}
L_k&amp;=\operatorname{Win}(\Pi^A_k) &amp;
\delta(x)&amp;=\min\{k\mid x\in L_k\}\\
W_N&amp;=\operatorname{Win}(\Pi^D_N) &amp;
\operatorname{Kill}(x)&amp;\iff\forall N:\ x\in W_N
\end{aligned}
\]
</div>

Take <span class="math-inline">&#92;(&#92;min&#92;varnothing=+&#92;infty&#92;)</span>. Inclusion of the permitted moves gives

<div class="math-display">
\[
\cdots\subseteq W_2\subseteq W_1\subseteq
\boxed{W_0=L_0}
\subseteq L_1\subseteq L_2\subseteq\cdots
\]
</div>

Kill(x) denotes [guaranteed capture](auxiliary.md#kill) from configuration x. The auxiliary ruling is Dead if the attacker has guaranteed capture from the defender start d.

By the inclusions above, <span class="math-inline">&#92;(&#92;operatorname{Kill}(x)&#92;)</span> implies <span class="math-inline">&#92;(&#92;delta(x)=0&#92;)</span>. The converse fails.

In [bent four](examples.md#bent/aux/5), play Black A8, White D9, Black B9, White A9, Black A8. With no threats for White, Black can capture without paying, so δ = 0. If White can pay for just one more move, White can recapture at A9 instead of passing and [escape](calculation.md#escape) to a position with δ = 1. Thus Kill fails at the position after move five.

[Finite evaluation](calculation.md) · [A stationary strategy without knowing the deadline](properties.md#expiry)

## 10. Adjudication and resistance {#10-adjudication}

For the pair <span class="math-inline">&#92;(a,d&#92;)</span> in section 8, use the defender start <span class="math-inline">&#92;(d&#92;)</span> to decide the outcome. Auxiliary moves contribute no events to the main streams.

<div class="math-display">
\[
\mathcal R_s(a,d)=
\begin{cases}
\mathrm{Dead}&amp;\operatorname{Kill}(d)\\
\mathrm{Alive}&amp;\delta(d)=+\infty\\
\mathrm{Ko}_s\!\left(\dfrac{\delta(a)+\delta(d)}{2}\right)&amp;\text{otherwise}
\end{cases}
\]
</div>

In the ko case [the two delays](properties.md#delay-order) satisfy <span class="math-inline">&#92;(0&#92;le&#92;delta(a)&#92;le&#92;delta(d)&lt;+&#92;infty&#92;)</span>. Their mean is the resistance <span class="math-inline">&#92;(&#92;rho&#92;)</span>.

At a revisit compare the lap balance <span class="math-inline">&#92;(&#92;Delta&#92;)</span> to <span class="math-inline">&#92;(0=(0,0)&#92;)</span> in lexicographic order.

<div class="math-display">
\[
J(s)=\begin{cases}
\mathrm{Alive}&amp;\Delta&gt;_{\mathrm{lex}}0\\
\mathrm{Dead}&amp;\Delta&lt;_{\mathrm{lex}}0\\
\mathrm{Ko}_s(0)&amp;\Delta=0,\ v_k\ne\varepsilon\\
\mathrm{Alive}&amp;\Delta=0,\ v_k=v_p=\varepsilon\\
\mathcal R_s(a,d)&amp;\Delta=0,\ v_k=\varepsilon,\ v_p\ne\varepsilon
\end{cases}
\]
</div>

See also · [Auxiliary ruling](auxiliary.md)

## 11. Solution {#11-solution}

Use the first applicable row. Board terminals and revisits end play. Otherwise A minimizes and D maximizes.

<div class="math-display">
\[
V(s)=\begin{cases}
T(c_n)&amp; T(c_n)\ne\bot\\
J(s)&amp; \operatorname{Revisit}(s)\\
\min_{m\in L(c_n)}V(\operatorname{Next}(s,m))&amp; t(c_n)=A\\
\max_{m\in L(c_n)}V(\operatorname{Next}(s,m))&amp; t(c_n)=D
\end{cases}
\]
</div>

At the end of play the optimal move set is empty. Otherwise every move attaining the value is optimal.

<div class="math-display">
\[
\begin{aligned}
M^*(s)&amp;=\{m\in L(c_n)\mid V(\operatorname{Next}(s,m))=V(s)\}\\
\operatorname{Solve}(I)&amp;=(V(s_0),M^*(s_0))\\
\operatorname{Unique}(I)&amp;\iff |M^*(s_0)|=1
\end{aligned}
\]
</div>

<a id="ruling-examples"></a>
<a id="12-finite-evaluation"></a>
<a id="appendix-a"></a>

[Worked examples](examples.md) · [Mathematical properties](properties.md) · [Finite evaluation](calculation.md)
