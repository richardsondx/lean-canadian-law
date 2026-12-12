# Pre-PR Cross-Family Blind Bilingual Audit: `ita-partnerships-trusts`

- **Block:** `ita-partnerships-trusts` (Income Tax Act, `I-3.3`, ss. 96–108; extending `pilot-ita` s. 104(2))
- **Claim issue:** #93 (`Statement hash: stmt-06a3479a`)
- **Drafter:** Google Gemini (Antigravity)
- **Independent cross-family blind judge:** Anthropic Claude Fable 5.2 (`claude-fable-5-2`) via Claude Code CLI
- **Date:** 2026-12-12
- **Source XML:** Justice Canada `I-3.3.xml` (both `eng/acts/I-3.3.xml` and `fra/lois/I-3.3.xml`, `lims:pit-date` 2026-06-18, `current-date` 2026-10-29)

## Final Programmatic Block Counts

- **Total rules:** 196 (128 definition, 23 permission, 20 duty, 18 applicationGate, 4 prohibition, 2 penalty, 1 power)
- **Override edges:** 313 (75 resolved inside the block, 238 marked unencoded)
- **Definition links:** 221
- **Typed `Expr` formulas:** 50
- **Lean kernel theorems:** 49 in `CaLaw/Rules/PartnershipsTrusts.lean` (13 closing/partition theorems, 16 combination-edge theorems, 16 golden theorems, 4 interaction theorems), 21 public (28 total) in `CaLaw/Rules/PartnershipsTrustsProperties.lean`, and 106 in `tests/boundary/BoundaryPartnershipsTrusts.lean`

## Pass 1 — Full 5-Sitting Blind Bilingual Reading (All 196 Rules)

All 196 rules were read blind in 5 untruncated EN+FR XML sittings (`s1`: ss. 96–98.2 [54 rules], `s2`: ss. 99–103 [21 rules], `s3`: s. 104 [53 rules], `s4a`: ss. 105–107.3 [37 rules], `s4b`: ss. 107.4–108 [31 rules]):

- **Pass 1 field verdicts (1568 fields):** 1392 `ok`, 11 `wrong`, 63 `missing`, 102 `contestable`, 0 anchor failures; 22 rules flagged with bilingual notes/divergences.
- **Key Pass-1 defects caught and fixed:**
  - `ITA-96-9`: fixed reversed tier direction in s. 96(9)(b) (members of the upper-tier particular partnership are deemed members of the lower-tier other partnership).
  - `ITA-96-1.3` & `ITA-106-1`: renamed formula variables from `prior*Deductions` to `prior*DeductibleAmounts` and updated conditions to match statutory `"were deductible"` / `"étaient déductibles"` (Pattern 26).
  - `ITA-108-6`: corrected `subjectTo` target from `"104(4)(a)"` to internal `"108(6)(b)"` (protecting para. 104(4)(a.1)).
  - `ITA-107.4-QD-3-INT`: removed surplus `ITA-108-1-CA` link (s. 108(1) `"cost amount"` expressly excludes s. 107.4), defined `A`, `B`, `C`, `D` explicitly in statement, and added individual deeming edges for paras. `(j)(ii)`, `(m)`, `(n)`.
  - `ITA-96-1.1`, `ITA-98.1-2`, `ITA-99-2`: removed spurious `subjectTo` edges on `"but for subsection 98(1)"` counterfactual references.
  - `ITA-104-4-AA` & `ITA-104-5.8`: widened `"incurred to avoid"` to `"one of the purposes"`, restored `"(other than a trust)"` in para. `(a.4)` and `"reasonable to conclude"` in para. `(a.3)`, added para. `(a.3)` day-end deeming edge, and added all missing exception edges (`104(4)(a)`, `104(4)(a.2)`, `104(5)`, `104(5.1)`, `104(5.2)`) on `ITA-104-5.8`.
  - Added all missing per-target override edges (`ITA-96-1`, `ITA-98.1-1`, `ITA-104-23`, `ITA-108-1-CA`), individual secondary deeming edges (`ITA-98-3`, `ITA-98-5`, `ITA-100-2.1`, `ITA-104-13.4`, `ITA-104-21.2-B`, `ITA-104-27`, `ITA-107-2.1`, `ITA-107.1-DIST`, `ITA-107.4-QD-3-ATTR`), missing `defLinks`, and full bilingual notes (including verified `s. 51(1)` EN `(f)` = FR `d)` folding, `s. 98(3)(c)(i.1)` EN vs FR cost-amount divergence, `s. 103(1.1)` EN plural vs FR singular divergence, `s. 104(7.02)` estate vs `fiducie`, `s. 104(27)(d)(ii)` counterfactual vs conditional, `s. 106(1)` cost vs `prix payé`, and `s. 108(1.1)` FR clerical typo `104(134)b.1)(iii)`).

## Pass 2 — Post-Fix Blind Re-Judgment (72 Modified Rules)

