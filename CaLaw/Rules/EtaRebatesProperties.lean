import CaLaw.Rules.EtaRebates
import CaLaw.Rules.Properties

/-!
# Excise Tax Act rebate amount properties

These statements use the formulas attached to the rules. Eligibility conditions,
filing dates, the three override-edge checks, and the prescribed selection of
provincial inputs have separate legal content. The partial quotient in s. 256.6(1) stays in prose.
-/

namespace CaLaw.Rules.EtaRebatesProperties
open CaLaw.Rules CaLaw.Rules.EtaRebates
set_option maxRecDepth 8192

private def rebateValue (r : Rule) (inputs : List (String × Amount)) : Amount :=
  evalExpr inputs (r.formula.getD (.lit (Amount.ofInt 0)))

theorem sale_rebate_bounded (content tax : Amount) :
    let rebate := rebateValue rule_ETA_257_1 [("basicContent", content), ("saleTax", tax)]
    ale rebate content ∧ ale rebate tax :=
  ⟨min_le_left, min_le_right⟩

theorem overpayment_nonnegative (paid entitlement : Amount) :
    ale (Amount.ofInt 0)
      (rebateValue rule_ETA_264_1 [("paidOrApplied", paid), ("entitlement", entitlement)]) :=
  excess_nonneg

theorem no_overpayment_when_entitled {paid entitlement : Amount} (h : ale paid entitlement) :
    amountEq (rebateValue rule_ETA_264_1 [("paidOrApplied", paid), ("entitlement", entitlement)])
      (Amount.ofInt 0) = true :=
  excess_eq_zero h

theorem ordinary_housing_cap (tax : Amount) :
    ale (rebateValue rule_ETA_254_2_H [("taxPaid", tax)]) (Amount.ofInt 6300) :=
  min_le_left

private def ordinaryBase (tax : Amount) : Amount :=
  amountMin ⟨6300, 1⟩ (amountMul ⟨36, 100⟩ tax)

theorem housing_bands_meet (tax : Amount) :
    amountEq (rebateValue rule_ETA_254_2_H [("taxPaid", tax)])
      (rebateValue rule_ETA_254_2_I [("taxPaid", tax), ("totalConsideration", ⟨350000,1⟩)]) =
      true := by
  change amountEq (ordinaryBase tax) (amountMul (ordinaryBase tax) (amountMul ⟨1,100000⟩ (amountSub ⟨450000,1⟩ ⟨350000,1⟩))) = true
  have factor : amountMul ⟨1,100000⟩ (amountSub ⟨450000,1⟩ ⟨350000,1⟩) = ⟨100000,100000⟩ := by decide
  rw [factor]
  rw [amountEq_iff]
  simp [amountMul, Int.mul_comm, Int.mul_left_comm, Int.mul_assoc]

theorem housing_phaseout_ends (tax : Amount) :
    amountEq (rebateValue rule_ETA_254_2_I
      [("taxPaid", tax), ("totalConsideration", ⟨450000,1⟩)]) (Amount.ofInt 0) = true := by
  change amountEq (amountMul (ordinaryBase tax) (amountMul ⟨1,100000⟩ (amountSub ⟨450000,1⟩ ⟨450000,1⟩))) (Amount.ofInt 0) = true
  have factor : amountMul ⟨1,100000⟩ (amountSub ⟨450000,1⟩ ⟨450000,1⟩) = ⟨0,100000⟩ := by decide
  rw [factor]
  rw [amountEq_iff]
  simp [amountMul, Amount.ofInt]

theorem provincial_rebate_nonnegative {tax allocation : Amount} (h : ale allocation tax) :
    ale (Amount.ofInt 0)
      (rebateValue rule_ETA_261_3_NET [("actualProvincialTax", tax), ("allocationTotal", allocation)]) :=
  sub_nonneg_of_le h

theorem provincial_rebate_decreases_with_allocation (tax a b : Amount) (h : ale a b) :
    ale (rebateValue rule_ETA_261_3_NET [("actualProvincialTax", tax), ("allocationTotal", b)])
        (rebateValue rule_ETA_261_3_NET [("actualProvincialTax", tax), ("allocationTotal", a)]) :=
  sub_anti_right h

-- The two PSB computations use the same arithmetic once the separately
-- prescribed class, rate, activity and intended share have been established.
theorem psb_component_shape (rate base share : Amount) :
    let inputs := [("specifiedProvincialRate", rate), ("qualifyingAmount", base),
                   ("intendedShare", share)]
    rebateValue rule_ETA_259_3_PROV_COMP inputs = amountMul rate (amountMul base share) ∧
    rebateValue rule_ETA_259_4_PROV_COMP inputs = amountMul rate (amountMul base share) :=
  ⟨rfl, rfl⟩

