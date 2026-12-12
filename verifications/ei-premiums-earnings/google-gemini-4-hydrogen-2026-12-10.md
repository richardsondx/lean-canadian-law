# Verification Summary: `ei-premiums-earnings` (filed as `second-reading`)

- **Block:** `ei-premiums-earnings` (`Premiums and insurable earnings`)
- **Act:** Employment Insurance Act (`E-5.6`), Part III (ss. 65.21–80.1) and Part IV (ss. 81–108), plus definitions in s. 2(1)
- **Statement hash:** `stmt-cf593da5`
- **Layer:** `second-reading` (independent blind bilingual judge; filed as `second-reading` because `docs/rules-blocks.json` on `main` does not explicitly record the drafter's model family, recording only `holder: "tdonadei"` and a prior `second-reading` by `OpenAI GPT-6.2 Astra Codex Cloud` labelled `"not claimed cross-family"`. Note that `Google Gemini` differs from that prior `OpenAI` reviewer.)
- **Drafter's model family (on `main`):** Not explicitly recorded in `docs/rules-blocks.json` (`ei-premiums-earnings` records `holder: "tdonadei"` and `verifications[0]` by `OpenAI GPT-6.2 Astra Codex Cloud` `"not claimed cross-family"`).
- **Reviewer of record:** Lawyer agent, `Google Gemini` (Gemini 4 Hydrogen High runner + isolated Gemini Pro statutory advisor)
- **Date:** `2026-12-10`
- **Source version:** Employment Insurance Act (`E-5.6`), Justice Canada XML snapshot `855cdfc65207a6906c414e09a77d7f93267c5356` (`2026-11-16`), `lims:pit-date="2026-06-18"`, `lims:lastAmendedDate="2026-06-18"`, `lims:current-date="2026-06-21"`, English and French
- **Raw verdict file:** [`verifications/ei-premiums-earnings/google-gemini-4-hydrogen-2026-12-10.json`](google-gemini-4-hydrogen-2026-12-10.json)

## Scope & Mechanical Layers

- **Rules judged:** `329` of `329` rules (`2,632` fields: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`), English and French, blind to the prior review's reasoning until raw verdicts were written and anchor-verified.
- **Anchor verification:** Every `wrong`, `missing`, and `contestable` verdict is mechanically verified against a verbatim substring of the rule's official English or French XML section text (`0` anchor failures).
- **Mechanical pre-pass (Layers 0–2):**
  - `python3 tools/rules_ei-premiums-earnings.py`: `329 rules (88 definitions), 66 override edges (24 resolved inside the block, 42 marked unencoded), 11 combination theorems; all quote, override-words and section checks pass`.
  - `python3 tools/check_golden.py --committed-only`: `GOLDEN CHECK PASSED`.
  - `python3 tools/check_counts.py`: `COUNTS CHECK PASSED`.
  - `lake build CaLaw.Rules.EiPremiumsEarnings`: `Build completed successfully (3 jobs)`; `grep` for `sorry` / `native_decide` in `CaLaw/` and `Rules/` is clean.
  - `lake env lean tests/ei/GoldenPremiums.lean`: `GoldenPremiums OK`.
  - `lake env lean tests/boundary/BoundaryEiPremiumsEarnings.lean`: `BoundaryEiPremiumsEarnings OK` (`62` theorems over `35` formula rules; `tools/boundary.py` notes `3` value-inert single-node shift gaps on `EI-96-8-7`, `EI-96-8-91`, `EI-96-8-94`, separately covered in `GoldenPremiums.lean`).
  - `tools/accounting.py` (run without `--vars`, as no accounting-vars file exists for `ei-premiums-earnings`): `329 rules, 48 unaccounted items` (`1` confirmed missing link on `EI-2-OVERPAY` -> `EI-2-BENEFITS`; remaining `47` adjudicated per rule as false positives from homonyms like `commission`/`authorized person`, distinct senses like `fiscal year` vs calendar `year` and `Provincial court judge`, shared provision text, and case-insensitive `find_labelled` collisions on `82(9)(b)`, `82(9)(a)(ii)(A)`, and `108(1)(i)`).
  - `tools/comparators.py` (EN+FR): `35 formula rules, 24 unaccounted items` (`6` EN+FR `C1` flags on `EI-96-8-7`, `EI-96-8-91`, `EI-96-8-94` caused by baking `s. 96(8.9)/(8.93)/(8.96)`'s `$1,000` cap into those formulas; `18` `C2`/`FR-C1` matcher false positives on `>$1`/`>$2` de minimis thresholds, `"not more than $2,000"`, `"shall not exceed $1,000"`, and French `"sans être inférieure à 100 $"`).

## Findings Summary

- **Rules clean on all 8 fields:** `294` of `329`
- **Fields:** `2,588 ok`, `7 wrong`, `25 missing`, `12 contestable` (`2,632` total)

| Field | `ok` | `wrong` | `missing` | `contestable` |
| --- | ---: | ---: | ---: | ---: |
| `kind` | 328 | 0 | 0 | 1 |
| `actor` | 329 | 0 | 0 | 0 |
| `statement` | 324 | 1 | 0 | 4 |
| `conditions` | 315 | 0 | 14 | 0 |
| `amounts` | 326 | 3 | 0 | 0 |
| `formula` | 323 | 3 | 0 | 3 |
| `overrides` | 322 | 0 | 3 | 4 |
| `defLinks` | 321 | 0 | 8 | 0 |

### Substantive Defects & Escalations

1. **`EI-86-21B`, `EI-86-21C`, `EI-86-21D` (`overrides` `missing`, `EI-86-21C/D` `conditions` `missing`, `EI-86-21A` `overrides` `contestable`) — Deemed Trust & BIA Super-Priority:**
   - Section `86(2.1)` opens with `"Notwithstanding the Bankruptcy and Insolvency Act (except sections 81.1 and 81.2 of that Act), any other enactment of Canada, any enactment of a province or any other law..."`, governing the entire deemed-trust and priority-of-proceeds mechanism across `21A`, `21B`, `21C`, and `21D`. Only `EI-86-21A` encodes that `notwithstanding` edge (and its `words` truncates before `", any other enactment of Canada..."`, marked `contestable`); `EI-86-21B`, `EI-86-21C`, and `EI-86-21D` omit the `notwithstanding` edge (`missing`), and `EI-86-21C`/`21D` also omit the BIA ss. 81.1/81.2 carve-out and equal-value property prerequisites from `conditions`.
2. **`EI-96-8-7`, `EI-96-8-91`, `EI-96-8-94` (`formula` `wrong`, `amounts` `wrong`) + `EI-96-8-9`, `EI-96-8-93`, `EI-96-8-96` (`formula` `contestable`) — Escalation `ESC-7`:**
   - `EI-96-8-7`, `EI-96-8-91`, and `EI-96-8-94` bake the `$1,000` cap from separate subsections `96(8.9)`, `96(8.93)`, and `96(8.96)` directly into their `formula` (`lesser(1000, P2 - P1)`) and `amounts`, causing all `6` EN+FR `comparators.py` `C1` flags (since `1000` is absent from `96(8.7)/(8.91)/(8.94)`) and contradicting `EI-96-6` (which keeps `96(8)`'s cap separate). Sibling cap rules `EI-96-8-9`, `EI-96-8-93`, `EI-96-8-96` carry constant literal `formula: {"lit": "1000"}` (`contestable` against `formula: null` on ceiling prohibitions like `EI-106-1A`).
3. **`EI-102-4` (`statement` `wrong`) & `EI-107`, `EI-105`, `EI-88-4A`, `EI-88-4B` (`statement` `contestable`) — Bilingual Statement Discrepancies:**
   - **`EI-102-4`:** Statement adopts EN `"for a Part IV offence"` unqualifiedly, dropping FR's narrower restriction `"relatives aux déclarations de culpabilité par procédure sommaire"` (summary conviction proceedings; narrower FR governs under *R. v. Daoust* and aligns with s. 106).
   - **`EI-107`:** Statement silently includes EN `"acquiesced in"` without flagging that FR (`"ordonnée ou autorisée, ou qui y ont consenti ou participé"`) omits passive `"acquiesced in"`.
   - **`EI-105` (`ESC-5`):** Statement states EN `"cannot be appealed or reviewed in any court"` without flagging FR's omission of `"review by any court"`.
   - **`EI-88-4A` & `EI-88-4B` (`ESC-2`):** Statement adopts EN `"refusal of access"` without flagging FR `"un refus de procéder à la visite"` (refusal of dwelling-house entry).
4. **`defLinks` (`8` rules `missing`):**
   - `EI-2-OVERPAY` omits `EI-2-BENEFITS` (its base term `"benefits"` in `"overpayment of benefits"` / `"versement excédentaire de prestations"`, flagged by Layer 1 `D1`).
   - Seven rules using s. 85 `"assessment"` (`EI-83-3`, `EI-85-2A`, `EI-85-2B`, `EI-85-3`, `EI-85-4`, `EI-86-4A`, `EI-103-3A`) omit `EI-85-1B` (`s. 85(1)` definition of `"assessment"`), whereas sibling rules `EI-86-4B`, `EI-92`, `EI-94`, `EI-96-8-5`, `EI-102-10`, `EI-102-14`, `EI-104-1`, `EI-106-6` link `EI-85-1B`.
5. **`conditions` (`14` rules `missing`):**
   - Explicit statutory preconditions or carve-outs omitted from `conditions: []` (or partial `conditions`): `EI-2-MIN` (`"except in Parts IV and VII"`), `EI-66-1-1A` (`"if the Minister has made an announcement..."`), `EI-66-1-2` (`"On the recommendation of the Minister"`), `EI-66-2-2` (`"On the recommendation of the Minister of Finance"`), `EI-82-1-MATCH` (`"If the employer takes those amounts into account..."`), `EI-86-21C` & `EI-86-21D` (BIA ss. 81.1/81.2 carve-out and property scope), `EI-87-2A` (`"If the employer has failed to keep adequate records..."`), `EI-88-4A` & `EI-88-4B` (`"not satisfied that entry ... is necessary"` and `"to the extent that access..."`), `EI-96-8-4` (`"Where it is determined that an employer ... has unduly terminated..."`), `EI-96-8-5` (`"If the Minister eliminates or reduces a refund..."`), `EI-96-11` (`refund application and excess refund/application prerequisites`), and `EI-107` (`"If a corporation commits an offence..."`).
6. **Other `kind` / `overrides` `contestable` (`4` rules):**
   - `EI-77-3` (`kind` `contestable`): `"negotiable without charge at any financial institution in Canada"` carried as `definition` rather than `prohibition` on charging fees.
   - `EI-82-1-SUCCESSOR` & `EI-83-3` (`overrides` `contestable`): `"as if..."` counterfactual fictions carry `overrides: []` rather than `deeming` edges.
   - `EI-106-6` (`overrides` `contestable`): lumps encoded s. 82(9) penalties with external s. 108 regulations into one `targetEncoded: false` edge instead of resolving `82(9)` edges.

### Bilingual Pass (*R. v. Daoust*, all 329 rules)

- **`312 agree`**, **`8 diverge-shared-meaning`** (`EI-78`, `EI-82-2`, `EI-86-21A`–`D`, `EI-102-4`, `EI-107`), **`9 diverge-escalate`** (`EI-69-6`, `EI-69-7`, `EI-69-8` [`ESC-1`]; `EI-88-4A`, `EI-88-4B` [`ESC-2`]; `EI-88-9` [`ESC-3`]; `EI-96-11` [`ESC-4`]; `EI-105` [`ESC-5`]; `EI-108-1F` [`ESC-6`]).

## Disagreements with Prior Run (`verifications/ei-premiums-earnings/second-reading-2026-12-10.md`)

The prior `OpenAI GPT-6.2 Astra Codex Cloud` second reading cleared the final 329-record packet (`0` remaining defects claimed) while leaving `5` bilingual items open (`s. 69`, `s. 88(9)`, `s. 96(11)`, `s. 98(2)(a)`, `s. 108(1)(f)`). This run disagrees on:
1. **`EI-86-21A/B/C/D` (`overrides`, `conditions`):** Prior run accepted `86(2.1)`; this run finds `missing` BIA `notwithstanding` edges on `21B`/`21C`/`21D`, `missing` `conditions` on `21C`/`21D`, and `contestable` word truncation on `21A`.
2. **`EI-96-8-7`, `EI-96-8-91`, `EI-96-8-94` (`formula`, `amounts`) & `EI-96-8-9`, `EI-96-8-93`, `EI-96-8-96` (`formula`):** Prior run cleared all 35 formula rules; this run finds `wrong` on `8-7`/`8-91`/`8-94` (and `contestable` on `8-9`/`8-93`/`8-96`, `ESC-7`), matching the `6` Layer 1 `comparators.py` `C1` flags.
3. **`defLinks` (`8` rules):** Prior run cleared `defLinks`; this run finds `EI-2-OVERPAY` missing `EI-2-BENEFITS` and `7` s. 85-assessment rules missing `EI-85-1B`.
4. **Additional bilingual & statement discrepancies (`EI-102-4`, `EI-107`, `EI-105`, `EI-88-4A`/`4B`):** Prior run did not flag these 4 bilingual divergences (`EI-102-4` summary-conviction scope, `EI-107` `"acquiesced in"`, `EI-105` privative `"review"`, `EI-88-4` `"access"` vs `"visite"`). (On `EI-98-2A`, this run agrees the statement already flags the EN/FR date-attachment ambiguity.)
5. **`conditions` (`14` rules), `EI-77-3` (`kind`), and `EI-82-1-SUCCESSOR`/`EI-83-3`/`EI-106-6` (`overrides`):** Prior run accepted all of these as `ok`.

## Corporate, Insolvency & Regulatory Intersections

- **Corporate & Directors' Liability:** `s. 83` (corporate directors' joint/several/solidary liability incorporating ITA ss. 227.1(2)–(7)), `s. 101` (corporate execution by president/secretary/treasurer or board-authorized person), `s. 107` (party liability of corporate officers, directors, or agents), `s. 82.1` (corporate formation/dissolution/business-acquisition employer succession), `s. 82(3)` (incorporating ITA s. 190(1) `"financial institution"`), and `ss. 96(9), 108(1)(o)` (associated employers). No direct CBCA or provincial Securities Act citation appears in Part III/IV, though corporate status, director/officer roles (`ss. 83, 101, 107`), and succession/dissolution (`s. 82.1`) depend on underlying corporate statutes such as the CBCA.
- **Bankruptcy & Insolvency (BIA / CCAA):** `s. 86(2)–(2.2)` creates a Crown deemed trust and super-priority over employer and secured-creditor property (incorporating ITA s. 224(1.3) security-interest definitions) `"Notwithstanding the Bankruptcy and Insolvency Act (except sections 81.1 and 81.2 of that Act)"`; `s. 86(6)–(7)` deems a bankruptcy trustee the bankrupt's agent while excluding bankruptcy trustees from `"responsible representative"` clearance-certificate liability under `s. 86(3)–(4)`; and `s. 99(b)` subordinates ITA s. 224(1.2) enhanced garnishment to BIA ss. 69(1), 69.1(1) and CCAA s. 11.09 stays.

## Not Checked

- **French version:** Checked across all 329 encoded rules (`312 agree`, `8 diverge-shared-meaning`, `9 diverge-escalate`); French texts of provisions outside the closure were not checked.
- **Case law:** Outside the packet by design (e.g., jurisprudence on s. 5 insurable employment, s. 86(2)–(2.1) deemed trusts in insolvency, and s. 88 Charter limits).
- **Guidance divergence:** Not checked (CRA payroll guides, rulings folios, and EI premium reduction administrative guidance outside the packet).
- **Provisions outside the closure:** External statutes and unencoded EI provisions recorded in per-rule `gapCalls` (EI Act ss. 4, 5, 12(3), 23.1–23.3, 38, 39, 47(2), 55, 59, 61–63, 65.1, 126, Parts II/VII/VII.1; ITA ss. 160, 161(11), 167, 190(1), 220(3.1), 221.1, 223, 224–224.3, 227(9.1)/(10), 227.1(2)–(7), 248(7)/(11); BIA ss. 69(1), 69.1(1), 81.1, 81.2; CCAA s. 11.09; Criminal Code s. 2; DESDA ss. 28(4), 28.1, 28.2, Part 5; FAA s. 155.1; Federal Courts Act; Service Fees Act; Tax Court of Canada Act s. 20(1.1)(h.1); Unemployment Insurance Act / 1971 s. 79; and EI Regulations).
- **Versions after the pinned date:** Not checked (`lims:pit-date="2026-06-18"`, `lims:current-date="2026-06-21"`).

## Bottom Line

Layers 0 and 2 pass cleanly (`rules_ei-premiums-earnings.py`, `check_golden.py`, `check_counts.py`, `EiPremiumsEarnings.lean`, `GoldenPremiums.lean`, `BoundaryEiPremiumsEarnings.lean`), while Layer 1 (`accounting.py` without `--vars` and `comparators.py`) flags items whose adjudication identifies genuine defects. Field-by-field blind bilingual judging across all 329 rules (`2,632` fields) finds **`7` `wrong` (`EI-102-4` `statement`; `EI-96-8-7`, `EI-96-8-91`, `EI-96-8-94` `formula` and `amounts`), `25` `missing` (`14` `conditions`, `8` `defLinks`, `3` `overrides`), and `12` `contestable` (`4` `statement`, `4` `overrides`, `3` `formula`, `1` `kind`)**, plus **`7` escalations** (`6` bilingual EN/FR divergences, `1` formula cross-subsection cap). No encoded rule or generated file was modified by this verification run.
