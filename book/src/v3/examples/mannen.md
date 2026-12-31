# Ten-thousand-year ko

<div class="case">
<figure class="board"><img src="../../assets/KO-005.svg" alt="White to attack"><figcaption>White to attack</figcaption></figure>
<div>
<p><strong>Ko (0, 1/2)</strong></p>
<p>Optimal opening · D9 or D8</p>
<p><a href="https://golver.pages.dev/solver/?lang=en&amp;example=mannen">Open in Golver</a></p>
</div>
</div>

## Optimal line

<div class="line-diagrams" data-line="KO-005" data-game="main">
<figure class="board"><img src="../../assets/v3-KO-005-1.svg" alt="1. White D9"><figcaption>1. White D9</figcaption></figure>
<figure class="board"><img src="../../assets/v3-KO-005-2.svg" alt="2. Black B9"><figcaption>2. Black B9</figcaption></figure>
<figure class="board"><img src="../../assets/v3-KO-005-3.svg" alt="3. White A9"><figcaption>3. White A9</figcaption></figure>
<figure class="board"><img src="../../assets/v3-KO-005-4.svg" alt="4. Black B9"><figcaption>4. Black B9</figcaption></figure>
</div>

White starts a direct ko at D9 (`da`) or D8 (`db`). In the line shown, moves 3 and 4 are paid recaptures, restoring the position after move 2. The mean threat balance is 1/2. Neither player passes, so U = 0.

The auxiliary calculation below applies if both players pass instead.

## Auxiliary game

Only White can pay. After White `da`, a Black pass lets White capture at `db` without paying. Black `ba` forces White to spend a threat to recapture at `aa`.

<div class="line-diagrams" data-line="KO-005" data-game="auxiliary">
<figure class="board"><img src="../../assets/v2-mannen-1.svg" alt="1. White da"><figcaption>1. White da</figcaption></figure>
<figure class="board"><img src="../../assets/v2-mannen-2.svg" alt="2. Black ba"><figcaption>2. Black ba</figcaption></figure>
<figure class="board"><img src="../../assets/v2-mannen-3.svg" alt="3. White aa · threat"><figcaption>3. White aa · threat</figcaption></figure>
<figure class="board"><img src="../../assets/v2-mannen-4.svg" alt="4. Black passes"><figcaption>4. Black passes</figcaption></figure>
<figure class="board"><img src="../../assets/v2-mannen-5.svg" alt="5. White db · capture"><figcaption>5. White db · capture</figcaption></figure>
</div>

Each entry gives the delay for that choice. White minimizes and Black maximizes.

| Start | ba | da | db | Pass | δ |
| --- | ---: | ---: | ---: | ---: | ---: |
| White, a | ∞ | 1 | 1 | 2 | **1** |
| Black, d | 1 | 0 | 0 | 2 | **2** |

With White to play, Black has no pass before White pays on move 3. With Black to play, Black can pass once at the start. The pass on move 4 comes too late to count.

**ρ = (1 + 2) / 2 = 3/2**.

## Comparing the pass

The pass balance alternates between −1 and 0. No one pays in the main game. Thus U = −1/2 + 3/4 = 1/4. White minimizes and prefers either direct ko with U = 0.

## First moves

| First move | Value |
| --- | --- |
| **da, db** | Ko (0, 1/2) |
| ba | Alive |
| Pass | Ko (1/4, 0) |

[All examples](../examples.md) · [Resource valuation](../valuation.md)
