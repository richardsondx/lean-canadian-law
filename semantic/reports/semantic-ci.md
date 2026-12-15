# Semantic CI

Run `lake build CaLaw CaLawSemantics` with the pinned toolchain. Use
Semantica at 8b25b04ff58705045480408d93278ff66557d966 in a fresh checkout,
then run `semantica check --changed --project . --json > semantica-check.json`
and `python3 tools/semantic_ci_verdict.py`. Both commands must succeed.

The original denominator remains three pilot targets. CI requires a separate
VERIFIED outcome for Canada Workers Benefit single-branch arithmetic, Old
Age Security's floor and the raw homicide predicate. Three further mandatory
Route C checks cover causal findings, culpable pathways and the combined
section 222 outcome. See [scope and examples](cc-homicide-causation.md).

Missing, duplicate, malformed or non-verified results fail. REFUTED is
reported separately from operational failures. The policy test checks the
required IDs against the binding registry and exercises each failure mode.
The workflow uploads the machine-readable results even on failure.

Two additional mandatory Route C checks prove the exact bilingual
disagreement condition and the scenario input contract. The workflow
also runs the [scenario examples](section-222-scenarios.md) and invalid
input tests. The registry now has eight required verdicts, comprising
three pilots and five supplemental checks.
