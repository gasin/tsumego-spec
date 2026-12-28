# 二段コウ

<div class="case">
<figure class="board"><img src="../../../src/assets/KO-002.svg" alt="黒番（守り）"><figcaption>黒番（守り）</figcaption></figure>
<div>
<p><strong>コウ (1/2, 1/2, 0, 1/4, 1/4)</strong></p>
<p>最善初手　aa</p>
<p><a href="https://golver.pages.dev/solver/?lang=ja&amp;example=two-stage">Golver で開く</a></p>
</div>
</div>

## 最善手順

<div class="line-diagrams" data-line="KO-002" data-game="main">
<figure class="board"><img src="../../../src/assets/TWO-B-1.svg" alt="① 黒 aa"><figcaption>① 黒 aa</figcaption></figure>
<figure class="board"><img src="../../../src/assets/TWO-B-2.svg" alt="② 白 ba・コウ材"><figcaption>② 白 ba・コウ材</figcaption></figure>
<figure class="board"><img src="../../../src/assets/TWO-B-3.svg" alt="③ 黒 パス"><figcaption>③ 黒 パス</figcaption></figure>
<figure class="board"><img src="../../../src/assets/TWO-B-4.svg" alt="④ 白 cb"><figcaption>④ 白 cb</figcaption></figure>
<figure class="board"><img src="../../../src/assets/TWO-B-5.svg" alt="⑤ 黒 bb・コウ材"><figcaption>⑤ 黒 bb・コウ材</figcaption></figure>
<figure class="board"><img src="../../../src/assets/TWO-B-6.svg" alt="⑥ 白 パス"><figcaption>⑥ 白 パス</figcaption></figure>
</div>

② 白が `ba` を取り返す。黒は③でパスし、④ 白 `cb` で別のコウに移る。⑤ 黒が `bb` を取り返し、⑥ 白がパスすると初期局面に戻る。

## 評価値の計算

| 資源 | 守りの黒から見た増減 | μ | β |
| --- | --- | ---: | ---: |
| パス | ③ 黒 +1、⑥ 白 −1 | 1/2 | 1/4 |
| コウ材 | ② 白 +1、⑤ 黒 −1 | 1/2 | 1/4 |

どちらも累積差は **1, 0, 1, 0, …**。一周にコウ材使用があるので、パスも含むが補助ゲームには入らず ρ = 0。

## 初手の比較

| 初手 | 評価値 |
| --- | --- |
| **aa** | コウ (1/2, 1/2, 0, 1/4, 1/4) |
| cb、da、パス | 死に |

[例題一覧](../examples.md) · [資源評価](../valuation.md)
