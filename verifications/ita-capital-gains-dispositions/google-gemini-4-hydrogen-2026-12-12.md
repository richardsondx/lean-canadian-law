# Verification Summary: `ita-capital-gains-dispositions` (Capital gains: special dispositions)

- **Block:** `ita-capital-gains-dispositions` (`Income Tax Act (I-3.3)`, statement hash `stmt-74848bc2`)
- **Layer:** `second-reading` *(filed as `second-reading` because `docs/rules-blocks.json` on `main` does not record the drafter's model family; it records holder `richardsondx` and prior second-reading/re-judgment runs by `Muse / Muse Wonder` on `2026-12-10` without naming the drafter's model family. This run is an independent blind bilingual verification by `Google Gemini`; if the block was not drafted by `Google Gemini`, this run qualifies as `cross-family-judge`.)*
- **Reviewer of record:** `Google Gemini` (`Gemini 4 Hydrogen High` runner + isolated `Gemini Pro` statutory advisor for hard/borderline calls; no human credential or sign-off)
- **Date:** `2026-12-12`
- **Source version:** `Income Tax Act (I-3.3)`, Justice Canada XML snapshot `855cdfc` (`2026-11-16`), `lims:pit-date="2026-06-18"`, `lims:lastAmendedDate="2026-06-18"`, `lims:current-date="2026-10-29"`, English and French
- **Scope:** `115 of 115 rules`, `920 of 920 fields` (`kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`), full English and French bilingual pass
- **Raw verdicts:** [google-gemini-4-hydrogen-2026-12-12.json](google-gemini-4-hydrogen-2026-12-12.json)

---

## Mechanical Layers (Layers 0–2)

| Check | Result | Notes |
| --- | --- | --- |
| `python3 tools/rules_ita-capital-gains-dispositions.py` | Clean (`115 rules`, `107 override edges`, `10 combo theorems`) | 21 edges resolved inside block, 86 marked unencoded; all quote, override-words, and section checks pass |
| `python3 tools/check_golden.py --committed-only` | PASSED | 0 faults moved to table class |
| `python3 tools/check_counts.py` | PASSED | Counts consistent |
| `lake build CaLaw.Rules.CapitalGainsDispositions CaLaw.Rules.CapitalGainsDispositionsProperties` | Clean exit `0` | Kernel invariants, 17 golden + 2 combo + 10 combination theorems, full-range property proofs + Limits recorded (`ecgb_balance_can_be_negative`, `replacement_cost_can_be_negative`) |
| `lake env lean tests/boundary/BoundaryCapitalGainsDispositions.lean` | Clean exit `0` | 58 boundary theorems over 29 formula rules |
| `grep -rnE '\b(sorry\|native_decide)\b' CaLaw/ Rules/` | CLEAN | None found |
| `tools/accounting.py` (no `--vars` file) | `115 rules, 100 unaccounted items` | 4 sustained items (`D1` `ITA-39-2.02` -> `ITA-39-2.01`, `D1` `ITA-44.1-12` -> `ITA-44.1-QD`, `N1` `ITA-39.1-1ECGB` missing `11/10` / `3/2` / `4/3`, `T1` `ITA-39-2.1` -> `39(2)`); remaining 96 flags are tool false positives (`ITA-43-3` `'disposition'`, `ITA-40-7` `'principal residence'`, `ITA-40-3.5` `'designated liquidation and dissolution'`, counterfactual `'in the absence of'`, `ITA-42-1DEF` shared-text deemings, `ITA-44-1` chapeau/`ITA-44-1F` prose minus, `N1` fractions inside statements/amounts) |
| `tools/comparators.py` (EN + FR) | `29 formula rules, 12 flags` | All 12 `C3` floor flags adjudicated: `s. 257` nil floor (`ITA-39.1-2`, `ITA-39.1-4`, `ITA-40-3.11`) or local text floor/excess wording (`ITA-40-2I`, `ITA-40-3`, `ITA-40-14`, `ITA-40-16`, `ITA-44.1-2`) |

