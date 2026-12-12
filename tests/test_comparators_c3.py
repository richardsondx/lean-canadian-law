#!/usr/bin/env python3
"""Regression & unit tests for check C3 in tools/comparators.py (finding #224)."""

import copy
import json
import os
import sys
import tempfile
import unittest
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(REPO_ROOT / "tools"))

import comparators as cmp  # noqa: E402

XML_EN_ITA = REPO_ROOT / "src-data" / "laws-lois-xml" / "eng" / "acts" / "I-3.3.xml"
XML_FR_ITA = REPO_ROOT / "src-data" / "laws-lois-xml" / "fra" / "lois" / "I-3.3.xml"
XML_EN_ETA = REPO_ROOT / "src-data" / "laws-lois-xml" / "eng" / "acts" / "E-15.xml"
XML_FR_ETA = REPO_ROOT / "src-data" / "laws-lois-xml" / "fra" / "lois" / "E-15.xml"
XML_EN_BIA = REPO_ROOT / "src-data" / "laws-lois-xml" / "eng" / "acts" / "B-3.xml"
XML_FR_BIA = REPO_ROOT / "src-data" / "laws-lois-xml" / "fra" / "lois" / "B-3.xml"


def _load_rules(filename):
    data = json.loads((REPO_ROOT / "results" / filename).read_text(encoding="utf-8"))
    return data["rules"] if isinstance(data, dict) else data


def _c3_ids(flags):
    return {f["rule"] for f in flags if f["check"] == "C3"}


