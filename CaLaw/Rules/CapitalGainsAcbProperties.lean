import CaLaw.Rules.CapitalGainsAcb
import CaLaw.Rules.Properties

/-!
# CaLaw.Rules.CapitalGainsAcbProperties: full-range properties of the
change-in-use and adjusted-cost-base typed formulas

Every theorem below is proved constructively over the full stated input
range using `CaLaw.Rules.Properties`, with no placeholders or unverified tactics.

1. **s. 46(2)(a) and (b) (personal-use property part dispositions):**
   The deemed ACB and deemed proceeds of the disposed part are never
   less than the actual amount and never less than the part's ACB
   proportion of $1,000 (`pup_part_acb_ge_actual`, `pup_part_acb_ge_floor`,
   `pup_part_proceeds_ge_actual`, `pup_part_proceeds_ge_floor`).
2. **s. 48.1(1) (small business corporation going public):**
   The deemed proceeds are never below the share's ACB (`sbc_proceeds_ge_acb`,
   so an election never triggers a capital loss), are nonnegative when
   ACB is nonnegative (`sbc_proceeds_nonneg`), and never exceed FMV when
   ACB ≤ FMV (`sbc_proceeds_le_fmv`).
3. **s. 48.1(4) and (5) (late-filed election penalty and unpaid balance):**
   For nonnegative `monthsLate`, the penalty is nonnegative
   (`sbc_penalty_nonneg`), never exceeds `$100 × monthsLate`
   (`sbc_penalty_le_monthly_cap`), and is nil whenever deemed proceeds
   do not exceed ACB (`sbc_penalty_zero_when_no_gain`). The unpaid balance
   under s. 48.1(5) is never negative (`sbc_penalty_balance_nonneg`) and,
   for nonnegative prior payments, never exceeds the assessed penalty
   (`sbc_penalty_balance_le_assessed`).
4. **s. 50(2) (personal-use property bad debt):**
   The deemed proceeds and reacquisition cost are never negative
   (`pup_bad_debt_nonneg`) and, for nonnegative inputs, never exceed the
   debt's ACB (`pup_bad_debt_le_acb`).
5. **s. 51(2)(d) and (f) (convertible property with related-person benefit):**
   The deemed proceeds never exceed `fmvOld` (`conv_gift_proceeds_le_fmv`)
   and never exceed `acb + giftPortion` (`conv_gift_proceeds_le_acb_plus_gift`).
   The allocated cost of an acquired share class is nonnegative for
   nonnegative inputs (`conv_gift_new_cost_nonneg`).
6. **s. 51(3)(a) and (b) (paid-up capital adjustment on share conversion):**
   The s. 51(3)(a) PUC reduction is nonnegative for nonnegative
   `pucIncreaseRatio` (`conv_puc_reduction_nonneg`). The s. 51(3)(b) PUC
   add-back is nonnegative for nonnegative prior reductions
   (`conv_puc_addback_nonneg`) and never exceeds total prior s. 51(3)(a)
   reductions (`conv_puc_addback_le_prior_reductions`).
7. **s. 52(3) and s. 52(7) (stock dividends and branch-incorporation shares):**
   Both individual and corporate stock-dividend costs are nonnegative
   for nonnegative inputs (`stock_div_ind_nonneg`, `stock_div_corp_nonneg`).
   The s. 52(7) share cost never exceeds either cost otherwise determined
   or PUC increase (`branch_inc_cost_le_cost_other`, `branch_inc_cost_le_puc`).
