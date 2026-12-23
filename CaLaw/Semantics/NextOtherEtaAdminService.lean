import CaLaw.Rules.EtaAdminService
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherEtaAdminService
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_ETA_333_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminService.rule_ETA_333_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the Minister is authorized or required to serve, issue or send a notice or other document on or to a person" = true ∧
    x.premise "the person is a partnership, a union, a society, club, association, organization or other body, or carries on business under a name or style other than the person's own name" = true ∧
    x.invoked "Where the Minister is authorized or required to serve, issue or send a notice or other document on or to a partnership, a union, a society, club, association, organization or other body, or a person carrying on business under another name or style, the notice or document may be addressed to the name of the partnership, union, body, or business name or style respectively (Minister and person defined in s. 123(1), outside this block). Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminService.rule_ETA_333_1, and_assoc]

end rule_ETA_333_1

namespace rule_ETA_333_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminService.rule_ETA_333_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the Minister is authorized or required to serve, issue or send a notice or other document on or to a person that carries on a business" = true ∧
    x.premise "for a partnership, the notice or document is served personally on one of the partners or left with an adult person employed at the partnership's place of business; or otherwise, it is left with an adult person employed at the person's place of business" = true ∧
    x.candidate "Where the Minister is authorized or required to serve, issue or send a notice or other document on or to a person carrying on a business, it is deemed validly served, issued or sent if (a) for a partnership, it is served personally on a partner or left with an adult person employed at the partnership's place of business, or (b) it is left with an adult person employed at the person's place of business. Adult person is a named gap (provincial age of majority). Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminService.rule_ETA_333_2, and_assoc]

end rule_ETA_333_2

namespace rule_ETA_334_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminService.rule_ETA_334_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the matter is sent by first class mail or its equivalent for the purposes of Part IX" = true ∧
    x.defeats "334(2)" = false ∧
    x.candidate "For Part IX and subject to subsection 334(2), anything sent by first class mail or its equivalent is deemed received by the addressee on the day it was mailed (FR text omits 'subject to subsection (2)', relying on s. 334(2)'s specific payment rule). First class mail or its equivalent is a named gap. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminService.rule_ETA_334_1, and_assoc]

end rule_ETA_334_1

namespace rule_ETA_334_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminService.rule_ETA_334_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the person is required under Part IX to pay or remit an amount" = true ∧
    x.candidate "A person required under Part IX to pay or remit an amount is not considered as having paid or remitted it until it is received by the Receiver General (FR: 'n'est réputé effectué que le jour de sa réception par le receveur général'; Receiver General defined in s. 123(1), outside this block). Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminService.rule_ETA_334_2, and_assoc]

end rule_ETA_334_2

namespace rule_ETA_335_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminService.rule_ETA_335_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Part IX or a Part IX regulation provides for sending by mail a request for information, a notice or a demand" = true ∧
    x.premise "an officer of the Canada Revenue Agency swears an affidavit before a commissioner or other person authorized to take affidavits" = true ∧
    x.premise "the affidavit sets out the officer's knowledge of the facts, that the item was sent by registered or certified mail on a named day to the addressee (indicating the address), and identifies as attached exhibits the post office certificate of registration (or true copy of the relevant portion) and a true copy of the request, notice or demand" = true ∧
    x.candidate "Where Part IX or its regulations provide for sending a request for information, notice or demand by mail, a sworn CRA officer's affidavit setting out knowledge of the facts, sending by registered or certified mail on a named day to the stated address, and attaching as exhibits the post office registration certificate (or true copy of the relevant portion) and a true copy of the request, notice or demand is evidence of the sending and of the request, notice or demand. Evidentiary weight under common law and the Canada Evidence Act is a named gap. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminService.rule_ETA_335_1, and_assoc]

end rule_ETA_335_1

namespace rule_ETA_335_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminService.rule_ETA_335_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Part IX or a Part IX regulation provides for personal service of a request for information, a notice or a demand" = true ∧
    x.premise "an officer of the Canada Revenue Agency swears an affidavit before a commissioner or other person authorized to take affidavits" = true ∧
    x.premise "the affidavit sets out the officer's knowledge of the facts, that the item was served personally on a named day on the person to whom it was directed, and identifies as an attached exhibit a true copy of the request, notice or demand" = true ∧
    x.candidate "Where Part IX or its regulations provide for personal service of a request for information, notice or demand, a sworn CRA officer's affidavit setting out knowledge of the facts, personal service on a named day on the intended recipient, and attaching a true copy of the request, notice or demand as an exhibit is evidence of the personal service and of the request, notice or demand. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminService.rule_ETA_335_2, and_assoc]

