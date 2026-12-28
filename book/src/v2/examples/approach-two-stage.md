# Two-stage ko with one approach move

<div class="case">
<figure class="board"><img src="../../assets/KO-004.svg" alt="White to defend"><figcaption>White to defend</figcaption></figure>
<div>
<p><strong>Ko (3/2, 3/2, 0, −1/4, −1/4)</strong></p>
<p>Optimal first move · ab</p>
<p><a href="https://golver.pages.dev/solver/?lang=en&amp;example=approach-two-stage">Open in Golver</a></p>
</div>
</div>

## Optimal line

<div class="line-diagrams" data-line="KO-004" data-game="main">
<figure class="board"><img src="../../assets/v2-KO-004-1.svg" alt="1. White ab"><figcaption>1. White ab</figcaption></figure>
<figure class="board"><img src="../../assets/v2-KO-004-2.svg" alt="2. Black aa · threat"><figcaption>2. Black aa · threat</figcaption></figure>
<figure class="board"><img src="../../assets/v2-KO-004-3.svg" alt="3. White passes"><figcaption>3. White passes</figcaption></figure>
<figure class="board"><img src="../../assets/v2-KO-004-4.svg" alt="4. Black ad"><figcaption>4. Black ad</figcaption></figure>
<figure class="board"><img src="../../assets/v2-KO-004-5.svg" alt="5. White ab"><figcaption>5. White ab</figcaption></figure>
<figure class="board"><img src="../../assets/v2-KO-004-6.svg" alt="6. Black aa · threat"><figcaption>6. Black aa · threat</figcaption></figure>
<figure class="board"><img src="../../assets/v2-KO-004-7.svg" alt="7. White passes"><figcaption>7. White passes</figcaption></figure>
<figure class="board"><img src="../../assets/v2-KO-004-8.svg" alt="8. Black ca"><figcaption>8. Black ca</figcaption></figure>
<figure class="board"><img src="../../assets/v2-KO-004-9.svg" alt="9. White ba · threat"><figcaption>9. White ba · threat</figcaption></figure>
<figure class="board"><img src="../../assets/v2-KO-004-10.svg" alt="10. Black passes"><figcaption>10. Black passes</figcaption></figure>
</div>

White defends. Moves 1–4 form the prefix and moves 5–10 form the lap. Black’s pass on move 10 clears the ban and restores the configuration after move 4.

## Calculation

| Resource | Prefix | Lap |
| --- | --- | --- |
| Pass | 3. White +1 | 7. White +1, 10. Black −1 |
| Threat | 2. Black +1 | 6. Black +1, 9. White −1 |

Both running balances are **1, 2, 1, 2, …**, with mean 3/2. The cumulative deviations from the mean are −1/2, 0, −1/2, 0, …, giving a correction of −1/4.

Payments in the lap give ρ = 0. Compared with [two-stage ko](two-stage.md), White gains one unit of each resource in the prefix.

## First moves

| First move | Value |
| --- | --- |
| **ab** | Ko (3/2, 3/2, 0, −1/4, −1/4) |
| ad, ae | Ko (0, −1/2, 0, 0, −1/4) |
| bc | Ko (1, 1/2, 0, 0, 1/4) |
| ca | Dead |
| Pass | Ko (1/2, 0, 3/2, 1/4, 0) |

[All examples](../examples.md) · [Resource valuation](../valuation.md)