class TestComparatorsC3Synthetic(unittest.TestCase):
    """Self-contained XML tests (runnable without src-data/laws-lois-xml)."""

    def _run_xml(self, xml_text, rules, lang):
        with tempfile.NamedTemporaryFile("w", suffix=".xml", encoding="utf-8", delete=False) as tf:
            tf.write(xml_text)
            path = tf.name
        try:
            flags, err = cmp.run(rules, path, lang)
            self.assertIsNone(err)
            return flags
        finally:
            os.unlink(path)

    def test_en_and_fr_local_floor_and_act_wide_s257(self):
        en_xml = """<Statute><Body>
        <Section><Label>10</Label><Subsection><Label>(1)</Label>
          <Text>the amount by which A exceeds B.</Text>
        </Subsection></Section>
        <Section><Label>20</Label><Subsection><Label>(1)</Label>
          <Text>an amount equal to the amount, if any, remaining when A is deducted from B.</Text>
        </Subsection></Section>
        <Section><Label>30</Label><Subsection><Label>(1)</Label>
          <Text>an amount determined by the formula A - B.</Text>
        </Subsection></Section>
        <Section><Label>40</Label><Subsection><Label>(1)</Label>
          <Text>the positive or negative amount determined by the formula A - B, where C is the amount, if any, by which X exceeds Y.</Text>
        </Subsection></Section>
        <Section><Label>45</Label><Subsection><Label>(1)</Label>
          <Text>add the positive amount or deduct the negative amount determined by the formula A - B.</Text>
        </Subsection></Section>
        <Section><Label>50</Label><Subsection><Label>(1)</Label>
          <Text>the value reduced by the deduction.</Text>
        </Subsection></Section>
        <Section><Label>60</Label><Subsection><Label>(1)</Label>
          <Text>if A exceeds B, pay an amount equal to the excess.</Text>
        </Subsection></Section>
        <Section><Label>257</Label>
          <Text>except as specifically otherwise provided, where an amount or a number is required under this act to be determined or calculated by or in accordance with an algebraic formula, if the amount or number when so determined or calculated would, but for this section, be a negative amount or number, it shall be deemed to be nil.</Text>
        </Section>
        </Body></Statute>"""

        fr_xml = """<Statute><Body>
        <Section><Label>10</Label><Subsection><Label>(1)</Label>
          <Text>l'excédent de A sur B.</Text>
        </Subsection></Section>
        <Section><Label>20</Label><Subsection><Label>(1)</Label>
          <Text>un montant égal à la somme qui reste lorsque A est déduit de B.</Text>
        </Subsection></Section>
        <Section><Label>30</Label><Subsection><Label>(1)</Label>
          <Text>la somme obtenue par la formule suivante : A - B.</Text>
        </Subsection></Section>
        <Section><Label>40</Label><Subsection><Label>(1)</Label>
          <Text>la somme positive ou négative obtenue par la formule suivante : A - B, où C représente l'excédent éventuel de X sur Y.</Text>
        </Subsection></Section>
        <Section><Label>45</Label><Subsection><Label>(1)</Label>
          <Text>ajouter le montant positif obtenu par la formule A - B ou déduire le montant négatif obtenu par cette formule.</Text>
        </Subsection></Section>
        <Section><Label>50</Label><Subsection><Label>(1)</Label>
          <Text>la valeur diminuée de la déduction.</Text>
        </Subsection></Section>
        <Section><Label>60</Label><Subsection><Label>(1)</Label>
          <Text>si A excède B, payer l'excédent.</Text>
        </Subsection></Section>
        <Section><Label>257</Label>
          <Text>sauf disposition contraire, tout montant ou nombre dont la présente loi prévoit le calcul selon une formule algébrique et qui, une fois calculé, est négatif doit être considéré comme égal à zéro.</Text>
        </Section>
        </Body></Statute>"""

        sub_ast = {"sub": [{"var": "a"}, {"var": "b"}]}
        exc_ast = {"excess": [{"var": "a"}, {"var": "b"}]}
        bounded_ast = {
            "sub": [
                {"excess": [{"var": "g"}, {"var": "l"}]},
                {"lesser": [{"var": "c"}, {"excess": [{"var": "g"}, {"var": "l"}]}]},
            ]
        }

        rules = [
            {"id": "R-EXCESS-SUB", "section": "10", "provision": "10(1)", "quote": "exceeds", "formula": sub_ast},
            {"id": "R-REM-EXC", "section": "20", "provision": "20(1)", "quote": "remaining", "formula": exc_ast},
            {"id": "R-S257-SUB", "section": "30", "provision": "30(1)", "quote": "formula", "formula": sub_ast},
            {"id": "R-S257-EXC", "section": "30", "provision": "30(1)", "quote": "formula", "formula": exc_ast},
            {"id": "R-SIGNED", "section": "40", "provision": "40(1)", "quote": "positive or negative", "formula": sub_ast},
            {"id": "R-SPLIT-SIGNED", "section": "45", "provision": "45(1)", "quote": "positive amount", "formula": sub_ast},
            {"id": "R-BOUNDED", "section": "10", "provision": "10(1)", "quote": "exceeds", "formula": bounded_ast},
            {"id": "R-PROSE-SUB", "section": "50", "provision": "50(1)", "quote": "reduced", "formula": sub_ast},
            {"id": "R-THE-EXCESS-EXC", "section": "60", "provision": "60(1)", "quote": "exceeds", "formula": exc_ast},
            {"id": "R-THE-EXCESS-SUB", "section": "60", "provision": "60(1)", "quote": "exceeds", "formula": sub_ast},
        ]

        for lang, xml_text in (("en", en_xml), ("fr", fr_xml)):
            c3 = _c3_ids(self._run_xml(xml_text, rules, lang))
            self.assertEqual(c3, {"R-EXCESS-SUB", "R-S257-SUB", "R-THE-EXCESS-SUB"}, f"lang={lang}")

    def test_fr_definition_isolation_prevents_sibling_signed_bleed(self):
        fr_xml = """<Statute><Body>
        <Section><Label>146</Label><Subsection><Label>(1)</Label>
          <Definition>
            <Text><DefinedTermFr>facteur net</DefinedTermFr> Le montant, positif ou négatif, calculé selon la formule A - B. (<DefinedTermEn>net factor</DefinedTermEn>)</Text>
          </Definition>
          <Definition>
            <Text><DefinedTermFr>plafond</DefinedTermFr> Le montant calculé selon la formule A - B. (<DefinedTermEn>deduction limit</DefinedTermEn>)</Text>
          </Definition>
        </Subsection></Section>
        <Section><Label>257</Label>
          <Text>sauf disposition contraire, tout montant dont la présente loi prévoit le calcul selon une formule algébrique et qui est négatif doit être considéré comme égal à zéro.</Text>
        </Section>
        </Body></Statute>"""
        sub_ast = {"sub": [{"var": "a"}, {"var": "b"}]}
        rules = [
            {
                "id": "R-DEF-SIGNED",
                "kind": "definition",
                "section": "146",
                "provision": "146(1)",
                "quote": "net factor means",
                "statement": "net factor",
                "formula": sub_ast,
            },
            {
                "id": "R-DEF-FLOORED",
                "kind": "definition",
                "section": "146",
                "provision": "146(1)",
                "quote": "deduction limit means",
                "statement": "deduction limit",
                "formula": sub_ast,
            },
        ]
        c3 = _c3_ids(self._run_xml(fr_xml, rules, "fr"))
        self.assertEqual(c3, {"R-DEF-FLOORED"})

    def test_part_scoped_floor_respects_part_boundaries(self):
        en_xml = """<Statute><Body>
        <Heading><Label>PART VIII</Label></Heading>
        <Section><Label>100</Label><Subsection><Label>(1)</Label>
          <Text>an amount determined by the formula A - B.</Text>
        </Subsection></Section>
        <Heading><Label>PART IX</Label></Heading>
        <Section><Label>125</Label>
          <Text>except as specifically otherwise provided, where an amount or a number is required under this part to be determined or calculated by or in accordance with an algebraic formula, if the amount or number when so determined or calculated would, but for this section, be a negative amount or number, it shall be deemed to be nil.</Text>
        </Section>
        <Section><Label>200</Label><Subsection><Label>(1)</Label>
          <Text>an amount determined by the formula A - B.</Text>
        </Subsection></Section>
        </Body></Statute>"""

        fr_xml = """<Statute><Body>
        <Heading><Label>PARTIE VIII</Label></Heading>
        <Section><Label>100</Label><Subsection><Label>(1)</Label>
          <Text>le montant calculé selon la formule suivante : A - B.</Text>
        </Subsection></Section>
        <Heading><Label>PARTIE IX</Label></Heading>
        <Section><Label>125</Label>
          <Text>sauf disposition contraire, tout montant ou nombre dont la présente partie prévoit le calcul selon une formule algébrique et qui est négatif doit être considéré comme égal à zéro.</Text>
        </Section>
        <Section><Label>200</Label><Subsection><Label>(1)</Label>
          <Text>le montant calculé selon la formule suivante : A - B.</Text>
        </Subsection></Section>
        </Body></Statute>"""

        sub_ast = {"sub": [{"var": "a"}, {"var": "b"}]}
        rules = [
            {"id": "PRE-PART", "section": "100", "provision": "100(1)", "quote": "formula", "formula": sub_ast},
            {"id": "IN-PART", "section": "200", "provision": "200(1)", "quote": "formula", "formula": sub_ast},
        ]
        for lang, xml_text in (("en", en_xml), ("fr", fr_xml)):
            c3 = _c3_ids(self._run_xml(xml_text, rules, lang))
            self.assertEqual(c3, {"IN-PART"}, f"lang={lang}")

    def test_outer_signed_and_inner_signed_formula_group_isolation(self):
        en_xml = """<Statute><Body>
        <Section><Label>89</Label>
          <Subsection><Label>(1)</Label>
            <Definition>
              <Text><DefinedTermEn>grip</DefinedTermEn> means the positive or negative amount determined by the formula</Text>
              <FormulaGroup><Formula>A - B</Formula><FormulaConnector>where</FormulaConnector>
                <FormulaDefinition><Text>B is the amount, if any, by which X exceeds Y.</Text></FormulaDefinition>
              </FormulaGroup>
            </Definition>
          </Subsection>
          <Subsection><Label>(8)</Label>
            <Text>there shall be included the amount determined by the formula</Text>
            <FormulaGroup><Formula>A + C - H</Formula><FormulaConnector>where</FormulaConnector>
              <FormulaDefinition><Text>C is the amount, if any, by which X exceeds Y; and H is the positive or negative amount determined by K - L.</Text></FormulaDefinition>
            </FormulaGroup>
          </Subsection>
          <Subsection><Label>(9)</Label>
            <Text>the taxpayer shall add all positive amounts, and may deduct all negative amounts, determined by the formula</Text>
            <FormulaGroup><Formula>A - B</Formula></FormulaGroup>
          </Subsection>
        </Section>
        <Section><Label>257</Label>
          <Text>except as specifically otherwise provided, where an amount or a number is required under this act to be determined or calculated by or in accordance with an algebraic formula, if the amount or number when so determined or calculated would, but for this section, be a negative amount or number, it shall be deemed to be nil.</Text>
        </Section>
        </Body></Statute>"""

        fr_xml = """<Statute><Body>
        <Section><Label>89</Label>
          <Subsection><Label>(1)</Label>
            <Definition>
              <Text><DefinedTermFr>crtg</DefinedTermFr> correspond à la somme positive ou négative obtenue par la formule suivante : (<DefinedTermEn>grip</DefinedTermEn>)</Text>
              <FormulaGroup><Formula>A - B</Formula><FormulaConnector>où :</FormulaConnector>
                <FormulaDefinition><Text>B représente l'excédent éventuel de X sur Y.</Text></FormulaDefinition>
              </FormulaGroup>
            </Definition>
          </Subsection>
          <Subsection><Label>(8)</Label>
            <Text>est tenue d'inclure la somme obtenue par la formule suivante :</Text>
            <FormulaGroup><Formula>A + C - H</Formula><FormulaConnector>où :</FormulaConnector>
              <FormulaDefinition><Text>C représente l'excédent éventuel de X sur Y; H la somme positive ou négative obtenue par K - L.</Text></FormulaDefinition>
            </FormulaGroup>
          </Subsection>
          <Subsection><Label>(9)</Label>
            <Text>doit ajouter les montants positifs, et peut déduire les montants négatifs, déterminés selon la formule suivante :</Text>
            <FormulaGroup><Formula>A - B</Formula></FormulaGroup>
          </Subsection>
        </Section>
        <Section><Label>257</Label>
          <Text>sauf disposition contraire, tout montant ou nombre dont la présente loi prévoit le calcul selon une formule algébrique et qui est négatif doit être considéré comme égal à zéro.</Text>
        </Section>
        </Body></Statute>"""

        sub_ast = {"sub": [{"var": "a"}, {"var": "b"}]}
        exc_ast = {"excess": [{"var": "a"}, {"var": "b"}]}
        rules = [
            {"id": "GRIP-SUB", "kind": "definition", "section": "89", "provision": "89(1)", "quote": "grip means", "statement": "grip", "formula": sub_ast},
            {"id": "GRIP-EXC", "kind": "definition", "section": "89", "provision": "89(1)", "quote": "grip means", "statement": "grip", "formula": exc_ast},
            {"id": "LRIP-EXC", "section": "89", "provision": "89(8)", "quote": "formula", "formula": exc_ast},
            {"id": "LRIP-SUB", "section": "89", "provision": "89(8)", "quote": "formula", "formula": sub_ast},
            {"id": "PLURAL-SUB", "section": "89", "provision": "89(9)", "quote": "formula", "formula": sub_ast},
            {"id": "PLURAL-EXC", "section": "89", "provision": "89(9)", "quote": "formula", "formula": exc_ast},
        ]
        for lang, xml_text in (("en", en_xml), ("fr", fr_xml)):
            c3 = _c3_ids(self._run_xml(xml_text, rules, lang))
            self.assertEqual(c3, {"GRIP-EXC", "LRIP-SUB", "PLURAL-EXC"}, f"lang={lang}")


