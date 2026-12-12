import CaLaw.Rules.BiaProposals
import CaLaw.Rules.Properties

/-!
# CaLaw.Rules.BiaProposalsProperties: the proposal amounts, proved
over the full input range

Combination properties for the bia-proposals slice (BIA Part III),
stated on the slice's own evaluation functions and proved for every
input, using the property layer in CaLaw.Rules.Properties.

The claims the encoding makes:

1. A secured creditor's vote under s. 50.1(2) never exceeds its
   claim, nor the proposed assessed value of its security
   (secured_vote_le_claim, secured_vote_le_assessed).
2. The lessor's claim under s. 65.2(4)(b) never exceeds three
   years' rent, nor the first year's rent plus fifteen per cent of
   the rest (lessor_le_three_years, lessor_le_first_year_measure);
   more rent for the rest of the term never lowers it once the
   cap is positive (lessor_mono_three_years).
3. The reduced lessor claim under s. 65.22 and the revived claim
   under s. 66.32(2) are never negative, never exceed the claim
   they start from on nonnegative inputs, and more compensation or
   dividends never raise them (reduced_nonneg, reduced_le_claim,
   reduced_anti_paid, revived_nonneg, revived_le_claim,
   revived_anti_dividends).
4. The two-thirds threshold of s. 54(2)(d) and of s. 62(2)(b) carry
   the same formula (thresholds_same_formula); the threshold, the
   s. 59(3) security floor, the s. 66.15(2)(b) meeting threshold and
   the s. 66.31(1)(a) default are never negative on a nonnegative
   input, and grow with it (accept_nonneg, accept_mono,
   security_nonneg, meeting_nonneg, default_nonneg, default_mono).

Limits recorded: the s. 50.1(3) unsecured vote and the s. 66.11
counted debts are bare differences (the text has no floor words);
their sign rests on facts the rule's conditions carry (the assessed
value is below the claim; debts secured by the residence are part
of the aggregate debts). The s. 60(1.3) and (1.5) payments are plain
sums. No property is claimed for them beyond the sampled theorems
in the slice.
-/

namespace CaLaw.Rules

open CaLaw.Rules.BiaProposals

/-! ## The encoded formulas, as amount algebra -/

theorem secured_vote_eq (c a : Amount) :
    securedVote c a = amountMin c a := rfl

theorem lessor_eq (f r t : Amount) :
    lessorClaim f r t = amountMin (amountAdd f (amountMul ⟨15, 100⟩ r)) t := rfl

theorem reduced_eq (c p : Amount) :
    reducedLessorClaim c p = amountExcess c p := rfl

theorem revived_eq (c d : Amount) :
    revivedClaim c d = amountExcess c d := rfl

theorem accept_eq (v : Amount) :
    acceptThreshold v = amountMul ⟨2, 3⟩ v := rfl

theorem security_eq (u : Amount) :
    securityFloor u = amountMul ⟨1, 2⟩ u := rfl

theorem meeting_eq (p : Amount) :
    meetingThreshold p = amountMul ⟨25, 100⟩ p := rfl

theorem default_eq (p : Amount) :
    annulmentDefault p = amountMul ⟨3, 1⟩ p := rfl

theorem thresholds_same_formula :
    rule_BIA_54_2_d.formula = rule_BIA_62_2.formula := rfl

/-! ## Caps -/

theorem secured_vote_le_claim (c a : Amount) :
    ale (securedVote c a) c := by
  rw [secured_vote_eq]; exact min_le_left

theorem secured_vote_le_assessed (c a : Amount) :
    ale (securedVote c a) a := by
  rw [secured_vote_eq]; exact min_le_right

theorem lessor_le_three_years (f r t : Amount) :
    ale (lessorClaim f r t) t := by
  rw [lessor_eq]; exact min_le_right

theorem lessor_le_first_year_measure (f r t : Amount) :
    ale (lessorClaim f r t) (amountAdd f (amountMul ⟨15, 100⟩ r)) := by
  rw [lessor_eq]; exact min_le_left

theorem lessor_mono_three_years {f r t1 t2 : Amount} (ht1 : Pos t1)
    (h : ale t1 t2) :
    ale (lessorClaim f r t1) (lessorClaim f r t2) := by
  rw [lessor_eq, lessor_eq]; exact min_mono_right ht1 h

/-! ## Floors and reductions -/

theorem reduced_nonneg (c p : Amount) :
    ale (Amount.ofInt 0) (reducedLessorClaim c p) := by
  rw [reduced_eq]; exact excess_nonneg

theorem reduced_le_claim {c p : Amount} (hc : ale (Amount.ofInt 0) c)
    (hp : ale (Amount.ofInt 0) p) :
    ale (reducedLessorClaim c p) c := by
  rw [reduced_eq]; exact excess_le_left hc hp

theorem reduced_anti_paid {c p1 p2 : Amount} (hc : Pos c) (hp1 : Pos p1)
    (h : ale p1 p2) :
    ale (reducedLessorClaim c p2) (reducedLessorClaim c p1) := by
  rw [reduced_eq, reduced_eq]; exact excess_anti_right hc hp1 h

theorem revived_nonneg (c d : Amount) :
    ale (Amount.ofInt 0) (revivedClaim c d) := by
  rw [revived_eq]; exact excess_nonneg

theorem revived_le_claim {c d : Amount} (hc : ale (Amount.ofInt 0) c)
    (hd : ale (Amount.ofInt 0) d) :
    ale (revivedClaim c d) c := by
  rw [revived_eq]; exact excess_le_left hc hd

theorem revived_anti_dividends {c d1 d2 : Amount} (hc : Pos c) (hd1 : Pos d1)
    (h : ale d1 d2) :
    ale (revivedClaim c d2) (revivedClaim c d1) := by
  rw [revived_eq, revived_eq]; exact excess_anti_right hc hd1 h

/-! ## Thresholds -/

theorem accept_nonneg {v : Amount} (hv : ale (Amount.ofInt 0) v) :
    ale (Amount.ofInt 0) (acceptThreshold v) := by
  rw [accept_eq]; exact mul_nonneg (by unfold ale Amount.ofInt; decide) hv

theorem accept_mono {v1 v2 : Amount} (h : ale v1 v2) :
    ale (acceptThreshold v1) (acceptThreshold v2) := by
  rw [accept_eq, accept_eq]; exact mul_mono_right (by unfold ale Amount.ofInt; decide) h

theorem security_nonneg {u : Amount} (hu : ale (Amount.ofInt 0) u) :
    ale (Amount.ofInt 0) (securityFloor u) := by
  rw [security_eq]; exact mul_nonneg (by unfold ale Amount.ofInt; decide) hu

theorem meeting_nonneg {p : Amount} (hp : ale (Amount.ofInt 0) p) :
    ale (Amount.ofInt 0) (meetingThreshold p) := by
  rw [meeting_eq]; exact mul_nonneg (by unfold ale Amount.ofInt; decide) hp

theorem default_nonneg {p : Amount} (hp : ale (Amount.ofInt 0) p) :
    ale (Amount.ofInt 0) (annulmentDefault p) := by
  rw [default_eq]; exact mul_nonneg (by unfold ale Amount.ofInt; decide) hp

theorem default_mono {p1 p2 : Amount} (h : ale p1 p2) :
    ale (annulmentDefault p1) (annulmentDefault p2) := by
  rw [default_eq, default_eq]; exact mul_mono_right (by unfold ale Amount.ofInt; decide) h

end CaLaw.Rules
