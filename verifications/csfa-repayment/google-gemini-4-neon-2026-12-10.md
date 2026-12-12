# Independent Cross-Family Blind Bilingual Verification — `csfa-repayment`

- **Block:** `csfa-repayment` (Canada Student Financial Assistance Act, `S-22.7`: repayment, interest, deferral, and suspension, `ss. 7–9.4, 20.1`)
- **Statement hash:** `stmt-76d3d9af`
- **Date:** 2026-12-10
- **Layer:** `cross-family-judge` (drafter recorded in `docs/rules-blocks.json` as xAI Cursor Grok 4.7; this independent blind bilingual run is Google Gemini, contributed run by `djennings016`; first bilingual EN/FR check of `csfa-repayment`).
- **Source version:** Canada Student Financial Assistance Act (`S-22.7`), Justice Canada XML snapshot `855cdfc` (`lims:pit-date 2026-03-26`), English and French.
- **No rules were modified by this run.**

## Summary Tally
- **Rules judged:** `39 / 39` (`35` ok on all 8 fields)
- **Fields judged:** `312 / 312` (`308 ok`, `0 wrong`, `1 missing`, `3 contestable`; `0` anchor failures)
- **By field:**
  - `kind`, `actor`, `amounts`, `formula`, `overrides`: all `39 / 39 ok`
  - `statement`: `38 ok`, `1 contestable` (`CSFA-D-FT-STUDENT`)
  - `conditions`: `37 ok`, `2 contestable` (`CSFA-8-1`, `CSFA-8-2`)
  - `defLinks`: `38 ok`, `1 missing` (`CSFA-7-2`)
- **Bilingual pass (*R. v. Daoust*):** `39 / 39 agree` (`0` diverge-escalate).

## Layer 0–2 Mechanical Checks
- `tools/rules_csfa-repayment.py`: `S-22.7 csfa-repayment: 39 rules, 22 defined terms, 4 override edges (0 resolved inside the block, 4 marked unencoded); all quote, override-words and section checks pass`.
- `tools/comparators.py` (EN/FR): `0 formula rules, 0 unaccounted items`.
- `lake build CaLaw` & `lake env lean CaLaw/Rules/CsfaRepayment.lean`: clean.

## Anchored Findings (0 `wrong`, 1 `missing`, 3 `contestable`)

1. **`CSFA-D-FT-STUDENT` (`statement`: `contestable`)**
   - **Reason:** Usage list in `statement` (`'Used by subsections 7(2), 8(1) and 20.1(1)'`) omits `ss. 8(2)` and `20.1(2)`, both of which expressly use `'full-time student'` (`'whether a part-time or full-time student'` / `'tant à temps partiel qu’à temps plein'`).
   - **Anchor (EN):** `"until the last day of the seventh month after the month in which the borrower ceases to be a student, whether a part-time or full-time student."`

2. **`CSFA-7-2` (`defLinks`: `missing`)**
   - **Reason:** Subsection `7(2)` uses the s. `2(2)` defined term `'period of studies'` (FR: `'période d’études'`), omitted from `defLinks` (Pattern 17).
   - **Anchor (EN):** `"No fee of any kind may be charged to a borrower on a student loan in respect of any period of studies during which the borrower is a full-time or part-time student"`

3. **`CSFA-8-1` (`conditions`: `contestable`)**
   - **Reason:** Condition 4 states `'the day is not later than the last day of the seventh month'` (`<=`), placing the last day of the seventh month inside the no-payment window; both EN (`'until'`) and FR (`'différé jusqu’au dernier jour du septième mois'`) treat that day as the deferred payment due date (`<`).
   - **Anchor (EN):** `"is required to be paid by the borrower until the last day of the seventh month after the month in which the borrower ceases to be a full-time student."`

4. **`CSFA-8-2` (`conditions`: `contestable`)**
   - **Reason:** Same inclusive `<=` vs strict `<` boundary issue as `CSFA-8-1` on `'until the last day of the seventh month'`.
   - **Anchor (EN):** `"is required to be paid by the borrower until the last day of the seventh month after the month in which the borrower ceases to be a student, whether a part-time or full-time student."`

## Explicitly Not Checked
- Case law (outside the packet by design).
- ESDC / NSLSC administrative guidance.
- Canada Student Financial Assistance Regulations (Repayment Assistance Plan and prescribed meanings of `s. 2(2)` terms), unencoded sibling block `csfa-loans`, and external statutes (`Bank Act`, `Canada Student Loans Act`, `Apprentice Loans Act`).
- Legislative versions after the pinned date (`lims:pit-date 2026-03-26`).
