# 駄目付き万年コウ

<div class="case">
<figure class="board"><img src="../../../src/assets/KO-007.svg" alt="白番（攻め）"><figcaption>白番（攻め）</figcaption></figure>
<div>
<p><strong>コウ (3/4, 0)</strong></p>
<p>最善初手　パス</p>
<p><a href="https://golver.pages.dev/solver/?lang=ja&amp;example=mannen-3">Golver で開く</a></p>
</div>
</div>

## 最善手順

**白パス → 黒パス → 初期局面に戻る**

[万年コウ](mannen.md)の白 `ad` を `ae` に移し、空いた `ad` も着手範囲に加えた。主ゲームで白が先に `ad` を詰めると U = 1。白は U = 3/4 のパスを選ぶ。

<a id="補助ゲーム"></a>

## 万年判定

白が `ad` を詰めた後、黒はパスして白に次の一手を打たせられる。

<div class="line-diagrams" data-line="KO-007" data-game="auxiliary">
<figure class="board"><img src="../../../src/assets/aux-KO-007-1.svg" alt="① 白 ad"><figcaption>① 白 ad</figcaption></figure>
<figure class="board"><img src="../../../src/assets/aux-KO-007-2.svg" alt="② 黒 パス"><figcaption>② 黒 パス</figcaption></figure>
<figure class="board"><img src="../../../src/assets/aux-KO-007-3.svg" alt="③ 白 da"><figcaption>③ 白 da</figcaption></figure>
<figure class="board"><img src="../../../src/assets/aux-KO-007-4.svg" alt="④ 黒 ba"><figcaption>④ 黒 ba</figcaption></figure>
<figure class="board"><img src="../../../src/assets/aux-KO-007-5.svg" alt="⑤ 白 aa・コウ材"><figcaption>⑤ 白 aa・コウ材</figcaption></figure>
</div>

[万年コウ2](mannen-2.md)の①直後は `ba` がコウ禁だが、この図では黒 `ba` も合法。ただし、黒 `ba` には白がすぐ `aa` にコウ材を使う。黒がパスすれば、最初のコウ材使用を⑤まで遅らせられる。

白番からは使用前に黒が 1 回、黒番からは 2 回パスできる。攻め番δ = 2、守り番δ = 3。**ρ = (2 + 3) / 2 = 5/2**。打てる手の違いは最善値に表れない。

## 主ゲームの評価値

白からパスするので累積差は −1 と 0 を交互に取る。U = −1/2 + 5/4 = 3/4、μk = 0。白から仕掛けると最も小さい U でも 1 になる。

## 初手の比較

| 初手 | 評価値 |
| --- | --- |
| **パス** | コウ (3/4, 0) |
| ad | コウ (1, 1/2) |
| ba | 生き |
| da、db | コウ (1, 3/2) |

[例題一覧](../examples.md) · [資源評価](../valuation.md)
