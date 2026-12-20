"""Board rules, replay and exact resource valuation for the example fixtures."""

import json
from fractions import Fraction as F
from pathlib import Path

root = Path(__file__).resolve().parent.parent


def xy(s):
    return ord(s[0]) - 97, ord(s[1]) - 97


def allpts(n):
    return {chr(97 + x) + chr(97 + y) for x in range(n) for y in range(n)}


def neighbors(p, n):
    x, y = xy(p)
    return {
        chr(97 + a) + chr(97 + b)
        for a, b in [(x - 1, y), (x + 1, y), (x, y - 1), (x, y + 1)]
        if 0 <= a < n and 0 <= b < n
    }


def component(p, pool, n):
    r = {p}
    todo = [p]
    while todo:
        for q in neighbors(todo.pop(), n) & pool - r:
            r.add(q)
            todo.append(q)
    return r


def groups(pool, n):
    pool = set(pool)
    out = []
    while pool:
        g = component(next(iter(pool)), pool, n)
        out.append(g)
        pool -= g
    return out


def libs(g, empty, n):
    return set().union(*(neighbors(p, n) for p in g)) & empty


def state(f):
    return {p: "black" for p in f["black"]} | {p: "white" for p in f["white"]}


def other(t):
    return "white" if t == "black" else "black"


def allowed(f):
    return allpts(f["size"]) if f["q"] == "all" else set(f["q"])


def play(f, b, t, p):
    """Place a stone ignoring ko. Return (board, captured points) or None."""
    n = f["size"]
    q = allowed(f)
    X = allpts(n)
    if p not in q or p in b:
        return None
    z = b | {p: t}
    opp = other(t)
    capt = set()
    for g in groups({p for p, c in z.items() if c == opp}, n):
        if not libs(g, X - z.keys(), n):
            capt |= g
    z = {p: c for p, c in z.items() if p not in capt}
    g = component(p, {p for p, c in z.items() if c == t}, n)
    if not libs(g, X - z.keys(), n):
        return None
    return z, capt


def bans(f, b, t, prev):
    return sorted(
        p for p in allowed(f) - b.keys() if (z := play(f, b, t, p)) and z[0] == prev
    )


def terminal(f, b, R):
    if not R:
        return "Dead"
    n = f["size"]
    t = f["defender"]
    own = {p for p, c in b.items() if c == t}
    for p in R:
        g = component(p, own, n)
        if libs(g, allpts(n) - b.keys(), n) - allowed(f):
            return "Alive"
        if not can_capture(f, b, p):
            return "Alive"
    return None


def can_capture(f, b, p):
    # Only the attacker plays. Its stones are never removed, so the graph is acyclic.
    # This checks the semantic condition, not the full alternating game.
    q = allowed(f)
    a = other(f["defender"])
    seen = set()

    def visit(z):
        if p not in z:
            return True
        key = tuple(sorted(z.items()))
        if key in seen:
            return False
        seen.add(key)
        block = component(p, {r for r, c in z.items() if c == f["defender"]}, f["size"])
        liberties = libs(block, allpts(f["size"]) - z.keys(), f["size"])
        if liberties - q:
            return False
        # The first attempt to fill either enclosed liberty is suicide while
        # the other remains empty, even after all exterior liberties are filled.
        if sum(neighbors(r, f["size"]) <= block for r in liberties) >= 2:
            return False
        for m in sorted(q - z.keys(), key=lambda m: (m not in liberties, m)):
            nxt = play(f, z, a, m)
            if nxt and visit(nxt[0]):
                return True
        return False

    return visit(b)


def adjudicate(delta, ko, passes, ep, ek):
    """Apply the first matching rule to one complete lap of a repeated position."""
    if delta != (0, 0):
        return "Alive" if delta > (0, 0) else "Dead"
    if ko:
        return "Ko"
    if not passes:
        return "Alive"
    if ep:
        return "deactivate-pass"
    if ek:
        return "deactivate-ko"
    return "Alive"


def trace(f, moves):
    """Return the initial state and one state per move, including automatic changes."""
    b = state(f)
    t = f["turn"]
    K = []
    R = set(f["targets"])
    ep = ek = 1
    H = {}
    events = []
    steps = []
    for i, m in enumerate([*moves, "END"]):
        key = (tuple(sorted(b.items())), t, tuple(K), ep, ek, tuple(sorted(R)))
        term = terminal(f, b, R)
        outcome = term
        action = ""
        if not term and key in H:
            j = H[key]
            lap = events[j:]
            dp = sum(e[1] for e in lap if e[0] == "p")
            dk = sum(e[1] for e in lap if e[0] == "k")
            result = adjudicate(
                (dp, dk),
                any(e[0] == "k" for e in lap),
                any(e[2] == "pass" for e in lap),
                ep,
                ek,
            )
            if result == "deactivate-pass":
                ep = 0
                action = result
            elif result == "deactivate-ko":
                ek = 0
                action = result
            else:
                outcome = result
            if action:
                H = {}
                key = (tuple(sorted(b.items())), t, tuple(K), ep, ek, tuple(sorted(R)))
        steps.append(
            dict(
                i=i,
                board=b.copy(),
                turn=t,
                K=K.copy(),
                R=sorted(R),
                ep=ep,
                ek=ek,
                automatic=action,
                outcome=outcome,
            )
        )
        if outcome:
            assert m == "END", (f.get("title", "board"), i, outcome)
            break
        if m == "END":
            break
        H[key] = len(events)
        sgn = 1 if t == f["defender"] else -1
        if m == "pass":
            events.append(("p" if ep else None, sgn if ep else 0, "pass"))
            K = []
        else:
            assert m not in K or ek, (f.get("title", "board"), i, "ko ban")
            z = play(f, b, t, m)
            assert z, (f.get("title", "board"), m, i)
            z, capt = z
            R -= capt
            events.append(("k" if m in K else None, -sgn if m in K else 0, "play"))
            K = bans(f, z, other(t), b)
            b = z
        t = other(t)
    return steps


def value(u, v=""):
    """Compute exact (mu, beta) for a +/- prefix u and balanced period v."""
    assert set(u + v) <= {"+", "-"}
    a = b = s = 0
    am = bm = 0
    m = len(u)
    period_length = len(v)
    for i, x in enumerate(u + v):
        s += 1 if x == "+" else -1
        a += s
        b += a
        if i + 1 == m:
            am, bm = a, b
    if not period_length:
        return F(s), F(a - len(u) * s)
    assert v.count("+") == v.count("-")
    mu = F(a - am, period_length)
    beta = F(b - bm, period_length) - mu * (m + F(period_length + 1, 2))
    return mu, beta


def score(result):
    if result == "Dead":
        return (-1,)
    if result == "Alive":
        return (1,)
    assert isinstance(result, list) and len(result) == 4, result
    return (0, *(F(x) for x in result))


def load_boards():
    """Load square-board fixtures keyed by file stem, such as KO-001."""
    return {
        p.stem: json.loads(p.read_text(encoding="utf-8"))
        for p in sorted((root / "fixtures/board").glob("*.json"))
    }
