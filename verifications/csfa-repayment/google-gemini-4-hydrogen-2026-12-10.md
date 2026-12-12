# Verification run: `csfa-repayment` (`Google Gemini`)

- **Block:** `csfa-repayment` (Repayment: interest and deferral)
- **Act:** Canada Student Financial Assistance Act (S-22.7)
- **Statement hash:** `stmt-76d3d9af`
- **Layer:** `cross-family-judge` (Layer 4)
- **Model family and version:** Google Gemini (Gemini 4 Hydrogen High runner; Gemini Pro isolated advisor on escalated statutory calls)
- **Drafter's model family (recorded in `docs/rules-blocks.json` on `main`):** Cursor Grok 4.7 (xAI) — different family from Google Gemini
- **Date:** 2026-12-10
- **Source version:** `src-data/laws-lois-xml` snapshot `855cdfc` (Laws Site Update 2026-11-16), S-22.7 `lims:pit-date` `2026-03-26`, `lims:lastAmendedDate` `2026-03-26`, `lims:current-date` `2026-03-31`, English and French
- **Scope:** 39 of 39 rules, 312 of 312 fields (`kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`), full EN and FR bilingual pass (*R. v. Daoust*)
- **Raw verdict artifact:** `verifications/csfa-repayment/google-gemini-4-hydrogen-2026-12-10.json`

## Mechanical Layers (Layers 0–2)

- `python3 tools/rules_csfa-repayment.py`: 39 rules, 22 defined terms, 4 override edges (0 resolved inside block, 4 marked unencoded); all quote, override-words, and section checks pass.
- `lake env lean CaLaw/Rules/CsfaRepayment.lean`: exited clean (0); `sorry` / `native_decide` absent in `CaLaw/` and `Rules/`.
- `python3 tools/check_golden.py --committed-only`: passed.
- `python3 tools/check_counts.py`: passed.
- `python3 tools/accounting.py --rules results/csfa-repayment-rules.json --xml src-data/laws-lois-xml/eng/acts/S-22.7.xml`: 39 rules, 0 unaccounted items (exit 0).
- `python3 tools/comparators.py --rules results/csfa-repayment-rules.json --xml-en src-data/laws-lois-xml/eng/acts/S-22.7.xml --xml-fr src-data/laws-lois-xml/fra/lois/S-22.7.xml`: 0 formula rules, 0 unaccounted items (exit 0).
- `boundary` / `properties`: not applicable (no typed formulas in `csfa-repayment`).

## Summary Counts

- **Rules clean on all 8 fields:** 35 of 39
- **Fields judged:** 312 (`ok`: 307, `wrong`: 2, `missing`: 2, `contestable`: 1)
- **Anchor verification:** 0 anchor failures (every verdict anchor verified as a verbatim substring of the EN or FR official XML section text)
- **Bilingual pass (39/39):** 36 agree, 3 diverge-shared-meaning (`CSFA-8-1`, `CSFA-8-2`, `CSFA-9.3-B` under *R. v. Daoust*)

### Defects by Field and Class

1. **`CSFA-7-1.1` — `overrides`: `wrong`**
   - Anchor: `"For greater certainty, nothing in this section relieves a borrower from liability for interest that accrued before April 1, 2023 on a student loan."`
   - Finding: The `forGreaterCertainty` edge (`"For greater certainty"`) targets `'interest that accrued before April 1, 2023 on a student loan'` (`targetEncoded = false`) instead of the clarified encoded provision `'7(1)'` (`targetEncoded = true`), leaving `CSFA-7-1.1` disconnected from `CSFA-7-1` in the slice override graph.
2. **`CSFA-7-2` — `defLinks`: `missing` (Error Pattern 17)**
   - Anchor: `"in respect of any period of studies during which the borrower is a full-time or part-time student"` (s. 7(2)) and `“period of studies”` (s. 2(2)).
   - Finding: `'period of studies'` (`'période d’études'`) is defined in s. 2(2) and used directly in s. 7(2), yet no `CSFA-D-PERIOD-OF-STUDIES` rule exists in the block, `CSFA-7-2.defLinks` omits it, and `CSFA-7-2.statement` does not name it as a gap. (`tools/accounting.py` D1 did not flag this because the definition rule is absent from the block.)
