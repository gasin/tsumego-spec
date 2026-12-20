# KO-002 — 二段コウ

<div class="problem-layout">
  <section aria-labelledby="問題">
    <div class="problem-heading">
      <h2 id="問題"><a class="header" href="#問題">問題</a></h2>
      <span>手番 黒（守り）</span>
    </div>
    <figure class="board"><img src="../../src/assets/KO-002.svg" alt="初期盤面"></figure>
  </section>
  <section aria-labelledby="解">
    <h2 id="解"><a class="header" href="#解">解</a></h2>

**最善値** コウ (1/2, 1/2, 1/4, 1/4)\
**最善初手** 黒 `aa`

  </section>
</div>

## 初手の比較

| 黒の初手 | 双方が最善を尽くした場合の値 | 図で見る変化とその帰結 |
|---|---|---|
| `aa`（最善） | コウ (1/2, 1/2, 1/4, 1/4) | [黒が一段目を取り返す](#黒が一段目を取り返す)　コウ (0, 1/2, 0, 1/4)<br>[白が二段目を取り返す](#白が二段目を取り返す)　コウ (1, 1/2, 0, 1/4) |
| `cb`、`da` | 死に | — |
| パス | 死に | [黒が初手にパスする](#黒が初手にパスする)　死に |

## 説明

本コウの周期は同じ場所での取り返しで閉じる。黒が初手に `aa` と打ち、以後双方が最善を尽くすと二段コウになる。図の手順では、黒のパスを挟んで一段目から二段目に移り、白のパスで初期局面に戻る。双方のパスと二つのコウを含むこの一周で、コウの値が決まる。

## 最適手順

黒が3手目にパスし、白が `cb` に打って別のコウを始める。黒が `bb` をコウ材付きで取り返し、白が6手目にパスすると初期局面に戻る。一周の資源差はパスもコウ材もゼロで、どちらの資源列も `(+-)∞` となる。

<ol class="move-sequence" role="list" data-line="KO-002">
  <li data-ply="0"><figure class="board"><img src="../../src/assets/KO-002.svg" alt="0. 初期局面"><figcaption>0. 初期局面</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../../src/assets/TWO-B-1.svg" alt="1. 黒 aa"><figcaption>1. 黒 aa</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../../src/assets/TWO-B-2.svg" alt="2. 白 ba（コウ材付き）"><figcaption>2. 白 ba（コウ材付き）</figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../../src/assets/TWO-B-3.svg" alt="3. 黒 パス"><figcaption>3. 黒 パス</figcaption></figure></li>
  <li data-ply="4"><figure class="board"><img src="../../src/assets/TWO-B-4.svg" alt="4. 白 cb"><figcaption>4. 白 cb</figcaption></figure></li>
  <li data-ply="5"><figure class="board"><img src="../../src/assets/TWO-B-5.svg" alt="5. 黒 bb（コウ材付き）"><figcaption>5. 黒 bb（コウ材付き）</figcaption></figure></li>
  <li data-ply="6"><figure class="board"><img src="../../src/assets/TWO-B-6.svg" alt="6. 白 パス"><figcaption>6. 白 パス<span>コウ</span></figcaption></figure></li>
</ol>

## その他の手順

### 黒が初手にパスする

**手順の帰結** 死に

黒が初手にパスすると、白は `cb` で死にを保証できる。この手順では4手目の白パスで初期局面に戻る。パスの差は釣り合うが、黒だけがコウ材を一つ失うため、対象の黒連が盤上に残っていても死にと裁定する。

<ol class="move-sequence" role="list" data-line="TWO-PASS">
  <li data-ply="0"><figure class="board"><img src="../../src/assets/KO-002.svg" alt="0. 初期局面"><figcaption>0. 初期局面</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../../src/assets/TWO-PASS-1.svg" alt="1. 黒 パス"><figcaption>1. 黒 パス</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../../src/assets/TWO-PASS-2.svg" alt="2. 白 cb"><figcaption>2. 白 cb</figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../../src/assets/TWO-PASS-3.svg" alt="3. 黒 bb（コウ材付き）"><figcaption>3. 黒 bb（コウ材付き）</figcaption></figure></li>
  <li data-ply="4"><figure class="board"><img src="../../src/assets/TWO-PASS-4.svg" alt="4. 白 パス"><figcaption>4. 白 パス<span>死に</span></figcaption></figure></li>
</ol>

### 黒が一段目を取り返す

**手順の帰結** コウ (0, 1/2, 0, 1/4)

黒が3手目に `aa` を取り返すと、1手目直後の局面に戻る。周期にパスがなく、初手からのパス資源の評価は 0 になる。

<ol class="move-sequence" role="list" data-line="TWO-A">
  <li data-ply="0"><figure class="board"><img src="../../src/assets/KO-002.svg" alt="0. 初期局面"><figcaption>0. 初期局面</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../../src/assets/TWO-A-1.svg" alt="1. 黒 aa"><figcaption>1. 黒 aa</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../../src/assets/TWO-A-2.svg" alt="2. 白 ba（コウ材付き）"><figcaption>2. 白 ba（コウ材付き）</figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../../src/assets/TWO-A-3.svg" alt="3. 黒 aa（コウ材付き）"><figcaption>3. 黒 aa（コウ材付き）<span>コウ</span></figcaption></figure></li>
</ol>

### 白が二段目を取り返す

**手順の帰結** コウ (1, 1/2, 0, 1/4)

白が6手目に `cb` を取り返すと、4手目直後の局面に戻る。周期内の取り返しにパスはなく、それまでに黒が3手目でパスした分が残る。

<ol class="move-sequence" role="list" data-line="TWO-C">
  <li data-ply="0"><figure class="board"><img src="../../src/assets/KO-002.svg" alt="0. 初期局面"><figcaption>0. 初期局面</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../../src/assets/TWO-C-1.svg" alt="1. 黒 aa"><figcaption>1. 黒 aa</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../../src/assets/TWO-C-2.svg" alt="2. 白 ba（コウ材付き）"><figcaption>2. 白 ba（コウ材付き）</figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../../src/assets/TWO-C-3.svg" alt="3. 黒 パス"><figcaption>3. 黒 パス</figcaption></figure></li>
  <li data-ply="4"><figure class="board"><img src="../../src/assets/TWO-C-4.svg" alt="4. 白 cb"><figcaption>4. 白 cb</figcaption></figure></li>
  <li data-ply="5"><figure class="board"><img src="../../src/assets/TWO-C-5.svg" alt="5. 黒 bb（コウ材付き）"><figcaption>5. 黒 bb（コウ材付き）</figcaption></figure></li>
  <li data-ply="6"><figure class="board"><img src="../../src/assets/TWO-C-6.svg" alt="6. 白 cb（コウ材付き）"><figcaption>6. 白 cb（コウ材付き）<span>コウ</span></figcaption></figure></li>
</ol>
