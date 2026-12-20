# 5. Game value and optimal moves

The game value is the outcome under optimal play by both sides. A terminal ruling assigns Dead, Alive or a specific Ko value. If a revisit disables a resource, the value is that of the resulting state with the same player to move.

At a choice, each legal move has the value of its successor under optimal play. The defender selects the maximum and the attacker selects the minimum in the [order of values](valuation.md#order-of-values).

States with the same arrangement and player to move can have different values. The [repetition history and resource traces](state.md#game-state) affect the ruling and the value of a ko.

## Optimal moves

The set of optimal moves contains every legal move attaining the game value. A terminal state has no optimal moves. Neither the length of the line nor the number of nodes searched affects the value.

[Mathematical properties](../verification/termination.md) · [Formal definition of a solution](formal-model.md#9-solution)
