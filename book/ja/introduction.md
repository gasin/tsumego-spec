# Introduction — 詰碁の形式的な評価

<p class="lead">詰碁の死活を、盤外資源と循環を含む一つのゲームとして定義する。</p>

本書は英語版の日本語訳です。解釈に相違がある場合は英語版の形式的な定義を正文とします。

## 従来の課題

コウを含む詰碁では、生死だけでなくコウの優劣も問題となる。

従来の詰碁では二段コウ、万年コウなども最終の状態としてあり得たが、それらの比較であったり、隅の曲がり四目をどういう根拠で死にとするのかが曖昧であった。

なお、日本囲碁規約第7条にて終局時の死活の裁定について定められているが、詰碁ではコウのような中間状態を局所的に評価する必要がある点でより難解である（ちなみに、日本囲碁規約第7条も十分に複雑である）。

<div class="boards">
<figure class="board"><img src="../src/assets/KO-002.svg" alt="二段コウ"><figcaption><a href="examples/two-stage.md">二段コウ</a></figcaption></figure>
<figure class="board"><img src="../src/assets/KO-005.svg" alt="万年コウ"><figcaption><a href="examples/mannen.md">万年コウ</a></figcaption></figure>
<figure class="board"><img src="../src/assets/BENT-001.svg" alt="隅の曲がり四目"><figcaption><a href="examples/bent.md">隅の曲がり四目</a></figcaption></figure>
<figure class="board"><img src="../src/assets/CHOSEI-001.svg" alt="長生"><figcaption><a href="examples/chosei.md">長生</a></figcaption></figure>
</div>

Wolf（2009）は、隅の曲がり四目などの死活を、勝つのに必要な盤外のコウ材の数で評価した。パスで盤外に一手打てることの価値も評価に含めることは、課題として挙げている。 [Wolf（2009）の論文](https://library.slmath.org/books/Book56/files/26wolf.pdf)

本仕様では、パスで得られる利益とコウ材を使う負担を別々に扱い、繰り返しの裁定とコウの比較に用いる。

## 本規格の概要

### 1. 独立した二種類の外部資源

従来の詰碁にて曖昧に「コウ材」「コウの取り番」「一手パス」などと評価されてきた軸を2軸の資源で定義する。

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
