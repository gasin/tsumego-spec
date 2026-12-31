"""Cross-check the two editions against the recorded moves, positions and scores."""

import base64
import json
import re
import zlib
import unittest
from pathlib import Path

from book.scripts.example_viewer import PROBLEMS, examples, summary_table
from book.scripts.render_boards import BOOK, render, svg_board
from reference import load_boards, trace, v2, v3
from reference.arena import analyze_graph, graph
from reference.fixtures import read_json


class WorkedExamples(unittest.TestCase):
    edition = "v2"
    rules = v2

    @classmethod
    def setUpClass(cls):
        cls.boards = load_boards()
        cls.results = read_json(cls.edition + ".json")
        if cls.edition == "v3":
            chosei = read_json("walkthroughs/chosei-v3.json")
            cls.boards["CHOSEI-001"] = chosei["board"]
            cls.results["CHOSEI-001"] = chosei["solution"]
        square = read_json("walkthroughs/carpenter.json")
        cls.boards["CARPENTER"] = square["board"]
        cls.results["CARPENTER"] = (square["solution"] if cls.edition == "v2"
                                    else read_json("walkthroughs/carpenter-v3.json"))
        cls.lines = read_json("walkthroughs/v2.json")
        if cls.edition == "v3":
            cls.lines["main"]["CHOSEI-001"] = cls.results["CHOSEI-001"]["line"]

    def test_selected_variations(self):
        # The CLI keeps the original benchmark, even when the book shows a variant.
        boards = load_boards()
        results = read_json(self.edition + ".json")
        for name, line in read_json("walkthroughs/v2.json")["main"].items():
            result = self.rules.analyze(boards[name], line)
            self.assertEqual(result["first_seen_at"], 0)
            self.assertEqual(result["value"], results[name]["value"])
            self.assertIn(line[0], results[name]["optimal_moves"])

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

    def test_chapter_variations(self):
        ko = self.boards["KO-001"]
        states = trace(ko, "ba ca ba ca".split())
        self.assertNotIn("ca", states[0]["board"])
        self.assertEqual(states[2]["board"]["ca"], "black")
        for key in ("board", "turn", "K", "R"):
            self.assertEqual(states[2][key], states[4][key])
        passed = v3.analyze(ko, "ba ca pass pass pass".split())
        self.assertEqual(passed["first_seen_at"], 3)
        self.assertEqual(passed["ruling"], {"kind": "infinite"})
        self.assertEqual(passed["value"], "Alive")
        initiated = v3.analyze(self.boards["KO-006"], "aa pass da ba aa ba".split())
        self.assertEqual(initiated["first_seen_at"], 4)
        self.assertEqual(initiated["value"], ["1", "1/2"])

    def test_bent_four_counterexample(self):
        labels = []
        rows = graph(self.boards["BENT-001"], labels=labels)
        delay, kill = analyze_graph(rows)
        moves = self.lines["auxiliary"]["BENT-001"]
        self.assertEqual(moves[:6], "ab da ba aa ab pass".split())
        i = 0
        for move in moves[:5]:
            i = rows[i][2][labels[i].index(move)][0]
        self.assertEqual(delay[i], 0)
        self.assertNotIn(i, kill)
        child, paid, _ = rows[i][2][labels[i].index("aa")]
        self.assertTrue(paid)
        self.assertEqual(delay[child], 1)

    def test_golver_chosei(self):
        board = self.boards["CHOSEI-001"]
        original = load_boards()["CHOSEI-001"]
        self.assertEqual(set(board["white"]), set(original["white"]) | {"ib"})
        self.assertEqual(set(board["q"]), set(original["q"]) | {"ga", "ha", "ia"})
        self.assertEqual(set(board["black"]), set(original["black"]) - {"ca"})
        self.assertEqual(board["turn"], "black")
        for key in ("size", "targets", "defender"):
            self.assertEqual(board[key], original[key])
        solution = self.results["CHOSEI-001"]
        line = read_json("walkthroughs/v2.json")["main"]["CHOSEI-001"]
        self.assertEqual(solution["line"], line[-1:] + line[:-1])
        states = trace(board, solution["line"])
        for key in ("board", "turn", "R", "K"):
            self.assertEqual(states[0][key], states[-1][key])
        self.assertEqual(states[-1]["outcome"], "Alive")
        self.assertEqual(solution["optimal_moves"], ["ca"])
        for lang in ("en", "ja"):
            text = summary_table(lang)
            packed = re.search(r'#v1=([\w-]+)', text)[1]
            sgf, _, moves = json.loads(zlib.decompress(base64.urlsafe_b64decode(packed + "===")))
            self.assertFalse(moves)
            self.assertIn("SZ[9]PL[B]", sgf)
            for field, prop in (("black", "AB"), ("white", "AW"), ("q", "XQ"), ("targets", "TR")):
                points = re.search(prop + r"((?:\[[a-z]{2}\])+)", sgf)[1]
                self.assertCountEqual(re.findall("[a-z]{2}", points), board[field])
            chosei = next(item for item in examples(lang) if item["id"] == "chosei")
            self.assertEqual(chosei["link"], f"https://golver.pages.dev/solver/?lang={lang}#v1={packed}")

    def test_diagrams_and_scores(self):
        items = examples()
        self.assertEqual(len(items), 7)
        for item, (slug, name, ja, _) in zip(items, PROBLEMS):
            self.assertEqual((item["id"], item["title"]), (slug, ja))
            result = self.results[name]
            score = result["value"]
            if isinstance(score, list):
                score = "コウ (" + ", ".join(score).replace("-", "−") + ")"
            else:
                score = {"Alive": "生き", "Dead": "死に"}[score]
            self.assertEqual(item["value"], score)
            lines = [self.lines["main"].get(name, result["line"])]
            if name in self.lines["auxiliary"]:
                lines.append(self.lines["auxiliary"][name])
            self.assertEqual(len(item["lines"]), len(lines))
            for frames, moves in zip(item["lines"], lines):
                self.assertEqual([f["move"] for f in frames], [""] + moves)
                for frame, pos in zip(frames, trace(self.boards[name], moves)):
                    for key, field in (("b", "board"), ("target", "R"), ("ko", "K"), ("turn", "turn")):
                        self.assertEqual(frame[key], pos[field])
                    self.assertTrue(frame["comment"].strip())

    def test_bilingual_viewer(self):
        english, japanese = examples("en"), examples("ja")
        self.assertEqual(len(english), len(japanese))
        for en, ja in zip(english, japanese):
            for key in ("id", "size", "q", "best"):
                self.assertEqual(en[key], ja[key])
            self.assertEqual(len(en["lines"]), len(ja["lines"]))
            for line, original in zip(en["lines"], ja["lines"]):
                self.assertEqual(len(line), len(original))
                for frame, reference in zip(line, original):
                    comment = frame["comment"]
                    self.assertTrue(comment.strip())
                    self.assertNotRegex(comment, r"[ぁ-ヿ一-鿿]")
                    self.assertNotEqual(comment, reference["comment"])
                    self.assertEqual(frame, dict(reference, comment=comment))

    def test_opening_tables(self):
        for lang in ("ja", "en"):
            table = summary_table(lang)
            for item, (slug, name, _, _) in zip(examples(lang), PROBLEMS):
                self.assertEqual(item["best"], self.results[name]["optimal_moves"])
                self.assertIn(f'https://golver.pages.dev/solver/?lang={lang}', item["link"])
                row, = [r for r in table.splitlines() if f'id="{slug}"' in r]
                self.assertIn(item["link"], row)
                self.assertIn(item["value"], row)
                self.assertIn(item["title"], row)
                for move in self.results[name]["optimal_moves"]:
                    label = "パス" if lang == "ja" else "Pass"
                    if move != "pass":
                        label = move[0].upper() + str(item["size"] - (ord(move[1]) - ord("a")))
                    self.assertIn(label, row.split("|")[-2])

    def test_carpenter_variations(self):
        # Use the supplied auxiliary delays. The large board is outside
        # the public minimax suite. Check legal play, first revisit and
        # projected resources for all three recorded comparisons.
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
