import CaLaw.Rules.EtaAdminOffences
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherEtaAdminOffences
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_ETA_326_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminOffences.rule_ETA_326_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person" = true ∧
    x.premise "the person fails to file or make a return as and when required by or under Part IX, or fails to comply with s. 286(2), s. 291(2), or a compliance order made under s. 326(2)" = true ∧
    x.performed "Failing to file or make a return as and when required under Part IX, or failing to comply with s. 286(2), s. 291(2), or a s. 326(2) compliance order, is a summary conviction offence punishable (in addition to any penalty otherwise provided) by a fine of $1,000 to $25,000, or both that fine and up to twelve months imprisonment. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminOffences.rule_ETA_326_1, and_assoc]

end rule_ETA_326_1

namespace rule_ETA_326_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminOffences.rule_ETA_326_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the convicting court" = true ∧
    x.premise "the person has been convicted by a court of an offence under subsection 326(1) for failure to comply with a Part IX provision or regulation" = true ∧
    x.invoked "Where a person is convicted under subsection 326(1) of failing to comply with a Part IX provision or regulation, the court may make such order as it deems proper to enforce compliance. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminOffences.rule_ETA_326_2, and_assoc]

end rule_ETA_326_2

namespace rule_ETA_326_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminOffences.rule_ETA_326_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person convicted under section 326" = true ∧
    x.premise "the person is convicted under section 326 of failing to comply with a Part IX provision or regulation" = true ∧
    x.premise "no notice of assessment for the administrative penalty was issued before the information or complaint giving rise to the conviction was laid or made" = true ∧
    x.defeats "sections 280.1, 280.11 and 283 to 284.1 or a regulation made under this Part" = false ∧
    x.candidate "A person convicted under section 326 of failing to comply with Part IX or its regulations is not liable to pay a penalty under ss. 280.1, 280.11, 283 to 284.1 or a Part IX regulation for the same failure, unless a notice of assessment for the penalty was issued before the information or complaint giving rise to the conviction was laid or made. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminOffences.rule_ETA_326_3, and_assoc]

end rule_ETA_326_3

namespace rule_ETA_327_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminOffences.rule_ETA_327_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person" = true ∧
    x.premise "the person commits an act described in paragraph 327(1)(a), (b), (c), (d) or (e)" = true ∧
    x.performed "Making or participating in false/deceptive statements (a), destroying/altering/falsifying documents to evade tax or obtain an improper refund/rebate (b), wilfully evading or attempting to evade compliance/payment/remittance (c), wilfully obtaining or attempting to obtain an improper rebate/refund (d), or conspiring to commit (a)-(c) (e) is a summary offence punishable (in addition to any other penalty) by a fine of 50% to 200% of tax/refund sought (or $1,000 to $25,000 if unascertainable), or both that fine and up to two years imprisonment. Wilfully and false or deceptive are named gaps. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminOffences.rule_ETA_327_1, and_assoc]

end rule_ETA_327_1

namespace rule_ETA_327_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminOffences.rule_ETA_327_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person charged with an offence under subsection 327(1)" = true ∧
    x.premise "the person is charged with an offence described in subsection 327(1)" = true ∧
    x.premise "the Attorney General of Canada elects to prosecute on indictment" = true ∧
    x.premise "the person is convicted" = true ∧
    x.incident "At the election of the Attorney General of Canada, a person charged under subsection 327(1) may be prosecuted on indictment and if convicted is liable (in addition to any other penalty) to a fine of 100% to 200% of tax/refund sought (or $2,000 to $25,000 if unascertainable), or both that fine and up to five years imprisonment. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminOffences.rule_ETA_327_2, and_assoc]

end rule_ETA_327_2

namespace rule_ETA_327_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminOffences.rule_ETA_327_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person convicted of an offence under section 327" = true ∧
    x.premise "the person is convicted of an offence under section 327" = true ∧
    x.premise "no notice of assessment for the administrative penalty was issued before the information or complaint giving rise to the conviction was laid or made" = true ∧
    x.defeats "sections 280.1, 280.11 and 283 to 285.1 or a regulation made under this Part" = false ∧
    x.candidate "A person convicted under section 327 is not liable to pay a penalty under ss. 280.1, 280.11, 283 to 285.1 or a Part IX regulation for the same evasion or attempt unless a notice of assessment for that penalty was issued before the information or complaint giving rise to the conviction was laid or made. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminOffences.rule_ETA_327_3, and_assoc]

end rule_ETA_327_3

namespace rule_ETA_327_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminOffences.rule_ETA_327_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "an appeal under Part IX and a prosecution under section 327 put substantially the same facts at issue" = true ∧
    x.invoked "Where substantially the same facts are at issue in a Part IX appeal and a section 327 prosecution, the Minister may file a stay of proceedings with the Tax Court, staying the Tax Court proceedings pending final determination of the prosecution. Substantially the same facts is a named gap. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminOffences.rule_ETA_327_4, and_assoc]

