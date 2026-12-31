# Formal definitions

**3.0.0 · Normative English text**

<a id="topics"></a>

| Definitions | Specification topics |
| --- | --- |
| [§1 Problem](#1-primitives-and-problem) | [Playable region](problem.md) |
| [§2 Placement](#2-board-rules) · [§3 Board termination](#3-board-termination) | [Termination](board.md) |
| [§4 Legal moves](#4-configuration-and-legal-moves) · [§5 Resources and history](#5-resources-and-history) · [§6 First revisit](#6-first-revisit) | [First revisit](state.md) |
| [§8 Auxiliary game](#8-auxiliary-game) · [§9 Delay and guaranteed capture](#9-delay) · [§10 Adjudication](#10-adjudication) | [Auxiliary ruling](auxiliary.md) |
| [§7 Valuation](#7-resource-valuation) · [§10 Adjudication](#10-adjudication) | [Resistance](valuation.md) |
| [§11 Solution](#11-solution) | [Mathematical properties](properties.md) |

## 1. Primitives and problem {#1-primitives-and-problem}

### Board and stone arrangements

Write <span class="math-inline">&#92;(X&#92;)</span> for the intersections and <span class="math-inline">&#92;(&#92;sim&#92;)</span> for adjacency. The roles are attacker <span class="math-inline">&#92;(A&#92;)</span> and defender <span class="math-inline">&#92;(D&#92;)</span>. An empty point has value <span class="math-inline">&#92;(&#92;varnothing&#92;)</span>.

<div class="math-display">
\[
\begin{aligned}
X&amp;=\{1,\ldots,n_x\}\times\{1,\ldots,n_y\},\qquad n_x,n_y\in\mathbb N_{&gt;0}\\
q\sim r&amp;\iff |q_1-r_1|+|q_2-r_2|=1\\
P&amp;=\{A,D\},\qquad \bar A=D,\quad \bar D=A\\
b&amp;\in\mathcal B_0=(P\sqcup\{\varnothing\})^X
\end{aligned}
\]
</div>

Let <span class="math-inline">&#92;(&#92;operatorname{Blocks}&#95;t(b)&#92;)</span> be the maximal connected components (strings) of <span class="math-inline">&#92;(b^{-1}(t)&#92;)</span> and <span class="math-inline">&#92;(&#92;operatorname{Block}&#95;b(q)&#92;)</span> the string containing an occupied point <span class="math-inline">&#92;(q&#92;)</span>. Write <span class="math-inline">&#92;(&#92;operatorname{Lib}&#95;b(F)&#92;)</span> for the liberties of string <span class="math-inline">&#92;(F&#92;)</span>.

<div class="math-display">
\[
\begin{aligned}
\operatorname{Lib}_b(F)&amp;=\{r\in X\mid b(r)=\varnothing,\ \exists q\in F:q\sim r\}\\
B&amp;=\{b\in\mathcal B_0\mid \forall t\in P,\ \forall F\in\operatorname{Blocks}_t(b):
\operatorname{Lib}_b(F)\ne\varnothing\}
\end{aligned}
\]
</div>

### Input constraints

Write <span class="math-inline">&#92;(b&#95;0&#92;)</span> for the initial arrangement, <span class="math-inline">&#92;(Q&#92;)</span> for the playable region, <span class="math-inline">&#92;(G&#92;)</span> for the target representatives and <span class="math-inline">&#92;(t&#95;0&#92;)</span> for the initial turn.

<div class="math-display">
\[
\begin{aligned}
I&amp;=(X,b_0,Q,G,t_0)\\
b_0&amp;\in B,\qquad Q\subseteq X,\qquad t_0\in P\\
\varnothing\ne G&amp;\subseteq b_0^{-1}(D)\\
\forall g,g'\in G:\quad g\ne g'&amp;\implies\operatorname{Block}_{b_0}(g)\ne\operatorname{Block}_{b_0}(g')
\end{aligned}
\]
</div>

## 2. Board rules {#2-board-rules}

Write <span class="math-inline">&#92;(b[Y&#92;mapsto v]&#92;)</span> for the update of just the points in <span class="math-inline">&#92;(Y&#92;)</span> to <span class="math-inline">&#92;(v&#92;)</span>. The symbol <span class="math-inline">&#92;(&#92;downarrow&#92;)</span> denotes definedness.

<div class="math-display">
\[
\operatorname{Place}:B\times P\times Q\rightharpoonup B
\]
</div>

For <span class="math-inline">&#92;(b&#92;in B&#92;)</span>, <span class="math-inline">&#92;(t&#92;in P&#92;)</span> and <span class="math-inline">&#92;(q&#92;in Q&#92;)</span>, write <span class="math-inline">&#92;(b^+&#92;)</span> for the arrangement after placing the stone and <span class="math-inline">&#92;(b^-&#92;)</span> for the arrangement after captures.

<div class="math-display">
\[
\begin{aligned}
b^+&amp;=b[\{q\}\mapsto t]\\
C&amp;=\bigcup\{F\in\operatorname{Blocks}_{\bar t}(b^+)\mid\operatorname{Lib}_{b^+}(F)=\varnothing\}\\
b^-&amp;=b^+[C\mapsto\varnothing]
\end{aligned}
\]
</div>

<div class="math-display">
\[
\operatorname{Place}(b,t,q)=\begin{cases}
b^-&amp; b(q)=\varnothing\ \land\ \operatorname{Lib}_{b^-}(\operatorname{Block}_{b^-}(q))\ne\varnothing\\
\text{undefined}&amp;\text{otherwise}
\end{cases}
\]
</div>

## 3. Board termination {#3-board-termination}

Let <span class="math-inline">&#92;(R&#92;)</span> be the surviving target representatives and <span class="math-inline">&#92;(b^{&#92;prime}&#92;)</span> the arrangement after a placement.

<div class="math-display">
\[
\begin{aligned}
R&amp;\subseteq G\cap b^{-1}(D)\\
\operatorname{Remain}(R,b')&amp;=R\cap (b')^{-1}(D)
\end{aligned}
\]
</div>

Write <span class="math-inline">&#92;(Q^&#42;&#92;)</span> for the finite sequences over <span class="math-inline">&#92;(Q&#92;)</span>, including <span class="math-inline">&#92;(&#92;varepsilon&#92;)</span>, and <span class="math-inline">&#92;(zq&#92;)</span> for <span class="math-inline">&#92;(z&#92;)</span> with <span class="math-inline">&#92;(q&#92;)</span> appended. Define consecutive attacking placements and unconditional life by

<div class="math-display">
\[
\begin{aligned}
b_\varepsilon&amp;=b,\qquad b_{zq}=\begin{cases}
\operatorname{Place}(b_z,A,q)&amp;b_z\downarrow\\
\text{undefined}&amp;\text{otherwise}
\end{cases}\\
\mathcal A_Q(b)&amp;=\{z\in Q^*\mid b_z\downarrow\}\\
\operatorname{UL}_Q(b,g)&amp;\iff\forall z\in\mathcal A_Q(b):\ b_z(g)=D,\qquad g\in R
\end{aligned}
\]
</div>

Write <span class="math-inline">&#92;(T&#92;)</span> for the board test and <span class="math-inline">&#92;(&#92;bot&#92;)</span> for a nonterminal result.

<div class="math-display">
\[
T(b,R)=\begin{cases}
\mathrm{Dead}&amp;R=\varnothing\\
\mathrm{Alive}&amp;\exists g\in R:\operatorname{UL}_Q(b,g)\\
\bot&amp;\text{otherwise}
\end{cases}
\]
</div>

## 4. Configuration and legal moves {#4-configuration-and-legal-moves}

In a configuration <span class="math-inline">&#92;(c=(b,t,K,R)&#92;)</span>, let <span class="math-inline">&#92;(K&#92;)</span> be the set of ko bans. Write <span class="math-inline">&#92;(c&#95;{&#92;mathrm{init}}&#92;)</span> for the initial main-game configuration.

<div class="math-display">
\[
\begin{aligned}
\mathcal C&amp;=\{(b,t,K,R)\mid b\in B,\ t\in P,\ K\subseteq Q,\ R\subseteq G\cap b^{-1}(D)\}\\
c_{\mathrm{init}}&amp;=(b_0,t_0,\varnothing,G),\qquad t(c)=t,\qquad T(c)=T(b,R)
\end{aligned}
\]
</div>

Let <span class="math-inline">&#92;(L(c)&#92;)</span> be the legal moves at the configuration. The predicate <span class="math-inline">&#92;(&#92;operatorname{pay}(c,m)&#92;)</span> denotes a payment of one ko threat for <span class="math-inline">&#92;(m&#92;in L(c)&#92;)</span>.

<div class="math-display">
\[
L(c)=\begin{cases}
\varnothing&amp;T(c)\ne\bot\\
\{\mathrm{Pass}\}\cup\{\mathrm{Play}(q)\mid q\in Q,\ \operatorname{Place}(b,t,q)\downarrow\}&amp;T(c)=\bot
\end{cases}
\]
</div>

<div class="math-display">
\[
\operatorname{pay}(c,m)\iff\exists q\in K:\ m=\mathrm{Play}(q)
\]
</div>

The transition <span class="math-inline">&#92;(&#92;tau(c,m)&#92;)</span> is defined only for <span class="math-inline">&#92;(m&#92;in L(c)&#92;)</span>.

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

## 5. Resources and history {#5-resources-and-history}

### Changes on a move

The coordinates of <span class="math-inline">&#92;(w(c,m)&#92;)</span> are passes <span class="math-inline">&#92;(&#92;mathrm p&#92;)</span> and ko threats <span class="math-inline">&#92;(&#92;mathrm k&#92;)</span>, in that order. Positive changes favor the defender.

<div class="math-display">
\[
\begin{aligned}
\operatorname{sgn}(A)&amp;=-1,\qquad\operatorname{sgn}(D)=+1\\
w(c,m)&amp;=\begin{cases}
(\operatorname{sgn}(t(c)),0)&amp;m=\mathrm{Pass}\\
(0,-\operatorname{sgn}(t(c)))&amp;\operatorname{pay}(c,m)\\
(0,0)&amp;\text{otherwise}
\end{cases}
\end{aligned}
\]
</div>

### Histories and states

Write <span class="math-inline">&#92;(s&#92;)</span> for the state after <span class="math-inline">&#92;(n&#92;)</span> moves and <span class="math-inline">&#92;(H&#92;)</span> for its history. Write <span class="math-inline">&#92;([]&#92;)</span> for the empty history and <span class="math-inline">&#92;(++&#92;)</span> for concatenation.

<div class="math-display">
\[
\begin{aligned}
s&amp;=(H,c_n),\qquad H=[(c_i,m_i,z_i)]_{i=0}^{n-1}\\
m_i&amp;\in L(c_i),\qquad z_i=w(c_i,m_i),\qquad c_{i+1}=\tau(c_i,m_i)\\
\operatorname{Next}(s,m)&amp;=(H\mathbin{++}[(c_n,m,w(c_n,m))],\tau(c_n,m))
\end{aligned}
\]
</div>

For a move set <span class="math-inline">&#92;(F(s)&#92;subseteq L(c&#95;n)&#92;)</span>, let <span class="math-inline">&#92;(&#92;operatorname{Reach}&#95;F(x)&#92;)</span> contain the states reachable from <span class="math-inline">&#92;(x&#92;)</span> in finitely many moves. Write <span class="math-inline">&#92;(&#92;to&#95;F^&#42;&#92;)</span> for the reflexive transitive closure.

<div class="math-display">
\[
\begin{aligned}
s\to_F s'&amp;\iff\exists m\in F(s):\ s'=\operatorname{Next}(s,m)\\
\operatorname{Reach}_F(x)&amp;=\{s\mid ([],x)\to_F^*s\}
\end{aligned}
\]
</div>

## 6. First revisit {#6-first-revisit}

Let <span class="math-inline">&#92;(s&#95;0&#92;)</span> be the initial state and <span class="math-inline">&#92;(&#92;mathcal S&#92;)</span> the legal states of the main game. Both players have unlimited ko threats.

<div class="math-display">
\[
\begin{aligned}
\operatorname{Revisit}(s)&amp;\iff c_n\in\{c_i\mid 0\le i&lt;n\}\\
L_{\mathrm{main}}(s)&amp;=\begin{cases}
\varnothing&amp;\operatorname{Revisit}(s)\\
L(c_n)&amp;\text{otherwise}
\end{cases}\\
s_0&amp;=([],c_{\mathrm{init}}),\qquad\mathcal S=\operatorname{Reach}_{L_{\mathrm{main}}}(c_{\mathrm{init}})
\end{aligned}
\]
</div>

### Prefix and lap

At a revisit, let <span class="math-inline">&#92;(j&#92;)</span> be the matching index and <span class="math-inline">&#92;(&#92;Delta&#92;)</span> the lap balance.

<div class="math-display">
\[
\{j\}=\{i\mid 0\le i&lt;n,\ c_i=c_n\},\qquad \Delta=\sum_{i=j}^{n-1}z_i
\]
</div>

For <span class="math-inline">&#92;(r&#92;in&#92;{&#92;mathrm p,&#92;mathrm k&#92;}&#92;)</span>, the prefix <span class="math-inline">&#92;(u&#95;r&#92;)</span> and lap <span class="math-inline">&#92;(v&#95;r&#92;)</span> list the nonzero entries of coordinate <span class="math-inline">&#92;(r&#92;)</span> of <span class="math-inline">&#92;(z&#95;i&#92;)</span> in increasing index order.

<div class="math-display">
\[
\begin{aligned}
u_r&amp;=(z_{i,r}\mid 0\le i&lt;j,\ z_{i,r}\ne0)\\
v_r&amp;=(z_{i,r}\mid j\le i&lt;n,\ z_{i,r}\ne0)
\end{aligned}
\]
</div>

<a id="7-valuation"></a>

## 7. Resource valuation {#7-resource-valuation}

Assume <span class="math-inline">&#92;(&#92;Delta=(0,0)&#92;)</span>. Write <span class="math-inline">&#92;(v^&#92;omega&#92;)</span> for infinite repetition of a nonempty word <span class="math-inline">&#92;(v&#92;)</span>.

<div class="math-display">
\[
x_r=\begin{cases}
u_r&amp;v_r=\varepsilon\\
u_r\,v_r^\omega&amp;v_r\ne\varepsilon
\end{cases}
\]
</div>

Index <span class="math-inline">&#92;(x&#95;r&#92;)</span> from 1 and pad finite streams with zeros.

<div class="math-display">
\[
S_{r,n}=\sum_{i=1}^{n}x_{r,i},\qquad \mu_r=\lim_{N\to\infty}\frac1N\sum_{n=1}^{N}S_{r,n}
\]
</div>

## 8. Auxiliary game {#8-auxiliary-game}

### Two starting configurations

When <span class="math-inline">&#92;(&#92;Delta=(0,0)&#92;)</span>, <span class="math-inline">&#92;(v&#95;{&#92;mathrm k}=&#92;varepsilon&#92;)</span> and <span class="math-inline">&#92;(v&#95;{&#92;mathrm p}&#92;ne&#92;varepsilon&#92;)</span>, write <span class="math-inline">&#92;(a&#92;)</span> and <span class="math-inline">&#92;(d&#92;)</span> for the attacker and defender starts.

<div class="math-display">
\[
c=c_n,\qquad y=\tau(c,\mathrm{Pass}),\qquad (a,d)=\begin{cases}(c,y)&amp;t(c)=A\\(y,c)&amp;t(c)=D\end{cases}
\]
</div>

The pairing pass counts in neither game. Auxiliary moves do not enter the main history.

### Legal moves and strategies

Write <span class="math-inline">&#92;(h=(H,c)&#92;)</span> for an auxiliary state. Both players know the payment condition <span class="math-inline">&#92;(&#92;Pi&#92;)</span> and its parameters at the start.

<div class="math-display">
\[
\begin{aligned}
L_\Pi(h)&amp;=\{m\in L(c)\mid\neg\operatorname{pay}(c,m)\lor\Pi(h)\}\\
\mathcal H_{\Pi,t}(x)&amp;=\{h=(H,c)\in\operatorname{Reach}_{L_\Pi}(x)\mid T(c)=\bot,\ t(c)=t\}
\end{aligned}
\]
</div>

For a start <span class="math-inline">&#92;(x&#92;in&#92;mathcal C&#92;)</span>, let <span class="math-inline">&#92;(&#92;Sigma&#95;{&#92;Pi,t}(x)&#92;)</span> be the pure strategies of player <span class="math-inline">&#92;(t&#92;)</span>.

<div class="math-display">
\[
\Sigma_{\Pi,t}(x)=\prod_{h\in\mathcal H_{\Pi,t}(x)}L_\Pi(h)
\]
</div>

### Forced capture

The strategy pair <span class="math-inline">&#92;((&#92;sigma&#95;A,&#92;sigma&#95;D)&#92;)</span> induces the following play up to board termination.

<div class="math-display">
\[
\begin{aligned}
h_0&amp;=([],x),\qquad h_i=(H_i,c^{(i)})\\
h_{i+1}&amp;=\operatorname{Next}\bigl(h_i,\sigma_{t(c^{(i)})}(h_i)\bigr)
\quad\bigl(T(c^{(i)})=\bot\bigr)
\end{aligned}
\]
</div>

<div class="math-display">
\[
\begin{aligned}
x\in\operatorname{Win}(\Pi)
&amp;\iff\exists\sigma_A\in\Sigma_{\Pi,A}(x)\ \forall\sigma_D\in\Sigma_{\Pi,D}(x)\\
&amp;\qquad\exists i\ge0:\ h_i\downarrow\ \land\ T(c^{(i)})=\mathrm{Dead}
\end{aligned}
\]
</div>

## 9. Delay and guaranteed capture {#9-delay}

Let <span class="math-inline">&#92;(h=(H,c)&#92;)</span>, <span class="math-inline">&#92;(n=&#124;H&#124;&#92;)</span> and <span class="math-inline">&#92;(k,N&#92;in&#92;mathbb N&#95;0=&#92;{0,1,&#92;ldots&#92;}&#92;)</span>. Apply the two conditions separately.

### Delay

Let <span class="math-inline">&#92;(p&#95;D(h)&#92;)</span> count defender passes and <span class="math-inline">&#92;(B&#95;A(h)&#92;)</span> indicate a prior attacker payment.

<div class="math-display">
\[
\begin{aligned}
p_D(h)&amp;=|\{i\mid 0\le i&lt;n,\ t(c_i)=D,\ m_i=\mathrm{Pass}\}|\\
B_A(h)&amp;\iff\exists i:\ 0\le i&lt;n\ \land\ t(c_i)=A\ \land\operatorname{pay}(c_i,m_i)\\
\Pi^A_k(h)&amp;\iff t(c)=A\ \land\ (B_A(h)\lor p_D(h)&lt;k)
\end{aligned}
\]
</div>

<div class="math-display">
\[
\begin{aligned}
L_k&amp;=\operatorname{Win}(\Pi^A_k)\\
\delta(x)&amp;=\min\{k\in\mathbb N_0\mid x\in L_k\},\qquad \min\varnothing=+\infty
\end{aligned}
\]
</div>

### Guaranteed capture

The deadline <span class="math-inline">&#92;(N&#92;)</span> counts both players’ moves, including passes.

<div class="math-display">
\[
\begin{aligned}
\Pi^D_N(h)&amp;\iff t(c)=D\ \land\ n&lt;N\\
W_N&amp;=\operatorname{Win}(\Pi^D_N)\\
\operatorname{Kill}(x)&amp;\iff\forall N\in\mathbb N_0:\ x\in W_N
\end{aligned}
\]
</div>

## 10. Adjudication and resistance {#10-adjudication}

### Ko values and their order

For a revisit state <span class="math-inline">&#92;(s&#92;)</span> with <span class="math-inline">&#92;(&#92;Delta=(0,0)&#92;)</span>, write <span class="math-inline">&#92;(&#92;rho&#92;)</span> for resistance and <span class="math-inline">&#92;(U&#92;)</span> for the effective pass balance.

<div class="math-display">
\[
\begin{aligned}
U&amp;=\mu_{\mathrm p}+\frac{\rho}{2},\qquad \rho\in\tfrac12\mathbb N_0\\
\mathrm{Ko}_s(\rho)&amp;=\mathrm{Ko}(U,\mu_{\mathrm k})
\end{aligned}
\]
</div>

Let <span class="math-inline">&#92;(u,v,u^{&#92;prime},v^{&#92;prime}&#92;in&#92;mathbb Q&#92;)</span> and let <span class="math-inline">&#92;(&#92;le&#95;{&#92;mathrm{lex}}&#92;)</span> denote lexicographic order.

<div class="math-display">
\[
\begin{aligned}
\mathrm{Dead}&amp;\prec\mathrm{Ko}(u,v)\prec\mathrm{Alive}\\
\mathrm{Ko}(u,v)\preceq\mathrm{Ko}(u',v')&amp;\iff (u,v)\le_{\mathrm{lex}}(u',v')
\end{aligned}
\]
</div>

### Auxiliary ruling

Write <span class="math-inline">&#92;(&#92;mathcal R&#95;s(a,d)&#92;)</span> for the auxiliary ruling on the pair <span class="math-inline">&#92;((a,d)&#92;)</span> of section 8.

<div class="math-display">
\[
\mathcal R_s(a,d)=\begin{cases}
\mathrm{Dead}&amp;\operatorname{Kill}(d)\\
\mathrm{Alive}&amp;\delta(d)=+\infty\\
\mathrm{Ko}_s\!\left(\dfrac{\delta(a)+\delta(d)}{2}\right)&amp;\text{otherwise}
\end{cases}
\]
</div>

### First-revisit ruling

Let <span class="math-inline">&#92;(0=(0,0)&#92;)</span>. Compare <span class="math-inline">&#92;(&#92;Delta&#92;)</span> in lexicographic order, passes first and threats second.

<div class="math-display">
\[
J(s)=\begin{cases}
\mathrm{Alive}&amp;\Delta&gt;_{\mathrm{lex}}0\\
\mathrm{Dead}&amp;\Delta&lt;_{\mathrm{lex}}0\\
\mathrm{Ko}_s(0)&amp;\Delta=0,\ v_{\mathrm{k}}\ne\varepsilon\\
\mathrm{Alive}&amp;\Delta=0,\ v_{\mathrm{k}}=v_{\mathrm{p}}=\varepsilon\\
\mathcal R_s(a,d)&amp;\Delta=0,\ v_{\mathrm{k}}=\varepsilon,\ v_{\mathrm{p}}\ne\varepsilon
\end{cases}
\]
</div>

## 11. Solution {#11-solution}

For <span class="math-inline">&#92;(s=(H,c&#95;n)&#92;in&#92;mathcal S&#92;)</span>, define <span class="math-inline">&#92;(V(s)&#92;)</span> by the first applicable row.

<div class="math-display">
\[
V(s)=\begin{cases}
T(c_n)&amp;T(c_n)\ne\bot\\
J(s)&amp;\operatorname{Revisit}(s)\\
\min_{m\in L_{\mathrm{main}}(s)}V(\operatorname{Next}(s,m))&amp;t(c_n)=A\\
\max_{m\in L_{\mathrm{main}}(s)}V(\operatorname{Next}(s,m))&amp;t(c_n)=D
\end{cases}
\]
</div>

Write <span class="math-inline">&#92;(M^&#42;(s)&#92;)</span> for the optimal move set and <span class="math-inline">&#92;(&#92;operatorname{Solve}(I)&#92;)</span> for the solution of problem <span class="math-inline">&#92;(I&#92;)</span>.

<div class="math-display">
\[
\begin{aligned}
M^*(s)&amp;=\{m\in L_{\mathrm{main}}(s)\mid V(\operatorname{Next}(s,m))=V(s)\}\\
\operatorname{Solve}(I)&amp;=(V(s_0),M^*(s_0))\\
\operatorname{Unique}(I)&amp;\iff |M^*(s_0)|=1
\end{aligned}
\]
</div>

<a id="ruling-examples"></a>
<a id="12-finite-evaluation"></a>
<a id="appendix-a"></a>
