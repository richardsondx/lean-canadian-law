"""Offline checks for the bilingual legal source formats."""
import tempfile
import unittest
from pathlib import Path

from tools.semantics.source_provider import relative_path, section_text


class SourceTests(unittest.TestCase):
    def test_regulations(self):
        for code, en, fr in [
            ("C.R.C., c. 945", "C.R.C.,_c._945", "C.R.C.,_ch._945"),
            ("SOR/2002-184", "SOR-2002-184", "DORS-2002-184"),
        ]:
            self.assertEqual(relative_path(code, "en"), f"eng/regulations/{en}.xml")
            self.assertEqual(relative_path(code, "fr"), f"fra/reglements/{fr}.xml")

    def test_unknown_paths(self):
        for code in ("../C-46", "SOR/../C-46", "SOR/2002-184/foo", "SOR/9999-999"):
            with self.assertRaises(ValueError):
                relative_path(code, "fr")

    def test_schedule_and_part(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            for lang, schedule, part in [("en", "Schedule", "Part"), ("fr", "Annexe", "Partie")]:
                path = root / relative_path("E-15", lang)
                path.parent.mkdir(parents=True)
                path.write_text(f"""<Root xmlns="urn:test">
                    <Schedule><Label>{schedule} VIII</Label> A</Schedule>
                    <Schedule><Label>{schedule} IX</Label>
                      <Group><GroupHeading><Label>{part} I</Label></GroupHeading> B</Group>
                      <Group><GroupHeading><Label>{part} II</Label></GroupHeading> C</Group>
                    </Schedule></Root>""")
                self.assertEqual(section_text(root, lang, "E-15", "Sch. VIII"), f"{schedule} VIII A")
                self.assertEqual(section_text(root, lang, "E-15", "Sch. IX, Part II"), f"{part} II C")
                with self.assertRaises(SystemExit):
                    section_text(root, lang, "E-15", "Sch. IX, Part III")
