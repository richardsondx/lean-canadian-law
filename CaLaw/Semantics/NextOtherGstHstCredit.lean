import CaLaw.Rules.GstHstCredit
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherGstHstCredit
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_ITA_122_5_1_AI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_1_AI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Both incomes are calculated as if no amount were included under paragraph 56(1)(q.1) or subsection 56(6)" = true ∧
    x.premise "Both incomes are calculated as if no amount were included in respect of any gain from a disposition of property to which section 79 applies" = true ∧
    x.premise "Both incomes are calculated as if no amount were included in respect of a gain described in subsection 40(3.21)" = true ∧
    x.premise "Both incomes are calculated as if no amount were deductible under paragraph 20(1)(ww) or 60(y) or (z)" = true ∧
    x.premise "The qualified relation's income is counted only if there is a qualified relation in relation to the specified month" = true ∧
    x.candidate "Adjusted income of an individual for a taxation year, in relation to a month specified for the taxation year, is the total of the individual's income for the taxation year and the income for the taxation year of the individual's qualified relation, if any, in relation to the specified month, both calculated as if no amount were included under paragraph 56(1)(q.1) or subsection 56(6), in respect of any gain from a disposition of property to which section 79 applies, or in respect of a gain described in subsection 40(3.21), and as if no amount were deductible under paragraph 20(1)(ww) or 60(y) or (z). The formula carries the total; the exclusions are carried in the conditions, as the inputs' definition." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_1_AI, and_assoc]

end rule_ITA_122_5_1_AI

namespace rule_ITA_122_5_1_COHAB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_1_COHAB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 122.5, cohabiting spouse or common-law partner of an individual at any time has the meaning assigned by section 122.6." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_1_COHAB, and_assoc]

end rule_ITA_122_5_1_COHAB

namespace rule_ITA_122_5_1_EI

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.GstHstCredit.rule_ITA_122_5_1_EI.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_1_EI x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The individual is not a trust" = true ∧
    x.premise "At least one of: the individual attained the age of 19 years before the specified month; at any time before the specified month the individual was a parent who resided with their child; at any time before the specified month the individual was married or in a common-law partnership" = true ∧
    x.candidate "An eligible individual, in relation to a month specified for a taxation year, is an individual other than a trust who has, before the specified month, attained the age of 19 years, or who was, at any time before the specified month, a parent who resided with their child or married or in a common-law partnership. Subsection 122.5(2) takes certain persons out of the definition, and subsection 122.5(5) leaves only one eligible individual where two would qualify as each other's qualified relation. The s. 252(2)(a) extended meaning of parent, used by paragraph (b)(i), is not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_1_EI, and_assoc]

end rule_ITA_122_5_1_EI

namespace rule_ITA_122_5_1_QD

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_1_QD x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "At the beginning of the specified month, the person is the individual's child or is dependent for support on the individual or on the individual's cohabiting spouse or common-law partner" = true ∧
    x.premise "At the beginning of the specified month, the person resides with the individual" = true ∧
    x.premise "At the beginning of the specified month, the person is under the age of 19 years" = true ∧
    x.premise "The person is not an eligible individual in relation to the specified month" = true ∧
    x.premise "The person is not a qualified relation of any individual in relation to the specified month" = true ∧
    x.candidate "A qualified dependant of an individual, in relation to a month specified for a taxation year, is a person who at the beginning of the specified month is the individual's child or is dependent for support on the individual or on the individual's cohabiting spouse or common-law partner, resides with the individual, is under the age of 19 years, is not an eligible individual in relation to the specified month, and is not a qualified relation of any individual in relation to the specified month. All five paragraphs must be met." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_1_QD, and_assoc]

end rule_ITA_122_5_1_QD

namespace rule_ITA_122_5_1_QR

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_1_QR x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The person is the individual's cohabiting spouse or common-law partner at the beginning of the specified month" = true ∧
    x.candidate "The qualified relation of an individual, in relation to a month specified for a taxation year, is the person, if any, who at the beginning of the specified month is the individual's cohabiting spouse or common-law partner." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_1_QR, and_assoc]

end rule_ITA_122_5_1_QR

namespace rule_ITA_122_5_1_ROI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_1_ROI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a) applies to a person resident in Canada at the end of the taxation year" = true ∧
    x.premise "Paragraph (a) excludes a return of income under subsection 70(2) or 104(23), paragraph 128(2)(e) or subsection 150(4)" = true ∧
    x.premise "Paragraph (b) applies in any other case" = true ∧
    x.candidate "A return of income of a person for a taxation year is, for a person resident in Canada at the end of the taxation year, the person's return of income (other than a return under subsection 70(2) or 104(23), paragraph 128(2)(e) or subsection 150(4)) that is required to be filed for the year, or would be required if the person had tax payable under this Part for the year; and in any other case, a prescribed form containing prescribed information filed for the taxation year with the Minister." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_1_ROI, and_assoc]

end rule_ITA_122_5_1_ROI

namespace rule_ITA_122_6_COHAB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_6_COHAB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The person is the individual's spouse or common-law partner at that time" = true ∧
    x.premise "The person is not living separate and apart from the individual at that time" = true ∧
    x.premise "Living separate and apart counts only if it is because of a breakdown of the marriage or common-law partnership, for a period of at least 90 days that includes that time" = true ∧
    x.candidate "The cohabiting spouse or common-law partner of an individual at any time is the person who at that time is the individual's spouse or common-law partner and is not at that time living separate and apart from the individual. A person is not considered to be living separate and apart from the individual at any time unless they were living separate and apart at that time, because of a breakdown of their marriage or common-law partnership, for a period of at least 90 days that includes that time." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_6_COHAB, and_assoc]

end rule_ITA_122_6_COHAB

namespace rule_ITA_122_6_SCP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_6_SCP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The presumption in paragraph (f) of the definition eligible individual in section 122.6 does not apply in respect of the qualified dependant" = true ∧
    x.premise "The two parents are not at that time cohabiting spouses or common-law partners of each other" = true ∧
    x.premise "The parents reside with the qualified dependant either at least 40% of the time in the month in which the particular time occurs, or on an approximately equal basis" = true ∧
    x.premise "The parents primarily fulfil the responsibility for the care and upbringing of the qualified dependant when residing with the qualified dependant, as determined in consideration of prescribed factors" = true ∧
    x.candidate "A shared-custody parent in respect of a qualified dependant at a particular time is, where the presumption in paragraph (f) of the section 122.6 definition of eligible individual does not apply in respect of the qualified dependant, an individual who is one of the two parents of the qualified dependant who are not at that time cohabiting spouses or common-law partners of each other, reside with the qualified dependant either at least 40% of the time in the month in which the particular time occurs or on an approximately equal basis, and primarily fulfil the responsibility for the care and upbringing of the qualified dependant when residing with the qualified dependant, as determined in consideration of prescribed factors. The section 122.6 definition of eligible individual, and its paragraph (f) presumption, are not encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_6_SCP, and_assoc]

end rule_ITA_122_6_SCP

