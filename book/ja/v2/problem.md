# 1. 問題の入力 · v2

黒番。△ は生存対象、緑の点線は着手範囲。座標は左上が `aa`（横、縦の順）。

<div class="boards">
<figure class="board"><img src="../../src/assets/CAP-001.svg" alt="黒 ab で白を取れる"><figcaption>黒 ab で白を取れる</figcaption></figure>
<figure class="board"><img src="../../src/assets/EXT-001.svg" alt="ab が範囲外なので白は生き"><figcaption>ab が範囲外なので白は生き</figcaption></figure>
</div>

| 入力 | 条件 |
| --- | --- |
| 盤面 | 縦横の大きさと初期配置。すべての連に呼吸点がある。 |
| 攻守 | 一方が攻め A、他方が守り D。 |
| 着手範囲 Q | 石を置ける交点の集合。空集合も、石のある点も可。 |
| 生存対象 G | 守りの連を一つ以上。各連の石を一つずつ指定。 |
| 手番 | A または D。初期のコウ禁は空。 |

守りは一つでも生かせばよい。範囲外の石も取られ得るが、範囲外の呼吸点は埋められない。
