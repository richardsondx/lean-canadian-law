# OBC 2024 Part 9 spatial separation — Rules review

Reviewed Division B, Subsections 9.10.14 and 9.10.15 of the 2024 Ontario Building Code Compendium, against the source indexed in the Text file for this block (`text.md`, pushed to branch `text/tor-obc-part9-spatial-separation`, commit `2c763017a4771148b1a0be7b5a75e436a20b1008`). Articles in scope: 9.10.14.1 to 9.10.14.6, including 9.10.14.3 Reserved and 9.10.14.3A, and 9.10.15.1 to 9.10.15.5, including 9.10.15.3 Reserved and 9.10.15.3A. Tables in scope: 9.10.14.4, 9.10.14.5 and 9.10.15.4. This is the source side of the review. Rule-by-rule conformance and Lean execution remain pending an accessible implementation revision. This record indexes and describes the provisions only. It reproduces no provision text and no table cells. The Building Code is © King's Printer for Ontario, 2024. [Claim #1932](https://github.com/richardsondx/lean-canadian-law/issues/1932) · Registered block `tor-obc-part9-spatial-separation`

Reviewer status, stated plainly: Richardson (product owner) waived the separate independent reviewer requirement on Dec 23, 2026. The claim gate closed claim #1932 on Dec 22, 2026 because the registered holder is the claim author. Steward (separate model check) is the reviewer. No independent human approval is asserted.

## What this layer checks

The Rules layer states the expected behaviour an implementation must match, provision by provision, before any code is judged. It checks four things, in order:

1. Which subsection applies: 9.10.15 for houses, 9.10.14 for the remaining buildings.
2. How the exposing building face is identified and measured, and which limiting distance applies to it.
3. Which opening limit applies to that face, under which route, and whether the measured openings stay within it.
4. Which construction requirements apply to that face, kept separate from the opening limit.

A pass on one check supplies no evidence for another. In particular, a passing opening-area check does not establish construction compliance, and a construction pass does not cure an opening failure.

## Typed quantities

An implementation for this block needs these quantities as distinct typed fields. Mixing any two of them is a defect this layer is meant to catch.

| Quantity | Unit or type | Used by |
| --- | --- | --- |
| Limiting distance, actual | metres, measured for the face in question | Face geometry in 9.10.14.2 and 9.10.15.2, exception checks that are stated on actual distance, projection and soffit checks |
| Limiting distance, applicable | metres, after any adjustment that a provision in scope calls for | Table lookup, opening routes, construction bands |
| Exposing building face area | square metres, for the whole face or for a portion where portions are permitted | Table row selection, percentage-to-area conversion |
| Permitted opening percentage | percent, an output of a table lookup or of another route, never a measured fact | Conversion to a permitted opening area |
| Aggregate unprotected opening area | square metres, buildings subsection | Comparison against the permitted area under 9.10.14.4 |
| Aggregate glazed opening area | square metres, houses subsection | Comparison against the permitted area under 9.10.15.4 |
| Individual or grouped opening area | square metres | Concentration and spacing checks, kept separate from the aggregate check |
| Fire-resistance rating | minutes or hours, as a required minimum for a face or component | Construction checks under 9.10.14.5 and 9.10.15.5 |
| Construction and cladding outputs | categories selected by the construction provisions | Construction checks, recorded separately from the rating |
| Route selected | one of: table route, Subsection 3.2.3 route, limiting-distance-squared route | Opening checks in both subsections; the route and its eligibility conditions are recorded with the result |

Percentages and areas stay separate fields throughout. A permitted percentage is converted to a permitted area only by multiplying it by the face area, or by the portion area where the portion method applies.

## Ontario differences from the NBC 2020 baseline

These differences come from the Text file for this block. They change the structure an implementation must follow, so they are rules of this layer, not background.

