import CaLaw.Rules.CppContributions
import CaLaw.Rules.Properties

/-!
# CaLaw.Rules.CppContributionsProperties: contribution formula
properties, proved over the full input range

Full-range constructive Lean 4 kernel proofs over all 26 typed formulas in
`CaLaw.Rules.CppContributions` (Canada Pension Plan, C-8, Part I ss. 5 to 41,
block `cpp-contributions`), using `CaLaw.Rules.Properties` and guided by
Machinery M2 (`tools/candidate_invariants.py`, 36 candidates).

All proofs are constructive over genuine quantities (`Pos`, positive
denominators) with no placeholders or unverified tactics.

Properties proved here:

1. **Maximum contributory earnings (`CPP-16`, s. 16):**
   - Bounded above by `maxPE` (`maxContribCalc_le_maxPE`), non-negative
     when `basicEx ≤ maxPE` (`maxContribCalc_nonneg`), monotone in `maxPE`,
     and antitone in `basicEx`.
2. **Employee & employer base and first additional contributions
   (`CPP-8-1`, `CPP-8-1.1`, `CPP-9-1`, `CPP-9-1.1`):**
   - Upper bound `rate * maxContrib` (`empBase_le_rate_mul_cap`,
     `empFirst_le_rate_mul_cap`), monotonicity in contributory salary and
     wages, antitonicity in prescribed exemption and provincial share, and
     structural employer/employee parity at equal rates.
3. **Employee, employer, and self-employed second additional contributions
   (`CPP-8-1.2`, `CPP-9-1.2`, `CPP-10-1.2`):**
   - Zero below the YMPE when no prior/provincial offset applies
     (`empSecond_zero_below_ympe`, `seSecond_zero_below_ympe`),
     monotonicity in earnings, antitonicity in provincial/salary offsets,
     and tier cap `rate * excess(addlMaxPE, maxPE)`.
4. **Self-employed base and first additional contributions
   (`CPP-10-1`, `CPP-10-1.1`):**
   - Full-range monotonicity in contributory self-employed earnings
     (`seBase_monotone_cse`, `seFirst_monotone_cse`), monotonicity in
     aggregate salary/wages exemption deducted, antitonicity in salary/wages
     and provincial offsets, and `rate * maxContrib` upper bounds.
5. **Overpayment & excess-payment deemed non-deduction
   (`CPP-8-3`, `CPP-21.01-2`):**
   - Upper bounds by each `lesser` branch, monotonicity, and antitonicity.
6. **Prorated provincial remainders (`CPP-8-6`, `CPP-8-7`, `CPP-8-10`,
   `CPP-8-11`):**
   - Monotonicity in total base and antitonicity in prorated portion.
7. **Monthly prorations (`CPP-13-1A`, `CPP-17A`, `CPP-17.1A`, `CPP-19A`):**
   - Non-negativity on non-negative inputs and monotonicity in both the
     annual quantity and the month count.
8. **YAMPE & fixed Year's Basic Exemption (`CPP-18.1-1A`, `CPP-18.1-1B`,
   `CPP-20-2`):**
   - `yampe2025_ge_yampe2024`, non-negativity, monotonicity, `≥ ympe`
     dominance (`107%`, `114%`), and non-negativity of `$3,500` YBE.
9. **Instalments & farmer/fisher limitation (`CPP-33-2`, `CPP-33-3`,
   `CPP-34-3`):**
   - Non-negativity, monotonicity, quarterly ≤ farmer/fisher (`1/4 ≤ 2/3`),
     and all three upper bounds and monotone directions on `least34_3`.
10. **Variable isolation (`UsesOnly`):** verified on core contribution,
    YAMPE, and instalment formulas.

Note on prose-only provisions: ratio computations involving division by a
variable (ss. 8(2), 8(4), 8(5), 8(8), 8(9), 15, 15.1, and 15.2) are carried
in prose in `CppContributions` rather than as typed `Expr` formulas, so no
formula property is stated for them.
-/

namespace CaLaw.Rules.CppContributionsProperties

open CaLaw.Rules
open CaLaw.Rules.CppContributions

private theorem pos_ofInt (n : Int) : Pos (Amount.ofInt n) := Nat.one_pos

private theorem ale_zero_lit {n : Int} {d : Nat} (hn : 0 ≤ n) :
    ale (Amount.ofInt 0) (⟨n, d⟩ : Amount) := by
  show (0 : Int) * (d : Int) ≤ n * (1 : Int)
  simpa using hn

private theorem sub_zero_right_eq {a : Amount} :
    amountEq (amountSub a (Amount.ofInt 0)) a = true := by
  rw [amountEq_iff]
  have hcast : ((1 : Nat) : Int) = 1 := rfl
  simp only [amountSub, natCast_mul', Amount.ofInt, hcast,
    Int.mul_one, Int.zero_mul, Int.sub_zero]

private theorem mul_zero_amountEq {r : Amount} :
    amountEq (amountMul r (Amount.ofInt 0)) (Amount.ofInt 0) = true := by
  rw [amountEq_iff]
  have hcast : ((1 : Nat) : Int) = 1 := rfl
  simp only [amountMul, natCast_mul', Amount.ofInt, hcast,
    Int.mul_zero, Int.zero_mul, Int.mul_one]

private theorem amountEq_of_ale {a b : Amount} (h1 : ale a b)
    (h2 : ale b a) : amountEq a b = true := by
  rw [amountEq_iff]
  have h1' : a.num * (b.den : Int) ≤ b.num * (a.den : Int) := h1
  have h2' : b.num * (a.den : Int) ≤ a.num * (b.den : Int) := h2
  omega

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

private theorem add_nonneg {a b : Amount}
    (ha : ale (Amount.ofInt 0) a) (hb : ale (Amount.ofInt 0) b) :
    ale (Amount.ofInt 0) (amountAdd a b) := by
  have ha0 : (0 : Int) ≤ a.num := ale_zero_iff.mp ha
  have hb0 : (0 : Int) ≤ b.num := ale_zero_iff.mp hb
  apply ale_zero_iff.mpr
  show (0 : Int) ≤ a.num * (b.den : Int) + b.num * (a.den : Int)
  exact Int.add_nonneg
    (Int.mul_nonneg ha0 (Int.natCast_nonneg b.den))
    (Int.mul_nonneg hb0 (Int.natCast_nonneg a.den))

