import CaLaw.Rules.CppAdminCore
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherCppAdminCore
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_CPP_91_ADD

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_91_ADD x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Definition for Part III, additional Canada Pension Plan: the part of the Canada Pension Plan relating to the portions of benefits referred to in paragraphs 46(1)(b) and (c), subparagraphs 56(1)(b)(ii) and (iii), clauses 58(1)(a)(ii)(B) and (C) and (a.1)(ii)(B) and (C), subparagraphs 58(1)(b)(ii) and (iii) and subsections 59.1(3) and (5), and all contributions in respect of those portions of benefits. The benefit provisions named are encoded in the cpp-retirement, cpp-disability, cpp-survivor-death and cpp-post-retirement-sharing blocks, used here by reference." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_91_ADD, and_assoc]

end rule_CPP_91_ADD

namespace rule_CPP_91_BASE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_91_BASE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Definition for Part III, base Canada Pension Plan: the part of the Canada Pension Plan relating to benefits and contributions under this Act, other than the portions of those benefits and contributions that are included in the additional Canada Pension Plan." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_91_BASE, and_assoc]

end rule_CPP_91_BASE

namespace rule_CPP_91_IB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_91_IB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Definition for Part III, Investment Board: the Canada Pension Plan Investment Board established by section 3 of the Canada Pension Plan Investment Board Act (that Act is a named gap, not encoded in any block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_91_IB, and_assoc]

end rule_CPP_91_IB

namespace rule_CPP_91_MIN

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_91_MIN x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Definition, Minister: in Part III, the Minister of Employment and Social Development." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_91_MIN, and_assoc]

end rule_CPP_91_MIN

namespace rule_CPP_92_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_92_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Administration of the Act: the Minister has the control and direction of the administration of this Act other than Part I (Part I is administered by the Minister of National Revenue under s. 92(2))." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_92_1, and_assoc]

end rule_CPP_92_1

namespace rule_CPP_92_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_92_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.performed "Duties of the Minister of National Revenue: the Minister of National Revenue has the control and direction of the administration of Part I and shall from time to time each year report to the Minister (a) the information obtained under this Act on the earnings and contributions of any contributor that the Minister requires to calculate the unadjusted pensionable earnings to be shown in the Record of Earnings under s. 95 and to identify contributors' unadjusted pensionable earnings from Part I returns, (b) the information on any person's earnings that the Minister requires to determine a benefit amount or a financial adjustment under a s. 80(1) agreement (s. 80 agreements belong to cpp-admin-finance, a named gap for this block), and (c) the statistical and other general information necessary for the administration of this Act, including actuarial and other studies of its operation." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_92_2, and_assoc]

end rule_CPP_92_2

namespace rule_CPP_92_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_92_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.invoked "Information for policy work: despite any other Act or law, the Minister of National Revenue or a person they designate may make available to the Minister a report providing information that is necessary for the purpose of policy analysis, research or evaluation related to the administration of this Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_92_3, and_assoc]

end rule_CPP_92_3

namespace rule_CPP_93

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_93 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Public Works and Government Services" = true ∧
    x.performed "Assistance from Public Works: the Minister of Public Works and Government Services shall furnish the Minister with such assistance in the administration of this Act as the Governor in Council may direct." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_93, and_assoc]

end rule_CPP_93

namespace rule_CPP_94

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_94 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Canada Employment Insurance Commission" = true ∧
    x.performed "Assistance from the Commission: the Canada Employment Insurance Commission shall furnish the Minister and the Minister of National Revenue with such assistance in the administration of this Act as the Governor in Council may direct." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_94, and_assoc]

end rule_CPP_94

namespace rule_CPP_95

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_95 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Record of Earnings: the Minister shall cause to be established the records known as the Record of Earnings, of information obtained under this Act on contributors' earnings and contributions, including information obtained under a s. 105 agreement, as are necessary to permit (a) the determination of any benefit payable under this Act, (b) the calculation of any financial adjustment required under a s. 80(1) agreement (a named gap for this block), and (c) the identification of contributors' unadjusted pensionable earnings from Part I returns." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_95, and_assoc]

