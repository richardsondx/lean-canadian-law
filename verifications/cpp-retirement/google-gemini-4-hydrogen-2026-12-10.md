# Verification Run: `cpp-retirement` (Google Gemini 4 Hydrogen, 2026-12-10)

## Run Header

- **Block:** `cpp-retirement` — *Retirement pension* (*Canada Pension Plan*, R.S.C. 1985, c. C-8, Part II ss. 44–68)
- **Statement hash:** `stmt-1b40487f` (from `docs/rules-blocks.json` / claim issue `#113`)
- **Agent role:** Independent lawyer agent (blind bilingual verification run; `Gemini 4 Hydrogen` High runner + isolated `Gemini Pro` statutory advisor seeing only draft data, official EN/FR XML text, and `docs/rule-shape.md`)
- **Layer:** `second-reading` (`docs/rules-blocks.json` on `main` records `holder: "djennings016"` and `same model family as drafter` without naming the drafter's model family; filed as `second-reading` per `docs/judge-prompt.md` and `.github/PULL_REQUEST_TEMPLATE/verification.md`. If the drafter was not Google Gemini, this run qualifies as `cross-family-judge` Layer 4 and can be relabelled.)
- **Model family and version:** Google Gemini (`Gemini 4 Hydrogen`, High runner; `Gemini Pro` isolated advisor)
- **Date:** `2026-12-10`
- **Source version:** *Canada Pension Plan* (`C-8`), `lims:pit-date="2024-12-17"`, `lims:lastAmendedDate="2024-12-17"`, `lims:current-date="2026-10-19"`, consolidation `2026-10-20`, from `src-data/laws-lois-xml` snapshot `855cdfc` (`2026-11-16`), English (`eng/acts/C-8.xml`) and French (`fra/lois/C-8.xml`). Note: the prior `second-reading` registry entry cites `lims:pit-date 2026-06-18`, whereas `C-8.xml` carries `2024-12-17`.
- **Scope:** 32 of 32 rules, 256 of 256 fields (`kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`), full English and French bilingual pass (*R. v. Daoust*), blind to `verifications/cpp-retirement/second-reading-2026-12-10.md` until our raw JSON verdicts were written.
- **Raw verdicts artifact:** [google-gemini-4-hydrogen-2026-12-10.json](google-gemini-4-hydrogen-2026-12-10.json)
- **No rules modified:** `tools/rules_cpp-retirement.py`, `results/cpp-retirement-rules.json`, `CaLaw/Rules/CppRetirement.lean`, and prior verification files remain untouched.

## Mechanical Layers (Layers 0–2)

- `python3 tools/check_golden.py --committed-only`: `GOLDEN CHECK PASSED (committed-only): every committed-file golden expectation reproduced (0 fault(s) moved to the table class, listed above)`
- `python3 tools/check_counts.py`: `COUNTS CHECK PASSED: counts.json agrees with every recountable CSV`
- `python3 tools/rules_cpp-retirement.py`: `C-8 retirement pension regime: 32 rules, 38 override edges (23 encoded, 15 unencoded), 37 definition links, rendered CppRetirement.lean; all quote, override-words, section, defLink and formula checks pass`
- `python3 tools/comparators.py --rules results/cpp-retirement-rules.json --xml-en src-data/laws-lois-xml/eng/acts/C-8.xml --xml-fr src-data/laws-lois-xml/fra/lois/C-8.xml`: `comparator accounting: 6 formula rules, 0 unaccounted items`
- `python3 tools/accounting.py --rules results/cpp-retirement-rules.json --xml src-data/laws-lois-xml/eng/acts/C-8.xml` (no `--vars` file exists for `cpp-retirement`): `accounting: 32 rules, 15 unaccounted items` (exit `1`), all 15 `overrides/T1` (`trigger 'deemed'`):
  - `CPP-44-1` (×6): passive `"is deemed to have become disabled"` references in unencoded paragraphs `(b)`, `(e)`, `(h)` (false positives on unencoded paragraphs).
  - `CPP-48-2` (×2): passive `"is deemed to have become disabled"` references in subparagraphs `(a)(i)` and `(i.1)` (false positives).
  - `CPP-51-1` (×7): passive `"deemed by section 52 [52.1 / 52.2]"` and `"was deemed to have become disabled"` references (false positives).
- `lake build CaLaw.Rules.CppRetirement CaLaw.Rules.CppRetirementProperties` and `lake env lean tests/boundary/BoundaryCppRetirement.lean`: exited `0` (8 golden cases, 3 worked fact patterns, 12 boundary theorems, 10 full-range properties; `grep` confirms zero `sorry` or `native_decide`).
- Mechanical anchor verification on our raw JSON: `0` anchor failures across all non-`ok` fields.

## Verdict Summary & Defect Counts

Across **32 rules (256 fields)**:
- **9 of 32 rules** are `ok` on all 8 fields (`CPP-45-1`, `CPP-47`, `CPP-49p1`, `CPP-49p2`, `CPP-50`, `CPP-50p1`, `CPP-50p2`, `CPP-66p1-1`, `CPP-67-4`).
- **Totals:** `209 ok`, **`18 wrong`**, **`11 missing`**, **`18 contestable`** (`47` non-`ok` fields across `23` rules; `0` anchor failures).

| Field | `ok` | `wrong` | `missing` | `contestable` | Non-`ok` rules |
| --- | ---: | ---: | ---: | ---: | --- |
| `kind` | 28 | 1 | 0 | 3 | `wrong`: `CPP-60-2`; `contestable`: `CPP-45-2`, `CPP-46-8`, `CPP-48-2` |
| `actor` | 28 | 2 | 0 | 2 | `wrong`: `CPP-60-1`, `CPP-60-2`; `contestable`: `CPP-45-2`, `CPP-48-2` |
| `statement` | 16 | 10 | 0 | 6 | `wrong`: `CPP-45-2`, `CPP-46-2`, `CPP-46-3`, `CPP-48-2`, `CPP-49`, `CPP-51-1`, `CPP-60-2`, `CPP-65-1`, `CPP-67-1`, `CPP-67-2`; `contestable`: `CPP-46-1`, `CPP-46-3-1`, `CPP-46-7`, `CPP-48p1`, `CPP-48p2`, `CPP-67-3-1` |
| `conditions` | 24 | 4 | 4 | 0 | `wrong`: `CPP-46-8`, `CPP-48-2`, `CPP-60-2`, `CPP-67-2`; `missing`: `CPP-46-2`, `CPP-46-6`, `CPP-48p1`, `CPP-48p2` |
| `amounts` | 29 | 0 | 3 | 0 | `missing`: `CPP-46-4`, `CPP-48-2`, `CPP-51-1` |
| `formula` | 30 | 0 | 0 | 2 | `contestable`: `CPP-48p1`, `CPP-48p2` |
| `overrides` | 25 | 1 | 1 | 5 | `wrong`: `CPP-48-1`; `missing`: `CPP-48-2`; `contestable`: `CPP-44-1`, `CPP-51-1`, `CPP-60-1`, `CPP-60-2`, `CPP-68` |
| `defLinks` | 29 | 0 | 3 | 0 | `missing`: `CPP-46-4`, `CPP-46-6`, `CPP-46-7` |

### Key Substantive Defects & Findings

1. **Non-existent statutory citation & misstated formula inputs (`CPP-51-1`, `CPP-45-2`):**
   - `CPP-51-1` (`statement` `wrong`): Cites non-existent **`"s. 43.1 MPEA"`** (`s. 43.1` does not exist in `C-8.xml`; *Maximum Pensionable Earnings Average* is defined in **`s. 42(1)`**), over-generalizes MPEA as a `"5-year average YMPE"` (it is 3-year before 1998 or for pre-1933 births, 4-year for 1998, and 5-year only after 1998), and collapses `B(a)`'s `(C/D) × (E/F)` into `"YMPE wage-indexing ratio"`. Also missing `12`, `72`, and `60` in `amounts` and disability carve-out edges in `overrides`.
   - `CPP-45-2` (`statement` `wrong`; `kind`/`actor` `contestable`): Describes multiplicand `(a)` as `"the prior unadjusted monthly amount"`, conflating `(a)` with `s. 45(1)`'s unadjusted `"basic amount"` (`"without regard to subsection (2)"`), whereas `(a)` is `"the amount that would have been payable for that month if no adjustment had been made under this section with respect to that following year"` (which includes all prior years' cumulative `s. 45(2)` adjustments).

