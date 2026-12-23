import CaLaw.Rules.CppContributions
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherCppContributions
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_CPP_2_ADDLMAXPE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_2_ADDLMAXPE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“additional maximum pensionable earnings” of a person for a year has the meaning assigned by section 17.1, which is encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_2_ADDLMAXPE, and_assoc]

end rule_CPP_2_ADDLMAXPE

namespace rule_CPP_2_BALANCEDUE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_2_BALANCEDUE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“balance-due day” of a person for a year is April 30 in the immediately following year, or, where the person died after October in the year and before May in the following year, the day that is 6 months after the day of death." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_2_BALANCEDUE, and_assoc]

end rule_CPP_2_BALANCEDUE

namespace rule_CPP_2_BASECONTRIB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_2_BASECONTRIB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“base contribution” means a contribution under subsection 8(1), 9(1) or 10(1). Those subsections are encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_2_BASECONTRIB, and_assoc]

end rule_CPP_2_BASECONTRIB

namespace rule_CPP_2_BASICEX

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_2_BASICEX x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“basic exemption” of a person for a year means an amount calculated in accordance with section 19, which is encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_2_BASICEX, and_assoc]

end rule_CPP_2_BASICEX

namespace rule_CPP_2_CONTRIBUTION

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_2_CONTRIBUTION x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“contribution” means a contribution under this Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_2_CONTRIBUTION, and_assoc]

end rule_CPP_2_CONTRIBUTION

namespace rule_CPP_2_CONTRIBRATE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_2_CONTRIBRATE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“contribution rate”, in respect of an employee, an employer and a self-employed person for a year, means the contribution rate for that year determined in accordance with section 11.1, which is encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_2_CONTRIBRATE, and_assoc]

end rule_CPP_2_CONTRIBRATE

namespace rule_CPP_2_CONTRIBUTOR

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_2_CONTRIBUTOR x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“contributor” means a person who has made an employee’s contribution or a contribution in respect of the person’s self-employed earnings, and includes a person whose earnings on which a contribution has been made for a year, calculated as provided in subparagraph 53(1)(b)(i), exceed zero and a person to whom unadjusted pensionable earnings have been attributed under section 55, 55.1 or 55.2. Sections 53 to 55.2 are in Part II and are not encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_2_CONTRIBUTOR, and_assoc]

end rule_CPP_2_CONTRIBUTOR

namespace rule_CPP_2_CSW

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_2_CSW x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“contributory salary and wages” of a person for a year means an amount calculated in accordance with section 12, which is encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_2_CSW, and_assoc]

end rule_CPP_2_CSW

namespace rule_CPP_2_CSE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_2_CSE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“contributory self-employed earnings” of a person for a year means an amount calculated in accordance with section 13, which is encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_2_CSE, and_assoc]

end rule_CPP_2_CSE

namespace rule_CPP_2_DEDUCT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_2_DEDUCT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“deduct” includes withhold." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_2_DEDUCT, and_assoc]

end rule_CPP_2_DEDUCT

namespace rule_CPP_2_EMPLOYEE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_2_EMPLOYEE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“employee” includes an officer." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_2_EMPLOYEE, and_assoc]

end rule_CPP_2_EMPLOYEE

namespace rule_CPP_2_EMPLOYER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_2_EMPLOYER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“employer” means a person liable to pay salary, wages or other remuneration in relation to employment, and, in relation to an officer, includes the person from whom the officer receives their remuneration." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_2_EMPLOYER, and_assoc]

end rule_CPP_2_EMPLOYER

namespace rule_CPP_2_EMPLOYMENT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_2_EMPLOYMENT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“employment” means the state of being employed under any contract of service or apprenticeship, and includes the tenure of an office." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_2_EMPLOYMENT, and_assoc]

end rule_CPP_2_EMPLOYMENT

namespace rule_CPP_2_EXCEPTEDEMP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_2_EXCEPTEDEMP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“excepted employment” has the meaning assigned by subsection 6(2), which is encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_2_EXCEPTEDEMP, and_assoc]

end rule_CPP_2_EXCEPTEDEMP

namespace rule_CPP_2_FIRSTADDCONTRIB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_2_FIRSTADDCONTRIB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“first additional contribution” means a contribution under subsection 8(1.1), 9(1.1) or 10(1.1). Those subsections are encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_2_FIRSTADDCONTRIB, and_assoc]

end rule_CPP_2_FIRSTADDCONTRIB

namespace rule_CPP_2_MAXCONTRIB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_2_MAXCONTRIB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“maximum contributory earnings” of a person for a year means an amount calculated in accordance with section 16, which is encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_2_MAXCONTRIB, and_assoc]

end rule_CPP_2_MAXCONTRIB

namespace rule_CPP_2_MAXPE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_2_MAXPE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“maximum pensionable earnings” of a person for a year means an amount calculated in accordance with section 17, which is encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_2_MAXPE, and_assoc]

end rule_CPP_2_MAXPE

namespace rule_CPP_2_PENSIONABLEEMP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_2_PENSIONABLEEMP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“pensionable employment” means employment specified in subsection 6(1), which is encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_2_PENSIONABLEEMP, and_assoc]

end rule_CPP_2_PENSIONABLEEMP

namespace rule_CPP_2_PRESCRIBED

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_2_PRESCRIBED x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“prescribed” means (a) in the case of a form or the information to be given on a form, authorized by the Minister having the control and direction of the administration of the Part of this Act to which the context extends, and (b) in any other case, prescribed by regulation or determined in accordance with rules prescribed by regulation." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_2_PRESCRIBED, and_assoc]

end rule_CPP_2_PRESCRIBED

namespace rule_CPP_2_REPRESENTATIVE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_2_REPRESENTATIVE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“representative” of a person is the person’s guardian, curator, committee, executor, liquidator of a succession, administrator or other legal representative, as the section 2 definition provides." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_2_REPRESENTATIVE, and_assoc]

end rule_CPP_2_REPRESENTATIVE

namespace rule_CPP_2_SECONDADDCONTRIB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_2_SECONDADDCONTRIB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“second additional contribution” means a contribution under subsection 8(1.2), 9(1.2) or 10(1.2). Those subsections are encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_2_SECONDADDCONTRIB, and_assoc]

end rule_CPP_2_SECONDADDCONTRIB

namespace rule_CPP_2_SE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_2_SE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“self-employed earnings” of a person for a year means an amount calculated in accordance with section 14, which is encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_2_SE, and_assoc]

end rule_CPP_2_SE

namespace rule_CPP_2_SWB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_2_SWB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A person’s “salary and wages on which a base contribution has been made” for a year has the meaning assigned by section 15, which is encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_2_SWB, and_assoc]

end rule_CPP_2_SWB

namespace rule_CPP_2_SWF

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_2_SWF x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A person’s “salary and wages on which a first additional contribution has been made” for a year has the meaning assigned by section 15.1, which is encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_2_SWF, and_assoc]

end rule_CPP_2_SWF

namespace rule_CPP_2_SWS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_2_SWS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A person’s “salary and wages on which a second additional contribution has been made” for a year has the meaning assigned by section 15.2, which is encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_2_SWS, and_assoc]

end rule_CPP_2_SWS

namespace rule_CPP_2_YAMPE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_2_YAMPE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“Year’s Additional Maximum Pensionable Earnings” has the meaning assigned by section 18.1, which is encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_2_YAMPE, and_assoc]

end rule_CPP_2_YAMPE

namespace rule_CPP_2_YBE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_2_YBE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“Year’s Basic Exemption” has the meaning assigned by section 20, which is encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_2_YBE, and_assoc]

end rule_CPP_2_YBE

namespace rule_CPP_2_YMPE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_2_YMPE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“Year’s Maximum Pensionable Earnings” has the meaning assigned by section 18, which is encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_2_YMPE, and_assoc]

end rule_CPP_2_YMPE

namespace rule_CPP_2_YEAR

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_2_YEAR x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“year” means a calendar year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_2_YEAR, and_assoc]

end rule_CPP_2_YEAR

namespace rule_CPP_2_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_2_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "13(1)(c)" = false ∧
    x.candidate "For the purposes of any provision of this Act that refers to a person reaching a specified age, other than a reference in paragraph 13(1)(c) or (e) or (1.2)(c), 17(c), 17.1(c), 19(c) or (d) or 44(3)(a), section 70 or subparagraph 72(a)(iii), the person is deemed to have reached the specified age at the beginning of the month following the month in which the person actually reached that age; in computing a period of months ending with the time the person reached a specified age, the month in which the person actually reached that age is included, and in computing a period of months commencing with that time, that month is not included." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_2_2, and_assoc]

end rule_CPP_2_2

namespace rule_CPP_2_FIRSTRATE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_2_FIRSTRATE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“first additional contribution rate”, in respect of an employee, an employer and a self-employed person for a year, means the first additional contribution rate for that employee, employer and self-employed person for the year determined in accordance with section 11.2, which is encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_2_FIRSTRATE, and_assoc]

end rule_CPP_2_FIRSTRATE

namespace rule_CPP_2_SECONDRATE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_2_SECONDRATE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“second additional contribution rate”, in respect of an employee, an employer and a self-employed person for a year, means the second additional contribution rate for that employee, employer and self-employed person for the year determined in accordance with section 11.2, which is encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_2_SECONDRATE, and_assoc]

end rule_CPP_2_SECONDRATE

namespace rule_CPP_3_PPCPP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_3_PPCPP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“province providing a comprehensive pension plan” means a province prescribed by regulation, on the recommendation of the Minister of Employment and Social Development, as a province whose government has signified or given notice of its intention to provide a comparable plan of old age pensions and supplementary benefits in lieu of this Act, on the terms paragraphs (a) and (b) set out in full." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_3_PPCPP, and_assoc]

end rule_CPP_3_PPCPP

namespace rule_CPP_3_PPP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_3_PPP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“provincial pension plan” means a plan of old age pensions and supplementary benefits for the establishment and operation of which provision has been made as described in the definition of province providing a comprehensive pension plan, under a law of such a province. The provincial plans themselves are not encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_3_PPP, and_assoc]

end rule_CPP_3_PPP

namespace rule_CPP_3_2

abbrev CaseFacts := Findings (ContributionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppContributions.rule_CPP_3_2.contributionCond.any (evalContributionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_3_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.premise "the notice was given as described in paragraph (b) of the definition in subsection (1)" = true ∧
    x.premise "the provincial legislature has provided by law for the plan and the assumption of obligations in time" = true ∧
    x.performed "Where a province has given the written notice described in paragraph (b) of the definition and its legislature has, not later than twelve months before the first day of the third year following the notice year, provided by law for the plan and for assuming the accrued obligations, the Governor in Council shall, by regulation on the recommendation of the Minister of Employment and Social Development, prescribe the province as a province providing a comprehensive pension plan." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_3_2, and_assoc]

end rule_CPP_3_2

namespace rule_CPP_3_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_3_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A regulation made under subsection (2) becomes effective on the first day of the third year following the year in which the notice referred to in that subsection was given." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_3_3, and_assoc]

end rule_CPP_3_3

namespace rule_CPP_4_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_4_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "4(2)" = false ∧
    x.candidate "Except as provided in subsection (2), the provisions of this Act respecting contributions by employees and employers in respect of pensionable employment, and Part III respecting employees in pensionable employment, do not apply in relation to employment in a province providing a comprehensive pension plan; and the provisions respecting contributions in respect of self-employed earnings do not apply to a person who was resident in such a province on the last day of the year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_4_1, and_assoc]

end rule_CPP_4_1

namespace rule_CPP_4_2

abbrev CaseFacts := Findings (ContributionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppContributions.rule_CPP_4_2.contributionCond.any (evalContributionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_4_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "subject to subsection (3)" = true ∧
    x.defeats "4(3)" = false ∧
    x.candidate "All of the provisions of this Act apply to employment by Her Majesty in right of Canada or an agent of Her Majesty in right of Canada in a province providing a comprehensive pension plan, and to any employment in such a province to the extent that the provincial plan’s establishment and operation in relation to that employment is outside the legislative authority of the provincial legislature, as though the employment were in another province. This takes the classes named out of the subsection (1) gate." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_4_2, and_assoc]

end rule_CPP_4_2

namespace rule_CPP_4_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_4_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Employment and Social Development" = true ∧
    x.invoked "The Minister of Employment and Social Development, with the approval of the Governor in Council, may enter into an agreement with the government of a province providing a comprehensive pension plan under which the persons employed in the employment described in subsection (2), and their employers, are subject to the provincial pension plan as though its establishment and operation in relation to them were within the legislature’s authority; while the agreement is in force it has the force of law." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_4_3, and_assoc]

end rule_CPP_4_3

namespace rule_CPP_4_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_4_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of this Act, a person is deemed to be employed in the province in which the establishment of the employer to which the person reports for work is situated; where the employee is not required to report for work at any establishment, the person is deemed to be employed in the province in which the establishment from which the remuneration is paid is situated." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_4_4, and_assoc]

end rule_CPP_4_4

namespace rule_CPP_4_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_4_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A reference in paragraph (1)(b) to the last day of a year is deemed, for a person who resided in Canada at any time in the year but ceased to reside in Canada before the last day, to be a reference to the last day in the year on which the person resided in Canada." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_4_5, and_assoc]

end rule_CPP_4_5

namespace rule_CPP_4_1E

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_4_1E x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.invoked "The Minister of National Revenue may use electronic means to create, communicate, make available, collect, receive, store or otherwise deal with documents or information under this Act, as section 4.1 provides in full." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_4_1E, and_assoc]

end rule_CPP_4_1E

namespace rule_CPP_5_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_5_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In Part I, “Minister” means the Minister of National Revenue." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_5_1, and_assoc]

end rule_CPP_5_1

namespace rule_CPP_5_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_5_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.invoked "The Minister may authorize an officer or a class of officers to exercise powers or perform duties of the Minister under Part I." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_5_2, and_assoc]

