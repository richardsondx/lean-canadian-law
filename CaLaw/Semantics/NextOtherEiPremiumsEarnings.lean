import CaLaw.Rules.EiPremiumsEarnings
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherEiPremiumsEarnings
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_EI_2_IE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_IE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Insurable earnings are an insured person's total earnings from insurable employment, determined under Part IV." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_IE, and_assoc]

end rule_EI_2_IE

namespace rule_EI_2_INSURED

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_INSURED x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "An insured person is a person who is or has been employed in insurable employment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_INSURED, and_assoc]

end rule_EI_2_INSURED

namespace rule_EI_2_EMPLOYMENT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_EMPLOYMENT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Insurable employment means employment falling under section 5; the substantive section 5 criteria are outside this initial slice." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_EMPLOYMENT, and_assoc]

end rule_EI_2_EMPLOYMENT

namespace rule_EI_2_EMPLOYER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_EMPLOYER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Employer includes a former employer and, for remuneration of the project sponsor or co-ordinator identified in paragraph 5(1)(e), that individual. The paragraph 5(1)(e) employment rule is outside this initial slice." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_EMPLOYER, and_assoc]

end rule_EI_2_EMPLOYER

namespace rule_EI_2_WP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_WP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Employee's premium means the premium payable under section 67 by a person employed in insurable employment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_WP, and_assoc]

end rule_EI_2_WP

namespace rule_EI_2_EP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_EP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Employer's premium means the premium payable under section 68 by an employer of an insured person." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_EP, and_assoc]

end rule_EI_2_EP

namespace rule_EI_2_PRESCRIBED

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_PRESCRIBED x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Prescribed, in the English version, means prescribed by regulation or determined under a rule prescribed by regulation. Individual prescribed amounts, times and methods are outside this initial slice." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_PRESCRIBED, and_assoc]

end rule_EI_2_PRESCRIBED

namespace rule_EI_2_YEAR

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_YEAR x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A year is a calendar year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_YEAR, and_assoc]

end rule_EI_2_YEAR

namespace rule_EI_67

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_67.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_67 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person in insurable employment" = true ∧
    x.premise "subject to section 70" = true ∧
    x.premise "use the rate set by section 66 or 66.32 as applicable" = true ∧
    x.defeats "70" = false ∧
    x.performed "Pay by deduction under subsection 82(1) a premium equal to insurable earnings multiplied by the applicable premium rate set under section 66 or 66.32. Section 70 governs earnings paid after the year of employment." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_67, and_assoc]

end rule_EI_67

namespace rule_EI_68

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_68.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_68 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an employer" = true ∧
    x.premise "subject to sections 69 and 70" = true ∧
    x.defeats "69(1)" = false ∧
    x.defeats "69(2)" = false ∧
    x.defeats "70" = false ∧
    x.performed "Pay 1.4 times the employees' premiums the employer is required to deduct under subsection 82(1), subject to the reductions under section 69 and the timing rule in section 70." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_68, and_assoc]

end rule_EI_68

namespace rule_EI_70

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_70.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_70 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "earnings are paid after the employment year" = true ∧
    x.premise "only for determining insurable earnings and premiums payable" = true ∧
    x.candidate "When insurable earnings are paid after the calendar year in which the employment took place, treat the insurable employment as occurring in the payment year, only for determining insurable earnings and premiums payable." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_70, and_assoc]

end rule_EI_70

namespace rule_EI_82_1A

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_1A.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_1A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an employer paying remuneration for insurable employment" = true ∧
    x.premise "employer pays remuneration to a person it employs in insurable employment" = true ∧
    x.premise "apply the subsection 82(2) ceiling" = true ∧
    x.performed "Deduct the prescribed amount from the remuneration as or on account of the insured person's employee premium under section 67 for the period paid. The prescribed amounts and the rest of section 82 are not fully encoded in this initial slice." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_1A, and_assoc]

end rule_EI_82_1A

namespace rule_EI_82_1B

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_1B.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_1B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an employer paying remuneration for insurable employment" = true ∧
    x.premise "employer pays remuneration to a person it employs in insurable employment" = true ∧
    x.performed "Remit the deducted amount and the employer premium under section 68 for the period to the Receiver General at the prescribed time and in the prescribed manner. The prescribed schedule and manner are outside this initial slice." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_1B, and_assoc]

end rule_EI_82_1B

namespace rule_EI_82_2

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_2.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the employer that pays the person's insurable earnings" = true ∧
    x.premise "this employer's insurable earnings paid to this person that year have reached the maximum yearly insurable earnings" = true ∧
    x.performed "Do not make any deduction as or on account of the person's premium for the year once the insurable earnings that this employer paid that person in the year have reached the maximum yearly insurable earnings. The section 4 maximum is supplied as an input, not encoded in this initial slice." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_2, and_assoc]

end rule_EI_82_2

namespace rule_EI_69_1

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_1.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission with Governor in Council approval" = true ∧
    x.premise "plan covers insured persons employed by the employer" = true ∧
    x.premise "plan is not established under provincial law" = true ∧
    x.premise "qualifying payments concern illness, injury, quarantine, pregnancy, child care, compassionate care, or a child’s or adult’s critical illness" = true ∧
    x.premise "payments would reduce special benefits payable to the insured persons" = true ∧
    x.premise "insured persons benefit by at least 5/12 of the reduction" = true ∧
    x.performed "Make regulations for an employer premium reduction if a qualifying employer plan would reduce insured employees’ special benefits and the insured employees receive at least five twelfths of the reduction." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_1, and_assoc]

end rule_EI_69_1

namespace rule_EI_69_2

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_2.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission with Governor in Council approval" = true ∧
    x.premise "payments concern illness, injury, quarantine, pregnancy, child care, compassionate care, or a child’s or adult’s critical illness" = true ∧
    x.premise "payments under provincial law reduce or eliminate the persons’ corresponding benefits" = true ∧
    x.performed "Make regulations for reductions in employee and employer premiums, Part VII.1 premiums, or both, when qualifying payments under provincial law would reduce or eliminate the corresponding benefits for insured or self-employed persons. The calculation and Part VII.1 rules are not encoded here." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_2, and_assoc]

end rule_EI_69_2

namespace rule_EI_69_3_A

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_3_A.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_3_A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission under the regulation-making scheme approved by the Governor in Council" = true ∧
    x.premise "the regulation forms part of the scheme under subsections (1) or (2) and requires Governor in Council approval" = true ∧
    x.invoked "Regulations may prescribe how and when to apply for a reduction." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_3_A, and_assoc]

end rule_EI_69_3_A

namespace rule_EI_69_3_B

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_3_B.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_3_B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission under the regulation-making scheme approved by the Governor in Council" = true ∧
    x.premise "the regulation forms part of the scheme under subsections (1) or (2) and requires Governor in Council approval" = true ∧
    x.invoked "Regulations may prescribe qualifying plan standards and the time during which the plan must be in effect." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_3_B, and_assoc]

end rule_EI_69_3_B

namespace rule_EI_69_3_C

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_3_C.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_3_C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission under the regulation-making scheme approved by the Governor in Council" = true ∧
    x.premise "the regulation forms part of the scheme under subsections (1) or (2) and requires Governor in Council approval" = true ∧
    x.invoked "The regulations may prescribe the method for calculating the reduction for qualifying plans and how actuarial calculations and estimates are used." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_3_C, and_assoc]

end rule_EI_69_3_C

namespace rule_EI_69_3_D

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_3_D.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_3_D x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission under the regulation-making scheme approved by the Governor in Council" = true ∧
    x.premise "the regulation forms part of the scheme under subsections (1) or (2) and requires Governor in Council approval" = true ∧
    x.invoked "Regulations may prescribe how insured persons benefit from the reduction." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_3_D, and_assoc]

end rule_EI_69_3_D

namespace rule_EI_69_3_E

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_3_E.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_3_E x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission under the regulation-making scheme approved by the Governor in Council" = true ∧
    x.premise "the regulation forms part of the scheme under subsections (1) or (2) and requires Governor in Council approval" = true ∧
    x.invoked "Regulations may provide for reduction decisions and appeals in disputes." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_3_E, and_assoc]

end rule_EI_69_3_E

namespace rule_EI_69_3_F

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_3_F.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_3_F x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission under the regulation-making scheme approved by the Governor in Council" = true ∧
    x.premise "the regulation forms part of the scheme under subsections (1) or (2) and requires Governor in Council approval" = true ∧
    x.invoked "Regulations may prescribe how employers report insured earnings of insured persons to the Canada Revenue Agency." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_3_F, and_assoc]

end rule_EI_69_3_F

namespace rule_EI_69_3_G

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_3_G.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_3_G x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission under the regulation-making scheme approved by the Governor in Council" = true ∧
    x.premise "the regulation forms part of the scheme under subsections (1) or (2) and requires Governor in Council approval" = true ∧
    x.invoked "Regulations may provide for other matters necessary to carry out subsections (1) and (2)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_3_G, and_assoc]

end rule_EI_69_3_G

namespace rule_EI_69_4

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_4.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "filed within 36 months after the prescribed time" = true ∧
    x.premise "good cause from the prescribed time through the filing date" = true ∧
    x.premise "subject to prescribed conditions" = true ∧
    x.defeats "conditions prescribed by regulation" = false ∧
    x.invoked "May treat a late employer-premium reduction application as timely if filed within 36 months after the prescribed time and the applicant shows good cause throughout the delay, subject to prescribed conditions." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_4, and_assoc]

end rule_EI_69_4

namespace rule_EI_69_5

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_5.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "within 36 months after the decision date" = true ∧
    x.invoked "May reconsider an employer-premium reduction decision within 36 months after the decision date; a new decision takes the place of the reconsidered decision." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_5, and_assoc]

end rule_EI_69_5

namespace rule_EI_69_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For subsections 69(1) and (2), payments for compassionate care are payments for the same or substantially the same reasons as benefits under section 23.1, which is not encoded here. Bilingual scope point: the French definition refers to payments to insured persons; English does not express that qualifier and subsection (2) separately mentions the self-employed. Application of this local definition to the self-employed is not resolved here." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_6, and_assoc]

end rule_EI_69_6

namespace rule_EI_69_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For subsections 69(1) and (2), payments for a child’s critical illness are payments for the same or substantially the same reasons as benefits under section 23.2, which is not encoded here. Bilingual scope point: the French definition refers to payments to insured persons; English does not express that qualifier and subsection (2) separately mentions the self-employed. Application of this local definition to the self-employed is not resolved here." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_7, and_assoc]

end rule_EI_69_7

namespace rule_EI_69_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For subsections 69(1) and (2), payments for an adult’s critical illness are payments for the same or substantially the same reasons as benefits under section 23.3, which is not encoded here. Bilingual scope point: the French definition refers to payments to insured persons; English does not express that qualifier and subsection (2) separately mentions the self-employed. Application of this local definition to the self-employed is not resolved here." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_69_8, and_assoc]

end rule_EI_69_8

namespace rule_EI_70_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_70_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Establishes the Employment Insurance Operating Account in the accounts of Canada." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_70_2, and_assoc]

end rule_EI_70_2

namespace rule_EI_81_AP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_81_AP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For Part IV only, an authorized person is someone the Minister authorizes for Part IV." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_81_AP, and_assoc]

end rule_EI_81_AP

namespace rule_EI_81_JUDGE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_81_JUDGE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For Part IV only, judge means a judge of the superior court with jurisdiction in the province where the matter arises or a Federal Court judge." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_81_JUDGE, and_assoc]

end rule_EI_81_JUDGE

namespace rule_EI_81_MIN

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_81_MIN x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For Part IV only, Minister means the Minister of National Revenue." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_81_MIN, and_assoc]

end rule_EI_81_MIN

namespace rule_EI_82_3

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_3.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the employer" = true ∧
    x.premise "employer is a prescribed person at the prescribed time" = true ∧
    x.performed "A prescribed employer at the prescribed time must use the Receiver General’s account at a financial institution. Use Income Tax Act s. 190(1) disregarding paragraphs (d) and (e); that external definition and prescribed settings are not encoded." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_3, and_assoc]

end rule_EI_82_3

namespace rule_EI_82_31

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_31.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_31 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "applies only for subsection (3)" = true ∧
    x.premise "remitted at least one day before due date" = true ∧
    x.candidate "For subsection (3), a prescribed employer remitting to the Receiver General at least one day early is deemed to have remitted to the Receiver General’s account at the referenced financial institution." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_31, and_assoc]

end rule_EI_82_31

namespace rule_EI_82_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the employer" = true ∧
    x.defeats "82(5)" = false ∧
    x.performed "Subject to subsection (5), an employer who fails to deduct and remit as required by subsection (1) owes the Crown the whole amount from the time it should have been deducted." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_4, and_assoc]

end rule_EI_82_4

namespace rule_EI_82_5A

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_5A.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_5A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the employer" = true ∧
    x.premise "written section 90 ruling advising that deduction is not required" = true ∧
    x.premise "ruling not based on materially incorrect information employer gave Minister" = true ∧
    x.premise "later section 91 or 103 decision that deduction was required" = true ∧
    x.defeats "82(4)" = false ∧
    x.candidate "No liability for the missing deduction where a written s. 90 ruling said no deduction was required, it did not rely on materially incorrect information the employer gave the Minister, and a later s. 91 or 103 decision says the deduction was required. The exemption does not remove the duty in the concluding words of subsection (5) when that decision is communicated." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_5A, and_assoc]

