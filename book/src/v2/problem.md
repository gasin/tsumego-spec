# 1. Problem input · v2

Black to move. Triangle for the target, dashed outlines for the playable region. Coordinates start at `aa` in the upper left, column first.

<div class="boards">
<figure class="board"><img src="../assets/CAP-001.svg" alt="Black ab captures"><figcaption>Black ab captures</figcaption></figure>
<figure class="board"><img src="../assets/EXT-001.svg" alt="ab lies outside the region. White lives."><figcaption>ab lies outside the region. White lives.</figcaption></figure>
</div>

| Input | Constraint |
| --- | --- |
| Board | Width, height and initial stones. Each string has a liberty. |
| Roles | One color attacks (A), the other defends (D). |
| Playable region Q | May be empty or include occupied points. |
| Targets G | One stone per selected defending string. Select at least one string. |
| Turn | A or D. The initial ko ban is empty. |

Saving one target suffices. Stones outside Q can be captured, but liberties outside Q cannot be filled.
