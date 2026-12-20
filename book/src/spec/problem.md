# 1. Problem input

<div class="boards">
<figure class="board"><img src="../assets/CAP-001.svg" alt="White at aa has its last liberty at ab"><figcaption>Triangle for the target, dashed outlines for the playable region</figcaption></figure>
<figure class="board"><img src="../assets/EXT-001.svg" alt="The liberty at ab lies outside the playable region"><figcaption>External liberty at ab</figcaption></figure>
</div>

Black attacks and moves first in both positions. In the first diagram, Black can capture White by playing `ab`. In the second diagram, `ab` lies outside the playable region, so White is alive before the first move.

## Input fields

| Field | Meaning |
|---|---|
| Board | Width, height and the initial assignment of black, white or empty to every intersection. |
| Roles | One color attacks and the other defends. |
| Playable region | A set of intersections. Initially occupied points may belong to the set. |
| Targets | One or more distinct initial defending strings, each identified by one of its stones. |
| First player | Either the attacker or the defender. |

The defender succeeds if at least one target lives. Capture of all targets gives death.

## Initial conditions

- Every initial string has at least one liberty. The playable region may be empty.
- A string outside the playable region is subject to capture. An external liberty ensures that a string used as a wall cannot be captured. A target connected to that wall is unconditionally alive.
- All target markers are present, both resources are enabled and the ko ban is empty.
