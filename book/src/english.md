# Tsumego for solver developers

A *tsumego* problem asks whether a group of Go stones can live under best play.
This model also compares ko fights by accounting for moves played elsewhere
and threats spent to recapture. This guide summarizes the
[formal specification in Japanese](spec/formal-model.md).
The [repository](https://github.com/gasin/tsumego-spec) includes executable
examples and Lean proofs.

## Start with a capture

![Black at ba, White at aa, and the only playable point at ab](assets/CAP-001.svg)

In `CAP-001`, Black attacks the marked white stone. Coordinates start at
`aa` in the upper left. The first letter goes right and the second goes down.
The dashed outline marks the region where moves are allowed.

Black can play `ab` to take White's last liberty. If Black passes, White plays
`ab` and gains a liberty outside the region. Black can never fill it.

## Set up the problem

Assign one color to defense and the other to attack. Either may move first.
Every initial string (orthogonally connected group of one color) needs a liberty.
Mark one stone in each of one or more defending strings as a target.
Track the original markers in a set `R`. Remove a marker on capture, even if
another stone later occupies that point.

The playable region `q` can include occupied points. Compute strings, captures
and liberties on the entire board. Stones outside the region can be captured.
Start with an empty ko ban `K`, both resources enabled (`ep = ek = 1`) and an
empty history.

## Process a position

Apply these checks in order, including before the first move.

1. If `R` is empty, return **Dead**. If any surviving target is unconditionally alive, return **Alive**. To test a target, give the attacker consecutive placements with no replies, ignoring ko bans and resources. If no legal sequence captures it, it lives.
2. Look up the position in the current history. The key contains the board, side to move, `K`, `ep`, `ek` and `R`. On a repeat, adjudicate the moves since the previous occurrence using the table below.
3. Otherwise record the key and choose a legal move. Switch sides and start again.

**Placement.** Play on an empty point in `q`. Remove opposing strings with
no liberties, then reject the move if the new string has no liberty.
A point in `K` requires an enabled ko resource and spends one threat.
Replace `K` with the points where an otherwise legal reply would restore
the board immediately before this move.

**Pass.** A pass is always legal at a choice and clears `K`. It represents
a chance to play elsewhere. Two passes can change the resources and leave
the game running.

Record only changes to each resource, in move order. Positive changes favor defense.

| Event | Defender plays | Attacker plays |
|---|---:|---:|
| Pass while `ep = 1` | +1 | −1 |
| Placement in `K` while `ek = 1` | −1 | +1 |

## Resolve a repeat

Sum the changes over the cycle separately for passes and ko threats.
Use the first matching row.

| Condition | Result |
|---|---|
| Either sum is nonzero | Read the pass sum first, then the ko sum. The first nonzero sign gives Alive for positive and Dead for negative. |
| A threat was spent | Return Ko with the value computed below. |
| No player passed | Return Alive. |
| `ep = 1` | Freeze the pass sequence and set `ep = 0`. |
| `ek = 1` | Freeze the ko sequence and set `ek = 0`. |
| Otherwise | Return Alive. |

After disabling a resource, clear the position history and restart the checks
with the same player to move. Keep the resource records. Passes remain legal
when disabled and contribute nothing. Disabling ko forbids plays in `K`.

When freezing a resource or scoring an active resource at Ko, take its changes
before the cycle as a prefix and repeat its changes within the cycle forever.
An empty period gives a finite sequence. Always reuse a frozen sequence.

## Score a ko

For each resource, read its prefix and one period as a sequence of signs.
Let `m` and `n` be their respective lengths. Starting from zero, keep three
running totals. After each sign `x`, update them in this order.

```text
S = S + x
A = A + S
B = B + A
```

Save `A_m` and `B_m` at the end of the prefix. The period has net sum zero.
Use exact fractions for both the long-run mean μ and the correction β.

| Sequence | μ | β |
|---|---|---|
| Finite | S | A − m × μ |
| Periodic | (A − A_m) / n | (B − B_m) / n − μ × (m + (n + 1) / 2) |

![KO-001 with Black defending the marked string and White to move](assets/KO-001.svg)

In [KO-001](examples/ko.md), White attacks. Play through the recorded line.

| Move | Next player | New ban | Threat change |
|---|---|---|---|
| White ba | Black | empty | none |
| Black ca | White | ba | none |
| White ba | Black | ca | +1 |
| Black ca | White | ba | −1 |

The final position repeats the one after move two. The pass sequence is empty.
The threat period is `+-`, so the successive balances are 1 and 0.
After the period, A is 1 and B is 2. Thus μ is 1/2 and β is
`2/2 − (1/2)(3/2) = 1/4`. The result in
**(μ pass, μ ko, β pass, β ko)** order is **(0, 1/2, 0, 1/4)**.

## Choose a move

Order outcomes as **Dead < Ko < Alive**, comparing the four ko components
lexicographically. Defense maximizes and attack minimizes. Keep every move
tied for best. A terminal position has no best moves. A cache keyed only by
the repetition key can give incorrect values because the history and resource
sequences affect future outcomes.

Try the [JSON cases](https://github.com/gasin/tsumego-spec/tree/main/fixtures)
or explore [seki](examples/seki.md) and [bent four in the corner](examples/bent.md)
in the illustrated Japanese chapters.