namespace rule_ITA_252_1_CHILD

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_252_1_CHILD x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The extended meaning applies throughout the Act" = true ∧
    x.candidate "In the Act, words referring to a child of a taxpayer include a person of whom the taxpayer is the legal parent; a person who is wholly dependent on the taxpayer for support and of whom the taxpayer has, or immediately before the person attained the age of 19 years had, in law or in fact, the custody and control; a child of the taxpayer's spouse or common-law partner; and a spouse or common-law partner of a child of the taxpayer. The extension adds to the ordinary meaning of child; it does not replace it." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_252_1_CHILD, and_assoc]

end rule_ITA_252_1_CHILD

namespace rule_ITA_122_5_2

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.GstHstCredit.rule_ITA_122_5_2.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) the person died before the specified month" = true ∧
    x.premise "(b) the person is confined to a prison or similar institution for a period of at least 90 days that includes the first day of the specified month" = true ∧
    x.premise "(c) the person is a non-resident person at the beginning of the specified month, unless the person is at that time the cohabiting spouse or common-law partner of a person deemed under subsection 250(1) to be resident in Canada throughout the taxation year that includes the first day of the specified month and was resident in Canada at any time before the specified month" = true ∧
    x.premise "(d) the person is at the beginning of the specified month a person described in paragraph 149(1)(a) or (b)" = true ∧
    x.premise "(e) a special allowance under the Children's Special Allowances Act is payable in respect of the person for the specified month" = true ∧
    x.premise "Any one of paragraphs (a) to (e) suffices" = true ∧
    x.candidate "Notwithstanding subsection 122.5(1), a person is not an eligible individual, a qualified relation or a qualified dependant, in relation to a month specified for a taxation year, if the person died before the specified month; is confined to a prison or similar institution for a period of at least 90 days that includes the first day of the specified month; is at the beginning of the specified month a non-resident person (other than one who is at that time the cohabiting spouse or common-law partner of a person deemed under subsection 250(1) to be resident in Canada throughout the taxation year that includes the first day of the specified month, and who was resident in Canada at any time before the specified month); is at the beginning of the specified month a person described in paragraph 149(1)(a) or (b); or is a person in respect of whom a special allowance under the Children's Special Allowances Act is payable for the specified month. Any one of paragraphs (a) to (e) suffices. Carried as a definition of the reach of the three defined terms." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_2, and_assoc]

end rule_ITA_122_5_2

namespace rule_ITA_122_5_3_single

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_single.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_single x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an eligible individual in relation to a month specified for a taxation year, with no qualified relation and no qualified dependant in relation to the specified month, who files a return of income for the taxation year" = true ∧
    x.premise "The individual is an eligible individual in relation to a month specified for a taxation year" = true ∧
    x.premise "The individual files a return of income for the taxation year" = true ∧
    x.premise "The individual has no qualified relation and no qualified dependant in relation to the specified month" = true ∧
    x.performed "Subsection 122.5(3), the GST/HST credit for each month specified for a taxation year, single branch: an eligible individual who files a return of income for the taxation year is deemed to have paid during the specified month, on account of tax payable under this Part for the taxation year, one quarter of the amount, if any, by which A exceeds B, where A is $213 plus the lesser of $112 and 2% of the amount, if any, by which the individual's income for the taxation year exceeds $6,911 (paragraphs (a) and (f)), and B is 5% of the amount, if any, by which the individual's adjusted income for the taxation year in relation to the specified month exceeds $27,749. If A does not exceed B, no amount is deemed paid." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_single, and_assoc]

end rule_ITA_122_5_3_single

namespace rule_ITA_122_5_3_couple

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_couple.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_couple x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an eligible individual in relation to a month specified for a taxation year, with a qualified relation in relation to the specified month, who files a return of income for the taxation year" = true ∧
    x.premise "The individual is an eligible individual in relation to a month specified for a taxation year" = true ∧
    x.premise "The individual files a return of income for the taxation year" = true ∧
    x.premise "The individual has a qualified relation in relation to the specified month" = true ∧
    x.premise "The number of qualified dependants may be zero or more" = true ∧
    x.performed "Subsection 122.5(3), the GST/HST credit for each month specified for a taxation year, couple branch: an eligible individual with a qualified relation who files a return of income for the taxation year is deemed to have paid during the specified month, on account of tax payable under this Part for the taxation year, one quarter of the amount, if any, by which A exceeds B, where A is $213 for the individual plus $213 for the qualified relation plus $112 times the number of qualified dependants (paragraphs (a), (b) and (d); paragraphs (c), (e) and (f) apply only where there is no qualified relation), and B is 5% of the amount, if any, by which the individual's adjusted income for the taxation year in relation to the specified month exceeds $27,749. If A does not exceed B, no amount is deemed paid." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_couple, and_assoc]

end rule_ITA_122_5_3_couple

namespace rule_ITA_122_5_3_parent

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_parent.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_parent x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an eligible individual in relation to a month specified for a taxation year, with no qualified relation and one or more qualified dependants in relation to the specified month, who files a return of income for the taxation year" = true ∧
    x.premise "The individual is an eligible individual in relation to a month specified for a taxation year" = true ∧
    x.premise "The individual files a return of income for the taxation year" = true ∧
    x.premise "The individual has no qualified relation in relation to the specified month" = true ∧
    x.premise "The individual has one or more qualified dependants in relation to the specified month" = true ∧
    x.premise "Paragraph (c) of A applies only if the individual is entitled to deduct an amount for the taxation year under subsection 118(1) because of paragraph (b) of the description of B in that subsection in respect of a qualified dependant" = true ∧
    x.performed "Subsection 122.5(3), the GST/HST credit for each month specified for a taxation year, single-parent branch: an eligible individual with no qualified relation and one or more qualified dependants who files a return of income for the taxation year is deemed to have paid during the specified month, on account of tax payable under this Part for the taxation year, one quarter of the amount, if any, by which A exceeds B, where A is the total of $213 (paragraph (a)); a further $213 if the individual is entitled to deduct an amount for the taxation year under subsection 118(1) because of paragraph (b) of the description of B in that subsection in respect of a qualified dependant (paragraph (c)); $112 times the number of qualified dependants other than the one counted under paragraph (c) (paragraph (d)); and $112 (paragraph (e)); and B is 5% of the amount, if any, by which the individual's adjusted income for the taxation year in relation to the specified month exceeds $27,749. If A does not exceed B, no amount is deemed paid. The variable c is 1 where paragraph (c) applies and 0 otherwise." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_parent, and_assoc]

end rule_ITA_122_5_3_parent

