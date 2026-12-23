# Independent second reading — cc-custody-sentence-calculation

- **Block:** `cc-custody-sentence-calculation` (Custody sentence calculation)
- **Act:** Criminal Code (C-46), Part XXIII: ss. 743 to 744
- **Layer:** `second-reading`
- **Why `second-reading` (not `cross-family-judge`):** `docs/rules-blocks.json` on `main` does not record the drafter's model family (it lists only `holder: "richardsondx"` and prior `second-reading` runs). Per repository rules, a run is filed as `cross-family-judge` only when `main` records the drafter's model family and the judge's differs.
- **Role:** independent lawyer agent (blind second reading, Google Gemini)
- **Model family and version:** Google Gemini (`Gemini Helium (Medium)`)
- **Date:** 2026-12-21
- **Human sign-off:** none
- **Source version:** Justice Canada `laws-lois-xml` `855cdfc65207a6906c414e09a77d7f93267c5356`; Criminal Code C-46 EN (`sha256:acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`) and FR (`sha256:b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`), `lims:pit-date` `2026-07-18`, `lims:current-date` `2026-07-21`.
- **Statement hash:** `stmt-eaea42af` (from `docs/rules-blocks.json` on `main`; live `agent.txt` endpoint reported `stmt-8296fe85`).
- **Scope:** 26 of 26 rules, 8 fields per rule (208 fields: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`), judged blind against the full scoped EN and FR XML.
- **Raw verdict file:** `verifications/cc-custody-sentence-calculation/google-gemini-helium-medium-2026-12-21.json`

## Mechanical checks

- `python3 tools/check_golden.py --committed-only`: **PASS**
- `python3 tools/check_counts.py`: **PASS**
- `python3 tools/rules_cc-custody-sentence-calculation.py`: **PASS** (26 rules, 17 edges / 3 internal, 29 defLinks, 54 prose conditions, 3 typed formulas, 3 Lean golden checks)
- `python3 tools/accounting.py`: 1 documented false positive (`CC-743.1-5 [overrides/T1]` — `"is subject to two or more terms of imprisonment"` is an ordinary factual relation, not an override)
- `python3 tools/comparators.py`: 6 documented warnings (`CC-743.6-1`, `CC-743.6-1.1`, `CC-743.6-1.2`, EN & FR — dollar-oriented detector does not match the literal 10-year cap)
- `lake env lean CaLaw/Rules/CustodySentenceCalculation.lean`: **PASS**
- `lake env lean tests/boundary/CustodySentenceCalculation.lean`: **PASS** (15 theorems)
- `grep` for `sorry` / `native_decide` in `CaLaw/` and `Rules/`: **CLEAN**

## Verdict summary

- **Rules judged:** 26
- **Fields judged:** 208 (26 x 8)
- **Field verdicts:** `201 ok`, `2 contestable`, `5 missing`, `0 wrong`

### Defects / findings by field and class

- **`kind` (`contestable` x1):**
  - `CC-743.1-3`: encodes s. 743.1(3) as `applicationGate` even though `"shall, unless a special prison is prescribed by law, be sentenced to imprisonment in a prison or other place of confinement, other than a penitentiary"` imposes a mandatory default sentencing placement duty parallel to `CC-743.1-1` (`duty`).
- **`actor` (`contestable` x1):**
  - `CC-743.1-3`: names `"a person sentenced to imprisonment who is outside subsections (1) and (2)"` instead of `"the sentencing court"`, inconsistent with sibling rules `CC-743.1-1` and `CC-743.1-3.1`.
- **`defLinks` (`missing` x5, low-impact cross-rule consistency):**
  - `CC-743.1-5`: omits `CC-2-PERSON` (siblings `CC-743.1-1`–`4` link it).
  - `CC-743.1-5-REDUCED`: omits `CC-2-PERSON` (siblings `CC-743.1-1`–`4` link it).
  - `CC-743.21-2-A`: omits `CC-2-PERSON` and `CC-2-IND` (`CC-743` links both).
  - `CC-743.21-2-B`: omits `CC-2-PERSON` (`CC-743` and `CC-743.1(1)–(4)` link it).
  - `CC-744-RECEIPT`: omits `CC-2-PO`, `CC-2-PERSON`, and `CC-716-MANDAT` (all three siblings `CC-744-ARREST`, `CC-744-CONVEY`, `CC-744-DELIVER` link them).

### Gap calls

- `CC-743.1-6-PENITENTIARY`: whether a Governor in Council order has fixed a day under s. 743.1(6) and full CCRA s. 15(2) text.

### Escalations

- `CC-743.1-3`: whether the residual placement tier should remain `applicationGate` (person actor) or match `CC-743.1-1` as `duty` (sentencing court actor).

## Disagreements with prior runs

Prior runs were inspected only after writing `google-gemini-helium-medium-2026-12-21.json`.

- **`CC-743.1-3` (`kind`, `actor`):** This run marks both `contestable`; the prior blind second reading (`OpenAI Codex gpt-6-luna`, 2026-12-17) sustained both.
- **`CC-743.1-5`, `CC-743.1-5-REDUCED`, `CC-743.21-2-A`, `CC-743.21-2-B`, `CC-744-RECEIPT` (`defLinks`):** This run marks `missing` for inconsistent omission of `CC-2-PERSON` (plus `CC-2-IND` on `CC-743.21-2-A`, and `CC-2-PO` / `CC-716-MANDAT` on `CC-744-RECEIPT`) relative to sibling rules in the same sections; the prior run sustained `defLinks: []` on those five rules (after adding `CC-2-PERSON` to `CC-744-CONVEY` and `CC-744-DELIVER`).
- **`CC-743.3` (`actor`, `defLinks`) and `CC-743.6-1.2` (`conditions`, `defLinks`):** Prior run recorded these 4 fields as `applied` (interpretive/external-gap caveats); this run recorded them as `ok` within the block's documented named-gap conventions.

## Bilingual notes & CBCA/Securities intersection

- Official French XML (`fra/lois/C-46.xml`) was read directly for all 9 sections (ss. 743–744). All substantive divergences (`743.1(1)` federal-Act limiter, `743.21(1)` sentencing judge vs `tribunal`, `743.6(1)/(1.1)/(1.2)` release vs eligibility and deterrence phrasing, `743.6(2)` specific/general deterrence vs `l’effet dissuasif`) are already accurately recorded/reserved in the rule records.
- No intersection with the CBCA or provincial Securities Acts identified (purely Criminal Code Part XXIII sentencing/custody provisions).

## Not checked

- French version (external regimes outside the pinned C-46 XML: CCRA, YCJA, YOA)
- case law
- guidance divergence
- provisions outside the closure (including external CCRA, YCJA, YOA, and any s. 743.1(6) order)
- versions after the pinned date (`2026-07-18`)

## Bottom line

Zero `wrong` verdicts across 208 fields. The block's substantive statutory encoding, typed `s. 743.6` formulas, boundary suite, and bilingual reservations are solid. Two minor `contestable` classification/actor consistency points (`CC-743.1-3`) and five low-impact `defLinks` consistency omissions (`CC-743.1-5`, `CC-743.1-5-REDUCED`, `CC-743.21-2-A`, `CC-743.21-2-B`, `CC-744-RECEIPT`) are recorded for future cleanup in a separate PR.