end rule_CPP_5_2

namespace rule_CPP_6_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_6_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“Pensionable employment” is employment in Canada that is not excepted employment, employment in Canada under Her Majesty in right of Canada that is not excepted employment, or employment included in pensionable employment by a regulation made under section 7." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_6_1, and_assoc]

end rule_CPP_6_1

namespace rule_CPP_6_2

abbrev CaseFacts := Findings (ContributionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppContributions.rule_CPP_6_2.contributionCond.any (evalContributionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_6_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "paragraph (a): the employer pays the employee less than $250 in cash remuneration in a year, or employs the employee for less than 25 working days in a year on terms providing for payment of cash remuneration" = true ∧
    x.premise "paragraph (b): employment of a casual nature otherwise than for the purpose of the employer’s trade or business" = true ∧
    x.premise "paragraph (d): employment of a person by the person’s spouse or common-law partner, unless the remuneration paid to the person may be deducted under the Income Tax Act in computing the income of the spouse or common-law partner" = true ∧
    x.premise "paragraph (e): employment of a member of a religious order who has taken a vow of perpetual poverty and whose remuneration is paid either directly or by the member to the order" = true ∧
    x.premise "paragraph (f): employment for which no cash remuneration is paid where the person employed is the child of, or is maintained by, the employer" = true ∧
    x.premise "paragraph (h): employment in Canada by an employer who employs persons in Canada but under the terms of a reciprocal agreement between the Government of Canada and the government of another country is exempt from liability to make the contributions imposed on an employer by this Act" = true ∧
    x.premise "paragraph (j.1): employment of an Indian, as defined in the Indian Act, in respect of which the earnings are not included in computing income for purposes of the Income Tax Act" = true ∧
    x.candidate "“Excepted employment” is the employments listed in paragraphs (a) to (k): agriculture and similar work under the $250 cash remuneration or 25 working day limits in paragraph (a), casual employment not for the employer’s trade or business, exchange teachers, employment by a spouse or common-law partner (unless the remuneration is deductible under the Income Tax Act), members of a religious order who have taken a vow of perpetual poverty and whose remuneration is paid either directly or by the member to the order, employment for which no cash remuneration is paid where the person employed is the child of or maintained by the employer, Canadian Forces and RCMP employment except as provided by another Act, employment under a reciprocal agreement exemption, employment by Her Majesty in right of a province or a provincial agent, employment by a foreign government or an international organization, employment of an Indian whose earnings are not included in computing income under the Income Tax Act, and employment excepted by regulation under section 7. The paragraph (a) thresholds carry the amounts." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_6_2, and_assoc]

end rule_CPP_6_2

namespace rule_CPP_7_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_7_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.invoked "The Governor in Council may make regulations including in pensionable employment the employments listed in paragraphs (a) to (g): employment outside Canada that would be pensionable if in Canada, the entire employment of a person engaged partly in pensionable and partly in other employment, employment similar in nature to pensionable employment, services analogous to a contract of service, provincial Crown employment under an agreement with the province, foreign government or international organization employment under an agreement, and any excepted employment other than Canadian Forces/RCMP employment and provincial Crown employment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_7_1, and_assoc]

end rule_CPP_7_1

namespace rule_CPP_7_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_7_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.invoked "The Governor in Council may make regulations excepting from pensionable employment the employments listed in paragraphs (a) to (f): employment that would duplicate contributions or benefits under another country’s laws, employment by an employer resident outside Canada without satisfactory contribution arrangements, the entire employment of a person engaged partly in pensionable and partly in other employment, employment similar in nature to non-pensionable employment, services performed and remuneration paid in a manner analogous to earning business income, and employment in which persons are ordinarily employed to an inconsiderable extent." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_7_2, and_assoc]

end rule_CPP_7_2

namespace rule_CPP_7_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_7_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.invoked "A regulation under subsection (1) or (2) may be conditional or unconditional, qualified or unqualified, and may be general or restricted to a specific area, person or class; the subsection (1) authority includes authority to make regulations providing for the manner in which this Act applies to the included employment and adapting its provisions as necessary." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_7_3, and_assoc]

end rule_CPP_7_3

namespace rule_CPP_7_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_7_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.performed "No regulation under section 7 shall require the payment of an employer’s contribution by the government of a country other than Canada or by an international organization unless the regulation is made pursuant to an agreement referred to in paragraph (1)(f)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_7_4, and_assoc]

end rule_CPP_7_4

namespace rule_CPP_8_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_8_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an employee in pensionable employment" = true ∧
    x.performed "Every employee employed in pensionable employment shall, by deduction from the remuneration paid by the employer, make an employee’s base contribution for the year in which the remuneration is paid equal to the contribution rate for employees for the year multiplied by the lesser of (a) the employee’s contributory salary and wages for the year paid by the employer, minus the prescribed amount as or on account of the basic exemption for the year, and (b) the employee’s maximum contributory earnings for the year, minus the prescribed-manner amount of salary and wages paid by the employer on which a base contribution has been made for the year under a provincial pension plan. The typed formula carries this computation; the prescribed exemption amount and the prescribed-manner provincial amount are inputs, because the prescriptions themselves are in the Regulations and are not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_8_1, and_assoc]

end rule_CPP_8_1

namespace rule_CPP_8_1_1

abbrev CaseFacts := Findings (ContributionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppContributions.rule_CPP_8_1_1.contributionCond.any (evalContributionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_8_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an employee in pensionable employment" = true ∧
    x.premise "for 2019 and each subsequent year" = true ∧
    x.performed "For 2019 and each subsequent year, the employee shall also make an employee’s first additional contribution, by deduction from the remuneration, equal to the first additional contribution rate for employees for the year multiplied by the lesser of (a) the contributory salary and wages paid by the employer minus the prescribed amount as or on account of the basic exemption, and (b) the maximum contributory earnings minus the prescribed-manner provincial first additional amount. The typed formula carries this computation, with the same prescribed inputs as subsection (1)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_8_1_1, and_assoc]

end rule_CPP_8_1_1

namespace rule_CPP_8_1_2

abbrev CaseFacts := Findings (ContributionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppContributions.rule_CPP_8_1_2.contributionCond.any (evalContributionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_8_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an employee in pensionable employment" = true ∧
    x.premise "for 2024 and each subsequent year" = true ∧
    x.performed "For 2024 and each subsequent year, the employee shall also make an employee’s second additional contribution, by deduction from the remuneration, equal to the second additional contribution rate for employees for the year multiplied by the amount by which the contributory salary and wages paid by the employer, not exceeding the additional maximum pensionable earnings for the year, exceeds the maximum pensionable earnings for the year, minus the prescribed-manner provincial second additional amount. The typed formula carries this computation." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_8_1_2, and_assoc]

end rule_CPP_8_1_2

namespace rule_CPP_8_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_8_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "An “excess amount” has been paid where the aggregate of all amounts deducted as required from an employee’s remuneration for a year, by one or more employers, on account of the employee’s contributions under this Act or a provincial pension plan exceeds the sum of the six products in paragraphs (a), (a.1), (a.2), (b), (c) and (d): the base, first additional and second additional products under this Act computed on the prorated amounts of subsections (4) to (11), and the corresponding provincial plan products. The computation is carried in prose: it sums branches computed under a provincial pension plan, which is not encoded, and its prorated portions are ratio computations the typed expression type cannot state (see subsections (4) to (11))." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_8_2, and_assoc]

end rule_CPP_8_2

namespace rule_CPP_8_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_8_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The overpayment made by an employee on account of the employee’s contributions for the year under this Act is the lesser of (a) the aggregate of all amounts deducted as required from the employee’s remuneration on account of contributions under this Act for the year, minus the sum of the amounts determined under paragraphs (2)(a) to (a.2), and (b) the excess amount calculated under subsection (2). The typed formula carries this computation; the subsection (2) excess amount is an input." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_8_3, and_assoc]

end rule_CPP_8_3

namespace rule_CPP_8_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_8_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For subparagraphs (2)(a)(i) and (a.1)(i), the prorated portion of the employee’s basic exemption for the year is the basic exemption multiplied by the ratio of the employee’s contributory salary and wages for the year in respect of pensionable employment to which this Act’s contribution provisions apply (capped per employment as the subsection provides) to the aggregate of such salary and wages under this Act and a provincial pension plan. The computation is carried in prose: it is a ratio of two computed amounts, a division by a variable, which the typed expression type cannot state." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_8_4, and_assoc]

end rule_CPP_8_4

namespace rule_CPP_8_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_8_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For subparagraphs (2)(a)(ii) and (a.1)(ii), the prorated portion of the employee’s maximum contributory earnings for the year is the maximum contributory earnings multiplied by the same ratio structure as subsection (4): contributory salary and wages under this Act’s contribution provisions over the aggregate under this Act and a provincial pension plan, with the per-employment caps the subsection provides. Carried in prose for the same ratio reason as subsection (4)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_8_5, and_assoc]

end rule_CPP_8_5

namespace rule_CPP_8_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_8_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For subparagraphs (2)(b)(i) and (c)(i), the prorated portion of the employee’s basic exemption for the year is the difference between the employee’s basic exemption, determined without taking into account paragraphs 19(b) and (c), and the prorated portion calculated under subsection (4). The typed formula carries this computation, with the subsection (4) portion as an input." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_8_6, and_assoc]

end rule_CPP_8_6

namespace rule_CPP_8_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_8_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For subparagraphs (2)(b)(ii) and (c)(ii), the prorated portion of the employee’s maximum contributory earnings for the year is the difference between the employee’s maximum contributory earnings, determined without taking into account paragraphs 17(b) and (c) and 19(b) and (c), and the prorated portion calculated under subsection (5). The typed formula carries this computation, with the subsection (5) portion as an input." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_8_7, and_assoc]

end rule_CPP_8_7

namespace rule_CPP_8_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_8_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For subparagraph (2)(a.2)(i), the prorated portion of the employee’s additional maximum pensionable earnings for the year is that amount multiplied by the ratio of contributory salary and wages under this Act’s contribution provisions (subject to the additional maximum pensionable earnings per employment) to the aggregate under this Act and a provincial pension plan. Carried in prose for the same ratio reason as subsection (4). Subsection 15.2(1) refers to this subsection’s ratio." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_8_8, and_assoc]

end rule_CPP_8_8

namespace rule_CPP_8_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_8_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For subparagraph (2)(a.2)(ii), the prorated portion of the employee’s maximum pensionable earnings for the year is that amount multiplied by the same ratio structure as subsection (8). Carried in prose for the same ratio reason as subsection (4)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_8_9, and_assoc]

end rule_CPP_8_9

namespace rule_CPP_8_10

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_8_10 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For subparagraph (2)(d)(i), the prorated portion of the employee’s additional maximum pensionable earnings for the year is the difference between that amount, determined without taking into account paragraphs 17.1(b) and (c), and the prorated portion calculated under subsection (8). The typed formula carries this computation, with the subsection (8) portion as an input." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_8_10, and_assoc]

end rule_CPP_8_10

namespace rule_CPP_8_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_8_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For subparagraph (2)(d)(ii), the prorated portion of the employee’s maximum pensionable earnings for the year is the difference between that amount, determined without taking into account paragraphs 17(b) and (c), and the prorated portion calculated under subsection (9). The typed formula carries this computation, with the subsection (9) portion as an input." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_8_11, and_assoc]

end rule_CPP_8_11

namespace rule_CPP_9_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_9_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an employer" = true ∧
    x.performed "Every employer shall, in respect of each employee in pensionable employment, make an employer’s base contribution for the year in which the remuneration is paid equal to the contribution rate for employers for the year multiplied by the lesser of (a) the employee’s contributory salary and wages for the year paid by the employer, minus the prescribed amount as or on account of the employee’s basic exemption, and (b) the employee’s maximum contributory earnings, minus the prescribed-manner provincial base amount. The typed formula mirrors subsection 8(1) with the employer’s rate." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_9_1, and_assoc]

end rule_CPP_9_1

namespace rule_CPP_9_1_1

abbrev CaseFacts := Findings (ContributionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppContributions.rule_CPP_9_1_1.contributionCond.any (evalContributionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_9_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an employer" = true ∧
    x.premise "for 2019 and each subsequent year" = true ∧
    x.performed "For 2019 and each subsequent year, the employer shall also make an employer’s first additional contribution equal to the first additional contribution rate for employers multiplied by the lesser of (a) the employee’s contributory salary and wages paid by the employer minus the prescribed basic-exemption amount, and (b) the maximum contributory earnings minus the prescribed-manner provincial first additional amount. The typed formula carries this computation." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_9_1_1, and_assoc]

end rule_CPP_9_1_1

namespace rule_CPP_9_1_2

abbrev CaseFacts := Findings (ContributionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppContributions.rule_CPP_9_1_2.contributionCond.any (evalContributionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_9_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an employer" = true ∧
    x.premise "for 2024 and each subsequent year" = true ∧
    x.performed "For 2024 and each subsequent year, the employer shall also make an employer’s second additional contribution equal to the second additional contribution rate for employers multiplied by the amount by which the employee’s contributory salary and wages paid by the employer, not exceeding the additional maximum pensionable earnings, exceeds the maximum pensionable earnings, minus the prescribed-manner provincial second additional amount. The typed formula carries this computation." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_9_1_2, and_assoc]

end rule_CPP_9_1_2

namespace rule_CPP_9_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_9_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a successor employer" = true ∧
    x.invoked "Where one employer immediately succeeds another as an employee’s employer on the formation or dissolution of a corporation or the acquisition, with the former employer’s agreement or by operation of law, of all or part of the former employer’s business, the successor employer may, for the application of subsections 9(1), (1.1) and (1.2) and 8(1), (1.1) and (1.2) and section 21, take into account the amounts paid, deducted, remitted or contributed by the former employer for the year in relation to the employee as if the successor had done so; if the successor takes them into account for the employer’s contributions, it shall also take them into account for the employee’s contributions." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_9_2, and_assoc]

end rule_CPP_9_2

namespace rule_CPP_9_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_9_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a corporation controlled by a person who becomes its employee" = true ∧
    x.invoked "Where a person who is self-employed in a year ceases to be self-employed and becomes an employee of a corporation the person controls, the corporation may take the person’s contributory self-employed earnings for the year into account as contributory salary and wages paid by the corporation, and one half of the person’s contributions in respect of self-employed earnings as amounts in relation to the employee’s contributions, and one half as amounts in relation to the employer’s contributions, for the application of subsections 9(1), (1.1) and (1.2) and 8(1), (1.1) and (1.2) and section 21." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_9_3, and_assoc]

