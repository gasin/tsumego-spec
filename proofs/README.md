# Formal definitions and proofs

The Lean modules formalize the [game model](../book/src/spec/formal-model.md)
in the namespace `Golver.TsumegoSpec`. They use Lean 4.36.0 and its standard
library.

## Verification

[Elan](https://github.com/leanprover/elan) selects the version specified in
[lean-toolchain](../lean-toolchain). The verification script treats warnings
as errors.

```sh
bash scripts/check-lean.sh
```

## Modules

- [Board](lean/TsumegoSpecBoard.lean) defines adjacency, strings, liberties and captures.
- [Game](lean/TsumegoSpec.lean) defines states, transitions and outcomes.
- [Valuation](lean/TsumegoSpecValuation.lean) and [Cesaro](lean/TsumegoSpecCesaro.lean) formalize resource values and their limits.
- [Solution](lean/TsumegoSpecSolution.lean) and [Bound](lean/TsumegoSpecBound.lean) establish optimality and termination bounds.

## Theorems

| Property | Module | Theorem |
|---|---|---|
| No infinite legal play | Solution | `no_infinite_play` |
| At most 3(g + 1)N moves and two automatic transitions | Bound | `legal_move_bound`, `root_automatic_bound` |
| Existence and uniqueness of the minimax value | Solution | `everywhere_unique` |
| Each pair of legal strategies determines a unique outcome | Solution | `paired_exists`, `paired_unique` |
| Each side can guarantee its bound on the game value | Solution | `root_saddle` |
| Equivalent streams give equal coefficients | Cesaro | `coeffs_eq_of_stream_eq` |
| Adding a common prefix preserves the ordering | Valuation | `common_prefix_preserves_order` |
| Closed forms agree with the Cesàro limits | Cesaro | `coeffs_cesaro` |

Here g counts initial targets. N counts combinations of a valid board, side to
move and subset of the playable region as a potential ko ban.

The proof sketches cover [termination](termination.md),
[solutions](solutions.md) and [resource valuation](resource.md).
