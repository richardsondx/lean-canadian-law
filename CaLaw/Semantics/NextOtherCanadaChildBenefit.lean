import CaLaw.Rules.CanadaChildBenefit
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherCanadaChildBenefit
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_ITA_122_6_AI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_6_AI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "sums income for the year of the individual and of the person who was the individual's cohabiting spouse or common-law partner at the end of the year (if any)" = true ∧
    x.premise "(a) excludes inclusions under para. 56(1)(q.1), s. 56(6), gains on dispositions to which s. 79 applies, and gains described in s. 40(3.21)" = true ∧
    x.premise "(b) excludes deductions under para. 20(1)(ww) or para. 60(y) or (z)" = true ∧
    x.candidate "In Subdivision a.1, “adjusted income” of an individual for a taxation year means the total of the income for the year of the individual and of the person who was the individual's cohabiting spouse or common-law partner at the end of the year, both computed as if no amount were (a) included under para. 56(1)(q.1), s. 56(6), s. 79 (disposition gain), or s. 40(3.21), or (b) deductible under para. 20(1)(ww) or para. 60(y) or (z). The typed formula sums the two adjusted income inputs (incSpouse = 0 if none); external income-computation provisions (ss. 3, 20(1)(ww), 40(3.21), 56(1)(q.1), 56(6), 60(y)-(z), 79) are outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_6_AI, and_assoc]

end rule_ITA_122_6_AI

namespace rule_ITA_122_6_BTY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_6_BTY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) month is in the first 6 months of a calendar year -> taxation year ended December 31 of the second preceding calendar year" = true ∧
    x.premise "(b) month is in the last 6 months of a calendar year -> taxation year ended December 31 of the preceding calendar year" = true ∧
    x.candidate "In Subdivision a.1, “base taxation year” in relation to a month means (a) for any of the first 6 months of a calendar year (January to June), the taxation year that ended on December 31 of the second preceding calendar year, and (b) for any of the last 6 months of a calendar year (July to December), the taxation year that ended on December 31 of the preceding calendar year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_6_BTY, and_assoc]

end rule_ITA_122_6_BTY

namespace rule_ITA_122_6_COHAB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_6_COHAB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "is the individual's spouse or common-law partner at that time" = true ∧
    x.premise "is not living separate and apart from the individual at that time" = true ∧
    x.premise "living separate and apart requires breakdown of marriage or common-law partnership for a period of at least 90 days that includes that time" = true ∧
    x.candidate "In Subdivision a.1, “cohabiting spouse or common-law partner” of an individual at any time means the person who at that time is the individual's spouse or common-law partner and is not living separate and apart from the individual; a person is not considered to be living separate and apart unless they were living separate and apart at that time because of a breakdown of their marriage or common-law partnership for a period of at least 90 days that includes that time. Act-level definitions of 'spouse' and 'common-law partner' (s. 248(1)) are outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_6_COHAB, and_assoc]

end rule_ITA_122_6_COHAB

namespace rule_ITA_122_6_EI

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_6_EI.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_6_EI x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) resides with the qualified dependant" = true ∧
    x.premise "(b) is a parent of the qualified dependant who (i) primarily fulfils care and upbringing and is not a shared-custody parent, or (ii) is a shared-custody parent" = true ∧
    x.premise "(c) is resident in Canada, or is the cohabiting spouse/partner of a s. 250(1) deemed full-year resident and was resident in Canada in any preceding taxation year" = true ∧
    x.premise "(d) is not described in paragraph 149(1)(a) or 149(1)(b)" = true ∧
    x.premise "(e) the person or their cohabiting spouse/partner is a Canadian citizen, IRPA s. 2(1) permanent resident, IRPA temporary resident resident in Canada throughout the preceding 18-month period (FR also names temporary resident permit holders), IRPA protected person, determined before that time to be a member of a class defined in the Humanitarian Designated Classes Regulations made under the Immigration Act, or an Indian under the Indian Act" = true ∧
    x.premise "(f)-(g) where the qualified dependant resides with the female parent, the female parent is presumed primary caregiver except in prescribed circumstances" = true ∧
    x.premise "(h) prescribed factors shall be considered in determining what constitutes care and upbringing" = true ∧
    x.premise "(i) an individual shall not fail to qualify as a s. 252 parent solely because of receipt of social assistance under a program of Canada, a province, or a CSA Act s. 2 Indigenous governing body for the dependant's benefit" = true ∧
    x.candidate "In Subdivision a.1, “eligible individual” in respect of a qualified dependant at any time means a person who at that time: (a) resides with the qualified dependant; (b) is a parent who (i) primarily fulfils care and upbringing and is not a shared-custody parent, or (ii) is a shared-custody parent; (c) is resident in Canada (or, if cohabiting spouse/partner of a s. 250(1) deemed resident throughout the year, was resident in Canada in any preceding taxation year); (d) is not described in para. 149(1)(a) or (b); and (e) is, or has a cohabiting spouse/partner who is, a Canadian citizen, IRPA permanent resident, IRPA temporary resident resident in Canada throughout the preceding 18 months (French para. (e)(ii) also explicitly adds 'ou titulaire d’un permis de séjour temporaire' [temporary resident permit holder]), IRPA protected person, a person determined before that time to be a member of a class defined in the Humanitarian Designated Classes Regulations made under the Immigration Act, or an Indian under the Indian Act. Interpretive rules (f)-(i): female-parent primary-caregiver presumption unless prescribed circumstances apply; prescribed care-and-upbringing factors; an individual shall not fail to qualify as a parent under s. 252 solely because of receipt of federal, provincial, or Indigenous governing body social assistance for the dependant's benefit. External statutes (IRPA, Indian Act, CSA Act, ITA ss. 149(1), 250(1)) and Income Tax Regulations are outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_6_EI, and_assoc]

