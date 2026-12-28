# 裁定例と計算例 · v2

<a id="bent"></a>

## 隅の曲がり四目　脱出の有無

<div class="boards">
<figure class="board"><img src="../../src/assets/BENT-001.svg" alt="初期局面　脱出不可 → 死に"><figcaption>初期局面　脱出不可 → 死に</figcaption></figure>
<figure class="board"><img src="../../src/assets/BENT-DIRECT-1.svg" alt="黒 ab、白パス後　脱出可 → コウ"><figcaption>黒 ab、白パス後　脱出可 → コウ</figcaption></figure>
</div>

両図とも δ(a) = δ(d) = 0。履歴を空にして[脱出判定](auxiliary.md)を行うと結果が分かれる。

<a id="mannen"></a>

## 万年コウ　他の応手との比較

<figure class="board"><img src="../../src/assets/v2-mannen-0.svg" alt="白が攻め、黒が守り"><figcaption>白が攻め、黒が守り</figcaption></figure>

[図の手順](auxiliary.md#mannen)の座標を使う。白は最小、黒は最大を選ぶ。

| 手番 | 着手 → その手の値 | 最善値 |
| --- | --- | ---: |
| 白番 a | ba → ∞、da → 1、db → 1、パス → 2 | 1 |
| 黒番 d | ba → 1、da → 0、db → 0、パス → 2 | 2 |

白 da に黒がパスすれば、白 db でコウ材なしに取れる。黒 ba には白 aa でコウ材が要る。白がそこでパスすると取れない。

<div class="math-display">
\[
\rho=\frac{1+2}{2}=\frac32
\]
</div>

<a id="carpenter"></a>

## 大工の曲尺　黒が守り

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

<details><summary>SGF</summary>

TR は対象、XQ は着手範囲。

```sgf
(;GM[1]FF[4]SZ[9]PL[B]AB[ff][gf][hf][fg][ig][fh][ih][ei][fi]AW[hc][ic][fd][gd][hd][ee][fe][he][ef][if][eg][ch][dh][eh][gh][hh][ci][gi]TR[fh]XQ[id][ge][ie][ff][gf][hf][if][fg][gg][hg][ig][fh][gh][hh][ih][di][ei][fi][gi][hi][ii])
```

</details>
