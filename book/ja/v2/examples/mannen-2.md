# 万年コウ2

<div class="case">
<figure class="board"><img src="../../../src/assets/KO-006.svg" alt="白番（攻め）"><figcaption>白番（攻め）</figcaption></figure>
<div>
<p><strong>コウ (−1/2, 0, 5/2, −1/4, 0)</strong></p>
<p>最善初手　パス</p>
<p><a href="https://golver.pages.dev/solver/?lang=ja&amp;example=mannen-2">Golver で開く</a></p>
</div>
</div>

## 最善手順

**白パス → 黒パス → 初期局面に戻る**

[万年コウ](mannen.md)の白 `aa` を除き、黒 `ba` を置いた形。主ゲームの最善手順は同じ白パス、黒パスだが、万年判定で違いが出る。

<a id="補助ゲーム"></a>

## 万年判定

白 `aa` で黒 `ba` を取る。ここで黒はコウ材を使えない。黒がパスするとコウ禁が消え、通常の万年コウの白番になる。

<div class="line-diagrams" data-line="KO-006" data-game="auxiliary">
<figure class="board"><img src="../../../src/assets/aux-KO-006-1.svg" alt="① 白 aa"><figcaption>① 白 aa</figcaption></figure>
<figure class="board"><img src="../../../src/assets/aux-KO-006-2.svg" alt="② 黒 パス"><figcaption>② 黒 パス</figcaption></figure>
<figure class="board"><img src="../../../src/assets/aux-KO-006-3.svg" alt="③ 白 da"><figcaption>③ 白 da</figcaption></figure>
<figure class="board"><img src="../../../src/assets/aux-KO-006-4.svg" alt="④ 黒 ba"><figcaption>④ 黒 ba</figcaption></figure>
<figure class="board"><img src="../../../src/assets/aux-KO-006-5.svg" alt="⑤ 白 aa・コウ材"><figcaption>⑤ 白 aa・コウ材</figcaption></figure>
</div>

白が初めてコウ材を使うのは⑤。そこまでに黒は②で一度パスしている。黒番からなら、さらに最初に一度パスできる。

**攻め番δ = 1 + 1 = 2、守り番δ = 1 + 2 = 3**。したがって **ρ = 5/2**。

⑤以降は[万年コウの③以降](mannen.md)と同じ。黒パス、白 `db` で取れる。

## 主ゲームの評価値

白、黒の順でパスする。累積差は **−1, 0, −1, 0, …**。μp = −1/2、βp = −1/4。補助ゲームのコウ材は主ゲームに加算しないので μk = βk = 0。

## 初手の比較

| 初手 | 評価値 |
| --- | --- |
| **パス** | コウ (−1/2, 0, 5/2, −1/4, 0) |
| aa | コウ (1/2, 0, 3/2, 1/4, 0) |
| da、db | 生き |

[例題一覧](../examples.md) · [資源評価](../valuation.md)
