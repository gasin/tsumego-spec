# Tsumego as a local game

<p class="lead">A tsumego problem specifies a local position in Go. Its value under optimal play is Dead, Alive, or Ko with an exact numerical value.</p>

The [formal definitions](spec/formal-model.md) in this English edition are normative. The [guide to game values](reading-results.md) illustrates the rules with seven positions.

## Scope

Two lines of play may both lead to ko while imposing different demands on the players elsewhere on the board. The distinction matters when comparing a two-stage ko with a ten-thousand-year ko. Other positions, including bent four in the corner, require a rule for deciding whether either player can force capture after repeated passes.

<div class="boards">
<figure class="board"><img src="assets/KO-002.svg" alt="Two-stage ko"><figcaption><a href="examples/two-stage.md">Two-stage ko</a></figcaption></figure>
<figure class="board"><img src="assets/KO-005.svg" alt="Ten-thousand-year ko"><figcaption><a href="examples/mannen.md">Ten-thousand-year ko</a></figcaption></figure>
<figure class="board"><img src="assets/BENT-001.svg" alt="Bent four in the corner"><figcaption><a href="examples/bent.md">Bent four in the corner</a></figcaption></figure>
<figure class="board"><img src="assets/CHOSEI-001.svg" alt="Eternal life"><figcaption><a href="examples/chosei.md">Eternal life</a></figcaption></figure>
</div>

Article 7 of the Japanese Rules of Go addresses life and death at the end of a game. A local problem also requires a value for intermediate outcomes such as ko.

[Wolf (2009)](https://library.slmath.org/books/Book56/files/26wolf.pdf) evaluated positions including bent four by the number of external ko threats needed to win. The paper also identified the value of playing elsewhere during a local pass as an open issue.

## External resources

The model records two balances from the defender’s perspective. The input specifies no initial inventory of moves or threats elsewhere on the board.

| Resource | Interpretation |
|---|---|
| Pass | Benefit of a free move elsewhere |
| Ko | Cost of spending a threat to recapture locally |

## First revisit

When a configuration first repeats, the adjudication rule examines both balances over the cycle and whether the cycle contains passes or moves using threats. It either assigns an outcome or disables a resource and continues play.

Disabling the pass resource removes the benefit of subsequent passes. Disabling the ko resource prevents recapture at a banned point.

<figure class="wide"><img src="assets/resource-phases-en.svg" alt="Both resources enabled, then only ko enabled, then neither enabled"><figcaption>Successive balanced cycles with passes and no threat use disable the pass resource first and the ko resource second.</figcaption></figure>

## Comparison of outcomes

The order is **Dead < Ko < Alive**. The defender maximizes the value and the attacker minimizes it.

For each resource, the long-run mean of the cumulative balance reflects which side gains an advantage first and how long it lasts. For example, alternating passes have zero net balance per cycle, but the mean depends on who passes first. If both means agree, the [first-order corrections](spec/valuation.md) distinguish some differences in timing.
