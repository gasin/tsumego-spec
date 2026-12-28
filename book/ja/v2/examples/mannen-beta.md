# 一次補正で決まる最善手

<div class="case">
<figure class="board"><img src="../../../src/assets/KO-008.svg" alt="黒番（守り）"><figcaption>黒番（守り）</figcaption></figure>
<div>
<p><strong>コウ (0, −1/2, 0, 1, −1/4)</strong></p>
<p>最善初手　パス</p>
<p><a href="https://golver.pages.dev/solver/?lang=ja&amp;example=mannen-beta">Golver で開く</a></p>
</div>
</div>

## 最善手順

<div class="line-diagrams" data-line="KO-008" data-game="main">
<figure class="board"><img src="../../../src/assets/KO-008-optimal-1.svg" alt="① 黒 パス"><figcaption>① 黒 パス</figcaption></figure>
<figure class="board"><img src="../../../src/assets/KO-008-optimal-2.svg" alt="② 白 ac"><figcaption>② 白 ac</figcaption></figure>
<figure class="board"><img src="../../../src/assets/KO-008-optimal-3.svg" alt="③ 黒 ad"><figcaption>③ 黒 ad</figcaption></figure>
<figure class="board"><img src="../../../src/assets/KO-008-optimal-4.svg" alt="④ 白 パス"><figcaption>④ 白 パス</figcaption></figure>
<figure class="board"><img src="../../../src/assets/KO-008-optimal-5.svg" alt="⑤ 黒 da"><figcaption>⑤ 黒 da</figcaption></figure>
<figure class="board"><img src="../../../src/assets/KO-008-optimal-6.svg" alt="⑥ 白 aa"><figcaption>⑥ 白 aa</figcaption></figure>
<figure class="board"><img src="../../../src/assets/KO-008-optimal-7.svg" alt="⑦ 黒 ba・コウ材"><figcaption>⑦ 黒 ba・コウ材</figcaption></figure>
<figure class="board"><img src="../../../src/assets/KO-008-optimal-8.svg" alt="⑧ 白 aa・コウ材"><figcaption>⑧ 白 aa・コウ材</figcaption></figure>
</div>

守りの黒が①でパスし、白が④でパスする。⑦⑧ で黒、白の順にコウ材を使い、⑥ の直後に戻る。

## 評価値の計算

黒パスと黒 `da`・`db` は、μp = 0、μk = −1/2、ρ = 0 まで同じ。

| 黒の初手 | パス資源の累積差 | βp |
| --- | --- | ---: |
| パス | 1, 0, 0, … | **1** |
| `da`、`db` | 0, 0, 0, … | 0 |

一度得た +1 は後で相殺される。長期平均には残らないが、一次補正には残る。これが黒パスだけを最善とする差である。

## 初手の比較

| 初手 | 評価値 |
| --- | --- |
| **パス** | コウ (0, −1/2, 0, 1, −1/4) |
| aa | 死に |
| ac | コウ (−1/2, 0, 7/2, −1/4, 0) |
| ad | コウ (−1, −3/2, 0, 0, 1/4) |
| da、db | コウ (0, −1/2, 0, 0, −1/4) |

[例題一覧](../examples.md) · [資源評価](../valuation.md)
