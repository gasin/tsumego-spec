"""Check continuation semantics, zero-delay escape and the v2 score order."""

import argparse
import json
from fractions import Fraction
from functools import cache
from itertools import product
from math import inf

from check import HERE
from reference.arena import analyze_graph, closure, graph
from reference.game import analyze
from reference.v2 import ko_key


def legacy_ranks(rows):
    """Numerical iteration from the signed-rank draft, kept as an oracle."""
    # Start from survival. Each iteration increases A's capture horizon.
    values = [-1 if end == "Dead" else inf for _, end, _ in rows]
    for allow_defense in (False, True):
        while True:
            prev = values.copy()
            for i, (defense, end, edges) in enumerate(rows):
                if end or (allow_defense and prev[i] != -1):
                    continue
                choices = []
                for child, paid, passed in edges:
                    v = prev[child]
                    if paid and defense:
                        if not allow_defense:
                            continue
                        v = min(v, 0)
                    elif paid and v < inf:
                        v = 1
                    elif passed and defense and v > 0:
                        v += 1
                    choices.append(v)
                values[i] = (max if defense else min)(choices)
            if prev == values:
                break
    return values


def thresholds(rows):
    """Compare direct δ and status to the previous signed values at every node."""
    delay, safe = analyze_graph(rows)
    base = [-1 if v == 0 else v for v in delay]
    result = [-1 if i in safe else v for i, v in enumerate(delay)]
    assert all(delay[i] == 0 for i in safe)
    assert result == legacy_ranks(rows)
    dead = {i for i, (_, end, _) in enumerate(rows) if end == "Dead"}
    unlimited = closure(rows, dead, lambda d, j, k, p: None if not d and k else j)
    assert unlimited <= safe
    return base, result, unlimited


def direct(rows, horizon):
    """Minimax on explicit payment histories. A nonterminal cutoff means survival."""

    @cache
    def visit(i, remaining, passes, a_paid, d_paid):
        d, end, edges = rows[i]
        if end or not remaining:
            if end == "Dead" and not a_paid:
                return -1
            if d_paid:
                return 0
            return passes + 1 if end == "Dead" else inf
        choices = []
        for j, paid, passed in edges:
            if d and paid and remaining <= tail:
                continue
            choices.append(visit(j, remaining - 1, passes + int(d and passed and not a_paid),
                                 a_paid or (paid and not d), d_paid or (paid and d)))
        return (max if d else min)(choices)

    tail = 2 * len(rows)
    values = [visit(i, horizon + tail, 0, False, False) for i in range(len(rows))]
    visit.cache_clear()
    return values


def small_games():
    # Two pass pairs, two terminal nodes, at most one extra edge per vertex.
    for extra in product(range(9), repeat=4):
        rows = []
        for i, code in enumerate(extra):
            moves = []
            if code:
                to = (1 - i % 2, 3 - i % 2, 4, 5)[(code - 1) % 4]
                moves.append((to, code > 4, False))
            moves.append((i ^ 1, False, True))
            rows.append((bool(i % 2), None, moves))
        rows.extend([(False, "Dead", []), (False, "Alive", [])])
        yield rows


def verify_small():
    for count, rows in enumerate(small_games(), 1):
        base, expected, _ = thresholds(rows)
        window = [v == -1 for v in base]
        for n in range(5):  # at most four nonterminal vertices can leave F
            actual = direct(rows, n)
            predicted = [v if safe else max(0, v) for v, safe in zip(base, window)]
            assert actual == predicted, (rows, n, actual, predicted)
            window = [
                end == "Dead" if end else
                (all if d else any)(window[j] for j, paid, _ in moves if d or not paid)
                for d, end, moves in rows
            ]
        assert actual == expected, rows
    print("Explicit payment histories checked on", count, "arenas at N = 0 through 4")


def verify_order():
    # A complex example. J5 loses on timing but beats Pass on resistance.
    threats = (0, 0)
    h1 = ko_key((Fraction(1, 2), Fraction(1, 4)), threats, Fraction(5, 2))
    j5 = ko_key((Fraction(1, 2), Fraction(-7, 4)), threats, Fraction(5, 2))
    skip = ko_key((Fraction(1, 2), Fraction(1, 4)), threats, 2)
    assert h1 > j5 > skip
    assert ko_key((Fraction(1, 2), 0), (1, 0), 0) > h1


def auxiliary_choices(f, line):
    """Query a fresh auxiliary game after a nonrepeating setup line."""
    replay = analyze(f, line.split())
    assert not replay["cycles"]
    state = replay["rows"][-1]["state"]
    pos = dict(f, turn=state["turn"], targets=state["R"])
    for color in ("black", "white"):
        pos[color] = [q for q, c in state["board"].items() if c == color]
    names = []
    rows = graph(pos, names, initial_bans=state["K"])
    delay, trapped = analyze_graph(rows)
    assert len(names) == len(rows[0][2])
    return delay[0], 0 in trapped, {
        m: (delay[j], paid) for m, (j, paid, _) in zip(names, rows[0][2])
    }


