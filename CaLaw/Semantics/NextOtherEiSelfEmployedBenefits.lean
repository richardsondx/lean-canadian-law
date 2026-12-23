import CaLaw.Rules.EiSelfEmployedBenefits
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherEiSelfEmployedBenefits
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_EIA_152_01_BDD

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_01_BDD x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“balance-due day” of a self-employed person for a year: (a) if the person died after October in the year and before May in the following year, the day 6 months after the day of death; (b) in any other case, April 30 in the following year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_01_BDD, and_assoc]

end rule_EIA_152_01_BDD

namespace rule_EIA_152_01_BUS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_01_BUS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“business” includes a profession, calling, trade, manufacture or undertaking of any kind whatever, and an adventure or concern in the nature of trade, but does not include an office or employment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_01_BUS, and_assoc]

end rule_EIA_152_01_BUS

namespace rule_EIA_152_01_DIS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_01_DIS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“disentitled” means not entitled under sections 49, 50, 152.03, 152.15 or 152.2 or under the regulations. Sections 49 and 50 sit in Part I and are named gaps for this slice." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_01_DIS, and_assoc]

end rule_EIA_152_01_DIS

namespace rule_EIA_152_01_ICB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_01_ICB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“initial claim for benefits” means a claim made for the purpose of establishing a self-employed person’s benefit period." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_01_ICB, and_assoc]

end rule_EIA_152_01_ICB

namespace rule_EIA_152_01_QP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_01_QP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“qualifying period” means the period described in section 152.08 (encoded at EIA-152.08-1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_01_QP, and_assoc]

end rule_EIA_152_01_QP

namespace rule_EIA_152_01_SEP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_01_SEP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“self-employed person” means an individual who (a) is or was engaged in a business, or (b) is employed but does not have insurable employment by reason of paragraph 5(2)(b). Individuals to whom Part VIII regulations apply, and individuals whose employment is included in insurable employment by a paragraph 5(4)(c) regulation, are not included. The definition of “family member” in this subsection was repealed in 2017 and is not encoded; the term as used in ss. 152.06 to 152.062 takes its meaning from the regulations and is a named gap." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_01_SEP, and_assoc]

end rule_EIA_152_01_SEP

namespace rule_EIA_152_01_WP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_01_WP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“waiting period” means the one week of the benefit period described in section 152.15 (encoded at EIA-152.15)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_01_WP, and_assoc]

end rule_EIA_152_01_WP

namespace rule_EIA_152_01_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_01_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Amount of self-employed earnings for a year: (a) for a paragraph (a) individual, the aggregate of (i) business income computed under the Income Tax Act (excluding a business more than half of whose gross revenue was rent from land or buildings) minus all business losses computed under that Act, and (ii) income from employment described in paragraph 5(6)(c) excluded from insurable employment by a subsection 5(6) regulation; (b) for a paragraph (b) individual, the insurable earnings the person would have had if the employment had not been excluded; (c) for an individual in both paragraphs, the aggregate of both amounts. The computation is an Income Tax Act computation over several cases and stays in prose; the statement says so." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_01_2, and_assoc]

end rule_EIA_152_01_2

namespace rule_EIA_152_01_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_01_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For clause (2)(a)(i)(A), the income of an Indian (Indian Act, s. 2(1)) on a reserve is calculated without reference to paragraph 81(1)(a) of the Income Tax Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_01_3, and_assoc]

end rule_EIA_152_01_3

namespace rule_EIA_152_01_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_01_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For this Part, a week of unemployment for a self-employed person is a week of unemployment as defined or determined in accordance with the regulations (s. 152.33(a) is the regulation power)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_01_4, and_assoc]

end rule_EIA_152_01_4

namespace rule_EIA_152_01_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_01_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Rounding: a reference in this Part to an amount equal to a percentage or fraction of earnings or benefits in a period is rounded to the nearest multiple of one dollar, or to the higher multiple if the amount is equidistant from two multiples." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_01_5, and_assoc]

end rule_EIA_152_01_5

namespace rule_EIA_152_02_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_02_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Scope of the Part: this Part applies in respect of every self-employed person who is a Canadian citizen or a permanent resident (Immigration and Refugee Protection Act, s. 2(1)) who has entered into an agreement with the Commission regarding the application of this Part." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_02_1, and_assoc]

end rule_EIA_152_02_1

namespace rule_EIA_152_02_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_02_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "152.02(4)" = false ∧
    x.defeats "152.02(5)" = false ∧
    x.defeats "152.02(6)" = false ∧
    x.defeats "152.02(7)" = false ∧
    x.candidate "Term of agreement: subject to subsections (4) to (7), the agreements are of indefinite duration." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_02_2, and_assoc]

end rule_EIA_152_02_2

namespace rule_EIA_152_02_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_02_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.invoked "The Commission may fix the form and the conditions of the agreements under this Part." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_02_3, and_assoc]

end rule_EIA_152_02_3

namespace rule_EIA_152_02_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_02_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Termination of agreement: an agreement is deemed to be terminated if any circumstance set out in the regulations exists. It may also be terminated, by notice to the Commission in the prescribed form and manner, by the individual who entered into it, if the notice is given before any benefits are paid under this Part or, if benefits have been paid, if a prescribed circumstance exists. It may not be terminated in any other manner or at any other time." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_02_4, and_assoc]

end rule_EIA_152_02_4

namespace rule_EIA_152_02_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_02_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Date of deemed termination: if an agreement is deemed to be terminated as a result of circumstances set out in the regulations, it is deemed to be terminated on the prescribed date." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_02_5, and_assoc]

end rule_EIA_152_02_5

namespace rule_EIA_152_02_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_02_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Date of termination on notice: if notice is given under subsection (4), the agreement is terminated on December 31 of the year the notice is given, unless (a) a benefit period is established under this Part for the individual in the period from the notice date to December 31, in which case the notice is deemed never to have been given, or (b) the individual withdraws the notice in the prescribed manner before December 31." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_02_6, and_assoc]

end rule_EIA_152_02_6

namespace rule_EIA_152_02_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_02_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Sixty-day exception: despite subsection (6), if the notice is given within 60 days after the agreement was entered into, the agreement is deemed never to have been entered into." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_02_7, and_assoc]

end rule_EIA_152_02_7

namespace rule_EIA_152_03_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_03_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "Subject to this Part" = true ∧
    x.premise "The person ceased to work as a self-employed person because of a prescribed illness, injury or quarantine" = true ∧
    x.premise "The person would be otherwise working" = true ∧
    x.premise "The person is unable to work as a self-employed person for that reason" = true ∧
    x.defeats "this Part" = false ∧
    x.performed "Sickness entitlement: subject to this Part, a self-employed person who ceases to work as a self-employed person because of a prescribed illness, injury or quarantine and who would be otherwise working is entitled to receive benefits while unable to work as a self-employed person for that reason (prose conditions marked debt)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_03_1, and_assoc]

end rule_EIA_152_03_1

namespace rule_EIA_152_03_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_03_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "Benefits are payable to the person under any of sections 152.05 to 152.062" = true ∧
    x.performed "Sickness entitlement without ceasing work: a self-employed person to whom benefits are payable under any of sections 152.05 to 152.062 is entitled to benefits under subsection (1) even though the person did not cease to work because of a prescribed illness, injury or quarantine and would not be working even without it (prose conditions marked debt)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_03_1_1, and_assoc]

end rule_EIA_152_03_1_1

namespace rule_EIA_152_03_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_03_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "Benefits are payable as a result of illness, injury or quarantine" = true ∧
    x.premise "Allowances, money or other benefits are payable for that illness, injury or quarantine under a provincial law" = true ∧
    x.performed "Provincial sickness offset: if benefits are payable as a result of illness, injury or quarantine and allowances, money or other benefits are payable for it under a provincial law, the benefits under this Part shall be reduced or eliminated as prescribed (prose conditions marked debt)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_03_2, and_assoc]

end rule_EIA_152_03_2

namespace rule_EIA_152_03_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_03_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "Subject to subsection 152.18(3)" = true ∧
    x.premise "Benefits are payable under this section for a week of unemployment" = true ∧
    x.premise "Plan benefits are payable for that week under an employer plan with a reduced employer premium under subsection 69(1) regulations" = true ∧
    x.defeats "152.18(3)" = false ∧
    x.performed "Employer plan deduction (sickness): subject to subsection 152.18(3) (undeclared earnings), if benefits are payable under this section for a week of unemployment, allowances, money or other benefits payable for that week under an employer plan whose employer premium was reduced under subsection 69(1) regulations shall be deducted (prose conditions marked debt). Subsection 69(1) sits in Part III and is a named gap." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_03_3, and_assoc]

end rule_EIA_152_03_3

namespace rule_EIA_152_03_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_03_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a self-employed person" = true ∧
    x.premise "The person is not one referred to in subsection (1.1)" = true ∧
    x.premise "Were it not for the prescribed illness, injury or quarantine, the person would be deemed under the regulations to be not working" = true ∧
    x.performed "Sickness disentitlement: a self-employed person, other than one referred to in subsection (1.1), is not entitled to benefits under subsection (1) if, were it not for the illness, injury or quarantine, the person would be deemed under the regulations to be not working (s. 152.33(e) is the regulation power; prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_03_4, and_assoc]

