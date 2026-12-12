import CaLaw.Rules.GstHstCredit
import CaLaw.Rules.Properties

/-!
# CaLaw.Rules.GstHstCreditProperties: GST/HST credit properties,
proved over the full input range

Full-range constructive properties of the typed formulas in
`CaLaw.Rules.GstHstCredit` (Income Tax Act, I-3.3, s. 122.5),
proved for all genuine quantities (`Pos`, positive denominators)
using `CaLaw.Rules.Properties` (including Machinery M1
`clawback_phaseout`), checked in the Lean 4 kernel with no
placeholders or unverified tactics.

The claims proved here:

1. **Non-negativity (`Floor`):** The quarterly GST/HST credit under
   s. 122.5(3) (single, couple, and single-parent branches) and the
   2026-2031 top-up under s. 122.5(3.005) (single branch) are never
   negative for any inputs (`pay3Single_floor`, `pay3Couple_floor`,
   `pay3Parent_floor`, `pay3005Single_floor`). Shared custody
   (`s. 122.5(3.01)`) and adjusted income (`s. 122.5(1)`) are
   non-negative on non-negative inputs (`shared301_floor`,
   `adjustedIncome_floor`).
2. **Phase-in and dependant monotonicity (`Monotone`):** Raising
   individual income `inc` never reduces the single quarterly
   payment (`pay3Single_mono_inc`, `pay3005Single_mono_inc`).
   Raising dependant count `n` never reduces the couple payment
   (`pay3Couple_mono_n`). Shared custody and adjusted income are
   monotone in each argument (`shared301_mono_left`,
   `shared301_mono_right`, `adjustedIncome_mono_left`,
   `adjustedIncome_mono_right`).
3. **Phase-out antitonicity (`Antitone`):** Raising adjusted income
   `adj` never increases the quarterly payment in any of the four
   branches (`pay3Single_antitone_adj`, `pay3Couple_antitone_adj`,
   `pay3Parent_antitone_adj`, `pay3005Single_antitone_adj`).
4. **Printed maximum quarterly bounds:** The s. 122.5(3) single
   payment never exceeds `$81.25` (`325/4`) and the s. 122.5(3.005)
   single payment never exceeds `$169.75` (`679/4`) at the printed
   unindexed statutory amounts (`pay3Single_le_max`,
   `pay3005Single_le_max`).
5. **Exact 1.25% quarterly (5% annual) clawback bound via M1
   (`ClawbackBound`):** Increasing adjusted income `adj` by `Δ ≥ 0`
   reduces the quarterly payment by at most `(5/400) * Δ = 1.25% * Δ`
   across all four branches — no cliff anywhere in the phase-out
   (`pay3Single_clawback`, `pay3Couple_clawback`,
   `pay3Parent_clawback`, `pay3005Single_clawback`).
6. **Shared custody midpoint bounds (`s. 122.5(3.01)`):** The shared
   custody payment is symmetric (`shared301_symm`) and lies between
   the lesser and greater of the two parents' sole-custody amounts
   (`shared301_ge_min`, `shared301_le_max`).

