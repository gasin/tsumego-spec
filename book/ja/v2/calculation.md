# 有限回での計算

[第9節](formal-model.md#9-delay)の二つの勝ち集合は、コウ材なしの捕獲から出発する。

<div class="math-display">
\[
\underbrace{\cdots\subseteq W_2\subseteq W_1}_{N}
\subseteq\boxed{W_0=L_0}\subseteq
\underbrace{L_1\subseteq L_2\subseteq\cdots}_{k}
\]
</div>

| 変える条件 | 集合の変化 | 読み取る値 |
| --- | --- | --- |
| 守りがコウ材を使える手数 N | 縮小 | 最後まで残れば Kill |
| 攻めの初回使用を許す閾値 k | 拡大 | 初めて入る k が δ |

## 一手の逆算

両開始局面を含む有限な局面集合 <span class="math-inline">&#92;(Y&#92;)</span> を取る。非終端からはコウ材を使う手も含め、全合法手の遷移先を <span class="math-inline">&#92;(Y&#92;)</span> に含める。以下の集合はすべて <span class="math-inline">&#92;(Y&#92;)</span> 上で考える。

合法手集合 <span class="math-inline">&#92;(U(c)&#92;)</span> と着手の成功条件 <span class="math-inline">&#92;(E(c,m)&#92;)</span> から、攻めが成功を保証できる局面を求める。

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

双方ともコウ材を使えないときの合法手を <span class="math-inline">&#92;(U&#95;0&#92;)</span>、攻めだけ、守りだけが使えるときの合法手をそれぞれ <span class="math-inline">&#92;(U&#95;A,U&#95;D&#92;)</span> とする。遷移先の判定を次のように略記する。

<div class="math-display">
\[
E_Z(c,m)\iff \tau(c,m)\in Z,\qquad
\operatorname{Pre}_i(Z)=\operatorname{Pre}(U_i,E_Z)
\]
</div>

## 出発点と捕獲可能な範囲

空集合から変化が止まるまで反復した結果を <span class="math-inline">&#92;(&#92;operatorname{lfp}&#92;)</span> と書く。最初に Dead が入り、反復ごとに捕獲の証明に使える手数が増える。[有限の証明木](properties.md)で捕獲を保証できる局面がすべて入る。

<div class="math-display">
\[
\begin{aligned}
W_0=L_0&amp;=\operatorname{lfp}_Z\operatorname{Pre}_0(Z)\\
C&amp;=\operatorname{lfp}_Z\operatorname{Pre}_A(Z)
\end{aligned}
\]
</div>

<span class="math-inline">&#92;(C&#92;)</span> は攻めだけが初めから制限なくコウ材を使えるときの勝ち集合である。初回使用後の判定に使う。

## 守りの期限を延ばす {#expiry-test}

残りが <span class="math-inline">&#92;(N+1&#92;)</span> 手なら、守りだけがコウ材を使える条件で一手進めると残りは <span class="math-inline">&#92;(N&#92;)</span> 手になる。

<div class="math-display">
\[
W_{N+1}=\operatorname{Pre}_D(W_N)
\]
</div>

守りの選択肢が増えるので <span class="math-inline">&#92;(W&#95;1&#92;subseteq W&#95;0&#92;)</span>。以後も Pre の単調性で集合は縮小する。隣り合う集合が一致すれば以後も同じである。真に縮むのは高々 <span class="math-inline">&#92;(&#124;W&#95;0&#124;&#92;)</span> 回なので、

<div class="math-display">
\[
\operatorname{Kill}(x)\iff x\in\bigcap_{N\ge0}W_N
\iff x\in W_{|W_0|}
\]
</div>

極限は <span class="math-inline">&#92;(W&#95;0&#92;)</span> にとどまれる最大の集合である。実際、<span class="math-inline">&#92;(Z&#92;subseteq W&#95;0&#92;)</span> かつ <span class="math-inline">&#92;(Z&#92;subseteq&#92;operatorname{Pre}&#95;D(Z)&#92;)</span> なら、帰納法で全 <span class="math-inline">&#92;(N&#92;)</span> に対して <span class="math-inline">&#92;(Z&#92;subseteq W&#95;N&#92;)</span>。逆に極限自身が両条件を満たす。

## 攻めの初回使用を遅くまで許す {#delay-test}

<span class="math-inline">&#92;(y=&#92;tau(c,m)&#92;)</span> とする。初回使用後は捕獲できればよい。守りのパスで残りの閾値が一つ減る。他の手では閾値は変わらない。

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

<span class="math-inline">&#92;(L&#95;k&#92;subseteq C&#92;)</span> は明らか。逆に <span class="math-inline">&#92;(C&#92;)</span> に入る局面では、初めて加わった反復番号を毎手下げれば有限手で取れる。従って初回使用前の守りのパス数にも上限があり、ある <span class="math-inline">&#92;(L&#95;k&#92;)</span> に入る。

次の集合は直前の集合と固定した <span class="math-inline">&#92;(C&#92;)</span> だけで決まる。従って <span class="math-inline">&#92;(L&#95;k=L&#95;{k+1}&#92;)</span> なら以後も同じで、その集合は <span class="math-inline">&#92;(C&#92;)</span> に等しい。真に広がるのは高々 <span class="math-inline">&#92;(&#124;C&#92;setminus L&#95;0&#124;&#92;)</span> 回である。

<div class="math-display">
\[
C=\bigcup_{k\ge0}L_k=L_{|C\setminus L_0|},\qquad
x\notin C\iff\delta(x)=+\infty
\]
</div>

両方向とも停止条件は**集合全体の一致**である。調べている一局面だけが変化しなくても反復は続ける。

## μ と β を一周期で求める {#period}

接頭部の長さを <span class="math-inline">&#92;(m&#92;)</span>、周期の長さを <span class="math-inline">&#92;(&#92;ell&#92;)</span> とする。有限列では末尾に 0 を繰り返し、<span class="math-inline">&#92;(&#92;ell=1&#92;)</span> とする。<span class="math-inline">&#92;(S&#95;i,D&#95;i&#92;)</span> は[第7節](formal-model.md#7-resource-valuation)のとおり接頭部の先頭から累積する。

<div class="math-display">
\[
\mu=\frac1\ell\sum_{i=m+1}^{m+\ell}S_i,\qquad
\beta=\frac1\ell\sum_{i=m+1}^{m+\ell}D_i
\]
</div>

一周期の増減の和は 0 なので、累積差 <span class="math-inline">&#92;(S&#95;i&#92;)</span> は周期に入る。その平均を引いた <span class="math-inline">&#92;(S&#95;i-&#92;mu&#92;)</span> も一周期の和が 0 になり、<span class="math-inline">&#92;(D&#95;i&#92;)</span> も周期に入る。どちらの長期平均も一周期の平均に等しい。

{{#include ../spec/formal-model.md:closed-forms}}

<a id="appendix-a"></a>

## 付録 A. 同値な不動点による定式化

同じ集合族を次の規則を満たす最小の集合族としても定義できる。
各成分を空集合から同時に増やす。y は局面 c で手 m を打った遷移先とする。
攻めが初めてコウ材を使った後は、遷移先の δ が有限ならよい。
残りが 0 のときに守りがパスしても 0 のままである。
この形は証明に便利であり、計算には上記の有限の手順を使える。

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

## 付録 B. 部分探索と証明 {#escape}

**δ が無限の場合**　攻めだけがコウ材を使える条件で、対象局面を含み Dead を含まない集合を示す。非終端の攻め番では全合法手の遷移先が、守り番では少なくとも一手の遷移先が集合内にあればよい。

**δ が 0 の場合**　このときだけ Kill を調べる。守りだけがコウ材を使える条件で、守りが有限手で <span class="math-inline">&#92;(W&#95;0&#92;)</span> の外に出ることを強制できるかを調べてもよい。これを脱出判定と呼ぶ。反復で除かれるのは、守りがその手数以内に脱出を強制できる局面である。

循環を含む集合で Kill を証明するには、集合内にとどまれることに加え、全局面が <span class="math-inline">&#92;(W&#95;0&#92;)</span> に属することも確認する。再訪や探索予算の消尽だけでは判定できない。
