# Tsumego Specification

This specification defines a game model for Go life-and-death problems
(*tsumego*). It covers legal moves, repetition, and the valuation of ko
positions in terms of passes and ko threats.

[Specification (English)](https://gasin.github.io/tsumego-spec/) · [Guide to game values](https://gasin.github.io/tsumego-spec/reading-results.html) · [日本語](https://gasin.github.io/tsumego-spec/ja/) · [Browser demo](https://golver.pages.dev/)

The [1.0.0 baseline](book/src/spec/formal-model.md) remains the default.
The [2.0.0-draft.2 model](book/src/v2/model.md) changes repetition
and Ko scores. See [versioning and migration](VERSIONING.md) before
comparing results.

## Repository contents

| Component | Scope |
|---|---|
| [Formal specification](book/src/spec/formal-model.md) | Normative definitions in English |
| [Python reference implementation](reference/) | Board rules, move sequences and exact resource values |
| [JSON fixtures](fixtures/README.md) | Test positions, expected results and verification coverage |
| [Lean definitions and proofs](proofs/README.md) | Termination, optimal strategies and resource valuation |

## Reference implementation

The Python code requires Python 3.9 or later and uses only the standard library.
All commands assume the repository root as the working directory.

### Example

```sh
python3 -m reference KO-001
```

```text
KO-001  Ko (0, 1/2, 0, 1/4)  (22211 nodes)
  line: ba ca ba ca
  pass: Alive
  ba: Ko (0, 1/2, 0, 1/4)
  ca: Alive
```

The defender maximizes the game value and the attacker minimizes it under
the ordering **Dead < Ko < Alive**. Ko values are ordered lexicographically
by the mean pass balance, mean ko threat balance, pass correction and ko
threat correction. In [KO-001](fixtures/board/KO-001.json), White attacks.
Only `ba` forces a ko.

### Tests

The Python checks require assertions to be enabled.

```sh
python3 -m unittest discover -v
```

## Book

The [English edition](book/src/) is the source of the specification.
The [Japanese translation](book/ja/) follows the same chapter structure.
In case of a discrepancy, the English formal definitions take precedence.

The build requires [mdBook 0.5.4](https://github.com/rust-lang/mdBook/releases/tag/v0.5.4).
It publishes English at the site root and Japanese under `/ja/`.

```sh
python3 -m book.scripts.build
python3 -m http.server --directory book/book
```

The command for regenerating shared board diagrams is
`python3 -m book.scripts.render_boards`.

## License

The specification, original diagrams, reference implementation, Lean definitions
and proofs, and verification scripts are available under the [MIT License](LICENSE).
Third-party materials retain their respective licenses.
