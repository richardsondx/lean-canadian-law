/-
Copyright (c) 2026 Richardson D. License: Apache 2.0.
-/

import CaLaw.Rules.CapitalGainsDispositions
import CaLaw.Rules.Properties

/-!
# Properties of the special-dispositions slice

Claims about the formulas of
`CaLaw/Rules/CapitalGainsDispositions.lean` (Income Tax Act
ss. 38.1, 38.2, 39, 39.1, 40, 42, 43, 44, 44.1), proved over
the full range of inputs with the kernel. The claims are
about the encoded formulas, not legal conclusions. The slice
has its own copies of the small order lemmas it needs, since
the lemmas about amounts live in `CaLaw.Rules.Properties`
and a slice's properties file is the one place they are
stated per block.

Checked claims:

1. The s. 40(3) deemed gain on a negative adjusted cost base
   is never negative and never exceeds the s. 53(2) deduction
   total (neg_acb_gain_floor, neg_acb_gain_le_deductions).
2. The s. 40(3.11) partnership amount is never negative
   (partner_amount_floor).
3. The s. 40(3.12) deemed-loss cap never exceeds the elected
   amount or the adjusted cost base (partner_loss_cap_le_elected,
   partner_loss_cap_le_acb).
4. The s. 39(3) deemed gain and deemed loss on a debt
   obligation are never both positive
   (obligation_gain_loss_exclusive).
5. The s. 39(9) business investment loss deduction never
   exceeds the loss before the deduction or the net capital
   gains part (bil_deduction_le_before, bil_deduction_le_net).
6. The claim caps of ss. 39.1(2), 39.1(4), 40(14) and 40(16)
   are never negative (the four *_floor claims).
7. The s. 40(6.1) trust gain is never negative and never
   exceeds the sum of the two gains (trust_pr_gain_floor,
   trust_pr_gain_le_sum).
8. The s. 44(1)(e) replacement-property gain never exceeds
   the clause (A) amount, the gain measured against the old
   property (replacement_gain_le_clause_a).
9. The s. 44.1(2)(a) deemed gain is never negative and never
   exceeds the capital gain (deferred_gain_floor,
   deferred_gain_le_gain).
10. A product of nonnegative amounts is nonnegative, so the
    ratio-scaled amounts of ss. 38.1, 40(2)(e.2) and 43(2)
    stay nonnegative on nonnegative inputs
    (threshold_transfer_nonneg, settlement_loss_nonneg,
    land_part_acb_nonneg).

## Limits recorded

1. The ratios in ss. 38.1 (B), 40(2)(e.2) ((B - C)/B), 40(9)
   (B/C), 43(2) (B/C) and 44.1 (E/F and G/H) are supplied as
   single exact amounts: `Expr` has no division by a
   variable, so the slice cannot state that a ratio lies
   between nil and one, and cannot prove the s. 44.1
   permitted deferral never exceeds the capital gain in
   general. On a supplied ratio of at most one the deferral
   bound holds, but it is not proved here.
2. The s. 44(1)(f) deemed cost can go negative on the text as
   encoded (replacement_cost_can_be_negative): the
   provision's outer operation is a bare "minus" with no
   floor words, and the "amount, if any" of para. (f)
   attaches to clause (ii) only. The same no-floor reading
   applies to the s. 39.1(1) balance
   (ecgb_balance_can_be_negative).
-/

namespace CaLaw.Rules

open CaLaw.Rules.CapitalGainsDispositions

/-- A sum of nonnegative amounts is nonnegative. -/
theorem disp_add_nonneg {a b : Amount} (ha : ale (Amount.ofInt 0) a)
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

/-! ## 1. Negative adjusted cost base, s. 40(3) -/

/-- The s. 40(3) deemed gain is never negative: the floor is
    in the provision's own gating words. -/
theorem neg_acb_gain_floor (dd c a : Amount) :
    ale (Amount.ofInt 0) (negativeAcbGain dd c a) :=
  excess_nonneg

/-- The s. 40(3) deemed gain never exceeds the s. 53(2)
    deduction total, for nonnegative inputs. -/
theorem neg_acb_gain_le_deductions (dd c a : Amount)
    (hd : ale (Amount.ofInt 0) dd) (hc : ale (Amount.ofInt 0) c)
    (ha : ale (Amount.ofInt 0) a) :
    ale (negativeAcbGain dd c a) dd :=
  excess_le_left hd (disp_add_nonneg hc ha)

