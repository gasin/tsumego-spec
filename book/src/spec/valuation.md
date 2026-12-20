# 4. Resource valuation

## Order of values

The order is **Dead < Ko < Alive**. The defender maximizes the value and the attacker minimizes it. Two Ko values are compared lexicographically in the following order.

1. Long-run mean of the pass balance (μₚ)
2. Long-run mean of the ko threat balance (μₖ)
3. First-order pass correction (βₚ)
4. First-order ko threat correction (βₖ)

The first unequal component determines the order. Equality of all four components gives equal values.

In [KO-008](../examples/mannen-beta.md#first-moves), a Black pass, `da` and `db` have identical means for both resources. After a Black pass, White passes later, giving βₚ = 1. Neither of the other lines contains a pass, so βₚ = 0. Black defends and therefore prefers the pass.

## Mean and correction

Each resource has its own event index. A move that leaves its balance unchanged contributes no event.

- **Long-run mean μ.** The mean of the cumulative balance after each event, in the limit. For a finite trace, the balance remains constant after the last event, so the mean equals the final balance.
- **First-order correction β.** The long-run mean of the running sum of deviations from μ. A finite trace in which the defender passes and the attacker passes later has final balance 0 and correction 1.

[Calculations](../examples/valuation.md) · [Discounted valuation](../rationale/model.md#discounted-valuation) · [Definitions and closed forms](formal-model.md#7-valuation)
