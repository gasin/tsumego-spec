# 3. 着手と繰り返しの裁定 · v2

**盤面終端 → 再訪 → 着手** の順で判定する。盤上着手でもパスでも手番は交代する。

## 再訪の条件

次の四つがすべて一致した最初の再訪で主ゲームを終える。

<div class="math-display">
\[
c=(b,t,K,R)
\]
</div>

`b` 石の配置　`t` 手番　`K` コウ禁　`R` 残存対象

## 本コウ　パスでコウ禁が消える

<div class="boards">
<figure class="board"><img src="../../src/assets/KO-001.svg" alt="白番　初期局面"><figcaption>白番　初期局面</figcaption></figure>
<figure class="board"><img src="../../src/assets/KO-001-1.svg" alt="白 ba"><figcaption>白 ba</figcaption></figure>
<figure class="board"><img src="../../src/assets/KO-001-2.svg" alt="黒 ca　K はコウ禁"><figcaption>黒 ca　K はコウ禁</figcaption></figure>
</div>

| 直前の手 | 次の手番 | コウ禁 | 局面 |
| --- | --- | --- | --- |
| 黒 ca | 白 | ba | ① |
| 白パス | 黒 | なし | ② |
| 黒パス | 白 | なし | ③ ≠ ① |
| 白パス | 黒 | なし | ② に再訪 |

② までが**接頭部**、② → ③ → ② が**循環部**。

## 一周の収支

守りに有利な向きを正とする。

<div class="math-display">
\[
\begin{aligned}
\Delta_p&amp;=P_D-P_A\\
\Delta_k&amp;=T_A-T_D
\end{aligned}
\]
</div>

P はパスの回数、T はコウ材の使用回数。添字 A は攻め、D は守り。

## 裁定

上から順に、最初に当てはまる行を使う。

| 条件 | 裁定 |
| --- | --- |
| Δp ≠ 0 | 正なら生き、負なら死に |
| Δk ≠ 0 | 正なら生き、負なら死に |
| コウ材を使った | コウ（ρ = 0） |
| パスがあった | [補助ゲーム](auxiliary.md)へ |
| それ以外 | 生き |

収支は循環部だけで求める。[コウの評価](valuation.md)には接頭部も使う。