8. **s. 53(1.1), 53(2.1), 53(4), and 53(5) (cost-base adjustments):**
   The s. 53(1.1) deemed capital contribution is nonnegative
   (`pre1974_cap_contrib_nonneg`). The s. 53(2.1) non-disposed reduction
   ceiling never exceeds either acquisition ACB or assistance received
   (`assistance_red_cap_le_acb`, `assistance_red_cap_le_received`). Both
   s. 53(4) and s. 53(5) g.1 carryovers are nonnegative, never exceed
   the vendor's prior s. 53(2)(g.1) deductions (for nonnegative inputs),
   and compute identically (`rollover_g1_nonneg`, `rollover_g1_le_vendor_g1`,
   `nal_g1_nonneg`, `nal_g1_le_vendor_g1`, `rollover_nal_g1_eq`).

## Limits recorded

L1. **Rational fractions supplied as inputs (`partAcbFraction`,
    `classFmvFraction`, `pucIncreaseRatio`).** Because `CaLaw.Rules.Expr`
    has no division by a variable, the proportional ratios in ss. 46(2),
    51(2)(f), and 51(3)(a) are supplied as single exact rational amounts.
    Nothing in the typed formulas checks that the underlying denominator
    is positive or equals the sum of component values.
L2. **Prose formulas with variable divisors.** Sections 47(1)(b)-(c),
    47.1(28)(a), 51(1)(d)/(d.1), and 53(1)(p)/(r) divide by a variable
    count or aggregate FMV and are carried in prose rather than typed
    `Expr`, consistent with `ita-capital-gains-core`.
L3. **s. 48.1(4)(a) bilingual period-start anomaly.** English s. 48.1(4)(a)
    measures the late period from the day referred to in s. 48.1(2) (the
    filing-due date), whereas French s. 48.1(4)(a) refers to "la date
    d'exigibilité du solde visée au paragraphe (2)" (balance-due day),
    even though French s. 48.1(2) specifies "date d'échéance de production"
    (filing-due date). The typed formula takes `monthsLate` as an input
    and does not resolve calendar date counting.
L4. **s. 53(2.1)(c) pre-year disposition gate.** The typed formula for
    `ITA-53-2.1` encodes `lesser(acbAtAcquisition, amountReceived)`, the
    ceiling when the property has not been disposed of before the year;
    where the taxpayer disposed of the property before the year, para. (c)
    fixes the ceiling at nil (carried in conditions).
L5. **Boundary-suite discrimination.** Most formulas here compare two
    variables rather than a variable against a literal threshold; the
    generated boundary suite discriminates the literal `$1,000` base in
    ss. 46(2)(a)-(b) and exercises every formula at zero and rich points,
    while the 25 golden theorems and these 32 full-range proofs cover the
    variable-vs-variable bounds and the s. 48.1(4) `$100` vs `1/400` cap
    crossover.

The claims are about the encoded formulas, not legal conclusions.
-/

namespace CaLaw.Rules

open CaLaw.Rules.CapitalGainsAcb

private theorem acb_add_nonneg {a b : Amount} (ha : ale (Amount.ofInt 0) a)
    (hb : ale (Amount.ofInt 0) b) :
    ale (Amount.ofInt 0) (amountAdd a b) := by
  have ha' : 0 ≤ a.num := ale_zero_iff.mp ha
  have hb' : 0 ≤ b.num := ale_zero_iff.mp hb
  show (0 : Int) * ((amountAdd a b).den : Int)
      ≤ (amountAdd a b).num * (1 : Int)
  simp only [amountAdd]
  have h1 := Int.mul_nonneg ha' (Int.natCast_nonneg b.den)
  have h2 := Int.mul_nonneg hb' (Int.natCast_nonneg a.den)
  omega

private theorem acb_max_ge_left {a b : Amount} : ale a (amountMax a b) := by
  by_cases h : amountLe a b = true
  · rw [amountMax, if_pos h]; exact (le_iff a b).mp h
  · rw [amountMax, if_neg h]; exact ale_refl a

private theorem acb_max_ge_right {a b : Amount} : ale b (amountMax a b) := by
  by_cases h : amountLe a b = true
  · rw [amountMax, if_pos h]; exact ale_refl b
  · rw [amountMax, if_neg h]
    have hnot : ¬ ale a b := fun hab => h ((le_iff a b).mpr hab)
    exact Int.le_of_lt (lt_of_not_ale hnot)

