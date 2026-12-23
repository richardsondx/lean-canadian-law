# Cross-Family Verification Summary: `cc-jury-qualifications-empanelling`

- **Block:** `cc-jury-qualifications-empanelling` (`Jury qualifications and empanelling`)
- **Act:** `Criminal Code` (`R.S.C., 1985, c. C-46`), s. 2 (8 definitions) and Part XX ss. 626–635 (10 live sections + ss. 628, 634 repeal markers)
- **Statement hash:** `stmt-fac3c78f` (recorded in `docs/rules-blocks.json` from claim #1545 / #1510 fallback; live block brief `https://law.nshipyard.com/b/cc-jury-qualifications-empanelling/agent.txt` displays `stmt-f17f5e4c`)
- **Layer:** `cross-family-judge` (Layer 4)
  - *Basis on `main`:* `docs/rules-blocks.json` on `main` records the drafter's model family in `verifications[0]` (`"who": "independent blind second reader, separate subagent; same model family as drafter"`, `"modelFamilyAndVersion": "OpenAI Codex GPT-6 Luna"`) and in `notes` (`"Independent blind second reading, same-family OpenAI Codex GPT-6 Luna"`), while top-level `writerFamily` is unset (making `docs/judgement-queue.json` show `writerFamily: null`). Because this run uses `Google Gemini`, which differs from `OpenAI Codex`, it qualifies as `cross-family-judge`.
- **Reviewer of record:** independent cross-family blind bilingual lawyer agent — `Google Gemini` (`Gemini 4 Hydrogen (High)` runner with an isolated `Gemini Pro Orchestrator Neon` statutory escalation advisor), blind to prior verification runs' raw verdicts until after writing `google-gemini-4-hydrogen-2026-12-21.json`
- **Same family as drafter?** No (`Google Gemini` vs. `OpenAI Codex GPT-6 Luna`)
- **Date:** `2026-12-21`
- **Source version:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; Criminal Code (`C-46`) EN `src-data/laws-lois-xml/eng/acts/C-46.xml` (SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`) and FR `src-data/laws-lois-xml/fra/lois/C-46.xml` (SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`), `lims:pit-date` `2026-07-18`, `lims:lastAmendedDate` `2026-07-18`, `lims:current-date` `2026-07-21`, `in-force="yes"`; applicable release interval `[2026-07-18, 2026-07-22)`. Live-section `lims:inforce-start-date` values verified in packet (`s. 2` `2018-12-18` / `Attorney General` `2019-09-19`; `ss. 626–630, 632, 635(2)` `2003-01-01`; `s. 631` `2011-10-24`; `ss. 633, 634, 635(1)` `2019-09-19`; `s. 631.1` `2023-01-14`). Repeal markers verified in both languages: `s. 628` (`R.S., 1985, c. 27 (1st Supp.), s. 129`) and `s. 634` (`2019, c. 25, s. 269`).
- **Scope:** `32` of `32` rules (`256` of `256` fields: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`), full bilingual EN + FR reading (*R. v. Daoust*, 2004 SCC 6).
- **Raw verdicts artifact:** `verifications/cc-jury-qualifications-empanelling/google-gemini-4-hydrogen-2026-12-21.json` (`0` anchor failures)

---

## Aggregate Results

- **Rules judged:** 32 (15 `ok` on all 8 fields; 17 with ≥1 non-`ok` field)
- **Fields judged:** 256 (`229` `ok`, `13` `wrong`, `5` `missing`, `9` `contestable`)
- **Bilingual pass (32 rules):** `24` `agree`, `2` `diverge-shared-meaning`, `6` `diverge-escalate`
- **Escalations:** `7` (`CC-2-PROSECUTOR`, `CC-626.1`, `CC-627`, `CC-631-2.2`, `CC-631-3.1`, `CC-632`, `CC-633`)
- **Gap calls:** `6` rule-level entries (including `CC-2-IND` duplication note vs. dependency `pilot-cc`, provincial Jury Acts, provincial legal-profession laws, `Act` / `municipality` / `s. 2.3(1)`, `Canada Elections Act`, `Director of Public Prosecutions Act`, and `Form 40`)
- **Anchor verification:** `0` failures (100% of `wrong`, `missing`, and `contestable` anchors verified as exact substrings of normalized EN/FR XML text)

| Field | `ok` | `wrong` | `missing` | `contestable` | Total |
| --- | ---: | ---: | ---: | ---: | ---: |
| `kind` | 30 | 0 | 0 | 2 | 32 |
| `actor` | 27 | 2 | 0 | 3 | 32 |
| `statement` | 22 | 9 | 0 | 1 | 32 |
| `conditions` | 28 | 1 | 1 | 2 | 32 |
| `amounts` | 32 | 0 | 0 | 0 | 32 |
| `formula` | 32 | 0 | 0 | 0 | 32 |
| `overrides` | 31 | 0 | 0 | 1 | 32 |
| `defLinks` | 27 | 1 | 4 | 0 | 32 |
| **Total** | **229** | **13** | **5** | **9** | **256** |

---

## Defects by Field and Class (`13 wrong`, `5 missing`, `9 contestable`)

### `wrong` (13 fields across 10 rules)
1. **`CC-2-AG.statement` (Pattern 24 narrowing):** Writes `"for proceedings under the Act"`, narrowing both EN `"with respect to proceedings to which this Act applies"` and FR `"À l’égard des poursuites ou procédures visées par la présente loi"` (excluding non-CC federal offences governed by Criminal Code procedure via *Interpretation Act* s. 34(2)). *(On the s. 2.3(1) clause, `"also includes"` is extensionally equivalent to EN/FR concurrent jurisdiction.)*
2. **`CC-626-2.actor` (patient-for-actor inversion):** Names `"a person"` (the protected prospective juror / grammatical patient of passive `"no person may be disqualified, exempted or excused"`) rather than the courts, judges, jury officers, or provincial authorities bound by the prohibition.
3. **`CC-626-2.statement` (mistranslation / false bilingual divergence):** Claims `"The French says prevented or exempted and does not separately state excusal"`, mistranslating FR `"incapacité d’exercice"` (`disqualification`, not `"prevented"`) and `"dispense"` (`exemption/excusal`, cf. s. 631(3) `"orders to excuse"`/`"aux dispenses"` and s. 632 `"Excusing jurors"`/`"Dispenses"`).
4. **`CC-626.1.actor` (grammatical-subject error):** Names `"the judge before whom the accused is tried"`, which is the subject of copular `"may be"` / `"est"`, not a norm-bearing actor (`"the Act"` if `definition`, or `"the court"` if `permission`).
5. **`CC-627.statement` (Pattern 25 bilingual omission):** Silently encodes only EN `"who is otherwise qualified to serve"` and omits the material FR divergence `"mais qui est capable de remplir d’une manière convenable ses fonctions"` (functional capability to perform juror duties properly).
6. **`CC-631-2.statement` (dropped causative):** Drops `"shall cause them to be placed ... and to be thoroughly shaken"` / `"les fait placer ... et mêler"`, converting the clerk's causative supervision duty into personal physical performance (`"who must place them ... and thoroughly shake them"`).
7. **`CC-631-2.2.statement` (Patterns 25 & 111 bilingual omission):** Silently encodes EN `"may order"` without noting FR's mandatory present indicative `"le juge l’ordonne"` (identical to s. 631(2.1) for `"shall so order"`).
8. **`CC-631-3.1.statement` (false divergence):** Claims FR `"does not specify the number"`, misreading FR `"soit également appelé"` (`"be also called"`, incorporating the card number from s. 631(3)). *(The genuine threshold divergence `"necessary for"` vs. `"servirait"` is real and properly flagged.)*
9. **`CC-631-5.statement` (Patterns 50, 89, 90 omitted gate):** Compresses `"until 12 jurors — or 13 or 14 jurors, as the case may be, if the judge makes an order under subsection (2.2) —"` to `"until the required 12, 13 or 14 jurors"`, omitting the 12-juror default and the express `s. 631(2.2)` order gate.
10. **`CC-631-6-a.statement` (Patterns 24 & 89):** Reduces `"shall not be published in any document or broadcast or transmitted in any way"` (`"publier ou de diffuser de quelque façon que ce soit"`) to `"prohibit publication"`, dropping broadcast and transmission modes.
11. **`CC-635-1.statement`:** Drops `"to first make such a declaration"` (`"demandé en premier"`), causing `"for each remaining juror, the prosecutor and accused are called alternately, with the prosecutor first"` to read as putting the prosecutor first on every remaining juror rather than alternating who goes first.
12. **`CC-635-2.conditions`:** `conditions[1]` (`"The accused exercise defence challenges in indictment order or another order they agree on."`) promotes the mandatory manner of performing the duty (`"shall exercise ... in turn, in the order..."`) into an applicability precondition.
13. **`CC-635-2.defLinks` (Pattern 20 surplus link):** Includes `"CC-2-PERSON"` when neither EN `"every one"`, `"person"`, `"owner"` nor FR `"quiconque"`, `"individu"`, `"personne"`, `"propriétaire"` appears in s. 635(2).

### `missing` (5 fields across 5 rules)
1. **`CC-627.conditions`:** `[]` omits both the physical-disability trigger (`"a juror with a physical disability"`) and the bilingual qualification/capability prerequisite (`"who is otherwise qualified to serve as a juror"` / `"capable de remplir d’une manière convenable ses fonctions"`).
2. **`CC-631-2.1.defLinks` (Pattern 18):** Omits `"CC-2-CLERK"` (`"before the clerk of the court draws out the cards"` / `"avant que le greffier procède au tirage"`).
3. **`CC-631-2.2.defLinks` (Pattern 18):** Omits `"CC-2-CLERK"` (`"before the clerk of the court draws out the cards"` / `"avant que le greffier ne procède au tirage"`).
4. **`CC-631-6-a.defLinks` (Pattern 18):** Omits `"CC-2-PROSECUTOR"` from the shared s. 631(6) chapeau (`"On application by the prosecutor"` / `"Sur demande du poursuivant"`).
5. **`CC-631-6-b.defLinks` (Pattern 18):** Omits `"CC-2-PROSECUTOR"` from the same shared s. 631(6) chapeau.

### `contestable` (9 fields across 8 rules)
1. **`CC-2-PROSECUTOR.statement`:** Uses narrower FR `"proceedings under the Act"` (`"en vertu de la présente loi"`) without noting EN `"proceedings to which this Act applies"`.
2. **`CC-626-1.conditions`:** `[]` leaves the two conjunctive provincial qualification/summoning prerequisites only in `statement` (Pattern 36).
3. **`CC-626.1.kind`:** `"permission"` (EN `"may be either"`) vs. `"definition"` (FR declarative `"est"`, constitutive judicial-composition rule).
4. **`CC-629-2.conditions`:** `[]` omits `"A challenge under subsection (1)"` (inconsistent with `CC-630`).
5. **`CC-631-2.actor`:** Bundles two distinct duties on two separate actors (Pattern 43).
6. **`CC-631-2.2.kind`:** `"permission"` (EN `"may order"`) vs. `"duty"` (FR `"le juge l’ordonne"`).
7. **`CC-631.1.actor`:** Passive-voice text names no actor; `"the authority selecting jurors"` risks mispointing outside s. 631(1)–(5) court actors.
8. **`CC-635-1.actor`:** Passive-voice text names no actor; `"the court"` excludes/subsumes clerk or judge without textual warrant.
9. **`CC-635-2.overrides`:** `[]` omits EN's express application/qualification of `635(1)` (`"Subsection (1) applies ..., but..."`).

---

## Comparison Against Prior Runs

1. **Against `second-reading-final.json` (OpenAI Codex GPT-6 Luna, 2026-12-17):**
   - `second-reading-final` reported **0 remaining field defects** across all 32 rules. This cross-family run disagrees on **27 fields** (`13 wrong`, `5 missing`, `9 contestable`).
2. **Against `openai-codex-2026-12-17.json` (OpenAI Codex GPT-6 Luna, 2026-12-17):**
   - **6 non-`ok` agreements:** `CC-2-AG.statement` (`wrong` — though for different primary reasons: Codex targeted the s. 2.3(1) `"also includes"` wording, whereas this run found s. 2.3(1) extensionally equivalent and flagged `"for proceedings under the Act"` narrowing EN/FR `"to which this Act applies"`/`"visées par la présente loi"`), `CC-631-2.statement` (`wrong`), `CC-631-5.statement` (`wrong`), `CC-631-6-a.statement` (`wrong`), `CC-631.1.actor` (`contestable`), `CC-635-1.actor` (`contestable`).
   - **21 substantive field disagreements** (plus `118` schema-convention differences where `openai-codex-2026-12-17` recorded `notApplicable` on empty fields and this run recorded `ok`):
     - `CC-2-PROSECUTOR.statement`: ours `contestable` vs. prior `ok`
     - `CC-626-1.conditions`: ours `contestable` vs. prior `notApplicable`
     - `CC-626-2.actor`: ours `wrong` vs. prior `ok`
     - `CC-626-2.statement`: ours `wrong` vs. prior `ok`
     - `CC-626.1.kind`: ours `contestable` vs. prior `ok`
     - `CC-626.1.actor`: ours `wrong` vs. prior `ok`
     - `CC-627.statement`: ours `wrong` vs. prior `ok`
     - `CC-627.conditions`: ours `missing` vs. prior `notApplicable` (prior `notApplicable` masked missing prerequisites)
     - `CC-629-2.conditions`: ours `contestable` vs. prior `notApplicable`
     - `CC-631-2.actor`: ours `contestable` vs. prior `ok`
     - `CC-631-2.1.defLinks`: ours `missing` vs. prior `notApplicable` (prior `notApplicable` masked missing `CC-2-CLERK`)
     - `CC-631-2.2.kind`: ours `contestable` vs. prior `ok`
     - `CC-631-2.2.statement`: ours `wrong` vs. prior `ok`
     - `CC-631-2.2.defLinks`: ours `missing` vs. prior `notApplicable` (prior `notApplicable` masked missing `CC-2-CLERK`)
     - `CC-631-3.1.statement`: ours `wrong` vs. prior `ok`
     - `CC-631-6-a.defLinks`: ours `missing` vs. prior `notApplicable` (prior `notApplicable` masked missing `CC-2-PROSECUTOR`)
     - `CC-631-6-b.defLinks`: ours `missing` vs. prior `notApplicable` (prior `notApplicable` masked missing `CC-2-PROSECUTOR`)
     - `CC-635-1.statement`: ours `wrong` vs. prior `contestable`
     - `CC-635-2.conditions`: ours `wrong` vs. prior `ok`
     - `CC-635-2.overrides`: ours `contestable` vs. prior `notApplicable`
     - `CC-635-2.defLinks`: ours `wrong` vs. prior `contestable`

---

## Mechanical Layers

- `python3 tools/rules_cc-jury-qualifications-empanelling.py`: `C-46 cc-jury-qualifications-empanelling: 32 rules {'definition': 9, 'duty': 11, 'permission': 8, 'power': 2, 'prohibition': 2}; 1 edges; 19 prose conditions` — all bilingual designation, repeal, quote, override-words and section checks pass.
- `python3 tools/check_golden.py --committed-only`: `GOLDEN CHECK PASSED (committed-only): every committed-file golden expectation reproduced (0 fault(s) moved to the table class, listed above)`
- `python3 tools/check_counts.py`: `COUNTS CHECK PASSED: counts.json agrees with every recountable CSV (sections, subdivisions and tombstones exist only in counts.json and are unchecked here)`
- `python3 tools/accounting.py --rules results/cc-jury-qualifications-empanelling-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml`: `accounting: 32 rules, 0 unaccounted items`
- `python3 tools/comparators.py --rules results/cc-jury-qualifications-empanelling-rules.json --xml-en src-data/laws-lois-xml/eng/acts/C-46.xml --xml-fr src-data/laws-lois-xml/fra/lois/C-46.xml`: `comparator accounting: 0 formula rules, 0 unaccounted items`
- `PATH="$LEANLAWBAR_SHIMS_DIR:$PATH" lake env lean CaLaw/Rules/CcJuryQualificationsEmpanelling.lean`: exited `0` (`LEAN EXIT 0`)
- `PATH="$LEANLAWBAR_SHIMS_DIR:$PATH" lake build CaLaw`: completed successfully (`278 jobs`, `LAKE BUILD CALAW EXIT 0`)
- `rg -n "sorry|native_decide" CaLaw/ Rules/`: clean (`0` matches)

---

## Jurisdictional Intersections & Not Checked

- **Steering note (CBCA / Provincial Securities Acts):** No direct intersection with the CBCA or provincial Securities Acts appears in this Criminal Code Part XX jury-empanelling slice (note `CC-2-ORGANIZATION` covers bodies corporate/companies broadly across the Criminal Code).
- **Not checked:**
  - `case law`
  - `guidance divergence`
  - `provisions outside the closure`
  - `versions after the pinned date`
  *(The French version was checked for all 32 rules.)*

## Bottom Line

Verification-only run (no rules edited). All mechanical, Lean kernel, and build checks pass, but the independent cross-family bilingual audit identifies **18 concrete defects (`13 wrong`, `5 missing`) and `9 contestable` calls** across 17 of the 32 rules (plus 7 escalations and 6 gap calls, including `CC-2-IND` duplication relative to `pilot-cc`). Key defects requiring a follow-up fix PR include `CC-626-2` (`actor` patient inversion and mistranslated FR gloss), `CC-626.1.actor`, `CC-627` (`statement` omitting FR functional capability and empty `conditions`), `CC-631-2` (dropped causative), `CC-631-2.1` & `CC-631-2.2` (missing `CC-2-CLERK` defLinks; `CC-631-2.2` FR mandatory modality), `CC-631-3.1` (false FR number divergence), `CC-631-5` (omitted s. 631(2.2) gate), `CC-631-6-a/b` (dropped broadcast/transmission scope and missing `CC-2-PROSECUTOR` defLinks), `CC-2-AG` (`"proceedings under the Act"` narrowing), `CC-635-1` (ambiguous alternation phrasing), and `CC-635-2` (`conditions[1]` precondition error and surplus `CC-2-PERSON` link).
