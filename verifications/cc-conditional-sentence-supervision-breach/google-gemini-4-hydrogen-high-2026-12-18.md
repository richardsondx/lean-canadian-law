# Verification Summary: `cc-conditional-sentence-supervision-breach`

- **Block:** `cc-conditional-sentence-supervision-breach` (*Conditional sentence supervision and breach*, Criminal Code Part XXIII, ss. 742.6 and 742.7; split from `cc-sentencing-custody` per Steward's decision on #1451)
- **Claim issue:** #1466
- **Statement hash:** `stmt-eaea42af` (from claim issue #1466 and `docs/rules-blocks.json`; child brief `agent.txt` computed hash `stmt-8893b06e` also noted in `docs/rules-blocks.json`)
- **Layer:** `cross-family-judge` (Layer 4)
- **Model family and version:** Google Gemini (`Gemini 4 Hydrogen High` runner; hard statutory and rule-shape calls independently reviewed by an isolated `Gemini Pro Orchestrator Neon` statutory advisor subagent)
- **Same family as drafter?** No. The block's registry entry on `main` (`docs/rules-blocks.json`, `verifications[0].who`) records the drafter and second reader as **OpenAI Codex GPT-6 family**.
- **Date:** 2026-12-18
- **Source version:** Criminal Code (`C-46`), Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`, EN SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`, FR SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`, EN/FR `lims:pit-date` `2026-07-18`, `lims:current-date` `2026-07-21`. Body `s. 742.6` `lims:inforce-start-date` `2008-05-29` (except `742.6(1)(e)` `2019-12-18` per `2019, c. 25, s. 304`; `742.6(1)(f)` and `742.6(1.1)` `2023-01-14` per `2022, c. 17, s. 49`; `742.6(6)–(7)` repealed `2008, c. 18, s. 41`); `s. 742.7` `lims:inforce-start-date` `2004-04-22` (`2004, c. 12, s. 16(E)`). Applicable interval `[2023-01-14, open)` for the current consolidated wording at `2026-07-18` (`0` `Schedule[@id='NifProvs']` entries for ss. `742.6`–`742.7`).

## Scope

- **Rules judged:** 41 of 41 rules (`CC-742.6-1-a` through `CC-742.7-4`) in `results/cc-conditional-sentence-supervision-breach-rules.json`, checked against full EN and FR official XML packets.
- **Fields judged:** 328 of 328 fields (41 rules × 8 fields: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`).
- **Raw verdicts artifact:** [google-gemini-4-hydrogen-high-2026-12-18.json](google-gemini-4-hydrogen-high-2026-12-18.json) (SHA-256 `7c355ac00f899a226e44db30f24aacebe578048252376a53c9bbe29064f70177`).

## Mechanical Layers Pre-Pass (Layers 0–2)

- `python3 tools/check_golden.py --committed-only`: **PASSED** (`GOLDEN CHECK PASSED (committed-only): every committed-file golden expectation reproduced (0 fault(s) moved to the table class, listed above)`).
- `python3 tools/check_counts.py`: **PASSED** (`COUNTS CHECK PASSED: counts.json agrees with every recountable CSV`).
- `python3 tools/rules_cc-conditional-sentence-supervision-breach.py`: **PASSED** (`C-46 cc-conditional-sentence-supervision-breach: 41 rules {'applicationGate': 11, 'definition': 7, 'duty': 9, 'permission': 1, 'power': 12, 'prohibition': 1}; 13 edges with 3 internal; 29 definition links; 59 prose conditions; one typed arithmetic expression; five Lean golden checks` / `all bilingual designation, threshold, commencement, repeal, quote, override-words and scope checks pass`).
- `lake env lean` on `CaLaw/Rules/CcConditionalSentenceSupervisionBreach.lean` and `CaLaw/Rules/CcConditionalSentenceSupervisionBreachProperties.lean`: **PASSED** (`SLICE_LEAN_OK`, `PROPS_LEAN_OK`; `0` `sorry` and `0` `native_decide` in `CaLaw/`).
- `python3 tools/accounting.py --rules results/cc-conditional-sentence-supervision-breach-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml --vars verifications/cc-conditional-sentence-supervision-breach/accounting-vars.json`: **3 unaccounted T1 items** (`CC-742.6-17` and `CC-742.6-17-c` `'subject to conditions'`; `CC-742.7-1` `'subject to a conditional sentence order'`) — all 3 confirmed status-phrase false positives as documented in `docs/rules-blocks.json` (FR `accounting.py`: `41 rules, 0 unaccounted items`).
- `python3 tools/comparators.py --rules results/cc-conditional-sentence-supervision-breach-rules.json --xml-en src-data/laws-lois-xml/eng/acts/C-46.xml --xml-fr src-data/laws-lois-xml/fra/lois/C-46.xml`: **PASSED** (`comparator accounting: 1 formula rules, 0 unaccounted items`).
- `tools/boundary.py`: generated `2` boundary theorems over `1` formula rule (`CC-742.6-15`: all-zero `0`, all-rich `150000`).
- Verbatim XML/record anchor check across all `34` non-`ok` verdicts: **34/34 verified**.

## Defect Counts by Field and Class

23 of 41 rules passed on all 8 fields; 18 rules had 34 non-`ok` verdicts (`294 ok`, `13 wrong`, `4 missing`, `17 contestable`):

| Field | `ok` | `wrong` | `missing` | `contestable` | Rules / Notes |
|---|---:|---:|---:|---:|---|
| `kind` | 39 | 2 | 0 | 0 | `wrong`: `CC-742.6-3.1`, `CC-742.6-11`. |
| `actor` | 39 | 2 | 0 | 0 | `wrong`: `CC-742.6-5`, `CC-742.6-15`. |
| `statement` | 36 | 0 | 0 | 5 | `contestable`: `CC-742.6-1-d`, `CC-742.6-1-f`, `CC-742.6-5`, `CC-742.6-17-b`, `CC-742.7-4`. |
| `conditions` | 28 | 8 | 1 | 4 | `wrong`: `CC-742.6-1-d`, `CC-742.6-3.1`, `CC-742.6-3.2`, `CC-742.6-5`, `CC-742.6-12`, `CC-742.7-2`, `CC-742.7-3`, `CC-742.7-4`. `missing`: `CC-742.6-11`. `contestable`: `CC-742.6-1-f`, `CC-742.6-2`, `CC-742.6-9`, `CC-742.6-15`. |
| `amounts` | 41 | 0 | 0 | 0 | — |
| `formula` | 41 | 0 | 0 | 0 | — |
| `overrides` | 34 | 0 | 0 | 7 | `contestable`: `CC-742.6-1.1`, `CC-742.6-2`, `CC-742.6-3.2`, `CC-742.6-9`, `CC-742.6-11`, `CC-742.6-12`, `CC-742.7-2`. |
| `defLinks` | 36 | 1 | 3 | 1 | `wrong`: `CC-742.6-3`. `missing`: `CC-742.6-3.2`, `CC-742.6-10`, `CC-742.6-15`. `contestable`: `CC-742.6-1-a`. |
| **Total** | **294** | **13** | **4** | **17** | **34 non-`ok` out of 328 fields** |

## Detailed Findings

### 1. Wrong Fields (13)
1. **`CC-742.6-3.1.kind`** (`wrong` — `RuleKind` misclassification): Encoded as `applicationGate` with `overrides: []`, whereas `"The allegation may be heard by any court having jurisdiction to hear that allegation in the place where..."` / `"Peut être saisi du prétendu manquement tout tribunal compétent..."` (`Compétence du tribunal`) grants territorial hearing authority (`power`), not an application gate on another rule (`docs/rule-shape.md`).
2. **`CC-742.6-11.kind`** (`wrong` — Pattern 39 norm bundling & `kind` strain): Encoded as `definition` (`actor = "the Act"`), bundling two non-definition norms: (1) preserving CSO condition obligations during `(10)` suspension (`"the conditions of the order continue to apply"` — `saving` or `applicationGate`), and (2) applying s. 742.6 / conferring authority over subsequent alleged breaches (`"and any subsequent breach of those conditions may be dealt with in accordance with this section"` / `"le présent article s’appliquant par ailleurs à tout prétendu manquement subséquent"`, omitted from `quote`).
3. **`CC-742.6-5.actor`** (`wrong`): Names `"the party intending to produce the supervisor's report"` for an evidentiary admissibility rule (`"The report is admissible in evidence if..."` / `"Le rapport n’est recevable en preuve que si..."`), importing the `"if"`-clause party instead of the court / `"the Act"`.
4. **`CC-742.6-15.actor`** (`wrong` — `docs/rule-shape.md` contract): Carries `"the authority calculating time served under the conditional sentence order"` on a `kind = "definition"` rule, violating `docs/rule-shape.md` (`"Definition rules carry 'the Act'."`) and inconsistent with the other six `definition` rules in this slice.
5. **`CC-742.6-1-d.conditions`** (`wrong` — Patterns 28 & 65): Carries only `["The offender is already detained or before a court."]`, omitting the shared `742.6(1)` chapeau `"For the purpose of proceedings under this section"` (`"En ce qui touche les procédures visées au présent article"`).
6. **`CC-742.6-3.1.conditions`** (`wrong` — Patterns 32 & 86): `conditions[1]` (`"in one of the specified places"`) hides the two statutory venue predicates (`"where the breach is alleged to have been committed"` and `"where the offender is found, arrested or in custody"`).
7. **`CC-742.6-3.2.conditions`** (`wrong` — Patterns 32, 50 & 91): `conditions[2]` (`"No consent meeting the applicable provincial or qualified federal route has been obtained."`) drops both AG consent identities and the paragraph `(b)`-specific condition (`"if the proceedings that led to the issuance of the conditional sentence order were instituted by or on behalf of the Attorney General of Canada"`), while `conditions[1]` omits FR `"procéder devant le tribunal de ce lieu"`.
8. **`CC-742.6-5.conditions`** (`wrong` — Patterns 32, 74 & 76): Uses opaque pointer `"read with the French recipient and notice wording"` instead of stating the FR conditions (`"n’est recevable en preuve que si"`, `"la partie adverse"`, `"dans un délai raisonnable avant l’audience"`, `"un préavis de son intention de produire celui-ci"`).
9. **`CC-742.6-12.conditions`** (`wrong` — Pattern 32 & `docs/rule-shape.md`): Omits both `"unless section 742.7 applies"` (`"sauf application de l’article 742.7"`) and `"while the offender is detained under the order"` (`"pendant la période où le délinquant est détenu au titre de l’ordonnance"`).
10. **`CC-742.7-2.conditions`** (`wrong` — Pattern 32 & `docs/rule-shape.md`): Omits `"unless the court considers that it would not be in the interests of justice"` (`"sauf si le tribunal est d’avis que cela ne serait pas dans l’intérêt de la justice"`), inconsistent with `CC-742.6-14`.
11. **`CC-742.7-3.conditions`** (`wrong` — Patterns 42 & 43): Omits the statutory purpose limit `"for the purpose of section 743.1 and section 139 of the Corrections and Conditional Release Act"`.
12. **`CC-742.7-4.conditions`** (`wrong` — Patterns 57 & 76): `conditions[1]` leaves `"sentence expiry"` ambiguous by omitting FR `"à l’expiration de sa peine d’emprisonnement"` (sentence of imprisonment), and `conditions[0]` reflects only EN's period attachment rather than FR's `"le délinquant soumis à une surveillance au sein de la collectivité"`.
13. **`CC-742.6-3.defLinks`** (`wrong` — Pattern 19): Surplus link to `CC-716-COURT` where neither EN nor FR `742.6(3)` mentions `"court"` or `"tribunal"`.

### 2. Missing Fields (4)
1. **`CC-742.6-11.conditions`** (`missing` — Patterns 32 & 39): Omits the distinct trigger (`a subsequent [alleged] breach of those conditions`) for the second bundled clause (`"and any subsequent breach of those conditions may be dealt with in accordance with this section"` / `"à tout prétendu manquement subséquent"`).
2. **`CC-742.6-3.2.defLinks`** (`missing` — Pattern 17): Omits `CC-716-COURT` despite FR `"on ne peut procéder devant le tribunal de ce lieu"`.
3. **`CC-742.6-10.defLinks`** (`missing` — Pattern 17): Omits `CC-716-COURT` despite FR `"la décision du tribunal sur le prétendu manquement"`.
4. **`CC-742.6-15.defLinks`** (`missing` — Pattern 17): Omits `CC-716-COURT` despite FR `"si le tribunal conclut que le délinquant avait une excuse raisonnable"`.

### 3. Contestable / Escalated Points (17)
- **`CC-742.6-1-a.defLinks`** (Layer 6 escalation): Links Part XXIII `CC-716-ACCUSED` (`accusé`), whereas Parts XVI/XVIII and FR `"d’un prévenu"` align with Part XVI `s. 493` (`prévenu`).
- **`CC-742.6-9.overrides`** (Layer 6 escalation): `applicationGate` with `overrides: []` while gated paragraphs `742.6(9)(a)`–`(d)` are encoded (Patterns 36/101); plus **`CC-742.6-9.conditions`** (`"breached a condition"` drops `"of the conditional sentence order"`).
- **`CC-742.6-1-f.{statement, conditions}`** (Layer 6 escalation): Advisory `"Consult the prior version..."` note (Pattern 95) and omission of the `2023-01-14` / `S.C. 2022, c. 17` transitional condition that sibling `CC-742.6-1.1` puts in `conditions[1]` (Pattern 106), while `S.C. 2022, c. 17, ss. 76–78` itself sits outside `C-46.xml` (`gapCall`).
- **`CC-742.6-1.1.overrides`** & **`CC-742.6-2.{conditions, overrides}`** (Layer 6 escalation): Disconnected external application directives (`s. 487.1` in `1.1`; `s. 515(6)` governing `s. 515` in `2`, also omitting `"For the purpose of the application of section 515"` from `conditions`).
- **`CC-742.6-3.2.overrides`** & **`CC-742.7-2.overrides`** (Layer 6 escalation): Self-referential prose `exception` edges (`targetEncoded = false`) instead of `conditions`-only carve-outs (or targeting encoded `742.6(3.1)` on `3.2`).
- **`CC-742.6-12.overrides`** (Layer 6 escalation): `exception` targeting unencoded whole section `"742.7"` rather than `subjectTo` targeting encoded `"742.7(1)"` (Patterns 52/75).
- **`CC-742.6-11.overrides`**: `overrides: []` omits any `saving` or `applicationGate` edge for continuing CSO conditions / `"le présent article s’appliquant"`.
- **`CC-742.6-15.conditions`**: Omits `(15)(b)`'s `"if subsection (12) applies"` condition from structured `conditions` (noting Pattern 67 prevents making it a rule-wide condition).
- **`CC-742.6-1-d.statement`**, **`CC-742.6-5.statement`** (omits FR `"dans un délai raisonnable avant l’audience"`), **`CC-742.6-17-b.statement`** (`"refusing"` vs `"not making"`), **`CC-742.7-4.statement`** (omits FR `"peine d’emprisonnement"` disambiguation and suspension-cessation framing).

## Corporate, Tax, Securities & Commercial Insolvency Intersections

- **Priority area check:** This block encodes Criminal Code (`C-46`) Part XXIII conditional sentence breach procedure and concurrent-imprisonment rules (`ss. 742.6`–`742.7`). It does not directly modify any ITA, ETA, BIA, CBCA, or provincial Securities Act provisions; indirect intersections occur only where an offender convicted of a corporate, tax, securities, or bankruptcy offence is serving a conditional sentence order and faces breach proceedings or subsequent imprisonment under `ss. 742.6`–`742.7`.

## Against Prior Runs

- **Prior run recorded in `docs/rules-blocks.json`:** Same-family second reading (`steward-second-reading-final.md`, OpenAI Codex GPT-6 family, 2026-12-17), which passed `288/288` populated fields (`41 × 7` plus `1` formula, omitting separate `amounts` and empty-`formula` columns) after 6 initial corrections (`CC-742.6-1-a.statement`, `CC-742.6-1-f.{actor, statement}`, `CC-742.6-1.1.{statement, conditions}`, `CC-742.6-10.statement`).
- **Earlier runs' not-checked items this run covered:** Both runs verified the full bilingual EN/FR text and confirmed the 3 EN `accounting.py` status-phrase false positives (`CC-742.6-17`, `CC-742.6-17-c`, `CC-742.7-1`). This run additionally evaluated all `328` fields (`41 × 8`, including `amounts` and all `41` `formula` fields), executed `tools/comparators.py`, `tools/boundary.py`, `lake env lean` on both the slice and properties Lean modules, `check_golden.py --committed-only`, and `check_counts.py`.
- **Disagreements with prior run:** Prior final reading passed all `41` rules (`288/288`). This cross-family run agrees on `23` rules cleanly, agrees on the `CC-742.6-15` formula arithmetic and the 3 EN `accounting.py` T1 false positives, and disagrees on **34 fields across 18 rules**: `CC-742.6-1-a.defLinks`, `CC-742.6-1-d.{statement, conditions}`, `CC-742.6-1-f.{statement, conditions}`, `CC-742.6-1.1.overrides`, `CC-742.6-2.{conditions, overrides}`, `CC-742.6-3.defLinks`, `CC-742.6-3.1.{kind, conditions}`, `CC-742.6-3.2.{conditions, overrides, defLinks}`, `CC-742.6-5.{actor, statement, conditions}`, `CC-742.6-9.{conditions, overrides}`, `CC-742.6-10.defLinks`, `CC-742.6-11.{kind, conditions, overrides}`, `CC-742.6-12.{conditions, overrides}`, `CC-742.6-15.{actor, conditions, defLinks}`, `CC-742.6-17-b.statement`, `CC-742.7-2.{conditions, overrides}`, `CC-742.7-3.conditions`, and `CC-742.7-4.{statement, conditions}`.

## Not Checked

- `case law`
- `guidance divergence` (supervisory/prosecutorial practice and Bill S-4 / `S.C. 2022, c. 17` transitional instruments outside `C-46.xml`)
- `provisions outside the closure` (`C-46` ss. `2` unencoded terms, `487.1`, `493`, `495(2)`, `515(6)`, `742.4`, `743.1`, Parts XVI/XVIII; `P-20` s. `6`; `C-44.6` ss. `99, 127, 128, 139`; `I-21` ss. `26–28, 35, 43`; `S.C. 2022, c. 17, ss. 76–78`; `S.C. 2019, c. 25, s. 304`)
- `versions after the pinned date` (`lims:pit-date` `2026-07-18` / `lims:current-date` `2026-07-21`)

## Bottom Line

All Layer 0–2 mechanical checks, `comparators.py`, `boundary.py`, `CcConditionalSentenceSupervisionBreach.lean`, and `CcConditionalSentenceSupervisionBreachProperties.lean` pass cleanly (with the 3 documented EN `accounting.py` `T1` status-phrase flags confirmed non-defects), and 23 of 41 rules pass on all 8 fields. However, **13 `wrong`**, **4 `missing`**, and **17 `contestable`** fields across 18 rules—most notably `kind` misclassifications on `CC-742.6-3.1` and `CC-742.6-11`, `actor` violations on `CC-742.6-5` and `CC-742.6-15`, omitted statutory carve-outs/scope/chapeau conditions across `8` rules, and bilingual `CC-716-COURT` / `CC-716-ACCUSED` `defLinks` issues—warrant a separate fix PR and Layer 6 adjudication before those fields are treated as settled.
