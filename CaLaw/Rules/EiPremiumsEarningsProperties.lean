import CaLaw.Rules.EiPremiumsEarnings
import CaLaw.Rules.Properties

/-!
# CaLaw.Rules.EiPremiumsEarningsProperties: EI premiums, refunds, and
penalties properties, proved over the full input range

Full-range constructive Lean 4 kernel proofs over the 35 typed formulas in
`CaLaw.Rules.EiPremiumsEarnings` (Employment Insurance Act, E-5.6, Part IV
ss. 66–108, block `ei-premiums-earnings`), using `CaLaw.Rules.Properties`
and guided by Machinery M2 (`tools/candidate_invariants.py`, 69 candidates).

All proofs are constructive over genuine quantities (`Pos`, positive
denominators) with no placeholders or unverified tactics.

Properties proved here:

1. **Core premiums & reductions (`EI-67`, `EI-68`, `EI-69-1`, `EI-78`):**
   - `employeePremium` (s. 67): non-negative on non-negative inputs,
     monotone in insurable earnings and in the applicable premium rate.
   - `employerPremium` (s. 68): non-negative, monotone, and at least
     `requiredEmployeePremiums` (`7/5 ≥ 1`) for non-negative premiums.
   - `minEmployeeShare` (`EI-69-1`, s. 69(1)): non-negative, monotone,
     and bounded above by `employerPremiumReduction` (`5/12 ≤ 1`).
   - `partTwoPaymentCeiling` (`EI-78`, s. 78): non-negative and monotone.
2. **Remittance-failure penalty ladder (`EI-82-9AI` through `EI-82-9B`):**
   - Non-negativity and monotonicity for all six tiers (`3%`, `3%`, `5%`,
     `7%`, `10%`, `20%`).
   - Full statutory tier ordering (`3% ≤ 5% ≤ 7% ≤ 10% ≤ 20%`) for all
     non-negative required remittances.
3. **Deemed non-deduction & representative liability (`EI-82-01-2`, `EI-86-4A`):**
   - `excessPaymentDeduction`: bounded above by both `itemDeduction` and
     `actualAnnualDeductions - annualDeductionsWithoutExcess`, monotone in
     `itemDeduction` and `actualAnnualDeductions`, antitone in
     `annualDeductionsWithoutExcess`.
   - `representativeLiability`: non-negative on non-negative inputs,
     bounded above by both `amountsOwed` and `distributedPropertyValue`,
     monotone in both arguments.
4. **Employee & combined low-earnings refunds (`EI-96-4`, `EI-96-5`, `EI-96-5-1`):**
   - `fullEmployeeRefund` (`EI-96-4`): non-negative and monotone.
   - `employeeThresholdRefund` (`EI-96-5`): antitone in insurable earnings
     and monotone in deducted employee premiums.
   - `combinedThresholdRefund` (`EI-96-5-1`): bounded above by
     `deductedEmployeePremiums`, monotone in `deductedEmployeePremiums`
     and combined premiums, antitone in total earnings.
5. **Historical employer refunds & caps (`EI-96-6` to `EI-96-8-98`):**
   - `refund1997` (`EI-96-6`): monotone in `laterEmployerPremium`,
     antitone in `priorEmployerPremium`.
   - `refund1998` (`EI-96-7`): monotone in `laterEmployerPremium`,
     antitone in `priorEmployerPremium`, dominated by `refund1997`
     whenever `later ≥ prior + 250`, and satisfies the exact `1/4`
     `ClawbackBound` in `priorEmployerPremium`.
   - `refundCap1996High` (`EI-96-8B`): antitone in `priorEmployerPremium`
     and bounded above by the `EI-96-8A` `$10,000` cap whenever
     `priorEmployerPremium ≥ $50,000` (seamless abutment at `$50,000`).
   - `youthRefund1999` / `youthRefund2000` (`EI-96-8-2`, `EI-96-8-3`):
     monotone in `laterQualifyingEarnings` and antitone in
     `baseQualifyingEarnings` for non-negative rate.
   - `cappedHistoricalRefund` (`EI-96-8-7`, identical formula in
     `EI-96-8-91` and `EI-96-8-94`): bounded above by `$1,000`, monotone
     in `laterEmployerPremium`, antitone in `priorEmployerPremium`.
   - `smallBusinessJobCredit2015` / `2016` (`EI-96-8-97`, `EI-96-8-98`):
     non-negative and monotone in `insuredEarningsForRefund`.
   - Constant-literal floors (`EI-96-7-1`, `EI-96-8A`, `EI-96-8-8`,
     `EI-96-8-9`, `EI-96-8-92`, `EI-96-8-93`, `EI-96-8-95`, `EI-96-8-96`).
6. **Summary fines & regulatory penalties (`EI-106-3`, `EI-108-1C`):**
   - `summaryFineMinimum` (`EI-106-3`): non-negative for non-negative
     days, bounded above by `$1,000`, monotone in days, and saturates at
     `$1,000` for `days ≥ 40`.
   - `regulatoryNoncomplianceAmount` (`EI-108-1C`): unconditional `$100`
     floor (hence unconditional `Floor`), unconditional `$2,500` ceiling,
     monotone in days, equals `$100` for `days ≤ 4`, and saturates at
     `$2,500` for `days ≥ 100`.
7. **Variable isolation (`UsesOnly`):**
   - Core premium, reduction, fine, and penalty formulas depend only on
     their declared variables.
-/

namespace CaLaw.Rules.EiPremiumsEarningsProperties

open CaLaw.Rules
open CaLaw.Rules.EiPremiumsEarnings

-- ============================================================================
-- Helper arithmetic lemmas
-- ============================================================================

private theorem pos_ofInt (n : Int) : Pos (Amount.ofInt n) := Nat.one_pos

private theorem ale_zero_lit {n : Int} {d : Nat} (hn : 0 ≤ n) :
    ale (Amount.ofInt 0) (⟨n, d⟩ : Amount) := by
  show (0 : Int) * (d : Int) ≤ n * (1 : Int)
  simpa using hn

private theorem mul_mono_left {a b c : Amount}
    (hc : ale (Amount.ofInt 0) c) (hab : ale a b) :
    ale (amountMul a c) (amountMul b c) := by
  have hc0 : (0 : Int) ≤ c.num := ale_zero_iff.mp hc
  have hcd : (0 : Int) ≤ (c.den : Int) := Int.natCast_nonneg c.den
  show (a.num * c.num) * ((b.den * c.den : Nat) : Int) ≤
       (b.num * c.num) * ((a.den * c.den : Nat) : Int)
  have h1 : a.num * (b.den : Int) * c.num ≤ b.num * (a.den : Int) * c.num :=
    Int.mul_le_mul_of_nonneg_right hab hc0
  have h2 : (a.num * (b.den : Int) * c.num) * (c.den : Int) ≤
            (b.num * (a.den : Int) * c.num) * (c.den : Int) :=
    Int.mul_le_mul_of_nonneg_right h1 hcd
  rw [Int.natCast_mul, Int.natCast_mul]
  have lhs : (a.num * c.num) * ((b.den : Int) * (c.den : Int)) =
             (a.num * (b.den : Int) * c.num) * (c.den : Int) := by ac_rfl
  have rhs : (b.num * c.num) * ((a.den : Int) * (c.den : Int)) =
             (b.num * (a.den : Int) * c.num) * (c.den : Int) := by ac_rfl
  rw [lhs, rhs]
  exact h2

