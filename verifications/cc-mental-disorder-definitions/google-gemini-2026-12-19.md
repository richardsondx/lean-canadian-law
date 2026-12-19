# Cross-family judging run · `cc-mental-disorder-definitions`

- **Block:** `cc-mental-disorder-definitions` (*Part XX.1: definitions and interpretation*, Criminal Code Part XX.1, `s. 672.1(1)–(2)`)
- **Layer:** `cross-family-judge` (Layer 4; drafter's family recorded on `main` in `docs/rules-blocks.json` at `verifications[0].who` as `OpenAI Codex GPT-6 family`, which differs from `Google Gemini`)
- **Model family and version:** `Google Gemini` (Gemini Hydrogen High runner + isolated Gemini Pro Orchestrator Neon statutory advisor subagent)
- **Date:** `2026-12-19`
- **Source version:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`, `C-46.xml` EN SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518` / FR SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`, EN/FR `lims:pit-date` `2026-07-18`, `lims:current-date` `2026-07-21`, consolidation date `2026-07-22`; Body `s. 672.1` `lims:inforce-start-date` `2014-07-11` (`1991, c. 43, s. 4; 2005, c. 22, s. 1; 2014, c. 6, s. 2`), applicable interval `[2014-07-11, open)` at the pinned consolidation (no `RelatedProvisions`, `AmendmentsNotInForce`, or `RecentAmendments` entries alter `s. 672.1`; pre-`2014-07-11` matters remain governed by prior versions under *Interpretation Act* s. 43).
- **Statement hash:** `stmt-1ef89170` (claim `#1404` as recorded in `docs/rules-blocks.json`; block brief hash `stmt-274539da`)
- **Raw verdicts artifact:** [google-gemini-2026-12-19.json](google-gemini-2026-12-19.json) (SHA-256 `f5b23b6213a923c49ac1ba69ca5126f87f53ae996dfb82ba31ba3e57f7e62c80`)

## Scope

- **Rules judged:** `15` of `15` rules in `results/cc-mental-disorder-definitions-rules.json` (`14` lexical definitions in `s. 672.1(1)` — `13` bilingual paired plus English-only `prescribed` — and `1` interpretive read-as rule in `s. 672.1(2)`).
- **Fields judged:** `120` of `120` rule-fields (`15 × 8`: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`), plus verbatim `quote` verification and bilingual EN/FR *R. v. Daoust* comparison across `s. 672.1` and all cross-referenced provisions.
- **Note on priority focus areas:** No corporate tax (`ITA`), excise tax (`ETA`), `CBCA`, provincial Securities Acts, or insolvency (`BIA`) provisions fall inside this Criminal Code Part XX.1 definitions slice (the sole corporate/Crown scope link is `C-46 s. 2` `CC-2-PERSON`, which includes Her Majesty and an organization).

## Mechanical layers (Layers 0–2)

- `python3 tools/check_golden.py --committed-only`: **PASSED** (`GOLDEN CHECK PASSED (committed-only): every committed-file golden expectation reproduced (0 fault(s) moved to the table class, listed above)`).
- `python3 tools/check_counts.py`: **PASSED** (`COUNTS CHECK PASSED: counts.json agrees with every recountable CSV (sections, subdivisions and tombstones exist only in counts.json and are unchecked here)`).
- `python3 tools/rules_cc-mental-disorder-definitions.py`: **PASSED** (`C-46 cc-mental-disorder-definitions: 15 rules; 14 statutory terms; 1 external deeming edge; 29 definition links; 17 prose conditions; 1 combination theorem; 7 Lean golden checks; all quote, override-words and section checks pass`).
- `python3 tools/accounting.py --rules results/cc-mental-disorder-definitions-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml`: **3 flagged items** (documented in `docs/rules-blocks.json`; adjudicated in this run as **2 false positives** — `CC-672.1-DUAL-STATUS [overrides/T1] 'subject to'` and `CC-672.1-PARTY [defLinks/D1] 'assessment'` — and **1 genuine Pattern 17 defect** — `CC-672.1-NCR-VERDICT [defLinks/D1]` missing `CC-672.1-ACCUSED`).
- `python3 tools/comparators.py --rules results/cc-mental-disorder-definitions-rules.json --xml-en src-data/laws-lois-xml/eng/acts/C-46.xml --xml-fr src-data/laws-lois-xml/fra/lois/C-46.xml`: **not-applicable** (`comparator accounting: 0 formula rules, 0 unaccounted items`).
- `boundary.py` / `Properties`: **not-applicable** (prose slice; 0 typed formulas).
- `"$LEANLAWBAR_LAKE_SHIM" env lean CaLaw/Rules/CcMentalDisorderDefinitions.lean`: **PASSED** (exit `0`; `0` `sorry` or `native_decide` in `CaLaw/` or `Rules/`).

## Defect summary

- **Overall:** `9` of `15` rules (`CC-672.1-ACCUSED`, `CC-672.1-CHAIRPERSON`, `CC-672.1-DISPOSITION`, `CC-672.1-HIGH-RISK`, `CC-672.1-MEDICAL-PRACTITIONER`, `CC-672.1-PARTY`, `CC-672.1-PLACEMENT`, `CC-672.1-PRESCRIBED`, `CC-672.1-REVIEW-BOARD`) are `ok` on all `8` fields. Across `120` fields: **`111` `ok`**, **`2` `wrong`**, **`2` `missing`**, **`5` `contestable`** (`9` non-`ok` field verdicts across `6` rules; `0` anchor verification failures).
- **By field and class:**
  - `kind` (`15 ok`), `actor` (`15 ok`), `amounts` (`15 ok`), `formula` (`15 ok`).
  - `statement` (`13 ok`, `1 wrong`, `1 missing`, `0 contestable`):
    - `wrong` ×1 (`CC-672.1-AG-REFERENCE`, Error Patterns 95 & 97): (1) falsely characterizes FR `s. 672.86(1)` as a `"wider French designation"` when EN `672.86(1)(b)` and FR `672.86(1)` express the exact same AG consent clause (FR simply lacks `(a)`/`(b)` paragraph lettering); (2) places `"and expressly includes the lawful deputy"` inside `"For the remaining consent reference"` instead of applying it across all 7 listed subsections; (3) injects `"The Code's section 2 Attorney General definition remains relevant with its own conditions"`, risking importation of `s. 2(b)(ii)`'s `"other than this Act"` limit into `s. 672.1(2)`.
    - `missing` ×1 (`CC-672.1-COURT`): omits marked-gap disclosures (`docs/rule-shape.md`) for unencoded `s. 2` `"justice"` (`"juge de paix"`) and `s. 785` `"summary conviction court"` (inconsistent with `CC-672.1-DUAL-STATUS` marking `s. 2` `"offender"`).
  - `conditions` (`11 ok`, `1 wrong`, `0 missing`, `3 contestable`):
    - `wrong` ×1 (`CC-672.1-HOSPITAL`, Error Patterns 23, 89, 102): `conditions[1]` (`"The accused is subject to an assessment order, a disposition or a placement decision."`) detaches the class-wide Ministerial designation purpose (`"for the custody, treatment or assessment of an accused in respect of whom..."`) and turns it into a case-specific precondition on `"The accused"` (which fails initial assessment orders or custodial dispositions); `conditions[0]` also omits `"a place in a province"` and compresses `"custody, treatment or assessment"` to `"the stated purposes"`.
    - `contestable` ×3: `CC-672.1-ASSESSMENT` (`conditions[0]` truncates the mental-condition qualification standard to `"as qualified"`, Pattern 89, and plain strings leave disjunctive set-union implicit); `CC-672.1-DUAL-STATUS` (`"has a sentence"` softens `"is subject to"` / `"doit purger"`, and `conditions[1]` drops `"The offender is subject to"`); `CC-672.1-NCR-VERDICT` (`conditions[0]`–`[1]` assert the underlying factual/legal propositions directly rather than `"The verdict finds that..."`).
  - `overrides` (`14 ok`, `0 wrong`, `0 missing`, `1 contestable`):
    - `contestable` ×1 (`CC-672.1-AG-REFERENCE`): edge structure (`kind: "deeming"`, `target`, `targetEncoded: false`, verbatim `words`) is valid, but `overrides[0].note` instructs `"Apply the separate context limits of the Code's section 2 Attorney General definition"`, conflicting with `s. 672.1(2)`'s self-contained trigger (no `s. 2(b)(ii)` `"other than this Act"` exclusion).
  - `defLinks` (`13 ok`, `0 wrong`, `1 missing`, `1 contestable`):
    - `missing` ×1 (`CC-672.1-NCR-VERDICT`, Error Pattern 17 / confirmed `accounting.py` D1): omits `CC-672.1-ACCUSED`, which is substantively load-bearing because `CC-672.1-ACCUSED` expands `"accused"` in Part XX.1 to include summary conviction defendants (mutual `defLinks` are valid in `defLinksResolve` and used in `cc-appeals-supreme-court`).
    - `contestable` ×1 (`CC-672.1-COURT`): `CC-673-1-A` is valid via express `s. 673` incorporation, but `s. 2` `"justice"` and `s. 785` `"summary conviction court"` are unlinked (Layer 6 escalation between strict definition closure and the `#1404` split scope).

## Bilingual pass (*R. v. Daoust*)

- **13 provisions agree** (including minor non-substantive syntax/form notes on `ASSESSMENT`, `CHAIRPERSON`, `PARTY`, `PLACEMENT`, `NCR-VERDICT`, plus EN-only `<DefinitionEnOnly>` `PRESCRIBED` mirrored in FR via `"réglementaire"` / `"par règlement"`).
- **1 diverges in citation form only; shared meaning agrees:** `CC-672.1-AG-REFERENCE` (`"paragraph 672.86(1)(b)"` in EN vs `"paragraphe 672.86(1)"` in FR — identical AG consent scope once EN and FR `s. 672.86(1)` are compared).
- **1 diverges; shared meaning contestable (escalated):** `CC-672.1-AG-REFERENCE` (`"the Attorney General of Canada"` in EN vs `"du procureur général du Canada ou de son substitut légitime"` in FR across all 7 listed subsections).

## Gap calls (5)

1. Unencoded `C-46` definitions absent from `dependsOn`: `s. 2` `"justice"` / `"juge de paix"` (`CC-672.1-COURT`), `s. 785` `"summary conviction court"` (`CC-672.1-COURT`), `s. 2` `"offender"` (`CC-672.1-DUAL-STATUS`), plus undefined `"judge"` and Part XXVII proceedings.
2. Unencoded operative Part XX.1 sections cross-referenced by `s. 672.1`: `ss. 672.11`, `672.121`, `672.13`, `672.34`, `672.38(1)`, `672.5(3)–(5)` (including `s. 672.5(3)`'s interaction with `s. 672.1(2)`), `672.54`, `672.58`, `672.64(1)`, `672.68(2)`, `672.86(1)–(2.1)`, `672.88(2)`, `672.89(2)`, and `672.95` (plus `s. 16(1)` in `cc-foundations-general`).
3. *Interpretation Act* (`I-21`) definitions and officer powers: `s. 35(1)` `"province"` (includes territories), `s. 35(1)` `"Governor in Council"`, and `s. 24(2)(c)–(d)` & `(4)` (deputy authority).
4. Provincial executive designations (Health Ministers' hospital designations), provincial medical licensing statutes, and `s. 672.95` regulations.
5. `s. 673` `"court of appeal"` scope tension (`"trial of a person by indictment"` vs Part XX.1 summary conviction matters) and case-law meaning of `"disease of the mind"` (`s. 2`) / federal lawful-deputy standing (`s. 672.1(2)`).

## Escalations (2)

1. **`CC-672.1-AG-REFERENCE` (`s. 672.1(2)`):** Whether under *R. v. Daoust* the substitution encompasses `"the Attorney General of Canada or his or her lawful deputy"` (FR `"ou de son substitut légitime"`, harmonized with `C-46 s. 2` and `I-21 s. 24`) or only `"the Attorney General of Canada"` (EN `s. 672.1(2)`, contrasted with express `"officer authorized"` delegation in `s. 672.86`).
2. **`CC-672.1-COURT` (and `CC-672.1-DUAL-STATUS`):** Whether `docs/rule-shape.md` closure requires encoding `s. 2` `"justice"`, `s. 2` `"offender"`, and `s. 785` `"summary conviction court"` in-slice or whether the Steward `#1404` `"s. 672.1 only"` split permits deferring them as named gaps in `statement` (still requiring a marked-gap fix on `CC-672.1-COURT.statement`).

## Disagreements with prior runs

The sole prior run on `main` (`steward-second-reading-final.md`, OpenAI Codex GPT-6 family, same family as drafter) passed **`105/105` fields (`15/15` rules)** across its 7-column table (`Kind`, `Actor`, `Statement`, `Conditions`, `Overrides`, `Quote`, `Definition links`). This independent cross-family run **agrees** on `9` of `15` rules (`CC-672.1-ACCUSED`, `CC-672.1-CHAIRPERSON`, `CC-672.1-DISPOSITION`, `CC-672.1-HIGH-RISK`, `CC-672.1-MEDICAL-PRACTITIONER`, `CC-672.1-PARTY`, `CC-672.1-PLACEMENT`, `CC-672.1-PRESCRIBED`, `CC-672.1-REVIEW-BOARD`) and on dismissing the `DUAL-STATUS` (`[overrides/T1]`) and `PARTY` (`[defLinks/D1]`) accounting flags, and **disagrees** on all **`9` non-`ok` field verdicts across the other `6` rules**:
- `CC-672.1-HOSPITAL.conditions`: `wrong` vs Pass (class-wide Ministerial designation purpose turned into a case-specific precondition on `"The accused"`).
- `CC-672.1-AG-REFERENCE.statement`: `wrong` vs Pass (false `"wider French designation"` claim for unparagraphed `672.86(1)`, misplaced attachment of `"lawful deputy"`, and misleading `s. 2` `"with its own conditions"` commentary).
- `CC-672.1-COURT.statement`: `missing` vs Pass (omits marked-gap disclosures for `s. 2` `"justice"` and `s. 785` `"summary conviction court"`).
- `CC-672.1-NCR-VERDICT.defLinks`: `missing` vs Pass (Pattern 17: omits load-bearing `CC-672.1-ACCUSED`; Steward dismissed D1 as an unnecessary cycle, overlooking that `CC-672.1-ACCUSED` expands `"accused"` to summary conviction defendants).
- `CC-672.1-ASSESSMENT.conditions`: `contestable` vs Pass (truncates qualification standard to `"as qualified"` and leaves disjunctive set-union implicit).
- `CC-672.1-COURT.defLinks`: `contestable` vs Pass (closure scope escalation for `s. 2` `"justice"` and `s. 785` `"summary conviction court"`).
- `CC-672.1-DUAL-STATUS.conditions`: `contestable` vs Pass (`"has a sentence"` and omitted `"The offender is subject to"` in `conditions[1]`).
- `CC-672.1-NCR-VERDICT.conditions`: `contestable` vs Pass (asserts underlying facts directly rather than `"The verdict finds that..."`).
- `CC-672.1-AG-REFERENCE.overrides`: `contestable` vs Pass (`overrides[0].note` directs applying `s. 2` context limits despite `s. 672.1(2)`'s self-contained trigger).

**Earlier `notChecked` items covered by this run:** Executed the Lean kernel check (`lake env lean` + `lake build CaLaw`) and `check_golden.py` / `check_counts.py` (the prior run did not attest a kernel run), and independently verified EN and FR `s. 672.86(1)` XML to settle the `672.86(1)(b)` vs `672.86(1)` citation question and isolate the `s. 672.1(2)` `"lawful deputy"` escalation.

## Not checked

- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`

## Bottom line

Do **not** treat this block as clean for Layer 4 without remediation: while Lean compilation, `check_golden.py`, `check_counts.py`, and quote/section checks pass, this independent cross-family run finds **`2` `wrong`**, **`2` `missing`**, and **`5` `contestable`** field verdicts across `6` of `15` rules — most materially `CC-672.1-HOSPITAL.conditions` (converting Ministerial designation purpose into an impossible case-specific precondition), `CC-672.1-AG-REFERENCE.statement`/`.overrides` (inaccurate `"wider French designation"` claim and misleading `s. 2` context-limit note), `CC-672.1-NCR-VERDICT.defLinks` (Pattern 17 missing `CC-672.1-ACCUSED`), and `CC-672.1-COURT.statement` (unmarked `s. 2` `"justice"` and `s. 785` gaps). No rules were edited in this verification PR.
