# 形式的な定義

公開版の基準 1.0.0 · [パスの循環と遅延評価 (2.0.0-draft.2)](../v2/model.md)

**英語正文の日本語訳** ／ [用語一覧](terminology.md)

<!-- ANCHOR: board-rules -->
## 1. Primitives and Problem
<!-- ANCHOR: board-section-1 -->

<span class="math-inline">&#92;(w,h&#92;)</span> は碁盤の横と縦の交点数、<span class="math-inline">&#92;(X&#92;)</span> は全交点の集合とする。交点 <span class="math-inline">&#92;(q,r&#92;)</span> の座標の差の絶対値の和を <span class="math-inline">&#92;(&#92;&#124;q-r&#92;&#124;&#95;1&#92;)</span> と書く。<span class="math-inline">&#92;(A,D&#92;)</span> はそれぞれ攻め、守りで、役割の集合を <span class="math-inline">&#92;(P&#92;)</span> とする。役割 <span class="math-inline">&#92;(t&#92;)</span> の相手を <span class="math-inline">&#92;(&#92;bar t&#92;)</span>、空点を <span class="math-inline">&#92;(&#92;varnothing&#92;)</span> と書く。<span class="math-inline">&#92;(&#92;mathcal B&#95;0&#92;)</span> は空点と両役割の石を交点に割り当てたすべての石配置の集合である。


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


石配置 <span class="math-inline">&#92;(b&#92;)</span> で役割 <span class="math-inline">&#92;(t&#92;)</span> の石が置かれた交点の集合を <span class="math-inline">&#92;(b^{-1}(t)&#92;)</span> とする。

<span class="math-inline">&#92;(&#92;operatorname{Blocks}&#95;t(b)&#92;)</span>：<span class="math-inline">&#92;(b^{-1}(t)&#92;)</span> の極大連結成分の集合。<span class="math-inline">&#92;(&#92;operatorname{Block}&#95;b(q)&#92;)</span>：石配置 <span class="math-inline">&#92;(b&#92;)</span> の占有点 <span class="math-inline">&#92;(q&#92;)</span> を含む連。以下の <span class="math-inline">&#92;(U&#92;)</span> は一つの連を表す。<span class="math-inline">&#92;(&#92;operatorname{Lib}&#95;b(U)&#92;)</span> はその呼吸点の集合、<span class="math-inline">&#92;(B&#92;)</span> はすべての連に呼吸点がある石配置の集合である。


<div class="math-display">
\[
\begin{aligned}
\operatorname{Lib}_b(U)&amp;=\{r\in X\mid b(r)=\varnothing,\ \exists q\in U:q\sim r\}\\
B&amp;=\{b\in\mathcal B_0\mid\forall t\in P,\ \forall U\in\operatorname{Blocks}_t(b):\operatorname{Lib}_b(U)\ne\varnothing\}
\end{aligned}
\]
</div>


<span class="math-inline">&#92;(I&#92;)</span> は問題の入力とする。<span class="math-inline">&#92;(b&#95;0&#92;)</span> は初期の石配置、<span class="math-inline">&#92;(Q&#92;)</span> は着手範囲、<span class="math-inline">&#92;(G&#92;)</span> は生存対象を表す初期連の代表点の集合、<span class="math-inline">&#92;(t&#95;0&#92;)</span> は最初の手番である。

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


<!-- ANCHOR_END: board-section-1 -->
## 2. Board Rules
<!-- ANCHOR: board-section-2 -->

<span class="math-inline">&#92;(a&#91;Y&#92;mapsto v&#93;&#92;)</span>：集合 <span class="math-inline">&#92;(Y&#92;)</span> の各点を <span class="math-inline">&#92;(v&#92;)</span> に更新する写像。

`↓` は、盤上着手の規則に従ってその点に打てて、着手後の盤面が得られることを表す。コウ禁とコウ資源の条件は第4節で調べる。

