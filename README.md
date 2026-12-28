# Tsumego Specification

This specification defines a game model for Go life-and-death problems
(*tsumego*). It covers legal moves, repetition, and the valuation of ko
positions in terms of passes and ko threats.

[Specification (English)](https://gasin.github.io/tsumego-spec/) · [Guide to game values](https://gasin.github.io/tsumego-spec/v2/reading-results.html) · [日本語](https://gasin.github.io/tsumego-spec/ja/) · [Browser demo](https://golver.pages.dev/)

**Version 2.0.0** ends play at the first repeated configuration. A balanced
pass loop without a paid recapture triggers an auxiliary game. Its result
distinguishes seki, bent four and ten-thousand-year ko.

[Introduction](book/src/v2/model.md) · [First edition](book/src/introduction.md) · [Release notes](VERSIONING.md#changes-in-200) · [Migration](VERSIONING.md#migrating-a-result)

## Repository contents

| Component | Scope |
|---|---|
| [Formal specification](book/src/v2/formal-model.md) | Normative definitions in English |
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
Tsumego specification 2.0.0
KO-005  Ko (-1/2, 0, 3/2, -1/4, 0)
  line: pass pass
  ba: Alive
  da: Ko (0, 1/2, 0, 0, 1/4)
  db: Ko (0, 1/2, 0, 0, 1/4)
  pass: Ko (-1/2, 0, 3/2, -1/4, 0)
```

White attacks and minimizes the score. Black defends and maximizes it.
The order is **Dead < Ko < Alive**. Compare Ko scores lexicographically
by mean balances (μp, μk), resistance (ρ) and timing (βp, βk).
In [KO-005](fixtures/board/KO-005.json), only pass gives White the minimum.

For v1, run `python3 -m reference --spec 1.0.0 KO-001`. The Python
[replay examples](fixtures/README.md) show how to select either version.

### Tests

```sh
python3 -m unittest discover -v
python3 proposals/pass-loop/validate.py
python3 proposals/pass-loop/verify.py --boards
bash scripts/check-lean.sh
```

Keep Python assertions enabled. The second command recomputes all 14 v2
solutions and 46 first moves. The third checks the auxiliary game on
small synthetic graphs and Go positions. Both can take several minutes.
The last command requires [Lean 4.36.0](proofs/README.md).

## Book

The [English edition](book/src/) is the source of the specification.
The [Japanese translation](book/ja/) follows the same chapter structure.
In case of a discrepancy, the English formal definitions take precedence.

The build requires [mdBook 0.5.4](https://github.com/rust-lang/mdBook/releases/tag/v0.5.4).
It publishes English at the site root and Japanese under `/ja/`. The first
edition has separate books at `/v1/` and `/v1/ja/` with their own search indexes.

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
