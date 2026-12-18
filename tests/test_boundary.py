"""Regression tests for the comparator report in tools/boundary.py."""

import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))

import boundary  # noqa: E402


class SubtractionFlipTests(unittest.TestCase):
    def setUp(self):
        self.args = [{"var": "x"}, {"lit": "40"}]
        self.sub = {"sub": self.args}

    def report_for_sub(self, formula):
        rule = {"id": "probe", "provision": "1", "formula": formula}
        _, report = boundary.generate([rule], "Probe")
        return next(c for c in report["rules"]["probe"]["comparators"]
                    if c["op"] == "sub")

    def test_flip_is_reversible(self):
        flipped = boundary.apply_mutation(self.sub, [], "flip")
        self.assertEqual(flipped, {"excess": self.args})
        self.assertEqual(boundary.apply_mutation(flipped, [], "flip"), self.sub)

    def test_below_threshold_detects_floor(self):
        entry = self.report_for_sub(self.sub)
        self.assertTrue(entry["flip_discriminated"])
        self.assertFalse(entry["flip_inert_on_sample"])

    def test_outer_floor_masks_inner_flip(self):
        entry = self.report_for_sub({"greater": [{"lit": "0"}, self.sub]})
        self.assertEqual(entry["path"], [1])
        self.assertFalse(entry["flip_discriminated"])
        self.assertTrue(entry["flip_inert_on_sample"])


if __name__ == "__main__":
    unittest.main()
