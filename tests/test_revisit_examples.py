"""Cross-check the two editions against the recorded moves, positions and scores."""

import re
import unittest
from pathlib import Path

from book.scripts.render_boards import BOOK, render, svg_board
from reference import load_boards, trace, v2, v3
from reference.fixtures import read_json


class WorkedExamples(unittest.TestCase):
    edition = "v2"
    rules = v2

    @classmethod
    def setUpClass(cls):
        cls.boards = load_boards()
        cls.results = read_json(cls.edition + ".json")
        if cls.edition == "v3":
            cls.boards["KO-008"]["title"] = "Choosing A7"
        square = read_json("walkthroughs/carpenter.json")
        cls.boards["CARPENTER"] = square["board"]
        cls.results["CARPENTER"] = (square["solution"] if cls.edition == "v2"
                                    else read_json("walkthroughs/carpenter-v3.json"))
        cls.lines = read_json("walkthroughs/v2.json")

    def test_selected_variations(self):
        # Two examples illustrate a different optimal branch from the CLI.
        for name, line in self.lines["main"].items():
            result = self.rules.analyze(self.boards[name], line)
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
            # KO-005 still illustrates the same pass ruling even when
            # initiating the fight is the optimal third-edition opening.
            ruling = self.results[name].get("ruling")
            if ruling is None:
                self.assertEqual((self.edition, name), ("v3", "KO-005"))
                ruling = read_json("v2.json")[name]["ruling"]
            expected = 0 if ruling["kind"] == "zero" else ruling["attack"]
            self.assertEqual(delay, expected, name)

    def test_diagrams_and_scores(self):
        # The other edition uses the same assets, checked in test_editions.
        diagrams = render(english=True)
        seen = set()
        for page in (BOOK / "src" / self.edition / "examples").glob("*.md"):
            text = page.read_text(encoding="utf-8")
            name = Path(re.search(r'<img src="([^"]+)"', text)[1]).stem.removeprefix("v3-")
            self.assertNotIn(name, seen)
            seen.add(name)
            board, result = self.boards[name], self.results[name]
            for edition, language in (("src", "en"), ("ja", "ja")):
                path = BOOK / edition / self.edition / "examples" / page.name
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
                    corner = (6, 4) if name == "KO-005" and game == "auxiliary" else None
                    expected = svg_board(board, pos["board"], pos["R"], pos["K"], move, corner=corner)
                    self.assertEqual(diagrams[Path(image).stem], expected, image)
        self.assertEqual(seen, set(self.results) - {"CAP-001", "EXT-001", "LIVE-001"})


class ThirdEditionExamples(WorkedExamples):
    edition = "v3"
    rules = v3

    def test_opening_tables(self):
        for language in ("src", "ja"):
            for page in (BOOK / language / "v3/examples").glob("*.md"):
                text = page.read_text(encoding="utf-8")
                name = Path(re.search(r'<img src="([^"]+)"', text)[1]).stem.removeprefix("v3-")
                if name == "CARPENTER":
                    continue
                table = text.split("## ")[-1]
                moves, optimal = {}, []
                for names, value in re.findall(r"^\| (.*?) \| (.*?) \|$", table, re.M)[2:]:
                    for m in re.split(r", |、", names.strip("*")):
                        m = "pass" if m in ("Pass", "パス") else m
                        self.assertNotIn(m, moves)
                        if names.startswith("**"):
                            optimal.append(m)
                        if "(" in value:
                            moves[m] = value.split("(")[1][:-1].replace("−", "-").split(", ")
                        else:
                            moves[m] = {"死に": "Dead", "生き": "Alive"}.get(value, value)
                self.assertEqual(moves, self.results[name]["moves"], page)
                self.assertCountEqual(optimal, self.results[name]["optimal_moves"], page)

    def test_carpenter_variations(self):
        # Use the supplied auxiliary delays. The large board is outside
        # the public minimax suite. Check legal play, first revisit and
        # projected resources for all three comparisons in the book.
        board = self.boards["CARPENTER"]
        solution = self.results["CARPENTER"]
        lines = [
            (solution["line"], 4, (2, 3)),
            (["ie", "id", "if", "pass", "pass"], 3, (4, 5)),
            ("pass ie hi ii hi ge gg ii hi ii".split(), 8, None),
        ]
        for moves, start, delays in lines:
            positions = trace(board, moves)
            configs = [(p["board"], p["turn"], p["R"], p["K"]) for p in positions]
            for j, c in enumerate(configs[:-1]):
                self.assertNotIn(c, configs[:j])
            self.assertEqual(configs[start], configs[-1])
            events = []
            for m, p in zip(moves, positions):
                sign = 1 if p["turn"] == board["defender"] else -1
                events.append((sign if m == "pass" else 0, -sign if m in p["K"] else 0))
            if delays:
                # The only auxiliary graph edge consulted by cycle is the
                # pairing pass. Assign index 0 to A and index 1 to D.
                rows = [(False, None, [(1, False, True)]), (True, None, [(0, False, True)])]
                i = int(positions[start]["turn"] == board["defender"])
            else:
                rows, i = [], 0
            score = v3.cycle(rows, (delays, set()), i, events, start)
            self.assertEqual(v3.encode(score), solution["moves"][moves[0]])
        self.assertCountEqual(solution["optimal_moves"], ["hi", "ie"])
