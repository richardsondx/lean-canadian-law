# Verification Run — `ita-sred` (Google Gemini 4 Hydrogen (High), Blind Bilingual, 2026-12-10)

- **Block:** `ita-sred` (`SR&ED credits`, *Income Tax Act*, I-3.3)
- **Statement hash:** `stmt-92c024c0` (claim issue `#47`)
- **Layer:** `second-reading` (independent blind bilingual run; filed as `second-reading` per `docs/judge-prompt.md` and `.github/PULL_REQUEST_TEMPLATE/verification.md` because `docs/rules-blocks.json` on `main` records `holder: "project maintainers"` without a drafter model family; qualifies as `cross-family-judge` if `ita-sred` was not drafted by Google Gemini)
- **Model family and version:** Google Gemini — `Google Gemini 4 Hydrogen (High)` runner, with isolated `Gemini Pro` advisor escalation on 16 hard/borderline provisions (seeing only draft data, statutory text, `CaLaw/Rules.lean` kinds, and `docs/rule-shape.md`)
- **Date:** `2026-12-10`
- **Source version:** *Income Tax Act* (I-3.3) as consolidated `2026-10-30` (`lims:pit-date="2026-06-18"`, `lims:current-date="2026-10-29"`), from `src-data/laws-lois-xml` snapshot `855cdfc` (`2026-11-16`), English (`eng/acts/I-3.3.xml`) and French (`fra/lois/I-3.3.xml`)
- **Raw verdicts:** [`verifications/ita-sred/google-gemini-4-hydrogen-2026-12-10.json`](google-gemini-4-hydrogen-2026-12-10.json)
- **No rules were modified by this run.**

---

## Mechanical Layers (Layers 0–2)

- `python3 tools/check_golden.py --committed-only` -> `GOLDEN CHECK PASSED (committed-only): every committed-file golden expectation reproduced (0 fault(s) moved to the table class, listed above)`
- `python3 tools/check_counts.py` -> `COUNTS CHECK PASSED: counts.json agrees with every recountable CSV`
- `python3 tools/rules_ita-sred.py --check` -> `I-3.3 SR&ED regime: 60 rules, 25 override edges, 94 definition links, rendered SredCredits.lean` / `all quote, override-words, section, defLink and formula checks pass`
- `lake env lean CaLaw/Rules/SredCredits.lean` / `SredCreditsProperties.lean` / `tests/boundary/BoundarySredCredits.lean` -> all exit clean (`61` boundary theorems over `23` formula rules, matching `tools/boundary.py` byte-for-byte)
- `grep -rnE '\bsorry\b|\bnative_decide\b' CaLaw/ Rules/` -> `NONE FOUND`
- `python3 tools/accounting.py --rules results/ita-sred-rules.json --xml src-data/laws-lois-xml/eng/acts/I-3.3.xml --vars tools/accounting-vars-ita-sred.json` -> `accounting: 60 rules, 25 unaccounted items` (matches `accounting-2026-12-10.json`: 10 `T1`, 13 `D1`, 2 `N1`; of the `T1` flags, `ITA-127-9-ITC` `"is deemed to have been incurred"` in `(e.2)` is a genuine missing deeming edge, while the remaining 9 `T1` flags are ordinary-sense/quoted references, the 13 `D1` flags are shared-span/substring artifacts, and the 2 `N1` flags (`1/2`, `1/4`) are fraction-tuple formatting artifacts since both fractions appear in `amounts`)
- `python3 tools/comparators.py --rules results/ita-sred-rules.json --xml-en src-data/laws-lois-xml/eng/acts/I-3.3.xml --xml-fr src-data/laws-lois-xml/fra/lois/I-3.3.xml` -> `comparator accounting: 23 formula rules, 19 unaccounted items` (matches `comparators-2026-12-10.json`: 16 `$60 million`/`$15 million` vs `60`/`15` units-parsing artifacts EN/FR, 2 `365`-day non-dollar cap flags EN/FR on `ITA-37-9-3`, and 1 FR shared-span `2000` cap artifact on `ITA-127-9-POOL`)