end rule_EI_82_5A

namespace rule_EI_82_5B

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_5B.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_5B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the employer" = true ∧
    x.premise "written section 90 ruling said no deduction was required" = true ∧
    x.premise "ruling did not rely on materially inaccurate employer information to the Minister" = true ∧
    x.premise "later section 91 or 103 reversal decided deduction should have been made" = true ∧
    x.premise "that reversal is communicated to the employer" = true ∧
    x.performed "Once the section 91 or 103 decision is communicated, the employer owes its premium for the insured person without interest or penalties under this Act." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_5B, and_assoc]

end rule_EI_82_5B

namespace rule_EI_82_6A

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_6A.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_6A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the employer" = true ∧
    x.premise "later payment to same insured person within 12 months of original payment" = true ∧
    x.invoked "An employer may recover an employee premium it failed to deduct under subsection (1) from subsequent remuneration paid to the same insured person within 12 months after the missed deduction payment." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_6A, and_assoc]

end rule_EI_82_6A

namespace rule_EI_82_6B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_6B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the employer" = true ∧
    x.performed "An employer taking a current premium may not deduct more than one previously missed premium from that payment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_6B, and_assoc]

end rule_EI_82_6B

namespace rule_EI_82_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "An amount deducted under subsection (1) is deemed received at the time of deduction by the insured person owed the remuneration, for all purposes." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_7, and_assoc]

end rule_EI_82_7

namespace rule_EI_82_8

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_8.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_8 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the employer" = true ∧
    x.premise "amount not remitted at the required time" = true ∧
    x.performed "An employer who fails to remit on time pays the Receiver General interest at the prescribed rate from the due day to the remittance day. The prescribed rate itself is not encoded." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_8, and_assoc]

end rule_EI_82_8

namespace rule_EI_82_9AI

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_9AI.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_9AI x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the employer" = true ∧
    x.premise "amount received by due day but not paid in the required manner" = true ∧
    x.defeats "82(9)(b)" = false ∧
    x.incident "For failure to remit a required amount when required, the penalty is 3% of that amount if amount received by due day but not paid in the required manner. Paragraph (b) takes precedence." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_9AI, and_assoc]

end rule_EI_82_9AI

namespace rule_EI_82_9AIIA

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_9AIIA.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_9AIIA x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the employer" = true ∧
    x.premise "amount received after due day but no more than three days late" = true ∧
    x.defeats "82(9)(b)" = false ∧
    x.incident "For failure to remit a required amount when required, the penalty is 3% of that amount if amount received after due day but no more than three days late. Paragraph (b) takes precedence." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_9AIIA, and_assoc]

end rule_EI_82_9AIIA

namespace rule_EI_82_9AIIB

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_9AIIB.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_9AIIB x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the employer" = true ∧
    x.premise "amount received more than three and no more than five days late" = true ∧
    x.defeats "82(9)(b)" = false ∧
    x.incident "For failure to remit a required amount when required, the penalty is 5% of that amount if amount received more than three and no more than five days late. Paragraph (b) takes precedence." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_9AIIB, and_assoc]

end rule_EI_82_9AIIB

namespace rule_EI_82_9AIIC

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_9AIIC.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_9AIIC x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the employer" = true ∧
    x.premise "amount received more than five and no more than seven days late" = true ∧
    x.defeats "82(9)(b)" = false ∧
    x.incident "For failure to remit a required amount when required, the penalty is 7% of that amount if amount received more than five and no more than seven days late. Paragraph (b) takes precedence." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_9AIIC, and_assoc]

end rule_EI_82_9AIIC

namespace rule_EI_82_9AIII

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_9AIII.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_9AIII x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the employer" = true ∧
    x.premise "amount not paid or remitted on or before the seventh day after due day" = true ∧
    x.defeats "82(9)(b)" = false ∧
    x.incident "For failure to remit a required amount when required, the penalty is 10% of that amount if amount not paid or remitted on or before the seventh day after due day. Paragraph (b) takes precedence." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_9AIII, and_assoc]

end rule_EI_82_9AIII

namespace rule_EI_82_9B

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_9B.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_9B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the employer" = true ∧
    x.premise "a penalty under this subsection was already payable at the time of failure for an amount required to be remitted during the year, and the failure was knowing or grossly negligent" = true ∧
    x.incident "For failure to remit a required amount when required, the penalty is 20% of that amount if a penalty under this subsection was already payable at the time of failure for an amount required to be remitted during the year, and the failure was knowing or grossly negligent." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_9B, and_assoc]

end rule_EI_82_9B

namespace rule_EI_82_01_1

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_01_1.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_01_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "excess remuneration to insured person arose from clerical, administrative or system error" = true ∧
    x.premise "employer elects and insured person repays or arranges repayment before end of third year after calendar year of deduction" = true ∧
    x.premise "no correcting information return filed before election" = true ∧
    x.premise "additional Minister conditions met if specified" = true ∧
    x.defeats "82.01(2)" = false ∧
    x.candidate "Subject to subsection (2), deem the deduction not made for the Act if it was made under subsection 82(1) for a year after 2015 on an excess pay error, and the statutory election, repayment and return conditions are met." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_01_1, and_assoc]

end rule_EI_82_01_1

namespace rule_EI_82_01_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_01_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For subsection (1), deem not deducted the lesser of the actual item deduction and A minus B. A is the aggregate employee premiums this employer deducted for this insured person in the year; B is what this employer would have deducted for the same person and year without that person’s excess remuneration in subsection (1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_01_2, and_assoc]

end rule_EI_82_01_2

namespace rule_EI_82_1_SUCCESSOR

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_1_SUCCESSOR.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_1_SUCCESSOR x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the successor employer" = true ∧
    x.premise "year after 2003" = true ∧
    x.premise "immediate succession because of corporate formation or dissolution or acquisition of all or part of the former undertaking or business with the former employer’s agreement or by operation of law" = true ∧
    x.invoked "For section 82 only, a qualifying immediate successor may count the former employer’s deductions, remittances and payments for the employee during the year as its own." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_1_SUCCESSOR, and_assoc]

end rule_EI_82_1_SUCCESSOR

namespace rule_EI_82_1_MATCH

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_1_MATCH x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the successor employer" = true ∧
    x.performed "If the successor takes those amounts into account for its premium, it must also take them into account for the employee premium." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_82_1_MATCH, and_assoc]

end rule_EI_82_1_MATCH

namespace rule_EI_83_1

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_83_1.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_83_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the corporate employer and its directors at the time of failure" = true ∧
    x.premise "employer is a corporation that failed to deduct or remit as required by subsection 82(1)" = true ∧
    x.performed "The directors at the time of a corporate employer’s failure to deduct or remit under subsection 82(1) are liable with the corporation, jointly and severally or solidarily, for the amount and related interest or penalties." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_83_1, and_assoc]

end rule_EI_83_1

namespace rule_EI_83_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_83_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Applies Income Tax Act subsections 227.1(2) through (7) to the corporate director, with necessary adaptations. Those external provisions are not encoded here." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_83_2, and_assoc]

end rule_EI_83_2

namespace rule_EI_83_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_83_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Part IV assessment provisions and the assessed employer’s rights and obligations apply to an amount payable by the director under subsection (1), as if the director were the employer, to the same extent." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_83_3, and_assoc]

end rule_EI_83_3

namespace rule_EI_84

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_84 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the employer" = true ∧
    x.performed "An employer may not recover its own premium from the insured person by withholding wages or otherwise, despite any contrary contract." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_84, and_assoc]

end rule_EI_84

namespace rule_EI_85_1A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_85_1A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.invoked "May assess an employer for an amount payable under the Act, reassess it, or make additional assessments as circumstances require." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_85_1A, and_assoc]

end rule_EI_85_1A

namespace rule_EI_85_1B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_85_1B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Throughout this Act, assessment referring to the Minister’s action under section 85 includes reassessment and additional assessments." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_85_1B, and_assoc]

end rule_EI_85_1B

namespace rule_EI_85_2A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_85_2A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.performed "After assessing an employer for an amount payable under the Act, the Minister must send the notice of assessment to that assessed employer." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_85_2A, and_assoc]

end rule_EI_85_2A

namespace rule_EI_85_2B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_85_2B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "vacated or varied on appeal under this Act" = false ∧
    x.candidate "When the Minister sends the notice to the assessed employer, the assessment is valid and binding unless vacated or varied on appeal under this Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_85_2B, and_assoc]

end rule_EI_85_2B

namespace rule_EI_85_2C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_85_2C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the employer" = true ∧
    x.performed "Once the notice is sent, pay the assessed amount to the Crown without delay." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_85_2C, and_assoc]

end rule_EI_85_2C

namespace rule_EI_85_3

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_85_3.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_85_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.premise "more than three years have elapsed after the end of the relevant premium year" = true ∧
    x.premise "exception for employer misrepresentation or fraud in filing a return or supplying information about it under Part IV" = true ∧
    x.performed "No assessment, reassessment or additional assessment after three years have elapsed following the end of the year in which the associated premium should have been paid, unless the employer made a misrepresentation or committed fraud in filing the return or supplying information about it under Part IV." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_85_3, and_assoc]

end rule_EI_85_3

namespace rule_EI_85_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_85_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Absent contrary evidence and unless challenged by the Minister or a person acting for the Minister or Crown, the date on the assessment notice is deemed the day it was mailed or sent." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_85_4, and_assoc]

end rule_EI_85_4

namespace rule_EI_85_5A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_85_5A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For this Act a readable electronic notice or other communication respecting a person or partnership is presumed sent to and received by them on the date an electronic alert about information requiring immediate attention in their secure electronic account is sent to the electronic address they most recently supplied to the Minister before that date for this purpose. The availability and authorization conditions in subsection (5) also apply." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_85_5A, and_assoc]

end rule_EI_85_5A

namespace rule_EI_85_5B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_85_5B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A notice or communication is made available when the Minister posts it in the secure account and the person or partnership authorized electronic availability without revoking authorization before that date in the specified manner." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_85_5B, and_assoc]

end rule_EI_85_5B

namespace rule_EI_87_1

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_87_1.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_87_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the employer" = true ∧
    x.premise "employer pays remuneration to a person it employs in insurable employment" = true ∧
    x.performed "An employer paying remuneration for insurable employment must keep records and books at its Canadian place of business or residence or another place designated by the Minister. Their form and contents must identify each insured person’s Social Insurance Number and permit determination of premiums payable and amounts that should have been deducted or paid, including omissions." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_87_1, and_assoc]

end rule_EI_87_1

namespace rule_EI_87_2A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_87_2A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.invoked "If the employer has failed to keep adequate records or books, the Minister may specify and require adequate records or books." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_87_2A, and_assoc]

end rule_EI_87_2A

namespace rule_EI_87_2B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_87_2B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the employer" = true ∧
    x.performed "Keep the records and books required by the Minister when a requirement under subsection (2) is imposed." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_87_2B, and_assoc]

end rule_EI_87_2B

namespace rule_EI_87_3

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_87_3.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_87_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the employer" = true ∧
    x.premise "include all records, books and verifying accounts and vouchers" = true ∧
    x.premise "no earlier disposal without written Minister permission" = true ∧
    x.performed "Retain the records and books and all verifying accounts and vouchers for six years after the year they were kept for, unless the Minister gives written permission to dispose of them sooner." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_87_3, and_assoc]

end rule_EI_87_3

namespace rule_EI_87_31

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_87_31.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_87_31 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the employer" = true ∧
    x.premise "employer required to keep records under section 87 and does so electronically" = true ∧
    x.performed "An employer keeping records electronically under this section must keep them electronically readable for the subsection (3) retention period." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_87_31, and_assoc]

end rule_EI_87_31

namespace rule_EI_87_32

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_87_32 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.defeats "87(3.1)" = false ∧
    x.invoked "May exempt an employer or class of employers from the electronically readable retention requirement in subsection (3.1), on terms acceptable to the Minister." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_87_32, and_assoc]

end rule_EI_87_32

namespace rule_EI_87_4

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_87_4.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_87_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the employer" = true ∧
    x.premise "ruling under section 90 or appeal to Minister under section 91" = true ∧
    x.performed "If the employer or an employee is subject to a ruling or has appealed to the Minister, retain the records, books, accounts and vouchers needed until the ruling or appeal is disposed of and any further appeal is disposed of or its filing time expires." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_87_4, and_assoc]

end rule_EI_87_4

namespace rule_EI_89_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_89_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person bringing an action" = true ∧
    x.performed "No action lies against anyone for a deduction made in compliance or intended compliance with the Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_89_1, and_assoc]

end rule_EI_89_1

namespace rule_EI_89_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_89_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The Minister’s receipt for a required deduction discharges the debtor’s liability to the creditor for that deduction up to the amount on the receipt." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_89_2, and_assoc]

end rule_EI_89_2

namespace rule_EI_90_1A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_90_1A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the employer, employee, claimant to either status, or Commission" = true ∧
    x.invoked "May request a ruling by a Canada Revenue Agency officer authorized by the Minister on whether employment is insurable." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_90_1A, and_assoc]

end rule_EI_90_1A

namespace rule_EI_90_1B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_90_1B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the employer, employee, claimant to either status, or Commission" = true ∧
    x.invoked "May request a ruling by a Canada Revenue Agency officer authorized by the Minister on how long insurable employment lasts and its start and end dates." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_90_1B, and_assoc]

end rule_EI_90_1B