end rule_ITA_122_6_EI

namespace rule_ITA_122_6_QD

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_6_QD.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_6_QD x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) has not attained the age of 18 years at that time" = true ∧
    x.premise "(b) no amount was deducted in respect of the person under s. 118(1) B(a) by their spouse or common-law partner for the base taxation year for that month" = true ∧
    x.premise "(c) no special allowance under the Children's Special Allowances Act is payable in respect of the person for that month" = true ∧
    x.candidate "In Subdivision a.1, “qualified dependant” at any time means a person who at that time (a) has not attained the age of 18 years, (b) is not a person in respect of whom an amount was deducted under para. (a) of B in s. 118(1) by their spouse or common-law partner for the base taxation year in relation to that month, and (c) is not a person in respect of whom a special allowance under the Children's Special Allowances Act is payable for that month. Section 118(1) and the Children's Special Allowances Act are outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_6_QD, and_assoc]

end rule_ITA_122_6_QD

namespace rule_ITA_122_6_ROI

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_6_ROI.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_6_ROI x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) resident in Canada throughout the year -> Part I return of income filed or required to be filed, excluding returns under s. 70(2), s. 104(23), para. 128(2)(e), or s. 150(4)" = true ∧
    x.premise "(b) in any other case -> prescribed form containing prescribed information filed with the Minister" = true ∧
    x.candidate "In Subdivision a.1, “return of income” filed by an individual for a taxation year means (a) where resident in Canada throughout the year, the individual's Part I return of income filed or required to be filed (excluding returns under ss. 70(2), 104(23), para. 128(2)(e), or s. 150(4)), and (b) in any other case, a prescribed form containing prescribed information filed with the Minister. Excluded return provisions and prescribed forms are outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_6_ROI, and_assoc]

end rule_ITA_122_6_ROI

namespace rule_ITA_122_6_SCP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_6_SCP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the para. (f) presumption in the definition of 'eligible individual' does not apply in respect of the qualified dependant" = true ∧
    x.premise "individual is one of the two parents of the qualified dependant" = true ∧
    x.premise "(a) the two parents are not cohabiting spouses or common-law partners of each other at that time" = true ∧
    x.premise "(b) each resides with the qualified dependant either (i) at least 40% of the time in that month or (ii) on an approximately equal basis" = true ∧
    x.premise "(c) each primarily fulfils responsibility for care and upbringing when residing with the qualified dependant, considering prescribed factors" = true ∧
    x.candidate "In Subdivision a.1, “shared-custody parent” in respect of a qualified dependant at a particular time means, where the female-parent presumption in para. (f) of “eligible individual” does not apply, an individual who is one of the two parents of the qualified dependant who (a) are not cohabiting spouses or common-law partners of each other at that time, (b) reside with the qualified dependant either (i) at least 40% of the time in that month or (ii) on an approximately equal basis, and (c) primarily fulfil care and upbringing when residing with the dependant, determined considering prescribed factors. Prescribed factors in the Income Tax Regulations are outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_6_SCP, and_assoc]

end rule_ITA_122_6_SCP

namespace rule_ITA_252_1_CHILD

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_252_1_CHILD x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "applies throughout the Income Tax Act as a non-exhaustive extension of 'child of a taxpayer'" = true ∧
    x.premise "includes (a) legal parent, (b) wholly dependent with custody and control (or immediately before age 19), (c) child of spouse/common-law partner, (e) spouse/common-law partner of child" = true ∧
    x.candidate "Act-wide inclusive extension of “child” of a taxpayer: includes (a) a person of whom the taxpayer is the legal parent, (b) a person wholly dependent on the taxpayer for support of whom the taxpayer has (or immediately before age 19 had), in law or in fact, custody and control, (c) a child of the taxpayer's spouse or common-law partner, and (e) a spouse or common-law partner of a child of the taxpayer (para. (d) repealed). Act-level definitions of 'spouse' and 'common-law partner' are outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_252_1_CHILD, and_assoc]

end rule_ITA_252_1_CHILD

namespace rule_ITA_252_2A_PARENT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_252_2A_PARENT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "applies throughout the Income Tax Act as a non-exhaustive extension of 'parent of a taxpayer'" = true ∧
    x.premise "includes (i) person whose child the taxpayer is, (ii) person whose child the taxpayer previously was under s. 252(1)(b), (iii) parent of taxpayer's spouse or common-law partner" = true ∧
    x.candidate "Act-wide inclusive extension of “parent” of a taxpayer: includes a person (i) whose child the taxpayer is, (ii) whose child the taxpayer had previously been within the meaning of para. 252(1)(b), or (iii) who is a parent of the taxpayer's spouse or common-law partner." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_252_2A_PARENT, and_assoc]

end rule_ITA_252_2A_PARENT

namespace rule_ITA_257

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_257 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "an amount or number is required under the Income Tax Act to be determined or calculated by or in accordance with an algebraic formula" = true ∧
    x.premise "no specific provision provides otherwise" = true ∧
    x.premise "the calculated result would, but for s. 257, be a negative amount or number" = true ∧
    x.defeats "any specific provision of this Act providing otherwise" = false ∧
    x.candidate "Act-wide negative-formula floor: except as specifically otherwise provided, where an amount or number required under the Income Tax Act to be determined or calculated by an algebraic formula would otherwise be negative, it is deemed to be nil ($0). Governs the algebraic formulas E − Q (A), N − O (M), and (A/B) − 1 in s. 122.61, ensuring each sub-formula is floored at zero before A and M are summed in (A + M) / 12." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_257, and_assoc]

end rule_ITA_257

