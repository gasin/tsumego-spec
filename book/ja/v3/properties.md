# 仕様が保証すること

[形式的な定義](formal-model.md)の第1節を満たす問題 <span class="math-inline">&#92;(I&#92;)</span> を固定する。以下の節番号は同章を指す。戦略は、特に断らない限り、手の履歴全体を参照できる純粋戦略とする。

## 盤面終端と主ゲームの手数上限 {#termination}

石配置 <span class="math-inline">&#92;(b&#92;in B&#92;)</span> に対する第3節の仮想着手列 <span class="math-inline">&#92;(z&#92;)</span> と、第6節の規則で生成した主ゲームの履歴 <span class="math-inline">&#92;(H&#92;)</span> は、次の上限を満たす。

<div class="math-display">
\[
z\in\mathcal A_Q(b)\ \Longrightarrow\ |z|\le |Q\setminus b^{-1}(A)|,\qquad |H|\le|\mathcal C|
\]
</div>

Lean · [`attack_preserves_own`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proofs/lean/TsumegoSpecBoard.lean#L95) · [`attack_adds_stone`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proofs/lean/TsumegoSpecBoard.lean#L105) · [`history_bound`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proposals/pass-loop/ModelV2.lean#L196)

## 補助ゲームの捕獲手数 {#finite-tree}

第8節の使用条件 <span class="math-inline">&#92;(&#92;Pi&#92;)</span> と開始局面 <span class="math-inline">&#92;(x&#92;)</span> を固定する。攻めが捕獲を強制できることと、守りの全応手に共通の有限な手数上限 <span class="math-inline">&#92;(h&#92;)</span> で捕獲を強制できることは同値である。

<div class="math-display">
\[
x\in\operatorname{Win}(\Pi)\iff
\exists\sigma_A\ \exists h\in\mathbb N_0\ \forall\sigma_D\
\exists i\le h:\ T(c^{(i)})=\mathrm{Dead}
\]
</div>

Lean · [`uniform`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proposals/pass-loop/Forcing.lean#L79) · [`forced_iff`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proposals/pass-loop/Forcing.lean#L179)

## 遅延の順序と裁定の整合性 {#delay-order}

第8節の開始局面の組 <span class="math-inline">&#92;((a,d)&#92;)</span> と任意の <span class="math-inline">&#92;(k&#92;in&#92;mathbb N&#95;0&#92;)</span> について、次が成り立つ。

<div class="math-display">
\[
\begin{aligned}
d\in L_k&amp;\Longrightarrow a\in L_k,\qquad \delta(a)\le\delta(d)\\
\operatorname{Kill}(d)&amp;\Longrightarrow \delta(d)=\delta(a)=0
\end{aligned}
\]
</div>

第10節の万年判定でコウになる場合、両遅延は有限であり、補正後のパス収支は次の範囲にある。

<div class="math-display">
\[
\mu_{\mathrm p}+\frac{\delta(d)}4\ \le\ U=\mu_{\mathrm p}+\frac{\delta(a)+\delta(d)}4\ \le\ \mu_{\mathrm p}+\frac{\delta(d)}2
\]
</div>

Lean · [`ordered`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proposals/pass-loop/Delta.lean#L377) · [`kill_zero`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proposals/pass-loop/Ruling.lean#L85) · [`ruling_bounds`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proofs/lean/ModelV3.lean#L143)

## 資源列と比較順 {#prefix}

コウ終端の裁定と抵抗力を固定する。パス列とコウ材列のそれぞれに、収支が <span class="math-inline">&#92;(b&#95;{&#92;mathrm p},b&#95;{&#92;mathrm k}&#92;)</span> の有限列を前置すると、評価は次のように変わる。

<div class="math-display">
\[
(U,\mu_{\mathrm k})\longmapsto (U+b_{\mathrm p},\mu_{\mathrm k}+b_{\mathrm k})
\]
</div>

共通の接頭部を付けても大小と同値は変わらない。また、二つの資源列がそれぞれ一致するコウ終端では、抵抗力が等しいときに限り評価が一致する。

Lean · [`prefix_score`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proofs/lean/ModelV3.lean#L42) · [`common_prefix_preserves_order`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proofs/lean/ModelV3.lean#L50) · [`same_streams`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proofs/lean/ModelV3.lean#L117)

二つのコウの値について、第1候補から第2候補を引いた差を <span class="math-inline">&#92;(&#92;Delta U,&#92;Delta&#92;mu&#95;{&#92;mathrm p},&#92;Delta&#92;rho&#92;)</span> と書く。第1候補のパスの長期平均が 1 小さいとき、次が成り立つ。

<div class="math-display">
\[
\Delta\mu_{\mathrm p}=-1\quad\Longrightarrow\quad \Delta U=\frac{\Delta\rho-2}{2}
\]
</div>

<span class="math-inline">&#92;(&#92;Delta&#92;rho=2&#92;)</span> では第1成分が同じになり、コウ材の長期平均で比較する。

Lean · [`one_pass`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proofs/lean/ModelV3.lean#L161)

## 期限を知らずに使える定常戦略 {#expiry}

局面 <span class="math-inline">&#92;(x&#92;)</span> から条件 <span class="math-inline">&#92;(&#92;Pi^D&#95;N&#92;)</span> のもとで攻めの戦略 <span class="math-inline">&#92;(&#92;sigma&#92;)</span> が守りの全応手に対して捕獲を強制することを <span class="math-inline">&#92;(F(x,N,&#92;sigma)&#92;)</span> と書く。<span class="math-inline">&#92;(N&#92;)</span> は非負整数とする。守りは期限を知り、履歴全体を参照できる。

定義では <span class="math-inline">&#92;(&#92;operatorname{Kill}(x)&#92;iff&#92;forall N&#92;,&#92;exists&#92;sigma:&#92; F(x,N,&#92;sigma)&#92;)</span> であり、攻めは期限ごとに戦略を選べる。

攻めには、現在局面と「期限が切れたか」の真偽だけで手を選ぶ一つの定常戦略 <span class="math-inline">&#92;(&#92;pi&#92;)</span> が存在し、すべての開始局面に対して次が成り立つ。

<div class="math-display">
\[
\exists\pi\ \forall x\in\mathcal C:\quad
\bigl(\operatorname{Kill}(x)\iff \forall N:\ F(x,N,\pi)\bigr)
\]
</div>

Lean · [`A_iff_stationary`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proposals/pass-loop/Deadline.lean#L321) · [`uniform`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proposals/pass-loop/DeadlineV2.lean#L181)

## 主ゲームの最善値と正解手 {#solution}

合法な主ゲームの状態 <span class="math-inline">&#92;(s&#92;)</span> から戦略対 <span class="math-inline">&#92;((&#92;sigma&#95;A,&#92;sigma&#95;D)&#92;)</span> が定める終端値を <span class="math-inline">&#92;(O&#95;s(&#92;sigma&#95;A,&#92;sigma&#95;D)&#92;)</span> とする。値の順序 <span class="math-inline">&#92;(&#92;preceq&#92;)</span> は第10節に従う。

各状態の値 <span class="math-inline">&#92;(V(s)&#92;)</span> は一意に定まる。全状態に共通の戦略対 <span class="math-inline">&#92;((&#92;sigma&#95;A^&#42;,&#92;sigma&#95;D^&#42;)&#92;)</span> が存在し、すべての合法な <span class="math-inline">&#92;(s,&#92;sigma&#95;A,&#92;sigma&#95;D&#92;)</span> に対して次が成り立つ。

<div class="math-display">
\[
O_s(\sigma_A^*,\sigma_D)\preceq
O_s(\sigma_A^*,\sigma_D^*)=V(s)\preceq O_s(\sigma_A,\sigma_D^*)
\]
</div>

正解手集合が空になるのは、主ゲームが終了した状態に限る。

Lean · [`root_value`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proofs/lean/ModelV3.lean#L93) · [`saddle`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proposals/pass-loop/Strategy.lean#L116) · [`root_saddle`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proofs/lean/ModelV3.lean#L97)

## 解の計算可能性 {#finite-evaluation}

第1節の条件を満たす任意の問題について、第11節の最善値と正解手集合を有限回の計算で厳密に求められる。

Lean · [`coeffs_one_period`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proofs/lean/TsumegoSpecCesaro.lean#L369) · [`gap_bound`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proposals/pass-loop/Delta.lean#L230) · [`bounded`](https://github.com/gasin/tsumego-spec/blob/v3.0.0/proposals/pass-loop/DeadlineV2.lean#L190)
