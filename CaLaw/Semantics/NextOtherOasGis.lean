import CaLaw.Rules.OasGis
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherOasGis
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_OAS_2_ALLOWANCE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_2_ALLOWANCE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“allowance” means the allowance authorized to be paid under Part III. Part III itself (ss. 19-26, block oas-allowance) is not encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_2_ALLOWANCE, and_assoc]

end rule_OAS_2_ALLOWANCE

namespace rule_OAS_2_APPLICANT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_2_APPLICANT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“applicant” means a person who has applied, or is deemed to have applied, for a benefit, or with respect to whom an application for a benefit has been waived." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_2_APPLICANT, and_assoc]

end rule_OAS_2_APPLICANT

namespace rule_OAS_2_APPLICATION

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_2_APPLICATION x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“application” means an application for a benefit." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_2_APPLICATION, and_assoc]

end rule_OAS_2_APPLICATION

namespace rule_OAS_2_BENEFIT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_2_BENEFIT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“benefit” means a pension, supplement or allowance." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_2_BENEFIT, and_assoc]

end rule_OAS_2_BENEFIT

namespace rule_OAS_2_COMMON_LAW_PARTNER

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_2_COMMON_LAW_PARTNER.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_2_COMMON_LAW_PARTNER x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the person is cohabiting with the individual in a conjugal relationship at the relevant time" = true ∧
    x.premise "the person has so cohabited with the individual for a continuous period of at least one year" = true ∧
    x.candidate "“common-law partner”, in relation to an individual, means a person who is cohabiting with the individual in a conjugal relationship at the relevant time after continuous cohabitation for at least one year; for greater certainty, in the case of death, the relevant time is the time of death." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_2_COMMON_LAW_PARTNER, and_assoc]

end rule_OAS_2_COMMON_LAW_PARTNER

namespace rule_OAS_2_CPI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_2_CPI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“Consumer Price Index”, with respect to any adjustment quarter, means the average for that adjustment quarter of the Consumer Price Index for Canada, as published by Statistics Canada under the Statistics Act, for each month in that quarter. The Statistics Act publication machinery is outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_2_CPI, and_assoc]

end rule_OAS_2_CPI

namespace rule_OAS_2_FIRST_ADJ_Q

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_2_FIRST_ADJ_Q.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_2_FIRST_ADJ_Q x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) April 1 payment quarter -> 3 months commencing the preceding November 1" = true ∧
    x.premise "(b) July 1 payment quarter -> 3 months commencing the preceding February 1" = true ∧
    x.premise "(c) October 1 payment quarter -> 3 months commencing the preceding May 1" = true ∧
    x.premise "(d) January 1 payment quarter -> 3 months commencing the preceding August 1" = true ∧
    x.candidate "“first adjustment quarter”, in relation to a payment quarter commencing on April 1, July 1, October 1, or January 1, means the three-month period commencing on the immediately preceding November 1, February 1, May 1, or August 1 respectively." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_2_FIRST_ADJ_Q, and_assoc]

end rule_OAS_2_FIRST_ADJ_Q

namespace rule_OAS_2_INCOME_A1A

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_2_INCOME_A1A.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_2_INCOME_A1A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "single combined amount in respect of all offices and employments of that person (not per job)" = true ∧
    x.premise "applies for determining benefits payable in respect of any month before July 2008" = true ∧
    x.candidate "Earnings exemption under subparagraph (a)(i)(A) of the s. 2 definition of “income”, for benefits payable in respect of any month before July 2008: a single amount in respect of all offices and employments of that person equal to the lesser of $500 and one fifth of the person's income from office or employment for the year." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_2_INCOME_A1A, and_assoc]

end rule_OAS_2_INCOME_A1A

namespace rule_OAS_2_INCOME_A1B

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_2_INCOME_A1B.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_2_INCOME_A1B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "single combined amount in respect of all offices and employments of that person (not per job)" = true ∧
    x.premise "applies for determining benefits payable in respect of any month after June 2008 but before July 2020" = true ∧
    x.candidate "Earnings exemption under subparagraph (a)(i)(B) of the s. 2 definition of “income”, for benefits payable in respect of any month after June 2008 and before July 2020: a single amount in respect of all offices and employments of that person equal to the lesser of $3,500 and the person's income from office or employment for the year." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_2_INCOME_A1B, and_assoc]

end rule_OAS_2_INCOME_A1B

namespace rule_OAS_2_INCOME_B1

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_2_INCOME_B1.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_2_INCOME_B1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "applies for determining benefits payable in respect of any month after June 2020" = true ∧
    x.premise "combined amount is reduced employment income under paragraph (a) plus reduced self-employment earnings under paragraph (b) if greater than zero" = true ∧
    x.candidate "Post-June 2020 combined earnings exemption under paragraph (b.1) of the s. 2 definition of “income”: from the combined amount (reduced employment income plus positive reduced self-employment earnings), deduct the lesser of $5,000 and the combined amount, plus (where combined exceeds $5,000) the lesser of $5,000 and half of the excess over $5,000." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_2_INCOME_B1, and_assoc]

end rule_OAS_2_INCOME_B1

namespace rule_OAS_2_INCOME_D

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_2_INCOME_D.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_2_INCOME_D x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "ITA s. 121 and s. 126(7) computations are external to this block and supplied as inputs" = true ∧
    x.premise "the person's 'tax for the year otherwise payable under this Part' carries the meaning assigned by ITA s. 126(7) for the purposes of ITA paragraph 126(1)(b)" = true ∧
    x.candidate "Dividend tax credit deduction under paragraph (d) of the s. 2 definition of “income”: three times the amount, if any, by which total ITA s. 121 deductions exceed the person's ITA s. 126(7) tax otherwise payable." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_2_INCOME_D, and_assoc]

end rule_OAS_2_INCOME_D

namespace rule_OAS_2_INCOME

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_2_INCOME.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_2_INCOME x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "starting point is the person's income for the year computed under the Income Tax Act" = true ∧
    x.premise "deducts (a) employment exemption (pre-July 2020), EI employee premiums, and employee contributions under the Canada Pension Plan or a provincial pension plan as defined in section 3 of that Act" = true ∧
    x.premise "deducts (b) self-employed contributions under the Canada Pension Plan or a provincial pension plan as defined in section 3 of that Act and EI Part VII.1 premiums from self-employment earnings" = true ∧
    x.premise "deducts (b.1) post-June 2020 combined earnings exemption from combined reduced employment and positive reduced self-employment earnings" = true ∧
    x.premise "deducts (c) OAS/provincial benefits, BIA 2021 s. 275 payment, death benefits under the Canada Pension Plan or a provincial pension plan as defined in section 3 of that Act, and social assistance payments made on the basis of a means, needs, or income test by an ITA s. 248(1) registered charity or under a federal or provincial statutory program (excluding programs prescribed under the ITA and programs paying subparagraph (c)(i) amounts), to the extent included in income" = true ∧
    x.premise "deducts (c.1) for determining benefits payable in respect of any month after June 2022, any payment under the Canada Emergency Response Benefit Act, Part VIII.4 of the Employment Insurance Act, the Canada Recovery Benefits Act (CRB, CRSB, and CRCB), and the Canada Worker Lockdown Benefit Act" = true ∧
    x.premise "deducts (d) three times the excess of ITA s. 121 credits over ITA s. 126(7) tax otherwise payable" = true ∧
    x.premise "deducts (e) ITA s. 56(1)(q.1) and s. 56(6) inclusions and includes ITA s. 60(y) and (z) deductions" = true ∧
    x.defeats "Income Tax Act computation of income" = false ∧
    x.candidate "“income” of a person for a calendar year means income computed in accordance with the Income Tax Act, subject to statutory deductions and inclusions in paragraphs (a) to (e): employment deductions (a) (earnings exemption before July 2020, EI employee premiums, employee contributions under the Canada Pension Plan or a provincial pension plan as defined in CPP s. 3), self-employment deductions (b) (contributions under the Canada Pension Plan or a provincial pension plan as defined in CPP s. 3 and EI Part VII.1 premiums), post-June 2020 combined earnings exemption (b.1), exclusions (c) and (c.1) (OAS benefits, provincial equivalents, BIA 2021 s. 275 payment, death benefits under the Canada Pension Plan or a provincial pension plan as defined in CPP s. 3, means-tested social assistance; for determining benefits payable for months after June 2022, any payments under the Canada Emergency Response Benefit Act, EI Act Part VIII.4, the Canada Recovery Benefits Act [CRB, CRSB, and CRCB], and the Canada Worker Lockdown Benefit Act), three times excess dividend tax credit (d), and paragraph (e) adjustments (deducting ITA s. 56(1)(q.1) and s. 56(6), including ITA s. 60(y) and (z)). External statutes (ITA, CPP, EI Act, pandemic Acts) are not encoded in this block; the quantified earnings-exemption branches (a)(i)(A), (a)(i)(B), (b.1) and the (d) multiplier are encoded in sibling formula rules OAS-2-INCOME-A1A, OAS-2-INCOME-A1B, OAS-2-INCOME-B1, and OAS-2-INCOME-D." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_2_INCOME, and_assoc]

