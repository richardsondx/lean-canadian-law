import CaLaw.Rules.CsfaRepayment
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherCsfaRepayment
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_CSFA_D_MINISTER

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_D_MINISTER.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_D_MINISTER x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the person is a member of the Queen’s Privy Council for Canada" = true ∧
    x.premise "the Governor in Council designates that member as the Minister for the purposes of this Act" = true ∧
    x.candidate "Minister means such member of the Queen’s Privy Council for Canada as may be designated by the Governor in Council as the Minister for the purposes of this Act." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_D_MINISTER, and_assoc]

end rule_CSFA_D_MINISTER

namespace rule_CSFA_D_LENDER

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_D_LENDER.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_D_LENDER x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the person is a financial institution within the meaning of the Bank Act, or another corporation" = true ∧
    x.premise "the person is a party to an agreement with the Minister entered into under section 5" = true ∧
    x.candidate "Lender means a financial institution within the meaning of the Bank Act, or another corporation, that is a party to an agreement with the Minister entered into under section 5. Section 5 and the Bank Act definition of financial institution are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_D_LENDER, and_assoc]

end rule_CSFA_D_LENDER

namespace rule_CSFA_D_PRESCRIBED

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_D_PRESCRIBED.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_D_PRESCRIBED x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "for a form, or for information to be given on a form, prescribed means prescribed by the Minister" = true ∧
    x.premise "in any other case, prescribed means prescribed by the regulations" = true ∧
    x.candidate "Prescribed, in the case of a form or the information to be given on a form, means prescribed by the Minister, and in any other case means prescribed by the regulations. The regulations that do the prescribing are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_D_PRESCRIBED, and_assoc]

end rule_CSFA_D_PRESCRIBED

namespace rule_CSFA_D_BORROWER

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_D_BORROWER.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_D_BORROWER x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "borrower has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used throughout sections 7 to 9.4 and 20.1." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_D_BORROWER, and_assoc]

end rule_CSFA_D_BORROWER

namespace rule_CSFA_D_STUDENT_LOAN

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_D_STUDENT_LOAN.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_D_STUDENT_LOAN x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "student loan has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used throughout sections 7 to 9.4 and 20.1." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_D_STUDENT_LOAN, and_assoc]

end rule_CSFA_D_STUDENT_LOAN

namespace rule_CSFA_D_FT_STUDENT

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_D_FT_STUDENT.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_D_FT_STUDENT x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "full-time student has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used by subsections 7(2), 8(1) and 20.1(1)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_D_FT_STUDENT, and_assoc]

end rule_CSFA_D_FT_STUDENT

namespace rule_CSFA_D_PT_STUDENT

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_D_PT_STUDENT.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_D_PT_STUDENT x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "part-time student has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used by subsections 7(2), 8(2) and 20.1(2)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_D_PT_STUDENT, and_assoc]

end rule_CSFA_D_PT_STUDENT

namespace rule_CSFA_D_LOAN_YEAR

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_D_LOAN_YEAR.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_D_LOAN_YEAR x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "loan year has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Subsection 2(3) uses the term." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_D_LOAN_YEAR, and_assoc]

end rule_CSFA_D_LOAN_YEAR

namespace rule_CSFA_D_FAMILY_PHYSICIAN

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_D_FAMILY_PHYSICIAN.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_D_FAMILY_PHYSICIAN x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "family physician has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used by subsection 9.2(1) paragraph (a)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_D_FAMILY_PHYSICIAN, and_assoc]

end rule_CSFA_D_FAMILY_PHYSICIAN

namespace rule_CSFA_D_NURSE

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_D_NURSE.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_D_NURSE x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "nurse has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. The word is distinct in the assigning list from nurse practitioner. Used by subsection 9.2(1) paragraph (b)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_D_NURSE, and_assoc]

end rule_CSFA_D_NURSE

namespace rule_CSFA_D_NURSE_PRACTITIONER

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_D_NURSE_PRACTITIONER.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_D_NURSE_PRACTITIONER x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "nurse practitioner has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used by subsection 9.2(1) paragraph (c)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_D_NURSE_PRACTITIONER, and_assoc]

end rule_CSFA_D_NURSE_PRACTITIONER

