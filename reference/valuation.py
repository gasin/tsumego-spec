"""Exact values and ordering for pass and ko resources."""

from fractions import Fraction as F


def value(u, v=""):
    """Compute exact (mu, beta) for a +/- prefix u and balanced period v."""
    if not set(u + v) <= {"+", "-"}:
        raise ValueError("Expected + or - events")
    a = b = s = 0
    am = bm = 0
    m = len(u)
    period_length = len(v)
    for i, x in enumerate(u + v):
        s += 1 if x == "+" else -1
        a += s
        b += a
        if i + 1 == m:
            am, bm = a, b
    if not period_length:
        return F(s), F(a - len(u) * s)
    if v.count("+") != v.count("-"):
        raise ValueError("Unbalanced period")
    mu = F(a - am, period_length)
    beta = F(b - bm, period_length) - mu * (m + F(period_length + 1, 2))
    return mu, beta


def score(result):
    if result == "Dead":
        return (-1,)
    if result == "Alive":
        return (1,)
    if (
        not isinstance(result, list)
        or len(result) != 4
        or not all(isinstance(x, str) for x in result)
    ):
        raise ValueError(f"Invalid ko value {result!r}")
    return (0, *(F(x) for x in result))
