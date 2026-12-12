# Verification Summary: `ita-capital-gains-core` (Capital gains core and the principal residence)

- **Block:** `ita-capital-gains-core` (`Income Tax Act (I-3.3)`, statement hash `stmt-a8aae5f6`)
- **Layer:** `second-reading` *(filed as `second-reading` because `docs/rules-blocks.json` on `main` does not record the drafter's model family; it records holder `eddanger` and prior second-reading/re-judgement runs by Anthropic Claude Sonnet 5.5 on 2026-12-10 without naming the drafter's model family. Qualifies as `cross-family-judge` if the block was not drafted by Google Gemini.)*
- **Reviewer of record:** `Google Gemini` (`Gemini 4 Hydrogen High` runner + isolated `Gemini Pro` statutory advisor for hard/borderline calls; no human credential or sign-off)
- **Date:** `2026-12-10`
- **Source version:** `Income Tax Act (I-3.3)`, Justice Canada XML snapshot `855cdfc` (`2026-11-16`), `lims:pit-date="2026-06-18"`, `lims:lastAmendedDate="2026-06-18"`, `lims:current-date="2026-10-29"`, English and French
- **Scope:** `46 of 46 rules`, `368 of 368 fields` (`kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`), full English and French bilingual pass
- **Raw verdicts:** [google-gemini-4-hydrogen-2026-12-10.json](google-gemini-4-hydrogen-2026-12-10.json)

---

## Mechanical Layers (Layers 0–2)

| Check | Result | Notes |
| --- | --- | --- |
| `python3 tools/rules_ita-capital-gains-core.py --check` | Clean (`46 rules`, `31 overrides`, `10 combo theorems`) | All quote, override-words, and section checks pass |
| `python3 tools/check_golden.py --committed-only` | PASSED | 0 faults |
| `python3 tools/check_counts.py` | PASSED | Counts consistent |
| `lake env lean CaLaw/Rules/CapitalGains.lean` | Clean exit `0` | 18 golden + 2 interaction + 10 combination theorems + kernel invariants |
| `lake env lean CaLaw/Rules/CapitalGainsProperties.lean` | Clean exit `0` | Full-range property proofs + Limits `L1` and `L2` recorded in file |
| `lake env lean tests/boundary/BoundaryCapitalGains.lean` | Clean exit `0` | 42 boundary theorems over 18 formula rules |
| `tools/accounting.py` (no `--vars` file) | `46 rules, 43 unaccounted items` | Adjudicated per rule: 2 confirmed (`ITA-41-2`, `ITA-41-3` missing `ITA-248-PROP`); 41 false positives |
| `tools/comparators.py` (EN + FR) | `18 formula rules, 9 flags` | 7 `C3` floor flags (s. 257 / EN `"the amount, if any"`) + 2 `fr/C1` greater-of flags (`s. 46(1)`) |

---

## Defect Counts by Field and Class

- **Totals across 368 fields (46 rules × 8 fields):** `362 ok`, `0 wrong`, `5 missing`, `1 contestable` (`40 of 46 rules` all-`ok`; `0 anchor failures`).

| Field | `ok` | `wrong` | `missing` | `contestable` |
| --- | ---: | ---: | ---: | ---: |
| `kind` | 45 | 0 | 0 | 1 |
| `actor` | 46 | 0 | 0 | 0 |
| `statement` | 46 | 0 | 0 | 0 |
| `conditions` | 43 | 0 | 3 | 0 |
| `amounts` | 46 | 0 | 0 | 0 |
| `formula` | 46 | 0 | 0 | 0 |
| `overrides` | 46 | 0 | 0 | 0 |
| `defLinks` | 44 | 0 | 2 | 0 |

### Findings Detail

1. **`ITA-40-2A` (`40(2)(a)`) — `kind` (`contestable`, escalated):**
   - Encoded as `prohibition` (`actor: "a taxpayer"`), aligning with the disallowance effect and FR (`"le sous-alinéa (1)a)(iii) n’autorise pas le contribuable à demander la déduction d’un montant"`). However, EN frames the rule as fixing when another rule does not apply (`"subparagraph 40(1)(a)(iii) does not apply to permit a taxpayer to claim any amount under that subparagraph in computing a gain for a taxation year if"`), which fits `applicationGate` under `docs/rule-shape.md`. Escalated for Layer 6 adjudication.
2. **`ITA-54-PR` (`54` principal residence) — `conditions` (`missing`):**
   - Lists paras. `(a)/(a.1)/(b)`, `(c)`, `(d)`, and `(e)`, but omits the personal-trust designation and post-2016 qualifying-trust conditions of para. `(c.1)` (and the nested `qualifying individual` conditions of para. `(g)` for `(c.1)(iii.1)(D)`), even though `(c.1)` is the personal-trust counterpart to `(c)` and is summarized in `statement`.
   - Anchor: `"(c.1) where the taxpayer is a personal trust, unless (i) the particular property was designated by the trust in prescribed form and manner to be the taxpayer’s principal residence for the year"`
