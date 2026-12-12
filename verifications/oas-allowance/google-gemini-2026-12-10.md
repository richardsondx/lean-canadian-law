# `oas-allowance`, Google Gemini (Gemini 4 Hydrogen High + Pro Advisor), 2026-12-10

- **Block:** `oas-allowance` (The Allowance — *Old Age Security Act*, O-9, Part III ss. 19–26 + s. 2 / s. 22(1) definitions closure), 127 rules from `results/oas-allowance-rules.json`
- **Statement hash:** `stmt-b3476f9c`
- **Layer:** `second-reading` (independent blind bilingual verification run; filed as `second-reading` because `docs/rules-blocks.json` on `main` records `holder: "jfparent"` and a prior `second-reading` entry with no drafter model family. Per `docs/judge-prompt.md`, if `oas-allowance` was not drafted by Google Gemini, this run qualifies as `cross-family-judge` and can be relabelled.)
- **Model family and version:** Google Gemini (`Gemini 4 Hydrogen (High)` runner across four blind parallel sittings A–D, with `Pro` advisor escalation on 9 cross-sitting statutory, bilingual, formula, and rule-kind questions)
- **Same family as the drafter?** Unknown from `docs/rules-blocks.json` on `main` (the drafter's model family is not recorded in the block's registry entry).
- **Date:** 2026-12-10
- **Source version:** *Old Age Security Act* (O-9), Justice Canada XML snapshot in `src-data/laws-lois-xml` (`eng/acts/O-9.xml`, `fra/lois/O-9.xml`), `lims:pit-date` 2025-10-01, `lims:lastAmendedDate` 2025-10-01, `lims:current-date` 2025-10-14, English and French.
- **Raw verdicts:** [google-gemini-2026-12-10.json](google-gemini-2026-12-10.json)
- **No rules, generated files, or prior verification records were modified by this run.**

## Scope

127 rules × 8 fields = 1,016 field verdicts (`kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`). Every rule received a full bilingual pass (English and French, *R. v. Daoust*). Every `wrong`, `missing`, and `contestable` verdict carries a verbatim anchor verified mechanically as a whitespace- and punctuation-normalized substring of the rule's own English or French section text in `src-data/laws-lois-xml` (0 anchor failures).

## Mechanical layers

- `python3 tools/check_golden.py --committed-only`: `GOLDEN CHECK PASSED (committed-only): every committed-file golden expectation reproduced (0 fault(s) moved to the table class, listed above)`
- `python3 tools/check_counts.py`: `COUNTS CHECK PASSED: counts.json agrees with every recountable CSV (sections, subdivisions and tombstones exist only in counts.json and are unchecked here)`
- `lake env lean CaLaw/Rules/OasAllowance.lean`: exits clean
- `lake env lean CaLaw/Rules/OasAllowanceProperties.lean`: exits clean
- `lake env lean tests/boundary/BoundaryOasAllowance.lean`: exits clean (112 boundary theorems over 28 formula rules)
- `grep -rnE '\bsorry\b|\bnative_decide\b' CaLaw/ Rules/`: clean (0 occurrences)
- `python3 tools/accounting.py --rules results/oas-allowance-rules.json --xml src-data/laws-lois-xml/eng/acts/O-9.xml`: 96 unaccounted items (no `accounting-vars-oas-allowance.json` file exists in `tools/`, so `accounting.py` ran without `--vars`). Adjudicated all 96 items: confirmed D1 missing `defLinks` on `OAS-19-4.3B`, `OAS-21-5.3B`, `OAS-21.1-2B`, and `OAS-24-1B`; remaining flags are tool false positives (compound-term substrings, sibling-branch shared provision text, ordinary-sense `"subject to a sentence of imprisonment"`, and self-referential deemings).
- `python3 tools/comparators.py --rules results/oas-allowance-rules.json --xml-en src-data/laws-lois-xml/eng/acts/O-9.xml --xml-fr src-data/laws-lois-xml/fra/lois/O-9.xml`: `comparator accounting: 28 formula rules, 10 unaccounted items` (exits 1). Adjudicated all 10 items as false positives: 6 on `OAS-2-INC-B1` (shared s. 2 `"income"` text `$500`/`$3,500` caps from para. `(a)(i)` kept in prose, plus spelled-out French words `"zéro"` / `"cinq mille dollars"`), and 4 on `OAS-22-3-b` / `OAS-22-4-b` (EN/FR `"greater of zero and..."` / `"le plus élevé de zéro et..."` binary maximum phrasing on literal `0`).

## Findings

