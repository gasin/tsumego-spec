# Specification versions

[versions.json](versions.json) identifies the rules behind each set of
results. Versions belong to the specification. Solver releases, search
options and file format versions have their own identifiers.

| Rules | Text | Interpretation |
| --- | --- | --- |
| 1.0.0 | [First edition](book/src/spec/formal-model.md) | Baseline assigned to [590aa31](https://github.com/gasin/tsumego-spec/tree/590aa31ede37116a146bc103d78b4faf6a997eb3). Four Ko coordinates and resource deactivation. |
| 2.0.0 | [Second edition](book/src/v2/formal-model.md) | First revisit, delay and escape. Resistance precedes both timing terms. |
| 3.0.0 | [Third edition](book/src/v3/formal-model.md) | First revisit with a two-coordinate ko value. |

The baseline commit predates this naming convention. The labels above
do not imply the existence of Git tags. Until a release is tagged, cite
both the version and the commit when sharing a result.

## Changes in 3.0.0

The board, resource signs, first revisit, delay games and life/death
adjudication are unchanged. A rule change in the ordering of ko outcomes
requires a new major version.

* Compare **(U, μk)**, where **U = μp + ρ/2**. A finite auxiliary ko
  contributes (δ(a) + δ(d))/4 to U. Balanced ko laps with payments
  contribute zero resistance. Use exact arithmetic throughout.
* Equal pairs tie. Neither the underlying resistance nor the former
  timing terms can break a tie. Retain the ruling as separate evidence.
* The [v3 solutions](fixtures/v3.json) change the optimal openings for
  two of the 14 public positions. In KO-005 White starts a direct ko at
  D9 or D8. In KO-008 Black defends at A7. Both replace a unique pass.
  KO-006 and KO-007 retain their unique pass. The shared inputs for
  [KO-005](fixtures/board/KO-005.json) and [KO-008](fixtures/board/KO-008.json)
  also contain the original v1 answers.
* The manifest selects v3 with `current`, v2 with `v2` and v1 with
  `baseline`. Supply `--spec 2.0.0` or `--spec 1.0.0` to the reference
  CLI for historical results. The two older fixture sets are frozen.

## Changes in 2.0.0

In [ten-thousand-year ko](book/src/v2/examples/mannen.md), both players
pass. The main game ends there. The delays are 1 and 2, so resistance
is ρ = 3/2. In [bent four](book/src/v2/examples/bent.md), the attacker
can wait for the defender’s ko threats to run out and capture without
spending a threat. The result is Dead.

* **Repetition** ends the main game at the first revisit. The board,
  player, ko ban and surviving targets must all match. Board terminals
  take priority.
* **Balanced pass loops without a payment** use two auxiliary starts.
  Only the pass successor clears the ban. The defender start determines
  the outcome. If the result is Ko, the two delays determine ρ.
* **Ko scores** compare and serialize as (μp, μk, ρ, βp, βk). A balanced
  loop with a payment has ρ = 0. In the [complex example](book/src/v2/examples/carpenter.md),
  H1 beats J5 on timing and J5 beats pass on resistance.
* **Scope** includes optimal play. KO-006 and KO-007 still tie at ρ = 5/2
  despite different options when initiating voluntarily. A losing lap
  is final even if another move would be available on a later visit.

Recompute saved analyses from the original position. The [migration
guide](#migrating-a-result) covers the new score format. The
[English](https://gasin.github.io/tsumego-spec/v1/) and
[Japanese](https://gasin.github.io/tsumego-spec/v1/ja/) first editions
remain available separately.

See the [board comparison](proposals/pass-loop/README.md#changes-to-public-board-examples)
and [proof coverage](proofs/README.md) for the checked cases and limitations.

## Compatibility

* **Major** changes can alter legal play, adjudication, a value, an
  optimal move, the interpretation of a history or a required result field.
  A change qualifies even if the existing examples happen to agree.
* **Minor** changes add optional material or capabilities that preserve
  the meaning and validity of all previous inputs and results.
* **Patch** changes correct presentation, proofs or implementation defects
  without changing the normative rules. Identify any affected computed
  results in the release notes.
* Increment the draft number for a new published revision before a stable
  release. Pin the exact draft when comparing experiments.

## From 2.0.0-draft.2 to 2.0.0

The rules and score order are unchanged. The book and the reference CLI
now start with v2. The [v2 fixtures](fixtures/v2.json) add a line, the
optimal set and the reason for termination to each [draft result](proposals/pass-loop/validation/expected.json).
The manifest names the default entry `current`. Select `baseline` for v1.
Keep the original version on old results.

## From 2.0.0-draft.1 to 2.0.0-draft.2

Draft.1 used (μp, μk, βp, βk, ρ). Draft.2
uses **(μp, μk, ρ, βp, βk)** in both comparisons and the draft JSON
fixtures. The escape test preserves each individual lap outcome. For a
fixed terminal history the field permutation suffices. Recompute minimax
values and optimal moves, since a different move can now win a comparison.
The [complex example](book/src/v2/examples/carpenter.md)
shows J5 overtaking Pass. Historical Golver experiments may serialize ρ
last even when comparing it third. Read fields by name and check the
comparison rule independently.

## Migrating a result

Record `spec_version` alongside the problem, solver revision, options and
result in new exports. Use the exact rules version as part of a cache key.
The fixture sets inherit their versions
from the manifest. An unlabelled external result needs provenance before
comparison. Reject unknown rules versions when interpreting a score.

For v3, preserve the input and replay any supplied prefix. Solve again
under the new comparison at **every** decision. A single fixed ko terminal
can be projected from five fields to two. Applying that projection to
a previously optimized root or child can give the wrong answer. For
example, after `aa` in KO-006 the v2 result projects to (5/4, 0), but
reoptimizing gives (1, 1/2). Rebuild caches, best-move sets, reply trees
and any labels based on scores. Serialize a ko as two canonical strings,
such as `["5/4", "0"]`, with no padding.

For v2, reuse the original problem and replay its moves from the start.
Stop at the first terminal under those rules. Recompute all
coefficients and the set of optimal moves. Inserting or dropping a
zero resistance field is unsafe. BENT-001
ends sooner and KO-005 changes its threat components. See the
[comparison table](proposals/pass-loop/README.md#changes-to-public-board-examples).

## Release procedure

Build v3 at the site root and Japanese under `/ja/`. The v2 books
keep their chapter URLs under `/v2/` and `/ja/v2/`. The v1 books remain
under `/v1/` and `/v1/ja/`. Each book has its own search index and
print view. Older v1 chapter links forward to the archive.

Check all editions, fixtures, reference calculations and Lean proofs
before promoting a draft. Document remaining proof gaps. Publish stable
snapshots using immutable annotated Git tags such as `v3.0.0` and link
to those snapshots for exact citations. A maintenance branch is useful
only if an older release needs independent fixes. Solver releases and
deployment of the public solver have separate schedules.
