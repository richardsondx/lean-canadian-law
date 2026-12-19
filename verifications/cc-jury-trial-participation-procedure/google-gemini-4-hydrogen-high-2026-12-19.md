# Lawyer-Agent Verification (`second-reading`): `cc-jury-trial-participation-procedure`

- **Block:** `cc-jury-trial-participation-procedure` — *Jury trial participation and procedure*, Criminal Code (`C-46`), Part XX, ss. 650 to 654 (including 650.01, 650.02, 650.1, 652.1, and 653.1), plus s. 2 (`audioconference`, `videoconference`)
- **Layer:** `second-reading` (filed as `second-reading` per [docs/judge-prompt.md](../../docs/judge-prompt.md) because [docs/rules-blocks.json](../../docs/rules-blocks.json) on `upstream/main` does not record the drafter's model family; it records only `holder: "IntoTheDerk"` and an independent blind second reader `OpenAI Codex, GPT-6 Luna`)
- **Same family as drafter?** Unknown from `upstream/main` registry (`docs/rules-blocks.json` on `main` does not record the drafter's model family).
- **Reviewer of record:** independent lawyer agent, `Google Gemini (Gemini 4 Hydrogen High)`, with isolated escalation adjudication on `Orchestrator (Neon)` subagent
- **Date:** 2026-12-19
- **Statement hash:** `stmt-b4ca1b4f` (verified in `docs/rules-blocks.json`)
- **Source version:** Criminal Code (`C-46`), Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; `lims:pit-date="2026-07-18"`, `lims:current-date="2026-07-21"` (consolidation `2026-07-22`); EN SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`; FR SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`; Interpretation Act (`I-21`) EN SHA-256 `1e0d75e708e8f79751c982ba2ba48a1da3215885ee74adc41d5601ec87df0097` / FR SHA-256 `775b35dd6f631b5164181c817d8df0beba833a17b95f22a4a2662eaf17a0402b`.
- **Method:** Blind field-by-field bilingual (EN/FR) review against the pinned `C-46.xml` files (`src-data/laws-lois-xml/eng/acts/C-46.xml` and `src-data/laws-lois-xml/fra/lois/C-46.xml`), `docs/rule-shape.md`, `docs/design-plan.md`, and `docs/error-patterns.md`, completed and written to [google-gemini-4-hydrogen-high-2026-12-19.json](google-gemini-4-hydrogen-high-2026-12-19.json) prior to reading [blind-second-reading.json](blind-second-reading.json). Every verdict anchor was mechanically verified as a verbatim substring of the normalized EN/FR `<Body>` XML (**0 anchor failures** across all 248 fields). No rules or earlier verification files were edited.

## Scope & Mechanical Layers

- **Rules judged:** 31 of 31 encoded rules ([results/cc-jury-trial-participation-procedure-rules.json](../../results/cc-jury-trial-participation-procedure-rules.json))
- **Fields judged:** 248 of 248 (`kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`)
- **Scope completeness:** All 10 enacted sections in `Part XX: ss. 650 to 654` (`650`, `650.01`, `650.02`, `650.1`, `651`, `652`, `652.1`, `653`, `653.1`, `654`) plus s. 2 (`audioconference`, `videoconference`) are covered; repealed placeholder `s. 650(1.2)` is properly omitted; 0 omitted operative sections.
- **Block checker:** `python3 tools/rules_cc-jury-trial-participation-procedure.py` — PASS (`C-46 cc-jury-trial-participation-procedure: 31 rules {'definition': 3, 'duty': 9, 'permission': 10, 'power': 6, 'prohibition': 3}; 3 edges with 1 internal; 29 definition links; 41 prose conditions; 3 combination theorems; 4 golden cases; all bilingual designation, quote, override-words and section checks pass`)
- **Lean slice check:** `lake env lean CaLaw/Rules/CcJuryTrialParticipationProcedure.lean` — PASS (exit 0)
- **No-cheating scan:** `grep -rnE '\bsorry\b|\bnative_decide\b' CaLaw/ Rules/` — PASS (0 matches)
- **Golden check:** `python3 tools/check_golden.py --committed-only` — PASS (`GOLDEN CHECK PASSED (committed-only): every committed-file golden expectation reproduced`)
  - *Golden metadata observation:* In [results/cc-jury-trial-participation-procedure-golden.json](../../results/cc-jury-trial-participation-procedure-golden.json), golden case `binding_mistrial_ruling` records `"rules": ["CC-653-1"]` (s. 653(1) hung-jury discharge) instead of `"CC-653.1"` (s. 653.1 mistrial rulings binding). `CcJuryTrialParticipationProcedure.lean` emits theorems only for `GOLDEN_CASES[:3]`, so `check_golden.py` does not catch this fourth-item pointer error.
- **Counts check:** `python3 tools/check_counts.py` — PASS (`COUNTS CHECK PASSED`)
- **Accounting (EN):** `python3 tools/accounting.py --rules results/cc-jury-trial-participation-procedure-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml` — PASS (`accounting: 31 rules, 0 unaccounted items`)
- **Comparators:** `python3 tools/comparators.py --rules results/cc-jury-trial-participation-procedure-rules.json --xml-en src-data/laws-lois-xml/eng/acts/C-46.xml --xml-fr src-data/laws-lois-xml/fra/lois/C-46.xml` — PASS (`comparator accounting: 0 formula rules, 0 unaccounted items`)
- **Boundary & properties:** `not-applicable` (no typed formulas; 41 prose conditions retained as marked Design Plan v2 debt).
- **CBCA / Securities Act intersection:** None identified in this Criminal Code jury-trial participation and procedure block.

## Applicability Preflight

- `C-46` root attributes: `in-force="yes"`, `lims:pit-date="2026-07-18"`, `lims:lastAmendedDate="2026-07-18"`, `lims:current-date="2026-07-21"`.
- Section `2` (`audioconference`, `videoconference`) and `s. 650.02`: `lims:inforce-start-date="2019-09-19"` (`2019, c. 25`), interval `[2019-09-19, pinned 2026-07-18)`.
- Subsections `650(1)`, `650(1.1)`: `lims:inforce-start-date="2023-01-14"` (`2022, c. 17, s. 39`), interval `[2023-01-14, pinned 2026-07-18)`; `s. 650(1.2)` is `[Repealed, 2022, c. 17, s. 39]` (`2023-01-14`). Referenced `ss. 715.231–715.241` all carry `lims:inforce-start-date="2023-01-14"`.
- Subsections `650(2)–(3)`: `lims:inforce-start-date="2004-03-31"`; `ss. 650.01, 650.1, 651, 652, 653, 654`: `2003-01-01`; `s. 652.1`: `2011-10-24`; `s. 653.1`: `2011-08-15`.
- `RelatedProvisions` and `AmendmentsNotInForce`: 0 hits affecting `ss. 650–654`.

## Summary & Tally

- **Rules all `ok`:** 16 / 31
- **Rules with findings:** 15 / 31
- **Field verdicts (248):** **226** `ok`, **12** `wrong`, **7** `missing`, **3** `contestable`
- **Bilingual pass (*R. v. Daoust*):** 25 `agree`, 3 `diverge-shared-meaning` (`CC-651-1`, `CC-651-1-PROSECUTOR-SUM`, `CC-651-2`), 3 `diverge-escalate` (`CC-650-1.1`, `CC-650.01-4-SUMMONS`, `CC-650.01-4-WARRANT`)

| Field | `ok` | `wrong` | `missing` | `contestable` |
|---|---:|---:|---:|---:|
| `kind` | 26 | 4 | 0 | 1 |
| `actor` | 28 | 3 | 0 | 0 |
| `statement` | 29 | 1 | 0 | 1 |
| `conditions` | 28 | 3 | 0 | 0 |
| `amounts` | 31 | 0 | 0 | 0 |
| `formula` | 31 | 0 | 0 | 0 |
| `overrides` | 28 | 0 | 2 | 1 |
| `defLinks` | 25 | 1 | 5 | 0 |

## Findings

### `wrong` (12)

1. **`CC-650-1.1` (`650(1.1)`) — `kind`:** Encoded as `permission`, but `"The court may, with the consent of the prosecutor and the accused, allow the accused to appear by counsel"` (`FR: "Le tribunal peut ... permettre"`) confers judicial authority to dispense with the s. 650(1) attendance duty, which is a `power`.
2. **`CC-650-1.1` (`650(1.1)`) — `conditions`:** `conditions[2]` (`"The English and French describe the permitted duration differently; the scope difference is not resolved here."`) is standalone editorial meta-commentary stating no statutory condition attached by `"for any part of the trial, other than a part in which the evidence of a witness is taken"` (Pattern 95).
3. **`CC-650-2-b` (`650(2)(b)`) — `kind`:** Encoded as `permission`, but shares the exact `"The court may"` chapeau with `(a)` and `(c)` (both `power`), dispenses with s. 650(1), and authorizes imposing `"such conditions as the court considers proper"` — a judicial `power`.
4. **`CC-650.01-2` (`650.01(2)`) — `actor`:** Encoded as `"the designation"` (an inanimate document), which cannot bear a `duty` to be `"signed by the accused and the designated counsel"`; the legal actors are `"the accused and the designated counsel"` (cf. Pattern 46).
5. **`CC-650.01-3-c` (`650.01(3)(c)`) — `actor`:** Encoded as `"the court"` alone, whereas `"a plea of guilty may be made, and a sentence may be pronounced, only if the accused is present"` assigns the guilty plea to the accused/designated counsel and sentencing to the court (Pattern 39).
6. **`CC-651-1` (`651(1)`) — `defLinks` (Pattern 19):** Carries surplus link `CC-2-PROSECUTOR`, which belongs solely to the separately encoded second clause (`CC-651-1-PROSECUTOR-SUM`); the first clause encoded here refers only to `"counsel"` and `"the case for the prosecution"`.
7. **`CC-651-3` (`651(3)`) — `conditions`:** `"Whether prosecution counsel addresses the jury last depends on whether witnesses are examined for the accused."` is non-operative meta-commentary that states neither polarity nor the accused/counsel branch (`"Where no witnesses are examined for an accused, he or his counsel is entitled to address the jury last, but otherwise counsel for the prosecution is entitled to address the jury last"`).
8. **`CC-652-1` (`652(1)`) — `kind` (Pattern 93):** Bundles discretionary `power` (`"may ... direct the jury to have a view ... and may for that purpose adjourn the trial"`) with mandatory `duty` (`"and shall give directions respecting the manner in which, and the persons by whom..."`) into one `power` rule.
9. **`CC-652-1` (`652(1)`) — `statement` (Pattern 93):** Collapses mandatory `"and shall give directions respecting the manner in which, and the persons by whom, the place, thing or person shall be shown to the jury"` (`FR: "et il donne des instructions"`) under `"the judge may ... direct how and by whom it is shown"`.
10. **`CC-652.1-2` (`652.1(2)`) — `conditions`:** Narrows `"if there are more than 12 jurors remaining"` to `"13 or 14 jurors remaining"` and embeds a non-bilingual gap note (`"no method is stated here for more than 14"`) inside `conditions` rather than leaving marked-gap notes solely in `statement`.
11. **`CC-654` (`654`) — `kind`:** Encoded as `prohibition`, whereas `"The taking of the verdict of a jury and any proceeding incidental thereto is not invalid by reason only that it is done on Sunday or on a holiday"` preserves validity against Sunday/holiday invalidity and is a `saving` under `docs/rule-shape.md`.
12. **`CC-654` (`654`) — `actor`:** Encoded as `"a court"`, which appears in neither EN nor FR; statutory validity-saving rules carry `actor: "the Act"`.

### `missing` (7)

1. **`CC-2-VIDEO` (`2`) — `defLinks` (Pattern 17):** Omits imported `CC-672.1-REVIEW-BOARD` despite `"chairperson of a Review Board, as defined in subsection 672.1(1)"`.
2. **`CC-650.01-3-b` (`650.01(3)(b)`) — `overrides`:** Omits a `deeming` edge (`targetEncoded = false`) for `"an appearance by the designated counsel is equivalent to the accused’s being present"` (`FR: "vaut comparution par l’accusé"`).
3. **`CC-650.01-4-SUMMONS` (`650.01(4)`) — `defLinks` (Pattern 17):** Omits imported `CC-2-COUNSEL` used in the chapeau `"otherwise than by appearance by the designated counsel"`.
4. **`CC-650.01-4-WARRANT` (`650.01(4)`) — `defLinks` (Pattern 17):** Omits imported `CC-2-COUNSEL` used in the same chapeau.
5. **`CC-652-1` (`652(1)`) — `defLinks` (Pattern 17):** Omits imported `CC-2-PERSON` despite three occurrences of `"person"` / `"persons"` (`"any place, thing or person"`, `"the persons by whom"`, `"the place, thing or person"`).
6. **`CC-652-2` (`652(2)`) — `defLinks` (Pattern 17):** Omits imported `CC-2-PERSON` despite `"by any person"` (`FR: "par quelque personne"`).
7. **`CC-654` (`654`) — `overrides`:** Omits the required `saving` `exception` edge (`targetEncoded = false`) naming Sunday/holiday invalidity and recording the saving in `note`.

### `contestable` (3)

1. **`CC-650.1` (`650.1`) — `kind`:** Encoded `permission` vs judicial `power` for `"A judge in a jury trial may, before the charge to the jury, confer..."` (non-coercive judicial act).
2. **`CC-652-2` (`652(2)`) — `statement`:** Flattens `"directions that he considers necessary"` (`FR: "qu’il estime nécessaires"`) to `"directions considered necessary"` and omits `"by any person"`.
3. **`CC-652.1-2` (`652.1(2)`) — `overrides`:** `overrides: []` vs adding an `exception` edge to `652.1(1)` for `"However, if there are more than 12 jurors remaining"` (`FR: "Toutefois"`).

## Gap Calls & Escalations

- **Gap calls (5):**
  1. `CC-650-1`: Substantive remote-attendance rules in `ss. 715.231–715.241` and contextual meaning of `"court"`.
  2. `CC-650.01-3-a`: External common-law/procedural meaning of `"writ of habeas corpus"`.
  3. `CC-650.01-4-SUMMONS`: Unencoded/unimported `C-46` s. 2 definition of `"summons"` (`Form 6 issued by a judge or justice or by the chairperson of a Review Board`), which was also missed in [definition-closure.md](definition-closure.md) and `docs/rules-blocks.json`.
  4. `CC-652.1-2`: No draw count/method specified by `s. 652.1(2)` when more than 14 jurors remain.
  5. `CC-654`: External definition of `"holiday"` (`"jour férié"`) in `Interpretation Act` s. 35(1) (also missed in [definition-closure.md](definition-closure.md)).
- **Escalations (5):** Recorded in full in [google-gemini-4-hydrogen-high-2026-12-19.json](google-gemini-4-hydrogen-high-2026-12-19.json) (`CC-650-1.1` EN/FR duration divergence, `CC-650.01-4-SUMMONS` & `CC-650.01-4-WARRANT` EN/FR order-trigger & personal-attendance divergences, `CC-650.1` `permission` vs `power`, `CC-652.1-2` `However`/`Toutefois` override edge).

## Against Prior Runs

- **Prior run:** [blind-second-reading.json](blind-second-reading.json) (`independent blind second reader`, `OpenAI Codex, GPT-6 Luna`, `2026-12-19`) recorded `27 pass, 4 limited, 0 fail` (`CC-650-1.1`, `CC-650.01-4-SUMMONS`, `CC-650.01-4-WARRANT`, `CC-652.1-2` marked `limited`, all other 27 rules `pass`) with `0` defects, `0` per-field verdicts, and no `notChecked` menu.
- **Disagreements (22 field verdicts across 15 rules):**
  - On rules the prior run marked `pass`: we found `16` non-`ok` field verdicts across `11` rules (`CC-2-VIDEO.defLinks` `missing`; `CC-650-2-b.kind` `wrong`; `CC-650.01-2.actor` `wrong`; `CC-650.01-3-b.overrides` `missing`; `CC-650.01-3-c.actor` `wrong`; `CC-650.1.kind` `contestable`; `CC-651-1.defLinks` `wrong`; `CC-651-3.conditions` `wrong`; `CC-652-1.kind` `wrong`, `.statement` `wrong`, `.defLinks` `missing`; `CC-652-2.statement` `contestable`, `.defLinks` `missing`; `CC-654.kind` `wrong`, `.actor` `wrong`, `.overrides` `missing`).
  - On rules the prior run marked `limited`: we additionally found `6` non-`ok` field verdicts across all `4` rules (`CC-650-1.1.kind` `wrong` & `.conditions` `wrong`; `CC-650.01-4-SUMMONS.defLinks` `missing`; `CC-650.01-4-WARRANT.defLinks` `missing`; `CC-652.1-2.conditions` `wrong` & `.overrides` `contestable`).
- **Earlier runs' not-checked items covered:** Full 248-field granularity (`kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`), full *R. v. Daoust* bilingual pass (identifying the additional EN/FR `"adduce evidence"` vs `"offrir des témoignages"` / `"tous les témoignages"` nuances in `ss. 651(1)`–`(2)`), and gap identification for s. 2 `"summons"` and `Interpretation Act` s. 35(1) `"holiday"`.

## Not Checked

- **case law:** outside the packet by design.
- **guidance divergence:** none consulted (no administrative folio counterpart for the Criminal Code).
- **provisions outside the closure:** `ss. 715.231–715.241`, unencoded s. 2 terms (`"summons"`, `"Act"`, `"writing"`), `Interpretation Act` s. 35(1) (`"holiday"`), `"writ of habeas corpus"`, and Part XX contextual `"court"` / `"judge"`.
- **versions after the pinned date:** `lims:pit-date 2026-07-18`, `lims:current-date 2026-07-21`.
- *(Note: **French version** was checked in full across all 31 rules.)*

## Bottom Line

`16` of `31` rules (`226` of `248` fields) pass cleanly, while `15` rules carry `22` non-`ok` field verdicts (`12 wrong`, `7 missing`, `3 contestable`) plus a golden-case rule-ID typo on `binding_mistrial_ruling` (`CC-653-1` instead of `CC-653.1`) and two unlisted statutory definition gaps (`summons` in s. 2; `holiday` in `Interpretation Act` s. 35(1)). No rules were modified by this verification PR.