namespace rule_EI_90_1C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_90_1C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the employer, employee, claimant to either status, or Commission" = true ∧
    x.invoked "May request a ruling by a Canada Revenue Agency officer authorized by the Minister on the amount of insurable earnings." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_90_1C, and_assoc]

end rule_EI_90_1C

namespace rule_EI_90_1D

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_90_1D x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the employer, employee, claimant to either status, or Commission" = true ∧
    x.invoked "May request a ruling by a Canada Revenue Agency officer authorized by the Minister on the insured person’s hours in insurable employment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_90_1D, and_assoc]

end rule_EI_90_1D

namespace rule_EI_90_1E

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_90_1E x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the employer, employee, claimant to either status, or Commission" = true ∧
    x.invoked "May request a ruling by a Canada Revenue Agency officer authorized by the Minister on whether a premium is payable." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_90_1E, and_assoc]

end rule_EI_90_1E

namespace rule_EI_90_1F

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_90_1F x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the employer, employee, claimant to either status, or Commission" = true ∧
    x.invoked "May request a ruling by a Canada Revenue Agency officer authorized by the Minister on the amount of a payable premium." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_90_1F, and_assoc]

end rule_EI_90_1F

namespace rule_EI_90_1G

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_90_1G x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the employer, employee, claimant to either status, or Commission" = true ∧
    x.invoked "May request a ruling by a Canada Revenue Agency officer authorized by the Minister on the identity of the insured person’s employer." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_90_1G, and_assoc]

end rule_EI_90_1G

namespace rule_EI_90_1H

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_90_1H x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the employer, employee, claimant to either status, or Commission" = true ∧
    x.invoked "May request a ruling by a Canada Revenue Agency officer authorized by the Minister on whether specified employers are associated." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_90_1H, and_assoc]

end rule_EI_90_1H

namespace rule_EI_90_1I

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_90_1I x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the employer, employee, claimant to either status, or Commission" = true ∧
    x.invoked "May request a ruling by a Canada Revenue Agency officer authorized by the Minister on the refundable amount under subsections 96(4) to (10)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_90_1I, and_assoc]

end rule_EI_90_1I

namespace rule_EI_90_2A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_90_2A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.invoked "May request a ruling at any time." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_90_2A, and_assoc]

end rule_EI_90_2A

namespace rule_EI_90_2B

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_90_2B.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_90_2B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a requester other than the Commission" = true ∧
    x.premise "requester is not the Commission" = true ∧
    x.premise "request is made before June 30 following the year at issue" = true ∧
    x.candidate "A person other than the Commission who chooses to request a ruling must make the request before June 30 following the relevant year. June 30 itself is outside the window; no one is required to request a ruling." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_90_2B, and_assoc]

end rule_EI_90_2B

namespace rule_EI_90_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_90_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the authorized Canada Revenue Agency officer" = true ∧
    x.performed "Must make a ruling within a reasonable time of receiving the request." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_90_3, and_assoc]

end rule_EI_90_3

namespace rule_EI_90_4A

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_90_4A.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_90_4A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "no ruling request made about the insured person" = true ∧
    x.candidate "Without a ruling request about the insured person, a premium deducted from their remuneration or paid by the employer is deemed deducted or paid in accordance with the Act." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_90_4A, and_assoc]

end rule_EI_90_4A

namespace rule_EI_90_4B

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_90_4B.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_90_4B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "no ruling request made about the insured person" = true ∧
    x.candidate "Without a ruling request about the insured person, a premium not deducted or paid is deemed not required to have been deducted or paid under the Act." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_90_4B, and_assoc]

end rule_EI_90_4B

namespace rule_EI_90_01

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_90_01 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the authorized Canada Revenue Agency officer" = true ∧
    x.performed "When a section 90 question arises while considering a claim for benefits, the authorized officer must make a ruling under that section." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_90_01, and_assoc]

end rule_EI_90_01

namespace rule_EI_91_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_91_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.invoked "May appeal a ruling to the Minister at any time." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_91_A, and_assoc]

end rule_EI_91_A

namespace rule_EI_91_B

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_91_B.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_91_B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a concerned person other than the Commission" = true ∧
    x.premise "within 90 days after notification" = true ∧
    x.invoked "May appeal a ruling to the Minister within 90 days after notice of the ruling." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_91_B, and_assoc]

end rule_EI_91_B

namespace rule_EI_92

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_92.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_92 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an employer assessed under section 85" = true ∧
    x.premise "within 90 days after notice of assessment" = true ∧
    x.invoked "May appeal to the Minister within 90 days of notice to reconsider whether there should have been an assessment or the amount." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_92, and_assoc]

end rule_EI_92

namespace rule_EI_93_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_93_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.performed "Notify people potentially affected by the intended appeal decision, including the Commission for a ruling appeal, and give them a chance to provide information and representations as appropriate." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_93_1, and_assoc]

end rule_EI_93_1

namespace rule_EI_93_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_93_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the appellant" = true ∧
    x.performed "Address the appeal to the Assistant Director of Appeals in a CRA Tax Services Office and mail or deliver it to that office." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_93_2, and_assoc]

end rule_EI_93_2

namespace rule_EI_93_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_93_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.performed "Decide the appeal within a reasonable time after receipt and notify affected people." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_93_3, and_assoc]

end rule_EI_93_3

namespace rule_EI_93_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_93_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.invoked "May notify people affected or potentially affected by an appeal in a manner the Minister considers adequate where notification is required." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_93_4, and_assoc]

end rule_EI_93_4

namespace rule_EI_86_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_86_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Premiums, interest, penalties and other amounts payable by an employer under this Act are Crown debts recoverable in Federal Court, another competent court, or a manner this Act provides." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_86_1, and_assoc]

end rule_EI_86_1

namespace rule_EI_86_2

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_86_2.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_86_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "employer deducted employee premium from an insured person’s remuneration but has not remitted it to the Receiver General" = true ∧
    x.candidate "An employee premium amount deducted but not remitted is deemed held separately from the employer’s property and property its secured creditor holds that otherwise would belong to the employer, in trust for the Crown for statutory payment. The Income Tax Act security-interest and secured-creditor definitions are external; prescribed interests are excluded by subsection (2.2)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_86_2, and_assoc]

end rule_EI_86_2

namespace rule_EI_86_21A

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_86_21A.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_86_21A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "subsection (2) applies" = true ∧
    x.premise "property equal in value to the deemed trust amount" = true ∧
    x.premise "Bankruptcy and Insolvency Act ss. 81.1 and 81.2 are excepted from the priority override" = true ∧
    x.premise "the amount deemed held under subsection (2) was not remitted to the Crown in the required manner and at the required time" = true ∧
    x.candidate "Property equal in value to the subsection (2) deemed trust amount is deemed held separately in Crown trust since deduction, whether secured or not. This includes employer property and secured-creditor property that otherwise would be the employer’s. The French chapeau expressly requires default when and as required; the English XML chapeau is elliptical, so the timing qualification is recorded explicitly." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_86_21A, and_assoc]

end rule_EI_86_21A

namespace rule_EI_86_21B

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_86_21B.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_86_21B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the subsection (2.1) deemed trust applies" = true ∧
    x.premise "the subsection 86(2.1) insolvency override excepts Bankruptcy and Insolvency Act sections 81.1 and 81.2" = true ∧
    x.premise "the amount deemed held under subsection (2) was not remitted to the Crown in the required manner and at the required time" = true ∧
    x.candidate "The equal-value deemed trust property is deemed outside the employer estate or property since deduction, even if never segregated and whether secured or not. The French chapeau expressly requires default when and as required; the English XML chapeau is elliptical, so the timing qualification is recorded explicitly." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_86_21B, and_assoc]

end rule_EI_86_21B

namespace rule_EI_86_21C

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_86_21C.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_86_21C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the amount deemed held under subsection (2) was not remitted to the Crown in the required manner and at the required time" = true ∧
    x.candidate "The equal-value deemed trust property is beneficially owned by the Crown despite a security interest in that property or proceeds. The French chapeau expressly requires default when and as required; the English XML chapeau is elliptical, so the timing qualification is recorded explicitly." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_86_21C, and_assoc]

end rule_EI_86_21C

namespace rule_EI_86_21D

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_86_21D.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_86_21D x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the person paying the proceeds" = true ∧
    x.premise "the amount deemed held under subsection (2) was not remitted to the Crown in the required manner and at the required time" = true ∧
    x.performed "Pay the proceeds of the deemed trust property to the Receiver General in priority to the security interests described in this provision. The French chapeau expressly requires default when and as required; the English XML chapeau is elliptical, so the timing qualification is recorded explicitly." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_86_21D, and_assoc]

end rule_EI_86_21D

namespace rule_EI_86_22

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_86_22 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For subsections (2) and (2.1), security interest excludes a prescribed security interest. The prescribed category is not encoded here." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_86_22, and_assoc]

end rule_EI_86_22

namespace rule_EI_86_3

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_86_3.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_86_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the responsible representative" = true ∧
    x.premise "both paragraph (a) and paragraph (b) describe the certified amounts" = true ∧
    x.performed "Before distributing controlled property in that capacity, obtain the Minister’s certificate for amounts the employer owes through the distribution date and for which the representative is or could reasonably become liable in that capacity. The certificate covers payment or security accepted by the Minister." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_86_3, and_assoc]

end rule_EI_86_3

namespace rule_EI_86_4A

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_86_4A.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_86_4A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the responsible representative" = true ∧
    x.premise "a responsible representative distributes controlled property to one or more persons without the certificate" = true ∧
    x.performed "If the representative distributes property controlled in that capacity without the certificate, they are personally liable for the relevant amounts, capped by the distributed property value." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_86_4A, and_assoc]

end rule_EI_86_4A

namespace rule_EI_86_4B

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_86_4B.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_86_4B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.premise "distribution of property controlled in the representative capacity without obtaining the certificate" = true ∧
    x.premise "amount assessed cannot exceed the representative’s liability up to the value distributed" = true ∧
    x.invoked "If the responsible representative distributed property controlled in that capacity without obtaining the certificate, the Minister may assess the representative in the same manner and with the same effect as under s. 85, for personal liability limited to the distributed property value." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_86_4B, and_assoc]

end rule_EI_86_4B

namespace rule_EI_86_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_86_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.invoked "When advisable in a particular case, may accept a mortgage, hypothec or other charge on property of the employer or another person, or another person’s guarantee, as security for premiums." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_86_5, and_assoc]

end rule_EI_86_5

namespace rule_EI_86_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_86_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "When the employer becomes bankrupt, the bankruptcy trustee is deemed the bankrupt’s agent for this Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_86_6, and_assoc]

end rule_EI_86_6

namespace rule_EI_86_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_86_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For section 86, responsible representative means a person other than a bankruptcy trustee who is an assignee, liquidator, receiver, receiver-manager, administrator, executor, liquidator of the succession, or another like person administering, winding up, controlling or otherwise dealing with another person’s property, business or estate." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_86_7, and_assoc]

end rule_EI_86_7

namespace rule_EI_88_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an authorized person" = true ∧
    x.invoked "At a reasonable time for administration or enforcement of this Act, may inspect, audit or examine documents potentially related to information that is or should be in records or books, or to premiums payable." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_1, and_assoc]

end rule_EI_88_1

namespace rule_EI_88_1A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_1A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an authorized person" = true ∧
    x.defeats "88(2)" = false ∧
    x.invoked "For those purposes may enter a place where records or books are or should be kept, subject to the dwelling-house restrictions in subsection (2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_1A, and_assoc]

end rule_EI_88_1A

namespace rule_EI_88_1B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_1B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an authorized person" = true ∧
    x.invoked "May require the owner, occupant or person in charge to provide reasonable assistance and answer proper questions for administration or enforcement of the Act, and for that purpose to attend with the authorized person at the premises or place." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_1B, and_assoc]

end rule_EI_88_1B

namespace rule_EI_88_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an authorized person" = true ∧
    x.performed "Do not enter a dwelling-house without occupant consent or a warrant under subsection (3)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_2, and_assoc]

end rule_EI_88_2

namespace rule_EI_88_3

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_3.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the judge" = true ∧
    x.premise "Minister applies ex parte" = true ∧
    x.premise "information on oath establishes the three statutory conditions" = true ∧
    x.defeats "conditions specified in the warrant" = false ∧
    x.invoked "On the Minister’s ex parte application, the judge may issue a warrant for authorized entry to a dwelling-house, with any specified conditions, when satisfied by information on oath of reasonable grounds it is a subsection (1) place, necessity of entry, and refusal or reasonable grounds for expecting refusal." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_3, and_assoc]

end rule_EI_88_3

namespace rule_EI_88_4A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_4A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the judge" = true ∧
    x.invoked "If not satisfied entry is necessary, may order the occupant to give an authorized person reasonable access to documents that are or should be kept in the dwelling, limited to expected or actual refusal of access and documents kept or expected to be kept there." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_4A, and_assoc]

end rule_EI_88_4A

namespace rule_EI_88_4B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_4B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the judge" = true ∧
    x.invoked "If not satisfied entry is necessary, may make another appropriate order to carry out the Act, limited to expected or actual refusal of access and documents kept or expected to be kept there." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_4B, and_assoc]

end rule_EI_88_4B

namespace rule_EI_88_5A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_5A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.defeats "88(6)" = false ∧
    x.invoked "For administration or enforcement of Part IV may require information or additional information, including an information or supplementary return within the reasonable period stated in a personally served or confirmed-delivery notice, notwithstanding other Act provisions but subject to subsection (6)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_5A, and_assoc]

