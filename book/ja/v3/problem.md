# 着手範囲

石を置けるのは、あらかじめ指定した着手範囲の中だけである。

**着手範囲の外にある空点に上下左右のいずれかで接していれば、その連は取れない。** この空点は誰も埋められず、呼吸点として残り続ける。生存対象の連にこのような呼吸点が一つでもあれば、その時点で生きと判定する。

どちらも黒番。△ の白 A3 には、呼吸点が A2 に一つだけある。緑の点線が着手範囲を示す。

<div class="boards">
<figure class="board"><img src="../../src/assets/v3-CAP-001.svg" alt="着手範囲は A3 と A2。白 A3 の右に黒 B3 がある。"><figcaption>A2 が範囲内なので、黒 A2 で白を取れる</figcaption></figure>
<figure class="board"><img src="../../src/assets/v3-EXT-001.svg" alt="着手範囲は A3 のみ。白 A3 の右に黒 B3 がある。"><figcaption>A2 が範囲外なので、白はすでに生き</figcaption></figure>
</div>

形式的な定義　[§1 着手範囲 Q と呼吸点](formal-model.md#1-primitives-and-problem) · [§3 盤面終端](formal-model.md#3-board-termination)
