# Contributing

Use English for code, tests, fixture labels and developer documentation.
The [published book](book/src/) is in Japanese.

## Find the relevant files

| Change | Implementation | Checks |
|---|---|---|
| Placement, captures or unconditional life | [board.py](reference/board.py) | [Board tests](tests/test_board.py) |
| Ko, repetition or replay | [game.py](reference/game.py) | [Game tests](tests/test_game.py) and [walkthroughs](tests/test_walkthroughs.py) |
| Resource arithmetic | [valuation.py](reference/valuation.py) | [Valuation tests](tests/test_valuation.py) |
| Search | [minimax.py](reference/minimax.py) | [Minimax tests](tests/test_minimax.py) |
| Example data | [Fixture format](fixtures/README.md) and [loader](reference/fixtures.py) | [Record checks](tests/test_fixtures.py) |
| Book diagrams | [SVG renderer](book/scripts/render_boards.py) | [Diagram tests](tests/test_diagrams.py) |

## Check a change

Run commands from the repository root. Python 3.9 or newer is sufficient
for the reference model and tests. Leave assertions enabled.

```sh
python3 -m unittest discover -v
python3 -m reference CAP-001 KO-001
```

For a rule change, add a small regression case and compare the
[guide](GUIDE.md), [formal specification](book/src/spec/formal-model.md)
and [Lean definitions](proofs/README.md). Explain any change to expected
values in the pull request. A search limit leaves optimality unverified.

For a new published board, include all tied best moves and the value of
each legal first move. Add the Japanese diagram title to
[diagram-titles.json](book/diagram-titles.json) if needed. If the board has
an optimal line, illustrate it in the book or mark it as unpublished in the
[sequence check](tests/test_diagrams.py).

After a diagram or fixture change, regenerate the SVGs and review the diff.

```sh
python3 -m book.scripts.render_boards
python3 -m unittest tests.test_diagrams
git diff -- book/src/assets
```

## CI and publication

Pull requests run the Python suite on 3.9 and 3.14, build the book with
mdBook 0.5.4, and check the proofs with the Lean version in
[lean-toolchain](lean-toolchain). To run the latter two locally, install
mdBook and Elan, then run the following commands.

```sh
mdbook build book
bash scripts/check-lean.sh
```

The build uploads an HTML preview artifact. Only successful checks on
the public repository's main branch can trigger the Pages deployment.
