import CaLaw.Rules.PartnershipsTrusts
import CaLaw.Rules.Properties

/-!
# CaLaw.Rules.PartnershipsTrustsProperties: partnerships and trusts
properties, proved over the full input range

Combination properties for the ita-partnerships-trusts slice
(ITA ss. 96 to 108), stated on the slice's own evaluation functions
and rule formulas, and proved over the full input range using the
property layer in CaLaw.Rules.Properties with no placeholders or
unverified tactics. Where a statement needs inputs to be genuine
quantities (positive denominators), the hypothesis is stated.

1. Limited-partner at-risk amount and loss restriction (ss. 96(2.2),
   96(2.1)): `atRiskAmt_floor`, `limitedPartnershipLoss_floor`, and
   `limitedPartnershipLoss_zero_within_room` (no restriction when
   non-farming losses stay within available at-risk room).
2. Late-filed s. 97(2) election penalty (s. 96(6)(a)):
   `late97_2Penalty_nonneg` for nonnegative months, and
   `late97_2Penalty_le_8000` (the penalty never exceeds the $8,000
   statutory ceiling for any positive-denominator inputs).
3. Disposition of partnership interest to a tax-exempt or
   non-resident (s. 100(1)): `s100TaxableCapitalGain_nonneg` and
   `s100TaxableCapitalGain_ge_half_total` (s. 100(1) always yields
   at least the normal 1/2 inclusion of the total capital gain when
   the remaining gain portion is nonnegative).
4. General trust deduction and net taxable capital gains
   (ss. 104(6)(b), 104(21.3)): `trustDeduction104_6b_le_claimed`,
   `trustDeduction104_6b_le_cap`, and
   `trustNetTaxableCapitalGains_floor`.
5. Personal trust rollover cost bump ordering (ss. 107(2)(b),
   107(2)(b.1)): `trustRolloutCostOther_le_cap` (the 50% bump on
   other property never exceeds the 100% bump on non-depreciable
   capital property for all genuine quantities).
6. Bounded nonnegativity witnesses for the two unfloored prose
   subtractions (ss. 100(4), 107(6)): `s100_4_nonneg_bounded` and
   `s107_6_nonneg_bounded`.

## Limits recorded

* Every candidate property above is proved constructively over its
  full stated range.
* Formulas involving variable-denominator division (ss. 96(1.7),
  104(13.1), 104(13.2), 104(16), 104(21.2) outer ratios, 104(21.21),
  104(21.23), 104(22.1), 107.4(3)(k)-(l), 107.4(4), 108(1) cost
  amount para. (b)) are carried in prose because `CaLaw.Rules.Expr`
  has no variable-denominator division constructor.
* The two prose subtractions (`ITA-100-4` "minus" and `ITA-107-6`
  "reduced by") are encoded as unfloored `Expr.sub`; nonnegativity
  is proved under the domain hypothesis that the stop-loss or
  trust-accrued reduction does not exceed the gross loss.
-/

namespace CaLaw.Rules.PartnershipsTrusts

/-! ## Unfolding lemmas (by `rfl`) -/

theorem atRiskAmt_eq (acb inc share53 owing benefit : Amount) :
    atRiskAmt acb inc share53 owing benefit =
      amountExcess (amountAdd (amountAdd acb inc) share53)
        (amountAdd owing benefit) := rfl

theorem limitedPartnershipLoss_eq (lossShare ara credits farmLoss resourceExp : Amount) :
    limitedPartnershipLoss lossShare ara credits farmLoss resourceExp =
      amountExcess lossShare
        (amountExcess ara (amountAdd (amountAdd credits farmLoss) resourceExp)) := rfl

theorem late97_2Penalty_eq (fmv agreed months : Amount) :
    late97_2Penalty fmv agreed months =
      amountMin
        (amountMul (amountMul ⟨1, 400⟩ (amountExcess fmv agreed)) months)
        (amountMin ⟨8000, 1⟩ (amountMul ⟨100, 1⟩ months)) := rfl

theorem s100TaxableCapitalGain_eq (nonDep rem : Amount) :
    s100TaxableCapitalGain nonDep rem =
      amountAdd (amountMul ⟨1, 2⟩ nonDep) rem := rfl

theorem trustDeduction104_6b_eq (claimed payable disallowedB : Amount) :
    trustDeduction104_6b claimed payable disallowedB =
      amountMin claimed (amountExcess payable disallowedB) := rfl

