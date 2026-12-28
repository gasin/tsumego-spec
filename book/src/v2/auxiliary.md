# Auxiliary game and delay · v2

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

**Only the attacker** may pay. Passes are legal. Play continues through revisits.

| Outcome of a line | Cost g |
| --- | ---: |
| Capture without payment | 0 |
| Capture with payment | 1 + defender passes before the first payment |
| Alive or infinite play | +∞ |

The value from x is δ(x). The attacker minimizes g and the defender maximizes it.

<div class="math-display">
\[
\delta(x)=\min_{\sigma_A}\sup_{\sigma_D} g(\lambda_x^{\Pi_A}(\sigma_A,\sigma_D))
\]
</div>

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

Pass ④ comes too late to count. [Compare the other replies](examples.md#mannen).

## Ruling at the defender start d

| δ(d) | Ruling |
| --- | --- |
| +∞ | Alive |
| Positive and finite | Ko |
| 0 | Ko if D can force escape, Dead otherwise |

**Escape test**　Now only the defender may pay. The defender must force a visit to δ ≠ 0 in finite time. Each position keeps its original δ.

## Resistance ρ for ko

<div class="math-display">
\[
\rho=\frac{\delta(a)+\delta(d)}2
\]
</div>

Here **ρ = (1 + 2) / 2 = 3/2**. Auxiliary moves leave the main-game streams unchanged.
