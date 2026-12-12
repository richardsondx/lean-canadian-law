# Verification Run — `bia-discharge` (Google Gemini 4 Hydrogen, Cross-Family Bilingual, 2026-12-10)

- **Block:** `bia-discharge` (Discharge of the bankrupt, *Bankruptcy and Insolvency Act*, B-3)
- **Statement hash:** `stmt-2d3f5d77`
- **Layer:** `cross-family-judge` (block drafted and second-read by Anthropic Claude `claude-opus-5-5`, as recorded in `docs/rules-blocks.json` on `main`; this independent blind run uses Google Gemini across official EN and FR XML)
- **Model family and version:** Google Gemini (`Gemini 4 Hydrogen, High` runner; `Gemini Pro` isolated statutory second-reading advisor on 17 borderline/hard calls)
- **Date:** 2026-12-10
- **Source version:** Bankruptcy and Insolvency Act (B-3), `lims:pit-date` 2026-06-20, `src-data/laws-lois-xml` snapshot `855cdfc` (2026-11-16), English and French
- **Raw verdicts:** `verifications/bia-discharge/google-gemini-4-hydrogen-2026-12-10.json`
- **No rules, generated files, or earlier verification files were modified by this run.**

## Mechanical Layers (Layers 0–2)

- **Golden check:** `python3 tools/check_golden.py --committed-only` -> `GOLDEN CHECK PASSED (committed-only): every committed-file golden expectation reproduced (0 fault(s) moved to the table class)`.
- **Counts check:** `python3 tools/check_counts.py` -> `COUNTS CHECK PASSED: counts.json agrees with every recountable CSV`.
- **Block checker:** `python3 tools/rules_bia-discharge.py` -> `B-3 bia-discharge: 102 rules, 23 override edges, 24 definition links, rendered BiaDischarge.lean; all quote, override-words, section, defLink and formula checks pass`.
- **Lean slice check:** `lake env lean CaLaw/Rules/BiaDischarge.lean` exited `0` (clean; 0 `sorry`, 0 `native_decide` in `CaLaw/` or `Rules/`).
- **Accounting (`tools/accounting.py`):** No `accounting-vars-bia-discharge.json` exists. Running `python3 tools/accounting.py --rules results/bia-discharge-rules.json --xml src-data/laws-lois-xml/eng/acts/B-3.xml` reports `102 rules, 3 unaccounted items` (all 3 are T1 substring matches on non-override ordinary-English phrases: `BIA-172-1` `"subject to any terms or conditions"`, and `BIA-175-2` / `BIA-175-2-A` `"subject to appeal"`).
- **Comparators / Boundary / Properties:** `python3 tools/comparators.py --rules results/bia-discharge-rules.json --xml-en src-data/laws-lois-xml/eng/acts/B-3.xml --xml-fr src-data/laws-lois-xml/fra/lois/B-3.xml` -> `0 formula rules, 0 unaccounted items` (`not-applicable`; no typed formulas in block).

## Aggregate Counts

- **Rules judged:** 102 of 102 (87 right on all 8 fields)
- **Fields judged:** 816 (`ok`: 794, `wrong`: 4, `missing`: 6, `contestable`: 12)
- **Anchor verification:** 0 failures (all 22 non-`ok` anchors mechanically verified as verbatim substrings of official EN or FR `B-3.xml`)
- **Bilingual pass (*R. v. Daoust*):** 86 `agree`, 13 `diverge-shared-meaning`, 3 `diverge-escalate` (102 of 102 rules checked)
- **Escalations:** 5 | **Gap-call entries:** 13

| Field | `ok` | `wrong` | `missing` | `contestable` |
| --- | ---: | ---: | ---: | ---: |
| `kind` | 99 | 0 | 0 | 3 |
| `actor` | 101 | 1 | 0 | 0 |
| `statement` | 98 | 0 | 1 | 3 |
| `conditions` | 93 | 2 | 4 | 3 |
| `amounts` | 101 | 0 | 0 | 1 |
| `formula` | 102 | 0 | 0 | 0 |
| `overrides` | 98 | 1 | 1 | 2 |
| `defLinks` | 102 | 0 | 0 | 0 |

## `wrong` Findings (4 fields)

