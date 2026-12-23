# NBC 2020 · Part 9 · Spatial separation — logic review draft

Scope is Division B 9.10.14 and 9.10.15, first printing. The source fingerprints and page index are in [text](text.md). This is a proposed decision procedure for independent review. No Lean theorem or implementation revision is asserted here.

## Select and measure

1. Establish Part 9 applicability externally. Use 9.10.15.1 for buildings containing only dwelling units with none above another, or houses with a secondary suite including common spaces. Otherwise use 9.10.14.1, subject to its detached-carport exclusion. Preserve an unknown result if classification is missing.
2. Record the actual limiting distance, exposing face geometry and area. Under 9.10.15.2.(1), use wall area facing one direction from finished ground to uppermost ceiling, or each fire compartment when separated by at least 45 min rated separations. Individual portions are permitted for the table route subject to (2). For a section serving one room, one space, or a combination of a room and space with limiting distance at most 2 m, do not subdivide that section for area calculation. Under (3) and (4), skewed walls use different planes for openings and construction. Do not substitute the opening plane for the construction plane.
3. Under 9.10.15.3.(1), halve actual distance when response exceeds 10 min in at least 10% of calls to the building AND any storey is unsprinklered. Retain actual distance for 9.10.15.2.(2), 9.10.15.4.(3), and 9.10.15.5.(13). Keep actual and adjusted distances as separate fields.

## Openings

4. Apply 9.10.15.4.(6) only to the dwelling face toward a detached garage or accessory building serving one dwelling unit, on the same property, with that dwelling the only major occupancy. Otherwise choose a route under (1) after checking (7). Table 9.10.15.4 uses maximum total face area and distance. For portions use the sum of all portions to select the area row and each portion's distance to select its percentage under (2). Apply that percentage to the area of the portion. Alternative routes use Subsection 3.2.3 or distance squared when distance is at least 1.2 m. Keep the units in metres and square metres.
5. Where (3) applies, at actual distance at most 2 m, each opening or group must be at most half the allowable aggregate area. Preserve the sprinkler and qualifying 0.35 m² openable-window exceptions. Under (4) and (5), check 2 m horizontal spacing on the same face for the single room or space, or 2 m vertical spacing for that space or another space on the same storey. Group adjacent spaces with full-height partitions extending less than 1.5 m from the inside face, and stacked spaces on the same storey. Do not treat a partition alone as conclusive.
6. Under (7), up to twice the (1) area is permitted for glass blocks described in 9.10.13.7 or a sprinklered building with all adjacent rooms having glazed openings sprinklered, including closets, bathrooms and attached garages despite standard exemptions. This does not remove separate construction requirements.

## Construction and projections

7. Under 9.10.15.5.(1)–(3), check the whole face or its separate portions, including exterior walls above that enclose attic or roof space. Use the applicable distance after any response-time adjustment. Below 0.6 m require 45 min and one complete permitted cladding or tested assembly route in (2). From 0.6 m inclusive to below 1.2 m require 45 min and one complete route in (3). The routes differ in permitted furring and cladding. At 1.2 m or more these two distance clauses do not impose their requirements. Apply (4) only for the specified reciprocal dwelling/garage or accessory-building relationship with all three conditions. Apply (13) for heavy timber and steel columns at distance at least 3 m.
8. Check combustible projections under (5)–(7), including the one- or two-unit and qualifying detached accessory exceptions and the enclosed solid-face construction and underside protection conditions. Check soffits separately under (8)–(12). At distance at most 0.45 m no projecting soffit above the face, subject to the public-way provision. At greater distance keep the soffit face at least 0.45 m from the property line, subject to (10). Soffits projecting to less than 1.2 m from the relevant line require no openings and one listed protection. Combustible construction may cover the required protection with finish under (12).

## Boundary checks

- A 30 m² face at 1.5 m has a table allowance of 9%, or 2.7 m². If 9.10.15.4.(3) applies, an individual opening or group may be at most 1.35 m². A 1.36 m² group fails this check even if the aggregate is below 2.7 m². These numbers assume no distance reduction or exception.
- At exactly 10 min response the time condition is false. At 11 min in exactly 10% of calls with one unsprinklered storey it is true. A 2 m actual distance then becomes 1 m for applicable clauses, but remains 2 m for the enumerated exceptions.
- At an applicable distance of 0.6 m, use 9.10.15.5.(3). The two construction bands end at an applicable distance of 1.2 m. At an applicable face distance of 0.45 m the projecting-soffit restriction applies unless (10) permits the public-way projection.

These checks cover scoped branches only. Table interpolation and external standards require their own source checks. This procedure does not certify an installation or provincial adoption.

## Other buildings · 9.10.14

After the classification and carport checks, use the [Rules matrix](rules.md) for these calculations.

1. Measure the face under .2. Store both distances. Under the same response trigger use half distance except for .4.(2), (3), (8), (9) and .5.(3), (8), (13), which retain actual distance.
2. Track unprotected openings separately from glazing. Record the selected .4.(1) route and eligibility. Use .4.-A for the aggregate table route. Check concentration separately using .4.-B or the eligible formula. Preserve pair spacing and room predicates. Record any exemption by sentence and affected check only.
3. Feed the permitted percentage into .5.-A, retaining rating, construction and cladding as separate outputs. For a skewed or irregular wall, calculate the permitted percentage using the distance from the construction plane in .2.(3). Check the .5.-B geometry route only with its own qualifying conditions. Evaluate projections and soffits separately. Return unresolved inputs alongside failures, including any applicable Part 3 referral.
