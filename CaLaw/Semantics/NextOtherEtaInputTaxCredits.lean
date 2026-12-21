import CaLaw.Rules.EtaInputTaxCredits
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherEtaInputTaxCredits
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_ITC_123_AMOUNT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_AMOUNT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “amount” means money, property, or a service, expressed in terms of the amount of money or the value in terms of money of the property or service." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_AMOUNT, and_assoc]

end rule_ITC_123_AMOUNT

namespace rule_ITC_123_ASSESSMENT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_ASSESSMENT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “assessment” means an assessment under Part IX and includes a reassessment under Part IX." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_ASSESSMENT, and_assoc]

end rule_ITC_123_ASSESSMENT

namespace rule_ITC_123_BTC_A

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_BTC_A.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_BTC_A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "except where paragraph (b) applies (property brought into a participating province under s. 220.05)" = true ∧
    x.premise "A = sum of (i)-(v): actual tax on last acquisition/importation and improvements, notional s. 165 and ss. 218/218.1/Div. IV.1 tax, plus SLFI D × E × F / G amounts" = true ∧
    x.premise "B = sum of (i)-(iv): exempt tax under other Acts, SLFI s. 165(2)/212.1 tax, and non-ITC rebates/refunds/remissions recoverable" = true ∧
    x.premise "C = lesser(1, H/I) where H = FMV at particular time and I = original consideration/s. 215 value plus subsequent improvements" = true ∧
    x.defeats "123(1)" = false ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “basic tax content” at a particular time of property of a person means, under paragraph (a) (except where paragraph (b) applies for property brought into a participating province), (A - B) × C (floored at nil by section 125), where A is the total of (i) tax payable on last acquisition/importation, (ii) tax payable on subsequent improvements, (iii) notional s. 165 tax absent s. 153(4)/167/167.11/exclusive commercial use, (iv) notional ss. 218/218.1/Div. IV.1 tax absent exclusive commercial use, and (v) SLFI D × E × F / G adjustments; B is the total of exempt tax, SLFI provincial tax under s. 165(2)/212.1, and non-ITC rebates/refunds/remissions recoverable (or that would have been recoverable if acquired exclusively for non-commercial activities); and C is the lesser of 1 and the ratio H/I (FMV at the particular time divided by total original consideration/s. 215 value plus subsequent improvement consideration/value). Note: the ratio H/I is passed as variable fmvToCostRatio because Expr does not divide by a variable." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_BTC_A, and_assoc]

end rule_ITC_123_BTC_A

namespace rule_ITC_123_BTC_SLFI_5

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_BTC_SLFI_5.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_BTC_SLFI_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "D (and M in para. (b)(vi)) excludes tax that the person was exempt from paying under any other Act or law; M further applies only to tax in J(iii)-(iv) after the property was brought into the participating province" = true ∧
    x.premise "E (and N) is the SLFI provincial percentage under s. 225.2(2) for the taxation year that includes the time the tax became (or would have become) payable" = true ∧
    x.premise "branch (C): 'in any other case' (neither branch (A) nor branch (B) applies), G (and P) = 5%, encoded as 20 × D × E × F" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, for subparagraph (a)(v) of “basic tax content” (branch (C): in any other case, i.e., where neither pre-July 1, 2006 branch (A) nor June 30, 2006–January 1, 2008 branch (B) applies), each SLFI component is D × E × F / G where D is an amount of tax under s. 165(1), s. 212, or s. 218 referred to in A(i)-(iii) (other than tax that the person was exempt from paying under any other Act or law) that became or would have become payable while an SLFI; E is the person's provincial percentage under s. 225.2(2) for the taxation year that includes when that tax became or would have become payable; F is that province's tax rate; and G is 5% (5/100, so dividing by 5% equals multiplying by 20: 20 × D × E × F). Subparagraph (b)(vi) applies the parallel formula M × N × O / P (branch (C): P = 5%) to post-entry s. 165(1)/212/218 tax in J(iii)-(iv) (excluding tax exempt under any other Act or law) payable after the property was brought into the participating province while an SLFI. Note: summation across multiple tax amounts and participating provinces is prose debt." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_BTC_SLFI_5, and_assoc]

end rule_ITC_123_BTC_SLFI_5

namespace rule_ITC_123_BTC_SLFI_6

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_BTC_SLFI_6.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_BTC_SLFI_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "D (and M in para. (b)(vi)) excludes tax exempt under any other Act or law; M applies only to post-entry J(iii)-(iv) tax" = true ∧
    x.premise "E (and N) is the SLFI provincial percentage under s. 225.2(2) for the taxation year that includes when the tax became (or would have become) payable" = true ∧
    x.premise "branch (B): amount is included (or would be included if tax became payable) in s. 225.2(2) A for a reporting period of the SLFI ending after June 30, 2006, but before January 1, 2008 -> G = P = 6%" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, for subparagraph (a)(v) (and parallel subparagraph (b)(vi)) of “basic tax content” under branch (B) (reporting period of the SLFI ending after June 30, 2006, but before January 1, 2008), each SLFI component is D × E × F / G (or M × N × O / P) with G = P = 6% (6/100, so dividing by 6% equals multiplying by 100/6: (100/6) × D × E × F)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_BTC_SLFI_6, and_assoc]

end rule_ITC_123_BTC_SLFI_6

namespace rule_ITC_123_BTC_SLFI_7

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_BTC_SLFI_7.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_BTC_SLFI_7 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "D (and M in para. (b)(vi)) excludes tax exempt under any other Act or law; M applies only to post-entry J(iii)-(iv) tax" = true ∧
    x.premise "E (and N) is the SLFI provincial percentage under s. 225.2(2) for the taxation year that includes when the tax became (or would have become) payable" = true ∧
    x.premise "branch (A): amount is included (or would be included if tax became payable) in s. 225.2(2) A for a reporting period of the SLFI ending before July 1, 2006 -> G = P = 7%" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, for subparagraph (a)(v) (and parallel subparagraph (b)(vi)) of “basic tax content” under branch (A) (reporting period of the SLFI ending before July 1, 2006), each SLFI component is D × E × F / G (or M × N × O / P) with G = P = 7% (7/100, so dividing by 7% equals multiplying by 100/7: (100/7) × D × E × F)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_BTC_SLFI_7, and_assoc]

end rule_ITC_123_BTC_SLFI_7

namespace rule_ITC_123_BTC_B

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_BTC_B.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_BTC_B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "applies if property was brought into a participating province from another province where s. 220.05 tax was payable (or would have been absent exclusive commercial use or statutory exemption)" = true ∧
    x.premise "J includes prior paragraph (a) basic tax content plus s. 220.05 tax, post-entry improvement tax, notional tax, and SLFI M × N × O / P amounts" = true ∧
    x.premise "K = exempt tax, SLFI s. 165(2)/212.1 tax, and recoverable non-ITC rebates/refunds/remissions" = true ∧
    x.premise "L = lesser(1, Q/R) where Q = FMV at particular time and R = s. 220.05(1)/220.06(1)/220.07(3) value plus post-entry improvements" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, under paragraph (b) of “basic tax content”, if the person brought the property into a participating province from another province in circumstances where s. 220.05 tax was payable (or would have been payable absent exclusive commercial use or statutory exemption), the basic tax content is (J - K) × L (floored at nil by section 125), where J is the total of (i) basic tax content under paragraph (a) immediately before bringing in, (ii) s. 220.05 tax on bringing in, (iii) tax on post-bringing-in improvements, (iv)-(v) notional s. 165/220.05/218/218.1/Div. IV.1 tax on the property or improvements, and (vi) SLFI M × N × O / P amounts; K is the total of exempt tax, SLFI s. 165(2)/212.1 tax, and recoverable non-ITC rebates/refunds/remissions; and L is lesser(1, Q/R) (FMV divided by s. 220.05/220.06/220.07 value plus post-bringing-in improvements). Note: Q/R is passed as variable fmvToValueRatio because Expr does not divide by a variable." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_BTC_B, and_assoc]

end rule_ITC_123_BTC_B

namespace rule_ITC_123_BUSINESS

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_BUSINESS.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_BUSINESS x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "excludes an office or employment" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “business” includes a profession, calling, trade, manufacture, or undertaking of any kind whatever (whether or not engaged in for profit), and any regular or continuous activity involving the supply of property by way of lease, licence, or similar arrangement, but excludes an office or employment." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_BUSINESS, and_assoc]

end rule_ITC_123_BUSINESS

namespace rule_ITC_123_CAPITAL_PROPERTY

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_CAPITAL_PROPERTY.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_CAPITAL_PROPERTY x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "excludes Class 12, 14, 14.1, and 44 of Schedule II to the Income Tax Regulations" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “capital property” of a person means property that is (or would be if the person were an Income Tax Act taxpayer) capital property under the Income Tax Act, other than property described in Class 12, 14, 14.1, or 44 of Schedule II to the Income Tax Regulations (external statute/regulations outside this block)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_CAPITAL_PROPERTY, and_assoc]

end rule_ITC_123_CAPITAL_PROPERTY

namespace rule_ITC_123_CARRIER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_CARRIER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “carrier” means a person who supplies a freight transportation service within the meaning of subsection 1(1) of Part VII of Schedule VI (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_CARRIER, and_assoc]

end rule_ITC_123_CARRIER

namespace rule_ITC_123_CHARITY

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_CHARITY.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_CHARITY x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "excludes a public institution" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “charity” means a registered charity or registered Canadian amateur athletic association within the meaning of s. 248(1) of the Income Tax Act, excluding a public institution." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_CHARITY, and_assoc]

end rule_ITC_123_CHARITY

namespace rule_ITC_123_COMMERCIAL_ACTIVITY

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_COMMERCIAL_ACTIVITY.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_COMMERCIAL_ACTIVITY x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) business (excluding no-REOP business by individual, personal trust, or all-individual partnership), except to the extent it involves making exempt supplies" = true ∧
    x.premise "(b) adventure or concern in the nature of trade (same no-REOP and exempt-supply exclusions)" = true ∧
    x.premise "(c) making of a supply (other than an exempt supply) of real property of the person, including anything done in the course of or in connection with it" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “commercial activity” of a person means (a) a business carried on by the person (other than a no-REOP business carried on by an individual, personal trust, or all-individual partnership), except to the extent to which the business involves the making of exempt supplies by the person, (b) an adventure or concern in the nature of trade (with the same no-REOP and exempt-supply exclusions), and (c) the making of a supply (other than an exempt supply) by the person of real property of the person, including anything done in the course of or in connection with making that supply. ('personal trust' in s. 123(1) is outside this block.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_COMMERCIAL_ACTIVITY, and_assoc]

end rule_ITC_123_COMMERCIAL_ACTIVITY

namespace rule_ITC_123_COMMERCIAL_SERVICE

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_COMMERCIAL_SERVICE.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_COMMERCIAL_SERVICE x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "excludes (a) shipping service supplied by a carrier, (b) financial service, and (c) service in connection with a mining activity under s. 188.2(1) in Canada" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “commercial service” in respect of tangible personal property means any service in respect of the property other than (a) a shipping service supplied by a carrier, (b) a financial service, and (c) a service acquired for consumption, use, or supply in the course of or in connection with performing a mining activity (as defined in s. 188.2(1), outside this block) in Canada." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_COMMERCIAL_SERVICE, and_assoc]

end rule_ITC_123_COMMERCIAL_SERVICE

namespace rule_ITC_123_CONSIDERATION

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_CONSIDERATION x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “consideration” includes any amount that is payable for a supply by operation of law." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_CONSIDERATION, and_assoc]

end rule_ITC_123_CONSIDERATION

namespace rule_ITC_123_COURIER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_COURIER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “courier” has the meaning assigned by subsection 2(1) of the Customs Act (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_COURIER, and_assoc]

end rule_ITC_123_COURIER

namespace rule_ITC_123_CREDIT_NOTE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_CREDIT_NOTE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “credit note” means a credit note issued under subsection 232(3) (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_CREDIT_NOTE, and_assoc]

end rule_ITC_123_CREDIT_NOTE

namespace rule_ITC_123_DEBIT_NOTE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_DEBIT_NOTE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “debit note” means a debit note issued under subsection 232(3) (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_DEBIT_NOTE, and_assoc]

end rule_ITC_123_DEBIT_NOTE

namespace rule_ITC_123_EMPLOYEE

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_EMPLOYEE.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_EMPLOYEE x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "EN/FR divergence: EN 'employee includes an officer' vs. FR 'Est assimilée à un salarié la personne qui reçoit un traitement, une rémunération ou toute autre rétribution'" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “employee” includes an officer. EN/FR divergence (R. v. Daoust): French (« salarié ») does not mention « cadre » and instead assimilates any person receiving salary, remuneration, or other compensation (« Est assimilée à un salarié la personne qui reçoit un traitement, une rémunération ou toute autre rétribution »); the narrower English officer-inclusion text is encoded here." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_EMPLOYEE, and_assoc]

end rule_ITC_123_EMPLOYEE

namespace rule_ITC_123_EMPLOYER

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_EMPLOYER.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_EMPLOYER x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "EN/FR divergence: EN restricts to 'in relation to an officer, means' vs. FR 'Est considérée comme l’employeur d’un salarié la personne qui lui verse un traitement, un salaire, une rémunération ou toute autre rétribution'" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “employer”, in relation to an officer, means the person from whom the officer receives remuneration. EN/FR divergence (R. v. Daoust): French (« employeur ») covers every « salarié » by assimilation (« Est considérée comme l’employeur d’un salarié la personne qui lui verse un traitement, un salaire, une rémunération ou toute autre rétribution »); the narrower English officer-only text is encoded here." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_EMPLOYER, and_assoc]

end rule_ITC_123_EMPLOYER

namespace rule_ITC_123_EXCLUSIVE

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_EXCLUSIVE.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_EXCLUSIVE x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) non-financial institution -> all or substantially all" = true ∧
    x.premise "(b) financial institution -> all" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “exclusive” means (a) for a person that is not a financial institution, all or substantially all of the consumption, use, or supply of the property or service, and (b) for a financial institution, all of the consumption, use, or supply of the property or service." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_EXCLUSIVE, and_assoc]

end rule_ITC_123_EXCLUSIVE

namespace rule_ITC_123_EXEMPT_SUPPLY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_EXEMPT_SUPPLY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “exempt supply” means a supply included in Schedule V (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_EXEMPT_SUPPLY, and_assoc]

end rule_ITC_123_EXEMPT_SUPPLY

namespace rule_ITC_123_FMV

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_FMV x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “fair market value” of property or a service supplied to a person means the fair market value without reference to any tax excluded by section 154 (outside this block) from the consideration for the supply." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_FMV, and_assoc]

end rule_ITC_123_FMV

namespace rule_ITC_123_FI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_FI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “financial institution”, at any time, means a person who is at that time a financial institution under section 149 (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_FI, and_assoc]

end rule_ITC_123_FI

namespace rule_ITC_123_FINANCIAL_SERVICE

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_FINANCIAL_SERVICE.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_FINANCIAL_SERVICE x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "includes paragraphs (a)-(m) (incl. (k) s. 150(1)/158 deemed financial services and (l) agreeing/arranging for (a)-(i) not in (n)-(t)) and excludes paragraphs (n)-(t) (incl. (s) deemed taxable supplies and (t) prescribed services)" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “financial service” means the enumerated financial transactions in paragraphs (a) to (m) — including money exchange/transfer, accounts, lending, financial instruments, insurance policies, (k) any supply deemed by s. 150(1) or s. 158 to be a supply of a financial service, and (l) agreeing to provide or arranging for a service referred to in (a)-(i) and not referred to in (n)-(t) — excluding paragraphs (n) to (t) (including debt collection, management/administrative services, (s) any service whose supply is deemed under Part IX to be a taxable supply, and (t) prescribed services). Full sub-paragraphs (a)-(t) are summarized here as marked prose debt; 'money', 'financial instrument', and 'insurer' are outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_FINANCIAL_SERVICE, and_assoc]

end rule_ITC_123_FINANCIAL_SERVICE

namespace rule_ITC_123_FISCAL_QUARTER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_FISCAL_QUARTER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “fiscal quarter” of a person means a period determined under section 243 (outside this block) to be the fiscal quarter of the person." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_FISCAL_QUARTER, and_assoc]

end rule_ITC_123_FISCAL_QUARTER

namespace rule_ITC_123_FISCAL_YEAR

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_FISCAL_YEAR x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “fiscal year” of a person means (a) if s. 244.1 applies to the person, the period determined under s. 244.1, (b) if s. 244.1 does not apply to the person and a s. 244 election is in effect, the elected period, and (c) in all other cases, the taxation year of the person. Sections 244 and 244.1 are outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_FISCAL_YEAR, and_assoc]

end rule_ITC_123_FISCAL_YEAR

namespace rule_ITC_123_GOODS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_GOODS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “goods” has the same meaning as in the Customs Act (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_GOODS, and_assoc]

end rule_ITC_123_GOODS

namespace rule_ITC_123_GOVERNMENT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_GOVERNMENT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “government” means Her Majesty in right of Canada or a province." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_GOVERNMENT, and_assoc]

end rule_ITC_123_GOVERNMENT

namespace rule_ITC_123_IMPORT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_IMPORT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “import” means import into Canada." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_IMPORT, and_assoc]

end rule_ITC_123_IMPORT

namespace rule_ITC_123_IMPROVEMENT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_IMPROVEMENT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “improvement” in respect of property of a person means any property or service supplied to, or goods imported by, the person to improve the property, to the extent the consideration paid or payable or the value of the goods is (or would be if an Income Tax Act taxpayer) included in determining the cost or, for capital property, the adjusted cost base under the Income Tax Act (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_IMPROVEMENT, and_assoc]

end rule_ITC_123_IMPROVEMENT

namespace rule_ITC_123_INDIVIDUAL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_INDIVIDUAL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “individual” means a natural person (English version only)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_INDIVIDUAL, and_assoc]

end rule_ITC_123_INDIVIDUAL

