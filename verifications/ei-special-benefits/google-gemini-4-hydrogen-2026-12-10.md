# Verification Summary: `ei-special-benefits` (filed as `second-reading`)

- **Block:** `ei-special-benefits` (`Special benefits: maternity, parental, sickness and caregiving`)
- **Act:** Employment Insurance Act (`E-5.6`), Part I special benefits (`ss. 12(3)–(4.1), 21–24`) and Part VIII.1 (`s. 153.1`)
- **Statement hash:** `stmt-c065f679`
- **Layer:** `second-reading` (independent blind bilingual verification; filed as `second-reading` because the drafter's model family is not recorded in `ei-special-benefits`'s registry entry on `main`, qualifying as `cross-family-judge` Layer 4 if `ei-special-benefits` was not drafted by Google Gemini)
- **Drafter's model family (on `main`):** Not recorded in `docs/rules-blocks.json` (`ei-special-benefits` records `holder: "djennings016"` and `verifications[0].who` as `"independent blind bilingual (EN/FR) second reader subagent (same model family as drafter)"` without naming a model family).
- **Reviewer of record:** Lawyer agent, `Google Gemini` (Gemini 4 Hydrogen High runner + isolated Gemini Pro statutory advisor for hard/borderline calls)
- **Date:** `2026-12-10`
- **Source version:** Employment Insurance Act (`E-5.6`), Justice Canada XML snapshot `855cdfc` (`2026-11-16`), `lims:pit-date="2026-06-18"`, `lims:lastAmendedDate="2026-06-18"`, `lims:current-date="2026-06-21"`, English and French
- **Raw verdict file:** [`verifications/ei-special-benefits/google-gemini-4-hydrogen-2026-12-10.json`](google-gemini-4-hydrogen-2026-12-10.json)

## Scope & Mechanical Layers

