# Verification Summary: `cc-appeals-commission-operations`

- **Block:** `cc-appeals-commission-operations` (*Miscarriage of Justice Review Commission: operations*, Criminal Code Part XXI.2, ss. 696.8 and 696.81–696.87)
- **Claim issue:** #1479 (parent split claim #1218)
- **Statement hash:** `stmt-e0f39e28`
- **Layer:** `cross-family-judge` (Layer 4; `docs/rules-blocks.json` on `upstream/main` records the drafter's model family as `OpenAI Codex, GPT-6 Luna` in `notes` and `verifications[0]`, and this run is `Google Gemini`)
- **Model family and version:** Google Gemini (`Gemini 4 Hydrogen High` runner; hard statutory calls, borderline rule kinds, and independent second reading escalated to an isolated `Gemini Pro Orchestrator Neon` advisor subagent)
- **Same family as drafter?** No (drafter: `OpenAI Codex, GPT-6 Luna`; judge: `Google Gemini`)
- **Date:** 2026-12-21
- **Source version:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; Criminal Code `C-46` English (`eng/acts/C-46.xml`, SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`) and French (`fra/lois/C-46.xml`, SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`), point-in-time `2026-07-18`, XML current-date `2026-07-21`.
- **Applicable interval:** Part XXI.2 `ss. 696.8–696.87` were enacted by `S.C. 2024, c. 33, s. 4` (enacted `2024-12-17`) and came into force on `2025-03-06` (`lims:inforce-start-date="2025-03-06"`), open-ended at pinned `pit-date` `2026-07-18` / `current-date` `2026-07-21`. None of `S.C. 2024, c. 33`'s uncommenced provisions in `NifProvs` (`ss. 2, 3, 5, 6, 7–13`) directly amend `ss. 696.8–696.87`, though provisions referring to Commission review/investigation/direction/referral decisions (`ss. 696.82(2)(b), 696.84(2)(d), 696.87(1)(c)–(i)`) depend functionally on the uncommenced Part XXI.1 transfer in `S.C. 2024, c. 33, s. 3` (cf. `s. 696.72(a)`).

## Scope

- **Rules judged:** All 22 rules (`CC-696.8` through `CC-696.87-3`) in `results/cc-appeals-commission-operations-rules.json`, checked against full EN and FR official XML packets while blind to prior verification reasoning.
- **Fields judged:** 176 of 176 fields (22 rules × 8 fields: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`).
- **Raw verdicts artifact:** [google-gemini-4-hydrogen-high-2026-12-21.json](google-gemini-4-hydrogen-high-2026-12-21.json)

## Mechanical Layers Pre-Pass (Layers 0–2)

- `python3 tools/check_golden.py --committed-only`: **PASSED** (`GOLDEN CHECK PASSED (committed-only): every committed-file golden expectation reproduced (0 fault(s) moved to the table class, listed above)`).
- `python3 tools/check_counts.py`: **PASSED** (`COUNTS CHECK PASSED: counts.json agrees with every recountable CSV`).
- `python3 tools/rules_cc-appeals-commission-operations.py`: **PASSED** (`C-46 cc-appeals-commission-operations: 22 rules (4 definitions); 1 override edges (0 internal); 33 definition links; 13 prose conditions; 0 formulas; 1 combination theorems; 4 golden cases`; `all quote, override-words and section checks pass`).
- `"$LEANLAWBAR_LAKE_SHIM" env lean CaLaw/Rules/CcAppealsCommissionOperations.lean`: **PASSED** (`Command exited with code 0`; 0 `sorry`, 0 `native_decide` in `CaLaw/` or `Rules/`).
- `python3 tools/accounting.py --rules results/cc-appeals-commission-operations-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml`: **PASSED** (`accounting: 22 rules, 0 unaccounted items`).
- `python3 tools/comparators.py --rules results/cc-appeals-commission-operations-rules.json --xml-en src-data/laws-lois-xml/eng/acts/C-46.xml --xml-fr src-data/laws-lois-xml/fra/lois/C-46.xml`: **not-applicable** (`comparator accounting: 0 formula rules, 0 unaccounted items`; prose slice).
- `boundary`, `properties`: `not-applicable` (prose slice; 0 typed formulas).

## Defect Counts by Field and Class

16 of 22 rules passed on all 8 fields; 6 rules had 12 non-`ok` verdicts (`164 ok`, `2 wrong`, `3 missing`, `7 contestable`):

| Field | `ok` | `wrong` | `missing` | `contestable` | Rules / Notes |
|---|---:|---:|---:|---:|---|
| `kind` | 21 | 0 | 0 | 1 | `contestable`: `CC-696.83-4` (`exemption` vs. `applicationGate`). |
| `actor` | 21 | 0 | 0 | 1 | `contestable`: `CC-696.83-4` (`"policies adopted by the Commission"` vs. `"the Act"`). |
| `statement` | 18 | 1 | 0 | 3 | `wrong`: `CC-696.87-1`. `contestable`: `CC-696.83-2`, `CC-696.84-1-d`, `CC-696.85`. |
| `conditions` | 20 | 1 | 0 | 1 | `wrong`: `CC-696.84-1-d` (Pattern 33). `contestable`: `CC-696.87-1`. |
| `amounts` | 22 | 0 | 0 | 0 | — |
| `formula` | 22 | 0 | 0 | 0 | — |
| `overrides` | 22 | 0 | 0 | 0 | — |
| `defLinks` | 18 | 0 | 3 | 1 | `missing`: `CC-696.83-2`, `CC-696.84-1-c`, `CC-696.87-1` (Pattern 18). `contestable`: `CC-696.84-1-d`. |
| **Total** | **164** | **2** | **3** | **7** | **12 non-`ok` out of 176 fields** |

## Detailed Findings

### 1. Wrong & Missing Fields (5)

1. **`CC-696.87-1.statement` (`wrong`)**:
   - Drops `"the number of"` across `(c)`, `(d)`, `(e)`, `(f)`, and `(j)` after intervening paragraph `(b)` (`"applicant statistics..."`) breaks syntactic distribution. Crucially, `(j)` EN `"the number of applicants in need who received supports"` (FR `"le nombre de demandeurs dans le besoin qui ont reçu du soutien"`) becomes `"applicants in need receiving supports"`, turning an aggregate count into an individual list in a confidentiality-sensitive statute, while `(c)` `"the number of investigations started and the number of investigations completed"` collapses into `"investigations started and completed"`.
   - Drops `"for hearings and determinations"` (FR `"pour audition et décision"`) from `(e)` and `(h)`, erasing the statutory distinction between substantive referrals under proposed `s. 696.6(2)(b)` and advisory opinion references under proposed `s. 696.61` (contrast `CC-696.82-2`, which retains `"for a hearing and determination"`).
   - Drops `"under paragraph 696.84(1)(c)"` in `(k)` and drops `"the Commission"` throughout `(d)`, `(e)`, `(g)`, `(h)`, `(i)`, and `(l)`.
2. **`CC-696.87-1.defLinks` (`missing`, Pattern 18)**:
   - Omits `CC-696.7-COMMISSION` even though `696.87(1)` uses the defined term `"Commission"` six times in `(d)`, `(e)`, `(g)`, `(h)`, `(i)` (`"the Commission’s final decision"`), and `(l)` (`"the Commission’s activities"`), FR uses `"la Commission"` in `d)` and pronominal back-references in `e), g), h), i), l)`, and `CC-696.87-1` already links `CC-696.7-APPLICANT` and `CC-2-COURT-OF-APPEAL` from those same paragraphs.
3. **`CC-696.84-1-d.conditions` (`wrong`, Pattern 33)**:
   - Records only `"The contract is entered into in carrying out the Commission's mandate."`, omitting the counterparty and purpose qualifiers in EN `"persons who have technical or specialized knowledge to assist in the Commission’s work"` (FR `"experts ayant des compétences techniques ou spécialisées utiles pour ses travaux"`). This collapses `CC-696.84-1-d`'s structured conditions to match general contracting power `CC-696.84-1-b` and diverges from immediate sibling `CC-696.84-1-c` (which records `"The support is for an applicant in need."`).
4. **`CC-696.84-1-c.defLinks` (`missing`, Pattern 18)**:
   - Omits links to the four intra-slice definition rules `CC-696.84-2-a`, `CC-696.84-2-b`, `CC-696.84-2-c`, and `CC-696.84-2-d`, which are expressly enacted `"For the purposes of paragraph (1)(c), supports to applicants in need include..."` (`"Pour l’application de l’alinéa (1)c), le soutien pouvant être apporté aux demandeurs dans le besoin consiste notamment :"`) and encoded in this slice with `kind: "definition"`.
5. **`CC-696.83-2.defLinks` (`missing`, Pattern 18)**:
   - Omits `CC-2-PERSON` (`s. 2`: `"every one, person and owner, and similar expressions, include Her Majesty and an organization"`), even though EN `(c)` uses `"applications that are made on behalf of persons"` and `(d)` uses `"other interested persons, including victims"` (FR `"au nom d’autrui"` and `"aux autres intéressés, notamment les victimes"`, covered by FR `s. 2` `"autres expressions semblables"`), and organizations can be convicted offenders or victims (`CC-2-VICTIM` itself uses `"a person"`).

### 2. Contestable Fields & Formal Escalations (7)

1. **`CC-696.83-4.{kind, actor}` (`contestable` — Layer 6 escalation)**:
   - EN `"The Statutory Instruments Act does not apply to policies adopted by the Commission"` / FR `"La Loi sur les textes réglementaires ne s’applique pas aux politiques adoptées par la Commission"` is encoded as `kind: "exemption"`, `actor: "policies adopted by the Commission"`, with an `exception` edge to `Statutory Instruments Act`. Under `docs/rule-shape.md`, `exemption` covers removing a class from statutory duties via `"do not apply"` (cf. ITA `s. 241(3)`), whereas `applicationGate` (Pattern 14; cf. `CC-10-3`) fixes whether another Act applies at all with `actor: "the Act"`, avoiding an inanimate policy instrument as `actor`.
2. **`CC-696.84-1-d.{statement, defLinks}` (`contestable` — *R. v. Daoust* Layer 6 escalation)**:
   - EN `"persons who have technical or specialized knowledge to assist in the Commission’s work"` (`"persons"` under `CC-2-PERSON` includes organizations; `"knowledge"`; purposive `"to assist"`) diverges from FR `"des experts ayant des compétences techniques ou spécialisées utiles pour ses travaux"` (`"experts"`; `"compétences"`; adjectival `"utiles pour"`). `statement` shifts to indicative `"whose ... knowledge assists"`, and `defLinks` omits `CC-2-PERSON` without noting the bilingual ambiguity.
3. **`CC-696.85.statement` (`contestable` — Layer 6 escalation)**:
   - Inserts un-enacted `"applicable"` in `"including applicable Treasury Board policy or directive requirements"` where EN states `"including any requirement found in a Treasury Board policy or directive, for the secure handling, storage, transportation and transmission of information or documents"` and FR states `"notamment toute exigence énoncée dans les politiques ou directives du Conseil du Trésor"`, and omits a `Marked gaps #2` note that Treasury Board policies/directives are unencoded external instruments.