private theorem max_ge_left {a b : Amount} : ale a (amountMax a b) := by
  unfold amountMax
  split
  · rename_i h
    exact (le_iff a b).mp h
  · exact ale_refl a

private theorem max_ge_right {a b : Amount} : ale b (amountMax a b) := by
  unfold amountMax
  split
  · exact ale_refl b
  · rename_i h
    have hlt : b.num * (a.den : Int) < a.num * (b.den : Int) :=
      lt_of_not_ale (fun ha => h ((le_iff a b).mpr ha))
    exact Int.le_of_lt hlt

-- ============================================================================
-- Named evaluators for formulas without existing wrappers
-- ============================================================================

def minEmployeeShare (employerPremiumReduction : Amount) : Amount :=
  evalExpr [("employerPremiumReduction", employerPremiumReduction)]
    (rule_EI_69_1.formula.getD (.lit (Amount.ofInt 0)))

def remittancePenalty3a (requiredRemittance : Amount) : Amount :=
  evalExpr [("requiredRemittance", requiredRemittance)]
    (rule_EI_82_9AI.formula.getD (.lit (Amount.ofInt 0)))

def remittancePenalty3b (requiredRemittance : Amount) : Amount :=
  evalExpr [("requiredRemittance", requiredRemittance)]
    (rule_EI_82_9AIIA.formula.getD (.lit (Amount.ofInt 0)))

def remittancePenalty5 (requiredRemittance : Amount) : Amount :=
  evalExpr [("requiredRemittance", requiredRemittance)]
    (rule_EI_82_9AIIB.formula.getD (.lit (Amount.ofInt 0)))

def remittancePenalty7 (requiredRemittance : Amount) : Amount :=
  evalExpr [("requiredRemittance", requiredRemittance)]
    (rule_EI_82_9AIIC.formula.getD (.lit (Amount.ofInt 0)))

def remittancePenalty10 (requiredRemittance : Amount) : Amount :=
  evalExpr [("requiredRemittance", requiredRemittance)]
    (rule_EI_82_9AIII.formula.getD (.lit (Amount.ofInt 0)))

def remittancePenalty20 (requiredRemittance : Amount) : Amount :=
  evalExpr [("requiredRemittance", requiredRemittance)]
    (rule_EI_82_9B.formula.getD (.lit (Amount.ofInt 0)))

def fullEmployeeRefund (deductedEmployeePremiums : Amount) : Amount :=
  evalExpr [("deductedEmployeePremiums", deductedEmployeePremiums)]
    (rule_EI_96_4.formula.getD (.lit (Amount.ofInt 0)))

def refund1997 (priorEmployerPremium laterEmployerPremium : Amount) : Amount :=
  evalExpr [("priorEmployerPremium", priorEmployerPremium),
            ("laterEmployerPremium", laterEmployerPremium)]
    (rule_EI_96_6.formula.getD (.lit (Amount.ofInt 0)))

def refund1998 (priorEmployerPremium laterEmployerPremium : Amount) : Amount :=
  evalExpr [("priorEmployerPremium", priorEmployerPremium),
            ("laterEmployerPremium", laterEmployerPremium)]
    (rule_EI_96_7.formula.getD (.lit (Amount.ofInt 0)))

def refundCap1996Low : Amount :=
  evalExpr [] (rule_EI_96_8A.formula.getD (.lit (Amount.ofInt 0)))

def refundCap1996High (priorEmployerPremium : Amount) : Amount :=
  evalExpr [("priorEmployerPremium", priorEmployerPremium)]
    (rule_EI_96_8B.formula.getD (.lit (Amount.ofInt 0)))

def youthRefund1999 (baseQualifyingEarnings laterQualifyingEarnings currentRefundYearRate : Amount) : Amount :=
  evalExpr [("baseQualifyingEarnings", baseQualifyingEarnings),
            ("laterQualifyingEarnings", laterQualifyingEarnings),
            ("currentRefundYearRate", currentRefundYearRate)]
    (rule_EI_96_8_2.formula.getD (.lit (Amount.ofInt 0)))

def youthRefund2000 (baseQualifyingEarnings laterQualifyingEarnings currentRefundYearRate : Amount) : Amount :=
  evalExpr [("baseQualifyingEarnings", baseQualifyingEarnings),
            ("laterQualifyingEarnings", laterQualifyingEarnings),
            ("currentRefundYearRate", currentRefundYearRate)]
    (rule_EI_96_8_3.formula.getD (.lit (Amount.ofInt 0)))

def smallBusinessJobCredit2015 (insuredEarningsForRefund : Amount) : Amount :=
  evalExpr [("insuredEarningsForRefund", insuredEarningsForRefund)]
    (rule_EI_96_8_97.formula.getD (.lit (Amount.ofInt 0)))

def smallBusinessJobCredit2016 (insuredEarningsForRefund : Amount) : Amount :=
  evalExpr [("insuredEarningsForRefund", insuredEarningsForRefund)]
    (rule_EI_96_8_98.formula.getD (.lit (Amount.ofInt 0)))

-- ============================================================================
-- Reduction equations (connecting evaluators to Amount operations)
-- ============================================================================

private theorem employeePremium_eq (rate earn : Amount) :
    employeePremium rate earn = amountMul earn rate := rfl

private theorem employerPremium_eq (emp : Amount) :
    employerPremium emp = amountMul ⟨7, 5⟩ emp := rfl

private theorem minEmployeeShare_eq (red : Amount) :
    minEmployeeShare red = amountMul ⟨5, 12⟩ red := rfl

private theorem partTwoPaymentCeiling_eq (est : Amount) :
    partTwoPaymentCeiling est = amountMul ⟨8, 1000⟩ est := rfl

private theorem remittancePenalty3a_eq (r : Amount) :
    remittancePenalty3a r = amountMul ⟨3, 100⟩ r := rfl

private theorem remittancePenalty3b_eq (r : Amount) :
    remittancePenalty3b r = amountMul ⟨3, 100⟩ r := rfl

private theorem remittancePenalty5_eq (r : Amount) :
    remittancePenalty5 r = amountMul ⟨5, 100⟩ r := rfl

private theorem remittancePenalty7_eq (r : Amount) :
    remittancePenalty7 r = amountMul ⟨7, 100⟩ r := rfl

private theorem remittancePenalty10_eq (r : Amount) :
    remittancePenalty10 r = amountMul ⟨10, 100⟩ r := rfl

