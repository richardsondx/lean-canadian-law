import CaLaw.Rules.OasAllowance
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherOasAllowance
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_OAS_2_ALLOW

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_2_ALLOW x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Allowance means the allowance authorized to be paid under Part III (ss. 19 to 26)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_2_ALLOW, and_assoc]

end rule_OAS_2_ALLOW

namespace rule_OAS_2_APPL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_2_APPL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Applicant means a person who has applied, or is deemed to have applied, for a benefit, or with respect to whom an application for a benefit has been waived. The definition refers to deemed applications made elsewhere in the Act; it does not itself deem, so it carries no deeming edge. Benefit and application are not encoded (named gaps)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_2_APPL, and_assoc]

end rule_OAS_2_APPL

namespace rule_OAS_2_BEN

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_2_BEN x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Beneficiary means a person to whom payment of a benefit has been approved. Benefit is not encoded (named gap)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_2_BEN, and_assoc]

end rule_OAS_2_BEN

namespace rule_OAS_2_CLP

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_2_CLP.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_2_CLP x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Cohabiting with the individual in a conjugal relationship at the relevant time" = true ∧
    x.premise "Having so cohabited for a continuous period of at least one year" = true ∧
    x.premise "On the individual's death, the relevant time is the time of the individual's death" = true ∧
    x.candidate "Common-law partner, in relation to an individual, means a person who is cohabiting with the individual in a conjugal relationship at the relevant time, having so cohabited for a continuous period of at least one year; for greater certainty, on the individual's death the relevant time is the time of death. Former common-law partner, used in s. 19, is not defined in the Act (named gap)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_2_CLP, and_assoc]

end rule_OAS_2_CLP

namespace rule_OAS_2_CPI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_2_CPI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The Consumer Price Index, for an adjustment quarter, is the average for that quarter of the Consumer Price Index for Canada published by Statistics Canada under the Statistics Act, for each month in the quarter. The published index is outside the statute book: a gap of the second kind." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_2_CPI, and_assoc]

end rule_OAS_2_CPI

namespace rule_OAS_2_FAQ

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_2_FAQ.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_2_FAQ x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) April payment quarter: the three months beginning on the first day of November immediately before" = true ∧
    x.premise "(b) July payment quarter: the three months beginning on the first day of February immediately before" = true ∧
    x.premise "(c) October payment quarter: the three months beginning on the first day of May immediately before" = true ∧
    x.premise "(d) January payment quarter: the three months beginning on the first day of August immediately before" = true ∧
    x.candidate "The first adjustment quarter, in relation to a payment quarter, is the three months beginning on November 1 before an April quarter, February 1 before a July quarter, May 1 before an October quarter, and August 1 before a January quarter." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_2_FAQ, and_assoc]

end rule_OAS_2_FAQ

namespace rule_OAS_2_SAQ

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_2_SAQ.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_2_SAQ x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) April payment quarter: the three months beginning on the first day of August immediately before" = true ∧
    x.premise "(b) July payment quarter: the three months beginning on the first day of November immediately before" = true ∧
    x.premise "(c) October payment quarter: the three months beginning on the first day of February immediately before" = true ∧
    x.premise "(d) January payment quarter: the three months beginning on the first day of May immediately before" = true ∧
    x.candidate "The second adjustment quarter, in relation to a payment quarter, is the three months beginning on August 1 before an April quarter, November 1 before a July quarter, February 1 before an October quarter, and May 1 before a January quarter." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_2_SAQ, and_assoc]

end rule_OAS_2_SAQ

namespace rule_OAS_2_INC

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_2_INC.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_2_INC x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Computed in accordance with the Income Tax Act, which is not encoded" = true ∧
    x.premise "Adjusted by paragraphs (a), (b), (b.1), (c), (c.1), (d) and (e) of the definition, each by its own dates" = true ∧
    x.premise "The paragraph (c) deductions apply only to the extent the amounts were included in computing income" = true ∧
    x.defeats "the person's income for the year, computed in accordance with the Income Tax Act" = false ∧
    x.candidate "Income of a person for a calendar year is the person's income for the year computed under the Income Tax Act, except that: (a) from income from office or employment there are deducted a single amount for all offices and employments (for months before July 2008, the lesser of $500 and one fifth of that income; for months after June 2008 and before July 2020, the lesser of $3,500 and that income), employee's premiums under the Employment Insurance Act, and employee's contributions under the Canada Pension Plan or a provincial pension plan; (b) from self-employment earnings there are deducted CPP or provincial pension plan contributions on those earnings and the premium under Part VII.1 of the Employment Insurance Act; (b.1) for months after June 2020, from the combined amount (income from office or employment as reduced by (a), plus self-employment earnings as reduced by (b) if those reduced earnings are greater than zero) there is deducted the lesser of $5,000 and the combined amount, plus, if the combined amount is greater than $5,000, the lesser of $5,000 and half of the excess over $5,000; (c) to the extent included in income, there are deducted benefits under this Act and similar payments under a provincial law, the payment under the program referred to in s. 275 of the Budget Implementation Act, 2021, No. 1, CPP or provincial pension plan death benefits, and means-, needs- or income-tested social assistance payments by a registered charity or under a federal or provincial program (other than a program prescribed under the Income Tax Act or one paying amounts in (c)(i)); (c.1) for months after June 2022, payments under the Canada Emergency Response Benefit Act, Part VIII.4 of the Employment Insurance Act, the Canada Recovery Benefits Act and the Canada Worker Lockdown Benefit Act are deducted; (d) three times the amount, if any, by which the s. 121 ITA credits exceed the person's tax for the year otherwise payable (s. 126(7) ITA) is deducted; (e) amounts under ITA s. 56(1)(q.1) or 56(6) are deducted and amounts deductible under ITA s. 60(y) or (z) are included. The Income Tax Act computation is outside the block and enters as an input; the (b.1) deduction is typed in OAS-2-INC-B1. The deductions in (a)(i)(A), (a)(i)(B) and (d) are not typed in this block: they stay in this prose." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_2_INC, and_assoc]

end rule_OAS_2_INC

namespace rule_OAS_2_INC_B1

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_2_INC_B1.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_2_INC_B1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Benefits payable in respect of any month after June 2020" = true ∧
    x.premise "Self-employment earnings count only if, as reduced under paragraph (b), they are greater than zero" = true ∧
    x.candidate "Paragraph (b.1) of the definition income: for benefits payable for any month after June 2020, there is deducted from the person's combined amount (income from office or employment as reduced under paragraph (a), plus self-employment earnings as reduced under paragraph (b) if those reduced earnings are greater than zero) the total of (i) the lesser of $5,000 and the combined amount and (ii) if the combined amount is greater than $5,000, the lesser of $5,000 and half of the amount by which it exceeds $5,000. The formula gives the deduction; 'greater than zero' is carried as the greater of zero and the reduced self-employment earnings (seRed), and (ii) needs no separate test because the excess over $5,000 is zero at or below $5,000. The reductions under (a) and (b) are inputs (empRed, seRed)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_2_INC_B1, and_assoc]

end rule_OAS_2_INC_B1

namespace rule_OAS_2_PP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_2_PP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A payment period, in relation to a month, is the fiscal year including the month (months before April 1998); the period April 1, 1998 to June 30, 1999; and, after June 30, 1999, the period from July 1 of one year to June 30 of the next that includes the month." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_2_PP, and_assoc]

end rule_OAS_2_PP

namespace rule_OAS_2_PQ

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_2_PQ x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A payment quarter is a period of three months beginning on the first day of April, July, October or January in a payment period." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_2_PQ, and_assoc]

end rule_OAS_2_PQ

namespace rule_OAS_2_PENS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_2_PENS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A pensioner is a person whose application for a pension has been approved. Pension (Part I) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_2_PENS, and_assoc]

end rule_OAS_2_PENS

namespace rule_OAS_2_REL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_2_REL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Release, in relation to a person who has been incarcerated, means release from custody on earned remission, at the expiry of a sentence, or on parole or statutory release that has not been terminated or revoked." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_2_REL, and_assoc]

end rule_OAS_2_REL

namespace rule_OAS_2_SQF

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_2_SQF.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_2_SQF x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Months before April 1996: one" = true ∧
    x.premise "Months after March 1996, not a specially qualified individual: one" = true ∧
    x.premise "Months after March 1996, a specially qualified individual: whole years of residence in Canada after age 18, over 10" = true ∧
    x.candidate "The special qualifying factor of a person is one for a month before April 1996; for a month after March 1996 it is one where the person is not a specially qualified individual, and otherwise the fraction whose numerator is the person's aggregate years of residence in Canada after age 18 as of the last day of the preceding month (rounded down to a whole number of years) and whose denominator is 10. Carried in prose, with no formula: Expr cannot select between the branches (months before April 1996, paragraph (a) and paragraph (b)), so the factor is not typed here; the Part III formulas take it as an input (sqfP, sqfS, sqfV)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_2_SQF, and_assoc]

end rule_OAS_2_SQF

