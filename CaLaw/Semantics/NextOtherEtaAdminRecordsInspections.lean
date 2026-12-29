import CaLaw.Rules.EtaAdminRecordsInspections
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherEtaAdminRecordsInspections
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_ari_286_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_286_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person that carries on a business or is engaged in a commercial activity in Canada, is required under Part IX to file a return, or applies for a rebate or refund" = true ∧
    x.performed "Shall keep all records necessary to enable the determination of the person's liabilities and obligations under Part IX or the amount of any rebate or refund to which the person is entitled." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_286_1, and_assoc]

end rule_ari_286_1

namespace rule_ari_286_1p1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_286_1p1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister" = true ∧
    x.invoked "May specify the form a record is to take and any information that the record shall contain." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_286_1p1, and_assoc]

end rule_ari_286_1p1

namespace rule_ari_286_1p2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_286_1p2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "person required to keep a record under section 286" = true ∧
    x.performed "Unless otherwise authorized by the Minister, a record shall be kept in Canada in English or in French." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_286_1p2, and_assoc]

end rule_ari_286_1p2

namespace rule_ari_286_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_286_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister (and person failing to keep adequate records)" = true ∧
    x.premise "The person fails to keep adequate records for the purposes of Part IX" = true ∧
    x.invoked "Where a person fails to keep adequate records for the purposes of Part IX, the Minister may require the person to keep such records as the Minister specifies, and the person shall thereafter keep the records so specified." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_286_2, and_assoc]

end rule_ari_286_2

namespace rule_ari_286_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_286_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person required under section 286 to keep records" = true ∧
    x.premise "The person is required under section 286 to keep records" = true ∧
    x.performed "Shall retain the records until the expiration of six years after the end of the year to which they relate, or for such other period as may be prescribed." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_286_3, and_assoc]

end rule_ari_286_3

namespace rule_ari_286_3p1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_286_3p1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person required under section 286 to keep records who does so electronically" = true ∧
    x.premise "The person is required by section 286 to keep records and does so electronically" = true ∧
    x.performed "Shall retain electronic records in an electronically readable format for the retention period set out in s. 286(3)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_286_3p1, and_assoc]

end rule_ari_286_3p1

namespace rule_ari_286_3p2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_286_3p2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister" = true ∧
    x.defeats "286(3.1)" = false ∧
    x.invoked "May, on such terms and conditions as are acceptable to the Minister, exempt a person or a class of persons from the electronically readable format requirement in s. 286(3.1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_286_3p2, and_assoc]

end rule_ari_286_3p2

namespace rule_ari_286_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_286_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "person required under section 286 to keep records who serves a notice of objection or is a party to an appeal or reference under Part IX" = true ∧
    x.premise "The person is required under section 286 to keep records" = true ∧
    x.premise "The person serves a notice of objection or is a party to an appeal or reference under Part IX" = true ∧
    x.performed "Shall retain, until the objection, appeal or reference and any appeal therefrom is finally disposed of, every record that pertains to the subject-matter of the objection, appeal or reference." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_286_4, and_assoc]

end rule_ari_286_4

namespace rule_ari_286_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_286_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister" = true ∧
    x.premise "The Minister is of the opinion that it is necessary for the administration of Part IX" = true ∧
    x.premise "Demand is served personally or by registered or certified mail" = true ∧
    x.invoked "Where of the opinion that it is necessary for the administration of Part IX, may by a demand served personally or by registered or certified mail require any person required under s. 286 to keep records to retain those records for such period as is specified in the demand." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_286_5, and_assoc]

end rule_ari_286_5

namespace rule_ari_286_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_286_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "person required under section 286 to keep records" = true ∧
    x.premise "Written permission for disposal is given by the Minister" = true ∧
    x.defeats "286(3)" = false ∧
    x.defeats "286(3.1)" = false ∧
    x.defeats "286(4)" = false ∧
    x.defeats "286(5)" = false ∧
    x.invoked "May dispose of records before the expiration of the required retention period if written permission for their disposal is given by the Minister." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_286_6, and_assoc]

