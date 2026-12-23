# Verification: `cc-jury-verdicts`

- **Reviewer:** second-reading, OpenAI Codex GPT-6
- **Date:** 2026-12-21
- **Source:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`, Criminal Code C-46 paired at 2026-07-18 (XML current-date 2026-07-21)
- **Statement hash:** `stmt-a7d095f6`
- **Scope:** all 18 rules, all eight fields, §§660–663; bilingual statutory comparison and the pinned applicability record.

## Result

No defects found. Every rule's kind, actor, statement, conditions, amounts, formula, overrides, and definition links were judged against its provision text. I specifically checked the attempt versus completed-offence verdict paths in §661; each included-offence and charge-specific route in §662; the exception restoring the §662(3) verdict; and the distinct commencement dates for §§662(5.1) and (7). Section 663 retains both the conjunctive mental/physical condition and the separate non-wilfulness limitation. The English and French texts support the records.

The independent statutory second reader also found no concrete defect. No disagreement with the two prior registry runs. This family is not recorded as the drafter's family in the registry entry on main; accordingly this is filed as a second-reading.

## Mechanical checks

- `check_golden.py --committed-only`: passed.
- `check_counts.py`: passed.
- `accounting.py`: one English `CC-662-1` trigger warning for `notwithstanding`; the block registry documents that the repeated trigger is captured on child §662(1)(a). No new finding.
- `comparators.py`: 0 formula rules, 0 unaccounted items (not applicable to this prose-only slice).
- `boundary.py`: not applicable; no typed formulas. The pinned source-applicability record documents tests on both sides of the July 17 and July 18 commencement dates.
- Full `lake build CaLaw`: passed (278 jobs).

## Not checked

- French version (the French text was checked; not applicable)
- Case law
- Guidance divergence
- Provisions outside the closure
- Versions after the pinned date

The case-law limitation covers the legal interpretation beyond the supplied source packet; the text was checked in French. The packet's express gaps around individual evidence, discretionary verdicts, and applicability outside the pinned date remain.

Raw per-rule verdicts: [openai-codex-gpt-6-2026-12-21.json](openai-codex-gpt-6-2026-12-21.json).
