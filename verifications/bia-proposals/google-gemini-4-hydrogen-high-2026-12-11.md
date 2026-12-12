# Verification Summary: `bia-proposals`

- **Block:** `bia-proposals` (*Proposals, including consumer proposals*, BIA Part III, ss. 50–66.4)
- **Statement hash:** `stmt-25b352e1` (claim issue #120)
- **Layer:** `cross-family-judge` (Layer 4)
- **Model family and version:** Google Gemini (`Gemini 4 Hydrogen (High)` runner; hard statutory/rule-shape calls reviewed by an isolated `Gemini Pro` statutory advisor subagent)
- **Same family as drafter?** No. The block's registry entry on `main` (`docs/rules-blocks.json`, `verifications[0].who`) records the drafter and second reader as **Anthropic Claude (`claude-opus-5-5`)**.
- **Date:** 2026-12-11
- **Source version:** Bankruptcy and Insolvency Act (B-3), Justice Canada XML snapshot `855cdfc` (`2026-11-16`), `lims:pit-date` `2026-06-20` / consolidation `2026-06-22`, English and French.

## Scope

- **Rules judged:** 271 of 271 rules (`BIA-50-1` through `BIA-66.4-2-d`) in `results/bia-proposals-rules.json` across 6 blind sittings (`45 + 45 + 45 + 45 + 45 + 46`), checked against full EN and FR official XML packets.
- **Fields judged:** 2,168 of 2,168 fields (271 rules × 8 fields: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`).
- **Raw verdicts artifact:** [google-gemini-4-hydrogen-high-2026-12-11.json](google-gemini-4-hydrogen-high-2026-12-11.json)

## Mechanical Layers Pre-Pass (Layers 0–2)

- `python3 tools/check_golden.py --committed-only`: **PASSED** (0 faults moved to table class).
- `python3 tools/check_counts.py`: **PASSED**.
- `python3 tools/rules_bia-proposals.py`: **PASSED** (271 rules, 161 override edges, 166 definition links; all quote, override-words, section, defLink, and formula checks pass).
- `lake env lean CaLaw/Rules/BiaProposals.lean`, `lake env lean CaLaw/Rules/BiaProposalsProperties.lean`, & `lake env lean tests/boundary/BoundaryBiaProposals.lean`: **PASSED** (0 `sorry`, 0 `native_decide` in `CaLaw/` or `Rules/`; 17 golden + 4 interaction theorems + 26 boundary theorems pass).
- `python3 tools/comparators.py --rules results/bia-proposals-rules.json --xml-en src-data/laws-lois-xml/eng/acts/B-3.xml --xml-fr src-data/laws-lois-xml/fra/lois/B-3.xml`: **5 unaccounted items** over 13 formula rules (`BIA-65.22` `en/C3`, `fr/C3`; `BIA-66.32-2` `en/C3`, `fr/C3`; `BIA-66.11-cd` `en/C2`). `BIA-65.22.formula` and `BIA-66.32-2.formula` are marked `contestable` in this run for formal comparator adjudication; `BIA-66.11-cd` (`$250,000` eligibility ceiling) is `ok` because `Expr` has no `<=` operator and `consumerEligible` tests the threshold directly.
- `python3 tools/accounting.py --rules results/bia-proposals-rules.json --xml src-data/laws-lois-xml/eng/acts/B-3.xml`: **20 unaccounted items** (19 `T1`, 1 `D1`). Independent review confirms all 20 are non-defects as adjudicated in `docs/rules-blocks.json` (8 property `"subject to a security or charge"`/`"subject to proceedings"`, 3 power `"subject to"` terms, 5 `"deemed"` back-references, 2 `"notwithstanding section 14"` edges sitting on `(c)` paragraph rules, 1 `"in the absence of"` in `50(1.4)(c)`, and 1 PRPP `"administrator"` in `60(1.5)`).
- Verbatim XML anchor check over all 25 non-`ok` verdicts: **0 anchor failures**.

## Defect Counts by Field and Class

254 of 271 rules passed on all 8 fields; 17 rules had 25 non-`ok` verdicts (`2,143 ok`, `11 wrong`, `4 missing`, `10 contestable`):

| Field | `ok` | `wrong` | `missing` | `contestable` | Classes / Notes |
|---|---:|---:|---:|---:|---|
| `kind` | 264 | 6 | 0 | 1 | `wrong`: `BIA-50-3`, `BIA-50.4-10`, `BIA-65.1-5`, `BIA-66-1.4`, `BIA-66.34-5`, `BIA-66.35-1`. `contestable`: `BIA-65.11-10`. |
| `actor` | 265 | 5 | 0 | 1 | `wrong`: `BIA-50-3`, `BIA-50.4-10`, `BIA-65.1-5`, `BIA-66.34-5`, `BIA-66.35-1`. `contestable`: `BIA-66.4-2-a`. |
| `statement` | 271 | 0 | 0 | 0 | — |
| `conditions` | 269 | 0 | 1 | 1 | `missing`: `BIA-50-10`. `contestable`: `BIA-50.4-4` (EN/FR *Daoust* divergence). |
| `amounts` | 271 | 0 | 0 | 0 | — |
| `formula` | 269 | 0 | 0 | 2 | `contestable`: `BIA-65.22`, `BIA-66.32-2` (`comparators.py` `C3`). |
| `overrides` | 266 | 0 | 1 | 4 | `missing`: `BIA-65.11-2`. `contestable`: `BIA-50-1.6`, `BIA-65.1-5`, `BIA-66.12-4`, `BIA-66.34-5`. |
| `defLinks` | 268 | 0 | 2 | 1 | `missing`: `BIA-54-2-b`, `BIA-59-3` (Error Pattern 17). `contestable`: `BIA-65.2-5`. |
| **Total** | **2,143** | **11** | **4** | **10** | **25 non-`ok` out of 2,168 fields** |

## Detailed Findings

### 1. Wrong Fields (11)
1. **`BIA-50-3.kind` & `BIA-50-3.actor`** (`wrong` — `RuleKind` misclassification & wrong actor): Encoded as `duty` on `"the inspectors"`, which implies inspectors are obliged to approve a bankrupt's proposal. Inspectors may refuse; `50(3)` (`"A proposal made in respect of a bankrupt shall be approved by the inspectors before any further action is taken thereon"`) prohibits taking further action on the proposal until inspector approval is obtained (`prohibition`, consistent with parallel `BIA-66.4-2-a`).
2. **`BIA-50.4-10.kind` & `BIA-50.4-10.actor`** (`wrong` — marginal-note import): Encoded as `prohibition` on `"the court"`, importing the non-enacted English marginal note (`"Court may not extend time"`, excluded under `docs/rule-shape.md`). Enacted text (`"Subsection 187(11) does not apply in respect of time limitations imposed by subsection (9)"`) is an `applicationGate` or scope `definition` with `actor: "the Act"`.
3. **`BIA-65.1-5.kind` & `BIA-65.1-5.actor`** (`wrong` — `RuleKind` misclassification & absent actor): Encoded as `prohibition` on `"any person"` for `"Any provision in an agreement ... is of no force or effect"`. Neither `"any person"` nor a behavioural prohibition appears in `65.1(5)`; statutory-invalidity rules are `definition` with `actor: "the Act"` (consistent with `BIA-66.35-3`).
4. **`BIA-66.34-5.kind` & `BIA-66.34-5.actor`** (`wrong` — `RuleKind` misclassification & absent actor): Same issue on parallel `66.34(5)` (`prohibition` / `"any person"` instead of `definition` / `"the Act"`).
5. **`BIA-66.35-1.kind` & `BIA-66.35-1.actor`** (`wrong` — internal inconsistency & absent actor): Encoded as `prohibition` on `"an assignee of wages"` for `"An assignment of existing or future wages ... is of no effect..."`, whereas sibling `BIA-66.35-3` uses the identical phrase (`"is of no effect"` / `"est sans effet"`) and is encoded as `definition` with `actor: "the Act"`.
6. **`BIA-66-1.4.kind`** (`wrong` — `RuleKind` / actor contract mismatch): Encoded as `permission` with `actor: "the Act"`, violating `docs/rule-shape.md` (`"Definition rules carry 'the Act'"`). `66(1.4)` is a concurrent-application statutory scope rule (`definition`, keeping `actor: "the Act"`).

### 2. Missing Fields (4)
1. **`BIA-50-10.conditions`** (`missing`): Omits `"The proposal is in respect of an insolvent person"` (`"the trustee under a proposal in respect of an insolvent person"`). Because `actor` is `"the trustee"`, omitting this condition conflates insolvent-person proposals with bankrupt proposals (contrast `BIA-50-6.conditions`).
2. **`BIA-54-2-b.defLinks`** (`missing` — Error Pattern 17): Omits `BIA-50-1.7` (`50(1.7)`), which deems references to `"unsecured claims"` hereinafter in Division I to include `50(1.6)` secured claims (unlike linked siblings `BIA-54-2-a`, `BIA-54-2-d`, and `BIA-62-2`).
3. **`BIA-59-3.defLinks`** (`missing` — Error Pattern 17): Omits `BIA-50-1.7` (`50(1.7)`) despite `"all the unsecured claims provable against the debtor's estate"` sitting after s. 50(1.7) in Division I.
4. **`BIA-65.11-2.overrides`** (`missing`): Has `overrides: []`, omitting the `exception` edge targeting `65.11(1)` (`targetEncoded: true`), inconsistent with identically structured `BIA-50.6-2` (`50.6(1)`) and `BIA-64.2-3` (`64.2(1)`).

### 3. Contestable / Escalated Points (10)
1. **Bilingual Divergence (*R. v. Daoust*):**
   - `BIA-50.4-4.conditions`: EN `"and"` (`(a) ... and (b)`) vs FR `"ou encore"` (disjunctive). Shared meaning under *R. v. Daoust* is conjunctive EN `"and"` (matching s. 50(8)), which `conditions` encodes, but the divergence is unflagged.
   - *(Harmonizable EN/FR nuances noted without defect flags on `BIA-50.1-2`, `BIA-50.1-3`, `BIA-51-1`, `BIA-65.2-2`, `BIA-65.12-4`, `BIA-65.22`, and `BIA-66.28-2.1`.)*
2. **Contractual Supremacy in FR (`BIA-65.1-5.overrides`, `BIA-66.34-5.overrides`):** Both carry `overrides: []` while FR operative text expressly enacts supremacy (`"les paragraphes (1) à (3) l'emportent sur les dispositions incompatibles de tout contrat"`).
3. **Incomplete / Inconsistent Manner Cross-Reference Edges (`BIA-50-1.6.overrides`, `BIA-66.12-4.overrides`):** Both encode `subjectTo -> "124"` for `(a) sections 124 to 126` while omitting `(b) sections 124 to 134` (ss. 127–134 for secured creditors), whereas `BIA-66.28-2` carries `overrides: []` for `"in the manner provided for in sections 124 to 134"`.
4. **Borderline RuleKind, `defLinks`, Actor & Comparator C3:**
   - `BIA-65.11-10.kind` (`exemption` vs `applicationGate` / `definition` for `"This section does not apply..."` on a disclaimer power).
   - `BIA-65.2-5.defLinks` (omits `BIA-50-1.7` on `"a class of unsecured claims"`).
   - `BIA-65.22.formula` & `BIA-66.32-2.formula` (`comparators.py` C3: `Expr.excess` zero floor without express `"if any"`/`"positive"` words in EN or FR).
   - `BIA-66.4-2-a.actor` (`"the trustee acting as administrator"` imported from `(b)` onto passive `(a)` `"before any further action is taken thereon"`).

## Corporate, Tax, Securities & CBCA Intersections

- **CBCA / Corporate Governance (`ss. 50(13)–(18), 59(4), 64, 64.1, 65.13(1), 66(1.4)`):** `s. 50(13)–(14)` permits corporate proposals to compromise director liabilities while carving out contractual guarantees and misrepresentation or **wrongful or oppressive conduct** (intersecting CBCA oppression remedies); `s. 50(18)` extends director status to de facto managers when all directors resign or are removed without replacement; `s. 59(4)` empowers court-ordered amendments to constating instruments lawful under federal or provincial corporate law; `s. 64(1)` and `s. 64.1(1)–(4)` govern director removal and D&O indemnification charges (excluding gross negligence/wilful misconduct); `s. 65.13(1)` overrides federal and provincial shareholder-approval requirements (such as CBCA fundamental-change votes) for court-authorized out-of-ordinary-course asset sales; and `s. 66(1.4)` permits Division I proposals to operate concurrently with federal or provincial corporate arrangement statutes (e.g., CBCA s. 192).
- **Securities & Equity Claims (`ss. 54(2)(d), 54.1, 60(1.7), 60(3), 65, 65.1(7)–(10), 66.34(7)–(9)`):** `s. 54.1` segregates equity-claim creditors into a non-voting class and `s. 60(1.7)` subordinates equity claims to full payment of all non-equity claims; `s. 65` protects dissenting creditors when proposals require share/security purchases; `s. 60(3)` covers proposal distributions of shares or promissory notes; and `ss. 65.1(7)–(10)` / `66.34(7)–(9)` shield eligible financial contracts, financial collateral, and Canadian Payments Association clearing agents from ipso facto bars and stays.
- **Federal & Provincial Tax / Crown Source Deductions (`ss. 54(2.1), 60(1.1)–(1.2)`):** `s. 54(2.1)` clarifies that ITA s. 224(1.2) and matching CPP/EI/provincial withholding rules do not render Crown source-deduction claims secured for proposal voting, while `s. 60(1.1)–(1.2)` prohibit court approval unless pre-filing Crown source-deduction claims are paid within 6 months (absent Crown consent) and post-filing remittances are current.

## Against Prior Runs

- **Prior run recorded in `docs/rules-blocks.json`:** Same-family second reading (`Anthropic Claude claude-opus-5-5`, English only, 3 rounds: Round 1 found 68 wrong fields and 4 missing rules; Round 2 found 6 wrong; Round 3 reported `0 wrong` and 21 defensible points, with `French version` not checked).
- **Earlier runs' not-checked items covered by this run:** `French version` (full bilingual *R. v. Daoust* pass across all 271 rules, surfacing the `50.4(4)` EN `"and"` vs FR `"ou encore"` divergence, FR contractual supremacy in `65.1(5)` and `66.34(5)`, and harmonizable FR slips in `66.28(2.1)`, `65.2(2)`, and `65.12(4)`).
- **Disagreements with prior run:** Prior Round 3 reported `0 wrong` fields; this cross-family run identifies **11 `wrong`**, **4 `missing`**, and **10 `contestable`** fields (notably `BIA-50-3` `duty`/`the inspectors` vs `prohibition`, `BIA-50.4-10` marginal-note import, `BIA-65.1-5`/`66.34-5`/`66.35-1` `prohibition` vs `definition`/`the Act`, `BIA-66-1.4` `permission` with `actor: "the Act"`, `BIA-50-10.conditions` missing `"insolvent person"`, `BIA-54-2-b` & `BIA-59-3` missing `BIA-50-1.7` `defLinks`, and `BIA-65.11-2` missing `exception` edge to `65.11(1)`).

## Not Checked

- `case law`
- `guidance divergence` (BIA General Rules and Superintendent of Bankruptcy directives)
- `provisions outside the closure` (BIA ss. 2, 4, 5(4)(b), 14, 14.06(8), 47.1, 49, 69–69.2, 84.1, 95–101, 102, 112, 122, 124–134, 136, 146, 147, 151, 161(1), 173, 178, 187(11), 198–200, 243(2); ITA s. 224(1.2); CPP s. 3(1); EI Act; PBSA 1985 & PBSR 1985; PRPP Act; CCAA; Canadian Payments Act; provincial corporate/securities/pension laws)
- `versions after the pinned date`

## Bottom Line

Layer 0–2 mechanical checks, typed formulas (13/13), boundary theorems (26/26), and property proofs compile and pass cleanly, and 254 of 271 rules are clean on every field. However, **11 `wrong`**, **4 `missing`**, and **10 `contestable`** fields require a separate fix PR (correcting `BIA-50-3`, `BIA-50.4-10`, `BIA-65.1-5`, `BIA-66-1.4`, `BIA-66.34-5`, and `BIA-66.35-1` `kind`/`actor`; restoring `"insolvent person"` to `BIA-50-10.conditions`; adding `BIA-50-1.7` `defLinks` to `BIA-54-2-b` and `BIA-59-3`; and adding the missing `exception -> 65.11(1)` edge to `BIA-65.11-2`) alongside adjudication of the 10 escalated points (including `50.4(4)` EN/FR divergence, `50(1.6)`/`66.12(4)` manner edges, and `comparators.py` C3 zero floors on `65.22` and `66.32(2)`).
