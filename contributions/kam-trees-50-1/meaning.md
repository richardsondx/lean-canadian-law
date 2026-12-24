# City of Kamloops · Tree Protection Bylaw No. 50-1 — Meaning

This file states what the [Logic](logic.md) predicates establish, and what they do not. The predicates are small tests of the routing branches in the [Rules review](rules.md), checked against the [Text](text.md) edition, the City's consolidation of Bylaw No. 50-1 with Bylaws No. 50-2 and 44-13. To run them, append the Lean block below to the one in Logic and run Lean 4.23.0. This record indexes and describes the provisions only. It reproduces no bylaw text and no table values. Every case below is a routing case. Day numbers and window lengths are supplied test inputs, not values read from the bylaw.

Claim: none yet · Proposed block `kam-trees-50-1`

Reviewer status, stated plainly: the drafter is an AI agent (Claude Opus 5.5, via Claude Code). The Rules review and the implementation had two second readings by separate model runs (Claude and GPT-6.3 Astra). No human has reviewed this record, and no independent approval is asserted.

## Paired observations

| Logic branch | Positive and negative cases | Expected distinction |
| --- | --- | --- |
| City work (step 2) | City-proposed work in a listed class, with and without Director approval. Work in no listed class. Work not under City authority. | Only the approved proposal, or listed work the City did not propose, is exempt. Approval cannot rescue work outside the listed classes or outside City authority. |
| Boulevard (step 3) | A private Person with a permit cuts a Boulevard tree. Exempt City work on the same tree. | The first is not satisfied, because a permit does not open a Boulevard. The second is exempt. |
| Schedule "A" on City Lands (step 4) | A permit holder cuts a City Lands tree next to construction. The same Person and permit with no adjacent activity. | The first is blocked by the Schedule "A" guideline. The second passes the § 4.1 gate on the permit. |
| § 5.1 location (step 6) | An owner-exemption ground claimed on City Lands. The same ground on the Person's own Private Lands. | Not available on City Lands. Available on the Person's own Private Lands. |
| Permit override (step 5) | An exempt owner cuts a tree identified in an issued permit, outside its terms. The same tree cut per the permit. | The first is not satisfied, because § 6.5 governs. The second is satisfied. |
| § 4.1 routes (step 6) | A permit holder who breached a term. A Person complying with a Director hazard requirement. | Route (ii) fails, because strict compliance is part of it. Route (iii) is satisfied. |
| City Boulevard work under § 9.4 (step 2) | Exempt City work on a self-seeded Boulevard tree, with and without a cost-sharing agreement. Exempt City work on a tree § 9.4 does not cover. | Without the agreement the work waits. With it, or where § 9.4 does not apply, the work proceeds. |
| Reconsideration (step 9) | A permit refusal, a § 7.1 notice, and another decision. A request on the day of receipt, on the last day of the window, the day after, and the day before receipt. | The first two decisions are reconsiderable and the third is not. The request is in time on receipt and on the last day, and out of time on the other two days. |
| Offences (step 10) | Three trees, each cut on one day. One tree on a single day and one continuing for four days. | Three offences in the first case, five in the second. A tree whose offence lasted less than a full day still counts once. |
| Replacement (step 10) | A Private Lands tree. A Boulevard tree. | Plant and maintain for the first. Pay the Replacement Cost Amount for the second. |

```lean
open KamloopsTrees
-- § 5.2: City work, with and without the Director's prior approval
example : cityWorkExempt true true true true = true := by decide
example : cityWorkExempt true true true false = false := by decide
example : cityWorkExempt true true false false = true := by decide
example : cityWorkExempt true false true true = false := by decide
example : cityWorkExempt false true true true = false := by decide
-- Boulevard: closed to a private Person even with a permit
example : cuttingLawful .boulevard false false false false false true true false = false := by decide
example : cuttingLawful .boulevard true false false false false false false false = true := by decide
-- City Lands next to construction: Schedule "A" blocks a permit
example : cuttingLawful .cityLands false true false false false true true false = false := by decide
example : cuttingLawful .cityLands false false false false false true true false = true := by decide
-- § 5.1 is not available on City Lands
example : cuttingLawful .cityLands false false false false true false false false = false := by decide
-- Private Lands: owner exemption, permit route, and the § 6.5 override
example : cuttingLawful .privateLands false false false false true false false false = true := by decide
example : cuttingLawful .privateLands false false true false true false false false = false := by decide
example : cuttingLawful .privateLands false false true true false true true false = true := by decide
example : cuttingLawful .privateLands false false false false false true false false = false := by decide
example : cuttingLawful .privateLands false false false false false false false true = true := by decide
-- § 9.4 binds exempt City Boulevard work (E2)
example : cityBoulevardWorkMayProceed true false = false := by decide
example : cityBoulevardWorkMayProceed true true = true := by decide
example : cityBoulevardWorkMayProceed false false = true := by decide
-- § 8.1 and § 8.2(a)
example : reconsiderable .refusal = true := by decide
example : reconsiderable .hazardNotice71 = true := by decide
example : reconsiderable .other = false := by decide
example : requestInTime 10 10 14 = true := by decide
example : requestInTime 10 24 14 = true := by decide
example : requestInTime 10 25 14 = false := by decide
example : requestInTime 10 9 14 = false := by decide
-- §§ 12.3 and 12.4
example : offenceCount [1, 1, 1] = 3 := by decide
example : offenceCount [0, 4] = 5 := by decide
example : offenceCount [3, 2] = 5 := by decide
-- § 10.1
example : replacementRoute .privateLands = .plantAndMaintain := by decide
example : replacementRoute .boulevard = .payReplacementCost := by decide
```

The window length 14 and the day numbers in the `requestInTime` examples are supplied test inputs that exercise both boundaries. They are not read from § 8.2(a), and no reading of them as the bylaw's period is supported.

## What this establishes, and what it does not

- The checks establish that the modelled routing is correct: an implementation sends a tree to the right check and in the right order. City work comes first, then the Boulevard bar, then Schedule "A", then the § 6.5 override, then the § 4.1 gate.
- They establish nothing about the content of any provision: whether an exemption ground is made out, the periods, the diameter and height limits, the fee, the fine range, or the setback values. Those stay in the pinned consolidation, unchecked here. A wrong input fact produces a correctly routed but wrong finding, and this layer does not catch that.
- The routing follows the nine readings settled by the Layer 6 adjudication. The three open points (E1, E6, E11) are listed below.

## Open review

- E1 (setback table against its stated rule), E6 (measuring point for the § 5.1(c) diameter) and E11 (whether § 10.1(b) binds the City's use of the payment) were left open by the Layer 6 adjudication. They stay as marked contestable points on their rules. A human reviewer, or the original bylaw text, may settle them.
- Obtain the original Bylaw No. 50-1 and the amending Bylaws 50-2 and 44-13 from the City, and confirm the consolidation against them, before any later work treats it as authoritative.
- Pin the instruments the bylaw names without numbers, and the standards it adopts by floating reference, before a result relies on them. The Text file lists both.
- Register the block, file its claim once `bc-building-code-2024`, `kam-building-regulations-11-84` and `kam-zoning-55` hold receipts, and have an independent reviewer approve these layers.

## Reproduction

Download the consolidation from https://kamloops.civicweb.net/document/8156 and run `shasum -a 256` on it. The hash must match the Text file (`5a6fe4e0ab610fb9d9ae8906eb52b179e808e4b9fb88c20a8526ab06b5fc6908`). Append the Lean block above to the Logic block and run `lean` on the result with Lean 4.23.0.