private theorem acb_max_le {a b c : Amount} (ha : ale a c) (hb : ale b c) :
    ale (amountMax a b) c := by
  by_cases h : amountLe a b = true
  · rw [amountMax, if_pos h]; exact hb
  · rw [amountMax, if_neg h]; exact ha

/-! ## 1. Personal-use property part dispositions, s. 46(2)(a)-(b) -/

theorem pup_part_acb_ge_actual (partAcb frac : Amount) :
    ale partAcb (pupPartAcb partAcb frac) :=
  acb_max_ge_left

theorem pup_part_acb_ge_floor (partAcb frac : Amount) :
    ale (amountMul frac (Amount.ofInt 1000)) (pupPartAcb partAcb frac) :=
  acb_max_ge_right

theorem pup_part_proceeds_ge_actual (partProceeds frac : Amount) :
    ale partProceeds (pupPartProceeds partProceeds frac) :=
  acb_max_ge_left

theorem pup_part_proceeds_ge_floor (partProceeds frac : Amount) :
    ale (amountMul frac (Amount.ofInt 1000)) (pupPartProceeds partProceeds frac) :=
  acb_max_ge_right

/-! ## 2. Small business corporation going public, s. 48.1(1) -/

theorem sbc_proceeds_ge_acb (acb fmv des : Amount) :
    ale acb (sbcGoPublicProceeds acb fmv des) :=
  acb_max_ge_left

theorem sbc_proceeds_nonneg (acb fmv des : Amount)
    (hacb : Pos acb) (h0 : ale (Amount.ofInt 0) acb) :
    ale (Amount.ofInt 0) (sbcGoPublicProceeds acb fmv des) :=
  ale_trans hacb h0 (sbc_proceeds_ge_acb acb fmv des)

theorem sbc_proceeds_le_fmv (acb fmv des : Amount) (hle : ale acb fmv) :
    ale (sbcGoPublicProceeds acb fmv des) fmv :=
  acb_max_le hle min_le_left

/-! ## 3. Late-filed election penalty and balance, s. 48.1(4)-(5) -/

theorem sbc_penalty_nonneg (p a m : Amount) (hm : ale (Amount.ofInt 0) m) :
    ale (Amount.ofInt 0) (sbcLatePenalty p a m) := by
  have hr : ale (Amount.ofInt 0) ⟨1, 400⟩ := by
    show (0 : Int) * 400 ≤ 1 * 1; omega
  have h100 : ale (Amount.ofInt 0) (Amount.ofInt 100) := by
    show (0 : Int) * 1 ≤ 100 * 1; omega
  exact min_nonneg (mul_nonneg (mul_nonneg hr excess_nonneg) hm) (mul_nonneg h100 hm)

theorem sbc_penalty_le_monthly_cap (p a m : Amount) :
    ale (sbcLatePenalty p a m) (amountMul (Amount.ofInt 100) m) :=
  min_le_right