---

## Aggregate Counts

- **Rules judged:** 60 of 60 (`14` all-`ok` on all 8 fields)
- **Fields judged:** 480 (`ok`: 370, `wrong`: 13, `missing`: 56, `contestable`: 41)
- **Anchor verification:** 0 failures (all 110 non-`ok` verdicts mechanically verified against normalized EN or FR XML packet text)
- **Bilingual pass (*R. v. Daoust*):** 51 `agree`, 8 `diverge-shared-meaning`, 1 `diverge-escalate` (all 60 rules checked against EN and FR XML)
- **Gap calls:** 3 | **Escalations:** 2

| Field | `ok` | `wrong` | `missing` | `contestable` |
| --- | ---: | ---: | ---: | ---: |
| `kind` | 58 | 0 | 0 | 2 |
| `actor` | 33 | 1 | 0 | 26 |
| `statement` | 43 | 8 | 0 | 9 |
| `conditions` | 34 | 1 | 24 | 1 |
| `amounts` | 51 | 1 | 7 | 1 |
| `formula` | 58 | 0 | 0 | 2 |
| `overrides` | 49 | 2 | 9 | 0 |
| `defLinks` | 44 | 0 | 16 | 0 |

---

## `wrong` Findings (13 fields across 10 rules)

1. **`ITA-37-1` (`37(1)`) — `statement` (`wrong`):** Mis-cites `section 61.3` in `(f.1)` as `"the subsection 61.3 lesser amounts"`; omits `"of a current nature"` from `(e)(ii)` (making prior s. 127(5) deductions on capital qualified expenditures appear to reduce the s. 37(1) pool); condenses `(b)(ii)`'s hypothetical depreciable-property test; and calls `lesser(claim, excess(incl, red))` `"the cap"` when `excess(incl, red)` is the cap. Anchor: `"an expenditure of a current nature incurred in a preceding taxation year that was a qualified expenditure"`.
2. **`ITA-37-1-1` (`37(1.1)`) — `overrides` (`wrong`):** Sets `target: "37(8)(c)"` with `targetEncoded: false` even though s. 37(8) is encoded in this slice as `ITA-37-8` (`"37(8)"`), leaving the edge unverified by the kernel's `overrides_resolve` check. Anchor: `"Notwithstanding paragraph 37(8)(c)"`.
3. **`ITA-37-6` (`37(6)`) — `overrides` (`wrong`, Error Pattern 15):** Subsection 37(6) states two distinct deemings — (1) the claimed/deducted amount deemed allowed under para. 20(1)(a) regulations, and (2) the property deemed to be of a separate prescribed class — but collapses both into one edge targeting only the first deeming. Anchor: `"and for that purpose the property is deemed to be of a separate prescribed class"`.
4. **`ITA-37-8` (`37(8)`) — `statement` (`wrong`):** Falsely describes proxy-method clause `(a)(ii)(B)` as `"the listed current expenditures"`, ignoring subclause `(B)(III)` which explicitly includes **capital** expenditures (`"an expenditure described in subclause (A)(III)"`); also omits `(a)(ii)(B)(II)` (contract SR&ED on behalf of the taxpayer), general-purpose office equipment/furniture exclusions, and the `(B)(IV)` deeming rule. Anchor: `"(III) an expenditure described in subclause (A)(III), other than an expenditure in respect of general purpose office equipment or furniture"`.
5. **`ITA-37-9` (`37(9)`) — `actor` (`wrong`):** Violates `docs/rule-shape.md` (`"Definition rules carry 'the Act'"`) and falsely narrows the actor to `"a taxpayer paying remuneration to a specified employee"`, whereas paragraph `(9)(b)` applies to any `"employee"`. Anchor: `"paid in respect of an expense incurred for salary or wages paid to an employee"`.
6. **`ITA-37-9` (`37(9)`) — `statement` (`wrong`):** Falsely asserts `"(only the head of paragraph (b) is encoded; the balance of the paragraph is not)"`, whereas the full statutory text of paragraph `(9)(b)` is encoded in `statement` and no balance is omitted. Anchor: `"only if the taxpayer reasonably believes that the salary or wages is not subject to an income or profits tax imposed, because of the employee’s presence or activity in a country other than Canada, by a government of that other country"`.
7. **`ITA-127-9-SAB` (`127(9)`) — `statement` (`wrong`):** Fabricates `"variable B's own two-branch computation (including the 0.1 factor in the paragraph (b) branch) is carried in the variable description above"`; neither variable `B` nor variable `C` has a `0.1` factor, and `B` has only one branch. Anchor: `"B is the amount by which the amount of the expenditure exceeds the total of all amounts that would be required by subsections (18) to (20)"`.
8. **`ITA-127-9-SAB` (`127(9)`) — `amounts` (`wrong`):** Misattributes `$200,000` to `"the subsection 127(11.1) rate computation for variable C"`, whereas `$200,000` appears directly in clause `(b)(ii)` of variable `C` in this s. 127(9) definition. Anchor: `"its taxable income for the year were less than $200,000"`.
9. **`ITA-127-9-ITC` (`127(9)`) — `statement` (`wrong`):** Mislabels `(a.3)` (corporate pre-production mining expenditure) and `(a.4)` (apprenticeship expenditure) as `"flow-through amounts (paragraphs (a.2) to (a.4))"`, omits `(a.21)` (30% critical mineral mining), and omits the `(e.2)` repayment deeming clause. Anchor: `"(a.3) if the taxpayer is a taxable Canadian corporation, the total of (i) the specified percentage of the portion of the taxpayer’s pre-production mining expenditure"`.
10. **`ITA-127-9-ITC` (`127(9)`) — `conditions` (`wrong`):** `conditions[0]` truncates the closing `(l)`/`(m)` proviso into an unconditional exclusion of outlays/expenditures, dropping `"in the course of earning income"` and the triggering condition `"if (l) any of the income is exempt income ... [or] (m) the taxpayer does not file..."`. Anchor: `"in the course of earning income in a particular taxation year, and no amount shall be added under paragraph (b) in computing the taxpayer’s investment tax credit at the end of a particular taxation year in respect of an outlay, expense or expenditure made or incurred by a trust or a partnership in the course of earning income, if (l) any of the income is exempt income or is exempt from tax under this Part, (m) the taxpayer does not file with the Minister a prescribed form"`.
11. **`ITA-127-13` (`127(13)`) — `statement` (`wrong`):** Omits clause `(c)(iii)(A)(II)` (requiring the transferor to pay its own underlying expenditure within 180 days after year-end), omits clause `(c)(iii)(B)` (cascade transfers of prior s. 127(13) pool additions), and omits `(c)(iii)(A)(I)`'s counterfactual reading without ss. 127(26) and 78(4). Anchor: `"(II) is paid by the transferor on or before the day that is 180 days after the end of the particular year, or (B) an amount added because of this subsection to the transferor’s SR&ED qualified expenditure pool at the end of the particular year"`.
12. **`ITA-127.1-2-RITC` (`127.1(2)`) — `statement` (`wrong`):** Describes the s. 127(5) subtraction in `(e)(i)` and `(g)(i)` as `"prior subsection 127(5) deductions"`, dropping **current-year s. 127(5) deductions** (`"for the year"`) and omitting `"(other than an amount deemed by subsection 127.1(3) to be so deducted for the year)"`; also inaccurately states s. 127.1(2.01) replaces this definition. Anchor: `"deducted under subsection 127(5) for the year or a preceding taxation year (other than an amount deemed by subsection 127.1(3) to be so deducted for the year)"`.
13. **`ITA-127.1-2-01` (`127.1(2.01)`) — `statement` (`wrong`):** Same s. 127(5) error in `B(a)` and `D(a)` (drops `"for the year"` and the `s. 127.1(3)` carve-out), and silently adopts EN `A(a)` without recording the severe EN/FR statutory contradiction. Anchor: `"deducted by the taxpayer under subsection 127(5) for the year or a preceding taxation year (other than an amount deemed by subsection (3) to have been so deducted for the year)"`.

