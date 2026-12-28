# 一手ヨセ二段コウ

<div class="case">
<figure class="board"><img src="../../../src/assets/KO-004.svg" alt="白番（守り）"><figcaption>白番（守り）</figcaption></figure>
<div>
<p><strong>コウ (3/2, 3/2, 0, −1/4, −1/4)</strong></p>
<p>最善初手　ab</p>
<p><a href="https://golver.pages.dev/solver/?lang=ja&amp;example=approach-two-stage">Golver で開く</a></p>
</div>
</div>

## 最善手順

<div class="line-diagrams" data-line="KO-004" data-game="main">
<figure class="board"><img src="../../../src/assets/v2-KO-004-1.svg" alt="① 白 ab"><figcaption>① 白 ab</figcaption></figure>
<figure class="board"><img src="../../../src/assets/v2-KO-004-2.svg" alt="② 黒 aa・コウ材"><figcaption>② 黒 aa・コウ材</figcaption></figure>
<figure class="board"><img src="../../../src/assets/v2-KO-004-3.svg" alt="③ 白 パス"><figcaption>③ 白 パス</figcaption></figure>
<figure class="board"><img src="../../../src/assets/v2-KO-004-4.svg" alt="④ 黒 ad"><figcaption>④ 黒 ad</figcaption></figure>
<figure class="board"><img src="../../../src/assets/v2-KO-004-5.svg" alt="⑤ 白 ab"><figcaption>⑤ 白 ab</figcaption></figure>
<figure class="board"><img src="../../../src/assets/v2-KO-004-6.svg" alt="⑥ 黒 aa・コウ材"><figcaption>⑥ 黒 aa・コウ材</figcaption></figure>
<figure class="board"><img src="../../../src/assets/v2-KO-004-7.svg" alt="⑦ 白 パス"><figcaption>⑦ 白 パス</figcaption></figure>
<figure class="board"><img src="../../../src/assets/v2-KO-004-8.svg" alt="⑧ 黒 ca"><figcaption>⑧ 黒 ca</figcaption></figure>
<figure class="board"><img src="../../../src/assets/v2-KO-004-9.svg" alt="⑨ 白 ba・コウ材"><figcaption>⑨ 白 ba・コウ材</figcaption></figure>
<figure class="board"><img src="../../../src/assets/v2-KO-004-10.svg" alt="⑩ 黒 パス"><figcaption>⑩ 黒 パス</figcaption></figure>
</div>

白が守り。①〜④ が接頭部で、⑤〜⑩ が一周。⑩ 黒のパスでコウ禁が消え、④ の直後に戻る。

## 評価値の計算

| 資源 | 接頭部 | 一周 |
| --- | --- | --- |
| パス | ③ 白 +1 | ⑦ 白 +1、⑩ 黒 −1 |
| コウ材 | ② 黒 +1 | ⑥ 黒 +1、⑨ 白 −1 |

どちらも累積差は **1, 2, 1, 2, …**。平均は 3/2。平均からのずれを足し上げると −1/2, 0, −1/2, 0, … となり、一次補正は −1/4。

一周にコウ材使用があるので ρ = 0。[二段コウ](two-stage.md)に比べ、接頭部で白が両資源を一つずつ得ている。

## 初手の比較

| 初手 | 評価値 |
| --- | --- |
| **ab** | コウ (3/2, 3/2, 0, −1/4, −1/4) |
| ad、ae | コウ (0, −1/2, 0, 0, −1/4) |
| bc | コウ (1, 1/2, 0, 0, 1/4) |
| ca | 死に |
| パス | コウ (1/2, 0, 3/2, 1/4, 0) |

[例題一覧](../examples.md) · [資源評価](../valuation.md)
