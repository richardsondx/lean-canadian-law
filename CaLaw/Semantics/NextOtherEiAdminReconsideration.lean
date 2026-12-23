import CaLaw.Rules.EiAdminReconsideration
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherEiAdminReconsideration
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_EIA_111

abbrev CaseFacts := Findings (EiReviewCase)

def typedGate (x : CaseFacts) : Bool := evalRuleEiReviewCond CaLaw.Rules.EiAdminReconsideration.rule_EIA_111 x.facts

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminReconsideration.rule_EIA_111 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "New facts are presented or the Commission is satisfied it lacked knowledge of, or was mistaken about, a material fact" = true ∧
    x.invoked "The Commission may rescind or amend its decision on a particular claim for benefits when presented with new facts or when satisfied it decided without knowledge of, or under a mistake about, a material fact." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminReconsideration.rule_EIA_111, and_assoc]

end rule_EIA_111

namespace rule_EIA_112_1

abbrev CaseFacts := Findings (EiReviewCase)

def typedGate (x : CaseFacts) : Bool := evalRuleEiReviewCond CaLaw.Rules.EiAdminReconsideration.rule_EIA_112_1 x.facts

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminReconsideration.rule_EIA_112_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the claimant, person subject to the decision or claimant's employer" = true ∧
    x.premise "Request in the prescribed form and manner within the ordinary time or the additional time the Commission allows" = true ∧
    x.invoked "The claimant, another person subject to the Commission’s decision, or the claimant’s employer may request reconsideration in the prescribed form and manner within 30 days after communication of the decision to them, or within additional time the Commission allows." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminReconsideration.rule_EIA_112_1, and_assoc]

end rule_EIA_112_1

namespace rule_EIA_112_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminReconsideration.rule_EIA_112_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "A request is made under s. 112(1)" = true ∧
    x.performed "The Commission must reconsider its decision when a request is made under subsection (1). (prose conditions marked debt)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminReconsideration.rule_EIA_112_2, and_assoc]

end rule_EIA_112_2

namespace rule_EIA_112_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminReconsideration.rule_EIA_112_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.invoked "The Governor in Council may prescribe circumstances in which the Commission may allow a longer period for a request under subsection (1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminReconsideration.rule_EIA_112_3, and_assoc]

end rule_EIA_112_3

namespace rule_EIA_112_1_WRITE_OFF

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminReconsideration.rule_EIA_112_1_WRITE_OFF x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A Commission decision under those Regulations respects a write-off within s. 112.1" = true ∧
    x.defeats "112(1)" = false ∧
    x.defeats "112(2)" = false ∧
    x.candidate "There is no reconsideration under s. 112 of a Commission decision under the Employment Insurance Regulations respecting write-off of a penalty owing, an amount payable, or interest on either. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminReconsideration.rule_EIA_112_1_WRITE_OFF, and_assoc]

end rule_EIA_112_1_WRITE_OFF

namespace rule_EIA_113

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminReconsideration.rule_EIA_113 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a dissatisfied party" = true ∧
    x.premise "A party is dissatisfied with a Commission decision under s. 112" = true ∧
    x.invoked "A party dissatisfied with a Commission decision under s. 112, including a decision about further time to request reconsideration, may appeal to the Employment Insurance Board of Appeal under s. 43.01 of the Department of Employment and Social Development Act. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminReconsideration.rule_EIA_113, and_assoc]

end rule_EIA_113

namespace rule_EIA_114_1_PAY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminReconsideration.rule_EIA_114_1_PAY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The General Division or Employment Insurance Board of Appeal allows the claim; subject to the exceptions in subsection (2)" = true ∧
    x.candidate "If the General Division of the Social Security Tribunal or the Employment Insurance Board of Appeal allows a benefit claim, benefits are payable in accordance with that decision even while an appeal is pending. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminReconsideration.rule_EIA_114_1_PAY, and_assoc]

end rule_EIA_114_1_PAY

