import CaLaw.Rules.CanadaWorkersBenefitRelationships

namespace CaLaw.Semantics.CwbRelationships

open CaLaw.Rules CaLaw.Rules.CanadaWorkersBenefit

def separationIncludesDayReference (day : Nat) (period : CwbSeparationPeriod) : Bool :=
  decide (period.dueToBreakdown = true ∧ period.firstDay ≤ day ∧
    day ≤ period.lastDay ∧ period.firstDay + 89 ≤ period.lastDay)

theorem separationIncludesDay_eq (day : Nat) (period : CwbSeparationPeriod) :
    separationIncludesDay day period = separationIncludesDayReference day period := by
  unfold separationIncludesDay separationIncludesDayReference
  change (period.dueToBreakdown &&
    (decide (period.firstDay ≤ day) && decide (day ≤ period.lastDay)) &&
    decide ((90 : Int) * 1 ≤ ((period.lastDay : Int) + 1 - period.firstDay) * 1)) = _
  have duration : (90 : Int) ≤ ((period.lastDay : Int) + 1 - period.firstDay) ↔
      period.firstDay + 89 ≤ period.lastDay := by omega
  simp [duration, Bool.and_assoc]

def cohabitingReference (isSpouseOrPartner : Bool) (day : Nat)
    (periods : List CwbSeparationPeriod) : Bool :=
  isSpouseOrPartner && !periods.any (separationIncludesDayReference day)

theorem cohabiting_eq (isSpouseOrPartner : Bool) (day : Nat)
    (periods : List CwbSeparationPeriod) :
    cohabitingPartner1226 isSpouseOrPartner day periods =
      cohabitingReference isSpouseOrPartner day periods := by
  have pointwise : separationIncludesDay day = separationIncludesDayReference day :=
    funext (separationIncludesDay_eq day)
  simp [cohabitingPartner1226, cohabitingReference, pointwise]

theorem cwbCohabiting_eq (isSpouseOrPartner : Bool) (day : Nat)
    (periods : List CwbSeparationPeriod) :
    cwbCohabitingPartner isSpouseOrPartner day periods =
      cohabitingPartner1226 isSpouseOrPartner day periods := rfl

def dependantReference (isChild residedWithClaimantAtYearEnd isEligibleIndividual : Bool)
    (ageAtYearEnd : Nat) : Bool :=
  decide (isChild = true ∧ residedWithClaimantAtYearEnd = true ∧
    ageAtYearEnd < 19 ∧ isEligibleIndividual = false)

theorem dependant_eq (isChild residedWithClaimantAtYearEnd isEligibleIndividual : Bool)
    (ageAtYearEnd : Nat) :
    cwbEligibleDependant isChild residedWithClaimantAtYearEnd isEligibleIndividual ageAtYearEnd =
      dependantReference isChild residedWithClaimantAtYearEnd isEligibleIndividual ageAtYearEnd := by
  cases isChild <;> cases residedWithClaimantAtYearEnd <;> cases isEligibleIndividual <;>
    simp [cwbEligibleDependant, dependantReference]

def spouseReference (ineligibleIndividual residentThroughout cohabitingAtYearEnd : Bool) :
    Bool :=
  decide (ineligibleIndividual = false ∧ residentThroughout = true ∧ cohabitingAtYearEnd = true)

theorem spouse_eq (ineligibleIndividual residentThroughout cohabitingAtYearEnd : Bool) :
    cwbEligibleSpouse ineligibleIndividual residentThroughout cohabitingAtYearEnd =
      spouseReference ineligibleIndividual residentThroughout cohabitingAtYearEnd := by
  cases ineligibleIndividual <;> cases residentThroughout <;> cases cohabitingAtYearEnd <;> rfl

def childReference (facts : CwbChildFindings) : Bool :=
  decide (facts.legalParent = true ∨
    (facts.whollyDependentForSupport = true ∧
      (facts.custodyAndControlNow = true ∨ facts.custodyAndControlImmediatelyBefore19 = true)) ∨
    facts.childOfSpouseOrPartner = true ∨ facts.spouseOrPartnerOfChild = true)

theorem child_eq (facts : CwbChildFindings) :
    includedAsChild252 facts = childReference facts := by
  simp [includedAsChild252, childReference, Bool.or_assoc]

def parentReference (current former partnerParent : Bool) : Bool :=
  decide (current = true ∨ former = true ∨ partnerParent = true)

theorem parent_eq (current former partnerParent : Bool) :
    includedAsParent252 current former partnerParent = parentReference current former partnerParent := by
  cases current <;> cases former <;> cases partnerParent <;> rfl

def assistanceReference (ordinary assistanceOnly specialAllowance : Bool) : Bool :=
  if ordinary then true else decide (assistanceOnly = true ∧ specialAllowance = false)

theorem assistance_eq (ordinary assistanceOnly specialAllowance : Bool) :
    cwbParentAfterAssistance ordinary assistanceOnly specialAllowance =
      assistanceReference ordinary assistanceOnly specialAllowance := by
  cases ordinary <;> cases assistanceOnly <;> cases specialAllowance <;> rfl

example : cohabitingPartner1226 true 1 [⟨1, 89, true⟩] = true := by decide
example : cohabitingPartner1226 true 90 [⟨1, 90, true⟩] = false := by decide
example : cohabitingPartner1226 true 91 [⟨1, 90, true⟩] = true := by decide
example : cohabitingPartner1226 true 45 [⟨1, 90, false⟩] = true := by decide
example : cohabitingPartner1226 true 20 [⟨1, 45, true⟩, ⟨50, 94, true⟩] = true := by decide
example : cwbEligibleDependant true true false 19 = false := by decide
example : cwbEligibleDependant true true true 18 = false := by decide
example : includedAsChild252 ⟨false, false, true, true, false, false⟩ = false := by decide
example : cwbParentAfterAssistance false true true = false := by decide
example : cwbParentAfterAssistance true true true = true := by decide

end CaLaw.Semantics.CwbRelationships