namespace rule_OAS_2_SQI

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_2_SQI.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_2_SQI x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Aggregate residence in Canada after age 18 of less than ten years" = true ∧
    x.premise "Excludes a person to whom a pension or allowance was payable for March 1996 or an earlier month" = true ∧
    x.premise "Excludes a person to whom a pension or allowance was payable for January 2001 or an earlier month who, before March 7, 1996, resided in Canada as a citizen or permanent resident" = true ∧
    x.candidate "A specially qualified individual is a person who has not resided in Canada after age 18 for an aggregate of ten or more years, other than a person to whom a pension or allowance was payable for March 1996 or earlier, or for January 2001 or earlier where, before March 7, 1996, the person was residing in Canada as a Canadian citizen or a permanent resident under the Immigration and Refugee Protection Act." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_2_SQI, and_assoc]

end rule_OAS_2_SQI

namespace rule_OAS_2_SUPP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_2_SUPP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Supplement means a monthly guaranteed income supplement authorized to be paid under Part II. Part II is outside the block (oas-gis)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_2_SUPP, and_assoc]

end rule_OAS_2_SUPP

namespace rule_OAS_2_SURV

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_2_SURV x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A survivor is a person whose spouse or common-law partner has died and who has not since become the spouse or common-law partner of another person. Spouse is not defined in the Act as it stands (named gap)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_2_SURV, and_assoc]

end rule_OAS_2_SURV

namespace rule_OAS_19_1

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_19_1.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_19_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister, paying an allowance to the spouse, common-law partner or former common-law partner of a pensioner" = true ∧
    x.premise "(a) A spouse is not separated from the pensioner, or has separated from the pensioner where the separation commenced after June 30, 1999 and not more than three months before the month in the payment period" = true ∧
    x.premise "(a.1) A former common-law partner has separated from the pensioner where the separation commenced after June 30, 1999 and not more than three months before the month in the payment period" = true ∧
    x.premise "(b) The person has attained sixty years of age but has not attained sixty-five years of age" = true ∧
    x.premise "(c) The person has resided in Canada after attaining eighteen years of age and before the day their application is approved for an aggregate period of at least ten years and, where that period is less than twenty years, was resident in Canada on the day before the day their application is approved" = true ∧
    x.defeats "this Act and the regulations" = false ∧
    x.invoked "Subject to the Act and the regulations, an allowance may be paid to the spouse, common-law partner or former common-law partner of a pensioner for a month in a payment period if the applicable conditions are met: paragraph (a) for a spouse, paragraph (a.1) for a former common-law partner, and paragraphs (b) and (c) for all three (a common-law partner has no separation condition). Spouse and former common-law partner are not defined in the Act as it stands (named gaps); the regulations are not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_19_1, and_assoc]

end rule_OAS_19_1

namespace rule_OAS_19_1_1

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_19_1_1.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_19_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Applies for the purposes of subsection 19(1)" = true ∧
    x.premise "The sole reason for the separation is that one partner is an incarcerated person described in subsection 5(3) or paragraph 19(6)(f)" = true ∧
    x.candidate "For the purposes of subsection 19(1), common-law partners do not become former common-law partners if the sole reason for their separation is that one of them is an incarcerated person described in subsection 5(3) or paragraph 19(6)(f). Subsection 5(3) is not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_19_1_1, and_assoc]

end rule_OAS_19_1_1

namespace rule_OAS_19_1_2

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_19_1_2.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_19_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Applies for the purposes of paragraph 19(1)(a)" = true ∧
    x.premise "The sole reason for the separation is that the pensioner is an incarcerated person described in subsection 5(3)" = true ∧
    x.candidate "For the purposes of paragraph 19(1)(a), a spouse is not considered separated from the pensioner if the sole reason for the separation is that the pensioner is an incarcerated person described in subsection 5(3), which is not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_19_1_2, and_assoc]

end rule_OAS_19_1_2

namespace rule_OAS_19_2

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_19_2.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_19_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person claiming an allowance under section 19" = true ∧
    x.premise "(a) On the day before the day the application is approved, a Canadian citizen or, if not, legally resident in Canada; or" = true ∧
    x.premise "(b) On the day before the day the person ceased to reside in Canada, a Canadian citizen or, if not, legally resident in Canada" = true ∧
    x.defeats "19(1)" = false ∧
    x.candidate "A person is eligible for an allowance under section 19 only if, on the day before the day their application is approved, they are a Canadian citizen or, if not, legally resident in Canada, or, on the day before they ceased to reside in Canada, they were a Canadian citizen or, if not, legally resident. Carried as a gate on subsection 19(1). The meaning of legal residence is left to regulations under subsection 19(3), which are not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_19_2, and_assoc]

end rule_OAS_19_2

namespace rule_OAS_19_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_19_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.invoked "The Governor in Council may make regulations respecting the meaning of legal residence for subsection 19(2). The regulations are not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_19_3, and_assoc]

end rule_OAS_19_3

namespace rule_OAS_19_4

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_19_4.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_19_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "A joint application of the pensioner and the spouse or common-law partner, or an application described in section 30, has been made for the payment period" = true ∧
    x.premise "Payment of the allowance has been approved under Part III" = true ∧
    x.defeats "19(4.1)" = false ∧
    x.performed "Subject to subsection 19(4.1), no allowance may be paid under section 19 to the spouse or common-law partner of a pensioner in any payment period unless a joint application of the pensioner and the spouse or common-law partner, or an application described in section 30, has been made for that payment period and payment has been approved under Part III. Section 30 is not encoded. The subsection names the spouse or common-law partner only, not the former common-law partner of s. 19(1)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_19_4, and_assoc]

end rule_OAS_19_4

namespace rule_OAS_19_4_01

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_19_4_01.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_19_4_01 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the spouse or common-law partner of a pensioner who is an incarcerated person described in subsection 5(3)" = true ∧
    x.premise "The pensioner is an incarcerated person described in subsection 5(3)" = true ∧
    x.invoked "If the pensioner is an incarcerated person described in subsection 5(3), the spouse or common-law partner may apply for an allowance individually, and for subsection 19(4) that application is considered and dealt with as though it were a joint application. Subsection 5(3) is not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_19_4_01, and_assoc]

end rule_OAS_19_4_01

namespace rule_OAS_19_4_1

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_19_4_1.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_19_4_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "An application for payment of an allowance has been made in respect of a payment period before that payment period" = true ∧
    x.defeats "19(4)" = false ∧
    x.invoked "The Minister may waive the subsection 19(4) application requirement for any month or months in a payment period if an application for an allowance has been made for an earlier payment period." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_19_4_1, and_assoc]

end rule_OAS_19_4_1

namespace rule_OAS_19_4_2

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_19_4_2.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_19_4_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The requirement was waived under subsection 19(4.1) for a month or months in the payment period" = true ∧
    x.premise "An application is required for a subsequent month or months in that payment period" = true ∧
    x.performed "Where the application requirement has been waived under subsection 19(4.1) for some months of a payment period and an application is required for later months in it, the Minister must notify the spouse or common-law partner in writing, not later than fifteen days before the first of those later months, that an application is required." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_19_4_2, and_assoc]

end rule_OAS_19_4_2

namespace rule_OAS_19_4_3A

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_19_4_3A.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_19_4_3A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The requirement for an application for the month or months has been waived under subsection 19(4.1)" = true ∧
    x.invoked "Even where the application requirement has been waived under subsection 19(4.1), the Minister may require that an application under subsection 19(4) be made for any of the months waived." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_19_4_3A, and_assoc]

end rule_OAS_19_4_3A

namespace rule_OAS_19_4_3B

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_19_4_3B.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_19_4_3B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The Minister has required an application under subsection 19(4.3)" = true ∧
    x.performed "Where the Minister requires an application under subsection 19(4.3), the Minister must notify the spouse or common-law partner in writing, not later than fifteen days before the first month concerned, that an application is required." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_19_4_3B, and_assoc]

end rule_OAS_19_4_3B

namespace rule_OAS_19_5

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_19_5.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_19_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The person in respect of whom the allowance is paid dies, becomes the spouse or common-law partner of another person, or no longer meets the conditions in subsection 19(1)" = true ∧
    x.performed "An allowance under section 19 ceases to be payable at the end of the month in which the spouse, common-law partner or former common-law partner dies, becomes the spouse or common-law partner of another person, or no longer meets the conditions of subsection 19(1). Carried as a prohibition on payment for later months." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_19_5, and_assoc]

end rule_OAS_19_5

namespace rule_OAS_19_6_a

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_19_6_a.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_19_6_a x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The month is more than 11 months before the month of receipt, deemed application, or waiver, as the case may be" = true ∧
    x.performed "No allowance may be paid under section 19 to the spouse or common-law partner of a pensioner, under an application, for any month more than 11 months before the month in which the application is received or is deemed to have been made, or in which the requirement for an application has been waived. The deeming of an application's date is made elsewhere (not by this paragraph), so the paragraph carries no deeming edge." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_19_6_a, and_assoc]

end rule_OAS_19_6_a

namespace rule_OAS_19_6_b

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_19_6_b.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_19_6_b x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "No supplement may be paid to the pensioner for the month" = true ∧
    x.performed "No allowance may be paid under section 19 to the spouse or common-law partner of a pensioner, under an application, for any month for which no supplement may be paid to the pensioner. Subsection 19(6.1) takes some cases out." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_19_6_b, and_assoc]

