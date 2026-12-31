"""Keep all three editions distinguishable."""

import json
import subprocess
import sys
import unittest
from fractions import Fraction
from pathlib import Path

from reference import load_boards, v2

ROOT = Path(__file__).resolve().parents[1]
VERSIONS = json.loads((ROOT / "versions.json").read_text())
BASE = VERSIONS["baseline"]
V2 = VERSIONS["v2"]
CURRENT = VERSIONS["current"]


class VersionTests(unittest.TestCase):
    def test_chapters(self):
        for edition in ("src", "ja"):
            for rules in (BASE, V2, CURRENT):
                chapter = ROOT / "book" / edition / rules["chapter"]
                self.assertIn(rules["version"], chapter.read_text(encoding="utf-8"))
        self.assertNotEqual(BASE["version"].split(".")[0], V2["version"].split(".")[0])
        self.assertEqual(BASE["ko_fields"], ["mu_p", "mu_k", "beta_p", "beta_k"])
        self.assertEqual(CURRENT["ko_fields"], ["effective_pass", "mu_k"])
        self.assertEqual(V2["ko_fields"], ["mu_p", "mu_k", "rho", "beta_p", "beta_k"])

    def test_sample_solvers(self):
        for edition, language in (("src", "en"), ("ja", "ja")):
            with self.subTest(edition=edition):
                folder = ROOT / "book" / edition
                archive = (folder / "sample-solver.md").read_text(encoding="utf-8")
                current = (folder / "v2/sample-solver.md").read_text(encoding="utf-8")
                self.assertIn("https://github.com/gasin/golver/tree/v1-web", archive)
                self.assertNotIn("golver.pages.dev", archive)
                self.assertIn(f"https://golver.pages.dev/solver/?lang={language}&example=mannen", current)

    def test_v2_reading_guide(self):
        expected = json.loads((ROOT / V2["fixtures"]).read_text())
        score = ", ".join(expected["KO-005"]["value"]).replace("-", "−")
        for edition in ("src", "ja"):
            with self.subTest(edition=edition):
                folder = ROOT / "book" / edition / "v2"
                guide = (folder / "reading-results.md").read_text(encoding="utf-8")
                self.assertIn(f"Ko ({score})", guide)
                formal = (folder / "formal-model.md").read_text(encoding="utf-8")
                self.assertIn(V2["version"], formal)
                self.assertNotIn(":stream-values", formal)

    def test_fixture_versions(self):
        expected = json.loads((ROOT / V2["fixtures"]).read_text())
        boards = {p.stem: json.loads(p.read_text()) for p in (ROOT / BASE["fixtures"]).glob("*.json")}
        self.assertEqual(boards.keys(), expected.keys())
        for case, f in boards.items():
            with self.subTest(case=case):
                current = expected[case]
                self.assertEqual(current["moves"].keys(), f["root_values"].keys())
                for v in [f.get("expected_value"), *f["root_values"].values()]:
                    if isinstance(v, list):
                        self.assertEqual(len(v), len(BASE["ko_fields"]))
                for v in [current["value"], *current["moves"].values()]:
                    if isinstance(v, list):
                        self.assertEqual(len(v), len(V2["ko_fields"]))
                        twice = 2 * Fraction(v[V2["ko_fields"].index("rho")])
                        self.assertGreaterEqual(twice, 0)
                        self.assertEqual(twice.denominator, 1)
                    else:
                        self.assertIn(v, ("Dead", "Alive"))

    def test_v2_order_and_escape(self):
        checker = ROOT / "proposals" / "pass-loop" / "verify.py"
        subprocess.run([sys.executable, str(checker), "--smoke"], check=True)

    def test_draft_2_regression(self):
        snapshot = ROOT / "proposals/pass-loop/validation/expected.json"
        before = json.loads(snapshot.read_text())
        after = json.loads((ROOT / V2["fixtures"]).read_text())
        boards = load_boards()
        for case, result in before.items():
            with self.subTest(case=case):
                self.assertEqual(result, {k: after[case][k] for k in ("value", "moves")})
                self.assertCountEqual(boards[case]["optimal_moves"], after[case]["optimal_moves"])

    def test_revisit(self):
        boards = load_boards()
        bent = boards["BENT-001"]
        pair = ["pass", "pass"]
        self.assertEqual(v2.analyze(bent, pair[:1])["reason"], "open")
        self.assertEqual(v2.analyze(bent, pair)["value"], "Dead")
        with self.assertRaisesRegex(ValueError, "after terminal"):
            v2.analyze(bent, pair + ["ab"])
        escaped = v2.analyze(bent, ["ab"] + pair)
        self.assertEqual(escaped["first_seen_at"], 1)
        self.assertEqual(escaped["ruling"], {"kind": "zero", "escaped": True})
        self.assertEqual(escaped["value"], ["1/2", "0", "0", "1/4", "0"])
        seki = v2.analyze(boards["SEKI-001"], pair)
        self.assertEqual(seki["ruling"], {"kind": "infinite"})
        self.assertEqual(seki["value"], "Alive")
        ko = v2.analyze(boards["KO-005"], pair)
        self.assertEqual(ko["ruling"], {"kind": "finite", "attack": 1, "defense": 2})
        direct = v2.analyze(boards["KO-001"], ["ba", "ca", "ba", "ca"])
        self.assertEqual(direct["reason"], "repetition")
        self.assertNotIn("ruling", direct)

    def test_cli(self):
        cli = [sys.executable, "-m", "reference"]
        output = subprocess.check_output(cli + ["KO-005"], cwd=ROOT, text=True)
        self.assertIn(output.strip(), (ROOT / "README.md").read_text(encoding="utf-8"))
        self.assertIn(CURRENT["version"], output)
        self.assertIn("KO-005  Ko (0, 1/2)", output)
        second = subprocess.check_output(cli + ["--spec", V2["version"], "KO-001"], cwd=ROOT, text=True)
        self.assertIn("KO-001  Ko (0, 1/2, 0, 0, 1/4)", second)
        unknown = subprocess.run(cli + ["--spec", "9.0.0"], cwd=ROOT, capture_output=True)
        self.assertNotEqual(unknown.returncode, 0)
        legacy = subprocess.check_output(
            cli + ["--spec", BASE["version"], "KO-001"], cwd=ROOT, text=True
        )
        self.assertIn("KO-001  Ko (0, 1/2, 0, 1/4)", legacy)