3. **`CSFA-9-2` — `statement`: `missing`; `conditions`: `wrong`**
   - Anchor: `"If there is no agreement, the Minister may pay the interest on behalf of those borrowers."` (s. 9(2)) and `"by borrowers who are referred to in a regulation that is made under paragraph 15(1)(k.2)."` (s. 9(1)).
   - Finding: `conditions[1]` (`"the interest is interest the Minister may pay on behalf of those borrowers"`) is circular (making the Minister's permissive power a precondition for itself) and omits the substantive s. 9(1) qualifications identifying `'those borrowers'` and `'the interest'`. `statement` also leaves those anaphors unexpanded and omits naming paragraph 15(1)(k.2) and its regulations as a marked gap.
4. **`CSFA-9.2-2` — `kind`: `contestable` (Escalation #1)**
   - Anchor: `"The forgiveness takes effect on the prescribed day."` (s. 9.2(2)).
   - Reading A (`applicationGate`): Fits `CaLaw/Rules.lean` (`"a provision that fixes when another rule applies"`), as it fixes when s. 9.2(1) forgiveness takes legal effect.
   - Reading B (`definition`): Under `docs/rule-shape.md` (GAAR s. 245(4) model), s. 9.2(2) does not gate when the Minister's power applies and instead specifies an effective-date attribute of `'The forgiveness'` without gating trigger words.

## Bilingual Pass Highlights (*R. v. Daoust*)

- **ss. 8(1), 8(2), 9.3(b) (`diverge-shared-meaning`):** EN uses mandatory non-requirement (`"no amount ... is required to be paid by the borrower"`), whereas FR uses passive permissive phrasing (`"le paiement ... peut être différé"`, and `9.3(b)` FR omits `'par l’emprunteur'`). Under *R. v. Daoust*, the unambiguous EN wording resolves the FR passive ambiguity to the shared meaning of a statutory payment deferral (`kind = exemption` is `ok`).
- **s. 9.1 (`agree`, correlative framing):** EN states the controlling institution's duty (`"shall, on request, be made available to the Minister"`), while FR states the Minister's correlative right of access (`"le ministre a droit, sur demande, d’avoir accès"`). Both express the same mandatory norm (`kind = duty` is `ok`), and FR's ministerial subject contextually points to the Minister as requester.
- **s. 2(1) `prescribed` (`agree`):** EN carries `( Version anglaise seulement )`; FR renders the regulatory sense directly (`'réglementaires'`, `'prévu par règlement'`, `'visé par les règlements'`).

## Against Prior Runs

- `docs/rules-blocks.json` on `main` records `"verifications": []`, so there is no prior raw verdict file to compare against. Compared with the summary in `notes` (a pre-landing second reading by Google Gemini 4 Neon before fixes, keeping `CSFA-7-1.1`'s `saving` kind and noting `"French text not checked"`), this cross-family run concurs that `CSFA-7-1.1.kind` (`saving`) is `ok`, newly identifies the 4 rule findings above, and completes the French bilingual pass across all 39 rules.

## Gap Calls & Design Plan v2 Debt

- Missing s. 2(2) definition rule for `'period of studies'` (limiting `CSFA-7-2`).
- Unencoded CSFA Regulations (all 19 encoded s. 2(2) terms, `prescribed`, s. 8(1)-(2) deferral regulations, s. 9.2(1)-(2) forgiveness conditions and prescribed day, para. 15(1)(j)/(k.1)-(k.3) regulations).
- Unencoded external statutes/provisions: CSFA s. 5, *Bank Act* ('financial institution'), *Privacy Act* s. 3 ('personal information', 'government institution'), *Canada Student Loans Act* (pre-s. 2 loan-year meanings), and *Budget Implementation Act, 2019, No. 1* s. 325 coming-into-force date and former s. 7(1)(a)-(b).
- Design Plan v2 marked debt: all 39 rules carry prose `conditions` pending Stage 4a `Cond` lifting.

## Not Checked

- `case law`: outside the packet by design
- `guidance divergence`: outside the packet (no administrative guidance consulted)
- `provisions outside the closure`: CSFA ss. 3–6.5, 10–19.1, 20, CSFA Regulations, *Bank Act*, *Privacy Act* s. 3, *Canada Student Loans Act*, and *Budget Implementation Act, 2019, No. 1* s. 325 / former s. 7(1)(a)-(b)
- `versions after the pinned date`: not checked (pinned to `lims:pit-date` `2026-03-26`, `lims:lastAmendedDate` `2026-03-26`, snapshot `855cdfc`)

## Bottom Line

35 of 39 rules (`307` of `312` fields) are `ok`. Two concrete defects (`CSFA-7-2.defLinks` missing `'period of studies'` under Pattern 17; `CSFA-9-2.conditions` circular/incomplete and `statement` missing gap note), one override-target defect (`CSFA-7-1.1.overrides` `forGreaterCertainty` targeting the preserved liability rather than `'7(1)'`), and one `RuleKind` escalation (`CSFA-9.2-2.kind` `applicationGate` vs `definition`) are reported for separate fix/adjudication PRs. No rules were edited in this verification run.
