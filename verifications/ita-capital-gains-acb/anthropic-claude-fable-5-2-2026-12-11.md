# Pre-PR Cross-Family Blind Bilingual Verification — `ita-capital-gains-acb` (Anthropic Claude Fable 5.2, 2026-12-11)

- **Block:** `ita-capital-gains-acb` (Income Tax Act, I-3.3; s. 45, s. 46(2)–(4), ss. 47–53; ss. 48, 52(1.1), 52(6), 53(3) repealed)
- **Claim issue:** #151 (split sub-block of parent `ita-capital-gains` / `stmt-a8aae5f6`; no standalone statement hash issued yet on `law.nshipyard.com`)
- **Drafter:** Google Gemini (Antigravity)
- **Independent blind bilingual judge:** Anthropic Claude Fable 5.2 (`claude-fable-5-2`) via Claude Code CLI — separate model family, strict blind read against `docs/rule-shape.md`, `docs/error-patterns.md`, `results/ita-capital-gains-acb-rules.json`, and verbatim official EN + FR XML (`laws-lois-xml` `855cdfc`, `I-3.3` pit-date `2026-06-18`).

## Pass 1 — Full Block (59 of 59 rules, 472 fields)

- **Field verdicts:** `444 ok`, **`0 wrong`**, `6 missing`, `22 contestable`
- **Anchor verification:** **0 failures** (every non-`ok` anchor mechanically verified as a verbatim substring of EN or FR `I-3.3.xml`)
- **Formula audit:** All 17 typed `Expr` formulas verified accurate on comparator direction, floor, rate, and literals (1 contestable disclosure on `ITA-53-2.1` pre-year disposition branch `(c)`, recorded in prose and `CapitalGainsAcbProperties.lean` Limit L4).
- **Coverage audit:** Confirmed 0 live subsections omitted across ss. 45, 46(2)–(4), 47, 47.1, 48.1, 49, 50, 51, 51.1, 52, and 53.
- **Bilingual pass (*R. v. Daoust*):** `29 agree`, `29 diverge-shared-meaning`, **1 `diverge-escalate`**:
  - **`ITA-47.1-26.1` (`47.1(26.1)`):** English fixes the incorporated 1952 Act subsections *"as the latter subsections read on July 1, 1986"*, whereas French fixes them *"au 1er janvier 1986"* — a 6-month conflict with no shared reading.
  - **Notable shared-meaning findings:** French `s. 48.1(4)(a)` refers to *"date d'exigibilité du solde visée au paragraphe (2)"* (balance-due day) although both EN and FR `s. 48.1(2)` specify the filing-due date; French `s. 53(2)(c)(v)` omits `"1971"` (*"après et avant ce moment"* vs EN *"after 1971 and before that time"*); both EN and FR `s. 53(1)(q)` cite `53(5)(b)` (substantive add-back sits at `53(5)(f)`) and `s. 53(2)(g.1)` cite `53(5)(a)` (substantive deduction sits at `53(5)(e)`).

## Fix Cycle (17 rules updated)

All 6 `missing` findings and 18 `contestable` findings were resolved:
- Added `ITA-47.1-26.1` bilingual escalation (both EN July 1, 1986 and FR January 1, 1986 dates) and linked `ITA-47.1-26.1` from `ITA-47.1-27` and `ITA-47.1-28`; added the modified former `s. 47.1(3)(a)(i)` reading of indexing base `A` to `ITA-47.1-28`.
- Expanded `ITA-45-2` para. `(c)(i)`/`(c)(ii)` rescission measure and added resolving `exception` edges to `45(1)(a)` and `45(1)(c)`.
- Added resolving modification/replacement edges on `ITA-45-1D` (`45(1)(a)–(c)`), `ITA-47-2` (`47(1)`), and `ITA-49-5` (`49(4)`).
- Added in-block `defLinks` on `ITA-47-1` (`ITA-47-2`, `ITA-47-3`) and `ITA-53-1B` (`ITA-53-1.2`).
- Updated `ITA-48.1-5` actor to `"the Minister and the individual"`; added separate share carve-out edge on `ITA-50-1`.
- Aligned yielding/gate edge kinds to `subjectTo` on `ITA-51-4`, `ITA-52-1`, and `ITA-53-5`.
- Expanded per-paragraph conditions, carve-out edges, `"twice"` amount (`53(1)(r)(ii)`), and explicit prose-formula markings across `ITA-53-1A`, `ITA-53-1B`, `ITA-53-2A`, and `ITA-53-2B`.

## Pass 2 — Post-Fix Re-Judgment (17 of 17 changed rules, 136 fields)

- **Verdict:** **PASS — 0 blocking defects, 0 `wrong`, 0 `missing`, 0 anchor failures** (`126 ok`, `10 minor` across 7 rules; bilingual: `8 agree`, `8 diverge-shared-meaning`, `1 diverge-escalate` properly recorded on `ITA-47.1-26.1`).
- **Final micro-polishes applied from Pass 2 minor notes:**
  - Corrected `s. 53(2)(g.1)` wash gloss in `ITA-47-1`, `ITA-49-3.01`, and `ITA-53-4` from "negative-ACB tracking" to "s. 53(2)(g.1) debt-forgiveness/cost-reduction tracking".
  - Added `defLinks` on `ITA-53-1A` (`ITA-53-1.1`) and `ITA-53-2A` (`ITA-47-1`, `ITA-49-3.01`, `ITA-51-1`, `ITA-53-4`, `ITA-53-5`, `ITA-53-6`).
  - Corrected paragraph aggregation counts (`12` in `ITA-53-1B`, `14` in `ITA-53-2B`) and added `s. 53(1)(r)` entity-list condition (`paras. (a)–(f), (h)`) and `s. 53(2)(h)(i.1)` post-1987 trust tax/designation exclusion.

## Deterministic Layer 1 & Layer 2 Checks

- **`tools/comparators.py` (EN + FR):** `17 formula rules, 0 unaccounted items` (`verifications/ita-capital-gains-acb/comparators-2026-12-11.json`).
- **`tools/boundary.py`:** `34 theorems over 17 formula rules`, all passing `lake env lean tests/boundary/BoundaryCapitalGainsAcb.lean` (`verifications/ita-capital-gains-acb/boundary-2026-12-11.json`).
- **`CaLaw/Rules/CapitalGainsAcbProperties.lean`:** 32 full-range constructive proofs covering all 17 typed formulas, 0 `sorry`/`native_decide`, limits L1–L5 recorded.
- **`tools/accounting.py`:** `59 rules, 71 unaccounted items` — all 71 adjudicated as scanner artifacts (43 `defLinks/D1` false positives from rules citing external `s. 248(1)`/`s. 108(1)`/`s. 39.1(1)` definitions in prose, plus 28 passive cross-section/sibling mentions inside multi-paragraph `s. 53(1)` and `s. 53(2)` XML text).

## Not Checked

- Income Tax Regulations (prescribed forms, prescribed stock exchanges, prescribed venture-capital assistance, CCA regulations under `s. 20(1)(a)`)
- External ITA sections referenced outside `ss. 45–53` (e.g., `ss. 7, 13, 18, 20, 31, 39.1, 40, 43, 44.1, 54, 55, 66–66.4, 70, 73, 80, 84–88, 91–98, 104, 107–108, 110–112, 120.4, 127, 128.1, 138.1, 219, 248, 251, 257`)
- Case law and CRA administrative guidance / Interpretation Bulletins