end rule_ari_286_6

namespace rule_ari_287_ap

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_287_ap x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Defines \"authorized person\" for ss. 288 to 292 as a person who is authorized by the Minister for the purposes of ss. 288 to 292." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_287_ap, and_assoc]

end rule_ari_287_ap

namespace rule_ari_287_dh

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_287_dh x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Defines \"dwelling-house\" for ss. 288 to 292 as the whole or any part of a building or structure kept or occupied as a permanent or temporary residence, including (a) a building within its curtilage connected by a doorway or covered and enclosed passageway, and (b) a mobile unit designed and being used as a permanent or temporary residence." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_287_dh, and_assoc]

end rule_ari_287_dh

namespace rule_ari_287_jg

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_287_jg x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Defines \"judge\" for ss. 288 to 292 as a judge of a superior court having jurisdiction in the province where the matter arises or a judge of the Federal Court." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_287_jg, and_assoc]

end rule_ari_287_jg

namespace rule_ari_288_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_288_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "authorized person" = true ∧
    x.premise "At all reasonable times" = true ∧
    x.premise "For any purpose related to the administration or enforcement of Part IX" = true ∧
    x.defeats "288(2)" = false ∧
    x.invoked "Subject to s. 288(2), may at all reasonable times, for any purpose related to the administration or enforcement of Part IX: (a) inspect, audit or examine any documents, property or processes relevant to determining Part IX obligations or entitlements; (b) enter any premises or place where business/commercial activity is carried on, property is kept, anything is done in connection with business/commercial activity, or documents are or should be kept; (c) require any person to give all reasonable assistance, answer all proper questions orally (at a designated place or by video-conference/electronic communication) and in writing in any specified form; and (d) require the person or any other person to give all reasonable assistance with anything authorized under Part IX." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_288_1, and_assoc]

end rule_ari_288_1

namespace rule_ari_288_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_288_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "authorized person" = true ∧
    x.premise "The premises or place referred to in subsection 288(1) is a dwelling-house" = true ∧
    x.premise "The occupant has not consented to entry" = true ∧
    x.defeats "288(3)" = false ∧
    x.performed "If any premises or place referred to in s. 288(1) is a dwelling-house, may not enter that dwelling-house without the consent of the occupant, except under the authority of a warrant issued under s. 288(3)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_288_2, and_assoc]

end rule_ari_288_2

namespace rule_ari_288_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_288_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "judge" = true ∧
    x.premise "Ex parte application by the Minister supported by information on oath" = true ∧
    x.premise "For warrant: judge satisfied of reasonable grounds for paragraphs (a), (b), and (c)" = true ∧
    x.premise "For alternative access/other order: judge not satisfied entry is necessary, to the extent access was or may be expected to be refused and document/property is or may be expected to be kept in the dwelling-house" = true ∧
    x.invoked "On ex parte application by the Minister supported by information on oath, if satisfied of reasonable grounds that (a) a dwelling-house is a s. 288(1) premises/place, (b) entry is necessary for Part IX administration or enforcement, and (c) entry has been or will reasonably be refused, may issue a warrant authorizing an authorized person to enter subject to specified conditions; if not satisfied entry is necessary, may (d) order the occupant to provide reasonable access to documents or property and (e) make any other appropriate order to carry out Part IX purposes." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_288_3, and_assoc]

end rule_ari_288_3

namespace rule_ari_289_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_289_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister" = true ∧
    x.premise "For a purpose related to the administration or enforcement of a listed international agreement or Part IX (including collection)" = true ∧
    x.premise "Notice served or sent in accordance with subsection 289(1.1) stipulating a reasonable time" = true ∧
    x.defeats "289(2)" = false ∧
    x.invoked "Despite any other provision of Part IX and subject to s. 289(2), may for any purpose related to the administration or enforcement of a listed international agreement or Part IX (including collection of any amount payable or remittable), by notice served or sent under s. 289(1.1), require any person to provide within a stipulated reasonable time (a) any information or additional information, including a Part IX return, or (b) any document." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_289_1, and_assoc]