private theorem add_zero_zero_eq :
    amountEq (amountAdd (Amount.ofInt 0) (Amount.ofInt 0)) (Amount.ofInt 0) = true := by
  decide

-- ============================================================================
-- Named evaluators for typed formulas without existing wrappers
-- ============================================================================

def empFirst (rateFirstEmp csw exemptPrescribed maxContrib provFirstSW : Amount) : Amount :=
  evalExpr [("rateFirstEmp", rateFirstEmp), ("csw", csw),
            ("exemptPrescribed", exemptPrescribed), ("maxContrib", maxContrib),
            ("provFirstSW", provFirstSW)] (ruleFormula rule_CPP_8_1_1)

def erBase (rateEr csw exemptPrescribed maxContrib provBaseSW : Amount) : Amount :=
  evalExpr [("rateEr", rateEr), ("csw", csw),
            ("exemptPrescribed", exemptPrescribed), ("maxContrib", maxContrib),
            ("provBaseSW", provBaseSW)] (ruleFormula rule_CPP_9_1)

def erFirst (rateFirstEr csw exemptPrescribed maxContrib provFirstSW : Amount) : Amount :=
  evalExpr [("rateFirstEr", rateFirstEr), ("csw", csw),
            ("exemptPrescribed", exemptPrescribed), ("maxContrib", maxContrib),
            ("provFirstSW", provFirstSW)] (ruleFormula rule_CPP_9_1_1)

def erSecond (rateSecondEr csw addlMaxPE maxPE provSecondSW : Amount) : Amount :=
  evalExpr [("rateSecondEr", rateSecondEr), ("csw", csw),
            ("addlMaxPE", addlMaxPE), ("maxPE", maxPE),
            ("provSecondSW", provSecondSW)] (ruleFormula rule_CPP_9_1_2)

def seFirst (rateFirstSe cse basicEx aggExDed maxContrib swFirstMade provFirstSW : Amount) : Amount :=
  evalExpr [("rateFirstSe", rateFirstSe), ("cse", cse), ("basicEx", basicEx),
            ("aggExDed", aggExDed), ("maxContrib", maxContrib),
            ("swFirstMade", swFirstMade), ("provFirstSW", provFirstSW)] (ruleFormula rule_CPP_10_1_1)

def seSecond (rateSecondSe cse addlMaxPE maxPE swSecondMade provSecondSW : Amount) : Amount :=
  evalExpr [("rateSecondSe", rateSecondSe), ("cse", cse),
            ("addlMaxPE", addlMaxPE), ("maxPE", maxPE),
            ("swSecondMade", swSecondMade), ("provSecondSW", provSecondSW)] (ruleFormula rule_CPP_10_1_2)

def proratedProvMCE (maxContrib proratedMCE5 : Amount) : Amount :=
  evalExpr [("maxContrib", maxContrib), ("proratedMCE5", proratedMCE5)] (ruleFormula rule_CPP_8_7)

def proratedProvAMPE (addlMaxPE proratedAMPE8 : Amount) : Amount :=
  evalExpr [("addlMaxPE", addlMaxPE), ("proratedAMPE8", proratedAMPE8)] (ruleFormula rule_CPP_8_10)

def proratedProvMPE (maxPE proratedMPE9 : Amount) : Amount :=
  evalExpr [("maxPE", maxPE), ("proratedMPE9", proratedMPE9)] (ruleFormula rule_CPP_8_11)

def propYMPE (ympe months : Amount) : Amount :=
  evalExpr [("ympe", ympe), ("months", months)] (ruleFormula rule_CPP_17A)

def propYAMPE (yampe months : Amount) : Amount :=
  evalExpr [("yampe", yampe), ("months", months)] (ruleFormula rule_CPP_17_1A)

def propYBE (ybe months : Amount) : Amount :=
  evalExpr [("ybe", ybe), ("months", months)] (ruleFormula rule_CPP_19A)

/-! ## 1. Maximum contributory earnings (s. 16) -/

private theorem maxContribCalc_unfold (p e : Amount) :
    maxContribCalc p e = amountSub p e := rfl

/-- Maximum contributory earnings never exceed the Year's
Maximum Pensionable Earnings when the exemption is
non-negative. -/
theorem maxContribCalc_le_maxPE {p e : Amount} (hpP : Pos p)
    (he0 : ale (Amount.ofInt 0) e) :
    ale (maxContribCalc p e) p := by
  rw [maxContribCalc_unfold]
  have h1 : ale (amountSub p e) (amountSub p (Amount.ofInt 0)) :=
    sub_anti_right he0
  have hsz := ale_of_amountEq (sub_zero_right_eq (a := p))
  exact ale_trans (pos_sub hpP (pos_ofInt 0)) h1 hsz.1

/-- Maximum contributory earnings are non-negative whenever the
exemption does not exceed the maximum pensionable earnings. -/
theorem maxContribCalc_nonneg {p e : Amount} (hle : ale e p) :
    ale (Amount.ofInt 0) (maxContribCalc p e) := by
  rw [maxContribCalc_unfold]
  exact sub_nonneg_of_le hle

theorem maxContribCalc_monotone_maxPE (e : Amount) :
    Monotone (fun p => maxContribCalc p e) := by
  intro x y _ _ hxy
  dsimp only
  rw [maxContribCalc_unfold, maxContribCalc_unfold]
  exact sub_mono_left hxy

theorem maxContribCalc_antitone_basicEx (p : Amount) :
    Antitone (maxContribCalc p) := by
  intro x y _ _ hxy
  rw [maxContribCalc_unfold, maxContribCalc_unfold]
  exact sub_anti_right hxy

/-! ## 2. Second additional band is zero below the YMPE (s. 8(1.2)) -/