private theorem remittancePenalty20_eq (r : Amount) :
    remittancePenalty20 r = amountMul ⟨20, 100⟩ r := rfl

private theorem excessPaymentDeduction_eq (item actual withoutExcess : Amount) :
    excessPaymentDeduction item actual withoutExcess =
      amountMin item (amountSub actual withoutExcess) := rfl

private theorem representativeLiability_eq (owed prop : Amount) :
    representativeLiability owed prop = amountMin owed prop := rfl

private theorem fullEmployeeRefund_eq (ded : Amount) :
    fullEmployeeRefund ded = ded := rfl

private theorem employeeThresholdRefund_eq (earn ded : Amount) :
    employeeThresholdRefund earn ded =
      amountSub ⟨2000, 1⟩ (amountSub earn ded) := rfl

private theorem combinedThresholdRefund_eq (tot comb ded : Amount) :
    combinedThresholdRefund tot comb ded =
      amountMin ded (amountSub ⟨2000, 1⟩ (amountSub tot comb)) := rfl

private theorem refund1997_eq (prior later : Amount) :
    refund1997 prior later =
      amountSub later (amountAdd prior ⟨250, 1⟩) := rfl

private theorem refund1998_eq (prior later : Amount) :
    refund1998 prior later =
      amountMul ⟨1, 4⟩ (amountSub later (amountAdd prior ⟨250, 1⟩)) := rfl

private theorem refundCap1996High_eq (prior : Amount) :
    refundCap1996High prior = amountSub ⟨60000, 1⟩ prior := rfl

private theorem youthRefund1999_eq (base later rate : Amount) :
    youthRefund1999 base later rate =
      amountMul (amountSub later base) (amountMul ⟨7, 5⟩ rate) := rfl

private theorem cappedHistoricalRefund_eq (prior later : Amount) :
    cappedHistoricalRefund prior later =
      amountMin ⟨1000, 1⟩ (amountSub later prior) := rfl

private theorem smallBusinessJobCredit2015_eq (earn : Amount) :
    smallBusinessJobCredit2015 earn =
      amountMul ⟨7, 5⟩ (amountMul ⟨28, 10000⟩ earn) := rfl

private theorem summaryFineMinimum_eq (days : Amount) :
    summaryFineMinimum days =
      amountMin ⟨1000, 1⟩ (amountMul ⟨25, 1⟩ days) := rfl

private theorem regulatoryNoncomplianceAmount_eq (days : Amount) :
    regulatoryNoncomplianceAmount days =
      amountMin ⟨2500, 1⟩ (amountMax ⟨100, 1⟩ (amountMul ⟨25, 1⟩ days)) := rfl

-- ============================================================================
-- 1. Core premiums & reductions (EI-67, EI-68, EI-69-1, EI-78)
-- ============================================================================

/-- `EI-67` (s. 67): employee premium is non-negative on non-negative
    insurable earnings and premium rate. -/
theorem employeePremium_nonneg (rate earn : Amount)
    (hr : ale (Amount.ofInt 0) rate) (he : ale (Amount.ofInt 0) earn) :
    ale (Amount.ofInt 0) (employeePremium rate earn) := by
  rw [employeePremium_eq]
  exact mul_nonneg he hr

/-- `EI-67` (s. 67): employee premium is monotone in insurable earnings
    for any non-negative premium rate. -/
theorem employeePremium_monotone_earnings (rate : Amount)
    (hr : ale (Amount.ofInt 0) rate) :
    Monotone (employeePremium rate) := by
  intro x y _ _ hxy
  rw [employeePremium_eq, employeePremium_eq]
  exact mul_mono_left hr hxy

/-- `EI-67` (s. 67): employee premium is monotone in the premium rate for
    any non-negative insurable earnings. -/
theorem employeePremium_monotone_rate (earn : Amount)
    (he : ale (Amount.ofInt 0) earn) :
    Monotone (fun r => employeePremium r earn) := by
  intro x y _ _ hxy
  dsimp only
  rw [employeePremium_eq, employeePremium_eq]
  exact mul_mono_right he hxy

/-- `EI-68` (s. 68): employer premium is non-negative on non-negative
    required employee premiums. -/
theorem employerPremium_nonneg (emp : Amount)
    (he : ale (Amount.ofInt 0) emp) :
    ale (Amount.ofInt 0) (employerPremium emp) := by
  rw [employerPremium_eq]
  exact mul_nonneg (ale_zero_lit (by omega)) he

/-- `EI-68` (s. 68): employer premium is monotone in required employee
    premiums over the full input range. -/
theorem employerPremium_monotone : Monotone employerPremium := by
  intro x y _ _ hxy
  rw [employerPremium_eq, employerPremium_eq]
  exact mul_mono_right (ale_zero_lit (by omega)) hxy

/-- `EI-68` (s. 68): the 1.4x employer premium is never less than the
    underlying employee premium for any non-negative employee premium. -/
theorem employerPremium_ge_employee (emp : Amount)
    (he : ale (Amount.ofInt 0) emp) :
    ale emp (employerPremium emp) := by
  rw [employerPremium_eq]
  have he0 : (0 : Int) ≤ emp.num := ale_zero_iff.mp he
  have hden : (0 : Int) ≤ (emp.den : Int) := Int.natCast_nonneg emp.den
  show emp.num * ((5 * emp.den : Nat) : Int) ≤ (7 * emp.num) * (emp.den : Int)
  rw [Int.natCast_mul]
  have hmul : (0 : Int) ≤ emp.num * (emp.den : Int) := Int.mul_nonneg he0 hden
  have h1 : emp.num * (((5 : Nat) : Int) * (emp.den : Int)) = 5 * (emp.num * (emp.den : Int)) := by
    have : ((5 : Nat) : Int) = 5 := rfl
    rw [this]; ac_rfl
  have h2 : (7 * emp.num) * (emp.den : Int) = 7 * (emp.num * (emp.den : Int)) := by ac_rfl
  rw [h1, h2]
  omega

/-- `EI-69-1` (s. 69(1)): minimum 5/12 employee share of an employer
    premium reduction is non-negative on non-negative reduction. -/
theorem minEmployeeShare_nonneg (red : Amount)
    (hr : ale (Amount.ofInt 0) red) :
    ale (Amount.ofInt 0) (minEmployeeShare red) := by
  rw [minEmployeeShare_eq]
  exact mul_nonneg (ale_zero_lit (by omega)) hr

/-- `EI-69-1` (s. 69(1)): minimum employee share is monotone in the
    employer premium reduction. -/
theorem minEmployeeShare_monotone : Monotone minEmployeeShare := by
  intro x y _ _ hxy
  rw [minEmployeeShare_eq, minEmployeeShare_eq]
  exact mul_mono_right (ale_zero_lit (by omega)) hxy

/-- `EI-69-1` (s. 69(1)): minimum 5/12 employee share never exceeds the
    full employer premium reduction for non-negative reductions. -/