namespace rule_CSFA_D_ECE

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_D_ECE.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_D_ECE x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "early childhood educator has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used by subsection 9.2(1) paragraph (d)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_D_ECE, and_assoc]

end rule_CSFA_D_ECE

namespace rule_CSFA_D_DENTIST

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_D_DENTIST.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_D_DENTIST x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "dentist has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used by subsection 9.2(1) paragraph (e)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_D_DENTIST, and_assoc]

end rule_CSFA_D_DENTIST

namespace rule_CSFA_D_DENTAL_HYGIENIST

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_D_DENTAL_HYGIENIST.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_D_DENTAL_HYGIENIST x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "dental hygienist has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used by subsection 9.2(1) paragraph (f)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_D_DENTAL_HYGIENIST, and_assoc]

end rule_CSFA_D_DENTAL_HYGIENIST

namespace rule_CSFA_D_PHARMACIST

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_D_PHARMACIST.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_D_PHARMACIST x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "pharmacist has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used by subsection 9.2(1) paragraph (g)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_D_PHARMACIST, and_assoc]

end rule_CSFA_D_PHARMACIST

namespace rule_CSFA_D_MIDWIFE

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_D_MIDWIFE.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_D_MIDWIFE x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "midwife has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used by subsection 9.2(1) paragraph (h)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_D_MIDWIFE, and_assoc]

end rule_CSFA_D_MIDWIFE

namespace rule_CSFA_D_TEACHER

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_D_TEACHER.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_D_TEACHER x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "teacher has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used by subsection 9.2(1) paragraph (i)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_D_TEACHER, and_assoc]

end rule_CSFA_D_TEACHER

namespace rule_CSFA_D_SOCIAL_WORKER

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_D_SOCIAL_WORKER.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_D_SOCIAL_WORKER x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "social worker has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used by subsection 9.2(1) paragraph (j)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_D_SOCIAL_WORKER, and_assoc]

end rule_CSFA_D_SOCIAL_WORKER

namespace rule_CSFA_D_PSYCHOLOGIST

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_D_PSYCHOLOGIST.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_D_PSYCHOLOGIST x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "psychologist has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used by subsection 9.2(1) paragraph (k)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_D_PSYCHOLOGIST, and_assoc]

end rule_CSFA_D_PSYCHOLOGIST

namespace rule_CSFA_D_PSW

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_D_PSW.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_D_PSW x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "personal support worker has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used by subsection 9.2(1) paragraph (l)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_D_PSW, and_assoc]

end rule_CSFA_D_PSW

namespace rule_CSFA_D_PHYSIOTHERAPIST

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_D_PHYSIOTHERAPIST.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_D_PHYSIOTHERAPIST x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "physiotherapist has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used by subsection 9.2(1) paragraph (m)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_D_PHYSIOTHERAPIST, and_assoc]

end rule_CSFA_D_PHYSIOTHERAPIST

namespace rule_CSFA_D_URRC

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_D_URRC.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_D_URRC x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "underserved rural or remote community has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used by subsection 9.2(1) as the place where the listed work begins." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_D_URRC, and_assoc]

end rule_CSFA_D_URRC

namespace rule_CSFA_2_3

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_2_3.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_2_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the words or expressions are used in respect of a loan year before the loan year in which section 2 comes into force" = true ∧
    x.premise "the assigned meanings are the meanings in the Canada Student Loans Act" = true ∧
    x.candidate "Words and expressions used in this Act have, when used in respect of a loan year before the loan year in which section 2 comes into force, the meanings assigned to them by the Canada Student Loans Act. Those Canada Student Loans Act meanings are not encoded in this block. The subsection does not itself state what the meanings are in the loan year in which section 2 comes into force, or in a later loan year." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_2_3, and_assoc]

end rule_CSFA_2_3

namespace rule_CSFA_7_1

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_7_1.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_7_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a borrower on a student loan" = true ∧
    x.premise "the day is on or after April 1, 2023" = true ∧
    x.premise "the amount would otherwise be interest payable by a borrower on a student loan" = true ∧
    x.candidate "Beginning on April 1, 2023, no interest is payable by a borrower on a student loan. Subsection 7(1.1) preserves liability for interest that accrued before that day; this subsection does not itself state that saving." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_7_1, and_assoc]

