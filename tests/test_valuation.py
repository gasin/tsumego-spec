import unittest
from fractions import Fraction

from reference import value
from reference.fixtures import read_json


class ValuationTests(unittest.TestCase):
    def test_exact_coefficients(self):
        for row in read_json("valuation/cases.json"):
            with self.subTest(case=row["id"]):
                self.assertEqual(
                    value(row["prefix"], row["period"]),
                    (Fraction(row["mu"]), Fraction(row["beta"])),
                )

    def test_invalid_streams(self):
        for prefix, period in [("x", ""), ("", "+")]:
            with self.assertRaises(ValueError):
                value(prefix, period)