---

## `missing` Findings (56 fields)

- **`overrides` (`missing` x9):**
  - `ITA-37-1`: missing `exception` edge to encoded `37(6)` (`"except amounts described in subsection 37(6)"`).
  - `ITA-37-2`: missing `exception` edge to encoded `37(1.4)` (`"(except to the extent that subsection (1.4) deems the expenditures to have been made in Canada)"`).
  - `ITA-37-4`: empty `overrides` despite `"No deduction may be made under this section"` displacing `37(1)` and `37(2)`.
  - `ITA-37-8`: omits `(8)(c)` negative deeming and carve-out (`"shall not be considered to be a business of the taxpayer"`).
  - `ITA-37-9`: omits `exception` edge to `37(8)` (`"does not include, for the purposes of clauses (8)(a)(ii)(A) and (B)"`).
  - `ITA-127-9-ITC`: omits `(e.2)` deeming edge (`"is deemed to have been incurred by the taxpayer in that first taxation year"`, also surfaced by Layer 1 `T1`) and `(l)`/`(m)` closing proviso.
  - `ITA-127-10-21`: omits `exception`/`subjectTo` edge for `"except as otherwise provided in this section"`.
  - `ITA-127.1-2-RITC` & `ITA-127.1-2-01`: omit `exception` edges for `"(other than an amount deemed by subsection 127.1(3) to be so deducted for the year)"` targeting encoded `127.1(3)`.
