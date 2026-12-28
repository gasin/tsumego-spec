# 2. 盤面規則と終端

## 盤上着手

1. 着手範囲の空点に石を置く。
2. 呼吸点を失った相手の連をすべて取る。
3. 自分の打った石を含む連に呼吸点がなければ自殺手。着手は無効。

連と呼吸点は盤全体で調べる。

<div class="boards">
<figure class="board"><img src="../../src/assets/CAP-001.svg" alt="着手前"><figcaption>着手前</figcaption></figure>
<figure class="board"><img src="../../src/assets/CAP-001-1.svg" alt="黒 ab：白 aa を捕獲"><figcaption>黒 ab：白 aa を捕獲</figcaption></figure>
</div>

## コウ禁

直前の石配置に戻す着手には、コウ材が一つ要る。パスでコウ禁は消える。

| ゲーム | コウ材を使える側 |
| --- | --- |
| 主ゲーム | 双方 |
| [遅延評価](auxiliary.md#delay) | 攻めのみ |
| [捕獲保証](auxiliary.md#kill) | 守りのみ、最初の N 手の間 |

使用できる時期は補助ゲームごとに定める。

## 盤面終端

- **死に**　すべての対象が取られた。同じ点に置き直しても対象は復活しない。
- **生き**　残る対象の一つ以上が無条件生。

無条件生とは、攻めだけが何手続けて打っても取れないこと。コウ禁と再訪は無視する。

<div class="boards">
<figure class="board"><img src="../../src/assets/EXT-001.svg" alt="外部呼吸点 ab は着手範囲外のため埋められない"><figcaption>外部呼吸点 ab は着手範囲外のため埋められない</figcaption></figure>
<figure class="board"><img src="../../src/assets/LIVE-001.svg" alt="二眼"><figcaption>二眼</figcaption></figure>
</div>

参考　[Benson (1976), *Life in the Game of Go*](https://webdocs.cs.ualberta.ca/~games/go/seminar/2002/020717/benson.pdf)
