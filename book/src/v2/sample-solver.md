# Sample solver · v2

Run from the draft repository root with Python 3.9 or later.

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

Checks ten first moves across bent four, direct ko and ten-thousand-year ko. Scores use **(μp, μk, ρ, βp, βk)**.
