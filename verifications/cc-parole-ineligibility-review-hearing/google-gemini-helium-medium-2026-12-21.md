# Cross-family verification: cc-parole-ineligibility-review-hearing

- **Block:** `cc-parole-ineligibility-review-hearing` (`Parole ineligibility review hearings`)
- **Act:** Criminal Code (C-46), Part XXIII, ss. 745.62–745.64
- **Layer:** `cross-family-judge`
- **Reviewer of record:** independent cross-family lawyer agent; Google Gemini (Gemini Helium (Medium))
- **Same family as drafter?** No — `docs/rules-blocks.json` on `main` records the drafter and prior readers as `OpenAI Codex (gpt-6-luna)` / `OpenAI Codex GPT-6`
- **Date:** 2026-12-21
- **Source version:** Justice Canada Criminal Code XML commit `855cdfc65207a6906c414e09a77d7f93267c5356`, point-in-time `2026-07-18`, current-date `2026-07-21`, bilingual EN/FR (EN SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`; FR SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`)
- **Statement hash:** `stmt-eaea42af` (in `docs/rules-blocks.json`; block brief URL reports `stmt-1236c695`)
- **Raw verdict JSON:** `verifications/cc-parole-ineligibility-review-hearing/google-gemini-helium-medium-2026-12-21.json`

## Scope

- **Rules judged:** 18 of 18 (`CC-745-62-1` through `CC-745-64-2`)
- **Fields judged:** 144 (18 rules × 8 fields: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`)
- **Bilingual pass:** Completed for all 18 rules against both official EN and FR XML.
- **No CBCA or provincial Securities Act intersection identified.**

## Mechanical checks run

- `python3 tools/rules_cc-parole-ineligibility-review-hearing.py`: `C-46 cc-parole-ineligibility-review-hearing: 18 rules; 22 prose conditions; 10 golden theorems` / `all bilingual section, quote and scope checks pass`
- `python3 tools/check_golden.py --committed-only`: `GOLDEN CHECK PASSED (committed-only)`
- `python3 tools/check_counts.py`: `COUNTS CHECK PASSED`
- `lake env lean CaLaw/Rules/ParoleIneligibilityReviewHearing.lean`: exit 0, clean
- `grep -rnE '\b(sorry|native_decide)\b' CaLaw/ Rules/`: clean (no matches)
- `accounting.py`: not applicable (no `accounting-vars` file for this block)
- `comparators.py` / `boundary.py`: not applicable (prose rules only; no typed formulas)

## Findings

- **Counts:** 140 `ok`, 4 `contestable`, 0 `wrong`, 0 `missing` (144 total)
- **Defects by field and class:**
  - `statement` (`contestable` × 1):
    - `CC-745-63-1`: Minor paraphrase compression — EN `"the nature of the offence for which the applicant was convicted"` / FR `"la nature de l’infraction pour laquelle il a été condamné"` is shortened to `"the offence"`, and `"in the circumstances"` / `"dans les circonstances"` is omitted from criterion `(e)`. The EN/FR divergences in `(d)` and `(e)` are accurately preserved.
  - `actor` (`contestable` × 3):
    - `CC-745-63-4-a`, `CC-745-63-4-b`, `CC-745-63-4-c`: Subsection 745.63(4) states a passive legal outcome (`"The applicant’s number of years of imprisonment without eligibility for parole is not reduced if"` / `"Le délai préalable à la libération conditionnelle du requérant n’est pas réduit si, selon le cas :"`), rather than a personal prohibition binding `"the jury and the applicant"` (`(4)(a)`, `(4)(b)`) or `"the presiding judge and the applicant"` (`(4)(c)`).
- **Escalations:** none
- **Gap calls (6):**
  - `CC-745-62-3`: Incorporated appeal procedure in Part XXI (ss. 673–696) is outside this block's scope.
  - `CC-745-63-6-a`, `CC-745-63-8`: Historical transitional savings under S.C. 2011, c. 2, s. 7 (two-year / 180-day branches) lie outside the printed five-year text.
  - `CC-745-64-1`, `CC-745-64-2`: `"appropriate Chief Justice"` (s. 745.6(3)) is now encoded in sibling block `cc-parole-ineligibility-review-application` (listed in `dependsOn`) and is not linked from this slice.
  - `CC-745-64-1-1`: Scope of the `Statutory Instruments Act` (ss. 2–3) is external.
  - `CC-745-64-2`: Criminal Code s. 2 defined term `"superior court of criminal jurisdiction"` (paras. (e)–(f)) is not encoded in the referenced provider slices.

## Disagreements with prior runs

Prior runs (`blind-second-reading` and `steward-corrective-reread`, both same-family `OpenAI Codex`) passed all fields on the final artifact. This independent cross-family run was written blind before reading either prior run's raw verdicts, and disagrees on 4 minor `contestable` points listed above:

| Rule | Field | This run (`Google Gemini`) | Prior runs (`OpenAI Codex`) |
| --- | --- | --- | --- |
| `CC-745-63-1` | `statement` | `contestable` | `ok` / pass |
| `CC-745-63-4-a` | `actor` | `contestable` | `ok` / pass |
| `CC-745-63-4-b` | `actor` | `contestable` | `ok` / pass |
| `CC-745-63-4-c` | `actor` | `contestable` | `ok` / pass |

## Not checked

- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`

(`French version` was checked for all 18 rules and is therefore not on the not-checked list.)

## Bottom line

Substantively accurate encoding of Criminal Code ss. 745.62–745.64 with **0 `wrong`**, **0 `missing`**, and **4 minor `contestable`** observations (paraphrase compression in `CC-745-63-1` and actor phrasing on passive non-reduction rules `CC-745-63-4-a/b/c`). All mechanical layers and bilingual quote/section checks pass cleanly.
