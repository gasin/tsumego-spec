import unittest

from reference import load_boards
from reference.fixtures import DEFAULT_CASES, verify
from reference.minimax import Limit, solve


class MinimaxTests(unittest.TestCase):
    def test_recompute_roots(self):
        boards = load_boards()
        for name in DEFAULT_CASES:
            with self.subTest(board=name):
                f = boards[name]
                result, _, roots, _ = solve(f)
                verify(f, result, roots)

    def test_search_limit(self):
        with self.assertRaises(Limit):
            solve(load_boards()["CAP-001"], cap=1)

    def test_wrong_record(self):
        f = load_boards()["CAP-001"]
        result, _, roots, _ = solve(f)
        with self.assertRaisesRegex(ValueError, "first-move"):
            verify({**f, "root_values": {}}, result, roots)