end rule_CPP_9_3

namespace rule_CPP_10_1

abbrev CaseFacts := Findings (ContributionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppContributions.rule_CPP_10_1.contributionCond.any (evalContributionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_10_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual resident in Canada with contributory self-employed earnings" = true ∧
    x.premise "the individual is resident in Canada for the purposes of the Income Tax Act during the year" = true ∧
    x.performed "Every individual who is resident in Canada for the purposes of the Income Tax Act during a year and who has contributory self-employed earnings for the year shall make a base contribution for the year equal to the contribution rate for self-employed persons multiplied by the lesser of (a) the contributory self-employed earnings, minus the amount by which the basic exemption for the year exceeds the aggregate of all amounts deducted as prescribed on account of the basic exemption under section 8 and under a provincial pension plan, and (b) the maximum contributory earnings, minus the salary and wages on which a base contribution has been made for the year and the prescribed-manner provincial amount. The typed formula carries this computation; residence is a condition, and the Income Tax Act residence test itself is not encoded." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_10_1, and_assoc]

end rule_CPP_10_1

namespace rule_CPP_10_1_1

abbrev CaseFacts := Findings (ContributionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppContributions.rule_CPP_10_1_1.contributionCond.any (evalContributionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_10_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual resident in Canada with contributory self-employed earnings" = true ∧
    x.premise "for 2019 and each subsequent year" = true ∧
    x.performed "For 2019 and each subsequent year, the individual shall also make a first additional contribution equal to the first additional contribution rate for self-employed persons multiplied by the lesser of (a) the contributory self-employed earnings minus the amount by which the basic exemption exceeds the aggregate prescribed deductions on account of it under section 8 and a provincial plan, and (b) the maximum contributory earnings minus the salary and wages on which a first additional contribution has been made and the prescribed-manner provincial amount. The typed formula carries this computation." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_10_1_1, and_assoc]

end rule_CPP_10_1_1

namespace rule_CPP_10_1_2

abbrev CaseFacts := Findings (ContributionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppContributions.rule_CPP_10_1_2.contributionCond.any (evalContributionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_10_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual resident in Canada with contributory self-employed earnings" = true ∧
    x.premise "for 2024 and each subsequent year" = true ∧
    x.performed "For 2024 and each subsequent year, the individual shall also make a second additional contribution equal to the second additional contribution rate for self-employed persons multiplied by the amount by which the contributory self-employed earnings, not exceeding the additional maximum pensionable earnings, exceeds the maximum pensionable earnings, minus the salary and wages on which a second additional contribution has been made and the prescribed-manner provincial amount. The typed formula carries this computation." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_10_1_2, and_assoc]

end rule_CPP_10_1_2

namespace rule_CPP_10_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_10_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person who becomes self-employed after employment by a corporation the person controls" = true ∧
    x.invoked "Where a person who is an employee of a corporation the person controls ceases to be employed by it and becomes self-employed in a year, the person may, for the application of subsections (1), (1.1) and (1.2), take the contributory salary and wages paid by the corporation into account as contributory self-employed earnings, and the amounts deducted, remitted or contributed by the corporation in relation to the employee’s and employer’s contributions as contributions by the person in respect of self-employed earnings." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_10_2, and_assoc]

end rule_CPP_10_2

namespace rule_CPP_11_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_11_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who is a member of a certified religious sect or division" = true ∧
    x.defeats "11(2)" = false ∧
    x.defeats "11(5)" = false ∧
    x.candidate "Subject to subsections (2) and (5), section 10 does not apply with respect to any year in respect of an individual who, being a member of a religious sect or division certified by the Minister under subsection (6), elects not to make a contribution with respect to that year. This gate switches off the whole of section 10 for the electing individual and year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_11_1, and_assoc]

end rule_CPP_11_1

namespace rule_CPP_11_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_11_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "An election under subsection (1) shall be made in the prescribed manner and form, commences to have effect, if approved by the Minister, on and from January 1 of the year in which it is filed, and ceases to have effect on January 1 of the year following the day on which a revocation made in prescribed manner is received by the Minister." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_11_2, and_assoc]

end rule_CPP_11_2

namespace rule_CPP_11_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_11_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.invoked "The Minister shall approve an election under subsection (1) where satisfied that the person making it is a member of a certified religious sect or division and has been certified as such a member by a spokesman for the sect or division, and that the spokesman was authorized to certify members and has certified that the sect or division maintains the tenets, teachings and practices referred to in subparagraphs (6)(a)(i) and (ii)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_11_3, and_assoc]

end rule_CPP_11_3

namespace rule_CPP_11_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_11_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Any contribution made by a contributor with respect to a year for which the contributor elects under section 11 not to make a contribution shall, on application, be returned to the contributor." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_11_4, and_assoc]

end rule_CPP_11_4

namespace rule_CPP_11_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_11_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who has revoked an election under section 11" = true ∧
    x.performed "Where an individual who has elected not to make a contribution with respect to any year revokes the election, the individual may not make an election under section 11 with respect to any subsequent year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_11_5, and_assoc]

end rule_CPP_11_5

namespace rule_CPP_11_6

abbrev CaseFacts := Findings (ContributionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppContributions.rule_CPP_11_6.contributionCond.any (evalContributionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_11_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the religious sect is a religious organization that has established tenets and teachings that oppose the acceptance of benefits from any private or public insurance that provides for payments in the event of death, disability, old age or retirement" = true ∧
    x.premise "the religious sect does, as a practice, make provisions for the support of dependent members that are reasonable in view of their general level of living" = true ∧
    x.premise "the sect was in existence in Canada on January 1, 1966" = true ∧
    x.premise "the religious sect has been maintaining the tenets, teachings and practices referred to in subparagraphs (i) and (ii) since January 1, 1966" = true ∧
    x.premise "the religious sect or division thereof has applied to the Minister in prescribed form for certification" = true ∧
    x.invoked "The Minister shall certify a religious sect or division for the purposes of section 11 where satisfied that the sect is a religious organization that has established tenets and teachings opposing acceptance of benefits from private or public insurance providing payments on death, disability, old age or retirement, does as a practice make reasonable provision for the support of dependent members, and was in existence in Canada on January 1, 1966 and has maintained those tenets, teachings and practices since that date, and that the sect or division has applied in prescribed form for certification." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_11_6, and_assoc]

end rule_CPP_11_6

namespace rule_CPP_11_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_11_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The contribution rate for the years 1966 to 1986 is 1.8 percent of contributory salary and wages for employees, 1.8 percent for employers, and 3.6 percent of contributory self-employed earnings for self-employed persons." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_11_1_1, and_assoc]

end rule_CPP_11_1_1

namespace rule_CPP_11_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_11_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The contribution rate for employees, employers and self-employed persons for 1987 and subsequent years is as set out in Schedule 1, as amended from time to time under section 113.1. The Schedule 1 rate table is not part of the section text and is not encoded in this block: the rates enter the typed formulas of sections 8 to 10 as variables, and this is a named gap." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_11_1_2, and_assoc]

end rule_CPP_11_1_2

namespace rule_CPP_11_2R

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_11_2R x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The first additional contribution rate and the second additional contribution rate for employees, employers and self-employed persons for 2019 and subsequent years are as set out in Schedule 2, as amended from time to time under section 113.1. The Schedule 2 rate table is likewise not encoded; the additional rates enter the typed formulas as variables, a named gap." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_11_2R, and_assoc]

end rule_CPP_11_2R

namespace rule_CPP_12_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_12_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "12(1.1)" = false ∧
    x.candidate "The amount of the contributory salary and wages of a person for a year is the person’s income for the year from pensionable employment, computed in accordance with the Income Tax Act, plus any deductions for the year made in computing that income otherwise than under paragraph 8(1)(c) of that Act, but does not include any such income received (a) before the person reaches eighteen years of age, (b) during any month excluded from the contributory period under this Act or a provincial pension plan by reason of disability, (c) after the person reaches sixty-five years of age if a retirement pension is payable under this Act or a provincial plan and, subject to subsection (1.1), the person elects to exclude it, or (d) after the person reaches seventy years of age. The Income Tax Act computation itself is not encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_12_1, and_assoc]

end rule_CPP_12_1

namespace rule_CPP_12_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_12_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "An election referred to in subparagraph (1)(c)(ii) shall be made or revoked in the prescribed form and manner, commences on the first day of the month following the month in which it is made, ceases on the first day of the month following the month in which it is revoked, may be made only once in a year, may not be revoked in the year in which it is made, may not be made in a year in which an election is revoked, and is deemed to be an election in respect of the person’s income from all pensionable employment and in respect of their self-employed earnings." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_12_1_1, and_assoc]

end rule_CPP_12_1_1

namespace rule_CPP_12_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_12_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "If a person does not revoke, in respect of an employer, an election in the prescribed form and manner, the contributory salary and wages referred to in paragraphs 8(1)(a) and (1.1)(a), subsection 8(1.2), paragraphs 9(1)(a) and (1.1)(a) and subsection 9(1.2) do not, for the purposes of those provisions, include income from that employment; but the person may, in respect of that income, make an election under subsection 13(3) and pay the contributions required under section 10 within one year after the person’s balance-due day." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_12_1_2, and_assoc]

end rule_CPP_12_1_2

namespace rule_CPP_12_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_12_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In the case of a person who is a contributor under the Public Service Superannuation Act, there shall be included in computing the person’s contributory salary and wages for a year the amount of the person’s salary, as defined in that Act, that is not otherwise included in computing income for the purposes of the Income Tax Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_12_2, and_assoc]

end rule_CPP_12_2

namespace rule_CPP_12_2_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_12_2_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In the case of an Indian, as defined in the Indian Act, to the extent provided by regulations pursuant to subsection 7(1) and subject to any conditions prescribed by those regulations, there shall be included in computing the person’s contributory salary and wages for a year the amount of income from employment that would otherwise be excepted pursuant to paragraph 6(2)(j.1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_12_2_1, and_assoc]

end rule_CPP_12_2_1

namespace rule_CPP_12_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_12_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A reference in this Act to the contributory salary and wages of a person for a year shall, in relation to any remuneration paid in respect of pensionable employment in a province providing a comprehensive pension plan, be construed as a reference to the person’s income for the year from that employment as computed under the provincial pension plan of that province. The provincial computation itself is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_12_3, and_assoc]

end rule_CPP_12_3

namespace rule_CPP_13_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_13_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The amount of the contributory self-employed earnings of a person for a year is the amount of the self-employed earnings, subject to the proportion rules of paragraphs (a) to (e): paragraph (a) prorates by months for the age, disability and pension-ceasing events it lists, and paragraphs (b) to (e), each stated despite paragraph (a), prorate for the election and revocation events they list. Paragraph (a) is encoded as rule CPP-13-1A with the typed formula; paragraphs (b) to (e) are encoded as rule CPP-13-1B." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_13_1, and_assoc]

end rule_CPP_13_1

namespace rule_CPP_13_1A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_13_1A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For a year in which the person reaches eighteen or seventy years of age, in which their contributory period ends under this Act or a provincial pension plan by reason of disability, or in which a disability pension ceases to be payable, the contributory self-employed earnings are that proportion of the self-employed earnings that the number of months in the year after reaching eighteen or after the disability pension ceases, or before reaching seventy, or the month following the month in which the contributory period ends by reason of disability, is of 12. The typed formula carries the proportion: self-employed earnings multiplied by months over 12." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_13_1A, and_assoc]

end rule_CPP_13_1A

namespace rule_CPP_13_1B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_13_1B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "13(1)(a)" = false ∧
    x.candidate "Despite paragraph (a): for a year in which a retirement pension is payable and the person makes an election to exclude self-employed earnings (paragraph (b)), or revokes such an election (paragraph (c)), or makes or revokes an election referred to in subparagraph 12(1)(c)(ii) (paragraphs (d) and (e)), the contributory self-employed earnings are the proportion of the self-employed earnings that the months in the year before the election is made or deemed made, or after it is revoked or deemed revoked, minus the disability-excluded months (paragraphs (b) and (d)) or the months after reaching seventy years of age (paragraphs (c) and (e)), is of 12. The four branches are carried together in prose; each is the same months-over-12 proportion shape as paragraph (a), with branch-specific month counts that are inputs." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_13_1B, and_assoc]

end rule_CPP_13_1B

namespace rule_CPP_13_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_13_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "An election referred to in paragraph (1)(b) or (c) shall be made or revoked in the prescribed form and manner, may be made only once for a year, may not be revoked for the year for which it is deemed to be made, may not be made for a year for which an election is revoked, is deemed to be made or revoked on the first day of the month referred to in the election or revocation, and may not be made for a year for which the person has income from pensionable employment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_13_1_1, and_assoc]

end rule_CPP_13_1_1

namespace rule_CPP_13_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_13_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of paragraph (1.1)(e), the month referred to in an election or revocation may not be before the month in which the person reaches sixty-five years of age, before the month in which the retirement pension becomes payable, or after the month in which the person reaches seventy years of age." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_13_1_2, and_assoc]

end rule_CPP_13_1_2

namespace rule_CPP_13_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_13_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "13(1)" = false ∧
    x.candidate "Subject to subsection (1), the contributory self-employed earnings of a person do not include earnings for any period described in paragraph 12(1)(a), (b), (c) or (d), or for any year that follows a year for which the person makes an election to exclude self-employed earnings and is not a year for which the person revokes the election." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_13_2, and_assoc]

