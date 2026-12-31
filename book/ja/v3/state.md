# 初回再訪

**石の配置、手番、コウ禁、残存対象**の四つがすべて同じなら、同じ局面とみなす。主ゲームでは、過去の局面に初めて戻った時点で打ち切る。これを**初回再訪**という。

## コウ禁が違う場合

本コウの図で、白 B4、黒 C4 の後に双方がパスする手順を考える。

<div class="boards">
<figure class="board"><img src="../../src/assets/v3-KO-001.svg" alt="白番　初期局面"><figcaption>白番　初期局面</figcaption></figure>
<figure class="board"><img src="../../src/assets/v3-KO-001-1.svg" alt="白 B4"><figcaption>白 B4</figcaption></figure>
<figure class="board"><img src="../../src/assets/v3-KO-001-2.svg" alt="黒 C4　K はコウ禁"><figcaption>黒 C4　K はコウ禁</figcaption></figure>
</div>

黒 C4 の直後、白がすぐ B4 に取り返すにはコウ材が一つ要る。白がパスするとこのコウ禁は消え、黒もパスすると、今度は白がコウ材を使わずに B4 に打てる。

| 直前の手 | 次の手番 | コウ禁 | 局面 |
| --- | --- | --- | --- |
| 黒 C4 | 白 | B4 | ① |
| 白パス | 黒 | なし | ② |
| 黒パス | 白 | なし | ③ ≠ ① |
| 白パス | 黒 | なし | ② に再訪 |

① と ③ は石の配置も手番も同じだが、コウ禁が違う。白がもう一度パスして、初めて ② に戻る。

## 接頭部と循環部

最初の白パスまでが**接頭部**。② → ③ → ② の黒パス、白パスが**循環部**になる。白は合計 2 回パスしたが、一周に限れば双方 1 回ずつなのでパス差は 0。コウ材も使っていない。

この場合は[万年判定](auxiliary.md)に進む。守り番の δ が +∞ となり、黒は生きる。[本コウの最善手順](examples.md#ko/main/3)では、白は最初のパスの代わりにコウ材を使い、B4 に取り返す。

形式的な定義　[§4 局面と合法手](formal-model.md#4-configuration-and-legal-moves) · [§5 資源と履歴](formal-model.md#5-resources-and-history) · [§6 初回再訪](formal-model.md#6-first-revisit) · [§10 裁定と抵抗力](formal-model.md#10-adjudication)