private theorem empSecond_unfold (r csw a m pv : Amount) :
    empSecond r csw a m pv =
      amountMul r
        (amountSub (amountExcess (amountMin csw a) m) pv) := rfl

/-- No second additional contribution is payable on salary and
wages at or below the Year's Maximum Pensionable Earnings, when
no provincial second additional amount applies. -/
theorem empSecond_zero_below_ympe {r csw a m : Amount}
    (hrP : Pos r) (hr0 : ale (Amount.ofInt 0) r)
    (hcP : Pos csw) (haP : Pos a) (hmP : Pos m)
    (hle : ale csw m) :
    amountEq (empSecond r csw a m (Amount.ofInt 0))
      (Amount.ofInt 0) = true := by
  rw [empSecond_unfold]
  have hmin : ale (amountMin csw a) m :=
    ale_trans hcP min_le_left hle
  have hex := ale_of_amountEq (excess_eq_zero hmin)
  have hsz := ale_of_amountEq (sub_zero_right_eq
    (a := amountExcess (amountMin csw a) m))
  have hsub : amountEq
      (amountSub (amountExcess (amountMin csw a) m) (Amount.ofInt 0))
      (Amount.ofInt 0) = true :=
    amountEq_of_ale
      (ale_trans (pos_excess (pos_min hcP haP) hmP) hsz.1 hex.1)
      (ale_trans (pos_excess (pos_min hcP haP) hmP) hex.2 hsz.2)
  have hmul := ale_of_amountEq (mul_zero_amountEq (r := r))
  have hsub2 := ale_of_amountEq hsub
  have hstep : ale (amountMul r
        (amountSub (amountExcess (amountMin csw a) m) (Amount.ofInt 0)))
      (Amount.ofInt 0) :=
    ale_trans (pos_mul hrP (pos_ofInt 0))
      (mul_mono_right hr0 hsub2.1) hmul.1
  have hnn : ale (Amount.ofInt 0) (amountMul r
        (amountSub (amountExcess (amountMin csw a) m) (Amount.ofInt 0))) :=
    ale_trans (pos_mul hrP (pos_ofInt 0)) hmul.2
      (mul_mono_right hr0 hsub2.2)
  exact amountEq_of_ale hstep hnn

theorem empSecond_monotone_csw {r a m pv : Amount}
    (hr0 : ale (Amount.ofInt 0) r) (haP : Pos a) (hmP : Pos m) :
    Monotone (fun csw => empSecond r csw a m pv) := by
  intro x y hx hy hxy
  dsimp only
  rw [empSecond_unfold, empSecond_unfold]
  have hmin : ale (amountMin x a) (amountMin y a) := min_mono_left hx hxy
  have hex : ale (amountExcess (amountMin x a) m) (amountExcess (amountMin y a) m) :=
    excess_mono_left (pos_min hy haP) hmP hmin
  exact mul_mono_right hr0 (sub_mono_left hex)

theorem empSecond_antitone_prov {r csw a m : Amount}
    (hr0 : ale (Amount.ofInt 0) r) :
    Antitone (empSecond r csw a m) := by
  intro x y _ _ hxy
  rw [empSecond_unfold, empSecond_unfold]
  exact mul_mono_right hr0 (sub_anti_right hxy)

/-- `CPP-8-1.2`: second additional contribution never exceeds
    `rate * excess(addlMaxPE, maxPE)` whenever `provSecondSW ≥ 0`. -/
theorem empSecond_le_band_cap {r csw a m pv : Amount}
    (hr0 : ale (Amount.ofInt 0) r) (hcP : Pos csw) (haP : Pos a) (hmP : Pos m)
    (hpv0 : ale (Amount.ofInt 0) pv) :
    ale (empSecond r csw a m pv) (amountMul r (amountExcess a m)) := by
  rw [empSecond_unfold]
  have hex : ale (amountExcess (amountMin csw a) m) (amountExcess a m) :=
    excess_mono_left haP hmP min_le_right
  have hsub1 : ale (amountSub (amountExcess (amountMin csw a) m) pv)
                   (amountSub (amountExcess (amountMin csw a) m) (Amount.ofInt 0)) :=
    sub_anti_right hpv0
  have hsz := ale_of_amountEq (sub_zero_right_eq (a := amountExcess (amountMin csw a) m))
  have hsub2 : ale (amountSub (amountExcess (amountMin csw a) m) pv)
                   (amountExcess (amountMin csw a) m) :=
    ale_trans (pos_sub (pos_excess (pos_min hcP haP) hmP) (pos_ofInt 0)) hsub1 hsz.1
  have hband : ale (amountSub (amountExcess (amountMin csw a) m) pv) (amountExcess a m) :=
    ale_trans (pos_excess (pos_min hcP haP) hmP) hsub2 hex
  exact mul_mono_right hr0 hband

/-- `CPP-9-1.2` vs `CPP-8-1.2`: employer and employee second additional
    contribution formulas coincide identically at equal rates. -/
theorem erSecond_eq_empSecond (r csw a m pv : Amount) :
    erSecond r csw a m pv = empSecond r csw a m pv := rfl

/-! ## 3. YAMPE factors: 2025 is never below 2024 (s. 18.1(1)) -/

private theorem yampe2024_unfold (y : Amount) :
    yampe2024 y = amountMul ⟨107, 100⟩ y := rfl

private theorem yampe2025_unfold (y : Amount) :
    yampe2025 y = amountMul ⟨114, 100⟩ y := rfl

