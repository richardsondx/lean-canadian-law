# Independent Blind Bilingual Verification — `ita-ccb`

- **Block:** `ita-ccb` (Income Tax Act, `I-3.3`: Canada Child Benefit, ss. 122.6–122.64)
- **Statement hash:** `stmt-4f99a600`
- **Date:** 2026-12-10
- **Reviewer:** Lawyer agent, two independent blind bilingual (EN/FR) sittings (rules 1–28 and 29–57), Google Gemini (contributed run, `djennings016`). Filed as `second-reading` (same model family as drafter `muzammilrahimi`).
- **Source version:** Income Tax Act (`I-3.3`), Justice Canada XML snapshot `855cdfc` (`lims:pit-date 2026-06-18`, `current-date 2026-10-29`), English and French.
- **No rules were modified by this run.**

## Summary Tally
- **Rules judged:** `57 / 57` (`53` ok on all 8 fields)
- **Fields judged:** `456 / 456` (`452 ok`, `0 wrong`, `2 missing`, `2 contestable`; `0` anchor failures)
- **By field:**
  - `kind`, `actor`, `statement`, `conditions`, `amounts`, `overrides`: all `57 / 57 ok`
  - `formula`: `55 ok`, `2 contestable` (`ITA-122.61-1-A`, `ITA-122.61-1-M` bare `sub` vs mandatory `s. 257` nil floor)
  - `defLinks`: `55 ok`, `2 missing` (`ITA-122.61-1.2-LOW`, `ITA-122.61-1.2-HIGH` omit `ITA-122.62-7B`)
- **Bilingual pass (*R. v. Daoust*):** `56 agree`, `1 diverge-escalate` (`ITA-122.6-EI` para. `(e)(ii)`).

## Layer 0–2 Mechanical Checks
- `tools/rules_ita-ccb.py`: `57 rules (45 definitions), 47 override edges (24 resolved inside the block, 23 marked unencoded), 24 combination theorems; all quote, override-words and section checks pass`.
- `tools/comparators.py` (EN/FR): `27 formula rules, 2 unaccounted items` (same EN/FR C3 floor flags on `s. 122.63(3)` `'exceeds ... the excess'` already noted in registry).
- `tests/boundary/BoundaryCanadaChildBenefit.lean` and `lake build CaLaw`: clean.

## Anchored Findings (0 `wrong`, 2 `missing`, 2 `contestable`)

1. **`ITA-122.61-1-A` (`formula`: `contestable`)**
   - **Reason:** Uses bare subtraction `sub(valE, valQ)` rather than floored `excess(valE, valQ)`. While `s. 122.61(1)` prints `'E − Q'` without `'the amount, if any'`, `s. 257` (`ITA-257`, which carries no typed formula) mandatorily deems any negative result of an algebraic formula to be nil; bare `sub` evaluates negative base CCB amounts whenever `Q > E`.
   - **Anchor (EN):** `"if the amount or number when so determined or calculated would, but for this section, be a negative amount or number, it shall be deemed to be nil."`

2. **`ITA-122.61-1-M` (`formula`: `contestable`)**
   - **Reason:** Uses bare subtraction `sub(valN, valO)` rather than floored `excess(valN, valO)`. Under `s. 257`, negative CDB amounts are mandatorily deemed nil; bare `sub` evaluates negative CDB amounts whenever `O > N`, which if summed into `(A + M)/12` would claw back base CCB.
   - **Anchor (EN):** `"if the amount or number when so determined or calculated would, but for this section, be a negative amount or number, it shall be deemed to be nil."`

3. **`ITA-122.61-1.2-LOW` (`defLinks`: `missing`)**
   - **Reason:** Includes `ITA-122.62-5B` and `ITA-122.62-6B` (death/separation adjusted-income deemings for `s. 122.61(1.2)`) but omits `ITA-122.62-7B`, which equally applies to determining an overpayment under `s. 122.61(1.2)` by deeming a new cohabiting spouse at the end of the base taxation year.
   - **Anchor (EN):** `"for the purpose of determining the amount deemed under subsection 122.61(1) or (1.2) to be an overpayment arising in that first month and any subsequent month on account of the eligible individual’s liability under this Part for the base taxation year in relation to that first month, the taxpayer is deemed to have been the eligible individual’s cohabiting spouse or common-law partner at the end of the base taxation year in relation to that month."`

4. **`ITA-122.61-1.2-HIGH` (`defLinks`: `missing`)**
   - **Reason:** Same as `ITA-122.61-1.2-LOW`: includes `ITA-122.62-5B` and `ITA-122.62-6B` but omits `ITA-122.62-7B`.
   - **Anchor (EN):** `"for the purpose of determining the amount deemed under subsection 122.61(1) or (1.2) to be an overpayment arising in that first month and any subsequent month on account of the eligible individual’s liability under this Part for the base taxation year in relation to that first month, the taxpayer is deemed to have been the eligible individual’s cohabiting spouse or common-law partner at the end of the base taxation year in relation to that month."`

## Escalations (2)
1. **`ITA-122.6-EI` (`s. 122.6` `'eligible individual'` para. `(e)(ii)` — EN/FR divergence):** EN names only `"a temporary resident within the meaning of the Immigration and Refugee Protection Act"`, whereas FR explicitly adds `"ou titulaire d’un permis de séjour temporaire"` (temporary resident permit holder, IRPA s. 24). The encoding notes the divergence in statement/conditions (`ok`), and the substantive scope under *R. v. Daoust* is escalated.
2. **`ITA-122.61-1-A` & `ITA-122.61-1-M` (`sub` vs `excess` under `s. 257`):** Provision-literal `sub` (matching `s. 122.61(1)` printed text and text-level comparator accounting) vs operative-law `excess` (enforcing `s. 257`'s mandatory non-negativity floor inside the Lean kernel).

## Explicitly Not Checked
- Case law (outside the packet by design).
- CRA administrative guidance and folios.
- Unencoded external ITA provisions (`ss. 3, 20(1)(ww), 40(3.21), 56(1)(q.1), 56(6), 60(y)/(z), 63, 70(2), 79, 104(23), 117.1(4), 118(1), 118.3, 122.2(2), 128(2)(e), 149(1)(a)-(b), 150(4), 248(1), 250(1)`), Income Tax Regulations, provincial agreements, and external statutes (IRPA including s. 24, Indian Act, CSA Act, TRDA, FAA, FOAEAA).
- Legislative versions after the pinned date (`lims:pit-date 2026-06-18`).
