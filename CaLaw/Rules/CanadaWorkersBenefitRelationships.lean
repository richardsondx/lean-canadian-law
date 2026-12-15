import CaLaw.Rules.CanadaWorkersBenefit

namespace CaLaw.Rules.CanadaWorkersBenefit

/-- One continuous period of living separate and apart. Days use a common
calendar index and both endpoints are included. A running period can be
supplied through the last day established by the findings. -/
structure CwbSeparationPeriod where
  firstDay : Nat
  lastDay : Nat
  dueToBreakdown : Bool
  deriving DecidableEq, Repr

def separationIncludesDay (day : Nat) (period : CwbSeparationPeriod) : Bool :=
  let minimum := lookupAmount rule_CWB_D_COHAB_1226.amounts "separate-and-apart period"
  period.dueToBreakdown &&
    (decide (period.firstDay ≤ day) && decide (day ≤ period.lastDay)) &&
    amountLe minimum (d (period.lastDay + 1 - period.firstDay))

def cohabitingPartner1226 (isSpouseOrPartner : Bool) (day : Nat)
    (periods : List CwbSeparationPeriod) : Bool :=
  isSpouseOrPartner && !periods.any (separationIncludesDay day)

/-- The CWB definition imports the section 122.6 predicate at the same time. -/
def cwbCohabitingPartner (isSpouseOrPartner : Bool) (day : Nat)
    (periods : List CwbSeparationPeriod) : Bool :=
  cohabitingPartner1226 isSpouseOrPartner day periods

/-- The dependant test consumes the child relationship and the child's
ordinary eligibility findings for the year. Assignment under (10) is separate. -/
def cwbEligibleDependant (isChild residedWithClaimantAtYearEnd isEligibleIndividual : Bool)
    (ageAtYearEnd : Nat) : Bool :=
  isChild && residedWithClaimantAtYearEnd &&
    decide (ageAtYearEnd < 19) && !isEligibleIndividual

/-- The claimant is already an eligible individual. The partner finding
is evaluated in relation to that claimant at year-end. -/
def cwbEligibleSpouse (ineligibleIndividual residentThroughout cohabitingAtYearEnd : Bool) :
    Bool :=
  !ineligibleIndividual && residentThroughout && cohabitingAtYearEnd

structure CwbChildFindings where
  legalParent : Bool
  whollyDependentForSupport : Bool
  custodyAndControlNow : Bool
  custodyAndControlImmediatelyBefore19 : Bool
  childOfSpouseOrPartner : Bool
  spouseOrPartnerOfChild : Bool
  deriving DecidableEq, Repr

/-- Records inclusion through one of the branches of subsection 252(1). -/
def includedAsChild252 (facts : CwbChildFindings) : Bool :=
  facts.legalParent ||
    (facts.whollyDependentForSupport &&
      (facts.custodyAndControlNow || facts.custodyAndControlImmediatelyBefore19)) ||
    facts.childOfSpouseOrPartner || facts.spouseOrPartnerOfChild

/-- Records inclusion through one of the branches of paragraph 252(2)(a). -/
def includedAsParent252 (taxpayerIsTheirChild formerlyChildUnder2521b
    isParentOfTaxpayerPartner : Bool) : Bool :=
  taxpayerIsTheirChild || formerlyChildUnder2521b || isParentOfTaxpayerPartner

/-- Apply only when interpreting "eligible dependant" or "eligible individual".
The factual finding isolates a denial solely due to covered social assistance. -/
def cwbParentAfterAssistance (ordinaryParent deniedOnlyBecauseOfCoveredAssistance
    isSpecialAllowanceInYear : Bool) : Bool :=
  ordinaryParent || (deniedOnlyBecauseOfCoveredAssistance && !isSpecialAllowanceInYear)

end CaLaw.Rules.CanadaWorkersBenefit