namespace rule_ITC_123_INSURANCE_POLICY

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_INSURANCE_POLICY.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_INSURANCE_POLICY x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) excludes a warranty on quality, fitness, or performance of tangible property supplied to a person who acquires it otherwise than for resale" = true ∧
    x.premise "(b) accident and sickness insurance qualifies whether or not issued/entered into by an insurer" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “insurance policy” means (a) a policy or contract of insurance (excluding a warranty on quality, fitness, or performance of tangible property supplied to a non-reseller) issued by an insurer (including reinsurance and specified annuity/variable-reserve contracts), (b) a policy or contract in the nature of accident and sickness insurance, whether the policy is issued, or the contract is entered into, by an insurer, and (c) a bid, performance, maintenance, or payment bond for a construction contract ('insurer' is outside this block)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_INSURANCE_POLICY, and_assoc]

end rule_ITC_123_INSURANCE_POLICY

namespace rule_ITC_123_LFI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_LFI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “listed financial institution” means a person referred to in paragraph 149(1)(a) (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_LFI, and_assoc]

end rule_ITC_123_LFI

namespace rule_ITC_123_MEMBERSHIP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_MEMBERSHIP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “membership” includes a right granted by a particular person entitling another person to services or facilities not available (or not available to the same extent or for the same fee/charge) to non-holders, including a right conditional on acquiring or owning a share, bond, debenture, or other security." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_MEMBERSHIP, and_assoc]

end rule_ITC_123_MEMBERSHIP

namespace rule_ITC_123_MINISTER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_MINISTER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “Minister” means the Minister of National Revenue." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_MINISTER, and_assoc]

end rule_ITC_123_MINISTER

namespace rule_ITC_123_MONTH

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_MONTH x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “month” means a period beginning on a particular day in a calendar month and ending on (a) the day immediately before the same calendar number in the next calendar month, or (b) the last day of the next calendar month if it has no such day." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_MONTH, and_assoc]

end rule_ITC_123_MONTH

namespace rule_ITC_123_MUNICIPALITY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_MUNICIPALITY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “municipality” means (a) an incorporated city, town, village, metropolitan authority, township, district, county, rural municipality, or other incorporated municipal body however designated, and (b) such other local authority as the Minister may determine to be a municipality for Part IX." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_MUNICIPALITY, and_assoc]

end rule_ITC_123_MUNICIPALITY

namespace rule_ITC_123_NPO

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_NPO.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_NPO x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "excludes an individual, estate, trust, charity, public institution, municipality, or government" = true ∧
    x.premise "was organized and is operated solely for a purpose other than profit" = true ∧
    x.premise "no income payable/available for personal benefit of any proprietor, member, or shareholder, unless the proprietor, member, or shareholder is a club, society, or association whose primary purpose and function is the promotion of amateur athletics in Canada" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “non-profit organization” means a person (other than an individual, estate, trust, charity, public institution, municipality, or government) that was organized and is operated solely for a purpose other than profit, no part of whose income is payable to or otherwise available for the personal benefit of any proprietor, member, or shareholder unless the proprietor, member, or shareholder is a club, society, or association whose primary purpose and function is the promotion of amateur athletics in Canada." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_NPO, and_assoc]

end rule_ITC_123_NPO

namespace rule_ITC_123_NON_RESIDENT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_NON_RESIDENT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “non-resident” means not resident in Canada." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_NON_RESIDENT, and_assoc]

end rule_ITC_123_NON_RESIDENT

namespace rule_ITC_123_OFFICE

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_OFFICE.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_OFFICE x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "excludes (a) trustee in bankruptcy, (b) receiver, and (c) trustee of a trust or personal representative of a deceased individual entitled to an amount included in computing ITA income (or ITA business income if an individual)" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “office” has the meaning in s. 248(1) of the Income Tax Act, excluding (a) trustee in bankruptcy, (b) receiver (including under s. 266(1)), or (c) trustee of a trust or personal representative of a deceased individual where entitled to an amount included in computing ITA income (or ITA business income if an individual)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_OFFICE, and_assoc]

end rule_ITC_123_OFFICE

namespace rule_ITC_123_OFFICER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_OFFICER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “officer” means a person who holds an office." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_OFFICER, and_assoc]

end rule_ITC_123_OFFICER

namespace rule_ITC_123_PARTICIPATING_PROV

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_PARTICIPATING_PROV x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “participating province” means (a) a province or area referred to in Schedule VIII (excluding the Nova Scotia and Newfoundland offshore areas except to the extent offshore activities are carried on there), and (b) if there is a sales tax harmonization agreement with a provincial government relating to the new harmonized value-added tax system and the province is prescribed, that province. Schedule VIII is in eta-charging-place-of-supply." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_PARTICIPATING_PROV, and_assoc]

end rule_ITC_123_PARTICIPATING_PROV

namespace rule_ITC_123_PASSENGER_VEHICLE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_PASSENGER_VEHICLE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “passenger vehicle” means a passenger vehicle or a zero-emission passenger vehicle as defined in subsection 248(1) of the Income Tax Act (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_PASSENGER_VEHICLE, and_assoc]

end rule_ITC_123_PASSENGER_VEHICLE

namespace rule_ITC_123_PERSON

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_PERSON x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “person” means an individual, partnership, corporation, estate of a deceased individual, trust, or a body that is a society, union, club, association, commission, or other organization of any kind." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_PERSON, and_assoc]

end rule_ITC_123_PERSON

namespace rule_ITC_123_PERSONAL_PROPERTY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_PERSONAL_PROPERTY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “personal property” means property that is not real property." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_PERSONAL_PROPERTY, and_assoc]

end rule_ITC_123_PERSONAL_PROPERTY

namespace rule_ITC_123_PRESCRIBED

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_PRESCRIBED x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “prescribed” means (a) for form or manner of filing a form, authorized by the Minister, (b) for information on a form, specified by the Minister, (c) for manner of making or filing an election, authorized by the Minister, and (d) in any other case, prescribed by regulation or determined under rules prescribed by regulation (English version only)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_PRESCRIBED, and_assoc]

end rule_ITC_123_PRESCRIBED

namespace rule_ITC_123_PROPERTY

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_PROPERTY.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_PROPERTY x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "excludes money" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “property” means any property, real or personal, movable or immovable, tangible or intangible, corporeal or incorporeal, including any right or interest, share, and chose in action, but excluding money." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_PROPERTY, and_assoc]

end rule_ITC_123_PROPERTY

namespace rule_ITC_123_PROVINCE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_PROVINCE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “province” includes a participating province." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_PROVINCE, and_assoc]

end rule_ITC_123_PROVINCE

namespace rule_ITC_123_PUBLIC_INSTITUTION

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_PUBLIC_INSTITUTION x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “public institution” means a registered charity (s. 248(1) ITA) that is a school authority, public college, university, hospital authority, or local authority determined under para. (b) of “municipality” to be a municipality." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_PUBLIC_INSTITUTION, and_assoc]

end rule_ITC_123_PUBLIC_INSTITUTION

namespace rule_ITC_123_PUBLIC_SECTOR_BODY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_PUBLIC_SECTOR_BODY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “public sector body” means a government or a public service body." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_PUBLIC_SECTOR_BODY, and_assoc]

end rule_ITC_123_PUBLIC_SECTOR_BODY

namespace rule_ITC_123_PUBLIC_SERVICE_BODY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_PUBLIC_SERVICE_BODY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “public service body” means a non-profit organization, charity, municipality, school authority, hospital authority, public college, or university." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_PUBLIC_SERVICE_BODY, and_assoc]

end rule_ITC_123_PUBLIC_SERVICE_BODY

namespace rule_ITC_123_REAL_PROPERTY

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_REAL_PROPERTY.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_REAL_PROPERTY x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "EN/FR divergence on para. (b): EN 'in any other place in Canada' vs. FR 'ailleurs qu’au Québec'" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “real property” includes (a) in Quebec, immovable property and every lease thereof, (b) in any other place in Canada (EN/FR divergence: FR reads « ailleurs qu’au Québec » without territorial limit to Canada), messuages, lands, tenements, and every legal or equitable estate or interest in real property, and (c) a mobile home, floating home, and any leasehold or proprietary interest therein ('mobile home' and 'floating home' are outside this block)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_REAL_PROPERTY, and_assoc]

end rule_ITC_123_REAL_PROPERTY

namespace rule_ITC_123_RECIPIENT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_RECIPIENT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “recipient” of a supply means (a) the person liable under an agreement to pay consideration, (b) if (a) does not apply, the person liable to pay consideration, or (c) if no consideration is payable, the person to whom sold property is delivered/made available, non-sale property possession/use is given/made available, or a service is rendered; references to a person to whom a supply is made refer to the recipient." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_RECIPIENT, and_assoc]

end rule_ITC_123_RECIPIENT

namespace rule_ITC_123_RECORD

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_RECORD x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “record” includes an account, agreement, book, chart or table, diagram, form, image, invoice, letter, map, memorandum, plan, return, statement, telegram, voucher, and any other thing containing information in writing or any other form." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_RECORD, and_assoc]

end rule_ITC_123_RECORD

namespace rule_ITC_123_REGISTRANT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_REGISTRANT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “registrant” means a person who is registered, or required to be registered, under Subdivision D of Division V (covered in eta-registration-filing)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_REGISTRANT, and_assoc]

end rule_ITC_123_REGISTRANT

namespace rule_ITC_123_RELEASE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_RELEASE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “release” has the same meaning as in the Customs Act (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_RELEASE, and_assoc]

end rule_ITC_123_RELEASE

namespace rule_ITC_123_REPORTING_PERIOD

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_REPORTING_PERIOD x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “reporting period” of a person means the reporting period determined under sections 211.18 and 245 to 251 (covered in eta-registration-filing)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_REPORTING_PERIOD, and_assoc]

end rule_ITC_123_REPORTING_PERIOD

namespace rule_ITC_123_RESIDENTIAL_COMPLEX

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_RESIDENTIAL_COMPLEX.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_RESIDENTIAL_COMPLEX x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a)-(e) cover multi-unit residential building parts, separately owned semi-detached/rowhouse/condo residential units, individual owner-occupied whole buildings/premises, mobile homes, and floating homes" = true ∧
    x.premise "excludes hotels, motels, inns, boarding/lodging houses, or similar premises ONLY where the building is NOT described in paragraph (c) AND all or substantially all supply arrangements provide or are expected to provide periods of continuous possession or use of less than 60 days" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “residential complex” means (a) that part of a building in which one or more residential units are located, together with reasonably necessary common areas/appurtenances/contiguous land and the proportional subjacent land, (b) that part of a building that is (i) the whole or part of a semi-detached house, rowhouse unit, residential condominium unit, or other similar premises that is or is intended to be a separately owned parcel/division of real property AND (ii) a residential unit, together with attributable reasonably necessary common areas/appurtenances/land, (c) the whole of a para. (a) building or subpara. (b)(i) premises owned by or supplied by sale to an individual and used primarily as a place of residence of the individual, a related individual, or a former spouse or common-law partner (with reasonably necessary appurtenances and land), (d) a mobile home (with appurtenances and, if affixed to land other than a residential trailer park site for residential use, attributable reasonably necessary land), and (e) a floating home; excluding a building or part of a building that is a hotel, motel, inn, boarding house, lodging house, or other similar premises (and attributable land/appurtenances) where the building is not described in paragraph (c) and all or substantially all of the leases, licences, or similar arrangements under which residential units are supplied provide, or are expected to provide, for periods of continuous possession or use of less than 60 days. ('residential unit', 'mobile home', and 'floating home' are outside this block.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_RESIDENTIAL_COMPLEX, and_assoc]

end rule_ITC_123_RESIDENTIAL_COMPLEX

namespace rule_ITC_123_SALE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_SALE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “sale”, in respect of property, includes any transfer of ownership of the property and a transfer of possession under an agreement to transfer ownership." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_SALE, and_assoc]

end rule_ITC_123_SALE

namespace rule_ITC_123_SLFI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_SLFI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “selected listed financial institution” means, at any time, a listed financial institution who is at that time a selected listed financial institution under subsection 225.2(1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_SLFI, and_assoc]

end rule_ITC_123_SLFI

namespace rule_ITC_123_SCDE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_SCDE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “self-contained domestic establishment” has the meaning assigned by subsection 248(1) of the Income Tax Act (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_SCDE, and_assoc]

end rule_ITC_123_SCDE

namespace rule_ITC_123_SERVICE

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_SERVICE.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_SERVICE x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "excludes (a) property, (b) money, and (c) employee services to an employer in the course of office or employment" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “service” means anything other than (a) property, (b) money, and (c) anything supplied to an employer by a person who is or agrees to become an employee in the course of or in relation to the office or employment." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_SERVICE, and_assoc]

end rule_ITC_123_SERVICE

namespace rule_ITC_123_SMALL_SUPPLIER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_SMALL_SUPPLIER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “small supplier”, at any time, means a person who is at that time a small supplier under section 148 or 148.1 (covered in eta-registration-filing)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_SMALL_SUPPLIER, and_assoc]

end rule_ITC_123_SMALL_SUPPLIER

namespace rule_ITC_123_SUPPLIER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_SUPPLIER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “supplier”, in respect of a supply, means the person making the supply (English version only)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_SUPPLIER, and_assoc]

end rule_ITC_123_SUPPLIER

namespace rule_ITC_123_SUPPLY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_SUPPLY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "133" = false ∧
    x.defeats "134" = false ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “supply” means, subject to sections 133 and 134 (outside this block), the provision of property or a service in any manner, including sale, transfer, barter, exchange, licence, rental, lease, gift, or disposition." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_SUPPLY, and_assoc]

end rule_ITC_123_SUPPLY

namespace rule_ITC_123_TAX

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_TAX x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “tax” means tax payable under Part IX." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_TAX, and_assoc]

end rule_ITC_123_TAX

namespace rule_ITC_123_TAX_RATE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_TAX_RATE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “tax rate” for or in relation to a participating province means (a) if there is a sales tax harmonization agreement with the provincial government relating to the new harmonized value-added tax system, the prescribed rate for the province, (b) if the participating province is a participating offshore area, the prescribed rate, and (c) in the absence of a prescribed rate, the rate set opposite the province in Schedule VIII (encoded in eta-charging-place-of-supply)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_TAX_RATE, and_assoc]

end rule_ITC_123_TAX_RATE

namespace rule_ITC_123_TAXABLE_SUPPLY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_TAXABLE_SUPPLY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “taxable supply” means a supply made in the course of a commercial activity." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_TAXABLE_SUPPLY, and_assoc]

end rule_ITC_123_TAXABLE_SUPPLY

namespace rule_ITC_123_TAXATION_YEAR

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_TAXATION_YEAR x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “taxation year” of a person means (a) for an Income Tax Act taxpayer (other than an unincorporated person exempt under s. 149(1) ITA), the ITA taxation year, (b) for a partnership under s. 249.1(1)(b)(ii) ITA, its s. 249.1(1) fiscal period, and (c) in any other case, the period that would be the ITA taxation year if it were a corporation other than a professional corporation." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_TAXATION_YEAR, and_assoc]

end rule_ITC_123_TAXATION_YEAR

namespace rule_ITC_123_TAXI_BUSINESS

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_TAXI_BUSINESS.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_TAXI_BUSINESS x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) regulated-fare taxi/similar vehicle passenger transport business in Canada, OR" = true ∧
    x.premise "(b) electronically arranged/coordinated motor-vehicle passenger transport in a municipality and its environs (excluding, under paragraph (b) only, (i) non-taxable-supply parts, (ii) sightseeing or elementary/secondary school transport, and (iii) prescribed businesses/activities)" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “taxi business” means (a) a business carried on in Canada of transporting passengers by taxi or other similar vehicle for fares regulated under federal or provincial law, or (b) a business carried on in Canada of transporting passengers for fares by motor vehicle — being a vehicle that would be an “automobile” under ITA s. 248(1) read without “a motor vehicle acquired primarily for use as a taxi,” in its paragraph (c) and without its paragraph (e) (FR cites alinéas b) et d)) — within a particular municipality and its environs if arranged or coordinated through an electronic platform or system, other than (under paragraph (b) only): (i) the part not involving making taxable supplies, (ii) sightseeing or elementary/secondary school transport, or (iii) a prescribed business or activity." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_TAXI_BUSINESS, and_assoc]

end rule_ITC_123_TAXI_BUSINESS

namespace rule_ITC_123_USED_TPP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_USED_TPP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “used tangible personal property” means tangible personal property that has been used in Canada." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_USED_TPP, and_assoc]

end rule_ITC_123_USED_TPP

namespace rule_ITC_123_ZERO_RATED

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_ZERO_RATED x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “zero-rated supply” means a supply included in Schedule VI (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_123_ZERO_RATED, and_assoc]

end rule_ITC_123_ZERO_RATED

namespace rule_ITC_141_1

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_1.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "person is not a financial institution" = true ∧
    x.premise "substantially all of the consumption or use of the property or service by the person is in the course of the person's commercial activities" = true ∧
    x.candidate "For the purposes of Part IX, where substantially all of a person's (other than a financial institution) consumption or use of property or a service is in the course of the person's commercial activities, all of the consumption or use of that property or service by the person is deemed to be in the course of those commercial activities." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_1, and_assoc]

end rule_ITC_141_1

namespace rule_ITC_141_2

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_2.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "person is not a financial institution" = true ∧
    x.premise "substantially all of the intended consumption or use on acquisition, importation, or bringing into a participating province is in the course of commercial activities" = true ∧
    x.candidate "For the purposes of Part IX, where substantially all of the consumption or use for which a person (other than a financial institution) acquires, imports, or brings into a participating province property or a service is in the course of the person's commercial activities, all of that intended consumption or use is deemed to be in the course of those commercial activities." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_2, and_assoc]

end rule_ITC_141_2

