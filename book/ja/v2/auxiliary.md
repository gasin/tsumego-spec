# 補助ゲームと遅延評価

**適用条件**　パスあり、コウ材の使用なし、双方のパス数が同じ。

## 二つの開始局面

再訪局面と、そこから一度パスした局面を使う。

| 記号 | 手番 | 万年コウの例 |
| --- | --- | --- |
| a | 攻め | 白番 |
| d | 守り | 黒番 |

パス後の局面だけコウ禁を消す。両方とも履歴は空。局面を作るパスは数えない。

<a id="delay"></a>

## 遅延評価 δ

**攻めだけ**がコウ材を使える。守りのパスが k 回に達する前に初めて使えば、その後は何度でも使える。コウ材なしで取ってもよい。再訪しても読み続ける。

δ は、攻めがどの応手にも勝てる最小の k である。

| δ | 意味 |
| --- | --- |
| 0 | コウ材なしで取れる |
| 1 | コウ材が必要な手順でも、守りが一度もパスしないうちに初回使用が間に合う |
| +∞ | どの k でも捕獲を保証できない |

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

今度は**守りだけ**が最初の N 手の間コウ材を使える。双方のパスも 1 手と数える。どんな有限の N に対しても攻めが取れるとき、Kill が成り立つ。捕獲は期限後でもよい。

[隅の曲がり四目](examples/bent.md)では、攻めは期限が切れるまで仕掛けずに待てる。

## 守り番 d での裁定

| δ(d) | 裁定 |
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
