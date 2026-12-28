# Formal definitions

**2.0.0 · Normative English text** · [Introduction](model.md)

[Terminology](terminology.md) · [First revisit](#6-first-revisit) · [Auxiliary game](#8-auxiliary-game) · [Delay](#9-delay) · [Adjudication](#10-adjudication) · [Solution](#11-solution)

{{#include ../spec/formal-model.md:board-rules}}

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

For <span class="math-inline">&#92;(m&#92;in L(c)&#92;)</span>, <span class="math-inline">&#92;(&#92;operatorname{pay}(c,m)&#92;)</span> holds exactly when <span class="math-inline">&#92;(m=&#92;mathrm{Play}(q)&#92;)</span> and <span class="math-inline">&#92;(q&#92;in K&#92;)</span>. This move uses one external ko threat. In the main game either side may pay any number of times. Section 8 restricts who may pay in the auxiliary games. The following transitions apply only to legal moves.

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

<a id="7-valuation"></a>

## 7. Resource Valuation

For each finite or eventually periodic trace <span class="math-inline">&#92;(x&#92;)</span> from section 6, index its events from 1. Pad a finite trace with zeros. <span class="math-inline">&#92;(S&#95;x(n)&#92;)</span> is the balance after <span class="math-inline">&#92;(n&#92;)</span> events. Define its long-run mean <span class="math-inline">&#92;(&#92;mu&#92;)</span> and first-order correction <span class="math-inline">&#92;(&#92;beta&#92;)</span> by Cesàro averages.

<div class="math-display">
\[
\begin{aligned}
S_x(n)&amp;=\sum_{i=1}^n x_i\\
\mu(x)&amp;=\lim_{N\to\infty}\frac1N\sum_{n=1}^N S_x(n)\\
\beta(x)&amp;=\lim_{N\to\infty}\frac1N\sum_{j=1}^N\sum_{n=1}^j(S_x(n)-\mu(x))
\end{aligned}
\]
</div>

{{#include ../spec/formal-model.md:closed-forms}}

### Order of values

Let <span class="math-inline">&#92;(&#92;mathbb N&#95;0=&#92;{0,1,&#92;ldots&#92;}&#92;)</span>. Compare ko scores lexicographically over exact rationals. Section 10 supplies the resistance <span class="math-inline">&#92;(&#92;eta&#92;)</span>.

<div class="math-display">
\[
\begin{aligned}
\operatorname{KoScore}(s,\eta)&amp;=\mathrm{Ko}(\mu(x_p),\mu(x_k),\eta,\beta(x_p),\beta(x_k))\\
W&amp;=\{\mathrm{Dead}\}\sqcup\{\mathrm{Ko}(v)\mid v\in\mathbb Q^2\times\tfrac12\mathbb N_0\times\mathbb Q^2\}\sqcup\{\mathrm{Alive}\}\\
\mathrm{Dead}&amp;\prec\mathrm{Ko}(v)\prec\mathrm{Alive}\\
\mathrm{Ko}(v)\preceq\mathrm{Ko}(v')&amp;\iff v\le_{\mathrm{lex}}v'
\end{aligned}
\]
</div>

## 8. Auxiliary Game

### Two starting configurations

For a balanced lap with passes and no payments, put <span class="math-inline">&#92;(c=c&#95;n&#92;)</span> and <span class="math-inline">&#92;(y=&#92;tau(c,&#92;mathrm{Pass})&#92;)</span>. Each start has empty history. The pairing pass counts in neither game.

<div class="math-display">
\[
(a,d)=\begin{cases}(c,y)&amp;t(c)=A\\(y,c)&amp;t(c)=D\end{cases}
\]
</div>

### Permitted moves

Let <span class="math-inline">&#92;(U&#95;i(c)&#92;)</span> be the moves under policy <span class="math-inline">&#92;(&#92;Pi&#95;i&#92;)</span>. Under <span class="math-inline">&#92;(&#92;Pi&#95;0&#92;)</span> neither side may pay. Under <span class="math-inline">&#92;(&#92;Pi&#95;A&#92;)</span> or <span class="math-inline">&#92;(&#92;Pi&#95;D&#92;)</span> only the indicated side may pay, without a limit on the number of payments. Pass remains legal at every nonterminal configuration.

<div class="math-display">
\[
\begin{aligned}
U_0(c)&amp;=\{m\in L(c)\mid\neg\operatorname{pay}(c,m)\}\\
U_i(c)&amp;=\begin{cases}
 L(c)&amp;t(c)=i\\
 U_0(c)&amp;t(c)\ne i
\end{cases}\qquad(i\in\{A,D\})
\end{aligned}
\]
</div>

### Forced capture and cycles

Under <span class="math-inline">&#92;(&#92;Pi&#92;)</span> a pure strategy chooses a permitted move at each legal nonterminal history of its player. Write <span class="math-inline">&#92;(&#92;lambda&#95;x^&#92;Pi(&#92;sigma&#95;A,&#92;sigma&#95;D)&#92;)</span> for play from <span class="math-inline">&#92;(c&#95;0=x&#92;)</span> and <span class="math-inline">&#92;(&#92;operatorname{dom}(&#92;lambda)&#92;)</span> for its configuration indices, including the start and any terminal. Only board terminals stop play. Infinite play fails capture.

<div class="math-display">
\[
\begin{aligned}
\operatorname{Cap}(\lambda)&amp;\iff \exists i\in\operatorname{dom}(\lambda):\ T(c_i)=\mathrm{Dead}\\
\operatorname{Win}_\Pi(x)&amp;\iff \exists\sigma_A\ \forall\sigma_D:\quad
  \operatorname{Cap}(\lambda_x^\Pi(\sigma_A,\sigma_D))
\end{aligned}
\]
</div>

## 9. Delay

In a play <span class="math-inline">&#92;(&#92;lambda&#92;)</span> under <span class="math-inline">&#92;(&#92;Pi&#95;A&#92;)</span>, let <span class="math-inline">&#92;(i&#95;&#42;&#92;)</span> be the zero-based move index of the first A payment, or <span class="math-inline">&#92;(+&#92;infty&#92;)</span> if none occurs.

<div class="math-display">
\[
g(\lambda)=\begin{cases}
+\infty&amp;\neg\operatorname{Cap}(\lambda)\\
0&amp;\operatorname{Cap}(\lambda),\ i_*=+\infty\\
1+\displaystyle\sum_{i&lt;i_*}[t(c_i)=D\land m_i=\mathrm{Pass}]&amp;\operatorname{Cap}(\lambda),\ i_*&lt;+\infty
\end{cases}
\]
</div>

Brackets give 1 for true and 0 for false.

<div class="math-display">
\[
\begin{aligned}
L_k&amp;=\{x\mid\exists\sigma_A\ \forall\sigma_D:\ g(\lambda_x^{\Pi_A}(\sigma_A,\sigma_D))\le k\},\quad k\in\mathbb N_0\\
\delta(x)&amp;=\min\{k\in\mathbb N_0\mid x\in L_k\}\\
&amp;=\min_{\sigma_A}\ \sup_{\sigma_D}\ g(\lambda_x^{\Pi_A}(\sigma_A,\sigma_D)),\qquad\min\varnothing=+\infty
\end{aligned}
\]
</div>

Write <span class="math-inline">&#92;(F&#92;)</span> for the zero-delay region and <span class="math-inline">&#92;(C&#92;)</span> for the finite-delay region.

<div class="math-display">
\[
\begin{aligned}
F&amp;=\{x\mid\delta(x)=0\}=L_0=\{x\mid\operatorname{Win}_{\Pi_0}(x)\}\\
C&amp;=\{x\mid\delta(x)&lt;+\infty\}=\{x\mid\operatorname{Win}_{\Pi_A}(x)\}
\end{aligned}
\]
</div>

### Escape from zero delay

Fix <span class="math-inline">&#92;(F&#92;)</span>. Escape under <span class="math-inline">&#92;(&#92;Pi&#95;D&#92;)</span> means visiting its complement at a finite index, possibly zero. Let <span class="math-inline">&#92;(S&#92;)</span> be the configurations where D cannot force escape.

<div class="math-display">
\[
\begin{aligned}
\operatorname{Exit}(\lambda)&amp;\iff\exists i\in\operatorname{dom}(\lambda): c_i\notin F\\
\operatorname{Esc}(x)&amp;\iff\exists\sigma_D\ \forall\sigma_A:\\
&amp;\qquad \operatorname{Exit}(\lambda_x^{\Pi_D}(\sigma_A,\sigma_D))\\
S&amp;=\{x\mid\neg\operatorname{Esc}(x)\}\subseteq F\subseteq C
\end{aligned}
\]
</div>

Equivalently, x belongs to S if A can force capture from x without paying, however long D retains access to ko threats, provided that access eventually expires. See [Expiry and a single stationary strategy](properties.md#expiry).

### Resistance

For the pair in section 8 define resistance only if <span class="math-inline">&#92;(d&#92;in C&#92;setminus S&#92;)</span>.

<div class="math-display">
\[
0\le\delta(a)\le\delta(d)&lt;+\infty,\qquad \rho(a,d)=\frac{\delta(a)+\delta(d)}{2}
\]
</div>

## 10. Adjudication

The auxiliary ruling <span class="math-inline">&#92;(&#92;mathcal R&#92;)</span> branches on the defender start <span class="math-inline">&#92;(d&#92;)</span>.

<div class="math-display">
\[
\mathcal R(a,d)=\begin{cases}
\mathrm{Alive}&amp;d\notin C\\
\mathrm{Dead}&amp;d\in S\\
\mathrm{Ko}(\rho(a,d))&amp;d\in C\setminus S
\end{cases}
\]
</div>

Define <span class="math-inline">&#92;(B&#95;s&#92;)</span> to leave Alive and Dead unchanged and to map <span class="math-inline">&#92;(&#92;mathrm{Ko}(&#92;eta)&#92;)</span> to <span class="math-inline">&#92;(&#92;operatorname{KoScore}(s,&#92;eta)&#92;)</span>. Auxiliary moves never extend the main-game traces. For the revisit ruling <span class="math-inline">&#92;(J&#92;)</span>, write <span class="math-inline">&#92;(0&#92;)</span> for the zero pair and compare balances lexicographically.

<div class="math-display">
\[
J(s)=\begin{cases}
\mathrm{Alive}&amp;\Delta&gt;_{\mathrm{lex}}0\\
\mathrm{Dead}&amp;\Delta&lt;_{\mathrm{lex}}0\\
\operatorname{KoScore}(s,0)&amp;\Delta=0,\ v_k\ne\varepsilon\\
\mathrm{Alive}&amp;\Delta=0,\ v_k=v_p=\varepsilon\\
B_s(\mathcal R(a,d))&amp;\Delta=0,\ v_k=\varepsilon,\ v_p\ne\varepsilon
\end{cases}
\]
</div>

<div class="math-display">
\[
\operatorname{Inspect}(s)=\begin{cases}
\mathrm{Finish}(T(c_n))&amp;T(c_n)\ne\bot\\
\mathrm{Finish}(J(s))&amp;T(c_n)=\bot,\ \operatorname{Revisit}(s)\\
\mathrm{Choose}(L(c_n))&amp;T(c_n)=\bot,\ \neg\operatorname{Revisit}(s)
\end{cases}
\]
</div>

## 11. Solution

Let <span class="math-inline">&#92;(V(s)&#92;)</span> be the value at <span class="math-inline">&#92;(s&#92;)</span> and <span class="math-inline">&#92;(M^&#42;(s)&#92;)</span> its set of optimal moves. A minimizes and D maximizes.

<div class="math-display">
\[
\begin{aligned}
V(s)&amp;=\begin{cases}
v&amp;\operatorname{Inspect}(s)=\mathrm{Finish}(v)\\
\min_{m\in L(c_n)}V(\operatorname{Next}(s,m))&amp;\mathrm{Choose},\ t(c_n)=A\\
\max_{m\in L(c_n)}V(\operatorname{Next}(s,m))&amp;\mathrm{Choose},\ t(c_n)=D
\end{cases}\\
M^*(s)&amp;=\begin{cases}
\varnothing&amp;\mathrm{Finish}\\
\{m\in L(c_n)\mid V(\operatorname{Next}(s,m))=V(s)\}&amp;\mathrm{Choose}
\end{cases}\\
\operatorname{Solve}(I)&amp;=(V(s_0),M^*(s_0))\\
\operatorname{Unique}(I)&amp;\iff |M^*(s_0)|=1
\end{aligned}
\]
</div>

<a id="ruling-examples"></a>
<a id="12-finite-evaluation"></a>
<a id="appendix-a"></a>

[Worked examples](examples.md) · [Mathematical properties](properties.md) · [Finite evaluation](calculation.md)
