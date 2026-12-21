# NBC 2020 · Part 9 · Spatial separation — meaning review draft

## Reading and evidence

The [text index](text.md) pins both first-printing PDFs and identifies the relevant pages. This draft records a proposed reading of Division B 9.10.14 and 9.10.15. The English PDF fingerprint was checked against the index. Independent French-language comparison and correspondence to a pinned Lean implementation remain to be completed before acceptance. No successful proof or translation equivalence is claimed.

The operative distinction is the object being limited. Article 9.10.14.4 addresses unprotected openings for buildings outside the houses subsection. Article 9.10.15.4 addresses glazed openings for houses. The latter is not restricted to unprotected openings merely because the preceding subsection uses that term. The separate construction provisions address the face and walls above it enclosing an attic or roof space. A passing opening-area calculation alone does not establish construction compliance.

## Interpretation choices

- Read 9.10.15.1.(1)(a) and (b) as alternative applicability paths. The first requires dwelling units only and no unit above another. The second includes houses with a secondary suite and common spaces. Establish Part 9 applicability separately. A stacked apartment building does not qualify under (a) merely because it contains dwellings.
- Under 9.10.15.2.(1)(b)(iii) and (2), use of individual portions is conditional on the table method and the single-room restriction. The 2 m threshold in (2) is actual distance under the exception in 9.10.15.3.(1). Under 9.10.15.4.(2), select the area row using the sum of all portions, then use each portion's distance to find the percentage and apply it to that portion's area. Note A-9.10.15.4.(2) illustrates this calculation and confirms that the opaque part of a door is excluded from the glazing area.
- The fire-response reduction in 9.10.15.3.(1) requires both the response-time frequency condition and at least one unsprinklered storey. The time runs from notification receipt to arrival of the first vehicle. The time must exceed 10 min in at least 10% of calls. The reduction does not apply to 9.10.15.2.(2), 9.10.15.4.(3), or 9.10.15.5.(13).
- Article 9.10.15.4.(1) allows the table, Subsection 3.2.3, or the squared-distance route when distance is at least 1.2 m. The calculation is an upper bound in m² with distance in m. Subsection 3.2.3 has its own conditions. Paragraph (6) concerns the dwelling face facing the qualifying detached garage or accessory building. It does not exempt every face of either building. Paragraph (7) permits up to twice the ordinary area for the specified glass blocks or for a sprinklered building with all relevant adjacent rooms sprinklered, including closets, bathrooms and attached garages.
- The individual or grouped opening constraint in 9.10.15.4.(3) is additional to the aggregate limit. The exceptions for sprinklered buildings and qualifying 0.35 m² openable windows must be established. Paragraphs (4) and (5) define the horizontal or vertical spacing and the grouping of spaces. A short full-height partition can leave adjacent spaces treated as a single room.
- Under 9.10.15.5.(2) and (3), 45 min is a minimum rating in both distance bands. Each listed cladding or assembly route has its own combined requirements. A rating alone cannot satisfy the whole route. The reciprocal detached-building exception in (4) requires all three property and occupancy conditions. Projections and soffits have separate restrictions in (5)–(12). Paragraph (13) concerns heavy timber and steel columns at distance at least 3 m.

## Worked checks

| Supplied facts | Scoped result | Basis |
| --- | --- | --- |
| 30 m² face, 1.5 m distance, no adjustment or exception | Table allows 9%, or 2.7 m². A 1.36 m² individual opening or group exceeds the 1.35 m² limit. | Table 9.10.15.4 and (3) |
| 40 m² face, 2 m distance, no adjustment | Table allows 11%, or 4.4 m². The (3) limit is 2.2 m² when applicable. | Table 9.10.15.4 and (3) |
| First vehicle arrives after 10 min in 10% of calls; one storey unsprinklered | Half-distance rule applies to ordinary inputs. Exactly 10 min would not meet the time condition. | 9.10.15.3.(1) |
| Applicable distance 0.6 m | The (3) construction band applies, subject to exceptions. At 0.59 m the (2) band applies. At 1.2 m neither band applies. | 9.10.15.5.(2)–(4) |
| Applicable distance 0.45 m, no public way | The projecting-soffit restriction applies. The permission for a face toward a public way requires a separate check. | 9.10.15.5.(8)–(10) |

The numerical examples assume the stated distance is the applicable input and that no unmentioned exception applies. They test the reading of particular clauses and do not decide a real project.

## Open review

Compare the French text at the pinned pages against each branch, especially the response-time frequency, alternatives, and the scope of the detached-building and sprinkler exceptions. Check table cells, units, notes and any interpolation against both PDFs. Review the exact implementation and its tests against these readings once a revision is pinned. Check provincial adoption, amendments, effective dates and local requirements independently. The national baseline alone cannot determine the governing requirements for a project.

## Executable table checks

Run this block with Lean 4.23.0. It tests two exact keys in Table 9.10.15.4 and the portion calculation under Sentence (2). Missing keys return none. At fixed area and percentage, increasing glazing cannot reverse a failed comparison.

```lean
namespace House
-- Exact table keys only, whole face in m² and distance in mm.
def pct : Nat → Nat → Option Nat
  | 30, 1500 => some 9
  | 40, 4000 => some 32
  | _, _ => none
-- Portion and glazing in cm².
def checkPortion (wholeM2 distance portion glazing : Nat) : Option Bool := do
  if portion = 0 ∨ portion > wholeM2 * 10000 then none
  else
    let p ← pct wholeM2 distance
    return decide (100 * glazing ≤ p * portion)
example : checkPortion 40 4000 200000 64000 = some true := by decide
example : checkPortion 40 4000 200000 64001 = some false := by decide
example : checkPortion 20 4000 200000 64000 = none := by decide
example : checkPortion 30 1500 300000 27000 = some true := by decide
example : checkPortion 30 1500 300000 27001 = some false := by decide
theorem moreCannotRescue (p a x y : Nat)
    (fail : p * a < 100 * x) (more : x ≤ y) : p * a < 100 * y :=
  Nat.lt_of_lt_of_le fail (Nat.mul_le_mul_left 100 more)
end House
```