-- Without a domain guard the statutory quotient cannot be evaluated safely.
theorem no_total_transition_formula : rule_ETA_256_6_1_PART.formula = none := rfl

-- Regressions from the independent source review.

private def bothTaxes : List (String × Amount) :=
  [("taxPaid", ⟨2600,1⟩), ("federalTax165_1", ⟨1000,1⟩),
   ("taxShare", ⟨1,1⟩), ("unitValue", ⟨300000,1⟩)]
theorem federalOnlyBuilder : (rule_ETA_256_2_4.formula.map (evalExpr bothTaxes)).any
    (fun x => amountEq x ⟨360,1⟩) = true := by decide
theorem federalOnlyCooperative : (rule_ETA_256_2_5.formula.map (evalExpr bothTaxes)).any
    (fun x => amountEq x ⟨360,1⟩) = true := by decide
private def slfiInputs : List (String × Amount) :=
  [("federalSlfiTax", ⟨600,1⟩), ("provincialAllocation", ⟨1,1⟩),
   ("provinceRate", ⟨8,100⟩)]
theorem slfiResidualFive : (rule_ETA_123_BASIC_SLFI_FIVE.formula.map (evalExpr slfiInputs)).any
    (fun x => amountEq x ⟨960,1⟩) = true := by decide
theorem slfiIncludedSix : (rule_ETA_123_BASIC_SLFI_SIX.formula.map (evalExpr slfiInputs)).any
    (fun x => amountEq x ⟨800,1⟩) = true := by decide

theorem pensionRegistrantLinks : [rule_ETA_261_01_QUAL_EMPLOYER, rule_ETA_261_01_3,
    rule_ETA_261_01_3_2_A, rule_ETA_261_01_10].all
    (fun r => r.defLinks.contains "ETA-123-REGISTRANT") = true := by decide

-- This environment supplies only the inputs named in subsection (3).
theorem ordinaryRentalDocumentedInputs :
    (rule_ETA_256_2_3.formula.map (evalExpr [("federalTax165_1", ⟨1000,1⟩),
        ("taxShare", ⟨1,1⟩), ("unitValue", ⟨300000,1⟩)])).any
      (fun x => amountEq x ⟨360,1⟩) = true := by decide

theorem prescribedPlanRestrictionScope :
    rule_ETA_261_31_REBATE.overrides.any (fun e => e.target == "261.4(1)") = true ∧
    rule_ETA_261_31_REBATE.overrides.any (fun e => e.target == "261.4(2)") = false := by decide

-- Section 125 applies to each completed formula before any aggregation.
private def rentalUnit (tax value : Int) (share : Amount) : Amount :=
  rebateValue rule_ETA_256_2_3
    [("federalTax165_1", ⟨tax,1⟩), ("taxShare", share), ("unitValue", ⟨value,1⟩)]

theorem rentalBelowThreshold : amountEq (rentalUnit 20000 400000 ⟨1,1⟩) ⟨3150,1⟩ = true := by decide
theorem rentalAtThreshold : amountEq (rentalUnit 22500 450000 ⟨1,1⟩) ⟨0,1⟩ = true := by decide
theorem rentalAboveThreshold : amountEq (rentalUnit 25000 500000 ⟨1,1⟩) ⟨0,1⟩ = true := by decide

-- One $1.3 million triplex, with the same $65,000 purchase tax for all three units.
theorem rentalTriplex :
    let small := rentalUnit 65000 400000 ⟨4,13⟩
    let large := rentalUnit 65000 500000 ⟨5,13⟩
    amountEq (amountAdd (amountAdd small small) large) ⟨6300,1⟩ = true := by decide

-- Formula inputs only. Subsections (4) and (5) deduct both entitlements before flooring.
private def netUnit (r : Rule) (extra : Int) : Amount :=
  rebateValue r [("federalTax165_1", ⟨20000,1⟩), ("taxShare", ⟨1,1⟩),
    ("unitValue", ⟨400000,1⟩), ("ordinaryEntitlement", ⟨3000,1⟩), ("extraEntitlement", ⟨extra,1⟩)]

theorem rentalNetOfCredits :
    [rule_ETA_256_2_4, rule_ETA_256_2_5].all (fun r =>
      amountEq (netUnit r 50) ⟨100,1⟩ && amountEq (netUnit r 200) ⟨0,1⟩) = true := by decide

theorem rentalLandAboveThreshold :
    amountEq (rebateValue rule_ETA_256_2_6
      [("landTaxBase", ⟨6250,1⟩), ("siteValue", ⟨125000,1⟩)]) ⟨0,1⟩ = true := by decide

end CaLaw.Rules.EtaRebatesProperties
