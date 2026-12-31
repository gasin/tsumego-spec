"""Tsumego Specification 2.0.0. Exact small-board minimax and first-revisit replay."""

import json
from pathlib import Path

from .revisit import ALIVE, DEAD, FirstRevisit, certificates, encode
from .valuation import value

ROOT = Path(__file__).resolve().parents[1]
RULES = json.loads((ROOT / "versions.json").read_text())["v2"]


def ko_key(p, k, rho):
    """Compare both balances, then resistance, then both timing terms."""
    return 0, p[0], k[0], rho, p[1], k[1]


_game = FirstRevisit(value, ko_key)
cycle = _game.cycle
replay = _game.replay
analyze = _game.analyze
solve = _game.solve
evaluate = _game.evaluate
