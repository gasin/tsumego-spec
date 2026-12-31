"""Add the interactive example board to both third-edition books."""

import base64
import hashlib
import html
import json
import zlib

from reference import load_boards, trace
from reference.board import allowed
from reference.fixtures import read_json
from .render_boards import BOOK, COLUMNS


VIEWER = BOOK / "viewer"


# One list for the sidebar, interactive board and both print editions.
PROBLEMS = (
    ("seki", "SEKI-001", "セキ", "Seki"),
    ("ko", "KO-001", "本コウ", "Direct ko"),
    ("two-stage", "KO-002", "二段コウ", "Two-stage ko"),
    ("mannen", "KO-005", "万年コウ", "Ten-thousand-year ko"),
    ("mannen-2", "KO-006", "万年コウ2", "Ten-thousand-year ko 2"),
    ("bent", "BENT-001", "隅の曲がり四目", "Bent four in the corner"),
    ("chosei", "CHOSEI-001", "長生", "Eternal life"),
)


def golver_link(slug, board, title, lang):
    url = f"https://golver.pages.dev/solver/?lang={lang}"
    if slug != "chosei":
        return f"{url}&example={slug}"
    # The book starts one move before Golver's built-in position.
    sgf = f'(;SZ[{board["size"]}]PL[{board["turn"][0].upper()}]'
    for prop, key in (("AB", "black"), ("AW", "white"), ("TR", "targets"), ("XQ", "q")):
        sgf += prop + "".join(f"[{p}]" for p in board[key])
    data = json.dumps([sgf + ")", title, []], ensure_ascii=False, separators=(",", ":"))
    return url + "#v1=" + base64.urlsafe_b64encode(zlib.compress(data.encode())).decode().rstrip("=")


def score(value, lang):
    if isinstance(value, list):
        pair = ", ".join(value).replace("-", "−")
        return ("コウ" if lang == "ja" else "Ko") + f" ({pair})"
    return {"Alive": "生き", "Dead": "死に"}[value] if lang == "ja" else value


def summary_table(lang):
    def coord(move, size):
        if move == "pass":
            return "パス" if lang == "ja" else "Pass"
        x, y = (ord(c) - ord("a") for c in move)
        return COLUMNS[x] + str(size - y)

    header = "問題 | 結果 | 最善初手" if lang == "ja" else "Problem | Result | Optimal openings"
    rows = [f"| {header} |", "| --- | --- | --- |"]
    sep = "、" if lang == "ja" else ", "
    for item in examples(lang):
        moves = sep.join(coord(m, item["size"]) for m in item["best"])
        # Fragment checking and the print fallback share the viewer's valid positions.
        anchors = f'<a id="{item["id"]}"></a>'
        anchors += "".join(
            f'<a id="{item["id"]}/{mode}/{step}"></a>'
            for mode, frames in zip(("main", "aux"), item["lines"])
            for step in range(len(frames))
        )
        rows.append(
            f'| {anchors}[{item["title"]}]({item["link"]}) '
            f'| {item["value"]} | {moves} |'
        )
    return "\n".join(rows)


def examples(lang="ja"):
    notes = json.loads((VIEWER / f"notes-{lang}.json").read_text(encoding="utf-8"))
    boards = load_boards()
    results = read_json("v3.json")
    lines = read_json("walkthroughs/v2.json")
    chosei = read_json("walkthroughs/chosei-v3.json")
    boards["CHOSEI-001"] = chosei["board"]
    results["CHOSEI-001"] = chosei["solution"]
    lines["main"]["CHOSEI-001"] = chosei["solution"]["line"]

    items = []
    for slug, name, ja, en in PROBLEMS:
        title = ja if lang == "ja" else en
        board, result = boards[name], results[name]
        item = dict(
            id=slug, title=title, size=board["size"], q=sorted(allowed(board)),
            link=golver_link(slug, board, title, lang),
            best=result["optimal_moves"],
            value=score(result["value"], lang), lines=[],
        )
        main = lines["main"].get(name, result["line"])
        if main[0] not in result["optimal_moves"]:
            raise ValueError(f"Unexpected opening in {slug}")
        for key, moves in ((slug, main), (slug + "-aux", lines["auxiliary"].get(name))):
            if not moves:
                continue
            positions = trace(board, moves)
            comments = notes.pop(key)
            if len(comments) != len(positions):
                raise ValueError(f"{key} needs one comment per position")
            frames = []
            for i, position in enumerate(positions):
                move = moves[i - 1] if i else ""
                frames.append(dict(
                    move=move, turn=position["turn"], b=position["board"],
                    ko=position["K"], target=position["R"], comment=comments[i],
                    paid=bool(i and move in positions[i - 1]["K"]),
                ))
            item["lines"].append(frames)
        items.append(item)
    if notes or not items:
        raise ValueError(f"Check the example index and comments: {list(notes)}")
    return items


