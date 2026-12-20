# SEKI-001 — 一眼ずつのセキ

<div class="problem-layout">
  <section aria-labelledby="問題">
    <div class="problem-heading">
      <h2 id="問題"><a class="header" href="#問題">問題</a></h2>
      <span>手番 黒（攻め）</span>
    </div>
    <figure class="board"><img src="../../src/assets/SEKI-001.svg" alt="初期盤面"></figure>
  </section>
  <section aria-labelledby="解">
    <h2 id="解"><a class="header" href="#解">解</a></h2>

**最善値** 生き\
**最善初手** 黒 `aa`、`bc`、パス

  </section>
</div>

## 説明

合法な初手は黒 `aa`、`bc`、パスの3つで、どれも白は生きる。共有点 `bc` に先に打った側の連は、相手に取られる。

## 最適手順

双方がパスする手順を示す。2手目でパス資源、4手目でコウ資源が無効になる。もう一組パスすると、6手目で資源のやり取りがないまま同じ局面に戻り、生きと裁定する。

<ol class="move-sequence" role="list" data-line="SEKI-001">
  <li data-ply="0"><figure class="board"><img src="../../src/assets/SEKI-001.svg" alt="0. 初期局面"><figcaption>0. 初期局面</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../../src/assets/SEKI-001-1.svg" alt="1. 黒 パス"><figcaption>1. 黒 パス</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../../src/assets/SEKI-001-2.svg" alt="2. 白 パス"><figcaption>2. 白 パス<span>パス資源を無効化</span></figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../../src/assets/SEKI-001-3.svg" alt="3. 黒 パス"><figcaption>3. 黒 パス</figcaption></figure></li>
  <li data-ply="4"><figure class="board"><img src="../../src/assets/SEKI-001-4.svg" alt="4. 白 パス"><figcaption>4. 白 パス<span>コウ資源を無効化</span></figcaption></figure></li>
  <li data-ply="5"><figure class="board"><img src="../../src/assets/SEKI-001-5.svg" alt="5. 黒 パス"><figcaption>5. 黒 パス</figcaption></figure></li>
  <li data-ply="6"><figure class="board"><img src="../../src/assets/SEKI-001-6.svg" alt="6. 白 パス"><figcaption>6. 白 パス<span>生き</span></figcaption></figure></li>
</ol>
