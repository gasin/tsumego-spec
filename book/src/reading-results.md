# Guide to game values

Black attacks and White defends in every diagram on this page. A triangle marks the target white string. Coordinates start at `aa` in the upper left. The first letter increases to the right and the second downwards.

The value of a first move assumes optimal play by both sides thereafter. White maximizes the value and Black minimizes it. The order is **Dead < Ko < Alive**. For ko, the table shows only the two long-run means **(μ pass, μ ko)**.

| Position | Game value | Decisive feature |
|---|---|---|
| [Seki](#seki) | Alive | Both sides can wait after both resources are disabled. |
| [Direct ko, defender captures first](#defender-captures-first) | Ko (0, 1/2) | Black spends the first threat. |
| [Direct ko, attacker captures first](#attacker-captures-first) | Ko (0, −1/2) | White spends the first threat. |
| [One-step approach ko](#one-step-approach-ko) | Ko (1, 1/2) | White gains one extra pass. |
| [Ten-thousand-year ko, White to move](#white-to-move) | Ko (1/2, 1/2) | The repeating pass sequence starts with White. |
| [Ten-thousand-year ko, Black to move](#black-to-move) | Ko (−1/2, 1/2) | The repeating pass sequence starts with Black. |
| [Bent four in the corner](#bent-four-in-the-corner) | Dead | Black can force capture by waiting. |

## Life and death

Capture of all targets gives **Dead**. A single surviving target that cannot be captured even by consecutive attacking moves gives **Alive**. Otherwise, a repeated configuration triggers [cycle adjudication](spec/state.md). Equality of the stone arrangements alone is insufficient.

### Seki

<figure class="board"><img src="assets/SEKI-001.svg" alt="Each string has one eye and shares the liberty bc"><figcaption>Black to move</figcaption></figure>

**Alive.** The first player to fill the shared liberty `bc` allows the opponent to capture that player’s string. In the [six-pass line](examples/seki.md), move 2 disables the pass resource and move 4 disables the ko resource. At move 6 the configuration repeats with both resources disabled and no change in either balance.

### Bent four in the corner

<figure class="board"><img src="assets/BENT-001.svg" alt="White target in the upper left corner"><figcaption>Black to move</figcaption></figure>

**Dead.** Black’s optimal first move is a pass. Four consecutive passes disable both resources. Black can then force capture. In the [illustrated line](examples/bent.md), White answers Black `ab` with `da`, and Black captures at `ca` on move 11.

## Comparison of ko values

A positive balance favors White and a negative balance favors Black. A pass benefits the player who passes. Spending a ko threat benefits the opponent in the resource accounting.

In these examples, a mean of 1 represents a persistent one-move advantage. A mean of 1/2 arises when White leads by one for half of each cycle. The signs reverse for a Black advantage. The pass mean takes precedence over the ko mean. If both tie, the [first-order corrections](spec/valuation.md) apply in the same order.

### Direct ko

#### Defender captures first

<figure class="board"><img src="assets/guide-ko.svg" alt="Direct ko with ca empty"><figcaption>Black to move</figcaption></figure>

**Ko (0, 1/2).** Neither player passes. Black spends the first threat, giving White the initial advantage in each cycle. The [direct ko example](examples/ko.md) shows the same line with colors reversed.

#### Attacker captures first

<figure class="board"><img src="assets/guide-ko-other-turn.svg" alt="Direct ko with an additional white stone at ca"><figcaption>Black to move</figcaption></figure>

**Ko (0, −1/2).** The pass mean remains zero. White spends the first threat, giving Black the initial advantage.

### One-step approach ko

<figure class="board"><img src="assets/guide-approach.svg" alt="Ko requiring one approach move"><figcaption>Black to move</figcaption></figure>

**Ko (1, 1/2).** White passes once more than Black. The resulting pass balance remains at 1. Black also spends the first threat. The [approach ko example](examples/approach.md) uses the opposite colors.

### Ten-thousand-year ko

#### White to move

<figure class="board"><img src="assets/guide-mannen.svg" alt="Ten-thousand-year ko with White defending"><figcaption>White to move</figcaption></figure>

**Ko (1/2, 1/2).** White passes, then Black passes. The pass resource is disabled with White leading in the repeating sequence. Black subsequently spends the first threat. Both means favor White.

#### Black to move

<figure class="board"><img src="assets/guide-mannen.svg" alt="Same position with Black attacking first"><figcaption>Black to move</figcaption></figure>

**Ko (−1/2, 1/2).** Black passes, then White passes. The pass resource is disabled with Black leading. Black subsequently spends the first threat. The pass mean favors Black and the ko mean favors White. The [corresponding example](examples/mannen.md) reverses the colors.

## Ordering from White’s perspective

In decreasing order of value to the defender, the positions are

1. Seki
2. One-step approach ko
3. Ten-thousand-year ko, White to move
4. Direct ko, defender captures first
5. Direct ko, attacker captures first
6. Ten-thousand-year ko, Black to move
7. Bent four in the corner
