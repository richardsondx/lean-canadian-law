# Vancouver building egress and fire separations · Logic

`singleExteriorScope` captures the 3.2.10 numerical and classification envelope: residential-only, no enumerated exclusion, not already an ordinary one-exit case, one to six storeys, 18,000 mm height, per-floor dwelling maxima, 24-person occupant load, 25,000 mm floor-to-exit travel, and 6,000 mm unit travel. Inputs `excludedUse` and `excludedHouse` must be derived from the provision’s full enumerations; a caller must not treat unknown as false.

`exteriorGeometry` captures the openness and 3,000–15,000 mm discharge-to-access-route range; `glazingSprinklerDistance` captures the 300 mm sprinkler distance. It does not encode construction type, NFPA 13, sprinklering balconies/decks, rated-separation inputs, door rating, fire alarm, storage prevention, weather protection, exit availability or Part 9 exclusion. Those remain mandatory source checks, not defaults.

The common exit-table function is independent from the 3.2.10 route and cannot be combined as an implicit waiver. The model contains selected provisions only; it does not prove equivalence between all VBBL clauses and NBC 2020.
