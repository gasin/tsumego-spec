# Design rationale

## Local play and termination

### First revisit

<figure class="board"><img src="../assets/KO-002.svg" alt="Initial position of the two-stage ko"><figcaption><a href="../examples/two-stage.md#first-moves">Two-stage ko after an initial pass and three replies</a></figcaption></figure>

In [two-stage ko](../examples/two-stage.md#first-moves), a pass by the defender, Black, permits White `cb`, Black `bb` using a threat, and a White pass. The initial configuration returns. The target is still present and Black could start a ko at `aa` if another choice were available. The ruling is nevertheless Dead. The passes balance, but Black alone has spent a threat.

Allowing a later departure from the cycle would require a bound on how many times Black could repeat it before switching to `aa`. This depends on the supply of external threats. The input specifies no such supply. The [first-revisit rule](../spec/state.md#adjudication-order) assigns a loss to the side that cannot sustain the resource imbalance. It excludes both delayed departures and results conditional on a fixed inventory.

## Resources and deactivation

### Two independent resources

<div class="boards">
<figure class="board"><img src="../assets/MAN-B-1.svg" alt="White passes on move 1"><figcaption>Move 1. White passes.</figcaption></figure>
<figure class="board"><img src="../assets/MAN-B-5.svg" alt="White spends a threat to play aa"><figcaption>Move 5. White retakes at aa.</figcaption></figure>
</div>

In [ten-thousand-year ko](../examples/mannen.md), White plays elsewhere on both occasions. A local pass leaves White free to choose the external move. A ko threat must induce a reply from Black. The local position determines neither the size of those moves nor the usefulness of a threat elsewhere.

The model records a free move as a benefit and the expenditure of a threat as a cost. A defending pass increases the pass balance and a defending recapture using a threat decreases the ko balance. The [separate traces](../spec/state.md#independent-resource-traces) describe the demands of a line without assigning values to particular external moves.

### Order of deactivation

<div class="boards">
<figure class="board"><img src="../assets/CHOSEI-001.svg" alt="Eternal life"><figcaption><a href="../examples/chosei.md">Eternal life</a></figcaption></figure>
<figure class="board"><img src="../assets/SEKI-001.svg" alt="One eye on each side"><figcaption><a href="../examples/seki.md">Seki</a></figcaption></figure>
<figure class="board"><img src="../assets/BENT-001.svg" alt="Bent four in the corner"><figcaption><a href="../examples/bent.md">Bent four</a></figcaption></figure>
</div>

In both seki and bent four, one pass by each player restores the initial configuration. Declaring both positions alive at that point would miss a forced capture in bent four. Conversely, in the optimal bent-four line four passes precede Black `ab`. The arrangement remains unchanged, but each pair of passes disables a different resource.

The first phase represents the exhaustion of valuable moves elsewhere. Continued waiting then allows each player to eliminate opposing threats in advance. This order represents the opportunity cost of eliminating threats while valuable moves remain. The model does not assign a change in the number of threats to each pass.

<figure class="wide"><img src="../assets/resource-phases-en.svg" alt="The pass resource is disabled first, then the ko resource"><figcaption>Irreversible transitions on balanced cycles containing a pass and no threat use</figcaption></figure>

| Position | First cycle | Consequence |
|---|---|---|
| [Eternal life](../examples/chosei.md) | White `ea`, Black `da`, White `fa`, Black `ca` | Placements alone restore the initial configuration. Move 4 gives Alive without deactivation. |
| [Seki](../examples/seki.md) | Black pass, White pass | The first pair disables the pass resource and the second disables the ko resource. The third pair gives Alive on move 6. |
| [Bent four](../examples/bent.md) | Black pass, White pass | After four passes Black can force capture. Even after Black `ab` and White `da`, Black captures at `ca` on move 11 in the illustrated line. |

## Resource valuation

### Balance and event order

<div class="boards">
<figure class="board"><img src="../assets/TWO-B-3.svg" alt="Black passes first"><figcaption>Move 3. Black passes.</figcaption></figure>
<figure class="board"><img src="../assets/TWO-B-6.svg" alt="White restores the initial configuration by passing"><figcaption>Move 6. White passes.</figcaption></figure>
</div>

In the optimal [two-stage ko line](../examples/two-stage.md), Black defends and passes first. White passes later. The net pass balance per cycle is zero and therefore omits Black’s earlier opportunity to play elsewhere. Comparing only the first differing event would rank the finite trace `+--` above `-++`, although the former ends at −1 and the latter at +1.

The long-run mean μ measures the balance after each event. For a finite trace it equals the final balance. In a balanced cycle it reflects the duration of each advantage. The pass balance in this example alternates between 1 and 0, giving μ = 1/2. A difference confined to a finite prefix can disappear from the mean, as with `+-` and the empty trace.

### Discounted valuation

<figure class="board"><img src="../assets/KO-008.svg" alt="Black defends and moves first"><figcaption><a href="../examples/mannen-beta.md#first-moves">KO-008. Black to move.</a></figcaption></figure>

In KO-008, a Black pass, `da` and `db` give identical means for both resources. Black gains an early external move only in the pass line. White passes later. The other two lines contain no passes.

If more valuable moves and threats tend to be used first, earlier events have slightly greater weight. The order of the expansion retained in the comparison determines which differences affect the value.

- **Zeroth order.** Only μ counts. An early advantage can disappear when the means agree.
- **First order.** The correction β distinguishes some ties in μ. Distinct traces can still agree. For example, both `+--+` and `-++-` have μ = β = 0.
- **All orders.** The first unequal coefficient in the expansion about a discount factor of 1 determines the order. Equality of all coefficients gives a tie. This comparison is more complex to implement.

The specification retains terms through first order. This represents each resource by two rational numbers. In KO-008 the finite pass trace `+-` has β = 1, while both empty pass traces have β = 0. The pass is therefore uniquely optimal for Black.

<details>
<summary>Discounted sum and the coefficients μ and β</summary>

Finite traces are extended by zeros. For a discount factor γ between 0 and 1, the discounted sum has the following expansion as γ approaches 1 for finite traces and eventually periodic traces with a zero-sum period.

<div class="math-display">
\[
D_\gamma(x)=\sum_{n=1}^{\infty}\gamma^{n-1}x_n
\]
</div>

<div class="math-display">
\[
\boxed{D_\gamma(x)=\mu(x)+(1-\gamma)\beta(x)+O((1-\gamma)^2)}
\]
</div>

The undiscounted limit is μ. The first-order coefficient in 1 − γ is β. The finite traces `++--` and `+-+-` both have mean zero, with corrections 4 and 2. If White defends, White pass followed by Black pass gives `+-` and the reverse order gives `-+`. Their means are zero and their corrections are 1 and −1, respectively.

</details>

### Priority between resources

Candidate B has the larger pass correction, while A has the larger ko mean. In a full game the relative benefit would depend on the size of external moves and threats.

| Candidate | Pass trace | Ko trace | Ko value (μₚ, μₖ, βₚ, βₖ) |
|---|---|---|---|
| A | Empty | `(+-)∞` | (0, 1/2, 0, 1/4) |
| B | `++--` (finite) | `(-+)∞` | (0, −1/2, 4, −1/4) |

The local problem provides no exchange rate between a pass and a threat. The [comparison rule](../spec/valuation.md#order-of-values) gives precedence to both means over either correction. At each order the free choice of an external move gives passes priority. Here the pass means agree, so the ko mean makes A preferable for the defender.

Interleaving the two resources differently leaves the value unchanged if each trace is preserved. In [two-stage ko](../examples/two-stage.md), White spends a threat at `ba`, Black passes, Black spends a threat at `bb`, and White passes. Each trace contributes the period `+-`. Neither events for the other resource nor the number of intervening ordinary moves affect the index of an event.
