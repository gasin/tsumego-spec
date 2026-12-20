# KO-008 — 一次補正による最善手の決定

<div class="problem-layout">
  <section aria-labelledby="問題">
    <div class="problem-heading">
      <h2 id="問題"><a class="header" href="#問題">問題</a></h2>
      <span>手番 黒（守り）</span>
    </div>
    <figure class="board"><img src="../../src/assets/KO-008.svg" alt="初期盤面"></figure>
  </section>
  <section aria-labelledby="解">
    <h2 id="解"><a class="header" href="#解">解</a></h2>

**最善値** コウ (0, −1/2, 1, −1/4)\
**最善初手** 黒 パス

  </section>
</div>

## 初手の比較

| 黒の初手 | 双方が最善を尽くした場合の値 |
|---|---|
| パス（最善） | コウ (0, −1/2, 1, −1/4) |
| `da`、`db` | コウ (0, −1/2, 0, −1/4) |
| `ac` | コウ (−1/2, 1/2, −1/4, 1/4) |
| `ad` | コウ (−1, −3/2, 0, 1/4) |
| `aa` | 死に |

## 説明

黒パス・`da`・`db` はパスとコウ材の長期平均 μ がそれぞれ同じで、コウ材列もいずれも `(-+)∞` となる。黒パスの手順では、黒が先に盤外で一手打ち、白が後からパスする。有限のパス列 `+-` の合計は 0 だが、先行した分の一次補正 β は 1 になる。`da` と `db` の手順はパスがなく、β は 0。**一次補正を比べると黒パスだけが最善となる。** [資源評価の設計根拠](../rationale/model.md#割引評価による意味付け)

## 最適手順

黒の初手パスの後、白は `ac` に打ち、黒が `ad` と応じる。白が4手目にパスして資源差が釣り合い、黒が `da` に打つ。8手目で6手目直後の局面に戻り、黒、白の順でコウ材を使う周期で終わる。

<ol class="move-sequence" role="list" data-line="KO-008">
  <li data-ply="0"><figure class="board"><img src="../../src/assets/KO-008.svg" alt="0. 初期局面"><figcaption>0. 初期局面</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../../src/assets/KO-008-optimal-1.svg" alt="1. 黒 パス"><figcaption>1. 黒 パス</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../../src/assets/KO-008-optimal-2.svg" alt="2. 白 ac"><figcaption>2. 白 ac</figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../../src/assets/KO-008-optimal-3.svg" alt="3. 黒 ad"><figcaption>3. 黒 ad</figcaption></figure></li>
  <li data-ply="4"><figure class="board"><img src="../../src/assets/KO-008-optimal-4.svg" alt="4. 白 パス"><figcaption>4. 白 パス</figcaption></figure></li>
  <li data-ply="5"><figure class="board"><img src="../../src/assets/KO-008-optimal-5.svg" alt="5. 黒 da"><figcaption>5. 黒 da</figcaption></figure></li>
  <li data-ply="6"><figure class="board"><img src="../../src/assets/KO-008-optimal-6.svg" alt="6. 白 aa"><figcaption>6. 白 aa</figcaption></figure></li>
  <li data-ply="7"><figure class="board"><img src="../../src/assets/KO-008-optimal-7.svg" alt="7. 黒 ba（コウ材付き）"><figcaption>7. 黒 ba（コウ材付き）</figcaption></figure></li>
  <li data-ply="8"><figure class="board"><img src="../../src/assets/KO-008-optimal-8.svg" alt="8. 白 aa（コウ材付き）"><figcaption>8. 白 aa（コウ材付き）<span>コウ</span></figcaption></figure></li>
</ol>

## その他の手順

### 黒 da の変化

**手順の帰結** コウ (0, −1/2, 0, −1/4)

黒が初手に `da` に打つと、4手目で2手目直後の局面に戻る。黒が先にコウ材を使い、双方ともパスしない。コウ材の評価は初手パスの手順と同じで、パスの一次補正は 0 になる。

<ol class="move-sequence" role="list" data-line="KO-008-DA">
  <li data-ply="0"><figure class="board"><img src="../../src/assets/KO-008.svg" alt="0. 初期局面"><figcaption>0. 初期局面</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../../src/assets/KO-008-DA-1.svg" alt="1. 黒 da"><figcaption>1. 黒 da</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../../src/assets/KO-008-DA-2.svg" alt="2. 白 aa"><figcaption>2. 白 aa</figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../../src/assets/KO-008-DA-3.svg" alt="3. 黒 ba（コウ材付き）"><figcaption>3. 黒 ba（コウ材付き）</figcaption></figure></li>
  <li data-ply="4"><figure class="board"><img src="../../src/assets/KO-008-DA-4.svg" alt="4. 白 aa（コウ材付き）"><figcaption>4. 白 aa（コウ材付き）<span>コウ</span></figcaption></figure></li>
</ol>