2. **Misstated statutory scope, weights, and cross-references (`CPP-46-2`, `CPP-46-3`, `CPP-48-1`, `CPP-48-2`, `CPP-49`, `CPP-65-1`, `CPP-67-1`, `CPP-67-2`):**
   - `CPP-46-2` (`statement` `wrong`, `conditions` `missing`): Claims para. `46(1)(a)` is blended over `"pre- and post-division contributory months"` instead of disability-excluded months vs `s. 49` contributory-period months, narrows `"reduces the retirement pension otherwise payable"` to `"reduces the base retirement pension"`, and omits `"approved either before or after the commencement of the retirement pension"` in `conditions`.
   - `CPP-46-3` (`statement` `wrong`): Conflates `"becomes payable after December 31, 1986 and before January 1, 2011"` with `"commencing"`, and omits naming the `s. 46(1)` or `(2)` basic monthly amount as the base adjusted.
   - `CPP-48-1` (`overrides` `wrong`): `overrides[0].note` falsely labels `ss. 48(3)-(4)` as `"general 17% drop-out"` (`48(3)` is the over-age-65 drop-out; `48(4)` is a tiered `15%`/`16%`/`17%` general drop-out subject to `48(5)`), and `overrides[1]` bundles `"48(3) and (4)"`.
   - `CPP-48-2` (`statement` `wrong`, `conditions` `wrong`, `amounts` `missing`, `overrides` `missing`, `kind`/`actor` `contestable`): Cites `"subparas. (i)-(ii)"` omitting **`subpara. (i.1)`** (`24 months`), drops `"calculated without regard to subsections (3) and (4)"` from `conditions[1]` and `statement`, leaves `amounts` empty (missing `48`, `24`, `36`), and leaves `overrides` empty (missing `48(3)-(4)` exclusions and `"shall be read as"` substitutions).
   - `CPP-49` (`statement` `wrong`): Mislabels para. `(d)` as `"child-rearing drop-out months"` (it excludes post-1977 family-allowance months in years where base UPE `<=` basic exemption) and omits para. `(a)` (pre-1987 end rule) despite encoding `65` in `amounts`.
   - `CPP-65-1` (`statement` `wrong`): Falsely describes `ss. 65(2)-(3)` as `"tax/overpayment recovery"` — `s. 65(2)` authorizes deductions/payments to a provincial or municipal authority for welfare/assistance advances, and `s. 65(3)` to an approved disability income program administrator.
   - `CPP-67-1` (`statement` `wrong`): States `"reaching age 65 before Jan 1, 1987"` instead of `"commences to be payable before January 1, 1987"` (a Dec 1986 65th birthday shifts to Jan 1987 under `s. 2(2)`), and omits `67(1)(b)`'s `s. 55` third prong.
   - `CPP-67-2` (`statement` `wrong`, `conditions` `wrong`): Interpolates `"(and before Jan 1, 2012)"` into `s. 67(2)`'s own text and omits paras. `(d)` (age 65 if not ceased work), `(f)` (age 70 if applied after 70), and `(g)` (Jan 1987 transition).

