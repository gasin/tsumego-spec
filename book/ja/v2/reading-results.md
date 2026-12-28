# 評価値の読み方

**攻めがパス → 守りもパス。** 三図ともこの二手が最善手順の一つ。

<div class="case">
<figure class="board"><img src="../../src/assets/SEKI-001.svg" alt="セキ · 黒が攻め"></figure>
<div>
<h3><a href="examples/seki.md">セキ　生き</a></h3>
<p>黒にだけコウ材があっても、黒は白を取り切れない。</p>
</div>
</div>

<div class="case">
<figure class="board"><img src="../../src/assets/BENT-001.svg" alt="隅の曲がり四目 · 黒が攻め"></figure>
<div>
<h3><a href="examples/bent.md">隅の曲がり四目　死に</a></h3>
<p>黒はコウ材なしで白を取れる。白にだけコウ材を与えても、白はこの条件を崩せない。</p>
</div>
</div>

<div class="case">
<figure class="board"><img src="../../src/assets/KO-005.svg" alt="万年コウ · 白が攻め"></figure>
<div>
<h3><a href="examples/mannen.md">万年コウ　コウ</a></h3>
<p>白は黒を取れる。ただし黒が最善を尽くすと、白にコウ材が要る。</p>
</div>
</div>

## 万年コウの評価

**Ko (−1/2, 0, 3/2, −1/4, 0)**

| 順 | 成分 | 値 | 根拠 |
| ---: | --- | ---: | --- |
| 1 | μp | −1/2 | パスの累積差は −1, 0 の繰り返し |
| 2 | μk | 0 | コウ材の使用なし |
| 3 | ρ | 3/2 | 白番と黒番の平均 (1 + 2) / 2 |
| 4 | βp | −1/4 | パスの先後による補正 |
| 5 | βk | 0 | コウ材の補正なし |

μ と β は実際の二手から、ρ は[その後の仮定の読み](auxiliary.md#mannen)から求める。
