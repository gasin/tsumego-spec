# サンプルソルバ · v2

リポジトリ直下で実行する（Python 3.9 以降）。

```sh
python3 -m reference KO-005
```

```text
Tsumego specification 2.0.0
KO-005  Ko (-1/2, 0, 3/2, -1/4, 0)
  line: pass pass
  ba: Alive
  da: Ko (0, 1/2, 0, 0, 1/4)
  db: Ko (0, 1/2, 0, 0, 1/4)
  pass: Ko (-1/2, 0, 3/2, -1/4, 0)
```

白は評価値を最小にする。最善手はパスのみ。初めて局面を再訪したところで手順が終わる。

数値の順は **(μp, μk, ρ, βp, βk)**。[評価値の読み方](reading-results.md)

初版の例は `python3 -m reference --spec 1.0.0 KO-001` で実行できる。
