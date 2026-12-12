# Verification Summary — `ei-regular-benefits`

- **Block:** `ei-regular-benefits` (`Regular benefits: qualification, rate and duration`, Employment Insurance Act, E-5.6)
- **Statement hash:** `stmt-8499d340`
- **Layer:** `second-reading` (independent blind bilingual verification run; `docs/rules-blocks.json` on `main` does not record the drafter's model family, recording only `holder: "djennings016"` and `"same model family as drafter"` in the prior second-reading entry, so this run is filed as `second-reading` per `docs/judge-prompt.md`)
- **Model family and version:** `Google Gemini` (`Gemini 4 Hydrogen`, High runner; isolated `Gemini Pro` statutory advisor on hard/borderline calls)
- **Same family as drafter?** `unknown` (drafter's model family is not recorded in `docs/rules-blocks.json` on `main`)
- **Date:** `2026-12-10`
- **Source version:** Employment Insurance Act (E-5.6) as consolidated `2026-06-18` (`lims:pit-date 2026-06-18`, `lims:lastAmendedDate 2026-06-18`, `lims:current-date 2026-06-21`), Justice Canada XML snapshot `855cdfc` (`2026-11-16`), English (`eng/acts/E-5.6.xml`) and French (`fra/lois/E-5.6.xml`)
- **Raw verdicts:** [google-gemini-4-hydrogen-2026-12-10.json](file:///Users/jessefederkiewicz/Library/Application%20Support/LeanLawBar/worktrees/gemini-judge-ei-regular-benefits-gemini/verifications/ei-regular-benefits/google-gemini-4-hydrogen-2026-12-10.json)

## Scope

- **Rules judged:** 46 of 46 (`EIA-6-1-INIT` through `EIA-50-1`)
- **Fields judged:** 368 of 368 (8 fields per rule: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`)
- **Bilingual pass (*R. v. Daoust*):** 46 of 46 rules checked against official EN and FR E-5.6 XML (43 `agree`, 1 `diverge-shared-meaning`, 2 `diverge-escalate`)
- **Anchor verification:** 0 anchor failures (every `wrong`, `missing`, and `contestable` verdict is anchored to a verbatim normalized substring of the official EN/FR XML)

## Mechanical Layers

- `python3 tools/check_golden.py --committed-only`: **PASS** (`GOLDEN CHECK PASSED (committed-only): every committed-file golden expectation reproduced`)
- `python3 tools/check_counts.py`: **PASS** (`COUNTS CHECK PASSED: counts.json agrees with every recountable CSV`)
- `python3 tools/rules_ei-regular-benefits.py`: **PASS** (`46 rules, 29 override edges (14 encoded, 15 unencoded), 25 definition links`; all quote, override-words, section, defLink, and formula checks pass)
- `python3 tools/comparators.py --rules results/ei-regular-benefits-rules.json --xml-en src-data/laws-lois-xml/eng/acts/E-5.6.xml --xml-fr src-data/laws-lois-xml/fra/lois/E-5.6.xml`: **PASS** (`comparator accounting: 6 formula rules, 0 unaccounted items`, exit 0)
- `python3 tools/accounting.py --rules results/ei-regular-benefits-rules.json --xml src-data/laws-lois-xml/eng/acts/E-5.6.xml` (no `accounting-vars-ei-regular-benefits.json` exists; run as diagnostic): **30 unaccounted items** (exit 1):
  - **1 true defect (`D1`):** `EIA-30-2` missing `defLinks` to `EIA-29` (Pattern 17; included as `defLinks = missing`).
  - **18 prose-table debt items (`N1`):** percentages in `EIA-7-2` (`8%–12%`), `EIA-7.1-1` (`6%, 8%–13%`), and `EIA-14-2` (`7%–12%`) (reflected as `amounts = missing`).
  - **10 `D1` scope/circular false positives:** 9 rules outside ss. 30–33 (`EIA-6-1-MAJ`, `EIA-6-1-MIN`, `EIA-7-2`, `EIA-8-2`, `EIA-12-2`, `EIA-18-1`, `EIA-25-1`, `EIA-27-1`, `EIA-36-1`) flagged for `employment -> EIA-29` (`s. 29` applies only `"For the purposes of sections 30 to 33"`; `s. 2(1)` governs elsewhere) and 1 circular self-definition flag on `EIA-8-1` (`qualifying period -> EIA-6-1-QP`).
  - **1 `T0` tool-whitespace false positive:** `EIA-26 [quote/T0]` due to `accounting.elem_text` inserting a space before `,` after `<XRefExternal>Canada Pension Plan</XRefExternal>`.
- `lake build CaLaw.Rules.EiRegularBenefits CaLaw.Rules.EiRegularBenefitsProperties` & `lake env lean tests/boundary/BoundaryEiRegularBenefits.lean`: **PASS** (10 golden cases, 3 worked fact-pattern theorems, 12 boundary theorems, 10 full-range property theorems, 0 `sorry`/`native_decide`; note `BoundaryEiRegularBenefits.lean` emits only `$0` and `$100,000` for `EIA-19-2` because the `90% * weeklyInsurableEarnings` threshold is non-literal, while Lean goldens test `$400`, `$900`, and `$1,000` on `$1,000` WIE).

## Summary Counts & Defects by Field and Class

- **Rules with all 8 fields `ok`:** 22 of 46
- **Field totals (368 fields):** `325 ok`, `12 wrong`, `11 missing`, `20 contestable`
- **By field:**
  - `kind`: `34 ok`, `1 wrong` (`EIA-7-6`), `11 contestable` (`EIA-7.1-1`, `EIA-18-1`, `EIA-19-1`, `EIA-27-1`, `EIA-30-1`, `EIA-31`, `EIA-32-1`, `EIA-33-1`, `EIA-36-1`, `EIA-37`, `EIA-50-1`)
  - `actor`: `38 ok`, `8 wrong` (`EIA-7-6`, `EIA-18-1`, `EIA-31`, `EIA-32-1`, `EIA-33-1`, `EIA-36-1`, `EIA-37`, `EIA-50-1` — pairing `prohibition` with a claimant/insured person rather than `the Commission`, or misclassifying `applicationGate`)
  - `statement`: `40 ok`, `2 wrong` (`EIA-8-2` drops `"incapable of work"` in para. (a); `EIA-25-1` drops `"at the claimant's own expense"` in para. (a) and the `"other than one referred to in paragraph 59(a) or (c)"` carve-out in subpara. (b)(i)), `4 contestable` (`EIA-12-2` `(14 to 45 weeks)` from unencoded Schedule I; `EIA-16-4` `55% + 25% = 80%` gloss; `EIA-19-1` EN `shall` vs FR `peut`; `EIA-42-1` EN `anticipated` omitted in FR)
  - `conditions`: `38 ok`, `6 missing` (`EIA-8-2`, `EIA-14-1-1`, `EIA-16-4`, `EIA-25-1`, `EIA-31`, `EIA-36-1`), `2 contestable` (`EIA-7-6` omits `"or end"`; `EIA-27-1` omits `"giving rise to the claim"`)
  - `amounts`: `43 ok`, `3 missing` (`EIA-7-2`, `EIA-7.1-1`, `EIA-14-2` — marked prose-table debt)
  - `formula`: `46 ok` (all 6 typed formulas mathematically verified; `EIA-14-2` prose-formula debt marked)
  - `overrides`: `42 ok`, `1 wrong` (`EIA-16-4` Edge 2 encodes regulatory fallback as `exception` instead of `subjectTo`), `1 missing` (`EIA-12-1` Edge 2 omits `ss. 12(2.1), (2.3), (4)-(4.5), (7)`), `2 contestable` (`EIA-10-2` and `EIA-30-1` encode yielding clauses as `exception` instead of `subjectTo`)
  - `defLinks`: `44 ok`, `1 missing` (`EIA-30-2` missing `EIA-29`, Pattern 17 / `accounting.py` D1), `1 contestable` (`EIA-14-4` omits mutual link to `EIA-14-2` table)
- **Gap calls:** 45 rule-level gap calls across unencoded Part I provisions, Schedules I/IV/V/VI, `ei-premiums-earnings` (ss. 2(1), 4, 5), `ei-special-benefits` (ss. 21–24), EI Regulations (SOR/96-332), 1942 Canada-U.S. Agreement, and case-law standards.
- **Escalations (5):**
  1. `EIA-7.1-1` `kind`: `penalty` vs `applicationGate` modifying s. 7(2) hours.
  2. `EIA-14-4` `defLinks`: bidirectional link to `EIA-14-2` table vs avoiding a mutual cycle.
  3. `EIA-18-1` (and ss. `31, 32(1), 33(1), 36(1), 37, 50(1)`) `kind`/`actor`: `prohibition` (requiring `actor: "the Commission"`) vs `applicationGate` (matching `EIA-13` and `EIA-49-1`).
  4. `EIA-19-1` bilingual divergence (*R. v. Daoust*): EN `"shall, as prescribed, be deducted"` / `"has earnings during"` vs FR `"peut, ainsi qu’il est prévu par règlement, être déduite"` / `"reçoit une rémunération à l’égard d’une période comprise dans"`.
  5. `EIA-42-1` bilingual divergence (*R. v. Daoust*): EN `"assigned, charged, attached, anticipated or given as security"` vs FR `"cédées, grevées, saisies ni données en garantie"` (omits `"anticipated"`).

## Disagreements with Prior Runs

Compared against `verifications/ei-regular-benefits/second-reading-2026-12-10.md` (read **only after** this run's raw verdicts JSON was finalized and written):

1. **`EIA-7-6` (`kind`, `actor`, `conditions`):** Prior run changed `kind` to `prohibition` (`actor: "an insured person"`) and approved `conditions`. This run judges `kind: wrong` (negative counterpart of `s. 7(2)` `applicationGate`), `actor: wrong` under `prohibition`, and `conditions: contestable` (drops `"or end"`).
2. **`EIA-18-1`, `EIA-31`, `EIA-32-1`, `EIA-33-1`, `EIA-36-1`, `EIA-37`, `EIA-50-1` (`kind`, `actor`; plus `conditions` on `31`, `36-1`):** Prior run approved `prohibition` with claimant actors; this run judges `kind: contestable` (`prohibition` vs `applicationGate` matching `EIA-13`/`EIA-49-1`), `actor: wrong` (norm-bearer mismatch under `prohibition`), and `conditions: missing` on `EIA-31` and `EIA-36-1` (`until` termination limbs omitted from `conditions`).
3. **`EIA-7.1-1`, `EIA-27-1`, `EIA-30-1` (`kind`; plus `27-1` `conditions`):** Prior run approved `penalty`; this run judges `kind: contestable` (`applicationGate` / disqualification vs ss. 38–39/41.1/65.1 penalties) and `EIA-27-1` `conditions: contestable` (drops `"giving rise to the claim"`).
4. **`EIA-8-2` (`statement`, `conditions`):** Prior run fixed `kind`/`actor` but missed the dropped causal requirement `"incapable of work"` (`"incapable de travailler"`) in para. (a) (`statement: wrong`, `conditions: missing`) and the `s. 59(c)/(d)` carve-out in `conditions`.
5. **`EIA-10-2`, `EIA-30-1` (`overrides`):** Prior run approved `exception`; this run judges `overrides: contestable` (`subjectTo` better captures subordination).
6. **`EIA-12-1` (`overrides`):** Prior run added `"12(3) to (6)"`; this run judges `overrides: missing` (still omits `ss. 12(2.1), (2.3), (4)-(4.5), (7)`).
7. **`EIA-12-2` (`statement`):** Prior run approved `statement`; this run judges `statement: contestable` (`"(14 to 45 weeks)"` resides in unencoded Schedule I and omits `ss. 12(2.1), (2.3)`).
8. **`EIA-14-1-1`, `EIA-16-4` (`conditions`):** Prior run approved `conditions: []`; this run judges `conditions: missing` (temporal 1997–2000 vs post-2000 trigger on `14(1.1)(b)`; `"if no percentage is prescribed"` on `16(4)`).
9. **`EIA-14-4` (`defLinks`):** Prior run's summary listed `EIA-14-4 (EIA-14-2)` as wired, but the committed rule carries only `["EIA-6-1-QP"]`; this run judges `defLinks: contestable` and escalates the mutual-link question.
10. **`EIA-16-4` (`statement`, `overrides`):** Prior run added Edge 2 (`exception -> prescribed percentage`) and approved `statement`; this run judges `overrides: wrong` (reversed polarity; should be `subjectTo`) and `statement: contestable` (`55% + 25% = 80%` commentary ignores `33%` parental rate and prescribed percentages).
11. **`EIA-19-1` (`kind`, `statement`) & `EIA-42-1` (`statement`):** Both runs identified the EN/FR divergences, but the prior run left `EIA-19-1` `duty`/`statement` as `ok` (with a note) and left `EIA-42-1` unflagged in the rule record; this run judges those fields `contestable` and escalates both under *R. v. Daoust*.
12. **`EIA-25-1` (`statement`, `conditions`):** Prior run added the `deeming` edge but missed that `statement` (`wrong`) and `conditions` (`missing`) drop `"at the claimant's own expense"` in `(a)` and the `"other than one referred to in paragraph 59(a) or (c)"` carve-out in `(b)(i)`.
13. **`EIA-30-2` (`defLinks`):** Prior run wired `EIA-29` to `30-1`, `31`, `32-1`, `33-1`, omitting `EIA-30-2`; this run (and `tools/accounting.py` D1) flags `defLinks: missing` (Pattern 17).
14. **Items covered here that were `notChecked` in the prior run:** `tools/accounting.py` diagnostic across all 46 rules, verification of `Schedule I` (`14–45 weeks`), `tests/boundary/BoundaryEiRegularBenefits.lean`, and `CaLaw/Rules/EiRegularBenefitsProperties.lean`.

## Corporate, Insolvency & Regulatory Intersections (Run Note)

- **Business transfers (`s. 29(b.1)(iii)`):** Refusal to continue employment after an employer's `"work, undertaking or business"` is transferred to another employer is deemed voluntary leaving at transfer, intersecting corporate M&A / asset sales.
- **Anti-alienation / insolvency protection (`s. 42(1)`):** Benefits are non-assignable, non-chargeable, and non-attachable (subject to `ss. 42(2)-(3)` Crown/government offsets), protecting benefits from creditors outside BIA/statutory recovery.
- **Corporate director liability (`s. 46.1`, unencoded Part I gap):** Section 46.1 imposes joint and several liability on corporate directors for certain employer/director penalties under ss. 38–39/46 (no CBCA or provincial Securities Act provisions appear in Part I ss. 6–55).

## Not Checked

- `case law`: outside the packet by design (availability, suitable employment, good cause, misconduct, just cause / no reasonable alternative, and s. 42(1) `"anticipated"`).
- `guidance divergence`: none consulted (Service Canada / EI Digest of Benefit Entitlement Principles not in packet).
- `provisions outside the closure`: unencoded Part I provisions (`ss. 6(2)-(5), 7.1(2.1)-(7), 8(4)-(5), 10(3)-(9), 10(11)-(15), 11(2)-(4), 12(2.1)-(8), 13.1, 14(3), 15, 16(2)-(3), 18(2), 19(3)-(4), 20(2), 25(2), 27(1.1), 28(2)-(7), 30(3)-(7), 32(2), 33(2), 34-35, 36(2)-(5), 38-41.1, 42(2)-(3), 43-47` including `s. 46.1` director liability, `48(2)-(3), 49(2)-(3), 50(2)-(10), 51-55`), Schedules I/IV/V/VI, adjacent blocks `ei-premiums-earnings` (`ss. 2(1), 4, 5`) and `ei-special-benefits` (`ss. 21-24`), *Employment Insurance Regulations* (SOR/96-332), and 1942 Canada-U.S. Agreement Article VI.
- `versions after the pinned date`: not checked (`lims:pit-date 2026-06-18`, `lims:current-date 2026-06-21`, snapshot `855cdfc`).
- `whether this run is cross-family`: `docs/rules-blocks.json` on `main` does not record the drafter's model family.

## Bottom Line

All 6 typed formulas and all Layer 0/2 mechanical checks pass, and 22 of 46 rules are `ok` across all 8 fields. However, 24 rules carry `12 wrong`, `11 missing`, and `20 contestable` field verdicts — led by two material statutory omissions (`EIA-8-2` dropping `"incapable of work"`, `EIA-25-1` dropping `"at the claimant's own expense"` and the `s. 59(a)/(c)` carve-out), a reversed-direction override edge (`EIA-16-4`), an incomplete `s. 12(1)` override list (`EIA-12-1`), one intra-slice `defLink` omission (`EIA-30-2 -> EIA-29`), missing `conditions` on conditional typed formulas/disentitlements (`EIA-14-1-1`, `EIA-16-4`, `EIA-31`, `EIA-36-1`), a systematic `kind`/`actor` tension across `EIA-7-6` and the 7 `prohibition`-kinded disentitlements, and two *R. v. Daoust* bilingual escalations (`EIA-19-1`, `EIA-42-1`). **No encoded rules were modified by this verification run.**
