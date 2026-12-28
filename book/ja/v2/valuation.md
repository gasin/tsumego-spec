# 4. 資源評価 · v2

守りは大きい方、攻めは小さい方を選ぶ。

<div class="math-display">
\[
\mathrm{Dead}\prec\mathrm{Ko}\prec\mathrm{Alive}
\]
</div>

コウ同士は左から比較し、最初に差がついた成分で決める。

<div class="math-display">
\[
(\mu_p,\ \mu_k)\quad\longrightarrow\quad\rho\quad\longrightarrow\quad(\beta_p,\ \beta_k)
\]
</div>

p はパス、k はコウ材。各列にはその資源の増減だけを記録する。

## 長期平均 μ と一次補正 β

接頭部に循環部を繰り返しつなぐ。循環部が空の資源列は末尾を 0 で補う。

<div class="math-display">
\[
\begin{aligned}
S_n&amp;=\sum_{i=1}^{n} x_i,&amp;\mu&amp;=\operatorname{avg}(S_n)\\
D_n&amp;=\sum_{i=1}^{n}(S_i-\mu),&amp;\beta&amp;=\operatorname{avg}(D_n)
\end{aligned}
\]
</div>

x は資源の増減、S は累積差、avg は長期平均。万年コウのパス列では、攻めが先にパスする。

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

## 抵抗力 ρ

[補助ゲーム](auxiliary.md)でコウなら両手番の δ の平均。コウ材を使う一周でコウなら 0。

両図とも白番、黒が守り。最善手はパス、(μp, μk) = (−1/2, 0)。

<div class="boards">
<figure class="board"><img src="../../src/assets/KO-005.svg" alt="ρ = (1 + 2) / 2 = 3/2"><figcaption>ρ = (1 + 2) / 2 = 3/2</figcaption></figure>
<figure class="board"><img src="../../src/assets/KO-006.svg" alt="ρ = (2 + 3) / 2 = 5/2"><figcaption>ρ = (2 + 3) / 2 = 5/2</figcaption></figure>
</div>

**3/2 ＜ 5/2** なので黒には後者が有利。 [ρ も同じ場合の比較](examples.md#carpenter)