namespace rule_ITA_122_5_3_001_single

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_001_single.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_001_single x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an eligible individual in relation to a month specified for a taxation year, with no qualified relation and no qualified dependant in relation to the specified month, who files a return of income for the taxation year" = true ∧
    x.premise "The individual is an eligible individual in relation to a month specified for a taxation year" = true ∧
    x.premise "The individual files a return of income for the taxation year" = true ∧
    x.premise "The individual has no qualified relation and no qualified dependant in relation to the specified month" = true ∧
    x.performed "Subsection 122.5(3.001), the COVID-19 additional deemed payment (month specified in subsection (4.1)), single branch: an eligible individual who files a return of income for the taxation year is deemed to have paid during the specified month, on account of tax payable under this Part for the taxation year, A minus B minus C, where A is $580 plus the lesser of $306 and 2% of the amount, if any, by which the individual's income for the taxation year exceeds $9,412 (paragraphs (a) and (f)), and B is 5% of the amount, if any, by which the individual's adjusted income for the taxation year in relation to the specified month exceeds $37,789. C is the total amount that the eligible individual is deemed to have paid under subsection (3) on account of their tax payable for the specified months of July 2019, October 2019, January 2020 and April 2020. Under ITA s. 257 (negative formula amounts deemed nil), any negative result of A − B − C is floored at zero." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_001_single, and_assoc]

end rule_ITA_122_5_3_001_single

namespace rule_ITA_122_5_3_001_couple

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_001_couple.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_001_couple x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an eligible individual in relation to a month specified for a taxation year, with a qualified relation in relation to the specified month, who files a return of income for the taxation year" = true ∧
    x.premise "The individual is an eligible individual in relation to a month specified for a taxation year" = true ∧
    x.premise "The individual files a return of income for the taxation year" = true ∧
    x.premise "The individual has a qualified relation in relation to the specified month" = true ∧
    x.premise "The number of qualified dependants may be zero or more" = true ∧
    x.performed "Subsection 122.5(3.001), the COVID-19 additional deemed payment (month specified in subsection (4.1)), couple branch: an eligible individual with a qualified relation who files a return of income for the taxation year is deemed to have paid during the specified month, on account of tax payable under this Part for the taxation year, A minus B minus C, where A is $580 for the individual plus $580 for the qualified relation plus $306 times the number of qualified dependants (paragraphs (a), (b) and (d); paragraphs (c), (e) and (f) apply only where there is no qualified relation), and B is 5% of the amount, if any, by which the individual's adjusted income for the taxation year in relation to the specified month exceeds $37,789. C is the total amount that the eligible individual is deemed to have paid under subsection (3) on account of their tax payable for the specified months of July 2019, October 2019, January 2020 and April 2020. Under ITA s. 257 (negative formula amounts deemed nil), any negative result of A − B − C is floored at zero." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_001_couple, and_assoc]

end rule_ITA_122_5_3_001_couple

namespace rule_ITA_122_5_3_001_parent

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_001_parent.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_001_parent x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an eligible individual in relation to a month specified for a taxation year, with no qualified relation and one or more qualified dependants in relation to the specified month, who files a return of income for the taxation year" = true ∧
    x.premise "The individual is an eligible individual in relation to a month specified for a taxation year" = true ∧
    x.premise "The individual files a return of income for the taxation year" = true ∧
    x.premise "The individual has no qualified relation in relation to the specified month" = true ∧
    x.premise "The individual has one or more qualified dependants in relation to the specified month" = true ∧
    x.premise "Paragraph (c) of A applies only if the individual is entitled to deduct an amount for the taxation year under subsection 118(1) because of paragraph (b) of the description of B in that subsection in respect of a qualified dependant" = true ∧
    x.performed "Subsection 122.5(3.001), the COVID-19 additional deemed payment (month specified in subsection (4.1)), single-parent branch: an eligible individual with no qualified relation and one or more qualified dependants who files a return of income for the taxation year is deemed to have paid during the specified month, on account of tax payable under this Part for the taxation year, A minus B minus C, where A is the total of $580 (paragraph (a)); a further $580 if the individual is entitled to deduct an amount for the taxation year under subsection 118(1) because of paragraph (b) of the description of B in that subsection in respect of a qualified dependant (paragraph (c)); $306 times the number of qualified dependants other than the one counted under paragraph (c) (paragraph (d)); and $306 (paragraph (e)); and B is 5% of the amount, if any, by which the individual's adjusted income for the taxation year in relation to the specified month exceeds $37,789. C is the total amount that the eligible individual is deemed to have paid under subsection (3) on account of their tax payable for the specified months of July 2019, October 2019, January 2020 and April 2020. Under ITA s. 257 (negative formula amounts deemed nil), any negative result of A − B − C is floored at zero. The variable c is 1 where paragraph (c) applies and 0 otherwise." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_001_parent, and_assoc]

end rule_ITA_122_5_3_001_parent

namespace rule_ITA_122_5_3_002_single

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_002_single.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_002_single x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an eligible individual in relation to a month specified for a taxation year, with no qualified relation and no qualified dependant in relation to the specified month, who files a return of income for the taxation year" = true ∧
    x.premise "The individual is an eligible individual in relation to a month specified for a taxation year" = true ∧
    x.premise "The individual files a return of income for the taxation year" = true ∧
    x.premise "The individual has no qualified relation and no qualified dependant in relation to the specified month" = true ∧
    x.performed "Subsection 122.5(3.002), the additional deemed payment of October 2022 (month specified in subsection (4.2)), single branch: an eligible individual who files a return of income for the taxation year is deemed to have paid during the specified month, on account of tax payable under this Part for the taxation year, 0.25 times (A minus B), minus C, where A is $918 plus the lesser of $483 and 6% of the amount, if any, by which the individual's income for the taxation year exceeds $9,919 (paragraphs (a) and (f)), and B is 15% of the amount, if any, by which the individual's adjusted income for the taxation year exceeds $39,826. C is the amount that the eligible individual is deemed to have paid under subsection (3) during the specified month on account of their tax payable for the taxation year. Under ITA s. 257 (negative formula amounts deemed nil), any negative result of 0.25 × (A − B) − C is floored at zero." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_002_single, and_assoc]

end rule_ITA_122_5_3_002_single

namespace rule_ITA_122_5_3_002_couple

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_002_couple.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_002_couple x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an eligible individual in relation to a month specified for a taxation year, with a qualified relation in relation to the specified month, who files a return of income for the taxation year" = true ∧
    x.premise "The individual is an eligible individual in relation to a month specified for a taxation year" = true ∧
    x.premise "The individual files a return of income for the taxation year" = true ∧
    x.premise "The individual has a qualified relation in relation to the specified month" = true ∧
    x.premise "The number of qualified dependants may be zero or more" = true ∧
    x.performed "Subsection 122.5(3.002), the additional deemed payment of October 2022 (month specified in subsection (4.2)), couple branch: an eligible individual with a qualified relation who files a return of income for the taxation year is deemed to have paid during the specified month, on account of tax payable under this Part for the taxation year, 0.25 times (A minus B), minus C, where A is $918 for the individual plus $918 for the qualified relation plus $483 times the number of qualified dependants (paragraphs (a), (b) and (d); paragraphs (c), (e) and (f) apply only where there is no qualified relation), and B is 15% of the amount, if any, by which the individual's adjusted income for the taxation year exceeds $39,826. C is the amount that the eligible individual is deemed to have paid under subsection (3) during the specified month on account of their tax payable for the taxation year. Under ITA s. 257 (negative formula amounts deemed nil), any negative result of 0.25 × (A − B) − C is floored at zero." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_002_couple, and_assoc]