end rule_CPP_95

namespace rule_CPP_96_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_96_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every contributor" = true ∧
    x.premise "To obtain the statement, the contributor applies in the prescribed manner" = true ∧
    x.premise "To request reconsideration, the contributor is dissatisfied with the statement" = true ∧
    x.defeats "105" = false ∧
    x.invoked "Statement of earnings and reconsideration: subject to the provisions of any agreement entered into under s. 105, every contributor may require the Minister, by application made in the prescribed manner, to furnish or make available a statement of the unadjusted pensionable earnings shown to the contributor's account in the Record of Earnings, and a contributor who is not satisfied with the statement may request that it be reconsidered by the Minister (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_96_1, and_assoc]

end rule_CPP_96_1

namespace rule_CPP_96_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_96_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Appeal machinery for a s. 96 request: sections 81 and 82 apply with any modifications that the circumstances require to a request made under s. 96(1) as though it were an application for a benefit. Sections 81 and 82 are outside the encoded scope of this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_96_2, and_assoc]

end rule_CPP_96_2

namespace rule_CPP_97_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_97_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Four years have elapsed from the end of the year in which the entry was made" = true ∧
    x.defeats "97" = false ∧
    x.defeats "97(2)" = false ∧
    x.defeats "97(2.1)" = false ∧
    x.defeats "97(3)" = false ∧
    x.candidate "Entry presumed accurate: notwithstanding s. 96, except as provided in s. 97, any entry in the Record of Earnings relating to a contributor's earnings or a contribution shall be conclusively presumed to be accurate and may not be called into question after four years have elapsed from the end of the year in which the entry was made (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_97_1, and_assoc]

end rule_CPP_97_1

namespace rule_CPP_97_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_97_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "It appears to the Minister that the unadjusted pensionable earnings shown to the contributor's account are less than the amount that should be shown" = true ∧
    x.invoked "Rectification where earnings are understated: if, from information furnished by or obtained from the records of an employer, a former employer, an employee, a former employee or a person required to contribute on self-employed earnings after the s. 97(1) time, or for any other reason, it appears to the Minister that the unadjusted pensionable earnings shown in the Record of Earnings to a contributor's account are less than the amount that should be shown, the Minister may cause the Record of Earnings to be rectified to show the amount that should be shown." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_97_2, and_assoc]

end rule_CPP_97_2

namespace rule_CPP_97_2p1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_97_2p1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Information furnished under a paragraph 105(1)(a) agreement shows the amount relates to a contribution under the provincial pension plan instead of this Act" = true ∧
    x.invoked "Removal of an entry that belongs to a provincial plan: if, from information furnished under an agreement referred to in paragraph 105(1)(a), it appears to the Minister that an amount shown in the Record of Earnings to a person's account as a contribution under this Act relates instead to a contribution under the provincial pension plan of that province, the Minister may, at any time after that information is furnished, authorize the removal of that entry from the Record of Earnings. Paragraph 105(1)(a) is inside the single s. 105 rule of this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_97_2p1, and_assoc]

end rule_CPP_97_2p1

namespace rule_CPP_97_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_97_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Unadjusted pensionable earnings have been increased under subsection 97(2)" = true ∧
    x.premise "It appears to the Minister that the earnings and contributions were incorrectly shown to another contributor's account" = true ∧
    x.invoked "Rectification of the other contributor's account: where unadjusted pensionable earnings shown to a contributor's account are increased under s. 97(2) and it appears to the Minister that the earnings and contributions were incorrectly shown in the Record to another contributor's account, the Minister may cause the Record to be rectified by reducing the amount shown to that other contributor's account by the part incorrectly shown there." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_97_3, and_assoc]

end rule_CPP_97_3

