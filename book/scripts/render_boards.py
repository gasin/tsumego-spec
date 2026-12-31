"""Generate the shared board diagrams with python3 -m book.scripts.render_boards."""

import html
import json
from pathlib import Path

from reference import load_boards, trace
from reference.board import allowed, state, xy
from reference.fixtures import read_json

BOOK = Path(__file__).resolve().parents[1]
ASSETS = BOOK / "src/assets"
COLUMNS = "ABCDEFGHJKLMNOPQRST"


def svg_board(f, b=None, R=None, K=(), last=None, *, corner=None, golver=False):
    b = state(f) if b is None else b
    R = set(f["targets"] if R is None else R)
    n = f["size"]
    Q = allowed(f)
    step = 32
    pad = 29
    w = 2 * pad + (n - 1) * step
    h = w + 10

    # A close-up changes only the viewport. Captures still use the full board.
    width, height = w, h
    if corner:
        cols, rows = corner
        width, height = pad + cols * step - step // 2, pad + rows * step - step // 2

    def pos(p):
        x, y = xy(p)
        return pad + x * step, pad + y * step

    s = [
        f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {width} {height}" role="img"><title>{html.escape(f["title"])}</title><rect width="100%" height="100%" rx="4" fill="#f6e5c5"/>'
    ]
    for i in range(n):
        k = pad + i * step
        col = COLUMNS[i] if golver else chr(97 + i)
        row = n - i if golver else chr(97 + i)
        s.append(
            f'<path d="M{pad} {k}H{w - pad} M{k} {pad}V{w - pad}" stroke="#806746" stroke-width="1"/><text x="{k}" y="15" font-size="10" text-anchor="middle" fill="#6b5a42">{col}</text><text x="12" y="{k + 4}" font-size="10" text-anchor="middle" fill="#6b5a42">{row}</text>'
        )
    s.append(
        f'<rect x="{pad}" y="{pad}" width="{(n - 1) * step}" height="{(n - 1) * step}" fill="none" stroke="#72583a" stroke-width="1.6"/>'
    )
    for p in sorted(Q):
        x, y = pos(p)
        s.append(
            f'<rect x="{x - 10}" y="{y - 10}" width="20" height="20" rx="3" fill="none" stroke="#2f7564" stroke-width="1.2" stroke-dasharray="2 2"/>'
        )
    for p, c in b.items():
        x, y = pos(p)
        s.append(
            f'<circle cx="{x}" cy="{y}" r="14.1" fill="{"#222b2d" if c == "black" else "#fffdf8"}" stroke="{"#101719" if c == "black" else "#a69b85"}" stroke-width="1"/>'
        )
        if p in Q:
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
    return "".join(s)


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


def optimal_prefix(name, board, variations):
    """Prefer a matching recorded trace, then an annotated variation."""
    line = board["optimal_line"]
    if line == board.get("trace", {}).get("moves"):
        return name
    for case in variations:
        if case["board"] == name and case["moves"] == line:
            return case["id"]
    return f"{name}-optimal"


def render(*, english=False):
    if english:
        titles = {"guide-ko-other-turn": "Direct ko, attacker captures first"}
    else:
        titles = json.loads((BOOK / "diagram-titles.json").read_text(encoding="utf-8"))
    fixtures = {
        key: {**f, "title": titles.get(key, f["title"])}
        for key, f in load_boards().items()
    }
    variations = read_json("walkthroughs/cases.json")
    images = {}

    def add(f, name, *args):
        if not name or Path(name).name != name or name in images:
            raise ValueError(f"Invalid or duplicate diagram name {name}")
        images[name] = svg_board(f, *args, golver=name.startswith("v3-"))

    def sequence(f, prefix, moves):
        for i, s in enumerate(trace(f, moves)[1:], start=1):
            add(f, f"{prefix}-{i}", s["board"], s["R"], s["K"], moves[i - 1])

    for name, f in fixtures.items():
        add(f, name)
        if "trace" in f:
            sequence(f, name, f["trace"]["moves"])
        prefix = optimal_prefix(name, f, variations)
        if prefix == f"{name}-optimal":
            sequence(f, prefix, f["optimal_line"])
    for case in variations:
        sequence(fixtures[case["board"]], case["id"], case["moves"])
    guide_ko = guide_position(fixtures["KO-001"])
    add(guide_ko, "guide-ko")
    assert "ca" not in guide_ko["black"] + guide_ko["white"]
    guide_reverse_ko = {
        **guide_ko,
        "title": titles["guide-ko-other-turn"],
        "white": [*guide_ko["white"], "ca"],
    }
    add(guide_reverse_ko, "guide-ko-other-turn")
    add(guide_position(fixtures["KO-003"]), "guide-approach")
    add(guide_position(fixtures["KO-005"]), "guide-mannen")

    # Main-game variations that need additional board diagrams in the second edition.
    square = read_json("walkthroughs/carpenter.json")
    board = dict(square["board"], title="A complex example" if english else "複雑な例")
    add(board, "CARPENTER")
    sequence(board, "CARPENTER", square["solution"]["line"][:4])
    sequence(fixtures["KO-004"], "v2-KO-004", read_json("v2.json")["KO-004"]["line"])

    # Use Golver coordinates throughout v3. The archived volumes use SGF labels.
    # Both diagrams include White A3. Only the liberty at A2 changes.
    capture = dict(fixtures["CAP-001"], q=["aa", "ab"])
    add(capture, "v3-CAP-001")
    sequence(capture, "v3-CAP-001", ["ab"])
    add(dict(fixtures["EXT-001"], q=["aa"]), "v3-EXT-001")
    for name in ("LIVE-001", "SEKI-001", "KO-001", "KO-002", "KO-005", "BENT-001"):
        add(fixtures[name], f"v3-{name}")
    title = "Ten-thousand-year ko 2" if english else "万年コウ2"
    add(dict(fixtures["KO-006"], title=title), "v3-KO-006")
    sequence(fixtures["KO-001"], "v3-KO-001", fixtures["KO-001"]["trace"]["moves"][:2])

    # Start the Golver sample one ply earlier, with Black to play at C9.
    # Keep the shared CHOSEI-001 benchmark diagrams for the archived editions.
    chosei = read_json("walkthroughs/chosei-v3.json")
    board = dict(chosei["board"], title=fixtures["CHOSEI-001"]["title"])
    add(board, "v3-CHOSEI-001")

    # An auxiliary line starts with empty history. Stop at the first payment
    # for the two variants, whose remaining capture is shown in KO-005.
    auxiliary = read_json("walkthroughs/v2.json")["auxiliary"]
    for name in ("KO-006", "KO-007", "BENT-001"):
        line = auxiliary[name]
        sequence(fixtures[name], f"aux-{name}", line if name == "BENT-001" else line[:5])

    # KO-005, from the attacker start to the first payment and capture.
    f = fixtures["KO-005"]
    moves = auxiliary["KO-005"]
    for i, pos in enumerate(trace(f, moves)):
        if i in (2, 3):
            add(f, f"v3-mannen-{i}", pos["board"], pos["R"], pos["K"], moves[i - 1])
        images[f"v2-mannen-{i}"] = svg_board(
            f, pos["board"], pos["R"], pos["K"], moves[i - 1] if i else None,
            corner=(6, 4),
        )

    return images


if __name__ == "__main__":
    for name, svg in render().items():
        (ASSETS / f"{name}.svg").write_bytes(svg.encode("utf-8"))
