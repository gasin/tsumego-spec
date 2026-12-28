# Auxiliary game and delay

**Trigger**　Both players pass equally often, at least once each. Neither pays.

## Two starts

Take the repeated configuration and its successor after a pass.

| Start | Turn | Ten-thousand-year ko |
| --- | --- | --- |
| a | Attacker | White |
| d | Defender | Black |

Clear the ban only on the pass successor. Start both histories empty. The pairing pass is free of charge and uncounted.

<a id="delay"></a>

## Delay δ

**Only A** may pay. A first payment before D has passed k times permits all later payments. Capture without payment also counts. Play continues through revisits.

The delay δ is the smallest k for which A can force capture against every reply.

| δ | Meaning |
| --- | --- |
| 0 | A can capture without paying |
| 1 | When payment is needed, A can pay before D’s first pass |
| +∞ | No k suffices |

<a id="mannen"></a>

## Ten-thousand-year ko · White attacks

Ring for the last move, K for the ko ban. White pays at ③.

<div class="line-diagrams">
<figure class="board"><img src="../assets/v2-mannen-0.svg" alt="Start · White to play"><figcaption>Start · White to play</figcaption></figure>
<figure class="board"><img src="../assets/v2-mannen-1.svg" alt="① White da"><figcaption>① White da</figcaption></figure>
<figure class="board"><img src="../assets/v2-mannen-2.svg" alt="② Black ba"><figcaption>② Black ba</figcaption></figure>
<figure class="board"><img src="../assets/v2-mannen-3.svg" alt="③ White aa · payment"><figcaption>③ White aa · payment</figcaption></figure>
<figure class="board"><img src="../assets/v2-mannen-4.svg" alt="④ Black passes"><figcaption>④ Black passes</figcaption></figure>
<figure class="board"><img src="../assets/v2-mannen-5.svg" alt="⑤ White db · capture"><figcaption>⑤ White db · capture</figcaption></figure>
</div>

| Start | Before ③ | Delay |
| --- | ---: | ---: |
| White to play, a | 0 | 1 + 0 = 1 |
| Black d → pass | 1 | 1 + 1 = 2 |

Pass ④ comes too late to count. [Compare the other replies](examples/mannen.md).

## Guaranteed capture (Kill) {#kill}

Now **only D** may pay during the first N plies. Count both players’ moves, including passes. Kill holds if A can force capture for every finite N. Capture can occur after expiry.

In [bent four](examples/bent.md), A can wait to initiate until access expires.

## Ruling at the defender start d

| δ(d) | Ruling |
| --- | --- |
| +∞ | Alive |
| Positive and finite | Ko |
| 0 | Dead if Kill(d) holds, Ko otherwise |

## Resistance ρ for ko

<div class="math-display">
\[
\rho=\frac{\delta(a)+\delta(d)}2
\]
</div>

Here **ρ = (1 + 2) / 2 = 3/2**. Auxiliary moves leave the main-game streams unchanged.
