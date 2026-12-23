# Cross-family verification: `cc-trafficking-stolen-property`

- **Block:** `cc-trafficking-stolen-property` (`Trafficking in stolen property`, Criminal Code `C-46`, Part IX, ss. 355.1–355.5, 357, 358; supplemental split approved on #976)
- **Layer:** `cross-family-judge` (drafter family on `main`: `Grok Bot`, recorded in `docs/rules-blocks.json` `notes` and `verifications[1].found`)
- **Judge of record:** Google Gemini (Gemini Helium Medium)
- **Same family as drafter?** No
- **Date:** 2026-12-21
- **Statement hash:** `stmt-6f9f8b01` (per `docs/rules-blocks.json` on `main`; note: `https://law.nshipyard.com/b/cc-trafficking-stolen-property/agent.txt` lists `stmt-6ac286f6`)
- **Source version:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`, `C-46` EN/FR PIT `2026-07-18` (`current-date` `2026-07-21`, consolidation `2026-07-22`)
- **Source digests:**
  - EN `src-data/laws-lois-xml/eng/acts/C-46.xml`: `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`
  - FR `src-data/laws-lois-xml/fra/lois/C-46.xml`: `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`
  - Rules export `results/cc-trafficking-stolen-property-rules.json`: `7a69b102427b3f8a654095017324b9ad5b46b7820418c15eadd8c6e966cb9fde`
  - Golden export `results/cc-trafficking-stolen-property-golden.json`: `0db5f7ac06cbbf2c0afcb1f8ee1b08d875a3f17c1d9b9b8516acffca1e36117f`
- **Raw verdicts:** `verifications/cc-trafficking-stolen-property/google-gemini-2026-12-21.json`

## Applicability preflight

- `ss. 355.1–355.5`: in force `[2011-04-29, open as of PIT 2026-07-18)` (`2010, c. 14, s. 6`).
- `s. 357`: in force `[2019-09-19, open as of PIT 2026-07-18)` (amended by `2019, c. 25, s. 132`, enacted `2019-06-21`).
- `s. 358`: in force `[2003-01-01, open as of PIT 2026-07-18)` (`R.S., 1985, c. C-46, s. 358; R.S., 1985, c. 27 (1st Supp.), s. 50`).
- `RelatedOrNotInForce` hits for `355.1–355.5`, `357`, `358`: `0` in EN, `0` in FR.

## Mechanical checks (Layers 0–2)

- Block checker (`tools/rules_cc-trafficking-stolen-property.py`): `9 rules, 0 override edges (0 encoded, 0 unencoded), 14 definition links, rendered CcTraffickingStolenProperty.lean; all quote, override-words, section, and defLink checks pass`
- `tools/accounting.py`: `accounting: 9 rules, 0 unaccounted items`
- `tools/comparators.py`: `comparator accounting: 0 formula rules, 0 unaccounted items` (prose-only block; `comparators`/`boundary`/`properties` are `not-applicable`)
- `tools/check_golden.py --committed-only`: `GOLDEN CHECK PASSED (committed-only)`
- `tools/check_counts.py`: `COUNTS CHECK PASSED`
- `lake env lean CaLaw/Rules/CcTraffickingStolenProperty.lean`: exit `0`
- `lake build CaLaw`: `Build completed successfully (278 jobs)`
- `sorry`/`native_decide` grep across `CaLaw/` and `Rules/`: clean (0 matches)

## Scope & aggregate counts

- **Rules judged:** 9 (`CC-355.1`, `CC-355.2`, `CC-355.3`, `CC-355.4`, `CC-355.5-A`, `CC-355.5-B`, `CC-357-OFF`, `CC-357-PEN`, `CC-358`)
- **Fields judged:** 72 (9 rules × 8 fields)
- **Verdicts:** 71 `ok`, 0 `wrong`, 0 `missing`, 1 `contestable`

## Findings

- **`CC-355.1` (`conditions` — `contestable`, pattern 36):** Anchored to `"For the purposes of sections 355.2 and 355.4, traffic means to sell, give, transfer, transport, export from Canada, import into Canada, send, deliver or deal with in any other way, or to offer to do any of those acts."` (FR: `"Pour l’application des articles 355.2 et 355.4..."`). The scope clause is recorded in `statement` and `quote`, while `conditions` is `[]`, unlike sibling definition rule `CC-358` in the same block (which puts `"For the purposes of sections 342 and 354 and paragraph 356(1)(b)."` in `conditions[0]`). Either record the scope limit in `conditions[0]` for parity with `CC-358` and pattern 36, or confirm pure lexical definitions carry `conditions: []`.

## Gap calls

- `CC-355.5-B` branch `(ii)` and `CC-357-PEN` branch `(b)`: general maximum summary conviction penalty resides in `s. 787(1)` (outside this block's closure).
- `CC-357-OFF`: predicate offences (`theft`, `s. 342`, `s. 354`) and any implied *mens rea* doctrine live outside this block's closure.
- `CC-358`: target offence provisions (`ss. 342`, `354`, `para. 356(1)(b)`) live outside this block's closure.

## Disagreements with prior runs

- Blindly reviewed prior to reading `verifications/cc-trafficking-stolen-property/grok-bot-bilingual-reading.md`.
- **`CC-355.1` (`conditions`):** This run records `contestable`; prior `second-reading` (`Grok Bot`) and `cross-family-judge` (`OpenAI Codex GPT-6`, PR #1827 review) recorded `ok` / passing.
- Agree with both prior runs on the remaining 71 fields, including the post-correction `CC-358` `conditions` (no unstated proceeding gate) and the `$5,000` boundary partition between `CC-355.5-A` and `CC-355.5-B`. (Note: `$5,000` is carried in `statement`/`conditions` rather than `amounts`, matching `docs/rule-shape.md` for prose rules and sibling block `cc-theft-robbery`.)

## Not checked

- case law
- guidance divergence
- provisions outside the closure
- versions after the pinned date

(`French version` WAS checked against `src-data/laws-lois-xml/fra/lois/C-46.xml` across all 9 rules.)

## Bottom line

All 9 rules pass mechanical Layers 0–2 and bilingual EN/FR verification with **0 `wrong`**, **0 `missing`**, and **1 `contestable`** consistency finding (`CC-355.1` `conditions` scope clause vs. `CC-358`). Verdicts only — no rule edits made.
