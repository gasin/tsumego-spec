# 万年コウ

<div class="case">
<figure class="board"><img src="../../../src/assets/KO-005.svg" alt="白番（攻め）"><figcaption>白番（攻め）</figcaption></figure>
<div>
<p><strong>コウ (−1/2, 0, 3/2, −1/4, 0)</strong></p>
<p>最善初手　パス</p>
<p><a href="https://golver.pages.dev/solver/?lang=ja&amp;example=mannen">Golver で開く</a></p>
</div>
</div>

## 最善手順

**白パス → 黒パス → 初期局面に戻る**

白がすぐ `da` や `db` に打つと本コウになる。白パスに黒もパスすれば、白は盤外に先に一手打てる。攻めの白は μp の小さいパスを選ぶ。

<a id="補助ゲーム"></a>

## 万年判定

白だけがコウ材を使える。白 `da` に黒がパスすれば、白 `db` でコウ材なしに取れる。黒 `ba` なら、白は `aa` の取り返しにコウ材が要る。

<div class="line-diagrams" data-line="KO-005" data-game="auxiliary">
<figure class="board"><img src="../../../src/assets/v2-mannen-1.svg" alt="① 白 da"><figcaption>① 白 da</figcaption></figure>
<figure class="board"><img src="../../../src/assets/v2-mannen-2.svg" alt="② 黒 ba"><figcaption>② 黒 ba</figcaption></figure>
<figure class="board"><img src="../../../src/assets/v2-mannen-3.svg" alt="③ 白 aa・コウ材"><figcaption>③ 白 aa・コウ材</figcaption></figure>
<figure class="board"><img src="../../../src/assets/v2-mannen-4.svg" alt="④ 黒 パス"><figcaption>④ 黒 パス</figcaption></figure>
<figure class="board"><img src="../../../src/assets/v2-mannen-5.svg" alt="⑤ 白 db・捕獲"><figcaption>⑤ 白 db・捕獲</figcaption></figure>
</div>

攻めの白は最小、守りの黒は最大を選ぶ。表の数値は各手を選んだ場合の遅延評価。

| 開始 | ba | da | db | パス | δ |
| --- | ---: | ---: | ---: | ---: | ---: |
| 白番（攻め） | ∞ | 1 | 1 | 2 | **1** |
| 黒番（守り） | 1 | 0 | 0 | 2 | **2** |

白番では③のコウ材使用までに黒のパスは 0 回。黒番なら、初手で一度パスできる。④のパスは使用後なので数えない。

攻め番δ = 1、守り番δ = 2。**ρ = (1 + 2) / 2 = 3/2**。

## 主ゲームの評価値

白、黒の順でパスする。累積差は **−1, 0, −1, 0, …**。μp = −1/2、βp = −1/4。補助ゲームのコウ材は主ゲームに加算しないので μk = βk = 0。

## 初手の比較

| 初手 | 評価値 |
| --- | --- |
| **パス** | コウ (−1/2, 0, 3/2, −1/4, 0) |
| ba | 生き |
| da、db | コウ (0, 1/2, 0, 0, 1/4) |

[例題一覧](../examples.md) · [資源評価](../valuation.md)
