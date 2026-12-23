import CaLaw.Rules.EtaAdminPrivilegeConfidentiality
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherEtaAdminPrivilegeConfidentiality
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_apc_293_1_cu

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_1_cu x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Defines \"custodian\" for s. 293 as a person in whose custody a package is placed under s. 293(3)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_1_cu, and_assoc]

end rule_apc_293_1_cu

namespace rule_apc_293_1_jg

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_1_jg x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Defines \"judge\" for s. 293 as a judge of a superior court having jurisdiction in the province where the matter arises or a judge of the Federal Court." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_1_jg, and_assoc]

end rule_apc_293_1_jg

namespace rule_apc_293_1_lw

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_1_lw x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Defines \"lawyer\" for s. 293 as, in Quebec, an advocate, lawyer or notary, and in any other province, a barrister or solicitor." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_1_lw, and_assoc]

end rule_apc_293_1_lw

namespace rule_apc_293_1_of

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_1_of x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Defines \"officer\" for s. 293 as a person acting under the authority conferred by any of ss. 276 and 288 to 291 (cross-split dependency on eta-admin-records-inspections)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_1_of, and_assoc]

end rule_apc_293_1_of

namespace rule_apc_293_1_scp

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_1_scp x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Defines \"solicitor-client privilege\" for s. 293 (also referenced by s. 289.1(1)(b) in eta-admin-records-inspections) as the right, if any, that a person has in a superior court in the province where the matter arises to refuse to disclose an oral or documentary communication passing between the person and the person’s lawyer in professional confidence, except that an accounting record of a lawyer (including any supporting invoice, voucher or cheque) is deemed not to be such a communication." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_1_scp, and_assoc]

end rule_apc_293_1_scp

namespace rule_apc_293_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "lawyer prosecuted for failure to comply with a requirement under section 289" = true ∧
    x.premise "Lawyer is prosecuted for failure to comply with a section 289 requirement" = true ∧
    x.premise "(a) Believed on reasonable grounds that a client had solicitor-client privilege in respect of the information or document" = true ∧
    x.premise "(b) Communicated refusal to comply together with a privilege claim for a named client to the Minister or a duly authorized person" = true ∧
    x.candidate "Shall be acquitted if the lawyer establishes to the satisfaction of the court that the lawyer (a) believed on reasonable grounds that a client had solicitor-client privilege in respect of the information or document, and (b) communicated to the Minister or an authorized representative the lawyer's refusal to comply together with a claim of privilege on behalf of a named client." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_2, and_assoc]

end rule_apc_293_2

namespace rule_apc_293_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "officer seizing a document under section 290 in the possession of a lawyer" = true ∧
    x.premise "Under section 290, an officer is about to seize a document in the possession of a lawyer" = true ∧
    x.premise "The lawyer claims a named client has solicitor-client privilege in respect of the document" = true ∧
    x.performed "Where the lawyer claims a named client has solicitor-client privilege in respect of the document, the officer shall, without inspecting, examining or making copies of it: (a) seize the document and place it (with any other documents subject to the same claim for the same client) in a suitably sealed and identified package; and (b) place the package in the custody of the sheriff of the district or county, or a custodian agreed on in writing by the officer and lawyer." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_3, and_assoc]

end rule_apc_293_3

namespace rule_apc_293_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "officer and lawyer (where privilege is claimed under section 288 or 289)" = true ∧
    x.premise "Under section 288 an officer is about to inspect/examine a document in a lawyer's possession, OR under section 289 the Minister required provision of a document by a lawyer" = true ∧
    x.premise "The lawyer claims a named client has solicitor-client privilege in respect of the document" = true ∧
    x.performed "If under s. 288 an officer is about to inspect/examine a document in a lawyer's possession, or under s. 289 the Minister required provision of a document by a lawyer, and the lawyer claims a named client has solicitor-client privilege, no officer shall inspect or examine it and the lawyer shall (a) seal and identify it in a package (or, if agreed, allow pages to be initialed, numbered or suitably identified), and (b) retain and preserve it until produced to a judge and an order is issued under s. 293." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_4, and_assoc]