- **`defLinks` (`missing` x16):**
  - `ITA-37-1` (missing `ITA-37-8`, `ITA-37-6-1`, `ITA-37-6`, `ITA-127-13`), `ITA-37-1-5` (missing `ITA-37-1-4`, `ITA-37-9`), `ITA-37-2` (missing `ITA-37-8`), `ITA-37-9` / `37-9-1` / `37-9-2` / `37-9-3` (missing `ITA-37-8`), `ITA-127-9-SAB` (missing `ITA-127-10-21`, `10-22`, `10-3`), `ITA-127-9-ITC` (missing `ITA-127-10-1`, `ITA-127-7`), `ITA-127-10-1` (missing `ITA-127-10-21`, `10-22`, `10-3`), `ITA-127-10-21` (missing `ITA-127-10-22`), `ITA-127-10-22` (missing `ITA-127-10-21`), `ITA-127.1-1` (missing `ITA-127.1-2-01`, `127.1-2-1`), `ITA-127.1-2-RITC` (missing `ITA-127.1-3`, `ITA-127-7`), `ITA-127.1-2-01` (missing `ITA-127.1-3`), `ITA-127.1-2-3` (missing `ITA-127-10-22`).
- **`conditions` (`missing` x24):** Scope conditions, carve-outs, or triggering clauses omitted from `conditions` on `ITA-37-1`, `37-1-1`, `37-1-3`, `37-1-4`, `37-1-5`, `37-2`, `37-6`, `37-6-1`, `37-8`, `37-9`, `37-9-5`, `37-13`, `127-9-CP`, `127-9-TS`, `127-9-QE`, `127-9-SAB`, `127-9-ECPC`, `127-6`, `127-7`, `127-10-6`, `127-13`, `127-27`, `127-29`, `127.1-2-01`.
- **`amounts` (`missing` x7):** `ITA-37-1` (`2`, `1973`), `ITA-127-9-POOL` (`12` months), `ITA-127-9-ITC` (`15%`, `1` year, carry windows `10`/`3`/`2`/`9`), `ITA-127-10-6` (`3` fiscal years), `ITA-127-27` (`10` years), `ITA-127-29` (`10` years), `ITA-127-34` (`10` years).