namespace rule_ITC_141_3

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_3.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "person is not a financial institution" = true ∧
    x.premise "substantially all of the consumption or use is in the course of particular non-commercial activities" = true ∧
    x.candidate "For the purposes of Part IX, where substantially all of a person's (other than a financial institution) consumption or use of property or a service is in the course of particular activities that are not commercial activities, all of that consumption or use is deemed to be in the course of those non-commercial activities." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_3, and_assoc]

end rule_ITC_141_3

namespace rule_ITC_141_4

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_4.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "person is not a financial institution" = true ∧
    x.premise "substantially all of the intended consumption or use on acquisition, importation, or bringing into a participating province is in the course of particular non-commercial activities" = true ∧
    x.candidate "For the purposes of Part IX, where substantially all of the intended consumption or use for which a person (other than a financial institution) acquires, imports, or brings into a participating province property or a service is in the course of particular non-commercial activities, all of that intended consumption or use is deemed to be in the course of those non-commercial activities." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_4, and_assoc]

end rule_ITC_141_4

namespace rule_ITC_141_5

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_5.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "real property includes a residential complex and another part that is not part of the residential complex" = true ∧
    x.defeats "141(1)" = false ∧
    x.defeats "141(2)" = false ∧
    x.defeats "141(3)" = false ∧
    x.defeats "141(4)" = false ∧
    x.candidate "For subsections 141(1) to (4), where real property includes a residential complex and another part that is not part of the residential complex, (a) the residential complex and the other part are each deemed to be a separate property, and (b) subsections 141(1) to (4) apply to property or a service acquired, imported, or brought into a participating province in relation to the real property only to the extent it relates to the non-residential part." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_5, and_assoc]

end rule_ITC_141_5

namespace rule_ITC_141_01_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_01_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 141.01, “endeavour” of a person means (a) a business of the person, (b) an adventure or concern in the nature of trade of the person, or (c) the making of a supply by the person of real property of the person, including anything done in the course of or in connection with making the supply." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_01_1, and_assoc]

end rule_ITC_141_01_1

namespace rule_ITC_141_01_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_01_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In subsections 141.01(1.2), (2), and (3), “consideration” does not include nominal consideration." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_01_1_1, and_assoc]

end rule_ITC_141_01_1_1

namespace rule_ITC_141_01_1_2

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_01_1_2.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_01_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "registrant receives a non-consideration grant, subsidy, forgivable loan, or other assistance from a qualifying public/controlled body under (a)-(c)" = true ∧
    x.premise "assistance can reasonably be considered provided to fund an activity involving making taxable supplies for no consideration" = true ∧
    x.candidate "For section 141.01, where a registrant receives a non-consideration grant, subsidy, forgivable loan, or other form of assistance provided by (a) a government, municipality, or Indian Act s. 2 band, (b) a corporation controlled by (a) one of the main purposes of which is to provide such assistance, or (c) a trust, board, commission, or other body established by (a) or (b) one of the main purposes of which is to provide such assistance, and the assistance can reasonably be considered provided to fund an activity of the registrant involving making taxable supplies for no consideration, the amount is deemed to be consideration for those supplies." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_01_1_2, and_assoc]

end rule_ITC_141_01_1_2

namespace rule_ITC_141_01_2

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_01_2.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_01_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "person acquires, imports, or brings into a participating province property or a service for consumption or use in the course of an endeavour" = true ∧
    x.candidate "For Part IX, where a person acquires, imports, or brings into a participating province property or a service for consumption or use in the course of an endeavour, the person is deemed to have acquired, imported, or brought it in (a) for consumption or use in commercial activities to the extent intended for making taxable supplies for consideration in that endeavour, and (b) otherwise than in commercial activities to the extent intended for (i) making supplies in that endeavour that are not taxable supplies for consideration, or (ii) a purpose other than making supplies in that endeavour." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_01_2, and_assoc]

end rule_ITC_141_01_2

namespace rule_ITC_141_01_3

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_01_3.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_01_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "person consumes or uses property or a service in the course of an endeavour" = true ∧
    x.candidate "For Part IX, where a person consumes or uses property or a service in the course of an endeavour, that consumption or use is deemed to be (a) in the course of commercial activities to the extent for making taxable supplies for consideration in that endeavour, and (b) otherwise than in commercial activities to the extent for (i) making supplies in that endeavour that are not taxable supplies for consideration, or (ii) a purpose other than making supplies in that endeavour." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_01_3, and_assoc]

end rule_ITC_141_01_3

namespace rule_ITC_141_01_4

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_01_4.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_01_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) supplier makes a taxable supply for no consideration or nominal consideration in a particular endeavour" = true ∧
    x.premise "(b) reasonably among its purposes is facilitating, furthering, or promoting (i) acquisition/consumption/use of other property/services by any other person or (ii) an endeavour of any person" = true ∧
    x.premise "(c) applies only to the extent the particular property/service was acquired, imported, or brought in to make the free supply or for consumption or use in the course of making the free supply; (d) applies only to the extent consumed or used to make the free supply" = true ∧
    x.candidate "Where a supplier makes a taxable supply for no or nominal consideration (“free supply”) in a particular endeavour and among its reasonable purposes (“specified purposes”) is facilitating, furthering, or promoting (i) acquisition/consumption/use of other property or services by any other person or (ii) an endeavour of any person, then (c) to the extent that the supplier acquired, imported, or brought in a particular property or service for the purpose of making the free supply or for consumption or use in the course of making the free supply, the supplier is deemed for s. 141.01(2) to have acquired, imported, or brought it in for use in the particular endeavour and for the specified purposes (not for making the free supply), and (d) to the extent that the supplier consumed or used a particular property or service for the purpose of making the free supply, the supplier is deemed for s. 141.01(3) to have consumed or used it for the specified purposes (not for making the free supply)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_01_4, and_assoc]

end rule_ITC_141_01_4

namespace rule_ITC_141_01_5

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_01_5.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_01_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "person" = true ∧
    x.premise "subject to s. 141.02 (special allocation rules for financial institutions)" = true ∧
    x.premise "methods must be fair and reasonable and used consistently throughout the fiscal year" = true ∧
    x.defeats "141.02" = false ∧
    x.performed "Subject to section 141.02 (financial institution residual ITC allocation, outside this block), the methods used by a person in a fiscal year to determine (a) the extent of acquisition/importation/bringing in for making taxable supplies for consideration vs. other purposes and (b) the extent of consumption or use for those purposes must be fair and reasonable and used consistently by the person throughout the fiscal year." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_01_5, and_assoc]

end rule_ITC_141_01_5

namespace rule_ITC_141_01_6

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_01_6.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_01_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) another Part IX provision (other than ss. 141.01(2)-(4)) deems circumstances or facts" = true ∧
    x.premise "(b) that deeming depends in whole or in part on the extent of commercial or non-commercial use/acquisition" = true ∧
    x.premise "the particular circumstance and all other circumstances necessary for the particular provision to apply exist" = true ∧
    x.candidate "Where another Part IX provision (other than ss. 141.01(2)-(4)) deems facts/circumstances based in whole or in part on the extent of consumption, use, acquisition, importation, or bringing in for commercial or other activities, that extent is first determined under s. 141.01(2) or (3), and where it is so determined that the particular circumstance exists and all other circumstances necessary for the particular provision to apply exist, the deeming by the particular provision applies notwithstanding subsections 141.01(2) and (3)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_01_6, and_assoc]

end rule_ITC_141_01_6

namespace rule_ITC_141_01_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_01_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "141.01(1)" = false ∧
    x.defeats "141.01(2)" = false ∧
    x.defeats "141.01(3)" = false ∧
    x.defeats "141.01(4)" = false ∧
    x.candidate "Where a provision of Part IX deems consideration for a supply not to be consideration, a supply to be made for no consideration, or a supply not to have been made by a person, that deeming does not apply for the purposes of any of subsections 141.01(1) to (4)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_141_01_7, and_assoc]

end rule_ITC_141_01_7

namespace rule_ITC_169_1

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_169_1.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_169_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "registrant" = true ∧
    x.premise "subject to Part IX (including restrictions in ss. 169(3)-(4), 170, 199, 201, 202, 225.1)" = true ∧
    x.premise "person is a registrant during the reporting period in which tax becomes payable or is paid without having become payable" = true ∧
    x.premise "B is determined under paragraph (a) (s. 202(4) deemed tax), (b) (capital property improvement), or (c) (general commercial-use extent)" = true ∧
    x.defeats "Part IX" = false ∧
    x.defeats "170(1)" = false ∧
    x.defeats "170(2)" = false ∧
    x.defeats "169(3)" = false ∧
    x.defeats "169(4)" = false ∧
    x.defeats "199(2)" = false ∧
    x.defeats "201" = false ∧
    x.defeats "202(2)" = false ∧
    x.defeats "225.1(2)" = false ∧
    x.invoked "Subject to Part IX, where a person acquires, imports, or brings into a participating province property or a service and, during a reporting period in which the person is a registrant, tax in respect of the supply, importation, or bringing in becomes payable or is paid without having become payable, the person's input tax credit for the period is A × B, where A is that tax becoming payable or paid during the period and B is (a) for tax deemed paid under s. 202(4) on the last day of a taxation year, the percentage of total commercial-activity and business use that was in commercial activities during that year, (b) for property/service acquired/imported/brought in to improve capital property, the commercial-activity use percentage of the capital property immediately after it (or a portion) was last acquired or imported, and (c) in any other case, the commercial-activity extent (percentage) for which the property or service was acquired, imported, or brought in." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_169_1, and_assoc]

end rule_ITC_169_1

namespace rule_ITC_169_1_1A

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_169_1_1A.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_169_1_1A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "property or service acquired, imported, or brought into a participating province partly to improve capital property and partly for another purpose" = true ∧
    x.candidate "Where a person acquires, imports, or brings into a participating province property or a service partly for use in improving capital property and partly for another purpose, then for determining an input tax credit, under paragraph (a) and notwithstanding section 138 (incidental supplies, outside this block), the improvement part and the remaining part are each deemed to be a separate property or service that does not form part of the other." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_169_1_1A, and_assoc]

end rule_ITC_169_1_1A

namespace rule_ITC_169_1_1B

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_169_1_1B.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_169_1_1B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "property or service acquired, imported, or brought into a participating province partly to improve capital property and partly for another purpose" = true ∧
    x.premise "B = ACB-inclusion percentage under the Income Tax Act (if the person were a taxpayer under that Act)" = true ∧
    x.candidate "Under paragraph 169(1.1)(b), for a mixed acquisition partly to improve capital property and partly for another purpose, the tax payable in respect of the improvement part is deemed equal to A × B, where A is the total tax payable on the supply, importation, or bringing in (determined without reference to s. 169) and B is the percentage of total consideration (or value of imported/brought-in goods) that is or would be, if the person were a taxpayer under the Income Tax Act, included in determining the capital property's adjusted cost base under that Act." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_169_1_1B, and_assoc]

end rule_ITC_169_1_1B

namespace rule_ITC_169_1_1C

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_169_1_1C.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_169_1_1C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "property or service acquired, imported, or brought into a participating province partly to improve capital property and partly for another purpose" = true ∧
    x.candidate "Under paragraph 169(1.1)(c), for a mixed acquisition partly to improve capital property and partly for another purpose, the tax payable in respect of the non-improvement part is deemed equal to the difference between the total tax payable and the amount determined under paragraph 169(1.1)(b) (i.e., totalTaxPayable - totalTaxPayable × acbInclusionPct)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_169_1_1C, and_assoc]

end rule_ITC_169_1_1C

namespace rule_ITC_169_2

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_169_2.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_169_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "registrant" = true ∧
    x.premise "subject to Part IX" = true ∧
    x.premise "registrant imports goods of a non-resident person who is not registered under Subdivision D of Division V" = true ∧
    x.premise "imported for the purpose of making a taxable supply to that non-resident of a commercial service in respect of the goods" = true ∧
    x.premise "tax in respect of the importation becomes payable or is paid without having become payable during the reporting period" = true ∧
    x.defeats "Part IX" = false ∧
    x.defeats "169(4)" = false ∧
    x.defeats "170(1)" = false ∧
    x.defeats "170(2)" = false ∧
    x.invoked "Subject to Part IX, where a registrant imports goods of an unregistered non-resident person (not registered under Subdivision D of Division V) for the purpose of making a taxable supply to that non-resident of a commercial service in respect of the goods, and tax on the importation becomes payable or is paid without having become payable during a reporting period, the registrant's input tax credit for the goods for that period equals 100% of that importation tax." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_169_2, and_assoc]

end rule_ITC_169_2

namespace rule_ITC_169_3

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_169_3.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_169_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "selected listed financial institution" = true ∧
    x.premise "tax becomes payable under s. 165(2) or s. 212.1 while the person is a selected listed financial institution" = true ∧
    x.premise "exceptions: (a)(i) tax deemed paid under ss. 171(1), 171.1(2), 206(2)/(3), 208(2)/(3); (a)(ii) tax prescribed for s. 225.2(2) F(a); (b) ITC permitted under s. 193(1)/(2); or (c) prescribed amount" = true ∧
    x.defeats "169(1)" = false ∧
    x.performed "No amount may be included in determining an input tax credit of a person in respect of provincial-component tax becoming payable under s. 165(2) or s. 212.1 while the person is a selected listed financial institution, unless (a) the ITC is in respect of (i) tax deemed paid under s. 171(1), 171.1(2), 206(2)/(3), or 208(2)/(3), or (ii) a prescribed tax for para. (a) of F in s. 225.2(2), (b) the person is permitted to claim the ITC under s. 193(1) or (2) (sale of real property, outside this block), or (c) the amount is a prescribed amount." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_169_3, and_assoc]

end rule_ITC_169_3

namespace rule_ITC_169_4

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_169_4.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_169_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "registrant" = true ∧
    x.premise "(a) obtained sufficient evidence containing required and prescribed information before filing the return" = true ∧
    x.premise "(b) if required to report tax payable on the supply in a Part IX return (e.g., s. 228(4) real property), has so reported the tax" = true ∧
    x.defeats "169(1)" = false ∧
    x.performed "A registrant may not claim an input tax credit for a reporting period unless, before filing the return in which the credit is claimed, (a) the registrant has obtained sufficient evidence in such form containing such information (including prescribed information) as will enable the ITC amount to be determined, and (b) where the credit is for a supply in respect of which the registrant is required to self-assess/report tax payable in a Part IX return, the registrant has so reported the tax." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_169_4, and_assoc]

end rule_ITC_169_4

namespace rule_ITC_169_5

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_169_5.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_169_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister" = true ∧
    x.premise "Minister is satisfied sufficient records are or will be available to establish the particulars and tax paid or payable" = true ∧
    x.defeats "169(4)" = false ∧
    x.invoked "Where satisfied that sufficient records are or will be available to establish particulars of a supply or importation (or specified class) and the tax paid or payable under Part IX, the Minister may (a) exempt a specified registrant, class of registrants, or registrants generally from any s. 169(4) requirements in respect of that supply/importation or class, and (b) specify terms and conditions of the exemption." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_169_5, and_assoc]

end rule_ITC_169_5

namespace rule_ITC_170_1A

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_170_1A.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_170_1A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "registrant" = true ∧
    x.premise "membership or right to acquire a membership in a club whose main purpose is dining, recreational, or sporting facilities" = true ∧
    x.premise "exception: acquired exclusively for supply in the ordinary course of a business of supplying such memberships or rights" = true ∧
    x.defeats "169(1)" = false ∧
    x.performed "Under paragraph 170(1)(a), in determining a registrant's input tax credit, no amount may be included for tax payable on a supply of a membership (or right to acquire a membership) in a club whose main purpose is providing dining, recreational, or sporting facilities, except where the registrant acquires the membership or right exclusively for supply in the ordinary course of a business of supplying such memberships or rights." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_170_1A, and_assoc]

end rule_ITC_170_1A

namespace rule_ITC_170_1A1

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_170_1A1.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_170_1A1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "registrant" = true ∧
    x.premise "property or service acquired, imported, or brought into a participating province for consumption/use in a work space of a self-contained domestic establishment where the registrant or partner resides" = true ∧
    x.premise "disallowed unless (i) principal place of business, OR (ii) used exclusively to earn business income AND used on a regular and continuous basis for meeting clients, customers, or patients" = true ∧
    x.defeats "169(1)" = false ∧
    x.performed "Under paragraph 170(1)(a.1), no amount may be included in a registrant's input tax credit for tax on property or a service acquired, imported, or brought into a participating province for consumption or use by the registrant (or, for a partnership, an individual partner) in relation to a work space in a self-contained domestic establishment where that person resides, unless the work space (i) is the registrant's principal place of business, or (ii) is used exclusively to earn income from a business and used regularly and continuously to meet clients, customers, or patients." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_170_1A1, and_assoc]

end rule_ITC_170_1A1

namespace rule_ITC_170_1B

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_170_1B.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_170_1B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "registrant" = true ∧
    x.premise "acquired, imported, or brought in exclusively for the personal consumption, use, or enjoyment of a past/present/prospective officer or employee or related individual" = true ∧
    x.premise "exceptions: (i) FMV taxable supply with consideration due in that period, or (ii) non-taxable benefit under s. 6 of the Income Tax Act even if no amount were payable" = true ∧
    x.defeats "169(1)" = false ∧
    x.performed "Under paragraph 170(1)(b), no amount may be included in a registrant's input tax credit for tax on property or a service acquired, imported, or brought into a participating province in or before a reporting period exclusively for the personal consumption, use, or enjoyment (“benefit”) in that period of a past, present, or prospective officer or employee (or related individual), except where (i) the registrant makes a taxable supply of it to that individual for FMV consideration becoming due in that period, or (ii) if nothing were payable by the individual, no amount would be included under s. 6 of the Income Tax Act in computing the individual's income." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_170_1B, and_assoc]

end rule_ITC_170_1B

