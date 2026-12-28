"""Build independent English and Japanese books for the current and archived rules."""

import os
from pathlib import Path
import re
import shutil
import subprocess
from tempfile import TemporaryDirectory
from urllib.parse import urljoin

from .render_boards import ASSETS, BOOK, render

SITE = BOOK / "book"
TRANSLATION = BOOK / "ja"


def build_book(work, source, target, summary):
    config = (BOOK / "book.toml").read_text(encoding="utf-8")
    if source == TRANSLATION:
        config = config.replace('language = "en"', 'language = "ja"')
    if summary == "SUMMARY-v1.md":
        config = config.replace('title = "Tsumego Specification"', 'title = "Tsumego Specification · 1.0.0"')
    (work / "book.toml").write_text(config, encoding="utf-8")
    shutil.copyfile(BOOK / "style.css", work / "style.css")
    shutil.copytree(ASSETS, work / "src/assets")
    # Both books use the same source for the board rules and closed forms.
    # Only chapters listed in this volume's summary enter its TOC, search and print.
    for chapter in source.rglob("*.md"):
        if chapter.name.startswith("SUMMARY"):
            continue
        dest = work / "src" / chapter.relative_to(source)
        dest.parent.mkdir(parents=True, exist_ok=True)
        text = chapter.read_text(encoding="utf-8").replace("../src/assets/", "assets/")
        dest.write_text(text, encoding="utf-8")
    shutil.copyfile(source / summary, work / "src/SUMMARY.md")
    subprocess.run(["mdbook", "build", work, "-d", target], check=True)


def link_editions(page, other, lang, label, root):
    href = Path(os.path.relpath(other, page.parent)).as_posix()
    link = f'<a class="edition" href="{href}" lang="{lang}" hreflang="{lang}" rel="alternate">{label}</a>'
    menu = '<div class="right-buttons">'
    html = page.read_text(encoding="utf-8")
    current = root in (SITE, SITE / "ja")
    if current and page == root / "index.html":
        # mdBook copies the first chapter here, one directory above v2/model.html.
        before, main = html.split("<main>", 1)
        article, after = main.split("</main>", 1)
        article = re.sub(
            r'((?:src|href)=")(?!#)([^"]+)"',
            lambda m: m[1] + urljoin("v2/model.html", m[2]) + '"',
            article,
        )
        html = before + "<main>" + article + "</main>" + after
    if current:
        html = html.replace("<body>", '<body class="v2">')
    if html.count(menu) != 1:
        raise ValueError(f"Missing or ambiguous mdBook menu in {page}")
    page.write_text(html.replace(menu, menu + link), encoding="utf-8")


def redirect_legacy_page(page, archive):
    # Preserve bookmarks, including links to individual definitions.
    url = Path(os.path.relpath(archive, page.parent)).as_posix()
    page.parent.mkdir(parents=True, exist_ok=True)
    page.write_text(
        '<!doctype html><meta charset="utf-8"><title>Tsumego Specification · 1.0.0</title>\n'
        f'<script>location.replace("{url}" + location.search + location.hash)</script>\n'
        f'<a href="{url}">Tsumego Specification · 1.0.0</a>\n',
        encoding="utf-8",
    )


def main():
    diagrams = render(english=True)
    for root, summary in ((SITE, "SUMMARY.md"), (SITE / "v1", "SUMMARY-v1.md")):
        for source, target in ((ASSETS.parent, root), (TRANSLATION, root / "ja")):
            with TemporaryDirectory() as directory:
                build_book(Path(directory), source, target, summary)
        for name, svg in diagrams.items():
            (root / "assets" / f"{name}.svg").write_text(svg, encoding="utf-8")

        chapters = re.findall(r"\]\(([^)]+\.md)\)", (ASSETS.parent / summary).read_text(encoding="utf-8"))
        pages = [Path(chapter).with_suffix(".html") for chapter in chapters]
        for path in [Path("index.html"), Path("print.html"), *pages]:
            en, ja = root / path, root / "ja" / path
            link_editions(en, ja, "ja", "日本語", root)
            link_editions(ja, en, "en", "English", root / "ja")
        if root != SITE:
            for path in pages:
                redirect_legacy_page(SITE / path, root / path)
                redirect_legacy_page(SITE / "ja" / path, root / "ja" / path)


if __name__ == "__main__":
    main()
