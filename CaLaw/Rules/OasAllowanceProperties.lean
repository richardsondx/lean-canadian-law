import CaLaw.Rules.OasAllowance
import CaLaw.Rules.Properties

/-!
# CaLaw.Rules.OasAllowanceProperties: the Allowance (OAS Act,
Part III) properties, proved over the full input range

The slice CaLaw.Rules.OasAllowance checks its branch
interactions at single points (`combo_22_3_b_c_meet_at_threshold`
and the others, by `decide`). This file restates them as
properties of the encoded formulas, proved for every input
(amounts with positive denominators), using the property layer
in CaLaw.Rules.Properties. Where a proof needs a hypothesis,
the hypothesis is stated in the theorem and its source named.

1. s. 22(3)(b) and (c) meet at the threshold: proved, for any
   supplement equivalent, special qualifying factor, pension
   equivalent and threshold, under the stated hypothesis
   3/4 x threshold >= pension equivalent x factor
   (`branches_22_3_b_c_meet`). The hypothesis is where the
   proof stops: the threshold is four-thirds of the ROUNDED
   pension equivalent times the factor, rounded up to a
   multiple of $4, and the rounded pension equivalent is at
   least the pension equivalent, so the hypothesis holds by the
   definitions; but rounding is not expressible in Expr and the
   threshold is an input, so it cannot be derived here. Without
   it the branches do not meet: (b) carries a positive C term
   that (c) does not.
2. s. 22(4)(b) and (c) meet at the threshold: proved, same
   hypothesis and same stop point (`branches_22_4_b_c_meet`).
3. s. 22(3)(a) equals (b) at zero monthly joint income: proved,
   under the hypothesis pension equivalent x factor >= 0
   (`branch_22_3_a_eq_b_at_zero`). The hypothesis is that the
   amounts are not negative, which the Act assumes and Expr
   does not carry.
4. The s. 22.1(3) top-up decreases with income: proved.
   Antitone in the rounded C (`topUp3_antitone_c`), C monotone
   in the survivor's income (`topUp3C_monotone_income`), and the
   composition antitone in income (`topUp3_antitone_income`).
   The composition is over the UNROUNDED C: rounding down to a
   multiple of $4 is monotone, so the rounded composition
   follows on paper, but the rounding is not in Expr and that
   last step is not proved here.

No property here is sampled evidence: every statement is
proved over all inputs it quantifies over. Equality is stated
as both directions of the order, the pattern of
CaLaw.Rules.CanadaWorkersBenefitProperties.
-/

namespace CaLaw.Rules.OasAllowance

open CaLaw.Rules

/-! ## Small amount facts -/

theorem oas_pos_one : Pos (Amount.ofInt 0) := Nat.one_pos

theorem oas_rate_nonneg {n : Int} {k : Nat} (hn : 0 ≤ n) :
    ale (Amount.ofInt 0) (⟨n, k⟩ : Amount) := by
  show (0 : Int) * (k : Int) ≤ n * (1 : Int)
  simpa using hn

/-- Subtracting zero changes nothing, as amount equality. -/
theorem oas_sub_zero_amountEq {a : Amount} :
    amountEq (amountSub a (Amount.ofInt 0)) a = true := by
  rw [amountEq_iff]
  have hcast : ((1 : Nat) : Int) = 1 := rfl
  simp only [amountSub, natCast_mul', Amount.ofInt, hcast,
    Int.mul_one, Int.zero_mul, Int.sub_zero]

/-- An amount less itself is zero, as amount equality. -/
theorem oas_sub_self_amountEq {a : Amount} :
    amountEq (amountSub a a) (Amount.ofInt 0) = true := by
  rw [amountEq_iff]
  simp [amountSub, Amount.ofInt]

/-- Multiplication by zero is zero, as amount equality. -/
theorem oas_mul_zero_amountEq {r : Amount} :
    amountEq (amountMul r (Amount.ofInt 0)) (Amount.ofInt 0) = true := by
  rw [amountEq_iff]
  have hcast : ((1 : Nat) : Int) = 1 := rfl
  simp only [amountMul, natCast_mul', Amount.ofInt, hcast,
    Int.mul_zero, Int.zero_mul, Int.mul_one]