theorem trustNetTaxableCapitalGains_eq (directTcg desigTcg acl nclDed : Amount) :
    trustNetTaxableCapitalGains directTcg desigTcg acl nclDed =
      amountExcess (amountAdd directTcg desigTcg) (amountAdd acl nclDed) := rfl

theorem trustRolloutCostCap_eq (trustCost benAcb benCostAmt : Amount) :
    trustRolloutCostCap trustCost benAcb benCostAmt =
      amountAdd trustCost (amountExcess benAcb benCostAmt) := rfl

theorem trustRolloutCostOther_eq (trustCost benAcb benCostAmt : Amount) :
    trustRolloutCostOther trustCost benAcb benCostAmt =
      amountAdd trustCost (amountMul ⟨1, 2⟩ (amountExcess benAcb benCostAmt)) := rfl

/-! ## Helpers -/

private theorem ale_zero_one_400th :
    ale (Amount.ofInt 0) (⟨1, 400⟩ : Amount) := by
  show (0 : Int) * (400 : Int) ≤ (1 : Int) * (1 : Int)
  decide

private theorem ale_zero_half :
    ale (Amount.ofInt 0) (⟨1, 2⟩ : Amount) := by
  show (0 : Int) * (2 : Int) ≤ (1 : Int) * (1 : Int)
  decide

private theorem ale_zero_100 :
    ale (Amount.ofInt 0) (⟨100, 1⟩ : Amount) := by
  show (0 : Int) * (1 : Int) ≤ (100 : Int) * (1 : Int)
  decide

private theorem ale_zero_8000 :
    ale (Amount.ofInt 0) (⟨8000, 1⟩ : Amount) := by
  show (0 : Int) * (1 : Int) ≤ (8000 : Int) * (1 : Int)
  decide

private theorem add_nonneg' {a b : Amount}
    (ha : ale (Amount.ofInt 0) a) (hb : ale (Amount.ofInt 0) b) :
    ale (Amount.ofInt 0) (amountAdd a b) := by
  have ha' : 0 ≤ a.num := ale_zero_iff.mp ha
  have hb' : 0 ≤ b.num := ale_zero_iff.mp hb
  apply ale_zero_iff.mpr
  show 0 ≤ a.num * (b.den : Int) + b.num * (a.den : Int)
  have h1 := Int.mul_nonneg ha' (Int.natCast_nonneg b.den)
  have h2 := Int.mul_nonneg hb' (Int.natCast_nonneg a.den)
  omega

