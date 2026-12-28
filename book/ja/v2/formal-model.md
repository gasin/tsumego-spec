# 形式的な定義

**2.0.0 · 英語正文の日本語訳** ／ [はじめに](model.md)

[用語一覧](terminology.md) · [再訪](#6-first-revisit) · [補助ゲーム](#8-auxiliary-game) · [δ と Kill](#9-delay) · [裁定](#10-adjudication) · [解](#11-solution)

## 1. 問題の入力 {#1-primitives-and-problem}

{{#include ../spec/formal-model.md:board-section-1}}

## 2. 盤上着手 {#2-board-rules}

{{#include ../spec/formal-model.md:board-section-2}}

## 3. 盤面終端 {#3-board-termination}

{{#include ../spec/formal-model.md:board-section-3}}

## 4. 局面と合法手 {#4-configuration-and-legal-moves}

局面を <span class="math-inline">&#92;(c&#92;)</span>、コウ禁止点の集合を <span class="math-inline">&#92;(K&#92;)</span>、有限な局面全体の集合を <span class="math-inline">&#92;(&#92;mathcal C&#92;)</span> とする。両資源は常に有効である。着手による遷移を <span class="math-inline">&#92;(&#92;tau&#92;)</span>、遅延評価を <span class="math-inline">&#92;(&#92;delta&#92;)</span> と書く。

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

<span class="math-inline">&#92;(c=(b,t,K,R)&#92;)</span> に対し <span class="math-inline">&#92;(t(c)=t&#92;)</span>、<span class="math-inline">&#92;(T(c)=T(b,R)&#92;)</span> と書く。盤面終端では <span class="math-inline">&#92;(L(c)=&#92;varnothing&#92;)</span> とする。それ以外の局面では、着手の候補を以下で定める。

<div class="math-display">
\[
L(c)=\{\mathrm{Pass}\}\cup
\{\mathrm{Play}(q)\mid q\in Q,\ \operatorname{Place}(b,t,q)\downarrow\}.
\]
</div>

<span class="math-inline">&#92;(m&#92;in L(c)&#92;)</span> が <span class="math-inline">&#92;(q&#92;in K&#92;)</span> への着手 <span class="math-inline">&#92;(&#92;mathrm{Play}(q)&#92;)</span> であるときに限り <span class="math-inline">&#92;(&#92;operatorname{pay}(c,m)&#92;)</span> を真とする。この手は外部コウ材を一つ使う。主ゲームでは両者とも使用回数に上限はない。補助ゲームでコウ材を使える側は第9節で定める。以下の遷移は合法手に対してのみ定義する。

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

守りに有利な増減を正とする。第1成分はパス、第2成分はコウ材を表す。射影 <span class="math-inline">&#92;(&#92;pi&#95;r&#92;)</span> は、成分 <span class="math-inline">&#92;(r&#92;)</span> のゼロでない増減だけを元の順序で取り出す。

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

主ゲームの状態 <span class="math-inline">&#92;(s&#92;)</span> は履歴 <span class="math-inline">&#92;(H&#92;)</span> と現在局面 <span class="math-inline">&#92;(c&#95;n&#92;)</span> の組である。<span class="math-inline">&#92;(++&#92;)</span> は列の連結を表す。

<div class="math-display">
\[
\begin{aligned}
s_0&amp;=([],c_0),\qquad s=(H,c_n)\\
H&amp;=[(c_i,m_i,z_i)]_{i=0}^{n-1},\quad z_i=w(c_i,m_i),\quad c_{i+1}=\tau(c_i,m_i)\\
\operatorname{Next}(s,m)&amp;=(H\mathbin{++}[(c_n,m,w(c_n,m))],\tau(c_n,m))
\end{aligned}
\]
</div>

合法な状態は <span class="math-inline">&#92;(s&#95;0&#92;)</span> から次の規則で生成する。<span class="math-inline">&#92;(T(c&#95;n)=&#92;bot&#92;)</span> かつすべての <span class="math-inline">&#92;(i&lt;n&#92;)</span> で <span class="math-inline">&#92;(c&#95;i&#92;ne c&#95;n&#92;)</span> のときに限り、<span class="math-inline">&#92;(m&#92;in L(c&#95;n)&#92;)</span> を選び <span class="math-inline">&#92;(&#92;operatorname{Next}(s,m)&#92;)</span> に進む。

## 6. 初回再訪 {#6-first-revisit}

再訪時、一致する添字 <span class="math-inline">&#92;(j&#92;)</span> は第5節より一意である。<span class="math-inline">&#92;(j&#92;)</span> の直前までを接頭部、<span class="math-inline">&#92;(j&#92;)</span> から再訪直前までを循環部とし、循環部の収支を <span class="math-inline">&#92;(&#92;Delta&#92;)</span> とする。

<div class="math-display">
\[
\begin{aligned}
\operatorname{Revisit}(s)&amp;\iff \exists j&lt;n:\ c_j=c_n\\
\Delta&amp;=\sum_{i=j}^{n-1}z_i\\
u_r&amp;=\pi_r(z_0\cdots z_{j-1}),\qquad v_r=\pi_r(z_j\cdots z_{n-1})
\end{aligned}
\]
</div>

<span class="math-inline">&#92;(&#92;Delta=(0,0)&#92;)</span> のとき、資源別に評価列を確定する。周期が空列 <span class="math-inline">&#92;(&#92;varepsilon&#92;)</span> なら有限の接頭部を残し、それ以外は周期を無限に繰り返す。

<div class="math-display">
\[
x_r=\begin{cases}u_r&amp;v_r=\varepsilon\\u_r v_r^\omega&amp;v_r\ne\varepsilon\end{cases}
\]
</div>

<a id="7-valuation"></a>

## 7. 資源評価 {#7-resource-valuation}

各資源列 <span class="math-inline">&#92;(x&#92;)</span> の増減を 1 から数え、有限列の末尾は 0 で補う。長期平均を次で定める。

<div class="math-display">
\[
\operatorname{avg}(y)=\lim_{N\to\infty}\frac{1}{N}\sum_{i=1}^{N}y_i
\]
</div>

累積差 <span class="math-inline">&#92;(S&#92;)</span> の平均が <span class="math-inline">&#92;(&#92;mu&#92;)</span>、平均からのずれを累積した <span class="math-inline">&#92;(D&#92;)</span> の平均が <span class="math-inline">&#92;(&#92;beta&#92;)</span> である。

<div class="math-display">
\[
\begin{aligned}
S_n&amp;=\sum_{i=1}^n x_i, &amp; \mu&amp;=\operatorname{avg}(S)\\
D_n&amp;=\sum_{i=1}^n(S_i-\mu), &amp; \beta&amp;=\operatorname{avg}(D)
\end{aligned}
\]
</div>

両極限は存在し、[一周期の平均](calculation.md#period)で求まる。

### 評価値の順序

<span class="math-inline">&#92;(&#92;mathbb N&#95;0=&#92;{0,1,&#92;ldots&#92;}&#92;)</span> とする。状態 <span class="math-inline">&#92;(s&#92;)</span> の資源列 <span class="math-inline">&#92;(x&#95;p,x&#95;k&#92;)</span> と第10節の抵抗力 <span class="math-inline">&#92;(&#92;rho&#92;in&#92;tfrac12&#92;mathbb N&#95;0&#92;)</span> から、コウの評価を定める。

<div class="math-display">
\[
\begin{aligned}
\mathrm{Ko}_s(\rho)&amp;=\mathrm{Ko}(\mu_p,\mu_k,\rho,\beta_p,\beta_k)\\
\mathrm{Dead}&amp;\prec\mathrm{Ko}_s(\rho)\prec\mathrm{Alive}
\end{aligned}
\]
</div>

添字は資源を表す。コウ同士はこの 5 成分を左から辞書式に比較する。

## 8. 万年判定に使う補助ゲーム {#8-auxiliary-game}

### 二つの開始局面

両収支が 0 でパスを含みコウ材使用がない一周に対し、<span class="math-inline">&#92;(c=c&#95;n&#92;)</span>、<span class="math-inline">&#92;(y=&#92;tau(c,&#92;mathrm{Pass})&#92;)</span> とする。二局面は空の履歴から始め、組を作るパスはどちらのゲームにも数えない。

<div class="math-display">
\[
(a,d)=\begin{cases}(c,y)&amp;t(c)=A\\(y,c)&amp;t(c)=D\end{cases}
\]
</div>

### 捕獲の保証

第4節の遷移を使い、コウ材の使用だけを第9節で制限する。非終端では常にパスできる。再訪では止めず、盤面終端でのみ止める。

各戦略は自分の手番の合法履歴ごとに許された一手を選ぶ。条件 <span class="math-inline">&#92;(&#92;Pi&#92;)</span> のもとで攻めが捕獲を保証できる局面の集合を <span class="math-inline">&#92;(&#92;operatorname{Win}(&#92;Pi)&#92;)</span> とする。両者は条件とそのパラメータを開始時に知る。

<div class="math-display">
\[
\begin{aligned}
x\in\operatorname{Win}(\Pi)
&amp;\iff \exists\sigma_A\ \forall\sigma_D\ \exists i\ge 0:\\
&amp;\qquad T(c_i)=\mathrm{Dead}
\end{aligned}
\]
</div>

<span class="math-inline">&#92;(c&#95;i&#92;)</span> は <span class="math-inline">&#92;(c&#95;0=x&#92;)</span> から両戦略で進めた対局中の局面に限る。無限対局では捕獲失敗となる。

## 9. 遅延評価 δ と捕獲保証 Kill {#9-delay}

<span class="math-inline">&#92;(k,N&#92;in&#92;mathbb N&#95;0&#92;)</span> とする。次の二つの条件を別々に適用する。

| 条件 | コウ材を使える側 | 制限 |
| --- | --- | --- |
| <span class="math-inline">&#92;(&#92;Pi^A&#95;k&#92;)</span> | 攻めのみ | 初回使用の前に守りがパスした回数が <span class="math-inline">&#92;(k&#92;)</span> 未満。初回使用後は制限なし。 |
| <span class="math-inline">&#92;(&#92;Pi^D&#95;N&#92;)</span> | 守りのみ | 最初の <span class="math-inline">&#92;(N&#92;)</span> 手の間だけ。双方の着手を通算し、パスも 1 手と数える。 |

コウ材を使わずに取ってもよい。捕獲までの手数に制限はない。<span class="math-inline">&#92;(k=0&#92;)</span> と <span class="math-inline">&#92;(N=0&#92;)</span> ではいずれもコウ材を使えない。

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

<span class="math-inline">&#92;(&#92;min&#92;varnothing=+&#92;infty&#92;)</span> とする。許される手の包含関係から次を得る。

<div class="math-display">
\[
\cdots\subseteq W_2\subseteq W_1\subseteq
\boxed{W_0=L_0}
\subseteq L_1\subseteq L_2\subseteq\cdots
\]
</div>

従って <span class="math-inline">&#92;(&#92;operatorname{Kill}(x)&#92;)</span> なら <span class="math-inline">&#92;(&#92;delta(x)=0&#92;)</span>。逆は[隅の曲がり四目](examples/bent.md)の途中図で成り立たない。

[有限回での計算](calculation.md) · [期限を知らない場合の定常戦略](properties.md#expiry)

## 10. 裁定と抵抗力 {#10-adjudication}

第8節の組 <span class="math-inline">&#92;(a,d&#92;)</span> に対し、<span class="math-inline">&#92;(&#92;delta(a)&#92;)</span> を**攻め番δ**、<span class="math-inline">&#92;(&#92;delta(d)&#92;)</span> を**守り番δ**と呼ぶ。

**万年判定** <span class="math-inline">&#92;(&#92;mathcal R&#95;s(a,d)&#92;)</span> は守り番 <span class="math-inline">&#92;(d&#92;)</span> で生き・死に・コウを決める。補助ゲームの着手は主ゲームの資源列に加えない。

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

コウの場合、[両手番の遅延評価](properties.md#delay-order)は <span class="math-inline">&#92;(0&#92;le&#92;delta(a)&#92;le&#92;delta(d)&lt;+&#92;infty&#92;)</span> を満たす。その平均が抵抗力 <span class="math-inline">&#92;(&#92;rho&#92;)</span> である。

再訪の裁定 <span class="math-inline">&#92;(J&#92;)</span> では、循環部の収支 <span class="math-inline">&#92;(&#92;Delta&#92;)</span> を <span class="math-inline">&#92;(0=(0,0)&#92;)</span> と辞書式に比較する。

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

## 11. ゲームの値と解 {#11-solution}

上から最初に該当する行を使う。盤面終端と再訪で終了し、それ以外では攻めが最小化、守りが最大化する。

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

終了時の正解手集合は空集合とする。それ以外では最善値を達成するすべての手を正解とする。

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

[例題一覧](examples.md) · [仕様が保証すること](properties.md) · [有限回での計算](calculation.md)
