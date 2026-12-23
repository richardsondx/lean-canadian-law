import CaLaw.Rules.EiFishingProvincialPlans
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherEiFishingProvincialPlans
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_EIA_153_1

abbrev CaseFacts := Findings (List EiFishingFact)

def typedGate (x : CaseFacts) : Bool := evalRuleEiFishingCond CaLaw.Rules.EiFishingProvincialPlans.rule_EIA_153_1 x.facts

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiFishingProvincialPlans.rule_EIA_153_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "The regulations are approved by the Governor in Council" = true ∧
    x.invoked "Fishing scheme regulation power: notwithstanding anything in this Act, the Commission may, with the approval of the Governor in Council, make the regulations it deems necessary for establishing and operating an employment insurance scheme for self-employed persons engaged in fishing, including regulations (a) including as a self-employed person engaged in fishing any person engaged in an activity or occupation related to or incidental to fishing, and (b) including as an employer of such a person any person with whom the person enters into a contractual or other commercial relationship in respect of the fishing occupation (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiFishingProvincialPlans.rule_EIA_153_1, and_assoc]

end rule_EIA_153_1

namespace rule_EIA_153_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiFishingProvincialPlans.rule_EIA_153_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Scheme may differ: the scheme the regulations establish may, on any matter, be different from the provisions of this Act that relate to that matter." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiFishingProvincialPlans.rule_EIA_153_2, and_assoc]

end rule_EIA_153_2

namespace rule_EIA_153_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiFishingProvincialPlans.rule_EIA_153_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Tabling: the Minister shall table the fishing regulations in the House of Commons within three sitting days after the day on which they are made." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiFishingProvincialPlans.rule_EIA_153_3, and_assoc]

end rule_EIA_153_3

namespace rule_EIA_153_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiFishingProvincialPlans.rule_EIA_153_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Coming into force and repeal motion: the regulations come into force on the 10th sitting day after the day they are tabled, or on any later day the regulations specify, unless a motion to repeal them, signed by not fewer than 30 members of the House of Commons, is filed with the Speaker before the 10th sitting day." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiFishingProvincialPlans.rule_EIA_153_4, and_assoc]

end rule_EIA_153_4

namespace rule_EIA_153_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiFishingProvincialPlans.rule_EIA_153_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the House of Commons" = true ∧
    x.performed "Consideration of a repeal motion: a motion filed in accordance with subsection (4) shall be taken up and considered by the House of Commons within five sitting days after the day on which it is filed." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiFishingProvincialPlans.rule_EIA_153_5, and_assoc]

end rule_EIA_153_5

namespace rule_EIA_153_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiFishingProvincialPlans.rule_EIA_153_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the House of Commons" = true ∧
    x.performed "The House of Commons must take up the repeal motion after the ordinary hour of daily adjournment for a period of no more than four hours." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiFishingProvincialPlans.rule_EIA_153_6, and_assoc]

end rule_EIA_153_6

namespace rule_EIA_153_6_SPEAKER

abbrev CaseFacts := Findings (List EiFishingFact)

def typedGate (x : CaseFacts) : Bool := evalRuleEiFishingCond CaLaw.Rules.EiFishingProvincialPlans.rule_EIA_153_6_SPEAKER x.facts

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiFishingProvincialPlans.rule_EIA_153_6_SPEAKER x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Speaker of the House of Commons" = true ∧
    x.premise "The debate on the repeal motion has ended" = true ∧
    x.performed "At the end of the debate on the repeal motion, the Speaker must put every question necessary to dispose of the motion without delay or further debate or amendment (prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiFishingProvincialPlans.rule_EIA_153_6_SPEAKER, and_assoc]

end rule_EIA_153_6_SPEAKER

namespace rule_EIA_153_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiFishingProvincialPlans.rule_EIA_153_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Adoption or defeat: if the motion is adopted, the regulations are repealed; if the motion is defeated, the regulations come into force on the day after the defeat or on any later day the regulations specify." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiFishingProvincialPlans.rule_EIA_153_7, and_assoc]

