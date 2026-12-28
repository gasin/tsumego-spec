# 隅の曲がり四目

<div class="case">
<figure class="board"><img src="../../../src/assets/BENT-001.svg" alt="黒番（攻め）"><figcaption>黒番（攻め）</figcaption></figure>
<div>
<p><strong>死に</strong></p>
<p>最善初手　パス</p>
<p><a href="https://golver.pages.dev/solver/?lang=ja&amp;example=bent">Golver で開く</a></p>
</div>
</div>

## 最善手順

**黒パス → 白パス → 初期局面に戻る**

黒がすぐ `ab` に打つとコウになる。パスで待てば、白もパスしたときの裁定は死に。

## 補助ゲーム

黒はコウ材なしで取れる。下図は捕獲までの一例。⑤の後、白は `aa` をコウ材なしでは取り返せない。

<div class="line-diagrams" data-line="BENT-001" data-game="auxiliary">
<figure class="board"><img src="../../../src/assets/aux-BENT-001-1.svg" alt="① 黒 ab"><figcaption>① 黒 ab</figcaption></figure>
<figure class="board"><img src="../../../src/assets/aux-BENT-001-2.svg" alt="② 白 da"><figcaption>② 白 da</figcaption></figure>
<figure class="board"><img src="../../../src/assets/aux-BENT-001-3.svg" alt="③ 黒 ba"><figcaption>③ 黒 ba</figcaption></figure>
<figure class="board"><img src="../../../src/assets/aux-BENT-001-4.svg" alt="④ 白 aa"><figcaption>④ 白 aa</figcaption></figure>
<figure class="board"><img src="../../../src/assets/aux-BENT-001-5.svg" alt="⑤ 黒 ab"><figcaption>⑤ 黒 ab</figcaption></figure>
<figure class="board"><img src="../../../src/assets/aux-BENT-001-6.svg" alt="⑥ 白 パス"><figcaption>⑥ 白 パス</figcaption></figure>
<figure class="board"><img src="../../../src/assets/aux-BENT-001-7.svg" alt="⑦ 黒 ca・捕獲"><figcaption>⑦ 黒 ca・捕獲</figcaption></figure>
</div>

両手番とも δ = 0。次に、**白だけ**がコウ材を使える条件で、白が δ ≠ 0 の局面への移行を強制できるかを調べる。

<div class="boards">
<figure class="board"><img src="../../../src/assets/BENT-001.svg" alt="初期局面　脱出不可 → 死に"><figcaption>初期局面　脱出不可 → 死に</figcaption></figure>
<figure class="board"><img src="../../../src/assets/BENT-DIRECT-1.svg" alt="黒 ab、白パス後　脱出可 → コウ"><figcaption>黒 ab、白パス後　脱出可 → コウ</figcaption></figure>
</div>

初期局面では白が待ち続けても、δ = 0 から脱出したことにはならない。黒は白の脱出を防げるので **死に**。

黒 `ab` の直後なら、白 `da` → 黒 `ba` → 白 `aa` → 黒 `ab` と進む。上図の⑥でパスする代わりに白がコウ材を使って `aa` を取り返すと、δ = 1 となる。黒が途中で他の手を選ぶと、それより早く δ = 0 の領域を出る。

黒 `ab` 直後の局面では δ(a) = δ(d) = 0 でも、白が脱出を強制できる。ここで双方がパスして再訪した場合は **コウ（ρ = 0）** となる。

## 初手の比較

| 初手 | 評価値 |
| --- | --- |
| **パス** | 死に |
| ab | コウ (0, −1/2, 0, 0, −1/4) |
| da | 生き |

[例題一覧](../examples.md) · [資源評価](../valuation.md)
