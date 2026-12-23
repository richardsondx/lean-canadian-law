# Independent lawyer-agent verification: `cc-summary-peace-bond-personal-injury`

- **Block:** `cc-summary-peace-bond-personal-injury` (`Summary personal injury and serious personal injury peace bonds`)
- **Act:** Criminal Code (C-46), Part XXVII, ss. 810.1 and 810.2
- **Layer:** `second-reading` (per `docs/judge-prompt.md`: `docs/rules-blocks.json` on `upstream/main` records `"holder": "richardsondx"` and a prior second-reading reader, but does not record the drafter's model family, so this run is filed as `second-reading` rather than `cross-family-judge`)
- **Agent role:** Independent lawyer agent (blind to prior raw verdicts during judging)
- **Model family and version:** Google Gemini (`google/gemini-helium-medium`)
- **Date:** 2026-12-21
- **Statement hash:** `stmt-0d539eb2` (claim issue `#1654`)
- **Source version:** Justice Canada C-46 EN/FR, commit `855cdfc65207a6906c414e09a77d7f93267c5356`, `lims:pit-date="2026-07-18"`, `inforce-start-date="2018-12-18"` (ss. 810.1 and 810.2 `inforce-start-date="2015-03-31"`)
  - EN `eng/acts/C-46.xml` SHA-256: `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`
  - FR `fra/lois/C-46.xml` SHA-256: `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`
- **Raw verdict file:** [`google-gemini-2026-12-21.json`](google-gemini-2026-12-21.json)

## Mechanical layers (Layers 0–2)

All deterministic checks passed on the unmodified block:

- `python3 tools/check_golden.py --committed-only`: `GOLDEN CHECK PASSED (committed-only)`
- `python3 tools/check_counts.py`: `COUNTS CHECK PASSED`
- `python3 tools/rules_cc-summary-peace-bond-personal-injury.py --check`: `C-46 cc-summary-peace-bond-personal-injury: 49 rules {'applicationGate': 2, 'duty': 13, 'permission': 4, 'power': 30}; 2 edges with 2 internal; 74 definition links; 86 prose conditions; 2 combination and 14 Lean golden checks; all bilingual designation, commencement, repeal, quote, override-words and section checks pass`
- `python3 tools/accounting.py --rules results/cc-summary-peace-bond-personal-injury-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml`: `accounting: 49 rules, 0 unaccounted items`
- `python3 tools/comparators.py --rules results/cc-summary-peace-bond-personal-injury-rules.json --xml-en src-data/laws-lois-xml/eng/acts/C-46.xml --xml-fr src-data/laws-lois-xml/fra/lois/C-46.xml`: `comparator accounting: 0 formula rules, 0 unaccounted items`
- `lake env lean CaLaw/Rules/CcSummaryPeaceBondPersonalInjury.lean`: exit 0 (clean)
- `lake build CaLaw`: `Build completed successfully (278 jobs).`
- `grep` for `sorry` / `native_decide` in `CaLaw/` and `Rules/`: clean (0 hits)

## Scope and verdict totals

- **Rules judged:** 49 (all rules in `results/cc-summary-peace-bond-personal-injury-rules.json`)
- **Fields judged:** 392 (`49 × 8`: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`)
- **Counts:** `386 ok`, `0 wrong`, `0 missing`, `6 contestable`

## Bilingual pass (EN/FR C-46.xml)

English and French texts of ss. 810.1, 810.2, 810(4)–(5), and 810.3(2) were compared side by side at the pinned consolidation. Versions agree on all operative rules, actors, durations (12 months / 2 years / 12 months committal), and all 24 predicate offence citations in s. 810.1(1). The minor phrasing difference in ss. 810.1(3.03)/810.2(5) (`"any ... or all of those things"` vs. `"ou l’un ou plusieurs de ces objets"`) carries the same shared meaning.

## Findings and escalations

No `wrong` or `missing` defects were found. Six `contestable` points (two clusters) are recorded with verbatim statutory anchors in [`google-gemini-2026-12-21.json`](google-gemini-2026-12-21.json):

1. **`statement` (`CC-810.1-5`, `CC-810.2-8`) — case-law statement outside XML text:** Both rules accurately encode the incorporation of ss. 810(4) and (5), but their `statement` fields also assert adult judicial interim release limits and cite *R. v. Penunsi*, 2019 SCC 39 (paras. 48, 65–67, 74–77), which is outside `C-46.xml` ss. 810.1(5) and 810.2(8). Under strict packet-only authority, this is escalated as contestable (case law not independently verified here).
2. **`conditions` (`CC-810.1-3.02-h`, `CC-810.1-3.02-i`, `CC-810.2-4.1-f`, `CC-810.2-4.1-g`) — statutory `if` triggers in `statement` only:** Unlike `CC-810.1-3.02-d` and `CC-810.2-4.1-b` (which place `"The Attorney General requests electronic monitoring."` in structured `conditions`), these four bodily-substance sampling rules carry only the two parent chapeau conditions in `conditions`, leaving their statutory `"if ..."` clauses (reasonable grounds of breach for demand sampling; abstinence condition prerequisite for regular-interval Form 51 sampling) in `statement` only.

## Gap calls

External dependencies documented in `gapCalls` (outside this block's `dependsOn`):
- 24 predicate offence provisions in s. 810.1(1) (Parts V and VIII)
- s. 752 `"serious personal injury offence"` (encoded in `cc-dangerous-offenders` as `CC-752-SERIOUS`)
- YCJA ss. 14(2) and 42(2) youth justice court jurisdiction and sanctions
- Part XVI interim release provisions (incl. s. 499(3)), s. 795, and *R. v. Penunsi*, 2019 SCC 39
- Forms 23 and 51; bodily-substance regulations; provincial/territorial s. 810.3(2)(a)–(b) designations
- Definitions of firearm/weapon/explosive items (Criminal Code ss. 2 and 84(1))

## Disagreements with prior runs

Prior run in `docs/rules-blocks.json` (`steward-corrective-reread.md`, OpenAI Codex GPT-6 Steward reader, 2026-12-18) cleared all 49 rules after five initial finding groups and the interim-procedure clarification:

- On `CC-810.1-5` and `CC-810.2-8` (`statement`), the prior run cleared the *R. v. Penunsi* interim-procedure wording; this run marks it `contestable` because *Penunsi* is outside the pinned XML packet.
- On `CC-810.1-3.02-h/i` and `CC-810.2-4.1-f/g` (`conditions`), the prior run accepted placing the demand/service/abstinence triggers in `statement`; this run marks `conditions` as `contestable` for consistency with `CC-810.1-3.02-d` / `CC-810.2-4.1-b`.

## Not checked

From the fixed menu in `docs/lawyer-agent.md`:
- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`

(Bilingual EN/FR comparison of ss. 810.1, 810.2, 810(4)–(5), and 810.3(2) was performed directly against the pinned XML.)

## Notes

- No intersections with CBCA or provincial Securities Acts were observed in this Criminal Code peace-bond block.
- No rules, generated files, or prior verification artifacts were edited.
