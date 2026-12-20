# KO-006 — 万年コウ2

<div class="problem-layout">
  <section aria-labelledby="問題">
    <div class="problem-heading">
      <h2 id="問題"><a class="header" href="#問題">問題</a></h2>
      <span>手番 白（攻め）</span>
    </div>
    <figure class="board"><img src="../../src/assets/KO-006.svg" alt="初期盤面"></figure>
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
| `aa` | コウ (1/2, 1/2, 1/4, 1/4) |
| `da`、`db` | 生き |

## 説明

通常の万年コウから白 `aa` を除き、`ba` に黒石を置いた例である。白が `aa` に打てる形でも、この例の最善値は通常の万年コウと同じコウ (−1/2, 1/2, −1/4, 1/4) となる。 [万年コウ](mannen.md)

攻めの白にとっては、パス資源の長期平均が 1/2 になる `aa` より、−1/2 になるパスが有利である。

## 最適手順

2手目でパス資源が無効になる。8手目で6手目直後の局面に戻り、その一周に双方のコウ材付き着手があるためコウと裁定する。

<ol class="move-sequence" role="list" data-line="KO-006">
  <li data-ply="0"><figure class="board"><img src="../../src/assets/KO-006.svg" alt="0. 初期局面"><figcaption>0. 初期局面</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../../src/assets/KO-006-optimal-1.svg" alt="1. 白 パス"><figcaption>1. 白 パス</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../../src/assets/KO-006-optimal-2.svg" alt="2. 黒 パス"><figcaption>2. 黒 パス<span>パス資源を無効化</span></figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../../src/assets/KO-006-optimal-3.svg" alt="3. 白 aa"><figcaption>3. 白 aa</figcaption></figure></li>
  <li data-ply="4"><figure class="board"><img src="../../src/assets/KO-006-optimal-4.svg" alt="4. 黒 パス"><figcaption>4. 黒 パス</figcaption></figure></li>
  <li data-ply="5"><figure class="board"><img src="../../src/assets/KO-006-optimal-5.svg" alt="5. 白 da"><figcaption>5. 白 da</figcaption></figure></li>
  <li data-ply="6"><figure class="board"><img src="../../src/assets/KO-006-optimal-6.svg" alt="6. 黒 ba"><figcaption>6. 黒 ba</figcaption></figure></li>
  <li data-ply="7"><figure class="board"><img src="../../src/assets/KO-006-optimal-7.svg" alt="7. 白 aa（コウ材付き）"><figcaption>7. 白 aa（コウ材付き）</figcaption></figure></li>
  <li data-ply="8"><figure class="board"><img src="../../src/assets/KO-006-optimal-8.svg" alt="8. 黒 ba（コウ材付き）"><figcaption>8. 黒 ba（コウ材付き）<span>コウ</span></figcaption></figure></li>
</ol>
