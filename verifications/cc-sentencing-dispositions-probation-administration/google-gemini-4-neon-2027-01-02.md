# Cross-Family Blind Bilingual Verification — `cc-sentencing-dispositions-probation-administration`

- **Block ID:** `cc-sentencing-dispositions-probation-administration`
- **Act & Scope:** *Criminal Code* (R.S.C., 1985, c. C-46), Part XXIII, ss. 732.11, 732.2, 733, and 733.1 (42 rules)
- **Date:** `2027-01-02`
- **Layer:** `cross-family-judge` (Layer 4 independent blind bilingual Lawyer Agent)
- **Judge Model Family:** Google Gemini (`Gemini 4 Neon`) — independent of drafter (`richardsondx` / OpenAI Codex GPT-6)
- **Statement Hash:** `stmt-8d3e744c`
- **Verdict:** `PASS` (`clearsJudgementQueue: true`)

## Pinned Packet Digests (LF-Normalized SHA-256)
- EN XML (`src-data/laws-lois-xml/eng/acts/C-46.xml`): `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`
- FR XML (`src-data/laws-lois-xml/fra/lois/C-46.xml`): `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`
- Lean Module (`CaLaw/Rules/ProbationAdministration.lean`): `8d6daf3591f08732285f81df4dc7aa1f5dc126375437441e71ef1654137cc50d`
- JSON Rules (`results/cc-sentencing-dispositions-probation-administration-rules.json`): `adb0f850df74ebeca01fbabb888f4a60bf48ddf0abc4c1dd997b61bd88b13136`

## Blindness & Scope Attestation
The auditing Lawyer Agent read only the pinned EN and FR statutory XML for *Criminal Code* ss. 732.11, 732.2, 733, and 733.1, `CaLaw/Rules/ProbationAdministration.lean`, and `results/cc-sentencing-dispositions-probation-administration-rules.json`. It had no access to `verifications/`, `docs/rules-blocks.json`, `tools/`, or `git log`. No rules were modified by this run.

## Summary Counts
- **Core fields (336 = 42 × 8: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`):**
  - `ok`: **336** | `wrong`: **0** | `missing`: **0** | `contestable`: **0**
- **Combined fields (504 = 42 × 12, adding `id`, `provision`, `sectionLabel`/`section`, `quote`):**
  - `ok`: **504** | `wrong`: **0** | `missing`: **0** | `contestable`: **0**
- **Lean–JSON parity:** **42 / 42** exact match across all 12 fields
- **Verbatim quote anchors:** **42 / 42** rule `quote` strings + **14 / 14** override `words` strings verified verbatim in EN XML
- **Statutory completeness (ss. 732.11, 732.2, 733, 733.1):** Complete — all live operative subsections, paragraphs, and continued-section clauses are encoded.
- **Bilingual (*R. v. Daoust*) counts (42 rules):**
  - `agree`: **37** | `diverge-shared-meaning`: **5** | `diverge-escalate`: **0**

## Detailed Findings
None (`0 wrong`, `0 missing`, `0 contestable`, `0 diverge-escalate`, `0 parity/anchor failures`).

## Section-by-Section Summary
- **s. 732.11 (6 rules: `CC-732.11-1` to `CC-732.11-4`):** Specimen-use prohibition (`732.11(1)`), analysis-result use/disclosure prohibition (`732.11(2)`, `subjectTo` `732.11(3)`), three `732.11(3)` permissions (`OFFENDER`, `PROCEEDING`, `RESEARCH`, each with `exception` edge to `732.11(2)`), and summary conviction offence (`732.11(4)`).
- **s. 732.2 (25 rules: `CC-732.2-1` to `CC-732.2-6`):** Commencement branches (`732.2(1)(a)`–`(c)`), continuation/impossibility saving (`732.2(2)(a)`, `defLinks: ["CC-716-FINE"]`) and 3-year ceiling (`732.2(2)(b)`, `amounts: [3/1]`, both `subjectTo` `732.2(5)`), variation powers and duties (`732.2(3)`), chambers power (`732.2(4)`), post-conviction appearance/finality/revocation/extension powers (`732.2(5)`, `amounts: [1/1]`), and Parts XVI/XVIII incorporation gate (`732.2(6)`).
- **s. 733 (6 rules: `CC-733-1-TRANSFER` to `CC-733-2`):** Issuing-court transfer power (`subjectTo` `733(1.1)`) and transferee-court enforcement power (`deeming` edge), AG consent gates (`733(1.1)(a)`–`(b)`), and equivalent-jurisdiction replacement power (`733(2)`).
- **s. 733.1 (5 rules: `CC-733.1-1` to `CC-733.1-2-CONSENT`):** Hybrid breach offence (`733.1(1)`), 4-year indictable maximum (`733.1(1)(a)`, `amounts: [4/1]`), summary branch (`733.1(1)(b)`), venue/trial power (`CC-733.1-2-VENUE`), and extra-provincial AG-consent prohibition (`CC-733.1-2-CONSENT`).

## Bilingual (*R. v. Daoust*) Shared-Meaning Notes (`5 diverge-shared-meaning`, `0 diverge-escalate`)
1. **`CC-732.2-2-B` (`732.2(2)(b)`):** EN anchors the 3-year ceiling to commencement date; FR states `"durée d’application maximale ... de trois ans"` — shared meaning is 3 years from commencement.
2. **`CC-732.2-3-A` (`732.2(3)(a)`):** EN `"since those conditions were prescribed"` vs. FR `"depuis qu’elle a été rendue"` (since the order was made) — both texts recorded and divergent edge cases explicitly reserved.
3. **`CC-732.2-5-A` (`732.2(5)(a)`):** EN conjunctive `"expired and ... not taken"` vs. FR disjunctive `"expiré ou ... n’a pas interjeté appel"` — narrower conjunctive EN text adopted as shared meaning and single-predicate cases explicitly reserved.
4. **`CC-732.2-5-C` (`732.2(5)(c)`):** EN `"has abandoned"` vs. FR `"a choisi ... d’abandonner"` — pre-abandonment notice edge cases explicitly reserved.
5. **`CC-733-11` (`733(1.1)`):** EN `"or"` vs. FR parallel `"qu’avec"` clauses — joint-trigger cases explicitly reserved.

## Not Checked
- Case law, sentencing discretion, or judicial interpretations beyond the pinned bilingual statutory text
- External provisions outside ss. 732.11, 732.2, 733, and 733.1 (e.g., Parts XVI/XVIII/XXVII, s. 787(1), *Interpretation Act* s. 35(1)) beyond their cross-references
- Consolidations or amendments after the pinned Justice Canada XML (`855cdfc65207a6906c414e09a77d7f93267c5356`)
