# A7 が最善になる理由

<div class="case">
<figure class="board"><img src="../../../src/assets/v3-KO-008.svg" alt="黒番（守り）"><figcaption>黒番（守り）</figcaption></figure>
<div>
<p><strong>コウ (5/4, 0)</strong></p>
<p>最善初手　A7</p>
<p><a href="https://golver.pages.dev/solver/?lang=ja&amp;example=mannen-beta">Golver で開く</a></p>
</div>
</div>

## 最善手順

<div class="line-diagrams" data-line="KO-008" data-game="main">
<figure class="board"><img src="../../../src/assets/v3-KO-008-1.svg" alt="1. 黒 A7"><figcaption>1. 黒 A7</figcaption></figure>
</div>

黒 A7（`ac`）に白パス、黒パスで A7 の直後に戻る。先にパスしたのは白なので μp = −1/2。遅延は 3 と 4 で ρ = 7/2。したがって U = −1/2 + 7/4 = **5/4**。

D9 と D8 はいずれも本コウで U = 0。初手パスは U = 3/4。守りの黒にとって、U が一番大きい A7 だけが最善になる。

## 初手の比較

| 初手 | 評価値 |
| --- | --- |
| **ac** | コウ (5/4, 0) |
| aa | 死に |
| ad | コウ (−1/4, −1) |
| da、db | コウ (0, −1/2) |
| パス | コウ (3/4, 0) |

[例題一覧](../examples.md) · [資源評価](../valuation.md)
