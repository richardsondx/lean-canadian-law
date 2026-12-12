import CaLaw.Rules.OasPensionEligibilityAmount
import CaLaw.Rules.Properties

/-!
# CaLaw.Rules.OasPensionEligibilityAmountProperties: Old Age Security Part I
(ss. 3–7.1) properties, proved over the full input range

Full-range constructive Lean 4 kernel proofs covering all **10/10 typed `Expr`
formulas** in `CaLaw.Rules.OasPensionEligibilityAmount` (Old Age Security Act,
`O-9`, Part I `ss. 3–7.1` closed over live `s. 2` and `s. 2.1(1)` definitions)
and all **19/19 Machinery M2 candidate invariants** (`M2-001` through `M2-019`),
over genuine quantities (`Pos`, positive denominators) using
`CaLaw.Rules.Properties`. Zero placeholders, zero unverified tactics.

## Properties proved over the full input range

1. **Partial monthly pension (`OASP-3-3`, s. 3(3)):**
   - Non-negative for all non-negative `yearsResidedRounded` and `fullMonthlyPension`
     (`partial_nonneg`, discharges `M2-001`).
   - Bounded above by `fullMonthlyPension` for all `yearsResidedRounded ≤ 40` and
     `fullMonthlyPension ≥ 0` (`partial_le_full`).
   - Exact endpoints: `0/40 = 0` (`partial_at_0_eq_zero`) and `40/40 = fullMonthlyPension`
     (`partial_at_40_eq_full`).
   - Monotone and strictly monotone in both `yearsResidedRounded` and `fullMonthlyPension`
     (`partial_mono_years`, `partial_mono_pension`, `partial_strict_mono_years`,
     `partial_strict_mono_pension`).
2. **1985 basic full monthly pension (`OASP-7-1`, s. 7(1)):**
   - Unconditionally non-negative (`basic1985_nonneg`, discharges `M2-002`) and
     equal to exact rational `1369/5` (`$273.80`, `basic1985_exact_reduced`).
3. **Quarterly CPI indexation (`OASP-7-2`, s. 7(2)):**
   - Non-negative for all non-negative `prevFullPension` and `cpiRatio`
     (`indexed_nonneg`, discharges `M2-003`).
   - Monotone in both `prevFullPension` and `cpiRatio`
     (`indexed_mono_prev`, `indexed_mono_ratio`).
   - Non-decreasing when `cpiRatio ≥ 1` (`indexed_ge_prev_when_inflation`) and
     non-increasing when `cpiRatio ≤ 1` (`indexed_le_prev_when_deflation`).
4. **Non-decrease CPI downward ratchet (`OASP-7-3`, s. 7(3)):**
   - Dominates both `prevFullPension` and `indexedFullPension` unconditionally
     (`ratchet_ge_prev`, `ratchet_ge_indexed`).
   - Non-negative on non-negative inputs (`ratchet_nonneg`, discharges `M2-004`).
   - Monotone in both `indexedFullPension` (`ratchet_mono_indexed`, `M2-005`) and
     `prevFullPension` (`ratchet_mono_prev`, `M2-006`).
   - Composed with `OASP-7-2`: holds flat at `prevFullPension` for all deflation
     ratios `cpiRatio ≤ 1` (`ratchet_holds_on_deflation`) and passes through
     `indexedFullMonthlyPension` for all inflation ratios `cpiRatio ≥ 1`
     (`ratchet_passes_inflation`).
5. **Age-75 `+10%` enhancement (`OASP-7-5`, s. 7(5)) & `s. 2.1(1)` pass-through:**
   - Exact algebraic factor `11/10` (`age75_full_eq_11_10`), non-negative on
     non-negative inputs (`age75_full_nonneg`, `M2-007`), monotone (`age75_full_monotone`,
     `M2-008`), `≥ base` for `base ≥ 0` (`age75_full_ge_base`), and strictly `> base`
     for `base > 0` (`age75_full_strict_gt_base`).
   - Commutes with `OASP-3-3` partial pension across all inputs
     (`age75_partial_commutes_s2_1_1`), confirming that non-deferred partial
     pensioners aged 75+ receive an exact `+10%` lift via `s. 2.1(1)`.
6. **Voluntary deferral (`OASP-7.1-1` & `OASP-7.1-2`, ss. 7.1(1)–(2)):**
   - Non-negative on non-negative inputs (`defer_full_nonneg`, `M2-009`;
     `defer_partial_nonneg`, `M2-010`), `≥ base` (`defer_full_ge_base`,
     `defer_partial_ge_base`), identity at `0` months (`defer_full_at_0_eq_base`,
     `defer_partial_at_0_eq_base`).
   - Monotone in both `deferralMonths` and base pension (`defer_full_mono_months`,
     `defer_full_mono_base`, `defer_partial_mono_months`, `defer_partial_mono_base`).
   - Exact `60`-month `+36%` factor `34/25` (`defer_full_at_60_eq_34_25`,
     `defer_partial_at_60_eq_34_25`) and universal upper bound `≤ (34/25) * base`
     for all `deferralMonths ≤ 60` (`defer_full_le_36pct_cap`, `defer_partial_le_36pct_cap`).
7. **Greatest-of-three selection (`OASP-7.1-3`, s. 7.1(3)):**
   - Dominates all three branches `(a)`, `(b)`, `(c)` (`greatest_ge_deferredFull`,
     `greatest_ge_deferredPartial`, `greatest_ge_approvalPartial`).
   - Non-negative on non-negative inputs (`greatest_nonneg`, `M2-011`) and
     monotone in each branch (`greatest_mono_deferredFull`, `M2-012`;
     `greatest_mono_deferredPartial`, `M2-013`; `greatest_mono_approvalPartial`, `M2-014`).
   - Reduces to `amountMax deferredPartial approvalPartial` whenever `deferredFull = 0`
     and both partial branches are non-negative (`greatest_partial_only_eq_max`).
8. **Age-75 `+10%` enhancement on deferred pensions (`OASP-7.1-5` & `OASP-7.1-6`):**
   - Exact `11/10` factor, non-negativity, and monotonicity
     (`age75_defer_full_eq_11_10`, `age75_defer_full_nonneg` [`M2-015`],
     `age75_defer_full_monotone` [`M2-016`], `age75_defer_partial_eq_11_10`,
     `age75_defer_partial_nonneg` [`M2-017`], `age75_defer_partial_monotone` [`M2-018`]).
   - Full multiplicative compounding at `60` months: `1.36 × 1.10 = 1.496 = 187/125`
     (`defer_60mo_age75_full_eq_1496`, `defer_60mo_age75_partial_eq_1496`),
     proved strictly greater than additive `+46%` (`146/100`) for all `base > 0`
     (`defer_60mo_age75_full_strictly_exceeds_additive`).
9. **Variable-frame `UsesOnly` theorems (`M2-019`, all 10/10 formulas):**
   - Kernel-checked `UsesOnly` frame bounds for every formula rule and for the
     4 pairwise variable-disjoint groups identified by `M2-019`.

## Scope limits recorded

- **L1 — Variable-denominator CPI ratio (`cpiRatio` in `OASP-7-2`):**
  `CaLaw.Rules.Expr` has no variable-denominator division, so `OASP-7-2` takes
  the precomputed rational `cpiRatio = CPI(first adj. quarter) / CPI(second adj. quarter)`
  as an external input. Nothing inside `OASP-7-2`'s `Expr` enforces `cpiRatio ≥ 0`
  or `s. 7(4)` deflation-freeze baseline carry-forward (`cpiRatio_negative_input_witness`).
  Similarly, regulatory CPI averaging/rounding rules (OAS Regulations under `s. 34(b)`)
  lie outside this block.
- **L2 — Pre-truncated integer counts (`yearsResidedRounded` in `OASP-3-3`,
  `deferralMonths` in `OASP-7.1-1`/`7.1-2`):**
  `CaLaw.Rules.Expr` has no integer-floor operator, so `s. 3(4)` floor rounding
  stays in prose and `OASP-3-3` takes `yearsResidedRounded` as an external input.
  Likewise, the `< 40` year partial-pension ceiling (`s. 3(2)`) and the age-70 /
  pre-July-2013 / incarceration / suspension deferral exclusions (`s. 7.1(4)`)
  sit in rule conditions rather than inside the arithmetic `Expr` trees
  (`partial_above_40_unclamped_witness`, `defer_above_60_unclamped_witness`).
- **L3 — Boundary-suite comparator discrimination (`OASP-7-3`, `OASP-7.1-3`):**
  The generated boundary suite (`tests/boundary/BoundaryOasPensionEligibilityAmount.lean`,
  19 theorems over 10 formula rules) contains zero literal-threshold comparators;
  `OASP-7-3` and `OASP-7.1-3` compare variables against variables, so their
  `greater` direction is discriminated by the golden theorems (`golden_fp2c`,
  `golden_fp5a/b`, `golden_fp6a/b`, `golden_fp7c/d`) and proved universally here
  (`ratchet_ge_prev`, `ratchet_ge_indexed`, `greatest_ge_*`).
- **L4 — Design Plan v2 prose-condition marked debt:**
  All 48 rules carry `cond := none` (`92` prose conditions across `36` rules);
  eligibility gates (`s. 3(1)–(2)`, `s. 4(1)`, `s. 5(1)`, `s. 5(3)`, `s. 7(4)`,
  `s. 7.1(4)`) remain prose-encoded pending OAS domain structures in `CaLaw/Rules.lean`.

