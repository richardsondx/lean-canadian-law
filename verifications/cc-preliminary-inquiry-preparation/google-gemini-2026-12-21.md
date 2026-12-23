# Cross-family verification: `cc-preliminary-inquiry-preparation`

- **Block:** `cc-preliminary-inquiry-preparation` (`Preliminary inquiry preparation`)
- **Act:** Criminal Code (C-46), Part XVIII §§ 536.3, 536.4, 536.5, 537, 538 and 539
- **Layer:** `cross-family-judge`
- **Model family and version:** Google Gemini (`Gemini Helium (Medium)`)
- **Drafter family on `main`:** OpenAI Codex GPT-6 (recorded in `docs/rules-blocks.json` on `upstream/main` as `"Separate Steward reviewer, OpenAI Codex GPT-6, same family as author"`)
- **Date:** 2026-12-21
- **Statement hash:** `stmt-aa1c5b41` (claim issue #1665)
- **Source version:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`, paired Criminal Code `C-46` point in time `2026-07-18`, XML `current-date` `2026-07-21`
  - EN `src-data/laws-lois-xml/eng/acts/C-46.xml`: SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`
  - FR `src-data/laws-lois-xml/fra/lois/C-46.xml`: SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`
- **Scope:** 26 rules, 208 fields (all 8 core fields per rule), 2 external override edges, 43 definition links, 30 prose conditions
- **Raw verdicts:** [`google-gemini-2026-12-21.json`](google-gemini-2026-12-21.json)

## Mechanical checks (Layers 0–2)

| Check | Result |
| --- | --- |
| `python3 tools/rules_cc-preliminary-inquiry-preparation.py` | 26 rules; 2 edges (0 resolved, 2 marked unencoded); 43 definition links; 30 prose conditions; all quote, override-words and section checks pass |
| `lake env lean CaLaw/Rules/CcPreliminaryInquiryPreparation.lean` | Exit 0 (clean) |
| `grep -rnE '\b(sorry\|native_decide)\b' CaLaw/ Rules/` | Clean (none found) |
| `python3 tools/check_golden.py --committed-only` | `GOLDEN CHECK PASSED (committed-only)` |
| `python3 tools/check_counts.py` | `COUNTS CHECK PASSED` |
| `python3 tools/accounting.py --rules results/cc-preliminary-inquiry-preparation-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml` | `accounting: 26 rules, 0 unaccounted items` |
| `python3 tools/comparators.py --rules results/cc-preliminary-inquiry-preparation-rules.json --xml-en ... --xml-fr ...` | `comparator accounting: 0 formula rules, 0 unaccounted items` (`comparators`, `boundary`, `properties`: `not-applicable`) |

## Defect counts

- **Total fields judged:** 208 (26 rules × 8 fields)
- **`ok`:** 207
- **`wrong`:** 0
- **`missing`:** 1
- **`contestable`:** 0

By field and class:
- `conditions`: 1 `missing` (Pattern 33/35 — structured condition omitted while preserved in `statement`)
  - **`CC-537-1-g` (`537(1)(g)`):** `conditions` is `[]`, omitting the explicit temporal precondition `"after hearing any evidence that has been given on behalf of either of them"` (FR: `"après avoir entendu les témoignages rendus pour le compte de l’un ou l’autre d’entre eux"`). By contrast, sibling rule `CC-537-1-e` places its temporal limit in `conditions`.

All other 207 field verdicts across `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, and `defLinks` are `ok`.

## Applicability & bilingual notes

- All 26 encoded rules correspond to live operative provisions at `pit-date="2026-07-18"`; repealed placeholders (`537(1)(k)`, `537(3)–(4)`, `539(4)`) are excluded.
- `CC-537-1.001` (`inforce-start-date="2026-07-18"`) transitional rule verified directly in both EN and FR `C-46.xml` Related Provisions (`2026, c. 19, s. 108` / `2026, ch. 19, art. 108`), applying to any matter or proceeding ongoing on commencement day.
- Recorded EN/FR nuances confirmed faithful in the rules:
  - `CC-536.3`: EN `"the witnesses"` vs FR `"le nom des témoins"`
  - `CC-536.4-2`: EN `"admissions of fact ... and any agreement"` vs FR `"tout aveu et tous points qui ont fait l’objet d’un accord"`
  - `CC-537-1-i`: EN `"best interests of the administration of justice"` vs FR `"l’intérêt de la justice"`
  - `CC-537-1.001`: EN `"readily available"` vs FR `"à sa disposition"`
  - `CC-537-1.01`: EN `"limit the witnesses"` vs FR `"limiter ... le nombre de témoins"` (minor note: `statement` omits non-exhaustive `"among other things"` / `"notamment"`)
  - `CC-537-1.02`: EN `"section 715 or 715.01"` vs FR `"articles 715 et 715.01"`
  - `CC-537-1.1`: EN `"immediate cessation"` vs FR `"la cessation"`
  - `CC-537-2`: EN outside territorial-division jurisdiction vs FR another territorial division of the same province (overlap reserved)
- Gap calls noted: `CC-536.5-FILE` (statutory passive wording leaves the filer unspecified) and `CC-538` (incorporated ss. 556(1)–(2) are outside this slice).
- Cross-statute note (CBCA / provincial Securities Acts): Criminal Code Part XVIII preliminary inquiry procedure; no direct CBCA or provincial Securities Act cross-reference appears in §§ 536.3–539, though `CC-538` (`s. 538`) applies ss. 556(1)–(2) where an accused is an organization (which may include corporations prosecuted under the Code).

## Disagreements with prior runs

Compared after writing our blind verdict JSON against [`steward-corrective-reread.md`](steward-corrective-reread.md) (OpenAI Codex GPT-6, `second-reading`, 2026-12-18):
- **1 disagreement:** The prior same-family run passed all 26 rules with 0 defects. This cross-family run flags **`CC-537-1-g` `conditions` as `missing`** because the explicit temporal sequencing precondition `"after hearing any evidence that has been given on behalf of either of them"` is omitted from the empty structured `conditions` array despite appearing in `statement`.

## Not checked

Fixed 5-item menu:
- `French version` (the French XML text of §§ 536.3–539 was read in full and compared per rule; retained in the fixed menu because referenced provisions outside §§ 536.3–539 such as ss. 482, 482.1, 556, 715, 715.01, and Part XVI were not re-audited in French)
- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`

## Bottom line

High-quality encoding overall: 207 of 208 fields pass across all 26 rules, both exception override edges are verbatim and properly directed, all 43 definition links resolve to valid s. 2 definitions, bilingual nuances are accurately preserved, and Layers 0–2 are completely clean. **1 minor structural finding (`CC-537-1-g` `conditions`: `missing`)** is recorded for a separate fix PR.