/-! ## 2. Partnership amounts, ss. 40(3.11) and (3.12) -/

/-- The s. 40(3.11) amount is never negative (s. 257). -/
theorem partner_amount_floor (dd p5 c a p3 : Amount) :
    ale (Amount.ofInt 0) (partnerAmount311 dd p5 c a p3) :=
  excess_nonneg

/-- The s. 40(3.12) deemed-loss cap never exceeds the amount
    the taxpayer elects. -/
theorem partner_loss_cap_le_elected (e g l acb : Amount) :
    ale (partnerLossCap312 e g l acb) e :=
  min_le_left

/-- The s. 40(3.12) deemed-loss cap never exceeds the
    adjusted cost base. -/
theorem partner_loss_cap_le_acb (e g l acb : Amount)
    (hg : Pos g) (hl : Pos l) (ha : Pos acb) :
    ale (partnerLossCap312 e g l acb) acb :=
  ale_trans (pos_min (pos_excess hg hl) ha) min_le_right min_le_right

/-! ## 3. Debt obligations, s. 39(3) -/

/-- The amount issued is at most the greater of the principal
    amount and the amount issued. -/
theorem issued_le_greater (principal issued : Amount) :
    ale issued (amountMax principal issued) := by
  by_cases h1 : amountLe principal issued = true
  · rw [amountMax, if_pos h1]
    exact ale_refl issued
  · rw [amountMax, if_neg h1]
    have hna : ¬ ale principal issued := fun hh => h1 ((le_iff _ _).mpr hh)
    unfold ale at hna ⊢
    omega

/-- The s. 39(3) deemed gain and deemed loss are never both
    positive: at every input, one of them is nil. -/
theorem obligation_gain_loss_exclusive (issued purchase principal : Amount)
    (hpur : Pos purchase) (hi : Pos issued) :
    ale (obligationGain issued purchase) (Amount.ofInt 0) ∨
      ale (obligationLoss purchase principal issued) (Amount.ofInt 0) := by
  by_cases h : ale issued purchase
  · exact Or.inl (ale_of_amountEq (excess_eq_zero h)).1
  · have hpi : ale purchase issued := by
      unfold ale at h ⊢
      omega
    have hle : ale (obligationLoss purchase principal issued)
        (amountExcess purchase issued) :=
      excess_anti_right hpur hi (issued_le_greater principal issued)
    have hzero : ale (amountExcess purchase issued) (Amount.ofInt 0) :=
      (ale_of_amountEq (excess_eq_zero hpi)).1
    exact Or.inr (ale_trans (pos_excess hpur hi) hle hzero)

/-! ## 4. Business investment loss, s. 39(9) -/

/-- The s. 39(9) deduction never exceeds the business
    investment loss before the deduction. -/
theorem bil_deduction_le_before (before gross prior : Amount) :
    ale (bilDeduction before gross prior) before :=
  min_le_left

/-- The s. 39(9) deduction never exceeds the excess of the
    gross credits over the prior deductions. -/
theorem bil_deduction_le_net (before gross prior : Amount) :
    ale (bilDeduction before gross prior)
      (amountExcess gross prior) :=
  min_le_right

/-! ## 5. Claim caps -/

/-- The s. 39.1(2) reduction cap is never negative. -/
theorem reduction_cap_392_floor (ecgb b c : Amount) :
    ale (Amount.ofInt 0) (reductionCap392 ecgb b c) :=
  excess_nonneg

/-- The s. 39.1(4) reduction cap is never negative. -/
theorem reduction_cap_394_floor (ecgb prior : Amount) :
    ale (Amount.ofInt 0) (reductionCap394 ecgb prior) :=
  excess_nonneg

/-- The s. 40(14) reduction cap is never negative. -/
theorem reduction_cap_4014_floor (q prior : Amount) :
    ale (Amount.ofInt 0) (reductionCap4014 q prior) :=
  excess_nonneg

/-- The s. 40(16) reduction cap is never negative. -/
theorem reduction_cap_4016_floor (balance total : Amount) :
    ale (Amount.ofInt 0) (reductionCap4016 balance total) :=
  excess_nonneg

/-! ## 6. Trust principal residence gain, s. 40(6.1) -/