end rule_EI_88_5A

namespace rule_EI_88_5B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_5B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.defeats "88(6)" = false ∧
    x.invoked "For administration or enforcement of Part IV may require any document within the reasonable period stated in a personally served or confirmed-delivery notice, notwithstanding other Act provisions but subject to subsection (6)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_5B, and_assoc]

end rule_EI_88_5B

namespace rule_EI_88_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.performed "Do not require a third party under subsection (5) to provide documents or information about unnamed persons without first obtaining judicial authorization under subsection (7)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_6, and_assoc]

end rule_EI_88_6

namespace rule_EI_88_7

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_7.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_7 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the judge" = true ∧
    x.premise "Minister applies ex parte; the judge is satisfied by information on oath" = true ∧
    x.premise "the target unnamed person or group is ascertainable" = true ∧
    x.premise "the requirement verifies compliance with Part IV by that person or members of that group" = true ∧
    x.premise "reasonable grounds indicate that the target person or a group member may have failed or may be likely to fail to provide the information or otherwise comply; evidence about other persons may support that inference" = true ∧
    x.premise "information or document is not otherwise more readily available" = true ∧
    x.premise "subject to conditions the judge considers appropriate" = true ∧
    x.defeats "conditions imposed by the judge" = false ∧
    x.invoked "On the Minister’s ex parte application, may authorize a subsection (5) requirement on a third party about unnamed persons, with appropriate conditions, if satisfied by information on oath as to all four statutory safeguards." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_7, and_assoc]

end rule_EI_88_7

namespace rule_EI_88_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the person serving notice" = true ∧
    x.performed "Serve a granted authorization together with the subsection (5) notice." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_8, and_assoc]

end rule_EI_88_8

namespace rule_EI_88_9

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_9.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_9 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the third party to whom the authorization is served in English or to whom the notice is served or sent in French" = true ∧
    x.premise "English: the authorization is served on the third party, then apply within 15 days of service" = true ∧
    x.premise "French: the notice is served or sent to the third party, then apply within 15 days of the applicable service or sending date" = true ∧
    x.premise "concurrent service under subsection (8) is the server’s obligation, not a universal completed-service eligibility predicate" = true ∧
    x.invoked "An affected third party may apply to the judge who issued the authorization, or if unable to act to another judge of the same court, for review within 15 days. English runs that time from service of the authorization; French runs it from service or sending of the notice. Subsection (8) separately requires serving authorization with the subsection (5) notice. If sending and service differ, the combined effect is left open, rather than requiring completed service in both language branches." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_9, and_assoc]

end rule_EI_88_9

namespace rule_EI_88_10A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_10A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the judge" = true ∧
    x.invoked "On hearing the review, may cancel if no longer satisfied the four subsection (7) conditions are met." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_10A, and_assoc]

end rule_EI_88_10A

namespace rule_EI_88_10B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_10B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the judge" = true ∧
    x.invoked "On hearing the review, may confirm or vary the authorization if satisfied the four subsection (7) conditions are met." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_10B, and_assoc]

end rule_EI_88_10B

namespace rule_EI_88_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.invoked "If a person is found guilty under subsection 106(2) of failure to comply with a subsection (5) requirement, the court may make a proper order to enforce compliance." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_11, and_assoc]

end rule_EI_88_11

namespace rule_EI_88_12A

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_12A.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_12A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the person inspecting, auditing, examining or receiving the document, or a CRA officer" = true ∧
    x.premise "document was inspected, audited, examined or provided under section 88" = true ∧
    x.invoked "May make or cause copies of a document inspected, audited, examined or provided under this section." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_12A, and_assoc]

end rule_EI_88_12A

namespace rule_EI_88_12B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_12B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A document appearing to be certified by the Minister or an authorized person as a copy made under subsection (12) is evidence of the original’s nature and contents and has the same probative force as the original would have if proved in the ordinary way." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_12B, and_assoc]

end rule_EI_88_12B

namespace rule_EI_88_13A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_13A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person" = true ∧
    x.performed "Do not hinder, molest or interfere with an authorized action under this section, or prevent or attempt to prevent it." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_13A, and_assoc]

end rule_EI_88_13A

namespace rule_EI_88_13B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_13B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person" = true ∧
    x.performed "Do everything required under this section unless unable to do so, notwithstanding other Acts or law." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_13B, and_assoc]

end rule_EI_88_13B

namespace rule_EI_2_COMMISSION

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_COMMISSION x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Commission is the Canada Employment Insurance Commission." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_COMMISSION, and_assoc]

end rule_EI_2_COMMISSION

namespace rule_EI_2_MIN

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_MIN x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Minister generally means the Minister of Employment and Social Development, but not in Parts IV or VII. The Part IV definition is in section 81." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_MIN, and_assoc]

end rule_EI_2_MIN

namespace rule_EI_2_PROVLAW

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_PROVLAW x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Provincial law means provisions of a provincial Act authorizing or entitling someone to benefits under a plan made by or under that Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_PROVLAW, and_assoc]

end rule_EI_2_PROVLAW

namespace rule_EI_2_SPECIAL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_SPECIAL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Special benefits are benefits paid for the reasons in subsections 12(3) or 152.14(1); those substantive reasons are outside this slice." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_SPECIAL, and_assoc]

end rule_EI_2_SPECIAL

namespace rule_EI_65_21

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_65_21 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For Part III, the actuary is the Fellow of the Canadian Institute of Actuaries whom the Commission engages under subsection 28(4) of the Department of Employment and Social Development Act, an external provision." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_65_21, and_assoc]

end rule_EI_65_21

namespace rule_EI_66_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Canada Employment Insurance Commission" = true ∧
    x.defeats "66(7)" = false ∧
    x.defeats "66.32(1)(a)" = false ∧
    x.defeats "66.32(1)(b)" = false ∧
    x.performed "Set the annual premium rate to generate just enough revenue that all credits and charges to the EI Operating Account after December 31, 2008 balance by the end of seven years beginning with that year, subject to the annual change cap and the Governor in Council’s alternate setting powers. This actuarial target is stated, not a typed forecast calculation." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_1, and_assoc]

end rule_EI_66_1

namespace rule_EI_66_2A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_2A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Canada Employment Insurance Commission" = true ∧
    x.performed "Base the premium rate on the information supplied under sections 66.1 and 66.2." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_2A, and_assoc]

end rule_EI_66_2A

namespace rule_EI_66_2B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_2B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Canada Employment Insurance Commission" = true ∧
    x.performed "Base the premium rate on the actuary’s report under section 66.3 for that year." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_2B, and_assoc]

end rule_EI_66_2B

namespace rule_EI_66_2D

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_2D x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Canada Employment Insurance Commission" = true ∧
    x.performed "Base the premium rate on regulations under section 69." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_2D, and_assoc]

end rule_EI_66_2D

namespace rule_EI_66_2E

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_2E x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Canada Employment Insurance Commission" = true ∧
    x.performed "Base the premium rate on changes the Minister announced by July 22 in a year to payments under paragraphs 77(1)(a), (b) or (c) for the following year." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_2E, and_assoc]

end rule_EI_66_2E

namespace rule_EI_66_2F

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_2F x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Canada Employment Insurance Commission" = true ∧
    x.performed "Base the premium rate on any other information the Commission considers relevant." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_2F, and_assoc]

end rule_EI_66_2F

namespace rule_EI_66_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Canada Employment Insurance Commission" = true ∧
    x.performed "Do not change the Commission’s premium rate by more than 0.05 percentage points from one year to the next unless the permitted maximum is changed under subsection (8). Subsection 66.32(2) excludes Governor in Council rate setting under 66.32(1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_7, and_assoc]

end rule_EI_66_7

namespace rule_EI_66_8

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_8.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_8 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.premise "joint recommendation" = true ∧
    x.premise "Governor in Council considers the change in the public interest" = true ∧
    x.invoked "On the joint recommendation of the Minister and Minister of Finance, may change the maximum year-to-year rate change in subsection (7) if considered in the public interest." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_8, and_assoc]

end rule_EI_66_8

namespace rule_EI_66_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Canada Employment Insurance Commission" = true ∧
    x.performed "Set the next year’s premium rate no later than September 14." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_9, and_assoc]

end rule_EI_66_9

namespace rule_EI_66_1_1A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_1_1A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Employment and Social Development" = true ∧
    x.performed "Provide the actuary and Commission by July 22 with where a paragraph 66(2)(e) announcement was made, the forecast change to relevant paragraph 77(1)(a), (b) or (c) payments for each of the following seven years." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_1_1A, and_assoc]

end rule_EI_66_1_1A

namespace rule_EI_66_1_1B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_1_1B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Employment and Social Development" = true ∧
    x.performed "Provide the actuary and Commission by July 22 with the forecast costs under paragraphs 77(1)(d), (d.1) and (g) for each of the following seven years, including any forecast change caused by changes in paragraph (a) payments." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_1_1B, and_assoc]

end rule_EI_66_1_1B

namespace rule_EI_66_1_1C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_1_1C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Employment and Social Development" = true ∧
    x.performed "Provide the actuary and Commission by July 22 with the total Employment Insurance Operating Account charges as of the last day of the most recent month whose total the Minister knows." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_1_1C, and_assoc]

end rule_EI_66_1_1C

namespace rule_EI_66_1_1D

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_1_1D x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Employment and Social Development" = true ∧
    x.performed "Provide the actuary and Commission by July 22 with any prescribed information." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_1_1D, and_assoc]

end rule_EI_66_1_1D

namespace rule_EI_66_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.invoked "On the Minister’s recommendation, may make regulations prescribing the information in paragraph (1)(d)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_1_2, and_assoc]

end rule_EI_66_1_2

namespace rule_EI_66_2_1A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_2_1A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Finance" = true ∧
    x.performed "Provide the actuary and Commission by July 22 with the latest available forecasts of economic variables relevant to next year’s rate under section 66." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_2_1A, and_assoc]

end rule_EI_66_2_1A

namespace rule_EI_66_2_1B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_2_1B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Finance" = true ∧
    x.performed "Provide the actuary and Commission by July 22 with the forecasts under subparagraphs 77.1(a)(i) and (ii) and the estimate under subparagraph 77.1(a)(iii)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_2_1B, and_assoc]

end rule_EI_66_2_1B

namespace rule_EI_66_2_1C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_2_1C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Finance" = true ∧
    x.performed "Provide the actuary and Commission by July 22 with any prescribed information." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_2_1C, and_assoc]

end rule_EI_66_2_1C

namespace rule_EI_66_2_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_2_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.invoked "On the Minister of Finance’s recommendation, may make regulations prescribing the information in paragraph (1)(c)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_2_2, and_assoc]

end rule_EI_66_2_2

namespace rule_EI_66_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Part III actuary" = true ∧
    x.performed "Prepare forecasts and estimates for sections 4, 66 and 69 and give the Commission the required report by August 22." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_3, and_assoc]

end rule_EI_66_3

namespace rule_EI_66_3A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_3A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Part III actuary" = true ∧
    x.performed "Include next year’s forecast premium rate and detailed supporting analysis in the report." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_3A, and_assoc]

end rule_EI_66_3A

namespace rule_EI_66_3B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_3B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Part III actuary" = true ∧
    x.performed "Include the calculations under sections 4 and 69 in the report." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_3B, and_assoc]

end rule_EI_66_3B

namespace rule_EI_66_3C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_3C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Part III actuary" = true ∧
    x.performed "Include the information provided under section 66.1 in the report." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_3C, and_assoc]

end rule_EI_66_3C

namespace rule_EI_66_3D

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_3D x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Part III actuary" = true ∧
    x.performed "Include the source data, actuarial and economic assumptions and methodology in the report." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_3D, and_assoc]

end rule_EI_66_3D

namespace rule_EI_66_31_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_31_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Canada Employment Insurance Commission" = true ∧
    x.performed "By August 31 provide the Minister and Minister of Finance the actuary’s section 66.3 report and a summary." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_31_1, and_assoc]

end rule_EI_66_31_1

namespace rule_EI_66_31_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_31_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Canada Employment Insurance Commission" = true ∧
    x.performed "Make the report and its summary available to the public on the day a premium rate is set under section 66 or 66.32." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_31_2, and_assoc]

end rule_EI_66_31_2

namespace rule_EI_66_31_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_31_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Employment and Social Development" = true ∧
    x.performed "After rate setting, cause the report and summary to be laid before each House within that House’s next 10 sitting days." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_31_3, and_assoc]

end rule_EI_66_31_3

namespace rule_EI_66_32_1A

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_32_1A.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_32_1A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.premise "joint recommendation of the Minister and Minister of Finance" = true ∧
    x.premise "by September 30" = true ∧
    x.premise "Governor in Council considers substitution in public interest" = true ∧
    x.premise "Commission has set a section 66 rate" = true ∧
    x.invoked "On the ministers’ joint recommendation, by September 30 may substitute a different rate for the next year if considered in the public interest." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_32_1A, and_assoc]

end rule_EI_66_32_1A

namespace rule_EI_66_32_1B

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_32_1B.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_32_1B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.premise "joint recommendation of the Minister and Minister of Finance" = true ∧
    x.premise "by September 30" = true ∧
    x.premise "section 66 rate not set by September 14" = true ∧
    x.invoked "On the ministers’ joint recommendation, by September 30 may set next year’s rate if the Commission did not set it under section 66 by September 14." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_32_1B, and_assoc]

