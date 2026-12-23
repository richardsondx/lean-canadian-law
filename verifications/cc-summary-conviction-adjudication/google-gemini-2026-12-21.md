# Independent Verification: `cc-summary-conviction-adjudication` (Google Gemini)

- **Block:** `cc-summary-conviction-adjudication` (`Summary conviction adjudication`, Criminal Code, C-46, Part XXVII, ss. 804–809)
- **Claim Issue:** #1558 (`statementHash`: `stmt-f38e170c`)
- **Layer:** `second-reading` (`docs/rules-blocks.json` on `upstream/main` does not record the drafter's model family; only a prior `second-reading` by OpenAI Codex family is recorded)
- **Model family & version:** Google Gemini (`Gemini Helium (Medium)`)
- **Date:** 2026-12-21
- **Source version:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356` (`lims:pit-date=2026-07-18`, `lims:current-date=2026-07-21`)
  - EN XML: `src-data/laws-lois-xml/eng/acts/C-46.xml` (SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`)
  - FR XML: `src-data/laws-lois-xml/fra/lois/C-46.xml` (SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`)
  - Rules export: `results/cc-summary-conviction-adjudication-rules.json` (SHA-256 `c39c40bf591e29270c780e7f305257cd4db9c7bae84b3a0c4fc87a28b1311286`)
- **Raw verdicts:** [`google-gemini-2026-12-21.json`](google-gemini-2026-12-21.json)

## Scope

Judged all **17 rules** (136 fields: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`) plus repeal marker **s. 805**, blind to prior runs' reasoning until all verdicts were formed. Checked every rule against both official English and French statutory texts at the pinned consolidation and verified referenced `defLinks` against `s. 2` (`clerk of the court`, `every one, person and owner`) and `s. 785` (`informant`, `information`, `order`, `prosecutor`, `summary conviction court`).

- Rules: 17 (`duty`: 7, `power`: 3, `prohibition`: 2, `penalty`: 2, `definition`: 2, `applicationGate`: 1)
- Override edges: 1 total (0 encoded target, 1 `deeming` edge with `targetEncoded = false` on `CC-809-3-DEEMING`)
- Definition links: 37
- Prose conditions: 32
- Typed formulas: 0 (`comparators`, `boundary`, `properties`: `not-applicable`)

## Mechanical Checks

- `python3 tools/check_golden.py --committed-only`: **PASSED**
- `python3 tools/check_counts.py`: **PASSED**
- `lake env lean CaLaw/Rules/CcSummaryConvictionAdjudication.lean`: **PASSED** (clean exit 0)
- `grep` for `sorry` / `native_decide` in `CaLaw/Rules/CcSummaryConvictionAdjudication.lean`: **CLEAN** (0 matches)
- `python3 tools/accounting.py --rules results/cc-summary-conviction-adjudication-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml`: 17 rules, 3 flagged items — all independently confirmed as known false positives:
  1. `CC-807-CAP [defLinks/D1]` (`costs` -> `CC-809-5`): **false positive** — s. 809(5) defines `costs` only `"In this section"` / `"Au présent article"` (s. 809).
  2. `CC-807-RESIDUE [defLinks/D1]` (`costs` -> `CC-809-5`): **false positive** — same s. 809-only statutory scope.
  3. `CC-809-3-DEFAULT [overrides/T1]` (`deemed`): **false positive** — the deeming clause is encoded as the `deeming` edge on paired sibling rule `CC-809-3-DEEMING`.

## Defect Counts by Field and Class

| Field | Wrong | Missing | Contestable |
|---|---:|---:|---:|
| kind | 0 | 0 | 0 |
| actor | 0 | 0 | 0 |
| statement | 0 | 0 | 0 |
| conditions | 0 | 0 | 0 |
| amounts | 0 | 0 | 0 |
| formula | 0 | 0 | 0 |
| overrides | 0 | 0 | 0 |
| defLinks | 0 | 0 | 0 |

## Bilingual Notes (*R. v. Daoust*)

- **s. 806(1) (`CC-806-1-MINUTE`):** FR expressly states `"dresse, sans frais, un procès-verbal"` (`without charge`); EN omits `"without charge"`. `statement` properly records the FR specificity.
- **s. 809(3) (`CC-809-3-DEFAULT`):** EN `"is, in default of payment, liable to serve"` and FR `"faute de paiement, peut être mis dans l’obligation de purger"` agree in conveying legal liability to serve the imposed default term.
- All other provisions (ss. 804, 805 repealed, 806(2)–(3), 807, 808(1)–(2), 809(1)–(2), 809(3) deeming, 809(4)–(5)) agree across both languages.

## Disagreements with Prior Runs

**None.** After finalizing all 17 verdicts independently, comparison with `second-reading-final.md` (OpenAI Codex family, 2026-12-17) shows full agreement on all 17 rules, the s. 805 repeal marker, and all three English accounting false positives.

## Not Checked

Drawn from the fixed 5-item menu (`French version`, `case law`, `guidance divergence`, `provisions outside the closure`, `versions after the pinned date`):

- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`

(`French version` was checked directly against `src-data/laws-lois-xml/fra/lois/C-46.xml` at the pinned consolidation.)

## Bottom Line

**PASS (0 defects across 17 rules / 136 fields).** The encoded rules accurately reflect Criminal Code Part XXVII, ss. 804–809 (with s. 805 properly retained as a repeal marker) at the pinned July 18, 2026 consolidation in both official languages. No intersections with CBCA or provincial Securities Acts occur in this Criminal Code procedural adjudication block.
