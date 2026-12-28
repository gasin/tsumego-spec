# Pass loops and delay · 2.0.0-draft.2

[English specification](../../book/src/v2/model.md) ·
[日本語](../../book/ja/v2/model.md) ·
[Versioning](../../VERSIONING.md) · [Lean proofs](../../proofs/README.md)

This directory implements the proposed successor to the four-coordinate
baseline. The published reference CLI and v1 fixtures retain their rules.

## Rule summary

Keep both resources enabled. Check board terminals before the first
repeat of the board, surviving targets, turn and ban. Use the first
matching rule.

1. A positive lap balance in lexicographic (pass, threat) order gives Alive.
   A negative balance gives Dead.
2. A balanced lap with a paid recapture gives Ko with ρ = 0.
3. A balanced lap with neither payment nor pass gives Alive.
4. For the remaining balanced pass lap, take the repeated configuration
   and its pass successor. Only the latter clears the ban. Call the A
   start a and the D start d. Both have fresh history.

Compute δ(x) with only A allowed to pay. It is the least nonnegative
k for which A can force capture, on every line either for free or with
a first payment before D has passed k times. Set δ = +∞ if no k works.

* δ(d) = +∞ gives Alive.
* δ(d) = 0 needs a second test. Only D may pay. Can D force a visit to
  a state of nonzero delay? Yes gives Ko with ρ = 0. No gives Dead.
* Otherwise return Ko with ρ = (δ(a) + δ(d)) / 2.

Use **(μp, μk, ρ, βp, βk)** for both ordering and serialization. Use the
prefix and periodic lap for μ and β. A prefix payment still counts
when the lap contains no payments.

## Verification

* [Semantics](semantics.md) gives the fixed-point construction and
  explains the equivalent simultaneous threshold system.
* [Legacy comparison](legacy.md) records the previous presentation.
* [Mixing](mixing.md) explains the midpoint and checks different weights.
* [Delta.lean](Delta.lean) proves the finite threshold algorithm.
  [Forcing.lean](Forcing.lean) connects history-dependent strategies to
  finite trees for capture, escape and each delay threshold.
  [ModelV2.lean](ModelV2.lean) instantiates the rules on Go positions.
  [Strategy.lean](Strategy.lean) proves pure-strategy guarantees at every
  main-game state with a repetition-free prior history.
  Run `bash scripts/check-lean.sh` from the repository root.

## Examples and limits

The three JSON fixtures start with White attacking Black. Coordinates use SGF.
The two outer cases differ by who holds the adjacent ko. The independent case is a control
with a separate ko inside the allowed area.

| Fixture | δ(a) | δ(d) | ρ |
| --- | ---: | ---: | ---: |
| independent | 1 | 2 | 3/2 |
| outer-white | 2 | 3 | 5/2 |
| outer-black | 3 | 4 | 7/2 |

From the repository root run `python3 proposals/pass-loop/check.py`.
The script checks the delays by enumerating all legal moves with the
reference board rules. It also verifies the outer-white line
`da ba aa ae ad ba`. The last four moves return to the position after
`da ba` with two White payments and no Black payments. This gives Alive
under rule 1, without invoking ρ. The control's delay matching plain
mannen-ko does not imply that all its first moves have identical values.

In the native experiment, the carpenter's square gives H1 and pass the
same μ and β coefficients, but H1 scores 5/2 against 2 for pass.
BENT-001 remains Dead and SEKI-001 remains Alive. KO-005 scores 3/2.
KO-006 and KO-007 both score 5/2. The model still misses differences
that affect a voluntary initiation but do not change optimal waiting.
It also does not repair the valuation of losing paid loops (golver #13).
Testing more interacting ko shapes and bounding the cost of auxiliary
queries are prerequisites for considering adoption.

## Draft validation and migration

Run the independent Python checker from the repository root.

```sh
python3 proposals/pass-loop/validate.py BENT-001 KO-005 KO-006 KO-007
python3 proposals/pass-loop/validate.py
```

The second command checks all 14 public boards and all 46 legal first
moves. It enumerates legal positions before evaluating the main game.
KO-004 alone has 95,006 configurations and may take a few minutes.
The main search has a limit of five million visits per fixture and raises
an error on exhaustion. Expected five-coordinate values are isolated in
[validation/expected.json](validation/expected.json). The published
fixtures, replay semantics and reference CLI retain the current model.

The checker builds the legal graph with the reference board operations,
computes status and delay by Boolean reachability and runs alpha-beta
search from each first move. Delays help order replies. They determine a
main-game result only on a balanced pass lap. A finite board certificate
can shortcut a subtree when no earlier configuration can occur along its
strictly decreasing proof distances. The checker compares exact rational
values, including every nonoptimal first move. It runs independently of
Golver's graph construction, DFPN estimates and interruption policy.

### Changes to public board examples

All 14 optimal move sets stay the same. Seven first moves change in μ or β. These are also the seven moves with nonzero ρ.
Compared with draft.1, none of the 46 first moves changes value after
accounting for the field permutation. The carpenter’s square is a separate
case where the ordering changes. See [the comparison](mixing.md).

| Board | Move | Published (μp, μk, βp, βk) | Draft (μp, μk, ρ, βp, βk) |
| --- | --- | --- | --- |
| KO-004 | pass | (1/2, 3/2, 1/4, −1/4) | (1/2, 0, 3/2, 1/4, 0) |
| KO-005 | pass | (−1/2, 1/2, −1/4, 1/4) | (−1/2, 0, 3/2, −1/4, 0) |
| KO-006 | aa | (1/2, 1/2, 1/4, 1/4) | (1/2, 0, 3/2, 1/4, 0) |
| KO-006 | pass | (−1/2, 1/2, −1/4, 1/4) | (−1/2, 0, 5/2, −1/4, 0) |
| KO-007 | ad | (1/2, 1/2, 1/4, 1/4) | (1/2, 0, 3/2, 1/4, 0) |
| KO-007 | pass | (−1/2, 1/2, −1/4, 1/4) | (−1/2, 0, 5/2, −1/4, 0) |
| KO-008 | ac | (−1/2, 1/2, −1/4, 1/4) | (−1/2, 0, 7/2, −1/4, 0) |

### Before publication

1. Decide whether the remaining tie between KO-006 and KO-007 is acceptable.
   Keep the separate losing-loop question out of this change.
2. Check practical search costs separately from the termination proof.
   Compare complete initial-move results against the reference on small
   boards. Measure work, time, peak memory and budget failures on harder
   examples, including costly zero-delay escape tests.
3. Migrate the reference CLI and replay examples before changing the
   default version. Regenerate lines ending at a balanced pass lap.
   BENT-001 is Dead after the first pass pair. Its old line continues.
4. Coordinate the change to four-field consumers, the new replay reason
   and the new field order. Measure the web build separately.
   Golver's opt-in native prototype tracks the measurements in
   `experiments/rho/README.md`. The original benchmark at `7cdf67e`
   used the earlier key with ρ last.
