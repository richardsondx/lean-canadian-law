# Canada Workers Benefit semantic status

Thirty-four of 42 encoded records have a scoped proof. The latest seven cover spouse, dependant, child and parent findings and the social-assistance saving rule. Each proof declares its inputs and scope. The table describes the scope of each successful binding and the work left on the other records.

## Open interpretation questions

Both language versions of subsection 122.7(3) permit the D(b) predicate to hold through an eligible dependant and D(c) to hold through a disability-eligible spouse. Lean proves the two literal predicates and the precise overlap. The choice of amount for that combination remains open.

The ineligible-individual definition also needs bilingual adjudication on counting separate enrolment periods. The eligible-individual theorem takes a supplied ineligibility finding.

In the eligibility and benefit arithmetic batch, Astra 6.3 Light was requested for these difficult readings. The Codex account did not expose the model and the API credential had expired. The escalation returned no review.

## Rule inventory

| Rule | Scope or remaining work | Status |
|---|---|---|
| `CWB-D-ANI` | Needs executable income construction and cross-reference inputs. | Unverified |
| `CWB-D-COHAB` | The CWB cohabiting-spouse or common-law-partner definition delegates to section 122.6 at the same date. | Verified at stated scope |
| `CWB-D-DEI` | Needs executable institution and student definitions. | Unverified |
| `CWB-D-EDEP` | The claimant’s child qualifies under this definition if they resided with the claimant at year-end, were under 19 at year-end, and were not an eligible individual. | Verified at stated scope |
| `CWB-D-EIND` | Eligible individual predicate over supplied residency, ineligibility, year-end age, partner and parent findings. | Verified at stated scope |
| `CWB-D-ESPOUSE` | For an eligible claimant, the candidate spouse must be cohabiting with the claimant at year-end, resident in Canada throughout the year, and outside the ineligible-individual definition. | Verified at stated scope |
| `CWB-D-IIND` | English explicitly totals enrolment weeks. French uses a period formulation. Adjudicate treatment of separated periods. | Open interpretation |
| `CWB-D-ROI` | The return must be required or would be required if Part I tax were payable, and must fall outside all four listed excluded return categories. | Verified at stated scope |
| `CWB-D-WI` | Needs executable income construction and cross-reference inputs. | Unverified |
| `CWB-D-COHAB-1226` | A spouse or partner is cohabiting at the specified time unless a single breakdown-related separation period of at least 90 days contains the date being assessed. | Verified at stated scope |
| `CWB-D-DEI-1186` | Needs executable institution and student definitions. | Unverified |
| `CWB-D-QSTUD-1186` | Needs executable institution and student definitions. | Unverified |
| `CWB-D-CHILD-252` | Checks all four live inclusion branches in subsection 252(1), including whole dependence plus current custody and control or custody and control immediately before age 19. | Verified at stated scope |
| `CWB-D-PARENT-252` | Checks the inclusion of current parents, former parents under subsection 252(1)(b), and parents of a spouse or common-law partner. | Verified at stated scope |
| `CWB-122.7-1.1` | Needs executable election and saving provisions. | Unverified |
| `CWB-122.7-1.2` | For the eligible-dependant and eligible-individual definitions, preserve parent status when covered assistance is the sole obstacle, except for a special allowance for that child in the taxation year. | Verified at stated scope |
| `CWB-122.7-1.3a` | Adjusted net income arithmetic once the claimant has been selected as the strictly lower earner. | Verified at stated scope |
| `CWB-122.7-1.3b` | Adjusted net income arithmetic once the spouse has been selected as the lower earner or the working incomes tie. | Verified at stated scope |
| `CWB-122.7-2-single` | Arithmetic correspondence of benefit2Single to the independent s. 122.7(2) single-branch reference formula, for all Amount inputs. Nothing else: not eligibility, not s. 122.7(5), not the family branch, not the disability supplement. | Verified at stated scope |
| `CWB-122.7-2-family` | Family arithmetic under A(b) and B(b), with both household totals and a zero floor. | Verified at stated scope |
| `CWB-122.7-3a` | Disability supplement arithmetic with neither an eligible spouse nor an eligible dependant. Also verifies the literal branch predicate on supplied qualification facts. | Verified at stated scope |
| `CWB-122.7-3b` | Disability supplement arithmetic under D(b), using claimant working income and applicable household adjusted net income. Also verifies the literal branch predicate on supplied qualification facts. | Verified at stated scope |
| `CWB-122.7-3c` | Disability supplement arithmetic under D(c), using the 7.5 percent household phase-out. Also verifies the literal branch predicate on supplied qualification facts. | Verified at stated scope |
| `CWB-122.7-5a` | For the base benefit, an agreement between the two otherwise eligible spouses restricts eligibility to the agreed claimant. | Verified at stated scope |
| `CWB-122.7-5b` | For the base benefit, when two otherwise eligible spouses have no agreement, only the designated claimant qualifies under this restriction. | Verified at stated scope |
| `CWB-122.7-10a` | When at least two distinct eligible individuals could count the same child, their agreement assigns that child only to the agreed claimant. | Verified at stated scope |
| `CWB-122.7-10b` | When at least two distinct eligible individuals could count the same child and there is no agreement, the Minister’s designation restricts the child to one claimant. | Verified at stated scope |
| `CWB-122.7-11a` | Within this subdivision the bankruptcy calendar year replaces the ordinary taxation-year reference, except in subsection (11) itself. | Verified at stated scope |
| `CWB-122.7-11b` | For the December 31 period, include the January 1 period’s working income and adjusted net income in their respective totals where subsection (11) applies. | Verified at stated scope |
| `CWB-122.7-12a` | For a death after June 30, Canadian residence is deemed for the period from death to year-end, at the supplied pre-death Canadian place when known. | Verified at stated scope |
| `CWB-122.7-12b` | For a death after June 30, the year-end age is the age the person would have attained if alive on December 31. | Verified at stated scope |
| `CWB-122.7-12c` | For a death after June 30, the deceased is deemed to be the surviving person’s year-end cohabiting spouse or common-law partner if the relationship existed immediately before death and the survivor has no other such partner at year-end. | Verified at stated scope |
| `CWB-122.7-12d` | For a death after June 30, attribute an actual return filed by the deceased’s legal representative to the deceased. | Verified at stated scope |
| `CWB-122.71` | Needs an agreement input and replacement evaluator. Province-specific amounts depend on the agreement. | Unverified |
| `CWB-122.72-1` | One sixth of the supplied total of the preceding-year base benefit and disability supplement. | Verified at stated scope |
| `CWB-122.72-2` | The unconsolidated current payment must be strictly below $33 and the statutory reasonable-expectation finding for all later specified months must hold. | Verified at stated scope |
| `CWB-122.72-3a` | When consolidation applies, the current specified month receives its original amount plus all later specified amounts. | Verified at stated scope |
| `CWB-122.72-3b` | A full consolidation preserves the original amounts for subsection (3) and eliminates the duplicate later amounts in the deemed-paid ledger. The ledger stays as supplied if the gate is false. | Verified at stated scope |
| `CWB-122.72-4` | The ordered schedule is July and October of the given taxation year, then January of the following year. | Verified at stated scope |
| `CWB-122.72-5` | Any of the three statutory findings disqualifies the individual for the specified month, including confinement of at least 90 days in the taxation year if it started by the first day of the specified month. | Verified at stated scope |
| `CWB-122.72-6` | The counterfactual payment finding and the qualifying event determine the notifier and the month before whose end notice is due. December rolls into January of the following year. | Verified at stated scope |
| `CWB-122.72-7` | Recompute the prior-year benefit without the eligible spouse when that spouse is disqualified under subsection (5) for the same specified month, then take one sixth. | Verified at stated scope |

