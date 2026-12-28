# A complex example

<div class="case" id="carpenters-square">
<figure class="board"><img src="../../assets/CARPENTER.svg" alt="Black to defend"><figcaption>Black to defend</figcaption></figure>
<div>
<p><strong>Ko (1/2, 0, 5/2, 1/4, 0)</strong></p>
<p>Optimal first move · H1</p>
<p><a href="https://golver.pages.dev/solver/?lang=en#v1=eJxNzj8LwjAQBfCvUjIpdBFcilM61EXBf6B43CDJJXeg1LEf33eg0uFH0pL3eBQWm-2eVjwMtObznTo-7Kjn2FMpTBUUSmUyKIoTxHA3jlfShD9QMl6Dggi-QUGQNhCkE5LZ01BBIaGpGl9O3n07knkPcuYdswX2XVFBZ2t-Pb4q23-Zd5KCGS9DG2KTxtf7KVMj08MvoSXmD42IXGw">Open in Golver</a></p>
</div>
</div>

## Optimal line

The diagram coordinates `hi`, `ge`, `ie` and `di` correspond to H1, G5, J5 and D1.

<div class="line-diagrams" data-line="CARPENTER" data-game="main">
<figure class="board"><img src="../../assets/CARPENTER-1.svg" alt="1. Black H1"><figcaption>1. Black H1</figcaption></figure>
<figure class="board"><img src="../../assets/CARPENTER-2.svg" alt="2. White G5"><figcaption>2. White G5</figcaption></figure>
<figure class="board"><img src="../../assets/CARPENTER-3.svg" alt="3. Black J5"><figcaption>3. Black J5</figcaption></figure>
<figure class="board"><img src="../../assets/CARPENTER-4.svg" alt="4. White D1"><figcaption>4. White D1</figcaption></figure>
</div>

After H1 → G5 → J5 → D1, Black passes and White passes, returning to the position after move 4. The auxiliary delays are 2 with White to play and 3 with Black to play. **ρ = (2 + 3) / 2 = 5/2**.

## Three candidates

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

H1 and J5 tie through resistance, so H1 wins on βp. J5 has a lower βp than pass, but its higher ρ decides the comparison first.

Black passes first and White follows. The running balance **1, 0, 1, 0, …** gives μp = 1/2 and βp = 1/4. No threats are spent in the main game, so μk = βk = 0.

<details><summary>SGF</summary>

TR marks the target and XQ the playable region.

```sgf
(;GM[1]FF[4]SZ[9]PL[B]AB[ff][gf][hf][fg][ig][fh][ih][ei][fi]AW[hc][ic][fd][gd][hd][ee][fe][he][ef][if][eg][ch][dh][eh][gh][hh][ci][gi]TR[fh]XQ[id][ge][ie][ff][gf][hf][if][fg][gg][hg][ig][fh][gh][hh][ih][di][ei][fi][gi][hi][ii])
```

</details>

[All examples](../examples.md) · [Resource valuation](../valuation.md)
