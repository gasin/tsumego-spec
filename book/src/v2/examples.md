# Worked examples · v2

<a id="bent"></a>

## Bent four · Escape

<div class="boards">
<figure class="board"><img src="../assets/BENT-001.svg" alt="Initial position · No escape → Dead"><figcaption>Initial position · No escape → Dead</figcaption></figure>
<figure class="board"><img src="../assets/BENT-DIRECT-1.svg" alt="After Black ab, White pass · Escape → Ko"><figcaption>After Black ab, White pass · Escape → Ko</figcaption></figure>
</div>

Both have δ(a) = δ(d) = 0. The [escape test](auxiliary.md) with fresh histories separates them.

<a id="mannen"></a>

## Ten-thousand-year ko · Alternatives

<figure class="board"><img src="../assets/v2-mannen-0.svg" alt="White attacks and Black defends"><figcaption>White attacks and Black defends</figcaption></figure>

Use the [diagram coordinates](auxiliary.md#mannen). White minimizes and Black maximizes.

| Start | Move → cost | Best |
| --- | --- | ---: |
| White a | ba → ∞, da → 1, db → 1, pass → 2 | 1 |
| Black d | ba → 1, da → 0, db → 0, pass → 2 | 2 |

After White da, a black pass allows White db to capture for free. Black ba forces White to pay at aa. A white pass there gives up forced capture.

<div class="math-display">
\[
\rho=\frac{1+2}{2}=\frac32
\]
</div>

<a id="carpenter"></a>

## Carpenter’s square · Black defends

| Move | μp | μk | ρ | βp | βk |
| --- | --- | --- | --- | --- | --- |
| H1 | 1/2 | 0 | 5/2 | 1/4 | 0 |
| J5 | 1/2 | 0 | 5/2 | −7/4 | 0 |
| Pass | 1/2 | 0 | 2 | 1/4 | 0 |

<div class="math-display">
\[
\mathrm{H1}\ \overset{\beta_p}{\succ}\ \mathrm{J5}\ \overset{\rho}{\succ}\ \mathrm{Pass}
\]
</div>

<details><summary>SGF</summary>

TR marks the target and XQ the playable region.

```sgf
(;GM[1]FF[4]SZ[9]PL[B]AB[ff][gf][hf][fg][ig][fh][ih][ei][fi]AW[hc][ic][fd][gd][hd][ee][fe][he][ef][if][eg][ch][dh][eh][gh][hh][ci][gi]TR[fh]XQ[id][ge][ie][ff][gf][hf][if][fg][gg][hg][ig][fh][gh][hh][ih][di][ei][fi][gi][hi][ii])
```

</details>