- **Rules right on every field:** **98 of 127** (77.2%)
- **Field verdicts across 1,016 fields:** **978 `ok`, 3 `wrong`, 19 `missing`, 16 `contestable`** (38 non-`ok` verdicts across 29 rules; 22 `wrong`/`missing` defects = 2.17%; 16 `contestable` = 1.57%)

| Field | `ok` | `wrong` | `missing` | `contestable` |
| --- | ---: | ---: | ---: | ---: |
| `kind` | 124 | 3 | 0 | 0 |
| `actor` | 127 | 0 | 0 | 0 |
| `statement` | 117 | 0 | 0 | 10 |
| `conditions` | 121 | 0 | 6 | 0 |
| `amounts` | 127 | 0 | 0 | 0 |
| `formula` | 121 | 0 | 0 | 6 |
| `overrides` | 123 | 0 | 4 | 0 |
| `defLinks` | 118 | 0 | 9 | 0 |

### `wrong` Findings (3 fields)

- **`OAS-20B` (`20`) — `kind` (`wrong`):** Encoded as `permission`, but resuming a suspended allowance is a ministerial administrative `power` (symmetric with suspension in `OAS-20A`) strictly conditioned on prior compliance under the narrower French text (*"il ne peut alors reprendre qu’après observation, par le prestataire, de ces dispositions"*).
- **`OAS-22-4.4` (`22(4.4)`) — `kind` (`wrong`):** Encoded as `definition`, but the provision computes no amount (`formula: null`) and instead gates when `22(4.2)` applies (suspending indexation during a CPI decline and resuming only when a higher index is reached); should be `applicationGate` (Error Pattern 13). Anchor: *"no adjustment of the supplement equivalent for the survivor is to be made under that subsection in respect of any subsequent payment quarter until"*.
- **`OAS-22.1-6` (`22.1(6)`) — `kind` (`wrong`):** Encoded as `definition`, but computes no amount (`formula: null`) and instead gates when `22.1(4)` applies; should be `applicationGate` (Error Pattern 13). Anchor: *"no adjustment to the amount determined for A shall be made under subsection (4) in respect of any subsequent payment quarter until"*.

### `missing` Findings (19 fields: 6 `conditions`, 4 `overrides`, 9 `defLinks`)

- **`OAS-19-1` (`19(1)`) — `defLinks` (`missing`):** Omits `OAS-19-1.1` (`"former common-law partners"`) and `OAS-19-1.2` (`"separated from the pensioner"`), both encoded definition/deeming rules governing `19(1)` (Error Pattern 17).
- **`OAS-19-4.3B` (`19(4.3)`) — `conditions` (`missing`), `defLinks` (`missing`):** Omits the `"in such a case"` chapeau precondition (waiver under `19(4.1)`) and drops `OAS-2-ALLOW` from `defLinks` (confirmed by Layer 1 D1).
- **`OAS-21-5.3B` (`21(5.3)`) — `conditions` (`missing`), `defLinks` (`missing`):** Omits the `"in such a case"` chapeau precondition (waiver under `21(5.1)`) and drops `OAS-2-ALLOW` from `defLinks` (confirmed by Layer 1 D1).
- **`OAS-21.1-2B` (`21.1(2)`) — `conditions` (`missing`), `defLinks` (`missing`):** Records only the circular placeholder `"The conditions of subsection 21.1(2) are met"` instead of the chapeau preconditions and prior recovery, and carries `defLinks: []`, omitting `OAS-2-ALLOW`, `OAS-2-CLP`, `OAS-21.1-6`, and `OAS-21.1-7` (confirmed by Layer 1 D1).
- **`OAS-22-4.3` (`22(4.3)`) — `defLinks` (`missing`):** Cites `"Despite subsection (4.2)"` and embeds `sesPrevQ * cpiRatio`, omitting `OAS-22-4.2` (Error Pattern 17).
- **`OAS-22-4.4` (`22(4.4)`) — `conditions` (`missing`), `overrides` (`missing`):** Lists only the initial CPI decline (`CPI_FAQ < CPI_SAQ`), omitting paragraph `(b)`'s resumption/deeming precondition; the `exception` edge to `22(4.2)` quotes only paragraph `(a)` and omits paragraph `(b)`'s continuing displacement across subsequent quarters.
- **`OAS-22.1-3.1` (`22.1(3.1)`) — `overrides` (`missing`):** Replaces/augments `A` in `22.1(3)` for July–September 2016 (*"is the amount that would otherwise have been determined for A in that subsection ... plus $78.92"*), yet carries `overrides: []` (Error Pattern 18).
- **`OAS-22.1-4` (`22.1(4)`) — `overrides` (`missing`), `defLinks` (`missing`):** Replaces the printed `$35`/`$50` `A` amounts of `22.1(1)–(3)` for quarters after September 30, 2011 without replacement (`exception`) override edges targeting `22.1(1)`, `22.1(2)`, and `22.1(3)` (Error Pattern 18), and omits `OAS-22.1-6` whose paragraph `(b)` deems the `second adjustment quarter` consumed by `cpiRatio` after a CPI decline (Error Pattern 17).
- **`OAS-22.1-5` (`22.1(5)`) — `defLinks` (`missing`):** Cites `"Despite subsection (4)"` and embeds `aPrevQ * cpiRatio`, omitting `OAS-22.1-4` (Error Pattern 17).
- **`OAS-22.1-6` (`22.1(6)`) — `conditions` (`missing`), `overrides` (`missing`):** Lists only the initial CPI decline, omitting paragraph `(b)`'s resumption/deeming precondition; the `exception` edge to `22.1(4)` quotes only paragraph `(a)` and omits paragraph `(b)`'s continuing displacement across subsequent quarters.
- **`OAS-24-1B` (`24(1)`) — `conditions` (`missing`), `defLinks` (`missing`):** Carries `conditions: []` omitting the `24(1)` chapeau application/waiver preconditions and entitlement consideration, and omits `OAS-2-APPL` (`"the applicant"`) from `defLinks` (confirmed by Layer 1 D1).
- **`OAS-26-2` (`26(2)`) — `defLinks` (`missing`):** References *"the supplement payable to the pensioner pursuant to subsection 22(2)"*, linking `OAS-2-SUPP` while omitting encoded definition `OAS-22-2` (Error Pattern 17).

