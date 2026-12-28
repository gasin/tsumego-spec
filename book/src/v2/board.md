# 2. Board rules and termination

## Placement

1. Place a stone on a vacant point in the region.
2. Remove all opposing strings left without liberties.
3. If the new stone’s string has no liberty, reject the move as suicide.

Use the entire board for strings and liberties.

<div class="boards">
<figure class="board"><img src="../assets/CAP-001.svg" alt="White at aa before capture"><figcaption>Before placement</figcaption></figure>
<figure class="board"><img src="../assets/CAP-001-1.svg" alt="Black stone at ab after capture"><figcaption>Black ab captures White aa</figcaption></figure>
</div>

## Ko ban

Restoring the arrangement before the last move costs one threat. Passing clears the ban.

| Game | Who can pay |
| --- | --- |
| Main game | Both |
| [Delay](auxiliary.md#delay) | Attacker only |
| [Kill](auxiliary.md#kill) | D only, during the first N plies |

The auxiliary conditions specify when payments are permitted.

## Board termination

- **Dead**　All targets have been captured. Reoccupying a point cannot restore its target.
- **Alive**　At least one surviving target is unconditionally alive.

Unconditional life means no sequence of attacking placements alone can capture the target. Ignore bans and revisits.

<div class="boards">
<figure class="board"><img src="../assets/EXT-001.svg" alt="White has an external liberty at ab"><figcaption>The external liberty at ab cannot be filled</figcaption></figure>
<figure class="board"><img src="../assets/LIVE-001.svg" alt="White has two separate eyes"><figcaption>Two eyes</figcaption></figure>
</div>

See [Benson (1976), *Life in the Game of Go*](https://webdocs.cs.ualberta.ca/~games/go/seminar/2002/020717/benson.pdf)