end rule_CPP_13_2

namespace rule_CPP_13_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_13_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Despite subsection (1), the contributory self-employed earnings of a person for a year for the purposes of subsection 10(1) shall, if the person or their representative makes an election in the prescribed form and manner within one year from June 15 in the following year (or, for an employee refunded under section 38, from the refund day), include any amount by which the lesser of the contributory salary and wages and the maximum pensionable earnings exceeds the aggregate of the salary and wages on which a base contribution has been made (including the prescribed-manner provincial amount) and the lesser of the aggregate prescribed basic-exemption deductions and the basic exemption. The computation is carried in prose: it is the gateway amount for the election, stated here in full, and its inputs are the amounts sections 12, 15 and 17 define." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_13_3, and_assoc]

end rule_CPP_13_3

namespace rule_CPP_13_3_1

abbrev CaseFacts := Findings (ContributionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppContributions.rule_CPP_13_3_1.contributionCond.any (evalContributionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_13_3_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "for 2019 and each subsequent year" = true ∧
    x.candidate "For 2019 and each subsequent year, if a person or their representative makes an election under subsection (3), the contributory self-employed earnings for a year for the purposes of subsection 10(1.1) shall include any amount by which the lesser of the contributory salary and wages and the maximum pensionable earnings exceeds the aggregate of the salary and wages on which a first additional contribution has been made (including the prescribed-manner provincial amount) and the lesser of the aggregate prescribed basic-exemption deductions and the basic exemption. Carried in prose, in parallel with subsection (3)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_13_3_1, and_assoc]

end rule_CPP_13_3_1

namespace rule_CPP_13_3_2

abbrev CaseFacts := Findings (ContributionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppContributions.rule_CPP_13_3_2.contributionCond.any (evalContributionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_13_3_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "for 2024 and each subsequent year" = true ∧
    x.candidate "For 2024 and each subsequent year, if a person or their representative makes an election under subsection (3), the contributory self-employed earnings for a year for the purposes of subsection 10(1.2) shall include any amount by which the lesser of the contributory salary and wages and the additional maximum pensionable earnings exceeds the aggregate of the salary and wages on which first and second additional contributions have been made (including the prescribed-manner provincial amounts), the lesser of the aggregate prescribed basic-exemption deductions and the basic exemption, and the amount calculated under subsection (3) or (3.1), if any. Carried in prose, in parallel with subsection (3)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_13_3_2, and_assoc]

end rule_CPP_13_3_2

namespace rule_CPP_13_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_13_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A reference in this Act to the contributory self-employed earnings of a person for a year shall, in relation to the self-employed earnings of a person who was resident on the last day of the year in a province providing a comprehensive pension plan, be construed as a reference to the person’s self-employed earnings for the year as required to be computed under that provincial pension plan. The provincial computation itself is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_13_4, and_assoc]

end rule_CPP_13_4

namespace rule_CPP_14

abbrev CaseFacts := Findings (ContributionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppContributions.rule_CPP_14.contributionCond.any (evalContributionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_14 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The paragraph (c) amount applies only to the extent provided by regulations and subject to any conditions prescribed by those regulations." = true ∧
    x.candidate "The amount of the self-employed earnings of a person for a year is the aggregate of (a) the person’s income for the year from all businesses (other than a business more than fifty percent of whose gross revenue consisted of rent from land or buildings) carried on by the person, minus all losses sustained in the year in carrying on those businesses, as computed under the Income Tax Act, except income or losses from services described in paragraph 7(1)(d) included in pensionable employment by a regulation made under subsection 7(1) or by a regulation made under a provincial pension plan, (b) the person’s income for the year from employment described in paragraph 7(2)(e) excepted from pensionable employment by a regulation made under subsection 7(2) or by a regulation made under a provincial pension plan, computed under the Income Tax Act, and (c) in the case of an Indian, as defined in the Indian Act, to the extent provided by regulations and subject to any conditions prescribed by those regulations, the person’s income for the year from self-employment on a reserve, as defined in the Indian Act, that is not otherwise included in computing income under the Income Tax Act. The Income Tax Act computations are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_14, and_assoc]

end rule_CPP_14

namespace rule_CPP_14_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_14_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of paragraph 14(a), where a member of a family in a congregation is specified in an election under subsection 143(2) of the Income Tax Act for a year, such part of the total of all amounts allocated to the family under that subsection for the year as may reasonably be regarded as having been derived from a business carried on by the congregation is deemed to be the member’s income, as computed under that Act, from such a business carried on by the member." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_14_1, and_assoc]

end rule_CPP_14_1

namespace rule_CPP_15_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_15_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The amount of a person’s salary and wages on which a base contribution has been made for a year is the greater of the amounts in paragraphs (a) and (b), divided by the contribution rate for employees for the year: (a) the aggregate of all amounts deducted as required from the person’s remuneration on account of the employee’s base contribution for the year under this Act, minus the portion exceeding the amount determined under paragraph 8(2)(a); and (b) the aggregate deducted under this Act or a provincial pension plan, minus the sum of the paragraph 8(2)(b) amount and the excess of that aggregate over the sum of the amounts determined under paragraphs 8(2)(a) and (b). Carried in prose: the final step divides by the contribution rate, a variable, which the typed expression type cannot state." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_15_1, and_assoc]

end rule_CPP_15_1

namespace rule_CPP_15_1_1F

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_15_1_1F x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of subsection 15(1), if an employer has failed to deduct an amount as required on account of the employee’s base contribution for the year and the person has, before June 30 of the following year, notified the Minister of the failure, an amount equal to the amount that should have been deducted is added to the aggregate of amounts deducted as required on account of that contribution." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_15_1_1F, and_assoc]

end rule_CPP_15_1_1F

namespace rule_CPP_15_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_15_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of subsection 8(2) and section 15, if an amount that an employer failed to deduct as required on account of an employee’s base contribution for a year is paid by the employer on account of that contribution, the amount so paid is deemed to have been deducted by the employer on account of that contribution." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_15_2, and_assoc]

end rule_CPP_15_2

namespace rule_CPP_15_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_15_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The amount of a person’s salary and wages on which a first additional contribution has been made for a year is the greater of the amounts in paragraphs (a) and (b), divided by the first additional contribution rate for employees for the year: (a) the aggregate deducted as required on account of the employee’s first additional contribution under this Act, minus the portion exceeding the amount determined under paragraph 8(2)(a.1); and (b) the aggregate deducted under this Act or a provincial pension plan, minus the sum of the paragraph 8(2)(c) amount and the excess of that aggregate over the sum of the amounts determined under paragraphs 8(2)(a.1) and (c). Carried in prose for the same division-by-a-variable reason as section 15." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_15_1_1, and_assoc]

end rule_CPP_15_1_1

namespace rule_CPP_15_1_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_15_1_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of subsection 15.1(1), if an employer has failed to deduct an amount as required on account of the employee’s first additional contribution and the person has, before June 30 of the following year, notified the Minister of the failure, an amount equal to the amount that should have been deducted is added to the aggregate of amounts deducted as required on account of that contribution." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_15_1_1_1, and_assoc]

end rule_CPP_15_1_1_1

namespace rule_CPP_15_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_15_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of subsection 8(2) and section 15.1, if an amount that an employer failed to deduct as required on account of an employee’s first additional contribution for a year is paid by the employer on account of that contribution, the amount so paid is deemed to have been deducted by the employer on account of that contribution." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_15_1_2, and_assoc]

end rule_CPP_15_1_2

namespace rule_CPP_15_2_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_15_2_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The amount of a person’s salary and wages on which a second additional contribution has been made for a year is the product of the ratio referred to in subsection 8(8) multiplied by an amount divided by the second additional contribution rate for employees for the year, where the amount is the aggregate of all amounts deducted as required on account of the employee’s second additional contribution under this Act or a provincial pension plan and the amounts determined under clauses 15(1)(b)(ii)(B) and 15.1(1)(b)(ii)(B), minus the amount determined under subsection 8(2). Carried in prose: it multiplies by one computed ratio and divides by a variable rate, neither of which the typed expression type can state." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_15_2_1, and_assoc]

end rule_CPP_15_2_1

namespace rule_CPP_15_2_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_15_2_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of subsection 15.2(1), if an employer has failed to deduct an amount as required on account of the employee’s second additional contribution and the person has, before June 30 of the following year, notified the Minister of the failure, an amount equal to the amount that should have been deducted is added to the aggregate of amounts deducted as required on account of that contribution." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_15_2_1_1, and_assoc]

end rule_CPP_15_2_1_1

namespace rule_CPP_15_2_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_15_2_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of subsection 8(2) and section 15.2, if an amount that an employer failed to deduct as required on account of an employee’s second additional contribution for a year is paid by the employer on account of that contribution, the amount so paid is deemed to have been deducted by the employer on account of that contribution." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_15_2_2, and_assoc]

end rule_CPP_15_2_2

namespace rule_CPP_15_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_15_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.invoked "If an employer has filed a return in accordance with Part I showing an amount as the salary and wages on which contributions have been made by an employee for a year under this Act, the amount so shown, multiplied by the contribution rate, the first additional contribution rate or the second additional contribution rate, as the case may be, for employees for the year, may, in prescribed circumstances, be substituted for the amount shown in the return as the aggregate of the amounts deducted by that employer on account of the employee’s contributions for the year, in calculating the amount to be determined under subsection 15(1), 15.1(1) or 15.2(1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_15_3, and_assoc]

end rule_CPP_15_3

namespace rule_CPP_16

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_16 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The amount of the maximum contributory earnings of a person for a year is the amount of the person’s maximum pensionable earnings for the year, minus the amount of the person’s basic exemption for the year. The typed formula carries this computation." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_16, and_assoc]

end rule_CPP_16

namespace rule_CPP_17

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_17 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The amount of the maximum pensionable earnings of a person for a year is the amount of the Year’s Maximum Pensionable Earnings, except as paragraphs (a) to (c) provide: paragraph (a) prorates for the age, death, disability and pension-ceasing events it lists (rule CPP-17A), and paragraphs (b) and (c), each stated despite paragraph (a), prorate for the election-made and election-revoked events they list (rule CPP-17B)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_17, and_assoc]

end rule_CPP_17

namespace rule_CPP_17A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_17A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For a year in which the person reaches eighteen or seventy years of age or dies, in which their contributory period ends under this Act or a provincial pension plan by reason of disability, or in which a disability pension ceases to be payable, the maximum pensionable earnings are that proportion of the Year’s Maximum Pensionable Earnings that the number of months in the year after reaching eighteen or after the disability pension ceases, or before reaching seventy, dying, or the month following the end of the contributory period by reason of disability (including, if the person dies, the month of death), is of 12. The typed formula carries the proportion." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_17A, and_assoc]

end rule_CPP_17A

namespace rule_CPP_17B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_17B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "17(a)" = false ∧
    x.candidate "Despite paragraph (a): for a year in which an election referred to in subparagraph 12(1)(c)(ii) is made or one referred to in paragraph 13(1)(b) is deemed to be made (paragraph (b)), or an election referred to in subparagraph 12(1)(c)(ii) is revoked or one referred to in paragraph 13(1)(c) is deemed to be revoked (paragraph (c)), the maximum pensionable earnings are the proportion of the Year’s Maximum Pensionable Earnings that the months in the year before the election is made or deemed made, or after it is revoked or deemed revoked, minus the disability-excluded months (paragraph (b)) or the months after reaching seventy years of age or dying, whichever is earlier (paragraph (c)), is of 12. The two branches are carried together in prose; each is the same months-over-12 proportion shape as paragraph (a), with branch-specific month counts that are inputs." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_17B, and_assoc]

end rule_CPP_17B

namespace rule_CPP_17_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_17_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The amount of the additional maximum pensionable earnings of a person for a year is the amount of the Year’s Additional Maximum Pensionable Earnings, except as paragraphs (a) to (c) provide, in the same structure as section 17: paragraph (a) prorates for the listed age, death and disability events (rule CPP-17.1A), and paragraphs (b) and (c), each stated despite paragraph (a), prorate for the election events (rule CPP-17.1B)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_17_1, and_assoc]

end rule_CPP_17_1

namespace rule_CPP_17_1A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_17_1A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For a year in which the person reaches 18 or 70 years of age or dies, in which their contributory period ends under this Act or a provincial pension plan by reason of disability, or in which a disability pension ceases to be payable, the additional maximum pensionable earnings are that proportion of the Year’s Additional Maximum Pensionable Earnings that the number of months in the year after reaching 18 or after the disability pension ceases, or before reaching 70, dying, or the month following the end of the contributory period by reason of disability (including, if the person dies, the month of death), is of 12. The typed formula carries the proportion." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_17_1A, and_assoc]

end rule_CPP_17_1A

namespace rule_CPP_17_1B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_17_1B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "17.1(a)" = false ∧
    x.candidate "Despite paragraph (a): for a year in which an election referred to in subparagraph 12(1)(c)(ii) is made or one referred to in paragraph 13(1)(b) is deemed to be made (paragraph (b)), or an election referred to in subparagraph 12(1)(c)(ii) is revoked or one referred to in paragraph 13(1)(c) is deemed to be revoked (paragraph (c)), the additional maximum pensionable earnings are the proportion of the Year’s Additional Maximum Pensionable Earnings that the months in the year before the election is made or deemed made, or after it is revoked or deemed revoked, minus the disability-excluded months (paragraph (b)) or the months after reaching 70 years of age or dying, whichever is earlier (paragraph (c)), is of 12. The two branches are carried together in prose, in parallel with paragraph (a)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_17_1B, and_assoc]

end rule_CPP_17_1B

namespace rule_CPP_18_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_18_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "18(2)" = false ∧
    x.candidate "The amount of a Year’s Maximum Pensionable Earnings is (a) for 1987, $25,900; (b) subject to subsection (2), for 1988, the 1987 amount multiplied by the ratio of the average Wage Measure for the twelve months ending June 30, 1987 to the average for the twelve months ending June 30, 1986; and (c) subject to subsection (2), for 1989 and each subsequent year, the preceding year’s amount, calculated without reference to subsections (2) and (3), multiplied by the corresponding ratio for the two preceding twelve-month periods ending June 30. Carried in prose: the Wage Measure averages are published Statistics Canada values, and the ratio is a division by a variable; the 1987 amount carries the amounts entry." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_18_1, and_assoc]

end rule_CPP_18_1

namespace rule_CPP_18_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_18_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Where the amount calculated in accordance with paragraph (1)(b) or (c) for any year is not a multiple of one hundred dollars, the Year’s Maximum Pensionable Earnings for that year is the amount that is the next multiple of one hundred dollars below that amount." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_18_2, and_assoc]

end rule_CPP_18_2

namespace rule_CPP_18_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_18_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Where the amount calculated in accordance with paragraph (1)(b) or (c) in respect of any year is less than the Year’s Maximum Pensionable Earnings for the preceding year, it shall be increased to the amount of the Year’s Maximum Pensionable Earnings for the preceding year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_18_3, and_assoc]