end rule_CSFA_7_1

namespace rule_CSFA_7_1_d1

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_7_1_d1.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_7_1_d1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a borrower liable for interest that accrued before April 1, 2023 on a student loan" = true ∧
    x.premise "the interest accrued before April 1, 2023" = true ∧
    x.premise "the interest accrued on a student loan" = true ∧
    x.premise "the borrower is the person who would otherwise be treated as relieved by section 7" = true ∧
    x.defeats "interest that accrued before April 1, 2023 on a student loan" = false ∧
    x.candidate "For greater certainty, nothing in section 7 relieves a borrower from liability for interest that accrued before April 1, 2023 on a student loan. This is a saving of that pre-April 1, 2023 interest liability from the effect of subsection 7(1). The saved liability is not itself a provision of the current consolidation." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_7_1_d1, and_assoc]

end rule_CSFA_7_1_d1

namespace rule_CSFA_7_2

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_7_2.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_7_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any person who would charge a fee to a borrower on a student loan" = true ∧
    x.premise "the charge would be a fee of any kind charged to a borrower on a student loan" = true ∧
    x.premise "the fee is in respect of a period of studies during which the borrower is a full-time or part-time student, or in respect of a subsequent period ending on the last day of the sixth month after the month in which the borrower ceases to be a full-time student, in the case of a student loan made to a full-time student" = true ∧
    x.premise "or the fee is in respect of that subsequent period ending on the last day of the sixth month after the month in which the borrower ceases to be a student, whether a part-time or full-time student, in the case of a student loan made to a part-time student" = true ∧
    x.performed "No fee of any kind may be charged to a borrower on a student loan in respect of any period of studies during which the borrower is a full-time or part-time student, or in respect of any subsequent period ending on the last day of the sixth month after the month in which the borrower ceases to be a full-time student, where the student loan is made to a full-time student, or ceases to be a student, whether a part-time or full-time student, where the student loan is made to a part-time student." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_7_2, and_assoc]

end rule_CSFA_7_2

namespace rule_CSFA_8_1

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_8_1.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_8_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a borrower of a student loan made to a full-time student and prescribed by regulations under paragraph 15(1)(j)" = true ∧
    x.premise "the student loan is prescribed by regulations made under paragraph 15(1)(j)" = true ∧
    x.premise "the student loan is made to a full-time student" = true ∧
    x.premise "the amount would otherwise be payable on account of principal or interest" = true ∧
    x.premise "the day is not later than the last day of the seventh month after the month in which the borrower ceases to be a full-time student" = true ∧
    x.defeats "the regulations" = false ∧
    x.candidate "Subject to the regulations, no amount on account of principal or interest in respect of a student loan prescribed by regulations made under paragraph 15(1)(j) that is made to a full-time student is required to be paid by the borrower until the last day of the seventh month after the month in which the borrower ceases to be a full-time student. The regulations and paragraph 15(1)(j) are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_8_1, and_assoc]

end rule_CSFA_8_1

namespace rule_CSFA_8_2

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_8_2.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_8_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a borrower of a student loan made to a part-time student" = true ∧
    x.premise "the student loan is made to a part-time student" = true ∧
    x.premise "the amount would otherwise be payable on account of principal or interest" = true ∧
    x.premise "the day is not later than the last day of the seventh month after the month in which the borrower ceases to be a student, whether a part-time or full-time student" = true ∧
    x.defeats "the regulations" = false ∧
    x.candidate "Subject to the regulations, no amount on account of principal or interest in respect of a student loan that is made to a part-time student is required to be paid by the borrower until the last day of the seventh month after the month in which the borrower ceases to be a student, whether a part-time or full-time student. Unlike subsection 8(1), this subsection does not limit itself to loans prescribed under paragraph 15(1)(j)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_8_2, and_assoc]

end rule_CSFA_8_2