end rule_OAS_19_6_b

namespace rule_OAS_19_6_c

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_19_6_c.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_19_6_c x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Absent from Canada throughout the month" = true ∧
    x.premise "Remained outside Canada before the month for six consecutive months, exclusive of the month of departure" = true ∧
    x.performed "No allowance may be paid under section 19 to the spouse or common-law partner of a pensioner, under an application, for any month throughout which the spouse or common-law partner is absent from Canada, having left Canada before or after becoming entitled to an allowance and having remained outside Canada before that month for six consecutive months, not counting the month of departure." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_19_6_c, and_assoc]

end rule_OAS_19_6_c

namespace rule_OAS_19_6_d

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_19_6_d.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_19_6_d x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "An undertaking by a sponsor under the Immigration and Refugee Protection Act is in effect for the person during the month" = true ∧
    x.performed "No allowance may be paid under section 19 to the spouse or common-law partner of a pensioner, under an application, for any month during which a sponsor's undertaking under the Immigration and Refugee Protection Act is in effect for the spouse or common-law partner. That Act is not encoded; subsection 19(6.2) takes some cases out." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_19_6_d, and_assoc]

end rule_OAS_19_6_d

namespace rule_OAS_19_6_e

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_19_6_e.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_19_6_e x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The person is a common-law partner who was not a spouse, in the former meaning, immediately before the paragraph came into force" = true ∧
    x.premise "The month is before the month in which the paragraph came into force" = true ∧
    x.performed "No allowance may be paid under section 19 to the spouse or common-law partner of a pensioner, under an application, for any month before the month in which paragraph 19(6)(e) came into force, in the case of a common-law partner who was not a spouse (in the meaning spouse had before that coming into force), despite subsection 23(2). The former meaning of spouse is not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_19_6_e, and_assoc]

end rule_OAS_19_6_e

namespace rule_OAS_19_6_f

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_19_6_f.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_19_6_f x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The first month of the period of incarceration is excluded" = true ∧
    x.premise "The spouse or common-law partner is incarcerated and subject to a sentence of imprisonment that is (i) to be served in a penitentiary by virtue of any Act of Parliament, or" = true ∧
    x.premise "(ii) a sentence that exceeds 90 days and is to be served in a prison, as defined in subsection 2(1) of the Prisons and Reformatories Act, if the government of the province in which the prison is located has entered into an agreement under section 41 of the Department of Employment and Social Development Act" = true ∧
    x.performed "No allowance may be paid under section 19 to the spouse or common-law partner of a pensioner, under an application, for any period of incarceration, except its first month, during which the spouse or common-law partner is serving a sentence in a penitentiary, or a sentence exceeding 90 days in a provincial prison (Prisons and Reformatories Act s. 2(1)) where the province has an agreement under section 41 of the Department of Employment and Social Development Act. Those Acts are not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_19_6_f, and_assoc]

end rule_OAS_19_6_f

namespace rule_OAS_19_6_1

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_19_6_1.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_19_6_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the spouse or common-law partner of a pensioner" = true ∧
    x.premise "(a) A supplement would be payable to the pensioner if the pensioner's special qualifying factor for the month were equal to one; or" = true ∧
    x.premise "(b) A supplement would be payable to the pensioner if the pensioner were not precluded from receiving it by subsection 5(3)" = true ∧
    x.defeats "19(6)(b)" = false ∧
    x.candidate "Paragraph 19(6)(b) does not apply in respect of a month for which a supplement would be payable to the pensioner if the pensioner's special qualifying factor for that month were one, or if the pensioner were not precluded from receiving a supplement by subsection 5(3) (not encoded)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_19_6_1, and_assoc]

end rule_OAS_19_6_1

namespace rule_OAS_19_6_2

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_19_6_2.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_19_6_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the spouse or common-law partner of a pensioner" = true ∧
    x.premise "(a) Qualified to receive an allowance immediately before the day the paragraph came into force, whether or not they had applied; or" = true ∧
    x.premise "(b) An event provided by the regulations has occurred" = true ∧
    x.defeats "19(6)(d)" = false ∧
    x.candidate "Paragraph 19(6)(d) does not apply to a spouse or common-law partner who was qualified to receive an allowance immediately before the paragraph came into force (whether or not they had applied), or if an event provided by the regulations has occurred. The regulations are not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_19_6_2, and_assoc]

end rule_OAS_19_6_2

namespace rule_OAS_19_6_3

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_19_6_3.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_19_6_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The allowance was suspended by virtue of paragraph 19(6)(f)" = true ∧
    x.premise "(a) The person has notified the Minister in writing before or after their release" = true ∧
    x.premise "(b) The person continues to be eligible for an allowance" = true ∧
    x.performed "An allowance suspended under paragraph 19(6)(f) must resume for the month in which the spouse or common-law partner is released, but only if they have notified the Minister in writing, before or after release, and continue to be eligible." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_19_6_3, and_assoc]

end rule_OAS_19_6_3

namespace rule_OAS_19_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_19_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The amount of the allowance payable under section 19 to the spouse or common-law partner of a pensioner is determined under subsection 22(3). A definition by cross-reference; the amount is carried by the OAS-22-3 branch rules." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_19_7, and_assoc]

end rule_OAS_19_7

namespace rule_OAS_19_8

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_19_8.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_19_8 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "An application has been made under subsection 19(4) for the payment period" = true ∧
    x.premise "The Minister is satisfied that, as a result of circumstances not attributable to the pensioner or the spouse or common-law partner, the spouse or common-law partner was not living with the pensioner in a dwelling maintained by one or the other of them at the time the application was made" = true ∧
    x.defeats "22(1)" = false ∧
    x.invoked "Where an application has been made under subsection 19(4) for a payment period, the Minister may, after any investigation the Minister considers necessary, direct that for calculating the allowance the monthly joint income be determined without the pensioner's income for the base calendar year, where satisfied that the spouse or common-law partner, for reasons attributable to neither of them, was not living with the pensioner in a dwelling maintained by either of them when the application was made." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_19_8, and_assoc]

end rule_OAS_19_8

namespace rule_OAS_19_9A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_19_9A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A direction made under subsection 19(8) for a payment period is deemed to be a direction made for every subsequent payment period." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_19_9A, and_assoc]

end rule_OAS_19_9A

namespace rule_OAS_19_9B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_19_9B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.invoked "The Minister may, after any investigation the Minister considers necessary, cancel a direction made under subsection 19(8)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_19_9B, and_assoc]

end rule_OAS_19_9B

namespace rule_OAS_20A

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_20A.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_20A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister (the text does not name who suspends)" = true ∧
    x.premise "The allowance is payable under section 19 or 21" = true ∧
    x.premise "The beneficiary fails to comply with any of the provisions of the Act or the regulations" = true ∧
    x.invoked "Payment of an allowance under section 19 or 21 may be suspended if the beneficiary fails to comply with any provision of the Act or the regulations. Resumption is the companion rule OAS-20B." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_20A, and_assoc]

end rule_OAS_20A

namespace rule_OAS_20B

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_20B.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_20B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister (the text does not name who resumes)" = true ∧
    x.premise "Payment was suspended under section 20" = true ∧
    x.premise "The beneficiary complies with those provisions" = true ∧
    x.invoked "Payment of an allowance suspended under section 20 may be resumed when the beneficiary complies with the provisions not complied with." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_20B, and_assoc]

end rule_OAS_20B

namespace rule_OAS_21_1

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_21_1.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_21_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister, paying an allowance to a survivor" = true ∧
    x.premise "(a) The survivor has attained sixty years of age but has not attained sixty-five years of age" = true ∧
    x.premise "(b) The survivor has resided in Canada after attaining eighteen years of age and before the day their application is approved for an aggregate period of at least ten years and, where that period is less than twenty years, was resident in Canada on the day before the day their application is approved" = true ∧
    x.defeats "this Act and the regulations" = false ∧
    x.invoked "Subject to the Act and the regulations, for each month in any payment period an allowance may be paid to a survivor who has attained sixty but not sixty-five years of age and who has resided in Canada after age 18 and before approval for an aggregate of at least ten years and, where that period is under twenty years, was resident in Canada on the day before approval. The regulations are not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_21_1, and_assoc]

end rule_OAS_21_1

namespace rule_OAS_21_2

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_21_2.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_21_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a survivor claiming an allowance under section 21" = true ∧
    x.premise "(a) On the day before the day the application is approved, a Canadian citizen or, if not, legally resident in Canada; or" = true ∧
    x.premise "(b) On the day before the day the survivor ceased to reside in Canada, a Canadian citizen or, if not, legally resident in Canada" = true ∧
    x.defeats "21(1)" = false ∧
    x.candidate "A survivor is eligible for an allowance under section 21 only if, on the day before approval, they are a Canadian citizen or, if not, legally resident in Canada, or, on the day before they ceased to reside in Canada, they were. Carried as a gate on subsection 21(1); legal residence is left to regulations under subsection 21(3), not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_21_2, and_assoc]

end rule_OAS_21_2

namespace rule_OAS_21_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_21_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.invoked "The Governor in Council may make regulations respecting the meaning of legal residence for subsection 21(2). The regulations are not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_21_3, and_assoc]

