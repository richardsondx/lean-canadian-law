# Verification run: ita-non-refundable-credits, cross-family judge, Google Gemini (Gemini 4 Hydrogen)

- **Block:** `ita-non-refundable-credits` (`Non-refundable credits`, Income Tax Act ss. 118 to 118.95, plus s. 117.1)
- **Statement hash:** `stmt-9d9d4f57` (claim issue `#63`)
- **Layer:** `cross-family-judge` (Layer 4). Drafter and Stage 1 / Layer 3 readers were Anthropic Claude Sonnet 5.5 (`claude-sonnet-5-5`, per `docs/rules-blocks.json`); this judge is Google Gemini and was blind to all earlier runs' reasoning until raw verdicts were written and anchor-verified.
- **Model family and version:** `Google Gemini` — `google/gemini-4-hydrogen` runner with isolated `Pro` (`research`) second reader on 39 escalated rules + actor convention
- **Date:** `2026-12-10`
- **Source version:** Income Tax Act (`I-3.3`) as consolidated `2026-10-30` (`lims pit-date 2026-06-18`, `lims lastAmendedDate 2026-06-18`, `lims current-date 2026-10-29`), English (`eng/acts/I-3.3.xml`) and French (`fra/lois/I-3.3.xml`) in `src-data/laws-lois-xml`
- **Scope:** `194 of 194` rules, `1,552 of 1,552` fields (`kind`, `actor`, `statement`, `conditions`, `overrides`, `formula`, `amounts`, `defLinks`), English and French official XML across 5 blind sittings plus escalated statutory second reading

## Mechanical Pre-Pass (Layers 0–2)

Executed prior to judging:
- `python3 tools/check_golden.py --committed-only` -> `GOLDEN CHECK PASSED (committed-only): every committed-file golden expectation reproduced`
- `python3 tools/check_counts.py` -> `COUNTS CHECK PASSED: counts.json agrees with every recountable CSV`
- `python3 tools/rules_ita-non-refundable-credits.py` -> `I-3.3 ita-non-refundable-credits: 194 rules (135 definitions), 134 override edges (62 resolved inside the block, 72 marked unencoded), 39 combination theorems` / `all quote, override-words and section checks pass`
- `python3 tools/accounting.py --rules results/ita-non-refundable-credits-rules.json --xml src-data/laws-lois-xml/eng/acts/I-3.3.xml --vars tools/accounting-vars-ita-non-refundable-credits.json` -> exit 1, `101 unaccounted items` (95 `D1` `"individual"` false positives scoped to `s. 118.04(1)`, 1 `D1` marginal-note artifact on `118.02(2)`, 3 `T1` ordinary phrases on `118.4(1)(e)`, `118.1(19)`, `118.5(1.2)`, and 2 `N1` `1/2` fractions on `118.02-1-QSE`, `118.04-1-DWELL` — all non-defects upon inspection against XML)
- `python3 tools/comparators.py --rules results/ita-non-refundable-credits-rules.json --xml-en src-data/laws-lois-xml/eng/acts/I-3.3.xml --xml-fr src-data/laws-lois-xml/fra/lois/I-3.3.xml` -> exit 1, `comparator accounting: 53 formula rules, 29 unaccounted items`
- `python3 tools/boundary.py` -> `159 theorems over 53 formula rules` (4 suite gaps, 2 value-inert flips); `lake env lean` clean on `NonRefundableCredits.lean`, `NonRefundableCreditsProperties.lean`, `tests/boundary/BoundaryNonRefundableCredits.lean`; `grep` found no `sorry` or `native_decide`

## Counts & Defect Breakdown

