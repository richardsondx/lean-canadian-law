# Cross-Family Verification Summary: `cc-sentencing-dispositions-probation-administration`

- **Block:** `cc-sentencing-dispositions-probation-administration` (`Probation administration`, Criminal Code (`C-46`), Part XXIII: ss. 732.11–733.1)
- **Statement hash:** `stmt-8d3e744c` (claim issue `#1301`)
- **Layer:** `cross-family-judge` (Layer 4; `docs/rules-blocks.json` on `main` and `tools/rules_cc-sentencing-dispositions-probation-administration.py` record the drafter and prior second reader as OpenAI Codex GPT-6 family)
- **Model family and version:** Google Gemini (Gemini 4 Hydrogen High runner; isolated Gemini Pro statutory advisor on escalated/borderline calls)
- **Same family as drafter?** No (Google Gemini judging an OpenAI Codex GPT-6 encoding, blind to prior runs' reasoning until raw verdicts were written)
- **Date:** `2026-12-17`
- **Source version:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`. Criminal Code (`C-46`) EN (`sha256 acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`) and FR (`sha256 b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`) `lims:pit-date="2026-07-18"`, `lims:current-date="2026-07-21"`. Interpretation Act (`I-21`) EN (`1e0d75e708e8f79751c982ba2ba48a1da3215885ee74adc41d5601ec87df0097`) and FR (`775b35dd6f631b5164181c817d8df0beba833a17b95f22a4a2662eaf17a0402b`) `lims:pit-date="2024-11-27"`, `lims:current-date="2025-07-24"`. Youth Criminal Justice Act (`Y-1.5`) EN (`1316b66c4de3b0417e043506b2e1e1c4f522e437389591b7d505cad69981f3e4`) and FR (`20e2f333bd1038d458f79248c0a5c47130be8f53edeaa9a66a3867e2bd9caf3d`) `lims:pit-date="2026-07-18"`, `lims:current-date="2026-07-21"`. Samples of Bodily Substances Regulations (`SOR/2014-304`) EN (`dee05360f4d9ec62b7f6a3743508a61f2572b64110057df6926f9e371e5377ba`) and FR (`f628473b7c263748321e305dad3510a2a38db8573905dce96242de1e18e48b76`) `lims:pit-date="2018-11-23"`, `lims:current-date="2025-07-24"`.
- **Raw verdict artifact:** `verifications/cc-sentencing-dispositions-probation-administration/google-gemini-4-hydrogen-2026-12-17.json` (`sha256 a81354e5970f5ee97be8d0dadfda21ec67cd6550bf99468036668235009768d6`)

## Scope and Applicability Preflight

- **Rules and fields judged:** `42` of `42` rules, `336` of `336` fields (`kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`), full English and French bilingual pass conducted across two bounded batches (rules 1–21 and 22–42).
- **Applicable period:** `[2019-09-19, 2026-07-21]` (pinned consolidation current-to date; no repealed placeholders in ss. `732.11`–`733.1`; `732.11` in force `2015-03-31`, `732.2` in force `2004-04-22`, `733` in force `2003-01-01`, `733.1` in force `2015-07-17` with `733.1(1)(b)` amended effective `2019-09-19` by 2019, c. 25, s. 298).
- **Youth boundary (`Y-1.5`):** `Y-1.5` s. 50(1) excludes Part XXIII from YCJA proceedings except specified provisions (none of ss. `732.11`–`733.1`), while `Y-1.5` s. 74(1) applies Parts XXIII and XXIV to adult sentences; youth probation is separately governed by `Y-1.5` ss. 42(2)(k), 55, and 56.
- **Corporate / commercial / securities intersection:** No corporate-tax, securities, GST/HST, or insolvency provisions intersect this Criminal Code probation administration slice; `C-46` s. 2 `"every one, person and owner"` includes an organization (and Her Majesty), which reaches organizations bound by probation orders or contravening s. 732.11(1)/(2).

## Mechanical Layers (Layers 0–2)

- **Block checker (`tools/rules_cc-sentencing-dispositions-probation-administration.py`):** `C-46 cc-sentencing-dispositions-probation-administration: 42 rules (0 definitions; kinds: {'applicationGate': 13, 'duty': 4, 'penalty': 4, 'permission': 3, 'power': 13, 'prohibition': 4, 'saving': 1}), 15 override edges (8 resolved inside the block, 7 marked unencoded), 39 defLinks, 103 prose conditions, 4 combination theorems, 7 golden theorems` — `all quote, override-words and section checks pass`.
- **Golden check (`python3 tools/check_golden.py --committed-only`):** `GOLDEN CHECK PASSED (committed-only): every committed-file golden expectation reproduced (0 fault(s) moved to the table class, listed above)`.
- **Counts check (`python3 tools/check_counts.py`):** `COUNTS CHECK PASSED: counts.json agrees with every recountable CSV (sections, subdivisions and tombstones exist only in counts.json and are unchecked here)`.
- **Accounting (`python3 tools/accounting.py --rules results/cc-sentencing-dispositions-probation-administration-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml`):** `accounting: 42 rules, 0 unaccounted items`.
- **Comparators / boundary / properties:** `not-applicable` (`0` typed formulas).
- **Lean kernel & forbidden tactics:** `lake env lean CaLaw/Rules/ProbationAdministration.lean` exited `0`; `grep -rn "sorry\|native_decide" CaLaw/ Rules/` returned `0` matches.

## Definition Closure

- **Encoded external definitions (`6`):** `CC-2-AG` (`2`), `CC-716-ACCUSED` (`716`), `CC-716-COURT` (`716`), `CC-716-FINE` (`716`), `CC-732.1-1-CHANGE` (`732.1(1)`), `CC-732.1-1-OPTIONAL` (`732.1(1)`).
- **Named unencoded statutory/regulatory gaps:** `C-46` s. 2 definitions of `offender` (FR `contrevenant` in s. 2 vs `délinquant` in ss. 732.11–733.1), `every one, person and owner` (`person`), `prison`, `prosecutor`, `justice`, `territorial division`, and `writing`; `I-21` s. 35(1) (`person`, `province`, `writing`, `contravene`); `C-46` s. 732.1 / `SOR/2014-304` (`bodily substance`, authorized sampling/analysis); `C-46` ss. 730, 731(1)(a)–(b), 734(4), 742.1, 787(1), and Parts XVI, XVIII, XXI, XXVII; plus `Corrections and Conditional Release Act` (`conditional release`) and provincial correctional/court statutes (`probation officer`, `equivalent jurisdiction`).

## Findings Summary

Across `336` field judgments (`42` rules × `8` fields): **`317 ok`**, **`7 wrong`**, **`1 missing`**, **`11 contestable`** (`31` rules all-8-fields `ok`; `0` anchor failures; `24` gap calls; `5` formal Layer 6 escalations).

| Field | ok | wrong | missing | contestable |
| --- | ---: | ---: | ---: | ---: |
| `kind` | 42 | 0 | 0 | 0 |
| `actor` | 42 | 0 | 0 | 0 |
| `statement` | 37 | 0 | 0 | 5 |
| `conditions` | 36 | 2 | 1 | 3 |
| `amounts` | 42 | 0 | 0 | 0 |
| `formula` | 42 | 0 | 0 | 0 |
| `overrides` | 38 | 2 | 0 | 2 |
| `defLinks` | 38 | 3 | 0 | 1 |
| **Total** | **317** | **7** | **1** | **11** |

### Defects by Rule and Class

1. **`CC-732.2-1-B-RELEASE` (`732.2(1)(b)`) — `conditions: wrong`, `overrides: wrong`**
   - `conditions[1]` narrows the complement of `"if released from prison on conditional release"` (`"s'il est libéré sous condition"`) to `"The release from prison is unconditional."`, which excludes non-conditional-release forms of non-unconditional release (e.g., judicial interim release pending appeal).
   - `overrides` attaches an `exception` edge to `RELEASE` quoting the sibling rule `CC-732.2-1-B-EXPIRY`'s limb (`"if released from prison on conditional release"`) and pointing back to `RELEASE` itself (`"immediate commencement on prison release under 732.2(1)(b)"`, `targetEncoded: false`), violating `docs/rule-shape.md` (*"The edge sits on the provision whose text contains the words, never on the provision they describe"*).
2. **`CC-733.1-2-CONSENT` (`733.1(2)`) — `conditions: missing`, `overrides: contestable`**
   - `conditions` omits the statutory carve-out `"without the consent of the Attorney General of that province"` (FR `"sans le consentement du procureur général de la province"`), leaving `conditions` without the absence-of-consent predicate required by `docs/rule-shape.md` and Error Patterns 30/32.
   - `overrides` places the `exception` edge on `CONSENT` with the right direction, but uses a prose target (`"the alternative-location venue route in the first clause of 733.1(2)"`) that sets `targetEncoded: false` for an intra-slice encoded target (`CC-733.1-2-VENUE`) without disclosing that schema strain in `overrides[0].note`.
3. **`CC-732.11-1` (`732.11(1)`) — `overrides: wrong`, `statement: contestable`**
   - `overrides[0].words` (`"except for the purpose of determining whether an offender is complying"`) truncates mid-clause before `"with a condition of the order that they abstain from the consumption of drugs, alcohol or any other intoxicating substance"`, and `target` points to the excepted purpose rather than the `732.11(1)` prohibition (while internal `"except"` carve-outs in unsplit rules normally live in `conditions` with `overrides: []`).
   - `statement` frames a statutory prohibition (`"No person shall use..."` / `"Il est interdit d'utiliser..."`) positively as `"A person may use the bodily substance only to determine..."` and narrows `"a condition of the order"` to `"the probation condition"`, creating tension with `s. 732.1(10)`.
4. **`CC-732.2-3-A` (`732.2(3)(a)`) — `conditions: wrong`, `statement: contestable`**
   - `conditions[3]` adds `"including a simultaneous change"`, which has no textual basis in EN `"since those conditions were prescribed"` or FR `"depuis qu'elle a été rendue"` (the divergence concerns two distinct reference dates after subsequent condition changes, not simultaneity), and both `statement` and `conditions` leave the divergence `"reserved"` without a Layer 6 escalation.
5. **Surplus `defLinks` (Error Pattern 19) — `CC-733-11-A.defLinks: wrong`, `CC-733-11-B.defLinks: wrong`, `CC-733.1-2-VENUE.defLinks: wrong`, `CC-733-11.defLinks: contestable`**
   - `CC-733.1-2-VENUE` links `CC-2-AG`, although `"Attorney General"` (`"procureur général"`) appears solely in Clause 2 (`CC-733.1-2-CONSENT`) and not in Clause 1 or `VENUE`'s `actor`, `statement`, or `conditions`.
   - `CC-733-11`, `CC-733-11-A`, and `CC-733-11-B` link `CC-716-COURT`, although `"court"` / `"tribunal"` does not appear in `733(1.1)`'s enacted XML text (reflecting `actor` inherited from `733(1)` rather than `733(1.1)`'s text; `wrong` on `11-A` and `11-B` where `conditions` also never mentions `"court"`, `contestable` on `11`).
6. **Unadjudicated bilingual / schema reservations — `CC-732.2-5-A` (`statement`, `conditions`: `contestable`), `CC-732.2-5-C` (`statement`, `conditions`: `contestable`), `CC-733-11` (`statement`, `conditions`: `contestable`), `CC-732.2-6` (`overrides`: `contestable`)**
   - `CC-732.2-5-A` (`"and"` vs `"ou"`) actually admits a *R. v. Daoust* shared meaning (`expired AND no appeal`, confirmed by context against `(5)(b)` and `(5)(c)`), yet leaves single-predicate cases `"reserved"` in `statement` and `conditions`. `CC-732.2-5-C` (`"has abandoned"` vs `"a choisi ... d'abandonner"`) and `CC-733-11` (EN `"or"` vs FR cumulative `"qu'avec"` when both `(a)` and `(b)` triggers hold) likewise leave `"reserved"` notes without Layer 6 escalations.
   - `CC-732.2-6` encodes mutatis mutandis incorporation by reference (`"apply, with such modifications as the circumstances require"`) using `subjectTo` edges to Parts XVI and XVIII without noting the modification qualifier or schema strain.

### Escalations (5)

1. `CC-732.2-3-A`: EN `"since those conditions were prescribed"` vs FR `"depuis qu'elle a été rendue"` (measuring changed circumstances after an earlier optional-condition change).
2. `CC-732.2-5-A`: EN `"has expired and the offender has not taken an appeal"` vs FR `"est expiré ou le délinquant n'a pas interjeté appel"` (resolving to *Daoust* shared meaning `expired AND no appeal`).
3. `CC-732.2-5-C`: EN `"has abandoned the appeal"` vs FR `"a choisi ... d'abandonner son appel"` (written notice of choice before effective abandonment).
4. `CC-732.2-6`: `subjectTo` override kind vs `overrides: []` for mutatis mutandis incorporation by reference of Parts XVI and XVIII appearance-compulsion rules.
5. `CC-733-11`: EN `"only with (a) ...; or (b) ..."` vs FR `"ne peut être transférée : a) qu'avec ...; b) qu'avec ..."` when both interprovincial and AGC-origin triggers hold.

## Comparison Against Prior Runs

- **Prior run:** `steward-second-reading-final-2026-12-16.json` (`second-reading`, OpenAI Codex GPT-6 family, same family as drafter) recorded `336 ok, 0 wrong, 0 missing, 0 contestable` (note: that run judged `quote` as its 8th field rather than `amounts`).
- **Disagreements (`19` field verdicts across `11` rules, all `ok` in prior final run):**
  - `CC-732.11-1`: `statement` (`contestable` vs `ok`), `overrides` (`wrong` vs `ok`)
  - `CC-732.2-1-B-RELEASE`: `conditions` (`wrong` vs `ok`), `overrides` (`wrong` vs `ok`)
  - `CC-732.2-3-A`: `statement` (`contestable` vs `ok`), `conditions` (`wrong` vs `ok`)
  - `CC-732.2-5-A`: `statement` (`contestable` vs `ok`), `conditions` (`contestable` vs `ok`)
  - `CC-732.2-5-C`: `statement` (`contestable` vs `ok`), `conditions` (`contestable` vs `ok`)
  - `CC-732.2-6`: `overrides` (`contestable` vs `ok`)
  - `CC-733-11`: `statement` (`contestable` vs `ok`), `conditions` (`contestable` vs `ok`), `defLinks` (`contestable` vs `ok`)
  - `CC-733-11-A`: `defLinks` (`wrong` vs `ok`)
  - `CC-733-11-B`: `defLinks` (`wrong` vs `ok`)
  - `CC-733.1-2-VENUE`: `defLinks` (`wrong` vs `ok`)
  - `CC-733.1-2-CONSENT`: `conditions` (`missing` vs `ok`), `overrides` (`contestable` vs `ok`)
- **Prior runs' `notChecked` items covered in this run:** Layer 4 cross-family judging (`Google Gemini` vs `OpenAI Codex GPT-6`), plus *R. v. Daoust* shared-meaning analysis and Layer 6 escalations for the four reserved bilingual points.

## Not Checked

- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`

## Bottom Line

**Verdict: revisions and Layer 6 escalations required (verification-only PR; rules not edited).** Mechanical Layers 0–2 pass cleanly, and 31 of 42 rules are clean across all 8 fields, but independent cross-family bilingual judging identified `7 wrong`, `1 missing`, and `11 contestable` field judgments across `11` rules (notably `CC-732.2-1-B-RELEASE`'s mis-sited `overrides` edge and narrowed `"unconditional"` release condition, `CC-733.1-2-CONSENT`'s missing consent carve-out in `conditions`, `CC-732.11-1`'s truncated `overrides.words` and positive-permission framing, `CC-732.2-3-A`'s unanchored `"simultaneous change"`, Pattern 19 surplus `defLinks` on `733(1.1)` and `733.1(2)` venue, and `5` unresolved bilingual/schema questions escalated for Layer 6 adjudication).
