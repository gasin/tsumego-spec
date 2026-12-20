"""Check annotated lines and the bent-four capture certificate."""

import unittest
from collections import deque

from reference import analyze, load_boards, trace
from reference.board import allowed, bans, other, play, terminal
from reference.fixtures import read_json


def bent_certificate(fixtures):
    f = fixtures["BENT-001"]
    s = trace(f, ["pass"] * 4)[-1]
    assert (s["ep"], s["ek"]) == (0, 0)

    def k(b, t, K, R):
        return (tuple(sorted(b.items())), t, tuple(K), tuple(sorted(R)))

    rootkey = k(s["board"], s["turn"], s["K"], s["R"])
    edges = {}
    terms = {}
    todo = deque([rootkey])
    seen = {rootkey}
    while todo:
        u = todo.popleft()
        b, t, K, R = u
        b = dict(b)
        R = set(R)
        term = terminal(f, b, R)
        terms[u] = term
        edges[u] = []
        if term:
            continue
        ms = [("pass", b, set(), [])]
        for p in sorted(allowed(f) - b.keys() - set(K)):
            z = play(f, b, t, p)
            if z:
                ms.append((p, z[0], z[1], bans(f, z[0], other(t), b)))
        for p, nb, cap, nk in ms:
            dst = k(nb, other(t), nk, R - cap)
            edges[u].append((p, dst))
            if dst not in seen:
                seen.add(dst)
                todo.append(dst)
        assert len(seen) < 50000
    rank = {u: 0 for u, v in terms.items() if v == "Dead"}
    for i in range(1, len(seen) + 1):
        add = {
            u: i
            for u, es in edges.items()
            if u not in rank
            and es
            and (
                any(v in rank for _, v in es)
                if u[1] != f["defender"]
                else all(v in rank for _, v in es)
            )
        }
        if not add:
            break
        rank.update(add)
    # Check rank certificate and construct a longest line under this strategy.
    for u, r in rank.items():
        if r == 0:
            assert terms[u] == "Dead"
            continue
        if u[1] != f["defender"]:
            assert any(rank.get(v, r) >= 0 and rank.get(v, r) < r for _, v in edges[u])
        else:
            assert all(rank.get(v, r) < r for _, v in edges[u])
    u = rootkey
    line = []
    while rank[u]:
        es = [(p, v) for p, v in edges[u] if v in rank and rank[v] < rank[u]]
        p, u = (min if u[1] != f["defender"] else max)(es, key=lambda e: rank[e[1]])
        line.append(p)
    assert len(line) == rank[rootkey]
    assert trace(f, ["pass"] * 4 + line)[-1]["outcome"] == "Dead"
    first = next(v for p, v in edges[rootkey] if p == "ab")
    return dict(
        states=len(seen),
        ranked=len(rank),
        root_rank=rank[rootkey],
        root_moves={p: rank.get(v) for p, v in edges[rootkey]},
        white_responses={p: rank.get(v) for p, v in edges[first]},
        longest_line=line,
    )


class WalkthroughTests(unittest.TestCase):
    def test_variations(self):
        boards = load_boards()
        for case in read_json("walkthroughs/cases.json"):
            with self.subTest(case=case["id"]):
                self.assertEqual(
                    analyze(boards[case["board"]], case["moves"]), case["analysis"]
                )

    def test_recorded_lines(self):
        for name, f in load_boards().items():
            with self.subTest(board=name):
                actual = analyze(f, f["optimal_line"])
                self.assertEqual(actual["result"], f["expected"])
                if actual["result"] == "Ko":
                    self.assertEqual(actual["ko_value"], f["expected_value"])

    def test_bent_certificate(self):
        self.assertEqual(
            bent_certificate(load_boards()),
            read_json("walkthroughs/bent-certificate.json"),
        )