theorem minEmployeeShare_le_reduction (red : Amount)
    (hr : ale (Amount.ofInt 0) red) :
    ale (minEmployeeShare red) red := by
  rw [minEmployeeShare_eq]
  have hr0 : (0 : Int) ≤ red.num := ale_zero_iff.mp hr
  have hden : (0 : Int) ≤ (red.den : Int) := Int.natCast_nonneg red.den
  show (5 * red.num) * (red.den : Int) ≤ red.num * ((12 * red.den : Nat) : Int)
  rw [Int.natCast_mul]
  have hmul : (0 : Int) ≤ red.num * (red.den : Int) := Int.mul_nonneg hr0 hden
  have h1 : (5 * red.num) * (red.den : Int) = 5 * (red.num * (red.den : Int)) := by ac_rfl
  have h2 : red.num * (((12 : Nat) : Int) * (red.den : Int)) = 12 * (red.num * (red.den : Int)) := by
    have : ((12 : Nat) : Int) = 12 := rfl
    rw [this]; ac_rfl
  rw [h1, h2]
  omega

/-- `EI-78` (s. 78): annual 0.8% Part II ceiling is non-negative on
    non-negative estimated deducted insurable earnings. -/
theorem partTwoPaymentCeiling_nonneg (est : Amount)
    (he : ale (Amount.ofInt 0) est) :
    ale (Amount.ofInt 0) (partTwoPaymentCeiling est) := by
  rw [partTwoPaymentCeiling_eq]
  exact mul_nonneg (ale_zero_lit (by omega)) he

/-- `EI-78` (s. 78): annual Part II ceiling is monotone in estimated
    deducted insurable earnings. -/
theorem partTwoPaymentCeiling_monotone : Monotone partTwoPaymentCeiling := by
  intro x y _ _ hxy
  rw [partTwoPaymentCeiling_eq, partTwoPaymentCeiling_eq]
  exact mul_mono_right (ale_zero_lit (by omega)) hxy

-- ============================================================================
-- 2. Remittance-failure penalty ladder (EI-82-9AI to EI-82-9B)
-- ============================================================================

theorem remittancePenalty3a_nonneg (r : Amount) (hr : ale (Amount.ofInt 0) r) :
    ale (Amount.ofInt 0) (remittancePenalty3a r) :=
  mul_nonneg (ale_zero_lit (by omega)) hr

theorem remittancePenalty3a_monotone : Monotone remittancePenalty3a := by
  intro x y _ _ hxy
  exact mul_mono_right (ale_zero_lit (by omega)) hxy

theorem remittancePenalty3b_eq_3a (r : Amount) :
    remittancePenalty3b r = remittancePenalty3a r := rfl

theorem remittancePenalty5_nonneg (r : Amount) (hr : ale (Amount.ofInt 0) r) :
    ale (Amount.ofInt 0) (remittancePenalty5 r) :=
  mul_nonneg (ale_zero_lit (by omega)) hr

theorem remittancePenalty5_monotone : Monotone remittancePenalty5 := by
  intro x y _ _ hxy
  exact mul_mono_right (ale_zero_lit (by omega)) hxy

theorem remittancePenalty7_nonneg (r : Amount) (hr : ale (Amount.ofInt 0) r) :
    ale (Amount.ofInt 0) (remittancePenalty7 r) :=
  mul_nonneg (ale_zero_lit (by omega)) hr

theorem remittancePenalty7_monotone : Monotone remittancePenalty7 := by
  intro x y _ _ hxy
  exact mul_mono_right (ale_zero_lit (by omega)) hxy

theorem remittancePenalty10_nonneg (r : Amount) (hr : ale (Amount.ofInt 0) r) :
    ale (Amount.ofInt 0) (remittancePenalty10 r) :=
  mul_nonneg (ale_zero_lit (by omega)) hr

theorem remittancePenalty10_monotone : Monotone remittancePenalty10 := by
  intro x y _ _ hxy
  exact mul_mono_right (ale_zero_lit (by omega)) hxy

theorem remittancePenalty20_nonneg (r : Amount) (hr : ale (Amount.ofInt 0) r) :
    ale (Amount.ofInt 0) (remittancePenalty20 r) :=
  mul_nonneg (ale_zero_lit (by omega)) hr

theorem remittancePenalty20_monotone : Monotone remittancePenalty20 := by
  intro x y _ _ hxy
  exact mul_mono_right (ale_zero_lit (by omega)) hxy

/-- Statutory penalty escalation across `s. 82(9)` (`EI-82-9AI` through
    `EI-82-9B`): for any non-negative unremitted amount, the tiers are
    strictly ordered `3% ≤ 5% ≤ 7% ≤ 10% ≤ 20%`. -/
theorem remittancePenalty_tier_order (r : Amount) (hr : ale (Amount.ofInt 0) r) :
    ale (remittancePenalty3a r) (remittancePenalty5 r) ∧
    ale (remittancePenalty5 r) (remittancePenalty7 r) ∧
    ale (remittancePenalty7 r) (remittancePenalty10 r) ∧
    ale (remittancePenalty10 r) (remittancePenalty20 r) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [remittancePenalty3a_eq, remittancePenalty5_eq]
    exact mul_mono_left hr (by show (3 : Int) * 100 ≤ 5 * 100; omega)
  · rw [remittancePenalty5_eq, remittancePenalty7_eq]
    exact mul_mono_left hr (by show (5 : Int) * 100 ≤ 7 * 100; omega)
  · rw [remittancePenalty7_eq, remittancePenalty10_eq]
    exact mul_mono_left hr (by show (7 : Int) * 100 ≤ 10 * 100; omega)
  · rw [remittancePenalty10_eq, remittancePenalty20_eq]
    exact mul_mono_left hr (by show (10 : Int) * 100 ≤ 20 * 100; omega)

-- ============================================================================
-- 3. Deemed non-deduction & representative liability (EI-82-01-2, EI-86-4A)
-- ============================================================================

/-- `EI-82-01-2` (s. 82.01(2)): deemed non-deducted amount never exceeds
    the actual item deduction. -/
theorem excessPaymentDeduction_le_item (item actual withoutExcess : Amount) :
    ale (excessPaymentDeduction item actual withoutExcess) item := by
  rw [excessPaymentDeduction_eq]
  exact min_le_left

/-- `EI-82-01-2` (s. 82.01(2)): deemed non-deducted amount never exceeds
    `actualAnnualDeductions - annualDeductionsWithoutExcess`. -/
theorem excessPaymentDeduction_le_diff (item actual withoutExcess : Amount) :
    ale (excessPaymentDeduction item actual withoutExcess)
      (amountSub actual withoutExcess) := by
  rw [excessPaymentDeduction_eq]
  exact min_le_right

/-- `EI-82-01-2` (s. 82.01(2)): monotone in `itemDeduction`. -/
theorem excessPaymentDeduction_monotone_item (actual withoutExcess : Amount) :
    Monotone (fun item => excessPaymentDeduction item actual withoutExcess) := by
  intro x y hx _ hxy
  dsimp only
  rw [excessPaymentDeduction_eq, excessPaymentDeduction_eq]
  exact min_mono_left hx hxy