end rule_OAS_21_3

namespace rule_OAS_21_4

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_21_4.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_21_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The survivor has made an application for an allowance in respect of the payment period" = true ∧
    x.premise "Payment of the allowance has been approved under Part III" = true ∧
    x.defeats "21(5)" = false ∧
    x.defeats "21(5.1)" = false ∧
    x.performed "Subject to subsections 21(5) and (5.1), no allowance may be paid to a survivor under section 21 in any payment period unless the survivor has applied for that payment period and payment has been approved under Part III." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_21_4, and_assoc]

end rule_OAS_21_4

namespace rule_OAS_21_5

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_21_5.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_21_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the survivor of a pensioner" = true ∧
    x.premise "Before the pensioner's death the spouses or common-law partners made a joint application under section 19 for months in the payment period of the death or the following payment period" = true ∧
    x.premise "Applies to months in the payment period in respect of which the joint application was made" = true ∧
    x.defeats "21(4)" = false ∧
    x.candidate "Where the spouses or common-law partners made a joint application under section 19, before the pensioner's death, for months in the payment period of the death or the following one, the survivor need not apply under subsection 21(4) for an allowance under section 21 for months in the payment period covered by the joint application." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_21_5, and_assoc]

end rule_OAS_21_5

namespace rule_OAS_21_5_1

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_21_5_1.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_21_5_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "An application for payment of an allowance has been made in respect of a payment period before that payment period" = true ∧
    x.defeats "21(4)" = false ∧
    x.invoked "The Minister may waive the subsection 21(4) application requirement for any month or months in a payment period if an application for an allowance has been made for an earlier payment period." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_21_5_1, and_assoc]

end rule_OAS_21_5_1

namespace rule_OAS_21_5_2

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_21_5_2.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_21_5_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The requirement was waived under subsection 21(5.1) for a month or months in the payment period" = true ∧
    x.premise "An application is required for a subsequent month or months in that payment period" = true ∧
    x.performed "Where the requirement has been waived under subsection 21(5.1) for some months of a payment period and an application is required for later months in it, the Minister must notify the survivor in writing, not later than fifteen days before the first of those later months, that an application is required." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_21_5_2, and_assoc]

end rule_OAS_21_5_2

namespace rule_OAS_21_5_3A

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_21_5_3A.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_21_5_3A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The requirement for an application for the month or months has been waived under subsection 21(5.1)" = true ∧
    x.invoked "Even where the requirement has been waived under subsection 21(5.1), the Minister may require the survivor to apply for any of the months waived." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_21_5_3A, and_assoc]

end rule_OAS_21_5_3A

namespace rule_OAS_21_5_3B

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_21_5_3B.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_21_5_3B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The Minister has required an application under subsection 21(5.3)" = true ∧
    x.performed "Where the Minister requires an application under subsection 21(5.3), the Minister must notify the survivor in writing, not later than fifteen days before the first month concerned, that an application is required." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_21_5_3B, and_assoc]

end rule_OAS_21_5_3B

namespace rule_OAS_21_6

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_21_6.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_21_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister, paying an allowance to a survivor" = true ∧
    x.premise "The first month is the month after the later of the month of becoming a survivor and the month of attaining sixty years of age" = true ∧
    x.invoked "An allowance may be paid under section 21 beginning with the month after the later of the month in which the applicant becomes a survivor and the month in which the applicant attains sixty years of age." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_21_6, and_assoc]

end rule_OAS_21_6

namespace rule_OAS_21_7

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_21_7.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_21_7 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The month is before September 1985" = true ∧
    x.performed "Despite subsections 21(6) and 23(2), no allowance may be paid under section 21 for any month before September 1985." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_21_7, and_assoc]

end rule_OAS_21_7

namespace rule_OAS_21_7_1

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_21_7_1.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_21_7_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The survivor was not a widow, in the former meaning, immediately before the subsection came into force" = true ∧
    x.premise "(a) No allowance unless the survivor became a survivor on or after January 1, 1998" = true ∧
    x.premise "(b) No allowance for any month before the month in which the subsection came into force" = true ∧
    x.performed "For a survivor who was not a widow immediately before subsection 21(7.1) came into force (widow in its former meaning, not encoded): no allowance may be paid unless the survivor became a survivor on or after January 1, 1998, and none for any month before the month in which the subsection came into force." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_21_7_1, and_assoc]

end rule_OAS_21_7_1

namespace rule_OAS_21_8

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_21_8.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_21_8 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The survivor dies, attains sixty-five years of age or ceases to be a survivor" = true ∧
    x.performed "An allowance under section 21 ceases to be payable at the end of the month in which the survivor dies, attains sixty-five years of age or ceases to be a survivor. Carried as a prohibition on payment for later months." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_21_8, and_assoc]

end rule_OAS_21_8

namespace rule_OAS_21_9_a

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_21_9_a.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_21_9_a x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The month is more than 11 months before the month of receipt, deemed application, or waiver, as the case may be" = true ∧
    x.performed "No allowance may be paid under section 21 to a survivor, under an application, for any month more than 11 months before the month in which the application is received or is deemed to have been made, or in which the requirement for an application has been waived. The deeming of an application's date is made elsewhere, so the paragraph carries no deeming edge." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_21_9_a, and_assoc]

end rule_OAS_21_9_a

namespace rule_OAS_21_9_b

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_21_9_b.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_21_9_b x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Absent from Canada throughout the month" = true ∧
    x.premise "Remained out of Canada before the month for six consecutive months, exclusive of the month of departure" = true ∧
    x.performed "No allowance may be paid under section 21 to a survivor, under an application, for any month throughout which the survivor is absent from Canada, having left before or after becoming entitled and having remained out of Canada before that month for six consecutive months, not counting the month of departure." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_21_9_b, and_assoc]

end rule_OAS_21_9_b

namespace rule_OAS_21_9_c

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_21_9_c.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_21_9_c x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "An undertaking by a sponsor under the Immigration and Refugee Protection Act is in effect for the survivor during the month" = true ∧
    x.performed "No allowance may be paid under section 21 to a survivor, under an application, for any month during which a sponsor's undertaking under the Immigration and Refugee Protection Act is in effect for the survivor. That Act is not encoded; subsection 21(9.1) takes some cases out." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_21_9_c, and_assoc]

end rule_OAS_21_9_c

namespace rule_OAS_21_9_d

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_21_9_d.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_21_9_d x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The first month of the period of incarceration is excluded" = true ∧
    x.premise "The survivor is incarcerated and subject to a sentence of imprisonment that is (i) to be served in a penitentiary by virtue of any Act of Parliament, or" = true ∧
    x.premise "(ii) a sentence that exceeds 90 days and is to be served in a prison, as defined in subsection 2(1) of the Prisons and Reformatories Act, if the government of the province in which the prison is located has entered into an agreement under section 41 of the Department of Employment and Social Development Act" = true ∧
    x.performed "No allowance may be paid under section 21 to a survivor, under an application, for any period of incarceration, except its first month, during which the survivor is serving a sentence in a penitentiary, or a sentence exceeding 90 days in a provincial prison where the province has an agreement under section 41 of the Department of Employment and Social Development Act. Those Acts are not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_21_9_d, and_assoc]

end rule_OAS_21_9_d

namespace rule_OAS_21_9_1

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_21_9_1.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_21_9_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a survivor" = true ∧
    x.premise "(a) Qualified to receive an allowance immediately before the day the paragraph came into force, whether or not they had applied; or" = true ∧
    x.premise "(b) An event provided by the regulations has occurred" = true ∧
    x.defeats "21(9)(c)" = false ∧
    x.candidate "Paragraph 21(9)(c) does not apply to a survivor who was qualified to receive an allowance immediately before the paragraph came into force (whether or not they had applied), or if an event provided by the regulations has occurred. The regulations are not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_21_9_1, and_assoc]

end rule_OAS_21_9_1

namespace rule_OAS_21_9_2

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_21_9_2.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_21_9_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The allowance was suspended by virtue of paragraph 21(9)(d)" = true ∧
    x.premise "(a) The survivor has notified the Minister in writing before or after their release" = true ∧
    x.premise "(b) The survivor continues to be eligible for an allowance" = true ∧
    x.performed "An allowance suspended under paragraph 21(9)(d) must resume for the month in which the survivor is released, but only if they have notified the Minister in writing, before or after release, and continue to be eligible." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_21_9_2, and_assoc]

end rule_OAS_21_9_2

namespace rule_OAS_21_10

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_21_10 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The amount of the allowance payable under section 21 to a survivor is determined under subsection 22(4). A definition by cross-reference; the amount is carried by the OAS-22-4 branch rules." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_21_10, and_assoc]

end rule_OAS_21_10

namespace rule_OAS_21_11

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_21_11.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_21_11 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Subsection 21(5) applies" = true ∧
    x.premise "Months in the payment period in respect of which the joint application was made that are after the pensioner's death" = true ∧
    x.defeats "21(10)" = false ∧
    x.candidate "Where subsection 21(5) applies, subsection 21(10) also applies to the months of the payment period covered by the joint application that fall after the pensioner's death. Carried as a gate extending the reach of 21(10)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_21_11, and_assoc]

