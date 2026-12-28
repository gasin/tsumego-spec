# 例題

**△** 生存対象　**緑の点線** 着手範囲　**赤丸** 直前の着手　**K** コウ禁

各図の座標は左上を `aa` とし、横、縦の順に読む。最善手が複数あるときは、そのうちの一手順を示す。

<div class="example-index">

| 問題 | 結果 | 注目する点 |
| --- | --- | --- |
| [セキ](examples/seki.md) | 生き | 攻めだけがコウ材を使えても取れない |
| [本コウ](examples/ko.md) | コウ | 取り返しの順序とコウ材差 |
| [二段コウ](examples/two-stage.md) | コウ | 二つのコウを一周で評価する |
| [一手ヨセコウ](examples/approach.md) | コウ | 循環に入る前のパスが残る |
| [一手ヨセ二段コウ](examples/approach-two-stage.md) | コウ | 接頭部の利益と二段コウの合算 |
| <a id="mannen"></a>[万年コウ](examples/mannen.md) | コウ | 最初のコウ材をいつ使わせるか |
| [万年コウ2](examples/mannen-2.md) | コウ | 黒がもう一度パスできる形 |
| [駄目付き万年コウ](examples/mannen-3.md) | コウ | 外ダメとコウ禁の違い |
| <a id="bent"></a>[隅の曲がり四目](examples/bent.md) | 死に | 遅延評価が 0 のときの脱出判定 |
| [長生](examples/chosei.md) | 生き | パスもコウ材も使わない循環 |
| [一次補正で決まる最善手](examples/mannen-beta.md) | コウ | 同じ平均でも先にパスした方が有利 |
| <a id="carpenter"></a>[大工の曲尺](examples/carpenter.md) | コウ | 抵抗力と一次補正の優先順位 |

</div>