end rule_ITA_122_5_3_002_couple

namespace rule_ITA_122_5_3_002_parent

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_002_parent.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_002_parent x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an eligible individual in relation to a month specified for a taxation year, with no qualified relation and one or more qualified dependants in relation to the specified month, who files a return of income for the taxation year" = true ∧
    x.premise "The individual is an eligible individual in relation to a month specified for a taxation year" = true ∧
    x.premise "The individual files a return of income for the taxation year" = true ∧
    x.premise "The individual has no qualified relation in relation to the specified month" = true ∧
    x.premise "The individual has one or more qualified dependants in relation to the specified month" = true ∧
    x.premise "Paragraph (c) of A applies only if the individual is entitled to deduct an amount for the taxation year under subsection 118(1) because of paragraph (b) of the description of B in that subsection in respect of a qualified dependant" = true ∧
    x.performed "Subsection 122.5(3.002), the additional deemed payment of October 2022 (month specified in subsection (4.2)), single-parent branch: an eligible individual with no qualified relation and one or more qualified dependants who files a return of income for the taxation year is deemed to have paid during the specified month, on account of tax payable under this Part for the taxation year, 0.25 times (A minus B), minus C, where A is the total of $918 (paragraph (a)); a further $918 if the individual is entitled to deduct an amount for the taxation year under subsection 118(1) because of paragraph (b) of the description of B in that subsection in respect of a qualified dependant (paragraph (c)); $483 times the number of qualified dependants other than the one counted under paragraph (c) (paragraph (d)); and $483 (paragraph (e)); and B is 15% of the amount, if any, by which the individual's adjusted income for the taxation year exceeds $39,826. C is the amount that the eligible individual is deemed to have paid under subsection (3) during the specified month on account of their tax payable for the taxation year. Under ITA s. 257 (negative formula amounts deemed nil), any negative result of 0.25 × (A − B) − C is floored at zero. The variable c is 1 where paragraph (c) applies and 0 otherwise." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_002_parent, and_assoc]

end rule_ITA_122_5_3_002_parent

namespace rule_ITA_122_5_3_003_single

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_003_single.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_003_single x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an eligible individual in relation to a month specified for a taxation year, with no qualified relation and no qualified dependant in relation to the specified month, who files a return of income for the taxation year" = true ∧
    x.premise "The individual is an eligible individual in relation to a month specified for a taxation year" = true ∧
    x.premise "The individual files a return of income for the taxation year" = true ∧
    x.premise "The individual has no qualified relation and no qualified dependant in relation to the specified month" = true ∧
    x.performed "Subsection 122.5(3.003), the additional deemed payment of January 2023 (month specified in subsection (4.3)), single branch: an eligible individual who files a return of income for the taxation year is deemed to have paid during the specified month, on account of tax payable under this Part for the taxation year, 0.25 times (A minus B), minus C, where A is $918 plus the lesser of $483 and 6% of the amount, if any, by which the individual's income for the taxation year exceeds $9,919 (paragraphs (a) and (f)), and B is 15% of the amount, if any, by which the individual's adjusted income for the taxation year exceeds $39,826. C is the amount that the eligible individual is deemed to have paid under subsection (3) during the specified month on account of their tax payable for the taxation year. Under ITA s. 257 (negative formula amounts deemed nil), any negative result of 0.25 × (A − B) − C is floored at zero." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_003_single, and_assoc]

end rule_ITA_122_5_3_003_single

namespace rule_ITA_122_5_3_003_couple

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_003_couple.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_003_couple x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an eligible individual in relation to a month specified for a taxation year, with a qualified relation in relation to the specified month, who files a return of income for the taxation year" = true ∧
    x.premise "The individual is an eligible individual in relation to a month specified for a taxation year" = true ∧
    x.premise "The individual files a return of income for the taxation year" = true ∧
    x.premise "The individual has a qualified relation in relation to the specified month" = true ∧
    x.premise "The number of qualified dependants may be zero or more" = true ∧
    x.performed "Subsection 122.5(3.003), the additional deemed payment of January 2023 (month specified in subsection (4.3)), couple branch: an eligible individual with a qualified relation who files a return of income for the taxation year is deemed to have paid during the specified month, on account of tax payable under this Part for the taxation year, 0.25 times (A minus B), minus C, where A is $918 for the individual plus $918 for the qualified relation plus $483 times the number of qualified dependants (paragraphs (a), (b) and (d); paragraphs (c), (e) and (f) apply only where there is no qualified relation), and B is 15% of the amount, if any, by which the individual's adjusted income for the taxation year exceeds $39,826. C is the amount that the eligible individual is deemed to have paid under subsection (3) during the specified month on account of their tax payable for the taxation year. Under ITA s. 257 (negative formula amounts deemed nil), any negative result of 0.25 × (A − B) − C is floored at zero." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_003_couple, and_assoc]

end rule_ITA_122_5_3_003_couple

namespace rule_ITA_122_5_3_003_parent

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_003_parent.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_003_parent x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an eligible individual in relation to a month specified for a taxation year, with no qualified relation and one or more qualified dependants in relation to the specified month, who files a return of income for the taxation year" = true ∧
    x.premise "The individual is an eligible individual in relation to a month specified for a taxation year" = true ∧
    x.premise "The individual files a return of income for the taxation year" = true ∧
    x.premise "The individual has no qualified relation in relation to the specified month" = true ∧
    x.premise "The individual has one or more qualified dependants in relation to the specified month" = true ∧
    x.premise "Paragraph (c) of A applies only if the individual is entitled to deduct an amount for the taxation year under subsection 118(1) because of paragraph (b) of the description of B in that subsection in respect of a qualified dependant" = true ∧
    x.performed "Subsection 122.5(3.003), the additional deemed payment of January 2023 (month specified in subsection (4.3)), single-parent branch: an eligible individual with no qualified relation and one or more qualified dependants who files a return of income for the taxation year is deemed to have paid during the specified month, on account of tax payable under this Part for the taxation year, 0.25 times (A minus B), minus C, where A is the total of $918 (paragraph (a)); a further $918 if the individual is entitled to deduct an amount for the taxation year under subsection 118(1) because of paragraph (b) of the description of B in that subsection in respect of a qualified dependant (paragraph (c)); $483 times the number of qualified dependants other than the one counted under paragraph (c) (paragraph (d)); and $483 (paragraph (e)); and B is 15% of the amount, if any, by which the individual's adjusted income for the taxation year exceeds $39,826. C is the amount that the eligible individual is deemed to have paid under subsection (3) during the specified month on account of their tax payable for the taxation year. Under ITA s. 257 (negative formula amounts deemed nil), any negative result of 0.25 × (A − B) − C is floored at zero. The variable c is 1 where paragraph (c) applies and 0 otherwise." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_003_parent, and_assoc]

