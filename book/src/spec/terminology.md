# Terminology

The [formal definitions](formal-model.md) specify the corresponding notation.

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

| Term | Definition |
|---|---|
| Attacker and defender | The attacker seeks to capture all targets. The defender seeks to preserve at least one. Each problem assigns these roles to the two colors. |
| Move | A placement subject to capture and suicide rules, or a pass. |
| Ko ban | The set of points at which a reply would restore the arrangement before the last placement. A pass clears the ban. |
| Move using a threat | A placement on a banned point while the ko resource is enabled. It costs one ko threat. |
| Configuration | The stone arrangement, player to move, ko ban, resource flags and surviving targets. |
| Game state | A configuration together with the records used for repetition and valuation. |
| Phase history | The configurations, moves and resource changes recorded since the start of the current resource phase. |
| Play history | The sequence of legal moves and automatic transitions from the initial state to the current state. |
| Revisit | A return to a configuration recorded in the phase history. |
| Cycle | The moves from the previous occurrence of a configuration through the move that restores it. |

## Resources and values

| Term | Definition |
|---|---|
| Pass resource | The benefit of playing elsewhere while passing locally. |
| Ko resource | External threats available for moves at banned points. |
| Resource flag | A shared flag indicating whether passes earn credit or ko threats can be spent. |
| Resource event | A signed unit change in one balance. Positive changes favor the defender. |
| Resource balance | The sum of changes for one resource. The cycle balance restricts this sum to one cycle. |
| Resource trace | The ordered sequence of nonzero changes for one resource. |
| Deactivation | An irreversible transition that disables a resource on a revisit. |
| Cumulative balance | The sum of events through a given index in a trace. |
| Long-run mean | The limiting average of the cumulative balances. |
| First-order correction | The limiting average of accumulated deviations from the mean. Corrections break ties when both means agree. |
| Outcome | The value at the end of a line of play, either Dead, Ko or Alive. |
| Game value | The outcome under optimal play by both sides. |
| Optimal move | Any legal move attaining the game value. |
