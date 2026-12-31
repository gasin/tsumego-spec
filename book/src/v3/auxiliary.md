# Auxiliary ruling

The **auxiliary ruling** applies when both players pass equally often during the lap leading to the [first revisit](state.md), at least once each, and neither spends a threat. Auxiliary games vary who may use threats and under what conditions to test whether the attacker can force capture.

Two passes restore the initial configuration in each of these lines, with three different outcomes.

| Example | Test with the defender to move | Ruling |
| --- | --- | --- |
| [Seki](examples.md#seki) | Even with exclusive access to threats, the attacker cannot force capture. | Alive |
| [Bent four](examples.md#bent) | The attacker can force capture for every finite period of defender-only access to threats. | Dead |
| [Ten-thousand-year ko](examples.md#mannen) | With exclusive access to threats, the attacker can force capture but must spend a threat. | Ko |

## Two starts

Start one auxiliary game at the repeated configuration and the other at its successor after a pass.

| Start | Turn | Ten-thousand-year ko |
| --- | --- | --- |
| a | Attacker | White |
| d | Defender | Black |

Clear the ban only on the pass successor. Start both histories empty. The pairing pass is free of charge and uncounted.

<a id="delay"></a>

## Delay δ

**Only the attacker** may use ko threats. Play continues through revisits.

| Outcome of a line | Value |
| --- | --- |
| Capture without a threat | 0 |
| Capture using threats | 1 + the number of times the defender passed before the first threat |
| The defender lives or play continues forever | +∞ |

The attacker minimizes this value and the defender maximizes it. The resulting value under optimal play is δ.

<a id="mannen"></a>

## Ten-thousand-year ko · White attacks

After White D9 and Black B9, White spends the first threat to recapture at A9. The ring marks the last move and K marks the ko ban.

<div class="boards">
<figure class="board"><img src="../assets/v3-mannen-2.svg" alt="A9 is banned after Black B9"><figcaption>Black B9 captures one stone</figcaption></figure>
<figure class="board"><img src="../assets/v3-mannen-3.svg" alt="White recaptures at A9 using a threat"><figcaption>White A9 costs one threat</figcaption></figure>
</div>

| Start | Black passes before White’s first payment | Delay |
| --- | ---: | ---: |
| White to play, a | 0 | 1 + 0 = 1 |
| Black to play, d, starting with a pass | 1 | 1 + 1 = 2 |

[Black’s pass after White A9](examples.md#mannen/aux/4) comes after the first payment and does not count.

## Guaranteed capture {#kill}

A defender-start delay of zero means the attacker can force capture when neither side has ko threats. What if only the defender can use threats?

The defender may spend any number of threats during the first N moves. Count both players’ moves, including passes. Play continues after the deadline.

The attacker has **guaranteed capture** if they can force eventual capture of all targets for every finite deadline.

In [the initial bent four position](examples.md#bent), Black can wait as long as White passes. Black can then start the fight once White’s access to threats expires, so capture is guaranteed.

Now consider [the position after Black A8 on move 5 of the auxiliary line](examples.md#bent/aux/5). If neither player can pay, Black can force capture, so δ = 0. With just one move of access to threats, White can recapture at A9 and reach a position with δ = 1. Even a one-move deadline defeats guaranteed capture here.

## Ruling at the defender start d

| δ(d) | Ruling |
| --- | --- |
| +∞ | Alive |
| Positive and finite | Ko |
| 0 | Dead if the attacker has [guaranteed capture](#kill), Ko otherwise |

In the ten-thousand-year ko above, δ(d) = 2 gives Ko. The [resistance](valuation.md) used to score this ko depends on both starting delays. Auxiliary moves leave the main-game resource streams unchanged.

Formal definitions · [§8 Auxiliary game](formal-model.md#8-auxiliary-game) · [§9 Delay and guaranteed capture](formal-model.md#9-delay) · [§10 Adjudication](formal-model.md#10-adjudication)
