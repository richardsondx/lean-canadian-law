"""End-to-end checks after lake build CaLawSemantics."""
import copy
import json
from pathlib import Path
import subprocess
import tempfile
import unittest


class ScenarioTests(unittest.TestCase):
    def setUp(self):
        self.inputs = json.loads(Path("semantic/examples/section-222.json").read_text())

    def evaluate(self, policy="compare", status=0):
        with tempfile.TemporaryDirectory() as folder:
            path = Path(folder) / "input.json"
            path.write_text(json.dumps(self.inputs))
            result = subprocess.run(
                ["lake", "env", "lean", "--run", "tools/semantics/Scenarios.lean", path, policy],
                capture_output=True, text=True, timeout=90,
            )
        self.assertEqual(result.returncode, status, result.stderr + result.stdout[:300])
        return json.loads(result.stdout)["reports"]

    def test_competing_theories_and_witness(self):
        crown, defence, witness = self.evaluate()
        self.assertTrue(crown["baseline"]["selected"]["culpable"])
        self.assertFalse(defence["baseline"]["selected"]["homicide"])
        self.assertEqual([r["input"] for r in (crown, defence, witness)], self.inputs)
        changes = {c["issue"]: c for c in crown["changes"]}
        self.assertEqual(set(changes), {"significance", "counterfactual", "unlawfulAct"})
        self.assertTrue(changes["significance"]["contested"])
        self.assertEqual(changes["significance"]["result"], defence["baseline"])
        self.assertTrue(changes["unlawfulAct"]["result"]["en"]["homicide"])
        self.assertFalse(changes["unlawfulAct"]["result"]["en"]["culpable"])
        self.assertTrue(witness["readingsDiffer"])
        self.assertIsNone(witness["baseline"]["selected"])
        self.assertFalse(witness["baseline"]["en"]["homicide"])
        self.assertTrue(witness["baseline"]["fr"]["homicide"])
        for change in witness["changes"]:
            if change["issue"] == "otherBasis":
                self.assertEqual(change["result"], crown["baseline"])

    def test_invalid_inputs_have_no_result(self):
        base = self.inputs[0]
        self.inputs = []
        problems = {
            "missingProvenance": {"source": "  "},
            "contributionWithoutDeath": {"observations": {"humanDied": False}},
            "significanceWithoutContribution": {"standards": {"indirect": False}},
            "sentenceDeathWithoutDeath": {
                "observations": {"humanDied": False, "convictionAndDeathBySentence": True},
                "standards": {"indirect": False, "significant": False},
            },
            "falseProcurementWithoutSentence": {"observations": {"evidence": "falseTestimony"}},
        }
        for edits in problems.values():
            case = copy.deepcopy(base)
            for field, value in edits.items():
                if isinstance(value, dict):
                    case[field].update(value)
                else:
                    case[field] = value
            self.inputs.append(case)
        reports = self.evaluate(status=1)
        self.assertEqual([r["invalid"] for r in reports], list(problems))
        self.assertTrue(all("baseline" not in r for r in reports))
