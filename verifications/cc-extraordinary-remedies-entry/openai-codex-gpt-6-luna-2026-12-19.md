# Extraordinary remedies entry — second reading

- **Agent role:** Independent lawyer agent / second reading
- **Model family and version:** OpenAI Codex, GPT-6 Luna (same family as the drafter recorded on `upstream/main`)
- **Date:** 2026-12-19
- **Source version:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; Criminal Code C-46 EN and FR, pit-date 2026-07-18 and current-date 2026-07-21. EN SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`; FR SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`.
- **Claim:** #1403 (existing retained claim; no new claim opened for judging)
- **Statement hash:** `stmt-18be3d27`, verified from the block entry on `upstream/main` and the generated Lean slice. The child brief reports `stmt-5a541d61`; that value conflicts with main and appears stale. No rule changes were made.
- **Scope:** Six rules (`CC-774`, `CC-774.1`, `CC-775-DETENTION`, `CC-775-DIRECTION`, `CC-776-a`, `CC-776-b`) × eight fields, bilingual statutory text, source/applicability packet, `docs/rule-shape.md`, and `docs/error-patterns.md`.

## Mechanical layers

- Golden check: passed; zero committed-file faults.
- Counts check: passed.
- Block checker: 6 rules; 1 marked-unencoded override edge; 0 local definition links; 16 prose conditions; 1 combination; 9 golden theorems; quote, override-words, and section checks all pass.
- Accounting: 6 rules, 0 unaccounted items; no block-specific accounting variables file exists.
- Comparators and boundary suites: not applicable, because there are no typed formulas.
- `sorry` / `native_decide` scan: no matches in `CaLaw/` or `Rules/`.
- `lake build CaLaw` passed (250 jobs; existing linter warnings only, no errors). Targeted `lake env lean CaLaw/Rules/ExtraordinaryRemediesEntry.lean` also exited 0 with no output.

## Findings

No defects found: 48/48 field judgments are `ok`. The principal limitation is the already-recorded English/French trigger difference in s. 774.1. English refers to “the subject of a writ of habeas corpus”; French covers the person for whom “une demande de bref d’habeas corpus a été présentée.” The rule records this distinction and reserves cases turning on it. Case-law interpretation was not available in the packet.

No disagreement with the prior final reading: it reports the three corrections made during drafting and all 42 fields passing in its final reading; this run agrees with that final assessment. The independent field judgments were made from the statutory packet before comparison.

## Not checked

- case law
- guidance divergence
- provisions outside the closure
- versions after the pinned date

French version was checked. The block has no identified CBCA or provincial securities intersection; those statutes were not part of this federal Criminal Code review.

## Bottom line

This same-family second reading found no additional defect in the final six-rule block. It does not clear the block's cross-family judgement queue.