namespace rule_CPP_97_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_97_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "A reduction has been made in the unadjusted pensionable earnings shown to the contributor's account" = true ∧
    x.premise "The contributor had been informed under section 96 of the amount shown to their account before the reduction" = true ∧
    x.performed "Notice of a reduction and reconsideration: whenever a reduction is made in the unadjusted pensionable earnings shown to a contributor's account, whether under s. 97(3) or otherwise, and it appears from the Record of Earnings that the contributor had been informed under s. 96 of the amount shown before the reduction, the Minister must notify the contributor in prescribed manner, and a contributor who is not satisfied with the reduction may request reconsideration, to which sections 81 and 82 must govern that request as though it were an application for a benefit, with the modifications the circumstances require. Sections 81 and 82 are outside this block's scope (prose conditions marked debt)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_97_4, and_assoc]

end rule_CPP_97_4

namespace rule_CPP_98_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_98_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every individual who applies for a division under section 55 or 55.1" = true ∧
    x.premise "Individual applies for a division under section 55 or 55.1" = true ∧
    x.premise "Individual has not earlier been assigned a Social Insurance Number" = true ∧
    x.performed "Social Insurance Number application on a division: every individual who applies for a division under s. 55 or 55.1 (encoded in cpp-post-retirement-sharing) shall, within thirty days of the date of application for the division, if they have not earlier been assigned a Social Insurance Number, file an application with the Minister, in the prescribed form and manner, for the assignment of a Social Insurance Number." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_98_1, and_assoc]

end rule_CPP_98_1

namespace rule_CPP_98_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_98_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every individual who reaches eighteen years of age and is or becomes employed in pensionable employment" = true ∧
    x.premise "Individual reaches eighteen years of age and is or becomes employed in pensionable employment on or after reaching that age" = true ∧
    x.premise "Individual has not earlier been assigned a Social Insurance Number" = true ∧
    x.performed "Social Insurance Number application at 18 or on pensionable employment: every individual who reaches eighteen years of age and is or becomes employed in pensionable employment on or after reaching that age shall, within thirty days after reaching eighteen or becoming so employed, if they have not earlier been assigned a Social Insurance Number, file an application with the Minister, in the prescribed form and manner, for the assignment of a Social Insurance Number." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_98_2, and_assoc]

end rule_CPP_98_2

namespace rule_CPP_98_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_98_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every individual required by section 30 to file a return of self-employed earnings" = true ∧
    x.premise "Individual is required by section 30 to file a return of self-employed earnings for a year" = true ∧
    x.premise "Individual is not an individual to whom subsection 98(1) or (2) applies" = true ∧
    x.premise "Individual has not earlier been assigned a Social Insurance Number" = true ∧
    x.performed "Social Insurance Number application by a self-employed individual: every individual who is required by s. 30 to file a return of self-employed earnings for a year, other than an individual to whom s. 98(1) or (2) applies, shall, on or before the first day on or before which they are required by s. 33 to pay any amount on account of the contributions for that year, if they have not earlier been assigned a Social Insurance Number, apply to the Minister, in the prescribed form and manner, for the assignment of a Social Insurance Number. Sections 30 and 33 are encoded in cpp-contributions, used by reference." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_98_3, and_assoc]

end rule_CPP_98_3

namespace rule_CPP_98_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_98_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Individual, to whom a Social Insurance Number has not earlier been assigned, applies" = true ∧
    x.performed "Assignment of a number: the Minister shall, on application by an individual to whom a Social Insurance Number has not earlier been assigned, cause a Social Insurance Number to be assigned to the individual, and a Social Insurance Number Card may be issued to the individual." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_98_4, and_assoc]

end rule_CPP_98_4

