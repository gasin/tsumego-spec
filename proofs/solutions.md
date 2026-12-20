# Existence of a game value and optimal strategies

*Proof sketch*

The proof proceeds by backward induction on the [finite game tree](termination.md).
Each leaf has a unique outcome. An automatic transition inherits the value
of its only child. At a choice node, take the minimum child value for attack
and the maximum for defense. The children form a finite nonempty set and the
values are totally ordered, so the extremal value exists and is unique.

A player who chooses a move attaining that value at every choice guarantees
at least the root value for defense or at most the root value for attack.
Induction on the remaining depth gives this guarantee even against an
opponent whose strategy depends on the full history.

All moves attaining the extremum belong to the
[set of optimal moves](../book/src/spec/solution.md) (Japanese).