end rule_CPP_18_3

namespace rule_CPP_18_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_18_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The “Wage Measure” for a month is the average weekly wages and salaries of the Industrial Aggregate in Canada for the month as published by Statistics Canada under the authority of the Statistics Act, or, if the Industrial Aggregate ceases to be published, such other measure as is prescribed by regulation for the month as published by Statistics Canada. The published values themselves are not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_18_5, and_assoc]

end rule_CPP_18_5

namespace rule_CPP_18_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_18_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purpose of calculating a Year’s Maximum Pensionable Earnings, where Statistics Canada has published revisions of the Industrial Aggregate or the other measure referred to in paragraph (5)(b) for any month, the most recently published revision prior to the calculation in respect of that month shall be used." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_18_6, and_assoc]

end rule_CPP_18_6

namespace rule_CPP_18_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_18_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Where a new time or content basis is adopted by Statistics Canada in determining the Industrial Aggregate or the other paragraph (5)(b) measure for a month and the adoption would cause a difference of more than one percent between the twelve-month averages calculated on the former and new bases, the average for that twelve-month period calculated on the new basis shall be adjusted by the Minister, on the advice of the Chief Statistician of Canada, to reflect the former basis, and any other averages calculated in determining the Year’s Maximum Pensionable Earnings for the following year shall be adjusted accordingly." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_18_7, and_assoc]

end rule_CPP_18_7

namespace rule_CPP_18_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_18_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Subsection (7) ceases to apply when the Industrial Aggregate or the other paragraph (5)(b) measure for a month has been calculated on the new time or content basis for a period of twenty-four consecutive months ending on June 30 of a year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_18_8, and_assoc]

end rule_CPP_18_8

namespace rule_CPP_18_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_18_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The amount of a Year’s Additional Maximum Pensionable Earnings is (a) for 2024, 1.07 multiplied by the Year’s Maximum Pensionable Earnings for that year, and (b) for 2025 and each subsequent year, 1.14 multiplied by the Year’s Maximum Pensionable Earnings for that year. The two branches are encoded as rules CPP-18.1-1A and CPP-18.1-1B with the typed formulas; subsection (2)’s rounding is rule CPP-18.1-2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_18_1_1, and_assoc]

end rule_CPP_18_1_1

namespace rule_CPP_18_1_1A

abbrev CaseFacts := Findings (ContributionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppContributions.rule_CPP_18_1_1A.contributionCond.any (evalContributionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_18_1_1A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "for the year 2024" = true ∧
    x.candidate "For 2024, the Year’s Additional Maximum Pensionable Earnings is 1.07 multiplied by the Year’s Maximum Pensionable Earnings for that year, subject to the rounding rule of subsection (2). The typed formula carries the multiplication." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_18_1_1A, and_assoc]

end rule_CPP_18_1_1A

namespace rule_CPP_18_1_1B

abbrev CaseFacts := Findings (ContributionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppContributions.rule_CPP_18_1_1B.contributionCond.any (evalContributionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_18_1_1B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "for 2025 and each subsequent year" = true ∧
    x.candidate "For 2025 and each subsequent year, the Year’s Additional Maximum Pensionable Earnings is 1.14 multiplied by the Year’s Maximum Pensionable Earnings for that year, subject to the rounding rule of subsection (2). The typed formula carries the multiplication." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_18_1_1B, and_assoc]

end rule_CPP_18_1_1B

namespace rule_CPP_18_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_18_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "If the amount calculated in accordance with subsection (1) for any year is not a multiple of $100, the Year’s Additional Maximum Pensionable Earnings for that year is the amount that is the next multiple of $100 below that amount." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_18_1_2, and_assoc]

end rule_CPP_18_1_2

namespace rule_CPP_19

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_19 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The amount of the basic exemption of a person for a year is the amount of the Year’s Basic Exemption, except as paragraphs (a) to (d) provide: paragraph (a) prorates for the listed age, death and disability events (rule CPP-19A), paragraphs (b) and (c), each stated despite paragraph (a), prorate for the election events (rule CPP-19B), and paragraph (d), stated despite paragraphs (a) to (c), prorates and adjusts for the year a retirement pension becomes payable (rule CPP-19D)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_19, and_assoc]

end rule_CPP_19

namespace rule_CPP_19A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_19A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For a year in which the person reaches eighteen or seventy years of age or dies, in which their contributory period ends under this Act or a provincial pension plan by reason of disability, or in which a disability pension ceases to be payable, the basic exemption is that proportion of the Year’s Basic Exemption that the number of months in the year after reaching eighteen or after the disability pension ceases, or before reaching seventy, dying, or the month following the end of the contributory period by reason of disability (including, if the person dies, the month of death), is of 12. The typed formula carries the proportion, on the Year’s Basic Exemption amount." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_19A, and_assoc]

end rule_CPP_19A

namespace rule_CPP_19B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_19B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "19(a)" = false ∧
    x.candidate "Despite paragraph (a): for a year in which an election referred to in subparagraph 12(1)(c)(ii) is made or one referred to in paragraph 13(1)(b) is deemed to be made (paragraph (b)), or an election referred to in subparagraph 12(1)(c)(ii) is revoked or one referred to in paragraph 13(1)(c) is deemed to be revoked (paragraph (c)), the basic exemption is the proportion of the Year’s Basic Exemption that the months in the year before the election is made or deemed made, or after it is revoked or deemed revoked, minus the disability-excluded months (paragraph (b)) or the months after reaching seventy years of age or dying, whichever is earlier (paragraph (c)), is of 12. The two branches are carried together in prose, in parallel with paragraph (a)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_19B, and_assoc]

end rule_CPP_19B

namespace rule_CPP_19D

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_19D x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "19(a)" = false ∧
    x.candidate "Despite paragraphs (a) to (c), for a year in which a retirement pension becomes payable to the person under this Act or a provincial pension plan, the basic exemption is the proportion of the Year’s Basic Exemption that the months in the year before the retirement pension becomes payable, minus the disability-excluded months, is of 12, unless the aggregate of the contributory salary and wages and the contributory self-employed earnings exceeds the Year’s Maximum Pensionable Earnings adjusted by that proportion, in which case the basic exemption is increased by the lesser of the two amounts paragraph (d)(i) and (ii) compute. Carried in prose: the increase is a lesser-of over two multi-step products of month counts, which are inputs, and the base proportion is the paragraph (a) shape." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_19D, and_assoc]

end rule_CPP_19D

namespace rule_CPP_20_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_20_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "20(2)" = false ∧
    x.candidate "Subject to subsection (2), the amount of a Year’s Basic Exemption is the highest multiple of $100 that is less than or equal to 10 percent of the Year’s Maximum Pensionable Earnings for the year. Carried in prose: rounding down to a multiple of $100 is a floor-to-multiple operation the typed expression type cannot state." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_20_1, and_assoc]

end rule_CPP_20_1

namespace rule_CPP_20_2

abbrev CaseFacts := Findings (ContributionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppContributions.rule_CPP_20_2.contributionCond.any (evalContributionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_20_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "for each year after 1997" = true ∧
    x.candidate "For each year after 1997 the amount of a Year’s Basic Exemption is $3,500. The typed formula carries the fixed amount." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_20_2, and_assoc]

end rule_CPP_20_2

namespace rule_CPP_21_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_21_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an employer paying remuneration to an employee in pensionable employment" = true ∧
    x.performed "Every employer paying remuneration to an employee employed at any time in pensionable employment shall deduct from that remuneration, as or on account of the employee’s contributions for the year in which the remuneration is paid, any amount determined in accordance with prescribed rules, and shall remit that amount, together with any amount prescribed with respect to the employer’s own required contributions, to the Receiver General at the prescribed time; if at that time the employer is a prescribed person, the remittance shall be made to the account of the Receiver General at a financial institution, as that term would be defined in subsection 190(1) of the Income Tax Act read without its paragraphs (d) and (e). The prescribed rules themselves are in the Regulations and are not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_21_1, and_assoc]

end rule_CPP_21_1

namespace rule_CPP_21_1_1D

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_21_1_1D x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purpose of subsection (1), a prescribed person is deemed to have remitted an amount to the account of the Receiver General at a financial institution if the prescribed person has remitted the amount to the Receiver General at least one day before the day on which the amount is due." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_21_1_1D, and_assoc]

end rule_CPP_21_1_1D

namespace rule_CPP_21_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_21_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an employer who fails to deduct and remit as required" = true ∧
    x.defeats "21(3)" = false ∧
    x.performed "Subject to subsection (3), every employer who fails to deduct and remit an amount from an employee’s remuneration as and when required under subsection (1) is liable to pay to Her Majesty the whole amount that should have been deducted and remitted from the time it should have been deducted." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_21_2, and_assoc]

end rule_CPP_21_2

namespace rule_CPP_21_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_21_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an employer informed by a ruling that no deduction is required" = true ∧
    x.candidate "An employer is not liable for any amount the employer fails to deduct as required from an employee’s remuneration, or for any interest or penalties for that failure, if the employer is informed in writing in a ruling under section 26.1 that the employer is not required to make the deduction, the ruling is not based on information provided by the employer that was incorrect in a material particular, and it is subsequently decided under subsection 27.2(3) or section 28 that the deduction should have been made. This takes the employer so informed out of the subsection (2) liability." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_21_3, and_assoc]

end rule_CPP_21_3

namespace rule_CPP_21_3_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_21_3_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an employer, once a subsequent decision is communicated" = true ∧
    x.performed "Once the decision under subsection 27.2(3) or section 28 is communicated to the employer, the employer is liable without interest or penalties under this Act to pay any contribution required to be paid by the employer with respect to the employee; on payment by the employer of any amount as or on account of that contribution, the employee is deemed to have notified the Minister as required by subsection 15(1.1), 15.1(1.1) or 15.2(1.1) of the employer’s failure to deduct that contribution." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_21_3_1, and_assoc]

end rule_CPP_21_3_1

namespace rule_CPP_21_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_21_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an employer who failed to deduct an amount as required" = true ∧
    x.invoked "An employer who fails to deduct an amount required by subsection (1) from a payment of remuneration may deduct an amount equal to it from any subsequent payment of remuneration made to the employee within 12 months after the payment from which the amount was required to be deducted, but no employer may deduct from a payment of remuneration, in addition to the amount required by subsection (1) to be deducted from it, any amount with respect to more than one such amount previously failed to be deducted." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_21_4, and_assoc]

end rule_CPP_21_4

namespace rule_CPP_21_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_21_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Where an amount has been deducted under subsection (1), it is deemed for all purposes to have been received at that time by the employee to whom the remuneration was payable." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_21_5, and_assoc]

end rule_CPP_21_5

namespace rule_CPP_21_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_21_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an employer who fails to remit on time" = true ∧
    x.performed "Where an employer has failed to remit to the Receiver General an amount the employer was required to remit at the time required, the employer shall pay to the Receiver General interest on that amount at the prescribed rate, computed from the day the employer was required to remit it to the day of remittance." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_21_6, and_assoc]

end rule_CPP_21_6

namespace rule_CPP_21_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_21_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an employer who in a calendar year fails to remit on time" = true ∧
    x.defeats "21(7)(b)" = false ∧
    x.incident "Every employer who in a calendar year fails to remit to the Receiver General an amount required to be remitted at the time required is liable to a penalty of three percent of the amount if it is received on or before the due day but not paid in the manner required, or received no more than three days after it was due; five percent if received more than three and no more than five days after; seven percent if received more than five and no more than seven days after; ten percent if not paid or remitted on or before the seventh day after it was due; and, where at the time of the failure a penalty under this subsection was already payable for the year and the failure was made knowingly or in circumstances amounting to gross negligence, twenty percent of the amount." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_21_7, and_assoc]

end rule_CPP_21_7

namespace rule_CPP_21_01_1

abbrev CaseFacts := Findings (ContributionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppContributions.rule_CPP_21_01_1.contributionCond.any (evalContributionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_21_01_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the amount was deducted for a year after 2015" = true ∧
    x.premise "the excess payment resulted from a clerical, administrative or system error" = true ∧
    x.defeats "21.01(2)" = false ∧
    x.candidate "Subject to subsection (2), an amount deducted by an employer under subsection 21(1) for a year after 2015 in respect of an excess payment paid, as a result of a clerical, administrative or system error, as remuneration to an employee in respect of pensionable employment is deemed not to have been deducted for the purposes of this Act if, before the end of the third year after the calendar year in which the amount was deducted, the employer elects to have section 21.01 apply and the employee has repaid or made an arrangement to repay the employer, the employer has not filed an information return correcting for the excess payment before the election, and any additional conditions specified by the Minister are met." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_21_01_1, and_assoc]

end rule_CPP_21_01_1

namespace rule_CPP_21_01_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_21_01_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of subsection (1), the amount deemed not to have been deducted is the amount that was deducted by the employer or, if the amount determined by the formula A minus B is less, that amount, where A is the aggregate of all amounts deducted by the employer as the employee’s contributions for the year and B is the aggregate of all amounts that would have been deducted as the employee’s contributions for that year had the employer not made the excess payment. The typed formula carries A minus B; the lesser-of comparison with the amount deducted is stated here because the formula result applies only where it is the lesser." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_21_01_2, and_assoc]

end rule_CPP_21_01_2

namespace rule_CPP_21_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_21_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the directors of a corporation that fails to deduct or remit" = true ∧
    x.performed "If an employer that fails to deduct or remit an amount as and when required under subsection 21(1) is a corporation, the persons who were its directors at the time of the failure are jointly and severally or solidarily liable, together with the corporation, to pay to Her Majesty that amount and any interest or penalties relating to it." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_21_1_1, and_assoc]

