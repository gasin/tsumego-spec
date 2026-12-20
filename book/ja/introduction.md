# 局所ゲームとしての詰碁

<p class="lead">詰碁の問題は、囲碁の局所的な局面を指定する。双方が最善を尽くしたときの値は、死に、生き、または評価値を伴うコウである。</p>

本書は英語版の日本語訳である。英語版の形式的な定義を正文とする。[評価値の読み方](reading-results.md)では、七つの局面を例に規則を説明する。

## 適用範囲

同じコウでも、盤外で必要となる手は手順によって異なる。この違いは、二段コウと万年コウを比較する際に問題となる。隅の曲がり四目などでは、双方がパスを繰り返した後に攻めが捕獲を強制できるかどうかを判定する規則が必要となる。

日本囲碁規約第7条は終局時の死活を定める。詰碁では、コウのような中間状態にも局所的な評価値を与える必要がある。

<div class="boards">
<figure class="board"><img src="../src/assets/KO-002.svg" alt="二段コウ"><figcaption><a href="examples/two-stage.md">二段コウ</a></figcaption></figure>
<figure class="board"><img src="../src/assets/KO-005.svg" alt="万年コウ"><figcaption><a href="examples/mannen.md">万年コウ</a></figcaption></figure>
<figure class="board"><img src="../src/assets/BENT-001.svg" alt="隅の曲がり四目"><figcaption><a href="examples/bent.md">隅の曲がり四目</a></figcaption></figure>
<figure class="board"><img src="../src/assets/CHOSEI-001.svg" alt="長生"><figcaption><a href="examples/chosei.md">長生</a></figcaption></figure>
</div>

Wolf（2009）は、隅の曲がり四目などの死活を、勝つのに必要な盤外のコウ材の数で評価した。パスで盤外に一手打てることの価値も評価に含めることは、課題として挙げている。 [Wolf（2009）の論文](https://library.slmath.org/books/Book56/files/26wolf.pdf)

本仕様では、パスで得られる利益とコウ材を使う負担を別々に扱い、繰り返しの裁定とコウの比較に用いる。

## 本仕様の概要

### 1. 独立した二種類の外部資源

守りの側から見たパスとコウ材の資源差をそれぞれ記録する。

| 資源 | 抽象化するもの |
|---|---|
| パス資源 | 外部着手によるアドバンテージ |
| コウ資源 | コウ材消費によるペナルティ |

盤外資源の絶対量は入力せず、相対量で評価する。

### 2. 初回再訪による統一的な裁定

初めて同じ局面に戻ったら、一周のパス差とコウ材差を調べる。コウ材付き着手やパスの有無も見て、生き・死に・コウの裁定、または資源の無効化を行う。

パス資源を無効にすると、その後のパスで利益がつかなくなる。コウ資源を無効にすると、コウ材を使った取り返しができなくなる。

<figure class="wide"><img src="../src/assets/resource-phases.svg" alt="資源無効化の順序"><figcaption>均衡したパスを含む周期ではパス資源、コウ資源の順に無効化</figcaption></figure>

### 3. コウの定量的な評価

守りにとっては **死に ＜ コウ ＜ 生き** の順に有利となる。

コウ同士を比べるときは、パスとコウ材でそれぞれ、累積した資源差の長期平均を求める。

例えば、パスの差が一周で釣り合っていても、どちらが先にパスするかで、その長期平均は変わる。

長期平均が両方とも同じ場合は、資源の使われた順序の違いを一次補正で比べる。 [資源評価](spec/valuation.md)