3. **Deontic kind, actor, `defLinks`, and branch/condition omissions (`CPP-60-1`, `CPP-60-2`, `CPP-46-4`, `CPP-46-6`, `CPP-46-7`, `CPP-46-8`, `CPP-48p1`, `CPP-48p2`):**
   - `CPP-60-2` (`kind`/`actor`/`statement`/`conditions` `wrong`, `overrides` `contestable`): Tagged `permission` with actor `"the estate, representative, heir, or prescribed person of a deceased contributor"`, whereas `"may be approved in respect of that month only if"` gates/conditions Ministerial approval and the text covers `"a deceased person"` (`"une personne décédée"`), not only contributors; omits `"in respect of that month"`.
   - `CPP-60-1` (`actor` `wrong`, `overrides` `contestable`): Omits the Minister (who approves payment under `60(7)` and is bound by `"No benefit is payable"`), targets only `44(1)`, and omits mentioning `s. 60(1.2)-(1.3)` age-70+ Ministerial waiver.
   - `CPP-46-4` (`amounts`/`defLinks` `missing`), `CPP-46-6` (`conditions`/`defLinks` `missing`), `CPP-46-7` (`defLinks` `missing`, `statement` `contestable`): Omit `1` (`F2` cap) in `46(4)`, omit `defLinks` to `CPP-46-3`/`CPP-46-3-1` (`46(4)`, `46(6)`) and `CPP-46-3-1` (`46(7)`), omit the increase-attributable-to-division condition in `46(6)`, and omit `"or the methods of calculating them"` in `46(7)`.
   - `CPP-46-8` (`conditions` `wrong`, `kind` `contestable`): Omits `"the lieutenant governor in council of each of"` and `"to the making or repeal of the regulations"`.
   - `CPP-48p1` & `CPP-48p2` (`conditions` `missing`, `statement`/`formula` `contestable`): Omit the `<= 480` vs `> 480` months branch condition and collapse `(a)`'s `total` input into `best480FirstAddPE`/`best480SecondAddPE` without marking that debt.

