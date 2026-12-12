# Verification Summary: `ita-international` (filed as `second-reading`)

- **Block:** `ita-international` (`International: withholding and foreign affiliates`)
- **Act:** Income Tax Act (`I-3.3`), Part XIII (`ss. 212–218.3`) and Foreign Affiliates (`ss. 90–95, 113`)
- **Statement hash:** `stmt-db3056e9`
- **Layer:** `second-reading` (independent blind bilingual verification; filed as `second-reading` per `docs/judge-prompt.md` because the drafter's model family is not named in `ita-international`'s registry entry on `main` — `verifications[0].who` says `"same model family as drafter"` without naming the family — qualifying as `cross-family-judge` Layer 4 if `ita-international` was not drafted by Google Gemini)
- **Drafter's model family (on `main`):** Not named in `docs/rules-blocks.json` (`ita-international` records `holder: "djennings016"` and `verifications[0].who` as `"independent blind bilingual (EN/FR) second reader subagent (same model family as drafter)"` without naming the drafter's model family).
- **Reviewer of record:** Lawyer agent, `Google Gemini` (Gemini 4 Hydrogen High runner + isolated Gemini Pro statutory advisor for hard/borderline calls)
- **Date:** `2026-12-10`
- **Source version:** Income Tax Act (`I-3.3`), Justice Canada XML snapshot `855cdfc` (`2026-11-16`), `lims:pit-date="2026-06-18"`, `lims:lastAmendedDate="2026-06-18"`, `lims:current-date="2026-10-29"`, English and French
- **Raw verdict file:** [`verifications/ita-international/google-gemini-4-hydrogen-2026-12-10.json`](google-gemini-4-hydrogen-2026-12-10.json)

## Scope & Mechanical Layers