namespace rule_ITA_122_61_1

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "person has filed a return of income for the base taxation year" = true ∧
    x.premise "if the Minister so demands, the person's cohabiting spouse or common-law partner at the end of the base taxation year has also filed a return of income for that year" = true ∧
    x.premise "month is a month in relation to which that taxation year is the base taxation year" = true ∧
    x.candidate "Deemed monthly Canada Child Benefit overpayment: if a person (and, if demanded by the Minister, their cohabiting spouse or common-law partner at year-end) has filed a return of income for a taxation year, an overpayment on account of Part I liability is deemed to have arisen during a month for which that year is the base taxation year, equal to (A + M) / 12, where A = E − Q (base CCB) and M = N − O (Child Disability Benefit). Carried as kind 'definition' (statutory deeming/computation). Note: s. 122.61(1) writes bare algebraic subtractions E − Q and N − O in both English and French because ITA s. 257 (encoded as ITA-257 in this block) deems any negative algebraic formula result to be nil before valA and valM are summed." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1, and_assoc]

end rule_ITA_122_61_1

namespace rule_ITA_122_61_1_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "valE is the annual maximum benefit under description E" = true ∧
    x.premise "valQ is the applicable annual income-tested reduction under description Q" = true ∧
    x.premise "any negative result is deemed nil by ITA s. 257 (ITA-257) before summing into (A + M) / 12" = true ∧
    x.candidate "Component A of the subsection 122.61(1) CCB formula: A = E − Q (maximum annual base benefit minus income-tested reduction). Encoded as printed bare subtraction matching s. 122.61(1) verbatim; ITA s. 257 (linked as ITA-257) deems any negative result of this algebraic formula to be nil before summing with M in (A + M) / 12." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_A, and_assoc]

end rule_ITA_122_61_1_A

namespace rule_ITA_122_61_1_E

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_E x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "nUnder6 is the number of qualified dependants for whom the person was an eligible individual at the beginning of the month who have not reached age 6 at the beginning of the month" = true ∧
    x.premise "nAge6To17 is the number of other qualified dependants (age 6 to 17) for whom the person was an eligible individual at the beginning of the month" = true ∧
    x.candidate "Component E of the subsection 122.61(1) CCB formula (statutory base amounts before s. 122.61(5) annual CPI indexation): $6,400 per qualified dependant under age 6 at the beginning of the month plus $5,400 per other qualified dependant (ages 6 to 17) in respect of whom the person was an eligible individual at the beginning of the month." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_E, and_assoc]

end rule_ITA_122_61_1_E

namespace rule_ITA_122_61_1_Q_LOW

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_Q_LOW x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "person's adjusted income for the base taxation year is less than or equal to $30,000" = true ∧
    x.candidate "Component Q paragraph (a) of subsection 122.61(1): if the person's adjusted income for the base taxation year is less than or equal to $30,000 (base threshold before s. 122.61(5) indexation), Q is nil ($0)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_Q_LOW, and_assoc]

end rule_ITA_122_61_1_Q_LOW

namespace rule_ITA_122_61_1_Q_MID_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_Q_MID_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "adjusted income for the year > $30,000 and <= $65,000" = true ∧
    x.premise "at the beginning of the month, eligible individual in respect of only 1 qualified dependant" = true ∧
    x.candidate "Component Q subparagraph (b)(i) of subsection 122.61(1): if adjusted income is greater than $30,000 and less than or equal to $65,000 and the person is an eligible individual for only 1 qualified dependant, Q is 7% of adjusted income in excess of $30,000." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_Q_MID_1, and_assoc]

end rule_ITA_122_61_1_Q_MID_1

namespace rule_ITA_122_61_1_Q_MID_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_Q_MID_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "adjusted income for the year > $30,000 and <= $65,000" = true ∧
    x.premise "at the beginning of the month, eligible individual in respect of only 2 qualified dependants" = true ∧
    x.candidate "Component Q subparagraph (b)(ii) of subsection 122.61(1): if adjusted income is greater than $30,000 and less than or equal to $65,000 and the person is an eligible individual for only 2 qualified dependants, Q is 13.5% of adjusted income in excess of $30,000." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_Q_MID_2, and_assoc]

end rule_ITA_122_61_1_Q_MID_2

namespace rule_ITA_122_61_1_Q_MID_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_Q_MID_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "adjusted income for the year > $30,000 and <= $65,000" = true ∧
    x.premise "at the beginning of the month, eligible individual in respect of only 3 qualified dependants" = true ∧
    x.candidate "Component Q subparagraph (b)(iii) of subsection 122.61(1): if adjusted income is greater than $30,000 and less than or equal to $65,000 and the person is an eligible individual for only 3 qualified dependants, Q is 19% of adjusted income in excess of $30,000." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_Q_MID_3, and_assoc]

end rule_ITA_122_61_1_Q_MID_3

namespace rule_ITA_122_61_1_Q_MID_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_Q_MID_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "adjusted income for the year > $30,000 and <= $65,000" = true ∧
    x.premise "at the beginning of the month, eligible individual in respect of more than 3 qualified dependants" = true ∧
    x.candidate "Component Q subparagraph (b)(iv) of subsection 122.61(1): if adjusted income is greater than $30,000 and less than or equal to $65,000 and the person is an eligible individual for more than 3 qualified dependants, Q is 23% of adjusted income in excess of $30,000." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_Q_MID_4, and_assoc]

end rule_ITA_122_61_1_Q_MID_4

namespace rule_ITA_122_61_1_Q_HIGH_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_Q_HIGH_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "adjusted income for the year > $65,000" = true ∧
    x.premise "at the beginning of the month, eligible individual in respect of only 1 qualified dependant" = true ∧
    x.candidate "Component Q subparagraph (c)(i) of subsection 122.61(1): if adjusted income is greater than $65,000 and the person is an eligible individual for only 1 qualified dependant, Q is $2,450 plus 3.2% of adjusted income in excess of $65,000." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_Q_HIGH_1, and_assoc]