end rule_EIA_152_03_4

namespace rule_EIA_152_04_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_04_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "Subject to this Part" = true ∧
    x.premise "The self-employed person proves her pregnancy" = true ∧
    x.defeats "this Part" = false ∧
    x.performed "Maternity entitlement: subject to this Part, benefits are payable to a self-employed person who proves her pregnancy (prose conditions marked debt)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_04_1, and_assoc]

end rule_EIA_152_04_1

namespace rule_EIA_152_04_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_04_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "152.14(1)" = false ∧
    x.candidate "Maternity window: subject to section 152.14, benefits are payable for each week of unemployment in the period beginning the earlier of 12 weeks before the expected confinement week and the actual confinement week, and ending 17 weeks after the later of those two weeks." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_04_2, and_assoc]

end rule_EIA_152_04_2

namespace rule_EIA_152_04_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_04_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "Benefits are payable for unemployment caused by pregnancy" = true ∧
    x.premise "Allowances, money or other benefits are payable for that pregnancy under a provincial law" = true ∧
    x.performed "Provincial pregnancy offset: when benefits are payable for unemployment caused by pregnancy and allowances, money or other benefits are payable for that pregnancy under a provincial law, the benefits under this Part shall be reduced or eliminated as prescribed (prose conditions marked debt)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_04_3, and_assoc]

end rule_EIA_152_04_3

namespace rule_EIA_152_04_3_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_04_3_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Waiting-period presumption: for serving the waiting period under section 152.15, the week immediately before the subsection (2) period is deemed to be a week included in that period." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_04_3_1, and_assoc]

end rule_EIA_152_04_3_1

namespace rule_EIA_152_04_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_04_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "Subject to subsection 152.18(3)" = true ∧
    x.premise "Benefits are payable under this section for a week of unemployment" = true ∧
    x.premise "Plan benefits are payable for that week under an employer plan with a reduced employer premium under subsection 69(1) regulations" = true ∧
    x.defeats "152.18(3)" = false ∧
    x.performed "Employer plan deduction (maternity): subject to subsection 152.18(3), if benefits are payable under this section for a week of unemployment, allowances, money or other benefits payable for that week under an employer plan whose employer premium was reduced under subsection 69(1) regulations shall be deducted (prose conditions marked debt)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_04_4, and_assoc]

end rule_EIA_152_04_4

namespace rule_EIA_152_04_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_04_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Hospitalization extension: if a child born of the pregnancy is hospitalized, the subsection (2) period is extended by the number of weeks the child is hospitalized." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_04_5, and_assoc]

end rule_EIA_152_04_5

namespace rule_EIA_152_04_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_04_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Maternity extension cap: the extended period ends no later than 52 weeks after the week of confinement." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_04_6, and_assoc]

end rule_EIA_152_04_6

namespace rule_EIA_152_05_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_05_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "Subject to this Part" = true ∧
    x.premise "The care is for one or more new-born children of the person, or children placed with the person for adoption under the laws of the province of residence" = true ∧
    x.defeats "this Part" = false ∧
    x.performed "Parental entitlement: subject to this Part, benefits are payable to a self-employed person to care for one or more new-born children of the person or one or more children placed with the person for adoption under the adoption laws of the province of residence (prose conditions marked debt)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_05_1, and_assoc]

end rule_EIA_152_05_1

namespace rule_EIA_152_05_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_05_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a self-employed person" = true ∧
    x.performed "Parental election: in a claim under this section, the self-employed person shall elect the maximum number of weeks in either subparagraph 152.14(1)(b)(i) (35, standard) or (ii) (61, extended) for which benefits may be paid." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_05_1_1, and_assoc]

end rule_EIA_152_05_1_1

namespace rule_EIA_152_05_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_05_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Irrevocability of election: the election is irrevocable once benefits are paid under this section or under section 23 in respect of the same child or children." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_05_1_2, and_assoc]

end rule_EIA_152_05_1_2

namespace rule_EIA_152_05_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_05_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "First to elect: if two self-employed persons each claim under this section, or one claims under this section and another person claims under section 23, for the same child or children, the election made by the first person to claim under either section is binding on both persons." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_05_1_3, and_assoc]

end rule_EIA_152_05_1_3

namespace rule_EIA_152_05_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_05_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "152.14(1)" = false ∧
    x.candidate "Parental window: subject to section 152.14, benefits are payable for each week of unemployment in the period beginning with the week the child is born or actually placed for adoption and ending 52 weeks after that week." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_05_2, and_assoc]

end rule_EIA_152_05_2

namespace rule_EIA_152_05_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_05_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Hospital extension (parental): if the child is hospitalized during the subsection (2) period, the period is extended by the number of weeks of hospitalization." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_05_3, and_assoc]

end rule_EIA_152_05_3

namespace rule_EIA_152_05_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_05_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Hospital extension cap: no extension under subsection (3) may make the subsection (2) period longer than 104 weeks." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_05_4, and_assoc]

end rule_EIA_152_05_4

namespace rule_EIA_152_05_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_05_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Multi-reason extension (parental window): if benefits were paid for more than one of the reasons in paragraphs 152.14(1)(a) to (f), the maximum total weeks for those reasons is greater than 50, and benefits were paid for the paragraph (b) reason for fewer than the applicable maximum, the subsection (2) period is extended so benefits may be paid up to that paragraph (b) maximum." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_05_5, and_assoc]

end rule_EIA_152_05_5

namespace rule_EIA_152_05_5_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_05_5_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Extended-parental-only extension: if no benefits were paid for any reason in paragraph 152.14(1)(a), (c), (d), (e) or (f) and benefits were paid for the paragraph (b) reason under the subparagraph (ii) (extended) maximum, the subsection (2) period is extended by 26 weeks so benefits may be paid up to that maximum." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_05_5_1, and_assoc]

end rule_EIA_152_05_5_1

namespace rule_EIA_152_05_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_05_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Extension cap under subsection (5): the extension must not make the subsection (2) period longer than the maximum benefit period calculated under subsection 152.11(16)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_05_6, and_assoc]

end rule_EIA_152_05_6

namespace rule_EIA_152_05_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_05_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Extension cap under s. 152.11: an extension under one or more of subsections 152.11(11) to (14.1) must not make the subsection (2) period longer than 104 weeks." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_05_7, and_assoc]

end rule_EIA_152_05_7

namespace rule_EIA_152_05_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_05_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "Benefits are payable for the reasons set out in this section" = true ∧
    x.premise "Allowances, money or other benefits are payable for the same reasons under a provincial law" = true ∧
    x.performed "Provincial parental offset: if benefits are payable for the reasons in this section and allowances, money or other benefits are payable for the same reasons under a provincial law, the benefits under this Part are to be reduced or eliminated as prescribed (prose conditions marked debt). Subsections (8) to (10) of this section were repealed in 2012 and are not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_05_11, and_assoc]

end rule_EIA_152_05_11

namespace rule_EIA_152_05_12

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_05_12 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Division of parental weeks: if two self-employed persons claim under this section, or one claims under this section and another person claims under section 23, for the same child or children, the weeks payable under this section, section 23 or both may be divided between them up to 40 weeks (standard election) or 69 weeks (extended election). If they cannot agree, the weeks are divided under the prescribed rules." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_05_12, and_assoc]

end rule_EIA_152_05_12

namespace rule_EIA_152_05_13S

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_05_13S x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Maximum divisible weeks, standard election: for greater certainty, where a self-employed person claims under this section and another person claims under section 23 for the same child or children, the total weeks payable under both sections that may be divided may not exceed 40 if the elected maximum is under subparagraph 152.14(1)(b)(i) or 12(3)(b)(i). The typed formula computes the combined divided weeks: each claimant capped at 35, the pair capped at 40 (the per-claimant cap is s. 152.05(13.01))." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_05_13S, and_assoc]

end rule_EIA_152_05_13S

namespace rule_EIA_152_05_13E

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_05_13E x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Maximum divisible weeks, extended election: for greater certainty, the total weeks payable under this section and section 23 that may be divided may not exceed 69 if the elected maximum is under subparagraph 152.14(1)(b)(ii) or 12(3)(b)(ii). The typed formula computes the combined divided weeks: each claimant capped at 61, the pair capped at 69." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_05_13E, and_assoc]

end rule_EIA_152_05_13E

namespace rule_EIA_152_05_13_01

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_05_13_01 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Per-claimant cap on division: even if the weeks are divided under subsections (12) and (13), the maximum weeks payable to a claimant is 35 or 61, in accordance with the election under subsection (1.1) or 23(1.1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_05_13_01, and_assoc]

end rule_EIA_152_05_13_01

