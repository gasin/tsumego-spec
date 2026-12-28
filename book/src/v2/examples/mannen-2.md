# Ten-thousand-year ko 2

<div class="case">
<figure class="board"><img src="../../assets/KO-006.svg" alt="White to attack"><figcaption>White to attack</figcaption></figure>
<div>
<p><strong>Ko (−1/2, 0, 5/2, −1/4, 0)</strong></p>
<p>Optimal first move · Pass</p>
<p><a href="https://golver.pages.dev/solver/?lang=en&amp;example=mannen-2">Open in Golver</a></p>
</div>
</div>

## Optimal line

**White passes → Black passes → initial configuration**

Remove White `aa` from the [first example](mannen.md) and add Black `ba`. White and Black still pass in the main game. The difference appears in the auxiliary game.

## Auxiliary game

White `aa` captures Black `ba`. Black cannot pay to recapture. A Black pass clears the ban and leaves the original ten-thousand-year ko with White to play.

<div class="line-diagrams" data-line="KO-006" data-game="auxiliary">
<figure class="board"><img src="../../assets/aux-KO-006-1.svg" alt="1. White aa"><figcaption>1. White aa</figcaption></figure>
<figure class="board"><img src="../../assets/aux-KO-006-2.svg" alt="2. Black passes"><figcaption>2. Black passes</figcaption></figure>
<figure class="board"><img src="../../assets/aux-KO-006-3.svg" alt="3. White da"><figcaption>3. White da</figcaption></figure>
<figure class="board"><img src="../../assets/aux-KO-006-4.svg" alt="4. Black ba"><figcaption>4. Black ba</figcaption></figure>
<figure class="board"><img src="../../assets/aux-KO-006-5.svg" alt="5. White aa · threat"><figcaption>5. White aa · threat</figcaption></figure>
</div>

White first pays on move 5. Black has already passed once on move 2. From the Black start, Black can also pass at the outset.

**δ(a) = 1 + 1 = 2 and δ(d) = 1 + 2 = 3**, giving **ρ = 5/2**.

Move 5 corresponds to [move 3 in the first example](mannen.md). Black passes and White captures at `db`.

## Main-game score

White passes first, so the pass balance runs **−1, 0, −1, 0, …**. Thus μp = −1/2 and βp = −1/4. Auxiliary payments do not enter the main game, so μk = βk = 0.

## First moves

| First move | Value |
| --- | --- |
| **Pass** | Ko (−1/2, 0, 5/2, −1/4, 0) |
| aa | Ko (1/2, 0, 3/2, 1/4, 0) |
| da, db | Alive |

[All examples](../examples.md) · [Resource valuation](../valuation.md)