namespace rule_CPP_98_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_98_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every employer" = true ∧
    x.premise "Employee is an employee to whom subsection 98(2) applies" = true ∧
    x.performed "Employer to obtain and record the number: every employer who employs an employee in pensionable employment shall, for an employee to whom s. 98(2) applies, within 30 days after the day the employee reaches 18 years of age or becomes employed in pensionable employment, whichever is later, require the employee to inform the employer of their Social Insurance Number, and the employer shall maintain a record of the Social Insurance Number of each employee." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_98_5, and_assoc]

end rule_CPP_98_5

namespace rule_CPP_98_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_98_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every employee" = true ∧
    x.premise "The employee is required under s. 98(5) to inform the employer of their Social Insurance Number" = true ∧
    x.performed "Employee to provide the number: every employee who is required under s. 98(5) to inform the employer of their Social Insurance Number shall do so within 30 days after the day on which they are required to do so by the employer (prose conditions marked debt)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_98_6, and_assoc]

end rule_CPP_98_6

namespace rule_CPP_99_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_99_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the applicant" = true ∧
    x.performed "Application to be signed: an application for a Social Insurance Number shall be signed by the applicant in their own hand, but where the applicant is unable to sign their own name, they may attest the application by making their mark in the presence of two witnesses whose names and signatures shall be shown on it." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_99_1, and_assoc]

end rule_CPP_99_1

namespace rule_CPP_99_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_99_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual whose name changes" = true ∧
    x.premise "Name of an individual to whom a Social Insurance Number has been assigned changes" = true ∧
    x.premise "Individual has not already informed another authority empowered to receive that information" = true ∧
    x.performed "Change of name: when the name of an individual to whom a Social Insurance Number has been assigned changes, by reason of marriage or otherwise, the individual shall inform the Minister of their new name, unless they have already informed another authority empowered to receive that information, (a) if employed in pensionable employment, within 60 days after the change becomes effective, or (b) if not then so employed, within 60 days after becoming so employed or after the first day for paying contributions on self-employed earnings, as the case may be." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_99_2, and_assoc]

end rule_CPP_99_2

namespace rule_CPP_100_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_100_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.invoked "Agreement on assignment through a province: the Minister may, on behalf of the Government of Canada, enter into an agreement with the government of a province providing a comprehensive pension plan under which the Minister may cause Social Insurance Numbers to be assigned to persons not earlier assigned one, on the basis of applications made by those persons to the appropriate authority in that province." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_100_1, and_assoc]

end rule_CPP_100_1

namespace rule_CPP_100_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_100_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Numbers assigned under an agreement are deemed assigned under the Act: any Social Insurance Numbers caused to be assigned by the Minister under an agreement entered into under s. 100(1) shall be deemed for all purposes of this Act to have been assigned under this Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_100_2, and_assoc]

end rule_CPP_100_2

namespace rule_CPP_101_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_101_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.invoked "Regulations for Social Insurance Numbers: the Governor in Council may make regulations (a) requiring employers to distribute applications and material on Social Insurance Numbers to their employees, (b) prescribing districts and places for filing applications, (c) prescribing the conditions and manner for replacing lost or destroyed Social Insurance Number Cards, (d) authorizing the Minister and the Minister of National Revenue to cause a number to be assigned and a card issued to an individual not earlier assigned one, (d.1) prescribing or defining anything that by this Part is to be prescribed or defined, and (e) generally for carrying out the purposes and provisions of this Part. Paragraphs (d.2) and (d.3) and subsection (2) are repealed and carry no rule." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_101_1, and_assoc]

end rule_CPP_101_1

namespace rule_CPP_102_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_102_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person who knowingly furnishes false or misleading information in a Social Insurance Number application" = true ∧
    x.premise "Person knowingly furnishes false or misleading information in the application" = true ∧
    x.incident "Offence, false information: every person who, in their application for a Social Insurance Number, knowingly furnishes any false or misleading information is guilty of an offence punishable on summary conviction." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_102_1, and_assoc]

end rule_CPP_102_1

