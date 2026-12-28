# What does resistance measure?

For a balanced pass lap that yields Ko, compare resistance after the
two resource balances and before both timing terms. Measure capture
difficulty once from each starting turn, with only A allowed to pay.

## One status test and two measurements

Use the [escape test](semantics.md#why-zero-needs-a-separate-test)
only at δ(d) = 0. In the Ko branch both delays are finite. Each is
the number of failed thresholds starting at zero. If D can force escape
at δ(d) = 0 then both delays are zero and so is ρ.

### Comparison with the historical signed ranks

See the [compatibility argument](legacy.md) for the old V values.
A free capture passes the test even at k = 0. For k ≥ 1 the attacker may
also pay for the first time before the defender's kth pass, provided
capture can still be forced. D cannot pay in these tests.

For a finite continuation let δ(x) be the smallest successful k.
Equivalently, δ counts the failed thresholds starting at zero.
Both starts in the Ko branch have finite measurements.

| Earlier draft rank V | Meaning | δ |
| --- | --- | ---: |
| −1 | A can capture without paying for each finite D deadline | 0 |
| 0 | A can capture for free when D cannot pay, but some finite D deadline prevents that guarantee | 0 |
| k ≥ 1 finite | Even against free defense, A needs to pay. The least bound on earlier D passes is k − 1 | k |

The deadline theorem says that extending the deadline can only promote
−1 to 0. Hence δ = max(0, V₀) = max(0, V), where V₀ is the rank at
deadline zero. A negative rank is a status distinction. Counting it as
minus one failed threshold would introduce a negative delay.

This also identifies exactly what information is lost. With V_D fixed
in the Ko branch, the score cannot distinguish V_A = −1 from V_A = 0.
If resilience to paid defense on the A start matters in its own right,
it requires a separate design decision. The integer used to encode the
lowest status would otherwise implicitly set its exchange rate.

**Implementation consequence.** The D start still needs the distinction
between −1 and 0 for Dead versus Ko. On the A start a successful L₀
test suffices to return δ = 0. There is no need to run the additional
escape test for that measurement. This says nothing about the cost of
other requests for the same state.

## Why a midpoint?

Set a = δ(A) and d = δ(D). The pass inequalities give 0 ≤ a ≤ d.
If the objective is to summarize both measurements in their original
units while minimizing the largest absolute error, the unique answer is

    ρ = (a + d) / 2.

For any z the greater of |z − a| and |z − d| is at least (d − a) / 2.
Only the midpoint attains equality. Equivalently, at each budget give
half a point per start that fails the test and sum over budgets.

This is a criterion for reporting one number. It assumes equal importance
for the two errors and a common unit between successive thresholds.
The rules of Go alone do not imply this criterion. No random choice of
the next player occurs. The midpoint discards the spread, so two pairs
with the same sum can differ in how much the next player matters.

## Carpenter's square

In [Golver #14](https://github.com/gasin/golver/issues/14), Black defends.
For the two candidate first moves the stream coefficients (μp, μk, βp, βk) are
(1/2, 0, 1/4, 0). The starts at their optimal pass laps give

| Black first move | A start | D start | Mean of earlier D passes on paid lines, counting free capture as zero | ρ |
| --- | ---: | ---: | ---: | ---: |
| H1 | 2 | 3 | (1 + 2) / 2 = 3/2 | 5/2 |
| Pass | 0 | 4 | (0 + 3) / 2 = 3/2 | 2 |

An optimal H1 line is H1, J1, J5, G5, pass, pass. The other line is
pass, pass. The zero for the A start after immediate passing means that
A can force free capture against a defender unable to pay. White still
prefers passing to starting the fight in the main game.

**The difference comes from requiring an A payment on both starts.**
Counting only the preceding passes, assigning zero to free capture,
would tie the moves. Clipping has no effect here. The difference does
not establish that Black literally gets a second tenuki in the main line.

Let w be the weight on the A start, with 1 − w on the D start. With
the draft units, H1 scores 3 − w and Pass scores 4 − 4w. H1 wins for
w > 1/3, ties at 1/3 and loses for w < 1/3.

More generally, charge c ≥ 0 for needing a first payment and one for
each preceding D pass. Transform each positive k to k − 1 + c and keep
free capture at zero. The margin H1 minus Pass becomes (c + 2)w − 1.
With equal weights the margin is c / 2. The draft uses c = 1 because
failing the free-capture test counts as one failed threshold, like any
other. The example supports a positive charge under equal weighting
but cannot determine its exact size.

### Order in draft.2

Black J5 has the same means and resistance as H1, but βp = −7/4.
Pass has βp = 1/4. On these three moves the old order was H1, Pass,
J5. The new order is H1, J5, Pass. Timing still separates H1 and J5.
The [chapter](../../book/src/v2/examples.md) includes the position.

### Historical sensitivity experiment with ρ last

The calculation above also holds when replies are optimized again.
An experimental search on the 2,956,010-state graph checked each candidate
pair (a, d) twice. At every Ko leaf use the two measurements (x, y),
taking (0, 0) for a balanced paid lap. Replace only the fifth coordinate
by min(x − a, y − d) in one search and max(x − a, y − d) in the other.
Keep all earlier comparisons, history and board terminals unchanged.

| Forced first move | Candidate | Min search at root | Max search at root |
| --- | --- | ---: | ---: |
| H1 | (2, 3) | 0 | 0 |
| Pass | (0, 4) | 0 | 0 |

Both searches returned the stated first four coordinates. In the min
search D can guarantee at least the candidate on **both** axes whenever
the earlier coordinates tie. In the max search A can guarantee at most
the candidate on both axes under the same condition. These strategies
bound the optimized value from both sides for any coordinatewise
nondecreasing combination with value zero at (0, 0). This includes the
weights and charges above. The graph search was a separate experiment.
The small-board script below does not reconstruct that graph.

## Checks on published examples

Run `python3 proposals/pass-loop/mixing.py` from the repository root.
It repeats minimax for all 46 first moves on the 14 public boards.
Using the raw mean changed no scores. Using only A, only D, or the
equal-weight pass count with c = 0 changed seven scores each. None
changed the ordering of moves on those boards. The carpenter's square
is outside that set.

For the nine public graphs with at most 2,000 states, the script also
starts a new game at each nonterminal, preserving the turn and ko ban.
Of 10,911 moves at 3,334 starts, removing clipping changed 20 scores.
All were suboptimal passes. No ordering or optimal value changed.
This is empirical evidence on those graphs only.

For example, take [BENT-001](../../fixtures/board/BENT-001.json) after
Black ab and White pass, then start with empty history. Black da gives
Dead. Black pass followed by White pass leads to (V_A, V_D) = (−1, 0).
Using the raw mean would change ρ from 0 to −1/2 for that pass. The
fresh history matters because replaying the entire prefix can trigger
a different first revisit.

In [Continuation.lean](Continuation.lean), `center` proves the midpoint
bound in common integer units, and `carpenter_gap` and `carpenter_fee`
verify the arithmetic given the pairs. These lemmas do not verify the
board search or select a utility function for practical Go.