@unittest.skipUnless(
    XML_EN_ITA.exists() and XML_FR_ITA.exists() and XML_EN_ETA.exists() and XML_FR_ETA.exists(),
    "official laws-lois-xml source not checked out in src-data/",
)
class TestComparatorsC3OfficialCorpus(unittest.TestCase):
    """Verify #224 defect cases and controls against the official Justice Canada XML."""

    def test_corp_basics_excess_worded_sub_rules_flagged(self):
        cb = [r for r in _load_rules("ita-corp-basics-rules.json")
              if r["id"] in ("ITA-123.4-1A", "ITA-123.4-1B")]
        for lang, xml_path in (("en", XML_EN_ITA), ("fr", XML_FR_ITA)):
            flags, err = cmp.run(cb, str(xml_path), lang)
            self.assertIsNone(err)
            self.assertEqual(_c3_ids(flags), {"ITA-123.4-1A", "ITA-123.4-1B"})

    def test_gst_credit_unfloored_sub_caught_and_floored_excess_clean(self):
        gst = _load_rules("ita-gst-credit-rules.json")
        # Floored rules pass C3 cleanly in EN and FR
        for lang, xml_path in (("en", XML_EN_ITA), ("fr", XML_FR_ITA)):
            flags, err = cmp.run(gst, str(xml_path), lang)
            self.assertIsNone(err)
            self.assertEqual(_c3_ids(flags), set())

        # Unfloored sub copies of all 12 s. 122.5 excess rules (9 were sampled in Gate 3) must all be flagged
        unfloored = []
        for r in copy.deepcopy(gst):
            if r.get("formula") and cmp.formula_top(r["formula"]) == "excess":
                r["formula"] = {"sub": r["formula"]["excess"]}
                unfloored.append(r)
        expected = {r["id"] for r in unfloored}
        self.assertEqual(len(expected), 12)
        for lang, xml_path in (("en", XML_EN_ITA), ("fr", XML_FR_ITA)):
            flags, err = cmp.run(unfloored, str(xml_path), lang)
            self.assertIsNone(err)
            self.assertEqual(_c3_ids(flags), expected)

    def test_registered_plans_excess_and_remaining_clean(self):
        rp_all = _load_rules("ita-registered-plans-rules.json")
        s257_pure = [
            r for r in rp_all
            if r["id"] in (
                "ITA-146-8.92", "ITA-146.3-6.3", "ITA-146.2-9-C",
                "ITA-146.6-12", "ITA-207.01-1-TPIB",
            )
        ]
        rp = [
            r for r in rp_all
            if r["id"] in (
                "ITA-146-7", "ITA-146-8.92", "ITA-146.3-6.3", "ITA-146.3-10",
                "ITA-146.2-9-C", "ITA-146.6-1-NRFTA", "ITA-146.6-12",
                "ITA-198-5", "ITA-204.2-1.2", "ITA-207.01-1-EFA-A", "ITA-207.01-1-TPIB",
            )
        ]
        for lang, xml_path in (("en", XML_EN_ITA), ("fr", XML_FR_ITA)):
            flags, err = cmp.run(rp, str(xml_path), lang)
            self.assertIsNone(err)
            self.assertEqual(_c3_ids(flags), set(), f"lang={lang}")

        # Flipping s. 257 rules without local floor words to sub must trigger general_floor in EN and FR
        flipped = []
        for r in copy.deepcopy(s257_pure):
            self.assertEqual(cmp.formula_top(r["formula"]), "excess")
            r["formula"] = {"sub": r["formula"]["excess"]}
            flipped.append(r)
        expected_flipped = {r["id"] for r in flipped}
        for lang, xml_path in (("en", XML_EN_ITA), ("fr", XML_FR_ITA)):
            flags, err = cmp.run(flipped, str(xml_path), lang)
            self.assertIsNone(err)
            c3_flags = [f for f in flags if f["check"] == "C3"]
            self.assertEqual({f["rule"] for f in c3_flags}, expected_flipped, f"lang={lang}")
            for f in c3_flags:
                self.assertIn("general statutory nil floor", f["evidence"])

        # ITA-146-1-RDL (unfloored sub in 146(1) definitions) must flag in BOTH EN and FR
        rdl = [r for r in rp_all if r["id"] == "ITA-146-1-RDL"]
        for lang, xml_path in (("en", XML_EN_ITA), ("fr", XML_FR_ITA)):
            flags, err = cmp.run(rdl, str(xml_path), lang)
            self.assertIsNone(err)
            self.assertEqual(_c3_ids(flags), {"ITA-146-1-RDL"}, f"lang={lang}")

    def test_gate3_controls_and_prose_subtractions_preserved(self):
        div = [r for r in _load_rules("ita-dividends-integration-rules.json")
               if r["id"] in ("DIV-89-5A", "DIV-89-1-GRIP", "DIV-89-6A")]
        cg = [r for r in _load_rules("ita-capital-gains-core-rules.json")
              if r["id"] in ("ITA-41-2", "ITA-40-2C")]
        cb = [r for r in _load_rules("ita-corp-basics-rules.json")
              if r["id"] == "ITA-125-3.1"]
        losses_ctrl = [r for r in _load_rules("ita-losses-rules.json")
                       if r["id"] == "ITA-111-5-1"]
        controls = div + cg + cb + losses_ctrl
        for lang, xml_path in (("en", XML_EN_ITA), ("fr", XML_FR_ITA)):
            flags, err = cmp.run(controls, str(xml_path), lang)
            self.assertIsNone(err)
            self.assertEqual(_c3_ids(flags), set(), f"lang={lang}")

    def test_eta_part_ix_s125_and_signed_opt_outs(self):
        rf = [r for r in _load_rules("eta-registration-filing-rules.json")
              if r["id"] in ("RF-225-1", "RF-228-2.3D-i", "RF-228-3A", "RF-240-7")]
        itc = [r for r in _load_rules("eta-input-tax-credits-rules.json")
               if r["id"] in ("ITC-202-1", "ITC-225.1-2", "ITC-177.1-LEVY")]
        for lang, xml_path in (("en", XML_EN_ETA), ("fr", XML_FR_ETA)):
            flags, err = cmp.run(rf + itc, str(xml_path), lang)
            self.assertIsNone(err)
            self.assertEqual(_c3_ids(flags), {"ITC-177.1-LEVY"}, f"lang={lang}")

    @unittest.skipUnless(XML_EN_BIA.exists() and XML_FR_BIA.exists(), "B-3.xml missing")
    def test_bia_surplus_income_and_s112_clean(self):
        si = _load_rules("bia-surplus-income-rules.json")
        cp = [r for r in _load_rules("bia-claims-priorities-rules.json") if r["id"] == "BIA-112"]
        for lang, xml_path in (("en", XML_EN_BIA), ("fr", XML_FR_BIA)):
            flags, err = cmp.run(si + cp, str(xml_path), lang)
            self.assertIsNone(err)
            self.assertEqual(_c3_ids(flags), set(), f"lang={lang}")

    def test_signed_outer_vs_inner_signed_controls_bidirectional(self):
        div = _load_rules("ita-dividends-integration-rules.json")
        rp = _load_rules("ita-registered-plans-rules.json")

        signed_controls = [
            r for r in div if r["id"] in ("DIV-89-1-GRIP", "DIV-89-5A", "DIV-89-6A")
        ] + [r for r in rp if r["id"] == "ITA-207.01-1-UTCR-B"]
        self.assertEqual(len(signed_controls), 4)

        floored_controls = [
            r for r in div if r["id"] in ("DIV-89-8", "DIV-89-9B", "DIV-89-10B")
        ]
        self.assertEqual(len(floored_controls), 3)

        # Unmutated controls pass cleanly in EN and FR
        for lang, xml_path in (("en", XML_EN_ITA), ("fr", XML_FR_ITA)):
            flags, err = cmp.run(signed_controls + floored_controls, str(xml_path), lang)
            self.assertIsNone(err)
            self.assertEqual(_c3_ids(flags), set(), f"lang={lang}")

        # Flipping signed controls from sub -> excess must trigger C3 in EN and FR
        mutated_signed = []
        for r in copy.deepcopy(signed_controls):
            self.assertEqual(cmp.formula_top(r["formula"]), "sub")
            r["formula"] = {"excess": r["formula"]["sub"]}
            mutated_signed.append(r)

        # Flipping floored controls from excess -> sub must trigger C3 in EN and FR
        mutated_floored = []
        for r in copy.deepcopy(floored_controls):
            self.assertEqual(cmp.formula_top(r["formula"]), "excess")
            r["formula"] = {"sub": r["formula"]["excess"]}
            mutated_floored.append(r)

        expected = {r["id"] for r in mutated_signed + mutated_floored}
        for lang, xml_path in (("en", XML_EN_ITA), ("fr", XML_FR_ITA)):
            flags, err = cmp.run(mutated_signed + mutated_floored, str(xml_path), lang)
            self.assertIsNone(err)
            self.assertEqual(_c3_ids(flags), expected, f"lang={lang}")


if __name__ == "__main__":
    unittest.main()
