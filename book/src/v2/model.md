# Solving a tsumego problem · v2

**Input**　Stones, playable region, targets, roles and turn<br>
**Output**　Game value and all optimal first moves

## Example · Ten-thousand-year ko

<figure class="board"><img src="../assets/KO-005.svg" alt="White attacks first. Triangle for the target, dashed outlines for the playable region."><figcaption>White attacks first. Triangle for the target, dashed outlines for the playable region.</figcaption></figure>

White passes → Black passes → the initial position recurs.

In the auxiliary game, only White can use ko threats. White can force capture, but Black can force White to spend a threat.

**Result　Ko. White’s only optimal move is pass.**

## Changes from v1

| | [First edition](../introduction.md) | v2 |
| --- | --- | --- |
| Repetition by mutual passes | Disable resources in turn and continue | Apply the [auxiliary game](auxiliary.md) |
| Ko comparison | μ → β | μ → ρ → β |

[Reading scores](reading-results.md) · [Problem input](problem.md) · [Formal definitions](formal-model.md)

2.0.0 · The English text is normative.