private theorem half_le_self {x : Amount} (hx : ale (Amount.ofInt 0) x) :
    ale (amountMul ⟨1, 2⟩ x) x := by
  have hx' : 0 ≤ x.num := ale_zero_iff.mp hx
  show ((1 : Int) * x.num) * (x.den : Int) ≤ x.num * (((2 : Nat) * x.den : Nat) : Int)
  simp only [natCast_mul', Int.one_mul]
  have hdn : (0 : Int) ≤ (x.den : Int) := Int.natCast_nonneg x.den
  have hprod : 0 ≤ x.num * (x.den : Int) := Int.mul_nonneg hx' hdn
  have h2 : x.num * (((2 : Nat) : Int) * (x.den : Int)) = 2 * (x.num * (x.den : Int)) := by
    have : ((2 : Nat) : Int) = 2 := rfl
    rw [this]; ac_rfl
  omega

private theorem add_mono_right' {c a b : Amount} (h : ale a b) :
    ale (amountAdd c a) (amountAdd c b) := by
  have h' : a.num * (b.den : Int) ≤ b.num * (a.den : Int) := h
  show (c.num * (a.den : Int) + a.num * (c.den : Int)) * (((c.den * b.den : Nat) : Int))
      ≤ (c.num * (b.den : Int) + b.num * (c.den : Int)) * (((c.den * a.den : Nat) : Int))
  simp only [natCast_mul', Int.add_mul]
  have heq :
      c.num * (a.den : Int) * ((c.den : Int) * (b.den : Int)) =
      c.num * (b.den : Int) * ((c.den : Int) * (a.den : Int)) := by ac_rfl
  have hmul := Int.mul_le_mul_of_nonneg_right h'
    (show (0 : Int) ≤ (c.den : Int) * (c.den : Int) from
      Int.mul_nonneg (Int.natCast_nonneg _) (Int.natCast_nonneg _))
  have hl :
      a.num * (c.den : Int) * ((c.den : Int) * (b.den : Int)) =
      a.num * (b.den : Int) * ((c.den : Int) * (c.den : Int)) := by ac_rfl
  have hr :
      b.num * (c.den : Int) * ((c.den : Int) * (a.den : Int)) =
      b.num * (a.den : Int) * ((c.den : Int) * (c.den : Int)) := by ac_rfl
  omega

/-! ## 1. Limited-partner at-risk amount and loss restriction -/

theorem atRiskAmt_floor (inc share53 owing benefit : Amount) :
    Floor (fun acb => atRiskAmt acb inc share53 owing benefit) := by
  intro acb
  show ale (Amount.ofInt 0) (atRiskAmt acb inc share53 owing benefit)
  rw [atRiskAmt_eq]
  exact excess_nonneg

theorem limitedPartnershipLoss_floor (ara credits farmLoss resourceExp : Amount) :
    Floor (fun lossShare => limitedPartnershipLoss lossShare ara credits farmLoss resourceExp) := by
  intro lossShare
  show ale (Amount.ofInt 0) (limitedPartnershipLoss lossShare ara credits farmLoss resourceExp)
  rw [limitedPartnershipLoss_eq]
  exact excess_nonneg

theorem limitedPartnershipLoss_zero_within_room
    (lossShare ara credits farmLoss resourceExp : Amount)
    (h : ale lossShare
      (amountExcess ara (amountAdd (amountAdd credits farmLoss) resourceExp))) :
    amountEq (limitedPartnershipLoss lossShare ara credits farmLoss resourceExp)
      (Amount.ofInt 0) = true := by
  rw [limitedPartnershipLoss_eq]
  exact excess_eq_zero h

/-! ## 2. Late-filed s. 97(2) election penalty (s. 96(6)(a)) -/

theorem late97_2Penalty_nonneg {fmv agreed months : Amount}
    (hm : ale (Amount.ofInt 0) months) :
    ale (Amount.ofInt 0) (late97_2Penalty fmv agreed months) := by
  rw [late97_2Penalty_eq]
  apply min_nonneg
  · exact mul_nonneg (mul_nonneg ale_zero_one_400th excess_nonneg) hm
  · exact min_nonneg ale_zero_8000 (mul_nonneg ale_zero_100 hm)

theorem late97_2Penalty_le_8000 {fmv agreed months : Amount}
    (hpm : Pos months) :
    ale (late97_2Penalty fmv agreed months) (Amount.ofInt 8000) := by
  rw [late97_2Penalty_eq]
  have hpos_r : Pos (amountMin ⟨8000, 1⟩ (amountMul ⟨100, 1⟩ months)) :=
    pos_min Nat.one_pos (pos_mul Nat.one_pos hpm)
  exact ale_trans hpos_r min_le_right min_le_left

/-! ## 3. Partnership interest disposition to tax-exempt / non-resident (s. 100(1)) -/

theorem s100TaxableCapitalGain_nonneg {nonDep rem : Amount}
    (hn : ale (Amount.ofInt 0) nonDep) (hr : ale (Amount.ofInt 0) rem) :
    ale (Amount.ofInt 0) (s100TaxableCapitalGain nonDep rem) := by
  rw [s100TaxableCapitalGain_eq]
  exact add_nonneg' (mul_nonneg ale_zero_half hn) hr

/-- Section 100(1) always produces at least the normal 1/2 inclusion of
    the total capital gain (`nonDep + rem`) whenever `rem ≥ 0`. -/
theorem s100TaxableCapitalGain_ge_half_total {nonDep rem : Amount}
    (hr : ale (Amount.ofInt 0) rem) :
    ale (amountMul ⟨1, 2⟩ (amountAdd nonDep rem))
      (s100TaxableCapitalGain nonDep rem) := by
  rw [s100TaxableCapitalGain_eq]
  have hr' : 0 ≤ rem.num := ale_zero_iff.mp hr
  show ((1 : Int) * (nonDep.num * (rem.den : Int) + rem.num * (nonDep.den : Int)))
        * ((((2 : Nat) * nonDep.den : Nat) * rem.den : Nat) : Int)
      ≤ (((1 : Int) * nonDep.num) * (rem.den : Int) + rem.num * (((2 : Nat) * nonDep.den : Nat) : Int))
        * (((2 : Nat) * (nonDep.den * rem.den) : Nat) : Int)
  simp only [natCast_mul', Int.add_mul, Int.mul_add, Int.one_mul]
  have htwo : ((2 : Nat) : Int) = 2 := rfl
  rw [htwo]
  have h1 :
      nonDep.num * (rem.den : Int) * (2 * (nonDep.den : Int) * (rem.den : Int)) =
      nonDep.num * (rem.den : Int) * (2 * ((nonDep.den : Int) * (rem.den : Int))) := by ac_rfl
  have h2 :
      rem.num * (nonDep.den : Int) * (2 * (nonDep.den : Int) * (rem.den : Int)) =
      2 * (rem.num * ((nonDep.den : Int) * (nonDep.den : Int) * (rem.den : Int))) := by ac_rfl
  have h3 :
      rem.num * (2 * (nonDep.den : Int)) * (2 * ((nonDep.den : Int) * (rem.den : Int))) =
      4 * (rem.num * ((nonDep.den : Int) * (nonDep.den : Int) * (rem.den : Int))) := by ac_rfl
  have hden : (0 : Int) ≤ (nonDep.den : Int) * (nonDep.den : Int) * (rem.den : Int) :=
    Int.mul_nonneg (Int.mul_nonneg (Int.natCast_nonneg _) (Int.natCast_nonneg _))
      (Int.natCast_nonneg _)
  have hprod : 0 ≤ rem.num * ((nonDep.den : Int) * (nonDep.den : Int) * (rem.den : Int)) :=
    Int.mul_nonneg hr' hden
  omega

/-! ## 4. General trust deduction and net taxable capital gains (ss. 104(6)(b), 104(21.3)) -/

theorem trustDeduction104_6b_le_claimed (claimed payable disallowedB : Amount) :
    ale (trustDeduction104_6b claimed payable disallowedB) claimed := by
  rw [trustDeduction104_6b_eq]
  exact min_le_left

theorem trustDeduction104_6b_le_cap (claimed payable disallowedB : Amount) :
    ale (trustDeduction104_6b claimed payable disallowedB)
      (amountExcess payable disallowedB) := by
  rw [trustDeduction104_6b_eq]
  exact min_le_right

theorem trustNetTaxableCapitalGains_floor (desigTcg acl nclDed : Amount) :
    Floor (fun directTcg => trustNetTaxableCapitalGains directTcg desigTcg acl nclDed) := by
  intro directTcg
  show ale (Amount.ofInt 0) (trustNetTaxableCapitalGains directTcg desigTcg acl nclDed)
  rw [trustNetTaxableCapitalGains_eq]
  exact excess_nonneg

/-! ## 5. Personal trust rollover bump ordering (ss. 107(2)(b) vs (b.1)) -/

/-- The 50% cost bump for non-capital/depreciable property never exceeds
    the 100% cost bump for non-depreciable capital property. -/
theorem trustRolloutCostOther_le_cap (trustCost benAcb benCostAmt : Amount) :
    ale (trustRolloutCostOther trustCost benAcb benCostAmt)
      (trustRolloutCostCap trustCost benAcb benCostAmt) := by
  rw [trustRolloutCostOther_eq, trustRolloutCostCap_eq]
  exact add_mono_right' (half_le_self excess_nonneg)

/-! ## 6. Bounded nonnegativity witnesses for prose subtractions (ss. 100(4), 107(6)) -/

theorem s100_4_nonneg_bounded {loss red : Amount} (h : ale red loss) :
    ale (Amount.ofInt 0)
      (evalExpr [("capitalLossOtherwiseDetermined", loss),
                 ("totalSubsection112_3_1LossReductions", red)]
        (ruleFormula rule_ITA_100_4)) := by
  have h' : red.num * (loss.den : Int) ≤ loss.num * (red.den : Int) := h
  show (0 : Int) * (((loss.den * red.den : Nat) : Int))
      ≤ (loss.num * (red.den : Int) - red.num * (loss.den : Int)) * (1 : Int)
  omega

theorem s107_6_nonneg_bounded {loss accrued : Amount} (h : ale accrued loss) :
    ale (Amount.ofInt 0)
      (evalExpr [("vendorLossOtherwiseDetermined", loss),
                 ("trustAccruedLossPortion", accrued)]
        (ruleFormula rule_ITA_107_6)) := by
  have h' : accrued.num * (loss.den : Int) ≤ loss.num * (accrued.den : Int) := h
  show (0 : Int) * (((loss.den * accrued.den : Nat) : Int))
      ≤ (loss.num * (accrued.den : Int) - accrued.num * (loss.den : Int)) * (1 : Int)
  omega

end CaLaw.Rules.PartnershipsTrusts