end rule_CPP_21_1_1

namespace rule_CPP_21_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_21_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Subsections 227.1(2) to (7) of the Income Tax Act apply, with such modifications as the circumstances require, in respect of a director of a corporation referred to in subsection (1). The Income Tax Act provisions themselves are not encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_21_1_2, and_assoc]

end rule_CPP_21_1_2

namespace rule_CPP_21_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_21_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The provisions of this Act respecting the assessment of an employer for an amount payable under this Act and respecting the rights and obligations of an employer so assessed apply in respect of a director in respect of an amount payable by the director under subsection (1) in the same manner and to the same extent as if the director were the employer." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_21_1_3, and_assoc]

end rule_CPP_21_1_3

namespace rule_CPP_22_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_22_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.invoked "The Minister may assess an employer for an amount payable by the employer under this Act, or may re-assess the employer or make additional assessments as the circumstances require; “assessment” in this Act, with reference to action so taken, includes any such re-assessment or additional assessment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_22_1, and_assoc]

end rule_CPP_22_1

namespace rule_CPP_22_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_22_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an employer assessed under section 22" = true ∧
    x.performed "After assessing an employer for an amount payable under this Act, the Minister shall send the employer a notice of assessment, and on that notice being sent the assessment is deemed to be valid and binding, subject to being varied or vacated on appeal under this Act, and the employer is liable to pay to Her Majesty the amount forthwith." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_22_2, and_assoc]

end rule_CPP_22_2

namespace rule_CPP_22_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_22_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Notwithstanding subsections (1) and (2), no assessment, re-assessment or additional assessment of an amount payable by an employer under this Act may be made under section 22 after four years have elapsed from the earliest of the days on or before which any contribution in relation to which the amount is payable should have been paid, unless the employer has made any misrepresentation or committed any fraud in filing a return or supplying information under Part I in relation to it." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_22_3, and_assoc]

end rule_CPP_22_3

namespace rule_CPP_23_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_23_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person with amounts payable under this Act" = true ∧
    x.performed "All contributions, interest, penalties and other amounts payable by a person under this Act are debts due to Her Majesty and recoverable as such in the Federal Court or any other court of competent jurisdiction or in any other manner provided for by this Act." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_23_1, and_assoc]

end rule_CPP_23_1

namespace rule_CPP_23_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_23_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Section 160, subsections 161(11) and 220(3.1), (4) and (5), sections 221.1 and 223 to 224.3, subsections 227(9.1) and (10), sections 229, 236 and 244 (except subsections 244(1) and (4)) and subsections 248(7) and (11) of the Income Tax Act apply, with such modifications as the circumstances require, in relation to all contributions, interest, penalties and other amounts payable by a person under this Act, with the two readings paragraphs (a) and (b) provide. The Income Tax Act provisions themselves are not encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_23_2, and_assoc]

end rule_CPP_23_2

namespace rule_CPP_23_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_23_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Where an employer has deducted an amount from an employee’s remuneration as or on account of a contribution required to be made by the employee but has not remitted it to the Receiver General, the employer is deemed, notwithstanding any security interest (as defined in subsection 224(1.3) of the Income Tax Act) in the amount, to hold the amount separate and apart from the employer’s property and from property held by any secured creditor, in trust for Her Majesty and for payment to Her Majesty in the manner and at the time provided under this Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_23_3, and_assoc]

end rule_CPP_23_3

namespace rule_CPP_23_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_23_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Notwithstanding the Bankruptcy and Insolvency Act (except sections 81.1 and 81.2), any other enactment of Canada, any enactment of a province or any other law, where an amount deemed by subsection (3) to be held in trust for Her Majesty is not paid in the manner and at the time provided under this Act, property of the employer and property held by any secured creditor, equal in value to the amount deemed held in trust, is deemed to be held in trust for Her Majesty separate and apart from the employer’s property from the time the amount was deducted, and to form no part of the employer’s estate or property, and its proceeds shall be paid to the Receiver General in priority to all such security interests." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_23_4, and_assoc]

end rule_CPP_23_4

namespace rule_CPP_23_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_23_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a responsible representative administering another person’s property, business or estate" = true ∧
    x.performed "Every person, other than a trustee in bankruptcy, who is an assignee, liquidator, receiver, receiver-manager, administrator, executor, liquidator of a succession or any other like person (a “responsible representative”), administering, winding-up, controlling or otherwise dealing with a property, business or estate of another person, before distributing any property over which the representative has control in that capacity, shall obtain a certificate from the Minister certifying that all amounts for which any employer is liable under this Act up to and including the date of distribution, and for the payment of which the representative is or can reasonably be expected to become liable in that capacity, have been paid or that security for their payment has been accepted by the Minister." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_23_5, and_assoc]

end rule_CPP_23_5

namespace rule_CPP_23_5_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_23_5_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a responsible representative who distributes without a certificate" = true ∧
    x.performed "Where a responsible representative distributes property over which the representative has control in that capacity without obtaining a certificate under subsection (5) in respect of the amounts referred to in that subsection, the responsible representative is personally liable for the payment of those amounts to the extent of the value of the property distributed, and the Minister may assess the responsible representative in the same manner and with the same effect as an assessment under section 22." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_23_5_1, and_assoc]

end rule_CPP_23_5_1

namespace rule_CPP_23_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_23_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Where an employer has become a bankrupt, the trustee in bankruptcy is deemed to be the agent of the bankrupt for all purposes of this Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_23_6, and_assoc]

end rule_CPP_23_6

namespace rule_CPP_24_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_24_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an employer paying remuneration to an employee in pensionable employment" = true ∧
    x.performed "Every employer paying remuneration to an employee in pensionable employment shall keep records and books of account at the employer’s place of business or residence in Canada, or at such other place as the Minister may designate, in such form and containing such information as will enable any contributions payable under this Act or any contributions or other amounts that should have been deducted or paid to be determined; where an employer has failed to keep adequate records and books of account, the Minister may require the employer to keep such records and books as the Minister may specify, and the employer shall thereafter keep them as so required." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_24_1, and_assoc]

end rule_CPP_24_1

namespace rule_CPP_24_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_24_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an employer required to keep records and books of account" = true ∧
    x.performed "Every employer required by section 24 to keep records and books of account shall retain them, and every account and voucher necessary to verify the information in them, until the expiration of six years from the end of the year in respect of which they are kept, or until written permission for their prior disposal is given by the Minister." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_24_2, and_assoc]

end rule_CPP_24_2

namespace rule_CPP_24_2_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_24_2_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an employer who keeps records electronically" = true ∧
    x.performed "Every employer required by section 24 to keep records who does so electronically shall retain them in an electronically readable format for the retention period referred to in subsection (2)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_24_2_1, and_assoc]

end rule_CPP_24_2_1

namespace rule_CPP_24_2_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_24_2_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an employer or class of employers exempted by the Minister" = true ∧
    x.invoked "The Minister may, on such terms and conditions as are acceptable to the Minister, exempt an employer or a class of employers from the requirement in subsection (2.1) to retain electronic records in an electronically readable format." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_24_2_2, and_assoc]

end rule_CPP_24_2_2

namespace rule_CPP_24_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_24_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an employer whose employee is subject to a ruling or who has made an appeal" = true ∧
    x.performed "If the employer or an employee of the employer is subject to a ruling under section 26.1 or has made an appeal to the Minister under section 27 or 27.1, the employer shall retain every record, book of account, account and voucher necessary for dealing with the ruling or the appeal until the ruling is made or the appeal is disposed of and any further appeal is disposed of or the time for filing a further appeal has expired." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_24_3, and_assoc]

end rule_CPP_24_3

namespace rule_CPP_25_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_25_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 25, “authorized person” means a person authorized by the Minister for the purposes of section 25; “documents” includes money, securities and books, records, letters, telegrams, vouchers, invoices, accounts and statements (financial or otherwise), whether computerized or not; “dwelling-house” means the whole or any part of a building or structure kept or occupied as a permanent or temporary residence, with the inclusions paragraphs (a) and (b) provide; and “judge” means a judge of a superior court having jurisdiction in the province where the matter arises or a judge of the Federal Court. These four terms are local to section 25 and are carried in one rule, as the section states them together." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_25_1, and_assoc]

end rule_CPP_25_1

namespace rule_CPP_25_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_25_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an authorized person" = true ∧
    x.defeats "25(3)" = false ∧
    x.invoked "An authorized person may, at any reasonable time, for any purpose relating to the administration or enforcement of this Act, inspect, audit or examine any document that relates or may relate to the information that is or should be contained in the records or books of account or to the amount of any contribution payable under this Act, and for those purposes may, subject to subsection (3), enter any premises or place where records or books of account are or should be kept, and require the owner, occupant or person in charge to give all reasonable assistance and to answer all proper questions relating to the administration or enforcement of this Act, including attending with the authorized person." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_25_2, and_assoc]

end rule_CPP_25_2

namespace rule_CPP_25_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_25_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an authorized person" = true ∧
    x.performed "Where a premises or place referred to in subsection (2) is a dwelling-house, an authorized person may not enter that dwelling-house without the consent of the occupant except under the authority of a warrant issued under subsection (4)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_25_3, and_assoc]

end rule_CPP_25_3

namespace rule_CPP_25_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_25_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a judge" = true ∧
    x.invoked "Where, on ex parte application by the Minister, a judge is satisfied by information on oath that there are reasonable grounds to believe a dwelling-house is a premises or place referred to in subsection (2), that entry is necessary for a purpose relating to the administration or enforcement of this Act, and that entry has been refused or there are reasonable grounds for believing it will be refused, the judge shall issue a warrant authorizing an authorized person to enter the dwelling-house subject to specified conditions; where the judge is not so satisfied, the judge shall order the occupant to provide reasonable access to documents kept there and make such other order as is appropriate." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_25_4, and_assoc]

end rule_CPP_25_4

namespace rule_CPP_25_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_25_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.defeats "25(6)" = false ∧
    x.invoked "Notwithstanding any other provision of this Act, the Minister may, subject to subsection (6), for any purpose related to the administration or enforcement of this Act, by notice served personally or by registered or certified mail, require that any person provide, within such reasonable time as is stipulated in the notice, any information or additional information, including a return of income or a supplementary return, or any document." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_25_5, and_assoc]

end rule_CPP_25_5

namespace rule_CPP_25_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_25_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.candidate "The Minister shall not impose on any person (a “third party”) a requirement under subsection (5) to provide information or a document relating to one or more unnamed persons unless the Minister first obtains the authorization of a judge under subsection (7). This gate conditions the subsection (5) power where unnamed persons are concerned." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_25_6, and_assoc]

end rule_CPP_25_6

namespace rule_CPP_25_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_25_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a judge" = true ∧
    x.invoked "On ex parte application by the Minister, a judge may, subject to such conditions as the judge considers appropriate, authorize the Minister to impose on a third party a requirement under subsection (5) relating to an unnamed person or a group of unnamed persons, where the judge is satisfied by information on oath that the person or group is ascertainable and that the requirement is made to verify compliance by the person or persons in the group with any duty or obligation under this Act. Subsections (8) to (10) (service of the authorization, review within 15 days, and the judge’s powers on review) are not separately encoded; their substance is named here as a gap inside this rule." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_25_7, and_assoc]

end rule_CPP_25_7

namespace rule_CPP_25_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_25_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a court" = true ∧
    x.invoked "Where a person is found guilty of an offence under subsection 41(2) for failing to comply with a requirement under subsection (5), the court may make such order as it deems proper in order to enforce compliance with the requirement. Subsection (12) (copies as evidence) is encoded as rule CPP-25-12 and subsection (13) (compliance) as rule CPP-25-13." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_25_11, and_assoc]

end rule_CPP_25_11

namespace rule_CPP_25_12

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_25_12 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Where a document is inspected, audited, examined or provided under section 25, the person by whom it is inspected, audited or examined or to whom it is provided, or any officer of the Canada Revenue Agency, may make one or more copies (or, for an electronic document, a print-out), and a document purporting to be certified by the Minister or an authorized person to be such a copy or print-out is evidence of the nature and content of the original document and has the same probative force as the original would have if proven in the ordinary way." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_25_12, and_assoc]

end rule_CPP_25_12

namespace rule_CPP_25_13

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_25_13 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any person" = true ∧
    x.performed "No person shall hinder, molest or interfere with any person doing anything the person is authorized to do by or pursuant to section 25, or prevent or attempt to prevent any person from doing any such thing; and, notwithstanding any other Act or law, every person shall, unless unable to do so, do everything the person is required to do by or pursuant to section 25." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_25_13, and_assoc]

end rule_CPP_25_13

namespace rule_CPP_26_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_26_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any person" = true ∧
    x.performed "No action lies against any person for deducting any sum of money in compliance or intended compliance with this Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_26_1, and_assoc]

end rule_CPP_26_1

namespace rule_CPP_26_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_26_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The receipt of the Minister for an amount deducted by any person as required by or under this Act is a good and sufficient discharge of the liability of any debtor to the debtor’s creditor with respect to the amount, to the extent of the amount referred to in the receipt." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_26_2, and_assoc]

end rule_CPP_26_2