/-- The s. 40(6.1) gain is never negative: "the amount, if
    any, of the total". -/
theorem trust_pr_gain_floor (a b c : Amount) :
    ale (Amount.ofInt 0) (trustPrGain61 a b c) :=
  excess_nonneg

/-- The s. 40(6.1) gain never exceeds the sum of the two
    gains, for nonnegative inputs. -/
theorem trust_pr_gain_le_sum (a b c : Amount)
    (ha : ale (Amount.ofInt 0) a) (hb : ale (Amount.ofInt 0) b)
    (hc : ale (Amount.ofInt 0) c) :
    ale (trustPrGain61 a b c) (amountAdd a b) :=
  excess_le_left (disp_add_nonneg ha hb) hc

/-! ## 7. Replacement property, s. 44(1) -/

/-- The s. 44(1)(e) gain never exceeds the clause (A) amount,
    for nonnegative proceeds inputs and reserve. -/
theorem replacement_gain_le_clause_a (p ao rt r : Amount)
    (hp : Pos p) (hao : Pos ao) (hrt : Pos rt)
    (hr : ale (Amount.ofInt 0) r) :
    ale (replacementGain p ao rt r) (amountExcess p ao) := by
  have h1 : ale (replacementGain p ao rt r)
      (amountMin (amountExcess p ao) (amountExcess p rt)) :=
    excess_le_left (min_nonneg excess_nonneg excess_nonneg) hr
  have h2 : ale (amountMin (amountExcess p ao) (amountExcess p rt))
      (amountExcess p ao) :=
    min_le_left
  exact ale_trans (pos_min (pos_excess hp hao) (pos_excess hp hrt)) h1 h2

/-! ## 8. Eligible small business corporation shares, s. 44.1 -/

/-- The s. 44.1(2)(a) deemed gain is never negative. -/
theorem deferred_gain_floor (g pd : Amount) :
    ale (Amount.ofInt 0) (deferredGain g pd) :=
  excess_nonneg

/-- The s. 44.1(2)(a) deemed gain never exceeds the capital
    gain, for a nonnegative capital gain and deferral. -/
theorem deferred_gain_le_gain (g pd : Amount)
    (hg : ale (Amount.ofInt 0) g) (hpd : ale (Amount.ofInt 0) pd) :
    ale (deferredGain g pd) g :=
  excess_le_left hg hpd

/-! ## 9. Ratio-scaled amounts -/

/-- The s. 38.1 amount is nonnegative on nonnegative inputs. -/
theorem threshold_transfer_nonneg (a b : Amount)
    (ha : ale (Amount.ofInt 0) a) (hb : ale (Amount.ofInt 0) b) :
    ale (Amount.ofInt 0) (thresholdTransfer a b) :=
  mul_nonneg ha hb

/-- The s. 40(2)(e.2) settlement loss is nonnegative on
    nonnegative inputs. -/
theorem settlement_loss_nonneg (base ratio : Amount)
    (hb : ale (Amount.ofInt 0) base) (hr : ale (Amount.ofInt 0) ratio) :
    ale (Amount.ofInt 0) (settlementLoss base ratio) :=
  mul_nonneg hb hr

/-- The s. 43(2) part-disposition cost is nonnegative on
    nonnegative inputs. -/
theorem land_part_acb_nonneg (acb ratio : Amount)
    (ha : ale (Amount.ofInt 0) acb) (hr : ale (Amount.ofInt 0) ratio) :
    ale (Amount.ofInt 0) (landPartAcb acb ratio) :=
  mul_nonneg ha hr

/-! ## 10. No-floor findings -/

/-- The s. 39.1(1) exempt capital gains balance can be
    negative on the text as encoded: the subtractions are
    bare, with no floor words. -/
theorem ecgb_balance_can_be_negative :
    amountEq (ecgbBalance (d 0) (d 1) (d 0) (d 0))
      (Amount.ofInt (-1)) = true := by decide

/-- The s. 44(1)(f) deemed cost can be negative on the text
    as encoded: where the replacement property costs less
    than the excess of clause (a) over clause (b), the bare
    outer "minus" gives a negative amount. -/
theorem replacement_cost_can_be_negative :
    amountEq (replacementCostDeemed (d 100) (d 300) (d 0))
      (Amount.ofInt (-200)) = true := by decide

end CaLaw.Rules