end rule_OAS_2_INCOME

namespace rule_OAS_2_MINISTER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_2_MINISTER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“Minister” means the Minister of Employment and Social Development." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_2_MINISTER, and_assoc]

end rule_OAS_2_MINISTER

namespace rule_OAS_2_PAYMENT_PERIOD

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_2_PAYMENT_PERIOD.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_2_PAYMENT_PERIOD x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) before April 1998: the fiscal year including the month" = true ∧
    x.premise "(b) April 1, 1998 to June 30, 1999: that 15-month transitional period" = true ∧
    x.premise "(c) after June 30, 1999: July 1 of one year to June 30 of the next year" = true ∧
    x.candidate "“payment period”, in relation to a month, means the fiscal year for months before April 1998, April 1, 1998 to June 30, 1999 for months in that span, and after June 30, 1999 the 12-month period from July 1 of one year to June 30 of the next year." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_2_PAYMENT_PERIOD, and_assoc]

end rule_OAS_2_PAYMENT_PERIOD

namespace rule_OAS_2_PAYMENT_QUARTER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_2_PAYMENT_QUARTER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“payment quarter” means a period of three months commencing on April 1, July 1, October 1, or January 1 in a payment period." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_2_PAYMENT_QUARTER, and_assoc]

end rule_OAS_2_PAYMENT_QUARTER

namespace rule_OAS_2_PENSION

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_2_PENSION x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“pension” means a monthly pension authorized to be paid under Part I. Part I itself (ss. 3-9, block oas-pension) is not encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_2_PENSION, and_assoc]

end rule_OAS_2_PENSION

namespace rule_OAS_2_PENSIONER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_2_PENSIONER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“pensioner” means a person whose application for a pension has been approved." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_2_PENSIONER, and_assoc]

end rule_OAS_2_PENSIONER

namespace rule_OAS_2_PRESCRIBED

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_2_PRESCRIBED x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“prescribed” means prescribed by the regulations. The Old Age Security Regulations themselves are not encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_2_PRESCRIBED, and_assoc]

end rule_OAS_2_PRESCRIBED

namespace rule_OAS_2_RELEASE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_2_RELEASE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“release”, in relation to an incarcerated person, means release from custody on earned remission, at expiry of a sentence, or on parole or statutory release that has not been terminated or revoked." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_2_RELEASE, and_assoc]

end rule_OAS_2_RELEASE

namespace rule_OAS_2_SECOND_ADJ_Q

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_2_SECOND_ADJ_Q.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_2_SECOND_ADJ_Q x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) April 1 payment quarter -> 3 months commencing the preceding August 1" = true ∧
    x.premise "(b) July 1 payment quarter -> 3 months commencing the preceding November 1" = true ∧
    x.premise "(c) October 1 payment quarter -> 3 months commencing the preceding February 1" = true ∧
    x.premise "(d) January 1 payment quarter -> 3 months commencing the preceding May 1" = true ∧
    x.candidate "“second adjustment quarter”, in relation to a payment quarter commencing on April 1, July 1, October 1, or January 1, means the three-month period commencing on the immediately preceding August 1, November 1, February 1, or May 1 respectively." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_2_SECOND_ADJ_Q, and_assoc]

end rule_OAS_2_SECOND_ADJ_Q

namespace rule_OAS_2_SQF

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_2_SQF.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_2_SQF x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "before April 1996: 1" = true ∧
    x.premise "(a) after March 1996, not a specially qualified individual: 1" = true ∧
    x.premise "(b) after March 1996, specially qualified individual: completed whole years of residence in Canada after age 18 (as of last day of preceding month) divided by 10" = true ∧
    x.candidate "“special qualifying factor” of a person is 1 for any month before April 1996, and for any month after March 1996 is (a) 1 if the person is not a specially qualified individual, or (b) if a specially qualified individual, floor(years of Canadian residence after age 18 as of the last day of the preceding month) / 10. The typed formula carries branch (b) with yearsRounded supplying completed whole years of residence; pre-April 1996 and non-SQI cases evaluate to 1." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_2_SQF, and_assoc]

end rule_OAS_2_SQF

namespace rule_OAS_2_SQI

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_2_SQI.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_2_SQI x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "has not resided in Canada after attaining 18 years of age for an aggregate period of 10 or more years" = true ∧
    x.premise "excludes persons to whom a pension or allowance was payable for March 1996 or earlier" = true ∧
    x.premise "excludes persons to whom a pension or allowance was payable for January 2001 or earlier who were residing in Canada as a Canadian citizen or IRPA permanent resident before March 7, 1996" = true ∧
    x.candidate "“specially qualified individual” means a person who has not resided in Canada after age 18 for an aggregate period of 10 or more years, excluding grandfathered pensioners/allowance recipients payable for March 1996 or earlier, or for January 2001 or earlier if residing in Canada as a citizen or IRPA permanent resident before March 7, 1996. The IRPA s. 2(1) definition of permanent resident is outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_2_SQI, and_assoc]

end rule_OAS_2_SQI

namespace rule_OAS_2_SUPPLEMENT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_2_SUPPLEMENT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“supplement” means a monthly guaranteed income supplement authorized to be paid under Part II." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_2_SUPPLEMENT, and_assoc]

end rule_OAS_2_SUPPLEMENT

namespace rule_OAS_2_1_1

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_2_1_1.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_2_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "calculated in accordance with s. 7" = true ∧
    x.premise "excludes any voluntary deferral increase under s. 7.1(1) or (2)" = true ∧
    x.candidate "In this Act, a reference to the “amount of a full monthly pension” means the amount of a full monthly pension as calculated in accordance with section 7 that has not been increased under subsection 7.1(1) or (2). Sections 7 and 7.1 (Part I, block oas-pension) are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_2_1_1, and_assoc]

end rule_OAS_2_1_1

namespace rule_OAS_2_1_2

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_2_1_2.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_2_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "excludes any voluntary deferral increase under s. 7.1(1) or (2)" = true ∧
    x.candidate "The terms “pensioner’s monthly pension” in subsections 12(5) and 22(2) and “pension” in subsection 12(5.1) mean, respectively, a pensioner’s monthly pension and a pension that have not been increased under subsection 7.1(1) or (2). Subsections 7.1(1)-(2) (Part I) and 22(2) (Part III) are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_2_1_2, and_assoc]

end rule_OAS_2_1_2

namespace rule_OAS_10_BASE_CAL_YEAR

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_10_BASE_CAL_YEAR x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In Part II, “base calendar year” means the last calendar year ending before the current payment period." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_10_BASE_CAL_YEAR, and_assoc]

end rule_OAS_10_BASE_CAL_YEAR

namespace rule_OAS_10_CURRENT_PP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_10_CURRENT_PP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In Part II, “current payment period” means the payment period in respect of which an application for a supplement is made by an applicant." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_10_CURRENT_PP, and_assoc]

end rule_OAS_10_CURRENT_PP

namespace rule_OAS_10_PREV_PP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_10_PREV_PP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In Part II, “previous payment period” means the payment period immediately before the current payment period." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_10_PREV_PP, and_assoc]

end rule_OAS_10_PREV_PP

namespace rule_OAS_11_1

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_11_1.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_11_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a pensioner" = true ∧
    x.premise "the recipient is a pensioner" = true ∧
    x.premise "payment is for a month in a payment period" = true ∧
    x.defeats "this Part" = false ∧
    x.defeats "the regulations" = false ∧
    x.invoked "For each month in any payment period, a monthly guaranteed income supplement may be paid to a pensioner, subject to Part II and the regulations." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_11_1, and_assoc]

end rule_OAS_11_1

namespace rule_OAS_11_2

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_11_2.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_11_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Crown" = true ∧
    x.premise "no application for payment of a supplement has been made by the pensioner (unless waived under s. 11(3.1) or s. 11(4)), OR payment of the supplement for months in that year has not been approved under Part II" = true ∧
    x.defeats "11(3.1)" = false ∧
    x.defeats "11(4)" = false ∧
    x.performed "No supplement may be paid to a pensioner for a month in any payment period unless the pensioner has applied for payment of a supplement and payment for months in that year has been approved under Part II, subject to waivers under subsections 11(3.1) and 11(4)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_11_2, and_assoc]

end rule_OAS_11_2

namespace rule_OAS_11_3

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_11_3.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_11_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "an allowance ceases to be payable to the person" = true ∧
    x.premise "the cessation is by reason of the person having reached 65 years of age" = true ∧
    x.invoked "Where an allowance ceases to be payable to a person because they reached age 65, the Minister may deem an application under subsection 11(2) to have been made by that person and approved on the day they reached age 65." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_11_3, and_assoc]

