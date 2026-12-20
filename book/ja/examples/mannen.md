# KO-005 — 万年コウ

<div class="problem-layout">
  <section aria-labelledby="問題">
    <div class="problem-heading">
      <h2 id="問題"><a class="header" href="#問題">問題</a></h2>
      <span>手番 白（攻め）</span>
    </div>
    <figure class="board"><img src="../../src/assets/KO-005.svg" alt="初期盤面"></figure>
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
| `da`、`db` | コウ (0, 1/2, 0, 1/4) |
| `ba` | 生き |

## 説明

白は攻めなので、パス資源の長期平均が小さい手が有利になる。初手 `da` や `db` の場合は 0、パスの場合は −1/2 となる。

## 最適手順

2手目でパス資源が無効になり、パス列 `(-+)∞` が確定する。6手目で4手目直後の局面に戻り、コウ材列 `(+-)∞` が確定する。

<ol class="move-sequence" role="list" data-line="KO-005">
  <li data-ply="0"><figure class="board"><img src="../../src/assets/KO-005.svg" alt="0. 初期局面"><figcaption>0. 初期局面</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../../src/assets/MAN-B-1.svg" alt="1. 白 パス"><figcaption>1. 白 パス</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../../src/assets/MAN-B-2.svg" alt="2. 黒 パス"><figcaption>2. 黒 パス<span>パス資源を無効化</span></figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../../src/assets/MAN-B-3.svg" alt="3. 白 da"><figcaption>3. 白 da</figcaption></figure></li>
  <li data-ply="4"><figure class="board"><img src="../../src/assets/MAN-B-4.svg" alt="4. 黒 ba"><figcaption>4. 黒 ba</figcaption></figure></li>
  <li data-ply="5"><figure class="board"><img src="../../src/assets/MAN-B-5.svg" alt="5. 白 aa（コウ材付き）"><figcaption>5. 白 aa（コウ材付き）</figcaption></figure></li>
  <li data-ply="6"><figure class="board"><img src="../../src/assets/MAN-B-6.svg" alt="6. 黒 ba（コウ材付き）"><figcaption>6. 黒 ba（コウ材付き）<span>コウ</span></figcaption></figure></li>
</ol>

## その他の手順

### 直ちに仕掛ける（MAN-A）

**手順の帰結** コウ (0, 1/2, 0, 1/4)

白が先に `da` に打つと、4手目で2手目直後の局面に戻る。パスがないためパス資源の長期平均は 0 となる。

<ol class="move-sequence" role="list" data-line="MAN-A">
  <li data-ply="0"><figure class="board"><img src="../../src/assets/KO-005.svg" alt="0. 初期局面"><figcaption>0. 初期局面</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../../src/assets/MAN-A-1.svg" alt="1. 白 da"><figcaption>1. 白 da</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../../src/assets/MAN-A-2.svg" alt="2. 黒 ba"><figcaption>2. 黒 ba</figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../../src/assets/MAN-A-3.svg" alt="3. 白 aa（コウ材付き）"><figcaption>3. 白 aa（コウ材付き）</figcaption></figure></li>
  <li data-ply="4"><figure class="board"><img src="../../src/assets/MAN-A-4.svg" alt="4. 黒 ba（コウ材付き）"><figcaption>4. 黒 ba（コウ材付き）<span>コウ</span></figcaption></figure></li>
</ol>