end rule_apc_293_4

namespace rule_apc_293_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "client, or lawyer on behalf of the client" = true ∧
    x.premise "A document is seized and placed in custody under subsection 293(3) or retained under subsection 293(4)" = true ∧
    x.premise "Paragraph (a) application made within 14 days on 3 clear days' notice; paragraph (b) service and expense payment within 6 days after the order" = true ∧
    x.invoked "Where a document is placed in custody under s. 293(3) or retained under s. 293(4), may: (a) within 14 days, on 3 clear days' notice of motion to the Deputy Attorney General of Canada, apply to a judge for an order fixing a day (not later than 21 days after the order) and place for determining privilege and requiring production; (b) serve a copy of the order on the Deputy Attorney General and (where applicable) the custodian within 6 days and pay estimated transport/safeguarding expenses to the custodian; and (c) if having proceeded under para. (b), apply at the appointed time and place for an order determining the question." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_5, and_assoc]

end rule_apc_293_5

namespace rule_apc_293_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "judge hearing an application under paragraph 293(5)(c)" = true ∧
    x.premise "An application is made under paragraph 293(5)(c)" = true ∧
    x.performed "Shall hear the application in camera; (a) may inspect the document if necessary and, if so, shall ensure it is repackaged and resealed; and (b) shall decide summarily, ordering release to the lawyer (and, per FR, releasing the lawyer from the s. 293(4) retention obligation) if privileged, or if not privileged ordering the custodian to deliver it (s. 293(3)) or the lawyer to make it available for inspection/examination (s. 293(4)) to the officer or Commissioner's designate, while delivering concise reasons identifying the document without divulging its details." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_6, and_assoc]

end rule_apc_293_6

namespace rule_apc_293_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "judge (on application of the Attorney General of Canada)" = true ∧
    x.premise "Document is in custody under subsection 293(3) or retained under subsection 293(4)" = true ∧
    x.premise "Application by the Attorney General of Canada" = true ∧
    x.premise "Judge satisfied neither client nor lawyer applied under paragraph 293(5)(a) or (having applied) under paragraph 293(5)(c)" = true ∧
    x.performed "Where a document is in custody under s. 293(3) or retained under s. 293(4) and the judge is satisfied that neither the client nor the lawyer applied under para. 293(5)(a) or (having applied) failed to apply under para. 293(5)(c), shall order (a) the custodian to deliver the document to the officer or Commissioner's designate (s. 293(3)), or (b) the lawyer to make it available for inspection/examination by the officer or Commissioner's designate (s. 293(4))." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_7, and_assoc]

end rule_apc_293_7

namespace rule_apc_293_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "custodian" = true ∧
    x.performed "Shall deliver the document (a) to the lawyer in accordance with a consent executed by the officer or by/on behalf of the Deputy Attorney General or Commissioner, or a judge's order under s. 293; or (b) to the officer or Commissioner's designate in accordance with a consent executed by the lawyer or client, or a judge's order under s. 293." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_8, and_assoc]

end rule_apc_293_8

namespace rule_apc_293_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "client or lawyer applying under paragraph 293(5)(c)" = true ∧
    x.premise "The judge from the paragraph 293(5)(a) application cannot for any reason act or continue to act in the paragraph 293(5)(c) application" = true ∧
    x.invoked "Where the judge to whom an application is made under para. 293(5)(a) cannot for any reason act or continue to act in the application under para. 293(5)(c), the para. 293(5)(c) application may be made to another judge." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_9, and_assoc]

end rule_apc_293_9

namespace rule_apc_293_10

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_10 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "judge / court" = true ∧
    x.performed "No costs may be awarded on the disposition of any application under s. 293." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_10, and_assoc]

end rule_apc_293_10

