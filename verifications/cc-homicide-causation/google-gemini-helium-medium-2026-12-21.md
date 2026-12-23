# cc-homicide-causation: second-reading verification (Google Gemini, 2026-12-21)

- **Block:** `cc-homicide-causation` (`Homicide and causation`, Criminal Code `C-46`)
- **Layer:** `second-reading` (same model family as drafter `Google Gemini 4 Hydrogen High` recorded in `docs/rules-blocks.json` on `main`; therefore NOT filed as `cross-family-judge`)
- **Agent / Model:** independent lawyer agent, Google Gemini (`Gemini Helium (Medium)`)
- **Date:** 2026-12-21
- **Source version:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; EN `src-data/laws-lois-xml/eng/acts/C-46.xml` (sha256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`); FR `src-data/laws-lois-xml/fra/lois/C-46.xml` (sha256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`); `lims:pit-date` `2026-07-18`, `lims:current-date` `2026-07-21`
- **Statement hash:** `stmt-fc509f1b` (in `docs/rules-blocks.json` on `main`; brief `agent.txt` lists `stmt-704d9622`)
- **Scope:** 19 of 19 rules, 152 of 152 fields (`kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`), EN+FR bilingual pass on all 19 rules
- **Raw verdicts:** [`google-gemini-helium-medium-2026-12-21.json`](google-gemini-helium-medium-2026-12-21.json)

## Mechanical checks

- `python3 tools/check_golden.py --committed-only`: PASS (`GOLDEN CHECK PASSED (committed-only)`)
- `python3 tools/check_counts.py`: PASS (`COUNTS CHECK PASSED`)
- `python3 tools/rules_cc-homicide-causation.py`: PASS (`19 rules, 10 override edges (6 encoded, 4 unencoded), 31 definition links, 14 lifted conditions (40 cond cases + coverage theorem)`)
- `python3 tools/accounting.py --rules results/cc-homicide-causation-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml`: PASS (`19 rules, 0 unaccounted items`)
- `python3 tools/comparators.py --rules results/cc-homicide-causation-rules.json --xml-en src-data/laws-lois-xml/eng/acts/C-46.xml --xml-fr src-data/laws-lois-xml/fra/lois/C-46.xml`: PASS (`0 formula rules, 0 unaccounted items`)
- `lake env lean CaLaw/Rules/HomicideCausation.lean`: PASS (exit 0)
- `grep sorry / native_decide` in `CaLaw/` and `Rules/`: none found
- `comparators`, `boundary`, `properties`: `not-applicable` (0 typed formulas)

## Result

| Class | Fields |
|---|---|
| `ok` | 150 |
| `wrong` | 0 |
| `missing` | 0 |
| `contestable` | 2 |

Rules right on all 8 fields: **18 of 19**. Bilingual pass (19/19): **18 agree**, **1 diverge-escalate** (`CC-222-6`).

### Defects by field and class

- `statement`: 1 `contestable` (`CC-222-6`)
- `conditions`: 1 `contestable` (`CC-222-6`)
- All other fields (`kind`, `actor`, `amounts`, `formula`, `overrides`, `defLinks`): 0 wrong, 0 missing, 0 contestable

### Contestable point / bilingual escalation

- **`CC-222-6.statement` & `CC-222-6.conditions`** (*R. v. Daoust*): EN reads `"by false evidence"` (broader: fabricated evidence generally), whereas FR reads `"par de faux témoignages"` (narrower: false testimony only). Under *Daoust* Step 1, FR is the narrower shared meaning unless Step 2 context supports EN breadth; provisionally encoding EN keeps the conflict unresolved pending Layer 6 adjudication.

## Disagreements with prior runs

Prior runs were not read until after this run's blind verdicts were completed.

1. **`CC-227-4.overrides`**: `openai-codex-2026-12-12` marked `contestable` (`subjectTo` vs `exception`). This run judged `ok` because `docs/rule-shape.md` maps `"does not apply"` directly to `exception` edges and cites `DIV-83-2.2` as an `applicationGate` using an `exception` edge.
2. **`CC-222-1.defLinks`**: `anthropic-claude-fable-5-2-2026-12-13` marked `contestable` (causation rules `CC-224`/`225`/`226` not linked). This run judged `ok` because `defLinks` links defined noun terms (`human being` -> `CC-223-1`).
3. **`CC-222-6.kind`**: `anthropic-claude-fable-5-2-2026-12-13` marked `contestable` (`definition` vs `exemption` consistency with `s. 228`). This run judged `ok` because `s. 222(6)` expressly uses `"within the meaning of this Act"` / `"au sens de la présente loi"`.
4. **`CC-227-2.actor`**: `anthropic-claude-fable-5-2-2026-12-13` marked `contestable` (`"a person aiding..."` narrows `"for the purpose of aiding"`). This run judged `ok` as a shorthand label paired with accurate `statement`/`conditions`.
5. **`CC-228.overrides`**: `anthropic-claude-fable-5-2-2026-12-13` marked `contestable` (self-edge targeting `"228"`). This run judged `ok` because the shared proviso carries both the internal carve-out and the saving edge to `222(5)`, documented on the first edge per `docs/rule-shape.md`.

All three runs agree on `CC-222-6.statement` and `CC-222-6.conditions`.

## Not checked

- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`

(`French version` was checked for all 19 rules.)

## Steering note

No direct intersection with the CBCA or provincial Securities Acts was identified in Criminal Code Part VIII (ss. 222–228).

## Bottom line

Mechanical checks and the slice kernel check pass. 150 of 152 fields are `ok`, 0 `wrong`, 0 `missing`, and 2 `contestable` (`CC-222-6.statement` and `CC-222-6.conditions`, *R. v. Daoust* bilingual divergence pending Layer 6 adjudication). No rules were edited by this verification-only run.
