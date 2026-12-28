"""Keep the default four-field spec and the five-field draft distinguishable."""

import json
import subprocess
import sys
import unittest
from fractions import Fraction
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
VERSIONS = json.loads((ROOT / "versions.json").read_text())
BASE = VERSIONS["baseline"]
DRAFT = VERSIONS["draft"]


class VersionTests(unittest.TestCase):
    def test_chapters(self):
        for edition in ("src", "ja"):
            for rules in (BASE, DRAFT):
                chapter = ROOT / "book" / edition / rules["chapter"]
                self.assertIn(rules["version"], chapter.read_text(encoding="utf-8"))
        self.assertNotEqual(BASE["version"].split(".")[0], DRAFT["version"].split(".")[0])
        self.assertEqual(BASE["ko_fields"], ["mu_p", "mu_k", "beta_p", "beta_k"])
        self.assertEqual(DRAFT["ko_fields"], ["mu_p", "mu_k", "rho", "beta_p", "beta_k"])

    def test_draft_reading_guide(self):
        expected = json.loads((ROOT / DRAFT["fixtures"]).read_text())
        score = ", ".join(expected["KO-005"]["value"]).replace("-", "−")
        for edition in ("src", "ja"):
            with self.subTest(edition=edition):
                folder = ROOT / "book" / edition / "v2"
                guide = (folder / "reading-results.md").read_text(encoding="utf-8")
                self.assertIn(f"Ko ({score})", guide)
                formal = (folder / "formal-model.md").read_text(encoding="utf-8")
                self.assertIn(DRAFT["version"], formal)
                self.assertNotIn(":stream-values", formal)

    def test_fixture_versions(self):
        expected = json.loads((ROOT / DRAFT["fixtures"]).read_text())
        boards = {p.stem: json.loads(p.read_text()) for p in (ROOT / BASE["fixtures"]).glob("*.json")}
        self.assertEqual(boards.keys(), expected.keys())
        for case, f in boards.items():
            with self.subTest(case=case):
                draft = expected[case]
                self.assertEqual(draft["moves"].keys(), f["root_values"].keys())
                for v in [f.get("expected_value"), *f["root_values"].values()]:
                    if isinstance(v, list):
                        self.assertEqual(len(v), len(BASE["ko_fields"]))
                for v in [draft["value"], *draft["moves"].values()]:
                    if isinstance(v, list):
                        self.assertEqual(len(v), len(DRAFT["ko_fields"]))
                        twice = 2 * Fraction(v[DRAFT["ko_fields"].index("rho")])
                        self.assertGreaterEqual(twice, 0)
                        self.assertEqual(twice.denominator, 1)
                    else:
                        self.assertIn(v, ("Dead", "Alive"))

    def test_draft_order_and_escape(self):
        checker = ROOT / "proposals" / "pass-loop" / "verify.py"
        subprocess.run([sys.executable, str(checker), "--smoke"], check=True)

    def test_draft_smoke(self):
        checker = ROOT / "proposals" / "pass-loop" / "validate.py"
        output = subprocess.check_output(
            [sys.executable, str(checker), "BENT-001", "KO-001", "KO-005"], text=True
        )
        for edition in ("src", "ja"):
            page = ROOT / "book" / edition / "v2" / "sample-solver.md"
            self.assertIn(output.strip(), page.read_text(encoding="utf-8"))
        self.assertIn(DRAFT["version"], output)
        self.assertIn("BENT-001 Dead", output)
        self.assertIn("KO-005 ['-1/2', '0', '3/2', '-1/4', '0']", output)