end rule_OAS_21_11

namespace rule_OAS_21_12

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_21_12 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A person's eligibility for an allowance under section 21 in respect of a deceased spouse or common-law partner is not affected by another person's eligibility in respect of the same deceased. Carried as a scope provision." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_21_12, and_assoc]

end rule_OAS_21_12

namespace rule_OAS_21_1_1

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_21_1_1.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_21_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The individual would otherwise have been entitled to the allowance as a result of the death of their spouse or common-law partner" = true ∧
    x.premise "The Minister is informed and satisfied that the individual has been convicted of first or second degree murder or manslaughter of that spouse or common-law partner" = true ∧
    x.performed "Despite section 21, an allowance under section 21 is not payable to an individual who would otherwise be entitled to it on the death of their spouse or common-law partner if the Minister is informed and satisfied that the individual has been convicted of the first or second degree murder or manslaughter of that spouse or common-law partner." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_21_1_1, and_assoc]

end rule_OAS_21_1_1

namespace rule_OAS_21_1_2A

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_21_1_2A.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_21_1_2A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual whose conviction is reversed, withdrawn or stayed" = true ∧
    x.premise "The conviction has been reversed, the charges have been withdrawn, or the proceedings were stayed and not recommenced within the required time" = true ∧
    x.premise "All rights of appeal have been exhausted" = true ∧
    x.premise "The Minister is informed and satisfied of the above" = true ∧
    x.defeats "21.1(1)" = false ∧
    x.candidate "If the Minister is informed and satisfied that the individual's conviction for first or second degree murder or manslaughter of their spouse or common-law partner has been reversed, the charges withdrawn, or the proceedings stayed and not recommenced in time, and all rights of appeal are exhausted, the entitlement under section 21 becomes payable as if subsection 21.1(1) had never applied." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_21_1_2A, and_assoc]

end rule_OAS_21_1_2A

namespace rule_OAS_21_1_2B

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_21_1_2B.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_21_1_2B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The conditions of subsection 21.1(2) are met" = true ∧
    x.defeats "21.1(4)" = false ∧
    x.performed "In the case described in subsection 21.1(2), any amount recovered from the person must be repaid." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_21_1_2B, and_assoc]

end rule_OAS_21_1_2B

namespace rule_OAS_21_1_3

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_21_1_3.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_21_1_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Conviction by a court outside Canada" = true ∧
    x.premise "The offence, if committed in Canada, would have constituted first or second degree murder or manslaughter" = true ∧
    x.invoked "If an individual has been convicted by a court outside Canada of an offence that would have been first or second degree murder or manslaughter in Canada, the Minister may deem that conviction to be such a conviction for section 21.1." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_21_1_3, and_assoc]

end rule_OAS_21_1_3

namespace rule_OAS_21_1_4A

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_21_1_4A.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_21_1_4A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The person has received an allowance referred to in section 21.1" = true ∧
    x.premise "The Minister is subsequently informed and satisfied that the person has been convicted of first or second degree murder or manslaughter of their spouse or common-law partner whose death would otherwise have resulted in the person having been entitled to that allowance" = true ∧
    x.candidate "A person who has received an allowance and of whom the Minister is later informed and satisfied that they were convicted of the first or second degree murder or manslaughter of the spouse or common-law partner whose death gave the entitlement is deemed not to have been entitled to it; the amount is a debt due to Her Majesty under section 37 (not encoded)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_21_1_4A, and_assoc]

end rule_OAS_21_1_4A

namespace rule_OAS_21_1_4B

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_21_1_4B.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_21_1_4B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The person is deemed under subsection 21.1(4) not to have been entitled" = true ∧
    x.performed "In the case described in subsection 21.1(4), the Minister must recover the amounts, including any paid before the date of conviction." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_21_1_4B, and_assoc]

end rule_OAS_21_1_4B

namespace rule_OAS_21_1_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_21_1_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For greater certainty, section 21.1 applies to any first or second degree murder or manslaughter conviction of which the Minister is informed before, on or after the section came into force." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_21_1_5, and_assoc]

end rule_OAS_21_1_5

namespace rule_OAS_21_1_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_21_1_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For section 21.1, first or second degree murder means murder within the meaning of section 231 of the Criminal Code, which is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_21_1_6, and_assoc]

end rule_OAS_21_1_6

namespace rule_OAS_21_1_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_21_1_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For section 21.1, manslaughter means manslaughter within the meaning of the Criminal Code, which is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_21_1_7, and_assoc]

end rule_OAS_21_1_7

namespace rule_OAS_21_1_8

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_21_1_8.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_21_1_8 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual convicted of manslaughter" = true ∧
    x.premise "Convicted of manslaughter" = true ∧
    x.premise "Released on the conditions prescribed in a probation order under paragraph 731(1)(a) of the Criminal Code" = true ∧
    x.defeats "21.1(1)" = false ∧
    x.defeats "21.1(4)" = false ∧
    x.candidate "Section 21.1 does not apply to an individual convicted of manslaughter who is released on the conditions of a probation order under paragraph 731(1)(a) of the Criminal Code (not encoded)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_21_1_8, and_assoc]

end rule_OAS_21_1_8

namespace rule_OAS_22_1_BCY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_1_BCY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 22, base calendar year has the same meaning as in section 10, which is outside the block (Part II)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_1_BCY, and_assoc]

end rule_OAS_22_1_BCY

namespace rule_OAS_22_1_CPP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_1_CPP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 22, the current payment period is the payment period in respect of which an application for an allowance is made under Part III." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_1_CPP, and_assoc]

end rule_OAS_22_1_CPP

namespace rule_OAS_22_1_INC

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_22_1_INC.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_1_INC x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Applies to benefits for months before July 1, 1999" = true ∧
    x.candidate "In section 22, income, for determining benefits under Part III for a month before July 1, 1999, means income calculated as prescribed by section 13, which is outside the block. For later months the s. 2 definition governs." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_1_INC, and_assoc]

end rule_OAS_22_1_INC

namespace rule_OAS_22_1_MIS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_1_MIS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The monthly income of a survivor in a current payment period is one-twelfth of the survivor's income for the base calendar year (the s. 2 meaning of income, or the 22(1) meaning for months before July 1, 1999)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_1_MIS, and_assoc]

end rule_OAS_22_1_MIS

namespace rule_OAS_22_1_MJI

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_22_1_MJI.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_1_MJI x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Except, for calculating the allowance to the pensioner's spouse or common-law partner under subsection (3), during the periods in paragraphs (a) and (b) of the definition, when the amount is 1/12 of the spouse's or common-law partner's income alone (OAS-22-1-MJI-SP)" = true ∧
    x.candidate "The monthly joint income of a pensioner and their spouse or common-law partner in a current payment period is 1/12 of the total of both of their incomes for the base calendar year. The spouse-only branch for the periods in paragraphs (a) and (b) is the rule OAS-22-1-MJI-SP." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_1_MJI, and_assoc]

end rule_OAS_22_1_MJI

namespace rule_OAS_22_1_MJI_SP

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_22_1_MJI_SP.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_1_MJI_SP x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Applies only for calculating the allowance under subsection 22(3)" = true ∧
    x.premise "(a) Months during which the pensioner is an incarcerated person described in subsection 5(3), exclusive of the first month of incarceration and the month of release; or" = true ∧
    x.premise "(b) Where a direction under subsection 19(8) for the spouse or common-law partner has not been cancelled under subsection 19(9), the months, exclusive of the first month, during which the spouse or common-law partner is not living with the pensioner in a dwelling maintained by one or the other of them" = true ∧
    x.candidate "For calculating the allowance to the pensioner's spouse or common-law partner under subsection 22(3), the monthly joint income is 1/12 of the spouse's or partner's income alone for the base calendar year during (a) the months the pensioner is an incarcerated person described in subsection 5(3) (not encoded), excluding the first month of incarceration and the month of release, or (b) where a direction under subsection 19(8) has not been cancelled under subsection 19(9), the months, excluding the first, in which the spouse or partner is not living with the pensioner in a dwelling maintained by either. The direction is made under OAS-19-8, a power rule, which a definition link cannot target; the link goes to OAS-19-9A, the rule that carries the direction to every later payment period." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_1_MJI_SP, and_assoc]

end rule_OAS_22_1_MJI_SP

namespace rule_OAS_22_1_PE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_1_PE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The pension equivalent, for a month in a payment quarter, is the full monthly pension payable for that month under section 7, not increased under subsection 7(5). Section 7 is outside the block: the pension equivalent is an input (pe) to the formulas." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_1_PE, and_assoc]

end rule_OAS_22_1_PE

namespace rule_OAS_22_1_RIS

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_22_1_RIS.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_1_RIS x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A is the monthly income of the survivor in the current payment period" = true ∧
    x.premise "B is four-thirds of the rounded pension equivalent times the survivor's special qualifying factor for the month, rounded up to the next higher multiple of four dollars where it is not one" = true ∧
    x.candidate "The residual income of the survivor for a month in a current payment period is A - B, where A is the monthly income of the survivor in the current payment period, and B is the product of four-thirds of the rounded pension equivalent and the survivor's special qualifying factor for the month, rounded, where it is not a multiple of four dollars, to the next higher multiple of four dollars. The rounding is not expressible in Expr: B enters the formula as the input thrV4up, already rounded, and the product and its rounding stay in this prose. The text prints the formula with no 'if any' floor at zero; it is encoded as printed, and a negative result is not given a meaning here." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_1_RIS, and_assoc]

