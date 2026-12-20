"""Placement, capture and unconditional life on a square Go board."""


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
