# 評価値の読み方

攻めがパスし、守りもパスするとどうなるか。三図とも[万年判定](auxiliary.md)に進む。三図目では攻めが先に仕掛ける方が有利になる。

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
<p>黒は白のコウ材が尽きるまで待てる。白が先に仕掛けても黒は取れる。</p>
</div>
</div>

<div class="case">
<figure class="board"><img src="../../src/assets/KO-005.svg" alt="万年コウ · 白が攻め"></figure>
<div>
<h3><a href="examples/mannen.md">万年コウ　コウ</a></h3>
<p>白は黒を取れる。ただし黒が最善を尽くすと、白にコウ材が要る。</p>
</div>
</div>

## 万年コウで白は仕掛けるべきか

**最善値は Ko (0, 1/2)**。攻めの白は小さい方を選ぶ。

| 白の初手 | μp | ρ | U | μk |
| --- | ---: | ---: | ---: | ---: |
| D9 または D8 | 0 | 0 | 0 | 1/2 |
| パス | −1/2 | 3/2 | 1/4 | 0 |

白がパスすれば先に盤外へ打てる。ただし黒がパスを返すと、[万年判定](auxiliary.md#mannen)で遅延が 1 と 2 になる。白の先行分 −1/2 に黒の抵抗力の半分 3/4 を加えると U = 1/4。白がすぐ本コウにすれば U = 0 で済む。第一項で決まるのでコウ材の差は使わない。
