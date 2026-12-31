"""Check local links, fragments and illustrations in the two built editions."""

from html.parser import HTMLParser
from urllib.parse import unquote, urlsplit

from .build import SITE
from .example_viewer import PROBLEMS


class Page(HTMLParser):
    def __init__(self, path):
        super().__init__()
        self.anchors = set()
        self.links = []
        self.article = False
        self.feed(path.read_text(encoding="utf-8"))
        self.close()

    def handle_starttag(self, tag, attributes):
        attrs = dict(attributes)
        if "id" in attrs:
            self.anchors.add(attrs["id"])
        if tag == "main":
            self.article = True
        if self.article or "edition" in attrs.get("class", "").split():
            self.links.extend(attrs[k] for k in ("href", "src") if k in attrs)

    def handle_endtag(self, tag):
        if tag == "main":
            self.article = False


def main():
    root = SITE.resolve()
    pages = {path: Page(path) for path in root.rglob("*.html")}
    for index in (root / "index.html", root / "ja/index.html"):
        if index not in pages or "v3/state.html" not in pages[index].links:
            raise ValueError(f"Missing v3 entry point in {index}")
        viewer = index.parent / "v3/examples.html"
        if not {"example-board", "example-panel", "example-data", "example-labels"} <= pages[viewer].anchors:
            raise ValueError(f"Missing example viewer in {viewer}")
        toc = (index.parent / "toc.html").read_text(encoding="utf-8")
        for slug, *_ in PROBLEMS:
            if f'href="v3/examples.html#{slug}"' not in toc:
                raise ValueError(f"Missing example link for {slug} in {index.parent}")
    for volume, version in (
        (root, "3.0.0"), (root / "ja", "3.0.0"),
        (root / "v2", "2.0.0"), (root / "ja/v2", "2.0.0"),
        (root / "v1", "1.0.0"), (root / "v1/ja", "1.0.0"),
    ):
        search, = volume.glob("searchindex-*.js")
        for path in (volume / "index.html", volume / "print.html", volume / "toc.html", search):
            text = path.read_text(encoding="utf-8")
            for marker in {"1.0.0", "2.0.0", "3.0.0"} - {version}:
                if marker in text:
                    raise ValueError(f"Unexpected edition {marker} in {path}")
    for path, page in pages.items():
        for ref in page.links:
            url = urlsplit(ref)
            if url.scheme or url.netloc:
                continue
            target = (path.parent / unquote(url.path)).resolve() if url.path else path
            if target.is_dir():
                target = target / "index.html"
            if not target.is_relative_to(root) or not target.is_file():
                raise ValueError(f"Broken link in {path}: {ref}")
            if target in pages and url.fragment and unquote(url.fragment) not in pages[target].anchors:
                raise ValueError(f"Missing anchor in {path}: {ref}")
    print(f"Checked local links across {len(pages)} pages")


if __name__ == "__main__":
    main()
