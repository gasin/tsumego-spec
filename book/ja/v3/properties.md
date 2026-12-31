# 仕様が保証すること

以下の節番号は[形式的な定義](formal-model.md)を指す。

## 盤面終端を有限手で判定できる

着手範囲 <span class="math-inline">&#92;(Q&#92;)</span> が制限するのは石を置ける点である。呼吸点は盤全体 <span class="math-inline">&#92;(X&#92;)</span> で数え、<span class="math-inline">&#92;(Q&#92;)</span> の外の石も取られ得る。仮想着手列では攻めだけが石を置く。着手のたびに <span class="math-inline">&#92;(Q&#92;)</span> 内の攻めの石が一つ増え、攻めの石は減らないので、列の長さは高々 <span class="math-inline">&#92;(|Q|&#92;)</span> である。

## 主ゲームの停止と最善値

主ゲームは高々 <span class="math-inline">&#92;(&#124;&#92;mathcal C&#124;&#92;)</span> 手で終わる。

第5節より、着手直前の局面はすべて異なる。従ってゲーム木は有限で、各選択点には合法手がある。終端からの後退帰納法で評価値が一意に定まる。各選択点でその値を達成する手を選ぶと、次の保証が得られる。

主ゲームの状態 <span class="math-inline">&#92;(s&#92;)</span> から純粋戦略 <span class="math-inline">&#92;(&#92;sigma&#95;A&#92;)</span> と <span class="math-inline">&#92;(&#92;sigma&#95;D&#92;)</span> に従ったときの評価を <span class="math-inline">&#92;(&#92;operatorname{Outcome}&#95;s&#92;)</span> とする。各戦略はそれまでの全着手履歴を参照できる。万年判定の結果は主ゲームの終端評価に含める。最適戦略 <span class="math-inline">&#92;(&#92;sigma&#95;A^&#42;&#92;)</span> と <span class="math-inline">&#92;(&#92;sigma&#95;D^&#42;&#92;)</span> が存在し、相手がどの合法な戦略を選んでも、攻めは評価を <span class="math-inline">&#92;(V(s)&#92;)</span> 以下に、守りは <span class="math-inline">&#92;(V(s)&#92;)</span> 以上にできる。

<div class="math-display">
\[
\operatorname{Outcome}_s(\sigma_A^*,\sigma_D)\le \operatorname{Outcome}_s(\sigma_A^*,\sigma_D^*)=V(s)\le \operatorname{Outcome}_s(\sigma_A,\sigma_D^*).
\]
</div>

## 補助ゲームの証明が有限で済む理由

捕獲を保証する戦略を一つ固定する。攻め番ではその戦略が選ぶ一手だけを残し、守り番では許された応手をすべて残す。各枝は捕獲で止める。どの節点でも子の数は有限なので、深さに上限がなければ、残りの深さに上限がない子を選び続けることができる。こうして捕獲を避ける無限対局ができてしまい、仮定に反する。これがケーニヒの補題による議論である。

従って、固定した <span class="math-inline">&#92;(k&#92;)</span> や <span class="math-inline">&#92;(N&#92;)</span> に対しては、すべての応手に共通の有限な手数上限がある。逆に、有限の証明木があれば各選択点でその木に沿う手を選べる。再訪だけでは捕獲の証明にならない。

同じ局面に至る手をまとめるときは、以後の合法手に関わる情報を残す。<span class="math-inline">&#92;(L&#95;k&#92;)</span> では初回使用の有無と使用前の守りのパス数、<span class="math-inline">&#92;(W&#95;N&#92;)</span> では残り手数である。各段の選択肢が保たれるので、証明木の高さについての帰納法で勝敗も保たれる。

## 守りのコウ材の期限と定常戦略 {#expiry}

<span class="math-inline">&#92;(&#92;operatorname{Win}(x,N,&#92;sigma)&#92;)</span> は、守りだけが最初の N 手の間コウ材を使えるとき、攻めの戦略 σ が局面 x から捕獲を保証することを表す。守りは残り手数を知り、双方とも履歴を参照できる。

<div class="math-display">
\[
\begin{aligned}
\operatorname{Kill}(x)
&amp;\iff \forall N\ \exists\sigma:\ \operatorname{Win}(x,N,\sigma)\\
&amp;\iff \exists\sigma\ \forall N:\ \operatorname{Win}(x,N,\sigma)
\end{aligned}
\]
</div>

上段では攻めが N を聞いてから戦略を選ぶ。下段では期限が切れたかどうかだけが分かる。さらに、全勝ち局面と全有限期限に共通する**一つの定常戦略**がある。

<div class="math-display">
\[
\exists\pi\ \forall x\ \forall N:\quad
\operatorname{Kill}(x)\Rightarrow\operatorname{Win}(x,N,\pi)
\]
</div>

戦略 π が使うのは現在の局面と期限切れの有無だけである。[不動点の性質](calculation.md#expiry-test)から、次のように手を選べる。

| 時点 | 攻めの選び方 |
| --- | --- |
| 期限前 | Kill が成り立つ局面にとどまる |
| 期限後 | コウ材なしで捕獲を保証できる最短手数を減らす |

守りのどの応手でも期限前は Kill が保たれる。それまでに捕獲が済んでいなければ、期限が切れた時点で <span class="math-inline">&#92;(W&#95;0=L&#95;0&#92;)</span> にいる。捕獲までの手数は N によって変わり得る。

[隅の曲がり四目](examples.md#bent)では、白がパスを続ける間、黒も待てる。期限が切れたら黒から仕掛ければよい。白がいつまでもコウ材を使える場合には、この保証はない。

## 攻め番δと守り番δの大小関係 {#delay-order}

<span class="math-inline">&#92;(c=a&#92;)</span> なら攻めは守りのパス数を増やさずに <span class="math-inline">&#92;(d&#92;)</span> へ移れる。<span class="math-inline">&#92;(c=d&#92;)</span> なら守りのパスで <span class="math-inline">&#92;(a&#92;)</span> に移る変化にも攻めは対応する必要がある。従って、

<div class="math-display">
\[
d\in L_k\implies a\in L_k,\qquad
\delta(a)\le\delta(d)
\]
</div>

特に <span class="math-inline">&#92;(&#92;delta(d)=0&#92;)</span> なら <span class="math-inline">&#92;(&#92;delta(a)=0&#92;)</span> なので、<span class="math-inline">&#92;(a&#92;)</span> からの計算を省ける。

## 接頭部と比較順

各候補の初回再訪と裁定を固定する。両候補の前に同じ有限の資源列を付けると、パス収支 a とコウ材収支 b の分だけ評価が平行移動する。

<div class="math-display">
\[
(U,\mu_k)\longmapsto(U+a,\mu_k+b)
\]
</div>

したがって優劣と同率は変わらない。実際の手順を変更して別の初回再訪が生じる場合は、裁定からやり直す。同じ無限列を異なる接頭部と周期で表しても、ρ が同じなら同じ評価になる。たとえば +(-+) と (+-) は同じパス列である。

守りにとって μp が 1 小さい候補が U で逆転する条件は、抵抗力が相手候補より 2 を超えて大きいこと。差がちょうど 2 のときは μk で決まる。δ(d) が既知の有限のコウでは、遅延の大小関係から次の範囲が得られる。

<div class="math-display">
\[
\mu_p+\frac{\delta(d)}4\le U\le\mu_p+\frac{\delta(d)}2
\]
</div>
