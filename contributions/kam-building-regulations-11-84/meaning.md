# City of Kamloops · Building Regulation Bylaw No. 11-84 — Meaning

This file states what the [Logic](logic.md) predicates establish, and what they do not. The predicates are small tests of the routing and edition branches in the [Rules review](rules.md). They are checked against the [Text](text.md) edition, the City's consolidation of Bylaw No. 11-84 with Bylaw No. 44-13. To run them, append the Lean block below to the one in Logic and run Lean 4.23.0. This record indexes and describes the provisions only. It reproduces no bylaw text. Edition labels and dates in the cases are supplied test inputs, not facts about any real code edition. The adoption date 20250304 is read from the bylaw's signing block.

Claim: none yet · Proposed block `kam-building-regulations-11-84`

Reviewer status, stated plainly: the drafter is an AI agent (Claude Opus 5.5, via Claude Code). No second reading by a separate model run has been done. No human has reviewed this record, and no independent approval is asserted.

## Paired observations

| Logic branch | Positive and negative cases | Expected distinction |
| --- | --- | --- |
| Edition, § 4.2(a) (step 3) | An application before, on, and after the date a second test edition becomes current. No application at all. | The first edition before, the second on and after. No edition without an application (C2). |
| Edition, § 4.5 (step 3) | The same late application under each reading of C3. An early application under each reading. | The readings give different editions for the late application and the same one for the early. |
| § 7.1 gate (step 4) | Conforming Work with and without a Permit. Permitted Work that does not conform. | Only conforming, permitted Work is lawful. A Permit does not cure non-conformity. |
| § 7.11 (step 4) | Conforming, permitted Work under a posted Stop Work Order, remedial and not. | Only the remedial Work may continue. |
| § 6.4 exemption (step 2) | Non-conforming, unpermitted Work on an exempt thing. The same Work on a regulated thing. | The bylaw's gate does not reach the exempt thing. It blocks the regulated one. |
| § 6.4(h) (step 2) | A detached, open deck at 599 mm and at 600 mm. A 300 mm deck that is attached, or has a roof. | Exempt only at 599 mm, detached and open. The limit is strict. |
| § 6.4(d) (step 2) | A 2 m wall with a favourable opinion. A 1 m wall without one. | Exempt under Reading A of C6 in both cases. Not exempt under Reading B in either. |
| § 6.5 (step 5) | A pre-enactment building with an occupancy Permit and no exception. The same building without an occupancy Permit. The same building where an express provision applies. | The limit holds only in the first case. |
| § 32.1 (step 9) | Three one-day violations. One violation on a single day and one continuing four days. | Three offences; five offences. A violation that does not continue still counts once. |
| §§ 32.4–32.5 (step 9) | An Owner who proves the work came before their ownership, and one who does not. | No deemed liability for the first. Deemed liability for the second. |

```lean
open KamloopsBuilding
-- Two test editions; edition 2 becomes current after adoption.
def eds : List Edition := [⟨20240101, 1⟩, ⟨20260101, 2⟩]
-- § 4.2(a): the application date picks the edition; no application, no edition (C2)
example : codeEdition eds (some 20250601) = some 1 := by decide
example : codeEdition eds (some 20251231) = some 1 := by decide
example : codeEdition eds (some 20260101) = some 2 := by decide
example : codeEdition eds (some 20260601) = some 2 := by decide
example : codeEdition eds none = none := by decide
-- § 4.5 and C3: the readings diverge after a new edition, and agree before it
example : termEdition .frozenAtAdoption eds 20250304 (some 20260601) = some 1 := by decide
example : termEdition .floating eds 20250304 (some 20260601) = some 2 := by decide
example : termEdition .frozenAtAdoption eds 20250304 (some 20250601) =
    termEdition .floating eds 20250304 (some 20250601) := by decide
-- § 7.1: both paragraphs are needed
example : workLawful false true true true false false = true := by decide
example : workLawful false true true false false false = false := by decide
example : workLawful false true false true false false = false := by decide
-- § 7.11: a posted Stop Work Order lets only remedial Work continue
example : workLawful false true true true true false = false := by decide
example : workLawful false true true true true true = true := by decide
-- § 6.4: the gate does not reach an exempt thing
example : workLawful true true false false false false = true := by decide
-- § 6.4(h): strict height limit, detached and open
example : deckExempt 599 false false false = true := by decide
example : deckExempt 600 false false false = false := by decide
example : deckExempt 300 true false false = false := by decide
example : deckExempt 300 false false true = false := by decide
-- § 6.4(d) and C6
example : retainingWallExempt .independentLimbs 2000 false true = true := by decide
example : retainingWallExempt .opinionQualifies 2000 false true = false := by decide
example : retainingWallExempt .independentLimbs 1000 false false = true := by decide
example : retainingWallExempt .opinionQualifies 1000 false false = false := by decide
-- § 6.5: the limit needs an occupancy Permit and yields to express provisions
example : existingLimitApplies true false true false false = true := by decide
example : existingLimitApplies true false false false false = false := by decide
example : existingLimitApplies true false true false true = false := by decide
-- § 32.1
example : offenceCount [1, 1, 1] = 3 := by decide
example : offenceCount [0, 4] = 5 := by decide
-- §§ 32.4 and 32.5
example : ownerDeemedLiable true = false := by decide
example : ownerDeemedLiable false = true := by decide
```

The edition labels and dates in `eds`, the heights and the day counts are supplied test inputs. They exercise both sides of each boundary. The deck and wall heights are the bylaw's own limits, used to test strictness. No reading of the test editions as real Building Code editions is supported.

## What this establishes, and what it does not

- The checks establish that the modelled routing is correct. An implementation:
  - takes a § 6.4 exemption out of the bylaw's gate;
  - requires both conformity and a Permit;
  - honours a Stop Work Order;
  - applies the § 6.5 limit only with all its conditions;
  - selects the Building Code edition by the application date, and returns no edition without one.
- They also establish that the C3 and C6 readings give different results on concrete inputs, so neither can be chosen silently.
- They establish nothing about the content of any provision: whether Work conforms to a code, which code "Building Code" names (C1), which editions exist, the fee amounts, or what § 6.10 requires (C5). A wrong input fact produces a correctly routed but wrong finding, and this layer does not catch that.
- None of contestable points C1 to C15 is settled. The open review below lists them.

## Open review

- C1 to C15, listed in the Rules review. A second reading by a separate model run, and a Layer 6 adjudication of the contestable points, are still to be done. Points an adjudication cannot settle stay as marked contestable points on the affected rules.
- Obtain the original Bylaw No. 11-84 and the amending Bylaw No. 44-13 from the City, and confirm the consolidation against them, before any later work treats it as authoritative. Check § 6.10 first.
- Confirm against the pinned `bc-building-code-2024` source that the Building Code provisions § 4.5 cites state the listed meanings, and which edition was current on March 4, 2025.
- Pin the instruments the bylaw names without numbers or editions before a result relies on them. The Text file lists them.
- Register the block, file its claim once its prerequisites hold receipts, and have an independent reviewer approve these layers.

## Reproduction

Download the consolidation from https://kamloops.civicweb.net/document/204248/ and run `shasum -a 256` on it. The hash must match the Text file (`2254e86c19db525878743907a6f38e4981cb6a65c4521dbb561b06ff89c5bb35`). Append the Lean block above to the Logic block and run `lean` on the result with Lean 4.23.0.