end rule_EI_66_32_1B

namespace rule_EI_66_32_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_32_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "66(7)" = false ∧
    x.candidate "The section 66(7) maximum rate change does not apply to Governor in Council rate setting under subsection (1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_32_2, and_assoc]

end rule_EI_66_32_2

namespace rule_EI_66_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Round a calculated fractional-percent rate under section 66 or 66.32 to the nearest one hundredth of one percent, with ties rounded up. The rounding rule is recorded in prose because Expr does not support rounding." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_4, and_assoc]

end rule_EI_66_4

namespace rule_EI_66_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Canada Employment Insurance Commission" = true ∧
    x.performed "Publish the premium rate in Part I of the Canada Gazette as soon as possible after it is set under section 66 or 66.32." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_5, and_assoc]

end rule_EI_66_5

namespace rule_EI_66_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "Service Fees Act" = false ∧
    x.candidate "For greater certainty, the Service Fees Act does not apply to premium rates under sections 66 and 66.32 or premiums under sections 67 and 68." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_66_6, and_assoc]

end rule_EI_66_6

namespace rule_EI_72_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_72_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the authority administering the funds" = true ∧
    x.performed "Pay into the Consolidated Revenue Fund amounts received under Parts I and III to IX on account of premiums, fines, penalties, interest, repayment of overpaid benefits or benefit repayments." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_72_A, and_assoc]

end rule_EI_72_A

namespace rule_EI_72_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_72_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the authority administering the funds" = true ∧
    x.performed "Pay into the Consolidated Revenue Fund amounts the Commission collects for services to other government departments or agencies or the public." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_72_B, and_assoc]

end rule_EI_72_B

namespace rule_EI_72_C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_72_C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the authority administering the funds" = true ∧
    x.performed "Pay into the Consolidated Revenue Fund amounts received for principal or interest on Commission Part II loans or repayments of its overpayments under that Part." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_72_C, and_assoc]

end rule_EI_72_C

namespace rule_EI_73_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_73_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the authority administering the funds" = true ∧
    x.performed "Credit the Employment Insurance Operating Account and charge the Consolidated Revenue Fund each year an amount equal to premiums receivable for that year." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_73_A, and_assoc]

end rule_EI_73_A

namespace rule_EI_73_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_73_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the authority administering the funds" = true ∧
    x.performed "Credit the Employment Insurance Operating Account and charge the Consolidated Revenue Fund other amounts Parliament appropriated from the Consolidated Revenue Fund for a purpose related to employment insurance and administered by the Commission." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_73_B, and_assoc]

end rule_EI_73_B

namespace rule_EI_73_C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_73_C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the authority administering the funds" = true ∧
    x.performed "Credit the Employment Insurance Operating Account and charge the Consolidated Revenue Fund an amount equal to benefit repayments receivable under Part VII." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_73_C, and_assoc]

end rule_EI_73_C

namespace rule_EI_73_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_73_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the authority administering the funds" = true ∧
    x.performed "On August 1, 2010 credit the Employment Insurance Operating Account with the amount the Minister of Finance determines corresponds to the cost of the benefit enhancements in the January 27, 2009 budget. The budget estimated $2.9 billion; that estimate is not itself the credit." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_73_1, and_assoc]

end rule_EI_73_1

namespace rule_EI_74

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_74 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the authority administering the funds" = true ∧
    x.performed "Credit the Employment Insurance Operating Account and charge the Consolidated Revenue Fund an amount equal to the federal Crown’s employer premiums for persons it employs in insurable employment." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_74, and_assoc]

end rule_EI_74

namespace rule_EI_75_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_75_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the authority administering the funds" = true ∧
    x.performed "Credit the Employment Insurance Operating Account with Consolidated Revenue Fund receipts for penalties imposed under sections 38, 39 or 65.1 and repayments of overpaid benefits, except interest and penalties on benefit repayment." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_75_A, and_assoc]

end rule_EI_75_A

namespace rule_EI_75_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_75_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the authority administering the funds" = true ∧
    x.performed "Credit the Employment Insurance Operating Account with Consolidated Revenue Fund receipts for Commission receipts for services to other departments or agencies or the public." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_75_B, and_assoc]

end rule_EI_75_B

namespace rule_EI_75_C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_75_C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the authority administering the funds" = true ∧
    x.performed "Credit the Employment Insurance Operating Account with Consolidated Revenue Fund receipts for principal or interest receipts for Commission loans under Part II." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_75_C, and_assoc]

end rule_EI_75_C

namespace rule_EI_75_D

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_75_D x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the authority administering the funds" = true ∧
    x.performed "Credit the Employment Insurance Operating Account with Consolidated Revenue Fund receipts for repayments of Commission overpayments under section 61 for employment support measures under Part II." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_75_D, and_assoc]

end rule_EI_75_D

namespace rule_EI_75_E

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_75_E x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the authority administering the funds" = true ∧
    x.performed "Credit the Employment Insurance Operating Account with Consolidated Revenue Fund receipts for repayments of Commission overpayments under section 63 agreements." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_75_E, and_assoc]

end rule_EI_75_E

namespace rule_EI_75_F

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_75_F x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the authority administering the funds" = true ∧
    x.performed "Credit the Employment Insurance Operating Account with Consolidated Revenue Fund receipts for interest received under section 80.1." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_75_F, and_assoc]

end rule_EI_75_F

namespace rule_EI_77_1A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_77_1A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the authority administering the funds" = true ∧
    x.performed "Pay out of the Consolidated Revenue Fund and charge to the Employment Insurance Operating Account amounts paid as or on account of benefits under this Act." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_77_1A, and_assoc]

end rule_EI_77_1A

namespace rule_EI_77_1B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_77_1B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the authority administering the funds" = true ∧
    x.performed "Pay out of the Consolidated Revenue Fund and charge to the Employment Insurance Operating Account section 61 employment support payments." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_77_1B, and_assoc]

end rule_EI_77_1B

namespace rule_EI_77_1C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_77_1C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the authority administering the funds" = true ∧
    x.performed "Pay out of the Consolidated Revenue Fund and charge to the Employment Insurance Operating Account payments under paragraph 63(1)(a)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_77_1C, and_assoc]

end rule_EI_77_1C

namespace rule_EI_77_1D

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_77_1D x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the authority administering the funds" = true ∧
    x.performed "Pay out of the Consolidated Revenue Fund and charge to the Employment Insurance Operating Account costs of administering this Act, including administration fees or costs paid under section 62 or paragraph 63(1)(b)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_77_1D, and_assoc]

end rule_EI_77_1D

namespace rule_EI_77_1D_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_77_1D_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the authority administering the funds" = true ∧
    x.performed "Pay out of the Consolidated Revenue Fund and charge to the Employment Insurance Operating Account costs of administering Department of Employment and Social Development Act sections 28.1 and 28.2." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_77_1D_1, and_assoc]

end rule_EI_77_1D_1

namespace rule_EI_77_1G

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_77_1G x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the authority administering the funds" = true ∧
    x.performed "Pay out of the Consolidated Revenue Fund and charge to the Employment Insurance Operating Account the costs of administering Part 5 of the Department of Employment and Social Development Act for appeals concerning this Act." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_77_1G, and_assoc]

end rule_EI_77_1G

namespace rule_EI_77_2A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_77_2A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission issuing and paying special warrants" = true ∧
    x.performed "Despite the Financial Administration Act, amounts under paragraph 77(1)(a) must be paid by special warrants drawn on the Receiver General and issued by the Commission electronically or bearing printed signatures of its Chairperson and Vice-Chairperson." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_77_2A, and_assoc]

end rule_EI_77_2A

namespace rule_EI_77_2B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_77_2B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission issuing and paying special warrants" = true ∧
    x.invoked "Amounts under paragraphs 77(1)(b) and (c) may be paid by the special warrants described in subsection (2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_77_2B, and_assoc]

end rule_EI_77_2B

namespace rule_EI_77_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_77_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Special warrants are negotiable without charge at any financial institution in Canada." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_77_3, and_assoc]

end rule_EI_77_3

namespace rule_EI_77_1AI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_77_1AI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Finance" = true ∧
    x.performed "By July 22, forecast the credits to the Employment Insurance Operating Account under sections 73 to 75 during the year." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_77_1AI, and_assoc]

end rule_EI_77_1AI

namespace rule_EI_77_1AII

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_77_1AII x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Finance" = true ∧
    x.performed "By July 22, forecast the charges to that Account under subsection 77(1) during the year using, among other things, the Minister’s information." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_77_1AII, and_assoc]

end rule_EI_77_1AII

namespace rule_EI_77_1AIII

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_77_1AIII x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Finance" = true ∧
    x.performed "By July 22, estimate the Account’s total credits as at December 31 of the immediately preceding year." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_77_1AIII, and_assoc]

end rule_EI_77_1AIII

namespace rule_EI_77_01B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_77_01B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Employment and Social Development" = true ∧
    x.performed "By July 22, estimate the Account’s total charges as at December 31 of the immediately preceding year." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_77_01B, and_assoc]

end rule_EI_77_01B

namespace rule_EI_78

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_78.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_78 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "combine section 61 and paragraph 63(1)(a) payments charged under this Part" = true ∧
    x.premise "base is qualifying insurable earnings as estimated by the Commission and in the Main Estimates" = true ∧
    x.performed "Total fiscal-year payments under section 61 and paragraph 63(1)(a) charged to the Employment Insurance Operating Account under Part III must not exceed 0.8% of insurable earnings on which a prescribed subsection 82(1) employee-premium deduction is made that year, as estimated by the Commission and stated in the Main Estimates." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_78, and_assoc]

end rule_EI_78

namespace rule_EI_79_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_79_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Employment and Social Development" = true ∧
    x.performed "With the Finance Minister’s concurrence, submit for Treasury Board approval a plan estimating Part II payments for each fiscal year." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_79_A, and_assoc]

end rule_EI_79_A

namespace rule_EI_79_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_79_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Employment and Social Development" = true ∧
    x.performed "With the Finance Minister’s concurrence, have the plan included in the fiscal year’s Main Estimates tabled in Parliament." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_79_B, and_assoc]

end rule_EI_79_B

namespace rule_EI_80_1_1A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_80_1_1A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.invoked "With Governor in Council approval, may prescribe interest rates or their calculation for interest on amounts owed to the Crown under this Act, other than Parts IV and VII." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_80_1_1A, and_assoc]

end rule_EI_80_1_1A

namespace rule_EI_80_1_1B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_80_1_1B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.invoked "With Governor in Council approval, may prescribe conditions for imposition and payment of interest for interest on amounts owed to the Crown under this Act, other than Parts IV and VII." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_80_1_1B, and_assoc]

end rule_EI_80_1_1B

namespace rule_EI_80_1_1C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_80_1_1C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.invoked "With Governor in Council approval, may prescribe conditions under which the Commission may waive, reduce or write off the interest for interest on amounts owed to the Crown under this Act, other than Parts IV and VII." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_80_1_1C, and_assoc]

end rule_EI_80_1_1C

namespace rule_EI_80_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_80_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Interest under section 80.1 is a Crown debt recoverable in Federal Court, another competent court or an authorized manner, including the recovery procedures that subsection 47(2) and section 126 provide for amounts owing under Part I. The reference imports the method, not a requirement that this interest itself be a Part I debt." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_80_1_2, and_assoc]

end rule_EI_80_1_2

namespace rule_EI_80_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_80_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person recovering interest" = true ∧
    x.performed "Do not recover section 80.1 interest more than 72 months after the day liability arose." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_80_1_3, and_assoc]

end rule_EI_80_1_3

namespace rule_EI_80_1_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_80_1_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "Financial Administration Act section 155.1" = false ∧
    x.candidate "Financial Administration Act section 155.1 does not apply to Crown debts under this Act other than Parts IV and VII." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_80_1_4, and_assoc]

end rule_EI_80_1_4

namespace rule_EI_94

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_94 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "Minister’s own-initiative decisions and assessments" = false ∧
    x.candidate "Sections 90 to 93 do not restrict the Minister’s own-initiative decisions under Part IV or VII or assessments after the date in subsection 90(2). This preserves those powers, not an exemption from other assessment limits." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_94, and_assoc]

end rule_EI_94

namespace rule_EI_95

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_95 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "An employee’s overpayment is the total employee premiums deducted during a year on the person’s insurable earnings above the maximum yearly insurable earnings. This defines the overpayment, not the refund procedure." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_95, and_assoc]

end rule_EI_95

namespace rule_EI_97_1A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_97_1A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.performed "Administer Part IV, s. 5, ss. 152.01(2) and (3), ss. 152.21 to 152.3, and regulations under ss. 5, 55, 152.26 and 152.28." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_97_1A, and_assoc]

end rule_EI_97_1A

namespace rule_EI_97_1B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_97_1B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commissioner of Revenue" = true ∧
    x.invoked "May exercise all the Minister’s powers and perform all the Minister’s duties under Parts IV and VII.1." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_97_1B, and_assoc]

end rule_EI_97_1B

namespace rule_EI_97_2

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_97_2.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_97_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a designated officer or employee" = true ∧
    x.premise "designated for the purpose by the Minister" = true ∧
    x.premise "employment concerns Part IV, s. 5, ss. 152.01(2) or (3), ss. 152.21 to 152.3, or regulations under ss. 5, 55, 152.26 or 152.28" = true ∧
    x.premise "act in the course of that employment for the specified statutory purposes" = true ∧
    x.invoked "In the course of the specified employment, a Minister-designated officer or employee may administer oaths and take or receive affidavits, declarations and solemn affirmations for administration or enforcement of the Act or regulations, with the matching commissioner powers." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_97_2, and_assoc]