- **Rule totals:** `115` of `194` rules `ok` on all 8 fields; `79` rules carry at least one non-`ok` field (`36` `wrong`, `6` `missing`, `76` `contestable` = `118` non-`ok` fields of `1,552`, `1,434` `ok`; **0 anchor failures**).
- **By field (`ok / wrong / missing / contestable`):**
  - `kind`: `192 / 1 / 0 / 1`
  - `actor`: `149 / 8 / 0 / 37`
  - `statement`: `165 / 13 / 0 / 16`
  - `conditions`: `178 / 8 / 0 / 8`
  - `overrides`: `187 / 2 / 2 / 3`
  - `formula`: `181 / 3 / 0 / 10`
  - `amounts`: `194 / 0 / 0 / 0`
  - `defLinks`: `188 / 1 / 4 / 1`
- **Bilingual pass (`194 / 194` EN+FR rules):** `163 agree`, `22 diverge-shared-meaning`, `9 diverge-escalate` (`ITA-118.06-1`, `ITA-118.07-1-SERV`, `ITA-118.2-2-L`, `ITA-118.2-2-L1`, `ITA-118.2-2-L91`, `ITA-118.4-1-C1`, `ITA-118.1-1-TECO`, `ITA-118.1-11`, `ITA-118.61-2`).

## Substantive Findings (`wrong` and `missing`)

