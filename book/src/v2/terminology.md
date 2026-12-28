# Terminology

## Board and problem

| Term | Definition |
|---|---|
| Board | A rectangular grid of intersections with orthogonal adjacency. |
| Stone arrangement | The assignment of black, white or empty to each intersection. |
| String | A maximal set of orthogonally connected stones of one color. |
| Liberty | An empty point adjacent to a stone in a string. |
| Playable region | The set of points where placement is permitted. It may be disconnected. |
| External liberty | A liberty outside the playable region. |
| Target | An initial defending string selected for the life-and-death test. |
| Surviving target | A target whose representative stone has not been captured. |
| Unconditional life | A target is unconditionally alive if no sequence of consecutive attacking placements captures it. |
| Board termination | Death when all targets have been captured, or life when any surviving target is unconditionally alive. |

## Moves and repetition

| Term | Meaning |
| --- | --- |
| Attacker A and defender D | A tries to capture all targets. D tries to save at least one. |
| Move | A placement in the playable region or a pass. |
| Ko ban | Points where a reply would restore the previous stone arrangement. Passing clears the ban. |
| Payment | Spending one external ko threat to play at a banned point. |
| Configuration | Stone arrangement, turn, ko ban and surviving targets. |
| Main-game state | Current configuration plus the history of pre-move configurations, moves and resource changes. |
| Revisit | A return to a configuration in the history. The first revisit ends the main game. |
| Prefix and lap | Moves before the first occurrence of the repeated configuration, then the moves from that occurrence to the revisit. |

## Auxiliary game and values

| Term | Meaning |
| --- | --- |
| Resource stream | The ordered changes to the pass or threat balance. Positive changes favor D. |
| Mean μ | Long-run average of the running balance after each event for that resource. |
| Auxiliary game | The test used for a balanced lap containing passes and no payments. |
| Delay δ | Value under optimal play when only the attacker has threats. For a capture using threats, add one to the [defender’s passes before the first threat](auxiliary.md#delay). A free capture gives 0 and failure to force capture gives +∞. |
| Guaranteed capture (Kill) | Only the defender has ko threats. The attacker can force capture [whenever those threats run out](auxiliary.md#kill). |
| Escape | Reaching nonzero delay when only D may pay. Used to [decide Kill](calculation.md#escape). |
| Resistance ρ | Mean of the two starting delays for an auxiliary ko. Zero for a ko from a lap with payments. |
| Correction β | First-order measure of how the running balance deviates from its mean over time. |
| Game value and optimal moves | The outcome under optimal play and the legal moves that attain it. |