3. **`ITA-38-A2` (`38(a.2)`) — `conditions` (`missing`):**
   - Lists the qualified-donee exclusion and property descriptions (`s. 110.1(1)(d)` / `total ecological gifts`), but omits the core disjunctive gift trigger from subparas. `(i)` and `(ii)` requiring either a direct gift by the taxpayer or a s. 70 deemed disposition paired with a s. 118.1(5.1) gift by the taxpayer's estate (contrast `ITA-38-A1`).
   - Anchor: `"(i) the disposition is the making of a gift to a qualified donee (other than a private foundation) of a property described, in respect of the taxpayer, in paragraph 110.1(1)(d) or in the definition total ecological gifts in subsection 118.1(1), or (ii) the disposition is deemed by section 70 to have occurred and the property is (A) described in subparagraph (i), and (B) the subject of a gift to which subsection 118.1(5.1) applies and that is made by the taxpayer’s estate to a qualified donee (other than a private foundation)"`
4. **`ITA-40-2B` (`40(2)(b)`) — `conditions` (`missing`):**
   - Lists the residency/principal-residence filter on `B` and the election conditions on `D`, but omits the `B(i)`/`(ii)` gating condition for the `"one plus"` bonus year (requiring the taxpayer to have been resident in Canada during the year that includes the acquisition date), even though `B/C` is passed externally as `prFraction` and `1` is in `amounts`.
   - Anchor: `"if the taxpayer was resident in Canada during the year that includes the acquisition date, one plus the number of taxation years that end after the acquisition date for which the property is the taxpayer’s principal residence and during which the taxpayer was resident in Canada, or (ii) if it is not the case that the taxpayer was resident in Canada during the year that includes the acquisition date, the number of taxation years"`
5. **`ITA-41-2` (`41(2)`) — `defLinks` (`missing`):**
   - Omits `ITA-248-PROP` for standalone `"property"` in the para. `(a)` cultural-property carve-out (`"other than property described in subparagraph 39(1)(a)(i.1)"`), confirmed from Layer 1 `D1` (all other rules in the block using standalone `"property"` link `ITA-248-PROP`; `ITA-54.1-2` in the `D1` suggestion does not apply).
6. **`ITA-41-3` (`41(3)`) — `defLinks` (`missing`):**
   - Omits `ITA-248-PROP` for standalone `"property"` in `"other than property described in subparagraph 39(1)(a)(i.1)"`, confirmed from Layer 1 `D1`.

### Notable Accounting & Comparator Adjudications (Confirmed Clean / False Positives)

- **`ITA-40-2G` (`40(2)(g)`) omitting `ITA-46-5`:** Confirmed **correct** (Layer 1 `D1` false positive). Section 40(2)(g) invokes `"excluded property (within the meaning assigned by subsection 95(1))"`, whereas `ITA-46-5` (`s. 46(5)`) defines `"excluded property"` solely `"For the purpose of this section"`.
- **`ITA-248-CG`, `ITA-248-CL`, `ITA-248-TNG`, `ITA-38-AF`, `ITA-54-CP`:** `D1` flags on pure cross-reference headwords or direct links to `ITA-39-1A`/`39-1B` are non-defects.
- **Compound/anaphoric `D1` flags, shared-text `T1`/`N1` flags, and `comparators.py` `C3`/`fr/C1` flags:** All remaining 41 `accounting.py` flags and all 9 `comparators.py` flags are adjudicated false positives or documented conventions (`ITA-257` floor for `ss. 39(1.1)(b), (c)` and `40(2)(b)`).

---

## Bilingual Pass Highlights (*R. v. Daoust*) & Escalations

