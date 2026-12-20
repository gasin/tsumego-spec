# 2. 盤面規則と終端

## 盤上着手

着手範囲の空点に石を置き、呼吸点がなくなった相手の連を取る。捕獲処理後に、打った石を含む連に呼吸点がなければ、その着手は自殺手として禁止する。上下左右のつながりや呼吸点は、着手範囲の外も含めて盤面全体で調べる。

<div class="boards">
<figure class="board"><img src="../../src/assets/CAP-001.svg" alt="着手前"><figcaption>着手前</figcaption></figure>
<figure class="board"><img src="../../src/assets/CAP-001-1.svg" alt="黒 ab：白 aa を捕獲"><figcaption>黒 ab：白 aa を捕獲</figcaption></figure>
</div>

## コウ禁

石を打った直後、相手が上の盤上着手の規則に従って打つと、直前の一手を打つ前の石配置に戻る点がコウ禁になる。コウ資源が有効なら、コウ材を使ってその点に打てる。パスするとコウ禁が消える。

## 盤面終端

- **死に（Dead）**。初期生存対象がすべて捕獲済み。
- **生き（Alive）**。残っている生存対象のうち、一つでも無条件生なら生きとなる。守りが一切打たず、攻めだけが着手範囲に何手打っても取れない対象を無条件生とする。この確認には盤上着手の規則を使い、コウ禁・資源・繰り返しの裁定は考えない。

<div class="boards">
<figure class="board"><img src="../../src/assets/EXT-001.svg" alt="外部呼吸点 ab は着手範囲外のため埋められない"><figcaption>外部呼吸点 ab は着手範囲外のため埋められない</figcaption></figure>
<figure class="board"><img src="../../src/assets/LIVE-001.svg" alt="二眼"><figcaption>二眼</figcaption></figure>
</div>

無条件生の判定に関する先行研究として Benson 法がある。本規格では、指定された着手範囲の中で判定する。 [Benson (1976), *Life in the Game of Go*](https://webdocs.cs.ualberta.ca/~games/go/seminar/2002/020717/benson.pdf)
