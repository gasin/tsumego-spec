"""Check documented single paths and a finite rank certificate, not a full-game solver."""

import json
import re
from collections import deque

from tsumego import (
    allowed,
    bans,
    load_boards,
    other,
    play,
    root,
    terminal,
    trace,
    value,
)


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


def bent_certificate(fixtures):
    f = fixtures["BENT-001"]
    s = trace(f, ["pass"] * 4)[-1]
    assert (s["ep"], s["ek"]) == (0, 0)

    def k(b, t, K, R):
        return (tuple(sorted(b.items())), t, tuple(K), tuple(sorted(R)))

    rootkey = k(s["board"], s["turn"], s["K"], s["R"])
    edges = {}
    terms = {}
    todo = deque([rootkey])
    seen = {rootkey}
    while todo:
        u = todo.popleft()
        b, t, K, R = u
        b = dict(b)
        R = set(R)
        term = terminal(f, b, R)
        terms[u] = term
        edges[u] = []
        if term:
            continue
        ms = [("pass", b, set(), [])]
        for p in sorted(allowed(f) - b.keys() - set(K)):
            z = play(f, b, t, p)
            if z:
                ms.append((p, z[0], z[1], bans(f, z[0], other(t), b)))
        for p, nb, cap, nk in ms:
            dst = k(nb, other(t), nk, R - cap)
            edges[u].append((p, dst))
            if dst not in seen:
                seen.add(dst)
                todo.append(dst)
        assert len(seen) < 50000
    rank = {u: 0 for u, v in terms.items() if v == "Dead"}
    for i in range(1, len(seen) + 1):
        add = {
            u: i
            for u, es in edges.items()
            if u not in rank
            and es
            and (
                any(v in rank for _, v in es)
                if u[1] != f["defender"]
                else all(v in rank for _, v in es)
            )
        }
        if not add:
            break
        rank.update(add)
    # Check rank certificate and construct a longest line under this strategy.
    for u, r in rank.items():
        if r == 0:
            assert terms[u] == "Dead"
            continue
        if u[1] != f["defender"]:
            assert any(rank.get(v, r) >= 0 and rank.get(v, r) < r for _, v in edges[u])
        else:
            assert all(rank.get(v, r) < r for _, v in edges[u])
    u = rootkey
    line = []
    while rank[u]:
        es = [(p, v) for p, v in edges[u] if v in rank and rank[v] < rank[u]]
        p, u = (min if u[1] != f["defender"] else max)(es, key=lambda e: rank[e[1]])
        line.append(p)
    assert len(line) == rank[rootkey]
    assert trace(f, ["pass"] * 4 + line)[-1]["outcome"] == "Dead"
    first = next(v for p, v in edges[rootkey] if p == "ab")
    return dict(
        states=len(seen),
        ranked=len(rank),
        root_rank=rank[rootkey],
        root_moves={p: rank.get(v) for p, v in edges[rootkey]},
        white_responses={p: rank.get(v) for p, v in edges[first]},
        longest_line=line,
    )


def check_diagram_sequences(solved, walkthroughs):
    sources = {id: (id, f["optimal_line"]) for id, f in solved.items()}
    sources.update({w["id"]: (w["board"], w["moves"]) for w in walkthroughs})
    seen = set()
    examples = root / "book/src/examples"
    for page in examples.glob("*.md"):
        text = page.read_text(encoding="utf-8")
        title = re.match(r"^# ([A-Z]+-[0-9]{3})\b", text)
        for match in re.finditer(
            r'<ol class="move-sequence"[^>]*data-line="([^"]+)">(.*?)</ol>', text, re.S
        ):
            id, markup = match.groups()
            board, moves = sources[id]
            assert title and title[1] == board and id not in seen, (page, id)
            before = text[: match.start()]
            assert before.count("<details>") == before.count("</details>"), (
                page,
                id,
                "hidden sequence",
            )
            plies = [int(n) for n in re.findall(r'<li data-ply="(\d+)">', markup)]
            assert plies == list(range(len(moves) + 1)), (page, id, plies)
            figures = re.findall(r'<img src="([^"]+)"', markup)
            assert len(figures) == len(plies), (page, id, "figure count")
            assert figures[0] == f"../assets/{board}.svg", (page, id, "initial figure")
            for ply, figure in enumerate(figures):
                assert (page.parent / figure).is_file(), (page, id, figure)
                assert ply == 0 or figure.endswith(f"-{ply}.svg"), (page, id, figure)
            seen.add(id)
    unpublished = {"CAP-001", "EXT-001", "LIVE-001"}
    assert {
        id for id, f in solved.items() if f["optimal_line"] and id not in unpublished
    } <= seen
    print(
        f"Checked {len(seen)} visible diagram sequences, from initial board to last move."
    )


if __name__ == "__main__":
    fixtures = load_boards()
    data = json.loads(
        (root / "fixtures/walkthroughs/cases.json").read_text(encoding="utf-8")
    )
    for case in data:
        got = analyze(fixtures[case["board"]], case["moves"])
        assert got == case["analysis"], case["id"]
    solved = {id: f for id, f in fixtures.items() if f["status"] == "minimax-checked"}
    for id, f in solved.items():
        outcome = analyze(f, f["optimal_line"])
        assert outcome["result"] == f["expected"], id
        if f["expected"] == "Ko":
            assert outcome["ko_value"] == f["expected_value"], id
    print(
        f"Checked {len(solved)} recorded optimal lines against their exact final values."
    )
    check_diagram_sequences(solved, data)
    cert = json.loads(
        (root / "fixtures/walkthroughs/bent-certificate.json").read_text(
            encoding="utf-8"
        )
    )
    assert bent_certificate(fixtures) == cert
    print(
        f"Checked {len(data)} annotated branches and resource evaluations; BENT-001 lower-phase capture rank {cert['root_rank']}."
    )