end rule_ari_289_1

namespace rule_ari_289_1p1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_289_1p1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister" = true ∧
    x.invoked "A notice under s. 289(1) may be (a) served personally, (b) sent by registered or certified mail, or (c) sent electronically to a bank or credit union that has provided written consent to receive s. 289(1) notices electronically." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_289_1p1, and_assoc]

end rule_ari_289_1p1

namespace rule_ari_289_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_289_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister" = true ∧
    x.premise "The requirement under subsection 289(1) relates to one or more unnamed persons" = true ∧
    x.defeats "289(3)" = false ∧
    x.performed "Shall not impose on any third party a requirement under s. 289(1) to provide information or any document relating to one or more unnamed persons unless the Minister first obtains the authorization of a judge under s. 289(3)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_289_2, and_assoc]

end rule_ari_289_2

namespace rule_ari_289_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_289_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "judge of the Federal Court" = true ∧
    x.premise "Application by the Minister supported by information on oath" = true ∧
    x.premise "(a) The unnamed person or group is ascertainable" = true ∧
    x.premise "(b) The requirement is made to verify compliance with any duty or obligation under Part IX" = true ∧
    x.invoked "May, on application by the Minister and subject to appropriate conditions, authorize the Minister to impose on a third party a s. 289(1) requirement relating to an unnamed person or group if satisfied by information on oath that (a) the person or group is ascertainable, and (b) the requirement is made to verify compliance by the person or persons in the group with any Part IX duty or obligation. (Subsections 289(4) to (6) are repealed.)" = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_289_3, and_assoc]

end rule_ari_289_3

namespace rule_ari_289p1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_289p1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "judge" = true ∧
    x.premise "Summary application by the Minister" = true ∧
    x.premise "(a) The person was required under section 288 or 289 to provide the access, assistance, information or document and did not do so" = true ∧
    x.premise "(b) In the case of information or a document, it is not protected from disclosure by solicitor-client privilege within the meaning of subsection 293(1)" = true ∧
    x.defeats "293(1)" = false ∧
    x.invoked "On summary application by the Minister, may, despite s. 326(2), order a person to provide any access, assistance, information or document sought under s. 288 or s. 289 if satisfied that (a) the person was required under s. 288 or s. 289 to provide it and did not do so, and (b) in the case of information or a document, it is not protected from disclosure by solicitor-client privilege (within the meaning of s. 293(1), encoded in child block eta-admin-privilege-confidentiality)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_289p1_1, and_assoc]

end rule_ari_289p1_1

namespace rule_ari_289p1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_289p1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "judge / court" = true ∧
    x.premise "An application is made under subsection 289.1(1)" = true ∧
    x.performed "An application under s. 289.1(1) must not be heard before the end of five clear days from the day the notice of application is served on the person against whom the order is sought." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_289p1_2, and_assoc]

end rule_ari_289p1_2

namespace rule_ari_289p1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_289p1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "judge making an order under subsection 289.1(1)" = true ∧
    x.invoked "May impose any conditions in respect of the order that the judge considers appropriate." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_289p1_3, and_assoc]

end rule_ari_289p1_3

namespace rule_ari_289p1_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_289p1_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "judge" = true ∧
    x.premise "The person fails or refuses to comply with an order under section 289.1" = true ∧
    x.invoked "If a person fails or refuses to comply with a compliance order under s. 289.1, may find the person in contempt of court, and the person is subject to the processes and punishments of the court to which the judge is appointed." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_289p1_4, and_assoc]

end rule_ari_289p1_4

namespace rule_ari_289p1_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_289p1_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "party appealing a subsection 289.1(1) order" = true ∧
    x.invoked "An order by a judge under s. 289.1(1) may be appealed to a court having appellate jurisdiction over decisions of the court to which the judge is appointed; an appeal does not suspend execution of the order unless so ordered by a judge of the appellate court." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_289p1_5, and_assoc]

end rule_ari_289p1_5

