# 長生

<div class="case">
<figure class="board"><img src="../../../src/assets/CHOSEI-001.svg" alt="白番（攻め）"><figcaption>白番（攻め）</figcaption></figure>
<div>
<p><strong>生き</strong></p>
<p>最善初手　ea、パス</p>
<p><a href="https://golver.pages.dev/solver/?lang=ja#v1=eJx9zr0NwkAMhuFdrgIpCyCqUKfgT0qE5cJn34WBoGYMRkJswXsSSKkonsqfP1vSanu6yEb3g4za78RNJTDDskpBhblKhiNQXPtRMqmKTMIRmHFtW6QsmMERKKih52Prng5ibRe_q-Xb1y4vO_98sU5det-fr9sjdaL6AdKYTQc">Golver で開く</a></p>
</div>
</div>

## 最善手順

<div class="line-diagrams" data-line="CHOSEI-001" data-game="main">
<figure class="board"><img src="../../../src/assets/CHOSEI-001-optimal-1.svg" alt="① 白 ea"><figcaption>① 白 ea</figcaption></figure>
<figure class="board"><img src="../../../src/assets/CHOSEI-001-optimal-2.svg" alt="② 黒 da"><figcaption>② 黒 da</figcaption></figure>
<figure class="board"><img src="../../../src/assets/CHOSEI-001-optimal-3.svg" alt="③ 白 fa"><figcaption>③ 白 fa</figcaption></figure>
<figure class="board"><img src="../../../src/assets/CHOSEI-001-optimal-4.svg" alt="④ 黒 ca"><figcaption>④ 黒 ca</figcaption></figure>
</div>

白 `ea` に黒 `da`、さらに白 `fa` に黒 `ca`。石の配置、手番、コウ禁、残存対象がすべて初期局面と一致する。

## 裁定

一周の四手はすべて盤上着手で、コウ材を使う取り返しもない。パス差とコウ材差はいずれも 0。補助ゲームに入らず **生き** と裁定する。

ここでいう生きは、生存対象の黒についての局所的な判定である。

## 初手の比較

| 初手 | 評価値 |
| --- | --- |
| **ea、パス** | 生き |

[例題一覧](../examples.md) · [資源評価](../valuation.md)