- **Summary:** `41 agree`, `3 diverge-shared-meaning`, `2 diverge-escalate`.
- **`ITA-54-PR` (`s. 54` `principal residence` para. `(c.1)(iv)`, `diverge-escalate`):** EN exempts a beneficiary's child `"who was during that calendar year a married person or a person who is in a common-law partnership or a person 18 years or over"`, whereas FR reads `"(sauf un enfant marié ou âgé de 18 ans ou plus au cours de cette année civile)"`, omitting `"vivant en union de fait"` for the child (while including it in `(c)(ii)(C)`, `(c)(ii)(D)`, and the rest of `(c.1)(iv)`). Escalated for Layer 6 adjudication between literal FR Step 1 narrowing vs purposive/contextual EN alignment under *Daoust* Step 2.
- **`ITA-54.1-1` (`s. 54.1(1)(a)`, `diverge-escalate`):** EN `"subsequently becomes ordinarily inhabited by the taxpayer"` vs FR `"reprend la résidence habituelle de ce bien"` (`"resumes"`). Escalated because literal FR implies prior habitation before relocation, potentially excluding a `s. 45(3)` (`para. (b)(ii)`) first-time habitation election, whereas EN and the `54.1(1)` chapeau/`(b)` impose no prior-habitation requirement.
- **`ITA-38-A3` (`38(a.3)(ii)`, `diverge-shared-meaning`):** EN `"½ of the amount, if any, by which"` vs FR `"la moitié de l’excédent"` (omits `"éventuel"`); outer `lesser(tcgUnadjusted, ...)` and EN/`s. 257` yield the floored shared meaning.
- **`ITA-40-2B` (`40(2)(b)` `D(i)(A)(II)`, `diverge-shared-meaning`):** EN `"the amount, if any, by which"` vs FR `"l’excédent"` (omits `"éventuel"`); main formula relies on `s. 257` in both languages.
- **`ITA-40-2C` (`40(2)(c)(i)`, `diverge-shared-meaning`):** EN `"plus the taxpayer’s gain for the year, if any, determined under paragraph 40(2)(b)"` vs FR `"plus son gain pour l’année, déterminé en vertu de l’alinéa b)"`; `40(2)(b)` is already floored by `s. 257`.

---

## Comparison Against Prior Runs

- `verifications/ita-capital-gains-core/` contains only mechanical reports (`boundary-2026-12-10.json`, `comparators-2026-12-10.json`) and no prior raw judge `.json`/`.md` files (`docs/rules-blocks.json` records `verifications: []`).
- Relative to the summary notes in `docs/rules-blocks.json` (which record a clean 22-rule targeted fix-cycle re-judgement by Anthropic Claude Sonnet 5.5 on 2026-12-10 and acceptance of the `s. 257` / `prFraction` / bare-subtraction conventions), this full blind 46-rule run agrees on all 18 typed formulas, `overrides`, `amounts`, `statement`, `actor`, and the three conventions, while identifying 3 `conditions` completeness gaps (`ITA-54-PR`, `ITA-38-A2`, `ITA-40-2B`), 2 `defLinks` consistency omissions (`ITA-41-2`, `ITA-41-3`), 1 `kind` escalation (`ITA-40-2A`), and 2 bilingual divergences (`ITA-54-PR` `(c.1)(iv)`, `ITA-54.1-1` `(a)`).

---

## Corporate, Securities, and Insolvency Intersections

- **`s. 39(1)(c)` (`ITA-39-1C`)** intersects corporate/insolvency statutes via ABIL eligibility on shares of a `small business corporation` and debts of a `Canadian-controlled private corporation` (including a `bankrupt` under the *Bankruptcy and Insolvency Act* (`B-3`) or an insolvent corporation under s. 6 of the *Winding-up and Restructuring Act*), corporate control/non-arm's-length rules (`s. 251`), and share substitutions/reorganizations.
- **`s. 248(1)` `disposition` (`ITA-248-DISP`)** and **`s. 54` `proceeds of disposition` (`ITA-54-POD`)** intersect corporate/securities law (`CBCA` and provincial Securities Acts) on share redemptions/cancellations, corporate amalgamations/mergers (`s. 87`), share issuances, option expiries, and deemed-dividend vs proceeds boundaries (`ss. 55(2), 84(2)-(3), 84.1, 88(2), 212.1, 212.2`).
- **`s. 38(a.1)` (`ITA-38-A1`)** and **`s. 40(2)(a)(ii)` (`ITA-40-2A`)** touch listed securities (`designated stock exchange`, mutual fund corporations/trusts, exchangeable shares) and controlled-corporation reserve bars (`s. 256` control).

---

## Not Checked

- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`

*(Note: `French version` WAS checked across all 46 rules.)*

---

## Bottom Line

`ita-capital-gains-core` is **mechanically clean** (`check_golden`, `check_counts`, `CapitalGains.lean`, `CapitalGainsProperties.lean`, `BoundaryCapitalGains.lean` all pass; 0 `wrong` fields; all 18 typed formulas sound under the recorded `s. 257`, `prFraction`, and `s. 40(2)(c)(ii)` conventions). Six non-`ok` fields remain for follow-up (`conditions` missing `x3` on `ITA-54-PR`, `ITA-38-A2`, `ITA-40-2B`; `defLinks` missing `x2` on `ITA-41-2`, `ITA-41-3`; `kind` contestable `x1` on `ITA-40-2A`), plus two escalated bilingual divergences (`ITA-54-PR` `(c.1)(iv)`, `ITA-54.1-1` `(a)`).