- **Rules judged:** 35 of 35 rules (`280` fields: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`), English and French.
- **Anchor verification:** Every `wrong`, `missing`, and `contestable` verdict is anchored to a verbatim substring of the rule's own official English or French section text (`0` anchor failures).
- **Mechanical pre-pass (Layers 0–2):**
  - `python3 tools/rules_ei-special-benefits.py check()`: `35 rules, 44 override edges (33 encoded, 11 unencoded), 0 definition links`; all quote, override-words, section, defLink, and formula checks pass.
  - `python3 tools/check_golden.py --committed-only`: PASSED.
  - `python3 tools/check_counts.py`: PASSED.
  - `lake env lean CaLaw/Rules/EiSpecialBenefits.lean`: clean exit 0 (`10` golden theorems, `3` worked fact-pattern theorems, `10` combo edge theorems, kernel invariants; zero `sorry`/`native_decide`).
  - `lake env lean CaLaw/Rules/EiSpecialBenefitsProperties.lean`: clean exit 0 (`10` full-range theorems over the 5 typed formulas; zero `sorry`/`native_decide`).
  - `lake env lean tests/boundary/BoundaryEiSpecialBenefits.lean`: clean exit 0 (`34` boundary theorems over 5 formula rules; `tools/boundary.py` discrimination report confirms all comparator flips and threshold shifts are discriminated, `0` inertness notes).
  - `tools/accounting.py` (run without a `--vars` file): `35 rules, 0 unaccounted items`.
  - `tools/comparators.py` (EN+FR): `5 formula rules, 14 unaccounted items` (`C1` flags on week-count duration caps `40, 35, 69, 61, 26, 35, 15` weeks in EN and FR); adjudicated as expected domain-unit mismatch because `comparators.py` matches dollar-amount comparator phrases only.

## Findings Summary

- **Rules clean on all 8 fields:** `8` of `35` (`EIA-21-1`, `EIA-21-2`, `EIA-21-3`, `EIA-22-3`, `EIA-22-5`, `EIA-23-IRREV`, `EIA-23.2-2`, `EIA-23.3-2`)
- **Fields:** `220 ok`, `7 wrong`, `20 missing`, `33 contestable` (`280` total)

| Field | `ok` | `wrong` | `missing` | `contestable` |
| --- | ---: | ---: | ---: | ---: |
| `kind` | 29 | 2 | 0 | 4 |
| `actor` | 31 | 2 | 0 | 2 |
| `statement` | 27 | 2 | 0 | 6 |
| `conditions` | 24 | 0 | 0 | 11 |
| `amounts` | 33 | 0 | 0 | 2 |
| `formula` | 30 | 0 | 0 | 5 |
| `overrides` | 21 | 1 | 10 | 3 |
| `defLinks` | 25 | 0 | 10 | 0 |

### Confirmed Defects (`wrong` & `missing`) and Escalations

1. **`EIA-23.1-5` (`kind` `wrong`, `overrides` `wrong`, `defLinks` `missing` — Escalation #1):**
   - `kind`: Encoded as `applicationGate`, which fixes when another rule applies at all (`docs/rule-shape.md`). Subsection `23.1(5)` instead substitutes a prescribed shorter period for 26 weeks in `s. 23.1(2)(a)` and 52 weeks in `s. 23.1(4)(b)(iii)` (conditional `definition` / certificate `duty`).
   - `overrides`: Both edges carry `kind: "subjectTo"` pointing to `23.1(2)` and `23.1(4)`, inverting the override direction (`23.1(5)` contains no `"subject to"` words and instead replaces/displaces `23.1(2)` and `23.1(4)`'s periods — should be `exception` edges).
   - `defLinks`: Omits `EIA-23.1-4` (`"applies for the purposes of subparagraph (4)(b)(iii)"`).
2. **`EIA-23-FIRST` (`kind` `wrong`, `actor` `wrong`, `conditions` `contestable`, `overrides` `contestable` — Escalation #4):**
   - `kind` & `actor`: Declaring that the first claimant's election `"is binding on both claimants or on the claimant and the individual"` (`"lie les deux prestataires"`) states a binding legal constraint (`definition` with actor `"the Act"`, or `prohibition`), not an affirmative `duty` borne by `"both claimants..."`.
   - `conditions`: Drops `"major attachment"` and conflates the Part VII.1 `"individual"` (`"un particulier"`) into `"Two claimants"`.
   - `overrides`: Carries `overrides: []` while displacing the second claimant's `s. 23(1.1)` (`EIA-23-ELECT`) election.
3. **`EIA-23.1-8` (`statement` `wrong`, `formula` `contestable`, `overrides` `contestable` — Escalation #3):**
   - `statement`: Cites **`s. 23.1(8.1)`** for failure-to-agree prescribed division rules (`"or per prescribed rules if unable to agree, s. 23.1(8.1), named gap"`). Subsection `23.1(8.1)` is the 26-week Part I/VII.1 combined cap; the failure-to-agree rule is **`s. 23.1(9)`**.
4. **`EIA-23.1-2` (`statement` `wrong`, `overrides` `missing`):**
   - `statement`: Claims `"referencing s. 10(4)/(5) in ei-regular-benefits"`, which is false (`results/ei-regular-benefits-rules.json` encodes `ss. 10(1), 10(2), 10(10)` only, not `10(4)` or `10(5)`). Also omits `"other"` from `"one or more other family members"`.
5. **`EIA-23.3-8` (`actor` `wrong`, `defLinks` `missing`):**
   - `actor`: Encoded as `"a claimant"`; `"Benefits under section 23.1 or 152.06 are not payable"` (`"Aucune prestation ... n'est à payer"`) prohibits **`the Commission`** from paying compassionate care benefits in respect of the adult during the `23.3(3)`/`152.062(3)` window, even if claimed by a different claimant.
6. **Typed Formulas (`EIA-23-4-STD`, `EIA-23-4-EXT`, `EIA-23.1-8`, `EIA-23.2-8`, `EIA-23.3-6` — Escalations #2 & #3):**
   - **`EIA-23-4-STD` & `EIA-23-4-EXT` (`amounts` `contestable`, `formula` `contestable`, `kind` `contestable`, `actor` `contestable`, `conditions` `contestable`, `defLinks` `missing`):** Import individual caps `35`/`61` (not present in `s. 23(4)`'s own text; sourced from `ss. 12(3)(b)`, `12(4)(b)`, and unencoded `s. 23(4.11)`), return single-parent caps when `parent2Weeks = 0` despite `s. 23(4)` requiring two claimants, lack non-negativity guards, and omit Sentence 2's mandatory failure-to-agree `duty` (`"are to be divided"` / `"doit être effectué"`) from `quote` and `conditions`.
   - **`EIA-23.1-8`, `EIA-23.2-8`, `EIA-23.3-6` (`formula` `contestable`, plus `kind`/`conditions` `contestable` on `23.2-8` & `23.3-6`):** Formulas `lesser(claimant1Weeks + claimant2Weeks, 26/35/15)` omit `"any remaining weeks"` (`"qu'il reste à verser"`), overstating divisible weeks when one claimant has already been paid weeks before sharing.
7. **Missing `overrides` (`10` rules) for unencoded subsections within `"subject to"` scope:**
   - `EIA-22-1` (omits `22(7)` 52-week extension cap and `22(4)`); `EIA-22-2`, `EIA-23-2`, `EIA-23.1-4` (omit `12(4.2)-(4.3)`, `12(5)-(8)`); `EIA-23-1` (omits `23(3)-(3.5)`, `(4.1)`, `(4.11)`, `(5)-(6)`); `EIA-23.1-2` (omits `23.1(3)`, `(4.1)`, `(6)-(10)`); `EIA-23.2-1` (omits `23.2(5)`, `(9)`, `(10)`, `(10.1)`, `(11)`); `EIA-23.2-3` (omits `12(4.4)` and `12(5)-(6)`); `EIA-23.3-1` (omits `23.3(4)`, `(5)`, `(7)`, `(9)`); `EIA-23.3-3` (omits `12(4.5)` and `12(5)-(6)`).
8. **Missing intra-block `defLinks` (`10` rules):**
   - `EIA-12-4` -> `EIA-12-3`; `EIA-12-4-01` -> `EIA-12-3`, `EIA-12-4`; `EIA-12-4-1` -> `EIA-23.1-4`; `EIA-22-6` -> `EIA-22-2`; `EIA-23-ELECT` -> `EIA-12-3`; `EIA-23-4-STD` & `EIA-23-4-EXT` -> `EIA-12-3`, `EIA-12-4`; `EIA-23.1-5` -> `EIA-23.1-4`; `EIA-23.2-6` -> `EIA-23.2-3`; `EIA-23.3-8` -> `EIA-23.3-3`. (Cross-block links to `ei-regular-benefits` `EIA-6-1-MAJ`, `EIA-6-1-MIN`, `EIA-6-1-QP`, `EIA-11-1` cannot be added under the slice-local `defLinksResolve` check and are recorded as `gapCalls`.)

### Bilingual Pass (*R. v. Daoust*, all 35 rules)

- **32 `agree`**, **3 `diverge-shared-meaning`** (`EIA-12-4`, `EIA-12-4-01`, `EIA-12-4-1`), **0 `diverge-escalate`**:
  - `12(4)`, `12(4.01)`, `12(4.1)` use positive maximum-weeks definitions in EN (`"The maximum number of weeks ... is"`) versus prohibitive caps in FR (`"Les prestations ne peuvent être versées ... pendant plus de"`), sharing the same legal ceiling; `12(4)(b)` FR also specifies `"placement d'un ou de plusieurs enfants en vue de leur adoption"` where EN says `"adopted children"`.
  - Noted throughout: FR uses mandatory `"doivent être payées"` in `22(1)`, `22(2)`, `23(1)`, `23.1(2)`, `23.2(1)`, `23.2(3)`, `23.3(1)`, `23.3(3)` and mandatory `"doit être effectué"` for failure-to-agree division (`23(4)`, `23.2(8)`, `23.3(6)`).

## Disagreements with Prior Runs

Compared against the prior blind bilingual second reading (`verifications/ei-special-benefits/second-reading-2026-12-10.md`, which reported 18 findings all fixed pre-commit and `5/5` typed formulas exact):

1. **`EIA-23.1-5` `kind` & `overrides` (Escalation #1):** Prior run added `subjectTo` edges to `23.1(2)` and `23.1(4)` as fix #2 and accepted `kind: "applicationGate"`. This run finds both `kind` (`applicationGate`) and `overrides` (`subjectTo` inverted direction) **`wrong`**.
2. **`EIA-23-FIRST` `kind`, `actor`, `conditions`, `overrides` (Escalation #4):** Prior run broadened `actor` to `"both claimants..."` as fix #15 while retaining `kind: "duty"`. This run finds `kind` (`duty`) and `actor` (`"both claimants..."`) **`wrong`**, and `conditions`/`overrides` **`contestable`**.
3. **`EIA-23.1-2` `statement`:** Prior run added `"referencing s. 10(4)/(5) in ei-regular-benefits"` as fix #17. This run verifies `ei-regular-benefits-rules.json` does not encode `ss. 10(4)-(5)` and finds `statement` **`wrong`**.
4. **`EIA-23.1-8` `statement`:** Prior run accepted `"s. 23.1(8.1)"` for failure-to-agree rules. This run finds `statement` **`wrong`** (the failure-to-agree provision is `s. 23.1(9)`).
5. **`EIA-23.3-8` `actor`:** Prior run accepted `"a claimant"`. This run finds `actor` **`wrong`** (payment prohibition binds `the Commission`).
6. **All 5 typed formulas (`EIA-23-4-STD`, `EIA-23-4-EXT`, `EIA-23.1-8`, `EIA-23.2-8`, `EIA-23.3-6`, Escalations #2 & #3):** Prior run verified all `5/5` typed formulas exact. This run marks all 5 **`contestable`** (unsourced `35`/`61` and `parent2Weeks = 0` in `23(4)`; dropped `"any remaining weeks"` / `"qu'il reste à verser"` in `23.1(8)`, `23.2(8)`, `23.3(6)`; bundled Sentence 2 `duty` omitted).
7. **`overrides` (`10` `missing`, `3` `contestable`) & `defLinks` (`10` `missing`):** Prior run accepted `overrides` after expanding `"subject to this section"` to encoded siblings only (fixes #7–#8) and accepted `0` `defLinks`. This run flags `10` `missing` `overrides` (silently omitted unencoded subsections within `"subject to"` scope, notably `12(4.4)`, `12(4.5)`, `22(7)`, `23(3.5)`, `23(4.11)`, `23.1(10)`, `23.2(10)`/`(10.1)`/`(11)`, `23.3(9)`) and `10` `missing` intra-block `defLinks`.
8. **`statement` / `conditions` precision (`EIA-12-3`, `EIA-12-4-1`, `EIA-23-1`, `EIA-23.1-4`, `EIA-23.2-1`, `EIA-23.2-3`, `EIA-23.2-6`, `EIA-23.3-1`, `EIA-23.3-3`, `EIA-24-1`, `EIA-153.1-1`):** Marked `contestable` where operative phrases or conditions (`"province in which the claimant resides"`, `"in order to care for or support"`, `"all benefits payable ... are exhausted"`, `s. 153.1(3)` `s. 7.1` exclusion) are compressed or omitted.
9. **Earlier run's not-checked items covered here:** Prior run listed unencoded subsections within `ss. 12, 22–24, 153.1` as not checked; this run audited all unencoded subsections in scope and logged `44` `gapCalls` (including glaring asymmetries such as omitted `12(4.4)`/`(4.5)`, `23(3)`/`(3.5)`/`(4.11)`, `23.1(3)`/`(10)`, `23.2(10)`/`(10.1)`/`(11)`, `23.3(9)`, `24(2)`–`(3)`).
10. **Agreement:** Both runs independently adjudicated the `14` `comparators.py` `C1` flags as non-defect duration-cap domain mismatches.

## Not Checked

- **French version:** Checked across all 35 encoded rules (`32 agree`, `3 diverge-shared-meaning`, `0 diverge-escalate`); French texts of unencoded provisions outside the closure were not checked.
- **Case law:** Outside the packet by design.
- **Guidance divergence:** Not checked (Service Canada / ESDC administrative guidance outside the packet).
- **Provisions outside the closure:** `44` `gapCalls` recorded across rules (including unencoded `ss. 12(4.2)–(8)`, `22(4)/(7)`, `23(3)–(3.5)/(4.1)/(4.11)/(5)–(6)`, `23.1(3)/(4.1)/(6)–(10)`, `23.2(5)/(9)–(11)`, `23.3(4)–(5)/(7)/(9)`, `24(2)–(3)`, `153.1(2)–(3)`, `ss. 2(1), 10(4)–(5), 18, 19(3), 69(1)`, Part VII.1 `ss. 152.05–152.14`, and *Employment Insurance Regulations*, SOR/96-332).
- **Versions after the pinned date:** Not checked (`lims:pit-date 2026-06-18`).

## Bottom Line

Mechanical Layer 0–2 checks pass on the committed slice (apart from the `14` expected week-count `comparators.py` `C1` flags). Blind bilingual field-by-field judging across all 35 rules (`280` fields) finds **`7` `wrong` (`EIA-23.1-5` `kind`/`overrides`, `EIA-23-FIRST` `kind`/`actor`, `EIA-23.1-8` `statement`, `EIA-23.1-2` `statement`, `EIA-23.3-8` `actor`), `20` `missing` (`10` `overrides`, `10` intra-block `defLinks`), and `33` `contestable`**, with **`4` escalations** and **`44` `gapCalls`**. No encoded rule or generated file was modified by this verification run.
