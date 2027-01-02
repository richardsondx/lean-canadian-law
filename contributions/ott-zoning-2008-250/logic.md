# Ottawa R1 height and yards · Logic

`ott-zoning-2008-250` · Draft for independent review.

[Rules](rules.md)

Historical 2008-250 R1 screen only. Supply resolved limits in millimetres after checking maps, endnotes, exceptions and alternative yards. Do not infer applicable law from an address. Excludes use, coverage and lot eligibility.

```lean
def r1AorAAHeight (in342 : Option Bool) : Option Nat :=
  in342.map fun inside => if inside then 8500 else 11000

inductive Yard where
  | absent | unknown | measured (required actual : Nat)
inductive Finding where
  | skip | review | within | breach
  deriving DecidableEq

def yardCheck : Yard → Finding
  | .absent => .skip
  | .unknown => .review
  | .measured floor actual => if floor ≤ actual then .within else .breach

def screen (ceiling height : Option Nat) (front corner rear interior : Yard) :=
  let h := match ceiling, height with
    | some m, some a => if a ≤ m then Finding.within else .breach
    | _, _ => Finding.review
  h :: [front, corner, rear, interior].map yardCheck
```
