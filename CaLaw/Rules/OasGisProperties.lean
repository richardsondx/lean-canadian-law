import CaLaw.Rules.OasGis
import CaLaw.Rules.Properties

/-!
# CaLaw.Rules.OasGisProperties: Guaranteed Income Supplement properties,
proved over the full input range

Full-range constructive Lean 4 kernel proofs over all 25 typed formulas in
`CaLaw.Rules.OasGis` (Old Age Security Act, `O-9`, Part II ss. 10–18.2 and
s. 2 `income` / `special qualifying factor`, block `oas-gis`), using
`CaLaw.Rules.Properties` (including Machinery M1 `ClawbackBound` lemmas) and
guided by Machinery M2 (`tools/candidate_invariants.py`, 90 candidates:
83 proved over genuine quantities `Pos`, 7 `Exclusive` candidates
constructively refuted at the pure `Expr` level).

All proofs are constructive over genuine quantities (`Pos`, positive
denominators) with zero placeholders or unverified tactics. All 14 original
public theorems from the initial slice are preserved verbatim.

## Properties proved over the full input range

1. **Earnings exemptions (`OAS-2-INCOME-B1`, `OAS-2-INCOME-A1A`, `OAS-2-INCOME-A1B`, `OAS-13`):**
   - Post-June 2020 combined exemption (`OAS-2-INCOME-B1`): non-negative for
     `c ≥ 0` (`exemption2020_nonneg`), capped at `$10,000`
     (`exemption2020_le_10000`), bounded by `c` (`exemption2020_le_combined`),
     exact `= c` on `[0, 5000]` (`exemption2020_full_band_le_5000`), capped at
     `$10,000` for `c ≥ 15000` (`exemption2020_capped_ge_15000`), and monotone
     (`exemption2020_monotone`).
   - Pre-July 2008 (`OAS-2-INCOME-A1A`) and pre-July 1999 (`OAS-13`, identical
     formula): non-negative, capped at `$500`, bounded by `1/5 × empInc`,
     monotone, exact `= 1/5 × empInc` on `empInc ≤ $2,500`, and saturated at
     `$500` on `empInc ≥ $2,500`.
   - July 2008–June 2020 (`OAS-2-INCOME-A1B`): non-negative, capped at `$3,500`,
     monotone, exact `= empInc` on `empInc ≤ $3,500`, saturated at `$3,500` on
     `empInc ≥ $3,500`.
   - Historical policy-evolution dominance chain on all `empInc ≥ 0`:
     pre-2008 (`≤ $500`) ≤ 2008–2020 (`≤ $3,500`) ≤ post-2020 (`≤ $10,000`).
2. **Dividend tax credit deduction & special qualifying factor (`OAS-2-INCOME-D`, `OAS-2-SQF`):**
   - `OAS-2-INCOME-D`: unconditional floor `≥ 0`, monotone in `sec121`,
     antitone in `taxOtherwise`, zero whenever `sec121 ≤ taxOtherwise`, and
     rate-3 `ClawbackBound` in `taxOtherwise`.
   - `OAS-2-SQF`: non-negative on `yearsRounded ≥ 0`, monotone, and `≤ 1`
     whenever `yearsRounded ≤ 10`.
3. **April 1, 2005 base GIS & 2006/2007 additions (`OAS-12-1-SINGLE/COUPLE`, `OAS-12-1.1-*`, `OAS-12-1.2-*`):**
   - `OAS-12-1-SINGLE` and `OAS-12-1-COUPLE`: unconditional floors, antitonicity
     in `mbiRounded`, exact rate-`1/2` `ClawbackBound`s, upper bounds (`$562.93`
     / `$366.67`), exact exhaustion thresholds (`$1,125.86` / `$733.34`), and
     single ≥ couple dominance (`gis2005_single_ge_couple`).
   - `OAS-12-1.1-SINGLE/COUPLE` and `OAS-12-1.2-SINGLE/COUPLE`: non-negativity
     on `baseSupp ≥ 0`, monotonicity, `≥ baseSupp`, single ≥ couple (`$18 ≥ $14.50`),
     and exact structural equality between Jan 2006 and Jan 2007 branches.
4. **Indexed quarterly GIS, downward ratchet, post-1997 general formula & couple floor (`OAS-12-2`, `OAS-12-3`, `OAS-12-5`, `OAS-12-5.1`):**
   - `OAS-12-2`: unconditional floor, antitonicity and rate-`1/2` `ClawbackBound`
     in `mbiRounded`, monotonicity in `prevMax` and `cpiRatio`, and ceiling
     `≤ prevMax × cpiRatio`.
   - `OAS-12-3`: non-negativity, monotonicity in both arguments, downward-ratchet
     guarantees (`≥ prevMax` and `≥ indexedMax`), and exact deflation/inflation
     branch collapses.
   - `OAS-12-5`: antitonicity and rate-`1/2` `ClawbackBound` in `mbiRounded`,
     monotonicity in `maxSupp`, `fullPension`, and `sqf`, antitonicity in
     `pension`, and reduction to `maxSupp - mbi/2` at full pension (`sqf = 1`).
   - `OAS-12-5.1`: unconditional floor, monotonicity in `suppIfSingle`,
     antitonicity and rate-`1` `ClawbackBound`s in `otherPension` and `otherSupp`,
     upper bound `≤ suppIfSingle`, zero plateau, and exact household-floor
     conservation (`gisCoupleFloor + otherPension + otherSupp = suppIfSingle`).
5. **Monthly base income (`OAS-12-6-A`, `OAS-12-6-B`, `OAS-12-6-C2`):**
   - Non-negativity (`12-6-A`, `12-6-C2`), monotonicity in income arguments,
     antitonicity and rate-`1/2` `ClawbackBound` in `bRounded` (`12-6-B`),
     couple income symmetry, dominance `12-6-B ≤ 12-6-C2` for `bRounded ≥ 0`,
     and exact equal-income parity `mbiCouple inc inc = mbiSingle inc`.
6. **GIS top-up & July 2016 addition (`OAS-12.1-1A`, `OAS-12.1-1B`, `OAS-12.1-2A`, `OAS-12.1-2B`, `OAS-12.1-2.1`):**
   - Monotonicity in `sqf`, antitonicity and exact `ClawbackBound`s (`1/48`
     single; `1/96` couple branches in both `inc` and `incSpouse`), full-band
     equalities (`≤ $2,000` single; `≤ $4,000` couples), upper bounds
     (`≤ 50 × sqf` / `≤ 35 × sqf`), couple income symmetry, structural equality
     `OAS-12.1-2A = OAS-12.1-1B`, tier dominance `OAS-12.1-2A ≥ OAS-12.1-2B`,
     equal-income parity `topupSingle sqf inc = topupNonPensionerSpouse sqf inc inc`,
     and non-negativity/monotonicity/`≥ topupA` for `OAS-12.1-2.1`.
7. **Actual vs shown income adjustment (`OAS-18`):**
   - Unconditional floor, monotonicity in `higherSupp`, antitonicity and rate-`1`
     `ClawbackBound` in `lowerSupp`, upper bound `≤ higherSupp`, and zero plateau.
8. **Combined-stacking `ClawbackBound`s (all 7 M2 pairs):**
   - Rate-`1` (`1/2 + 1/2`) bounds for all 5 `mbiRounded` pairs and rate-`1/48`
     (`1/96 + 1/96`) bounds in both `inc` and `incSpouse` for both couple top-up
     pairs.
9. **Variable isolation (`UsesOnly` / `NoNetting`, M2-090):**
   - All 25 formulas verified within their exact minimal variable sets across
     all 9 pairwise variable-disjoint groups.

## Limits recorded (constructive witnesses, no rules silently altered)

- **L1 (Statutory bare subtractions — 6 formulas):** Unlike `ss. 12(1)`,
  `12(2)`, and `12(5.1)` (where French *"l'excédent sur"* enacts a floor at 0),
  the Old Age Security Act (`O-9`) has no Act-wide nil-floor provision analogous
  to ITA s. 257, and `OAS-12-5`, `OAS-12-6-B`, `OAS-12.1-1A`, `OAS-12.1-1B`,
  `OAS-12.1-2A`, and `OAS-12.1-2B` write literal bare subtractions in both
  English and French. Constructive negative witnesses are proved for all six
  (`topup_single_negative_witness`, `gisGeneral_negative_witness`,
  `mbiNonPensionerSpouse_negative_witness`,
  `topup_nonPensionerSpouse_negative_witness`,
  `topup_prePensionSpouse_negative_witness`, `topup_couple_negative_witness`).
- **L2 (`Exclusive` refuted at the pure `Expr` level — 7 M2 candidates):**
  All 7 pairwise `Exclusive` candidates (`M2-077`, `079`, `081`, `083`, `085`,
  `087`, `089`) are constructively refuted (`not_exclusive_*`) because both
  paired formulas evaluate strictly positive at zero income/MBI. Mutual
  exclusion between these regimes (April 2005 vs post-June 2005 vs post-1997;
  non-pensioner spouse vs pensioner spouse) lives in statutory temporal and
  household `conditions`/`overrides` outside `Expr`.
- **L3 (Unconditional additive formulas at zero base — 5 formulas):**
  `OAS-12-1.1-SINGLE/COUPLE`, `OAS-12-1.2-SINGLE/COUPLE`, and `OAS-12.1-2.1`
  encode bare additions (`baseSupp + 18`, `baseSupp + 29/2`, `topupA + 78.92`)
  without an `Expr` conditional gate on `baseSupp > 0`, so at zero base they
  evaluate to `$18`, `$14.50`, and `$78.92` (`*_zero_base_witness`).
- **L4 (Rounding and division-by-variable outside `Expr`):** Floor/ceiling
  rounding to multiples of `$2` / `$4` (`mbiRounded`, `bRounded`, unrounded `C`
  in `s. 12.1`, whole-year floor `yearsRounded` in `OAS-2-SQF`) and variable
  CPI ratios (`cpiRatio` in `OAS-12-2`; prose-only `OAS-12.1-3`) are supplied
  as exact rational inputs because `Expr` has no rounding or variable-division
  operators.
-/

namespace CaLaw.Rules.OasGisProperties

open CaLaw.Rules
open CaLaw.Rules.OasGis

-- ============================================================================
-- Private helper lemmas (core Lean integer arithmetic over `Amount`)
-- ============================================================================

private theorem pos_lit {n : Int} {d : Nat} (hd : 0 < d) :
    Pos (⟨n, d⟩ : Amount) := hd

private theorem pos_ofInt (n : Int) : Pos (Amount.ofInt n) := Nat.one_pos

private theorem ale_zero_lit {n : Int} {d : Nat} (hn : 0 ≤ n) :
    ale (Amount.ofInt 0) (⟨n, d⟩ : Amount) := by
  show (0 : Int) * (d : Int) ≤ n * (1 : Int)
  simpa using hn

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

private theorem rate_zero_bounds {r x : Amount}
    (hr : ale (Amount.ofInt 0) r) (hrP : Pos r)
    (hx1 : ale x (Amount.ofInt 0)) (hx2 : ale (Amount.ofInt 0) x) :
    ale (amountMul r x) (Amount.ofInt 0) ∧ ale (Amount.ofInt 0) (amountMul r x) := by
  constructor
  · exact ale_trans (pos_mul hrP (pos_ofInt 0))
      (mul_mono_right hr hx1)
      (ale_of_amountEq mul_zero_amountEq).1
  · exact mul_nonneg hr hx2

private theorem sub_zero_bounds {a b : Amount}
    (haP : Pos a)
    (hb1 : ale b (Amount.ofInt 0)) (hb2 : ale (Amount.ofInt 0) b) :
    ale (amountSub a b) a ∧ ale a (amountSub a b) := by
  have h1 : ale (amountSub a b) (amountSub a (Amount.ofInt 0)) :=
    sub_anti_right hb2
  have h2 : ale (amountSub a (Amount.ofInt 0)) (amountSub a b) :=
    sub_anti_right hb1
  have hsz := ale_of_amountEq (sub_zero_right_eq (a := a))
  exact ⟨ale_trans (pos_sub haP (pos_ofInt 0)) h1 hsz.1,
         ale_trans (pos_sub haP (pos_ofInt 0)) hsz.2 h2⟩

private theorem add_nonneg {a b : Amount}
    (ha : ale (Amount.ofInt 0) a) (hb : ale (Amount.ofInt 0) b) :
    ale (Amount.ofInt 0) (amountAdd a b) := by
  have ha' : 0 ≤ a.num := ale_zero_iff.mp ha
  have hb' : 0 ≤ b.num := ale_zero_iff.mp hb
  show (0 : Int) * ((amountAdd a b).den : Int) ≤ (amountAdd a b).num * (1 : Int)
  simp only [amountAdd]
  have h1 := Int.mul_nonneg ha' (Int.natCast_nonneg b.den)
  have h2 := Int.mul_nonneg hb' (Int.natCast_nonneg a.den)
  omega