namespace rule_CPP_26_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_26_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Employment and Social Development, an employer, an employee, or a person claiming to be an employer or an employee" = true ∧
    x.invoked "Any of the persons named may request an officer of the Canada Revenue Agency authorized by the Minister of National Revenue to make a ruling on whether an employment is pensionable, how long an employment lasts (including its beginning and end dates), the amount of any earnings from pensionable employment, whether a contribution is payable, the amount of a contribution that is payable, or who is the employer of a person in pensionable employment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_26_1_1, and_assoc]

end rule_CPP_26_1_1

namespace rule_CPP_26_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_26_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person requesting a ruling under section 26.1" = true ∧
    x.performed "The Minister of Employment and Social Development may request a ruling at any time, but a request by any other person must be made before June 30 of the year after the year in respect of which the question relates." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_26_1_2, and_assoc]

end rule_CPP_26_1_2

namespace rule_CPP_26_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_26_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an authorized officer of the Canada Revenue Agency" = true ∧
    x.performed "The authorized officer shall make the ruling within a reasonable time after receiving the request." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_26_1_3, and_assoc]

end rule_CPP_26_1_3

namespace rule_CPP_26_1_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_26_1_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Unless a ruling has been requested with respect to a person in pensionable employment, an amount deducted from the person’s remuneration or paid by an employer as a contribution for the person is deemed to have been deducted or paid in accordance with this Act, and an amount that has not been so deducted or paid is deemed not to have been required to be deducted or paid in accordance with this Act. Both deemings are encoded as edges on this rule." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_26_1_4, and_assoc]

end rule_CPP_26_1_4

namespace rule_CPP_27

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_27 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Employment and Social Development, or any other person concerned" = true ∧
    x.invoked "An appeal to the Minister from a ruling may be made by the Minister of Employment and Social Development at any time, and by any other person concerned within 90 days after the person is notified of the ruling." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_27, and_assoc]

end rule_CPP_27

namespace rule_CPP_27_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_27_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an employer assessed under section 22" = true ∧
    x.invoked "An employer who has been assessed under section 22 may appeal to the Minister for a reconsideration of the assessment, either as to whether an amount should be assessed as payable or as to the amount assessed, within 90 days after being notified of the assessment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_27_1, and_assoc]

end rule_CPP_27_1

namespace rule_CPP_27_2_1

abbrev CaseFacts := Findings (ContributionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppContributions.rule_CPP_27_2_1.contributionCond.any (evalContributionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_27_2_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "an appeal shall be addressed to the Assistant Director of Appeals in a Tax Services Office of the Canada Revenue Agency and delivered or mailed to that office (subsection (2))" = true ∧
    x.performed "Where an appeal is made to the Minister under section 27 or 27.1, the Minister shall notify any person who may be affected by the appeal that the Minister intends to decide it, including the Minister of Employment and Social Development in the case of an appeal of a ruling, and shall give the person an opportunity to provide information and to make representations to protect the person’s interests, as the circumstances require. Subsection (2) (where an appeal is to be sent: the Assistant Director of Appeals in a Tax Services Office of the Canada Revenue Agency) is carried in this rule’s conditions, not as a separate rule." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_27_2_1, and_assoc]

end rule_CPP_27_2_1

namespace rule_CPP_27_2_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_27_2_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "The Minister shall decide an appeal under section 27 or 27.1 within a reasonable time after receiving it and shall notify the affected persons of the decision in any manner the Minister considers adequate." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_27_2_3, and_assoc]

end rule_CPP_27_2_3

namespace rule_CPP_27_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_27_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.defeats "the Minister's authority under Part I" = false ∧
    x.candidate "Nothing in sections 26.1 to 27.2 restricts the authority of the Minister to make a decision under Part I on the Minister’s own initiative or to make an assessment after the date mentioned in subsection 26.1(2). This is a saving of the Minister’s authority, carried as a power with the saving recorded in this statement." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_27_3, and_assoc]

end rule_CPP_27_3

namespace rule_CPP_28_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_28_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person affected by a decision on an appeal to the Minister" = true ∧
    x.invoked "A person affected by a decision on an appeal to the Minister under section 27 or 27.1, or the person’s representative, may, within 90 days after the decision is communicated to the person (or within any longer time the Tax Court of Canada allows on application made within 90 days after those 90 days expire), appeal from the decision to the Tax Court of Canada in accordance with the Tax Court of Canada Act and its rules. Subsections (1.1) and (1.2) (communication of the decision, and the application of section 167 of the Income Tax Act to extension applications) are carried in this statement, not as separate rules." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_28_1, and_assoc]

end rule_CPP_28_1

namespace rule_CPP_28_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_28_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Tax Court of Canada" = true ∧
    x.defeats "written reasons" = false ∧
    x.invoked "On an appeal under section 28, the Tax Court of Canada may vacate, confirm or vary a decision on an appeal under section 27 or an assessment that is the subject of an appeal under section 27.1 or, in the case of an appeal under section 27.1, may refer the matter back to the Minister for reconsideration and reassessment, and shall without delay notify the parties in writing of its decision and give reasons for it (which, except where the Court deems it advisable in a particular case, need not be in writing)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_28_2, and_assoc]

end rule_CPP_28_2

namespace rule_CPP_29_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_29_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister and the Tax Court of Canada" = true ∧
    x.invoked "The authority of the Minister or the Tax Court of Canada to decide an appeal under section 27, 27.1 or 28 includes the authority to decide any question of fact or law necessary to be decided in the course of the appeal and to decide whether a person is or may be affected by the decision." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_29_1, and_assoc]

end rule_CPP_29_1

namespace rule_CPP_29_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_29_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "this Act" = false ∧
    x.candidate "Except as otherwise provided in this Act, the decision of the Minister or the Tax Court of Canada on an appeal under section 27, 27.1 or 28, and a ruling of an authorized officer under section 26.1, is final and binding for all purposes of this Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_29_2, and_assoc]

end rule_CPP_29_2

namespace rule_CPP_29_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_29_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Tax Court of Canada" = true ∧
    x.performed "If, on an appeal to the Tax Court of Canada from a decision of the Minister, a person affected by the decision is requested by the Court to attend before it on the consideration of the appeal and so attends, the person shall be paid such travel and other allowances, including compensation for loss of remunerative time, as are approved by the Treasury Board." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_29_3, and_assoc]

end rule_CPP_29_3

namespace rule_CPP_30_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_30_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person required to make a contribution in respect of self-employed earnings" = true ∧
    x.performed "Where a person is required to make a contribution for a year in respect of self-employed earnings, a return of the person’s self-employed earnings for the year shall, without notice or demand, be filed with the Minister in the prescribed form and manner and containing the prescribed information, by that person (or, if the person is unable for any reason to file it, by their representative), on or before the day on or before which the person’s return of income under Part I of the Income Tax Act is required by that Part to be filed, or would be so required if tax under that Part were payable for the year." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_30_1, and_assoc]

end rule_CPP_30_1

namespace rule_CPP_30_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_30_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person, on demand from the Minister" = true ∧
    x.performed "Whether or not a person is liable to make a contribution for a year in respect of self-employed earnings and whether or not a return has been filed under subsection (1), every person shall, on demand from the Minister served personally or by registered letter, file with the Minister, in prescribed form and containing prescribed information, within such reasonable time as may be stipulated in the demand, a return of the person’s self-employed earnings for the year designated in the demand." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_30_2, and_assoc]

end rule_CPP_30_2

namespace rule_CPP_30_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_30_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trustee in bankruptcy, assignee, liquidator or other person administering another’s affairs" = true ∧
    x.performed "Every trustee in bankruptcy, assignee, liquidator, curator, receiver, trustee or committee, and every agent or other person administering, managing, winding-up, controlling or otherwise dealing with the property, business, estate or income of a person who has not filed a return of self-employed earnings for a year as required by section 30, shall file with the Minister a return in prescribed form of that person’s self-employed earnings for the year." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_30_3, and_assoc]

end rule_CPP_30_3

namespace rule_CPP_30_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_30_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person filing a return of self-employed earnings" = true ∧
    x.performed "The prescribed information to be contained in any return of self-employed earnings for a year required by section 30 shall identify the province in which the person was resident on the last day of that year." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_30_4, and_assoc]

end rule_CPP_30_4

namespace rule_CPP_30_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_30_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The amount of any contribution required by this Act to be made by a person for a year in respect of the person’s self-employed earnings is deemed to be zero where the return of those earnings required by section 30 is not filed with the Minister before the day that is four years after the day on or before which the return is required by subsection (1) to be filed, and the Minister does not assess the contribution before the end of those four years." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_30_5, and_assoc]

end rule_CPP_30_5

namespace rule_CPP_31

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_31 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person required by section 30 to file a return" = true ∧
    x.performed "Every person who is required by section 30 to file a return of the person’s self-employed earnings shall in the return estimate the amount of the contributions to be made by the person in respect of those earnings." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_31, and_assoc]

end rule_CPP_31

namespace rule_CPP_32

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_32 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "The Minister shall, with all due dispatch, examine each return of self-employed earnings and assess the contributions for the year in respect of those earnings and the interest and penalties, if any, payable, and, after the examination, shall send a notice of assessment to the person by whom the return was filed." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_32, and_assoc]

end rule_CPP_32

namespace rule_CPP_33_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_33_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person required to make contributions in respect of self-employed earnings" = true ∧
    x.performed "If the amount of the contributions required to be made by a person for a year in respect of the person’s self-employed earnings is $40 or less, or the person is not required by section 155 or 156 of the Income Tax Act to pay instalments for that year in respect of income tax, the person shall, on or before the person’s balance-due day for the year, pay to the Receiver General the whole amount of the contributions." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_33_1, and_assoc]

end rule_CPP_33_1

namespace rule_CPP_33_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_33_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a farmer or fisher to whom section 155 of the Income Tax Act applies" = true ∧
    x.performed "Every person to whom section 155 of the Income Tax Act applies, other than a person to whom subsection (1) applies, shall pay to the Receiver General on or before December 31 in each year, two thirds of the contributions required to be made by the person for the year in respect of self-employed earnings, as estimated by the person, or two thirds of the contributions required in respect of the person’s self-employed earnings for the preceding year. The typed formula carries the estimated-contributions branch; the preceding-year branch substitutes that amount for the same two-thirds rate." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_33_2, and_assoc]

end rule_CPP_33_2

namespace rule_CPP_33_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_33_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person required to make contributions in respect of self-employed earnings, other than a person to whom subsection (1) or (2) applies" = true ∧
    x.performed "Every such person shall pay to the Receiver General in respect of each year, on or before March 15, June 15, September 15 and December 15 in the year, an amount equal to one quarter of the contributions required for the year in respect of self-employed earnings, as estimated by the person, or of the contributions required for the preceding year (paragraph (a)); or, under paragraph (b), one quarter of the second preceding year’s contributions on March 15 and June 15, and on September 15 and December 15 one half of the amount, if any, by which the preceding year’s contributions exceed one half of the second preceding year’s contributions. The typed formula carries the paragraph (a)(i) estimated branch." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_33_3, and_assoc]

end rule_CPP_33_3

namespace rule_CPP_33_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_33_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person referred to in subsection 33(2) or (3)" = true ∧
    x.performed "A person referred to in subsection (2) or (3) shall also pay to the Receiver General, on or before the person’s balance-due day for the year, the remainder of the contributions as estimated under section 31; however, paragraphs (2)(a) and (b) and (3)(a) and (b) do not require the payment of any amount in respect of the person that would otherwise become due after the person’s death." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_33_4, and_assoc]

end rule_CPP_33_4

namespace rule_CPP_34_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_34_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person who pays less than the contributions required in respect of self-employed earnings" = true ∧
    x.performed "If the amount paid by a person on or before the person’s balance-due day for a year on account of contributions required to be made in respect of self-employed earnings is less than the amount of the contributions required, interest at a prescribed rate per annum is payable by the person on the difference between those amounts from the balance-due day for the year to the day of payment." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_34_1, and_assoc]

end rule_CPP_34_1

namespace rule_CPP_34_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_34_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person who fails to pay an instalment of contributions as required by section 33" = true ∧
    x.performed "In addition to any interest payable under subsection (1), if a person required by section 33 to pay a part or instalment of the contributions required in respect of self-employed earnings has failed to pay all or any part of them as required, the person shall, on payment of the amount failed to be paid, pay interest on the amount at a prescribed rate per annum from the day on or before which the person was required to make the payment to the day of payment or the beginning of the period in respect of which the person is liable to pay interest on the amount under subsection (1), whichever is the earlier." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_34_2, and_assoc]

end rule_CPP_34_2

namespace rule_CPP_34_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_34_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of subsection (2), if a person is required by subsection 33(2) to pay a part or instalment of the contributions required in respect of self-employed earnings, the person is deemed to have been liable to pay on or before the day referred to in subsection 33(2) a part or instalment equal to the least of (a) the contributions required for the year in respect of self-employed earnings, minus $40, (b) the contributions required for the preceding year, and (c) the amount stated to be the instalment payable for the year in the notice, if any, sent by the Minister. The typed formula carries the least-of computation." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_34_3, and_assoc]

end rule_CPP_34_3

namespace rule_CPP_34_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_34_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of subsection (2), if a person is required by subsection 33(3) to pay a part or instalment of the contributions required in respect of self-employed earnings, the person is deemed to have been liable to pay on or before each day referred to in subsection 33(3) a part or instalment equal to whichever of (a) the contributions required for the year, minus $40, (b) the contributions required for the preceding year, (c) the amounts determined under paragraph 33(3)(b) for the year, and (d) the amounts stated to be instalments payable for the year in the Minister’s notices, if any, gives rise to the least total amount of such parts or instalments required to be paid by that day. The least-total comparison is carried in prose: branch (c) is a schedule of amounts that differ by day, not a single amount, so no typed formula is stated." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_34_4, and_assoc]

end rule_CPP_34_4

