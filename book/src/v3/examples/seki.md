# Seki

<div class="case">
<figure class="board"><img src="../../assets/SEKI-001.svg" alt="Black to attack"><figcaption>Black to attack</figcaption></figure>
<div>
<p><strong>Alive</strong></p>
<p>Optimal first moves · aa, bc, Pass</p>
<p><a href="https://golver.pages.dev/solver/?lang=en&amp;example=seki">Open in Golver</a></p>
</div>
</div>

## Optimal line

**Black passes → White passes → initial configuration**

## Auxiliary game

With White to play, both `bc` and `dd` let Black capture without a threat. White can pass instead.

With Black to play, White can prevent capture against `aa`, `bc` or pass, even when only Black can use threats.

**δ(d) = ∞ → Alive**. No ko score is needed.

## First moves

| First move | Value |
| --- | --- |
| **aa, bc, Pass** | Alive |

[All examples](../examples.md) · [Resource valuation](../valuation.md)