end rule_ETA_335_2

namespace rule_ETA_335_2_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminService.rule_ETA_335_2_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Part IX or a Part IX regulation provides for sending a notice to a person electronically" = true ∧
    x.premise "an officer of the Canada Revenue Agency swears an affidavit before a commissioner or other person authorized to take affidavits" = true ∧
    x.premise "the affidavit sets out (a) knowledge of the facts, (b) electronic sending to the person on a named day, and (c) identification as attached exhibits of copies of an electronic confirmation message and the notice" = true ∧
    x.candidate "Where Part IX or its regulations provide for sending a notice electronically, a sworn CRA officer's affidavit setting out knowledge of the facts, electronic sending on a named day, and attaching copies of an electronic confirmation message and of the notice as exhibits is evidence of the sending and of the notice. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminService.rule_ETA_335_2_1, and_assoc]

end rule_ETA_335_2_1

namespace rule_ETA_335_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminService.rule_ETA_335_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Part IX or a Part IX regulation requires a person to make a return, application, statement, answer or certificate" = true ∧
    x.premise "an officer of the Canada Revenue Agency swears an affidavit before a commissioner or other person authorized to take affidavits" = true ∧
    x.premise "the affidavit sets out that the officer has charge of the appropriate records and after careful examination and search has been unable to find that the document was made by that person" = true ∧
    x.candidate "Where Part IX or its regulations require a person to make a return, application, statement, answer or certificate, a sworn CRA officer's affidavit setting out charge of the appropriate records and inability after careful examination and search to find that the person made the document is evidence that the person did not make it. Careful examination and search is a named gap. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminService.rule_ETA_335_3, and_assoc]

end rule_ETA_335_3

namespace rule_ETA_335_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminService.rule_ETA_335_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Part IX or a Part IX regulation requires a person to make a return, application, statement, answer or certificate" = true ∧
    x.premise "an officer of the Canada Revenue Agency swears an affidavit before a commissioner or other person authorized to take affidavits" = true ∧
    x.premise "the affidavit sets out that the officer has charge of the appropriate records and after careful examination found the document was filed or made on a particular day" = true ∧
    x.candidate "Where Part IX or its regulations require a person to make a return, application, statement, answer or certificate, a sworn CRA officer's affidavit setting out charge of the appropriate records and that careful examination found the document was filed or made on a particular day is evidence that it was filed or made on that day and not before. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminService.rule_ETA_335_4, and_assoc]

end rule_ETA_335_4

namespace rule_ETA_335_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminService.rule_ETA_335_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "an officer of the Canada Revenue Agency swears an affidavit before a commissioner or other person authorized to take affidavits" = true ∧
    x.premise "the affidavit sets out that the officer has charge of the appropriate records and that an annexed document is a document, true copy, or print-out of an electronic document made by or on behalf of the Minister, a person exercising the Minister's powers, or a person" = true ∧
    x.candidate "A sworn CRA officer's affidavit setting out charge of the appropriate records and that an annexed document is a document, true copy, or print-out of an electronic document made by or on behalf of the Minister, a person exercising the Minister's powers, or a person is evidence of the nature and contents of the document. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminService.rule_ETA_335_5, and_assoc]

end rule_ETA_335_5

namespace rule_ETA_335_5_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminService.rule_ETA_335_5_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "an officer of the Canada Border Services Agency swears an affidavit before a commissioner or other person authorized to take affidavits" = true ∧
    x.premise "the affidavit sets out that the officer has charge of the appropriate records and that an annexed document is a document, true copy, or printout of an electronic document made by or on behalf of the Minister of Public Safety and Emergency Preparedness, a person exercising that Minister's powers, or a person" = true ∧
    x.candidate "A sworn CBSA officer's affidavit setting out charge of the appropriate records and that an annexed document is a document, true copy, or printout of an electronic document made by or on behalf of the Minister of Public Safety and Emergency Preparedness, a person exercising that Minister's powers, or a person is evidence of the nature and contents of the document. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminService.rule_ETA_335_5_1, and_assoc]

end rule_ETA_335_5_1

