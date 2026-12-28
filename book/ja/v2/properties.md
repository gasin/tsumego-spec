# 仕様が保証すること

以下の節番号は[形式的な定義](formal-model.md)を指す。

## 盤面終端を有限手で判定できる

着手範囲 <span class="math-inline">&#92;(Q&#92;)</span> が制限するのは石を置ける点である。呼吸点は盤全体 <span class="math-inline">&#92;(X&#92;)</span> で数え、<span class="math-inline">&#92;(Q&#92;)</span> の外の石も取られ得る。仮想着手列では攻めだけが石を置く。着手のたびに <span class="math-inline">&#92;(Q&#92;)</span> 内の攻めの石が一つ増え、攻めの石は減らないので、列の長さは高々 <span class="math-inline">&#92;(|Q|&#92;)</span> である。

## 主ゲームの停止と最善値

主ゲームは高々 <span class="math-inline">&#92;(&#124;&#92;mathcal C&#124;&#92;)</span> 手で終わる。

第5節より、着手直前の局面はすべて異なる。従ってゲーム木は有限で、各選択点には合法手がある。終端からの後退帰納法で評価値が一意に定まる。各選択点でその値を達成する手を選ぶと、次の保証が得られる。

主ゲームの状態 <span class="math-inline">&#92;(s&#92;)</span> から純粋戦略 <span class="math-inline">&#92;(&#92;sigma&#95;A&#92;)</span> と <span class="math-inline">&#92;(&#92;sigma&#95;D&#92;)</span> に従ったときの評価を <span class="math-inline">&#92;(U&#95;s&#92;)</span> とする。各戦略はそれまでの全着手履歴を参照できる。補助ゲームの裁定は主ゲームの終端評価に含める。最適戦略 <span class="math-inline">&#92;(&#92;sigma&#95;A^&#42;&#92;)</span> と <span class="math-inline">&#92;(&#92;sigma&#95;D^&#42;&#92;)</span> が存在し、相手がどの合法な戦略を選んでも、攻めは評価を <span class="math-inline">&#92;(V(s)&#92;)</span> 以下に、守りは <span class="math-inline">&#92;(V(s)&#92;)</span> 以上にできる。

<div class="math-display">
\[
U_s(\sigma_A^*,\sigma_D)\le U_s(\sigma_A^*,\sigma_D^*)=V(s)\le U_s(\sigma_A,\sigma_D^*).
\]
</div>

## 補助ゲームの証明が有限で済む理由

捕獲を保証する戦略を一つ固定する。攻め番ではその戦略が選ぶ一手だけを残し、守り番では許された応手をすべて残す。各枝は捕獲で止める。どの節点でも子の数は有限なので、深さに上限がなければ、残りの深さに上限がない子を選び続けることができる。こうして捕獲を避ける無限対局ができてしまい、仮定に反する。これがケーニヒの補題による議論である。

従って、その戦略に対するすべての応手に共通の有限な手数上限がある。逆に、有限の証明木があれば各選択点でその木に沿う手を選べる。<span class="math-inline">&#92;(g(&#92;lambda)&#92;le k&#92;)</span> を満たす捕獲にも同じ議論が使える。両者の役割を交換し、初めて <span class="math-inline">&#92;(F&#92;)</span> を出た時点で枝を止めれば、脱出にも適用できる。再訪だけでは捕獲も脱出も証明できない。

同じ局面に至る手を一つにまとめるときは、成功条件に関わる情報をすべて残す。例えば、初回のコウ材使用を判定するまでは、それまでの守りのパス数も区別する。こうして同じ状態に至る手だけをまとめれば、各段で選べる遷移先の集合は変わらない。証明木の高さについての帰納法により、捕獲や脱出を保証できるかどうかも変わらない。

## 守りのコウ材の期限と定常戦略 {#expiry}

守りだけが最初の N 手の間、コウ材を使えるとする。攻めと守りの着手を通算し、パスも 1 手と数える。N は 0 以上の整数で、0 なら初めから双方とも使えない。捕獲は期限後でもよい。

Win(x, N, σ) は、局面 x から攻めが戦略 σ で、守りのどの応手に対しても有限手で捕獲できることを表す。双方とも履歴を参照でき、守りは残り手数を知っている。

<div class="math-display">
\[
\begin{aligned}
x\in S
&amp;\iff \forall N\ \exists\sigma:\ \operatorname{Win}(x,N,\sigma)\\
&amp;\iff \exists\sigma\ \forall N:\ \operatorname{Win}(x,N,\sigma)
\end{aligned}
\]
</div>

上段では攻めが N を聞いてから戦略を選ぶ。下段では残り手数は分からず、期限が切れたかどうかだけを知らされる。勝てる局面は同じである。

さらに、S の全局面と全期限に共通する**一つの定常戦略**がある。

<div class="math-display">
\[
\exists\pi\ \forall x\in S\ \forall N:\ \operatorname{Win}(x,N,\pi)
\]
</div>

戦略 π は現在の局面と期限切れの有無だけで手を選ぶ。

| 時点 | 攻めの選び方 |
| --- | --- |
| 期限前 | S にとどまる手を選ぶ |
| 期限後 | コウ材なしで捕獲を保証できる最短手数を減らす |

[隅の曲がり四目](examples/bent.md)では、白がパスを続ける間、黒も待てる。期限が切れたら黒から仕掛ければよい。白がいつまでもコウ材を使える場合には、この保証はない。

[不動点による証明と停止性](calculation.md#expiry-test)

## 二つの遅延評価の順序

<span class="math-inline">&#92;(c=a&#92;)</span> なら攻めは守りのパス数を増やさずに <span class="math-inline">&#92;(d&#92;)</span> へ移れる。<span class="math-inline">&#92;(c=d&#92;)</span> なら守りのパスで <span class="math-inline">&#92;(a&#92;)</span> に移る変化にも攻めは対応する必要がある。いずれの場合も <span class="math-inline">&#92;(&#92;delta(a)&#92;le&#92;delta(d)&#92;)</span> となる。<span class="math-inline">&#92;(C&#92;)</span> 上での有限性は[有限回での計算](calculation.md)で示す。
