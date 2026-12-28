# Specification versions

[versions.json](versions.json) identifies the rules behind each set of
results. Versions belong to the specification. Solver releases, search
options and file format versions have their own identifiers.

| Rules | Text | Interpretation |
| --- | --- | --- |
| 1.0.0 | [Published model](book/src/spec/formal-model.md) | Baseline assigned to [590aa31](https://github.com/gasin/tsumego-spec/tree/590aa31ede37116a146bc103d78b4faf6a997eb3). Four Ko coordinates and resource deactivation. |
| 2.0.0-draft.2 | [Pass loops](book/src/v2/model.md) | First revisit, delay and escape. Resistance precedes both timing terms. |

The baseline commit predates this naming convention. The labels above
do not imply the existence of Git tags. Until a release is tagged, cite
both the version and the commit when sharing a result.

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

## From 2.0.0-draft.1 to 2.0.0-draft.2

The previous draft at `293473f` used (μp, μk, βp, βk, ρ). Draft.2
uses **(μp, μk, ρ, βp, βk)** in both comparisons and the draft JSON
fixtures. The escape test preserves each individual lap outcome. For a
fixed terminal history the field permutation suffices. Recompute minimax
values and optimal moves, since a different move can now win a comparison.
The [carpenter’s square](book/src/v2/examples.md#carpenter)
shows J5 overtaking Pass. Historical Golver experiments may serialize ρ
last even when comparing it third. Read fields by name and check the
comparison rule independently.

## Migrating a result

Record `spec_version` alongside the problem, solver revision, options and
result in new exports. Use the exact rules version as part of a cache key.
The legacy fixtures and the draft expectation file inherit their versions
from the manifest. An unlabelled external result needs provenance before
comparison. Reject unknown rules versions when interpreting a score.

For v2, reuse the original problem and replay its moves from the start.
Stop at the first terminal under those rules. Recompute all
coefficients and the set of optimal moves. Inserting or dropping a
zero resistance field is unsafe. BENT-001
ends sooner and KO-005 changes its threat components. See the
[comparison table](proposals/pass-loop/README.md#changes-to-public-board-examples).

## Release procedure

Keep one repository. Preserve the published chapter paths for v1 and
put successor chapters under `v2/` in both editions. Keep the v1 evaluator
and expectations available during migration. Shared board primitives
need regression coverage under both sets of rules.

Check both editions, fixtures, reference calculations and Lean proofs
before promoting a draft. Document remaining proof gaps. Publish stable
snapshots using immutable annotated Git tags such as `v2.0.0` and link
to those snapshots for exact citations. A maintenance branch is useful
only if an older release needs independent fixes. Changing the default
rules for a solver or the website is a separate release decision.