/-- `EI-82-01-2` (s. 82.01(2)): monotone in `actualAnnualDeductions`. -/
theorem excessPaymentDeduction_monotone_actual (item withoutExcess : Amount)
    (hw : Pos withoutExcess) :
    Monotone (fun actual => excessPaymentDeduction item actual withoutExcess) := by
  intro x y hx _ hxy
  dsimp only
  rw [excessPaymentDeduction_eq, excessPaymentDeduction_eq]
  exact min_mono_right (pos_sub hx hw) (sub_mono_left hxy)

/-- `EI-82-01-2` (s. 82.01(2)): antitone in `annualDeductionsWithoutExcess`. -/
theorem excessPaymentDeduction_antitone_without (item actual : Amount)
    (ha : Pos actual) :
    Antitone (fun withoutExcess => excessPaymentDeduction item actual withoutExcess) := by
  intro x y _ hy hxy
  dsimp only
  rw [excessPaymentDeduction_eq, excessPaymentDeduction_eq]
  exact min_mono_right (pos_sub ha hy) (sub_anti_right hxy)

/-- `EI-86-4A` (s. 86(4)): personal liability of a representative is
    non-negative on non-negative amounts owed and distributed property. -/
theorem representativeLiability_nonneg (owed prop : Amount)
    (ho : ale (Amount.ofInt 0) owed) (hp : ale (Amount.ofInt 0) prop) :
    ale (Amount.ofInt 0) (representativeLiability owed prop) := by
  rw [representativeLiability_eq]
  exact min_nonneg ho hp

/-- `EI-86-4A` (s. 86(4)): liability never exceeds `amountsOwed`. -/
theorem representativeLiability_le_owed (owed prop : Amount) :
    ale (representativeLiability owed prop) owed := by
  rw [representativeLiability_eq]
  exact min_le_left

/-- `EI-86-4A` (s. 86(4)): liability never exceeds `distributedPropertyValue`. -/
theorem representativeLiability_le_property (owed prop : Amount) :
    ale (representativeLiability owed prop) prop := by
  rw [representativeLiability_eq]
  exact min_le_right

/-- `EI-86-4A` (s. 86(4)): monotone in `amountsOwed`. -/
theorem representativeLiability_monotone_owed (prop : Amount) :
    Monotone (fun owed => representativeLiability owed prop) := by
  intro x y hx _ hxy
  dsimp only
  rw [representativeLiability_eq, representativeLiability_eq]
  exact min_mono_left hx hxy

/-- `EI-86-4A` (s. 86(4)): monotone in `distributedPropertyValue`. -/
theorem representativeLiability_monotone_property (owed : Amount) :
    Monotone (representativeLiability owed) := by
  intro x y hx _ hxy
  rw [representativeLiability_eq, representativeLiability_eq]
  exact min_mono_right hx hxy

-- ============================================================================
-- 4. Employee & combined low-earnings refunds (EI-96-4, EI-96-5, EI-96-5-1)
-- ============================================================================

/-- `EI-96-4` (s. 96(4)): full employee refund is non-negative on
    non-negative deducted employee premiums. -/
theorem fullEmployeeRefund_nonneg (ded : Amount)
    (hd : ale (Amount.ofInt 0) ded) :
    ale (Amount.ofInt 0) (fullEmployeeRefund ded) := hd

/-- `EI-96-4` (s. 96(4)): full employee refund is monotone in deducted
    employee premiums. -/
theorem fullEmployeeRefund_monotone : Monotone fullEmployeeRefund := by
  intro x y _ _ hxy
  exact hxy

/-- `EI-96-5` (s. 96(5)): threshold refund is antitone in insurable
    earnings. -/
theorem employeeThresholdRefund_antitone_earnings (ded : Amount) :
    Antitone (fun earn => employeeThresholdRefund earn ded) := by
  intro x y _ _ hxy
  dsimp only
  rw [employeeThresholdRefund_eq, employeeThresholdRefund_eq]
  exact sub_anti_right (sub_mono_left hxy)

/-- `EI-96-5` (s. 96(5)): threshold refund is monotone in deducted
    employee premiums. -/
theorem employeeThresholdRefund_monotone_deducted (earn : Amount) :
    Monotone (employeeThresholdRefund earn) := by
  intro x y _ _ hxy
  rw [employeeThresholdRefund_eq, employeeThresholdRefund_eq]
  exact sub_anti_right (sub_anti_right hxy)

/-- `EI-96-5-1` (s. 96(5.1)): combined threshold refund never exceeds
    `deductedEmployeePremiums`. -/
theorem combinedThresholdRefund_le_deducted (tot comb ded : Amount) :
    ale (combinedThresholdRefund tot comb ded) ded := by
  rw [combinedThresholdRefund_eq]
  exact min_le_left

/-- `EI-96-5-1` (s. 96(5.1)): monotone in `deductedEmployeePremiums`. -/
theorem combinedThresholdRefund_monotone_deducted (tot comb : Amount) :
    Monotone (combinedThresholdRefund tot comb) := by
  intro x y hx _ hxy
  rw [combinedThresholdRefund_eq, combinedThresholdRefund_eq]
  exact min_mono_left hx hxy

/-- `EI-96-5-1` (s. 96(5.1)): antitone in total employment and
    self-employment earnings. -/
theorem combinedThresholdRefund_antitone_earnings (comb ded : Amount)
    (hc : Pos comb) :
    Antitone (fun tot => combinedThresholdRefund tot comb ded) := by
  intro x y _ hy hxy
  dsimp only
  rw [combinedThresholdRefund_eq, combinedThresholdRefund_eq]
  exact min_mono_right (pos_sub (pos_ofInt 2000) (pos_sub hy hc))
    (sub_anti_right (sub_mono_left hxy))

/-- `EI-96-5-1` (s. 96(5.1)): monotone in combined employee and
    self-employment premiums. -/
theorem combinedThresholdRefund_monotone_combined (tot ded : Amount)
    (ht : Pos tot) :
    Monotone (fun comb => combinedThresholdRefund tot comb ded) := by
  intro x y hx _ hxy
  dsimp only
  rw [combinedThresholdRefund_eq, combinedThresholdRefund_eq]
  exact min_mono_right (pos_sub (pos_ofInt 2000) (pos_sub ht hx))
    (sub_anti_right (sub_anti_right hxy))

-- ============================================================================
-- 5. Historical employer refunds & caps (EI-96-6 to EI-96-8-98)
-- ============================================================================

/-- `EI-96-6` (s. 96(6)): 1997 employer refund is monotone in later
    employer premiums. -/
theorem refund1997_monotone_later (prior : Amount) :
    Monotone (refund1997 prior) := by
  intro x y _ _ hxy
  rw [refund1997_eq, refund1997_eq]
  exact sub_mono_left hxy

