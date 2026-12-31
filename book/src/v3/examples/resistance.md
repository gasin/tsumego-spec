# Choosing A7

<div class="case">
<figure class="board"><img src="../../assets/v3-KO-008.svg" alt="Black to defend"><figcaption>Black to defend</figcaption></figure>
<div>
<p><strong>Ko (5/4, 0)</strong></p>
<p>Optimal opening · A7</p>
<p><a href="https://golver.pages.dev/solver/?lang=en&amp;example=mannen-beta">Open in Golver</a></p>
</div>
</div>

## Optimal line

<div class="line-diagrams" data-line="KO-008" data-game="main">
<figure class="board"><img src="../../assets/v3-KO-008-1.svg" alt="1. Black A7"><figcaption>1. Black A7</figcaption></figure>
</div>

Black plays A7 (`ac`). White passes and Black passes back, restoring the position after A7. White passed first, so μp = −1/2. The delays are 3 and 4, giving ρ = 7/2. Thus U = −1/2 + 7/4 = **5/4**.

D9 and D8 lead to direct ko with U = 0. Passing immediately gives U = 3/4. Black defends and chooses the largest U, so A7 is the only optimal move.

## First moves

| First move | Value |
| --- | --- |
| **ac** | Ko (5/4, 0) |
| aa | Dead |
| ad | Ko (−1/4, −1) |
| da, db | Ko (0, −1/2) |
| Pass | Ko (3/4, 0) |

[All examples](../examples.md) · [Resource valuation](../valuation.md)
