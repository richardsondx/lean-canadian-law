import contextlib
import io
import json
import os
from pathlib import Path
import unittest
from unittest.mock import mock_open, patch

from tools import semantic_ci_verdict as verdict


class VerdictTests(unittest.TestCase):
    def setUp(self):
        bindings = json.loads(Path("semantic/bindings.json").read_text())
        self.rows = [{"semantic_id": b["semantic_id"], "state": "VERIFIED"} for b in bindings]
        self.assertEqual({row["semantic_id"] for row in self.rows}, verdict.REQUIRED)

    def check(self, rows, expected):
        data = json.dumps({"bindings": rows})
        with patch.dict(os.environ, GITHUB_STEP_SUMMARY=""), patch(
            "builtins.open", mock_open(read_data=data)
        ), contextlib.redirect_stdout(io.StringIO()) as output:
            self.assertEqual(verdict.main(), expected)
        return output.getvalue()

    def test_all_required(self):
        self.check(self.rows, 0)
        self.assertIn("missing", self.check(self.rows[:-1], 1))
        self.assertIn("duplicate", self.check(self.rows + self.rows[:1], 1))
        self.check([None], 1)

    def test_nonverified_required_binding(self):
        rows = [
            {"semantic_id": "required-first", "state": "VERIFIED"},
            {"semantic_id": "required-second", "state": "VERIFIED"},
        ]
        with patch.object(verdict, "REQUIRED", {row["semantic_id"] for row in rows}):
            for i, row in enumerate(rows):
                for state in ("REFUTED", "INSUFFICIENT", "UNSUPPORTED", None):
                    with self.subTest(semantic_id=row["semantic_id"], state=state):
                        outcomes = list(rows)
                        outcomes[i] = dict(row, state=state)
                        output = self.check(outcomes, 1)
                        self.assertEqual("FAIL: REFUTED" in output, state == "REFUTED")