All 72 modified rules were re-judged blind in 2 untruncated EN+FR sittings (`p2a`: 36 rules, `p2b`: 36 rules):
- **`p2a` (36 rules, ss. 96–104):** **0 `wrong`, 0 `missing`** (277 `ok`, 11 `contestable`), all 10 bilingual divergences faithfully recorded.
- **`p2b` (36 rules, ss. 104–108):** **34/36 completely clean**; caught 2 final `defLinks` items (`ITA-107-3.1` surplus `ITA-108-1-CA` link since s. 108(1) excludes s. 107(3.1); `ITA-104-14` missing `ITA-108-1-TRUST` link) plus minor wording polish (exact verbatim FR wording on `ITA-96-6-A`, s. 12(10.2) note on `ITA-104-6-B`, `ITA-104-21.2-B` condition, `ITA-104-21.23` FR element C note, `ITA-107-1-C` parenthetical clarity, `ITA-107-2-B-OTH` deeming words, `ITA-108-1-CA` `107.4(3)(j)` edge). All applied cleanly and rebuilt.

## Mechanical Scan Adjudications

1. **`tools/accounting.py`:** `accounting: 196 rules, 251 unaccounted items` (`defLinks/D1`: 227, `overrides/T1`: 18, `formula/T4`: 1, `amounts/N1`: 5).
   - `defLinks/D1` (227): mechanical false positives where `accounting.py` indexes `"definition X in"` inside descriptive quotes (`disposition` on `ITA-107-2.1`, `personal trust` on `ITA-108-6`, `trust` on `ITA-107.1-DIST`/`107.4-QD-1`/`107.4-QD-4`, `cost amount` on `ITA-107-1-E`, `losses` from `s. 103(2)` on non-s.103 rules).
   - `overrides/T1` (18): mechanical false positives from sibling-branch rule splits (`98(3)`, `98(5)`, `98.1(1)`, `107(2)`), descriptive cross-references (`"is deemed by subsection (21)"`), and internal condition text (`"where paragraph (a) does not apply"`).
   - `formula/T4` (1): sibling-branch split on `ITA-107-2` (`"the amount, if any"` lives in `107(2)(b)`/`(c)`, encoded with `excess` on `ITA-107-2-B-CAP`, `ITA-107-2-B-OTH`, and `ITA-107-2-C`).
   - `amounts/N1` (5): `accounting.py`'s fraction matcher for `3/4`, `2/3`, `1/2` in `ITA-96-1.71` and `1/4` (`1/4 of 1%` = `1/400`) in `ITA-96-6-A`/`ITA-96-6-B`; all are carried in `amounts`, `statement`, and (for `96(6)`) typed `Expr` formulas.
2. **`tools/comparators.py` (EN + FR):** `comparator accounting: 50 formula rules, 9 unaccounted items` — all 9 adjudicated as mechanical phrasing false positives:
   - `ITA-96-2.3` (EN + FR `C1`): literal `0` corresponds to statutory `"nil"` / `"zéro"`, whereas `comparators.py` matches `$0`.
   - `ITA-98-1-C`, `ITA-98.1-1-C`, `ITA-100-1.5` (EN `C3`): statutory prose `"where (i) exceeds (ii), the amount of the excess"` and `"the amount by which ... exceeds"` are non-negative without `"if any"`.
   - `ITA-96-6-A`, `ITA-96-6-B` (FR `C1`): FR `"ne dépassant pas 8 000 $"` not in `comparators.py`'s French cap table (EN passed clean).
   - `ITA-104-21.3` (FR `C3`): FR `"la somme éventuelle obtenue par la formule"` not in `comparators.py`'s French floor table (EN `"the amount, if any, determined by the formula"` passed clean).
   - `ITA-107.4-QD-2.1` (FR `C1`): FR `"le moins élevé de 200 $ et de"` not in `comparators.py`'s French cap table (EN `"lesser of $200 and"` passed clean).
3. **`tools/boundary.py`:** `boundary suite: 106 theorems over 50 formula rules`, `lake env lean tests/boundary/BoundaryPartnershipsTrusts.lean` exits `0`.
   - **Disclosed discrimination gap (4 nodes):** `ITA-96-6-A` and `ITA-96-6-B` `lesser 8000` flip and shift are not discriminated by `boundary.py`'s generated points because `100 * lateMonths` requires `lateMonths >= 80` to cross `$8,000`; both the `$8,000` crossover (`lateMonths = 80`) and cap binding (`lateMonths = 90`) are directly proved in `CaLaw/Rules/PartnershipsTrusts.lean` (`combo_late_97_2_penalty_exact_cap_at_80_months`, `golden_fp2_late_97_2_penalty_8000_cap_binds`) and over all positive-denominator inputs in `CaLaw/Rules/PartnershipsTrustsProperties.lean` (`late97_2Penalty_le_8000`).