ここでは <span class="math-inline">&#92;(b&#92;)</span> を着手前の石配置、<span class="math-inline">&#92;(t&#92;)</span> を着手側、<span class="math-inline">&#92;(q&#92;)</span> を着手点とする。<span class="math-inline">&#92;(a&#92;)</span> は石を置いた直後の配置、<span class="math-inline">&#92;(d&#92;)</span> は相手の石を取った後の配置である。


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


<!-- ANCHOR_END: board-section-2 -->
## 3. Board Termination
<!-- ANCHOR: board-section-3 -->

<span class="math-inline">&#92;(R&#92;)</span> は残存対象の代表点の集合、<span class="math-inline">&#92;(b'&#92;)</span> は着手後の石配置とする。<span class="math-inline">&#92;(Q^*&#92;)</span> は着手範囲から選んだ交点を並べた有限列の集合で、空列も含む。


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


仮想着手列 <span class="math-inline">&#92;(z&#92;)</span> の後の石配置を <span class="math-inline">&#92;(b&#95;z=b^{(&#124;z&#124;)}&#92;)</span> と書く。仮想着手列には手番交代・コウ禁・資源・再訪裁定・終端判定を適用しない。

<div class="math-display">
\[
\operatorname{UL}_Q(b,g)\iff \forall z\in\mathcal A_Q(b):\ b_z(g)=D
\]
</div>


<span class="math-inline">&#92;(T(b,R)&#92;)</span> は盤面終端の判定とする。死には <span class="math-inline">&#92;(&#92;mathrm{Dead}&#92;)</span>、生きは <span class="math-inline">&#92;(&#92;mathrm{Alive}&#92;)</span>、盤面だけでは未確定の場合は <span class="math-inline">&#92;(&#92;bot&#92;)</span> と書く。

<div class="math-display">
\[
T(b,R)=\begin{cases}
\mathrm{Dead}&amp;R=\varnothing\\
\mathrm{Alive}&amp;\exists g\in R:\operatorname{UL}_Q(b,g)\\
\bot&amp;\text{otherwise}
\end{cases}
\]
</div>
<!-- ANCHOR_END: board-section-3 -->
<!-- ANCHOR_END: board-rules -->


## 4. Configuration and Legal Moves

<span class="math-inline">&#92;(&#92;mathcal P(U)&#92;)</span> は集合 <span class="math-inline">&#92;(U&#92;)</span> のすべての部分集合からなる集合とする。以下では局面を <span class="math-inline">&#92;(c&#92;)</span>、局面全体の集合を <span class="math-inline">&#92;(C&#92;)</span> と書く。<span class="math-inline">&#92;(K&#92;)</span> はコウ禁の点の集合とする。<span class="math-inline">&#92;(e&#95;p,e&#95;k&#92;)</span> はそれぞれパス資源とコウ資源の有効・無効を表し、1 が有効、0 が無効である。<span class="math-inline">&#92;(t&#92;)</span> は手番、<span class="math-inline">&#92;(M&#92;)</span> はパスと盤上着手の集合、<span class="math-inline">&#92;(m&#92;)</span> はその要素である。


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


<span class="math-inline">&#92;(&#92;delta&#92;)</span> の定義域は <span class="math-inline">&#92;(m&#92;in L(c)&#92;)</span>。到達可能な <span class="math-inline">&#92;(c&#92;)</span> のみを以下の規則の対象とする。

## 5. Resources and History

資源の添字 <span class="math-inline">&#92;(r&#92;)</span> はパスなら <span class="math-inline">&#92;(p&#92;)</span>、コウ材なら <span class="math-inline">&#92;(k&#92;)</span> とする。<span class="math-inline">&#92;(w(c,m)&#92;)</span> は着手による資源差の増減を、パス、コウ材の順の組で表す。その組を一般に <span class="math-inline">&#92;(z&#92;)</span>、資源 <span class="math-inline">&#92;(r&#92;)</span> の成分を <span class="math-inline">&#92;(z&#95;r&#92;)</span> と書く。<span class="math-inline">&#92;(&#92;varepsilon&#92;)</span> は空列、<span class="math-inline">&#92;(++&#92;)</span> は列の連結、<span class="math-inline">&#92;(v^&#92;omega&#92;)</span> は列 <span class="math-inline">&#92;(v&#92;)</span> の無限反復である。集合に付けた上付きの * はその要素からなる有限列全体、上付きの + は空列を除いた有限列全体を表す。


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


