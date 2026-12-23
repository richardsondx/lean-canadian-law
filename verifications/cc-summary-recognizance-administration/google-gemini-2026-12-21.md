# Verification Summary: `cc-summary-recognizance-administration`

- **Block:** `cc-summary-recognizance-administration` (*Summary recognizance administration*)
- **Claim issue / Statement hash:** `#1612` / `stmt-e8ffc574`
- **Layer:** `second-reading` (filed as `second-reading` because `docs/rules-blocks.json` on `main` does not record the drafter's model family; it records only the prior second-reading Steward reviewer's family, OpenAI Codex GPT-6)
- **Model family and version:** Google Gemini (Gemini Helium Medium runner with isolated second-reading check on borderline items)
- **Date:** 2026-12-21
- **Source version:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356` — Criminal Code (C-46) EN/FR `pit-date` `2026-07-18`, `current-to` `2026-07-21`; `SOR-2014-304` / `DORS-2014-304` `pit-date` `2018-11-23`, `current-to` `2025-07-24` (all four SHA-256 hashes verified exact).
- **Raw verdicts:** [`google-gemini-2026-12-21.json`](google-gemini-2026-12-21.json)

## Scope

- **Rules judged:** 46 / 46 (Criminal Code Part XXVII, ss. 810.21, 810.22, 810.3, 810.4, 810.5, 811, 811.1)
- **Fields judged:** 368 (46 × 8: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`)
- **Mechanical checks (all clean):**
  - `python3 tools/check_golden.py --committed-only`: PASSED
  - `python3 tools/check_counts.py`: PASSED
  - `python3 tools/rules_cc-summary-recognizance-administration.py`: 46 rules, 11 edges (3 internal), 60 definition links, 84 prose conditions, 4 combination & 15 Lean golden checks; all bilingual designation, commencement, repeal, quote, override-words, and section checks pass
  - `lake env lean CaLaw/Rules/CcSummaryRecognizanceAdministration.lean`: exit 0 (clean)
  - `grep` for `sorry` / `native_decide` in `CaLaw/` and `Rules/`: 0 matches
  - `comparators` / `boundary` / `properties`: `not-applicable` (prose conditions only, no typed formulas)

## Findings Summary

- **Verdict counts:** `363 ok`, **`5 contestable`**, `0 wrong`, `0 missing`
- **Defects by field and class:**
  - `conditions` — `contestable` × 3 (`CC-810.22-2-a`, `CC-810.22-2-b`, `CC-810.4-4`)
  - `amounts` — `contestable` × 2 (`CC-810.3-6-FIRST`, `CC-810.3-6-LATER`)
- **Disagreements with prior run (`OpenAI Codex GPT-6 Steward reader`, 2026-12-18 `CLEAR`):**
  1. `CC-810.22-2-a` (`conditions`): omits parent s. 810.22(2) transfer trigger (`"The transfer may be granted only with"`), unlike `CC-810.3-1-a..h` which repeat their parent chapeau conditions.
  2. `CC-810.22-2-b` (`conditions`): same parent-chapeau omission as `CC-810.22-2-a`.
  3. `CC-810.3-6-FIRST` (`amounts`): `amounts: []` for `"earlier than 24 hours"` (FR: `"moins de vingt-quatre heures"`) while `CC-811-a` populates `amounts` for `"four years"`.
  4. `CC-810.3-6-LATER` (`amounts`): `amounts: []` for `"at least seven days"` (FR: `"au moins sept jours"`), which also appears only in `statement`/`quote` and not `conditions`, inconsistent with `CC-811-a`.
  5. `CC-810.4-4` (`conditions`): `conditions: []` despite `"contravenes subsection (1) or (2)"` (FR: `"contrevient aux paragraphes (1) ou (2)"`), inconsistent with `CC-810.5-2`.
- **Gap calls preserved (4):** printed `810.03(7)(g)/(h)` vs actual `810.03(6)(g)/(h)` discrepancy in both languages and Form 51; `SOR/2014-304` ss. 16 & 18 omitting `810.011` and `810.03`; external `analyst` designation (`s. 320.11`/`320.4`); external cross-referenced ranges and `Interpretation Act` s. 35.
- **Note on focus scope:** This is a Criminal Code Part XXVII recognizance-administration block; no intersections with CBCA or provincial Securities Acts were identified.

## Not Checked

- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`

*(The French official XML version was checked directly at the pinned SHA-256 hashes; bilingual divergences on s. 810.22(2), s. 810.3(5)(b), s. 810.3(6), and s. 811.1(3) are all accurately handled.)*

## Bottom Line

No `wrong` or `missing` statutory defects were found across all 46 rules (368 fields). Five minor cross-slice consistency points are recorded as `contestable` for optional future cleanup.
