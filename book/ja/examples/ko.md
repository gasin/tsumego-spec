# KO-001 — 本コウ

<div class="problem-layout">
  <section aria-labelledby="問題">
    <div class="problem-heading">
      <h2 id="問題"><a class="header" href="#問題">問題</a></h2>
      <span>手番 白（攻め）</span>
    </div>
    <figure class="board"><img src="../../src/assets/KO-001.svg" alt="初期盤面"></figure>
  </section>
  <section aria-labelledby="解">
    <h2 id="解"><a class="header" href="#解">解</a></h2>

**最善値** コウ (0, 1/2, 0, 1/4)\
**最善初手** 白 `ba`

  </section>
</div>

## 初手の比較

| 白の初手 | 双方が最善を尽くした場合の値 |
|---|---|
| `ba`（最善） | コウ (0, 1/2, 0, 1/4) |
| `ca`、パス | 生き |

## 説明

白が初手に `ba` と打ち、以後双方が最善を尽くすとコウになる。白がパスするか `ca` に打つと、黒は `ba` で生きを得る。

## 最適手順

白 `ba` に黒が `ca` と応じ、4手目で2手目直後の局面に戻る。3手目と1手目はコウ禁が異なる。周期にパスはなく、白、黒の順にコウ材を使う。パス列は空、コウ材列は `(+-)∞` となる。

<ol class="move-sequence" role="list" data-line="KO-001">
  <li data-ply="0"><figure class="board"><img src="../../src/assets/KO-001.svg" alt="0. 初期局面"><figcaption>0. 初期局面</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../../src/assets/KO-001-1.svg" alt="1. 白 ba"><figcaption>1. 白 ba</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../../src/assets/KO-001-2.svg" alt="2. 黒 ca"><figcaption>2. 黒 ca</figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../../src/assets/KO-001-3.svg" alt="3. 白 ba（コウ材付き）"><figcaption>3. 白 ba（コウ材付き）</figcaption></figure></li>
  <li data-ply="4"><figure class="board"><img src="../../src/assets/KO-001-4.svg" alt="4. 黒 ca（コウ材付き）"><figcaption>4. 黒 ca（コウ材付き）<span>コウ</span></figcaption></figure></li>
</ol>