<span class="math-inline">&#92;(H&#92;)</span> は現在の資源区間の局面・着手・資源差の増減を記録した区間履歴、<span class="math-inline">&#92;(&#92;rho&#95;p,&#92;rho&#95;k&#92;)</span> はパスとコウ材それぞれの資源列とする。<span class="math-inline">&#92;(&#92;pi&#95;r&#92;)</span> は資源 <span class="math-inline">&#92;(r&#92;)</span> の増減だけを取り出し、増減が 0 の位置を除く。ゲーム状態の集合を <span class="math-inline">&#92;(S&#92;)</span> と書く。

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

区間履歴 <span class="math-inline">&#92;(H&#92;)</span> の長さを <span class="math-inline">&#92;(n&#92;)</span> とする。<span class="math-inline">&#92;(c&#95;i,m&#95;i,z&#95;i&#92;)</span> はそれぞれ区間履歴の位置 <span class="math-inline">&#92;(i&#92;)</span> の局面、着手、資源差の増減で、<span class="math-inline">&#92;(K&#95;i&#92;)</span> は <span class="math-inline">&#92;(c&#95;i&#92;)</span> のコウ禁である。<span class="math-inline">&#92;(j&#92;)</span> は再訪した局面が前に出現した位置、<span class="math-inline">&#92;(&#92;Delta&#92;)</span> は周期内の資源差の合計、<span class="math-inline">&#92;(N&#95;p,N&#95;k&#92;)</span> は周期内のパスとコウ材付き着手の数である。角括弧で囲んだ条件が成り立つときは 1、そうでなければ 0 と数える。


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


以下の確定処理は <span class="math-inline">&#92;(&#92;Delta=(0,0)&#92;)</span> の場合に限る。<span class="math-inline">&#92;(v&#95;r&#92;)</span> は周期内の資源 <span class="math-inline">&#92;(r&#92;)</span> の列である。その資源が有効なら、<span class="math-inline">&#92;(u&#95;r&#92;)</span> は初手から周期に入る直前までの列とする。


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


資源列は組 <span class="math-inline">&#92;( (&#92;rho&#95;p,&#92;rho&#95;k) &#92;)</span> として保持し、異種資源を一つの時系列に連結しない。


<span class="math-inline">&#92;(S&#95;{&#92;mathrm{reach}}&#92;)</span>：初期状態から合法着手と自動遷移によって到達可能な状態。<span class="math-inline">&#92;(s&#92;to s'&#92;)</span>：第8節の検査結果が許す遷移。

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

資源列の一つを <span class="math-inline">&#92;(x&#92;)</span>、その <span class="math-inline">&#92;(i&#92;)</span> 番目の増減を <span class="math-inline">&#92;(x&#95;i&#92;)</span> とする。有限列は末尾を 0 で補う。<span class="math-inline">&#92;(S&#95;x(n)&#92;)</span> は最初の <span class="math-inline">&#92;(n&#92;)</span> 項の累積差、<span class="math-inline">&#92;(&#92;mu(x)&#92;)</span> はその長期平均、<span class="math-inline">&#92;(&#92;beta(x)&#92;)</span> は一次補正である。<span class="math-inline">&#92;(N&#92;)</span> は平均を取る項数を表す。<span class="math-inline">&#92;(&#92;Phi(x,y)&#92;)</span> では <span class="math-inline">&#92;(x&#92;)</span> をパスの列、<span class="math-inline">&#92;(y&#92;)</span> をコウ材の列とする。比較する四つの成分は、パスの長期平均 <span class="math-inline">&#92;(&#92;mu&#95;p&#92;)</span>、コウ材の長期平均 <span class="math-inline">&#92;(&#92;mu&#95;k&#92;)</span>、パスの一次補正 <span class="math-inline">&#92;(&#92;beta&#95;p&#92;)</span>、コウ材の一次補正 <span class="math-inline">&#92;(&#92;beta&#95;k&#92;)</span> の順とする。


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