namespace rule_EIA_152_05_14

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_05_14 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a self-employed person" = true ∧
    x.premise "One of the paragraph (a) to (d) grounds holds: prior served waiting period for the same child, another claimant serving it, a concurrent claimant electing to serve it, or prescribed requirements met" = true ∧
    x.invoked "Waiting period deferral (parental): a self-employed person claiming under this section may defer the waiting period until another claim in the same benefit period otherwise than under section 152.04 or this section, if (a) the person already claimed under s. 152.04 or this section for the same child and served the waiting period, (b) another self-employed person claimed under s. 152.04 or this section for the same child and served or is serving it, (c) another self-employed person is claiming at the same time and elects to serve it, or (d) the person or another self-employed person meets the prescribed requirements (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_05_14, and_assoc]

end rule_EIA_152_05_14

namespace rule_EIA_152_05_15

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_05_15 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Cross-Part waiting period: if a self-employed person claims under this Part and another person claims under section 22 or 23 for the same child or children and one of them has served or elected to serve the waiting period, then (a) the self-employed person, if not the one who served or elected, is not required to serve a waiting period, or (b) the section 22 or 23 claimant, if not that one, may defer the waiting period under section 23." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_05_15, and_assoc]

end rule_EIA_152_05_15

namespace rule_EIA_152_06_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_06_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "Subject to this Part" = true ∧
    x.premise "A medical doctor or nurse practitioner has issued a certificate stating the family member has a serious medical condition with a significant risk of death within 26 weeks" = true ∧
    x.premise "The certificate states the family member requires the care or support of one or more other family members" = true ∧
    x.defeats "this Part" = false ∧
    x.performed "Compassionate care entitlement: subject to this Part, benefits are payable to a self-employed person if a medical doctor or nurse practitioner has issued a certificate stating that (a) a family member has a serious medical condition with a significant risk of death within 26 weeks from the certificate date (or from the certified date for an earlier claim), and (b) the family member requires the care or support of one or more other family members. “family member” takes its meaning from the regulations in this Part and is a named gap (prose conditions marked debt)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_06_1, and_assoc]

end rule_EIA_152_06_1

namespace rule_EIA_152_06_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_06_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.invoked "Prescribed practitioner: in the circumstances set out in the regulations, the subsection (1) certificate may be issued by a member of a prescribed class of medical practitioners." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_06_2, and_assoc]

end rule_EIA_152_06_2

namespace rule_EIA_152_06_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_06_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "152.14(1)" = false ∧
    x.candidate "Compassionate care window: subject to section 152.14, benefits are payable for each week of unemployment in the period beginning on the first day of the week of the first qualifying certificate (or of the certified date for an earlier claim) and ending on the last day of the week in which benefits are exhausted, the family member dies, or the 52-week period after that first day ends." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_06_3, and_assoc]

end rule_EIA_152_06_3

namespace rule_EIA_152_06_3_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_06_3_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "152.06(3)" = false ∧
    x.defeats "50(8.1)" = false ∧
    x.candidate "No additional certificate: for greater certainty, but subject to subsections (3) and 50(8.1), benefits under this section may be payable after the 26-week period in paragraph (1)(a) without a medical doctor or nurse practitioner issuing an additional subsection (1) certificate. Subsection 50(8.1) sits in Part I and is a named gap." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_06_3_1, and_assoc]

end rule_EIA_152_06_3_1

namespace rule_EIA_152_06_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_06_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Shorter prescribed period: if a shorter period is prescribed for this section, (a) the subsection (1) certificate must state a significant risk of death within that period, and (b) that period applies for subparagraph (3)(b)(iii)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_06_4, and_assoc]

end rule_EIA_152_06_4

namespace rule_EIA_152_06_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_06_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "152.06(3)" = false ∧
    x.candidate "Exception to the early-claim start: subparagraph (3)(a)(ii) does not apply to a claim if (a) all benefits that may otherwise have been payable on the claim are already exhausted when the certificate is filed, (b) the subsection (3) period start has already been determined for the family member and filing would move it earlier, or (c) the claim is made in other circumstances set out in the regulations." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_06_5, and_assoc]

end rule_EIA_152_06_5

namespace rule_EIA_152_06_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_06_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a self-employed person" = true ∧
    x.premise "One of the paragraph (a) to (c) grounds holds: another claimant served or is serving the waiting period, a concurrent claimant elects to serve it, or prescribed requirements are met" = true ∧
    x.invoked "Waiting period deferral (compassionate care): a self-employed person claiming under this section may defer the waiting period until another claim in the same benefit period if (a) another claimant claimed under this section or section 23.1 for the same family member in the subsection (3) period and served or is serving the waiting period, (b) another claimant is claiming at the same time under either section and elects to serve it, or (c) the person or another such claimant meets the prescribed requirements (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_06_6, and_assoc]

end rule_EIA_152_06_6

namespace rule_EIA_152_06_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_06_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Division of compassionate care weeks: if a self-employed person claims under this section and another person claims under this section or section 23.1 for the same family member, any remaining weeks payable under either section, up to 26 weeks, may be divided as they agree. If they cannot agree, the weeks are divided under the prescribed rules." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_06_7, and_assoc]

end rule_EIA_152_06_7

namespace rule_EIA_152_06_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_06_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Maximum divisible compassionate care weeks: for greater certainty, where a self-employed person claims under this section and another person claims under section 23.1 for the same family member, the total weeks payable under both sections that may be divided may not exceed 26. The typed formula computes the combined divided weeks capped at 26." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_06_8, and_assoc]

end rule_EIA_152_06_8

namespace rule_EIA_152_06_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_06_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "Benefits are payable for the reasons set out in this section" = true ∧
    x.premise "Allowances, money or other benefits are payable under a provincial law for the same or substantially the same reasons" = true ∧
    x.performed "Provincial compassionate care offset: if benefits are payable for the reasons in this section and allowances, money or other benefits are payable under a provincial law for the same or substantially the same reasons, the benefits under this section shall be reduced or eliminated as prescribed (prose conditions marked debt)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_06_9, and_assoc]

end rule_EIA_152_06_9

namespace rule_EIA_152_061_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_061_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "Subject to this Part" = true ∧
    x.premise "The person is a family member of a critically ill child" = true ∧
    x.premise "The claim is to care for or support that child" = true ∧
    x.premise "A medical doctor or nurse practitioner certificate states the child is critically ill, needs family care or support, and sets out the period of that need" = true ∧
    x.defeats "this Part" = false ∧
    x.performed "Critically ill child entitlement: subject to this Part, benefits are payable to a self-employed person who is a family member of a critically ill child, to care for or support that child, if a medical doctor or nurse practitioner has issued a certificate that (a) states the child is a critically ill child and requires the care or support of one or more family members, and (b) sets out the period the child requires that care or support. “critically ill child” and “family member” take their meanings from the regulations in this Part and are named gaps (prose conditions marked debt)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_061_1, and_assoc]

end rule_EIA_152_061_1

namespace rule_EIA_152_061_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_061_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.invoked "Prescribed practitioner (child): in the circumstances set out in the regulations, the subsection (1) certificate may be issued by a member of a prescribed class of medical practitioners." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_061_2, and_assoc]

end rule_EIA_152_061_2

namespace rule_EIA_152_061_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_061_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "152.14(1)" = false ∧
    x.candidate "Critically ill child window: subject to section 152.14, benefits are payable for each week of unemployment in the period beginning on the first day of the week of the first qualifying certificate (or of the certified date for an earlier claim) and ending on the last day of the week in which benefits are exhausted, the child dies, or 52 weeks from that first day expire." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_061_3, and_assoc]

end rule_EIA_152_061_3

namespace rule_EIA_152_061_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_061_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "152.061(3)" = false ∧
    x.candidate "Exception to the early-claim start (child): subparagraph (3)(a)(ii) does not apply to a claim if (a) all benefits that may otherwise have been payable on the claim are already exhausted when the certificate is filed, (b) the subsection (3) period start has already been determined and filing would move it earlier, or (c) the claim is made in other circumstances set out in the regulations. Subsections (4) and (7) of this section were repealed in 2017 and are not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_061_5, and_assoc]

end rule_EIA_152_061_5

namespace rule_EIA_152_061_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_061_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a self-employed person" = true ∧
    x.premise "One of the paragraph (a) to (c) grounds holds" = true ∧
    x.invoked "Waiting period deferral (critically ill child): a self-employed person claiming under this section may defer the waiting period until another claim in the same benefit period if (a) another claimant claimed under this section or section 23.2 for the same child in the subsection (3) period and served or is serving the waiting period, (b) another claimant is claiming at the same time under either section and elects to serve it, or (c) the person or another such claimant meets the prescribed requirements (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_061_6, and_assoc]

end rule_EIA_152_061_6

namespace rule_EIA_152_061_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_061_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Division of critically ill child weeks: if a self-employed person claims under this section and another person claims under this section or section 23.2 for the same child, any remaining weeks payable under either section, up to 35 weeks, may be divided as they agree. If they cannot agree, the weeks are divided under the prescribed rules." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_061_8, and_assoc]

end rule_EIA_152_061_8

