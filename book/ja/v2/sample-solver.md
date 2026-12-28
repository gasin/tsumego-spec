# サンプルソルバ · v2

草案のソース直下で実行する（Python 3.9 以降）。

```sh
python3 proposals/pass-loop/validate.py BENT-001 KO-001 KO-005
```

```text
Tsumego specification 2.0.0-draft.2
BENT-001 Dead
KO-001 ['0', '1/2', '0', '0', '1/4']
KO-005 ['-1/2', '0', '3/2', '-1/4', '0']
Verified 10 first moves
```

曲がり四目・本コウ・万年コウの計 10 手を検算。出力順は **(μp, μk, ρ, βp, βk)**。
