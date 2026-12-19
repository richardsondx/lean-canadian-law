import CaLaw.Rules.GstHstCreditPayments

/-!
Evaluators for the provisions of section 122.5 that decide status, months and
timing and so carry no formula in the generated rule records. Thresholds are
read from the rule records. Typed conditions are evaluated through `condHolds`.
-/

namespace CaLaw.Rules.GstHstCredit

/-! ## Eligible individual and the subsection (2) exclusions -/

/-- The definition in subsection 122.5(1), before subsections (2) and (5). -/
def eligibleIndividualDefinition (t : Taxpayer) : Bool :=
  condHolds rule_ITA_122_5_1_EI t

/-- Whether any paragraph of subsection 122.5(2) describes the person. -/
def excludedBySubsection2 (t : Taxpayer) : Bool :=
  condHolds rule_ITA_122_5_2 t

/-! ## Cohabiting spouse or common-law partner (section 122.6) -/

/-- Findings about two persons at one time. The period is the length in days
of the period of living separate and apart that includes that time. -/
structure CohabitingFindings where
  spouseOrPartner : Bool
  livingApart : Bool
  apartBecauseOfBreakdown : Bool
  apartPeriodDays : Nat
  deriving DecidableEq, Repr

/-- Living apart counts only where it is because of a breakdown and the
period reaches the minimum in the rule record. -/
def consideredLivingApart (f : CohabitingFindings) : Bool :=
  let minimum := lookupAmount rule_ITA_122_6_COHAB.amounts "separate-and-apart period, in days"
  f.livingApart && f.apartBecauseOfBreakdown && amountLe minimum (d f.apartPeriodDays)

def cohabitingSpouse (f : CohabitingFindings) : Bool :=
  f.spouseOrPartner && !consideredLivingApart f

/-! ## Qualified dependant (subsection 122.5(1)) -/

/-- Findings about a person and an individual at the beginning of the
specified month. The age is in completed years. -/
structure DependantFindings where
  childOfIndividual : Bool
  dependentOnIndividual : Bool
  dependentOnCohabitingSpouse : Bool
  residesWithIndividual : Bool
  age : Nat
  eligibleIndividual : Bool
  qualifiedRelationOfAnyone : Bool
  deriving DecidableEq, Repr

def qualifiedDependant (f : DependantFindings) : Bool :=
  let limit := lookupAmount rule_ITA_122_5_1_QD.amounts "age limit in paragraph (c)"
  (f.childOfIndividual || f.dependentOnIndividual || f.dependentOnCohabitingSpouse) &&
    f.residesWithIndividual && !amountLe limit (d f.age) && !f.eligibleIndividual &&
    !f.qualifiedRelationOfAnyone

/-! ## Shared-custody parent (section 122.6) -/

/-- Findings about the two parents of a qualified dependant at a particular
time. The three times are measured in one common unit over the month in which
the particular time occurs. -/
structure SharedCustodyFindings where
  presumptionApplies : Bool
  oneOfTwoParents : Bool
  parentsCohabitWithEachOther : Bool
  monthTime : Nat
  thisParentTime : Nat
  otherParentTime : Nat
  approximatelyEqualBasis : Bool
  bothPrimarilyFulfilCare : Bool
  deriving DecidableEq, Repr

/-- Whether a time of residence reaches the minimum share of the month. -/
def reachesMinimumShare (monthTime residenceTime : Nat) : Bool :=
  let share := lookupAmount rule_ITA_122_6_SCP.amounts
    "minimum share of residence time in the month"
  amountLe (amountMul share (d monthTime)) (d residenceTime)

def sharedCustodyParent (f : SharedCustodyFindings) : Bool :=
  !f.presumptionApplies && f.oneOfTwoParents && !f.parentsCohabitWithEachOther &&
    ((reachesMinimumShare f.monthTime f.thisParentTime &&
        reachesMinimumShare f.monthTime f.otherParentTime) ||
      f.approximatelyEqualBasis) &&
    f.bothPrimarilyFulfilCare

/-! ## Return of income (subsection 122.5(1)) -/

inductive ReturnKind where
  | ordinary
  | subsection70_2
  | subsection104_23
  | paragraph128_2_e
  | subsection150_4
  deriving DecidableEq, Repr

