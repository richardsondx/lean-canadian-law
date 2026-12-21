"""Compare typed conditions in committed exports with the lift readers' tables.

Run with python3 tests/test_lift_mappings.py. This checks associations only.
The Lean examples and bilingual readings check the predicates themselves.
"""

import json
import re
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]

# Include only readings with a complete ID-to-condition table. Pin the field
# independently so a missing or renamed export key cannot skip a block.
FIELDS = {
    "cc-appeals-commission-establishment": "commissionEstablishmentCond",
    "cc-appeals-miscarriages": "miscarriageReviewCond",
    "cc-mail-property": "mailPropertyCond",
    "cc-summary-appeal-initiation-release": "summaryAppealInitiationCond",
    "cc-summary-appeal-law-fees": "summaryAppealLawFeesCond",
    "cc-summary-peace-bond-forced-marriage": "forcedMarriageBondCond",
    "cc-summary-peace-bond-general": "generalPeaceBondCond",
    "cc-summary-peace-bond-intimate-partner": "intimatePartnerBondCond",
    "cc-summary-peace-bond-personal-injury": "personalInjuryBondCond",
}

# The optional third column counts the accepted prose conditions.
ROW = re.compile(r"^\|\s*`([^`]+)`\s*\|\s*`([^`]+)`\s*\|(?:\s*(\d+)\s*\|)?$")


class LiftMappingTests(unittest.TestCase):
    def test_reviewed_conditions(self):
        for block, field in FIELDS.items():
            with self.subTest(block=block):
                report = ROOT / "verifications" / block / "lift-second-reading.md"
                export = ROOT / "results" / f"{block}-rules.json"
                records = json.loads(export.read_text(encoding="utf-8"))
                by_id = {r["id"]: r for r in records}
                self.assertEqual(len(by_id), len(records), "duplicate exported ID")

                reviewed = {}
                for line in report.read_text(encoding="utf-8").splitlines():
                    if not re.match(r"^\s*\|\s*`CC-", line):
                        continue
                    match = ROW.fullmatch(line.strip())
                    self.assertIsNotNone(match, line)
                    rule_id, predicate, count = match.groups()
                    self.assertNotIn(rule_id, reviewed, "duplicate reviewed ID")
                    self.assertIn(rule_id, by_id)
                    # A section or route paired with a gate is a two-item array.
                    reviewed[rule_id] = predicate.split(" / ") if " / " in predicate else predicate
                    if count is not None:
                        self.assertEqual(len(by_id[rule_id]["conditions"]), int(count), rule_id)

                self.assertTrue(reviewed, "missing lift table")
                self.assertEqual(set(reviewed), {r["id"] for r in records if r["conditions"]})
                for rule_id, record in by_id.items():
                    with self.subTest(rule=rule_id):
                        self.assertEqual(record.get(field), reviewed.get(rule_id))


if __name__ == "__main__":
    unittest.main()