### Confirmed non-floor / substantive formula & condition defects
1. **`ITA-118-1-A` (`statement` `wrong`, `formula` `wrong`) & `ITA-118-1-B` (`statement` `wrong`, `formula` `wrong`):** `C + C.01 - C.1` (`118(1)(a)(ii)`) and `D + D.01 - D.1` (`118(1)(b)(iv)`) are standalone algebraic formulas added to `bpa` (`(i)`/`(iii)`). Under **ITA s. 257**, any negative algebraic formula result is deemed nil — so unfloored `sub(bpa, spouseInc)` / `sub(bpa, depInc)` computes the **wrong positive tax credit** (eroding the taxpayer's own `bpa`) whenever `bpa < inc <= 2 * bpa`, and negative values above `2 * bpa`. Both `statement`s also falsely assert `"The statute states no floor"`.
2. **`ITA-118.1-13.2-B2` (`formula` `wrong`, `statement` `wrong`, `conditions` `wrong`, `actor` `wrong`):** Encodes `excess(fmvOther, sub(fmvOther, nqsFmv))`. Algebraically `fmvOther - (fmvOther - nqsFmv) = nqsFmv`, cancelling `fmvOther` identically so that when `nqsFmv > fmvOther`, the formula outputs `nqsFmv` rather than bounding at `fmvOther` (because `(B)` under para. `(a)` cannot go negative).
3. **`ITA-118.5-1-A` (`statement` `wrong`, `conditions` `wrong`):** Imports subparagraph `(ii.1)`'s `"courses that are not at the postsecondary school level"` qualifier into subparagraph `(ii.2)`. Statutory `(ii.2)` applies to *all* fees paid to a certified institution under `(ii)` when `(A)` or `(B)` holds.
4. **`ITA-118.04-1-QEXP` (`statement` `wrong`, `conditions` `wrong`):** Misstates exclusion `(a)` as all `"used goods"`, omitting `"by the individual or by a qualifying relation in respect of the individual"`.
5. **`ITA-118.2-2-B1-DEATH` (`conditions` `wrong`; `statement` `contestable`, `defLinks` `contestable`):** Condition 1 imports `"all the conditions of ITA-118.2-2-B1"`, whose own conditions require `"the individual does not die in the year"`, directly contradicting Condition 2 (`"the individual dies in the year"`).
6. **`ITA-118.2-2-G` (`conditions` `wrong`, `defLinks` `missing`; `statement` `contestable`):** Makes `"one individual who accompanied the patient"` and written medical certification of needing an attendant unconditional prerequisites of `118.2(2)(g)` rather than scoping them to `(ii)` (companion transport) only; also omits `ITA-118.4-2` (`"medical practitioner"`).
7. **`ITA-118.3-1-U18` (`statement` `wrong`):** Copy-paste error asserting `"The statute states no floor and this formula needs none"` despite `C(a)` containing two explicit `"the amount, if any, by which ... exceeds"` floors encoded as nested `excess` nodes.
8. **`ITA-118.1-14` (`conditions` `wrong`, `actor` `wrong`):** Flips conjunctive `"subparagraphs 85.1(1)(a)(i) and 85.1(1)(a)(ii)"` (`FR`: `"et"`) to disjunctive `"or"`.
9. **`ITA-118.1-15` (`conditions` `wrong`, `overrides` `missing`, `actor` `wrong`):** Error Pattern 14 / `docs/rule-shape.md`: places the interest saving clause (`"except that the amount of interest payable..."`) in `conditions` instead of an `exception` override edge (saving note).
10. **`ITA-118.1-21` (`kind` `wrong`, `actor` `contestable`):** Encoded as `exemption` instead of `prohibition` (`"no amount in respect of the option is to be included..."`).
11. **`ITA-118.1-1-TECO` (`statement` `wrong`, `conditions` `wrong`, `defLinks` `missing`):** Truncates para. `(c)` (omitting death, GRE `118.1(5.1)`, and `104(13.4)(a)` trust sub-cases), misses the EN `"held by the trust"` vs FR `"détenu par la succession"` divergence, and cross-references `"the definition of total charitable gifts"` (`ITA-118.1-1-TCG`) + `s. 118.1(5.1)` without linking `ITA-118.1-1-TCG`.
12. **`ITA-118.91-B2` & `ITA-118.95-B` (`overrides` `wrong`):** Both emit a false resolved `exception` edge (`targetEncoded: true`) to `"118(10)"` even though both statutes explicitly carve out `(other than subsections 118(3) and (10))`, and both omit resolved edges to encoded `s. 118` rules (`118(1)(a)-(c)`, `118(2)`, `118(11)`).
13. **False `"statute states no floor"` statements omitting ITA s. 257 (`statement` `wrong`, `formula` `contestable`):** `ITA-118-2`, `ITA-118-11`, `ITA-118-11-2025`, `ITA-118.04-3`, `ITA-118.2-1` (plus `ITA-118.1-1-TG`), and `ITA-118.2-1` also omits that each dependant's standalone `E - F` formula in `D` is floored by `s. 257`.

### Missing links, overrides & wrong statutory actors
- **`ITA-117.1-1` (`defLinks` `wrong`, `overrides` `missing`):** Surplus link to `ITA-118-1.1` (`basic personal amount` is never used by `s. 117.1(1)`), and missing `exception` edge for `"but for subsection (3)"`.
- **`ITA-118.2-2-H` (`defLinks` `missing`) & `ITA-118.6-3` (`defLinks` `missing`):** Missing `ITA-118.4-2` (`"medical practitioner"` / s. 118.4(2) practitioners) and `ITA-118.4-1-C1` (expressly cited by `118.6(3)(b)(iv)`).
- **Substantively wrong `actor` (`8` rules):** `ITA-118.1-5.1` (deceased individual's GRE), `ITA-118.1-5.2` (insurer/RRSP/RRIF/TFSA after death), `ITA-118.1-8` (partnership gift), `ITA-118.1-10` & `ITA-118.1-10.1` (corporate `110.1` / `"taxpayer"`), plus `118.1-13.2-B2`, `118.1-14`, `118.1-15` (donee exchange / post-death `definition` rules carrying `"an individual making a gift"`). Note: `ITA-118.1-5.1`'s `kind: applicationGate` is valid in `CaLaw/Rules.lean` (Stage 1 extension), though `docs/rule-shape.md` text has not yet been updated to reflect `RuleKind`.

## Gap Calls & Escalations (`contestable`)

- **ITA s. 257 nil-floor gap (`10` formula rules):** Formal `gapCall` recorded on `ITA-118-1-A`, `ITA-118-1-B`, `ITA-118-2`, `ITA-118-11`, `ITA-118-11-2025`, `ITA-118.04-3`, `ITA-118.2-1`, `ITA-118.2-1-F`, `ITA-118.1-1-TG`, and `ITA-118.61-1` (`ITA-118-11-2025` also flagged `contestable` for hardcoding 2026 consolidated `14%` for `B` in a 2025-only formula).
- **`diverge-escalate` bilingual conflicts (9 rules):**
  1. `ITA-118.06-1` & `ITA-118.07-1-SERV`: EN excludes all volunteer services at a fire department / SAR org if any paid service is performed there; FR excludes only the non-volunteer services (`autrement qu'à titre de volontaire`). (`ITA-118.07-1-SERV` completely failed to note this divergence.)
  2. `ITA-118.2-2-L` & `ITA-118.2-2-L1`: EN `"the patient"` vs FR `"le particulier"` / `"du particulier"` (cutting out spouse/dependant; `118.2-2-L1` omits noting it).
  3. `ITA-118.2-2-L91`: EN `"primary education"` vs FR `"enseignement général"` (unflagged in rule).
  4. `ITA-118.4-1-C1`: EN `"adaptive functioning"` vs FR `"l'apprentissage fonctionnel à l'indépendance"`.
  5. `ITA-118.1-1-TECO`: EN `"held by the trust"` vs FR `"détenu par la succession"` (unflagged in rule).
  6. `ITA-118.1-11`: EN `"shall be made"` (`duty`) vs FR `"le ministre peut établir"` (`power`).
  7. `ITA-118.61-2`: EN `"subsections 118(1) to (10)"` vs FR `"l'un des articles 118 à 118.07"` (FR includes `s. 118(11)` top-up credit; unflagged in rule).
- **Other `contestable` items:** `36` general `definition` rules carrying taxpayer/individual actors instead of `"the Act"` (`docs/rule-shape.md`); `ITA-118.2-2-L5` aggregate `$2,000` claim limit vs single-claimant cap formula; `ITA-118.1-9` / `ITA-118.5-1-C` / `ITA-118.6-1-DEI` (`commuted` vs `fait régulièrement la navette`); `ITA-118.1-5.2` `(a)` `s. 70(3)` carve-out omitted from `conditions`; `ITA-118.1-13.2-A` negative FMV exposure; `ITA-118.91-B1`, `ITA-118.94`, `ITA-118.95-A` partial resolution of encoded sections inside range placeholders.

## Against Prior Runs

1. **Against `second-reading-2026-12-10.md` (Claude Sonnet 5.5 final Pass E state, 0 open field defects):**
   - Disagrees on all `118` non-`ok` fields (`36` `wrong`, `6` `missing`, `76` `contestable`) across `79` rules.
   - **Covered earlier `notChecked` items:** (i) full EN/FR *R. v. Daoust* bilingual pass across all `194` rules (`second-reading` only spot-read outside flagged items), uncovering unflagged divergences on `ITA-118.07-1-SERV`, `ITA-118.2-2-L1`, `ITA-118.2-2-L91`, `ITA-118.1-1-TECO`, `ITA-118.5-1-C`, and `ITA-118.61-2`; and (ii) independent cross-family reading of all 6 Pass E modified rules (`ITA-118.2-2-L`, `ITA-118.2-2.2`, `ITA-118.2-3B`, `ITA-118.1-1-TCUL`, `ITA-118.1-7.1`, `ITA-118.1-22`).
2. **Against `google-gemini-2026-12-10.json` (earlier Gemini cross-family run: `1,399 ok / 39 wrong / 45 missing / 69 contestable`):**
   - Exact agreement on `1,369` of `1,552` fields (`88.2%`), including the shared core substantive bugs (`ITA-117.1-1`, `ITA-118.04-1-QEXP`, `ITA-118.2-2-B1-DEATH`, `ITA-118.2-2-G`/`H`, `ITA-118.3-1-U18`, `ITA-118.1-10`/`10.1`, `ITA-118.1-13.2-B2`, `ITA-118.1-14`, `ITA-118.1-15`, `ITA-118.1-21`, `ITA-118.5-1-A`, `ITA-118.6-3`, `ITA-118.91-B2`, `ITA-118.95-B`).
   - **Disagreements (`183` fields across 4 main axes):**
     - **ITA s. 257 nil-floor treatment (`14` fields):** We grade `ITA-118-1-A` & `ITA-118-1-B` `formula` + `statement` `wrong`, and `118-2`/`118-11`/`118-11-2025`/`118.04-3`/`118.2-1`/`118.1-1-TG` `statement` `wrong` + `formula` `contestable` (`gapCall`: `s. 257`); the prior run marked `118-1-A`/`1-B`/`118-2`/`118.04-3`/`118.2-1`/`118.1-1-TG`/`118.61-1` `ok` and flagged only `ITA-118.2-1-D` `statement` `wrong`.
     - **Actor convention (`45` fields):** We grade the `36` descriptive `definition` rules `contestable` (`"the Act"`) and `8` post-death/partnership/corporate/donee rules `wrong` (`5.1`, `5.2`, `8`, `10`, `10.1`, `13.2-B2`, `14`, `15`), whereas the prior run marked `5.1`, `5.2`, `8`, `13.2-B2`, `14`, `15` `ok` while flagging `118.1-2` and 4 ministerial power rules (`118.02-3`, `118.04-5`, `118.05-4`, `118.3-3`).
     - **`ITA-118.1-1-TECO` (`3` fields):** Our run caught the truncated `(c)` death/trust conditions, omitted `ITA-118.1-1-TCG` link, and missed `"held by the trust"` vs `"détenu par la succession"` divergence (`statement` `wrong`, `conditions` `wrong`, `defLinks` `missing`); prior run marked `statement` and `defLinks` `ok` and `conditions` `missing`.
     - **Rule-shape strictness & bilingual diffs (~`121` fields):** Our run additionally caught `ITA-118.61-2` (`118(11)` FR capture) and `ITA-118.2-2-L91` (`primary` vs `général`), while treating `deeming` provision targets, implicit `amounts` thresholds already in text/formula (`age 16/18`, `12 months`, `100 years`, therapy hours), `118.5-1.1` `paid` vs `payés`, and secondary cross-reference `defLinks` as `ok` or covered by existing links.

## Not Checked

- **Case law:** No judicial decisions were supplied in the block packets.
- **Guidance divergence:** CRA Income Tax Folios and Interpretation Bulletins were not consulted beyond text-vs-practice claims in rule statements.
- **Provisions outside the closure:** Unencoded rules held by claim `#60` (`ita-seniors-families`), regulations (`s. 118.2(2)`/`117.1`), and external ITA provisions (`ss. 117(2), 117.1(3), 248(1), 250-252, 257`) were checked only where quoted/invoked.
- **Versions after the pinned date:** Amendments or consolidations after `2026-10-30` (`lims pit-date 2026-06-18`).

## Bottom Line

**No rule was modified by this run.** Mechanical checks (golden, counts, block checker, Lean kernel) and boundary proofs pass over the existing definitions, **115 of 194 rules are clean across all 8 fields**, and the `0` anchor failures confirm high precision across the `36` confirmed `wrong` and `6` `missing` findings. Before treating `ita-non-refundable-credits` as defect-free, a separate fix PR should resolve the **ITA s. 257 inner-formula bug in `ITA-118-1-A`/`1-B`** (plus the misleading `"statute states no floor"` statements across 8 rules), the **algebraic cancellation bug in `ITA-118.1-13.2-B2`**, the **contradictory `B1-DEATH` / `118.2-2-G` / `118.5-1-A` / `118.04-1-QEXP` / `118.1-14` / `118.1-15` / `118.1-21` / `118.3-1-U18` / `118.91-B2` / `118.95-B` defects**, the missing `ITA-118.4-2`/`118.4-1-C1`/`118.1-1-TCG` `defLinks`, and the Layer 6 bilingual/rule-shape escalations (including `ITA-118.61-2`, `118.06-1`/`118.07-1-SERV`, `118.2-2-L`/`L1`/`L91`, `118.1-1-TECO`, and `118.1-11`).