namespace rule_CPP_102_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_102_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person who has been assigned a Social Insurance Number and knowingly applies again" = true ∧
    x.premise "Person has been assigned a Social Insurance Number" = true ∧
    x.premise "Person knowingly makes application again" = true ∧
    x.incident "Offence, second application: every person who has been assigned a Social Insurance Number and who knowingly makes application again to be assigned a Social Insurance Number, whether giving the same or different information and whether or not one is assigned again, is guilty of an offence punishable on summary conviction." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_102_2, and_assoc]

end rule_CPP_102_2

namespace rule_CPP_102_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_102_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every employer" = true ∧
    x.premise "Employer fails to comply with subsection 98(5) or a regulation made under paragraph 101(1)(a)" = true ∧
    x.incident "Offence, employer default: every employer who fails to comply with s. 98(5) or any regulation made under paragraph 101(1)(a) is guilty of an offence and liable on summary conviction to a fine not exceeding one hundred dollars." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_102_3, and_assoc]

end rule_CPP_102_3

namespace rule_CPP_103_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_103_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Limitation period: a prosecution for an offence under this Act may be commenced at any time within, but not later than, five years after the time when the subject-matter of the prosecution arose." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_103_1, and_assoc]

end rule_CPP_103_1

namespace rule_CPP_103_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_103_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every officer, director or agent of a corporation that commits an offence" = true ∧
    x.premise "A corporation commits an offence under this Act" = true ∧
    x.premise "The officer, director or agent directed, authorized, assented to, acquiesced in or participated in the commission of the offence" = true ∧
    x.incident "Officers of corporations: where a corporation commits an offence under this Act, every officer, director or agent of the corporation who directed, authorized, assented to, acquiesced in or participated in the commission of the offence is a party to and guilty of the offence and is liable on conviction to the punishment provided for the offence, whether or not the corporation has been prosecuted or convicted." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_103_2, and_assoc]

end rule_CPP_103_2

namespace rule_CPP_103_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_103_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Informations and complaints: subsection 41(6) applies with respect to an information or complaint under any provision of this Act other than Part I, as though the references in it to the Canada Revenue Agency and its Minister were references to the Department of Employment and Social Development and the Minister. Section 41 belongs to Part I machinery encoded in cpp-contributions, used by reference." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_103_3, and_assoc]

end rule_CPP_103_3

namespace rule_CPP_104_ADMIN

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_104_ADMIN x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Definition, administration (for s. 104, s. 104.1 and s. 105): administration includes the development, operation, evaluation and enforcement of policies and programs." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_104_ADMIN, and_assoc]

end rule_CPP_104_ADMIN

namespace rule_CPP_104_FED

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_104_FED x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Definition, federal institution (for s. 104, s. 104.1 and s. 105): a department or any other body referred to in Schedule I, I.1, II or III to the Financial Administration Act (that Act is a named gap, not encoded in any block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_104_FED, and_assoc]

end rule_CPP_104_FED

namespace rule_CPP_104_PO

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_104_PO x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Definition, public officer (for s. 104, s. 104.1 and s. 105): an officer or employee of a federal institution, or a prescribed individual or a member of a prescribed class of individuals." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_104_PO, and_assoc]

end rule_CPP_104_PO

namespace rule_CPP_104_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_104_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Interpretation limit for the s. 104 definitions: the definition of a word or expression in s. 104(1) does not affect its interpretation in any other provision of this Act, so the s. 104(1) terms govern only s. 104, s. 104.1 and s. 105, the scope s. 104(1) itself states. Subsection 104(3) is repealed and carries no rule." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_104_2, and_assoc]

end rule_CPP_104_2

