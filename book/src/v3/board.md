# Termination

The main game first checks whether the stones on the board and the surviving targets already settle the outcome. This is the **board termination** test.

- **Dead** if all targets have been captured.
- **Alive** if at least one surviving target is unconditionally alive.

If neither condition holds, check for a [first revisit](state.md). A revisit ends the game with a ruling based on the lap. Otherwise play continues.

## Capture of the last target

In the [playable region](problem.md) example, White A3 is the only target. When A2 is in the region, Black can capture in one move. The board becomes **Dead only once Black makes the capture**.

<div class="boards">
<figure class="board"><img src="../assets/v3-CAP-001.svg" alt="White A3 has one liberty at A2"><figcaption>Black to play. The board is still unsettled.</figcaption></figure>
<figure class="board"><img src="../assets/v3-CAP-001-1.svg" alt="Black A2 captures White A3"><figcaption>After Black A2, no target remains. Dead.</figcaption></figure>
</div>

## Unconditional life

A string has **unconditional life** if it survives every sequence of attacking placements without a single defending move. This test ignores the ko ban but respects the playable region and the rules for capture and suicide.

<div class="boards">
<figure class="board"><img src="../assets/v3-LIVE-001.svg" alt="A single white string surrounds C5 and E5 separately"><figcaption>Two eyes at C5 and E5 give White immediate life.</figcaption></figure>
</div>

Suppose Black has filled every liberty on the outside. If Black tries C5, White still has E5. The white stones stay on the board, leaving the new black stone without a liberty. That makes C5 suicide. Trying E5 first gives the same result. Neither eye can be filled.

Formal definitions · [§2 Placement](formal-model.md#2-board-rules) · [§3 Board termination](formal-model.md#3-board-termination) · [§11 Solution](formal-model.md#11-solution)
