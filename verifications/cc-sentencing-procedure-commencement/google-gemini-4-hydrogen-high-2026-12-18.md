# Verification Summary: `cc-sentencing-procedure-commencement`

- **Block:** `cc-sentencing-procedure-commencement` (*Sentencing commencement, custody credit and reports*, Criminal Code Part XXIII, ss. 716, 718.4, and 719–721)
- **Statement hash:** `stmt-a1308510` (recorded in `docs/rules-blocks.json` and claim issue #1279; note the remote brief `agent.txt` lists `stmt-69afe0cb`)
- **Layer:** `cross-family-judge` (Layer 4)
- **Model family and version:** Google Gemini (`google/gemini-4-hydrogen-high` runner; borderline calls and independent blind second reading reviewed by isolated `google/gemini-pro` advisor)
- **Same family as drafter?** No. The block's registry entry on `main` (`docs/rules-blocks.json`, `verifications[0].who`) records the drafter and second reader as **OpenAI Codex (GPT-6 family)**.
- **Date:** 2026-12-18
- **Source version:** Criminal Code (`C-46`), Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; `eng/acts/C-46.xml` (SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`) and `fra/lois/C-46.xml` (SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`), `lims:pit-date` `2026-07-18`, `lims:lastAmendedDate` `2026-07-18`, `lims:current-date` `2026-07-21`.
- **Applicable interval:** `[2026-07-18, open at pinned consolidation 2026-07-18 / current-to 2026-07-21)`, subject to `S.C. 2009, c. 29, s. 5` (`ss. 719(3)–(3.4)` apply only to persons charged after coming into force) and `S.C. 2026, c. 19, s. 111(1)–(2)` (ongoing matters on July 18, 2026 for `ss. 59, 64, 65`).

## Scope

- **Rules judged:** 30 of 30 rules (`CC-716-ACCUSED` through `CC-721-5`) in `results/cc-sentencing-procedure-commencement-rules.json`, blind to prior verdict files until all 30 raw verdicts were written.
- **Fields judged:** 240 of 240 fields (30 rules × 8 fields: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`).
- **Raw verdicts artifact:** [google-gemini-4-hydrogen-high-2026-12-18.json](google-gemini-4-hydrogen-high-2026-12-18.json)

## Mechanical Layers Pre-Pass (Layers 0–2)

- `python3 tools/check_golden.py --committed-only`: **PASSED** (`GOLDEN CHECK PASSED (committed-only): every committed-file golden expectation reproduced (0 fault(s) moved to the table class, listed above)`).
- `python3 tools/check_counts.py`: **PASSED** (`COUNTS CHECK PASSED: counts.json agrees with every recountable CSV`).
- `python3 tools/rules_cc-sentencing-procedure-commencement.py`: **PASSED** (`C-46 cc-sentencing-procedure-commencement: 30 rules {'applicationGate': 1, 'definition': 9, 'duty': 13, 'power': 3, 'prohibition': 2, 'saving': 2}; 13 edges (6 resolved, 7 marked unencoded); 27 definition links; 41 prose conditions; 6 combinations; 3 worked caps`; `all quote, override-words and section checks pass`).
- `lake env lean` on `CaLaw/Rules/SentencingProcedureCommencement.lean`, `CaLaw/Rules/SentencingProcedureCommencementProperties.lean`, `CaLaw/Semantics/SentencingProcedureCommencementMeaning.lean`, and `tests/boundary/BoundarySentencingProcedureCommencement.lean`: **PASSED** (all 4 exited 0; 0 `sorry`, 0 `native_decide` in `CaLaw/`).
- `python3 tools/comparators.py --rules results/cc-sentencing-procedure-commencement-rules.json --xml-en src-data/laws-lois-xml/eng/acts/C-46.xml --xml-fr src-data/laws-lois-xml/fra/lois/C-46.xml`: **PASSED** (`comparator accounting: 2 formula rules, 0 unaccounted items`).
- `python3 tools/accounting.py --rules results/cc-sentencing-procedure-commencement-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml`: 1 documented false positive (`CC-716-MANDAT [quote/T0] quote not found in the official XML; packet text unavailable`) because `CC-716-MANDAT` is French-only (validated directly against `fra/lois/C-46.xml`; running `accounting.py` against `fra/lois/C-46.xml` flags only the 3 English-quoted `s. 716` definitions `CC-716-ACCUSED`, `CC-716-COURT`, `CC-716-FINE`). Zero genuine unaccounted items.
- Verbatim XML/packet anchor check over all non-`ok` verdicts: **0 anchor warnings**.

## Defect Counts by Field and Class

22 of 30 rules passed on all 8 fields; 8 rules had 10 non-`ok` verdicts (`230 ok`, `3 wrong`, `1 missing`, `6 contestable`):

| Field | `ok` | `wrong` | `missing` | `contestable` | Findings |
|---|---:|---:|---:|---:|---|
| `kind` | 30 | 0 | 0 | 0 | — |
| `actor` | 28 | 0 | 0 | 2 | `contestable`: `CC-718.4-2`, `CC-718.4-3` (`"the sentencing court"` vs `"the Act"`). |
| `statement` | 30 | 0 | 0 | 0 | — |
| `conditions` | 25 | 2 | 1 | 2 | `wrong`: `CC-720-1`, `CC-721-5` (imperative commands in `conditions`). `missing`: `CC-721-3C` (omits `s. 715.44` qualifier). `contestable`: `CC-719-3.3` (empty `conditions`), `CC-721-4` (EN `"contrary regulation"` only, drops FR `"Sous réserve des règlements"` and EN `"argument"`). |
| `amounts` | 30 | 0 | 0 | 0 | Empty `amounts` on `CC-719-3B` / `CC-719-3.1` permitted by `docs/rule-shape.md` (rates live in `formula`). |
| `formula` | 30 | 0 | 0 | 0 | Both typed custody-credit ceilings (`rate 1`, `rate 3/2`) verified. |
| `overrides` | 29 | 0 | 0 | 1 | `contestable`: `CC-719-1` (`exception` vs `subjectTo`, Pattern 75). |
| `defLinks` | 28 | 1 | 0 | 1 | `wrong`: `CC-718.4-2` (surplus `CC-716-COURT`, Pattern 19). `contestable`: `CC-719-3.3` (surplus `CC-716-MANDAT`, Pattern 19 sensitivity). |
| **Total** | **230** | **3** | **1** | **6** | **10 non-`ok` out of 240 fields** |

## Detailed Findings

### 1. Wrong Fields (3)
1. **`CC-718.4-2.defLinks`** (`wrong` — Error Pattern 19 surplus definition link): Carries `["CC-716-COURT"]`, even though neither `"court"` nor `"tribunal"` appears in EN `"Subsection (1) does not apply with respect to an offence for which the minimum punishment is imprisonment for life."` or FR `"Le paragraphe (1) ne s’applique pas à l’infraction comportant comme peine minimale l’emprisonnement à perpétuité."` (contrast sibling `CC-718.4-3`, where the unused `CC-716-COURT` link was removed).
2. **`CC-720-1.conditions`** (`wrong` — imperative duty placed in `conditions`): `conditions[1]` (`"Conduct the proceedings as soon as practicable after that finding."`) places the operative duty itself from EN `"A court shall, as soon as practicable after an offender has been found guilty, conduct proceedings to determine the appropriate sentence to be imposed."` / FR `"Dans les meilleurs délais possibles suivant la déclaration de culpabilité, le tribunal procède à la détermination de la peine à infliger au délinquant."` into `conditions` as an imperative command rather than a trigger, extent limit, or carve-out under `docs/rule-shape.md`.
3. **`CC-721-5.conditions`** (`wrong` — imperative duty instruction placed in `conditions`): `conditions[1]` (`"Follow the court’s direction as between the offender and their counsel; delivery to the prosecutor does not depend on that direction."`) encodes the manner of performing the clerk's duty in EN `"shall provide a copy of the report, as soon as practicable after filing, to the offender or counsel for the offender, as directed by the court, and to the prosecutor."` / FR `"sous réserve des instructions du tribunal, au délinquant ou à son avocat"` as an imperative command, and `conditions[0]` folds the performance deadline (`"both deliveries occur as soon as practicable after filing"`) into a precondition.

### 2. Missing Fields (1)
1. **`CC-721-3C.conditions`** (`missing` — omitted statutory definition anchor): `conditions[2]` (`"The measure or process was used to deal with the offender."`) omits `"as those terms are defined in section 715.44"` / `"au sens de l’article 715.44"` from `"the history of any alternative measure or restorative justice process, as those terms are defined in section 715.44, that is used to deal with the offender"`, dropping the `s. 715.44` definitional constraints (contrast `CC-720-2` `conditions[2]`, which retains `"as defined in s. 715.44"`).

### 3. Contestable Fields & Escalations (6)
1. **`CC-718.4-2.actor`** (`contestable`): Encoded as `"the sentencing court"`, whereas EN `"Subsection (1) does not apply with respect to an offence for which the minimum punishment is imprisonment for life."` and FR `"Le paragraphe (1) ne s’applique pas à l’infraction comportant comme peine minimale l’emprisonnement à perpétuité."` name no court actor (`"the Act"` vs functional applier `"the sentencing court"`).
2. **`CC-718.4-3.actor`** (`contestable`): Encoded as `"the sentencing court"`, whereas EN `"For greater certainty, subsection (1) does not affect the operation of section 320.23."` and FR `"Il est entendu que le paragraphe (1) ne porte pas atteinte à l’application de l’article 320.23."` name no court actor (`"the Act"`, matching `CC-719-3.4`, vs `"the sentencing court"`).
3. **`CC-719-1.overrides`** (`contestable` — Error Pattern 75 priority direction): Uses `exception` targeting `"relevant enactment"` for `"except where a relevant enactment otherwise provides"` / `"sauf lorsque le texte législatif applicable y pourvoit de façon différente"`. While `docs/rule-shape.md` lists `"except..."` as a lexical cue for `exception`, `s. 719(1)` yields to the relevant enactment (`subjectTo`), and `overrides[0].note` does not clarify direction.
4. **`CC-719-3.3.conditions`** (`contestable`): Encoded as `[]`; while `"The court shall cause to be stated in the record and on the warrant of committal ... the term of imprisonment that would have been imposed before any credit was granted, the amount of time credited, if any, and the sentence imposed."` has no express `"where"`/`"if"` clause (`"if any"` modifies credit only), stating `"the term of imprisonment that would have been imposed"` and `"on the warrant of committal"` presupposes a sentence involving imprisonment / a warrant of committal.
5. **`CC-719-3.3.defLinks`** (`contestable` — Error Pattern 19 sensitivity): Links `CC-716-MANDAT`, which in FR `s. 716` defines `"mandat d’incarcération"` (`"Est assimilé au mandat d’incarcération le mandat de dépôt."`), whereas FR `s. 719(3.3)` uses `"sur le mandat de dépôt"` (EN `"on the warrant of committal"`), not `"mandat d’incarcération"` (contrast `s. 719(5)` FR `"mandat d’incarcération"`).
6. **`CC-721-4.conditions`** (`contestable` — Error Patterns 24 and 76): `conditions[1]` (`"No contrary regulation under subsection 721(2) prevents inclusion."`) encodes only EN `"subject to any contrary regulation made under subsection (2)"` while omitting broader FR `"Sous réserve des règlements d’application du paragraphe (2)"`, and `conditions[0]` drops EN `"argument"` without noting EN `"after hearing argument from the prosecutor and the offender"` vs FR `"après avoir entendu le poursuivant et le délinquant"`.

## Gap Calls (Summary)

- **External definitions outside the slice:** C-46 `s. 2` definitions of `offender`, `prosecutor`, `clerk of the court` (`721(5)`), `counsel` (`721(5)`), `writing` (`721(1)`), `person` (`719(2)`, `(3)`, `(4)`), `day` (`719(3)`, `(3.1)`, `(4)`, `(5)` — where the `s. 2` 06:00–21:00 definition is contextually displaced by calendar/custody days), `superior court of criminal jurisdiction`, `court of criminal jurisdiction`, `justice`, `provincial court judge`; Part XXVII `s. 785` `summary conviction court` (`716`); `s. 715.44` (`alternative measures`, `restorative justice process`); Interpretation Act (`I-21`) `s. 2` `enactment` and `s. 35` `lieutenant governor in council` / `province`.
- **External statutory & regulatory provisions:** C-46 `s. 320.23` (`718.4(3)`), `s. 730` (`721(1)`), Part XVI / appeal interim-release provisions (`719(2)`), former `ss. 717–717.4`, `YCJA` (`Y-1.5`) `ss. 50, 74(3), 119(2)`, `Young Offenders Act` (`Y-1`), provincial regulations under `s. 721(2)`, and provincial approvals under `s. 720(2)`.
- **Transitional & related provisions in `C-46.xml`:** `S.C. 2009, c. 29, s. 5` (limiting `ss. 719(3)–(3.4)` to persons charged after coming into force) and `S.C. 2026, c. 19, ss. 63, 87` (July 18, 2026 commencement of `s. 718.4` and affirmation of existing minimum punishments).

## Against Prior Runs

- **Prior run recorded in `docs/rules-blocks.json`:** Same-family second reading (`OpenAI Codex GPT-6 family`, initial pass: `194 ok, 25 wrong, 14 missing, 7 contestable`; final post-fix recheck `steward-second-reading-final-2026-12-16.json`: `240 ok, 0 wrong, 0 missing, 0 contestable`).
- **Earlier runs' not-checked items covered by this run:** Both runs checked the official French XML (`fra/lois/C-46.xml`) across all 30 rules; this run additionally surfaced the `S.C. 2009, c. 29, s. 5` charge-date transitional rule in `C-46.xml` `RelatedProvs` and `s. 2` gaps for `clerk of the court`, `counsel`, `writing`, `day`, `person`, and `s. 785` `summary conviction court`.
- **Disagreements with prior final recheck (10 fields across 7 rules):** Prior final recheck marked all 240 fields `ok`. This cross-family run disagrees on:
  - `CC-718.4-2.defLinks`: `wrong` (prior `ok` — prior run removed unused `CC-716-COURT` from `CC-718.4-3` but missed the identical unused `CC-716-COURT` on `CC-718.4-2`).
  - `CC-718.4-2.actor`, `CC-718.4-3.actor`: `contestable` (prior `ok` — no court actor appears in either subsection's text).
  - `CC-719-1.overrides`: `contestable` (prior `ok` — `exception` vs `subjectTo` priority direction under Pattern 75).
  - `CC-719-3.3.conditions`, `CC-719-3.3.defLinks`: `contestable` (prior `ok` — prior run explicitly retained `CC-716-MANDAT` on `719(3.3)` and `conditions: []`).
  - `CC-720-1.conditions`: `wrong` (prior `ok` — imperative duty command in `conditions[1]`).
  - `CC-721-3C.conditions`: `missing` (prior `ok` — `s. 715.44` definition anchor omitted from `conditions[2]`).
  - `CC-721-4.conditions`: `contestable` (prior `ok` — `conditions[1]` encodes EN `"contrary regulation"` without broader FR `"Sous réserve des règlements"`, and `conditions[0]` omits EN `"argument"` divergence).
  - `CC-721-5.conditions`: `wrong` (prior `ok` — imperative instruction in `conditions[1]` and timing requirement in `conditions[0]`).

## Corporate, CBCA, Insolvency & Securities Intersections

- **Corporate / CBCA intersection (`s. 716`, `s. 721(1)`):** `s. 721(1)` expressly excludes `"an organization"` (`CC-2-ORG` from `cc-sentencing-principles`, which encompasses bodies corporate incorporated under the CBCA or provincial corporate statutes) from probation-officer pre-sentence reports (`"where an accused, other than an organization, pleads guilty..."`), whereas `s. 716` `"fine"` (`"includes a pecuniary penalty or other sum of money, but does not include restitution"`) applies across Part XXIII including corporate fines. No direct CBCA, BIA, or provincial Securities Acts cross-references appear in `ss. 716, 718.4, 719–721`.

## Not Checked

- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`

*(Note: `French version` was checked across all 30 rules against `fra/lois/C-46.xml`.)*

## Bottom Line

All Layer 0–2 mechanical, comparator, boundary, and Lean kernel checks pass cleanly (with only the documented French-only `CC-716-MANDAT` false positive in English `accounting.py`), and 230 of 240 fields are `ok`. However, blind cross-family judging identifies **3 `wrong`**, **1 `missing`**, and **6 `contestable`** fields across 8 rules (`CC-718.4-2`, `CC-718.4-3`, `CC-719-1`, `CC-719-3.3`, `CC-720-1`, `CC-721-3C`, `CC-721-4`, `CC-721-5`) that require drafter follow-up or Layer 6 adjudication in a separate fix PR.