- Ontario adds Article 9.10.14.3A and Article 9.10.15.3A, on inadequate firefighting facilities, in both subsections. The NBC baseline has no .3A article in this scope.
- Ontario reserves Article .3 in both subsections. The NBC baseline Article .3, on fire department response time, has no Ontario counterpart in this scope. An implementation must not import the NBC response-time treatment into Ontario .3, and must not treat .3A as a renumbering of it. The conditions and effect of .3A are read from the Ontario text itself, in its own article.
- Ontario adds Article 9.10.14.6, on minor openings in the exposing building face, for the buildings subsection. The NBC baseline ends Subsection 9.10.14 at Article .5 and carries its minor-opening material inside Article 9.10.14.4. In Ontario the minor-opening check for buildings lives in .6, and the minor-opening material for houses stays inside 9.10.15.4. The two are not merged.
- Ontario prints one Table 9.10.14.4, with two occupancy panels, and one Table 9.10.14.5. The NBC baseline splits the corresponding material into Tables 9.10.14.4.-A and 9.10.14.4.-B, and Tables 9.10.14.5.-A and 9.10.14.5.-B. An implementation keyed to the NBC split tables does not match the Ontario table structure.
- The two panels of Table 9.10.14.4 cover different occupancy groups: one panel covers residential, business and personal services, and low-hazard industrial occupancies; the continued panel covers mercantile and medium-hazard industrial occupancies. Selecting the panel is part of the lookup, before any percentage is read.
- Table 9.10.15.4 keeps the NBC number and subject. The Text file records that a cell-by-cell difference check between the Ontario panel layout and the NBC baseline is still owed by the next reviewer. No cell value from either code is carried into this review.

## Applicability and measurement

| Provision | Required behaviour |
| --- | --- |
| 9.10.15.1 | Start here. Apply the houses subsection to the dwelling-only configuration and vertical arrangement it describes, and separately to the secondary-suite case including common spaces. Part 9 applicability itself is established outside this block. |
| 9.10.14.1 | Apply the buildings subsection to the remaining buildings. Preserve the detached garage and accessory building provisions that appear in 9.10.14.4, 9.10.14.5 and 9.10.15.5, each with its own conditions. |
| 9.10.14.2 and 9.10.15.2 | Identify the exposing building face and its area and location under the face-geometry article of the applicable subsection. Record the face area, the actual limiting distance, and any portion split the provision permits, as separate fields. Do not substitute a face, plane or distance taken from the other subsection. |
| 9.10.14.3 and 9.10.15.3 | Reserved. These articles impose no rule in this scope. An implementation that attaches a requirement to either article fails this layer. |
| 9.10.14.3A and 9.10.15.3A | Apply the inadequate firefighting facilities article of the applicable subsection on its own terms. Record whether its conditions are met, and which downstream checks it affects, as facts separate from the actual limiting distance. Do not derive its conditions or its effect from the NBC response-time article. |

## Opening limits

- **Buildings, 9.10.14.4 and Table 9.10.14.4.** The aggregate cap concerns unprotected openings. Three routes are in scope: the table route, a route through Subsection 3.2.3, and a conditional limiting-distance-squared route. The implementation records which route was used and checks that route's own eligibility conditions before applying it. On the table route, it selects the occupancy panel first, then reads the permitted percentage for the face area and limiting distance, then converts that percentage against the face area. The mercantile and medium-hazard industrial split is preserved on every route where the provision draws it.
- **Houses, 9.10.15.4 and Table 9.10.15.4.** The aggregate cap concerns glazed openings. It is a different object from unprotected openings, and the houses table is a different table from Table 9.10.14.4. The same three route shapes are in scope: the houses table, Subsection 3.2.3, or the conditional limiting-distance-squared route. Where the table is applied by portion, the area used to select the row and the area the resulting percentage is applied to are recorded separately, following the portion method the Text file flags for the next reviewer.
- **Minor openings.** Buildings: Article 9.10.14.6, as its own check with its own conditions. Houses: the minor-opening sentences inside 9.10.15.4. Neither check is folded into the aggregate cap of the other subsection, and neither replaces the aggregate check of its own subsection unless the provision itself says so.
- **Exceptions and conditions.** Every exception is recorded by article and sentence, with the check it affects. An exception that relieves one check, for example a garage or accessory building orientation case, is not generalised to other faces, other buildings, or the construction check.

