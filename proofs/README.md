# Formal definitions and proofs

The Lean modules formalize both editions
in the namespace `Golver.TsumegoSpec`. They use Lean 4.36.0 and its standard
library.

## Verification

[Elan](https://github.com/leanprover/elan) selects the version specified in
[lean-toolchain](../lean-toolchain). The verification script treats warnings
as errors.

```sh
bash scripts/check-lean.sh
```

## 2.0.0

The same verification command checks the following modules after the
baseline. The [v2 formal model](../book/src/v2/formal-model.md) defines
δ by a capture budget. Only the equivalence proof reconstructs a signed
rank. Names below are relative to the module namespace.

| Module | Results |
| --- | --- |
| [Continuation](../proposals/pass-loop/Continuation.lean) | `reach_attr` bounds finite reachability. `center` proves the midpoint bound. |
| [Delta](../proposals/pass-loop/Delta.lean) | `sound`, `complete`, `delta_spec` connect the thresholds with finite capture trees. `budget_bound` gives Lₙ = C. `family_fixed` and `family_least` characterize all thresholds in one system. |
| Delta | `delta_zero`, `delta_infinite`, `escape_bound` and `no_escape` give both boundary cases and the safety characterization. `infinite_certificate` characterizes infinite delay by an invariant excluding capture. `no_escape_step` justifies reusing completed safety proofs. `pass_capture`, `ordered`, `zero_pair` and `adjudicate_eq` justify checking escape only at zero. `adjudicate_independent` removes dependence on the enumeration. |
| [Forcing](../proposals/pass-loop/Forcing.lean) | `uniform` gives a common finite depth for a winning policy in a finitely branching arena. `forced_iff`, `capture_iff`, `escape_iff` and `delay_iff` connect forcing to finite reachability, capture, escape and the pass-count threshold. |
| Forcing | `project_reach` and `project_forced` preserve bounded reachability and forcing under projections preserving outcomes, the player to move and all successor choices. |
| [ModelV2](../proposals/pass-loop/ModelV2.lean) | `pass_exact` and `paired` handle the actual ban. `resistance_priority`, `timing_tiebreak` and `common_prefix_preserves_order` cover the new lexicographic key. |
| ModelV2 | `history_nodup` and `history_bound` bound generated histories by a list covering the configurations. `auxiliary_cases` characterizes the three outcomes at a paired start. |
| ModelV2 | `fixed_flags`, `terminates` and `root_value` give resource preservation, absence of infinite main play and a unique minimax key attained by a legal move at each choice. |
| [Ruling](../proposals/pass-loop/Ruling.lean) | `pass_loop_forcing` gives the actual terminal score at a balanced pass revisit from the capture and escape guarantees at the defender start. |
| [Strategy](../proposals/pass-loop/Strategy.lean) | `paired_exists` and `paired_unique` determine play outcomes. `best_legal`, `saddle` and `root_saddle` give pure optimal policies against arbitrary history-dependent legal play. |
| [Legacy](../proposals/pass-loop/Legacy.lean) | Checked separately for comparison. `status_equivalent`, `equivalent` and `same_outcome` prove agreement with the historical tests at each leaf. Ordering between leaves changed. |

The auxiliary proofs use pure policies over full vertex histories.
For the delay threshold the vertices also record the number of defender
passes before the first payment and whether payment has occurred.
The [semantics note](../proposals/pass-loop/semantics.md) describes how
this relates to move histories. The Go instantiation uses the full
configuration space as a proof bound. Implementations can work on a
successor-closed reachable graph. The main-game saddle theorem takes
the auxiliary ruling as a terminal score.

The legacy comparison concerns the earlier signed-rank draft of v2.
The proofs do not verify the Python or Rust implementations, the concrete
Go move encoding of the projection, or the tighter
main-game move bound.

## 1.0.0 baseline modules

- [Board](lean/TsumegoSpecBoard.lean) defines adjacency, strings, liberties and captures.
- [Game](lean/TsumegoSpec.lean) defines states, transitions and outcomes.
- [Valuation](lean/TsumegoSpecValuation.lean) and [Cesaro](lean/TsumegoSpecCesaro.lean) formalize resource values and their limits.
- [Solution](lean/TsumegoSpecSolution.lean) and [Bound](lean/TsumegoSpecBound.lean) establish optimality and termination bounds.

## Baseline theorems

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