namespace rule_EIA_152_061_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_061_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Maximum divisible critically ill child weeks: for greater certainty, where a self-employed person claims under this section and another person claims under section 23.2 for the same child, the total weeks payable under both sections that may be divided must not exceed 35. The typed formula computes the combined divided weeks capped at 35." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_061_9, and_assoc]

end rule_EIA_152_061_9

namespace rule_EIA_152_061_10

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_061_10 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.performed "No overlap with compassionate care (child): benefits under section 23.1 or 152.06 are not payable in respect of a child during the subsection (3) or 23.2(3) period established for that child." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_061_10, and_assoc]

end rule_EIA_152_061_10

namespace rule_EIA_152_061_10_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_061_10_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.performed "No critically ill adult benefits after child benefits: benefits under section 23.3 or 152.062 are not payable during the 52 weeks beginning on the first day of the week in paragraph (3)(a), in respect of a person who was a critically ill child, if benefits were paid for that person under this section." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_061_10_1, and_assoc]

end rule_EIA_152_061_10_1

namespace rule_EIA_152_061_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_061_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "Benefits are payable for the reasons set out in this section" = true ∧
    x.premise "Allowances, money or other benefits are payable under a provincial law for the same or substantially the same reasons" = true ∧
    x.performed "Provincial offset (critically ill child): when benefits are payable for the reasons in this section and allowances, money or other benefits are payable under a provincial law for the same or substantially the same reasons, the benefits under this section shall be reduced or eliminated as prescribed (prose conditions marked debt)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_061_11, and_assoc]

end rule_EIA_152_061_11

namespace rule_EIA_152_062_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_062_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "Subject to this Part" = true ∧
    x.premise "The person is a family member of a critically ill adult" = true ∧
    x.premise "The claim is to care for or support that adult" = true ∧
    x.premise "A medical doctor or nurse practitioner certificate states the adult is critically ill, needs family care or support, and sets out the period of that need" = true ∧
    x.defeats "this Part" = false ∧
    x.performed "Critically ill adult entitlement: subject to this Part, benefits are payable to a self-employed person who is a family member of a critically ill adult, to care for or support that adult, if a medical doctor or nurse practitioner has issued a certificate that (a) states the adult is a critically ill adult and requires the care or support of one or more family members, and (b) sets out the period the adult requires that care or support (prose conditions marked debt)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_062_1, and_assoc]

end rule_EIA_152_062_1

namespace rule_EIA_152_062_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_062_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.invoked "Prescribed practitioner (adult): in the circumstances set out in the regulations, the subsection (1) certificate may be issued by a member of a prescribed class of medical practitioners." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_062_2, and_assoc]

end rule_EIA_152_062_2

namespace rule_EIA_152_062_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_062_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "152.14(1)" = false ∧
    x.candidate "Critically ill adult window: subject to section 152.14, benefits are payable for each week of unemployment in the period beginning on the first day of the week of the first qualifying certificate (or of the certified date for an earlier claim) and ending on the last day of the week in which benefits are exhausted, the adult dies, or the 52 weeks after that first day expire." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_062_3, and_assoc]

end rule_EIA_152_062_3

namespace rule_EIA_152_062_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_062_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "152.062(3)" = false ∧
    x.candidate "Exception to the early-claim start (adult): subparagraph (3)(a)(ii) does not apply to a claim if (a) all benefits that may otherwise have been payable on the claim are already exhausted when the certificate is filed, (b) the subsection (3) period start has already been determined and filing would move it earlier, or (c) the claim is made in other circumstances set out in the regulations." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_062_4, and_assoc]

end rule_EIA_152_062_4

namespace rule_EIA_152_062_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_062_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a self-employed person" = true ∧
    x.premise "One of the paragraph (a) to (c) grounds holds" = true ∧
    x.invoked "Waiting period deferral (critically ill adult): a self-employed person claiming under this section may defer the waiting period until another claim in the same benefit period if (a) another claimant claimed under this section or section 23.3 for the same adult in the subsection (3) period and served or is serving the waiting period, (b) another claimant is claiming at the same time under either section and elects to serve it, or (c) the person or another such claimant meets the prescribed requirements (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_062_5, and_assoc]

end rule_EIA_152_062_5

namespace rule_EIA_152_062_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_062_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Division of critically ill adult weeks: if a self-employed person claims under this section and another person claims under this section or section 23.3 for the same adult, any remaining weeks payable under either section, up to 15 weeks, may be divided as they agree. If they cannot agree, the weeks are divided under the prescribed rules." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_062_6, and_assoc]

end rule_EIA_152_062_6

namespace rule_EIA_152_062_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_062_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Maximum divisible critically ill adult weeks: for greater certainty, where a self-employed person claims under this section and another person claims under section 23.3 for the same adult, the total weeks payable under both sections that may be divided must not exceed 15. The typed formula computes the combined divided weeks capped at 15." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_062_7, and_assoc]

end rule_EIA_152_062_7

namespace rule_EIA_152_062_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_062_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.performed "No overlap with compassionate care (adult): benefits under section 23.1 or 152.06 are not payable in respect of an adult during the subsection (3) or 23.3(3) period established for that adult." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_062_8, and_assoc]

end rule_EIA_152_062_8

namespace rule_EIA_152_062_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_062_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "Benefits are payable for the reasons set out in this section" = true ∧
    x.premise "Allowances, money or other benefits are payable under a provincial law for the same or substantially the same reasons" = true ∧
    x.performed "Provincial offset (critically ill adult): when benefits are payable for the reasons in this section and allowances, money or other benefits are payable under a provincial law for the same or substantially the same reasons, the benefits under this section shall be reduced or eliminated as prescribed (prose conditions marked debt)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_062_9, and_assoc]

end rule_EIA_152_062_9

namespace rule_EIA_152_07_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_07_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a self-employed person" = true ∧
    x.premise "At least 12 months, or a longer prescribed period, have expired since the agreement was entered into" = true ∧
    x.premise "The agreement has not been terminated or deemed to have been terminated" = true ∧
    x.premise "The person has had an interruption of earnings from self-employment" = true ∧
    x.premise "Self-employed earnings in the qualifying period meet the paragraph (d) threshold for the person's case" = true ∧
    x.candidate "Qualification requirements: a self-employed person qualifies for benefits if (a) at least 12 months (or a longer prescribed period) have expired since the day the person entered into the s. 152.02(1) agreement, (b) the agreement has not been terminated or deemed terminated, (c) the person has had an interruption of earnings from self-employment, and (d) the person had, in the qualifying period, self-employed earnings at least equal to the threshold: without a violation in the 260 weeks before the initial claim, $5,000 (benefit period beginning January 3 to September 25, 2021), $5,289 (September 26, 2021 to September 24, 2022), or in any other case $6,000 or the amount fixed or determined under the regulations (s. 152.33(c) sets a $6,000 floor); with a violation, that amount multiplied by 1.25 (minor), 1.5 (serious), 1.75 (very serious) or 2 (subsequent), or the prescribed multiplier. The multiplier branch is a choice among four values or a prescribed value and stays in prose; the statement says so (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_07_1, and_assoc]

end rule_EIA_152_07_1

namespace rule_EIA_152_07_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_07_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Accumulating a violation: a self-employed person accumulates a violation if the Commission issues a notice of violation where (a) one or more penalties are imposed under section 38, or under section 41.1 for acts or omissions in section 38, (b) the person is found guilty of offences under section 135 or 136 for those acts or omissions, or (c) the person is found guilty of Criminal Code offences for acts or omissions relating to the application of this Act. Sections 38, 41.1, 135 and 136 sit outside this Part and are named gaps." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_07_2, and_assoc]

end rule_EIA_152_07_2

namespace rule_EIA_152_07_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_07_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "152.07(4)" = false ∧
    x.candidate "Value of a violation: the total of (a) the amount of the overpayment of benefits under this Part resulting from the acts or omissions on which the violation is based, and (b) if the person is disentitled from benefits under this Part, or the act or omission relates to the subsection (1) qualification requirements, the amount determined under subsection (4) by multiplying the person's weekly rate of benefits by the average number of weeks of benefits under this Part, as determined under the regulations (s. 152.33(d)). The multiplication is recorded in prose because the average number of weeks is a regulation-determined input and the product is only one branch of the value; the statement says so." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_07_3, and_assoc]

end rule_EIA_152_07_3

namespace rule_EIA_152_07_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_07_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Cap on violation value: the maximum amount determined under paragraph (3)(b) is the amount of benefits that could have been paid to the self-employed person if they had not been disentitled or had met the subsection (1) qualification requirements." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_07_4, and_assoc]

end rule_EIA_152_07_4

namespace rule_EIA_152_07_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_07_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Classification of violations: except for violations for which a warning was imposed, each violation is classified by value: less than $1,000 minor; $1,000 or more but less than $5,000 serious; $5,000 or more very serious. A violation whose notice is issued within 260 weeks after the person accumulates another violation is a subsequent violation, even if its acts or omissions came first." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_07_5, and_assoc]

end rule_EIA_152_07_5

namespace rule_EIA_152_07_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_07_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Deemed violation: a violation accumulated under section 7.1 is deemed to be a violation accumulated under this section on the day the notice of violation was given. Section 7.1 sits in Part I and is a named gap." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_07_6, and_assoc]

