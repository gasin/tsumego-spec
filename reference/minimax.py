"""Bounded minimax search for small boards."""

import functools
import time

from . import board
from .game import adjudicate
from .valuation import value

D = (-1,)
A = (1,)


class Limit(Exception):
    pass


def solve(f, cap=50000, secs=30):
    """Return (score, line, first-move scores, nodes). Raise Limit on exhaustion."""
    deadline = time.monotonic() + secs
    nodes = 0
    q = sorted(board.allowed(f))
    defender = f["defender"]

    def pack(b):
        return tuple(sorted(b.items()))

    @functools.lru_cache(None)
    def terminal(b, R):
        return board.terminal(f, dict(b), set(R))

    @functools.lru_cache(None)
    def successors(b, t, K, ek, R):
        bd = dict(b)
        rr = set(R)
        out = [("pass", b, (), R, False)]
        for p in q:
            if p in bd or p in K and not ek:
                continue
            z = board.play(f, bd, t, p)
            if z:
                nb, capt = z
                out.append(
                    (
                        p,
                        pack(nb),
                        tuple(board.bans(f, nb, board.other(t), bd)),
                        tuple(sorted(rr - capt)),
                        p in K,
                    )
                )
        return out

    def key(b, t, K, ep, ek, R):
        return b, t, K, ep, ek, R

    def close(r, events, j):
        s = "".join(("+" if z > 0 else "-") for a, z, _ in events[:j] if a == r)
        v = "".join(("+" if z > 0 else "-") for a, z, _ in events[j:] if a == r)
        return s, v

    def rec(b, t, K, ep, ek, R, h, events, frozen, rootflag=False):
        nonlocal nodes
        nodes += 1
        if nodes > cap or (nodes % 128 == 0 and time.monotonic() > deadline):
            raise Limit(f"Search limit reached at {nodes} nodes")
        term = terminal(b, R)
        if term:
            result = D if term == "Dead" else A
            return (result, [], {}) if rootflag else (result, [])
        c = key(b, t, K, ep, ek, R)
        if c in h:
            j = h[c]
            lap = events[j:]
            delta = tuple(sum(z for a, z, _ in lap if a == r) for r in ("p", "k"))
            ruling = adjudicate(
                delta,
                any(a == "k" for a, _, _ in lap),
                any(m == "pass" for _, _, m in lap),
                ep,
                ek,
            )
            if ruling in ("Alive", "Dead"):
                return (A if ruling == "Alive" else D), []
            if ruling == "Ko":
                p, k = (
                    value(*(frozen.get(r) or close(r, events, j))) for r in ("p", "k")
                )
                return (0, p[0], k[0], p[1], k[1]), []
            resource = "p" if ruling == "deactivate-pass" else "k"
            return rec(
                b,
                t,
                K,
                False,
                ek and resource != "k",
                R,
                {},
                events,
                {**frozen, resource: close(resource, events, j)},
            )
        nh = {**h, c: len(events)}
        sign = 1 if t == defender else -1
        best = None
        line = []
        rootvals = {}
        for m, nb, nK, nR, is_ko in successors(b, t, K, ek, R):
            r = "p" if m == "pass" and ep else "k" if is_ko else None
            ev = (r, sign if r == "p" else -sign if r == "k" else 0, m)
            v, seq = rec(nb, board.other(t), nK, ep, ek, nR, nh, events + [ev], frozen)
            if rootflag:
                rootvals[m] = v
            if best is None or (v > best if t == defender else v < best):
                best = v
                line = [m] + seq
            if not rootflag and best == (A if t == defender else D):
                break
        return (best, line, rootvals) if rootflag else (best, line)

    result, line, roots = rec(
        pack(board.state(f)),
        f["turn"],
        (),
        True,
        True,
        tuple(sorted(f["targets"])),
        {},
        [],
        {},
        True,
    )
    return result, line, roots, nodes