/-- Findings about one document of a person for a taxation year. -/
structure ReturnFindings where
  residentAtYearEnd : Bool
  kind : ReturnKind
  requiredToBeFiled : Bool
  wouldBeRequiredIfTaxPayable : Bool
  prescribedFormFiledWithMinister : Bool
  deriving DecidableEq, Repr

def returnOfIncome (f : ReturnFindings) : Bool :=
  if f.residentAtYearEnd then
    f.kind == .ordinary && (f.requiredToBeFiled || f.wouldBeRequiredIfTaxPayable)
  else f.prescribedFormFiledWithMinister

/-! ## Advance payment (subsections 122.5(3.1) and (3.2)) -/

def belowSmallPayment (amount : Amount) : Bool :=
  !amountLe (lookupAmount rule_ITA_122_5_3_1.amounts "small-payment threshold") amount

/-- The first amount is the one for the particular month. The list holds the
amounts it is reasonable to conclude will be deemed paid in each subsequent
month specified for the taxation year. -/
def advancePaymentApplies (particular : Amount) (expectedLater : List Amount) : Bool :=
  belowSmallPayment particular && expectedLater.all belowSmallPayment

/-- What subsections (3) and (3.005) would otherwise deem paid in one month. -/
structure MonthAmounts where
  under3 : Amount
  under3005 : Amount
  deriving DecidableEq, Repr

def MonthAmounts.total (m : MonthAmounts) : Amount :=
  amountAdd m.under3 m.under3005

/-- The amount deemed paid during the particular month. -/
def advancePayment (applies : Bool) (particular : MonthAmounts)
    (later : List MonthAmounts) : Amount :=
  if applies then later.foldl (fun paid m => amountAdd paid m.total) particular.total
  else particular.total

/-- What remains deemed paid in each subsequent month. -/
def laterMonthPayments (applies : Bool) (later : List MonthAmounts) : List MonthAmounts :=
  later.map fun m => if applies then ⟨Amount.ofInt 0, Amount.ofInt 0⟩ else m

/-! ## Months specified (subsections 122.5(4), (4.5) and (4.6)) -/

inductive MonthName where
  | january | february | march | april | may | june
  | july | august | september | october | november | december
  deriving DecidableEq, Repr

/-- January is 0 and December is 11. -/
def MonthName.ordinal : MonthName → Nat
  | .january => 0 | .february => 1 | .march => 2 | .april => 3
  | .may => 4 | .june => 5 | .july => 6 | .august => 7
  | .september => 8 | .october => 9 | .november => 10 | .december => 11

def MonthName.ofOrdinal : Nat → MonthName
  | 0 => .january | 1 => .february | 2 => .march | 3 => .april
  | 4 => .may | 5 => .june | 6 => .july | 7 => .august
  | 8 => .september | 9 => .october | 10 => .november | _ => .december

structure CalendarMonth where
  year : Nat
  month : MonthName
  deriving DecidableEq, Repr

/-- Months counted from January of year 0. -/
def CalendarMonth.index (m : CalendarMonth) : Nat :=
  12 * m.year + m.month.ordinal

def CalendarMonth.ofIndex (i : Nat) : CalendarMonth :=
  ⟨i / 12, MonthName.ofOrdinal (i % 12)⟩

/-- The general schedule. An individual's taxation year is taken as the
calendar year. -/
def specifiedMonths (taxYear : Nat) : List CalendarMonth :=
  [⟨taxYear + 1, .july⟩, ⟨taxYear + 1, .october⟩, ⟨taxYear + 2, .january⟩,
    ⟨taxYear + 2, .april⟩]

def isSpecifiedMonth (taxYear : Nat) (m : CalendarMonth) : Bool :=
  (specifiedMonths taxYear).contains m

/-- Twenty months at intervals of three months, starting with July 2026. -/
def months3005 : List CalendarMonth :=
  (List.range 20).map fun k => CalendarMonth.ofIndex (12 * 2026 + 6 + 3 * k)

/-- The taxation year for a month specified in subsection (3.005), if the
month is one of them. -/
def taxationYearFor3005 (m : CalendarMonth) : Option Nat :=
  if months3005.contains m then
    if m.month == .july || m.month == .october then some (m.year - 1) else some (m.year - 2)
  else none

