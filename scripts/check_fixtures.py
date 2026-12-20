"""Check the documented traces and exact arithmetic examples."""

import json
from fractions import Fraction as F

from tsumego import (
    adjudicate,
    allowed,
    allpts,
    component,
    groups,
    libs,
    load_boards,
    other,
    play,
    root,
    score,
    state,
    terminal,
    trace,
    value,
)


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


def main():
    fixtures = load_boards()
    for id, f in fixtures.items():
        b = state(f)
        n = f["size"]
        assert f["turn"] in ("black", "white") and f["defender"] in (
            "black",
            "white",
        ), id
        assert f["targets"] and allowed(f) <= allpts(n), id
        assert set(f["black"]).isdisjoint(f["white"])
        assert all(p in allpts(n) for p in b)
        assert all(b.get(p) == f["defender"] for p in f["targets"])
        own = {p for p, c in b.items() if c == f["defender"]}
        assert len({frozenset(component(p, own, n)) for p in f["targets"]}) == len(
            f["targets"]
        )
        assert all(
            libs(g, allpts(n) - b.keys(), n)
            for t in ["black", "white"]
            for g in groups({p for p, c in b.items() if c == t}, n)
        ), id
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
        if f["status"] == "minimax-checked":
            check_root_record(f)
    assert trace(fixtures["CAP-001"], ["ab"])[-1]["outcome"] == "Dead"
    assert trace(fixtures["CAP-001"], ["pass", "ab"])[-1]["outcome"] == "Alive"
    for t, capture in [("black", "aa"), ("white", "dd")]:
        f = fixtures["SEKI-001"]
        z, _ = play(f, state(f), t, "bc")
        _, cap = play(f, z, other(t), capture)
        assert cap == set(f[t]) | {"bc"}
    vals = json.loads(
        (root / "fixtures/valuation/cases.json").read_text(encoding="utf-8")
    )
    for row in vals:
        mu, beta = value(row["prefix"], row["period"])
        assert (mu, beta) == (F(row["mu"]), F(row["beta"])), row["id"]
    cycs = json.loads((root / "fixtures/game/cycles.json").read_text(encoding="utf-8"))
    for x in cycs:
        d = tuple(x["delta"])
        got = adjudicate(d, x["ko"], x["passes"], x["ep"], x["ek"])
        assert got == x["expected"], x["id"]
    print(
        f"Checked {len(fixtures)} board inputs, {sum('trace' in f for f in fixtures.values())} documented traces, {len(vals)} valuations and {len(cycs)} adjudication cases. No full-game search."
    )


if __name__ == "__main__":
    main()
