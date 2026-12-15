# Criminal Code section 222

The original pilot checks one rule. For every fact list, including duplicates
and irrelevant facts, `homicide_iff` compares the bilingual declared fact
with `evalRuleHomicideCond rule_CC_222_1 c` before any exceptions.
The source bundle retains the [English](https://laws-lois.justice.gc.ca/eng/acts/C-46/section-222.html)
and [French](https://laws-lois.justice.gc.ca/fra/lois/C-46/section-222.html)
spans and hashes from snapshot 855cdfc.

## Additional mandatory proofs

* `findings_iff` checks a separate input route for ordinary but-for cases.
  A human died, the death would not have occurred when it did without the
  conduct, and a direct or indirect contribution remained significant.
  The last finding includes assessment of any intervention. Foreseeability
  and independence can inform that assessment. Neither alone decides it.
  See [Nette, 2001 SCC 78](https://decisions.scc-csc.ca/scc-csc/scc-csc/fr/1919/1/document.do),
  paras. 44–47, 71 and 77, and [Maybin, 2012 SCC 24](https://scc-csc.lexum.com/scc-csc/scc-csc/en/8011/1/document.do),
  paras. 15–16, 28–30 and 57. This model requires findings from a fact finder.
  It cannot weigh testimony or resolve multiple independently sufficient causes.
* `pathways_iff` checks (5) for every case. Each means must relate to the
  death. The alternatives are unlawful act, criminal negligence, inducing
  the fatal self-act through threats, fear of violence or deception, and
  wilful frightening restricted to a child or sick person.
* `outcome_iff` checks the complete result for every case and candidate
  output. It uses both notwithstanding edges and the (6) evaluator.
  The detailed procurement findings supersede any summary flag. The
  classification adapter checks the unconditional (4) quotation and links
  and returns murder, manslaughter and infanticide as possibilities only
  for culpable homicide. Selecting one requires other provisions.

## Bilingual sensitivity

Assume causation and a qualifying pathway. The table shows whether (6)
defeats both raw results when conviction and death by sentence were procured.

| Basis | Broad English reading | Narrow testimony reading |
| --- | --- | --- |
| False testimony alone | Yes | Yes |
| Other false evidence alone | Yes | No |
| An additional independent basis | No | No |

The choice between readings remains open. Section 222 alone also leaves
the elements of the pathway findings and external exemptions outside these
proofs. The historical pilot-run.json predates the evaluator binding.

[Compare scenarios, inspect sensitivity and reproduce the bilingual witness](section-222-scenarios.md).
