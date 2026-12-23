import CaLaw.Rules.CppAdminReview
import CaLaw.Rules.Properties

/-!
# CaLaw.Rules.CppAdminReviewProperties: CPP triennial review and
insufficient-rate fallback formulas, properties proved over the full
input range

Full-range constructive Lean 4 kernel proofs over the 9 typed formulas
in `CaLaw.Rules.CppAdminReview` (Canada Pension Plan, C-8, block
`cpp-admin-review`: ss. 113.1(11.07), (11.08), (11.09)(a)-(c), (11.1),
and (11.11)(a)-(c)), using `CaLaw.Rules.Properties`.
-/

namespace CaLaw.Rules.CppAdminReviewProperties

open CaLaw.Rules
open CaLaw.Rules.CppAdminReview

private theorem half_nonneg : ale (Amount.ofInt 0) ⟨1, 2⟩ := (le_iff _ _).mp (by decide)
private theorem third_nonneg : ale (Amount.ofInt 0) ⟨1, 3⟩ := (le_iff _ _).mp (by decide)
private theorem sixth_nonneg : ale (Amount.ofInt 0) ⟨1, 6⟩ := (le_iff _ _).mp (by decide)

/-! ## 1. Case 1 (`CPP-113.1-11.07`): A + C -/

private theorem rateCase1_unfold (a c : Amount) :
    rateCase1 a c = amountAdd a c := rfl

theorem rateCase1_mono_a {a1 a2 c : Amount} (h : ale a1 a2) :
    ale (rateCase1 a1 c) (rateCase1 a2 c) := by
  rw [rateCase1_unfold, rateCase1_unfold]
  exact add_mono_left h

theorem rateCase1_mono_c {a c1 c2 : Amount} (h : ale c1 c2) :
    ale (rateCase1 a c1) (rateCase1 a c2) := by
  rw [rateCase1_unfold, rateCase1_unfold]
  exact add_mono_right h

/-! ## 2. Case 2 (`CPP-113.1-11.08`): 4.95% + 1/2(A - 4.95%) + C -/

private theorem rateCase2_unfold (a c : Amount) :
    rateCase2 a c = amountAdd (amountAdd ⟨495, 10000⟩ (amountMul ⟨1, 2⟩ (amountSub a ⟨495, 10000⟩))) c := rfl

theorem rateCase2_mono_a {a1 a2 c : Amount} (h : ale a1 a2) :
    ale (rateCase2 a1 c) (rateCase2 a2 c) := by
  rw [rateCase2_unfold, rateCase2_unfold]
  exact add_mono_left (add_mono_right (mul_mono_right half_nonneg (sub_mono_left h)))

theorem rateCase2_mono_c {a c1 c2 : Amount} (h : ale c1 c2) :
    ale (rateCase2 a c1) (rateCase2 a c2) := by
  rw [rateCase2_unfold, rateCase2_unfold]
  exact add_mono_right h

/-! ## 3. Case 3 (`CPP-113.1-11.09(a)-(c)`): 1/6, 1/3, 1/2 phase-in above 4.95% -/

private theorem rateCase3Y1_unfold (a c : Amount) :
    rateCase3Y1 a c = amountAdd (amountAdd ⟨495, 10000⟩ (amountMul ⟨1, 6⟩ (amountSub a ⟨495, 10000⟩))) c := rfl

private theorem rateCase3Y2_unfold (a c : Amount) :
    rateCase3Y2 a c = amountAdd (amountAdd ⟨495, 10000⟩ (amountMul ⟨1, 3⟩ (amountSub a ⟨495, 10000⟩))) c := rfl

private theorem rateCase3Y3_unfold (a c : Amount) :
    rateCase3Y3 a c = amountAdd (amountAdd ⟨495, 10000⟩ (amountMul ⟨1, 2⟩ (amountSub a ⟨495, 10000⟩))) c := rfl

