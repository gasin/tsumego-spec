"""Check structural and mathematical agreement between the two editions."""

import re
import unittest
from pathlib import Path
from tempfile import TemporaryDirectory
from unittest.mock import patch

from book.scripts.build import BOOK, TRANSLATION, build_book

ENGLISH = BOOK / "src"
VOLUMES = {"SUMMARY.md": "v3/", "SUMMARY-v2.md": "v2/", "SUMMARY-v1.md": ""}


def chapters(root, filename):
    summary = (root / filename).read_text(encoding="utf-8")
    return re.findall(r"\]\(([^)]+\.md)\)", summary)


def formulas(text):
    # The two labels in the calculation example are the only translated TeX.
    text = text.replace("有限列:", "Finite:").replace("周期列:", "Periodic:")
    return re.findall(r'<div class="math-display">(.*?)</div>', text, re.S)


def diagrams(text):
    return re.findall(
        r'data-line="([^"]+)"|data-ply="(\d+)"|src="[^"]*assets/([^"]+\.svg)"', text
    )


class EditionTests(unittest.TestCase):
    def test_v2_staging_is_independent_of_walk_order(self):
        for root in (ENGLISH, TRANSLATION):
            with self.subTest(language=root.name), TemporaryDirectory() as tmp:
                work = Path(tmp)
                # Force v1 examples to be visited after their v2 namesakes.
                files = sorted(root.rglob("*.md"), reverse=True)
                with patch.object(Path, "rglob", return_value=files), patch(
                    "book.scripts.build.subprocess.run"
                ):
                    build_book(work, root, work / "out", "SUMMARY-v2.md")
                staged = work / "src"
                expected = {p.relative_to(root / "v2") for p in (root / "v2").rglob("*.md")}
                expected.update([Path("SUMMARY.md"), Path("spec/formal-model.md")])
                self.assertEqual({p.relative_to(staged) for p in staged.rglob("*.md")}, expected)
                asset_dir = "../../assets/" if root == ENGLISH else "../../../src/assets/"
                for example in (root / "v2/examples").glob("*.md"):
                    actual = (staged / "examples" / example.name).read_text(encoding="utf-8")
                    original = example.read_text(encoding="utf-8")
                    self.assertEqual(actual, original.replace(asset_dir, "../assets/"), example.name)

    def test_chapter_order_and_files(self):
        paths = []
        for summary, prefix in VOLUMES.items():
            volume = chapters(ENGLISH, summary)
            self.assertTrue(volume)
            self.assertEqual(volume, chapters(TRANSLATION, summary))
            for path in volume:
                self.assertTrue(path.startswith(prefix), path)
            paths.extend(volume)
        for root in (ENGLISH, TRANSLATION):
            files = [
                p.relative_to(root).as_posix()
                for p in root.rglob("*.md")
                if p.name not in VOLUMES
            ]
            self.assertCountEqual(paths, files)

    def test_topic_index_matches_sidebar(self):
        for root, title in ((ENGLISH, "Specification topics"), (TRANSLATION, "仕様の各論")):
            with self.subTest(language=root.name):
                summary = (root / "SUMMARY.md").read_text(encoding="utf-8")
                part = summary.split(f"\n# {title}\n", 1)[1].split("\n# ", 1)[0]
                topics = re.findall(r"^- \[(.+?)\]\(v3/(.+?\.md)\)", part, re.M)
                self.assertTrue(topics)
                formal = (root / "v3/formal-model.md").read_text(encoding="utf-8")
                index = formal.split('<a id="topics"></a>', 1)[1].strip().split("\n\n", 1)[0]
                self.assertEqual(topics, re.findall(r"\[([^\]]+)\]\(([^)]+\.md)\)", index))

    def test_formulas_and_examples(self):
        for path in (path for summary in VOLUMES for path in chapters(ENGLISH, summary)):
            with self.subTest(path=path):
                en, ja = [
                    (root / path).read_text(encoding="utf-8")
                    for root in (ENGLISH, TRANSLATION)
                ]
                self.assertEqual(formulas(en), formulas(ja))
                if path.startswith(("examples/", "v2/", "v3/")):
                    self.assertEqual(diagrams(en), diagrams(ja))
                if path.startswith("examples/"):
                    tuples = r"\([−0-9/]+(?:, [−0-9/]+){3}\)"
                    self.assertEqual(re.findall(tuples, en), re.findall(tuples, ja))
                if path.startswith("v2/"):
                    tuples = r"\([−0-9/]+(?:, [−0-9/]+){4}\)"
                    self.assertEqual(re.findall(tuples, en), re.findall(tuples, ja))
                if path.startswith("v3/"):
                    tuples = r"\([−0-9/]+, [−0-9/]+\)"
                    self.assertEqual(re.findall(tuples, en), re.findall(tuples, ja))
