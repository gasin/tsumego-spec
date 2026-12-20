# Example fixtures

- `board/` には盤面例題14件を収録。座標は左上が `aa` で、列・行の順。`q: "all"` は全交点。`targets` は異なる初期連の代表点。`defender` と `turn` は守り側と初手番を表す。
- `valuation/cases.json` は12件の有限・周期消費列と厳密な有理数の期待値。
- `game/cycles.json` は7件の裁定表の単体例。
- `walkthroughs/cases.json` は22件の参考手順と、各時点の状態・イベント・周期・評価値。
- `walkthroughs/bent-certificate.json` は曲がり四目で両資源が無効になった局面の捕獲ランク。

## 盤面例題の解

`expected` は最善値の区分。`expected_value` はコウの場合の `(μₚ, μₖ, βₚ, βₖ)`。`root_values` は全合法初手をキーとし、値は `Alive`、`Dead`、またはコウの有理数4成分。`optimal_moves` は同率を含む最善初手の集合。`optimal_line` は着手だけを順に並べた最適手順の一例で、再訪による資源無効化は再生時に適用する。初期終端では、これらの初手・手順を記録する3項目は空。旧 SGF の `legacy_fixed` と `legacy_fixed_without_external_liberty` は出典の情報であり、探索の入力から除外する。

一部の `trace.states` は、特定の変化について盤面、次の手番、コウ禁、残存対象、資源フラグ、裁定を記録している。

## 手順の再生と小規模例の再探索

```sh
python3 scripts/check_fixtures.py
python3 scripts/check_walkthroughs.py
python3 scripts/check_example_minimax.py
```

`check_walkthroughs.py` は全14例の記録手順を終端まで再生し、合法初手の網羅、記録された初手の値と最善初手集合の整合性、コウの有理数4成分、手順図の連番を確認する。

`check_example_minimax.py` は初期終端の2例、一手捕獲、本コウを独立した探索で解き、全合法初手の値と最善初手集合を照合する。例題 ID を渡すと対象を指定できる。評価上限に達した場合は検証失敗として終了する。CI では上記3つのコマンドを実行する。

## Rust の参照ソルバでの全例再探索

記録の作成には golver のコミット `354fae9aeff25ab689f65f513dbb79949079db5b`（作業ブランチ `codex/tsumego-spec-model`）を使用した。以下の手順にはそのコミットを持つ golver のチェックアウトが必要。出力の初手ごとの値を `root_values` と照合する。 [golver](https://github.com/gasin/golver)

```sh
rustc --edition=2021 -O crates/tsumego_core/examples/tsumego_spec.rs -o /tmp/tsumego-spec-solver
python3 scripts/solve-tsumego-spec.py /tmp/tsumego-spec-solver /path/to/tsumego-spec --board-proofs --work 20000000
```