end rule_OAS_22_1_RIS

namespace rule_OAS_22_1_RJI

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_22_1_RJI.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_1_RJI x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A is the monthly joint income of the pensioner and the spouse or common-law partner in the current payment period" = true ∧
    x.premise "B is four-thirds of the rounded pension equivalent times the spouse's or common-law partner's special qualifying factor for the month, rounded up to the next higher multiple of four dollars where it is not one" = true ∧
    x.candidate "The residual joint income of a pensioner and the pensioner's spouse or common-law partner for a month in a current payment period is A - B, where A is their monthly joint income in the current payment period and B is the product of four-thirds of the rounded pension equivalent and the spouse's or common-law partner's special qualifying factor for the month, rounded, where it is not a multiple of four dollars, to the next higher multiple of four dollars. The rounding is not expressible in Expr: B enters the formula as the input thrS4up, already rounded, and the product and its rounding stay in this prose. The text prints the formula with no 'if any' floor at zero; it is encoded as printed, and a negative result is not given a meaning here." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_1_RJI, and_assoc]

end rule_OAS_22_1_RJI

namespace rule_OAS_22_1_RPE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_1_RPE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The rounded pension equivalent is the pension equivalent rounded up to the next higher multiple of three dollars when it is not a multiple of three dollars. Rounding is not expressible in Expr; carried in prose." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_1_RPE, and_assoc]

end rule_OAS_22_1_RPE

namespace rule_OAS_22_1_RSE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_1_RSE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The rounded supplement equivalent is the supplement equivalent rounded up to the next higher multiple of one dollar when it is not a multiple of one dollar. Rounding is carried in prose. No operative provision of Part III was found to use the term." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_1_RSE, and_assoc]

end rule_OAS_22_1_RSE

namespace rule_OAS_22_1_SE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_1_SE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The supplement equivalent, for a month in a payment quarter, is the supplement that would be payable for that month under subsection 12(1), (1.1), (1.2), (2), (3) or (4) to a pensioner whose spouse or common-law partner is also a pensioner, where both have no income in the base calendar year and both receive a full pension. Section 12 is outside the block: the supplement equivalent is an input (se)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_1_SE, and_assoc]

end rule_OAS_22_1_SE

namespace rule_OAS_22_1_SES

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_1_SES x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The supplement equivalent for the survivor, for a month in a payment quarter, is the amount determined under subsection 22(4.1), (4.2), (4.3) or (4.4). A definition by cross-reference." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_1_SES, and_assoc]

end rule_OAS_22_1_SES

namespace rule_OAS_22_2

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_22_2.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "An application has been made and approved, or the requirement for an application has been waived, under Part III in respect of the spouse or common-law partner of the pensioner for the month" = true ∧
    x.premise "D is the residual joint income for the month rounded down to the next lower multiple of four dollars where it is not one" = true ∧
    x.defeats "Part II supplement amount" = false ∧
    x.candidate "Where, under Part III, an application has been made and approved or the requirement has been waived for the spouse or common-law partner of a pensioner for a month in a payment quarter, the supplement payable to the pensioner for that month, in place of the Part II amount, is [(A - B) x C] - D/4, where A is the supplement equivalent plus the full monthly pension for the month, B is the pensioner's monthly pension, C is the pensioner's special qualifying factor, and D is the residual joint income rounded down, where not a multiple of four dollars, to the next lower multiple of four dollars (input rjiR4down; the rounding is not expressible in Expr). The full monthly pension and the monthly pension are Part I quantities (inputs fmp and mp). The text prints the formula with no 'if any' floor at zero; it is encoded as printed, and a negative result is not given a meaning here. Carried as a definition of the supplement amount, by the computation convention." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_2, and_assoc]

end rule_OAS_22_2

namespace rule_OAS_22_2_1

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_22_2_1.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_2_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The pensioner is an incarcerated person described in subsection 5(3)" = true ∧
    x.premise "No pension may be paid for the month" = true ∧
    x.defeats "22(2)" = false ∧
    x.performed "No supplement under subsection 22(2) may be paid to an incarcerated person described in subsection 5(3) (not encoded) for any month for which no pension may be paid." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_2_1, and_assoc]

end rule_OAS_22_2_1

namespace rule_OAS_22_3_a

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_22_3_a.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_3_a x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "There is no monthly joint income of the pensioner and the spouse or common-law partner in the current payment period" = true ∧
    x.candidate "The allowance under section 19 for a month in a payment quarter to the spouse or common-law partner of a pensioner, where there is no monthly joint income in the current payment period, is the pension equivalent times the spouse's or partner's special qualifying factor plus the supplement equivalent times that factor. Carried as a definition of the amount, by the computation convention." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_3_a, and_assoc]

end rule_OAS_22_3_a

namespace rule_OAS_22_3_b

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_22_3_b.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_3_b x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The monthly joint income in the current payment period is equal to or less than four-thirds of the rounded pension equivalent times the spouse's or common-law partner's special qualifying factor, rounded up to the next higher multiple of four dollars where it is not one" = true ∧
    x.premise "E is the monthly joint income rounded down to the next lower multiple of four dollars where it is not one" = true ∧
    x.candidate "Where the monthly joint income in the current payment period is equal to or less than the threshold, the allowance is (A x B) + C, where A is the supplement equivalent, B is the spouse's or common-law partner's special qualifying factor, and C is the greater of zero and (D x B) - 3/4 E, D being the pension equivalent and E the monthly joint income rounded down, where not a multiple of four dollars, to the next lower multiple of four dollars. The threshold is four-thirds of the rounded pension equivalent times the spouse's or common-law partner's special qualifying factor, rounded up to the next higher multiple of four dollars; the rounding is not expressible in Expr, so the branch condition compares against that already-rounded product, and the formula takes the input mjiR4down (the monthly joint income already rounded down to a multiple of four dollars)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_3_b, and_assoc]

end rule_OAS_22_3_b

namespace rule_OAS_22_3_c

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_22_3_c.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_3_c x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The monthly joint income in the current payment period is more than four-thirds of the rounded pension equivalent times the spouse's or common-law partner's special qualifying factor, rounded up to the next higher multiple of four dollars where it is not one" = true ∧
    x.premise "C is the residual joint income rounded down to the next lower multiple of four dollars where it is not one" = true ∧
    x.candidate "Where the monthly joint income in the current payment period is more than the threshold, the allowance is (A x B) - C/4, where A is the supplement equivalent, B is the spouse's or common-law partner's special qualifying factor, and C is the residual joint income for the month rounded down, where not a multiple of four dollars, to the next lower multiple of four dollars. The threshold is four-thirds of the rounded pension equivalent times the spouse's or common-law partner's special qualifying factor, rounded up to the next higher multiple of four dollars; the rounding is not expressible in Expr, so the branch condition compares against that already-rounded product, and the formula takes the input rjiR4down (the residual joint income already rounded down to a multiple of four dollars). The text prints the formula with no 'if any' floor at zero; it is encoded as printed, and a negative result is not given a meaning here." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_3_c, and_assoc]

end rule_OAS_22_3_c

namespace rule_OAS_22_4_a

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_22_4_a.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_4_a x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "There is no monthly income of the survivor in the current payment period" = true ∧
    x.candidate "The allowance under section 21 for a month in a payment quarter to a survivor, where there is no monthly income of the survivor in the current payment period, is the pension equivalent times the survivor's special qualifying factor plus the supplement equivalent for the survivor times that factor. The text says 'the pension equivalent of the survivor'; the defined term is pension equivalent. Carried as a definition of the amount, by the computation convention." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_4_a, and_assoc]

end rule_OAS_22_4_a

namespace rule_OAS_22_4_b

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_22_4_b.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_4_b x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The monthly income of the survivor in the current payment period is equal to or less than four-thirds of the rounded pension equivalent times the survivor's special qualifying factor, rounded up to the next higher multiple of four dollars where it is not one" = true ∧
    x.premise "E is the monthly income of the survivor rounded down to the next lower multiple of four dollars where it is not one" = true ∧
    x.candidate "Where the monthly income of the survivor in the current payment period is equal to or less than the threshold, the allowance is (A x B) + C, where A is the supplement equivalent for the survivor, B is the survivor's special qualifying factor, and C is the greater of zero and (D x B) - 3/4 E, D being the pension equivalent and E the monthly income of the survivor rounded down, where not a multiple of four dollars, to the next lower multiple of four dollars. The threshold is four-thirds of the rounded pension equivalent times the survivor's special qualifying factor, rounded up to the next higher multiple of four dollars; the rounding is not expressible in Expr, so the branch condition compares against that already-rounded product, and the formula takes the input misR4down (the monthly income of the survivor already rounded down to a multiple of four dollars)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_4_b, and_assoc]

end rule_OAS_22_4_b

