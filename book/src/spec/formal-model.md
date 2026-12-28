# Formal definitions

Published baseline 1.0.0 · [Pass loops and delay (2.0.0-draft.2)](../v2/model.md)

**Normative English text** · [Terminology](terminology.md)

<!-- ANCHOR: board-rules -->
## 1. Primitives and Problem

Let <span class="math-inline">&#92;(w,h&#92;)</span> denote the width and height of the board in intersections, and let <span class="math-inline">&#92;(X&#92;)</span> be the set of intersections. For points <span class="math-inline">&#92;(q,r&#92;)</span>, the sum of the absolute coordinate differences is <span class="math-inline">&#92;(&#92;&#124;q-r&#92;&#124;&#95;1&#92;)</span>. The roles <span class="math-inline">&#92;(A,D&#92;)</span> are attacker and defender, respectively, and <span class="math-inline">&#92;(P&#92;)</span> is the set of roles. For a role <span class="math-inline">&#92;(t&#92;)</span>, the opponent is <span class="math-inline">&#92;(&#92;bar t&#92;)</span>. An empty point has value <span class="math-inline">&#92;(&#92;varnothing&#92;)</span>. The set <span class="math-inline">&#92;(&#92;mathcal B&#95;0&#92;)</span> contains all assignments of a role or an empty point to each intersection.


<div class="math-display">
\[
\begin{aligned}
X&amp;=\{1,\ldots,w\}\times\{1,\ldots,h\},\quad w,h\in\mathbb N_{&gt;0}\\
q\sim r&amp;\iff \|q-r\|_1=1\\
P&amp;=\{A,D\},\quad \bar A=D,\quad \bar D=A\\
\mathcal B_0&amp;=(P\sqcup\{\varnothing\})^X
\end{aligned}
\]
</div>


For a board <span class="math-inline">&#92;(b&#92;)</span> and a role <span class="math-inline">&#92;(t&#92;)</span>, the set of points occupied by that role is <span class="math-inline">&#92;(b^{-1}(t)&#92;)</span>.

The set <span class="math-inline">&#92;(&#92;operatorname{Blocks}&#95;t(b)&#92;)</span> consists of the maximal connected components of <span class="math-inline">&#92;(b^{-1}(t)&#92;)</span>. The string <span class="math-inline">&#92;(&#92;operatorname{Block}&#95;b(q)&#92;)</span> on board <span class="math-inline">&#92;(b&#92;)</span> contains the occupied point <span class="math-inline">&#92;(q&#92;)</span>. For a string <span class="math-inline">&#92;(U&#92;)</span>, the set <span class="math-inline">&#92;(&#92;operatorname{Lib}&#95;b(U)&#92;)</span> consists of its liberties. The set <span class="math-inline">&#92;(B&#92;)</span> contains exactly the boards on which every string has a liberty.


<div class="math-display">
\[
\begin{aligned}
\operatorname{Lib}_b(U)&amp;=\{r\in X\mid b(r)=\varnothing,\ \exists q\in U:q\sim r\}\\
B&amp;=\{b\in\mathcal B_0\mid\forall t\in P,\ \forall U\in\operatorname{Blocks}_t(b):\operatorname{Lib}_b(U)\ne\varnothing\}
\end{aligned}
\]
</div>


The problem input <span class="math-inline">&#92;(I&#92;)</span> specifies the initial board <span class="math-inline">&#92;(b&#95;0&#92;)</span>, the playable region <span class="math-inline">&#92;(Q&#92;)</span>, a set <span class="math-inline">&#92;(G&#92;)</span> of representative points of distinct initial target strings, and the first player <span class="math-inline">&#92;(t&#95;0&#92;)</span>.

