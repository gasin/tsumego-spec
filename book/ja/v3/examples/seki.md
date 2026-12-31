# セキ

<div class="case">
<figure class="board"><img src="../../../src/assets/SEKI-001.svg" alt="黒番（攻め）"><figcaption>黒番（攻め）</figcaption></figure>
<div>
<p><strong>生き</strong></p>
<p>最善初手　aa、bc、パス</p>
<p><a href="https://golver.pages.dev/solver/?lang=ja&amp;example=seki">Golver で開く</a></p>
</div>
</div>

## 最善手順

**黒パス → 白パス → 初期局面に戻る**

<a id="補助ゲーム"></a>

## 万年判定

白番のとき、白 `bc` と `dd` はどちらも黒にコウ材なしで取られる。白はパスして待てばよい。

黒番では、黒 `aa`・`bc`・パスのいずれでも、白は捕獲を防げる。黒だけがコウ材を使えても同じである。

**守り番δ = ∞ → 生き**。コウの評価値は不要。

## 初手の比較

| 初手 | 評価値 |
| --- | --- |
| **aa、bc、パス** | 生き |

[例題一覧](../examples.md) · [資源評価](../valuation.md)
