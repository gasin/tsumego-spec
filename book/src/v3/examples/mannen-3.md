# Ten-thousand-year ko with an extra liberty

<div class="case">
<figure class="board"><img src="../../assets/KO-007.svg" alt="White to attack"><figcaption>White to attack</figcaption></figure>
<div>
<p><strong>Ko (3/4, 0)</strong></p>
<p>Optimal first move · Pass</p>
<p><a href="https://golver.pages.dev/solver/?lang=en&amp;example=mannen-3">Open in Golver</a></p>
</div>
</div>

## Optimal line

**White passes → Black passes → initial configuration**

Move White `ad` to `ae` in the [first example](mannen.md) and add `ad` to the playable region. In the main game, White `ad` gives U = 1. Passing gives White the lower U of 3/4.

## Auxiliary game

After White fills `ad`, Black can pass and make White play again.

<div class="line-diagrams" data-line="KO-007" data-game="auxiliary">
<figure class="board"><img src="../../assets/aux-KO-007-1.svg" alt="1. White ad"><figcaption>1. White ad</figcaption></figure>
<figure class="board"><img src="../../assets/aux-KO-007-2.svg" alt="2. Black passes"><figcaption>2. Black passes</figcaption></figure>
<figure class="board"><img src="../../assets/aux-KO-007-3.svg" alt="3. White da"><figcaption>3. White da</figcaption></figure>
<figure class="board"><img src="../../assets/aux-KO-007-4.svg" alt="4. Black ba"><figcaption>4. Black ba</figcaption></figure>
<figure class="board"><img src="../../assets/aux-KO-007-5.svg" alt="5. White aa · threat"><figcaption>5. White aa · threat</figcaption></figure>
</div>

Unlike the position after move 1 in [the second example](mannen-2.md), Black can legally play `ba` here. That lets White spend a threat immediately at `aa`. By passing, Black delays the first payment until move 5.

Black can pass once before payment from the White start and twice from the Black start. **ρ = (2 + 3) / 2 = 5/2**. The extra option leaves the optimal value unchanged.

## Main-game score

White passes first. The running balance alternates between −1 and 0. Thus U = −1/2 + 5/4 = 3/4 and μk = 0. Starting the fight gives White at best U = 1.

## First moves

| First move | Value |
| --- | --- |
| **Pass** | Ko (3/4, 0) |
| ad | Ko (1, 1/2) |
| ba | Alive |
| da, db | Ko (1, 3/2) |

[All examples](../examples.md) · [Resource valuation](../valuation.md)