namespace rule_ETA_335_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminService.rule_ETA_335_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "an officer of the Canada Revenue Agency or the Canada Border Services Agency swears an affidavit before a commissioner or other person authorized to take affidavits" = true ∧
    x.premise "the affidavit sets out charge of the appropriate records, knowledge of the relevant agency's practice, that examination of the records shows a notice of assessment was mailed or otherwise sent to a person on a particular day under Part IX, and that after careful examination and search the officer was unable to find that a notice of objection or appeal was received within the time allowed" = true ∧
    x.candidate "A sworn CRA or CBSA officer's affidavit setting out charge of the appropriate records, knowledge of the agency's practice, that records show a notice of assessment was mailed or otherwise sent on a particular day under Part IX, and inability after careful examination and search to find a notice of objection or appeal received within the time allowed is evidence of the statements in the affidavit (assessment, notice of objection and notice of appeal governed by ss. 123(1), 301 and 306, outside this block). Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminService.rule_ETA_335_6, and_assoc]

end rule_ETA_335_6

namespace rule_ETA_335_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminService.rule_ETA_335_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a party offering affidavit evidence under section 335" = true ∧
    x.premise "evidence is offered under section 335 by an affidavit from which it appears that the affiant is an officer of the Canada Revenue Agency or the Canada Border Services Agency" = true ∧
    x.candidate "Where evidence is offered under section 335 by an affidavit from which it appears that the affiant is a CRA or CBSA officer, it is not necessary to prove the affiant's signature, that the affiant is such an officer, or the signature or official character of the person before whom the affidavit was sworn. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminService.rule_ETA_335_7, and_assoc]

end rule_ETA_335_7

namespace rule_ETA_335_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminService.rule_ETA_335_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the document purports to have been executed under or in the course of the administration or enforcement of Part IX over the written name of the Minister, Deputy Minister of National Revenue, Commissioner of Customs and Revenue, Commissioner, or an authorized officer" = true ∧
    x.premise "the document has not been called in question by the Minister or a person acting for the Minister or for Her Majesty in right of Canada" = true ∧
    x.candidate "Every document purporting to be executed under or in the course of the administration or enforcement of Part IX over the written name of the Minister, Deputy Minister of National Revenue, Commissioner of Customs and Revenue, Commissioner, or an officer authorized to exercise the Minister's powers or duties under Part IX is deemed signed, made and issued by that official, unless called in question by the Minister or a person acting for the Minister or for Her Majesty in right of Canada. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminService.rule_ETA_335_8, and_assoc]

end rule_ETA_335_8

namespace rule_ETA_335_8_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminService.rule_ETA_335_8_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the document purports to have been executed under or in the course of the administration or enforcement of Part IX over the written name of the Minister of Public Safety and Emergency Preparedness, the President of the Canada Border Services Agency, or an authorized officer" = true ∧
    x.premise "the document has not been called in question by that Minister or a person acting for that Minister or for Her Majesty in right of Canada" = true ∧
    x.candidate "Every document purporting to be executed under or in the course of the administration or enforcement of Part IX over the written name of the Minister of Public Safety and Emergency Preparedness, President of CBSA, or an officer authorized to exercise that Minister's powers or duties under Part IX is deemed signed, made and issued by that official, unless called in question by that Minister or a person acting for that Minister or for Her Majesty in right of Canada. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminService.rule_ETA_335_8_1, and_assoc]

end rule_ETA_335_8_1

namespace rule_ETA_335_10

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminService.rule_ETA_335_10 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the Minister is required or authorized under Part IX to send the notice or demand to the person" = true ∧
    x.premise "the notice or demand is mailed or sent electronically to the person" = true ∧
    x.candidate "For Part IX, if any notice or demand that the Minister is required or authorized under Part IX to send to a person is mailed or sent electronically to the person, the day of mailing or sending is presumed to be the date of the notice or demand. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminService.rule_ETA_335_10, and_assoc]

end rule_ETA_335_10

namespace rule_ETA_335_10_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminService.rule_ETA_335_10_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the notice or other communication does not refer to the business number of a person" = true ∧
    x.premise "it is made available in electronic format such that it can be read or perceived by a person or a computer system or other similar device (meaning posted by the Minister in the person's secure electronic account with the person's unrevoked authorization)" = true ∧
    x.premise "an electronic message informing the person that a notice or communication requiring immediate attention is available in the secure electronic account is sent to the electronic address most recently provided before that date by the person to the Minister for subsection 335(10.1)" = true ∧
    x.defeats "a notice or other communication that refers to the business number of a person" = false ∧
    x.candidate "For Part IX, a non-business-number notice or other communication made available in readable or perceivable electronic format is presumed sent and received on the date an electronic alert message is sent to the electronic address most recently provided before that date by the person to the Minister for subsection 335(10.1). A notice or communication is considered made available if posted by the Minister in the person's secure electronic account where the person authorized electronic availability and has not revoked that authorization before that date in a manner specified by the Minister. Secure electronic account and in a manner specified by the Minister are named gaps. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminService.rule_ETA_335_10_1, and_assoc]

