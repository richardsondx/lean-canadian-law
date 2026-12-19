# Cross-Family Verification Summary: `cc-jury-indictment-preferral`

- **Block:** `cc-jury-indictment-preferral` (Jury indictment preferral — Criminal Code, R.S.C. 1985, c. C-46, Part XX ss. 574–580, including ss. 579.001, 579.01, 579.1, and repealed s. 575 marker)
- **Layer:** `cross-family-judge` (Layer 4)
- **Reviewer of record:** Cross-family lawyer agent, **Google Gemini** (`Gemini 4 Hydrogen High` runner with isolated `Gemini Pro Orchestrator Neon` statutory advisor)
- **Drafter's family on `main`:** OpenAI Codex GPT-6 family (`docs/rules-blocks.json` on `main` records `steward-second-reading-final.md` as `"OpenAI Codex GPT-6 family, same family as drafter"`); `sameFamilyAsDrafter = false`
- **Date:** `2026-12-19`
- **Statement hash:** `stmt-fac3c78f` (claim issue #1510; computed child brief hash `stmt-164d3854`)
- **Source version:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`
  - EN `src-data/laws-lois-xml/eng/acts/C-46.xml`: SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`, `lims:pit-date="2026-07-18"`, `lims:current-date="2026-07-21"`, `in-force="yes"`
  - FR `src-data/laws-lois-xml/fra/lois/C-46.xml`: SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`, `lims:pit-date="2026-07-18"`, `lims:current-date="2026-07-21"`, `in-force="yes"`
  - Applicable interval: `[2019-12-18, 2026-07-18]` (after S.C. 2017, c. 27, s. 62 in force `2019-08-15`, and S.C. 2019, c. 25, ss. 263/265 in force `2019-09-19` and s. 264 in force `2019-12-18`). Section 575 is confirmed repealed in both EN and FR (`[Repealed, R.S., 1985, c. 27 (1st Supp.), s. 113]`) with no operative rule encoded.
- **Raw verdicts:** [google-gemini-4-hydrogen-2026-12-19.json](google-gemini-4-hydrogen-2026-12-19.json)

## Scope & Mechanical Layers

- **Scope:** All **36 of 36** encoded rules (**288 of 288** rule-fields across all 8 fields: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`) in `results/cc-jury-indictment-preferral-rules.json`, judged field-by-field against EN and FR XML (`R. v. Daoust` bilingual pass completed on all 36 rules).
- **Golden check (`python3 tools/check_golden.py --committed-only`):** PASSED (`0 fault(s) moved to the table class`).
- **Counts check (`python3 tools/check_counts.py`):** PASSED.
- **Block checker (`python3 tools/rules_cc-jury-indictment-preferral.py`):** PASSED (`36 rules {'applicationGate': 12, 'definition': 1, 'duty': 3, 'permission': 4, 'power': 11, 'prohibition': 5}; 11 edges with 2 internal; 38 definition links; 51 prose conditions; 3 exact literals; 6 combination and 10 Lean golden checks; all bilingual designation, commencement, repeal, quote, override-words and section checks pass`).
- **Lean kernel & hygiene:** `lake env lean CaLaw/Rules/CcJuryIndictmentPreferral.lean` exited clean; `lake build CaLaw` passed; `rg -n "sorry|native_decide" CaLaw/ Rules/` returned zero matches.
- **Comparators (`tools/comparators.py`):** `0 formula rules, 0 unaccounted items` (`not-applicable`).
- **Accounting (`python3 tools/accounting.py --rules results/cc-jury-indictment-preferral-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml`):** 2 unaccounted items — `CC-579-2 [overrides/T1]` (`'deemed'`) and `CC-579.001-3 [defLinks/D1]` (`'agreement'`) — both confirmed as the split-record false positives explicitly documented in `docs/rules-blocks.json` (`CC-579-2-LATE-NOTICE` carries the `deeming` edge on `579(2)` and `CC-579.001-3-a` links `CC-579.001-5` on `579.001(3)(a)`).

## Findings Summary (288 fields across 36 rules)

- **Totals:** **238 `ok`**, **19 `wrong`**, **14 `missing`**, **17 `contestable`** (**50 non-ok** fields across **17 rules**; **19 rules `ok` on all 8 fields**).

