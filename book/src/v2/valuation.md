# 4. Resource valuation · v2

D maximizes and A minimizes.

<div class="math-display">
\[
\mathrm{Dead}\prec\mathrm{Ko}\prec\mathrm{Alive}
\]
</div>

Compare ko scores at the first unequal field, from the left.

<div class="math-display">
\[
(\mu_p,\ \mu_k)\quad\longrightarrow\quad\rho\quad\longrightarrow\quad(\beta_p,\ \beta_k)
\]
</div>

p denotes passes and k denotes threats. Each stream records only changes to its own balance.

## Mean μ and correction β

Append the repeating lap to the prefix. If the lap has no events for this stream, pad the prefix with zeros.

<div class="math-display">
\[
\begin{aligned}
S_n&amp;=\sum_{i=1}^{n} x_i,&amp;\mu&amp;=\operatorname{avg}(S_n)\\
D_n&amp;=\sum_{i=1}^{n}(S_i-\mu),&amp;\beta&amp;=\operatorname{avg}(D_n)
\end{aligned}
\]
</div>

Here x is the stream, S the running balance and avg the long-run average. In the ten-thousand-year ko the attacker passes first.

<div class="math-display">
\[
\begin{array}{c|rrrr|c}
 n&amp;1&amp;2&amp;3&amp;4&amp;\cdots\\\hline
 x_n&amp;-1&amp;+1&amp;-1&amp;+1&amp;\cdots\\
 S_n&amp;-1&amp;0&amp;-1&amp;0&amp;\cdots\\
 D_n&amp;-\tfrac12&amp;0&amp;-\tfrac12&amp;0&amp;\cdots
\end{array}
\]
</div>

<div class="math-display">
\[
\mu_p=\frac{-1+0}{2}=-\frac12,\quad\beta_p=\frac{-1/2+0}{2}=-\frac14
\]
</div>

## Resistance ρ

For an [auxiliary ko](auxiliary.md), average the two delays. For a ko from a lap with payments, use zero.

White plays first and Black defends in both diagrams. The best move is pass and (μp, μk) = (−1/2, 0).

<div class="boards">
<figure class="board"><img src="../assets/KO-005.svg" alt="ρ = (1 + 2) / 2 = 3/2"><figcaption>ρ = (1 + 2) / 2 = 3/2</figcaption></figure>
<figure class="board"><img src="../assets/KO-006.svg" alt="ρ = (2 + 3) / 2 = 5/2"><figcaption>ρ = (2 + 3) / 2 = 5/2</figcaption></figure>
</div>

**3/2 < 5/2**, so Black prefers the second. [When resistance also ties](examples.md#carpenter)
