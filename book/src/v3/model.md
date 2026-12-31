# A formal definition of tsumego

A tsumego problem asks whether stones in a local Go position live or die. When a ko is involved, the answer can depend on the position elsewhere on the board. This specification aims to give tsumego a precise, self-contained definition by abstracting away the rest of the board.

## Overview

### 1. Two independent external resources

The model tracks two separate balances from the defender’s perspective.

| Resource | What it represents |
| --- | --- |
| Pass | The benefit of playing a move elsewhere |
| Ko | The cost of spending one ko threat |

Each balance measures the difference between the two players’ use of that resource. The input specifies no initial supply of moves or ko threats elsewhere on the board.

### 2. A single rule for the first revisit

The main game ends the first time a configuration recurs. The [repetition rule](state.md) compares how often each player passed and how many ko threats each spent during the cycle. Even when both balances are zero, it matters whether the cycle contained any passes or payments.

For example, when two consecutive passes restore the original configuration, an [auxiliary game](auxiliary.md) tests the conditions under which the attacker can force capture. The same two passes yield Alive in seki, Dead in bent four in the corner, and Ko in ten-thousand-year ko.

### 3. Quantitative comparison of ko outcomes

From the defender’s perspective, the outcomes rank **Dead < Ko < Alive**.

The first score combines the benefit of playing elsewhere with the resistance of a ten-thousand-year ko. If two ko outcomes tie on this score, the defender prefers the one with the lower net cost in ko threats. [Resistance](valuation.md) shows how this affects the scores of two ten-thousand-year ko positions.

## Golver

[**Open Golver**](https://golver.pages.dev/solver/?lang=en)

Golver is a browser-based tsumego solver that follows tsumego-spec. Enter a position to see the optimal moves and the game value. Trying a few positions can help you see how the rules work in practice.
