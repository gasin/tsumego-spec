# 一手ヨセコウ

<div class="case">
<figure class="board"><img src="../../../src/assets/KO-003.svg" alt="白番（攻め）"><figcaption>白番（攻め）</figcaption></figure>
<div>
<p><strong>コウ (1, 1/2, 0, 0, 1/4)</strong></p>
<p>最善初手　ab</p>
<p><a href="https://golver.pages.dev/solver/?lang=ja&amp;example=approach">Golver で開く</a></p>
</div>
</div>

## 最善手順

<div class="line-diagrams" data-line="KO-003" data-game="main">
<figure class="board"><img src="../../../src/assets/KO-003-optimal-1.svg" alt="① 白 ab"><figcaption>① 白 ab</figcaption></figure>
<figure class="board"><img src="../../../src/assets/KO-003-optimal-2.svg" alt="② 黒 パス"><figcaption>② 黒 パス</figcaption></figure>
<figure class="board"><img src="../../../src/assets/KO-003-optimal-3.svg" alt="③ 白 ca"><figcaption>③ 白 ca</figcaption></figure>
<figure class="board"><img src="../../../src/assets/KO-003-optimal-4.svg" alt="④ 黒 aa"><figcaption>④ 黒 aa</figcaption></figure>
<figure class="board"><img src="../../../src/assets/KO-003-optimal-5.svg" alt="⑤ 白 ab・コウ材"><figcaption>⑤ 白 ab・コウ材</figcaption></figure>
<figure class="board"><img src="../../../src/assets/KO-003-optimal-6.svg" alt="⑥ 黒 aa・コウ材"><figcaption>⑥ 黒 aa・コウ材</figcaption></figure>
</div>

白が `ab` に打つと、黒はパスできる。白はもう一手 `ca` に打ってコウを始める。⑤⑥ で互いに取り返すと、④ の直後に戻る。

## 評価値の計算

- ② 黒のパスで得た +1 は循環部で変わらない。累積差は **1, 1, 1, …**。μp = 1、βp = 0。
- ⑤ 白、⑥ 黒のコウ材使用は[本コウ](ko.md)と同じ。μk = 1/2、βk = 1/4、ρ = 0。

守りの黒にとって、本コウとの差は②で盤外に打てる一手にある。

## 初手の比較

| 初手 | 評価値 |
| --- | --- |
| **ab** | コウ (1, 1/2, 0, 0, 1/4) |
| ca、da、パス | 生き |

[例題一覧](../examples.md) · [資源評価](../valuation.md)
