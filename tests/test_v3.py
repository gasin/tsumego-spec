"""Independent checks of the effective pass balance and the v3 solution set."""

import itertools
import unittest
from fractions import Fraction as F

from reference import load_boards, v2, v3, value
from reference.fixtures import read_json


class ThirdEditionTests(unittest.TestCase):
    def test_means(self):
        for size in range(6):
            for stem in map("".join, itertools.product("+-", repeat=size)):
                for period in ("", "+-", "-+", "++--", "-++-", "+++---"):
                    self.assertEqual(v3.mean(stem, period), value(stem, period)[0])
        self.assertEqual(v3.mean("+", "-+"), v3.mean("", "+-"))
        for bad in ("++-", "0", "+x"):
            with self.assertRaises(ValueError):
                v3.mean("", bad)

    def test_order(self):
        key = v3.ko_key
        self.assertLess(key(-1, 100, F(3, 2)), key(0, 0, 0))
        self.assertEqual(key(-1, 0, 2), key(0, 0, 0))
        self.assertLess(key(-1, -1, 2), key(0, 0, 0))
        self.assertGreater(key(-1, -100, F(5, 2)), key(0, 0, 0))
        self.assertEqual(key(F(1, 2), 0, F(5, 2)), key(F(-1, 2), 0, F(9, 2)))

    def test_scores_and_optimal_sets(self):
        data = read_json("v3.json")
        old = read_json("v2.json")
        self.assertEqual(v3.RULES["version"], "3.0.0")
        self.assertEqual(v2.RULES["version"], "2.0.0")
        self.assertEqual(data.keys(), old.keys())
        self.assertEqual(sum(len(row["moves"]) for row in data.values()), 46)
        self.assertEqual({i for i in data if set(data[i]["optimal_moves"]) !=
                          set(old[i]["optimal_moves"])}, {"KO-005", "KO-008"})
        for name, row in data.items():
            self.assertEqual(row["moves"].keys(), old[name]["moves"].keys())
            self.assertCountEqual(row["optimal_moves"],
                                  [m for m, v in row["moves"].items() if v == row["value"]])
            for v in [row["value"], *row["moves"].values()]:
                if isinstance(v, list):
                    self.assertEqual(len(v), 2)
                    self.assertEqual(v, [str(F(part)) for part in v])
                else:
                    self.assertIn(v, ("Dead", "Alive"))
        self.assertEqual(data["KO-005"]["optimal_moves"], ["da", "db"])
        self.assertEqual(data["KO-008"]["optimal_moves"], ["ac"])
        for name in ("KO-006", "KO-007"):
            self.assertEqual(data[name]["optimal_moves"], ["pass"])
        # Optimizing inside a branch can change its value before the root decision.
        self.assertEqual(old["KO-006"]["moves"]["aa"][:3], ["1/2", "0", "3/2"])
        self.assertEqual(data["KO-006"]["moves"]["aa"], ["1", "1/2"])

    def test_pass_rulings(self):
        boards = load_boards()
        pair = ["pass", "pass"]
        self.assertEqual(v3.analyze(boards["BENT-001"], pair)["value"], "Dead")
        self.assertEqual(v3.analyze(boards["BENT-001"], ["ab"] + pair)["value"], ["1/2", "0"])
        self.assertEqual(v3.analyze(boards["SEKI-001"], pair)["value"], "Alive")
        ko = v3.analyze(boards["KO-005"], pair)
        self.assertEqual(ko["value"], ["1/4", "0"])
        self.assertEqual(ko["ruling"], {"kind": "finite", "attack": 1, "defense": 2})
        self.assertEqual(ko["first_seen_at"], 0)
