# Two-stage ko

<div class="case">
<figure class="board"><img src="../../assets/KO-002.svg" alt="Black to defend"><figcaption>Black to defend</figcaption></figure>
<div>
<p><strong>Ko (1/2, 1/2, 0, 1/4, 1/4)</strong></p>
<p>Optimal first move · aa</p>
<p><a href="https://golver.pages.dev/solver/?lang=en&amp;example=two-stage">Open in Golver</a></p>
</div>
</div>

## Optimal line

<div class="line-diagrams" data-line="KO-002" data-game="main">
<figure class="board"><img src="../../assets/TWO-B-1.svg" alt="1. Black aa"><figcaption>1. Black aa</figcaption></figure>
<figure class="board"><img src="../../assets/TWO-B-2.svg" alt="2. White ba · threat"><figcaption>2. White ba · threat</figcaption></figure>
<figure class="board"><img src="../../assets/TWO-B-3.svg" alt="3. Black passes"><figcaption>3. Black passes</figcaption></figure>
<figure class="board"><img src="../../assets/TWO-B-4.svg" alt="4. White cb"><figcaption>4. White cb</figcaption></figure>
<figure class="board"><img src="../../assets/TWO-B-5.svg" alt="5. Black bb · threat"><figcaption>5. Black bb · threat</figcaption></figure>
<figure class="board"><img src="../../assets/TWO-B-6.svg" alt="6. White passes"><figcaption>6. White passes</figcaption></figure>
</div>

White recaptures at `ba` on move 2. Black passes on move 3. White starts the second ko at `cb` on move 4. Black recaptures at `bb` and White passes, restoring the starting configuration.

## Calculation

| Resource | Changes for Black, the defender | μ | β |
| --- | --- | ---: | ---: |
| Pass | 3. Black +1, 6. White −1 | 1/2 | 1/4 |
| Threat | 2. White +1, 5. Black −1 | 1/2 | 1/4 |

Both balances run **1, 0, 1, 0, …**. The payments settle the ko directly with ρ = 0, even though the lap also includes passes.

## First moves

| First move | Value |
| --- | --- |
| **aa** | Ko (1/2, 1/2, 0, 1/4, 1/4) |
| cb, da, Pass | Dead |

[All examples](../examples.md) · [Resource valuation](../valuation.md)
