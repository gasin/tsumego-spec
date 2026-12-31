# 複雑な例

<div class="case" id="大工の曲尺">
<figure class="board"><img src="../../../src/assets/CARPENTER.svg" alt="黒番（守り）"><figcaption>黒番（守り）</figcaption></figure>
<div>
<p><strong>コウ (7/4, 0)</strong></p>
<p>最善初手　H1、J5</p>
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

## 三つの候補

| 初手 | μp | ρ | U | μk |
| --- | ---: | ---: | ---: | ---: |
| H1 | 1/2 | 5/2 | **7/4** | 0 |
| J5 | −1/2 | 9/2 | **7/4** | 0 |
| パス | 1 | 0 | 1 | −3/2 |

黒 J5、白 J6、黒 J4 と進むと、白が先にパスし、黒もパスする。遅延は 4 と 5 で ρ = 9/2。H1 と比べて黒のパス収支は 1 少ないが、抵抗力の差 2 がちょうど 1 手分を補う。第二項も等しいため、H1 と J5 はどちらも最善になる。

初手パスの一例は `pass ie hi ii hi ge gg ii hi ii`。一周にコウ材の使用があり、黒がパスを一手得ても U = 1 で 7/4 に届かない。

<details><summary>SGF</summary>

TR は対象、XQ は着手範囲。

```sgf
(;GM[1]FF[4]SZ[9]PL[B]AB[ff][gf][hf][fg][ig][fh][ih][ei][fi]AW[hc][ic][fd][gd][hd][ee][fe][he][ef][if][eg][ch][dh][eh][gh][hh][ci][gi]TR[fh]XQ[id][ge][ie][ff][gf][hf][if][fg][gg][hg][ig][fh][gh][hh][ih][di][ei][fi][gi][hi][ii])
```

</details>

[例題一覧](../examples.md) · [資源評価](../valuation.md)
