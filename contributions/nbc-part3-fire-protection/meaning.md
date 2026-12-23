# Part 3 · What the exposure checks establish

Review draft for the [decision procedure](logic.md) and [pinned source](text.md). Concatenate the Lean blocks in logic.md and this file in that order and run Lean 4.23.0 on the result.

| Source | Paired observations | Expected distinction |
| --- | --- | --- |
| 3.2.3.1.(8), EN 218 | One call of ten takes 601 seconds, the others take 600. Change the 601 to 600. | With an unsprinklered storey the first B/C lookup halves distance. The second keeps actual distance. Neither changes the surveyed distance for other articles. |
| 3.2.3.1.(1)–(2), EN 217 | Synthetic 20% cap on 50 m². Compare 10.00 and 10.01 m² corrected demand. | Equality satisfies this comparison. An extra 0.01 m² fails. The cap illustrates arithmetic only. |
| 3.2.3.1.(5), Table A, EN 217–218 | At 1.5 m compare 0.78 and 0.79 m² for a non-sprinklered building. | Only the first fits the table route. Check the separate formula route before rejecting the second. |
| 3.2.3.1.(6)–(7) | Adjacent spaces with full-height separator extending 1.499 versus 1.500 m from the specified face. | The first meets the short-divider definition. Equality does not. Check stacked spaces separately. |
| 3.2.3.10 | All-open-air storage garage at 2.999 and 3 m, or a street-facing storey at street level at 8.999 and 9 m. | Each permission begins at equality. Failure of both returns to ordinary assessment. |
| 3.2.3.11–.13 | A qualifying low-hazard non-loadbearing wall gets rating relief. An exit opening remains exposed. | The wall permission cannot discharge exit protection. Evaluate the exit geometry and exceptions independently. |

```lean
open Exposure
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

These proofs exercise the stated predicates. They do not validate a production evaluator, survey data, table transcription, unmodelled exceptions or local adoption. Independent review still needs a pinned implementation and evidence for the remaining branches.
