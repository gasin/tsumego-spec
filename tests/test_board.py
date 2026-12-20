import unittest

from reference import load_boards, trace
from reference.board import other, play, state


class BoardTests(unittest.TestCase):
    def setUp(self):
        self.two = dict(
            size=3,
            white=["aa", "ca"],
            black=["ba"],
            targets=["aa", "ca"],
            defender="white",
            turn="black",
            q="all",
        )

    def test_sequential_captures(self):
        steps = trace(self.two, ["ab", "pass", "cb"])
        self.assertEqual(steps[1]["R"], ["ca"])
        self.assertIsNone(steps[1]["outcome"])
        self.assertEqual(steps[-1]["R"], [])
        self.assertEqual(steps[-1]["outcome"], "Dead")

    def test_one_survivor_suffices(self):
        s = trace({**self.two, "q": ["ab", "cb"]}, ["ab", "cb"])[-1]
        self.assertEqual(s["R"], ["ca"])
        self.assertEqual(s["outcome"], "Alive")

    def test_connecting_targets_preserves_both(self):
        s = trace({**self.two, "turn": "white", "black": []}, ["ba"])[-1]
        self.assertEqual(s["R"], ["aa", "ca"])
        self.assertEqual(s["board"]["ba"], "white")

    def test_recapture_does_not_restore_marker(self):
        f = load_boards()["KO-001"]
        f.update(black=f["black"] + ["ca"], targets=["ca", "bb"])
        s = trace(f, ["ba", "ca"])[-1]
        self.assertEqual(s["board"]["ca"], "black")
        self.assertEqual(s["R"], ["bb"])

    def test_empty_region(self):
        self.assertEqual(trace({**self.two, "q": []}, [])[0]["outcome"], "Alive")

    def test_capture_or_pass(self):
        f = load_boards()["CAP-001"]
        self.assertEqual(trace(f, ["ab"])[-1]["outcome"], "Dead")
        self.assertEqual(trace(f, ["pass", "ab"])[-1]["outcome"], "Alive")

    def test_seki(self):
        f = load_boards()["SEKI-001"]
        for t, capture in [("black", "aa"), ("white", "dd")]:
            z, _ = play(f, state(f), t, "bc")
            _, cap = play(f, z, other(t), capture)
            self.assertEqual(cap, set(f[t]) | {"bc"})