---

## `contestable` Findings (41 fields)

- **`actor` (`contestable` x26):** All 26 computation/deeming `definition` rules that carry descriptive actors (`ITA-37-1-1`, `37-1-2`, `37-1-3`, `37-1-4`, `37-1-5`, `37-6`, `37-6-1`, `37-9-1`, `37-9-2`, `37-9-3`, `37-9-5`, `37-12`, `37-13`, `127-9-ITC-A1`, `127-10-1`, `127-10-2`, `127-10-21`, `127-10-22`, `127-10-3`, `127-10-6`, `127-13`, `127.1-1`, `127.1-2-01`, `127.1-2-2`, `127.1-3`, `127.1-4`), flagged because `docs/rule-shape.md` literally states `"Definition rules carry 'the Act'"` while the block follows a descriptive-actor convention on computation/deeming definitions.
- **Substantive `contestable` calls (15 fields):**
  - `kind` (2): `ITA-127-7` (`power` vs `permission` for a private trust's elective return designation) and `ITA-127-10-21` (`definition` vs `applicationGate`, given `statement`'s characterization and Stage 1 `CaLaw/Rules.lean`).
  - `statement` (9): `ITA-37-1-5` (omits `"incurred in the taxation year"`), `ITA-37-6` (EN `"claimed"` vs FR `"déduite"`), `ITA-127-9-CP` (omits `"on all or part of the person's taxable income"`), `ITA-127-9-TS` (reproduces EN `(b)(i)`/`(ii)` without *Daoust* PE resolution), `ITA-127-9-QE` (omits `"to the extent that"` and `"at a time when..."` in `(f)`), `ITA-127-9-ECPC` (omits `"including information filed pursuant to applicable securities laws before the year"`), `ITA-127-7` (omits `"having regard to all the circumstances including the terms and conditions of the trust"`), `ITA-127-10-21` (invokes pre-Stage-1 `"strain recorded here"` workaround despite `applicationGate`), `ITA-127-10-22` (omits naming unencoded gating subsection `127(10.23)`).
  - `conditions` (1): `ITA-127-10-22` (omits cross-shareholding issuance condition and imports conditions from unencoded `127(10.23)` without a marked gap).
  - `amounts` (1): `ITA-127-13` (labels `180` singular `"the paragraph (c) payment deadline"` despite two separate 180-day deadlines in `(c)(ii)` and `(c)(iii)(A)(II)`).
  - `formula` (2): `ITA-127-5` (`lesser(a5, b5)` omits Division E.1 applicability guard — `Expr` limitation), `ITA-127-13` (`lesser(lesser(spec, pool), contracts)` omits excess-specification `nil` override).

---

## Bilingual Pass (*R. v. Daoust*), Gap Calls, and Escalations

- **`diverge-escalate` (1):**
  - **`ITA-127.1-2-01` (`s. 127.1(2.01)`):** EN `A(a)` covers `"qualified expenditures (other than expenditures of a current nature)"` (capital, 40% refundable) and `C(a)` covers `"(other than expenditures of a capital nature)"` (current, 100% refundable). Enacted FR XML prints `"(sauf une dépense en capital)"` in **both** `A(a)` and `C(a)` (0% capital, 140% current). *Daoust* Step 1 fails; Step 2 scheme strongly supports EN, escalated for formal adjudication.
