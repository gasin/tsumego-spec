# One-step approach ko

<div class="case">
<figure class="board"><img src="../../assets/KO-003.svg" alt="White to attack"><figcaption>White to attack</figcaption></figure>
<div>
<p><strong>Ko (1, 1/2, 0, 0, 1/4)</strong></p>
<p>Optimal first move · ab</p>
<p><a href="https://golver.pages.dev/solver/?lang=en&amp;example=approach">Open in Golver</a></p>
</div>
</div>

## Optimal line

<div class="line-diagrams" data-line="KO-003" data-game="main">
<figure class="board"><img src="../../assets/KO-003-optimal-1.svg" alt="1. White ab"><figcaption>1. White ab</figcaption></figure>
<figure class="board"><img src="../../assets/KO-003-optimal-2.svg" alt="2. Black passes"><figcaption>2. Black passes</figcaption></figure>
<figure class="board"><img src="../../assets/KO-003-optimal-3.svg" alt="3. White ca"><figcaption>3. White ca</figcaption></figure>
<figure class="board"><img src="../../assets/KO-003-optimal-4.svg" alt="4. Black aa"><figcaption>4. Black aa</figcaption></figure>
<figure class="board"><img src="../../assets/KO-003-optimal-5.svg" alt="5. White ab · threat"><figcaption>5. White ab · threat</figcaption></figure>
<figure class="board"><img src="../../assets/KO-003-optimal-6.svg" alt="6. Black aa · threat"><figcaption>6. Black aa · threat</figcaption></figure>
</div>

After White `ab`, Black can pass. White needs another move at `ca` to start the ko. The recaptures on moves 5 and 6 return to the configuration after move 4.

## Calculation

- Black keeps the gain from passing on move 2. The balance runs **1, 1, 1, …**. Thus μp = 1 and βp = 0.
- White pays on move 5 and Black on move 6. As in [direct ko](ko.md), μk = 1/2, βk = 1/4 and ρ = 0.

Black’s extra move elsewhere on move 2 accounts for the difference from direct ko.

## First moves

| First move | Value |
| --- | --- |
| **ab** | Ko (1, 1/2, 0, 0, 1/4) |
| ca, da, Pass | Alive |

[All examples](../examples.md) · [Resource valuation](../valuation.md)
