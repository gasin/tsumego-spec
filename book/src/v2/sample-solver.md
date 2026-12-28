# Sample solver · v2

Run from the repository root with Python 3.9 or later.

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

White minimizes the score. Only pass attains the game value. The line ends at the first revisit.

The five entries are **(μp, μk, ρ, βp, βk)**. See [Reading scores](reading-results.md).

For v1, run `python3 -m reference --spec 1.0.0 KO-001`.