end rule_EIA_153_7

namespace rule_EIA_153_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiFishingProvincialPlans.rule_EIA_153_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Prorogation or dissolution: the regulations are repealed if Parliament is prorogued or dissolved before the motion is disposed of or, if no motion has been filed, before the end of the period mentioned in subsection (4). The French text states the two deadlines without expressly limiting the second to cases where no motion has been filed. The English qualifier makes explicit which deadline applies when a motion is pending." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiFishingProvincialPlans.rule_EIA_153_8, and_assoc]

end rule_EIA_153_8

namespace rule_EIA_153_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiFishingProvincialPlans.rule_EIA_153_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“sitting day”, for this section, means a day on which the House of Commons is sitting." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiFishingProvincialPlans.rule_EIA_153_9, and_assoc]

end rule_EIA_153_9

namespace rule_EIA_153_2_1

abbrev CaseFacts := Findings (List EiFishingFact)

def typedGate (x : CaseFacts) : Bool := evalRuleEiFishingCond CaLaw.Rules.EiFishingProvincialPlans.rule_EIA_153_2_1 x.facts

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiFishingProvincialPlans.rule_EIA_153_2_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "The Government of Canada has entered into an agreement with a province in respect of a provincial law" = true ∧
    x.premise "The provincial law has the effect of reducing or eliminating special benefits, or benefits under Part VII.1, payable as described in subsection 69(2)" = true ∧
    x.premise "The regulations are approved by the Governor in Council" = true ∧
    x.invoked "Provincial plan regulation power: despite any other provision of this Act, if the Government of Canada has entered into an agreement with a province in respect of a provincial law that has the effect of reducing or eliminating special benefits, or benefits under Part VII.1, payable as described in subsection 69(2), the Commission may, with the approval of the Governor in Council, make the regulations it considers necessary to implement the agreement and take the provincial law's application or effect into account, including regulations (a) respecting the manner in which and the extent to which any provision of this Act or the regulations applies, and (b) adapting any such provision. Subsection 69(2) sits in Part III and is a named gap; the Part VII.1 benefits are encoded in the ei-self-employed-benefits block (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiFishingProvincialPlans.rule_EIA_153_2_1, and_assoc]

end rule_EIA_153_2_1

namespace rule_EIA_153_2_2

abbrev CaseFacts := Findings (List EiFishingFact)

def typedGate (x : CaseFacts) : Bool := evalRuleEiFishingCond CaLaw.Rules.EiFishingProvincialPlans.rule_EIA_153_2_2 x.facts

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiFishingProvincialPlans.rule_EIA_153_2_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "The regulations are made under subsection 153.2(1)" = true ∧
    x.invoked "Content of provincial plan regulations: the regulations may provide for (a) financial adjustments and the crediting or charging of their amounts to the Employment Insurance Operating Account, including refunds of overpayments of employees' premiums and Part VII.1 premiums, adjustment payments between the province and the Government of Canada on premiums, and provincial reimbursement of benefits Canada paid under an administrative agreement; (b) the exchange of information obtained under the provincial law or this Act; and (c) the administration of benefits payable under this Act to persons employed or residing in the province, or who claimed under the provincial law, or to self-employed persons within the meaning of subsection 152.01(1) who work or reside in the province or claimed under the provincial law. For those persons, the regulations may increase or decrease the amount of benefits payable and the number of weeks for which benefits may be paid to or in respect of them. The incorporated definition is EIA-152.01-SEP in ei-self-employed-benefits. The English text lists the populations in parallel. The French includes self-employed persons in a single clause. Both require the applicable work, residence or claim connection to the province (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiFishingProvincialPlans.rule_EIA_153_2_2, and_assoc]

end rule_EIA_153_2_2

end CaLaw.Semantics.NextOtherEiFishingProvincialPlans
