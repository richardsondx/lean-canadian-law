# Verification Run — `ita-administration` (Google Gemini 4 Hydrogen, Blind Bilingual, 2026-12-10)

- **Block:** `ita-administration` (Administration, *Income Tax Act*, I-3.3, ss. 150, 152, 158, 161–165, 166.1, 169, 220, 230, 231.2)
- **Statement hash:** `stmt-0da2d4c1`
- **Layer:** `second-reading` (independent blind bilingual run; filed as `second-reading` because `ita-administration`'s drafter model family is not recorded in `docs/rules-blocks.json` on `main` — `verifications[0].who` records only `"same model family as drafter"` without naming the family. Per `docs/judge-prompt.md` and `.github/PULL_REQUEST_TEMPLATE/verification.md`, a run whose block entry on `main` omits the drafter's family is filed as `second-reading`, not `cross-family-judge`.)
- **Model:** Google Gemini — Gemini 4 Hydrogen (High) (`google/gemini-4-hydrogen`), with isolated `Gemini Pro` subagent review on 7 borderline statutory/encoding calls
- **Date:** 2026-12-10
- **Source version:** *Income Tax Act* (I-3.3), `lims:pit-date` `2026-06-18`, `lims:current-date` `2026-10-29`, `src-data/laws-lois-xml` snapshot `855cdfc`, English and French
- **Raw verdicts:** `verifications/ita-administration/google-gemini-4-hydrogen-2026-12-10.json`
- **No rules, generated files, or prior verification records were modified by this run.**

## Aggregate Counts

- **Rules judged:** 23 of 23 (16 right on all 8 fields)
- **Fields judged:** 184 (`ok`: 176, `wrong`: 5, `missing`: 0, `contestable`: 3)
- **Anchor verification:** 0 failures (every non-`ok` verdict is mechanically verified as a verbatim substring of the official EN or FR XML packet)
- **Bilingual pass (*R. v. Daoust*, 23 of 23 rules):** 21 `agree`, 2 `diverge-shared-meaning`, 0 `diverge-escalate`
- **Gap calls:** 18 rule-level gap calls
- **Escalations:** 2 (`ITA-150-1-1` `actor`, `ITA-163-1-1` `formula`)

| Field | `ok` | `wrong` | `missing` | `contestable` |
| --- | ---: | ---: | ---: | ---: |
| `kind` | 22 | 1 | 0 | 0 |
| `actor` | 22 | 0 | 0 | 1 |
| `statement` | 22 | 0 | 0 | 1 |
| `conditions` | 22 | 1 | 0 | 0 |
| `amounts` | 23 | 0 | 0 | 0 |
| `formula` | 22 | 0 | 0 | 1 |
| `overrides` | 20 | 3 | 0 | 0 |
| `defLinks` | 23 | 0 | 0 | 0 |

## Mechanical Layers (Layers 0–2)

- **`python3 tools/check_golden.py --committed-only`:** `GOLDEN CHECK PASSED (committed-only): every committed-file golden expectation reproduced (0 fault(s) moved to the table class, listed above)`
- **`python3 tools/check_counts.py`:** `COUNTS CHECK PASSED: counts.json agrees with every recountable CSV`
- **`python3 tools/rules_ita-administration.py`:** `I-3.3 administration regime: 23 rules, 20 override edges (9 encoded, 11 unencoded), 1 definition links, rendered Administration.lean` / `all quote, override-words, section, defLink and formula checks pass`
- **`python3 tools/accounting.py --rules results/ita-administration-rules.json --xml src-data/laws-lois-xml/eng/acts/I-3.3.xml`:** No `accounting-vars` file exists for `ita-administration`. Unparameterized run raised 2 `[overrides/T1]` items on `ITA-164-1` (`'deemed'` in s. 164(1)(a)(ii)), adjudicated as non-defect false positives because s. 164(1)(a)(ii) cross-references amounts deemed paid under external ss. 125.4(3), 125.5(3), and 125.6(2)/(2.1) rather than enacting a deeming itself.
- **`python3 tools/comparators.py --rules results/ita-administration-rules.json --xml-en src-data/laws-lois-xml/eng/acts/I-3.3.xml --xml-fr src-data/laws-lois-xml/fra/lois/I-3.3.xml`:** `comparator accounting: 4 formula rules, 7 unaccounted items` (`ITA-162-1` EN/FR `12`, `ITA-162-2` EN/FR `20`, `ITA-162-7` EN `100` cap and FR `100` floor-value & cap). All 7 are adjudicated as false positives because duration-count caps (`12` months, `20` months, `100` days) lack `$` and French `sans être inférieure à 100 $` is absent from the tool's regex table.
- **Lean kernel checks (`lake env lean`):** `CaLaw/Rules/Administration.lean`, `CaLaw/Rules/AdministrationProperties.lean` (11 theorems), and `tests/boundary/BoundaryAdministration.lean` (23 theorems) all exited clean; `grep` found zero `sorry` or `native_decide` in `CaLaw/` or `Rules/`. (Note: `BoundaryAdministration.lean` does not test `withheldTax > understatedTax` on `ITA-163-1-1`.)