namespace rule_CSFA_9_1

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_9_1.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_9_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the agreement is with a lender respecting the payment of interest, or with a province respecting the payment of interest on provincial student loans" = true ∧
    x.premise "the borrowers are referred to in a regulation that is made under paragraph 15(1)(k.2)" = true ∧
    x.invoked "The Minister may enter into an agreement with a lender respecting the payment of interest, or a province respecting the payment of interest on provincial student loans, by borrowers who are referred to in a regulation that is made under paragraph 15(1)(k.2). The marginal note says reservists and the operative text does not, so the rule follows the operative text. Paragraph 15(1)(k.2) is not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_9_1, and_assoc]

end rule_CSFA_9_1

namespace rule_CSFA_9_2

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_9_2.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_9_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "there is no agreement under subsection 9(1)" = true ∧
    x.premise "the interest is interest the Minister may pay on behalf of those borrowers" = true ∧
    x.invoked "If there is no agreement under subsection 9(1), the Minister may pay the interest on behalf of those borrowers. This is a condition, not an override." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_9_2, and_assoc]

end rule_CSFA_9_2

namespace rule_CSFA_9_d1

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_9_d1.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_9_d1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a government institution that has control of personal information, as those terms are defined in section 3 of the Privacy Act" = true ∧
    x.premise "the information is personal information as defined in section 3 of the Privacy Act" = true ∧
    x.premise "the information is under the control of a government institution as defined in section 3 of the Privacy Act" = true ∧
    x.premise "The information is requested; the text says on request and does not name who makes the request" = true ∧
    x.premise "the making available is for the purposes of a regulation that is made under paragraph 15(1)(k.1), (k.2) or (k.3)" = true ∧
    x.performed "Personal information, as defined in section 3 of the Privacy Act, that is under the control of a government institution, as defined in that section, shall, on request, be made available to the Minister for the purposes of a regulation that is made under paragraph 15(1)(k.1), (k.2) or (k.3). The Privacy Act section 3 definitions, and the regulations under paragraphs 15(1)(k.1), (k.2) and (k.3), are not encoded in this block." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_9_d1, and_assoc]

end rule_CSFA_9_d1

namespace rule_CSFA_9_d2_1

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_9_d2_1.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_9_d2_1 x && typedGate x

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
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_9_d2_1, and_assoc]

end rule_CSFA_9_d2_1

namespace rule_CSFA_9_d2_2

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_9_d2_2.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_9_d2_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the forgiveness is one granted under subsection 9.2(1)" = true ∧
    x.premise "the effective day is the prescribed day" = true ∧
    x.candidate "A forgiveness granted under subsection 9.2(1) takes effect on the prescribed day. Carried as an application gate on subsection 9.2(1): the provision fixes when the forgiveness takes effect. The prescribed day is set by the Regulations and is not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_9_d2_2, and_assoc]

end rule_CSFA_9_d2_2

namespace rule_CSFA_9_d2_3

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_9_d2_3.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_9_d2_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the agreement is for the purposes of subsection 9.2(1)" = true ∧
    x.premise "the counterparty is a lender" = true ∧
    x.premise "the agreement is for the purchase of a student loan made by that lender" = true ∧
    x.invoked "For the purposes of a forgiveness under subsection 9.2(1), the Minister may enter into an agreement with a lender to purchase a student loan that the lender made." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_9_d2_3, and_assoc]

end rule_CSFA_9_d2_3

namespace rule_CSFA_9_d3_A

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_9_d3_A.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_9_d3_A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a borrower on a student loan prescribed by regulations made under paragraph 15(1)(j)" = true ∧
    x.premise "the day falls in the period that begins on March 30, 2020 and ends on September 30, 2020" = true ∧
    x.premise "the amount would otherwise be interest payable by a borrower on a student loan prescribed by regulations made under paragraph 15(1)(j)" = true ∧
    x.candidate "During the period that begins on March 30, 2020 and ends on September 30, 2020, no interest is payable by a borrower on a student loan prescribed by regulations made under paragraph 15(1)(j). This is a closed historical suspension, not subsection 7(1). Paragraph 15(1)(j) and the regulations under it are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_9_d3_A, and_assoc]

end rule_CSFA_9_d3_A

