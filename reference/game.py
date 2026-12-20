"""Replay a line, resolve cycles and calculate the exact final outcome."""

from .board import bans, other, play, state, terminal
from .valuation import value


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
    end = object()
    for i, m in enumerate([*moves, end]):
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
            if m is not end:
                raise ValueError(f"Move after {outcome} at ply {i}")
            break
        if m is end:
            break
        H[key] = len(events)
        sgn = 1 if t == f["defender"] else -1
        if m == "pass":
            events.append(("p" if ep else None, sgn if ep else 0, "pass"))
            K = []
        else:
            if m in K and not ek:
                raise ValueError(f"Ko ban at {m} on ply {i + 1}")
            z = play(f, b, t, m)
            if not z:
                raise ValueError(f"Illegal move {m} on ply {i + 1}")
            z, capt = z
            R -= capt
            events.append(("k" if m in K else None, -sgn if m in K else 0, "play"))
            K = bans(f, z, other(t), b)
            b = z
        t = other(t)
    return steps


def key(s, ep=None, ek=None):
    return (
        tuple(sorted(s["board"].items())),
        s["turn"],
        tuple(s["K"]),
        s["ep"] if ep is None else ep,
        s["ek"] if ek is None else ek,
        tuple(s["R"]),
    )


def analyze(f, moves):
    states = trace(f, moves)
    assert len(states) == len(moves) + 1
    events = []
    history = {}
    frozen = {}
    rows = []
    cycles = []
    for i, s in enumerate(states):
        if i:
            prev = states[i - 1]
            move = moves[i - 1]
            sgn = 1 if prev["turn"] == f["defender"] else -1
            r = (
                "p"
                if move == "pass" and prev["ep"]
                else "k"
                if move != "pass" and move in prev["K"]
                else None
            )
            z = sgn if r == "p" else -sgn if r == "k" else 0
            events.append((r, "+" if z > 0 else "-" if z < 0 else "", move))
        kk = key(s, states[i - 1]["ep"], states[i - 1]["ek"]) if i else key(s)
        if kk in history and (s["automatic"] or s["outcome"]):
            j = history[kk]
            lap = events[j:i]
            d = tuple(
                sum(1 if z == "+" else -1 for t, z, _ in lap if t == r)
                for r in ("p", "k")
            )
            cyc = dict(
                start=j,
                end=i,
                delta=list(d),
                passes=sum(m == "pass" for _, _, m in lap),
                ko=sum(t == "k" for t, _, _ in lap),
                result=s["automatic"] or s["outcome"],
            )
            for r in ("p", "k"):
                if r in frozen:
                    continue
                if (
                    s["automatic"]
                    == ("deactivate-pass" if r == "p" else "deactivate-ko")
                    or s["outcome"] == "Ko"
                ):
                    frozen[r] = [
                        "".join(z for t, z, _ in events[:j] if t == r),
                        "".join(z for t, z, _ in lap if t == r),
                    ]
            cycles.append(cyc)
            if s["automatic"]:
                history = {}
        history[key(s)] = i
        rows.append(
            dict(
                i=i,
                move=moves[i - 1] if i else None,
                played=states[i - 1]["turn"] if i else None,
                event=("".join(events[-1][:2]) if events[-1][0] else "—") if i else "—",
                state=s,
            )
        )
    out = dict(rows=rows, cycles=cycles, result=states[-1]["outcome"] or "Continue")
    if out["result"] == "Ko":
        assert set(frozen) == {"p", "k"}
        p, k = [value(*frozen[r]) for r in ("p", "k")]
        out.update(traces=frozen, ko_value=[str(v) for v in (p[0], k[0], p[1], k[1])])
    return out