theorem sbc_penalty_zero_when_no_gain (p a m : Amount)
    (hle : ale p a) (hm : ale (Amount.ofInt 0) m) :
    amountEq (sbcLatePenalty p a m) (Amount.ofInt 0) = true := by
  have hz : amountEq (amountExcess p a) (Amount.ofInt 0) = true := excess_eq_zero hle
  have hz_num : (amountExcess p a).num = 0 := by
    have h := amountEq_iff.mp hz
    simp only [Amount.ofInt] at h
    omega
  have hleft_num : (amountMul (amountMul ⟨1, 400⟩ (amountExcess p a)) m).num = 0 := by
    simp only [amountMul, hz_num, Int.mul_zero, Int.zero_mul]
  have hleft_le_0 : ale (amountMul (amountMul ⟨1, 400⟩ (amountExcess p a)) m) (Amount.ofInt 0) := by
    show (amountMul (amountMul ⟨1, 400⟩ (amountExcess p a)) m).num * (1 : Int) ≤ 0 * _
    rw [hleft_num]; omega
  have h100 : ale (Amount.ofInt 0) (Amount.ofInt 100) := by
    show (0 : Int) * 1 ≤ 100 * 1; omega
  have h0_le_right : ale (Amount.ofInt 0) (amountMul (Amount.ofInt 100) m) :=
    mul_nonneg h100 hm
  have hpos0 : Pos (Amount.ofInt 0) := by show (0 : Nat) < 1; omega
  have hle_both : ale (amountMul (amountMul ⟨1, 400⟩ (amountExcess p a)) m)
      (amountMul (Amount.ofInt 100) m) :=
    ale_trans hpos0 hleft_le_0 h0_le_right
  show amountEq (amountMin (amountMul (amountMul ⟨1, 400⟩ (amountExcess p a)) m)
      (amountMul (Amount.ofInt 100) m)) (Amount.ofInt 0) = true
  rw [min_eq_left_of_le ((le_iff _ _).mpr hle_both)]
  apply amountEq_iff.mpr
  simp only [Amount.ofInt, hleft_num, Int.zero_mul]

theorem sbc_penalty_balance_nonneg (assessed paid : Amount) :
    ale (Amount.ofInt 0) (sbcPenaltyBalance assessed paid) :=
  excess_nonneg

theorem sbc_penalty_balance_le_assessed (assessed paid : Amount)
    (ha : ale (Amount.ofInt 0) assessed) (hp : ale (Amount.ofInt 0) paid) :
    ale (sbcPenaltyBalance assessed paid) assessed :=
  excess_le_left ha hp

/-! ## 4. Personal-use property bad debt, s. 50(2) -/

theorem pup_bad_debt_nonneg (debtAcb pupGain : Amount) :
    ale (Amount.ofInt 0) (pupBadDebtProceeds debtAcb pupGain) :=
  excess_nonneg

theorem pup_bad_debt_le_acb (debtAcb pupGain : Amount)
    (ha : ale (Amount.ofInt 0) debtAcb) (hg : ale (Amount.ofInt 0) pupGain) :
    ale (pupBadDebtProceeds debtAcb pupGain) debtAcb :=
  excess_le_left ha hg

/-! ## 5. Convertible property with related-person benefit, s. 51(2)(d), (f) -/

theorem conv_gift_proceeds_le_fmv (acb gift fmvOld : Amount) :
    ale (convGiftProceeds acb gift fmvOld) fmvOld :=
  min_le_right

theorem conv_gift_proceeds_le_acb_plus_gift (acb gift fmvOld : Amount) :
    ale (convGiftProceeds acb gift fmvOld) (amountAdd acb gift) :=
  min_le_left

theorem conv_gift_new_cost_nonneg (classFrac acb totalNewFmv disallowedLoss : Amount)
    (hf : ale (Amount.ofInt 0) classFrac) (ha : ale (Amount.ofInt 0) acb)
    (hn : ale (Amount.ofInt 0) totalNewFmv) (hl : ale (Amount.ofInt 0) disallowedLoss) :
    ale (Amount.ofInt 0) (convGiftNewShareCost classFrac acb totalNewFmv disallowedLoss) :=
  mul_nonneg hf (min_nonneg ha (acb_add_nonneg hn hl))

/-! ## 6. Paid-up capital adjustments on share conversion, s. 51(3)(a)-(b) -/

theorem conv_puc_reduction_nonneg (totalInc oldPuc ratio : Amount)
    (hr : ale (Amount.ofInt 0) ratio) :
    ale (Amount.ofInt 0) (convPucReduction totalInc oldPuc ratio) :=
  mul_nonneg excess_nonneg hr

