# Independent verification run: `cc-preliminary-inquiry-conclusion`

- **Block:** `cc-preliminary-inquiry-conclusion` (`Preliminary inquiry conclusion`, Criminal Code `C-46`, Part XVIII §§ 548, 549, 550 and 551)
- **Statement hash:** `stmt-678232d9`
- **Role:** lawyer agent, independent verification run
- **Model family and version:** Google Gemini (Gemini Helium Medium)
- **Layer:** `second-reading` (`docs/rules-blocks.json` on `main` does not record the drafter's model family; per `docs/judge-prompt.md`, filed as `second-reading` rather than `cross-family-judge`)
- **Date:** `2026-12-21`
- **Source version:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; Criminal Code `C-46` EN/FR; `lims:pit-date` `2026-07-18`, `lims:current-date` `2026-07-21`, `lims:lastAmendedDate` `2026-07-18`; EN SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`; FR SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`
- **Rules file:** `results/cc-preliminary-inquiry-conclusion-rules.json` (SHA-256 `a9583b48fdbc4973051c432379101ede7ba617d05c279fcd527a17cc80c2b289`)
- **Raw verdicts JSON:** `verifications/cc-preliminary-inquiry-conclusion/google-gemini-2026-12-21.json` (SHA-256 `1fe5024a2265a4388fc925da0bee43e59e2fa24d4aa9950c47b1474094f892ef`)

## Applicability preflight

- **Checking date:** `2026-12-21`
- **Section in-force dates (EN/FR XML):**
  - s. 548: `2003-01-01` (last amended `2003-01-01`)
  - s. 549: `2004-06-01` (last amended `2019-09-19`)
  - s. 550: `2003-01-01` (s. 550(2) in force `2019-12-18`, 2019, c. 25, s. 248)
  - s. 551: `2019-12-18` (last amended `2019-12-18`, 2019, c. 25, s. 249)
- **Repeal placeholders:** None.
- **Definition closure:** All 16 `defLinks` references resolve to three landed s. 2 provider IDs (`CC-2-JUSTICE`, `CC-2-PROSECUTOR`, `CC-2-CLERK`).

## Mechanical layers (run before judging)

- `python3 tools/check_golden.py --committed-only`: `GOLDEN CHECK PASSED (committed-only): every committed-file golden expectation reproduced (0 fault(s) moved to the table class, listed above)`
- `python3 tools/check_counts.py`: `COUNTS CHECK PASSED: counts.json agrees with every recountable CSV`
- `python3 tools/rules_cc-preliminary-inquiry-conclusion.py`: `Wrote CaLaw/Rules/CcPreliminaryInquiryConclusion.lean (15 rules) and results/cc-preliminary-inquiry-conclusion-rules.json (top-level array of 15 rules)` (working tree diff empty; byte-identical)
- `"$LEANLAWBAR_LAKE_SHIM" env lean CaLaw/Rules/CcPreliminaryInquiryConclusion.lean`: exited 0
- `grep -rnw -E '\b(sorry|native_decide)\b' CaLaw/ Rules/`: no matches
- `python3 tools/accounting.py --rules results/cc-preliminary-inquiry-conclusion-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml`: `accounting: 15 rules, 0 unaccounted items`
- `python3 tools/comparators.py --rules results/cc-preliminary-inquiry-conclusion-rules.json --xml-en src-data/laws-lois-xml/eng/acts/C-46.xml --xml-fr src-data/laws-lois-xml/fra/lois/C-46.xml`: `comparator accounting: 0 formula rules, 0 unaccounted items`
- Boundary suite: `not-applicable` (prose rules only; no typed formulas).

## Scope and aggregate verdicts

- **Rules judged:** 15 of 15
- **Fields judged:** 120 of 120 (8 fields per rule)
- **Totals:** `109 ok`, `0 wrong`, `0 missing`, `11 contestable`

| Field | ok | wrong | missing | contestable |
| --- | ---: | ---: | ---: | ---: |
| `kind` | 14 | 0 | 0 | 1 |
| `actor` | 14 | 0 | 0 | 1 |
| `statement` | 10 | 0 | 0 | 5 |
| `conditions` | 12 | 0 | 0 | 3 |
| `amounts` | 15 | 0 | 0 | 0 |
| `formula` | 15 | 0 | 0 | 0 |
| `overrides` | 14 | 0 | 0 | 1 |
| `defLinks` | 15 | 0 | 0 | 0 |

## Contestable fields (anchored)

- `CC-548-2.1` / `statement`: embeds inline bilingual gloss `(French: la date à laquelle l'accusé devra comparaître pour connaître celle de son procès, without specifying appearance in the trial court)` inside the operative statement.
- `CC-548-3` / `statement`: appends bilingual review reservation commentary inside the operative statement (`"any defect apparent on the face of the information"` vs FR `"un vice de forme apparent à la face même de la dénonciation"`).
- `CC-548-3` / `conditions`: restates the bilingual review reservation inside a structured condition.
- `CC-548-3` / `overrides`: verbatim internal `unless` proviso targets a descriptive self-label (`"548(3) validity-saving rule for orders to stand trial"`) with `targetEncoded: false`.
- `CC-549-1.1` / `statement`: embeds inline bilingual gloss (`aucune preuve supplémentaire`) inside the operative statement.
- `CC-550-1` / `statement`: appends bilingual review reservation commentary inside the operative statement (`"material"` vs FR `"essentielle"`).
- `CC-550-1` / `conditions`: restates the bilingual review reservation inside a structured condition.
- `CC-550-2` / `kind`: passive clarification (`Clarification` / `Précision`) encoded as `permission`; contestable against `definition`.
- `CC-550-2` / `actor`: assigns `"the justice"` even though EN and FR are passive and actorless.
- `CC-550-4` / `conditions`: adds `"lawfully"` (not present in EN `"when required to do so by a justice"` or FR `"quand il en est requis par un juge de paix"`) and embeds the s. 550(1) reservation prose.
- `CC-551` / `statement`: embeds inline bilingual gloss (`visant le prévenu`) inside the operative statement.

## Bilingual escalations

1. **s. 548(2.1)** — EN specifies appearing `"in the trial court to have that date fixed"`; FR says `"comparaître pour connaître celle de son procès"` without specifying the trial court.
2. **s. 548(3)** — EN covers `"any defect apparent on the face"`; FR covers `"un vice de forme apparent à la face même"`. Under *R. v. Daoust*, the narrower shared meaning is a facial defect of form; non-form facial defects are escalated.
3. **s. 550(1)** (carried into s. 550(4)) — EN uses `"material"`; FR uses `"essentielle"`. Under *R. v. Daoust*, the narrower shared meaning requires essential evidence; material-but-not-essential evidence is escalated.

## Gap calls

- s. 2 definitions outside this block's three linked provider IDs: `court of criminal jurisdiction` (s. 549(1)), `recognizance` (ss. 550(1)–(3)), `prison` and `territorial division` (ss. 550(4)–(5)), `appearance notice`, `undertaking`, and `release order` (s. 551).
- Cross-referenced provisions and forms outside this block: s. 536.5 (s. 549(1.1)), s. 541 (s. 551), Form 24 (s. 550(4)), and Form 39 (s. 550(5)).

## Comparison with prior runs (performed after freezing blind JSON)

- **Steward corrective reread (2026-12-18):** Publishes no per-field verdicts, so field-level agreement cannot be computed. Agrees on overall disposition (0 `wrong`, 0 `missing`, material bilingual divergences properly reserved in ss. 548(3), 550(1), and 550(4)).
- **Grok Bot (2026-12-20):** Field-level comparison across 120 fields agrees on **118 of 120** fields (including all 11 of this run's `contestable` calls). Two disagreements, both on `CC-549-2-deem`:
  - `CC-549-2-deem` / `kind`: this run `ok` (per `docs/rule-shape.md`, deeming rules are ordinarily `definition`); Grok Bot `contestable`.
  - `CC-549-2-deem` / `overrides`: this run `ok` (per `docs/rule-shape.md`, deeming edges are never marked encoded); Grok Bot `contestable`.

## Not checked

- `French version`: checked for all four scoped sections (ss. 548–551) and three linked s. 2 definitions; listed here per fixed menu for transparency.
- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`

No rule, Lean slice, generated file, or prior verification artifact was modified by this run.
