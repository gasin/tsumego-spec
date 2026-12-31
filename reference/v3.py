"""Tsumego Specification 3.0.0. Effective pass balance, then ko threats."""

import json
from fractions import Fraction
from pathlib import Path

from .revisit import ALIVE, DEAD, FirstRevisit, certificates, encode

ROOT = Path(__file__).resolve().parents[1]
RULES = json.loads((ROOT / "versions.json").read_text())["current"]


def mean(stem, period=""):
    """Mean cumulative balance of an eventually periodic event stream."""
    if not set(stem + period) <= {"+", "-"}:
        raise ValueError("Expected + or - events")
    initial = stem.count("+") - stem.count("-")
    if not period:
        return Fraction(initial)
    balance, area = initial, 0
    for event in period:
        balance += 1 if event == "+" else -1
        area += balance
    if balance != initial:
        raise ValueError("Unbalanced period")
    return Fraction(area, len(period))


def ko_key(pass_mean, ko_mean, rho):
    """Use exact rationals even when the resistance is an integer."""
    return 0, pass_mean + Fraction(rho) / 2, ko_mean


_game = FirstRevisit(mean, ko_key)
cycle = _game.cycle
replay = _game.replay
analyze = _game.analyze
solve = _game.solve
evaluate = _game.evaluate