<div class="math-display">
\[
\begin{aligned}
I&amp;=(X,b_0,Q,G,t_0)\\
b_0&amp;\in B,\quad Q\subseteq X,\quad t_0\in P\\
\varnothing\ne G&amp;\subseteq b_0^{-1}(D)\\
\forall g,g'\in G:\quad g\ne g'&amp;\implies\operatorname{Block}_{b_0}(g)\ne\operatorname{Block}_{b_0}(g')
\end{aligned}
\]
</div>


## 2. Board Rules

The map <span class="math-inline">&#92;(a&#91;Y&#92;mapsto v&#93;&#92;)</span> assigns each point of <span class="math-inline">&#92;(Y&#92;)</span> the value <span class="math-inline">&#92;(v&#92;)</span> and agrees with the original map elsewhere.

The symbol `↓` indicates that placement is defined and yields a board under the rules of this section. Section 4 imposes the additional conditions on ko bans and threat use.

Let <span class="math-inline">&#92;(b&#92;)</span> be the board before placement, <span class="math-inline">&#92;(t&#92;)</span> the player making the move, and <span class="math-inline">&#92;(q&#92;)</span> the point of placement. The board <span class="math-inline">&#92;(a&#92;)</span> includes the new stone. The board <span class="math-inline">&#92;(d&#92;)</span> results from removing captured opposing stones.


<div class="math-display">
\[
\begin{aligned}
\operatorname{Put}(b,t,q)&amp;=b[q\mapsto t]\\
\operatorname{Captured}(a,t)&amp;=\bigcup\{U\in\operatorname{Blocks}_{\bar t}(a)\mid\operatorname{Lib}_a(U)=\varnothing\}\\
a&amp;=\operatorname{Put}(b,t,q)\\
d&amp;=a[\operatorname{Captured}(a,t)\mapsto\varnothing]
\end{aligned}
\]
</div>


<div class="math-display">
\[
\operatorname{Place}:B\times P\times Q\rightharpoonup B
\]
</div>


<div class="math-display">
\[
\operatorname{Place}(b,t,q)=\begin{cases}
d&amp; b(q)=\varnothing\ \land\ \operatorname{Lib}_d(\operatorname{Block}_d(q))\ne\varnothing\\
\text{undefined}&amp;\text{otherwise}
\end{cases}
\]
</div>


## 3. Board Termination

Let <span class="math-inline">&#92;(R&#92;)</span> be the set of surviving target markers and <span class="math-inline">&#92;(b'&#92;)</span> the board after placement. The set <span class="math-inline">&#92;(Q^*&#92;)</span> contains all finite sequences of points in the playable region, including the empty sequence.


<div class="math-display">
\[
\begin{aligned}
R&amp;\subseteq G,\qquad R\subseteq b^{-1}(D)\\
\operatorname{Remain}(R,b')&amp;=R\cap (b')^{-1}(D)
\end{aligned}
\]
</div>


<div class="math-display">
\[
\mathcal A_Q(b)=\left\{(q_1,\ldots,q_n)\in Q^*\ \middle|\ \begin{array}{l}
b^{(0)}=b,\\
b^{(i)}=\operatorname{Place}(b^{(i-1)},A,q_i)\downarrow\quad(1\le i\le n)
\end{array}\right\}
\]
</div>


For a hypothetical sequence <span class="math-inline">&#92;(z&#92;)</span>, the resulting board is <span class="math-inline">&#92;(b&#95;z=b^{(&#124;z&#124;)}&#92;)</span>. These placements use no alternation of turns, ko bans, resources, revisit rules or termination tests.

<div class="math-display">
\[
\operatorname{UL}_Q(b,g)\iff \forall z\in\mathcal A_Q(b):\ b_z(g)=D
\]
</div>


The board test <span class="math-inline">&#92;(T(b,R)&#92;)</span> returns <span class="math-inline">&#92;(&#92;mathrm{Dead}&#92;)</span> for death, <span class="math-inline">&#92;(&#92;mathrm{Alive}&#92;)</span> for life and <span class="math-inline">&#92;(&#92;bot&#92;)</span> when the board alone does not determine the outcome.

<div class="math-display">
\[
T(b,R)=\begin{cases}
\mathrm{Dead}&amp;R=\varnothing\\
\mathrm{Alive}&amp;\exists g\in R:\operatorname{UL}_Q(b,g)\\
\bot&amp;\text{otherwise}
\end{cases}
\]
</div>
<!-- ANCHOR_END: board-rules -->


## 4. Configuration and Legal Moves

The power set <span class="math-inline">&#92;(&#92;mathcal P(U)&#92;)</span> consists of all subsets of <span class="math-inline">&#92;(U&#92;)</span>. A configuration <span class="math-inline">&#92;(c&#92;)</span> belongs to the set <span class="math-inline">&#92;(C&#92;)</span> of configurations. The set <span class="math-inline">&#92;(K&#92;)</span> contains the banned points. The flags <span class="math-inline">&#92;(e&#95;p,e&#95;k&#92;)</span> indicate whether the pass and ko resources, respectively, are enabled (1) or disabled (0). The player to move is <span class="math-inline">&#92;(t&#92;)</span>. The move set <span class="math-inline">&#92;(M&#92;)</span> contains passes and placements, and <span class="math-inline">&#92;(m&#92;)</span> denotes a move.


<div class="math-display">
\[
\begin{aligned}
C&amp;=B\times P\times\mathcal P(Q)\times\{0,1\}^2\times\mathcal P(G)\\
c&amp;=(b,t,K,e_p,e_k,R)\\
c_0&amp;=(b_0,t_0,\varnothing,1,1,G)\\
M&amp;=\{\mathrm{Pass}\}\sqcup\{\mathrm{Play}(q)\mid q\in Q\}
\end{aligned}
\]
</div>


<div class="math-display">
\[
L(c)=\{\mathrm{Pass}\}\cup\left\{\mathrm{Play}(q)\ \middle|\ \begin{array}{l}
q\in Q,\ \operatorname{Place}(b,t,q)\downarrow,\\
q\notin K\lor e_k=1
\end{array}\right\}
\]
</div>


<div class="math-display">
\[
\delta(c,\mathrm{Pass})=(b,\bar t,\varnothing,e_p,e_k,R)
\]
</div>


<div class="math-display">
\[
\begin{aligned}
b'&amp;=\operatorname{Place}(b,t,q)\\
K'&amp;=\{r\in Q\mid\operatorname{Place}(b',\bar t,r)\downarrow,\ \operatorname{Place}(b',\bar t,r)=b\}\\
\delta(c,\mathrm{Play}(q))&amp;=(b',\bar t,K',e_p,e_k,\operatorname{Remain}(R,b'))
\end{aligned}
\]
</div>


The transition <span class="math-inline">&#92;(&#92;delta&#92;)</span> is defined for <span class="math-inline">&#92;(m&#92;in L(c)&#92;)</span>. The following rules apply only to reachable configurations <span class="math-inline">&#92;(c&#92;)</span>.

## 5. Resources and History

The resource index <span class="math-inline">&#92;(r&#92;)</span> is <span class="math-inline">&#92;(p&#92;)</span> for passes and <span class="math-inline">&#92;(k&#92;)</span> for ko threats. The pair <span class="math-inline">&#92;(w(c,m)&#92;)</span> gives the changes in the pass and ko balances, in that order. For an arbitrary pair <span class="math-inline">&#92;(z&#92;)</span>, the component for resource <span class="math-inline">&#92;(r&#92;)</span> is <span class="math-inline">&#92;(z&#95;r&#92;)</span>. The empty sequence is <span class="math-inline">&#92;(&#92;varepsilon&#92;)</span>, concatenation is <span class="math-inline">&#92;(++&#92;)</span>, and <span class="math-inline">&#92;(v^&#92;omega&#92;)</span> denotes infinite repetition of <span class="math-inline">&#92;(v&#92;)</span>. The superscripts `*` and `+` on a set denote all finite sequences and all nonempty finite sequences over that set, respectively.


<div class="math-display">
\[
\begin{aligned}
J&amp;=\{p,k\},\qquad \Gamma=\{-1,+1\}\\
\epsilon(A)&amp;=-1,\quad\epsilon(D)=+1\\
w(c,m)&amp;=\begin{cases}
(\epsilon(t),0)&amp;m=\mathrm{Pass}\land e_p=1\\
(0,-\epsilon(t))&amp;m=\mathrm{Play}(q)\land q\in K\\
(0,0)&amp;\text{otherwise}
\end{cases}
\end{aligned}
\]
</div>


<div class="math-display">
\[
\begin{aligned}
\pi_r(z)&amp;=\begin{cases}[z_r]&amp;z_r\ne0\\\varepsilon&amp;z_r=0\end{cases}\quad(r\in J)\\
\pi_r(z_1\cdots z_n)&amp;=\pi_r(z_1)\cdots\pi_r(z_n)\\
\mathcal T&amp;=\Gamma^*\sqcup\{uv^\omega\mid u\in\Gamma^*,\ v\in\Gamma^+,\ \sum v=0\}
\end{aligned}
\]
</div>


The phase history <span class="math-inline">&#92;(H&#92;)</span> records configurations, moves and changes in balance during the current resource phase. The traces <span class="math-inline">&#92;(&#92;rho&#95;p,&#92;rho&#95;k&#92;)</span> record pass and ko events, respectively. The projection <span class="math-inline">&#92;(&#92;pi&#95;r&#92;)</span> retains only changes to resource <span class="math-inline">&#92;(r&#92;)</span> and omits zero entries. The set of game states is <span class="math-inline">&#92;(S&#92;)</span>.

<div class="math-display">
\[
\begin{aligned}
H&amp;\in(C\times M\times\mathbb Z^2)^*\\
S&amp;=C\times(C\times M\times\mathbb Z^2)^*\times\mathcal T^2\\
s&amp;=(c,H,\rho_p,\rho_k)\in S\\
s_0&amp;=(c_0,[],\varepsilon,\varepsilon)\\
e_r=1&amp;\implies\rho_r\in\Gamma^*
\end{aligned}
\]
</div>


<div class="math-display">
\[
\begin{aligned}
\operatorname{Append}_r(s,z)&amp;=\begin{cases}\rho_r\pi_r(z)&amp;e_r=1\\\rho_r&amp;e_r=0\end{cases}\\
\operatorname{Next}(s,m)&amp;=\bigl(\delta(c,m),\ H\mathbin{+\!+}[(c,m,w(c,m))],\\
&amp;\qquad \operatorname{Append}_p(s,w(c,m)),\operatorname{Append}_k(s,w(c,m))\bigr)
\end{aligned}
\]
</div>


## 6. First Revisit and Deactivation

Let the phase history <span class="math-inline">&#92;(H&#92;)</span> have length <span class="math-inline">&#92;(n&#92;)</span>. The entries <span class="math-inline">&#92;(c&#95;i,m&#95;i,z&#95;i&#92;)</span> are the configuration, move and change in balances at index <span class="math-inline">&#92;(i&#92;)</span>. The set <span class="math-inline">&#92;(K&#95;i&#92;)</span> is the ko ban in <span class="math-inline">&#92;(c&#95;i&#92;)</span>. The index <span class="math-inline">&#92;(j&#92;)</span> is the previous occurrence of the current configuration. The pair <span class="math-inline">&#92;(&#92;Delta&#92;)</span> gives the net changes over the cycle. The counts <span class="math-inline">&#92;(N&#95;p,N&#95;k&#92;)</span> give the numbers of passes and moves using threats, respectively. A bracketed condition contributes 1 if true and 0 otherwise.


<div class="math-display">
\[
\begin{aligned}
H&amp;=[(c_i,m_i,z_i)]_{i=0}^{n-1}\\
\operatorname{Revisit}(s)&amp;\iff\exists j&lt;n:c_j=c\\
j&amp;=\min\{i&lt;n\mid c_i=c\}\quad(\operatorname{Revisit}(s))\\
\Delta&amp;=\sum_{i=j}^{n-1}z_i\\
N_p&amp;=\sum_{i=j}^{n-1}[m_i=\mathrm{Pass}]\\
N_k&amp;=\sum_{i=j}^{n-1}[m_i=\mathrm{Play}(q)\text{ for some }q\in K_i]\\
v_r&amp;=\pi_r(z_j\cdots z_{n-1})
\end{aligned}
\]
</div>


The following operation applies only when <span class="math-inline">&#92;(&#92;Delta=(0,0)&#92;)</span>. The sequence <span class="math-inline">&#92;(v&#95;r&#92;)</span> contains the events for resource <span class="math-inline">&#92;(r&#92;)</span> in the cycle. For an enabled resource, <span class="math-inline">&#92;(u&#95;r&#92;)</span> contains its events from the first move up to the start of the cycle.


<div class="math-display">
\[
\begin{aligned}
\operatorname{Close}(u,v)&amp;=\begin{cases}uv^\omega&amp;v\ne\varepsilon\\u&amp;v=\varepsilon\end{cases}\\
\rho_r^{\mathrm{cl}}(s)&amp;=\begin{cases}\operatorname{Close}(u_r,v_r)&amp;e_r=1,\ \rho_r=u_rv_r\\\rho_r&amp;e_r=0\end{cases}
\end{aligned}
\]
</div>


<div class="math-display">
\[
\begin{aligned}
\operatorname{Off}_p(s)&amp;=((b,t,K,0,e_k,R),[],\rho_p^{\mathrm{cl}}(s),\rho_k)\\
\operatorname{Off}_k(s)&amp;=((b,t,K,e_p,0,R),[],\rho_p,\rho_k^{\mathrm{cl}}(s))
\end{aligned}
\]
</div>


The two traces form an ordered pair <span class="math-inline">&#92;( (&#92;rho&#95;p,&#92;rho&#95;k) &#92;)</span>. Each trace has its own event index.


The set <span class="math-inline">&#92;(S&#95;{&#92;mathrm{reach}}&#92;)</span> consists of the states reachable from the initial state by legal moves and automatic transitions. The relation <span class="math-inline">&#92;(s&#92;to s'&#92;)</span> denotes a transition permitted by the inspection rule in Section 8.

<div class="math-display">
\[
\begin{gathered}
\forall s\in S_{\mathrm{reach}},\ \forall r\in\{p,k\}:\quad \rho_r\in\mathcal T,\\
 e_r=0\ \land\ s\to s'\quad\Longrightarrow\quad e'_r=0\ \land\ \rho'_r=\rho_r,\\
 \rho_r\in\Gamma^*\ \text{or}\ \rho_r=u_r v_r^\omega\quad (v_r\ne\varepsilon,\ \sum v_r=0).
\end{gathered}
\]
</div>


<!-- ANCHOR: stream-values -->
## 7. Valuation

Let <span class="math-inline">&#92;(x&#92;)</span> denote a resource trace and let its event at index <span class="math-inline">&#92;(i&#92;)</span> be <span class="math-inline">&#92;(x&#95;i&#92;)</span>. A finite trace is extended by zeros. The balance <span class="math-inline">&#92;(S&#95;x(n)&#92;)</span> is the sum of the first <span class="math-inline">&#92;(n&#92;)</span> events. Its long-run mean is <span class="math-inline">&#92;(&#92;mu(x)&#92;)</span> and its first-order correction is <span class="math-inline">&#92;(&#92;beta(x)&#92;)</span>. The variable <span class="math-inline">&#92;(N&#92;)</span> counts the terms in the average. In <span class="math-inline">&#92;(&#92;Phi(x,y)&#92;)</span>, <span class="math-inline">&#92;(x&#92;)</span> is the pass trace and <span class="math-inline">&#92;(y&#92;)</span> the ko trace. The comparison order is pass mean <span class="math-inline">&#92;(&#92;mu&#95;p&#92;)</span>, ko mean <span class="math-inline">&#92;(&#92;mu&#95;k&#92;)</span>, pass correction <span class="math-inline">&#92;(&#92;beta&#95;p&#92;)</span> and ko correction <span class="math-inline">&#92;(&#92;beta&#95;k&#92;)</span>.


<div class="math-display">
\[
\begin{aligned}
S_x(n)&amp;=\sum_{i=1}^n x_i\\
\mu(x)&amp;=\lim_{N\to\infty}\frac1N\sum_{n=1}^N S_x(n)\\
\beta(x)&amp;=\lim_{N\to\infty}\frac1N\sum_{j=1}^N\sum_{n=1}^j(S_x(n)-\mu(x))\\
\Phi(x,y)&amp;=(\mu(x),\mu(y),\beta(x),\beta(y))\in\mathbb Q^4
\end{aligned}
\]
</div>
<!-- ANCHOR_END: stream-values -->


Let <span class="math-inline">&#92;(W&#92;)</span> be the set of game values. The symbols <span class="math-inline">&#92;(a,b&#92;)</span> denote four-component tuples. The lexicographic order <span class="math-inline">&#92;(&#92;le&#95;{&#92;mathrm{lex}}&#92;)</span> compares them at the first component at which they differ, from left to right.

<div class="math-display">
\[
\begin{aligned}
W&amp;=\{\mathrm{Dead}\}\sqcup\{\mathrm{Ko}(a)\mid a\in\mathbb Q^4\}\sqcup\{\mathrm{Alive}\}\\
\mathrm{Dead}&amp;\prec\mathrm{Ko}(a)\prec\mathrm{Alive}\\
\mathrm{Ko}(a)\preceq\mathrm{Ko}(b)&amp;\iff a\le_{\mathrm{lex}}b
\end{aligned}
\]
</div>


<!-- ANCHOR: closed-forms -->
### Closed forms

The coefficients admit finite expressions. Write <span class="math-inline">&#92;(S&#95;i&#92;)</span> for <span class="math-inline">&#92;(S&#95;x(i)&#92;)</span>. Let <span class="math-inline">&#92;(A&#95;n&#92;)</span> be the sum of the first <span class="math-inline">&#92;(n&#92;)</span> cumulative balances and <span class="math-inline">&#92;(B&#95;n&#92;)</span> the sum of the first <span class="math-inline">&#92;(n&#92;)</span> terms <span class="math-inline">&#92;(A&#95;i&#92;)</span>. Set <span class="math-inline">&#92;(S&#95;0=A&#95;0=B&#95;0=0&#92;)</span>. For a finite trace, <span class="math-inline">&#92;(n&#92;)</span> is its length. For an eventually periodic trace, <span class="math-inline">&#92;(m&#92;)</span> is the prefix length, <span class="math-inline">&#92;(&#92;ell&gt;0&#92;)</span> is the period length and <span class="math-inline">&#92;(n=m+&#92;ell&#92;)</span> is the combined length of the prefix and one period. The sum over one period is zero, so <span class="math-inline">&#92;(S&#95;n=S&#95;m&#92;)</span>.

<div class="math-display">
\[
A_n=\sum_{i=1}^n S_i,\qquad B_n=\sum_{i=1}^n A_i
\]
</div>

<div class="math-display">
\[
\text{finite:}\quad \mu=S_n,\quad \beta=A_n-nS_n
\]
</div>

<div class="math-display">
\[
\text{periodic:}\quad \mu=\frac{A_n-A_m}{\ell},\quad \beta=\frac{B_n-B_m}{\ell}-\mu\left(m+\frac{\ell+1}{2}\right)
\]
</div>

Both coefficients are rational for finite and eventually periodic traces. The period need not be minimal.
<!-- ANCHOR_END: closed-forms -->

## 8. Game Semantics

The set <span class="math-inline">&#92;(&#92;mathcal O&#92;)</span> contains the possible inspection results. The result <span class="math-inline">&#92;(&#92;mathrm{Finish}&#92;)</span> terminates play, <span class="math-inline">&#92;(&#92;mathrm{Continue}&#92;)</span> disables a resource and continues play, and <span class="math-inline">&#92;(&#92;mathrm{Choose}&#92;)</span> requires a legal move. The function <span class="math-inline">&#92;(F(s)&#92;)</span> adjudicates a revisit.


<div class="math-display">
\[
\begin{aligned}
\mathcal O&amp;=\mathrm{Finish}(W)\sqcup\mathrm{Continue}(S)\sqcup\mathrm{Choose}(\mathcal P(M))\\
F(s)&amp;=\begin{cases}
\mathrm{Finish}(\mathrm{Alive})&amp;\Delta&gt;_{\mathrm{lex}}(0,0)\\
\mathrm{Finish}(\mathrm{Dead})&amp;\Delta&lt;_{\mathrm{lex}}(0,0)\\
\mathrm{Finish}(\mathrm{Ko}(\Phi(\rho_p^{\mathrm{cl}},\rho_k^{\mathrm{cl}})))&amp;N_k&gt;0\\
\mathrm{Finish}(\mathrm{Alive})&amp;N_p=0\\
\mathrm{Continue}(\operatorname{Off}_p(s))&amp;e_p=1\\
\mathrm{Continue}(\operatorname{Off}_k(s))&amp;e_k=1\\
\mathrm{Finish}(\mathrm{Alive})&amp;\text{otherwise}
\end{cases}
\end{aligned}
\]
</div>


The first applicable branch takes precedence. No transition follows <span class="math-inline">&#92;(&#92;mathrm{Finish}&#92;)</span>.


<div class="math-display">
\[
\operatorname{Inspect}(s)=\begin{cases}
\mathrm{Finish}(T(b,R))&amp;T(b,R)\ne\bot\\
F(s)&amp;\operatorname{Revisit}(s)\\
\mathrm{Choose}(L(c))&amp;\text{otherwise}
\end{cases}
\]
</div>


## 9. Solution

The value <span class="math-inline">&#92;(V(s)&#92;)</span> is the minimax value of state <span class="math-inline">&#92;(s&#92;)</span>. The set <span class="math-inline">&#92;(M^*(s)&#92;)</span> contains its optimal moves. The terminal value is <span class="math-inline">&#92;(w&#92;)</span> and the state after deactivation is <span class="math-inline">&#92;(s'&#92;)</span>.


<div class="math-display">
\[
V(s)=\begin{cases}
w&amp;\operatorname{Inspect}(s)=\mathrm{Finish}(w)\\
V(s')&amp;\operatorname{Inspect}(s)=\mathrm{Continue}(s')\\
\min_{m\in L(c)}V(\operatorname{Next}(s,m))&amp;\operatorname{Inspect}(s)=\mathrm{Choose}(L(c)),\ t=A\\
\max_{m\in L(c)}V(\operatorname{Next}(s,m))&amp;\operatorname{Inspect}(s)=\mathrm{Choose}(L(c)),\ t=D
\end{cases}
\]
</div>


<div class="math-display">
\[
M^*(s)=\begin{cases}
\varnothing&amp;\operatorname{Inspect}(s)=\mathrm{Finish}(w)\\
M^*(s')&amp;\operatorname{Inspect}(s)=\mathrm{Continue}(s')\\
\{m\in L(c)\mid V(\operatorname{Next}(s,m))=V(s)\}&amp;\operatorname{Inspect}(s)=\mathrm{Choose}(L(c))
\end{cases}
\]
</div>


<div class="math-display">
\[
\operatorname{Solve}(I)=(V(s_0),M^*(s_0)),\qquad \operatorname{Unique}(I)\iff |M^*(s_0)|=1
\]
</div>


The set <span class="math-inline">&#92;(&#92;mathcal H&#95;t&#92;)</span> consists of all play histories ending in a state where inspection returns <span class="math-inline">&#92;(&#92;mathrm{Choose}&#92;)</span> and the player to move is <span class="math-inline">&#92;(t&#92;)</span>. For a play history <span class="math-inline">&#92;(h&#92;)</span>, its final state is <span class="math-inline">&#92;(s&#95;h&#92;)</span> and the corresponding configuration is <span class="math-inline">&#92;(c&#95;h&#92;)</span>.


<div class="math-display">
\[
\Sigma_t=\{\sigma_t:\mathcal H_t\to M\mid\forall h\in\mathcal H_t:\sigma_t(h)\in L(c_h)\}
\]
</div>


[Mathematical properties](../verification/termination.md)
