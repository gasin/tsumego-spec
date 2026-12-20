# BENT-001 — 隅の曲がり四目

<div class="problem-layout">
  <section aria-labelledby="問題">
    <div class="problem-heading">
      <h2 id="問題"><a class="header" href="#問題">問題</a></h2>
      <span>手番 黒（攻め）</span>
    </div>
    <figure class="board"><img src="../../src/assets/BENT-001.svg" alt="初期盤面"></figure>
  </section>
  <section aria-labelledby="解">
    <h2 id="解"><a class="header" href="#解">解</a></h2>

**最善値** 死に\
**最善初手** 黒 パス

  </section>
</div>

## 初手の比較

| 黒の初手 | 双方が最善を尽くした場合の値 |
|---|---|
| パス（最善） | 死に |
| `ab` | コウ (0, −1/2, 0, −1/4) |
| `da` | 生き |

## 説明

黒が初手に `ab` と打ち、以後双方が最善を尽くすとコウになる。双方がパスして両資源が無効になれば、白がどう応じても黒は対象の連を取れる。

## 最適手順

相互パスを2組重ね、パス資源とコウ資源を順に無効化する。5手目の黒 `ab` に白が `da` と応じる。9手目の黒 `ab` の後、白はコウ資源が無効なので `aa` を取り返せない。ここでは白がパスし、11手目の黒 `ca` で対象の白連が取られる。

<ol class="move-sequence" role="list" data-line="BENT-001">
  <li data-ply="0"><figure class="board"><img src="../../src/assets/BENT-001.svg" alt="0. 初期局面"><figcaption>0. 初期局面</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../../src/assets/BENT-OPT-1.svg" alt="1. 黒 パス"><figcaption>1. 黒 パス</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../../src/assets/BENT-OPT-2.svg" alt="2. 白 パス"><figcaption>2. 白 パス<span>パス資源を無効化</span></figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../../src/assets/BENT-OPT-3.svg" alt="3. 黒 パス"><figcaption>3. 黒 パス</figcaption></figure></li>
  <li data-ply="4"><figure class="board"><img src="../../src/assets/BENT-OPT-4.svg" alt="4. 白 パス"><figcaption>4. 白 パス<span>コウ資源を無効化</span></figcaption></figure></li>
  <li data-ply="5"><figure class="board"><img src="../../src/assets/BENT-OPT-5.svg" alt="5. 黒 ab"><figcaption>5. 黒 ab</figcaption></figure></li>
  <li data-ply="6"><figure class="board"><img src="../../src/assets/BENT-OPT-6.svg" alt="6. 白 da"><figcaption>6. 白 da</figcaption></figure></li>
  <li data-ply="7"><figure class="board"><img src="../../src/assets/BENT-OPT-7.svg" alt="7. 黒 ba"><figcaption>7. 黒 ba</figcaption></figure></li>
  <li data-ply="8"><figure class="board"><img src="../../src/assets/BENT-OPT-8.svg" alt="8. 白 aa"><figcaption>8. 白 aa</figcaption></figure></li>
  <li data-ply="9"><figure class="board"><img src="../../src/assets/BENT-OPT-9.svg" alt="9. 黒 ab"><figcaption>9. 黒 ab</figcaption></figure></li>
  <li data-ply="10"><figure class="board"><img src="../../src/assets/BENT-OPT-10.svg" alt="10. 白 パス"><figcaption>10. 白 パス</figcaption></figure></li>
  <li data-ply="11"><figure class="board"><img src="../../src/assets/BENT-OPT-11.svg" alt="11. 黒 ca"><figcaption>11. 黒 ca<span>死に</span></figcaption></figure></li>
</ol>

## その他の手順

### 直ちに ab に仕掛ける

**手順の帰結** コウ (0, −1/2, 0, −1/4)

黒が初手に `ab` と打つと、両資源が有効なままコウになる。7手目で5手目直後の局面に戻り、パス列は空、コウ材列は `(-+)∞` となる。

<ol class="move-sequence" role="list" data-line="BENT-DIRECT">
  <li data-ply="0"><figure class="board"><img src="../../src/assets/BENT-001.svg" alt="0. 初期局面"><figcaption>0. 初期局面</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../../src/assets/BENT-DIRECT-1.svg" alt="1. 黒 ab"><figcaption>1. 黒 ab</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../../src/assets/BENT-DIRECT-2.svg" alt="2. 白 da"><figcaption>2. 白 da</figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../../src/assets/BENT-DIRECT-3.svg" alt="3. 黒 ba"><figcaption>3. 黒 ba</figcaption></figure></li>
  <li data-ply="4"><figure class="board"><img src="../../src/assets/BENT-DIRECT-4.svg" alt="4. 白 aa"><figcaption>4. 白 aa</figcaption></figure></li>
  <li data-ply="5"><figure class="board"><img src="../../src/assets/BENT-DIRECT-5.svg" alt="5. 黒 ab"><figcaption>5. 黒 ab</figcaption></figure></li>
  <li data-ply="6"><figure class="board"><img src="../../src/assets/BENT-DIRECT-6.svg" alt="6. 白 aa（コウ材付き）"><figcaption>6. 白 aa（コウ材付き）</figcaption></figure></li>
  <li data-ply="7"><figure class="board"><img src="../../src/assets/BENT-DIRECT-7.svg" alt="7. 黒 ab（コウ材付き）"><figcaption>7. 黒 ab（コウ材付き）<span>コウ</span></figcaption></figure></li>
</ol>
