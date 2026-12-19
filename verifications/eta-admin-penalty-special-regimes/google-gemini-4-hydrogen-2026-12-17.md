# Cross-family verification: eta-admin-penalty-special-regimes

- **Block:** `eta-admin-penalty-special-regimes` (`Excise Tax Act` Part IX, Division VIII, Subdivision B, ss. 285.01–285.1)
- **Claim / Statement hash:** issue `#1250` / `stmt-d394c393`
- **Layer:** `cross-family-judge` (the registry entry on `main` records the drafter's model family as `Anthropic Claude (claude-opus-5-5)`)
- **Model family and version:** Google Gemini (`Gemini 4 Hydrogen High` runner with isolated `Gemini Pro` adjudication on hard/borderline calls)
- **Same family as drafter?** No (drafter: Anthropic Claude; this judge: Google Gemini, blind to earlier runs' reasoning)
- **Date:** 2026-12-17
- **Source version:** Excise Tax Act (`E-15`), Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; English `eng/acts/E-15.xml` (`SHA-256: a7177f17c66f30b37dc47c9bc38f672540840dd3fb86714b90cecaf49c9fbbac`) and French `fra/lois/E-15.xml` (`SHA-256: 442c23e426c2eba8989870e11078136c0960f623043de1c950cb065cbe192c61`); `lims:pit-date` and `lims:current-date` `2026-10-29`.
- **Applicable interval:** Consolidated text reviewed as in force through `2026-10-29` (`lims:inforce-start-date`: `285.01` `2014-01-01`, `285.02` `2021-06-29`, `285.03` `2022-12-15`, `285.1` `2003-01-01`). `HistoricalNote` entries state that amending Acts' application provisions are omitted from the consolidated text.

## Scope

- **Rules judged:** 54 of 54 rules (`ETA-285.01-1-ECR` through `ETA-285.1-16`)
- **Fields judged:** 432 of 432 fields (`kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`), checked against both official English and French XML texts (*R. v. Daoust* bilingual pass on every rule).
- **Anchor check:** 0 anchor failures across all 54 rules (every `wrong` and `contestable` verdict is anchored to a verbatim XML substring).

## Mechanical pre-pass

- `python3 tools/check_golden.py --committed-only`: passed.
- `python3 tools/check_counts.py`: passed.
- `lake env lean` on `CaLaw/Rules/EtaAdminPenaltySpecialRegimes.lean`, `CaLaw/Rules/EtaAdminPenaltySpecialRegimesProperties.lean`, and `tests/boundary/BoundaryEtaAdminPenaltySpecialRegimes.lean` (16 theorems): all exited 0 with no `sorry` or `native_decide`.
- `python3 tools/accounting.py`: 54 rules, 4 unaccounted items (`D1`), all adjudicated false positives where terms defined only `"in this section"` (`transaction` in `s. 285.03(1)`, `property` and `participate` in `s. 285.1(1)`) appear in ordinary/external usage in `s. 285.01(1)`, `s. 285.02`, and `s. 285.03(2)`.
- `python3 tools/comparators.py` (EN & FR): 5 formula rules, 5 unaccounted items, all adjudicated false positives (3 FR `"ou, s’il est plus élevé"` / `"au plus élevé"` greater-of phrases outside the tool's list; 2 EN/FR `$100,000` compound cap `"$100,000 + gross compensation"` items in `s. 285.1(5)`).

## Findings by field and class

- **Totals:** `425 ok`, `5 wrong`, `0 missing`, `2 contestable` (across 54 rules: 49 rules all-`ok`, 4 rules with `wrong` fields, 1 rule with `contestable` fields).
- **`kind` (`1 wrong`, `1 contestable`):**
  - `ETA-285.01-6` (`s. 285.01(6)`) — **`wrong`**: encoded as `definition`, whereas EN `"a person does not have a defence in relation to a penalty assessed under this section by reason that the person exercised due diligence"` and FR `"une personne ne peut invoquer en défense, relativement à une pénalité qui fait l’objet d’une cotisation en vertu du présent article"` state a substantive bar (`prohibition` under `docs/rule-shape.md`).
  - `ETA-285.1-16` (`s. 285.1(16)`) — **`contestable`**: encoded as `definition` (`actor: "the Act"`), whereas EN `"the burden of establishing the facts justifying the assessment of the penalty is on the Minister"` and FR `"le ministre a la charge d’établir les faits qui justifient l’imposition de la pénalité"` place an evidentiary onus on the Minister (`duty` with onus-of-proof strain noted vs `definition` structural allocation). Escalated to Layer 6 adjudication.
- **`actor` (`1 wrong`, `1 contestable`):**
  - `ETA-285.01-6` (`s. 285.01(6)`) — **`wrong`**: encoded as `"the Act"` due to the misclassified `definition` kind, omitting `"a person"` / `"une personne"` barred from asserting the due-diligence defence.
  - `ETA-285.1-16` (`s. 285.1(16)`) — **`contestable`**: paired with `kind`; `"the Act"` omits `"the Minister"` / `"le ministre"` named as bearing the burden.
- **`overrides` (`3 wrong`):**
  - `ETA-285.1-8-a` (`s. 285.1(8)(a)`) — **`wrong`**: deeming edge targets only `"285.1(2)"`, narrowing the statutory scope `"For the purpose of applying this section (other than subsections (4) and (5))"` and omitting affected encoded provisions (`285.1(3)(a)-(b)`, `285.1(12)(a)-(b)`, `285.1(14)`) under Pattern 55.
  - `ETA-285.1-12-a` (`s. 285.1(12)(a)`) — **`wrong`**: both deeming edges target only `"285.1(3)(a)"`, narrowing `"For the purpose of applying this section"` and omitting `285.1(12)(b)` (which directly tests prior assessment notices `"sent to the person before that time"`), `285.1(2)`, and `285.1(14)` under Pattern 55.
  - `ETA-285.1-13` (`s. 285.1(13)`) — **`wrong`**: deeming edge targets `"285.1(12)"` (an unencoded subsection label), narrowing `"For the purposes of this Part"` / `"Pour l’application de la présente partie"` (`docs/rule-shape.md` `"this Part"` convention and Pattern 55).
- **`statement`, `conditions`, `amounts`, `formula`, `defLinks`:** all `54/54 ok`. All 5 typed formulas (`ETA-285.02`, `ETA-285.03-2`, `ETA-285.1-3-a`, `ETA-285.1-5`, `ETA-285.1-14`) match the bilingual statutory measures and boundary checks.

## Bilingual summary (*R. v. Daoust*)

All 54 rules pass bilingual comparison (`54 agree`). Notably, in `s. 285.1(5)(b)(ii)(B)` and `(C)`, the official French text has a minor cross-label slip (`"à la division (A) sur le montant visé à la division (B)"` referring to clauses labelled `(I)` and `(II)`), where context makes the shared meaning `(I)` minus `(II)` unambiguous.

## Gap calls & escalations

- **Gap calls:** external ETA definitions/provisions (`s. 123(1)` terms, `s. 125` nil floor, `s. 285`, `s. 286`, `s. 296`, `s. 325` and `325(5)`), Income Tax Act cross-references (`ITA s. 163.3`, `ITA s. 248(1)` `property` and `specified employee`), Regulations (`prescribed percentage` in `s. 285.1(10)`), case-law standards (`similar device or software`, `neglect, carelessness or wilful default`, `reasonably prudent person`, `arm's length`, `gross negligence`, `good faith`, `fair market value`, `clerical/bookkeeping/secretarial services`, `culpable conduct` limbs, `series of transactions`), unencoded multi-period/rebate summation in `s. 285.1(5)(b)(ii)`, and amending Acts' application provisions omitted from consolidated XML.
- **Escalations (1):** `ETA-285.1-16` (`kind` and `actor`: `definition` + `"the Act"` vs `duty` + `"the Minister"` with onus-of-proof strain noted).

## Disagreements with prior runs

| Rule | Field | This run (Google Gemini) | Prior same-family (Anthropic Claude) | Prior OpenAI Codex (2026-12-16) |
| --- | --- | --- | --- | --- |
| `ETA-285.01-6` | `kind` | `wrong` | `defensible` (round 1) | `wrong` |
| `ETA-285.01-6` | `actor` | `wrong` | `ok` (under `definition`) | `ok` |
| `ETA-285.1-8-a` | `overrides` | `wrong` | `defensible` (round 3) | `wrong` |
| `ETA-285.1-10` | `overrides` | `ok` | `defensible` (round 1) | `wrong` |
| `ETA-285.1-12-a` | `overrides` | `wrong` | `ok` | `wrong` |
| `ETA-285.1-13` | `overrides` | `wrong` | `ok` | `wrong` |
| `ETA-285.1-16` | `kind` | `contestable` | `ok` | `ok` |
| `ETA-285.1-16` | `actor` | `contestable` | `ok` | `ok` |

## Not checked

- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`

## Bottom line

Across 54 rules (432 fields), 425 fields (all statements, conditions, amounts, typed formulas, and definition links) faithfully reflect the bilingual statutory text of Excise Tax Act ss. 285.01–285.1. Five fields are `wrong` (`ETA-285.01-6` `kind` and `actor`; `ETA-285.1-8-a`, `ETA-285.1-12-a`, and `ETA-285.1-13` `overrides` scope-narrowing deeming targets) and two fields on `ETA-285.1-16` (`kind`, `actor`) are `contestable` and escalated for Layer 6 adjudication.

- Raw verdicts: [google-gemini-4-hydrogen-2026-12-17.json](google-gemini-4-hydrogen-2026-12-17.json)