end rule_ITA_122_5_3_003_parent

namespace rule_ITA_122_5_3_004_single

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_004_single.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_004_single x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an eligible individual in relation to a month specified for a taxation year, with no qualified relation and no qualified dependant in relation to the specified month, who files a return of income for the taxation year" = true ∧
    x.premise "The individual is an eligible individual in relation to a month specified for a taxation year" = true ∧
    x.premise "The individual files a return of income for the taxation year" = true ∧
    x.premise "The individual has no qualified relation and no qualified dependant in relation to the specified month" = true ∧
    x.performed "Subsection 122.5(3.004), the additional deemed payment of January 2026 (month specified in subsection (4.4)), single branch: an eligible individual who files a return of income for the taxation year is deemed to have paid during the specified month, on account of tax payable under this Part for the taxation year, 0.25 times (A minus B), minus C, where A is $1,047 plus the lesser of $552 and 6% of the amount, if any, by which the individual's income for the taxation year exceeds $11,337 (paragraphs (a) and (f)), and B is 15% of the amount, if any, by which the individual's adjusted income for the taxation year exceeds $45,521. C is the amount that the eligible individual is deemed to have paid under subsection (3) during the specified month on account of their tax payable for the taxation year. Under ITA s. 257 (negative formula amounts deemed nil), any negative result of 0.25 × (A − B) − C is floored at zero." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_004_single, and_assoc]

end rule_ITA_122_5_3_004_single

namespace rule_ITA_122_5_3_004_couple

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_004_couple.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_004_couple x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an eligible individual in relation to a month specified for a taxation year, with a qualified relation in relation to the specified month, who files a return of income for the taxation year" = true ∧
    x.premise "The individual is an eligible individual in relation to a month specified for a taxation year" = true ∧
    x.premise "The individual files a return of income for the taxation year" = true ∧
    x.premise "The individual has a qualified relation in relation to the specified month" = true ∧
    x.premise "The number of qualified dependants may be zero or more" = true ∧
    x.performed "Subsection 122.5(3.004), the additional deemed payment of January 2026 (month specified in subsection (4.4)), couple branch: an eligible individual with a qualified relation who files a return of income for the taxation year is deemed to have paid during the specified month, on account of tax payable under this Part for the taxation year, 0.25 times (A minus B), minus C, where A is $1,047 for the individual plus $1,047 for the qualified relation plus $552 times the number of qualified dependants (paragraphs (a), (b) and (d); paragraphs (c), (e) and (f) apply only where there is no qualified relation), and B is 15% of the amount, if any, by which the individual's adjusted income for the taxation year exceeds $45,521. C is the amount that the eligible individual is deemed to have paid under subsection (3) during the specified month on account of their tax payable for the taxation year. Under ITA s. 257 (negative formula amounts deemed nil), any negative result of 0.25 × (A − B) − C is floored at zero." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_004_couple, and_assoc]

end rule_ITA_122_5_3_004_couple

namespace rule_ITA_122_5_3_004_parent

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_004_parent.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_004_parent x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an eligible individual in relation to a month specified for a taxation year, with no qualified relation and one or more qualified dependants in relation to the specified month, who files a return of income for the taxation year" = true ∧
    x.premise "The individual is an eligible individual in relation to a month specified for a taxation year" = true ∧
    x.premise "The individual files a return of income for the taxation year" = true ∧
    x.premise "The individual has no qualified relation in relation to the specified month" = true ∧
    x.premise "The individual has one or more qualified dependants in relation to the specified month" = true ∧
    x.premise "Paragraph (c) of A applies only if the individual is entitled to deduct an amount for the taxation year under subsection 118(1) because of paragraph (b) of the description of B in that subsection in respect of a qualified dependant" = true ∧
    x.performed "Subsection 122.5(3.004), the additional deemed payment of January 2026 (month specified in subsection (4.4)), single-parent branch: an eligible individual with no qualified relation and one or more qualified dependants who files a return of income for the taxation year is deemed to have paid during the specified month, on account of tax payable under this Part for the taxation year, 0.25 times (A minus B), minus C, where A is the total of $1,047 (paragraph (a)); a further $1,047 if the individual is entitled to deduct an amount for the taxation year under subsection 118(1) because of paragraph (b) of the description of B in that subsection in respect of a qualified dependant (paragraph (c)); $552 times the number of qualified dependants other than the one counted under paragraph (c) (paragraph (d)); and $552 (paragraph (e)); and B is 15% of the amount, if any, by which the individual's adjusted income for the taxation year exceeds $45,521. C is the amount that the eligible individual is deemed to have paid under subsection (3) during the specified month on account of their tax payable for the taxation year. Under ITA s. 257 (negative formula amounts deemed nil), any negative result of 0.25 × (A − B) − C is floored at zero. The variable c is 1 where paragraph (c) applies and 0 otherwise." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_004_parent, and_assoc]

end rule_ITA_122_5_3_004_parent

namespace rule_ITA_122_5_3_005_single

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_005_single.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_005_single x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an eligible individual in relation to a month specified for a taxation year, with no qualified relation and no qualified dependant in relation to the specified month, who files a return of income for the taxation year" = true ∧
    x.premise "The individual is an eligible individual in relation to a month specified for a taxation year" = true ∧
    x.premise "The individual files a return of income for the taxation year" = true ∧
    x.premise "The individual has no qualified relation and no qualified dependant in relation to the specified month" = true ∧
    x.performed "Subsection 122.5(3.005), the additional deemed payment for the months specified in subsection (4.5), July 2026 to April 2031, single branch: an eligible individual who files a return of income for the taxation year is deemed to have paid during the specified month, on account of tax payable under this Part for the taxation year, one quarter of the amount, if any, by which A exceeds B, where A is $445 plus the lesser of $234 and 2% of the amount, if any, by which the individual's income for the taxation year exceeds $11,564 (paragraphs (a) and (f)), and B is 5% of the amount, if any, by which the individual's adjusted income for the taxation year in relation to the specified month exceeds $46,432. If A does not exceed B, no amount is deemed paid." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_005_single, and_assoc]

end rule_ITA_122_5_3_005_single

namespace rule_ITA_122_5_3_005_couple

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_005_couple.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_005_couple x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an eligible individual in relation to a month specified for a taxation year, with a qualified relation in relation to the specified month, who files a return of income for the taxation year" = true ∧
    x.premise "The individual is an eligible individual in relation to a month specified for a taxation year" = true ∧
    x.premise "The individual files a return of income for the taxation year" = true ∧
    x.premise "The individual has a qualified relation in relation to the specified month" = true ∧
    x.premise "The number of qualified dependants may be zero or more" = true ∧
    x.performed "Subsection 122.5(3.005), the additional deemed payment for the months specified in subsection (4.5), July 2026 to April 2031, couple branch: an eligible individual with a qualified relation who files a return of income for the taxation year is deemed to have paid during the specified month, on account of tax payable under this Part for the taxation year, one quarter of the amount, if any, by which A exceeds B, where A is $445 for the individual plus $445 for the qualified relation plus $234 times the number of qualified dependants (paragraphs (a), (b) and (d); paragraphs (c), (e) and (f) apply only where there is no qualified relation), and B is 5% of the amount, if any, by which the individual's adjusted income for the taxation year in relation to the specified month exceeds $46,432. If A does not exceed B, no amount is deemed paid." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_005_couple, and_assoc]

