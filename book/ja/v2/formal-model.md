# 形式的な定義

**2.0.0 · 英語正文の日本語訳** ／ [はじめに](model.md)

[用語一覧](terminology.md) · [再訪](#6-first-revisit) · [補助ゲーム](#8-auxiliary-game) · [遅延評価](#9-delay) · [裁定](#10-adjudication) · [解](#11-solution)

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

<span class="math-inline">&#92;(m&#92;in L(c)&#92;)</span> が <span class="math-inline">&#92;(q&#92;in K&#92;)</span> への着手 <span class="math-inline">&#92;(&#92;mathrm{Play}(q)&#92;)</span> であるときに限り <span class="math-inline">&#92;(&#92;operatorname{pay}(c,m)&#92;)</span> を真とする。この手は外部コウ材を一つ使う。主ゲームでは両者とも使用回数に上限はない。補助ゲームでコウ材を使える側は第8節で定める。以下の遷移は合法手に対してのみ定義する。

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

第6節で得た各資源列 <span class="math-inline">&#92;(x&#92;)</span> の増減に 1 から番号を付け、有限列の末尾を 0 で補う。<span class="math-inline">&#92;(S&#95;x(n)&#92;)</span> は最初の <span class="math-inline">&#92;(n&#92;)</span> 項の累積差である。長期平均 <span class="math-inline">&#92;(&#92;mu&#92;)</span> と一次補正 <span class="math-inline">&#92;(&#92;beta&#92;)</span> をチェザロ平均で定義する。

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

### 評価値の順序

<span class="math-inline">&#92;(&#92;mathbb N&#95;0=&#92;{0,1,&#92;ldots&#92;}&#92;)</span> とする。コウは有理数の組を左から辞書式に比較する。抵抗力 <span class="math-inline">&#92;(&#92;eta&#92;)</span> は第10節で指定する。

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

## 8. 補助ゲーム {#8-auxiliary-game}

### 二つの開始局面

両収支が 0 でパスを含みコウ材使用がない一周に対し、<span class="math-inline">&#92;(c=c&#95;n&#92;)</span>、<span class="math-inline">&#92;(y=&#92;tau(c,&#92;mathrm{Pass})&#92;)</span> とする。二局面は空の履歴から始め、組を作るパスはどちらのゲームにも数えない。

<div class="math-display">
\[
(a,d)=\begin{cases}(c,y)&amp;t(c)=A\\(y,c)&amp;t(c)=D\end{cases}
\]
</div>

### コウ材の使用条件と合法手

条件 <span class="math-inline">&#92;(&#92;Pi&#95;i&#92;)</span> のもとでの合法手集合を <span class="math-inline">&#92;(U&#95;i(c)&#92;)</span> とする。<span class="math-inline">&#92;(&#92;Pi&#95;0&#92;)</span> では双方ともコウ材を使えない。<span class="math-inline">&#92;(&#92;Pi&#95;A&#92;)</span> では攻めだけ、<span class="math-inline">&#92;(&#92;Pi&#95;D&#92;)</span> では守りだけが回数の制限なく使える。盤面終端に達するまでは常にパスできる。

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

### 捕獲の保証と循環

条件 <span class="math-inline">&#92;(&#92;Pi&#92;)</span> で各純粋戦略は自分の非終端の合法履歴ごとに許された一手を選ぶ。<span class="math-inline">&#92;(c&#95;0=x&#92;)</span> からの対局を <span class="math-inline">&#92;(&#92;lambda&#95;x^&#92;Pi(&#92;sigma&#95;A,&#92;sigma&#95;D)&#92;)</span>、開始・終端を含む局面の添字集合を <span class="math-inline">&#92;(&#92;operatorname{dom}(&#92;lambda)&#92;)</span> とする。盤面終端でのみ停止し、無限対局では捕獲失敗とする。

<div class="math-display">
\[
\begin{aligned}
\operatorname{Cap}(\lambda)&amp;\iff \exists i\in\operatorname{dom}(\lambda):\ T(c_i)=\mathrm{Dead}\\
\operatorname{Win}_\Pi(x)&amp;\iff \exists\sigma_A\ \forall\sigma_D:\quad
  \operatorname{Cap}(\lambda_x^\Pi(\sigma_A,\sigma_D))
\end{aligned}
\]
</div>

## 9. 遅延評価 {#9-delay}

条件 <span class="math-inline">&#92;(&#92;Pi&#95;A&#92;)</span> での対局 <span class="math-inline">&#92;(&#92;lambda&#92;)</span> で、攻めの初回コウ材使用の着手番号を <span class="math-inline">&#92;(i&#95;&#42;&#92;)</span> とする。着手は 0 から数え、使用がなければ <span class="math-inline">&#92;(i&#95;&#42;=+&#92;infty&#92;)</span> とする。

<div class="math-display">
\[
g(\lambda)=\begin{cases}
+\infty&amp;\neg\operatorname{Cap}(\lambda)\\
0&amp;\operatorname{Cap}(\lambda),\ i_*=+\infty\\
1+\displaystyle\sum_{i&lt;i_*}[t(c_i)=D\land m_i=\mathrm{Pass}]&amp;\operatorname{Cap}(\lambda),\ i_*&lt;+\infty
\end{cases}
\]
</div>

角括弧は真なら 1、偽なら 0 を表す。

<div class="math-display">
\[
\begin{aligned}
L_k&amp;=\{x\mid\exists\sigma_A\ \forall\sigma_D:\ g(\lambda_x^{\Pi_A}(\sigma_A,\sigma_D))\le k\},\quad k\in\mathbb N_0\\
\delta(x)&amp;=\min\{k\in\mathbb N_0\mid x\in L_k\}\\
&amp;=\min_{\sigma_A}\ \sup_{\sigma_D}\ g(\lambda_x^{\Pi_A}(\sigma_A,\sigma_D)),\qquad\min\varnothing=+\infty
\end{aligned}
\]
</div>

遅延評価が 0 の局面集合を <span class="math-inline">&#92;(F&#92;)</span>、遅延評価が有限の局面集合を <span class="math-inline">&#92;(C&#92;)</span> とする。

<div class="math-display">
\[
\begin{aligned}
F&amp;=\{x\mid\delta(x)=0\}=L_0=\{x\mid\operatorname{Win}_{\Pi_0}(x)\}\\
C&amp;=\{x\mid\delta(x)&lt;+\infty\}=\{x\mid\operatorname{Win}_{\Pi_A}(x)\}
\end{aligned}
\]
</div>

### 遅延評価 0 からの脱出

<span class="math-inline">&#92;(F&#92;)</span> を固定し、条件 <span class="math-inline">&#92;(&#92;Pi&#95;D&#92;)</span> で有限手のうちに（開始時点を含む） <span class="math-inline">&#92;(F&#92;)</span> の外に出れば脱出とする。守りが脱出を保証できない局面の集合を <span class="math-inline">&#92;(S&#92;)</span> とする。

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

S は、守りのコウ材にどんな有限の期限を設けても、攻めがコウ材なしで捕獲を保証できる局面の集合に等しい。[期限と定常戦略](properties.md#expiry)を参照。

### 抵抗力

第8節の組で <span class="math-inline">&#92;(d&#92;in C&#92;setminus S&#92;)</span> の場合に限り、次の抵抗力を定める。

<div class="math-display">
\[
0\le\delta(a)\le\delta(d)&lt;+\infty,\qquad \rho(a,d)=\frac{\delta(a)+\delta(d)}{2}
\]
</div>

## 10. 裁定 {#10-adjudication}

補助ゲームの裁定 <span class="math-inline">&#92;(&#92;mathcal R&#92;)</span> は守り番の開始局面 <span class="math-inline">&#92;(d&#92;)</span> で分岐する。

<div class="math-display">
\[
\mathcal R(a,d)=\begin{cases}
\mathrm{Alive}&amp;d\notin C\\
\mathrm{Dead}&amp;d\in S\\
\mathrm{Ko}(\rho(a,d))&amp;d\in C\setminus S
\end{cases}
\]
</div>

<span class="math-inline">&#92;(B&#95;s&#92;)</span> は Alive と Dead をそのまま返し、<span class="math-inline">&#92;(&#92;mathrm{Ko}(&#92;eta)&#92;)</span> を <span class="math-inline">&#92;(&#92;operatorname{KoScore}(s,&#92;eta)&#92;)</span> に変換する。補助ゲームの着手は主ゲームの資源列に加えない。再訪裁定 <span class="math-inline">&#92;(J&#92;)</span> では収支の <span class="math-inline">&#92;(0&#92;)</span> を <span class="math-inline">&#92;((0,0)&#92;)</span> の略とし、収支を辞書式順序で比べる。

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

## 11. ゲームの値と解 {#11-solution}

状態 <span class="math-inline">&#92;(s&#92;)</span> の値を <span class="math-inline">&#92;(V(s)&#92;)</span>、正解手集合を <span class="math-inline">&#92;(M^&#42;(s)&#92;)</span> とする。攻めは最小化し、守りは最大化する。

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

[例題一覧](examples.md) · [仕様が保証すること](properties.md) · [有限回での計算](calculation.md)
