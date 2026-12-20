# 数学的性質の証明

`*.md` は [Mathematical Properties](../book/src/verification/termination.md) に対応する手書きの証明。Lean の定義と証明は [lean/](lean/) にある。

| 性質 | Lean の定理 |
|---|---|
| 無限の合法手順が存在しない | `no_infinite_play` |
| 着手数が高々 `3(g+1)N`、自動遷移が高々2回 | `legal_move_bound`、`root_automatic_bound` |
| 最善値の存在と一意性 | `everywhere_unique` |
| 各合法戦略の組が定める帰結の存在と一意性 | `paired_exists`、`paired_unique` |
| 攻守の最善戦略による保証 | `root_saddle` |
| 資源列の表現不変性 | `coeffs_eq_of_stream_eq` |
| 共通接頭辞不変性 | `common_prefix_preserves_order` |
| 有限列と周期列の閉形式が完全定義の極限に一致 | `coeffs_cesaro` |

証明は Lean 4.36.0 と標準ライブラリを使用する。リポジトリのルートから次を実行する。

```sh
bash scripts/check-lean.sh
```