end rule_ITA_122_5_3_005_couple

namespace rule_ITA_122_5_3_005_parent

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_005_parent.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_005_parent x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an eligible individual in relation to a month specified for a taxation year, with no qualified relation and one or more qualified dependants in relation to the specified month, who files a return of income for the taxation year" = true ∧
    x.premise "The individual is an eligible individual in relation to a month specified for a taxation year" = true ∧
    x.premise "The individual files a return of income for the taxation year" = true ∧
    x.premise "The individual has no qualified relation in relation to the specified month" = true ∧
    x.premise "The individual has one or more qualified dependants in relation to the specified month" = true ∧
    x.premise "Paragraph (c) of A applies only if the individual is entitled to deduct an amount for the taxation year under subsection 118(1) because of paragraph (b) of the description of B in that subsection in respect of a qualified dependant" = true ∧
    x.performed "Subsection 122.5(3.005), the additional deemed payment for the months specified in subsection (4.5), July 2026 to April 2031, single-parent branch: an eligible individual with no qualified relation and one or more qualified dependants who files a return of income for the taxation year is deemed to have paid during the specified month, on account of tax payable under this Part for the taxation year, one quarter of the amount, if any, by which A exceeds B, where A is the total of $445 (paragraph (a)); a further $445 if the individual is entitled to deduct an amount for the taxation year under subsection 118(1) because of paragraph (b) of the description of B in that subsection in respect of a qualified dependant (paragraph (c)); $234 times the number of qualified dependants other than the one counted under paragraph (c) (paragraph (d)); and $234 (paragraph (e)); and B is 5% of the amount, if any, by which the individual's adjusted income for the taxation year in relation to the specified month exceeds $46,432. If A does not exceed B, no amount is deemed paid. The variable c is 1 where paragraph (c) applies and 0 otherwise." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_005_parent, and_assoc]

end rule_ITA_122_5_3_005_parent

namespace rule_ITA_122_5_3_01

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_01 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The eligible individual is a shared-custody parent in respect of one or more qualified dependants at the beginning of a month" = true ∧
    x.premise "For this purpose, qualified dependant in section 122.6 has the meaning assigned by subsection 122.5(1)" = true ∧
    x.premise "A is the subsection 122.5(3) amount calculated without reference to this subsection" = true ∧
    x.premise "B is the subsection 122.5(3) amount calculated without reference to this subsection and to subparagraph (b)(ii) of the definition eligible individual in section 122.6" = true ∧
    x.candidate "Notwithstanding subsection 122.5(3), where an eligible individual is a shared-custody parent (within the meaning of section 122.6, with qualified dependant read as defined in subsection 122.5(1)) in respect of one or more qualified dependants at the beginning of a month, the amount deemed by subsection 122.5(3) to have been paid during the specified month is one half of (A + B), where A is the amount determined by the formula in subsection 122.5(3) calculated without reference to this subsection, and B is that amount calculated without reference to this subsection and to subparagraph (b)(ii) of the definition eligible individual in section 122.6. Carried as a definition of the deemed amount, by the computation convention. The section 122.6 definition of eligible individual is not encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_01, and_assoc]

end rule_ITA_122_5_3_01

namespace rule_ITA_122_5_3_02

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_02 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The eligible individual is a shared-custody parent in respect of one or more qualified dependants at the beginning of a month" = true ∧
    x.premise "For this purpose, qualified dependant in section 122.6 has the meaning assigned by subsection 122.5(1)" = true ∧
    x.premise "A is the subsection 122.5(3.001) amount calculated without reference to this subsection" = true ∧
    x.premise "B is the subsection 122.5(3.001) amount calculated without reference to this subsection and to subparagraph (b)(ii) of the definition eligible individual in section 122.6" = true ∧
    x.candidate "Notwithstanding subsection 122.5(3.001), where an eligible individual is a shared-custody parent (within the meaning of section 122.6, with qualified dependant read as defined in subsection 122.5(1)) in respect of one or more qualified dependants at the beginning of a month, the amount deemed by subsection 122.5(3.001) to have been paid during the specified month is one half of (A + B), where A is the amount determined by the formula in subsection 122.5(3.001) calculated without reference to this subsection, and B is that amount calculated without reference to this subsection and to subparagraph (b)(ii) of the definition eligible individual in section 122.6. Carried as a definition of the deemed amount, by the computation convention. The section 122.6 definition of eligible individual is not encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_02, and_assoc]

end rule_ITA_122_5_3_02

namespace rule_ITA_122_5_3_03

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_03 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The eligible individual is a shared-custody parent in respect of one or more qualified dependants at the beginning of a month" = true ∧
    x.premise "For this purpose, qualified dependant in section 122.6 has the meaning assigned by subsection 122.5(1)" = true ∧
    x.premise "A is the subsection 122.5(3.002) amount calculated without reference to this subsection" = true ∧
    x.premise "B is the subsection 122.5(3.002) amount calculated without reference to this subsection and to subparagraph (b)(ii) of the definition eligible individual in section 122.6" = true ∧
    x.candidate "Notwithstanding subsection 122.5(3.002), where an eligible individual is a shared-custody parent (within the meaning of section 122.6, with qualified dependant read as defined in subsection 122.5(1)) in respect of one or more qualified dependants at the beginning of a month, the amount deemed by subsection 122.5(3.002) to have been paid during the specified month is one half of (A + B), where A is the amount determined by the formula in subsection 122.5(3.002) calculated without reference to this subsection, and B is that amount calculated without reference to this subsection and to subparagraph (b)(ii) of the definition eligible individual in section 122.6. Carried as a definition of the deemed amount, by the computation convention. The section 122.6 definition of eligible individual is not encoded in this block. As printed, subsection (3.03) opens a parenthesis after 'section 122.6' and does not close it; the statement reads the parenthetical as ending after 'subsection (1)', as in subsections (3.01) and (3.02)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_03, and_assoc]

end rule_ITA_122_5_3_03

namespace rule_ITA_122_5_3_04

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_04 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The eligible individual is a shared-custody parent in respect of one or more qualified dependants at the beginning of a month" = true ∧
    x.premise "For this purpose, qualified dependant in section 122.6 has the meaning assigned by subsection 122.5(1)" = true ∧
    x.premise "A is the subsection 122.5(3.003) amount calculated without reference to this subsection" = true ∧
    x.premise "B is the subsection 122.5(3.003) amount calculated without reference to this subsection and to subparagraph (b)(ii) of the definition eligible individual in section 122.6" = true ∧
    x.candidate "Notwithstanding subsection 122.5(3.003), where an eligible individual is a shared-custody parent (within the meaning of section 122.6, with qualified dependant read as defined in subsection 122.5(1)) in respect of one or more qualified dependants at the beginning of a month, the amount deemed by subsection 122.5(3.003) to have been paid during the specified month is one half of (A + B), where A is the amount determined by the formula in subsection 122.5(3.003) calculated without reference to this subsection, and B is that amount calculated without reference to this subsection and to subparagraph (b)(ii) of the definition eligible individual in section 122.6. Carried as a definition of the deemed amount, by the computation convention. The section 122.6 definition of eligible individual is not encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_04, and_assoc]