## Construction requirements

- **Buildings, 9.10.14.5 and Table 9.10.14.5.** Construction requirements for the exposing building face, and for walls above it, are selected from the single Ontario table, using the inputs that table is formed on, which include the permitted opening percentage produced by the opening check. Rating, construction and cladding are three separate outputs. A result that reports only one of them is incomplete.
- **Houses, 9.10.15.5.** House construction is checked under its own article, not under Table 9.10.14.5. The Text file flags that the rating obligation in the houses subsection is switched by limiting-distance bands. An implementation therefore records which band the applicable limiting distance falls in, and applies that band's requirements. Importing the buildings table into the houses check fails this layer.
- **Projections and soffits.** Where the construction articles address projections or soffits, those checks are evaluated separately from the face rating, construction and cladding outputs, with their own distance inputs and exceptions.

## Checks for the implementation revision

These checks use test inputs supplied by the reviewer. The percentage in each check is a test input, not a value read from any Ontario table, and no table cell is reproduced here.

| Input or boundary | Expected reading |
| --- | --- |
| Face area 40 m², test percentage 10%, aggregate openings 4.0 m² | Permitted area is 10% of 40 m², which is 4.0 m². An aggregate of exactly 4.0 m² meets the cap. An aggregate of 4.01 m² fails it. |
| Same face, test percentage 10%, portion method with a 20 m² portion | The percentage is applied to the portion area for that portion's cap: 10% of 20 m² is 2.0 m². The row selection input and the portion area stay separate fields. |
| Buildings face and houses face with identical area and distance | Two separate checks run: unprotected openings against 9.10.14.4 for the buildings face, glazed openings against 9.10.15.4 for the houses face. Neither result is evidence for the other. |
| Article cited as 9.10.14.3 or 9.10.15.3 | No rule is applied. Both articles are Reserved in Ontario. Any requirement sourced to them is rejected at this layer. |
| Inadequate firefighting facilities raised | The check is routed to 9.10.14.3A or 9.10.15.3A of the applicable subsection. It is not routed to Article .3, and no NBC response-time condition is substituted for the Ontario conditions. |
| Minor opening in a buildings face | Checked under 9.10.14.6. A minor opening in a houses face is checked under the minor-opening material inside 9.10.15.4. The two checks are not merged. |
| Construction check for a house | Run under 9.10.15.5 with its limiting-distance bands. Table 9.10.14.5 is not consulted. For a building, Table 9.10.14.5 is consulted and rating, construction and cladding are reported separately. |
| Route not recorded, or eligibility unchecked | The opening result is unresolved, not a pass. The route, its eligibility facts, and the inputs in metres and square metres are part of the result. |
| Unavailable inputs, or a table position with no numeric entry | The result stays unresolved for that check. The implementation records what is missing instead of interpolating, guessing a percentage, or treating a non-numeric table position as zero. |

## Limits

- This review describes the Ontario provisions at the level of subjects, structure, quantities and routes. It does not reproduce provision wording or table cells, so it cannot by itself settle a value that depends on a cell. Cell values are read in the Compendium itself.
- The cell-by-cell difference check between the Ontario tables and the NBC split tables is still owed, as the Text file records. Until it is done, no claim is made that an Ontario cell matches or differs from a specific NBC cell.
- Amendments after the Compendium edition, effective dates, and local requirements, including Toronto requirements, are checked separately before this review is applied to a project.
- No Lean implementation revision is pinned for this block. Conformance of any implementation to the behaviour above remains to be checked against a pinned revision.
- Scope stops at the end of Subsection 9.10.15. Subsection 9.10.16, Fire Blocks, is out of scope. Table notes and cross-references travel with their parent provisions and are checked there.
