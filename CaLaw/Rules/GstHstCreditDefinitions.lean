import CaLaw.Rules.GstHstCreditStatus

/-!
Evaluators for the remaining definitions and deeming rules of the GST/HST
credit block. Each takes supplied findings and adds little structure of its
own. They are kept apart from the evaluators in `GstHstCreditStatus`.
-/

namespace CaLaw.Rules.GstHstCredit

/-! ## Cohabiting spouse and qualified relation (subsection 122.5(1)) -/

/-- Subsection 122.5(1) gives the term the meaning assigned by section 122.6. -/
def cohabitingSpouse1225 (f : CohabitingFindings) : Bool :=
  cohabitingSpouse f

/-- Whether a person is the individual's qualified relation. The findings
are those at the beginning of the specified month. -/
def qualifiedRelation (atBeginningOfMonth : CohabitingFindings) : Bool :=
  cohabitingSpouse1225 atBeginningOfMonth

/-! ## Child of a taxpayer (subsection 252(1)) -/

/-- Findings about a person and a taxpayer. -/
structure ChildFindings where
  childInOrdinarySense : Bool
  taxpayerIsLegalParent : Bool
  whollyDependentOnTaxpayer : Bool
  taxpayerHasCustodyAndControl : Bool
  taxpayerHadCustodyImmediatelyBefore19 : Bool
  childOfSpouseOrPartner : Bool
  spouseOrPartnerOfChild : Bool
  deriving DecidableEq, Repr

/-- The ordinary meaning, extended by paragraphs (a), (b), (c) and (e). -/
def childOfTaxpayer (f : ChildFindings) : Bool :=
  f.childInOrdinarySense || f.taxpayerIsLegalParent ||
    (f.whollyDependentOnTaxpayer &&
      (f.taxpayerHasCustodyAndControl || f.taxpayerHadCustodyImmediatelyBefore19)) ||
    f.childOfSpouseOrPartner || f.spouseOrPartnerOfChild

/-! ## Months fixed for single payments (subsections 122.5(4.1) to (4.4)) -/

/-- May 2020, or an earlier month the Minister designates. -/
def month3001 (designated : Option CalendarMonth) : CalendarMonth :=
  match designated with
  | some m => if m.index < (CalendarMonth.mk 2020 .may).index then m else ⟨2020, .may⟩
  | none => ⟨2020, .may⟩

/-- Whether a month and a taxation year are those fixed for subsection (3.001). -/
def fixedFor3001 (designated : Option CalendarMonth) (m : CalendarMonth) (taxYear : Nat) : Bool :=
  m == month3001 designated && taxYear == 2018

def fixedFor3002 (m : CalendarMonth) (taxYear : Nat) : Bool :=
  m == ⟨2022, .october⟩ && taxYear == 2021

def fixedFor3003 (m : CalendarMonth) (taxYear : Nat) : Bool :=
  m == ⟨2023, .january⟩ && taxYear == 2021

def fixedFor3004 (m : CalendarMonth) (taxYear : Nat) : Bool :=
  m == ⟨2026, .january⟩ && taxYear == 2024

/-! ## Income of non-residents and bankrupts (subsections 122.5(6.2) and (7)) -/

/-- The income used for section 122.5. -/
def incomeForSection (nonResidentAtAnyTime : Bool) (income incomeAsIfResident : Amount) : Amount :=
  if nonResidentAtAnyTime then incomeAsIfResident else income

/-- The income for the taxation year in which the individual becomes
bankrupt takes in the income for the taxation year that began on January 1. -/
def incomeWithBankruptcy (becameBankrupt : Bool) (income incomeFromJanuary1 : Amount) : Amount :=
  if becameBankrupt then amountAdd income incomeFromJanuary1 else income

end CaLaw.Rules.GstHstCredit
