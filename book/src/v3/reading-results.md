# Guide to game values

Suppose the attacker passes and the defender passes back. All three diagrams trigger the [auxiliary game](auxiliary.md). In the third, the attacker can improve by starting the fight instead.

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
<p>Black can wait for White’s ko threats to run out. If White starts the fight, Black can still capture.</p>
</div>
</div>

<div class="case">
<figure class="board"><img src="../assets/KO-005.svg" alt="Ten-thousand-year ko · White attacks"></figure>
<div>
<h3><a href="examples/mannen.md">Ten-thousand-year ko · Ko</a></h3>
<p>White can force capture. Black can force White to pay.</p>
</div>
</div>

## Should White start the fight?

**The optimal value is Ko (0, 1/2)**. White attacks and chooses the lower score.

| White’s move | μp | ρ | U | μk |
| --- | ---: | ---: | ---: | ---: |
| D9 or D8 | 0 | 0 | 0 | 1/2 |
| Pass | −1/2 | 3/2 | 1/4 | 0 |

White can take the first move elsewhere. If Black passes back, the [auxiliary delays](auxiliary.md#mannen) are 1 and 2. Half of Black’s resistance contributes 3/4, giving U = −1/2 + 3/4 = 1/4. Starting a direct ko gives White the lower U of 0. The first coordinate decides the comparison.
