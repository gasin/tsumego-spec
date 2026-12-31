# 形式的な定義

**3.0.0 · 英語正文の日本語訳**

<a id="topics"></a>

| 形式的な定義 | 仕様の各論 |
| --- | --- |
| [§1 問題の入力](#1-primitives-and-problem) | [着手範囲](problem.md) |
| [§2 盤上着手](#2-board-rules) · [§3 盤面終端](#3-board-termination) | [終端判定](board.md) |
| [§4 局面と合法手](#4-configuration-and-legal-moves) · [§5 資源と履歴](#5-resources-and-history) · [§6 初回再訪](#6-first-revisit) | [初回再訪](state.md) |
| [§8 補助ゲーム](#8-auxiliary-game) · [§9 遅延評価と捕獲保証](#9-delay) · [§10 裁定と抵抗力](#10-adjudication) | [万年判定](auxiliary.md) |
| [§7 資源評価](#7-resource-valuation) · [§10 裁定と抵抗力](#10-adjudication) | [抵抗力](valuation.md) |
| [§11 解](#11-solution) | [仕様が保証すること](properties.md) |

## 1. 問題の入力 {#1-primitives-and-problem}

### 盤と石配置

<span class="math-inline">&#92;(X&#92;)</span> は交点集合、<span class="math-inline">&#92;(&#92;sim&#92;)</span> は隣接関係。<span class="math-inline">&#92;(A&#92;)</span> は攻め、<span class="math-inline">&#92;(D&#92;)</span> は守り、<span class="math-inline">&#92;(&#92;varnothing&#92;)</span> は空点を表す。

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

<span class="math-inline">&#92;(&#92;operatorname{Blocks}&#95;t(b)&#92;)</span> は <span class="math-inline">&#92;(b^{-1}(t)&#92;)</span> の極大連結成分（連）の集合、<span class="math-inline">&#92;(&#92;operatorname{Block}&#95;b(q)&#92;)</span> は占有点 <span class="math-inline">&#92;(q&#92;)</span> を含む連。<span class="math-inline">&#92;(&#92;operatorname{Lib}&#95;b(F)&#92;)</span> は連 <span class="math-inline">&#92;(F&#92;)</span> の呼吸点の集合とする。

<div class="math-display">
\[
\begin{aligned}
\operatorname{Lib}_b(F)&amp;=\{r\in X\mid b(r)=\varnothing,\ \exists q\in F:q\sim r\}\\
B&amp;=\{b\in\mathcal B_0\mid \forall t\in P,\ \forall F\in\operatorname{Blocks}_t(b):
\operatorname{Lib}_b(F)\ne\varnothing\}
\end{aligned}
\]
</div>

### 入力の条件

<span class="math-inline">&#92;(b&#95;0&#92;)</span> は初期配置、<span class="math-inline">&#92;(Q&#92;)</span> は着手範囲、<span class="math-inline">&#92;(G&#92;)</span> は生存対象の代表点の集合、<span class="math-inline">&#92;(t&#95;0&#92;)</span> は最初の手番とする。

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

## 2. 盤上着手 {#2-board-rules}

<span class="math-inline">&#92;(b[Y&#92;mapsto v]&#92;)</span> は <span class="math-inline">&#92;(Y&#92;)</span> の各点だけを <span class="math-inline">&#92;(v&#92;)</span> に更新した配置とする。<span class="math-inline">&#92;(&#92;downarrow&#92;)</span> は部分関数の値が定義されることを表す。

<div class="math-display">
\[
\operatorname{Place}:B\times P\times Q\rightharpoonup B
\]
</div>

<span class="math-inline">&#92;(b&#92;in B&#92;)</span>、<span class="math-inline">&#92;(t&#92;in P&#92;)</span>、<span class="math-inline">&#92;(q&#92;in Q&#92;)</span> に対し、石を置いた直後を <span class="math-inline">&#92;(b^+&#92;)</span>、捕獲後を <span class="math-inline">&#92;(b^-&#92;)</span> と書く。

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

## 3. 盤面終端 {#3-board-termination}

<span class="math-inline">&#92;(R&#92;)</span> は残存対象の代表点の集合、<span class="math-inline">&#92;(b^{&#92;prime}&#92;)</span> は着手後の石配置とする。

<div class="math-display">
\[
\begin{aligned}
R&amp;\subseteq G\cap b^{-1}(D)\\
\operatorname{Remain}(R,b')&amp;=R\cap (b')^{-1}(D)
\end{aligned}
\]
</div>

<span class="math-inline">&#92;(Q^&#42;&#92;)</span> は空列 <span class="math-inline">&#92;(&#92;varepsilon&#92;)</span> を含む <span class="math-inline">&#92;(Q&#92;)</span> 上の有限列全体、<span class="math-inline">&#92;(zq&#92;)</span> は列 <span class="math-inline">&#92;(z&#92;)</span> の末尾に <span class="math-inline">&#92;(q&#92;)</span> を加えた列とする。攻めの連続着手と無条件生を次で定める。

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

盤面終端の判定を <span class="math-inline">&#92;(T&#92;)</span> とし、<span class="math-inline">&#92;(&#92;bot&#92;)</span> を未確定とする。

<div class="math-display">
\[
T(b,R)=\begin{cases}
\mathrm{Dead}&amp;R=\varnothing\\
\mathrm{Alive}&amp;\exists g\in R:\operatorname{UL}_Q(b,g)\\
\bot&amp;\text{otherwise}
\end{cases}
\]
</div>

## 4. 局面と合法手 {#4-configuration-and-legal-moves}

局面 <span class="math-inline">&#92;(c=(b,t,K,R)&#92;)</span> の <span class="math-inline">&#92;(K&#92;)</span> はコウ禁の点の集合。主ゲームの初期局面を <span class="math-inline">&#92;(c&#95;{&#92;mathrm{init}}&#92;)</span> とする。

<div class="math-display">
\[
\begin{aligned}
\mathcal C&amp;=\{(b,t,K,R)\mid b\in B,\ t\in P,\ K\subseteq Q,\ R\subseteq G\cap b^{-1}(D)\}\\
c_{\mathrm{init}}&amp;=(b_0,t_0,\varnothing,G),\qquad t(c)=t,\qquad T(c)=T(b,R)
\end{aligned}
\]
</div>

<span class="math-inline">&#92;(L(c)&#92;)</span> は局面の合法手集合。<span class="math-inline">&#92;(&#92;operatorname{pay}(c,m)&#92;)</span> は手 <span class="math-inline">&#92;(m&#92;in L(c)&#92;)</span> がコウ材を一つ使うことを表す。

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

着手による遷移 <span class="math-inline">&#92;(&#92;tau(c,m)&#92;)</span> は <span class="math-inline">&#92;(m&#92;in L(c)&#92;)</span> に限り定義する。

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

## 5. 資源と履歴 {#5-resources-and-history}

### 一手の増減

増減 <span class="math-inline">&#92;(w(c,m)&#92;)</span> の成分はパス <span class="math-inline">&#92;(&#92;mathrm p&#92;)</span>、コウ材 <span class="math-inline">&#92;(&#92;mathrm k&#92;)</span> の順とし、守りに有利な増減を正とする。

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

### 履歴と状態

<span class="math-inline">&#92;(n&#92;)</span> 手後の状態を <span class="math-inline">&#92;(s&#92;)</span>、履歴を <span class="math-inline">&#92;(H&#92;)</span> とする。<span class="math-inline">&#92;([]&#92;)</span> は空の履歴、<span class="math-inline">&#92;(++&#92;)</span> は列の連結を表す。

<div class="math-display">
\[
\begin{aligned}
s&amp;=(H,c_n),\qquad H=[(c_i,m_i,z_i)]_{i=0}^{n-1}\\
m_i&amp;\in L(c_i),\qquad z_i=w(c_i,m_i),\qquad c_{i+1}=\tau(c_i,m_i)\\
\operatorname{Next}(s,m)&amp;=(H\mathbin{++}[(c_n,m,w(c_n,m))],\tau(c_n,m))
\end{aligned}
\]
</div>

合法手集合 <span class="math-inline">&#92;(F(s)&#92;subseteq L(c&#95;n)&#92;)</span> に対し、開始局面 <span class="math-inline">&#92;(x&#92;)</span> から有限手で到達できる状態の集合を <span class="math-inline">&#92;(&#92;operatorname{Reach}&#95;F(x)&#92;)</span> とする。<span class="math-inline">&#92;(&#92;to&#95;F^&#42;&#92;)</span> は反射推移閉包である。

<div class="math-display">
\[
\begin{aligned}
s\to_F s'&amp;\iff\exists m\in F(s):\ s'=\operatorname{Next}(s,m)\\
\operatorname{Reach}_F(x)&amp;=\{s\mid ([],x)\to_F^*s\}
\end{aligned}
\]
</div>

## 6. 初回再訪 {#6-first-revisit}

主ゲームの初期状態を <span class="math-inline">&#92;(s&#95;0&#92;)</span>、合法な状態の集合を <span class="math-inline">&#92;(&#92;mathcal S&#92;)</span> とする。双方ともコウ材の使用回数に上限はない。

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

### 接頭部と循環部

再訪時の一致する添字を <span class="math-inline">&#92;(j&#92;)</span>、循環部の収支を <span class="math-inline">&#92;(&#92;Delta&#92;)</span> とする。

<div class="math-display">
\[
\{j\}=\{i\mid 0\le i&lt;n,\ c_i=c_n\},\qquad \Delta=\sum_{i=j}^{n-1}z_i
\]
</div>

<span class="math-inline">&#92;(r&#92;in&#92;{&#92;mathrm p,&#92;mathrm k&#92;}&#92;)</span> ごとに、接頭部 <span class="math-inline">&#92;(u&#95;r&#92;)</span> と循環部 <span class="math-inline">&#92;(v&#95;r&#92;)</span> に <span class="math-inline">&#92;(z&#95;i&#92;)</span> の <span class="math-inline">&#92;(r&#92;)</span> 成分のうち 0 でないものを添字順に並べる。

<div class="math-display">
\[
\begin{aligned}
u_r&amp;=(z_{i,r}\mid 0\le i&lt;j,\ z_{i,r}\ne0)\\
v_r&amp;=(z_{i,r}\mid j\le i&lt;n,\ z_{i,r}\ne0)
\end{aligned}
\]
</div>

<a id="7-valuation"></a>

## 7. 資源評価 {#7-resource-valuation}

<span class="math-inline">&#92;(&#92;Delta=(0,0)&#92;)</span> とする。<span class="math-inline">&#92;(v^&#92;omega&#92;)</span> は非空列 <span class="math-inline">&#92;(v&#92;)</span> の無限反復を表す。

<div class="math-display">
\[
x_r=\begin{cases}
u_r&amp;v_r=\varepsilon\\
u_r\,v_r^\omega&amp;v_r\ne\varepsilon
\end{cases}
\]
</div>

<span class="math-inline">&#92;(x&#95;r&#92;)</span> の項を 1 から数え、有限列は末尾を 0 で補う。

<div class="math-display">
\[
S_{r,n}=\sum_{i=1}^{n}x_{r,i},\qquad \mu_r=\lim_{N\to\infty}\frac1N\sum_{n=1}^{N}S_{r,n}
\]
</div>

## 8. 万年判定に使う補助ゲーム {#8-auxiliary-game}

### 二つの開始局面

<span class="math-inline">&#92;(&#92;Delta=(0,0)&#92;)</span>、<span class="math-inline">&#92;(v&#95;{&#92;mathrm k}=&#92;varepsilon&#92;)</span>、<span class="math-inline">&#92;(v&#95;{&#92;mathrm p}&#92;ne&#92;varepsilon&#92;)</span> のとき、攻め番を <span class="math-inline">&#92;(a&#92;)</span>、守り番を <span class="math-inline">&#92;(d&#92;)</span> とする。

<div class="math-display">
\[
c=c_n,\qquad y=\tau(c,\mathrm{Pass}),\qquad (a,d)=\begin{cases}(c,y)&amp;t(c)=A\\(y,c)&amp;t(c)=D\end{cases}
\]
</div>

組を作るパスはどの対局にも数えず、補助ゲームの着手は主ゲームの履歴に加えない。

### 合法手と戦略

補助ゲームの状態を <span class="math-inline">&#92;(h=(H,c)&#92;)</span> とする。両者は開始時にコウ材の使用条件 <span class="math-inline">&#92;(&#92;Pi&#92;)</span> とそのパラメータを知る。

<div class="math-display">
\[
\begin{aligned}
L_\Pi(h)&amp;=\{m\in L(c)\mid\neg\operatorname{pay}(c,m)\lor\Pi(h)\}\\
\mathcal H_{\Pi,t}(x)&amp;=\{h=(H,c)\in\operatorname{Reach}_{L_\Pi}(x)\mid T(c)=\bot,\ t(c)=t\}
\end{aligned}
\]
</div>

開始局面 <span class="math-inline">&#92;(x&#92;in&#92;mathcal C&#92;)</span> での各側 <span class="math-inline">&#92;(t&#92;)</span> の純粋戦略全体を <span class="math-inline">&#92;(&#92;Sigma&#95;{&#92;Pi,t}(x)&#92;)</span> とする。

<div class="math-display">
\[
\Sigma_{\Pi,t}(x)=\prod_{h\in\mathcal H_{\Pi,t}(x)}L_\Pi(h)
\]
</div>

### 攻めの勝利条件

戦略対 <span class="math-inline">&#92;((&#92;sigma&#95;A,&#92;sigma&#95;D)&#92;)</span> による対局を盤面終端まで次で定める。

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

## 9. 遅延評価と捕獲保証 {#9-delay}

<span class="math-inline">&#92;(h=(H,c)&#92;)</span>、<span class="math-inline">&#92;(n=&#124;H&#124;&#92;)</span>、<span class="math-inline">&#92;(k,N&#92;in&#92;mathbb N&#95;0=&#92;{0,1,&#92;ldots&#92;}&#92;)</span> とする。両条件は別々に適用する。

### 遅延評価

<span class="math-inline">&#92;(p&#95;D(h)&#92;)</span> は守りのパス数、<span class="math-inline">&#92;(B&#95;A(h)&#92;)</span> は攻めがすでにコウ材を使ったことを表す。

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

### 捕獲保証

期限 <span class="math-inline">&#92;(N&#92;)</span> には双方の着手を通算し、パスも 1 手と数える。

<div class="math-display">
\[
\begin{aligned}
\Pi^D_N(h)&amp;\iff t(c)=D\ \land\ n&lt;N\\
W_N&amp;=\operatorname{Win}(\Pi^D_N)\\
\operatorname{Kill}(x)&amp;\iff\forall N\in\mathbb N_0:\ x\in W_N
\end{aligned}
\]
</div>

## 10. 裁定と抵抗力 {#10-adjudication}

### コウの値と比較順

<span class="math-inline">&#92;(&#92;Delta=(0,0)&#92;)</span> の再訪状態 <span class="math-inline">&#92;(s&#92;)</span> に対し、抵抗力を <span class="math-inline">&#92;(&#92;rho&#92;)</span>、補正後のパス収支を <span class="math-inline">&#92;(U&#92;)</span> とする。

<div class="math-display">
\[
\begin{aligned}
U&amp;=\mu_{\mathrm p}+\frac{\rho}{2},\qquad \rho\in\tfrac12\mathbb N_0\\
\mathrm{Ko}_s(\rho)&amp;=\mathrm{Ko}(U,\mu_{\mathrm k})
\end{aligned}
\]
</div>

<span class="math-inline">&#92;(u,v,u^{&#92;prime},v^{&#92;prime}&#92;in&#92;mathbb Q&#92;)</span> とし、<span class="math-inline">&#92;(&#92;le&#95;{&#92;mathrm{lex}}&#92;)</span> は辞書式順序とする。

<div class="math-display">
\[
\begin{aligned}
\mathrm{Dead}&amp;\prec\mathrm{Ko}(u,v)\prec\mathrm{Alive}\\
\mathrm{Ko}(u,v)\preceq\mathrm{Ko}(u',v')&amp;\iff (u,v)\le_{\mathrm{lex}}(u',v')
\end{aligned}
\]
</div>

### 万年判定

第8節の組 <span class="math-inline">&#92;((a,d)&#92;)</span> に対する万年判定を <span class="math-inline">&#92;(&#92;mathcal R&#95;s(a,d)&#92;)</span> とする。

<div class="math-display">
\[
\mathcal R_s(a,d)=\begin{cases}
\mathrm{Dead}&amp;\operatorname{Kill}(d)\\
\mathrm{Alive}&amp;\delta(d)=+\infty\\
\mathrm{Ko}_s\!\left(\dfrac{\delta(a)+\delta(d)}{2}\right)&amp;\text{otherwise}
\end{cases}
\]
</div>

### 初回再訪の裁定

<span class="math-inline">&#92;(0=(0,0)&#92;)</span> とし、<span class="math-inline">&#92;(&#92;Delta&#92;)</span> はパス、コウ材の順に比較する。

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

## 11. ゲームの値と解 {#11-solution}

<span class="math-inline">&#92;(s=(H,c&#95;n)&#92;in&#92;mathcal S&#92;)</span> の値 <span class="math-inline">&#92;(V(s)&#92;)</span> は、上から最初に該当する行で定める。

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

<span class="math-inline">&#92;(M^&#42;(s)&#92;)</span> は正解手集合、<span class="math-inline">&#92;(&#92;operatorname{Solve}(I)&#92;)</span> は問題 <span class="math-inline">&#92;(I&#92;)</span> の解とする。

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