end rule_ITA_122_61_1_Q_HIGH_1

namespace rule_ITA_122_61_1_Q_HIGH_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_Q_HIGH_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "adjusted income for the year > $65,000" = true ∧
    x.premise "at the beginning of the month, eligible individual in respect of only 2 qualified dependants" = true ∧
    x.candidate "Component Q subparagraph (c)(ii) of subsection 122.61(1): if adjusted income is greater than $65,000 and the person is an eligible individual for only 2 qualified dependants, Q is $4,725 plus 5.7% of adjusted income in excess of $65,000." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_Q_HIGH_2, and_assoc]

end rule_ITA_122_61_1_Q_HIGH_2

namespace rule_ITA_122_61_1_Q_HIGH_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_Q_HIGH_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "adjusted income for the year > $65,000" = true ∧
    x.premise "at the beginning of the month, eligible individual in respect of only 3 qualified dependants" = true ∧
    x.candidate "Component Q subparagraph (c)(iii) of subsection 122.61(1): if adjusted income is greater than $65,000 and the person is an eligible individual for only 3 qualified dependants, Q is $6,650 plus 8% of adjusted income in excess of $65,000." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_Q_HIGH_3, and_assoc]

end rule_ITA_122_61_1_Q_HIGH_3

namespace rule_ITA_122_61_1_Q_HIGH_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_Q_HIGH_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "adjusted income for the year > $65,000" = true ∧
    x.premise "at the beginning of the month, eligible individual in respect of more than 3 qualified dependants" = true ∧
    x.candidate "Component Q subparagraph (c)(iv) of subsection 122.61(1): if adjusted income is greater than $65,000 and the person is an eligible individual for more than 3 qualified dependants, Q is $8,050 plus 9.5% of adjusted income in excess of $65,000." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_Q_HIGH_4, and_assoc]

end rule_ITA_122_61_1_Q_HIGH_4

namespace rule_ITA_122_61_1_M

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_M x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "valN is the annual maximum Child Disability Benefit under description N" = true ∧
    x.premise "valO is the applicable Child Disability Benefit phase-out under description O" = true ∧
    x.premise "any negative result is deemed nil by ITA s. 257 (ITA-257) before summing into (A + M) / 12" = true ∧
    x.candidate "Component M of subsection 122.61(1) (Child Disability Benefit annual entitlement): M = N − O. Encoded as printed bare subtraction matching s. 122.61(1) verbatim; ITA s. 257 (linked as ITA-257) deems any negative result of this algebraic formula to be nil before summing with A in (A + M) / 12 (preventing a phased-out CDB from clawing back base CCB)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_M, and_assoc]

end rule_ITA_122_61_1_M

namespace rule_ITA_122_61_1_N

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_N x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "nDisabled is the number of qualified dependants for whom (a) an amount may be deducted under s. 118.3 for the taxation year including the month and (b) the person is an eligible individual at the beginning of the month" = true ∧
    x.candidate "Component N of subsection 122.61(1): $2,730 (base amount before s. 122.61(5) indexation) multiplied by the number of qualified dependants in respect of whom both (a) an amount may be deducted under s. 118.3 (disability tax credit) for the taxation year that includes the month, and (b) the person is an eligible individual at the beginning of the month. Section 118.3 is outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_N, and_assoc]

end rule_ITA_122_61_1_N

namespace rule_ITA_122_61_1_O_LOW

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_O_LOW x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "adjusted income for the year <= $65,000" = true ∧
    x.candidate "Component O paragraph (a) of subsection 122.61(1): if the person's adjusted income for the base taxation year is less than or equal to $65,000 (base threshold before s. 122.61(5) indexation), O is nil ($0)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_O_LOW, and_assoc]

end rule_ITA_122_61_1_O_LOW

namespace rule_ITA_122_61_1_O_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_O_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "adjusted income for the year > $65,000" = true ∧
    x.premise "eligible individual in respect of only 1 qualified dependant described in N" = true ∧
    x.candidate "Component O subparagraph (b)(i) of subsection 122.61(1): if adjusted income exceeds $65,000 and the person is an eligible individual for only 1 disabled qualified dependant described in N, O is 3.2% of adjusted income in excess of $65,000." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_O_1, and_assoc]

end rule_ITA_122_61_1_O_1

namespace rule_ITA_122_61_1_O_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_O_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "adjusted income for the year > $65,000" = true ∧
    x.premise "eligible individual in respect of two or more qualified dependants described in N" = true ∧
    x.candidate "Component O subparagraph (b)(ii) of subsection 122.61(1): if adjusted income exceeds $65,000 and the person is an eligible individual for 2 or more disabled qualified dependants described in N, O is 5.7% of adjusted income in excess of $65,000." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_O_2, and_assoc]

end rule_ITA_122_61_1_O_2

namespace rule_ITA_122_61_1_01

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_01 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "month referred to in s. 122.61(1) is May 2020" = true ∧
    x.premise "adjE carries the s. 122.61(5)-adjusted dollar amount in E(a) or E(b)" = true ∧
    x.defeats "122.61(1)" = false ∧
    x.candidate "COVID-19 May 2020 additional amount: if the month in s. 122.61(1) is May 2020, each dollar amount in paragraphs (a) and (b) of E (as adjusted under s. 122.61(5)) is deemed for that month to be equal to that adjusted amount plus $3,600 (producing +$300 for May 2020 after division by 12). For greater certainty, s. 122.61(5) annual indexation does not take this $3,600 addition into account." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_01, and_assoc]