def verify_mannen():
    """Check the two starts and both replies in the ten-thousand-year ko example."""
    fixture = HERE.parents[1] / "fixtures" / "board" / "KO-005.json"
    f = json.loads(fixture.read_text())

    def choices(line):
        delay, _, moves = auxiliary_choices(f, line)
        return delay, moves

    assert choices("") == (1, {"ba": (inf, False), "da": (1, False),
                               "db": (1, False), "pass": (2, False)})
    assert choices("pass") == (2, {"ba": (1, False), "da": (0, False),
                                   "db": (0, False), "pass": (1, False)})
    assert choices("da") == (1, {"ba": (1, False), "pass": (0, False)})
    assert choices("da ba") == (1, {"aa": (0, True), "pass": (inf, False)})
    assert choices("da ba aa") == (0, {"ba": (1, True), "pass": (0, False)})
    for line in ("da ba aa pass db", "da pass db"):
        replay = analyze(f, line.split())
        assert not replay["cycles"] and replay["result"] == "Dead"
        assert "db" not in replay["rows"][-2]["state"]["K"]


def verify_bent_four():
    fixture = HERE.parents[1] / "fixtures" / "board" / "BENT-001.json"
    f = json.loads(fixture.read_text())
    names = []
    root = graph(f, names)
    base, result, unlimited = thresholds(root)
    delay, dead = analyze_graph(root)
    attacks = dict(zip(names, root[0][2]))
    waiting = attacks["pass"][0]
    # Both pairs have δ(a) = δ(d) = 0. Only the initial d is trapped.
    d = attacks["ab"][0]
    a = root[d][2][-1][0]
    assert root[a][2][-1][0] == d
    assert all(delay[i] == 0 for i in (0, waiting, a, d))
    assert waiting in dead and d not in dead
    # After Black ab, White can prevent capture with five plies of access, but not four.
    window = {i for i, v in enumerate(delay) if v == 0}
    for n in range(6):
        assert waiting in window and (d in window) == (n < 5)
        window = {
            i for i, (defense, end, moves) in enumerate(root)
            if (end == "Dead" if end else
                (all if defense else any)(j in window for j, paid, _ in moves
                                          if defense or not paid))
        }
    assert window == dead
    for i in (0, waiting):
        assert base[i] == result[i] == -1 and i not in unlimited
    assert result[attacks["ab"][0]] == 0
    assert result[attacks["da"][0]] == inf
    assert all((j == 0 if passed else j in unlimited)
               for j, _, passed in root[waiting][2])

    # The same zero delays conceal two different rulings. After Black
    # ab, White can leave F even against the most persistent resistance.
    # Check all Black alternatives, including pass, and the payment point.
    escape = "ab da ba aa ab aa".split()
    for i in range(1, len(escape)):
        value, trapped, moves = auxiliary_choices(f, " ".join(escape[:i]))
        assert value == 0 and not trapped
        move = escape[i]
        if i % 2:  # White chooses. Only the last recapture costs a threat.
            assert moves[move] == ((1, True) if i == 5 else (0, False))
        else:  # Black must stay in F without paying.
            assert {m for m, (v, paid) in moves.items() if not paid and v == 0} == {move}

    line = analyze(f, "ab da ab aa ba pass ab".split())
    state = line["rows"][-1]["state"]
    assert not line["cycles"] and state["turn"] == "white" and state["K"] == ["aa"]
    f.update(turn=state["turn"], targets=state["R"])
    for color in ("white", "black"):
        f[color] = [p for p, c in state["board"].items() if c == color]
    for ban, expected in [(state["K"], 0), ([], 1)]:
        rows = graph(f, initial_bans=ban)
        assert thresholds(rows)[1][0] == expected


def verify_board(path):
    rows = graph(json.loads(path.read_text()))
    _, expected, unlimited = thresholds(rows)
    gap = 0
    bans = 0
    for i, (d, end, moves) in enumerate(rows):
        if end:
            continue
        j, paid, passed = moves[-1]
        assert passed and not paid and rows[j][0] != d
        va, vd = (expected[j], expected[i]) if d else (expected[i], expected[j])
        assert va <= vd, (path, i, va, vd)
        if d and va > 0:
            assert va + 1 <= vd
        cleared = rows[j][2][-1][0]
        bans += expected[i] != expected[cleared]
        gap += expected[i] == -1 and i not in unlimited
    print(path.stem, len(rows), gap, bans, flush=True)
    return len(rows), gap, bans


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--smoke", action="store_true", help="Check score order, bent four and ten-thousand-year ko")
    mode.add_argument("--boards", action="store_true", help="Also check all board graphs")
    args = parser.parse_args()
    if not __debug__:
        parser.error("Run with assertions enabled")
    verify_order()
    verify_bent_four()
    verify_mannen()
    if not args.smoke:
        verify_small()
    if args.boards:
        fixtures = HERE.parents[1] / "fixtures" / "board"
        print("Board | states | deadline-sensitive | ban-sensitive")
        paths = sorted(fixtures.glob("*.json")) + sorted(HERE.glob("*.json"))
        print("Total", *map(sum, zip(*(verify_board(p) for p in paths))))
