# Termination

*Proof sketch*

Placement, ko bans, surviving targets and board outcomes are deterministic.
On a repeat, the first matching rule determines the result. Until the first
repeat in a resource phase, all keys are distinct, so the previous occurrence
is unique. At a choice node, passing is always legal.

Let B be the finite set of valid boards and Q the playable region. With the
resource flags and surviving targets fixed, a key consists of a board, one
of two players and a subset of Q for the ko ban. There are at most

$$N = 2 |B| 2^{|Q|}$$

such keys. By the pigeonhole principle, within N moves play must revisit a
key, terminate or change the flags or surviving targets.

With g initial targets, the surviving set takes at most g + 1 distinct values
along any play because it only shrinks. Each resource can be disabled once,
so there are at most three resource phases. Hence the move count satisfies

$$|h|_{\\mathrm{moves}} \\le 3(g+1)N.$$

The two possible automatic transitions consume no moves. This upper bound
need not be tight. Since branching is also finite, the game tree is finite.
