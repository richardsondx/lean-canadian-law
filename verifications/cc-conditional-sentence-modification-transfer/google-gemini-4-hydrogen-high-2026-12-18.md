# Cross-family verification · `cc-conditional-sentence-modification-transfer`

- **Block:** `cc-conditional-sentence-modification-transfer` (Conditional sentence modification and transfer, Criminal Code ss. 742.4–742.5)
- **Claim issue:** `#1455` (retained split from `#1451`)
- **Statement hash:** `stmt-23e7dc39` (block brief / computed child hash; registry notes also cite `stmt-eaea42af` from retained split `#1451`)
- **Layer:** `cross-family-judge` (Layer 4; prior verification on `main` records drafter as `OpenAI Codex GPT-6 family`, which differs from `Google Gemini`)
- **Model family and version:** Google Gemini (`Gemini 4 Hydrogen High` runner; borderline calls escalated to an isolated `Gemini Orchestrator Neon` subagent), blind to earlier runs' raw verdicts until ours were written
- **Date:** `2026-12-18`
- **Source version:** `Criminal Code` (`C-46`), Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`, EN/FR point-in-time `2026-07-18`, XML current-date `2026-07-21`; EN SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`; FR SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`. Supporting `Interpretation Act` (`I-21`, pit-date `2024-11-27`, current-date `2025-07-24`).
- **Scope:** All `17` of `17` rules across `C-46` ss. `742.4` and `742.5`, all `8` fields per rule (`136` field verdicts), full bilingual EN/FR pass, and scope completeness check.

## Applicability preflight & mechanical checks

- **Applicability preflight:** `C-46` ss. `742.4` and `742.5` both carry `lims:inforce-start-date="2003-01-01"` and `lims:lastAmendedDate="2003-01-01"` (`1995, c. 22, s. 6; 1999, c. 5, ss. 39–40`) in both EN and FR XML (`in-force="yes"`). No prospective or non-in-force schedule entries exist for `742.4` or `742.5`. Applicable interval: `[2003-01-01, 2026-07-18]`.
- **Mechanical layers (all passing):**
  - `python3 tools/rules_cc-conditional-sentence-modification-transfer.py` -> exit `0`: `17 rules {'applicationGate': 4, 'definition': 1, 'duty': 5, 'permission': 2, 'power': 5}; 3 edges with 1 internal; 43 definition links; 21 prose conditions; 3 combination theorems, 9 Lean golden checks` / `all bilingual deadlines, quote, override-words and section checks pass`
  - `"$LEANLAWBAR_LAKE_SHIM" env lean CaLaw/Rules/CcConditionalSentenceModificationTransfer.lean` -> exit `0`
  - `python3 tools/check_golden.py --committed-only` -> exit `0` (`GOLDEN CHECK PASSED`)
  - `python3 tools/check_counts.py` -> exit `0` (`COUNTS CHECK PASSED`)
  - `python3 tools/accounting.py --rules results/cc-conditional-sentence-modification-transfer-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml` -> exit `0` (`accounting: 17 rules, 0 unaccounted items`)
  - `python3 tools/comparators.py --rules results/cc-conditional-sentence-modification-transfer-rules.json --xml-en src-data/laws-lois-xml/eng/acts/C-46.xml --xml-fr src-data/laws-lois-xml/fra/lois/C-46.xml` -> exit `0` (`comparator accounting: 0 formula rules, 0 unaccounted items`)
  - `boundary` and `properties`: `not-applicable` (prose-only rules, `formula: null` on all 17 rules)
  - `rg -n "sorry|native_decide" CaLaw/ Rules/` -> empty (exit `0` with `|| true`)
  - `python3 tools/test_law_history.py` -> exit `0` (`Ran 4 tests ... OK`)

## Defect counts by field and class

- **Overall:** `17` rules judged (`6` all `ok`; `11` with findings); `136` fields judged (`113` `ok`, `2` `wrong`, `6` `missing`, `15` `contestable`).
- **By field:**
  - `kind`: `17 ok`
  - `actor`: `14 ok`, `3 contestable` (`CC-742.5-1.1`, `CC-742.5-1.1-a`, `CC-742.5-1.1-b` — `"the court that made the order"` narrows out `s. 742.5(2)` substitute courts)
  - `statement`: `14 ok`, `3 contestable` (`CC-742.5-1.1` omits the neither-trigger / no-consent case; `CC-742.5-1.1-a` and `CC-742.5-1.1-b` omit the EN `"or"` / dual-trigger reservation)
  - `conditions`: `10 ok`, `3 missing`, `4 contestable`
    - `missing` x3: `CC-742.5-1.1` (Patterns 31, 32: background only, omits `(a)`/`(b)` triggers and consent prerequisites), `CC-742.5-1.1-a` & `CC-742.5-1.1-b` (Patterns 28, 31, 65: omit chapeau `742.5(1)` transfer context and consent prerequisite)
    - `contestable` x4: `CC-742.4-2-a` & `CC-742.4-2-b` (omit 7-day window from `conditions` and FR `"suivant la notification"` note), `CC-742.4-4-EFFECT` (`conditions[0]` omits FR `"demande d’audience"` wording inline), `CC-742.5-1-TRANSFER` (`conditions[2]` compresses the hypothetical-jurisdiction test)
  - `amounts`: `17 ok`
  - `formula`: `17 ok`
  - `overrides`: `13 ok`, `1 wrong`, `3 missing`
    - `wrong` x1: `CC-742.5-1.1` (`target` uses prose `"the original court’s transfer power under subsection 742.5(1)"` with `targetEncoded: false` even though `"742.5(1)"` is encoded in this slice; `rule-shape.md` requires the encoded provision designation `"742.5(1)"` with `targetEncoded: true` and disambiguation in `note`; `exception` vs `subjectTo` is a `rule-shape.md`/Pattern 75 vs Pattern 44 tension)
    - `missing` x3: `CC-742.4-5-APPLY` (Patterns 36, 101: `overrides: []` despite `"Subsections (1) and (3) apply"` with `742.4(1)`, `742.4(3)(a)`, `742.4(3)(b)` encoded in the slice), `CC-742.5-1.1-a` & `CC-742.5-1.1-b` (Patterns 36, 48: `overrides: []` omitting inherited `742.5(1.1)` chapeau edge to `"742.5(1)"`)
  - `defLinks`: `11 ok`, `1 wrong`, `5 contestable`
    - `wrong` x1: `CC-742.4-4-NOTICE` (Pattern 19 surplus link to `CC-742-OPTIONAL-CONDITIONS`, which does not appear in `s. 742.4(4)` or in the rule's `statement`/`conditions`)
    - `contestable` x5: `CC-742.4-2-a`, `CC-742.4-2-b`, `CC-742.4-2-HEAR`, `CC-742.4-3-a`, `CC-742.4-4-EFFECT` (transitive `CC-742-OPTIONAL-CONDITIONS` link where the provision refers only to `"the proposed change"`)

## Definition closure & gap calls

- **Encoded closure (`7` definitions):** `CC-742.4-4-EFFECT` (local), `CC-742-CHANGE`, `CC-742-OPTIONAL-CONDITIONS`, `CC-742-SUPERVISOR` (`cc-conditional-sentence-eligibility`), `CC-2-PROSECUTOR` (`cc-appeals-supreme-court`), `CC-2-AG` (`cc-foundations-general`), `CC-716-COURT` (`cc-sentencing-procedure-commencement`).
- **Named gaps (`5`):**
  1. `C-46` s. 2 `"offender"` (and C-46 bilingual mismatch: s. 2 pairs `"offender"` with `"contrevenant"` while ss. `742.4`–`742.5` use `"délinquant"`).
  2. `C-46` s. 2 `"territorial division"` / `"circonscription territoriale"`.
  3. `I-21` s. 35(1) `"province"` (includes Yukon, NWT, Nunavut).
  4. `I-21` ss. 26–28 calendar-day / holiday computation rules (and `C-46` s. 2 `"writing"` / `"écrit"`).
  5. `C-46` s. 2 underlying court/judge definitions referenced by `CC-716-COURT`.

## Escalations

1. **`CC-742.5-1.1` (dual-trigger consent):** EN joins `(a)` and `(b)` with `"or"`, whereas FR uses a colon and repeated restrictive `"qu’avec"` without `"ou"`, creating a genuine two-readings question when both interprovincial transfer and AG-of-Canada-instituted proceedings apply. (`CC-742.5-1.1` flags the reservation; `1.1-a` and `1.1-b` do not.)
2. **`CC-742.4-4-EFFECT` (FR `"demande d’audience"` and `"dans les quatorze jours"`):** EN prevents automatic effect if there is a `"request or order"` and takes effect `"fourteen days after"`, whereas FR names only `"la demande d’audience"` and `"dans les quatorze jours"`. Strongly resolvable to EN under *R. v. Daoust* Step 2 harmony with `s. 742.4(2)(b)`; `CC-742.4-4-EFFECT` already encodes EN and reserves FR.

## Disagreements with prior runs

Prior run on `main`: `verifications/cc-conditional-sentence-modification-transfer/steward-second-reading-final.md` (`OpenAI Codex GPT-6 family`, `second-reading`, `2026-12-17`), which recorded `119/119` fields passing across all `17` rules.

- **Disagreements (`23` field verdicts across `11` rules):**
  - `CC-742.4-5-APPLY` `overrides`: Steward `P` vs Gemini `missing` (Patterns 36 & 101).
  - `CC-742.5-1.1` `overrides`: Steward `P` (specifically requesting a prose target in `steward-second-reading-initial.md` T4) vs Gemini `wrong` (`target` must be encoded `"742.5(1)"` with `targetEncoded: true` per `docs/rule-shape.md`).
  - `CC-742.5-1.1` `conditions`: Steward `P` vs Gemini `missing` (Patterns 31 & 32).
  - `CC-742.5-1.1-a` & `CC-742.5-1.1-b` `conditions` (`missing`), `overrides` (`missing`), `actor` (`contestable`), `statement` (`contestable`): Steward `P` on all vs Gemini findings above.
  - `CC-742.4-4-NOTICE` `defLinks`: Steward `P` vs Gemini `wrong` (Pattern 19 surplus `CC-742-OPTIONAL-CONDITIONS`).
  - `CC-742.4-2-a`, `CC-742.4-2-b` (`conditions` `contestable`, `defLinks` `contestable`), `CC-742.4-2-HEAR` (`defLinks` `contestable`), `CC-742.4-3-a` (`defLinks` `contestable`), `CC-742.4-4-EFFECT` (`conditions` `contestable`, `defLinks` `contestable`), `CC-742.5-1-TRANSFER` (`conditions` `contestable`): Steward `P` vs Gemini `contestable`.
- **Earlier runs' not-checked items covered here:** Full bilingual EN/FR comparison across all 17 rules and explicit documentation of the French wording divergences and overlapping-consent escalation (`CC-742.5-1.1`, `CC-742.4-4-EFFECT`, `CC-742.4-2-a`/`2-b`, `CC-742.4-1`, `CC-742.5-1-TRANSFER`).

## Not checked

- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`

*(Full bilingual EN/FR check was performed on all 17 rules; `"French version"` is therefore checked and omitted from `notChecked`.)*

## Bottom line

Scope coverage of `C-46` ss. `742.4`–`742.5` is complete (`17/17` rules) and all mechanical Layer 0–2 checks pass, but the cross-family judge finds **8 confirmed structural/encoding defects** (`2` `wrong`, `6` `missing` across `CC-742.4-4-NOTICE`, `CC-742.4-5-APPLY`, `CC-742.5-1.1`, `CC-742.5-1.1-a`, and `CC-742.5-1.1-b`), **`15` `contestable` calls**, and **`2` bilingual escalations**. Fixes should be routed back to the drafter in a separate PR.