---

## Defect Counts by Field and Class

- **Totals across 920 fields (115 rules × 8 fields):** `886 ok`, `14 wrong`, `11 missing`, `9 contestable` (`88 of 115 rules` all-`ok`; `0 anchor failures` raw or normalized).

| Field | `ok` | `wrong` | `missing` | `contestable` |
| --- | ---: | ---: | ---: | ---: |
| `kind` | 102 | 8 | 0 | 5 |
| `actor` | 115 | 0 | 0 | 0 |
| `statement` | 109 | 5 | 0 | 1 |
| `conditions` | 114 | 0 | 1 | 0 |
| `amounts` | 113 | 0 | 1 | 1 |
| `formula` | 113 | 1 | 0 | 1 |
| `overrides` | 111 | 0 | 3 | 1 |
| `defLinks` | 109 | 0 | 6 | 0 |

### Findings Detail

1. **`kind` (`wrong` x8, `contestable` x5 — Pattern 13 / `CaLaw/Rules.lean` vs legacy `docs/rule-shape.md`):**
   - **`wrong` (x8):** `ITA-38.2` (`38.2` proportional application gate for `38(a.1)`/`(a.2)` and `38(a)`, mislabelled `"pilot convention for computation provisions"`), `ITA-39-2.3` (`39(2.3)` election non-application gate for `39(2.1)` and `95(2)(g.04)`), `ITA-39-5` (`39(5)` non-application gate for `39(4)`), `ITA-40-2E3` (`40(2)(e.3)` non-application gate for `40(2)(e.2)`), `ITA-40-3.19` (`40(3.19)` priority gate: FR `"le paragraphe (3.1) prévaut sur le paragraphe (3)"`), `ITA-40-3.2` (`40(3.2)` priority gate: FR `"les alinéas 98(1)c) et 98.1(1)c) prévalent sur le paragraphe (3.1)"`), `ITA-44-3` (`44(3)` non-application gate for `70(3)`), and `ITA-44-7` (`44(7)` non-application gate for `44(1)(e)(iii)`). Under `CaLaw/Rules.lean` (Stage 1) and Pattern 13, each fixes when another rule applies and must be `applicationGate` rather than `definition`.
   - **`contestable` (x5, escalated):** `ITA-40-3.3`, `ITA-40-10`, `ITA-40-13`, `ITA-40-15` (gates that explicitly record the legacy `docs/rule-shape.md` strain in `statement` + `subjectTo` edge), and `ITA-40-3.61` (saving rule explicitly marked as `"a saving"` with `exception` edges under legacy `docs/rule-shape.md`, where `CaLaw/Rules.lean` now supplies `RuleKind.saving`).
