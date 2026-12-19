import CaLaw.Semantics.Adapters

/-! Typed entry points for Semantica v2. Each heterogeneous input is a single
record so Lean can check the entire application. The evaluation side calls
the existing evaluator. The opposite side uses its independent reference.
The original correspondence proofs remain available at their full scope. -/

namespace CaLaw.Semantics.Bindings
open CaLaw.Rules CaLaw.Rules.CanadaWorkersBenefit

abbrev ExactAmount := {a : Amount // 0 < a.den}

def ledgerValid (r : RemainingAdvances) : Prop :=
  0 < r.current.den ∧ ∀ a ∈ r.later, 0 < a.den

def totalsValid (t : CwbIncomeTotals) : Prop :=
  0 < t.workingIncome.den ∧ 0 < t.adjustedNetIncome.den

def findingsResult (f : CausalFindings) :=
  evalRuleHomicideCond HomicideCausation.rule_CC_222_1 (caseFromFindings f)

theorem findingsResult_iff (f : CausalFindings) :
    causalReference f ↔ findingsResult f = true := findings_iff f

def outcomeMatches (q : SectionCase × Outcome) := sectionOutcome q.1 = q.2

theorem outcomeMatches_iff (q : SectionCase × Outcome) :
    outcomeReference q.1 = q.2 ↔ outcomeMatches q := outcome_iff q

def changesMatch (q : SectionCase × (Bool × Bool)) := changedFindings q.1 = q.2

theorem changesMatch_iff (q : SectionCase × (Bool × Bool)) :
    changedReference q.1 = q.2 ↔ changesMatch q := changed_iff q

namespace Single

structure Input where
  wi : ExactAmount
  ani : ExactAmount

def evaluate (x : Input) :=
  benefit2Single x.wi.val x.ani.val

def reference (x : Input) :=
  cwbSingleReference x.wi.val x.ani.val

theorem correct (x : Input) : evaluate x = reference x := benefit2Single_eq_reference x.wi.val x.ani.val

end Single

namespace Floor

structure Input where
  indexed : ExactAmount
  previous : ExactAmount

def evaluate (x : Input) :=
  OasPensionEligibilityAmount.fullPensionRatchet x.indexed.val x.previous.val

def reference (x : Input) :=
  oasFloorReference x.indexed.val x.previous.val

theorem correct (x : Input) : evaluate x = reference x := fullPensionRatchet_eq_reference x.indexed.val x.previous.val

end Floor

namespace Family

structure Input where
  wi : ExactAmount
  wiS : ExactAmount
  ani : ExactAmount
  aniS : ExactAmount

def evaluate (x : Input) :=
  benefit2Family x.wi.val x.wiS.val x.ani.val x.aniS.val

def reference (x : Input) :=
  cwbFamilyReference x.wi.val x.wiS.val x.ani.val x.aniS.val

theorem correct (x : Input) : evaluate x = reference x := benefit2Family_eq_reference x.wi.val x.wiS.val x.ani.val x.aniS.val

end Family

namespace Pension

structure Input where
  previous : ExactAmount
  ratio : ExactAmount

def evaluate (x : Input) :=
  pensionStages x.previous.val x.ratio.val

def reference (x : Input) :=
  pensionReference x.previous.val x.ratio.val

theorem correct (x : Input) : evaluate x = reference x := pensionStages_eq_reference x.previous.val x.ratio.val

end Pension

namespace PartialPension

structure Input where
  years : Nat
  full : ExactAmount

def evaluate (x : Input) :=
  OasPensionEligibilityAmount.partialMonthlyPension (Amount.ofInt x.years) x.full.val

def reference (x : Input) :=
  partialPensionReference x.years x.full.val

theorem correct (x : Input) : evaluate x = reference x := partialMonthlyPension_eq_reference x.years x.full.val

end PartialPension

abbrev NonNegAmount := {a : Amount // 0 < a.den ∧ 0 ≤ a.num}

namespace BasicAmount

structure Input where
  quarterStart : Nat

def evaluate (x : Input) :=
  (OasPensionEligibilityAmount.basicFullPension1985,
   evalRuleOasPensionCond OasPensionEligibilityAmount.rule_OASP_7_1
     { paymentQuarterStartYyyymmdd := x.quarterStart })

def reference (x : Input) :=
  (OasAmounts.basicAmountReference, decide (x.quarterStart = 19850101))

theorem correct (x : Input) : evaluate x = reference x :=
  Prod.ext OasAmounts.basicFullPension1985_eq_reference
    (OasAmounts.basicAmountApplies_eq x.quarterStart)

end BasicAmount

namespace Age75Full

structure Input where
  base : ExactAmount
  timing : OasAmounts.Age75Timing

def evaluate (x : Input) :=
  (OasPensionEligibilityAmount.age75FullPension x.base.val,
   evalRuleOasPensionCond OasPensionEligibilityAmount.rule_OASP_7_5
     (OasAmounts.age75Case x.timing .fullPensionBaseCalculatedUnderS7_1To4))

def reference (x : Input) :=
  (OasAmounts.increaseByTenPercent x.base.val,
   OasAmounts.age75PeriodReference x.timing)

theorem correct (x : Input) : evaluate x = reference x :=
  Prod.ext (OasAmounts.age75FullPension_eq_reference x.base.val) (OasAmounts.age75_full_applies x.timing)

end Age75Full

namespace DeferredFull

structure Input where
  base : ExactAmount
  months : Nat

def evaluate (x : Input) :=
  OasPensionEligibilityAmount.deferredFullPension x.base.val (Amount.ofInt x.months)

def reference (x : Input) :=
  OasAmounts.deferralReference x.base.val x.months

theorem correct (x : Input) : evaluate x = reference x :=
  OasAmounts.deferredFullPension_eq_reference x.base.val x.months

end DeferredFull

namespace DeferredPartial

structure Input where
  partialAtQualification : ExactAmount
  months : Nat

def evaluate (x : Input) :=
  OasPensionEligibilityAmount.deferredPartialPension x.partialAtQualification.val
    (Amount.ofInt x.months)

def reference (x : Input) :=
  OasAmounts.deferralReference x.partialAtQualification.val x.months

theorem correct (x : Input) : evaluate x = reference x :=
  OasAmounts.deferredPartialPension_eq_reference x.partialAtQualification.val x.months

end DeferredPartial

namespace Greatest

structure Input where
  deferredFull : Option NonNegAmount
  deferredPartial : NonNegAmount
  approvalPartial : NonNegAmount
  decidesOtherwise : Bool

def evaluate (x : Input) :=
  (OasAmounts.greatestEvaluated (x.deferredFull.map (·.val)) x.deferredPartial.val
     x.approvalPartial.val,
   evalRuleOasPensionCond OasPensionEligibilityAmount.rule_OASP_7_1_3
     (OasAmounts.greatestCase x.decidesOtherwise))

def reference (x : Input) :=
  (OasAmounts.greatestReference (x.deferredFull.map (·.val)) x.deferredPartial.val
     x.approvalPartial.val,
   !x.decidesOtherwise)

theorem correct (x : Input) : evaluate x = reference x :=
  Prod.ext
    (OasAmounts.greatestEvaluated_eq_reference _ _ _ x.deferredPartial.property.2
      x.approvalPartial.property.2)
    (OasAmounts.greatest_applies x.decidesOtherwise)

end Greatest

namespace Age75DeferredFull

structure Input where
  deferredFull : ExactAmount
  timing : OasAmounts.Age75Timing

def evaluate (x : Input) :=
  (OasPensionEligibilityAmount.age75DeferredFullPension x.deferredFull.val,
   evalRuleOasPensionCond OasPensionEligibilityAmount.rule_OASP_7_1_5
     (OasAmounts.age75Case x.timing .deferredFullUnderS7_1_1))

def reference (x : Input) :=
  (OasAmounts.increaseByTenPercent x.deferredFull.val,
   OasAmounts.age75PeriodReference x.timing)

theorem correct (x : Input) : evaluate x = reference x :=
  Prod.ext (OasAmounts.age75DeferredFullPension_eq_reference x.deferredFull.val) (OasAmounts.age75_deferredFull_applies x.timing)

end Age75DeferredFull

namespace Age75DeferredPartial

structure Input where
  deferredPartial : ExactAmount
  timing : OasAmounts.Age75Timing

def evaluate (x : Input) :=
  (OasPensionEligibilityAmount.age75DeferredPartialPension x.deferredPartial.val,
   evalRuleOasPensionCond OasPensionEligibilityAmount.rule_OASP_7_1_6
     (OasAmounts.age75Case x.timing .deferredPartialUnderS7_1_2))

def reference (x : Input) :=
  (OasAmounts.increaseByTenPercent x.deferredPartial.val,
   OasAmounts.age75PeriodReference x.timing)

theorem correct (x : Input) : evaluate x = reference x :=
  Prod.ext (OasAmounts.age75DeferredPartialPension_eq_reference x.deferredPartial.val) (OasAmounts.age75_deferredPartial_applies x.timing)

end Age75DeferredPartial

namespace SingleSupplement

structure Input where
  wi : ExactAmount
  ani : ExactAmount
  t : Taxpayer

def evaluate (x : Input) :=
  (supp3Single x.wi.val x.ani.val,
   condHolds rule_CWB_122_7_3a x.t)

def reference (x : Input) :=
  (cwbSuppSingleReference x.wi.val x.ani.val,
   (cwbEligibleReference x.t && (x.t.filesReturn && (x.t.mayDeductDisabilityAmount && (!x.t.hasEligibleSpouse && !x.t.hasEligibleDependant)))))

theorem correct (x : Input) : evaluate x = reference x := by
  obtain ⟨amount, guard⟩ := supp3Single_branch_and_amount x.wi.val x.ani.val x.t
  exact Prod.ext amount guard

end SingleSupplement

namespace FamilySupplement

structure Input where
  wi : ExactAmount
  wiS : ExactAmount
  ani : ExactAmount
  aniS : ExactAmount
  t : Taxpayer

def evaluate (x : Input) :=
  (supp3Family x.wi.val x.wiS.val x.ani.val x.aniS.val,
   condHolds rule_CWB_122_7_3b x.t)

def reference (x : Input) :=
  (cwbSuppFamilyReference x.wi.val x.ani.val x.aniS.val,
   (cwbEligibleReference x.t && (x.t.filesReturn && (x.t.mayDeductDisabilityAmount && ((x.t.hasEligibleSpouse && !x.t.spouseMayDeductDisabilityAmount) || x.t.hasEligibleDependant)))))

theorem correct (x : Input) : evaluate x = reference x := by
  obtain ⟨amount, guard⟩ := supp3Family_branch_and_amount x.wi.val x.wiS.val x.ani.val x.aniS.val x.t
  exact Prod.ext amount guard

end FamilySupplement

namespace SpouseSupplement

structure Input where
  wi : ExactAmount
  wiS : ExactAmount
  ani : ExactAmount
  aniS : ExactAmount
  t : Taxpayer

def evaluate (x : Input) :=
  (supp3SpouseDTC x.wi.val x.wiS.val x.ani.val x.aniS.val,
   condHolds rule_CWB_122_7_3c x.t)

def reference (x : Input) :=
  (cwbSuppSpouseReference x.wi.val x.ani.val x.aniS.val,
   (cwbEligibleReference x.t && (x.t.filesReturn && (x.t.mayDeductDisabilityAmount && (x.t.hasEligibleSpouse && x.t.spouseMayDeductDisabilityAmount)))))

theorem correct (x : Input) : evaluate x = reference x := by
  obtain ⟨amount, guard⟩ := supp3SpouseDTC_branch_and_amount x.wi.val x.wiS.val x.ani.val x.aniS.val x.t
  exact Prod.ext amount guard

end SpouseSupplement

namespace ClaimantIncome

structure Input where
  ani : ExactAmount
  wi : ExactAmount

def evaluate (x : Input) :=
  deemedAniClaimant x.ani.val x.wi.val

def reference (x : Input) :=
  cwbSecondaryEarnerReference x.ani.val x.wi.val

theorem correct (x : Input) : evaluate x = reference x := deemedAniClaimant_eq_reference x.ani.val x.wi.val

end ClaimantIncome

namespace SpouseIncome

structure Input where
  aniS : ExactAmount
  wiS : ExactAmount

def evaluate (x : Input) :=
  deemedAniSpouse x.aniS.val x.wiS.val

def reference (x : Input) :=
  cwbSecondaryEarnerReference x.aniS.val x.wiS.val

theorem correct (x : Input) : evaluate x = reference x := deemedAniSpouse_eq_reference x.aniS.val x.wiS.val

end SpouseIncome

namespace Monthly

structure Input where
  prev : ExactAmount

def evaluate (x : Input) :=
  advanceMonthly x.prev.val

def reference (x : Input) :=
  cwbAdvanceReference x.prev.val

theorem correct (x : Input) : evaluate x = reference x := advanceMonthly_eq_reference x.prev.val

end Monthly

namespace Small

structure Input where
  current : ExactAmount
  laterExpectedSmall : Bool

def evaluate (x : Input) :=
  smallAdvanceApplies x.current.val x.laterExpectedSmall

def reference (x : Input) :=
  CwbAdvances.smallAdvanceAppliesReference x.current.val x.laterExpectedSmall

theorem correct (x : Input) : evaluate x = reference x := CwbAdvances.smallAdvance_eq x.current.val x.laterExpectedSmall

end Small

namespace Consolidation

structure Input where
  remaining : RemainingAdvances
  ledger : ledgerValid remaining

def evaluate (x : Input) :=
  consolidatedAdvance x.remaining

def reference (x : Input) :=
  CwbAdvances.consolidatedAdvanceReference x.remaining

theorem correct (x : Input) : evaluate x = reference x := CwbAdvances.consolidatedAdvance_eq x.remaining

end Consolidation

namespace Payment

structure Input where
  applies : Bool
  remaining : RemainingAdvances
  ledger : ledgerValid remaining

def evaluate (x : Input) :=
  applyAdvanceConsolidation x.applies x.remaining

def reference (x : Input) :=
  CwbAdvances.applyAdvanceConsolidationReference x.applies x.remaining

theorem correct (x : Input) : evaluate x = reference x := CwbAdvances.advancePaymentView_eq x.applies x.remaining

end Payment

namespace Notice

structure Input where
  individualWouldReceive : Bool
  partnerWouldReceive : Bool
  event : AdvanceNoticeEvent
  month : AdvanceMonth

def evaluate (x : Input) :=
  advanceNotice x.individualWouldReceive x.partnerWouldReceive x.event x.month

def reference (x : Input) :=
  CwbAdvances.noticeReference x.individualWouldReceive x.partnerWouldReceive x.event x.month

theorem correct (x : Input) : evaluate x = reference x := CwbAdvances.advanceNotice_eq x.individualWouldReceive x.partnerWouldReceive x.event x.month

end Notice

namespace Recompute

structure Input where
  hadEligibleSpouse : Bool
  spouseDisqualified : Bool
  priorTotal : Bool → ExactAmount

def evaluate (x : Input) :=
  advanceWithSpouseRule x.hadEligibleSpouse x.spouseDisqualified (fun flag => (x.priorTotal flag).val)

def reference (x : Input) :=
  CwbAdvances.advanceWithSpouseRuleReference x.hadEligibleSpouse x.spouseDisqualified (fun flag => (x.priorTotal flag).val)

theorem correct (x : Input) : evaluate x = reference x := CwbAdvances.advanceWithSpouseRule_eq x.hadEligibleSpouse x.spouseDisqualified (fun flag => (x.priorTotal flag).val)

end Recompute

namespace BaseAgreement

structure Input where
  pair : Option (Nat × Nat)
  choice : Nat
  designation : Option Nat
  distinct : ∀ p ∈ pair, p.1 ≠ p.2

def evaluate (x : Input) :=
  baseBenefitClaimant x.pair (some x.choice) x.designation

def reference (x : Input) :=
  CwbCoordination.baseAgreementReference x.pair x.choice

theorem correct (x : Input) : evaluate x = reference x := CwbCoordination.baseAgreement_eq x.pair x.choice x.designation

end BaseAgreement

namespace BaseDesignation

structure Input where
  pair : Option (Nat × Nat)
  designee : Option Nat
  distinct : ∀ p ∈ pair, p.1 ≠ p.2

def evaluate (x : Input) :=
  baseBenefitClaimant x.pair none x.designee

def reference (x : Input) :=
  CwbCoordination.baseDesignationReference x.pair x.designee

theorem correct (x : Input) : evaluate x = reference x := CwbCoordination.baseDesignation_eq x.pair x.designee

end BaseDesignation

namespace DependantAgreement

structure Input where
  candidates : List Nat
  choice : Nat
  designation : Option Nat

def evaluate (x : Input) :=
  dependantClaimant x.candidates (some x.choice) x.designation

def reference (x : Input) :=
  CwbCoordination.dependantAgreementReference x.candidates x.choice

theorem correct (x : Input) : evaluate x = reference x := CwbCoordination.dependantAgreement_eq x.candidates x.choice x.designation

end DependantAgreement

namespace DependantDesignation

structure Input where
  candidates : List Nat
  designee : Option Nat

def evaluate (x : Input) :=
  dependantClaimant x.candidates none x.designee

def reference (x : Input) :=
  CwbCoordination.dependantDesignationReference x.candidates x.designee

theorem correct (x : Input) : evaluate x = reference x := CwbCoordination.dependantDesignation_eq x.candidates x.designee

end DependantDesignation

namespace BankruptcyYear

structure Input where
  ordinary : TaxYear
  bankruptcy : Option Nat
  withinSubsection11 : Bool

def evaluate (x : Input) :=
  bankruptcyReferenceYear x.ordinary x.bankruptcy x.withinSubsection11

def reference (x : Input) :=
  CwbCoordination.bankruptcyYearReference x.ordinary x.bankruptcy x.withinSubsection11

theorem correct (x : Input) : evaluate x = reference x := CwbCoordination.bankruptcyYear_eq x.ordinary x.bankruptcy x.withinSubsection11

end BankruptcyYear

namespace BankruptcyTotals

structure Input where
  yearEnd : CwbIncomeTotals
  january : Option CwbIncomeTotals
  validEnd : totalsValid yearEnd
  validJanuary : ∀ t ∈ january, totalsValid t

def evaluate (x : Input) :=
  bankruptcyIncomeTotals x.yearEnd x.january

def reference (x : Input) :=
  CwbCoordination.bankruptcyIncomeReference x.yearEnd x.january

theorem correct (x : Input) : evaluate x = reference x := CwbCoordination.bankruptcyIncome_eq x.yearEnd x.january

end BankruptcyTotals

namespace Residence

structure Input where
  death : CwbDeathDate
  place : Option Nat

def evaluate (x : Input) :=
  deemedResidenceAfterDeath x.death x.place

def reference (x : Input) :=
  CwbFilingAndDeath.residenceReference x.death x.place

theorem correct (x : Input) : evaluate x = reference x := CwbFilingAndDeath.residence_eq x.death x.place

end Residence

namespace Age

structure Input where
  death : CwbDeathDate
  birthYear : Nat
  chronology : birthYear ≤ death.year

def evaluate (x : Input) :=
  deemedAgeAfterDeath x.death x.birthYear

def reference (x : Input) :=
  CwbFilingAndDeath.ageReference x.death x.birthYear

theorem correct (x : Input) : evaluate x = reference x := CwbFilingAndDeath.age_eq x.death x.birthYear

end Age

namespace Partner

structure Input where
  death : CwbDeathDate
  cohabitedBeforeDeath : Bool
  survivorHasOtherPartner : Bool

def evaluate (x : Input) :=
  deemedPartnerAfterDeath x.death x.cohabitedBeforeDeath x.survivorHasOtherPartner

def reference (x : Input) :=
  CwbFilingAndDeath.partnerReference x.death x.cohabitedBeforeDeath x.survivorHasOtherPartner

theorem correct (x : Input) : evaluate x = reference x := CwbFilingAndDeath.partner_eq x.death x.cohabitedBeforeDeath x.survivorHasOtherPartner

end Partner

namespace Filing

structure Input where
  death : CwbDeathDate
  filed : Bool

def evaluate (x : Input) :=
  representativeFilingAttributed x.death x.filed

def reference (x : Input) :=
  CwbFilingAndDeath.filingAttributionReference x.death x.filed

theorem correct (x : Input) : evaluate x = reference x := CwbFilingAndDeath.filingAttribution_eq x.death x.filed

end Filing

namespace ReturnKind

structure Input where
  kind : CwbReturnKind
  required : Bool
  wouldBeRequiredIfTaxPayable : Bool

def evaluate (x : Input) :=
  countsAsCwbReturn x.kind x.required x.wouldBeRequiredIfTaxPayable

def reference (x : Input) :=
  CwbFilingAndDeath.returnReference x.kind x.required x.wouldBeRequiredIfTaxPayable

theorem correct (x : Input) : evaluate x = reference x := CwbFilingAndDeath.return_eq x.kind x.required x.wouldBeRequiredIfTaxPayable

end ReturnKind

namespace Gst3Single

structure Input where
  inc : Amount
  adj : Amount

def evaluate (x : Input) :=
  GstHstCredit.branchPayment GstHstCredit.rule_ITA_122_5_3_single x.inc GstCredit.nothing GstCredit.nothing x.adj GstCredit.nothing

def reference (x : Input) :=
  GstCredit.quarterOfExcess GstCredit.law3 ⟨false, 0, false⟩ x.inc x.adj

theorem correct (x : Input) : evaluate x = reference x := GstCredit.single_3 x.inc GstCredit.nothing GstCredit.nothing x.adj GstCredit.nothing

end Gst3Single

namespace Gst3Couple

structure Input where
  dependants : Nat
  claimsDependantCredit : Bool
  inc : Amount
  adj : Amount

def evaluate (x : Input) :=
  GstHstCredit.branchPayment GstHstCredit.rule_ITA_122_5_3_couple x.inc (Amount.ofInt x.dependants) GstCredit.nothing x.adj GstCredit.nothing

def reference (x : Input) :=
  GstCredit.quarterOfExcess GstCredit.law3 ⟨true, x.dependants, x.claimsDependantCredit⟩ x.inc x.adj

theorem correct (x : Input) : evaluate x = reference x := GstCredit.couple_3 x.dependants x.claimsDependantCredit x.inc GstCredit.nothing x.adj GstCredit.nothing

end Gst3Couple

namespace Gst3Parent

structure Input where
  otherDependants : Nat
  claimsDependantCredit : Bool
  inc : Amount
  adj : Amount

def evaluate (x : Input) :=
  GstHstCredit.branchPayment GstHstCredit.rule_ITA_122_5_3_parent x.inc (Amount.ofInt (x.otherDependants + 1 : Nat)) (Amount.ofInt (if x.claimsDependantCredit then 1 else 0)) x.adj GstCredit.nothing

def reference (x : Input) :=
  GstCredit.quarterOfExcess GstCredit.law3 ⟨false, x.otherDependants + 1, x.claimsDependantCredit⟩ x.inc x.adj

theorem correct (x : Input) : evaluate x = reference x := GstCredit.parent_3 x.otherDependants x.claimsDependantCredit x.inc x.adj GstCredit.nothing

end Gst3Parent

namespace Gst3001Single

structure Input where
  inc : Amount
  adj : Amount
  prior : Amount

def evaluate (x : Input) :=
  GstHstCredit.branchPayment GstHstCredit.rule_ITA_122_5_3_001_single x.inc GstCredit.nothing GstCredit.nothing x.adj x.prior

def reference (x : Input) :=
  GstCredit.netOfPrior GstCredit.law3001 ⟨false, 0, false⟩ x.inc x.adj x.prior

theorem correct (x : Input) : evaluate x = reference x := GstCredit.single_3001 x.inc GstCredit.nothing GstCredit.nothing x.adj x.prior

end Gst3001Single

namespace Gst3001Couple

structure Input where
  dependants : Nat
  claimsDependantCredit : Bool
  inc : Amount
  adj : Amount
  prior : Amount

def evaluate (x : Input) :=
  GstHstCredit.branchPayment GstHstCredit.rule_ITA_122_5_3_001_couple x.inc (Amount.ofInt x.dependants) GstCredit.nothing x.adj x.prior

def reference (x : Input) :=
  GstCredit.netOfPrior GstCredit.law3001 ⟨true, x.dependants, x.claimsDependantCredit⟩ x.inc x.adj x.prior

theorem correct (x : Input) : evaluate x = reference x := GstCredit.couple_3001 x.dependants x.claimsDependantCredit x.inc GstCredit.nothing x.adj x.prior

end Gst3001Couple

namespace Gst3001Parent

structure Input where
  otherDependants : Nat
  claimsDependantCredit : Bool
  inc : Amount
  adj : Amount
  prior : Amount

def evaluate (x : Input) :=
  GstHstCredit.branchPayment GstHstCredit.rule_ITA_122_5_3_001_parent x.inc (Amount.ofInt (x.otherDependants + 1 : Nat)) (Amount.ofInt (if x.claimsDependantCredit then 1 else 0)) x.adj x.prior

def reference (x : Input) :=
  GstCredit.netOfPrior GstCredit.law3001 ⟨false, x.otherDependants + 1, x.claimsDependantCredit⟩ x.inc x.adj x.prior

theorem correct (x : Input) : evaluate x = reference x := GstCredit.parent_3001 x.otherDependants x.claimsDependantCredit x.inc x.adj x.prior

end Gst3001Parent

namespace Gst3002Single

structure Input where
  inc : Amount
  adj : Amount
  prior : Amount

def evaluate (x : Input) :=
  GstHstCredit.branchPayment GstHstCredit.rule_ITA_122_5_3_002_single x.inc GstCredit.nothing GstCredit.nothing x.adj x.prior

def reference (x : Input) :=
  GstCredit.quarterNetOfPrior GstCredit.law3002 ⟨false, 0, false⟩ x.inc x.adj x.prior

theorem correct (x : Input) : evaluate x = reference x := GstCredit.single_3002 x.inc GstCredit.nothing GstCredit.nothing x.adj x.prior

end Gst3002Single

namespace Gst3002Couple

structure Input where
  dependants : Nat
  claimsDependantCredit : Bool
  inc : Amount
  adj : Amount
  prior : Amount

def evaluate (x : Input) :=
  GstHstCredit.branchPayment GstHstCredit.rule_ITA_122_5_3_002_couple x.inc (Amount.ofInt x.dependants) GstCredit.nothing x.adj x.prior

def reference (x : Input) :=
  GstCredit.quarterNetOfPrior GstCredit.law3002 ⟨true, x.dependants, x.claimsDependantCredit⟩ x.inc x.adj x.prior

theorem correct (x : Input) : evaluate x = reference x := GstCredit.couple_3002 x.dependants x.claimsDependantCredit x.inc GstCredit.nothing x.adj x.prior

end Gst3002Couple

namespace Gst3002Parent

structure Input where
  otherDependants : Nat
  claimsDependantCredit : Bool
  inc : Amount
  adj : Amount
  prior : Amount

def evaluate (x : Input) :=
  GstHstCredit.branchPayment GstHstCredit.rule_ITA_122_5_3_002_parent x.inc (Amount.ofInt (x.otherDependants + 1 : Nat)) (Amount.ofInt (if x.claimsDependantCredit then 1 else 0)) x.adj x.prior

def reference (x : Input) :=
  GstCredit.quarterNetOfPrior GstCredit.law3002 ⟨false, x.otherDependants + 1, x.claimsDependantCredit⟩ x.inc x.adj x.prior

theorem correct (x : Input) : evaluate x = reference x := GstCredit.parent_3002 x.otherDependants x.claimsDependantCredit x.inc x.adj x.prior

end Gst3002Parent

namespace Gst3003Single

structure Input where
  inc : Amount
  adj : Amount
  prior : Amount

def evaluate (x : Input) :=
  GstHstCredit.branchPayment GstHstCredit.rule_ITA_122_5_3_003_single x.inc GstCredit.nothing GstCredit.nothing x.adj x.prior

def reference (x : Input) :=
  GstCredit.quarterNetOfPrior GstCredit.law3003 ⟨false, 0, false⟩ x.inc x.adj x.prior

theorem correct (x : Input) : evaluate x = reference x := GstCredit.single_3003 x.inc GstCredit.nothing GstCredit.nothing x.adj x.prior

end Gst3003Single

namespace Gst3003Couple

structure Input where
  dependants : Nat
  claimsDependantCredit : Bool
  inc : Amount
  adj : Amount
  prior : Amount

def evaluate (x : Input) :=
  GstHstCredit.branchPayment GstHstCredit.rule_ITA_122_5_3_003_couple x.inc (Amount.ofInt x.dependants) GstCredit.nothing x.adj x.prior

def reference (x : Input) :=
  GstCredit.quarterNetOfPrior GstCredit.law3003 ⟨true, x.dependants, x.claimsDependantCredit⟩ x.inc x.adj x.prior

theorem correct (x : Input) : evaluate x = reference x := GstCredit.couple_3003 x.dependants x.claimsDependantCredit x.inc GstCredit.nothing x.adj x.prior

end Gst3003Couple

namespace Gst3003Parent

structure Input where
  otherDependants : Nat
  claimsDependantCredit : Bool
  inc : Amount
  adj : Amount
  prior : Amount

def evaluate (x : Input) :=
  GstHstCredit.branchPayment GstHstCredit.rule_ITA_122_5_3_003_parent x.inc (Amount.ofInt (x.otherDependants + 1 : Nat)) (Amount.ofInt (if x.claimsDependantCredit then 1 else 0)) x.adj x.prior

def reference (x : Input) :=
  GstCredit.quarterNetOfPrior GstCredit.law3003 ⟨false, x.otherDependants + 1, x.claimsDependantCredit⟩ x.inc x.adj x.prior

theorem correct (x : Input) : evaluate x = reference x := GstCredit.parent_3003 x.otherDependants x.claimsDependantCredit x.inc x.adj x.prior

end Gst3003Parent

namespace Gst3004Single

structure Input where
  inc : Amount
  adj : Amount
  prior : Amount

def evaluate (x : Input) :=
  GstHstCredit.branchPayment GstHstCredit.rule_ITA_122_5_3_004_single x.inc GstCredit.nothing GstCredit.nothing x.adj x.prior

def reference (x : Input) :=
  GstCredit.quarterNetOfPrior GstCredit.law3004 ⟨false, 0, false⟩ x.inc x.adj x.prior

theorem correct (x : Input) : evaluate x = reference x := GstCredit.single_3004 x.inc GstCredit.nothing GstCredit.nothing x.adj x.prior

end Gst3004Single

namespace Gst3004Couple

structure Input where
  dependants : Nat
  claimsDependantCredit : Bool
  inc : Amount
  adj : Amount
  prior : Amount

def evaluate (x : Input) :=
  GstHstCredit.branchPayment GstHstCredit.rule_ITA_122_5_3_004_couple x.inc (Amount.ofInt x.dependants) GstCredit.nothing x.adj x.prior

def reference (x : Input) :=
  GstCredit.quarterNetOfPrior GstCredit.law3004 ⟨true, x.dependants, x.claimsDependantCredit⟩ x.inc x.adj x.prior

theorem correct (x : Input) : evaluate x = reference x := GstCredit.couple_3004 x.dependants x.claimsDependantCredit x.inc GstCredit.nothing x.adj x.prior

end Gst3004Couple

namespace Gst3004Parent

structure Input where
  otherDependants : Nat
  claimsDependantCredit : Bool
  inc : Amount
  adj : Amount
  prior : Amount

def evaluate (x : Input) :=
  GstHstCredit.branchPayment GstHstCredit.rule_ITA_122_5_3_004_parent x.inc (Amount.ofInt (x.otherDependants + 1 : Nat)) (Amount.ofInt (if x.claimsDependantCredit then 1 else 0)) x.adj x.prior

def reference (x : Input) :=
  GstCredit.quarterNetOfPrior GstCredit.law3004 ⟨false, x.otherDependants + 1, x.claimsDependantCredit⟩ x.inc x.adj x.prior

theorem correct (x : Input) : evaluate x = reference x := GstCredit.parent_3004 x.otherDependants x.claimsDependantCredit x.inc x.adj x.prior

end Gst3004Parent

namespace Gst3005Single

structure Input where
  inc : Amount
  adj : Amount

def evaluate (x : Input) :=
  GstHstCredit.branchPayment GstHstCredit.rule_ITA_122_5_3_005_single x.inc GstCredit.nothing GstCredit.nothing x.adj GstCredit.nothing

def reference (x : Input) :=
  GstCredit.quarterOfExcess GstCredit.law3005 ⟨false, 0, false⟩ x.inc x.adj

theorem correct (x : Input) : evaluate x = reference x := GstCredit.single_3005 x.inc GstCredit.nothing GstCredit.nothing x.adj GstCredit.nothing

end Gst3005Single

namespace Gst3005Couple

structure Input where
  dependants : Nat
  claimsDependantCredit : Bool
  inc : Amount
  adj : Amount

def evaluate (x : Input) :=
  GstHstCredit.branchPayment GstHstCredit.rule_ITA_122_5_3_005_couple x.inc (Amount.ofInt x.dependants) GstCredit.nothing x.adj GstCredit.nothing

def reference (x : Input) :=
  GstCredit.quarterOfExcess GstCredit.law3005 ⟨true, x.dependants, x.claimsDependantCredit⟩ x.inc x.adj

theorem correct (x : Input) : evaluate x = reference x := GstCredit.couple_3005 x.dependants x.claimsDependantCredit x.inc GstCredit.nothing x.adj GstCredit.nothing

end Gst3005Couple

namespace Gst3005Parent

structure Input where
  otherDependants : Nat
  claimsDependantCredit : Bool
  inc : Amount
  adj : Amount

def evaluate (x : Input) :=
  GstHstCredit.branchPayment GstHstCredit.rule_ITA_122_5_3_005_parent x.inc (Amount.ofInt (x.otherDependants + 1 : Nat)) (Amount.ofInt (if x.claimsDependantCredit then 1 else 0)) x.adj GstCredit.nothing

def reference (x : Input) :=
  GstCredit.quarterOfExcess GstCredit.law3005 ⟨false, x.otherDependants + 1, x.claimsDependantCredit⟩ x.inc x.adj

theorem correct (x : Input) : evaluate x = reference x := GstCredit.parent_3005 x.otherDependants x.claimsDependantCredit x.inc x.adj GstCredit.nothing

end Gst3005Parent

namespace Gst301Shared

structure Input where
  withDependants : Amount
  withoutDependants : Amount

def evaluate (x : Input) :=
  GstHstCredit.sharedCustodyPayment GstHstCredit.rule_ITA_122_5_3_01 x.withDependants x.withoutDependants

def reference (x : Input) :=
  GstCredit.sharedCustodyReference x.withDependants x.withoutDependants

theorem correct (x : Input) : evaluate x = reference x := GstCredit.shared_301 x.withDependants x.withoutDependants

end Gst301Shared

namespace Gst302Shared

structure Input where
  withDependants : Amount
  withoutDependants : Amount

def evaluate (x : Input) :=
  GstHstCredit.sharedCustodyPayment GstHstCredit.rule_ITA_122_5_3_02 x.withDependants x.withoutDependants

def reference (x : Input) :=
  GstCredit.sharedCustodyReference x.withDependants x.withoutDependants

theorem correct (x : Input) : evaluate x = reference x := GstCredit.shared_302 x.withDependants x.withoutDependants

end Gst302Shared

namespace Gst303Shared

structure Input where
  withDependants : Amount
  withoutDependants : Amount

def evaluate (x : Input) :=
  GstHstCredit.sharedCustodyPayment GstHstCredit.rule_ITA_122_5_3_03 x.withDependants x.withoutDependants

def reference (x : Input) :=
  GstCredit.sharedCustodyReference x.withDependants x.withoutDependants

theorem correct (x : Input) : evaluate x = reference x := GstCredit.shared_303 x.withDependants x.withoutDependants

end Gst303Shared

namespace Gst304Shared

structure Input where
  withDependants : Amount
  withoutDependants : Amount

def evaluate (x : Input) :=
  GstHstCredit.sharedCustodyPayment GstHstCredit.rule_ITA_122_5_3_04 x.withDependants x.withoutDependants

def reference (x : Input) :=
  GstCredit.sharedCustodyReference x.withDependants x.withoutDependants

theorem correct (x : Input) : evaluate x = reference x := GstCredit.shared_304 x.withDependants x.withoutDependants

end Gst304Shared

namespace Gst305Shared

structure Input where
  withDependants : Amount
  withoutDependants : Amount

def evaluate (x : Input) :=
  GstHstCredit.sharedCustodyPayment GstHstCredit.rule_ITA_122_5_3_05 x.withDependants x.withoutDependants

def reference (x : Input) :=
  GstCredit.sharedCustodyReference x.withDependants x.withoutDependants

theorem correct (x : Input) : evaluate x = reference x := GstCredit.shared_305 x.withDependants x.withoutDependants

end Gst305Shared

namespace Gst306Shared

structure Input where
  withDependants : Amount
  withoutDependants : Amount

def evaluate (x : Input) :=
  GstHstCredit.sharedCustodyPayment GstHstCredit.rule_ITA_122_5_3_06 x.withDependants x.withoutDependants

def reference (x : Input) :=
  GstCredit.sharedCustodyReference x.withDependants x.withoutDependants

theorem correct (x : Input) : evaluate x = reference x := GstCredit.shared_306 x.withDependants x.withoutDependants

end Gst306Shared

namespace GstAdjustedIncome

structure Input where
  income : Amount
  relationIncome : Option Amount

def evaluate (x : Input) :=
  GstHstCredit.adjustedIncome x.income (x.relationIncome.getD GstCredit.nothing)

def reference (x : Input) :=
  GstCredit.adjustedIncomeReference x.income x.relationIncome

theorem correct (x : Input) : evaluate x = reference x := GstCredit.adjustedIncome_eq x.income x.relationIncome

end GstAdjustedIncome

namespace GstEligibleIndividual

structure Input where
  t : Taxpayer

def evaluate (x : Input) :=
  GstHstCredit.eligibleIndividualDefinition x.t

def reference (x : Input) :=
  GstCreditStatus.eligibleIndividualReference x.t

theorem correct (x : Input) : evaluate x = reference x := GstCreditStatus.eligibleIndividual_eq x.t

end GstEligibleIndividual

namespace GstExcluded

structure Input where
  t : Taxpayer

def evaluate (x : Input) :=
  GstHstCredit.excludedBySubsection2 x.t

def reference (x : Input) :=
  GstCreditStatus.excludedReference x.t

theorem correct (x : Input) : evaluate x = reference x := GstCreditStatus.excluded_eq x.t

end GstExcluded

namespace GstCohabiting

structure Input where
  findings : GstHstCredit.CohabitingFindings

def evaluate (x : Input) :=
  GstHstCredit.cohabitingSpouse x.findings

def reference (x : Input) :=
  GstCreditStatus.cohabitingReference x.findings

theorem correct (x : Input) : evaluate x = reference x := GstCreditStatus.cohabiting_eq x.findings

end GstCohabiting

namespace GstQualifiedDependant

structure Input where
  findings : GstHstCredit.DependantFindings

def evaluate (x : Input) :=
  GstHstCredit.qualifiedDependant x.findings

def reference (x : Input) :=
  GstCreditStatus.qualifiedDependantReference x.findings

theorem correct (x : Input) : evaluate x = reference x := GstCreditStatus.qualifiedDependant_eq x.findings

end GstQualifiedDependant

namespace GstSharedCustodyParent

structure Input where
  findings : GstHstCredit.SharedCustodyFindings

def evaluate (x : Input) :=
  GstHstCredit.sharedCustodyParent x.findings

def reference (x : Input) :=
  GstCreditStatus.sharedCustodyReference x.findings

theorem correct (x : Input) : evaluate x = reference x := GstCreditStatus.sharedCustody_eq x.findings

end GstSharedCustodyParent

namespace GstReturnOfIncome

structure Input where
  findings : GstHstCredit.ReturnFindings

def evaluate (x : Input) :=
  GstHstCredit.returnOfIncome x.findings

def reference (x : Input) :=
  GstCreditStatus.returnReference x.findings

theorem correct (x : Input) : evaluate x = reference x := GstCreditStatus.return_eq x.findings

end GstReturnOfIncome

namespace GstAdvanceApplies

structure Input where
  particular : Amount
  expectedLater : List Amount

def evaluate (x : Input) :=
  GstHstCredit.advancePaymentApplies x.particular x.expectedLater

def reference (x : Input) :=
  GstCreditStatus.advanceAppliesReference x.particular x.expectedLater

theorem correct (x : Input) : evaluate x = reference x := GstCreditStatus.advanceApplies_eq x.particular x.expectedLater

end GstAdvanceApplies

namespace GstAdvancePayment

structure Input where
  applies : Bool
  particular : GstHstCredit.MonthAmounts
  later : List GstHstCredit.MonthAmounts

def evaluate (x : Input) :=
  GstHstCredit.advancePayment x.applies x.particular x.later

def reference (x : Input) :=
  GstCreditStatus.advancePaymentReference x.applies x.particular x.later

theorem correct (x : Input) : evaluate x = reference x := GstCreditStatus.advancePayment_eq x.applies x.particular x.later

end GstAdvancePayment

namespace GstAdvanceLaterMonths

structure Input where
  applies : Bool
  later : List GstHstCredit.MonthAmounts

def evaluate (x : Input) :=
  GstHstCredit.laterMonthPayments x.applies x.later

def reference (x : Input) :=
  GstCreditStatus.laterMonthsReference x.applies x.later

theorem correct (x : Input) : evaluate x = reference x := GstCreditStatus.laterMonths_eq x.applies x.later

end GstAdvanceLaterMonths

namespace GstSpecifiedMonths

structure Input where
  taxYear : Nat
  month : GstHstCredit.CalendarMonth

def evaluate (x : Input) :=
  GstHstCredit.isSpecifiedMonth x.taxYear x.month

def reference (x : Input) :=
  GstCreditStatus.specifiedReference x.taxYear x.month

theorem correct (x : Input) : evaluate x = reference x := GstCreditStatus.specified_eq x.taxYear x.month

end GstSpecifiedMonths

namespace GstMonths3005

structure Input where
  month : GstHstCredit.CalendarMonth

def evaluate (x : Input) :=
  GstHstCredit.taxationYearFor3005 x.month

def reference (x : Input) :=
  GstCreditStatus.taxationYear3005Reference x.month

theorem correct (x : Input) : evaluate x = reference x := GstCreditStatus.taxationYear3005_eq x.month

end GstMonths3005

namespace GstNilUnder3

structure Input where
  month : GstHstCredit.CalendarMonth
  amountUnder3 : Amount

def evaluate (x : Input) :=
  GstHstCredit.amountUnder3After46 x.month x.amountUnder3

def reference (x : Input) :=
  GstCreditStatus.amountUnder3Reference x.month x.amountUnder3

theorem correct (x : Input) : evaluate x = reference x := GstCreditStatus.amountUnder3_eq x.month x.amountUnder3

end GstNilUnder3

namespace GstOneEligible

structure Input where
  findings : GstHstCredit.CoupleFindings

def evaluate (x : Input) :=
  GstHstCredit.eligibleAfterSubsection5 x.findings

def reference (x : Input) :=
  GstCreditStatus.oneEligibleReference x.findings

theorem correct (x : Input) : evaluate x = reference x := GstCreditStatus.oneEligible_eq x.findings

end GstOneEligible

namespace GstDependantAgreement

structure Input where
  findings : GstHstCredit.DependantClaimFindings

def evaluate (x : Input) :=
  GstHstCredit.dependantByAgreement x.findings

def reference (x : Input) :=
  GstCreditStatus.byAgreementReference x.findings

theorem correct (x : Input) : evaluate x = reference x := GstCreditStatus.byAgreement_eq x.findings

end GstDependantAgreement

namespace GstDependantEligibility

structure Input where
  findings : GstHstCredit.DependantClaimFindings

def evaluate (x : Input) :=
  GstHstCredit.dependantByEligibility x.findings

def reference (x : Input) :=
  GstCreditStatus.byEligibilityReference x.findings

theorem correct (x : Input) : evaluate x = reference x := GstCreditStatus.byEligibility_eq x.findings

end GstDependantEligibility

namespace GstDependantDesignation

structure Input where
  findings : GstHstCredit.DependantClaimFindings

def evaluate (x : Input) :=
  GstHstCredit.dependantByDesignation x.findings

def reference (x : Input) :=
  GstCreditStatus.byDesignationReference x.findings

theorem correct (x : Input) : evaluate x = reference x := GstCreditStatus.byDesignation_eq x.findings

end GstDependantDesignation

namespace GstNotice

structure Input where
  event : GstHstCredit.StatusEvent
  eventMonth : GstHstCredit.CalendarMonth
  notice : Option GstHstCredit.CalendarMonth

def evaluate (x : Input) :=
  GstHstCredit.noticeDutyMet x.event x.eventMonth x.notice

def reference (x : Input) :=
  GstCreditStatus.noticeDutyReference x.event x.eventMonth x.notice

theorem correct (x : Input) : evaluate x = reference x := GstCreditStatus.noticeDuty_eq x.event x.eventMonth x.notice

end GstNotice

namespace GstCohabiting1225

structure Input where
  findings : GstHstCredit.CohabitingFindings

def evaluate (x : Input) :=
  GstHstCredit.cohabitingSpouse1225 x.findings

def reference (x : Input) :=
  GstCreditDefinitions.cohabiting1225Reference x.findings

theorem correct (x : Input) :
    evaluate x = reference x := GstCreditDefinitions.cohabiting1225_eq x.findings

end GstCohabiting1225

namespace GstQualifiedRelation

structure Input where
  findings : GstHstCredit.CohabitingFindings

def evaluate (x : Input) :=
  GstHstCredit.qualifiedRelation x.findings

def reference (x : Input) :=
  GstCreditDefinitions.qualifiedRelationReference x.findings

theorem correct (x : Input) :
    evaluate x = reference x := GstCreditDefinitions.qualifiedRelation_eq x.findings

end GstQualifiedRelation

namespace GstChild

structure Input where
  findings : GstHstCredit.ChildFindings

def evaluate (x : Input) :=
  GstHstCredit.childOfTaxpayer x.findings

def reference (x : Input) :=
  GstCreditDefinitions.childReference x.findings

theorem correct (x : Input) :
    evaluate x = reference x := GstCreditDefinitions.child_eq x.findings

end GstChild

namespace GstFixed3001

structure Input where
  designated : Option GstHstCredit.CalendarMonth
  month : GstHstCredit.CalendarMonth
  taxYear : Nat

def evaluate (x : Input) :=
  GstHstCredit.fixedFor3001 x.designated x.month x.taxYear

def reference (x : Input) :=
  GstCreditDefinitions.fixed3001Reference x.designated x.month x.taxYear

theorem correct (x : Input) :
    evaluate x = reference x := GstCreditDefinitions.fixed3001_eq x.designated x.month x.taxYear

end GstFixed3001

namespace GstFixed3002

structure Input where
  month : GstHstCredit.CalendarMonth
  taxYear : Nat

def evaluate (x : Input) :=
  GstHstCredit.fixedFor3002 x.month x.taxYear

def reference (x : Input) :=
  GstCreditDefinitions.fixed3002Reference x.month x.taxYear

theorem correct (x : Input) :
    evaluate x = reference x := GstCreditDefinitions.fixed3002_eq x.month x.taxYear

end GstFixed3002

namespace GstFixed3003

structure Input where
  month : GstHstCredit.CalendarMonth
  taxYear : Nat

def evaluate (x : Input) :=
  GstHstCredit.fixedFor3003 x.month x.taxYear

def reference (x : Input) :=
  GstCreditDefinitions.fixed3003Reference x.month x.taxYear

theorem correct (x : Input) :
    evaluate x = reference x := GstCreditDefinitions.fixed3003_eq x.month x.taxYear

end GstFixed3003

namespace GstFixed3004

structure Input where
  month : GstHstCredit.CalendarMonth
  taxYear : Nat

def evaluate (x : Input) :=
  GstHstCredit.fixedFor3004 x.month x.taxYear

def reference (x : Input) :=
  GstCreditDefinitions.fixed3004Reference x.month x.taxYear

theorem correct (x : Input) :
    evaluate x = reference x := GstCreditDefinitions.fixed3004_eq x.month x.taxYear

end GstFixed3004

namespace GstNonResidentIncome

structure Input where
  nonResidentAtAnyTime : Bool
  income : Amount
  incomeAsIfResident : Amount

def evaluate (x : Input) :=
  GstHstCredit.incomeForSection x.nonResidentAtAnyTime x.income x.incomeAsIfResident

def reference (x : Input) :=
  GstCreditDefinitions.incomeForSectionReference x.nonResidentAtAnyTime x.income x.incomeAsIfResident

theorem correct (x : Input) :
    evaluate x = reference x := GstCreditDefinitions.incomeForSection_eq x.nonResidentAtAnyTime x.income x.incomeAsIfResident

end GstNonResidentIncome

namespace GstBankruptIncome

structure Input where
  becameBankrupt : Bool
  income : Amount
  incomeFromJanuary1 : Amount

def evaluate (x : Input) :=
  GstHstCredit.incomeWithBankruptcy x.becameBankrupt x.income x.incomeFromJanuary1

def reference (x : Input) :=
  GstCreditDefinitions.bankruptcyReference x.becameBankrupt x.income x.incomeFromJanuary1

theorem correct (x : Input) :
    evaluate x = reference x := GstCreditDefinitions.bankruptcy_eq x.becameBankrupt x.income x.incomeFromJanuary1

end GstBankruptIncome

end CaLaw.Semantics.Bindings
