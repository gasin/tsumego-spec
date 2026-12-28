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

<a id="補助ゲーム"></a>

## 万年判定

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

**攻め番δ = 守り番δ = 0**。では、**白だけ**がコウ材を使えるとき、黒は白のコウ材が尽きるまで待てるだろうか。

<div class="boards">
<figure class="board"><img src="../../../src/assets/BENT-001.svg" alt="初期局面　黒は待てる → 死に"><figcaption>初期局面　黒は待てる → 死に</figcaption></figure>
<figure class="board"><img src="../../../src/assets/BENT-DIRECT-1.svg" alt="黒 ab、白パス後　黒は待てない → コウ"><figcaption>黒 ab、白パス後　黒は待てない → コウ</figcaption></figure>
</div>

**黒が待てば死に。** 白がパスを続けるなら、黒もパスし、白のコウ材が尽きてから `ab` に打てばよい。白が先に仕掛ければ、コウ材が残っていても黒は取れる。

**黒が先に `ab` に打つとコウ。** 上図の⑤まで進んだとき、白にまだコウ材があれば、⑥でパスせずに `aa` を取り返せる。黒が途中で別の手を選ぶと、さらに早くコウ材なしでは取れなくなる。

黒 `ab` 直後も両手番で δ = 0 だが、白のコウ材がいつ尽きるかによっては黒は取り切れない。この局面で双方がパスすると、裁定は **コウ（ρ = 0）** になる。

## 初手の比較

| 初手 | 評価値 |
| --- | --- |
| **パス** | 死に |
| ab | コウ (0, −1/2, 0, 0, −1/4) |
| da | 生き |

[例題一覧](../examples.md) · [資源評価](../valuation.md)