namespace rule_apc_293_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "judge" = true ∧
    x.premise "A question arises as to the course to be followed under section 293 (other than subsection (2), (3) or (4)) with no express direction in section 293" = true ∧
    x.defeats "293(2)" = false ∧
    x.defeats "293(3)" = false ∧
    x.defeats "293(4)" = false ∧
    x.invoked "Where any question arises as to the course to be followed in connection with anything done or being done under s. 293 (other than s. 293(2), (3) or (4)) and there is no direction in s. 293, may give such direction as is most likely to carry out the object of allowing solicitor-client privilege for proper purposes." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_11, and_assoc]

end rule_apc_293_11

namespace rule_apc_293_12

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_12 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "custodian" = true ∧
    x.performed "Shall not deliver a document to any person except in accordance with an order of a judge or a consent under s. 293, or to any officer or servant of the custodian for the purposes of safeguarding the document." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_12, and_assoc]

end rule_apc_293_12

namespace rule_apc_293_13

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_13 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "officer" = true ∧
    x.performed "No officer shall inspect, examine or seize a document in the possession of a lawyer without giving the lawyer a reasonable opportunity to make a claim under s. 293." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_13, and_assoc]

end rule_apc_293_13

namespace rule_apc_293_14

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_14 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "judge" = true ∧
    x.premise "Document is in the custody of a custodian under section 293" = true ∧
    x.premise "Ex parte application by the lawyer" = true ∧
    x.invoked "At any time while a document is in the custody of a custodian under s. 293, may on ex parte application of the lawyer order and authorize the lawyer to examine or make a copy of the document in the presence of the custodian or judge, with necessary provisions ensuring repackaging and resealing without alteration or damage." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_14, and_assoc]

end rule_apc_293_14

namespace rule_apc_293_15

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_15 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "lawyer claiming solicitor-client privilege for the purpose of subsection 293(2), (3), or (4)" = true ∧
    x.premise "Lawyer makes a solicitor-client privilege claim for a named client for the purpose of subsection 293(2), (3), or (4)" = true ∧
    x.performed "Shall at the same time communicate to the Minister or a duly authorized person the client's last known address so that the Minister may endeavour to advise the client of the privilege claim and give the client an opportunity, if practicable within the time limited by s. 293, to waive the claim before determination by a judge or other tribunal." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_15, and_assoc]

end rule_apc_293_15

namespace rule_apc_293_16

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_16 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person" = true ∧
    x.performed "No person shall hinder, molest or interfere with any person doing anything authorized under s. 293 or prevent or attempt to prevent it; and notwithstanding any other Act or law, every person shall, unless unable to do so, do everything required under s. 293." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_293_16, and_assoc]

end rule_apc_293_16

namespace rule_apc_294

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_294 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every corporation resident in Canada or carrying on business or a commercial activity in Canada at any time in a taxation year" = true ∧
    x.premise "Corporation was resident in Canada or carried on business or a commercial activity in Canada at any time in a taxation year" = true ∧
    x.premise "Not dealing at arm's length with a non-resident person at any time in the year" = true ∧
    x.premise "Filed within six months after the end of the year" = true ∧
    x.performed "Shall, in respect of each non-resident person with whom it was not dealing at arm's length at any time in the year, file with the Minister, within six months after the end of the year, prescribed information for the year in respect of transactions with that person." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_294, and_assoc]

end rule_apc_294

namespace rule_apc_295_1_ag

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_1_ag x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Defines \"aboriginal government\" for s. 295 as an aboriginal government as defined in s. 2(1) of the Federal-Provincial Fiscal Arrangements Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_1_ag, and_assoc]

end rule_apc_295_1_ag

namespace rule_apc_295_1_ap

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_1_ap x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Defines \"authorized person\" for s. 295 as a person who is engaged or employed, or was formerly engaged or employed, by or on behalf of Her Majesty in right of Canada to assist in carrying out the provisions of the Excise Tax Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_1_ap, and_assoc]

end rule_apc_295_1_ap

namespace rule_apc_295_1_bn

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_1_bn x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Defines \"business number\" for s. 295 as the number (other than a Social Insurance Number) used by the Minister to identify (a) a Part IX registrant, (a.1) a person registered under Subdivision E of Division II, or (b) an applicant (other than an individual) for a Part IX rebate." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_1_bn, and_assoc]