### `contestable` Findings and Escalations (16 fields across 16 rules)

1. **Chapeau EN/FR scope conflict (`OAS-19-6-a..f` and `OAS-21-9-a..d`, `statement`: `contestable` × 10, `bilingual`: `diverge-escalate` × 10):**
   - English `19(6)` restricts the bars *"to the spouse or common-law partner of a pensioner pursuant to an application therefor"*, and English `21(9)` restricts *"to a survivor pursuant to an application therefor"*. French omits both qualifiers (*"L’allocation prévue au présent article n’est pas versée pour :"*). The literal English chapeau conflicts with waived applications expressly covered inside `19(6)(a)`, `21(9)(a)`, `21(5)`, and `23(1.1)`, and in `19(6)` omits former common-law partners covered by `19(1)`/`(1.1)` (especially for `19(6)(a)`–`(b)` where French carries no recipient noun). All 10 statements silently adopt the English chapeau wording and are escalated for Layer 6 adjudication.
2. **Printed bare subtraction vs. implicit benefit floor (`OAS-22-2`, `OAS-22-3-c`, `OAS-22-4-c`, `OAS-22.1-1`, `OAS-22.1-2`, `OAS-22.1-3`, `formula`: `contestable` × 6):**
   - Both English and French print bare subtractions (`[(A - B) × C] - D/4`, `(A × B) - C/4`, `(A × B) - C/2`, `A × B – C/4`) with no `"if any"` or `"l’excédent"` floor words (contrasting with `"the greater of zero and..."` in `22(3)(b)`/`(4)(b)`). While the encoded `sub` formulas match the printed text (and the statements document the omission), bare `sub` yields negative numbers for amounts *"that may be paid"* / *"that may be added"* when phase-out deductions exceed the base (`combo_22_1_3_negative_as_printed`) and causes Layer 2 floor properties to fail. Escalated as a genuine text-versus-purpose conflict rather than silently changing `sub` to `excess`.

## Bilingual pass (*R. v. Daoust*)

Checked all 127 rules in English and French: **86 `agree`**, **31 `diverge-shared-meaning`**, **10 `diverge-escalate`** (the 10 `19(6)` and `21(9)` chapeau escalations above). Key `diverge-shared-meaning` reconciliations:
- **`OAS-20B` (`20`):** EN `"may be resumed when..."` vs FR `"il ne peut alors reprendre qu’après observation..."` (narrower FR rule governs: ministerial power exercisable *only after* compliance).
- **`OAS-19-4.2`, `OAS-19-4.3B`, `OAS-21-5.2`, `OAS-21-5.3B`, `OAS-24-2`:** EN specifies `"in writing"` (and `"forthwith in writing"` in `24(2)`), whereas FR (`"en notifier"` / `"notifie, motifs à l’appui"` / `"fait état des facteurs"`) is silent on medium/promptness; EN supplies the specific shared meaning.
- **`OAS-21-6` (`21(6)`):** EN `"the applicant becomes a survivor"` vs FR `"la demanderesse devient survivant"` (pre-2000 gendered vestige reconciled to gender-neutral `"the applicant"` via s. 2, `21(1)`, and `21(7.1)`).
- **`OAS-22-4.3` & `OAS-22.1-5`:** EN `"may/shall not be less than"` floor vs FR non-application of `(4.2)`/`(4)` on downward adjustment.