end rule_EIA_152_07_6

namespace rule_EIA_152_07_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_07_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Two-claim limit: a violation may not be taken into account under paragraph (1)(d) in more than two initial claims by an individual for benefits under this Act if the individual qualified for benefits in each of those two claims, taking the violation into account." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_07_7, and_assoc]

end rule_EIA_152_07_7

namespace rule_EIA_152_08_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_08_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Qualifying period: the qualifying period of a self-employed person is the year immediately before the year during which their benefit period begins (the calendar year before the claim year)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_08_1, and_assoc]

end rule_EIA_152_08_1

namespace rule_EIA_152_08_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_08_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.performed "Earnings counted once: a self-employed person's self-employed earnings during a qualifying period may not be taken into account for more than one initial claim for benefits." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_08_2, and_assoc]

end rule_EIA_152_08_2

namespace rule_EIA_152_09_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_09_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a self-employed person" = true ∧
    x.performed "One Part only: an individual who qualifies for benefits under this Part as a self-employed person and under Part I as an insured person may receive benefits under one Part only, and must, in the prescribed manner at the time of the initial claim, elect under which Part benefits are to be paid." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_09_1, and_assoc]

end rule_EIA_152_09_1

namespace rule_EIA_152_09_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_09_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Effect of election: the election binds the individual for the initial claim for all benefits payable during the benefit period for any of: (a) pregnancy; (b) caring for new-born or adopted children; (c) a prescribed illness, injury or quarantine; (d) care or support of family members; (e) care or support of critically ill children; (f) care or support of critically ill adults." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_09_2, and_assoc]

end rule_EIA_152_09_2

namespace rule_EIA_152_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.performed "Establishment: when a self-employed person who qualifies under section 152.07 makes an initial claim for benefits, a benefit period shall be established and, once established, benefits are payable in accordance with this Part for each week of unemployment in the benefit period." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_1_1, and_assoc]

end rule_EIA_152_1_1

namespace rule_EIA_152_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.performed "Conditions for establishment: no benefit period is to be established unless (a) the person makes an initial claim in accordance with section 50 and the regulations and proves qualification, and (b) the person supplies the information the Commission directs or requires, including employment circumstances and the circumstances of any interruption of earnings. Section 50 sits in Part I and is a named gap." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_1_2, and_assoc]

end rule_EIA_152_1_2

namespace rule_EIA_152_11_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Beginning of benefit period: a benefit period begins on the later of (a) the Sunday of the week in which the interruption of earnings occurs, and (b) the Sunday of the week in which the initial claim for benefits is made." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_1, and_assoc]

end rule_EIA_152_11_1

namespace rule_EIA_152_11_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "152.11(11)" = false ∧
    x.defeats "152.11(12)" = false ∧
    x.defeats "152.11(13)" = false ∧
    x.defeats "152.11(14)" = false ∧
    x.defeats "152.11(14.1)" = false ∧
    x.defeats "152.11(15)" = false ∧
    x.defeats "152.11(16)" = false ∧
    x.candidate "Length of benefit period: 52 weeks, except as otherwise provided in subsections (11) to (19) (the extension subsections; (17) to (19) were repealed in 2012)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_2, and_assoc]

end rule_EIA_152_11_2

namespace rule_EIA_152_11_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "152.11(7)" = false ∧
    x.performed "Prior benefit period: subject to any change or cancellation of a benefit period under this section, a benefit period shall not be established if a prior benefit period has not ended." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_3, and_assoc]

end rule_EIA_152_11_3

namespace rule_EIA_152_11_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Late initial claim: an initial claim made after the day the person first qualified is regarded as made on an earlier day if the person shows they qualified on the earlier day and there was good cause for the delay throughout the period from the earlier day to the claim day." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_4, and_assoc]

end rule_EIA_152_11_4

namespace rule_EIA_152_11_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Other late claims: a claim other than an initial claim, made after the prescribed time, is regarded as made on an earlier day if the person shows good cause for the delay throughout the period from the earlier day to the claim day." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_5, and_assoc]

end rule_EIA_152_11_5

namespace rule_EIA_152_11_5_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_5_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Good cause tied to the 2021 threshold: for subsections (4) and (5), the fact that, but for clause 152.07(1)(d)(i)(A) (the $5,000 threshold for benefit periods beginning in 2021), the claimant would not have qualified is good cause for a delay in claiming those benefits." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_5_1, and_assoc]

end rule_EIA_152_11_5_1

namespace rule_EIA_152_11_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "152.11(4)" = false ∧
    x.defeats "152.11(5)" = false ∧
    x.candidate "No antedating for compassionate care claims: a section 152.06 claim for a family member is not regarded as made on an earlier day under subsection (4) or (5) if (a) all benefits that may otherwise have been payable are already exhausted when the claim is made, (b) the s. 152.06(3) period start has already been determined and the claim would move it earlier, or (c) the claim is made in other circumstances set out in the regulations." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_6, and_assoc]

end rule_EIA_152_11_6

namespace rule_EIA_152_11_6_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_6_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "152.11(4)" = false ∧
    x.defeats "152.11(5)" = false ∧
    x.candidate "No antedating for critically ill child claims: a section 152.061 claim for a child must not be regarded as made on an earlier day under subsection (4) or (5) in the same three cases as subsection (6) (benefits exhausted, period start already determined, prescribed circumstances)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_6_1, and_assoc]

end rule_EIA_152_11_6_1

namespace rule_EIA_152_11_6_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_6_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "152.11(4)" = false ∧
    x.defeats "152.11(5)" = false ∧
    x.candidate "No antedating for critically ill adult claims: a section 152.062 claim for an adult must not be regarded as made on an earlier day under subsection (4) or (5) in the same three cases as subsection (6)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_6_2, and_assoc]

end rule_EIA_152_11_6_2

namespace rule_EIA_152_11_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.invoked "Cancelling a benefit period: once a benefit period is established, the Commission may (a) cancel it if it has ended and no benefits were paid or payable during it, or (b) whether or not it has ended, cancel at the person's request the portion immediately before the first week benefits were paid or payable, if the person establishes a new benefit period under this Part (or under Part I as an insured person) beginning that first week and shows good cause for the delay in requesting throughout the period." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_7, and_assoc]

end rule_EIA_152_11_7

namespace rule_EIA_152_11_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Effect of cancellation: a cancelled benefit period or portion of a benefit period is deemed never to have begun." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_8, and_assoc]

end rule_EIA_152_11_8

namespace rule_EIA_152_11_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "End of benefit period: a benefit period ends when the first of these occurs: (a) no further benefits are payable, including because the s. 152.14 maximum weeks have been paid; (b) the period would otherwise end under this section; or (c) the person requests the period end, makes a new initial claim, and qualifies under this Part or under Part I as an insured person." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_9, and_assoc]

end rule_EIA_152_11_9

namespace rule_EIA_152_11_10

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_10 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Late end requests: whether or not the benefit period has ended, a paragraph (9)(c) request is regarded as made on an earlier day if the person shows good cause for the delay throughout the period from the earlier day to the request day." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_10, and_assoc]

end rule_EIA_152_11_10

namespace rule_EIA_152_11_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Extension for non-entitlement weeks: the benefit period is extended by the aggregate of any weeks in it for which the person proves, as the Commission directs, that they were not entitled to benefits because they were (a) confined in a jail, penitentiary or similar institution and not found guilty of the offence for which they were held or any other offence from the same transaction, (b) in receipt of severance earnings from a former employer, (c) in receipt of workers’ compensation for an illness or injury, or (d) in receipt of provincial-law payments for ceasing work because continuing would endanger the person, her unborn child or a child she was breast-feeding." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_11, and_assoc]

end rule_EIA_152_11_11

namespace rule_EIA_152_11_12

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_12 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Further extension: the benefit period is extended by the aggregate of any weeks during a subsection (11) extension for which the person proves non-entitlement for a subsection (11) reason." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_12, and_assoc]

end rule_EIA_152_11_12

namespace rule_EIA_152_11_13

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_13 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Extension, child in hospital: if the child referred to in subsection 152.05(1) is hospitalized during the s. 152.05(2) period, the benefit period is extended by the number of weeks of hospitalization." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_13, and_assoc]

end rule_EIA_152_11_13

namespace rule_EIA_152_11_14

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_14 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Extension for combined reasons: if benefits were paid for more than one of the reasons in paragraphs 152.14(1)(a) to (f), at least one was paid for fewer than its applicable maximum, and the maximum total weeks for those reasons is greater than 50, the benefit period is extended so the benefits may be paid up to that maximum total." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_14, and_assoc]

end rule_EIA_152_11_14

namespace rule_EIA_152_11_14_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_14_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Extension, extended parental only: if no benefits were paid for any reason in paragraph 152.14(1)(a), (c), (d), (e) or (f) and benefits were paid for the paragraph (b) reason under the subparagraph (ii) (extended) maximum, the benefit period is extended by 26 weeks so benefits may be paid up to that maximum." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_14_1, and_assoc]

