# Resistance

When the [auxiliary ruling](auxiliary.md) gives Ko, how many times can the defender pass before the attacker first spends a ko threat? **Resistance ρ** measures this ability to delay the first payment from both starting turns.

Take the mean of the [delay](auxiliary.md#delay) with the attacker to move, δ(a), and the delay with the defender to move, δ(d). A starting turn that allows forced capture without a threat has delay zero.

<div class="math-display">
\[
\rho=\frac{\delta(a)+\delta(d)}2
\]
</div>

If a lap with payments in the main game gives Ko, the players skip the auxiliary ruling and ρ = 0.

## One more pass for the defender

White attacks and Black defends in both diagrams. Consider the auxiliary ruling after both players pass and restore the initial configuration.

<div class="boards">
<figure class="board"><img src="../assets/v3-KO-005.svg" alt="White occupies A9 and B9 is empty"><figcaption>Ten-thousand-year ko</figcaption></figure>
<figure class="board"><img src="../assets/v3-KO-006.svg" alt="A9 is empty and Black occupies B9"><figcaption>Ten-thousand-year ko 2</figcaption></figure>
</div>

Start with White to move in the auxiliary game. When White uses a threat to force capture, the delay equals one plus the number of times Black passed before White’s first payment.

- In [ten-thousand-year ko](examples.md#mannen/aux/3), play goes White D9, Black B9, White A9. Black has no pass before White spends a threat at A9, so δ(a) = 1.
- In [ten-thousand-year ko 2](examples.md#mannen-2/aux/5), White first plays A9 and **Black passes**. The same three moves follow. Black has passed once before White’s first payment, so δ(a) = 2.

With Black to move, Black can start with one extra pass in either position.

| Example | Attacker first δ(a) | Defender first δ(d) | Resistance ρ |
| --- | ---: | ---: | ---: |
| Ten-thousand-year ko | 1 | 2 | 3/2 |
| Ten-thousand-year ko 2 | 2 | 3 | 5/2 |

## Effect on the ko score

Each unit of resistance adds half a pass to the mean pass balance μp in the main game. The effective pass balance is **U = μp + ρ/2**.

In both examples White passes first. Alternating passes give a running balance of −1, 0, −1, 0, … and μp = −1/2.

- Ten-thousand-year ko gives U = −1/2 + 3/4 = **1/4**.
- Ten-thousand-year ko 2 gives U = −1/2 + 5/4 = **3/4**.

The two main games have identical pass streams. The extra unit of resistance in the second position is worth half a pass to Black.

Formal definitions · [§7 Valuation](formal-model.md#7-resource-valuation) · [§10 Adjudication](formal-model.md#10-adjudication)