namespace rule_ari_289p2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_289p2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "computation of the assessment limitation period under section 296 or 297" = true ∧
    x.premise "(a) Person served/sent a subsection 289(1) notice applies for judicial review of the requirement; OR (b) Minister commences a subsection 289.1(1) application and the person files a notice of appearance or otherwise opposes it" = true ∧
    x.candidate "Shall not count in computing the period within which an assessment may be made under s. 296 or 297: (a) where served or sent a s. 289(1) notice, the period from an application for judicial review of the requirement until final disposition; and (b) where the Minister commences a s. 289.1(1) compliance-order application, the period from the person's notice of appearance or other opposition until final disposition." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_289p2, and_assoc]

end rule_ari_289p2

namespace rule_ari_290_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_290_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "judge" = true ∧
    x.premise "Ex parte application by the Minister" = true ∧
    x.invoked "May, on ex parte application by the Minister, issue a warrant authorizing any named person to enter and search any building, receptacle or place for any document or thing that may afford evidence of a Part IX offence, seize it, and as soon as practicable bring it before or report on it to the judge (or another judge of the same court) to be dealt with under s. 290." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_290_1, and_assoc]

end rule_ari_290_1

namespace rule_ari_290_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_290_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister applying under subsection 290(1)" = true ∧
    x.premise "An application is made under subsection 290(1)" = true ∧
    x.performed "An application under s. 290(1) shall be supported by information on oath establishing the facts on which the application is based." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_290_2, and_assoc]

end rule_ari_290_2

namespace rule_ari_290_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_290_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "judge" = true ∧
    x.premise "Judge is satisfied of reasonable grounds to believe paragraphs (a), (b), and (c)" = true ∧
    x.invoked "May issue a s. 290(1) warrant where satisfied that there are reasonable grounds to believe that (a) an offence under Part IX has been committed, (b) a document or thing that may afford evidence of the offence is likely to be found, and (c) the building, receptacle or place specified in the application is likely to contain it." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_290_3, and_assoc]

end rule_ari_290_3

namespace rule_ari_290_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_290_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "warrant issued under subsection 290(1)" = true ∧
    x.performed "Shall refer to the offence for which it is issued, identify the building, receptacle or place to be searched and the person alleged to have committed the offence, and be reasonably specific as to any document or thing to be searched for and seized." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_290_4, and_assoc]

end rule_ari_290_4

namespace rule_ari_290_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_290_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "person executing a warrant issued under subsection 290(1)" = true ∧
    x.premise "Person is executing a warrant issued under subsection 290(1)" = true ∧
    x.premise "Reasonable grounds to believe the additional document or thing affords evidence of a Part IX offence" = true ∧
    x.invoked "May seize, in addition to the document or thing referred to in s. 290(1), any other document or thing believed on reasonable grounds to afford evidence of a Part IX offence, and shall as soon as practicable bring it before or report on it to the issuing judge (or another judge of the same court) to be dealt with under s. 290." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_290_5, and_assoc]

end rule_ari_290_5

namespace rule_ari_290_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_290_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "judge (and Minister)" = true ∧
    x.premise "Document or thing seized under subsection 290(1) or (5) is brought before or reported to a judge" = true ∧
    x.defeats "290(7)" = false ∧
    x.performed "Subject to s. 290(7), where any document or thing seized under s. 290(1) or (5) is brought before or reported to a judge, the judge shall, unless the Minister waives retention, order it retained by the Minister, who shall take reasonable care to preserve it until the conclusion of any investigation or until required for a criminal proceeding." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_290_6, and_assoc]

end rule_ari_290_6

namespace rule_ari_290_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_290_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "judge" = true ∧
    x.premise "Seized document or thing brought before or reported to a judge" = true ∧
    x.premise "On judge's own motion OR summary application by an interested person on three clear days' notice to the Deputy Attorney General of Canada" = true ∧
    x.premise "Satisfied of paragraph (a) or (b)" = true ∧
    x.defeats "290.2(1)" = false ∧
    x.defeats "290.2(2)" = false ∧
    x.invoked "Subject to s. 290.2, where a seized document or thing is brought before or reported to a judge, may on the judge's own motion or on summary application by an interested person (on three clear days' notice to the Deputy Attorney General of Canada) order it returned to the person from whom it was seized or who is legally entitled to it, if satisfied it (a) will not be required for an investigation or criminal proceeding, or (b) was not seized in accordance with the warrant or s. 290." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_290_7, and_assoc]