## `wrong` Findings (5 fields)

1. **`ITA-164-1` (`164(1)`) — `kind` (`wrong`):** Bundles two distinct norms of different `RuleKind`s into one rule labelled `duty`: s. 164(1)(a)(i)–(iii) confers discretionary refund powers (`"the Minister (a) may"`), whereas s. 164(1)(b) imposes a mandatory post-assessment refund duty (`"and (b) shall, with all due dispatch, make the refund"`). Under `docs/rule-shape.md` (`"one operative statement"`), `(a)` and `(b)` must be split into a `power` rule and a `duty` rule. Anchor: `"the Minister (a) may, (i) before sending the notice of assessment for the year,"`.
2. **`ITA-164-1` (`164(1)`) — `overrides` (`wrong`):** Carries an `exception` edge targeting `152(4)` (`"Modifies the s. 152(4) assessment period for refund applications..."`). In law, s. 164(1)(b) does not modify or override Ministerial assessment powers under s. 152(4); it borrows a modified s. 152(4) window hypothetically by cross-reference to fix the taxpayer's refund-application deadline (`"nothing is overridden"` per `docs/rule-shape.md`). Anchor: `"if that subsection were read without reference to paragraph 152(4)(a)"`.
3. **`ITA-166.1-7` (`166.1(7)`) — `overrides` (`wrong`):** The sole `subjectTo` edge targets encoded `166.1(1)` (the taxpayer's permission to apply), whereas s. 166.1(7) bars *granting* (`"No application shall be granted under this section unless"`), gating the Minister's granting power/duty in unencoded s. 166.1(5) / `"this section"`. Under `docs/rule-shape.md`, out-of-slice targets must use `targetEncoded = false` with the words naming the target. Anchor: `"No application shall be granted under this section unless"`.
4. **`ITA-169-1` (`169(1)`) — `conditions` (`wrong`):** Condition #3 (`"Must be instituted within 90 days after confirmation or reassessment notice is sent"`) converts the outer negative limitation bar (`"but no appeal under this section may be instituted after the expiration of 90 days from the day notice has been sent..."`) into an unconditional positive prerequisite requiring a confirmation/reassessment notice to have been sent, contradicting branch `(b)` (appealing after 90 days of Ministerial inaction without any notice). Anchor: `"or (b) 90 days have elapsed after service of the notice of objection and the Minister has not notified the taxpayer that the Minister has vacated or confirmed the assessment or reassessed, but no appeal under this section may be instituted after the expiration of 90 days from the day notice has been sent to the taxpayer under section 165 that the Minister has confirmed the assessment or reassessed."`.
5. **`ITA-220-3-1` (`220(3.1)`) — `overrides` (`wrong`):** The statutory span `"notwithstanding subsections 152(4) to (5)"` includes s. 152(4.4) (sitting between s. 152(4.31) and s. 152(5) in `I-3.3.xml`), but the second override edge sets `target = "152(4.01) to (4.31)"`, silently dropping s. 152(4.4) from the range. Anchor: `"notwithstanding subsections 152(4) to (5)"`.

## `contestable` Findings (3 fields) & Escalations (2)

1. **`ITA-150-1-1` (`150(1.1)`) — `actor` (`contestable`, escalated):** Carries `actor = "the Act"`.
   - *Reading A (`ok`):* `docs/rule-shape.md` specifies `"Definition rules carry 'the Act'"` without specifying an `actor` convention for `exemption`, and `pilot-ita`'s `ITA-241-3` (`exemption`) uses `"the Act"` for `"Subsections 241(1) and 241(2) do not apply"`.
   - *Reading B (`wrong`):* `docs/rule-shape.md` defines `actor` as `"who bears the norm, in plain words"` and assigns `"the Act"` only to `definition` rules; here s. 150(1.1) relieves registered charity corporations and qualifying individuals from the s. 150(1) duty.
   - Anchor: `"subsection (1) does not apply to a taxation year of a taxpayer if"`.
2. **`ITA-161-1` (`161(1)`) — `statement` (`contestable`):** Names Reg. 4301 as a gap while silently omitting `(determined in accordance with subsection 191.5(9))` in para (a) and compressing para (b)'s Ministerial application timing (`"applied as at that time by the Minister against the taxpayer's liability for an amount payable under this Part or Part I.3, VI, VI.1 or VI.2 for the year"`). Anchor: `"(determined in accordance with subsection 191.5(9))"`.
3. **`ITA-163-1-1` (`163(1.1)`) — `formula` (`contestable`, escalated):** Encodes `0.5 × (A – B)` with bare `sub(understatedTax, withheldTax)`.
   - *Reading A (`ok`):* Literal single-provision encoding of `"the amount determined by the formula 0.5 × (A – B)"`, which carries no inline `"if any"` floor words; `statement` explicitly names `"the s. 257 nil floor"` as a gap.
   - *Reading B (`wrong`):* ITA s. 257 (`"if the amount or number when so determined or calculated would, but for this section, be a negative amount or number, it shall be deemed to be nil"`) governs every ITA algebraic formula; bare `sub` yields impossible negative penalties whenever `withheldTax > understatedTax` (untested in `BoundaryAdministration.lean`, and `AdministrationProperties.lean` proves an upper bound of `50% * (understatedTax - withheldTax)` without a non-negativity floor).
   - Anchor: `"the amount determined by the formula 0.5 × (A – B)"`.

## Bilingual Pass (*R. v. Daoust*)

All 23 rules were checked against `src-data/laws-lois-xml/fra/lois/I-3.3.xml`: **21 `agree`**, **2 `diverge-shared-meaning`**, **0 `diverge-escalate`**.
- **`ITA-164-1` (`164(1)`):** In `(a)(i)`, EN cites paragraphs `(f)` and `(g)` of the s. 127.1(2) definition `refundable investment tax credit`, whereas FR cites `alinéa c)` and `alinéa d)` of `crédit d'impôt à l'investissement remboursable`. Inspection of `127.1(2)` in EN and FR XML confirms FR omits `(a)-(c)` paragraph letters for the introductory taxpayer classes, so EN `(f)/(g)` and FR `c)/d)` denote the exact same components.
- **`ITA-231.2-1` (`231.2(1)`):** EN includes `"or, for greater certainty, of a tax treaty with another country"`, whereas FR reads `"ou d'un traité fiscal conclu avec un autre pays"` without `"pour plus de certitude"`. Both include tax treaties (shared substantive scope agrees), while the `forGreaterCertainty` edge rests on EN text.

## Disagreements with Prior Runs

Compared against the prior second reading (`verifications/ita-administration/second-reading-2026-12-10.md`) and Anthropic Claude Fable 5.2's blind bilingual run (`verifications/ita-administration/anthropic-claude-fable-5-2-2026-12-10.json`):
- **New defects found by this run (missed by both prior runs):**
  1. `ITA-163-1-1` (`formula`): this run flags `contestable` (escalated) under ITA s. 257 (`withheldTax > understatedTax` yields negative penalty); both prior runs marked `ok`.
  2. `ITA-169-1` (`conditions`): this run flags `wrong` (Condition #3 inverts outer 90-day bar into a confirmation-notice prerequisite contradicting branch `(b)`); both prior runs marked `ok`.
  3. `ITA-220-3-1` (`overrides`): this run flags `wrong` (`target="152(4.01) to (4.31)"` omits s. 152(4.4) from `"152(4) to (5)"`, an edge added by the initial second reading); both prior runs marked `ok`.
- **Classification severity differences on shared findings (with Claude Fable 5.2):**
  4. `ITA-164-1` (`kind`): this run marks `wrong` (bundled `power` + `duty`); Claude Fable marked `contestable`; initial second reading added a `statement` distinction and kept `duty` (`ok`).
  5. `ITA-164-1` (`overrides`): this run marks `wrong` (hypothetical cross-reference to `152(4)` is not an `exception` modifying `152(4)`); Claude Fable marked `contestable`; initial second reading added this edge (`ok`).
  6. `ITA-166.1-7` (`overrides`): this run marks `wrong` (targets `166.1(1)` instead of unencoded `166.1(5)` / `"this section"`); Claude Fable marked `contestable`; initial second reading clarified the edge note while keeping `target="166.1(1)"` (`ok`).
- **Rule kind disagreement with Claude Fable 5.2:**
  7. `ITA-166.1-7` (`kind`): this run marks `applicationGate` `ok` (per `CaLaw/Rules.lean` Stage 1 `RuleKind.applicationGate` and `docs/error-patterns.md` #13); Claude Fable marked `contestable` due to `docs/rule-shape.md`'s older "Two kinds that do not exist yet" prose.
- **Bilingual status taxonomy alignment (with Claude Fable 5.2):**
  8. Both runs found 0 `diverge-escalate` and identified the same two structural EN/FR differences (`164(1)(a)(i)` paragraph lettering and `231.2(1)` missing FR `"pour plus de certitude"`). On `152(4)`, `161(1)`, `162(7)`, and `230(4)`, Claude Fable labelled minor phrasing/typographical variations as `diverge-shared-meaning` (6 total) whereas this run recorded the observations and labelled them `agree` (2 `diverge-shared-meaning` total), with zero substantive disagreement.
- **Earlier runs' not-checked items covered by this run:**
  - The initial `second-reading-2026-12-10.md` skipped manual French full-text reading; this run checked all 23 rules bilingually (as did Claude Fable 5.2).

## Not Checked

- **Case law:** outside the packet by design (including `"with all due dispatch"`, `"misrepresentation attributable to neglect, carelessness or wilful default"`, `"just and equitable"`, `"bona fide intention"`, and judicial review reasonableness under s. 220(3.1)).
- **Guidance divergence:** CRA Information Circular IC07-1R1 and CRA administrative objection/audit practices were not consulted.
- **Provisions outside the closure:** `pilot-ita` dependencies (`ss. 152(1), 153(1), 163(1)-(2), 230(1), 231.1(1)/(1)(c), 241(1)-(3)`), `ita-anti-avoidance` `s. 245(6)`, `ita-sred` `s. 127.1`, external ITA provisions (`ss. 122.6, 125.4-125.6, 143.2(1), 146.01-146.02, 150(1.2)/(3), 152(4.01)-(6.1), 156-157, 161(2)-(11), 162(10)/(10.1), 163(2.22), 166.1(5), 166.2, 171, 191.5(9), 212(5.1), 231.2(1.1)/(2), 233.3, 237.1-237.5, 248(1), 257`), Income Tax Regulations (`Regs. 229, 4301, 5800`), and the *Tax Court of Canada Act*.
- **Versions after the pinned date:** amendments after `lims:pit-date 2026-06-18` / `lims:current-date 2026-10-29` (snapshot `855cdfc`) were not checked.
- *(Note on fixed 5-item menu: `French version` WAS checked across all 23 rules and was not skipped.)*

## Bottom Line

Across 23 rules (184 fields), the arithmetic and timing coverage is strong (16/23 rules clean on all 8 fields; 176/184 fields `ok`; 0 `missing`; 0 anchor failures; 0 bilingual escalations). However, this run finds **5 `wrong` fields** (`ITA-164-1` `kind` and `overrides`, `ITA-166.1-7` `overrides`, `ITA-169-1` `conditions`, `ITA-220-3-1` `overrides`) and **3 `contestable` fields** (`ITA-150-1-1` `actor`, `ITA-161-1` `statement`, `ITA-163-1-1` `formula`), including 3 findings not raised by either prior verification run (`ITA-163-1-1` s. 257 nil-floor escalation, `ITA-169-1` Condition #3 contradiction with branch `(b)`, and `ITA-220-3-1` omission of `152(4.4)` from the `152(4)–(5)` override span). No rules were modified in this run; fixes belong in a separate pull request.
