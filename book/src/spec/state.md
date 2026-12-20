# 3. Moves and repetition

The following tests apply in order to the initial configuration and after every transition.

1. **Board termination.** If the [board test](board.md#board-termination) determines life or death, play ends.
2. **Revisit.** If the current configuration occurs in the history of this resource phase, the moves since its previous occurrence form a cycle. The cycle determines the ruling.
3. **Choice.** Otherwise, the player to move chooses a legal placement or a pass.

## Configuration equality

Two configurations are equal if and only if they have the same stone arrangement, player to move, ko ban, pass and ko flags, and surviving target markers.

In [direct ko](../examples/ko.md#optimal-line), after White `ba` and Black `ca`, White is to move and `ba` is banned. If White and Black both pass, the arrangement and turn are restored, but the ban has disappeared. There is no revisit yet. A third pass, by White, restores the configuration immediately after White’s first pass. The pass resource is then disabled.

## Resource events

A local pass represents the benefit of a move elsewhere. A move at a banned point represents the cost of an external ko threat. A positive change favors the defender.

| Move | Defender | Attacker |
|---|---|---|
| Pass with pass resource enabled | Pass +1 | Pass −1 |
| Placement using a threat | Ko −1 | Ko +1 |
| Other move | No change | No change |

A pass is legal at every choice. It transfers the turn and clears the ko ban. Once the pass resource is disabled, a pass has no effect on either balance. Once the ko resource is disabled, placements at banned points are illegal.

## Adjudication order

The cycle starts at the previous occurrence of the repeated configuration. The two balances are summed separately over the cycle. The first matching row applies.

| Condition | Ruling |
|---|---|
| Either balance is nonzero | Compare the pass balance first, then the ko balance. A positive first nonzero component gives Alive, a negative one Dead. |
| At least one threat was spent | Evaluate the traces and return Ko. See [direct ko](../examples/ko.md). |
| No pass occurred | Alive. See [eternal life](../examples/chosei.md). |
| Pass resource enabled | Disable the pass resource and continue. See [ten-thousand-year ko](../examples/mannen.md). |
| Ko resource enabled | Disable the ko resource and continue. See move 4 in [seki](../examples/seki.md). |
| Both resources disabled | Alive. See move 6 in [seki](../examples/seki.md). |

Deactivation preserves the arrangement, turn, ko ban and surviving targets. It clears the configuration history and restarts the tests at board termination. It consumes no move.

## Independent resource traces

Each resource has its own sequence of nonzero changes in move order, starting at the first move. When a resource is disabled, its trace is fixed. The trace consists of the prefix preceding the cycle followed by infinite repetitions of the events in that cycle. If the cycle contains no events for that resource, the trace is the finite prefix. This always applies to the ko trace at ko deactivation.

At a Ko outcome, the same construction applies to each resource still enabled. A previously fixed trace retains its value. In [ten-thousand-year ko](../examples/mannen.md), the pass trace is fixed first and the ko trace is fixed by a later cycle.

## Game state

Repetition depends on the configurations recorded in the current phase. [Valuation](valuation.md) also depends on the resource traces across phases. The configuration, history and two traces constitute the [game state](formal-model.md#5-resources-and-history).