end rule_ITA_122_61_1_01

namespace rule_ITA_122_61_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "eligible individual is a shared-custody parent in respect of one or more qualified dependants at the beginning of the month" = true ∧
    x.premise "fA is the amount determined by the formula in s. 122.61(1) calculated without reference to s. 122.61(1.1)" = true ∧
    x.premise "fB is the amount determined by the formula in s. 122.61(1) calculated without reference to s. 122.61(1.1) and s. 122.6 'eligible individual' subpara. (b)(ii)" = true ∧
    x.defeats "122.6" = false ∧
    x.candidate "Shared-custody parent monthly CCB overpayment: notwithstanding s. 122.61(1), if an eligible individual is a shared-custody parent in respect of one or more qualified dependants at the beginning of a month, the monthly overpayment deemed by s. 122.61(1) is 1/2 × (A + B), where A is the s. 122.61(1) formula without this subsection and B is the s. 122.61(1) formula without this subsection and without subpara. (b)(ii) of 'eligible individual' in s. 122.6." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_1, and_assoc]

end rule_ITA_122_61_1_1

namespace rule_ITA_122_61_1_2_LOW

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_2_LOW x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Minister determines before 2024 that a positive (> nil) overpayment arises under s. 122.61(1) (without reference to s. 122.61(2)) for the month" = true ∧
    x.premise "qualified dependant has not reached age 6 at the beginning of the month and person was an eligible individual for that dependant" = true ∧
    x.premise "month is January 2021 or April 2021 with 2019 adjusted income <= $120,000, OR July 2021 or October 2021 with 2020 adjusted income <= $120,000" = true ∧
    x.premise "custodyFactor is 0.5 if shared-custody parent in respect of the dependant, 1 otherwise" = true ∧
    x.defeats "122.61(2)" = false ∧
    x.candidate "COVID-19 2021 Young Child Supplement (adjusted income <= $120,000 branch): if the Minister determines before 2024 that a positive overpayment (> nil) is deemed under s. 122.61(1) (ignoring s. 122.61(2) lump-sum consolidation) for Jan, Apr, Jul, or Oct 2021, deems an additional overpayment per qualified dependant under age 6 equal to custodyFactor × $300 (custodyFactor = 0.5 for a shared-custody parent, 1 otherwise), when adjusted income for 2019 (Jan/Apr 2021) or 2020 (Jul/Oct 2021) is <= $120,000. For other months, B is nil." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_2_LOW, and_assoc]

end rule_ITA_122_61_1_2_LOW

namespace rule_ITA_122_61_1_2_HIGH

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_2_HIGH x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Minister determines before 2024 that a positive (> nil) overpayment arises under s. 122.61(1) (without reference to s. 122.61(2)) for the month" = true ∧
    x.premise "qualified dependant has not reached age 6 at the beginning of the month and person was an eligible individual for that dependant" = true ∧
    x.premise "month is January 2021 or April 2021 with 2019 adjusted income > $120,000, OR July 2021 or October 2021 with 2020 adjusted income > $120,000" = true ∧
    x.premise "custodyFactor is 0.5 if shared-custody parent in respect of the dependant, 1 otherwise" = true ∧
    x.defeats "122.61(2)" = false ∧
    x.candidate "COVID-19 2021 Young Child Supplement (adjusted income > $120,000 branch): under the same pre-2024 positive-overpayment condition as ITA-122.61-1.2-LOW, deems an additional overpayment per qualified dependant under age 6 equal to custodyFactor × $150 (custodyFactor = 0.5 for a shared-custody parent, 1 otherwise), when adjusted income for 2019 (Jan/Apr 2021) or 2020 (Jul/Oct 2021) exceeds $120,000. For months other than Jan, Apr, Jul, or Oct 2021, B is nil." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_1_2_HIGH, and_assoc]

end rule_ITA_122_61_1_2_HIGH

namespace rule_ITA_122_61_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "particular month is the first month in which an overpayment < $20 (or prescribed amount) is deemed under s. 122.61(1) for that base taxation year" = true ∧
    x.premise "another overpayment is reasonably expected at the end of that month to arise during another month for the same base taxation year" = true ∧
    x.candidate "Small-payment lump-sum consolidation: notwithstanding s. 122.61(1), if a particular month is the first month in which a deemed overpayment under s. 122.61(1) for the base taxation year is less than $20 (or such other prescribed amount), any such overpayment reasonably expected at the end of that month to arise in another month for the same base taxation year is deemed to arise during the particular month and not during the other month. Carried in prose because summing over a variable number of remaining months has no Expr operator; prescribed alternative threshold in the Regulations is outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_2, and_assoc]

end rule_ITA_122_61_2

namespace rule_ITA_122_61_3

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_3.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "person was non-resident in Canada at any time in the taxation year" = true ∧
    x.candidate "Non-residents and part-year residents: for the purposes of s. 122.61, if a person was non-resident at any time in a taxation year, the person's income for the year is, for greater certainty, deemed to be the amount that would have been their income for the year had they been resident in Canada throughout the year (world income)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_3, and_assoc]

end rule_ITA_122_61_3

namespace rule_ITA_122_61_3_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_3_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "individual becomes bankrupt in a taxation year" = true ∧
    x.premise "(a) includes income for the taxation year beginning January 1 of the calendar year of bankruptcy" = true ∧
    x.premise "(b) includes s. 63 child-care deductions for the taxation year beginning January 1 of the calendar year of bankruptcy" = true ∧
    x.candidate "Effect of bankruptcy: for the purposes of Subdivision a.1, where an individual becomes bankrupt in a taxation year, (a) the individual's income for the year includes their income for the pre-bankruptcy taxation year beginning January 1 of that calendar year, and (b) the total s. 63 child-care expense deductions for the year includes the s. 63 amount deducted for that pre-bankruptcy taxation year (para. (c) repealed). Section 63 and s. 128 bankruptcy rules are outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_3_1, and_assoc]