<span class="math-inline">&#92;(W&#92;)</span> は評価値の集合である。以下の <span class="math-inline">&#92;(a,b&#92;)</span> はそれぞれ四つの評価成分の組を表す。コウ同士の比較に使う <span class="math-inline">&#92;(&#92;le&#95;{&#92;mathrm{lex}}&#92;)</span> は、左から順に比べて最初に異なる成分で決める順序とする。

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
### 閉形式

累積資源差の和と、その累積和を使えば、極限をそのまま計算せずに評価値を求められる。<span class="math-inline">&#92;(S&#95;i&#92;)</span> は <span class="math-inline">&#92;(S&#95;x(i)&#92;)</span> の略とする。<span class="math-inline">&#92;(A&#95;n&#92;)</span> は最初の <span class="math-inline">&#92;(n&#92;)</span> 項の累積資源差の和、<span class="math-inline">&#92;(B&#95;n&#92;)</span> は最初の <span class="math-inline">&#92;(n&#92;)</span> 項の <span class="math-inline">&#92;(A&#95;i&#92;)</span> の和である。<span class="math-inline">&#92;(S&#95;0=A&#95;0=B&#95;0=0&#92;)</span> と置く。有限列では <span class="math-inline">&#92;(n&#92;)</span> は列の長さである。周期列では <span class="math-inline">&#92;(m&#92;)</span> は前置列の長さ、<span class="math-inline">&#92;(&#92;ell&gt;0&#92;)</span> は周期の長さ、<span class="math-inline">&#92;(n=m+&#92;ell&#92;)</span> は前置列と一周を合わせた長さである。周期の和は 0 なので <span class="math-inline">&#92;(S&#95;n=S&#95;m&#92;)</span> が成り立つ。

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

有限列・周期列とも値は有理数である。周期は最短の形に直す必要がない。
<!-- ANCHOR_END: closed-forms -->

## 8. Game Semantics

<span class="math-inline">&#92;(&#92;mathcal O&#92;)</span> は判定の結果を表す集合である。<span class="math-inline">&#92;(&#92;mathrm{Finish}&#92;)</span> は終了、<span class="math-inline">&#92;(&#92;mathrm{Continue}&#92;)</span> は資源を無効にして続行、<span class="math-inline">&#92;(&#92;mathrm{Choose}&#92;)</span> は合法手の選択を表す。<span class="math-inline">&#92;(F(s)&#92;)</span> は再訪した状態の裁定である。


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


各分岐は上から順に適用する。<span class="math-inline">&#92;(&#92;mathrm{Finish}&#92;)</span> からの遷移は存在しない。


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

<span class="math-inline">&#92;(V(s)&#92;)</span> は状態 <span class="math-inline">&#92;(s&#92;)</span> の最善値、<span class="math-inline">&#92;(M^*(s)&#92;)</span> はその状態の正解手の集合である。終了時の値を <span class="math-inline">&#92;(w&#92;)</span>、資源を無効にした後の状態を <span class="math-inline">&#92;(s'&#92;)</span> と書く。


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


<span class="math-inline">&#92;(&#92;mathcal H&#95;t&#92;)</span> は、初期状態から合法着手と自動遷移を経て、<span class="math-inline">&#92;(&#92;mathrm{Choose}&#92;)</span> で手番が <span class="math-inline">&#92;(t&#92;)</span> の状態に至る全履歴の集合とする。全履歴 <span class="math-inline">&#92;(h&#92;)</span> の終点を <span class="math-inline">&#92;(s&#95;h&#92;)</span>、その局面を <span class="math-inline">&#92;(c&#95;h&#92;)</span> と書く。


<div class="math-display">
\[
\Sigma_t=\{\sigma_t:\mathcal H_t\to M\mid\forall h\in\mathcal H_t:\sigma_t(h)\in L(c_h)\}
\]
</div>


[仕様が保証すること](../verification/termination.md)
