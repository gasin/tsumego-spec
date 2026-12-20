import unittest

from reference import load_boards, trace
from reference.fixtures import read_json
from reference.game import adjudicate


class GameTests(unittest.TestCase):
    def test_cycles(self):
        for x in read_json("game/cycles.json"):
            with self.subTest(case=x["id"]):
                self.assertEqual(
                    adjudicate(
                        tuple(x["delta"]), x["ko"], x["passes"], x["ep"], x["ek"]
                    ),
                    x["expected"],
                )

    def test_disabled_ko(self):
        f = load_boards()["KO-001"]
        moves = ["pass"] * 4 + ["ba", "ca"]
        s = trace(f, moves)[-1]
        self.assertEqual((s["ep"], s["ek"], s["K"]), (0, 0, ["ba"]))
        with self.assertRaisesRegex(ValueError, "Ko ban"):
            trace(f, moves + ["ba"])

    def test_invalid_move_and_move_after_end(self):
        for moves in [["END"], ["ba"], ["ab", "pass"]]:
            with self.subTest(moves=moves), self.assertRaises(ValueError):
                trace(load_boards()["CAP-001"], moves)
