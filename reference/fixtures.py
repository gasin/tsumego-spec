"""Read public JSON examples and reject malformed solution records."""

import json
from pathlib import Path

from .board import allowed, allpts, component, groups, libs, state
from .valuation import score

BASE = Path(__file__).resolve().parents[1] / "fixtures"


def read_json(path):
    return json.loads((BASE / path).read_text(encoding="utf-8"))


def validate_board(f):
    required = {
        "title",
        "size",
        "black",
        "white",
        "turn",
        "defender",
        "q",
        "targets",
        "status",
        "expected",
        "root_values",
        "optimal_moves",
        "optimal_line",
    }
    if not isinstance(f, dict):
        raise ValueError("Expected a board object")
    if not required <= f.keys():
        raise ValueError(f"Missing fields: {sorted(required - f.keys())}")
    if not isinstance(f["title"], str) or not f["title"].strip():
        raise ValueError("Missing board title")
    if f["status"] != "minimax-checked":
        raise ValueError(f"Unknown status {f['status']!r}")
    n = f["size"]
    if type(n) is not int or not 1 <= n <= 26:
        raise ValueError("size must fit the a-z coordinate alphabet")
    for key in ("turn", "defender"):
        if f[key] not in ("black", "white"):
            raise ValueError(f"Invalid {key}")
    points = allpts(n)
    for key in ("black", "white", "targets", "q"):
        data = f[key]
        if key == "q" and data == "all":
            continue
        if (
            not isinstance(data, list)
            or any(not isinstance(p, str) or p not in points for p in data)
            or len(data) != len(set(data))
        ):
            raise ValueError(f"Expected unique board coordinates in {key}")
    if set(f["black"]) & set(f["white"]):
        raise ValueError("Overlapping stones")
    own = set(f[f["defender"]])
    targets = f["targets"]
    if (
        not targets
        or not set(targets) <= own
        or len({frozenset(component(p, own, n)) for p in targets}) != len(targets)
    ):
        raise ValueError("Expected one marker per distinct target string")
    empty = points - state(f).keys()
    for color in ("black", "white"):
        if any(not libs(g, empty, n) for g in groups(f[color], n)):
            raise ValueError(f"{color} string has no liberties")
    if f["expected"] not in ("Alive", "Dead", "Ko") or ("expected_value" in f) != (
        f["expected"] == "Ko"
    ):
        raise ValueError("Only Ko requires expected_value")
    if not isinstance(f["root_values"], dict):
        raise ValueError("Expected a root_values object")
    moves = allowed(f) | {"pass"}
    if not f["root_values"].keys() <= moves:
        raise ValueError("Invalid root move")
    for key in ("optimal_line", "optimal_moves"):
        if not isinstance(f[key], list) or any(
            not isinstance(m, str) or m not in moves for m in f[key]
        ):
            raise ValueError(f"Invalid {key}")
    if len(set(f["optimal_moves"])) != len(f["optimal_moves"]):
        raise ValueError("Duplicate optimal moves")
    if f["expected"] == "Ko" and not isinstance(f["expected_value"], list):
        raise ValueError("Expected a ko tuple")
    for v in [f.get("expected_value", f["expected"]), *f["root_values"].values()]:
        score(v)


def load_boards():
    """Load validated boards keyed by case ID."""
    boards = {}
    for path in sorted((BASE / "board").glob("*.json")):
        try:
            board = read_json(path)
            validate_board(board)
        except (ValueError, ZeroDivisionError) as error:
            raise ValueError(f"{path.name}: {error}") from error
        boards[path.stem] = board
    if not boards:
        raise ValueError("No board fixtures found")
    return boards


DEFAULT_CASES = ("CAP-001", "EXT-001", "LIVE-001", "KO-001", "BENT-001")


def verify(f, result, roots):
    if result != score(f.get("expected_value", f["expected"])):
        raise ValueError("Incorrect game value")
    if roots != {m: score(v) for m, v in f["root_values"].items()}:
        raise ValueError("Incorrect first-move values")
    if {m for m, v in roots.items() if v == result} != set(f["optimal_moves"]):
        raise ValueError("Incorrect optimal moves")
