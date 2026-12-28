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

Both starts have δ = 0. Now **only White** may pay during the first N plies. Can Black force capture for every finite N?

<div class="boards">
<figure class="board"><img src="../../assets/BENT-001.svg" alt="Initial position · Kill holds → Dead"><figcaption>Initial position · Kill holds → Dead</figcaption></figure>
<figure class="board"><img src="../../assets/BENT-DIRECT-1.svg" alt="After Black ab, White pass · Kill fails → Ko"><figcaption>After Black ab, White pass · Kill fails → Ko</figcaption></figure>
</div>

In the initial shape Black can wait while White passes and initiate after expiry. If White plays first, Black can force capture even with unlimited access for White. The result is **Dead**.

After Black `ab`, White plays `da`. Black `ba`, White `aa` and Black `ab` follow. In place of the pass on move 6 above, White spends a threat to recapture at `aa`, reaching δ = 1. Any other Black reply along the way leaves the zero-delay region sooner.

Starting with White to play, five plies suffice to force [escape](../calculation.md#escape) to nonzero delay. Thus Kill(d) fails even though both delays are zero. A pair of passes returning to that position gives **Ko with ρ = 0**.

| White to move at d | N = 0–4 | N ≥ 5 |
| --- | --- | --- |
| After Black passes initially | Black forces capture | Black forces capture |
| After Black `ab` | Black forces capture | Black cannot force capture |

## First moves

| First move | Value |
| --- | --- |
| **Pass** | Dead |
| ab | Ko (0, −1/2, 0, 0, −1/4) |
| da | Alive |

[All examples](../examples.md) · [Resource valuation](../valuation.md)