1. **`BIA-168.1-3` (`168.1(3)`) — `overrides` (`wrong`):** Encodes `subjectTo` pointing from `168.1(3)` to `"the provisions of this Act concerning the discharge of bankrupts"`, inverting the priority direction (`168.1(3)` makes those general discharge provisions yield to `s. 168.1`, not vice versa, as the edge's own note acknowledges). Anchor: `"to the extent that those provisions are not inconsistent with this section"`.
2. **`BIA-170.1-2` (`170.1(2)`) — `actor` (`wrong`):** Attributes the norm to `"the parties to a mediation under s. 170.1"`, which appears in neither EN (`"A mediation is to be in accordance with prescribed procedures."`) nor FR (`"La procédure de médiation est fixée par les Règles générales."`). Anchor: `"A mediation is to be in accordance with prescribed procedures."`.
3. **`BIA-176-1-b-X` (`176(1)(b)`) — `conditions` (`wrong`):** Compresses the `176(1)` chapeau to `"The bankrupt is subject to a conditional order of discharge"`, dropping both `"on terms ... or on the bankrupt consenting to judgment"` and the termination boundary `"until the terms, conditions or judgment is satisfied"`. Anchor: `"Where an order is granted on terms or conditions or on the bankrupt consenting to judgment, the bankrupt shall, until the terms, conditions or judgment is satisfied,"`.
4. **`BIA-178-1-a` (`178(1)(a)`) — `conditions` (`wrong`):** Applies `"Imposed by a court in respect of an offence"` unscoped across the entire rule (wrongly qualifying limb 2 recognizance/bail debts) while omitting FR's `"en matière pénale"` qualifier on limb 2. Anchor: `"imposed by a court in respect of an offence, or any debt arising out of a recognizance or bail;"`.

## `missing` Findings (6 fields)

1. **`BIA-169-6` (`169(6)`) — `conditions` (`missing`):** Omits `"at the creditor’s latest known address"` (also omitted from `statement`) and omits the recipient list. Anchor: `"send a notice of the hearing, in the prescribed form and manner, to the Superintendent, the bankrupt and every known creditor, at the creditor’s latest known address."`.
2. **`BIA-173-1-b` (`173(1)(b)`) — `conditions` (`missing`):** Omits the second cumulative statutory requirement for books of account: `"and as sufficiently disclose the business transactions and financial position of the bankrupt"`. Anchor: `"the bankrupt has omitted to keep such books of account as are usual and proper in the business carried on by the bankrupt and as sufficiently disclose the business transactions and financial position of the bankrupt"`.
3. **`BIA-176-2` (`176(2)`) — `statement` (`missing`):** Drops the subject-matter extent limit `"with respect to his earnings, income, after-acquired property or dealings"` on answering questions, broadening the revocation trigger. Anchor: `"to attend for examination when required to do so or to answer all questions fully and accurately with respect to his earnings, income, after-acquired property or dealings"`.
4. **`BIA-176-2` (`176(2)`) — `conditions` (`missing`):** Omits both `"with respect to his earnings, income, after-acquired property or dealings"` and `"when required to do so"`. Anchor: `"to attend for examination when required to do so or to answer all questions fully and accurately with respect to his earnings, income, after-acquired property or dealings"`.
5. **`BIA-178-1.1` (`178(1.1)`) — `conditions` (`missing`):** Omits the debt-type precondition (`"who has a debt referred to in paragraph (1)(g) or (g.1)"`), `"under the applicable Act or enactment"`, and `"if the court is satisfied that"`, and silently adopts EN `> 5 years` without noting FR `>= 5 years` (`"depuis au moins cinq ans"`). Anchor: `"At any time after five years after the day on which a bankrupt who has a debt referred to in paragraph (1)(g) or (g.1) ceases to be a full- or part-time student or an eligible apprentice, as the case may be, under the applicable Act or enactment, the court may, on application, order that subsection (1) does not apply to the debt if the court is satisfied that"`.
6. **`BIA-178-1.1` (`178(1.1)`) — `overrides` (`missing`):** Targets `178(1)(g)` and `178(1)(g.1)` while omitting the literally named target `178(1)` (`BIA-178-1`) and `178(1)(h)` (non-released interest on `(g)`/`(g.1)` debts). Anchor: `"order that subsection (1) does not apply to the debt"`.

## `contestable` Findings (12 fields)

1. **`BIA-168.1-1-a-ii` (`168.1(1)(a)(ii)`) — `conditions` (`contestable`):** Omits the disjunctive fallback prerequisite from `(a)(i)` (required to make s. 68 payments) and copies EN `"prescribed jurisdiction"` without noting FR `"pays prescrit"`. Anchor: `"on the expiry of 21 months after the date of bankruptcy unless an opposition to the discharge has been filed before the automatic discharge takes effect;"`.
2. **`BIA-168.1-1-b-ii` (`168.1(1)(b)(ii)`) — `conditions` (`contestable`):** Omits the disjunctive fallback prerequisite from `(b)(i)` (required to make s. 68 payments) and copies EN `"prescribed jurisdiction"` without noting FR `"pays prescrit"`. Anchor: `"on the expiry of 36 months after the date of bankruptcy unless an opposition to the discharge has been filed before the automatic discharge takes effect."`.
3. **`BIA-168.1-6` (`168.1(6)`) — `overrides` (`contestable`):** Encodes `exception` toward `178(1)`, inverting priority for a declaratory certificate reciting debts not released by `178(1)`. Anchor: `"declaring that the bankrupt is discharged and is released from all debts except those matters referred to in subsection 178(1)."`.
4. **`BIA-170-2-A` (`170(2)`) — `conditions` (`contestable`):** Silently adopts the EN comma-separated trustee-forwarding 10-day reading over unambiguous FR `"ainsi qu’aux créanciers qui en ont fait la demande au moins dix jours avant cette date"` (creditor request deadline). Anchor: `"forward a copy thereof to the Superintendent, to the bankrupt and to each creditor who requested a copy not less than ten days, before the day appointed for hearing the application"`.
5. **`BIA-170-2-A` (`170(2)`) — `amounts` (`contestable`):** Amount label `"copies before the hearing (days)"` commits silently to the EN trustee-forwarding reading against FR `"qui en ont fait la demande au moins dix jours avant cette date"`. Anchor: `"qui en ont fait la demande au moins dix jours avant cette date."`.
6. **`BIA-170.1-2` (`170.1(2)`) — `kind` (`contestable`):** Encoded as `duty`, whereas FR `"La procédure de médiation est fixée par les Règles générales."` states a procedural-source delegation (`definition` with actor `"the Act"`). Anchor: `"La procédure de médiation est fixée par les Règles générales."`.
7. **`BIA-170.1-2` (`170.1(2)`) — `statement` (`contestable`):** Over-commits to `"must be conducted"` and omits FR's explicit reference to `"les Règles générales"`. Anchor: `"La procédure de médiation est fixée par les Règles générales."`.
8. **`BIA-170.1-4-a` (`170.1(4)(a)`) — `overrides` (`contestable`):** Encodes `exception` toward `178(1)`, whereas the certificate's release yields to `178(1)`. Anchor: `"issue to the bankrupt a certificate of discharge in the prescribed form releasing the bankrupt from their debts other than those referred to in subsection 178(1);"`.
9. **`BIA-176-1-b-X` (`176(1)(b)`) — `statement` (`contestable`):** Omits `"on terms"`, `"or on the bankrupt consenting to judgment"`, and `"until the terms, conditions or judgment is satisfied"`. Anchor: `"Where an order is granted on terms or conditions or on the bankrupt consenting to judgment, the bankrupt shall, until the terms, conditions or judgment is satisfied,"`.
10. **`BIA-178-1` (`178(1)`) — `kind` (`contestable`):** Encoded as `prohibition` (`actor: "the Act"`), whereas substantively it is a `saving` preserving debts from `178(2)` or a `definition` of non-released debts. Anchor: `"An order of discharge does not release the bankrupt from"`.
11. **`BIA-178-1-a` (`178(1)(a)`) — `statement` (`contestable`):** Tracks EN without reflecting FR's `"en matière pénale"` narrowing on limb 2 recognizance/bail debts under *R. v. Daoust*. Anchor: `"de toute amende, pénalité, ordonnance de restitution ou toute ordonnance similaire infligée ou rendue par un tribunal, ou de toute autre dette provenant d’un engagement ou d’un cautionnement en matière pénale;"`.
12. **`BIA-178-2` (`178(2)`) — `kind` (`contestable`):** Encoded as `exemption`, whereas it defines the primary discharge effect on provable claims (contrast `168.1(1)`/`(5)` encoded as `definition`). Anchor: `"Subject to subsection (1), an order of discharge releases the bankrupt from all claims provable in bankruptcy."`.

## Escalations (5)

1. **`BIA-168.1-1-a-ii`:** Whether standalone `conditions` must carry non-satisfaction of `(a)(i)` (s. 68 payments) and FR `"tout pays prescrit"`.
2. **`BIA-170-2-A`:** Whether `"not less than ten days before"` in `s. 170(2)` governs trustee forwarding of copies (EN comma syntax) or creditor requests for copies (unambiguous FR `"qui en ont fait la demande au moins dix jours avant cette date"`).
3. **`BIA-170.1-2`:** Whether `s. 170.1(2)` is a conduct `duty` (EN `"is to be"`) or a General Rules procedural delegation (`definition`, FR `"est fixée par les Règles générales"`).
4. **`BIA-178-1-a`:** How *R. v. Daoust* combines EN `"imposed by a court in respect of an offence"` (limb 1) and FR `"en matière pénale"` (limb 2) across the two limbs.
5. **`BIA-178-1.1`:** Whether student-loan hardship relief opens strictly after 5 years (EN `"At any time after five years"`) or inclusively at 5 years (FR `"depuis au moins cinq ans"`).

## Corporate, Tax, Securities & CBCA Intersections

- **`BIA-172.1-8` (Tax & Corporate Director Liability):** Defines `"personal income tax debt"` by incorporating ITA s. 223(1) (excluding paras. (b)–(c)) and provincial individual income tax statutes, while expressly carving out corporate tax obligations for which an individual is liable in their capacity as a corporate director (e.g., vicarious director liability under ITA s. 227.1, ETA s. 323, and corporate governance statutes such as the CBCA).
- **`BIA-169-4` (Corporate Discharge Bar):** Prohibits a bankrupt corporation from applying for a discharge unless creditors' claims are satisfied in full (intersecting corporate dissolution/winding-up under the CBCA).
- **`BIA-171-1` (Corporate Governance & De Facto Control):** Requires trustee reporting on corporate debtors' directors, officers, and persons who actively controlled day-to-day operations or directed the incurring of liabilities.
- **`BIA-178-1-e` (Securities & Equity Claims):** Carves out `"equity claim"` (BIA s. 2, including shareholder dividend, capital-return, redemption, and share-purchase/sale misrepresentation claims under corporate and provincial Securities Acts) from non-released fraudulent-misrepresentation debts, meaning equity-claim misrepresentation liabilities are released upon discharge.

## Comparison Against Prior Runs

Prior runs recorded on `main` for `bia-discharge`:
1. `second-reading` by `Anthropic Claude (claude-opus-5-5)` (English only; Round 2 reported `0 wrong` of 918 fields).
2. `cross-family-judge` by `Google Gemini` (`verifications/bia-discharge/google-gemini-2026-12-10.json` / `.md`, EN & FR: `795 ok, 2 wrong, 4 missing, 15 contestable`).

- **Earlier runs' not-checked items covered:** Like the prior `google-gemini-2026-12-10` run, this run checked the **French version** across all 102 rules (left unchecked by the initial same-family `second-reading`).
- **Shared non-`ok` agreements with `google-gemini-2026-12-10` (9 fields):** `BIA-168.1-1-a-ii.conditions` (`contestable`), `BIA-168.1-1-b-ii.conditions` (`contestable`), `BIA-169-6.conditions` (`missing`), `BIA-170.1-2.kind` (`contestable`), `BIA-170.1-2.actor` (`wrong`), `BIA-176-2.conditions` (`missing`), `BIA-178-1-a.conditions` (`wrong`), `BIA-178-1.1.conditions` (`missing`), `BIA-178-1.1.overrides` (`missing`).
- **Field-level disagreements with `google-gemini-2026-12-10` (24 fields):**

| Rule | Field | This Run | Prior Gemini Run | Basis of Disagreement |
| --- | --- | --- | --- | --- |
| `BIA-168.1-3` | `overrides` | `wrong` | `ok` | Inverted priority direction: `subjectTo` points to general discharge provisions instead of `notwithstanding`/`exception`. |
| `BIA-168.1-6` | `overrides` | `contestable` | `ok` | `exception` edge to `178(1)` inverts priority for a declaratory certificate yielding to `178(1)`. |
| `BIA-168.1-6-B` | `conditions` | `ok` | `contestable` | EN splits sentence 2 without repeating `"Without delay"`; statement/conditions track EN. |
| `BIA-170-1-R` | `actor` | `ok` | `contestable` | Inspectors adopt the accompanying resolution; assigning duty to `"the inspectors"` is reasonable. |
| `BIA-170-2-A` | `conditions` | `contestable` | `ok` | EN comma attaches 10 days to trustee forwarding; unambiguous FR attaches 10 days to creditor request. |
| `BIA-170-2-A` | `amounts` | `contestable` | `ok` | Amount label `"copies before the hearing (days)"` commits silently to EN reading against FR. |
| `BIA-170-2-B` | `statement` | `ok` | `contestable` | Contextual reading `"the trustee's own discharge"` mirrors `169(2)` (`"his or her discharge"`). |
| `BIA-170-2-B` | `conditions` | `ok` | `contestable` | Same contextual reading of `"proceeding to the discharge"` as `169(2)`/`170(2)`. |
| `BIA-170.1-2` | `statement` | `contestable` | `ok` | `"must be conducted"` over-commits to EN conduct framing and drops FR `"les Règles générales"`. |
| `BIA-170.1-3-G` | `overrides` | `ok` | `contestable` | Positive incorporation (`"apply, with any modifications"`) uses no statutory override trigger word. |
| `BIA-170.1-4-a` | `overrides` | `contestable` | `ok` | `exception` edge to `178(1)` inverts priority; mediated release yields to `178(1)`. |
| `BIA-171-1` | `statement` | `ok` | `contestable` | Summary is a faithful high-level synthesis of paras. `(a)`–`(d)` with detail preserved in `conditions`/`quote`. |
| `BIA-172.1-2` | `defLinks` | `ok` | `contestable` | Linking `BIA-172.1-8` resolves `"bankrupt referred to in subsection (1)"` transitively. |
| `BIA-172.1-3` | `defLinks` | `ok` | `contestable` | Linking `BIA-172.1-8` resolves `"application for a discharge referred to in subsection (1)"` transitively. |
| `BIA-172.1-4` | `conditions` | `ok` | `contestable` | Listing factors `(a)`–`(d)` in `conditions` is standard prose encoding in this block. |
| `BIA-172.1-8` | `overrides` | `ok` | `contestable` | `"without reference to paragraphs (b) to (c)"` delimits an external ITA cross-reference, not an internal override. |
| `BIA-173-1-b` | `conditions` | `missing` | `ok` | Drops cumulative quality test `"and as sufficiently disclose the business transactions and financial position of the bankrupt"`. |
| `BIA-176-1-b-X` | `statement` | `contestable` | `ok` | Drops `"on terms"`, `"consenting to judgment"`, and `"until ... satisfied"` from `176(1)` chapeau. |
| `BIA-176-1-b-X` | `conditions` | `wrong` | `contestable` | Same chapeau omissions rated `wrong` (omits both consent-to-judgment branch and termination condition). |
| `BIA-176-2` | `statement` | `missing` | `ok` | Drops `"with respect to his earnings, income, after-acquired property or dealings"` limit on answering questions. |
| `BIA-178-1` | `kind` | `contestable` | `ok` | `178(1)` saves liabilities from `178(2)` rather than prohibiting actor conduct (`saving`/`definition`). |
| `BIA-178-1` | `actor` | `ok` | `contestable` | `"the Act"` matches non-human statutory-effect framing. |
| `BIA-178-1-a` | `statement` | `contestable` | `ok` | Omits FR `"en matière pénale"` narrowing on limb 2 recognizance/bail under *R. v. Daoust*. |
| `BIA-178-2` | `kind` | `contestable` | `ok` | Primary discharge effect rather than carving a class out of a charge/duty (`definition` in `168.1`). |

## Not Checked

- `case law`
- `guidance divergence` (BIA General Rules and Superintendent directives)
- `provisions outside the closure` (e.g., ss. 11.1(2), 68, 157.1(3), ITA s. 223(1), federal/provincial student loan and apprentice loan statutes)
- `versions after the pinned date` (consolidated `lims:pit-date` 2026-06-20, XML snapshot `855cdfc`)
