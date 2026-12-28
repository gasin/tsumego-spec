"""Cross-check the two editions against the recorded moves, positions and scores."""

import re
import unittest
from pathlib import Path

from book.scripts.render_boards import BOOK, render, svg_board
from reference import load_boards, trace
from reference.fixtures import read_json
from reference.v2 import analyze


class WorkedExamples(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.boards = load_boards()
        cls.results = read_json("v2.json")
        square = read_json("walkthroughs/carpenter.json")
        cls.boards["CARPENTER"] = square["board"]
        cls.results["CARPENTER"] = square["solution"]
        cls.lines = read_json("walkthroughs/v2.json")

    def test_selected_variations(self):
        # Two examples illustrate a different optimal branch from the CLI.
        for name, line in self.lines["main"].items():
            result = analyze(self.boards[name], line)
            self.assertEqual(result["first_seen_at"], 0)
            self.assertEqual(result["value"], self.results[name]["value"])
            self.assertIn(line[0], self.results[name]["optimal_moves"])

    def test_auxiliary_lines(self):
        # Trace board events only. These examples start with the attacker
        # and finish by capture, with only the attacker allowed to pay.
        for name, moves in self.lines["auxiliary"].items():
            board = self.boards[name]
            positions = trace(board, moves)
            self.assertEqual(positions[-1]["outcome"], "Dead")
            self.assertNotEqual(board["turn"], board["defender"])
            delay, passes = 0, 0
            for pos, move in zip(positions, moves):
                defense = pos["turn"] == board["defender"]
                if move in pos["K"]:
                    self.assertFalse(defense)
                    if not delay:
                        delay = 1 + passes
                if defense and move == "pass":
                    passes += 1
            ruling = self.results[name]["ruling"]
            expected = 0 if ruling["kind"] == "zero" else ruling["attack"]
            self.assertEqual(delay, expected, name)

    def test_diagrams_and_scores(self):
        # The other edition uses the same assets, checked in test_editions.
        diagrams = render(english=True)
        seen = set()
        for page in (BOOK / "src/v2/examples").glob("*.md"):
            text = page.read_text(encoding="utf-8")
            name = Path(re.search(r'<img src="([^"]+)"', text)[1]).stem
            self.assertNotIn(name, seen)
            seen.add(name)
            board, result = self.boards[name], self.results[name]
            for edition, language in (("src", "en"), ("ja", "ja")):
                path = BOOK / edition / "v2/examples" / page.name
                content = path.read_text(encoding="utf-8")
                self.assertIn(f"https://golver.pages.dev/solver/?lang={language}", content)
                score = result["value"]
                if isinstance(score, list):
                    score = "(" + ", ".join(score).replace("-", "−") + ")"
                elif language == "ja":
                    score = {"Alive": "生き", "Dead": "死に"}[score]
                self.assertIn(score, content.split("</strong>", 1)[0])
            for game in ("main", "auxiliary"):
                line = self.lines[game].get(name, result["line"] if game == "main" else [])
                # Two passes restore the diagram already shown. The two
                # variants of mannen-ko share the final moves of KO-005.
                if game == "main" and line[-2:] == ["pass", "pass"]:
                    line = line[:-2]
                if game == "auxiliary" and name in ("KO-006", "KO-007"):
                    line = line[:5]
                if not line:
                    continue
                marker = f'data-line="{name}" data-game="{game}"'
                self.assertIn(marker, text)
                sequence = text.split(marker)[1].split("</div>")[0]
                images = re.findall(r'<img src="([^"]+)"', sequence)
                self.assertEqual(len(images), len(line), page)
                for move, pos, image in zip(line, trace(board, line)[1:], images):
                    corner = (6, 4) if name == "KO-005" else None
                    expected = svg_board(board, pos["board"], pos["R"], pos["K"], move, corner=corner)
                    self.assertEqual(diagrams[Path(image).stem], expected, image)
        self.assertEqual(seen, set(self.results) - {"CAP-001", "EXT-001", "LIVE-001"})