/-- Addition commutes, as amount equality. -/
theorem oas_add_comm_amountEq {a b : Amount} :
    amountEq (amountAdd a b) (amountAdd b a) = true := by
  rw [amountEq_iff]
  simp only [amountAdd, natCast_mul']
  have e1 : a.num * (b.den : Int) * ((b.den : Int) * (a.den : Int))
      = a.num * (b.den : Int) * ((a.den : Int) * (b.den : Int)) := by ac_rfl
  have e2 : b.num * (a.den : Int) * ((b.den : Int) * (a.den : Int))
      = b.num * (a.den : Int) * ((a.den : Int) * (b.den : Int)) := by ac_rfl
  rw [Int.add_mul, Int.add_mul, e1, e2, Int.add_comm]

/-- An excess whose subtrahend is zero-valued is its minuend,
    when the minuend is not negative: both directions. -/
theorem oas_excess_of_zero {A B : Amount}
    (hA0 : ale (Amount.ofInt 0) A) (hAP : Pos A) (hBP : Pos B)
    (hB1 : ale B (Amount.ofInt 0)) (hB2 : ale (Amount.ofInt 0) B) :
    ale (amountExcess A B) A ∧ ale A (amountExcess A B) :=
  ⟨excess_le_left hA0 hB2,
   ale_trans (pos_sub hAP hBP) (sub_ge_left_of_nonpos hB1)
     (sub_le_excess (sub_nonneg_of_le
       (ale_trans oas_pos_one hB1 hA0)))⟩

/-- The meeting identity shared by ss. 22(3) and 22(4): with
    E at the threshold T, branch (b) is S + (P - 3/4 T, if
    any), and branch (c), whose C is T - T, is S - r x (T - T).
    Under P <= 3/4 T both are S. -/
theorem oas_meet {S P T r : Amount}
    (hS : Pos S) (hr : ale (Amount.ofInt 0) r) (hrP : Pos r)
    (h : ale P (amountMul ⟨3, 4⟩ T)) :
    ale (amountAdd S (amountExcess P (amountMul ⟨3, 4⟩ T)))
        (amountSub S (amountMul r (amountSub T T))) ∧
    ale (amountSub S (amountMul r (amountSub T T)))
        (amountAdd S (amountExcess P (amountMul ⟨3, 4⟩ T))) := by
  -- Branch (b): the C term is zero-valued, so (b) is S.
  have hE := ale_of_amountEq (excess_eq_zero h)
  have hS0 := ale_of_amountEq (add_zero_amountEq (a := S))
  have hSpos0 : Pos (amountAdd S (Amount.ofInt 0)) := pos_add hS oas_pos_one
  have hb1 := ale_trans hSpos0 (add_mono_right hE.1) hS0.1
  have hb2 := ale_trans hSpos0 hS0.2 (add_mono_right hE.2)
  -- Branch (c): T - T is zero-valued, so r x (T - T) is too.
  have hZ := ale_of_amountEq (oas_sub_self_amountEq (a := T))
  have hr0 := ale_of_amountEq (oas_mul_zero_amountEq (r := r))
  have hrZ1 : ale (amountMul r (amountSub T T)) (Amount.ofInt 0) :=
    ale_trans (pos_mul hrP oas_pos_one) (mul_mono_right hr hZ.1) hr0.1
  have hrZ2 : ale (Amount.ofInt 0) (amountMul r (amountSub T T)) :=
    mul_nonneg hr hZ.2
  have hSm0 := ale_of_amountEq (oas_sub_zero_amountEq (a := S))
  have hSmpos : Pos (amountSub S (Amount.ofInt 0)) := pos_sub hS oas_pos_one
  have hc1 := ale_trans hSmpos hSm0.2 (sub_anti_right hrZ1)
  have hc2 := ale_trans hSmpos (sub_anti_right hrZ2) hSm0.1
  exact ⟨ale_trans hS hb1 hc1, ale_trans hS hc2 hb2⟩

/-! ## The encoded formulas, as amount algebra

Each evaluation function of the slice, unfolded once. The
proofs are `rfl`. -/

theorem allow3a_eq (pe se sqfS : Amount) :
    allow3a pe se sqfS =
      amountAdd (amountMul pe sqfS) (amountMul se sqfS) := rfl

theorem allow3b_eq (se sqfS pe e : Amount) :
    allow3b se sqfS pe e =
      amountAdd (amountMul se sqfS)
        (amountExcess (amountMul pe sqfS) (amountMul ⟨3, 4⟩ e)) := rfl

theorem allow3c_eq (se sqfS c : Amount) :
    allow3c se sqfS c =
      amountSub (amountMul se sqfS) (amountMul ⟨1, 4⟩ c) := rfl

theorem allow4b_eq (ses sqfV pe e : Amount) :
    allow4b ses sqfV pe e =
      amountAdd (amountMul ses sqfV)
        (amountExcess (amountMul pe sqfV) (amountMul ⟨3, 4⟩ e)) := rfl

theorem allow4c_eq (ses sqfV c : Amount) :
    allow4c ses sqfV c =
      amountSub (amountMul ses sqfV) (amountMul ⟨1, 2⟩ c) := rfl

theorem rji_eq (m t : Amount) : rji m t = amountSub m t := rfl

theorem ris_eq (m t : Amount) : ris m t = amountSub m t := rfl

theorem topUp3_eq (sqfV c : Amount) :
    topUp3 sqfV c =
      amountSub (amountMul ⟨50, 1⟩ sqfV) (amountMul ⟨1, 4⟩ c) := rfl

theorem topUp3C_eq (incV : Amount) :
    topUp3C incV =
      amountMul ⟨1, 12⟩ (amountExcess incV ⟨2000, 1⟩) := rfl

/-! ## 1 and 2: branches (b) and (c) meet at the threshold

At the threshold `thr`, branch (b) takes E = thr and branch (c)
takes C = residual income at thr, which is thr - thr. -/

/-- s. 22(3): (b) and (c) give the same allowance at the
    threshold, for every SE, SQF, PE and threshold, given
    3/4 x threshold >= PE x SQF (see the header for why the
    hypothesis holds by the definitions and is not derived). -/
theorem branches_22_3_b_c_meet (se sqfS pe thr : Amount)
    (hse : Pos se) (hsq : Pos sqfS)
    (h : ale (amountMul pe sqfS) (amountMul ⟨3, 4⟩ thr)) :
    ale (allow3b se sqfS pe thr) (allow3c se sqfS (rji thr thr)) ∧
    ale (allow3c se sqfS (rji thr thr)) (allow3b se sqfS pe thr) := by
  rw [allow3b_eq, allow3c_eq, rji_eq]
  exact oas_meet (pos_mul hse hsq) (oas_rate_nonneg (by omega))
    (show Pos (⟨1, 4⟩ : Amount) by unfold Pos; decide) h

/-- s. 22(4): the same for the survivor's allowance, whose (c)
    takes half of C. -/
theorem branches_22_4_b_c_meet (ses sqfV pe thr : Amount)
    (hses : Pos ses) (hsq : Pos sqfV)
    (h : ale (amountMul pe sqfV) (amountMul ⟨3, 4⟩ thr)) :
    ale (allow4b ses sqfV pe thr) (allow4c ses sqfV (ris thr thr)) ∧
    ale (allow4c ses sqfV (ris thr thr)) (allow4b ses sqfV pe thr) := by
  rw [allow4b_eq, allow4c_eq, ris_eq]
  exact oas_meet (pos_mul hses hsq) (oas_rate_nonneg (by omega))
    (show Pos (⟨1, 2⟩ : Amount) by unfold Pos; decide) h

/-! ## 3: branch (a) is branch (b) at zero income -/

/-- s. 22(3): with no monthly joint income, (a) gives
    PE x SQF + SE x SQF, and (b) at E = 0 gives the same, for
    every PE, SE and SQF with PE x SQF not negative. -/
theorem branch_22_3_a_eq_b_at_zero (pe se sqfS : Amount)
    (hpe : Pos pe) (hse : Pos se) (hsq : Pos sqfS)
    (h0 : ale (Amount.ofInt 0) (amountMul pe sqfS)) :
    ale (allow3a pe se sqfS) (allow3b se sqfS pe (d 0)) ∧
    ale (allow3b se sqfS pe (d 0)) (allow3a pe se sqfS) := by
  rw [allow3a_eq, allow3b_eq]
  have hP : Pos (amountMul pe sqfS) := pos_mul hpe hsq
  have hSm : Pos (amountMul se sqfS) := pos_mul hse hsq
  have hW1 : ale (amountMul ⟨3, 4⟩ (d 0)) (Amount.ofInt 0) :=
    (le_iff _ _).mp (by decide)
  have hW2 : ale (Amount.ofInt 0) (amountMul ⟨3, 4⟩ (d 0)) :=
    (le_iff _ _).mp (by decide)
  have hE := oas_excess_of_zero h0 hP
    (pos_mul (show Pos (⟨3, 4⟩ : Amount) by unfold Pos; decide) oas_pos_one) hW1 hW2
  have hc := ale_of_amountEq
    (oas_add_comm_amountEq (a := amountMul pe sqfS) (b := amountMul se sqfS))
  have hmid : Pos (amountAdd (amountMul se sqfS) (amountMul pe sqfS)) :=
    pos_add hSm hP
  exact ⟨ale_trans hmid hc.1 (add_mono_right hE.2),
    ale_trans hmid (add_mono_right hE.1) hc.2⟩

/-! ## 4: the s. 22.1(3) top-up decreases with income -/

/-- The top-up never rises as the rounded C rises, for every
    special qualifying factor. -/
theorem topUp3_antitone_c (sqfV : Amount) : Antitone (topUp3 sqfV) :=
  fun c1 c2 _ _ h => by
    rw [topUp3_eq, topUp3_eq]
    exact sub_anti_right (mul_mono_right (oas_rate_nonneg (by omega)) h)

/-- C before rounding never falls as the survivor's income
    rises. -/
theorem topUp3C_monotone_income : Monotone topUp3C :=
  fun x y _ hy h => by
    rw [topUp3C_eq, topUp3C_eq]
    exact mul_mono_right (oas_rate_nonneg (by omega))
      (excess_mono_left hy (show Pos (⟨2000, 1⟩ : Amount) by unfold Pos; decide) h)

/-- The top-up, composed with the unrounded C, never rises as
    the survivor's income rises. The rounding of C to a
    multiple of $4 sits between the two in the statute and is
    not composed here (see the header). -/
theorem topUp3_antitone_income (sqfV : Amount) :
    Antitone (fun incV => topUp3 sqfV (topUp3C incV)) :=
  fun x y hx hy h => by
    dsimp only
    rw [topUp3_eq, topUp3_eq]
    exact sub_anti_right (mul_mono_right (oas_rate_nonneg (by omega))
      (topUp3C_monotone_income x y hx hy h))

/-! ## 5: Exact OAS Allowance & Survivor clawback bounds (Machinery M1)

Proves the statutory phase-out clawback rates across Part III of the Old
Age Security Act (`3/4` = 75%, `1/2` = 50%, `1/4` = 25%) over the full
input range using `CaLaw.Rules.Properties` (`excess_lipschitz_right`,
`sub_sub_same_left_eq`, `sub_add_same_left_eq`, `mul_sub_distrib_eq`),
guided by Machinery M2 (`tools/candidate_invariants.py`). -/

private theorem oas_pos_lit {n : Int} {k : Nat} (hk : 0 < k) :
    Pos (⟨n, k⟩ : Amount) := hk

private theorem oas_add_nonneg {a b : Amount}
    (ha : ale (Amount.ofInt 0) a) (hb : ale (Amount.ofInt 0) b) :
    ale (Amount.ofInt 0) (amountAdd a b) := by
  have ha0 : (0 : Int) ≤ a.num := ale_zero_iff.mp ha
  have hb0 : (0 : Int) ≤ b.num := ale_zero_iff.mp hb
  apply ale_zero_iff.mpr
  show (0 : Int) ≤ a.num * (b.den : Int) + b.num * (a.den : Int)
  exact Int.add_nonneg
    (Int.mul_nonneg ha0 (Int.natCast_nonneg b.den))
    (Int.mul_nonneg hb0 (Int.natCast_nonneg a.den))

private theorem oas_max_ge_left {a b : Amount} : ale a (amountMax a b) := by
  unfold amountMax
  split
  · rename_i h
    exact (le_iff a b).mp h
  · exact ale_refl a

private theorem oas_max_ge_right {a b : Amount} : ale b (amountMax a b) := by
  unfold amountMax
  split
  · exact ale_refl b
  · rename_i h
    exact Int.le_of_lt (lt_of_not_ale (fun ha => h ((le_iff a b).mpr ha)))

private theorem oas_sub_rate_clawback {C r : Amount}
    (hrP : Pos r) :
    ClawbackBound (fun x => amountSub C (amountMul r x)) r := by
  intro x y hx hy _
  dsimp only
  have h1 := ale_of_amountEq (sub_sub_same_left_eq (a := C)
    (b1 := amountMul r x) (b2 := amountMul r y))
  have h2 := ale_of_amountEq (mul_sub_distrib_eq (r := r) (a := y) (b := x))
  exact ale_trans (pos_sub (pos_mul hrP hy) (pos_mul hrP hx)) h1.1 h2.1

private theorem oas_add_excess_rate_clawback {S P r : Amount}
    (hP : Pos P) (hrP : Pos r) (hr0 : ale (Amount.ofInt 0) r) :
    ClawbackBound (fun x => amountAdd S (amountExcess P (amountMul r x))) r := by
  intro x y hx hy hxy
  dsimp only
  have h1 := ale_of_amountEq (sub_add_same_left_eq
    (x := amountExcess P (amountMul r y))
    (y := amountExcess P (amountMul r x))
    (c := S))
  have h2 : ale (amountSub (amountExcess P (amountMul r x))
                           (amountExcess P (amountMul r y)))
                (amountSub (amountMul r y) (amountMul r x)) :=
    excess_lipschitz_right hP (pos_mul hrP hx) (mul_mono_right hr0 hxy)
  have h3 := ale_of_amountEq (mul_sub_distrib_eq (r := r) (a := y) (b := x))
  have hmid1 : Pos (amountSub (amountExcess P (amountMul r x))
                              (amountExcess P (amountMul r y))) :=
    pos_sub (pos_excess hP (pos_mul hrP hx)) (pos_excess hP (pos_mul hrP hy))
  have hmid2 : Pos (amountSub (amountMul r y) (amountMul r x)) :=
    pos_sub (pos_mul hrP hy) (pos_mul hrP hx)
  exact ale_trans hmid2 (ale_trans hmid1 h1.1 h2) h3.1

private theorem sup22_2_eq (se fmp mp sqfP rjiR4down : Amount) :
    sup22_2 se fmp mp sqfP rjiR4down =
      amountSub (amountMul (amountSub (amountAdd se fmp) mp) sqfP)
                (amountMul ⟨1, 4⟩ rjiR4down) := rfl

private theorem allow4a_eq (pe ses sqfV : Amount) :
    allow4a pe ses sqfV =
      amountAdd (amountMul pe sqfV) (amountMul ses sqfV) := rfl

private theorem topUp1_eq (sqfP c : Amount) :
    topUp1 sqfP c =
      amountSub (amountMul ⟨35, 1⟩ sqfP) (amountMul ⟨1, 4⟩ c) := rfl

private theorem topUp1C_eq (incP incS : Amount) :
    topUp1C incP incS =
      amountMul ⟨1, 24⟩ (amountExcess (amountAdd incP incS) ⟨4000, 1⟩) := rfl

private theorem incB1_eq (empRed seRed : Amount) :
    incB1 empRed seRed =
      amountAdd
        (amountMin ⟨5000, 1⟩ (amountAdd empRed (amountMax ⟨0, 1⟩ seRed)))
        (amountMin ⟨5000, 1⟩ (amountMul ⟨1, 2⟩
          (amountExcess (amountAdd empRed (amountMax ⟨0, 1⟩ seRed)) ⟨5000, 1⟩))) := rfl

private theorem mji_eq (incP incS : Amount) :
    mji incP incS = amountMul ⟨1, 12⟩ (amountAdd incP incS) := rfl

private theorem mis_eq (incV : Amount) :
    mis incV = amountMul ⟨1, 12⟩ incV := rfl

private theorem reinstate6_eq (supPartII allowS : Amount) :
    reinstate6 supPartII allowS = amountSub supPartII allowS := rfl

private theorem sesFloor_eq (sesPrevQ cpiRatio : Amount) :
    sesFloor sesPrevQ cpiRatio =
      amountMax (amountMul sesPrevQ cpiRatio) sesPrevQ := rfl

/-- `OAS-22-2` (s. 22(2)): pensioner's reduced supplement has exact `1/4`
    (25%) `ClawbackBound` in residual joint income `rjiR4down`. -/
theorem sup22_2_clawback_quarter (se fmp mp sqfP : Amount) :
    ClawbackBound (sup22_2 se fmp mp sqfP) ⟨1, 4⟩ := by
  intro x y hx hy hxy
  rw [sup22_2_eq, sup22_2_eq]
  exact oas_sub_rate_clawback (oas_pos_lit (by omega)) x y hx hy hxy

/-- `OAS-22-3-b` (s. 22(3)(b)): spouse's Allowance below the threshold has
    exact `3/4` (75%) `ClawbackBound` in monthly joint income `mjiR4down`. -/
theorem allow3b_clawback_three_quarters (se sqfS pe : Amount)
    (hsq : Pos sqfS) (hpe : Pos pe) :
    ClawbackBound (allow3b se sqfS pe) ⟨3, 4⟩ := by
  intro x y hx hy hxy
  rw [allow3b_eq, allow3b_eq]
  exact oas_add_excess_rate_clawback
    (pos_mul hpe hsq)
    (oas_pos_lit (by omega)) (oas_rate_nonneg (by omega)) x y hx hy hxy

/-- `OAS-22-3-c` (s. 22(3)(c)): spouse's Allowance above the threshold has
    exact `1/4` (25%) `ClawbackBound` in residual joint income `rjiR4down`. -/
theorem allow3c_clawback_quarter (se sqfS : Amount) :
    ClawbackBound (allow3c se sqfS) ⟨1, 4⟩ := by
  intro x y hx hy hxy
  rw [allow3c_eq, allow3c_eq]
  exact oas_sub_rate_clawback (oas_pos_lit (by omega)) x y hx hy hxy

/-- `OAS-22-4-b` (s. 22(4)(b)): Allowance for the Survivor below the
    threshold has exact `3/4` (75%) `ClawbackBound` in `misR4down`. -/
theorem allow4b_clawback_three_quarters (ses sqfV pe : Amount)
    (hsq : Pos sqfV) (hpe : Pos pe) :
    ClawbackBound (allow4b ses sqfV pe) ⟨3, 4⟩ := by
  intro x y hx hy hxy
  rw [allow4b_eq, allow4b_eq]
  exact oas_add_excess_rate_clawback
    (pos_mul hpe hsq)
    (oas_pos_lit (by omega)) (oas_rate_nonneg (by omega)) x y hx hy hxy

/-- `OAS-22-4-c` (s. 22(4)(c)): Allowance for the Survivor above the
    threshold has exact `1/2` (50%) `ClawbackBound` in `risR2down`. -/
theorem allow4c_clawback_half (ses sqfV : Amount) :
    ClawbackBound (allow4c ses sqfV) ⟨1, 2⟩ := by
  intro x y hx hy hxy
  rw [allow4c_eq, allow4c_eq]
  exact oas_sub_rate_clawback (oas_pos_lit (by omega)) x y hx hy hxy

/-- `OAS-22.1-1` (s. 22.1(1), identical formula in `OAS-22.1-2`): pensioner
    and spouse Allowance top-ups have exact `1/4` (25%) `ClawbackBound` in
    `cR4down`. -/
theorem topUp1_clawback_quarter (sqfP : Amount) :
    ClawbackBound (topUp1 sqfP) ⟨1, 4⟩ := by
  intro x y hx hy hxy
  rw [topUp1_eq, topUp1_eq]
  exact oas_sub_rate_clawback (oas_pos_lit (by omega)) x y hx hy hxy

/-- `OAS-22.1-3` (s. 22.1(3)): survivor Allowance top-up has exact `1/4`
    (25%) `ClawbackBound` in `cR4down`. -/
theorem topUp3_clawback_quarter (sqfV : Amount) :
    ClawbackBound (topUp3 sqfV) ⟨1, 4⟩ := by
  intro x y hx hy hxy
  rw [topUp3_eq, topUp3_eq]
  exact oas_sub_rate_clawback (oas_pos_lit (by omega)) x y hx hy hxy

/-! ## 6: Allowance & Survivor branch bounds, antitonicity, and zero-income abutment -/

/-- `OAS-22-3-b`: below the threshold, the Allowance never falls below the
    supplement-equivalent component `se * sqfS`. -/
theorem allow3b_ge_base (se sqfS pe e : Amount) (hse : Pos se) (hsq : Pos sqfS) :
    ale (amountMul se sqfS) (allow3b se sqfS pe e) := by
  rw [allow3b_eq]
  have hS0 := ale_of_amountEq (add_zero_amountEq (a := amountMul se sqfS))
  exact ale_trans (pos_add (pos_mul hse hsq) oas_pos_one) hS0.2
    (add_mono_right excess_nonneg)

/-- `OAS-22-3-b` vs `OAS-22-3-a`: for non-negative `pe * sqfS` and
    non-negative income `e`, branch (b) never exceeds the zero-income
    maximum `allow3a`. -/
theorem allow3b_le_3a (pe se sqfS e : Amount)
    (hpe : Pos pe) (hse : Pos se) (hsq : Pos sqfS)
    (hp0 : ale (Amount.ofInt 0) (amountMul pe sqfS))
    (he0 : ale (Amount.ofInt 0) e) :
    ale (allow3b se sqfS pe e) (allow3a pe se sqfS) := by
  rw [allow3b_eq, allow3a_eq]
  have hex : ale (amountExcess (amountMul pe sqfS) (amountMul ⟨3, 4⟩ e)) (amountMul pe sqfS) :=
    excess_le_left hp0 (mul_nonneg (oas_rate_nonneg (by omega)) he0)
  have hadd := add_mono_right (a := amountExcess (amountMul pe sqfS) (amountMul ⟨3, 4⟩ e))
    (b := amountMul pe sqfS) (c := amountMul se sqfS) hex
  have hcomm := ale_of_amountEq (oas_add_comm_amountEq (a := amountMul se sqfS) (b := amountMul pe sqfS))
  exact ale_trans (pos_add (pos_mul hse hsq) (pos_mul hpe hsq)) hadd hcomm.1

theorem allow3b_antitone_income (se sqfS pe : Amount)
    (hpe : Pos pe) (hsq : Pos sqfS) :
    Antitone (allow3b se sqfS pe) := by
  intro x y hx _ hxy
  rw [allow3b_eq, allow3b_eq]
  exact add_mono_right
    (excess_anti_right (pos_mul hpe hsq)
      (pos_mul (oas_pos_lit (by omega)) hx)
      (mul_mono_right (oas_rate_nonneg (by omega)) hxy))

theorem allow3c_antitone_rji (se sqfS : Amount) :
    Antitone (allow3c se sqfS) := by
  intro x y _ _ hxy
  rw [allow3c_eq, allow3c_eq]
  exact sub_anti_right (mul_mono_right (oas_rate_nonneg (by omega)) hxy)

/-- `OAS-22-4-a` vs `OAS-22-4-b`: at zero monthly income of the survivor,
    branches (a) and (b) agree for all non-negative `pe * sqfV`. -/
theorem branch_22_4_a_eq_b_at_zero (pe ses sqfV : Amount)
    (hpe : Pos pe) (hses : Pos ses) (hsq : Pos sqfV)
    (h0 : ale (Amount.ofInt 0) (amountMul pe sqfV)) :
    ale (allow4a pe ses sqfV) (allow4b ses sqfV pe (d 0)) ∧
    ale (allow4b ses sqfV pe (d 0)) (allow4a pe ses sqfV) := by
  rw [allow4a_eq, allow4b_eq]
  have hP : Pos (amountMul pe sqfV) := pos_mul hpe hsq
  have hSm : Pos (amountMul ses sqfV) := pos_mul hses hsq
  have hW1 : ale (amountMul ⟨3, 4⟩ (d 0)) (Amount.ofInt 0) :=
    (le_iff _ _).mp (by decide)
  have hW2 : ale (Amount.ofInt 0) (amountMul ⟨3, 4⟩ (d 0)) :=
    (le_iff _ _).mp (by decide)
  have hE := oas_excess_of_zero h0 hP
    (pos_mul (oas_pos_lit (by omega)) oas_pos_one) hW1 hW2
  have hc := ale_of_amountEq
    (oas_add_comm_amountEq (a := amountMul pe sqfV) (b := amountMul ses sqfV))
  have hmid : Pos (amountAdd (amountMul ses sqfV) (amountMul pe sqfV)) :=
    pos_add hSm hP
  exact ⟨ale_trans hmid hc.1 (add_mono_right hE.2),
    ale_trans hmid (add_mono_right hE.1) hc.2⟩

theorem allow4b_ge_base (ses sqfV pe e : Amount) (hses : Pos ses) (hsq : Pos sqfV) :
    ale (amountMul ses sqfV) (allow4b ses sqfV pe e) := by
  rw [allow4b_eq]
  have hS0 := ale_of_amountEq (add_zero_amountEq (a := amountMul ses sqfV))
  exact ale_trans (pos_add (pos_mul hses hsq) oas_pos_one) hS0.2
    (add_mono_right excess_nonneg)

theorem allow4b_le_4a (pe ses sqfV e : Amount)
    (hpe : Pos pe) (hses : Pos ses) (hsq : Pos sqfV)
    (hp0 : ale (Amount.ofInt 0) (amountMul pe sqfV))
    (he0 : ale (Amount.ofInt 0) e) :
    ale (allow4b ses sqfV pe e) (allow4a pe ses sqfV) := by
  rw [allow4b_eq, allow4a_eq]
  have hex : ale (amountExcess (amountMul pe sqfV) (amountMul ⟨3, 4⟩ e)) (amountMul pe sqfV) :=
    excess_le_left hp0 (mul_nonneg (oas_rate_nonneg (by omega)) he0)
  have hadd := add_mono_right (a := amountExcess (amountMul pe sqfV) (amountMul ⟨3, 4⟩ e))
    (b := amountMul pe sqfV) (c := amountMul ses sqfV) hex
  have hcomm := ale_of_amountEq (oas_add_comm_amountEq (a := amountMul ses sqfV) (b := amountMul pe sqfV))
  exact ale_trans (pos_add (pos_mul hses hsq) (pos_mul hpe hsq)) hadd hcomm.1

theorem allow4b_antitone_income (ses sqfV pe : Amount)
    (hpe : Pos pe) (hsq : Pos sqfV) :
    Antitone (allow4b ses sqfV pe) := by
  intro x y hx _ hxy
  rw [allow4b_eq, allow4b_eq]
  exact add_mono_right
    (excess_anti_right (pos_mul hpe hsq)
      (pos_mul (oas_pos_lit (by omega)) hx)
      (mul_mono_right (oas_rate_nonneg (by omega)) hxy))

theorem allow4c_antitone_ris (ses sqfV : Amount) :
    Antitone (allow4c ses sqfV) := by
  intro x y _ _ hxy
  rw [allow4c_eq, allow4c_eq]
  exact sub_anti_right (mul_mono_right (oas_rate_nonneg (by omega)) hxy)

theorem sup22_2_antitone_rji (se fmp mp sqfP : Amount) :
    Antitone (sup22_2 se fmp mp sqfP) := by
  intro x y _ _ hxy
  rw [sup22_2_eq, sup22_2_eq]
  exact sub_anti_right (mul_mono_right (oas_rate_nonneg (by omega)) hxy)

/-! ## 7: Top-up C floors & monotonicity (ss. 22.1(1)–(3)) -/

theorem topUp1_antitone_c (sqfP : Amount) : Antitone (topUp1 sqfP) := by
  intro x y _ _ hxy
  rw [topUp1_eq, topUp1_eq]
  exact sub_anti_right (mul_mono_right (oas_rate_nonneg (by omega)) hxy)

theorem topUp1C_nonneg (incP incS : Amount) :
    ale (Amount.ofInt 0) (topUp1C incP incS) := by
  rw [topUp1C_eq]
  exact mul_nonneg (oas_rate_nonneg (by omega)) excess_nonneg

theorem topUp1C_monotone_incP (incS : Amount) (hs : Pos incS) :
    Monotone (fun incP => topUp1C incP incS) := by
  intro x y _ hy hxy
  dsimp only
  rw [topUp1C_eq, topUp1C_eq]
  exact mul_mono_right (oas_rate_nonneg (by omega))
    (excess_mono_left (pos_add hy hs) (oas_pos_lit (by omega)) (add_mono_left hxy))

theorem topUp1C_monotone_incS (incP : Amount) (hp : Pos incP) :
    Monotone (topUp1C incP) := by
  intro x y _ hy hxy
  rw [topUp1C_eq, topUp1C_eq]
  exact mul_mono_right (oas_rate_nonneg (by omega))
    (excess_mono_left (pos_add hp hy) (oas_pos_lit (by omega)) (add_mono_right hxy))

theorem topUp3C_nonneg : Floor topUp3C := by
  intro incV
  rw [topUp3C_eq]
  exact mul_nonneg (oas_rate_nonneg (by omega)) excess_nonneg

/-! ## 8: Earnings exemption cap (`OAS-2-INC-B1`), monthly income, and floors -/

/-- `OAS-2-INC-B1` (s. 2 income, para. (b.1)): the combined employment and
    self-employment earnings exemption never exceeds `$10,000`
    (`min($5,000, ...) + min($5,000, ...) ≤ $10,000`). -/
theorem incB1_le_10000 (empRed seRed : Amount)
    (hemp : Pos empRed) (hse : Pos seRed) :
    ale (incB1 empRed seRed) ⟨10000, 1⟩ := by
  rw [incB1_eq]
  have hpos_sum : Pos (amountAdd empRed (amountMax ⟨0, 1⟩ seRed)) :=
    pos_add hemp (pos_max oas_pos_one hse)
  have hpos_r : Pos (amountMin ⟨5000, 1⟩ (amountMul ⟨1, 2⟩
      (amountExcess (amountAdd empRed (amountMax ⟨0, 1⟩ seRed)) ⟨5000, 1⟩))) :=
    pos_min (oas_pos_lit (by omega))
      (pos_mul (oas_pos_lit (by omega))
        (pos_excess hpos_sum (oas_pos_lit (by omega))))
  have hstep1 : ale (amountAdd
      (amountMin ⟨5000, 1⟩ (amountAdd empRed (amountMax ⟨0, 1⟩ seRed)))
      (amountMin ⟨5000, 1⟩ (amountMul ⟨1, 2⟩
        (amountExcess (amountAdd empRed (amountMax ⟨0, 1⟩ seRed)) ⟨5000, 1⟩))))
      (amountAdd ⟨5000, 1⟩ (amountMin ⟨5000, 1⟩ (amountMul ⟨1, 2⟩
        (amountExcess (amountAdd empRed (amountMax ⟨0, 1⟩ seRed)) ⟨5000, 1⟩)))) :=
    add_mono_left min_le_left
  have hstep2 : ale (amountAdd ⟨5000, 1⟩ (amountMin ⟨5000, 1⟩ (amountMul ⟨1, 2⟩
        (amountExcess (amountAdd empRed (amountMax ⟨0, 1⟩ seRed)) ⟨5000, 1⟩))))
      (amountAdd ⟨5000, 1⟩ ⟨5000, 1⟩) :=
    add_mono_right min_le_left
  have hadd := ale_trans (pos_add (oas_pos_lit (by omega)) hpos_r) hstep1 hstep2
  exact ale_trans (pos_add (oas_pos_lit (by omega)) (oas_pos_lit (by omega)))
    hadd (by show (5000 * 1 + 5000 * 1 : Int) * 1 ≤ 10000 * ((1 * 1 : Nat) : Int); omega)

theorem mji_nonneg (incP incS : Amount)
    (hp : ale (Amount.ofInt 0) incP) (hs : ale (Amount.ofInt 0) incS) :
    ale (Amount.ofInt 0) (mji incP incS) := by
  rw [mji_eq]
  exact mul_nonneg (oas_rate_nonneg (by omega)) (oas_add_nonneg hp hs)

theorem mji_monotone_incP (incS : Amount) :
    Monotone (fun incP => mji incP incS) := by
  intro x y _ _ hxy
  dsimp only
  rw [mji_eq, mji_eq]
  exact mul_mono_right (oas_rate_nonneg (by omega)) (add_mono_left hxy)

theorem mis_nonneg (incV : Amount) (hv : ale (Amount.ofInt 0) incV) :
    ale (Amount.ofInt 0) (mis incV) := by
  rw [mis_eq]
  exact mul_nonneg (oas_rate_nonneg (by omega)) hv

theorem mis_monotone : Monotone mis := by
  intro x y _ _ hxy
  rw [mis_eq, mis_eq]
  exact mul_mono_right (oas_rate_nonneg (by omega)) hxy

theorem rji_monotone_mji (thr : Amount) : Monotone (fun m => rji m thr) := by
  intro x y _ _ hxy; exact sub_mono_left hxy

theorem rji_antitone_thr (m : Amount) : Antitone (rji m) := by
  intro x y _ _ hxy; exact sub_anti_right hxy

theorem ris_monotone_mis (thr : Amount) : Monotone (fun m => ris m thr) := by
  intro x y _ _ hxy; exact sub_mono_left hxy

theorem ris_antitone_thr (m : Amount) : Antitone (ris m) := by
  intro x y _ _ hxy; exact sub_anti_right hxy

theorem reinstate6_monotone_sup (allowS : Amount) :
    Monotone (fun s => reinstate6 s allowS) := by
  intro x y _ _ hxy; exact sub_mono_left hxy

theorem reinstate6_antitone_allow (sup : Amount) :
    Antitone (reinstate6 sup) := by
  intro x y _ _ hxy; exact sub_anti_right hxy

/-- `OAS-22-4.3` (s. 22(4.3)): survivor supplement equivalent never falls
    below the preceding quarter's value (no-decrease guarantee). -/
theorem sesFloor_ge_prev (sesPrevQ cpiRatio : Amount) :
    ale sesPrevQ (sesFloor sesPrevQ cpiRatio) := by
  rw [sesFloor_eq]; exact oas_max_ge_right

theorem sesFloor_ge_indexed (sesPrevQ cpiRatio : Amount) :
    ale (amountMul sesPrevQ cpiRatio) (sesFloor sesPrevQ cpiRatio) := by
  rw [sesFloor_eq]; exact oas_max_ge_left

/-! ## 9: Variable isolation (`UsesOnly`) -/

theorem usesOnly_OAS_2_INC_B1 :
    UsesOnly (ruleFormula rule_OAS_2_INC_B1) ["empRed", "seRed"] := rfl

theorem usesOnly_OAS_22_3_b :
    UsesOnly (ruleFormula rule_OAS_22_3_b) ["se", "sqfS", "pe", "mjiR4down"] := rfl

theorem usesOnly_OAS_22_4_c :
    UsesOnly (ruleFormula rule_OAS_22_4_c) ["ses", "sqfV", "risR2down"] := rfl

theorem usesOnly_OAS_22_1_3 :
    UsesOnly (ruleFormula rule_OAS_22_1_3) ["sqfV", "cR4down"] := rfl

end CaLaw.Rules.OasAllowance
