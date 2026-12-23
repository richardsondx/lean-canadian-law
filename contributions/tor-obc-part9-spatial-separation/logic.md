# OBC 2024 · Part 9 · Spatial separation — logic review draft

Scope is Division B 9.10.14 and 9.10.15 of the 2024 Ontario Building Code Compendium. The source, article list, table locations and Ontario differences are in the Text file for this block (`text.md`, branch `text/tor-obc-part9-spatial-separation`, commit `2c763017a4771148b1a0be7b5a75e436a20b1008`). This is a proposed decision procedure for review. It indexes and describes the provisions only, reproduces no provision text and no table cells, and asserts no Lean theorem and no implementation revision. The Building Code is © King's Printer for Ontario, 2024. [Claim #1932](https://github.com/richardsondx/lean-canadian-law/issues/1932) · Registered block `tor-obc-part9-spatial-separation`

Reviewer status, stated plainly: Richardson (product owner) waived the separate independent reviewer requirement on Dec 23, 2026. The claim gate closed claim #1932 on Dec 22, 2026 because the registered holder is the claim author. Steward (separate model check) is the reviewer. No independent human approval is asserted.

## Typed inputs

The procedure runs on typed inputs. A missing input produces an unresolved result for the affected step, never a default value.

| Input | Type |
| --- | --- |
| Part 9 applicability | established externally, or unknown |
| Building classification for 9.10.15.1 versus 9.10.14.1 | houses branch, buildings branch, or unknown |
| Exposing building face area | square metres, whole face and, where permitted, per portion |
| Limiting distance, actual | metres |
| Limiting distance, applicable | metres, after any adjustment a provision in scope calls for |
| Aggregate unprotected opening area | square metres, buildings branch only |
| Aggregate glazed opening area | square metres, houses branch only |
| Individual or grouped opening areas | square metres |
| Occupancy group of the face | selects the panel of Table 9.10.14.4 on the buildings table route |
| Route selected for the opening check | table, Subsection 3.2.3, or limiting-distance-squared |
| Permitted opening percentage | percent, an output of the selected route, not an input fact about the building |
| Conditions under 9.10.14.3A or 9.10.15.3A | met, not met, or unknown |
| Construction inputs | applicable limiting distance, permitted opening percentage where the construction provision uses it, face and above-face wall identity |

## Select and measure

1. Establish Part 9 applicability externally. If it is not established, stop with an unresolved result. This block does not decide it.
2. Classify under 9.10.15.1 first. Use the houses branch for the dwelling-only configuration and vertical arrangement that article describes, and separately for the secondary-suite case including common spaces. Otherwise use the buildings branch under 9.10.14.1. Preserve an unknown result if classification facts are missing. Preserve the detached garage and accessory building provisions in 9.10.14.4, 9.10.14.5 and 9.10.15.5 as separate conditional checks, each on its own conditions.
3. Measure the face under the .2 article of the selected branch. Record the exposing building face area, the actual limiting distance, and any permitted portion split. Keep actual and applicable limiting distance as separate fields from this step onward.
4. Handle Article .3 by doing nothing. In both Ontario subsections .3 is Reserved and contributes no condition, no adjustment and no exception. Any step that waits for an input from .3 is a defect in the procedure.
5. Evaluate .3A of the selected branch on its own terms. Record its conditions as met, not met, or unknown, and record which later steps it affects, following that article itself. Do not substitute the NBC baseline response-time conditions: the NBC Article .3 they belong to is the article Ontario reserved. If the .3A facts are unknown, every step it affects returns unresolved.

## Openings: buildings branch

6. Keep the object straight: this branch limits unprotected openings. Glazed opening area from the houses branch is not an input here.
7. Check minor openings under 9.10.14.6 as a separate step with its own conditions. Record its result separately from the aggregate result in the next step.
8. Select a route for the aggregate check under 9.10.14.4: Table 9.10.14.4, Subsection 3.2.3, or the conditional limiting-distance-squared route. Check the eligibility conditions of the selected route first. An ineligible route returns unresolved for that route, not a pass and not a silent switch to another route.
9. On the table route, select the occupancy panel before reading any value: the panel covering residential, business and personal services, and low-hazard industrial occupancies, or the continued panel covering mercantile and medium-hazard industrial occupancies. Then take the permitted percentage for the recorded face area and applicable limiting distance. Convert: permitted area in square metres equals the permitted percentage applied to the face area. Where the provision permits portions, select the row input and the portion area as the provision directs, and apply the percentage to the portion.
10. On the limiting-distance-squared route, preserve the mercantile and medium-hazard industrial split that 9.10.14.4 draws, and keep the input in metres and the output in square metres. On the Subsection 3.2.3 route, hand the check to that subsection with its own conditions, and record the hand-off in the result.
11. Compare the measured aggregate unprotected opening area with the permitted area. At or below the permitted area the aggregate check passes. Above it, it fails. Record any exception by article and sentence, and the single check it affects.