- **`diverge-shared-meaning` (8):**
  - **`ITA-127-9-TS` (`s. 127(9)` `"taxable supplier"`):** EN `(b)` places the Canadian permanent-establishment requirement only in `(ii)` (receivable), leaving `(i)` (payable) unrestricted; FR `b)` applies `"dans le cadre de l'exploitation d'une entreprise par l'entremise d'un établissement stable ... au Canada"` to both payable (`(i)`) and receivable (`(ii)`). Under *Daoust*, the narrower FR text governs both branches.
  - **`ITA-127-13` (`s. 127(13)`):** EN chapeau defines `"transferee"` for `"this subsection and subsection 127(15)"` only; FR defines `"cessionnaire"` for `"au présent paragraphe et aux paragraphes (15) et (16)"` (escalated).
  - **`ITA-37-1(e)(i)` & `ITA-127-9-QE(c)`:** Upstream Justice Canada FR XML source truncations (`"à un montant de remplacement visé par"` and `"une dépense prévue par r contribuable"`); EN supplies intact text (recorded as gap calls).
  - **`ITA-37-6`:** EN `"claimed"` vs FR `"déduite"` (shared meaning: amount deducted under s. 37(1)).
  - **`ITA-37-8(e)(i)`:** FR clarifies prescribed special-purpose building carve-out includes leasehold interests in such buildings.
  - **`ITA-127-9-ITC (l)/(m)`:** FR `"si, selon le cas : l)... m)..."` supplies the missing disjunctive `"or"` between `(l)` and `(m)` and clarifies `(e.2)` chapeau scope.
  - **`ITA-127-10-6`:** FR adds `"immédiatement"` on `"se terminant immédiatement avant"`.
- **Gap call (unencoded statutory gate):** `s. 127(10.23)` (exists in `I-3.3.xml`, gates `s. 127(10.22)` just as `s. 127.1(2.3)` gates `s. 127.1(2.2)`, omitted from slice and unnamed in gap list).
- **Corporate / Securities Law Intersections (steering note):** `ITA-127-9-ECPC` (`s. 127(9)` `"eligible Canadian public corporation"`, `(a)(iv)`) explicitly incorporates `"information filed pursuant to applicable securities laws before the year"` (`"renseignements déclarés en vertu des lois sur les valeurs mobilières avant l'année"`) for de facto non-resident control testing, intersecting provincial/foreign securities reporting regimes; corporate association/control rules (`s. 256` / `s. 251(5)(b)`) intersect `ss. 37(1.1)`, `37(9.2)–(9.5)`, `127(10.2)–(10.6)`, and `127.1(2)–(2.3)`.

---

## Comparison Against Prior Runs

1. **Against `verifications/ita-sred/second-reading-2026-12-10.md` (Layer 3 English-only run):**
   - **Earlier `notChecked` item now covered:** `French version` — this run performed a full per-rule EN+FR *R. v. Daoust* bilingual pass across all 60 rules, uncovering the `ITA-127.1-2-01` statutory contradiction, `ITA-127-9-TS` PE scope divergence, `ITA-127-13` `s. 127(16)` chapeau discrepancy, and the `ITA-37-1(e)(i)`/`ITA-127-9-QE(c)` FR XML truncations.
   - **Substantive disagreements with Layer 3 adjudication:** Layer 3's final adjudication accepted `ITA-127-9-SAB`, `ITA-37-8`, `ITA-127-13`, `ITA-127-9-ITC`, `ITA-127.1-2-RITC`, `ITA-127.1-2-01`, `ITA-37-1`, `ITA-37-6`, `ITA-37-9`, and `ITA-127-10-22` after two fix cycles, whereas this run finds live textual errors (`wrong`) remaining on 10 rules (`ITA-37-1`, `37-1-1`, `37-6`, `37-8`, `37-9`, `127-9-SAB`, `127-9-ITC`, `127-13`, `127.1-2-RITC`, `127.1-2-01`) plus missing override edges, conditions, amounts, and `defLinks`.
   - **Shared `contestable` observations:** Descriptive `actor` on computation/deeming `definition` rules (`rule-shape.md` vs CWB precedent) and `ITA-127-5` formula's Division E.1 guard.