end rule_EI_97_2

namespace rule_EI_98_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_98_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Apply Income Tax Act section 223 with necessary modifications to unpaid amounts or unpaid portions of amounts payable under Part IV; its procedures are external and not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_98_1, and_assoc]

end rule_EI_98_1

namespace rule_EI_98_2A

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_98_2A.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_98_2A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "certificate made by the Minister of National Revenue under subsection (1), or is a historical section 79 certificate under the Unemployment Insurance Act, 1971" = true ∧
    x.premise "the French after-January-1-1972 date qualification applies to the historical branch, while its effect on the first branch in English is left open" = true ∧
    x.defeats "98(3)" = false ∧
    x.candidate "Subject to subsection (3), subsection (1) applies to certificates the Minister of National Revenue makes under subsection (1) and certificates under section 79 of the Unemployment Insurance Act, 1971. French expressly attaches the date after January 1, 1972 to the historical certificates made by that Minister; the coordinated English wording leaves timing for the first branch open." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_98_2A, and_assoc]

end rule_EI_98_2A

namespace rule_EI_98_2B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_98_2B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "98(3)" = false ∧
    x.candidate "Subsection (1) applies to Federal Court documents evidencing those certificates filed, registered or otherwise recorded under provincial law after 1977, subject to the transitional rule in subsection (3)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_98_2B, and_assoc]

end rule_EI_98_2B

namespace rule_EI_98_3

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_98_3.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_98_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "action was pending in a court on February 10, 1988 or a court decision was given on or before that date" = true ∧
    x.defeats "historical Unemployment Insurance Act, 1971 s. 79 as read immediately before September 13, 1988" = false ∧
    x.candidate "For a certificate or document that was the subject of a court action pending on February 10, 1988 or of a court decision on or before that date, former Unemployment Insurance Act, 1971 section 79 as in force immediately before September 13, 1988 continues to apply, displacing the modern certificate regime in this case." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_98_3, and_assoc]

end rule_EI_98_3

namespace rule_EI_99

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_99 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Apply Income Tax Act ss. 160, 161(11), 220(3.1), 221.1, 224–224.3, 227(9.1), 227(10), 248(7) and 248(11) to all specified premiums, interest, penalties and other amounts under Parts IV and VII.1, with necessary modifications; their operative details are external." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_99, and_assoc]

end rule_EI_99

namespace rule_EI_99_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_99_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For s. 99, read the reference in Income Tax Act subsection 224(1.2) to subsection 227(10.1) or a similar provision instead as EI Act section 85 or 152.24, as applicable." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_99_A, and_assoc]

end rule_EI_99_A

namespace rule_EI_99_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_99_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "Bankruptcy and Insolvency Act ss. 69(1), 69.1(1) and Companies’ Creditors Arrangement Act s. 11.09" = false ∧
    x.candidate "Income Tax Act subsection 224(1.2) applies to employer, employee and Part VII.1 premiums and related interest, penalties and other amounts, subject to Bankruptcy and Insolvency Act subsections 69(1) and 69.1(1) and Companies’ Creditors Arrangement Act section 11.09." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_99_B, and_assoc]

end rule_EI_99_B

namespace rule_EI_100

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_100 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a financial institution" = true ∧
    x.performed "Accept for deposit, without discount or commission fees, a cheque payable to the Receiver General for Part IV premiums, interest or penalties, whether drawn on the receiving institution or any other Canadian financial institution." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_100, and_assoc]

end rule_EI_100

namespace rule_EI_101

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_101 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a corporation making a Part IV or regulatory document" = true ∧
    x.performed "Have the return, certificate or other relevant document signed by the president, secretary or treasurer or another person duly authorized by the board or governing body." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_101, and_assoc]

end rule_EI_101

namespace rule_EI_103_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_103_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission or a person affected by the Minister’s appeal decision" = true ∧
    x.invoked "May appeal a s. 91 or 92 decision to the Tax Court within 90 days after communication, or later if the Court grants an extension on an application within a further 90 days after expiry. Tax Court Act and procedural rules apply outside this slice." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_103_1, and_assoc]

end rule_EI_103_1

namespace rule_EI_103_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_103_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Apply Income Tax Act s. 167, excluding paragraph 167(5)(a), with necessary modifications to subsection (1) applications." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_103_11, and_assoc]

end rule_EI_103_11

namespace rule_EI_103_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_103_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Determine time of communication of a s. 91 or 92 appeal decision according to any rule under Tax Court of Canada Act paragraph 20(1.1)(h.1); that external rule is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_103_2, and_assoc]

end rule_EI_103_2

namespace rule_EI_103_3A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_103_3A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Tax Court of Canada" = true ∧
    x.invoked "May vacate, confirm or vary a section 91 appeal decision or a section 92 appealed assessment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_103_3A, and_assoc]

end rule_EI_103_3A

namespace rule_EI_103_3B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_103_3B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Tax Court of Canada" = true ∧
    x.invoked "On a section 92 appeal, may refer the matter to the Minister for reconsideration and reassessment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_103_3B, and_assoc]

end rule_EI_103_3B

namespace rule_EI_103_3C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_103_3C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Tax Court of Canada" = true ∧
    x.performed "Notify the parties in writing of the appeal decision." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_103_3C, and_assoc]

end rule_EI_103_3C

namespace rule_EI_103_3D

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_103_3D x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Tax Court of Canada" = true ∧
    x.performed "Give reasons for the decision; reasons need not be written unless the Court considers writing advisable in the case." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_103_3D, and_assoc]

end rule_EI_103_3D

namespace rule_EI_104_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_104_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Tax Court of Canada or the Minister as applicable" = true ∧
    x.invoked "May decide questions of fact or law necessary for appeals under ss. 91 or 103 or assessment reconsideration under s. 92, and whether someone may be or is affected." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_104_1, and_assoc]

end rule_EI_104_1

namespace rule_EI_104_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_104_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "exceptions elsewhere in this Act" = false ∧
    x.candidate "Tax Court and Minister decisions and authorized s. 90 rulings are final and binding for all purposes of the Act except where it provides otherwise." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_104_2, and_assoc]

end rule_EI_104_2

namespace rule_EI_104_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_104_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the entity responsible for paying attendance allowances" = true ∧
    x.performed "Pay an affected person attending before the Tax Court at its request on an appeal from a Minister decision the Treasury Board-approved travel and other allowances, including lost remunerative time." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_104_3, and_assoc]

end rule_EI_104_3

namespace rule_EI_105

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_105 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a party seeking further appeal or review" = true ∧
    x.defeats "Federal Courts Act appeal" = false ∧
    x.performed "The Tax Court’s s. 103 decision is final and cannot be appealed or reviewed in any court except for an appeal under the Federal Courts Act, whose procedure is outside this slice." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_105, and_assoc]

end rule_EI_105

namespace rule_EI_96_1

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_1.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.premise "employee-premium overpayment or payment in a year without insurable employment" = true ∧
    x.premise "written application within three years after end of year" = true ∧
    x.performed "Refund the employee-premium overpayment or premiums paid in a year without insurable employment if the person applies to the Minister in writing within three years after that year." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_1, and_assoc]

end rule_EI_96_1

namespace rule_EI_96_2

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_2.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.premise "appeal decision under section 91, 92 or 103" = true ∧
    x.premise "written application by the person or employer within 30 days after communication to them" = true ∧
    x.performed "Refund the excess or unnecessary deduction or payment to the person or employer when an appeal under sections 91, 92 or 103 decides it was excessive or unnecessary and that applicant applies in writing within 30 days after communication." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_2, and_assoc]

end rule_EI_96_2

namespace rule_EI_96_3

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_3.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.premise "application within three years after year end" = true ∧
    x.premise "applicant satisfies Minister of excess or unnecessary amount" = true ∧
    x.invoked "Despite Part IV, may refund the excess or unnecessary premium to a person or employer who applies within three years after the year ends and satisfies the Minister that the amount deducted or paid was excessive or unnecessary." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_3, and_assoc]

end rule_EI_96_3

namespace rule_EI_96_3_1

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_3_1.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_3_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.premise "amount deemed not deducted under s. 82.01" = true ∧
    x.premise "application within three years after end of remittance year" = true ∧
    x.invoked "May refund the employer an amount remitted but deemed not deducted under section 82.01 if the employer applies within three years after the end of the year it was remitted for." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_3_1, and_assoc]

end rule_EI_96_3_1

namespace rule_EI_96_4

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_4.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.premise "yearly insurable earnings at most $2,000" = true ∧
    x.performed "Refund all employee premiums properly deducted by one or more employers for the year if the person’s insurable earnings do not exceed $2,000, subject to the self-employment exception and application rules." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_4, and_assoc]

end rule_EI_96_4

namespace rule_EI_96_4_1

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_4_1.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_4_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.premise "person is also self-employed under Part VII.1" = true ∧
    x.premise "total earnings more than $2,000" = true ∧
    x.defeats "96(4)" = false ∧
    x.performed "Do not pay a subsection (4) refund to a person also subject to Part VII.1 as self-employed whose total employment and self-employment earnings under that Part exceed $2,000." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_4_1, and_assoc]

end rule_EI_96_4_1

namespace rule_EI_96_5

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_5.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.premise "not self-employed under Part VII.1" = true ∧
    x.premise "insurable earnings > $2,000" = true ∧
    x.premise "insurable earnings less subsection (4) deductions < $2,000" = true ∧
    x.premise "computed refund > $1" = true ∧
    x.performed "Refund $2,000 less the difference between insurable earnings and aggregate subsection (4) deductions if the person is not self-employed under Part VII.1, insurable earnings are over $2,000 but net earnings are below $2,000, and the resulting refund exceeds $1." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_5, and_assoc]

end rule_EI_96_5

namespace rule_EI_96_5_1

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_5_1.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_5_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.premise "insured earnings and Part VII.1 self-employment" = true ∧
    x.premise "total earnings > $2,000" = true ∧
    x.premise "total earnings less all specified premiums < $2,000" = true ∧
    x.premise "lesser computed amount > $1" = true ∧
    x.performed "Refund the lesser of employee-premium deductions and $2,000 minus total earnings net of employee deductions and section 152.21 premiums, if the resulting amount exceeds $1. The person must have insurable earnings and Part VII.1 self-employment, with total earnings above $2,000 but net total below $2,000." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_5_1, and_assoc]

end rule_EI_96_5_1

namespace rule_EI_96_6

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_6.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.premise "1996 employer premium < $60,000" = true ∧
    x.premise "computed amount > $1" = true ∧
    x.premise "apply subsection (8) cap" = true ∧
    x.performed "For 1997, refund the stated premium difference after the $250 adjustment, if the 1996 employer premium is below $60,000 and the calculated amount exceeds $1. The 1996 zero and historical inclusion rules and subsection (8) caps apply." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_6, and_assoc]

end rule_EI_96_6

namespace rule_EI_96_7

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_7.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_7 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.premise "1996 employer premium < $60,000" = true ∧
    x.premise "computed amount > $1" = true ∧
    x.premise "apply subsection (8) cap" = true ∧
    x.performed "For 1998, refund the stated premium difference after the $250 adjustment divided by four, if the 1996 employer premium is below $60,000 and the calculated amount exceeds $1. The 1996 zero and historical inclusion rules and subsection (8) caps apply." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_7, and_assoc]

end rule_EI_96_7

namespace rule_EI_96_7_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_7_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For subsections (6) and (7), treat the 1996 premium input P1 as zero if the person was not required to pay a 1996 employer premium." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_7_1, and_assoc]

end rule_EI_96_7_1

namespace rule_EI_96_8A

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8A.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.premise "1996 premium < $50,000" = true ∧
    x.performed "Do not pay a subsection (6) or (7) refund above the cap for the applicable 1996 employer-premium band." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8A, and_assoc]

end rule_EI_96_8A

namespace rule_EI_96_8B

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8B.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.premise "$50,000 ≤ 1996 premium < $60,000" = true ∧
    x.performed "Do not pay a subsection (6) or (7) refund above the cap for the applicable 1996 employer-premium band." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8B, and_assoc]

end rule_EI_96_8B

namespace rule_EI_96_8_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For subsections (6) to (8), the 1996 employer premium includes what was required that year under the Unemployment Insurance Act, not separately encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_1, and_assoc]

end rule_EI_96_8_1

namespace rule_EI_96_8_2

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_2.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.premise "deductible premium earnings paid in the respective year" = true ∧
    x.premise "employee is at least 18 and under 25 at any time in the relevant year" = true ∧
    x.premise "computed refund > $1" = true ∧
    x.performed "For 1999, refund the difference between qualifying 1999 and 1998 insurable earnings multiplied by 1.4 times the 1999 premium rate, if the amount exceeds $1. Each earnings figure uses deductible earnings the employer paid to workers age 18 through 24 at any time in the respective year." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_2, and_assoc]

end rule_EI_96_8_2

