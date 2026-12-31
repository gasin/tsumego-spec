# Playable region

Players can place stones only within the designated playable region.

**A string with a liberty outside the playable region cannot be captured.** If an empty point outside the region lies directly above, below, to the left or to the right of a stone, neither player can fill that liberty. If this is a target string, the result is immediately Alive.

Black plays first in both diagrams. The marked white stone at A3 has just one liberty, A2. Green dashes outline the playable region.

<div class="boards">
<figure class="board"><img src="../assets/v3-CAP-001.svg" alt="The region includes A3 and A2. Black B3 is next to White A3."><figcaption>A2 is inside. Black captures at A2.</figcaption></figure>
<figure class="board"><img src="../assets/v3-EXT-001.svg" alt="The region contains only A3. Black B3 is next to White A3."><figcaption>A2 is outside. White is already alive.</figcaption></figure>
</div>

Formal definitions · [§1 Region Q and liberties](formal-model.md#1-primitives-and-problem) · [§3 Board termination](formal-model.md#3-board-termination)