theorem rateCase3Y1_mono_a {a1 a2 c : Amount} (h : ale a1 a2) :
    ale (rateCase3Y1 a1 c) (rateCase3Y1 a2 c) := by
  rw [rateCase3Y1_unfold, rateCase3Y1_unfold]
  exact add_mono_left (add_mono_right (mul_mono_right sixth_nonneg (sub_mono_left h)))

theorem rateCase3Y2_mono_a {a1 a2 c : Amount} (h : ale a1 a2) :
    ale (rateCase3Y2 a1 c) (rateCase3Y2 a2 c) := by
  rw [rateCase3Y2_unfold, rateCase3Y2_unfold]
  exact add_mono_left (add_mono_right (mul_mono_right third_nonneg (sub_mono_left h)))

theorem rateCase3Y3_mono_a {a1 a2 c : Amount} (h : ale a1 a2) :
    ale (rateCase3Y3 a1 c) (rateCase3Y3 a2 c) := by
  rw [rateCase3Y3_unfold, rateCase3Y3_unfold]
  exact add_mono_left (add_mono_right (mul_mono_right half_nonneg (sub_mono_left h)))

/-! ## 4. Case 4 (`CPP-113.1-11.1`): D + 1/2(A - D) + C -/

private theorem rateCase4_unfold (a c d : Amount) :
    rateCase4 a c d = amountAdd (amountAdd d (amountMul ⟨1, 2⟩ (amountSub a d))) c := rfl

theorem rateCase4_mono_a {a1 a2 c d : Amount} (h : ale a1 a2) :
    ale (rateCase4 a1 c d) (rateCase4 a2 c d) := by
  rw [rateCase4_unfold, rateCase4_unfold]
  exact add_mono_left (add_mono_right (mul_mono_right half_nonneg (sub_mono_left h)))

theorem rateCase4_mono_c {a c1 c2 d : Amount} (h : ale c1 c2) :
    ale (rateCase4 a c1 d) (rateCase4 a c2 d) := by
  rw [rateCase4_unfold, rateCase4_unfold]
  exact add_mono_right h

/-! ## 5. Case 5 (`CPP-113.1-11.11(a)-(c)`): 1/6, 1/3, 1/2 phase-in above D -/

private theorem rateCase5Y1_unfold (a c d : Amount) :
    rateCase5Y1 a c d = amountAdd (amountAdd d (amountMul ⟨1, 6⟩ (amountSub a d))) c := rfl

private theorem rateCase5Y2_unfold (a c d : Amount) :
    rateCase5Y2 a c d = amountAdd (amountAdd d (amountMul ⟨1, 3⟩ (amountSub a d))) c := rfl

private theorem rateCase5Y3_unfold (a c d : Amount) :
    rateCase5Y3 a c d = amountAdd (amountAdd d (amountMul ⟨1, 2⟩ (amountSub a d))) c := rfl

theorem rateCase5Y1_mono_a {a1 a2 c d : Amount} (h : ale a1 a2) :
    ale (rateCase5Y1 a1 c d) (rateCase5Y1 a2 c d) := by
  rw [rateCase5Y1_unfold, rateCase5Y1_unfold]
  exact add_mono_left (add_mono_right (mul_mono_right sixth_nonneg (sub_mono_left h)))

theorem rateCase5Y2_mono_a {a1 a2 c d : Amount} (h : ale a1 a2) :
    ale (rateCase5Y2 a1 c d) (rateCase5Y2 a2 c d) := by
  rw [rateCase5Y2_unfold, rateCase5Y2_unfold]
  exact add_mono_left (add_mono_right (mul_mono_right third_nonneg (sub_mono_left h)))

theorem rateCase5Y3_mono_a {a1 a2 c d : Amount} (h : ale a1 a2) :
    ale (rateCase5Y3 a1 c d) (rateCase5Y3 a2 c d) := by
  rw [rateCase5Y3_unfold, rateCase5Y3_unfold]
  exact add_mono_left (add_mono_right (mul_mono_right half_nonneg (sub_mono_left h)))

end CaLaw.Rules.CppAdminReviewProperties
