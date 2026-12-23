# Meaning proofs for the 120-block baseline

The [baseline](../docs/meaning-pins.md) fixes 7,719 pairs of block and rule IDs.
The Route C bindings ask whether a local executable test agrees with a
proposition for every input at its stated scope. A source hash pins the
reading to text. It cannot decide whether the reading captures every
qualification in English and French.

## What the tests establish

* For 290 Criminal Code records the reference uses explicit case predicates
  in [the typed table](../tools/next_cc_typed.tsv). The evaluator dispatches
  through the rule's stored condition.
* For 1,097 Criminal Code records the test asks whether all listed findings
  hold, with any internal alternatives supplied as part of each finding.
  The other 141 test [specified features](../tools/next_cc_findings.tsv) of
  a fact pattern within the recorded statement. Other qualifications and
  overrides require separate analysis.
* For 6,191 other records the [disposition evaluator](../CaLaw/Semantics/NextOther.lean)
  dispatches on a Lean rule's actor, premise labels, named exceptions and
  subject-to edges, kind and statement. A duty matches an omission, a
  prohibition matches performance, and a power or permission matches
  invocation. See the interpretation for each remaining kind. The reference
  uses the corresponding result record. For 1,954 of these records an
  existing typed trigger is a shared input. Internal trigger correctness,
  fact finding, external references and benefit amounts need separate checks.

The result records and Lean rules often come from a common generator.
These checks can detect differences in execution or wiring while a shared
interpretation error can survive. See [regression cases](../tests/MeaningDispositions.lean).
Consult [coverage](coverage.md) for the last verified snapshot. Generating a
binding alone earns no coverage.

## Rebuilding the batch

Run from the repository root with the dependencies in [the guide](README.md).

```sh
python3 tools/next_sources.py
python3 tools/next_cc.py
python3 tools/next_other.py
python3 tools/next_bindings.py
```

Run the full source replay, Lean build, Semantica check, verdict and independent
certificate replay in the guide after any input change. Refresh coverage only
from a complete successful run.
