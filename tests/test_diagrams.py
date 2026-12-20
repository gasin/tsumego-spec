import re
import unittest

from book.scripts.render_boards import ASSETS, optimal_prefix, render
from reference import load_boards
from reference.fixtures import read_json


def check_diagram_sequences(solved, walkthroughs, examples):
    sources = {id: (id, f["optimal_line"]) for id, f in solved.items()}
    sources.update({w["id"]: (w["board"], w["moves"]) for w in walkthroughs})
    seen = set()

    for page in examples.glob("*.md"):
        check_page(
            page, page.read_text(encoding="utf-8"), sources, seen, solved, walkthroughs
        )
    unpublished = {"CAP-001", "EXT-001", "LIVE-001"}
    assert {
        id for id, f in solved.items() if f["optimal_line"] and id not in unpublished
    } <= seen


def check_page(page, text, sources, seen, solved, walkthroughs):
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
        prefix = (
            optimal_prefix(board, solved[board], walkthroughs) if id == board else id
        )
        for ply, figure in enumerate(figures):
            assert (page.parent / figure).is_file(), (page, id, figure)
            assert ply == 0 or figure == f"../assets/{prefix}-{ply}.svg", (
                page,
                id,
                figure,
            )
        seen.add(id)


class DiagramTests(unittest.TestCase):
    def test_generated_assets(self):
        for name, svg in render().items():
            with self.subTest(diagram=name):
                self.assertEqual(
                    (ASSETS / f"{name}.svg").read_bytes(),
                    svg.encode("utf-8"),
                    "Run python3 -m book.scripts.render_boards",
                )

    def test_sequences(self):
        check_diagram_sequences(
            load_boards(),
            read_json("walkthroughs/cases.json"),
            ASSETS.parent / "examples",
        )

    def test_reject_wrong_board_at_same_ply(self):
        path = ASSETS.parent / "examples/ko.md"
        text = path.read_text(encoding="utf-8").replace(
            "KO-001-1.svg", "CAP-001-1.svg", 1
        )
        boards = load_boards()
        sources = {"KO-001": ("KO-001", boards["KO-001"]["optimal_line"])}
        with self.assertRaisesRegex(AssertionError, "CAP-001-1.svg"):
            check_page(path, text, sources, set(), boards, [])
