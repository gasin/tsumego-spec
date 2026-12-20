# 2. Board rules and termination

## Placement

A placement adds a stone to an empty point in the playable region. It removes all opposing strings with no liberties. If the string containing the new stone then has no liberty, the move is suicide and is therefore illegal. Connectivity and liberties are computed on the entire board, including points outside the playable region.

<div class="boards">
<figure class="board"><img src="../assets/CAP-001.svg" alt="White at aa before capture"><figcaption>Before placement</figcaption></figure>
<figure class="board"><img src="../assets/CAP-001-1.svg" alt="Black stone at ab after capture"><figcaption>Black ab captures White aa</figcaption></figure>
</div>

## Ko ban

After a placement, the new ban consists of all points at which an otherwise legal opposing placement would restore the stone arrangement immediately before the move. A placement on a banned point requires the ko resource to be enabled and costs one threat. A pass clears the ban.

## Board termination

- **Dead.** All initial targets have been captured. A subsequent placement at a captured marker’s point does not restore the marker.
- **Alive.** At least one surviving target is unconditionally alive. A target satisfies this condition if no finite sequence of attacking placements in the playable region captures it. This test applies only the placement rules. The defender makes no replies, and ko bans, resources and repetition rules do not apply.

<div class="boards">
<figure class="board"><img src="../assets/EXT-001.svg" alt="White has an external liberty at ab"><figcaption>The external liberty at ab cannot be filled</figcaption></figure>
<figure class="board"><img src="../assets/LIVE-001.svg" alt="White has two separate eyes"><figcaption>Two eyes</figcaption></figure>
</div>

[Benson (1976), *Life in the Game of Go*](https://webdocs.cs.ualberta.ca/~games/go/seminar/2002/020717/benson.pdf) gives an earlier treatment of unconditional life. Here the test depends on the specified playable region.
