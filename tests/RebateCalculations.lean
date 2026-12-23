import CaLaw.RebateCalculations

open CaLaw.Rules CaLaw.RebateCalculations

private def dollars := Amount.ofInt
private def equals (result : Option Amount) (expected : Amount) : Bool :=
  result.any (fun a => a.den != 0 && amountEq a expected)

example : quotient ⟨1,0⟩ ⟨2,1⟩ = none := by decide
example : quotient ⟨1,1⟩ ⟨0,1⟩ = none := by decide
example : equals (quotient ⟨1,2⟩ ⟨-3,2⟩) ⟨-1,3⟩ := by decide
example : calculated EtaRebates.rule_ETA_253_1 [] = none := by decide
example : calculated EtaRebates.rule_ETA_253_1 [("taxFraction", ⟨1,21⟩),
    ("deductibleAmount", dollars 105), ("reimbursements", dollars 0),
    ("reimbursements", dollars 0)] = none := by decide
example : equals (annual [⟨5,100⟩, ⟨8,100⟩] (dollars 123) (dollars 10)) (dollars 13) := by decide
example : equals (annual [⟨5,100⟩] (dollars 10) (dollars 31)) (dollars (-1)) := by decide
example : equals (partner (dollars 13) (dollars 9)) (dollars 9) := by decide
example : basicContent false (dollars 5) (dollars 2) (dollars 1) (dollars 0) [] = none := by decide
example : equals (basicContent true (dollars 10) (dollars 2) (dollars 5) (dollars 9)
    [dollars 1]) (dollars 4) := by decide
example : equals (basicContent false (dollars 10) (dollars 2) (dollars 15) (dollars 9)
    [dollars 1]) (dollars 8) := by decide
example : site (dollars 100) (dollars 200000) 0 = none := by decide
example : equals (site (dollars 100) (dollars 200000) 2) (dollars 18) := by decide

private def condo (prior : Bool) : Option Amount :=
  rental .cooperative false true prior true 1 2 (dollars 10000) (dollars 400000)
    (dollars 100) (dollars 50) [dollars 1000]

example : equals (condo false) (dollars 660) := by decide
example : equals (condo true) (dollars 750) := by decide

example : transitional {} "ETA-256.3-2" = none := by decide
example : transitional
    { consideration := some (dollars 0) } "ETA-256.3-4-III" = none := by decide
example : equals (transitional
    { consideration := some (dollars 100000),
      federalTax := some (dollars 7000) } "ETA-256.3-4-II") (dollars 640) := by decide
example : equals (transitional
    { buildingPrice := some (dollars 115000),
      leasedEntitlement := some (dollars 700) } "ETA-256.4-1-E-PART") (dollars 900) := by decide
example : transitional
    { buildingPrice := some (dollars 106000), fairMarketValue := some (dollars 100000),
      rentalEntitlement := some (dollars 0) } "ETA-256.77-1-OTHER" = none := by decide
example : equals (transitional
    { buildingPrice := some (dollars 114000),
      fairMarketValue := some (dollars 200000), rentalEntitlement := some (dollars 600) }
    "ETA-256.77-1-PART") (dollars 900) := by decide
example : equals (transition (dollars (-100)) (dollars 7) 7) (dollars (-2)) := by decide
example : equals (pension .registered (dollars 70) (.application [dollars 10] [dollars 20]))
    (dollars 33) := by decide
example : equals (pension (.pooled ⟨40,10,100⟩ none) (dollars 200) .neither) (dollars 33) := by decide
example : equals (pensionRate (.pooled ⟨0,0,0⟩ (some ⟨20,5,100⟩))) ⟨33,400⟩ := by decide
example : equals (pensionRate (.pooled ⟨0,0,0⟩ none)) (dollars 0) := by decide
example : pensionRate (.pooled ⟨1,0,0⟩ none) = none := by decide
example : equals (allocation true ⟨10,5,20⟩ 0 5 1 2) (dollars 0) := by decide
example : equals (allocation true ⟨0,0,0⟩ 0 0 2 4) ⟨1,2⟩ := by decide
example : equals (provincialPension true (dollars 100) ⟨5,100⟩ [⟨⟨8,100⟩, ⟨1,2⟩⟩]) (dollars 80) := by decide
example : equals (employerDeduction (dollars 100) (dollars 20) (.mixed ⟨1,2⟩ ⟨1,3⟩ ⟨1,4⟩))
    (dollars 5) := by decide