namespace rule_ITC_170_1C

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_170_1C.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_170_1C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "registrant" = true ∧
    x.premise "supply of property by lease, licence, or similar arrangement primarily for personal consumption, use, or enjoyment of specified insiders/related individuals under (i)-(iv)" = true ∧
    x.premise "exception: registrant makes a taxable supply of the property in that period to such individual for FMV consideration becoming due in that period" = true ∧
    x.defeats "169(1)" = false ∧
    x.performed "Under paragraph 170(1)(c), no amount may be included in a registrant's input tax credit for tax on a supply of property by way of lease, licence, or similar arrangement made in or before a reporting period primarily for the personal consumption, use, or enjoyment in that period of (i) an individual registrant or related individual, (ii) a partnership member or employee/officer/shareholder/related individual of a member, (iii) a corporate shareholder or related individual, or (iv) a trust beneficiary or related individual, except where the registrant makes a taxable supply of the property in that period to such individual for FMV consideration becoming due in that period." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_170_1C, and_assoc]

end rule_ITC_170_1C

namespace rule_ITC_170_2

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_170_2.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_170_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "registrant" = true ∧
    x.premise "(a) consumption or use of property or services of such quality, nature, or cost is reasonable given the registrant's commercial activities" = true ∧
    x.premise "(b) calculated on reasonable consideration or reasonable property value" = true ∧
    x.defeats "169(1)" = false ∧
    x.performed "In determining a registrant's input tax credit, no amount may be included for tax payable on property or a service acquired, imported, or brought into a participating province except to the extent that (a) consumption or use of property or services of such quality, nature, or cost is reasonable in the circumstances having regard to the registrant's commercial activities, and (b) the amount is calculated on consideration or a value of the property that is reasonable in the circumstances." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_170_2, and_assoc]

end rule_ITC_170_2

namespace rule_ITC_171_1

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_1.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "person becomes a registrant and immediately before that time was a small supplier" = true ∧
    x.premise "property held immediately before that time for consumption, use, or supply in commercial activities" = true ∧
    x.premise "disapplied where s. 171.1 applies (s. 171(5))" = true ∧
    x.candidate "Where a person who was immediately beforehand a small supplier becomes a registrant at any time, for determining an input tax credit, the person is deemed (a) to have received at that time a supply by way of sale of each property held immediately before that time for consumption, use, or supply in commercial activities, and (b) to have paid at that time tax equal to the property's basic tax content at that time." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_1, and_assoc]

end rule_ITC_171_1

namespace rule_ITC_171_2A

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_2A.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_2A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "registrant" = true ∧
    x.premise "subject to Division II" = true ∧
    x.premise "tax became payable before becoming a registrant" = true ∧
    x.premise "relates to services to be supplied after becoming a registrant in commercial activities, or rent/royalty/similar payment attributable to a post-registration commercial-use period" = true ∧
    x.premise "disapplied where s. 171.1 applies (s. 171(5))" = true ∧
    x.defeats "Division II" = false ∧
    x.defeats "169(4)" = false ∧
    x.defeats "170(1)" = false ∧
    x.defeats "170(2)" = false ∧
    x.defeats "171(5)" = false ∧
    x.invoked "Subject to Division II, under paragraph 171(2)(a), where a person becomes a registrant at any time, in determining ITCs for the first reporting period ending after that time, the person may include pre-registration tax payable for services to be supplied after that time in commercial activities or calculated on rent, royalty, or similar consideration attributable to a post-registration period for property used in commercial activities." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_2A, and_assoc]

end rule_ITC_171_2A

namespace rule_ITC_171_2B

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_2B.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_2B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "registrant" = true ∧
    x.premise "subject to Division II; person becomes a registrant" = true ∧
    x.premise "tax becomes payable after becoming a registrant" = true ∧
    x.premise "attributable to services supplied before registration or rent/royalty/similar period before registration" = true ∧
    x.premise "disapplied where s. 171.1 applies (s. 171(5))" = true ∧
    x.defeats "Division II" = false ∧
    x.defeats "171(5)" = false ∧
    x.defeats "169(1)" = false ∧
    x.performed "Subject to Division II, under paragraph 171(2)(b), where a person becomes a registrant at any time, in determining ITCs for the first reporting period ending after that time, the person must not include tax becoming payable after that time to the extent it is payable for services supplied before that time or calculated on rent, royalty, or similar consideration attributable to a pre-registration period." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_2B, and_assoc]

end rule_ITC_171_2B

namespace rule_ITC_171_3

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_3.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "person ceases at any time to be a registrant" = true ∧
    x.premise "(a) non-capital property held immediately beforehand for consumption, use, or supply in commercial activities; (b) capital property used immediately beforehand in commercial activities" = true ∧
    x.premise "disapplied where s. 171.1 or prior ss. 178.3(1)/178.4(1)/178.5(1)-(2) applies (s. 171(5))" = true ∧
    x.candidate "For Part IX, where a person ceases to be a registrant at any time, (a) for each non-capital property held immediately beforehand for commercial activities, the person is deemed (i) to have made a supply immediately beforehand and collected tax calculated on FMV at that time, and (ii) to have received a supply by sale at that time and paid equal tax; and (b) for capital property used immediately beforehand in commercial activities, the person is deemed to have ceased using it in commercial activities immediately before that time." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_3, and_assoc]

end rule_ITC_171_3

namespace rule_ITC_171_4A

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_4A.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_4A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "registrant" = true ∧
    x.premise "person engaging in commercial activities ceases to be a registrant" = true ∧
    x.premise "tax becomes payable after cessation for pre-cessation commercial services or pre-cessation commercial rental/royalty periods" = true ∧
    x.premise "disapplied where s. 171.1 applies (s. 171(5))" = true ∧
    x.invoked "Under paragraph 171(4)(a), where a person engaging in commercial activities ceases to be a registrant, in determining ITCs for the last reporting period beginning before cessation, the person may include tax becoming payable after cessation to the extent payable for services supplied before cessation for commercial activities or on rent/royalty/similar payments attributable to a pre-cessation commercial-use period." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_4A, and_assoc]

end rule_ITC_171_4A

namespace rule_ITC_171_4B

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_4B.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_4B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "registrant" = true ∧
    x.premise "person engaging in commercial activities ceases to be a registrant" = true ∧
    x.premise "prior ITC relates to post-cessation services or post-cessation rental/royalty periods" = true ∧
    x.premise "disapplied where s. 171.1 applies (s. 171(5))" = true ∧
    x.premise "EN/FR note: EN 'beginning before that time' vs. FR 'commençant avec ce moment' (FR para. (a) says 'avant')" = true ∧
    x.performed "Under paragraph 171(4)(b), where a person engaging in commercial activities ceases to be a registrant, in determining net tax for the last reporting period beginning before cessation (EN/FR note: FR reads « commençant avec ce moment », an apparent typo against FR para. (a) « avant ce moment »; shared meaning is 'beginning before'), the person must add to total A in s. 225(1) any ITC previously claimed to the extent it relates to services to be supplied after cessation or rent/royalty/similar payments attributable to a post-cessation period." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_4B, and_assoc]

end rule_ITC_171_4B

namespace rule_ITC_171_5

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_5.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "limb 1: section 171.1 applies -> disapplies ss. 171(1)-(4)" = true ∧
    x.premise "limb 2: s. 178.3(1), 178.4(1), or 178.5(1)/(2) applied earlier to property held immediately before ceasing to be a registrant -> disapplies s. 171(3) for that property" = true ∧
    x.premise "EN/FR divergence: EN 'applied to that property' vs. FR 'se sont déjà appliqués à la personne'" = true ∧
    x.defeats "171(1)" = false ∧
    x.defeats "171(2)" = false ∧
    x.defeats "171(3)" = false ∧
    x.defeats "171(4)" = false ∧
    x.defeats "171(3)" = false ∧
    x.candidate "Subsections 171(1) to (4) do not apply where section 171.1 (taxi business small supplier) applies, and subsection 171(3) does not apply to property held immediately before ceasing to be a registrant where subsection 178.3(1), 178.4(1), or 178.5(1) or (2) (direct sellers, outside this block) applied to that property at an earlier time (EN/FR divergence: EN 'applied to that property' vs. FR « se sont déjà appliqués à la personne »; narrower property-specific EN text carried)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_5, and_assoc]

end rule_ITC_171_5

namespace rule_ITC_171_1_1

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_1_1.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "person is a small supplier engaged in a taxi business and other commercial activities in Canada (other than sale of real property)" = true ∧
    x.premise "registration under Part IX does not apply to those other activities" = true ∧
    x.candidate "Where a small supplier is engaged in a taxi business and other commercial activities in Canada (other than sale of real property) and registration does not apply to those other activities, (a) the person is deemed for Part IX not to be a registrant except in respect of the taxi business and anything done by the person in the course of that business or in connection with it (bilingual divergence: EN adds 'or in connection with it'; FR reads 'dans le cadre de cette entreprise' and has no counterpart to the added limb); and (b) for s. 169 and Subdivision D, those other activities are deemed not to be commercial activities at that time." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_1_1, and_assoc]

end rule_ITC_171_1_1

namespace rule_ITC_171_1_2A

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_1_2A.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_1_2A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "person engaged in taxi business and other commercial activities (excluding real property sale)" = true ∧
    x.premise "registration begins to apply to those other activities" = true ∧
    x.premise "property is non-capital property held immediately beforehand for those other activities" = true ∧
    x.candidate "Under paragraph 171.1(2)(a), where a person engaged in a taxi business and other commercial activities in Canada (other than sale of real property) has registration begin to apply to those other activities, for determining an ITC, the person is deemed to have received at that time a supply by sale of each non-capital property held immediately beforehand for those other activities and to have paid tax equal to its basic tax content at that time." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_1_2A, and_assoc]

end rule_ITC_171_1_2A

namespace rule_ITC_171_1_2B

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_1_2B.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_1_2B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "registrant" = true ∧
    x.premise "person engaged in a taxi business and other commercial activities (other than sale of real property) whose registration begins to apply to those other activities" = true ∧
    x.premise "pre-expansion tax attributable to post-expansion services or rental/royalty periods in those other activities" = true ∧
    x.invoked "Under paragraph 171.1(2)(b), when a taxi operator's registration begins to apply to other commercial activities, in determining ITCs for the reporting period that includes that time, the person may include tax payable beforehand to the extent calculated on consideration reasonably attributable to (i) a service to be rendered afterwards for those other activities, or (ii) rent/royalty/similar payment for a subsequent period of use in those other activities." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_1_2B, and_assoc]

end rule_ITC_171_1_2B

namespace rule_ITC_171_1_3A

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_1_3A.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_1_3A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "person engaged in a taxi business and other commercial activities (other than sale of real property) whose registration ceases to apply to those other activities" = true ∧
    x.premise "non-capital property held immediately beforehand for those other activities" = true ∧
    x.candidate "Under paragraph 171.1(3)(a), where a taxi operator's registration ceases to apply to other commercial activities, the person is deemed for Part IX (i) to have supplied immediately beforehand each non-capital property held for those other activities and collected tax on its FMV, and (ii) to have received a supply by sale at that time and paid equal tax." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_1_3A, and_assoc]

end rule_ITC_171_1_3A

namespace rule_ITC_171_1_3B

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_1_3B.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_1_3B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "registrant" = true ∧
    x.premise "person engaged in a taxi business and other commercial activities (other than sale of real property) whose registration ceases to apply to those other activities" = true ∧
    x.premise "post-cessation tax attributable to (i) services rendered before cessation for those other activities or (ii) rent/royalty/similar payment for a pre-cessation period of use in those other activities" = true ∧
    x.invoked "Under paragraph 171.1(3)(b), when a taxi operator's registration ceases to apply to other commercial activities, in determining ITCs for the reporting period that includes that time, the person may include tax becoming payable afterwards to the extent attributable to (i) services rendered beforehand for those other activities or (ii) rent/royalty/similar payment for a prior period of use in those other activities." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_1_3B, and_assoc]

end rule_ITC_171_1_3B

namespace rule_ITC_171_1_3C

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_1_3C.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_1_3C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "registrant" = true ∧
    x.premise "person engaged in a taxi business and other commercial activities (other than sale of real property) whose registration ceases to apply to those other activities" = true ∧
    x.premise "prior ITC claimed under s. 238 for a prior reporting period included tax on consideration attributable to post-cessation services or post-cessation lease period for those other activities" = true ∧
    x.performed "Under paragraph 171.1(3)(c), when a taxi operator's registration ceases to apply to other commercial activities, any prior ITC claimed under s. 238 for an earlier reporting period on consideration reasonably attributable to (i) services to be rendered afterwards or (ii) rent/royalty/similar payment for a subsequent lease period must be added in determining net tax for the reporting period that includes cessation, to the extent used/acquired for those other activities." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_171_1_3C, and_assoc]

end rule_ITC_171_1_3C

namespace rule_ITC_172_1

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_172_1.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_172_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "individual registrant appropriates non-capital commercial property or service for personal use/consumption/enjoyment of self or related individual" = true ∧
    x.premise "disapplied if s. 170 barred ITC on last acquisition/importation or if s. 173 applies (s. 172(3))" = true ∧
    x.candidate "For Part IX, where an individual registrant who acquired, manufactured, or produced non-capital property (or acquired/performed a service) in commercial activities appropriates it for the personal use, consumption, or enjoyment of the individual or a related individual, the registrant is deemed (a) to have made a supply for consideration paid at that time equal to FMV, and (b) except where exempt, to have collected tax calculated on that FMV consideration." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_172_1, and_assoc]

end rule_ITC_172_1

namespace rule_ITC_172_2

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_172_2.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_172_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "registrant is a corporation, partnership, trust, charity, public institution, or non-profit organization" = true ∧
    x.premise "appropriates non-capital commercial property or service for benefit of shareholder/partner/beneficiary/member or related individual in any manner whatever (otherwise than for FMV consideration)" = true ∧
    x.premise "disapplied if s. 170 barred ITC on last acquisition/importation or if s. 173 applies (s. 172(3))" = true ∧
    x.candidate "For Part IX, where a registrant that is a corporation, partnership, trust, charity, public institution, or non-profit organization appropriates non-capital commercial property or a commercial service to or for the benefit of a shareholder, partner, beneficiary, or member (or related individual) in any manner whatever (otherwise than by a supply for FMV consideration), the registrant is deemed (a) to have made a supply for consideration paid at that time equal to FMV, and (b) except where exempt, to have collected tax calculated on that FMV consideration." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_172_2, and_assoc]

end rule_ITC_172_2

namespace rule_ITC_172_3

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_172_3.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_172_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) registrant was barred by s. 170 from claiming an ITC on the last acquisition or importation of the property/service, OR" = true ∧
    x.premise "(b) s. 173 applies to the property or service so appropriated for the purpose of making it available to the person" = true ∧
    x.defeats "172(1)" = false ∧
    x.defeats "172(2)" = false ∧
    x.candidate "Section 172 does not apply to property or a service appropriated by a registrant to or for the benefit of a person where (a) the registrant was, because of section 170, not entitled to claim an ITC on the last acquisition or importation, or (b) section 173 applies to the property or service so appropriated for the purpose of making it available to the person." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_172_3, and_assoc]

end rule_ITC_172_3

namespace rule_ITC_173_1C

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_1C.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_1C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "non-exempt, non-zero-rated supply of property otherwise than by sale to an individual or related person" = true ∧
    x.premise "(a) benefit amount required under ITA s. 6(1)(a), (e), (k), (l), or s. 15(1), OR (b) automobile reimbursement reducing s. 6(1)(e)/(k)/(l) or s. 15(1) benefit" = true ∧
    x.premise "second deeming applies to the extent the registrant acquired, imported, or brought the property into a participating province for the purpose of making that supply" = true ∧
    x.premise "yields to s. 173(3)(a) if a s. 173(2) election is in effect" = true ∧
    x.candidate "Under paragraph 173(1)(c), where a registrant makes a non-exempt, non-zero-rated supply of property otherwise than by sale to an individual (or related person) giving rise to an ITA s. 6(1)(a)/(e)/(k)/(l) or s. 15(1) taxable benefit (or an automobile benefit-reducing reimbursement), the registrant's use in providing the property is deemed for Part IX to be use in commercial activities, and to the extent the registrant acquired, imported, or brought the property into a participating province for making that supply, the registrant is deemed to have so acquired, imported, or brought it in for use in commercial activities." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_1C, and_assoc]

end rule_ITC_173_1C

namespace rule_ITC_173_1D_CONS

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_1D_CONS.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_1D_CONS x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "none of exclusions (d)(i)-(iv) apply (s. 170 ITC bar; s. 173(2) election in effect at start of year; individual/partnership non-exclusive passenger vehicle/aircraft; other non-FI non-primary passenger vehicle/aircraft)" = true ∧
    x.premise "EN/FR numbering note: EN (d)(v)-(vii) correspond to FR (d)(i)-(iii) while EN exclusions (d)(i)-(iv) are FR (d)(iv)-(vii)" = true ∧
    x.defeats "173(1)" = false ∧
    x.candidate "Under subparagraph 173(1)(d)(v) (FR: subpara. (1)(d)(i)), for determining net tax of a registrant making a taxable-benefit supply under s. 173(1) (unless excluded by s. 173(1)(d)(i)-(iv): ITC barred by s. 170, s. 173(2) election in effect at start of year, individual/partnership non-exclusive vehicle/aircraft, or non-FI non-primary vehicle/aircraft), the total of the benefit amount and all reimbursements is deemed to be the total consideration payable for the year." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_1D_CONS, and_assoc]

end rule_ITC_173_1D_CONS

namespace rule_ITC_173_1D_AUTO

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_1D_AUTO.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_1D_AUTO x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "benefit amount is or would be under ITA s. 6(1)(k) or (l) if employee and no reimbursements" = true ∧
    x.premise "none of exclusions (d)(i)-(iv) apply" = true ∧
    x.premise "prose-only formula: prescribed percentage lives in the Automobile Operating Expense Benefit (GST/HST) Regulations (outside this block)" = true ∧
    x.candidate "Under clause 173(1)(d)(vi)(A) (FR: (1)(d)(ii)(A)), where the benefit amount is or would (if the individual were an employee of the registrant and no reimbursements were paid) be required under paragraph 6(1)(k) or (l) of the Income Tax Act to be included in computing the individual's income, the deemed tax calculated on total consideration (benefitAmount + reimbursements) is the prescribed percentage (set by regulations, outside this block) of total consideration." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_1D_AUTO, and_assoc]

