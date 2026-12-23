import CaLaw.Rules.EtaAdminObjectionsAppeals
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherEtaAdminObjectionsAppeals
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_aoa_301_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_301_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "person assessed for net tax, a payable or remittable amount, or a rebate for a reporting period" = true ∧
    x.premise "An assessment is issued to the person in respect of net tax for a reporting period, an amount (other than net tax) that became payable or remittable during a reporting period, or a rebate of an amount paid or remitted during a reporting period" = true ∧
    x.premise "(a) The person was a listed financial institution described in any of subparagraphs 149(1)(a)(i) to (x) during that reporting period; OR (b) the person was not a charity during that reporting period and the person's threshold amounts under subsection 249(1) exceed $6 million for both the fiscal year that includes the reporting period and the previous fiscal year" = true ∧
    x.candidate "Defines \"specified person\" for the purposes of s. 301 in respect of an assessment or a notice of objection to the assessment: a person is a specified person if (a) the person was a listed financial institution described in any of subparagraphs 149(1)(a)(i) to (x) during that reporting period; or (b) the person was not a charity during that reporting period and the person’s threshold amounts under s. 249(1) exceed $6,000,000 for both the fiscal year including the reporting period and the previous fiscal year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_301_1, and_assoc]

end rule_aoa_301_1

namespace rule_aoa_301_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_301_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any person who has been assessed and objects to the assessment" = true ∧
    x.premise "The person has been assessed and objects to the assessment" = true ∧
    x.premise "Filed within ninety days after the day notice of the assessment is sent to the person" = true ∧
    x.premise "Filed with the Minister in the prescribed form and manner, setting out the reasons for the objection and all relevant facts" = true ∧
    x.invoked "May, within 90 days after the day notice of the assessment is sent to the person, file with the Minister a notice of objection in the prescribed form and manner setting out the reasons for the objection and all relevant facts." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_301_1_1, and_assoc]

end rule_aoa_301_1_1

namespace rule_aoa_301_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_301_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "specified person objecting to an assessment" = true ∧
    x.premise "The person objects to an assessment in respect of which the person is a specified person" = true ∧
    x.performed "Where a person objects to an assessment in respect of which the person is a specified person, the notice of objection shall (a) reasonably describe each issue to be decided; (b) specify in respect of each issue the relief sought, expressed as the change in any amount relevant for the purposes of the assessment; and (c) provide the facts and reasons relied on by the person in respect of each issue." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_301_1_2, and_assoc]

end rule_aoa_301_1_2

namespace rule_aoa_301_1_21

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_301_1_21 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "financial institution to which subsection 301(1.2) does not apply" = true ∧
    x.premise "The person is a financial institution to which subsection 301(1.2) does not apply" = true ∧
    x.premise "The financial institution objects to an assessment" = true ∧
    x.premise "The objection relates in any manner to the application of section 141.02" = true ∧
    x.performed "If a financial institution to which s. 301(1.2) does not apply objects to an assessment and the objection relates in any manner to the application of s. 141.02 (input tax allocation), the notice of objection shall (a) reasonably describe each issue to be decided in respect of s. 141.02; (b) specify in respect of each of those issues the relief sought, expressed as the change in any amount relevant for the purposes of the assessment; and (c) provide the facts and reasons relied on by the financial institution in respect of each of those issues." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_301_1_21, and_assoc]

end rule_aoa_301_1_21

namespace rule_aoa_301_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_301_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister" = true ∧
    x.premise "A notice of objection is filed by a person to which subsection 301(1.2) or (1.21) applies" = true ∧
    x.premise "The notice describes an issue to be decided but omits information required by paragraph 301(1.2)(b) or (c), or 301(1.21)(b) or (c)" = true ∧
    x.premise "For deemed compliance: the person submits the requested information in writing to the Minister within 60 days after the written request is made" = true ∧
    x.invoked "Despite s. 301(1.2) or (1.21), if a notice of objection filed by a person to which one of those subsections applies omits information required by para. (1.2)(b) or (c) or (1.21)(b) or (c) for a described issue, the Minister may in writing request the person to provide the information, and those paragraphs are deemed complied with in respect of the issue if the person submits the information in writing to the Minister within 60 days after the request is made." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_301_1_3, and_assoc]

end rule_aoa_301_1_3

