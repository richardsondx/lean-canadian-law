import csv
import json
import unittest

from contextlib import redirect_stdout
from io import StringIO
from pathlib import Path
from tempfile import TemporaryDirectory

from generate import collect, emit, historical_difference, repeal_only
from law_history import ROOT, PIN, changes, parse


def pair(body, status="", date="2026-10-01", schedules=""):
    xml = f"""<Statute xmlns:lims="http://justice.gc.ca/lims" in-force="yes"
      lims:current-date="{date}">{status}<Body>{body}</Body>{schedules}</Statute>"""
    return {lang: parse(xml.encode(), lang) for lang in ("en", "fr")}


class HistoryTests(unittest.TestCase):
    def test_whole_notice(self):
        self.assertTrue(repeal_only("[Abrogée, 2005, ch. 34]"))
        self.assertFalse(repeal_only("[Repealed] (2) The Minister shall act."))
        live = {"repealed": False, "sections": [{"label": "1", "repealOnly": True}]}
        self.assertTrue(historical_difference(live, live, live, "1"))
        self.assertFalse(historical_difference(live, {"repealed": True}, live, "1"))

    def test_provision_scope(self):
        text = '<Section><Label>1</Label><Text>Tax rate <XRefInternal>2</XRefInternal></Text></Section>'
        text += '<Section><Label>2</Label><Text>five</Text></Section>'
        before = pair(text)
        after = pair(text.replace("Tax rate", "Tax   rate") + "<Section><Label>3</Label></Section>")
        self.assertEqual(changes(before, after, {"1"}), [])
        after["fr"] = pair(text.replace("five", "six"))["fr"]
        self.assertEqual(changes(before, after, {"1"}), ["fr:2"])
        self.assertIn("check-status", changes(before, pair(text, "<Repealed/>"), {"1"}))
        after["fr"] = pair(text, date="2026-11-01")["fr"]
        self.assertIn("language-mismatch", changes(before, after, {"1"}))
        self.assertEqual(changes(before, {}, {"1"}), ["source-missing"])

    def test_missing_schedule_requires_review(self):
        missing = pair("")
        present = pair("", schedules="<Schedule><Text>Rate</Text></Schedule>")
        scope = {"Sch. V"}
        self.assertEqual(changes(present, present, scope), [])
        self.assertEqual(changes(missing, missing, scope),
                         ["en:check-Sch. V", "fr:check-Sch. V"])
        candidate = present | {"fr": missing["fr"]}
        self.assertEqual(changes(present, candidate, scope),
                         ["fr:check-Sch. V", "fr:schedule-0"])

    def test_bilingual_pagination(self):
        en, fr = "C.R.C. 1955, p. 2561", "C.R.C. 1955, p. 2802"
        with TemporaryDirectory() as tmp, redirect_stdout(StringIO()):
            root = Path(tmp)
            for folder in ("eng/acts", "fra/lois", "eng/regulations", "fra/reglements", "lookup"):
                (root / folder).mkdir(parents=True)
            (root / "lookup/lookup.xml").write_text(
                '<Regulations><Regulation id="536268e" olid="524935f"/>'
                '<Regulation id="524935f" olid="536268e"/></Regulations>')
            for folder, key, citation in [("eng/regulations", "536268", en),
                                          ("fra/reglements", "524935", fr)]:
                (root / folder / "postal.xml").write_text(
                    f'<Regulation xmlns:lims="http://justice.gc.ca/lims" lims:id="{key}">'
                    f'<InstrumentNumber>{citation}</InstrumentNumber>'
                    '<Body><Section><Label>1</Label></Section></Body></Regulation>')
            groups = collect(tmp)
            self.assertEqual(emit(groups, tmp)["divergences"], 0)
            index = (root / "CaLaw/Index.lean").read_text()
            for citation in (en, fr):
                self.assertIn(citation, index)
            french = groups["fr-regs"][0]
            french["sections"][0]["label"] = "2"
            emit(groups, tmp)
            with (root / "results/divergences.csv").open() as f:
                self.assertEqual([r["divergence"] for r in csv.DictReader(f)],
                                 ["section only in English", "section only in French"])
            french["otherLanguageId"] = None
            emit(groups, tmp)
            with (root / "results/divergences.csv").open() as f:
                self.assertEqual([r["chapter"] for r in csv.DictReader(f)], [en, fr])

    def test_release(self):
        data = json.loads((ROOT / "results/law-history.json").read_text())
        self.assertEqual(data["baseline"], PIN)
        for source in data["laws"]["H-5.8"]["baseline"].values():
            self.assertEqual(source["status"], "repealed")
        for name, count in [("divergences", 0), ("historical-differences", 6)]:
            with (ROOT / f"results/{name}.csv").open() as f:
                rows = [r for r in csv.DictReader(f) if r["chapter"] == "H-5.8"]
            self.assertEqual(len(rows), count)
        for law in data["laws"].values():
            for pair_data in law.values():
                for source in pair_data.values():
                    self.assertRegex(source["sha256"], "^[0-9a-f]{64}$")


if __name__ == "__main__":
    unittest.main()
