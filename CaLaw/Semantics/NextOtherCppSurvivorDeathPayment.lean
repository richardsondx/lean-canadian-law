import CaLaw.Rules.CppSurvivorDeathPayment
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherCppSurvivorDeathPayment
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_CPP_60_3

abbrev CaseFacts := Findings (CppSdpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_60_3.cppSdpCond.any (evalCppSdpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_60_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the person or agency having decision-making responsibility for the deceased child or orphan at the time of the death, or, if there is none, any person or agency the Minister directs" = true ∧
    x.premise "a disabled contributor's child's benefit would, if the application had been approved, have been payable to a child of a disabled contributor on an application made before the child's death, or an orphan's benefit would, if the application had been approved, have been payable to an orphan of a contributor on an application made before the orphan's death" = true ∧
    x.premise "the child or orphan died after December 31, 1977, not having reached 18 years of age" = true ∧
    x.premise "no application had been made at the time of the death" = true ∧
    x.premise "the application is made within one year after the death" = true ∧
    x.premise "the applicant is the person or agency having decision-making responsibility for the child or orphan at the time of the death or, if there was none, a person or agency the Minister directs" = true ∧
    x.invoked "Where a disabled contributor's child's benefit or an orphan's benefit would have been payable to a child or orphan on an application made before the child's or orphan's death, and the child or orphan dies after 31 December 1977 before reaching 18 years of age with no application made, an application may be made within one year after the death by the person or agency having decision-making responsibility for the child or orphan at the time of the death or, if there is none, by any person or agency the Minister directs. The marginal note calls this an exception: it lets a different applicant apply, within one year, for a benefit the s. 60(2) estate rule (CPP-60-2, cpp-retirement) would otherwise govern; ss. 60(4) and (5) then apply to it. Prose conditions marked debt (Design Plan v2)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_60_3, and_assoc]

end rule_CPP_60_3

namespace rule_CPP_60_4

abbrev CaseFacts := Findings (CppSdpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_60_4.cppSdpCond.any (evalCppSdpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_60_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "an application is made under subsection 60(2) or (3)" = true ∧
    x.premise "the benefit would have been payable to the deceased person referred to in subsection 60(2) or to the deceased child or orphan referred to in subsection 60(3)" = true ∧
    x.performed "Where an application is made under s. 60(2) or (3), a benefit that would have been payable to the deceased person referred to in s. 60(2), or to the deceased child or orphan referred to in s. 60(3), must be paid to the estate or to a person prescribed by regulation (Canada Pension Plan Regulations, a named gap). The text is passive; the Minister is named as the payer, as in s. 71(1). Prose conditions marked debt (Design Plan v2)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_60_4, and_assoc]

end rule_CPP_60_4

namespace rule_CPP_60_5_A

abbrev CaseFacts := Findings (CppSdpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_60_5_A.cppSdpCond.any (evalCppSdpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_60_5_A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the application is made under subsection 60(2) or (3)" = true ∧
    x.premise "the deceased person would, before the death, have been entitled on approval of an application to payment of a benefit under the Act" = true ∧
    x.candidate "An application made under s. 60(2) or (3) is deemed to have been received on the date of the death of a person who, before the death, would have been entitled, on approval of an application, to payment of a benefit under the Act. Prose conditions marked debt (Design Plan v2)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_60_5_A, and_assoc]

end rule_CPP_60_5_A

namespace rule_CPP_60_5_B

abbrev CaseFacts := Findings (CppSdpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_60_5_B.cppSdpCond.any (evalCppSdpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_60_5_B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the application is made under subsection 60(2) or (3)" = true ∧
    x.premise "the deceased is a child or orphan referred to in subsection 60(3)" = true ∧
    x.premise "the person or agency having decision-making responsibility for the child or orphan did not make an application before the death" = true ∧
    x.candidate "An application made under s. 60(2) or (3) is deemed to have been received on the date of the death of a child or orphan referred to in s. 60(3), if the person or agency having decision-making responsibility for the child or orphan did not apply before the death. Prose conditions marked debt (Design Plan v2)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_60_5_B, and_assoc]

end rule_CPP_60_5_B

namespace rule_CPP_71_1

abbrev CaseFacts := Findings (CppSdpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_71_1.cppSdpCond.any (evalCppSdpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_71_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "payment of a death benefit is approved" = true ∧
    x.defeats "71(2)" = false ∧
    x.defeats "71(3)" = false ∧
    x.performed "Where payment of a death benefit is approved, the Minister must pay the death benefit to the estate of the contributor, except as provided in s. 71(2) and (3). Prose conditions marked debt (Design Plan v2)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_71_1, and_assoc]

end rule_CPP_71_1

namespace rule_CPP_71_2

abbrev CaseFacts := Findings (CppSdpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_71_2.cppSdpCond.any (evalCppSdpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_71_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "payment of a death benefit is approved (implied by s. 71(1), to which s. 71(2) is the exception)" = true ∧
    x.premise "one of: (a) the Minister is satisfied, after making reasonable inquiries, that there is no estate; (b) the estate has not applied for the death benefit within the prescribed time interval following the contributor's death; or (c) the contributor died before January 1, 2019 and the amount of the death benefit is less than the prescribed amount" = true ∧
    x.premise "the payee is a person or body prescribed by regulation" = true ∧
    x.invoked "The Minister may direct payment of a death benefit, in whole or in part, to a person or body prescribed by regulation where (a) the Minister is satisfied, after making reasonable inquiries, that there is no estate; (b) the estate has not applied for the death benefit within the prescribed time interval after the contributor's death; or (c) the contributor died before 1 January 2019 and the death benefit is less than the prescribed amount. Any one of the three is enough. Prose conditions marked debt (Design Plan v2)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_71_2, and_assoc]

end rule_CPP_71_2

namespace rule_CPP_71_3

abbrev CaseFacts := Findings (CppSdpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_71_3.cppSdpCond.any (evalCppSdpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_71_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "a payment of the death benefit has been made under subsection 71(2)" = true ∧
    x.premise "the claim is by an applicant after that payment" = true ∧
    x.candidate "Where a payment has been made under s. 71(2), the Minister is not liable to make that payment to any later applicant. Prose conditions marked debt (Design Plan v2)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_71_3, and_assoc]

end rule_CPP_71_3

namespace rule_CPP_72_A

abbrev CaseFacts := Findings (CppSdpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_72_A.cppSdpCond.any (evalCppSdpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_72_A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "payment of a survivor's pension is approved" = true ∧
    x.premise "subparagraph 44(1)(d)(i) applies" = true ∧
    x.premise "the starting month is the month following the month in which: the contributor died, if the survivor had reached 35 years of age at the contributor's death or was a survivor with dependent children; otherwise, the survivor became a survivor who, not having reached 65 years of age, is disabled; otherwise, the survivor reached 65 years of age" = true ∧
    x.premise "the pension is not payable for any month earlier than the twelfth month preceding the month following the month in which the application was received" = true ∧
    x.defeats "62" = false ∧
    x.candidate "Subject to s. 62, where payment of a survivor's pension is approved and s. 44(1)(d)(i) applies, the pension is payable for each month beginning with the month after the month in which (i) the contributor died, for a survivor who at the contributor's death had reached 35 years of age or was a survivor with dependent children; (ii) the survivor became a survivor under 65 years of age who is disabled, for any other survivor; or (iii) the survivor reached 65 years of age, for a survivor described in neither (i) nor (ii). In no case is the pension payable for a month earlier than the twelfth month before the month after the month in which the application was received; those closing words govern both paragraphs and are quoted on CPP-72-B. Prose conditions marked debt (Design Plan v2)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_72_A, and_assoc]

end rule_CPP_72_A

namespace rule_CPP_72_B

abbrev CaseFacts := Findings (CppSdpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_72_B.cppSdpCond.any (evalCppSdpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_72_B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "payment of a survivor's pension is approved" = true ∧
    x.premise "subparagraph 44(1)(d)(ii) applies" = true ∧
    x.premise "the pension is not payable for any month earlier than the twelfth month preceding the month following the month in which the application was received" = true ∧
    x.defeats "62" = false ∧
    x.candidate "Subject to s. 62, where payment of a survivor's pension is approved and s. 44(1)(d)(ii) applies, the pension is payable for each month beginning with the month after the month in which the contributor died, but in no case for a month earlier than the twelfth month before the month after the month in which the application was received. Prose conditions marked debt (Design Plan v2)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_72_B, and_assoc]

end rule_CPP_72_B

namespace rule_CPP_73_1

abbrev CaseFacts := Findings (CppSdpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_73_1.cppSdpCond.any (evalCppSdpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_73_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a survivor's pension is payable to the beneficiary" = true ∧
    x.defeats "this Act" = false ∧
    x.candidate "Subject to the Act, a survivor's pension continues to be paid during the lifetime of the beneficiary and ends with the payment for the month in which the beneficiary dies. Section 73(3) is the exception within this block. Prose conditions marked debt (Design Plan v2)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_73_1, and_assoc]

end rule_CPP_73_1

namespace rule_CPP_73_2

abbrev CaseFacts := Findings (CppSdpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_73_2.cppSdpCond.any (evalCppSdpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_73_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the contributor died on or after January 1, 1998 but before subsection 73(2) came into force" = true ∧
    x.premise "a survivor's pension was, immediately before that coming into force, payable to a survivor who had been married to the contributor at the time of the contributor's death" = true ∧
    x.premise "payment of a survivor's pension for the same death is approved to a survivor who was the contributor's common-law partner at the time of the death and was not a person described in subparagraph (a)(ii) of the definition spouse in subsection 2(1) as that definition read at that time" = true ∧
    x.defeats "73(1)" = false ∧
    x.candidate "Where a contributor died on or after 1 January 1998 but before s. 73(2) came into force (31 July 2000), and a survivor's pension was payable immediately before then to a survivor who had been married to the contributor at the death, approving a survivor's pension for the same death to a survivor who was the contributor's common-law partner at the death (and was not a person described in subparagraph (a)(ii) of the s. 2(1) definition of spouse as it then read, a named gap) does not affect the married survivor's right to keep receiving the pension under s. 73(1). Prose conditions marked debt (Design Plan v2)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_73_2, and_assoc]

end rule_CPP_73_2

namespace rule_CPP_73_3

abbrev CaseFacts := Findings (CppSdpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_73_3.cppSdpCond.any (evalCppSdpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_73_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a division of unadjusted pensionable earnings between the survivor and the contributor is approved under paragraph 55.1(1)(b)" = true ∧
    x.premise "at the time of the contributor's death the survivor had not been cohabiting with the contributor in a new conjugal relationship for a continuous period of at least one year" = true ∧
    x.candidate "Despite s. 73(1), a survivor's pension ends with the payment for the month of the effective date of the approval of a division of unadjusted pensionable earnings between the survivor and the contributor under s. 55.1(1)(b) (cpp-adjustments-admin, a named gap), unless at the contributor's death the survivor had been cohabiting with the contributor in a new conjugal relationship for a continuous period of at least one year. Prose conditions marked debt (Design Plan v2)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_73_3, and_assoc]

end rule_CPP_73_3

namespace rule_CPP_74_2_B

abbrev CaseFacts := Findings (CppSdpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_74_2_B.cppSdpCond.any (evalCppSdpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_74_2_B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "payment of an orphan's benefit in respect of a contributor is approved" = true ∧
    x.premise "the starting month is the later of the month following the month in which the contributor died and the month next following the month in which the child was born" = true ∧
    x.premise "the benefit is not payable for any month earlier than the twelfth month preceding the month following the month in which the application was received" = true ∧
    x.defeats "62" = false ∧
    x.candidate "Subject to s. 62, where payment of an orphan's benefit in respect of a contributor is approved, the benefit is payable for each month beginning with the later of (i) the month after the month in which the contributor died and (ii) the month after the month in which the child was born, but in no case earlier than the twelfth month before the month after the month in which the application was received. Paragraph (a), the disabled contributor's child's benefit, is CPP-74-2 in cpp-disability. Prose conditions marked debt (Design Plan v2)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_74_2_B, and_assoc]

end rule_CPP_74_2_B

namespace rule_CPP_74_3

abbrev CaseFacts := Findings (CppSdpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_74_3.cppSdpCond.any (evalCppSdpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_74_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "a disabled contributor's child's benefit or an orphan's benefit has become payable to the person under the Act or under a provincial pension plan in respect of a contributor" = true ∧
    x.premise "the benefit claimed is in respect of another contributor who is not another parent of the person, or would make more than two contributors in respect of whom such a benefit is paid to the person" = true ∧
    x.performed "Once a disabled contributor's child's benefit or an orphan's benefit has become payable to a person under the Act or a provincial pension plan in respect of a contributor, no disabled contributor's child's benefit or orphan's benefit is payable to that person under the Act in respect of any other contributor, except another parent of that person; and in no case is such a benefit paid to that person in respect of more than two contributors. Prose conditions marked debt (Design Plan v2)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_74_3, and_assoc]

end rule_CPP_74_3

namespace rule_CPP_74_3_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_74_3_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 74(3), parent has the reciprocal meaning to that of child (s. 42(1), a named gap): a person is a parent of a child if the child is their child. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_74_3_1, and_assoc]

end rule_CPP_74_3_1

namespace rule_CPP_75_2_A

abbrev CaseFacts := Findings (CppSdpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_75_2_A.cppSdpCond.any (evalCppSdpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_75_2_A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "there is no evidence to the contrary" = true ∧
    x.premise "the child is a disabled contributor's child of the contributor" = true ∧
    x.premise "the contributor does not have less than 20% of the parenting time in respect of the child" = true ∧
    x.candidate "For the purposes of Part II, in the absence of evidence to the contrary, the contributor is presumed to have decision-making responsibility for a disabled contributor's child, unless the contributor has less than 20% of the parenting time for the child. Prose conditions marked debt (Design Plan v2)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_75_2_A, and_assoc]

end rule_CPP_75_2_A

namespace rule_CPP_75_2_B

abbrev CaseFacts := Findings (CppSdpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_75_2_B.cppSdpCond.any (evalCppSdpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_75_2_B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "there is no evidence to the contrary" = true ∧
    x.premise "the contributor has a survivor and the child is an orphan of the contributor" = true ∧
    x.premise "the survivor does not have less than 20% of the parenting time in respect of the orphan" = true ∧
    x.candidate "For the purposes of Part II, in the absence of evidence to the contrary, the survivor of the contributor, if any, is presumed to have decision-making responsibility for an orphan of the contributor, unless the survivor has less than 20% of the parenting time for the orphan. Prose conditions marked debt (Design Plan v2)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_75_2_B, and_assoc]

end rule_CPP_75_2_B

namespace rule_CPP_76_2

abbrev CaseFacts := Findings (CppSdpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_76_2.cppSdpCond.any (evalCppSdpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_76_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "an orphan's benefit is payable" = true ∧
    x.premise "the child ceases to be a dependent child or dies in that month" = true ∧
    x.candidate "An orphan's benefit ceases to be payable with the payment for the month in which the child ceases to be a dependent child (s. 42(1), a named gap) or dies. Prose conditions marked debt (Design Plan v2)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_76_2, and_assoc]

end rule_CPP_76_2

namespace rule_CPP_76_3

abbrev CaseFacts := Findings (CppSdpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_76_3.cppSdpCond.any (evalCppSdpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_76_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a disabled contributor's child's benefit ceases to be payable to the person by reason of the death of the contributor" = true ∧
    x.premise "the person is 18 years of age or older at the time of that death" = true ∧
    x.candidate "Where, because a contributor dies, a disabled contributor's child's benefit ceases to be payable to a person who is 18 years of age or older at the time of the death, that person is deemed to have made an application under s. 60 for an orphan's benefit in the month in which the contributor died. Prose conditions marked debt (Design Plan v2)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathPayment.rule_CPP_76_3, and_assoc]

end rule_CPP_76_3

end CaLaw.Semantics.NextOtherCppSurvivorDeathPayment
