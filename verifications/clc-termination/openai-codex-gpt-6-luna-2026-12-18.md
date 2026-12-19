# Verification: `clc-termination`

- **Reviewer:** independent lawyer agent, OpenAI Codex (GPT-6 Luna runner)
- **Layer:** second-reading. `main` does not record the drafter's model family.
- **Date:** 2026-12-18
- **Source:** Canada Labour Code (L-2), Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; EN/FR consolidation 2026-10-30 (pit-date 2026-10-20; current-date 2026-10-29). See the raw record for both XML SHA-256 hashes.
- **Statement hash:** `stmt-302b8f43` (as recorded in `docs/rules-blocks.json`).

## Scope and checks

Judged all four rules and all eight fields (32 field verdicts): CLC-230-1, CLC-230-1.1, CLC-230-2.2, and CLC-230-3. Read the full English and French text for each provision. The block covers only those four subsections; ss. 230(1.01), (2), and (2.1), and provisions outside the closure remain outside scope.

- `python3 tools/check_golden.py --committed-only` — passed.
- `python3 tools/check_counts.py` — passed.
- No accounting vars file or typed formulas; accounting, comparator, and boundary checks are not applicable.
- `LEANLAWBAR_LAKE_SHIM build CaLaw` — passed (239 jobs; existing linter warnings).
- `LEANLAWBAR_LAKE_SHIM env lean CaLaw/Rules/Labour.lean` — passed.
- `sorry` / `native_decide` scan in `CaLaw` and `Rules` — no matches.
- The generated semantic inventory matches its renderer.

## Findings

Five field defects: statement (3), conditions (1), overrides (1); wrong (4), missing (1), contestable (0).

- **CLC-230-1, statement — wrong:** the summary omits the wage-in-lieu requirement to pay at the regular rate for regular hours, although the statute says “at their regular rate of wages for their regular hours of work.”
- **CLC-230-2.2, statement — wrong:** “Check the outer deadline” is a reader instruction, not the employer's duty to provide a written benefits statement. The rule does not state the individual route deadlines.
- **CLC-230-3, statement and conditions — wrong:** “known to be absent” / “resolved exception finding” adds a knowledge or resolution prerequisite to “Except where otherwise prescribed by regulation.”
- **CLC-230-3, overrides — missing:** the rule omits the deeming edge required by “be deemed to have terminated the employment ... when the employer lays off that employee.”

Five gap calls record employment and Division applicability, continuous-employment calculation, substantive benefit entitlements and promptness, and the regulation that may prescribe a layoff exception. No ambiguity required escalation.

## Prior run comparison

The 2026-12-15 OpenAI Codex run recorded no defects. This run disagrees on the five fields listed above; the raw JSON includes each prior and current verdict with its basis. The earlier run had four gap calls; this run records five with an additional s. 230(1) wage-measure/coverage gap.

## Not checked

- French version was checked and is not unchecked.
- Case law
- Guidance divergence
- Provisions outside the closure
- Versions after the pinned date

No seeded defect packet was supplied. An isolated blind reading corroborated the principal concerns; reviewer-of-record metadata remains this OpenAI Codex run.

The block concerns federal employment termination. No intersection with the CBCA or provincial Securities Acts was identified.
