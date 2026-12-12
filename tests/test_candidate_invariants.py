#!/usr/bin/env python3
"""Regression & unit tests for tools/candidate_invariants.py (Machinery M2)."""

import glob
import json
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(REPO_ROOT / "tools"))

import candidate_invariants as m2  # noqa: E402


class TestCandidateInvariants(unittest.TestCase):
    def test_cwb_recovers_all_property_kinds(self):
        cwb_path = REPO_ROOT / "results" / "stage1-cwb-rules.json"
        data = json.loads(cwb_path.read_text(encoding="utf-8"))
        rep = m2.generate_candidates(data, source_path=str(cwb_path))

        self.assertEqual(rep["machinery"], "M2")
        self.assertEqual(rep["formulaRulesTotal"], 8)
        self.assertIn("CANDIDATES ONLY", rep["disclaimer"])
        for c in rep["candidates"]:
            self.assertEqual(c["status"], "candidate")

        kinds = rep["countsByKind"]
        for expected_kind in (
            "Floor",
            "UpperBound",
            "Monotone",
            "Antitone",
            "ClawbackBound",
            "Abuts",
            "Band",
            "Exclusive",
            "NoNetting",
        ):
            self.assertGreater(kinds.get(expected_kind, 0), 0, f"Missing kind {expected_kind}")

        # Floors on all 8 formula rules (7 unconditional, 1 conditional on prev >= 0)
        floors = [c for c in rep["candidates"] if c["propertyKind"] == "Floor"]
        self.assertEqual(len(floors), 8)
        adv_floor = [c for c in floors if c["rules"] == ["CWB-122.72-1"]][0]
        self.assertFalse(adv_floor["details"]["unconditional"])
        self.assertEqual(adv_floor["details"]["requiresNonnegVars"], ["prev"])

        # Exact abutment points 32244 (single) and 42197 (family 3b and 3c)
        abuts = [c for c in rep["candidates"] if c["propertyKind"] == "Abuts"]
        abut_map = {tuple(c["rules"]): c["details"]["abutmentPoint"] for c in abuts}
        self.assertEqual(abut_map[("CWB-122.7-2-single", "CWB-122.7-3a")], "32244")
        self.assertEqual(abut_map[("CWB-122.7-2-family", "CWB-122.7-3b")], "42197")
        self.assertEqual(abut_map[("CWB-122.7-2-family", "CWB-122.7-3c")], "42197")

        # Combined abutting clawback bounds at 15% (3/20)
        comb_cb = [
            c for c in rep["candidates"]
            if c["propertyKind"] == "ClawbackBound" and c["shape"] == "combined-abutting-phase-outs"
        ]
        self.assertEqual(len(comb_cb), 3)
        for c in comb_cb:
            self.assertEqual(c["details"]["combinedRate"], "3/20")
            self.assertFalse(c["details"]["stacks"])

        # Supplement-only bands: [32244, 37044), [42197, 46997), [42197, 51797)
        # AND each must record assumesSecondBaseAtCap=True because supplement depends on `wi`
        bands = {
            tuple(c["rules"]): c["details"]
            for c in rep["candidates"] if c["propertyKind"] == "Band"
        }
        self.assertEqual((bands[("CWB-122.7-2-single", "CWB-122.7-3a")]["lo"],
                          bands[("CWB-122.7-2-single", "CWB-122.7-3a")]["hi"]), ("32244", "37044"))
        self.assertTrue(bands[("CWB-122.7-2-single", "CWB-122.7-3a")]["assumesSecondBaseAtCap"])
        self.assertEqual(bands[("CWB-122.7-2-single", "CWB-122.7-3a")]["secondBaseVars"], ["wi"])
        self.assertEqual((bands[("CWB-122.7-2-family", "CWB-122.7-3b")]["lo"],
                          bands[("CWB-122.7-2-family", "CWB-122.7-3b")]["hi"]), ("42197", "46997"))
        self.assertEqual((bands[("CWB-122.7-2-family", "CWB-122.7-3c")]["lo"],
                          bands[("CWB-122.7-2-family", "CWB-122.7-3c")]["hi"]), ("42197", "51797"))

        # No-netting separating s. 122.7 formulas from s. 122.72 advance ("prev")
        nn = [c for c in rep["candidates"] if c["propertyKind"] == "NoNetting"]
        self.assertEqual(len(nn), 1)
        self.assertEqual(nn[0]["details"]["group2Rules"], ["CWB-122.72-1"])
        self.assertEqual(nn[0]["details"]["group2Vars"], ["prev"])

    def test_defect1_nested_phaseout_rate_sums(self):
        """Nested phase-outs on the same variable must sum their rates (1/10 + 2/10 = 3/10)."""
        synthetic = {
            "block": "nested-rate-test",
            "rules": [
                {
                    "id": "R-NESTED",
                    "provision": "1(1)",
                    "formula": {
                        "excess": [
                            {
                                "excess": [
                                    {"lit": "1000"},
                                    {"rate": ["1/10", {"excess": [{"var": "x"}, {"lit": "100"}]}]},
                                ]
                            },
                            {"rate": ["2/10", {"excess": [{"var": "x"}, {"lit": "200"}]}]},
                        ]
                    },
                }
            ],
        }
        rep = m2.generate_candidates(synthetic)
        cbs = [c for c in rep["candidates"] if c["propertyKind"] == "ClawbackBound"]
        self.assertEqual(len(cbs), 1)
        self.assertEqual(cbs[0]["details"]["rate"], "3/10")

    def test_defect2_unfloored_sub_does_not_abut_or_band(self):
        """Unfloored `sub` does NOT stop at zero; must emit stacking rate r1+r2 and NO Abuts/Band."""
        synthetic = {
            "block": "unfloored-sub-test",
            "rules": [
                {
                    "id": "R-UNFLOORED",
                    "provision": "1(1)",
                    "formula": {
                        "sub": [
                            {"lit": "100"},
                            {"rate": ["1/10", {"excess": [{"var": "x"}, {"lit": "0"}]}]},
                        ]
                    },
                },
                {
                    "id": "R-SECOND",
                    "provision": "1(2)",
                    "formula": {
                        "excess": [
                            {"lit": "50"},
                            {"rate": ["1/10", {"excess": [{"var": "x"}, {"lit": "1000"}]}]},
                        ]
                    },
                },
            ],
        }
        rep = m2.generate_candidates(synthetic)
        self.assertEqual(rep["countsByKind"].get("Abuts", 0), 0)
        self.assertEqual(rep["countsByKind"].get("Band", 0), 0)
        stacking = [
            c for c in rep["candidates"]
            if c["shape"] == "combined-stacking-phase-outs"
        ]
        self.assertEqual(len(stacking), 1)
        self.assertEqual(stacking[0]["details"]["stackedRate"], "1/5")

    def test_defect3_gst_3001_3004_oas_allowance_and_var_threshold(self):
        """Nested GST sub-phase-outs, OAS Allowance greater(0, sub(...)), and variable thresholds."""
        # 3a. ITA GST credit ss. 122.5(3.001)-(3.004) + (3) + (3.005)
        gst_path = REPO_ROOT / "results" / "ita-gst-credit-rules.json"
        gst_data = json.loads(gst_path.read_text(encoding="utf-8"))
        gst_rep = m2.generate_candidates(gst_data, source_path=str(gst_path))

        cb_by_rule = {
            c["rules"][0]: c["details"]["rate"]
            for c in gst_rep["candidates"]
            if c["propertyKind"] == "ClawbackBound" and len(c["rules"]) == 1
        }
        self.assertEqual(cb_by_rule["ITA-122.5-3-single"], "1/80")
        self.assertEqual(cb_by_rule["ITA-122.5-3.001-single"], "1/20")
        self.assertEqual(cb_by_rule["ITA-122.5-3.002-single"], "3/80")
        self.assertEqual(cb_by_rule["ITA-122.5-3.005-single"], "1/80")

        # Defect 5: GST sub-rooted single rules must get UpperBound
        ub_by_rule = {
            c["rules"][0]: c["details"]["cap"]
            for c in gst_rep["candidates"]
            if c["propertyKind"] == "UpperBound"
        }
        self.assertEqual(ub_by_rule["ITA-122.5-3-single"], "325/4")
        self.assertEqual(ub_by_rule["ITA-122.5-3.001-single"], "886")

        # Defect 7: GST (3)-(3.005) band must record assumesSecondBaseAtCap & unconditionalHi
        gst_bands = [
            c for c in gst_rep["candidates"]
            if c["propertyKind"] == "Band"
            and c["rules"] == ["ITA-122.5-3-single", "ITA-122.5-3.005-single"]
        ]
        self.assertEqual(len(gst_bands), 1)
        self.assertTrue(gst_bands[0]["details"]["assumesSecondBaseAtCap"])
        self.assertEqual(gst_bands[0]["details"]["hi"], "60012")
        self.assertEqual(gst_bands[0]["details"]["unconditionalHi"], "55332")

        # Defect 4b: GST couple rules (unbounded base with mul(112, var(n))) get stacking + Exclusive pairs
        couple_pairs = [
            c for c in gst_rep["candidates"]
            if c["propertyKind"] == "ClawbackBound"
            and "ITA-122.5-3-couple" in c["rules"]
            and "ITA-122.5-3.005-couple" in c["rules"]
        ]
        self.assertEqual(len(couple_pairs), 1)

        # 3b. OAS Allowance greater(0, sub(..., rate(3/4, var)))
        oa_path = REPO_ROOT / "results" / "oas-allowance-rules.json"
        oa_data = json.loads(oa_path.read_text(encoding="utf-8"))
        oa_rep = m2.generate_candidates(oa_data, source_path=str(oa_path))
        oa_cb = {
            c["rules"][0]: c["details"]["rate"]
            for c in oa_rep["candidates"]
            if c["propertyKind"] == "ClawbackBound" and len(c["rules"]) == 1
        }
        self.assertEqual(oa_cb["OAS-22-3-b"], "3/4")
        self.assertEqual(oa_cb["OAS-22-4-b"], "3/4")

        # 3c. Non-literal threshold still produces ClawbackBound
        var_thresh = {
            "block": "var-thresh-test",
            "rules": [
                {
                    "id": "R-VT",
                    "provision": "1(1)",
                    "formula": {
                        "excess": [
                            {"lit": "500"},
                            {"rate": ["1/5", {"excess": [{"var": "inc"}, {"var": "thresh"}]}]},
                        ]
                    },
                }
            ],
        }
        vt_rep = m2.generate_candidates(var_thresh)
        vt_cb = [c for c in vt_rep["candidates"] if c["propertyKind"] == "ClawbackBound"]
        self.assertEqual(len(vt_cb), 1)
        self.assertEqual(vt_cb[0]["details"]["rate"], "1/5")

    def test_defect4_equal_thresholds_emit_stacking_and_exclusive(self):
        """Two distinct provisions phasing out at the same threshold must emit stacking + Exclusive."""
        synthetic = {
            "block": "equal-thresh-test",
            "rules": [
                {
                    "id": "R-A",
                    "provision": "1(1)",
                    "formula": {
                        "excess": [
                            {"lit": "500"},
                            {"rate": ["1/10", {"excess": [{"var": "inc"}, {"lit": "20000"}]}]},
                        ]
                    },
                },
                {
                    "id": "R-B",
                    "provision": "2(1)",
                    "formula": {
                        "excess": [
                            {"lit": "400"},
                            {"rate": ["1/5", {"excess": [{"var": "inc"}, {"lit": "20000"}]}]},
                        ]
                    },
                },
            ],
        }
        rep = m2.generate_candidates(synthetic)
        stacking = [c for c in rep["candidates"] if c["shape"] == "combined-stacking-phase-outs"]
        excl = [c for c in rep["candidates"] if c["propertyKind"] == "Exclusive"]
        self.assertEqual(len(stacking), 1)
        self.assertEqual(stacking[0]["details"]["stackedRate"], "3/10")
        self.assertEqual(len(excl), 1)

    def test_defect5_and_6_additive_caps_and_negative_cap_under_excess(self):
        """Additive caps (`OAS-2-INCOME-B1` -> 10000) and negative cap under `excess` clamped to 0."""
        gis_path = REPO_ROOT / "results" / "oas-gis-rules.json"
        gis_data = json.loads(gis_path.read_text(encoding="utf-8"))
        gis_rep = m2.generate_candidates(gis_data, source_path=str(gis_path))

        gis_ub = {
            c["rules"][0]: c["details"]["cap"]
            for c in gis_rep["candidates"]
            if c["propertyKind"] == "UpperBound"
        }
        self.assertEqual(gis_ub["OAS-2-INCOME-B1"], "10000")

        gis_cb = {
            c["rules"][0]: c["details"]["rate"]
            for c in gis_rep["candidates"]
            if c["propertyKind"] == "ClawbackBound" and len(c["rules"]) == 1
        }
        self.assertEqual(gis_cb["OAS-12.1-1A"], "1/48")

        # Defect 6: negative cap under `excess` must clamp to 0 (never emit -5)
        neg_cap = {
            "block": "neg-cap-test",
            "rules": [
                {
                    "id": "R-NEG",
                    "provision": "1(1)",
                    "formula": {
                        "excess": [
                            {"lesser": [{"lit": "-5"}, {"var": "x"}]},
                            {"var": "y"},
                        ]
                    },
                }
            ],
        }
        neg_rep = m2.generate_candidates(neg_cap)
        neg_ub = [c for c in neg_rep["candidates"] if c["propertyKind"] == "UpperBound"]
        self.assertEqual(len(neg_ub), 1)
        self.assertEqual(neg_ub[0]["details"]["cap"], "0")

    def test_fuzz_hardening_zero_band_var_cap_and_nonlinear_base(self):
        """Regression tests for all 3 synthetic edge cases found by adversarial fuzzing."""
        # 1. Second base cap == 0 must NOT emit a false Band
        zero_band = {
            "block": "zero-band-test",
            "rules": [
                {
                    "id": "R-A",
                    "provision": "1(1)",
                    "formula": {
                        "excess": [
                            {"lit": "100"},
                            {"rate": ["1/10", {"excess": [{"var": "x"}, {"lit": "0"}]}]},
                        ]
                    },
                },
                {
                    "id": "R-B",
                    "provision": "1(2)",
                    "formula": {
                        "excess": [
                            {"lit": "0"},
                            {"rate": ["1/10", {"excess": [{"var": "x"}, {"lit": "5000"}]}]},
                        ]
                    },
                },
            ],
        }
        zb_rep = m2.generate_candidates(zero_band)
        self.assertEqual(zb_rep["countsByKind"].get("Band", 0), 0)

        # 2. Variable cap under `excess` must set requiresNonnegInputs=True
        var_cap = {
            "block": "var-cap-test",
            "rules": [
                {
                    "id": "R-VC",
                    "provision": "1(1)",
                    "formula": {
                        "excess": [
                            {"lesser": [{"var": "z"}, {"var": "w"}]},
                            {"excess": [{"var": "y"}, {"lit": "10"}]},
                        ]
                    },
                }
            ],
        }
        vc_rep = m2.generate_candidates(var_cap)
        vc_ub = [c for c in vc_rep["candidates"] if c["propertyKind"] == "UpperBound"]
        self.assertEqual(len(vc_ub), 1)
        self.assertTrue(vc_ub[0]["details"]["requiresNonnegInputs"])

        # 3. Nonlinear base `mul(x, y)` must NOT emit an unsound fallback ClawbackBound rate
        nonlin = {
            "block": "nonlin-base-test",
            "rules": [
                {
                    "id": "R-NL",
                    "provision": "1(1)",
                    "formula": {
                        "excess": [
                            {"mul": [{"var": "x"}, {"var": "y"}]},
                            {"rate": ["1/10", {"excess": [{"var": "x"}, {"lit": "100"}]}]},
                        ]
                    },
                },
                {
                    "id": "R-LIN",
                    "provision": "1(2)",
                    "formula": {
                        "excess": [
                            {"lit": "500"},
                            {"rate": ["1/10", {"excess": [{"var": "x"}, {"lit": "200"}]}]},
                        ]
                    },
                },
            ],
        }
        nl_rep = m2.generate_candidates(nonlin)
        nl_pair_cb = [
            c for c in nl_rep["candidates"]
            if c["propertyKind"] == "ClawbackBound" and "R-NL" in c["rules"]
        ]
        self.assertEqual(len(nl_pair_cb), 0)

    def test_stacking_vs_separated_synthetic_pairs(self):
        synthetic = {
            "block": "synthetic-test",
            "rules": [
                {
                    "id": "R-BASE",
                    "provision": "1(1)",
                    "formula": {
                        "excess": [
                            {"lit": "1000"},
                            {"rate": ["10/100", {"excess": [{"var": "inc"}, {"lit": "10000"}]}]},
                        ]
                    },
                },
                {
                    "id": "R-OVERLAP",
                    "provision": "1(2)",
                    "formula": {
                        "excess": [
                            {"lit": "500"},
                            {"rate": ["20/100", {"excess": [{"var": "inc"}, {"lit": "15000"}]}]},
                        ]
                    },
                },
                {
                    "id": "R-SEPARATED",
                    "provision": "1(3)",
                    "formula": {
                        "excess": [
                            {"lit": "500"},
                            {"rate": ["5/100", {"excess": [{"var": "inc"}, {"lit": "25000"}]}]},
                        ]
                    },
                },
            ],
        }
        rep = m2.generate_candidates(synthetic)
        stacking = [
            c for c in rep["candidates"]
            if c["shape"] == "combined-stacking-phase-outs" and c["rules"] == ["R-BASE", "R-OVERLAP"]
        ]
        self.assertEqual(len(stacking), 1)
        self.assertTrue(stacking[0]["details"]["stacks"])
        self.assertEqual(stacking[0]["details"]["stackedRate"], "3/10")
        self.assertEqual(stacking[0]["details"]["overlapLo"], "15000")
        self.assertEqual(stacking[0]["details"]["overlapHi"], "17500")

        sep = [
            c for c in rep["candidates"]
            if c["shape"] == "combined-separated-phase-outs" and c["rules"] == ["R-BASE", "R-SEPARATED"]
        ]
        self.assertEqual(len(sep), 1)
        self.assertFalse(sep[0]["details"]["stacks"])
        self.assertEqual(sep[0]["details"]["combinedRate"], "1/10")

    def test_all_committed_blocks_smoke_and_cli(self):
        rule_files = sorted(glob.glob(str(REPO_ROOT / "results" / "*-rules.json")))
        self.assertGreater(len(rule_files), 10)
        for rf in rule_files:
            data = json.loads(Path(rf).read_text(encoding="utf-8"))
            rep = m2.generate_candidates(data, source_path=rf)
            md = m2.render_markdown(rep)
            self.assertIn("CANDIDATES ONLY", md)
            self.assertLessEqual(rep["countsByKind"].get("NoNetting", 0), 1)

        with tempfile.TemporaryDirectory() as td:
            out_json = Path(td) / "cwb.json"
            out_md = Path(td) / "cwb.md"
            proc = subprocess.run(
                [
                    sys.executable,
                    str(REPO_ROOT / "tools" / "candidate_invariants.py"),
                    "--rules",
                    str(REPO_ROOT / "results" / "stage1-cwb-rules.json"),
                    "--out",
                    str(out_json),
                    "--md",
                    str(out_md),
                ],
                capture_output=True,
                text=True,
                check=True,
            )
            self.assertEqual(proc.returncode, 0)
            parsed = json.loads(out_json.read_text(encoding="utf-8"))
            self.assertEqual(parsed["candidatesTotal"], 53)
            self.assertIn("32244", out_md.read_text(encoding="utf-8"))


if __name__ == "__main__":
    unittest.main()
