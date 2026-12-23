# Verification run — `cc-summary-peace-bond-general` (Google Gemini)

- **Block:** `cc-summary-peace-bond-general` (*Summary peace bonds and general recognizances*, Criminal Code, C-46, Part XXVII, ss. 810 and 810.01)
- **Claim issue:** `#1591`
- **Statement hash:** `stmt-1c42026e`
- **Layer:** `second-reading` (`docs/rules-blocks.json` on `main` does not record the drafter's model family — it records only the OpenAI Codex GPT-6 Steward second readers — so per policy this run is filed as `second-reading`, not `cross-family-judge`)
- **Model family and version:** Google Gemini (Gemini Helium Medium runner with isolated subagent second reading)
- **Same family as the drafter?** Unknown (drafter's model family is not recorded on `main`). Different model family from the two recorded OpenAI Codex GPT-6 second readers.
- **Date:** 2026-12-21
- **Source version:** Justice Canada C-46 EN/FR, commit `855cdfc65207a6906c414e09a77d7f93267c5356`, `lims:pit-date` `2026-07-18` (EN sha256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`; FR sha256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`)
- **Raw verdicts artifact:** `verifications/cc-summary-peace-bond-general/google-gemini-2026-12-21.json` (sha256 `23d7670566a8c5b91aff5ecdb0e790e1c023957bf757c47093d70988ae8a6923`)

## Scope

- **Rules judged:** 42 of 42 (ss. 810 and 810.01)
- **Fields judged:** 336 of 336 (`kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`)
- **Bilingual pass:** Completed directly against official EN and FR C-46 XML (`lims:pit-date="2026-07-18"`).
- **Commercial / steering relevance note:** This block covers Criminal Code summary peace bonds (ss. 810 and 810.01, including intimidation/organized-crime peace bonds under s. 423.1). It does not intersect with CBCA or provincial Securities Acts.

## Mechanical Layers

- `python3 tools/check_golden.py --committed-only`: **PASS**
- `python3 tools/check_counts.py`: **PASS**
- `python3 tools/rules_cc-summary-peace-bond-general.py --check`: **PASS** (42 rules, 1 internal edge, 70 definition links, 55 prose conditions, 1 combination, 11 Lean golden checks)
- `lake env lean CaLaw/Rules/CcSummaryPeaceBondGeneral.lean`: **PASS** (exit 0)
- `grep -nE '\b(sorry|native_decide)\b' CaLaw/Rules/CcSummaryPeaceBondGeneral.lean`: **none**
- `accounting.py` / `comparators.py` / `boundary.py`: **not-applicable** (no accounting-vars file; 0 typed formulas)

## Findings

- **Verdict counts:** 335 `ok`, 0 `wrong`, 0 `missing`, 1 `contestable`
- **Defects by field and class:**
  - `defLinks`: 1 `contestable` — `CC-810.01-4.1` (`810.01(4.1)`), possible surplus definition link (Error Pattern #20): links `CC-810.01-8-AG` even though the chapeau text `"may add any reasonable conditions to the recognizance"` does not mention `"Attorney General"` (FR `"procureur général"`). That term appears only in paragraph `(b)` (`"if the Attorney General makes the request"`), whose own rule `CC-810.01-4.1-b` already carries `CC-810.01-8-AG`. Confirmed by an isolated second-reader subagent.
- **Minor bilingual / phrasing observations (all `ok`):**
  - `CC-810-3.1` & `CC-810-3.2`: EN `"Before making an order"` vs FR `"qui rend une ordonnance"` — accurately flagged in the rules' statements.
  - `CC-810-3.11-a` & `CC-810.01-5.1`: EN adds `"or dealt with"` (and `810(3.11)(a)` uses `"accused"` vs FR `"défendeur"`) — accurately noted; `CC-810.01-5.1` paraphrase `"otherwise dealt with"` confirmed `ok` by isolated second-reader subagent.
  - `CC-810-3.2-b`: EN adds `"in whole or in part"`, omitted in FR — accurately noted.
  - `CC-810.01-4.1-d`: FR explicitly adds `"dans l’engagement"`.
  - `CC-810.01-5`: EN `"shall consider"` vs FR `"doit décider"` — accurately noted.

## Disagreements with Prior Runs

- `CC-810.01-4.1` (`defLinks`): **Google Gemini** = `contestable` (surplus `CC-810.01-8-AG` on chapeau rule, Error Pattern #20); **Prior Steward run** (`steward-second-reading-final.json`) = `ok`.
- All other 335 fields agree with the prior Steward final and corrective readings.

## Not Checked

- case law
- guidance divergence
- provisions outside the closure
- versions after the pinned date

(The French statutory text *was* checked directly for all 42 rules at `lims:pit-date="2026-07-18"`.)

## Bottom Line

Clean substantive encoding of Criminal Code ss. 810 and 810.01 across both official languages: **335 `ok`, 0 `wrong`, 0 `missing`, 1 `contestable`** (`CC-810.01-4.1` `defLinks`, minor surplus link to `CC-810.01-8-AG` on the chapeau rule). No rules were modified in this verification-only PR.
