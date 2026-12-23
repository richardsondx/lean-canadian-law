# Cross-family verification: `cc-summary-appeal-transcript`

- **Block:** `cc-summary-appeal-transcript` (`Summary appeal transcript and hearing`)
- **Act & scope:** Criminal Code (`C-46`), Part XXVII, ss. 829–838
- **Statement hash:** `stmt-4860c964` (from claim issue #1633)
- **Layer:** `cross-family-judge` (Layer 4)
- **Model family and version:** Google Gemini (Gemini Helium Medium), with isolated blind bilingual subagent review on 5 nuanced rules
- **Same family as drafter?** No — `docs/rules-blocks.json` on `main` records `OpenAI Codex (GPT-6 Luna)` as drafting agent and reviewer of record (`verifications[0].who` and `verifications[0].model`)
- **Date:** 2026-12-21
- **Source version:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; `eng/acts/C-46.xml` (`acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`) and `fra/lois/C-46.xml` (`b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`), `pit-date` 2026-07-18 / `lastAmendedDate` 2026-07-18 / `current-date` 2026-07-21
- **Raw verdicts:** [`google-gemini-2026-12-21.json`](google-gemini-2026-12-21.json)

## Scope

- **Rules judged:** 24 of 24 (`CC-829-1-APPEAL-COURT` through `CC-838-EXTEND-TIME`)
- **Fields judged:** 192 of 192 (24 × 8: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`)
- **Blindness:** Judged directly against `results/cc-summary-appeal-transcript-rules.json`, official EN/FR `C-46.xml`, and `docs/rule-shape.md`. Prior verdict files in `verifications/cc-summary-appeal-transcript/` were not read until after `google-gemini-2026-12-21.json` was written.

## Mechanical layers

- **Block checker (`tools/rules_cc-summary-appeal-transcript.py --check`):** Passed — 24 rules (`applicationGate`: 2, `definition`: 3, `duty`: 5, `exemption`: 1, `permission`: 4, `power`: 8, `prohibition`: 1); 6 edges (3 resolved); 36 definition links; 37 prose conditions; 25 golden theorems.
- **Golden (`tools/check_golden.py --committed-only`):** `GOLDEN CHECK PASSED (committed-only)`
- **Counts (`tools/check_counts.py`):** `COUNTS CHECK PASSED`
- **Accounting (`tools/accounting.py`, EN):** 24 rules, 1 flagged item — `CC-831-INCORPORATED-PROCEDURE [defLinks/D1]` (`appeal court`), confirmed whole-section false positive because `appeal court` appears only in the second clause of s. 831 (`CC-831-EXPEDITE-CUSTODY-APPEAL`, which links `CC-829-1-APPEAL-COURT`).
- **Comparators / boundary / properties:** `not-applicable` (no typed formulas).
- **Lean slice check (`lake env lean CaLaw/Rules/CcSummaryAppealTranscript.lean`):** Passed (exit 0).
- **`sorry` / `native_decide` check:** Clean.

## Verdict tally

- **ok:** 190
- **wrong:** 0
- **missing:** 0
- **contestable:** 2
  1. `CC-829-2-APPEAL-COURT-NUNAVUT` / `statement` (`bilingual-omission`): Properly reserves EN `"verdict"` vs FR `"verdict d’acquittement"`, but omits the second EN/FR divergence between EN `"other final order or determination"` and FR `"autre ordonnance ou décision passée en force de chose jugée"` (*res judicata* finality, contrasting with s. 830(1) FR `"définitive"` and s. 830(3) FR `"finale"`).
  2. `CC-830-2-AGREED-FACTS` / `actor` (`bilingual-asymmetry`, minor): Lists `"the appellant"` (EN-only phrasing), whereas FR reads `"les parties ne déposent par écrit un exposé conjoint des faits"`. Already mitigated by the reservation in `statement` and `conditions`.

Additional non-blocking notes:
- `CC-831-EXPEDITE-CUSTODY-APPEAL`: EN specifies `"a reasonable opportunity to be heard"`, while FR says `"la possibilité de se faire entendre"` (omitting `"raisonnable"`).
- `CC-833-NO-WRIT`: Historical drafting nuance between EN `"remove"` and FR `"révoquer"`.
- `CC-836-ABANDON-SUPERIOR-COURT-APPEAL`: `overrides[0].target` string adds `"of"` (`"all of the person’s rights..."` vs statutory `"all the person’s rights..."`); `words` is verbatim.
- **Steering note:** Federal Criminal Code Part XXVII summary appeal procedure; no direct corporate tax, dividend, securities, GST/HST, BIA insolvency, CBCA, or provincial Securities Act intersections in ss. 829–838.

## Disagreements with prior runs

Prior OpenAI Codex runs (`second-reading-final.md` and `steward-scope-corrective-reread.md`) cleared all reviewed fields with no sustained defects. This cross-family run agrees there are 0 `wrong` and 0 `missing` fields, and adds two `contestable` disagreements:
1. `CC-829-2-APPEAL-COURT-NUNAVUT` (`statement`): `contestable` vs prior `ok` (unnoted `"passée en force de chose jugée"` divergence).
2. `CC-830-2-AGREED-FACTS` (`actor`): `contestable` (minor) vs prior `ok` (EN-only actor label).

## Not checked

- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`
- *French version note:* Enacted French text of ss. 829–838 (`fra/lois/C-46.xml`, `pit-date` 2026-07-18) was read and compared under *R. v. Daoust*; French judicial usage and provincial/territorial court rules in French were not checked.

## Bottom line

**Clean with 2 contestable bilingual notes (0 `wrong`, 0 `missing`).** Ready for cross-family verification record; a separate follow-up fix PR can optionally record the `"passée en force de chose jugée"` reservation on `CC-829-2-APPEAL-COURT-NUNAVUT` and clarify the FR joint-filing actor note on `CC-830-2-AGREED-FACTS`.