4. **`CC-696.87-1.conditions` (`contestable` — Layer 6 escalation)**:
   - Empty `[]` omits both the 5-month post-fiscal-year deadline/trigger (`"within five months after the end of each fiscal year"` / FR `"Dans les cinq premiers mois de chaque exercice"`) and the two `"to the extent possible"` (`"dans la mesure du possible"`) extent limits in `(b)` and `(k)` (though `docs/rule-shape.md` allows prose deadlines in `statement`, and `golden_annual_report_deadlines` checks `conditions.isEmpty` so late reports are not excluded from the duty).
5. **`CC-696.83-2.statement` (`contestable`)**:
   - Compresses `(a)` `"the making of applications"` / FR `"la présentation des demandes"` to `"applications"`, and drops `"the provision of"` and `"their"` in `(d)` (`"notices and other information to applicants, representatives..."`).

### 3. Gap Calls (3)

- Undefined `"potential applicants"` (`"demandeurs potentiels"`) and the uncommenced Part XXI.1 review/investigation/direction/referral provisions (`S.C. 2024, c. 33, s. 3`, proposed `ss. 696.1–696.62` in `NifProvs`).
- External statutory and administrative regimes: *Statutory Instruments Act* (`s. 696.83(4)`), *Public Service Employment Act* (`s. 696.86`), *Corrections and Conditional Release Act* / CSC & PBC procedures (`s. 696.84(1)(a.1)`), and Treasury Board security policies/directives (`s. 696.85`).
- Unencoded Part XXI.2 context (`"Chief Commissioner"` title/qualifications in `ss. 696.71(2), 696.74, 696.75(2), 696.76`, `s. 696.72(a)` mandate, `s. 696.79(3)` decision rule) and undefined `"in need"` / `"without means"`.

