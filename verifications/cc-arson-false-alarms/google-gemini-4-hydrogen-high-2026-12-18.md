# Cross-family verification · `cc-arson-false-alarms` (`Google Gemini`)

- **Block:** `cc-arson-false-alarms` (*Arson and false fire alarms*, Criminal Code, R.S.C., 1985, c. C-46, Part XI, ss. 433, 434, 434.1, 435, 436, 436.1, 437)
- **Layer:** `cross-family-judge` (Layer 4)
- **Reviewer of record:** Independent cross-family lawyer agent, **Google Gemini** (`Gemini 4 Hydrogen High`, with isolated `Orchestrator (Neon)` escalation review)
- **Same family as drafter?** **No.** `docs/rules-blocks.json` on `main` (`verifications[0].who`) records the drafter and prior second reader as **OpenAI Codex GPT-6 family**.
- **Claim / Statement hash:** Claim `#1471` (split under `#976` from retained `#1450`), `stmt-671411fd` (child brief hash `stmt-025a0ec2`)
- **Date:** `2026-12-18`
- **Source version:** `855cdfc65207a6906c414e09a77d7f93267c5356` (`src-data/laws-lois-xml/eng/acts/C-46.xml` SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`; `src-data/laws-lois-xml/fra/lois/C-46.xml` SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`; `lims:pit-date` `2026-07-18`, `lims:current-date` `2026-07-21`)
- **Applicable interval:** `[2019-09-19, open)` at pinned consolidation `2026-07-18` (`ss. 433, 434, 434.1, 435(2), 436(2), 437` in force from `2003-01-01`; `ss. 435(1), 436(1), 436.1` amended `2019-09-19` by S.C. 2019, c. 25, ss. 163–165; no repeal placeholders or Amendments Not in Force).
- **Raw verdicts JSON:** [google-gemini-4-hydrogen-high-2026-12-18.json](file:///Users/jessefederkiewicz/Library/Application%20Support/LeanLawBar/worktrees/gemini-judge-cc-arson-false-alarms-gemini/verifications/cc-arson-false-alarms/google-gemini-4-hydrogen-high-2026-12-18.json)

## Scope

- **Rules judged:** All `21` encoded rules in `results/cc-arson-false-alarms-rules.json` (`CaLaw/Rules/CcArsonFalseAlarms.lean`): 8 `prohibition`, 11 `penalty`, 2 `permission`, 0 `override` edges, 21 `defLinks`, 34 prose `conditions`, 0 typed formulas.
- **Fields judged:** `168` (`21` rules × `8` fields: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`), plus verbatim EN/FR XML quote verification and *R. v. Daoust* bilingual pass across all 21 rules.

## Mechanical Layers (Layers 0–2)

All deterministic and Lean checks passed cleanly prior to judging:
- `python3 tools/rules_cc-arson-false-alarms.py`: `C-46 cc-arson-false-alarms: 21 rules {'penalty': 11, 'permission': 2, 'prohibition': 8}; 0 edges (0 resolved, 0 marked unencoded); 21 definition links; 34 prose conditions; 0 combinations; 17 golden theorems; all quote, override-words and section checks pass`
- `python3 tools/check_golden.py --committed-only`: `GOLDEN CHECK PASSED (committed-only)`
- `python3 tools/check_counts.py`: `COUNTS CHECK PASSED`
- `python3 tools/accounting.py --rules results/cc-arson-false-alarms-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml`: `accounting: 21 rules, 0 unaccounted items`
- `python3 tools/comparators.py --rules results/cc-arson-false-alarms-rules.json --xml-en src-data/laws-lois-xml/eng/acts/C-46.xml --xml-fr src-data/laws-lois-xml/fra/lois/C-46.xml`: `comparator accounting: 0 formula rules, 0 unaccounted items` (`not-applicable`: prose rules only)
- `lake env lean CaLaw/Rules/CcArsonFalseAlarms.lean`: exited `0` (`LEAN_OK`)
- `grep -rnE '\bsorry\b|\bnative_decide\b' CaLaw/ Rules/`: `0` matches
- Anchor & tally validation against EN/FR `C-46.xml`: `0` anchor failures across all 168 fields.

## Defect Counts by Field and Class

- **Overall:** `147` `ok`, `11` `wrong`, `0` `missing`, `10` `contestable` (`8` rules `ok` on all 8 fields: `CC-433-b`, `CC-434-OFFENCE`, `CC-434.1-OFFENCE`, `CC-435-1`, `CC-435-2`, `CC-436-2`, `CC-436.1`, `CC-437`).
- **By field:**
  - `kind`: `21` `ok`
  - `actor`: `10` `ok`, **`11` `wrong`** (Error Pattern 46)
  - `statement`: `20` `ok`, **`1` `contestable`** (`CC-436-1`)
  - `conditions`: `15` `ok`, **`6` `contestable`** (`CC-433-a`, `CC-436-1`, `CC-435-1-b`, `CC-436-1-b`, `CC-436.1-b`, `CC-437-b`)
  - `amounts`: `21` `ok` (prose rules carry numeric maximum terms in `statement` per `docs/rule-shape.md`)
  - `formula`: `21` `ok` (`null`, non-formula provisions)
  - `overrides`: `21` `ok` (`[]`; external s. 429(2) colour-of-right bar sits on `CC-429-2` in `cc-mischief-general`)
  - `defLinks`: `18` `ok`, **`3` `contestable`** (`CC-433`, `CC-434-PENALTY`, `CC-434.1-PENALTY`)

### Summary of Findings

1. **`actor` `wrong` × 11 (Error Pattern 46):** All 11 penalty rules (`CC-433`, `CC-434-PENALTY`, `CC-434.1-PENALTY`, `CC-435-1-a`, `CC-435-1-b`, `CC-436-1-a`, `CC-436-1-b`, `CC-436.1-a`, `CC-436.1-b`, `CC-437-a`, `CC-437-b`) record `"the sentencing court"` as `actor`, whereas ss. 433–437 uniformly place guilt and sentencing liability on the offender (`"Every person who ... is guilty ... and liable to..."` / `"Every one who..."`; FR `"toute personne qui..."` / `"quiconque..."` / `"Le responsable d’un bien — ou le propriétaire..."`).
2. **`CC-436-1` `statement` and `conditions[1]` `contestable` (specific assessment within an existing bilingual reservation):** The prior Codex second reading had already checked English and French and expressly left the French wording and causal differences in s. 436(1) reserved. This run assessed a more specific wording point within that reservation: EN `"to prevent or control the spread of fires"` vs FR `"pour prévoir ou limiter la propagation des incendies"` (`prévoir` = foresee/anticipate, contrasting with `"prévenir les explosions"` six words later). The encoded statement and condition do not record that distinction. This is a difference in field verdict and specificity, not a newly checked language or an unreserved divergence.
3. **`CC-435-1-b`, `CC-436-1-b`, `CC-436.1-b`, `CC-437-b` `conditions[0]` `contestable`:** Each rule's `conditions[0]` requires `"The person is convicted summarily..."`, which clashes logically with its own `statement` (`"may be prosecuted on summary conviction"` — summary conviction cannot precede summary prosecution) and substitutes conviction for the statutory `"is guilty of ... an offence punishable on summary conviction"`.
4. **`CC-433-a` `conditions[1]` `contestable`:** Compresses EN `"with respect to whether the property is inhabited or occupied"` (FR `"ou ne s’en soucie pas"`) to `"is reckless about that fact"`, presupposing actual habitation/occupation rather than preserving `"whether"`.
5. **`CC-433`, `CC-434-PENALTY`, `CC-434.1-PENALTY` `defLinks` `contestable`:** Section-level rules whose own statutory text uses `"Every person"` and whose `conditions` refer to `"The person"` leave `defLinks: []`, omitting `CC-2-PERSON` once `actor` is corrected under Pattern 46.

### Gap Calls & Escalations

- **Gap calls (5):**
  - `CC-436.1`: Unencoded `C-46` s. 2 definition of `"explosive substance"` / `"substance explosive"` (already noted in prose in `statement`) and `Interpretation Act` (I-21) s. 34(1)(a) (`indictable offence` / `"acte criminel"` deeming for hybrid target offences ss. 435(1) and 436(1)).
  - `CC-435-1-b`, `CC-436-1-b`, `CC-436.1-b`, `CC-437-b`: External `C-46` s. 787(1) general summary-conviction penalty (`$5,000` fine and/or imprisonment up to two years less a day, unless otherwise provided by law).
- **Escalations (5):**
  1. `CC-436-1`: EN `"prevent or control the spread of fires"` vs FR `"prévoir ou limiter la propagation des incendies"` (*R. v. Daoust* shared meaning).
  2. `CC-433-a`: `"reckless about that fact"` vs `"reckless with respect to whether the property is inhabited or occupied"`.
  3. `CC-434.1-OFFENCE`: Already-reserved EN `"seriously threatens"` vs FR `"menace grave"` / `"risque sérieux"`.
  4. `CC-436-2`: Already-reserved FR addition `"ainsi que la limitation des conséquences de ces dernières"`.
  5. `CC-436.1`: Already-reserved EN `"an offence"` vs FR `"un acte criminel"` (and `Interpretation Act` s. 34(1)(a)).

## Disagreements with Prior Runs

Comparison against the prior same-family run (`verifications/cc-arson-false-alarms/second-reading-final.md`, OpenAI Codex GPT-6 family, 2026-12-17; reviewer of record, same family as drafter): that reading checked English and French across the rules and explicitly reserved s. 436(1)'s French wording and causal differences. Its final matrix passed `147/147` fields; those passes coexist with the recorded reservations. The comparison below reports differences in field verdicts and their bases, not newly covered languages.

| Rule(s) | Field | This run (`Google Gemini`) | Prior run (`OpenAI Codex GPT-6`) | Basis |
| --- | --- | --- | --- | --- |
| `CC-433`, `CC-434-PENALTY`, `CC-434.1-PENALTY`, `CC-435-1-a`, `CC-435-1-b`, `CC-436-1-a`, `CC-436-1-b`, `CC-436.1-a`, `CC-436.1-b`, `CC-437-a`, `CC-437-b` (11 rules) | `actor` | `wrong` | `pass` | Error Pattern 46: `"the sentencing court"` instead of the offender (`"Every person who ... is guilty ... and liable to..."`). |
| `CC-436-1` | `statement` | `contestable` | `pass` with s. 436(1) French wording and causal differences reserved | This run assesses EN `"prevent or control"` vs FR `"prévoir ou limiter"` as a specific issue within the prior reservation; it does not newly discover that a bilingual question existed. |
| `CC-436-1` | `conditions` | `contestable` | `pass` with s. 436(1) French wording and causal differences reserved | `conditions[1]` encodes EN `"prevent"` without recording/scoping the FR wording; this is a more specific field-level assessment within the prior reservation. |
| `CC-433-a` | `conditions` | `contestable` | `pass` | `conditions[1]` `"reckless about that fact"` narrows EN `"whether the property is inhabited or occupied"`. |
| `CC-435-1-b`, `CC-436-1-b`, `CC-436.1-b`, `CC-437-b` (4 rules) | `conditions` | `contestable` | `pass` | `"is convicted summarily"` clashes with `statement`'s `"may be prosecuted on summary conviction"`. |
| `CC-433`, `CC-434-PENALTY`, `CC-434.1-PENALTY` (3 rules) | `defLinks` | `contestable` | `pass` | Section-level rules omit `CC-2-PERSON` once `actor` is fixed under Pattern 46. |

- **Prior bilingual review:** The Codex second reading already ran an EN/FR pass across the 21 rules and reserved s. 436(1)'s French wording and causal differences. Gemini independently reviewed both languages and made the narrower `"prevent"` / `"prévoir"` point explicit in its field assessments. This point is an elaboration within the existing reservation, not a previously unchecked language or an unreserved divergence.

## Not Checked

- `case law` (judicial interpretation of `"intentionally or recklessly"`, `"marked departure"`, `"without reasonable cause"`, `"inhabited or occupied"`, `"incendiary material"`, `"incendiary device"`, and sentencing principles)
- `guidance divergence` (Crown charging policies and prosecutorial practice)
- `provisions outside the closure` (`C-46` s. 2 `"explosive substance"`, s. 787(1), s. 429(2)–(3), ss. 718–718.3, s. 730, and *Interpretation Act* s. 34(1)(a))
- `versions after the pinned date` (amendments after `lims:pit-date 2026-07-18` / `lims:current-date 2026-07-21`, and pre-2019-09-19 versions)

*(Note: `French version` was checked in full across all 21 rules and is not on the not-checked list.)*

## Bottom Line

All 21 rules pass Layers 0–2 mechanically, and the 8 substantive offence rules and 2 evidentiary permission rules are largely sound (with one unrecorded bilingual divergence in `CC-436-1` and one anaphoric narrowing in `CC-433-a` flagged as `contestable`). However, **all 11 penalty rules fail `actor` (`wrong`, Error Pattern 46)** by naming `"the sentencing court"` instead of the offender, alongside 4 summary-conviction condition mismatches (`contestable`), 3 section-level penalty `defLinks` omissions (`contestable`), and 1 unrecorded bilingual verb divergence (`CC-436-1`). Return to drafter for a separate fix PR before clearing the cross-family judgement queue.
