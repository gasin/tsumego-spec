import unittest

from reference import load_boards, trace
from reference.board import allowed, allpts, component, libs, play, state, terminal
from reference.fixtures import validate_board
from reference.valuation import score


def check_root_record(f):
    b = state(f)
    expected = f["expected_value"] if f["expected"] == "Ko" else f["expected"]
    initial = terminal(f, b, set(f["targets"]))
    if initial:
        assert expected == initial
        assert not f["root_values"] and not f["optimal_moves"] and not f["optimal_line"]
        return
    legal = {"pass"} | {q for q in allowed(f) - b.keys() if play(f, b, f["turn"], q)}
    scores = {m: score(v) for m, v in f["root_values"].items()}
    assert legal == scores.keys()
    optimum = (max if f["turn"] == f["defender"] else min)(scores.values())
    assert optimum == score(expected)
    assert {m for m, v in scores.items() if v == optimum} == set(f["optimal_moves"])
    assert f["optimal_line"] and f["optimal_line"][0] in f["optimal_moves"]


class FixtureTests(unittest.TestCase):
    def test_records(self):
        for id, f in load_boards().items():
            with self.subTest(board=id):
                b, n = state(f), f["size"]
                check_root_record(f)
                if "trace" in f:
                    assert trace(f, f["trace"]["moves"]) == f["trace"]["states"], id
                if f.get("legacy_fixed"):
                    assert sorted(
                        p
                        for p in f["legacy_fixed"]
                        if not (
                            libs(
                                component(p, {q for q, c in b.items() if c == b[p]}, n),
                                allpts(n) - b.keys(),
                                n,
                            )
                            - allowed(f)
                        )
                    ) == sorted(f["legacy_fixed_without_external_liberty"]), id

    def test_status_typo_cannot_skip_verification(self):
        f = load_boards()["CAP-001"]
        with self.assertRaisesRegex(ValueError, "status"):
            validate_board(
                {
                    **f,
                    "status": "minimax-cheked",
                    "expected": "Alive",
                    "root_values": {},
                    "optimal_moves": [],
                }
            )

    def test_invalid_fields(self):
        f = load_boards()["CAP-001"]
        for patch in [
            {"q": ["zz"]},
            {"black": ["ba", "ba"]},
            {"targets": []},
            {"expected": "Ko"},
            {"expected_value": []},
            {"root_values": {"ab": ["0", "0", "0", "bad"]}},
            {"optimal_line": ["END"]},
        ]:
            with self.subTest(patch=patch), self.assertRaises(ValueError):
                validate_board({**f, **patch})
        del f["targets"]
        with self.assertRaisesRegex(ValueError, "targets"):
            validate_board(f)