private theorem add_ge_left_of_nonneg {a b : Amount}
    (hb : ale (Amount.ofInt 0) b) :
    ale a (amountAdd a b) := by
  have hb' : 0 ≤ b.num := ale_zero_iff.mp hb
  show a.num * ((amountAdd a b).den : Int) ≤ (amountAdd a b).num * (a.den : Int)
  simp only [amountAdd, natCast_mul', Int.add_mul]
  have m := Int.mul_nonneg
    (Int.mul_nonneg hb' (Int.natCast_nonneg a.den))
    (Int.natCast_nonneg a.den)
  have e1 : a.num * (b.den : Int) * (a.den : Int)
      = a.num * ((a.den : Int) * (b.den : Int)) := by ac_rfl
  omega

private theorem sub_le_left_of_nonneg {a b : Amount}
    (hb : ale (Amount.ofInt 0) b) :
    ale (amountSub a b) a := by
  have hb' : 0 ≤ b.num := ale_zero_iff.mp hb
  show (amountSub a b).num * (a.den : Int) ≤ a.num * ((amountSub a b).den : Int)
  simp only [amountSub, natCast_mul', Int.sub_mul]
  have m := Int.mul_nonneg
    (Int.mul_nonneg hb' (Int.natCast_nonneg a.den))
    (Int.natCast_nonneg a.den)
  have e1 : a.num * (b.den : Int) * (a.den : Int)
      = a.num * ((a.den : Int) * (b.den : Int)) := by ac_rfl
  omega

private theorem add_comm_eq {a b : Amount} :
    amountEq (amountAdd a b) (amountAdd b a) = true := by
  rw [amountEq_iff]
  simp only [amountAdd, natCast_mul', Int.add_mul]
  have e1 : a.num * (b.den : Int) * ((b.den : Int) * (a.den : Int))
      = a.num * (b.den : Int) * ((a.den : Int) * (b.den : Int)) := by ac_rfl
  have e2 : b.num * (a.den : Int) * ((b.den : Int) * (a.den : Int))
      = b.num * (a.den : Int) * ((a.den : Int) * (b.den : Int)) := by ac_rfl
  omega

private theorem mul_mono_left {a b c : Amount}
    (hc : ale (Amount.ofInt 0) c) (hab : ale a b) :
    ale (amountMul a c) (amountMul b c) := by
  have hc' : 0 ≤ c.num := ale_zero_iff.mp hc
  have hab' : a.num * (b.den : Int) ≤ b.num * (a.den : Int) := hab
  show (amountMul a c).num * ((amountMul b c).den : Int)
      ≤ (amountMul b c).num * ((amountMul a c).den : Int)
  simp only [amountMul, natCast_mul']
  have hmul := Int.mul_le_mul_of_nonneg_right hab'
    (show (0 : Int) ≤ c.num * (c.den : Int) from
      Int.mul_nonneg hc' (Int.natCast_nonneg _))
  have e1 : a.num * c.num * ((b.den : Int) * (c.den : Int))
      = a.num * (b.den : Int) * (c.num * (c.den : Int)) := by ac_rfl
  have e2 : b.num * c.num * ((a.den : Int) * (c.den : Int))
      = b.num * (a.den : Int) * (c.num * (c.den : Int)) := by ac_rfl
  omega

private theorem mul_assoc_eq {a b c : Amount} :
    amountEq (amountMul a (amountMul b c)) (amountMul (amountMul a b) c) = true := by
  rw [amountEq_iff]
  simp only [amountMul, natCast_mul']
  have e1 : a.num * (b.num * c.num) * ((a.den : Int) * (b.den : Int) * (c.den : Int))
      = a.num * b.num * c.num * ((a.den : Int) * ((b.den : Int) * (c.den : Int))) := by ac_rfl
  exact e1

private theorem add_mul_distrib_eq {r1 r2 d : Amount} :
    amountEq (amountAdd (amountMul r1 d) (amountMul r2 d))
             (amountMul (amountAdd r1 r2) d) = true := by
  rw [amountEq_iff]
  show (amountAdd (amountMul r1 d) (amountMul r2 d)).num
        * ((amountMul (amountAdd r1 r2) d).den : Int)
      = (amountMul (amountAdd r1 r2) d).num
        * ((amountAdd (amountMul r1 d) (amountMul r2 d)).den : Int)
  simp only [amountAdd, amountMul, natCast_mul', Int.add_mul]
  have e1 : r1.num * d.num * ((r2.den : Int) * (d.den : Int))
        * ((r1.den : Int) * (r2.den : Int) * (d.den : Int))
      = r1.num * (r2.den : Int) * d.num
        * ((r1.den : Int) * (d.den : Int) * ((r2.den : Int) * (d.den : Int))) := by ac_rfl
  have e2 : r2.num * d.num * ((r1.den : Int) * (d.den : Int))
        * ((r1.den : Int) * (r2.den : Int) * (d.den : Int))
      = r2.num * (r1.den : Int) * d.num
        * ((r1.den : Int) * (d.den : Int) * ((r2.den : Int) * (d.den : Int))) := by ac_rfl
  omega

private theorem mul_one_right_eq {a : Amount} :
    amountEq (amountMul a (Amount.ofInt 1)) a = true := by
  rw [amountEq_iff]
  have hcast : ((1 : Nat) : Int) = 1 := rfl
  simp only [amountMul, natCast_mul', Amount.ofInt, hcast, Int.mul_one]

private theorem add_sub_cancel_eq {a b : Amount} :
    amountEq (amountSub (amountAdd a b) b) a = true := by
  rw [amountEq_iff]
  simp only [amountSub, amountAdd, natCast_mul', Int.sub_mul, Int.add_mul]
  have e1 : a.num * (b.den : Int) * (b.den : Int) * (a.den : Int)
      = a.num * ((a.den : Int) * (b.den : Int) * (b.den : Int)) := by ac_rfl
  have e2 : b.num * (a.den : Int) * (b.den : Int) * (a.den : Int)
      = b.num * ((a.den : Int) * (b.den : Int)) * (a.den : Int) := by ac_rfl
  omega

private theorem sub_add_cancel_eq {a b : Amount} :
    amountEq (amountAdd (amountSub a b) b) a = true := by
  rw [amountEq_iff]
  simp only [amountSub, amountAdd, natCast_mul', Int.sub_mul, Int.add_mul]
  have e1 : a.num * (b.den : Int) * (b.den : Int) * (a.den : Int)
      = a.num * ((a.den : Int) * (b.den : Int) * (b.den : Int)) := by ac_rfl
  have e2 : b.num * (a.den : Int) * (b.den : Int) * (a.den : Int)
      = b.num * ((a.den : Int) * (b.den : Int)) * (a.den : Int) := by ac_rfl
  omega

private theorem max_ge_left {a b : Amount} : ale a (amountMax a b) := by
  by_cases h1 : amountLe a b = true
  · rw [max_eq_right_of_le h1]; exact (le_iff a b).mp h1
  · rw [max_eq_left_of_not_le h1]; exact ale_refl a

private theorem max_ge_right {a b : Amount} : ale b (amountMax a b) := by
  by_cases h1 : amountLe a b = true
  · rw [max_eq_right_of_le h1]; exact ale_refl b
  · rw [max_eq_left_of_not_le h1]
    have h1' : ¬ ale a b := fun hh => h1 ((le_iff a b).mpr hh)
    exact Int.le_of_lt (lt_of_not_ale h1')

private theorem max_mono_left {z a b : Amount} (hb : Pos b) (h : ale a b) :
    ale (amountMax a z) (amountMax b z) := by
  have h' : a.num * (b.den : Int) ≤ b.num * (a.den : Int) := h
  by_cases h1 : amountLe a z = true
  · by_cases h2 : amountLe b z = true
    · rw [max_eq_right_of_le h1, max_eq_right_of_le h2]; exact ale_refl z
    · rw [max_eq_right_of_le h1, max_eq_left_of_not_le h2]
      have h2' : ¬ ale b z := fun hh => h2 ((le_iff b z).mpr hh)
      exact Int.le_of_lt (lt_of_not_ale h2')
  · by_cases h2 : amountLe b z = true
    · rw [max_eq_left_of_not_le h1, max_eq_right_of_le h2]
      exact ale_trans hb h ((le_iff b z).mp h2)
    · rw [max_eq_left_of_not_le h1, max_eq_left_of_not_le h2]; exact h

private theorem max_nonneg_of_left {a b : Amount}
    (ha : ale (Amount.ofInt 0) a) (haP : Pos a) :
    ale (Amount.ofInt 0) (amountMax a b) :=
  ale_trans haP ha max_ge_left

private theorem max_nonneg_of_right {a b : Amount}
    (hb : ale (Amount.ofInt 0) b) (hbP : Pos b) :
    ale (Amount.ofInt 0) (amountMax a b) :=
  ale_trans hbP hb max_ge_right

private theorem excess_eq_sub_of_le {a b : Amount} (h : ale b a) :
    amountExcess a b = amountSub a b := by
  have h0 : amountLe (Amount.ofInt 0) (amountSub a b) = true :=
    (le_iff _ _).mpr (sub_nonneg_of_le h)
  rw [amountExcess, max_eq_right_of_le h0]

private theorem clawback_excess_rate {C r : Amount}
    (hC : Pos C) (hr : ale (Amount.ofInt 0) r) (hrP : Pos r) :
    ClawbackBound (fun x => amountExcess C (amountMul r x)) r := by
  intro x y hx hy hxy
  dsimp only
  have h1 : ale (amountSub (amountExcess C (amountMul r x)) (amountExcess C (amountMul r y)))
                (amountSub (amountMul r y) (amountMul r x)) :=
    excess_lipschitz_right hC (pos_mul hrP hx) (mul_mono_right hr hxy)
  have h2 : ale (amountSub (amountMul r y) (amountMul r x))
                (amountMul r (amountSub y x)) :=
    (ale_of_amountEq mul_sub_distrib_eq).1
  exact ale_trans (pos_sub (pos_mul hrP hy) (pos_mul hrP hx)) h1 h2

private theorem clawback_excess_self_right {C : Amount} (hC : Pos C) :
    ClawbackBound (fun x => amountExcess C x) (Amount.ofInt 1) := by
  intro x y hx hy hxy
  dsimp only
  have h1 : ale (amountSub (amountExcess C x) (amountExcess C y)) (amountSub y x) :=
    excess_lipschitz_right hC hx hxy
  have h2 : ale (amountSub y x) (amountMul (Amount.ofInt 1) (amountSub y x)) := by
    have hcast : ((1 : Nat) : Int) = 1 := rfl
    show (amountSub y x).num * ((amountMul (Amount.ofInt 1) (amountSub y x)).den : Int)
        ≤ (amountMul (Amount.ofInt 1) (amountSub y x)).num * ((amountSub y x).den : Int)
    simp only [amountMul, natCast_mul', Amount.ofInt, hcast, Int.one_mul]
    exact Int.le_refl _
  exact ale_trans (pos_sub hy hx) h1 h2

private theorem clawback_excess_add_right {C c : Amount} (hC : Pos C) (hc : Pos c) :
    ClawbackBound (fun x => amountExcess C (amountAdd x c)) (Amount.ofInt 1) := by
  intro x y hx hy hxy
  dsimp only
  have h1 := clawback_excess_self_right hC
    (amountAdd x c) (amountAdd y c) (pos_add hx hc) (pos_add hy hc) (add_mono_left hxy)
  have h2 : ale (amountMul (Amount.ofInt 1) (amountSub (amountAdd y c) (amountAdd x c)))
                (amountMul (Amount.ofInt 1) (amountSub y x)) :=
    mul_mono_right (ale_zero_lit (by omega)) (ale_of_amountEq sub_add_same_right_eq).1
  exact ale_trans (pos_mul (pos_ofInt 1) (pos_sub (pos_add hy hc) (pos_add hx hc))) h1 h2

private theorem clawback_excess_add_left {C c : Amount} (hC : Pos C) (hc : Pos c) :
    ClawbackBound (fun x => amountExcess C (amountAdd c x)) (Amount.ofInt 1) := by
  intro x y hx hy hxy
  dsimp only
  have h1 := clawback_excess_self_right hC
    (amountAdd c x) (amountAdd c y) (pos_add hc hx) (pos_add hc hy) (add_mono_right hxy)
  have h2 : ale (amountMul (Amount.ofInt 1) (amountSub (amountAdd c y) (amountAdd c x)))
                (amountMul (Amount.ofInt 1) (amountSub y x)) :=
    mul_mono_right (ale_zero_lit (by omega)) (ale_of_amountEq sub_add_same_left_eq).1
  exact ale_trans (pos_mul (pos_ofInt 1) (pos_sub (pos_add hc hy) (pos_add hc hx))) h1 h2

private theorem clawback_sub_rate {C r : Amount}
    (hrP : Pos r) :
    ClawbackBound (fun x => amountSub C (amountMul r x)) r := by
  intro x y hx hy _
  dsimp only
  have h1 : ale (amountSub (amountSub C (amountMul r x)) (amountSub C (amountMul r y)))
                (amountSub (amountMul r y) (amountMul r x)) :=
    (ale_of_amountEq sub_sub_same_left_eq).1
  have h2 : ale (amountSub (amountMul r y) (amountMul r x))
                (amountMul r (amountSub y x)) :=
    (ale_of_amountEq mul_sub_distrib_eq).1
  exact ale_trans (pos_sub (pos_mul hrP hy) (pos_mul hrP hx)) h1 h2

private theorem clawback_sub_nested_rate_excess {C r1 r2 T : Amount}
    (hr1 : ale (Amount.ofInt 0) r1) (hr1P : Pos r1)
    (hr2 : ale (Amount.ofInt 0) r2) (hr2P : Pos r2) (hT : Pos T) :
    ClawbackBound
      (fun x => amountSub C (amountMul r1 (amountMul r2 (amountExcess x T))))
      (amountMul r1 r2) := by
  intro x y hx hy hxy
  dsimp only
  have hExP := pos_excess hx hT
  have hEyP := pos_excess hy hT
  have h1 : ale
      (amountSub (amountSub C (amountMul r1 (amountMul r2 (amountExcess x T))))
                 (amountSub C (amountMul r1 (amountMul r2 (amountExcess y T)))))
      (amountSub (amountMul r1 (amountMul r2 (amountExcess y T)))
                 (amountMul r1 (amountMul r2 (amountExcess x T)))) :=
    (ale_of_amountEq sub_sub_same_left_eq).1
  have h2 : ale
      (amountSub (amountMul r1 (amountMul r2 (amountExcess y T)))
                 (amountMul r1 (amountMul r2 (amountExcess x T))))
      (amountMul r1 (amountSub (amountMul r2 (amountExcess y T))
                               (amountMul r2 (amountExcess x T)))) :=
    (ale_of_amountEq mul_sub_distrib_eq).1
  have h3 : ale
      (amountMul r1 (amountSub (amountMul r2 (amountExcess y T))
                               (amountMul r2 (amountExcess x T))))
      (amountMul r1 (amountMul r2 (amountSub (amountExcess y T) (amountExcess x T)))) :=
    mul_mono_right hr1 (ale_of_amountEq mul_sub_distrib_eq).1
  have h4 : ale
      (amountMul r1 (amountMul r2 (amountSub (amountExcess y T) (amountExcess x T))))
      (amountMul r1 (amountMul r2 (amountSub y x))) :=
    mul_mono_right hr1 (mul_mono_right hr2 (excess_lipschitz_left hy hT hxy))
  have h5 : ale
      (amountMul r1 (amountMul r2 (amountSub y x)))
      (amountMul (amountMul r1 r2) (amountSub y x)) :=
    (ale_of_amountEq mul_assoc_eq).1
  have p12 := pos_sub (pos_mul hr1P (pos_mul hr2P hEyP)) (pos_mul hr1P (pos_mul hr2P hExP))
  have p23 := pos_mul hr1P (pos_sub (pos_mul hr2P hEyP) (pos_mul hr2P hExP))
  have p34 := pos_mul hr1P (pos_mul hr2P (pos_sub hEyP hExP))
  have p45 := pos_mul hr1P (pos_mul hr2P (pos_sub hy hx))
  exact ale_trans p45 (ale_trans p34 (ale_trans p23 (ale_trans p12 h1 h2) h3) h4) h5

private theorem clawback_sub_nested_rate_excess_add_right {C r1 r2 T c : Amount}
    (hr1 : ale (Amount.ofInt 0) r1) (hr1P : Pos r1)
    (hr2 : ale (Amount.ofInt 0) r2) (hr2P : Pos r2) (hT : Pos T) (hc : Pos c) :
    ClawbackBound
      (fun x => amountSub C (amountMul r1 (amountMul r2 (amountExcess (amountAdd x c) T))))
      (amountMul r1 r2) := by
  intro x y hx hy hxy
  dsimp only
  have hbase := clawback_sub_nested_rate_excess (C := C) hr1 hr1P hr2 hr2P hT
    (amountAdd x c) (amountAdd y c) (pos_add hx hc) (pos_add hy hc) (add_mono_left hxy)
  have heq : ale (amountMul (amountMul r1 r2) (amountSub (amountAdd y c) (amountAdd x c)))
                 (amountMul (amountMul r1 r2) (amountSub y x)) :=
    mul_mono_right (mul_nonneg hr1 hr2) (ale_of_amountEq sub_add_same_right_eq).1
  exact ale_trans (pos_mul (pos_mul hr1P hr2P) (pos_sub (pos_add hy hc) (pos_add hx hc))) hbase heq

private theorem clawback_sub_nested_rate_excess_add_left {C r1 r2 T c : Amount}
    (hr1 : ale (Amount.ofInt 0) r1) (hr1P : Pos r1)
    (hr2 : ale (Amount.ofInt 0) r2) (hr2P : Pos r2) (hT : Pos T) (hc : Pos c) :
    ClawbackBound
      (fun x => amountSub C (amountMul r1 (amountMul r2 (amountExcess (amountAdd c x) T))))
      (amountMul r1 r2) := by
  intro x y hx hy hxy
  dsimp only
  have hbase := clawback_sub_nested_rate_excess (C := C) hr1 hr1P hr2 hr2P hT
    (amountAdd c x) (amountAdd c y) (pos_add hc hx) (pos_add hc hy) (add_mono_right hxy)
  have heq : ale (amountMul (amountMul r1 r2) (amountSub (amountAdd c y) (amountAdd c x)))
                 (amountMul (amountMul r1 r2) (amountSub y x)) :=
    mul_mono_right (mul_nonneg hr1 hr2) (ale_of_amountEq sub_add_same_left_eq).1
  exact ale_trans (pos_mul (pos_mul hr1P hr2P) (pos_sub (pos_add hc hy) (pos_add hc hx))) hbase heq

private theorem clawback_add {f g : Amount → Amount} {r1 r2 : Amount}
    (hfP : ∀ x, Pos x → Pos (f x))
    (hgP : ∀ x, Pos x → Pos (g x))
    (hr1P : Pos r1) (hr2P : Pos r2)
    (hcf : ClawbackBound f r1) (hcg : ClawbackBound g r2) :
    ClawbackBound (fun x => amountAdd (f x) (g x)) (amountAdd r1 r2) := by
  intro x y hx hy hxy
  dsimp only
  have h1 : ale (amountSub (amountAdd (f x) (g x)) (amountAdd (f y) (g y)))
                (amountAdd (amountSub (f x) (f y)) (amountSub (g x) (g y))) :=
    (ale_of_amountEq sub_add_distrib_eq).1
  have h2 : ale (amountAdd (amountSub (f x) (f y)) (amountSub (g x) (g y)))
                (amountAdd (amountMul r1 (amountSub y x)) (amountMul r2 (amountSub y x))) :=
    add_mono_both (pos_mul hr1P (pos_sub hy hx)) (pos_sub (hgP x hx) (hgP y hy))
      (hcf x y hx hy hxy) (hcg x y hx hy hxy)
  have h3 : ale (amountAdd (amountMul r1 (amountSub y x)) (amountMul r2 (amountSub y x)))
                (amountMul (amountAdd r1 r2) (amountSub y x)) :=
    (ale_of_amountEq add_mul_distrib_eq).1
  exact ale_trans
    (pos_add (pos_mul hr1P (pos_sub hy hx)) (pos_mul hr2P (pos_sub hy hx)))
    (ale_trans (pos_add (pos_sub (hfP x hx) (hfP y hy)) (pos_sub (hgP x hx) (hgP y hy))) h1 h2)
    h3

private theorem not_exclusive_of_pos_witness {f g : Amount → Amount} {x : Amount}
    (hf : amountLe (f x) (Amount.ofInt 0) = false)
    (hg : amountLe (g x) (Amount.ofInt 0) = false) :
    ¬ Exclusive f g := by
  intro h
  cases h x with
  | inl h1 =>
    have h1' : amountLe (f x) (Amount.ofInt 0) = true := (le_iff _ _).mpr h1
    rw [hf] at h1'
    contradiction
  | inr h2 =>
    have h2' : amountLe (g x) (Amount.ofInt 0) = true := (le_iff _ _).mpr h2
    rw [hg] at h2'
    contradiction

-- ============================================================================
-- Evaluation wrappers for the 16 typed formulas not wrapped in `OasGis.lean`
-- (together with the 9 wrappers in `OasGis.lean`, covers all 25/25 formulas)
-- ============================================================================

/-- Pre-July 2008 employment earnings exemption (`OAS-2-INCOME-A1A`, s. 2). -/
def earningsExemptionPre2008 (empInc : Amount) : Amount :=
  evalExpr [("empInc", empInc)] (ruleFormula rule_OAS_2_INCOME_A1A)

/-- July 2008–June 2020 employment earnings exemption (`OAS-2-INCOME-A1B`, s. 2). -/
def earningsExemption2008 (empInc : Amount) : Amount :=
  evalExpr [("empInc", empInc)] (ruleFormula rule_OAS_2_INCOME_A1B)

/-- Dividend tax credit deduction (`OAS-2-INCOME-D`, s. 2 para. (d)). -/
def dividendCreditDeduction (sec121 taxOtherwise : Amount) : Amount :=
  evalExpr [("sec121", sec121), ("taxOtherwise", taxOtherwise)] (ruleFormula rule_OAS_2_INCOME_D)

/-- Special qualifying factor, SQI branch (`OAS-2-SQF`, s. 2 para. (b)). -/
def sqfSqi (yearsRounded : Amount) : Amount :=
  evalExpr [("yearsRounded", yearsRounded)] (ruleFormula rule_OAS_2_SQF)

/-- January 2006 statutory GIS addition, single / pre-pension spouse (`OAS-12-1.1-SINGLE`). -/
def gisJan2006Single (baseSupp : Amount) : Amount :=
  evalExpr [("baseSupp", baseSupp)] (ruleFormula rule_OAS_12_1_1_SINGLE)

/-- January 2006 statutory GIS addition, dual-pensioner couple (`OAS-12-1.1-COUPLE`). -/
def gisJan2006Couple (baseSupp : Amount) : Amount :=
  evalExpr [("baseSupp", baseSupp)] (ruleFormula rule_OAS_12_1_1_COUPLE)

/-- January 2007 statutory GIS addition, single / pre-pension spouse (`OAS-12-1.2-SINGLE`). -/
def gisJan2007Single (baseSupp : Amount) : Amount :=
  evalExpr [("baseSupp", baseSupp)] (ruleFormula rule_OAS_12_1_2_SINGLE)

/-- January 2007 statutory GIS addition, dual-pensioner couple (`OAS-12-1.2-COUPLE`). -/
def gisJan2007Couple (baseSupp : Amount) : Amount :=
  evalExpr [("baseSupp", baseSupp)] (ruleFormula rule_OAS_12_1_2_COUPLE)

/-- Quarterly CPI-indexed GIS formula (`OAS-12-2`, s. 12(2)). -/
def gisIndexed (prevMax cpiRatio mbiRounded : Amount) : Amount :=
  evalExpr [("prevMax", prevMax), ("cpiRatio", cpiRatio), ("mbiRounded", mbiRounded)]
    (ruleFormula rule_OAS_12_2)

/-- Maximum monthly GIS downward-ratchet floor (`OAS-12-3`, s. 12(3)). -/
def gisMaxRatchet (indexedMax prevMax : Amount) : Amount :=
  evalExpr [("indexedMax", indexedMax), ("prevMax", prevMax)] (ruleFormula rule_OAS_12_3)

/-- Monthly base income, non-pensioner / pre-pension spouse (`OAS-12-6-B`, s. 12(6)(b)/(c)(i)). -/
def mbiNonPensionerSpouse (inc incSpouse bRounded : Amount) : Amount :=
  evalExpr [("inc", inc), ("incSpouse", incSpouse), ("bRounded", bRounded)]
    (ruleFormula rule_OAS_12_6_B)

/-- GIS top-up, pensioner with non-pensioner spouse (`OAS-12.1-1B`, s. 12.1(1)(b)). -/
def topupNonPensionerSpouse (sqf inc incSpouse : Amount) : Amount :=
  evalExpr [("sqf", sqf), ("inc", inc), ("incSpouse", incSpouse)]
    (ruleFormula rule_OAS_12_1_1B)

/-- GIS top-up, pensioner before spouse's pension begins (`OAS-12.1-2A`, s. 12.1(2)(a)). -/
def topupPrePensionSpouse (sqf inc incSpouse : Amount) : Amount :=
  evalExpr [("sqf", sqf), ("inc", inc), ("incSpouse", incSpouse)]
    (ruleFormula rule_OAS_12_1_2A)

/-- July 1, 2016 statutory $78.92 addition to top-up A (`OAS-12.1-2.1`, s. 12.1(2.1)). -/
def topupJuly2016Add (topupA : Amount) : Amount :=
  evalExpr [("topupA", topupA)] (ruleFormula rule_OAS_12_1_2_1)

/-- Pre-July 1999 employment earnings exemption (`OAS-13`, s. 13). -/
def earningsExemptionPre1999 (empInc : Amount) : Amount :=
  evalExpr [("empInc", empInc)] (ruleFormula rule_OAS_13)

/-- Actual vs shown income supplement adjustment magnitude (`OAS-18`, s. 18). -/
def incomeAdjustmentDiff (higherSupp lowerSupp : Amount) : Amount :=
  evalExpr [("higherSupp", higherSupp), ("lowerSupp", lowerSupp)] (ruleFormula rule_OAS_18)

-- ============================================================================
/-! ## 1. Earnings exemptions (`OAS-2-INCOME-B1`, `OAS-2-INCOME-A1A`, `OAS-2-INCOME-A1B`, `OAS-13`) -/
-- ============================================================================

private theorem exemption2020_unfold (c : Amount) :
    earningsExemption2020 c =
      amountAdd
        (amountMin (Amount.ofInt 5000) c)
        (amountMin (Amount.ofInt 5000)
          (amountMul ⟨1, 2⟩ (amountExcess c (Amount.ofInt 5000)))) := rfl

private theorem exemptionPre2008_unfold (empInc : Amount) :
    earningsExemptionPre2008 empInc =
      amountMin (Amount.ofInt 500) (amountMul ⟨1, 5⟩ empInc) := rfl

private theorem exemption2008_unfold (empInc : Amount) :
    earningsExemption2008 empInc =
      amountMin (Amount.ofInt 3500) empInc := rfl

/-- Post-June 2020 earnings exemption is non-negative for all `c ≥ 0` (M2-007). -/
theorem exemption2020_nonneg {c : Amount} (hcP : Pos c)
    (hc0 : ale (Amount.ofInt 0) c) :
    ale (Amount.ofInt 0) (earningsExemption2020 c) := by
  rw [exemption2020_unfold]
  have h1 : ale (Amount.ofInt 0) (amountMin (Amount.ofInt 5000) c) :=
    min_nonneg (ale_zero_lit (by omega)) hc0
  have h2 : ale (Amount.ofInt 0)
      (amountMin (Amount.ofInt 5000)
        (amountMul ⟨1, 2⟩ (amountExcess c (Amount.ofInt 5000)))) :=
    min_nonneg (ale_zero_lit (by omega))
      (mul_nonneg (ale_zero_lit (by omega)) excess_nonneg)
  have hmidP : Pos (amountAdd (amountMin (Amount.ofInt 5000) c) (Amount.ofInt 0)) :=
    pos_add (pos_min (pos_ofInt 5000) hcP) (pos_ofInt 0)
  have hsum := ale_trans hmidP (add_mono_left h1) (add_mono_right h2)
  exact ale_trans (pos_add (pos_ofInt 0) (pos_ofInt 0))
    (by show (0 : Int) * ((1 * 1 : Nat) : Int) ≤ (0 * 1 + 0 * 1) * (1 : Int); omega)
    hsum

/-- Post-June 2020 earnings exemption never exceeds $10,000 for any `c` (M2-008). -/
theorem exemption2020_le_10000 {c : Amount} (hcP : Pos c) :
    ale (earningsExemption2020 c) (Amount.ofInt 10000) := by
  rw [exemption2020_unfold]
  have h1 : ale (amountMin (Amount.ofInt 5000) c) (Amount.ofInt 5000) := min_le_left
  have h2 : ale (amountMin (Amount.ofInt 5000)
      (amountMul ⟨1, 2⟩ (amountExcess c (Amount.ofInt 5000)))) (Amount.ofInt 5000) :=
    min_le_left
  have hmidP : Pos (amountAdd (Amount.ofInt 5000)
      (amountMin (Amount.ofInt 5000)
        (amountMul ⟨1, 2⟩ (amountExcess c (Amount.ofInt 5000))))) :=
    pos_add (pos_ofInt 5000)
      (pos_min (pos_ofInt 5000)
        (pos_mul (pos_lit (by omega)) (pos_excess hcP (pos_ofInt 5000))))
  have hsum := ale_trans hmidP (add_mono_left h1) (add_mono_right h2)
  exact ale_trans (pos_add (pos_ofInt 5000) (pos_ofInt 5000)) hsum
    (by show (5000 * 1 + 5000 * 1 : Int) * (1 : Int) ≤ 10000 * ((1 * 1 : Nat) : Int); omega)

/-- On `[0, 5000]`, the post-June 2020 earnings exemption equals `c` (100% exempt). -/
theorem exemption2020_full_band_le_5000 {c : Amount} (hcP : Pos c)
    (hle : ale c (Amount.ofInt 5000)) :
    ale (earningsExemption2020 c) c ∧ ale c (earningsExemption2020 c) := by
  rw [exemption2020_unfold]
  have ha1 : ale (amountMin (Amount.ofInt 5000) c) c := min_le_right
  have ha2 : ale c (amountMin (Amount.ofInt 5000) c) := by
    by_cases h5 : amountLe (Amount.ofInt 5000) c = true
    · rw [min_eq_left_of_le h5]; exact hle
    · rw [min_eq_right_of_not_le h5]; exact ale_refl c
  have hex := ale_of_amountEq (excess_eq_zero hle)
  have hhalf := rate_zero_bounds (r := (⟨1, 2⟩ : Amount))
    (ale_zero_lit (by omega)) (pos_lit (by omega)) hex.1 hex.2
  have hb1 : ale (amountMin (Amount.ofInt 5000)
      (amountMul ⟨1, 2⟩ (amountExcess c (Amount.ofInt 5000)))) (Amount.ofInt 0) :=
    ale_trans (pos_mul (pos_lit (n := 1) (d := 2) (by omega)) (pos_excess hcP (pos_ofInt 5000)))
      min_le_right hhalf.1
  have hb2 : ale (Amount.ofInt 0) (amountMin (Amount.ofInt 5000)
      (amountMul ⟨1, 2⟩ (amountExcess c (Amount.ofInt 5000)))) :=
    min_nonneg (ale_zero_lit (by omega)) hhalf.2
  have hzero := ale_of_amountEq (add_zero_amountEq (a := c))
  have hmP := pos_min (pos_ofInt 5000) hcP
  have hpartP := pos_min (pos_ofInt 5000)
    (pos_mul (pos_lit (n := 1) (d := 2) (by omega)) (pos_excess hcP (pos_ofInt 5000)))
  constructor
  · have step1 := ale_trans (pos_add hcP hpartP) (add_mono_left ha1) (add_mono_right hb1)
    exact ale_trans (pos_add hcP (pos_ofInt 0)) step1 hzero.1
  · have step1 := ale_trans (pos_add hmP (pos_ofInt 0)) (add_mono_left ha2) (add_mono_right hb2)
    exact ale_trans (pos_add hcP (pos_ofInt 0)) hzero.2 step1

/-- For all `c ≥ 15000`, the post-June 2020 earnings exemption reaches the $10,000 cap. -/
theorem exemption2020_capped_ge_15000 {c : Amount} (hcP : Pos c)
    (hge : ale (Amount.ofInt 15000) c) :
    ale (earningsExemption2020 c) (Amount.ofInt 10000) ∧
    ale (Amount.ofInt 10000) (earningsExemption2020 c) := by
  refine ⟨exemption2020_le_10000 hcP, ?_⟩
  rw [exemption2020_unfold]
  have hge5 : ale (Amount.ofInt 5000) c :=
    ale_trans (pos_ofInt 15000)
      (by show (5000 : Int) * 1 ≤ 15000 * 1; omega) hge
  have ha : ale (Amount.ofInt 5000) (amountMin (Amount.ofInt 5000) c) := by
    rw [min_eq_left_of_le ((le_iff _ _).mpr hge5)]
    exact ale_refl _
  have hex10 : ale (Amount.ofInt 10000) (amountExcess c (Amount.ofInt 5000)) :=
    excess_ge_lit hcP hge
  have hhalf5 : ale (Amount.ofInt 5000)
      (amountMul ⟨1, 2⟩ (amountExcess c (Amount.ofInt 5000))) := by
    have hmul := mul_mono_right (r := (⟨1, 2⟩ : Amount)) (ale_zero_lit (by omega)) hex10
    exact ale_trans (pos_mul (pos_lit (by omega)) (pos_ofInt 10000))
      (by show (5000 : Int) * ((2 * 1 : Nat) : Int) ≤ (1 * 10000) * (1 : Int); omega)
      hmul
  have hb : ale (Amount.ofInt 5000)
      (amountMin (Amount.ofInt 5000)
        (amountMul ⟨1, 2⟩ (amountExcess c (Amount.ofInt 5000)))) := by
    rw [min_eq_left_of_le ((le_iff _ _).mpr hhalf5)]
    exact ale_refl _
  have hmidP := pos_add (pos_min (pos_ofInt 5000) hcP) (pos_ofInt 5000)
  have hsum := ale_trans hmidP (add_mono_left ha) (add_mono_right hb)
  exact ale_trans (pos_add (pos_ofInt 5000) (pos_ofInt 5000))
    (by show (10000 : Int) * ((1 * 1 : Nat) : Int) ≤ (5000 * 1 + 5000 * 1) * (1 : Int); omega)
    hsum

/-- The post-June 2020 earnings exemption is monotone non-decreasing in `c` (M2-009). -/
theorem exemption2020_monotone {c1 c2 : Amount} (hc1P : Pos c1) (hc2P : Pos c2)
    (hle : ale c1 c2) :
    ale (earningsExemption2020 c1) (earningsExemption2020 c2) := by
  rw [exemption2020_unfold, exemption2020_unfold]
  have h1 : ale (amountMin (Amount.ofInt 5000) c1) (amountMin (Amount.ofInt 5000) c2) :=
    min_mono_right hc1P hle
  have hex : ale (amountExcess c1 (Amount.ofInt 5000)) (amountExcess c2 (Amount.ofInt 5000)) :=
    excess_mono_left hc2P (pos_ofInt 5000) hle
  have hhalf : ale (amountMul ⟨1, 2⟩ (amountExcess c1 (Amount.ofInt 5000)))
      (amountMul ⟨1, 2⟩ (amountExcess c2 (Amount.ofInt 5000))) :=
    mul_mono_right (ale_zero_lit (by omega)) hex
  have h2 : ale
      (amountMin (Amount.ofInt 5000) (amountMul ⟨1, 2⟩ (amountExcess c1 (Amount.ofInt 5000))))
      (amountMin (Amount.ofInt 5000) (amountMul ⟨1, 2⟩ (amountExcess c2 (Amount.ofInt 5000)))) :=
    min_mono_right (pos_mul (pos_lit (by omega)) (pos_excess hc1P (pos_ofInt 5000))) hhalf
  have hmidP := pos_add (pos_min (pos_ofInt 5000) hc2P)
    (pos_min (pos_ofInt 5000) (pos_mul (pos_lit (n := 1) (d := 2) (by omega)) (pos_excess hc1P (pos_ofInt 5000))))
  exact ale_trans hmidP (add_mono_left h1) (add_mono_right h2)

/-- Post-June 2020 earnings exemption never exceeds combined earnings `c` for any `c`. -/
theorem exemption2020_le_combined {c : Amount} (hcP : Pos c) :
    ale (earningsExemption2020 c) c := by
  cases Int.le_total (c.num * (1 : Int)) ((5000 : Int) * (c.den : Int)) with
  | inl hle => exact (exemption2020_full_band_le_5000 hcP hle).1
  | inr hge =>
    rw [exemption2020_unfold]
    have h1 : ale (amountMin (Amount.ofInt 5000) c) (Amount.ofInt 5000) := min_le_left
    have hEx : amountExcess c (Amount.ofInt 5000) = amountSub c (Amount.ofInt 5000) :=
      excess_eq_sub_of_le hge
    have hsub0 : ale (Amount.ofInt 0) (amountSub c (Amount.ofInt 5000)) :=
      sub_nonneg_of_le hge
    have hhalf_le : ale (amountMul ⟨1, 2⟩ (amountSub c (Amount.ofInt 5000)))
                        (amountSub c (Amount.ofInt 5000)) := by
      have hm := mul_mono_left hsub0 (show ale (⟨1, 2⟩ : Amount) (Amount.ofInt 1) by
        show (1 : Int) * 1 ≤ 1 * 2; omega)
      have h1r : amountEq (amountMul (Amount.ofInt 1) (amountSub c (Amount.ofInt 5000)))
                          (amountSub c (Amount.ofInt 5000)) = true := by
        rw [amountEq_iff]
        have hcast : ((1 : Nat) : Int) = 1 := rfl
        simp only [amountMul, natCast_mul', Amount.ofInt, hcast, Int.one_mul]
      exact ale_trans (pos_mul (pos_ofInt 1) (pos_sub hcP (pos_ofInt 5000)))
        hm (ale_of_amountEq h1r).1
    have h2 : ale
        (amountMin (Amount.ofInt 5000) (amountMul ⟨1, 2⟩ (amountExcess c (Amount.ofInt 5000))))
        (amountSub c (Amount.ofInt 5000)) := by
      rw [hEx]
      exact ale_trans (pos_mul (pos_lit (by omega)) (pos_sub hcP (pos_ofInt 5000)))
        min_le_right hhalf_le
    have hpartP := pos_min (pos_ofInt 5000)
      (pos_mul (pos_lit (n := 1) (d := 2) (by omega)) (pos_excess hcP (pos_ofInt 5000)))
    have hsum : ale
        (amountAdd (amountMin (Amount.ofInt 5000) c)
          (amountMin (Amount.ofInt 5000) (amountMul ⟨1, 2⟩ (amountExcess c (Amount.ofInt 5000)))))
        (amountAdd (Amount.ofInt 5000) (amountSub c (Amount.ofInt 5000))) :=
      add_mono_both (pos_ofInt 5000) hpartP h1 h2
    have hcomm := (ale_of_amountEq (add_comm_eq (a := Amount.ofInt 5000)
      (b := amountSub c (Amount.ofInt 5000)))).1
    have hcancel := (ale_of_amountEq (sub_add_cancel_eq (a := c) (b := Amount.ofInt 5000))).1
    exact ale_trans (pos_add (pos_sub hcP (pos_ofInt 5000)) (pos_ofInt 5000))
      (ale_trans (pos_add (pos_ofInt 5000) (pos_sub hcP (pos_ofInt 5000))) hsum hcomm)
      hcancel

/-- Pre-July 2008 employment earnings exemption is non-negative for `empInc ≥ 0` (M2-001). -/
theorem exemptionPre2008_nonneg {empInc : Amount}
    (h0 : ale (Amount.ofInt 0) empInc) :
    ale (Amount.ofInt 0) (earningsExemptionPre2008 empInc) := by
  rw [exemptionPre2008_unfold]
  exact min_nonneg (ale_zero_lit (by omega)) (mul_nonneg (ale_zero_lit (by omega)) h0)

/-- Pre-July 2008 employment earnings exemption is unconditionally at most $500 (M2-002). -/
theorem exemptionPre2008_le_500 (empInc : Amount) :
    ale (earningsExemptionPre2008 empInc) (Amount.ofInt 500) := by
  rw [exemptionPre2008_unfold]
  exact min_le_left

/-- Pre-July 2008 employment earnings exemption never exceeds `1/5 × empInc`. -/
theorem exemptionPre2008_le_fifth (empInc : Amount) :
    ale (earningsExemptionPre2008 empInc) (amountMul ⟨1, 5⟩ empInc) := by
  rw [exemptionPre2008_unfold]
  exact min_le_right

/-- Pre-July 2008 employment earnings exemption is monotone in `empInc` (M2-003). -/
theorem exemptionPre2008_monotone : Monotone earningsExemptionPre2008 := by
  intro x y hx _ hxy
  rw [exemptionPre2008_unfold, exemptionPre2008_unfold]
  exact min_mono_right (pos_mul (pos_lit (by omega)) hx)
    (mul_mono_right (ale_zero_lit (by omega)) hxy)

/-- For `empInc ≤ $2,500`, the pre-July 2008 exemption equals `1/5 × empInc`. -/
theorem exemptionPre2008_linear_le_2500 {empInc : Amount}
    (hle : ale empInc (Amount.ofInt 2500)) :
    ale (earningsExemptionPre2008 empInc) (amountMul ⟨1, 5⟩ empInc) ∧
    ale (amountMul ⟨1, 5⟩ empInc) (earningsExemptionPre2008 empInc) := by
  refine ⟨exemptionPre2008_le_fifth empInc, ?_⟩
  rw [exemptionPre2008_unfold]
  have h500 : ale (amountMul ⟨1, 5⟩ empInc) (Amount.ofInt 500) := by
    have hmul := mul_mono_right (r := (⟨1, 5⟩ : Amount)) (ale_zero_lit (by omega)) hle
    exact ale_trans (pos_mul (pos_lit (by omega)) (pos_ofInt 2500)) hmul
      (by show (1 * 2500 : Int) * (1 : Int) ≤ 500 * ((5 * 1 : Nat) : Int); omega)
  by_cases h : amountLe (Amount.ofInt 500) (amountMul ⟨1, 5⟩ empInc) = true
  · rw [min_eq_left_of_le h]; exact h500
  · rw [min_eq_right_of_not_le h]; exact ale_refl _

/-- For `empInc ≥ $2,500`, the pre-July 2008 exemption saturates at $500. -/
theorem exemptionPre2008_capped_ge_2500 {empInc : Amount}
    (hge : ale (Amount.ofInt 2500) empInc) :
    ale (earningsExemptionPre2008 empInc) (Amount.ofInt 500) ∧
    ale (Amount.ofInt 500) (earningsExemptionPre2008 empInc) := by
  refine ⟨exemptionPre2008_le_500 empInc, ?_⟩
  rw [exemptionPre2008_unfold]
  have h500 : ale (Amount.ofInt 500) (amountMul ⟨1, 5⟩ empInc) := by
    have hmul := mul_mono_right (r := (⟨1, 5⟩ : Amount)) (ale_zero_lit (by omega)) hge
    exact ale_trans (pos_mul (pos_lit (by omega)) (pos_ofInt 2500))
      (by show (500 : Int) * ((5 * 1 : Nat) : Int) ≤ (1 * 2500) * (1 : Int); omega) hmul
  rw [min_eq_left_of_le ((le_iff _ _).mpr h500)]
  exact ale_refl _

/-- Pre-July 1999 (`OAS-13`) and pre-July 2008 (`OAS-2-INCOME-A1A`) carry identical formulas. -/
theorem exemptionPre1999_eq_pre2008 (empInc : Amount) :
    earningsExemptionPre1999 empInc = earningsExemptionPre2008 empInc := rfl

/-- Pre-July 1999 employment exemption (`OAS-13`) is non-negative for `empInc ≥ 0` (M2-070). -/
theorem exemptionPre1999_nonneg {empInc : Amount}
    (h0 : ale (Amount.ofInt 0) empInc) :
    ale (Amount.ofInt 0) (earningsExemptionPre1999 empInc) :=
  exemptionPre2008_nonneg h0

/-- Pre-July 1999 employment exemption (`OAS-13`) is unconditionally at most $500 (M2-071). -/
theorem exemptionPre1999_le_500 (empInc : Amount) :
    ale (earningsExemptionPre1999 empInc) (Amount.ofInt 500) :=
  exemptionPre2008_le_500 empInc

/-- Pre-July 1999 employment exemption (`OAS-13`) is monotone in `empInc` (M2-072). -/
theorem exemptionPre1999_monotone : Monotone earningsExemptionPre1999 :=
  exemptionPre2008_monotone

/-- July 2008–June 2020 employment exemption (`OAS-2-INCOME-A1B`) is non-negative for `empInc ≥ 0` (M2-004). -/
theorem exemption2008_nonneg {empInc : Amount}
    (h0 : ale (Amount.ofInt 0) empInc) :
    ale (Amount.ofInt 0) (earningsExemption2008 empInc) := by
  rw [exemption2008_unfold]
  exact min_nonneg (ale_zero_lit (by omega)) h0

/-- July 2008–June 2020 employment exemption (`OAS-2-INCOME-A1B`) is unconditionally at most $3,500 (M2-005). -/
theorem exemption2008_le_3500 (empInc : Amount) :
    ale (earningsExemption2008 empInc) (Amount.ofInt 3500) := by
  rw [exemption2008_unfold]
  exact min_le_left

/-- July 2008–June 2020 employment exemption (`OAS-2-INCOME-A1B`) is monotone in `empInc` (M2-006). -/
theorem exemption2008_monotone : Monotone earningsExemption2008 := by
  intro x y hx _ hxy
  rw [exemption2008_unfold, exemption2008_unfold]
  exact min_mono_right hx hxy

/-- For `empInc ≤ $3,500`, the 2008–2020 exemption equals `empInc`. -/
theorem exemption2008_full_le_3500 {empInc : Amount}
    (hle : ale empInc (Amount.ofInt 3500)) :
    ale (earningsExemption2008 empInc) empInc ∧ ale empInc (earningsExemption2008 empInc) := by
  rw [exemption2008_unfold]
  refine ⟨min_le_right, ?_⟩
  by_cases h : amountLe (Amount.ofInt 3500) empInc = true
  · rw [min_eq_left_of_le h]; exact hle
  · rw [min_eq_right_of_not_le h]; exact ale_refl _

/-- For `empInc ≥ $3,500`, the 2008–2020 exemption saturates at $3,500. -/
theorem exemption2008_capped_ge_3500 {empInc : Amount}
    (hge : ale (Amount.ofInt 3500) empInc) :
    ale (earningsExemption2008 empInc) (Amount.ofInt 3500) ∧
    ale (Amount.ofInt 3500) (earningsExemption2008 empInc) := by
  refine ⟨exemption2008_le_3500 empInc, ?_⟩
  rw [exemption2008_unfold, min_eq_left_of_le ((le_iff _ _).mpr hge)]
  exact ale_refl _

/-- Historical dominance (1999/pre-2008 ≤ 2008–2020): for all `empInc ≥ 0`,
    `min(500, empInc / 5) ≤ min(3500, empInc)`. -/
theorem exemptionPre2008_le_exemption2008 {empInc : Amount}
    (hP : Pos empInc) (h0 : ale (Amount.ofInt 0) empInc) :
    ale (earningsExemptionPre2008 empInc) (earningsExemption2008 empInc) := by
  rw [exemptionPre2008_unfold, exemption2008_unfold]
  have h500_3500 : ale (Amount.ofInt 500) (Amount.ofInt 3500) := by
    show (500 : Int) * 1 ≤ 3500 * 1; omega
  have hfifth_le : ale (amountMul ⟨1, 5⟩ empInc) empInc := by
    have hm := mul_mono_left h0 (show ale (⟨1, 5⟩ : Amount) (Amount.ofInt 1) by
      show (1 : Int) * 1 ≤ 1 * 5; omega)
    have h1r : amountEq (amountMul (Amount.ofInt 1) empInc) empInc = true := by
      rw [amountEq_iff]
      have hcast : ((1 : Nat) : Int) = 1 := rfl
      simp only [amountMul, natCast_mul', Amount.ofInt, hcast, Int.one_mul]
    exact ale_trans (pos_mul (pos_ofInt 1) hP) hm (ale_of_amountEq h1r).1
  exact ale_trans (pos_min (pos_ofInt 3500) (pos_mul (pos_lit (by omega)) hP))
    (min_mono_left (pos_ofInt 500) h500_3500)
    (min_mono_right (pos_mul (pos_lit (by omega)) hP) hfifth_le)

/-- Historical dominance (2008–2020 ≤ post-June 2020): for all `empInc`,
    `min(3500, empInc) ≤ earningsExemption2020 empInc`. -/
theorem exemption2008_le_exemption2020 {empInc : Amount}
    (hP : Pos empInc) :
    ale (earningsExemption2008 empInc) (earningsExemption2020 empInc) := by
  rw [exemption2008_unfold, exemption2020_unfold]
  have h1 : ale (amountMin (Amount.ofInt 3500) empInc) (amountMin (Amount.ofInt 5000) empInc) :=
    min_mono_left (pos_ofInt 3500) (by show (3500 : Int) * 1 ≤ 5000 * 1; omega)
  have h2 : ale (Amount.ofInt 0)
      (amountMin (Amount.ofInt 5000) (amountMul ⟨1, 2⟩ (amountExcess empInc (Amount.ofInt 5000)))) :=
    min_nonneg (ale_zero_lit (by omega)) (mul_nonneg (ale_zero_lit (by omega)) excess_nonneg)
  exact ale_trans (pos_min (pos_ofInt 5000) hP) h1 (add_ge_left_of_nonneg h2)

-- ============================================================================
/-! ## 2. Dividend tax credit deduction (`OAS-2-INCOME-D`) & SQF (`OAS-2-SQF`) -/
-- ============================================================================

private theorem dividendCreditDeduction_unfold (sec121 taxOtherwise : Amount) :
    dividendCreditDeduction sec121 taxOtherwise =
      amountMul (Amount.ofInt 3) (amountExcess sec121 taxOtherwise) := rfl

private theorem sqfSqi_unfold (yearsRounded : Amount) :
    sqfSqi yearsRounded = amountMul ⟨1, 10⟩ yearsRounded := rfl

/-- Dividend tax credit deduction (`OAS-2-INCOME-D`) is unconditionally non-negative (M2-010). -/
theorem dividendCreditDeduction_nonneg (taxOtherwise : Amount) :
    Floor (fun sec121 => dividendCreditDeduction sec121 taxOtherwise) := by
  intro sec121
  dsimp only
  rw [dividendCreditDeduction_unfold]
  exact mul_nonneg (ale_zero_lit (by omega)) excess_nonneg

/-- Dividend tax credit deduction (`OAS-2-INCOME-D`) is monotone in `sec121` (M2-011). -/
theorem dividendCreditDeduction_monotone_sec121 {taxOtherwise : Amount} (htP : Pos taxOtherwise) :
    Monotone (fun sec121 => dividendCreditDeduction sec121 taxOtherwise) := by
  intro x y _ hy hxy
  dsimp only
  rw [dividendCreditDeduction_unfold, dividendCreditDeduction_unfold]
  exact mul_mono_right (ale_zero_lit (by omega)) (excess_mono_left hy htP hxy)

/-- Dividend tax credit deduction (`OAS-2-INCOME-D`) is antitone in `taxOtherwise` (M2-012). -/
theorem dividendCreditDeduction_antitone_tax {sec121 : Amount} (hsP : Pos sec121) :
    Antitone (fun taxOtherwise => dividendCreditDeduction sec121 taxOtherwise) := by
  intro x y hx _ hxy
  dsimp only
  rw [dividendCreditDeduction_unfold, dividendCreditDeduction_unfold]
  exact mul_mono_right (ale_zero_lit (by omega)) (excess_anti_right hsP hx hxy)

/-- Dividend tax credit deduction is zero whenever `sec121 ≤ taxOtherwise`. -/
theorem dividendCreditDeduction_zero_of_le {sec121 taxOtherwise : Amount}
    (hle : ale sec121 taxOtherwise) :
    ale (dividendCreditDeduction sec121 taxOtherwise) (Amount.ofInt 0) ∧
    ale (Amount.ofInt 0) (dividendCreditDeduction sec121 taxOtherwise) := by
  rw [dividendCreditDeduction_unfold]
  have hex := ale_of_amountEq (excess_eq_zero hle)
  exact rate_zero_bounds (ale_zero_lit (by omega)) (pos_ofInt 3) hex.1 hex.2

/-- Dividend tax credit deduction has rate-3 `ClawbackBound` in `taxOtherwise`. -/
theorem dividendCreditDeduction_clawback_tax {sec121 : Amount} (hsP : Pos sec121) :
    ClawbackBound (fun taxOtherwise => dividendCreditDeduction sec121 taxOtherwise) (Amount.ofInt 3) := by
  intro x y hx hy hxy
  dsimp only
  rw [dividendCreditDeduction_unfold, dividendCreditDeduction_unfold]
  have h1 : ale (amountSub (amountMul (Amount.ofInt 3) (amountExcess sec121 x))
                           (amountMul (Amount.ofInt 3) (amountExcess sec121 y)))
                (amountMul (Amount.ofInt 3) (amountSub (amountExcess sec121 x) (amountExcess sec121 y))) :=
    (ale_of_amountEq mul_sub_distrib_eq).1
  have h2 : ale (amountMul (Amount.ofInt 3) (amountSub (amountExcess sec121 x) (amountExcess sec121 y)))
                (amountMul (Amount.ofInt 3) (amountSub y x)) :=
    mul_mono_right (ale_zero_lit (by omega)) (excess_lipschitz_right hsP hx hxy)
  exact ale_trans (pos_mul (pos_ofInt 3) (pos_sub (pos_excess hsP hx) (pos_excess hsP hy))) h1 h2

/-- Special qualifying factor (`OAS-2-SQF`, SQI branch) is non-negative for `yearsRounded ≥ 0` (M2-013). -/
theorem sqfSqi_nonneg {yearsRounded : Amount}
    (h0 : ale (Amount.ofInt 0) yearsRounded) :
    ale (Amount.ofInt 0) (sqfSqi yearsRounded) := by
  rw [sqfSqi_unfold]
  exact mul_nonneg (ale_zero_lit (by omega)) h0

/-- Special qualifying factor (`OAS-2-SQF`, SQI branch) is monotone in `yearsRounded` (M2-014). -/
theorem sqfSqi_monotone : Monotone sqfSqi := by
  intro x y _ _ hxy
  rw [sqfSqi_unfold, sqfSqi_unfold]
  exact mul_mono_right (ale_zero_lit (by omega)) hxy

/-- Special qualifying factor (`OAS-2-SQF`) is at most `1` whenever `yearsRounded ≤ 10`. -/
theorem sqfSqi_le_one_of_le_ten {yearsRounded : Amount}
    (hle : ale yearsRounded (Amount.ofInt 10)) :
    ale (sqfSqi yearsRounded) (Amount.ofInt 1) := by
  rw [sqfSqi_unfold]
  have hmul := mul_mono_right (r := (⟨1, 10⟩ : Amount)) (ale_zero_lit (by omega)) hle
  exact ale_trans (pos_mul (pos_lit (by omega)) (pos_ofInt 10)) hmul
    (by show (1 * 10 : Int) * (1 : Int) ≤ 1 * ((10 * 1 : Nat) : Int); omega)

-- ============================================================================
/-! ## 3. April 1, 2005 base GIS & 2006/2007 additions (`OAS-12-1-*`, `OAS-12-1.1-*`, `OAS-12-1.2-*`) -/
-- ============================================================================

private theorem gis2005Single_unfold (mbi : Amount) :
    gis2005Single mbi = amountExcess ⟨56293, 100⟩ (amountMul ⟨1, 2⟩ mbi) := rfl

private theorem gis2005Couple_unfold (mbi : Amount) :
    gis2005Couple mbi = amountExcess ⟨36667, 100⟩ (amountMul ⟨1, 2⟩ mbi) := rfl

private theorem gisJan2006Single_unfold (baseSupp : Amount) :
    gisJan2006Single baseSupp = amountAdd baseSupp (Amount.ofInt 18) := rfl

private theorem gisJan2006Couple_unfold (baseSupp : Amount) :
    gisJan2006Couple baseSupp = amountAdd baseSupp ⟨29, 2⟩ := rfl

/-- April 1, 2005 single GIS formula is non-negative for all `mbiRounded` (M2-015). -/
theorem gis2005_single_nonneg (mbi : Amount) :
    ale (Amount.ofInt 0) (gis2005Single mbi) := by
  rw [gis2005Single_unfold]
  exact excess_nonneg

/-- April 1, 2005 dual-pensioner couple GIS formula is non-negative for all `mbiRounded` (M2-018). -/
theorem gis2005_couple_nonneg (mbi : Amount) :
    ale (Amount.ofInt 0) (gis2005Couple mbi) := by
  rw [gis2005Couple_unfold]
  exact excess_nonneg

/-- At any identical `mbiRounded`, the April 1, 2005 single GIS formula is ≥ the couple formula. -/
theorem gis2005_single_ge_couple {mbi : Amount} (hmbiP : Pos mbi) :
    ale (gis2005Couple mbi) (gis2005Single mbi) := by
  rw [gis2005Couple_unfold, gis2005Single_unfold]
  exact excess_mono_left (pos_lit (by omega)) (pos_mul (pos_lit (by omega)) hmbiP)
    (by show (36667 : Int) * 100 ≤ 56293 * 100; omega)

/-- April 1, 2005 single GIS formula is antitone in `mbiRounded` (M2-016). -/
theorem gis2005_single_antitone : Antitone gis2005Single := by
  intro x y hx _ hxy
  rw [gis2005Single_unfold, gis2005Single_unfold]
  exact excess_anti_right (pos_lit (by omega)) (pos_mul (pos_lit (by omega)) hx)
    (mul_mono_right (ale_zero_lit (by omega)) hxy)

/-- April 1, 2005 single GIS formula has exact rate-`1/2` `ClawbackBound` in `mbiRounded` (M2-017). -/
theorem gis2005_single_clawback : ClawbackBound gis2005Single ⟨1, 2⟩ :=
  clawback_excess_rate (pos_lit (by omega)) (ale_zero_lit (by omega)) (pos_lit (by omega))

/-- April 1, 2005 single GIS formula never exceeds $562.93 for `mbi ≥ 0`. -/
theorem gis2005_single_le_max {mbi : Amount} (hmbi0 : ale (Amount.ofInt 0) mbi) :
    ale (gis2005Single mbi) ⟨56293, 100⟩ := by
  rw [gis2005Single_unfold]
  exact excess_le_left (ale_zero_lit (by omega)) (mul_nonneg (ale_zero_lit (by omega)) hmbi0)

/-- April 1, 2005 single GIS formula is zero whenever `mbiRounded ≥ $1,125.86`. -/
theorem gis2005_single_zero_of_ge {mbi : Amount} (hge : ale ⟨56293, 50⟩ mbi) :
    amountEq (gis2005Single mbi) (Amount.ofInt 0) = true := by
  rw [gis2005Single_unfold]
  have hhalf := mul_mono_right (r := (⟨1, 2⟩ : Amount)) (ale_zero_lit (by omega)) hge
  have hle : ale (⟨56293, 100⟩ : Amount) (amountMul ⟨1, 2⟩ mbi) :=
    ale_trans (pos_mul (pos_lit (by omega)) (pos_lit (by omega)))
      (by show (56293 : Int) * ((2 * 50 : Nat) : Int) ≤ (1 * 56293) * (100 : Int); omega)
      hhalf
  exact excess_eq_zero hle

/-- April 1, 2005 dual-pensioner couple GIS formula is antitone in `mbiRounded` (M2-019). -/
theorem gis2005_couple_antitone : Antitone gis2005Couple := by
  intro x y hx _ hxy
  rw [gis2005Couple_unfold, gis2005Couple_unfold]
  exact excess_anti_right (pos_lit (by omega)) (pos_mul (pos_lit (by omega)) hx)
    (mul_mono_right (ale_zero_lit (by omega)) hxy)

/-- April 1, 2005 couple GIS formula has exact rate-`1/2` `ClawbackBound` in `mbiRounded` (M2-020). -/
theorem gis2005_couple_clawback : ClawbackBound gis2005Couple ⟨1, 2⟩ :=
  clawback_excess_rate (pos_lit (by omega)) (ale_zero_lit (by omega)) (pos_lit (by omega))

/-- April 1, 2005 couple GIS formula never exceeds $366.67 for `mbi ≥ 0`. -/
theorem gis2005_couple_le_max {mbi : Amount} (hmbi0 : ale (Amount.ofInt 0) mbi) :
    ale (gis2005Couple mbi) ⟨36667, 100⟩ := by
  rw [gis2005Couple_unfold]
  exact excess_le_left (ale_zero_lit (by omega)) (mul_nonneg (ale_zero_lit (by omega)) hmbi0)

/-- April 1, 2005 couple GIS formula is zero whenever `mbiRounded ≥ $733.34`. -/
theorem gis2005_couple_zero_of_ge {mbi : Amount} (hge : ale ⟨36667, 50⟩ mbi) :
    amountEq (gis2005Couple mbi) (Amount.ofInt 0) = true := by
  rw [gis2005Couple_unfold]
  have hhalf := mul_mono_right (r := (⟨1, 2⟩ : Amount)) (ale_zero_lit (by omega)) hge
  have hle : ale (⟨36667, 100⟩ : Amount) (amountMul ⟨1, 2⟩ mbi) :=
    ale_trans (pos_mul (pos_lit (by omega)) (pos_lit (by omega)))
      (by show (36667 : Int) * ((2 * 50 : Nat) : Int) ≤ (1 * 36667) * (100 : Int); omega)
      hhalf
  exact excess_eq_zero hle

/-- Jan 2006 single addition (`OAS-12-1.1-SINGLE`) is non-negative for `baseSupp ≥ 0` (M2-021). -/
theorem gisJan2006Single_nonneg {baseSupp : Amount}
    (h0 : ale (Amount.ofInt 0) baseSupp) :
    ale (Amount.ofInt 0) (gisJan2006Single baseSupp) := by
  rw [gisJan2006Single_unfold]
  exact add_nonneg h0 (ale_zero_lit (by omega))

/-- Jan 2006 single addition (`OAS-12-1.1-SINGLE`) is monotone in `baseSupp` (M2-022). -/
theorem gisJan2006Single_monotone : Monotone gisJan2006Single := by
  intro x y _ _ hxy
  rw [gisJan2006Single_unfold, gisJan2006Single_unfold]
  exact add_mono_left hxy

/-- Jan 2006 single addition is always at least `baseSupp`. -/
theorem gisJan2006Single_ge_base (baseSupp : Amount) :
    ale baseSupp (gisJan2006Single baseSupp) := by
  rw [gisJan2006Single_unfold]
  exact add_ge_left_of_nonneg (ale_zero_lit (by omega))

/-- Jan 2006 couple addition (`OAS-12-1.1-COUPLE`) is non-negative for `baseSupp ≥ 0` (M2-023). -/
theorem gisJan2006Couple_nonneg {baseSupp : Amount}
    (h0 : ale (Amount.ofInt 0) baseSupp) :
    ale (Amount.ofInt 0) (gisJan2006Couple baseSupp) := by
  rw [gisJan2006Couple_unfold]
  exact add_nonneg h0 (ale_zero_lit (by omega))

/-- Jan 2006 couple addition (`OAS-12-1.1-COUPLE`) is monotone in `baseSupp` (M2-024). -/
theorem gisJan2006Couple_monotone : Monotone gisJan2006Couple := by
  intro x y _ _ hxy
  rw [gisJan2006Couple_unfold, gisJan2006Couple_unfold]
  exact add_mono_left hxy

/-- Jan 2006 couple addition is always at least `baseSupp`. -/
theorem gisJan2006Couple_ge_base (baseSupp : Amount) :
    ale baseSupp (gisJan2006Couple baseSupp) := by
  rw [gisJan2006Couple_unfold]
  exact add_ge_left_of_nonneg (ale_zero_lit (by omega))

/-- At equal `baseSupp`, the Jan 2006 single addition (`+$18`) is ≥ the couple addition (`+$14.50`). -/
theorem gisJan2006_single_ge_couple (baseSupp : Amount) :
    ale (gisJan2006Couple baseSupp) (gisJan2006Single baseSupp) := by
  rw [gisJan2006Couple_unfold, gisJan2006Single_unfold]
  exact add_mono_right (by show (29 : Int) * 1 ≤ 18 * 2; omega)

/-- Jan 2007 (`OAS-12-1.2-SINGLE`) and Jan 2006 (`OAS-12-1.1-SINGLE`) carry identical formulas. -/
theorem gisJan2007Single_eq_jan2006 (baseSupp : Amount) :
    gisJan2007Single baseSupp = gisJan2006Single baseSupp := rfl

/-- Jan 2007 single addition (`OAS-12-1.2-SINGLE`) is non-negative for `baseSupp ≥ 0` (M2-025). -/
theorem gisJan2007Single_nonneg {baseSupp : Amount}
    (h0 : ale (Amount.ofInt 0) baseSupp) :
    ale (Amount.ofInt 0) (gisJan2007Single baseSupp) :=
  gisJan2006Single_nonneg h0

/-- Jan 2007 single addition (`OAS-12-1.2-SINGLE`) is monotone in `baseSupp` (M2-026). -/
theorem gisJan2007Single_monotone : Monotone gisJan2007Single :=
  gisJan2006Single_monotone

/-- Jan 2007 (`OAS-12-1.2-COUPLE`) and Jan 2006 (`OAS-12-1.1-COUPLE`) carry identical formulas. -/
theorem gisJan2007Couple_eq_jan2006 (baseSupp : Amount) :
    gisJan2007Couple baseSupp = gisJan2006Couple baseSupp := rfl

/-- Jan 2007 couple addition (`OAS-12-1.2-COUPLE`) is non-negative for `baseSupp ≥ 0` (M2-027). -/
theorem gisJan2007Couple_nonneg {baseSupp : Amount}
    (h0 : ale (Amount.ofInt 0) baseSupp) :
    ale (Amount.ofInt 0) (gisJan2007Couple baseSupp) :=
  gisJan2006Couple_nonneg h0

/-- Jan 2007 couple addition (`OAS-12-1.2-COUPLE`) is monotone in `baseSupp` (M2-028). -/
theorem gisJan2007Couple_monotone : Monotone gisJan2007Couple :=
  gisJan2006Couple_monotone

/-- At equal `baseSupp`, the Jan 2007 single addition (`+$18`) is ≥ the couple addition (`+$14.50`). -/
theorem gisJan2007_single_ge_couple (baseSupp : Amount) :
    ale (gisJan2007Couple baseSupp) (gisJan2007Single baseSupp) :=
  gisJan2006_single_ge_couple baseSupp

-- ============================================================================
/-! ## 4. Indexed GIS (`OAS-12-2`), ratchet (`OAS-12-3`), general (`OAS-12-5`), couple floor (`OAS-12-5.1`) -/
-- ============================================================================

private theorem gisIndexed_unfold (prevMax cpiRatio mbi : Amount) :
    gisIndexed prevMax cpiRatio mbi =
      amountExcess (amountMul prevMax cpiRatio) (amountMul ⟨1, 2⟩ mbi) := rfl

private theorem gisMaxRatchet_unfold (indexedMax prevMax : Amount) :
    gisMaxRatchet indexedMax prevMax = amountMax indexedMax prevMax := rfl

private theorem gisGeneral_unfold (maxSupp fullPension pension sqf mbi : Amount) :
    gisGeneral maxSupp fullPension pension sqf mbi =
      amountSub
        (amountMul (amountSub (amountAdd maxSupp fullPension) pension) sqf)
        (amountMul ⟨1, 2⟩ mbi) := rfl

private theorem gisCoupleFloor_unfold (suppIfSingle otherPension otherSupp : Amount) :
    gisCoupleFloor suppIfSingle otherPension otherSupp =
      amountExcess suppIfSingle (amountAdd otherPension otherSupp) := rfl

/-- Quarterly indexed GIS (`OAS-12-2`) is unconditionally non-negative (M2-029). -/
theorem gisIndexed_nonneg (prevMax cpiRatio : Amount) :
    Floor (gisIndexed prevMax cpiRatio) := by
  intro mbi
  rw [gisIndexed_unfold]
  exact excess_nonneg

/-- Quarterly indexed GIS (`OAS-12-2`) is antitone in `mbiRounded` (M2-030). -/
theorem gisIndexed_antitone_mbi {prevMax cpiRatio : Amount}
    (hpP : Pos prevMax) (hcP : Pos cpiRatio) :
    Antitone (gisIndexed prevMax cpiRatio) := by
  intro x y hx _ hxy
  rw [gisIndexed_unfold, gisIndexed_unfold]
  exact excess_anti_right (pos_mul hpP hcP) (pos_mul (pos_lit (by omega)) hx)
    (mul_mono_right (ale_zero_lit (by omega)) hxy)

/-- Quarterly indexed GIS (`OAS-12-2`) has exact rate-`1/2` `ClawbackBound` in `mbiRounded` (M2-031). -/
theorem gisIndexed_clawback_mbi {prevMax cpiRatio : Amount}
    (hpP : Pos prevMax) (hcP : Pos cpiRatio) :
    ClawbackBound (gisIndexed prevMax cpiRatio) ⟨1, 2⟩ := by
  intro x y hx hy hxy
  rw [gisIndexed_unfold, gisIndexed_unfold]
  exact clawback_excess_rate (pos_mul hpP hcP) (ale_zero_lit (by omega)) (pos_lit (by omega)) x y hx hy hxy

/-- Quarterly indexed GIS (`OAS-12-2`) is monotone in `prevMax` when `cpiRatio ≥ 0`. -/
theorem gisIndexed_monotone_prevMax {cpiRatio mbi : Amount}
    (hcP : Pos cpiRatio) (hc0 : ale (Amount.ofInt 0) cpiRatio) (hmP : Pos mbi) :
    Monotone (fun prevMax => gisIndexed prevMax cpiRatio mbi) := by
  intro x y _ hy hxy
  dsimp only
  rw [gisIndexed_unfold, gisIndexed_unfold]
  exact excess_mono_left (pos_mul hy hcP) (pos_mul (pos_lit (by omega)) hmP)
    (mul_mono_left hc0 hxy)

/-- Quarterly indexed GIS (`OAS-12-2`) is monotone in `cpiRatio` when `prevMax ≥ 0`. -/
theorem gisIndexed_monotone_cpiRatio {prevMax mbi : Amount}
    (hpP : Pos prevMax) (hp0 : ale (Amount.ofInt 0) prevMax) (hmP : Pos mbi) :
    Monotone (fun cpiRatio => gisIndexed prevMax cpiRatio mbi) := by
  intro x y _ hy hxy
  dsimp only
  rw [gisIndexed_unfold, gisIndexed_unfold]
  exact excess_mono_left (pos_mul hpP hy) (pos_mul (pos_lit (by omega)) hmP)
    (mul_mono_right hp0 hxy)

/-- Quarterly indexed GIS (`OAS-12-2`) never exceeds `prevMax × cpiRatio` on non-negative inputs. -/
theorem gisIndexed_le_indexedMax {prevMax cpiRatio mbi : Amount}
    (hp0 : ale (Amount.ofInt 0) prevMax) (hc0 : ale (Amount.ofInt 0) cpiRatio)
    (hm0 : ale (Amount.ofInt 0) mbi) :
    ale (gisIndexed prevMax cpiRatio mbi) (amountMul prevMax cpiRatio) := by
  rw [gisIndexed_unfold]
  exact excess_le_left (mul_nonneg hp0 hc0) (mul_nonneg (ale_zero_lit (by omega)) hm0)

/-- Maximum GIS downward ratchet (`OAS-12-3`) is non-negative whenever `indexedMax ≥ 0`
    (in particular when both inputs are non-negative, M2-032). -/
theorem gisMaxRatchet_nonneg {indexedMax prevMax : Amount}
    (hiP : Pos indexedMax) (hi0 : ale (Amount.ofInt 0) indexedMax) :
    ale (Amount.ofInt 0) (gisMaxRatchet indexedMax prevMax) := by
  rw [gisMaxRatchet_unfold]
  exact max_nonneg_of_left hi0 hiP

/-- Maximum GIS downward ratchet (`OAS-12-3`) is also non-negative whenever `prevMax ≥ 0`. -/
theorem gisMaxRatchet_nonneg_of_prev {indexedMax prevMax : Amount}
    (hpP : Pos prevMax) (hp0 : ale (Amount.ofInt 0) prevMax) :
    ale (Amount.ofInt 0) (gisMaxRatchet indexedMax prevMax) := by
  rw [gisMaxRatchet_unfold]
  exact max_nonneg_of_right hp0 hpP

/-- Maximum GIS downward ratchet (`OAS-12-3`) is monotone in `indexedMax` (M2-033). -/
theorem gisMaxRatchet_monotone_indexed (prevMax : Amount) :
    Monotone (fun indexedMax => gisMaxRatchet indexedMax prevMax) := by
  intro x y _ hy hxy
  dsimp only
  rw [gisMaxRatchet_unfold, gisMaxRatchet_unfold]
  exact max_mono_left hy hxy

/-- Maximum GIS downward ratchet (`OAS-12-3`) is monotone in `prevMax` (M2-034). -/
theorem gisMaxRatchet_monotone_prev (indexedMax : Amount) :
    Monotone (fun prevMax => gisMaxRatchet indexedMax prevMax) := by
  intro x y _ hy hxy
  dsimp only
  rw [gisMaxRatchet_unfold, gisMaxRatchet_unfold]
  exact max_mono_right hy hxy

/-- Statutory downward-ratchet guarantee (`OAS-12-3`): maximum GIS never falls below `prevMax`. -/
theorem gisMaxRatchet_ge_prevMax (indexedMax prevMax : Amount) :
    ale prevMax (gisMaxRatchet indexedMax prevMax) := by
  rw [gisMaxRatchet_unfold]
  exact max_ge_right

/-- Maximum GIS downward ratchet (`OAS-12-3`) is always at least `indexedMax`. -/
theorem gisMaxRatchet_ge_indexedMax (indexedMax prevMax : Amount) :
    ale indexedMax (gisMaxRatchet indexedMax prevMax) := by
  rw [gisMaxRatchet_unfold]
  exact max_ge_left

/-- Under CPI deflation (`indexedMax ≤ prevMax`), `OAS-12-3` freezes at `prevMax`. -/
theorem gisMaxRatchet_eq_prevMax_of_deflation {indexedMax prevMax : Amount}
    (hle : ale indexedMax prevMax) :
    gisMaxRatchet indexedMax prevMax = prevMax := by
  rw [gisMaxRatchet_unfold, max_eq_right_of_le ((le_iff _ _).mpr hle)]

/-- Under CPI growth (`prevMax ≤ indexedMax`), `OAS-12-3` equals `indexedMax`. -/
theorem gisMaxRatchet_eq_indexedMax_of_inflation {indexedMax prevMax : Amount}
    (hge : ale prevMax indexedMax) :
    ale (gisMaxRatchet indexedMax prevMax) indexedMax ∧
    ale indexedMax (gisMaxRatchet indexedMax prevMax) := by
  refine ⟨?_, gisMaxRatchet_ge_indexedMax indexedMax prevMax⟩
  rw [gisMaxRatchet_unfold]
  by_cases h : amountLe indexedMax prevMax = true
  · rw [max_eq_right_of_le h]; exact hge
  · rw [max_eq_left_of_not_le h]; exact ale_refl _

/-- General post-1997 GIS formula (`OAS-12-5`) is antitone in `mbiRounded` (M2-035). -/
theorem gisGeneral_antitone_mbi (maxSupp fullPension pension sqf : Amount) :
    Antitone (gisGeneral maxSupp fullPension pension sqf) := by
  intro x y _ _ hxy
  rw [gisGeneral_unfold, gisGeneral_unfold]
  exact sub_anti_right (mul_mono_right (ale_zero_lit (by omega)) hxy)

/-- General post-1997 GIS formula (`OAS-12-5`) has exact rate-`1/2` `ClawbackBound` in `mbiRounded` (M2-036). -/
theorem gisGeneral_clawback_mbi (maxSupp fullPension pension sqf : Amount) :
    ClawbackBound (gisGeneral maxSupp fullPension pension sqf) ⟨1, 2⟩ := by
  intro x y hx hy hxy
  rw [gisGeneral_unfold, gisGeneral_unfold]
  exact clawback_sub_rate (pos_lit (by omega)) x y hx hy hxy

/-- General post-1997 GIS formula (`OAS-12-5`) is monotone in `maxSupp` for `sqf ≥ 0`. -/
theorem gisGeneral_monotone_maxSupp {fullPension pension sqf mbi : Amount}
    (hsqf0 : ale (Amount.ofInt 0) sqf) :
    Monotone (fun maxSupp => gisGeneral maxSupp fullPension pension sqf mbi) := by
  intro x y _ _ hxy
  dsimp only
  rw [gisGeneral_unfold, gisGeneral_unfold]
  exact sub_mono_left (mul_mono_left hsqf0 (sub_mono_left (add_mono_left hxy)))

/-- General post-1997 GIS formula (`OAS-12-5`) is monotone in `fullPension` for `sqf ≥ 0`. -/
theorem gisGeneral_monotone_fullPension {maxSupp pension sqf mbi : Amount}
    (hsqf0 : ale (Amount.ofInt 0) sqf) :
    Monotone (fun fullPension => gisGeneral maxSupp fullPension pension sqf mbi) := by
  intro x y _ _ hxy
  dsimp only
  rw [gisGeneral_unfold, gisGeneral_unfold]
  exact sub_mono_left (mul_mono_left hsqf0 (sub_mono_left (add_mono_right hxy)))

/-- General post-1997 GIS formula (`OAS-12-5`) is antitone in `pension` for `sqf ≥ 0`. -/
theorem gisGeneral_antitone_pension {maxSupp fullPension sqf mbi : Amount}
    (hsqf0 : ale (Amount.ofInt 0) sqf) :
    Antitone (fun pension => gisGeneral maxSupp fullPension pension sqf mbi) := by
  intro x y _ _ hxy
  dsimp only
  rw [gisGeneral_unfold, gisGeneral_unfold]
  exact sub_mono_left (mul_mono_left hsqf0 (sub_anti_right hxy))

/-- General post-1997 GIS formula (`OAS-12-5`) is monotone in `sqf` when `pension ≤ maxSupp + fullPension`. -/
theorem gisGeneral_monotone_sqf {maxSupp fullPension pension mbi : Amount}
    (hle : ale pension (amountAdd maxSupp fullPension)) :
    Monotone (fun sqf => gisGeneral maxSupp fullPension pension sqf mbi) := by
  intro x y _ _ hxy
  dsimp only
  rw [gisGeneral_unfold, gisGeneral_unfold]
  exact sub_mono_left (mul_mono_right (sub_nonneg_of_le hle) hxy)

/-- At a full OAS pension (`pension = fullPension`) with `sqf = 1`, `OAS-12-5` reduces to
    `maxSupp - mbi / 2` (in both directions of `ale`). -/
theorem gisGeneral_full_pension_sqf_one {maxSupp fullPension mbi : Amount}
    (hmP : Pos maxSupp) (hfP : Pos fullPension) :
    ale (gisGeneral maxSupp fullPension fullPension (Amount.ofInt 1) mbi)
        (amountSub maxSupp (amountMul ⟨1, 2⟩ mbi)) ∧
    ale (amountSub maxSupp (amountMul ⟨1, 2⟩ mbi))
        (gisGeneral maxSupp fullPension fullPension (Amount.ofInt 1) mbi) := by
  rw [gisGeneral_unfold]
  have h1 := ale_of_amountEq (mul_one_right_eq
    (a := amountSub (amountAdd maxSupp fullPension) fullPension))
  have h2 := ale_of_amountEq (add_sub_cancel_eq (a := maxSupp) (b := fullPension))
  have hsubP := pos_sub (pos_add hmP hfP) hfP
  have hleft1 : ale (amountMul (amountSub (amountAdd maxSupp fullPension) fullPension) (Amount.ofInt 1))
                    maxSupp :=
    ale_trans hsubP h1.1 h2.1
  have hleft2 : ale maxSupp
                    (amountMul (amountSub (amountAdd maxSupp fullPension) fullPension) (Amount.ofInt 1)) :=
    ale_trans hsubP h2.2 h1.2
  exact ⟨sub_mono_left hleft1, sub_mono_left hleft2⟩

/-- Coupled pensioners combined-entitlement floor (`s. 12(5.1)`) is non-negative for all inputs (M2-037). -/
theorem gisCoupleFloor_nonneg (suppIfSingle otherPension otherSupp : Amount) :
    ale (Amount.ofInt 0) (gisCoupleFloor suppIfSingle otherPension otherSupp) := by
  rw [gisCoupleFloor_unfold]
  exact excess_nonneg

/-- Couple combined-entitlement floor (`OAS-12-5.1`) is monotone in `suppIfSingle` (M2-038). -/
theorem gisCoupleFloor_monotone_suppIfSingle {otherPension otherSupp : Amount}
    (hpP : Pos otherPension) (hsP : Pos otherSupp) :
    Monotone (fun suppIfSingle => gisCoupleFloor suppIfSingle otherPension otherSupp) := by
  intro x y _ hy hxy
  dsimp only
  rw [gisCoupleFloor_unfold, gisCoupleFloor_unfold]
  exact excess_mono_left hy (pos_add hpP hsP) hxy

/-- Couple combined-entitlement floor (`OAS-12-5.1`) is antitone in `otherPension` (M2-039). -/
theorem gisCoupleFloor_antitone_otherPension {suppIfSingle otherSupp : Amount}
    (hsiP : Pos suppIfSingle) (hsP : Pos otherSupp) :
    Antitone (fun otherPension => gisCoupleFloor suppIfSingle otherPension otherSupp) := by
  intro x y hx _ hxy
  dsimp only
  rw [gisCoupleFloor_unfold, gisCoupleFloor_unfold]
  exact excess_anti_right hsiP (pos_add hx hsP) (add_mono_left hxy)

/-- Couple combined-entitlement floor (`OAS-12-5.1`) is antitone in `otherSupp` (M2-040). -/
theorem gisCoupleFloor_antitone_otherSupp {suppIfSingle otherPension : Amount}
    (hsiP : Pos suppIfSingle) (hpP : Pos otherPension) :
    Antitone (fun otherSupp => gisCoupleFloor suppIfSingle otherPension otherSupp) := by
  intro x y hx _ hxy
  dsimp only
  rw [gisCoupleFloor_unfold, gisCoupleFloor_unfold]
  exact excess_anti_right hsiP (pos_add hpP hx) (add_mono_right hxy)

/-- Couple combined-entitlement floor (`OAS-12-5.1`) never exceeds `suppIfSingle` on non-negative inputs. -/
theorem gisCoupleFloor_le_suppIfSingle {suppIfSingle otherPension otherSupp : Amount}
    (hsi0 : ale (Amount.ofInt 0) suppIfSingle)
    (hp0 : ale (Amount.ofInt 0) otherPension)
    (hs0 : ale (Amount.ofInt 0) otherSupp) :
    ale (gisCoupleFloor suppIfSingle otherPension otherSupp) suppIfSingle := by
  rw [gisCoupleFloor_unfold]
  exact excess_le_left hsi0 (add_nonneg hp0 hs0)

/-- Couple combined-entitlement floor (`OAS-12-5.1`) is zero whenever
    `suppIfSingle ≤ otherPension + otherSupp`. -/
theorem gisCoupleFloor_zero_of_ge {suppIfSingle otherPension otherSupp : Amount}
    (hle : ale suppIfSingle (amountAdd otherPension otherSupp)) :
    amountEq (gisCoupleFloor suppIfSingle otherPension otherSupp) (Amount.ofInt 0) = true := by
  rw [gisCoupleFloor_unfold]
  exact excess_eq_zero hle

/-- Couple combined-entitlement floor (`OAS-12-5.1`) has rate-`1` `ClawbackBound` in `otherPension`. -/
theorem gisCoupleFloor_clawback_otherPension {suppIfSingle otherSupp : Amount}
    (hsiP : Pos suppIfSingle) (hsP : Pos otherSupp) :
    ClawbackBound (fun otherPension => gisCoupleFloor suppIfSingle otherPension otherSupp)
      (Amount.ofInt 1) :=
  clawback_excess_add_right hsiP hsP

/-- Couple combined-entitlement floor (`OAS-12-5.1`) has rate-`1` `ClawbackBound` in `otherSupp`. -/
theorem gisCoupleFloor_clawback_otherSupp {suppIfSingle otherPension : Amount}
    (hsiP : Pos suppIfSingle) (hpP : Pos otherPension) :
    ClawbackBound (fun otherSupp => gisCoupleFloor suppIfSingle otherPension otherSupp)
      (Amount.ofInt 1) :=
  clawback_excess_add_left hsiP hpP

/-- Household-floor conservation (`OAS-12-5.1`): whenever `otherPension + otherSupp ≤ suppIfSingle`,
    adding the s. 12(5.1) top-up equalizes total support exactly to `suppIfSingle`. -/
theorem gisCoupleFloor_conservation {suppIfSingle otherPension otherSupp : Amount}
    (hle : ale (amountAdd otherPension otherSupp) suppIfSingle) :
    amountEq
      (amountAdd (gisCoupleFloor suppIfSingle otherPension otherSupp)
                 (amountAdd otherPension otherSupp))
      suppIfSingle = true := by
  rw [gisCoupleFloor_unfold, excess_eq_sub_of_le hle]
  exact sub_add_cancel_eq

-- ============================================================================
/-! ## 5. Monthly base income (`OAS-12-6-A`, `OAS-12-6-B`, `OAS-12-6-C2`) -/
-- ============================================================================

private theorem mbiSingle_unfold (inc : Amount) :
    mbiSingle inc = amountMul ⟨1, 12⟩ inc := rfl

private theorem mbiNonPensionerSpouse_unfold (inc incSpouse bRounded : Amount) :
    mbiNonPensionerSpouse inc incSpouse bRounded =
      amountSub (amountMul ⟨1, 24⟩ (amountAdd inc incSpouse)) (amountMul ⟨1, 2⟩ bRounded) := rfl

private theorem mbiCouple_unfold (inc incSpouse : Amount) :
    mbiCouple inc incSpouse = amountMul ⟨1, 24⟩ (amountAdd inc incSpouse) := rfl

/-- Monthly base income, single branch (`OAS-12-6-A`) is non-negative for `inc ≥ 0` (M2-041). -/
theorem mbiSingle_nonneg {inc : Amount} (h0 : ale (Amount.ofInt 0) inc) :
    ale (Amount.ofInt 0) (mbiSingle inc) := by
  rw [mbiSingle_unfold]
  exact mul_nonneg (ale_zero_lit (by omega)) h0

/-- Monthly base income, single branch (`OAS-12-6-A`) is monotone in `inc` (M2-042). -/
theorem mbiSingle_monotone : Monotone mbiSingle := by
  intro x y _ _ hxy
  rw [mbiSingle_unfold, mbiSingle_unfold]
  exact mul_mono_right (ale_zero_lit (by omega)) hxy

/-- Monthly base income, non-pensioner spouse (`OAS-12-6-B`) is monotone in `inc` (M2-043). -/
theorem mbiNonPensionerSpouse_monotone_inc (incSpouse bRounded : Amount) :
    Monotone (fun inc => mbiNonPensionerSpouse inc incSpouse bRounded) := by
  intro x y _ _ hxy
  dsimp only
  rw [mbiNonPensionerSpouse_unfold, mbiNonPensionerSpouse_unfold]
  exact sub_mono_left (mul_mono_right (ale_zero_lit (by omega)) (add_mono_left hxy))

/-- Monthly base income, non-pensioner spouse (`OAS-12-6-B`) is monotone in `incSpouse` (M2-044). -/
theorem mbiNonPensionerSpouse_monotone_incSpouse (inc bRounded : Amount) :
    Monotone (fun incSpouse => mbiNonPensionerSpouse inc incSpouse bRounded) := by
  intro x y _ _ hxy
  dsimp only
  rw [mbiNonPensionerSpouse_unfold, mbiNonPensionerSpouse_unfold]
  exact sub_mono_left (mul_mono_right (ale_zero_lit (by omega)) (add_mono_right hxy))

/-- Monthly base income, non-pensioner spouse (`OAS-12-6-B`) is antitone in `bRounded` (M2-045). -/
theorem mbiNonPensionerSpouse_antitone_bRounded (inc incSpouse : Amount) :
    Antitone (fun bRounded => mbiNonPensionerSpouse inc incSpouse bRounded) := by
  intro x y _ _ hxy
  dsimp only
  rw [mbiNonPensionerSpouse_unfold, mbiNonPensionerSpouse_unfold]
  exact sub_anti_right (mul_mono_right (ale_zero_lit (by omega)) hxy)

/-- Monthly base income, non-pensioner spouse (`OAS-12-6-B`) has rate-`1/2` `ClawbackBound` in `bRounded` (M2-046). -/
theorem mbiNonPensionerSpouse_clawback_bRounded (inc incSpouse : Amount) :
    ClawbackBound (fun bRounded => mbiNonPensionerSpouse inc incSpouse bRounded) ⟨1, 2⟩ := by
  intro x y hx hy hxy
  dsimp only
  rw [mbiNonPensionerSpouse_unfold, mbiNonPensionerSpouse_unfold]
  exact clawback_sub_rate (pos_lit (by omega)) x y hx hy hxy

/-- Monthly base income, non-pensioner spouse (`OAS-12-6-B`) is symmetric in `inc` and `incSpouse`. -/
theorem mbiNonPensionerSpouse_symm (inc incSpouse bRounded : Amount) :
    ale (mbiNonPensionerSpouse inc incSpouse bRounded)
        (mbiNonPensionerSpouse incSpouse inc bRounded) ∧
    ale (mbiNonPensionerSpouse incSpouse inc bRounded)
        (mbiNonPensionerSpouse inc incSpouse bRounded) := by
  rw [mbiNonPensionerSpouse_unfold, mbiNonPensionerSpouse_unfold]
  have hc := ale_of_amountEq (add_comm_eq (a := inc) (b := incSpouse))
  exact ⟨sub_mono_left (mul_mono_right (ale_zero_lit (by omega)) hc.1),
         sub_mono_left (mul_mono_right (ale_zero_lit (by omega)) hc.2)⟩

/-- For `bRounded ≥ 0`, non-pensioner-spouse MBI (`OAS-12-6-B`) is at most couple MBI (`OAS-12-6-C2`). -/
theorem mbiNonPensionerSpouse_le_mbiCouple {inc incSpouse bRounded : Amount}
    (hb0 : ale (Amount.ofInt 0) bRounded) :
    ale (mbiNonPensionerSpouse inc incSpouse bRounded) (mbiCouple inc incSpouse) := by
  rw [mbiNonPensionerSpouse_unfold, mbiCouple_unfold]
  exact sub_le_left_of_nonneg (mul_nonneg (ale_zero_lit (by omega)) hb0)

/-- Monthly base income, dual-pensioner couple (`OAS-12-6-C2`) is non-negative on non-negative incomes (M2-047). -/
theorem mbiCouple_nonneg {inc incSpouse : Amount}
    (h1 : ale (Amount.ofInt 0) inc) (h2 : ale (Amount.ofInt 0) incSpouse) :
    ale (Amount.ofInt 0) (mbiCouple inc incSpouse) := by
  rw [mbiCouple_unfold]
  exact mul_nonneg (ale_zero_lit (by omega)) (add_nonneg h1 h2)

/-- Monthly base income, dual-pensioner couple (`OAS-12-6-C2`) is monotone in `inc` (M2-048). -/
theorem mbiCouple_monotone_inc (incSpouse : Amount) :
    Monotone (fun inc => mbiCouple inc incSpouse) := by
  intro x y _ _ hxy
  dsimp only
  rw [mbiCouple_unfold, mbiCouple_unfold]
  exact mul_mono_right (ale_zero_lit (by omega)) (add_mono_left hxy)

/-- Monthly base income, dual-pensioner couple (`OAS-12-6-C2`) is monotone in `incSpouse` (M2-049). -/
theorem mbiCouple_monotone_incSpouse (inc : Amount) :
    Monotone (fun incSpouse => mbiCouple inc incSpouse) := by
  intro x y _ _ hxy
  dsimp only
  rw [mbiCouple_unfold, mbiCouple_unfold]
  exact mul_mono_right (ale_zero_lit (by omega)) (add_mono_right hxy)

/-- Monthly base income, dual-pensioner couple (`OAS-12-6-C2`) is symmetric in `inc` and `incSpouse`. -/
theorem mbiCouple_symm (inc incSpouse : Amount) :
    ale (mbiCouple inc incSpouse) (mbiCouple incSpouse inc) ∧
    ale (mbiCouple incSpouse inc) (mbiCouple inc incSpouse) := by
  rw [mbiCouple_unfold, mbiCouple_unfold]
  have hc := ale_of_amountEq (add_comm_eq (a := inc) (b := incSpouse))
  exact ⟨mul_mono_right (ale_zero_lit (by omega)) hc.1,
         mul_mono_right (ale_zero_lit (by omega)) hc.2⟩

/-- Equal-income parity: when both spouses have identical income `inc`, `mbiCouple inc inc`
    equals `mbiSingle inc` (`(inc + inc) / 24 = inc / 12`). -/
theorem mbiCouple_equal_incomes_eq_mbiSingle (inc : Amount) :
    amountEq (mbiCouple inc inc) (mbiSingle inc) = true := by
  rw [mbiCouple_unfold, mbiSingle_unfold, amountEq_iff]
  have h12 : ((12 : Nat) : Int) = 12 := rfl
  have h24 : ((24 : Nat) : Int) = 24 := rfl
  simp only [amountMul, amountAdd, natCast_mul', h12, h24, Int.add_mul, Int.mul_add]
  have e1 : (1 : Int) * (inc.num * (inc.den : Int)) * ((12 : Int) * (inc.den : Int))
      = 12 * (inc.num * ((inc.den : Int) * (inc.den : Int))) := by ac_rfl
  have e2 : (1 : Int) * inc.num * ((24 : Int) * ((inc.den : Int) * (inc.den : Int)))
      = 24 * (inc.num * ((inc.den : Int) * (inc.den : Int))) := by ac_rfl
  omega

-- ============================================================================
/-! ## 6. GIS Top-Up (`OAS-12.1-1A`, `1B`, `2A`, `2B`) & July 2016 addition (`OAS-12.1-2.1`) -/
-- ============================================================================

private theorem topupSingle_unfold (sqf inc : Amount) :
    topupSingle sqf inc =
      amountSub
        (amountMul (Amount.ofInt 50) sqf)
        (amountMul ⟨1, 4⟩ (amountMul ⟨1, 12⟩ (amountExcess inc (Amount.ofInt 2000)))) := rfl

private theorem topupNonPensionerSpouse_unfold (sqf inc incSpouse : Amount) :
    topupNonPensionerSpouse sqf inc incSpouse =
      amountSub
        (amountMul (Amount.ofInt 50) sqf)
        (amountMul ⟨1, 4⟩ (amountMul ⟨1, 24⟩ (amountExcess (amountAdd inc incSpouse) (Amount.ofInt 4000)))) := rfl

private theorem topupPrePensionSpouse_unfold (sqf inc incSpouse : Amount) :
    topupPrePensionSpouse sqf inc incSpouse =
      amountSub
        (amountMul (Amount.ofInt 50) sqf)
        (amountMul ⟨1, 4⟩ (amountMul ⟨1, 24⟩ (amountExcess (amountAdd inc incSpouse) (Amount.ofInt 4000)))) := rfl

private theorem topupCouple_unfold (sqf inc incSpouse : Amount) :
    topupCouple sqf inc incSpouse =
      amountSub
        (amountMul (Amount.ofInt 35) sqf)
        (amountMul ⟨1, 4⟩ (amountMul ⟨1, 24⟩ (amountExcess (amountAdd inc incSpouse) (Amount.ofInt 4000)))) := rfl

private theorem topupJuly2016Add_unfold (topupA : Amount) :
    topupJuly2016Add topupA = amountAdd topupA ⟨7892, 100⟩ := rfl

/-- Single GIS top-up equals full `50 × sqf` for all base-year incomes `≤ $2,000`. -/
theorem topup_single_full_le_2000 {sqf inc : Amount} (hsqfP : Pos sqf)
    (hle : ale inc (Amount.ofInt 2000)) :
    ale (topupSingle sqf inc) (amountMul (Amount.ofInt 50) sqf) ∧
    ale (amountMul (Amount.ofInt 50) sqf) (topupSingle sqf inc) := by
  rw [topupSingle_unfold]
  have hex := ale_of_amountEq (excess_eq_zero hle)
  have hm1 := rate_zero_bounds (r := (⟨1, 12⟩ : Amount))
    (ale_zero_lit (by omega)) (pos_lit (by omega)) hex.1 hex.2
  have hm2 := rate_zero_bounds (r := (⟨1, 4⟩ : Amount))
    (ale_zero_lit (by omega)) (pos_lit (by omega)) hm1.1 hm1.2
  exact sub_zero_bounds (pos_mul (pos_ofInt 50) hsqfP) hm2.1 hm2.2

/-- Dual-pensioner couple GIS top-up equals full `35 × sqf` for all combined incomes `≤ $4,000`. -/
theorem topup_couple_full_le_4000 {sqf inc incSpouse : Amount} (hsqfP : Pos sqf)
    (hle : ale (amountAdd inc incSpouse) (Amount.ofInt 4000)) :
    ale (topupCouple sqf inc incSpouse) (amountMul (Amount.ofInt 35) sqf) ∧
    ale (amountMul (Amount.ofInt 35) sqf) (topupCouple sqf inc incSpouse) := by
  rw [topupCouple_unfold]
  have hex := ale_of_amountEq (excess_eq_zero hle)
  have hm1 := rate_zero_bounds (r := (⟨1, 24⟩ : Amount))
    (ale_zero_lit (by omega)) (pos_lit (by omega)) hex.1 hex.2
  have hm2 := rate_zero_bounds (r := (⟨1, 4⟩ : Amount))
    (ale_zero_lit (by omega)) (pos_lit (by omega)) hm1.1 hm1.2
  exact sub_zero_bounds (pos_mul (pos_ofInt 35) hsqfP) hm2.1 hm2.2

/-- Single GIS top-up is antitone (non-increasing) in base-year income (M2-051). -/
theorem topup_single_antitone {sqf inc1 inc2 : Amount} (hinc2P : Pos inc2)
    (hle : ale inc1 inc2) :
    ale (topupSingle sqf inc2) (topupSingle sqf inc1) := by
  rw [topupSingle_unfold, topupSingle_unfold]
  have hex := excess_mono_left hinc2P (pos_ofInt 2000) hle
  have hm1 := mul_mono_right (r := (⟨1, 12⟩ : Amount)) (ale_zero_lit (by omega)) hex
  have hm2 := mul_mono_right (r := (⟨1, 4⟩ : Amount)) (ale_zero_lit (by omega)) hm1
  exact sub_anti_right hm2

/-- Dual-pensioner couple GIS top-up is antitone in applicant income (M2-064). -/
theorem topup_couple_antitone_inc {sqf inc1 inc2 incSpouse : Amount}
    (hinc2P : Pos inc2) (hspP : Pos incSpouse) (hle : ale inc1 inc2) :
    ale (topupCouple sqf inc2 incSpouse) (topupCouple sqf inc1 incSpouse) := by
  rw [topupCouple_unfold, topupCouple_unfold]
  have hadd := add_mono_left (c := incSpouse) hle
  have hex := excess_mono_left (pos_add hinc2P hspP) (pos_ofInt 4000) hadd
  have hm1 := mul_mono_right (r := (⟨1, 24⟩ : Amount)) (ale_zero_lit (by omega)) hex
  have hm2 := mul_mono_right (r := (⟨1, 4⟩ : Amount)) (ale_zero_lit (by omega)) hm1
  exact sub_anti_right hm2

/-- Single GIS top-up (`OAS-12.1-1A`) is monotone in `sqf` (M2-050). -/
theorem topup_single_monotone_sqf (inc : Amount) :
    Monotone (fun sqf => topupSingle sqf inc) := by
  intro x y _ _ hxy
  dsimp only
  rw [topupSingle_unfold, topupSingle_unfold]
  exact sub_mono_left (mul_mono_right (ale_zero_lit (by omega)) hxy)

/-- Single GIS top-up (`OAS-12.1-1A`) has exact rate-`1/48` `ClawbackBound` in `inc` (M2-052). -/
theorem topup_single_clawback (sqf : Amount) :
    ClawbackBound (topupSingle sqf) ⟨1, 48⟩ := by
  have hbase : ClawbackBound (topupSingle sqf) (amountMul ⟨1, 4⟩ ⟨1, 12⟩) := by
    intro x y hx hy hxy
    rw [topupSingle_unfold, topupSingle_unfold]
    exact clawback_sub_nested_rate_excess
      (C := amountMul (Amount.ofInt 50) sqf)
      (r1 := ⟨1, 4⟩) (r2 := ⟨1, 12⟩) (T := Amount.ofInt 2000)
      (ale_zero_lit (by omega)) (pos_lit (by omega))
      (ale_zero_lit (by omega)) (pos_lit (by omega)) (pos_ofInt 2000) x y hx hy hxy
  exact clawback_mono_rate (pos_mul (pos_lit (by omega)) (pos_lit (by omega)))
    (by show (1 * 1 : Int) * 48 ≤ 1 * ((4 * 12 : Nat) : Int); omega) hbase

/-- Single GIS top-up (`OAS-12.1-1A`) never exceeds `50 × sqf`. -/
theorem topup_single_le_full (sqf inc : Amount) :
    ale (topupSingle sqf inc) (amountMul (Amount.ofInt 50) sqf) := by
  rw [topupSingle_unfold]
  exact sub_le_left_of_nonneg
    (mul_nonneg (ale_zero_lit (by omega)) (mul_nonneg (ale_zero_lit (by omega)) excess_nonneg))

/-- Non-pensioner-spouse GIS top-up (`OAS-12.1-1B`) is monotone in `sqf` (M2-053). -/
theorem topup_nonPensionerSpouse_monotone_sqf (inc incSpouse : Amount) :
    Monotone (fun sqf => topupNonPensionerSpouse sqf inc incSpouse) := by
  intro x y _ _ hxy
  dsimp only
  rw [topupNonPensionerSpouse_unfold, topupNonPensionerSpouse_unfold]
  exact sub_mono_left (mul_mono_right (ale_zero_lit (by omega)) hxy)

/-- Non-pensioner-spouse GIS top-up (`OAS-12.1-1B`) is antitone in `inc` (M2-054). -/
theorem topup_nonPensionerSpouse_antitone_inc {sqf incSpouse : Amount} (hspP : Pos incSpouse) :
    Antitone (fun inc => topupNonPensionerSpouse sqf inc incSpouse) := by
  intro x y _ hy hxy
  dsimp only
  rw [topupNonPensionerSpouse_unfold, topupNonPensionerSpouse_unfold]
  have hex := excess_mono_left (pos_add hy hspP) (pos_ofInt 4000) (add_mono_left hxy)
  exact sub_anti_right (mul_mono_right (ale_zero_lit (by omega))
    (mul_mono_right (ale_zero_lit (by omega)) hex))

/-- Non-pensioner-spouse GIS top-up (`OAS-12.1-1B`) has rate-`1/96` `ClawbackBound` in `inc` (M2-055). -/
theorem topup_nonPensionerSpouse_clawback_inc {sqf incSpouse : Amount} (hspP : Pos incSpouse) :
    ClawbackBound (fun inc => topupNonPensionerSpouse sqf inc incSpouse) ⟨1, 96⟩ := by
  have hbase : ClawbackBound (fun inc => topupNonPensionerSpouse sqf inc incSpouse) (amountMul ⟨1, 4⟩ ⟨1, 24⟩) := by
    intro x y hx hy hxy
    dsimp only
    rw [topupNonPensionerSpouse_unfold, topupNonPensionerSpouse_unfold]
    exact clawback_sub_nested_rate_excess_add_right
      (C := amountMul (Amount.ofInt 50) sqf)
      (r1 := ⟨1, 4⟩) (r2 := ⟨1, 24⟩) (T := Amount.ofInt 4000) (c := incSpouse)
      (ale_zero_lit (by omega)) (pos_lit (by omega))
      (ale_zero_lit (by omega)) (pos_lit (by omega)) (pos_ofInt 4000) hspP x y hx hy hxy
  exact clawback_mono_rate (pos_mul (pos_lit (by omega)) (pos_lit (by omega)))
    (by show (1 * 1 : Int) * 96 ≤ 1 * ((4 * 24 : Nat) : Int); omega) hbase

/-- Non-pensioner-spouse GIS top-up (`OAS-12.1-1B`) is antitone in `incSpouse` (M2-056). -/
theorem topup_nonPensionerSpouse_antitone_incSpouse {sqf inc : Amount} (hincP : Pos inc) :
    Antitone (fun incSpouse => topupNonPensionerSpouse sqf inc incSpouse) := by
  intro x y _ hy hxy
  dsimp only
  rw [topupNonPensionerSpouse_unfold, topupNonPensionerSpouse_unfold]
  have hex := excess_mono_left (pos_add hincP hy) (pos_ofInt 4000) (add_mono_right hxy)
  exact sub_anti_right (mul_mono_right (ale_zero_lit (by omega))
    (mul_mono_right (ale_zero_lit (by omega)) hex))

/-- Non-pensioner-spouse GIS top-up (`OAS-12.1-1B`) has rate-`1/96` `ClawbackBound` in `incSpouse` (M2-057). -/
theorem topup_nonPensionerSpouse_clawback_incSpouse {sqf inc : Amount} (hincP : Pos inc) :
    ClawbackBound (fun incSpouse => topupNonPensionerSpouse sqf inc incSpouse) ⟨1, 96⟩ := by
  have hbase : ClawbackBound (fun incSpouse => topupNonPensionerSpouse sqf inc incSpouse) (amountMul ⟨1, 4⟩ ⟨1, 24⟩) := by
    intro x y hx hy hxy
    dsimp only
    rw [topupNonPensionerSpouse_unfold, topupNonPensionerSpouse_unfold]
    exact clawback_sub_nested_rate_excess_add_left
      (C := amountMul (Amount.ofInt 50) sqf)
      (r1 := ⟨1, 4⟩) (r2 := ⟨1, 24⟩) (T := Amount.ofInt 4000) (c := inc)
      (ale_zero_lit (by omega)) (pos_lit (by omega))
      (ale_zero_lit (by omega)) (pos_lit (by omega)) (pos_ofInt 4000) hincP x y hx hy hxy
  exact clawback_mono_rate (pos_mul (pos_lit (by omega)) (pos_lit (by omega)))
    (by show (1 * 1 : Int) * 96 ≤ 1 * ((4 * 24 : Nat) : Int); omega) hbase

/-- Non-pensioner-spouse GIS top-up (`OAS-12.1-1B`) equals full `50 × sqf` for combined income `≤ $4,000`. -/
theorem topup_nonPensionerSpouse_full_le_4000 {sqf inc incSpouse : Amount} (hsqfP : Pos sqf)
    (hle : ale (amountAdd inc incSpouse) (Amount.ofInt 4000)) :
    ale (topupNonPensionerSpouse sqf inc incSpouse) (amountMul (Amount.ofInt 50) sqf) ∧
    ale (amountMul (Amount.ofInt 50) sqf) (topupNonPensionerSpouse sqf inc incSpouse) := by
  rw [topupNonPensionerSpouse_unfold]
  have hex := ale_of_amountEq (excess_eq_zero hle)
  have hm1 := rate_zero_bounds (r := (⟨1, 24⟩ : Amount))
    (ale_zero_lit (by omega)) (pos_lit (by omega)) hex.1 hex.2
  have hm2 := rate_zero_bounds (r := (⟨1, 4⟩ : Amount))
    (ale_zero_lit (by omega)) (pos_lit (by omega)) hm1.1 hm1.2
  exact sub_zero_bounds (pos_mul (pos_ofInt 50) hsqfP) hm2.1 hm2.2

/-- Non-pensioner-spouse GIS top-up (`OAS-12.1-1B`) never exceeds `50 × sqf`. -/
theorem topup_nonPensionerSpouse_le_full (sqf inc incSpouse : Amount) :
    ale (topupNonPensionerSpouse sqf inc incSpouse) (amountMul (Amount.ofInt 50) sqf) := by
  rw [topupNonPensionerSpouse_unfold]
  exact sub_le_left_of_nonneg
    (mul_nonneg (ale_zero_lit (by omega)) (mul_nonneg (ale_zero_lit (by omega)) excess_nonneg))

/-- Non-pensioner-spouse GIS top-up (`OAS-12.1-1B`) is symmetric in `inc` and `incSpouse`. -/
theorem topup_nonPensionerSpouse_symm {sqf inc incSpouse : Amount}
    (h1P : Pos inc) (h2P : Pos incSpouse) :
    ale (topupNonPensionerSpouse sqf inc incSpouse) (topupNonPensionerSpouse sqf incSpouse inc) ∧
    ale (topupNonPensionerSpouse sqf incSpouse inc) (topupNonPensionerSpouse sqf inc incSpouse) := by
  rw [topupNonPensionerSpouse_unfold, topupNonPensionerSpouse_unfold]
  have hc := ale_of_amountEq (add_comm_eq (a := inc) (b := incSpouse))
  have hex1 := excess_mono_left (pos_add h1P h2P) (pos_ofInt 4000) hc.2
  have hex2 := excess_mono_left (pos_add h2P h1P) (pos_ofInt 4000) hc.1
  exact ⟨sub_anti_right (mul_mono_right (ale_zero_lit (by omega))
           (mul_mono_right (ale_zero_lit (by omega)) hex1)),
         sub_anti_right (mul_mono_right (ale_zero_lit (by omega))
           (mul_mono_right (ale_zero_lit (by omega)) hex2))⟩

/-- `OAS-12.1-2A` (before spouse's pension begins) and `OAS-12.1-1B` (non-pensioner spouse)
    carry identical typed formulas. -/
theorem topup_prePensionSpouse_eq_nonPensionerSpouse (sqf inc incSpouse : Amount) :
    topupPrePensionSpouse sqf inc incSpouse = topupNonPensionerSpouse sqf inc incSpouse := rfl

/-- Pre-pension-spouse GIS top-up (`OAS-12.1-2A`) is monotone in `sqf` (M2-058). -/
theorem topup_prePensionSpouse_monotone_sqf (inc incSpouse : Amount) :
    Monotone (fun sqf => topupPrePensionSpouse sqf inc incSpouse) :=
  topup_nonPensionerSpouse_monotone_sqf inc incSpouse

/-- Pre-pension-spouse GIS top-up (`OAS-12.1-2A`) is antitone in `inc` (M2-059). -/
theorem topup_prePensionSpouse_antitone_inc {sqf incSpouse : Amount} (hspP : Pos incSpouse) :
    Antitone (fun inc => topupPrePensionSpouse sqf inc incSpouse) :=
  topup_nonPensionerSpouse_antitone_inc hspP

/-- Pre-pension-spouse GIS top-up (`OAS-12.1-2A`) has rate-`1/96` `ClawbackBound` in `inc` (M2-060). -/
theorem topup_prePensionSpouse_clawback_inc {sqf incSpouse : Amount} (hspP : Pos incSpouse) :
    ClawbackBound (fun inc => topupPrePensionSpouse sqf inc incSpouse) ⟨1, 96⟩ :=
  topup_nonPensionerSpouse_clawback_inc hspP

/-- Pre-pension-spouse GIS top-up (`OAS-12.1-2A`) is antitone in `incSpouse` (M2-061). -/
theorem topup_prePensionSpouse_antitone_incSpouse {sqf inc : Amount} (hincP : Pos inc) :
    Antitone (fun incSpouse => topupPrePensionSpouse sqf inc incSpouse) :=
  topup_nonPensionerSpouse_antitone_incSpouse hincP

/-- Pre-pension-spouse GIS top-up (`OAS-12.1-2A`) has rate-`1/96` `ClawbackBound` in `incSpouse` (M2-062). -/
theorem topup_prePensionSpouse_clawback_incSpouse {sqf inc : Amount} (hincP : Pos inc) :
    ClawbackBound (fun incSpouse => topupPrePensionSpouse sqf inc incSpouse) ⟨1, 96⟩ :=
  topup_nonPensionerSpouse_clawback_incSpouse hincP

/-- Pre-pension-spouse GIS top-up (`OAS-12.1-2A`) equals full `50 × sqf` for combined income `≤ $4,000`. -/
theorem topup_prePensionSpouse_full_le_4000 {sqf inc incSpouse : Amount} (hsqfP : Pos sqf)
    (hle : ale (amountAdd inc incSpouse) (Amount.ofInt 4000)) :
    ale (topupPrePensionSpouse sqf inc incSpouse) (amountMul (Amount.ofInt 50) sqf) ∧
    ale (amountMul (Amount.ofInt 50) sqf) (topupPrePensionSpouse sqf inc incSpouse) :=
  topup_nonPensionerSpouse_full_le_4000 hsqfP hle

/-- Pre-pension-spouse GIS top-up (`OAS-12.1-2A`) never exceeds `50 × sqf`. -/
theorem topup_prePensionSpouse_le_full (sqf inc incSpouse : Amount) :
    ale (topupPrePensionSpouse sqf inc incSpouse) (amountMul (Amount.ofInt 50) sqf) :=
  topup_nonPensionerSpouse_le_full sqf inc incSpouse

/-- Dual-pensioner couple GIS top-up (`OAS-12.1-2B`) is monotone in `sqf` (M2-063). -/
theorem topup_couple_monotone_sqf (inc incSpouse : Amount) :
    Monotone (fun sqf => topupCouple sqf inc incSpouse) := by
  intro x y _ _ hxy
  dsimp only
  rw [topupCouple_unfold, topupCouple_unfold]
  exact sub_mono_left (mul_mono_right (ale_zero_lit (by omega)) hxy)

/-- Dual-pensioner couple GIS top-up (`OAS-12.1-2B`) has rate-`1/96` `ClawbackBound` in `inc` (M2-065). -/
theorem topup_couple_clawback_inc {sqf incSpouse : Amount} (hspP : Pos incSpouse) :
    ClawbackBound (fun inc => topupCouple sqf inc incSpouse) ⟨1, 96⟩ := by
  have hbase : ClawbackBound (fun inc => topupCouple sqf inc incSpouse) (amountMul ⟨1, 4⟩ ⟨1, 24⟩) := by
    intro x y hx hy hxy
    dsimp only
    rw [topupCouple_unfold, topupCouple_unfold]
    exact clawback_sub_nested_rate_excess_add_right
      (C := amountMul (Amount.ofInt 35) sqf)
      (r1 := ⟨1, 4⟩) (r2 := ⟨1, 24⟩) (T := Amount.ofInt 4000) (c := incSpouse)
      (ale_zero_lit (by omega)) (pos_lit (by omega))
      (ale_zero_lit (by omega)) (pos_lit (by omega)) (pos_ofInt 4000) hspP x y hx hy hxy
  exact clawback_mono_rate (pos_mul (pos_lit (by omega)) (pos_lit (by omega)))
    (by show (1 * 1 : Int) * 96 ≤ 1 * ((4 * 24 : Nat) : Int); omega) hbase

/-- Dual-pensioner couple GIS top-up (`OAS-12.1-2B`) is antitone in `incSpouse` (M2-066). -/
theorem topup_couple_antitone_incSpouse {sqf inc : Amount} (hincP : Pos inc) :
    Antitone (fun incSpouse => topupCouple sqf inc incSpouse) := by
  intro x y _ hy hxy
  dsimp only
  rw [topupCouple_unfold, topupCouple_unfold]
  have hex := excess_mono_left (pos_add hincP hy) (pos_ofInt 4000) (add_mono_right hxy)
  exact sub_anti_right (mul_mono_right (ale_zero_lit (by omega))
    (mul_mono_right (ale_zero_lit (by omega)) hex))

/-- Dual-pensioner couple GIS top-up (`OAS-12.1-2B`) has rate-`1/96` `ClawbackBound` in `incSpouse` (M2-067). -/
theorem topup_couple_clawback_incSpouse {sqf inc : Amount} (hincP : Pos inc) :
    ClawbackBound (fun incSpouse => topupCouple sqf inc incSpouse) ⟨1, 96⟩ := by
  have hbase : ClawbackBound (fun incSpouse => topupCouple sqf inc incSpouse) (amountMul ⟨1, 4⟩ ⟨1, 24⟩) := by
    intro x y hx hy hxy
    dsimp only
    rw [topupCouple_unfold, topupCouple_unfold]
    exact clawback_sub_nested_rate_excess_add_left
      (C := amountMul (Amount.ofInt 35) sqf)
      (r1 := ⟨1, 4⟩) (r2 := ⟨1, 24⟩) (T := Amount.ofInt 4000) (c := inc)
      (ale_zero_lit (by omega)) (pos_lit (by omega))
      (ale_zero_lit (by omega)) (pos_lit (by omega)) (pos_ofInt 4000) hincP x y hx hy hxy
  exact clawback_mono_rate (pos_mul (pos_lit (by omega)) (pos_lit (by omega)))
    (by show (1 * 1 : Int) * 96 ≤ 1 * ((4 * 24 : Nat) : Int); omega) hbase

/-- Dual-pensioner couple GIS top-up (`OAS-12.1-2B`) never exceeds `35 × sqf`. -/
theorem topup_couple_le_full (sqf inc incSpouse : Amount) :
    ale (topupCouple sqf inc incSpouse) (amountMul (Amount.ofInt 35) sqf) := by
  rw [topupCouple_unfold]
  exact sub_le_left_of_nonneg
    (mul_nonneg (ale_zero_lit (by omega)) (mul_nonneg (ale_zero_lit (by omega)) excess_nonneg))

/-- Dual-pensioner couple GIS top-up (`OAS-12.1-2B`) is symmetric in `inc` and `incSpouse`. -/
theorem topup_couple_symm {sqf inc incSpouse : Amount}
    (h1P : Pos inc) (h2P : Pos incSpouse) :
    ale (topupCouple sqf inc incSpouse) (topupCouple sqf incSpouse inc) ∧
    ale (topupCouple sqf incSpouse inc) (topupCouple sqf inc incSpouse) := by
  rw [topupCouple_unfold, topupCouple_unfold]
  have hc := ale_of_amountEq (add_comm_eq (a := inc) (b := incSpouse))
  have hex1 := excess_mono_left (pos_add h1P h2P) (pos_ofInt 4000) hc.2
  have hex2 := excess_mono_left (pos_add h2P h1P) (pos_ofInt 4000) hc.1
  exact ⟨sub_anti_right (mul_mono_right (ale_zero_lit (by omega))
           (mul_mono_right (ale_zero_lit (by omega)) hex1)),
         sub_anti_right (mul_mono_right (ale_zero_lit (by omega))
           (mul_mono_right (ale_zero_lit (by omega)) hex2))⟩

/-- At identical inputs with `sqf ≥ 0`, the pre-pension-spouse / non-pensioner-spouse top-up
    (`$50 × sqf`) dominates the dual-pensioner couple top-up (`$35 × sqf`). -/
theorem topup_prePensionSpouse_ge_couple {sqf inc incSpouse : Amount}
    (hsqf0 : ale (Amount.ofInt 0) sqf) :
    ale (topupCouple sqf inc incSpouse) (topupPrePensionSpouse sqf inc incSpouse) := by
  rw [topupCouple_unfold, topupPrePensionSpouse_unfold]
  exact sub_mono_left (mul_mono_left hsqf0 (by show (35 : Int) * 1 ≤ 50 * 1; omega))

private theorem double_excess_half_eq {inc : Amount} :
    amountEq
      (amountMul ⟨1, 24⟩ (amountExcess (amountAdd inc inc) (Amount.ofInt 4000)))
      (amountMul ⟨1, 12⟩ (amountExcess inc (Amount.ofInt 2000))) = true := by
  cases Int.le_total (inc.num * (1 : Int)) ((2000 : Int) * (inc.den : Int)) with
  | inl hle =>
    have hle' : ale inc (Amount.ofInt 2000) := hle
    have h2le : ale (amountAdd inc inc) (Amount.ofInt 4000) := by
      show (inc.num * (inc.den : Int) + inc.num * (inc.den : Int)) * (1 : Int)
          ≤ (4000 : Int) * ((inc.den * inc.den : Nat) : Int)
      simp only [natCast_mul']
      have m := Int.mul_le_mul_of_nonneg_right hle (Int.natCast_nonneg inc.den)
      rw [Int.mul_one] at m
      have e1 : (2000 : Int) * (inc.den : Int) * (inc.den : Int)
          = 2000 * ((inc.den : Int) * (inc.den : Int)) := by ac_rfl
      omega
    have hex1 := ale_of_amountEq (excess_eq_zero h2le)
    have hex2 := ale_of_amountEq (excess_eq_zero hle')
    have hm1 := rate_zero_bounds (r := (⟨1, 24⟩ : Amount))
      (ale_zero_lit (by omega)) (pos_lit (by omega)) hex1.1 hex1.2
    have hm2 := rate_zero_bounds (r := (⟨1, 12⟩ : Amount))
      (ale_zero_lit (by omega)) (pos_lit (by omega)) hex2.1 hex2.2
    have h12 := ale_trans (pos_ofInt 0) hm1.1 hm2.2
    have h21 := ale_trans (pos_ofInt 0) hm2.1 hm1.2
    rw [amountEq_iff]
    exact Int.le_antisymm h12 h21
  | inr hge =>
    have hge' : ale (Amount.ofInt 2000) inc := hge
    have h2ge : ale (Amount.ofInt 4000) (amountAdd inc inc) := by
      show (4000 : Int) * ((inc.den * inc.den : Nat) : Int)
          ≤ (inc.num * (inc.den : Int) + inc.num * (inc.den : Int)) * (1 : Int)
      simp only [natCast_mul']
      have m := Int.mul_le_mul_of_nonneg_right hge (Int.natCast_nonneg inc.den)
      rw [Int.mul_one] at m
      have e1 : (2000 : Int) * (inc.den : Int) * (inc.den : Int)
          = 2000 * ((inc.den : Int) * (inc.den : Int)) := by ac_rfl
      omega
    rw [excess_eq_sub_of_le h2ge, excess_eq_sub_of_le hge', amountEq_iff]
    have h1 : ((1 : Nat) : Int) = 1 := rfl
    have h12 : ((12 : Nat) : Int) = 12 := rfl
    have h24 : ((24 : Nat) : Int) = 24 := rfl
    simp only [amountMul, amountSub, amountAdd, Amount.ofInt, natCast_mul', h1, h12, h24,
      Int.mul_one, Int.one_mul, Int.sub_mul, Int.add_mul]
    have e1 : inc.num * (inc.den : Int) * (12 * (inc.den : Int))
        = 12 * (inc.num * ((inc.den : Int) * (inc.den : Int))) := by ac_rfl
    have e2 : (4000 : Int) * ((inc.den : Int) * (inc.den : Int)) * (12 * (inc.den : Int))
        = 48000 * ((inc.den : Int) * (inc.den : Int) * (inc.den : Int)) := by ac_rfl
    have e3 : inc.num * (24 * ((inc.den : Int) * (inc.den : Int)))
        = 24 * (inc.num * ((inc.den : Int) * (inc.den : Int))) := by ac_rfl
    have e4 : (2000 : Int) * (inc.den : Int) * (24 * ((inc.den : Int) * (inc.den : Int)))
        = 48000 * ((inc.den : Int) * (inc.den : Int) * (inc.den : Int)) := by ac_rfl
    omega

/-- Equal-income parity across top-up branches: when both spouses earn identical `inc`,
    `topupNonPensionerSpouse sqf inc inc` equals `topupSingle sqf inc` exactly. -/
theorem topup_single_eq_nonPensionerSpouse_equal_incomes (sqf inc : Amount) :
    ale (topupNonPensionerSpouse sqf inc inc) (topupSingle sqf inc) ∧
    ale (topupSingle sqf inc) (topupNonPensionerSpouse sqf inc inc) := by
  rw [topupNonPensionerSpouse_unfold, topupSingle_unfold]
  have h := ale_of_amountEq (double_excess_half_eq (inc := inc))
  exact ⟨sub_anti_right (mul_mono_right (ale_zero_lit (by omega)) h.2),
         sub_anti_right (mul_mono_right (ale_zero_lit (by omega)) h.1)⟩

/-- July 1, 2016 top-up addition (`OAS-12.1-2.1`) is non-negative for `topupA ≥ 0` (M2-068). -/
theorem topupJuly2016Add_nonneg {topupA : Amount}
    (h0 : ale (Amount.ofInt 0) topupA) :
    ale (Amount.ofInt 0) (topupJuly2016Add topupA) := by
  rw [topupJuly2016Add_unfold]
  exact add_nonneg h0 (ale_zero_lit (by omega))

/-- July 1, 2016 top-up addition (`OAS-12.1-2.1`) is monotone in `topupA` (M2-069). -/
theorem topupJuly2016Add_monotone : Monotone topupJuly2016Add := by
  intro x y _ _ hxy
  rw [topupJuly2016Add_unfold, topupJuly2016Add_unfold]
  exact add_mono_left hxy

/-- July 1, 2016 top-up addition (`OAS-12.1-2.1`) is always at least `topupA`. -/
theorem topupJuly2016Add_ge_base (topupA : Amount) :
    ale topupA (topupJuly2016Add topupA) := by
  rw [topupJuly2016Add_unfold]
  exact add_ge_left_of_nonneg (ale_zero_lit (by omega))

-- ============================================================================
/-! ## 7. Actual vs shown income adjustment (`OAS-18`) -/
-- ============================================================================

private theorem incomeAdjustmentDiff_unfold (higherSupp lowerSupp : Amount) :
    incomeAdjustmentDiff higherSupp lowerSupp = amountExcess higherSupp lowerSupp := rfl

/-- Income adjustment difference (`OAS-18`) is unconditionally non-negative (M2-073). -/
theorem incomeAdjustmentDiff_nonneg (lowerSupp : Amount) :
    Floor (fun higherSupp => incomeAdjustmentDiff higherSupp lowerSupp) := by
  intro higherSupp
  dsimp only
  rw [incomeAdjustmentDiff_unfold]
  exact excess_nonneg

/-- Income adjustment difference (`OAS-18`) is monotone in `higherSupp` (M2-074). -/
theorem incomeAdjustmentDiff_monotone_higher {lowerSupp : Amount} (hlP : Pos lowerSupp) :
    Monotone (fun higherSupp => incomeAdjustmentDiff higherSupp lowerSupp) := by
  intro x y _ hy hxy
  dsimp only
  rw [incomeAdjustmentDiff_unfold, incomeAdjustmentDiff_unfold]
  exact excess_mono_left hy hlP hxy

/-- Income adjustment difference (`OAS-18`) is antitone in `lowerSupp` (M2-075). -/
theorem incomeAdjustmentDiff_antitone_lower {higherSupp : Amount} (hhP : Pos higherSupp) :
    Antitone (fun lowerSupp => incomeAdjustmentDiff higherSupp lowerSupp) := by
  intro x y hx _ hxy
  dsimp only
  rw [incomeAdjustmentDiff_unfold, incomeAdjustmentDiff_unfold]
  exact excess_anti_right hhP hx hxy

/-- Income adjustment difference (`OAS-18`) is zero whenever `higherSupp ≤ lowerSupp`. -/
theorem incomeAdjustmentDiff_zero_of_le {higherSupp lowerSupp : Amount}
    (hle : ale higherSupp lowerSupp) :
    amountEq (incomeAdjustmentDiff higherSupp lowerSupp) (Amount.ofInt 0) = true := by
  rw [incomeAdjustmentDiff_unfold]
  exact excess_eq_zero hle

/-- Income adjustment difference (`OAS-18`) never exceeds `higherSupp` on non-negative inputs. -/
theorem incomeAdjustmentDiff_le_higher {higherSupp lowerSupp : Amount}
    (hh0 : ale (Amount.ofInt 0) higherSupp) (hl0 : ale (Amount.ofInt 0) lowerSupp) :
    ale (incomeAdjustmentDiff higherSupp lowerSupp) higherSupp := by
  rw [incomeAdjustmentDiff_unfold]
  exact excess_le_left hh0 hl0

/-- Income adjustment difference (`OAS-18`) has rate-`1` `ClawbackBound` in `lowerSupp`. -/
theorem incomeAdjustmentDiff_clawback_lower {higherSupp : Amount} (hhP : Pos higherSupp) :
    ClawbackBound (fun lowerSupp => incomeAdjustmentDiff higherSupp lowerSupp) (Amount.ofInt 1) := by
  intro x y hx hy hxy
  dsimp only
  rw [incomeAdjustmentDiff_unfold, incomeAdjustmentDiff_unfold]
  exact clawback_excess_self_right hhP x y hx hy hxy

-- ============================================================================
/-! ## 8. Combined-stacking `ClawbackBound`s (M2-076, 078, 080, 082, 084, 086, 088)

Note: In statutory law these paired formulas govern mutually exclusive temporal
or household regimes (via prose `conditions`/`overrides`); mathematically their
pointwise sums still satisfy the exact combined Machinery M1 Lipschitz bounds
below over the full input domain. -/
-- ============================================================================

private theorem pos_gis2005Single {m : Amount} (hm : Pos m) : Pos (gis2005Single m) := by
  rw [gis2005Single_unfold]
  exact pos_excess (pos_lit (by omega)) (pos_mul (pos_lit (by omega)) hm)

private theorem pos_gis2005Couple {m : Amount} (hm : Pos m) : Pos (gis2005Couple m) := by
  rw [gis2005Couple_unfold]
  exact pos_excess (pos_lit (by omega)) (pos_mul (pos_lit (by omega)) hm)

private theorem pos_gisIndexed {p c m : Amount} (hp : Pos p) (hc : Pos c) (hm : Pos m) :
    Pos (gisIndexed p c m) := by
  rw [gisIndexed_unfold]
  exact pos_excess (pos_mul hp hc) (pos_mul (pos_lit (by omega)) hm)

private theorem pos_gisGeneral {ms fp p s m : Amount}
    (hms : Pos ms) (hfp : Pos fp) (hp : Pos p) (hs : Pos s) (hm : Pos m) :
    Pos (gisGeneral ms fp p s m) := by
  rw [gisGeneral_unfold]
  exact pos_sub (pos_mul (pos_sub (pos_add hms hfp) hp) hs) (pos_mul (pos_lit (by omega)) hm)

private theorem pos_topup1B {s i is : Amount} (hs : Pos s) (hi : Pos i) (his : Pos is) :
    Pos (topupNonPensionerSpouse s i is) := by
  rw [topupNonPensionerSpouse_unfold]
  exact pos_sub (pos_mul (pos_ofInt 50) hs)
    (pos_mul (pos_lit (by omega)) (pos_mul (pos_lit (by omega))
      (pos_excess (pos_add hi his) (pos_ofInt 4000))))

private theorem pos_topup2B {s i is : Amount} (hs : Pos s) (hi : Pos i) (his : Pos is) :
    Pos (topupCouple s i is) := by
  rw [topupCouple_unfold]
  exact pos_sub (pos_mul (pos_ofInt 35) hs)
    (pos_mul (pos_lit (by omega)) (pos_mul (pos_lit (by omega))
      (pos_excess (pos_add hi his) (pos_ofInt 4000))))

/-- Combined-stacking `ClawbackBound` for `OAS-12-2 + OAS-12-1-SINGLE` in `mbiRounded`:
    rate `1/2 + 1/2 = 1` (M2-076). -/
theorem clawback_stack_gisIndexed_gis2005Single {prevMax cpiRatio : Amount}
    (hpP : Pos prevMax) (hcP : Pos cpiRatio) :
    ClawbackBound
      (fun mbi => amountAdd (gisIndexed prevMax cpiRatio mbi) (gis2005Single mbi))
      (Amount.ofInt 1) := by
  have hsum := clawback_add
    (fun _ hm => pos_gisIndexed hpP hcP hm)
    (fun _ hm => pos_gis2005Single hm)
    (pos_lit (by omega)) (pos_lit (by omega))
    (gisIndexed_clawback_mbi hpP hcP) gis2005_single_clawback
  exact clawback_mono_rate (pos_add (pos_lit (by omega)) (pos_lit (by omega)))
    (by show (1 * 2 + 1 * 2 : Int) * 1 ≤ 1 * ((2 * 2 : Nat) : Int); omega) hsum

/-- Combined-stacking `ClawbackBound` for `OAS-12-5 + OAS-12-1-SINGLE` in `mbiRounded`:
    rate `1/2 + 1/2 = 1` (M2-078). -/
theorem clawback_stack_gisGeneral_gis2005Single {maxSupp fullPension pension sqf : Amount}
    (hms : Pos maxSupp) (hfp : Pos fullPension) (hp : Pos pension) (hs : Pos sqf) :
    ClawbackBound
      (fun mbi => amountAdd (gisGeneral maxSupp fullPension pension sqf mbi) (gis2005Single mbi))
      (Amount.ofInt 1) := by
  have hsum := clawback_add
    (fun _ hm => pos_gisGeneral hms hfp hp hs hm)
    (fun _ hm => pos_gis2005Single hm)
    (pos_lit (by omega)) (pos_lit (by omega))
    (gisGeneral_clawback_mbi maxSupp fullPension pension sqf) gis2005_single_clawback
  exact clawback_mono_rate (pos_add (pos_lit (by omega)) (pos_lit (by omega)))
    (by show (1 * 2 + 1 * 2 : Int) * 1 ≤ 1 * ((2 * 2 : Nat) : Int); omega) hsum

/-- Combined-stacking `ClawbackBound` for `OAS-12-2 + OAS-12-1-COUPLE` in `mbiRounded`:
    rate `1/2 + 1/2 = 1` (M2-080). -/
theorem clawback_stack_gisIndexed_gis2005Couple {prevMax cpiRatio : Amount}
    (hpP : Pos prevMax) (hcP : Pos cpiRatio) :
    ClawbackBound
      (fun mbi => amountAdd (gisIndexed prevMax cpiRatio mbi) (gis2005Couple mbi))
      (Amount.ofInt 1) := by
  have hsum := clawback_add
    (fun _ hm => pos_gisIndexed hpP hcP hm)
    (fun _ hm => pos_gis2005Couple hm)
    (pos_lit (by omega)) (pos_lit (by omega))
    (gisIndexed_clawback_mbi hpP hcP) gis2005_couple_clawback
  exact clawback_mono_rate (pos_add (pos_lit (by omega)) (pos_lit (by omega)))
    (by show (1 * 2 + 1 * 2 : Int) * 1 ≤ 1 * ((2 * 2 : Nat) : Int); omega) hsum

/-- Combined-stacking `ClawbackBound` for `OAS-12-5 + OAS-12-1-COUPLE` in `mbiRounded`:
    rate `1/2 + 1/2 = 1` (M2-082). -/
theorem clawback_stack_gisGeneral_gis2005Couple {maxSupp fullPension pension sqf : Amount}
    (hms : Pos maxSupp) (hfp : Pos fullPension) (hp : Pos pension) (hs : Pos sqf) :
    ClawbackBound
      (fun mbi => amountAdd (gisGeneral maxSupp fullPension pension sqf mbi) (gis2005Couple mbi))
      (Amount.ofInt 1) := by
  have hsum := clawback_add
    (fun _ hm => pos_gisGeneral hms hfp hp hs hm)
    (fun _ hm => pos_gis2005Couple hm)
    (pos_lit (by omega)) (pos_lit (by omega))
    (gisGeneral_clawback_mbi maxSupp fullPension pension sqf) gis2005_couple_clawback
  exact clawback_mono_rate (pos_add (pos_lit (by omega)) (pos_lit (by omega)))
    (by show (1 * 2 + 1 * 2 : Int) * 1 ≤ 1 * ((2 * 2 : Nat) : Int); omega) hsum

/-- Combined-stacking `ClawbackBound` for `OAS-12-2 + OAS-12-5` in `mbiRounded`:
    rate `1/2 + 1/2 = 1` (M2-084). -/
theorem clawback_stack_gisIndexed_gisGeneral {prevMax cpiRatio maxSupp fullPension pension sqf : Amount}
    (hpv : Pos prevMax) (hc : Pos cpiRatio)
    (hms : Pos maxSupp) (hfp : Pos fullPension) (hp : Pos pension) (hs : Pos sqf) :
    ClawbackBound
      (fun mbi => amountAdd (gisIndexed prevMax cpiRatio mbi)
                            (gisGeneral maxSupp fullPension pension sqf mbi))
      (Amount.ofInt 1) := by
  have hsum := clawback_add
    (fun _ hm => pos_gisIndexed hpv hc hm)
    (fun _ hm => pos_gisGeneral hms hfp hp hs hm)
    (pos_lit (by omega)) (pos_lit (by omega))
    (gisIndexed_clawback_mbi hpv hc) (gisGeneral_clawback_mbi maxSupp fullPension pension sqf)
  exact clawback_mono_rate (pos_add (pos_lit (by omega)) (pos_lit (by omega)))
    (by show (1 * 2 + 1 * 2 : Int) * 1 ≤ 1 * ((2 * 2 : Nat) : Int); omega) hsum

/-- Combined-stacking `ClawbackBound` for `OAS-12.1-1B + OAS-12.1-2A` in `inc`:
    rate `1/96 + 1/96 = 1/48` (M2-086). -/
theorem clawback_stack_topup1B_topup2A_inc {sqf incSpouse : Amount}
    (hsP : Pos sqf) (hspP : Pos incSpouse) :
    ClawbackBound
      (fun inc => amountAdd (topupNonPensionerSpouse sqf inc incSpouse)
                            (topupPrePensionSpouse sqf inc incSpouse))
      ⟨1, 48⟩ := by
  have hsum := clawback_add
    (fun _ hi => pos_topup1B hsP hi hspP)
    (fun _ hi => pos_topup1B hsP hi hspP)
    (pos_lit (by omega)) (pos_lit (by omega))
    (topup_nonPensionerSpouse_clawback_inc hspP) (topup_prePensionSpouse_clawback_inc hspP)
  exact clawback_mono_rate (pos_add (pos_lit (by omega)) (pos_lit (by omega)))
    (by show (1 * 96 + 1 * 96 : Int) * 48 ≤ 1 * ((96 * 96 : Nat) : Int); omega) hsum

/-- Combined-stacking `ClawbackBound` for `OAS-12.1-1B + OAS-12.1-2A` in `incSpouse`:
    rate `1/96 + 1/96 = 1/48` (M2-086). -/
theorem clawback_stack_topup1B_topup2A_incSpouse {sqf inc : Amount}
    (hsP : Pos sqf) (hincP : Pos inc) :
    ClawbackBound
      (fun incSpouse => amountAdd (topupNonPensionerSpouse sqf inc incSpouse)
                                  (topupPrePensionSpouse sqf inc incSpouse))
      ⟨1, 48⟩ := by
  have hsum := clawback_add
    (fun _ his => pos_topup1B hsP hincP his)
    (fun _ his => pos_topup1B hsP hincP his)
    (pos_lit (by omega)) (pos_lit (by omega))
    (topup_nonPensionerSpouse_clawback_incSpouse hincP)
    (topup_prePensionSpouse_clawback_incSpouse hincP)
  exact clawback_mono_rate (pos_add (pos_lit (by omega)) (pos_lit (by omega)))
    (by show (1 * 96 + 1 * 96 : Int) * 48 ≤ 1 * ((96 * 96 : Nat) : Int); omega) hsum

/-- Combined-stacking `ClawbackBound` for `OAS-12.1-1B + OAS-12.1-2B` in `inc`:
    rate `1/96 + 1/96 = 1/48` (M2-088). -/
theorem clawback_stack_topup1B_topup2B_inc {sqf incSpouse : Amount}
    (hsP : Pos sqf) (hspP : Pos incSpouse) :
    ClawbackBound
      (fun inc => amountAdd (topupNonPensionerSpouse sqf inc incSpouse)
                            (topupCouple sqf inc incSpouse))
      ⟨1, 48⟩ := by
  have hsum := clawback_add
    (fun _ hi => pos_topup1B hsP hi hspP)
    (fun _ hi => pos_topup2B hsP hi hspP)
    (pos_lit (by omega)) (pos_lit (by omega))
    (topup_nonPensionerSpouse_clawback_inc hspP) (topup_couple_clawback_inc hspP)
  exact clawback_mono_rate (pos_add (pos_lit (by omega)) (pos_lit (by omega)))
    (by show (1 * 96 + 1 * 96 : Int) * 48 ≤ 1 * ((96 * 96 : Nat) : Int); omega) hsum

/-- Combined-stacking `ClawbackBound` for `OAS-12.1-1B + OAS-12.1-2B` in `incSpouse`:
    rate `1/96 + 1/96 = 1/48` (M2-088). -/
theorem clawback_stack_topup1B_topup2B_incSpouse {sqf inc : Amount}
    (hsP : Pos sqf) (hincP : Pos inc) :
    ClawbackBound
      (fun incSpouse => amountAdd (topupNonPensionerSpouse sqf inc incSpouse)
                                  (topupCouple sqf inc incSpouse))
      ⟨1, 48⟩ := by
  have hsum := clawback_add
    (fun _ his => pos_topup1B hsP hincP his)
    (fun _ his => pos_topup2B hsP hincP his)
    (pos_lit (by omega)) (pos_lit (by omega))
    (topup_nonPensionerSpouse_clawback_incSpouse hincP) (topup_couple_clawback_incSpouse hincP)
  exact clawback_mono_rate (pos_add (pos_lit (by omega)) (pos_lit (by omega)))
    (by show (1 * 96 + 1 * 96 : Int) * 48 ≤ 1 * ((96 * 96 : Nat) : Int); omega) hsum

-- ============================================================================
/-! ## 9. Scope-limit & refutation witnesses (bare subtractions, `Exclusive`, zero-base additions) -/
-- ============================================================================

/-! ### 9a. Bare-subtraction negative witnesses (all 6 unfloored `Expr.sub` formulas) -/

/-- Witness that `s. 12.1(1)` encodes the statute's literal bare subtraction
    `A × B - C/4` (no `"amount, if any"` floor in EN or FR), so at `inc = $10,000`
    and `sqf = 1` the formula evaluates below 0 (`50 - 8000/48 = -350/3`). -/
theorem topup_single_negative_witness :
    amountLe (topupSingle (d 1) (d 10000)) (d 0) = true := by decide

/-- Witness that `OAS-12-5` (`[(A - B) × C] - D/2`) is an unfloored bare subtraction:
    at `maxSupp = $1,000, fullPension = $700, pension = $700, sqf = 1, mbi = $3,000`,
    it evaluates strictly negative (`-$500 < 0`). -/
theorem gisGeneral_negative_witness :
    amountEq (gisGeneral (d 1000) (d 700) (d 700) (d 1) (d 3000)) (d (-500)) = true ∧
    amountLe (d 0) (gisGeneral (d 1000) (d 700) (d 700) (d 1) (d 3000)) = false := by decide

/-- Witness that `OAS-12-6-B` (`A/24 - B/2`) is an unfloored bare subtraction:
    at `inc = 0, incSpouse = 0, bRounded = $700`, it evaluates strictly negative (`-$350 < 0`). -/
theorem mbiNonPensionerSpouse_negative_witness :
    amountEq (mbiNonPensionerSpouse (d 0) (d 0) (d 700)) (d (-350)) = true ∧
    amountLe (d 0) (mbiNonPensionerSpouse (d 0) (d 0) (d 700)) = false := by decide

/-- Witness that `OAS-12.1-1B` is an unfloored bare subtraction: at `sqf = 1` and
    `inc = incSpouse = $10,000`, it evaluates strictly negative (`-350/3 < 0`). -/
theorem topup_nonPensionerSpouse_negative_witness :
    amountEq (topupNonPensionerSpouse (d 1) (d 10000) (d 10000)) ⟨-350, 3⟩ = true ∧
    amountLe (d 0) (topupNonPensionerSpouse (d 1) (d 10000) (d 10000)) = false := by decide

/-- Witness that `OAS-12.1-2A` is an unfloored bare subtraction: at `sqf = 1` and
    `inc = incSpouse = $10,000`, it evaluates strictly negative (`-350/3 < 0`). -/
theorem topup_prePensionSpouse_negative_witness :
    amountEq (topupPrePensionSpouse (d 1) (d 10000) (d 10000)) ⟨-350, 3⟩ = true ∧
    amountLe (d 0) (topupPrePensionSpouse (d 1) (d 10000) (d 10000)) = false := by decide

/-- Witness that `OAS-12.1-2B` is an unfloored bare subtraction: at `sqf = 1` and
    `inc = incSpouse = $10,000`, it evaluates strictly negative (`-395/3 < 0`). -/
theorem topup_couple_negative_witness :
    amountEq (topupCouple (d 1) (d 10000) (d 10000)) ⟨-395, 3⟩ = true ∧
    amountLe (d 0) (topupCouple (d 1) (d 10000) (d 10000)) = false := by decide

/-! ### 9b. `Exclusive` candidate refutations (all 7 M2 pairs: M2-077..089) -/

/-- Refutation of M2-077 at `Expr` level: at `mbi = 0` (`prevMax = 500, cpiRatio = 1`),
    both `OAS-12-2` (`$500`) and `OAS-12-1-SINGLE` (`$562.93`) are strictly positive.
    Statutory mutual exclusion lives in temporal payment-quarter conditions. -/
theorem not_exclusive_gisIndexed_gis2005Single :
    ¬ Exclusive (gisIndexed (d 500) (d 1)) gis2005Single :=
  not_exclusive_of_pos_witness (x := d 0) (by decide) (by decide)

/-- Refutation of M2-079 at `Expr` level: at `mbi = 0`, both `OAS-12-5` (`$500`) and
    `OAS-12-1-SINGLE` (`$562.93`) are strictly positive. -/
theorem not_exclusive_gisGeneral_gis2005Single :
    ¬ Exclusive (gisGeneral (d 500) (d 700) (d 700) (d 1)) gis2005Single :=
  not_exclusive_of_pos_witness (x := d 0) (by decide) (by decide)

/-- Refutation of M2-081 at `Expr` level: at `mbi = 0`, both `OAS-12-2` (`$500`) and
    `OAS-12-1-COUPLE` (`$366.67`) are strictly positive. -/
theorem not_exclusive_gisIndexed_gis2005Couple :
    ¬ Exclusive (gisIndexed (d 500) (d 1)) gis2005Couple :=
  not_exclusive_of_pos_witness (x := d 0) (by decide) (by decide)

/-- Refutation of M2-083 at `Expr` level: at `mbi = 0`, both `OAS-12-5` (`$500`) and
    `OAS-12-1-COUPLE` (`$366.67`) are strictly positive. -/
theorem not_exclusive_gisGeneral_gis2005Couple :
    ¬ Exclusive (gisGeneral (d 500) (d 700) (d 700) (d 1)) gis2005Couple :=
  not_exclusive_of_pos_witness (x := d 0) (by decide) (by decide)

/-- Refutation of M2-085 at `Expr` level: at `mbi = 0`, both `OAS-12-2` (`$500`) and
    `OAS-12-5` (`$500`) are strictly positive (s. 12(5) overrides s. 12(2) via prose
    `notwithstanding` edge, not `Expr` gating). -/
theorem not_exclusive_gisIndexed_gisGeneral :
    ¬ Exclusive (gisIndexed (d 500) (d 1)) (gisGeneral (d 500) (d 700) (d 700) (d 1)) :=
  not_exclusive_of_pos_witness (x := d 0) (by decide) (by decide)

/-- Refutation of M2-087 at `Expr` level: at `sqf = 1, inc = 0, incSpouse = 0`, both
    `OAS-12.1-1B` (`$50`) and `OAS-12.1-2A` (`$50`) are strictly positive. -/
theorem not_exclusive_topup1B_topup2A :
    ¬ Exclusive (fun inc => topupNonPensionerSpouse (d 1) inc (d 0))
                (fun inc => topupPrePensionSpouse (d 1) inc (d 0)) :=
  not_exclusive_of_pos_witness (x := d 0) (by decide) (by decide)

/-- Refutation of M2-089 at `Expr` level: at `sqf = 1, inc = 0, incSpouse = 0`, both
    `OAS-12.1-1B` (`$50`) and `OAS-12.1-2B` (`$35`) are strictly positive. -/
theorem not_exclusive_topup1B_topup2B :
    ¬ Exclusive (fun inc => topupNonPensionerSpouse (d 1) inc (d 0))
                (fun inc => topupCouple (d 1) inc (d 0)) :=
  not_exclusive_of_pos_witness (x := d 0) (by decide) (by decide)

/-! ### 9c. Zero-base additive witnesses (`OAS-12-1.1-*`, `OAS-12-1.2-*`, `OAS-12.1-2.1`) -/

/-- Scope-limit witness: `OAS-12-1.1-SINGLE` adds `$18` even at `baseSupp = 0` because
    `Expr` has no conditional `"only when otherwise payable > 0"` gate. -/
theorem gisJan2006Single_zero_base_witness :
    amountEq (gisJan2006Single (d 0)) (d 18) = true := by decide

/-- Scope-limit witness: `OAS-12-1.1-COUPLE` adds `$14.50` even at `baseSupp = 0`. -/
theorem gisJan2006Couple_zero_base_witness :
    amountEq (gisJan2006Couple (d 0)) ⟨29, 2⟩ = true := by decide

/-- Scope-limit witness: `OAS-12-1.2-SINGLE` adds `$18` even at `baseSupp = 0`. -/
theorem gisJan2007Single_zero_base_witness :
    amountEq (gisJan2007Single (d 0)) (d 18) = true := by decide

/-- Scope-limit witness: `OAS-12-1.2-COUPLE` adds `$14.50` even at `baseSupp = 0`. -/
theorem gisJan2007Couple_zero_base_witness :
    amountEq (gisJan2007Couple (d 0)) ⟨29, 2⟩ = true := by decide

/-- Scope-limit witness: `OAS-12.1-2.1` adds `$78.92` even at `topupA = 0`. -/
theorem topupJuly2016Add_zero_base_witness :
    amountEq (topupJuly2016Add (d 0)) ⟨7892, 100⟩ = true := by decide

-- ============================================================================
/-! ## 10. Variable isolation (`UsesOnly` / `NoNetting`, M2-090 across all 9 disjoint groups) -/
-- ============================================================================

/-- Group 1 (`empInc` only): `OAS-2-INCOME-A1A`, `OAS-2-INCOME-A1B`, `OAS-13`. -/
theorem usesOnly_group1_empInc :
    UsesOnly (ruleFormula rule_OAS_2_INCOME_A1A) ["empInc"] ∧
    UsesOnly (ruleFormula rule_OAS_2_INCOME_A1B) ["empInc"] ∧
    UsesOnly (ruleFormula rule_OAS_13) ["empInc"] :=
  ⟨rfl, rfl, rfl⟩

/-- Group 2 (`combined` only): `OAS-2-INCOME-B1`. -/
theorem usesOnly_group2_combined :
    UsesOnly (ruleFormula rule_OAS_2_INCOME_B1) ["combined"] := rfl

/-- Group 3 (`sec121`, `taxOtherwise` only): `OAS-2-INCOME-D`. -/
theorem usesOnly_group3_dividendCredit :
    UsesOnly (ruleFormula rule_OAS_2_INCOME_D) ["sec121", "taxOtherwise"] := rfl

/-- Group 4 (`yearsRounded` only): `OAS-2-SQF`. -/
theorem usesOnly_group4_sqf :
    UsesOnly (ruleFormula rule_OAS_2_SQF) ["yearsRounded"] := rfl

/-- Group 5 (12 core GIS, MBI, ratchet, and top-up formulas, each verified within its
    exact minimal variable list — all subsets of Group 5's 11 variables). -/
theorem usesOnly_group5_gisCore :
    UsesOnly (ruleFormula rule_OAS_12_1_SINGLE) ["mbiRounded"] ∧
    UsesOnly (ruleFormula rule_OAS_12_1_COUPLE) ["mbiRounded"] ∧
    UsesOnly (ruleFormula rule_OAS_12_2) ["prevMax", "cpiRatio", "mbiRounded"] ∧
    UsesOnly (ruleFormula rule_OAS_12_3) ["indexedMax", "prevMax"] ∧
    UsesOnly (ruleFormula rule_OAS_12_5) ["maxSupp", "fullPension", "pension", "sqf", "mbiRounded"] ∧
    UsesOnly (ruleFormula rule_OAS_12_6_A) ["inc"] ∧
    UsesOnly (ruleFormula rule_OAS_12_6_B) ["inc", "incSpouse", "bRounded"] ∧
    UsesOnly (ruleFormula rule_OAS_12_6_C2) ["inc", "incSpouse"] ∧
    UsesOnly (ruleFormula rule_OAS_12_1_1A) ["sqf", "inc"] ∧
    UsesOnly (ruleFormula rule_OAS_12_1_1B) ["sqf", "inc", "incSpouse"] ∧
    UsesOnly (ruleFormula rule_OAS_12_1_2A) ["sqf", "inc", "incSpouse"] ∧
    UsesOnly (ruleFormula rule_OAS_12_1_2B) ["sqf", "inc", "incSpouse"] :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Group 6 (`baseSupp` only): `OAS-12-1.1-SINGLE/COUPLE`, `OAS-12-1.2-SINGLE/COUPLE`. -/
theorem usesOnly_group6_baseSupp :
    UsesOnly (ruleFormula rule_OAS_12_1_1_SINGLE) ["baseSupp"] ∧
    UsesOnly (ruleFormula rule_OAS_12_1_1_COUPLE) ["baseSupp"] ∧
    UsesOnly (ruleFormula rule_OAS_12_1_2_SINGLE) ["baseSupp"] ∧
    UsesOnly (ruleFormula rule_OAS_12_1_2_COUPLE) ["baseSupp"] :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Group 7 (`suppIfSingle`, `otherPension`, `otherSupp` only): `OAS-12-5.1`. -/
theorem usesOnly_group7_coupleFloor :
    UsesOnly (ruleFormula rule_OAS_12_5_1) ["suppIfSingle", "otherPension", "otherSupp"] := rfl

/-- Group 8 (`topupA` only): `OAS-12.1-2.1`. -/
theorem usesOnly_group8_topupA :
    UsesOnly (ruleFormula rule_OAS_12_1_2_1) ["topupA"] := rfl

/-- Group 9 (`higherSupp`, `lowerSupp` only): `OAS-18`. -/
theorem usesOnly_group9_incomeAdj :
    UsesOnly (ruleFormula rule_OAS_18) ["higherSupp", "lowerSupp"] := rfl

/-- Pairwise variable-set disjointness across all 9 M2-090 groups (confirming zero
    cross-group variable sharing across all 25 typed formulas). -/
theorem usesOnly_groups_pairwise_disjoint :
    let groups : List (List String) := [
      ["empInc"],
      ["combined"],
      ["sec121", "taxOtherwise"],
      ["yearsRounded"],
      ["bRounded", "cpiRatio", "fullPension", "inc", "incSpouse",
       "indexedMax", "maxSupp", "mbiRounded", "pension", "prevMax", "sqf"],
      ["baseSupp"],
      ["otherPension", "otherSupp", "suppIfSingle"],
      ["topupA"],
      ["higherSupp", "lowerSupp"]
    ]
    let allVars := groups.flatten
    allVars.eraseDups.length = allVars.length := by decide

end CaLaw.Rules.OasGisProperties