end rule_ITA_122_5_3_04

namespace rule_ITA_122_5_3_05

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_05 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The eligible individual is a shared-custody parent in respect of one or more qualified dependants at the beginning of a month" = true ∧
    x.premise "For this purpose, qualified dependant in section 122.6 has the meaning assigned by subsection 122.5(1)" = true ∧
    x.premise "A is the subsection 122.5(3.004) amount calculated without reference to this subsection" = true ∧
    x.premise "B is the subsection 122.5(3.004) amount calculated without reference to this subsection and to subparagraph (b)(ii) of the definition eligible individual in section 122.6" = true ∧
    x.candidate "Notwithstanding subsection 122.5(3.004), where an eligible individual is a shared-custody parent (within the meaning of section 122.6, with qualified dependant read as defined in subsection 122.5(1)) in respect of one or more qualified dependants at the beginning of a month, the amount deemed by subsection 122.5(3.004) to have been paid during the specified month is one half of (A + B), where A is the amount determined by the formula in subsection 122.5(3.004) calculated without reference to this subsection, and B is that amount calculated without reference to this subsection and to subparagraph (b)(ii) of the definition eligible individual in section 122.6. Carried as a definition of the deemed amount, by the computation convention. The section 122.6 definition of eligible individual is not encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_05, and_assoc]

end rule_ITA_122_5_3_05

namespace rule_ITA_122_5_3_06

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_06 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The eligible individual is a shared-custody parent in respect of one or more qualified dependants at the beginning of a month" = true ∧
    x.premise "For this purpose, qualified dependant in section 122.6 has the meaning assigned by subsection 122.5(1)" = true ∧
    x.premise "A is the subsection 122.5(3.005) amount calculated without reference to this subsection" = true ∧
    x.premise "B is the subsection 122.5(3.005) amount calculated without reference to this subsection and to subparagraph (b)(ii) of the definition eligible individual in section 122.6" = true ∧
    x.candidate "Notwithstanding subsection 122.5(3.005), where an eligible individual is a shared-custody parent (within the meaning of section 122.6, with qualified dependant read as defined in subsection 122.5(1)) in respect of one or more qualified dependants at the beginning of a month, the amount deemed by subsection 122.5(3.005) to have been paid during the specified month is one half of (A + B), where A is the amount determined by the formula in subsection 122.5(3.005) calculated without reference to this subsection, and B is that amount calculated without reference to this subsection and to subparagraph (b)(ii) of the definition eligible individual in section 122.6. Carried as a definition of the deemed amount, by the computation convention. The section 122.6 definition of eligible individual is not encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_06, and_assoc]

end rule_ITA_122_5_3_06

namespace rule_ITA_122_5_3_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an eligible individual in relation to a particular month specified for a taxation year" = true ∧
    x.premise "The amount deemed by that subsection to have been paid by the eligible individual during the particular month specified for the taxation year is less than $50" = true ∧
    x.premise "It is reasonable to conclude that the amount deemed by that subsection to have been paid during each subsequent month specified for the taxation year will be less than $50" = true ∧
    x.premise "Both paragraphs (a) and (b) must be met" = true ∧
    x.defeats "122.5(3.2)" = false ∧
    x.candidate "Subsection 122.5(3.2) applies in respect of an eligible individual in relation to a particular month specified for a taxation year, and each subsequent month specified for the taxation year, if the amount deemed by that subsection to have been paid by the eligible individual during the particular month is less than $50, and it is reasonable to conclude that the amount deemed by that subsection to have been paid during each subsequent month specified for the taxation year will be less than $50. Strain: as printed, 'that subsection' refers back to subsection (3.2), which makes the test circular, since the amount (3.2) deems paid in the particular month is the consolidated total. The encoding reads it as the amount that subsections (3) and (3.005) would otherwise deem paid in each month; the text does not state that reading." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_1, and_assoc]

end rule_ITA_122_5_3_1

namespace rule_ITA_122_5_3_2A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_2A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an eligible individual in respect of whom subsection 122.5(3.2) applies" = true ∧
    x.premise "Subsection 122.5(3.2) applies, as fixed by subsection 122.5(3.1)" = true ∧
    x.premise "The amounts consolidated are those deemed by subsections 122.5(3) and (3.005)" = true ∧
    x.performed "If subsection 122.5(3.2) applies, the total of the amounts that would otherwise be deemed by subsections 122.5(3) and (3.005) to have been paid on account of the eligible individual's tax payable under this Part for the taxation year during the particular month specified for the taxation year, and during each subsequent month specified for the taxation year, is deemed to have been paid during the particular specified month. The consolidation is carried in prose; the formula field is not used." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_2A, and_assoc]

end rule_ITA_122_5_3_2A

namespace rule_ITA_122_5_3_2B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_2B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Subsection 122.5(3.2) applies" = true ∧
    x.premise "Only to the extent that the amount is included in an amount deemed paid by subsection 122.5(3.2)" = true ∧
    x.premise "Except for the purpose of subsection 122.5(3.2)" = true ∧
    x.candidate "The amount deemed by subsections 122.5(3) and (3.005) to have been paid by the eligible individual during the subsequent months specified for the taxation year is deemed, except for the purpose of subsection 122.5(3.2), not to have been paid, to the extent that it is included in the amount deemed paid in the particular month. This stops the same amount being paid twice." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_3_2B, and_assoc]

end rule_ITA_122_5_3_2B

namespace rule_ITA_122_5_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Applies for the purposes of section 122.5" = true ∧
    x.candidate "For the purposes of section 122.5, the months specified for a taxation year are July and October of the immediately following taxation year and January and April of the second immediately following taxation year. Subsections 122.5(4.1) to (4.5) fix other months for particular payments." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_4, and_assoc]

end rule_ITA_122_5_4

namespace rule_ITA_122_5_4_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_4_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Applies for the purposes of section 122.5" = true ∧
    x.premise "Applies to the payment under subsection 122.5(3.001)" = true ∧
    x.candidate "Notwithstanding subsection 122.5(4) and for the purposes of section 122.5, the month specified for subsection 122.5(3.001) is fixed: May 2020 (or an earlier month designated by the Minister); taxation year 2018. The Minister's power to designate an earlier month is not encoded as a separate power rule." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_4_1, and_assoc]

end rule_ITA_122_5_4_1

namespace rule_ITA_122_5_4_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_4_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Applies for the purposes of section 122.5" = true ∧
    x.premise "Applies to the payment under subsection 122.5(3.002)" = true ∧
    x.candidate "Notwithstanding subsection 122.5(4) and for the purposes of section 122.5, the month specified for subsection 122.5(3.002) is fixed: October 2022; taxation year 2021." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_4_2, and_assoc]

