# Layer 3 condition coverage

The accepted registry has 217 blocks. Main had 85 lift stages when this
draft incorporated Mail property. The draft adds 128 stages for a total
of 213. Four blocks remain outside this draft: Criminal interest, Property
instruments, Property sentencing gates and Trafficking in stolen property.

The table covers the 127 generated evaluator modules in this draft. Five of
these blocks already have a lift stage on main. Six other blocks use typed
predicates from the earlier Criminal Code snapshot work in this draft. That
brings the number of added stages to 128.
The overlay records predicate coverage. See the
[historical comparison](lift-history.md) for the two observed snapshots,
[rebate calculations](rebate-calculations.md) for external inputs and
[shareholder substitutions](../verifications/ita-capital-gains-definitions/section-55-3-4.md)
for the two readings of section 55(3.4).

| Source | Blocks | Conditional records |
| --- | ---: | ---: |
| Criminal Code | 102 | 2,772 |
| Excise Tax Act | 13 | 548 |
| Canada Pension Plan | 6 | 172 |
| Employment Insurance Act | 2 | 37 |
| Reporting regulations | 2 | 61 |
| Income Tax Act | 1 | 82 |
| Canada Labour Code | 1 | 4 |
| **Total** | **127** | **3,676** |

## Running a condition

Each module defines a typed CaseFacts structure and an evaluator. Use
the rule's own block and supply findings for one case. The rebate and capital gains blocks
have a namespace for each section, such as EtaRebates.Section252.
The original Rule records, including quotes, formulas, overrides and
definition links, remain in CaLaw.Rules. The ID selects a gate. Its
predicate uses typed fields, without parsing the source prose.

```lean
import CaLaw.Lifts.ClcTermination
import CaLaw.LiftTime
import CaLaw.Rules.Labour

open CaLaw.Lifts
#eval ClcTermination.applies CaLaw.Rules.Labour.rule_CLC_230_1
  { terminated := true, serviceMonths := 3 }
```

This example returns `some true`. An unmapped ID returns `none`.
A missing field defaults to false or zero. In particular, a negated
condition can succeed on an omitted field. Supply complete, consistent
inputs before interpreting results. Check exceptions, other provisions
and amounts separately. A match is only a local condition result.

## Time

Use DatedRule.atDay to select a supplied snapshot or half-open interval.
The first day is included and the first excluded day is outside the
interval. Missing version evidence, malformed intervals, unsupported
dates and missing gates have distinct results. See
[the integration cases](../tests/Layer3Cases.lean) for synthetic dates
applied to an actual rule. The six earlier Criminal Code blocks also
have a [pinned snapshot query](criminal-snapshot.md).

Use one origin for day ordinals within a case. Calendar anniversaries,
holiday-adjusted working days and date classifications require external
evidence. A YYYYMMDD date key supports comparison only. Do not subtract
these keys to compute elapsed time. Historical consolidations are not
inferred from a current rule or a filing deadline.

## Open review

* [GST/HST rebates](../tools/lifts/eta-rebates.tsv) has 216 local branch
  tests. Prescribed classifications, hypothetical entitlements, allocation
  and recovery calculations and aggregation still require independent
  findings. Do not treat a match as a computed rebate.
* [Capital gains definitions](../tools/lifts/ita-capital-gains-definitions.tsv)
  has 82 predicates. These refine the earlier cgDefCond inputs, including
  the relatedness test immediately before amalgamation. The existing
  cgDefCond implementation is unchanged. The section 55(3.4) predicate
  checks scope only. The conflicting English and French shareholder
  substitutions and earlier [field review](../verifications/ita-capital-gains-definitions/gemini-4-neon-2026-12-15.md)
  remain open.

OpenAI Codex GPT-6 agents drafted the expressions. Same-family checks
included coverage comparisons, targeted rereading and boundary cases.
They did not independently adjudicate every source reading or verify
French equivalence. These local stages carry no contribution credit.

## Independent review of three Criminal Code blocks

A separate OpenAI Codex GPT-6 reader checked all 17 lifted rules in the remediation-agreement opening, alternative measures A and mental-disorder definitions blocks against both official languages at revision `855cdfc65207a6906c414e09a77d7f93267c5356`. The drafting and reader sessions used the same model family.

The alternative-measures appropriateness finding now names the alleged person's needs and the victim's and society's interests. The remediation-agreement fields identify serious bodily harm and clarify the scope of the allegation, nexus and statement inputs. The section 672.1(2) referral gate distinguishes the English paragraph from the broader French subsection and requires an applicable territorial or federal-prosecution basis. The legal effect of the wider French reference and lawful-deputy wording remains reserved. The drafting session ran the revised kernel examples for all three modules.

### Remediation approval and Commission operations

A separate same-family reader checked the 21 conditional records in these two blocks against the pinned English and French text. The surcharge gate now tests the discretionary rate. The reader found that the accepted rule for section 715.34(2) attaches court approval to the inadmissibility bar. The approval condition instead qualifies the exception for the specified statements. The corrected source record, condition predicate and scoped proof are included in this draft. The separate same-family reader confirmed the two baseline findings and the approval-qualified exception. The updated certificate verified and replayed. Section 715.36(3) uses the English election trigger. The French failure-to-inform wording remains open.

The Commission operations gates match the accepted scope. The means conditions supplement the mandate and in-need requirements of the applicant-support provision. Receipt triggers the Minister's tabling duty. Each House has its own sitting-day window, and publication follows the required tabling. The predicates assume the operative version is supplied.

## Reproduction

1. Edit the corresponding file under tools/lifts. Each row contains a rule
   ID, a tab and a Lean Boolean expression over c. Optional #test rows
   specify the ID, expected result and comma-separated field assignments
   in separate tab-delimited columns. Field suffixes Days, Hours, Years,
   Months, Count, Cents, Age and Minutes produce Nat. Other fields are Bool.
2. Run `python3 tools/build_lifts.py` and inspect the generated diff.
   The SHA-256 comment pins the complete JSON rule data for that block.
   Run `python3 tools/build_lifts.py --check` to detect drift. The generator
   checks the conditional ID set, duplicates and existence of Lean IDs.
3. Run `lake build CaLaw.Lifts CaLaw.LiftTime CaLaw.Rules.Labour` and
   `lake env lean tests/Layer3Cases.lean`. CI also builds the CaLaw root.
4. With the optional z3-solver Python package, run
   `lake env python3 tools/test_lift_witnesses.py`. The solver searches
   for one satisfying and one failing assignment for each gate. Lean
   checks the resulting 7,352 examples with decide. Reachability cannot
   establish legal correctness or that every model is a possible case.
