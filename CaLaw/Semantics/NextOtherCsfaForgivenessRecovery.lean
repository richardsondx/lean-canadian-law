import CaLaw.Rules.CsfaForgivenessRecovery
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherCsfaForgivenessRecovery
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_CSFA_2_MINISTER

abbrev CaseFacts := Findings (StudentLoanCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_MINISTER.csfaCond.any (evalCsfaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_MINISTER x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the person is a member of the Queen’s Privy Council for Canada" = true ∧
    x.premise "the Governor in Council has designated that member as the Minister for the purposes of this Act" = true ∧
    x.candidate "“Minister” means the member of the Queen’s Privy Council for Canada designated by the Governor in Council as the Minister for the purposes of this Act." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_MINISTER, and_assoc]

end rule_CSFA_2_MINISTER

namespace rule_CSFA_2_LENDER

abbrev CaseFacts := Findings (StudentLoanCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_LENDER.csfaCond.any (evalCsfaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_LENDER x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the person is a financial institution within the meaning of the Bank Act, or another corporation" = true ∧
    x.premise "the person is a party to an agreement with the Minister entered into under section 5" = true ∧
    x.candidate "“Lender” means a financial institution within the meaning of the Bank Act, or another corporation, that is a party to an agreement with the Minister entered into under section 5. Section 5 and the Bank Act's definition of a financial institution are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_LENDER, and_assoc]

end rule_CSFA_2_LENDER

namespace rule_CSFA_2_PRESCRIBED

abbrev CaseFacts := Findings (StudentLoanCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_PRESCRIBED.csfaCond.any (evalCsfaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_PRESCRIBED x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "for a form, or the information to be given on a form: prescribed by the Minister" = true ∧
    x.premise "in any other case: prescribed by the regulations" = true ∧
    x.candidate "“Prescribed” means, for a form or the information to be given on a form, prescribed by the Minister, and in any other case prescribed by the regulations. The prescribing regulations (the prescribed conditions and day of s. 9.2) are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_PRESCRIBED, and_assoc]

end rule_CSFA_2_PRESCRIBED

namespace rule_CSFA_2_QUALIFYING_STUDENT

abbrev CaseFacts := Findings (StudentLoanCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_QUALIFYING_STUDENT.csfaCond.any (evalCsfaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_QUALIFYING_STUDENT x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) the person is a Canadian citizen, a person registered as an Indian under the Indian Act, a permanent resident as defined in subsection 2(1) of the Immigration and Refugee Protection Act, or a protected person within the meaning of subsection 95(2) of that Act" = true ∧
    x.premise "(b) the person is qualified for enrolment or is enrolled at a designated educational institution as a full-time student or part-time student for a period of studies at a post-secondary school level" = true ∧
    x.premise "(c) the person intends to attend a designated educational institution as a full-time student or part-time student for a period of studies described in paragraph (b), if it is financially possible for that person to do so" = true ∧
    x.candidate "A “qualifying student” is a person who meets all three of paragraphs (a) to (c): a status test (citizen, registered Indian, permanent resident or protected person), an enrolment test (qualified for enrolment or enrolled at a designated educational institution as a full-time or part-time student for a period of studies at a post-secondary school level), and an intention test (intends to attend such an institution for such a period of studies if it is financially possible). The Indian Act and the Immigration and Refugee Protection Act definitions the status test points to are not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_QUALIFYING_STUDENT, and_assoc]

end rule_CSFA_2_QUALIFYING_STUDENT

namespace rule_CSFA_2_DESIGNATED_EDUCATIONAL_INSTITUTION

abbrev CaseFacts := Findings (StudentLoanCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_DESIGNATED_EDUCATIONAL_INSTITUTION.csfaCond.any (evalCsfaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_DESIGNATED_EDUCATIONAL_INSTITUTION x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the institution of learning is designated pursuant to subsection 3(1), or" = true ∧
    x.premise "it is a specified educational institution within the meaning of the Canada Student Loans Act" = true ∧
    x.candidate "A “designated educational institution” is an institution of learning designated under subsection 3(1), and includes a specified educational institution within the meaning of the Canada Student Loans Act. Subsection 3(1) and the Canada Student Loans Act definition are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_DESIGNATED_EDUCATIONAL_INSTITUTION, and_assoc]

end rule_CSFA_2_DESIGNATED_EDUCATIONAL_INSTITUTION

namespace rule_CSFA_2_BORROWER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_BORROWER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, “borrower” has the meaning assigned by the regulations made under this Act (s. 2(2)). A definition by cross-reference: the regulatory definition itself is not encoded in this block, and this rule records only the Act's assignment of the meaning. Used in ss. 9.2(1), 10, 10.1, 11, 11.1, 16.01 and 16.02." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_BORROWER, and_assoc]

end rule_CSFA_2_BORROWER

namespace rule_CSFA_2_STUDENT_LOAN

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_STUDENT_LOAN x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, “student loan” has the meaning assigned by the regulations made under this Act (s. 2(2)). A definition by cross-reference: the regulatory definition itself is not encoded in this block, and this rule records only the Act's assignment of the meaning. Used in ss. 9.2(1) and (3), 10, 11 and 16.01." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_STUDENT_LOAN, and_assoc]

end rule_CSFA_2_STUDENT_LOAN

namespace rule_CSFA_2_FINANCIAL_ASSISTANCE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_FINANCIAL_ASSISTANCE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, “financial assistance” has the meaning assigned by the regulations made under this Act (s. 2(2)). A definition by cross-reference: the regulatory definition itself is not encoded in this block, and this rule records only the Act's assignment of the meaning. Used in s. 16.03." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_FINANCIAL_ASSISTANCE, and_assoc]

end rule_CSFA_2_FINANCIAL_ASSISTANCE

namespace rule_CSFA_2_SEVERE_PERMANENT_DISABILITY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_SEVERE_PERMANENT_DISABILITY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, “severe permanent disability” has the meaning assigned by the regulations made under this Act (s. 2(2)). A definition by cross-reference: the regulatory definition itself is not encoded in this block, and this rule records only the Act's assignment of the meaning. Used in ss. 11 and 11.1." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_SEVERE_PERMANENT_DISABILITY, and_assoc]

end rule_CSFA_2_SEVERE_PERMANENT_DISABILITY

namespace rule_CSFA_2_UNDERSERVED_COMMUNITY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_UNDERSERVED_COMMUNITY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, “underserved rural or remote community” has the meaning assigned by the regulations made under this Act (s. 2(2)). A definition by cross-reference: the regulatory definition itself is not encoded in this block, and this rule records only the Act's assignment of the meaning. Used in s. 9.2(1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_UNDERSERVED_COMMUNITY, and_assoc]

end rule_CSFA_2_UNDERSERVED_COMMUNITY

namespace rule_CSFA_2_FAMILY_PHYSICIAN

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_FAMILY_PHYSICIAN x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, “family physician” has the meaning assigned by the regulations made under this Act (s. 2(2)). A definition by cross-reference: the regulatory definition itself is not encoded in this block, and this rule records only the Act's assignment of the meaning. Used in s. 9.2(1)(a)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_FAMILY_PHYSICIAN, and_assoc]

end rule_CSFA_2_FAMILY_PHYSICIAN

namespace rule_CSFA_2_NURSE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_NURSE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, “nurse” has the meaning assigned by the regulations made under this Act (s. 2(2)). A definition by cross-reference: the regulatory definition itself is not encoded in this block, and this rule records only the Act's assignment of the meaning. Used in s. 9.2(1)(b)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_NURSE, and_assoc]

end rule_CSFA_2_NURSE

namespace rule_CSFA_2_NURSE_PRACTITIONER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_NURSE_PRACTITIONER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, “nurse practitioner” has the meaning assigned by the regulations made under this Act (s. 2(2)). A definition by cross-reference: the regulatory definition itself is not encoded in this block, and this rule records only the Act's assignment of the meaning. Used in s. 9.2(1)(c)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_NURSE_PRACTITIONER, and_assoc]

end rule_CSFA_2_NURSE_PRACTITIONER

namespace rule_CSFA_2_EARLY_CHILDHOOD_EDUCATOR

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_EARLY_CHILDHOOD_EDUCATOR x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, “early childhood educator” has the meaning assigned by the regulations made under this Act (s. 2(2)). A definition by cross-reference: the regulatory definition itself is not encoded in this block, and this rule records only the Act's assignment of the meaning. Used in s. 9.2(1)(d)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_EARLY_CHILDHOOD_EDUCATOR, and_assoc]

end rule_CSFA_2_EARLY_CHILDHOOD_EDUCATOR

namespace rule_CSFA_2_DENTIST

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_DENTIST x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, “dentist” has the meaning assigned by the regulations made under this Act (s. 2(2)). A definition by cross-reference: the regulatory definition itself is not encoded in this block, and this rule records only the Act's assignment of the meaning. Used in s. 9.2(1)(e)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_DENTIST, and_assoc]

end rule_CSFA_2_DENTIST

namespace rule_CSFA_2_DENTAL_HYGIENIST

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_DENTAL_HYGIENIST x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, “dental hygienist” has the meaning assigned by the regulations made under this Act (s. 2(2)). A definition by cross-reference: the regulatory definition itself is not encoded in this block, and this rule records only the Act's assignment of the meaning. Used in s. 9.2(1)(f)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_DENTAL_HYGIENIST, and_assoc]

end rule_CSFA_2_DENTAL_HYGIENIST

namespace rule_CSFA_2_PHARMACIST

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_PHARMACIST x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, “pharmacist” has the meaning assigned by the regulations made under this Act (s. 2(2)). A definition by cross-reference: the regulatory definition itself is not encoded in this block, and this rule records only the Act's assignment of the meaning. Used in s. 9.2(1)(g)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_PHARMACIST, and_assoc]

end rule_CSFA_2_PHARMACIST

namespace rule_CSFA_2_MIDWIFE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_MIDWIFE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, “midwife” has the meaning assigned by the regulations made under this Act (s. 2(2)). A definition by cross-reference: the regulatory definition itself is not encoded in this block, and this rule records only the Act's assignment of the meaning. Used in s. 9.2(1)(h)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_MIDWIFE, and_assoc]

end rule_CSFA_2_MIDWIFE

namespace rule_CSFA_2_TEACHER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_TEACHER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, “teacher” has the meaning assigned by the regulations made under this Act (s. 2(2)). A definition by cross-reference: the regulatory definition itself is not encoded in this block, and this rule records only the Act's assignment of the meaning. Used in s. 9.2(1)(i)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_TEACHER, and_assoc]

end rule_CSFA_2_TEACHER

namespace rule_CSFA_2_SOCIAL_WORKER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_SOCIAL_WORKER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, “social worker” has the meaning assigned by the regulations made under this Act (s. 2(2)). A definition by cross-reference: the regulatory definition itself is not encoded in this block, and this rule records only the Act's assignment of the meaning. Used in s. 9.2(1)(j)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_SOCIAL_WORKER, and_assoc]

end rule_CSFA_2_SOCIAL_WORKER

namespace rule_CSFA_2_PSYCHOLOGIST

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_PSYCHOLOGIST x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, “psychologist” has the meaning assigned by the regulations made under this Act (s. 2(2)). A definition by cross-reference: the regulatory definition itself is not encoded in this block, and this rule records only the Act's assignment of the meaning. Used in s. 9.2(1)(k)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_PSYCHOLOGIST, and_assoc]

end rule_CSFA_2_PSYCHOLOGIST

namespace rule_CSFA_2_PERSONAL_SUPPORT_WORKER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_PERSONAL_SUPPORT_WORKER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, “personal support worker” has the meaning assigned by the regulations made under this Act (s. 2(2)). A definition by cross-reference: the regulatory definition itself is not encoded in this block, and this rule records only the Act's assignment of the meaning. Used in s. 9.2(1)(l)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_PERSONAL_SUPPORT_WORKER, and_assoc]

end rule_CSFA_2_PERSONAL_SUPPORT_WORKER

namespace rule_CSFA_2_PHYSIOTHERAPIST

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_PHYSIOTHERAPIST x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, “physiotherapist” has the meaning assigned by the regulations made under this Act (s. 2(2)). A definition by cross-reference: the regulatory definition itself is not encoded in this block, and this rule records only the Act's assignment of the meaning. Used in s. 9.2(1)(m)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_PHYSIOTHERAPIST, and_assoc]

end rule_CSFA_2_PHYSIOTHERAPIST

namespace rule_CSFA_2_FULL_TIME_STUDENT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_FULL_TIME_STUDENT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, “full-time student” has the meaning assigned by the regulations made under this Act (s. 2(2)). A definition by cross-reference: the regulatory definition itself is not encoded in this block, and this rule records only the Act's assignment of the meaning. Used in the definition of qualifying student." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_FULL_TIME_STUDENT, and_assoc]

end rule_CSFA_2_FULL_TIME_STUDENT

namespace rule_CSFA_2_PART_TIME_STUDENT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_PART_TIME_STUDENT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, “part-time student” has the meaning assigned by the regulations made under this Act (s. 2(2)). A definition by cross-reference: the regulatory definition itself is not encoded in this block, and this rule records only the Act's assignment of the meaning. Used in the definition of qualifying student." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_PART_TIME_STUDENT, and_assoc]

end rule_CSFA_2_PART_TIME_STUDENT

namespace rule_CSFA_2_PERIOD_OF_STUDIES

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_PERIOD_OF_STUDIES x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, “period of studies” has the meaning assigned by the regulations made under this Act (s. 2(2)). A definition by cross-reference: the regulatory definition itself is not encoded in this block, and this rule records only the Act's assignment of the meaning. Used in the definition of qualifying student." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_PERIOD_OF_STUDIES, and_assoc]

end rule_CSFA_2_PERIOD_OF_STUDIES

namespace rule_CSFA_2_POST_SECONDARY_SCHOOL_LEVEL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_POST_SECONDARY_SCHOOL_LEVEL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, “post-secondary school level” has the meaning assigned by the regulations made under this Act (s. 2(2)). A definition by cross-reference: the regulatory definition itself is not encoded in this block, and this rule records only the Act's assignment of the meaning. Used in the definition of qualifying student." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_2_POST_SECONDARY_SCHOOL_LEVEL, and_assoc]

end rule_CSFA_2_POST_SECONDARY_SCHOOL_LEVEL

namespace rule_CSFA_9_d2_1

abbrev CaseFacts := Findings (StudentLoanCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_9_d2_1.csfaCond.any (evalCsfaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_9_d2_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the amount forgiven is in respect of a student loan" = true ∧
    x.premise "the borrower meets the prescribed conditions" = true ∧
    x.premise "the borrower begins to work in an underserved rural or remote community" = true ∧
    x.premise "the work is as a family physician, nurse, nurse practitioner, early childhood educator, dentist, dental hygienist, pharmacist, midwife, teacher, social worker, psychologist, personal support worker or physiotherapist (paragraphs (a) to (m))" = true ∧
    x.invoked "The Minister may forgive an amount in respect of a student loan to a borrower who meets the prescribed conditions and begins to work in an underserved rural or remote community in one of the thirteen occupations listed in paragraphs (a) to (m). The prescribed conditions are set by the Regulations and are not encoded; the provision does not fix the amount that may be forgiven, and no amount is encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_9_d2_1, and_assoc]

end rule_CSFA_9_d2_1

namespace rule_CSFA_9_d2_2

abbrev CaseFacts := Findings (StudentLoanCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_9_d2_2.csfaCond.any (evalCsfaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_9_d2_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the forgiveness is one granted under subsection 9.2(1)" = true ∧
    x.premise "the effective day is the prescribed day" = true ∧
    x.candidate "A forgiveness granted under subsection 9.2(1) takes effect on the prescribed day. Carried as an application gate on subsection 9.2(1): the provision fixes when the forgiveness takes effect. The prescribed day is set by the Regulations and is not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_9_d2_2, and_assoc]

end rule_CSFA_9_d2_2

namespace rule_CSFA_9_d2_3

abbrev CaseFacts := Findings (StudentLoanCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_9_d2_3.csfaCond.any (evalCsfaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_9_d2_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the agreement is for the purposes of subsection 9.2(1)" = true ∧
    x.premise "the counterparty is a lender" = true ∧
    x.premise "the agreement is for the purchase of a student loan made by that lender" = true ∧
    x.invoked "For the purposes of a forgiveness under subsection 9.2(1), the Minister may enter into an agreement with a lender to purchase a student loan that the lender made." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_9_d2_3, and_assoc]

end rule_CSFA_9_d2_3

namespace rule_CSFA_10_1A

abbrev CaseFacts := Findings (StudentLoanCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_10_1A.csfaCond.any (evalCsfaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_10_1A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a borrower of a student loan prescribed by regulations made under paragraph 15(1)(j)" = true ∧
    x.premise "the loan is a student loan prescribed by regulations made under paragraph 15(1)(j)" = true ∧
    x.premise "the borrower dies" = true ∧
    x.candidate "All of a borrower's obligations in respect of a student loan prescribed by regulations made under paragraph 15(1)(j) terminate if the borrower dies. The regulations that prescribe the loans are not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_10_1A, and_assoc]

end rule_CSFA_10_1A

namespace rule_CSFA_10_1B

abbrev CaseFacts := Findings (StudentLoanCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_10_1B.csfaCond.any (evalCsfaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_10_1B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the borrower's obligations have terminated on death under subsection 10(1)" = true ∧
    x.premise "the payment is of the amounts referred to in subparagraph 5(a)(iii)" = true ∧
    x.performed "When a borrower's obligations terminate on death under subsection 10(1), the Minister must pay the lender the amounts referred to in subparagraph 5(a)(iii). Subparagraph 5(a)(iii), which fixes those amounts, is outside this block and not encoded." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_10_1B, and_assoc]

end rule_CSFA_10_1B

namespace rule_CSFA_10_2

abbrev CaseFacts := Findings (StudentLoanCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_10_2.csfaCond.any (evalCsfaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_10_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a borrower who died before subsection 10(2) came into force" = true ∧
    x.premise "the borrower died before subsection 10(2) came into force" = true ∧
    x.premise "the loan is such a student loan as subsection 10(1) describes" = true ∧
    x.premise "termination takes effect on the day subsection 10(2) comes into force" = true ∧
    x.candidate "If a borrower died before subsection 10(2) came into force, all of that borrower's obligations in respect of such a student loan (one prescribed by regulations made under paragraph 15(1)(j)) terminate on the day subsection 10(2) came into force, not on the day of death. The coming-into-force day is not stated in the provision's text and is not encoded, nor are paragraph 15(1)(j) and the regulations made under it." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_10_2, and_assoc]

end rule_CSFA_10_2

namespace rule_CSFA_10_d1_1

abbrev CaseFacts := Findings (StudentLoanCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_10_d1_1.csfaCond.any (evalCsfaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_10_d1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a borrower of a loan made under an agreement entered into under section 6.1" = true ∧
    x.premise "the loan was made under an agreement entered into under section 6.1" = true ∧
    x.premise "the borrower dies" = true ∧
    x.candidate "All of a borrower's obligations in respect of a loan made under an agreement entered into under section 6.1 terminate if the borrower dies. Section 6.1 is outside this block and not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_10_d1_1, and_assoc]

end rule_CSFA_10_d1_1

namespace rule_CSFA_10_d1_2

abbrev CaseFacts := Findings (StudentLoanCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_10_d1_2.csfaCond.any (evalCsfaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_10_d1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a borrower who died before section 10.1 came into force" = true ∧
    x.premise "the borrower died before section 10.1 came into force" = true ∧
    x.premise "the loan is such a loan as subsection 10.1(1) describes" = true ∧
    x.premise "termination takes effect on the day section 10.1 comes into force" = true ∧
    x.candidate "If a borrower died before section 10.1 came into force, all of that borrower's obligations in respect of such a loan (one made under a section 6.1 agreement) terminate on the day section 10.1 came into force. The coming-into-force day is not stated in the provision's text and is not encoded, nor is section 6.1." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_10_d1_2, and_assoc]

end rule_CSFA_10_d1_2

namespace rule_CSFA_11_A

abbrev CaseFacts := Findings (StudentLoanCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_11_A.csfaCond.any (evalCsfaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_11_A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a borrower of a student loan prescribed by regulations made under paragraph 15(1)(j)" = true ∧
    x.premise "the loan is a student loan prescribed by regulations made under paragraph 15(1)(j)" = true ∧
    x.premise "the Minister is satisfied, on the basis of information specified by the Minister and provided by or on behalf of the borrower, that the borrower, by reason of the borrower's severe permanent disability, is unable to repay the student loan and will never be able to repay it" = true ∧
    x.candidate "All of the lender's rights against a borrower in respect of a student loan prescribed by regulations made under paragraph 15(1)(j) terminate if the Minister is satisfied, on information the Minister specifies and the borrower or someone on the borrower's behalf provides, that because of a severe permanent disability the borrower is unable to repay the loan and will never be able to repay it. The section terminates the lender's rights against the borrower; it does not itself state that the borrower's other obligations terminate. Paragraph 15(1)(j) and the regulations made under it are outside this block and not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_11_A, and_assoc]

end rule_CSFA_11_A

namespace rule_CSFA_11_B

abbrev CaseFacts := Findings (StudentLoanCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_11_B.csfaCond.any (evalCsfaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_11_B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the lender's rights against the borrower have terminated under section 11" = true ∧
    x.premise "the payment is of the amounts referred to in subparagraph 5(a)(iii)" = true ∧
    x.performed "When the lender's rights against a borrower terminate under section 11, the Minister must pay the lender the amounts referred to in subparagraph 5(a)(iii). Subparagraph 5(a)(iii), which fixes those amounts, is outside this block and not encoded." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_11_B, and_assoc]

end rule_CSFA_11_B

namespace rule_CSFA_11_d1

abbrev CaseFacts := Findings (StudentLoanCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_11_d1.csfaCond.any (evalCsfaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_11_d1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a borrower of a loan made under an agreement entered into under section 6.1" = true ∧
    x.premise "the loan was made under an agreement entered into under section 6.1" = true ∧
    x.premise "the Minister is satisfied, on the basis of information specified by the Minister and provided by or on behalf of the borrower, that the borrower, by reason of the borrower's severe permanent disability, is unable to repay the loan and will never be able to repay it" = true ∧
    x.candidate "All of a borrower's obligations in respect of a loan made under a section 6.1 agreement terminate if the Minister is satisfied, on information the Minister specifies and the borrower or someone on the borrower's behalf provides, that because of a severe permanent disability the borrower is unable to repay the loan and will never be able to repay it. Section 6.1 is outside this block and not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_11_d1, and_assoc]

end rule_CSFA_11_d1

namespace rule_CSFA_16_d01

abbrev CaseFacts := Findings (StudentLoanCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_16_d01.csfaCond.any (evalCsfaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_16_d01 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the student loan was made under an agreement entered into under section 6.1" = true ∧
    x.premise "the borrower was not of full age when the loan was made under that agreement" = true ∧
    x.premise "recovery extends to the loan and the interest on it" = true ∧
    x.invoked "The Minister may recover from the borrower a student loan made under a section 6.1 agreement to a borrower who was not of full age, and the interest on it, as though the borrower had been of full age when the agreement was entered into. “Full age” is not defined in the Act (the age of majority is set by provincial law), and the rule of law the fiction displaces is not named in the text; both are gaps. Section 6.1 is outside this block and not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_16_d01, and_assoc]

end rule_CSFA_16_d01

namespace rule_CSFA_16_d02

abbrev CaseFacts := Findings (StudentLoanCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_16_d02.csfaCond.any (evalCsfaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_16_d02 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "a qualifying student or a borrower applies" = true ∧
    x.premise "the waiver is to avoid undue hardship to the student or borrower" = true ∧
    x.premise "(a) the requirement waived is a requirement of the regulations about the times within which the student's or borrower's confirmation of enrolment or certificate of eligibility is to be submitted, or" = true ∧
    x.premise "(b) the requirement waived is a requirement of the regulations, or one determined or approved by the Minister, about the form or manner in which information about the student or borrower is to be provided" = true ∧
    x.invoked "On application by a qualifying student or a borrower, the Minister may waive, to avoid undue hardship to that person, either (a) a regulatory time limit for submitting the person's confirmation of enrolment or certificate of eligibility, or (b) a regulatory requirement, or one the Minister determined or approved, about the form or manner in which information about the person is to be provided. The regulations and the Minister's requirements that may be waived are not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_16_d02, and_assoc]

end rule_CSFA_16_d02

namespace rule_CSFA_16_d03

abbrev CaseFacts := Findings (StudentLoanCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_16_d03.csfaCond.any (evalCsfaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_16_d03 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the Minister is satisfied that the person was denied financial assistance to which the person would have been entitled, as a result of an error made in the administration of this Act or the regulations" = true ∧
    x.premise "the remedial action is to place the person in the position the person would have been in under this Act had the error not been made" = true ∧
    x.invoked "If the Minister is satisfied that a person was denied financial assistance they would have been entitled to, because of an error in administering this Act or the regulations, the Minister may take remedial action to put the person in the position they would have been in under this Act had the error not been made." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaForgivenessRecovery.rule_CSFA_16_d03, and_assoc]

end rule_CSFA_16_d03

end CaLaw.Semantics.NextOtherCsfaForgivenessRecovery