/-- `EI-96-6` (s. 96(6)): 1997 employer refund is antitone in prior
    employer premiums. -/
theorem refund1997_antitone_prior (later : Amount) :
    Antitone (fun prior => refund1997 prior later) := by
  intro x y _ _ hxy
  dsimp only
  rw [refund1997_eq, refund1997_eq]
  exact sub_anti_right (add_mono_left hxy)

/-- `EI-96-7` (s. 96(7)): 1998 employer refund is monotone in later
    employer premiums. -/
theorem refund1998_monotone_later (prior : Amount) :
    Monotone (refund1998 prior) := by
  intro x y _ _ hxy
  rw [refund1998_eq, refund1998_eq]
  exact mul_mono_right (ale_zero_lit (by omega)) (sub_mono_left hxy)

/-- `EI-96-7` (s. 96(7)): 1998 employer refund is antitone in prior
    employer premiums. -/
theorem refund1998_antitone_prior (later : Amount) :
    Antitone (fun prior => refund1998 prior later) := by
  intro x y _ _ hxy
  dsimp only
  rw [refund1998_eq, refund1998_eq]
  exact mul_mono_right (ale_zero_lit (by omega)) (sub_anti_right (add_mono_left hxy))

/-- `EI-96-7` (s. 96(7)): exact 1/4 `ClawbackBound` in `priorEmployerPremium`
    (confirms Machinery M2 candidate `M2-040` over the full input range):
    raising `prior` from `x` to `y` reduces `refund1998` by exactly
    `(1/4) * (y - x)`, hence by at most `(1/4) * (y - x)`. -/
theorem refund1998_clawback_quarter (later : Amount) (hl : Pos later) :
    ClawbackBound (fun prior => refund1998 prior later) ⟨1, 4⟩ := by
  intro x y hx hy _
  dsimp only
  rw [refund1998_eq, refund1998_eq]
  have hdiff : amountEq
      (amountSub (amountSub later (amountAdd x ⟨250, 1⟩))
                 (amountSub later (amountAdd y ⟨250, 1⟩)))
      (amountSub y x) = true := by
    have h1 := sub_sub_same_left_eq (a := later)
      (b1 := amountAdd x ⟨250, 1⟩) (b2 := amountAdd y ⟨250, 1⟩)
    have h2 := @sub_add_same_right_eq x y ⟨250, 1⟩
    -- Chain amountEq via ale in both directions
    have ⟨h1a, h1b⟩ := ale_of_amountEq h1
    have ⟨h2a, h2b⟩ := ale_of_amountEq h2
    have hpos_mid : Pos (amountSub (amountAdd y ⟨250, 1⟩) (amountAdd x ⟨250, 1⟩)) :=
      pos_sub (pos_add hy (pos_ofInt 250)) (pos_add hx (pos_ofInt 250))
    have ha := ale_trans hpos_mid h1a h2a
    have hb := ale_trans hpos_mid h2b h1b
    exact amountEq_iff.mpr (Int.le_antisymm ha hb)
  have hmul_dist := mul_sub_distrib_eq (r := ⟨1, 4⟩)
    (a := amountSub later (amountAdd x ⟨250, 1⟩))
    (b := amountSub later (amountAdd y ⟨250, 1⟩))
  have ⟨hd1, _⟩ := ale_of_amountEq hmul_dist
  have ⟨he1, _⟩ := ale_of_amountEq hdiff
  have hstep := mul_mono_right (r := ⟨1, 4⟩) (ale_zero_lit (by omega)) he1
  have hpos_mid : Pos (amountMul ⟨1, 4⟩
      (amountSub (amountSub later (amountAdd x ⟨250, 1⟩))
                 (amountSub later (amountAdd y ⟨250, 1⟩)))) :=
    pos_mul (by show (0 : Nat) < 4; omega)
      (pos_sub (pos_sub hl (pos_add hx (pos_ofInt 250)))
               (pos_sub hl (pos_add hy (pos_ofInt 250))))
  exact ale_trans hpos_mid hd1 hstep

/-- `EI-96-6` vs `EI-96-7`: whenever `later ≥ prior + 250`, the 1998
    quarter-difference refund never exceeds the 1997 full-difference
    refund. -/
theorem refund1998_le_refund1997_of_nonneg (prior later : Amount)
    (h : ale (amountAdd prior ⟨250, 1⟩) later) :
    ale (refund1998 prior later) (refund1997 prior later) := by
  rw [refund1998_eq, refund1997_eq]
  have hd : ale (Amount.ofInt 0) (amountSub later (amountAdd prior ⟨250, 1⟩)) :=
    sub_nonneg_of_le h
  let d := amountSub later (amountAdd prior ⟨250, 1⟩)
  have hd0 : (0 : Int) ≤ d.num := ale_zero_iff.mp hd
  have hden : (0 : Int) ≤ (d.den : Int) := Int.natCast_nonneg d.den
  show (1 * d.num) * (d.den : Int) ≤ d.num * ((4 * d.den : Nat) : Int)
  rw [Int.natCast_mul]
  have hmul : (0 : Int) ≤ d.num * (d.den : Int) := Int.mul_nonneg hd0 hden
  have h1 : (1 * d.num) * (d.den : Int) = 1 * (d.num * (d.den : Int)) := by ac_rfl
  have h2 : d.num * (((4 : Nat) : Int) * (d.den : Int)) = 4 * (d.num * (d.den : Int)) := by
    have : ((4 : Nat) : Int) = 4 := rfl
    rw [this]; ac_rfl
  rw [h1, h2]
  omega

/-- `EI-96-8B` (s. 96(8)(b)): upper-band refund cap is antitone in
    1996 employer premium. -/
theorem refundCap1996High_antitone : Antitone refundCap1996High := by
  intro x y _ _ hxy
  rw [refundCap1996High_eq, refundCap1996High_eq]
  exact sub_anti_right hxy

/-- `EI-96-8A` / `EI-96-8B` abutment at `$50,000`: whenever 1996 employer
    premium is at least `$50,000`, the s. 96(8)(b) cap `60000 - P1` is at
    most the s. 96(8)(a) `$10,000` cap. -/
theorem refundCap1996High_le_low_of_ge_50000 (prior : Amount)
    (h : ale ⟨50000, 1⟩ prior) :
    ale (refundCap1996High prior) refundCap1996Low := by
  rw [refundCap1996High_eq]
  have h' : (50000 : Int) * (prior.den : Int) ≤ prior.num * (1 : Int) := h
  show (60000 * (prior.den : Int) - prior.num * 1) * 1 ≤ 10000 * ((1 * prior.den : Nat) : Int)
  rw [Int.natCast_mul]
  omega

/-- `EI-96-8-2` / `EI-96-8-3`: the 1999 and 2000 youth-hiring refunds share
    the same typed formula structure and are monotone in later qualifying
    earnings for any non-negative premium rate. -/
