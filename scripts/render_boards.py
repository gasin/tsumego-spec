import html
import json

from tsumego import allowed, allpts, load_boards, root, state, trace, xy

src = root / "book/src"
# Keep the book's SVG titles independent of the solver fixture labels.
titles = json.loads((src.parent / "diagram-titles.json").read_text(encoding="utf-8"))
fixtures = {
    key: {**board, "title": titles.get(key, board["title"])}
    for key, board in load_boards().items()
}


def svg_board(f, name, b=None, R=None, K=(), last=None):
    b = state(f) if b is None else b
    R = set(f["targets"] if R is None else R)
    n = f["size"]
    Q = allowed(f)
    step = 32
    pad = 29
    w = 2 * pad + (n - 1) * step
    h = w + 10

    def pos(p):
        x, y = xy(p)
        return pad + x * step, pad + y * step

    s = [
        f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {w} {h}" role="img"><title>{html.escape(f["title"])}</title><rect width="100%" height="100%" rx="4" fill="#f6e5c5"/>'
    ]
    for i in range(n):
        k = pad + i * step
        s.append(
            f'<path d="M{pad} {k}H{w - pad} M{k} {pad}V{w - pad}" stroke="#806746" stroke-width="1"/><text x="{k}" y="15" font-size="10" text-anchor="middle" fill="#6b5a42">{chr(97 + i)}</text><text x="12" y="{k + 4}" font-size="10" text-anchor="middle" fill="#6b5a42">{chr(97 + i)}</text>'
        )
    s.append(
        f'<rect x="{pad}" y="{pad}" width="{(n - 1) * step}" height="{(n - 1) * step}" fill="none" stroke="#72583a" stroke-width="1.6"/>'
    )
    for p in sorted(Q if Q != allpts(n) else set()):
        x, y = pos(p)
        s.append(
            f'<rect x="{x - 10}" y="{y - 10}" width="20" height="20" rx="3" fill="none" stroke="#2f7564" stroke-width="1.2" stroke-dasharray="2 2"/>'
        )
    for p, c in b.items():
        x, y = pos(p)
        s.append(
            f'<circle cx="{x}" cy="{y}" r="14.1" fill="{"#222b2d" if c == "black" else "#fffdf8"}" stroke="{"#101719" if c == "black" else "#a69b85"}" stroke-width="1"/>'
        )
        if p in Q and Q != allpts(n):
            s.append(
                f'<rect x="{x - 8}" y="{y - 8}" width="16" height="16" rx="2" stroke="{"#90cdb5" if c == "black" else "#30745e"}" stroke-width=".8" stroke-dasharray="2 2" fill="none"/>'
            )
    for p in sorted(R):
        x, y = pos(p)
        s.append(
            f'<path d="M{x} {y - 9}L{x - 8} {y + 6}H{x + 8}Z" stroke="{"#fff" if b.get(p) == "black" else "#374b51"}" stroke-width="1.7" fill="none"/>'
        )
    for p in K:
        x, y = pos(p)
        s.append(
            f'<text x="{x}" y="{y + 5}" text-anchor="middle" font-weight="bold" font-size="14" fill="#b34432">K</text>'
        )
    if last and last != "pass":
        x, y = pos(last)
        s.append(
            f'<circle cx="{x}" cy="{y}" r="5" fill="none" stroke="#b85a36" stroke-width="2.4"/>'
        )
    s.append("</svg>")
    (src / f"assets/{name}.svg").write_text("".join(s), encoding="utf-8")


for id, f in fixtures.items():
    svg_board(f, id)
    for st in f.get("trace", {}).get("states", [])[1:]:
        svg_board(
            f,
            id + "-" + str(st["i"]),
            st["board"],
            st["R"],
            st["K"],
            f["trace"]["moves"][st["i"] - 1],
        )

# Additional annotated walkthroughs.
p = root / "fixtures/walkthroughs/cases.json"
walkthroughs = json.loads(p.read_text(encoding="utf-8")) if p.exists() else []
if walkthroughs:
    for case in walkthroughs:
        for row in case["analysis"]["rows"][1:]:
            s = row["state"]
            svg_board(
                fixtures[case["board"]],
                f"{case['id']}-{row['i']}",
                s["board"],
                s["R"],
                s["K"],
                row["move"],
            )


# Generate diagrams for optimal lines without an existing complete walkthrough.


for id, f in fixtures.items():
    line = f.get("optimal_line", [])
    if not line or line == f.get("trace", {}).get("moves"):
        continue
    if any(case["board"] == id and case["moves"] == line for case in walkthroughs):
        continue
    for i, s in enumerate(trace(f, line)[1:], start=1):
        svg_board(f, f"{id}-optimal-{i}", s["board"], s["R"], s["K"], line[i - 1])


def guide_position(fixture):
    """Use black for attack and white for defense in the reading guide."""
    return {
        **fixture,
        "black": fixture["white"],
        "white": fixture["black"],
        "q": fixture["q"],
        "targets": fixture["targets"],
        "defender": "white",
        "turn": "black",
    }


guide_ko = guide_position(fixtures["KO-001"])
svg_board(guide_ko, "guide-ko")
assert "ca" not in guide_ko["black"] + guide_ko["white"]
guide_reverse_ko = {
    **guide_ko,
    "title": titles["guide-ko-other-turn"],
    "white": [*guide_ko["white"], "ca"],
}
svg_board(guide_reverse_ko, "guide-ko-other-turn")
svg_board(guide_position(fixtures["KO-003"]), "guide-approach")
svg_board(guide_position(fixtures["KO-005"]), "guide-mannen")