end rule_ITA_122_61_3_1

namespace rule_ITA_122_61_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any creditor, person, or the Crown" = true ∧
    x.premise "applies to any refund of an amount deemed by s. 122.61 to be an overpayment on account of Part I liability" = true ∧
    x.defeats "any law relating to bankruptcy or insolvency" = false ∧
    x.defeats "Tax Rebate Discounting Act" = false ∧
    x.defeats "Financial Administration Act" = false ∧
    x.defeats "Family Orders and Agreements Enforcement Assistance Act" = false ∧
    x.performed "Protection of CCB refunds: a refund of an amount deemed by s. 122.61 to be an overpayment (a) is not subject to bankruptcy or insolvency law, (b) cannot be assigned, charged, attached, or given as security, (c) does not qualify as a refund of tax under the Tax Rebate Discounting Act, (d) cannot be retained by deduction or set-off under the Financial Administration Act, and (e) is not garnishable moneys under the Family Orders and Agreements Enforcement Assistance Act. The four external statutes are outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_4, and_assoc]

end rule_ITA_122_61_4

namespace rule_ITA_122_61_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "base taxation year in relation to the particular month is after 2016" = true ∧
    x.premise "priorAmt is the amount that would, but for s. 122.61(7), be the relevant amount used under s. 122.61(1) for the month one year earlier" = true ∧
    x.premise "cpiFactor is (A/B) − 1 adjusted as prescribed and rounded to the nearest one-thousandth (halfway rounded up; floored at zero by ITA s. 257)" = true ∧
    x.defeats "122.61(1)" = false ∧
    x.defeats "122.61(7)" = false ∧
    x.candidate "Annual CPI indexation: for any base taxation year after 2016, each dollar amount in s. 122.61(1) is adjusted to the prior year's unrounded amount (ignoring s. 122.61(7) rounding) plus that amount multiplied by the prescribed/rounded-to-nearest-0.001 factor (A/B) − 1 (floored at zero by ITA s. 257; where A is the s. 117.1(4) CPI for the 12 months ended September 30 of the base taxation year and B is the CPI for the preceding 12-month period). In the typed formula, cpiFactor carries the precomputed prescribed/rounded (A/B) − 1 factor because Expr has no division-by-variable or rounding operator. Section 117.1(4) and prescribed adjustments are outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_5, and_assoc]

end rule_ITA_122_61_5

namespace rule_ITA_122_61_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) months after June 2005 and before July 2006: $185 plus the s. 122.61(5) amount" = true ∧
    x.premise "(b) months after June 2006 and before July 2007: $185 plus s. 122.61(5) applied to the para. (a) amount" = true ∧
    x.defeats "122.61(5)" = false ∧
    x.candidate "Historical additions to the pre-2016 NCB supplement (July 2005 and July 2006): replaces each amount referred to in description F in s. 122.61(1) with $185 plus the amount otherwise determined under s. 122.61(5) for (a) July 2005 to June 2006, and (b) July 2006 to June 2007 (applying s. 122.61(5) to the para. (a) amount). Note: description F was removed from s. 122.61(1) by the 2016 CCB replacement, so this subsection is an unrepealed historical relic in the consolidation." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_6, and_assoc]

end rule_ITA_122_61_6

namespace rule_ITA_122_61_6_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_6_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "applies for purposes of a s. 122.63 provincial agreement" = true ∧
    x.premise "relates to overpayments deemed to arise during months after June 2001 and before July 2002" = true ∧
    x.premise "applies to the subparagraph (5)(b)(ii) factor for a month referred to in paragraph 122.61(6)(b)" = true ∧
    x.candidate "Historical provincial-agreement CPI factor (July 2001 to June 2002): notwithstanding s. 122.61(5), for any s. 122.63 provincial agreement regarding overpayments arising after June 2001 and before July 2002, the subpara. (5)(b)(ii) adjustment factor for a para. (6)(b) month is deemed to be 0.012 (12/1000). Note: following later amendments to s. 122.61(6), paragraph (6)(b) now designates July 2006–June 2007, creating a residual historical cross-reference mismatch." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_6_1, and_assoc]

end rule_ITA_122_61_6_1

namespace rule_ITA_122_61_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "an amount referred to in s. 122.61(1), after adjustment under s. 122.61(5), is not a multiple of $1" = true ∧
    x.defeats "122.61(5)" = false ∧
    x.candidate "Dollar rounding of indexed amounts: if an amount referred to in s. 122.61(1), when adjusted under s. 122.61(5), is not a multiple of $1, it shall be rounded to the nearest multiple of $1, with equidistant (halfway) values rounded to the higher multiple. Carried in prose because Expr has no nearest-dollar rounding operator." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_61_7, and_assoc]

end rule_ITA_122_61_7

namespace rule_ITA_122_62_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_62_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "person has filed with the Minister a notice in prescribed form containing prescribed information" = true ∧
    x.premise "notice is filed no later than 11 months after the end of the month" = true ∧
    x.defeats "122.6" = false ∧
    x.candidate "11-month notice gate for eligible-individual status: for the purposes of Subdivision a.1, a person may be considered an eligible individual in respect of a qualified dependant at the beginning of a month only if the person has, no later than 11 months after the end of the month, filed with the Minister a notice in prescribed form containing prescribed information. Prescribed form and information are outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_62_1, and_assoc]

end rule_ITA_122_62_1

