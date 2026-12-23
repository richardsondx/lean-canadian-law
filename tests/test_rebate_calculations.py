"""Check the correspondence between the recorded ETA rules and their supplement."""
import json
import re
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
RULES = json.loads((ROOT / "results/eta-rebates-rules.json").read_text())
LEAN = (ROOT / "CaLaw/RebateCalculations.lean").read_text()
GATES = dict(line.split("\t") for line in
             (ROOT / "tools/lifts/eta-rebates.tsv").read_text().splitlines()
             if line and not line.startswith("#"))


class RebateSources(unittest.TestCase):
    def test_gate_ids(self):
        self.assertEqual(set(GATES), {r["id"] for r in RULES if r["conditions"]})

    def test_transition_coverage(self):
        routes = re.findall(
            r'\| "(ETA-256[^"]+)" => runTransition x (\d+) (.+) \.(\w+)', LEAN)
        source = {r["id"]: r for r in RULES if r["id"].startswith("ETA-256.")
                  and "quotient" in r["statement"]}
        self.assertCountEqual([route[0] for route in routes], list(source))
        for key, rate, base, offset in routes:
            with self.subTest(rule=key):
                r = source[key]
                statement = r["statement"]
                self.assertIn("/" + rate + ")", statement)
                divisor = re.search(r"[DE] = (\d+) for this location", statement)
                if divisor:
                    number = divisor.group(1)
                    if "Pay the builder" in statement or "to the builder. Calculate" in statement:
                        self.assertEqual(base, f"(.margin {number})")
                        self.assertEqual(offset, "rental")
                        self.assertIn(number + " * c.deemedValueCents ≠ 100 * ", GATES[key])
                        price = ("allPurchasersCents" if "all purchasers" in statement
                                 else "buildingPriceCents")
                        self.assertIn(price, GATES[key])
                    else:
                        self.assertEqual(base, f"(.building {number})")
                        self.assertEqual(offset, "leased")
                        self.assertIn("buildingPriceCents > 0", GATES[key])
                else:
                    self.assertEqual(base, ".consideration")
                    self.assertIn("considerationCents > 0", GATES[key])
                    terms = " ".join(r["conditions"])
                    if "36%" in terms:
                        expected = "cooperative"
                    elif "zero for B" in terms:
                        expected = "noOffset"
                    elif "254(2)" in terms:
                        expected = "purchaser"
                    elif "qualifies under section 259" in terms:
                        expected = "publicBody"
                    else:
                        self.assertIn("256.2(3)", terms)
                        expected = "rental"
                    self.assertEqual(offset, expected)

    def test_referenced_formulas_exist(self):
        source = {"rule_" + r["id"].replace("-", "_").replace(".", "_")
                  for r in RULES if r["formula"] is not None}
        used = set(re.findall(r"\brule_ETA_\w+", LEAN))
        self.assertTrue(used)
        self.assertEqual(used - source, set())


if __name__ == "__main__":
    unittest.main()