end rule_ITC_173_1D_AUTO

namespace rule_ITC_173_1D_NONPART

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_1D_NONPART.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_1D_NONPART x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "clause (A) (ITA s. 6(1)(k)/(l) benefit) does not apply" = true ∧
    x.premise "subclause (B)(I) (participating-province employment establishment for s. 6(1)(a)/(e) or participating-province year-end residence for s. 15(1)) does not apply" = true ∧
    x.premise "none of exclusions (d)(i)-(iv) apply" = true ∧
    x.candidate "Under clause 173(1)(d)(vi)(B)(II), for non-s. 6(1)(k)/(l) taxable benefits outside participating-province cases (i.e., where subclause (I) does not apply), the deemed tax calculated on total consideration (benefitAmount + reimbursements) is (A / B) × C with A = 4% and B = 100% + 4% = 104%, yielding (4/104) × (benefitAmount + reimbursements)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_1D_NONPART, and_assoc]

end rule_ITC_173_1D_NONPART

namespace rule_ITC_173_1D_PART

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_1D_PART.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_1D_PART x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "clause (A) does not apply and none of exclusions (d)(i)-(iv) apply" = true ∧
    x.premise "either (1) ITA s. 6(1)(a)/(e) with last ordinary establishment in a participating province, OR (2) ITA s. 15(1) with year-end residence in a participating province" = true ∧
    x.premise "A = 4% + prescribed percentage (or 4% + participating province tax rate); B = 100% + A" = true ∧
    x.candidate "Under clause 173(1)(d)(vi)(B)(I), for non-s. 6(1)(k)/(l) taxable benefits where either (1) s. 6(1)(a)/(e) employment benefit with the individual's last ordinary work/reporting establishment in a participating province, or (2) s. 15(1) shareholder benefit with year-end residence in a participating province, the deemed tax is (A / B) × C where A = 4% + prescribed participating-province percentage (or 4% + provincial tax rate absent a prescribed percentage), B = 100% + A, and C = total consideration. Note: prose-only formula because B = 100% + A puts a province-dependent rate in the denominator." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_1D_PART, and_assoc]

end rule_ITC_173_1D_PART

namespace rule_ITC_173_1D_TIME

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_1D_TIME.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_1D_TIME x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "s. 173(1) taxable-benefit supply applies and none of exclusions (d)(i)-(iv) apply" = true ∧
    x.premise "(B) applies where the benefit is or would, if no reimbursements were paid, be required under ITA s. 15(1) and relates to a taxation year of the registrant; (A) applies otherwise" = true ∧
    x.candidate "Under subparagraph 173(1)(d)(vii) (FR: (1)(d)(iii)), where none of the exclusions in s. 173(1)(d)(i)-(iv) apply, the deemed tax on an employee or shareholder taxable benefit is deemed to have become collectible and been collected by the registrant (A) except where (B) applies, on the last day of February of the year following the individual's taxation year, and (B) where the benefit is or would, if no reimbursements were paid, be an ITA s. 15(1) shareholder benefit relating to the provision of the property or service in a taxation year of the registrant, on the last day of that taxation year of the registrant." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_1D_TIME, and_assoc]

end rule_ITC_173_1D_TIME

namespace rule_ITC_173_2

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_2.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "registrant" = true ∧
    x.premise "(a) non-FI acquiring by lease or using a leased passenger vehicle or aircraft otherwise than primarily in commercial activities, OR" = true ∧
    x.premise "(b) financial institution acquiring by purchase or lease or using a purchased/leased passenger vehicle or aircraft" = true ∧
    x.invoked "A registrant may elect (effective on the first day of the reporting period) in respect of a passenger vehicle or aircraft where (a) for a non-financial institution, it acquires by lease or uses a leased vehicle/aircraft otherwise than primarily in commercial activities, or (b) for a financial institution, it acquires by purchase or lease or uses a purchased/leased vehicle or aircraft." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_2, and_assoc]

end rule_ITC_173_2

namespace rule_ITC_173_3A

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_3A.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_3A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "election made by the registrant under s. 173(2) in respect of the property becomes effective on a day in a particular reporting period" = true ∧
    x.candidate "Under paragraph 173(3)(a), when a registrant's s. 173(2) election takes effect on a day in a reporting period, notwithstanding paragraph 173(1)(c), the registrant is deemed to have begun on that day to use the vehicle or aircraft exclusively in non-commercial activities and to continue so using it until disposition or lease cessation." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_3A, and_assoc]

end rule_ITC_173_3A

namespace rule_ITC_173_3B1

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_3B1.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_3B1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "registrant" = true ∧
    x.premise "property was last supplied to the registrant by way of lease" = true ∧
    x.premise "s. 173(2) election becomes effective on a day in the particular reporting period" = true ∧
    x.defeats "169(1)" = false ∧
    x.performed "Under subparagraph 173(3)(b)(i), for a leased vehicle/aircraft under an effective s. 173(2) election, no ITC may be claimed in the particular or any subsequent reporting period's s. 238 return for tax on lease consideration reasonably attributable to a period after the effective day." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_3B1, and_assoc]

end rule_ITC_173_3B1

namespace rule_ITC_173_3B2

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_3B2.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_3B2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "registrant" = true ∧
    x.premise "property was last supplied to the registrant by way of lease and s. 173(2) election becomes effective" = true ∧
    x.premise "post-effective-day lease tax was previously claimed as an ITC in an earlier reporting period" = true ∧
    x.performed "Under subparagraph 173(3)(b)(ii), for a leased vehicle/aircraft under an effective s. 173(2) election, where any post-effective-day lease tax referred to in subparagraph (i) was already included in an ITC claimed in a s. 238 return for a reporting period ending before the particular reporting period, that amount must be added in determining the registrant's net tax for the particular reporting period." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_3B2, and_assoc]

end rule_ITC_173_3B2

namespace rule_ITC_173_3C1

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_3C1.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_3C1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "financial institution" = true ∧
    x.premise "s. 173(2) election becomes effective on a day in the particular reporting period" = true ∧
    x.premise "property last supplied by way of sale to a financial institution" = true ∧
    x.premise "cost of the property to the financial institution did not exceed $50,000" = true ∧
    x.defeats "169(1)" = false ∧
    x.performed "Under subparagraph 173(3)(c)(i), where a financial institution makes an effective s. 173(2) election for a vehicle/aircraft last supplied by way of sale whose cost did not exceed $50,000, no ITC may be claimed in the particular or any subsequent reporting period's s. 238 return for tax on its acquisition or subsequent improvements." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_3C1, and_assoc]

end rule_ITC_173_3C1

namespace rule_ITC_173_3C2

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_3C2.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_3C2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "financial institution" = true ∧
    x.premise "s. 173(2) election effective; property last supplied by sale to FI at cost <= $50,000" = true ∧
    x.premise "tax referred to in s. 173(3)(c)(i) was previously claimed as an ITC in an earlier reporting period" = true ∧
    x.performed "Under subparagraph 173(3)(c)(ii), where a financial institution makes an effective s. 173(2) election for a vehicle/aircraft last supplied by sale costing <= $50,000 and any tax referred to in subparagraph (i) was already included in an ITC claimed for a reporting period ending before the particular reporting period, that amount must be added in determining net tax for the particular reporting period." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_3C2, and_assoc]

end rule_ITC_173_3C2

namespace rule_ITC_173_3D

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_3D.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_3D x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "registrant" = true ∧
    x.premise "s. 173(2) election becomes effective on a day in the particular reporting period" = true ∧
    x.premise "tax relates to operating property used/consumed after that day or post-effective-day operating services for the vehicle/aircraft" = true ∧
    x.defeats "169(1)" = false ∧
    x.performed "Under paragraph 173(3)(d), when a s. 173(2) election takes effect, no ITC may be claimed in the particular or any subsequent reporting period for tax on consideration or s. 215/220.05-220.07 value reasonably attributable to (i) operating property used/consumed after the effective day, or (ii) the post-effective-day portion of operating services for that vehicle or aircraft." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_3D, and_assoc]

end rule_ITC_173_3D

namespace rule_ITC_173_3E

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_3E.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_3E x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "registrant" = true ∧
    x.premise "s. 173(2) election becomes effective on a day in the particular reporting period" = true ∧
    x.premise "tax referred to in s. 173(3)(d) was previously claimed as an ITC in a prior reporting period" = true ∧
    x.performed "Under paragraph 173(3)(e), where any operating-expense tax referred to in paragraph 173(3)(d) was already included in an ITC claimed for a reporting period ending before the particular reporting period in which the s. 173(2) election takes effect, that amount must be added in determining the registrant's net tax for the particular reporting period." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_3E, and_assoc]

end rule_ITC_173_3E

namespace rule_ITC_173_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "registrant" = true ∧
    x.performed "An election made under subsection 173(2) must be made in prescribed form containing prescribed information." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_173_4, and_assoc]

end rule_ITC_173_4

namespace rule_ITC_174_NONPART

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_174_NONPART.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_174_NONPART x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) allowance paid to employee, partner, or charity/public-institution volunteer for all-or-substantially-all non-zero-rated taxable supplies acquired in Canada or motor vehicle use in Canada" = true ∧
    x.premise "(b) deductible (or would be deductible if ITA taxpayer carrying on business) under the Income Tax Act" = true ∧
    x.premise "(c) for ITA s. 6(1)(b)(v)-(vii.1) allowances (treating partners and volunteers hypothetically as employees under (c)(ii)), BOTH: payer considered at payment time it would be reasonable AND it is reasonable for the payer to have so considered" = true ∧
    x.premise "B(ii) non-participating-province case (5% rate sourced from s. 165(1))" = true ∧
    x.candidate "For Part IX, where a person pays an allowance to (i) an employee, (ii) a partnership member, or (iii) a volunteer of a charity/public institution for supplies all or substantially all of which are non-zero-rated taxable supplies acquired in Canada in relation to the person's activities or for motor-vehicle use in Canada, and (b) an amount is (or would be if ITA taxpayer in business) deductible under the Income Tax Act, and (c) for an allowance to which ITA s. 6(1)(b)(v), (vi), (vii), or (vii.1) would apply if it were reasonable (and, for partners or volunteers, if the recipient were an employee), the payer considered at payment time that it would be reasonable AND it is reasonable for the payer to have so considered, then (d) the person is deemed to have received a supply, (e) consumption/use by the worker is deemed the person's, and (f) in any non-prescribed-participating-province case (B(ii)), the person is deemed to have paid tax equal to A × (B / C) where B is the s. 165(1) rate (5%) and C = 100% + B = 105% (yielding 5/105 × A; EN/FR numbering note: EN (d)-(f) = FR chapeau, d), e))." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_174_NONPART, and_assoc]

end rule_ITC_174_NONPART

namespace rule_ITC_174_PART

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_174_PART.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_174_PART x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "s. 174(a), (b), and (c) conditions met" = true ∧
    x.premise "B(i): prescribed circumstances relating to a participating province (prescribed percentage B in regulations outside this block)" = true ∧
    x.candidate "Under subparagraph 174(f) B(i), where a qualifying s. 174 allowance (meeting paragraphs (a), (b), and (c) including the two-limb reasonableness test and hypothetical-employee test for partners/volunteers) is paid in prescribed circumstances relating to a participating province, the payer is deemed to have received a supply, to have made the worker's consumption/use, and to have paid tax equal to A × (B / (100% + B)) where B is the percentage determined in prescribed manner. Note: prose-only formula because B is set by regulations outside this block and enters the denominator." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_174_PART, and_assoc]

end rule_ITC_174_PART

namespace rule_ITC_175_1

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_175_1.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_175_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "employee, partner, or charity/public-institution volunteer paid the tax on property/service acquired, imported, or brought in for the person's activities and receives reimbursement" = true ∧
    x.premise "B = lesser(reimbursedPct, personActivitiesPct) (commercial-activity apportionment then enters through s. 169(1))" = true ∧
    x.premise "subject to s. 175(2) partnership-member return-filing exclusion" = true ∧
    x.premise "EN/FR note: EN element A says 'particular province' vs. FR 'province participante'" = true ∧
    x.candidate "Where an employee, partnership member, or charity/public-institution volunteer acquires, imports, or brings into a participating province property or a service in relation to activities of the employer/partnership/charity/public institution (“person”), paid the tax payable, and is reimbursed by the person, then for Part IX: (a) the person is deemed to have received a supply, (b) the worker's consumption/use in relation to the person's activities is deemed the person's, and (c) the person is deemed to have paid tax at the time of reimbursement equal to A × B, where A is the tax paid by the worker (EN/FR note: EN element A says 'bringing into a particular province' whereas FR says « province participante ») and B is the lesser of (i) the percentage of cost reimbursed and (ii) the extent (percentage) acquired/imported/brought in for consumption or use in relation to activities of the person." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_175_1, and_assoc]

end rule_ITC_175_1

namespace rule_ITC_175_2

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_175_2.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_175_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "reimbursement for property or service acquired, imported, or brought into a participating province by a partnership member" = true ∧
    x.premise "paragraph 272.1(2)(b) applies to the acquisition, importation, or bringing in" = true ∧
    x.premise "reimbursement is paid to the member after the member files a s. 238 return claiming an ITC in respect of the property or service" = true ∧
    x.defeats "175(1)" = false ∧
    x.candidate "Subsection 175(1) does not apply to a reimbursement for property or a service acquired, imported, or brought into a participating province by a partnership member where paragraph 272.1(2)(b) (partner ITCs, outside this block) applies and the reimbursement is paid after the member files a s. 238 return claiming an ITC for it." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_175_2, and_assoc]

end rule_ITC_175_2

namespace rule_ITC_175_1_C

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_175_1_C.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_175_1_C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "registrant" = true ∧
    x.premise "(a) beneficiary of a non-insurance warranty on quality, fitness, or performance of tangible property acquires, imports, or brings into a participating province property/service with tax payable" = true ∧
    x.premise "(b) registrant pays reimbursement under the terms of the warranty with written indication that a portion is on account of tax" = true ∧
    x.premise "prose-only formula: A × B / C has variable divisor C" = true ∧
    x.invoked "Under paragraph 175.1(c) (FR: para. (a)), where the beneficiary of a warranty (other than an insurance policy) in respect of the quality, fitness, or performance of tangible property acquires, imports, or brings into a participating province property or a service and tax is payable by the beneficiary, and a registrant pays an amount to the beneficiary under the terms of the warranty as a reimbursement with written indication that a portion is on account of tax, the registrant may claim an ITC for the reporting period of reimbursement equal to A × B / C (“tax reimbursed”), where A is tax payable by the beneficiary, B is the reimbursement, and C is the beneficiary's cost. Note: prose-only formula because Expr does not divide by variable C." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_175_1_C, and_assoc]

end rule_ITC_175_1_C

namespace rule_ITC_175_1_D

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_175_1_D.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_175_1_D x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "beneficiary is a registrant entitled to claim an ITC or Division VI rebate on the property/service" = true ∧
    x.premise "prose-only formula: A × B / C has variable divisor C" = true ∧
    x.candidate "Under paragraph 175.1(d) (FR: para. (b)), where the warranty beneficiary reimbursed under s. 175.1 is a registrant who was entitled to claim an ITC or Division VI rebate on the property or service, the beneficiary is deemed for Part IX to have made a taxable supply and collected tax at the reimbursement time equal to A × B / C, where A is the tax reimbursed under (c), B is the total ITCs and Division VI rebates the beneficiary was entitled to claim, and C is the tax payable by the beneficiary. Note: prose-only formula because Expr does not divide by variable C." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_175_1_D, and_assoc]

end rule_ITC_175_1_D

namespace rule_ITC_176_1_NONPART

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_176_1_NONPART.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_176_1_NONPART x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "subject to Division II; except where s. 167 (business-asset election) applies" = true ∧
    x.premise "(a)-(d): used TPP usual covering/container (not s. 226(1) returnable container) for non-zero-rated goods; no tax payable; acquired for commercial activities; consideration >= registrant's own charge plus tax" = true ∧
    x.premise "element A(b): supply is NOT made in a participating province (5% rate sourced from s. 165(1))" = true ∧
    x.premise "subject to s. 176(2) non-arm's-length FMV cap" = true ∧
    x.defeats "Division II" = false ∧
    x.defeats "169(4)" = false ∧
    x.defeats "170(1)" = false ∧
    x.defeats "170(2)" = false ∧
    x.defeats "167" = false ∧
    x.candidate "Subject to Division II, under s. 176(1) element A(b) (supply made outside a participating province), if a registrant buys in Canada used tangible personal property (other than a s. 226(1) returnable container) that is a usual covering/container for non-zero-rated property, no tax is payable, it is acquired for commercial activities, and consideration paid is at least the consideration plus tax the registrant charges for supplies of such used containers, then (except where s. 167 applies) the registrant is deemed to have paid tax when consideration is paid equal to (A / B) × C where A is the s. 165(1) rate (5%) and B = 100% + A = 105%, yielding (5/105) × C." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_176_1_NONPART, and_assoc]

end rule_ITC_176_1_NONPART

