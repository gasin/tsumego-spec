# 本コウ

<div class="case">
<figure class="board"><img src="../../../src/assets/KO-001.svg" alt="白番（攻め）"><figcaption>白番（攻め）</figcaption></figure>
<div>
<p><strong>コウ (0, 1/2, 0, 0, 1/4)</strong></p>
<p>最善初手　ba</p>
<p><a href="https://golver.pages.dev/solver/?lang=ja&amp;example=ko">Golver で開く</a></p>
</div>
</div>

## 最善手順

<div class="line-diagrams" data-line="KO-001" data-game="main">
<figure class="board"><img src="../../../src/assets/KO-001-1.svg" alt="① 白 ba"><figcaption>① 白 ba</figcaption></figure>
<figure class="board"><img src="../../../src/assets/KO-001-2.svg" alt="② 黒 ca"><figcaption>② 黒 ca</figcaption></figure>
<figure class="board"><img src="../../../src/assets/KO-001-3.svg" alt="③ 白 ba・コウ材"><figcaption>③ 白 ba・コウ材</figcaption></figure>
<figure class="board"><img src="../../../src/assets/KO-001-4.svg" alt="④ 黒 ca・コウ材"><figcaption>④ 黒 ca・コウ材</figcaption></figure>
</div>

白 `ba`、黒 `ca` で石の配置は元に戻る。ただし、今は `ba` がコウ禁。初期局面とは異なる。

③白、④黒の順にコウ材を使うと、② の直後とコウ禁まで一致する。

## 評価値の計算

一周は③④。守りの黒から見ると、白のコウ材使用は +1、黒の使用は −1。

- コウ材の累積差は **1, 0, 1, 0, …**。平均 μk = 1/2、一次補正 βk = 1/4。
- パスはないので μp = βp = 0。一周にコウ材使用があり、ρ = 0。

## 初手の比較

| 初手 | 評価値 |
| --- | --- |
| **ba** | コウ (0, 1/2, 0, 0, 1/4) |
| ca、パス | 生き |

[例題一覧](../examples.md) · [資源評価](../valuation.md)