## Corporate, Tax, Securities & Commercial Insolvency Intersections

- This block governs Criminal Code (`C-46`) Part XXI.2 administrative operations of the Miscarriage of Justice Review Commission (`ss. 696.8–696.87`). No Income Tax Act (`I-3.3`), Excise Tax Act (`E-15`), Bankruptcy and Insolvency Act (`B-3`), CBCA, or provincial Securities Acts provisions are modified or directly intersected. The sole corporate-status touchpoint is through `CC-2-PERSON` (`s. 2` `"organization"`): organizations may be applicants or victims/interested persons (`ss. 696.83(2)(c)–(d)`), and the Commission holds contracting power in its own name (`s. 696.84(1)(b)`) and with service providers and experts (`ss. 696.84(1)(c)–(d)`).

## Against Prior Runs

- **Prior runs recorded in `docs/rules-blocks.json`:**
  1. `second-reading` (`OpenAI Codex GPT-6 Luna`, 2026-12-17, `second-reading-verdicts-2026-12-17.json`): first pass 20/22 rules right, 10 sustained findings across the fix cycle, final re-judgment 22/22 rules right (`0 wrong`, `0 missing`, `0 contestable`).
  2. `golden` (`Drafting agent`, 2026-12-17): 4 kernel golden cases passing.
  3. `second-reading` (`Independent Steward supplemental reread, OpenAI Codex GPT-6`, 2026-12-17, `steward-supplemental-reread.md`): passed 7 changed fields across 5 rules (`CC-696.81`, `CC-696.83-2`, `CC-696.84-1-c`, `CC-696.87-1`, `CC-696.87-2`).