namespace rule_ITC_176_1_PART

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_176_1_PART.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_176_1_PART x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "subject to Division II; except where s. 167 applies; s. 176(1)(a)-(d) met" = true ∧
    x.premise "element A(a): supply is made in a participating province; A = s. 165(1) rate + participating province tax rate, B = 100% + A" = true ∧
    x.premise "subject to s. 176(2) non-arm's-length FMV cap" = true ∧
    x.defeats "Division II" = false ∧
    x.defeats "169(4)" = false ∧
    x.defeats "170(1)" = false ∧
    x.defeats "170(2)" = false ∧
    x.defeats "167" = false ∧
    x.candidate "Subject to Division II, under s. 176(1) element A(a), where a qualifying s. 176(1) supply of a used covering or container is made in a participating province (and s. 167 does not apply), the registrant is deemed to have paid tax equal to (A / B) × C where A is the total of the s. 165(1) rate and the participating province's tax rate, B = 100% + A, and C is consideration paid. Note: prose-only formula because B = 100% + A puts the province-dependent tax rate in the denominator." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_176_1_PART, and_assoc]

end rule_ITC_176_1_PART

namespace rule_ITC_176_2

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_176_2.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_176_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "supplier and registrant do not deal at arm's length" = true ∧
    x.premise "consideration exceeds FMV at time ownership transfers" = true ∧
    x.candidate "For subsection 176(1), where a non-arm's-length person supplies used tangible personal property to a registrant for consideration exceeding FMV at transfer of ownership, the consideration value is deemed equal to FMV (i.e., capped at lesser(considerationPaid, fairMarketValue))." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_176_2, and_assoc]

end rule_ITC_176_2

namespace rule_ITC_177_1D

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_177_1D.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_177_1D x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a)-(c): non-exempt, non-zero-rated non-auction supply of TPP; principal not otherwise required to collect tax; registrant agent acting in commercial activity" = true ∧
    x.premise "principal is a registrant, property last used/acquired in s. 141.01(1) endeavour, and principal and agent jointly elect in writing" = true ∧
    x.candidate "Under paragraph 177(1)(d) (FR: para. (1)(a)), where a principal makes a non-exempt, non-zero-rated non-auction supply of tangible personal property, is not otherwise required to collect tax, and a registrant agent acts in a commercial activity, if the principal is a registrant who last used/acquired the property in a s. 141.01(1) endeavour and principal and agent jointly elect in writing, the supply to the recipient is deemed a taxable supply for (i) all Part IX purposes except determining principal's ITCs on inputs to make that supply, and (ii) determining principal's ITC on the agent's services relating to the supply." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_177_1D, and_assoc]

end rule_ITC_177_1D

namespace rule_ITC_177_1E

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_177_1E.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_177_1E x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "s. 177(1)(a)-(c) met and paragraph (d) does not apply (e.g., non-registrant principal, property not last used/acquired in a s. 141.01(1) endeavour, or no joint written election)" = true ∧
    x.defeats "180" = false ∧
    x.candidate "Under paragraph 177(1)(e) (FR: para. (1)(b)), in any case under s. 177(1)(a)-(c) where paragraph (d) does not apply (including non-registrant principal, property not last used/acquired in a s. 141.01(1) endeavour, or no joint written election), the supply of the tangible personal property to the recipient is deemed for Part IX to be a taxable supply made by the agent (not the principal), and the agent is deemed (for Part IX other than s. 180) not to have supplied agency services to the principal in relation to that supply." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_177_1E, and_assoc]

end rule_ITC_177_1E

namespace rule_ITC_177_1_1A

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_177_1_1A.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_177_1_1A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "registrant" = true ∧
    x.premise "registrant acts in commercial activity as non-auction agent for a person required to collect tax otherwise than via s. 177(1)(d)" = true ∧
    x.premise "joint election in prescribed form containing prescribed information" = true ∧
    x.invoked "Under paragraphs 177(1.1)(a) and (c), where a registrant agent acts (non-auction) on behalf of a supplier required to collect tax (otherwise than as a consequence of s. 177(1)(d)) and both jointly elect in prescribed form containing prescribed information, (a) tax collectible/charged/collected is deemed collectible/charged/collected by the registrant (not the supplier) for determining net tax and applying ss. 222 and 232, and (c) s. 249(1)-(2) threshold amounts are determined as if any consideration due or paid to the supplier had become due or been paid to the registrant." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_177_1_1A, and_assoc]

end rule_ITC_177_1_1A

namespace rule_ITC_177_1_1B

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_177_1_1B.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_177_1_1B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "registrant and supplier" = true ∧
    x.premise "joint election under s. 177(1.1) in prescribed form containing prescribed information is in effect" = true ∧
    x.premise "underpayment/accounting-failure heads (ii), (iv), and (vi) are limited to amounts reasonably attributable to the supply, improper deduction, or bad-debt add-back" = true ∧
    x.performed "Under paragraph 177(1.1)(b), where a registrant and supplier have made a joint election under s. 177(1.1), both are jointly and severally (or solidarily) liable for all Part IX obligations arising upon or as a consequence of (i) tax becoming collectible, (ii) failure to account for or pay net tax or s. 230.1 amounts reasonably attributable to the supply, (iii) improper/excess s. 231 or s. 232 deductions claimed in respect of the supply, (iv) failure to pay net tax underpayment or s. 230.1 amounts reasonably attributable to (iii), (v) bad-debt recovery where s. 231(1) deduction was claimed, or (vi) failure to account for or pay net tax or s. 230.1 amounts reasonably attributable to s. 231(3) bad-debt add-back." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_177_1_1B, and_assoc]

end rule_ITC_177_1_1B

namespace rule_ITC_177_1_11

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_177_1_11.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_177_1_11 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "registrant acts as agent of a supplier in charging and collecting consideration and tax payable on a supply without acting as agent in making the supply" = true ∧
    x.candidate "If a registrant acts as a billing agent of a supplier in charging and collecting consideration and tax payable without acting as agent in making the supply, the registrant is deemed to have acted as agent in making the supply for (a) s. 177(1.1) and (b) if a s. 177(1.1) election is made, any other provision referring to such an elected supply." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_177_1_11, and_assoc]

end rule_ITC_177_1_11

namespace rule_ITC_177_1_12

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_177_1_12.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_177_1_12 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "registrant" = true ∧
    x.premise "registrant and supplier previously made a joint election under s. 177(1.1)" = true ∧
    x.premise "joint revocation made in prescribed form containing prescribed information specifying an effective date" = true ∧
    x.invoked "A registrant and a supplier who jointly made a s. 177(1.1) election may jointly revoke it in prescribed form containing prescribed information with respect to any supply made on or after the effective date specified in the revocation, deeming the election not to have been made for that supply." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_177_1_12, and_assoc]

end rule_ITC_177_1_12

namespace rule_ITC_177_1_2

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_177_1_2.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_177_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "registrant acts as auctioneer and agent in a commercial activity in making a supply by auction of TPP" = true ∧
    x.premise "subject to s. 177(1.3) prescribed-property election exception" = true ∧
    x.defeats "180" = false ∧
    x.candidate "Where a registrant auctioneer acting as auctioneer and agent for a principal in a commercial activity makes a supply by auction of tangible personal property on behalf of the principal, the supply is deemed for Part IX to be a taxable supply made by the auctioneer (not the principal), and the auctioneer is deemed (for Part IX other than s. 180) not to have supplied auction services to the principal in relation to that supply." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_177_1_2, and_assoc]

end rule_ITC_177_1_2

namespace rule_ITC_177_1_3

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_177_1_3.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_177_1_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) supply by auction of prescribed property for another registrant that would otherwise be a taxable supply by the principal" = true ∧
    x.premise "(b) joint election in prescribed form containing prescribed information" = true ∧
    x.premise "(c) all or substantially all consideration for the principal's auction supplies that day is from elected prescribed property" = true ∧
    x.defeats "177(1.2)" = false ∧
    x.candidate "Subsection 177(1.2) does not apply to a particular auction supply of prescribed property (or related auctioneer services) where (a) the auctioneer makes it for another registrant and it would otherwise be a taxable supply by the principal, (b) auctioneer and principal jointly elect in prescribed form containing prescribed information, and (c) all or substantially all of the consideration for auction supplies on that day by the auctioneer for the principal is attributable to elected prescribed-property supplies." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_177_1_3, and_assoc]

end rule_ITC_177_1_3

namespace rule_ITC_177_2

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_177_2.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_177_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "prescribed registrant acting in a commercial activity supplies intangible personal property of an artist on behalf of another person (FR: 'à titre de mandataire')" = true ∧
    x.defeats "148" = false ∧
    x.defeats "249" = false ∧
    x.candidate "For Part IX other than ss. 148 and 249, where a prescribed registrant acting in a commercial activity supplies intangible personal property in respect of a product of an author, performing artist, painter, sculptor, or other artist on behalf of another person (EN/FR note: FR « à titre de mandataire » requires agency), (a) the other person is deemed not to have made the supply, (b) the registrant is deemed to have made it, and (c) the registrant is deemed not to have supplied a service to the other person in relation to it." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_177_2, and_assoc]

end rule_ITC_177_2

namespace rule_ITC_177_1_SOC

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_177_1_SOC x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 177.1, “collective society” means a collective society as defined in section 2 of the Copyright Act (outside this block) that is a registrant." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_177_1_SOC, and_assoc]

end rule_ITC_177_1_SOC

namespace rule_ITC_177_1_COPY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_177_1_COPY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 177.1, the expressions “collecting body”, “eligible author”, “eligible maker”, and “eligible performer” have the same meanings as in section 79 of the Copyright Act (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_177_1_COPY, and_assoc]

end rule_ITC_177_1_COPY

namespace rule_ITC_177_1_LEVY

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_177_1_LEVY.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_177_1_LEVY x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "supplier is a collecting body or collective society making a taxable supply to an eligible author/maker/performer or collective society" = true ∧
    x.premise "supply includes collecting or distributing the Copyright Act s. 82 levy" = true ∧
    x.candidate "If a collecting body or collective society makes a taxable supply to an eligible author, eligible maker, eligible performer, or collective society that includes collecting or distributing the Copyright Act s. 82 private-copying levy, the consideration value for determining tax payable is deemed equal to A - B (floored at nil by section 125), where A is the consideration otherwise determined and B is the part exclusively attributable to the levy collection/distribution service." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_177_1_LEVY, and_assoc]

end rule_ITC_177_1_LEVY

namespace rule_ITC_178_7_1

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_7_1.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_7_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "excludes services meeting both (a)(i)-(iii) and (b) public-sector-body recipient" = true ∧
    x.candidate "For section 178.7, “specified service” means any service other than a service that (a) is (i) care, employment, or employment training of individuals with disabilities, (ii) employment placement for such individuals, or (iii) instruction to assist them in securing employment, AND (b) has a public sector body or government/municipality-established board, commission, or body as its recipient." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_7_1, and_assoc]

end rule_ITC_178_7_1

namespace rule_ITC_178_7_2

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_7_2.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_7_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "charity" = true ∧
    x.premise "(a) one of the charity's main purposes is employment/training/placement/instruction for individuals with disabilities" = true ∧
    x.premise "(b) regularly supplies specified services performed in whole or in part by individuals with disabilities" = true ∧
    x.invoked "A charity may apply to the Minister in prescribed form containing prescribed information to be designated for the purposes of paragraph 1(d.1) of Part V.1 of Schedule V (outside this block) if (a) one of its main purposes is providing employment, employment training, employment placement services, or instructional services to assist individuals with disabilities in securing employment, and (b) it regularly supplies specified services performed in whole or in part by individuals with disabilities." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_7_2, and_assoc]

end rule_ITC_178_7_2

namespace rule_ITC_178_7_3

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_7_3.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_7_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister" = true ∧
    x.premise "(a) Minister is satisfied conditions 178.7(2)(a) and (b) are met" = true ∧
    x.premise "(b) no voluntary revocation under s. 178.7(4) became effective in the 365-day period ending immediately before the effective day" = true ∧
    x.invoked "On application under s. 178.7(2), the Minister may by written notice designate the charity for para. 1(d.1) of Part V.1 of Schedule V (effective on the first day of a specified reporting period) if (a) satisfied conditions (2)(a) and (b) are met, and (b) no revocation under s. 178.7(4) pursuant to a charity request became effective in the 365-day period ending immediately before that effective day." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_7_3, and_assoc]

end rule_ITC_178_7_3

namespace rule_ITC_178_7_4

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_7_4.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_7_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister" = true ∧
    x.premise "(a) Minister is satisfied conditions (2)(a)-(b) are no longer met, OR" = true ∧
    x.premise "(b) charity requests revocation in writing AND the designation had not become effective in the 365-day period ending immediately before the effective day of revocation" = true ∧
    x.invoked "The Minister may by written notice revoke a charity's s. 178.7 designation (effective on the first day of a specified reporting period) if (a) satisfied conditions (2)(a) and (b) are no longer met, or (b) the charity requests revocation in writing and the designation had not become effective in the 365-day period ending immediately before that effective day of revocation." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_7_4, and_assoc]

end rule_ITC_178_7_4

namespace rule_ITC_178_8_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 178.8, “specified supply” means a supply of goods that (a) are imported at any time after the supply is made, or (b) have been imported in circumstances where section 144 (outside this block) deems the supply made outside Canada." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_1, and_assoc]

end rule_ITC_178_8_1

namespace rule_ITC_178_8_2

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_2.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "subject to ss. 178.8(4) and (7), and scope exclusions in ss. 178.8(8) and (9)" = true ∧
    x.premise "recipient of specified supply made outside Canada does not supply the goods outside Canada before release" = true ∧
    x.premise "goods imported for consumption, use, or supply by the recipient" = true ∧
    x.defeats "178.8(4)" = false ∧
    x.defeats "178.8(7)" = false ∧
    x.candidate "Subject to subsections 178.8(4) and (7), if a recipient of a specified supply of goods made outside Canada does not supply the goods outside Canada before release and the recipient or another person imported them for consumption, use, or supply by the recipient (“constructive importer”), the constructive importer is deemed to have imported the goods and any Division III tax paid or payable is deemed paid or payable by or on behalf of the constructive importer (not any other person)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_2, and_assoc]

end rule_ITC_178_8_2

namespace rule_ITC_178_8_3

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_3.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "registrant" = true ∧
    x.premise "registrant makes taxable specified supply of goods outside Canada to constructive importer" = true ∧
    x.premise "absent s. 178.8(2), Division III tax is paid or payable by or on behalf of the registrant" = true ∧
    x.premise "agreement in prescribed form containing prescribed information" = true ∧
    x.invoked "If a registrant makes a taxable specified supply of goods outside Canada to a constructive importer and Division III tax is (absent s. 178.8(2)) paid or payable by or on behalf of the registrant, the registrant and recipient may at any time agree in prescribed form containing prescribed information to have subsection 178.8(4) apply." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_3, and_assoc]

end rule_ITC_178_8_3

namespace rule_ITC_178_8_4A

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_4A.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_4A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "s. 178.8(3) agreement in place and no conflicting s. 178.8(5) agreement" = true ∧
    x.candidate "Under paragraph 178.8(4)(a), when a s. 178.8(3) agreement is entered into (and the constructive importer has not made a s. 178.8(5) agreement), the supply is deemed made in Canada: (i) for an individual constructive importer to whom goods are shipped to a Canadian destination, at the mail/courier address or specified carriage/common-carrier destination, and (ii) in any other case, at the place of release." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_4A, and_assoc]

end rule_ITC_178_8_4A

namespace rule_ITC_178_8_4B

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_4B.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_4B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "s. 178.8(3) agreement in place and no conflicting s. 178.8(5) agreement" = true ∧
    x.premise "except if s. 155(1) applies" = true ∧
    x.premise "additional consideration includes only amounts not otherwise included in the base consideration" = true ∧
    x.defeats "155(1)" = false ∧
    x.candidate "Under paragraph 178.8(4)(b), when a s. 178.8(3) agreement applies (with no s. 178.8(5) agreement and except if s. 155(1) non-arm's-length FMV rule applies), consideration for the supply is deemed equal to base consideration otherwise determined for Part IX plus any additional consideration (not otherwise included in that consideration) paid or required to be paid by the constructive importer to the registrant at a particular time for non-Part-IX duties/taxes (Customs Tariff, Excise Act 2001, SIMA, etc.), and despite section 168, tax on the additional consideration becomes payable at that particular time." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_4B, and_assoc]

end rule_ITC_178_8_4B

namespace rule_ITC_178_8_4CD

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_4CD.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_4CD x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "registrant and constructive importer entered into a s. 178.8(3) agreement" = true ∧
    x.premise "constructive importer has not entered into a s. 178.8(5) agreement for Division III tax on the importation" = true ∧
    x.candidate "Under paragraphs 178.8(4)(c) and (d), when a s. 178.8(3) agreement applies (with no s. 178.8(5) agreement), (c) the registrant supplier is deemed to have imported the goods for supply in commercial activities, and (d) Division III tax paid or payable on the importation is deemed paid or payable by or on behalf of the registrant (not any other person), enabling the registrant's ITC." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_4CD, and_assoc]

end rule_ITC_178_8_4CD

namespace rule_ITC_178_8_5

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_5.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "person" = true ∧
    x.premise "constructive importer deemed importer under s. 178.8(2)" = true ∧
    x.premise "specified importer identified under Customs Act s. 32 and paid Division III tax (absent s. 178.8(2))" = true ∧
    x.premise "not barred by s. 178.8(6) (s. 263.01 rebate exclusion)" = true ∧
    x.invoked "If a constructive importer is deemed importer under s. 178.8(2) while another person (“specified importer”) was identified as Customs Act s. 32 importer and (absent s. 178.8(2)) paid Division III tax, the constructive importer and specified importer may agree in writing to have subsection 178.8(7) apply to that amount (subject to s. 178.8(6))." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_5, and_assoc]

end rule_ITC_178_8_5

namespace rule_ITC_178_8_6

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_6.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "s. 263.01 would bar a rebate to the constructive importer had the constructive importer paid the Division III tax" = true ∧
    x.defeats "178.8(5)" = false ∧
    x.candidate "Subsection 178.8(5) does not apply to any amount for which, because of section 263.01 (outside this block), the constructive importer would not be entitled to a rebate if the constructive importer had paid the Division III tax." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_6, and_assoc]

end rule_ITC_178_8_6