namespace rule_CPP_104p1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_104p1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a public officer" = true ∧
    x.premise "Information was obtained for the purpose of the administration of this Act" = true ∧
    x.premise "Information is made available for the purpose of the administration of this Act" = true ∧
    x.invoked "Availability of information within federal institutions: despite any other Act or law, any information obtained by a public officer of the Canada Revenue Agency, the Department of Finance, the Department of Public Works and Government Services or the Department of Citizenship and Immigration for the purpose of the administration of this Act may be made available to a public officer of the Department of Employment and Social Development, the Canada Revenue Agency, the Department of Finance, the Department of Public Works and Government Services, the Department of Citizenship and Immigration or the Office of the Superintendent of Financial Institutions for the purpose of the administration of this Act. The French text expresses making information available as rendering it accessible. Sections 104.01 to 104.09, 104.101, 104.102 and 104.11 are repealed and carry no rule." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_104p1_1, and_assoc]

end rule_CPP_104p1_1

namespace rule_CPP_104p1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_104p1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The information was obtained under s. 104.1 and would be released to another person or body" = true ∧
    x.defeats "release only for the same purpose and on the Minister's conditions" = false ∧
    x.performed "Secondary release of information: information obtained under s. 104.1 shall not be made available to any other person or body unless the information is made available only for the same purpose and on any conditions that the Minister may specify. The English text refers to information obtained under the section, and the French text expressly identifies subsection (1), the information-sharing authority in this section (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_104p1_2, and_assoc]

end rule_CPP_104p1_2

namespace rule_CPP_105

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_105 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.invoked "Agreement with a province for exchange of records and information: the Minister may, on behalf of the Government of Canada, enter into an agreement with the government of a province providing a comprehensive pension plan (a) under which information obtained under this Act, including Record of Earnings amounts for individuals who contributed under both plans, may be made available under prescribed conditions to the appropriate provincial authority, and information obtained under the provincial pension plan may be made available on a reciprocal basis to the Minister, and (b) under which the Minister or the provincial authority may make available to such an individual a statement of the amounts shown to their account and may act on or give effect to the individual's request for reconsideration of a statement." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_105, and_assoc]

end rule_CPP_105

namespace rule_CPP_106_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_106_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person employed in the administration or enforcement of this Act and authorized for the purpose" = true ∧
    x.premise "Either the person administers or enforces Part I or its regulations and is authorized by the Minister of National Revenue, or the person administers or enforces this Part and Part II or their regulations and is authorized by the Minister" = true ∧
    x.premise "The person acts in the course of their employment" = true ∧
    x.defeats "any other Act of Parliament or any Act of the legislature of a province" = false ∧
    x.invoked "Commissioners for oaths: a person who (a) is employed in the administration or enforcement of Part I or its regulations and is authorized by the Minister of National Revenue for the purpose, or (b) is employed in the administration or enforcement of this Part and Part II or their regulations and is authorized by the Minister for the purpose, may, in the course of their employment and subject to any other Act of Parliament or any Act of the legislature of a province, administer oaths and take and receive affidavits, declarations and solemn affirmations, and every person so authorized has all the powers of a commissioner for taking affidavits with respect to those oaths, affidavits, declarations and solemn affirmations. The French text specifies that those acts are required for administering the Act or its regulations and identifies commissioner powers for that purpose (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_106_1, and_assoc]

end rule_CPP_106_1

namespace rule_CPP_106_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_106_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person described in subsection 106(1)" = true ∧
    x.premise "Either the accepting person is described in s. 106(1)(a) and acts for Part I or its regulations, or the accepting person is described in s. 106(1)(b) and acts for this Part, Part II or regulations under either" = true ∧
    x.premise "The officer or employee meets the statutory institutional requirement and has all the powers of a commissioner for taking affidavits" = true ∧
    x.invoked "Acceptance of oaths: for the purposes of the administration of Part I or its regulations, a person described in paragraph 106(1)(a), and for the purposes of the administration of this Part or Part II or their regulations, a person described in paragraph 106(1)(b), may accept any oath administered or affidavit, declaration or solemn affirmation given by an officer or employee of a department or other portion of the federal public administration specified in Schedule I, IV or V to the Financial Administration Act, or of a provincial government department, who has all the powers of a commissioner for taking affidavits. The French identifies agents of the Crown or of a listed sector of the federal public administration and provincial ministry officials and employees (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_106_2, and_assoc]