example : equals (employerDeduction (dollars 100) (dollars 20) (.nonqualifying ⟨1,3⟩ ⟨1,4⟩))
    (dollars 10) := by decide
example : equals (components false [⟨.ontario, .hospital, true, dollars 200, ⟨1,2⟩⟩,
    ⟨.novaScotia, .school, false, dollars 100, ⟨1,1⟩⟩]) (dollars 155) := by decide
example : equals (netProvincial (dollars 8) (dollars 100) ⟨8,100⟩
    [⟨⟨⟨10,100⟩, ⟨1,2⟩⟩, false⟩, ⟨⟨⟨7,100⟩, ⟨1,2⟩⟩, true⟩]) (dollars 4) := by decide
example : equals (seriesTotal (dollars 10) [(.residual, ⟨1,2⟩), (.nonparticipating, ⟨1,2⟩)])
    (dollars 5) := by decide
example : equals (fundsNet (dollars 10) [(dollars 8, ⟨1,2⟩)]) (dollars 6) := by decide

private def checksHome (h : Home) (ordinary additional : Amount) : Bool :=
  (housing h true true).any fun pair => amountEq pair.1 ordinary && amountEq pair.2 additional

example : checksHome (.sale (dollars 350000) (dollars 17500))
    (dollars 6300) (dollars 11200) := by decide
example : checksHome (.sale (dollars 450000) (dollars 22500))
    (dollars 0) (dollars 22500) := by decide
example : checksHome (.sale (dollars 1500000) (dollars 75000))
    (dollars 0) (dollars 0) := by decide
example : checksHome (.leasedLand (dollars 420000) (dollars 300000))
    (dollars 2565) (dollars 11745) := by decide
example : checksHome (.cooperative (dollars 1312500))
    (dollars 0) (dollars 25000) := by decide
example : checksHome (.ownerBuilt (dollars 400000) (dollars 22000) .five)
    (dollars 3150) (dollars 18850) := by decide
example : housing (.ownerBuilt (dollars 400000) (dollars 22000) (.mixed ⟨2,3⟩ ⟨2,3⟩))
    true true = none := by decide
example : equals (noncreditable [{ amount := dollars 20, inputCredit := true, recoverable := true },
    { amount := dollars 10 }]) (dollars 10) := by decide

example : equals (publicSectorLimit (dollars 100) (dollars 125) (dollars 90)) (dollars 72) := by decide
example : publicSectorLimit (dollars 100) (dollars 0) (dollars 90) = none := by decide
example : equals (facilityAdjustment (dollars 100) (dollars 200) (dollars 250)) (dollars (-25)) := by decide
example : facilityAdjustment (dollars 100) (dollars 0) (dollars 5) = none := by decide
example : recoveryRate true [] = none := by decide
example : equals (recoveryRate true [⟨true, dollars 2, dollars 3, dollars 10⟩,
    ⟨false, dollars 80, dollars 0, dollars 100⟩]) ⟨1,2⟩ := by decide
example : equals (recoveryRate false [⟨false, dollars 8, dollars 3, dollars 10⟩]) ⟨1,1⟩ := by decide
example : equals (netBuildingPrice [dollars 100, dollars 15] (dollars 10) (dollars 5)) (dollars 100) := by decide

example : qualifyingNonprofit true ⟨40,100⟩ := by decide
example : qualifyingNonprofit true ⟨3999,10000⟩ = false := by decide
example : equals (publicBody false .school (dollars 100) (dollars 50) ⟨68,100⟩ none)
    (dollars 102) := by decide
example : equals (publicBody true .municipality (dollars 10) (dollars 0) (dollars 0)
    (some [⟨.ontario, .municipality, true, dollars 100, ⟨1,2⟩⟩])) (dollars 49) := by decide
example : equals (overlap [dollars 100]
    [⟨.hospital, dollars 60, dollars 20, ⟨1,1⟩, ⟨1,1⟩, ⟨40,100⟩⟩,
     ⟨.school, dollars 20, dollars 20, ⟨1,2⟩, ⟨1,2⟩, ⟨68,100⟩⟩]) ⟨734,10⟩ := by decide
example : equals (additional259 (dollars 20) true [dollars 80]) (dollars 20) := by decide
example : equals (additional259 (dollars 20) false [dollars 80]) (dollars 60) := by decide
