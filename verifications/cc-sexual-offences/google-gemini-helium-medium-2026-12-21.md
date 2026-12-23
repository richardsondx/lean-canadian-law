# Second reading: cc-sexual-offences

- **Block:** `cc-sexual-offences` (`Sexual offences and consent`)
- **Claim:** #1129; statement hash `stmt-fc509f1b` (from `docs/rules-blocks.json` on `main`; note: `https://law.nshipyard.com/b/cc-sexual-offences/agent.txt` reports `stmt-8f96f9fc`)
- **Layer:** `second-reading`
- **Reviewer of record:** lawyer agent, second reading (`Google Gemini`, `Gemini Helium (Medium)`)
- **Date:** 2026-12-21
- **Same family as the drafter?** No known match (`docs/rules-blocks.json` on `main` does not record the drafter's model family, so per `docs/judge-prompt.md` and `.github/PULL_REQUEST_TEMPLATE/verification.md` this run is filed as `second-reading` rather than `cross-family-judge`). Note: `tools/rules_cc-sexual-offences.py` docstring records `Drafting family: OpenAI Codex`.
- **Source version:** Criminal Code (`C-46`), EN/FR, Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; `lims:pit-date` `2026-07-18`; `lims:current-date` `2026-07-21`.
  - EN SHA-256 (`eng/acts/C-46.xml`): `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`
  - FR SHA-256 (`fra/lois/C-46.xml`): `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`

## Scope

- **Rules judged:** 30 of 30 (`CC-271-A` through `CC-275`, covering Criminal Code ss. 271–275)
- **Fields judged:** 240 (30 rules × 8 fields: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`)
- **Bilingual pass:** Completed for all 30 rules against official EN and FR C-46 XML.

## Summary of verdicts

- `ok`: 228
- `wrong`: 2 (`CC-274` `statement`, `CC-275` `kind`)
- `missing`: 8 (`CC-272-4` `conditions`, `CC-273-4` `conditions`, `CC-273.1-1` `conditions`, `CC-273.1-1.1` `conditions`, `CC-273.1-1.2` `conditions`, `CC-275` `conditions`, `CC-273.1-2` `overrides`, `CC-273.1-3` `overrides`)
- `contestable`: 2 (`CC-272-3` `statement`, `CC-273-3` `statement`)

## Findings by field and class

- **`statement` `contestable` ×2 (`CC-272-3`, `CC-273-3`):** EN excludes earlier convictions `"if 10 years have elapsed"` (≥ 10 years), while FR excludes `"des condamnations précédant de plus de dix ans"` (> 10 years). Under *R. v. Daoust*, the narrower shared meaning is strictly more than 10 years (`> 10 years`). Both rules currently leave the boundary described as unresolved rather than naming the shared meaning; both are formally escalated with EN and FR bases.
- **`statement` `wrong` ×1 (`CC-274`, pattern 43):** Combines two distinct statutory norms and actors into one rule: (1) the evidentiary rule that `"no corroboration is required for a conviction"` and (2) the prohibition that `"the judge shall not instruct the jury that it is unsafe to find the accused guilty in the absence of corroboration."`
- **`kind` `wrong` ×1 (`CC-275`):** Classifies an abrogation of common-law recent-complaint rules (`"are hereby abrogated"` / `"sont abolies"`) as `saving`, which per `docs/rule-shape.md` is for provisions that preserve a right, power, status, or liability.
- **`conditions` `missing` ×6 (`CC-272-4`, `CC-273-4`, `CC-273.1-1`, `CC-273.1-1.1`, `CC-273.1-1.2`, `CC-275`; patterns 33, 34, 36):** Structured `conditions` is empty (`[]`) on each rule despite express statutory scope restrictions, temporal concomitance prerequisites, or enumerated offence/subsection lists.
- **`overrides` `missing` ×2 (`CC-273.1-2`, `CC-273.1-3`; pattern 40 and `saving` convention):**
  - `CC-273.1-2` (`applicationGate`) operates `"For the purpose of subsection (1), no consent is obtained if"` but has `overrides: []` (missing edge to `273.1(1)`).
  - `CC-273.1-3` (`saving`) states `"Nothing in subsection (2) shall be construed as limiting..."` but has `overrides: []` (missing `exception` edge to `273.1(2)`).
- **Gap calls:** Definitions of `"firearm"`, `"restricted firearm"`, and `"prohibited firearm"` (CC s. 2 / s. 84) live outside the block closure and limit `CC-272-2-A`, `CC-272-2-A1`, `CC-273-2-A`, and `CC-273-2-A1`.

## Mechanical layers run

- `python3 tools/rules_cc-sexual-offences.py`: `C-46 cc-sexual-offences: 30 rules (4 definitions), 4 override edges (1 resolved inside the block, 3 marked unencoded), 21 defLinks, 1 combination theorems; all quote, override-words and section checks pass`
- `python3 tools/check_golden.py --committed-only`: `GOLDEN CHECK PASSED (committed-only): every committed-file golden expectation reproduced (0 fault(s) moved to the table class, listed above)`
- `python3 tools/check_counts.py`: `COUNTS CHECK PASSED: counts.json agrees with every recountable CSV`
- `python3 tools/accounting.py --rules results/cc-sexual-offences-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml`: `accounting: 30 rules, 1 unaccounted items` — `CC-274 [overrides/T1] trigger 'in the absence of'` (adjudicated false positive: wording describes the barred jury warning, not an override; matches documented false positive in `docs/rules-blocks.json`).
- `python3 tools/comparators.py --rules results/cc-sexual-offences-rules.json --xml-en src-data/laws-lois-xml/eng/acts/C-46.xml --xml-fr src-data/laws-lois-xml/fra/lois/C-46.xml`: `comparator accounting: 0 formula rules, 0 unaccounted items` (block has prose formulas only; `comparators`, `boundary`, `properties` are `not-applicable`).
- `lake env lean CaLaw/Rules/CcSexualOffences.lean` (via `$LEANLAWBAR_LAKE_SHIM`): exited 0.
- `grep -rnE '\b(sorry|native_decide)\b' CaLaw/Rules/CcSexualOffences.lean CaLaw/ Rules/`: no matches.

## Against prior runs

This run was completed blind to prior runs' raw verdict files and then compared:

- **Versus `Moonshot AI Kimi K3 via Ollama` (`cross-family-judge`, 2026-12-15):** Disagrees with its reported clean pass on `CC-272-3`/`CC-273-3` (unresolved ten-year boundary), `CC-272-4`/`CC-273-4`/`CC-273.1-1`/`CC-273.1-1.1`/`CC-273.1-1.2`/`CC-275` (`conditions`), `CC-273.1-2`/`CC-273.1-3` (`overrides`), `CC-274` (`statement`), and `CC-275` (`kind`).
- **Versus `OpenAI Codex GPT-6 Luna` (`adversarial`, 2026-12-15):** Independent convergence on all 12 flagged rule-fields, the `CC-274` accounting false positive, and the gap calls.
  - **One label difference:** For `CC-272-3` and `CC-273-3` (`statement`), this run classifies the unresolved EN/FR ten-year boundary as **`contestable`** (with formal escalations), whereas the prior Layer 5 run classified it as **`wrong`**.
  - **Coverage expansion:** The prior Layer 5 run judged 11 pattern-sensitive rules (88 fields); this run completed a full fresh field-by-field second reading across all 30 rules (240 fields).
  - **Pattern numbering note:** This run cites pattern 43 for `CC-274` ("Multiple statutory norms and actors collapsed into one rule"), matching the current `docs/error-patterns.md` (the prior run cited pattern 39).

## Not checked

- `case law` (including constitutional enforceability of mandatory minimums)
- `guidance divergence`
- `provisions outside the closure` (including external firearm definitions and cross-Act references)
- `versions after the pinned date`

## Evidence

- Raw verdicts: `verifications/cc-sexual-offences/google-gemini-helium-medium-2026-12-21.json`
- Summary: `verifications/cc-sexual-offences/google-gemini-helium-medium-2026-12-21.md`
- This run adds verdict files and the registry entry only; no rule files or prior verification runs were modified.
