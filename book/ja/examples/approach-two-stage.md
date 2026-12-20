# KO-004 — 一手ヨセ二段コウ

<div class="problem-layout">
  <section aria-labelledby="問題">
    <div class="problem-heading">
      <h2 id="問題"><a class="header" href="#問題">問題</a></h2>
      <span>手番 白（守り）</span>
    </div>
    <figure class="board"><img src="../../src/assets/KO-004.svg" alt="初期盤面"></figure>
  </section>
  <section aria-labelledby="解">
    <h2 id="解"><a class="header" href="#解">解</a></h2>

**最善値** コウ (3/2, 3/2, −1/4, −1/4)\
**最善初手** 白 `ab`

  </section>
</div>

## 初手の比較

| 白の初手 | 双方が最善を尽くした場合の値 |
|---|---|
| `ab`（最善） | コウ (3/2, 3/2, −1/4, −1/4) |
| `bc` | コウ (1, 1/2, 0, 1/4) |
| パス | コウ (1/2, 3/2, 1/4, −1/4) |
| `ad`、`ae` | コウ (0, −1/2, 0, −1/4) |
| `ca` | 死に |

## 説明

守りの白の初手 `ab` は、次点の `bc` よりパス資源の長期平均が大きい（3/2 と 1）。

## 最適手順

11手目に白がパスし、12手目に黒が `ca` に打つ。13手目で7手目直後の局面に戻る。一周の資源差は (0, 0) で、コウ材付き着手が2回ある。パス列は `++` の後に `-+`、コウ材列は `+` の後に `+-` を繰り返す。

<ol class="move-sequence" role="list" data-line="KO-004">
  <li data-ply="0"><figure class="board"><img src="../../src/assets/KO-004.svg" alt="0. 初期局面"><figcaption>0. 初期局面</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../../src/assets/KO-004-optimal-1.svg" alt="1. 白 ab"><figcaption>1. 白 ab</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../../src/assets/KO-004-optimal-2.svg" alt="2. 黒 aa（コウ材付き）"><figcaption>2. 黒 aa（コウ材付き）</figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../../src/assets/KO-004-optimal-3.svg" alt="3. 白 パス"><figcaption>3. 白 パス</figcaption></figure></li>
  <li data-ply="4"><figure class="board"><img src="../../src/assets/KO-004-optimal-4.svg" alt="4. 黒 ca"><figcaption>4. 黒 ca</figcaption></figure></li>
  <li data-ply="5"><figure class="board"><img src="../../src/assets/KO-004-optimal-5.svg" alt="5. 白 パス"><figcaption>5. 白 パス</figcaption></figure></li>
  <li data-ply="6"><figure class="board"><img src="../../src/assets/KO-004-optimal-6.svg" alt="6. 黒 bc"><figcaption>6. 黒 bc</figcaption></figure></li>
  <li data-ply="7"><figure class="board"><img src="../../src/assets/KO-004-optimal-7.svg" alt="7. 白 ba"><figcaption>7. 白 ba</figcaption></figure></li>
  <li data-ply="8"><figure class="board"><img src="../../src/assets/KO-004-optimal-8.svg" alt="8. 黒 パス"><figcaption>8. 黒 パス</figcaption></figure></li>
  <li data-ply="9"><figure class="board"><img src="../../src/assets/KO-004-optimal-9.svg" alt="9. 白 ab"><figcaption>9. 白 ab</figcaption></figure></li>
  <li data-ply="10"><figure class="board"><img src="../../src/assets/KO-004-optimal-10.svg" alt="10. 黒 aa（コウ材付き）"><figcaption>10. 黒 aa（コウ材付き）</figcaption></figure></li>
  <li data-ply="11"><figure class="board"><img src="../../src/assets/KO-004-optimal-11.svg" alt="11. 白 パス"><figcaption>11. 白 パス</figcaption></figure></li>
  <li data-ply="12"><figure class="board"><img src="../../src/assets/KO-004-optimal-12.svg" alt="12. 黒 ca"><figcaption>12. 黒 ca</figcaption></figure></li>
  <li data-ply="13"><figure class="board"><img src="../../src/assets/KO-004-optimal-13.svg" alt="13. 白 ba（コウ材付き）"><figcaption>13. 白 ba（コウ材付き）<span>コウ</span></figcaption></figure></li>
</ol>

## その他の手順

### 先にパスしてヨセ手を許す（APP2-B）

**手順の帰結** コウ (1, 1/2, 0, 1/4)

白の初手パスに対し、黒が `ae` と応じる。この手順には最善でない着手が含まれるため、帰結は[初手の比較](#初手の比較)に示したパスの値と異なる。5手目で3手目直後の局面に戻る。一周にパスはなく、双方がコウ材を一つずつ使う。

<ol class="move-sequence" role="list" data-line="APP2-B">
  <li data-ply="0"><figure class="board"><img src="../../src/assets/KO-004.svg" alt="0. 初期局面"><figcaption>0. 初期局面</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../../src/assets/APP2-B-1.svg" alt="1. 白 パス"><figcaption>1. 白 パス</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../../src/assets/APP2-B-2.svg" alt="2. 黒 ae"><figcaption>2. 黒 ae</figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../../src/assets/APP2-B-3.svg" alt="3. 白 ab"><figcaption>3. 白 ab</figcaption></figure></li>
  <li data-ply="4"><figure class="board"><img src="../../src/assets/APP2-B-4.svg" alt="4. 黒 aa（コウ材付き）"><figcaption>4. 黒 aa（コウ材付き）</figcaption></figure></li>
  <li data-ply="5"><figure class="board"><img src="../../src/assets/APP2-B-5.svg" alt="5. 白 ab（コウ材付き）"><figcaption>5. 白 ab（コウ材付き）<span>コウ</span></figcaption></figure></li>
</ol>