theorem conv_puc_addback_nonneg (actual hypo priorRed : Amount)
    (hp : ale (Amount.ofInt 0) priorRed) :
    ale (Amount.ofInt 0) (convPucAddBack actual hypo priorRed) :=
  min_nonneg excess_nonneg hp

theorem conv_puc_addback_le_prior_reductions (actual hypo priorRed : Amount) :
    ale (convPucAddBack actual hypo priorRed) priorRed :=
  min_le_right

/-! ## 7. Stock dividend cost and branch-incorporation shares, ss. 52(3), 52(7) -/

theorem stock_div_ind_nonneg (divAmt inc15 : Amount)
    (hd : ale (Amount.ofInt 0) divAmt) (hi : ale (Amount.ofInt 0) inc15) :
    ale (Amount.ofInt 0) (stockDivCostInd divAmt inc15) :=
  acb_add_nonneg hd hi

theorem stock_div_corp_nonneg (divAmt divFmv net112 gain55 red55 inc15 : Amount)
    (hg : ale (Amount.ofInt 0) gain55) (hi : ale (Amount.ofInt 0) inc15) :
    ale (Amount.ofInt 0) (stockDivCostCorp divAmt divFmv net112 gain55 red55 inc15) :=
  acb_add_nonneg (acb_add_nonneg excess_nonneg (acb_add_nonneg hg excess_nonneg)) hi

theorem branch_inc_cost_le_cost_other (costOther pucInc : Amount) :
    ale (branchIncShareCost costOther pucInc) costOther :=
  min_le_left

theorem branch_inc_cost_le_puc (costOther pucInc : Amount) :
    ale (branchIncShareCost costOther pucInc) pucInc :=
  min_le_right

/-! ## 8. Adjusted cost base adjustments, ss. 53(1.1), 53(2.1), 53(4), 53(5) -/

theorem pre1974_cap_contrib_nonneg (elected fmvConsid : Amount) :
    ale (Amount.ofInt 0) (pre1974CapContrib elected fmvConsid) :=
  excess_nonneg

theorem assistance_red_cap_le_acb (acbAcq amtRec : Amount) :
    ale (assistanceCostRedCap acbAcq amtRec) acbAcq :=
  min_le_left

theorem assistance_red_cap_le_received (acbAcq amtRec : Amount) :
    ale (assistanceCostRedCap acbAcq amtRec) amtRec :=
  min_le_right

theorem rollover_g1_nonneg (vendorG1 vendorGain : Amount) :
    ale (Amount.ofInt 0) (rolloverG1Carryover vendorG1 vendorGain) :=
  excess_nonneg

theorem rollover_g1_le_vendor_g1 (vendorG1 vendorGain : Amount)
    (hg1 : ale (Amount.ofInt 0) vendorG1) (hgain : ale (Amount.ofInt 0) vendorGain) :
    ale (rolloverG1Carryover vendorG1 vendorGain) vendorG1 :=
  excess_le_left hg1 hgain

theorem nal_g1_nonneg (vendorG1 vendorGain : Amount) :
    ale (Amount.ofInt 0) (nalG1Carryover vendorG1 vendorGain) :=
  excess_nonneg

theorem nal_g1_le_vendor_g1 (vendorG1 vendorGain : Amount)
    (hg1 : ale (Amount.ofInt 0) vendorG1) (hgain : ale (Amount.ofInt 0) vendorGain) :
    ale (nalG1Carryover vendorG1 vendorGain) vendorG1 :=
  excess_le_left hg1 hgain

theorem rollover_nal_g1_eq (vendorG1 vendorGain : Amount) :
    amountEq (rolloverG1Carryover vendorG1 vendorGain)
      (nalG1Carryover vendorG1 vendorGain) = true := by
  show amountEq (amountExcess vendorG1 vendorGain) (amountExcess vendorG1 vendorGain) = true
  exact amountEq_iff.mpr rfl

end CaLaw.Rules
