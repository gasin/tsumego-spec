# CHOSEI-001 — 長生

<div class="problem-layout">
  <section aria-labelledby="問題">
    <div class="problem-heading">
      <h2 id="問題"><a class="header" href="#問題">問題</a></h2>
      <span>手番 白（攻め）</span>
    </div>
    <figure class="board"><img src="../../src/assets/CHOSEI-001.svg" alt="初期盤面"></figure>
  </section>
  <section aria-labelledby="解">
    <h2 id="解"><a class="header" href="#解">解</a></h2>

**最善値** 生き\
**最善初手** 白 `ea`、パス

  </section>
</div>

## 初手の比較

| 白の初手 | 双方が最善を尽くした場合の値 |
|---|---|
| `ea`、パス（最善） | 生き |

## 説明

攻めの白が `ea` に打ってもパスしても、守りの黒は生きる。`ea` からは盤上着手だけで繰り返す手順がある。

## 最適手順

白の3手目は `fa`。黒が4手目に `ca` と打つと初期局面に戻る。周期にパスもコウ材付き着手もないため、生きと裁定する。

<ol class="move-sequence" role="list" data-line="CHOSEI-001">
  <li data-ply="0"><figure class="board"><img src="../../src/assets/CHOSEI-001.svg" alt="0. 初期局面"><figcaption>0. 初期局面</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../../src/assets/CHOSEI-001-optimal-1.svg" alt="1. 白 ea"><figcaption>1. 白 ea</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../../src/assets/CHOSEI-001-optimal-2.svg" alt="2. 黒 da"><figcaption>2. 黒 da</figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../../src/assets/CHOSEI-001-optimal-3.svg" alt="3. 白 fa"><figcaption>3. 白 fa</figcaption></figure></li>
  <li data-ply="4"><figure class="board"><img src="../../src/assets/CHOSEI-001-optimal-4.svg" alt="4. 黒 ca"><figcaption>4. 黒 ca<span>生き</span></figcaption></figure></li>
</ol>
