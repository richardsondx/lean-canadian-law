# Verification Run — `ita-ccb` (Google Gemini, Blind Bilingual Second Reading, 2026-12-10)

- **Block:** `ita-ccb` (Canada Child Benefit — *Income Tax Act*, I-3.3, ss. 122.6 to 122.64 [s. 122.64 repealed], closed over s. 252(1), s. 252(2)(a), and s. 257)
- **Statement hash:** `stmt-4f99a600` (as recorded in `docs/rules-blocks.json` from claim issue #40; note `https://law.nshipyard.com/b/ita-ccb/agent.txt` displays `stmt-f59a2717`)
- **Layer:** `second-reading` (**same-family** run)
- **Same family as the drafter?** **Yes.** `docs/rules-blocks.json` records `ita-ccb` as drafted and stage-1 second-read by `Google Gemini (Antigravity)`. Per `docs/judge-prompt.md` and `docs/lawyer-agent.md`, this Google Gemini verification run is filed as `second-reading` (same-family); a non-Google-Gemini **Layer 4 `cross-family-judge`** run is still required.
- **Model:** Google Gemini (Gemini 4 Hydrogen (High) runner + isolated Gemini Pro escalation advisor on 7 borderline statutory/encoding calls)
- **Date:** 2026-12-10
- **Source version:** *Income Tax Act* (I-3.3), Justice Canada XML (`src-data/laws-lois-xml/eng/acts/I-3.3.xml` and `fra/lois/I-3.3.xml`), `lims:pit-date` `2026-06-18`, `lims:lastAmendedDate` `2026-06-18`, `lims:current-date` `2026-10-29`, English and French
- **Raw verdicts:** [`verifications/ita-ccb/google-gemini-2026-12-10.json`](google-gemini-2026-12-10.json)
- **No rules were modified by this run.**

## Scope & Mechanical Layers

- **Rules judged:** 57 of 57 (`ITA-122.6-*`, `ITA-252-*`, `ITA-257`, `ITA-122.61-*`, `ITA-122.62-*`, `ITA-122.63-*`)
- **Fields judged:** 456 of 456 (`kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`)
- **Anchor verification:** 0 failures (all `missing`, `contestable`, and escalation anchors mechanically verified as verbatim substrings of the official EN or FR XML)
- **Mechanical checks:**
  - `python3 tools/check_golden.py --committed-only`: `GOLDEN CHECK PASSED (committed-only)`
  - `python3 tools/check_counts.py`: `COUNTS CHECK PASSED`
  - `python3 tools/rules_ita-ccb.py`: `I-3.3 ita-ccb: 57 rules (45 definitions), 47 override edges (24 resolved inside the block, 23 marked unencoded), 24 combination theorems` / `all quote, override-words and section checks pass`
  - `lake env lean CaLaw/Rules/CanadaChildBenefit.lean`: exits clean (20 golden fact-pattern theorems, 4 interaction theorems, 24 combination edge theorems)
  - `lake env lean CaLaw/Rules/CanadaChildBenefitProperties.lean`: exits clean (26 full-range constructive property proofs)
  - `lake env lean tests/boundary/BoundaryCanadaChildBenefit.lean`: exits clean (81 boundary theorems over 27 formula rules)
  - `grep` for `sorry` / `native_decide` in `CaLaw/` and `Rules/`: 0 matches
- **Layer 1 Accounting (`tools/accounting.py`):** No `tools/accounting-vars-ita-ccb.json` exists; `tools/accounting.py --rules results/ita-ccb-rules.json --xml src-data/laws-lois-xml/eng/acts/I-3.3.xml` returned `57 rules, 63 unaccounted items` (`D1` and `T1`). All 63 items are adjudicated in the companion JSON as mechanical false positives from shared-provision text (`s. 122.61(1)` chapeau vs. sub-descriptions `E`/`Q`/`N`/`O`; `s. 122.62(5)-(7)` para. `(a)` notice duties vs. para. `(b)` deeming rules), internal carve-outs (`s. 122.6` `eligible individual` para. `(g)`), or external deeming references (`s. 250(1)`, `s. 122.61(1)`).
- **Layer 1 Comparators (`tools/comparators.py`, EN + FR):** `27 formula rules, 2 unaccounted items` — both are `C3` flags (`en/C3`, `fr/C3`) on `ITA-122.63-3` because `s. 122.63(3)` writes `"where ... exceeds 101% ..., the excess shall be reimbursed"` (`qui dépasse ... 101 %`) rather than `"the amount, if any, determined by the formula"`. Both adjudicate as false positives: the `excess` top operation floored at zero is legally required.

## Aggregate Counts

- **Rules right on all 8 fields:** 50 of 57
- **Fields judged:** 456 (`ok`: 449, `wrong`: 0, `missing`: 1, `contestable`: 6)
- **Bilingual pass (*R. v. Daoust*):** 53 `agree`, 3 `diverge-shared-meaning`, 1 `diverge-escalate` (all 57 rules checked bilingually)
- **Gap calls:** 20 across 20 rules
- **Escalations:** 2 (for Layer 6 adjudication)

| Field | `ok` | `wrong` | `missing` | `contestable` |
| --- | ---: | ---: | ---: | ---: |
| `kind` | 57 | 0 | 0 | 0 |
| `actor` | 56 | 0 | 0 | 1 |
| `statement` | 57 | 0 | 0 | 0 |
| `conditions` | 57 | 0 | 0 | 0 |
| `amounts` | 57 | 0 | 0 | 0 |
| `formula` | 54 | 0 | 0 | 3 |
| `overrides` | 57 | 0 | 0 | 0 |
| `defLinks` | 54 | 0 | 1 | 2 |

## Findings

### `missing` (1 field)

- **`ITA-122.6-AI` (`s. 122.6`, `adjusted income`) — `defLinks` (`missing`, Error Pattern 17):** Links `ITA-122.6-COHAB`, `ITA-122.61-3`, `ITA-122.61-3.1`, and `ITA-122.62-7B` (which deems cohabiting-spouse status for `adjusted income` under ss. 122.61(1)/(1.2)), yet omits `ITA-122.62-5B` and `ITA-122.62-6B`, which directly deem `"adjusted income for the year"` to equal the eligible individual's income upon death or separation of a cohabiting spouse/partner. Anchor (EN `122.62(5)(b)`/`(6)(b)`): `"the eligible individual’s adjusted income for the year is deemed to be equal to the eligible individual’s income for the year"`.

### `contestable` (6 fields across 6 rules)

- **`ITA-122.61-1-A` (`s. 122.61(1)`) — `formula` (`contestable`, Escalation #1):** Encodes bare subtraction `sub(valE, valQ)` matching the literal text `"E − Q"` (no `"the amount, if any"` phrase) and links `ITA-257` in `defLinks`, `statement`, and `conditions`. However, `formula` is an executable `Expr`, and read together with `s. 257`, `A` can never be negative (`excess(valE, valQ)`); evaluating `rule_ITA_122_61_1_A` directly yields a negative rational when `valQ > valE`. Anchor: `"if the amount or number when so determined or calculated would, but for this section, be a negative amount or number, it shall be deemed to be nil."`
- **`ITA-122.61-1-M` (`s. 122.61(1)`) — `formula` (`contestable`, Escalation #1):** Encodes bare subtraction `sub(valN, valO)` matching `"N – O"` and links `ITA-257`. Evaluated directly, `N − O` produces negative outputs whenever `valO > valN` (e.g., `-$310` at `$160,000` adjusted income with 1 disabled dependant), whereas under `s. 257` `M` is nil (`excess(valN, valO)`) before summing into `(A + M)/12`. Anchor: `"if the amount or number when so determined or calculated would, but for this section, be a negative amount or number, it shall be deemed to be nil."`
- **`ITA-122.61-1.2-LOW` (`s. 122.61(1.2)`) — `defLinks` (`contestable`):** Directly links `ITA-122.62-5B` and `ITA-122.62-6B` and reaches `ITA-122.62-7B` transitively via `ITA-122.6-AI` and `ITA-122.61-1`, yet omits a direct `defLink` to `ITA-122.62-7B` even though `s. 122.62(7)(b)` expressly applies to `"subsection 122.61(1) or (1.2)"` and `ITA-122.62-7B` links `1.2-LOW` in return. Anchor: `"for the purpose of determining the amount deemed under subsection 122.61(1) or (1.2) to be an overpayment"`.
- **`ITA-122.61-1.2-HIGH` (`s. 122.61(1.2)`) — `defLinks` (`contestable`):** Same omission of direct `ITA-122.62-7B` link as `ITA-122.61-1.2-LOW`. Anchor: `"for the purpose of determining the amount deemed under subsection 122.61(1) or (1.2) to be an overpayment"`.
- **`ITA-122.61-6` (`s. 122.61(6)`) — `formula` (`contestable`):** Encodes `185 + priorAmt`, reusing the variable name `priorAmt` that `ITA-122.61-5` defines as the prior year's unrounded amount before CPI indexation, whereas `s. 122.61(6)(a)` adds `$185` to `"the amount otherwise determined under subsection (5) for those months"` (the current-year indexed amount). Anchor: `"is to be replaced with the amount that is the total of $185 and the amount otherwise determined under subsection (5) for those months"`.
- **`ITA-122.63-2` (`s. 122.63(2)`) — `actor` (`contestable`):** Attributes the duty to `"the Minister of Finance"` (defensible from `s. 122.63(1)`), whereas `s. 122.63(2)` never names the Minister and imposes an objective constraint on `"The amounts determined under the description of E in subsection 122.61(1) ... because of any agreement entered into with a province"`. Anchor: `"The amounts determined under the description of E in subsection 122.61(1) for a base taxation year because of any agreement entered into with a province and referred to in subsection (1) shall be based on"`.

## Bilingual Pass (*R. v. Daoust*) & Escalations

- **53 `agree`**, **3 `diverge-shared-meaning`** (`ITA-122.61-6` EN `"description of F in subsection (1)"` vs. FR `"l’élément F de la troisième formule figurant au paragraphe (1)"`; `ITA-252-1-CHILD` EN `(e)` `"spouse or common-law partner"` vs. FR `e)` `"le conjoint"`; `ITA-257` EN `"specifically otherwise provided"` vs. FR `"Sauf disposition contraire"`), and **1 `diverge-escalate`** (`ITA-122.6-EI`).
- **Escalation #1 (`ITA-122.61-1-A` / `ITA-122.61-1-M`):** Whether `E − Q` and `N − O` should stay bare `sub` (literal single-provision encoding with `ITA-257` in `defLinks`) or embed the `s. 257` zero floor as `excess` so standalone evaluation matches whole-Act legal value.
- **Escalation #2 (`ITA-122.6-EI`, bilingual `diverge-escalate`):** In para. `(e)(ii)`, EN requires a `"temporary resident within the meaning of the Immigration and Refugee Protection Act"`, whereas FR reads `"résident temporaire ou titulaire d’un permis de séjour temporaire visés par la Loi sur l’immigration et la protection des réfugiés"`. `ITA-122.6-EI` marks the FR addition accurately in `statement` and `conditions`, but resolving whether temporary resident permit holders qualify under *R. v. Daoust* requires external IRPA definitions outside this block.

## Statutory Intersections (Bankruptcy & Insolvency)

- `ITA-122.61-3.1` (`s. 122.61(3.1)`) and `ITA-122.61-4` (`s. 122.61(4)(a)`) directly intersect federal **bankruptcy and insolvency law (BIA)**: `s. 122.61(3.1)` aggregates pre-bankruptcy calendar-year income and `s. 63` child-care deductions in the year of bankruptcy for adjusted-income testing, while `s. 122.61(4)(a)` shields CCB refunds from the operation of any law relating to bankruptcy or insolvency. No CBCA or provincial Securities Act intersections appear in `ss. 122.6–122.64`.

## Against Prior Runs

- `docs/rules-blocks.json` records an initial same-family blind second reading by Google Gemini (`Antigravity`) that flagged 35 fields across 32 of 56 rules (0 arithmetic/comparator/kind defects), followed by fixes and addition of `ITA-257` (`57/57` reported clean); raw verdict files for that pre-merge pass are not in `verifications/ita-ccb/`.
- This fresh blind bilingual verification run confirms `50/57` full rules and all `57/57` `kind`, `statement`, `conditions`, `amounts`, and `overrides` fields clean, while identifying 1 missing `defLinks` (`ITA-122.6-AI` missing `5B`/`6B`), 6 `contestable` fields (`1-A`/`1-M` bare `sub` vs `s. 257` `excess`, `1.2-LOW`/`1.2-HIGH` direct `7B` link, `122.61-6` `priorAmt` naming, `122.63-2` `actor`), and 2 escalations (`s. 257` `Expr` floor vs literal `sub`, and `122.6` `(e)(ii)` EN/FR TRP divergence).

## Not Checked

- Case law
- Guidance divergence
- Provisions outside the closure (including `ita-income-basics` rules, ITA ss. 3, 20(1)(ww), 40(3.21), 56(1)(q.1), 56(6), 60(y)/(z), 63, 70(2), 79, 104(23), 117.1(4), 118(1), 118.3, 122.2(2), 128(2)(e), 149(1)(a)-(b), 150(4), 248(1), 250(1), Income Tax Regulations, provincial agreement schedules, IRPA, Indian Act, CSA Act, TRDA, FAA, and FOAEAA)
- Versions after the pinned date (`lims:pit-date` `2026-06-18`)

## Bottom Line

`ita-ccb` is a thorough, accurate encoding of Subdivision a.1 (`ss. 122.6–122.64`) and its `s. 252`/`s. 257` closure: all 57 `kind`, `statement`, `conditions`, `amounts`, and `overrides` fields, all 27 typed formulas' arithmetic constants/comparators, all 81 boundary theorems, and all 26 property proofs are sound. Recommended follow-up fixes (separate fix PR): add `ITA-122.62-5B` and `ITA-122.62-6B` to `ITA-122.6-AI`'s `defLinks`, consider adding direct `ITA-122.62-7B` links to `ITA-122.61-1.2-LOW`/`HIGH` and clarifying `ITA-122.61-6`'s variable name, and route the two escalations (`1-A`/`1-M` `sub` vs `excess` and `122.6-EI(e)(ii)` EN/FR TRP scope) to Layer 6 adjudication alongside a non-Google-Gemini **Layer 4 cross-family judge** run.