namespace rule_ITA_122_62_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_62_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "extension is granted on or before the day that is 10 years after the beginning of the month referred to in s. 122.62(1)" = true ∧
    x.defeats "122.62(1)" = false ∧
    x.invoked "Ministerial extension of notice deadline: the Minister may, on or before the day that is 10 years after the beginning of the month referred to in s. 122.62(1), extend the time for filing a notice under s. 122.62(1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_62_2, and_assoc]

end rule_ITA_122_62_2

namespace rule_ITA_122_62_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_62_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person who is an eligible individual at the beginning of 1993" = true ∧
    x.premise "at the beginning of 1993, person is an eligible individual in respect of the qualified dependant" = true ∧
    x.premise "qualified dependant was an eligible child under s. 122.2(2) subpara. (a)(i) for the 1992 taxation year" = true ∧
    x.defeats "122.62(1)" = false ∧
    x.candidate "1993 transitional grandfathering: where at the beginning of 1993 a person is an eligible individual in respect of a qualified dependant, s. 122.62(1) does not apply if that qualified dependant was an 'eligible child' of the individual for the 1992 taxation year under s. 122.2(2) subpara. (a)(i). Section 122.2(2) is outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_62_3, and_assoc]

end rule_ITA_122_62_3

namespace rule_ITA_122_62_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_62_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person who ceases to be an eligible individual" = true ∧
    x.premise "during a particular month, the person ceases to be an eligible individual in respect of a particular qualified dependant" = true ∧
    x.premise "cessation is not because of the qualified dependant attaining the age of 18 years" = true ∧
    x.performed "Duty to notify cessation of eligibility: where during a particular month a person ceases to be an eligible individual in respect of a qualified dependant (otherwise than because the dependant attains age 18), the person shall notify the Minister before the end of the first month following that particular month." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_62_4, and_assoc]

end rule_ITA_122_62_4

namespace rule_ITA_122_62_5A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_62_5A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an eligible individual" = true ∧
    x.premise "the cohabiting spouse or common-law partner of an eligible individual in respect of a qualified dependant dies" = true ∧
    x.performed "Duty to notify death of cohabiting spouse or common-law partner: if the cohabiting spouse or common-law partner of an eligible individual in respect of a qualified dependant dies, the eligible individual shall notify the Minister in prescribed form before the end of the first calendar month beginning after that event. Prescribed form is outside this block." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_62_5A, and_assoc]

end rule_ITA_122_62_5A

namespace rule_ITA_122_62_5B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_62_5B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "cohabiting spouse or common-law partner of an eligible individual in respect of a qualified dependant dies" = true ∧
    x.premise "applies to the first calendar month beginning after the death and subsequent months for that first month's base taxation year" = true ∧
    x.defeats "122.62(8)" = false ∧
    x.candidate "Deemed adjusted income after death of cohabiting spouse or common-law partner: subject to s. 122.62(8), for determining s. 122.61(1) or (1.2) overpayments arising in the first calendar month beginning after the spouse/partner's death and any subsequent month for that first month's base taxation year, the eligible individual's adjusted income is deemed equal to the eligible individual's own income for that year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_62_5B, and_assoc]

end rule_ITA_122_62_5B

namespace rule_ITA_122_62_6A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_62_6A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an eligible individual" = true ∧
    x.premise "a person ceases to be an eligible individual's cohabiting spouse or common-law partner" = true ∧
    x.performed "Duty to notify separation from cohabiting spouse or common-law partner: if a person ceases to be an eligible individual's cohabiting spouse or common-law partner, the eligible individual shall notify the Minister in prescribed form before the end of the first calendar month beginning after that event. Prescribed form is outside this block." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_62_6A, and_assoc]

end rule_ITA_122_62_6A

namespace rule_ITA_122_62_6B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_62_6B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a person ceases to be an eligible individual's cohabiting spouse or common-law partner" = true ∧
    x.premise "applies to the first calendar month beginning after separation and subsequent months for that first month's base taxation year" = true ∧
    x.defeats "122.62(8)" = false ∧
    x.candidate "Deemed adjusted income after separation from cohabiting spouse or common-law partner: subject to s. 122.62(8), for determining s. 122.61(1) or (1.2) overpayments arising in the first calendar month beginning after separation and any subsequent month for that first month's base taxation year, the eligible individual's adjusted income is deemed equal to the eligible individual's own income for that year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_62_6B, and_assoc]

end rule_ITA_122_62_6B

namespace rule_ITA_122_62_7A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_62_7A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an eligible individual" = true ∧
    x.premise "a taxpayer becomes the cohabiting spouse or common-law partner of an eligible individual" = true ∧
    x.performed "Duty to notify acquiring a new cohabiting spouse or common-law partner: if a taxpayer becomes the cohabiting spouse or common-law partner of an eligible individual, the eligible individual shall notify the Minister in prescribed form before the end of the first calendar month beginning after that event. Prescribed form is outside this block." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_62_7A, and_assoc]

end rule_ITA_122_62_7A

namespace rule_ITA_122_62_7B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_62_7B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a taxpayer becomes the cohabiting spouse or common-law partner of an eligible individual" = true ∧
    x.premise "applies to the first calendar month beginning after the event and subsequent months for that first month's base taxation year" = true ∧
    x.defeats "122.62(8)" = false ∧
    x.candidate "Deemed cohabiting spouse/partner at end of base taxation year upon acquiring a new partner: subject to s. 122.62(8), for determining s. 122.61(1) or (1.2) overpayments arising in the first calendar month beginning after the event and any subsequent month for that first month's base taxation year, the taxpayer is deemed to have been the eligible individual's cohabiting spouse or common-law partner at the end of the base taxation year in relation to that month." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_62_7B, and_assoc]

end rule_ITA_122_62_7B

