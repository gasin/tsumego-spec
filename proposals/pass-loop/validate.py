"""Verify the v2 fixtures, including optimal lines and terminal rulings."""

import argparse
import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
from reference.v2 import ROOT, RULES, solve


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--version", action="version", version=RULES["version"])
    parser.add_argument("cases", nargs="*", help="Board fixture IDs, default all")
    args = parser.parse_args()
    print("Tsumego specification", RULES["version"])
    fixtures = ROOT / "fixtures" / "board"
    expected = json.loads((ROOT / RULES["fixtures"]).read_text())
    if not args.cases and set(expected) != {f.stem for f in fixtures.glob("*.json")}:
        raise AssertionError("Update the v2 cases to match the public board set")
    count = 0
    for case in args.cases or sorted(expected):
        if case not in expected:
            parser.error(f"Unknown board fixture {case}")
        f = json.loads((fixtures / f"{case}.json").read_text())
        result = solve(f)
        if result != expected[case]:
            raise AssertionError((case, result, expected[case]))
        count += len(result["moves"])
        print(case, result["value"], flush=True)
    print(f"Verified {count} first moves")


if __name__ == "__main__":
    main()
