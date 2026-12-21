# Verification Summary: `cc-appeals-indictable-powers`

- **Block:** `cc-appeals-indictable-powers` (*Indictable offence appeals: court powers*, Criminal Code Part XXI, ss. 686–690; ss. 686(1)(e) and 690 repealed)
- **Claim issue:** #1379 (parent split claim #1218)
- **Statement hash:** `stmt-e0f39e28` (recorded in `docs/rules-blocks.json` notes and `tools/rules_cc-appeals-indictable-powers.py`; the block brief at `https://law.nshipyard.com/b/cc-appeals-indictable-powers/agent.txt` prints `stmt-f1fc2984`)
- **Layer:** `cross-family-judge` (Layer 4; `docs/rules-blocks.json` on `upstream/main` records the drafter's model family as `Anthropic Claude (claude-opus-5-5)` in `verifications[0].who` and `notes`, and this run is `Google Gemini`)
- **Model family and version:** Google Gemini (`Gemini 4 Hydrogen High` runner; hard statutory calls, borderline rule kinds, and independent second reading escalated to an isolated `Gemini Pro Orchestrator Neon` advisor subagent)
- **Same family as drafter?** No (drafter: `Anthropic Claude (claude-opus-5-5)`; judge: `Google Gemini`)
- **Date:** 2026-12-21
- **Source version:** Criminal Code (`C-46`), Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; English (`eng/acts/C-46.xml`, SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`) and French (`fra/lois/C-46.xml`, SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`), `lims:pit-date` `2026-07-18`, `lims:current-date` `2026-07-21`.
- **Applicable interval:** Part XXI `ss. 686–689` are in force at pinned `lims:pit-date` `2026-07-18` / `lims:current-date` `2026-07-21` (`lims:inforce-start-date`: s. 686 `2015-02-26`, last amended `2019-09-19`; s. 687 `2003-01-01`; s. 688 `2003-01-01`, last amended `2023-01-14`; s. 689 `2005-11-25`), open-ended at the pinned date. Section `686(1)(e)` (`[Repealed, 1991, c. 43, s. 9]`) and s. `690` (`[Repealed, 2002, c. 13, s. 70]`) are repealed placeholders and properly omitted. Neither `NifProvs` nor `RelatedProvisions` in EN or FR `C-46.xml` amends ss. 686–690.
- **Steering / jurisdiction note:** Federal (Canada) Criminal Code Part XXI. No intersection with CBCA, provincial Securities Acts, ITA, ETA, or BIA arises in ss. 686–690.

## Scope

- **Rules judged:** All 48 rules (`CC-686-1-a-i` through `CC-689-2`) in [cc-appeals-indictable-powers-rules.json](../../results/cc-appeals-indictable-powers-rules.json), judged field-by-field in both English and French against `C-46.xml` while blind to prior verification reasoning.
- **Fields judged:** 384 of 384 fields (48 rules × 8 fields: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`).
- **Raw verdicts artifact:** [google-gemini-4-hydrogen-high-2026-12-21.json](google-gemini-4-hydrogen-high-2026-12-21.json)

## Mechanical Layers Pre-Pass (Layers 0–2)

- `python3 tools/check_golden.py --committed-only`: **PASSED** (`GOLDEN CHECK PASSED (committed-only): every committed-file golden expectation reproduced (0 fault(s) moved to the table class, listed above)`).
- `python3 tools/check_counts.py`: **PASSED** (`COUNTS CHECK PASSED: counts.json agrees with every recountable CSV`).
- `python3 tools/rules_cc-appeals-indictable-powers.py`: **PASSED** (`C-46 cc-appeals-indictable-powers: 48 rules, 37 override edges (29 encoded, 8 unencoded), 101 definition links, 0 typed formulas, rendered CcAppealsIndictablePowers.lean`; `all quote, override-words, section, defLink, amount, formula and golden-value checks pass`).
- `"$LEANLAWBAR_LAKE_SHIM" env lean CaLaw/Rules/CcAppealsIndictablePowers.lean`: **PASSED** (`Command exited with code 0`; `0` occurrences of `sorry` or `native_decide` in `CaLaw/` or `Rules/`).
- `python3 tools/accounting.py --rules results/cc-appeals-indictable-powers-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml`: `accounting: 48 rules, 1 unaccounted items` (`CC-686-5.2-ELECT [overrides/T1] trigger 'deemed'`), confirmed to be a shared-subsection false positive covered by `CC-686-5.2-DEEM` and already documented in `docs/rules-blocks.json` notes.
- `python3 tools/comparators.py --rules results/cc-appeals-indictable-powers-rules.json --xml-en src-data/laws-lois-xml/eng/acts/C-46.xml --xml-fr src-data/laws-lois-xml/fra/lois/C-46.xml`: **not-applicable** (`comparator accounting: 0 formula rules, 0 unaccounted items`; prose slice).
- `boundary`, `properties`: **not-applicable** (prose slice; 0 typed formulas).

## Defect Counts by Field and Class

33 of 48 rules passed on all 8 fields; 15 rules had 32 non-`ok` verdicts (`352 ok`, `13 wrong`, `2 missing`, `17 contestable`):

| Field | `ok` | `wrong` | `missing` | `contestable` | Rules / Notes |
|---|---:|---:|---:|---:|---|
| `kind` | 35 | 3 | 0 | 10 | `wrong`: `CC-688-2-a`, `CC-688-2-b`, `CC-688-2-c` (`exemption` on entitlement denial). `contestable`: `CC-686-5-a`..`d`, `CC-686-5.01-a`..`d` (`definition` vs. `duty`), `CC-689-1-a`, `CC-689-1-b` (`definition` vs. `applicationGate`). |
| `actor` | 48 | 0 | 0 | 0 | — |
| `statement` | 47 | 0 | 0 | 1 | `contestable`: `CC-686-5.1-a` (unnoted EN/FR divergences). |
| `conditions` | 43 | 0 | 2 | 3 | `missing`: `CC-686-8`, `CC-689-2`. `contestable`: `CC-686-1-b-iii`, `CC-686-1-d`, `CC-687-1-a`. |
| `amounts` | 48 | 0 | 0 | 0 | — |
| `formula` | 48 | 0 | 0 | 0 | — |
| `overrides` | 47 | 0 | 0 | 1 | `contestable`: `CC-688-4` (missing `notwithstanding` edge; `686(4)(b)(ii)` appellant/respondent tension). |
| `defLinks` | 36 | 10 | 0 | 2 | `wrong`: 14 surplus links across 10 rules (Error Pattern 20). `contestable`: `CC-686-5.1-b`, `CC-686-5.1-c` (omitted chapeau `CC-673-1A`). |
| **Total** | **352** | **13** | **2** | **17** | **32 non-`ok` out of 384 fields** |

## Key Findings

### 1. Wrong & Missing Fields (15)

1. **Surplus `defLinks` from multi-paragraph `quote`s — Error Pattern 20 (`wrong`, 10 rules / 14 links):**
   Because multi-paragraph `quote` fields include preceding sibling subparagraphs/paragraphs, defined terms from adjacent provisions leaked into rules whose own chapeau and paragraph/subparagraph never use them:
   - `CC-686-1-a-iii`: surplus `CC-673-1E` (`trial court`, from `(a)(ii)`).
   - `CC-686-1-b-i`: surplus `CC-673-1E` (`trial court`, from `(a)(ii)`).
   - `CC-686-1-b-ii`: surplus `CC-673-1B` (`indictment`, from `(b)(i)`) and indirect `CC-673-1E` (`trial court`, from `(a)(ii)`).
   - `CC-686-1-b-iii`: surplus `CC-673-1B` (`indictment`, from `(b)(i)`).
   - `CC-686-1-b-iv`: surplus `CC-673-1B` (`indictment`, from `(b)(i)`).
   - `CC-686-1-c`: surplus `CC-673-1B` (`indictment`, from `(b)(i)`).
   - `CC-686-1-d`: surplus `CC-673-1B` (`indictment`, from `(b)(i)`) and `CC-673-1D` (`sentence`, from `(1)(c)`).
   - `CC-686-5-c`: surplus `CC-2-PROVINCIAL-COURT-JUDGE` (from `(5)(b)`).
   - `CC-686-5-d`: surplus `CC-673-1B` (`indictment`, from `(5)(c)`).
   - `CC-686-5.01-d`: surplus `CC-673-1B` (`indictment`, from `(5.01)(c)`; `(d)` uses `"indictable offence"` / `"acte criminel"`).
2. **`CC-688-2-a`, `CC-688-2-b`, `CC-688-2-c` `kind: "exemption"` (`wrong`, 3 rules):**
   Under `docs/rule-shape.md` (`"a class is taken out of a charge or a duty"`) and Error Pattern 110, denying an attendance entitlement (`"is not entitled to be present"` / `"n’a pas le droit d’être présent"`) does not relieve anyone of a charge or duty. Worse, `(b)` and `(c)` have `overrides: []` because `s. 688(1)` covers only the hearing of the appeal, leaving them as `exemption` rules with nothing they exempt from (`prohibition` fits uniformly, or `applicationGate` on `(a)` + `prohibition` on `(b)`/`(c)`).
3. **`CC-689-2.conditions` (`missing`):**
   Omits the explicit statutory extent limit `"within the limits prescribed by the provision under which the order was made by the trial court"` (`"dans les limites prescrites par la disposition..."`), leaving it only in `statement` (contrast `CC-687-1-a.conditions[1]`).
4. **`CC-686-8.conditions` (`missing`):**
   Omits the substantive statutory threshold/limit `"that justice requires"` (`"que la justice exige"`).

### 2. Contestable Fields & Escalations (17)

1. **Passive mandatory mode-of-trial & suspension rules (`CC-686-5-a`..`d`, `CC-686-5.01-a`..`d`, `CC-689-1-a`..`b`, `kind: "contestable"`):**
   - `s. 686(5)(c)` / `(5.01)(c)` use express obligation (`"shall be commenced"` / `"doit commencer"`) and `s. 686(5)(a),(b),(d)` / `(5.01)(a),(b),(d)` mandate trial mode (`"shall be held"` / `"s’instruit"`), yet are encoded as `definition` (`actor: "the Act"`) without a Marked Gaps #3 kind-strain note and flatten `"shall"`/`"doit"` to `"is"` in `statement`.
   - `s. 689(1)(a)`–`(b)` suspend `"the operation of the order"` made under ss. 738, 739, 164.2(1), and 462.37(1)/(2.01), fitting `applicationGate` (`docs/rule-shape.md`: `"fixes when another rule applies"`) at least as well as unmarked `definition`.
2. **`CC-686-5.1-a.statement` (`contestable` — unnoted *R. v. Daoust* divergence):**
   Silently follows EN `"before a judge without a jury or a provincial court judge"` and `"is to be held"` without noting that FR says `"par un juge sans jury ou un juge"` (omitting `"de la cour provinciale"`) and `"ordonne de subir"` (omitting notice-of-appeal jury requests).
3. **`CC-686-5.1-b.defLinks` and `CC-686-5.1-c.defLinks` (`contestable`):**
   Both carry the `s. 686(5.1)` chapeau's `Subject to subsection (5.2)` override edge while omitting `CC-673-1A` (`court of appeal`) and the chapeau text from `quote`/`conditions`.
4. **Condition completeness calls (`CC-686-1-b-iii`, `CC-686-1-d`, `CC-687-1-a`, `conditions: "contestable"`):**
   - `CC-686-1-b-iii` leaves its `(a)(ii)` error-of-law premise only in `overrides` and `statement`.
   - `CC-686-1-d` carries the broad `686(1)` chapeau (`conviction or unfit/NCRMD`) even though `(1)(d)` presupposes a conviction to set aside (`"may set aside a conviction"`).
   - `CC-687-1-a` omits `"unless the sentence is one fixed by law"` (kept only on `CC-687-1`).
5. **`CC-688-4.overrides` (`contestable`):**
   Omits a `notwithstanding` edge for `"notwithstanding that the appellant is not present"` (unlike `CC-686-1-b-iv` and `CC-686-7`), and its `686(4)(b)(ii)` edge flags the appellant-vs-respondent tension on Crown acquittal appeals.

## Disagreements with Prior Runs

- **New findings missed by both `second-reading-2026-12-17` (Anthropic Claude) and `openai-codex-gpt-6-luna-2026-12-16` (OpenAI Codex):**
  - 14 surplus `defLinks` across 10 rules (`CC-686-1-a-iii`, `1-b-i`..`iv`, `1-c`, `1-d`, `5-c`, `5-d`, `5.01-d`, Error Pattern 20);
  - `kind: "exemption"` `wrong` on `CC-688-2-a`, `CC-688-2-b`, `CC-688-2-c` (accepted by both prior runs after `(b)`/`(c)`'s edges to `688(1)` were removed);
  - `missing` extent/threshold conditions on `CC-689-2.conditions` and `CC-686-8.conditions`;
  - `contestable` unnoted *Daoust* divergence on `CC-686-5.1-a.statement` (second reading mentioned FR in prose summary only; Codex passed `686(5.1)` clean);
  - `contestable` calls on `CC-689-1-a`/`b` `kind`, `CC-686-5.1-b`/`c` `defLinks`, `CC-686-1-b-iii`/`1-d`/`687-1-a` `conditions`, and `CC-688-4` `overrides`.
- **Direct disagreements with OpenAI Codex (`openai-codex-gpt-6-luna-2026-12-16`):**
  1. **`CC-686-4-b-ii.statement`, `CC-686-5.01-b.statement`, `CC-686-5.01-d.statement`:** Codex judged all three `wrong` under Error Pattern 95 (`"duplicated reviewer commentary"`). This run judges all three **`ok`**, distinguishing Pattern 95's internal workflow tags (`"Prose conditions marked debt"`, `"named gap"`) from substantive *R. v. Daoust* bilingual scope notes expressly required in `statement` and `conditions` under Patterns 25, 74, and 76 (and consistent with `CC-4-5` and `CC-6-3` in `cc-foundations-general`).
  2. **`CC-686-5.01-a`..`d.conditions` (FR `"S’agissant de procédures criminelles au Nunavut"`):** Codex marked all four `contestable`. This run agrees with `second-reading-2026-12-17` that they are **`ok`**, because EN already limits `686(5.01)` to Part XIX criminal proceedings where the Court of Appeal of Nunavut orders a new trial under Part XXI.
- **Earlier runs' `notChecked` items covered:** None — both prior runs checked the French version and left the same four items unchecked.

## Not Checked

- `French version` *(listed to preserve the fixed menu; French was checked across all 48 rules)*
- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`

*(Note: `French version` WAS checked across all 48 rules.)*
