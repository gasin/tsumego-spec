"""Enumerate all legal plays independently of Golver and check pass-loop delays."""
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT))
from reference.arena import analyze_graph, graph, mix
from reference.game import analyze
from reference.v2 import replay


def check(path):
    f = json.loads(path.read_text())
    labels = []
    rows = graph(f, labels=labels)
    analysis = analyze_graph(rows)
    values = analysis.delay
    attack, defense = values[0], values[rows[0][2][-1][0]]
    assert not rows[0][0] and rows[0][2][-1][2]
    rho = mix(attack, defense)
    actual = dict(attack=attack, defense=defense, rho=str(rho))
    if actual != f["expected"]:
        raise AssertionError((path, actual, f["expected"]))
    if f["name"] == "outer-white":
        moves = "da ba aa ae ad ba".split()
        result = replay(rows, labels, analysis, moves)
        assert result == {"value": "Alive", "reason": "repetition", "first_seen_at": 2}
        # The v1 trace also exposes the individual payment counts.
        line = analyze(f, moves)
        lap, = line["cycles"]
        assert line["result"] == "Alive" and lap["start"] == 2
        assert lap["delta"] == [0, 2] and lap["ko"] == 2
    print(path.stem, len(rows), actual, flush=True)


if __name__ == "__main__":
    for path in sorted(HERE.glob("*.json")):
        check(path)