end rule_ari_290_7

namespace rule_ari_290_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_290_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "person from whom any document or thing is seized under section 290" = true ∧
    x.invoked "Entitled, at all reasonable times and subject to reasonable conditions imposed by the Minister, to inspect the seized document or thing and, for a document, to obtain one copy at the expense of the Minister." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_290_8, and_assoc]

end rule_ari_290_8

namespace rule_ari_290p1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_290p1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "judge / issuing authority (for an authorized person)" = true ∧
    x.defeats "290.1(2)" = false ∧
    x.invoked "For the purposes of Part IX and subject to s. 290.1(2), a warrant may be issued under s. 487.01(1) of the Criminal Code to an authorized person even though that person is not a peace officer." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_290p1_1, and_assoc]

end rule_ari_290p1_1

namespace rule_ari_290p1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_290p1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "warrant issued under subsection 290.1(1)" = true ∧
    x.performed "The warrant is not to authorize the observation of a person by means of a video camera or other similar electronic device." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_290p1_2, and_assoc]

end rule_ari_290p1_2

namespace rule_ari_290p2_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_290p2_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "authorized person who has seized anything under a Criminal Code warrant, Criminal Code s. 487.11 or 489, or Part IX duties" = true ∧
    x.candidate "Subsection 290.2(2) applies to an authorized person who has seized anything (a) under a warrant issued under the Criminal Code, (b) under s. 487.11 or 489 of the Criminal Code, or (c) in the execution of duties under Part IX." = true ∧
    !(x.defeats "290.2(2)")

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  by_cases h : x.defeats "290.2(2)" <;>
    simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_290p2_1, h]

end rule_ari_290p2_1

namespace rule_ari_290p2_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_290p2_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "authorized person to whom subsection 290.2(2) applies" = true ∧
    x.premise "Subsection 290.2(1) applies to the authorized person" = true ∧
    x.premise "Authorized person is satisfied that subparagraphs 489.1(1)(a)(i) and (ii) of the Criminal Code apply" = true ∧
    x.performed "If satisfied that the circumstances set out in subparagraphs 489.1(1)(a)(i) and (ii) of the Criminal Code apply in respect of the thing seized, shall as soon as practicable return the thing seized and report in accordance with para. 489.1(1)(a) of the Criminal Code." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_290p2_2, and_assoc]

end rule_ari_290p2_2

namespace rule_ari_291_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_291_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "person who seized, inspected, audited, examined or received a document under s. 276 or ss. 288-290, or any CRA officer" = true ∧
    x.premise "Document is seized, inspected, audited, examined or provided under section 276 or any of sections 288 to 290" = true ∧
    x.invoked "May make or cause to be made one or more copies of the document (and for an electronic document, a print-out), and any document purporting to be certified by the Minister or an authorized person as a copy or print-out made under s. 291 is evidence of the nature and content of the original with the same probative force as the original proven in the ordinary way." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_291_1, and_assoc]

end rule_ari_291_1

namespace rule_ari_291_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_291_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person" = true ∧
    x.performed "No person shall, physically or otherwise, do or attempt to (a) interfere with, hinder or molest any official (as defined in s. 295, encoded in child block eta-admin-privilege-confidentiality) doing anything authorized under Part IX, or (b) prevent any official from doing anything authorized under Part IX; and every person shall, unless unable to do so, do everything required by or pursuant to s. 291(1) or any of ss. 288 to 290 and 292." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_291_2, and_assoc]

end rule_ari_291_2

namespace rule_ari_292_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_292_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Defines \"foreign-based information or document\" for s. 292 as any information or document available or located outside Canada that may be relevant to the administration or enforcement of Part IX, including the collection of any amount payable or remittable under Part IX by any person." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_292_1, and_assoc]

