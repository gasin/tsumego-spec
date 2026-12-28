# 補助ゲームと遅延評価 · v2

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

**攻めだけ**がコウ材を使える。パス可。再訪しても読み続ける。

| 手順の結果 | 値 g |
| --- | ---: |
| コウ材なしで取る | 0 |
| コウ材を使って取る | 1 + 初回使用前の守りのパス数 |
| 生き、または無限に続く | +∞ |

局面 x からの最善値を δ(x) とする。攻めは g を最小に、守りは最大にする。

<div class="math-display">
\[
\delta(x)=\min_{\sigma_A}\sup_{\sigma_D} g(\lambda_x^{\Pi_A}(\sigma_A,\sigma_D))
\]
</div>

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

④ は③の後なので数えない。[他の応手との比較](examples.md#mannen)

## 守り番 d での裁定

| δ(d) | 裁定 |
| --- | --- |
| +∞ | 生き |
| 正の有限値 | コウ |
| 0 | 脱出できればコウ、できなければ死に |

**脱出判定**　今度は守りだけがコウ材を使える。守りが有限手で δ ≠ 0 の局面に必ず移れるなら脱出成功。各局面の δ は上の定義のまま使う。

## コウの場合の抵抗力 ρ

<div class="math-display">
\[
\rho=\frac{\delta(a)+\delta(d)}2
\]
</div>

万年コウの図では **ρ = (1 + 2) / 2 = 3/2**。補助ゲームの着手は主ゲームの資源列に加えない。
