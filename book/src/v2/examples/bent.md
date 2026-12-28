# Bent four in the corner

<div class="case">
<figure class="board"><img src="../../assets/BENT-001.svg" alt="Black to attack"><figcaption>Black to attack</figcaption></figure>
<div>
<p><strong>Dead</strong></p>
<p>Optimal first move · Pass</p>
<p><a href="https://golver.pages.dev/solver/?lang=en&amp;example=bent">Open in Golver</a></p>
</div>
</div>

## Optimal line

**Black passes → White passes → initial configuration**

Black `ab` immediately leads to ko. Waiting gives Black a kill when White also passes.

## Auxiliary game

Black can capture without paying. Here is one line. After move 5, White needs a threat to recapture at `aa`.

<div class="line-diagrams" data-line="BENT-001" data-game="auxiliary">
<figure class="board"><img src="../../assets/aux-BENT-001-1.svg" alt="1. Black ab"><figcaption>1. Black ab</figcaption></figure>
<figure class="board"><img src="../../assets/aux-BENT-001-2.svg" alt="2. White da"><figcaption>2. White da</figcaption></figure>
<figure class="board"><img src="../../assets/aux-BENT-001-3.svg" alt="3. Black ba"><figcaption>3. Black ba</figcaption></figure>
<figure class="board"><img src="../../assets/aux-BENT-001-4.svg" alt="4. White aa"><figcaption>4. White aa</figcaption></figure>
<figure class="board"><img src="../../assets/aux-BENT-001-5.svg" alt="5. Black ab"><figcaption>5. Black ab</figcaption></figure>
<figure class="board"><img src="../../assets/aux-BENT-001-6.svg" alt="6. White passes"><figcaption>6. White passes</figcaption></figure>
<figure class="board"><img src="../../assets/aux-BENT-001-7.svg" alt="7. Black ca · capture"><figcaption>7. Black ca · capture</figcaption></figure>
</div>

Both starts have δ = 0. Now suppose **only White** has ko threats. Can Black wait for them to run out?

<div class="boards">
<figure class="board"><img src="../../assets/BENT-001.svg" alt="Initial position · Black can wait → Dead"><figcaption>Initial position · Black can wait → Dead</figcaption></figure>
<figure class="board"><img src="../../assets/BENT-DIRECT-1.svg" alt="After Black ab, White pass · Black cannot wait → Ko"><figcaption>After Black ab, White pass · Black cannot wait → Ko</figcaption></figure>
</div>

**If Black waits, White is dead.** As long as White passes, Black can pass too, then play `ab` once White’s threats run out. If White starts the fight, Black can capture even while White still has threats.

**If Black plays `ab` first, the result is ko.** Follow the line above to move 5. If White still has a threat, White can use it to recapture at `aa` instead of passing on move 6. If Black deviates earlier, Black loses the ability to capture without threats even sooner.

Both delays are still zero just after Black `ab`, but Black cannot guarantee capture if White’s threats last long enough. A pair of passes returning to that position gives **Ko with ρ = 0**.

## First moves

| First move | Value |
| --- | --- |
| **Pass** | Dead |
| ab | Ko (0, −1/2, 0, 0, −1/4) |
| da | Alive |

[All examples](../examples.md) · [Resource valuation](../valuation.md)
