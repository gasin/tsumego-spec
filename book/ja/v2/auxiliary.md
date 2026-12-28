# 万年判定

<a id="補助ゲームと遅延評価"></a>

**適用条件**　一周で双方が同じ回数パスし（各1回以上）、コウ材を使わなかった場合。

## 二つの開始局面

補助ゲームは、再訪局面とそこから一度パスした局面のそれぞれから始める。

| 開始局面 | 万年コウの例 | 遅延評価 |
| --- | --- | --- |
| a（攻め番） | 白番 | 攻め番δ = δ(a) |
| d（守り番） | 黒番 | 守り番δ = δ(d) |

パス後の局面だけコウ禁を消す。両方とも履歴は空。局面を作るパスは数えない。

<a id="delay"></a>

## 遅延評価 δ

**攻めだけ**がコウ材を使える。再訪しても読み続ける。

| 手順の結果 | 値 |
| --- | --- |
| コウ材なしで取る | 0 |
| コウ材を使って取る | 1 ＋ 初めて使う前の守りのパス数 |
| 守りが生きる、または対局が無限に続く | +∞ |

攻めはこの値を小さく、守りは大きくしようとする。双方が最善を尽くしたときの値が δ である。

<a id="mannen"></a>

## 万年コウ　白が攻め、黒が守り

赤丸は直前の手、K はコウ禁。③ で白がコウ材を使う。

<div class="line-diagrams">
<figure class="board"><img src="../../src/assets/v2-mannen-0.svg" alt="開始　白番"><figcaption>開始　白番</figcaption></figure>
<figure class="board"><img src="../../src/assets/v2-mannen-1.svg" alt="① 白 da"><figcaption>① 白 da</figcaption></figure>
<figure class="board"><img src="../../src/assets/v2-mannen-2.svg" alt="② 黒 ba"><figcaption>② 黒 ba</figcaption></figure>
<figure class="board"><img src="../../src/assets/v2-mannen-3.svg" alt="③ 白 aa・コウ材使用"><figcaption>③ 白 aa・コウ材使用</figcaption></figure>
<figure class="board"><img src="../../src/assets/v2-mannen-4.svg" alt="④ 黒パス"><figcaption>④ 黒パス</figcaption></figure>
<figure class="board"><img src="../../src/assets/v2-mannen-5.svg" alt="⑤ 白 db・捕獲"><figcaption>⑤ 白 db・捕獲</figcaption></figure>
</div>

| 開始 | ③ 前のパス | 遅延評価 |
| --- | ---: | ---: |
| 白番 a | 0 回 | 1 + 0 = 1 |
| 黒番 d → パス | 1 回 | 1 + 1 = 2 |

④ は③の後なので数えない。[他の応手との比較](examples/mannen.md)

## 捕獲保証 Kill {#kill}

今度は**守りだけ**がコウ材を使える。守りのコウ材は、使わずに待っていてもいずれ尽きる。いつ尽きても攻めが必ず取れるなら、Kill が成り立つ。

[隅の曲がり四目](examples/bent.md)では、黒は白のコウ材が尽きるまで待ってから仕掛けられる。

<a id="守り番-d-での裁定"></a>

## 生き・死に・コウの判定

| 守り番δ | 裁定 |
| --- | --- |
| +∞ | 生き |
| 正の有限値 | コウ |
| 0 | Kill(d) が成り立てば死に、それ以外はコウ |

## コウの場合の抵抗力 ρ

<div class="math-display">
\[
\rho=\frac{\delta(a)+\delta(d)}2
\]
</div>

万年コウの図では **ρ = (1 + 2) / 2 = 3/2**。補助ゲームの着手は主ゲームの資源列に加えない。