| Field | `ok` | `wrong` | `missing` | `contestable` |
| --- | ---: | ---: | ---: | ---: |
| `kind` | 27 | 5 | 0 | 4 |
| `actor` | 28 | 6 | 0 | 2 |
| `statement` | 29 | 3 | 0 | 4 |
| `conditions` | 28 | 1 | 6 | 1 |
| `amounts` | 36 | 0 | 0 | 0 |
| `formula` | 36 | 0 | 0 | 0 |
| `overrides` | 24 | 4 | 5 | 3 |
| `defLinks` | 30 | 0 | 3 | 3 |
| **Total** | **238** | **19** | **14** | **17** |

### Key Defects (`wrong` and `missing`)

1. **Misclassified `applicationGate` rules (`kind` wrong x5, `actor` wrong x5):**
   - `CC-579-2-LATE-NOTICE` (`579(2)`) and `CC-579.001-4` (`579.001(4)`) are statutory deeming rules (`"the proceedings shall be deemed never to have been commenced"` / `"the proceedings are deemed never to have been commenced"`), which `docs/rule-shape.md` requires to carry `kind = definition` and `actor = "the Act"`, not `applicationGate` / `"the authority applying the provision"`.
   - `CC-579-1-EFFECT` (`579(1)`) and `CC-579.001-2-EFFECT` (`579.001(2)`) state automatic legal consequences occurring upon stay entry (`"at which time the proceedings shall be stayed accordingly and any undertaking or release order relating to the proceedings is vacated"` / `"on the entry being made the proceedings are stayed and any recognizance relating to the proceedings is vacated"`), not when another rule applies; under `docs/rule-shape.md` Marked Gaps #3 they belong under `definition` (with convention-strain note) and `actor = "the Act"`.
   - `CC-580` (`580`) states a formal sufficiency standard (`"An indictment is sufficient if it is on paper and is in Form 4"`), not an application gate, and names no actor (`actor = "the Act"`).
2. **Deontic inversion & omitted prerequisites/edges on `577(a)` and `577(b)` (`statement` wrong x2, `conditions` missing x2, `overrides` missing x2):**
   - `CC-577-a` and `CC-577-b` turn permissive `"if"` preconditions (`"an indictment may be preferred ... if (a) ... consent ... is filed in court; or (b) ... a judge of the court so orders"`) into mandatory duties (`"must be filed in court"`, `"must order the direct preferral"`), omit the consent-filing and judicial-order prerequisites from `conditions` (Patterns 31, 32), and have `overrides: []` with no `subjectTo` edge to encoded `"577"` (Patterns 36, 101).
3. **Override graph & direction defects (`overrides` wrong x4, `overrides` missing x3):**
   - `CC-577` (`577`, `overrides` wrong, Pattern 52): `"Despite section 574"` targets unencoded `"574"` (`targetEncoded=false`) even though all subsections of s. 574 (`574(1)`–`574(3)`) are encoded in this slice.
   - `CC-574-3` (`574(3)`, `overrides` wrong, `conditions` missing, Patterns 30, 32, 52, 75): carries a self-referential `exception` targeting `"private non-intervened indictment preferral bar"` instead of targeting encoded `"574(1)"`, `"574(1.1)"`, and `"574(1.2)"` (`574(1.2)` has no override edge of its own and is left disconnected), and omits the `"without the written order..."` carve-out from `conditions`.
   - `CC-576-1` (`576(1)`, `overrides` wrong, `conditions` missing, Patterns 30, 32, 75): carries `conditions: []` and an inverted self-referential `exception` targeting `"prohibition on preferring an indictment"` instead of `subjectTo -> "this Act"` and recording the internal `"Except as provided in this Act"` carve-out in `conditions`.
   - `CC-574-2-OTHER-PROVINCE` (`574(2)`, `overrides` wrong, Patterns 36, 54, 101): targets unencoded prose `"ordinary treatment of the added offence under subsection 574(2)"` instead of encoded `"574(2)"` (`targetEncoded=true`) and omits a `subjectTo` edge to external `"478(3)"` (`targetEncoded=false`); its `quote` also truncates before `", subsection 478(3) applies"`.
   - `CC-579.1-2` (`579.1(2)`, `overrides` missing, Patterns 36, 52, 101): `applicationGate` for `"Sections 579 and 579.01 apply, with any modifications that the circumstances require"` carries `overrides: []`, omitting `subjectTo` edges to encoded `"579(1)"`, `"579(2)"`, and `"579.01"`.
   - `CC-579.001-3-a` and `CC-579.001-3-b` (`overrides` missing x2, `conditions` missing x2, `defLinks` missing x2): encoded as `applicationGate` for `579.001(3)` with `overrides: []` (omitting `subjectTo -> "579.001(3)"`), omitting the chapeau notice-to-clerk prerequisite from `conditions`, and omitting `CC-2-AG` from `defLinks`.
