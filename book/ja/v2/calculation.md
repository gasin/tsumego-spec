# 有限回での計算

[形式的な定義の第8〜10節](formal-model.md#8-auxiliary-game)で定めた補助ゲームの計算方法を示す。まず捕獲できるかを調べ、必要な場合だけ遅延評価や脱出を調べる。戦略を有限の証明木で扱える理由は[仕様が保証すること](properties.md)を参照。

## 有限グラフ上での計算

両開始局面を含む有限集合 <span class="math-inline">&#92;(Y&#92;subseteq&#92;mathcal C&#92;)</span> を取る。<span class="math-inline">&#92;(Y&#92;)</span> の各非終端局面からの合法手の遷移先を、コウ材を使う手も含めてすべて <span class="math-inline">&#92;(Y&#92;)</span> に含める。<span class="math-inline">&#92;(n=|Y|&#92;)</span> とし、本節の <span class="math-inline">&#92;(F,C,S,L&#95;k&#92;)</span> と補集合はすべて <span class="math-inline">&#92;(Y&#92;)</span> 上で考える。<span class="math-inline">&#92;(Y&#92;)</span> から始まるどの対局も <span class="math-inline">&#92;(Y&#92;)</span> 内にとどまるため、制限しても判定は変わらない。合法手集合 <span class="math-inline">&#92;(U(c)&#92;)</span> と各手の成功条件 <span class="math-inline">&#92;(E(c,m)&#92;)</span> に対して次を定める。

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

第8節の合法手集合を使い、<span class="math-inline">&#92;(E&#95;Z(c,m)&#92;)</span> を <span class="math-inline">&#92;(&#92;tau(c,m)&#92;in Z&#92;)</span> と定める。最小不動点 <span class="math-inline">&#92;(&#92;operatorname{lfp}&#95;Z&#92;)</span> は空集合から始め、変化がなくなるまで反復して求める。反復のたびに証明木に使える段数が一つ増える。最初に Dead が入り、以後は攻め番で成功する手が一つでもある局面と、守り番でどの応手でも攻めが成功する局面が加わる。

<div class="math-display">
\[
\begin{aligned}
F&amp;=\operatorname{lfp}_Z\operatorname{Pre}(U_0,E_Z)\\
C&amp;=\operatorname{lfp}_Z\operatorname{Pre}(U_A,E_Z)\\
S&amp;=\operatorname{gfp}_Z\bigl(F\cap\operatorname{Pre}(U_D,E_Z)\bigr)
\end{aligned}
\]
</div>

捕獲には Dead に至る有限の証明が必要である。一方、脱出を防げる集合は最大不動点である。<span class="math-inline">&#92;(F&#92;)</span> から始め、攻め番ならすべての手が集合外に出る局面を、守り番なら一手でも集合外に出られる局面を除く。盤面終端の Dead は残す。補集合は有限手で脱出できる局面を加えることで広がる。集合が真に縮むのは高々 <span class="math-inline">&#92;(&#124;F&#124;&#92;)</span> 回である。Dead に至らない循環でも、集合内にとどまり続ければ脱出を防げる。

<span class="math-inline">&#92;(S&#92;subseteq F&#92;)</span> なので、<span class="math-inline">&#92;(d&#92;)</span> からの脱出を調べる必要があるのは <span class="math-inline">&#92;(&#92;delta(d)=0&#92;)</span> の場合だけである。このとき第9節より <span class="math-inline">&#92;(&#92;delta(a)=0&#92;)</span> も分かるため、<span class="math-inline">&#92;(a&#92;)</span> からの遅延評価を別に計算する必要はない。

<span class="math-inline">&#92;(k&#92;ge1&#92;)</span>、<span class="math-inline">&#92;(y=&#92;tau(c,m)&#92;)</span> として、次の成功条件を使う。攻めが初めてコウ材を使えば以降は捕獲だけを調べる。守りのパスでは残りの閾値を 1 減らす。ほかの手は計算中の集合を参照する。

<div class="math-display">
\[
\begin{aligned}
E_{k,Z}(c,m)&amp;\iff\begin{cases}
y\in C&amp;\operatorname{pay}(c,m)\\
y\in L_{k-1}&amp;t(c)=D,\ m=\mathrm{Pass}\\
y\in Z&amp;\text{otherwise}
\end{cases}\\
L_0&amp;=F,\qquad L_k=\operatorname{lfp}_Z\operatorname{Pre}(U_A,E_{k,Z})
\end{aligned}
\]
</div>

<span class="math-inline">&#92;(C&#92;)</span> の計算で各局面が初めて加わった反復番号を順位とする。攻めは順位を下げる手を選べ、守りのどの手でも順位は下がるため、高々 <span class="math-inline">&#92;(n&#92;)</span> 手で取れる。初回のコウ材が必要なら、それ以前の守りのパスは <span class="math-inline">&#92;(n&#92;)</span> 回未満である。従って <span class="math-inline">&#92;(L&#95;n=C&#92;)</span> となり、循環を含むグラフでも <span class="math-inline">&#92;(&#92;delta&#92;)</span> を有限回で求められる。

<span class="math-inline">&#92;(C&#92;)</span> の外では直ちに <span class="math-inline">&#92;(+&#92;infty&#92;)</span> と判定できる。<span class="math-inline">&#92;(C&#92;)</span> の中では初めて <span class="math-inline">&#92;(x&#92;in L&#95;k&#92;)</span> となる <span class="math-inline">&#92;(k&#92;)</span> が <span class="math-inline">&#92;(&#92;delta(x)&#92;)</span> である。手数上限 <span class="math-inline">&#92;(n&#92;)</span> は順位を下げる戦略に対するものであり、別の勝ち方ではそれ以上の手数がかかり得る。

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

## 付録 B. 部分探索と証明

δ が無限であることは、攻めだけがコウ材を使える条件で守りが捕獲を避け続けられると示せば確定する。対象局面を含み、Dead を含まない集合を示す。非終端の攻め番では全合法手の遷移先が集合内にあり、守り番では少なくとも一手の遷移先が集合内にあればよい。集合外の局面を列挙する必要はない。

δ が 0 の場合は、守りだけがコウ材を使える条件で脱出を調べる。攻め番で S に入る手が一つでもあれば、または守り番で全応手が S に入れば、その局面も S に入る。従って、コウ材なしの捕獲を証明する途中で、守りのコウ材を使った取り返しも含めてこの条件を満たすと分かれば、その部分の脱出判定を省ける。

循環をまとめて S に含めるには、候補集合の全局面が F に入ることも独立に確認する。再訪や探索予算の消尽だけではどちらの判定も確定しない。

## 付録 C. 期限と不動点 {#expiry-test}

期限 N を事前に知る攻めが勝てる局面の集合を <span class="math-inline">&#92;(W&#95;N&#92;)</span> とする。期限が切れれば双方ともコウ材を使えない。残りが 1 手以上なら、守りだけが使える条件で 1 手進める。

<div class="math-display">
\[
\begin{aligned}
W_0 &amp;= F\\
W_{N+1} &amp;= \operatorname{Pre}(U_D,E_{W_N})\\
S &amp;= \bigcap_{N\ge 0} W_N = W_{|F|}
\end{aligned}
\]
</div>

守りの選択肢が増えるので W₁ ⊆ F である。Pre の単調性から、以後も集合は広がらない。真に縮むのは高々 |F| 回で、全体が一度一致すれば以後は変わらない。残るのは F 内にとどまれる最大の集合 S である。

S 内では、攻め番なら S に残る手があり、守り番ならどの応手でも S に残る。期限が切れたときには必ず F 内にいるので、以降は F に加わった順位を下げれば捕獲できる。これが[全期限に共通する戦略](properties.md#expiry)を与える。逆に S の外では、期限を |F| 手と知らせても攻めは勝ちを保証できない。