- **Disagreements with prior runs:** Both prior same-family OpenAI Codex runs scored the final 22 rules as `0 wrong`, `0 missing`, `0 contestable`, whereas this blind cross-family run finds **2 `wrong`**, **3 `missing`**, and **7 `contestable`** fields across 6 rules:
  - `CC-696.87-1.defLinks`: `missing` (this run: omits `CC-696.7-COMMISSION`) vs. `right`/`ok` (prior runs).
  - `CC-696.87-1.statement`: `wrong` (this run: omits `"the number of"` in `(c),(d),(e),(f),(j)`, `"for hearings and determinations"` in `(e)`/`(h)`, `"under paragraph 696.84(1)(c)"` in `(k)`, and `"the Commission"`) vs. `right`/`ok` (prior runs).
  - `CC-696.84-1-c.defLinks`: `missing` (this run: omits `CC-696.84-2-a..d`) vs. `right`/`ok` (prior runs).
  - `CC-696.84-1-d.conditions`: `wrong` (this run: omits technical/specialized knowledge and assistance qualifiers) vs. `right`/`ok` (prior runs).
  - `CC-696.83-2.defLinks`: `missing` (this run: omits `CC-2-PERSON`) vs. `right`/`ok` (prior runs, even after Steward added `CC-696.7-APPLICANT`).
  - `CC-696.83-2.statement`, `CC-696.83-4.{kind, actor}`, `CC-696.84-1-d.{statement, defLinks}`, `CC-696.85.statement`, `CC-696.87-1.conditions`: `contestable` (this run; noting Steward intentionally emptied `CC-696.87-1.conditions` for the 5-month deadline, while `"to the extent possible"` extent limits remain unrecorded) vs. `right`/`ok` (prior runs).
- **Earlier runs' not-checked items this run covered:** Re-verified all 22 rules end-to-end across EN/FR XML (beyond Steward's 7-field patch), executed the full deterministic mechanical/Lean suite on the merged `main` state, and verified `NifProvs` (`S.C. 2024, c. 33`) applicability against `ss. 696.8–696.87`.

## Not Checked

- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`

*(The French official text in `fra/lois/C-46.xml` was substantively checked across all 22 rules under R. v. Daoust.)*

## Bottom Line

All Layer 0–2 mechanical checks, `accounting.py` (0 unaccounted items), and Lean kernel proofs pass cleanly. Substantive cross-family bilingual review across all 22 rules (176 fields) finds **164 `ok`**, **2 `wrong`** (`CC-696.84-1-d.conditions` under Pattern 33; `CC-696.87-1.statement`), **3 `missing`** (`CC-696.83-2.defLinks` omitting `CC-2-PERSON`; `CC-696.84-1-c.defLinks` omitting `CC-696.84-2-a..d`; `CC-696.87-1.defLinks` omitting `CC-696.7-COMMISSION`), and **7 `contestable`** fields across 4 formal Layer 6 escalations. These verdicts travel in this verification-only PR; rule fixes belong in a separate follow-up PR.
