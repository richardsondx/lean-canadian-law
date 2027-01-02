# Ottawa permit applications and inspections · Meaning

`ott-building-permits` · Draft for independent review.

[Logic](logic.md)

A conditional request can fail even when the four common checks succeed. The demolition deadline is inclusive. The extra notice survives the choice of ordinary or early notice. Use elapsed days only for a notice actually given after demolition.

Append these checks to the Logic block and run Lean 4.23.0.

```lean
theorem conditionalNeedsPending (a b c d : Bool) :
    filingChecks .conditionalRequest false a b c d = false := by simp [filingChecks]
theorem extraNotice (early : Bool) :
    Notice.demolitionWithinTwoDays ∈ notices early true := by cases early <;> decide
example : notices true false = [.earlyInspection] := by decide
example : demolitionTimely 2 = true ∧ demolitionTimely 3 = false := by decide
example : sectionFor .changeUse = 8 := by decide
```