namespace rule_ITC_178_8_7AB

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_7AB.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_7AB x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "constructive importer and specified importer entered into a s. 178.8(5) agreement" = true ∧
    x.premise "constructive importer has not entered into a s. 178.8(3) agreement with the supplier" = true ∧
    x.premise "specified importer issues a prescribed tax adjustment note indicating the rebate, abatement, or refund amount within a reasonable time" = true ∧
    x.candidate "Under paragraphs 178.8(7)(a) and (b), when a s. 178.8(5) agreement is in effect (and no s. 178.8(3) agreement exists), (a) ss. 215.1(2)-(3) and 216(6)-(7) apply as if the specified importer had imported the goods and paid the tax, provided the specified importer issues a prescribed “tax adjustment note” (in prescribed form containing prescribed information, indicating the amount of the rebate, abatement, or refund) within a reasonable time after any rebate, abatement, or refund is granted, and (b) ss. 215.1(2)-(3) are read without subparagraphs (a)(i)-(ii) and paragraph (c)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_7AB, and_assoc]

end rule_ITC_178_8_7AB

namespace rule_ITC_178_8_7C

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_7C.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_7C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "constructive importer" = true ∧
    x.premise "s. 178.8(5) agreement in effect (no s. 178.8(3) agreement)" = true ∧
    x.premise "constructive importer receives a tax adjustment note indicating a rebate, abatement, or refund amount" = true ∧
    x.premise "(ii) recaptured to the extent previously included in an ITC or covered by entitlement to Schedule VII s. 5 warranty replacement goods; (iii) the rebated, abated, or refunded amount was included in determining a Division VI rebate paid to, or applied to a liability of, the constructive importer before the particular day the tax adjustment note is received, and that rebate exceeds the Division VI rebate to which the constructive importer would have been entitled if the amount rebated, abated, or refunded had not been paid" = true ∧
    x.defeats "232" = false ∧
    x.performed "Under paragraph 178.8(7)(c), on receiving a tax adjustment note indicating a rebate, abatement, or refund, (i) the amount is deemed recovered tax and (except for s. 232) the note is deemed a s. 232 credit note, (ii) the constructive importer must add the amount to net tax for the period of receipt to the extent previously included in an ITC (or to the extent the constructive importer is or was entitled to be compensated under a warranty for loss from those circumstances by receiving a supply of replacement parts or replacement property included in s. 5 of Schedule VII), and (iii) if the rebated, abated, or refunded amount was included in determining a Division VI rebate paid to, or applied to a liability of, the constructive importer before the particular day the tax adjustment note is received, and that rebate exceeds the Division VI rebate to which the constructive importer would have been entitled if the amount rebated, abated, or refunded had not been paid, the constructive importer shall pay the excess to the Receiver General under s. 264 as if it were an excess Division VI rebate paid on the day its return for the reporting period including the particular day is due (if registrant), or on the last day of the calendar month immediately following the calendar month including the particular day (otherwise)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_7C, and_assoc]

end rule_ITC_178_8_7C

namespace rule_ITC_178_8_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "178.8(9)" = false ∧
    x.defeats "Division III" = false ∧
    x.defeats "220.07" = false ∧
    x.defeats "236.3" = false ∧
    x.defeats "273.1" = false ∧
    x.defeats "Schedule VII" = false ∧
    x.candidate "Subject to subsection 178.8(9), subsections 178.8(2) to (7) apply for Part IX other than (a) Division III except ss. 215.1(2)-(3) and 216(6)-(7), (b) ss. 220.07, 236.3, and 273.1, (c) Schedule VII, and (d) the Non-Taxable Imported Goods (GST/HST) Regulations and Value of Imported Goods (GST/HST) Regulations." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_8, and_assoc]

end rule_ITC_178_8_8

namespace rule_ITC_178_8_9

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_9.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_9 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "goods imported in circumstances where s. 169(2) applies, or where s. 180 or s. 211.23(1)(c)(i) deems tax paid equal to Division III tax" = true ∧
    x.defeats "178.8(2)" = false ∧
    x.defeats "178.8(3)" = false ∧
    x.defeats "178.8(4)" = false ∧
    x.defeats "178.8(5)" = false ∧
    x.defeats "178.8(6)" = false ∧
    x.defeats "178.8(7)" = false ∧
    x.candidate "Subsections 178.8(2) to (7) do not apply to goods imported in circumstances where subsection 169(2) applies or where section 180 or subparagraph 211.23(1)(c)(i) deems a person to have paid tax equal to Division III import tax." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_9, and_assoc]

end rule_ITC_178_8_9

namespace rule_ITC_178_8_10

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_10.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_10 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister" = true ∧
    x.premise "registrant and constructive importer enter into a s. 178.8(3) agreement in respect of a previous importation of goods" = true ∧
    x.invoked "If a registrant and constructive importer enter into a s. 178.8(3) agreement for a previous importation, the Minister has, despite section 298 (normal assessment limitation period, outside this block), until four years after the agreement date to make any assessment, reassessment, or additional assessment to account for amounts payable or remittable under s. 178.8(4)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_178_8_10, and_assoc]

end rule_ITC_178_8_10

namespace rule_ITC_180

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_180.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_180 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "non-resident is not registered under Subdivision D of Division V" = true ∧
    x.premise "(a)(i) delivery/availability in Canada before non-resident use in Canada, OR (a)(ii) transfer of possession of non-resident TPP to registrant for taxable commercial service" = true ∧
    x.premise "(b) non-resident paid Division III or s. 179(1) tax" = true ∧
    x.premise "(c) non-resident provides to the particular person evidence, satisfactory to the Minister, that the tax has been paid (EN/FR divergence: FR says 'remet à l’inscrit des documents')" = true ∧
    x.candidate "For determining an ITC or s. 259/260 rebate of a particular person, where an unregistered non-resident (a)(i) supplies tangible personal property and delivers/makes it available in Canada before using it in Canada, or (a)(ii) transfers physical possession in Canada of non-resident-owned TPP to a registrant to supply a taxable commercial service in Canada to the non-resident, (b) paid Division III import tax or s. 179(1) drop-shipment tax, and (c) provides to the particular person evidence, satisfactory to the Minister, that the tax has been paid (EN/FR divergence: FR reads « remet à l’inscrit des documents », narrowing recipient to a registrant even though para. (a)(i) covers non-registrant s. 259/260 rebate claimants; broader EN text carried), then (d) the particular person is deemed to have paid equal tax at the time the non-resident paid it, and (e) in case (a)(ii), is deemed to have acquired the property exclusively for commercial activities." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_180, and_assoc]

end rule_ITC_180

namespace rule_ITC_180_01

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_180_01.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_180_01 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "non-resident person" = true ∧
    x.premise "a particular person is deemed under paragraph 180(d) to have paid tax equal to tax paid by a non-resident person" = true ∧
    x.defeats "232(3)" = false ∧
    x.performed "If a particular person is deemed under paragraph 180(d) to have paid tax equal to tax paid by a non-resident person, then (a) subsection 232(3) (tax adjustment/credit notes, outside this block) does not apply to the tax paid by the non-resident, and (b) no portion of that tax may be rebated, refunded, remitted, or otherwise recovered by the non-resident under the ETA or any other Act of Parliament." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_180_01, and_assoc]

end rule_ITC_180_01

namespace rule_ITC_199_1

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_199_1.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_199_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) property of a financial institution or prescribed registrant, OR (b) passenger vehicle or aircraft of an individual or partnership registrant" = true ∧
    x.defeats "199(2)" = false ∧
    x.defeats "199(3)" = false ∧
    x.defeats "199(4)" = false ∧
    x.candidate "Section 199 (capital personal property primary-use rule) does not apply in respect of (a) property of a registrant that is a financial institution or a prescribed registrant, or (b) a passenger vehicle or aircraft of an individual or partnership registrant (governed by s. 202)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_199_1, and_assoc]

end rule_ITC_199_1

namespace rule_ITC_199_2A

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_199_2A.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_199_2A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "registrant" = true ∧
    x.premise "s. 199 applies (not FI, prescribed registrant, or individual/partnership passenger vehicle or aircraft)" = true ∧
    x.premise "capital personal property was not acquired, imported, or brought in for use primarily in commercial activities" = true ∧
    x.defeats "169(1)" = false ∧
    x.performed "Under paragraph 199(2)(a), where a registrant (to whom s. 199 applies) acquires, imports, or brings into a participating province personal property for use as capital property, no tax payable on that acquisition, importation, or bringing in may be included in determining an ITC for any reporting period unless the property was acquired, imported, or brought in for use primarily in commercial activities." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_199_2A, and_assoc]

end rule_ITC_199_2A

namespace rule_ITC_199_2B

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_199_2B.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_199_2B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "s. 199 applies and capital personal property acquired, imported, or brought in for use primarily in commercial activities" = true ∧
    x.candidate "Under paragraph 199(2)(b), where a registrant (to whom s. 199 applies) acquires, imports, or brings into a participating province personal property for use as capital property primarily in commercial activities, the registrant is deemed for Part IX to have acquired, imported, or brought it in for use exclusively in commercial activities." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_199_2B, and_assoc]

end rule_ITC_199_2B

namespace rule_ITC_199_3

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_199_3.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_199_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "s. 199 applies; personal property last acquired or imported for use as capital property but not for use primarily in commercial activities" = true ∧
    x.premise "registrant begins at a particular time to use the property as capital property primarily in commercial activities" = true ∧
    x.premise "except where the registrant becomes a registrant at the particular time" = true ∧
    x.candidate "For Part IX, where a registrant who last acquired or imported personal property for use as capital property, but not for use primarily in commercial activities, begins at a particular time to use it as capital property primarily in commercial activities (except where the registrant becomes a registrant at the particular time), the registrant is deemed (a) to have received a supply by sale at that time and (b) except where exempt, to have paid tax equal to the property's basic tax content at that time." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_199_3, and_assoc]

end rule_ITC_199_3

namespace rule_ITC_199_4

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_199_4.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_199_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "registrant" = true ∧
    x.premise "s. 199 applies; registrant acquires, imports, or brings into a participating province an improvement to capital personal property" = true ∧
    x.premise "capital property is not used primarily in commercial activities when the improvement tax becomes payable or is paid without having become payable" = true ∧
    x.defeats "169(1)" = false ∧
    x.performed "Where a registrant (to whom s. 199 applies) acquires, imports, or brings into a participating province an improvement to capital personal property, no tax payable on that improvement may be included in an ITC unless, when that tax becomes payable or is paid without having become payable, the capital property is used primarily in commercial activities (EN/FR note: FR uses affirmative structure « est incluse ... si », silent on failing case; shared meaning supports prohibition)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_199_4, and_assoc]

end rule_ITC_199_4

namespace rule_ITC_199_5

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_199_5.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_199_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "individual registrant uses a capital-property musical instrument in employment or in a business carried on by a partnership of which the individual is a member" = true ∧
    x.candidate "For subsections 199(2) and (3) and 200(2) and (3), where an individual registrant uses a musical instrument that is capital property in employment or in a business carried on by a partnership of which the individual is a member, that use is deemed to be use in commercial activities of the individual." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_199_5, and_assoc]

end rule_ITC_199_5

namespace rule_ITC_201

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_201.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_201 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "passenger vehicle acquired, imported, or brought into a participating province as capital property in commercial activities" = true ∧
    x.premise "A is hypothetical tax on the ITA s. 13(7)(g)-(i) ceiling acquired (i) in that participating province (if bringing in) or (ii) in Canada (otherwise)" = true ∧
    x.premise "B = 100% - s. 259 specified percentage when s. 199(3)/206(2)-(3) or bringing-in AND registrant was previously entitled to claim a s. 259 rebate on the vehicle or any improvement; otherwise 100%" = true ∧
    x.premise "C = prior vehicle/improvement ITCs when bringing into a participating province; otherwise 0" = true ∧
    x.candidate "For determining a registrant's ITC on a passenger vehicle acquired, imported, or brought into a participating province as capital property in commercial activities, the tax payable is deemed to be the lesser of (a) actual tax payable and (b) (A × B) - C (floored at nil by section 125), where A is the tax that would be payable if the registrant acquired the vehicle at that time — (i) in that participating province (where bringing the vehicle into a participating province) or (ii) in Canada (in any other case) — for consideration equal to the applicable ITA s. 13(7)(g)-(i) capital cost ceiling (Reg. 7307(1)(b)/(1.1) read without description of B); B is (i) 100% minus the s. 259 specified percentage if deemed acquired under s. 199(3)/206(2)/(3) or brought into a participating province and the registrant was previously entitled to claim a s. 259 rebate in respect of the vehicle or any improvement to it, or (ii) 100% otherwise; and C is (i) prior vehicle/improvement ITCs when bringing into a participating province, or (ii) zero otherwise." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_201, and_assoc]

end rule_ITC_201

namespace rule_ITC_202_1

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_202_1.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_202_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "registrant" = true ∧
    x.premise "consideration for passenger vehicle improvement pushes vehicle cost above the ITA s. 13(7)(g)-(i) capital cost ceiling" = true ∧
    x.premise "typed formula models the disallowed excess cost base excess(newVehicleCost, capitalCostCeiling) on which tax is barred" = true ∧
    x.defeats "169(1)" = false ∧
    x.performed "If consideration paid or payable by a registrant for an improvement to a passenger vehicle increases the vehicle's cost above the applicable ITA s. 13(7)(g)-(i) passenger-vehicle capital cost ceiling (Reg. 7307(1)(b)/(1.1) read without description of B), no tax calculated on that excess (excess(newVehicleCost, capitalCostCeiling)) may be included in determining an ITC for any reporting period." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_202_1, and_assoc]

end rule_ITC_202_1

namespace rule_ITC_202_2

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_202_2.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_202_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "registrant" = true ∧
    x.premise "registrant is an individual or partnership; capital passenger vehicle or aircraft" = true ∧
    x.premise "excludes tax deemed payable under s. 202(4)" = true ∧
    x.premise "not acquired, imported, or brought in for use exclusively in commercial activities" = true ∧
    x.defeats "169(1)" = false ∧
    x.performed "Where an individual or partnership registrant acquires, imports, or brings into a participating province a passenger vehicle or aircraft as capital property, no tax payable (other than tax deemed payable under s. 202(4)) may be included in determining an ITC unless the vehicle or aircraft was acquired, imported, or brought in for use exclusively in commercial activities." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_202_2, and_assoc]

end rule_ITC_202_2

namespace rule_ITC_202_3

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_202_3.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_202_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "registrant" = true ∧
    x.premise "individual or partnership registrant acquires, imports, or brings into a participating province an improvement to a capital passenger vehicle or aircraft" = true ∧
    x.premise "vehicle or aircraft was not used exclusively in commercial activities throughout the period from the later of original acquisition/importation and becoming a registrant until improvement tax becomes payable or is paid" = true ∧
    x.defeats "169(1)" = false ∧
    x.performed "Where an individual or partnership registrant acquires, imports, or brings into a participating province an improvement to a capital passenger vehicle or aircraft, no tax payable on the improvement may be included in an ITC unless throughout the period from the later of original acquisition/importation and registration until the improvement tax becomes payable or is paid, the vehicle or aircraft was used exclusively in commercial activities." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_202_3, and_assoc]

end rule_ITC_202_3

namespace rule_ITC_202_4A

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_202_4A.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_202_4A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "individual or partnership registrant; capital passenger vehicle or aircraft acquired/imported (or s. 202(5) deemed) not for exclusive commercial use" = true ∧
    x.premise "subpara. A(i): GST-only tax (5% sourced from s. 165(1), so C/D = 5/105)" = true ∧
    x.premise "subpara. B(ii): no ITA s. 6(1)(e) or s. 15(1) benefit included in an individual's income for a year ending in the registrant's taxation year" = true ∧
    x.premise "applies on the last day of each taxation year of the registrant ending after the acquisition/importation time" = true ∧
    x.premise "EN/FR note: EN 'that was deducted' vs. FR 'applicable'" = true ∧
    x.candidate "Notwithstanding subsections 202(2) and (3), where an individual or partnership registrant acquires or imports a capital passenger vehicle or aircraft not for exclusive commercial use and GST-only tax applies (s. 165(1), s. 212, s. 218, or s. 202(5) without s. 165(2) tax — subpara. A(i)), and no ITA s. 6(1)(e) or s. 15(1) benefit applies (subpara. B(ii)), the registrant is deemed (a) to have acquired the vehicle/aircraft on the last day of each taxation year ending after that time and (b) to have paid tax equal to (5/105) × CCA deducted for commercial activities under the Income Tax Act (EN/FR divergence: EN 'that was deducted' requires actual deduction vs. FR « applicable »; narrower EN reading carried)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_202_4A, and_assoc]

end rule_ITC_202_4A

namespace rule_ITC_202_4B

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_202_4B.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_202_4B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "individual or partnership registrant; capital passenger vehicle or aircraft not for exclusive commercial use; applies on last day of each taxation year ending after that time" = true ∧
    x.premise "subpara. A(ii): provincial-only tax E/(100%+E); A(iii): combined HST G/(100%+G); A(iv): prescribed rate I/(100%+I)" = true ∧
    x.premise "prose-only formula: variable province/prescribed rate in denominator" = true ∧
    x.candidate "Under subparagraphs 202(4)(b) A(ii) to (iv), notwithstanding ss. 202(2)-(3), for non-exclusive individual/partnership capital passenger vehicles or aircraft where participating-province or prescribed tax applies (bringing in from non-participating province / s. 220.06 -> E/(100%+E); HST under s. 165(2)/212.1/218.1(1) -> (s. 165(1)+provRate)/(100%+s. 165(1)+provRate); any other case -> prescribed rate I/(100%+I)), the registrant is deemed to have acquired the vehicle/aircraft on the last day of each taxation year ending after that time and to have paid tax A × B (CCA deducted under B(ii), or nil under B(i)). Note: prose-only formula because the provincial or prescribed rate enters the denominator." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_202_4B, and_assoc]

end rule_ITC_202_4B

