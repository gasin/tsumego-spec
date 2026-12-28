# Pass-loop semantics · 2.0.0

The [v2 specification](../../book/src/v2/formal-model.md#9-delay) uses two families
of winning regions. Lₖ bounds the number of D passes before A first pays.
Wₙ allows only D to pay for the first N plies. Both start at F = L₀ = W₀.
The first Lₖ containing a configuration gives its delay. Kill holds on
S = ⋂ Wₙ. The escape test below computes the complement of S.

## Main game

Use the published [board and resource definitions](../../book/src/spec/formal-model.md)
through section 5 with both flags permanently enabled. At each ply test
the board terminal first. Otherwise the first repeated configuration
(board, surviving targets, turn, ko ban) ends play. The earlier occurrence
is unique. Split the moves there into a prefix and one lap.

For a defender pass record +1 in the pass stream, for an attacker pass −1.
A paid recapture by the attacker records +1 in the threat stream, one by
the defender −1. Omit moves without an event in the respective stream.

| First matching case | Result |
| --- | --- |
| Lap sum (pass, threat) lexicographically positive or negative | Alive or Dead, respectively |
| Zero sum and at least one payment on the lap | Ko with ρ = 0 |
| Zero sum, no payments and no passes on the lap | Alive |
| Remaining balanced pass lap | Apply the continuation rule below |

For every Ko use section 7 on the prefix and periodic lap in each stream.
An empty period leaves the finite prefix. Order Ko results by
(μp, μk, ρ, βp, βk), between Dead and Alive. D maximizes, A minimizes.

If there are g original targets, b valid boards and q allowed points,
a line uses at most (g + 1) · 2b · 2^q moves. Each source of a move is
distinct, surviving target sets form a decreasing chain with at most
g + 1 distinct members, and the other factors count turns, boards and
possible bans. No reset occurs. Thus once the continuation gives a
unique value, finite backward induction gives a unique main-game value
and optimal pure strategies. Tied moves need not be unique.

The common-prefix argument holds with ρ between μ and β
when the appended play reaches the same lap at the same configuration.
The prefix changes neither continuation query. A different history can
cause an earlier repeat, so this argument alone cannot justify caching
main-game values by configuration.

## One family of capture tests

Let Lₖ mean δ ≤ k. A finite proof starts from Dead, takes one successful
move at an A node and covers every permitted move at a D node. A may
pay and D may not. At a nonterminal node use these child requirements.

| Move | Child requirement |
| --- | --- |
| A pays | k > 0 and the child belongs to some Lⱼ with finite j |
| D passes | Lₘ with m = max(0, k − 1) |
| Other permitted move | Lₖ |

Take the **least** family closed under these rules. This single system
also works at zero. A pass at zero leaves only the possibility of free
capture. Once A pays, any finite capture certificate is enough. The
proof of `family_least` replaces the remaining unrestricted capture
tree by a certificate whose budget is its finite height. Conversely
`family_fixed` uses the identity C = ⋃ⱼ Lⱼ. The staged computation in
the specification computes the same family. Once Lₖ = Lₖ₊₁, subsequent
sets coincide since the update uses only Lₖ and the fixed C. By
`budget_bound` they must then equal C. Each strict step adds at least one
member of C outside L₀. This proves the sharper bound in `gap_bound`.

For finite boards the legal move set is finite. Fix a strategy that
forces capture on every play. An unbounded tree of replies would have
an infinite branch by finite branching. Hence the strategy has a finite
certificate. The same argument applies to forcing escape.

[Forcing.lean](Forcing.lean) proves this argument for policies that
see the full vertex history. Terminals repeat forever in the proof,
so reaching the goal still means visiting it at a finite index.
For a threshold k, a monitor counts D passes before A first pays.
A first payment is permitted exactly while the count is below k.
It switches the monitor to ordinary capture. Free capture succeeds at any
count. Each vertex has finitely many successors even though the
counter has no preset bound.

To read this graph as a game with labeled moves, project each move
to its successor, including the monitor update when relevant. A
vertex policy can select a representative legal move for each chosen
edge. Conversely, a winning move strategy gives a finite tree. Keep
its chosen edge at each pursuer node. At an opponent node keep one
subtree for each distinct successor. This preserves the goal and
covers every successor. Theorems `project_reach` and `project_forced` prove the underlying
invariance at every depth and for full histories. They require both
arenas to agree on terminal outcomes, turn and successor choices
under projection. The same argument applies to the inclusion of a
successor-closed graph. For the delay-budget monitor, matching the concrete
Go moves to the edge labels remains a paper argument.

## Why zero needs a separate test

Let F = L₀. Now only D may pay. Begin with the complement of F,
including Alive, and propagate escape backward. At a nonterminal D node one successor in the growing set suffices.
At a nonterminal A node all allowed successors must be in the set. A
finite proof reaches the complement of F. A cycle wholly within F
cannot supply that proof. The complement of escape is precisely the
largest subset of F in which A can keep the play against every D reply.
This is the invariant proved by `no_escape`.

### A single strategy for every finite deadline

[Deadline.lean](Deadline.lean) characterizes S by a second game. A never
pays. D may pay during the first N plies, counting both players’ passes
and placements. Only the permission expires. Capture can come later.
Even if D knows the exact remaining time, A needs only the configuration
and whether access has expired. Before expiry keep play in S. Afterwards
decrease the free capture rank in F. The same policy works from every
member of S for all finite N. Without expiry this argument need not give
capture, as [bent four](legacy.md#why-unlimited-payments-give-a-different-result) illustrates.

[DeadlineV2.lean](DeadlineV2.lean) instantiates the abstract game with
`advance` and the actual ban. At a terminal a dummy pass loops in place.
`pre_iff` accounts for this padding, and `pre_in_F` removes it on subsets
of F. Thus `region 0` is exactly δ = 0 and every subsequent step uses
the defender-only predecessor. The intersection W equals S. On a
balanced pass lap without payments, apply this test at d. The deadline
does not enter δ, ρ or the main-game strategy.

The [finite test](../../book/src/v2/calculation.md#expiry-test) stabilizes
after at most |F| strict removals. In `bounded` the bound counts entries
of a covering list that belong to F, so duplicates only loosen the bound.
The proof uses classical choice and gives no implementation cost estimate.

### Reusing a partial proof

Write S for the complement of escape. At an A node, a single free move
(including pass) to a certified member of S suffices. At a D node every
reply, including pass and any paid recapture, must lead to S. In either
case the node itself is in F, since every child used in the free capture
proof is already in F. This is `no_escape_step`.

A solver can propagate these certificates while proving free capture.
A missing certificate gives no answer. In particular, an unexamined paid
defense requires further work. To close a cycle by `no_escape`, check
membership in F independently for the entire proposed invariant. The
one-step equivalence alone admits spurious circular proofs, for example
in a seki where neither side can force capture. An interrupted search
must preserve this distinction between pending and proved results.

For [BENT-001](../../fixtures/board/BENT-001.json), both starts at the
initial pass pair have δ = 0 and White cannot force escape. Black can
wait while White passes. If White plays, Black can keep play in F.
After Black ab and White pass, starting afresh, both delays are again
zero, but now the defender can escape. The auxiliary ruling changes
from Dead to Ko with ρ = 0. Thus even the **pair of delays** cannot
replace the escape test. These are auxiliary queries with fresh history.

## Choice of resistance

When d has finite delay, the connecting pass gives δ(a) ≤ δ(d).
Consequently δ(d)/2 ≤ ρ ≤ δ(d), and 2ρ is a nonnegative integer.
For a fixed resource balance we compare the continuation before the
timing of resource events. This preference is a design choice. The
[midpoint analysis](mixing.md) explains what the average loses.

A first payment ends the delay measurement. Subsequent play still has
to force capture, but further payments and passes have no cost. The
auxiliary game can therefore give identical delays to different ko
structures. The main game still values a balanced lap with payments
directly from the two streams. KO-006 and KO-007 also remain tied.

## Verification scope

Run the following commands from the repository root with Lean 4.36.0
and Python 3.9 or later.

```sh
bash scripts/check-lean.sh
python3 proposals/pass-loop/verify.py --boards
python3 proposals/pass-loop/validate.py
```

[Continuation.lean](Continuation.lean) works on arbitrary finite arenas.
`reach_attr` identifies bounded reachability with the least closed set.
In [Legacy.lean](Legacy.lean), `decreasing`, `stabilized`, `safe_fixed` and `greatest` prove convergence
and characterize S. `unlimited_subset` and `Example.strict_gap` establish
inclusion and possible strictness. `mix_bounds` proves the arithmetic
bounds assuming rank order.

[Delta.lean](Delta.lean) proves the direct budget definition using
finite capture trees. [ModelV2.lean](ModelV2.lean) connects it to Go
moves and proves the three auxiliary cases, key ordering, termination
and a unique root score.
[Strategy.lean](Strategy.lean) proves that legal main-game policies give a
unique outcome and both players can guarantee the minimax bound even
when the opponent uses the entire history.
[Ruling.lean](Ruling.lean) connects capture and escape to the balanced pass-loop score.
The [legacy comparison](legacy.md) concerns individual leaf outcomes. See [proof coverage](../../proofs/README.md)
for the scope of each theorem.

[The reference graph evaluator](../../reference/arena.py) computes F, C, S and the Lₖ sets.
[verify.py](verify.py) separately computes U (free capture against
unrestricted paid defense) and compares the direct
results to numerical iteration of the old signed ranks. Its short run checks every assignment of
zero or one extra move at each of four nonterminal vertices in two pass
pairs. Each extra free or paid move can go to either opposite-turn
vertex or either terminal. These 9⁴ = 6,561 abstract games include
transitions that need not arise in Go. For every start and N from 0
through 4 it compares explicit payment histories at cutoff N + 2n with
the deadline formula. Four nonterminals suffice to bound the number of
strict removals. It also checks both BENT-001 examples above.

With `--boards` the two rank algorithms use the same reference board graph.
The counts below sum configurations per fixture, including terminal nodes.
A deadline difference means membership in S minus U. A ban difference
compares V at the current configuration with V after two passes, both
with fresh counters. Neither column counts changes to main-game solutions.

| Graphs | States | Deadline differences | Ban differences |
| --- | ---: | ---: | ---: |
| 14 published boards | 173,046 | 7,913 | 1,564 |
| 3 additional ko boards | 34,426 | 4,344 | 311 |
| Total | 207,472 | 12,257 | 1,875 |

The numerical ranks agree at all states. [validate.py](validate.py)
separately checks all 46 legal first moves on the published boards
against the v2 fixtures. These checks do not establish that every
possible interaction of multiple ko matches practical Go judgments.
