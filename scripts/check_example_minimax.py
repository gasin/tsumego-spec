"""Independent bounded document-example check. Not a production solver or formal proof."""

import argparse
import functools
import time

import tsumego

D = (-1, 0, 0, 0, 0)
A = (1, 0, 0, 0, 0)


class Limit(Exception):
    pass


def solve(case_id, f, cap=50000, secs=30):
    deadline = time.monotonic() + secs
    nodes = 0
    q = sorted(tsumego.allowed(f))
    defender = f["defender"]

    def pack(b):
        return tuple(sorted(b.items()))

    @functools.lru_cache(None)
    def terminal(b, R):
        return tsumego.terminal(f, dict(b), set(R))

    @functools.lru_cache(None)
    def successors(b, t, K, ek, R):
        bd = dict(b)
        rr = set(R)
        out = [("pass", b, (), R, False)]
        for p in q:
            if p in bd or p in K and not ek:
                continue
            z = tsumego.play(f, bd, t, p)
            if z:
                nb, capt = z
                out.append(
                    (
                        p,
                        pack(nb),
                        tuple(tsumego.bans(f, nb, tsumego.other(t), bd)),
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
            raise Limit()
        term = terminal(b, R)
        if term:
            result = D if term == "Dead" else A
            return (result, [], []) if rootflag else (result, [])
        c = key(b, t, K, ep, ek, R)
        if c in h:
            j = h[c]
            lap = events[j:]
            delta = tuple(sum(z for a, z, _ in lap if a == r) for r in ("p", "k"))
            if delta != (0, 0):
                return (A if delta > (0, 0) else D), []
            if any(a == "k" for a, z, m in lap):
                p, k = (
                    tsumego.value(*(frozen.get(r) or close(r, events, j)))
                    for r in ("p", "k")
                )
                return (0, p[0], k[0], p[1], k[1]), []
            if not any(m == "pass" for a, z, m in lap):
                return A, []
            if ep:
                return rec(
                    b,
                    t,
                    K,
                    False,
                    ek,
                    R,
                    {},
                    events,
                    {**frozen, "p": close("p", events, j)},
                )
            if ek:
                return rec(
                    b,
                    t,
                    K,
                    ep,
                    False,
                    R,
                    {},
                    events,
                    {**frozen, "k": close("k", events, j)},
                )
            return A, []
        nh = {**h, c: len(events)}
        sign = 1 if t == defender else -1
        best = None
        line = []
        rootvals = []
        for m, nb, nK, nR, is_ko in successors(b, t, K, ek, R):
            r = "p" if m == "pass" and ep else "k" if is_ko else None
            ev = (r, sign if r == "p" else -sign if r == "k" else 0, m)
            v, seq = rec(
                nb, tsumego.other(t), nK, ep, ek, nR, nh, events + [ev], frozen
            )
            if rootflag:
                rootvals.append((m, v, [m] + seq))
            if best is None or (v > best if t == defender else v < best):
                best = v
                line = [m] + seq
            if not rootflag and best == (A if t == defender else D):
                break
        return (best, line, rootvals) if rootflag else (best, line)

    try:
        result, line, root_values = rec(
            pack(tsumego.state(f)),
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
    except Limit:
        print(case_id, "LIMIT", nodes, flush=True)
        return False

    def display(v):
        if v == D:
            return "Dead"
        if v == A:
            return "Alive"
        return "Ko (" + ", ".join(map(str, v[1:])) + ")"

    print(f"{case_id}  {display(result)}  ({nodes} nodes)")
    if line:
        print("  line:", " ".join(line))
    for move, v, _ in root_values:
        print(f"  {move}: {display(v)}")
    if f["status"] == "minimax-checked":
        score = tsumego.score
        expected = f.get("expected_value", f["expected"])
        assert score(expected) == (result if result[0] == 0 else result[:1]), case_id
        actual_roots = {m: v if v[0] == 0 else v[:1] for m, v, _ in root_values}
        assert actual_roots == {m: score(v) for m, v in f["root_values"].items()}, (
            case_id
        )
        assert {m for m, v, _ in root_values if v == result} == set(
            f["optimal_moves"]
        ), case_id
    return True


if __name__ == "__main__":
    parser = argparse.ArgumentParser(
        description="Compare bounded minimax search with recorded first-move values."
    )
    parser.add_argument(
        "boards",
        nargs="*",
        metavar="BOARD",
        help="Board IDs (default: CAP-001 EXT-001 LIVE-001 KO-001)",
    )
    args = parser.parse_args()
    fixtures = tsumego.load_boards()
    cases = args.boards or ["CAP-001", "EXT-001", "LIVE-001", "KO-001"]
    for name in cases:
        if name not in fixtures:
            parser.error(f"Unknown board {name}. Available: {', '.join(fixtures)}")
    results = [solve(name, fixtures[name]) for name in cases]
    raise SystemExit(0 if all(results) else 1)