namespace rule_CPP_35_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_35_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person who fails to file a return of self-employed earnings as and when required by section 30" = true ∧
    x.defeats "penalty under subsection 162(1) or (2) of the Income Tax Act" = false ∧
    x.incident "Every person who fails to file a return of self-employed earnings for a year as and when required by section 30 is liable to a penalty of 5 percent of the part of the amount of the contributions required to be made for the year in respect of the contributions that remained unpaid at the expiration of the time the return was required to be filed, except that, if the person is liable to a penalty under subsection 162(1) or (2) of the Income Tax Act in respect of the year, the Minister may reduce the penalty under this section or may remit it in whole or in part." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_35_1, and_assoc]

end rule_CPP_35_1

namespace rule_CPP_35_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_35_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person who fails to file a return as required by subsection 30(3)" = true ∧
    x.incident "Every person who fails to file a return as required by subsection 30(3) is liable to a penalty of five dollars for each day of default, but not exceeding in all fifty dollars." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_35_2, and_assoc]

end rule_CPP_35_2

namespace rule_CPP_36

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_36 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "this Part" = false ∧
    x.defeats "regulation" = false ∧
    x.candidate "Subject to Part I and except as otherwise provided by regulation, the provisions of Divisions I and J of Part I of the Income Tax Act with respect to payment of tax, assessments, objections to assessments, appeals, interest, penalties and excess refunds, and the provisions of Part XV of that Act (except section 221) and subsections 248(7) and (11) of that Act, apply, with any modifications the circumstances require, in relation to any amount paid or payable as or on account of the contributions for a year in respect of self-employed earnings as though that amount were an amount paid or payable as or on account of tax under that Act. The Income Tax Act provisions themselves are not encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_36, and_assoc]

end rule_CPP_36

namespace rule_CPP_37

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_37 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "If a payment is made by a person to the Minister on account of taxes specified in section 228 of the Income Tax Act and of contributions under this Act in respect of self-employed earnings, despite any direction by the person making the payment as to its application, the part of the payment that would be applied under that section in payment of tax under the Income Tax Act shall be applied in payment of the contributions under this Act and is deemed to be a payment on account of those contributions, and to the extent of the amount so applied shall not discharge liability for tax under the Income Tax Act; any amount then remaining shall be applied in payment of tax under that Act and shall discharge the person’s liability for that tax to the extent of that amount." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_37, and_assoc]

end rule_CPP_37

namespace rule_CPP_38_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_38_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "If an overpayment has been made by an employee on account of the employee’s contributions under this Act for a year, the Minister must, if application in writing is made by the employee not later than four years (or, in the case of an employee who, in respect of a disability pension, is notified after September 1, 2010 of one of the decisions the subsection lists, 10 years) after the end of the year, refund to the employee the amount of the overpayment." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_38_1, and_assoc]

end rule_CPP_38_1

namespace rule_CPP_38_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_38_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "If an amount on account of contributions is deducted from an employee’s remuneration or paid by an employer with respect to an employee, and it is decided on an appeal under section 27, 27.1 or 28 that the amount exceeds the amount required by this Act to be deducted or paid, the Minister shall refund the excess if the employee or employer applies for it in writing not later than 30 days after the decision is communicated to the employee or employer, as the case may be." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_38_2, and_assoc]

end rule_CPP_38_2

namespace rule_CPP_38_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_38_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.invoked "Despite anything in Part I, if an employee applies to the Minister and satisfies the Minister that, for any year, the amount deducted from the employee’s remuneration exceeds the contributions for the year required of the employee under section 8, the Minister may refund the amount of the excess; the application must be made within four years (or 10 years in the disability-pension notification case the subsection describes) after the end of the year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_38_3, and_assoc]

end rule_CPP_38_3

namespace rule_CPP_38_3_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_38_3_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.defeats "38(3.2)" = false ∧
    x.invoked "Subject to subsection (3.2) but despite any other provision of Part I, if an employer applies to the Minister and satisfies the Minister that, for any year, the amount remitted by the employer as the employer’s contributions with respect to an employee exceeds the contributions for the year required of the employer under section 9 with respect to the employee, the Minister may refund the amount of the excess; the application must be made within four years after the end of the year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_38_3_1, and_assoc]

end rule_CPP_38_3_1

namespace rule_CPP_38_3_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_38_3_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "No refund may be made of any contribution required to be made as an employer’s contribution under section 9." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_38_3_2, and_assoc]

end rule_CPP_38_3_2

namespace rule_CPP_38_3_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_38_3_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.invoked "If an amount remitted by an employer is deemed under section 21.01 not to have been deducted, the Minister may refund that amount to the employer if the employer applies for the refund within four years after the end of the year for which the amount was remitted." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_38_3_3, and_assoc]

end rule_CPP_38_3_3

namespace rule_CPP_38_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_38_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "If a person has paid, on account of the contributions required to be made in respect of self-employed earnings, an amount in excess of the contributions, the Minister may refund the excess on sending the notice of assessment, without any application, and must make such a refund after sending the notice of assessment if application is made in writing by the contributor not later than four years (or 10 years in the disability-pension notification case the subsection describes) after the end of the year." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_38_4, and_assoc]

end rule_CPP_38_4

namespace rule_CPP_38_4_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_38_4_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.invoked "Where an amount on account of a contribution is paid by a person in respect of self-employed earnings or is deducted from an employee’s remuneration and the Minister determines, taking into consideration an amendment made under section 97 to the Record of Earnings, that the amount paid or deducted is in excess of the amount required by this Act to be paid or deducted, the Minister may refund the excess. Section 97 and the Record of Earnings are in Part II and are not encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_38_4_1, and_assoc]

end rule_CPP_38_4_1

namespace rule_CPP_38_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_38_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an employee from whom an excess refund is recovered" = true ∧
    x.performed "If an application under section 38 has been made for a refund of an amount deducted on account of an employee’s contributions for a year and, whether on the basis of incorrect or incomplete information in the application or otherwise, the Minister has refunded an amount to the employee, or applied an amount to a liability of the employee to Her Majesty in right of Canada, in excess of the amount that should have been refunded or applied, the amount of the excess may be recovered at any time from the employee as a debt due to Her Majesty." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_38_5, and_assoc]

end rule_CPP_38_5

namespace rule_CPP_38_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_38_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.invoked "Instead of making a refund that might otherwise be made under section 38, the Minister may, where the person to whom the refund is payable is liable or about to become liable to make any payment to Her Majesty in right of Canada, apply the amount of the refund to that liability and notify the person of that action." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_38_6, and_assoc]

end rule_CPP_38_6

namespace rule_CPP_38_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_38_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "If an amount in respect of an overpayment is refunded or applied under this Act to any other liability, interest shall be paid or applied on the amount at a prescribed rate per annum under the circumstances and for the periods determined as prescribed, except that no interest shall be paid or applied if the amount of the interest is less than one dollar, and no interest shall be paid or applied on an amount refundable under subsection (4.1). Subsection (8) (non-application of subsection (7) to subsection (3.3) amounts) is encoded as rule CPP-38-8." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_38_7, and_assoc]

end rule_CPP_38_7

namespace rule_CPP_38_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_38_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "38(7)" = false ∧
    x.candidate "Subsection (7) does not apply in respect of an amount referred to in subsection (3.3) that is refunded or applied under this Act to any other liability. This is an exception edge on subsection (7)’s interest duty, carried as an exemption, the kind for a provision that takes a class out of another rule’s reach." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_38_8, and_assoc]

end rule_CPP_38_8

namespace rule_CPP_39_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_39_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.invoked "Despite anything in this Act, if an overpayment has been made by an employee on account of the employee’s contributions for a year under this Act, the Minister may, in accordance with any agreement entered into with the approval of the Governor in Council with the appropriate authority of a province having the administration of the provincial pension plan referred to in subsection 8(2), if application in writing is made by the employee not later than four years after the end of the year, refund to the employee the whole amount of the excess referred to in that subsection, in which case the whole of that amount is deemed to be an overpayment made by the employee on account of the employee’s contributions for that year under this Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_39_1, and_assoc]

end rule_CPP_39_1

namespace rule_CPP_39_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_39_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "If, in accordance with an agreement entered into under subsection (1), the appropriate authority of a province has refunded to an employee the whole amount of the excess referred to in subsection 8(2), the whole of that amount is deemed to be an overpayment made by the employee on account of the employee’s contributions for that year under the provincial pension plan referred to in that subsection. This provision preserves the provincial plan’s treatment of the refunded amount; it is carried as a saving with a deeming edge, and the saving character is recorded in this statement." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_39_2, and_assoc]

end rule_CPP_39_2

namespace rule_CPP_39_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_39_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister and the Governor in Council" = true ∧
    x.invoked "Any agreement entered into under subsection (1) may provide for the making of any financial adjustments required to be made by reason of payments made to employees in accordance with the agreement, and for the crediting or charging of the amount of those adjustments to the Canada Pension Plan Account or the Additional Canada Pension Plan Account, as the case may be." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_39_3, and_assoc]

end rule_CPP_39_3

namespace rule_CPP_40_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_40_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.invoked "The Governor in Council may make regulations for the purposes listed in paragraphs (a) to (k): prescribing anything Part I is to prescribe, requiring information returns and copies, prescribing a penalty not exceeding ten dollars a day for each day of default and not exceeding in all two hundred and fifty dollars for failing to comply with a regulation under paragraph (b) or (c), defining the expressions listed in paragraph (e) for the purposes of this Act, respecting the application of employer provisions to persons who pay remuneration and their right of recovery, specifying the circumstances in which a person is deemed to be or not to be a member of the Canadian Forces or the RCMP for paragraph 6(2)(g), authorizing agreements for paragraph 6(2)(h) or 7(1)(e) or (f), regulating the procedure for the Minister’s determinations under Part I, respecting the terms and conditions of refunds under agreements under subsection 39(1), and generally for carrying out the purposes and provisions of Part I." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_40_1, and_assoc]

end rule_CPP_40_1

namespace rule_CPP_40_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_40_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A regulation made under paragraph (1)(a) prescribing rules referred to in subsection 21(1) has effect from the day it is published in the Canada Gazette or from such earlier or later day as may be specified in the regulation." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_40_3, and_assoc]

end rule_CPP_40_3

namespace rule_CPP_40_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_40_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Any agreement for giving effect to the provisions of paragraph 6(2)(h) or 7(1)(f) entered into by the Minister pursuant to regulations made under paragraph (1)(h) has effect with reference to a period before it was entered into if the agreement provides for that effect." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_40_4, and_assoc]

end rule_CPP_40_4

namespace rule_CPP_41_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_41_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an employer who fails to comply with subsection 21(1) or 23(3)" = true ∧
    x.incident "Every employer who fails to comply with subsection 21(1) or 23(3) is guilty of an offence and, in addition to any penalty otherwise provided, is liable on summary conviction to a fine not exceeding five thousand dollars, or to both that fine and imprisonment for a term not exceeding six months." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_41_1, and_assoc]

end rule_CPP_41_1

namespace rule_CPP_41_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_41_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person who fails to comply with or contravenes section 24 or 25" = true ∧
    x.incident "Every person who fails to comply with or contravenes section 24 or 25 is guilty of an offence punishable on summary conviction." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_41_2, and_assoc]

end rule_CPP_41_2

namespace rule_CPP_41_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_41_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person who fails to comply with or contravenes section 30 or a regulation under paragraph 40(1)(b) or (c)" = true ∧
    x.incident "Every such person is guilty of an offence and, in addition to any penalty otherwise provided, is liable on summary conviction to a fine of not less than twenty-five dollars a day for each day of default, but not exceeding in all one thousand dollars." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_41_3, and_assoc]

end rule_CPP_41_3

namespace rule_CPP_41_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_41_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person who commits a paragraph 41(4)(a) to (e) offence" = true ∧
    x.incident "Every person who makes, or participates in, assents to or acquiesces in the making of, false or deceptive statements in a return, certificate, statement or answer filed or made as required by or under Part I or a regulation; who, to evade payment of a contribution imposed by this Act, destroys, alters, mutilates, secretes or otherwise disposes of an employer’s records or books of account; who makes or assents to false or deceptive entries, or omits a material particular, in an employer’s records or books of account; who wilfully evades or attempts to evade compliance with this Act or payment of contributions imposed by it; or who conspires to commit any of those offences, is guilty of an offence and, in addition to any penalty otherwise provided, is liable on summary conviction to a fine of not less than twenty-five dollars and not more than five thousand dollars plus, in an appropriate case, an amount not exceeding double the amount of the contribution that should have been shown to be payable or that was sought to be evaded, or to both that fine and imprisonment for a term not exceeding six months." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_41_4, and_assoc]

end rule_CPP_41_4

namespace rule_CPP_41_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_41_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "21(7)" = false ∧
    x.defeats "regulation made under section 40" = false ∧
    x.candidate "Where a person has been convicted under section 41 of failing to comply with subsection 21(1) or a regulation made under paragraph 40(1)(b) or (c), the person is not liable to pay any penalty imposed under section 21 or under any regulation made under section 40 for the same failure unless the person was assessed for that penalty, or that penalty was demanded from the person, before the information or complaint giving rise to the conviction was laid or made. This saving preserves the person from the duplicate penalty, and is carried as a saving with an exception edge on the penalty provisions." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_41_5, and_assoc]

end rule_CPP_41_5

namespace rule_CPP_41_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppContributions.rule_CPP_41_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "the Minister" = false ∧
    x.candidate "An information or complaint under section 41 may be laid or made by any officer of the Canada Revenue Agency, a member of the Royal Canadian Mounted Police or any person authorized by the Minister; where an information or complaint purports to have been laid or made under section 41, it is deemed to have been laid or made by a person authorized by the Minister and shall not be called in question for lack of authority of the informant or complainant except by the Minister or a person acting for the Minister or Her Majesty." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppContributions.rule_CPP_41_6, and_assoc]

end rule_CPP_41_6

end CaLaw.Semantics.NextOtherCppContributions