namespace rule_aoa_301_1_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_301_1_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "person to which subsection 301(1.2) or (1.21) applies" = true ∧
    x.premise "The person is one to which subsection 301(1.2) or (1.21) applies and has filed a notice of objection to an earlier assessment" = true ∧
    x.premise "The Minister makes a particular assessment under subsection 301(3) pursuant to the notice of objection" = true ∧
    x.premise "The person complied with subsection 301(1.2) or (1.21) in the notice with respect to that issue" = true ∧
    x.premise "The objection is limited to the relief sought in respect of that issue as specified by the person in the notice" = true ∧
    x.defeats "274(8)" = false ∧
    x.invoked "Despite s. 301(1.1), where such a person filed a notice of objection to an earlier assessment and the Minister makes a particular assessment under s. 301(3) pursuant to the notice, except where the earlier assessment was made under s. 274(8) or in accordance with an order of a court vacating, varying or restoring an assessment or referring an assessment back to the Minister for reconsideration and reassessment, the person may object to the particular assessment in respect of an issue (a) only if the person complied with s. 301(1.2) or (1.21) in the notice with respect to that issue; and (b) only with respect to the relief sought in respect of that issue as specified by the person in the notice." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_301_1_4, and_assoc]

end rule_aoa_301_1_4

namespace rule_aoa_301_1_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_301_1_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "person who filed a notice of objection to an earlier assessment" = true ∧
    x.premise "The person has filed a notice of objection to an earlier assessment" = true ∧
    x.premise "The Minister makes a particular assessment under subsection 301(3) pursuant to the notice of objection" = true ∧
    x.premise "The issue was part of the particular assessment and not part of the earlier assessment" = true ∧
    x.defeats "301(1.4)" = false ∧
    x.candidate "Where a person filed a notice of objection to an earlier assessment and the Minister makes a particular assessment under s. 301(3) pursuant to the notice, s. 301(1.4) does not limit the right of the person to object to the particular assessment in respect of an issue that was part of the particular assessment and not part of the earlier assessment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_301_1_5, and_assoc]

end rule_aoa_301_1_5

namespace rule_aoa_301_1_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_301_1_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any person" = true ∧
    x.premise "The right of objection in respect of the issue has been waived in writing by the person" = true ∧
    x.performed "Notwithstanding s. 301(1.1), no objection may be made by a person in respect of an issue for which the right of objection has been waived in writing by the person." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_301_1_6, and_assoc]

end rule_aoa_301_1_6

namespace rule_aoa_301_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_301_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister" = true ∧
    x.invoked "May accept a notice of objection notwithstanding that it was not filed in the prescribed manner." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_301_2, and_assoc]

end rule_aoa_301_2

namespace rule_aoa_301_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_301_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister" = true ∧
    x.premise "The Minister receives a notice of objection" = true ∧
    x.performed "On receipt of a notice of objection, shall, with all due dispatch, reconsider the assessment and vacate or confirm the assessment or make a reassessment." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_301_3, and_assoc]

end rule_aoa_301_3

namespace rule_aoa_301_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_301_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister" = true ∧
    x.premise "In a notice of objection, a person wishing to appeal directly to the Tax Court requests the Minister not to reconsider the assessment objected to" = true ∧
    x.invoked "Where, in a notice of objection, a person who wishes to appeal directly to the Tax Court requests the Minister not to reconsider the assessment objected to, the Minister may confirm the assessment without reconsideration." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_301_4, and_assoc]

end rule_aoa_301_4

namespace rule_aoa_301_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_301_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister" = true ∧
    x.premise "The Minister has reconsidered an assessment under subsection 301(3) or confirmed an assessment under subsection 301(4)" = true ∧
    x.performed "After reconsidering an assessment under s. 301(3) or confirming an assessment under s. 301(4), shall send to the person objecting notice of the Minister's decision by registered or certified mail." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_301_5, and_assoc]

end rule_aoa_301_5

namespace rule_aoa_302

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_302 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "person who filed a notice of objection to an assessment" = true ∧
    x.premise "The person has filed a notice of objection to an assessment" = true ∧
    x.premise "The Minister sends to the person a notice of a reassessment or an additional assessment in respect of any matter dealt with in the notice of objection" = true ∧
    x.premise "Acted within ninety days after the day the notice of reassessment or additional assessment was sent by the Minister" = true ∧
    x.invoked "Where the Minister sends a notice of a reassessment or an additional assessment in respect of any matter dealt with in the notice of objection, the person may, within 90 days after the day that notice was sent by the Minister, (a) appeal therefrom to the Tax Court; or (b) where an appeal has already been instituted in respect of the matter, amend the appeal by joining an appeal in respect of the reassessment or additional assessment in such manner and on such terms as the Tax Court directs." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_302, and_assoc]

