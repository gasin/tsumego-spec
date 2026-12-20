# KO-007 — 駄目付き万年コウ

<div class="problem-layout">
  <section aria-labelledby="問題">
    <div class="problem-heading">
      <h2 id="問題"><a class="header" href="#問題">問題</a></h2>
      <span>手番 白（攻め）</span>
    </div>
    <figure class="board"><img src="../../src/assets/KO-007.svg" alt="初期盤面"></figure>
  </section>
  <section aria-labelledby="解">
    <h2 id="解"><a class="header" href="#解">解</a></h2>

**最善値** コウ (−1/2, 1/2, −1/4, 1/4)\
**最善初手** 白 パス

  </section>
</div>

## 初手の比較

| 白の初手 | 双方が最善を尽くした場合の値 |
|---|---|
| パス（最善） | コウ (−1/2, 1/2, −1/4, 1/4) |
| `ad` | コウ (1/2, 1/2, 1/4, 1/4) |
| `da`、`db` | コウ (1, 3/2, 0, −1/4) |
| `ba` | 生き |

## 説明

通常の万年コウの白石を `ad` から `ae` に移し、空いた `ad` を着手範囲に加えた。外側に打てる空点が一つ増えても、この例の最善値は通常の万年コウと同じコウ (−1/2, 1/2, −1/4, 1/4) となる。 [万年コウ](mannen.md)

攻めの白にとっては、パス資源の長期平均が 1/2 になる `ad` より、−1/2 になるパスが有利である。

## 最適手順

2手目でパス資源が無効になり、白が3手目に `ad` へ打つ。12手目で10手目直後の局面に戻る。一周にコウ材付き着手が2回あるためコウと裁定する。

<ol class="move-sequence" role="list" data-line="KO-007">
  <li data-ply="0"><figure class="board"><img src="../../src/assets/KO-007.svg" alt="0. 初期局面"><figcaption>0. 初期局面</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../../src/assets/KO-007-optimal-1.svg" alt="1. 白 パス"><figcaption>1. 白 パス</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../../src/assets/KO-007-optimal-2.svg" alt="2. 黒 パス"><figcaption>2. 黒 パス<span>パス資源を無効化</span></figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../../src/assets/KO-007-optimal-3.svg" alt="3. 白 ad"><figcaption>3. 白 ad</figcaption></figure></li>
  <li data-ply="4"><figure class="board"><img src="../../src/assets/KO-007-optimal-4.svg" alt="4. 黒 ba"><figcaption>4. 黒 ba</figcaption></figure></li>
  <li data-ply="5"><figure class="board"><img src="../../src/assets/KO-007-optimal-5.svg" alt="5. 白 パス"><figcaption>5. 白 パス</figcaption></figure></li>
  <li data-ply="6"><figure class="board"><img src="../../src/assets/KO-007-optimal-6.svg" alt="6. 黒 パス"><figcaption>6. 黒 パス</figcaption></figure></li>
  <li data-ply="7"><figure class="board"><img src="../../src/assets/KO-007-optimal-7.svg" alt="7. 白 aa"><figcaption>7. 白 aa</figcaption></figure></li>
  <li data-ply="8"><figure class="board"><img src="../../src/assets/KO-007-optimal-8.svg" alt="8. 黒 パス"><figcaption>8. 黒 パス</figcaption></figure></li>
  <li data-ply="9"><figure class="board"><img src="../../src/assets/KO-007-optimal-9.svg" alt="9. 白 da"><figcaption>9. 白 da</figcaption></figure></li>
  <li data-ply="10"><figure class="board"><img src="../../src/assets/KO-007-optimal-10.svg" alt="10. 黒 ba"><figcaption>10. 黒 ba</figcaption></figure></li>
  <li data-ply="11"><figure class="board"><img src="../../src/assets/KO-007-optimal-11.svg" alt="11. 白 aa（コウ材付き）"><figcaption>11. 白 aa（コウ材付き）</figcaption></figure></li>
  <li data-ply="12"><figure class="board"><img src="../../src/assets/KO-007-optimal-12.svg" alt="12. 黒 ba（コウ材付き）"><figcaption>12. 黒 ba（コウ材付き）<span>コウ</span></figcaption></figure></li>
</ol>
