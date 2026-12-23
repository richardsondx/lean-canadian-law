# Cross-family verification: `cc-undertakings-continuity`

- **Block:** `cc-undertakings-continuity` (*Undertakings and release continuity*, Criminal Code, Part XXV, ss. 762–769 including s. 767.1, and Part XXV Schedule)
- **Layer:** `cross-family-judge` (Layer 4)
- **Same family as drafter?** No. The block's registry entry on `main` (`docs/rules-blocks.json`, `verifications[0].who`) records the drafter's family as `OpenAI Codex GPT-6 family`.
- **Model family and version:** Google Gemini (Gemini Helium Medium; independent second-reading advisor in an isolated fresh subagent)
- **Date:** 2026-12-21
- **Source version:** `855cdfc65207a6906c414e09a77d7f93267c5356` (`lims:pit-date="2026-07-18"`, `lims:current-date="2026-07-21"`, `lims:lastAmendedDate="2026-07-18"`)
  - EN `src-data/laws-lois-xml/eng/acts/C-46.xml` SHA-256: `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`
  - FR `src-data/laws-lois-xml/fra/lois/C-46.xml` SHA-256: `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`
- **Statement hash:** `stmt-18be3d27` (recorded in `docs/rules-blocks.json` on `main`, from claim issue `#1420`); public `https://law.nshipyard.com/b/cc-undertakings-continuity/agent.txt` lists `stmt-9d86b29c`.
- **Raw verdict file:** `verifications/cc-undertakings-continuity/google-gemini-helium-medium-2026-12-21.json` (SHA-256: `bc824aacf637db378d5602e45059a53635e9a3a26c7945c699581355adfa1821`)

## Scope

