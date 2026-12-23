# Cross-family verification: `cc-summary-appeal-law-fees`

- **Block:** `cc-summary-appeal-law-fees` (`Summary appeals on a question of law and fees`)
- **Act & scope:** Criminal Code (`C-46`), Part XXVII, ss. 839–840 (10 rules, 80 fields)
- **Statement hash:** `stmt-f152eca8` (claim issue #1610)
- **Layer:** `cross-family-judge` (independent blind bilingual judge; drafter recorded on `main` in `docs/rules-blocks.json` at `verifications[0].who` as OpenAI Codex GPT-6 family, `"same model family"`)
- **Model family and version:** Google Gemini (`Gemini Helium (Medium)`)
- **Date:** 2026-12-21
- **Source version:** Justice Canada `laws-lois-xml` `855cdfc65207a6906c414e09a77d7f93267c5356`, paired Criminal Code `C-46` July 18, 2026 point in time (`lims:pit-date="2026-07-18"`, `lims:current-date="2026-07-21"`)
  - EN `eng/acts/C-46.xml` SHA-256: `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`
  - FR `fra/lois/C-46.xml` SHA-256: `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`
- **Raw verdict file:** [google-gemini-helium-medium-2026-12-21.json](google-gemini-helium-medium-2026-12-21.json)

## Mechanical layers (Layers 0–2)

- `python3 tools/check_golden.py --committed-only` — **PASS**
- `python3 tools/check_counts.py` — **PASS**
- `python3 tools/rules_cc-summary-appeal-law-fees.py` — **PASS** (`10 rules {'permission': 6, 'applicationGate': 1, 'power': 3}; 4 edges (4 resolved); 9 definition links; 24 prose conditions; 4 combinations; 9 golden theorems`)
- `python3 tools/accounting.py --rules results/cc-summary-appeal-law-fees-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml` — **PASS** (`10 rules, 0 unaccounted items`)
- `python3 tools/accounting.py --rules results/cc-summary-appeal-law-fees-rules.json --xml src-data/laws-lois-xml/fra/lois/C-46.xml` — **PASS** (`10 rules, 0 unaccounted items`)
- `comparators`, `boundary`, `properties` — `not-applicable` (prose-only block; no typed formulas)
- `lake env lean CaLaw/Rules/CcSummaryAppealLawFees.lean` — **PASS** (exit 0)
- `grep` for `sorry` / `native_decide` in `CaLaw/` and `Rules/` — **CLEAN**

## Findings summary

- **Fields judged:** 80 (10 rules × 8 fields)
- **Defects by field and class:** `defLinks` `missing` × 3 (**Pattern 18** — dropped definition link)
  - `CC-840-1` (`840(1)`): `defLinks` omits `CC-2-JUSTICE` (anchored to EN `"before summary conviction courts and justices"` / FR `"devant les cours des poursuites sommaires et devant les juges de paix"`).
  - `CC-840-2-EXCLUDE` (`840(2)`): `defLinks` omits `CC-2-JUSTICE` (same anchor).
  - `CC-840-2-REPLACE` (`840(2)`): `defLinks` omits `CC-2-JUSTICE` (same anchor).
  - `CC-2-JUSTICE` is already encoded in `results/cc-jury-prior-convictions-jurisdiction-rules.json` on `main`, though `cc-jury-prior-convictions-jurisdiction` is not currently listed in this block's `dependsOn`.
- **Remaining 77 fields:** `ok`
- **Gap calls (4):**
  1. `CC-839-1-b`: Part XXVII `"appeal court"` definition (`CC-829-1-APPEAL-COURT` / `s. 812(1)`) outside `dependsOn`.
  2. `CC-839-1.1`: Nunavut appeal court cross-references (`CC-812-2`, `CC-829-2-APPEAL-COURT-NUNAVUT`) outside `dependsOn`.
  3. `CC-839-2`: Substantive incorporated provisions (`ss. 673–689`, mutatis mutandis) outside block scope.
  4. `CC-840-1`: Schedule to Part XXVII tariff amounts, including the EN/FR wording difference at item 4, outside block scope.
- **Escalations:** None. (An isolated fresh second-reading subagent confirmed all four borderline calls: `CC-839-1-b` `statement` is `ok`; `CC-840-*` `defLinks` omitting `CC-2-JUSTICE` is `missing`; `CC-840-1` EN/FR exclusivity agrees via `"et nuls autres"`; `CC-840-2-REPLACE` FR omission of `"instead"` creates no substantive divergence.)

## Disagreements with prior runs

Prior run (`verifications/cc-summary-appeal-law-fees/fees-check-final.md`, OpenAI Codex GPT-6 same-family second reading) was read only after finalizing this run's verdicts:

- **`CC-840-1`, `CC-840-2-EXCLUDE`, `CC-840-2-REPLACE` (`defLinks`):** Our run marks `defLinks` as **`missing`** because `CC-2-JUSTICE` is already encoded in `results/cc-jury-prior-convictions-jurisdiction-rules.json` on `main`. The prior run passed all three records and described `s. 2` `"justice"` as an unencoded definition noted in the source note.

## Not checked (5-item menu status)

- `French version`: **CHECKED** directly against `src-data/laws-lois-xml/fra/lois/C-46.xml` (`lims:pit-date="2026-07-18"`) for all 10 rules.
- `case law`: **NOT CHECKED**
- `guidance divergence`: **NOT CHECKED**
- `provisions outside the closure`: **NOT CHECKED** (Part XXVII schedule item-level tariff, provincial OICs, ss. 673–689, ss. 812/822/829/834 substantive rules, Interpretation Act s. 35(1))
- `versions after the pinned date`: **NOT CHECKED**

## Bottom line

**Findings reported (no clean pass).** Mechanical checks (Layers 0–2) and Lean kernel verification are clean, and bilingual reading of ss. 839–840 agrees across all 10 rules (including *R. v. Daoust* exclusivity at s. 840(1)). One systemic definition-link gap (`CC-2-JUSTICE` omitted across all three s. 840 rules despite already existing on `main` in `cc-jury-prior-convictions-jurisdiction`) should be addressed in a separate fix PR (adding `cc-jury-prior-convictions-jurisdiction` to `dependsOn` and linking `CC-2-JUSTICE`). No corporate tax, CBCA, or provincial Securities Act intersections apply to this Criminal Code procedural block.
