# Cross-family verification · `cc-summary-conviction-commencement`

- **Block:** `cc-summary-conviction-commencement` (`Summary conviction commencement`)
- **Act / Scope:** Criminal Code (`C-46`), Part XXVII, ss. 785–790 (25 rules, 200 fields)
- **Statement hash:** `stmt-62807433` (parent claim `#1512`, Ref `#975` hash `stmt-972498b6`)
- **Layer:** `cross-family-judge` (blind to prior runs' reasoning before completing verdicts)
- **Model family and version:** Google Gemini (Gemini Helium (Medium))
- **Same family as drafter?** No — `docs/rules-blocks.json` on `main` records `verifications[0].who` as `Separate blind bilingual Steward, OpenAI Codex GPT-6 family, same family as drafter`.
- **Date:** 2026-12-21
- **Source version:** Justice Canada `laws-lois-xml` `855cdfc65207a6906c414e09a77d7f93267c5356`, paired Criminal Code `C-46.xml` (`pit-date` 2026-07-18, `current-date` 2026-07-21), plus `S.C. 2019, c. 25` (`2019-c25_E.xml` / `2019-c25_F.xml`, ss. 315, 316, 360, 406).

## Mechanical layers (Layers 0–2)

- `python3 tools/check_golden.py --committed-only` — **PASS**
- `python3 tools/check_counts.py` — **PASS**
- `python3 tools/rules_cc-summary-conviction-commencement.py` — **PASS** (25 rules, 9 edges / 1 resolved, 48 defLinks, 28 prose conditions, 3 combinations, 14 golden theorems)
- `python3 tools/accounting.py --rules results/cc-summary-conviction-commencement-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml` — **PASS** (25 rules, 0 unaccounted items)
- `python3 tools/comparators.py --rules results/cc-summary-conviction-commencement-rules.json --xml-en ... --xml-fr ...` — **not-applicable** (0 formula rules, 0 unaccounted items)
- `boundary` / `properties` — **not-applicable** (no typed formulas)
- `lake env lean CaLaw/Rules/CcSummaryConvictionCommencement.lean` — **PASS** (exit 0)
- `lake build CaLaw` — **PASS** (278 jobs)
- `grep` for `sorry` / `native_decide` in `CaLaw/` and `Rules/` — **CLEAN**

## Result summary

- **Rules judged:** 25 / 25
- **Fields judged:** 200 / 200 (`kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`)
- **Verdicts:** 200 `ok`, 0 `wrong`, 0 `missing`, 0 `contestable`
- **Escalations:** none
- **Bilingual pass (*R. v. Daoust*):** Checked EN and FR across all 25 rules, Form 2, and `S.C. 2019, c. 25` ss. 315, 316, 360, 406. No irreconcilable EN/FR divergences found.
- **Disagreements with prior run (`second-reading-final.md`, OpenAI Codex GPT-6, 2026-12-17):** none.

## Gap calls (non-defect)

1. **`justice` (Criminal Code s. 2):** Used in `CC-785-INFORMATION`, `CC-785-PROCEEDINGS`, `CC-785-SUMMARY-CONVICTION-COURT`, `CC-788-2-*`, and `CC-790-*`. Not present in this block's declared `dependsOn` (`pilot-cc`, `cc-foundations-general`, `cc-appeals-supreme-court`), though encoded in other Criminal Code blocks on `main`.
2. **`territorial division` (Criminal Code s. 2):** Used in `CC-785-SUMMARY-CONVICTION-COURT`; not present in declared `dependsOn`.
3. **External cross-referenced provisions in `CC-785-SENTENCE`:** Substantive content of referenced Criminal Code sections, *Controlled Drugs and Substances Act* s. 16(1), and *Cannabis Act* s. 94(1) is outside this block's scope.

## Not checked

- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`

(Note: `French version` was checked across all 25 rules in the bilingual pass.)

## Artifact digests

- `tools/rules_cc-summary-conviction-commencement.py`: `2d073164b0b1719f5b28f130318a693e12f70244318bd62c6208792566b3d073`
- `results/cc-summary-conviction-commencement-rules.json`: `c194337cb05911a6bffcc02719d7315a4cb46e867fdeec54fc701aa99a0110fb`
- `CaLaw/Rules/CcSummaryConvictionCommencement.lean`: `24a647cfe80c57be9c240defcc2086a768e8838133dad9fe5f8ee1b06f3564ae`
- Raw JSON: [`google-gemini-helium-medium-2026-12-21.json`](google-gemini-helium-medium-2026-12-21.json)

## Bottom line

Clean independent cross-family pass: all 25 rules and 200 fields match the pinned EN and FR statutory text (including Form 2 and the `S.C. 2019, c. 25` s. 360/s. 406 transition), with zero defects, zero escalations, and zero disagreements with the prior same-family reading.
