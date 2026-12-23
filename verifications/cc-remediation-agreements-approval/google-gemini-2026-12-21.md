# Cross-family judge run — cc-remediation-agreements-approval

- **Block:** `cc-remediation-agreements-approval` (`Remediation agreements approval`)
- **Act:** Criminal Code (C-46), Part XXII.1, ss. 715.34–715.37 (36 rules) plus 6 closure rules at s. 715.3
- **Layer:** `cross-family-judge` (Layer 4)
- **Reviewer of record:** independent cross-family lawyer agent; model family and version: `Google Gemini` (Gemini Helium Medium runner, with isolated second-reading escalation on `CC-715-34-2` and `CC-715-37-5`); date: `2026-12-21`
- **Same family as the drafter?** No — `docs/rules-blocks.json` on `main` records the drafter as `OpenAI Codex, gpt-6-luna`.
- **Source version:** Justice Canada Criminal Code `C-46`, `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; point-in-time `2026-07-18`; current-date `2026-07-21`; EN SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`; FR SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`.
- **Statement hash:** `stmt-bb984339` in `docs/rules-blocks.json` on `main` (claim issue `#1357`). Note: `https://law.nshipyard.com/b/cc-remediation-agreements-approval/agent.txt` lists `stmt-990d46ce`.
- **Applicable interval:** `[2018-09-19, open)` per C-46 XML `lims:inforce-start-date` (`2018, c. 12, s. 404`); `s. 715.34` last amended `2019-06-21` (`2019, c. 29, s. 121(F)`).
- **Raw verdicts:** [`google-gemini-2026-12-21.json`](google-gemini-2026-12-21.json)

## Scope

- **Rules judged:** 42 (36 in registry scope `ss. 715.34`–`715.37` and 6 closure rules at `s. 715.3`).
- **Fields judged:** 336 (42 rules × 8 standard fields: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`), blind to prior raw verdicts during judging.

## Mechanical Layers (Layers 0–2)

- Block checker (`tools/rules_cc-remediation-agreements-approval.py --check`): `42 rules (8 local definitions), 8 override edges (3 resolved in-slice), 1 rules with amounts, 0 typed formulas, 16 prose conditions, 5 golden cases` — all quote, override-words, section, definition-link, and golden-shape checks pass.
- Golden corpus (`tools/check_golden.py --committed-only`): `GOLDEN CHECK PASSED (committed-only)`.
- Counts (`tools/check_counts.py`): `COUNTS CHECK PASSED`.
- Accounting (`tools/accounting.py --rules results/cc-remediation-agreements-approval-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml`): `accounting: 42 rules, 0 unaccounted items`.
- Comparator accounting, boundary suite, combination properties: `not-applicable` (0 typed formulas).
- `sorry` / `native_decide` grep across `CaLaw/` and `Rules/`: clean.
- `lake env lean CaLaw/Rules/CcRemediationAgreementsApproval.lean`: exit 0.

## Verdict Summary

- **Counts across 336 fields:** `331 ok`, `3 wrong`, `0 missing`, `2 contestable`.
- **Defects by field and class:**
  - `statement` wrong × 2 (`CC-715-34-2`, `CC-715-37-5`)
  - `conditions` wrong × 1 (`CC-715-34-2`)
  - `statement` contestable × 2 (`CC-715-34-1-E`, `CC-715-34-3-C`)

### Key Findings

1. **`CC-715-34-2` — `statement` & `conditions`: `wrong` (bilingual inversion / *R. v. Daoust*):**
   The rule places `"The agreement is approved by the court"` as a prerequisite of the *main inadmissibility prohibition* (`conditions[0]`, and `"as a result of an agreement approved by the court is not admissible against it, except..."` in `statement`). The French text resolves the English trailing-clause ambiguity unambiguously: `"sauf dans le cas où l’accord est approuvé par le tribunal et que ces aveux ou déclarations font partie d’une déclaration visée par les alinéas (1)a) ou b)."` Court approval conditions **only the paras. (1)(a)/(b) exception**, not the underlying inadmissibility protection. Also escalated formally.
2. **`CC-715-37-5` — `statement`: `wrong` (Error Pattern 26, truncated cross-reference):**
   `statement` says `"30% of a penalty under paragraph (1)(f)"`, omitting `715.34`. Inside `s. 715.37`, unqualified `paragraph (1)(f)` refers to nonexistent `s. 715.37(1)(f)`. Both EN (`"paragraph 715.34(1)(f)"`) and FR (`"l’alinéa 715.34(1)f)"`) specify `715.34(1)(f)`.
3. **`CC-715-34-1-E` — `statement`: `contestable` (precision loss):**
   Omits `"paragraph 4(1)(b.2)"` of the `Seized Property Management Act` and generalizes `"Her Majesty in right of Canada"` / `"Her Majesty in right of a province"` to `"Canada"` / `"a province"`.
4. **`CC-715-34-3-C` — `statement`: `contestable` (compression):**
   Omits `"to the prosecutor"` (report recipient) and the scope of monitored obligations (`"with the obligation referred to in paragraph (a), or any other obligation in the agreement identified by the prosecutor"`).
5. **`CC-715-37-9` — escalated bilingual divergence (rule itself is `ok`):**
   EN `"is suspended"` vs FR `"est interrompu"` (marginal note `"Interruption de la prescription"`). The encoding properly records the divergence without asserting equivalence; escalated for Layer 6 adjudication.

## Disagreements with Prior Runs

Compared against the prior same-family blind second reading (`OpenAI Codex, gpt-6-luna`, `2026-12-16`, `verifications/cc-remediation-agreements-approval/blind-second-reading.{md,json}`), which ended with `0 not sustained` across all fields:

- `CC-715-34-2` (`statement`, `conditions`): **wrong** here vs sustained in prior run.
- `CC-715-37-5` (`statement`): **wrong** here vs sustained in prior run.
- `CC-715-34-1-E` (`statement`): **contestable** here vs sustained in prior run.
- `CC-715-34-3-C` (`statement`): **contestable** here vs sustained in prior run.

## Cross-Statute Notes

- **Income Tax Act (I-3.3):** `s. 715.34(1)(n)` mandates an obligation not to deduct, for income tax purposes, the costs of reparations/other measures referred to in para. `(g)` or other agreement fulfilment costs.
- **CBCA / Provincial Securities Acts:** No express intersection in `ss. 715.3` or `715.34`–`715.37`.

## Not Checked

Fixed 5-item menu evaluated (`French version` was **checked** against `src-data/laws-lois-xml/fra/lois/C-46.xml`):

- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`

## Bottom Line

Layer 4 cross-family judging finds **2 genuine defects (`wrong`) requiring fixes in a separate PR** (`CC-715-34-2` `statement`/`conditions`, `CC-715-37-5` `statement`), **2 minor `contestable` precision/compression flags** (`CC-715-34-1-E`, `CC-715-34-3-C`), and **2 bilingual escalations** (`CC-715-34-2`, `CC-715-37-9`). No rules, generated files, or prior verification records were modified.
