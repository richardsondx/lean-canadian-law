# Independent second reading — Initial disposition hearings

- **Block:** `cc-mental-disorder-initial-hearings` (Criminal Code, ss. 672.45–672.49)
- **Layer:** second-reading. The block entry on `main` identifies the earlier reader as "OpenAI Codex GPT-6 family, same family as drafter", establishing the drafter family as OpenAI Codex GPT-6; this reading is also OpenAI Codex GPT-6, so the required classification is second-reading.
- **Reviewer of record:** independent lawyer agent, OpenAI Codex GPT-6
- **Date:** 2026-12-19
- **Statement hash:** `stmt-915bad14`
- **Source:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; C-46 point-in-time 2026-07-18, XML current-date 2026-07-21. English SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`; French SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`.
- **Scope:** all 17 rules and all eight fields per rule, including inapplicable formula fields. English and French text were read for all five sections.

## Results

The 136 field verdicts are 129 `ok`, 7 `contestable`, 0 `wrong`, and 0 `missing`. There are five gap calls and six bounded statutory questions recorded in the raw verdict file. No fields or rules were edited.

The contestable fields are:

- `CC-672.45-1.1` statement: English/French categories for records and filed material do not map exactly.
- `CC-672.46-2` statement and conditions: “cause” versus “necessity,” and the French express still-in-force qualification.
- `CC-672.48-2-COURT-VERDICT` statement: the English trial/verdict formulation versus the French fitness decision wording.
- `CC-672.49-1` conditions: “continue” implies prior hospital detention, but neither text states it as a separate express prerequisite.
- `CC-672.49-2` statement and conditions: English “disposition” versus French “referral order” scope.

The rule records also name the unencoded s. 2 instrument definitions used by s. 672.46 as an explicit dependency gap. The review independently confirmed that s. 672.47(3) requires both a hearing and disposition by the 90-day deadline in both languages. The parallel text-only review received these six issues; its conclusions are in the `escalations` array.

## Mechanical layers

- Golden check: passed (`--committed-only`; 0 faults moved to the table class).
- Counts check: passed.
- Accounting: 17 rules, 0 unaccounted items.
- Comparators and boundary suites: not applicable; this slice has no typed formulas.
- `lake build CaLaw`: passed (253 jobs; existing linter warnings only).

## Against prior runs

I did not consult prior reasoning while forming the verdicts. After sealing the review, I compared labels with the registry's same-family final reading. It reports all fields passed; this run records contestable verdicts for the seven fields listed above. Some underlying reservations also appear in earlier notes, but the difference in verdict labels remains recorded.

## Not checked

- Case law.
- Guidance divergence.
- Provisions outside the dependency closure, beyond the linked context used by the rules.
- Versions after the pinned consolidation date.

French was checked for each in-scope section; unresolved bilingual scope questions are described above.
