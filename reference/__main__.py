"""Search selected examples and check their recorded solutions."""

import argparse

from .fixtures import DEFAULT_CASES, load_boards, verify
from .minimax import A, D, Limit, solve


def display(v):
    if v == A:
        return "Alive"
    if v == D:
        return "Dead"
    return "Ko (" + ", ".join(map(str, v[1:])) + ")"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "boards", nargs="*", metavar="BOARD", help="Default: " + " ".join(DEFAULT_CASES)
    )
    cases = parser.parse_args().boards or DEFAULT_CASES
    boards = load_boards()
    failed = False
    for name in cases:
        if name not in boards:
            parser.error(f"Unknown board {name}. Available: {', '.join(boards)}")
        try:
            result, line, roots, nodes = solve(boards[name])
            print(f"{name}  {display(result)}  ({nodes} nodes)")
            if line:
                print("  line:", " ".join(line))
            for move, v in roots.items():
                print(f"  {move}: {display(v)}")
            verify(boards[name], result, roots)
        except (Limit, ValueError) as error:
            print(f"{name}: {error}")
            failed = True
    return int(failed)


if __name__ == "__main__":
    raise SystemExit(main())
