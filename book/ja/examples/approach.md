# KO-003 — 一手ヨセコウ

<div class="problem-layout">
  <section aria-labelledby="問題">
    <div class="problem-heading">
      <h2 id="問題"><a class="header" href="#問題">問題</a></h2>
      <span>手番 白（攻め）</span>
    </div>
    <figure class="board"><img src="../../src/assets/KO-003.svg" alt="初期盤面"></figure>
  </section>
  <section aria-labelledby="解">
    <h2 id="解"><a class="header" href="#解">解</a></h2>

**最善値** コウ (1, 1/2, 0, 1/4)\
**最善初手** 白 `ab`

  </section>
</div>

## 初手の比較

| 白の初手 | 双方が最善を尽くした場合の値 |
|---|---|
| `ab`（最善） | コウ (1, 1/2, 0, 1/4) |
| `ca`、`da`、パス | 生き |

## 説明

白が初手に `ab` と打ち、以後双方が最善を尽くすとコウになる。ほかの初手では黒が生きを得る。

## 最適手順

黒が2手目にパスし、白が `ca` にヨセる。6手目で4手目直後の局面に戻り、一周の資源差は (0, 0) になる。パス列は黒のパス一回による有限列 `+`、コウ材列は `(+-)∞` となる。

<ol class="move-sequence" role="list" data-line="KO-003">
  <li data-ply="0"><figure class="board"><img src="../../src/assets/KO-003.svg" alt="0. 初期局面"><figcaption>0. 初期局面</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../../src/assets/KO-003-optimal-1.svg" alt="1. 白 ab"><figcaption>1. 白 ab</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../../src/assets/KO-003-optimal-2.svg" alt="2. 黒 パス"><figcaption>2. 黒 パス</figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../../src/assets/KO-003-optimal-3.svg" alt="3. 白 ca"><figcaption>3. 白 ca</figcaption></figure></li>
  <li data-ply="4"><figure class="board"><img src="../../src/assets/KO-003-optimal-4.svg" alt="4. 黒 aa"><figcaption>4. 黒 aa</figcaption></figure></li>
  <li data-ply="5"><figure class="board"><img src="../../src/assets/KO-003-optimal-5.svg" alt="5. 白 ab（コウ材付き）"><figcaption>5. 白 ab（コウ材付き）</figcaption></figure></li>
  <li data-ply="6"><figure class="board"><img src="../../src/assets/KO-003-optimal-6.svg" alt="6. 黒 aa（コウ材付き）"><figcaption>6. 黒 aa（コウ材付き）<span>コウ</span></figcaption></figure></li>
</ol>

## その他の手順

### 黒がパスせず直ちに取り返す（APP-A）

**手順の帰結** コウ (0, −1/2, 0, −1/4)

黒が2手目に `aa` を取り返すと、白が `ab` を取り返して1手目直後の局面に戻る。黒が先にコウ材を使うため、コウ材の長期平均は −1/2 になる。

<ol class="move-sequence" role="list" data-line="APP-A">
  <li data-ply="0"><figure class="board"><img src="../../src/assets/KO-003.svg" alt="0. 初期局面"><figcaption>0. 初期局面</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../../src/assets/APP-A-1.svg" alt="1. 白 ab"><figcaption>1. 白 ab</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../../src/assets/APP-A-2.svg" alt="2. 黒 aa（コウ材付き）"><figcaption>2. 黒 aa（コウ材付き）</figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../../src/assets/APP-A-3.svg" alt="3. 白 ab（コウ材付き）"><figcaption>3. 白 ab（コウ材付き）<span>コウ</span></figcaption></figure></li>
</ol>