end rule_OAS_11_3

namespace rule_OAS_11_3_1

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_11_3_1.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_11_3_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "on the day the person attains 65 years of age, the Minister is satisfied based on information available under this Act that the person is qualified under s. 11 for payment of a supplement" = true ∧
    x.invoked "The Minister may waive the subsection 11(2) application requirement for any month or months in a payment period if, on the day the person turns 65, the Minister is satisfied from information available under the Act that the person is qualified under section 11." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_11_3_1, and_assoc]

end rule_OAS_11_3_1

namespace rule_OAS_11_3_2

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_11_3_2.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_11_3_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the Minister intends to waive the application requirement in respect of the person under s. 11(3.1)" = true ∧
    x.performed "If the Minister intends to waive the application requirement under subsection 11(3.1), the Minister shall notify the person in writing of that intention and provide the information the Minister intends to rely on to approve payment." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_11_3_2, and_assoc]

end rule_OAS_11_3_2

namespace rule_OAS_11_3_3

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_11_3_3.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_11_3_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person notified under subsection 11(3.2)" = true ∧
    x.premise "before the day on which the person attains 65 years of age" = true ∧
    x.premise "there are inaccuracies in the information provided under s. 11(3.2)" = true ∧
    x.performed "Before the day on which they attain age 65, the person shall file with the Minister a statement correcting any inaccuracies in the information provided by the Minister under subsection 11(3.2)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_11_3_3, and_assoc]

end rule_OAS_11_3_3

namespace rule_OAS_11_3_4

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_11_3_4.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_11_3_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person notified under subsection 11(3.2)" = true ∧
    x.premise "before the day on which the person attains 65 years of age" = true ∧
    x.premise "notifies the Minister in writing of the decision to decline" = true ∧
    x.invoked "Before the day on which they attain age 65, the person may decline a waiver of the application requirement by notifying the Minister in writing." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_11_3_4, and_assoc]

end rule_OAS_11_3_4

namespace rule_OAS_11_3_5

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_11_3_5.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_11_3_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "before the day on which the person attains 65 years of age" = true ∧
    x.premise "if exercised, the Minister shall notify the person in writing of the requirement" = true ∧
    x.invoked "Even if the application requirement is intended to be waived under subsection 11(3.1), the Minister may before the person attains age 65 require that the person make an application and must notify them in writing." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_11_3_5, and_assoc]

end rule_OAS_11_3_5

namespace rule_OAS_11_4

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_11_4.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_11_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "an application for payment of a supplement has been made in respect of any payment period before that payment period" = true ∧
    x.invoked "The Minister may waive the subsection 11(2) application requirement for any month or months in a payment period if an application for a supplement was made in respect of any earlier payment period (automatic renewal waiver)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_11_4, and_assoc]

end rule_OAS_11_4

namespace rule_OAS_11_5

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_11_5.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_11_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the requirement for an application was waived under s. 11(4)" = true ∧
    x.premise "an application is required for any subsequent month or months in that payment period" = true ∧
    x.premise "written notice must be given not later than 15 days before that subsequent month or the first of them" = true ∧
    x.performed "Where an application requirement was waived under subsection 11(4) and an application is required for subsequent months in that payment period, the Minister shall notify the pensioner in writing at least 15 days before the first such subsequent month." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_11_5, and_assoc]

end rule_OAS_11_5

namespace rule_OAS_11_6

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_11_6.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_11_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "if exercised, written notice must be given not later than 15 days before that month or the first of those months" = true ∧
    x.invoked "Notwithstanding a waiver under subsection 11(4), the Minister may require a pensioner to apply for any waived month(s) and must notify the pensioner in writing at least 15 days before the first such month." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_11_6, and_assoc]

end rule_OAS_11_6

namespace rule_OAS_11_7

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_11_7.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_11_7 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Crown" = true ∧
    x.premise "(a) month is more than 11 months before the month the application is received, deemed made, or waived" = true ∧
    x.premise "(b) month for which no pension may be paid to the pensioner" = true ∧
    x.premise "(c) month throughout which absent from Canada, having commenced to be absent either before or after becoming a pensioner and remained outside Canada for 6 consecutive months before that month (exclusive of departure month)" = true ∧
    x.premise "(d) month throughout which not resident in Canada, having ceased to reside in Canada either before or after becoming a pensioner 6 months before the beginning of that month" = true ∧
    x.premise "(e) month during which the pensioner is a person in respect of whom an undertaking by a sponsor is in effect as provided under the Immigration and Refugee Protection Act" = true ∧
    x.performed "No supplement may be paid to a pensioner for: (a) a month more than 11 months before receipt, deeming, or waiver of the application; (b) a month with no pension payable; (c) a month throughout which the pensioner is absent from Canada, having commenced to be absent either before or after becoming a pensioner and remained outside Canada for 6 consecutive months before that month (excluding departure month); (d) a month throughout which the pensioner is not resident in Canada, having ceased to reside in Canada either before or after becoming a pensioner 6 months before the beginning of that month; or (e) a month during which the pensioner is a person in respect of whom an IRPA sponsorship undertaking by a sponsor is in effect. IRPA sponsorship undertaking rules are outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_11_7, and_assoc]

end rule_OAS_11_7

namespace rule_OAS_11_8

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_11_8.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_11_8 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person qualified before commencement (para. (a)) or a pensioner (para. (b))" = true ∧
    x.premise "(a) qualified to receive a pension or allowance immediately before paragraph (8)(a) came into force, whether or not applied" = true ∧
    x.premise "(b) an event as provided by the regulations has occurred" = true ∧
    x.defeats "11(7)" = false ∧
    x.candidate "The sponsorship-undertaking bar in paragraph 11(7)(e) does not apply to (a) a person qualified to receive a pension or allowance immediately before paragraph (8)(a) came into force, whether or not they applied, or (b) a pensioner if a prescribed event has occurred. Prescribed events in the regulations are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_11_8, and_assoc]

end rule_OAS_11_8

namespace rule_OAS_12_1_SINGLE

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_12_1_SINGLE.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_12_1_SINGLE x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "month is in the payment quarter commencing April 1, 2005" = true ∧
    x.premise "applies to paragraph (a) (not described in (b)) or subparagraph (b)(i) (month before first month spouse/common-law partner's pension may be paid)" = true ∧
    x.candidate "Monthly supplement for any month in the payment quarter commencing April 1, 2005 for a person under paragraph 12(1)(a) (no pensioner spouse/common-law partner) or subparagraph 12(1)(b)(i) (before spouse/partner's pension begins): excess of $562.93 over $1 for each full $2 of monthly base income (floored at zero per French 'l’excédent sur'). Because Expr has no floor-to-multiple-of-2 operator, mbiRounded carries monthly base income already rounded down to a multiple of $2." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_12_1_SINGLE, and_assoc]

end rule_OAS_12_1_SINGLE

namespace rule_OAS_12_1_COUPLE

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_12_1_COUPLE.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_12_1_COUPLE x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "month is in the payment quarter commencing April 1, 2005" = true ∧
    x.premise "on the day immediately before that payment quarter, had a spouse or common-law partner to whom a pension may be paid for any month in that payment quarter" = true ∧
    x.premise "month is on or after the first month for which a pension may be paid to the spouse or common-law partner" = true ∧
    x.candidate "Monthly supplement for any month in the payment quarter commencing April 1, 2005 for a person under subparagraph 12(1)(b)(ii) (whose spouse or common-law partner is also a pensioner, starting with the first month the spouse/partner's pension may be paid): excess of $366.67 over $1 for each full $2 of monthly base income (floored at zero per French 'l’excédent sur'). mbiRounded carries monthly base income rounded down to a multiple of $2." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_12_1_COUPLE, and_assoc]

end rule_OAS_12_1_COUPLE

namespace rule_OAS_12_1_1_SINGLE

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_12_1_1_SINGLE.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_12_1_1_SINGLE x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "month is in the payment quarter commencing January 1, 2006" = true ∧
    x.premise "pensioner is described in s. 12(1)(a) or s. 12(1)(b)(i)" = true ∧
    x.candidate "For any month in the payment quarter commencing January 1, 2006, adds $18 to the supplement otherwise payable for a pensioner described in paragraph 12(1)(a) or subparagraph 12(1)(b)(i)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_12_1_1_SINGLE, and_assoc]

end rule_OAS_12_1_1_SINGLE

namespace rule_OAS_12_1_1_COUPLE

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_12_1_1_COUPLE.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_12_1_1_COUPLE x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "month is in the payment quarter commencing January 1, 2006" = true ∧
    x.premise "pensioner is described in s. 12(1)(b)(ii)" = true ∧
    x.candidate "For any month in the payment quarter commencing January 1, 2006, adds $14.50 to the supplement otherwise payable for a pensioner described in subparagraph 12(1)(b)(ii)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_12_1_1_COUPLE, and_assoc]

