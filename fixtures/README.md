# Test a solver against the fixtures

[日本語](README.ja.md) · [Rules and worked ko example](../book/src/english.md)

Start with [CAP-001](board/CAP-001.json). Feed only the input fields to
your solver. Compare the result with the recorded outcome and check every
legal first move, including a pass. Then try [KO-001](board/KO-001.json)
to exercise repetition and rational arithmetic.

## Board input

Each file in [board/](board/) represents one square board. The file stem
is the case ID. The input for CAP-001 is small enough to copy directly.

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

Treat `title`, `source`, `status`, `legacy_fixed` and
`legacy_fixed_without_external_liberty` as metadata. Japanese titles label
the book diagrams. Use the ID to identify a test.

## Compare the output

- `expected` is `Dead`, `Ko` or `Alive`. For ko, `expected_value` holds four rational strings in (μ pass, μ ko, β pass, β ko) order. Compare exact fractions.
- `root_values` maps every legal first move to `Dead`, `Alive` or a four-component ko array. CAP-001 gives `{"ab": "Dead", "pass": "Alive"}`.
- `optimal_moves` contains all tied best moves. Compare as a set. The only best move in CAP-001 is `ab`.
- `optimal_line` is one optimal continuation. Other lines can tie. Apply automatic resource changes during replay without consuming a move.
- Initially terminal boards have an empty move map, best-move set and line. An optional `trace` records a particular variation, which can differ from the optimal line.

## Replay a line in Python

Run this from the repository root. Importing the module performs no checks.

```python
from scripts.tsumego import load_boards, trace, value

board = load_boards()["KO-001"]
states = trace(board, board["optimal_line"])
assert states[2]["K"] == ["ba"]
assert states[-1]["outcome"] == "Ko"
mu, beta = value("", "+-")
print(mu, beta)  # 1/2 1/4
```

State zero is the initial position. Each later state records the board,
next player, ko ban (`K`), remaining targets (`R`), pass and ko flags
(`ep`, `ek`), any automatic action and the outcome so far.

## What the checks cover

Run these from the repository root with Python 3.9+ and assertions enabled.

| Command | Coverage |
|---|---|
| `python3 scripts/check_fixtures.py` | Board validity, recorded traces, consistency of first-move records, [12 resource valuations](valuation/cases.json) and [7 cycle rulings](game/cycles.json) |
| `python3 scripts/check_walkthroughs.py` | Final values of all 14 recorded lines, [22 annotated variations](walkthroughs/cases.json), diagram sequences and the [bent-four capture certificate](walkthroughs/bent-certificate.json) after both resources are disabled |
| `python3 scripts/check_example_minimax.py` | Fresh search of CAP-001, EXT-001, LIVE-001 and KO-001, comparing values, every first move and the full set of best moves |

To search a specific board, pass its ID, for example
`python3 scripts/check_example_minimax.py KO-001`. The search shares the
board rules with replay. It stops with a nonzero exit status on a mismatch
or a search limit (50,000 nodes or a time check every 128 nodes against a
30-second budget per board). A limit leaves the result unverified.

## Origin of the recorded solutions

The full set was generated with the Rust solver in
[golver](https://github.com/gasin/golver) at commit
`354fae9aeff25ab689f65f513dbb79949079db5b` on `codex/tsumego-spec-model`.
If you have that revision, run the following from the **golver** checkout,
substituting the path to this repository. Compare the per-move results
against `root_values`.

```sh
rustc --edition=2021 -O crates/tsumego_core/examples/tsumego_spec.rs -o /tmp/tsumego-spec-solver
python3 scripts/solve-tsumego-spec.py /tmp/tsumego-spec-solver /path/to/tsumego-spec --board-proofs --work 20000000
```
