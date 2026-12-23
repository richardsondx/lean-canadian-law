import CaLaw.Rules.GstHstCreditStatus

/-!
References for the provisions of section 122.5 that decide status, months and
timing. Each reference restates the provision over the supplied findings, and
each theorem shows that the evaluator returns the same result for every input.
-/

namespace CaLaw.Semantics.GstCreditStatus

open CaLaw.Rules CaLaw.Rules.GstHstCredit

theorem amountLe_whole (minimum value : Nat) :
    amountLe ⟨minimum, 1⟩ (d value) = decide (minimum ≤ value) := by
  simp [amountLe, d, Amount.ofInt]

/-! ## Eligible individual, subsection 122.5(1) -/

/-- An individual other than a trust who meets paragraph (a) or one of the
two parts of paragraph (b). -/
def eligibleIndividualReference (t : Taxpayer) : Bool :=
  decide (t.isTrust = false ∧
    (t.attainedAge19BeforeSpecifiedMonth = true ∨
      (t.wasEverParentOfResidentChild = true ∨ t.wasEverMarriedOrCommonLaw = true)))

theorem eligibleIndividual_eq (t : Taxpayer) :
    eligibleIndividualDefinition t = eligibleIndividualReference t := by
  simp [eligibleIndividualDefinition, eligibleIndividualReference, condHolds,
    rule_ITA_122_5_1_EI, evalCond, factHolds]

/-- A trust is never an eligible individual. -/
theorem trust_not_eligible (t : Taxpayer) (trust : t.isTrust = true) :
    eligibleIndividualDefinition t = false := by
  simp [eligibleIndividual_eq, eligibleIndividualReference, trust]

/-! ## Persons excluded, subsection 122.5(2) -/

/-- Paragraph (c) describes a non-resident unless both parts of its
exception hold. -/
def nonResidentExcluded (t : Taxpayer) : Prop :=
  t.isNonResidentAtSpecifiedMonth = true ∧
    ¬(t.isCohabitingSpouseOfDeemedResident250 = true ∧
      t.wasResidentInCanadaBeforeSpecifiedMonth = true)

instance (t : Taxpayer) : Decidable (nonResidentExcluded t) := by
  unfold nonResidentExcluded
  infer_instance

/-- Any one of paragraphs (a) to (e) is enough. -/
def excludedReference (t : Taxpayer) : Bool :=
  decide (t.diedBeforeSpecifiedMonth = true ∨
    t.confinedInPrisonOrSimilarAtSpecifiedMonth = true ∨
    nonResidentExcluded t ∨
    t.describedIn149_1_a_or_b_AtSpecifiedMonth = true ∨
    t.specialAllowancePayableInRespectOfPerson = true)

theorem excluded_eq (t : Taxpayer) : excludedBySubsection2 t = excludedReference t := by
  simp [excludedBySubsection2, excludedReference, nonResidentExcluded, condHolds,
    rule_ITA_122_5_2, evalCond, factHolds]

/-- The exception in paragraph (c) needs both of its parts. -/
theorem nonResident_needs_both (t : Taxpayer)
    (nonResident : t.isNonResidentAtSpecifiedMonth = true)
    (missing : t.isCohabitingSpouseOfDeemedResident250 = false ∨
      t.wasResidentInCanadaBeforeSpecifiedMonth = false) :
    excludedBySubsection2 t = true := by
  rcases missing with missing | missing <;>
    simp [excluded_eq, excludedReference, nonResidentExcluded, nonResident, missing]

/-! ## Cohabiting spouse or common-law partner, section 122.6 -/

/-- The spouse or common-law partner, unless living separate and apart
because of a breakdown for a period of at least 90 days that includes the time. -/
def cohabitingReference (f : CohabitingFindings) : Bool :=
  decide (f.spouseOrPartner = true ∧
    ¬(f.livingApart = true ∧ f.apartBecauseOfBreakdown = true ∧ 90 ≤ f.apartPeriodDays))

theorem cohabiting_eq (f : CohabitingFindings) :
    cohabitingSpouse f = cohabitingReference f := by
  have minimum : lookupAmount rule_ITA_122_6_COHAB.amounts
      "separate-and-apart period, in days" = ⟨(90 : Nat), 1⟩ := rfl
  simp only [cohabitingSpouse, consideredLivingApart, cohabitingReference, minimum,
    amountLe_whole]
  rw [Bool.eq_iff_iff]
  simp [or_assoc]

