import CaLaw.Rules.GstHstCreditDefinitions
import CaLaw.Semantics.GstCreditStatus

/-!
References for the remaining definitions and deeming rules of the GST/HST
credit block. These proofs are thin: each shows only that the evaluator asks
for the findings the provision names and combines them as the text does.
-/

namespace CaLaw.Semantics.GstCreditDefinitions

open CaLaw.Rules CaLaw.Rules.GstHstCredit CaLaw.Semantics.GstCreditStatus

/-! ## Cohabiting spouse or common-law partner, subsection 122.5(1) -/

/-- The meaning assigned by section 122.6, restated. -/
def cohabiting1225Reference (f : CohabitingFindings) : Bool :=
  decide (f.spouseOrPartner = true ∧
    ¬(f.livingApart = true ∧ f.apartBecauseOfBreakdown = true ∧ 90 ≤ f.apartPeriodDays))

theorem cohabiting1225_eq (f : CohabitingFindings) :
    cohabitingSpouse1225 f = cohabiting1225Reference f :=
  cohabiting_eq f

/-! ## Qualified relation, subsection 122.5(1) -/

/-- The person who, at the beginning of the specified month, is the
individual's cohabiting spouse or common-law partner. -/
def qualifiedRelationReference (atBeginningOfMonth : CohabitingFindings) : Bool :=
  cohabiting1225Reference atBeginningOfMonth

theorem qualifiedRelation_eq (atBeginningOfMonth : CohabitingFindings) :
    qualifiedRelation atBeginningOfMonth = qualifiedRelationReference atBeginningOfMonth :=
  cohabiting_eq atBeginningOfMonth

/-- A spouse living apart for 60 days at the beginning of the month is still
the qualified relation. -/
example : qualifiedRelation ⟨true, true, true, 60⟩ = true := by decide

/-! ## Child of a taxpayer, subsection 252(1) -/

/-- Paragraph (b): wholly dependent, with custody and control now or
immediately before the person attained 19. -/
def paragraphB (f : ChildFindings) : Prop :=
  f.whollyDependentOnTaxpayer = true ∧
    (f.taxpayerHasCustodyAndControl = true ∨ f.taxpayerHadCustodyImmediatelyBefore19 = true)

instance (f : ChildFindings) : Decidable (paragraphB f) := by
  unfold paragraphB
  infer_instance

/-- The words include the four extensions and keep the ordinary meaning. -/
def childReference (f : ChildFindings) : Bool :=
  decide (f.childInOrdinarySense = true ∨ f.taxpayerIsLegalParent = true ∨ paragraphB f ∨
    f.childOfSpouseOrPartner = true ∨ f.spouseOrPartnerOfChild = true)

theorem child_eq (f : ChildFindings) : childOfTaxpayer f = childReference f := by
  rw [Bool.eq_iff_iff]
  simp [childOfTaxpayer, childReference, paragraphB, or_assoc]

/-- Dependency without custody and control does not meet paragraph (b). -/
example : childOfTaxpayer ⟨false, false, true, false, false, false, false⟩ = false := by decide
example : childOfTaxpayer ⟨false, false, true, false, true, false, false⟩ = true := by decide

/-! ## Months fixed for single payments, subsections 122.5(4.1) to (4.4) -/

/-- A month earlier than May 2020. -/
def beforeMay2020 (m : CalendarMonth) : Prop :=
  m.year < 2020 ∨ (m.year = 2020 ∧ m.month.ordinal < 4)

instance (m : CalendarMonth) : Decidable (beforeMay2020 m) := by
  unfold beforeMay2020
  infer_instance

/-- An earlier month the Minister designated, if there is one. Otherwise May
2020. The taxation year is 2018. -/
def fixed3001Reference (designated : Option CalendarMonth) (m : CalendarMonth)
    (taxYear : Nat) : Bool :=
  decide (taxYear = 2018 ∧
    ((∃ earlier, designated = some earlier ∧ beforeMay2020 earlier ∧ m = earlier) ∨
      ((∀ earlier, designated = some earlier → ¬beforeMay2020 earlier) ∧
        m = ⟨2020, .may⟩)))

theorem index_before_may (m : CalendarMonth) :
    m.index < (CalendarMonth.mk 2020 .may).index ↔ beforeMay2020 m := by
  rcases m with ⟨year, month⟩
  have bound := ordinal_lt_twelve month
  show 12 * year + month.ordinal < 12 * 2020 + 4 ↔
    (year < 2020 ∨ (year = 2020 ∧ month.ordinal < 4))
  generalize month.ordinal = k at bound ⊢
  omega

theorem fixed3001_eq (designated : Option CalendarMonth) (m : CalendarMonth) (taxYear : Nat) :
    fixedFor3001 designated m taxYear = fixed3001Reference designated m taxYear := by
  rw [Bool.eq_iff_iff]
  cases designated with
  | none => simp [fixedFor3001, month3001, fixed3001Reference, and_comm]
  | some earlier =>
    by_cases before : beforeMay2020 earlier
    · simp [fixedFor3001, month3001, fixed3001Reference, index_before_may, before, and_comm]
    · simp [fixedFor3001, month3001, fixed3001Reference, index_before_may, before, and_comm]