/-- On the same Year's Maximum Pensionable Earnings, the 2025
additional maximum (107% replaced by 114%) is never below the
2024 one, for non-negative earnings. -/
theorem yampe2025_ge_yampe2024 {y : Amount}
    (hy0 : ale (Amount.ofInt 0) y) :
    ale (yampe2024 y) (yampe2025 y) := by
  rw [yampe2024_unfold, yampe2025_unfold]
  have hy : (0 : Int) ≤ y.num := by
    have h := hy0
    simp only [Amount.ofInt, ale] at h
    omega
  show (amountMul ⟨107, 100⟩ y).num * ((amountMul ⟨114, 100⟩ y).den : Int)
      ≤ (amountMul ⟨114, 100⟩ y).num * ((amountMul ⟨107, 100⟩ y).den : Int)
  simp only [amountMul, natCast_mul']
  have hX : (0 : Int) ≤ y.num * (((100 : Nat) : Int) * (y.den : Int)) :=
    Int.mul_nonneg hy
      (Int.mul_nonneg (Int.natCast_nonneg _) (Int.natCast_nonneg _))
  have hstep := Int.mul_le_mul_of_nonneg_right
    (show (107 : Int) ≤ 114 by omega) hX
  have e1 : (107 : Int) * y.num * (((100 : Nat) : Int) * (y.den : Int))
      = 107 * (y.num * (((100 : Nat) : Int) * (y.den : Int))) := by ac_rfl
  have e2 : (114 : Int) * y.num * (((100 : Nat) : Int) * (y.den : Int))
      = 114 * (y.num * (((100 : Nat) : Int) * (y.den : Int))) := by ac_rfl
  rw [e1, e2]
  exact hstep

theorem yampe2024_nonneg {y : Amount} (hy0 : ale (Amount.ofInt 0) y) :
    ale (Amount.ofInt 0) (yampe2024 y) := by
  rw [yampe2024_unfold]
  exact mul_nonneg (ale_zero_lit (by omega)) hy0

theorem yampe2024_monotone : Monotone yampe2024 := by
  intro x y _ _ hxy
  rw [yampe2024_unfold, yampe2024_unfold]
  exact mul_mono_right (ale_zero_lit (by omega)) hxy

theorem yampe2024_ge_ympe {y : Amount} (hy0 : ale (Amount.ofInt 0) y) :
    ale y (yampe2024 y) := by
  rw [yampe2024_unfold]
  have hy : (0 : Int) ≤ y.num := ale_zero_iff.mp hy0
  have hden : (0 : Int) ≤ (y.den : Int) := Int.natCast_nonneg y.den
  show y.num * ((100 * y.den : Nat) : Int) ≤ (107 * y.num) * (y.den : Int)
  rw [Int.natCast_mul]
  have hmul : (0 : Int) ≤ y.num * (y.den : Int) := Int.mul_nonneg hy hden
  have h1 : y.num * (((100 : Nat) : Int) * (y.den : Int)) = 100 * (y.num * (y.den : Int)) := by
    have : ((100 : Nat) : Int) = 100 := rfl
    rw [this]; ac_rfl
  have h2 : (107 * y.num) * (y.den : Int) = 107 * (y.num * (y.den : Int)) := by ac_rfl
  rw [h1, h2]
  omega

theorem yampe2025_nonneg {y : Amount} (hy0 : ale (Amount.ofInt 0) y) :
    ale (Amount.ofInt 0) (yampe2025 y) := by
  rw [yampe2025_unfold]
  exact mul_nonneg (ale_zero_lit (by omega)) hy0

theorem yampe2025_monotone : Monotone yampe2025 := by
  intro x y _ _ hxy
  rw [yampe2025_unfold, yampe2025_unfold]
  exact mul_mono_right (ale_zero_lit (by omega)) hxy

theorem yampe2025_ge_ympe {y : Amount} (hyP : Pos y) (hy0 : ale (Amount.ofInt 0) y) :
    ale y (yampe2025 y) :=
  ale_trans (pos_mul (by show (0 : Nat) < 100; omega) hyP)
    (yampe2024_ge_ympe hy0) (yampe2025_ge_yampe2024 hy0)

theorem ybeFixed_nonneg : ale (Amount.ofInt 0) ybeFixed :=
  ale_zero_lit (by omega)

/-! ## 4. Employee & employer base and first additional contributions (ss. 8–9) -/

private theorem empBase_unfold (r csw e m pv : Amount) :
    empBase r csw e m pv =
      amountMul r (amountMin (amountSub csw e) (amountSub m pv)) := rfl

private theorem empFirst_unfold (r csw e m pv : Amount) :
    empFirst r csw e m pv =
      amountMul r (amountMin (amountSub csw e) (amountSub m pv)) := rfl

/-- The employee base contribution never exceeds the rate times
the employee's maximum contributory earnings. -/
theorem empBase_le_rate_mul_cap {r csw e m pv : Amount}
    (hr0 : ale (Amount.ofInt 0) r) (hmP : Pos m) (hpP : Pos pv)
    (hp0 : ale (Amount.ofInt 0) pv) :
    ale (empBase r csw e m pv) (amountMul r m) := by
  rw [empBase_unfold]
  have h1 : ale (amountMin (amountSub csw e) (amountSub m pv))
      (amountSub m pv) := min_le_right
  have h2 : ale (amountSub m pv) m := by
    have hstep : ale (amountSub m pv) (amountSub m (Amount.ofInt 0)) :=
      sub_anti_right hp0
    have hsz := ale_of_amountEq (sub_zero_right_eq (a := m))
    exact ale_trans (pos_sub hmP (pos_ofInt 0)) hstep hsz.1
  have hle : ale (amountMin (amountSub csw e) (amountSub m pv)) m :=
    ale_trans (pos_sub hmP hpP) h1 h2
  exact mul_mono_right hr0 hle

theorem empBase_monotone_csw {r e m pv : Amount}
    (hr0 : ale (Amount.ofInt 0) r) (heP : Pos e) :
    Monotone (fun csw => empBase r csw e m pv) := by
  intro x y hx _ hxy
  dsimp only
  rw [empBase_unfold, empBase_unfold]
  exact mul_mono_right hr0 (min_mono_left (pos_sub hx heP) (sub_mono_left hxy))

theorem empBase_antitone_exempt {r csw m pv : Amount}
    (hr0 : ale (Amount.ofInt 0) r) (hcP : Pos csw) :
    Antitone (fun e => empBase r csw e m pv) := by
  intro x y _ hy hxy
  dsimp only
  rw [empBase_unfold, empBase_unfold]
  exact mul_mono_right hr0 (min_mono_left (pos_sub hcP hy) (sub_anti_right hxy))

theorem empBase_antitone_prov {r csw e m : Amount}
    (hr0 : ale (Amount.ofInt 0) r) (hmP : Pos m) :
    Antitone (empBase r csw e m) := by
  intro x y _ hy hxy
  rw [empBase_unfold, empBase_unfold]
  exact mul_mono_right hr0 (min_mono_right (pos_sub hmP hy) (sub_anti_right hxy))

theorem empFirst_eq_empBase (r csw e m pv : Amount) :
    empFirst r csw e m pv = empBase r csw e m pv := rfl

theorem erBase_eq_empBase (r csw e m pv : Amount) :
    erBase r csw e m pv = empBase r csw e m pv := rfl

theorem erFirst_eq_empBase (r csw e m pv : Amount) :
    erFirst r csw e m pv = empBase r csw e m pv := rfl

theorem empFirst_le_rate_mul_cap {r csw e m pv : Amount}
    (hr0 : ale (Amount.ofInt 0) r) (hmP : Pos m) (hpP : Pos pv)
    (hp0 : ale (Amount.ofInt 0) pv) :
    ale (empFirst r csw e m pv) (amountMul r m) :=
  empBase_le_rate_mul_cap hr0 hmP hpP hp0

theorem empFirst_monotone_csw {r e m pv : Amount}
    (hr0 : ale (Amount.ofInt 0) r) (heP : Pos e) :
    Monotone (fun csw => empFirst r csw e m pv) :=
  empBase_monotone_csw hr0 heP

/-! ## 5. Self-employed base, first additional, and second additional contributions (s. 10) -/

private theorem seBase_unfold (r cse be agg m sw pv : Amount) :
    seBase r cse be agg m sw pv =
      amountMul r (amountMin (amountSub cse (amountExcess be agg))
                             (amountSub m (amountAdd sw pv))) := rfl

private theorem seFirst_unfold (r cse be agg m sw pv : Amount) :
    seFirst r cse be agg m sw pv =
      amountMul r (amountMin (amountSub cse (amountExcess be agg))
                             (amountSub m (amountAdd sw pv))) := rfl

private theorem seSecond_unfold (r cse a m sw pv : Amount) :
    seSecond r cse a m sw pv =
      amountMul r (amountSub (amountExcess (amountMin cse a) m) (amountAdd sw pv)) := rfl

/-- `CPP-10-1` (s. 10(1)): self-employed base contribution is monotone in
    contributory self-employed earnings over the full input range. -/
theorem seBase_monotone_cse {r be agg m sw pv : Amount}
    (hr0 : ale (Amount.ofInt 0) r) (hbeP : Pos be) (haggP : Pos agg) :
    Monotone (fun cse => seBase r cse be agg m sw pv) := by
  intro x y hx _ hxy
  dsimp only
  rw [seBase_unfold, seBase_unfold]
  exact mul_mono_right hr0
    (min_mono_left (pos_sub hx (pos_excess hbeP haggP)) (sub_mono_left hxy))

/-- `CPP-10-1` (s. 10(1)): self-employed base contribution is monotone in
    the aggregate salary/wages basic exemption already deducted (higher prior
    exemption shrinks unused basic exemption `excess(basicEx, aggExDed)`). -/
theorem seBase_monotone_aggExDed {r cse be m sw pv : Amount}
    (hr0 : ale (Amount.ofInt 0) r) (hcP : Pos cse) (hbeP : Pos be) :
    Monotone (fun agg => seBase r cse be agg m sw pv) := by
  intro x y hx _ hxy
  dsimp only
  rw [seBase_unfold, seBase_unfold]
  have hex : ale (amountExcess be y) (amountExcess be x) :=
    excess_anti_right hbeP hx hxy
  exact mul_mono_right hr0
    (min_mono_left (pos_sub hcP (pos_excess hbeP hx)) (sub_anti_right hex))

/-- `CPP-10-1` (s. 10(1)): antitone in prior salary/wages base contributions. -/
theorem seBase_antitone_swBaseMade {r cse be agg m pv : Amount}
    (hr0 : ale (Amount.ofInt 0) r) (hmP : Pos m) (hpvP : Pos pv) :
    Antitone (fun sw => seBase r cse be agg m sw pv) := by
  intro x y _ hy hxy
  dsimp only
  rw [seBase_unfold, seBase_unfold]
  exact mul_mono_right hr0
    (min_mono_right (pos_sub hmP (pos_add hy hpvP)) (sub_anti_right (add_mono_left hxy)))

/-- `CPP-10-1` (s. 10(1)): antitone in provincial base salary/wages contributions. -/
theorem seBase_antitone_provBaseSW {r cse be agg m sw : Amount}
    (hr0 : ale (Amount.ofInt 0) r) (hmP : Pos m) (hswP : Pos sw) :
    Antitone (seBase r cse be agg m sw) := by
  intro x y _ hy hxy
  rw [seBase_unfold, seBase_unfold]
  exact mul_mono_right hr0
    (min_mono_right (pos_sub hmP (pos_add hswP hy)) (sub_anti_right (add_mono_right hxy)))

/-- `CPP-10-1` (s. 10(1)): self-employed base contribution never exceeds
    `rateSe * maxContrib` whenever `swBaseMade ≥ 0` and `provBaseSW ≥ 0`. -/
theorem seBase_le_rate_mul_cap {r cse be agg m sw pv : Amount}
    (hr0 : ale (Amount.ofInt 0) r) (hmP : Pos m) (hswP : Pos sw) (hpvP : Pos pv)
    (hsw0 : ale (Amount.ofInt 0) sw) (hpv0 : ale (Amount.ofInt 0) pv) :
    ale (seBase r cse be agg m sw pv) (amountMul r m) := by
  rw [seBase_unfold]
  have h1 : ale (amountMin (amountSub cse (amountExcess be agg))
                           (amountSub m (amountAdd sw pv)))
                (amountSub m (amountAdd sw pv)) := min_le_right
  have h2 : ale (amountSub m (amountAdd sw pv)) m := by
    have hstep : ale (amountSub m (amountAdd sw pv)) (amountSub m (Amount.ofInt 0)) :=
      sub_anti_right (add_nonneg hsw0 hpv0)
    have hsz := ale_of_amountEq (sub_zero_right_eq (a := m))
    exact ale_trans (pos_sub hmP (pos_ofInt 0)) hstep hsz.1
  have hle := ale_trans (pos_sub hmP (pos_add hswP hpvP)) h1 h2
  exact mul_mono_right hr0 hle

theorem seFirst_eq_seBase (r cse be agg m sw pv : Amount) :
    seFirst r cse be agg m sw pv = seBase r cse be agg m sw pv := rfl

theorem seFirst_monotone_cse {r be agg m sw pv : Amount}
    (hr0 : ale (Amount.ofInt 0) r) (hbeP : Pos be) (haggP : Pos agg) :
    Monotone (fun cse => seFirst r cse be agg m sw pv) :=
  seBase_monotone_cse hr0 hbeP haggP

theorem seFirst_le_rate_mul_cap {r cse be agg m sw pv : Amount}
    (hr0 : ale (Amount.ofInt 0) r) (hmP : Pos m) (hswP : Pos sw) (hpvP : Pos pv)
    (hsw0 : ale (Amount.ofInt 0) sw) (hpv0 : ale (Amount.ofInt 0) pv) :
    ale (seFirst r cse be agg m sw pv) (amountMul r m) :=
  seBase_le_rate_mul_cap hr0 hmP hswP hpvP hsw0 hpv0

/-- `CPP-10-1.2` (s. 10(1.2)): self-employed second additional contribution
    is monotone in contributory self-employed earnings. -/
theorem seSecond_monotone_cse {r a m sw pv : Amount}
    (hr0 : ale (Amount.ofInt 0) r) (haP : Pos a) (hmP : Pos m) :
    Monotone (fun cse => seSecond r cse a m sw pv) := by
  intro x y hx hy hxy
  dsimp only
  rw [seSecond_unfold, seSecond_unfold]
  have hmin : ale (amountMin x a) (amountMin y a) := min_mono_left hx hxy
  have hex : ale (amountExcess (amountMin x a) m) (amountExcess (amountMin y a) m) :=
    excess_mono_left (pos_min hy haP) hmP hmin
  exact mul_mono_right hr0 (sub_mono_left hex)

/-- `CPP-10-1.2` (s. 10(1.2)): self-employed second additional contribution
    never exceeds `rate * excess(addlMaxPE, maxPE)` whenever `sw ≥ 0, pv ≥ 0`. -/
theorem seSecond_le_band_cap {r cse a m sw pv : Amount}
    (hr0 : ale (Amount.ofInt 0) r) (hcP : Pos cse) (haP : Pos a) (hmP : Pos m)
    (hsw0 : ale (Amount.ofInt 0) sw) (hpv0 : ale (Amount.ofInt 0) pv) :
    ale (seSecond r cse a m sw pv) (amountMul r (amountExcess a m)) := by
  rw [seSecond_unfold]
  have hex : ale (amountExcess (amountMin cse a) m) (amountExcess a m) :=
    excess_mono_left haP hmP min_le_right
  have hsub1 : ale (amountSub (amountExcess (amountMin cse a) m) (amountAdd sw pv))
                   (amountSub (amountExcess (amountMin cse a) m) (Amount.ofInt 0)) :=
    sub_anti_right (add_nonneg hsw0 hpv0)
  have hsz := ale_of_amountEq (sub_zero_right_eq (a := amountExcess (amountMin cse a) m))
  have hsub2 := ale_trans (pos_sub (pos_excess (pos_min hcP haP) hmP) (pos_ofInt 0)) hsub1 hsz.1
  exact mul_mono_right hr0 (ale_trans (pos_excess (pos_min hcP haP) hmP) hsub2 hex)

/-- `CPP-10-1.2` (s. 10(1.2)): zero whenever `cse ≤ maxPE` and no prior
    salary/wages or provincial second additional offsets apply. -/
theorem seSecond_zero_below_ympe {r cse a m : Amount}
    (hrP : Pos r) (hr0 : ale (Amount.ofInt 0) r)
    (hcP : Pos cse) (haP : Pos a) (hmP : Pos m)
    (hle : ale cse m) :
    amountEq (seSecond r cse a m (Amount.ofInt 0) (Amount.ofInt 0))
      (Amount.ofInt 0) = true := by
  rw [seSecond_unfold]
  have hmin : ale (amountMin cse a) m := ale_trans hcP min_le_left hle
  have hex := ale_of_amountEq (excess_eq_zero hmin)
  have hzz := ale_of_amountEq add_zero_zero_eq
  have hsub_le : ale (amountSub (amountExcess (amountMin cse a) m)
                                (amountAdd (Amount.ofInt 0) (Amount.ofInt 0)))
                     (amountSub (amountExcess (amountMin cse a) m) (Amount.ofInt 0)) :=
    sub_anti_right hzz.2
  have hsub_ge : ale (amountSub (amountExcess (amountMin cse a) m) (Amount.ofInt 0))
                     (amountSub (amountExcess (amountMin cse a) m)
                                (amountAdd (Amount.ofInt 0) (Amount.ofInt 0))) :=
    sub_anti_right hzz.1
  have hsz := ale_of_amountEq (sub_zero_right_eq (a := amountExcess (amountMin cse a) m))
  have hpos_ex : Pos (amountExcess (amountMin cse a) m) := pos_excess (pos_min hcP haP) hmP
  have hpos_sub0 : Pos (amountSub (amountExcess (amountMin cse a) m) (Amount.ofInt 0)) :=
    pos_sub hpos_ex (pos_ofInt 0)
  have h1 : ale (amountSub (amountExcess (amountMin cse a) m)
                           (amountAdd (Amount.ofInt 0) (Amount.ofInt 0))) (Amount.ofInt 0) :=
    ale_trans hpos_ex (ale_trans hpos_sub0 hsub_le hsz.1) hex.1
  have h2 : ale (Amount.ofInt 0)
                (amountSub (amountExcess (amountMin cse a) m)
                           (amountAdd (Amount.ofInt 0) (Amount.ofInt 0))) :=
    ale_trans hpos_sub0 (ale_trans hpos_ex hex.2 hsz.2) hsub_ge
  have hmul := ale_of_amountEq (mul_zero_amountEq (r := r))
  exact amountEq_of_ale
    (ale_trans (pos_mul hrP (pos_ofInt 0)) (mul_mono_right hr0 h1) hmul.1)
    (ale_trans (pos_mul hrP (pos_ofInt 0)) hmul.2 (mul_mono_right hr0 h2))

/-! ## 6. Overpayment & excess payment (ss. 8(3), 21.01(2)) -/

private theorem overpayment_unfold (ded share ex : Amount) :
    overpayment ded share ex = amountMin (amountSub ded share) ex := rfl

private theorem excess21_unfold (amt agg would : Amount) :
    excess21 amt agg would = amountMin amt (amountSub agg would) := rfl

theorem overpayment_le_excessAmt (ded share ex : Amount) :
    ale (overpayment ded share ex) ex := by
  rw [overpayment_unfold]; exact min_le_right

theorem overpayment_le_diff (ded share ex : Amount) :
    ale (overpayment ded share ex) (amountSub ded share) := by
  rw [overpayment_unfold]; exact min_le_left

theorem overpayment_monotone_deducted (share ex : Amount) (hsP : Pos share) :
    Monotone (fun ded => overpayment ded share ex) := by
  intro x y hx _ hxy
  dsimp only
  rw [overpayment_unfold, overpayment_unfold]
  exact min_mono_left (pos_sub hx hsP) (sub_mono_left hxy)

theorem overpayment_antitone_share (ded ex : Amount) (hdP : Pos ded) :
    Antitone (fun share => overpayment ded share ex) := by
  intro x y _ hy hxy
  dsimp only
  rw [overpayment_unfold, overpayment_unfold]
  exact min_mono_left (pos_sub hdP hy) (sub_anti_right hxy)

theorem overpayment_monotone_excessAmt (ded share : Amount) :
    Monotone (overpayment ded share) := by
  intro x y hx _ hxy
  rw [overpayment_unfold, overpayment_unfold]
  exact min_mono_right hx hxy

theorem excess21_le_amtDeducted (amt agg would : Amount) :
    ale (excess21 amt agg would) amt := by
  rw [excess21_unfold]; exact min_le_left

theorem excess21_le_diff (amt agg would : Amount) :
    ale (excess21 amt agg would) (amountSub agg would) := by
  rw [excess21_unfold]; exact min_le_right

theorem excess21_monotone_amt (agg would : Amount) :
    Monotone (fun amt => excess21 amt agg would) := by
  intro x y hx _ hxy
  dsimp only
  rw [excess21_unfold, excess21_unfold]
  exact min_mono_left hx hxy

theorem excess21_monotone_agg (amt would : Amount) (hwP : Pos would) :
    Monotone (fun agg => excess21 amt agg would) := by
  intro x y hx _ hxy
  dsimp only
  rw [excess21_unfold, excess21_unfold]
  exact min_mono_right (pos_sub hx hwP) (sub_mono_left hxy)

theorem excess21_antitone_would (amt agg : Amount) (haP : Pos agg) :
    Antitone (excess21 amt agg) := by
  intro x y _ hy hxy
  rw [excess21_unfold, excess21_unfold]
  exact min_mono_right (pos_sub haP hy) (sub_anti_right hxy)

/-! ## 7. Prorated provincial remainders (ss. 8(6), 8(7), 8(10), 8(11)) -/

theorem proratedProvBE_monotone_basicEx (pror : Amount) :
    Monotone (fun be => proratedProvBE be pror) := by
  intro x y _ _ hxy; exact sub_mono_left hxy

theorem proratedProvBE_antitone_prorated (be : Amount) :
    Antitone (proratedProvBE be) := by
  intro x y _ _ hxy; exact sub_anti_right hxy

theorem proratedProvMCE_monotone_maxContrib (pror : Amount) :
    Monotone (fun mc => proratedProvMCE mc pror) := by
  intro x y _ _ hxy; exact sub_mono_left hxy

theorem proratedProvMCE_antitone_prorated (mc : Amount) :
    Antitone (proratedProvMCE mc) := by
  intro x y _ _ hxy; exact sub_anti_right hxy

theorem proratedProvAMPE_monotone_addlMaxPE (pror : Amount) :
    Monotone (fun am => proratedProvAMPE am pror) := by
  intro x y _ _ hxy; exact sub_mono_left hxy

theorem proratedProvAMPE_antitone_prorated (am : Amount) :
    Antitone (proratedProvAMPE am) := by
  intro x y _ _ hxy; exact sub_anti_right hxy

theorem proratedProvMPE_monotone_maxPE (pror : Amount) :
    Monotone (fun mp => proratedProvMPE mp pror) := by
  intro x y _ _ hxy; exact sub_mono_left hxy

theorem proratedProvMPE_antitone_prorated (mp : Amount) :
    Antitone (proratedProvMPE mp) := by
  intro x y _ _ hxy; exact sub_anti_right hxy

/-! ## 8. Monthly prorations (ss. 13(1)(a), 17(a), 17.1(a), 19(a)) -/

private theorem propCSE_unfold (a m : Amount) :
    propCSE a m = amountMul a (amountMul ⟨1, 12⟩ m) := rfl

theorem propCSE_nonneg {a m : Amount}
    (ha : ale (Amount.ofInt 0) a) (hm : ale (Amount.ofInt 0) m) :
    ale (Amount.ofInt 0) (propCSE a m) := by
  rw [propCSE_unfold]
  exact mul_nonneg ha (mul_nonneg (ale_zero_lit (by omega)) hm)

theorem propCSE_monotone_earnings {m : Amount} (hm : ale (Amount.ofInt 0) m) :
    Monotone (fun a => propCSE a m) := by
  intro x y _ _ hxy
  dsimp only
  rw [propCSE_unfold, propCSE_unfold]
  exact mul_mono_left (mul_nonneg (ale_zero_lit (by omega)) hm) hxy

theorem propCSE_monotone_months {a : Amount} (ha : ale (Amount.ofInt 0) a) :
    Monotone (propCSE a) := by
  intro x y _ _ hxy
  rw [propCSE_unfold, propCSE_unfold]
  exact mul_mono_right ha (mul_mono_right (ale_zero_lit (by omega)) hxy)

theorem propYMPE_eq_propCSE (a m : Amount) : propYMPE a m = propCSE a m := rfl
theorem propYAMPE_eq_propCSE (a m : Amount) : propYAMPE a m = propCSE a m := rfl
theorem propYBE_eq_propCSE (a m : Amount) : propYBE a m = propCSE a m := rfl

/-! ## 9. Instalments & farmer/fisher limitation (ss. 33(2), 33(3), 34(3)) -/

private theorem instalFisher_unfold (e : Amount) :
    instalFisher e = amountMul ⟨2, 3⟩ e := rfl

private theorem instalQuarter_unfold (e : Amount) :
    instalQuarter e = amountMul ⟨1, 4⟩ e := rfl

private theorem least34_3_unfold (req prev notc : Amount) :
    least34_3 req prev notc =
      amountMin (amountMin (amountSub req ⟨40, 1⟩) prev) notc := rfl

theorem instalFisher_nonneg {e : Amount} (he : ale (Amount.ofInt 0) e) :
    ale (Amount.ofInt 0) (instalFisher e) :=
  mul_nonneg (ale_zero_lit (by omega)) he

theorem instalFisher_monotone : Monotone instalFisher := by
  intro x y _ _ hxy
  exact mul_mono_right (ale_zero_lit (by omega)) hxy

theorem instalQuarter_nonneg {e : Amount} (he : ale (Amount.ofInt 0) e) :
    ale (Amount.ofInt 0) (instalQuarter e) :=
  mul_nonneg (ale_zero_lit (by omega)) he

theorem instalQuarter_monotone : Monotone instalQuarter := by
  intro x y _ _ hxy
  exact mul_mono_right (ale_zero_lit (by omega)) hxy

/-- `CPP-33-3` vs `CPP-33-2`: a single quarterly instalment (`1/4`) never
    exceeds the farmer/fisher instalment (`2/3`) on any non-negative estimate. -/
theorem instalQuarter_le_instalFisher {e : Amount} (he : ale (Amount.ofInt 0) e) :
    ale (instalQuarter e) (instalFisher e) := by
  rw [instalQuarter_unfold, instalFisher_unfold]
  exact mul_mono_left he (by show (1 : Int) * 3 ≤ 2 * 4; omega)

theorem least34_3_le_noticeAmt (req prev notc : Amount) :
    ale (least34_3 req prev notc) notc := by
  rw [least34_3_unfold]; exact min_le_right

theorem least34_3_le_prevContrib {req prev notc : Amount}
    (hrP : Pos req) (hpP : Pos prev) :
    ale (least34_3 req prev notc) prev := by
  rw [least34_3_unfold]
  exact ale_trans (pos_min (pos_sub hrP (pos_ofInt 40)) hpP) min_le_left min_le_right

theorem least34_3_le_required_sub_40 {req prev notc : Amount}
    (hrP : Pos req) (hpP : Pos prev) :
    ale (least34_3 req prev notc) (amountSub req ⟨40, 1⟩) := by
  rw [least34_3_unfold]
  exact ale_trans (pos_min (pos_sub hrP (pos_ofInt 40)) hpP) min_le_left min_le_left

theorem least34_3_monotone_required (prev notc : Amount) (hpP : Pos prev) :
    Monotone (fun req => least34_3 req prev notc) := by
  intro x y hx _ hxy
  dsimp only
  rw [least34_3_unfold, least34_3_unfold]
  exact min_mono_left (pos_min (pos_sub hx (pos_ofInt 40)) hpP)
    (min_mono_left (pos_sub hx (pos_ofInt 40)) (sub_mono_left hxy))

theorem least34_3_monotone_prev (req notc : Amount) (hrP : Pos req) :
    Monotone (fun prev => least34_3 req prev notc) := by
  intro x y hx _ hxy
  dsimp only
  rw [least34_3_unfold, least34_3_unfold]
  exact min_mono_left (pos_min (pos_sub hrP (pos_ofInt 40)) hx)
    (min_mono_right hx hxy)

theorem least34_3_monotone_notice (req prev : Amount) :
    Monotone (least34_3 req prev) := by
  intro x y hx _ hxy
  rw [least34_3_unfold, least34_3_unfold]
  exact min_mono_right hx hxy

/-! ## 10. Variable isolation (`UsesOnly`) -/

theorem usesOnly_CPP_8_1 :
    UsesOnly (ruleFormula rule_CPP_8_1)
      ["rateEmp", "csw", "exemptPrescribed", "maxContrib", "provBaseSW"] := rfl

theorem usesOnly_CPP_10_1 :
    UsesOnly (ruleFormula rule_CPP_10_1)
      ["rateSe", "cse", "basicEx", "aggExDed", "maxContrib", "swBaseMade", "provBaseSW"] := rfl

theorem usesOnly_CPP_18_1_1A :
    UsesOnly (ruleFormula rule_CPP_18_1_1A) ["ympe"] := rfl

theorem usesOnly_CPP_33_2 :
    UsesOnly (ruleFormula rule_CPP_33_2) ["contribEst"] := rfl

theorem usesOnly_CPP_34_3 :
    UsesOnly (ruleFormula rule_CPP_34_3)
      ["contribRequired", "prevContrib", "noticeAmt"] := rfl

end CaLaw.Rules.CppContributionsProperties