namespace rule_CSFA_9_d3_B

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_9_d3_B.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_9_d3_B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a borrower on a student loan prescribed by regulations made under paragraph 15(1)(j)" = true ∧
    x.premise "the day falls in the period that begins on March 30, 2020 and ends on September 30, 2020" = true ∧
    x.premise "the amount would otherwise be payable on account of principal and interest in respect of a student loan prescribed by regulations made under paragraph 15(1)(j)" = true ∧
    x.candidate "During the period that begins on March 30, 2020 and ends on September 30, 2020, no amount on account of principal and interest in respect of a student loan prescribed by regulations made under paragraph 15(1)(j) is required to be paid by the borrower. Paragraph 15(1)(j) and the regulations under it are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_9_d3_B, and_assoc]

end rule_CSFA_9_d3_B

namespace rule_CSFA_9_d4

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_9_d4.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_9_d4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a borrower on a student loan" = true ∧
    x.premise "the day falls in the period that begins on April 1, 2021 and ends on March 31, 2023" = true ∧
    x.premise "the amount would otherwise be interest payable by a borrower on a student loan" = true ∧
    x.candidate "During the period that begins on April 1, 2021 and ends on March 31, 2023, no interest is payable by a borrower on a student loan." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_9_d4, and_assoc]

end rule_CSFA_9_d4

namespace rule_CSFA_20_d1_1

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_20_d1_1.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_20_d1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a borrower who ceased to be a full-time student during the six months before section 325 of the Budget Implementation Act, 2019, No. 1 comes into force" = true ∧
    x.premise "the borrower ceased to be a full-time student at any time during the six months before the day on which section 325 of the Budget Implementation Act, 2019, No. 1 comes into force" = true ∧
    x.premise "the student loan is one referred to in paragraph 7(1)(a) as it read on November 1, 2019" = true ∧
    x.premise "the interest-free period begins on that coming-into-force day and ends on the last day of the sixth month after the month in which the borrower ceased to be a full-time student" = true ∧
    x.candidate "If a borrower ceased to be a full-time student at any time during the six months before the day on which section 325 of the Budget Implementation Act, 2019, No. 1 comes into force, no interest is payable by them on a student loan referred to in paragraph 7(1)(a), as it read on November 1, 2019, for the period that begins on that day and ends on the last day of the sixth month after the month in which the borrower ceased to be a full-time student. The text of paragraph 7(1)(a) as it read on November 1, 2019 is not in the current consolidation and is not encoded. The coming-into-force day of section 325 of the Budget Implementation Act, 2019, No. 1 is not stated in this Act." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_20_d1_1, and_assoc]

end rule_CSFA_20_d1_1

namespace rule_CSFA_20_d1_2

abbrev CaseFacts := Findings (CsfaRepayCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaRepayment.rule_CSFA_20_d1_2.csfaRepayCond.any (evalCsfaRepayCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaRepayment.rule_CSFA_20_d1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a borrower who ceased to be a student, whether a part-time or full-time student, during the six months before section 325 of the Budget Implementation Act, 2019, No. 1 comes into force" = true ∧
    x.premise "the borrower ceased to be a student, whether a part-time or full-time student, at any time during the six months before the day on which section 325 of the Budget Implementation Act, 2019, No. 1 comes into force" = true ∧
    x.premise "the student loan is one referred to in paragraph 7(1)(b) as it read on November 1, 2019" = true ∧
    x.premise "the interest-free period begins on that coming-into-force day and ends on the last day of the sixth month after the month in which the borrower ceased to be a student, whether a part-time or full-time student" = true ∧
    x.candidate "If a borrower ceased to be a student, whether a part-time or full-time student, at any time during the six months before the day on which section 325 of the Budget Implementation Act, 2019, No. 1 comes into force, no interest is payable by them on a student loan referred to in paragraph 7(1)(b), as it read on November 1, 2019, for the period that begins on that day and ends on the last day of the sixth month after the month in which the borrower ceased to be a student, whether a part-time or full-time student. The text of paragraph 7(1)(b) as it read on November 1, 2019 is not in the current consolidation and is not encoded. The coming-into-force day of section 325 of the Budget Implementation Act, 2019, No. 1 is not stated in this Act." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaRepayment.rule_CSFA_20_d1_2, and_assoc]

end rule_CSFA_20_d1_2

end CaLaw.Semantics.NextOtherCsfaRepayment
