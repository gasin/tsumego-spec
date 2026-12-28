# 5. ゲームの値と解 · v2

裁定済みなら V はその結果、正解手はなし。未確定なら、合法手 m の後の値を v(m) とする。

<div class="math-display">
\[
V=\begin{cases}\min_m v(m)&amp;A\\\max_m v(m)&amp;D\end{cases}
\]
</div>

**正解手**は最善値 V を得る手すべて。

<div class="math-display">
\[
M^*=\{m\mid v(m)=V\}
\]
</div>

## 黒番、白が生存対象

<div class="case">
<figure class="board"><img src="../../src/assets/CAP-001.svg" alt="黒 ab だけが正解"></figure>
<div>
<h3>正解は一手</h3>
<p>黒 ab → 死に<br>黒パス → 生き</p>
</div>
</div>

<div class="case">
<figure class="board"><img src="../../src/assets/EXT-001.svg" alt="初期局面で生き"></figure>
<div>
<h3>正解手なし</h3>
<p>外部呼吸点があり、初手を打つ前に生きが確定。</p>
</div>
</div>

<div class="case">
<figure class="board"><img src="../../src/assets/SEKI-001.svg" alt="黒 aa、bc、パスが正解"></figure>
<div>
<h3>正解は三手</h3>
<p>黒 aa、bc、パス → すべて生き。<br>黒は白を取れないが、三手とも最善。</p>
</div>
</div>

手順の長さと探索量は評価に含めない。 [形式的な定義](formal-model.md#11-solution)
