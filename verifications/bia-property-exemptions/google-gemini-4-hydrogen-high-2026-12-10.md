# Verification Summary: `bia-property-exemptions`

- **Block:** `bia-property-exemptions` (*Property of the estate and exemptions*, BIA Part IV, ss. 67–101.2 less s. 68)
- **Statement hash:** `stmt-88031f46` (claim issue #57)
- **Layer:** `cross-family-judge` (Layer 4)
- **Model family and version:** Google Gemini (`google/gemini-4-hydrogen-high` runner; hard statutory/rule-shape escalations reviewed by isolated `google/gemini-pro-orchestrator-neon` advisor)
- **Same family as drafter?** No. The block's registry entry on `main` (`docs/rules-blocks.json`, `verifications[0].who`) records the drafter and second reader as **Anthropic Claude (`claude-opus-5-5`)**.
- **Date:** 2026-12-10
- **Source version:** Bankruptcy and Insolvency Act (B-3), Justice Canada XML snapshot `855cdfc` (`2026-11-16`), `lims:pit-date` `2026-06-20` / consolidation `2026-06-22`, English and French.

## Scope

- **Rules judged:** 238 of 238 rules (`BIA-67-1` through `BIA-101.1-3`) in `results/bia-property-exemptions-rules.json` across 5 blind sittings (46 + 50 + 50 + 50 + 42), checked against full EN and FR official XML packets.
- **Fields judged:** 1,904 of 1,904 fields (238 rules × 8 fields: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`).
- **Raw verdicts artifact:** [google-gemini-4-hydrogen-high-2026-12-10.json](google-gemini-4-hydrogen-high-2026-12-10.json)

## Mechanical Layers Pre-Pass (Layers 0–2)

- `python3 tools/check_golden.py --committed-only`: **PASSED** (0 faults moved to table class).
- `python3 tools/check_counts.py`: **PASSED**.
- `python3 tools/rules_bia-property-exemptions.py`: **PASSED** (238 rules, 180 override edges, 72 definition links; all quote, override-words, section, defLink, and formula checks pass).
- `lake build CaLaw.Rules.BiaPropertyExemptionsProperties` & `lake env lean tests/boundary/BoundaryBiaPropertyExemptions.lean`: **PASSED** (0 `sorry`, 0 `native_decide`; 24 boundary theorems pass; 10 golden + 2 interaction theorems pass and were independently recomputed alongside +/-1 threshold checks).
- `python3 tools/comparators.py --rules results/bia-property-exemptions-rules.json --xml-en src-data/laws-lois-xml/eng/acts/B-3.xml --xml-fr src-data/laws-lois-xml/fra/lois/B-3.xml`: **PASSED** (12 formula rules, 0 unaccounted items).
- `python3 tools/accounting.py --rules results/bia-property-exemptions-rules.json --xml src-data/laws-lois-xml/eng/acts/B-3.xml` (run without `--vars` as diagnostic): 121 raw flags (`T1`: 21, `D1`: 100). Manual adjudication confirmed 112 cross-section-scope / ordinary-phrase false positives (e.g., `creditor` defined only for s. 95(3), `assignment` only for s. 98.1, `compensation` only for ss. 81.3/81.4, `adequate valuable consideration` only for s. 97(1)(c)-(d), `provincial pension plan` referencing CPP s. 3(1), and noun phrases like `"subject to a receivership"`), and confirmed 9 genuine missing local `defLinks` (plus 2 additional missing local `defLinks` found during rule review: `BIA-81.2-5` and `BIA-81.4-6`).
- Verbatim XML anchor check over all non-`ok` verdicts: **0 anchor failures**.

## Defect Counts by Field and Class

208 of 238 rules passed on all 8 fields; 30 rules had 39 non-`ok` verdicts (`1,865 ok`, `8 wrong`, `20 missing`, `11 contestable`):

| Field | `ok` | `wrong` | `missing` | `contestable` | Classes / Notes |
|---|---:|---:|---:|---:|---|
| `kind` | 233 | 1 | 0 | 4 | `wrong`: `BIA-67-3` (`definition` -> `saving`). `contestable`: `BIA-68.1-1`, `BIA-68.1-2`, `BIA-75`, `BIA-84.2-5`. |
| `actor` | 238 | 0 | 0 | 0 | — |
| `statement` | 232 | 0 | 2 | 4 | `missing`: `BIA-84.2-8` (omits `"individual"`), `BIA-101-2.01` (omits `101(1)` precondition). `contestable`: `BIA-81.4-7` (EN/FR conflict), `BIA-84.2-9` (omits `"individual"`), `BIA-85-1` (EN/FR conflict), `BIA-96-1` (EN/FR conflict). |
| `conditions` | 232 | 0 | 5 | 1 | `missing`: `BIA-69.1-1-d`, `BIA-84.2-8`, `BIA-85-1`, `BIA-101-2`, `BIA-101-2.01`. `contestable`: `BIA-81.4-7` (EN/FR conflict). |
| `amounts` | 238 | 0 | 0 | 0 | — |
| `formula` | 238 | 0 | 0 | 0 | All 12 typed formulas verified cleanly. |
| `overrides` | 227 | 7 | 2 | 2 | `wrong`: `BIA-67-1-b.1`, `BIA-67-1-b.2`, `BIA-67-1-c`, `BIA-69.5`, `BIA-72-2`, `BIA-81.2-1`, `BIA-97-3`. `missing`: `BIA-81.5-2`, `BIA-81.6-2` (omit `81.3(3)`/`81.4(3)`). `contestable`: `BIA-81.3-4`, `BIA-81.4-4`. |
| `defLinks` | 227 | 0 | 11 | 0 | Error Pattern 17: `BIA-81.2-5`, `BIA-81.4-5`, `BIA-81.4-6`, `BIA-81.4-7`, `BIA-81.4-8`, `BIA-81.4-9-PSR`, `BIA-81.6-3`, `BIA-81.6-4-PSR`, `BIA-81.7-3`, `BIA-81.7-4`, `BIA-95-3-CH`. |
| **Total** | **1,865** | **8** | **20** | **11** | **39 non-`ok` out of 1,904 fields** |

## Detailed Findings

### 1. Wrong Fields (8)
1. **`BIA-67-3.kind`** (`wrong` — kind misclassification): Encoded as `definition`, whereas `67(3)` (`"Subsection (2) does not apply in respect of amounts deemed to be held in trust..."`) preserves source-deduction deemed trusts against `67(2)` and matches `CaLaw/Rules.lean` (`saving`), `BIA-86-3`, `BIA-69.5`, and its own override note.
2. **`BIA-67-1-b.1.overrides`** (`wrong` — override edge direction / kind): Uses `exception` targeting `67(1)(a)` and `67(1)(b)` for `"that are not property referred to in paragraph (a) or (b)"`. Paragraph (b.1) narrows its own scope (already in `conditions`); it does not override `(a)` or `(b)`.
3. **`BIA-67-1-b.2.overrides`** (`wrong` — override edge direction / kind): Same inverted `exception` edges targeting `67(1)(a)` and `67(1)(b)`.
4. **`BIA-67-1-c.overrides`** (`wrong` — override edge direction / kind): Uses `exception` targeting `67(1)(c)(i)` and `67(1)(c)(ii)` for `"except the portion that"`. Those subparagraphs carve property out of `67(1)(c)`, so `67(1)(c)` yields to them (`subjectTo`).
5. **`BIA-69.5.overrides`** (`wrong` — override edge direction / kind): Uses `exception` targeting `69(1)(c)`, `69(1)(d)`, `69.1(1)(c)`, and `69.1(1)(d)` for `"Except for paragraphs 69(1)(c) and (d)..."`. As the rule's own note states, those four Crown stays are carved out of the `69.5` saving so they still bind (`subjectTo`), not overridden by `69.5`.
6. **`BIA-72-2.overrides`** (`wrong` — override edge direction / kind): Uses `exception` targeting `"this Act"` for `"except as otherwise provided in this Act"`, which should be `subjectTo` (as in `BIA-71`); also lacks an edge for excluded provincial enactments.
7. **`BIA-81.2-1.overrides`** (`wrong` — unresolved override target / direction): Targets `"81.1"` (`targetEncoded: false`) instead of `"81.1(1)"` (`targetEncoded: true`), unlike `81.2(4)`, `81.3(4)`, `81.4(4)`, `81.5(2)`, and `81.6(2)`; also uses `exception` where `81.2(1)` yields to `81.1(1)` (`subjectTo`).
8. **`BIA-97-3.overrides`** (`wrong` — override edge direction / kind): Uses `exception` targeting `95(1)(a)` and `95(1)(b)` (`note: "Set-off yields to the preference rules"`). Should be `subjectTo`, matching `BIA-97-1`.

### 2. Missing Fields (20)
- **Missing local `defLinks` (11, Error Pattern 17):**
  - `BIA-81.2-5`: omits all 6 definitions in `81.2(2)` (`BIA-81.2-2-FARMER`, `FISHERMAN`, `AQUACULTURIST`, `PAGR`, `PSEA`, `PAQ`).
  - `BIA-81.4-5`, `BIA-81.4-8`, `BIA-81.4-9-PSR`: omit `BIA-81.4-9-R` (`receiver` in `81.4(9)`).
  - `BIA-81.4-6`: omits `BIA-81.4-9-PSR` (`person who is subject to a receivership` in `81.4(9)`).
  - `BIA-81.4-7`: omits both `BIA-81.4-9-PSR` and `BIA-81.4-9-R`.
  - `BIA-81.6-3`, `BIA-81.6-4-PSR`: omit `BIA-81.6-4-R` (`receiver` in `81.6(4)`).
  - `BIA-81.7-3`, `BIA-81.7-4`: omit `BIA-81.7-7-R` (`receiver` in `81.7(7)`).
  - `BIA-95-3-CH`: omits `BIA-95-3-CM` (`clearing member` in `95(3)`).
- **Incomplete `overrides` targets (2):**
  - `BIA-81.5-2` and `BIA-81.6-2`: target only `81.3(1)` and `81.4(1)` for `"securities under sections 81.3 and 81.4"`, omitting the disbursement securities in `81.3(3)` and `81.4(3)` (also use `exception` rather than `subjectTo`).
- **Missing scope / precondition elements in `conditions` (5) and `statement` (2):**
  - `BIA-84.2-8` (`statement` & `conditions`): omits `"individual"` (`"the individual bankrupt"` / FR `"le failli qui est une personne physique"`), widening EFC permitted actions beyond individual bankrupts.
  - `BIA-101-2.01` (`statement` & `conditions`) and `BIA-101-2` (`conditions`): omit `"If a transaction referred to in subsection (1) has occurred"`, leaving corporate bankruptcy, 1-year lookback, and director/officer/manager payee class unanchored.
  - `BIA-85-1` (`conditions`): omits the vesting trigger `"all the general partners ... becoming bankrupt"`.
  - `BIA-69.1-1-d` (`conditions`): omits `"has a similar purpose to subsection 224(1.2) of the Income Tax Act, or refers to that subsection"`.

### 3. Contestable / Escalated Points (11)
- **Bilingual Divergences (*R. v. Daoust*, 4 fields across 3 rules):**
  1. `BIA-81.4-7` (`statement`, `conditions`): EN `"in the opinion of the receiver"` vs FR `"le syndic"` (irreconcilable officer conflict; purposive reading favours EN `"receiver"`).
  2. `BIA-85-1` (`statement`): EN `"all the general partners of a limited partnership"` vs FR `"tous les membres d'une telle société"` (includes limited partners in FR; purposive reading favours EN `"general partners"`).
  3. `BIA-96-1` (`statement`): EN `"order that a party to the transfer or any other person who is privy ... or all of those persons, pay"` vs FR `"ordonner que le débiteur verse à l'actif, seul ou avec l'ensemble ou certaines des parties ou personnes intéressées"` (FR makes debtor mandatory payor; purposive reading favours EN for standalone transferee/privy recovery).
  - *(Harmonizable EN/FR nuances noted without defect flags on `67(1)(b.3)`, `69(3)`, `69.1(3)`, `81.1(4)`, `81.2(3)`, `81.5(1)`, `81.5(3)`, `81.6(1)`, `101(1)`, `101(2)`, `101(2.01)`, `101(5.1)`.)*
- **Borderline RuleKinds & Scope/Overrides (7 fields):**
  - `BIA-68.1-1.kind`, `BIA-68.1-2.kind` (`definition` vs `prohibition`, inconsistent with `BIA-84.2-5.kind` `prohibition` for `"is of no [force or] effect"`, and no strain note); `BIA-75.kind` (`definition` vs `saving`); `BIA-84.2-9.statement` (omits `"individual"`, though present in `conditions`); `BIA-81.3-4.overrides`, `BIA-81.4-4.overrides` (`exception` vs `subjectTo` for ranking priority carve-outs).

## Corporate, Securities & CBCA Intersections

- **CBCA / Corporate Governance (`s. 69.31`, `s. 77`, `s. 101`):** `s. 69.31(3)` extends the directors' proposal stay to de facto managers when all directors resign or are removed by shareholders without replacement; `s. 77` enforces unpaid share-capital liability of contributory shareholders/members of bankrupt corporations; `s. 101` creates post-bankruptcy lookback inquiry and joint/several (solidary) director and related-shareholder clawbacks for dividends (other than stock dividends), share redemptions/cancellations, and executive termination/severance/incentive payments — directly intersecting CBCA ss. 42, 118, and 123(4)-(5) (protest/exoneration defences in `101(3)`/`(3.1)`, prudent-diligence/reliance defences in `101(2.1)`, and directors' corporate-law recovery rights saved in `101(4)`).
- **Securities, Clearing & Financial Collateral (`s. 69.2(5)`, `s. 69.3(2.1)`, `s. 84.2(7)-(9)`, `s. 88`, `s. 95(2.1)/(3)`):** Protects clearing-house margin deposits (`s. 95(3)` `clearing house`, `clearing member`, `margin deposit` covering futures, options, and derivatives), CPA clearing agents (`s. 84.2(7)(b)`), and eligible financial contracts / financial collateral (`ss. 69.2(5), 69.3(2.1), 84.2(8)-(9), 88`) against stays, subordination orders, and preference presumptions, intersecting provincial Securities Acts and federal financial-market clearing regimes.

## Against Prior Runs

- **Prior run recorded in `docs/rules-blocks.json`:** Same-family second reading (`Anthropic Claude claude-opus-5-5`, 3 rounds: Round 1 found 14 wrong fields and 3 missing rules; Round 2 found 3 wrong; Round 3 reported 0 wrong and 31 defensible points, with `French version` not checked).
- **Earlier runs' not-checked items covered by this run:** `French version` (full bilingual *R. v. Daoust* pass performed across all 238 rules, surfacing 3 genuine EN/FR divergences in `81.4(7)`, `85(1)`, and `96(1)`).
- **Disagreements with prior run:** Prior Round 3 reported 0 wrong fields; this cross-family run identifies **8 `wrong`**, **20 `missing`**, and **11 `contestable`** fields (notably inverted `exception` override edges on `67(1)(b.1)`, `67(1)(b.2)`, `67(1)(c)`, `69.5`, `72(2)`, `97(3)`; unresolved `"81.1"` target on `81.2(1)`; `67(3)` `definition` instead of `saving`; 11 missing local `defLinks`; missing `81.3(3)`/`81.4(3)` targets on `81.5(2)`/`81.6(2)`; missing `"individual"` on `84.2(8)` and missing `101(1)` precondition on `101(2)`/`101(2.01)`).

## Not Checked

- `case law`
- `guidance divergence` (Superintendent directives and BIA General Rules)
- `provisions outside the closure` (e.g., BIA s. 2, s. 4, ss. 34(1)/37, s. 68, ss. 121(4)/127–135/243(2)/244/248(1), ITA, CPP, EI Act, PBSA 1985, CBCA, provincial exemption/trust/securities statutes)
- `versions after the pinned date`

## Bottom Line

Layer 0–2 mechanical checks, typed formulas (12/12), comparator checks, boundary theorems (24/24), and property proofs all pass cleanly, and 208 of 238 rules are clean on every field. However, **8 `wrong`**, **20 `missing`**, and **11 `contestable`** fields require a follow-up fix PR (to resolve inverted `exception`/`subjectTo` override edges, `BIA-67-3` `saving` kind, `BIA-81.2-1` target, `BIA-81.5-2`/`81.6-2` disbursement-security targets, 11 missing local `defLinks`, and omitted scope conditions on `84.2(8)`, `85(1)`, `69.1(1)(d)`, `101(2)`, and `101(2.01)`) plus adjudication of the 3 bilingual divergences (`81.4(7)`, `85(1)`, `96(1)`).
