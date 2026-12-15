# Comparing section 222 scenarios

A scenario records one complete hypothesis. The runner retains its source
and theory, checks consistency, evaluates both readings, then changes one
input at a time. No score ranks the theories. All examples are synthetic.

Run from the repository root with the pinned Lean toolchain.

```sh
lake build CaLawSemantics
lake env lean --run tools/semantics/Scenarios.lean semantic/examples/section-222.json compare
```

The input is an array. Copy the [examples](../examples/section-222.json)
to try alternatives. Supply separate rows for competing accounts of the same
event. Use a source locator for each account and identify disputed inputs in
`contested`. This list annotates sensitivity results. A contested value
remains an explicit hypothesis. Do not substitute false for an unknown value.
Supply both scenarios or withhold the assessment.

| Synthetic case | English hypothesis | French hypothesis | What changes the result |
| --- | --- | --- | --- |
| A, Crown | Culpable | Culpable | Removing the sole unlawful-act finding leaves homicide without a culpable pathway. |
| A, defence | No homicide | No homicide | Changing significance alone gives the Crown result. |
| B, other false evidence | No homicide | Culpable | An independent basis restores agreement. False testimony alone also restores agreement, with homicide excluded. |

Each result is conditional on the modeled section alone. A positive
classification lists possible categories. It does not determine guilt.

## Input contract

* Observations describe the death, vulnerability, procurement evidence class
  and conviction and death by sentence. Evidence here means the instrument
  of procurement, not material submitted to prove the scenario.
* Determinations supply the counterfactual, direct or indirect contribution,
  significance assessed after interventions, complete pathway findings and
  any independent basis. A description of a potentially unlawful act is
  insufficient to establish the unlawful-act pathway.
* Blank provenance, contribution without death, significance without either
  contribution, sentence death without death, and false procurement without
  the corresponding conviction and death are rejected. The first violation
  is reported per row. Invalid rows have no outcome and cause exit code 1.
  These checks neither authenticate a source nor guarantee factual truth.
* Changes include only valid single-input alternatives affecting at least
  one reading. The report preserves the altered input and both results.
  Joint effects and counterfactual plausibility require separate scenarios.

## Bilingual finding

The [English](https://laws-lois.justice.gc.ca/eng/acts/C-46/section-222.html)
and [French](https://laws-lois.justice.gc.ca/fra/lois/C-46/section-222.html)
texts are equally authoritative under [Official Languages Act s. 13](https://laws-lois.justice.gc.ca/eng/acts/O-3.01/section-13.html?txthl=published).
The formalization tests two hypotheses about the exception. It does not
establish the linguistic scope of either phrase.

For every section input, `divergence_iff` proves that the results differ
exactly when causation holds and non-testimonial false evidence alone
procured conviction and death by sentence. `narrower_exception` and
`strict_witness` establish strict inclusion. `protective_iff` proves the
direction of the difference. The broader exception excludes homicide on
that edge. The narrower one leaves the ordinary section tests in force.

| Explicit policy argument | Selection on disagreement |
| --- | --- |
| compare | None. Both outcomes remain visible. |
| english or french | The named hypothesis, for sensitivity analysis. |
| shared | Intersection of exception scopes, here the testimony-only exception. |
| lenity-after-review | Broader exception. Caller asserts genuine residual ambiguity after review. |

All policies return the same selection on agreement. The shared scope is a
candidate subject to context and legislative purpose under R. v. Daoust,
2004 SCC 6, paras. 26–31. See the [Supreme Court's discussion of shared meaning](https://scc-csc.lexum.com/scc-csc/scc-csc/en/4937/1/document.do).
[Bell ExpressVu](https://decisions.scc-csc.ca/scc-csc/scc-csc/en/1982/1/document.do)
explains the genuine ambiguity prerequisite. A difference between outputs
alone never triggers lenity.

## Scope

The runner uses the ordinary but-for model and the existing s. 222 rules.
It does not adjudicate credibility, proof beyond reasonable doubt, the
purpose of the enactment, separately sufficient causes, ss. 223–228 or
Part I defences. The original low-level bindings still accept arbitrary
fact lists. Use the scenario entry point for the validated input contract.