/-- A separation of 89 days does not end the relationship for this purpose. -/
example : cohabitingSpouse ⟨true, true, true, 89⟩ = true := by decide
example : cohabitingSpouse ⟨true, true, true, 90⟩ = false := by decide
/-- Living apart for a reason other than a breakdown does not count. -/
example : cohabitingSpouse ⟨true, true, false, 400⟩ = true := by decide

/-! ## Qualified dependant, subsection 122.5(1) -/

/-- All five paragraphs, as at the beginning of the specified month. -/
def qualifiedDependantReference (f : DependantFindings) : Bool :=
  decide ((f.childOfIndividual = true ∨ f.dependentOnIndividual = true ∨
      f.dependentOnCohabitingSpouse = true) ∧
    f.residesWithIndividual = true ∧ f.age < 19 ∧ f.eligibleIndividual = false ∧
    f.qualifiedRelationOfAnyone = false)

theorem qualifiedDependant_eq (f : DependantFindings) :
    qualifiedDependant f = qualifiedDependantReference f := by
  have limit : lookupAmount rule_ITA_122_5_1_QD.amounts "age limit in paragraph (c)" =
      ⟨(19 : Nat), 1⟩ := rfl
  simp only [qualifiedDependant, qualifiedDependantReference, limit, amountLe_whole]
  rw [Bool.eq_iff_iff]
  simp [and_assoc, or_assoc]

example : qualifiedDependant ⟨true, false, false, true, 18, false, false⟩ = true := by decide
example : qualifiedDependant ⟨true, false, false, true, 19, false, false⟩ = false := by decide

/-! ## Shared-custody parent, section 122.6 -/

/-- At least 40% of the time in the month. -/
def atLeastFortyPercent (monthTime residenceTime : Nat) : Prop :=
  40 * monthTime ≤ 100 * residenceTime

instance (monthTime residenceTime : Nat) :
    Decidable (atLeastFortyPercent monthTime residenceTime) := by
  unfold atLeastFortyPercent
  infer_instance

theorem reachesMinimumShare_eq (monthTime residenceTime : Nat) :
    reachesMinimumShare monthTime residenceTime =
      decide (atLeastFortyPercent monthTime residenceTime) := by
  have share : lookupAmount rule_ITA_122_6_SCP.amounts
      "minimum share of residence time in the month" = ⟨40, 100⟩ := rfl
  rw [Bool.eq_iff_iff]
  simp [reachesMinimumShare, share, amountLe, amountMul, d, Amount.ofInt, atLeastFortyPercent]
  omega

/-- The presumption does not apply, the individual is one of the two
parents, and the two parents meet paragraphs (a), (b) and (c). Paragraph (b)
is met by both parents reaching 40% or by an approximately equal basis. -/
def sharedCustodyReference (f : SharedCustodyFindings) : Bool :=
  decide (f.presumptionApplies = false ∧ f.oneOfTwoParents = true ∧
    f.parentsCohabitWithEachOther = false ∧
    ((atLeastFortyPercent f.monthTime f.thisParentTime ∧
        atLeastFortyPercent f.monthTime f.otherParentTime) ∨
      f.approximatelyEqualBasis = true) ∧
    f.bothPrimarilyFulfilCare = true)

theorem sharedCustody_eq (f : SharedCustodyFindings) :
    sharedCustodyParent f = sharedCustodyReference f := by
  simp [sharedCustodyParent, sharedCustodyReference, reachesMinimumShare_eq, Bool.and_assoc]

/-- Where both parents reach 40% and their times do not overlap, neither
has more than 60% of the month. -/
theorem forty_each_caps_at_sixty (monthTime first second : Nat)
    (firstEnough : atLeastFortyPercent monthTime first)
    (secondEnough : atLeastFortyPercent monthTime second)
    (within : first + second ≤ monthTime) :
    100 * first ≤ 60 * monthTime ∧ 100 * second ≤ 60 * monthTime := by
  unfold atLeastFortyPercent at firstEnough secondEnough
  omega