end rule_aoa_302

namespace rule_aoa_303_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_303_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "person and Minister" = true ∧
    x.premise "No objection to an assessment is filed under section 301, or no request has been made under subsection 274(6), within the time limit otherwise provided" = true ∧
    x.invoked "Where no objection to an assessment is filed under s. 301, or no request has been made under s. 274(6), within the time limit otherwise provided, a person may make an application to the Minister to extend the time for filing a notice of objection or a request, and the Minister may grant the application." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_303_1, and_assoc]

end rule_aoa_303_1

namespace rule_aoa_303_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_303_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "applicant under subsection 303(1)" = true ∧
    x.premise "An application is made under subsection 303(1)" = true ∧
    x.performed "An application made under s. 303(1) shall set out the reasons why the notice of objection or the request was not filed within the time otherwise limited by Part IX for doing so." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_303_2, and_assoc]

end rule_aoa_303_2

namespace rule_aoa_303_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_303_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "applicant under subsection 303(1)" = true ∧
    x.premise "An application is made under subsection 303(1)" = true ∧
    x.performed "An application under s. 303(1) shall be made by delivering or mailing to the Chief of Appeals in a District Office or Taxation Centre of the Canada Revenue Agency the application accompanied by a copy of the notice of objection or a copy of the request, as the case may be." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_303_3, and_assoc]

end rule_aoa_303_3

namespace rule_aoa_303_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_303_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister" = true ∧
    x.invoked "May accept an application under s. 303 notwithstanding that it was not delivered or mailed to the person or place specified in s. 303(3)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_303_4, and_assoc]

end rule_aoa_303_4

namespace rule_aoa_303_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_303_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister" = true ∧
    x.premise "The Minister receives an application made under subsection 303(1)" = true ∧
    x.performed "On receipt of an application made under s. 303(1), shall, with all due dispatch, consider the application and grant or refuse it, and shall thereupon notify the person of the decision by registered or certified mail." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_303_5, and_assoc]

end rule_aoa_303_5

namespace rule_aoa_303_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_303_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "notice of objection or request under subsection 274(6)" = true ∧
    x.premise "An application made under subsection 303(1) is granted" = true ∧
    x.candidate "Where an application made under s. 303(1) is granted, the notice of objection or the request shall be considered to have been filed on the day the decision of the Minister is mailed to the person." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_303_6, and_assoc]

end rule_aoa_303_6

namespace rule_aoa_303_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_303_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister" = true ∧
    x.premise "An application is considered under section 303" = true ∧
    x.performed "No application shall be granted under s. 303 unless (a) made within 1 year after expiration of the time otherwise limited by Part IX for objecting or making a s. 274(6) request; and (b) the person demonstrates that (i) within the time otherwise limited by Part IX for objecting, (A) unable to act or give a mandate to act in the person's name, or (B) had a bona fide intention to object or make the request, (ii) given the reasons and circumstances, it would be just and equitable to grant the application, and (iii) the application was made as soon as circumstances permitted." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_303_7, and_assoc]

end rule_aoa_303_7

namespace rule_aoa_304_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_304_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "person who has made an application under section 303" = true ∧
    x.premise "The person has made an application under section 303" = true ∧
    x.premise "Either (a) the Minister has refused the application, or (b) ninety days have elapsed after service of the application under subsection 303(1) without notification of the Minister's decision" = true ∧
    x.premise "Not made after the expiration of thirty days after the day the decision has been mailed to the person under subsection 303(5)" = true ∧
    x.invoked "May apply to the Tax Court to have the s. 303 application granted after either (a) the Minister has refused the application, or (b) 90 days have elapsed after service of the application under s. 303(1) and the Minister has not notified the person of the Minister's decision; but no application under s. 304 may be made after the expiration of 30 days after the day the decision has been mailed to the person under s. 303(5)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_304_1, and_assoc]

end rule_aoa_304_1

namespace rule_aoa_304_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_304_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "applicant under subsection 304(1)" = true ∧
    x.premise "An application is made under subsection 304(1)" = true ∧
    x.performed "An application under s. 304(1) shall be made by filing in the Registry of the Tax Court, in accordance with the provisions of the Tax Court of Canada Act, three copies of the documents filed under s. 303(3)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_304_2, and_assoc]

end rule_aoa_304_2

namespace rule_aoa_304_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_304_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Tax Court" = true ∧
    x.premise "The Tax Court receives an application made under section 304" = true ∧
    x.performed "After receiving an application made under s. 304, shall send a copy of the application to the office of the Commissioner." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_304_3, and_assoc]