namespace rule_OAS_22_4_c

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_22_4_c.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_4_c x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The monthly income of the survivor in the current payment period is more than four-thirds of the rounded pension equivalent times the survivor's special qualifying factor, rounded up to the next higher multiple of four dollars where it is not one" = true ∧
    x.premise "C is the residual income of the survivor rounded down to the next lower multiple of two dollars where it is not one" = true ∧
    x.candidate "Where the monthly income of the survivor in the current payment period is more than the threshold, the allowance is (A x B) - C/2, where A is the supplement equivalent for the survivor, B is the survivor's special qualifying factor, and C is the residual income of the survivor for the month rounded down, where not a multiple of two dollars, to the next lower multiple of two dollars. The threshold is four-thirds of the rounded pension equivalent times the survivor's special qualifying factor, rounded up to the next higher multiple of four dollars; the rounding is not expressible in Expr, so the branch condition compares against that already-rounded product, and the formula takes the input risR2down (the residual income of the survivor already rounded down to a multiple of two dollars). The text prints the formula with no 'if any' floor at zero; it is encoded as printed, and a negative result is not given a meaning here." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_4_c, and_assoc]

end rule_OAS_22_4_c

namespace rule_OAS_22_4_1_a

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_22_4_1_a.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_4_1_a x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Months in the payment quarter commencing on April 1, 2005" = true ∧
    x.candidate "The supplement equivalent for the survivor is $454.09 for any month in the payment quarter beginning April 1, 2005." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_4_1_a, and_assoc]

end rule_OAS_22_4_1_a

namespace rule_OAS_22_4_1_b

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_22_4_1_b.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_4_1_b x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Months in the payment quarter commencing on January 1, 2006" = true ∧
    x.candidate "For any month in the payment quarter beginning January 1, 2006, the supplement equivalent for the survivor is the amount otherwise payable plus eighteen dollars." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_4_1_b, and_assoc]

end rule_OAS_22_4_1_b

namespace rule_OAS_22_4_1_c

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_22_4_1_c.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_4_1_c x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Months in the payment quarter commencing on January 1, 2007" = true ∧
    x.candidate "For any month in the payment quarter beginning January 1, 2007, the supplement equivalent for the survivor is the amount otherwise payable plus eighteen dollars." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_4_1_c, and_assoc]

end rule_OAS_22_4_1_c

namespace rule_OAS_22_4_2

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_22_4_2.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_4_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Payment quarters commencing after June 30, 2005" = true ∧
    x.premise "cpiRatio is the Consumer Price Index for the first adjustment quarter over the Consumer Price Index for the second adjustment quarter, both relating to the payment quarter" = true ∧
    x.defeats "22(4.1)(b)" = false ∧
    x.defeats "22(4.1)(c)" = false ∧
    x.candidate "Subject to paragraphs 22(4.1)(b) and (c), the supplement equivalent for the survivor for a month in a payment quarter beginning after June 30, 2005 is the amount for a month of the preceding three months times the ratio of the Consumer Price Index for the first adjustment quarter to that for the second adjustment quarter relating to the payment quarter. The ratio enters as the input cpiRatio; the index itself stays in prose." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_4_2, and_assoc]

end rule_OAS_22_4_2

namespace rule_OAS_22_4_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_4_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Despite subsection 22(4.2), the supplement equivalent for the survivor for a month in a payment quarter may not be less than the amount for a month of the preceding three months. Encoded as the greater of the indexed amount and the preceding amount: the reading of 'may not be less than' as a floor on the (4.2) product." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_4_3, and_assoc]

end rule_OAS_22_4_3

namespace rule_OAS_22_4_4

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_22_4_4.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_4_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The Consumer Price Index for the first adjustment quarter is lower than the Consumer Price Index for the second adjustment quarter" = true ∧
    x.defeats "22(4.2)" = false ∧
    x.candidate "If, for a payment quarter, the Consumer Price Index for the first adjustment quarter is lower than for the second, no adjustment under subsection 22(4.2) is made for that quarter, nor for any later quarter until the index for a later first adjustment quarter is higher than the index for the second adjustment quarter of the quarter of the decline; that second adjustment quarter is then deemed to be the second adjustment quarter of the later quarter. Carried in prose." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_4_4, and_assoc]

end rule_OAS_22_4_4

namespace rule_OAS_22_5

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_22_5.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the pensioner whose spouse's or common-law partner's allowance is suspended or terminated" = true ∧
    x.premise "The allowance payable to the spouse or common-law partner under Part III is suspended or terminated for the month" = true ∧
    x.invoked "Where the allowance payable to the spouse or common-law partner of a pensioner is suspended or terminated for a month, the pensioner may, despite subsection 22(2), be paid the Part II supplement for that month. Part II is outside the block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_5, and_assoc]

end rule_OAS_22_5

namespace rule_OAS_22_6

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_22_6.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the pensioner whose couple's Part III amounts fall short of the Part II supplement" = true ∧
    x.premise "By reason of the monthly joint income, the allowance payable to the spouse or common-law partner plus the Part III supplement payable to the pensioner for the month is less than the Part II supplement" = true ∧
    x.invoked "Where, by reason of the monthly joint income, the allowance to the spouse or common-law partner plus the supplement to the pensioner under Part III for a month is less than the Part II supplement, the pensioner may, despite subsection 22(2), be paid the Part II supplement minus the allowance, if any, payable to the spouse or partner for that month. The Part II supplement is an input (supPartII). The words 'if any' qualify the allowance, which may be nil (allowS is then zero); they are not a floor on the result, so the subtraction is encoded without a floor. The branch condition keeps the result positive whenever the Part III supplement is not negative." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_6, and_assoc]

end rule_OAS_22_6

namespace rule_OAS_22_7

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_22_7.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_7 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Applies for the purposes of subsections 22(5) and (6)" = true ∧
    x.candidate "For subsections 22(5) and (6), an application made and approved under Part III is deemed made and approved under Part II." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_7, and_assoc]

end rule_OAS_22_7

namespace rule_OAS_22_1_1

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_22_1_1.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Months in a payment quarter beginning after June 30, 2011" = true ∧
    x.premise "The pensioner is a pensioner referred to in subsection 22(2)" = true ∧
    x.candidate "The amount that may be added to the supplement payable under subsection 22(2) to a pensioner for a month in a payment quarter beginning after June 30, 2011 is A x B - C/4, where A is $35 and B is the pensioner's special qualifying factor. The printed A ($35) is A for the July to September 2011 quarter only; after that quarter A is set by subsection 22.1(4). The formula does not compose that, so as encoded it gives the amount for the July to September 2011 quarter. C is the rounded amount (input cR4down) defined in the companion rule. The text prints the formula with no 'if any' floor at zero; it is encoded as printed, and a negative result is not given a meaning here." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_1_1, and_assoc]

end rule_OAS_22_1_1

namespace rule_OAS_22_1_1_C

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_22_1_1_C.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_1_1_C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "C is rounded down to the next lower multiple of four dollars where it is not one" = true ∧
    x.candidate "C before rounding is 1/24 of the aggregate of the incomes of the pensioner and the spouse or common-law partner for the base calendar year in excess of $4,000; it is then rounded down, where not a multiple of four dollars, to the next lower multiple of four dollars. The formula carries the unrounded C; the rounding is not expressible in Expr and the payment rule takes the rounded C as the input cR4down. Base calendar year is defined in s. 22(1) for s. 22 and in s. 10 for Part II; s. 22.1 has no definition of its own, and the link records the reading that it uses the same meaning." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_1_1_C, and_assoc]

end rule_OAS_22_1_1_C

namespace rule_OAS_22_1_2

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_22_1_2.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Months in a payment quarter beginning after June 30, 2011" = true ∧
    x.premise "The spouse or common-law partner is one referred to in subsection 22(3)" = true ∧
    x.candidate "The amount that may be added to the allowance payable under subsection 22(3) to a spouse or common-law partner for a month in a payment quarter beginning after June 30, 2011 is A x B - C/4, where A is $35 and B is the spouse's or common-law partner's special qualifying factor. The printed A ($35) is A for the July to September 2011 quarter only; after that quarter A is set by subsection 22.1(4). The formula does not compose that, so as encoded it gives the amount for the July to September 2011 quarter. C is the rounded amount (input cR4down) defined in the companion rule. The text prints the formula with no 'if any' floor at zero; it is encoded as printed, and a negative result is not given a meaning here." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_1_2, and_assoc]

end rule_OAS_22_1_2

namespace rule_OAS_22_1_2_C

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_22_1_2_C.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_1_2_C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "C is rounded down to the next lower multiple of four dollars where it is not one" = true ∧
    x.candidate "C before rounding is 1/24 of the aggregate of the incomes of the pensioner and the spouse or common-law partner for the base calendar year in excess of $4,000; it is then rounded down, where not a multiple of four dollars, to the next lower multiple of four dollars. The formula carries the unrounded C; the rounding is not expressible in Expr and the payment rule takes the rounded C as the input cR4down. Base calendar year is defined in s. 22(1) for s. 22 and in s. 10 for Part II; s. 22.1 has no definition of its own, and the link records the reading that it uses the same meaning." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_1_2_C, and_assoc]

end rule_OAS_22_1_2_C