end rule_OAS_12_1_1_COUPLE

namespace rule_OAS_12_1_2_SINGLE

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_12_1_2_SINGLE.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_12_1_2_SINGLE x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "month is in the payment quarter commencing January 1, 2007" = true ∧
    x.premise "pensioner is described in s. 12(1)(a) or s. 12(1)(b)(i)" = true ∧
    x.candidate "For any month in the payment quarter commencing January 1, 2007, adds $18 to the supplement otherwise payable for a pensioner described in paragraph 12(1)(a) or subparagraph 12(1)(b)(i)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_12_1_2_SINGLE, and_assoc]

end rule_OAS_12_1_2_SINGLE

namespace rule_OAS_12_1_2_COUPLE

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_12_1_2_COUPLE.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_12_1_2_COUPLE x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "month is in the payment quarter commencing January 1, 2007" = true ∧
    x.premise "pensioner is described in s. 12(1)(b)(ii)" = true ∧
    x.candidate "For any month in the payment quarter commencing January 1, 2007, adds $14.50 to the supplement otherwise payable for a pensioner described in subparagraph 12(1)(b)(ii)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_12_1_2_COUPLE, and_assoc]

end rule_OAS_12_1_2_COUPLE

namespace rule_OAS_12_2

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_12_2.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_12_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "month is in any payment quarter commencing after June 30, 2005" = true ∧
    x.premise "cpiRatio is the ratio of the Consumer Price Index for the first adjustment quarter to the Consumer Price Index for the second adjustment quarter relating to that payment quarter" = true ∧
    x.defeats "12(1.1)" = false ∧
    x.defeats "12(1.2)" = false ∧
    x.candidate "Subject to subsections 12(1.1) and 12(1.2), for any month in a payment quarter commencing after June 30, 2005, the supplement is the excess (floored at zero per French 'l’excédent sur') of the immediately preceding three-month period's maximum supplement multiplied by the ratio of the Consumer Price Index for the first adjustment quarter that relates to that payment quarter (numerator) to the Consumer Price Index for the second adjustment quarter that relates to that payment quarter (denominator) over $1 for each full $2 of monthly base income. Because Expr has no division-by-variable or floor-to-multiple-of-2 operator, cpiRatio carries that precomputed CPI ratio (first adjustment quarter CPI divided by second adjustment quarter CPI) and mbiRounded carries monthly base income rounded down to a multiple of $2." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_12_2, and_assoc]

end rule_OAS_12_2

namespace rule_OAS_12_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_12_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Notwithstanding subsection 12(2), the maximum monthly supplement for any payment quarter shall not be less than the maximum monthly supplement for the immediately preceding three-month period (downward-ratchet floor)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_12_3, and_assoc]

end rule_OAS_12_3

namespace rule_OAS_12_4

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_12_4.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_12_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "CPI for the first adjustment quarter is lower than CPI for the second adjustment quarter" = true ∧
    x.premise "freeze persists across subsequent payment quarters until a subsequent quarter's first adjustment quarter CPI exceeds the frozen second adjustment quarter CPI" = true ∧
    x.defeats "12(2)" = false ∧
    x.candidate "Where the Consumer Price Index for the first adjustment quarter is lower than for the second adjustment quarter, (a) no adjustment under subsection 12(2) is made for that quarter, and (b) no adjustment is made for subsequent quarters until a subsequent quarter's first adjustment quarter CPI exceeds the frozen second adjustment quarter CPI, in which case that frozen quarter is deemed the second adjustment quarter for that subsequent payment quarter." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_12_4, and_assoc]

end rule_OAS_12_4

namespace rule_OAS_12_5

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_12_5.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_12_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "month is after December 1997" = true ∧
    x.premise "D is monthly base income rounded down to the next lower multiple of $2 where not already a multiple of $2" = true ∧
    x.candidate "Despite subsection 12(2), for any month after December 1997, the monthly supplement is determined by [(A - B) × C] - D/2, where A is the maximum supplement otherwise payable plus the amount of the full monthly pension (excluding s. 7.1(1)/(2) increases per s. 2.1(1)), B is the pensioner's monthly pension (excluding s. 7.1(1)/(2) increases per s. 2.1(2)), C is the pensioner's special qualifying factor for the month, and D is the pensioner's monthly base income rounded down to a multiple of $2. Rounding of D to a multiple of $2 is supplied via mbiRounded because Expr has no floor-to-multiple-of-2 operator." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_12_5, and_assoc]

end rule_OAS_12_5

namespace rule_OAS_12_5_1

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_12_5_1.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_12_5_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "both individuals are pensioners and are each other's spouse or common-law partner" = true ∧
    x.premise "aggregate pensions and supplements payable to both for the month is less than the pension and supplement payable to one of them if the other were not a pensioner" = true ∧
    x.invoked "Notwithstanding subsection 12(2), where the aggregate monthly pensions (excluding s. 7.1(1)/(2) deferral increases per s. 2.1(2)) and supplements payable to two pensioner spouses/common-law partners is less than the pension and supplement payable to one of them if the other were not a pensioner, the Minister may pay to one of them the excess (floored at zero per French 'l’excédent du montant visé à l’alinéa a) sur le total visé à l’alinéa b)') of the supplement that would be payable if the other were not a pensioner over the other's pension and supplement." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_12_5_1, and_assoc]

end rule_OAS_12_5_1

namespace rule_OAS_12_6_A

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_12_6_A.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_12_6_A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "person is not an applicant described in paragraph 12(6)(b) or (c)" = true ∧
    x.candidate "In section 12, “monthly base income” under paragraph (a) (for a person other than an applicant in paragraph (b) or (c)) is 1/12 of that person's income for the base calendar year." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_12_6_A, and_assoc]

end rule_OAS_12_6_A

namespace rule_OAS_12_6_B

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_12_6_B.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_12_6_B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "under para. (b): on the day immediately before the current payment period, applicant was the spouse or common-law partner of a person to whom no pension may be paid for any month in the current payment period" = true ∧
    x.premise "under subpara. (c)(i): on the day immediately before the current payment period, applicant was the spouse or common-law partner of a person to whom a pension may be paid for any month in the payment period, and the month is before the first month for which that pension may be paid" = true ∧
    x.premise "B is full monthly pension (without regard to s. 7(5), excluding s. 7.1(1)/(2) per s. 2.1(1)) × special qualifying factor, rounded up to the next higher multiple of $4 if not a multiple of $4" = true ∧
    x.defeats "7(5)" = false ∧
    x.candidate "In section 12, “monthly base income” under paragraph (b) (applicant with a non-pensioner spouse/common-law partner) and subparagraph (c)(i) (applicant whose spouse/common-law partner may be paid a pension for any month in the payment period, for months before the first month that pension may be paid) is A/24 - B/2, where A is the couple's combined base calendar year income and B is the full monthly pension (calculated without regard to s. 7(5), and excluding s. 7.1(1)/(2) increases per s. 2.1(1)) times the applicant's special qualifying factor, rounded up to a multiple of $4. Section 7(5) is in Part I (oas-pension, unencoded); rounding B up to a multiple of $4 is supplied via bRounded. Bilingual divergence (R. v. Daoust escalation) in subpara. 12(6)(c)(i): official FR reads \"pour les mois de la période de paiement où l’époux ou conjoint de fait ne peut recevoir de pension\" (any month in the payment period in which the spouse/partner cannot receive a pension), whereas EN restricts subpara. (c)(i) to months \"before the first month for which a pension may be paid\". Step 2 context (s. 12(1)(b), where both EN and FR use the first-month transition) favours EN, which is provisionally encoded pending Layer 6 adjudication." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_12_6_B, and_assoc]

end rule_OAS_12_6_B

namespace rule_OAS_12_6_C2

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_12_6_C2.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_12_6_C2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "on the day immediately before the current payment period, applicant was the spouse or common-law partner of a person to whom a pension may be paid for any month in the payment period" = true ∧
    x.premise "month is on or after the first month for which a pension may be paid to the spouse or common-law partner" = true ∧
    x.candidate "In section 12, “monthly base income” under subparagraph (c)(ii) for an applicant whose spouse/common-law partner may be paid a pension in the payment period, starting with the first month the spouse/partner's pension may be paid, is 1/24 of the couple's aggregate income for the base calendar year. Bilingual divergence (R. v. Daoust escalation) in subpara. 12(6)(c)(ii): official FR reads \"pour les autres mois\" (the complement of FR subpara. (c)(i), excluding post-commencement months in which the spouse/partner cannot receive a pension), whereas EN applies subpara. (c)(ii) to every month \"commencing with the first month for which a pension may be paid\". Step 2 context (s. 12(1)(b), where both EN and FR use the first-month transition) favours EN, which is provisionally encoded pending Layer 6 adjudication." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_12_6_C2, and_assoc]