## Openings: houses branch

12. Keep the object straight: this branch limits glazed openings. Unprotected opening area from the buildings branch is not an input here, and Table 9.10.14.4 is not consulted.
13. Keep the minor-opening material inside 9.10.15.4 with this branch. It is evaluated as part of this article's checks, not under 9.10.14.6.
14. Select a route under 9.10.15.4: Table 9.10.15.4, Subsection 3.2.3, or the conditional limiting-distance-squared route. Check eligibility for the selected route before applying it, as in step 8.
15. On the table route, take the permitted percentage for the recorded face area and applicable limiting distance from Table 9.10.15.4. Where the table is applied by portion, use the sum-based row selection and per-portion application described in the Rules review: the row is selected on the total face area, and each portion's percentage is applied to that portion's area.
16. Compare the measured aggregate glazed opening area with the permitted area, as in step 11. Record exceptions by article and sentence, limited to the check they affect.

## Construction and projections

17. Run construction as a separate procedure after the opening check, in the same branch. Never let an opening pass stand in for a construction result, or the reverse.
18. Buildings branch: select the requirements from the single Ontario Table 9.10.14.5 under 9.10.14.5, using the inputs that table is formed on, including the permitted opening percentage produced by step 9 or its route equivalent. Report three outputs separately: fire-resistance rating, construction, and cladding. Apply the outputs to the face and to the walls above it that the article covers.
19. Houses branch: run 9.10.15.5 directly, without Table 9.10.14.5. Determine which limiting-distance band the applicable limiting distance falls in, because the rating obligation is switched by those bands. Apply that band's requirements to the face and to the walls above it that the article covers. A distance exactly on a band boundary is decided by the band wording in the Compendium, read at review time. This procedure does not guess the boundary treatment.
20. Evaluate projections and soffits, where the construction article of the branch addresses them, as their own steps with their own distance inputs and exceptions. Record each result separately from the face outputs in steps 18 and 19.
21. Stop at the end of Subsection 9.10.15. Subsection 9.10.16, Fire Blocks, is out of scope. Carry table notes and cross-references with their parent provisions.

## Boundary checks

These checks use reviewer-supplied test inputs. Percentages below are test inputs, not values read from any Ontario table, and no table cell is reproduced here.

- Aggregate boundary: face area 40 m², test permitted percentage 10%, permitted area 4.0 m². An aggregate opening area of 4.0 m² passes the comparison in steps 11 and 16. An aggregate of 4.01 m² fails it. The comparison is the same in both branches. Only the object measured differs: unprotected openings for buildings, glazed openings for houses.
- Portion arithmetic: whole face 40 m² split into two 20 m² portions, test permitted percentage 10% for one portion. That portion's cap is 2.0 m². Checking the portion against 10% of the whole 40 m², which would give 4.0 m², is the specific error the portion step exists to prevent.
- Reserved article: a procedure run that produces any condition, adjustment or exception sourced to 9.10.14.3 or 9.10.15.3 fails review, whatever its other results. Both articles are Reserved in Ontario.
- Wrong-article routing: a firefighting-facilities condition routed to Article .3, or evaluated using the NBC response-time conditions, fails review. The only route in this block is .3A of the applicable subsection, on its own terms.
- Wrong-table routing: a houses construction check that consults Table 9.10.14.5 fails review, and a buildings opening check that consults Table 9.10.15.4 fails review. Table identity is part of the result.
- Unknown inputs: a run with classification, .3A facts, or route eligibility unknown returns unresolved for the affected steps and keeps the unaffected steps' results. It never converts an unknown into a pass.

## Limits

- This procedure covers the scoped branches only. It does not certify an installation, a building plan, or compliance of a real project.
- Values that depend on table cells are read in the Compendium at review time. This draft deliberately carries no cell values, so a run of this procedure against a real face still needs the tables themselves.
- The cell-by-cell difference check between the Ontario tables and the NBC split tables is still owed, as the Text file records. This procedure assumes the Ontario table structure only: one Table 9.10.14.4 with two occupancy panels, one Table 9.10.14.5, and Table 9.10.15.4.
- Subsection 3.2.3, and any standard or provision cross-referenced by the articles in scope, requires its own source check before its route is relied on.
- Amendments after the Compendium edition, effective dates and local requirements are checked separately.