end rule_ETA_335_10_1

namespace rule_ETA_335_10_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminService.rule_ETA_335_10_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the notice or other communication is made available in electronic format such that it can be read or perceived by a person or computer system or other similar device" = true ∧
    x.premise "the notice or other communication refers to the business number of a person" = true ∧
    x.premise "the person has not requested, at least 30 days before the posting date and in a manner specified by the Minister, that such notices or other communications be sent by mail" = true ∧
    x.candidate "For Part IX, a notice or other communication made available in readable or perceivable electronic format that refers to a person's business number is presumed sent and received on the date it is posted by the Minister in the secure electronic account for that business number, unless the person requested at least 30 days before that date, in a manner specified by the Minister, that such notices or communications be sent by mail. Business number is defined outside this block; secure electronic account and in a manner specified by the Minister are named gaps. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminService.rule_ETA_335_10_2, and_assoc]

end rule_ETA_335_10_2

namespace rule_ETA_335_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminService.rule_ETA_335_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a notice of assessment has been sent by the Minister as required under Part IX" = true ∧
    x.candidate "If a notice of assessment has been sent by the Minister as required under Part IX, the assessment is deemed to have been made on the day of sending of the notice of assessment. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminService.rule_ETA_335_11, and_assoc]

end rule_ETA_335_11

namespace rule_ETA_335_12

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminService.rule_ETA_335_12 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the proceeding is a prosecution for an offence under Part IX" = true ∧
    x.premise "a return, application, certificate, statement or answer required under Part IX or its regulations is produced purporting to have been filed, delivered, made or signed by or on behalf of the person charged" = true ∧
    x.candidate "In any prosecution for a Part IX offence, the production of a return, application, certificate, statement or answer required under Part IX or its regulations, purporting to have been filed, delivered, made or signed by or on behalf of the person charged, is evidence that it was filed, delivered, made or signed by or on behalf of that person. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminService.rule_ETA_335_12, and_assoc]

end rule_ETA_335_12

namespace rule_ETA_335_12_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminService.rule_ETA_335_12_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the Minister presents a document purporting to be a print-out of information in respect of a person received under section 278.1 by the Minister" = true ∧
    x.premise "for the prima facie proof prong, there is no evidence to the contrary" = true ∧
    x.candidate "For Part IX, a document presented by the Minister purporting to be a print-out of information in respect of a person received under section 278.1 by the Minister shall be received as evidence (FR: 'est admissible en preuve') and, in the absence of evidence to the contrary, is proof of the return filed by the person under section 278.1 (electronic filing under s. 278.1 is outside this block). Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminService.rule_ETA_335_12_1, and_assoc]

end rule_ETA_335_12_1

namespace rule_ETA_335_13

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminService.rule_ETA_335_13 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the proceeding is a proceeding under Part IX" = true ∧
    x.premise "a return, application, certificate, statement or answer required under Part IX or its regulations is produced purporting to have been filed, delivered, made or signed by or on behalf of a person" = true ∧
    x.candidate "In any proceedings under Part IX, the production of a return, application, certificate, statement or answer required under Part IX or its regulations, purporting to have been filed, delivered, made or signed by or on behalf of a person, is evidence that it was filed, delivered, made or signed by or on behalf of that person. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminService.rule_ETA_335_13, and_assoc]

end rule_ETA_335_13

namespace rule_ETA_335_14

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminService.rule_ETA_335_14 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the proceeding is a prosecution for an offence under Part IX" = true ∧
    x.premise "an officer of the Canada Revenue Agency swears an affidavit before a commissioner or other person authorized to take affidavits" = true ∧
    x.premise "the affidavit sets out that the officer has charge of the appropriate records and that an examination of the records shows an amount required under Part IX to be remitted to the Receiver General on account of tax, net tax, penalty or interest has not been received by the Receiver General" = true ∧
    x.candidate "In any prosecution for a Part IX offence, a sworn CRA officer's affidavit setting out charge of the appropriate records and that an examination shows an amount required under Part IX to be remitted to the Receiver General on account of tax, net tax, penalty or interest has not been received by the Receiver General is evidence of the statements contained in the affidavit (tax, net tax and Receiver General defined in s. 123(1), outside this block). Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminService.rule_ETA_335_14, and_assoc]

end rule_ETA_335_14

end CaLaw.Semantics.NextOtherEtaAdminService