end rule_OAS_12_6_C2

namespace rule_OAS_12_1_1A

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_12_1_1A.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_12_1_1A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "month is in a payment quarter beginning after June 30, 2011" = true ∧
    x.premise "pensioner is referred to in paragraph 12(1)(a) and has no spouse or common-law partner" = true ∧
    x.premise "statute rounds C down to the next lower multiple of $4 (marked gap in Expr)" = true ∧
    x.candidate "Additional GIS top-up under subsection 12.1(1) paragraph (a) of C (pensioner referred to in s. 12(1)(a) who has no spouse or common-law partner) for any month in a payment quarter beginning after June 30, 2011: A × B - C/4 where A is $50 (before 12.1(2.1)/(3) adjustments), B is the pensioner's special qualifying factor, and C is 1/12 of base calendar year income in excess of $2,000, rounded down to a multiple of $4. The formula models unrounded C because Expr has no floor-to-multiple-of-4 operator (exact whenever income - $2,000 is a multiple of $48)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_12_1_1A, and_assoc]

end rule_OAS_12_1_1A

namespace rule_OAS_12_1_1B

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_12_1_1B.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_12_1_1B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "month is in a payment quarter beginning after June 30, 2011" = true ∧
    x.premise "pensioner is referred to in paragraph 12(1)(a) and on the day before the current payment period had a spouse or common-law partner to whom no benefit may be paid for any month in the current payment period" = true ∧
    x.premise "statute rounds C down to the next lower multiple of $4 (marked gap in Expr)" = true ∧
    x.candidate "Additional GIS top-up under subsection 12.1(1) paragraph (b) of C (pensioner referred to in s. 12(1)(a) who had a spouse or common-law partner receiving no benefit for any month in the current payment period) for any month in a payment quarter beginning after June 30, 2011: A × B - C/4 where A is $50, B is special qualifying factor, and C is 1/24 of combined base calendar year income in excess of $4,000, rounded down to a multiple of $4 (marked gap in Expr; exact whenever combined income - $4,000 is a multiple of $96)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_12_1_1B, and_assoc]

end rule_OAS_12_1_1B

namespace rule_OAS_12_1_2A

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_12_1_2A.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_12_1_2A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "month is in a payment quarter beginning after June 30, 2011" = true ∧
    x.premise "pensioner is referred to in subparagraph 12(1)(b)(i)" = true ∧
    x.premise "statute rounds C down to the next lower multiple of $4 (marked gap in Expr)" = true ∧
    x.candidate "Additional GIS top-up under subsection 12.1(2) paragraph (a) of A (pensioner referred to in subparagraph 12(1)(b)(i), before spouse/partner's pension begins) for any month in a payment quarter beginning after June 30, 2011: A × B - C/4 where A is $50, B is special qualifying factor, and C is 1/24 of combined base calendar year income in excess of $4,000, rounded down to a multiple of $4 (marked gap in Expr)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_12_1_2A, and_assoc]

end rule_OAS_12_1_2A

namespace rule_OAS_12_1_2B

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_12_1_2B.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_12_1_2B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "month is in a payment quarter beginning after June 30, 2011" = true ∧
    x.premise "pensioner is referred to in subparagraph 12(1)(b)(ii)" = true ∧
    x.premise "statute rounds C down to the next lower multiple of $4 (marked gap in Expr)" = true ∧
    x.candidate "Additional GIS top-up under subsection 12.1(2) paragraph (b) of A (pensioner referred to in subparagraph 12(1)(b)(ii), both pensioners) for any month in a payment quarter beginning after June 30, 2011: A × B - C/4 where A is $35, B is special qualifying factor, and C is 1/24 of combined base calendar year income in excess of $4,000, rounded down to a multiple of $4 (marked gap in Expr)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_12_1_2B, and_assoc]

end rule_OAS_12_1_2B

namespace rule_OAS_12_1_2_1

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_12_1_2_1.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_12_1_2_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "month is in the payment quarter beginning July 1, 2016" = true ∧
    x.premise "applies to A in s. 12.1(1) and to paragraph (a) of A in s. 12.1(2)" = true ∧
    x.defeats "12.1(1)" = false ∧
    x.defeats "12.1(2)" = false ∧
    x.candidate "For any month in the payment quarter beginning July 1, 2016, adds $78.92 to the amount otherwise determined for A in subsection 12.1(1) and in paragraph (a) of A in subsection 12.1(2)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_12_1_2_1, and_assoc]

end rule_OAS_12_1_2_1

namespace rule_OAS_12_1_3

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_12_1_3.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_12_1_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "month is in a payment quarter beginning after September 30, 2011" = true ∧
    x.defeats "12.1(2.1)" = false ∧
    x.defeats "12.1(1)" = false ∧
    x.defeats "12.1(2)" = false ∧
    x.candidate "Subject to subsection 12.1(2.1), for any month in a payment quarter beginning after September 30, 2011, the amount for A in subsection 12.1(1) or (2) is the immediately preceding three-month period's A multiplied by the ratio of the Consumer Price Index for the first adjustment quarter to that of the second adjustment quarter. Carried in prose because Expr has no division-by-variable operator." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_12_1_3, and_assoc]

end rule_OAS_12_1_3

namespace rule_OAS_12_1_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_12_1_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Despite subsection 12.1(3), the amount determined for A in any payment quarter shall not be less than the amount determined for A in the immediately preceding three-month period (top-up non-reduction floor)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_12_1_4, and_assoc]

end rule_OAS_12_1_4

namespace rule_OAS_12_1_5

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_12_1_5.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_12_1_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "CPI for the first adjustment quarter is lower than CPI for the second adjustment quarter" = true ∧
    x.premise "freeze persists until a subsequent quarter's first adjustment quarter CPI exceeds the frozen second adjustment quarter CPI" = true ∧
    x.defeats "12.1(3)" = false ∧
    x.candidate "If the Consumer Price Index for the first adjustment quarter is lower than for the second adjustment quarter, (a) no adjustment to A under subsection 12.1(3) is made for that quarter, and (b) no adjustment is made for subsequent quarters until a subsequent quarter's first adjustment quarter CPI exceeds the frozen second adjustment quarter CPI, in which case that frozen quarter is deemed the second adjustment quarter for that subsequent payment quarter." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_12_1_5, and_assoc]

end rule_OAS_12_1_5

namespace rule_OAS_13

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_13.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_13 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "applies only for determining the amount of supplement payable for a month before July 1, 1999" = true ∧
    x.premise "para. (a)(i) employment earnings deduction is a single amount in respect of all offices and employments of the person or applicant" = true ∧
    x.premise "para. (c) deductions apply only to the extent that those amounts have been included in computing the person's or applicant's income for the year" = true ∧
    x.premise "subpara. (c)(v) social assistance payments must be made on the basis of a means, a needs, or an income test by an ITA s. 248(1) registered charity or under a federal or provincial statutory program that is neither a program prescribed under the ITA nor a program under which subpara. (c)(i) amounts are paid" = true ∧
    x.defeats "Income Tax Act computation of income (pre-July 1999)" = false ∧
    x.candidate "For determining supplement payable for any month before July 1, 1999, income for a calendar year is income computed under the Income Tax Act except that deductions apply for: (a) a single employment earnings deduction in respect of all offices and employments (lesser of $500 and 1/5 of employment income, carried in the typed formula), EI employee premiums, and CPP/QPP employee contributions; (b) CPP/QPP self-employed contributions and EI Part VII.1 premiums; and (c) to the extent included in computing that income, benefits under this Act or similar payments under provincial legislation, Family Allowances Act / provincial equivalents, CPP/QPP death benefits, prescribed home-insulation/energy-conversion grants (ITA ss. 12(1)(u), 56(1)(s)), and social assistance payments made on the basis of a means, a needs, or an income test by an ITA s. 248(1) registered charity or under a federal or provincial statutory program (excluding programs prescribed under the ITA and subpara. (c)(i) programs). External statutes are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_13, and_assoc]

end rule_OAS_13

namespace rule_OAS_14_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_14_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an applicant for a supplement" = true ∧
    x.performed "Every person who applies for a supplement for a current payment period shall include a statement of their income for the base calendar year in the application." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_14_1, and_assoc]

end rule_OAS_14_1

namespace rule_OAS_14_1_01

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_14_1_01.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_14_1_01 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the income information has been made available to the Minister under this Act" = true ∧
    x.defeats "14(1)" = false ∧
    x.invoked "The Minister may waive the subsection 14(1) income-statement requirement if that information has been made available to the Minister under this Act, in which case the statement is deemed to have been made for the purposes of Part II." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_14_1_01, and_assoc]

