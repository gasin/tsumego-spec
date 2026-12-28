"""Solve small public tsumego examples and check their recorded solutions."""

import argparse
import json

from . import v2
from .fixtures import DEFAULT_CASES, load_boards, verify
from .minimax import A, D, Limit, solve


def display_v1(v):
    if v == A:
        return "Alive"
    if v == D:
        return "Dead"
    return "Ko (" + ", ".join(map(str, v[1:])) + ")"


def display(v):
    return v if isinstance(v, str) else "Ko (" + ", ".join(v) + ")"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    current = v2.RULES["version"]
    parser.add_argument("--spec", choices=("1.0.0", current), default=current,
                        help="Rules version (default: %(default)s)")
    parser.add_argument("boards", nargs="*", metavar="BOARD", help="Default: " + " ".join(DEFAULT_CASES))
    args = parser.parse_args()
    cases = args.boards or DEFAULT_CASES
    boards = load_boards()
    if args.spec == current:
        expected = json.loads((v2.ROOT / v2.RULES["fixtures"]).read_text())
        print("Tsumego specification", current)
    failed = False
    for name in cases:
        if name not in boards:
            parser.error(f"Unknown board {name}. Available: {', '.join(boards)}")
        try:
            if args.spec == current:
                record = v2.solve(boards[name])
                if record != expected[name]:
                    raise ValueError("Solution differs from the v2 fixture")
                print(f"{name}  {display(record['value'])}")
                line, roots, fmt = record["line"], record["moves"], display
            else:
                result, line, roots, nodes = solve(boards[name])
                verify(boards[name], result, roots)
                print(f"{name}  {display_v1(result)}  ({nodes} nodes)")
                fmt = display_v1
            if line:
                print("  line:", " ".join(line))
            for move, v in roots.items():
                print(f"  {move}: {fmt(v)}")
        except (Limit, ValueError, RuntimeError) as error:
            print(f"{name}: {error}")
            failed = True
    return int(failed)


if __name__ == "__main__":
    raise SystemExit(main())