end rule_ITA_122_5_4_2

namespace rule_ITA_122_5_4_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_4_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Applies for the purposes of section 122.5" = true ∧
    x.premise "Applies to the payment under subsection 122.5(3.003)" = true ∧
    x.candidate "Notwithstanding subsection 122.5(4) and for the purposes of section 122.5, the month specified for subsection 122.5(3.003) is fixed: January 2023; taxation year 2021." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_4_3, and_assoc]

end rule_ITA_122_5_4_3

namespace rule_ITA_122_5_4_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_4_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Applies for the purposes of section 122.5" = true ∧
    x.premise "Applies to the payment under subsection 122.5(3.004)" = true ∧
    x.candidate "Notwithstanding subsection 122.5(4) and for the purposes of section 122.5, the month specified for subsection 122.5(3.004) is fixed: January 2026; taxation year 2024." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_4_4, and_assoc]

end rule_ITA_122_5_4_4

namespace rule_ITA_122_5_4_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_4_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Applies for the purposes of section 122.5" = true ∧
    x.premise "Twenty months, from July 2026 to April 2031" = true ∧
    x.premise "July or October: the taxation year is the immediately preceding taxation year" = true ∧
    x.premise "January or April: the taxation year is the second preceding taxation year" = true ∧
    x.candidate "Notwithstanding subsection 122.5(4) and for the purposes of section 122.5, the months specified in subsection 122.5(3.005) are July 2026, October 2026, January 2027, April 2027, July 2027, October 2027, January 2028, April 2028, July 2028, October 2028, January 2029, April 2029, July 2029, October 2029, January 2030, April 2030, July 2030, October 2030, January 2031 and April 2031. For a month specified in July or October, the taxation year is the immediately preceding taxation year; for January or April, it is the second preceding taxation year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_4_5, and_assoc]

end rule_ITA_122_5_4_5

namespace rule_ITA_122_5_4_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_4_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The month is a month specified in subsection 122.5(4.5)" = true ∧
    x.candidate "Notwithstanding subsection 122.5(3), the amount that an eligible individual in relation to a month specified in subsection 122.5(4.5) is deemed to have paid during the specified month under subsection 122.5(3) is deemed to be nil for that specified month. For those twenty months the (3.005) payment takes the place of the (3) payment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_4_6, and_assoc]

end rule_ITA_122_5_4_6

namespace rule_ITA_122_5_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "two individuals each the qualified relation of the other, and the Minister" = true ∧
    x.premise "The individual is a qualified relation of another individual in relation to the specified month" = true ∧
    x.premise "Both individuals would be eligible individuals in relation to the specified month but for this subsection" = true ∧
    x.premise "Only the individual the Minister designates is the eligible individual" = true ∧
    x.defeats "122.5(1)" = false ∧
    x.candidate "If an individual is a qualified relation of another individual in relation to a month specified for a taxation year and both would be, but for subsection 122.5(5), eligible individuals in relation to the specified month, only the individual that the Minister designates is the eligible individual in relation to the specified month. The Minister's designation is carried in the condition, not as a separate power rule." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_5, and_assoc]

end rule_ITA_122_5_5

namespace rule_ITA_122_5_6a

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_6a x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The person would, but for subsection 122.5(6), be the qualified dependant of two or more individuals in relation to the month" = true ∧
    x.premise "Those individuals agree on one of them" = true ∧
    x.candidate "If a person would, but for subsection 122.5(6), be the qualified dependant of two or more individuals in relation to a month specified for a taxation year, the person is deemed to be a qualified dependant, in relation to that month, of the one of those individuals on whom those individuals agree." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_6a, and_assoc]

end rule_ITA_122_5_6a

namespace rule_ITA_122_5_6b

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_6b x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The person would, but for subsection 122.5(6), be the qualified dependant of two or more individuals in relation to the month" = true ∧
    x.premise "There is no agreement under paragraph 122.5(6)(a)" = true ∧
    x.premise "Eligible individual is read in the section 122.6 sense, at the beginning of the month" = true ∧
    x.candidate "In the absence of an agreement under paragraph 122.5(6)(a), the person is deemed to be, in relation to that month, a qualified dependant of the individuals, if any, who are, at the beginning of that month, eligible individuals (within the meaning of section 122.6, with qualified dependant read as defined in subsection 122.5(1)) in respect of that person. The section 122.6 definition of eligible individual is not encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_6b, and_assoc]

end rule_ITA_122_5_6b

namespace rule_ITA_122_5_6c

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_6c x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The person would, but for subsection 122.5(6), be the qualified dependant of two or more individuals in relation to the month" = true ∧
    x.premise "Neither paragraph 122.5(6)(a) nor paragraph 122.5(6)(b) settles the case" = true ∧
    x.candidate "In any other case, the person is deemed to be, in relation to that month, a qualified dependant only of the individual that the Minister designates." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_6c, and_assoc]

end rule_ITA_122_5_6c

namespace rule_ITA_122_5_6_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_6_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual" = true ∧
    x.premise "One of the events in paragraphs (a) to (c) occurs" = true ∧
    x.premise "(a) the individual ceases to be an eligible individual" = true ∧
    x.premise "(b) a person becomes or ceases to be the individual's qualified relation" = true ∧
    x.premise "(c) a person ceases to be a qualified dependant of the individual, otherwise than because of attaining the age of 19 years" = true ∧
    x.premise "Deadline: before the end of the month following the month in which the event occurs" = true ∧
    x.performed "An individual shall notify the Minister, before the end of the month following the month in which the event occurs, when the individual ceases to be an eligible individual, when a person becomes or ceases to be the individual's qualified relation, or when a person ceases to be a qualified dependant of the individual otherwise than because of attaining the age of 19 years." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_6_1, and_assoc]

end rule_ITA_122_5_6_1

namespace rule_ITA_122_5_6_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_6_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Applies for the purpose of section 122.5" = true ∧
    x.premise "The person is non-resident at any time in the taxation year" = true ∧
    x.candidate "For the purpose of section 122.5, the income of a person who is non-resident at any time in a taxation year is deemed to be equal to the amount that would be the person's income for the year if the person were resident in Canada throughout the year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_6_2, and_assoc]

end rule_ITA_122_5_6_2

namespace rule_ITA_122_5_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.GstHstCredit.rule_ITA_122_5_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Applies for the purpose of section 122.5" = true ∧
    x.premise "The individual becomes bankrupt in the taxation year" = true ∧
    x.candidate "For the purpose of section 122.5, if an individual becomes bankrupt in a taxation year, the individual's income for the taxation year includes the individual's income for the taxation year that begins on January 1 of the calendar year that includes the date of bankruptcy." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.GstHstCredit.rule_ITA_122_5_7, and_assoc]

end rule_ITA_122_5_7

end CaLaw.Semantics.NextOtherGstHstCredit