- **Rules judged:** 40 (9 operative sections ss. 762–769 including s. 767.1, plus all 15 court-and-clerk pairs in the Part XXV schedule across 13 jurisdictions, including the July 15, 2026 Newfoundland and Labrador row `2026, c. 11, s. 46`).
- **Fields judged:** 320 (40 rules × 8 fields: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`).

## Mechanical layers (run before judging)

- **Golden check:** `python3 tools/check_golden.py --committed-only` — **PASSED** (`0 fault(s) moved to the table class`).
- **Counts check:** `python3 tools/check_counts.py` — **PASSED**.
- **Layer 1 accounting:** `python3 tools/accounting.py --rules results/cc-undertakings-continuity-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml` — `40 rules, 4 unaccounted items` (all 4 are the known T1 false positives from status phrasing `"a person who is subject to a release order or recognizance"` in `CC-766-1-APPLICATION`, `CC-766-1-ORDER`, `CC-767-RENDER`, and `CC-767-COMMIT`).
- **Comparators / boundary / properties:** `not-applicable` (`0` typed formulas, `0` amounts).
- **Substring check:** `missing quotes=0`, `missing override words=0` across all 40 rules.
- **Proof hygiene:** No `sorry` or `native_decide` found in `CaLaw/` or `Rules/`.
- **Lean check:** `lake env lean CaLaw/Rules/UndertakingsContinuity.lean` — exited `0` (via throttled LeanLawBar `lake` shim).

## Findings summary

Totals across 320 fields: **315 `ok`**, **1 `wrong`**, **3 `missing`**, **1 `contestable`**.

| Rule | Field | Verdict | Basis |
|---|---|---|---|
| `CC-762-1` | `kind` | `wrong` | Under `docs/rule-shape.md`, `applicationGate` is for provisions that fix when another rule applies. EN s. 762(1) `"must be made to the courts designated in column II of the schedule"` (FR `"sont adressées aux tribunaux, désignés dans la colonne II de l’annexe"`) imposes a mandatory forum rule (`duty`). |
| `CC-766-2-DELIVERY` | `defLinks` | `missing` | Pattern 18: s. 766(2) EN directly names `"An order issued by a court, provincial court judge or justice under subsection (1)"` (FR `"juge de la cour provinciale"`) and `conditions[0]` repeats it, yet `defLinks` omits `CC-2-PROVINCIAL-COURT-JUDGE` (linked by the 7 other rules naming that actor). |
| `CC-766-2-ARREST` | `defLinks` | `missing` | Pattern 18: `conditions[0]` names `"provincial court judge"` (reflecting s. 766(2) EN/FR), yet `defLinks` omits `CC-2-PROVINCIAL-COURT-JUDGE`. |
| `CC-766-2-KEEPER` | `defLinks` | `missing` | Pattern 18: `conditions[0]` names `"provincial court judge"` (reflecting s. 766(2) EN/FR), yet `defLinks` omits `CC-2-PROVINCIAL-COURT-JUDGE`. |
| `CC-767.1-1` | `statement` | `contestable` | Statement faithfully notes the divergence without silently picking a side, so it is not `wrong`. However, EN requires `"any other suitable person"` while FR says `"permettre qu’une autre caution soit substituée"` (omitting `"suitable"` and using `"permettre"`), and the rule reserves cases turning on the difference; escalated under Step 7 / Layer 6. |

### Gap calls

- `CC-762-1`: definitions of `"undertaking"`, `"release order"`, `"recognizance"`, and `"province"` (Interpretation Act s. 35(1)) lie outside the encoded closure.
- `CC-763-1`: definitions of `"justice"`, `"undertaking"`, `"release order"`, and `"recognizance"` (Criminal Code s. 2) lie outside the encoded closure.
- `CC-766-2-ARREST`: definition of `"peace officer"` (Criminal Code s. 2) lies outside the encoded closure.
- `CC-768`: source and scope of independently existing common-law or statutory surety rights preserved by s. 768.
- `CC-769-INTERIM`: judicial interim release provisions of Parts XVI, XXI, and XXVII applied with modifications.

### Escalations

1. **`CC-767.1-1` bilingual wording asymmetry** (*R. v. Daoust* shared meaning): EN `"substitute any other suitable person for the surety"` vs FR `"permettre qu’une autre caution soit substituée"`.

## Disagreements with prior runs

Prior run (`verifications/cc-undertakings-continuity/second-reading-final.md`, OpenAI GPT-6 Codex, same family as drafter, 2026-12-16) was **not read** until after this run's raw `.json` verdicts were written.

| Rule | Field | Our verdict (Gemini) | Prior verdict (Codex) |
|---|---|---|---|
| `CC-762-1` | `kind` | `wrong` (`duty`, not `applicationGate`) | `Pass` (though prior run's scenario summary calls s. 762(1) `"The venue duty"`) |
| `CC-766-2-DELIVERY` | `defLinks` | `missing` (`CC-2-PROVINCIAL-COURT-JUDGE`) | `Pass` |
| `CC-766-2-ARREST` | `defLinks` | `missing` (`CC-2-PROVINCIAL-COURT-JUDGE`) | `Pass` |
| `CC-766-2-KEEPER` | `defLinks` | `missing` (`CC-2-PROVINCIAL-COURT-JUDGE`) | `Pass` |
| `CC-767.1-1` | `statement` | `contestable` (escalated bilingual wording asymmetry) | `Pass` (noted as reserved in scenario 4) |

## Earlier runs' not-checked items covered

- Explicitly verified bilingual agreement/asymmetry against official FR `src-data/laws-lois-xml/fra/lois/C-46.xml` for all 40 rules (including all 15 Part XXV schedule pairs and the `s. 767.1(1)` suitability wording asymmetry).

## Not checked

- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`

(Note: `French version` was checked across all 40 rules and is therefore not on the not-checked list.)

## Bottom line

This cross-family review confirms all quotes, override edges, conditions, actors, and all 15 bilingual Part XXV schedule pairs match Justice Canada XML `855cdfc65207a6906c414e09a77d7f93267c5356` (`pit-date` `2026-07-18`). It reports **1 `wrong`**, **3 `missing`**, and **1 `contestable`** field (with 1 Layer 6 escalation) for follow-up in a separate fix PR. No rules were edited in this verification PR.