end rule_ETA_327_4

namespace rule_ETA_327_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminOffences.rule_ETA_327_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The definitions in subsection 285.01(1) (including electronic suppression of sales device, outside this block) apply in section 327.1." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminOffences.rule_ETA_327_1_1, and_assoc]

end rule_ETA_327_1_1

namespace rule_ETA_327_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminOffences.rule_ETA_327_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person" = true ∧
    x.premise "the person has no lawful excuse (the proof of which lies on the person)" = true ∧
    x.premise "the person commits an act described in paragraph 327.1(2)(a), (b), (c), (d) or (e)" = true ∧
    x.performed "Without lawful excuse (proof on the person), using (a), acquiring or possessing (b), designing/manufacturing/selling/transferring (c), supplying installation/upgrade/maintenance for (d) an electronic suppression of sales device in relation to s. 286 records, or participating/assenting/acquiescing/conspiring (e), is a summary offence punishable (in addition to any other penalty) by a fine of $10,000 to $500,000, or up to two years imprisonment, or both. Without lawful excuse is a named gap. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminOffences.rule_ETA_327_1_2, and_assoc]

end rule_ETA_327_1_2

namespace rule_ETA_327_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminOffences.rule_ETA_327_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person charged with an offence under subsection 327.1(2)" = true ∧
    x.premise "the person is charged with an offence described in subsection 327.1(2)" = true ∧
    x.premise "the Attorney General of Canada elects to prosecute on indictment" = true ∧
    x.premise "the person is convicted" = true ∧
    x.incident "At the election of the Attorney General of Canada, a person charged under subsection 327.1(2) may be prosecuted on indictment and if convicted is liable (in addition to any other penalty) to a fine of $50,000 to $1,000,000, or up to five years imprisonment, or both. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminOffences.rule_ETA_327_1_3, and_assoc]

end rule_ETA_327_1_3

namespace rule_ETA_327_1_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminOffences.rule_ETA_327_1_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person convicted of an offence under section 327.1" = true ∧
    x.premise "the person is convicted of an offence under section 327.1" = true ∧
    x.premise "no notice of assessment for the administrative penalty was issued before the information or complaint giving rise to the conviction was laid or made" = true ∧
    x.defeats "sections 280.1, 280.11 and 283 to 285.1 or a regulation made under this Part" = false ∧
    x.candidate "A person convicted under section 327.1 is not liable to pay a penalty under ss. 280.1, 280.11, 283 to 285.1 or a Part IX regulation for the same action unless a notice of assessment for that penalty was issued before the information or complaint giving rise to the conviction was laid or made. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminOffences.rule_ETA_327_1_4, and_assoc]

end rule_ETA_327_1_4

namespace rule_ETA_327_1_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminOffences.rule_ETA_327_1_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "an appeal under Part IX and a prosecution under section 327.1 put substantially the same facts at issue" = true ∧
    x.invoked "If substantially the same facts are at issue in a Part IX appeal and a section 327.1 prosecution, the Minister may file a stay of proceedings with the Tax Court, staying the Tax Court proceedings pending final determination of the prosecution. Substantially the same facts is a named gap. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminOffences.rule_ETA_327_1_5, and_assoc]

end rule_ETA_327_1_5

namespace rule_ETA_328_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminOffences.rule_ETA_328_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person" = true ∧
    x.premise "the person contravenes subsection 295(2) or knowingly contravenes an order made under subsection 295(5.1)" = true ∧
    x.performed "Contravening subsection 295(2) or knowingly contravening an order under subsection 295(5.1) (s. 295 outside this block) is a summary offence punishable by a fine up to $5,000, or up to twelve months imprisonment, or both. Knowingly is a named gap. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminOffences.rule_ETA_328_1, and_assoc]

end rule_ETA_328_1

namespace rule_ETA_328_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminOffences.rule_ETA_328_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person or official provided confidential information under subsection 295(5)" = true ∧
    x.premise "the person or official was provided confidential information for a particular purpose under the listed paragraphs of subsection 295(5)" = true ∧
    x.premise "for any other purpose, the person knowingly uses, provides to any person, allows the provision to any person of, or allows any person access to that information" = true ∧
    x.performed "A person provided confidential information for a particular purpose under para. 295(5)(b),(c),(g),(k),(l),(m) or (n), or an official provided confidential information under para. 295(5)(a),(d),(e) or (h), who knowingly uses, provides, or allows provision/access for any other purpose commits a summary offence punishable by a fine up to $5,000, or up to twelve months imprisonment, or both. Knowingly is a named gap. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminOffences.rule_ETA_328_2, and_assoc]

end rule_ETA_328_2