namespace rule_EI_96_8_3

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_3.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.premise "deductible premium earnings paid in the respective year" = true ∧
    x.premise "employee is at least 18 and under 25 at any time in the relevant year" = true ∧
    x.premise "computed refund > $1" = true ∧
    x.performed "For 2000, refund the difference between qualifying 2000 and 1998 insurable earnings multiplied by 1.4 times the 2000 premium rate, if the amount exceeds $1. Each earnings figure uses deductible earnings the employer paid to workers age 18 through 24 at any time in the respective year." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_3, and_assoc]

end rule_EI_96_8_3

namespace rule_EI_96_8_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.performed "Eliminate a refund under subsection (8.2) or (8.3), or reduce it by the sum considered appropriate, when it is determined an employer applying for or receiving it unduly terminated or changed conditions of an employee’s employment to obtain or increase the refund." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_4, and_assoc]

end rule_EI_96_8_4

namespace rule_EI_96_8_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.performed "Notify the employer as if issuing an assessment notice if the Minister eliminates or reduces the refund under subsection (8.4); state non-entitlement or the specified reduction." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_5, and_assoc]

end rule_EI_96_8_5

namespace rule_EI_96_8_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For subsection (8.4), determine the employer unduly terminated or changed conditions to obtain or increase the refund if a competent body so establishes by order, decision or ruling." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_6, and_assoc]

end rule_EI_96_8_6

namespace rule_EI_96_8_7

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_7.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_7 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.premise "2010 premium at most $10,000" = true ∧
    x.premise "gross difference exceeds $2 before applying payment cap" = true ∧
    x.performed "For 2011, compute the gross difference between the 2011 employer premium and the 2010 employer premium. If the 2010 premium is at most $10,000 and the gross difference exceeds $2, refund the qualifying amount up to $1,000 under 96(8.9); the ceiling limits payment, not eligibility." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_7, and_assoc]

end rule_EI_96_8_7

namespace rule_EI_96_8_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For subsection (8.7), P1 is zero if no 2010 employer premium was required." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_8, and_assoc]

end rule_EI_96_8_8

namespace rule_EI_96_8_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.performed "Cap the subsection (8.7) refund at $1,000." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_9, and_assoc]

end rule_EI_96_8_9

namespace rule_EI_96_8_91

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_91.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_91 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.premise "2011 premium at most $10,000" = true ∧
    x.premise "gross difference exceeds $2 before applying payment cap" = true ∧
    x.performed "For 2012, compute the gross difference between the 2012 employer premium and the 2011 employer premium. If the 2011 premium is at most $10,000 and the gross difference exceeds $2, refund the qualifying amount up to $1,000 under 96(8.93); the ceiling limits payment, not eligibility." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_91, and_assoc]

end rule_EI_96_8_91

namespace rule_EI_96_8_92

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_92 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For subsection (8.91), P1 is zero if no 2011 employer premium was required." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_92, and_assoc]

end rule_EI_96_8_92

namespace rule_EI_96_8_93

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_93 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.performed "Cap the subsection (8.91) refund at $1,000." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_93, and_assoc]

end rule_EI_96_8_93

namespace rule_EI_96_8_94

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_94.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_94 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.premise "2012 premium at most $15,000" = true ∧
    x.premise "gross difference exceeds $2 before applying payment cap" = true ∧
    x.performed "For 2013, compute the gross difference between the 2013 employer premium and the 2012 employer premium. If the 2012 premium is at most $15,000 and the gross difference exceeds $2, refund the qualifying amount up to $1,000 under 96(8.96); the ceiling limits payment, not eligibility." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_94, and_assoc]

end rule_EI_96_8_94

namespace rule_EI_96_8_95

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_95 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For subsection (8.94), P1 is zero if no 2012 employer premium was required." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_95, and_assoc]

end rule_EI_96_8_95

namespace rule_EI_96_8_96

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_96 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.performed "Cap the subsection (8.94) refund at $1,000." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_96, and_assoc]

end rule_EI_96_8_96

namespace rule_EI_96_8_97

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_97.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_97 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.premise "employer premium at most $15,000" = true ∧
    x.premise "premiums deductible on earnings" = true ∧
    x.premise "computed refund > $2" = true ∧
    x.performed "For 2015, if the employer premium is at most $15,000 and the calculated refund exceeds $2, refund 0.28% multiplied by 1.4 multiplied by insurable earnings that employer paid in the year for which premiums were deductible." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_97, and_assoc]

end rule_EI_96_8_97

namespace rule_EI_96_8_98

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_98.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_98 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.premise "employer premium at most $15,000" = true ∧
    x.premise "premiums deductible on earnings" = true ∧
    x.premise "computed refund > $2" = true ∧
    x.performed "For 2016, if the employer premium is at most $15,000 and the calculated refund exceeds $2, refund 0.28% multiplied by 1.4 multiplied by insurable earnings that employer paid in the year for which premiums were deductible." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_8_98, and_assoc]

end rule_EI_96_8_98

namespace rule_EI_96_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "If two or more employers are associated by regulation at any time in the refund year, they are treated as one employer only for subsections (6) through (8.4). The regulation defining association is outside this slice." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_9, and_assoc]

end rule_EI_96_9

namespace rule_EI_96_10

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_10.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_10 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "written application to Minister" = true ∧
    x.premise "within three years after end of relevant year" = true ∧
    x.candidate "A section 96 refund is payable only if the application is made in writing to the Minister within three years after the end of the year for which premiums were deducted or required. Any particular application deadline stated elsewhere in section 96 still needs to be checked." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_10, and_assoc]

end rule_EI_96_10

namespace rule_EI_96_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Crown" = true ∧
    x.invoked "The Crown may recover at any time as a debt any excess amount the Minister refunded to an applicant or applied to their Crown liability, whether or not the application contained incorrect or incomplete information. French frames the excess in terms of information from the application or other sources and deductions for a person’s premiums; whether an error unrelated to that information is covered remains a bilingual scope point." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_11, and_assoc]

end rule_EI_96_11

namespace rule_EI_96_12

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_12 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.invoked "If a person owes or is about to owe a payment to the federal Crown, may apply a refund otherwise payable under this section to that liability and notify the person instead of paying the refund." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_12, and_assoc]

end rule_EI_96_12

namespace rule_EI_96_13

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_13.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_13 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the authority paying or applying interest" = true ∧
    x.premise "interest below $1 excluded" = true ∧
    x.premise "subject to subsection (13.1) exclusions" = true ∧
    x.performed "On an overpayment refunded or applied to another liability, pay or apply interest at the prescribed annual rate in the prescribed circumstances and periods, except when the interest is below $1. The prescribed rate and periods are outside this slice." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_13, and_assoc]

end rule_EI_96_13

namespace rule_EI_96_13_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_13_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the authority paying or applying interest" = true ∧
    x.performed "Despite subsection (13), no interest on refunds under subsections (3.1), (8.7), (8.91), (8.94), (8.97) or (8.98), including those applied to another liability." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_13_1, and_assoc]

end rule_EI_96_13_1

namespace rule_EI_2_AFFIDAVIT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_AFFIDAVIT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "An affidavit is one sworn or affirmed before a commissioner of oaths or another person authorized to take affidavits." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_AFFIDAVIT, and_assoc]

end rule_EI_2_AFFIDAVIT

namespace rule_EI_2_DELIVERY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_DELIVERY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Confirmed delivery service means certified mail, registered mail, or another delivery service providing proof of delivery." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_DELIVERY, and_assoc]

end rule_EI_2_DELIVERY

namespace rule_EI_2_DOCUMENTS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_DOCUMENTS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Documents includes money, securities, books, records, letters, telegrams, vouchers, invoices, accounts and financial or other statements." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_DOCUMENTS, and_assoc]

end rule_EI_2_DOCUMENTS

namespace rule_EI_2_DWELLING

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_DWELLING x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A dwelling-house is all or part of a building or structure kept or occupied as a permanent or temporary residence. Includes a yard building connected by doorway or covered enclosed passage and a mobile unit designed and currently used as a permanent or temporary residence." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_DWELLING, and_assoc]

end rule_EI_2_DWELLING

namespace rule_EI_102_1A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_1A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a CRA officer, RCMP member or authorized person" = true ∧
    x.invoked "May lay an information or make a complaint under Part IV." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_1A, and_assoc]

end rule_EI_102_1A

namespace rule_EI_102_1B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_1B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "If an information or complaint appears laid or made under Part IV, it is deemed laid or made by an authorized person and lack of authority may be raised only by the Minister or a person acting for the Minister or Crown." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_1B, and_assoc]

end rule_EI_102_1B

namespace rule_EI_102_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "An information or complaint may address multiple Part IV offences, and multiplicity alone does not render a prosecution document or proceeding objectionable or insufficient." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_2, and_assoc]

end rule_EI_102_2

namespace rule_EI_102_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a provincial court judge within the meaning of Criminal Code section 2" = true ∧
    x.invoked "May handle the Part IV offence even if its facts arose elsewhere when the accused resides, carries on business, is found, is apprehended or is in custody within the judge’s territory. The external Criminal Code definition is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_3, and_assoc]

end rule_EI_102_3

namespace rule_EI_102_4

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_4.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person authorized to lay an information or make a complaint" = true ∧
    x.premise "within five years after subject matter arose" = true ∧
    x.invoked "May lay or make it for a Part IV offence within five years after its subject matter arose." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_4, and_assoc]

end rule_EI_102_4

namespace rule_EI_102_5

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_5.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "officer attests to having charge of the appropriate records and knows facts" = true ∧
    x.premise "states registered mailing to addressee on named day and gives address" = true ∧
    x.premise "exhibits registration certificate or relevant true copy and a true copy of request, notice or demand" = true ∧
    x.candidate "A CRA affidavit is evidence of a request, notice or demand and of its mailing when the Part or regulations provide for mailing and the required affidavit facts and exhibits are supplied." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_5, and_assoc]

end rule_EI_102_5

namespace rule_EI_102_6

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_6.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "officer attests to having charge of the appropriate records and knows facts" = true ∧
    x.premise "states personal service on named day to the intended person" = true ∧
    x.premise "exhibits true copy of the request, notice or demand" = true ∧
    x.candidate "A CRA affidavit is evidence of a request, notice or demand and personal service when the Part or regulations provide for personal service and the affidavit has the required facts and exhibit." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_6, and_assoc]

end rule_EI_102_6

namespace rule_EI_102_7

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_7.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_7 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Part or regulations require document" = true ∧
    x.premise "CRA officer attests to having charge of the appropriate records" = true ∧
    x.premise "careful examination and search found no filing or making by the person in that case" = true ∧
    x.candidate "A qualifying CRA affidavit is evidence that a required return, statement, answer or certificate was not filed or made." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_7, and_assoc]

end rule_EI_102_7

namespace rule_EI_102_8

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_8.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_8 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Part or regulations require document" = true ∧
    x.premise "CRA officer attests to having charge of the appropriate records" = true ∧
    x.premise "careful examination shows the particular filing or making day" = true ∧
    x.candidate "A qualifying CRA affidavit is evidence that a required return, statement, answer or certificate was filed or made on the particular day and not before." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_8, and_assoc]

end rule_EI_102_8

namespace rule_EI_102_9

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_9.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_9 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "officer attests to having charge of the appropriate records" = true ∧
    x.premise "annexed document is a document or true copy made by or for an employer, the Minister or a person exercising Minister powers" = true ∧
    x.candidate "A qualifying CRA affidavit is admissible evidence of the nature and contents of the annexed document and has the same probative force as the original if proved in the ordinary way. This is not conclusive proof." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_9, and_assoc]

end rule_EI_102_9

namespace rule_EI_102_10

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_10.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_10 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "officer attests to having charge of the appropriate records and knows Agency practice" = true ∧
    x.premise "examination shows the assessment notice for a particular year was mailed or otherwise communicated to the employer on a particular day" = true ∧
    x.premise "careful examination and search found no appeal notice received within the allowed time" = true ∧
    x.candidate "A qualifying CRA affidavit is evidence of its statements about communication of an assessment and absence of a timely appeal." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_10, and_assoc]

end rule_EI_102_10

namespace rule_EI_102_18

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_18.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_18 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "officer attests to having charge of the appropriate records" = true ∧
    x.premise "examination shows Receiver General did not receive an amount required under Act as premiums" = true ∧
    x.candidate "In an Act prosecution, a qualifying CRA affidavit is evidence of its statements about a required premium remittance not received." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_18, and_assoc]

end rule_EI_102_18

namespace rule_EI_102_11A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_11A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "When an affidavit under this section appears to be made by a CRA officer, proof is unnecessary of the affidavit maker’s signature." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_11A, and_assoc]

end rule_EI_102_11A

namespace rule_EI_102_11B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_11B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "When an affidavit under this section appears to be made by a CRA officer, proof is unnecessary of that the maker is a CRA officer." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_11B, and_assoc]

end rule_EI_102_11B

namespace rule_EI_102_11C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_11C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "When an affidavit under this section appears to be made by a CRA officer, proof is unnecessary of the signature or official character of the person before whom it was sworn." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_11C, and_assoc]

end rule_EI_102_11C

namespace rule_EI_102_12

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_12 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the adjudicator" = true ∧
    x.performed "Take judicial notice of all Part IV orders without requiring special pleading or proof." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_12, and_assoc]

end rule_EI_102_12

namespace rule_EI_102_13

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_13 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A qualifying Part IV document appearing executed in the written name of the Minister, Deputy Minister of National Revenue, Commissioner of Customs and Revenue, Commissioner of Revenue, or an officer authorized to exercise Part IV Minister powers or duties is deemed signed, made and issued by that named person unless the Minister or a person acting for the Minister or Crown calls it into question." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_13, and_assoc]

