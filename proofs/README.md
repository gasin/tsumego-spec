# Formal definitions and proofs

[日本語](README.ja.md) · [English guide](../book/src/english.md) · [Formal specification in Japanese](../book/src/spec/formal-model.md)

The six modules use Lean 4 and its standard library in the namespace
`Golver.TsumegoSpec`. With [Elan](https://github.com/leanprover/elan)
installed, run these commands from the repository root. The
[toolchain file](../lean-toolchain) selects Lean 4.36.0.

```sh
lean --version
bash scripts/check-lean.sh
```

The script compiles the modules in dependency order in a temporary directory
and treats warnings as errors. It checks properties of the Lean model.
The [Python checks](../fixtures/README.md) test the example data separately.

## Where to start

1. [TsumegoSpecBoard](lean/TsumegoSpecBoard.lean) defines sides, adjacency, strings, liberties and captures.
2. [TsumegoSpec](lean/TsumegoSpec.lean) builds the game on those rules. Follow this module to see how positions, histories and outcomes fit together.
3. For resource arithmetic, read [Valuation](lean/TsumegoSpecValuation.lean) then [Cesaro](lean/TsumegoSpecCesaro.lean). For optimal play and termination, read [Solution](lean/TsumegoSpecSolution.lean) then [Bound](lean/TsumegoSpecBound.lean).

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

The handwritten notes in Japanese cover [termination](termination.md),
[solutions](solutions.md) and [resource valuation](resource.md).
