# 3. Moves and repetition · v2

Check **board terminal → revisit → move**, in that order. Both a placement and a pass change the turn.

## When does a configuration repeat?

End the main game at the first repeat of all four fields.

<div class="math-display">
\[
c=(b,t,K,R)
\]
</div>

`b` stones　`t` turn　`K` ko ban　`R` surviving targets

## Direct ko · Passing clears the ban

<div class="boards">
<figure class="board"><img src="../assets/KO-001.svg" alt="White to play"><figcaption>White to play</figcaption></figure>
<figure class="board"><img src="../assets/KO-001-1.svg" alt="White ba"><figcaption>White ba</figcaption></figure>
<figure class="board"><img src="../assets/KO-001-2.svg" alt="Black ca · K marks the ban"><figcaption>Black ca · K marks the ban</figcaption></figure>
</div>

| Last move | Turn | Ban | Configuration |
| --- | --- | --- | --- |
| Black ca | White | ba | ① |
| White pass | Black | None | ② |
| Black pass | White | None | ③ ≠ ① |
| White pass | Black | None | ② recurs |

The **prefix** ends at ②. The **lap** is ② → ③ → ②.

## Lap balance

Positive changes favor the defender.

<div class="math-display">
\[
\begin{aligned}
\Delta_p&amp;=P_D-P_A\\
\Delta_k&amp;=T_A-T_D
\end{aligned}
\]
</div>

P counts passes and T counts payments. A attacks and D defends.

## Ruling

Use the first matching row.

| Condition | Ruling |
| --- | --- |
| Δp ≠ 0 | Positive gives Alive, negative gives Dead |
| Δk ≠ 0 | Positive gives Alive, negative gives Dead |
| Any payment | Ko with ρ = 0 |
| Any pass | [Auxiliary game](auxiliary.md) |
| Otherwise | Alive |

Only the lap determines the balance. The [ko score](valuation.md) also uses the prefix.