namespace rule_OAS_22_1_3

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_22_1_3.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_1_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Months in a payment quarter beginning after June 30, 2011" = true ∧
    x.premise "The survivor is one referred to in subsection 22(4)" = true ∧
    x.candidate "The amount that may be added to the allowance payable under subsection 22(4) to a survivor for a month in a payment quarter beginning after June 30, 2011 is A x B - C/4, where A is $50 and B is the survivor's special qualifying factor. The printed A ($50) is A for the July to September 2011 quarter only; after that quarter A is set by subsection 22.1(4) and, for the quarter beginning July 1, 2016, subsection 22.1(3.1). The formula does not compose that, so as encoded it gives the amount for the July to September 2011 quarter. C is the rounded amount (input cR4down) defined in the companion rule. The text prints the formula with no 'if any' floor at zero; it is encoded as printed, and a negative result is not given a meaning here." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_1_3, and_assoc]

end rule_OAS_22_1_3

namespace rule_OAS_22_1_3_C

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_22_1_3_C.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_1_3_C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "C is rounded down to the next lower multiple of four dollars where it is not one" = true ∧
    x.candidate "C before rounding is 1/12 of the survivor's income for the base calendar year in excess of $2,000; it is then rounded down, where not a multiple of four dollars, to the next lower multiple of four dollars. The formula carries the unrounded C; the rounding is not expressible in Expr and the payment rule takes the rounded C as the input cR4down. Base calendar year is defined in s. 22(1) for s. 22 and in s. 10 for Part II; s. 22.1 has no definition of its own, and the link records the reading that it uses the same meaning." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_1_3_C, and_assoc]

end rule_OAS_22_1_3_C

namespace rule_OAS_22_1_3_1

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_22_1_3_1.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_1_3_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Months in the payment quarter beginning on July 1, 2016" = true ∧
    x.candidate "For any month in the payment quarter beginning July 1, 2016, the A amount of subsection 22.1(3) is the amount otherwise determined for A plus $78.92. No override edge runs from this subsection to 22.1(3): the text carries no override words for one." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_1_3_1, and_assoc]

end rule_OAS_22_1_3_1

namespace rule_OAS_22_1_4

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_22_1_4.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_1_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Payment quarters beginning after September 30, 2011" = true ∧
    x.premise "cpiRatio is the Consumer Price Index for the first adjustment quarter over the Consumer Price Index for the second adjustment quarter, both relating to the payment quarter" = true ∧
    x.defeats "22.1(3.1)" = false ∧
    x.candidate "Subject to subsection 22.1(3.1), for months in a payment quarter beginning after September 30, 2011, A in subsections 22.1(1) to (3) is the A for a month of the preceding three months times the ratio of the Consumer Price Index for the first adjustment quarter to that for the second adjustment quarter relating to the payment quarter. The ratio enters as the input cpiRatio; the index itself stays in prose. Its only override words are 'Subject to subsection (3.1)'. No override edge runs from this subsection to 22.1(1), (2) or (3): the text carries no override words for one." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_1_4, and_assoc]

end rule_OAS_22_1_4

namespace rule_OAS_22_1_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_1_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Despite subsection 22.1(4), A for a month in a payment quarter may not be less than A for a month of the preceding three months. Encoded as the greater of the indexed amount and the preceding amount." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_1_5, and_assoc]

end rule_OAS_22_1_5

namespace rule_OAS_22_1_6

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_22_1_6.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_22_1_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The Consumer Price Index for the first adjustment quarter is lower than the Consumer Price Index for the second adjustment quarter" = true ∧
    x.defeats "22.1(4)" = false ∧
    x.candidate "If, for a payment quarter, the Consumer Price Index for the first adjustment quarter is lower than for the second, no adjustment to A under subsection 22.1(4) is made for that quarter, nor for any later quarter until the index for a later first adjustment quarter is higher than the index for the second adjustment quarter of the quarter of the decline; that second adjustment quarter is then deemed to be the second adjustment quarter of the later quarter. Carried in prose." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_22_1_6, and_assoc]

end rule_OAS_22_1_6

namespace rule_OAS_23_1

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_23_1.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_23_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Where the application is approved after the last day of the month in which it was received, the approval may be effective as of an earlier date prescribed by regulation, not before the day the application was received" = true ∧
    x.performed "Payment of an allowance under Part III must begin in the first month after the application is approved; where approval comes after the last day of the month of receipt, the approval may be effective as of an earlier date, not before the day of receipt, as prescribed by regulation (not encoded)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_23_1, and_assoc]

end rule_OAS_23_1

namespace rule_OAS_23_1_1

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_23_1_1.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_23_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The requirement for an application has been waived under Part III" = true ∧
    x.performed "Where the application requirement has been waived, payment of the allowance must not begin more than eleven months before the month of the waiver." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_23_1_1, and_assoc]

end rule_OAS_23_1_1

namespace rule_OAS_23_2

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_23_2.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_23_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The person attained the age of sixty years before the day the application was received" = true ∧
    x.premise "Not before the later of (a) one year before the day the application was received and (b) the day the person attained sixty years of age" = true ∧
    x.invoked "Despite subsection 23(1), where the applicant attained sixty years of age before the day the application was received, the approval may be effective as of an earlier day prescribed by regulation, not before the later of one year before the day of receipt and the day the person attained sixty." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_23_2, and_assoc]

end rule_OAS_23_2

namespace rule_OAS_23_3

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_23_3.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_23_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The applicant is a person described in paragraph 19(6)(f) or 21(9)(d)" = true ∧
    x.premise "The application is approved while the person is incarcerated" = true ∧
    x.premise "(a) The person has notified the Minister in writing before or after their release" = true ∧
    x.premise "(b) The person continues to be eligible for an allowance" = true ∧
    x.performed "Despite subsections 23(1) and (1.1), if the application of a person described in paragraph 19(6)(f) or 21(9)(d) is approved while the person is incarcerated, payment must begin for the month of release, but only if the person has notified the Minister in writing and continues to be eligible." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_23_3, and_assoc]

end rule_OAS_23_3

namespace rule_OAS_24_1A

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_24_1A.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_24_1A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "An application has been received under subsection 19(4) or 21(4), or the requirement has been waived under subsection 19(4.1) or 21(5.1)" = true ∧
    x.performed "Without delay after receiving an application under subsection 19(4) or 21(4), or after waiving the requirement under subsection 19(4.1) or 21(5.1), the Minister must consider whether the applicant is entitled to be paid an allowance. Only the body s. 24 is encoded; a second s. 24 in the not-in-force amendments is a gap." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_24_1A, and_assoc]

end rule_OAS_24_1A

namespace rule_OAS_24_1B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_24_1B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.invoked "The Minister may approve payment of an allowance and fix the amount of benefits that may be paid, or may determine that no allowance may be paid." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_24_1B, and_assoc]

end rule_OAS_24_1B

namespace rule_OAS_24_2

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_24_2.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_24_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The applicant requests particulars of the basis on which the amount was fixed, or the Minister determines that no allowance may be paid" = true ∧
    x.performed "Where an applicant requests the particulars of the basis on which the amount was fixed, or the Minister determines that no allowance may be paid, the Minister must forthwith notify the applicants or applicant in writing of the basis, or of the decision and the reasons for it." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_24_2, and_assoc]

end rule_OAS_24_2

namespace rule_OAS_25

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_25.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_25 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Carve-out: where payment is approved after the end of the first month for which it may be made, payments for the month of approval and earlier months may be made at the end of that month or of the following month" = true ∧
    x.performed "Payment of an allowance for any month must be made in arrears at the end of the month; where payment for a payment period is approved after the end of the first month for which it may be paid, payments for the month of approval and earlier months may be made at the end of that month or of the next month." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_25, and_assoc]

end rule_OAS_25

namespace rule_OAS_26_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_26_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "sections 6, 14, 15 and 18" = false ∧
    x.candidate "Sections 6, 14, 15 and 18 apply, with the modifications the circumstances require, to an allowance under Part III and to any application, or waiver of the requirement for an application, for an allowance. Carried as a gate importing Part I and Part II provisions, which are outside the block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_26_1, and_assoc]

end rule_OAS_26_1

namespace rule_OAS_26_1_1

abbrev CaseFacts := Findings (OasAllowCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasAllowance.rule_OAS_26_1_1.oasAllowCond.any (evalOasAllowCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_26_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The information required under subsections 14(1) and 15(1) and (2) has already been submitted to or filed with the Minister for an application for a supplement under Part II" = true ∧
    x.invoked "For greater certainty, the Minister may waive the requirements of subsections 14(1) and 15(1) and (2) for an application for an allowance if the information has already been submitted or filed for a Part II supplement application. Those subsections are outside the block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_26_1_1, and_assoc]

end rule_OAS_26_1_1

namespace rule_OAS_26_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasAllowance.rule_OAS_26_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "subsection 11(2) and sections 16 to 18" = false ∧
    x.candidate "Subsection 11(2) and sections 16 to 18 apply, with the modifications the circumstances require, to the supplement payable to the pensioner under subsection 22(2). Carried as a gate importing Part II provisions, which are outside the block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasAllowance.rule_OAS_26_2, and_assoc]

end rule_OAS_26_2

end CaLaw.Semantics.NextOtherOasAllowance