end rule_aoa_304_3

namespace rule_aoa_304_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_304_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Tax Court" = true ∧
    x.premise "An application is made under subsection 304(1)" = true ∧
    x.invoked "May dispose of an application made under s. 304(1) by (a) dismissing it, or (b) granting it, and in granting an application may impose such terms as it deems just or order that the notice of objection or the request be deemed to be a valid objection or request as of the date of the order." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_304_4, and_assoc]

end rule_aoa_304_4

namespace rule_aoa_304_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_304_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Tax Court" = true ∧
    x.premise "An application is considered by the Tax Court under section 304" = true ∧
    x.performed "No application shall be granted under s. 304 unless (a) the application was made under s. 303(1) within 1 year after expiration of the time otherwise limited by Part IX for objecting or making a s. 274(6) request; and (b) the person demonstrates that (i) within the time otherwise limited by this Act for objecting, (A) unable to act or give a mandate to act, or (B) had a bona fide intention to object or make the request, (ii) given the reasons and circumstances, it would be just and equitable to grant the application, and (iii) the application was made under s. 303(1) as soon as circumstances permitted." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_304_5, and_assoc]

end rule_aoa_304_5

namespace rule_aoa_305_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_305_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "person and Tax Court" = true ∧
    x.premise "No appeal to the Tax Court under section 306 has been instituted within the time limited by that provision" = true ∧
    x.invoked "Where no appeal to the Tax Court under s. 306 has been instituted within the time limited by that provision, a person may apply to the Tax Court for an order extending the time within which an appeal may be instituted, and the Court may make an order extending the time for appealing and may impose such terms as it deems just." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_305_1, and_assoc]

end rule_aoa_305_1

namespace rule_aoa_305_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_305_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "applicant under subsection 305(1)" = true ∧
    x.premise "An application is made under subsection 305(1)" = true ∧
    x.performed "An application made under s. 305(1) shall set out the reasons why the appeal to the Tax Court was not instituted within the time otherwise limited by Part IX for doing so." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_305_2, and_assoc]

end rule_aoa_305_2

namespace rule_aoa_305_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_305_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "applicant under subsection 305(1)" = true ∧
    x.premise "An application is made under subsection 305(1)" = true ∧
    x.performed "An application made under s. 305(1) shall be made by filing in the Registry of the Tax Court, in accordance with the provisions of the Tax Court of Canada Act, three copies of the application accompanied by three copies of the notice of appeal." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_305_3, and_assoc]

end rule_aoa_305_3

namespace rule_aoa_305_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_305_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Tax Court" = true ∧
    x.premise "The Tax Court receives an application made under section 305" = true ∧
    x.performed "After receiving an application made under s. 305, shall send a copy of the application to the office of the Deputy Attorney General of Canada." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_305_4, and_assoc]

end rule_aoa_305_4

namespace rule_aoa_305_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_305_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Tax Court" = true ∧
    x.premise "An application for an extension order is considered by the Tax Court under section 305" = true ∧
    x.performed "No order shall be made under s. 305 unless (a) the application is made within 1 year after expiration of the time otherwise limited by Part IX for appealing; and (b) the person demonstrates that (i) within the time otherwise limited by Part IX for appealing, (A) unable to act or give a mandate to act, or (B) had a bona fide intention to appeal, (ii) given the reasons and circumstances, it would be just and equitable to grant the application, (iii) the application was made as soon as circumstances permitted, and (iv) there are reasonable grounds for appealing from the assessment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_305_5, and_assoc]

end rule_aoa_305_5

namespace rule_aoa_306

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_306 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "person who has filed a notice of objection to an assessment under Subdivision D" = true ∧
    x.premise "The person has filed a notice of objection to an assessment under Subdivision D" = true ∧
    x.premise "Either (a) the Minister has confirmed the assessment or has reassessed, or (b) one hundred and eighty days have elapsed after filing the notice of objection without notification of vacation, confirmation, or reassessment" = true ∧
    x.premise "Not instituted after the expiration of ninety days after the day notice is sent under section 301 that the Minister has confirmed the assessment or has reassessed" = true ∧
    x.invoked "May appeal to the Tax Court to have the assessment vacated or a reassessment made after either (a) the Minister has confirmed the assessment or has reassessed, or (b) 180 days have elapsed after the filing of the notice of objection and the Minister has not notified the person that the Minister has vacated or confirmed the assessment or has reassessed; but no appeal under s. 306 may be instituted after the expiration of 90 days after the day notice is sent to the person under s. 301 that the Minister has confirmed the assessment or has reassessed." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_306, and_assoc]