end rule_EIA_152_11_14_1

namespace rule_EIA_152_11_15

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_15 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Maximum extension: an extension under one or more of subsections (11) to (14.1) must not result in a benefit period of more than 104 weeks. Subsections (17) to (19) were repealed in 2012 and are not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_15, and_assoc]

end rule_EIA_152_11_15

namespace rule_EIA_152_11_16

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_16 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "152.11(15)" = false ∧
    x.candidate "Maximum extension under subsection (14): subject to subsection (15), unless the period is also extended under any of subsections (11) to (13), a subsection (14) extension must not make the benefit period longer than two weeks plus the total of the s. 152.14(1) maximum weeks for each benefit paid for a paragraph (a) to (f) reason before the extension." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_11_16, and_assoc]

end rule_EIA_152_11_16

namespace rule_EIA_152_12

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_12 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.performed "Notification: on receiving an initial claim for benefits, the Commission shall decide whether the self-employed person is qualified to receive benefits and notify the person of its decision." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_12, and_assoc]

end rule_EIA_152_12

namespace rule_EIA_152_13

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_13 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.defeats "152.14(1)" = false ∧
    x.performed "Benefits payable: if a benefit period has been established, benefits may be paid for each week of unemployment in the benefit period, subject to the maximums established by section 152.14." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_13, and_assoc]

end rule_EIA_152_13

namespace rule_EIA_152_14_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_14_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Maximum weeks in a benefit period under this Part: (a) pregnancy 15; (b) parental care, per the s. 152.05 election, 35 (standard) or 61 (extended); (c) prescribed illness, injury or quarantine 26; (d) care or support of family members under s. 152.06, 26; (e) care or support of critically ill children under s. 152.061, 35; (f) care or support of critically ill adults under s. 152.062, 15." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_14_1, and_assoc]

end rule_EIA_152_14_1

namespace rule_EIA_152_14_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_14_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Per-event maximums: (a) 15 weeks for a single pregnancy; (b) for care of one or more new-born or adopted children from a single pregnancy or placement, 35 weeks (or 40 if the weeks are divided under section 152.05) under the standard election, or 61 weeks (or 69 if divided) under the extended election." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_14_2, and_assoc]

end rule_EIA_152_14_2

namespace rule_EIA_152_14_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_14_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Adoption placements: the placement with a self-employed person, at the same or substantially the same time, of two or more children for adoption is to be regarded as a single placement of a child or children for adoption." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_14_3, and_assoc]

end rule_EIA_152_14_3

namespace rule_EIA_152_14_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_14_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Combined Part VII.1 / Part I parental maximum: if claims are made under this Part and under section 23 for the same child or children, the maximum weeks payable under the Act for that child are (a) 35 (or 40 if divided) under the standard election, or (b) 61 (or 69 if divided) under the extended election." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_14_4, and_assoc]

end rule_EIA_152_14_4

namespace rule_EIA_152_14_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_14_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Combined compassionate care maximum: even if more than one claim is made under the Act (at least one under section 152.06) or more than one certificate is issued (at least one for section 152.06) for the same reason and family member, the maximum payable under the Act for that family member is 26 weeks in the 52-week period beginning on the first day of the week in paragraph 152.06(3)(a)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_14_5, and_assoc]

end rule_EIA_152_14_5

namespace rule_EIA_152_14_5_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_14_5_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Combined critically ill child maximum: even if more than one claim is made under the Act (at least one under section 152.061) or more than one certificate is issued (at least one for section 152.061) for the same reason and child, the maximum payable under the Act for that child is 35 weeks in the 52-week period beginning on the first day of the week in paragraph 152.061(3)(a)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_14_5_1, and_assoc]

end rule_EIA_152_14_5_1

namespace rule_EIA_152_14_5_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_14_5_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Combined critically ill adult maximum: even if more than one claim is made under the Act (at least one under section 152.062) or more than one certificate is issued (at least one for section 152.062) for the same reason and adult, the maximum payable under the Act for that adult is 15 weeks in the 52-week period beginning on the first day of the week in paragraph 152.062(3)(a)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_14_5_2, and_assoc]

end rule_EIA_152_14_5_2

namespace rule_EIA_152_14_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_14_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Shorter period applies: if a shorter period is prescribed for subsection 152.06(4), that shorter period applies for subsection (5)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_14_6, and_assoc]

end rule_EIA_152_14_6

namespace rule_EIA_152_14_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_14_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.performed "After a shorter period expires: when a subsection (6) shorter period has expired for a family member, no further benefits are payable under section 152.06 for that family member until the minimum prescribed number of weeks has elapsed." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_14_7, and_assoc]

end rule_EIA_152_14_7

namespace rule_EIA_152_14_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_14_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "152.14(1)" = false ∧
    x.candidate "Combined weeks cap: in a benefit period, the person may, subject to the applicable maximums, combine weeks of benefits for the subsection (1) reasons, but the maximum combined weeks is 50. If the benefit period is extended under subsection 152.11(14), the maximum combined weeks equals the maximum benefit period calculated under subsection 152.11(16) less two weeks." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_14_8, and_assoc]

end rule_EIA_152_14_8

namespace rule_EIA_152_15

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_15 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a self-employed person" = true ∧
    x.performed "Waiting period: a self-employed person is not entitled to be paid benefits in a benefit period until, after the beginning of the benefit period, the person has served a waiting period of one week of unemployment for which benefits would otherwise be payable." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_15, and_assoc]

end rule_EIA_152_15

namespace rule_EIA_152_151_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_151_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Deemed waiting-period week: for determining the waiting period, a week of unemployment is deemed to be a week for which benefits would otherwise be payable if, were it not the waiting period, the benefits payable for the week after the deductions in paragraphs (a) and (b) would be greater than zero: (a) the earnings over $50, if the weekly rate is less than $200; (b) the earnings over 25% of the weekly rate, if the rate is $200 or more. The greater-than-zero test is a comparison, not an amount computation, and stays in prose; the statement says so." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_151_1, and_assoc]

end rule_EIA_152_151_1

namespace rule_EIA_152_151_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_151_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "References for subsection (1): (a) the subsection 152.18(2) deduction is excluded when determining the benefits that would have been payable; (b) earnings means earnings as determined for subsection 152.18(2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_151_2, and_assoc]

end rule_EIA_152_151_2

namespace rule_EIA_152_16_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_16_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Rate of weekly benefits (standard): 55% of the result of dividing the aggregate of (a) the person's self-employed earnings for the qualifying period under s. 152.01(2) and (b) any insurable earnings from employment for the qualifying period (excluding prescribed insurable earnings) by 52. The typed formula takes the divided amount (aggregate / 52) as its input and applies the 55% rate; s. 152.16(2) caps the aggregate at the maximum yearly insurable earnings." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_16_1, and_assoc]

end rule_EIA_152_16_1

namespace rule_EIA_152_16_1E

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_16_1E x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Rate of weekly benefits (extended parental): 33% of the same divided aggregate, for the weeks the person is paid benefits under section 152.05 where the applicable maximum is established in subparagraph 152.14(1)(b)(ii). The typed formula takes the divided amount (aggregate / 52) as its input and applies the 33% rate." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_16_1E, and_assoc]

end rule_EIA_152_16_1E

namespace rule_EIA_152_16_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_16_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Cap on the rate aggregate: only the portion of the paragraph (1)(a) and (b) aggregate that does not exceed the maximum yearly insurable earnings calculated under section 4 is taken into account for subsection (1). Section 4 sits in Part I and is a named gap." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_16_2, and_assoc]

end rule_EIA_152_16_2

namespace rule_EIA_152_17_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_17_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "The person has one or more dependent children" = true ∧
    x.premise "The person establishes, as the Commission directs, that they meet the prescribed low-income family eligibility criteria" = true ∧
    x.performed "Family supplement: the rate of weekly benefits of a self-employed person with one or more dependent children shall be increased by a family supplement determined under the regulations if the person establishes, as the Commission directs, that they meet the prescribed low-income family eligibility criteria (prose conditions marked debt)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_17_1, and_assoc]

end rule_EIA_152_17_1

namespace rule_EIA_152_17_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_17_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Low-income criteria: the criteria for low-income family eligibility may include criteria that are the same as or similar to the criteria for receiving a Canada child benefit." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_17_2, and_assoc]

end rule_EIA_152_17_2

namespace rule_EIA_152_17_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_17_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Canada child benefit: for subsection (2), a Canada child benefit is a deemed overpayment under subdivision a.1 of Division E of Part I of the Income Tax Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_17_3, and_assoc]

end rule_EIA_152_17_3

namespace rule_EIA_152_17_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_17_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Maximum supplement increase: the increase shall not exceed the prescribed percentage of the person's self-employed earnings for the year divided by 52 or, if no percentage is prescribed, 25%. The typed formula computes the unprescribed case: 25% of the weekly self-employed earnings amount (earnings / 52)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_17_4, and_assoc]

end rule_EIA_152_17_4