These proofs establish properties of the encoded formulas, not legal conclusions.
-/

namespace CaLaw.Rules.OasPensionEligibilityAmountProperties

open CaLaw.Rules
open CaLaw.Rules.OasPensionEligibilityAmount

/-! ## Local arithmetic helpers over `Amount` -/

private theorem pos_ofInt (n : Int) : Pos (Amount.ofInt n) := Nat.one_pos

private theorem pos_6_1000 : Pos (⟨6, 1000⟩ : Amount) := by simp [Pos]

private theorem pos_10_100 : Pos (⟨10, 100⟩ : Amount) := by simp [Pos]

private theorem ale_zero_lit {n : Int} {d : Nat} (hn : 0 ≤ n) :
    ale (Amount.ofInt 0) (⟨n, d⟩ : Amount) := by
  show (0 : Int) * (d : Int) ≤ n * (1 : Int)
  simpa using hn

private theorem num_pos_of_not_ale_zero {a : Amount}
    (h : ¬ ale a (Amount.ofInt 0)) : 0 < a.num := by
  have hlt := lt_of_not_ale h
  have hc1 : ((1 : Nat) : Int) = 1 := rfl
  simp only [Amount.ofInt, hc1, Int.zero_mul, Int.mul_one] at hlt
  exact hlt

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