2. **Formula floor (`ITA s. 257` / Pattern 22) & formula/statement fidelity:**
   - **`ITA-39.1-1ECGB` (`39.1(1)` `exempt capital gains balance`) — `formula` `wrong`, `statement` `contestable`, `amounts` `missing`:** Formula `A - B - C - F` lacks a `"positive or negative"` (`"positif ou négatif"`) carve-out, so `ITA s. 257` (`ITA-257`) applies (as on sibling rules `ITA-39.1-2` and `ITA-39.1-4`), making bare `sub(sub(sub(aAmt, bAmt), cAmt), fAmt)` **wrong** and `statement`'s `"the text states no floor"` **contestable**. Further, `11/10` (`A(b)(ii)(A)`) is absent from both `amounts` and `statement` (`accounting.py` `N1`), and `4/3`, `3/2`, and `2` (`twice`) are absent from `amounts`.
   - **`ITA-40-12` (`40(12)`) — `statement` `wrong`:** `statement`'s `"Reading recorded"` gloss falsely claims `"the text works by substitution (the s. 110.6 computation is run with 'the lesser of (a) and (b)' read in place of the exempt-amount phrase)"` and refers to `"para. (a) total of the thresholds"`; neither EN nor FR `40(12)` mentions `s. 110.6` or any substitution (`formula` itself is `ok`).
   - **`ITA-39-2.2` (`39(2.2)`) — `statement` `wrong` (Patterns 23/27):** Summarizing para. `(b)(ii)`, `statement` omits `"resident in Canada"` (`"résidant au Canada"`) in all three places (for each member of the borrowing partnership, the returned parent corporation, and its subsidiary wholly-owned corporation), silently qualifying non-resident corporations.
   - **`ITA-38.1-A` (`38.1`) — `formula` `contestable` (escalated):** Collapses `A = excess(transferorThreshold, transferorGain)` into a single pre-floored `var("excessThreshold")`, hiding the statutory `excess` comparator from `comparators.py` and `boundary.py`.
   - **`ITA-44-1E` (`44(1)`) — `amounts` `contestable` (escalated):** Omits `[1, 5]` and `[4, 1]` from subpara. `(e)(iii)(D)` in `amounts: []` (while `statement` compresses it as `"1/5-and-4 ceiling"`), inconsistent with `ITA-39-9`/`39-10`.
   - *(Note on `ITA-44-1F`: `formula` `ok` — prose `"minus"` is outside `s. 257`'s `"algebraic formula"` rule, and the property finding `replacement_cost_can_be_negative` is properly documented.)*
3. **Bilingual & closure defects in `s. 44.1` (`wrong` x3 `statement`, `missing` x1 `conditions` — Patterns 24 & 25):**
   - **`ITA-44.1-ESBCS` (`44.1(1)`) — `statement` `wrong`, `conditions` `missing`:** (i) Mis-cites `eligible small business corporation` as `"(s. 248(1), a named gap)"` when `s. 248(1)` has no such definition and `s. 44.1(1)` itself defines it (proven by intact FR `"société admissible exploitant une petite entreprise ... (eligible small business corporation)"`); (ii) mischaracterizes the corrupted EN `44.1(1)` entry for `eligible small business corporation` as `"a first, fragmentary rendering"` of `eligible small business corporation share`; (iii) silently encodes EN `"common share"` without recording FR `"action émise"` (any share, omitting `"ordinaire"` while `"common share"`/`"action ordinaire"` in `44.1(1)` was repealed by `2026, c. 3, s. 8`); and (iv) `conditions` omits para. `(a)` (`"at the time the share was issued, the corporation was an eligible small business corporation"`).
   - **`ITA-44.1-9` (`44.1(9)`) — `statement` `wrong` (Pattern 24):** Silently follows EN without noting two FR discrepancies: FR chapeau omits `"société"` (`"d'une action d'une entreprise exploitée activement"`), and FR para. `(a)` writes `"de l'action ordinaire"` (repealed `common share`) where EN writes `"the subject share"`.
   - **`ITA-44.1-10` (`44.1(10)`) — `statement` `wrong` (Pattern 25):** Mis-cites `eligible small business corporation` as `"(s. 248(1), a named gap)"` instead of `s. 44.1(1)` (contradicting its own `overrides[0].note`).
4. **`defLinks` (`missing` x6 — Pattern 17):**
   - **`ITA-39-2.02` (`39(2.02)`):** Missing `ITA-39-2.01` (`debtor` / `débiteur`, `accounting.py` `D1` — **not fixed** despite `docs/rules-blocks.json` note).
   - **`ITA-44.1-12` (`44.1(12)`):** Missing `ITA-44.1-QD` (`qualifying disposition` / `disposition admissible`, `accounting.py` `D1` — **not fixed** despite `docs/rules-blocks.json` note).
   - **`ITA-39-2.2` & `ITA-39-2.3`:** Both use `borrowing party` and `creditor affiliate` (and `39(2.3)` uses `creditor partnership`), defined for `39(2.1)–(2.3)` in `39(2.1)` (`ITA-39-2.1`), omitting `ITA-39-2.1`.
   - **`ITA-44-1E` & `ITA-44-1F`:** Both directly govern `replacement property`, defined for `s. 44` at `44(5)` (`ITA-44-5`), omitting `ITA-44-5`.
5. **`overrides` (`missing` x3, `contestable` x1 — Patterns 15 & 18):**
   - **`ITA-38.2` (`missing`):** Omits override edges for proportional displacement of `38(a.1)`/`(a.2)` (`targetEncoded: false`) and gating of `38(a)` (`targetEncoded: false`).
   - **`ITA-39-2.1` (`missing`):** Omits override edge to `39(2)` (`targetEncoded: true`, `accounting.py` `T1` item 1: `"determined, in the absence of this subsection, under subsection (2), is to be reduced"`).
   - **`ITA-40-3.5` (`missing`):** Para. `(c)` enacts three separate deemings (`(c)(i)` merged/combined corp, `(c)(ii)` s. 88(1) parent, `(c)(iii)` s. 88(3.1) taxpayer / s. 95(1) particular shareholder); `(c)(ii)` and `(c)(iii)` lack their own `deeming` edges (`docs/rule-shape.md` l. 151, Pattern 15).
   - **`ITA-43-2` (`contestable`, escalated):** Para. `(b)` (`"for greater certainty, the cost to the taxpayer of the land shall be reduced..."`) lacks an `OverrideKind.forGreaterCertainty` edge.

---

## Bilingual Pass Highlights (*R. v. Daoust*) & Escalations

- **Summary:** `104 agree`, `9 diverge-shared-meaning`, `2 diverge-escalate`.
- **Two escalated divergences (`diverge-escalate`):** `ITA-44.1-ESBCS` (EN `"common share"` vs FR `"action émise"` + corrupted EN `44.1(1)` `eligible small business corporation` definition resolved via FR `société admissible exploitant une petite entreprise`), and `ITA-44.1-9` (FR omitting `"société"` and writing `"de l'action ordinaire"` vs EN `"the subject share"`).
- **Nine resolved divergences (`diverge-shared-meaning`):** `ITA-40-3.19` & `ITA-40-3.2` (EN `"does not apply"` vs FR `"prévaut sur"` — bilingual drafting equivalence confirming priority gates), `ITA-40-6.1` (EN `"the amount, if any,"` vs FR `"la somme obtenue"` — shared floored meaning), `ITA-44.1-4` & `ITA-44.1-5` (EN `"eligible small business share"` vs FR `"action déterminée de petite entreprise"`), `ITA-39-2` & `ITA-39.1-2` (EN `"if any"` vs FR omission), `ITA-39.1-4` (FR typo `"la moitié solde"`), `ITA-40-3.14` (FR typo `"l'exclusion"`).
- **Total escalations:** `10` (`ITA-38.1-A`, `ITA-40-3.3`, `ITA-40-3.61`, `ITA-40-10`, `ITA-40-13`, `ITA-40-15`, `ITA-43-2`, `ITA-44-1E`, `ITA-44.1-ESBCS`, `ITA-44.1-9`).
- **Total gap calls:** `3` (`ITA-44.1-ESBCS` x2 — unencoded `s. 44.1(1)` `eligible small business corporation` and repealed `common share` — plus `ITA-44.1-10` x1 for unencoded `s. 44.1(1)` `eligible small business corporation`), in addition to the external provisions in the block's named gaps.

---

## Against Prior Runs

Prior runs on `main`: `second-reading-verdicts-2026-12-10.json` (115 pre-fix rules) and `second-reading-rejudged-2026-12-10.json` (25 post-fix rules) by `Muse / Muse Wonder` (English-only).

### Disagreements with Prior Runs (35 field-level disagreements)

1. **Against `second-reading-rejudged-2026-12-10.json` (25 post-fix rules — 12 disagreements):**
   - `ITA-38.1-A.formula`: ours `contestable` vs rejudged `right` (`excessThreshold` hides `excess` comparator).
   - `ITA-39-2.2.statement`: ours `wrong` (para. `(b)(ii)` drops `"resident in Canada"` x3) vs rejudged `contestable` (on `(a)(iii)(A)(II)`, which was fixed before commit).
   - `ITA-39-2.2.defLinks`: ours `missing` (`ITA-39-2.1`) vs rejudged `right`.
   - `ITA-40-3.3.kind`, `ITA-40-10.kind`: ours `contestable` (legacy `rule-shape.md` vs `CaLaw/Rules.lean` `applicationGate`) vs rejudged `right`.
   - `ITA-40-12.statement`: ours `wrong` (ungrounded `"s. 110.6"` substitution gloss) vs rejudged `right`.
   - `ITA-43-2.overrides`: ours `contestable` (`forGreaterCertainty` edge on para. `(b)`) vs rejudged `right`.
   - `ITA-44-1F.defLinks`: ours `missing` (`ITA-44-5`) vs rejudged `right`.
   - `ITA-44-7.kind`: ours `wrong` (`applicationGate`) vs rejudged `right`.
   - `ITA-44.1-ESBCS.statement`: ours `wrong` (FR resolves `44.1(1)` `eligible small business corporation` vs mis-cited `s. 248(1)` + unflagged `"common share"`/`"action émise"`) vs rejudged `right`.
   - `ITA-44.1-ESBCS.conditions`: ours `missing` (omits para. `(a)`) vs rejudged `right`.
   - `ITA-44.1-2.statement`: ours `ok` (current JSON already removed the erroneous `s. 257` limb) vs rejudged `contestable` (judged prior to final statement fix).
2. **Against `second-reading-verdicts-2026-12-10.json` (remaining 90 rules — 23 disagreements):**
   - `ITA-38.2` (`kind`: `wrong`, `overrides`: `missing`), `ITA-39-2.02` (`defLinks`: `missing`), `ITA-39-2.1` (`overrides`: `missing`), `ITA-39-2.3` (`kind`: `wrong`, `defLinks`: `missing`), `ITA-39-5` (`kind`: `wrong`), `ITA-39.1-1ECGB` (`statement`: `contestable`, `amounts`: `missing`, `formula`: `wrong`), `ITA-40-2E3` (`kind`: `wrong`), `ITA-40-3.19` (`kind`: `wrong`), `ITA-40-3.2` (`kind`: `wrong`), `ITA-40-3.5` (`overrides`: `missing`), `ITA-40-3.61` (`kind`: `contestable`), `ITA-40-13` (`kind`: `contestable`), `ITA-40-15` (`kind`: `contestable`), `ITA-44-1E` (`amounts`: `contestable`, `defLinks`: `missing`), `ITA-44-3` (`kind`: `wrong`), `ITA-44.1-9` (`statement`: `wrong`), `ITA-44.1-10` (`statement`: `wrong`), `ITA-44.1-12` (`defLinks`: `missing`), all rated `right` by the earlier English-only run.

### Earlier Runs' Not-Checked Items Covered Here

- **French version:** Full bilingual pass completed across all 115 rules (resolving the `s. 44.1(1)` `eligible small business corporation` XML corruption noted as unresolved in the earlier English-only summary, and identifying the `ITA-44.1-ESBCS` and `ITA-44.1-9` divergences).
- **Mechanical and kernel layers:** Re-verified `rules_ita-capital-gains-dispositions.py`, `check_golden.py`, `check_counts.py`, `lake build`, `BoundaryCapitalGainsDispositions.lean`, `accounting.py`, and `comparators.py` (EN+FR).
- **Core slice verification (`ita-capital-gains-core`):** Confirmed `results/ita-capital-gains-core-rules.json` encodes `ITA-257`, `ITA-38-AF`, `ITA-38-A1`, `ITA-38-A2`, `ITA-40-1A`, `ITA-40-1A3`, `ITA-40-1B`, `ITA-54-PR`, `ITA-54-SL`, `ITA-54-POD`, and `ITA-40-2B` (and does not encode `exemption threshold`, `flow-through share class of property`, or `former business property`).

---

## Corporate, Securities, and Insolvency Intersections

- **Corporate reorganizations & rollovers (`CBCA` / corporate statutes):** `s. 38.1` (`ITA-38.1-A`, `ITA-38.1-B`) tracks flow-through share exemption thresholds across corporate rollovers (`ss. 51, 85, 85.1, 86, 87, 88(1)`). `s. 40(1.2)–(1.4)` (`ITA-40-1.2` to `1.4`) extend capital gains reserves for intergenerational share transfers (`s. 84.1`) and employee ownership / cooperative conversions. `s. 40(2)(h)` (`ITA-40-2H`) and `ss. 40(3.3)–(3.6)` (`ITA-40-3.3` to `3.6`) restrict stop-loss / affiliated-corporation loss harvesting on share redemptions, cancellations, amalgamations, and windings-up (`ss. 88(1), 88(3.1)`). `s. 44.1` (`ITA-44.1-*`) governs small business corporate share rollovers, balance-sheet carrying values (`GAAP`), and corporate amalgamations/share exchanges (`s. 44.1(6)–(7)`).
- **Securities legislation & public markets:** `s. 38.1(b)` touches shares listed on a `designated stock exchange` or issued by a `mutual fund corporation`. `s. 39(4)–(6)` (`ITA-39-4` to `39-6`) govern capital-account elections for `Canadian securities` (excluding securities traders/dealers and financial institutions). `s. 40(2)(i)` (`ITA-40-2I`) adjusts losses on prescribed labour-sponsored/venture capital corporation shares and prescribed stock savings plans. `s. 40(3.16)(b)–(c)` (`ITA-40-3.16`) cross-reference prospectuses, preliminary prospectuses, offering memoranda, and registration statements filed under federal or provincial securities legislation.
- **Insolvency & debt restructuring (`BIA` / `CCAA` / `s. 80`):** `ss. 39(2.01)–(2.03)` (`ITA-39-2.01` to `2.03`), `39(3)` (`ITA-39-3A`, `39-3B`), `40(2)(e.1)–(e.3)` (`ITA-40-2E1` to `2E3`), `40(10)–(11)` (`ITA-40-10`, `40-11`), and `39(12)` (`ITA-39-12`) intersect commercial debt settlements, debt-parking rules (`s. 80.01`), debt forgiveness (`s. 80(1)`/`80(12)–(13)`), distress preferred shares (`s. 80(1)`), and guarantee payments on small business corporate debts.

---

## Not Checked

- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`

*(Note: `French version` WAS checked across all 115 rules.)*

---

## Bottom Line

`ita-capital-gains-dispositions` is **mechanically clean** (`rules_ita-capital-gains-dispositions.py`, `check_golden.py`, `check_counts.py`, `CapitalGainsDispositions.lean`, `CapitalGainsDispositionsProperties.lean`, and `BoundaryCapitalGainsDispositions.lean` all pass with 0 `sorry` and 0 `native_decide`), **but carries substantive defects across 27 rules (34 non-`ok` fields: 14 `wrong`, 11 `missing`, 9 `contestable`)**: unfloored `sub` on `ITA-39.1-1ECGB` (`s. 257`), hallucinated `s. 110.6` gloss in `ITA-40-12`, dropped `"resident in Canada"` qualifiers in `ITA-39-2.2(b)(ii)`, unapplied accounting fixes (`ITA-39-2.02`, `ITA-44.1-12`) and four additional `defLinks` omissions (`ITA-39-2.2`, `39-2.3`, `44-1E`, `44-1F`), three missing `overrides` (`ITA-38.2`, `39-2.1`, `40-3.5`), eight `wrong` and five `contestable` `kind` calls (`applicationGate`/`saving`), missing `amounts` (`ITA-39.1-1ECGB`, `ITA-44-1E`), and the bilingual `s. 44.1(1)` / `s. 44.1(9)` defects (`ITA-44.1-ESBCS`, `44.1-9`, `44.1-10`).