2. **Against `verifications/ita-sred/google-gemini-2026-12-10.json` (prior Dec 10 bilingual run):**
   - **Agreement on core `wrong` findings:** Both blind runs independently identified the core defects in `ITA-37-1` (`statement`), `ITA-37-8` (`statement`), `ITA-37-9` (`actor`, `statement`), `ITA-127-9-SAB` (`statement`, `amounts`), `ITA-127-9-ITC` (`statement`, `conditions`), `ITA-127-13` (`statement`), `ITA-127.1-2-RITC` (`statement`), `ITA-127.1-2-01` (`statement` and `diverge-escalate` EN/FR conflict), and `ITA-127-9-TS` (`diverge-shared-meaning`).
   - **Key disagreements (69 field/bilingual cells total; summary by category):**
     - **Findings caught by the prior run that this run marked `ok` or `contestable`:** `ITA-127.1-2-3` `statement`/`conditions` (`wrong` in prior run for writing `"the cross-shareholding"` where `(2.3)(b)` tests non-common shareholders; `ok` here); `ITA-127.1-4` `defLinks` (`wrong` in prior run for surplus link `ITA-127.1-2-QIL` induced by marginal note; `ok` here); `ITA-37-9-2` and `ITA-37-9-3` `defLinks` (`wrong` in prior run for surplus link `ITA-37-9-1` plus missing `ITA-37-8`/`37-9-5`; `missing` here for `ITA-37-8` only); `ITA-127-9-QE` `statement` (`wrong` in prior run vs `contestable` here); `ITA-127-10-3` & `ITA-127.1-2-2` `overrides` (`contestable` in prior run vs `ok` here); `ITA-127-34`, `ITA-127.1-1`, `ITA-127.1-2-RITC` `conditions` (`missing` in prior run vs `ok` here).
     - **Findings caught by this run that the prior run marked `ok` or less severe:** `ITA-37-1-1` `overrides` (`wrong` here vs `contestable`); `ITA-37-6` `overrides` (`wrong` here vs `missing`) and `statement`/`conditions`; `ITA-37-9` `overrides` (`missing` here vs `ok`); `ITA-127-9-SAB` `conditions`/`defLinks` (`missing` here vs `ok`); `ITA-127-7` `kind`/`statement`/`conditions` (`contestable`/`missing` here vs `ok`); `ITA-127-10-1` & `127-10-22` `defLinks` (`missing` here vs `ok`); `ITA-127-10-21` `statement` (`contestable` here vs `ok`); `ITA-127-13` `amounts`/`formula` (`contestable` here vs `ok`) and bilingual `s. 127(16)` scope discrepancy; `ITA-127.1-2-RITC` & `ITA-127.1-2-01` `overrides` (`missing` here vs `ok` for `127.1(3)` carve-out); uniform `contestable` flagging across all 26 descriptive `definition` actors (`ok` in prior run on 13 of them); and explicit `diverge-shared-meaning` tags on `ITA-37-8(e)(i)`, `ITA-127-9-QE(c)`, `ITA-127-10-6`, and `ITA-127-13`.

---

## Not Checked

- **Case law** (only statutory EN+FR text and slice files were in the packets)
- **Guidance divergence** (CRA SR&ED policies, folios, and application guides were not checked)
- **Provisions outside the closure** (including `s. 248(1)` SR&ED and specified employee, `Reg. 2900` / `2903`, `ss. 181.2`/`181.3`, `s. 125(7)`, `s. 256`, `s. 127(10.23)`, `ss. 127(18)–(20)`, `ss. 127(11.1)`, `(28)`, `(33)`, `(35)`, `ss. 127(9.01)–(9.02)`, `CPP s. 18`, `s. 162(5.3)`)
- **Versions after the pinned date** (`2026-06-18` point-in-time / `2026-10-30` consolidation)
- **Cross-family status** (drafter's model family is not recorded in `docs/rules-blocks.json` on `main`, so cross-family independence cannot be verified from the registry alone)