end rule_ari_292_1

namespace rule_ari_292_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_292_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister" = true ∧
    x.premise "Recipient is a person resident in Canada or a non-resident person carrying on business in Canada" = true ∧
    x.premise "Notice served or sent in accordance with subsection 292(3.1)" = true ∧
    x.invoked "Despite any other provision of Part IX, may by a notice served or sent in accordance with s. 292(3.1) require a person resident in Canada or a non-resident person that carries on business in Canada to provide any foreign-based information or document." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_292_2, and_assoc]

end rule_ari_292_2

namespace rule_ari_292_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_292_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "notice issued under subsection 292(2)" = true ∧
    x.performed "Shall set out (a) a reasonable period of time of not less than 90 days for providing the information or document, (b) a description of the information or document sought, and (c) the consequences under s. 292(8) of failing to provide it within the period set out in the notice." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_292_3, and_assoc]

end rule_ari_292_3

namespace rule_ari_292_3p1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_292_3p1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister" = true ∧
    x.invoked "A notice under s. 292(2) may be (a) served personally, (b) sent by registered or certified mail, or (c) sent electronically to a bank or credit union that has provided written consent to receive s. 292(2) notices electronically." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_292_3p1, and_assoc]

end rule_ari_292_3p1

namespace rule_ari_292_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_292_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "person served or sent a notice of a requirement under subsection 292(2)" = true ∧
    x.premise "Served or sent a notice of a requirement under subsection 292(2)" = true ∧
    x.premise "Applied within 90 days after the day the notice is served or sent" = true ∧
    x.invoked "May, within 90 days after the day on which the notice is served or sent, apply to a judge for a review of the requirement." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_292_4, and_assoc]

end rule_ari_292_4

namespace rule_ari_292_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_292_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "judge" = true ∧
    x.premise "Hearing an application under subsection 292(4)" = true ∧
    x.invoked "On hearing an application under s. 292(4) in respect of a requirement, may (a) confirm the requirement, (b) vary it if satisfied appropriate in the circumstances, or (c) set it aside if satisfied it is unreasonable." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_292_5, and_assoc]

end rule_ari_292_5

namespace rule_ari_292_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_292_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "judge reviewing a requirement under subsection 292(5)" = true ∧
    x.premise "Information or document is under the control of or available to a non-resident person not controlled by the noticed person" = true ∧
    x.premise "The noticed person is related to that non-resident person" = true ∧
    x.candidate "For the purposes of s. 292(5), a requirement shall not be considered unreasonable because the information or document is under the control of or available to a non-resident person not controlled by the person served/sent the notice, if that person is related to the non-resident person." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_292_6, and_assoc]

end rule_ari_292_6

namespace rule_ari_292_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_292_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "computation of the notice compliance period and the s. 296/297 assessment period" = true ∧
    x.premise "An application for review of a requirement is made under subsection 292(4)" = true ∧
    x.candidate "The period between the day an application for review is made under s. 292(4) and the day it is finally disposed of shall not be counted in computing (a) the period of time set out in the notice of requirement, and (b) the period of time within which an assessment may be made under s. 296 or 297." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_292_7, and_assoc]

end rule_ari_292_7

namespace rule_ari_292_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_292_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any court having jurisdiction in a civil proceeding relating to the administration or enforcement of Part IX" = true ∧
    x.premise "The person fails to comply substantially with a notice served or sent under subsection 292(2)" = true ∧
    x.premise "The notice is not set aside under subsection 292(5)" = true ∧
    x.premise "Motion is made by the Minister in a civil proceeding relating to the administration or enforcement of Part IX" = true ∧
    x.performed "If a person fails to comply substantially with a notice served or sent under s. 292(2) and the notice is not set aside under s. 292(5), shall, on motion of the Minister, prohibit the introduction by that person of any foreign-based information or document covered by that notice." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminRecordsInspections.rule_ari_292_8, and_assoc]

end rule_ari_292_8

end CaLaw.Semantics.NextOtherEtaAdminRecordsInspections
