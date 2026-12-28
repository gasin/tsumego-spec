# Ten-thousand-year ko

<div class="case">
<figure class="board"><img src="../../assets/KO-005.svg" alt="White to attack"><figcaption>White to attack</figcaption></figure>
<div>
<p><strong>Ko (−1/2, 0, 3/2, −1/4, 0)</strong></p>
<p>Optimal first move · Pass</p>
<p><a href="https://golver.pages.dev/solver/?lang=en&amp;example=mannen">Open in Golver</a></p>
</div>
</div>

## Optimal line

**White passes → Black passes → initial configuration**

White `da` or `db` leads to direct ko. If both players pass, White gets the first move elsewhere. White attacks and prefers the lower μp obtained by passing.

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

## Main-game score

White passes first, so the pass balance runs **−1, 0, −1, 0, …**. Thus μp = −1/2 and βp = −1/4. Auxiliary payments do not enter the main game, so μk = βk = 0.

## First moves

| First move | Value |
| --- | --- |
| **Pass** | Ko (−1/2, 0, 3/2, −1/4, 0) |
| ba | Alive |
| da, db | Ko (0, 1/2, 0, 0, 1/4) |

[All examples](../examples.md) · [Resource valuation](../valuation.md)
