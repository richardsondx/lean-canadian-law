# Part 3 · Exposure protection decision procedure

Independent review draft against [NBC 2020, Division B, 3.2.3](text.md), first printing. [Rules](rules.md) supplies the article inventory. No implementation revision was available to compare. This specification returns findings per obligation, never a building permit decision.

## Evaluation order

1. Identify building, compartment, storey, wall, face and openings separately. Record occupancy, sprinkler evidence at each level, survey geometry, response records and applicable reference provisions. Missing evidence leaves the affected branch unresolved. A failed requirement remains visible alongside unresolved ones.
2. For 3.2.3.1.(3)–(4) and .2, compute separate projections for construction and actual opening allowance. Store area in m², aspect ratio and distance in m for each. Reject degenerate projections. Validate compartment boundaries before splitting a face. Retain attic and party-wall findings under .3–.4.
3. Route by .1.(1) and the occupancy headings of B/C or D/E. Do not infer qualifying building protection from a single protected compartment. Apply .1.(8) only to B/C. Match the chosen table, area, ratio where applicable and distance, retaining row, column, notes and source page. An unsupported lookup stays unresolved.
4. Evaluate .10 separately for each face. Under .11 record a construction permission only. For .12 require the specified glazing, absence of building sprinklers and clearance of .7.(5). Apply any permitted increase to the allowance once. Apply .1.(9)–(10) to the demand, retaining the greater-area comparison before the closure addition. Compare corrected demand against allowance without rounding. Independently test .1.(5)–(7) per opening and qualifying pair, preserving the formula alternative and room definitions.
5. Evaluate .5–.9 for wall, projection, cladding and structural duties even when an aggregate limit falls away. Evaluate exit duties under .13 and wall-pair duties under .14, preserving the priority of .13.(1) where it applies and checking .19.(5). Evaluate roof, soffit and canopy conditions under .15–.17. Classify passages and walkways under .18–.20 and independently check outdoor equipment and service lines under .21–.22. Carry every triggered clause and exception into the result. No blanket override propagates from an opening permission.

## Executable predicates

The following Lean 4 definitions cover selected branches only. Callers supply validated facts. Distances are whole millimetres. The lookup result uses half-millimetre units so odd distances retain precision. The response numerator counts only qualifying calls strictly over 600 seconds. Area inputs share one exact unit and the allowance is a whole percentage from an already resolved table lookup.

```lean
namespace Exposure
def lookupHalfMm (mm late total : Nat) (bc unsprinkleredStorey : Bool) : Option Nat :=
  if !bc || !unsprinkleredStorey then some (2 * mm)
  else if total = 0 ∨ late > total then none
  else if 10 * late ≥ total then some mm else some (2 * mm)

def unlimited (mm : Nat) (openGarage streetAtGrade : Bool) : Prop :=
  (openGarage = true ∧ mm ≥ 3000) ∨ (streetAtGrade = true ∧ mm ≥ 9000)

def withinCap (face demand pct : Nat) : Prop :=
  0 < face ∧ pct ≤ 100 ∧ 100 * demand ≤ pct * face
end Exposure
```

Here openGarage includes storage use and every storey being open-air. streetAtGrade requires both street frontage and matching level. withinCap is the ordinary aggregate comparison only. Reject invalid inputs upstream. See [boundary checks](meaning.md).
