# A complex example

<div class="case" id="carpenters-square">
<figure class="board"><img src="../../assets/CARPENTER.svg" alt="Black to defend"><figcaption>Black to defend</figcaption></figure>
<div>
<p><strong>Ko (7/4, 0)</strong></p>
<p>Optimal first move · H1, J5</p>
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

| Move | μp | ρ | U | μk |
| --- | ---: | ---: | ---: | ---: |
| H1 | 1/2 | 5/2 | **7/4** | 0 |
| J5 | −1/2 | 9/2 | **7/4** | 0 |
| Pass | 1 | 0 | 1 | −3/2 |

After J5, White J6 and Black J4, White passes first and Black follows. Delays 4 and 5 give ρ = 9/2. Black loses one unit of mean pass balance compared with H1, but gains exactly one unit from the extra resistance. Both coordinates tie, so both H1 and J5 are optimal.

After an immediate pass one line is `pass ie hi ii hi ge gg ii hi ii`. The lap contains payments. Black retains a pass, but U = 1 falls short of 7/4.

<details><summary>SGF</summary>

TR marks the target and XQ the playable region.

```sgf
(;GM[1]FF[4]SZ[9]PL[B]AB[ff][gf][hf][fg][ig][fh][ih][ei][fi]AW[hc][ic][fd][gd][hd][ee][fe][he][ef][if][eg][ch][dh][eh][gh][hh][ci][gi]TR[fh]XQ[id][ge][ie][ff][gf][hf][if][fg][gg][hg][ig][fh][gh][hh][ih][di][ei][fi][gi][hi][ii])
```

</details>

[All examples](../examples.md) · [Resource valuation](../valuation.md)
