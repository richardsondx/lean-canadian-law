# Verification Summary: `cc-nunavut-court-of-justice` (`Nunavut Court of Justice`)

- **Block:** `cc-nunavut-court-of-justice` (`Criminal Code (C-46)`, Part XIX.1 §§ 573, 573.1 and 573.2)
- **Statement hash:** `stmt-2549595d`
- **Layer:** `second-reading` (`upstream/main` `docs/rules-blocks.json` records `holder: "chorlacher"` and a Steward reader verification, but does not record the drafter's model family; therefore filed as `second-reading` rather than `cross-family-judge`)
- **Agent role:** Independent lawyer agent (second-reading), bilingual source-first
- **Model family and version:** Google Gemini (Gemini Helium Medium)
- **Date:** 2026-12-21
- **Source version:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; Criminal Code C-46 English and French; point-in-time `2026-07-18`, XML current-date `2026-07-21`; EN SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`; FR SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`
- **Raw verdicts:** [`google-gemini-helium-medium-2026-12-21.json`](google-gemini-helium-medium-2026-12-21.json) (SHA-256 `cf61912da1b478ffdb1daf03a51ea366a7ae317c9356add1422de21848bdd3d4`)

## Scope

- **Rules judged:** 37 of 37 (`CC-573-1` through `CC-573.2-3`)
- **Fields judged:** 296 of 296 (37 × 8: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`)
- **Bilingual pass:** Completed against official EN and FR `C-46.xml` for all 37 rules.

## Mechanical Checks (Layers 0–2)

- **Block checker (`tools/rules_cc-nunavut-court-of-justice.py check`):** `37 rules ({'applicationGate': 20, 'definition': 1, 'duty': 1, 'permission': 3, 'power': 10, 'prohibition': 1, 'saving': 1}); 5 override edges (3 resolved inside the block, 2 marked unencoded); 14 definition links; 0 formulas; 5 combinations; 13 golden cases; 75 prose conditions; all quote, override-words and section checks pass`
- **Slice Lean check (`lake env lean CaLaw/Rules/CcNunavutCourtOfJustice.lean`):** `EXIT=0`
- **`sorry` / `native_decide` grep (`CaLaw/`, `Rules/`):** CLEAN (0 matches)
- **Golden check (`tools/check_golden.py --committed-only`):** PASSED
- **Counts check (`tools/check_counts.py`):** PASSED
- **Accounting (`tools/accounting.py`):** 4 known T1 false-positive flags for `"in the absence of"` (evidentiary ground, not override edge) on `CC-573.1-3` (twice), `CC-573.1-3-B-II`, and `CC-573.1-3-F-II`, already documented in `docs/rules-blocks.json`.
- **Comparators / boundary / properties:** `not-applicable` (0 typed formulas).

## Verdict Totals

- `ok`: 290
- `wrong`: 0
- `missing`: 0
- `contestable`: 6

### Defects / Contestable Calls by Field and Class

- **`statement` (`contestable` × 1):**
  - `CC-573.1-1` (`573.1(1)(d)`): silently adopts EN `"publication or broadcasting of information"` without noting the materially broader FR text `"communication de renseignements"`, unlike the block's own bilingual reservations in `CC-573.1-3-B-II`, `CC-573.1-3-F-II`, and `CC-573.1-4-F`. (Secondary bilingual note: `573.1(1)(f)` FR `"de biens au titre d’un mandat ou d’une ordonnance"` omits `"seized"`/`"saisis"`.)
- **`defLinks` (`contestable` × 5):**
  - `CC-573-1`: omits s. 2 defined term `"court of criminal jurisdiction"` (named as a gap in `definition-closure.md`, not linked in the rule record). Note: `"judge"` is not defined in s. 2 of C-46.
  - `CC-573.1-1`, `CC-573.1-7`, `CC-573.2-1`, `CC-573.2-2`: link `CC-2-COURT-OF-APPEAL`, whose s. 2 text is `"means, in all provinces, the Court of Appeal"` (`"Dans chaque province, la Cour d’appel"`), whereas Part XIX.1 expressly names `"the Court of Appeal of Nunavut"` (a territory). Compare s. 2 `"superior court of criminal jurisdiction"`, which explicitly lists Nunavut separately. Note also that the block's earlier `definition-closure.md` explicitly stated `"court of appeal" is not linked, because its text is framed for the provinces`.

### Minor Non-Defect Notes

- `CC-573.1-3-B-II` and `CC-573.1-3-F-II`: explicit bilingual reservations accurately preserve both EN and FR tests; minor definite-article wording (`"the statutory requirement"` vs statutory `"a statutory requirement"` / `"une exigence législative"`).
- `CC-573.1-4-F`: `statement` explicitly records both EN/FR divergences (`"no substantial wrong"` vs `"no harm"`; `"determined"` vs `"examined"`). `conditions[1]` uses EN `"determined"` without repeating FR `"examined"`, covered by the general reservation sentence immediately following.
- `CC-573.1-3-E-II`: FR `"n’avait pas compétence"` is routine statutory brevity compared to EN `"did not have jurisdiction to try the offence"`; EN supplies the shared specific meaning.

## Comparison Against Prior Runs

Read after writing this run's raw verdicts:

- Prior Steward corrective reread (`verifications/cc-nunavut-court-of-justice/steward-corrective-reread.md`, OpenAI Codex GPT-6 Steward reader, `2026-12-18`) reported disposition **clear** for the corrected legal content.
- **Disagreements:**
  1. `CC-573.1-1`, `CC-573.1-7`, `CC-573.2-1`, `CC-573.2-2` (`defLinks`): This run flags `CC-2-COURT-OF-APPEAL` as `contestable` (scope mismatch/surplus link vs s. 2 `"in all provinces"`), whereas the prior reread reported clear (and `definition-closure.md` itself originally stated it was not linked).
  2. `CC-573.1-1` (`statement`): This run flags the unnoted EN/FR divergence on `573.1(1)(d)` (`"publication or broadcasting of information"` vs `"communication de renseignements"`) as `contestable`, whereas the prior reread reported clear.
  3. `CC-573-1` (`defLinks`): This run flags the omitted s. 2 term `"court of criminal jurisdiction"` as `contestable` (gap call matching `definition-closure.md`).
- **Earlier runs' not-checked items covered here:** None of the prior run's case-specific bilingual reconciliation or local-deadline items can be settled from statutory text alone; this run independently verified the EN/FR XML text of ss. 573, 573.1, and 573.2.

## Not Checked

From the fixed 5-item menu in `docs/lawyer-agent.md` (with `French version` checked for all 37 rules):

- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`

## Bottom Line

No `wrong` or `missing` field verdicts found across 296 fields. The core rule structure, override edges (5 total: 3 encoded, 2 unencoded), Charter preliminary-inquiry gate, `s. 573.1(3)`/`(4)` thresholds, `s. 573.1(3)(b)(ii)`/`(f)(ii)`/`(4)(f)` bilingual reservations, and `s. 573.2(2)` causal detention saving accurately match the pinned EN/FR `C-46.xml`. Six `contestable` items are recorded for follow-up: `CC-2-COURT-OF-APPEAL` territorial scope linkage on four rules, unnoted EN/FR divergence on `s. 573.1(1)(d)` in `CC-573.1-1`, and the unencoded s. 2 `"court of criminal jurisdiction"` definition gap on `CC-573-1`.
