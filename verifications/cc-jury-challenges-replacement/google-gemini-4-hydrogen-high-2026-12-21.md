# Verification Summary: `cc-jury-challenges-replacement`

- **Block:** `cc-jury-challenges-replacement` (*Jury challenges and replacement*, Criminal Code Part XX, ss. 636–644 including s. 642.1; grouped ss. 636 and 637 repeal marker and ss. 638(3)–(4), 638(5) repeal markers)
- **Claim issue:** #1536 (parent split claim #1510, predecessor #975)
- **Statement hash:** `stmt-bd64a6c2` (registered child hash in `https://law.nshipyard.com/b/cc-jury-challenges-replacement/agent.txt` and `docs/rules-blocks.json` notes; parent fallback hash `stmt-fac3c78f` is recorded in `tools/rules_cc-jury-challenges-replacement.py` and prior `verifications[0..1]`)
- **Layer:** `cross-family-judge` (Layer 4; `docs/rules-blocks.json` on `upstream/main` records the drafter's model family as `OpenAI Codex (GPT-6 Luna)` in `verifications[0].who` and `verifications[1].who`, and this run is `Google Gemini`)
- **Model family and version:** Google Gemini (`Gemini 4 Hydrogen High` runner; hard statutory calls, borderline rule kinds, and independent second reading escalated to an isolated `Gemini Pro Orchestrator Neon` advisor subagent)
- **Same family as drafter?** No (drafter: `OpenAI Codex (GPT-6 Luna)`; judge: `Google Gemini`)
- **Date:** 2026-12-21
- **Source version:** Criminal Code (`C-46`), Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; English (`eng/acts/C-46.xml`, SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`) and French (`fra/lois/C-46.xml`, SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`), `lims:pit-date` `2026-07-18`, `lims:current-date` `2026-07-21`.
- **Applicable interval:** Criminal Code Part XX `ss. 638–644` (including `642.1`) are in force at pinned `lims:pit-date` `2026-07-18` / `lims:current-date` `2026-07-21` (`lims:inforce-start-date`: ss. 638(1)(a),(e),(f),(2), 639, 642, 644(1)–(2) `2003-01-01`; ss. 641, 642.1 `2011-08-15`; s. 643 `2011-10-24`; ss. 638(1)(b)–(d), 640, 644(3) `2019-09-19` via S.C. 2019, c. 25, ss. 271–273), open-ended at the pinned date `[2019-09-19, 2026-07-18+]`. Repealed markers `636 and 637` (`[Repealed, 1992, c. 41, s. 2]` / `[Abrogés, 1992, ch. 41, art. 2]`), `638(3) and (4)` (`[Repealed, 1997, c. 18, s. 74]`), and `638(5)` (`[Repealed, R.S., 1985, c. 31 (4th Supp.), s. 96]`) supply no operative rules and are properly excluded, with Interpretation Act s. 43 savings noted for prior proceedings.
- **Steering / jurisdiction note:** Federal (Canada) Criminal Code Part XX. No intersection with CBCA, provincial Securities Acts, ITA, ETA, or BIA arises in ss. 636–644.

## Scope

- **Rules judged:** All 37 rules (`CC-638-1` through `CC-644-3`) in [cc-jury-challenges-replacement-rules.json](../../results/cc-jury-challenges-replacement-rules.json), judged field-by-field in both English and French against `C-46.xml` while blind to prior verification reasoning.
- **Fields judged:** 296 of 296 fields (37 rules × 8 fields: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`).
- **Raw verdicts artifact:** [google-gemini-4-hydrogen-high-2026-12-21.json](google-gemini-4-hydrogen-high-2026-12-21.json)

## Mechanical Layers Pre-Pass (Layers 0–2)

- `python3 tools/check_golden.py --committed-only`: **PASSED** (`GOLDEN CHECK PASSED (committed-only): every committed-file golden expectation reproduced (0 fault(s) moved to the table class, listed above)`).
- `python3 tools/check_counts.py`: **PASSED** (`COUNTS CHECK PASSED: counts.json agrees with every recountable CSV`).
- `python3 tools/rules_cc-jury-challenges-replacement.py`: **PASSED** (`C-46 cc-jury-challenges-replacement: 37 rules {'definition': 2, 'duty': 13, 'permission': 11, 'power': 8, 'prohibition': 2, 'saving': 1}; 6 edges with 1 internal; 24 definition links; 64 prose conditions; 9 golden cases`; `all bilingual designation, quote, override-words and section checks pass`).
- `"$LEANLAWBAR_LAKE_SHIM" env lean CaLaw/Rules/CcJuryChallengesReplacement.lean`: **PASSED** (`Command exited with code 0`; `0` occurrences of `sorry` or `native_decide` in `CaLaw/` or `Rules/`).
- `python3 tools/accounting.py --rules results/cc-jury-challenges-replacement-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml`: `accounting: 37 rules, 5 unaccounted items` (`CC-642-1` `notwithstanding`, `CC-643-2` and `CC-643-2-RECONSTITUTE` `subject to`, `CC-644-2-CONTINUE` and `CC-644-2-VERDICT` `deemed`), all documented in `docs/rules-blocks.json` notes and independently confirmed to be false positives (concessive precondition on `642(1)`; shared-subsection sibling edges on `643(2)` and `644(2)`).
- `python3 tools/accounting.py --rules results/cc-jury-challenges-replacement-rules.json --xml src-data/laws-lois-xml/fra/lois/C-46.xml`: **PASSED** (`accounting: 37 rules, 0 unaccounted items`).
- `comparators`, `boundary`, `properties`: **not-applicable** (prose slice; 0 typed formulas, 0 amounts).

## Defect Counts by Field and Class

25 of 37 rules passed on all 8 fields; 12 rules had 16 non-`ok` verdicts (`280 ok`, `5 wrong`, `2 missing`, `9 contestable`):

| Field | `ok` | `wrong` | `missing` | `contestable` | Rules / Notes |
|---|---:|---:|---:|---:|---|
| `kind` | 36 | 1 | 0 | 0 | `wrong`: `CC-640-1` (bundles `duty` + conditional `prohibition`, Patterns 43 & 93). |
| `actor` | 34 | 0 | 0 | 3 | `contestable`: `CC-638-1-a-MISNOMER`, `CC-640-1`, `CC-643-3`. |
| `statement` | 32 | 2 | 0 | 3 | `wrong`: `CC-638-1` (quantifier shift), `CC-644-1.1` (unnoted EN/FR divergence). `contestable`: `CC-640-1`, `CC-642-3`, `CC-642.1-1`. |
| `conditions` | 35 | 0 | 1 | 1 | `missing`: `CC-640-1` (omits `"if the judge is satisfied that it is true"`). `contestable`: `CC-643-3`. |
| `amounts` | 37 | 0 | 0 | 0 | — (prose rules keep thresholds in text per `docs/rule-shape.md`). |
| `formula` | 37 | 0 | 0 | 0 | — |
| `overrides` | 33 | 2 | 0 | 2 | `wrong`: `CC-641-1-SWEAR`, `CC-644-2` (`targetEncoded: false` prose targets for encoded provisions). `contestable`: `CC-642-1`, `CC-643-2-RECONSTITUTE-SWEAR`. |
| `defLinks` | 36 | 0 | 1 | 0 | `missing`: `CC-639-1` (unencoded C-46 s. 2 term `"writing"` / `"écrit"`, Pattern 18). |
| **Total** | **280** | **5** | **2** | **9** | **16 non-`ok` out of 296 fields** |

## Key Findings

### 1. Wrong & Missing Fields (7)

1. **`CC-638-1.statement` (`wrong` — quantifier shift):**
   EN `"A prosecutor or an accused is entitled to any number of challenges on the ground that"` (FR `"Un poursuivant ou un accusé a droit à n’importe quel nombre de récusations"`) grants an unlimited total number of challenges across prospective jurors, whereas `statement` rewrites this as `"may challenge a juror any number of times"`, narrowing the quantifier to repeated challenges of a single juror.
2. **`CC-640-1.kind` (`wrong`), `CC-640-1.conditions` (`missing`), plus `actor` & `statement` (`contestable`) — Patterns 33, 35, 43, 93:**
   Section 640(1) contains two distinct norms: a mandatory `duty` on `"the judge"` (`"the judge shall determine whether the alleged ground is true or not"`) triggered by any s. 638 challenge, and a conditional `prohibition` (`"the juror shall not be sworn"` / `"le juré n’est pas assermenté"`) triggered only `"if the judge is satisfied that it is true"` (`"s’il est convaincu que le motif est fondé"`). Encoding both as one `duty` rule omits the satisfaction condition from `conditions` (which cannot be added without corrupting the determination duty) and attributes passive non-swearing (`clerk of the court` under s. 631(4)) to `"the judge"`.
3. **`CC-644-1.1.statement` (`wrong` — silent single-language encoding of EN/FR divergence, Patterns 25, 44, 74, 105):**
   `statement` encodes EN `"by drawing a name from a panel of persons who were summoned to act as jurors and who are available at the court at the time of replacing the juror"` without recording FR `"qu’il choisit parmi les personnes dont le nom figure au tableau et qui sont présentes au tribunal"` (direct judicial selection/choice vs. drawing a name, plus anaphoric `"Il peut le remplacer"` tie to s. 644(1)) or the *R. v. Daoust* resolution.
4. **`CC-639-1.defLinks` (`missing` — definition-closure gap, Pattern 18):**
   `"put the challenge in writing"` (`"la présente par écrit"`) uses Criminal Code s. 2 defined term `"writing"` (`"écrit"`), which is neither encoded/linked from `dependsOn` (`pilot-cc`, `cc-appeals-supreme-court`) nor named as a gap in `statement`.
5. **`CC-641-1-SWEAR.overrides` & `CC-644-2.overrides` (`wrong` — `docs/rule-shape.md` target encoding):**
   Both encode inline `"unless..."` clauses qualifying provisions already encoded in-slice (`641(1)` and `644(2)`) using prose targets (`"duty to swear the recalled stand-by person"`, `"deemed constitution and continuation of the jury trial under subsection (2)"`) with `targetEncoded: false`, contrary to `docs/rule-shape.md` and `CC-638-1-a-MISNOMER` (`target: "638(1)(a)"`, `targetEncoded: true`). Both exceptions also already sit in `conditions`.

### 2. Contestable Fields & Escalations (9)

1. **`CC-643-2-RECONSTITUTE-SWEAR.overrides` (`contestable` — Pattern 80 / thematic class wiring):**
   Uses a single `subjectTo` edge (`target: "Part XX challenge, excusal and stand-by provisions"`, `targetEncoded: false`) even though challenges (`ss. 638–640`) and stand-bys (`s. 641`) are encoded in this slice alongside out-of-slice `ss. 629–630, 632, 633, 635`.
2. **`CC-642.1-1.statement` (`contestable` — Pattern 74 bilingual timing nuance):**
   Silently encodes EN `"at the commencement of the presentation of the evidence on the merits"` without noting FR `"le jour où débute la présentation de la preuve sur le fond"` (shared meaning under *Daoust* and `s. 643(1)` converges on EN).
3. **`CC-642-3.statement` (`contestable`):**
   Uses obsolete pre-1992 terminology `"standing aside"` instead of EN `"directing them to stand by"` (`"leur mise à l’écart"`).
4. **`CC-643-3.actor` & `CC-643-3.conditions` (`contestable`):**
   `actor: "the court"` does not appear in s. 643(3) (`"the Act"` fits a statutory validity saving), and `conditions: []` omits the nominalized precondition `"Failure to comply with the directions of this section or section 631, 635 or 641"`.
5. **`CC-642-1.overrides` (`contestable`):**
   Omitting a `notwithstanding` edge for `"notwithstanding that the relevant provisions of this Part have been complied with"` is correct (concessive precondition), but `"whether qualified jurors or not"` substantively carves out external `s. 626(1)` at summoning without an external `exception` edge.
6. **`CC-638-1-a-MISNOMER.actor` (`contestable`):**
   `"no misnomer or misdescription is a ground of challenge"` bars reliance by the parties while turning on what `"appears to the court"`.

## Disagreements with Prior Runs

- Both prior OpenAI Codex runs — `second-reading-2026-12-17` (30-rule draft, GPT-6 Luna) and `steward-corrective-reread` (final 37-rule version, GPT-6) — marked all reviewed rules and fields clean (`30/30` and `37/37` rules / `259/259` fields).
- This cross-family run disagrees on the **12 rules (7 `wrong`/`missing`, 9 `contestable` fields)** detailed above, notably:
  - `CC-638-1.statement` (`wrong` vs. `ok`);
  - `CC-640-1.kind`, `conditions`, `actor`, `statement` (`wrong`/`missing`/`contestable` vs. `ok`);
  - `CC-639-1.defLinks` (`missing` s. 2 `"writing"`/`"écrit"` gap vs. `ok` — `second-reading-2026-12-17` asserted no definition links were required, and `steward-corrective-reread` accepted the 24 added links for `CC-2-PROSECUTOR` and `CC-2-PERSON` without flagging `"writing"`);
  - `CC-641-1-SWEAR.overrides` and `CC-644-2.overrides` (`wrong` `targetEncoded: false` for in-slice provisions vs. `ok`);
  - `CC-644-1.1.statement` (`wrong` silent EN-only encoding of EN/FR choice-vs-draw divergence vs. `ok` — `steward-corrective-reread` noted the FR wording in its prose summary table yet passed all 259 fields clean);
  - `CC-642.1-1.statement`, `CC-642-3.statement`, `CC-643-2-RECONSTITUTE-SWEAR.overrides`, `CC-643-3.actor`/`conditions`, `CC-642-1.overrides`, `CC-638-1-a-MISNOMER.actor` (`contestable` vs. `ok`).
- **Earlier runs' `notChecked` items covered:** Both prior runs checked French on the encoded rules and left external Part XX procedures, fact-specific discretion/impartiality/qualification, and trial outcomes unchecked; those external case-law and out-of-closure provisions remain outside this run's statutory packet too.

## Not Checked

- `French version` *(listed to preserve the fixed 5-item menu; French WAS checked across all 37 encoded rules — 33 agree, 4 bilingual nuances/divergences recorded across `CC-644-1.1`, `CC-642.1-1`, `CC-640-2`, `CC-644-2`)*
- `case law` *(outside the statutory packet by design)*
- `guidance divergence` *(none consulted; Criminal Code has no CRA-folio equivalent)*
- `provisions outside the closure` *(Criminal Code s. 530, ss. 626–635 in `cc-jury-qualifications-empanelling`, Form 41, and external provincial/federal statutes)*
- `versions after the pinned date` *(pinned to `lims:pit-date` `2026-07-18`, `lims:current-date` `2026-07-21`, commit `855cdfc65207a6906c414e09a77d7f93267c5356`)*