end rule_OAS_14_1_01

namespace rule_OAS_14_1_1

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_14_1_1.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_14_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the requirement for an application was waived under s. 11(3.1) or s. 11(4)" = true ∧
    x.invoked "If the application requirement for any month was waived under subsection 11(3.1) or 11(4), the Minister may, based on available information, estimate the base calendar year income of (a) the applicant, and (b) for an applicant described in subsection 15(2), the applicant's spouse or common-law partner." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_14_1_1, and_assoc]

end rule_OAS_14_1_1

namespace rule_OAS_14_1_2

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_14_1_2.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_14_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the person's income for a base calendar year has been estimated under s. 14(1.1)" = true ∧
    x.invoked "Where a person's income for a base calendar year has been estimated under subsection 14(1.1), the Minister may require that the person make a statement of their income for any month in that year." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_14_1_2, and_assoc]

end rule_OAS_14_1_2

namespace rule_OAS_14_2

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_14_2.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_14_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an applicant or their spouse or common-law partner who filed under paragraph 15(2)(a)" = true ∧
    x.premise "ceases to hold an office or employment or carry on a business in the current payment period" = true ∧
    x.premise "filed not later than the end of the second payment period after the current payment period" = true ∧
    x.premise "filed in addition to the s. 14(1) statement (applicant) or s. 15(2)(a) statement (spouse/common-law partner)" = true ∧
    x.invoked "If during a current payment period the person ceases to hold an office or employment or carry on a business, they may (no later than the end of the second payment period after the current payment period, in addition to the s. 14(1) or s. 15(2)(a) statement) file an estimated income statement for that calendar year equal to: (a) annualized post-cessation pension income (divided by remaining months × 12), (b) income from other offices, employments, or businesses for that year, and (c) base calendar year income calculated as though they had no office/employment/business income and no pension income. Carried in prose because annualization divides by a variable month count." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_14_2, and_assoc]

end rule_OAS_14_2

namespace rule_OAS_14_3

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_14_3.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_14_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an applicant or their spouse or common-law partner who filed under paragraph 15(2)(a)" = true ∧
    x.premise "ceases office/employment/business in the last month of a calendar year ending in the current payment period" = true ∧
    x.premise "filed not later than the end of the second payment period after the current payment period" = true ∧
    x.premise "filed in addition to the s. 14(1) or s. 15(2)(a) statement" = true ∧
    x.invoked "Despite subsection 14(2), if the person ceases to hold an office or employment or carry on a business in the last month (December) of a calendar year ending in the current payment period, they may file an estimated income statement for the immediately following calendar year (no later than the end of the second payment period after the current payment period) equal to: (a) pension income received in that year, (b) other office/employment/business income for that year, and (c) base calendar year income calculated as though they had no office/employment/business income and no pension income." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_14_3, and_assoc]

end rule_OAS_14_3

namespace rule_OAS_14_4

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_14_4.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_14_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an applicant or their spouse or common-law partner who filed under paragraph 15(2)(a)" = true ∧
    x.premise "suffers a loss of income due to termination of or reduction in pension income during the current payment period" = true ∧
    x.premise "filed not later than the end of the second payment period after the current payment period" = true ∧
    x.premise "filed in addition to the s. 14(1) or s. 15(2)(a) statement" = true ∧
    x.invoked "If during a current payment period the person suffers a loss of income due to termination of or reduction in pension income, they may (no later than the end of the second payment period after the current payment period, in addition to the s. 14(1) or s. 15(2)(a) statement) file an estimated income statement for that calendar year equal to: (a) annualized pension income from the month of loss onward (divided by months × 12), (b) office/employment/business income for that year, and (c) base calendar year income calculated as though they had no office/employment/business income and no pension income." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_14_4, and_assoc]

end rule_OAS_14_4

namespace rule_OAS_14_5

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_14_5.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_14_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an applicant or their spouse or common-law partner who filed under paragraph 15(2)(a)" = true ∧
    x.premise "(a) cessation occurred in the last calendar year ending before the payment period, OR (b) cessation occurred in a month after that calendar year and before the payment period" = true ∧
    x.premise "filed not later than the end of the payment period immediately after the current payment period" = true ∧
    x.premise "filed in addition to the s. 14(1) or s. 15(2)(a) statement" = true ∧
    x.invoked "If the person ceased holding an office or employment or carrying on a business either (a) in the last calendar year ending before the payment period, or (b) in a month before the payment period and after that calendar year, they may (not later than the end of the immediately following payment period, in addition to the s. 14(1) or s. 15(2)(a) statement) file an estimated income statement for the calendar year ending in the current payment period, using (a) full-year pension income or (b) annualized post-cessation pension income (× 12), plus other employment/business income and base calendar year income calculated as though they had no employment, business, or pension income." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_14_5, and_assoc]

end rule_OAS_14_5

namespace rule_OAS_14_6

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_14_6.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_14_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an applicant or their spouse or common-law partner who filed under paragraph 15(2)(a)" = true ∧
    x.premise "(a) loss suffered in the last calendar year ending before the payment period, OR (b) loss suffered in a month after that calendar year and before the payment period" = true ∧
    x.premise "filed not later than the end of the payment period immediately after the current payment period" = true ∧
    x.premise "filed in addition to the s. 14(1) or s. 15(2)(a) statement" = true ∧
    x.invoked "If the person suffered a loss of income due to termination of or reduction in pension income either (a) in the last calendar year ending before the payment period, or (b) in a month before the payment period and after that calendar year, they may (not later than the end of the immediately following payment period, in addition to the s. 14(1) or s. 15(2)(a) statement) file an estimated income statement for the calendar year ending in the current payment period, using (a) full-year pension income or (b) annualized pension income from the month of loss onward (× 12), plus employment/business income and base calendar year income calculated as though they had no employment, business, or pension income." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_14_6, and_assoc]

end rule_OAS_14_6

namespace rule_OAS_14_7

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_14_7.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_14_7 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Crown" = true ∧
    x.premise "a statement of estimated income was filed under s. 14(2), (3), or (4)" = true ∧
    x.premise "(a) for employment/business cessation: month is before the month immediately following the month shown in the statement as the month of cessation" = true ∧
    x.premise "(b) for pension-income loss: month is before the month shown in the statement as the month in which the loss was suffered" = true ∧
    x.performed "Where an estimated income statement is filed under subsection 14(2), (3), or (4), no supplement calculated on that statement may be paid to the applicant for any month in the current payment period before (a) the month immediately following the month shown in the statement as the cessation month, or (b) the month shown in the statement as the month in which the pension-income loss was suffered." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_14_7, and_assoc]

end rule_OAS_14_7

namespace rule_OAS_15_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_15_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an applicant for a supplement" = true ∧
    x.performed "Every applicant for a supplement for a payment period shall state in the application whether they have or had a spouse or common-law partner at any time during the payment period or the preceding month, and if so, their name, address, and whether to the applicant's knowledge they are a pensioner." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_15_1, and_assoc]

end rule_OAS_15_1

namespace rule_OAS_15_1_1

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_15_1_1.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_15_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person whose application was waived under subsection 11(4)" = true ∧
    x.premise "application requirement was waived under s. 11(4)" = true ∧
    x.premise "had no spouse or common-law partner immediately before the last payment period for which a supplement was paid (or, if never paid, last payment period applied for)" = true ∧
    x.premise "has a spouse or common-law partner immediately before the current payment period" = true ∧
    x.performed "If an application was waived under subsection 11(4) for a person who had no spouse or common-law partner immediately before their last paid (or applied) payment period but has one immediately before the current payment period, they must notify the Minister without delay of the date of change, the partner's name and address, and whether to their knowledge the partner is a pensioner." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_15_1_1, and_assoc]

end rule_OAS_15_1_1

namespace rule_OAS_15_2

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_15_2.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_15_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "applicant has or had a spouse or common-law partner at any time during the payment period or the preceding month" = true ∧
    x.premise "gate lifts once (a) spouse/partner files prescribed income statement, (b) spouse/partner applies for supplement, or (c) spouse/partner's income is estimated under s. 14(1.1)" = true ∧
    x.defeats "15(3)" = false ∧
    x.defeats "15(4.1)" = false ∧
    x.defeats "15(4.2)" = false ∧
    x.candidate "Subject to subsections 15(3), 15(4.1), and 15(4.2), an application by a person who has or had a spouse or common-law partner during the payment period or the preceding month shall not be considered or dealt with until (a) the spouse/partner files a prescribed base calendar year income statement, (b) the spouse/partner applies for a supplement for the current payment period, or (c) the spouse/partner's income is estimated under subsection 14(1.1)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_15_2, and_assoc]

end rule_OAS_15_2