namespace rule_EIA_152_17_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_17_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Maximum weekly rate with supplement: the maximum rate of weekly benefits payable under this section is 55% of the maximum yearly insurable earnings, as calculated under section 4, divided by 52. The typed formula computes 55% of (1/52 of the maximum yearly insurable earnings)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_17_5, and_assoc]

end rule_EIA_152_17_5

namespace rule_EIA_152_18_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_18_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.performed "Waiting-period earnings: if a self-employed person has earnings during the waiting period, an amount not exceeding those earnings shall, as prescribed, be deducted from the benefits payable for the first three weeks for which benefits would otherwise be payable." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_18_1, and_assoc]

end rule_EIA_152_18_1

namespace rule_EIA_152_18_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_18_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.defeats "152.18(3)" = false ∧
    x.defeats "152.03(3)" = false ∧
    x.defeats "152.04(4)" = false ∧
    x.performed "Earnings deduction in other weeks: subject to subsections (3), 152.03(3) and 152.04(4), if the person has earnings in any other week of unemployment, there shall be deducted from that week's benefits the total of (a) 50% of the earnings up to 90% of the weekly earnings amount (the s. 152.16(1) aggregate divided by 52, capped by subsection (2.1)), and (b) 100% of the earnings over that 90% threshold. The typed formula computes that total." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_18_2, and_assoc]

end rule_EIA_152_18_2

namespace rule_EIA_152_18_2_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_18_2_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Cap for subsection (2): only the portion of the s. 152.16(1)(a) and (b) aggregate that does not exceed the maximum yearly insurable earnings calculated under section 4 is taken into account for subsection (2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_18_2_1, and_assoc]

end rule_EIA_152_18_2_1

namespace rule_EIA_152_18_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_18_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.performed "Undeclared earnings: if the person failed to declare all or some earnings for a regulation-determined period for which benefits were claimed, (a) the amount deducted from the benefits for that period is (i) the undeclared earnings, if the Commission is of the opinion the person knowingly failed to declare them, or (ii) otherwise the undeclared earnings less the difference between all amounts determined under paragraph (2)(a) or (b) for the period and all amounts applied under those paragraphs for the declared earnings; and (b) the deduction is made from the benefits for the weeks beginning with the first week of undeclared earnings, in consecutive weeks each equal to that week's benefits. The two-branch amount depends on the Commission's opinion and stays in prose; the statement says so." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_18_3, and_assoc]

end rule_EIA_152_18_3

namespace rule_EIA_152_19_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_19_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.performed "Excluded days in the waiting period: if a self-employed person is not entitled to benefits for a working day in the waiting period, 1/5 of the weekly rate for each such day shall be deducted from the benefits payable for the three weeks described in subsection 152.18(1). The typed formula computes the deduction: excluded days x (1/5 x weekly rate)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_19_1, and_assoc]

end rule_EIA_152_19_1

namespace rule_EIA_152_19_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_19_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.performed "Disentitled days in other weeks: if a self-employed person is disentitled from benefits for a working day in a week of unemployment outside the waiting period, 1/5 of the weekly rate for each such day shall be deducted from that week's benefits. The typed formula computes the deduction: disentitled days x (1/5 x weekly rate)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_19_2, and_assoc]

end rule_EIA_152_19_2

namespace rule_EIA_152_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a self-employed person" = true ∧
    x.defeats "the regulations" = false ∧
    x.performed "No benefits in prison or outside Canada: except as may otherwise be prescribed, a self-employed person is not entitled to receive benefits for any period during which the person (a) is an inmate of a prison or similar institution, or (b) is not in Canada." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_2, and_assoc]

end rule_EIA_152_2

namespace rule_EIA_152_21_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_21_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a self-employed person" = true ∧
    x.performed "Premium payable: every self-employed person who has entered into a s. 152.02(1) agreement that has not been terminated or deemed terminated shall, for every year, pay a self-employment premium equal to the subsection (2) amount multiplied by the premium rate set under section 66 or 66.32, as the case may be. The premium rate is set outside this Part, so the product stays in prose and the typed formula sits on subsection (2); the statement says so." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_21_1, and_assoc]

end rule_EIA_152_21_1

namespace rule_EIA_152_21_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_21_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Premium base amount: the lesser of (a) the person's self-employed earnings for the year, and (b) the maximum yearly insurable earnings for the year, as calculated under section 4, minus the person's insurable earnings, if any. The typed formula computes that lesser amount." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_21_2, and_assoc]

end rule_EIA_152_21_2

namespace rule_EIA_152_21_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_21_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Premium years clarified: for greater certainty, a premium is required (a) for the year the person entered into the agreement, regardless of the date, and (b) for the year the agreement is terminated or deemed terminated, regardless of the date." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_21_3, and_assoc]

end rule_EIA_152_21_3

namespace rule_EIA_152_22_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_22_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a self-employed person" = true ∧
    x.performed "Return to be filed: a self-employed person required to pay a premium for a year shall, without notice or demand, file a return of self-employed earnings for the year with the Minister of National Revenue, in the form and manner and with the information that Minister specifies, by the day the person's Part I Income Tax Act return is required (or would be required, if tax were payable). If the person is unable to file, a representative files it." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_22_1, and_assoc]

end rule_EIA_152_22_1

namespace rule_EIA_152_22_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_22_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a self-employed person" = true ∧
    x.performed "Return on demand: whether or not liable for a premium and whether or not a return has been filed, every self-employed person shall, on demand from the Minister of National Revenue served personally or by registered letter, file a return of earnings from self-employment for the year designated in the demand, in the specified form, within any reasonable time the demand specifies." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_22_2, and_assoc]

end rule_EIA_152_22_2

namespace rule_EIA_152_22_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_22_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trustee in bankruptcy, assignee, liquidator, curator, receiver or other person administering a self-employed person's property, business, estate or income" = true ∧
    x.performed "Return by trustee and others: every trustee in bankruptcy, assignee, liquidator, curator, receiver, receiver-manager trustee or committee and every agent, mandatary or other person administering, managing, winding-up, controlling or otherwise dealing with the property, business, estate, succession or income of a self-employed person who has not filed a return as required must file a return of the person's self-employed earnings for the year, in the form the Minister of National Revenue specifies." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_22_3, and_assoc]

end rule_EIA_152_22_3

namespace rule_EIA_152_22_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_22_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a self-employed person" = true ∧
    x.performed "Province of residence: the information in any such return must identify the province in which the self-employed person was resident on the last day of that year." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_22_4, and_assoc]

end rule_EIA_152_22_4

namespace rule_EIA_152_23

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_23 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a self-employed person" = true ∧
    x.performed "Estimate in the return: every self-employed person required by section 152.22 to file a return must, in the return, estimate the amount of the premium to be paid for those earnings." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_23, and_assoc]

end rule_EIA_152_23

namespace rule_EIA_152_24

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_24 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.performed "Examination and assessment: the Minister of National Revenue must, with all due dispatch, examine each return of self-employed earnings and assess the premium to be paid for the year and the interest and penalties, if any, and then send a notice of assessment to the person who filed the return." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_24, and_assoc]

end rule_EIA_152_24

namespace rule_EIA_152_25_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_25_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a self-employed person" = true ∧
    x.performed "Payment in full: a self-employed person who is not required by section 155 or 156 of the Income Tax Act to pay instalments for the year shall pay the whole premium to the Receiver General on or before the balance-due day for the year." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_25_1, and_assoc]

end rule_EIA_152_25_1

namespace rule_EIA_152_25_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_25_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a self-employed person" = true ∧
    x.performed "Farmers: a self-employed person to whom section 155 of the Income Tax Act applies (and subsection (1) does not) shall pay to the Receiver General, on or before December 31, two thirds of (a) the premium required for the year as estimated, or (b) the premium required for the preceding year; and shall pay the remainder of the estimated premium on or before the balance-due day. No amount is required that would become due after the person's death. The typed formula computes the two thirds payment from the chosen premium amount." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_25_2, and_assoc]

end rule_EIA_152_25_2

namespace rule_EIA_152_25_3A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_25_3A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a self-employed person" = true ∧
    x.performed "Quarterly instalments, first method: every other self-employed person shall pay to the Receiver General, on or before March 15, June 15, September 15 and December 15 in the year, one quarter of (i) the premium required for the year as estimated, or (ii) the premium required for the preceding year; and the remainder of the estimated premium on or before the balance-due day. The typed formula computes the quarterly amount from the chosen premium amount." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_25_3A, and_assoc]

end rule_EIA_152_25_3A

namespace rule_EIA_152_25_3B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_25_3B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a self-employed person" = true ∧
    x.performed "Quarterly instalments, second method: or the person shall pay (i) on or before March 15 and June 15, one quarter of the premium required for the second preceding year, and (ii) on or before September 15 and December 15, one half of the amount, if any, by which the preceding year's premium exceeds one half of the second preceding year's premium; and the remainder of the estimated premium on or before the balance-due day. No amount is required that would become due after the person's death. The typed formula computes the September/December amount, floored at zero by the statute's “amount, if any” (an excess)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_25_3B, and_assoc]

end rule_EIA_152_25_3B

