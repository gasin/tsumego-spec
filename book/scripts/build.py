"""Build the English book at the site root and its Japanese translation under ja/."""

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


def build_translation(work):
    # Both editions use the same configuration, styles and board geometry.
    config = (BOOK / "book.toml").read_text(encoding="utf-8")
    (work / "book.toml").write_text(
        config.replace('language = "en"', 'language = "ja"'), encoding="utf-8"
    )
    shutil.copyfile(BOOK / "style.css", work / "style.css")
    shutil.copytree(ASSETS, work / "src/assets")
    for source in TRANSLATION.rglob("*.md"):
        dest = work / "src" / source.relative_to(TRANSLATION)
        dest.parent.mkdir(parents=True, exist_ok=True)
        # Source links resolve on GitHub. Each published edition owns its assets.
        text = source.read_text(encoding="utf-8").replace("../src/assets/", "assets/")
        dest.write_text(text, encoding="utf-8")
    subprocess.run(["mdbook", "build", work, "-d", SITE / "ja"], check=True)


def link_editions(page, other, lang, label):
    href = Path(os.path.relpath(other, page.parent)).as_posix()
    link = f'<a class="edition" href="{href}" lang="{lang}" hreflang="{lang}" rel="alternate">{label}</a>'
    menu = '<div class="right-buttons">'
    html = page.read_text(encoding="utf-8")
    root = SITE / "ja" if page.is_relative_to(SITE / "ja") else SITE
    current = page.parent.name == "v2" or page == root / "index.html"
    if page == root / "index.html":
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
    if page.name != "print.html":
        target = root / ("introduction.html" if current else "v2/model.html")
        url = Path(os.path.relpath(target, page.parent)).as_posix()
        version = "v1" if current else "v2"
        link = f'<a class="edition" href="{url}">{version}</a>' + link
    if html.count(menu) != 1:
        raise ValueError(f"Missing or ambiguous mdBook menu in {page}")
    page.write_text(html.replace(menu, menu + link), encoding="utf-8")


def main():
    subprocess.run(["mdbook", "build", BOOK], check=True)
    with TemporaryDirectory() as directory:
        build_translation(Path(directory))

    for name, svg in render(english=True).items():
        (SITE / "assets" / f"{name}.svg").write_text(svg, encoding="utf-8")

    pages = [Path("index.html"), Path("print.html")]
    pages.extend(
        p.relative_to(ASSETS.parent).with_suffix(".html")
        for p in ASSETS.parent.rglob("*.md")
        if p.name != "SUMMARY.md"
    )
    for path in pages:
        en, ja = SITE / path, SITE / "ja" / path
        link_editions(en, ja, "ja", "日本語")
        link_editions(ja, en, "en", "English")


if __name__ == "__main__":
    main()
