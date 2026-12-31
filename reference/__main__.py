"""Solve small public tsumego examples and check their recorded solutions."""

import argparse
import json

from . import v2, v3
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
    editions = {module.RULES["version"]: module for module in (v2, v3)}
    parser.add_argument("--spec", choices=("1.0.0", *editions), default=v3.RULES["version"],
                        help="Rules version (default: %(default)s)")
    parser.add_argument("--all", action="store_true", help="Recompute every first-revisit fixture")
    parser.add_argument("boards", nargs="*", metavar="BOARD", help="Default: " + " ".join(DEFAULT_CASES))
    args = parser.parse_args()
    cases = args.boards or DEFAULT_CASES
    boards = load_boards()
    edition = editions.get(args.spec)
    if args.all:
        if args.boards or not edition:
            parser.error("--all requires first-revisit rules and no board arguments")
        cases = sorted(boards)
    if edition:
        expected = json.loads((edition.ROOT / edition.RULES["fixtures"]).read_text())
        if args.all and boards.keys() != expected.keys():
            raise ValueError("The fixtures must cover exactly the public boards")
        print("Tsumego specification", args.spec)
    failed = False
    for name in cases:
        if name not in boards:
            parser.error(f"Unknown board {name}. Available: {', '.join(boards)}")
        try:
            if edition:
                record = edition.solve(boards[name])
                if record != expected[name]:
                    raise ValueError(f"Solution differs from the {args.spec} fixture")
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
