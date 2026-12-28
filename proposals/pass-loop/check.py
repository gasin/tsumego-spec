"""Enumerate all legal plays independently of Golver and check pass-loop delays."""
import json
import sys
from fractions import Fraction
from functools import lru_cache
from math import inf
from pathlib import Path
from typing import List, NamedTuple, Set

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT))
from reference import board
from reference.game import analyze


def graph(f, root_moves=None, *, initial_bans=()):
    states, ids, rows = [], {}, []
    area = board.allowed(f)

    @lru_cache(None)
    def terminal(stones, targets):
        return board.terminal(f, dict(stones), targets)

    def add(position, turn, bans, targets):
        key = (tuple(sorted(position.items())), turn, tuple(bans), frozenset(targets))
        if key not in ids:
            ids[key] = len(states)
            states.append(key)
        return ids[key]

    add(board.state(f), f["turn"], initial_bans, f["targets"])
    for stones, turn, bans, targets in states:
        end = terminal(stones, targets)
        edges = []
        if not end:
            pos = dict(stones)
            other = board.other(turn)
            for move in sorted(area - pos.keys()):
                result = board.play(f, pos, turn, move)
                if result:
                    if not rows and root_moves is not None:
                        root_moves.append(move)
                    after, taken = result
                    ban = board.bans(f, after, other, pos) if len(taken) == 1 else []
                    child = add(after, other, ban, targets - taken)
                    edges.append((child, move in bans, False))
            if not rows and root_moves is not None:
                root_moves.append("pass")
            edges.append((add(pos, other, [], targets), False, True))
        rows.append((turn == f["defender"], end, edges))
    return rows


def closure(rows, seeds, step, dual=False):
    """Least reachability closure. A needs one edge and D needs all, or vice versa.

    step returns None to omit an illegal edge, a bool for a fixed condition,
    or a vertex whose membership is required.
    """
    parents = [[] for _ in rows]
    needed = [0] * len(rows)
    reached = set(seeds)
    queue = list(reached)
    for i, (defense, end, moves) in enumerate(rows):
        if end or i in reached:
            continue
        tests = [step(defense, *edge) for edge in moves]
        tests = [x for x in tests if x is not None]
        assert tests  # passes are always legal
        needed[i] = len(tests) if defense != dual else 1
        for x in tests:
            if isinstance(x, bool):
                needed[i] -= int(x)
            else:
                parents[x].append(i)
        if needed[i] <= 0:
            reached.add(i)
            queue.append(i)
    for j in queue:
        for i in parents[j]:
            needed[i] -= 1
            if needed[i] == 0:
                reached.add(i)
                queue.append(i)
    return reached


class Analysis(NamedTuple):
    delay: List[float]  # Nonnegative Python integers, or math.inf
    dead: Set[int]  # S, used only on the D start for adjudication


def analyze_graph(rows):
    """Compute the first successful budget and the independent status test."""
    dead = {i for i, (_, end, _) in enumerate(rows) if end == "Dead"}
    free = closure(rows, dead, lambda d, j, k, p: None if k else j)
    capture = closure(rows, dead, lambda d, j, k, p: None if d and k else j)

    def unrestricted(d, j, k, p):
        return None if not d and k else j

    delay = [0 if i in free else inf for i in range(len(rows))]
    limit = free

    def test(d, j, paid, passed):
        if paid:
            return None if d else j in capture
        if d and passed:
            return j in limit
        return j

    for k in range(1, len(rows) + 1):
        if limit == capture:
            break
        next_limit = closure(rows, dead, test)
        assert limit < next_limit <= capture
        for i in next_limit - limit:
            delay[i] = k
        limit = next_limit
    assert limit == capture
    # D can pay in this separate reachability test. Reaching any nonzero
    # delay (including infinity) is an escape, even at the initial node.
    outside = {i for i, value in enumerate(delay) if value != 0}
    escape = closure(rows, outside, unrestricted, dual=True)
    return Analysis(delay, free - escape)


def mix(a, d):
    """ρ on a Ko lap. Both arguments are finite delays."""
    assert 0 <= a <= d < inf
    return Fraction(a + d, 2)


def check(path):
    f = json.loads(path.read_text())
    rows = graph(f)
    values = analyze_graph(rows).delay
    attack, defense = values[0], values[rows[0][2][-1][0]]
    assert not rows[0][0] and rows[0][2][-1][2]
    rho = mix(attack, defense)
    actual = dict(attack=attack, defense=defense, rho=str(rho))
    if actual != f["expected"]:
        raise AssertionError((path, actual, f["expected"]))
    if f["name"] == "outer-white":
        line = analyze(f, "da ba aa ae ad ba".split())
        lap, = line["cycles"]
        assert line["result"] == "Alive" and lap["start"] == 2
        assert lap["delta"] == [0, 2] and lap["ko"] == 2
    print(path.stem, len(rows), actual, flush=True)


if __name__ == "__main__":
    for path in sorted(HERE.glob("*.json")):
        check(path)