namespace rule_ITA_122_62_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_62_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "more than one event referred to in ss. 122.62(5), (6), and (7) occurs in the same calendar month" = true ∧
    x.defeats "122.62(5)" = false ∧
    x.defeats "122.62(6)" = false ∧
    x.defeats "122.62(7)" = false ∧
    x.candidate "Ordering of marital-status events in the same calendar month: if more than one event referred to in ss. 122.62(5) to (7) occurs in a calendar month, only the subsection relating to the last of those events to have occurred applies." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_62_8, and_assoc]

end rule_ITA_122_62_8

namespace rule_ITA_122_62_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_62_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) person died in any of the 6 preceding months" = true ∧
    x.premise "(b) person's date of birth was not 18 years or more prior to the beginning of the month" = true ∧
    x.premise "(c) person was a qualified dependant immediately prior to their death" = true ∧
    x.defeats "122.62(4)" = false ∧
    x.candidate "Death of child — continued qualified-dependant status for 6 months: for the purposes of Subdivision a.1 (other than s. 122.62(4) cessation-notice duty), a person is deemed to be a qualified dependant at the beginning of a month if (a) the person died in any of the 6 preceding months, (b) the person's date of birth was not 18 years or more before the beginning of the month, and (c) the person was a qualified dependant immediately before death." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_62_9, and_assoc]

end rule_ITA_122_62_9

namespace rule_ITA_122_62_10

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_62_10 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) qualified dependant is a qualified dependant at the beginning of that month because of s. 122.62(9)" = true ∧
    x.premise "(b) person was an eligible individual in respect of the qualified dependant immediately before the dependant's death" = true ∧
    x.premise "(c) at the beginning of the month, person satisfies paras. (c) to (e) of 'eligible individual' in s. 122.6" = true ∧
    x.defeats "122.62(4)" = false ∧
    x.candidate "Death of child — continued eligible-individual status: for the purposes of Subdivision a.1 (other than s. 122.62(4) cessation-notice duty), a person is deemed to be an eligible individual in respect of a qualified dependant at the beginning of a month if (a) that dependant is a qualified dependant because of s. 122.62(9), (b) the person was an eligible individual in respect of that dependant immediately before death, and (c) at the beginning of the month the person satisfies paras. (c) to (e) of 'eligible individual' in s. 122.6." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_62_10, and_assoc]

end rule_ITA_122_62_10

namespace rule_ITA_122_62_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_62_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "person is deemed to be a qualified dependant at the beginning of a month because of s. 122.62(9)" = true ∧
    x.candidate "Death of child — deemed age for description E: for the purposes of paragraphs (a) and (b) of description E in s. 122.61(1) (under-6 vs 6–17 rate tiers), if a person is deemed to be a qualified dependant at the beginning of a month under s. 122.62(9), the person is deemed to be the age at the beginning of that month that they would have been had they not died." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_62_11, and_assoc]

end rule_ITA_122_62_11

namespace rule_ITA_122_62_12

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_62_12 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "person died on or after July 1 of a particular taxation year" = true ∧
    x.premise "an amount could have been deducted in respect of that person under s. 118.3 for that taxation year" = true ∧
    x.candidate "Death of child — disability tax credit continuation across calendar year boundary: for the purposes of paragraph (a) of description N in s. 122.61(1), if a person died on or after July 1 of a particular taxation year and an amount could have been deducted in respect of that person under s. 118.3 for that taxation year, an amount is deemed to be deductible under s. 118.3 in respect of that person for the immediately following taxation year. Section 118.3 is outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_62_12, and_assoc]

end rule_ITA_122_62_12

namespace rule_ITA_122_63_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_63_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Finance" = true ∧
    x.premise "agreement is between the Minister of Finance and the government of a province" = true ∧
    x.premise "applies to persons resident in the province for calculating overpayments deemed under s. 122.61(1)" = true ∧
    x.defeats "122.61(1)" = false ∧
    x.invoked "Provincial restructuring agreements: the Minister of Finance may enter into an agreement with a provincial government whereby the amounts determined under description E in s. 122.61(1) for persons resident in the province are replaced, for calculating s. 122.61(1) overpayments, by amounts determined under the agreement. Actual provincial agreement schedules live outside the statute book." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_63_1, and_assoc]

end rule_ITA_122_63_1

namespace rule_ITA_122_63_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_63_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Finance" = true ∧
    x.premise "amounts determined under description E for a base taxation year because of a s. 122.63(1) agreement" = true ∧
    x.premise "must be based on the age of qualified dependants, the number of qualified dependants, or both" = true ∧
    x.premise "per-dependant amount must be not less than 85% of the federal E amount for that dependant" = true ∧
    x.performed "Minimum 85% per-child floor for provincial agreements: amounts determined under description E for a base taxation year because of a s. 122.63(1) agreement must be based on the age or number of qualified dependants (or both) and must result in an amount per qualified dependant not less than 85% of the amount that would otherwise be determined under E. The typed formula computes the 85% minimum floor on fedE." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_63_2, and_assoc]

end rule_ITA_122_63_2

namespace rule_ITA_122_63_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_63_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the government of the province" = true ∧
    x.premise "operation of a s. 122.63(1) agreement results in total s. 122.61(1) overpayments (provTotal) exceeding 101% of the otherwise-payable federal total (fedTotal)" = true ∧
    x.performed "101% federal cost-cap reimbursement: any s. 122.63(1) agreement with a province must provide that where the agreement results in total s. 122.61(1) overpayments for persons subject to the agreement exceeding 101% of the total that would otherwise have been deemed under s. 122.61(1), the province shall reimburse the excess to the Government of Canada." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CanadaChildBenefit.rule_ITA_122_63_3, and_assoc]

end rule_ITA_122_63_3

end CaLaw.Semantics.NextOtherCanadaChildBenefit
