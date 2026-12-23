# OBC Part 3 · What the Ontario inherited exposure checks establish

Review draft for the [decision procedure](tor-obc-part3-inherited-logic.md) and the [Ontario inherited Text review](https://github.com/richardsondx/lean-canadian-law/blob/main/contributions/tor-obc-part3-inherited/text.md). [Claim #1955](https://github.com/richardsondx/lean-canadian-law/issues/1955). Concatenate the Lean blocks in the Logic review and this file in that order and run Lean 4.23.0 on the result.

**Review status and reviewer.** This is the Ontario inherited review of the NBC base slice 3.2.3. Richardson (product owner) waived the separate independent reviewer requirement on Dec 23, 2026. Steward (separate model check) is the reviewer. No independent human approval is asserted.

This review indexes and describes only. It reproduces no provision text and no table cells from the Ontario Building Code or the NBC. Every numeric case below is synthetic: it exercises the arithmetic and the branch structure, and it asserts no value from any table in either code.

## Paired observations

| Source | Paired observations | Expected distinction |
| --- | --- | --- |
| 3.2.3.1, response-time correction | One call of ten passes the stated time threshold, the others sit exactly at it. Change the passing call to sit exactly at the threshold. | With an unsprinklered storey, the first unsprinklered-table lookup uses the halved distance input. The second keeps the actual distance. Neither changes the surveyed distance for other articles. |
| 3.2.3.1, aggregate comparison | Synthetic 20% cap on a 50 m² face. Compare 10.00 and 10.01 m² of corrected demand. | Equality satisfies this comparison. An extra 0.01 m² fails. The cap illustrates arithmetic only; it comes from no table. |
| 3.2.3.1, individual openings | A single opening just under and just over a candidate concentration limit, in a non-sprinklered building inside the stated distance range. | The table route and the formula route are alternatives. Failing one route settles nothing until the other route is checked. |
| 3.2.3.1, spacing between openings | Adjacent spaces with a full-height separator extending just short of, and exactly to, the stated reach from the specified face. | The short-divider definition holds on one side of the boundary and fails at equality. Check stacked spaces separately. |
| 3.2.3.10 | An all-open-air storage garage just under and exactly at its stated distance, or a street-facing storey at street level just under and exactly at its stated distance. | Each permission begins at equality. Failure of both returns the face to ordinary assessment. |
| 3.2.3.11–.13 | A qualifying low-hazard non-loadbearing wall gets rating relief. An exit opening on the same face remains exposed. | The wall permission cannot discharge exit protection. Evaluate the exit geometry and exceptions independently. |
| Inheritance, whole slice | One in-scope article carries an Ontario amendment mark in the Compendium; the rest line up with the base. | The marked article leaves the inherited scope and needs its own Ontario scoping. The rest stay inherited. The inherited count drops by exactly that article. |

```lean
open OntarioExposure
example : lookupHalfMm 3001 1 10 true true = some 3001 := by decide
example : lookupHalfMm 3001 0 10 true true = some 6002 := by decide
example : lookupHalfMm 3001 1 11 true true = some 6002 := by decide
example : lookupHalfMm 3001 0 0 true true = none := by decide
example : lookupHalfMm 3001 2 1 true true = none := by decide
theorem otherTables (d n t : Nat) (s : Bool) :
    lookupHalfMm d n t false s = some (2*d) := by simp [lookupHalfMm]
theorem protectedStoreys (d n t : Nat) (b : Bool) :
    lookupHalfMm d n t b false = some (2*d) := by simp [lookupHalfMm]
example : withinCap 5000 1000 20 := by unfold withinCap; decide
example : ¬ withinCap 5000 1001 20 := by unfold withinCap; decide
example : unlimited 3000 true false := by unfold unlimited; decide
example : ¬ unlimited 2999 true false := by unfold unlimited; decide
example : unlimited 9000 false true := by unfold unlimited; decide
example : ¬ unlimited 8999 false true := by unfold unlimited; decide
```

## What these checks establish, and what they do not

- The proofs exercise the stated predicates: the halving branch and its two guards, the call-share boundary at exactly one tenth of calls, the invalid-input cases, the aggregate comparison at and past equality, and the two distance permissions at and below their thresholds.
- They establish that the Ontario inherited procedure keeps the base branch structure: sprinkler family first, occupancy heading second, corrections applied to the stated side of the comparison only, and permissions evaluated per face with no blanket override.
- They do not validate a production evaluator, survey data, table transcription in either code, the unmodelled exceptions, or the inheritance spot-check itself. The spot-check rests on the Text layer; this file consumes its result.
- They do not establish that the 2024 Compendium carries any given article unchanged. That is a page-by-page check against the Compendium, recorded in the Text review, and it stays open until the reviewer completes it.
- No Lean build was run for this draft. The examples above are carried over from the base Logic and Meaning reviews with the namespace renamed, and they stand as review text until a pinned implementation runs them.
