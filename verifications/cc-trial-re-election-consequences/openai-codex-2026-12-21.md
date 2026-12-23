# Verification summary: `cc-trial-re-election-consequences`

- **Block:** `cc-trial-re-election-consequences` (`Trial re-election consequences`)
- **Act / Scope:** Criminal Code (C-46), Part XIX ss. 563, 563.1, 564 (repealed), and 565
- **Layer:** `second-reading` (`docs/rules-blocks.json` on `main` does not record the drafter's model family as a drafter field; only holder `djennings016` and a prior OpenAI Codex GPT-6 `second-reading` entry appear)
- **Reviewer of record:** OpenAI Codex independent lawyer agent (`GPT-6`)
- **Date:** 2026-12-21
- **Statement hash:** `stmt-4fa0e5e3`
- **Source version:** Justice Canada C-46 EN/FR, `855cdfc65207a6906c414e09a77d7f93267c5356`, point-in-time `2026-07-18`, current to `2026-07-21`
  - EN `eng/acts/C-46.xml` SHA-256: `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`
  - FR `fra/lois/C-46.xml` SHA-256: `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`
- **Rules export:** `results/cc-trial-re-election-consequences-rules.json` (SHA-256 `3c4793ccf21269f0344f4b717bef05033726d1fdd00f4298fe29b6c8dc12645e`)
- **Raw verdicts:** [openai-codex-2026-12-21.json](openai-codex-2026-12-21.json) (SHA-256 `27073e4d1d8f8481b179a3278a2ba77a3fecb587ee9f549d1eb47978c0cb7dcf`)

## Scope and aggregate counts

- **Rules judged:** 12 (all rules in `results/cc-trial-re-election-consequences-rules.json`)
- **Fields judged:** 96 (`12 x 8`: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`)
- **Verdicts:** 95 `ok`, 1 `missing`, 0 `wrong`, 0 `contestable`
- **Defects by field and class:** `defLinks:missing` x1 (error pattern 18 class)
- **Gap calls:** 5 (see below)
- **Escalations:** 0

## Applicability preflight

- `s. 563`: `inforce-start-date="2003-01-01"`, `lastAmendedDate="2019-09-19"` (`2019, c. 25, s. 258`)
- `s. 563.1`: `inforce-start-date="2004-06-01"`, `lastAmendedDate="2019-09-19"` (`2019, c. 25, s. 259`)
- `s. 564`: Repealed (`[Repealed, R.S., 1985, c. 27 (1st Supp.), s. 110]`) — tombstone; supplies no operative rule
- `s. 565`: `inforce-start-date="2008-05-29"`, `lastAmendedDate="2019-12-18"` (`2019, c. 25, s. 260`); `s. 565(1.1)` repealed (`2019, c. 25, s. 260`)

## Mechanical checks

- `python3 tools/check_golden.py --committed-only`: PASSED (0 faults)
- `python3 tools/check_counts.py`: PASSED
- `python3 tools/rules_cc-trial-re-election-consequences.py --check`: PASSED (`12 rules; 7 override edges; paired source, quote and definition checks pass`)
- `python3 tools/accounting.py --rules results/cc-trial-re-election-consequences-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml`: 1 unaccounted item — `CC-565-2-reelect [overrides/T1] trigger 'deemed'` (known rule-splitting false positive: `s. 565(2)` is split into three rules, and both deemings are carried verbatim on sibling rules `CC-565-2-deem` and `CC-565-2-deem-inquiry`).
- `python3 tools/comparators.py --rules results/cc-trial-re-election-consequences-rules.json --xml-en src-data/laws-lois-xml/eng/acts/C-46.xml --xml-fr src-data/laws-lois-xml/fra/lois/C-46.xml`: `0 formula rules, 0 unaccounted items`.
- `grep -rnE '\b(sorry|native_decide)\b' CaLaw Rules`: CLEAN.
- `lake env lean CaLaw/Rules/CcTrialReElectionConsequences.lean`: PASSED via the LeanLawBar shim (exit 0).

## Findings

1. **`CC-565-3-transmit` — `defLinks`: `missing` (Pattern 18 class)**
   - Quoted anchor: `"any indictment, appearance notice, undertaking or release order given by or issued to the accused, any summons or warrant issued under section 578"`
   - The rule links `CC-2-CLERK` and `CC-2-IND`, but omits `CC-2-RELEASE-ORDER` (already encoded in `results/cc-summary-appeal-procedure-rules.json`, outside this block's `dependsOn`) and does not link or name the Criminal Code s. 2 defined terms `"appearance notice"`, `"undertaking"`, and `"summons"` (not yet encoded in the repo).

### Gap calls (5)

- `CC-563.1-1-a`, `CC-563.1-1-b`, `CC-565-1`, `CC-565-2-reelect`: Part XIX definition of `"judge"` (`CC-552-JUDGE`, Criminal Code s. 552) is encoded in `results/cc-trial-jurisdiction-rules.json`, which is outside this block's `dependsOn`.
- `CC-565-3-transmit`: Criminal Code s. 2 definitions of `"appearance notice"`, `"undertaking"`, and `"summons"` are not yet encoded in the repository; `"release order"` (`CC-2-RELEASE-ORDER`) is encoded outside this block's `dependsOn`.

## Bilingual pass (*R. v. Daoust*)

The official French text (`src-data/laws-lois-xml/fra/lois/C-46.xml`) was read alongside the English text for all 12 rules:
- `s. 563` / `563.1`: versions agree (FR uses `"choisit"` / `"choix"` where EN uses `"re-elects"` / `"re-election"`, anchored by marginal note and s. 561/561.1 cross-reference).
- `s. 565(1)`: versions agree (EN `(b)` `"when put to an election under section 536 or 536.1"` vs. FR `(b)` `"en vertu des articles 536 ou 536.1"`).
- `s. 565(2)`: versions agree, and FR explicitly confirms the scope split (`"s'il avait droit de faire une telle demande"` sits directly on the non-request deeming clause, not the jury-election deeming).
- `s. 565(3)`: versions agree; `statement` already notes EN `"given by or issued to the accused"` vs. FR `"visant le prévenu"`.
- `s. 565(4)`: versions agree; `statement` already notes FR omits repeating the subsection (3) reference.

## Comparison against prior runs

- Prior recorded run on `main`: `steward-corrective-reread.md` (Separate OpenAI Codex GPT-6 Steward reader, `2026-12-18`, `second-reading`, disposition: clear).
- **Disagreement:** `CC-565-3-transmit`, field `defLinks`: this run marks `missing` (`CC-2-RELEASE-ORDER` encoded outside `dependsOn`, plus unencoded s. 2 terms `"appearance notice"`, `"undertaking"`, `"summons"`), whereas the prior Steward reread cleared all fields.
- **Agreement:** Both runs identify the single `accounting.py` flag on `CC-565-2-reelect` as a rule-splitting false positive on shared `s. 565(2)` text.

## Not checked

- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`

(The bilingual pass checked the French version against the pinned `fra/lois/C-46.xml`; the fixed menu is retained in `notChecked` for schema completeness, with French coverage stated above.)
