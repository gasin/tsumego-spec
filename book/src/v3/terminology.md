# Terminology

## Board and problem

| Term | Definition |
|---|---|
| Board | A rectangular grid of intersections with orthogonal adjacency. |
| Stone arrangement | The assignment of black, white or empty to each intersection. |
| Coordinates | A1 is the lower left. Columns run from left to right, skipping I. Rows count upwards. |
| String | A maximal set of orthogonally connected stones of one color. |
| Liberty | An empty point adjacent to a stone in a string. |
| [Playable region](problem.md) | The set of points where placement is permitted. It may be disconnected. |
| External liberty | A liberty outside the playable region. |
| Target | An initial defending string selected for the life-and-death test. |
| Surviving target | A target whose representative stone has not been captured. |
| [Unconditional life](board.md) | A target is unconditionally alive if no sequence of consecutive attacking placements captures it. |
| [Board termination](board.md) | Death when all targets have been captured, or life when any surviving target is unconditionally alive. |

## Moves and repetition

| Term | Meaning |
| --- | --- |
| Attacker A | The player trying to capture all targets. |
| Defender D | The player trying to save at least one target. |
| Move | A placement in the playable region or a pass. |
| Ko ban | Points where a reply would restore the previous stone arrangement. Passing clears the ban. |
| Payment | Spending one external ko threat to play at a banned point. |
| Configuration | Stone arrangement, turn, ko ban and surviving targets. |
| Main-game state | Current configuration plus the history of pre-move configurations, moves and resource changes. |
| [Revisit](state.md) | A return to a configuration in the history. The first revisit ends the main game. |
| Prefix | The moves from the start of play up to the first occurrence of the repeated configuration. |
| Lap | The moves from the first occurrence of the repeated configuration until it recurs. |

## Auxiliary game and values

| Term | Meaning |
| --- | --- |
| Resource stream | The ordered changes to the pass or threat balance. Positive changes favor D. |
| Mean μ | Long-run average of the running balance after each event for that resource. |
| [Auxiliary ruling](auxiliary.md) | The ruling for a lap in which both players pass equally often, at least once each, and neither pays. |
| Auxiliary game | A game used to test whether the attacker can force capture under specified restrictions on ko threats. |
| [Delay δ](auxiliary.md#delay) | How long the defender can delay the first payment when only the attacker has threats. |
| Attacker-start delay | The delay δ(a) from configuration a, where the attacker moves first. |
| Defender-start delay | The delay δ(d) from configuration d, where the defender moves first. |
| [Guaranteed capture](auxiliary.md#kill) | The attacker can force capture of all targets for every finite period of defender-only access to threats. |
| Escape | Reaching nonzero delay when only D may pay. Used to [test for guaranteed capture](calculation.md#escape). |
| [Resistance ρ](valuation.md) | Mean of the two starting delays for an auxiliary ko. Zero for a ko from a lap with payments. |
| Effective pass balance U | Mean pass balance μp plus half the resistance ρ. |
| Game value | The outcome when both players play optimally. |
| Optimal move | A legal move that preserves the game value. All moves that attain that value are optimal. |
