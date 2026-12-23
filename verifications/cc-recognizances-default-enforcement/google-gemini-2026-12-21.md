# Cross-family verification summary: `cc-recognizances-default-enforcement`

- **Block:** `cc-recognizances-default-enforcement` (`Recognizance default and enforcement`)
- **Act:** Criminal Code (C-46), Part XXV, ss. 770–773
- **Layer:** `cross-family-judge` (Layer 4)
- **Model family and version:** Google Gemini
- **Same family as drafter?** No — `docs/rules-blocks.json` on `main` records the drafter's family in `verifications[0].who` as `OpenAI Codex GPT-6 family` (`"Separate blind Steward reviewer, OpenAI Codex GPT-6 family, same family as drafter"`).
- **Date:** 2026-12-21
- **Source version:** `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`, EN `C-46.xml` (`pit-date: 2026-07-18`, sha256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`), FR `C-46.xml` (`pit-date: 2026-07-18`, sha256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`).
- **Statement hash:** `stmt-18be3d27` (registry `verifications[0].statementHash` and claim issue #1409; published block brief lists `stmt-2da59a0f`).
- **Raw verdict file:** [`verifications/cc-recognizances-default-enforcement/google-gemini-2026-12-21.json`](google-gemini-2026-12-21.json)

## Scope

- **Rules judged:** 23 (all rules across ss. 770–773)
- **Fields judged:** 184 (23 rules × 8 fields: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`)
- **Applicability preflight:** Live provisions in Part XXV; in-force start dates `2019-12-18` (ss. 770, 771) and `2003-01-01` (ss. 772, 773). No repealed placeholders.

## Mechanical layers

- `python3 tools/check_golden.py --committed-only`: PASS
- `python3 tools/check_counts.py`: PASS
- `python3 tools/rules_cc-recognizances-default-enforcement.py`: PASS (23 rules, 1 resolved edge, 0 unencoded, 2 defLinks, 39 prose conditions, 1 combination, 10 golden theorems; all quote, override-words, and section checks pass)
- `lake env lean CaLaw/Rules/RecognizancesDefaultEnforcement.lean`: PASS (exit 0)
- `grep -rnE '\b(sorry|native_decide)\b' CaLaw/ Rules/`: NONE FOUND
- `python3 tools/accounting.py`: 23 rules, 1 raw T1 false positive (`CC-770-1`: `"subject to an undertaking, release order or recognizance"` is ordinary English, not a statutory override; explicitly documented in `docs/rules-blocks.json`)
- `python3 tools/comparators.py`: 0 formula rules, 0 unaccounted items (`not-applicable`)
- `boundary` / `properties`: `not-applicable` (0 typed formulas)

## Findings

- **Verdict totals:** 182 `ok`, 0 `wrong`, 0 `missing`, 2 `contestable`
- **Defects by field and class:**
  - `CC-771-4-NO-WRIT` / `statement` (`contestable`): anchored to `"no writ of fieri facias may be issued"` (FR: `"il n’est pas délivré de bref de saisie-exécution"`). The rule narrows the bar to `"against the forfeiture debtor who made the deposit"`, whereas neither EN nor FR expressly appends `"against that person"`.
  - `CC-771-3.1-ISSUE` / `conditions` (`contestable`): mirrors the same individualized-depositor reading in `conditions[1]` (`"The proposed writ is not barred by subsection 771(4) for the person who deposited money."`).
- **Gap calls:**
  - `CC-771-1-a`: Resolution of EN-only `"or counsel's behalf"` wording vs FR `"en son nom"` (already reserved by the rule).
  - `CC-772-2`: Specific civil execution tariff amounts live in provincial Superior Court civil tariffs outside the Criminal Code XML.
- **Escalations:**
  - 1 escalation on s. 771(4) / s. 771(3.1) multi-debtor writ bar (individualized/purposive reading vs literal unqualified wording).
- **Notable observations (no defect):**
  - `CC-770-3`: minor bilingual nuance between EN `"is evidence"` and FR `"constitue la preuve"` (neither says conclusive proof; rule accurately uses `"has evidentiary effect"`).
  - `CC-771-1-b` and `CC-773-2`: day counts (`10 days`, `seven clear days`) live in prose `statement` rather than `amounts`, consistent with the repo's prose-rule convention.
  - `CC-772-2`: Crown entitlement uses `kind: permission`, the closest fit in the 9-kind enum.
- **Corporate/securities intersections:** None directly; s. 771(3.1) references where a principal or surety `"carries on business"` / `"exerce une activité commerciale"` or has property, and s. 772 incorporates provincial superior-court civil execution procedure.

## Disagreements with prior runs

Compared **after** writing the blind `.json` verdicts against [`second-reading-final.md`](second-reading-final.md) (OpenAI Codex GPT-6, same family as drafter, 2026-12-16):

- **Agreement:** 21/23 rules (182/184 fields), including R1–R4 fixes, the `CC-770-1` T1 accounting false positive, and the `CC-771-1-a` EN-only counsel wording reservation.
- **Disagreements (2 fields, 1 underlying question):**
  - `CC-771-4-NO-WRIT` (`statement`): prior run `Pass`, this run `contestable`.
  - `CC-771-3.1-ISSUE` (`conditions`): prior run `Pass`, this run `contestable`.
  - Prior run's sealed scenario 3 adopted the individualized-depositor reading without flagging that neither EN nor FR expressly contains `"against that person"`.

## Not checked

The French statutory text (`fra/lois/C-46.xml`) **was checked** in full across all 23 rules. From the fixed 5-item menu, the remaining unchecked items are:

- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`

## Bottom line

Sound encoding overall: 182/184 fields `ok`, zero `wrong` or `missing` verdicts, all mechanical layers clean (save the documented `CC-770-1` T1 false positive), and bilingual text properly handled including the `CC-771-1-a` reservation. Two `contestable` fields on the single multi-debtor s. 771(4) / s. 771(3.1) writ-bar question are escalated for Layer 6 adjudication.
