import CaLaw.Rules.SeniorsFamilies
import CaLaw.Rules.Properties

/-!
# CaLaw.Rules.SeniorsFamiliesProperties: Seniors and families credit & splitting
properties, proved over the full input range

Full-range constructive Lean 4 kernel proofs over all 18 typed formulas in
`CaLaw.Rules.SeniorsFamilies` (Income Tax Act, I-3.3, block
`ita-seniors-families`: `s. 248(1)`, `s. 257`, `s. 56(1)(a.2)`, `s. 60(c)`,
`s. 60.03`, `s. 118(1)/(3)`, `s. 118.7`, `s. 118.01`, `s. 118.041`,
`ss. 118.8–118.9`), using `CaLaw.Rules.Properties` (including Machinery M1
Lipschitz bounds) and guided by Machinery M2 (`tools/candidate_invariants.py`,
47 candidates — all 47 verified constructively over genuine quantities `Pos`).

All proofs are constructive over genuine quantities (`Pos`, positive
denominators) with zero placeholders or unverified tactics.

Properties proved here:

1. **Eligible pension income for splitting (`SF-60.03-1-EPI`,
   `splitEligiblePension65`):**
   - Non-negative on non-negative inputs (`splitEligiblePension65_nonneg`),
     never below `s118Epi` (`splitEligiblePension65_ge_s118Epi`), bounded by
     `s118Epi + rca + vet` (`splitEligiblePension65_le_sum`), bounded by
     `max(s118Epi, 35 × dbLimit)` (`splitEligiblePension65_le_max_s118_cap`),
     capped at `35 × dbLimit` whenever `s118Epi ≤ 35 × dbLimit`
     (`splitEligiblePension65_le_cap_of_s118_le`), and equal to `s118Epi`
     whenever `s118Epi ≥ 35 × dbLimit` (`splitEligiblePension65_eq_s118_of_ge_cap`).
   - Exact closed-form collapse to
     `max(s118Epi, min(s118Epi + rca + vet, 35 × dbLimit))` on non-negative
     `rca, vet` (`splitEligiblePension65_closed_form`), establishing
     order-invariance between para. (b) RCA and para. (c) Veterans caps
     (`splitEligiblePension65_symm_rca_vet`), and unconditional full-range
     monotonicity in all four inputs (`vetBenefits`, `rcaLifeAnnuityIfAttained65`,
     `s118Epi`, and `dbLimit`).
2. **Pension income splitting, inclusion & deduction (`SF-60.03-1-SPA`,
   `SF-56-1-A2`, `SF-60-C`):**
   - `splitPensionAmount`: non-negative (`splitPensionAmount_nonneg`), bounded
     above by `electedAmount` (`splitPensionAmount_le_elected`) and by `50%`
     of eligible pension income for `frac ≤ 1` (`splitPensionAmount_le_half_epi`),
     and monotone in `s6003Epi`, `monthFraction`, and `electedAmount`.
   - `splitPensionInclusion` (`s. 56(1)(a.2)`) and `splitPensionDeduction`
     (`s. 60(c)`): non-negative, monotone, and identically equal
     (`splitPension_inclusion_eq_deduction`, tax-base conservation).
3. **Pension income tax credit (`SF-118-3`, `pensionCredit`):**
   - Non-negative (`pensionCredit_nonneg`), bounded above by
     `appropriatePct × $2,000` (`pensionCredit_le_cap`), saturating at
     `appropriatePct × $2,000` once `s118Epi + vetRisb + vetIrb ≥ $2,000`
     (`pensionCredit_cap_saturation`), and monotone in `s118Epi`,
     `appropriatePct`, `vetRisb`, and `vetIrb`.
4. **Spousal, wholly dependent & infirm child caregiver amounts
   (`SF-118-1-A-CARE`, `SF-118-1-B-CARE`, `SF-118-1-B1`):**
   - `spousalComponent` and `whollyDepComponent`: unconditional `Floor`,
     monotone in `infirmSupplement` and `bpa`, antitone in net income,
     bounded above by `infirmSupplement + bpa`, zero plateau whenever
     `income ≥ infirmSupplement + bpa`, exact 1-for-1 `ClawbackBound`, and
     exact structural parity (`whollyDepComponent_eq_spousalComponent`).
   - `infirmChildCredit`: non-negative and monotone in `appropriatePct` and
     `qualifyingChildCount`.
5. **Canada caregiver credit (`SF-118-1-D`, `canadaCaregiverCredit`):**
   - Non-negative (`canadaCaregiverCredit_nonneg`), bounded above by
     `appropriatePct × $6,883` (`canadaCaregiverCredit_le_cap`), full plateau
     for `personIncome ≤ $16,163` (`canadaCaregiverCredit_full_le_16163`),
     zero-out for `personIncome ≥ $23,046` (`canadaCaregiverCredit_zero_ge_23046`),
     antitone in `personIncome`, monotone in `appropriatePct`, and exact
     rate-`appropriatePct` `ClawbackBound` (`canadaCaregiverCredit_clawback_income`).
6. **Caregiver additional top-up (`SF-118-1-E`, `caregiverTopUp`):**
   - Non-negative, bounded above by `appropriatePct × caregiverDAmount`,
     monotone in `caregiverDAmount` and `appropriatePct`, antitone in
     `spousalOrDepAmount`, zero whenever `caregiverDAmount ≤ spousalOrDepAmount`,
     and exact rate-`appropriatePct` `ClawbackBound` in `spousalOrDepAmount`.
7. **EI, QPIP & CPP/provincial plan tax credit (`SF-118.7`, `eiCppCredit`):**
   - Non-negative, bounded above by the combined five-cap ceiling
     `appropriatePct × (eiMax + qpipEmpMax + qpipSelfMax + cppEmpMax + cppSelfMax)`
     (`eiCppCredit_le_combined_cap`), monotone in `appropriatePct`, EI,
     QPIP employee/self-employed, and CPP employee/self-employed inputs, and
     antitone in `s60gDeduct` and `s60eDeduct`.
8. **Adoption expense tax credit (`SF-118.01-2`, `adoptionCredit`):**
   - Non-negative, bounded above by `appropriatePct × $15,000`, monotone in
     `adoptionExpenses` and `appropriatePct`, antitone in `reimbursements`,
     zero whenever `expenses ≤ reimbursements`, and complete full-range
     characterization across the `$15,000` cap (`adoptionCredit_cap_saturation`
     for `reimb + $15,000 ≤ exp` and `adoptionCredit_below_cap` for
     `excess(exp, reimb) ≤ $15,000`).
9. **Home accessibility tax credit (`SF-118.041-3`, `homeAccessibilityCredit`):**
   - Non-negative, bounded above by `appropriatePct × $20,000`, saturating
     at `$20,000` (`homeAccessibilityCredit_cap_saturation`), and monotone in
     `qualifyingExpenditures` and `appropriatePct`.
10. **Spousal & tuition credit transfers (`SF-118.8`, `SF-118.81`, `SF-118.9`):**
    - `spousalTransferCredit`: unconditional `Floor`, bounded above by
      `tuitionTransferred + eligibleSpouseCredits`, monotone in
      `tuitionTransferred`, `eligibleSpouseCredits`, `spouseTuition`, and
      `taxAfterSpecifiedCredits`, antitone in `spouseTaxBase`, and exact
      rate-1 `ClawbackBound` in `spouseTaxBase` (M2-036).
    - `tuitionTransferredAmount`: non-negative whenever `designatedAmount ≥ 0`,
      bounded above by `designatedAmount`, `appropriatePct × $5,000`, and
      `tuitionCredit`, zero when `taxAfterSpecifiedCredits ≥ appropriatePct × $5,000`,
      monotone in `tuitionCredit`, `appropriatePct`, and `designatedAmount`,
      and antitone in `taxAfterSpecifiedCredits`.
    - `parentTuitionTransferCredit` (`s. 118.9`): non-negative and monotone.
11. **Death benefit & s. 257 floor (`SF-248-DEATH-BENEFIT`, `SF-257`):**
    - `deathBenefitSpouse`: unconditional `Floor`, bounded above by
      `deathBenefitReceived`, exact simplification to
      `excess(rec, excess($10,000, prior))` (`deathBenefitSpouse_eq_excess`),
      unconditional monotonicity in both `priorDeathBenefitsReceived` and
      `deathBenefitReceived`, `$10,000` zero-tax exemption plateau whenever
      `rec + prior ≤ $10,000`, and full inclusion when `prior ≥ $10,000`.
    - `algebraicFloor`: unconditional `Floor`, dominates its input,
      monotone, zero on non-positive inputs, and identity on non-negative inputs.
12. **Variable isolation (`UsesOnly`, M2-047):** verified across all 6
    pairwise variable-disjoint groups of the 18 formulas.

Scope limits (carried in prose in `SeniorsFamilies` rather than `Expr`):
variable-by-variable division `B / C` in s. 60.03(1) `split-pension amount`
(passed as precomputed `monthFraction ∈ [0, 1]`) and s. 248(1) `death benefit`
branch (b); pre-rate component representation for s. 118(1)(a)(ii) and (b)(iv)
to avoid double-counting base BPA and outer `A × B` in
`ita-non-refundable-credits`; and external s. 117.1 annual indexation.
-/

namespace CaLaw.Rules.SeniorsFamiliesProperties

open CaLaw.Rules
open CaLaw.Rules.SeniorsFamilies

private theorem pos_ofInt (n : Int) : Pos (Amount.ofInt n) := Nat.one_pos

private theorem ale_zero_lit {n : Int} {d : Nat} (hn : 0 ≤ n) :
    ale (Amount.ofInt 0) (⟨n, d⟩ : Amount) := by
  show (0 : Int) * (d : Int) ≤ n * (1 : Int)
  simpa using hn

private theorem amountEq_of_ale {a b : Amount} (h1 : ale a b) (h2 : ale b a) :
    amountEq a b = true := by
  rw [amountEq_iff]
  have h1' : a.num * (b.den : Int) ≤ b.num * (a.den : Int) := h1
  have h2' : b.num * (a.den : Int) ≤ a.num * (b.den : Int) := h2
  omega

private theorem amountEq_refl (a : Amount) : amountEq a a = true := by
  rw [amountEq_iff]

private theorem mul_mono_left {a b c : Amount}
    (hc : ale (Amount.ofInt 0) c) (hab : ale a b) :
    ale (amountMul a c) (amountMul b c) := by
  have hc0 : (0 : Int) ≤ c.num := by
    have : (0 : Int) * (c.den : Int) ≤ c.num * (1 : Int) := hc
    omega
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

private theorem add_nonneg {a b : Amount} (haP : Pos a)
    (ha : ale (Amount.ofInt 0) a) (hb : ale (Amount.ofInt 0) b) :
    ale (Amount.ofInt 0) (amountAdd a b) := by
  have hmidP : Pos (amountAdd a (Amount.ofInt 0)) := pos_add haP (pos_ofInt 0)
  have hsum := ale_trans hmidP (add_mono_left ha) (add_mono_right hb)
  exact ale_trans (pos_add (pos_ofInt 0) (pos_ofInt 0))
    (by show (0 : Int) * ((1 * 1 : Nat) : Int) ≤ (0 * 1 + 0 * 1) * (1 : Int); omega)
    hsum

private theorem add_nonneg' {a b : Amount}
    (ha : ale (Amount.ofInt 0) a) (hb : ale (Amount.ofInt 0) b) :
    ale (Amount.ofInt 0) (amountAdd a b) := by
  have ha0 : (0 : Int) ≤ a.num := ale_zero_iff.mp ha
  have hb0 : (0 : Int) ≤ b.num := ale_zero_iff.mp hb
  apply ale_zero_iff.mpr
  show (0 : Int) ≤ a.num * (b.den : Int) + b.num * (a.den : Int)
  exact Int.add_nonneg
    (Int.mul_nonneg ha0 (Int.natCast_nonneg b.den))
    (Int.mul_nonneg hb0 (Int.natCast_nonneg a.den))

private theorem mul_zero_amountEq {r : Amount} :
    amountEq (amountMul r (Amount.ofInt 0)) (Amount.ofInt 0) = true := by
  rw [amountEq_iff]
  have hcast : ((1 : Nat) : Int) = 1 := rfl
  simp only [amountMul, natCast_mul', Amount.ofInt, hcast,
    Int.mul_zero, Int.zero_mul, Int.mul_one]

private theorem sub_zero_right_eq {a : Amount} :
    amountEq (amountSub a (Amount.ofInt 0)) a = true := by
  rw [amountEq_iff]
  have hcast : ((1 : Nat) : Int) = 1 := rfl
  simp only [amountSub, natCast_mul', Amount.ofInt, hcast,
    Int.mul_one, Int.zero_mul, Int.sub_zero]

