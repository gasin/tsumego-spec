# First revisit

Two configurations are identical when they have the same **stones, turn, ko ban and surviving targets**. The main game ends the first time it returns to an earlier configuration. This is the **first revisit**.

## When the ko ban differs

In this direct ko, consider what happens if both players pass after White B4 and Black C4.

<div class="boards">
<figure class="board"><img src="../assets/v3-KO-001.svg" alt="White to play"><figcaption>White to play</figcaption></figure>
<figure class="board"><img src="../assets/v3-KO-001-1.svg" alt="White B4"><figcaption>White B4</figcaption></figure>
<figure class="board"><img src="../assets/v3-KO-001-2.svg" alt="Black C4 · K marks the ban"><figcaption>Black C4 · K marks the ban</figcaption></figure>
</div>

Immediately after Black C4, White must spend a ko threat to recapture at B4. White’s pass clears the ban. If Black passes too, White can now play B4 without a threat.

| Last move | Turn | Ban | Configuration |
| --- | --- | --- | --- |
| Black C4 | White | B4 | ① |
| White pass | Black | None | ② |
| Black pass | White | None | ③ ≠ ① |
| White pass | Black | None | ② recurs |

The stones and turn match in ① and ③, but the ko ban differs. Only when White passes a second time does the game return to ②.

## Prefix and lap

The **prefix** ends with White’s first pass. The **lap** ② → ③ → ② consists of Black’s pass and White’s next pass. White passed twice in total, but each player passed just once in the lap. The pass balance is zero and neither player spent a threat.

This triggers the [auxiliary ruling](auxiliary.md). The defender-start delay is +∞, so Black lives. In the [optimal line](examples.md#ko/main/3), White spends a threat to recapture at B4 instead of passing the first time.

Formal definitions · [§4 Legal moves](formal-model.md#4-configuration-and-legal-moves) · [§5 Resources and history](formal-model.md#5-resources-and-history) · [§6 First revisit](formal-model.md#6-first-revisit) · [§10 Adjudication](formal-model.md#10-adjudication)