/-- Twelve days of thirty is exactly 40%. Eleven days is not enough. -/
example : reachesMinimumShare 30 12 = true := by decide
example : reachesMinimumShare 30 11 = false := by decide

/-! ## Return of income, subsection 122.5(1) -/

/-- Paragraph (a) for a person resident at the end of the year, paragraph (b)
in any other case. -/
def returnReference (f : ReturnFindings) : Bool :=
  decide ((f.residentAtYearEnd = true ∧ f.kind = .ordinary ∧
      (f.requiredToBeFiled = true ∨ f.wouldBeRequiredIfTaxPayable = true)) ∨
    (f.residentAtYearEnd = false ∧ f.prescribedFormFiledWithMinister = true))

theorem return_eq (f : ReturnFindings) : returnOfIncome f = returnReference f := by
  rcases f with ⟨resident, kind, required, wouldBe, form⟩
  cases resident <;> cases kind <;> simp [returnOfIncome, returnReference]

/-- A resident's prescribed form is not a return of income under paragraph (b). -/
example : returnOfIncome ⟨true, .subsection70_2, true, true, true⟩ = false := by decide

/-! ## When the advance payment applies, subsection 122.5(3.1) -/

/-- Less than $50, by cross-multiplication. -/
def lessThanFifty (amount : Amount) : Prop :=
  amount.num < 50 * (amount.den : Int)

instance (amount : Amount) : Decidable (lessThanFifty amount) := by
  unfold lessThanFifty
  infer_instance

theorem belowSmallPayment_eq (amount : Amount) :
    belowSmallPayment amount = decide (lessThanFifty amount) := by
  have threshold : lookupAmount rule_ITA_122_5_3_1.amounts "small-payment threshold" =
      ⟨50, 1⟩ := rfl
  rw [Bool.eq_iff_iff]
  simp [belowSmallPayment, threshold, amountLe, lessThanFifty]

/-- Paragraph (a) for the particular month and paragraph (b) for each
subsequent month. -/
def advanceAppliesReference (particular : Amount) (expectedLater : List Amount) : Bool :=
  decide (lessThanFifty particular ∧ ∀ amount ∈ expectedLater, lessThanFifty amount)

theorem advanceApplies_eq (particular : Amount) (expectedLater : List Amount) :
    advancePaymentApplies particular expectedLater =
      advanceAppliesReference particular expectedLater := by
  rw [Bool.eq_iff_iff]
  simp [advancePaymentApplies, advanceAppliesReference, belowSmallPayment_eq, List.all_eq_true]

/-- An amount of exactly $50 does not meet the test. -/
example : advancePaymentApplies ⟨4999, 100⟩ [⟨50, 1⟩] = false := by decide
example : advancePaymentApplies ⟨4999, 100⟩ [⟨4999, 100⟩, ⟨0, 1⟩] = true := by decide

/-! ## The advance payment, subsection 122.5(3.2) -/

theorem amountAdd_assoc (a b c : Amount) :
    amountAdd (amountAdd a b) c = amountAdd a (amountAdd b c) := by
  simp only [amountAdd, Amount.mk.injEq, Int.natCast_mul]
  constructor
  · grind
  · exact Nat.mul_assoc _ _ _

theorem amountAdd_comm (a b : Amount) : amountAdd a b = amountAdd b a := by
  simp only [amountAdd, Amount.mk.injEq]
  exact ⟨Int.add_comm _ _, Nat.mul_comm _ _⟩

instance : Std.Associative amountAdd := ⟨amountAdd_assoc⟩
instance : Std.Commutative amountAdd := ⟨amountAdd_comm⟩

theorem amountAdd_nil (a : Amount) : amountAdd a ⟨0, 1⟩ = a := by
  cases a
  simp [amountAdd]

/-- The total of a list of amounts. -/
def totalOf : List Amount → Amount
  | [] => ⟨0, 1⟩
  | amount :: rest => amountAdd amount (totalOf rest)

/-- With the subsection applying, the total of what subsection (3) would
deem paid in the particular month and each subsequent month, plus the same
total for subsection (3.005). Otherwise the particular month's own amounts. -/
def advancePaymentReference (applies : Bool) (particular : MonthAmounts)
    (later : List MonthAmounts) : Amount :=
  if applies = true then
    amountAdd (totalOf ((particular :: later).map (·.under3)))
      (totalOf ((particular :: later).map (·.under3005)))
  else amountAdd particular.under3 particular.under3005

