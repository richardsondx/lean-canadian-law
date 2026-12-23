# Cross-family judge run: `cc-mental-disorder-stays`

- **Block:** `cc-mental-disorder-stays` (Stays of proceedings)
- **Act:** Criminal Code (C-46), Part XX.1, ss. 672.851 and 672.852
- **Layer:** `cross-family-judge`
- **Model family and version:** Google Gemini, Gemini Helium (Medium)
- **Same family as drafter?** No (drafter family recorded in `docs/rules-blocks.json` on `main` as OpenAI Codex GPT-6 family)
- **Date:** 2026-12-21
- **Source version:** Justice Canada `laws-lois-xml` `855cdfc65207a6906c414e09a77d7f93267c5356`, C-46 EN/FR, `lims:pit-date` `2026-07-18`, `lims:current-date` `2026-07-21`
  - EN `eng/acts/C-46.xml` SHA-256: `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`
  - FR `fra/lois/C-46.xml` SHA-256: `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`
- **Statement hash:** `stmt-c79d4357` (computed child brief hash at `https://law.nshipyard.com/b/cc-mental-disorder-stays/agent.txt`; parent split claim `#1404` hash recorded on `main` is `stmt-1ef89170`)
- **Raw verdicts:** `verifications/cc-mental-disorder-stays/google-gemini-helium-medium-2026-12-21.json`

## Applicability preflight

- Both EN and FR XML report `lims:inforce-start-date="2005-06-30"` and `lims:lastAmendedDate="2005-06-30"` for `s. 672.851` and `s. 672.852` (HistoricalNote: `2005, c. 22, s. 33` / `2005, ch. 22, art. 33`).
- Neither section is a repeal placeholder; both are operative throughout the pinned consolidation (`pit-date` `2026-07-18`, `current-date` `2026-07-21`).

## Mechanical layers (run before judging)

- `python3 tools/check_golden.py --committed-only`: PASSED
- `python3 tools/check_counts.py`: PASSED
- `python3 tools/rules_cc-mental-disorder-stays.py --check`: `C-46 cc-mental-disorder-stays: 12 rules {'applicationGate': 2, 'duty': 3, 'power': 6, 'saving': 1}; 3 edges with 0 internal; 40 definition links; 18 prose conditions; 4 combination theorems, 12 Lean golden checks` — `all quote, override-words and section checks pass`
- `python3 tools/accounting.py --rules results/cc-mental-disorder-stays-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml`: `accounting: 12 rules, 0 unaccounted items`
- `lake env lean CaLaw/Rules/CcMentalDisorderStays.lean`: exited 0
- `grep -rnE '\b(sorry|native_decide)\b' CaLaw/ Rules/`: 0 matches
- `comparators` / `boundary` / `properties`: `not-applicable` (0 typed formulas across all 12 rules)

## Scope and findings

- **Rules judged:** 12 (all rules in `results/cc-mental-disorder-stays-rules.json`)
- **Fields judged:** 96 (12 rules x 8 fields: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`)
- **Defects by field and class:** None (`0` defects across all 96 fields)
- **Gap calls:** 1 (`CC-672.851-6` `overrides[0]`: operative subsections of `s. 672.51` beyond imported definition `s. 672.51(1)` live outside this block in `cc-mental-disorder-hearing-records`, marked `targetEncoded=false`)
- **Escalations (bilingual divergences already flagged and reserved in rule statements):** 3
  1. `CC-672.851-2` (`s. 672.851(2)`): EN `"substantial interest"` vs FR `"intérêt réel"` for third-party notice eligibility.
  2. `CC-672.851-7` (`s. 672.851(7)(a)`): EN `"clear information"` vs FR `"renseignements concluants"` for continuing/permanent unfitness.
  3. `CC-672.852-2` (`s. 672.852(2)`): EN conjunctive `"and"` vs FR disjunctive `"ou"` between restoring the unfitness finding and the disposition.
- **Minor bilingual nuances noted (no substantive conflict):**
  - `CC-672.851-8` (`s. 672.851(8)`): EN `"the prosecutor, the accused and all other parties"` vs FR `"le poursuivant, l’accusé ou toute autre partie"`; FR `(c)` adds `"toujours"`.
  - `CC-672.851-9-REFUSED` (`s. 672.851(9)`): EN `"disposition hearing"` vs FR `"audience de révision"` for the s. 672.83 hearing; EN `"finding"` vs FR `"verdict"`.

## Comparison with prior run

- Prior run: `verifications/cc-mental-disorder-stays/steward-second-reading-final.md` (OpenAI Codex GPT-6 family, same family as drafter, 2026-12-16, 84/84 fields passed).
- Read only after this run's raw verdicts were written to `google-gemini-helium-medium-2026-12-21.json`.
- **Disagreements:** None. Both runs pass all 12 rules and flag the same three bilingual divergences.

## Not checked

- case law
- guidance divergence
- provisions outside the closure
- versions after the pinned date

*(Note: French version **was** checked directly against `src-data/laws-lois-xml/fra/lois/C-46.xml`.)*

## Bottom line

**PASS (0 defects, 12/12 rules, 96/96 fields).** Three previously surfaced bilingual nuances remain escalated/reserved for Layer 6 adjudication if a case ever turns on the distinction. No intersections with CBCA or provincial Securities Acts occur in these Criminal Code mental-disorder stay provisions.
