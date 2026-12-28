"""Check how resistance before timing affects first moves on the public boards."""

import json
from collections import Counter
from fractions import Fraction
from itertools import combinations

from check import ROOT
from reference.arena import Analysis, analyze_graph, graph, mix
from reference.v2 import RULES, certificates, evaluate
from verify import legacy_ranks


def weighted(va, vd, a, d, fee=1):
    """The first A payment costs fee units. Earlier D passes each cost one."""
    def delay(v):
        return 0 if v <= 0 else v - 1 + fee

    return Fraction(a * delay(va) + d * delay(vd), a + d)


def key(v):
    if isinstance(v, str):
        return (1,) if v == "Alive" else (-1,)
    return (0, *map(Fraction, v))


def compare(base, other):
    first, second = base["moves"], other["moves"]
    assert first.keys() == second.keys()
    for m in first:
        assert key(first[m])[:3] == key(second[m])[:3]
    changed = sum(first[m] != second[m] for m in first)

    def order(a, b):
        return (a > b) - (a < b)

    reorder = any(order(key(first[i]), key(first[j])) != order(key(second[i]), key(second[j]))
                  for i, j in combinations(first, 2))
    return Counter(changed=changed, reordered=int(reorder))


def raw(va, vd):
    return Fraction(va + vd, 2)


def check_starts(rows, analysis, legacy, proofs):
    """Keep the turn and ban but begin with empty history at each node."""
    counts = Counter()
    for i, (_, end, edges) in enumerate(rows):
        if end:
            continue
        names = list(range(len(edges)))
        names[-1] = "pass"
        base = evaluate(rows, names, analysis, proofs, 5_000_000, start=i)
        other = evaluate(rows, names, legacy, proofs, 5_000_000, combine=raw, start=i)
        counts.update(compare(base, other))
        counts.update(starts=1, moves=len(edges))
        assert base["value"] == other["value"]
        for move in names:
            if base["moves"][move] != other["moves"][move]:
                assert move == "pass" and base["moves"][move] != base["value"]
    return counts


def main():
    fixtures = ROOT / "fixtures" / "board"
    expected = json.loads((ROOT / RULES["fixtures"]).read_text())
    variations = {
        "raw": raw,
        "A only": lambda a, d: weighted(a, d, 1, 0),
        "D only": lambda a, d: weighted(a, d, 0, 1),
        "passes only": lambda a, d: weighted(a, d, 1, 1, fee=0),
    }
    totals = {name: Counter() for name in variations}
    count = 0
    small = Counter()
    for case, target in expected.items():
        names = []
        rows = graph(json.loads((fixtures / f"{case}.json").read_text()), names)
        analysis = analyze_graph(rows)
        previous = legacy_ranks(rows)
        legacy = Analysis(previous, {i for i, v in enumerate(previous) if v == -1})
        assert analysis.dead == legacy.dead
        assert analysis.delay == [max(0, v) for v in previous]
        proofs = certificates(rows)
        if len(rows) <= 2000:
            small.update(check_starts(rows, analysis, legacy, proofs))
        base = evaluate(rows, names, analysis, proofs, 5_000_000, combine=mix)
        assert base == {k: target[k] for k in ("value", "moves")}, case
        for name, combine in variations.items():
            data = legacy if combine is raw else analysis
            other = evaluate(rows, names, data, proofs, 5_000_000, combine=combine)
            totals[name].update(compare(base, other))
        count += len(names)
        print(case, len(names), flush=True)
    print("First moves", count)
    print("Small graphs, raw vs clipped", dict(small))
    for name, total in totals.items():
        print(name, "changed moves", total["changed"], "reordered boards", total["reordered"])


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled")
    main()