Not claimed, and why. No floor or clawback bound is claimed here for
the additional deemed payments in subsections 122.5(3.001)-(3.004):
on `main` those 12 rules encode unfloored `Expr.sub` without the
ITA s. 257 nil floor (reported in Finding #342 and addressed
separately in PR #343).
-/

namespace CaLaw.Rules

open CaLaw.Rules.GstHstCredit

private theorem gst_pos_lit {n : Int} {d : Nat} (hd : 0 < d) :
    Pos (⟨n, d⟩ : Amount) := hd

private theorem gst_ale_zero_lit {n : Int} {d : Nat} (hn : 0 ≤ n) :
    ale (Amount.ofInt 0) (⟨n, d⟩ : Amount) := by
  show (0 : Int) * (d : Int) ≤ n * (1 : Int)
  simpa using hn

private theorem gst_add_nonneg {a b : Amount}
    (ha : ale (Amount.ofInt 0) a) (hb : ale (Amount.ofInt 0) b) :
    ale (Amount.ofInt 0) (amountAdd a b) := by
  have ha' : 0 ≤ a.num := ale_zero_iff.mp ha
  have hb' : 0 ≤ b.num := ale_zero_iff.mp hb
  show (0 : Int) * ((amountAdd a b).den : Int) ≤ (amountAdd a b).num * (1 : Int)
  simp only [amountAdd]
  have h1 : (0 : Int) ≤ a.num * (b.den : Int) := Int.mul_nonneg ha' (Int.natCast_nonneg _)
  have h2 : (0 : Int) ≤ b.num * (a.den : Int) := Int.mul_nonneg hb' (Int.natCast_nonneg _)
  omega

private theorem gst_mul_sub_distrib_eq {r a b : Amount} :
    amountEq (amountSub (amountMul r a) (amountMul r b))
             (amountMul r (amountSub a b)) = true := by
  rw [amountEq_iff]
  simp only [amountSub, amountMul, natCast_mul', Int.sub_mul, Int.mul_sub]
  have e1 : r.num * a.num * ((r.den : Int) * (b.den : Int)) * ((r.den : Int) * ((a.den : Int) * (b.den : Int)))
      = r.num * (a.num * (b.den : Int)) * ((r.den : Int) * (a.den : Int) * ((r.den : Int) * (b.den : Int))) := by ac_rfl
  have e2 : r.num * b.num * ((r.den : Int) * (a.den : Int)) * ((r.den : Int) * ((a.den : Int) * (b.den : Int)))
      = r.num * (b.num * (a.den : Int)) * ((r.den : Int) * (a.den : Int) * ((r.den : Int) * (b.den : Int))) := by ac_rfl
  omega

private theorem gst_mul_assoc_eq {a b c : Amount} :
    amountEq (amountMul a (amountMul b c)) (amountMul (amountMul a b) c) = true := by
  rw [amountEq_iff]
  simp only [amountMul, natCast_mul']
  ac_rfl

/-- Scaling a `ClawbackBound` function by a nonnegative constant `k` scales its clawback rate to `k * r`. -/
private theorem gst_clawback_scale {f : Amount → Amount} {k r : Amount}
    (hfP : ∀ x, Pos x → Pos (f x))
    (hk : ale (Amount.ofInt 0) k) (hkP : Pos k) (hrP : Pos r)
    (hf : ClawbackBound f r) :
    ClawbackBound (fun x => amountMul k (f x)) (amountMul k r) := by
  intro x y hx hy hxy
  dsimp only
  have hdist : ale (amountSub (amountMul k (f x)) (amountMul k (f y)))
                   (amountMul k (amountSub (f x) (f y))) :=
    (ale_of_amountEq gst_mul_sub_distrib_eq).1
  have hstep : ale (amountMul k (amountSub (f x) (f y)))
                   (amountMul k (amountMul r (amountSub y x))) :=
    mul_mono_right hk (hf x y hx hy hxy)
  have hassoc : ale (amountMul k (amountMul r (amountSub y x)))
                    (amountMul (amountMul k r) (amountSub y x)) :=
    (ale_of_amountEq gst_mul_assoc_eq).1
  exact ale_trans (pos_mul hkP (pos_sub (hfP x hx) (hfP y hy))) hdist
    (ale_trans (pos_mul hkP (pos_mul hrP (pos_sub hy hx))) hstep hassoc)

private theorem gst_excess_le_left {a b : Amount}
    (ha : ale (Amount.ofInt 0) a) (hb : ale (Amount.ofInt 0) b) :
    ale (amountExcess a b) a := by
  by_cases h1 : amountLe (Amount.ofInt 0) (amountSub a b) = true
  · rw [amountExcess, max_eq_right_of_le h1]
    have hb' : 0 ≤ b.num := ale_zero_iff.mp hb
    show (amountSub a b).num * (a.den : Int) ≤ a.num * ((amountSub a b).den : Int)
    simp only [amountSub, natCast_mul', Int.sub_mul]
    have hmul : (0 : Int) ≤ b.num * ((a.den : Int) * (a.den : Int)) :=
      Int.mul_nonneg hb' (Int.mul_nonneg (Int.natCast_nonneg _) (Int.natCast_nonneg _))
    have e1 : a.num * (b.den : Int) * (a.den : Int)
        = a.num * ((a.den : Int) * (b.den : Int)) := by ac_rfl
    have e2 : b.num * (a.den : Int) * (a.den : Int)
        = b.num * ((a.den : Int) * (a.den : Int)) := by ac_rfl
    omega
  · rw [amountExcess, max_eq_left_of_not_le h1]
    exact ha

/-! ## Unfolded amount expressions for the core GST/HST credit functions -/

theorem pay3Single_eq (inc adj : Amount) :
    pay3Single inc adj =
      amountMul ⟨1, 4⟩
        (amountExcess
          (amountAdd ⟨213, 1⟩
            (amountMin ⟨112, 1⟩
              (amountMul ⟨2, 100⟩ (amountExcess inc ⟨6911, 1⟩))))
          (amountMul ⟨5, 100⟩ (amountExcess adj ⟨27749, 1⟩))) := rfl

theorem pay3Couple_eq (n adj : Amount) :
    pay3Couple n adj =
      amountMul ⟨1, 4⟩
        (amountExcess
          (amountAdd (amountAdd ⟨213, 1⟩ ⟨213, 1⟩) (amountMul ⟨112, 1⟩ n))
          (amountMul ⟨5, 100⟩ (amountExcess adj ⟨27749, 1⟩))) := rfl

theorem pay3Parent_eq (n c adj : Amount) :
    pay3Parent n c adj =
      amountMul ⟨1, 4⟩
        (amountExcess
          (amountAdd
            (amountAdd
              (amountAdd ⟨213, 1⟩ (amountMul ⟨213, 1⟩ c))
              (amountMul ⟨112, 1⟩ (amountSub n c)))
            ⟨112, 1⟩)
          (amountMul ⟨5, 100⟩ (amountExcess adj ⟨27749, 1⟩))) := rfl

theorem pay3005Single_eq (inc adj : Amount) :
    pay3005Single inc adj =
      amountMul ⟨1, 4⟩
        (amountExcess
          (amountAdd ⟨445, 1⟩
            (amountMin ⟨234, 1⟩
              (amountMul ⟨2, 100⟩ (amountExcess inc ⟨11564, 1⟩))))
          (amountMul ⟨5, 100⟩ (amountExcess adj ⟨46432, 1⟩))) := rfl

theorem shared301_eq (fA fB : Amount) :
    shared301 fA fB = amountMul ⟨1, 2⟩ (amountAdd fA fB) := rfl

theorem adjustedIncome_eq (inc incQR : Amount) :
    adjustedIncome inc incQR = amountAdd inc incQR := rfl

/-! ## 1. Non-negativity (`Floor`) -/

theorem pay3Single_floor (inc adj : Amount) :
    ale (Amount.ofInt 0) (pay3Single inc adj) := by
  rw [pay3Single_eq]
  exact mul_nonneg (gst_ale_zero_lit (by omega)) excess_nonneg

theorem pay3Couple_floor (n adj : Amount) :
    ale (Amount.ofInt 0) (pay3Couple n adj) := by
  rw [pay3Couple_eq]
  exact mul_nonneg (gst_ale_zero_lit (by omega)) excess_nonneg

theorem pay3Parent_floor (n c adj : Amount) :
    ale (Amount.ofInt 0) (pay3Parent n c adj) := by
  rw [pay3Parent_eq]
  exact mul_nonneg (gst_ale_zero_lit (by omega)) excess_nonneg

theorem pay3005Single_floor (inc adj : Amount) :
    ale (Amount.ofInt 0) (pay3005Single inc adj) := by
  rw [pay3005Single_eq]
  exact mul_nonneg (gst_ale_zero_lit (by omega)) excess_nonneg

theorem shared301_floor (fA fB : Amount)
    (ha : ale (Amount.ofInt 0) fA) (hb : ale (Amount.ofInt 0) fB) :
    ale (Amount.ofInt 0) (shared301 fA fB) := by
  rw [shared301_eq]
  exact mul_nonneg (gst_ale_zero_lit (by omega)) (gst_add_nonneg ha hb)

theorem adjustedIncome_floor (inc incQR : Amount)
    (ha : ale (Amount.ofInt 0) inc) (hb : ale (Amount.ofInt 0) incQR) :
    ale (Amount.ofInt 0) (adjustedIncome inc incQR) := by
  rw [adjustedIncome_eq]
  exact gst_add_nonneg ha hb

/-! ## 2. Phase-in, dependant, and custody monotonicity (`Monotone`) -/

theorem pay3Single_mono_inc (adj : Amount) (hadj : Pos adj) :
    Monotone (fun inc => pay3Single inc adj) := by
  intro x y hx hy hxy
  dsimp only
  rw [pay3Single_eq, pay3Single_eq]
  have h1 := excess_mono_left (b := ⟨6911, 1⟩) hy (gst_pos_lit Nat.one_pos) hxy
  have h2 := mul_mono_right (gst_ale_zero_lit (n := 2) (d := 100) (by omega)) h1
  have h3 := min_mono_right (z := ⟨112, 1⟩)
    (pos_mul (gst_pos_lit (by decide)) (pos_excess hx (gst_pos_lit Nat.one_pos))) h2
  have h4 := add_mono_right (c := ⟨213, 1⟩) h3
  have h5 := excess_mono_left
    (b := amountMul ⟨5, 100⟩ (amountExcess adj ⟨27749, 1⟩))
    (pos_add (gst_pos_lit Nat.one_pos)
      (pos_min (gst_pos_lit Nat.one_pos)
        (pos_mul (gst_pos_lit (by decide)) (pos_excess hy (gst_pos_lit Nat.one_pos)))))
    (pos_mul (gst_pos_lit (by decide)) (pos_excess hadj (gst_pos_lit Nat.one_pos)))
    h4
  exact mul_mono_right (gst_ale_zero_lit (by omega)) h5

theorem pay3005Single_mono_inc (adj : Amount) (hadj : Pos adj) :
    Monotone (fun inc => pay3005Single inc adj) := by
  intro x y hx hy hxy
  dsimp only
  rw [pay3005Single_eq, pay3005Single_eq]
  have h1 := excess_mono_left (b := ⟨11564, 1⟩) hy (gst_pos_lit Nat.one_pos) hxy
  have h2 := mul_mono_right (gst_ale_zero_lit (n := 2) (d := 100) (by omega)) h1
  have h3 := min_mono_right (z := ⟨234, 1⟩)
    (pos_mul (gst_pos_lit (by decide)) (pos_excess hx (gst_pos_lit Nat.one_pos))) h2
  have h4 := add_mono_right (c := ⟨445, 1⟩) h3
  have h5 := excess_mono_left
    (b := amountMul ⟨5, 100⟩ (amountExcess adj ⟨46432, 1⟩))
    (pos_add (gst_pos_lit Nat.one_pos)
      (pos_min (gst_pos_lit Nat.one_pos)
        (pos_mul (gst_pos_lit (by decide)) (pos_excess hy (gst_pos_lit Nat.one_pos)))))
    (pos_mul (gst_pos_lit (by decide)) (pos_excess hadj (gst_pos_lit Nat.one_pos)))
    h4
  exact mul_mono_right (gst_ale_zero_lit (by omega)) h5

theorem pay3Couple_mono_n (adj : Amount) (hadj : Pos adj) :
    Monotone (fun n => pay3Couple n adj) := by
  intro x y _ hy hxy
  dsimp only
  rw [pay3Couple_eq, pay3Couple_eq]
  have h1 := mul_mono_right (gst_ale_zero_lit (n := 112) (d := 1) (by omega)) hxy
  have h2 := add_mono_right (c := amountAdd ⟨213, 1⟩ ⟨213, 1⟩) h1
  have h3 := excess_mono_left
    (b := amountMul ⟨5, 100⟩ (amountExcess adj ⟨27749, 1⟩))
    (pos_add (pos_add (gst_pos_lit Nat.one_pos) (gst_pos_lit Nat.one_pos))
      (pos_mul (gst_pos_lit Nat.one_pos) hy))
    (pos_mul (gst_pos_lit (by decide)) (pos_excess hadj (gst_pos_lit Nat.one_pos)))
    h2
  exact mul_mono_right (gst_ale_zero_lit (by omega)) h3

theorem shared301_mono_left (fB : Amount) :
    Monotone (fun fA => shared301 fA fB) := by
  intro x y _ _ hxy
  dsimp only
  rw [shared301_eq, shared301_eq]
  exact mul_mono_right (gst_ale_zero_lit (by omega)) (add_mono_left hxy)

theorem shared301_mono_right (fA : Amount) :
    Monotone (fun fB => shared301 fA fB) := by
  intro x y _ _ hxy
  dsimp only
  rw [shared301_eq, shared301_eq]
  exact mul_mono_right (gst_ale_zero_lit (by omega)) (add_mono_right hxy)

theorem adjustedIncome_mono_left (incQR : Amount) :
    Monotone (fun inc => adjustedIncome inc incQR) := by
  intro x y _ _ hxy
  dsimp only
  rw [adjustedIncome_eq, adjustedIncome_eq]
  exact add_mono_left hxy

theorem adjustedIncome_mono_right (inc : Amount) :
    Monotone (fun incQR => adjustedIncome inc incQR) := by
  intro x y _ _ hxy
  dsimp only
  rw [adjustedIncome_eq, adjustedIncome_eq]
  exact add_mono_right hxy

/-! ## 3. Phase-out antitonicity (`Antitone`) -/

theorem pay3Single_antitone_adj (inc : Amount) (hinc : Pos inc) :
    Antitone (fun adj => pay3Single inc adj) := by
  intro x y hx hy hxy
  dsimp only
  rw [pay3Single_eq, pay3Single_eq]
  have h1 := excess_mono_left (b := ⟨27749, 1⟩) hy (gst_pos_lit Nat.one_pos) hxy
  have h2 := mul_mono_right (gst_ale_zero_lit (n := 5) (d := 100) (by omega)) h1
  have hA : Pos (amountAdd ⟨213, 1⟩ (amountMin ⟨112, 1⟩ (amountMul ⟨2, 100⟩ (amountExcess inc ⟨6911, 1⟩)))) :=
    pos_add (gst_pos_lit Nat.one_pos)
      (pos_min (gst_pos_lit Nat.one_pos)
        (pos_mul (gst_pos_lit (by decide)) (pos_excess hinc (gst_pos_lit Nat.one_pos))))
  have h3 := excess_anti_right hA
    (pos_mul (gst_pos_lit (by decide)) (pos_excess hx (gst_pos_lit Nat.one_pos))) h2
  exact mul_mono_right (gst_ale_zero_lit (by omega)) h3

theorem pay3Couple_antitone_adj (n : Amount) (hn : Pos n) :
    Antitone (fun adj => pay3Couple n adj) := by
  intro x y hx hy hxy
  dsimp only
  rw [pay3Couple_eq, pay3Couple_eq]
  have h1 := excess_mono_left (b := ⟨27749, 1⟩) hy (gst_pos_lit Nat.one_pos) hxy
  have h2 := mul_mono_right (gst_ale_zero_lit (n := 5) (d := 100) (by omega)) h1
  have hA : Pos (amountAdd (amountAdd ⟨213, 1⟩ ⟨213, 1⟩) (amountMul ⟨112, 1⟩ n)) :=
    pos_add (pos_add (gst_pos_lit Nat.one_pos) (gst_pos_lit Nat.one_pos))
      (pos_mul (gst_pos_lit Nat.one_pos) hn)
  have h3 := excess_anti_right hA
    (pos_mul (gst_pos_lit (by decide)) (pos_excess hx (gst_pos_lit Nat.one_pos))) h2
  exact mul_mono_right (gst_ale_zero_lit (by omega)) h3

theorem pay3Parent_antitone_adj (n c : Amount) (hn : Pos n) (hc : Pos c) :
    Antitone (fun adj => pay3Parent n c adj) := by
  intro x y hx hy hxy
  dsimp only
  rw [pay3Parent_eq, pay3Parent_eq]
  have h1 := excess_mono_left (b := ⟨27749, 1⟩) hy (gst_pos_lit Nat.one_pos) hxy
  have h2 := mul_mono_right (gst_ale_zero_lit (n := 5) (d := 100) (by omega)) h1
  have hA : Pos (amountAdd (amountAdd (amountAdd ⟨213, 1⟩ (amountMul ⟨213, 1⟩ c))
      (amountMul ⟨112, 1⟩ (amountSub n c))) ⟨112, 1⟩) :=
    pos_add (pos_add (pos_add (gst_pos_lit Nat.one_pos) (pos_mul (gst_pos_lit Nat.one_pos) hc))
      (pos_mul (gst_pos_lit Nat.one_pos) (pos_sub hn hc))) (gst_pos_lit Nat.one_pos)
  have h3 := excess_anti_right hA
    (pos_mul (gst_pos_lit (by decide)) (pos_excess hx (gst_pos_lit Nat.one_pos))) h2
  exact mul_mono_right (gst_ale_zero_lit (by omega)) h3

theorem pay3005Single_antitone_adj (inc : Amount) (hinc : Pos inc) :
    Antitone (fun adj => pay3005Single inc adj) := by
  intro x y hx hy hxy
  dsimp only
  rw [pay3005Single_eq, pay3005Single_eq]
  have h1 := excess_mono_left (b := ⟨46432, 1⟩) hy (gst_pos_lit Nat.one_pos) hxy
  have h2 := mul_mono_right (gst_ale_zero_lit (n := 5) (d := 100) (by omega)) h1
  have hA : Pos (amountAdd ⟨445, 1⟩ (amountMin ⟨234, 1⟩ (amountMul ⟨2, 100⟩ (amountExcess inc ⟨11564, 1⟩)))) :=
    pos_add (gst_pos_lit Nat.one_pos)
      (pos_min (gst_pos_lit Nat.one_pos)
        (pos_mul (gst_pos_lit (by decide)) (pos_excess hinc (gst_pos_lit Nat.one_pos))))
  have h3 := excess_anti_right hA
    (pos_mul (gst_pos_lit (by decide)) (pos_excess hx (gst_pos_lit Nat.one_pos))) h2
  exact mul_mono_right (gst_ale_zero_lit (by omega)) h3

/-! ## 4. Printed maximum quarterly credit bounds -/

/-- The s. 122.5(3) single quarterly payment never exceeds `$81.25` (`325/4`) at the printed amounts. -/
theorem pay3Single_le_max (inc adj : Amount) (hinc : Pos inc) :
    ale (pay3Single inc adj) ⟨325, 4⟩ := by
  rw [pay3Single_eq]
  have hsupp_nn : ale (Amount.ofInt 0)
      (amountMin ⟨112, 1⟩ (amountMul ⟨2, 100⟩ (amountExcess inc ⟨6911, 1⟩))) :=
    min_nonneg (gst_ale_zero_lit (by omega))
      (mul_nonneg (gst_ale_zero_lit (by omega)) excess_nonneg)
  have hA_nn : ale (Amount.ofInt 0)
      (amountAdd ⟨213, 1⟩ (amountMin ⟨112, 1⟩ (amountMul ⟨2, 100⟩ (amountExcess inc ⟨6911, 1⟩)))) :=
    gst_add_nonneg (gst_ale_zero_lit (by omega)) hsupp_nn
  have hB_nn : ale (Amount.ofInt 0) (amountMul ⟨5, 100⟩ (amountExcess adj ⟨27749, 1⟩)) :=
    mul_nonneg (gst_ale_zero_lit (by omega)) excess_nonneg
  have hex_le_A := gst_excess_le_left hA_nn hB_nn
  have hA_le_325 : ale (amountAdd ⟨213, 1⟩ (amountMin ⟨112, 1⟩ (amountMul ⟨2, 100⟩ (amountExcess inc ⟨6911, 1⟩))))
      (amountAdd ⟨213, 1⟩ ⟨112, 1⟩) :=
    add_mono_right (min_le_left)
  have hA_pos : Pos (amountAdd ⟨213, 1⟩ (amountMin ⟨112, 1⟩ (amountMul ⟨2, 100⟩ (amountExcess inc ⟨6911, 1⟩)))) :=
    pos_add (gst_pos_lit Nat.one_pos)
      (pos_min (gst_pos_lit Nat.one_pos)
        (pos_mul (gst_pos_lit (by decide)) (pos_excess hinc (gst_pos_lit Nat.one_pos))))
  have hex_le_325 := ale_trans hA_pos hex_le_A hA_le_325
  have hmul := mul_mono_right (gst_ale_zero_lit (n := 1) (d := 4) (by omega)) hex_le_325
  have heq : amountEq (amountMul ⟨1, 4⟩ (amountAdd ⟨213, 1⟩ ⟨112, 1⟩)) ⟨325, 4⟩ = true := by decide
  exact ale_trans (pos_mul (gst_pos_lit (by decide)) (pos_add (gst_pos_lit Nat.one_pos) (gst_pos_lit Nat.one_pos)))
    hmul (ale_of_amountEq heq).1

/-- The s. 122.5(3.005) single quarterly payment never exceeds `$169.75` (`679/4`) at the printed amounts. -/
theorem pay3005Single_le_max (inc adj : Amount) (hinc : Pos inc) :
    ale (pay3005Single inc adj) ⟨679, 4⟩ := by
  rw [pay3005Single_eq]
  have hsupp_nn : ale (Amount.ofInt 0)
      (amountMin ⟨234, 1⟩ (amountMul ⟨2, 100⟩ (amountExcess inc ⟨11564, 1⟩))) :=
    min_nonneg (gst_ale_zero_lit (by omega))
      (mul_nonneg (gst_ale_zero_lit (by omega)) excess_nonneg)
  have hA_nn : ale (Amount.ofInt 0)
      (amountAdd ⟨445, 1⟩ (amountMin ⟨234, 1⟩ (amountMul ⟨2, 100⟩ (amountExcess inc ⟨11564, 1⟩)))) :=
    gst_add_nonneg (gst_ale_zero_lit (by omega)) hsupp_nn
  have hB_nn : ale (Amount.ofInt 0) (amountMul ⟨5, 100⟩ (amountExcess adj ⟨46432, 1⟩)) :=
    mul_nonneg (gst_ale_zero_lit (by omega)) excess_nonneg
  have hex_le_A := gst_excess_le_left hA_nn hB_nn
  have hA_le_679 : ale (amountAdd ⟨445, 1⟩ (amountMin ⟨234, 1⟩ (amountMul ⟨2, 100⟩ (amountExcess inc ⟨11564, 1⟩))))
      (amountAdd ⟨445, 1⟩ ⟨234, 1⟩) :=
    add_mono_right (min_le_left)
  have hA_pos : Pos (amountAdd ⟨445, 1⟩ (amountMin ⟨234, 1⟩ (amountMul ⟨2, 100⟩ (amountExcess inc ⟨11564, 1⟩)))) :=
    pos_add (gst_pos_lit Nat.one_pos)
      (pos_min (gst_pos_lit Nat.one_pos)
        (pos_mul (gst_pos_lit (by decide)) (pos_excess hinc (gst_pos_lit Nat.one_pos))))
  have hex_le_679 := ale_trans hA_pos hex_le_A hA_le_679
  have hmul := mul_mono_right (gst_ale_zero_lit (n := 1) (d := 4) (by omega)) hex_le_679
  have heq : amountEq (amountMul ⟨1, 4⟩ (amountAdd ⟨445, 1⟩ ⟨234, 1⟩)) ⟨679, 4⟩ = true := by decide
  exact ale_trans (pos_mul (gst_pos_lit (by decide)) (pos_add (gst_pos_lit Nat.one_pos) (gst_pos_lit Nat.one_pos)))
    hmul (ale_of_amountEq heq).1

/-! ## 5. Exact 1.25% quarterly (5% annual) clawback bounds via Machinery M1 -/

theorem pay3Single_clawback (inc : Amount) (hinc : Pos inc) :
    ClawbackBound (fun adj => pay3Single inc adj) ⟨5, 400⟩ := by
  intro x y hx hy hxy
  dsimp only
  rw [pay3Single_eq, pay3Single_eq]
  have hA : Pos (amountAdd ⟨213, 1⟩ (amountMin ⟨112, 1⟩ (amountMul ⟨2, 100⟩ (amountExcess inc ⟨6911, 1⟩)))) :=
    pos_add (gst_pos_lit Nat.one_pos)
      (pos_min (gst_pos_lit Nat.one_pos)
        (pos_mul (gst_pos_lit (by decide)) (pos_excess hinc (gst_pos_lit Nat.one_pos))))
  have hinner := clawback_phaseout hA
    (gst_ale_zero_lit (n := 5) (d := 100) (by omega)) (gst_pos_lit (by decide))
    (gst_pos_lit (n := 27749) (d := 1) Nat.one_pos)
  exact gst_clawback_scale
    (fun z hz => pos_excess hA (pos_mul (gst_pos_lit (by decide)) (pos_excess hz (gst_pos_lit Nat.one_pos))))
    (gst_ale_zero_lit (n := 1) (d := 4) (by omega)) (gst_pos_lit (by decide))
    (gst_pos_lit (n := 5) (d := 100) (by decide)) hinner x y hx hy hxy

theorem pay3Couple_clawback (n : Amount) (hn : Pos n) :
    ClawbackBound (fun adj => pay3Couple n adj) ⟨5, 400⟩ := by
  intro x y hx hy hxy
  dsimp only
  rw [pay3Couple_eq, pay3Couple_eq]
  have hA : Pos (amountAdd (amountAdd ⟨213, 1⟩ ⟨213, 1⟩) (amountMul ⟨112, 1⟩ n)) :=
    pos_add (pos_add (gst_pos_lit Nat.one_pos) (gst_pos_lit Nat.one_pos))
      (pos_mul (gst_pos_lit Nat.one_pos) hn)
  have hinner := clawback_phaseout hA
    (gst_ale_zero_lit (n := 5) (d := 100) (by omega)) (gst_pos_lit (by decide))
    (gst_pos_lit (n := 27749) (d := 1) Nat.one_pos)
  exact gst_clawback_scale
    (fun z hz => pos_excess hA (pos_mul (gst_pos_lit (by decide)) (pos_excess hz (gst_pos_lit Nat.one_pos))))
    (gst_ale_zero_lit (n := 1) (d := 4) (by omega)) (gst_pos_lit (by decide))
    (gst_pos_lit (n := 5) (d := 100) (by decide)) hinner x y hx hy hxy

theorem pay3Parent_clawback (n c : Amount) (hn : Pos n) (hc : Pos c) :
    ClawbackBound (fun adj => pay3Parent n c adj) ⟨5, 400⟩ := by
  intro x y hx hy hxy
  dsimp only
  rw [pay3Parent_eq, pay3Parent_eq]
  have hA : Pos (amountAdd (amountAdd (amountAdd ⟨213, 1⟩ (amountMul ⟨213, 1⟩ c))
      (amountMul ⟨112, 1⟩ (amountSub n c))) ⟨112, 1⟩) :=
    pos_add (pos_add (pos_add (gst_pos_lit Nat.one_pos) (pos_mul (gst_pos_lit Nat.one_pos) hc))
      (pos_mul (gst_pos_lit Nat.one_pos) (pos_sub hn hc))) (gst_pos_lit Nat.one_pos)
  have hinner := clawback_phaseout hA
    (gst_ale_zero_lit (n := 5) (d := 100) (by omega)) (gst_pos_lit (by decide))
    (gst_pos_lit (n := 27749) (d := 1) Nat.one_pos)
  exact gst_clawback_scale
    (fun z hz => pos_excess hA (pos_mul (gst_pos_lit (by decide)) (pos_excess hz (gst_pos_lit Nat.one_pos))))
    (gst_ale_zero_lit (n := 1) (d := 4) (by omega)) (gst_pos_lit (by decide))
    (gst_pos_lit (n := 5) (d := 100) (by decide)) hinner x y hx hy hxy

theorem pay3005Single_clawback (inc : Amount) (hinc : Pos inc) :
    ClawbackBound (fun adj => pay3005Single inc adj) ⟨5, 400⟩ := by
  intro x y hx hy hxy
  dsimp only
  rw [pay3005Single_eq, pay3005Single_eq]
  have hA : Pos (amountAdd ⟨445, 1⟩ (amountMin ⟨234, 1⟩ (amountMul ⟨2, 100⟩ (amountExcess inc ⟨11564, 1⟩)))) :=
    pos_add (gst_pos_lit Nat.one_pos)
      (pos_min (gst_pos_lit Nat.one_pos)
        (pos_mul (gst_pos_lit (by decide)) (pos_excess hinc (gst_pos_lit Nat.one_pos))))
  have hinner := clawback_phaseout hA
    (gst_ale_zero_lit (n := 5) (d := 100) (by omega)) (gst_pos_lit (by decide))
    (gst_pos_lit (n := 46432) (d := 1) Nat.one_pos)
  exact gst_clawback_scale
    (fun z hz => pos_excess hA (pos_mul (gst_pos_lit (by decide)) (pos_excess hz (gst_pos_lit Nat.one_pos))))
    (gst_ale_zero_lit (n := 1) (d := 4) (by omega)) (gst_pos_lit (by decide))
    (gst_pos_lit (n := 5) (d := 100) (by decide)) hinner x y hx hy hxy

/-! ## 6. Shared-custody midpoint properties (`s. 122.5(3.01)`) -/

theorem shared301_symm (fA fB : Amount) :
    amountEq (shared301 fA fB) (shared301 fB fA) = true := by
  rw [shared301_eq, shared301_eq, amountEq_iff]
  have h2 : ((2 : Nat) : Int) = 2 := rfl
  simp only [amountMul, amountAdd, natCast_mul', h2, Int.one_mul, Int.add_mul]
  have e1 : fA.num * (fB.den : Int) * (2 * ((fB.den : Int) * (fA.den : Int)))
      = fA.num * (fB.den : Int) * (2 * ((fA.den : Int) * (fB.den : Int))) := by ac_rfl
  have e2 : fB.num * (fA.den : Int) * (2 * ((fB.den : Int) * (fA.den : Int)))
      = fB.num * (fA.den : Int) * (2 * ((fA.den : Int) * (fB.den : Int))) := by ac_rfl
  omega

theorem shared301_ge_min (fA fB : Amount) :
    ale (amountMin fA fB) (shared301 fA fB) := by
  rw [shared301_eq]
  have h2 : ((2 : Nat) : Int) = 2 := rfl
  by_cases h : amountLe fA fB = true
  · rw [min_eq_left_of_le h]
    have h' : fA.num * (fB.den : Int) ≤ fB.num * (fA.den : Int) := (le_iff _ _).mp h
    show fA.num * ((amountMul ⟨1, 2⟩ (amountAdd fA fB)).den : Int)
      ≤ (amountMul ⟨1, 2⟩ (amountAdd fA fB)).num * (fA.den : Int)
    simp only [amountMul, amountAdd, natCast_mul', h2, Int.add_mul, Int.one_mul]
    have e1 : fA.num * (2 * ((fA.den : Int) * (fB.den : Int)))
        = 2 * (fA.num * (fB.den : Int) * (fA.den : Int)) := by ac_rfl
    have m := Int.mul_le_mul_of_nonneg_right h' (Int.natCast_nonneg fA.den)
    omega
  · rw [min_eq_right_of_not_le h]
    have h' : ¬ ale fA fB := fun hh => h ((le_iff _ _).mpr hh)
    have hlt := lt_of_not_ale h'
    show fB.num * ((amountMul ⟨1, 2⟩ (amountAdd fA fB)).den : Int)
      ≤ (amountMul ⟨1, 2⟩ (amountAdd fA fB)).num * (fB.den : Int)
    simp only [amountMul, amountAdd, natCast_mul', h2, Int.add_mul, Int.one_mul]
    have e1 : fB.num * (2 * ((fA.den : Int) * (fB.den : Int)))
        = 2 * (fB.num * (fA.den : Int) * (fB.den : Int)) := by ac_rfl
    have m := Int.mul_le_mul_of_nonneg_right (Int.le_of_lt hlt) (Int.natCast_nonneg fB.den)
    omega

theorem shared301_le_max (fA fB : Amount) :
    ale (shared301 fA fB) (amountMax fA fB) := by
  rw [shared301_eq]
  have h2 : ((2 : Nat) : Int) = 2 := rfl
  by_cases h : amountLe fA fB = true
  · rw [max_eq_right_of_le h]
    have h' : fA.num * (fB.den : Int) ≤ fB.num * (fA.den : Int) := (le_iff _ _).mp h
    show (amountMul ⟨1, 2⟩ (amountAdd fA fB)).num * (fB.den : Int)
      ≤ fB.num * ((amountMul ⟨1, 2⟩ (amountAdd fA fB)).den : Int)
    simp only [amountMul, amountAdd, natCast_mul', h2, Int.add_mul, Int.one_mul]
    have e1 : fB.num * (2 * ((fA.den : Int) * (fB.den : Int)))
        = 2 * (fB.num * (fA.den : Int) * (fB.den : Int)) := by ac_rfl
    have m := Int.mul_le_mul_of_nonneg_right h' (Int.natCast_nonneg fB.den)
    omega
  · rw [max_eq_left_of_not_le h]
    have h' : ¬ ale fA fB := fun hh => h ((le_iff _ _).mpr hh)
    have hlt := lt_of_not_ale h'
    show (amountMul ⟨1, 2⟩ (amountAdd fA fB)).num * (fA.den : Int)
      ≤ fA.num * ((amountMul ⟨1, 2⟩ (amountAdd fA fB)).den : Int)
    simp only [amountMul, amountAdd, natCast_mul', h2, Int.add_mul, Int.one_mul]
    have e1 : fA.num * (2 * ((fA.den : Int) * (fB.den : Int)))
        = 2 * (fA.num * (fB.den : Int) * (fA.den : Int)) := by ac_rfl
    have m := Int.mul_le_mul_of_nonneg_right (Int.le_of_lt hlt) (Int.natCast_nonneg fA.den)
    omega

end CaLaw.Rules
