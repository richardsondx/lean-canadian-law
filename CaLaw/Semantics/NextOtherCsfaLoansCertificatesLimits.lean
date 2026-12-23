import CaLaw.Rules.CsfaLoansCertificatesLimits
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherCsfaLoansCertificatesLimits
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_CSFA_D_APPROPRIATE_AUTHORITY

abbrev CaseFacts := Findings (CsfaClCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_APPROPRIATE_AUTHORITY.csfaClCond.any (evalCsfaClCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_APPROPRIATE_AUTHORITY x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the authority is designated for the province pursuant to subsection 3(1)" = true ∧
    x.candidate "Appropriate authority, in respect of a province, means an appropriate authority designated for the province pursuant to subsection 3(1)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_APPROPRIATE_AUTHORITY, and_assoc]

end rule_CSFA_D_APPROPRIATE_AUTHORITY

namespace rule_CSFA_D_DESIGNATED_INSTITUTION

abbrev CaseFacts := Findings (CsfaClCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_DESIGNATED_INSTITUTION.csfaClCond.any (evalCsfaClCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_DESIGNATED_INSTITUTION x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the institution of learning is designated pursuant to subsection 3(1)" = true ∧
    x.premise "a specified educational institution within the meaning of the Canada Student Loans Act is included" = true ∧
    x.candidate "Designated educational institution means an institution of learning designated pursuant to subsection 3(1), and includes a specified educational institution within the meaning of the Canada Student Loans Act. External gap: 'specified educational institution' takes its meaning from the Canada Student Loans Act, which is not encoded in this block. Bilingual note: the French text structures the Canada Student Loans Act branch as an alternative ('agréé conformément au paragraphe 3(1) ou au sens de la Loi fédérale sur les prêts aux étudiants'); the English text, encoded here, carries it as an inclusion. The point is marked contestable pending the bilingual layer." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_DESIGNATED_INSTITUTION, and_assoc]

end rule_CSFA_D_DESIGNATED_INSTITUTION

namespace rule_CSFA_D_LENDER

abbrev CaseFacts := Findings (CsfaClCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_LENDER.csfaClCond.any (evalCsfaClCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_LENDER x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the person is a financial institution within the meaning of the Bank Act, or another corporation" = true ∧
    x.premise "the person is a party to an agreement with the Minister entered into under section 5" = true ∧
    x.candidate "Lender means a financial institution within the meaning of the Bank Act, or another corporation, that is a party to an agreement with the Minister entered into under section 5. External gap: 'financial institution' takes its meaning from the Bank Act, which is not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_LENDER, and_assoc]

end rule_CSFA_D_LENDER

namespace rule_CSFA_D_MINISTER

abbrev CaseFacts := Findings (CsfaClCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_MINISTER.csfaClCond.any (evalCsfaClCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_MINISTER x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the person is a member of the Queen’s Privy Council for Canada" = true ∧
    x.premise "the Governor in Council designates that member as the Minister for the purposes of this Act" = true ∧
    x.candidate "Minister means such member of the Queen’s Privy Council for Canada as may be designated by the Governor in Council as the Minister for the purposes of this Act." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_MINISTER, and_assoc]

end rule_CSFA_D_MINISTER

namespace rule_CSFA_D_PRESCRIBED

abbrev CaseFacts := Findings (CsfaClCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_PRESCRIBED.csfaClCond.any (evalCsfaClCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_PRESCRIBED x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "for a form, or for information to be given on a form, prescribed means prescribed by the Minister" = true ∧
    x.premise "in any other case, prescribed means prescribed by the regulations" = true ∧
    x.candidate "Prescribed, in the case of a form or the information to be given on a form, means prescribed by the Minister, and in any other case means prescribed by the regulations. The regulations that do the prescribing are not encoded in this block. Bilingual gap: the English text marks this definition '(Version anglaise seulement)'; the French text of subsection 2(1) has no counterpart term, so this rule is English-only." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_PRESCRIBED, and_assoc]

end rule_CSFA_D_PRESCRIBED

namespace rule_CSFA_D_QUALIFYING_STUDENT

abbrev CaseFacts := Findings (CsfaClCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_QUALIFYING_STUDENT.csfaClCond.any (evalCsfaClCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_QUALIFYING_STUDENT x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the person is a Canadian citizen, a person registered as an Indian under the Indian Act, a permanent resident as defined in subsection 2(1) of the Immigration and Refugee Protection Act, or a protected person within the meaning of subsection 95(2) of that Act" = true ∧
    x.premise "the person is qualified for enrolment or is enrolled at a designated educational institution as a full-time student or part-time student for a period of studies at a post-secondary school level" = true ∧
    x.premise "the person intends to attend a designated educational institution as a full-time student or part-time student for that period of studies if it is financially possible for the person to do so" = true ∧
    x.candidate "Qualifying student means a person who (a) is a Canadian citizen, a person registered as an Indian under the Indian Act, a permanent resident as defined in subsection 2(1) of the Immigration and Refugee Protection Act, or a protected person within the meaning of subsection 95(2) of that Act, (b) is qualified for enrolment or is enrolled at a designated educational institution as a full-time student or part-time student for a period of studies at a post-secondary school level, and (c) intends to attend a designated educational institution as a full-time student or part-time student for a period of studies described in paragraph (b) if it is financially possible for that person to do so. External gaps: 'permanent resident' and 'protected person' take their meanings from the Immigration and Refugee Protection Act, and registration as an Indian from the Indian Act; neither Act is encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_QUALIFYING_STUDENT, and_assoc]

end rule_CSFA_D_QUALIFYING_STUDENT

namespace rule_CSFA_D_BORROWER

abbrev CaseFacts := Findings (CsfaClCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_BORROWER.csfaClCond.any (evalCsfaClCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_BORROWER x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "borrower has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used by the descriptions of B, C and D in the definitions in subsection 14(6). Subsection 2(2) also assigns meanings to 19 further terms (consolidated student loan agreement, course, dental hygienist, dentist, early childhood educator, family income, family physician, midwife, nurse, nurse practitioner, personal support worker, pharmacist, physiotherapist, psychologist, severe permanent disability, social worker, student loan agreement, teacher and underserved rural or remote community) that sections 12 to 14 do not use; they are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_BORROWER, and_assoc]

end rule_CSFA_D_BORROWER

namespace rule_CSFA_D_FINANCIAL_ASSISTANCE

abbrev CaseFacts := Findings (CsfaClCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_FINANCIAL_ASSISTANCE.csfaClCond.any (evalCsfaClCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_FINANCIAL_ASSISTANCE x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "financial assistance has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used by subsections 12(1), 12(3), 12(7) and 12(8). Subsection 2(2) also assigns meanings to 19 further terms (consolidated student loan agreement, course, dental hygienist, dentist, early childhood educator, family income, family physician, midwife, nurse, nurse practitioner, personal support worker, pharmacist, physiotherapist, psychologist, severe permanent disability, social worker, student loan agreement, teacher and underserved rural or remote community) that sections 12 to 14 do not use; they are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_FINANCIAL_ASSISTANCE, and_assoc]

end rule_CSFA_D_FINANCIAL_ASSISTANCE

namespace rule_CSFA_D_FT_STUDENT

abbrev CaseFacts := Findings (CsfaClCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_FT_STUDENT.csfaClCond.any (evalCsfaClCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_FT_STUDENT x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "full-time student has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used by subsection 12(4). Subsection 2(2) also assigns meanings to 19 further terms (consolidated student loan agreement, course, dental hygienist, dentist, early childhood educator, family income, family physician, midwife, nurse, nurse practitioner, personal support worker, pharmacist, physiotherapist, psychologist, severe permanent disability, social worker, student loan agreement, teacher and underserved rural or remote community) that sections 12 to 14 do not use; they are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_FT_STUDENT, and_assoc]

end rule_CSFA_D_FT_STUDENT

namespace rule_CSFA_D_LOAN_YEAR

abbrev CaseFacts := Findings (CsfaClCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_LOAN_YEAR.csfaClCond.any (evalCsfaClCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_LOAN_YEAR x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "loan year has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used by section 14 throughout. Subsection 2(2) also assigns meanings to 19 further terms (consolidated student loan agreement, course, dental hygienist, dentist, early childhood educator, family income, family physician, midwife, nurse, nurse practitioner, personal support worker, pharmacist, physiotherapist, psychologist, severe permanent disability, social worker, student loan agreement, teacher and underserved rural or remote community) that sections 12 to 14 do not use; they are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_LOAN_YEAR, and_assoc]

end rule_CSFA_D_LOAN_YEAR

namespace rule_CSFA_D_PT_STUDENT

abbrev CaseFacts := Findings (CsfaClCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_PT_STUDENT.csfaClCond.any (evalCsfaClCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_PT_STUDENT x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "part-time student has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used by subsection 12(6). Subsection 2(2) also assigns meanings to 19 further terms (consolidated student loan agreement, course, dental hygienist, dentist, early childhood educator, family income, family physician, midwife, nurse, nurse practitioner, personal support worker, pharmacist, physiotherapist, psychologist, severe permanent disability, social worker, student loan agreement, teacher and underserved rural or remote community) that sections 12 to 14 do not use; they are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_PT_STUDENT, and_assoc]

end rule_CSFA_D_PT_STUDENT

namespace rule_CSFA_D_PERIOD_OF_STUDIES

abbrev CaseFacts := Findings (CsfaClCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_PERIOD_OF_STUDIES.csfaClCond.any (evalCsfaClCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_PERIOD_OF_STUDIES x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "period of studies has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used by subsection 12(1). Subsection 2(2) also assigns meanings to 19 further terms (consolidated student loan agreement, course, dental hygienist, dentist, early childhood educator, family income, family physician, midwife, nurse, nurse practitioner, personal support worker, pharmacist, physiotherapist, psychologist, severe permanent disability, social worker, student loan agreement, teacher and underserved rural or remote community) that sections 12 to 14 do not use; they are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_PERIOD_OF_STUDIES, and_assoc]

end rule_CSFA_D_PERIOD_OF_STUDIES

namespace rule_CSFA_D_POST_SECONDARY_LEVEL

abbrev CaseFacts := Findings (CsfaClCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_POST_SECONDARY_LEVEL.csfaClCond.any (evalCsfaClCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_POST_SECONDARY_LEVEL x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "post-secondary school level has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used by subsection 2(1) (qualifying student). Subsection 2(2) also assigns meanings to 19 further terms (consolidated student loan agreement, course, dental hygienist, dentist, early childhood educator, family income, family physician, midwife, nurse, nurse practitioner, personal support worker, pharmacist, physiotherapist, psychologist, severe permanent disability, social worker, student loan agreement, teacher and underserved rural or remote community) that sections 12 to 14 do not use; they are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_POST_SECONDARY_LEVEL, and_assoc]

end rule_CSFA_D_POST_SECONDARY_LEVEL

namespace rule_CSFA_D_PROGRAM_OF_STUDIES

abbrev CaseFacts := Findings (CsfaClCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_PROGRAM_OF_STUDIES.csfaClCond.any (evalCsfaClCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_PROGRAM_OF_STUDIES x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "program of studies has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used by paragraph 12(2)(a). Subsection 2(2) also assigns meanings to 19 further terms (consolidated student loan agreement, course, dental hygienist, dentist, early childhood educator, family income, family physician, midwife, nurse, nurse practitioner, personal support worker, pharmacist, physiotherapist, psychologist, severe permanent disability, social worker, student loan agreement, teacher and underserved rural or remote community) that sections 12 to 14 do not use; they are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_PROGRAM_OF_STUDIES, and_assoc]

end rule_CSFA_D_PROGRAM_OF_STUDIES

namespace rule_CSFA_D_STUDENT_LOAN

abbrev CaseFacts := Findings (CsfaClCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_STUDENT_LOAN.csfaClCond.any (evalCsfaClCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_STUDENT_LOAN x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meaning is the meaning assigned by the regulations" = true ∧
    x.premise "The regulatory text itself is a named gap" = true ∧
    x.candidate "student loan has the meaning assigned by the regulations. The regulatory text is not encoded in this block; this rule records only the Act's assigning words. Used by subsections 12(4) and 12(6), section 13, and the definitions in subsection 14(6). Subsection 2(2) also assigns meanings to 19 further terms (consolidated student loan agreement, course, dental hygienist, dentist, early childhood educator, family income, family physician, midwife, nurse, nurse practitioner, personal support worker, pharmacist, physiotherapist, psychologist, severe permanent disability, social worker, student loan agreement, teacher and underserved rural or remote community) that sections 12 to 14 do not use; they are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_STUDENT_LOAN, and_assoc]

end rule_CSFA_D_STUDENT_LOAN

namespace rule_CSFA_D_SERVICE_PROVIDER

abbrev CaseFacts := Findings (CsfaClCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_SERVICE_PROVIDER.csfaClCond.any (evalCsfaClCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_SERVICE_PROVIDER x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the corporation is incorporated under the laws of Canada or a province" = true ∧
    x.premise "the corporation carries on business in Canada" = true ∧
    x.candidate "Service provider means a corporation incorporated under the laws of Canada or a province and carrying on business in Canada, for the purposes of section 6.2." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_SERVICE_PROVIDER, and_assoc]

end rule_CSFA_D_SERVICE_PROVIDER

namespace rule_CSFA_12_1

abbrev CaseFacts := Findings (CsfaClCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_12_1.csfaClCond.any (evalCsfaClCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_12_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the appropriate authority for a province designated under paragraph 3(1)(a)" = true ∧
    x.premise "the certificate is issued on the application of a qualifying student" = true ∧
    x.premise "the certificate is for a period of studies at a designated educational institution in or outside Canada" = true ∧
    x.premise "the authority considers the student to have attained a satisfactory scholastic standard" = true ∧
    x.premise "the authority considers the student to be in need of financial assistance" = true ∧
    x.defeats "the regulations" = false ∧
    x.invoked "Subject to the regulations, the appropriate authority for a province designated under paragraph 3(1)(a) may, on application of a qualifying student, issue or cause to be issued a certificate of eligibility in the prescribed form, for a period of studies at a designated educational institution in or outside Canada, to or in respect of the student if that authority considers the student (a) to have attained a satisfactory scholastic standard and (b) to be in need of financial assistance." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_12_1, and_assoc]

end rule_CSFA_12_1

namespace rule_CSFA_12_2

abbrev CaseFacts := Findings (CsfaClCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_12_2.csfaClCond.any (evalCsfaClCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_12_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the appropriate authority for a province designated under paragraph 3(1)(a)" = true ∧
    x.premise "the authority considers that the qualifying student has attained a satisfactory scholastic standard and is in need of financial assistance" = true ∧
    x.premise "the determination takes into consideration the program of studies in which the qualifying student is registered" = true ∧
    x.premise "the determination takes into consideration the cost of books and other course-related supplies" = true ∧
    x.premise "the determination takes into consideration whether the qualifying student is enrolled in an institution outside the student's province of residence" = true ∧
    x.performed "Where the appropriate authority considers that a qualifying student meets the criteria set out in paragraphs 12(1)(a) and (b), it shall determine the amount the student needs, taking into consideration (a) the program of studies in which the qualifying student is registered, (b) the cost of books and other course-related supplies, and (c) whether the qualifying student is enrolled in an institution outside the province of residence of the student." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_12_2, and_assoc]

end rule_CSFA_12_2

namespace rule_CSFA_12_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_12_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the appropriate authority for a province designated under paragraph 3(1)(a)" = true ∧
    x.performed "A certificate of eligibility must set out the social insurance number of the qualifying student and the maximum amount of the financial assistance that may be given to the student." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_12_3, and_assoc]

end rule_CSFA_12_3

namespace rule_CSFA_12_4

abbrev CaseFacts := Findings (CsfaClCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_12_4.csfaClCond.any (evalCsfaClCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_12_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the student is a full-time student" = true ∧
    x.premise "a certificate of eligibility is issued in respect of the loan" = true ∧
    x.candidate "In the case of a full-time student, the maximum amount, for a province, of a student loan prescribed by regulations made under paragraph 15(1)(j), and in respect of which a certificate of eligibility is issued, is the lesser of (a) the amount prescribed for that province, and (b) the product obtained by multiplying (i) the amount determined under subsection 12(2) for the student by (ii) the percentage prescribed for that province. The prescribed amount and the prescribed percentage are set by the regulations, which are not encoded in this block; the formula's variables carry them." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_12_4, and_assoc]

end rule_CSFA_12_4

namespace rule_CSFA_12_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_12_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The amount referred to in paragraph 12(4)(a) may be adjusted annually by an escalator determined in accordance with the prescribed formula. The prescribed formula sits in the regulations and is not encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_12_5, and_assoc]

end rule_CSFA_12_5

namespace rule_CSFA_12_6

abbrev CaseFacts := Findings (CsfaClCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_12_6.csfaClCond.any (evalCsfaClCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_12_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the student is a part-time student" = true ∧
    x.premise "a certificate of eligibility is issued in respect of the loan" = true ∧
    x.candidate "In the case of a part-time student, the maximum amount, for a province, of a student loan in respect of which a certificate of eligibility is issued is the prescribed amount. The amount itself is set by the regulations and is not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_12_6, and_assoc]

end rule_CSFA_12_6

namespace rule_CSFA_12_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_12_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The maximum amount of financial assistance in respect of which a certificate of eligibility is issued, other than a loan to which subsection 12(4) or 12(6) applies, is the prescribed amount, or the amount calculated in accordance with the prescribed formulas. The amounts and formulas sit in the regulations and are not encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_12_7, and_assoc]

end rule_CSFA_12_7

namespace rule_CSFA_12_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_12_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The maximum amount of financial assistance in respect of which a certificate of eligibility is not required is the prescribed amount, or the amount calculated in accordance with the prescribed formulas. The amounts and formulas sit in the regulations and are not encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_12_8, and_assoc]

end rule_CSFA_12_8

namespace rule_CSFA_13

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_13 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the aggregate of student loans made under this Act" = true ∧
    x.performed "The aggregate amount of student loans made under this Act that are outstanding may not exceed the prescribed amount. The amount itself is set by the regulations and is not encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_13, and_assoc]

end rule_CSFA_13

namespace rule_CSFA_14_1

abbrev CaseFacts := Findings (CsfaClCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_14_1.csfaClCond.any (evalCsfaClCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_14_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the government of the province notified the Minister in writing at least twelve months before the beginning of the loan year" = true ∧
    x.premise "a provincial student financial assistance plan will be in operation in the province in that loan year" = true ∧
    x.premise "the province does not wish, or no longer wishes, to participate in the plan established by this Act and the regulations" = true ∧
    x.premise "the payment is made not later than six months after the end of the loan year, and likewise for each following loan year in which the province does not participate" = true ∧
    x.performed "Where the government of a province has, at least twelve months before the beginning of a loan year, notified the Minister in writing that a provincial student financial assistance plan will be in operation in that province in that loan year and that it does not wish, or no longer wishes, to participate in the plan established by this Act and the regulations, the Minister shall pay to the province, not later than six months after the end of that loan year and each following loan year in which it does not participate in the plan, an alternative amount for the loan year, calculated as provided in section 14. The alternative amount is computed by CSFA-14-4." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_14_1, and_assoc]

end rule_CSFA_14_1

namespace rule_CSFA_14_2

abbrev CaseFacts := Findings (CsfaClCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_14_2.csfaClCond.any (evalCsfaClCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_14_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "on the coming into force of section 14, the province is not participating in the student loan plan established by the Canada Student Loans Act" = true ∧
    x.candidate "The government of a province that, on the coming into force of section 14, is not participating in the student loan plan established by the Canada Student Loans Act is deemed to have notified the Minister as described in subsection 14(1) in respect of the loan year in which section 14 comes into force. External gap: the Canada Student Loans Act plan is not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_14_2, and_assoc]

end rule_CSFA_14_2

namespace rule_CSFA_14_3

abbrev CaseFacts := Findings (CsfaClCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_14_3.csfaClCond.any (evalCsfaClCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_14_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the government of a province" = true ∧
    x.premise "the province is not participating in the plan established by this Act and the regulations" = true ∧
    x.premise "the province notifies the Minister in writing at least six months, or such shorter period as the Minister may fix, before the beginning of the loan year in which it wishes to participate" = true ∧
    x.invoked "The government of a province that is not participating in the plan established by this Act and the regulations but later wishes to participate may do so by notifying the Minister in writing at least six months, or such shorter period as the Minister may fix, before the beginning of the loan year in which it wishes to participate." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_14_3, and_assoc]

end rule_CSFA_14_3

namespace rule_CSFA_14_4

abbrev CaseFacts := Findings (CsfaClCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_14_4.csfaClCond.any (evalCsfaClCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_14_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the amount is determined by the Minister after consultation with the Chief Statistician of Canada" = true ∧
    x.candidate "The alternative amount for a province for a loan year (in subsection 14(4) referred to as the current loan year) is the amount, as determined by the Minister after consultation with the Chief Statistician of Canada, obtained by (a) multiplying (i) the net per capita costs for participating provinces for the loan year beginning on August 1, 1990 by (ii) the product obtained by multiplying the estimated number of persons in that province who, on the first day of the current loan year, have attained eighteen years of age and have not attained twenty-five years of age by the escalator determined under subsection 14(5), for each loan year in the period beginning on August 1, 1991 and ending on July 31 of the current loan year; and (b) subtracting from the product obtained under paragraph (a) the net costs for that province for the current loan year. The formula is a bare difference: section 14 states no floor for the alternative amount." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_14_4, and_assoc]

end rule_CSFA_14_4

namespace rule_CSFA_14_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_14_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "14(5)(b)" = false ∧
    x.candidate "For the purposes of subparagraph 14(4)(a)(ii), (a) subject to paragraph (b), the escalator for a loan year is a fraction of which (i) the numerator is the net per capita costs for participating provinces for that loan year, and (ii) the denominator is the net per capita costs for participating provinces for the previous loan year; and (b) the escalator for the first loan year in which a provincial student financial assistance plan will be in operation in the province, as stated in the notice under subsection 14(1), is a fraction of which (i) the numerator is the net per capita costs for participating provinces for that first loan year, and (ii) the denominator is the net per capita costs for the previous loan year for provinces that are participating provinces in that first loan year. The escalator is a quotient of two computed amounts; the core expression language has no division of one computed amount by another, so the fraction is carried in prose and named here as a machinery gap." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_14_5, and_assoc]

end rule_CSFA_14_5

namespace rule_CSFA_D_NET_COSTS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_NET_COSTS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Net costs, for a province for a loan year, means the amount determined by the formula (A + B) - (C + D), where A is the estimated aggregate of all amounts paid by the Minister in that loan year (a) to lenders, service providers or financial institutions under this Act, the regulations or an agreement entered into under section 5, 6.2 or 6.3, to lenders under the Canada Student Loans Act or the regulations made under that Act, and to collection agencies, in respect of student loans or guaranteed student loans made pursuant to certificates of eligibility issued or caused to be issued in any loan year by the appropriate authority for that province, and (b) to persons pursuant to regulations made under paragraph 15(1)(p), excluding (c) any amounts paid pursuant to paragraph 5(e) or pursuant to regulations made under paragraph 15(1)(o) that provide for the repayment of student loans by borrowers on an income-contingent basis, and (d) any provincial share paid pursuant to an agreement or arrangement made under subparagraph 18(b)(ii); B is the estimated aggregate of (a) the amount of interest calculated in that loan year in respect of outstanding loans referred to in the description of A made under an agreement entered into under section 6.1, at the rate of interest fixed or determined in accordance with subsection 20(2), (b) the amount by which the outstanding principal in respect of all loans referred to in paragraph (a) has been reduced in that loan year in accordance with the regulations, (c) the amount of the outstanding principal and interest in respect of all loans referred to in paragraph (a) for which the borrower's obligations have terminated in that loan year as a result of the death or disability of the borrower, and (d) the amount of the outstanding principal and interest in respect of all loans referred to in paragraph (a) for which the Minister has commenced collection action in that loan year, minus the amount of the outstanding principal and interest in respect of loans referred to in that paragraph for which the Minister has ended collection action in that loan year due to the occurrence of an event set out in the regulations that resulted in the removal of restrictions to financial assistance; C is the estimated aggregate of all amounts received by or on behalf of Her Majesty in right of Canada in that loan year, including any amount received pursuant to the Financial Administration Act, in respect of loans referred to in the description of A, other than loans made under an agreement entered into under section 6.1, excluding (a) any amounts received pursuant to paragraph 5(e) or pursuant to regulations made under paragraph 15(1)(o) that provide for the repayment of student loans by borrowers on an income-contingent basis, and (b) any amounts received by or on behalf of Her Majesty in right of Canada in respect of a provincial share paid pursuant to an agreement or arrangement made under subparagraph 18(b)(ii); and D is the estimated aggregate of (a) the amount of interest received by or on behalf of Her Majesty in right of Canada in that loan year in respect of loans referred to in the description of A that were made under an agreement entered into under section 6.1, and (b) any amounts received in that loan year pursuant to collection action taken by the Minister in respect of loans referred to in paragraph (a). Subsection 14(8) deems the amount determined by this formula to be zero if it would be a negative amount; the encoded formula carries that floor in its shape (the excess of (A + B) over (C + D)). External gap: 'guaranteed student loan' and the Canada Student Loans Act take their meanings from that Act, which is not encoded in this block; 'financial institution' takes its meaning from the Bank Act and, for section 6.3, the regulations." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_NET_COSTS, and_assoc]

end rule_CSFA_D_NET_COSTS

namespace rule_CSFA_D_NET_PER_CAPITA_COSTS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_NET_PER_CAPITA_COSTS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Net per capita costs, for participating provinces for a loan year, means a fraction of which (a) the numerator is the amount by which the total program net costs for that loan year exceed the aggregate of the net costs for that loan year for all provinces that are not participating provinces in that loan year, and (b) the denominator is the estimated number of persons in the participating provinces who, on the first day of the loan year, have attained eighteen years of age and have not attained twenty-five years of age. The value is a quotient of two computed amounts; the core expression language has no division of one computed amount by another, so the fraction is carried in prose and named here as a machinery gap." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_NET_PER_CAPITA_COSTS, and_assoc]

end rule_CSFA_D_NET_PER_CAPITA_COSTS

namespace rule_CSFA_D_TOTAL_PROG_NET_COSTS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_TOTAL_PROG_NET_COSTS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Total program net costs, for a loan year, means the amount determined by the formula (A + B) - (C + D), where A is the aggregate of all amounts paid by the Minister in that loan year (a) to lenders, service providers or financial institutions under this Act, the regulations or an agreement entered into under section 5, 6.2 or 6.3, to lenders under the Canada Student Loans Act or the regulations made under that Act, and to collection agencies, in respect of student loans or guaranteed student loans made pursuant to certificates of eligibility issued or caused to be issued in any loan year by the appropriate authorities for participating provinces, and (b) to persons pursuant to regulations made under paragraph 15(1)(p), excluding (c) any amounts paid pursuant to paragraph 5(e) or pursuant to regulations made under paragraph 15(1)(o) that provide for the repayment of student loans by borrowers on an income-contingent basis, and (d) any provincial share paid pursuant to an agreement or arrangement made under subparagraph 18(b)(ii); B is the aggregate of (a) the estimated amount of interest calculated in that loan year in respect of outstanding loans referred to in the description of A made under an agreement entered into under section 6.1, at the rate of interest fixed or determined in accordance with subsection 20(2), (b) the amount by which the outstanding principal in respect of all loans referred to in paragraph (a) has been reduced in that loan year in accordance with the regulations, (c) the amount of the outstanding principal and interest in respect of all loans referred to in paragraph (a) for which the borrower's obligations have terminated in that loan year as a result of the death or disability of the borrower, and (d) the amount of the outstanding principal and interest in respect of all loans referred to in paragraph (a) for which the Minister has commenced collection action in that loan year, minus the amount of the outstanding principal and interest in respect of loans referred to in that paragraph for which the Minister has ended collection action in that loan year due to the occurrence of an event set out in the regulations that resulted in the removal of restrictions to financial assistance; C is the aggregate of all amounts received by or on behalf of Her Majesty in right of Canada in that loan year, including any amount received pursuant to the Financial Administration Act, in respect of loans referred to in the description of A, other than loans made under an agreement entered into under section 6.1, excluding (a) any amounts received pursuant to paragraph 5(e) or pursuant to regulations made under paragraph 15(1)(o) that provide for the repayment of student loans by borrowers on an income-contingent basis, and (b) any amounts received by or on behalf of Her Majesty in right of Canada in respect of a provincial share paid pursuant to an agreement or arrangement made under subparagraph 18(b)(ii); and D is the aggregate of (a) the amount of interest received by or on behalf of Her Majesty in right of Canada in that loan year in respect of loans referred to in the description of A that were made under an agreement entered into under section 6.1, and (b) any amounts received in that loan year pursuant to collection action taken by the Minister in respect of loans referred to in paragraph (a). The descriptions of A, B, C and D are the program-wide counterparts of the descriptions in the definition of net costs, over the participating provinces rather than one province. Subsection 14(8) deems the amount determined by this formula to be zero if it would be a negative amount; the encoded formula carries that floor in its shape (the excess of (A + B) over (C + D)). External gap: 'guaranteed student loan' and the Canada Student Loans Act take their meanings from that Act, which is not encoded in this block; 'financial institution' takes its meaning from the Bank Act and, for section 6.3, the regulations." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_D_TOTAL_PROG_NET_COSTS, and_assoc]

end rule_CSFA_D_TOTAL_PROG_NET_COSTS

namespace rule_CSFA_14_7

abbrev CaseFacts := Findings (CsfaClCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_14_7.csfaClCond.any (evalCsfaClCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_14_7 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the government of a province" = true ∧
    x.premise "the government of the province satisfies the Minister, by written notice received by the Minister before the beginning of the loan year in question, that, in relation to the matter in question, the provincial student financial assistance plan has substantially the same effect as the plan established by this Act and the regulations" = true ∧
    x.defeats "14(6)" = false ∧
    x.candidate "The following amounts are included in the calculations described in the definitions of net costs and total program net costs in subsection 14(6) only if the government of the province satisfies the Minister, by written notice received by the Minister before the beginning of the loan year in question, that, in relation to the matter in question, the provincial student financial assistance plan has substantially the same effect as the plan established by this Act and the regulations: (a) amounts that are determined as a result of the application of subparagraph 5(a)(viii), section 7 as that section read from time to time before April 1, 2023, or section 10 or 11; (b) amounts in relation to programs established by regulations made under paragraph 15(1)(l), (m) or (p); and (c) in respect of loans made under an agreement entered into under section 6.1, amounts in relation to a termination of a borrower's obligations under section 10.1 or 11.1 or to a reduction in the outstanding principal resulting from the operation of regulations made under paragraph 15(1)(o), other than regulations that provide for the repayment of student loans by borrowers on an income-contingent basis." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_14_7, and_assoc]

end rule_CSFA_14_7

namespace rule_CSFA_14_8

abbrev CaseFacts := Findings (CsfaClCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_14_8.csfaClCond.any (evalCsfaClCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_14_8 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the amount determined by the formula in subsection 14(6) would, but for this subsection, be a negative amount" = true ∧
    x.candidate "If the amount determined by the formula (A + B) - (C + D) in subsection 14(6) would, but for subsection 14(8), be a negative amount, it is deemed to be zero. The two definitions that carry the formula, net costs and total program net costs, encode the determined amount with this floor in the formula's shape." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CsfaLoansCertificatesLimits.rule_CSFA_14_8, and_assoc]

end rule_CSFA_14_8

end CaLaw.Semantics.NextOtherCsfaLoansCertificatesLimits
