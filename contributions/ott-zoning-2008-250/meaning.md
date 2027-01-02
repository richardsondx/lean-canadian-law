# Ottawa R1 height and yards · Meaning

`ott-zoning-2008-250` · Draft for independent review.

[Logic](logic.md)

Findings retain the order height, front, corner side, rear, interior side. A hypothetical 5 m yard at equality meets the floor. One millimetre short fails even when height meets the ceiling. Unknown and inapplicable fields stay distinct.

Append these checks to the Logic block and run Lean 4.23.0.

```lean
theorem exactYard (n : Nat) : yardCheck (.measured n n) = .within := by simp [yardCheck]
theorem shortYard (n : Nat) : yardCheck (.measured (n+1) n) = .breach := by simp [yardCheck]
example : screen (r1AorAAHeight (some true)) (some 8500)
    (.measured 5000 5000) .absent (.measured 5000 4999) .unknown =
    [.within, .within, .skip, .breach, .review] := by decide
example : r1AorAAHeight none = none := by decide
example : r1AorAAHeight (some false) = some 11000 := by decide
```