namespace rule_ITC_202_4_NIL

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_202_4_NIL.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_202_4_NIL x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "ITA s. 6(1)(e) or s. 15(1) amount included in an individual's income for a taxation year ending in the registrant's taxation year" = true ∧
    x.candidate "Under subparagraph 202(4)(b) B(i), where an amount in respect of the passenger vehicle or aircraft is required by paragraph 6(1)(e) (automobile standby charge) or subsection 15(1) (shareholder benefit) of the Income Tax Act to be included in computing an individual's income for a taxation year ending in the registrant's taxation year, B is nil and the deemed tax paid under s. 202(4) is 0." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_202_4_NIL, and_assoc]

end rule_ITC_202_4_NIL

namespace rule_ITC_202_5

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_202_5.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_202_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "registrant is deemed under s. 203 to have made a taxable supply of a passenger vehicle or aircraft" = true ∧
    x.candidate "For subsection 202(4), where a registrant is deemed under section 203 (sale/change-in-use of passenger vehicle, outside this block) to have made a taxable supply of a passenger vehicle or aircraft, (a) the registrant is deemed to have acquired it at that time, and (b) tax is deemed payable at that time by the registrant." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_202_5, and_assoc]

end rule_ITC_202_5

namespace rule_ITC_225_1_1

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_1_1.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "excludes (a) sale of real/capital property, (b) ss. 175.1/181.1/183(5)-(6) deemed supplies, (c) ss. 172(2)/173(1) benefits/appropriations, and (d) ss. 177(1)/(1.2) agent supplies" = true ∧
    x.candidate "In section 225.1, “specified supply” means a taxable supply other than (a) a supply by way of sale of real property or capital property, (b) a supply deemed under s. 175.1, s. 181.1, or s. 183(5)/(6), (c) a supply to which s. 172(2) or s. 173(1) applies, and (d) a supply deemed under s. 177(1) or (1.2) to have been made by an agent." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_1_1, and_assoc]

end rule_ITC_225_1_1

namespace rule_ITC_225_1_2

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_1_2.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "registrant is a charity (not designated under s. 178.7 per s. 225.1(11) and no active s. 225.1(6) opt-out election)" = true ∧
    x.premise "each deduction or ITC element in B(a), (b), (b.1), (b.2), (c), and (d) must be claimed in the return under Division V filed for the particular reporting period" = true ∧
    x.premise "subject to double-counting and recovery restrictions in ss. 225.1(3), (4), (4.1)" = true ∧
    x.defeats "225.1(7)" = false ∧
    x.candidate "Subject to subsection 225.1(7) (and unless elected out under s. 225.1(6) or designated under s. 178.7 per s. 225.1(11)), a registrant charity's net tax for a particular reporting period equals the positive or negative amount A - B, where A = 60% of tax collectible/collected on specified supplies + 100% of tax on real/capital property sales, s. 172(2)/173(1) supplies, and s. 177(1)/(1.1)/(1.2) agency supplies + 100% of mistaken tax collected (b.1) + s. 231(3)/232(3) real/capital property additions (c) + s. 238.1(4) additions (d); and B (each element claimed in the return under Division V filed for the particular reporting period) = 100% of restricted ITCs for the particular and preceding reporting periods (real property purchases, capital personal property, improvements, agent-sold TPP under s. 177(1.1)/(1.2), s. 180(e)/177 TPP) (a) + 60% of specified-supply s. 232(2)/234(2)-(3) deductions (b) + 60% of s. 232.01(5)(a)/232.02(4)(a) deductions (b.1) + 100% of s. 232(1) specified-supply mistaken-tax adjustments (b.2) + 100% of real/capital property s. 231(1)/232(3)/234 deductions (c) + 100% of unclaimed ITCs from prior reporting periods to which s. 225.1(2) did not apply (d)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_1_2, and_assoc]

end rule_ITC_225_1_2

namespace rule_ITC_225_1_3

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_1_3.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_1_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "charity" = true ∧
    x.premise "amount was already included in total A of s. 225.1(2) for a preceding reporting period of the charity" = true ∧
    x.defeats "225.1(2)" = false ∧
    x.performed "An amount must not be included in determining total A under subsection 225.1(2) for a charity's reporting period to the extent it was included in total A for a preceding reporting period." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_1_3, and_assoc]

end rule_ITC_225_1_3

namespace rule_ITC_225_1_4

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_1_4.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_1_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "charity" = true ∧
    x.premise "to the extent that the amount was claimed or included as an input tax credit or deduction in determining net tax for a preceding reporting period of the charity" = true ∧
    x.premise "disallowed unless (a) the charity was disentitled earlier solely for not satisfying s. 169(4) before the return for that preceding period was filed, AND (b) where claiming the amount in a return for the particular period and the Minister has not disallowed the amount as an ITC in assessing net tax for that preceding period, (i) written error report to the Minister at or before filing, and (ii) if not reported at least 3 months before the s. 298(1) assessment limitation expires (i.e., reported less than 3 months before expiry), payment of the amount and applicable interest to the Receiver General at or before filing" = true ∧
    x.defeats "225.1(2)" = false ∧
    x.performed "An amount must not be included in total B under subsection 225.1(2) for a charity's reporting period to the extent it was already claimed/included as an ITC or deduction in a preceding reporting period, unless (a) the charity was disentitled earlier solely for failing s. 169(4) documentary requirements before filing, and (b) if not disallowed by assessment, the charity reports the error in writing to the Minister at or before filing, and if reported less than three months before the s. 298(1) assessment limitation expires, pays the amount and interest to the Receiver General at or before filing." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_1_4, and_assoc]

end rule_ITC_225_1_4

namespace rule_ITC_225_1_4_1

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_1_4_1.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_1_4_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "charity" = true ∧
    x.premise "before period-end, amount was (a) included in a s. 232(3) credit/debit note adjustment, OR (b) otherwise rebated, refunded, remitted, or recovered under any Act of Parliament" = true ∧
    x.defeats "225.1(2)" = false ∧
    x.performed "An amount must not be included in total B under subsection 225.1(2) for a charity's reporting period to the extent that before period-end it (a) was included in an adjustment/refund/credit with a s. 232(3) credit note received or debit note issued, or (b) was otherwise rebated, refunded, remitted, or recovered under the ETA or any other Act of Parliament." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_1_4_1, and_assoc]

end rule_ITC_225_1_4_1

namespace rule_ITC_225_1_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_1_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "231-236" = false ∧
    x.candidate "Sections 231 to 236 (bad debts, tax adjustments/credit notes, patronage dividends, net-tax deductions, and meals/entertainment recapture rules, outside this block) do not apply in determining a charity's net tax under subsection 225.1(2) except as otherwise provided in section 225.1." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_1_5, and_assoc]

end rule_ITC_225_1_5

namespace rule_ITC_225_1_6

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_1_6.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_1_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "charity" = true ∧
    x.premise "charity makes supplies outside Canada or zero-rated supplies in ordinary course of business, OR all or substantially all of its supplies are taxable supplies" = true ∧
    x.defeats "225.1(2)" = false ∧
    x.invoked "A charity that makes supplies outside Canada or zero-rated supplies in the ordinary course of a business, or all or substantially all of whose supplies are taxable supplies, may elect not to determine its net tax under subsection 225.1(2), in which case s. 225.1(2) does not apply for any reporting period during which the election is in effect." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_1_6, and_assoc]

end rule_ITC_225_1_6

namespace rule_ITC_225_1_7

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_1_7.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_1_7 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "charity" = true ∧
    x.premise "charity makes an election under s. 225.1(6)" = true ∧
    x.performed "A charity's opt-out election under s. 225.1(6) must (a) be filed in prescribed manner and form with prescribed information, (b) specify an effective day that is the first day of a reporting period, (c) remain in effect until a revocation takes effect, and (d) be filed (i) if the first effective period is a fiscal year, by the first day of the second fiscal quarter (or later day allowed by the Minister), or (ii) otherwise, by the return due date for that first reporting period (or later day allowed by the Minister)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_1_7, and_assoc]

end rule_ITC_225_1_7

namespace rule_ITC_225_1_8

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_1_8.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_1_8 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "charity" = true ∧
    x.premise "effective day is first day of a reporting period at least one year after election took effect" = true ∧
    x.premise "prescribed notice filed with Minister by return due date for the last effective reporting period" = true ∧
    x.invoked "A charity may revoke a s. 225.1(6) opt-out election effective on the first day of a reporting period not earlier than one year after the election became effective, by filing a prescribed revocation notice with the Minister on or before the return due date for the last reporting period in which the election is in effect." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_1_8, and_assoc]

end rule_ITC_225_1_8

namespace rule_ITC_225_1_9

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_1_9.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_1_9 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "charity" = true ∧
    x.premise "charity's s. 225.1(6) opt-out election becomes effective on a day" = true ∧
    x.premise "ITC or s. 232(3)/234(2) specified-supply deduction arose in a reporting period ending before that day and was not claimed in any pre-election return" = true ∧
    x.premise "exception: allowed to the extent includible in total B of s. 225.1(2) for a reporting period ending before that day" = true ∧
    x.defeats "169(1)" = false ∧
    x.performed "Where a charity's s. 225.1(6) opt-out election takes effect on a day, any unclaimed ITC (or s. 232(3)/234(2) specified-supply deduction) from a reporting period ending before that day may not be claimed in a later reporting period except to the extent the charity was entitled to include it in total B of s. 225.1(2) for a pre-election period." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_1_9, and_assoc]

end rule_ITC_225_1_9

namespace rule_ITC_225_1_10

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_1_10.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_1_10 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "charity" = true ∧
    x.premise "charity is a prescribed person for s. 259(12) during the reporting period" = true ∧
    x.invoked "Where a charity is a prescribed person for s. 259(12) during a reporting period, any ITC it is entitled to claim in a return for that period may be determined under Part V.1 of the Streamlined Accounting (GST/HST) Regulations as if it had made a valid s. 227 election in effect at all times while the charity is a prescribed person." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_1_10, and_assoc]

end rule_ITC_225_1_10

namespace rule_ITC_225_1_11

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_1_11.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_1_11 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "charity is designated under section 178.7" = true ∧
    x.defeats "225.1(2)" = false ∧
    x.defeats "225.1(3)" = false ∧
    x.defeats "225.1(4)" = false ∧
    x.defeats "225.1(4.1)" = false ∧
    x.defeats "225.1(5)" = false ∧
    x.defeats "225.1(6)" = false ∧
    x.defeats "225.1(9)" = false ∧
    x.defeats "225.1(10)" = false ∧
    x.candidate "Section 225.1 does not apply to a charity that is designated under section 178.7." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_1_11, and_assoc]

end rule_ITC_225_1_11

namespace rule_ITC_225_2_1

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_2_1.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_2_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) listed financial institution under s. 149(1)(a)(i)-(x) during the taxation year" = true ∧
    x.premise "(b) prescribed financial institution throughout the reporting period" = true ∧
    x.candidate "For Part IX, a financial institution is a “selected listed financial institution” throughout a reporting period in a fiscal year ending in its taxation year if it is (a) a listed financial institution described in s. 149(1)(a)(i)-(x) during the taxation year, AND (b) a prescribed financial institution throughout the reporting period." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_2_1, and_assoc]

end rule_ITC_225_2_1

namespace rule_ITC_225_2_2

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_2_2.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_2_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "selected listed financial institution" = true ∧
    x.premise "selected listed financial institution of a prescribed class" = true ∧
    x.premise "A(a) and F(a) exclude prescribed amounts of tax; F(a) covers only s. 165(2) tax on supplies made in the participating province to the FI and s. 212.1 tax calculated at the participating province's tax rate" = true ∧
    x.premise "F(a)(i)(B) prior-period amounts qualify ONLY if BOTH (I) the particular period ends within 2 years after the end of the fiscal year including the other period AND (II) the FI was an SLFI throughout that other period" = true ∧
    x.premise "F(a)(ii) amounts were not included in determining s. 225.2(2) amounts for any other reporting period" = true ∧
    x.premise "F(a)(iii) amounts are claimed in the return under Division V filed for the particular reporting period" = true ∧
    x.premise "E = s. 165(1) 5% rate (5/100), so D / E equals 20 × D in the typed formula" = true ∧
    x.premise "subject to exclusions in s. 225.2(3) and documentary rules in s. 225.2(7)" = true ∧
    x.performed "In determining net tax for a reporting period in a fiscal year ending in a taxation year of a prescribed-class selected listed financial institution, the SLFI must add all positive amounts and may deduct all negative amounts determined for each participating province by the special attribution method (SAM) formula [(A - B) × C × (D / E)] - F + G, where A is total federal GST (other than a prescribed amount of tax) payable under s. 165(1)/212/218/218.01, notional s. 150-exempt tax, or s. 225.2(4) elected cost tax; B is federal ITCs claimed/notional (excluding ITCs on prescribed A(a) tax); C is the SLFI's prescribed provincial percentage for the taxation year; D is the participating province's tax rate; E is the s. 165(1) 5% rate (so D / E = 20 × D); F is the total of (a) provincial HST (other than a prescribed amount of tax) under s. 165(2) in respect of supplies made in the participating province to the FI or under s. 212.1 calculated at the tax rate for the participating province that (i) became payable/paid during the particular period or a preceding period (within 2 years after the fiscal year containing the other period AND while the FI was an SLFI throughout that other period), (ii) were not included in determining any s. 225.2(2) adjustment for any other reporting period, and (iii) are claimed in the return under Division V filed for the particular period, plus (b) s. 225.2(4) elected provincial cost tax; and G is prescribed positive/negative adjustments." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_2_2, and_assoc]

end rule_ITC_225_2_2

namespace rule_ITC_225_2_3

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_2_3.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_2_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "selected listed financial institution" = true ∧
    x.premise "determining a s. 225.2(2) adjustment of an SLFI" = true ∧
    x.defeats "225.2(2)" = false ∧
    x.performed "In determining a s. 225.2(2) SAM adjustment, (a) tax deemed paid under ss. 171(1), 171.1(2), 206(2)-(3), or 208(2)-(3) must be excluded from A and F, (b) ITCs on those taxes and s. 193(1)-(2) ITCs must be excluded from B, and (c) no tax on inputs acquired, imported, or brought in otherwise than in the course of a s. 141.01(1) endeavour may be included." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_2_3, and_assoc]

end rule_ITC_225_2_3

namespace rule_ITC_225_2_4

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_2_4.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_2_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "selected listed financial institution" = true ∧
    x.premise "other person is not a prescribed person or a person of a prescribed class" = true ∧
    x.premise "other person and SLFI have jointly made a s. 150 election" = true ∧
    x.premise "election made in prescribed form containing prescribed information" = true ∧
    x.invoked "If a non-prescribed person (and not of a prescribed class) and an SLFI have jointly made a s. 150 closely-related-group election, the SLFI may elect in prescribed form containing prescribed information to have paragraph A(c) of s. 225.2(2) apply to every s. 150(1) supply from that person while the election is in effect." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_2_4, and_assoc]

end rule_ITC_225_2_4

namespace rule_ITC_225_2_6

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_2_6.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_2_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "SLFI has made an election under s. 225.2(4)" = true ∧
    x.candidate "An SLFI's election under s. 225.2(4) is effective from the day specified in the election until the earliest of (a) cessation of the joint s. 150 election, (b) the effective date of revocation under s. 225.2(6.1), (c) the day the supplier becomes a prescribed person/class for s. 225.2(4), and (d) the day the financial institution ceases to be an SLFI." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_2_6, and_assoc]

end rule_ITC_225_2_6

namespace rule_ITC_225_2_6_1

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_2_6_1.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_2_6_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "selected listed financial institution" = true ∧
    x.premise "SLFI has made a s. 225.2(4) election" = true ∧
    x.premise "revocation in prescribed form containing prescribed information specifying a day at least 365 days after the election's effective day" = true ∧
    x.invoked "An SLFI that made a s. 225.2(4) election may revoke it in prescribed form containing prescribed information effective on a specified day that is at least 365 days after the election became effective." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_2_6_1, and_assoc]

end rule_ITC_225_2_6_1

namespace rule_ITC_225_2_6_2

abbrev CaseFacts := Findings (EtaItcEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_2_6_2.etaItcCond.any (evalEtaItcCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_2_6_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "selected listed financial institution" = true ∧
    x.premise "particular SLFI made a s. 225.2(4) election in respect of supplies made by another SLFI" = true ∧
    x.performed "If an SLFI makes a s. 225.2(4) election in respect of supplies from another SLFI, it must notify the other SLFI in a manner satisfactory to the Minister (a) of the election and its effective day on or before that day (or later day allowed by the Minister), and (b) of the cessation day if the election ceases to be effective, on or before that day (or later day allowed by the Minister)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_2_6_2, and_assoc]

end rule_ITC_225_2_6_2

namespace rule_ITC_225_2_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_2_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "169(4)" = false ∧
    x.defeats "169(5)" = false ∧
    x.defeats "223(2)" = false ∧
    x.candidate "For section 225.2, subsections 169(4) and (5) (ITC documentary evidence and Minister's waiver) and 223(2) (supplier disclosure on request, outside this block) apply to any amount included in description F of s. 225.2(2) as if that amount were an input tax credit." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_2_7, and_assoc]

end rule_ITC_225_2_7

namespace rule_ITC_225_2_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_2_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Governor in Council" = true ∧
    x.invoked "The Governor in Council may make regulations (a) requiring any person or class to provide information required for an SLFI to determine an element of a formula in s. 225.2(2), s. 237(5), or any other provision of Part IX or a regulation made under Part IX, with compliance measures and joint/several (solidary) liability or penalties, (b) allowing return-filing elections and revocations with compliance measures and joint/several liability or penalties, or (c) requiring an SLFI to register under Subdivision D or deeming an SLFI to be a registrant." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInputTaxCredits.rule_ITC_225_2_9, and_assoc]

end rule_ITC_225_2_9

end CaLaw.Semantics.NextOtherEtaInputTaxCredits