theorem youthRefund1999_eq_2000 (base later rate : Amount) :
    youthRefund1999 base later rate = youthRefund2000 base later rate := rfl

theorem youthRefund1999_monotone_later (base rate : Amount)
    (hr : ale (Amount.ofInt 0) rate) :
    Monotone (fun later => youthRefund1999 base later rate) := by
  intro x y _ _ hxy
  dsimp only
  rw [youthRefund1999_eq, youthRefund1999_eq]
  exact mul_mono_left (mul_nonneg (ale_zero_lit (by omega)) hr) (sub_mono_left hxy)

theorem youthRefund1999_antitone_base (later rate : Amount)
    (hr : ale (Amount.ofInt 0) rate) :
    Antitone (fun base => youthRefund1999 base later rate) := by
  intro x y _ _ hxy
  dsimp only
  rw [youthRefund1999_eq, youthRefund1999_eq]
  exact mul_mono_left (mul_nonneg (ale_zero_lit (by omega)) hr) (sub_anti_right hxy)

/-- `EI-96-8-7` (s. 96(8.7), identical formula in `EI-96-8-91` and
    `EI-96-8-94`): capped historical employer refund never exceeds `$1,000`. -/
theorem cappedHistoricalRefund_le_1000 (prior later : Amount) :
    ale (cappedHistoricalRefund prior later) ⟨1000, 1⟩ := by
  rw [cappedHistoricalRefund_eq]
  exact min_le_left

/-- `EI-96-8-7` / `EI-96-8-91` / `EI-96-8-94`: monotone in later employer
    premium. -/
theorem cappedHistoricalRefund_monotone_later (prior : Amount) (hp : Pos prior) :
    Monotone (cappedHistoricalRefund prior) := by
  intro x y hx _ hxy
  rw [cappedHistoricalRefund_eq, cappedHistoricalRefund_eq]
  exact min_mono_right (pos_sub hx hp) (sub_mono_left hxy)

/-- `EI-96-8-7` / `EI-96-8-91` / `EI-96-8-94`: antitone in prior employer
    premium. -/
theorem cappedHistoricalRefund_antitone_prior (later : Amount) (hl : Pos later) :
    Antitone (fun prior => cappedHistoricalRefund prior later) := by
  intro x y _ hy hxy
  dsimp only
  rw [cappedHistoricalRefund_eq, cappedHistoricalRefund_eq]
  exact min_mono_right (pos_sub hl hy) (sub_anti_right hxy)

/-- `EI-96-8-97` / `EI-96-8-98`: 2015 and 2016 Small Business Job Credit
    formulas are identical, non-negative on non-negative earnings, and
    monotone in insurable earnings. -/
theorem smallBusinessJobCredit_2015_eq_2016 (earn : Amount) :
    smallBusinessJobCredit2015 earn = smallBusinessJobCredit2016 earn := rfl

theorem smallBusinessJobCredit2015_nonneg (earn : Amount)
    (he : ale (Amount.ofInt 0) earn) :
    ale (Amount.ofInt 0) (smallBusinessJobCredit2015 earn) := by
  rw [smallBusinessJobCredit2015_eq]
  exact mul_nonneg (ale_zero_lit (by omega)) (mul_nonneg (ale_zero_lit (by omega)) he)

theorem smallBusinessJobCredit2015_monotone : Monotone smallBusinessJobCredit2015 := by
  intro x y _ _ hxy
  rw [smallBusinessJobCredit2015_eq, smallBusinessJobCredit2015_eq]
  exact mul_mono_right (ale_zero_lit (by omega))
    (mul_mono_right (ale_zero_lit (by omega)) hxy)

/-- Constant-literal refund rules (`EI-96-7-1`, `EI-96-8A`, `EI-96-8-8`,
    `EI-96-8-9`, `EI-96-8-92`, `EI-96-8-93`, `EI-96-8-95`, `EI-96-8-96`)
    are all non-negative. -/
theorem constant_refund_literals_nonneg :
    ale (Amount.ofInt 0) (evalExpr [] (rule_EI_96_7_1.formula.getD (.lit (Amount.ofInt 0)))) ∧
    ale (Amount.ofInt 0) (evalExpr [] (rule_EI_96_8A.formula.getD (.lit (Amount.ofInt 0)))) ∧
    ale (Amount.ofInt 0) (evalExpr [] (rule_EI_96_8_8.formula.getD (.lit (Amount.ofInt 0)))) ∧
    ale (Amount.ofInt 0) (evalExpr [] (rule_EI_96_8_9.formula.getD (.lit (Amount.ofInt 0)))) ∧
    ale (Amount.ofInt 0) (evalExpr [] (rule_EI_96_8_92.formula.getD (.lit (Amount.ofInt 0)))) ∧
    ale (Amount.ofInt 0) (evalExpr [] (rule_EI_96_8_93.formula.getD (.lit (Amount.ofInt 0)))) ∧
    ale (Amount.ofInt 0) (evalExpr [] (rule_EI_96_8_95.formula.getD (.lit (Amount.ofInt 0)))) ∧
    ale (Amount.ofInt 0) (evalExpr [] (rule_EI_96_8_96.formula.getD (.lit (Amount.ofInt 0)))) := by
  refine ⟨ale_zero_lit (by omega), ale_zero_lit (by omega),
          ale_zero_lit (by omega), ale_zero_lit (by omega),
          ale_zero_lit (by omega), ale_zero_lit (by omega),
          ale_zero_lit (by omega), ale_zero_lit (by omega)⟩

-- ============================================================================
-- 6. Summary fines & regulatory penalties (EI-106-3, EI-108-1C)
-- ============================================================================

/-- `EI-106-3` (s. 106(3)): summary fine minimum is non-negative for any
    non-negative number of days of default. -/
theorem summaryFineMinimum_nonneg (days : Amount)
    (hd : ale (Amount.ofInt 0) days) :
    ale (Amount.ofInt 0) (summaryFineMinimum days) := by
  rw [summaryFineMinimum_eq]
  exact min_nonneg (ale_zero_lit (by omega))
    (mul_nonneg (ale_zero_lit (by omega)) hd)

/-- `EI-106-3` (s. 106(3)): summary fine minimum never exceeds `$1,000`. -/
theorem summaryFineMinimum_le_1000 (days : Amount) :
    ale (summaryFineMinimum days) ⟨1000, 1⟩ := by
  rw [summaryFineMinimum_eq]
  exact min_le_left

/-- `EI-106-3` (s. 106(3)): summary fine minimum is monotone in days of
    default over the full input range. -/
theorem summaryFineMinimum_monotone : Monotone summaryFineMinimum := by
  intro x y hx _ hxy
  rw [summaryFineMinimum_eq, summaryFineMinimum_eq]
  exact min_mono_right (pos_mul (pos_ofInt 25) hx)
    (mul_mono_right (ale_zero_lit (by omega)) hxy)