private theorem mul_mono_left {a b r : Amount} (hr : ale (Amount.ofInt 0) r)
    (h : ale a b) :
    ale (amountMul a r) (amountMul b r) := by
  have hr' : 0 ≤ r.num := ale_zero_iff.mp hr
  have h' : a.num * (b.den : Int) ≤ b.num * (a.den : Int) := h
  show (amountMul a r).num * ((amountMul b r).den : Int)
      ≤ (amountMul b r).num * ((amountMul a r).den : Int)
  simp only [amountMul, natCast_mul']
  have hmul := Int.mul_le_mul_of_nonneg_right h'
    (show (0 : Int) ≤ r.num * (r.den : Int) from
      Int.mul_nonneg hr' (Int.natCast_nonneg _))
  have e1 : a.num * r.num * ((b.den : Int) * (r.den : Int))
      = a.num * (b.den : Int) * (r.num * (r.den : Int)) := by ac_rfl
  have e2 : b.num * r.num * ((a.den : Int) * (r.den : Int))
      = b.num * (a.den : Int) * (r.num * (r.den : Int)) := by ac_rfl
  omega

private theorem max_ge_left {a b : Amount} : ale a (amountMax a b) := by
  by_cases h : amountLe a b = true
  · rw [amountMax, if_pos h]; exact (le_iff a b).mp h
  · rw [amountMax, if_neg h]; exact ale_refl a

private theorem max_ge_right {a b : Amount} : ale b (amountMax a b) := by
  by_cases h : amountLe a b = true
  · rw [amountMax, if_pos h]; exact ale_refl b
  · rw [amountMax, if_neg h]
    have hnot : ¬ ale a b := fun hab => h ((le_iff a b).mpr hab)
    exact Int.le_of_lt (lt_of_not_ale hnot)

private theorem max_nonneg {a b : Amount}
    (ha : ale (Amount.ofInt 0) a) (hb : ale (Amount.ofInt 0) b) :
    ale (Amount.ofInt 0) (amountMax a b) := by
  by_cases h : amountLe a b = true
  · rw [amountMax, if_pos h]; exact hb
  · rw [amountMax, if_neg h]; exact ha

private theorem max_mono_left {a b z : Amount} (hb : Pos b) (h : ale a b) :
    ale (amountMax a z) (amountMax b z) := by
  by_cases h1 : amountLe a z = true
  · by_cases h2 : amountLe b z = true
    · rw [max_eq_right_of_le h1, max_eq_right_of_le h2]
      exact ale_refl z
    · rw [max_eq_right_of_le h1, max_eq_left_of_not_le h2]
      have h2' : ¬ ale b z := fun hh => h2 ((le_iff b z).mpr hh)
      exact Int.le_of_lt (lt_of_not_ale h2')
  · by_cases h2 : amountLe b z = true
    · rw [max_eq_left_of_not_le h1, max_eq_right_of_le h2]
      rw [le_iff] at h2
      exact ale_trans hb h h2
    · rw [max_eq_left_of_not_le h1, max_eq_left_of_not_le h2]
      exact h

private theorem add_ge_left_of_nonneg {a b : Amount}
    (hb : ale (Amount.ofInt 0) b) : ale a (amountAdd a b) := by
  have hb' : 0 ≤ b.num := ale_zero_iff.mp hb
  show a.num * ((amountAdd a b).den : Int) ≤ (amountAdd a b).num * (a.den : Int)
  simp only [amountAdd, natCast_mul', Int.add_mul]
  have m : 0 ≤ b.num * ((a.den : Int) * (a.den : Int)) :=
    Int.mul_nonneg hb' (Int.mul_nonneg (Int.natCast_nonneg _) (Int.natCast_nonneg _))
  have e1 : a.num * (b.den : Int) * (a.den : Int)
      = a.num * ((a.den : Int) * (b.den : Int)) := by ac_rfl
  have e2 : b.num * (a.den : Int) * (a.den : Int)
      = b.num * ((a.den : Int) * (a.den : Int)) := by ac_rfl
  omega

private theorem amountEq_of_le_ge {a b : Amount}
    (h1 : ale a b) (h2 : ale b a) : amountEq a b = true := by
  rw [amountEq_iff]
  have h1' : a.num * (b.den : Int) ≤ b.num * (a.den : Int) := h1
  have h2' : b.num * (a.den : Int) ≤ a.num * (b.den : Int) := h2
  omega

private theorem add_ten_percent_eq_11_10 (x : Amount) :
    amountEq (amountAdd x (amountMul ⟨10, 100⟩ x)) (amountMul ⟨11, 10⟩ x) = true := by
  rw [amountEq_iff]
  show (amountAdd x (amountMul ⟨10, 100⟩ x)).num * ((amountMul ⟨11, 10⟩ x).den : Int)
      = (amountMul ⟨11, 10⟩ x).num * ((amountAdd x (amountMul ⟨10, 100⟩ x)).den : Int)
  have hc10 : ((10 : Nat) : Int) = 10 := rfl
  have hc100 : ((100 : Nat) : Int) = 100 := rfl
  simp only [amountAdd, amountMul, natCast_mul', Int.add_mul, hc10, hc100]
  have e1 : x.num * ((100 : Int) * (x.den : Int)) * ((10 : Int) * (x.den : Int))
      = 1000 * (x.num * ((x.den : Int) * (x.den : Int))) := by
    have t1 : (100 : Int) * (10 : Int) = 1000 := by decide
    calc x.num * ((100 : Int) * (x.den : Int)) * ((10 : Int) * (x.den : Int))
        = ((100 : Int) * (10 : Int)) * (x.num * ((x.den : Int) * (x.den : Int))) := by ac_rfl
      _ = 1000 * (x.num * ((x.den : Int) * (x.den : Int))) := by rw [t1]
  have e2 : (10 : Int) * x.num * (x.den : Int) * ((10 : Int) * (x.den : Int))
      = 100 * (x.num * ((x.den : Int) * (x.den : Int))) := by
    have t2 : (10 : Int) * (10 : Int) = 100 := by decide
    calc (10 : Int) * x.num * (x.den : Int) * ((10 : Int) * (x.den : Int))
        = ((10 : Int) * (10 : Int)) * (x.num * ((x.den : Int) * (x.den : Int))) := by ac_rfl
      _ = 100 * (x.num * ((x.den : Int) * (x.den : Int))) := by rw [t2]
  have e3 : (11 : Int) * x.num * ((x.den : Int) * ((100 : Int) * (x.den : Int)))
      = 1100 * (x.num * ((x.den : Int) * (x.den : Int))) := by
    have t3 : (11 : Int) * (100 : Int) = 1100 := by decide
    calc (11 : Int) * x.num * ((x.den : Int) * ((100 : Int) * (x.den : Int)))
        = ((11 : Int) * (100 : Int)) * (x.num * ((x.den : Int) * (x.den : Int))) := by ac_rfl
      _ = 1100 * (x.num * ((x.den : Int) * (x.den : Int))) := by rw [t3]
  omega

private theorem add_ten_percent_mono :
    Monotone (fun x => amountAdd x (amountMul ⟨10, 100⟩ x)) := by
  intro x y hx hy hxy
  dsimp only
  exact add_mono_both hy (pos_mul pos_10_100 hx) hxy
    (mul_mono_right (ale_zero_lit (by omega)) hxy)

private theorem defer_at_0_eq_base_core (b : Amount) :
    amountEq (amountAdd b (amountMul (amountMul ⟨6, 1000⟩ b) (Amount.ofInt 0))) b = true := by
  rw [amountEq_iff]
  have hcast1 : ((1 : Nat) : Int) = 1 := rfl
  simp only [amountAdd, amountMul, Amount.ofInt, natCast_mul', hcast1,
    Int.mul_zero, Int.zero_mul, Int.add_zero, Int.mul_one]
  ac_rfl

private theorem defer_at_60_eq_34_25_core (b : Amount) :
    amountEq (amountAdd b (amountMul (amountMul ⟨6, 1000⟩ b) (Amount.ofInt 60)))
      (amountMul ⟨34, 25⟩ b) = true := by
  rw [amountEq_iff]
  show (amountAdd b (amountMul (amountMul ⟨6, 1000⟩ b) (Amount.ofInt 60))).num
        * ((amountMul ⟨34, 25⟩ b).den : Int)
      = (amountMul ⟨34, 25⟩ b).num
        * ((amountAdd b (amountMul (amountMul ⟨6, 1000⟩ b) (Amount.ofInt 60))).den : Int)
  have hc1 : ((1 : Nat) : Int) = 1 := rfl
  have hc25 : ((25 : Nat) : Int) = 25 := rfl
  have hc1000 : ((1000 : Nat) : Int) = 1000 := rfl
  simp only [amountAdd, amountMul, Amount.ofInt, natCast_mul', Int.add_mul,
    hc1, hc25, hc1000, Int.mul_one]
  have e1 : b.num * ((1000 : Int) * (b.den : Int)) * ((25 : Int) * (b.den : Int))
      = 25000 * (b.num * ((b.den : Int) * (b.den : Int))) := by
    have t1 : (1000 : Int) * (25 : Int) = 25000 := by decide
    calc b.num * ((1000 : Int) * (b.den : Int)) * ((25 : Int) * (b.den : Int))
        = ((1000 : Int) * (25 : Int)) * (b.num * ((b.den : Int) * (b.den : Int))) := by ac_rfl
      _ = 25000 * (b.num * ((b.den : Int) * (b.den : Int))) := by rw [t1]
  have e2 : (6 : Int) * b.num * (60 : Int) * (b.den : Int) * ((25 : Int) * (b.den : Int))
      = 9000 * (b.num * ((b.den : Int) * (b.den : Int))) := by
    have t2 : (6 : Int) * (60 : Int) * (25 : Int) = 9000 := by decide
    calc (6 : Int) * b.num * (60 : Int) * (b.den : Int) * ((25 : Int) * (b.den : Int))
        = ((6 : Int) * (60 : Int) * (25 : Int)) * (b.num * ((b.den : Int) * (b.den : Int))) := by ac_rfl
      _ = 9000 * (b.num * ((b.den : Int) * (b.den : Int))) := by rw [t2]
  have e3 : (34 : Int) * b.num * ((b.den : Int) * ((1000 : Int) * (b.den : Int)))
      = 34000 * (b.num * ((b.den : Int) * (b.den : Int))) := by
    have t3 : (34 : Int) * (1000 : Int) = 34000 := by decide
    calc (34 : Int) * b.num * ((b.den : Int) * ((1000 : Int) * (b.den : Int)))
        = ((34 : Int) * (1000 : Int)) * (b.num * ((b.den : Int) * (b.den : Int))) := by ac_rfl
      _ = 34000 * (b.num * ((b.den : Int) * (b.den : Int))) := by rw [t3]
  omega

private theorem defer_60mo_age75_eq_187_125_core (b : Amount) :
    amountEq
      (amountAdd
        (amountAdd b (amountMul (amountMul ⟨6, 1000⟩ b) (Amount.ofInt 60)))
        (amountMul ⟨10, 100⟩
          (amountAdd b (amountMul (amountMul ⟨6, 1000⟩ b) (Amount.ofInt 60)))))
      (amountMul ⟨187, 125⟩ b) = true := by
  rw [amountEq_iff]
  have hc1 : ((1 : Nat) : Int) = 1 := rfl
  have hc100 : ((100 : Nat) : Int) = 100 := rfl
  have hc125 : ((125 : Nat) : Int) = 125 := rfl
  have hc1000 : ((1000 : Nat) : Int) = 1000 := rfl
  simp only [amountAdd, amountMul, Amount.ofInt, natCast_mul', Int.add_mul, Int.mul_add,
    hc1, hc100, hc125, hc1000, Int.mul_one]
  let B : Int := b.num * ((b.den : Int) * ((b.den : Int) * ((b.den : Int) * (b.den : Int))))
  have e1 : b.num * ((1000 : Int) * (b.den : Int))
        * ((100 : Int) * ((b.den : Int) * ((1000 : Int) * (b.den : Int))))
        * ((125 : Int) * (b.den : Int))
      = 12500000000 * B := by
    have t : (1000 : Int) * (100 : Int) * (1000 : Int) * (125 : Int) = 12500000000 := by decide
    calc b.num * ((1000 : Int) * (b.den : Int))
          * ((100 : Int) * ((b.den : Int) * ((1000 : Int) * (b.den : Int))))
          * ((125 : Int) * (b.den : Int))
        = ((1000 : Int) * (100 : Int) * (1000 : Int) * (125 : Int)) * B := by dsimp only [B]; ac_rfl
      _ = 12500000000 * B := by rw [t]
  have e2 : (6 : Int) * b.num * (60 : Int) * (b.den : Int)
        * ((100 : Int) * ((b.den : Int) * ((1000 : Int) * (b.den : Int))))
        * ((125 : Int) * (b.den : Int))
      = 4500000000 * B := by
    have t : (6 : Int) * (60 : Int) * (100 : Int) * (1000 : Int) * (125 : Int) = 4500000000 := by decide
    calc (6 : Int) * b.num * (60 : Int) * (b.den : Int)
          * ((100 : Int) * ((b.den : Int) * ((1000 : Int) * (b.den : Int))))
          * ((125 : Int) * (b.den : Int))
        = ((6 : Int) * (60 : Int) * (100 : Int) * (1000 : Int) * (125 : Int)) * B := by dsimp only [B]; ac_rfl
      _ = 4500000000 * B := by rw [t]
  have e3 : (10 : Int) * (b.num * ((1000 : Int) * (b.den : Int)))
        * ((b.den : Int) * ((1000 : Int) * (b.den : Int)))
        * ((125 : Int) * (b.den : Int))
      = 1250000000 * B := by
    have t : (10 : Int) * (1000 : Int) * (1000 : Int) * (125 : Int) = 1250000000 := by decide
    calc (10 : Int) * (b.num * ((1000 : Int) * (b.den : Int)))
          * ((b.den : Int) * ((1000 : Int) * (b.den : Int)))
          * ((125 : Int) * (b.den : Int))
        = ((10 : Int) * (1000 : Int) * (1000 : Int) * (125 : Int)) * B := by dsimp only [B]; ac_rfl
      _ = 1250000000 * B := by rw [t]
  have e4 : (10 : Int) * ((6 : Int) * b.num * (60 : Int) * (b.den : Int))
        * ((b.den : Int) * ((1000 : Int) * (b.den : Int)))
        * ((125 : Int) * (b.den : Int))
      = 450000000 * B := by
    have t : (10 : Int) * (6 : Int) * (60 : Int) * (1000 : Int) * (125 : Int) = 450000000 := by decide
    calc (10 : Int) * ((6 : Int) * b.num * (60 : Int) * (b.den : Int))
          * ((b.den : Int) * ((1000 : Int) * (b.den : Int)))
          * ((125 : Int) * (b.den : Int))
        = ((10 : Int) * (6 : Int) * (60 : Int) * (1000 : Int) * (125 : Int)) * B := by dsimp only [B]; ac_rfl
      _ = 450000000 * B := by rw [t]
  have e5 : (187 : Int) * b.num
        * ((b.den : Int) * ((1000 : Int) * (b.den : Int))
          * ((100 : Int) * ((b.den : Int) * ((1000 : Int) * (b.den : Int)))))
      = 18700000000 * B := by
    have t : (187 : Int) * (1000 : Int) * (100 : Int) * (1000 : Int) = 18700000000 := by decide
    calc (187 : Int) * b.num
          * ((b.den : Int) * ((1000 : Int) * (b.den : Int))
            * ((100 : Int) * ((b.den : Int) * ((1000 : Int) * (b.den : Int)))))
        = ((187 : Int) * (1000 : Int) * (100 : Int) * (1000 : Int)) * B := by dsimp only [B]; ac_rfl
      _ = 18700000000 * B := by rw [t]
  omega

/-! ## 1. Partial monthly pension (`OASP-3-3`, s. 3(3)) -/

private theorem partialMonthlyPension_unfold (n P : Amount) :
    partialMonthlyPension n P = amountMul (amountMul ⟨1, 40⟩ n) P := rfl

/-- `M2-001` (`OASP-3-3`): Partial monthly pension is non-negative for all
    non-negative `yearsResidedRounded` and `fullMonthlyPension`. -/
theorem partial_nonneg {n P : Amount}
    (hn : ale (Amount.ofInt 0) n) (hP : ale (Amount.ofInt 0) P) :
    ale (Amount.ofInt 0) (partialMonthlyPension n P) := by
  rw [partialMonthlyPension_unfold]
  exact mul_nonneg (mul_nonneg (ale_zero_lit (by omega)) hn) hP

/-- `OASP-3-3`: For `n ≤ 40` and `P ≥ 0`, partial monthly pension never exceeds `P`. -/
theorem partial_le_full {n P : Amount}
    (hn40 : ale n (Amount.ofInt 40)) (hP : ale (Amount.ofInt 0) P) :
    ale (partialMonthlyPension n P) P := by
  rw [partialMonthlyPension_unfold]
  have hn' : n.num * (1 : Int) ≤ 40 * (n.den : Int) := hn40
  have hP' : 0 ≤ P.num := ale_zero_iff.mp hP
  have hc40 : ((40 : Nat) : Int) = 40 := rfl
  show (amountMul (amountMul ⟨1, 40⟩ n) P).num * (P.den : Int)
      ≤ P.num * ((amountMul (amountMul ⟨1, 40⟩ n) P).den : Int)
  simp only [amountMul, natCast_mul', Int.one_mul, hc40]
  have hm := Int.mul_le_mul_of_nonneg_right (show n.num ≤ 40 * (n.den : Int) by omega)
    (Int.mul_nonneg hP' (Int.natCast_nonneg P.den))
  have e1 : n.num * P.num * (P.den : Int) = n.num * (P.num * (P.den : Int)) := by ac_rfl
  have e2 : P.num * ((40 : Int) * (n.den : Int) * (P.den : Int))
      = 40 * (n.den : Int) * (P.num * (P.den : Int)) := by ac_rfl
  omega

/-- `OASP-3-3`: At 0 years of residence, the partial monthly pension is zero. -/
theorem partial_at_0_eq_zero (P : Amount) :
    amountEq (partialMonthlyPension (d 0) P) (d 0) = true := by
  rw [partialMonthlyPension_unfold, amountEq_iff]
  simp only [d, Amount.ofInt, amountMul, Int.mul_zero, Int.zero_mul]

/-- `OASP-3-3`: At 40 years of residence, the 40ths formula equals the full monthly pension `P`. -/
theorem partial_at_40_eq_full (P : Amount) :
    amountEq (partialMonthlyPension (d 40) P) P = true := by
  rw [partialMonthlyPension_unfold, amountEq_iff]
  have hcast1 : ((1 : Nat) : Int) = 1 := rfl
  simp only [d, Amount.ofInt, amountMul, natCast_mul', hcast1, Int.one_mul, Int.mul_one]
  ac_rfl

/-- `OASP-3-3`: Monotone non-decreasing in `yearsResidedRounded` for `P ≥ 0`. -/
theorem partial_mono_years {P : Amount} (hP : ale (Amount.ofInt 0) P) :
    Monotone (fun n => partialMonthlyPension n P) := by
  intro n1 n2 _ _ hle
  dsimp only
  rw [partialMonthlyPension_unfold, partialMonthlyPension_unfold]
  exact mul_mono_left hP (mul_mono_right (ale_zero_lit (by omega)) hle)

/-- `OASP-3-3`: Monotone non-decreasing in `fullMonthlyPension` for `n ≥ 0`. -/
theorem partial_mono_pension {n : Amount} (hn : ale (Amount.ofInt 0) n) :
    Monotone (fun P => partialMonthlyPension n P) := by
  intro P1 P2 _ _ hle
  dsimp only
  rw [partialMonthlyPension_unfold, partialMonthlyPension_unfold]
  exact mul_mono_right (mul_nonneg (ale_zero_lit (by omega)) hn) hle

/-- `OASP-3-3`: Strictly monotone in `yearsResidedRounded` whenever `P > 0` (`Pos P`). -/
theorem partial_strict_mono_years {n1 n2 P : Amount}
    (hPP : Pos P) (hPpos : ¬ ale P (Amount.ofInt 0)) (hlt : ¬ ale n2 n1) :
    ¬ ale (partialMonthlyPension n2 P) (partialMonthlyPension n1 P) := by
  have hPn : 0 < P.num := num_pos_of_not_ale_zero hPpos
  have hPd : (0 : Int) < (P.den : Int) := Int.natCast_pos.mpr hPP
  have hnlt : n1.num * (n2.den : Int) < n2.num * (n1.den : Int) := lt_of_not_ale hlt
  have hc40 : ((40 : Nat) : Int) = 40 := rfl
  intro hle
  rw [partialMonthlyPension_unfold, partialMonthlyPension_unfold] at hle
  have hle' : (amountMul (amountMul ⟨1, 40⟩ n2) P).num
        * ((amountMul (amountMul ⟨1, 40⟩ n1) P).den : Int)
      ≤ (amountMul (amountMul ⟨1, 40⟩ n1) P).num
        * ((amountMul (amountMul ⟨1, 40⟩ n2) P).den : Int) := hle
  simp only [amountMul, natCast_mul', Int.one_mul, hc40] at hle'
  have hposFactor : (0 : Int) < 40 * (P.num * (P.den : Int)) := by
    have hp := Int.mul_pos hPn hPd
    omega
  have hstrict := Int.mul_lt_mul_of_pos_right hnlt hposFactor
  have e1 : n1.num * P.num * ((40 : Int) * (n2.den : Int) * (P.den : Int))
      = n1.num * (n2.den : Int) * (40 * (P.num * (P.den : Int))) := by ac_rfl
  have e2 : n2.num * P.num * ((40 : Int) * (n1.den : Int) * (P.den : Int))
      = n2.num * (n1.den : Int) * (40 * (P.num * (P.den : Int))) := by ac_rfl
  omega

/-- `OASP-3-3`: Strictly monotone in `fullMonthlyPension` whenever `n > 0` (`Pos n`). -/
theorem partial_strict_mono_pension {n P1 P2 : Amount}
    (hnP : Pos n) (hnpos : ¬ ale n (Amount.ofInt 0)) (hlt : ¬ ale P2 P1) :
    ¬ ale (partialMonthlyPension n P2) (partialMonthlyPension n P1) := by
  have hnn : 0 < n.num := num_pos_of_not_ale_zero hnpos
  have hnd : (0 : Int) < (n.den : Int) := Int.natCast_pos.mpr hnP
  have hPlt : P1.num * (P2.den : Int) < P2.num * (P1.den : Int) := lt_of_not_ale hlt
  have hc40 : ((40 : Nat) : Int) = 40 := rfl
  intro hle
  rw [partialMonthlyPension_unfold, partialMonthlyPension_unfold] at hle
  have hle' : (amountMul (amountMul ⟨1, 40⟩ n) P2).num
        * ((amountMul (amountMul ⟨1, 40⟩ n) P1).den : Int)
      ≤ (amountMul (amountMul ⟨1, 40⟩ n) P1).num
        * ((amountMul (amountMul ⟨1, 40⟩ n) P2).den : Int) := hle
  simp only [amountMul, natCast_mul', Int.one_mul, hc40] at hle'
  have hposFactor : (0 : Int) < 40 * (n.num * (n.den : Int)) := by
    have hp := Int.mul_pos hnn hnd
    omega
  have hstrict := Int.mul_lt_mul_of_pos_right hPlt hposFactor
  have e1 : n.num * P1.num * ((40 : Int) * (n.den : Int) * (P2.den : Int))
      = P1.num * (P2.den : Int) * (40 * (n.num * (n.den : Int))) := by ac_rfl
  have e2 : n.num * P2.num * ((40 : Int) * (n.den : Int) * (P1.den : Int))
      = P2.num * (P1.den : Int) * (40 * (n.num * (n.den : Int))) := by ac_rfl
  omega

/-! ## 2. 1985 basic full monthly pension (`OASP-7-1`, s. 7(1)) -/

/-- `M2-002` (`OASP-7-1`): The January 1, 1985 basic full monthly pension is
    unconditionally non-negative (`$273.80`). -/
theorem basic1985_nonneg : ale (Amount.ofInt 0) basicFullPension1985 := by
  show (0 : Int) * 100 ≤ 27380 * 1
  omega

/-- `OASP-7-1`: The January 1, 1985 basic full monthly pension equals `1369/5`. -/
theorem basic1985_exact_reduced :
    amountEq basicFullPension1985 ⟨1369, 5⟩ = true := by decide

/-! ## 3. Quarterly CPI indexation (`OASP-7-2`, s. 7(2)) -/

private theorem indexedFullMonthlyPension_unfold (prev ratio : Amount) :
    indexedFullMonthlyPension prev ratio = amountMul prev ratio := rfl

/-- `M2-003` (`OASP-7-2`): CPI-indexed full monthly pension is non-negative
    whenever `prevFullPension` and `cpiRatio` are non-negative. -/
theorem indexed_nonneg {prev ratio : Amount}
    (hprev : ale (Amount.ofInt 0) prev) (hratio : ale (Amount.ofInt 0) ratio) :
    ale (Amount.ofInt 0) (indexedFullMonthlyPension prev ratio) := by
  rw [indexedFullMonthlyPension_unfold]
  exact mul_nonneg hprev hratio

/-- `OASP-7-2`: Monotone in `prevFullPension` for `cpiRatio ≥ 0`. -/
theorem indexed_mono_prev {ratio : Amount} (hratio : ale (Amount.ofInt 0) ratio) :
    Monotone (fun prev => indexedFullMonthlyPension prev ratio) := by
  intro p1 p2 _ _ hle
  dsimp only
  rw [indexedFullMonthlyPension_unfold, indexedFullMonthlyPension_unfold]
  exact mul_mono_left hratio hle

/-- `OASP-7-2`: Monotone in `cpiRatio` for `prevFullPension ≥ 0`. -/
theorem indexed_mono_ratio {prev : Amount} (hprev : ale (Amount.ofInt 0) prev) :
    Monotone (fun ratio => indexedFullMonthlyPension prev ratio) := by
  intro r1 r2 _ _ hle
  dsimp only
  rw [indexedFullMonthlyPension_unfold, indexedFullMonthlyPension_unfold]
  exact mul_mono_right hprev hle

/-- `OASP-7-2`: For `prev ≥ 0` and inflation (`cpiRatio ≥ 1`), the indexed
    pension is at least `prev`. -/
theorem indexed_ge_prev_when_inflation {prev ratio : Amount}
    (hprev : ale (Amount.ofInt 0) prev) (hinf : ale (Amount.ofInt 1) ratio) :
    ale prev (indexedFullMonthlyPension prev ratio) := by
  rw [indexedFullMonthlyPension_unfold]
  have hprev' : 0 ≤ prev.num := ale_zero_iff.mp hprev
  have hinf' : (1 : Int) * (ratio.den : Int) ≤ ratio.num * (1 : Int) := hinf
  show prev.num * ((amountMul prev ratio).den : Int)
      ≤ (amountMul prev ratio).num * (prev.den : Int)
  simp only [amountMul, natCast_mul']
  have hm := Int.mul_le_mul_of_nonneg_right (show (ratio.den : Int) ≤ ratio.num by omega)
    (Int.mul_nonneg hprev' (Int.natCast_nonneg prev.den))
  have e1 : prev.num * ((prev.den : Int) * (ratio.den : Int))
      = (ratio.den : Int) * (prev.num * (prev.den : Int)) := by ac_rfl
  have e2 : prev.num * ratio.num * (prev.den : Int)
      = ratio.num * (prev.num * (prev.den : Int)) := by ac_rfl
  omega

/-- `OASP-7-2`: For `prev ≥ 0` and deflation (`cpiRatio ≤ 1`), the raw indexed
    pension is at most `prev` (which triggers the `s. 7(3)` ratchet floor). -/
theorem indexed_le_prev_when_deflation {prev ratio : Amount}
    (hprev : ale (Amount.ofInt 0) prev) (hdef : ale ratio (Amount.ofInt 1)) :
    ale (indexedFullMonthlyPension prev ratio) prev := by
  rw [indexedFullMonthlyPension_unfold]
  have hprev' : 0 ≤ prev.num := ale_zero_iff.mp hprev
  have hdef' : ratio.num * (1 : Int) ≤ (1 : Int) * (ratio.den : Int) := hdef
  show (amountMul prev ratio).num * (prev.den : Int)
      ≤ prev.num * ((amountMul prev ratio).den : Int)
  simp only [amountMul, natCast_mul']
  have hm := Int.mul_le_mul_of_nonneg_right (show ratio.num ≤ (ratio.den : Int) by omega)
    (Int.mul_nonneg hprev' (Int.natCast_nonneg prev.den))
  have e1 : prev.num * ratio.num * (prev.den : Int)
      = ratio.num * (prev.num * (prev.den : Int)) := by ac_rfl
  have e2 : prev.num * ((prev.den : Int) * (ratio.den : Int))
      = (ratio.den : Int) * (prev.num * (prev.den : Int)) := by ac_rfl
  omega

/-! ## 4. Non-decrease CPI downward ratchet (`OASP-7-3`, s. 7(3)) -/

private theorem fullPensionRatchet_unfold (indexed prev : Amount) :
    fullPensionRatchet indexed prev = amountMax indexed prev := rfl

/-- `OASP-7-3`: The downward ratchet is never less than `prevFullPension`
    (no quarterly decrease). -/
theorem ratchet_ge_prev (indexed prev : Amount) :
    ale prev (fullPensionRatchet indexed prev) := by
  rw [fullPensionRatchet_unfold]
  exact max_ge_right

/-- `OASP-7-3`: The downward ratchet is never less than `indexedFullPension`
    (all CPI increases pass through). -/
theorem ratchet_ge_indexed (indexed prev : Amount) :
    ale indexed (fullPensionRatchet indexed prev) := by
  rw [fullPensionRatchet_unfold]
  exact max_ge_left

/-- `M2-004` (`OASP-7-3`): Downward ratchet is non-negative on non-negative inputs. -/
theorem ratchet_nonneg {indexed prev : Amount}
    (hi : ale (Amount.ofInt 0) indexed) (hp : ale (Amount.ofInt 0) prev) :
    ale (Amount.ofInt 0) (fullPensionRatchet indexed prev) := by
  rw [fullPensionRatchet_unfold]
  exact max_nonneg hi hp

/-- `M2-005` (`OASP-7-3`): Downward ratchet is monotone in `indexedFullPension`. -/
theorem ratchet_mono_indexed (prev : Amount) :
    Monotone (fun indexed => fullPensionRatchet indexed prev) := by
  intro x y _ hy hle
  dsimp only
  rw [fullPensionRatchet_unfold, fullPensionRatchet_unfold]
  exact max_mono_left hy hle

/-- `M2-006` (`OASP-7-3`): Downward ratchet is monotone in `prevFullPension`. -/
theorem ratchet_mono_prev (indexed : Amount) :
    Monotone (fun prev => fullPensionRatchet indexed prev) := by
  intro x y _ hy hle
  dsimp only
  rw [fullPensionRatchet_unfold, fullPensionRatchet_unfold]
  exact max_mono_right hy hle

/-- Composition of `s. 7(2)` and `s. 7(3)`: whenever `prev ≥ 0` and `cpiRatio ≤ 1`
    (deflation or flat CPI), the ratchet holds the full monthly pension exactly at `prev`. -/
theorem ratchet_holds_on_deflation {prev ratio : Amount}
    (hprev : ale (Amount.ofInt 0) prev) (hdef : ale ratio (Amount.ofInt 1)) :
    amountEq (fullPensionRatchet (indexedFullMonthlyPension prev ratio) prev) prev = true := by
  rw [fullPensionRatchet_unfold]
  have hle : ale (indexedFullMonthlyPension prev ratio) prev :=
    indexed_le_prev_when_deflation hprev hdef
  rw [max_eq_right_of_le ((le_iff _ _).mpr hle)]
  exact amountEq_of_le_ge (ale_refl prev) (ale_refl prev)

/-- Composition of `s. 7(2)` and `s. 7(3)`: whenever `prev ≥ 0` and `cpiRatio ≥ 1`
    (inflation), the ratchet passes through `indexedFullMonthlyPension prev ratio`. -/
theorem ratchet_passes_inflation {prev ratio : Amount}
    (hprev : ale (Amount.ofInt 0) prev) (hinf : ale (Amount.ofInt 1) ratio) :
    amountEq (fullPensionRatchet (indexedFullMonthlyPension prev ratio) prev)
      (indexedFullMonthlyPension prev ratio) = true := by
  rw [fullPensionRatchet_unfold]
  have hge : ale prev (indexedFullMonthlyPension prev ratio) :=
    indexed_ge_prev_when_inflation hprev hinf
  by_cases h : amountLe (indexedFullMonthlyPension prev ratio) prev = true
  · rw [max_eq_right_of_le h]
    exact amountEq_of_le_ge hge ((le_iff _ _).mp h)
  · rw [max_eq_left_of_not_le h]
    exact amountEq_of_le_ge (ale_refl _) (ale_refl _)

/-! ## 5. Age-75 `+10%` enhancement (`OASP-7-5`, s. 7(5)) & `s. 2.1(1)` pass-through -/

private theorem age75FullPension_unfold (base : Amount) :
    age75FullPension base = amountAdd base (amountMul ⟨10, 100⟩ base) := rfl

/-- `OASP-7-5`: Age-75 enhancement equals exact rational `(11/10) * fullPensionBase`. -/
theorem age75_full_eq_11_10 (base : Amount) :
    amountEq (age75FullPension base) (amountMul ⟨11, 10⟩ base) = true :=
  add_ten_percent_eq_11_10 base

/-- `M2-007` (`OASP-7-5`): Age-75 enhanced full pension is non-negative for `base ≥ 0`. -/
theorem age75_full_nonneg {base : Amount} (hb : ale (Amount.ofInt 0) base) :
    ale (Amount.ofInt 0) (age75FullPension base) := by
  rw [age75FullPension_unfold]
  exact add_nonneg hb (mul_nonneg (ale_zero_lit (by omega)) hb)

/-- `OASP-7-5`: Age-75 enhanced full pension is at least `fullPensionBase` for `base ≥ 0`. -/
theorem age75_full_ge_base {base : Amount} (hb : ale (Amount.ofInt 0) base) :
    ale base (age75FullPension base) := by
  rw [age75FullPension_unfold]
  exact add_ge_left_of_nonneg (mul_nonneg (ale_zero_lit (by omega)) hb)

/-- `OASP-7-5`: For any strictly positive `fullPensionBase > 0`, the age-75
    enhancement is strictly greater than `fullPensionBase`. -/
theorem age75_full_strict_gt_base {base : Amount}
    (hbP : Pos base) (hbpos : ¬ ale base (Amount.ofInt 0)) :
    ¬ ale (age75FullPension base) base := by
  have hbn : 0 < base.num := num_pos_of_not_ale_zero hbpos
  have hbd : (0 : Int) < (base.den : Int) := Int.natCast_pos.mpr hbP
  have hc100 : ((100 : Nat) : Int) = 100 := rfl
  intro hle
  rw [age75FullPension_unfold] at hle
  have hle' : (amountAdd base (amountMul ⟨10, 100⟩ base)).num * (base.den : Int)
      ≤ base.num * ((amountAdd base (amountMul ⟨10, 100⟩ base)).den : Int) := hle
  simp only [amountAdd, amountMul, natCast_mul', Int.add_mul, hc100] at hle'
  have hpos : (0 : Int) < 10 * (base.num * ((base.den : Int) * (base.den : Int))) := by
    have hp := Int.mul_pos hbn (Int.mul_pos hbd hbd)
    omega
  have e1 : base.num * ((100 : Int) * (base.den : Int)) * (base.den : Int)
      = base.num * ((base.den : Int) * ((100 : Int) * (base.den : Int))) := by ac_rfl
  have e2 : (10 : Int) * base.num * (base.den : Int) * (base.den : Int)
      = 10 * (base.num * ((base.den : Int) * (base.den : Int))) := by ac_rfl
  omega

/-- `M2-008` (`OASP-7-5`): Age-75 enhanced full pension is monotone in `fullPensionBase`. -/
theorem age75_full_monotone : Monotone age75FullPension :=
  add_ten_percent_mono

/-- Composition of `s. 2.1(1)`, `s. 3(3)`, and `s. 7(5)`: applying the age-75
    `+10%` enhancement to the full monthly pension before multiplying by `n/40`
    yields the exact same amount as enhancing the partial monthly pension by `10%`. -/
theorem age75_partial_commutes_s2_1_1 (n base : Amount) :
    amountEq (partialMonthlyPension n (age75FullPension base))
      (age75FullPension (partialMonthlyPension n base)) = true := by
  rw [partialMonthlyPension_unfold, age75FullPension_unfold,
    partialMonthlyPension_unfold, age75FullPension_unfold, amountEq_iff]
  have hc40 : ((40 : Nat) : Int) = 40 := rfl
  have hc100 : ((100 : Nat) : Int) = 100 := rfl
  simp only [amountAdd, amountMul, natCast_mul', Int.add_mul, Int.mul_add, Int.one_mul,
    hc40, hc100]
  let K : Int := n.num * base.num * ((n.den : Int) * (n.den : Int) * ((base.den : Int) * ((base.den : Int) * (base.den : Int))))
  have e1 : n.num * (base.num * ((100 : Int) * (base.den : Int)))
        * ((40 : Int) * (n.den : Int) * (base.den : Int)
          * ((100 : Int) * ((40 : Int) * (n.den : Int) * (base.den : Int))))
      = 16000000 * K := by
    have t : (100 : Int) * (40 : Int) * (100 : Int) * (40 : Int) = 16000000 := by decide
    calc n.num * (base.num * ((100 : Int) * (base.den : Int)))
          * ((40 : Int) * (n.den : Int) * (base.den : Int)
            * ((100 : Int) * ((40 : Int) * (n.den : Int) * (base.den : Int))))
        = ((100 : Int) * (40 : Int) * (100 : Int) * (40 : Int)) * K := by dsimp only [K]; ac_rfl
      _ = 16000000 * K := by rw [t]
  have e2 : n.num * ((10 : Int) * base.num * (base.den : Int))
        * ((40 : Int) * (n.den : Int) * (base.den : Int)
          * ((100 : Int) * ((40 : Int) * (n.den : Int) * (base.den : Int))))
      = 1600000 * K := by
    have t : (10 : Int) * (40 : Int) * (100 : Int) * (40 : Int) = 1600000 := by decide
    calc n.num * ((10 : Int) * base.num * (base.den : Int))
          * ((40 : Int) * (n.den : Int) * (base.den : Int)
            * ((100 : Int) * ((40 : Int) * (n.den : Int) * (base.den : Int))))
        = ((10 : Int) * (40 : Int) * (100 : Int) * (40 : Int)) * K := by dsimp only [K]; ac_rfl
      _ = 1600000 * K := by rw [t]
  have e3 : n.num * base.num
        * ((100 : Int) * ((40 : Int) * (n.den : Int) * (base.den : Int)))
        * ((40 : Int) * (n.den : Int) * ((base.den : Int) * ((100 : Int) * (base.den : Int))))
      = 16000000 * K := by
    have t : (100 : Int) * (40 : Int) * (40 : Int) * (100 : Int) = 16000000 := by decide
    calc n.num * base.num
          * ((100 : Int) * ((40 : Int) * (n.den : Int) * (base.den : Int)))
          * ((40 : Int) * (n.den : Int) * ((base.den : Int) * ((100 : Int) * (base.den : Int))))
        = ((100 : Int) * (40 : Int) * (40 : Int) * (100 : Int)) * K := by dsimp only [K]; ac_rfl
      _ = 16000000 * K := by rw [t]
  have e4 : (10 : Int) * (n.num * base.num)
        * ((40 : Int) * (n.den : Int) * (base.den : Int))
        * ((40 : Int) * (n.den : Int) * ((base.den : Int) * ((100 : Int) * (base.den : Int))))
      = 1600000 * K := by
    have t : (10 : Int) * (40 : Int) * (40 : Int) * (100 : Int) = 1600000 := by decide
    calc (10 : Int) * (n.num * base.num)
          * ((40 : Int) * (n.den : Int) * (base.den : Int))
          * ((40 : Int) * (n.den : Int) * ((base.den : Int) * ((100 : Int) * (base.den : Int))))
        = ((10 : Int) * (40 : Int) * (40 : Int) * (100 : Int)) * K := by dsimp only [K]; ac_rfl
      _ = 1600000 * K := by rw [t]
  omega

/-! ## 6. Voluntary deferral (`OASP-7.1-1` & `OASP-7.1-2`, ss. 7.1(1)–(2)) -/

private theorem deferredFullPension_unfold (base m : Amount) :
    deferredFullPension base m = amountAdd base (amountMul (amountMul ⟨6, 1000⟩ base) m) := rfl

private theorem deferredPartialPension_unfold (p m : Amount) :
    deferredPartialPension p m = amountAdd p (amountMul (amountMul ⟨6, 1000⟩ p) m) := rfl

/-- `M2-009` (`OASP-7.1-1`): Deferred full monthly pension is non-negative on
    non-negative `fullPensionBase` and `deferralMonths`. -/
theorem defer_full_nonneg {base m : Amount}
    (hb : ale (Amount.ofInt 0) base) (hm : ale (Amount.ofInt 0) m) :
    ale (Amount.ofInt 0) (deferredFullPension base m) := by
  rw [deferredFullPension_unfold]
  exact add_nonneg hb (mul_nonneg (mul_nonneg (ale_zero_lit (by omega)) hb) hm)

/-- `OASP-7.1-1`: Deferral never reduces the base full monthly pension for `base ≥ 0, m ≥ 0`. -/
theorem defer_full_ge_base {base m : Amount}
    (hb : ale (Amount.ofInt 0) base) (hm : ale (Amount.ofInt 0) m) :
    ale base (deferredFullPension base m) := by
  rw [deferredFullPension_unfold]
  exact add_ge_left_of_nonneg (mul_nonneg (mul_nonneg (ale_zero_lit (by omega)) hb) hm)

/-- `OASP-7.1-1`: At 0 deferral months, deferred full pension equals `fullPensionBase`. -/
theorem defer_full_at_0_eq_base (base : Amount) :
    amountEq (deferredFullPension base (d 0)) base = true :=
  defer_at_0_eq_base_core base

/-- `OASP-7.1-1`: At the statutory 60-month cap (ages 65→70 under `s. 7.1(4)(b)`),
    deferred full pension equals exactly `(34/25) * fullPensionBase` (`+36%`). -/
theorem defer_full_at_60_eq_34_25 (base : Amount) :
    amountEq (deferredFullPension base (d 60)) (amountMul ⟨34, 25⟩ base) = true :=
  defer_at_60_eq_34_25_core base

/-- `OASP-7.1-1`: Monotone non-decreasing in `deferralMonths` for `fullPensionBase ≥ 0`. -/
theorem defer_full_mono_months {base : Amount} (hb : ale (Amount.ofInt 0) base) :
    Monotone (fun m => deferredFullPension base m) := by
  intro m1 m2 _ _ hle
  dsimp only
  rw [deferredFullPension_unfold, deferredFullPension_unfold]
  exact add_mono_right (mul_mono_right (mul_nonneg (ale_zero_lit (by omega)) hb) hle)

/-- `OASP-7.1-1`: Monotone non-decreasing in `fullPensionBase` for `deferralMonths ≥ 0`. -/
theorem defer_full_mono_base {m : Amount} (hm : ale (Amount.ofInt 0) m) (hmP : Pos m) :
    Monotone (fun base => deferredFullPension base m) := by
  intro b1 b2 hb1P hb2P hle
  dsimp only
  rw [deferredFullPension_unfold, deferredFullPension_unfold]
  have h1 := mul_mono_left hm (mul_mono_right (r := (⟨6, 1000⟩ : Amount)) (ale_zero_lit (by omega)) hle)
  exact add_mono_both hb2P (pos_mul (pos_mul pos_6_1000 hb1P) hmP) hle h1

/-- `OASP-7.1-1`: For all `base ≥ 0` (`Pos base`) and `m ≤ 60`, deferred full
    pension never exceeds the `+36%` (`34/25`) 60-month cap. -/
theorem defer_full_le_36pct_cap {base m : Amount}
    (hbP : Pos base) (hb : ale (Amount.ofInt 0) base) (hmP : Pos m)
    (hm60 : ale m (Amount.ofInt 60)) :
    ale (deferredFullPension base m) (amountMul ⟨34, 25⟩ base) := by
  have hmono : ale (deferredFullPension base m) (deferredFullPension base (Amount.ofInt 60)) :=
    defer_full_mono_months hb m (Amount.ofInt 60) hmP (pos_ofInt 60) hm60
  have hcap := (ale_of_amountEq (defer_full_at_60_eq_34_25 base)).1
  have hmidP : Pos (deferredFullPension base (Amount.ofInt 60)) := by
    rw [deferredFullPension_unfold]
    exact pos_add hbP (pos_mul (pos_mul pos_6_1000 hbP) (pos_ofInt 60))
  exact ale_trans hmidP hmono hcap

/-- `M2-010` (`OASP-7.1-2`): Deferred partial monthly pension is non-negative on
    non-negative `partialPensionAtQual` and `deferralMonths`. -/
theorem defer_partial_nonneg {p m : Amount}
    (hp : ale (Amount.ofInt 0) p) (hm : ale (Amount.ofInt 0) m) :
    ale (Amount.ofInt 0) (deferredPartialPension p m) := by
  rw [deferredPartialPension_unfold]
  exact add_nonneg hp (mul_nonneg (mul_nonneg (ale_zero_lit (by omega)) hp) hm)

/-- `OASP-7.1-2`: Deferral never reduces `partialPensionAtQual` for `p ≥ 0, m ≥ 0`. -/
theorem defer_partial_ge_base {p m : Amount}
    (hp : ale (Amount.ofInt 0) p) (hm : ale (Amount.ofInt 0) m) :
    ale p (deferredPartialPension p m) := by
  rw [deferredPartialPension_unfold]
  exact add_ge_left_of_nonneg (mul_nonneg (mul_nonneg (ale_zero_lit (by omega)) hp) hm)

/-- `OASP-7.1-2`: At 0 deferral months, deferred partial pension equals `partialPensionAtQual`. -/
theorem defer_partial_at_0_eq_base (p : Amount) :
    amountEq (deferredPartialPension p (d 0)) p = true :=
  defer_at_0_eq_base_core p

/-- `OASP-7.1-2`: At the 60-month cap, deferred partial pension equals `(34/25) * partialPensionAtQual`. -/
theorem defer_partial_at_60_eq_34_25 (p : Amount) :
    amountEq (deferredPartialPension p (d 60)) (amountMul ⟨34, 25⟩ p) = true :=
  defer_at_60_eq_34_25_core p

/-- `OASP-7.1-2`: Monotone non-decreasing in `deferralMonths` for `partialPensionAtQual ≥ 0`. -/
theorem defer_partial_mono_months {p : Amount} (hp : ale (Amount.ofInt 0) p) :
    Monotone (fun m => deferredPartialPension p m) := by
  intro m1 m2 _ _ hle
  dsimp only
  rw [deferredPartialPension_unfold, deferredPartialPension_unfold]
  exact add_mono_right (mul_mono_right (mul_nonneg (ale_zero_lit (by omega)) hp) hle)

/-- `OASP-7.1-2`: Monotone non-decreasing in `partialPensionAtQual` for `deferralMonths ≥ 0`. -/
theorem defer_partial_mono_base {m : Amount} (hm : ale (Amount.ofInt 0) m) (hmP : Pos m) :
    Monotone (fun p => deferredPartialPension p m) := by
  intro p1 p2 hp1P hp2P hle
  dsimp only
  rw [deferredPartialPension_unfold, deferredPartialPension_unfold]
  have h1 := mul_mono_left hm (mul_mono_right (r := (⟨6, 1000⟩ : Amount)) (ale_zero_lit (by omega)) hle)
  exact add_mono_both hp2P (pos_mul (pos_mul pos_6_1000 hp1P) hmP) hle h1

/-- `OASP-7.1-2`: For all `p ≥ 0` (`Pos p`) and `m ≤ 60`, deferred partial
    pension never exceeds `(34/25) * p` (`+36%`). -/
theorem defer_partial_le_36pct_cap {p m : Amount}
    (hpP : Pos p) (hp : ale (Amount.ofInt 0) p) (hmP : Pos m)
    (hm60 : ale m (Amount.ofInt 60)) :
    ale (deferredPartialPension p m) (amountMul ⟨34, 25⟩ p) := by
  have hmono : ale (deferredPartialPension p m) (deferredPartialPension p (Amount.ofInt 60)) :=
    defer_partial_mono_months hp m (Amount.ofInt 60) hmP (pos_ofInt 60) hm60
  have hcap := (ale_of_amountEq (defer_partial_at_60_eq_34_25 p)).1
  have hmidP : Pos (deferredPartialPension p (Amount.ofInt 60)) := by
    rw [deferredPartialPension_unfold]
    exact pos_add hpP (pos_mul (pos_mul pos_6_1000 hpP) (pos_ofInt 60))
  exact ale_trans hmidP hmono hcap

/-! ## 7. Greatest-of-three selection (`OASP-7.1-3`, s. 7.1(3)) -/

private theorem greatestPension_unfold (a b c : Amount) :
    greatestPension a b c = amountMax a (amountMax b c) := rfl

/-- `OASP-7.1-3`: Greatest-of-three dominates branch `(a)` (`deferredFull`). -/
theorem greatest_ge_deferredFull (a b c : Amount) :
    ale a (greatestPension a b c) := by
  rw [greatestPension_unfold]
  exact max_ge_left

/-- `OASP-7.1-3`: Greatest-of-three dominates branch `(b)` (`deferredPartial`). -/
theorem greatest_ge_deferredPartial {a b c : Amount} (hbP : Pos b) (hcP : Pos c) :
    ale b (greatestPension a b c) := by
  rw [greatestPension_unfold]
  exact ale_trans (pos_max hbP hcP) max_ge_left max_ge_right

/-- `OASP-7.1-3`: Greatest-of-three dominates branch `(c)` (`approvalPartial`). -/
theorem greatest_ge_approvalPartial {a b c : Amount} (hbP : Pos b) (hcP : Pos c) :
    ale c (greatestPension a b c) := by
  rw [greatestPension_unfold]
  exact ale_trans (pos_max hbP hcP) max_ge_right max_ge_right

/-- `M2-011` (`OASP-7.1-3`): Greatest-of-three is non-negative on non-negative inputs. -/
theorem greatest_nonneg {a b c : Amount}
    (ha : ale (Amount.ofInt 0) a) (hb : ale (Amount.ofInt 0) b) (hc : ale (Amount.ofInt 0) c) :
    ale (Amount.ofInt 0) (greatestPension a b c) := by
  rw [greatestPension_unfold]
  exact max_nonneg ha (max_nonneg hb hc)

/-- `M2-012` (`OASP-7.1-3`): Greatest-of-three is monotone in `deferredFull`. -/
theorem greatest_mono_deferredFull (b c : Amount) :
    Monotone (fun a => greatestPension a b c) := by
  intro a1 a2 _ ha2P hle
  dsimp only
  rw [greatestPension_unfold, greatestPension_unfold]
  exact max_mono_left ha2P hle

/-- `M2-013` (`OASP-7.1-3`): Greatest-of-three is monotone in `deferredPartial`. -/
theorem greatest_mono_deferredPartial {a c : Amount} (hcP : Pos c) :
    Monotone (fun b => greatestPension a b c) := by
  intro b1 b2 _ hb2P hle
  dsimp only
  rw [greatestPension_unfold, greatestPension_unfold]
  exact max_mono_right (pos_max hb2P hcP) (max_mono_left hb2P hle)

/-- `M2-014` (`OASP-7.1-3`): Greatest-of-three is monotone in `approvalPartial`. -/
theorem greatest_mono_approvalPartial {a b : Amount} (hbP : Pos b) :
    Monotone (fun c => greatestPension a b c) := by
  intro c1 c2 _ hc2P hle
  dsimp only
  rw [greatestPension_unfold, greatestPension_unfold]
  exact max_mono_right (pos_max hbP hc2P) (max_mono_right hc2P hle)

/-- `OASP-7.1-3`: For a partial-only applicant (`deferredFull = 0`) with
    non-negative `deferredPartial` and `approvalPartial`, `greatestPension`
    reduces exactly to `amountMax deferredPartial approvalPartial`. -/
theorem greatest_partial_only_eq_max {b c : Amount}
    (hb : ale (Amount.ofInt 0) b) (hc : ale (Amount.ofInt 0) c) :
    amountEq (greatestPension (d 0) b c) (amountMax b c) = true := by
  rw [greatestPension_unfold]
  have hnn : ale (Amount.ofInt 0) (amountMax b c) := max_nonneg hb hc
  rw [show d 0 = Amount.ofInt 0 from rfl, max_eq_right_of_le ((le_iff _ _).mpr hnn)]
  exact amountEq_of_le_ge (ale_refl _) (ale_refl _)

/-! ## 8. Age-75 `+10%` enhancement on deferred pensions (`OASP-7.1-5` & `OASP-7.1-6`) -/

private theorem age75DeferredFullPension_unfold (x : Amount) :
    age75DeferredFullPension x = amountAdd x (amountMul ⟨10, 100⟩ x) := rfl

private theorem age75DeferredPartialPension_unfold (x : Amount) :
    age75DeferredPartialPension x = amountAdd x (amountMul ⟨10, 100⟩ x) := rfl

/-- `OASP-7.1-5`: Age-75 enhancement on deferred full pension equals `(11/10) * deferredFull`. -/
theorem age75_defer_full_eq_11_10 (x : Amount) :
    amountEq (age75DeferredFullPension x) (amountMul ⟨11, 10⟩ x) = true :=
  add_ten_percent_eq_11_10 x

/-- `M2-015` (`OASP-7.1-5`): Non-negative for `deferredFull ≥ 0`. -/
theorem age75_defer_full_nonneg {x : Amount} (hx : ale (Amount.ofInt 0) x) :
    ale (Amount.ofInt 0) (age75DeferredFullPension x) := by
  rw [age75DeferredFullPension_unfold]
  exact add_nonneg hx (mul_nonneg (ale_zero_lit (by omega)) hx)

/-- `M2-016` (`OASP-7.1-5`): Monotone in `deferredFull`. -/
theorem age75_defer_full_monotone : Monotone age75DeferredFullPension :=
  add_ten_percent_mono

/-- `OASP-7.1-6`: Age-75 enhancement on deferred partial pension equals `(11/10) * deferredPartial`. -/
theorem age75_defer_partial_eq_11_10 (x : Amount) :
    amountEq (age75DeferredPartialPension x) (amountMul ⟨11, 10⟩ x) = true :=
  add_ten_percent_eq_11_10 x

/-- `M2-017` (`OASP-7.1-6`): Non-negative for `deferredPartial ≥ 0`. -/
theorem age75_defer_partial_nonneg {x : Amount} (hx : ale (Amount.ofInt 0) x) :
    ale (Amount.ofInt 0) (age75DeferredPartialPension x) := by
  rw [age75DeferredPartialPension_unfold]
  exact add_nonneg hx (mul_nonneg (ale_zero_lit (by omega)) hx)

/-- `M2-018` (`OASP-7.1-6`): Monotone in `deferredPartial`. -/
theorem age75_defer_partial_monotone : Monotone age75DeferredPartialPension :=
  add_ten_percent_mono

/-- Multiplicative compounding (`s. 7.1(1)` + `s. 7.1(5)`): at 60 deferral months
    and age 75+, the combined factor is exactly `1.36 × 1.10 = 1.496 = 187/125`. -/
theorem defer_60mo_age75_full_eq_1496 (base : Amount) :
    amountEq (age75DeferredFullPension (deferredFullPension base (d 60)))
      (amountMul ⟨187, 125⟩ base) = true :=
  defer_60mo_age75_eq_187_125_core base

/-- Multiplicative compounding (`s. 7.1(2)` + `s. 7.1(6)`): at 60 deferral months
    and age 75+, the deferred partial pension scales by `1.36 × 1.10 = 1.496 = 187/125`. -/
theorem defer_60mo_age75_partial_eq_1496 (p : Amount) :
    amountEq (age75DeferredPartialPension (deferredPartialPension p (d 60)))
      (amountMul ⟨187, 125⟩ p) = true :=
  defer_60mo_age75_eq_187_125_core p

/-- Multiplicative compounding strictly exceeds additive `+46%` (`146/100`)
    for every strictly positive base pension `base > 0` (`Pos base`). -/
theorem defer_60mo_age75_full_strictly_exceeds_additive {base : Amount}
    (hbP : Pos base) (hbpos : ¬ ale base (Amount.ofInt 0)) :
    ¬ ale (age75DeferredFullPension (deferredFullPension base (d 60)))
      (amountMul ⟨146, 100⟩ base) := by
  have hbn : 0 < base.num := num_pos_of_not_ale_zero hbpos
  have hbd : (0 : Int) < (base.den : Int) := Int.natCast_pos.mpr hbP
  have heq := (ale_of_amountEq (defer_60mo_age75_full_eq_1496 base)).2
  have hlhsP : Pos (age75DeferredFullPension (deferredFullPension base (d 60))) := by
    rw [age75DeferredFullPension_unfold, deferredFullPension_unfold]
    have hdP := pos_add hbP (pos_mul (pos_mul pos_6_1000 hbP) (pos_ofInt 60))
    exact pos_add hdP (pos_mul pos_10_100 hdP)
  have hc100 : ((100 : Nat) : Int) = 100 := rfl
  have hc125 : ((125 : Nat) : Int) = 125 := rfl
  intro hle
  have hcmp : ale (amountMul ⟨187, 125⟩ base) (amountMul ⟨146, 100⟩ base) :=
    ale_trans hlhsP heq hle
  have hcmp' : (amountMul ⟨187, 125⟩ base).num * ((amountMul ⟨146, 100⟩ base).den : Int)
      ≤ (amountMul ⟨146, 100⟩ base).num * ((amountMul ⟨187, 125⟩ base).den : Int) := hcmp
  simp only [amountMul, natCast_mul', hc100, hc125] at hcmp'
  have hpos : (0 : Int) < base.num * (base.den : Int) := Int.mul_pos hbn hbd
  have e1 : (187 : Int) * base.num * ((100 : Int) * (base.den : Int))
      = 18700 * (base.num * (base.den : Int)) := by
    have t : (187 : Int) * (100 : Int) = 18700 := by decide
    calc (187 : Int) * base.num * ((100 : Int) * (base.den : Int))
        = ((187 : Int) * (100 : Int)) * (base.num * (base.den : Int)) := by ac_rfl
      _ = 18700 * (base.num * (base.den : Int)) := by rw [t]
  have e2 : (146 : Int) * base.num * ((125 : Int) * (base.den : Int))
      = 18250 * (base.num * (base.den : Int)) := by
    have t : (146 : Int) * (125 : Int) = 18250 := by decide
    calc (146 : Int) * base.num * ((125 : Int) * (base.den : Int))
        = ((146 : Int) * (125 : Int)) * (base.num * (base.den : Int)) := by ac_rfl
      _ = 18250 * (base.num * (base.den : Int)) := by rw [t]
  omega

/-! ## 9. Variable-frame `UsesOnly` theorems (`M2-019`, all 10/10 formulas) -/

theorem usesOnly_OASP_3_3 :
    UsesOnly (ruleFormula rule_OASP_3_3) ["yearsResidedRounded", "fullMonthlyPension"] := by
  unfold UsesOnly; decide

theorem usesOnly_OASP_7_1 :
    UsesOnly (ruleFormula rule_OASP_7_1) [] := by
  unfold UsesOnly; decide

theorem usesOnly_OASP_7_2 :
    UsesOnly (ruleFormula rule_OASP_7_2) ["prevFullPension", "cpiRatio"] := by
  unfold UsesOnly; decide

theorem usesOnly_OASP_7_3 :
    UsesOnly (ruleFormula rule_OASP_7_3) ["indexedFullPension", "prevFullPension"] := by
  unfold UsesOnly; decide

theorem usesOnly_OASP_7_5 :
    UsesOnly (ruleFormula rule_OASP_7_5) ["fullPensionBase"] := by
  unfold UsesOnly; decide

theorem usesOnly_OASP_7_1_1 :
    UsesOnly (ruleFormula rule_OASP_7_1_1) ["fullPensionBase", "deferralMonths"] := by
  unfold UsesOnly; decide

theorem usesOnly_OASP_7_1_2 :
    UsesOnly (ruleFormula rule_OASP_7_1_2) ["partialPensionAtQual", "deferralMonths"] := by
  unfold UsesOnly; decide

theorem usesOnly_OASP_7_1_3 :
    UsesOnly (ruleFormula rule_OASP_7_1_3) ["deferredFull", "deferredPartial", "approvalPartial"] := by
  unfold UsesOnly; decide

theorem usesOnly_OASP_7_1_5 :
    UsesOnly (ruleFormula rule_OASP_7_1_5) ["deferredFull"] := by
  unfold UsesOnly; decide

theorem usesOnly_OASP_7_1_6 :
    UsesOnly (ruleFormula rule_OASP_7_1_6) ["deferredPartial"] := by
  unfold UsesOnly; decide

/-- `M2-019` NoNetting / disjoint variable-frame partition across the 4 formula groups:
    Group 1 (`OASP-3-3`), Group 2 (`OASP-7-2`, `OASP-7-3`), Group 3 (`OASP-7-5`,
    `OASP-7.1-1`, `OASP-7.1-2`), and Group 4 (`OASP-7.1-3`, `OASP-7.1-5`, `OASP-7.1-6`). -/
theorem m2_019_disjoint_variable_groups :
    let g1 := ["yearsResidedRounded", "fullMonthlyPension"]
    let g2 := ["cpiRatio", "indexedFullPension", "prevFullPension"]
    let g3 := ["deferralMonths", "fullPensionBase", "partialPensionAtQual"]
    let g4 := ["approvalPartial", "deferredFull", "deferredPartial"]
    (g1.all (fun v => !g2.contains v && !g3.contains v && !g4.contains v) &&
     g2.all (fun v => !g3.contains v && !g4.contains v) &&
     g3.all (fun v => !g4.contains v)) = true := by
  decide

/-! ## 10. Scope-limit witnesses (L1 and L2) -/

/-- Limit L1 witness: `OASP-7-2` encodes `prevFullPension * cpiRatio` directly with
    no unstated nil floor, so an unvalidated negative external `cpiRatio` yields a
    negative amount (while the Act's `s. 7(3)` ratchet separately floors decreases). -/
theorem cpiRatio_negative_input_witness :
    amountLe (indexedFullMonthlyPension (d 700) (d (-1))) (d 0) = true := by decide

/-- Limit L2 witness (partial pension): `OASP-3-3` encodes `(n/40) * P` without
    clamping `n` inside the `Expr`; the `< 40` year partial eligibility ceiling
    lives in `s. 3(2)` conditions rather than in `s. 3(3)`'s arithmetic tree. -/
theorem partial_above_40_unclamped_witness :
    amountLe (d 700) (partialMonthlyPension (d 41) (d 700)) = true ∧
    amountEq (partialMonthlyPension (d 41) (d 700)) ⟨1435, 2⟩ = true := by decide

/-- Limit L2 witness (voluntary deferral): `OASP-7.1-1` encodes `base + 0.6% * base * m`
    without clamping `m` inside the `Expr`; the age-70 / 60-month ceiling lives in
    `s. 7.1(4)(b)` conditions rather than inside `s. 7.1(1)`'s arithmetic tree. -/
theorem defer_above_60_unclamped_witness :
    amountEq (deferredFullPension (d 700) (d 61)) ⟨4781, 5⟩ = true := by decide

end CaLaw.Rules.OasPensionEligibilityAmountProperties
