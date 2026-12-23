# Ottawa permit applications and inspections · Logic

`ott-building-permits` · Draft for independent review.

[Rules](rules.md)

Use the cited consolidation only. Classify one filing at a time after matching Schedule A. Fees, plans, prescribed inspection stages and proper service require external verification. This checks routing and notices, never permission to occupy.

```lean
inductive Filing where
  | construction | partialBuild | demolition | changeUse | conditionalRequest
  deriving DecidableEq

def sectionFor : Filing → Nat
  | .construction => 5
  | .partialBuild => 6
  | .demolition => 7
  | .changeUse => 8
  | .conditionalRequest => 9

def filingChecks (f : Filing) (pending certified info fees submitted : Bool) : Bool :=
  certified && info && fees && submitted && (f != .conditionalRequest || pending)

inductive Notice where
  | completion | earlyInspection | demolitionWithinTwoDays
  deriving DecidableEq

def notices (early demolished : Bool) : List Notice :=
  [if early then .earlyInspection else .completion] ++
  (if demolished then [.demolitionWithinTwoDays] else [])

def siteInspectionTriggered (properNoticeReceived : Bool) := properNoticeReceived
def demolitionTimely (elapsedDays : Nat) := decide (elapsedDays ≤ 2)
```