namespace rule_ETA_328_3_OFF

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminOffences.rule_ETA_328_3_OFF x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In subsections 328(1) and (2), official has the meaning assigned by subsection 295(1) (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminOffences.rule_ETA_328_3_OFF, and_assoc]

end rule_ETA_328_3_OFF

namespace rule_ETA_328_3_CI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminOffences.rule_ETA_328_3_CI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In subsections 328(1) and (2), confidential information has the meaning assigned by subsection 295(1) (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminOffences.rule_ETA_328_3_CI, and_assoc]

end rule_ETA_328_3_CI

namespace rule_ETA_329_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminOffences.rule_ETA_329_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person" = true ∧
    x.premise "the person wilfully fails to pay, collect or remit tax or net tax as and when required under Part IX" = true ∧
    x.performed "Wilfully failing to pay, collect or remit tax or net tax as and when required under Part IX is a summary offence punishable (in addition to any penalty or interest otherwise provided) by a fine up to $1,000 plus 20% of the tax or net tax that should have been paid, collected or remitted, or both that fine and up to six months imprisonment. Wilfully is a named gap. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminOffences.rule_ETA_329_1, and_assoc]

end rule_ETA_329_1

namespace rule_ETA_329_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminOffences.rule_ETA_329_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person" = true ∧
    x.premise "the person fails to comply with a provision of Part IX" = true ∧
    x.premise "no other penalty is provided under Subdivision F for that failure" = true ∧
    x.performed "Failing to comply with any Part IX provision for which no other penalty is provided under Subdivision F is a summary offence punishable by a fine not exceeding $1,000. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminOffences.rule_ETA_329_2, and_assoc]

end rule_ETA_329_2

namespace rule_ETA_330

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminOffences.rule_ETA_330 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every officer, director or agent of a person other than an individual" = true ∧
    x.premise "a person other than an individual is guilty of an offence under Part IX" = true ∧
    x.premise "the officer, director or agent directed, authorized, assented to, acquiesced in or participated in the commission of the offence" = true ∧
    x.performed "Where a non-individual commits a Part IX offence, every officer, director or agent who directed, authorized, assented to, acquiesced in or participated in its commission is a party to and guilty of the offence and liable to its punishment, whether or not the entity has been prosecuted or convicted. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminOffences.rule_ETA_330, and_assoc]

end rule_ETA_330

namespace rule_ETA_331

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminOffences.rule_ETA_331 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court in any prosecution or proceeding under Part IX" = true ∧
    x.performed "Notwithstanding the Criminal Code or any other law, the court has neither the power to impose less than the minimum fine or imprisonment fixed by Part IX nor the power to suspend sentence." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminOffences.rule_ETA_331, and_assoc]

end rule_ETA_331

namespace rule_ETA_332_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminOffences.rule_ETA_332_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an officer of the CRA, a member of the RCMP, or a person authorized by the Minister" = true ∧
    x.defeats "the Minister or a person acting for the Minister or for Her Majesty in right of Canada" = false ∧
    x.invoked "An information or complaint under Part IX may be laid or made by a CRA officer, an RCMP member, or a Minister-authorized person; any information or complaint purporting to be laid under Part IX is deemed laid by a Minister-authorized person and cannot be questioned for lack of authority except by the Minister or a person acting for the Minister or Her Majesty in right of Canada." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminOffences.rule_ETA_332_1, and_assoc]

end rule_ETA_332_1

namespace rule_ETA_332_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminOffences.rule_ETA_332_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an informant or complainant under Part IX" = true ∧
    x.invoked "An information or complaint for a Part IX offence may cover one or more offences, and no information, complaint, warrant, conviction or other proceeding is objectionable or insufficient because it relates to two or more offences." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminOffences.rule_ETA_332_2, and_assoc]

end rule_ETA_332_2

namespace rule_ETA_332_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminOffences.rule_ETA_332_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any court with territorial jurisdiction over the accused" = true ∧
    x.premise "the accused is resident, carrying on a commercial activity, found or apprehended, or in custody within the court's territorial jurisdiction" = true ∧
    x.invoked "An information or complaint for a Part IX offence may be heard, tried or determined by any court where the accused is resident, carrying on a commercial activity, found, apprehended, or in custody within its territorial jurisdiction, notwithstanding that the matter did not arise within that jurisdiction. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminOffences.rule_ETA_332_3, and_assoc]

end rule_ETA_332_3

namespace rule_ETA_332_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminOffences.rule_ETA_332_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an informant or complainant under Part IX" = true ∧
    x.premise "the information or complaint is laid or made on or before the day that is eight years after the day the matter arose" = true ∧
    x.candidate "A summary conviction information or complaint under the Criminal Code for a Part IX offence may be laid or made on or before the day that is eight years after the day the matter arose. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminOffences.rule_ETA_332_4, and_assoc]

end rule_ETA_332_4

end CaLaw.Semantics.NextOtherEtaAdminOffences