## Bilingual Pass (*R. v. Daoust*), Escalations, Guidance & Gap Calls

- **Bilingual pass (32 of 32 rules):** 29 `agree`, 1 `diverge-shared-meaning` (`CPP-46-4`: EN `"immediately following the division"` / `"first became payable"` vs FR `"après le partage"` / `"a commencé à être payable"`), and **2 `diverge-escalate`**:
  1. `CPP-67-3-1` (`67(3.1)(b)-(c)`): EN tests age 65 `"when they applied"`, whereas FR tests `"au moment de la réception"` (`(b)`) and `"avant la réception"` (`(c)`) — an irreconcilable temporal divergence plus an internal FR boundary seam (`au moment de` vs `avant`).
  2. `CPP-51-1` (`51(1)` `B(a)`): (i) EN `"did not commence before January 1, 1998"` vs FR `"que sa pension de retraite devient payable après le 31 décembre 1997"` (non-retired decedents); and (ii) EN `C` `"a benefit first became payable"` vs FR `"une pension d'invalidité lui est, pour la première fois, devenue payable"` (*R. v. Daoust* narrower FR `disability pension`).
- **Escalations (5):** `CPP-45-2` (`duty`/`the Minister` vs `definition`/`the Act`), `CPP-48-2` (`permission`/`the Minister` vs `definition`/`the Act`), `CPP-51-1` (2 bilingual divergences in `B(a)`), and `CPP-67-3-1` (bilingual divergence in `(b)-(c)`).
- **Guidance notes (3):** `CPP-46-3-1` (`(early reduction / late enhancement, interval deemed <=5 years)`), `CPP-46-7` (`(-0.6%/mo early, +0.7%/mo late)` and `(60 months: ages 60 to 70)`), and `CPP-66p1-1` (`(CPP Regulations: 6 months, named gap)`) import external regulatory/practice knowledge not present in `C-8.xml`.
- **Gap calls (23 rule-level entries):** Notably unencoded Part II provisions affecting retirement pensions directly: **`s. 2(2)`** (age deemed reached at the beginning of the month *following* the birthday month — shifts `44(1)`, `46`, `49`, `67` by 1 month), **`s. 42(1)`** (`MPEA`, `basic number of contributory months`, `Minister`, `family allowance recipient`, `wholly or substantially`), **`s. 43`** (`Pension Index`), **`s. 46(5)`**, **`s. 46(9)`** (`113.1(14)` amendment lock), **`ss. 48(3)-(5)`**, **`s. 51(1.1)`** (2019–2022 phase-in multipliers `"Despite subsection (1)"`), **`ss. 51(2)-(3)`**, **`ss. 51.1-53.6`**, **`ss. 60(1.1)-(1.3)`** (including age-70+ waiver of application), **`ss. 60(2.1)-(12)`**, **`ss. 61-62`** (`s. 62(2)` deemed-payable timing), **`ss. 65(1.1)-(3)`**, **`s. 65.1`**, **`ss. 66`**, **`ss. 66.1(1.1)-(2)`**, **`s. 67(3)` & `(3.2)`**, **`ss. 77-80`** (CPP/QPP pro-ration `"notwithstanding anything in this Part"`), and `CPP Regulations` (`C.R.C., c. 385`).
- **CBCA / provincial Securities Acts intersection note:** `cpp-retirement` governs federal statutory retirement pensions under `C-8` Part II (`ss. 44–68`) and has no direct intersection with the *Canada Business Corporations Act* (CBCA) or provincial Securities Acts, beyond `s. 65(1)`'s statutory voiding of assignments/charges/security interests over CPP benefits in commercial credit/collateral transactions.