/-- `EI-106-3` (s. 106(3)): at 40 or more days of default (`25 * 40 = 1000`),
    the summary fine minimum saturates at `$1,000`. -/
theorem summaryFineMinimum_cap_ge_40 (days : Amount)
    (h : ale ⟨40, 1⟩ days) :
    summaryFineMinimum days = ⟨1000, 1⟩ := by
  rw [summaryFineMinimum_eq]
  apply min_eq_left_of_le
  apply (le_iff ⟨1000, 1⟩ (amountMul ⟨25, 1⟩ days)).mpr
  have h' : (40 : Int) * (days.den : Int) ≤ days.num * 1 := h
  show (1000 : Int) * ((1 * days.den : Nat) : Int) ≤ (25 * days.num) * 1
  rw [Int.natCast_mul]
  omega

/-- `EI-108-1C` (s. 108(1)(c)): regulatory noncompliance penalty is always
    at least `$100` (unconditional statutory minimum). -/
theorem regulatoryNoncomplianceAmount_ge_100 (days : Amount) :
    ale ⟨100, 1⟩ (regulatoryNoncomplianceAmount days) := by
  rw [regulatoryNoncomplianceAmount_eq]
  unfold amountMin
  split
  · show (100 : Int) * 1 ≤ 2500 * 1; omega
  · exact max_ge_left

/-- `EI-108-1C` (s. 108(1)(c)): unconditional non-negativity (`Floor`). -/
theorem regulatoryNoncomplianceAmount_floor :
    Floor regulatoryNoncomplianceAmount := by
  intro days
  exact ale_trans (pos_ofInt 100) (ale_zero_lit (by omega))
    (regulatoryNoncomplianceAmount_ge_100 days)

/-- `EI-108-1C` (s. 108(1)(c)): regulatory noncompliance penalty never
    exceeds `$2,500` (unconditional statutory ceiling). -/
theorem regulatoryNoncomplianceAmount_le_2500 (days : Amount) :
    ale (regulatoryNoncomplianceAmount days) ⟨2500, 1⟩ := by
  rw [regulatoryNoncomplianceAmount_eq]
  exact min_le_left

/-- `EI-108-1C` (s. 108(1)(c)): regulatory noncompliance penalty is
    monotone in days of noncompliance over the full input range. -/
theorem regulatoryNoncomplianceAmount_monotone :
    Monotone regulatoryNoncomplianceAmount := by
  intro x y hx hy hxy
  rw [regulatoryNoncomplianceAmount_eq, regulatoryNoncomplianceAmount_eq]
  have hmul : ale (amountMul ⟨25, 1⟩ x) (amountMul ⟨25, 1⟩ y) :=
    mul_mono_right (ale_zero_lit (by omega)) hxy
  have hmax : ale (amountMax ⟨100, 1⟩ (amountMul ⟨25, 1⟩ x))
                  (amountMax ⟨100, 1⟩ (amountMul ⟨25, 1⟩ y)) :=
    max_mono_right (pos_mul (pos_ofInt 25) hy) hmul
  exact min_mono_right (pos_max (pos_ofInt 100) (pos_mul (pos_ofInt 25) hx)) hmax

/-- `EI-108-1C` (s. 108(1)(c)): for up to 4 days of noncompliance
    (`25 * 4 = 100`), the penalty equals `$100` (`amountEq`). -/
theorem regulatoryNoncomplianceAmount_floor_le_4 (days : Amount)
    (hd : Pos days) (h : ale days ⟨4, 1⟩) :
    amountEq (regulatoryNoncomplianceAmount days) ⟨100, 1⟩ = true := by
  have hge : ale ⟨100, 1⟩ (regulatoryNoncomplianceAmount days) :=
    regulatoryNoncomplianceAmount_ge_100 days
  have hle : ale (regulatoryNoncomplianceAmount days) ⟨100, 1⟩ := by
    rw [regulatoryNoncomplianceAmount_eq]
    have h25 : ale (amountMul ⟨25, 1⟩ days) ⟨100, 1⟩ := by
      have h' : days.num * 1 ≤ (4 : Int) * (days.den : Int) := h
      show (25 * days.num) * 1 ≤ (100 : Int) * ((1 * days.den : Nat) : Int)
      rw [Int.natCast_mul]
      omega
    have hmax_le : ale (amountMax ⟨100, 1⟩ (amountMul ⟨25, 1⟩ days)) ⟨100, 1⟩ := by
      unfold amountMax
      split
      · exact h25
      · exact ale_refl ⟨100, 1⟩
    exact ale_trans (pos_max (pos_ofInt 100) (pos_mul (pos_ofInt 25) hd))
      min_le_right hmax_le
  exact amountEq_iff.mpr (Int.le_antisymm hle hge)

/-- `EI-108-1C` (s. 108(1)(c)): at 100 or more days of noncompliance
    (`25 * 100 = 2500`), the penalty saturates at `$2,500`. -/
theorem regulatoryNoncomplianceAmount_cap_ge_100 (days : Amount)
    (hd : Pos days) (h : ale ⟨100, 1⟩ days) :
    regulatoryNoncomplianceAmount days = ⟨2500, 1⟩ := by
  rw [regulatoryNoncomplianceAmount_eq]
  apply min_eq_left_of_le
  apply (le_iff ⟨2500, 1⟩ (amountMax ⟨100, 1⟩ (amountMul ⟨25, 1⟩ days))).mpr
  have h25 : ale ⟨2500, 1⟩ (amountMul ⟨25, 1⟩ days) := by
    have h' : (100 : Int) * (days.den : Int) ≤ days.num * 1 := h
    show (2500 : Int) * ((1 * days.den : Nat) : Int) ≤ (25 * days.num) * 1
    rw [Int.natCast_mul]
    omega
  exact ale_trans (pos_mul (pos_ofInt 25) hd) h25 max_ge_right

-- ============================================================================
-- 7. Variable isolation (UsesOnly)
-- ============================================================================

theorem usesOnly_EI_67 :
    UsesOnly (rule_EI_67.formula.getD (.lit (Amount.ofInt 0)))
      ["insurableEarnings", "applicablePremiumRate"] := rfl

theorem usesOnly_EI_68 :
    UsesOnly (rule_EI_68.formula.getD (.lit (Amount.ofInt 0)))
      ["requiredEmployeePremiums"] := rfl

theorem usesOnly_EI_69_1 :
    UsesOnly (rule_EI_69_1.formula.getD (.lit (Amount.ofInt 0)))
      ["employerPremiumReduction"] := rfl

theorem usesOnly_EI_106_3 :
    UsesOnly (rule_EI_106_3.formula.getD (.lit (Amount.ofInt 0)))
      ["daysOfDefaultForSummaryFine"] := rfl

theorem usesOnly_EI_108_1C :
    UsesOnly (rule_EI_108_1C.formula.getD (.lit (Amount.ofInt 0)))
      ["daysOfNoncompliance"] := rfl

end CaLaw.Rules.EiPremiumsEarningsProperties