private theorem foldl_total (paid : Amount) (later : List MonthAmounts) :
    later.foldl (fun paid m => amountAdd paid m.total) paid =
      amountAdd paid
        (amountAdd (totalOf (later.map (·.under3))) (totalOf (later.map (·.under3005)))) := by
  induction later generalizing paid with
  | nil => simp [totalOf, amountAdd_nil]
  | cons m rest ih =>
    simp only [List.foldl_cons, List.map_cons, totalOf]
    rw [ih]
    simp only [MonthAmounts.total]
    ac_rfl

theorem advancePayment_eq (applies : Bool) (particular : MonthAmounts)
    (later : List MonthAmounts) :
    advancePayment applies particular later =
      advancePaymentReference applies particular later := by
  cases applies
  · simp [advancePayment, advancePaymentReference, MonthAmounts.total]
  · simp only [advancePayment, advancePaymentReference, if_true, List.map_cons, totalOf]
    rw [foldl_total]
    simp only [MonthAmounts.total]
    ac_rfl

/-- With the subsection applying, each subsequent month keeps its place and
holds nil under both subsections. Otherwise nothing changes. -/
def laterMonthsReference (applies : Bool) (later : List MonthAmounts) : List MonthAmounts :=
  if applies = true then List.replicate later.length ⟨⟨0, 1⟩, ⟨0, 1⟩⟩ else later

theorem laterMonths_eq (applies : Bool) (later : List MonthAmounts) :
    laterMonthPayments applies later = laterMonthsReference applies later := by
  cases applies
  · simp [laterMonthPayments, laterMonthsReference]
  · induction later with
    | nil => rfl
    | cons m rest ih =>
      simp only [laterMonthPayments, laterMonthsReference, if_true, List.map_cons,
        List.length_cons, List.replicate_succ, Amount.ofInt] at ih ⊢
      rw [ih]

/-- With the subsection applying, the subsequent months together hold nil,
so the advance payment is not paid a second time. -/
theorem later_months_hold_nothing (later : List MonthAmounts) :
    totalOf ((laterMonthPayments true later).map (·.total)) = ⟨0, 1⟩ := by
  induction later with
  | nil => rfl
  | cons m rest ih =>
    simp only [laterMonthPayments, List.map_cons, if_true, totalOf] at ih ⊢
    rw [ih]
    rfl

/-- Three months of $40 under subsection (3.005) become one payment of $120. -/
example :
    advancePayment true ⟨⟨0, 1⟩, ⟨40, 1⟩⟩ [⟨⟨0, 1⟩, ⟨40, 1⟩⟩, ⟨⟨0, 1⟩, ⟨40, 1⟩⟩] = ⟨120, 1⟩ := by
  decide

/-! ## Months specified, subsection 122.5(4) -/

/-- July and October of the following year, January and April of the year
after that. -/
def specifiedReference (taxYear : Nat) (m : CalendarMonth) : Bool :=
  decide ((m.year = taxYear + 1 ∧ (m.month = .july ∨ m.month = .october)) ∨
    (m.year = taxYear + 2 ∧ (m.month = .january ∨ m.month = .april)))