## Gap calls

100 gap calls recorded across the 127 rules in the companion JSON, covering: unencoded OAS s. 2 terms (`benefit`, `application`, `Minister`, `prescribed`, repealed `spouse`/`widow`, absent `former common-law partner`), Part I (`ss. 3–9`, e.g., `5(3)`), Part II (`ss. 10–18`, `oas-gis`), Part IV (`ss. 30, 37`), not-in-force `ss. 26.01, 26.02` and second `s. 24`, *Old Age Security Regulations*, external federal/provincial statutes (*Income Tax Act*, *CPP*, *Employment Insurance Act*, *IRPA*, *Prisons and Reformatories Act* s. 2(1), *DESDA* s. 41, *Corrections and Conditional Release Act*, *Statistics Act*, *Citizenship Act*, *S.C. 2000, c. 12* commencement), and `Expr` limits (rounding to `$4`/`$2`, quarterly `A` indexation after Sept 2011, multi-quarter CPI suspension state, `s. 22(1)` `"base calendar year"` scope gap for `s. 22.1`).

## Against prior runs

- **Disagreements with prior `second-reading` (`2026-12-09`, `docs/rules-blocks.json`):**
  1. **`OAS-22.1-3.1.overrides` and `OAS-22.1-4.overrides`:** The prior run rejected proposed replacement edges from `22.1(3.1)` and `22.1(4)` to `22.1(1)–(3)` on the ground that `"the text has no override words for them"`. This run finds **`overrides: missing`** on both rules under Error Pattern 18 (*"Missing override edges"*): `22.1(3.1)` (`"the amount that would otherwise have been determined for A in that subsection ... plus $78.92"`) and `22.1(4)` (`"for the purpose of calculating the amount payable under any of subsections (1) to (3) ... the amount to be determined for A in that subsection is"`) directly replace the printed `$35`/`$50` `A` amounts of `22.1(1)–(3)` and require `exception` (replacement) override edges.
  2. **Additional defects & escalations surfaced:** Beyond the prior second-reading fix cycle (which left the committed rules judged clean), this run surfaces **22 `wrong`/`missing` defects** (3 `wrong` kinds, 6 `missing` conditions, 4 `missing` overrides, 9 `missing` defLinks) and **16 `contestable` calls** (10 bilingual chapeau escalations, 6 bare-`sub` formula escalations).
- **Earlier runs' `notChecked` items covered:** This run covers the `not-checked` scope of the prior `boundary` run (`22.1` post-September 2011 indexation in prose/edges, noted as a gap for `Expr`) and independently re-runs full EN+FR verification across all 127 rules (`French version` checked; prior raw verdict files were not committed in the repo).

## Not checked

- Case law
- Guidance divergence
- Provisions outside the closure
- Versions after the pinned date

## Bottom line

98 of 127 rules (978 of 1,016 fields, 96.3%) pass all 8 fields cleanly, with 127/127 `actor` and `amounts` fields faithful and all Lean kernel/boundary/golden checks passing. A follow-up fix PR should: (1) reclassify `OAS-20B` to `power` and `OAS-22-4.4` / `OAS-22.1-6` to `applicationGate`; (2) restore the 6 missing `conditions` on split B-rules (`OAS-19-4.3B`, `OAS-21-5.3B`, `OAS-21.1-2B`, `OAS-24-1B`) and CPI-decline paragraph `(b)` resumption rules (`OAS-22-4.4`, `OAS-22.1-6`); (3) add the 4 missing `overrides` (`OAS-22-4.4` and `OAS-22.1-6` para. `(b)`, plus `OAS-22.1-3.1` and `OAS-22.1-4` replacement edges) and 9 missing `defLinks` (`OAS-19-1`, `OAS-19-4.3B`, `OAS-21-5.3B`, `OAS-21.1-2B`, `OAS-22-4.3`, `OAS-22.1-4`, `OAS-22.1-5`, `OAS-24-1B`, `OAS-26-2`); and (4) adjudicate the 10 `19(6)`/`21(9)` EN/FR chapeau escalations and 6 bare-`sub` benefit floor escalations. No rules were modified by this run.
