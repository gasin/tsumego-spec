# Historical comparison with the signed-rank and deadline formulations

This is a compatibility argument for the earlier signed ranks.
The [current definition](../../book/src/v2/formal-model.md) uses δ and
finite escape. Its [deadline characterization](semantics.md#a-single-strategy-for-every-finite-deadline)
concerns only the test for −1, where A must capture without paying. Agreement here is pointwise at a fixed
revisit. It does not imply identical minimax choices after reordering.
For the old calculation both players know the deadline and may use
the full history. [Legacy.lean](Legacy.lean) proves the correspondence.

## Signed-rank comparison and finite certificates

Let X be a finite successor-closed graph of configurations, n = |X|.
Use the same board terminals and moves. A pass clears the ban and always
changes the turn. Only a recapture at a banned point counts as payment.
Discard main-game history and counters. Repetitions have no special
effect. D may pay during the first N plies, including ply N. All moves
count toward N. A may always pay. In order of priority, D receives

1. −1 for capture without A ever paying, even if D paid,
2. 0 for any D payment in all remaining cases,
3. +∞ for survival, including infinite play, in all remaining cases,
4. 1 plus the number of D passes strictly before A's first payment otherwise.

Write V_N for the minimax value with fresh counters. A threshold is met
if A can guarantee a score at most that threshold against every defense.

### First solve the game with N = 0

In a reachability calculation begin with Dead. Add an A node when some
allowed child succeeds and a D node when every allowed child succeeds.
Alive never succeeds. Use the least such set. Entry rounds give a
strictly decreasing capture certificate. Outside the set D can keep play
outside forever or reach Alive. This proves both sides of each test.

* F permits only free moves by both sides. These are exactly the states
  with V₀ = −1.
* C allows A to pay and requires D to play for free. These are exactly
  the states with finite V₀. There is no score 0 at N = 0.
* Set L₀ = F. For k ≥ 1, compute Lₖ by the same least closure with D
  payments omitted. An A payment succeeds exactly when its child is in C.
  A D pass succeeds exactly when its child is in Lₖ₋₁. Test all other
  edges against the growing Lₖ.

Then Lₖ is precisely the set with V₀ ≤ k. Before the first A payment,
a D pass consumes one unit of the threshold unless A can capture for
free. L₀ handles that exception. Once A pays, the number of counted
passes freezes and only capture matters. An infinite play remaining at
the same threshold is survival, which explains the least closure.
These arguments give strategies for both meeting and refuting a threshold.
Since the scores are discrete, the smallest attainable bound is the value.

Every state in C has a strategy forcing capture in at most n moves.
A finite positive payoff counts one payment and some earlier moves,
so V₀ ≤ n on C. In particular Lₙ = C. A successful threshold strategy
can also force capture within 2n moves. Take a finite winning strategy tree.
If a configuration repeats before the first payment, replace the earlier
subtree with the later one. This preserves legality at N = 0 and never
increases the pass count. Repeat until no such pair remains. After
payment use a C certificate.
This bounds the two parts separately by n.

Consequently increasing a capture cutoff with survival at unresolved
leaves gives the exact V₀ by 2n. The one-step evaluation on a fresh
suffix maps any finite value to 1 on an A payment, leaves infinity
unchanged, and adds one on a D pass only to positive finite values.
All other allowed edges preserve the value. These monotone maps commute
with finite minima and maxima.

### Extend the deadline

Let P(Y) contain Dead, an A node with a free successor in Y, or a D
node whose **every** successor, paid or free, belongs to Y. Exclude
Alive. Define

    S₀ = F
    Sₙ₊₁ = P(Sₙ)
    S = intersection of all Sₙ

For every finite N the following formula determines the entire value.

| Configuration x | V_N(x) |
| --- | --- |
| x outside F | V₀(x) |
| x in S_N | −1 |
| x in F but outside S_N | 0 |

For the first row D can always decline all payments, so V_N ≥ V₀.
A can follow a V₀ strategy until D pays. Any such payment caps the
payoff at 0, below every possible V₀ outside F. For the other two rows
the same strategy guarantees at most 0. Achieving −1 requires capture
without A paying. After the deadline this is precisely F. Backward
induction over the preceding N plies gives P, even after an earlier D
payment. If this test fails, D can prevent −1. This proves the formula
without assuming that a paid move can be evaluated with fresh counters.

For a direct finite-tree check, a cutoff at N + 2n plies suffices. At
the deadline, if D has paid, only free capture versus a score of 0 can
remain at issue. If only A has paid, the count is frozen and C decides
capture. If neither paid, the earlier D pass count adds a constant to
every positive finite outcome, leaving the V₀ strategies valid.

P is monotone and P(F) ⊆ F since D has more replies. Thus the sets shrink,
each strict step removes at least one state, and equality persists.
After at most |F| steps the value has stabilized everywhere. S is the
greatest subset of F satisfying S ⊆ P(S), since any such subset lies in
every Sₙ by induction. In particular the limit V exists and computing it
requires no choice of a numerical deadline.

### Why unlimited payments give a different result

Let U be the least fixed point of P. It represents forced free capture
against D with no deadline. Finite branching gives a finite capture
tree whenever A forces eventual capture. Equivalently D can avoid
capture against free attacks outside U. We have U ⊆ S ⊆ F.

* In S, [one stationary attack strategy](DeadlineV2.lean) wins without
  paying from every such position for every finite N. It observes the
  configuration and whether D’s access has expired.
* In U, one strategy wins without paying against every defense,
  including a defense that saves its first payment arbitrarily long.

The unrestricted game has score 0 on S minus U. A can cap the score at
0 using the F strategy, and D can avoid −1. Elsewhere it agrees with V.

In [BENT-001](../../fixtures/board/BENT-001.json) both initial turns are
in S minus U. At the root Black can wait. If White passes too, the same
configuration returns two plies closer to the deadline. If White plays
either ab or da after Black passes, Black can force capture even against
unrestricted payments. Once the deadline expires Black can initiate
with ab. With no deadline White can wait for Black to initiate. Waiting
forever would also fail to force capture. Thus a pass pair gives Dead
under the draft, while using unrestricted ranks would give Ko with ρ = 0.
The new escape test preserves this distinction.

## Returning to the main game

Take the repeated configuration x and its pass child y, with fresh
counters at **each** start. Name their limiting ranks V_A and V_D by
turn. If x is an A node then V_A ≤ V_D by passing. If x is a D node
then V_D ≥ P₊(V_A), where P₊ increments only positive finite ranks.
For finite deadlines the child has one fewer eligible ply when N > 0.
The inequalities follow by taking the stabilized values. An earlier D
pass does not affect whether A pays or whether D pays.

Thus V_A ≤ V_D. Without a ban, passing twice returns to x, so both
inequalities hold and swapping the starting turn gives the same pair.
In particular a finite positive V_A then implies V_D ≥ V_A + 1.
With a ban, only the first pass is guaranteed to connect the specified
pair. For example, in BENT-001 after `ab da ab aa ba pass ab`, White
to move has rank 0 with aa banned and rank 1 if the ban is erased.
This is a continuation example. It does not require this particular
configuration to end a main-game lap.

* V_D = −1 implies V_A = −1. Return Dead.
* V_D = +∞ gives Alive, even if A to move could capture.
* Otherwise both ranks are finite. Return Ko with
  ρ = (max(0, V_A) + V_D) / 2. Hence V_D / 2 ≤ ρ ≤ V_D,
  and storing 2ρ requires only a nonnegative integer.

The use of V_D for status, clipping, equal weights and the old placement of
ρ last are design choices. The two starts are separate games. This
average is not an expected payoff under random play. At fixed finite
V_D, V_A = −1 and V_A = 0 give the same ρ. Even distinct positions can
have identical rank pairs, as in KO-006 and KO-007. No additional
information about voluntary initiation can be recovered from that pair.

See [the interpretation of ρ](mixing.md) for an equivalent threshold
formulation, the information lost by clipping and the sensitivity of
the complex example to each modeling choice.
