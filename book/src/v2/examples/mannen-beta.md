# A decision by first-order correction

<div class="case">
<figure class="board"><img src="../../assets/KO-008.svg" alt="Black to defend"><figcaption>Black to defend</figcaption></figure>
<div>
<p><strong>Ko (0, −1/2, 0, 1, −1/4)</strong></p>
<p>Optimal first move · Pass</p>
<p><a href="https://golver.pages.dev/solver/?lang=en&amp;example=mannen-beta">Open in Golver</a></p>
</div>
</div>

## Optimal line

<div class="line-diagrams" data-line="KO-008" data-game="main">
<figure class="board"><img src="../../assets/KO-008-optimal-1.svg" alt="1. Black passes"><figcaption>1. Black passes</figcaption></figure>
<figure class="board"><img src="../../assets/KO-008-optimal-2.svg" alt="2. White ac"><figcaption>2. White ac</figcaption></figure>
<figure class="board"><img src="../../assets/KO-008-optimal-3.svg" alt="3. Black ad"><figcaption>3. Black ad</figcaption></figure>
<figure class="board"><img src="../../assets/KO-008-optimal-4.svg" alt="4. White passes"><figcaption>4. White passes</figcaption></figure>
<figure class="board"><img src="../../assets/KO-008-optimal-5.svg" alt="5. Black da"><figcaption>5. Black da</figcaption></figure>
<figure class="board"><img src="../../assets/KO-008-optimal-6.svg" alt="6. White aa"><figcaption>6. White aa</figcaption></figure>
<figure class="board"><img src="../../assets/KO-008-optimal-7.svg" alt="7. Black ba · threat"><figcaption>7. Black ba · threat</figcaption></figure>
<figure class="board"><img src="../../assets/KO-008-optimal-8.svg" alt="8. White aa · threat"><figcaption>8. White aa · threat</figcaption></figure>
</div>

Black defends and passes on move 1. White passes on move 4. Black and White spend threats on moves 7 and 8, restoring the configuration after move 6.

## Calculation

Black pass, `da` and `db` all give μp = 0, μk = −1/2 and ρ = 0.

| Black’s move | Running pass balance | βp |
| --- | --- | ---: |
| Pass | 1, 0, 0, … | **1** |
| `da` or `db` | 0, 0, 0, … | 0 |

White’s pass eventually cancels Black’s gain. The mean is zero, but the correction retains Black’s temporary advantage. Only pass is optimal.

## First moves

| First move | Value |
| --- | --- |
| **Pass** | Ko (0, −1/2, 0, 1, −1/4) |
| aa | Dead |
| ac | Ko (−1/2, 0, 7/2, −1/4, 0) |
| ad | Ko (−1, −3/2, 0, 0, 1/4) |
| da, db | Ko (0, −1/2, 0, 0, −1/4) |

[All examples](../examples.md) · [Resource valuation](../valuation.md)