## Model cost

### Eligibility and benefit arithmetic batch

GPT-6.2 Sol ran at medium reasoning. The amounts below use the session token counter through completion of the local proofs and status report and [OpenAI Standard short-context API prices](https://developers.openai.com/api/docs/pricing/). They estimate API-equivalent spend in USD. Codex subscription credits and GitHub Actions costs are outside the estimate.

| New verified rules | Uncached input tokens | Cached input tokens | Output tokens | Estimated USD | USD per new verified rule |
|---:|---:|---:|---:|---:|---:|
| 7 | 133,197 | 2,575,935 | 8,780 | $0.6118 | **$0.0874** |

Both Astra requests failed before inference and returned no billable token usage. The denominator excludes the two CWB rules already verified on main.

### Advance-payment batch

GPT-6.2 Sol ran at medium reasoning. The session counters cover the prior PR merge, implementation, and local verification of this batch through generation of the coverage report. The same Standard API rates apply, with reasoning included in output tokens. The estimate excludes GitHub Actions and subsequent review.

| New verified rules | Uncached input tokens | Cached input tokens | Output tokens | Estimated USD | USD per new verified rule |
|---:|---:|---:|---:|---:|---:|
| 7 | 34,979 | 4,624,185 | 12,329 | $0.6557 | **$0.0937** |

### Claimant coordination and bankruptcy batch

GPT-6.2 Sol ran at medium reasoning. The cumulative session counters cover the prior PR check and merge, implementation and local verification through this coverage snapshot. The same Standard API rates apply, with reasoning included in output tokens. The estimate excludes GitHub Actions and subsequent review.

| New verified rules | Uncached input tokens | Cached input tokens | Output tokens | Estimated USD | USD per new verified rule |
|---:|---:|---:|---:|---:|---:|
| 6 | 34,574 | 12,477,671 | 14,734 | $1.4643 | **$0.2440** |

### Post-death and filing batch

GPT-6.2 Sol ran at medium reasoning. The cumulative session counters cover the prior PR check and merge, implementation and local verification through this coverage snapshot. The same Standard API rates apply, with reasoning included in output tokens. The estimate excludes GitHub Actions and subsequent review.

| New verified rules | Uncached input tokens | Cached input tokens | Output tokens | Estimated USD | USD per new verified rule |
|---:|---:|---:|---:|---:|---:|
| 5 | 11,891 | 5,207,610 | 7,616 | $0.6207 | **$0.1241** |

### Family relationship batch

GPT-6.2 Sol ran at medium reasoning. The cumulative session counters cover the prior PR check and merge, implementation and local verification through this coverage snapshot. The same Standard API rates apply, with reasoning included in output tokens. The estimate excludes GitHub Actions and subsequent review.

| New verified rules | Uncached input tokens | Cached input tokens | Output tokens | Estimated USD | USD per new verified rule |
|---:|---:|---:|---:|---:|---:|
| 7 | 28,262 | 22,854,796 | 13,761 | $2.4796 | **$0.3542** |
