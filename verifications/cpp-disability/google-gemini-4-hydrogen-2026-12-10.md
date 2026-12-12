# Verification Run: `cpp-disability` (Google Gemini 4 Hydrogen, 2026-12-10)

## Run Header

- **Block:** `cpp-disability` — *Disability benefits* (`Canada Pension Plan`, R.S.C. 1985, c. C-8, Part II ss. 42(2), 44, 56, 59, 59.2, 69–70.1, 74–76)
- **Statement hash:** `stmt-207a56b5` (from `https://law.nshipyard.com/b/cpp-disability/agent.txt` and `docs/rules-blocks.json` claim issue `#115`)
- **Agent role:** Independent lawyer agent (blind bilingual verification run; `Gemini 4 Hydrogen` High runner + isolated `Gemini Pro` advisor on escalated statutory and rule-shape calls)
- **Layer:** `second-reading` (the `cpp-disability` registry entry on `main` states `"same model family as drafter"` in `verifications[0].who` without naming the drafter's model family; per `docs/judge-prompt.md` and `.github/PULL_REQUEST_TEMPLATE/verification.md`, filed as `second-reading` rather than `cross-family-judge` — if the block was not drafted by Google Gemini, it may be relabelled `cross-family-judge`)
- **Model family and version:** Google Gemini (`Gemini 4 Hydrogen`, High runner; `Gemini Pro` isolated advisor on escalated statutory/rule-shape calls)
- **Date:** `2026-12-10`
- **Source version:** *Canada Pension Plan* (`C-8`), Justice Canada XML snapshot `855cdfc` (`2026-11-16`), `lims:pit-date="2024-12-17"`, `lims:current-date="2026-10-19"`, English (`src-data/laws-lois-xml/eng/acts/C-8.xml`) and French (`src-data/laws-lois-xml/fra/lois/C-8.xml`). *(Note: the prior registry entry on `main` cites snapshot `855cdfc` with `lims:pit-date 2026-06-18`, which is `I-3.3.xml`'s pit-date; `C-8.xml` in snapshot `855cdfc` carries `lims:pit-date 2024-12-17`.)*
- **Scope:** 26 of 26 rules, 208 of 208 fields (`kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`), full English and French bilingual pass (*R. v. Daoust*), blind to prior runs' raw verdicts until ours were written.
- **Raw verdicts artifact:** [google-gemini-4-hydrogen-2026-12-10.json](google-gemini-4-hydrogen-2026-12-10.json)
- **No rules modified:** `tools/rules_cpp-disability.py`, `results/cpp-disability-rules.json`, `CaLaw/Rules/CppDisability.lean`, `CaLaw/Rules/CppDisabilityProperties.lean`, `tests/boundary/BoundaryCppDisability.lean`, and all earlier verification artifacts remain untouched.

## Mechanical Layers (Layers 0–2)

- `python3 tools/check_golden.py --committed-only`: `GOLDEN CHECK PASSED (committed-only): every committed-file golden expectation reproduced (0 fault(s) moved to the table class, listed above)`
- `python3 tools/check_counts.py`: `COUNTS CHECK PASSED: counts.json agrees with every recountable CSV`
- `python3 tools/rules_cpp-disability.py`: `C-8 disability benefits regime: 26 rules, 31 override edges (13 encoded, 18 unencoded), 22 definition links, rendered CppDisability.lean` / `all quote, override-words, section, defLink and formula checks pass`
- `lake build CaLaw.Rules.CppDisability CaLaw.Rules.CppDisabilityProperties`: `Build completed successfully (4 jobs)`
- `lake env lean tests/boundary/BoundaryCppDisability.lean`: exits `0` (14 boundary theorems over 7 formula rules; `0` `sorry`, `0` `native_decide` in `CaLaw/` and `Rules/`)
- `python3 tools/comparators.py --rules results/cpp-disability-rules.json --xml-en src-data/laws-lois-xml/eng/acts/C-8.xml --xml-fr src-data/laws-lois-xml/fra/lois/C-8.xml`: `comparator accounting: 7 formula rules, 0 unaccounted items` (exit `0`)
- `python3 tools/accounting.py --rules results/cpp-disability-rules.json --xml src-data/laws-lois-xml/eng/acts/C-8.xml` (no `--vars` file exists for `cpp-disability`): `accounting: 26 rules, 7 unaccounted items` (exit `1`), all 7 `overrides/T1`:
  - `CPP-44-1-DIS` (×6): `trigger 'deemed'` on `"at the time the contributor is deemed to have become disabled"` — adjudicated tool false positive (passive cross-reference to `s. 42(2)(b)`'s deeming; `CPP-42-2` is already in `defLinks`).
  - `CPP-44-2-2` (×1): `trigger 'in the absence of'` on `"in the absence of this subsection, a disability pension would not be payable"` — adjudicated tool false positive (internal counterfactual condition precedent on `44(2.2)`'s own deeming, not an override edge).
- Mechanical anchor verification on raw JSON: `0` anchor failures across all `208` fields and `26` French quotes.

## Verdict Summary & Defect Counts

Across **26 rules (208 fields)**:
- **13 of 26 rules** are `ok` on all 8 fields (`CPP-42-2`, `CPP-44-2-1`, `CPP-56-1`, `CPP-56-2`, `CPP-56-3`, `CPP-56-4`, `CPP-59-1`, `CPP-59-2`, `CPP-59p2`, `CPP-70-3`, `CPP-70p1-2`, `CPP-74-1`, `CPP-75-1`).
- **Totals:** `181 ok`, **`7 wrong`**, **`6 missing`**, **`14 contestable`** (`27` non-`ok` fields total).
- **Typed formulas:** All 7 typed formulas (`CPP-44-2-1`, `CPP-56-1`, `CPP-56-2`, `CPP-56-3`, `CPP-59-1`, `CPP-59-2`, `CPP-59p2`) are **`ok`** (`0` formula/amount defects).

| Field | `ok` | `wrong` | `missing` | `contestable` | Non-`ok` rules |
| --- | ---: | ---: | ---: | ---: | --- |
| `kind` | 19 | 0 | 0 | 7 | `contestable`: `CPP-69`, `CPP-70-1`, `CPP-70p01`, `CPP-70p02`, `CPP-70p1-1`, `CPP-74-2`, `CPP-76-1` |
| `actor` | 19 | 0 | 0 | 7 | `contestable`: `CPP-69`, `CPP-70-1`, `CPP-70p01`, `CPP-70p02`, `CPP-70p1-1`, `CPP-74-2`, `CPP-76-1` |
| `statement` | 18 | 6 | 2 | 0 | `wrong`: `CPP-44-1-DIS`, `CPP-44-2`, `CPP-56-5`, `CPP-69`, `CPP-70p01`, `CPP-76-1`; `missing`: `CPP-44-2-2`, `CPP-44-4` |
| `conditions` | 25 | 1 | 0 | 0 | `wrong`: `CPP-44-1-DIS` |
| `amounts` | 26 | 0 | 0 | 0 | — |
| `formula` | 26 | 0 | 0 | 0 | — |
| `overrides` | 25 | 0 | 1 | 0 | `missing`: `CPP-44-1-DIS` |
| `defLinks` | 23 | 0 | 3 | 0 | `missing`: `CPP-44-1-DIS`, `CPP-70-2`, `CPP-76-1` |

### Key Substantive Defects & Findings

1. **Counterfactual omissions, wrong modifiers, and missing gap/scope qualifiers (`statement` / `conditions`):**
   - `CPP-44-1-DIS` (`statement` `wrong`, `conditions` `wrong`): Collapses `(b)(ii)/(iii)`, `(e)(ii)/(iii)`, and `(h)(ii)/(iii)` into `"late-application pathway"` / `"s. 55/55.1 credit-split savings pathway"`, dropping `"would have been payable at the time the contributor is deemed to have become disabled"`; `(e)` omits that `(e)(ii)-(iii)` cover both disability pension and PRDB, and `conditions` misattaches `(i)-(iii)` to `"child of a disabled contributor"`.
   - `CPP-44-2` (`statement` `wrong`): Omits the chapeau conditional `"and, if a disability pension is payable to a contributor, paragraph (1)(e)"` (making `44(2)` look universal for all `(1)(e)` child claims, conflicting with `44(4)`), and silently adopts EN `"previous disability benefit"` without flagging FR `"la pension d'invalidité"`.
   - `CPP-44-2-2` (`statement` `missing`): Drops `"for the purpose of subparagraph (1)(b)(i)"`.
   - `CPP-44-4` (`statement` `missing`): Relies on `"during their contributory period"` without naming unencoded `s. 44(5)` (PRDB contributory period) as a gap.
   - `CPP-56-5` (`statement` `wrong`): Misstates s. 56(5)(d) as excluding `"post-1977 child-rearing months"` (`"after December, 1977"` modifies `"benefits payable ... for any month"`) and omits the `base UPE <= basic exemption` condition.
   - `CPP-69` (`statement` `wrong`): `"within the prior 5 years"` fails to anchor the 5-year lookback to `"the month in which the applicant became disabled as a result of which the payment is approved"`.
   - `CPP-70p01` (`statement` `wrong`): Drops `"after December 2018"` in para. `(a)` (`"payable the month next following disability"`), omits the onset anchor on the 5-year lookback, and omits flagging the `70.01(a)` EN/FR divergence inside the rule.
   - `CPP-76-1` (`statement` `wrong`): Drops para. `(e)`'s essential qualifier `"if the child is a child as defined in subsection 42(1) by reason of the disabled contributor having had that parenting time or decision-making responsibility"`.

2. **Missing `overrides` and `defLinks` (`Pattern #17`):**
   - `CPP-44-1-DIS` (`overrides` `missing`): Enumerates 9 encoded Part II targets under `"Subject to this Part"` while omitting 8 encoded Part II rules in the same slice (`ss. 44(2.1), 44(2.2), 59(2), 70(1), 70.02, 70.1(1), 75(1), 76(1)`).
   - `CPP-44-1-DIS` (`defLinks` `missing`): Omits `CPP-44-2-1` (`44(2.1)`) while linking sibling `CPP-44-2-2`.
   - `CPP-70-2` (`defLinks` `missing`): Empty `defLinks`, omitting `CPP-70-1` (`70(1)(c)` age-65 cessation).
   - `CPP-76-1` (`defLinks` `missing`): Empty `defLinks`, omitting `CPP-70-1` and `CPP-70p02` consumed by `76(1)(c)`.

3. **Borderline `kind` & `actor` escalations (`contestable` ×14 across 7 rules):**
   - **Commencement rules (`CPP-69`, `CPP-70p01`, `CPP-74-2`):** Encoded as `definition` / `"the Act"` without recording `applicationGate` strain in `statement` (`docs/rule-shape.md`) vs `duty` / `"the Minister"`.
   - **Cessation rules (`CPP-70-1`, `CPP-70p02`, `CPP-76-1`):** Encoded as `definition` / `"the Act"` without `applicationGate` strain note vs `prohibition` / `"the Minister"`.
   - **Reinstatement (`CPP-70p1-1`):** Encoded as `permission` (claimant) vs `duty` (`"the Minister"`, corroborated by s. 70.1(3) `"The Minister shall approve"` and absence of `"may"`).

## Bilingual Pass (*R. v. Daoust*), Gap Calls & Escalations

- **Bilingual pass (26 of 26 rules):** 23 agree; 2 diverge with shared meaning / note (`CPP-44-2` s. 44(2)(a)(ii) EN `"previous disability benefit"` vs FR `"la pension d'invalidité"`, unflagged and escalated; `CPP-59-1` s. 59(1)(b) historical 1992 EN ratio multiplication vs FR `"majoré du montant fixé"`); 1 `diverge-escalate` (`CPP-70p01` s. 70.01(a) EN places `"after December 2018"` on disability onset month vs FR `"postérieur à décembre 2018"` on payment month).
- **Escalations (5):** (1) `CPP-44-2` s. 44(2)(a)(ii) EN/FR divergence; (2) `CPP-70p01` s. 70.01(a) EN/FR divergence; (3) commencement rules `kind`/`actor` (`CPP-69`, `CPP-70p01`, `CPP-74-2`); (4) cessation rules `kind`/`actor` (`CPP-70-1`, `CPP-70p02`, `CPP-76-1`); (5) `CPP-70p1-1` s. 70.1(1) `permission` vs `duty`.
- **Additional unencoded gaps identified (`gapCalls`):** `s. 2(2)` age-reaching deeming (notably omitting `s. 70.02` from its exception for `s. 70`), `s. 44(5)` PRDB contributory period, `ss. 56(4.01)-(4.02), (4.1), (6)`, `s. 51.3` (`despite paragraph 42(2)(b)`), `ss. 74(3)-(3.1)` (two-contributor cap), `s. 76(3)` (18+ orphan conversion), `s. 45` (annual CPI indexing), `s. 60(2.1)` (bar on posthumous PRDB/post-1997 disability claims), `s. 66.1(1.1)`, `s. 67(4)`, `ss. 77, 80, 80.1`, and `CPP Regulations`.
- **Corporate / Securities intersection note:** No direct intersection with the CBCA or provincial Securities Acts in Part II disability benefit rules (`cpp-disability` governs individual social-insurance disability/child/PRDB entitlements).

## Disagreements with Prior Runs

Compared after our raw JSON was written and locked against [second-reading-2026-12-10.md](second-reading-2026-12-10.md) (whose 19 pre-commit findings were fixed prior to commit, leaving the post-fix rules on `main` clean per that run):

- **14 rule/field-group disagreements against the post-fix rules on `main`:**
  - `CPP-44-1-DIS` (`statement`: ours `wrong`; `conditions`: ours `wrong`; `overrides`: ours `missing`; `defLinks`: ours `missing` `CPP-44-2-1`).
  - `CPP-44-2` (`statement`: ours `wrong` — omitted `(1)(e)` conditional & unflagged `44(2)(a)(ii)` EN/FR divergence missed by prior bilingual pass).
  - `CPP-44-2-2` (`statement`: ours `missing` `"for the purpose of subparagraph (1)(b)(i)"`).
  - `CPP-44-4` (`statement`: ours `missing` named gap `s. 44(5)`).
  - `CPP-56-5` (`statement`: ours `wrong` `"post-1977 child-rearing months"`).
  - `CPP-69` (`statement`: ours `wrong` unanchored 5-year lookback).
  - `CPP-70-2` (`defLinks`: ours `missing` `CPP-70-1`).
  - `CPP-70p01` (`statement`: ours `wrong` dropped `"after December 2018"` in `(a)`, unanchored 5-year lookback, and EN/FR divergence unflagged inside rule).
  - `CPP-76-1` (`statement`: ours `wrong` dropped para. `(e)` conditional qualifier; `defLinks`: ours `missing` `CPP-70-1`, `CPP-70p02`).
  - `CPP-69`, `CPP-70-1`, `CPP-70p01`, `CPP-70p02`, `CPP-70p1-1`, `CPP-74-2`, `CPP-76-1` (`kind` & `actor`: ours `contestable` ×14; prior post-fix `ok`).

## Not Checked

- **French version:** Checked across all 26 rules' operative provisions (*R. v. Daoust*); unencoded C-8 sections outside the block closure and CPP Regulations in French were not systematically compared beyond targeted context lookups.
- **Case law:** Outside the packet by design (e.g., *Villani*, *Inclima*).
- **Guidance divergence:** None consulted (Service Canada / ESDC administrative guidance not in packet).
- **Provisions outside the closure:** Unencoded C-8 provisions (`ss. 2(2), 42(1), 43, 44(5), 45, 48, 50-51.3, 55-55.3, 56(3.1)-(3.2)/(4.01)-(4.02)/(4.1)/(6), 60, 62, 65(3), 66.1, 67(4), 70.1(3)-(10), 74(3)-(3.1), 75(2), 76(3), 77, 80, 80.1, 89(1)`), sibling blocks (`cpp-contributions`, `cpp-retirement`, `cpp-survivor-death`, `cpp-adjustments-admin`), and *Canada Pension Plan Regulations* (C.R.C., c. 385) were read only as context for gap calls and not encoded/verified.
- **Versions after the pinned date:** Not checked (`C-8.xml` in snapshot `855cdfc` has `lims:pit-date 2024-12-17`, `lims:current-date 2026-10-19`).

## Bottom Line

All mechanical checks (Layer 0 quotes/sections/Kernel theorems, Layer 1 EN+FR comparators, Layer 2 golden/boundary suites and 10 full-range mathematical properties) pass cleanly, and all 7 typed formulas are algebraically and numerically exact. Across the 208 judged fields, we find **7 `wrong`**, **6 `missing`**, and **14 `contestable`** verdicts (predominantly prose compression/omission defects on `CPP-44-1-DIS`, `CPP-44-2`, `CPP-44-2-2`, `CPP-44-4`, `CPP-56-5`, `CPP-69`, `CPP-70p01`, `CPP-76-1`, three missing intra-slice links on `CPP-44-1-DIS`, `CPP-70-2`, `CPP-76-1`, one missing `overrides` set on `CPP-44-1-DIS`, an unflagged `44(2)(a)(ii)` EN/FR divergence, and 7 borderline `kind`/`actor` escalations). No rules were modified in this verification run.