- **Rules judged:** 32 of 32 rules (`256` fields: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`), English and French.
- **Anchor verification:** Every `wrong`, `missing`, and `contestable` verdict is anchored to a verbatim substring of the rule's own official English or French XML text (`0` anchor failures).
- **Mechanical pre-pass (Layers 0–2):**
  - `python3 tools/rules_ita-international.py` (`check()`): `32 rules, 23 override edges (5 encoded, 18 unencoded), 19 definition links`; all quote, override-words, section, `defLink`, and formula checks pass.
  - `python3 tools/check_golden.py --committed-only`: PASSED.
  - `python3 tools/check_counts.py`: PASSED.
  - `lake build CaLaw.Rules.International CaLaw.Rules.InternationalProperties`: clean exit 0 (`14` golden theorems, `4` worked fact-pattern theorems, `10` combo edge theorems, kernel invariants, and `11` full-range properties).
  - `lake env lean tests/boundary/BoundaryInternational.lean`: clean exit 0 (`49` boundary theorems over `11` formula rules, matching `tools/boundary.py` output byte-for-byte; `results/boundary-ita-international.json` notes `2` non-discriminated single-node flips on `ITA-113-1-A1` `sub 1/2` and `ITA-113-1-B` `sub 1`).
  - `tools/accounting.py` (run without a `--vars` file): `32 rules, 129 unaccounted items` (`35 D1`, `72 T1`, `16 T2`, `3 T4`, `3 N1`). Adjudicated per rule: the `35 D1` flags and all `90` flags on `ITA-95-1-FA`/`CFA`/`RTF` are section-wide `95(1)` matching false positives, and `6 T1` flags on `212(1)`/`212(2)`/`212(5)`/`215(6)` reference external deemings; the `11 T1` flags on `ITA-214-3` and `T4` floor flags on `ITA-93-1` and `ITA-95-1-FAPI` correspond to genuine omissions.
  - `tools/comparators.py` (EN+FR): `11 formula rules, 4 unaccounted items` (`en/C1` and `fr/C1` on `ITA-113-1-A1` `1/2`, `en/C1` and `fr/C1` on `ITA-113-1-B` `1`). All 4 are adjudicated as word-literal / numbered-layout false positives (`"exceeds 2 one-half"` / `"une demie"` and `"exceeds (B) one"` / `"l'unité"`).

## Findings Summary

- **Rules clean on all 8 fields:** `14` of `32` (`ITA-212-2`, `ITA-212-5`, `ITA-212-5-1`, `ITA-212-13-1`, `ITA-212-13-2`, `ITA-212.1-1`, `ITA-214-1`, `ITA-90-1`, `ITA-90-6`, `ITA-91-1`, `ITA-91-4`, `ITA-95-1-CFA`, `ITA-95-4-DEP`, and `ITA-113-1-AD` is clean on 7 of 8 with `formula` `contestable`)
- **Fields:** `219 ok`, `2 wrong`, `20 missing`, `15 contestable` (`256` total)

| Field | `ok` | `wrong` | `missing` | `contestable` |
| --- | ---: | ---: | ---: | ---: |
| `kind` | 29 | 1 | 0 | 2 |
| `actor` | 30 | 0 | 0 | 2 |
| `statement` | 26 | 0 | 5 | 1 |
| `conditions` | 27 | 1 | 4 | 0 |
| `amounts` | 30 | 0 | 2 | 0 |
| `formula` | 25 | 0 | 0 | 7 |
| `overrides` | 20 | 0 | 9 | 3 |
| `defLinks` | 32 | 0 | 0 | 0 |

### Substantive Defects & Escalations

1. **`ITA-214-3` (`conditions` `wrong`, `overrides` `missing`, `amounts` `missing`, `statement` `missing`):**
   - `conditions`: `"Part I would require inclusion of the amount if Part I applied"` is **wrong** for para. `214(3)(e)`, whose trigger is a statutory deeming (`"where subsection 130.1(2) would, if Part I were applicable, deem an amount received ... as interest"`), not a Part I income inclusion.
   - `overrides` (Error Pattern #15 / Layer 1 `T1`): encodes only para. `(a)`'s deeming edge and omits **10** distinct operative deeming edges in `(b)`, `(b.1)`, `(c)`, `(d)`, `(e)`, `(f)`, `(f.1)`, `(i)`, `(k)`, and `(l)`.
   - `amounts`: `[]` omits **`90 days`** from subpara. `(f)(i)(B)` despite `statement` explicitly highlighting `"the 90-day timing rule in subpara. (f)(i)(B)"`.
   - `statement`: omits `(f.1)` mutual fund trust `132.1(1)(d)`, `(i)` RRIF `146.3`, `(k)` amateur athlete trust `143.1(2)`, `(l)` NISA `12(10.2)`, and `(f)(i)(C)` `128.1(4)(a)(i)`.
2. **`ITA-218.3-2` (`kind` `wrong`, `actor` `contestable`, `formula` `contestable`, `overrides` `contestable`):**
   - `kind` / `actor`: packs three distinct norms across two actors (`"a non-resident investor ... (and its payer)"`) into one `duty` record: `(a)` statutory deeming (`definition`), `(b)` investor tax liability (`duty`), and `(c)` payer withholding/remittance/filing (`duty`).
   - `formula`: quotes para. `(b)` (`15%` on `"any gain (for greater certainty as determined under section 40)"`), while computing `15/100 * assessableDistribution` (matching `(c)(i)` gross withholding directly and coinciding with `(b)` only absent `s. 40(1)(a)(i)` outlays/expenses and when `assessableDistribution >= 0`).
   - `overrides`: buries `"other than section 150"` in Edge 1's prose target instead of a dedicated `exception` -> `"150"` edge, and sets Edge 2 (`forGreaterCertainty`) target to prose instead of `"40"`.
3. **`ITA-212-1` (`overrides` `missing`, `statement` `missing`, `actor` `contestable`, bilingual `diverge-escalate`):**
   - `overrides`: encodes only `(d)(xii)` -> `212(5)` (without its `"read without reference to"` modifier), omitting external `exception` edges in `(c)(i)` (`104(21)`), `(d)(iv)` (`212(1)(i)`), `(i)` (`214(15)`), `(j)` (`207.6(7)`), `(m)` (`147(10.1)`/`(20)`), and `(y)` (`146.6(7)`).
   - `statement` / `actor`: summarizes `(e)-(y)` as `"enumerated retirement/benefit payments"` (dropping timber royalties, patronage dividends, restrictive covenants, energy grants, NISA, amateur athlete trusts, funeral arrangements, tax informant program, FHSA), and `actor` mislabels non-passive items (`(a)`, `(d)(iii)`, `(h)`, `(j.1)`, `(x)`) as `"passive amounts"`.
4. **`ITA-216-1` (`overrides` `missing`, `conditions` `missing`):**
   - `overrides`: omits para. `(e)`'s explicit `"do not apply"` `exception` edge (`s. 18.2(1)` definitions and `s. 18.21`), plus `s. 149` / `ss. 118-118.9` exclusions in `(a)`/`(d)` and `(a)-(c)` counterfactual deemings.
   - `conditions`: omits partnership receipt (`"or to a partnership of which that person was a member"`) from `conditions[0]`.
5. **`ITA-212.1-1-1` (`kind` `contestable`, `conditions` `missing`, `overrides` `missing`) & `ITA-215-6` (`kind` `contestable`, `conditions` `missing`) & `ITA-215-1` (`overrides` `contestable`):**
   - `ITA-212.1-1-1` bundles `(a)` deeming (`definition`) with `(b)` mandatory PUC reduction (`duty`), omits `(a)(i)`/`(ii)` control and post-March 31, 1977 scope from `conditions`, and omits `(b)`'s `"computed without reference to this section"` counterfactual edge.
   - `ITA-215-6` bundles liability (`duty`) with recovery entitlement (`permission`, truncated out of `quote`) and omits the payment-to-non-resident / tax-paid conditions.
   - `ITA-215-1` omits counterfactual edge for `"if this Act were read without reference to subparagraph 94(3)(a)(viii) and to subsection 216.1(1)"`.
6. **`ITA-92-1` (`statement` `missing`, `conditions` `missing`, `overrides` `missing`, bilingual `diverge-escalate`):**
   - Omits `"before that time"`, `"for the year or any preceding taxation year"`, `"at any time in a taxation year"`, `"in respect of that share"`, counterfactual `"but for"` edges (`ss. 56(4.1), 74.1-75, 1952 Act s. 74`), and the substantive `92(1)(b)(i)` EN/FR divergence.
7. **`ITA-93-1` (`statement` `missing` [Pattern 16 / `T4`], `overrides` `contestable`) & `ITA-95-1-FAPI` (`statement` `missing` [Pattern 16 / `T4`], `amounts` `missing`, `formula` `contestable`, `overrides` `missing`):**
   - `ITA-93-1` `statement` drops `"the amount, if any, by which"` floor words in `(b)` and `"except for the purposes of paragraph 53(1)(a)"`; `overrides` merges `(a)(i)` and `(a)(ii)` deemings into one edge.
   - `ITA-95-1-FAPI` `statement` drops `"the amount, if any, by which"` in `F.1(b)`/`G`, omits `A.1`'s `2x` multiplier (also missing from `amounts`), leaves `formula: null`, and omits counterfactual exclusions/deemings inside `A`–`H`.
8. **`ITA-95-1-FA` (`overrides` `missing`), `ITA-95-1-RTF` (`statement` `contestable`, `overrides` `missing`, `guidanceNotes`), `ITA-95-4-EP` (`overrides` `missing`):**
   - `ITA-95-1-FA` omits counterfactual modification edge targeting `95(4)` `equity percentage` (`ITA-95-4-EP`).
   - `ITA-95-1-RTF` injects external values `38%`, `13%`, `4` (from `ss. 123(1)(a), 123.4` outside the packet) into `statement`, omits `(a)(ii)` partnership computation and its counterfactual deeming edge, and narrows `(b)` `"in any other case"`.
   - `ITA-95-4-EP` omits the `"participating percentage"` modification edge targeting `95(4)(b)`.
9. **Typed formulas (`ITA-91-5`, `ITA-113-1-A1`, `ITA-113-1-B`, `ITA-113-1-C`, and `ITA-113-1-AD` — `formula` `contestable`):**
   - `ITA-91-5` (Escalation #2) and `ITA-113-1-A1`/`-B`/`-C` encode `"the amount by which ... exceeds"` (omitting `"if any"`) as bare `sub`, which can return negative values over unrestricted `Amount` inputs without `s. 257(1)` or domain bounds (`rtf >= 1`, `s113bDed <= taxableSurplusDiv`); `113(1)(a.1)/(b)/(c)` also omit `s. 257(1)` from named gaps. `ITA-113-1-AD` omits a typed formula (`add(exemptSurplusDiv, preAcqSurplusDiv)`) and merges non-contiguous `(a),(d)` while quoting only `(a)`.

### Bilingual Pass (*R. v. Daoust*, all 32 rules)

- **26 `agree`**, **4 `diverge-shared-meaning`**, **2 `diverge-escalate`**:
  1. **`ITA-212-1` (`diverge-escalate`, Escalation #1):** In `s. 212(1)(r)(i)`, EN cites **`paragraph 56(1)(q)`** (RESP inclusion) whereas FR prints **`l'alinéa 56(1)g)`** (erroneous paragraph letter in enacted text). Also in `s. 212(1)(c)(ii)`, EN `"as, on account of, in lieu of payment of or in satisfaction of, a dividend ... other than a taxable dividend"` compares to FR `"au titre d'un dividende non imposable"`.
  2. **`ITA-92-1` (`diverge-escalate`, Escalation #3):** In `s. 92(1)(b)(i)`, EN reads only `"any amount deducted by the taxpayer under subsection 91(2) or (4)"`, completely omitting `"dans le calcul de son revenu pour une année ou pour une année d'imposition antérieure"` and the entire attribution `"but for"` parenthetical (`ss. 56(4.1), 74.1-75, 1952 Act s. 74`) that FR includes and that both languages carry in `(a)` and `(b)(ii)`.
  3. **`ITA-212.1-1-1` (`diverge-shared-meaning`):** In `(b)`, EN `"the amount, if any, by which"` vs FR `"l'excédent"` (omits `"éventuel"`); shared meaning floored at zero via `s. 257(1)`.
  4. **`ITA-93-1` (`diverge-shared-meaning`):** In `(b)`, EN `"the amount, if any, by which"` vs FR `"l'excédent"` (omits `"éventuel"`), and `(b)(ii)` `"the elected amount"` vs `"le montant indiqué dans le document concernant le choix"`.
  5. **`ITA-95-1-FAPI` (`diverge-shared-meaning`):** In `F.1(b)`, EN `"the amount, if any, by which"` vs FR `"l'excédent"` (omits `"éventuel"`).
  6. **`ITA-95-4-DEP` (`diverge-shared-meaning`):** EN `"determine the proportion of 100 ... when expressed as a percentage"` vs FR `"déterminer le pourcentage"` (identical result).

## Corporate / CBCA / Securities Intersections

- `ita-international` governs federal cross-border corporate taxation and withholding (Part XIII and Foreign Affiliates), intersecting corporate-law share-structure and control concepts (`s. 95(1)` *de jure* corporate control and related-person attribution, `s. 95(4)` class-by-class issued share counts for direct equity percentage, `s. 212.1(1)/(1.1)` cross-border corporate reorganizations / paid-up capital reductions, and `s. 218.3(2)` Canadian property mutual fund investments). No direct cross-references to the CBCA or provincial Securities Acts appear in the 32 encoded ITA provisions.

## Disagreements with Prior Run (`verifications/ita-international/second-reading-2026-12-10.md`)

Compared against the prior same-family `second-reading` run (`0` remaining defects after 10 pre-commit fixes; `11/11` typed formulas declared clean; full EN/FR substantive parity asserted):
1. **`ITA-92-1` bilingual (`92(1)(b)(i)`):** Prior run asserted full EN/FR parity outside `92(1)(a)`; this run finds **`diverge-escalate`** because EN `92(1)(b)(i)` omits `"for a year or any preceding taxation year"` and the entire attribution `"but for"` clause (`ss. 56(4.1), 74.1-75, 1952 Act s. 74`) present in FR, plus `missing` verdicts on `statement`, `conditions`, and `overrides`.
2. **`ITA-214-3` (`conditions` `wrong`, `overrides` `missing`, `amounts` `missing`, `statement` `missing`):** Prior run accepted `ITA-214-3` after fixing `statement` to `"(b)-(l)"`; this run finds `conditions` `wrong` for para. `(e)` (`130.1(2)` deeming), `10` missing deeming edges in `overrides` (Pattern 15), `90 days` missing from `amounts`, and `(f.1)`, `(i)`, `(k)`, `(l)`, `(f)(i)(C)` omitted from `statement`.
3. **`ITA-218.3-2` (`kind` `wrong`, `actor`/`formula`/`overrides` `contestable`):** Prior run accepted all fields; this run finds `kind` `wrong` (3 norms / 2 actors bundled) and `formula` `contestable` (conflating para. `(b)` s. 40 gain base with `(c)(i)` gross withholding base).
4. **`ITA-216-1` (`overrides` `missing`, `conditions` `missing`):** Prior run stopped after adding the Part I saving; this run flags missing `(e)` `"do not apply"` (`18.2(1)`, `18.21`), `(a)/(d)` exclusions (`149`, `118-118.9`), `(a)-(c)` deemings, and partnership receipt in `conditions[0]`.
5. **`ITA-212-1` (`overrides`/`statement` `missing`, `actor` `contestable`):** Prior run stopped after adding `212(5)`; this run flags missing external exception edges (`104(21)`, `214(15)`, `207.6(7)`, `147(10.1)/(20)`, `146.6(7)`), missing non-retirement paragraphs in `statement`, and `"passive amounts"` in `actor`.
6. **`ITA-212.1-1-1`, `ITA-215-6`, `ITA-215-1`:** Prior run accepted all fields; this run flags compound-norm `kind` (`contestable`), `conditions` (`missing`), and `overrides` (`missing`/`contestable`).
7. **`ITA-93-1` (`statement` `missing` [Pattern 16 / `T4`], `overrides` `contestable`):** Prior run fixed `overrides` without catching the missing `"the amount, if any, by which"` floor words in `statement` or the bundled `(a)(i)/(ii)` edge.
8. **`ITA-95-1-FA`, `ITA-95-1-RTF`, `ITA-95-1-FAPI`, `ITA-95-4-EP`:** Prior run accepted `overrides`, `statement`, `amounts`, and `formula` (apart from `95(1)-FAPI` `defLinks`); this run flags missing modification/counterfactual edges on all four, Pattern 16 / `T4` + `2x` omission + `formula` `contestable` on `FAPI`, and external `38%/13%/4` rates in `RTF` `statement`.
9. **Typed formulas (`ITA-91-5`, `ITA-113-1-A1`, `ITA-113-1-B`, `ITA-113-1-C`, `ITA-113-1-AD`):** Prior run declared `11/11` typed formulas clean; this run marks bare `sub` on `ITA-91-5` and `ITA-113-1-A1/-B/-C` `contestable` (negative values over unrestricted inputs without `s. 257(1)`), and `ITA-113-1-AD` `formula: null` `contestable`. *(Both runs agree on adjudicating `comparators.py`'s 4 `C1` flags as word-literal false positives.)*

## Not Checked

- **French version:** Checked across all 32 rules via *R. v. Daoust* bilingual pass (not unchecked).
- **Case law:** *De jure* control, factual non-arm's length, residency, and beneficial ownership jurisprudence outside the packet.
- **Guidance divergence:** CRA Income Tax Folios and administrative positions (except noting external `ss. 123(1)(a), 123.4` values `38%/13%/4` in `ITA-95-1-RTF`).
- **Provisions outside the closure:** Unencoded ITA cross-references (`ss. 15, 18.2, 18.21, 18.4, 21, 40, 53, 56, 74.1–75, 80, 80.4, 88, 89(1), 90(7)–(15), 91(2)–(3), 93.1, 94, 94.1, 95(1) unencoded defs, 95(2), 96, 102, 104, 112, 118–118.9, 123–123.4, 126(7), 128.1, 130.1, 131, 132.1, 133, 143.1, 146–149, 150, 186, 207.6, 212(3), 212(13), 214(13)(c), 214(15), 216(4), 216.1, 217(1), 218.3(1), 248(1), 251, 257(1)`), Income Tax Regulations Part LIX (`ss. 5900–5911`), and bilateral income tax treaties / MLI.
- **Versions after the pinned date:** Any amendments or consolidations after `2026-06-18`.

## Bottom Line

`ita-international` has solid Layer 0–2 mechanical artifacts (all 14 golden cases, 4 worked fact patterns, 49 boundary theorems, and 11 full-range properties build and pass cleanly with zero `sorry`/`native_decide`, and `defLinks` cover all 6 encoded `ss. 95(1)/95(4)` definitions without gaps or surplus links). However, field-by-field bilingual verification finds **`2 wrong`**, **`20 missing`**, and **`15 contestable`** verdicts across `18` of `32` rules (`14` rules clean on all 8 fields) and **`2` substantive EN/FR bilingual escalations** (`212(1)(r)(i)` `56(1)(q)` vs `56(1)g)`, and `92(1)(b)(i)` missing the attribution/temporal clause in English). No rules or earlier verification files were modified by this run.
