# Tsumego as a local game

<p class="lead">A tsumego problem specifies a local position in Go. Its value under optimal play is Dead, Alive, or Ko with an exact numerical value.</p>

The [formal definitions](formal-model.md) in this English edition are normative. The [guide to game values](reading-results.md) illustrates the rules with seki, bent four in the corner and ten-thousand-year ko.

## Scope

Two lines of play may both lead to ko while imposing different demands on the players elsewhere on the board. The distinction matters when comparing a two-stage ko with a ten-thousand-year ko. Other positions, including bent four in the corner, require a rule for deciding whether the attacker can force capture after both players pass.

Article 7 of the Japanese Rules of Go addresses life and death at the end of a game. A local problem also requires a value for intermediate outcomes such as ko.

<div class="boards overview">
<figure class="board"><img src="../assets/KO-002.svg" alt="Two-stage ko"><figcaption><a href="examples/two-stage.md">Two-stage ko</a></figcaption></figure>
<figure class="board"><img src="../assets/KO-005.svg" alt="Ten-thousand-year ko"><figcaption><a href="examples/mannen.md">Ten-thousand-year ko</a></figcaption></figure>
<figure class="board"><img src="../assets/BENT-001.svg" alt="Bent four in the corner"><figcaption><a href="examples/bent.md">Bent four in the corner</a></figcaption></figure>
<figure class="board"><img src="../assets/CHOSEI-001.svg" alt="Eternal life"><figcaption><a href="examples/chosei.md">Eternal life</a></figcaption></figure>
</div>

[Wolf (2009)](https://library.slmath.org/books/Book56/files/26wolf.pdf) evaluated positions including bent four by the number of external ko threats needed to win. The paper also identified the value of playing elsewhere during a local pass as an open issue.

This specification treats the benefit of passing and the cost of using a threat separately, both in adjudicating repetitions and in comparing ko outcomes.

## External resources

The model records two balances from the defender’s perspective. The input specifies no initial inventory of moves or threats elsewhere on the board.

| Resource | Interpretation |
|---|---|
| Pass | Benefit of a free move elsewhere |
| Ko | Cost of spending a threat to recapture locally |

## First revisit

The main game ends when a configuration first repeats. The [adjudication rule](state.md) examines the two balances over the cycle and whether the cycle contains passes or moves using threats.

For example, when two consecutive passes restore the original configuration, an [auxiliary game](auxiliary.md) tests under what conditions the attacker can force capture. The same two moves yield Alive in seki, Dead in bent four and Ko in ten-thousand-year ko.

## Comparison of outcomes

The order is **Dead < Ko < Alive**. The defender maximizes the value and the attacker minimizes it.

For each resource, the long-run mean μ of the cumulative balance reflects which side gains an advantage first and how long it lasts. For example, alternating passes have zero net balance per cycle, but the mean depends on who passes first.

If both means agree, compare the defender’s resistance ρ. In an auxiliary ko, it reflects how many times the defender can pass before the attacker first spends a ko threat.

If resistance also agrees, the [first-order corrections](valuation.md) β distinguish some differences in timing.