end rule_CPP_106_2

namespace rule_CPP_107_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_107_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Law of a country other than Canada makes provision for the payment of old age or other benefits including survivors' or disability benefits" = true ∧
    x.premise "Terms and conditions are approved by the Governor in Council" = true ∧
    x.defeats "107(4)" = false ∧
    x.invoked "Reciprocal arrangements on administration: where, under a law of a country other than Canada, provision is made for the payment of old age or other benefits including survivors' or disability benefits, the Minister may, on behalf of the Government of Canada, on terms and conditions approved by the Governor in Council, enter into an agreement with the government of that country for reciprocal arrangements relating to the administration or operation of that law and of this Act, including the exchange of information obtained under either law as needed to give effect to the arrangements. The arrangements may administer benefits under this Act for residents of the other country and benefits under that country's law for residents of Canada. In either country, they may extend benefits under either law and increase or decrease amounts payable to or in respect of people employed or resident in that country. Subject to s. 107(4), any such agreement may extend to similar arrangements for a provincial pension plan. Where the English text says foreign law provides for the payments, the French text describes funds allocated to those payments under that law. Any difference in the trigger remains for adjudication." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_107_1, and_assoc]

end rule_CPP_107_1

namespace rule_CPP_107_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_107_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.premise "An agreement has been entered into under subsection 107(1)" = true ∧
    x.premise "The regulations appear necessary to the Governor in Council to give effect to that agreement" = true ∧
    x.invoked "Regulations for giving effect to agreements: for the purpose of giving effect to an agreement entered into under s. 107(1), the Governor in Council may make regulations respecting the manner in which this Act is to apply to any case or class of cases affected by the agreement and for adapting this Act to such cases, where the Governor in Council considers the regulations necessary to give effect to the agreement. The regulations may provide for the financial adjustments required under the agreement and for crediting or charging their amounts to the Canada Pension Plan Account or the Additional Canada Pension Plan Account. Subsection 107(2) is repealed and carries no rule." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_107_3, and_assoc]

end rule_CPP_107_3

namespace rule_CPP_107_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_107_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Government of a province providing a comprehensive pension plan requests the Government of Canada to enter into the agreement" = true ∧
    x.premise "The other country's law provides for payment of old age or other benefits, including survivors' or disability benefits" = true ∧
    x.premise "Minister acts with the approval of the Governor in Council" = true ∧
    x.premise "Provincial pension plan makes provision for entering into such an agreement and for carrying out its provisions" = true ∧
    x.invoked "Agreements for a provincial pension plan: where the government of a province providing a comprehensive pension plan requests the Government of Canada to enter into an agreement under s. 107 with the government of a country whose law provides for old age or other benefits, the Minister, with the approval of the Governor in Council, may enter into an agreement with that government for reciprocal arrangements on the matters referred to in s. 107(1) for that province's plan, if that plan makes provision for entering into such an agreement and for carrying it out, including any required financial adjustment credited or charged to the plan's accounts." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_107_4, and_assoc]

end rule_CPP_107_4

namespace rule_CPP_107p1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminCore.rule_CPP_107p1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The disposition duty applies to securities or other property acquired by gift, bequest or otherwise under the English text" = true ∧
    x.premise "Disposition is subject to any terms of the gift, bequest or other provision" = true ∧
    x.invoked "Donations: the Minister may acquire money, securities or other property by gift, bequest or otherwise and shall dispose of such securities or other property subject to the terms, if any, on which the money, securities or other property is given, bequeathed or otherwise made available to the Minister. The English disposal duty expressly names securities and other property, while the French describes acquiring and using, managing or disposing of gifts, including money, subject to their conditions. The difference remains open for adjudication (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminCore.rule_CPP_107p1, and_assoc]

end rule_CPP_107p1

end CaLaw.Semantics.NextOtherCppAdminCore