def fixed3002Reference (m : CalendarMonth) (taxYear : Nat) : Bool :=
  decide (m.year = 2022 ∧ m.month = .october ∧ taxYear = 2021)

def fixed3003Reference (m : CalendarMonth) (taxYear : Nat) : Bool :=
  decide (m.year = 2023 ∧ m.month = .january ∧ taxYear = 2021)

def fixed3004Reference (m : CalendarMonth) (taxYear : Nat) : Bool :=
  decide (m.year = 2026 ∧ m.month = .january ∧ taxYear = 2024)

theorem fixed3002_eq (m : CalendarMonth) (taxYear : Nat) :
    fixedFor3002 m taxYear = fixed3002Reference m taxYear := by
  rcases m with ⟨year, month⟩
  rw [Bool.eq_iff_iff]
  simp [fixedFor3002, fixed3002Reference, and_assoc]

theorem fixed3003_eq (m : CalendarMonth) (taxYear : Nat) :
    fixedFor3003 m taxYear = fixed3003Reference m taxYear := by
  rcases m with ⟨year, month⟩
  rw [Bool.eq_iff_iff]
  simp [fixedFor3003, fixed3003Reference, and_assoc]

theorem fixed3004_eq (m : CalendarMonth) (taxYear : Nat) :
    fixedFor3004 m taxYear = fixed3004Reference m taxYear := by
  rcases m with ⟨year, month⟩
  rw [Bool.eq_iff_iff]
  simp [fixedFor3004, fixed3004Reference, and_assoc]

/-- The months fixed by subsections (4.2), (4.3) and (4.4) are also months
the general schedule in subsection (4) specifies for the same taxation year. -/
theorem fixed3002_in_general_schedule (m : CalendarMonth) (taxYear : Nat)
    (fixed : fixedFor3002 m taxYear = true) : isSpecifiedMonth taxYear m = true := by
  simp [fixedFor3002] at fixed
  rcases fixed with ⟨rfl, rfl⟩
  decide

theorem fixed3003_in_general_schedule (m : CalendarMonth) (taxYear : Nat)
    (fixed : fixedFor3003 m taxYear = true) : isSpecifiedMonth taxYear m = true := by
  simp [fixedFor3003] at fixed
  rcases fixed with ⟨rfl, rfl⟩
  decide

theorem fixed3004_in_general_schedule (m : CalendarMonth) (taxYear : Nat)
    (fixed : fixedFor3004 m taxYear = true) : isSpecifiedMonth taxYear m = true := by
  simp [fixedFor3004] at fixed
  rcases fixed with ⟨rfl, rfl⟩
  decide

/-- May 2020 is outside the general schedule for the 2018 taxation year, so
subsection (4.1) adds a month. -/
example : isSpecifiedMonth 2018 ⟨2020, .may⟩ = false := by decide
example : fixedFor3001 (some ⟨2020, .april⟩) ⟨2020, .april⟩ 2018 = true := by decide
example : fixedFor3001 (some ⟨2020, .june⟩) ⟨2020, .may⟩ 2018 = true := by decide

/-! ## Non-residents and part-year residents, subsection 122.5(6.2) -/

/-- For a person non-resident at any time in the year, the income the
person would have had if resident in Canada throughout the year. -/
def incomeForSectionReference (nonResidentAtAnyTime : Bool)
    (income incomeAsIfResident : Amount) : Amount :=
  match nonResidentAtAnyTime with
  | true => incomeAsIfResident
  | false => income

theorem incomeForSection_eq (nonResidentAtAnyTime : Bool) (income incomeAsIfResident : Amount) :
    incomeForSection nonResidentAtAnyTime income incomeAsIfResident =
      incomeForSectionReference nonResidentAtAnyTime income incomeAsIfResident := by
  cases nonResidentAtAnyTime <;> rfl

/-! ## Effect of bankruptcy, subsection 122.5(7) -/

/-- The income for the year from January 1 is counted together with the
income for the taxation year in which the individual becomes bankrupt. -/
def bankruptcyReference (becameBankrupt : Bool) (income incomeFromJanuary1 : Amount) : Amount :=
  match becameBankrupt with
  | true => amountAdd incomeFromJanuary1 income
  | false => income

theorem bankruptcy_eq (becameBankrupt : Bool) (income incomeFromJanuary1 : Amount) :
    incomeWithBankruptcy becameBankrupt income incomeFromJanuary1 =
      bankruptcyReference becameBankrupt income incomeFromJanuary1 := by
  cases becameBankrupt
  · rfl
  · simp [incomeWithBankruptcy, bankruptcyReference, amountAdd_comm]

example : incomeWithBankruptcy true ⟨12000, 1⟩ ⟨9000, 1⟩ = ⟨21000, 1⟩ := by decide

end CaLaw.Semantics.GstCreditDefinitions
