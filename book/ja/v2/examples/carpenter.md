# 複雑な例

<div class="case" id="大工の曲尺">
<figure class="board"><img src="../../../src/assets/CARPENTER.svg" alt="黒番（守り）"><figcaption>黒番（守り）</figcaption></figure>
<div>
<p><strong>コウ (1/2, 0, 5/2, 1/4, 0)</strong></p>
<p>最善初手　H1</p>
<p><a href="https://golver.pages.dev/solver/?lang=ja#v1=eJxNzj0KwkAUBOC7bKWQRrARq6SIjYJ_oDi8av_eO0YqCytrWysP4WW00Fs4CyopPrIbdoaBG0xnC4ykbTGWzQETWc7RSN0gJUEmpZQFRkn5pWg8m9Q7qOcfSoGvSSlG3kkpMm0UmfZMhpKmTEqeTdlkuy7d-xWs9DBnpaO3wL4rMmlvza-nrAr2X1Y6oWQmQ1e51_X4vpwf3e15P7kKIh_xEF5q">Golver で開く</a></p>
</div>
</div>

## 最善手順

図の `hi` は H1、`ge` は G5、`ie` は J5、`di` は D1 に当たる。

<div class="line-diagrams" data-line="CARPENTER" data-game="main">
<figure class="board"><img src="../../../src/assets/CARPENTER-1.svg" alt="① 黒 H1"><figcaption>① 黒 H1</figcaption></figure>
<figure class="board"><img src="../../../src/assets/CARPENTER-2.svg" alt="② 白 G5"><figcaption>② 白 G5</figcaption></figure>
<figure class="board"><img src="../../../src/assets/CARPENTER-3.svg" alt="③ 黒 J5"><figcaption>③ 黒 J5</figcaption></figure>
<figure class="board"><img src="../../../src/assets/CARPENTER-4.svg" alt="④ 白 D1"><figcaption>④ 白 D1</figcaption></figure>
</div>

H1 → G5 → J5 → D1 の後、黒パス、白パスで④直後の局面に戻る。万年判定では攻め番δ（白）= 2、守り番δ（黒）= 3。**ρ = (2 + 3) / 2 = 5/2**。

## 三つの候補を比べる

| 着手 | μp | μk | ρ | βp | βk |
| --- | --- | --- | --- | --- | --- |
| H1 | 1/2 | 0 | 5/2 | 1/4 | 0 |
| J5 | 1/2 | 0 | 5/2 | −7/4 | 0 |
| パス | 1/2 | 0 | 2 | 1/4 | 0 |

<div class="math-display">
\[
\mathrm{H1}\ \overset{\beta_p}{\succ}\ \mathrm{J5}\ \overset{\rho}{\succ}\ \mathrm{Pass}
\]
</div>

H1 と J5 は抵抗力まで同じ。βp が大きい H1 が勝る。一方、J5 はパスより βp が小さくても、その前に比べる ρ が大きいのでパスに勝る。

主ゲームのパスは黒、白の順。累積差は **1, 0, 1, 0, …**。μp = 1/2、βp = 1/4。コウ材の使用はなく μk = βk = 0。

<details><summary>SGF</summary>

TR は対象、XQ は着手範囲。

```sgf
(;GM[1]FF[4]SZ[9]PL[B]AB[ff][gf][hf][fg][ig][fh][ih][ei][fi]AW[hc][ic][fd][gd][hd][ee][fe][he][ef][if][eg][ch][dh][eh][gh][hh][ci][gi]TR[fh]XQ[id][ge][ie][ff][gf][hf][if][fg][gg][hg][ig][fh][gh][hh][ih][di][ei][fi][gi][hi][ii])
```

</details>

[例題一覧](../examples.md) · [資源評価](../valuation.md)
