import CaLaw.Rules.CsfaLoansAgreements
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherCsfaLoansAgreements
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_CSFA_D_APPROPRIATE_AUTHORITY

abbrev CaseFacts := Findings (CsfaLaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_APPROPRIATE_AUTHORITY.csfaLaCond.any (evalCsfaLaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_APPROPRIATE_AUTHORITY x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the authority is designated for the province pursuant to subsection 3(1)" = true ∧
    x.candidate "Appropriate authority, in respect of a province, means an appropriate authority designated for the province pursuant to subsection 3(1)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_APPROPRIATE_AUTHORITY, and_assoc]

end rule_CSFA_D_APPROPRIATE_AUTHORITY

namespace rule_CSFA_D_DESIGNATED_INSTITUTION

abbrev CaseFacts := Findings (CsfaLaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_DESIGNATED_INSTITUTION.csfaLaCond.any (evalCsfaLaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_DESIGNATED_INSTITUTION x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the institution of learning is designated pursuant to subsection 3(1)" = true ∧
    x.premise "a specified educational institution within the meaning of the Canada Student Loans Act is included" = true ∧
    x.candidate "Designated educational institution means an institution of learning designated pursuant to subsection 3(1), and includes a specified educational institution within the meaning of the Canada Student Loans Act. External gap: 'specified educational institution' takes its meaning from the Canada Student Loans Act, which is not encoded in this block. Bilingual note: the French text structures the Canada Student Loans Act branch as an alternative ('agréé conformément au paragraphe 3(1) ou au sens de la Loi fédérale sur les prêts aux étudiants'); the English text, encoded here, carries it as an inclusion. The point is marked contestable pending the bilingual layer." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_DESIGNATED_INSTITUTION, and_assoc]

end rule_CSFA_D_DESIGNATED_INSTITUTION

namespace rule_CSFA_D_LENDER

abbrev CaseFacts := Findings (CsfaLaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_LENDER.csfaLaCond.any (evalCsfaLaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_LENDER x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the person is a financial institution within the meaning of the Bank Act, or another corporation" = true ∧
    x.premise "the person is a party to an agreement with the Minister entered into under section 5" = true ∧
    x.candidate "Lender means a financial institution within the meaning of the Bank Act, or another corporation, that is a party to an agreement with the Minister entered into under section 5. External gap: 'financial institution' takes its meaning from the Bank Act, which is not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_LENDER, and_assoc]

end rule_CSFA_D_LENDER

namespace rule_CSFA_D_MINISTER

abbrev CaseFacts := Findings (CsfaLaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_MINISTER.csfaLaCond.any (evalCsfaLaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_MINISTER x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the person is a member of the Queen’s Privy Council for Canada" = true ∧
    x.premise "the Governor in Council designates that member as the Minister for the purposes of this Act" = true ∧
    x.candidate "Minister means such member of the Queen’s Privy Council for Canada as may be designated by the Governor in Council as the Minister for the purposes of this Act." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_MINISTER, and_assoc]

end rule_CSFA_D_MINISTER

namespace rule_CSFA_D_PRESCRIBED

abbrev CaseFacts := Findings (CsfaLaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_PRESCRIBED.csfaLaCond.any (evalCsfaLaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_PRESCRIBED x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "for a form, or for information to be given on a form, prescribed means prescribed by the Minister" = true ∧
    x.premise "in any other case, prescribed means prescribed by the regulations" = true ∧
    x.candidate "Prescribed, in the case of a form or the information to be given on a form, means prescribed by the Minister, and in any other case means prescribed by the regulations. The regulations that do the prescribing are not encoded in this block. Bilingual gap: the English text marks this definition '(Version anglaise seulement)'; the French text of subsection 2(1) has no counterpart term, so this rule is English-only." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_PRESCRIBED, and_assoc]

end rule_CSFA_D_PRESCRIBED

namespace rule_CSFA_D_QUALIFYING_STUDENT

abbrev CaseFacts := Findings (CsfaLaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_QUALIFYING_STUDENT.csfaLaCond.any (evalCsfaLaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_QUALIFYING_STUDENT x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the person is a Canadian citizen, a person registered as an Indian under the Indian Act, a permanent resident as defined in subsection 2(1) of the Immigration and Refugee Protection Act, or a protected person within the meaning of subsection 95(2) of that Act" = true ∧
    x.premise "the person is qualified for enrolment or is enrolled at a designated educational institution as a full-time student or part-time student for a period of studies at a post-secondary school level" = true ∧
    x.premise "the person intends to attend a designated educational institution as a full-time student or part-time student for that period of studies if it is financially possible for the person to do so" = true ∧
    x.candidate "Qualifying student means a person who (a) is a Canadian citizen, a person registered as an Indian under the Indian Act, a permanent resident as defined in subsection 2(1) of the Immigration and Refugee Protection Act, or a protected person within the meaning of subsection 95(2) of that Act, (b) is qualified for enrolment or is enrolled at a designated educational institution as a full-time student or part-time student for a period of studies at a post-secondary school level, and (c) intends to attend a designated educational institution as a full-time student or part-time student for a period of studies described in paragraph (b) if it is financially possible for that person to do so. External gaps: 'permanent resident' and 'protected person' take their meanings from the Immigration and Refugee Protection Act, and registration as an Indian from the Indian Act; neither Act is encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_QUALIFYING_STUDENT, and_assoc]

end rule_CSFA_D_QUALIFYING_STUDENT

namespace rule_CSFA_D_BORROWER

abbrev CaseFacts := Findings (CsfaLaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_BORROWER.csfaLaCond.any (evalCsfaLaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_BORROWER x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "borrower has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used by section 5. Subsection 2(2) also assigns meanings to 16 further terms (dental hygienist, dentist, early childhood educator, family income, family physician, midwife, nurse, nurse practitioner, personal support worker, pharmacist, physiotherapist, psychologist, severe permanent disability, social worker, teacher and underserved rural or remote community) that sections 2 to 6.5 do not use; they are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_BORROWER, and_assoc]

end rule_CSFA_D_BORROWER

namespace rule_CSFA_D_CONSOLIDATED_AGREEMENT

abbrev CaseFacts := Findings (CsfaLaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_CONSOLIDATED_AGREEMENT.csfaLaCond.any (evalCsfaLaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_CONSOLIDATED_AGREEMENT x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "consolidated student loan agreement has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used by paragraph 5(a)(vii). Subsection 2(2) also assigns meanings to 16 further terms (dental hygienist, dentist, early childhood educator, family income, family physician, midwife, nurse, nurse practitioner, personal support worker, pharmacist, physiotherapist, psychologist, severe permanent disability, social worker, teacher and underserved rural or remote community) that sections 2 to 6.5 do not use; they are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_CONSOLIDATED_AGREEMENT, and_assoc]

end rule_CSFA_D_CONSOLIDATED_AGREEMENT

namespace rule_CSFA_D_COURSE

abbrev CaseFacts := Findings (CsfaLaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_COURSE.csfaLaCond.any (evalCsfaLaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_COURSE x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "course has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used by subsections 3(1) and section 6.31. Subsection 2(2) also assigns meanings to 16 further terms (dental hygienist, dentist, early childhood educator, family income, family physician, midwife, nurse, nurse practitioner, personal support worker, pharmacist, physiotherapist, psychologist, severe permanent disability, social worker, teacher and underserved rural or remote community) that sections 2 to 6.5 do not use; they are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_COURSE, and_assoc]

end rule_CSFA_D_COURSE

namespace rule_CSFA_D_FINANCIAL_ASSISTANCE

abbrev CaseFacts := Findings (CsfaLaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_FINANCIAL_ASSISTANCE.csfaLaCond.any (evalCsfaLaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_FINANCIAL_ASSISTANCE x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "financial assistance has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used by sections 3 to 6.5 throughout. Subsection 2(2) also assigns meanings to 16 further terms (dental hygienist, dentist, early childhood educator, family income, family physician, midwife, nurse, nurse practitioner, personal support worker, pharmacist, physiotherapist, psychologist, severe permanent disability, social worker, teacher and underserved rural or remote community) that sections 2 to 6.5 do not use; they are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_FINANCIAL_ASSISTANCE, and_assoc]

end rule_CSFA_D_FINANCIAL_ASSISTANCE

namespace rule_CSFA_D_FT_STUDENT

abbrev CaseFacts := Findings (CsfaLaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_FT_STUDENT.csfaLaCond.any (evalCsfaLaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_FT_STUDENT x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "full-time student has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used by subsection 2(1) (qualifying student) and paragraph 5(a)(viii). Subsection 2(2) also assigns meanings to 16 further terms (dental hygienist, dentist, early childhood educator, family income, family physician, midwife, nurse, nurse practitioner, personal support worker, pharmacist, physiotherapist, psychologist, severe permanent disability, social worker, teacher and underserved rural or remote community) that sections 2 to 6.5 do not use; they are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_FT_STUDENT, and_assoc]

end rule_CSFA_D_FT_STUDENT

namespace rule_CSFA_D_LOAN_YEAR

abbrev CaseFacts := Findings (CsfaLaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_LOAN_YEAR.csfaLaCond.any (evalCsfaLaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_LOAN_YEAR x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "loan year has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used by subsection 2(3). Subsection 2(2) also assigns meanings to 16 further terms (dental hygienist, dentist, early childhood educator, family income, family physician, midwife, nurse, nurse practitioner, personal support worker, pharmacist, physiotherapist, psychologist, severe permanent disability, social worker, teacher and underserved rural or remote community) that sections 2 to 6.5 do not use; they are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_LOAN_YEAR, and_assoc]

end rule_CSFA_D_LOAN_YEAR

namespace rule_CSFA_D_PT_STUDENT

abbrev CaseFacts := Findings (CsfaLaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_PT_STUDENT.csfaLaCond.any (evalCsfaLaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_PT_STUDENT x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "part-time student has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used by subsection 2(1) (qualifying student). Subsection 2(2) also assigns meanings to 16 further terms (dental hygienist, dentist, early childhood educator, family income, family physician, midwife, nurse, nurse practitioner, personal support worker, pharmacist, physiotherapist, psychologist, severe permanent disability, social worker, teacher and underserved rural or remote community) that sections 2 to 6.5 do not use; they are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_PT_STUDENT, and_assoc]

end rule_CSFA_D_PT_STUDENT

namespace rule_CSFA_D_PERIOD_OF_STUDIES

abbrev CaseFacts := Findings (CsfaLaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_PERIOD_OF_STUDIES.csfaLaCond.any (evalCsfaLaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_PERIOD_OF_STUDIES x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "period of studies has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used by subsection 2(1) (qualifying student). Subsection 2(2) also assigns meanings to 16 further terms (dental hygienist, dentist, early childhood educator, family income, family physician, midwife, nurse, nurse practitioner, personal support worker, pharmacist, physiotherapist, psychologist, severe permanent disability, social worker, teacher and underserved rural or remote community) that sections 2 to 6.5 do not use; they are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_PERIOD_OF_STUDIES, and_assoc]

end rule_CSFA_D_PERIOD_OF_STUDIES

namespace rule_CSFA_D_POST_SECONDARY_LEVEL

abbrev CaseFacts := Findings (CsfaLaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_POST_SECONDARY_LEVEL.csfaLaCond.any (evalCsfaLaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_POST_SECONDARY_LEVEL x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "post-secondary school level has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used by subsections 2(1) and 3(1) and section 6.31. Subsection 2(2) also assigns meanings to 16 further terms (dental hygienist, dentist, early childhood educator, family income, family physician, midwife, nurse, nurse practitioner, personal support worker, pharmacist, physiotherapist, psychologist, severe permanent disability, social worker, teacher and underserved rural or remote community) that sections 2 to 6.5 do not use; they are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_POST_SECONDARY_LEVEL, and_assoc]

end rule_CSFA_D_POST_SECONDARY_LEVEL

namespace rule_CSFA_D_PROGRAM_OF_STUDIES

abbrev CaseFacts := Findings (CsfaLaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_PROGRAM_OF_STUDIES.csfaLaCond.any (evalCsfaLaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_PROGRAM_OF_STUDIES x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "program of studies has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used by section 6.5. Subsection 2(2) also assigns meanings to 16 further terms (dental hygienist, dentist, early childhood educator, family income, family physician, midwife, nurse, nurse practitioner, personal support worker, pharmacist, physiotherapist, psychologist, severe permanent disability, social worker, teacher and underserved rural or remote community) that sections 2 to 6.5 do not use; they are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_PROGRAM_OF_STUDIES, and_assoc]

end rule_CSFA_D_PROGRAM_OF_STUDIES

namespace rule_CSFA_D_STUDENT_LOAN

abbrev CaseFacts := Findings (CsfaLaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_STUDENT_LOAN.csfaLaCond.any (evalCsfaLaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_STUDENT_LOAN x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "student loan has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used by sections 4 to 6.5 throughout. Subsection 2(2) also assigns meanings to 16 further terms (dental hygienist, dentist, early childhood educator, family income, family physician, midwife, nurse, nurse practitioner, personal support worker, pharmacist, physiotherapist, psychologist, severe permanent disability, social worker, teacher and underserved rural or remote community) that sections 2 to 6.5 do not use; they are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_STUDENT_LOAN, and_assoc]

end rule_CSFA_D_STUDENT_LOAN

namespace rule_CSFA_D_STUDENT_LOAN_AGREEMENT

abbrev CaseFacts := Findings (CsfaLaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_STUDENT_LOAN_AGREEMENT.csfaLaCond.any (evalCsfaLaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_STUDENT_LOAN_AGREEMENT x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "student loan agreement has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used by paragraph 5(a)(vii). Subsection 2(2) also assigns meanings to 16 further terms (dental hygienist, dentist, early childhood educator, family income, family physician, midwife, nurse, nurse practitioner, personal support worker, pharmacist, physiotherapist, psychologist, severe permanent disability, social worker, teacher and underserved rural or remote community) that sections 2 to 6.5 do not use; they are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_STUDENT_LOAN_AGREEMENT, and_assoc]

end rule_CSFA_D_STUDENT_LOAN_AGREEMENT

namespace rule_CSFA_2_3

abbrev CaseFacts := Findings (CsfaLaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_2_3.csfaLaCond.any (evalCsfaLaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_2_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the words or expressions are used in respect of a loan year before the loan year in which section 2 comes into force" = true ∧
    x.candidate "Words and expressions used in this Act have, when used in respect of a loan year before the loan year in which section 2 comes into force, the meanings assigned to them by the Canada Student Loans Act. External gap: the Canada Student Loans Act meanings are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_2_3, and_assoc]

end rule_CSFA_2_3

namespace rule_CSFA_2_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_2_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A document or other communication under this Act or the regulations may be in electronic form, and a reference in this Act or the regulations to a document includes a document in electronic form. The subsection is an interpretation rule for the whole Act; it is carried as a definition under the pilot convention for scope provisions, and its permission for electronic form is carried in the statement's own words." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_2_4, and_assoc]

end rule_CSFA_2_4

namespace rule_CSFA_3_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_3_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.invoked "For the purposes of this Act, the Minister may, by order, designate for a province (a) an appropriate authority, which authority may designate as designated educational institutions any institutions of learning in Canada that offer courses at a post-secondary school level, or any class of such institutions, and (b) an appropriate authority, which authority may designate as designated educational institutions any institutions of learning outside Canada that offer courses at a post-secondary school level, or any class of such institutions. The authorities' own power to designate institutions, conferred by the same subsection, is encoded in CSFA-3-1A. Bilingual note: the French text of paragraph (b) reads 'la même autorité, ou une autre autorité compétente' (the same authority, or another appropriate authority); the English text does not say same or other. The shared meaning is encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_3_1, and_assoc]

end rule_CSFA_3_1

namespace rule_CSFA_3_1A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_3_1A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an appropriate authority" = true ∧
    x.invoked "An appropriate authority designated under subsection 3(1) may designate as designated educational institutions any institutions of learning in Canada that offer courses at a post-secondary school level, or any class of such institutions, and any institutions of learning outside Canada that offer courses at a post-secondary school level, or any class of such institutions." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_3_1A, and_assoc]

end rule_CSFA_3_1A

namespace rule_CSFA_3_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_3_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an appropriate authority" = true ∧
    x.invoked "An appropriate authority may revoke any designation made by it under subsection 3(1), and any designation made in respect of the province under the Canada Student Loans Act and, in the case of a designation of a class, may exclude any named institution from that designation. External gap: designations made under the Canada Student Loans Act are not encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_3_2, and_assoc]

end rule_CSFA_3_2

namespace rule_CSFA_4_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_4_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.invoked "The Minister may enter into an agreement with an appropriate authority, or with an appropriate authority and the government of the province for which the authority was designated, respecting the exercise or performance of any of the authority’s powers, duties or functions under this Act or the regulations. Bilingual note: where the English text says 'the government of the province', the French text reads 'la province'; the shared meaning is encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_4_1, and_assoc]

end rule_CSFA_4_1

namespace rule_CSFA_4_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_4_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.invoked "The Minister may give directives to any appropriate authority respecting the exercise or performance of any of its powers, duties or functions under this Act or the regulations, and such directives are binding on the appropriate authority." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_4_2, and_assoc]

end rule_CSFA_4_2

namespace rule_CSFA_4_3

abbrev CaseFacts := Findings (CsfaLaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_4_3.csfaLaCond.any (evalCsfaLaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_4_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the directive is given under subsection 4(2)" = true ∧
    x.defeats "Statutory Instruments Act" = false ∧
    x.candidate "The Statutory Instruments Act does not apply in respect of directives given under subsection 4(2). Carried as an application gate: the provision fixes the reach of the directives power in subsection 4(2) by disapplying another Act for those directives." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_4_3, and_assoc]

end rule_CSFA_4_3

namespace rule_CSFA_5

abbrev CaseFacts := Findings (CsfaLaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_5.csfaLaCond.any (evalCsfaLaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the Minister considers it appropriate" = true ∧
    x.premise "the Minister of Finance concurs" = true ∧
    x.invoked "The Minister may, if the Minister considers it appropriate, with the concurrence of the Minister of Finance, enter into an agreement with any lender respecting the making of student loans or the provision of other forms of financial assistance to students by the lender. Rules CSFA-5A to CSFA-5I encode what such an agreement may provide for under paragraphs 5(a) to (i); paragraph 5(d) was repealed in 2022 and carries no rule." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_5, and_assoc]

end rule_CSFA_5

namespace rule_CSFA_5A

abbrev CaseFacts := Findings (CsfaLaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_5A.csfaLaCond.any (evalCsfaLaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_5A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "amounts equivalent to interest on a student loan made by the lender in respect of the period before April 1, 2023 for which no interest is payable by the borrower under subsection 7(1), as it read from time to time before April 1, 2023" = true ∧
    x.premise "amounts equivalent to interest on a student loan made by the lender in respect of any period for which no interest is payable by the borrower under regulations made under paragraph 15(1)(n), as that paragraph and those regulations read from time to time before April 1, 2023" = true ∧
    x.premise "principal and interest on a student loan made by the lender to a borrower whose obligations in respect of the loan are terminated in the circumstances set out in section 10 or 11" = true ∧
    x.premise "amounts in respect of a student loan made by the lender that are paid under regulations made under paragraph 15(1)(l)" = true ∧
    x.premise "a risk premium for lending risks on a student loan made by the lender" = true ∧
    x.premise "amounts necessary for the purchase of a student loan made by the lender that is payable and on which no payment has been made by the borrower in at least one year, and a percentage of amounts recovered by the Minister in respect of that loan" = true ∧
    x.premise "adjusted amounts in respect of principal and interest on a student loan, where an inadvertent error concerning the rate of interest or the amount to be repaid is made by the lender in drawing up the consolidated student loan agreement or the student loan agreement" = true ∧
    x.premise "amounts in respect of the loss suffered by the lender on a student loan made to a full-time student who, before the month following the month in which the borrower ceases to be a full-time student, (A) makes an assignment under the Bankruptcy and Insolvency Act that is filed and not cancelled, is deemed under that Act, by reason of circumstances occurring before that following month, to have made an assignment, or is the subject of a bankruptcy order made under that Act, (B) makes a proposal under Division I or II of Part III of that Act that is approved or deemed to be approved by a court under that Act, (C) is granted a consolidation order under Part X of that Act, or (D) is granted relief under a provincial law relating to the orderly payment of debts" = true ∧
    x.premise "any other amounts that the Minister considers appropriate in respect of a student loan made, or other financial assistance provided, by the lender" = true ∧
    x.invoked "A section 5 agreement may provide for the payment by the Minister to the lender of all or a portion of the amounts listed in subparagraphs 5(a)(i) to (ix), carried in the conditions: interest equivalents for periods when no interest is payable by the borrower, principal and interest where the borrower's obligations are terminated under section 10 or 11, amounts paid under regulations, a risk premium, purchase amounts for a loan on which no payment has been made in at least one year, adjusted amounts for inadvertent errors, loss amounts where a full-time student borrower enters bankruptcy or a proposal, and any other amounts the Minister considers appropriate. The categories point at sections 7, 10, 11 and 15 and at the regulations; those provisions are encoded in other blocks or sit in the regulations." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_5A, and_assoc]

end rule_CSFA_5A

namespace rule_CSFA_5B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_5B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister and the lender under a section 5 agreement" = true ∧
    x.invoked "A section 5 agreement may provide for audits and adjustments in respect of payments made to the lender by the Minister." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_5B, and_assoc]

end rule_CSFA_5B

namespace rule_CSFA_5C

abbrev CaseFacts := Findings (CsfaLaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_5C.csfaLaCond.any (evalCsfaLaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_5C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a lender under a section 5 agreement" = true ∧
    x.premise "subject to the regulations" = true ∧
    x.premise "the amount does not exceed the maximum amount determined in accordance with section 12" = true ∧
    x.invoked "A section 5 agreement may provide for, subject to the regulations, the circumstances in which the lender is, on application, required to provide financial assistance to a qualifying student in an amount not exceeding the maximum amount determined in accordance with section 12. Section 12 is encoded in block csfa-loans-certificates-limits. Bilingual note: the French text reads 'jusqu'à concurrence du plafond ou du montant maximal' (ceiling or maximum amount) where the English text carries only 'the maximum amount'; the comparator is the same in both texts." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_5C, and_assoc]

end rule_CSFA_5C

namespace rule_CSFA_5E

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_5E x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister and the lender under a section 5 agreement" = true ∧
    x.invoked "A section 5 agreement may provide for the repayment of student loans by borrowers or classes of borrowers on an income-contingent basis." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_5E, and_assoc]

end rule_CSFA_5E

namespace rule_CSFA_5F

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_5F x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister and the lender under a section 5 agreement" = true ∧
    x.invoked "A section 5 agreement may provide for the provisions to be included in an agreement between a borrower and the lender relating to a student loan, the making of amendments to the agreement, and the conditions and consequences of making an amendment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_5F, and_assoc]

end rule_CSFA_5F

namespace rule_CSFA_5G

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_5G x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister and the lender under a section 5 agreement" = true ∧
    x.invoked "A section 5 agreement may provide for the procedures to be followed by the lender in making, collecting or otherwise dealing with a student loan." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_5G, and_assoc]

end rule_CSFA_5G

namespace rule_CSFA_5H

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_5H x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister and the lender under a section 5 agreement" = true ∧
    x.invoked "A section 5 agreement may provide for the making of reports to the Minister respecting student loans." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_5H, and_assoc]

end rule_CSFA_5H

namespace rule_CSFA_5I

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_5I x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister and the lender under a section 5 agreement" = true ∧
    x.invoked "A section 5 agreement may provide for the terms and conditions respecting the obligations of the Minister and the lender under the agreement." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_5I, and_assoc]

end rule_CSFA_5I

namespace rule_CSFA_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.defeats "this Act and the regulations" = false ∧
    x.performed "Subject to this Act and the regulations, the Minister shall pay to a lender, in accordance with any agreement entered into under section 5, any amount that is payable by the Minister to the lender under the agreement." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_6, and_assoc]

end rule_CSFA_6

namespace rule_CSFA_6_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_6_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.defeats "6.1(2)" = false ∧
    x.invoked "Subject to subsection 6.1(2), the Minister, or any person authorized by order of the Minister to act on the Minister’s behalf, may enter into an agreement with any qualifying student for the purpose of making a student loan." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_6_1_1, and_assoc]

end rule_CSFA_6_1_1

namespace rule_CSFA_6_1_2

abbrev CaseFacts := Findings (CsfaLaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_6_1_2.csfaLaCond.any (evalCsfaLaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_6_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the terms and conditions could have a financial impact on Her Majesty in right of Canada" = true ∧
    x.candidate "Any terms and conditions in a section 6.1 agreement that could have a financial impact on Her Majesty in right of Canada are subject to approval by the Governor in Council, on the recommendation of the Minister with the concurrence of the Minister of Finance. Carried as an application gate: the provision fixes the reach of the agreement power in subsection 6.1(1) for terms with a financial impact." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_6_1_2, and_assoc]

end rule_CSFA_6_1_2

namespace rule_CSFA_D_SERVICE_PROVIDER

abbrev CaseFacts := Findings (CsfaLaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_SERVICE_PROVIDER.csfaLaCond.any (evalCsfaLaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_SERVICE_PROVIDER x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the corporation is incorporated under the laws of Canada or a province" = true ∧
    x.premise "the corporation carries on business in Canada" = true ∧
    x.candidate "Service provider means a corporation incorporated under the laws of Canada or a province and carrying on business in Canada, for the purposes of section 6.2." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_D_SERVICE_PROVIDER, and_assoc]

end rule_CSFA_D_SERVICE_PROVIDER

namespace rule_CSFA_6_2_1

abbrev CaseFacts := Findings (CsfaLaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_6_2_1.csfaLaCond.any (evalCsfaLaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_6_2_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "disbursing student loans or other forms of financial assistance on behalf of the Minister" = true ∧
    x.premise "audits and adjustments in respect of payments made by the Minister under the agreement" = true ∧
    x.premise "the manner of calculating the interest payable by the Minister to the service provider, including the amount on which interest is to be calculated and the rate of interest or the manner of determining the rate of interest" = true ∧
    x.premise "the procedures to be followed by the service provider in making, collecting or otherwise dealing with a student loan and other forms of financial assistance" = true ∧
    x.premise "the making of reports to the Minister respecting student loans and other forms of financial assistance" = true ∧
    x.premise "the terms and conditions respecting the obligations of the Minister and the service provider under the agreement" = true ∧
    x.premise "the payment of compensation by the Minister to the service provider for the administration of student loans and other forms of financial assistance" = true ∧
    x.invoked "The Minister may enter into an agreement with a service provider respecting the administration of student loans made, or other forms of financial assistance provided, by the Minister. The matters such an agreement may provide for are carried in the conditions; the list in the provision is not limiting. Bilingual note: the French text describes the assistance administered as assistance the Minister grants 'aux étudiants admissibles' (to qualifying students); the English chapeau carries no such qualifier. The shared meaning is encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_6_2_1, and_assoc]

end rule_CSFA_6_2_1

namespace rule_CSFA_6_2_2

abbrev CaseFacts := Findings (CsfaLaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_6_2_2.csfaLaCond.any (evalCsfaLaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_6_2_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a service provider" = true ∧
    x.premise "the money is public money collected or received electronically by the service provider" = true ∧
    x.premise "the money is repaid financial assistance, a repaid guaranteed student loan as defined in subsection 2(1) of the Canada Student Loans Act, interest owing on that assistance or loan, or interest received by the service provider on such money" = true ∧
    x.premise "the deposit is made within two business days after the day of collection or receipt" = true ∧
    x.performed "Despite section 3 of the Receipt and Deposit of Public Money Regulations, 1997, the portion of the money described in paragraphs 6.2(2)(a) and (b) that is public money and is collected or received electronically by a service provider under a subsection 6.2(1) agreement shall be paid to the credit of the Receiver General by depositing it, within two business days after the day of collection or receipt, in an account established under subsection 17(2) of the Financial Administration Act. The two-business-day deadline is carried in the conditions as prose; this block carries no typed formula." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_6_2_2, and_assoc]

end rule_CSFA_6_2_2

namespace rule_CSFA_6_2_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_6_2_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 6.2, business day means a day other than a Saturday or a holiday." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_6_2_3, and_assoc]

end rule_CSFA_6_2_3

namespace rule_CSFA_6_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_6_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.invoked "Despite subsection 41(1) of the Financial Administration Act, the Minister may enter into an agreement with any financial institution, as defined in the regulations, with respect to the disbursement of student loans. External gap: 'financial institution' in this section takes its meaning from the regulations, which are not encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_6_3, and_assoc]

end rule_CSFA_6_3

namespace rule_CSFA_6_31

abbrev CaseFacts := Findings (CsfaLaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_6_31.csfaLaCond.any (evalCsfaLaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_6_31 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the designated educational institution is outside Canada" = true ∧
    x.premise "the institution is private and for-profit" = true ∧
    x.premise "the institution offers courses at a post-secondary school level" = true ∧
    x.performed "The Minister shall deny the provision of financial assistance to all those who are qualifying students in relation to a designated educational institution outside Canada that is private and for-profit and offers courses at a post-secondary school level." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_6_31, and_assoc]

end rule_CSFA_6_31

namespace rule_CSFA_6_4

abbrev CaseFacts := Findings (CsfaLaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_6_4.csfaLaCond.any (evalCsfaLaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_6_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the Minister is satisfied that there are compelling reasons to believe the provision of the financial assistance would facilitate the commission by the designated educational institution of an offence under this Act or any other Act of Parliament, or expose the qualifying students or Her Majesty in right of Canada to significant financial risk" = true ∧
    x.invoked "The Minister may suspend or deny the provision of financial assistance to all those who are qualifying students in relation to a designated educational institution if the Minister is satisfied that there are compelling reasons to believe that the provision of the financial assistance would (a) facilitate the commission by the designated educational institution of an offence under this Act or any other Act of Parliament, or (b) expose the qualifying students or Her Majesty in right of Canada to significant financial risk." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_6_4, and_assoc]

end rule_CSFA_6_4

namespace rule_CSFA_6_5

abbrev CaseFacts := Findings (CsfaLaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_6_5.csfaLaCond.any (evalCsfaLaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_6_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "a province has suspended or denied the provision of financial assistance in relation to the class" = true ∧
    x.premise "the Minister is satisfied that there are compelling reasons to believe the provision of the financial assistance would facilitate an offence, constitute a risk to the integrity of the provision of financial assistance under this Act, or expose the qualifying students or His Majesty in right of Canada to financial risk" = true ∧
    x.invoked "If a province has suspended or denied the provision of financial assistance in relation to a class of qualifying students, of designated educational institutions or of programs of studies at designated educational institutions, the Minister may do the same in relation to that class if the Minister is satisfied that there are compelling reasons to believe that the provision of the financial assistance would (a) facilitate the commission by the qualifying students or designated educational institutions of an offence under this Act or any other Act of Parliament, (b) constitute a risk to the integrity of the provision of financial assistance under this Act, or (c) expose the qualifying students or His Majesty in right of Canada to financial risk." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansAgreements.rule_CSFA_6_5, and_assoc]

end rule_CSFA_6_5

end CaLaw.Semantics.NextOtherCsfaLoansAgreements