end rule_aoa_306

namespace rule_aoa_306_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_306_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "person to which subsection 301(1.2) or (1.21) applies who has filed a notice of objection" = true ∧
    x.premise "The person is one to which subsection 301(1.2) or (1.21) applies and has filed a notice of objection to an assessment" = true ∧
    x.premise "The appeal is limited to (a) an issue for which the person complied with subsection 301(1.2) or (1.21) in the notice (and only the relief sought as specified in the notice), or (b) an issue described in subsection 301(1.5) where no notice of objection was required" = true ∧
    x.invoked "Despite ss. 302 and 306, the person may appeal to the Tax Court to have the assessment vacated or a reassessment made only with respect to (a) an issue in respect of which the person complied with s. 301(1.2) or (1.21) in the notice, or (b) an issue described in s. 301(1.5) where the person was not required to file a notice of objection to the assessment that gave rise to the issue; and for a para. (a) issue, only with respect to the relief sought in respect of the issue as specified by the person in the notice." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_306_1_1, and_assoc]

end rule_aoa_306_1_1

namespace rule_aoa_306_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_306_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any person" = true ∧
    x.premise "The right of objection or appeal in respect of the issue has been waived in writing by the person" = true ∧
    x.performed "Notwithstanding ss. 302 and 306, a person may not appeal to the Tax Court to have an assessment vacated or varied in respect of an issue for which the right of objection or appeal has been waived in writing by the person." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_306_1_2, and_assoc]

end rule_aoa_306_1_2

namespace rule_aoa_307

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_307 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "appellant to the Tax Court under the Excise Tax Act" = true ∧
    x.defeats "Tax Court of Canada Act s. 18.3001" = false ∧
    x.performed "An appeal to the Tax Court under the Excise Tax Act, other than one referred to in s. 18.3001 of the Tax Court of Canada Act, shall be instituted in the manner set out in the Tax Court of Canada Act or in any rules made under that Act." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_307, and_assoc]

end rule_aoa_307

namespace rule_aoa_308_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_308_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Tax Court" = true ∧
    x.premise "An appeal is made to the Tax Court under section 18.3001 of the Tax Court of Canada Act" = true ∧
    x.performed "Where an appeal is made to the Tax Court under s. 18.3001 of the Tax Court of Canada Act, the Court shall forthwith send a copy of the notice of appeal to the office of the Commissioner. (Subsection 308(2) is repealed.)" = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_308_1, and_assoc]

end rule_aoa_308_1

namespace rule_aoa_309_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_309_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Tax Court" = true ∧
    x.invoked "May dispose of an appeal from an assessment by (a) dismissing it; or (b) allowing it and (i) vacating the assessment, or (ii) referring the assessment back to the Minister for reconsideration and reassessment. (Subsection 309(2) is repealed.)" = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_309_1, and_assoc]

end rule_aoa_309_1

namespace rule_aoa_310_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_310_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Tax Court" = true ∧
    x.premise "The Minister and another person agree in writing that a question arising under Part IX in respect of an assessment or proposed assessment should be determined by the Tax Court" = true ∧
    x.performed "Where the Minister and another person agree in writing that a question arising under Part IX, in respect of any assessment or proposed assessment, should be determined by the Tax Court, that question shall be determined by that Court." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_310_1, and_assoc]

end rule_aoa_310_1

namespace rule_aoa_310_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_310_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "computation of assessment, objection, and appeal time limits for a party to a s. 310(1) reference" = true ∧
    x.premise "Proceedings are instituted in the Tax Court to have a question determined under subsection 310(1)" = true ∧
    x.premise "The person agreed in writing to the determination of the question" = true ∧
    x.candidate "The time between the day proceedings are instituted in the Tax Court to have a question determined under s. 310(1) and the day the question is finally determined shall not be counted in computing (a) the four-year periods referred to in s. 298, (b) the time for service of a notice of objection under s. 301, or (c) the time within which an appeal may be instituted under s. 306, for making an assessment of a person who agreed in writing, serving a notice of objection, or instituting an appeal." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_310_2, and_assoc]

end rule_aoa_310_2