namespace rule_OAS_15_2_1

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_15_2_1.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_15_2_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the information described in s. 15(1) has been submitted to the Minister in a joint application referred to in s. 19(4)" = true ∧
    x.defeats "15(1)" = false ∧
    x.invoked "The Minister may waive the requirement to submit subsection 15(1) spousal information if it was already submitted in a joint application under subsection 19(4) (Part III, oas-allowance, not encoded in this block)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_15_2_1, and_assoc]

end rule_OAS_15_2_1

namespace rule_OAS_15_2_2

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_15_2_2.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_15_2_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the spousal income information has been made available to the Minister under this Act" = true ∧
    x.invoked "The Minister may waive the requirement to file a spousal income statement under paragraph 15(2)(a) if the information is available to the Minister under this Act, in which case the statement is deemed to have been filed for Part II." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_15_2_2, and_assoc]

end rule_OAS_15_2_2

namespace rule_OAS_15_2_3

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_15_2_3.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_15_2_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the Minister intends to waive the application requirement under s. 11(3.1)" = true ∧
    x.premise "the person has a spouse or common-law partner" = true ∧
    x.performed "If the Minister intends to waive the application requirement under subsection 11(3.1) for a person who has a spouse or common-law partner, the Minister shall notify the spouse or common-law partner in writing of that intention and provide the information regarding them that the Minister intends to rely on." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_15_2_3, and_assoc]

end rule_OAS_15_2_3

namespace rule_OAS_15_2_4

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_15_2_4.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_15_2_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the spouse or common-law partner notified under subsection 15(2.3)" = true ∧
    x.premise "before the day on which the person attains 65 years of age" = true ∧
    x.premise "there are inaccuracies in the information provided under s. 15(2.3)" = true ∧
    x.performed "Before the day on which the person attains age 65, the spouse or common-law partner shall file with the Minister a statement correcting any inaccuracies in the information provided under subsection 15(2.3)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_15_2_4, and_assoc]

end rule_OAS_15_2_4

namespace rule_OAS_15_3

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_15_3.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_15_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "an application for a supplement in respect of a payment period has been made" = true ∧
    x.premise "(a) no s. 15(2) application/statement filed/received and no s. 14(1.1) estimate made, OR (b) Minister satisfied that due to circumstances not attributable to either person, they were not living together in a dwelling maintained by either at the time of application" = true ∧
    x.invoked "After any investigation considered necessary, the Minister may direct that a supplement application be considered and dealt with as though the applicant had no spouse or common-law partner on the last day of the previous payment period if (a) no spousal statement/application/estimate exists under s. 15(2) or s. 14(1.1), or (b) the person was involuntarily living apart from their spouse/partner in circumstances not attributable to either of them." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_15_3, and_assoc]

end rule_OAS_15_3

namespace rule_OAS_15_3_1A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_15_3_1A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A direction made under subsection 15(3) in respect of a payment period is deemed to be a direction made in respect of every subsequent payment period (subject to Ministerial cancellation in OAS-15-3.1B)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_15_3_1A, and_assoc]

end rule_OAS_15_3_1A

namespace rule_OAS_15_3_1B

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_15_3_1B.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_15_3_1B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "a direction has been made under subsection 15(3)" = true ∧
    x.premise "after any investigation of the circumstances that the Minister considers necessary" = true ∧
    x.defeats "15(3.1)" = false ∧
    x.invoked "After any investigation of the circumstances that the Minister considers necessary, the Minister may cancel a direction made under subsection 15(3) (which subsection 15(3.1) otherwise deems to apply to every subsequent payment period)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_15_3_1B, and_assoc]

end rule_OAS_15_3_1B

namespace rule_OAS_15_3_2

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_15_3_2.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_15_3_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Minister is satisfied that at any time during the preceding month the applicant was the spouse or common-law partner of an incarcerated person described in s. 5(3)" = true ∧
    x.premise "does not apply to the month in which the spouse or common-law partner is released" = true ∧
    x.defeats "the month in which the incarcerated spouse or common-law partner is released" = false ∧
    x.invoked "After any investigation considered necessary, the Minister may direct for any month in a payment period that a supplement application be dealt with as though the applicant had no spouse or common-law partner on the last day of the previous payment period if satisfied that at any time during the preceding month the spouse/partner was incarcerated as described in subsection 5(3) (Part I, unencoded), except for the month of release." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_15_3_2, and_assoc]

end rule_OAS_15_3_2

namespace rule_OAS_15_3_3A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_15_3_3A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A direction made under subsection 15(3.2) continues to apply in respect of every subsequent month until the month before the month in which the spouse or common-law partner is released (subject to Ministerial cancellation in OAS-15-3.3B)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_15_3_3A, and_assoc]

end rule_OAS_15_3_3A

namespace rule_OAS_15_3_3B

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_15_3_3B.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_15_3_3B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "a direction has been made under subsection 15(3.2)" = true ∧
    x.premise "after any investigation of the circumstances that the Minister considers necessary" = true ∧
    x.defeats "15(3.3)" = false ∧
    x.invoked "However, after any investigation of the circumstances that the Minister considers necessary, the Minister may cancel a direction made under subsection 15(3.2) (which subsection 15(3.3) otherwise continues to every subsequent month until the month before the month in which the spouse or common-law partner is released)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_15_3_3B, and_assoc]

end rule_OAS_15_3_3B

namespace rule_OAS_15_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_15_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an applicant subject to a subsection 15(3.2) direction" = true ∧
    x.performed "Every applicant who is the subject of an incarceration direction under subsection 15(3.2) shall inform the Minister without delay of their spouse or common-law partner's release." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_15_4, and_assoc]

end rule_OAS_15_4

namespace rule_OAS_15_4_1

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_15_4_1.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_15_4_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "payment period commences after June 30, 1999" = true ∧
    x.premise "Minister is satisfied the person is separated from their spouse for a continuous period of at least 3 months, exclusive of the month of separation" = true ∧
    x.performed "For a payment period commencing after June 30, 1999, if satisfied that an applicant is separated from their spouse for a continuous period of at least 3 months (exclusive of the month of separation), the Minister shall direct that the application be dealt with as though the person ceased to have a spouse at the end of the third such month." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_15_4_1, and_assoc]

end rule_OAS_15_4_1

namespace rule_OAS_15_4_2

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_15_4_2.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_15_4_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "payment period commences after June 30, 1999" = true ∧
    x.premise "applicant ceases to have a common-law partner during the payment period otherwise than by death" = true ∧
    x.premise "applies to months in that payment period after the third month following the month of cessation" = true ∧
    x.candidate "For a payment period commencing after June 30, 1999, if an applicant ceases to have a common-law partner otherwise than by death during the payment period, the supplement for any month after the third month following cessation shall be calculated as though the person had no common-law partner on the last day of the previous payment period." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_15_4_2, and_assoc]

end rule_OAS_15_4_2

namespace rule_OAS_15_5

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_15_5.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_15_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "payment period ends before July 1, 1999" = true ∧
    x.premise "a s. 15(3) direction was made and a s. 15(2) spousal statement or application is subsequently filed or received" = true ∧
    x.invoked "For a payment period ending before July 1, 1999, if a spousal statement or application under subsection 15(2) is later filed after a subsection 15(3) direction, the Minister may review the direction and direct that any supplement paid to the applicant or the spouse or common-law partner for any month in that payment period after the month in which the review is made be calculated either as spouses/common-law partners on the last day of the previous payment period or as though they were not." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_15_5, and_assoc]

end rule_OAS_15_5

namespace rule_OAS_15_5_1

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_15_5_1.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_15_5_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "payment period commences after June 30, 1999" = true ∧
    x.premise "prior direction was made under s. 15(3) based on paragraph (3)(a)" = true ∧
    x.premise "a s. 15(2) spousal statement or application is subsequently filed or received" = true ∧
    x.defeats "15(3)" = false ∧
    x.performed "For a payment period commencing after June 30, 1999, if a spousal statement or application under subsection 15(2) is filed after a paragraph 15(3)(a) direction, the Minister shall review the direction and direct that any supplement paid to the applicant or the spouse or common-law partner for months in that payment period after the month in which the review is completed be calculated on the basis that they were spouses/common-law partners on the last day of the previous payment period, unless another reason for a subsection 15(3) direction exists." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_15_5_1, and_assoc]

end rule_OAS_15_5_1