private theorem mul_one_right_eq {a : Amount} :
    amountEq (amountMul a (Amount.ofInt 1)) a = true := by
  rw [amountEq_iff]
  have hcast : ((1 : Nat) : Int) = 1 := rfl
  simp only [amountMul, natCast_mul', Amount.ofInt, hcast, Int.mul_one]

private theorem mul_one_left_eq {a : Amount} :
    amountEq (amountMul (Amount.ofInt 1) a) a = true := by
  rw [amountEq_iff]
  have hcast : ((1 : Nat) : Int) = 1 := rfl
  simp only [amountMul, natCast_mul', Amount.ofInt, hcast, Int.one_mul]

private theorem excess_le_left_of_nonneg {a b : Amount}
    (ha : ale (Amount.ofInt 0) a) (hb : ale (Amount.ofInt 0) b) :
    ale (amountExcess a b) a := by
  unfold amountExcess amountMax
  split
  · have hb0 : (0 : Int) ≤ b.num := by
      have : (0 : Int) * (b.den : Int) ≤ b.num * (1 : Int) := hb
      omega
    have had : (0 : Int) ≤ (a.den : Int) := Int.natCast_nonneg a.den
    have hnn : (0 : Int) ≤ b.num * (a.den : Int) * (a.den : Int) :=
      Int.mul_nonneg (Int.mul_nonneg hb0 had) had
    show (a.num * (b.den : Int) - b.num * (a.den : Int)) * (a.den : Int) ≤
         a.num * ((a.den * b.den : Nat) : Int)
    rw [Int.natCast_mul, Int.sub_mul]
    have hterm : a.num * ((a.den : Int) * (b.den : Int)) =
                 a.num * (b.den : Int) * (a.den : Int) := by ac_rfl
    rw [hterm]
    omega
  · exact ha

private theorem excess_zero_right_eq {a : Amount} (ha : ale (Amount.ofInt 0) a) :
    ale (amountExcess a (Amount.ofInt 0)) a ∧ ale a (amountExcess a (Amount.ofInt 0)) := by
  have hsz := ale_of_amountEq (sub_zero_right_eq (a := a))
  have hle : amountLe (Amount.ofInt 0) (amountSub a (Amount.ofInt 0)) = true := by
    rw [le_iff]
    show (0 : Int) * ((a.den * 1 : Nat) : Int) ≤ (a.num * (1 : Int) - 0 * (a.den : Int)) * (1 : Int)
    have : (0 : Int) * (a.den : Int) ≤ a.num * (1 : Int) := ha
    omega
  unfold amountExcess
  rw [max_eq_right_of_le hle]
  exact hsz

private theorem le_min {x a b : Amount} (ha : ale x a) (hb : ale x b) :
    ale x (amountMin a b) := by
  by_cases h : amountLe a b = true
  · rw [min_eq_left_of_le' h]; exact ha
  · rw [min_eq_right_of_not_le' h]; exact hb

private theorem max_le {a b x : Amount} (ha : ale a x) (hb : ale b x) :
    ale (amountMax a b) x := by
  by_cases h : amountLe a b = true
  · rw [max_eq_right_of_le h]; exact hb
  · rw [max_eq_left_of_not_le h]; exact ha

private theorem le_max_left {a b : Amount} : ale a (amountMax a b) := by
  by_cases h : amountLe a b = true
  · rw [max_eq_right_of_le h]; exact (le_iff a b).mp h
  · rw [max_eq_left_of_not_le h]; exact ale_refl a

private theorem le_max_right {a b : Amount} : ale b (amountMax a b) := by
  by_cases h : amountLe a b = true
  · rw [max_eq_right_of_le h]; exact ale_refl b
  · rw [max_eq_left_of_not_le h]
    have h' : ¬ ale a b := fun hh => h ((le_iff a b).mpr hh)
    exact Int.le_of_lt (lt_of_not_ale h')

private theorem max_mono_both {a1 a2 b1 b2 : Amount}
    (ha2 : Pos a2) (hb2 : Pos b2) (ha : ale a1 a2) (hb : ale b1 b2) :
    ale (amountMax a1 b1) (amountMax a2 b2) :=
  max_le (ale_trans ha2 ha le_max_left) (ale_trans hb2 hb le_max_right)

private theorem add_le_right_of_nonneg {a b : Amount}
    (hb : ale (Amount.ofInt 0) b) : ale a (amountAdd a b) := by
  have hb0 : 0 ≤ b.num := ale_zero_iff.mp hb
  show a.num * ((a.den * b.den : Nat) : Int) ≤
       (a.num * (b.den : Int) + b.num * (a.den : Int)) * (a.den : Int)
  simp only [natCast_mul', Int.add_mul]
  have e1 : a.num * ((a.den : Int) * (b.den : Int)) =
            a.num * (b.den : Int) * (a.den : Int) := by ac_rfl
  have hnn : (0 : Int) ≤ b.num * (a.den : Int) * (a.den : Int) :=
    Int.mul_nonneg (Int.mul_nonneg hb0 (Int.natCast_nonneg _)) (Int.natCast_nonneg _)
  omega

private theorem add_sub_cancel_eq {a c : Amount} :
    amountEq (amountAdd a (amountSub c a)) c = true := by
  rw [amountEq_iff]
  show (amountAdd a (amountSub c a)).num * (c.den : Int)
      = c.num * ((amountAdd a (amountSub c a)).den : Int)
  simp only [amountAdd, amountSub, natCast_mul', Int.add_mul, Int.sub_mul]
  have e1 : a.num * ((c.den : Int) * (a.den : Int)) * (c.den : Int)
      = a.num * (c.den : Int) * (a.den : Int) * (c.den : Int) := by ac_rfl
  have e2 : c.num * (a.den : Int) * (a.den : Int) * (c.den : Int)
      = c.num * ((a.den : Int) * ((c.den : Int) * (a.den : Int))) := by ac_rfl
  omega

private theorem add_min_eq {a b d : Amount} :
    ale (amountAdd a (amountMin b d)) (amountMin (amountAdd a b) (amountAdd a d)) ∧
    ale (amountMin (amountAdd a b) (amountAdd a d)) (amountAdd a (amountMin b d)) := by
  constructor
  · exact le_min (add_mono_right min_le_left) (add_mono_right min_le_right)
  · by_cases h : amountLe b d = true
    · rw [min_eq_left_of_le' h]; exact min_le_left
    · rw [min_eq_right_of_not_le' h]; exact min_le_right

private theorem add_swap_right_ale {a b c : Amount} :
    ale (amountAdd (amountAdd a b) c) (amountAdd (amountAdd a c) b) := by
  show ((a.num * (b.den : Int) + b.num * (a.den : Int)) * (c.den : Int) +
          c.num * ((a.den * b.den : Nat) : Int)) * (((a.den * c.den) * b.den : Nat) : Int) ≤
       ((a.num * (c.den : Int) + c.num * (a.den : Int)) * (b.den : Int) +
          b.num * ((a.den * c.den : Nat) : Int)) * (((a.den * b.den) * c.den : Nat) : Int)
  simp only [natCast_mul', Int.add_mul]
  have e1 : a.num * (b.den : Int) * (c.den : Int) * ((a.den : Int) * (c.den : Int) * (b.den : Int))
      = a.num * (c.den : Int) * (b.den : Int) * ((a.den : Int) * (b.den : Int) * (c.den : Int)) := by ac_rfl
  have e2 : b.num * (a.den : Int) * (c.den : Int) * ((a.den : Int) * (c.den : Int) * (b.den : Int))
      = b.num * ((a.den : Int) * (c.den : Int)) * ((a.den : Int) * (b.den : Int) * (c.den : Int)) := by ac_rfl
  have e3 : c.num * ((a.den : Int) * (b.den : Int)) * ((a.den : Int) * (c.den : Int) * (b.den : Int))
      = c.num * (a.den : Int) * (b.den : Int) * ((a.den : Int) * (b.den : Int) * (c.den : Int)) := by ac_rfl
  omega

private theorem ale_sub_of_add_le {a b c : Amount} (h : ale (amountAdd a b) c) :
    ale a (amountSub c b) := by
  have h' : (a.num * (b.den : Int) + b.num * (a.den : Int)) * (c.den : Int)
      ≤ c.num * ((a.den * b.den : Nat) : Int) := h
  show a.num * ((c.den * b.den : Nat) : Int) ≤
       (c.num * (b.den : Int) - b.num * (c.den : Int)) * (a.den : Int)
  simp only [natCast_mul', Int.add_mul, Int.sub_mul] at h' ⊢
  have e1 : a.num * ((c.den : Int) * (b.den : Int))
      = a.num * (b.den : Int) * (c.den : Int) := by ac_rfl
  have e2 : c.num * (b.den : Int) * (a.den : Int)
      = c.num * ((a.den : Int) * (b.den : Int)) := by ac_rfl
  have e3 : b.num * (c.den : Int) * (a.den : Int)
      = b.num * (a.den : Int) * (c.den : Int) := by ac_rfl
  omega

private theorem add_comm_ale {a b : Amount} : ale (amountAdd a b) (amountAdd b a) := by
  show (a.num * (b.den : Int) + b.num * (a.den : Int)) * ((b.den * a.den : Nat) : Int) ≤
       (b.num * (a.den : Int) + a.num * (b.den : Int)) * ((a.den * b.den : Nat) : Int)
  simp only [natCast_mul']
  have e1 : (a.num * (b.den : Int) + b.num * (a.den : Int)) * ((b.den : Int) * (a.den : Int))
      = (b.num * (a.den : Int) + a.num * (b.den : Int)) * ((a.den : Int) * (b.den : Int)) := by ac_rfl
  omega

-- ============================================================================
-- Named evaluators for typed formulas without wrappers in SeniorsFamilies
-- ============================================================================

/-- s. 56(1)(a.2) pension transferee income inclusion (`splitPensionAmount`). -/
def splitPensionInclusion (splitPensionAmount : Amount) : Amount :=
  evalExpr [("splitPensionAmount", splitPensionAmount)] (ruleFormula rule_SF_56_1_A2)

/-- s. 60(c) pensioner deduction (`splitPensionAmount`). -/
def splitPensionDeduction (splitPensionAmount : Amount) : Amount :=
  evalExpr [("splitPensionAmount", splitPensionAmount)] (ruleFormula rule_SF_60_C)

/-- s. 118.9 parent or grandparent transferred tuition credit (`tuitionTransferred`). -/
def parentTuitionTransferCredit (tuitionTransferred : Amount) : Amount :=
  evalExpr [("tuitionTransferred", tuitionTransferred)] (ruleFormula rule_SF_118_9)

/-! ## 1. Eligible pension income for splitting (`SF-60.03-1-EPI`, `splitEligiblePension65`) -/

private def epiStep (x y c : Amount) : Amount :=
  amountAdd x (amountMin y (amountExcess c x))

private theorem pos_epiStep {x y c : Amount} (hx : Pos x) (hy : Pos y) (hc : Pos c) :
    Pos (epiStep x y c) :=
  pos_add hx (pos_min hy (pos_excess hc hx))

private theorem splitEligiblePension65_unfold (s118 rca vet dbLimit : Amount) :
    splitEligiblePension65 s118 rca vet dbLimit =
      epiStep (epiStep s118 rca (amountMul (Amount.ofInt 35) dbLimit))
              vet (amountMul (Amount.ofInt 35) dbLimit) := rfl

private theorem epiStep_le_max {x y c : Amount} (hx : Pos x) (hc : Pos c) :
    ale (epiStep x y c) (amountMax x c) := by
  unfold epiStep
  by_cases h : amountLe x c = true
  · have hxc : ale x c := (le_iff x c).mp h
    have hsub0 : ale (Amount.ofInt 0) (amountSub c x) := sub_nonneg_of_le hxc
    have hex_le : ale (amountExcess c x) (amountSub c x) := excess_le_sub_of_nonneg hsub0
    have hmin_le : ale (amountMin y (amountExcess c x)) (amountSub c x) :=
      ale_trans (pos_excess hc hx) min_le_right hex_le
    have hadd_le : ale (amountAdd x (amountMin y (amountExcess c x)))
                       (amountAdd x (amountSub c x)) :=
      add_mono_right hmin_le
    have hcan : ale (amountAdd x (amountSub c x)) c :=
      (ale_of_amountEq add_sub_cancel_eq).1
    exact ale_trans hc
      (ale_trans (pos_add hx (pos_sub hc hx)) hadd_le hcan)
      le_max_right
  · have hnot : ¬ ale x c := fun hh => h ((le_iff x c).mpr hh)
    have hcx : ale c x := Int.le_of_lt (lt_of_not_ale hnot)
    have hex0 : ale (amountExcess c x) (Amount.ofInt 0) :=
      (ale_of_amountEq (excess_eq_zero hcx)).1
    have hmin0 : ale (amountMin y (amountExcess c x)) (Amount.ofInt 0) :=
      ale_trans (pos_excess hc hx) min_le_right hex0
    have hadd_le : ale (amountAdd x (amountMin y (amountExcess c x)))
                       (amountAdd x (Amount.ofInt 0)) :=
      add_mono_right hmin0
    have hcan : ale (amountAdd x (Amount.ofInt 0)) x :=
      (ale_of_amountEq add_zero_amountEq).1
    exact ale_trans hx
      (ale_trans (pos_add hx (pos_ofInt 0)) hadd_le hcan)
      le_max_left

private theorem epiStep_eq_max_min {x y c : Amount}
    (hx : Pos x) (hy : Pos y) (hc : Pos c) (hy0 : ale (Amount.ofInt 0) y) :
    ale (epiStep x y c) (amountMax x (amountMin (amountAdd x y) c)) ∧
    ale (amountMax x (amountMin (amountAdd x y) c)) (epiStep x y c) := by
  unfold epiStep
  by_cases h : amountLe x c = true
  · have hxc : ale x c := (le_iff x c).mp h
    have hsub0 : ale (Amount.ofInt 0) (amountSub c x) := sub_nonneg_of_le hxc
    have hsub0b : amountLe (Amount.ofInt 0) (amountSub c x) = true := (le_iff _ _).mpr hsub0
    have hex_eq : amountExcess c x = amountSub c x := by
      rw [amountExcess, max_eq_right_of_le hsub0b]
    rw [hex_eq]
    have hdist := add_min_eq (a := x) (b := y) (d := amountSub c x)
    have hcan := ale_of_amountEq (add_sub_cancel_eq (a := x) (c := c))
    have hmin1 : ale (amountMin (amountAdd x y) (amountAdd x (amountSub c x)))
                     (amountMin (amountAdd x y) c) :=
      min_mono_right (pos_add hx (pos_sub hc hx)) hcan.1
    have hmin2 : ale (amountMin (amountAdd x y) c)
                     (amountMin (amountAdd x y) (amountAdd x (amountSub c x))) :=
      min_mono_right hc hcan.2
    have h1 : ale (amountAdd x (amountMin y (amountSub c x)))
                  (amountMin (amountAdd x y) c) :=
      ale_trans (pos_min (pos_add hx hy) (pos_add hx (pos_sub hc hx))) hdist.1 hmin1
    have h2 : ale (amountMin (amountAdd x y) c)
                  (amountAdd x (amountMin y (amountSub c x))) :=
      ale_trans (pos_min (pos_add hx hy) (pos_add hx (pos_sub hc hx))) hmin2 hdist.2
    have hx_le_min : ale x (amountMin (amountAdd x y) c) :=
      le_min (add_le_right_of_nonneg hy0) hxc
    have hmax_eq : amountMax x (amountMin (amountAdd x y) c) =
                   amountMin (amountAdd x y) c :=
      max_eq_right_of_le ((le_iff _ _).mpr hx_le_min)
    rw [hmax_eq]
    exact ⟨h1, h2⟩
  · have hnot : ¬ ale x c := fun hh => h ((le_iff x c).mpr hh)
    have hcx : ale c x := Int.le_of_lt (lt_of_not_ale hnot)
    have hex0 := ale_of_amountEq (excess_eq_zero hcx)
    have hmin_le : ale (amountMin y (amountExcess c x)) (Amount.ofInt 0) :=
      ale_trans (pos_excess hc hx) min_le_right hex0.1
    have hmin_ge : ale (Amount.ofInt 0) (amountMin y (amountExcess c x)) :=
      min_nonneg hy0 excess_nonneg
    have hz := ale_of_amountEq (add_zero_amountEq (a := x))
    have hstep1 : ale (amountAdd x (amountMin y (amountExcess c x))) x :=
      ale_trans (pos_add hx (pos_ofInt 0)) (add_mono_right hmin_le) hz.1
    have hstep2 : ale x (amountAdd x (amountMin y (amountExcess c x))) :=
      ale_trans (pos_add hx (pos_ofInt 0)) hz.2 (add_mono_right hmin_ge)
    have hmin_le_x : ale (amountMin (amountAdd x y) c) x :=
      ale_trans hc min_le_right hcx
    have hmax1 : ale (amountMax x (amountMin (amountAdd x y) c)) x :=
      max_le (ale_refl x) hmin_le_x
    have hmax2 : ale x (amountMax x (amountMin (amountAdd x y) c)) := le_max_left
    exact ⟨ale_trans hx hstep1 hmax2, ale_trans hx hmax1 hstep2⟩

private theorem epiStep_mono_x {x1 x2 y c : Amount}
    (hx1 : Pos x1) (hx2 : Pos x2) (hy : Pos y) (hc : Pos c) (h : ale x1 x2) :
    ale (epiStep x1 y c) (epiStep x2 y c) := by
  by_cases hy0 : amountLe (Amount.ofInt 0) y = true
  · have hy0' : ale (Amount.ofInt 0) y := (le_iff _ _).mp hy0
    have he1 := epiStep_eq_max_min hx1 hy hc hy0'
    have he2 := epiStep_eq_max_min hx2 hy hc hy0'
    have hmono : ale (amountMax x1 (amountMin (amountAdd x1 y) c))
                     (amountMax x2 (amountMin (amountAdd x2 y) c)) :=
      max_mono_both hx2 (pos_min (pos_add hx2 hy) hc) h
        (min_mono_left (pos_add hx1 hy) (add_mono_left h))
    exact ale_trans (pos_max hx2 (pos_min (pos_add hx2 hy) hc))
      (ale_trans (pos_max hx1 (pos_min (pos_add hx1 hy) hc)) he1.1 hmono)
      he2.2
  · have hynot : ¬ ale (Amount.ofInt 0) y := fun hh => hy0 ((le_iff _ _).mpr hh)
    have hy_le0 : ale y (Amount.ofInt 0) := Int.le_of_lt (lt_of_not_ale hynot)
    have hm1 : amountMin y (amountExcess c x1) = y :=
      min_eq_left_of_le' ((le_iff _ _).mpr (ale_trans_lit 0 hy_le0 excess_nonneg))
    have hm2 : amountMin y (amountExcess c x2) = y :=
      min_eq_left_of_le' ((le_iff _ _).mpr (ale_trans_lit 0 hy_le0 excess_nonneg))
    unfold epiStep
    rw [hm1, hm2]
    exact add_mono_left h

private theorem epiStep_mono_y {x y1 y2 c : Amount}
    (hy1 : Pos y1) (h : ale y1 y2) :
    ale (epiStep x y1 c) (epiStep x y2 c) :=
  add_mono_right (min_mono_left hy1 h)

private theorem epiStep_mono_c {x y c1 c2 : Amount}
    (hx : Pos x) (hc1 : Pos c1) (hc2 : Pos c2) (h : ale c1 c2) :
    ale (epiStep x y c1) (epiStep x y c2) :=
  add_mono_right (min_mono_right (pos_excess hc1 hx) (excess_mono_left hc2 hx h))

/-- `SF-60.03-1-EPI` (`Floor`, M2-005): s. 60.03(1) eligible pension income is
    non-negative whenever `s118Epi`, `rcaLifeAnnuityIfAttained65`, and
    `vetBenefits` are non-negative. -/
theorem splitEligiblePension65_nonneg {s118 rca vet dbLimit : Amount}
    (hs : ale (Amount.ofInt 0) s118)
    (hr : ale (Amount.ofInt 0) rca)
    (hv : ale (Amount.ofInt 0) vet) :
    ale (Amount.ofInt 0) (splitEligiblePension65 s118 rca vet dbLimit) := by
  rw [splitEligiblePension65_unfold]
  unfold epiStep
  have hab : ale (Amount.ofInt 0)
      (amountAdd s118 (amountMin rca (amountExcess (amountMul (Amount.ofInt 35) dbLimit) s118))) :=
    add_nonneg' hs (min_nonneg hr excess_nonneg)
  exact add_nonneg' hab (min_nonneg hv excess_nonneg)

/-- Adding capped RCA and Veterans benefits under s. 60.03(1)(b)-(c) never
    reduces an individual's s. 118(7) eligible pension income when those
    benefits are non-negative. -/
theorem splitEligiblePension65_ge_s118Epi {s118 rca vet dbLimit : Amount}
    (hsP : Pos s118) (hrP : Pos rca) (hdP : Pos dbLimit)
    (hr : ale (Amount.ofInt 0) rca) (hv : ale (Amount.ofInt 0) vet) :
    ale s118 (splitEligiblePension65 s118 rca vet dbLimit) := by
  rw [splitEligiblePension65_unfold]
  let cap := amountMul (Amount.ofInt 35) dbLimit
  have hcapP : Pos cap := pos_mul (pos_ofInt 35) hdP
  have h1 : ale s118 (epiStep s118 rca cap) :=
    add_le_right_of_nonneg (min_nonneg hr excess_nonneg)
  have h2 : ale (epiStep s118 rca cap) (epiStep (epiStep s118 rca cap) vet cap) :=
    add_le_right_of_nonneg (min_nonneg hv excess_nonneg)
  exact ale_trans (pos_epiStep hsP hrP hcapP) h1 h2

/-- s. 60.03(1) eligible pension income never exceeds the uncapped sum
    `s118Epi + rcaLifeAnnuityIfAttained65 + vetBenefits`. -/
theorem splitEligiblePension65_le_sum {s118 rca vet dbLimit : Amount}
    (hsP : Pos s118) (hrP : Pos rca) (hvP : Pos vet) (hdP : Pos dbLimit) :
    ale (splitEligiblePension65 s118 rca vet dbLimit)
        (amountAdd (amountAdd s118 rca) vet) := by
  rw [splitEligiblePension65_unfold]
  let cap := amountMul (Amount.ofInt 35) dbLimit
  have hcapP : Pos cap := pos_mul (pos_ofInt 35) hdP
  have h1 : ale (epiStep s118 rca cap) (amountAdd s118 rca) :=
    add_mono_right min_le_left
  have h2 : ale (epiStep (epiStep s118 rca cap) vet cap)
                (amountAdd (epiStep s118 rca cap) vet) :=
    add_mono_right min_le_left
  have h3 : ale (amountAdd (epiStep s118 rca cap) vet)
                (amountAdd (amountAdd s118 rca) vet) :=
    add_mono_left h1
  exact ale_trans (pos_add (pos_epiStep hsP hrP hcapP) hvP) h2 h3

/-- Unconditional upper bound for `SF-60.03-1-EPI`: the combined para. (b) RCA
    and para. (c) Veterans cap ensures total s. 60.03(1) eligible pension income
    never exceeds `max(s118Epi, 35 × dbLimit)`. -/
theorem splitEligiblePension65_le_max_s118_cap {s118 rca vet dbLimit : Amount}
    (hsP : Pos s118) (hrP : Pos rca) (hdP : Pos dbLimit) :
    ale (splitEligiblePension65 s118 rca vet dbLimit)
        (amountMax s118 (amountMul (Amount.ofInt 35) dbLimit)) := by
  rw [splitEligiblePension65_unfold]
  let cap := amountMul (Amount.ofInt 35) dbLimit
  have hcapP : Pos cap := pos_mul (pos_ofInt 35) hdP
  have h1 : ale (epiStep s118 rca cap) (amountMax s118 cap) :=
    epiStep_le_max hsP hcapP
  have h2 : ale (epiStep (epiStep s118 rca cap) vet cap)
                (amountMax (epiStep s118 rca cap) cap) :=
    epiStep_le_max (pos_epiStep hsP hrP hcapP) hcapP
  have h3 : ale (amountMax (epiStep s118 rca cap) cap) (amountMax s118 cap) :=
    max_le h1 le_max_right
  exact ale_trans (pos_max (pos_epiStep hsP hrP hcapP) hcapP) h2 h3

/-- Statutory `35 × dbLimit` ceiling: whenever `s118Epi ≤ 35 × dbLimit`, the
    combined s. 60.03(1) eligible pension income is capped at `35 × dbLimit`
    regardless of RCA annuity or Veterans benefit amounts. -/
theorem splitEligiblePension65_le_cap_of_s118_le {s118 rca vet dbLimit : Amount}
    (hsP : Pos s118) (hrP : Pos rca) (hdP : Pos dbLimit)
    (hle : ale s118 (amountMul (Amount.ofInt 35) dbLimit)) :
    ale (splitEligiblePension65 s118 rca vet dbLimit)
        (amountMul (Amount.ofInt 35) dbLimit) := by
  have hmax := splitEligiblePension65_le_max_s118_cap (vet := vet) hsP hrP hdP
  rw [max_eq_right_of_le ((le_iff _ _).mpr hle)] at hmax
  exact hmax

/-- Cap exhaustion above `35 × dbLimit`: once `s118Epi ≥ 35 × dbLimit`, neither
    non-negative RCA annuities nor non-negative Veterans benefits add any
    further eligible pension income. -/
theorem splitEligiblePension65_eq_s118_of_ge_cap {s118 rca vet dbLimit : Amount}
    (hsP : Pos s118) (hrP : Pos rca) (hdP : Pos dbLimit)
    (hr : ale (Amount.ofInt 0) rca) (hv : ale (Amount.ofInt 0) vet)
    (hge : ale (amountMul (Amount.ofInt 35) dbLimit) s118) :
    amountEq (splitEligiblePension65 s118 rca vet dbLimit) s118 = true := by
  let cap := amountMul (Amount.ofInt 35) dbLimit
  have hcapP : Pos cap := pos_mul (pos_ofInt 35) hdP
  have hlo : ale s118 (splitEligiblePension65 s118 rca vet dbLimit) :=
    splitEligiblePension65_ge_s118Epi hsP hrP hdP hr hv
  have hhi : ale (splitEligiblePension65 s118 rca vet dbLimit) s118 :=
    ale_trans (pos_max hsP hcapP)
      (splitEligiblePension65_le_max_s118_cap hsP hrP hdP)
      (max_le (ale_refl s118) hge)
  exact amountEq_of_ale hhi hlo

/-- Exact closed-form collapse for `SF-60.03-1-EPI`: for non-negative RCA and
    Veterans benefits, the two nested `35 × dbLimit` caps collapse to
    `max(s118Epi, min(s118Epi + rca + vet, 35 × dbLimit))`. -/
theorem splitEligiblePension65_closed_form {s118 rca vet dbLimit : Amount}
    (hsP : Pos s118) (hrP : Pos rca) (hvP : Pos vet) (hdP : Pos dbLimit)
    (hr : ale (Amount.ofInt 0) rca) (hv : ale (Amount.ofInt 0) vet) :
    amountEq (splitEligiblePension65 s118 rca vet dbLimit)
      (amountMax s118 (amountMin (amountAdd (amountAdd s118 rca) vet)
        (amountMul (Amount.ofInt 35) dbLimit))) = true := by
  let cap := amountMul (Amount.ofInt 35) dbLimit
  have hcapP : Pos cap := pos_mul (pos_ofInt 35) hdP
  by_cases h : amountLe s118 cap = true
  · have hsc : ale s118 cap := (le_iff s118 cap).mp h
    have hs_le_sum : ale s118 (amountAdd (amountAdd s118 rca) vet) :=
      ale_trans (pos_add hsP hrP)
        (add_le_right_of_nonneg hr) (add_le_right_of_nonneg hv)
    have htarget_eq : amountMax s118 (amountMin (amountAdd (amountAdd s118 rca) vet) cap) =
                      amountMin (amountAdd (amountAdd s118 rca) vet) cap :=
      max_eq_right_of_le ((le_iff _ _).mpr (le_min hs_le_sum hsc))
    rw [htarget_eq]
    have hupper : ale (splitEligiblePension65 s118 rca vet dbLimit)
                      (amountMin (amountAdd (amountAdd s118 rca) vet) cap) :=
      le_min (splitEligiblePension65_le_sum hsP hrP hvP hdP)
             (splitEligiblePension65_le_cap_of_s118_le hsP hrP hdP hsc)
    rw [splitEligiblePension65_unfold]
    let ab := epiStep s118 rca cap
    have habP : Pos ab := pos_epiStep hsP hrP hcapP
    have hab_eq := epiStep_eq_max_min hsP hrP hcapP hr
    have hab_max_eq : amountMax s118 (amountMin (amountAdd s118 rca) cap) =
                      amountMin (amountAdd s118 rca) cap :=
      max_eq_right_of_le ((le_iff _ _).mpr (le_min (add_le_right_of_nonneg hr) hsc))
    rw [hab_max_eq] at hab_eq
    have hab_le_cap : ale ab cap :=
      ale_trans (pos_min (pos_add hsP hrP) hcapP) hab_eq.1 min_le_right
    have htot_eq := epiStep_eq_max_min habP hvP hcapP hv
    have htot_max_eq : amountMax ab (amountMin (amountAdd ab vet) cap) =
                       amountMin (amountAdd ab vet) cap :=
      max_eq_right_of_le ((le_iff _ _).mpr (le_min (add_le_right_of_nonneg hv) hab_le_cap))
    rw [htot_max_eq] at htot_eq
    have hlower_min : ale (amountMin (amountAdd (amountAdd s118 rca) vet) cap)
                          (amountMin (amountAdd ab vet) cap) := by
      by_cases h2 : amountLe (amountAdd s118 rca) cap = true
      · rw [min_eq_left_of_le' h2] at hab_eq
        exact min_mono_left (pos_add (pos_add hsP hrP) hvP) (add_mono_left hab_eq.2)
      · rw [min_eq_right_of_not_le' h2] at hab_eq
        have hcap_le_abv : ale cap (amountAdd ab vet) :=
          ale_trans habP hab_eq.2 (add_le_right_of_nonneg hv)
        exact ale_trans hcapP min_le_right (le_min hcap_le_abv (ale_refl cap))
    have hlower : ale (amountMin (amountAdd (amountAdd s118 rca) vet) cap)
                      (epiStep ab vet cap) :=
      ale_trans (pos_min (pos_add habP hvP) hcapP) hlower_min htot_eq.2
    exact amountEq_of_ale hupper hlower
  · have hnot : ¬ ale s118 cap := fun hh => h ((le_iff s118 cap).mpr hh)
    have hcs : ale cap s118 := Int.le_of_lt (lt_of_not_ale hnot)
    have heq := ale_of_amountEq (splitEligiblePension65_eq_s118_of_ge_cap hsP hrP hdP hr hv hcs)
    have hmin_le : ale (amountMin (amountAdd (amountAdd s118 rca) vet) cap) s118 :=
      ale_trans hcapP min_le_right hcs
    have hmax1 : ale (amountMax s118 (amountMin (amountAdd (amountAdd s118 rca) vet) cap)) s118 :=
      max_le (ale_refl s118) hmin_le
    have hmax2 : ale s118 (amountMax s118 (amountMin (amountAdd (amountAdd s118 rca) vet) cap)) :=
      le_max_left
    exact amountEq_of_ale (ale_trans hsP heq.1 hmax2) (ale_trans hsP hmax1 heq.2)

/-- Order-invariance of the statutory s. 60.03(1)(b)-(c) cap: applying the
    `35 × dbLimit` ceiling to RCA annuity payments before Veterans benefits
    yields the exact same total as applying it in the reverse order, for all
    non-negative RCA and Veterans benefits. -/
theorem splitEligiblePension65_symm_rca_vet {s118 rca vet dbLimit : Amount}
    (hsP : Pos s118) (hrP : Pos rca) (hvP : Pos vet) (hdP : Pos dbLimit)
    (hr : ale (Amount.ofInt 0) rca) (hv : ale (Amount.ofInt 0) vet) :
    amountEq (splitEligiblePension65 s118 rca vet dbLimit)
             (splitEligiblePension65 s118 vet rca dbLimit) = true := by
  let cap := amountMul (Amount.ofInt 35) dbLimit
  have hcapP : Pos cap := pos_mul (pos_ofInt 35) hdP
  have h1 := ale_of_amountEq (splitEligiblePension65_closed_form hsP hrP hvP hdP hr hv)
  have h2 := ale_of_amountEq (splitEligiblePension65_closed_form hsP hvP hrP hdP hv hr)
  have hmid1 : ale (amountMax s118 (amountMin (amountAdd (amountAdd s118 rca) vet) cap))
                   (amountMax s118 (amountMin (amountAdd (amountAdd s118 vet) rca) cap)) :=
    max_mono_right (pos_min (pos_add (pos_add hsP hvP) hrP) hcapP)
      (min_mono_left (pos_add (pos_add hsP hrP) hvP) add_swap_right_ale)
  have hmid2 : ale (amountMax s118 (amountMin (amountAdd (amountAdd s118 vet) rca) cap))
                   (amountMax s118 (amountMin (amountAdd (amountAdd s118 rca) vet) cap)) :=
    max_mono_right (pos_min (pos_add (pos_add hsP hrP) hvP) hcapP)
      (min_mono_left (pos_add (pos_add hsP hvP) hrP) add_swap_right_ale)
  have hp1 : Pos (amountMax s118 (amountMin (amountAdd (amountAdd s118 rca) vet) cap)) :=
    pos_max hsP (pos_min (pos_add (pos_add hsP hrP) hvP) hcapP)
  have hp2 : Pos (amountMax s118 (amountMin (amountAdd (amountAdd s118 vet) rca) cap)) :=
    pos_max hsP (pos_min (pos_add (pos_add hsP hvP) hrP) hcapP)
  exact amountEq_of_ale
    (ale_trans hp2 (ale_trans hp1 h1.1 hmid1) h2.2)
    (ale_trans hp1 (ale_trans hp2 h2.1 hmid2) h1.2)

/-- `SF-60.03-1-EPI` (`Monotone`, M2-006): unconditionally monotone in
    `vetBenefits`. -/
theorem splitEligiblePension65_monotone_vet (s118 rca dbLimit : Amount) :
    Monotone (fun vet => splitEligiblePension65 s118 rca vet dbLimit) := by
  intro x y hx _ hxy
  dsimp only
  rw [splitEligiblePension65_unfold, splitEligiblePension65_unfold]
  exact epiStep_mono_y hx hxy

/-- `SF-60.03-1-EPI`: unconditionally monotone in `rcaLifeAnnuityIfAttained65`. -/
theorem splitEligiblePension65_monotone_rca {s118 vet dbLimit : Amount}
    (hsP : Pos s118) (hvP : Pos vet) (hdP : Pos dbLimit) :
    Monotone (fun rca => splitEligiblePension65 s118 rca vet dbLimit) := by
  intro x y hx hy hxy
  dsimp only
  rw [splitEligiblePension65_unfold, splitEligiblePension65_unfold]
  have hcapP : Pos (amountMul (Amount.ofInt 35) dbLimit) := pos_mul (pos_ofInt 35) hdP
  exact epiStep_mono_x (pos_epiStep hsP hx hcapP) (pos_epiStep hsP hy hcapP) hvP hcapP
    (epiStep_mono_y hx hxy)

/-- `SF-60.03-1-EPI`: unconditionally monotone in `s118Epi`. -/
theorem splitEligiblePension65_monotone_s118 {rca vet dbLimit : Amount}
    (hrP : Pos rca) (hvP : Pos vet) (hdP : Pos dbLimit) :
    Monotone (fun s118 => splitEligiblePension65 s118 rca vet dbLimit) := by
  intro x y hx hy hxy
  dsimp only
  rw [splitEligiblePension65_unfold, splitEligiblePension65_unfold]
  have hcapP : Pos (amountMul (Amount.ofInt 35) dbLimit) := pos_mul (pos_ofInt 35) hdP
  exact epiStep_mono_x (pos_epiStep hx hrP hcapP) (pos_epiStep hy hrP hcapP) hvP hcapP
    (epiStep_mono_x hx hy hrP hcapP hxy)

/-- `SF-60.03-1-EPI`: unconditionally monotone in `dbLimit`. -/
theorem splitEligiblePension65_monotone_dbLimit {s118 rca vet : Amount}
    (hsP : Pos s118) (hrP : Pos rca) (hvP : Pos vet) :
    Monotone (fun dbLimit => splitEligiblePension65 s118 rca vet dbLimit) := by
  intro x y hx hy hxy
  dsimp only
  rw [splitEligiblePension65_unfold, splitEligiblePension65_unfold]
  let c1 := amountMul (Amount.ofInt 35) x
  let c2 := amountMul (Amount.ofInt 35) y
  have hc1P : Pos c1 := pos_mul (pos_ofInt 35) hx
  have hc2P : Pos c2 := pos_mul (pos_ofInt 35) hy
  have hc : ale c1 c2 := mul_mono_right (ale_zero_lit (by omega)) hxy
  have hab : ale (epiStep s118 rca c1) (epiStep s118 rca c2) :=
    epiStep_mono_c hsP hc1P hc2P hc
  have hstep1 : ale (epiStep (epiStep s118 rca c1) vet c1)
                    (epiStep (epiStep s118 rca c2) vet c1) :=
    epiStep_mono_x (pos_epiStep hsP hrP hc1P) (pos_epiStep hsP hrP hc2P) hvP hc1P hab
  have hstep2 : ale (epiStep (epiStep s118 rca c2) vet c1)
                    (epiStep (epiStep s118 rca c2) vet c2) :=
    epiStep_mono_c (pos_epiStep hsP hrP hc2P) hc1P hc2P hc
  exact ale_trans (pos_epiStep (pos_epiStep hsP hrP hc2P) hvP hc1P) hstep1 hstep2

/-! ## 2. Pension income splitting, inclusion & deduction (`SF-60.03-1-SPA`, `SF-56-1-A2`, `SF-60-C`) -/

private theorem splitPensionAmount_unfold (elected epi frac : Amount) :
    splitPensionAmount elected epi frac =
      amountMin elected (amountMul ⟨1, 2⟩ (amountMul epi frac)) := rfl

theorem splitPensionAmount_nonneg {elected epi frac : Amount}
    (hel : ale (Amount.ofInt 0) elected)
    (he : ale (Amount.ofInt 0) epi) (hf : ale (Amount.ofInt 0) frac) :
    ale (Amount.ofInt 0) (splitPensionAmount elected epi frac) := by
  rw [splitPensionAmount_unfold]
  exact min_nonneg hel (mul_nonneg (ale_zero_lit (by omega)) (mul_nonneg he hf))

theorem splitPensionAmount_le_elected (elected epi frac : Amount) :
    ale (splitPensionAmount elected epi frac) elected := by
  rw [splitPensionAmount_unfold]
  exact min_le_left

theorem splitPensionAmount_le_half_epi {elected epi frac : Amount}
    (heP : Pos epi) (hfP : Pos frac)
    (he : ale (Amount.ofInt 0) epi) (hf1 : ale frac (Amount.ofInt 1)) :
    ale (splitPensionAmount elected epi frac) (amountMul ⟨1, 2⟩ epi) := by
  rw [splitPensionAmount_unfold]
  have h1 : ale (amountMul epi frac) (amountMul epi (Amount.ofInt 1)) :=
    mul_mono_right he hf1
  have h2 : ale (amountMul epi frac) epi :=
    ale_trans (pos_mul heP (pos_ofInt 1)) h1 (ale_of_amountEq mul_one_right_eq).1
  have h3 : ale (amountMul ⟨1, 2⟩ (amountMul epi frac)) (amountMul ⟨1, 2⟩ epi) :=
    mul_mono_right (ale_zero_lit (by omega)) h2
  have hcapP : Pos (amountMul ⟨1, 2⟩ (amountMul epi frac)) :=
    pos_mul (show (0 : Nat) < 2 by omega) (pos_mul heP hfP)
  exact ale_trans hcapP min_le_right h3

theorem splitPensionAmount_monotone_epi {elected e1 e2 frac : Amount}
    (he1P : Pos e1) (hfP : Pos frac)
    (hf : ale (Amount.ofInt 0) frac) (h : ale e1 e2) :
    ale (splitPensionAmount elected e1 frac) (splitPensionAmount elected e2 frac) := by
  rw [splitPensionAmount_unfold, splitPensionAmount_unfold]
  have hcapP : Pos (amountMul ⟨1, 2⟩ (amountMul e1 frac)) :=
    pos_mul (show (0 : Nat) < 2 by omega) (pos_mul he1P hfP)
  exact min_mono_right hcapP (mul_mono_right (ale_zero_lit (by omega)) (mul_mono_left hf h))

theorem splitPensionAmount_monotone_frac {elected epi f1 f2 : Amount}
    (heP : Pos epi) (hf1P : Pos f1)
    (he : ale (Amount.ofInt 0) epi) (h : ale f1 f2) :
    ale (splitPensionAmount elected epi f1) (splitPensionAmount elected epi f2) := by
  rw [splitPensionAmount_unfold, splitPensionAmount_unfold]
  have hcapP : Pos (amountMul ⟨1, 2⟩ (amountMul epi f1)) :=
    pos_mul (show (0 : Nat) < 2 by omega) (pos_mul heP hf1P)
  exact min_mono_right hcapP (mul_mono_right (ale_zero_lit (by omega)) (mul_mono_right he h))

/-- `SF-60.03-1-SPA` (`Monotone`, M2-009): unconditionally monotone in
    `electedAmount`. -/
theorem splitPensionAmount_monotone_elected (epi frac : Amount) :
    Monotone (fun elected => splitPensionAmount elected epi frac) := by
  intro x y hx _ hxy
  dsimp only
  rw [splitPensionAmount_unfold, splitPensionAmount_unfold]
  exact min_mono_left hx hxy

/-- `SF-56-1-A2` (`Floor`, M2-010): transferee pension inclusion is non-negative
    for non-negative `splitPensionAmount`. -/
theorem splitPensionInclusion_nonneg {s : Amount} (hs : ale (Amount.ofInt 0) s) :
    ale (Amount.ofInt 0) (splitPensionInclusion s) := hs

/-- `SF-56-1-A2` (`Monotone`, M2-011): transferee pension inclusion is monotone
    in `splitPensionAmount`. -/
theorem splitPensionInclusion_monotone : Monotone splitPensionInclusion := by
  intro _ _ _ _ hxy; exact hxy

/-- `SF-60-C` (`Floor`, M2-012): pensioner deduction is non-negative for
    non-negative `splitPensionAmount`. -/
theorem splitPensionDeduction_nonneg {s : Amount} (hs : ale (Amount.ofInt 0) s) :
    ale (Amount.ofInt 0) (splitPensionDeduction s) := hs

/-- `SF-60-C` (`Monotone`, M2-013): pensioner deduction is monotone in
    `splitPensionAmount`. -/
theorem splitPensionDeduction_monotone : Monotone splitPensionDeduction := by
  intro _ _ _ _ hxy; exact hxy

/-- Tax-base conservation (`SF-56-1-A2` vs `SF-60-C`): the transferee's income
    inclusion under s. 56(1)(a.2) equals the pensioner's deduction under
    s. 60(c) identically for every split-pension amount. -/
theorem splitPension_inclusion_eq_deduction (s : Amount) :
    splitPensionInclusion s = splitPensionDeduction s := rfl

/-! ## 3. Pension income tax credit (`SF-118-3`, `pensionCredit`) -/

private theorem pensionCredit_unfold (pct epi risb irb : Amount) :
    pensionCredit pct epi risb irb =
      amountMul pct (amountMin (Amount.ofInt 2000) (amountAdd (amountAdd epi risb) irb)) := rfl

theorem pensionCredit_nonneg {pct epi risb irb : Amount}
    (heP : Pos epi) (hrP : Pos risb)
    (hp : ale (Amount.ofInt 0) pct)
    (he : ale (Amount.ofInt 0) epi)
    (hr : ale (Amount.ofInt 0) risb)
    (hi : ale (Amount.ofInt 0) irb) :
    ale (Amount.ofInt 0) (pensionCredit pct epi risb irb) := by
  rw [pensionCredit_unfold]
  have hsum1 := add_nonneg heP he hr
  have hsum2 := add_nonneg (pos_add heP hrP) hsum1 hi
  exact mul_nonneg hp (min_nonneg (ale_zero_lit (by omega)) hsum2)

theorem pensionCredit_le_cap {pct epi risb irb : Amount}
    (hp : ale (Amount.ofInt 0) pct) :
    ale (pensionCredit pct epi risb irb) (amountMul pct (Amount.ofInt 2000)) := by
  rw [pensionCredit_unfold]
  exact mul_mono_right hp min_le_left

theorem pensionCredit_monotone_epi {pct e1 e2 risb irb : Amount}
    (he1P : Pos e1) (hrP : Pos risb) (hiP : Pos irb)
    (hp : ale (Amount.ofInt 0) pct) (h : ale e1 e2) :
    ale (pensionCredit pct e1 risb irb) (pensionCredit pct e2 risb irb) := by
  rw [pensionCredit_unfold, pensionCredit_unfold]
  exact mul_mono_right hp
    (min_mono_right (pos_add (pos_add he1P hrP) hiP) (add_mono_left (add_mono_left h)))

/-- `SF-118-3`: monotone in `appropriatePct` when total pension income is
    non-negative. -/
theorem pensionCredit_monotone_pct {epi risb irb : Amount}
    (he : ale (Amount.ofInt 0) epi) (hr : ale (Amount.ofInt 0) risb)
    (hi : ale (Amount.ofInt 0) irb) :
    Monotone (fun pct => pensionCredit pct epi risb irb) := by
  intro x y _ _ hxy
  dsimp only
  rw [pensionCredit_unfold, pensionCredit_unfold]
  exact mul_mono_left
    (min_nonneg (ale_zero_lit (by omega)) (add_nonneg' (add_nonneg' he hr) hi)) hxy

/-- `SF-118-3`: monotone in `vetRisb` when `appropriatePct ≥ 0`. -/
theorem pensionCredit_monotone_risb {pct epi irb : Amount}
    (heP : Pos epi) (hiP : Pos irb) (hp : ale (Amount.ofInt 0) pct) :
    Monotone (fun risb => pensionCredit pct epi risb irb) := by
  intro x y hx _ hxy
  dsimp only
  rw [pensionCredit_unfold, pensionCredit_unfold]
  exact mul_mono_right hp
    (min_mono_right (pos_add (pos_add heP hx) hiP) (add_mono_left (add_mono_right hxy)))

/-- `SF-118-3`: monotone in `vetIrb` when `appropriatePct ≥ 0`. -/
theorem pensionCredit_monotone_irb {pct epi risb : Amount}
    (heP : Pos epi) (hrP : Pos risb) (hp : ale (Amount.ofInt 0) pct) :
    Monotone (fun irb => pensionCredit pct epi risb irb) := by
  intro x y hx _ hxy
  dsimp only
  rw [pensionCredit_unfold, pensionCredit_unfold]
  exact mul_mono_right hp
    (min_mono_right (pos_add (pos_add heP hrP) hx) (add_mono_right hxy))

/-- `SF-118-3` `$2,000` cap saturation: once total qualifying pension income
    reaches `$2,000`, the credit equals `appropriatePct × $2,000`. -/
theorem pensionCredit_cap_saturation {pct epi risb irb : Amount}
    (hge : ale (Amount.ofInt 2000) (amountAdd (amountAdd epi risb) irb)) :
    amountEq (pensionCredit pct epi risb irb)
             (amountMul pct (Amount.ofInt 2000)) = true := by
  rw [pensionCredit_unfold, min_eq_left_of_le' ((le_iff _ _).mpr hge)]
  exact amountEq_refl _

/-! ## 4. Spousal, wholly dependent & infirm child caregiver amounts (`SF-118-1-A-CARE`, `SF-118-1-B-CARE`, `SF-118-1-B1`) -/

private theorem spousalComponent_unfold (supp bpa inc : Amount) :
    spousalComponent supp bpa inc = amountExcess (amountAdd supp bpa) inc := rfl

theorem spousalComponent_nonneg (supp bpa inc : Amount) :
    ale (Amount.ofInt 0) (spousalComponent supp bpa inc) := by
  rw [spousalComponent_unfold]
  exact excess_nonneg

theorem spousalComponent_antitone_income {supp bpa i1 i2 : Amount}
    (hsP : Pos supp) (hbP : Pos bpa) (hi1P : Pos i1) (h : ale i1 i2) :
    ale (spousalComponent supp bpa i2) (spousalComponent supp bpa i1) := by
  rw [spousalComponent_unfold, spousalComponent_unfold]
  exact excess_anti_right (pos_add hsP hbP) hi1P h

/-- `SF-118-1-A-CARE` (`Monotone`, M2-016): monotone in `infirmSupplementC`. -/
theorem spousalComponent_monotone_supp {bpa inc : Amount}
    (hbP : Pos bpa) (hiP : Pos inc) :
    Monotone (fun supp => spousalComponent supp bpa inc) := by
  intro x y _ hy hxy
  dsimp only
  rw [spousalComponent_unfold, spousalComponent_unfold]
  exact excess_mono_left (pos_add hy hbP) hiP (add_mono_left hxy)

/-- `SF-118-1-A-CARE` (`Monotone`, M2-017): monotone in `bpa`. -/
theorem spousalComponent_monotone_bpa {supp inc : Amount}
    (hsP : Pos supp) (hiP : Pos inc) :
    Monotone (fun bpa => spousalComponent supp bpa inc) := by
  intro x y _ hy hxy
  dsimp only
  rw [spousalComponent_unfold, spousalComponent_unfold]
  exact excess_mono_left (pos_add hsP hy) hiP (add_mono_right hxy)

/-- `SF-118-1-A-CARE`: bounded above by `infirmSupplementC + bpa` on
    non-negative inputs. -/
theorem spousalComponent_le_base {supp bpa inc : Amount}
    (hs : ale (Amount.ofInt 0) supp) (hb : ale (Amount.ofInt 0) bpa)
    (hi : ale (Amount.ofInt 0) inc) :
    ale (spousalComponent supp bpa inc) (amountAdd supp bpa) := by
  rw [spousalComponent_unfold]
  exact excess_le_left (add_nonneg' hs hb) hi

/-- `SF-118-1-A-CARE` zero plateau: equals zero whenever
    `spouseIncome ≥ infirmSupplementC + bpa`. -/
theorem spousalComponent_zero_of_income_ge {supp bpa inc : Amount}
    (hle : ale (amountAdd supp bpa) inc) :
    amountEq (spousalComponent supp bpa inc) (Amount.ofInt 0) = true := by
  rw [spousalComponent_unfold]
  exact excess_eq_zero hle

/-- `SF-118-1-A-CARE`: exact dollar-for-dollar `ClawbackBound` (rate 1) in
    `spouseIncome` via Machinery M1. -/
theorem spousalComponent_clawback_income {supp bpa : Amount}
    (hsP : Pos supp) (hbP : Pos bpa) :
    ClawbackBound (spousalComponent supp bpa) (Amount.ofInt 1) := by
  intro x y hx hy hxy
  rw [spousalComponent_unfold, spousalComponent_unfold]
  exact ale_trans (pos_sub hy hx)
    (excess_lipschitz_right (pos_add hsP hbP) hx hxy)
    (ale_of_amountEq mul_one_left_eq).2

private theorem whollyDepComponent_unfold (supp bpa inc : Amount) :
    whollyDepComponent supp bpa inc = amountExcess (amountAdd supp bpa) inc := rfl

/-- `SF-118-1-B-CARE` (`Floor`, M2-019): wholly dependent person component is
    unconditionally non-negative. -/
theorem whollyDepComponent_nonneg (supp bpa inc : Amount) :
    ale (Amount.ofInt 0) (whollyDepComponent supp bpa inc) := by
  rw [whollyDepComponent_unfold]
  exact excess_nonneg

/-- `SF-118-1-B-CARE` (`Monotone`, M2-020): monotone in `infirmSupplementD`. -/
theorem whollyDepComponent_monotone_supp {bpa inc : Amount}
    (hbP : Pos bpa) (hiP : Pos inc) :
    Monotone (fun supp => whollyDepComponent supp bpa inc) := by
  intro x y _ hy hxy
  dsimp only
  rw [whollyDepComponent_unfold, whollyDepComponent_unfold]
  exact excess_mono_left (pos_add hy hbP) hiP (add_mono_left hxy)

/-- `SF-118-1-B-CARE` (`Monotone`, M2-021): monotone in `bpa`. -/
theorem whollyDepComponent_monotone_bpa {supp inc : Amount}
    (hsP : Pos supp) (hiP : Pos inc) :
    Monotone (fun bpa => whollyDepComponent supp bpa inc) := by
  intro x y _ hy hxy
  dsimp only
  rw [whollyDepComponent_unfold, whollyDepComponent_unfold]
  exact excess_mono_left (pos_add hsP hy) hiP (add_mono_right hxy)

/-- `SF-118-1-B-CARE` (`Antitone`, M2-022): antitone in `dependantIncome`. -/
theorem whollyDepComponent_antitone_income {supp bpa : Amount}
    (hsP : Pos supp) (hbP : Pos bpa) :
    Antitone (whollyDepComponent supp bpa) := by
  intro x y hx _ hxy
  rw [whollyDepComponent_unfold, whollyDepComponent_unfold]
  exact excess_anti_right (pos_add hsP hbP) hx hxy

/-- `SF-118-1-B-CARE` upper bound: never exceeds `infirmSupplementD + bpa` on
    non-negative inputs. -/
theorem whollyDepComponent_le_base {supp bpa inc : Amount}
    (hs : ale (Amount.ofInt 0) supp) (hb : ale (Amount.ofInt 0) bpa)
    (hi : ale (Amount.ofInt 0) inc) :
    ale (whollyDepComponent supp bpa inc) (amountAdd supp bpa) := by
  rw [whollyDepComponent_unfold]
  exact excess_le_left (add_nonneg' hs hb) hi

/-- `SF-118-1-B-CARE` zero plateau: equals zero whenever
    `dependantIncome ≥ infirmSupplementD + bpa`. -/
theorem whollyDepComponent_zero_of_income_ge {supp bpa inc : Amount}
    (hle : ale (amountAdd supp bpa) inc) :
    amountEq (whollyDepComponent supp bpa inc) (Amount.ofInt 0) = true := by
  rw [whollyDepComponent_unfold]
  exact excess_eq_zero hle

/-- `SF-118-1-B-CARE`: exact dollar-for-dollar `ClawbackBound` (rate 1) in
    `dependantIncome` via Machinery M1. -/
theorem whollyDepComponent_clawback_income {supp bpa : Amount}
    (hsP : Pos supp) (hbP : Pos bpa) :
    ClawbackBound (whollyDepComponent supp bpa) (Amount.ofInt 1) := by
  intro x y hx hy hxy
  rw [whollyDepComponent_unfold, whollyDepComponent_unfold]
  exact ale_trans (pos_sub hy hx)
    (excess_lipschitz_right (pos_add hsP hbP) hx hxy)
    (ale_of_amountEq mul_one_left_eq).2

/-- Exact structural parity between s. 118(1)(b)(iv) (`whollyDepComponent`) and
    s. 118(1)(a)(ii) (`spousalComponent`). -/
theorem whollyDepComponent_eq_spousalComponent (supp bpa inc : Amount) :
    whollyDepComponent supp bpa inc = spousalComponent supp bpa inc := rfl

private theorem infirmChildCredit_unfold (pct cnt : Amount) :
    infirmChildCredit pct cnt = amountMul pct (amountMul (Amount.ofInt 2150) cnt) := rfl

theorem infirmChildCredit_nonneg {pct cnt : Amount}
    (hp : ale (Amount.ofInt 0) pct) (hc : ale (Amount.ofInt 0) cnt) :
    ale (Amount.ofInt 0) (infirmChildCredit pct cnt) := by
  rw [infirmChildCredit_unfold]
  exact mul_nonneg hp (mul_nonneg (ale_zero_lit (by omega)) hc)

theorem infirmChildCredit_monotone_pct {p1 p2 cnt : Amount}
    (hc : ale (Amount.ofInt 0) cnt) (h : ale p1 p2) :
    ale (infirmChildCredit p1 cnt) (infirmChildCredit p2 cnt) := by
  rw [infirmChildCredit_unfold, infirmChildCredit_unfold]
  exact mul_mono_left (mul_nonneg (ale_zero_lit (by omega)) hc) h

theorem infirmChildCredit_monotone_count {pct c1 c2 : Amount}
    (hp : ale (Amount.ofInt 0) pct) (h : ale c1 c2) :
    ale (infirmChildCredit pct c1) (infirmChildCredit pct c2) := by
  rw [infirmChildCredit_unfold, infirmChildCredit_unfold]
  exact mul_mono_right hp (mul_mono_right (ale_zero_lit (by omega)) h)

/-! ## 5. Canada caregiver credit (`SF-118-1-D`, `canadaCaregiverCredit`) -/

private theorem canadaCaregiverCredit_unfold (pct inc : Amount) :
    canadaCaregiverCredit pct inc =
      amountMul pct (amountExcess (Amount.ofInt 6883) (amountExcess inc (Amount.ofInt 16163))) := rfl

theorem canadaCaregiverCredit_nonneg {pct inc : Amount}
    (hp : ale (Amount.ofInt 0) pct) :
    ale (Amount.ofInt 0) (canadaCaregiverCredit pct inc) := by
  rw [canadaCaregiverCredit_unfold]
  exact mul_nonneg hp excess_nonneg

theorem canadaCaregiverCredit_le_cap {pct inc : Amount}
    (hp : ale (Amount.ofInt 0) pct) :
    ale (canadaCaregiverCredit pct inc) (amountMul pct (Amount.ofInt 6883)) := by
  rw [canadaCaregiverCredit_unfold]
  exact mul_mono_right hp (excess_le_left_of_nonneg (ale_zero_lit (by omega)) excess_nonneg)

theorem canadaCaregiverCredit_full_le_16163 {pct inc : Amount} (hiP : Pos inc)
    (hp : ale (Amount.ofInt 0) pct) (hle : ale inc (Amount.ofInt 16163)) :
    ale (canadaCaregiverCredit pct inc) (amountMul pct (Amount.ofInt 6883)) ∧
    ale (amountMul pct (Amount.ofInt 6883)) (canadaCaregiverCredit pct inc) := by
  rw [canadaCaregiverCredit_unfold]
  have hex := ale_of_amountEq (excess_eq_zero hle)
  have h1 : ale (amountExcess (Amount.ofInt 6883) (amountExcess inc (Amount.ofInt 16163)))
                (amountExcess (Amount.ofInt 6883) (Amount.ofInt 0)) :=
    excess_anti_right (pos_ofInt 6883) (pos_ofInt 0) hex.2
  have h2 : ale (amountExcess (Amount.ofInt 6883) (Amount.ofInt 0))
                (amountExcess (Amount.ofInt 6883) (amountExcess inc (Amount.ofInt 16163))) :=
    excess_anti_right (pos_ofInt 6883) (pos_excess hiP (pos_ofInt 16163)) hex.1
  have hz := excess_zero_right_eq (a := Amount.ofInt 6883) (ale_zero_lit (by omega))
  have hmidP : Pos (amountExcess (Amount.ofInt 6883) (Amount.ofInt 0)) :=
    pos_excess (pos_ofInt 6883) (pos_ofInt 0)
  have hb1 : ale (amountExcess (Amount.ofInt 6883) (amountExcess inc (Amount.ofInt 16163)))
                 (Amount.ofInt 6883) := ale_trans hmidP h1 hz.1
  have hb2 : ale (Amount.ofInt 6883)
                 (amountExcess (Amount.ofInt 6883) (amountExcess inc (Amount.ofInt 16163))) :=
    ale_trans hmidP hz.2 h2
  exact ⟨mul_mono_right hp hb1, mul_mono_right hp hb2⟩

theorem canadaCaregiverCredit_zero_ge_23046 {pct inc : Amount} (hpP : Pos pct)
    (hp : ale (Amount.ofInt 0) pct) (hge : ale (Amount.ofInt 23046) inc) :
    ale (canadaCaregiverCredit pct inc) (Amount.ofInt 0) ∧
    ale (Amount.ofInt 0) (canadaCaregiverCredit pct inc) := by
  rw [canadaCaregiverCredit_unfold]
  have hge6883 : ale (Amount.ofInt 6883) (amountExcess inc (Amount.ofInt 16163)) := by
    have hsub : ale (Amount.ofInt 6883) (amountSub inc (Amount.ofInt 16163)) := by
      show (6883 : Int) * ((inc.den * 1 : Nat) : Int) ≤
           (inc.num * (1 : Int) - 16163 * (inc.den : Int)) * (1 : Int)
      have h : (23046 : Int) * (inc.den : Int) ≤ inc.num * (1 : Int) := hge
      have hcast : ((inc.den * 1 : Nat) : Int) = (inc.den : Int) := by simp
      rw [hcast]
      omega
    have hle0 : amountLe (Amount.ofInt 0) (amountSub inc (Amount.ofInt 16163)) = true := by
      rw [le_iff]
      show (0 : Int) * ((inc.den * 1 : Nat) : Int) ≤
           (inc.num * (1 : Int) - 16163 * (inc.den : Int)) * (1 : Int)
      have h : (23046 : Int) * (inc.den : Int) ≤ inc.num * (1 : Int) := hge
      have hd : (0 : Int) ≤ (inc.den : Int) := Int.natCast_nonneg inc.den
      omega
    unfold amountExcess
    rw [max_eq_right_of_le hle0]
    exact hsub
  have hex0 := ale_of_amountEq (excess_eq_zero hge6883)
  have htop : ale (amountMul pct (amountExcess (Amount.ofInt 6883) (amountExcess inc (Amount.ofInt 16163))))
                  (Amount.ofInt 0) :=
    ale_trans (pos_mul hpP (pos_ofInt 0)) (mul_mono_right hp hex0.1) (ale_of_amountEq mul_zero_amountEq).1
  exact ⟨htop, mul_nonneg hp excess_nonneg⟩

theorem canadaCaregiverCredit_antitone {pct i1 i2 : Amount}
    (hi1P : Pos i1) (hi2P : Pos i2)
    (hp : ale (Amount.ofInt 0) pct) (h : ale i1 i2) :
    ale (canadaCaregiverCredit pct i2) (canadaCaregiverCredit pct i1) := by
  rw [canadaCaregiverCredit_unfold, canadaCaregiverCredit_unfold]
  exact mul_mono_right hp
    (excess_anti_right (pos_ofInt 6883) (pos_excess hi1P (pos_ofInt 16163))
      (excess_mono_left hi2P (pos_ofInt 16163) h))

/-- `SF-118-1-D` (`Monotone`, M2-025): unconditionally monotone in
    `appropriatePct`. -/
theorem canadaCaregiverCredit_monotone_pct (inc : Amount) :
    Monotone (fun pct => canadaCaregiverCredit pct inc) := by
  intro x y _ _ hxy
  dsimp only
  rw [canadaCaregiverCredit_unfold, canadaCaregiverCredit_unfold]
  exact mul_mono_left excess_nonneg hxy

/-- `SF-118-1-D` phase-out `ClawbackBound` via Machinery M1: increasing
    `personIncome` by `Δ ≥ 0` reduces the Canada caregiver credit by at most
    `appropriatePct × Δ` (no cliff anywhere in the phase-out). -/
theorem canadaCaregiverCredit_clawback_income {pct : Amount}
    (hpP : Pos pct) (hp : ale (Amount.ofInt 0) pct) :
    ClawbackBound (canadaCaregiverCredit pct) pct := by
  intro x y hx hy hxy
  rw [canadaCaregiverCredit_unfold, canadaCaregiverCredit_unfold]
  have hdist : ale
      (amountSub
        (amountMul pct (amountExcess (Amount.ofInt 6883) (amountExcess x (Amount.ofInt 16163))))
        (amountMul pct (amountExcess (Amount.ofInt 6883) (amountExcess y (Amount.ofInt 16163)))))
      (amountMul pct
        (amountSub
          (amountExcess (Amount.ofInt 6883) (amountExcess x (Amount.ofInt 16163)))
          (amountExcess (Amount.ofInt 6883) (amountExcess y (Amount.ofInt 16163))))) :=
    (ale_of_amountEq mul_sub_distrib_eq).1
  have h1 : ale
      (amountSub
        (amountExcess (Amount.ofInt 6883) (amountExcess x (Amount.ofInt 16163)))
        (amountExcess (Amount.ofInt 6883) (amountExcess y (Amount.ofInt 16163))))
      (amountSub (amountExcess y (Amount.ofInt 16163)) (amountExcess x (Amount.ofInt 16163))) :=
    excess_lipschitz_right (pos_ofInt 6883) (pos_excess hx (pos_ofInt 16163))
      (excess_mono_left hy (pos_ofInt 16163) hxy)
  have h2 : ale
      (amountSub (amountExcess y (Amount.ofInt 16163)) (amountExcess x (Amount.ofInt 16163)))
      (amountSub y x) :=
    excess_lipschitz_left hy (pos_ofInt 16163) hxy
  have hinner : ale
      (amountSub
        (amountExcess (Amount.ofInt 6883) (amountExcess x (Amount.ofInt 16163)))
        (amountExcess (Amount.ofInt 6883) (amountExcess y (Amount.ofInt 16163))))
      (amountSub y x) :=
    ale_trans (pos_sub (pos_excess hy (pos_ofInt 16163)) (pos_excess hx (pos_ofInt 16163))) h1 h2
  exact ale_trans
    (pos_mul hpP (pos_sub
      (pos_excess (pos_ofInt 6883) (pos_excess hx (pos_ofInt 16163)))
      (pos_excess (pos_ofInt 6883) (pos_excess hy (pos_ofInt 16163)))))
    hdist (mul_mono_right hp hinner)

/-! ## 6. Caregiver additional top-up (`SF-118-1-E`, `caregiverTopUp`) -/

private theorem caregiverTopUp_unfold (pct dAmt abAmt : Amount) :
    caregiverTopUp pct dAmt abAmt = amountMul pct (amountExcess dAmt abAmt) := rfl

theorem caregiverTopUp_nonneg {pct dAmt abAmt : Amount}
    (hp : ale (Amount.ofInt 0) pct) :
    ale (Amount.ofInt 0) (caregiverTopUp pct dAmt abAmt) := by
  rw [caregiverTopUp_unfold]
  exact mul_nonneg hp excess_nonneg

theorem caregiverTopUp_monotone_d {pct d1 d2 abAmt : Amount}
    (hd2P : Pos d2) (habP : Pos abAmt)
    (hp : ale (Amount.ofInt 0) pct) (h : ale d1 d2) :
    ale (caregiverTopUp pct d1 abAmt) (caregiverTopUp pct d2 abAmt) := by
  rw [caregiverTopUp_unfold, caregiverTopUp_unfold]
  exact mul_mono_right hp (excess_mono_left hd2P habP h)

theorem caregiverTopUp_antitone_ab {pct dAmt ab1 ab2 : Amount}
    (hdP : Pos dAmt) (hab1P : Pos ab1)
    (hp : ale (Amount.ofInt 0) pct) (h : ale ab1 ab2) :
    ale (caregiverTopUp pct dAmt ab2) (caregiverTopUp pct dAmt ab1) := by
  rw [caregiverTopUp_unfold, caregiverTopUp_unfold]
  exact mul_mono_right hp (excess_anti_right hdP hab1P h)

theorem caregiverTopUp_zero_of_le {pct dAmt abAmt : Amount} (hpP : Pos pct)
    (hp : ale (Amount.ofInt 0) pct) (hle : ale dAmt abAmt) :
    ale (caregiverTopUp pct dAmt abAmt) (Amount.ofInt 0) ∧
    ale (Amount.ofInt 0) (caregiverTopUp pct dAmt abAmt) := by
  rw [caregiverTopUp_unfold]
  have hex0 := ale_of_amountEq (excess_eq_zero hle)
  exact ⟨ale_trans (pos_mul hpP (pos_ofInt 0)) (mul_mono_right hp hex0.1) (ale_of_amountEq mul_zero_amountEq).1,
         mul_nonneg hp excess_nonneg⟩

/-- `SF-118-1-E` (`Monotone`, M2-027): unconditionally monotone in
    `appropriatePct`. -/
theorem caregiverTopUp_monotone_pct (dAmt abAmt : Amount) :
    Monotone (fun pct => caregiverTopUp pct dAmt abAmt) := by
  intro x y _ _ hxy
  dsimp only
  rw [caregiverTopUp_unfold, caregiverTopUp_unfold]
  exact mul_mono_left excess_nonneg hxy

/-- `SF-118-1-E` upper bound: never exceeds `appropriatePct × caregiverDAmount`
    on non-negative inputs. -/
theorem caregiverTopUp_le_scaled_d {pct dAmt abAmt : Amount}
    (hp : ale (Amount.ofInt 0) pct) (hd : ale (Amount.ofInt 0) dAmt)
    (hab : ale (Amount.ofInt 0) abAmt) :
    ale (caregiverTopUp pct dAmt abAmt) (amountMul pct dAmt) := by
  rw [caregiverTopUp_unfold]
  exact mul_mono_right hp (excess_le_left hd hab)

/-- `SF-118-1-E` `ClawbackBound` via Machinery M1: increasing
    `spousalOrDepAmount` by `Δ ≥ 0` reduces the top-up by at most
    `appropriatePct × Δ`. -/
theorem caregiverTopUp_clawback_ab {pct dAmt : Amount}
    (hpP : Pos pct) (hdP : Pos dAmt) (hp : ale (Amount.ofInt 0) pct) :
    ClawbackBound (caregiverTopUp pct dAmt) pct := by
  intro x y hx hy hxy
  rw [caregiverTopUp_unfold, caregiverTopUp_unfold]
  have hdist : ale
      (amountSub (amountMul pct (amountExcess dAmt x))
                 (amountMul pct (amountExcess dAmt y)))
      (amountMul pct (amountSub (amountExcess dAmt x) (amountExcess dAmt y))) :=
    (ale_of_amountEq mul_sub_distrib_eq).1
  exact ale_trans
    (pos_mul hpP (pos_sub (pos_excess hdP hx) (pos_excess hdP hy)))
    hdist (mul_mono_right hp (excess_lipschitz_right hdP hx hxy))

/-! ## 7. EI, QPIP & CPP/provincial plan tax credit (`SF-118.7`, `eiCppCredit`) -/

private theorem eiCppCredit_unfold (pct ei eim qe qem qs qsm g ce cem cs csm e : Amount) :
    eiCppCredit pct ei eim qe qem qs qsm g ce cem cs csm e =
      amountMul pct
        (amountAdd
          (amountAdd
            (amountAdd (amountMin ei eim) (amountMin qe qem))
            (amountExcess (amountMin qs qsm) g))
          (amountAdd (amountMin ce cem) (amountExcess (amountMin cs csm) e))) := rfl

theorem eiCppCredit_nonneg {pct ei eim qe qem qs qsm g ce cem cs csm e : Amount}
    (heiP : Pos ei) (heimP : Pos eim) (hqeP : Pos qe) (hqemP : Pos qem)
    (hqsP : Pos qs) (hqsmP : Pos qsm) (hgP : Pos g) (hceP : Pos ce) (hcemP : Pos cem)
    (hp : ale (Amount.ofInt 0) pct)
    (hei : ale (Amount.ofInt 0) ei) (heim : ale (Amount.ofInt 0) eim)
    (hqe : ale (Amount.ofInt 0) qe) (hqem : ale (Amount.ofInt 0) qem)
    (hce : ale (Amount.ofInt 0) ce) (hcem : ale (Amount.ofInt 0) cem) :
    ale (Amount.ofInt 0) (eiCppCredit pct ei eim qe qem qs qsm g ce cem cs csm e) := by
  rw [eiCppCredit_unfold]
  have h1 := add_nonneg (pos_min heiP heimP) (min_nonneg hei heim) (min_nonneg hqe hqem)
  have h2 := add_nonneg (pos_add (pos_min heiP heimP) (pos_min hqeP hqemP))
    h1 (excess_nonneg (a := amountMin qs qsm) (b := g))
  have h3 := add_nonneg (pos_min hceP hcemP) (min_nonneg hce hcem)
    (excess_nonneg (a := amountMin cs csm) (b := e))
  have h4 := add_nonneg
    (pos_add (pos_add (pos_min heiP heimP) (pos_min hqeP hqemP))
      (pos_excess (pos_min hqsP hqsmP) hgP))
    h2 h3
  exact mul_nonneg hp h4

theorem eiCppCredit_monotone_ei {pct ei1 ei2 eim qe qem qs qsm g ce cem cs csm e : Amount}
    (hei1P : Pos ei1) (hp : ale (Amount.ofInt 0) pct) (h : ale ei1 ei2) :
    ale (eiCppCredit pct ei1 eim qe qem qs qsm g ce cem cs csm e)
        (eiCppCredit pct ei2 eim qe qem qs qsm g ce cem cs csm e) := by
  rw [eiCppCredit_unfold, eiCppCredit_unfold]
  exact mul_mono_right hp
    (add_mono_left (add_mono_left (add_mono_left (min_mono_left hei1P h))))

/-- `SF-118.7`: monotone in `appropriatePct` on non-negative employee inputs. -/
theorem eiCppCredit_monotone_pct {ei eim qe qem qs qsm g ce cem cs csm e : Amount}
    (hei : ale (Amount.ofInt 0) ei) (heim : ale (Amount.ofInt 0) eim)
    (hqe : ale (Amount.ofInt 0) qe) (hqem : ale (Amount.ofInt 0) qem)
    (hce : ale (Amount.ofInt 0) ce) (hcem : ale (Amount.ofInt 0) cem) :
    Monotone (fun pct => eiCppCredit pct ei eim qe qem qs qsm g ce cem cs csm e) := by
  intro x y _ _ hxy
  dsimp only
  rw [eiCppCredit_unfold, eiCppCredit_unfold]
  have hbase : ale (Amount.ofInt 0)
      (amountAdd
        (amountAdd (amountAdd (amountMin ei eim) (amountMin qe qem))
          (amountExcess (amountMin qs qsm) g))
        (amountAdd (amountMin ce cem) (amountExcess (amountMin cs csm) e))) :=
    add_nonneg'
      (add_nonneg' (add_nonneg' (min_nonneg hei heim) (min_nonneg hqe hqem)) excess_nonneg)
      (add_nonneg' (min_nonneg hce hcem) excess_nonneg)
  exact mul_mono_left hbase hxy

/-- `SF-118.7`: monotone in employee QPIP premiums (`qpipEmployee`). -/
theorem eiCppCredit_monotone_qpipEmployee {pct ei eim qem qs qsm g ce cem cs csm e : Amount}
    (hp : ale (Amount.ofInt 0) pct) :
    Monotone (fun qe => eiCppCredit pct ei eim qe qem qs qsm g ce cem cs csm e) := by
  intro x y hx _ hxy
  dsimp only
  rw [eiCppCredit_unfold, eiCppCredit_unfold]
  exact mul_mono_right hp
    (add_mono_left (add_mono_left (add_mono_right (min_mono_left hx hxy))))

/-- `SF-118.7`: monotone in self-employed QPIP premiums (`qpipSelfEmp`). -/
theorem eiCppCredit_monotone_qpipSelfEmp {pct ei eim qe qem qsm g ce cem cs csm e : Amount}
    (hqsmP : Pos qsm) (hgP : Pos g) (hp : ale (Amount.ofInt 0) pct) :
    Monotone (fun qs => eiCppCredit pct ei eim qe qem qs qsm g ce cem cs csm e) := by
  intro x y hx hy hxy
  dsimp only
  rw [eiCppCredit_unfold, eiCppCredit_unfold]
  exact mul_mono_right hp
    (add_mono_left (add_mono_right
      (excess_mono_left (pos_min hy hqsmP) hgP (min_mono_left hx hxy))))

/-- `SF-118.7`: antitone in s. 60(g) QPIP self-employed deduction (`s60gDeduct`). -/
theorem eiCppCredit_antitone_s60gDeduct {pct ei eim qe qem qs qsm ce cem cs csm e : Amount}
    (hqsP : Pos qs) (hqsmP : Pos qsm) (hp : ale (Amount.ofInt 0) pct) :
    Antitone (fun g => eiCppCredit pct ei eim qe qem qs qsm g ce cem cs csm e) := by
  intro x y hx _ hxy
  dsimp only
  rw [eiCppCredit_unfold, eiCppCredit_unfold]
  exact mul_mono_right hp
    (add_mono_left (add_mono_right
      (excess_anti_right (pos_min hqsP hqsmP) hx hxy)))

/-- `SF-118.7`: monotone in employee CPP/provincial plan contributions
    (`cppEmployee`). -/
theorem eiCppCredit_monotone_cppEmployee {pct ei eim qe qem qs qsm g cem cs csm e : Amount}
    (hp : ale (Amount.ofInt 0) pct) :
    Monotone (fun ce => eiCppCredit pct ei eim qe qem qs qsm g ce cem cs csm e) := by
  intro x y hx _ hxy
  dsimp only
  rw [eiCppCredit_unfold, eiCppCredit_unfold]
  exact mul_mono_right hp
    (add_mono_right (add_mono_left (min_mono_left hx hxy)))

/-- `SF-118.7`: monotone in self-employed CPP/provincial plan contributions
    (`cppSelfEmp`). -/
theorem eiCppCredit_monotone_cppSelfEmp {pct ei eim qe qem qs qsm g ce cem csm e : Amount}
    (hcsmP : Pos csm) (heP : Pos e) (hp : ale (Amount.ofInt 0) pct) :
    Monotone (fun cs => eiCppCredit pct ei eim qe qem qs qsm g ce cem cs csm e) := by
  intro x y hx hy hxy
  dsimp only
  rw [eiCppCredit_unfold, eiCppCredit_unfold]
  exact mul_mono_right hp
    (add_mono_right (add_mono_right
      (excess_mono_left (pos_min hy hcsmP) heP (min_mono_left hx hxy))))

/-- `SF-118.7`: antitone in s. 60(e) CPP self-employed deduction (`s60eDeduct`). -/
theorem eiCppCredit_antitone_s60eDeduct {pct ei eim qe qem qs qsm g ce cem cs csm : Amount}
    (hcsP : Pos cs) (hcsmP : Pos csm) (hp : ale (Amount.ofInt 0) pct) :
    Antitone (fun e => eiCppCredit pct ei eim qe qem qs qsm g ce cem cs csm e) := by
  intro x y hx _ hxy
  dsimp only
  rw [eiCppCredit_unfold, eiCppCredit_unfold]
  exact mul_mono_right hp
    (add_mono_right (add_mono_right
      (excess_anti_right (pos_min hcsP hcsmP) hx hxy)))

/-- `SF-118.7` combined five-cap statutory ceiling: the total credit never
    exceeds `appropriatePct × ((eiMax + qpipEmpMax + qpipSelfMax) +
    (cppEmpMax + cppSelfMax))`. -/
theorem eiCppCredit_le_combined_cap {pct ei eim qe qem qs qsm g ce cem cs csm e : Amount}
    (heimP : Pos eim) (hqeP : Pos qe) (hqemP : Pos qem)
    (hqsmP : Pos qsm) (hgP : Pos g)
    (hceP : Pos ce) (hcemP : Pos cem) (hcsmP : Pos csm) (heP : Pos e)
    (hqsP : Pos qs) (hcsP : Pos cs)
    (hp : ale (Amount.ofInt 0) pct)
    (hqsm : ale (Amount.ofInt 0) qsm) (hg : ale (Amount.ofInt 0) g)
    (hcsm : ale (Amount.ofInt 0) csm) (he : ale (Amount.ofInt 0) e) :
    ale (eiCppCredit pct ei eim qe qem qs qsm g ce cem cs csm e)
        (amountMul pct
          (amountAdd (amountAdd (amountAdd eim qem) qsm) (amountAdd cem csm))) := by
  rw [eiCppCredit_unfold]
  have h1 : ale (amountAdd (amountMin ei eim) (amountMin qe qem))
                (amountAdd eim qem) :=
    add_mono_both heimP (pos_min hqeP hqemP) min_le_right min_le_right
  have hq : ale (amountExcess (amountMin qs qsm) g) qsm :=
    ale_trans (pos_excess hqsmP hgP)
      (excess_mono_left hqsmP hgP min_le_right)
      (excess_le_left hqsm hg)
  have h2 : ale (amountAdd (amountAdd (amountMin ei eim) (amountMin qe qem))
                           (amountExcess (amountMin qs qsm) g))
                (amountAdd (amountAdd eim qem) qsm) :=
    add_mono_both (pos_add heimP hqemP) (pos_excess (pos_min hqsP hqsmP) hgP) h1 hq
  have hc : ale (amountExcess (amountMin cs csm) e) csm :=
    ale_trans (pos_excess hcsmP heP)
      (excess_mono_left hcsmP heP min_le_right)
      (excess_le_left hcsm he)
  have h3 : ale (amountAdd (amountMin ce cem) (amountExcess (amountMin cs csm) e))
                (amountAdd cem csm) :=
    add_mono_both hcemP (pos_excess (pos_min hcsP hcsmP) heP) min_le_right hc
  have htot : ale
      (amountAdd
        (amountAdd (amountAdd (amountMin ei eim) (amountMin qe qem))
                   (amountExcess (amountMin qs qsm) g))
        (amountAdd (amountMin ce cem) (amountExcess (amountMin cs csm) e)))
      (amountAdd (amountAdd (amountAdd eim qem) qsm) (amountAdd cem csm)) :=
    add_mono_both
      (pos_add (pos_add heimP hqemP) hqsmP)
      (pos_add (pos_min hceP hcemP) (pos_excess (pos_min hcsP hcsmP) heP))
      h2 h3
  exact mul_mono_right hp htot

/-! ## 8. Adoption expense tax credit (`SF-118.01-2`, `adoptionCredit`) -/

private theorem adoptionCredit_unfold (pct exp reimb : Amount) :
    adoptionCredit pct exp reimb =
      amountMul pct (amountMin (Amount.ofInt 15000) (amountExcess exp reimb)) := rfl

theorem adoptionCredit_nonneg {pct exp reimb : Amount}
    (hp : ale (Amount.ofInt 0) pct) :
    ale (Amount.ofInt 0) (adoptionCredit pct exp reimb) := by
  rw [adoptionCredit_unfold]
  exact mul_nonneg hp (min_nonneg (ale_zero_lit (by omega)) excess_nonneg)

theorem adoptionCredit_le_cap {pct exp reimb : Amount}
    (hp : ale (Amount.ofInt 0) pct) :
    ale (adoptionCredit pct exp reimb) (amountMul pct (Amount.ofInt 15000)) := by
  rw [adoptionCredit_unfold]
  exact mul_mono_right hp min_le_left

theorem adoptionCredit_monotone_exp {pct e1 e2 reimb : Amount}
    (he1P : Pos e1) (he2P : Pos e2) (hrP : Pos reimb)
    (hp : ale (Amount.ofInt 0) pct) (h : ale e1 e2) :
    ale (adoptionCredit pct e1 reimb) (adoptionCredit pct e2 reimb) := by
  rw [adoptionCredit_unfold, adoptionCredit_unfold]
  exact mul_mono_right hp
    (min_mono_right (pos_excess he1P hrP) (excess_mono_left he2P hrP h))

theorem adoptionCredit_antitone_reimb {pct exp r1 r2 : Amount}
    (heP : Pos exp) (hr1P : Pos r1) (hr2P : Pos r2)
    (hp : ale (Amount.ofInt 0) pct) (h : ale r1 r2) :
    ale (adoptionCredit pct exp r2) (adoptionCredit pct exp r1) := by
  rw [adoptionCredit_unfold, adoptionCredit_unfold]
  exact mul_mono_right hp
    (min_mono_right (pos_excess heP hr2P) (excess_anti_right heP hr1P h))

theorem adoptionCredit_zero_of_reimb_ge {pct exp reimb : Amount}
    (hpP : Pos pct) (heP : Pos exp) (hrP : Pos reimb)
    (hp : ale (Amount.ofInt 0) pct) (hle : ale exp reimb) :
    ale (adoptionCredit pct exp reimb) (Amount.ofInt 0) ∧
    ale (Amount.ofInt 0) (adoptionCredit pct exp reimb) := by
  rw [adoptionCredit_unfold]
  have hex0 := ale_of_amountEq (excess_eq_zero hle)
  have hmin0 : ale (amountMin (Amount.ofInt 15000) (amountExcess exp reimb)) (Amount.ofInt 0) :=
    ale_trans (pos_excess heP hrP) min_le_right hex0.1
  exact ⟨ale_trans (pos_mul hpP (pos_ofInt 0)) (mul_mono_right hp hmin0) (ale_of_amountEq mul_zero_amountEq).1,
         mul_nonneg hp (min_nonneg (ale_zero_lit (by omega)) excess_nonneg)⟩

/-- `SF-118.01-2` (`Monotone`, M2-030): unconditionally monotone in
    `appropriatePct`. -/
theorem adoptionCredit_monotone_pct (exp reimb : Amount) :
    Monotone (fun pct => adoptionCredit pct exp reimb) := by
  intro x y _ _ hxy
  dsimp only
  rw [adoptionCredit_unfold, adoptionCredit_unfold]
  exact mul_mono_left (min_nonneg (ale_zero_lit (by omega)) excess_nonneg) hxy

/-- `SF-118.01-2` `$15,000` cap saturation: whenever `reimbursements + $15,000 ≤
    adoptionExpenses`, the credit saturates identically at
    `appropriatePct × $15,000`. -/
theorem adoptionCredit_cap_saturation {pct exp reimb : Amount}
    (heP : Pos exp) (hrP : Pos reimb)
    (hge : ale (amountAdd reimb (Amount.ofInt 15000)) exp) :
    amountEq (adoptionCredit pct exp reimb)
             (amountMul pct (Amount.ofInt 15000)) = true := by
  have hadd : ale (amountAdd (Amount.ofInt 15000) reimb) exp :=
    ale_trans (pos_add hrP (pos_ofInt 15000)) add_comm_ale hge
  have hsub : ale (Amount.ofInt 15000) (amountSub exp reimb) :=
    ale_sub_of_add_le hadd
  have h0sub : ale (Amount.ofInt 0) (amountSub exp reimb) :=
    ale_trans_lit 15000 (ale_zero_lit (by omega)) hsub
  have hex_ge : ale (Amount.ofInt 15000) (amountExcess exp reimb) :=
    ale_trans (pos_sub heP hrP) hsub (sub_le_excess h0sub)
  rw [adoptionCredit_unfold, min_eq_left_of_le' ((le_iff _ _).mpr hex_ge)]
  exact amountEq_refl _

/-- `SF-118.01-2` below-cap linear regime: whenever net adoption expenses
    `excess(exp, reimb) ≤ $15,000`, the credit equals
    `appropriatePct × excess(exp, reimb)` with no cap reduction. -/
theorem adoptionCredit_below_cap {pct exp reimb : Amount}
    (hp : ale (Amount.ofInt 0) pct)
    (hle : ale (amountExcess exp reimb) (Amount.ofInt 15000)) :
    amountEq (adoptionCredit pct exp reimb)
             (amountMul pct (amountExcess exp reimb)) = true := by
  rw [adoptionCredit_unfold]
  have h1 : ale (amountMul pct (amountMin (Amount.ofInt 15000) (amountExcess exp reimb)))
                (amountMul pct (amountExcess exp reimb)) :=
    mul_mono_right hp min_le_right
  have h2 : ale (amountMul pct (amountExcess exp reimb))
                (amountMul pct (amountMin (Amount.ofInt 15000) (amountExcess exp reimb))) :=
    mul_mono_right hp (le_min hle (ale_refl _))
  exact amountEq_of_ale h1 h2

/-! ## 9. Home accessibility tax credit (`SF-118.041-3`, `homeAccessibilityCredit`) -/

private theorem homeAccessibilityCredit_unfold (pct exp : Amount) :
    homeAccessibilityCredit pct exp =
      amountMul pct (amountMin (Amount.ofInt 20000) exp) := rfl

theorem homeAccessibilityCredit_nonneg {pct exp : Amount}
    (hp : ale (Amount.ofInt 0) pct) (he : ale (Amount.ofInt 0) exp) :
    ale (Amount.ofInt 0) (homeAccessibilityCredit pct exp) := by
  rw [homeAccessibilityCredit_unfold]
  exact mul_nonneg hp (min_nonneg (ale_zero_lit (by omega)) he)

theorem homeAccessibilityCredit_le_cap {pct exp : Amount}
    (hp : ale (Amount.ofInt 0) pct) :
    ale (homeAccessibilityCredit pct exp) (amountMul pct (Amount.ofInt 20000)) := by
  rw [homeAccessibilityCredit_unfold]
  exact mul_mono_right hp min_le_left

theorem homeAccessibilityCredit_monotone {pct e1 e2 : Amount} (he1P : Pos e1)
    (hp : ale (Amount.ofInt 0) pct) (h : ale e1 e2) :
    ale (homeAccessibilityCredit pct e1) (homeAccessibilityCredit pct e2) := by
  rw [homeAccessibilityCredit_unfold, homeAccessibilityCredit_unfold]
  exact mul_mono_right hp (min_mono_right he1P h)

/-- `SF-118.041-3`: monotone in `appropriatePct` for non-negative qualifying
    expenditures. -/
theorem homeAccessibilityCredit_monotone_pct {exp : Amount}
    (he : ale (Amount.ofInt 0) exp) :
    Monotone (fun pct => homeAccessibilityCredit pct exp) := by
  intro x y _ _ hxy
  dsimp only
  rw [homeAccessibilityCredit_unfold, homeAccessibilityCredit_unfold]
  exact mul_mono_left (min_nonneg (ale_zero_lit (by omega)) he) hxy

/-- `SF-118.041-3` `$20,000` cap saturation: whenever `qualifyingExpenditures ≥
    $20,000`, the credit equals `appropriatePct × $20,000`. -/
theorem homeAccessibilityCredit_cap_saturation {pct exp : Amount}
    (hge : ale (Amount.ofInt 20000) exp) :
    amountEq (homeAccessibilityCredit pct exp)
             (amountMul pct (Amount.ofInt 20000)) = true := by
  rw [homeAccessibilityCredit_unfold, min_eq_left_of_le' ((le_iff _ _).mpr hge)]
  exact amountEq_refl _

/-! ## 10. Spousal & tuition credit transfers (`SF-118.8`, `SF-118.81`, `SF-118.9`) -/

private theorem spousalTransferCredit_unfold (tt esc tb st tac : Amount) :
    spousalTransferCredit tt esc tb st tac =
      amountExcess (amountAdd tt esc) (amountExcess tb (amountMin st tac)) := rfl

theorem spousalTransferCredit_nonneg (tt esc tb st tac : Amount) :
    ale (Amount.ofInt 0) (spousalTransferCredit tt esc tb st tac) := by
  rw [spousalTransferCredit_unfold]
  exact excess_nonneg

theorem spousalTransferCredit_le_sum {tt esc tb st tac : Amount} (httP : Pos tt)
    (htt : ale (Amount.ofInt 0) tt) (hesc : ale (Amount.ofInt 0) esc) :
    ale (spousalTransferCredit tt esc tb st tac) (amountAdd tt esc) := by
  rw [spousalTransferCredit_unfold]
  exact excess_le_left_of_nonneg (add_nonneg httP htt hesc) excess_nonneg

/-- `SF-118.8` (`Monotone`, M2-033): monotone in `tuitionTransferred`. -/
theorem spousalTransferCredit_monotone_tt {esc tb st tac : Amount}
    (hescP : Pos esc) (htbP : Pos tb) (hstP : Pos st) (htacP : Pos tac) :
    Monotone (fun tt => spousalTransferCredit tt esc tb st tac) := by
  intro x y _ hy hxy
  dsimp only
  rw [spousalTransferCredit_unfold, spousalTransferCredit_unfold]
  exact excess_mono_left (pos_add hy hescP) (pos_excess htbP (pos_min hstP htacP))
    (add_mono_left hxy)

/-- `SF-118.8` (`Monotone`, M2-034): monotone in `eligibleSpouseCredits`. -/
theorem spousalTransferCredit_monotone_esc {tt tb st tac : Amount}
    (httP : Pos tt) (htbP : Pos tb) (hstP : Pos st) (htacP : Pos tac) :
    Monotone (fun esc => spousalTransferCredit tt esc tb st tac) := by
  intro x y _ hy hxy
  dsimp only
  rw [spousalTransferCredit_unfold, spousalTransferCredit_unfold]
  exact excess_mono_left (pos_add httP hy) (pos_excess htbP (pos_min hstP htacP))
    (add_mono_right hxy)

/-- `SF-118.8` (`Antitone`, M2-035): antitone in `spouseTaxBase`. -/
theorem spousalTransferCredit_antitone_tb {tt esc st tac : Amount}
    (httP : Pos tt) (hescP : Pos esc) (hstP : Pos st) (htacP : Pos tac) :
    Antitone (fun tb => spousalTransferCredit tt esc tb st tac) := by
  intro x y hx hy hxy
  dsimp only
  rw [spousalTransferCredit_unfold, spousalTransferCredit_unfold]
  have hminP : Pos (amountMin st tac) := pos_min hstP htacP
  exact excess_anti_right (pos_add httP hescP) (pos_excess hx hminP)
    (excess_mono_left hy hminP hxy)

/-- `SF-118.8` (`ClawbackBound` rate 1, M2-036): increasing `spouseTaxBase` by
    `Δ ≥ 0` reduces the spousal transfer credit by at most `1 × Δ` via
    Machinery M1 (`excess_lipschitz_right` + `excess_lipschitz_left`). -/
theorem spousalTransferCredit_clawback_tb {tt esc st tac : Amount}
    (httP : Pos tt) (hescP : Pos esc) (hstP : Pos st) (htacP : Pos tac) :
    ClawbackBound (fun tb => spousalTransferCredit tt esc tb st tac) (Amount.ofInt 1) := by
  intro x y hx hy hxy
  dsimp only
  rw [spousalTransferCredit_unfold, spousalTransferCredit_unfold]
  have hminP : Pos (amountMin st tac) := pos_min hstP htacP
  have h1 : ale
      (amountSub (amountExcess (amountAdd tt esc) (amountExcess x (amountMin st tac)))
                 (amountExcess (amountAdd tt esc) (amountExcess y (amountMin st tac))))
      (amountSub (amountExcess y (amountMin st tac))
                 (amountExcess x (amountMin st tac))) :=
    excess_lipschitz_right (pos_add httP hescP) (pos_excess hx hminP)
      (excess_mono_left hy hminP hxy)
  have h2 : ale
      (amountSub (amountExcess y (amountMin st tac))
                 (amountExcess x (amountMin st tac)))
      (amountSub y x) :=
    excess_lipschitz_left hy hminP hxy
  have h3 : ale (amountSub y x) (amountMul (Amount.ofInt 1) (amountSub y x)) :=
    (ale_of_amountEq mul_one_left_eq).2
  exact ale_trans (pos_sub hy hx)
    (ale_trans (pos_sub (pos_excess hy hminP) (pos_excess hx hminP)) h1 h2)
    h3

/-- `SF-118.8` (`Monotone`, M2-037): monotone in `spouseTuition`. -/
theorem spousalTransferCredit_monotone_st {tt esc tb tac : Amount}
    (httP : Pos tt) (hescP : Pos esc) (htbP : Pos tb) (htacP : Pos tac) :
    Monotone (fun st => spousalTransferCredit tt esc tb st tac) := by
  intro x y hx hy hxy
  dsimp only
  rw [spousalTransferCredit_unfold, spousalTransferCredit_unfold]
  exact excess_anti_right (pos_add httP hescP) (pos_excess htbP (pos_min hy htacP))
    (excess_anti_right htbP (pos_min hx htacP) (min_mono_left hx hxy))

/-- `SF-118.8` (`Monotone`, M2-038): monotone in `taxAfterSpecifiedCredits`. -/
theorem spousalTransferCredit_monotone_tac {tt esc tb st : Amount}
    (httP : Pos tt) (hescP : Pos esc) (htbP : Pos tb) (hstP : Pos st) :
    Monotone (fun tac => spousalTransferCredit tt esc tb st tac) := by
  intro x y hx hy hxy
  dsimp only
  rw [spousalTransferCredit_unfold, spousalTransferCredit_unfold]
  exact excess_anti_right (pos_add httP hescP) (pos_excess htbP (pos_min hstP hy))
    (excess_anti_right htbP (pos_min hstP hx) (min_mono_right hx hxy))

private theorem tuitionTransferredAmount_unfold (pct tc tac des : Amount) :
    tuitionTransferredAmount pct tc tac des =
      amountMin (amountExcess (amountMin tc (amountMul pct (Amount.ofInt 5000))) tac) des := rfl

theorem tuitionTransferredAmount_le_designated (pct tc tac des : Amount) :
    ale (tuitionTransferredAmount pct tc tac des) des := by
  rw [tuitionTransferredAmount_unfold]
  exact min_le_right

theorem tuitionTransferredAmount_le_cap {pct tc tac des : Amount}
    (hpP : Pos pct) (htcP : Pos tc) (htacP : Pos tac)
    (hp : ale (Amount.ofInt 0) pct)
    (htc : ale (Amount.ofInt 0) tc)
    (htac : ale (Amount.ofInt 0) tac) :
    ale (tuitionTransferredAmount pct tc tac des) (amountMul pct (Amount.ofInt 5000)) := by
  rw [tuitionTransferredAmount_unfold]
  have hminP : Pos (amountMin tc (amountMul pct (Amount.ofInt 5000))) :=
    pos_min htcP (pos_mul hpP (pos_ofInt 5000))
  have hmin_nn : ale (Amount.ofInt 0) (amountMin tc (amountMul pct (Amount.ofInt 5000))) :=
    min_nonneg htc (mul_nonneg hp (ale_zero_lit (by omega)))
  have h1 : ale (amountMin (amountExcess (amountMin tc (amountMul pct (Amount.ofInt 5000))) tac) des)
                (amountExcess (amountMin tc (amountMul pct (Amount.ofInt 5000))) tac) := min_le_left
  have h2 : ale (amountExcess (amountMin tc (amountMul pct (Amount.ofInt 5000))) tac)
                (amountMin tc (amountMul pct (Amount.ofInt 5000))) :=
    excess_le_left_of_nonneg hmin_nn htac
  have h3 : ale (amountMin tc (amountMul pct (Amount.ofInt 5000)))
                (amountMul pct (Amount.ofInt 5000)) := min_le_right
  exact ale_trans hminP (ale_trans (pos_excess hminP htacP) h1 h2) h3

/-- `SF-118.81` (`Floor`, M2-039): non-negative whenever `designatedAmount ≥ 0`
    (independently of the other inputs). -/
theorem tuitionTransferredAmount_nonneg {pct tc tac des : Amount}
    (hdes : ale (Amount.ofInt 0) des) :
    ale (Amount.ofInt 0) (tuitionTransferredAmount pct tc tac des) := by
  rw [tuitionTransferredAmount_unfold]
  exact min_nonneg excess_nonneg hdes

/-- `SF-118.81` (`Monotone`, M2-041): monotone in `tuitionCredit`. -/
theorem tuitionTransferredAmount_monotone_tc {pct tac des : Amount}
    (hpP : Pos pct) (htacP : Pos tac) :
    Monotone (fun tc => tuitionTransferredAmount pct tc tac des) := by
  intro x y hx hy hxy
  dsimp only
  rw [tuitionTransferredAmount_unfold, tuitionTransferredAmount_unfold]
  exact min_mono_left
    (pos_excess (pos_min hx (pos_mul hpP (pos_ofInt 5000))) htacP)
    (excess_mono_left (pos_min hy (pos_mul hpP (pos_ofInt 5000))) htacP
      (min_mono_left hx hxy))

/-- `SF-118.81` (`Monotone`, M2-042): monotone in `appropriatePct`. -/
theorem tuitionTransferredAmount_monotone_pct {tc tac des : Amount}
    (htcP : Pos tc) (htacP : Pos tac) :
    Monotone (fun pct => tuitionTransferredAmount pct tc tac des) := by
  intro x y hx hy hxy
  dsimp only
  rw [tuitionTransferredAmount_unfold, tuitionTransferredAmount_unfold]
  exact min_mono_left
    (pos_excess (pos_min htcP (pos_mul hx (pos_ofInt 5000))) htacP)
    (excess_mono_left (pos_min htcP (pos_mul hy (pos_ofInt 5000))) htacP
      (min_mono_right (pos_mul hx (pos_ofInt 5000))
        (mul_mono_left (ale_zero_lit (by omega)) hxy)))

/-- `SF-118.81` (`Antitone`, M2-043): antitone in `taxAfterSpecifiedCredits`. -/
theorem tuitionTransferredAmount_antitone_tac {pct tc des : Amount}
    (hpP : Pos pct) (htcP : Pos tc) :
    Antitone (fun tac => tuitionTransferredAmount pct tc tac des) := by
  intro x y hx hy hxy
  dsimp only
  rw [tuitionTransferredAmount_unfold, tuitionTransferredAmount_unfold]
  have hminP : Pos (amountMin tc (amountMul pct (Amount.ofInt 5000))) :=
    pos_min htcP (pos_mul hpP (pos_ofInt 5000))
  exact min_mono_left (pos_excess hminP hy)
    (excess_anti_right hminP hx hxy)

/-- `SF-118.81` (`Monotone`, M2-044): unconditionally monotone in
    `designatedAmount`. -/
theorem tuitionTransferredAmount_monotone_des (pct tc tac : Amount) :
    Monotone (tuitionTransferredAmount pct tc tac) := by
  intro x y hx _ hxy
  rw [tuitionTransferredAmount_unfold, tuitionTransferredAmount_unfold]
  exact min_mono_right hx hxy

/-- `SF-118.81`: never exceeds the student's own `tuitionCredit` on
    non-negative inputs. -/
theorem tuitionTransferredAmount_le_tuitionCredit {pct tc tac des : Amount}
    (hpP : Pos pct) (htcP : Pos tc) (htacP : Pos tac)
    (hp : ale (Amount.ofInt 0) pct) (htc : ale (Amount.ofInt 0) tc)
    (htac : ale (Amount.ofInt 0) tac) :
    ale (tuitionTransferredAmount pct tc tac des) tc := by
  rw [tuitionTransferredAmount_unfold]
  have hminP : Pos (amountMin tc (amountMul pct (Amount.ofInt 5000))) :=
    pos_min htcP (pos_mul hpP (pos_ofInt 5000))
  have hmin_nn : ale (Amount.ofInt 0) (amountMin tc (amountMul pct (Amount.ofInt 5000))) :=
    min_nonneg htc (mul_nonneg hp (ale_zero_lit (by omega)))
  exact ale_trans hminP
    (ale_trans (pos_excess hminP htacP) min_le_left
      (excess_le_left hmin_nn htac))
    min_le_left

/-- `SF-118.81` zero plateau: when the student's `taxAfterSpecifiedCredits`
    already absorbs the full `appropriatePct × $5,000` tuition cap (and
    `designatedAmount ≥ 0`), no tuition credit is transferable. -/
theorem tuitionTransferredAmount_zero_of_tac_ge_cap {pct tc tac des : Amount}
    (hpP : Pos pct) (htcP : Pos tc) (htacP : Pos tac)
    (hdes : ale (Amount.ofInt 0) des)
    (hge : ale (amountMul pct (Amount.ofInt 5000)) tac) :
    amountEq (tuitionTransferredAmount pct tc tac des) (Amount.ofInt 0) = true := by
  rw [tuitionTransferredAmount_unfold]
  have hminP : Pos (amountMin tc (amountMul pct (Amount.ofInt 5000))) :=
    pos_min htcP (pos_mul hpP (pos_ofInt 5000))
  have hle : ale (amountMin tc (amountMul pct (Amount.ofInt 5000))) tac :=
    ale_trans (pos_mul hpP (pos_ofInt 5000)) min_le_right hge
  have hex0 := ale_of_amountEq (excess_eq_zero hle)
  have hup : ale (amountMin (amountExcess (amountMin tc (amountMul pct (Amount.ofInt 5000))) tac) des)
                 (Amount.ofInt 0) :=
    ale_trans (pos_excess hminP htacP) min_le_left hex0.1
  exact amountEq_of_ale hup (min_nonneg excess_nonneg hdes)

/-- `SF-118.9` (`Floor`, M2-045): parent/grandparent transferred tuition credit
    is non-negative when `tuitionTransferred ≥ 0`. -/
theorem parentTuitionTransferCredit_nonneg {tt : Amount}
    (htt : ale (Amount.ofInt 0) tt) :
    ale (Amount.ofInt 0) (parentTuitionTransferCredit tt) := htt

/-- `SF-118.9` (`Monotone`, M2-046): monotone in `tuitionTransferred`. -/
theorem parentTuitionTransferCredit_monotone :
    Monotone parentTuitionTransferCredit := by
  intro _ _ _ _ hxy; exact hxy

/-! ## 11. Death benefit & s. 257 floor (`SF-248-DEATH-BENEFIT`, `SF-257`) -/

private theorem deathBenefitSpouse_unfold (rec prior : Amount) :
    deathBenefitSpouse rec prior =
      amountExcess rec (amountMin rec (amountExcess (Amount.ofInt 10000) prior)) := rfl

theorem deathBenefitSpouse_nonneg (rec prior : Amount) :
    ale (Amount.ofInt 0) (deathBenefitSpouse rec prior) := by
  rw [deathBenefitSpouse_unfold]
  exact excess_nonneg

theorem deathBenefitSpouse_le_received {rec prior : Amount}
    (hr : ale (Amount.ofInt 0) rec) :
    ale (deathBenefitSpouse rec prior) rec := by
  rw [deathBenefitSpouse_unfold]
  exact excess_le_left_of_nonneg hr (min_nonneg hr excess_nonneg)

/-- `SF-248-DEATH-BENEFIT` exact simplification: `excess(rec, min(rec,
    excess($10,000, prior)))` equals `excess(rec, excess($10,000, prior))` over
    all inputs. -/
theorem deathBenefitSpouse_eq_excess {rec prior : Amount} :
    amountEq (deathBenefitSpouse rec prior)
             (amountExcess rec (amountExcess (Amount.ofInt 10000) prior)) = true := by
  rw [deathBenefitSpouse_unfold]
  let E := amountExcess (Amount.ofInt 10000) prior
  by_cases h : amountLe rec E = true
  · rw [min_eq_left_of_le' h]
    have h1 := ale_of_amountEq (excess_eq_zero (ale_refl rec))
    have h2 := ale_of_amountEq (excess_eq_zero ((le_iff rec E).mp h))
    exact amountEq_of_ale (ale_trans_lit 0 h1.1 h2.2) (ale_trans_lit 0 h2.1 h1.2)
  · rw [min_eq_right_of_not_le' h]
    exact amountEq_refl _

/-- `SF-248-DEATH-BENEFIT` (`Monotone`, M2-002): unconditionally monotone in
    `priorDeathBenefitsReceived` (greater prior usage leaves less `$10,000`
    exemption remaining). -/
theorem deathBenefitSpouse_monotone_prior {rec : Amount} (hrP : Pos rec) :
    Monotone (deathBenefitSpouse rec) := by
  intro x y hx hy hxy
  rw [deathBenefitSpouse_unfold, deathBenefitSpouse_unfold]
  have h1 : ale (amountExcess (Amount.ofInt 10000) y) (amountExcess (Amount.ofInt 10000) x) :=
    excess_anti_right (pos_ofInt 10000) hx hxy
  have h2 : ale (amountMin rec (amountExcess (Amount.ofInt 10000) y))
                (amountMin rec (amountExcess (Amount.ofInt 10000) x)) :=
    min_mono_right (pos_excess (pos_ofInt 10000) hy) h1
  exact excess_anti_right hrP (pos_min hrP (pos_excess (pos_ofInt 10000) hy)) h2

/-- `SF-248-DEATH-BENEFIT`: unconditionally monotone in `deathBenefitReceived`. -/
theorem deathBenefitSpouse_monotone_received {prior : Amount} (hpP : Pos prior) :
    Monotone (fun rec => deathBenefitSpouse rec prior) := by
  intro x y hx hy hxy
  dsimp only
  have he1 := ale_of_amountEq (deathBenefitSpouse_eq_excess (rec := x) (prior := prior))
  have he2 := ale_of_amountEq (deathBenefitSpouse_eq_excess (rec := y) (prior := prior))
  have hE : Pos (amountExcess (Amount.ofInt 10000) prior) := pos_excess (pos_ofInt 10000) hpP
  have hmono : ale (amountExcess x (amountExcess (Amount.ofInt 10000) prior))
                   (amountExcess y (amountExcess (Amount.ofInt 10000) prior)) :=
    excess_mono_left hy hE hxy
  exact ale_trans (pos_excess hy hE) (ale_trans (pos_excess hx hE) he1.1 hmono) he2.2

/-- `SF-248-DEATH-BENEFIT` `$10,000` zero-tax exemption plateau: whenever
    `deathBenefitReceived + priorDeathBenefitsReceived ≤ $10,000`, the taxable
    death benefit is identically zero. -/
theorem deathBenefitSpouse_zero_plateau {rec prior : Amount}
    (hrP : Pos rec) (hpP : Pos prior)
    (hle : ale (amountAdd rec prior) (Amount.ofInt 10000)) :
    amountEq (deathBenefitSpouse rec prior) (Amount.ofInt 0) = true := by
  have hsub : ale rec (amountSub (Amount.ofInt 10000) prior) :=
    ale_sub_of_add_le hle
  have hrec_le_E : ale rec (amountExcess (Amount.ofInt 10000) prior) := by
    by_cases h0 : amountLe (Amount.ofInt 0) (amountSub (Amount.ofInt 10000) prior) = true
    · rw [amountExcess, max_eq_right_of_le h0]; exact hsub
    · rw [amountExcess, max_eq_left_of_not_le h0]
      have h0' : ¬ ale (Amount.ofInt 0) (amountSub (Amount.ofInt 10000) prior) :=
        fun hh => h0 ((le_iff _ _).mpr hh)
      exact ale_trans (pos_sub (pos_ofInt 10000) hpP) hsub (Int.le_of_lt (lt_of_not_ale h0'))
  have heq := ale_of_amountEq (deathBenefitSpouse_eq_excess (rec := rec) (prior := prior))
  have hex0 := ale_of_amountEq (excess_eq_zero hrec_le_E)
  have hE : Pos (amountExcess (Amount.ofInt 10000) prior) := pos_excess (pos_ofInt 10000) hpP
  exact amountEq_of_ale
    (ale_trans (pos_excess hrP hE) heq.1 hex0.1)
    (deathBenefitSpouse_nonneg rec prior)

/-- `SF-248-DEATH-BENEFIT` exhausted-exemption full inclusion: once prior
    tax-free death benefits reach `$10,000`, every non-negative death benefit
    received in the year is included in full. -/
theorem deathBenefitSpouse_eq_received_of_prior_ge_10000 {rec prior : Amount}
    (hrP : Pos rec) (hpP : Pos prior)
    (hr : ale (Amount.ofInt 0) rec) (hge : ale (Amount.ofInt 10000) prior) :
    amountEq (deathBenefitSpouse rec prior) rec = true := by
  have heq := ale_of_amountEq (deathBenefitSpouse_eq_excess (rec := rec) (prior := prior))
  have hE0 := ale_of_amountEq (excess_eq_zero hge)
  have hE : Pos (amountExcess (Amount.ofInt 10000) prior) := pos_excess (pos_ofInt 10000) hpP
  have h1 : ale (amountExcess rec (amountExcess (Amount.ofInt 10000) prior))
                (amountExcess rec (Amount.ofInt 0)) :=
    excess_anti_right hrP (pos_ofInt 0) hE0.2
  have h2 : ale (amountExcess rec (Amount.ofInt 0))
                (amountExcess rec (amountExcess (Amount.ofInt 10000) prior)) :=
    excess_anti_right hrP hE hE0.1
  have hz := excess_zero_right_eq hr
  have hmidP : Pos (amountExcess rec (Amount.ofInt 0)) := pos_excess hrP (pos_ofInt 0)
  have hup : ale (deathBenefitSpouse rec prior) rec :=
    ale_trans (pos_excess hrP hE) heq.1 (ale_trans hmidP h1 hz.1)
  have hlo : ale rec (deathBenefitSpouse rec prior) :=
    ale_trans (pos_excess hrP hE) (ale_trans hmidP hz.2 h2) heq.2
  exact amountEq_of_ale hup hlo

private theorem algebraicFloor_unfold (x : Amount) :
    algebraicFloor x = amountMax (Amount.ofInt 0) x := rfl

theorem algebraicFloor_nonneg (x : Amount) :
    ale (Amount.ofInt 0) (algebraicFloor x) := by
  rw [algebraicFloor_unfold]
  unfold amountMax
  split
  · rename_i h
    exact (le_iff (a := Amount.ofInt 0) (b := x)).mp h
  · exact ale_refl _

theorem algebraicFloor_ge_input (x : Amount) :
    ale x (algebraicFloor x) := by
  rw [algebraicFloor_unfold]
  unfold amountMax
  split
  · exact ale_refl _
  · rename_i h
    have hnot : ¬ (Amount.ofInt 0).num * (x.den : Int) ≤ x.num * ((Amount.ofInt 0).den : Int) := by
      intro hle
      exact h ((le_iff (a := Amount.ofInt 0) (b := x)).mpr hle)
    show x.num * ((Amount.ofInt 0).den : Int) ≤ (Amount.ofInt 0).num * (x.den : Int)
    omega

/-- `SF-257` (`Monotone`, M2-004): unconditionally monotone in
    `algebraicResult`. -/
theorem algebraicFloor_monotone : Monotone algebraicFloor := by
  intro _ _ _ hy hxy
  rw [algebraicFloor_unfold, algebraicFloor_unfold]
  exact max_mono_right hy hxy

/-- `SF-257`: any non-positive algebraic formula result is floored to zero. -/
theorem algebraicFloor_zero_of_nonpos {x : Amount}
    (hle : ale x (Amount.ofInt 0)) :
    amountEq (algebraicFloor x) (Amount.ofInt 0) = true := by
  rw [algebraicFloor_unfold]
  exact amountEq_of_ale (max_le (ale_refl _) hle) (algebraicFloor_nonneg x)

/-- `SF-257`: any non-negative algebraic formula result passes through
    unchanged. -/
theorem algebraicFloor_eq_of_nonneg {x : Amount}
    (hge : ale (Amount.ofInt 0) x) :
    algebraicFloor x = x := by
  rw [algebraicFloor_unfold, max_eq_right_of_le ((le_iff _ _).mpr hge)]

/-! ## 12. Variable isolation (`UsesOnly`, M2-047)

Covers all 6 pairwise variable-disjoint groups reported by Machinery M2
(`M2-047`): death benefit (`SF-248-DEATH-BENEFIT`), s. 257 floor (`SF-257`),
pension-splitting cap (`SF-60.03-1-SPA`), split inclusion/deduction
(`SF-56-1-A2`, `SF-60-C`), pre-rate spousal/dependant caregiver components
(`SF-118-1-A-CARE`, `SF-118-1-B-CARE`), and the rate/credit cluster
(`SF-60.03-1-EPI`, `SF-118.7`, `SF-118.8`, `SF-118.81`). -/

theorem usesOnly_SF_248_DEATH_BENEFIT :
    UsesOnly (ruleFormula rule_SF_248_DEATH_BENEFIT)
      ["deathBenefitReceived", "priorDeathBenefitsReceived"] := rfl

theorem usesOnly_SF_257 :
    UsesOnly (ruleFormula rule_SF_257) ["algebraicResult"] := rfl

theorem usesOnly_SF_60_03_1_EPI :
    UsesOnly (ruleFormula rule_SF_60_03_1_EPI)
      ["s118Epi", "rcaLifeAnnuityIfAttained65", "dbLimit", "vetBenefits"] := rfl

theorem usesOnly_SF_60_03_1_SPA :
    UsesOnly (ruleFormula rule_SF_60_03_1_SPA)
      ["electedAmount", "s6003Epi", "monthFraction"] := rfl

theorem usesOnly_SF_56_1_A2 :
    UsesOnly (ruleFormula rule_SF_56_1_A2) ["splitPensionAmount"] := rfl

theorem usesOnly_SF_60_C :
    UsesOnly (ruleFormula rule_SF_60_C) ["splitPensionAmount"] := rfl

theorem usesOnly_SF_118_1_A_CARE :
    UsesOnly (ruleFormula rule_SF_118_1_A_CARE)
      ["infirmSupplementC", "bpa", "spouseIncome"] := rfl

theorem usesOnly_SF_118_1_B_CARE :
    UsesOnly (ruleFormula rule_SF_118_1_B_CARE)
      ["infirmSupplementD", "bpa", "dependantIncome"] := rfl

theorem usesOnly_SF_118_7 :
    UsesOnly (ruleFormula rule_SF_118_7)
      ["appropriatePct", "eiPremiums", "eiMaxPremiums", "qpipEmployee", "qpipEmpMax",
       "qpipSelfEmp", "qpipSelfMax", "s60gDeduct", "cppEmployee", "cppEmpMax",
       "cppSelfEmp", "cppSelfMax", "s60eDeduct"] := rfl

theorem usesOnly_SF_118_8 :
    UsesOnly (ruleFormula rule_SF_118_8)
      ["tuitionTransferred", "eligibleSpouseCredits", "spouseTaxBase",
       "spouseTuition", "taxAfterSpecifiedCredits"] := rfl

theorem usesOnly_SF_118_81 :
    UsesOnly (ruleFormula rule_SF_118_81)
      ["tuitionCredit", "appropriatePct", "taxAfterSpecifiedCredits",
       "designatedAmount"] := rfl

end CaLaw.Rules.SeniorsFamiliesProperties