def embed(root, lang):
    # Only enhance this page. The print volume and no-script fallback keep the table.
    chapter = root / "v3/examples.html"
    page = chapter.read_text(encoding="utf-8")
    items = examples(lang)
    labels = json.loads((VIEWER / "labels.json").read_text(encoding="utf-8"))[lang]
    ui = json.dumps(labels, ensure_ascii=False).replace("<", r"\u003c")
    data = json.dumps(items, ensure_ascii=False, separators=(",", ":")).replace("<", r"\u003c")
    view = (VIEWER / "panel.html").read_text(encoding="utf-8")
    view = view.format_map({key: html.escape(value) for key, value in labels.items()})
    css = (VIEWER / "panel.css").read_text(encoding="utf-8")
    js = (VIEWER / "panel.js").read_text(encoding="utf-8")
    head, body = page.split("<main>", 1)
    article, tail = body.split("</main>", 1)
    heading, table = article.split("</h1>", 1)
    anchors = []
    for item in items:
        anchor = item["id"]
        table = table.replace(f'<a id="{anchor}"></a>', "")
        anchors.append(f'<span hidden id="{anchor}"></span>')
    content = (
        heading + "</h1>" + "".join(anchors)
        + '<div id="example-board" hidden></div>'
        + '<div id="example-fallback">' + table + "</div>"
    )
    resources = (
        '<style>#mdbook-sidebar a[aria-current="location"] {color:var(--sidebar-active);font-weight:650}'
        '@media screen { #example-board:not([hidden]) + #example-fallback {display:none} }'
        '@media print { #example-board {display:none} }</style>'
        f'<template id="example-panel"><style>{css}</style>{view}</template>'
        f'<script type="application/json" id="example-labels">{ui}</script>'
        f'<script type="application/json" id="example-data">{data}</script>'
        f'<script>\n{js}\n</script>'
    )
    chapter.write_text(
        head + "<main>" + content + "</main>" + tail.replace("</body>", resources + "</body>"),
        encoding="utf-8",
    )
    if lang == "ja":  # Keep the original standalone viewer URL working.
        (chapter.parent / "viewer.html").write_text(
            '<!doctype html><html lang="ja"><meta charset="utf-8"><title>例題</title>'
            '<script>location.replace("examples.html"+location.search+location.hash)</script>'
            '<a href="examples.html">例題を開く</a></html>', encoding="utf-8",
        )
    link_examples(root, items, labels["chapter"])


def link_examples(root, items, title):
    """Add direct board selections under the single examples chapter."""
    toc, = root.glob("toc-*.js")
    for path in (toc, root / "toc.html"):
        target = ' target="_parent"' if path.suffix == ".html" else ""
        chapter = f'<a href="v3/examples.html"{target}>{html.escape(title)}</a></span>'
        links = "".join(
            '<li class="chapter-item expanded "><span class="chapter-link-wrapper">'
            f'<a href="v3/examples.html#{item["id"]}"{target}>{html.escape(item["title"])}</a>'
            '</span></li>' for item in items
        )
        text = path.read_text(encoding="utf-8")
        if text.count(chapter) != 1:
            raise ValueError(f"Check example links in {path}")
        text = text.replace(chapter, chapter + f'<ol class="section">{links}</ol>')
        path.write_text(text, encoding="utf-8")

    # Update mdBook's cache key after changing the sidebar script.
    filename = "toc-" + hashlib.sha256(toc.read_bytes()).hexdigest()[:8] + ".js"
    toc.rename(root / filename)
    for path in [*root.glob("*.html"), *(root / "v3").rglob("*.html")]:
        text = path.read_text(encoding="utf-8").replace(toc.name, filename)
        path.write_text(text, encoding="utf-8")