end rule_EI_102_13

namespace rule_EI_102_14

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_14 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "When the Minister sends the required assessment notice, the assessment is deemed made on the sending day." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_14, and_assoc]

end rule_EI_102_14

namespace rule_EI_102_15

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_15 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "An apparently Minister-authorized form is deemed so authorized under Part IV unless the Minister or someone acting for the Minister or Crown calls it into question." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_15, and_assoc]

end rule_EI_102_15

namespace rule_EI_102_16

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_16.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_16 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "unless contrary evidence is produced" = true ∧
    x.candidate "In a prosecution for a Part IV offence, production of the required return, certificate, statement or answer apparently filed, delivered, made or signed by or for the person charged proves that act absent contrary evidence." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_16, and_assoc]

end rule_EI_102_16

namespace rule_EI_102_17

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_17.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_17 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "unless contrary evidence is produced" = true ∧
    x.candidate "In proceedings before the Minister or Tax Court under section 104, production of the required return, certificate, statement or answer apparently filed, delivered, made or signed by or for the employer proves that act absent contrary evidence." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_17, and_assoc]

end rule_EI_102_17

namespace rule_EI_102_19A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_19A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For Part IV, read the firm name of a partnership in a notice or other document as all of its members." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_19A, and_assoc]

end rule_EI_102_19A

namespace rule_EI_102_19B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_19B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For Part IV, deem a notice or other document provided to each partnership member when mailed, served or otherwise sent to the partnership at its latest known address or place of business, or at the latest known address of an unlimited-liability member if a limited partnership, otherwise any member." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_102_19B, and_assoc]

end rule_EI_102_19B

namespace rule_EI_106_1A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_106_1A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the employer" = true ∧
    x.incident "An employer contravening subsection 82(1) or 86(2) is guilty of an offence and, on summary conviction, liable in addition to other penalties to a fine of no more than $5,000." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_106_1A, and_assoc]

end rule_EI_106_1A

namespace rule_EI_106_1B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_106_1B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the employer" = true ∧
    x.incident "On summary conviction for an employer offence under subsection (1), the court may instead impose the fine plus imprisonment of no more than six months." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_106_1B, and_assoc]

end rule_EI_106_1B

namespace rule_EI_106_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_106_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person contravening section 87 or 88" = true ∧
    x.incident "Contravention of section 87 or 88 is an offence punishable on summary conviction." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_106_2, and_assoc]

end rule_EI_106_2

namespace rule_EI_106_3

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_106_3.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_106_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person contravening regulations under 108(1)(a) or (b)" = true ∧
    x.premise "a regulation under paragraph 108(1)(a) or (b) was contravened" = true ∧
    x.premise "fine applies on summary conviction" = true ∧
    x.incident "A person who contravenes a regulation made under paragraph 108(1)(a) or (b) is guilty of an offence. On summary conviction, the fine is additional to any other penalty. The stated minimum is $25 per default day, limited by the $1,000 aggregate ceiling; the typed expression is only this capped minimum, not the court’s chosen fine." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_106_3, and_assoc]

end rule_EI_106_3

namespace rule_EI_106_4A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_106_4A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person" = true ∧
    x.performed "It is an offence to make, participate in, assent to or acquiesce in making a false or deceptive statement in a return, certificate, statement or answer actually filed or made as required by or under Part IV or VII.1 or the regulations. An unfiled working draft is not by itself the specified record." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_106_4A, and_assoc]

end rule_EI_106_4A

namespace rule_EI_106_4B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_106_4B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person" = true ∧
    x.performed "Destroying, altering, mutilating, secreting or otherwise disposing of employer records or books to evade an Act premium is an offence." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_106_4B, and_assoc]

end rule_EI_106_4B

namespace rule_EI_106_4C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_106_4C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person" = true ∧
    x.performed "Making false or deceptive entries or omitting material particulars in employer records or books, or assenting to or acquiescing in those acts, is an offence." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_106_4C, and_assoc]

end rule_EI_106_4C

namespace rule_EI_106_4D

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_106_4D x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person" = true ∧
    x.performed "Wilfully evading or attempting to evade compliance with the Act or payment of its premiums is an offence." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_106_4D, and_assoc]

end rule_EI_106_4D

namespace rule_EI_106_4E

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_106_4E x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person" = true ∧
    x.performed "Conspiring to commit an offence in paragraphs (a) to (d) is an offence." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_106_4E, and_assoc]

end rule_EI_106_4E

namespace rule_EI_106_5A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_106_5A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person guilty of an offence in subsection (4)" = true ∧
    x.incident "On summary conviction, in addition to other penalties, liable to a fine from $25 to $5,000 plus, where appropriate, up to twice the premium that should have been shown as payable or that was sought to be evaded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_106_5A, and_assoc]

end rule_EI_106_5A

namespace rule_EI_106_5B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_106_5B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person guilty of an offence in subsection (4)" = true ∧
    x.incident "On summary conviction, in addition to other penalties, the fine may be combined with imprisonment of no more than six months." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_106_5B, and_assoc]

end rule_EI_106_5B

namespace rule_EI_106_6

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_106_6.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_106_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a convicted person" = true ∧
    x.premise "conviction for specified contravention" = true ∧
    x.premise "same contravention" = true ∧
    x.premise "exception if penalty assessed or demanded before information or complaint" = true ∧
    x.defeats "section 82 or section 108 regulatory penalty for same conduct" = false ∧
    x.candidate "A person convicted under Part IV for contravening subsection 82(1) or regulations under 108(1)(a) or (b) owes no section 82 or section 108-regulation penalty for the same conduct unless assessed or demanded before the initiating information or complaint." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_106_6, and_assoc]

end rule_EI_106_6

namespace rule_EI_107

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_107 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a participating corporate officer, director or agent" = true ∧
    x.incident "When a corporation commits a Part IV offence, an officer, director or agent who directed, authorized, assented to, acquiesced in or participated is guilty as a party and liable to the offence punishment upon conviction even if the corporation was not prosecuted or convicted." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_107, and_assoc]

end rule_EI_107

namespace rule_EI_108_1A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_1A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.invoked "With Governor in Council approval, may make regulations requiring specified classes to file information returns about premiums, including categorizing employee premium information by province of employment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_1A, and_assoc]

end rule_EI_108_1A

namespace rule_EI_108_1B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_1B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.invoked "With Governor in Council approval, may make regulations requiring filers under paragraph (a) to give a copy or prescribed portion to people whose premiums it concerns." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_1B, and_assoc]

end rule_EI_108_1B

namespace rule_EI_108_1D

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_1D x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.invoked "With Governor in Council approval, the Minister may make regulations respecting how a provision that applies or extends to the employer of an insured person applies or extends to a person who pays all or part of that insured person’s remuneration for insurable employment, and to that payer’s employer." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_1D, and_assoc]

end rule_EI_108_1D

namespace rule_EI_108_1E

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_1E x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.invoked "With Governor in Council approval, the Minister may make regulations permitting employers to deduct premiums paid on behalf of insured persons otherwise than from the remuneration for the period for which those premiums were payable." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_1E, and_assoc]

end rule_EI_108_1E

namespace rule_EI_108_1F

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_1F.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_1F x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.premise "insured persons work under the other person’s general control or direct supervision, or are paid by that person; or with that person’s concurrence work on premises or property in which that person has licence, permit or agreement rights" = true ∧
    x.premise "deeming is for premium payment, in addition to the actual employer" = true ∧
    x.invoked "With Governor in Council approval, may make regulations treating another person as an additional employer for premiums when the specified control, supervision, payment or licensed-premises situations apply, and providing for payment and recovery. The French recovery limb refers to duplicative premiums; scope of recovery beyond that is not resolved here." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_1F, and_assoc]

end rule_EI_108_1F

namespace rule_EI_108_1G

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_1G x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.invoked "With Governor in Council approval, may make regulations defining or determining earnings, pay periods, insurable earnings amounts and allocating earnings to insurable employment periods." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_1G, and_assoc]

end rule_EI_108_1G

namespace rule_EI_108_1H

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_1H x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.invoked "With Governor in Council approval, may make regulations determining premiums payable." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_1H, and_assoc]

end rule_EI_108_1H

namespace rule_EI_108_1I

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_1I x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.invoked "With Governor in Council approval, may make regulations prescribing or regulating manner, conditions and times of payment and recording." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_1I, and_assoc]

end rule_EI_108_1I

namespace rule_EI_108_1J

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_1J x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.invoked "With Governor in Council approval, may make regulations determining insured workers’ earnings and premiums when the employer did not keep required records, books or accounts." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_1J, and_assoc]

end rule_EI_108_1J

namespace rule_EI_108_1K

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_1K x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.invoked "With Governor in Council approval, may make regulations regulating possession, custody or control of documents or things used in administering the Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_1K, and_assoc]

end rule_EI_108_1K

namespace rule_EI_108_1L

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_1L x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.invoked "With Governor in Council approval, may make regulations registering employers." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_1L, and_assoc]

end rule_EI_108_1L

namespace rule_EI_108_1M

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_1M x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.invoked "With Governor in Council approval, may make regulations allocating employer premium payments to particular insured persons." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_1M, and_assoc]

end rule_EI_108_1M

namespace rule_EI_108_1N

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_1N x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.invoked "With Governor in Council approval, may make regulations regulating the procedure for rulings or appeals under sections 90 through 92." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_1N, and_assoc]

end rule_EI_108_1N

namespace rule_EI_108_1O

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_1O x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.invoked "With Governor in Council approval, may make regulations defining or determining associated employers and allocation of refunds under section 96." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_1O, and_assoc]

end rule_EI_108_1O

namespace rule_EI_108_1P

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_1P x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.invoked "With Governor in Council approval, may make regulations prescribing or providing for matters Part IV directs to regulations." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_1P, and_assoc]

end rule_EI_108_1P

namespace rule_EI_108_1C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_1C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.invoked "With Governor in Council approval may prescribe a penalty for non-compliance with regulations under paragraph (a) or (b): $25 per day of non-compliance, at least $100 and at most $2,500." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_1C, and_assoc]

end rule_EI_108_1C

namespace rule_EI_108_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.invoked "May authorize an officer or class of officers to exercise Minister powers or perform Minister duties under Part IV." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_11, and_assoc]

end rule_EI_108_11

namespace rule_EI_108_2

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_2.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.premise "Minister considers it impossible to apply the regulation" = true ∧
    x.premise "Minister acts on own initiative or on an employer’s request" = true ∧
    x.invoked "If the Minister considers that applying a regulation is not possible, the Minister may on their own initiative or at an employer’s request approve alternative methods for defining and determining insurable earnings and for determining the premiums payable on those earnings." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_2, and_assoc]

end rule_EI_108_2

namespace rule_EI_108_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.defeats "conditions the Minister considers appropriate" = false ∧
    x.invoked "May alter or rescind an approved method at any time subject to any conditions considered appropriate." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_3, and_assoc]

end rule_EI_108_3

namespace rule_EI_108_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Paragraph (1)(p) regulations prescribing or providing for a subsection 82(1) matter take effect when published in the Canada Gazette, or a later or earlier day specified in the regulation." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_108_4, and_assoc]

end rule_EI_108_4

namespace rule_EI_96_9B

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_9B.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_9B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the authority allocating the refund" = true ∧
    x.premise "associated employers under this subsection" = true ∧
    x.performed "Allocate the refund among the associated employers in the prescribed manner; the details of that manner are not encoded." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_96_9B, and_assoc]

end rule_EI_96_9B

namespace rule_EI_2_SUPPORT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_SUPPORT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "An employment support measure is a measure established under section 59; the substantive section 59 grant is outside this slice." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_SUPPORT, and_assoc]

end rule_EI_2_SUPPORT

namespace rule_EI_2_OVERPAY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_OVERPAY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Overpayment of benefits excludes a Part VII benefit repayment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_OVERPAY, and_assoc]

end rule_EI_2_OVERPAY

namespace rule_EI_2_BENEFITS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_BENEFITS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Benefits means unemployment benefits payable under Part I, VII.1 or VIII." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_2_BENEFITS, and_assoc]

end rule_EI_2_BENEFITS

namespace rule_EI_80_1_1

abbrev CaseFacts := Findings (EiPremCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiPremiumsEarnings.rule_EI_80_1_1.eiPremCond.any (evalEiPremCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_80_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission with Governor in Council approval" = true ∧
    x.premise "Governor in Council approval" = true ∧
    x.premise "amount owing under this Act, other than Parts IV and VII" = true ∧
    x.invoked "May make regulations respecting payment of interest on amounts owing to the Crown under this Act, except under Parts IV and VII. Paragraphs (a) to (c) are illustrative, not exhaustive." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_80_1_1, and_assoc]

end rule_EI_80_1_1

namespace rule_EI_88_6_THIRD_PARTY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_6_THIRD_PARTY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For section 88, third party means the person on whom the Minister proposes to impose a subsection (5) requirement about one or more unnamed persons." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_6_THIRD_PARTY, and_assoc]

end rule_EI_88_6_THIRD_PARTY

namespace rule_EI_88_7_GROUP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_7_GROUP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For section 88, group refers to more than one unnamed person to whom a proposed subsection (5) requirement relates." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiPremiumsEarnings.rule_EI_88_7_GROUP, and_assoc]

end rule_EI_88_7_GROUP

end CaLaw.Semantics.NextOtherEiPremiumsEarnings