namespace rule_aoa_311_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_311_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister" = true ∧
    x.premise "The Minister is of the opinion that a question arising out of one and the same transaction or occurrence or series of transactions or occurrences is common to assessments or proposed assessments in respect of two or more persons" = true ∧
    x.invoked "Where the Minister is of the opinion that a question arising out of one and the same transaction or occurrence or series of transactions or occurrences is common to assessments or proposed assessments in respect of two or more persons, the Minister may apply to the Tax Court for a determination of the question." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_311_1, and_assoc]

end rule_aoa_311_1

namespace rule_aoa_311_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_311_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister" = true ∧
    x.premise "An application is made under subsection 311(1)" = true ∧
    x.performed "An application made under s. 311(1) shall set out (a) the question for determination, (b) the names of the persons sought to be bound, and (c) the facts and reasons relied on and on which the Minister based or intends to base assessments of each named person; and a copy of the application shall be served by the Minister on each named person and on any other person who, in the opinion of the Tax Court, is likely to be affected by the determination." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_311_2, and_assoc]

end rule_aoa_311_2

namespace rule_aoa_311_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_311_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Tax Court" = true ∧
    x.premise "The Tax Court is satisfied that determination of the question will affect assessments or proposed assessments in respect of two or more persons served with a copy of the application and named in a subsection 311(3) order" = true ∧
    x.invoked "Where the Tax Court is satisfied that a determination of a question set out in a s. 311 application will affect assessments or proposed assessments in respect of two or more persons who have been served with a copy of the application and named in an order of the Tax Court under s. 311(3), it may (a) if none of the named persons has appealed from such an assessment, proceed to determine the question as it considers appropriate; or (b) if one or more of the named persons has appealed, make an order joining a party or parties to those appeals as it considers appropriate and proceed to determine the question." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_311_3, and_assoc]

end rule_aoa_311_3

namespace rule_aoa_311_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_311_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "determination of a common question by the Tax Court under section 311" = true ∧
    x.premise "A question set out in an application under section 311 is determined by the Tax Court" = true ∧
    x.defeats "311(5)" = false ∧
    x.candidate "Subject to s. 311(5), where a question set out in an application made under s. 311 is determined by the Tax Court, the determination is final and conclusive for the purposes of any assessments of persons named by the Court under s. 311(3)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_311_4, and_assoc]

end rule_aoa_311_4

namespace rule_aoa_311_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_311_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister or any person served with a copy of the application and named in an order under subsection 311(3)" = true ∧
    x.premise "A question set out in an application under section 311 is determined by the Tax Court" = true ∧
    x.premise "The appellant is the Minister or a person served with a copy of the application and named in a subsection 311(3) order" = true ∧
    x.invoked "Where a question set out in a s. 311 application is determined by the Tax Court, may, in accordance with the provisions of Part IX, the Tax Court of Canada Act, or the Federal Courts Act as they relate to appeals from or applications for judicial review of decisions of the Tax Court, appeal from the determination." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_311_5, and_assoc]

end rule_aoa_311_5

namespace rule_aoa_311_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_311_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "parties bound by a determination under subsection 311(4)" = true ∧
    x.candidate "The parties bound by a determination under s. 311(4) are parties to any appeal therefrom under s. 311(5)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_311_6, and_assoc]

end rule_aoa_311_6

namespace rule_aoa_311_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_311_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "computation of assessment, objection, and appeal time limits for a person served under subsection 311(2)" = true ∧
    x.premise "An application under section 311 is served on the person under subsection 311(2)" = true ∧
    x.candidate "The time between the day a s. 311 application is served on a person under s. 311(2) and (a) for a person named in a s. 311(3) order, the day the determination becomes final and conclusive and not subject to any appeal, or (b) for any other person, the day the person is served with notice that they were not named in a s. 311(3) order, shall not be counted in computing (c) the four-year periods in s. 298, (d) the time for service of a notice of objection under s. 301, or (e) the time within which an appeal may be instituted under s. 306, for making an assessment of the person, serving a notice of objection, or instituting an appeal." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_311_7, and_assoc]

end rule_aoa_311_7

namespace rule_aoa_312

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_312 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any person" = true ∧
    x.defeats "Part IX" = false ∧
    x.defeats "Customs Act" = false ∧
    x.defeats "Financial Administration Act" = false ∧
    x.performed "Except as specifically provided in Part IX, the Customs Act, or the Financial Administration Act, no person has a right to recover any money paid to Her Majesty as or on account of, or taken into account by Her Majesty as, tax, net tax, penalty, interest, or any other amount under Part IX." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminObjectionsAppeals.rule_aoa_312, and_assoc]

end rule_aoa_312

end CaLaw.Semantics.NextOtherEtaAdminObjectionsAppeals