theorem specified_eq (taxYear : Nat) (m : CalendarMonth) :
    isSpecifiedMonth taxYear m = specifiedReference taxYear m := by
  rcases m with ⟨year, month⟩
  rw [Bool.eq_iff_iff]
  simp [isSpecifiedMonth, specifiedMonths, specifiedReference, CalendarMonth.mk.injEq]
  constructor
  · rintro (h | h | h | h) <;> simp [h]
  · rintro (⟨h, h' | h'⟩ | ⟨h, h' | h'⟩) <;> simp [h, h']

/-- The four months for one taxation year fall in order, three months apart. -/
example : (specifiedMonths 2024).map (·.index) = [24306, 24309, 24312, 24315] := by decide

/-! ## Months specified in subsection (3.005), subsection 122.5(4.5) -/

/-- The twenty months as the subsection lists them. -/
def listed3005 : List CalendarMonth :=
  [⟨2026, .july⟩, ⟨2026, .october⟩, ⟨2027, .january⟩, ⟨2027, .april⟩,
    ⟨2027, .july⟩, ⟨2027, .october⟩, ⟨2028, .january⟩, ⟨2028, .april⟩,
    ⟨2028, .july⟩, ⟨2028, .october⟩, ⟨2029, .january⟩, ⟨2029, .april⟩,
    ⟨2029, .july⟩, ⟨2029, .october⟩, ⟨2030, .january⟩, ⟨2030, .april⟩,
    ⟨2030, .july⟩, ⟨2030, .october⟩, ⟨2031, .january⟩, ⟨2031, .april⟩]

theorem months3005_listed : months3005 = listed3005 := by decide

/-- For a listed month, the immediately preceding taxation year if the month
is July or October and the second preceding taxation year if it is January
or April. -/
def taxationYear3005Reference (m : CalendarMonth) : Option Nat :=
  if m ∈ listed3005 then
    if m.month = .july ∨ m.month = .october then some (m.year - 1) else some (m.year - 2)
  else none

theorem taxationYear3005_eq (m : CalendarMonth) :
    taxationYearFor3005 m = taxationYear3005Reference m := by
  simp [taxationYearFor3005, taxationYear3005Reference, months3005_listed]

/-- Every listed month is January, April, July or October. -/
theorem listed_month_names (m : CalendarMonth) (listed : m ∈ listed3005) :
    m.month = .january ∨ m.month = .april ∨ m.month = .july ∨ m.month = .october := by
  simp [listed3005] at listed
  rcases listed with h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h |
    h | h <;> simp [h]

/-- Subsection (4.5) names the same taxation year that the general schedule
in subsection (4) would give for each of its months. -/
theorem listed_months_follow_general_schedule (m : CalendarMonth) (taxYear : Nat)
    (found : taxationYearFor3005 m = some taxYear) : isSpecifiedMonth taxYear m = true := by
  rw [taxationYear3005_eq] at found
  unfold taxationYear3005Reference at found
  by_cases listed : m ∈ listed3005
  · simp only [listed, if_true] at found
    simp [listed3005] at listed
    rcases listed with h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h |
      h | h <;> subst h <;> simp at found <;> subst found <;> decide
  · simp [listed] at found

/-! ## Subsection (3) amount in those months, subsection 122.5(4.6) -/

/-- Nil in a month listed in subsection (4.5). Unchanged in any other month. -/
def amountUnder3Reference (m : CalendarMonth) (amountUnder3 : Amount) : Amount :=
  if m ∈ listed3005 then ⟨0, 1⟩ else amountUnder3

theorem amountUnder3_eq (m : CalendarMonth) (amountUnder3 : Amount) :
    amountUnder3After46 m amountUnder3 = amountUnder3Reference m amountUnder3 := by
  simp [amountUnder3After46, amountUnder3Reference, months3005_listed, Amount.ofInt]

example : amountUnder3After46 ⟨2026, .april⟩ ⟨100, 1⟩ = ⟨100, 1⟩ := by decide
example : amountUnder3After46 ⟨2026, .july⟩ ⟨100, 1⟩ = ⟨0, 1⟩ := by decide
example : amountUnder3After46 ⟨2031, .july⟩ ⟨100, 1⟩ = ⟨100, 1⟩ := by decide

/-! ## Only one eligible individual, subsection 122.5(5) -/

/-- Each individual stays eligible unless the subsection applies and the
Minister designates the other. -/
def oneEligibleReference (f : CoupleFindings) : Bool × Bool :=
  (decide (f.firstWouldBeEligible = true ∧
      (f.qualifiedRelations = true ∧ f.secondWouldBeEligible = true →
        f.ministerDesignatesFirst = true)),
    decide (f.secondWouldBeEligible = true ∧
      (f.qualifiedRelations = true ∧ f.firstWouldBeEligible = true →
        f.ministerDesignatesFirst = false)))

theorem oneEligible_eq (f : CoupleFindings) :
    eligibleAfterSubsection5 f = oneEligibleReference f := by
  rcases f with ⟨relations, first, second, designatesFirst⟩
  cases relations <;> cases first <;> cases second <;> cases designatesFirst <;> rfl

/-- Two individuals who are each other's qualified relation are never both
eligible individuals. -/
theorem never_both_eligible (f : CoupleFindings) (relations : f.qualifiedRelations = true) :
    ¬((eligibleAfterSubsection5 f).1 = true ∧ (eligibleAfterSubsection5 f).2 = true) := by
  rcases f with ⟨relations', first, second, designatesFirst⟩
  cases relations' <;> cases first <;> cases second <;> cases designatesFirst <;>
    simp_all [eligibleAfterSubsection5]

/-! ## Qualified dependant of two or more individuals, subsection 122.5(6) -/

/-- The opening words: the person would be the qualified dependant of two or
more individuals. -/
def severalClaimants (f : DependantClaimFindings) : Prop :=
  2 ≤ f.claimants.length

/-- An agreement on one of those individuals. -/
def agreementOn (f : DependantClaimFindings) (i : Nat) : Prop :=
  f.agreedOn = some i ∧ i ∈ f.claimants

def noAgreement (f : DependantClaimFindings) : Prop :=
  ∀ i, ¬agreementOn f i

/-- A claimant who is an eligible individual within the meaning of section 122.6. -/
def someEligibleClaimant (f : DependantClaimFindings) : Prop :=
  ∃ i ∈ f.claimants, i ∈ f.eligible1226

instance (f : DependantClaimFindings) : Decidable (severalClaimants f) := by
  unfold severalClaimants
  infer_instance

instance (f : DependantClaimFindings) : Decidable (noAgreement f) :=
  decidable_of_iff (agreedClaimant f = none) (by
    unfold noAgreement agreementOn agreedClaimant
    cases h : f.agreedOn <;> simp [Option.filter])

instance (f : DependantClaimFindings) : Decidable (someEligibleClaimant f) := by
  unfold someEligibleClaimant
  infer_instance

/-- Paragraph (a): the one individual on whom those individuals agree. -/
def byAgreementReference (f : DependantClaimFindings) : Option (List Nat) :=
  match f.agreedOn with
  | some i => if severalClaimants f ∧ i ∈ f.claimants then some [i] else none
  | none => none

theorem byAgreement_eq (f : DependantClaimFindings) :
    dependantByAgreement f = byAgreementReference f := by
  unfold dependantByAgreement byAgreementReference subsection6Applies agreedClaimant
    severalClaimants
  cases h : f.agreedOn with
  | none => simp
  | some i =>
    by_cases several : 2 ≤ f.claimants.length <;> by_cases member : i ∈ f.claimants <;>
      simp [Option.filter, several, member]

/-- Paragraph (b): absent agreement, the claimants who are section 122.6
eligible individuals, if there are any. -/
def byEligibilityReference (f : DependantClaimFindings) : Option (List Nat) :=
  if severalClaimants f ∧ noAgreement f ∧ someEligibleClaimant f then
    some (f.claimants.filter fun i => decide (i ∈ f.eligible1226))
  else none

/-- Paragraph (c): in any other case, only the individual the Minister
designates. -/
def byDesignationReference (f : DependantClaimFindings) : Option (List Nat) :=
  if severalClaimants f ∧ noAgreement f ∧ ¬someEligibleClaimant f then
    some [f.ministerDesignates]
  else none

private theorem agreed_none_iff (f : DependantClaimFindings) :
    (agreedClaimant f).isNone = true ↔ noAgreement f := by
  unfold noAgreement agreementOn agreedClaimant
  cases h : f.agreedOn <;> simp [Option.filter]

private theorem eligible_empty_iff (f : DependantClaimFindings) :
    (eligibleClaimants f).isEmpty = true ↔ ¬someEligibleClaimant f := by
  simp [eligibleClaimants, someEligibleClaimant, List.isEmpty_iff, List.filter_eq_nil_iff]

private theorem applies_eq (f : DependantClaimFindings) :
    subsection6Applies f = decide (severalClaimants f) := by
  simp [subsection6Applies, severalClaimants]

private theorem agreed_none_eq (f : DependantClaimFindings) :
    (agreedClaimant f).isNone = decide (noAgreement f) := by
  rw [Bool.eq_iff_iff, decide_eq_true_iff]
  exact agreed_none_iff f

private theorem eligible_empty_eq (f : DependantClaimFindings) :
    (eligibleClaimants f).isEmpty = decide (¬someEligibleClaimant f) := by
  rw [Bool.eq_iff_iff, decide_eq_true_iff]
  exact eligible_empty_iff f

theorem byEligibility_eq (f : DependantClaimFindings) :
    dependantByEligibility f = byEligibilityReference f := by
  unfold dependantByEligibility byEligibilityReference
  rw [applies_eq, agreed_none_eq, eligible_empty_eq]
  by_cases several : severalClaimants f <;> by_cases agreement : noAgreement f <;>
    by_cases eligible : someEligibleClaimant f <;>
    simp [several, agreement, eligible, eligibleClaimants]

theorem byDesignation_eq (f : DependantClaimFindings) :
    dependantByDesignation f = byDesignationReference f := by
  unfold dependantByDesignation byDesignationReference
  rw [applies_eq, agreed_none_eq, eligible_empty_eq]
  by_cases several : severalClaimants f <;> by_cases agreement : noAgreement f <;>
    by_cases eligible : someEligibleClaimant f <;> simp [several, agreement, eligible]

/-- Under the input contract of the interpretation bundle, every supplied
section 122.6 eligible individual is one of the claimants. The claimants'
filter then keeps exactly the supplied eligible individuals. Lemma suggested
in review by @cnghockey. -/
theorem eligible_members (f : DependantClaimFindings)
    (h : ∀ i ∈ f.eligible1226, i ∈ f.claimants) (i : Nat) :
    i ∈ eligibleClaimants f ↔ i ∈ f.eligible1226 := by
  simp only [eligibleClaimants, List.mem_filter, List.contains_iff_mem]
  exact ⟨And.right, fun hi => ⟨h i hi, hi⟩⟩

/-- Under the same contract, paragraph (b) has someone to name exactly when
some eligible individual is supplied, so paragraph (c) is reached only when
none is. -/
theorem someEligible_iff_ne_nil (f : DependantClaimFindings)
    (h : ∀ i ∈ f.eligible1226, i ∈ f.claimants) :
    someEligibleClaimant f ↔ f.eligible1226 ≠ [] := by
  constructor
  · rintro ⟨i, -, hi⟩ empty
    simp [empty] at hi
  · intro nonempty
    obtain ⟨i, hi⟩ := List.exists_mem_of_ne_nil _ nonempty
    exact ⟨i, h i hi, hi⟩

/-- Where the subsection applies, exactly one of its three paragraphs governs. -/
theorem one_paragraph_governs (f : DependantClaimFindings) (several : severalClaimants f) :
    ((byAgreementReference f).isSome ∧ (byEligibilityReference f).isNone ∧
        (byDesignationReference f).isNone) ∨
      ((byAgreementReference f).isNone ∧ (byEligibilityReference f).isSome ∧
        (byDesignationReference f).isNone) ∨
      ((byAgreementReference f).isNone ∧ (byEligibilityReference f).isNone ∧
        (byDesignationReference f).isSome) := by
  by_cases agreement : noAgreement f
  · have none : byAgreementReference f = none := by
      unfold byAgreementReference
      cases h : f.agreedOn with
      | none => rfl
      | some i =>
        have notMember : i ∉ f.claimants := fun member => agreement i ⟨h, member⟩
        simp [notMember]
    by_cases eligible : someEligibleClaimant f <;>
      simp [none, byEligibilityReference, byDesignationReference, several, agreement, eligible]
  · have ⟨i, agreed, member⟩ : ∃ i, agreementOn f i := Classical.not_forall_not.mp agreement
    have found : byAgreementReference f = some [i] := by
      simp [byAgreementReference, agreed, member, several]
    simp [found, byEligibilityReference, byDesignationReference, agreement]

/-- Paragraph (b) can leave the person a qualified dependant of two
individuals, as with two section 122.6 eligible parents. -/
example : dependantByEligibility ⟨[1, 2, 3], none, [1, 2], 3⟩ = some [1, 2] := by decide
example : dependantByAgreement ⟨[1, 2], some 2, [1], 1⟩ = some [2] := by decide
example : dependantByDesignation ⟨[1, 2], none, [], 2⟩ = some [2] := by decide

/-! ## Notification to the Minister, subsection 122.5(6.1) -/

/-- Paragraphs (a) to (c). The subsection lists no event of becoming an
eligible individual or a qualified dependant. -/
def noticeRequiredReference (event : StatusEvent) : Prop :=
  event = .ceasesEligibleIndividual ∨
    (event = .becomesQualifiedRelation ∨ event = .ceasesQualifiedRelation) ∨
    event = .ceasesQualifiedDependant false

instance (event : StatusEvent) : Decidable (noticeRequiredReference event) := by
  unfold noticeRequiredReference
  infer_instance

/-- The month following a month, with December followed by January of the
next year. -/
def monthFollowing (m : CalendarMonth) : CalendarMonth :=
  match m.month with
  | .january => ⟨m.year, .february⟩ | .february => ⟨m.year, .march⟩
  | .march => ⟨m.year, .april⟩ | .april => ⟨m.year, .may⟩
  | .may => ⟨m.year, .june⟩ | .june => ⟨m.year, .july⟩
  | .july => ⟨m.year, .august⟩ | .august => ⟨m.year, .september⟩
  | .september => ⟨m.year, .october⟩ | .october => ⟨m.year, .november⟩
  | .november => ⟨m.year, .december⟩ | .december => ⟨m.year + 1, .january⟩

/-- One month is no later than another. -/
def notAfter (a b : CalendarMonth) : Prop :=
  a.year < b.year ∨ (a.year = b.year ∧ a.month.ordinal ≤ b.month.ordinal)

instance (a b : CalendarMonth) : Decidable (notAfter a b) := by
  unfold notAfter
  infer_instance

/-- The duty is met where no listed event occurred, or where notice was
given in a month no later than the month following the month of the event. -/
def noticeDutyReference (event : StatusEvent) (eventMonth : CalendarMonth)
    (notice : Option CalendarMonth) : Bool :=
  decide (¬noticeRequiredReference event ∨
    ∃ noticeMonth, notice = some noticeMonth ∧ notAfter noticeMonth (monthFollowing eventMonth))

theorem noticeRequired_eq (event : StatusEvent) :
    noticeRequired event = decide (noticeRequiredReference event) := by
  rcases event with _ | _ | _ | _ | _ | ⟨_ | _⟩ <;> rfl

theorem ordinal_lt_twelve (month : MonthName) : month.ordinal < 12 := by
  cases month <;> decide

theorem noticeInTime_eq (eventMonth noticeMonth : CalendarMonth) :
    noticeInTime eventMonth noticeMonth =
      decide (notAfter noticeMonth (monthFollowing eventMonth)) := by
  rcases eventMonth with ⟨year, month⟩
  rcases noticeMonth with ⟨noticeYear, noticeName⟩
  have bound := ordinal_lt_twelve noticeName
  rw [Bool.eq_iff_iff]
  simp only [noticeInTime, notAfter, CalendarMonth.index, decide_eq_true_iff]
  generalize noticeName.ordinal = k at bound ⊢
  cases month <;> simp [monthFollowing, MonthName.ordinal] <;> omega

theorem noticeDuty_eq (event : StatusEvent) (eventMonth : CalendarMonth)
    (notice : Option CalendarMonth) :
    noticeDutyMet event eventMonth notice = noticeDutyReference event eventMonth notice := by
  rw [Bool.eq_iff_iff]
  cases notice <;>
    simp [noticeDutyMet, noticeDutyReference, noticeRequired_eq, noticeInTime_eq]

/-- An event in December leaves until the end of January. -/
example : noticeDutyMet .ceasesEligibleIndividual ⟨2026, .december⟩ (some ⟨2027, .january⟩) =
    true := by decide
example : noticeDutyMet .ceasesEligibleIndividual ⟨2026, .december⟩ (some ⟨2027, .february⟩) =
    false := by decide
/-- A qualified dependant who turns 19 calls for no notice. -/
example : noticeDutyMet (.ceasesQualifiedDependant true) ⟨2026, .march⟩ none = true := by decide
example : noticeDutyMet (.ceasesQualifiedDependant false) ⟨2026, .march⟩ none = false := by
  decide

end CaLaw.Semantics.GstCreditStatus