/-- The subsection (3) amount for a month, after subsection (4.6). -/
def amountUnder3After46 (m : CalendarMonth) (amountUnder3 : Amount) : Amount :=
  if months3005.contains m then Amount.ofInt 0 else amountUnder3

/-! ## Only one eligible individual (subsection 122.5(5)) -/

/-- Two individuals in relation to one specified month. -/
structure CoupleFindings where
  qualifiedRelations : Bool
  firstWouldBeEligible : Bool
  secondWouldBeEligible : Bool
  ministerDesignatesFirst : Bool
  deriving DecidableEq, Repr

/-- Whether each of the two is an eligible individual after subsection (5). -/
def eligibleAfterSubsection5 (f : CoupleFindings) : Bool × Bool :=
  if f.qualifiedRelations && f.firstWouldBeEligible && f.secondWouldBeEligible then
    (f.ministerDesignatesFirst, !f.ministerDesignatesFirst)
  else (f.firstWouldBeEligible, f.secondWouldBeEligible)

/-! ## Qualified dependant of two or more individuals (subsection 122.5(6)) -/

/-- Individuals are identified by number. `claimants` lists, once each, the
individuals of whom the person would be a qualified dependant without
subsection (6). `eligible1226` lists the individuals who are eligible
individuals within the meaning of section 122.6 in respect of the person at
the beginning of the month. -/
structure DependantClaimFindings where
  claimants : List Nat
  agreedOn : Option Nat
  eligible1226 : List Nat
  ministerDesignates : Nat
  deriving DecidableEq, Repr

def subsection6Applies (f : DependantClaimFindings) : Bool :=
  decide (2 ≤ f.claimants.length)

/-- An agreement counts only if it is on one of the claimants. -/
def agreedClaimant (f : DependantClaimFindings) : Option Nat :=
  f.agreedOn.filter fun i => f.claimants.contains i

def eligibleClaimants (f : DependantClaimFindings) : List Nat :=
  f.claimants.filter fun i => f.eligible1226.contains i

/-- Each paragraph returns the individuals of whom the person is deemed a
qualified dependant, or nothing where the paragraph does not govern. -/
def dependantByAgreement (f : DependantClaimFindings) : Option (List Nat) :=
  if subsection6Applies f then (agreedClaimant f).map fun i => [i] else none

def dependantByEligibility (f : DependantClaimFindings) : Option (List Nat) :=
  if subsection6Applies f && (agreedClaimant f).isNone && !(eligibleClaimants f).isEmpty then
    some (eligibleClaimants f)
  else none

def dependantByDesignation (f : DependantClaimFindings) : Option (List Nat) :=
  if subsection6Applies f && (agreedClaimant f).isNone && (eligibleClaimants f).isEmpty then
    some [f.ministerDesignates]
  else none

/-! ## Notification to the Minister (subsection 122.5(6.1)) -/

inductive StatusEvent where
  | becomesEligibleIndividual
  | ceasesEligibleIndividual
  | becomesQualifiedRelation
  | ceasesQualifiedRelation
  | becomesQualifiedDependant
  | ceasesQualifiedDependant (becauseAttained19 : Bool)
  deriving DecidableEq, Repr

def noticeRequired : StatusEvent → Bool
  | .ceasesEligibleIndividual => true
  | .becomesQualifiedRelation => true
  | .ceasesQualifiedRelation => true
  | .ceasesQualifiedDependant becauseAttained19 => !becauseAttained19
  | .becomesEligibleIndividual => false
  | .becomesQualifiedDependant => false

/-- Notice given in a month is in time if that month is no later than the
month following the month of the event. -/
def noticeInTime (eventMonth noticeMonth : CalendarMonth) : Bool :=
  decide (noticeMonth.index ≤ eventMonth.index + 1)

/-- Whether the duty is met. No notice given is `none`. -/
def noticeDutyMet (event : StatusEvent) (eventMonth : CalendarMonth)
    (notice : Option CalendarMonth) : Bool :=
  !noticeRequired event ||
    match notice with
    | some noticeMonth => noticeInTime eventMonth noticeMonth
    | none => false

end CaLaw.Rules.GstHstCredit