## Disagreements with Prior Run (`second-reading-2026-12-10.md`)

The prior blind `second-reading` run (`verifications/cpp-retirement/second-reading-2026-12-10.md`) reported 21 findings all fixed before commit and effectively cleared the committed 32 rules with zero remaining defects (and listed `s. 43.1` as an unencoded CPP provision and `s. 51(1)` `B(a)` `C` EN/FR as `"functionally equivalent in context"`). This independent run disagrees across **23 rules (47 non-`ok` fields)**, most notably:
1. **`CPP-51-1` (`statement`):** Prior run accepted and named `"s. 43.1 MPEA"` as a gap; `s. 43.1` does not exist in `C-8.xml` (`MPEA` is `s. 42(1)` and is 3/4/5-year, not always 5-year), and `B(a)` contains two unflagged EN/FR divergences (`"did not commence before January 1, 1998"` vs `"devient payable après le 31 décembre 1997"`, and `"a benefit"` vs `"une pension d'invalidité"`).
2. **`CPP-65-1` (`statement`):** Prior run cleared `CPP-65-1`, missing that `statement` falsely calls `ss. 65(2)-(3)` `"tax/overpayment recovery"` (they concern provincial/municipal welfare advances and approved disability-program payments).
3. **`CPP-46-2` (`statement`, `conditions`):** Prior run cleared `CPP-46-2` after adding `CPP-49` and `overrides`, missing that `statement` misstates the blending weights as `"pre- and post-division contributory months"`.
4. **`CPP-60-2` (`kind`, `actor`, `statement`, `conditions`, `overrides`):** Prior run cleared `CPP-60-2`, missing the narrowing of `"deceased person"` to `"deceased contributor"` across three fields and the `permission` vs `applicationGate`/`power` error.
5. **`CPP-48-2` (`statement`, `conditions`, `amounts`, `overrides`, `kind`, `actor`):** Prior run missed `subpara. (i.1)` (`24 months`), the dropped `"calculated without regard to subsections (3) and (4)"` qualifier, empty `amounts` (`48`, `24`, `36`), and empty `overrides`.
6. **`CPP-48-1`, `CPP-45-2`, `CPP-49`, `CPP-67-1`, `CPP-67-2`, `CPP-46-3`, `CPP-46-4`, `CPP-46-6`, `CPP-46-7`, `CPP-46-8`, `CPP-48p1`, `CPP-48p2`, `CPP-60-1`, `CPP-68`:** Prior run cleared these rules, whereas our pass identifies anchored misstatements, wrong notes (`"general 17% drop-out"`), interpolated cutoffs (`"(and before Jan 1, 2012)"`), missing `defLinks` (`CPP-46-3`/`CPP-46-3-1`), missing `amounts` (`1`, `12`, `72`, `60`), missing conditions (`46(6)`, `48.1`, `48.2`, `46(8)` LGIC), and unflagged `s. 46(4)` EN/FR nuances.
7. **Source version pin:** Prior run records `lims:pit-date 2026-06-18`; `C-8.xml` in `src-data/laws-lois-xml/` carries `lims:pit-date="2024-12-17"`.

## Bottom Line

The 6 typed formulas (`CPP-45-2`, `CPP-46-1`, `CPP-46-3-1`, `CPP-48p1`, `CPP-48p2`, `CPP-51-1`) pass Layer 0–2 mechanical, comparator, boundary, and property-proof checks as encoded, **but the block is NOT clean at the rule-text layer (`18 wrong`, `11 missing`, `18 contestable` of `256` fields; `9/32` rules clean across all 8 fields)**. Returning the anchored defects (notably `CPP-51-1` `s. 43.1`, `CPP-65-1` `ss. 65(2)-(3)`, `CPP-46-2` weights, `CPP-60-2` `"deceased person"`, `CPP-48-2` `subpara. (i.1)` & non-circularity qualifier, `CPP-48-1` override note, `CPP-45-2` `(a)` phrasing, `CPP-49(d)`, `CPP-67-1`, and `CPP-67-2`) and the 5 escalations for drafter fixes and Layer 6 adjudication in separate PRs.
