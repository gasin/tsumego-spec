# Direct ko

<div class="case">
<figure class="board"><img src="../../assets/KO-001.svg" alt="White to attack"><figcaption>White to attack</figcaption></figure>
<div>
<p><strong>Ko (0, 1/2, 0, 0, 1/4)</strong></p>
<p>Optimal first move · ba</p>
<p><a href="https://golver.pages.dev/solver/?lang=en&amp;example=ko">Open in Golver</a></p>
</div>
</div>

## Optimal line

<div class="line-diagrams" data-line="KO-001" data-game="main">
<figure class="board"><img src="../../assets/KO-001-1.svg" alt="1. White ba"><figcaption>1. White ba</figcaption></figure>
<figure class="board"><img src="../../assets/KO-001-2.svg" alt="2. Black ca"><figcaption>2. Black ca</figcaption></figure>
<figure class="board"><img src="../../assets/KO-001-3.svg" alt="3. White ba · threat"><figcaption>3. White ba · threat</figcaption></figure>
<figure class="board"><img src="../../assets/KO-001-4.svg" alt="4. Black ca · threat"><figcaption>4. Black ca · threat</figcaption></figure>
</div>

White `ba` and Black `ca` restore the stones, but now `ba` is banned. This is a different configuration from the start.

White spends a threat on move 3 and Black on move 4. The stones and ban now match the position after move 2.

## Calculation

The lap consists of moves 3 and 4. From Black’s perspective, White’s payment adds 1 and Black’s subtracts 1.

- The running threat balance is **1, 0, 1, 0, …**. Its mean μk is 1/2 and its correction βk is 1/4.
- No one passes, so μp = βp = 0. The lap includes payments, so ρ = 0.

## First moves

| First move | Value |
| --- | --- |
| **ba** | Ko (0, 1/2, 0, 0, 1/4) |
| ca, Pass | Alive |

[All examples](../examples.md) · [Resource valuation](../valuation.md)