namespace rule_EIA_114_1_PROTECT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminReconsideration.rule_EIA_114_1_PROTECT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Benefits were paid under s. 114 after the applicable decision; subject to the exceptions in subsection (2)" = true ∧
    x.candidate "Benefits paid under this section after the decision of the General Division or Employment Insurance Board of Appeal are treated as duly paid and cannot be recovered from the claimant even if the final outcome is adverse. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminReconsideration.rule_EIA_114_1_PROTECT, and_assoc]

end rule_EIA_114_1_PROTECT

namespace rule_EIA_114_2A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminReconsideration.rule_EIA_114_2A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The destination is the Appeal Division, the appeal is within 21 days after the decision, and the ground is disentitlement under s. 36" = true ∧
    x.defeats "114(1)" = false ∧
    x.candidate "Subsection (1) does not apply if the appeal to the Appeal Division of the Social Security Tribunal was brought within 21 days after the General Division or Employment Insurance Board of Appeal decision and alleges disentitlement under s. 36. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminReconsideration.rule_EIA_114_2A, and_assoc]

end rule_EIA_114_2A

namespace rule_EIA_114_2B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminReconsideration.rule_EIA_114_2B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A case prescribed by the Commission with Governor in Council approval" = true ∧
    x.defeats "114(1)" = false ∧
    x.candidate "Subsection (1) also does not apply in other cases prescribed by the Commission by regulation with the approval of the Governor in Council. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminReconsideration.rule_EIA_114_2B, and_assoc]

end rule_EIA_114_2B

namespace rule_EIA_115

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminReconsideration.rule_EIA_115 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "Approval of the Governor in Council" = true ∧
    x.invoked "With the Governor in Council’s approval, the Commission may make regulations prescribing the procedure for reconsideration under s. 112. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminReconsideration.rule_EIA_115, and_assoc]

end rule_EIA_115

namespace rule_EIA_124_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminReconsideration.rule_EIA_124_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.invoked "The Governor in Council may direct the Commission to investigate and report on matters it deems advisable or necessary." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminReconsideration.rule_EIA_124_1, and_assoc]

end rule_EIA_124_1

namespace rule_EIA_124_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminReconsideration.rule_EIA_124_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "The Commission conducts an investigation under the Employment Insurance Act" = true ∧
    x.invoked "To conduct an investigation under this Act, the Commission has the powers of a commissioner under Part I of the Inquiries Act. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminReconsideration.rule_EIA_124_2, and_assoc]

end rule_EIA_124_2

namespace rule_EIA_124_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminReconsideration.rule_EIA_124_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "The Commission intends to investigate a matter it is authorized to investigate" = true ∧
    x.performed "The Commission gives the public notice it considers sufficient of a proposed authorized investigation and must receive representations submitted by persons or associations that appear to it to have an interest. (prose conditions marked debt)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminReconsideration.rule_EIA_124_3, and_assoc]

end rule_EIA_124_3

namespace rule_EIA_124_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminReconsideration.rule_EIA_124_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "A report is submitted under s. 124; the applicable deadline depends on whether Parliament is sitting" = true ∧
    x.performed "The Minister must table each report in Parliament within 30 days after submission to the Governor in Council, or, if Parliament is not then sitting, on one of the first 30 days either House sits after submission. (prose conditions marked debt)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminReconsideration.rule_EIA_124_4, and_assoc]

end rule_EIA_124_4

namespace rule_EIA_125_1_AUTH

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminReconsideration.rule_EIA_125_1_AUTH x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a member of the RCMP or person acting for the Commission" = true ∧
    x.premise "The information or complaint is under the Act outside Part IV" = true ∧
    x.invoked "A Royal Canadian Mounted Police member or a person acting for the Commission may lay an information or make a complaint under the Act outside Part IV. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminReconsideration.rule_EIA_125_1_AUTH, and_assoc]

end rule_EIA_125_1_AUTH

