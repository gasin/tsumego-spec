# Guide to game values

**Attacker passes → defender passes.** An optimal line in all three diagrams.

<div class="case">
<figure class="board"><img src="../assets/SEKI-001.svg" alt="Seki · Black attacks"></figure>
<div>
<h3><a href="examples/seki.md">Seki · Alive</a></h3>
<p>Even with exclusive access to threats, Black cannot force capture.</p>
</div>
</div>

<div class="case">
<figure class="board"><img src="../assets/BENT-001.svg" alt="Bent four · Black attacks"></figure>
<div>
<h3><a href="examples/bent.md">Bent four · Dead</a></h3>
<p>Black can capture without threats. Even if only White has threats, White cannot force an exit from this condition.</p>
</div>
</div>

<div class="case">
<figure class="board"><img src="../assets/KO-005.svg" alt="Ten-thousand-year ko · White attacks"></figure>
<div>
<h3><a href="examples/mannen.md">Ten-thousand-year ko · Ko</a></h3>
<p>White can force capture. Black can force White to pay.</p>
</div>
</div>

## The ten-thousand-year ko score

**Ko (−1/2, 0, 3/2, −1/4, 0)**

| Order | Field | Value | Source |
| ---: | --- | ---: | --- |
| 1 | μp | −1/2 | Pass balance alternates between −1 and 0 |
| 2 | μk | 0 | No payments |
| 3 | ρ | 3/2 | Mean of the two delays (1 + 2) / 2 |
| 4 | βp | −1/4 | Pass timing |
| 5 | βk | 0 | No payment timing |

The two actual passes give μ and β. The [hypothetical continuation](auxiliary.md#mannen) gives ρ.
