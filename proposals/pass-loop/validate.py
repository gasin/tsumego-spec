"""Small-board regression checks for the proposed pass-loop rules."""

import argparse
import json
from fractions import Fraction
from math import inf

from check import ROOT, analyze_graph, graph, mix
from reference.valuation import value

DRAFT = json.loads((ROOT / "versions.json").read_text())["draft"]
DEAD, ALIVE = (-1,), (1,)


def certificates(rows):
    """Propagate finite wins using only board terminals and legal moves."""
    parents = [[] for _ in rows]
    proofs = [None] * len(rows)
    left = [len(edges) for _, _, edges in rows]
    queue = []
    for i, (_, end, edges) in enumerate(rows):
        if end:
            proofs[i] = (ALIVE if end == "Alive" else DEAD, 0)
            queue.append(i)
        for child, _, _ in edges:
            parents[child].append(i)
    for j in queue:
        result, depth = proofs[j]
        for i in parents[j]:
            if proofs[i] is not None:
                continue
            left[i] -= 1
            if (result == ALIVE) == rows[i][0] or left[i] == 0:
                proofs[i] = (result, depth + 1)
                queue.append(i)
    return proofs


def ko_key(p, k, rho):
    """Compare both balances, then resistance, then both timing terms."""
    return 0, p[0], k[0], rho, p[1], k[1]


def solve(f, limit=5_000_000):
    """Evaluate each legal first move independently and stop at the first repeat."""
    names = []
    rows = graph(f, names)
    return evaluate(rows, names, analyze_graph(rows), certificates(rows), limit)


def evaluate(rows, names, analysis, proofs, limit, combine=mix, *, start=0):
    """Repeat main minimax with a chosen tie-breaker on the same arena."""
    delay, dead = analysis
    path, events = {}, []
    moves = {}
    work = 0

    def cycle(i, start):
        lap = events[start:]
        delta = tuple(sum(x[k] for x in lap) for k in (0, 1))
        if delta != (0, 0):
            return ALIVE if delta > (0, 0) else DEAD
        rho = Fraction(0)
        if not any(k for _, k in lap):
            if not any(p for p, _ in lap):
                return ALIVE
            # A pass clears the ban. The repeated configuration keeps it.
            d, _, edges = rows[i]
            other = edges[-1][0]
            attack, defense = (other, i) if d else (i, other)
            if delay[defense] == inf:
                return ALIVE
            if defense in dead:
                return DEAD
            rho = combine(delay[attack], delay[defense])

        def word(part, k):
            return "".join("+" if e[k] > 0 else "-" for e in part if e[k])

        p, k = (value(word(events[:start], j), word(lap, j)) for j in (0, 1))
        return ko_key(p, k, rho)

    def visit(i, lower=DEAD, upper=ALIVE):
        nonlocal work
        work += 1
        if work > limit:
            raise RuntimeError("minimax limit reached")
        defense, end, edges = rows[i]
        if end:
            return DEAD if end == "Dead" else ALIVE
        if i in path:
            return cycle(i, path[i])
        # Along a finite board proof the distance strictly decreases.
        # Reject the shortcut if it could revisit an earlier position.
        if path and proofs[i]:
            result, depth = proofs[i]
            if all(not proofs[j] or proofs[j][0] != result or proofs[j][1] >= depth
                   for j in path):
                return result
        root = not path
        path[i] = len(events)
        best = DEAD if defense else ALIVE
        sign = 1 if defense else -1

        def priority(item):
            # Try ko replies early. The delay only orders siblings. In
            # particular, it cannot settle an ordinary main-game node.
            child, paid, passed = item[1]
            goal = -delay[child] if defense else delay[child]
            return not paid, goal, child not in path, passed

        ordered = enumerate(edges)
        if not root:
            ordered = sorted(ordered, key=priority)
        for j, (child, paid, passed) in ordered:
            events.append((sign * passed, -sign * paid))
            score = visit(child) if root else visit(child, lower, upper)
            events.pop()
            if root:
                moves[names[j]] = score
            best = (max if defense else min)(best, score)
            if not root:
                if defense:
                    lower = max(lower, best)
                else:
                    upper = min(upper, best)
                if lower >= upper:
                    break
        del path[i]
        return best

    def encode(v):
        if v == ALIVE:
            return "Alive"
        if v == DEAD:
            return "Dead"
        return list(map(str, v[1:]))

    result = encode(visit(start))
    return {"value": result, "moves": {m: encode(v) for m, v in moves.items()}}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--version", action="version", version=DRAFT["version"])
    parser.add_argument("cases", nargs="*", help="Board fixture IDs, default all")
    args = parser.parse_args()
    print("Tsumego specification", DRAFT["version"])
    fixtures = ROOT / "fixtures" / "board"
    expected = json.loads((ROOT / DRAFT["fixtures"]).read_text())
    if not args.cases and set(expected) != {f.stem for f in fixtures.glob("*.json")}:
        raise AssertionError("Update the draft cases to match the public board set")
    count = 0
    for case in args.cases or sorted(expected):
        if case not in expected:
            parser.error(f"Unknown board fixture {case}")
        f = json.loads((fixtures / f"{case}.json").read_text())
        result = solve(f)
        if result != expected[case]:
            raise AssertionError((case, result, expected[case]))
        count += len(result["moves"])
        print(case, result["value"], flush=True)
    print(f"Verified {count} first moves")


if __name__ == "__main__":
    main()