namespace rule_EIA_125_1_DEEM

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminReconsideration.rule_EIA_125_1_DEEM x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The information or complaint appears to be under the Act outside Part IV" = true ∧
    x.defeats "authority challenge by the Commission or a person acting for it or the Crown" = false ∧
    x.candidate "An information or complaint apparently under the Act outside Part IV is deemed to have been laid or made by a person acting for the Commission. Authority may be challenged only by the Commission or a person acting for it or for the Crown. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminReconsideration.rule_EIA_125_1_DEEM, and_assoc]

end rule_EIA_125_1_DEEM

namespace rule_EIA_125_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminReconsideration.rule_EIA_125_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The prosecution concerns an offence under the Act outside Part IV" = true ∧
    x.candidate "A non-Part-IV information or complaint may be for multiple offences. The number of offences alone does not make such an information, complaint, warrant, conviction or proceeding objectionable or insufficient. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminReconsideration.rule_EIA_125_2, and_assoc]

end rule_EIA_125_2

namespace rule_EIA_125_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminReconsideration.rule_EIA_125_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a provincial court judge as defined in Criminal Code s. 2" = true ∧
    x.premise "A non-Part-IV offence and one of the accused’s listed connections to the judge’s territorial jurisdiction" = true ∧
    x.invoked "A provincial court judge may hear, try or determine a non-Part-IV information or complaint when the accused is resident, carrying on business, found, apprehended or in custody within the judge’s territorial jurisdiction even if the matter arose elsewhere. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminReconsideration.rule_EIA_125_3, and_assoc]

end rule_EIA_125_3

namespace rule_EIA_125_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminReconsideration.rule_EIA_125_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "An offence under the Act outside Part IV and a commencement within five years of the Commission’s awareness" = true ∧
    x.candidate "A prosecution for an offence outside Part IV may be commenced within five years after the Commission became aware of its subject matter. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminReconsideration.rule_EIA_125_4, and_assoc]

end rule_EIA_125_4

namespace rule_EIA_125_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminReconsideration.rule_EIA_125_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The document appears to be issued by the Commission and certifies the date of awareness" = true ∧
    x.candidate "A document apparently issued by the Commission certifying the date it became aware of the subject matter is admissible and conclusive proof of that date without proof of the signature or official character of the person appearing to have signed, or any other proof. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminReconsideration.rule_EIA_125_5, and_assoc]

end rule_EIA_125_5

namespace rule_EIA_125_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminReconsideration.rule_EIA_125_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "Personal service is provided for and the affidavit makes all statements required by paragraphs (a) to (c)" = true ∧
    x.candidate "When personal service is provided for by the Act outside Part IV or the regulations, an affidavit by a Commission representative is evidence of service and the request, notice or demand if it establishes custody of the appropriate records, knowledge of the facts, personal service on the addressee on a named day and an attached true copy. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminReconsideration.rule_EIA_125_6, and_assoc]

end rule_EIA_125_6

namespace rule_EIA_125_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminReconsideration.rule_EIA_125_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The Act outside Part IV or the regulations require the document, and the affidavit satisfies both paragraphs" = true ∧
    x.candidate "An affidavit by a Commission representative responsible for the appropriate records is evidence of noncompliance if it states that a careful examination and search found no required return, statement, answer or certificate filed or made by the person obliged to do so. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminReconsideration.rule_EIA_125_7, and_assoc]

end rule_EIA_125_7

namespace rule_EIA_125_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminReconsideration.rule_EIA_125_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The Act outside Part IV or the regulations require the document, and the affidavit satisfies both paragraphs" = true ∧
    x.candidate "An affidavit by a Commission representative responsible for the appropriate records stating that careful examination found the required document filed or made on a particular day is evidence that it was filed or made on that day and not earlier. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminReconsideration.rule_EIA_125_8, and_assoc]

end rule_EIA_125_8

