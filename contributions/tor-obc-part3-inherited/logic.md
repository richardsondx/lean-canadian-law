# OBC Part 3 · Exposure protection decision procedure · Ontario inherited Logic review

Ontario inherited review draft against [OBC 2024, Division B, 3.2.3](https://github.com/richardsondx/lean-canadian-law/blob/main/contributions/tor-obc-part3-inherited/text.md), inherited from the NBC 2020 base slice. [Claim #1955](https://github.com/richardsondx/lean-canadian-law/issues/1955). The Rules review for this block supplies the article inventory. No Ontario implementation revision was available to compare. This specification returns findings per obligation, never a building permit decision.

**Review status and reviewer.** This is the Ontario inherited review of the NBC base slice 3.2.3. Richardson (product owner) waived the separate independent reviewer requirement on Dec 23, 2026. Steward (separate model check) is the reviewer. No independent human approval is asserted.

This review indexes and describes only. It reproduces no provision text and no table cells from the Ontario Building Code or the NBC. Table subjects and article numbers are the only table content named.

## Evaluation order

1. Identify building, compartment, storey, wall, face and openings separately. Record occupancy, sprinkler evidence at each level, survey geometry, response records and applicable reference provisions. Missing evidence leaves the affected branch unresolved. A failed requirement remains visible alongside unresolved ones.
2. Confirm inheritance first: each article and table in scope must carry no Ontario amendment mark and must line up with the base heading, numbering and table title. An item that fails this step leaves the inherited procedure and is reported as a scoping gap, never evaluated under base rules.
3. For 3.2.3.1 and 3.2.3.2, compute separate projections for construction and for actual opening allowance. Store area in square metres, aspect ratio and distance in metres for each. Reject degenerate projections. Validate compartment boundaries before splitting a face. Retain attic and party-wall findings under 3.2.3.3 and 3.2.3.4.
4. Route by 3.2.3.1 and the occupancy headings of the four aggregate tables: the unsprinklered pair or the sprinklered pair. Do not infer qualifying building protection from a single protected compartment. Apply the response-time correction only to the unsprinklered pair. Match the chosen table, area, ratio where applicable and distance, retaining row, column, notes and source location. An unsupported lookup stays unresolved.
5. Evaluate the permissions in 3.2.3.10 to 3.2.3.12 separately for each face. The street and garage permissions can remove the aggregate limit for that face. The low-hazard industrial permission records a construction permission only. The doubling permission requires the specified glazing, absence of building sprinklers and clearance of the face construction condition it names; apply any permitted increase to the allowance once. Apply the temperature correction and the closure equivalent-area addition to the demand, retaining the greater-area comparison before the closure addition. Compare corrected demand against allowance without rounding. Independently test the individual-opening, spacing and stacked-space rules per opening and per qualifying pair, preserving the formula alternative and the room definitions.
6. Evaluate 3.2.3.5 to 3.2.3.9 for wall, projection, cladding and structural duties even when an aggregate limit falls away. Evaluate exit duties under 3.2.3.13 and wall-pair duties under 3.2.3.14, preserving the priority of 3.2.3.13 where it applies. Evaluate roof, soffit and canopy conditions under 3.2.3.15 to 3.2.3.17. Classify passages and walkways under 3.2.3.18 to 3.2.3.20 and independently check outdoor equipment and service lines under 3.2.3.21 and 3.2.3.22. Carry every triggered clause and exception into the result. No blanket override propagates from an opening permission.

## Executable predicates

The following Lean 4 definitions cover selected branches only. Callers supply validated facts. Distances are whole millimetres. The lookup result uses half-millimetre units so odd distances retain precision. The response numerator counts only qualifying calls strictly over the stated time threshold. Area inputs share one exact unit and the allowance is a whole percentage from an already resolved table lookup.

```lean
namespace OntarioExposure
def lookupHalfMm (mm late total : Nat) (bc unsprinkleredStorey : Bool) : Option Nat :=
  if !bc || !unsprinkleredStorey then some (2 * mm)
  else if total = 0 ∨ late > total then none
  else if 10 * late ≥ total then some mm else some (2 * mm)

def unlimited (mm : Nat) (openGarage streetAtGrade : Bool) : Prop :=
  (openGarage = true ∧ mm ≥ 3000) ∨ (streetAtGrade = true ∧ mm ≥ 9000)

def withinCap (face demand pct : Nat) : Prop :=
  0 < face ∧ pct ≤ 100 ∧ 100 * demand ≤ pct * face
end OntarioExposure
```

Here openGarage includes storage use and every storey being open-air. streetAtGrade requires both street frontage and matching level. withinCap is the ordinary aggregate comparison only. The distance constants in `unlimited` restate the permission thresholds as the base Logic review states them; a reviewer must confirm them against the Compendium before treating this block as an Ontario result. Reject invalid inputs upstream. See the boundary checks in the Meaning review for this block.

## Limits

- The predicates model three branches: the response-time distance correction, the two unlimited-openings permissions, and the aggregate percentage comparison. The individual-opening table and formula routes, the spacing tests, the face construction table, and Articles 3.2.3.3 to 3.2.3.9 and 3.2.3.13 to 3.2.3.22 are specified in prose above and stay unmodelled here.
- A table lookup enters this procedure as an already resolved percentage. Transcription of any table, in the base or in the Compendium, is outside this file.
- Inheritance is an input fact, established by the Text layer spot-check. This procedure consumes it; it does not prove it.