4. **Norm bundling, provenance commentary, neighbouring deadline import, and missing `CC-2-AG` (`actor` wrong x1, `statement` wrong x1, `conditions` wrong x1, `defLinks` missing x1):**
   - `CC-574-2` (`actor` wrong, Pattern 39): bundles the prosecutor's consent-based charge inclusion with the court's power/deeming to deal with, try, determine, and punish (`"par le tribunal"`) under `actor = "the prosecutor"`.
   - `CC-579-1` (`statement` wrong, Pattern 95): embeds version commentary (`"For the December 18, 2019 text in force at the source pin, ..."`) into the operative statement and omits `"on the record"` (`"mentionner au dossier"`).
   - `CC-579.001-3` (`conditions` wrong, Pattern 66): imports `"on or before the first anniversary of the stay entry"` from neighbouring `579.001(4)` into `579.001(3)`'s own `conditions`.
   - `CC-579.001-4` (`defLinks` missing, Pattern 17): `defLinks: []` omits `CC-2-AG` even though EN `579.001(4)` states `"if the Attorney General or counsel does not give notice"`.

### Contestable Points (17), Gap Calls (3 groups), and Escalations (7)

- **Contestable (17):** `kind` x4 (`CC-577-a`, `CC-577-b`, `CC-579.001-3-a`, `CC-579.001-3-b` — paragraph limbs as `applicationGate`); `actor` x2 (`CC-577-a`, `CC-577-b`); `statement` x4 (`CC-574-1-a` and `CC-574-1-b` omitting `"Subject to subsection (3)"`, plus `CC-574-1-b` EN `"facts disclosed"` vs FR `"infractions dont l’existence a été révélée"`; `CC-574-2` omitting `"par le tribunal"` / `"in all respects"`; `CC-574-3` EN `"preferred"` vs FR `"déposé"` and truncated quote); `conditions` x1 (`CC-574-1-b` omitting `"in addition to or in substitution for..."`); `overrides` x3 (`CC-578-2` omitting external `subjectTo -> "Part XVI"`; `CC-579-1-EFFECT` and `CC-579.001-2-EFFECT` using `exception` on `"is vacated"`); `defLinks` x3 (`CC-574-1-a` and `CC-574-1-b` omitting `CC-2-IND`; `CC-579-2-LATE-NOTICE` omitting `CC-2-AG`).
- **Escalations (7):** `CC-574-1-b` (EN `"facts disclosed"` vs FR `"infractions dont l’existence a été révélée"`), `CC-574-1.1` (EN `"a person"` vs FR `"aucune des parties"`), `CC-574-2-OTHER-PROVINCE` (EN `"before the court"` vs FR `"où se déroule le procès"`), `CC-574-3` (EN `"a judge of that court"` vs FR `"ce tribunal ou d’un juge de ce tribunal"`), `CC-577-a`/`b` (`applicationGate` structure & deontic wording), `CC-579.01` (EN `"and"` vs FR `"ou"`), and `CC-580` (EN `"on paper"` vs FR `"rédigé par écrit"`).
- **Gap calls (3):** (1) C-46 ss. 2 and 493 definitions outside `dependsOn` (`clerk of the court`, `counsel`, `recognizance`, `release order`, `undertaking`, `judge`, `warrant`); (2) out-of-slice C-46 provisions (`478(3)`, `536(4)`, `536.1(3)`, `Part XVI`, `849(1)`, `Form 4`); (3) external statutes/treaties (`Preclearance Act, 2016` s. 5, Canada–U.S. Preclearance Agreement Art. X(14)–(15), `Director of Public Prosecutions Act` s. 3(1), `Interpretation Act` ss. 26–28).

