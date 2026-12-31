"""Build independent English and Japanese books for the current and archived rules."""

import os
from pathlib import Path
import re
import shutil
import subprocess
from tempfile import TemporaryDirectory
from urllib.parse import urljoin

from .example_viewer import embed, summary_table
from .render_boards import ASSETS, BOOK, render

SITE = BOOK / "book"
TRANSLATION = BOOK / "ja"


def build_book(work, source, target, summary):
    config = (BOOK / "book.toml").read_text(encoding="utf-8")
    if source == TRANSLATION:
        config = config.replace('language = "en"', 'language = "ja"')
    if summary != "SUMMARY.md":
        version = "1.0.0" if summary == "SUMMARY-v1.md" else "2.0.0"
        config = config.replace('title = "Tsumego Specification"', f'title = "Tsumego Specification · {version}"')
    (work / "book.toml").write_text(config, encoding="utf-8")
    shutil.copyfile(BOOK / "style.css", work / "style.css")
    skip = None if summary == "SUMMARY.md" else shutil.ignore_patterns("v3-*.svg")
    shutil.copytree(ASSETS, work / "src/assets", ignore=skip)
    # Serve the archived chapters at their original /v2/ and /ja/v2/ URLs.
    archive = summary == "SUMMARY-v2.md"
    # Only chapters listed in this volume's summary enter its TOC, search and print.
    for chapter in source.rglob("*.md"):
        if chapter.name.startswith("SUMMARY"):
            continue
        rel = chapter.relative_to(source)
        # Flattening v2/ would let v1 chapters overwrite identically named files.
        # The only shared Markdown source is the formal model's include file.
        if archive and rel.parts[0] != "v2" and rel != Path("spec/formal-model.md"):
            continue
        text = chapter.read_text(encoding="utf-8").replace("../src/assets/", "assets/")
        if summary == "SUMMARY.md" and rel.as_posix() == "v3/examples.md":
            lang = "ja" if source == TRANSLATION else "en"
            text = text.replace("<!-- example-list -->", summary_table(lang))
        if archive and rel.parts[0] == "v2":
            rel = rel.relative_to("v2")
            text = text.replace("../assets/", "assets/").replace("../spec/", "spec/")
        dest = work / "src" / rel
        dest.parent.mkdir(parents=True, exist_ok=True)
        dest.write_text(text, encoding="utf-8")
    toc = (source / summary).read_text(encoding="utf-8")
    if archive:
        toc = toc.replace("](v2/", "](")
    (work / "src/SUMMARY.md").write_text(toc, encoding="utf-8")
    subprocess.run(["mdbook", "build", work, "-d", target], check=True)


def link_editions(page, other, lang, label, root):
    href = Path(os.path.relpath(other, page.parent)).as_posix()
    link = f'<a class="edition" href="{href}" lang="{lang}" hreflang="{lang}" rel="alternate">{label}</a>'
    menu = '<div class="right-buttons">'
    html = page.read_text(encoding="utf-8")
    current = root in (SITE, SITE / "ja")
    if current and page == root / "index.html":
        # mdBook copies the first chapter here, one directory above v3/model.html.
        before, main = html.split("<main>", 1)
        article, after = main.split("</main>", 1)
        article = re.sub(
            r'((?:src|href)=")(?!#)([^"]+)"',
            lambda m: m[1] + urljoin("v3/model.html", m[2]) + '"',
            article,
        )
        html = before + "<main>" + article + "</main>" + after
    if current or root.name == "v2":
        html = html.replace("<body>", '<body class="first-revisit">')
    # Keep a route to each independent search index from the landing page.
    if page == root / "index.html" or (current and page == root / "v3/model.html"):
        volumes = ((SITE / "v1/ja", SITE / "ja/v2", SITE / "ja") if lang == "en"
                   else (SITE / "v1", SITE / "v2", SITE))
        for edition, volume in enumerate(volumes, 1):
            if volume != root:
                url = Path(os.path.relpath(volume / "index.html", page.parent)).as_posix()
                link += f'<a class="edition" href="{url}">v{edition}</a>'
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
    for root, japanese, summary in (
        (SITE, SITE / "ja", "SUMMARY.md"),
        (SITE / "v1", SITE / "v1/ja", "SUMMARY-v1.md"),
        (SITE / "v2", SITE / "ja/v2", "SUMMARY-v2.md"),
    ):
        for source, target in ((ASSETS.parent, root), (TRANSLATION, japanese)):
            with TemporaryDirectory() as directory:
                build_book(Path(directory), source, target, summary)
        for name, svg in diagrams.items():
            if summary != "SUMMARY.md" and name.startswith("v3-"):
                continue
            (root / "assets" / f"{name}.svg").write_text(svg, encoding="utf-8")

        chapters = re.findall(r"\]\(([^)]+\.md)\)", (ASSETS.parent / summary).read_text(encoding="utf-8"))
        pages = [Path(chapter).with_suffix(".html") for chapter in chapters]
        if summary == "SUMMARY-v2.md":
            pages = [path.relative_to("v2") for path in pages]
        for path in [Path("index.html"), Path("print.html"), *pages]:
            en, ja = root / path, japanese / path
            link_editions(en, ja, "ja", "日本語", root)
            link_editions(ja, en, "en", "English", japanese)
        if summary == "SUMMARY.md":
            embed(root, "en")
            embed(japanese, "ja")
            # The solver introduction now lives next to the board examples.
            for volume in (root, japanese):
                # Preserve bookmarks to the retired chapter on optimal moves.
                label = "ゲームの値と解" if volume == japanese else "Solution"
                (volume / "v3/solution.html").write_text(
                    f'<!doctype html><meta charset="utf-8"><title>{label}</title>'
                    '<meta http-equiv="refresh" content="0;url=formal-model.html#11-solution">'
                    f'<a href="formal-model.html#11-solution">{label}</a>', encoding="utf-8",
                )
                (volume / "v3/sample-solver.html").write_text(
                    '<!doctype html><meta charset="utf-8"><title>Golver</title>'
                    '<meta http-equiv="refresh" content="0;url=model.html#golver">'
                    '<a href="model.html#golver">Golver</a>', encoding="utf-8",
                )
        if summary == "SUMMARY-v1.md":
            for path in pages:
                redirect_legacy_page(SITE / path, root / path)
                redirect_legacy_page(SITE / "ja" / path, japanese / path)


if __name__ == "__main__":
    main()
