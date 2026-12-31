# Tsumego Specification

This specification defines a game model for Go life-and-death problems
(*tsumego*). It covers legal moves, repetition, and the valuation of ko
positions in terms of passes and ko threats.

[Specification (English)](https://gasin.github.io/tsumego-spec/) · [Worked examples](https://gasin.github.io/tsumego-spec/v3/examples.html) · [日本語](https://gasin.github.io/tsumego-spec/ja/) · [Browser demo](https://golver.pages.dev/)

**Version 3.0.0** ends play at the first repeated configuration. A balanced
pass loop without a paid recapture triggers an auxiliary game. Its result
distinguishes seki, bent four and ten-thousand-year ko.

[Introduction](book/src/v3/model.md) · [Second edition](book/src/v2/model.md) · [First edition](book/src/introduction.md) · [Release notes](VERSIONING.md#changes-in-300) · [Migration](VERSIONING.md#migrating-a-result)

## Repository contents

| Component | Scope |
|---|---|
| [Formal specification](book/src/v3/formal-model.md) | Normative definitions in English |
| [Python reference implementation](reference/) | Board rules, move sequences and exact resource values |
| [JSON fixtures](fixtures/README.md) | Test positions, expected results and verification coverage |
| [Lean definitions and proofs](proofs/README.md) | Termination, optimal strategies and resource valuation |

## Reference implementation

The Python code requires Python 3.9 or later and uses only the standard library.
All commands assume the repository root as the working directory.

### Example

```sh
python3 -m reference KO-005
```

```text
Tsumego specification 3.0.0
KO-005  Ko (0, 1/2)
  line: da ba aa ba
  ba: Alive
  da: Ko (0, 1/2)
  db: Ko (0, 1/2)
  pass: Ko (1/4, 0)
```

White attacks and minimizes. Black defends and maximizes. The order is
**Dead < Ko < Alive**. Compare **(U, μk)** lexicographically, where
**U = μp + ρ/2**. For KO-005, the [shared input](fixtures/board/KO-005.json)
includes the historical v1 answer. The [v3 solutions](fixtures/v3.json)
give White two optimal moves, D9 (`da`) and D8 (`db`). Both start a direct
ko with U = 0. Passing lets Black obtain U = 1/4.

Use `--spec 2.0.0` or `--spec 1.0.0` to reproduce earlier editions.
The [replay examples](fixtures/README.md) show how to select the Python API.
The public demo is released separately. Check its rules version before comparing.

### Tests

```sh
python3 -m unittest discover -v
python3 -m reference --all
python3 proposals/pass-loop/validate.py
python3 proposals/pass-loop/verify.py --boards
bash scripts/check-lean.sh
```

Keep Python assertions enabled. The next two commands recompute all 14
solutions and 46 first moves under v3 and v2. The fourth checks the auxiliary game on
small synthetic graphs and Go positions. These can take several minutes.
The last command requires [Lean 4.36.0](proofs/README.md).

## Book

The [English edition](book/src/) is the source of the specification.
The [Japanese translation](book/ja/) follows the same chapter structure.
In case of a discrepancy, the English formal definitions take precedence.

The build requires [mdBook 0.5.4](https://github.com/rust-lang/mdBook/releases/tag/v0.5.4).
It publishes English at the site root and Japanese under `/ja/`. The first
edition has separate books at `/v1/` and `/v1/ja/` with their own search indexes.
The second edition remains at `/v2/` and `/ja/v2/`.

```sh
python3 -m book.scripts.build
python3 -m book.scripts.check_links
python3 -m http.server --directory book/book
```

The command for regenerating shared board diagrams is
`python3 -m book.scripts.render_boards`.

## License

The specification, original diagrams, reference implementation, Lean definitions
and proofs, and verification scripts are available under the [MIT License](LICENSE).
Third-party materials retain their respective licenses.