end rule_apc_295_1_bn

namespace rule_apc_295_1_ci

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_1_ci x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Defines \"confidential information\" for s. 295 as information of any kind and in any form relating to one or more persons that is (a) obtained by or on behalf of the Minister for Part IX, or (b) prepared from such information, excluding non-identifying information; for applying ss. 295(3), (6), and (7) to a non-official representative of a government entity, includes only para. 295(5)(j) information." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_1_ci, and_assoc]

end rule_apc_295_1_ci

namespace rule_apc_295_1_ct

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_1_ct x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Defines \"contact information\" for s. 295 in respect of a business-number holder as name, address, telephone/facsimile number, preferred language, or similar Minister-specified information, including such information for trustees (trust), members (partnership), officers (corporation), or officers/members (other cases)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_1_ct, and_assoc]

end rule_apc_295_1_ct

namespace rule_apc_295_1_cp

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_1_cp x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Defines \"corporate information\" for s. 295 in respect of a corporate business-number holder as name (including incorporating authority number), date and jurisdiction of incorporation, and information on dissolution, reorganization, amalgamation, winding-up, or revival." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_1_cp, and_assoc]

end rule_apc_295_1_cp

namespace rule_apc_295_1_ca

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_1_ca x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Defines \"court of appeal\" for s. 295 as having the meaning assigned by s. 2 of the Criminal Code." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_1_ca, and_assoc]

end rule_apc_295_1_ca

namespace rule_apc_295_1_ge

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_1_ge x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Defines \"government entity\" for s. 295 as (a) a federal or provincial department or agency, (b) a municipality, (c) an aboriginal government, (d) a wholly Crown- or municipally-owned corporation (except directors’ qualifying shares), or (e) a Crown- or municipally-established administrative or regulatory board or commission." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_1_ge, and_assoc]

end rule_apc_295_1_ge

namespace rule_apc_295_1_mu

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_1_mu x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Defines \"municipality\" for s. 295 as excluding a local authority determined by the Minister to be a municipality under para. (b) of the definition \"municipality\" in s. 123(1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_1_mu, and_assoc]

end rule_apc_295_1_mu

namespace rule_apc_295_1_of

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_1_of x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Defines \"official\" for s. 295 (also referenced by s. 291(2) in eta-admin-records-inspections) as a person who is or was employed in the service of, occupies or occupied a position of responsibility in the service of, or is or was engaged by or on behalf of, Her Majesty in right of Canada or a province." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_1_of, and_assoc]

end rule_apc_295_1_of

namespace rule_apc_295_1_ri

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_1_ri x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Defines \"registration information\" for s. 295 in respect of a business-number holder as (a) legal form, (b) type of activities carried on or proposed, (c) dates of BN issuance, activity commencement, cessation/resumption, or BN change, and (d) reasons for cessation, resumption, or BN change." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_1_ri, and_assoc]

end rule_apc_295_1_ri

namespace rule_apc_295_1_rg

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_1_rg x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Defines \"representative of a government entity\" for s. 295 as a person employed in the service of, occupying a position of responsibility in the service of, or engaged by or on behalf of a government entity, including (for ss. 295(2), (3), (6), and (7)) former such persons." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_1_rg, and_assoc]

end rule_apc_295_1_rg

namespace rule_apc_295_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "official or other representative of a government entity" = true ∧
    x.performed "Except as authorized under s. 295, shall not knowingly (a) provide or allow to be provided any confidential information to any person, (b) allow any person access to confidential information, or (c) use confidential information other than in the course of the administration or enforcement of Part IX." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_2, and_assoc]

end rule_apc_295_2

namespace rule_apc_295_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "official or other representative of a government entity" = true ∧
    x.candidate "Despite any other Act of Parliament or other law, shall not be required, in connection with any legal proceedings, to give or produce evidence relating to any confidential information." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_3, and_assoc]

end rule_apc_295_3

