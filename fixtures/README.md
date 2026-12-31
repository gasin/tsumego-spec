# Test fixtures

Each JSON file in [board/](board/) defines a square board and its recorded
v1 solution. All editions share this input. The file name without the extension identifies the case.

## Input

The following fields define the initial position of [CAP-001](board/CAP-001.json).

```json
{
  "size": 3,
  "black": ["ba"],
  "white": ["aa"],
  "q": ["ab"],
  "targets": ["aa"],
  "defender": "white",
  "turn": "black"
}
```

| Field | Meaning |
|---|---|
| `size` | Number of intersections along each side |
| `black`, `white` | Occupied points, column first and row second, starting at `aa` in the upper left |
| `q` | Playable points, including any occupied points that may be played on later, or `"all"` |
| `targets` | One representative stone per selected defending string |
| `defender`, `turn` | Defending color and first player, each either `black` or `white` |

The solver input excludes the metadata fields `title`, `source`, `status`,
`legacy_fixed` and `legacy_fixed_without_external_liberty`.
The status `minimax-checked` refers to the original solution record.

## Version 3.0.0

[v3.json](v3.json) uses the same board IDs, move coordinates and record
fields as [v2](#version-200).

Store a ko score as a JSON array of two strings, with `effective_pass`
(U = μp + ρ/2) first and `mu_k` (μk) second. Write each fraction in
lowest terms with a positive denominator. For integers, omit the
denominator. For example, the score for KO-008 is `["5/4", "0"]`.
Record the auxiliary decision and any delays separately in `ruling`.

The book's [Black-to-play eternal life example](walkthroughs/chosei-v3.json)
has its own starting position and solution. Black C9 (`ca`) is the only
winning move. The shared [CHOSEI-001 benchmark](board/CHOSEI-001.json)
starts with White to play.

```python
from reference import load_boards, v3

position = load_boards()["KO-005"]
assert v3.solve(position)["optimal_moves"] == ["da", "db"]
passed = v3.analyze(position, ["pass", "pass"])
assert passed["value"] == ["1/4", "0"]
assert passed["ruling"] == {"kind": "finite", "attack": 1, "defense": 2}
```

Run `python3 -m reference --all` to recompute all 14 solutions, 46 initial
values and complete optimal sets. The reference implementation replays
each witness to its terminal and checks its value. The deterministic line
is useful for regression testing. An independent solver may select a
different optimal line.

The [complex example](walkthroughs/carpenter-v3.json) reuses the board
from [carpenter.json](walkthroughs/carpenter.json). Its nine opening
values were checked with two experimental Golver builds (with and
without lazy resistance bounds). H1 and J5 both give (7/4, 0).
This supplementary example is outside the Python regression suite of
14 boards.

## Version 2.0.0

[v2.json](v2.json) maps each board ID to a solution.

| Field | Meaning |
| --- | --- |
| `value`, `moves` | Root score and a score for every legal first move |
| `optimal_moves`, `line` | All optimal first moves and one optimal line |
| `reason` | `board`, `repetition` or `balanced_pass_loop` |
| `first_seen_at` | On a revisit, the earlier ply of the same configuration, starting at 0 |
| `ruling` | On a balanced pass loop, infinite delay, zero delay with the escape result, or positive finite delay with both start values |

Scores are `Dead`, `Alive` or five rational strings **(μp, μk, ρ, βp, βk)**.
The recorded line is one witness. Other optimal lines are valid.

```python
from reference import load_boards
from reference.v2 import analyze, solve

board = load_boards()["BENT-001"]
assert solve(board)["optimal_moves"] == ["pass"]
assert analyze(board, ["pass"])["reason"] == "open"
assert analyze(board, ["pass", "pass"])["value"] == "Dead"
```

Replay stops at the first terminal. Further moves raise `ValueError`.
Run `python3 proposals/pass-loop/validate.py` to recompute all v2 records.

### Worked examples

The [example chapter](../book/src/v2/examples.md) uses the recorded lines
except for two alternative optimal variations in [v2.json under walkthroughs](walkthroughs/v2.json).
These show mutual passes in seki and a full cycle in eternal life. The same
file contains four illustrative capture lines in the auxiliary game. Their
moves never enter the main-game score.

[A complex example](walkthroughs/carpenter.json) is an additional 9×9
example checked with Golver. Its coordinates are stored in SGF notation.
The [chapter](../book/src/v2/examples/carpenter.md) includes the SGF and
compares H1, J5 and pass. This example is separate from the 14-board
reference suite.

## Version 1.0.0

### Expected results

| Field | Definition |
|---|---|
| `expected` | Outcome under optimal play, one of `Dead`, `Ko` or `Alive` |
| `expected_value` | For `Ko` only, four rational strings in the order (μ pass, μ ko, β pass, β ko) |
| `root_values` | Map from each legal first move, including `pass`, to `Dead`, `Alive` or a ko tuple |
| `optimal_moves` | Set of all first moves attaining the optimal value |
| `optimal_line` | One optimal sequence of moves, excluding automatic transitions |
| `trace` | Optional sequence of moves and states for a specific variation |

For CAP-001, `root_values` is `{"ab": "Dead", "pass": "Alive"}`.
The only optimal move is `ab`. For an initially terminal position,
`root_values`, `optimal_moves` and `optimal_line` are empty.

### Replay

```python
from reference import load_boards, trace, value

board = load_boards()["KO-001"]
states = trace(board, board["optimal_line"])
assert states[2]["K"] == ["ba"]
assert states[-1]["outcome"] == "Ko"
mu, beta = value("", "+-")
print(mu, beta)  # 1/2 1/4
```

State 0 is the initial position. Each subsequent state includes the board,
next player, ko ban (`K`), remaining targets (`R`), pass and ko flags
(`ep`, `ek`), automatic action and outcome.

### Verification coverage

The [Python checks](../README.md#tests) verify all 14 solution records,
[22 variations](walkthroughs/cases.json), [resource values](valuation/cases.json),
[cycle rulings](game/cycles.json) and the [bent-four capture certificate](walkthroughs/bent-certificate.json).
Replay verifies the outcome of a recorded line. It does not establish optimality.

The v1 minimax search recomputes all first-move values and optimal moves for
CAP-001, EXT-001, LIVE-001, KO-001 and BENT-001. The remaining nine cases exceed the default node budget.
The original solutions were generated by the golver Rust solver.

The search accepts case IDs as arguments, for example `python3 -m reference --spec 1.0.0 KO-001`.
The limits per case are 50,000 nodes and approximately 30 seconds.
A mismatch or a search limit produces a nonzero exit status.
A search that reaches a limit leaves optimality unverified.