namespace rule_OAS_15_6_1

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_15_6_1.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_15_6_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "payment period commences after June 30, 1999" = true ∧
    x.premise "(a) did not have a spouse or common-law partner immediately before a particular month in the payment period but has one at the end of that month, OR (b) a direction is made under subsection 15(3) based on paragraph 15(3)(b) in respect of the person and the person no longer meets the conditions set out in that paragraph, OR (c) is a person described in subsection 15(4.1) who ceases to be separated from their spouse (FR: resumes cohabitation during a payment period)" = true ∧
    x.premise "applies to any month after the month in which the person began to have a spouse or common-law partner" = true ∧
    x.candidate "For a payment period commencing after June 30, 1999, where an applicant (a) did not have a spouse/common-law partner immediately before a particular month but has one at the end of that month, (b) is a person in respect of whom a direction is made under subsection 15(3) based on paragraph 15(3)(b) who no longer meets the conditions set out in that paragraph, or (c) is a person described in subsection 15(4.1) who ceases to be separated from their spouse (FR: resumes cohabitation during a payment period), the supplement shall be calculated, for any month after the month in which the person began to have a spouse or common-law partner, as though they had a spouse or common-law partner on the last day of the previous payment period. (Note: s. 15(6) is repealed; the statutory text in both EN and FR omits separate trigger-month wording for paras. (b) and (c).)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_15_6_1, and_assoc]

end rule_OAS_15_6_1

namespace rule_OAS_15_7_1

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_15_7_1.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_15_7_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "payment period commences after June 30, 1999" = true ∧
    x.premise "applicant ceases to have a spouse at any time in the payment period" = true ∧
    x.premise "applies to months in that payment period after the month of cessation" = true ∧
    x.candidate "For a payment period commencing after June 30, 1999, if an applicant ceases to have a spouse during the payment period, the supplement for any month after the month of cessation shall be calculated as though the person had no spouse on the last day of the previous payment period. (Note: s. 15(7) is repealed.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_15_7_1, and_assoc]

end rule_OAS_15_7_1

namespace rule_OAS_15_7_2

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_15_7_2.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_15_7_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "payment period commences after June 30, 1999" = true ∧
    x.premise "applicant ceases to have a common-law partner during the payment period by reason of the partner's death" = true ∧
    x.premise "applies to months in that payment period after the month of death" = true ∧
    x.candidate "For a payment period commencing after June 30, 1999, if an applicant ceases to have a common-law partner by reason of the partner's death during the payment period, the supplement for any month after the month of death shall be calculated as though the person had no common-law partner on the last day of the previous payment period." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_15_7_2, and_assoc]

end rule_OAS_15_7_2

namespace rule_OAS_15_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_15_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "15(3)" = false ∧
    x.defeats "15(3.2)" = false ∧
    x.defeats "15(4.1)" = false ∧
    x.defeats "15(5)" = false ∧
    x.defeats "15(5.1)" = false ∧
    x.candidate "Nothing in subsections 15(6.1) to 15(7.2) limits or restricts the authority of the Minister to make a direction under subsections 15(3) to 15(5.1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_15_8, and_assoc]

end rule_OAS_15_8

namespace rule_OAS_15_9

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_15_9.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_15_9 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an applicant" = true ∧
    x.premise "the applicant separates from a spouse or common-law partner, OR ceases to have a spouse or common-law partner, OR had a spouse or common-law partner at the beginning of a month not having had one at the beginning of the previous month" = true ∧
    x.performed "Every applicant shall inform the Minister without delay if they separate from or cease to have a spouse or common-law partner, or if they had one at the beginning of a month not having had one at the beginning of the previous month." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_15_9, and_assoc]

end rule_OAS_15_9

namespace rule_OAS_16_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_16_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Without delay after receiving an application under subsection 11(2) or waiving it under subsection 11(3.1) or 11(4), the Minister shall consider entitlement and may approve payment and fix its amount, or determine that no supplement may be paid." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_16_1, and_assoc]

end rule_OAS_16_1

namespace rule_OAS_16_2

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_16_2.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_16_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "applicant requests particulars of the basis on which the supplement amount was fixed, OR Minister determines no supplement may be paid" = true ∧
    x.performed "Where an applicant requests particulars of how their supplement was fixed, or where the Minister determines no supplement may be paid, the Minister shall forthwith notify the applicant in writing of the basis or of the refusal and reasons." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_16_2, and_assoc]

end rule_OAS_16_2

namespace rule_OAS_17

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_17.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_17 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Crown" = true ∧
    x.premise "default timing: in arrears at the end of the month for which the supplement is payable" = true ∧
    x.premise "retroactive-approval carve-out: applies where payment of a supplement in respect of months in any payment period is approved after the end of the month for which the first payment of the supplement may be made (payments for the approval month and prior months may be made at the end of the approval month or the immediately following month)" = true ∧
    x.defeats "end-of-month arrears timing for retroactively approved supplement months" = false ∧
    x.performed "Payment of a supplement for any month shall be made in arrears at the end of the month, except that retroactively approved payments for the approval month and prior months may be paid at the end of the approval month or the immediately following month. Bilingual wording note: EN (amended English-only by 1998, c. 21, s. 112(E)) triggers the retroactive payment grace period \"where payment of a supplement in respect of months in any payment period is approved\", whereas official FR refers to \"si l’agrément de la demande de supplément intervient\" (read alongside FR s. 16(1) \"approuver un tel versement\"; FR s. 2 \"demandeur\", which includes a person exempted from applying; and s. 26.1, which deems the application to have been made on the day the requirement is waived); EN is provisionally encoded pending Layer 6 adjudication." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_17, and_assoc]

end rule_OAS_17

namespace rule_OAS_18_A

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_18_A.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_18_A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Crown" = true ∧
    x.premise "actual income for the base calendar year does not accord with shown income calculated on the basis of a statement or an estimate made under section 14" = true ∧
    x.premise "actual income exceeds shown income" = true ∧
    x.premise "deducted and retained out of any subsequent payments of supplement or pension made to the applicant in any manner that may be prescribed" = true ∧
    x.performed "Where an applicant's actual base calendar year income (“actual income”) exceeds the income calculated on the basis of a section 14 statement or estimate (“shown income”), any amount by which the supplement paid to the applicant for months in the payment period (paidSupp) exceeds the supplement that would have been paid for those months if shown income had been equal to actual income (suppOnActual) shall be deducted and retained out of any subsequent payments of supplement or pension made to the applicant, in any prescribed manner. Prescribed recovery rules in the regulations are outside this block." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_18_A, and_assoc]

end rule_OAS_18_A

namespace rule_OAS_18_B

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_18_B.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_18_B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Crown" = true ∧
    x.premise "actual income for the base calendar year does not accord with shown income calculated on the basis of a statement or an estimate made under section 14" = true ∧
    x.premise "shown income exceeds actual income" = true ∧
    x.performed "Where an applicant's income calculated on the basis of a section 14 statement or estimate (“shown income”) exceeds actual base calendar year income (“actual income”), the underpayment shortfall by which the supplement payable on actual income (suppOnActual) exceeds the supplement paid (paidSupp) shall be paid to the applicant. Bilingual divergence (R. v. Daoust escalation, previously flagged in PR #37): official FR ('si le revenu déclaré dépasse le revenu réel, le moins-perçu est versé au demandeur') unambiguously requires paying the underpayment excess(suppOnActual, paidSupp), whereas literal EN s. 18(b) transposes 'actual income' and 'shown income' in the counterfactual ('if the actual income had been equal to the shown income'), which literally yields zero; the FR/purposive underpayment formula is provisionally encoded pending Layer 6 adjudication." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_18_B, and_assoc]

end rule_OAS_18_B

namespace rule_OAS_18_1

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_18_1.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_18_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Crown" = true ∧
    x.premise "pensioner makes a written request to the Minister that their supplement cease to be payable" = true ∧
    x.premise "Minister approves the request" = true ∧
    x.performed "If a pensioner requests in writing that their supplement cease to be payable, it ceases on the last day of the month in which the Minister approves the request and shall not resume until the later of the month after the Minister receives a new application and the month chosen by the pensioner in the application." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_18_1, and_assoc]

end rule_OAS_18_1

namespace rule_OAS_18_2_1

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_18_2_1.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_18_2_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a pensioner" = true ∧
    x.premise "in the prescribed manner" = true ∧
    x.premise "within the prescribed time after payment of a supplement has commenced" = true ∧
    x.invoked "A pensioner may, in the prescribed manner and within the prescribed time after payment of a supplement has commenced, request cancellation of that supplement. Prescribed manner and time in the regulations are outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_18_2_1, and_assoc]

end rule_OAS_18_2_1

namespace rule_OAS_18_2_2

abbrev CaseFacts := Findings (OasGisCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGis.rule_OAS_18_2_2.oasGisCond.any (evalOasGisCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGis.rule_OAS_18_2_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the cancellation request is granted" = true ∧
    x.premise "the amount of any supplement and related allowance is repaid within the prescribed time" = true ∧
    x.candidate "If a cancellation request under subsection 18.2(1) is granted and any supplement and related allowance is repaid within the prescribed time, (a) the application is deemed never to have been made and (b) the supplement is deemed for the purposes of this Act not to have been payable during the period in question." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGis.rule_OAS_18_2_2, and_assoc]

end rule_OAS_18_2_2

end CaLaw.Semantics.NextOtherOasGis