namespace rule_apc_295_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "criminal proceedings and tax/CPP/EI administration or enforcement proceedings" = true ∧
    x.defeats "295(2)" = false ∧
    x.defeats "295(3)" = false ∧
    x.candidate "Subsections 295(2) and (3) do not apply in respect of (a) criminal proceedings (by indictment or summary conviction) commenced by laying an information or preferring an indictment under an Act of Parliament, or (b) legal proceedings relating to the administration or enforcement of the Excise Tax Act, CPP, EI Act, UI Act, or any other federal or provincial tax/duty statute." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_4, and_assoc]

end rule_apc_295_4

namespace rule_apc_295_4p1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_4p1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister" = true ∧
    x.premise "Confidential information relates to imminent danger of death or physical injury to any individual" = true ∧
    x.defeats "295(2)" = false ∧
    x.invoked "May provide to appropriate persons any confidential information relating to imminent danger of death or physical injury to any individual." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_4p1, and_assoc]

end rule_apc_295_4p1

namespace rule_apc_295_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "official" = true ∧
    x.defeats "295(5.01)" = false ∧
    x.defeats "295(2)" = false ∧
    x.invoked "Enumerates permitted disclosures and uses of confidential information under paras. (a)–(o): (a) ETA administration/enforcement; (b) determining a person's liability, obligation, refund, rebate, or ITC; (c) Minister-authorized or statutorily entitled persons; (d) intergovernmental fiscal policy, tax/benefit/collection programs, statistics, FINTRAC, CEBA, dental/rental benefits, and Criminal Code security reviews; (d.1) OAS s. 33.1(a), Criminal Code s. 462.48(3), and MLACMA orders; (e) FAA ss. 23–25; (f) de-identified compilation; (g) supervision/evaluation/discipline of an authorized person; (h) Library and Archives Canada; (i) providing a person's own information; (j) subject to s. 295(5.01), BN/name/contact/corporate/registration info to government-entity representatives; (k) provincial workers' compensation; (l) police investigation of Criminal Code offences against an official; (m) Chief Statistician/provincial statistical agencies; (n) tax treaties and listed international agreements; and (o) CRA informant-contract entitlement/status." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_5, and_assoc]

end rule_apc_295_5

namespace rule_apc_295_5p01

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_5p01 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "official providing information under paragraph 295(5)(j)" = true ∧
    x.premise "Information is sought to be provided under paragraph 295(5)(j) in connection with a government entity's program, activity or service" = true ∧
    x.performed "No information may be provided to a representative of a government entity under para. 295(5)(j) in connection with a program, activity or service unless the government entity uses the business number as an identifier in connection with that program, activity or service." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_5p01, and_assoc]

end rule_apc_295_5p01

namespace rule_apc_295_5p02

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_5p02 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister" = true ∧
    x.defeats "295(2)" = false ∧
    x.invoked "May, in connection with a program, activity or service provided or undertaken by the Minister, make available to the public the business number and name (including any trade name or other name used by) of the holder of a business number." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_5p02, and_assoc]

end rule_apc_295_5p02

namespace rule_apc_295_5p03

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_5p03 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "representative of a government entity" = true ∧
    x.premise "(a) A representative of the government entity was provided with the information pursuant to paragraph 295(5)(j)" = true ∧
    x.premise "(b) The government entity uses the business number as an identifier in connection with the program, activity or service" = true ∧
    x.defeats "295(2)" = false ∧
    x.invoked "May, in connection with a program, activity or service of the government entity, make available to the public the business number and name (including trade/other names) of a business-number holder if (a) a representative was provided that information under para. 295(5)(j), and (b) the government entity uses the business number as an identifier for that program, activity or service." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_5p03, and_assoc]

end rule_apc_295_5p03

