"""Offline tests for the bilingual source history artifact."""
import hashlib
import io
import json
import unittest
from datetime import date
from xml.etree.ElementTree import ParseError

from lift_history import (HISTORICAL, PIN, ROOT, bilingual, collect, paths,
                          read_source, registry_codes, source_url)


def sample(body, lang="en", day="2025-07-24", expected=None):
    raw = (f'<Statute xmlns:lims="http://justice.gc.ca/lims" xml:lang="{lang}" '
           f'lims:current-date="{day}" in-force="yes"><Body>{body}</Body></Statute>').encode()
    parsed = read_source(io.BytesIO(raw), PIN, "fixture.xml", lang, expected)
    assert parsed[0]["sha256"] == hashlib.sha256(raw).hexdigest()
    return parsed


ONE = "<Section><Label>1</Label><Text>A rule</Text></Section>"


class LiftHistoryTests(unittest.TestCase):
    def test_structural_and_temporal_changes(self):
        original = sample(ONE)
        new_id = sample(ONE.replace("<Section>", '<Section lims:id="other">'))
        self.assertNotEqual(original[0]["sha256"], new_id[0]["sha256"])
        self.assertEqual(original[1], new_id[1])
        for changed in (ONE.replace("rule", "law"), ONE.replace("Text", "Note"),
                        ONE.replace("<Text>", '<Text lims:inforce-start-date="2024-01-01">')):
            self.assertNotEqual(original[1], sample(changed)[1])

    def test_duplicates_repeals_and_missing_language(self):
        en = sample(ONE + ONE.replace("1", "2") * 2 +
                    ONE.replace("1", "3").replace("A rule", "[Repealed, 2021, c. 5]") +
                    ONE.replace("1", "4") +
                    ONE.replace("1", "5").replace("<Section>", '<Section in-force="no">'))
        self.assertEqual(set(en[1]), {"1", "4"})
        self.assertEqual(set(bilingual(PIN, en, sample(ONE, "fr"))["sections"]), {"1"})

    def test_reject_bad_sources(self):
        with self.assertRaises(ValueError):
            sample(ONE, day="2025-02-29")
        with self.assertRaises(ValueError):
            bilingual(PIN, sample(ONE), sample(ONE, "fr", "2025-07-23"))
        with self.assertRaises(ValueError):
            sample(ONE, expected={**sample(ONE)[0], "sha256": "0" * 64})
        with self.assertRaises(ValueError):
            source_url("main", "fixture.xml")
        with self.assertRaises(ValueError):
            collect([], {"baseline": "main"})
        with self.assertRaises(ParseError):
            read_source(io.BytesIO(b'<Statute xml:lang="en">'), PIN, "bad.xml", "en")

    def test_rule_join(self):
        from rule_history import report
        data = report()
        self.assertEqual(len(data['blocks']), 217)
        self.assertEqual(data['totals'], {
            'changed': 2364, 'matching_section': 7965,
            'missing_at_earlier_observation': 263, 'repealed': 3})
        self.assertEqual(report('cc-dangerous-offenders', 'CC-752.01-A')['comparison'], 'changed')
        self.assertEqual(report('ita-cca', 'ITR-1100-1-A')['instrument'], 'C.R.C., c. 945')
        self.assertEqual(report('ita-cca', 'ITR-1100-1-A', '2025-07-25')['comparison'], 'unobserved')
        with self.assertRaises(ValueError):
            report('ita-cca', 'CC-752.01-A')

    def test_checked_in_evidence(self):
        data = json.loads((ROOT / "results/lift-history.json").read_text())
        archive = json.loads((ROOT / "results/law-history.json").read_text())
        self.assertEqual(data["gateCoverage"], "none")
        self.assertEqual(data["baseline"], PIN)
        self.assertEqual(data["historical"], HISTORICAL)
        self.assertEqual(sorted(data["laws"]), registry_codes())
        for code, (older, newer) in data["laws"].items():
            self.assertLess(date.fromisoformat(older["date"]), date.fromisoformat(newer["date"]))
            for obs, commit in ((older, HISTORICAL), (newer, PIN)):
                self.assertEqual(obs["commit"], commit)
                for lang, path in paths(code).items():
                    meta = obs[lang]
                    self.assertEqual(meta["date"], obs["date"])
                    self.assertEqual(meta["url"], source_url(commit, path))
                    self.assertRegex(meta["sha256"], "^[0-9a-f]{64}$")
                    if commit == PIN and code in archive["laws"]:
                        self.assertEqual(meta["sha256"], archive["laws"][code]["baseline"][lang]["sha256"])
                for value in obs["sections"].values():
                    self.assertEqual(set(value), {"en", "fr"})
                    for digest in value.values():
                        self.assertRegex(digest, "^[0-9a-f]{64}$")
        a, b = data["laws"]["C-46"]
        self.assertEqual(a["sections"]["424"], b["sections"]["424"])
        self.assertNotEqual(a["sections"]["742.1"], b["sections"]["742.1"])


if __name__ == "__main__":
    unittest.main()