## Disagreements with Prior Runs

- Prior run compared against: `verifications/cc-jury-indictment-preferral/steward-second-reading-final.md` (Separate OpenAI Codex GPT-6 Steward reviewer, same family as drafter, `2026-12-17`), which marked **36/36 rules**, **252/252 ordinary fields**, and **3/3 amounts** as `pass` (0 defects).
- **50 field-level disagreements** (all `pass` in Steward's final matrix vs `wrong`/`missing`/`contestable` in this Layer 4 run):
  - `kind` (9): `CC-577-a`, `CC-577-b`, `CC-579.001-3-a`, `CC-579.001-3-b` (`contestable`); `CC-579-1-EFFECT`, `CC-579-2-LATE-NOTICE`, `CC-579.001-2-EFFECT`, `CC-579.001-4`, `CC-580` (`wrong`).
  - `actor` (8): `CC-574-2`, `CC-579-1-EFFECT`, `CC-579-2-LATE-NOTICE`, `CC-579.001-2-EFFECT`, `CC-579.001-4`, `CC-580` (`wrong`); `CC-577-a`, `CC-577-b` (`contestable`).
  - `statement` (7): `CC-577-a`, `CC-577-b`, `CC-579-1` (`wrong`); `CC-574-1-a`, `CC-574-1-b`, `CC-574-2`, `CC-574-3` (`contestable`).
  - `conditions` (8): `CC-579.001-3` (`wrong`); `CC-574-3`, `CC-576-1`, `CC-577-a`, `CC-577-b`, `CC-579.001-3-a`, `CC-579.001-3-b` (`missing`); `CC-574-1-b` (`contestable`).
  - `overrides` (12): `CC-574-2-OTHER-PROVINCE`, `CC-574-3`, `CC-576-1`, `CC-577` (`wrong`); `CC-577-a`, `CC-577-b`, `CC-579.001-3-a`, `CC-579.001-3-b`, `CC-579.1-2` (`missing`); `CC-578-2`, `CC-579-1-EFFECT`, `CC-579.001-2-EFFECT` (`contestable`).
  - `defLinks` (6): `CC-579.001-3-a`, `CC-579.001-3-b`, `CC-579.001-4` (`missing`); `CC-574-1-a`, `CC-574-1-b`, `CC-579-2-LATE-NOTICE` (`contestable`).
- **Scope / method difference:** Steward's `steward-second-reading-final.md` cited external case law (*Abdella*, 2026 ONCA 228) and omitted `"case law"`, `"guidance divergence"`, and `"versions after the pinned date"` from its explicit fixed-menu check; this run enforced strict packet-only authority and judged all 288 fields (including `amounts` and `formula` uniformly in the 8-field matrix).

## Not Checked (Fixed Menu)

- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`

*(Covered from the 5-item menu: `French version` — full *R. v. Daoust* bilingual pass completed across all 36 rules against `fra/lois/C-46.xml`.)*

## Bottom Line

Layers 0–2 pass cleanly (with the 2 `tools/accounting.py` items confirmed as documented split-record false positives), and 19 of 36 rules are clean on all 8 fields. However, the Layer 4 cross-family review finds **33 concrete defects (`19 wrong`, `14 missing`) and `17 contestable` points** across 17 rules — concentrated in `applicationGate` misuse on deeming/legal-effect/sufficiency rules (`579(1)`, `579(2)`, `579.001(2)`, `579.001(4)`, `580`), deontic inversion and disconnected gates (`577(a)`, `577(b)`, `579.001(3)(a)`/`(b)`, `579.1(2)`), self-referential or unencoded override targets (`574(2)`, `574(3)`, `576(1)`, `577`), and condition/defLink/statement defects (`574(2)` actor bundling, `579(1)` provenance commentary, `579.001(3)` imported deadline, `579.001(4)` missing `CC-2-AG`). Per project policy, no rules were edited in this verification PR; fixes belong in a separate PR.