namespace rule_apc_295_5p04

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_5p04 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "official" = true ∧
    x.premise "Official has reasonable grounds to believe the information will afford evidence of an act or omission in or outside Canada that, if committed in Canada, would be a serious offence listed in subparagraphs (a)(i), (ii), or (iii)" = true ∧
    x.defeats "295(2)" = false ∧
    x.invoked "May provide to a law enforcement officer of an appropriate police organization (a) confidential information where the official has reasonable grounds to believe it will afford evidence of listed serious offences (CFPOA s. 3; listed Criminal Code corruption, conspiracy, violent/property/laundering offences; 10+ year terrorism or criminal organization offences; minimum-sentence, 14-year/life, or 10-year bodily-harm/drug/weapon offences), and (b) information setting out those reasonable grounds." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_5p04, and_assoc]

end rule_apc_295_5p04

namespace rule_apc_295_5p05

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_5p05 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "official" = true ∧
    x.premise "Reasonable grounds to suspect the information would be relevant to an investigation under subparagraph (a)(i) or (ii)" = true ∧
    x.defeats "295(2)" = false ∧
    x.invoked "May provide to the head of a Schedule 3 recipient institution under the Security of Canada Information Disclosure Act (or a designated official) (a) confidential information where there are reasonable grounds to suspect it is relevant to an investigation of threats to the security of Canada (CSIS Act s. 2), a Criminal Code s. 2 terrorism offence, or a terrorism-related Criminal Code s. 462.31 offence, and (b) information setting out those reasonable grounds." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_5p05, and_assoc]

end rule_apc_295_5p05

namespace rule_apc_295_5p1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_5p1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "person presiding at a legal proceeding relating to the supervision, evaluation or discipline of an authorized person" = true ∧
    x.invoked "May order necessary measures to prevent confidential information from being used or provided for any purpose unrelated to the proceeding, including (a) holding a hearing in camera, (b) banning publication, (c) concealing identity, and (d) sealing proceeding records." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_5p1, and_assoc]

end rule_apc_295_5p1

namespace rule_apc_295_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "official or other representative of a government entity" = true ∧
    x.premise "For paragraph (b): consent of the person to whom the confidential information relates" = true ∧
    x.defeats "295(2)" = false ∧
    x.invoked "May provide confidential information relating to a person (a) to that person, and (b) with the consent of that person, to any other person." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_6, and_assoc]

end rule_apc_295_6

namespace rule_apc_295_6p1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_6p1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "official" = true ∧
    x.premise "Any person provides Minister-specified information sufficient to identify a single person and a number" = true ∧
    x.defeats "295(2)" = false ∧
    x.invoked "On being provided by any person with Minister-specified information sufficient to identify a single person and a number, may confirm or deny that both statements are true: (a) the identified person is registered under Subdivision E of Division II or Subdivision D of Division V, and (b) the number is the person's business number." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_6p1, and_assoc]

end rule_apc_295_6p1

namespace rule_apc_295_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister or person against whom an order or direction is made" = true ∧
    x.premise "Order or direction made in legal proceedings requiring an official or representative of a government entity to give or produce evidence relating to confidential information" = true ∧
    x.premise "Notice served on all interested parties" = true ∧
    x.invoked "An order or direction in legal proceedings requiring an official or government-entity representative to give or produce evidence relating to confidential information may, by notice served on all interested parties, be appealed forthwith to (a) the provincial court of appeal (if made by a provincially established court/tribunal, even when exercising federal jurisdiction), or (b) the Federal Court of Appeal (if made by a federally established court/tribunal)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_7, and_assoc]

end rule_apc_295_7

namespace rule_apc_295_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "appellate court hearing an appeal under subsection 295(7)" = true ∧
    x.invoked "May allow the appeal and quash the order or direction appealed from, or dismiss the appeal; the rules of practice and procedure governing appeals to that court apply with necessary modifications." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_8, and_assoc]

end rule_apc_295_8

namespace rule_apc_295_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "appeal instituted under subsection 295(7)" = true ∧
    x.premise "An appeal is instituted under subsection 295(7)" = true ∧
    x.candidate "An appeal instituted under s. 295(7) shall stay the operation of the order or direction appealed from until judgment is pronounced." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPrivilegeConfidentiality.rule_apc_295_9, and_assoc]

end rule_apc_295_9

end CaLaw.Semantics.NextOtherEtaAdminPrivilegeConfidentiality