namespace rule_EIA_125_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminReconsideration.rule_EIA_125_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The affidavit by a Commission representative meets paragraphs (a) and (b)" = true ∧
    x.candidate "An affidavit by a Commission representative responsible for the records identifying an annexed document or true copy made by or for an employer, the Commission or its representative is admissible evidence of nature and contents with the probative force of an original proved ordinarily. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminReconsideration.rule_EIA_125_9, and_assoc]

end rule_EIA_125_9

namespace rule_EIA_125_10

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminReconsideration.rule_EIA_125_10 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "An affidavit under s. 125 appears to be from a Commission representative" = true ∧
    x.candidate "If an affidavit offered under s. 125 appears to be from a person acting for the Commission, proof of the affiant’s signature and authority and of the signature or official character of the person before whom it was sworn is unnecessary. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminReconsideration.rule_EIA_125_10, and_assoc]

end rule_EIA_125_10

namespace rule_EIA_125_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminReconsideration.rule_EIA_125_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "An order is made under the Act outside Part IV" = true ∧
    x.performed "Take judicial notice of orders made under the Act outside Part IV without special pleading or proof. (prose conditions marked debt)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminReconsideration.rule_EIA_125_11, and_assoc]

end rule_EIA_125_11

namespace rule_EIA_125_12

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminReconsideration.rule_EIA_125_12 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The document appears to be within the statutory class and is not challenged by an authorized person" = true ∧
    x.candidate "A document apparently executed in the specified administration or enforcement outside Part IV over the written name of the Commission or its representative is deemed signed, made and issued by them unless challenged by the Commission or a person acting for it or for the Crown. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminReconsideration.rule_EIA_125_12, and_assoc]

end rule_EIA_125_12

namespace rule_EIA_125_13

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminReconsideration.rule_EIA_125_13 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Apparent Commission authorization and no challenge by an authorized person" = true ∧
    x.candidate "A form apparently authorized by the Commission is deemed authorized under the Act outside Part IV unless challenged by the Commission or someone acting for it or for the Crown. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminReconsideration.rule_EIA_125_13, and_assoc]

end rule_EIA_125_13

namespace rule_EIA_125_14

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminReconsideration.rule_EIA_125_14 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "A non-Part-IV prosecution, a document required outside Part IV or by regulations, the stated appearance of acts by or for the accused, and no contrary evidence" = true ∧
    x.defeats "contrary evidence" = false ∧
    x.candidate "In a non-Part-IV prosecution, production of an apparently filed, delivered, made or signed required return, certificate, statement or answer is proof of that act by or for the accused absent contrary evidence. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminReconsideration.rule_EIA_125_14, and_assoc]

end rule_EIA_125_14

namespace rule_EIA_125_16

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminReconsideration.rule_EIA_125_16 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "A prosecution for an offence under this Act and an affidavit meeting paragraphs (a) and (b)" = true ∧
    x.candidate "In a prosecution for an offence under this Act, an affidavit of a person acting for the Commission is evidence of the statements it contains if it attests that the person has charge of the appropriate records and that examination of those records shows that the Receiver General did not receive the required amount. The English text identifies fines, penalties, interest and repayment of overpaid benefits. The French instead refers to a required remittance au titre des cotisations (for contributions) and does not list the English categories. This difference in the scope of the evidentiary rule remains unresolved. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminReconsideration.rule_EIA_125_16, and_assoc]

end rule_EIA_125_16

namespace rule_EIA_125_17

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminReconsideration.rule_EIA_125_17 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an officer, director or agent of the corporation" = true ∧
    x.premise "The corporation commits a non-Part-IV offence and the officer, director or agent engages in any listed form of participation" = true ∧
    x.incident "If a corporation commits an offence outside Part IV, an officer, director or agent who directed, authorized, assented to, acquiesced in or participated in it is a party and guilty. On conviction they face the prescribed punishment whether or not the corporation was prosecuted or convicted. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminReconsideration.rule_EIA_125_17, and_assoc]

end rule_EIA_125_17

end CaLaw.Semantics.NextOtherEiAdminReconsideration
