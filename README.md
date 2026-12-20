# Tsumego Specification

How should a Go solver compare two ko fights when both sides can play elsewhere?
This project defines a game for local life-and-death problems (*tsumego*).
It tracks passes and ko threats separately and assigns an exact value to each outcome.

[English implementation guide](book/src/english.md) · [日本語の仕様書](https://gasin.github.io/tsumego-spec/) · [Browser demo](https://golver.pages.dev/)

## Try a position

From the repository root, run the following with Python 3.9 or newer.
The examples use only the standard library.

```sh
python3 scripts/check_example_minimax.py CAP-001 KO-001
```

In [CAP-001](fixtures/board/CAP-001.json), Black can capture White at once by
playing `ab`. Passing lets White live. In [KO-001](fixtures/board/KO-001.json),
White attacks and can force a ko with `ba`. The other moves let Black live.

```text
KO-001  Ko (0, 1/2, 0, 1/4)  (22211 nodes)
  line: ba ca ba ca
  pass: Alive
  ba: Ko (0, 1/2, 0, 1/4)
  ca: Alive
```

The defender maximizes and the attacker minimizes, with **Dead < Ko < Alive**.
Compare ko values from left to right. The [guide](book/src/english.md)
derives the four numbers above.

## Implement and verify a solver

- Read the [rules in English](book/src/english.md) alongside the [normative Japanese definitions](book/src/spec/formal-model.md).
- Use the [JSON fixtures](fixtures/README.md) to compare legal moves, intermediate states and exact results with your implementation.
- Inspect [the Python model](scripts/tsumego.py) for local rules, replay and rational arithmetic.
- Follow the [Lean proof index](proofs/README.md) for the formal definitions, termination bounds and optimal strategies.

Run the same three Python checks as CI. Keep assertions enabled (omit `-O`).

```sh
python3 scripts/check_fixtures.py
python3 scripts/check_walkthroughs.py
python3 scripts/check_example_minimax.py
```

The first two commands validate records and replay lines across all 14 boards.
The last one searches four small positions by default. Replaying a line checks
its outcome. Establishing optimality also requires comparing alternatives.

## Build the book

Install [mdBook](https://github.com/rust-lang/mdBook/releases/tag/v0.5.4) v0.5.4
to match CI. The static site is written to `book/book/`.

```sh
mdbook build book
mdbook serve book --open
```

## 日本語

[仕様書](https://gasin.github.io/tsumego-spec/) · [例題データと検証方法](fixtures/README.ja.md) · [Lean の証明一覧](proofs/README.ja.md)

## License

The specification, original diagrams, Lean definitions and proofs, and verification
scripts are available under the [MIT License](LICENSE). Third-party materials
retain their respective licenses.