namespace rule_EIA_152_26_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_26_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a self-employed person" = true ∧
    x.performed "Interest on unpaid premium: if the amount paid on or before the balance-due day on account of the premium is less than the premium required, the person shall pay interest, at the rate per year prescribed by regulation under subsection (5), on the difference, from the balance-due day to the day of payment. The rate is prescribed, not stated in the Part, so the interest computation stays in prose; the statement says so." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_26_1, and_assoc]

end rule_EIA_152_26_1

namespace rule_EIA_152_26_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_26_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a self-employed person" = true ∧
    x.performed "Interest on failed instalments: in addition to subsection (1) interest, a person required by section 152.25 to pay a part or instalment who failed to pay it as required shall, on paying the missed amount, pay interest on it at the prescribed rate, from the day the payment was required to the day of payment or the start of the subsection (1) interest period, whichever is earlier." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_26_2, and_assoc]

end rule_EIA_152_26_2

namespace rule_EIA_152_26_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_26_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Deemed instalment liability (farmers): for subsection (2), a person required by subsection 152.25(2) to pay a part or instalment is deemed to have been liable to pay, by the day in that subsection, the part or instalment computed by reference to whichever of (a) the premium required for the year, (b) the premium required for the preceding year, or (c) the instalment amount in the Minister of National Revenue's notice, gives the least amount required by that day." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_26_3, and_assoc]

end rule_EIA_152_26_3

namespace rule_EIA_152_26_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_26_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Deemed instalment liability (other persons): for subsection (2), a person required by subsection 152.25(3) is deemed to have been liable to pay, by each day in that subsection, a part or instalment computed by reference to whichever of (a) the premium required for the year, (b) the amounts determined under paragraph 152.25(3)(b), (c) the instalment amounts in the Minister's notices, or (d) the premium required for the preceding year, gives the least total amount required by that day." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_26_4, and_assoc]

end rule_EIA_152_26_4

namespace rule_EIA_152_26_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_26_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.invoked "Interest rate regulations: the Minister of National Revenue may, with the approval of the Governor in Council, make regulations prescribing a rate for each of subsections (1) and (2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_26_5, and_assoc]

end rule_EIA_152_26_5

namespace rule_EIA_152_27_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_27_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a self-employed person" = true ∧
    x.incident "Late-filing penalty: every self-employed person who fails to file a return as and when required by section 152.22 is liable to a penalty of 5% of the part of the premium required for the year that remained unpaid when the filing time expired; but if the person is liable to a penalty under subsection 162(1) or (2) of the Income Tax Act for the year, the Minister of National Revenue may reduce or remit this penalty in whole or in part. The typed formula computes the 5% penalty on the unpaid premium." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_27_1, and_assoc]

end rule_EIA_152_27_1

namespace rule_EIA_152_27_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_27_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person required to file a return under subsection 152.22(3)" = true ∧
    x.incident "Trustee return penalty: every person who fails to file a return as required by subsection 152.22(3) is liable to a penalty of $5 for each day of default, to a maximum of $50." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_27_2, and_assoc]

end rule_EIA_152_27_2

namespace rule_EIA_152_28_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_28_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "this Part" = false ∧
    x.defeats "152.28(2)" = false ∧
    x.candidate "Application of the Income Tax Act: subject to this Part and except as otherwise provided by a subsection (2) regulation, Divisions I and J of Part I of the Income Tax Act (payment, assessments, objections, appeals, interest, penalties, excess refunds), Part XV of that Act except section 221, and subsections 248(7) and (11) apply, with any modifications the circumstances require, to amounts paid or payable as or on account of the premium as though the amount were tax under that Act. This is an application of another Act's machinery with modifications, stated here as prose and named edges, not new machinery." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_28_1, and_assoc]

end rule_EIA_152_28_1

namespace rule_EIA_152_28_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_28_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.invoked "Regulations on the application: the Minister of National Revenue may, with the approval of the Governor in Council, make regulations (a) exempting any provision of Divisions I and J of Part I of the Income Tax Act from subsection (1), or (b) specifying that provisions of either Division apply with the modifications the regulations specify." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_28_2, and_assoc]

end rule_EIA_152_28_2

namespace rule_EIA_152_29

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_29 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "section 37 of the Canada Pension Plan" = false ∧
    x.candidate "Payment priority: if a payment is made to the Minister of National Revenue on account of both the taxes specified in section 228 of the Income Tax Act and a premium under this Part, then despite any direction by the payer on its application, the part that would be applied under that section to tax is, subject to section 37 of the Canada Pension Plan, to be applied to the premium and is deemed a payment on account of the premium, discharging tax liability only for any amount then remaining, which is applied to the tax." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_29, and_assoc]

end rule_EIA_152_29

namespace rule_EIA_152_3_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_3_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.performed "Refund of excess premium: if a self-employed person paid more than the premium required for a year, the Minister of National Revenue (a) may refund the excess on sending the notice of assessment, without any application, and (b) shall make the refund after sending the notice if the person applies in writing not later than three years after the end of the year." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_3_1, and_assoc]

end rule_EIA_152_3_1

namespace rule_EIA_152_3_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_3_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Refund machinery: subsections 96(11) to (13) of the Income Tax Act apply in respect of refunds under subsection (1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_3_2, and_assoc]

end rule_EIA_152_3_2

namespace rule_EIA_152_31_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_31_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "152.31(2)" = false ∧
    x.defeats "152.31(3)" = false ∧
    x.defeats "sections 5 to 37, 48 and 56 to 65.2" = false ∧
    x.candidate "Application of the rest of the Act: subject to subsections (2) and (3), all provisions of this Act except sections 5 to 37, 48 and 56 to 65.2 that are not inconsistent with this Part apply, with any modifications the circumstances require, to this Part. The applied provisions keep their own encodings in their own blocks (ss. 49, 50 in ei-regular-benefits' named gaps; ss. 38, 41.1, 69(1) and others unencoded); this rule states the application as prose and named edges, not new machinery." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_31_1, and_assoc]

end rule_EIA_152_31_1

namespace rule_EIA_152_31_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_31_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Reading rules for applied provisions: for this Part, (a) subsection 86(1) applies as though “an employer” were “a self-employed person”, and (b) subsection 88(5) applies as though “this Part” (in that subsection) were “Part VII.1”. Sections 86 and 88 sit in Part IV and are named gaps." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_31_2, and_assoc]

end rule_EIA_152_31_2

namespace rule_EIA_152_31_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_31_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Application of section 102: section 102 applies, with any modifications the circumstances require, to (a) offences under paragraphs 106(4)(a), (d) and (e) in relation to this Part or regulations under sections 152.26 and 152.28, (b) offences under section 152.32, and (c) any matter in sections 152.21 to 152.3 or relating to their application. Sections 102 and 106 sit outside this Part and are named gaps." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_31_3, and_assoc]

end rule_EIA_152_31_3

namespace rule_EIA_152_31_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_31_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "sections 152.21 to 152.3" = false ∧
    x.candidate "Application of section 125: section 125 applies to (a) offences under subsections 135(1) and 136(2) committed by self-employed persons and offences in relation to regulations under this Part (except under sections 152.26 and 152.28), and (b) any matter in this Part or relating to its application, other than matters in sections 152.21 to 152.3 or in regulations under sections 152.26 and 152.28. Section 125 sits outside this Part and is a named gap." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_31_4, and_assoc]

end rule_EIA_152_31_4

namespace rule_EIA_152_311

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_311 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.invoked "Delegation: the Minister of National Revenue may authorize an officer or a class of officers to exercise powers or perform duties of that Minister under this Part." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_311, and_assoc]

end rule_EIA_152_311

namespace rule_EIA_152_32

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_32 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person who contravenes section 152.22" = true ∧
    x.incident "Offence for not filing: every person who contravenes section 152.22 is guilty of an offence and, in addition to any penalty otherwise provided, is liable on summary conviction to a fine of not less than $25 a day for each day the offence continues, to a maximum of $1,000." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_32, and_assoc]

end rule_EIA_152_32

namespace rule_EIA_152_33

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_33 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.invoked "Regulation power: the Commission may, with the approval of the Governor in Council, make regulations (a) defining or determining a week of unemployment for a self-employed person, (b) setting out the circumstances under which s. 152.02(4) agreements are deemed terminated, (c) fixing for any year an amount for subparagraph 152.07(1)(d)(i), or a manner of determining it, not less than $6,000, (d) determining the average number of weeks of benefits for paragraph 152.07(3)(b), (e) specifying when self-employed persons are deemed not working for subsection 152.03(4), and (f) prescribing anything this Part requires to be prescribed. The regulations themselves are a named gap." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_33, and_assoc]

end rule_EIA_152_33

namespace rule_EIA_152_34

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_34 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Review of the Part: five years after the day this Part comes into force, the Minister must cause a review of this Part and its administration and operation to be conducted." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSelfEmployedBenefits.rule_EIA_152_34, and_assoc]

end rule_EIA_152_34

end CaLaw.Semantics.NextOtherEiSelfEmployedBenefits
