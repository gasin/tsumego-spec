# 終端判定

主ゲームでは、まず盤面と残っている生存対象を見て、死活が確定したかを調べる。これを**盤面終端**の判定という。

- **死に**　生存対象がすべて取られた。
- **生き**　残っている生存対象のうち、一つでも無条件生になった。

どちらにも当てはまらなければ、[初回再訪](state.md)かどうかを調べる。再訪なら一周の手順から裁定し、再訪でなければ次の手に進む。

## 最後の対象が取られたとき

[着手範囲](problem.md)の例で、白 A3 だけを生存対象とする。黒が A2 に打てる図では、白は次の一手で取れるが、まだ盤上に残っている。**死にが確定するのは黒が実際に取った時点**である。

<div class="boards">
<figure class="board"><img src="../../src/assets/v3-CAP-001.svg" alt="白 A3 の最後の呼吸点は A2"><figcaption>黒番。盤面だけでは未確定</figcaption></figure>
<figure class="board"><img src="../../src/assets/v3-CAP-001-1.svg" alt="黒が A2 に打って白 A3 を取った"><figcaption>黒 A2。生存対象がなくなり死に</figcaption></figure>
</div>

## 無条件生

守りが一手も打たず、攻めだけが何手続けて打っても取れない連は**無条件生**である。この判定ではコウ禁を無視し、着手範囲と捕獲・自殺手の規則に従う。

<div class="boards">
<figure class="board"><img src="../../src/assets/v3-LIVE-001.svg" alt="一つにつながった白石が C5 と E5 を別々に囲んでいる"><figcaption>白は C5 と E5 に二眼があり、すでに生き</figcaption></figure>
</div>

黒が白の外側の呼吸点をすべて埋めたとする。黒が C5 に打とうとしても、白にはまだ E5 が残る。白を取れず、C5 の黒石に呼吸点がないので自殺手になる。先に E5 に打っても同じで、黒はどちらの眼にも打てない。

形式的な定義　[§2 盤上着手](formal-model.md#2-board-rules) · [§3 盤面終端](formal-model.md#3-board-termination) · [§11 解](formal-model.md#11-solution)
