import CaLaw.Rules.PcmltfrMsbVaspReportingB
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherPcmltfrMsbVaspReportingB
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_PCMLTFR_124_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_124_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the person or entity is a financial entity, money services business, foreign money services business, or casino" = true ∧
    x.premise "the person or entity is required under SOR/2002-184 to keep a record in respect of an electronic funds transfer" = true ∧
    x.candidate "For section 9.5 of the Act, the prescribed persons or entities are financial entities, money services businesses, foreign money services businesses, and casinos that are required under SOR/2002-184 to keep a record in respect of an electronic funds transfer. Section 9.5 of the Act and the regulation-wide definition of casino (s. 1(2)) are external named gaps. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_124_1, and_assoc]

end rule_PCMLTFR_124_1

namespace rule_PCMLTFR_124_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_124_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "paragraph (a) includes electronic funds transfers as defined in subsection 1(2) that are SWIFT MT-103 messages or their equivalent" = true ∧
    x.premise "paragraph (b) includes international electronic funds transfers" = true ∧
    x.premise "carve-out in paragraph (b) (applying only to financial entities and casinos): excludes international electronic funds transfers carried out by means of a credit or debit card or a prepaid payment product if the beneficiary has an agreement with the payment service provider permitting payment by that means for the provision of goods and services" = true ∧
    x.defeats "card or prepaid payment product merchant transfers by financial entities and casinos" = false ∧
    x.candidate "For section 9.5 of the Act, the prescribed electronic funds transfers are (a) subsection 1(2) electronic funds transfers that are SWIFT MT-103 messages or their equivalent, and (b) international electronic funds transfers, excluding—only in respect of financial entities and casinos—card or prepaid payment product transfers where the beneficiary has an agreement with the payment service provider permitting payment by that means for goods and services. Section 9.5 of the Act and the external terms casino, prepaid payment product, beneficiary, and payment service provider are named gaps. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_124_2, and_assoc]

end rule_PCMLTFR_124_2

namespace rule_PCMLTFR_124_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_124_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "paragraph (a) prescribes the beneficiary's name and address" = true ∧
    x.premise "paragraph (b) prescribes, if applicable, the account number or other reference number, if any, of the beneficiary" = true ∧
    x.candidate "For paragraph 9.5(a) of the Act, the prescribed information is the beneficiary's name and address and, if applicable, the beneficiary's account number or other reference number, if any. Paragraph 9.5(a) of the Act and beneficiary are external named gaps. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_124_3, and_assoc]

end rule_PCMLTFR_124_3

namespace rule_PCMLTFR_124_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_124_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person or entity referred to in subsection 124(1)" = true ∧
    x.premise "the person or entity is referred to in subsection 124(1)" = true ∧
    x.premise "an electronic funds transfer is received by the person or entity" = true ∧
    x.premise "despite reasonable measures taken under paragraph 9.5(b) of the Act, the transfer does not have included with it any of the information required under paragraph 9.5(a) of the Act" = true ∧
    x.performed "Every person or entity referred to in subsection 124(1) must develop and apply written risk-based policies and procedures for determining whether to suspend or reject an incoming electronic funds transfer and what follow-up measures to take when, despite reasonable measures taken under paragraph 9.5(b) of the Act, the received transfer lacks any information required under paragraph 9.5(a) of the Act. English omits 'to' in 'referred in subsection (1)'; French reads 'visée au paragraphe (1)' with identical meaning. Paragraphs 9.5(a) and (b) of the Act are external named gaps. Prose conditions are marked debt under Design Plan v2." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_124_4, and_assoc]

end rule_PCMLTFR_124_4

namespace rule_PCMLTFR_124_d1_1A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_124_d1_1A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a financial entity, money services business, or foreign money services business" = true ∧
    x.premise "the actor is a financial entity, money services business, or foreign money services business" = true ∧
    x.premise "the actor is required under SOR/2002-184 to keep a record in respect of a virtual currency transfer" = true ∧
    x.premise "account number or other reference number is required if any exists" = true ∧
    x.performed "A financial entity, money services business, or foreign money services business required under SOR/2002-184 to keep a record in respect of a virtual currency transfer must include with the transfer the name, address, and (if any) account number or other reference number of both the person or entity who requested the transfer and the beneficiary. Beneficiary is an external named gap. Prose conditions are marked debt under Design Plan v2." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_124_d1_1A, and_assoc]

end rule_PCMLTFR_124_d1_1A

namespace rule_PCMLTFR_124_d1_1B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_124_d1_1B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a financial entity, money services business, or foreign money services business" = true ∧
    x.premise "the actor is a financial entity, money services business, or foreign money services business" = true ∧
    x.premise "the actor is required under SOR/2002-184 to keep a record in respect of a virtual currency transfer" = true ∧
    x.premise "the transfer is received by the actor" = true ∧
    x.performed "A financial entity, money services business, or foreign money services business required under SOR/2002-184 to keep a record in respect of a virtual currency transfer must take reasonable measures to ensure that any virtual currency transfer it receives includes the originator and beneficiary information referred to in paragraph 124.1(1)(a). Prose conditions are marked debt under Design Plan v2." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_124_d1_1B, and_assoc]

end rule_PCMLTFR_124_d1_1B

namespace rule_PCMLTFR_124_d1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_124_d1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person or entity referred to in subsection 124.1(1)" = true ∧
    x.premise "the person or entity is referred to in subsection 124.1(1)" = true ∧
    x.premise "a virtual currency transfer is received by the person or entity" = true ∧
    x.premise "despite reasonable measures taken under paragraph 124.1(1)(b), the transfer does not have included with it any of the information required under paragraph 124.1(1)(a)" = true ∧
    x.performed "Every person or entity referred to in subsection 124.1(1) must develop and apply written risk-based policies and procedures for determining whether to suspend or reject an incoming virtual currency transfer and what follow-up measures to take when, despite reasonable measures taken under paragraph 124.1(1)(b), the received transfer lacks any information required under paragraph 124.1(1)(a). Prose conditions are marked debt under Design Plan v2." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_124_d1_2, and_assoc]

end rule_PCMLTFR_124_d1_2

namespace rule_PCMLTFR_125

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_125 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person or entity required under SOR/2002-184 to convert the transaction amount into Canadian dollars" = true ∧
    x.premise "the transaction is conducted in a foreign currency or virtual currency" = true ∧
    x.premise "paragraph (a) applies when the Bank of Canada publishes an exchange rate for that foreign currency or virtual currency in effect at the time of the transaction" = true ∧
    x.premise "paragraph (b) applies only if no exchange rate is published by the Bank of Canada for that foreign currency or virtual currency, using the ordinary-course-of-business exchange rate at the time of the transaction" = true ∧
    x.performed "If a transaction is conducted in a foreign currency or virtual currency, its amount must be converted into Canadian dollars using (a) the exchange rate published by the Bank of Canada for that currency in effect at the time of the transaction, or (b) if no Bank of Canada exchange rate is published for that currency, the exchange rate the person or entity would use in the ordinary course of business at the time of the transaction. Foreign currency (FR: devise) is plain meaning; no typed formula is attached because the conditional Bank-of-Canada-first fallback is not expressible in the current Formula AST. Prose conditions are marked debt under Design Plan v2." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_125, and_assoc]

end rule_PCMLTFR_125

namespace rule_PCMLTFR_126

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_126 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the recipient person or entity is required under SOR/2002-184 to report the receipt from a person or entity of an amount in cash or to keep a large cash transaction record" = true ∧
    x.premise "amounts in cash received total $10,000 or more" = true ∧
    x.premise "the amounts are received in two or more transactions made within 24 consecutive hours" = true ∧
    x.premise "the recipient knows that (a) the transactions are conducted by the same person or entity, (b) the transactions are conducted on behalf of the same person or entity, or (c) the amounts are for the same beneficiary" = true ∧
    x.candidate "If a person or entity required under SOR/2002-184 to report the receipt of cash or keep a large cash transaction record receives cash amounts totalling $10,000 or more in two or more transactions made within 24 consecutive hours, those transactions are deemed to be a single transaction of $10,000 or more if that person or entity knows they are conducted by the same person or entity, conducted on behalf of the same person or entity, or for the same beneficiary. English states 'in two or more transactions' while French uses the plural 'les réceptions de sommes en espèces'; under R. v. Daoust, the clearer English two-or-more threshold gives the shared meaning. Window-aggregation machinery over a rolling 24-hour period is future machinery (prose debt); beneficiary is an external named gap. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_126, and_assoc]

end rule_PCMLTFR_126

namespace rule_PCMLTFR_127_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_127_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the person or entity is required under SOR/2002-184 to report the initiation of an international electronic funds transfer" = true ∧
    x.premise "two or more international electronic funds transfers totalling $10,000 or more are initiated within 24 consecutive hours" = true ∧
    x.premise "the person or entity knows that (a) the electronic funds transfers are initiated at the request of the same person or entity, (b) the requests are made on behalf of the same person or entity, or (c) the amounts are for the same beneficiary" = true ∧
    x.candidate "If a person or entity required under SOR/2002-184 to report the initiation of an international electronic funds transfer initiates two or more international electronic funds transfers totalling $10,000 or more within 24 consecutive hours, those transactions are deemed to be a single transaction of $10,000 or more if that person or entity knows that the transfers are initiated at the request of the same person or entity, the requests are made on behalf of the same person or entity, or the amounts are for the same beneficiary. English states 'two or more' while French uses the plural 'les télévirements internationaux'; under R. v. Daoust, two or more is the shared meaning. Window-aggregation machinery is future machinery (prose debt); beneficiary is an external named gap. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_127_1, and_assoc]

end rule_PCMLTFR_127_1

namespace rule_PCMLTFR_127_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_127_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the requests to initiate the electronic funds transfers are made by or on behalf of one of: (a) a public body; (b) a corporation or trust with minimum net assets of $75 million on its last audited balance sheet whose shares or units are traded on a Canadian stock exchange or a stock exchange designated under subsection 262(1) of the Income Tax Act and that operates in a country that is a member of the Financial Action Task Force; or (c) an administrator of a pension fund regulated under federal or provincial legislation" = true ∧
    x.defeats "127(1)" = false ∧
    x.candidate "Paragraphs 127(1)(a) and (b) do not apply if the requests to initiate the electronic funds transfers are made by or on behalf of (a) a public body, (b) a corporation or trust having minimum net assets of $75 million on its last audited balance sheet, whose shares or units trade on a Canadian stock exchange or a stock exchange designated under subsection 262(1) of the Income Tax Act, and that operates in a FATF member country, or (c) an administrator of a federally or provincially regulated pension fund. Paragraph 127(1)(c) (same beneficiary) is not displaced. Income Tax Act subsection 262(1) and FATF membership are external named gaps. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_127_2, and_assoc]

end rule_PCMLTFR_127_2

namespace rule_PCMLTFR_128_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_128_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the person or entity is required under SOR/2002-184 to report the final receipt of an electronic funds transfer" = true ∧
    x.premise "two or more electronic funds transfers totalling $10,000 or more are finally received within 24 consecutive hours" = true ∧
    x.premise "the person or entity knows that (a) the electronic funds transfers are initiated at the request of the same person or entity, or (b) the amounts are for the same beneficiary" = true ∧
    x.candidate "If a person or entity required under SOR/2002-184 to report the final receipt of an electronic funds transfer finally receives two or more electronic funds transfers totalling $10,000 or more within 24 consecutive hours, those transactions are deemed to be a single transaction of $10,000 or more if that person or entity knows that (a) the transfers are initiated at the request of the same person or entity or (b) the amounts are for the same beneficiary. English states 'two or more' while French uses the plural 'les télévirements'; under R. v. Daoust, two or more is the shared meaning. Window-aggregation machinery is future machinery (prose debt); beneficiary is an external named gap. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_128_1, and_assoc]

end rule_PCMLTFR_128_1

namespace rule_PCMLTFR_128_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_128_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the beneficiary is one of: (a) a public body; (b) a corporation or trust with minimum net assets of $75 million on its last audited balance sheet whose shares or units are traded on a Canadian stock exchange or a stock exchange designated under subsection 262(1) of the Income Tax Act and that operates in a country that is a member of the Financial Action Task Force; or (c) an administrator of a pension fund regulated under federal or provincial legislation" = true ∧
    x.defeats "128(1)" = false ∧
    x.candidate "Paragraph 128(1)(b) (same beneficiary) does not apply if the beneficiary is (a) a public body, (b) a corporation or trust having minimum net assets of $75 million on its last audited balance sheet, whose shares or units trade on a Canadian stock exchange or a stock exchange designated under subsection 262(1) of the Income Tax Act, and that operates in a FATF member country, or (c) an administrator of a federally or provincially regulated pension fund. Paragraph 128(1)(a) (same initiator) is not displaced. Beneficiary, Income Tax Act subsection 262(1), and FATF membership are external named gaps. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_128_2, and_assoc]

end rule_PCMLTFR_128_2

namespace rule_PCMLTFR_129_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_129_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the recipient person or entity is required under SOR/2002-184 to report the receipt from a person or entity of an amount in virtual currency or to keep a large virtual currency transaction record" = true ∧
    x.premise "amounts in virtual currency received total $10,000 or more" = true ∧
    x.premise "the amounts are received in two or more transactions made within 24 consecutive hours" = true ∧
    x.premise "the recipient knows that (a) the transactions are conducted by the same person or entity, (b) the transactions are conducted on behalf of the same person or entity, or (c) the amounts are for the same beneficiary" = true ∧
    x.candidate "If a person or entity required under SOR/2002-184 to report the receipt of virtual currency or keep a large virtual currency transaction record receives virtual currency amounts totalling $10,000 or more in two or more transactions made within 24 consecutive hours, those transactions are deemed to be a single transaction of $10,000 or more if that person or entity knows they are conducted by the same person or entity, conducted on behalf of the same person or entity, or for the same beneficiary. English states 'in two or more transactions' while French uses the plural 'les réceptions de sommes en monnaie virtuelle'; under R. v. Daoust, two or more is the shared meaning. Window-aggregation machinery is future machinery (prose debt); beneficiary is an external named gap. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_129_1, and_assoc]

end rule_PCMLTFR_129_1

namespace rule_PCMLTFR_129_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_129_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the beneficiary is one of: (a) a public body; (b) a corporation or trust with minimum net assets of $75 million on its last audited balance sheet whose shares or units are traded on a Canadian stock exchange or a stock exchange designated under subsection 262(1) of the Income Tax Act and that operates in a country that is a member of the Financial Action Task Force; or (c) an administrator of a pension fund regulated under federal or provincial legislation" = true ∧
    x.defeats "129(1)" = false ∧
    x.candidate "Paragraph 129(1)(c) (same beneficiary) does not apply if the beneficiary is (a) a public body, (b) a corporation or trust having minimum net assets of $75 million on its last audited balance sheet, whose shares or units trade on a Canadian stock exchange or a stock exchange designated under subsection 262(1) of the Income Tax Act, and that operates in a FATF member country, or (c) an administrator of a federally or provincially regulated pension fund. Paragraphs 129(1)(a) and (b) are not displaced. Beneficiary, Income Tax Act subsection 262(1), and FATF membership are external named gaps. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_129_2, and_assoc]

end rule_PCMLTFR_129_2

namespace rule_PCMLTFR_131_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_131_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a sender required to make a report to the Centre under SOR/2002-184" = true ∧
    x.premise "a report is required to be made to the Centre under SOR/2002-184" = true ∧
    x.premise "the sender has the technical capabilities to send the report electronically" = true ∧
    x.performed "A report required to be made to the Centre under SOR/2002-184 must be sent electronically in accordance with guidelines prepared by the Centre if the sender has the technical capabilities to do so. Centre guidelines are external administrative instruments (named gap). Prose conditions are marked debt under Design Plan v2." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_131_1, and_assoc]

end rule_PCMLTFR_131_1

namespace rule_PCMLTFR_131_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_131_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a sender required to make a report to the Centre under SOR/2002-184" = true ∧
    x.premise "a report is required to be made to the Centre under SOR/2002-184" = true ∧
    x.premise "the sender does not have the technical capabilities to send the report electronically" = true ∧
    x.performed "A report required to be made to the Centre under SOR/2002-184 must be sent in paper format in accordance with guidelines prepared by the Centre if the sender does not have the technical capabilities to send it electronically. Centre guidelines are external administrative instruments (named gap). Prose conditions are marked debt under Design Plan v2." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_131_2, and_assoc]

end rule_PCMLTFR_131_2

namespace rule_PCMLTFR_131_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_131_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person or entity making a report under Schedules 1 to 7" = true ∧
    x.premise "the person or entity knows information (including multiple pieces of information) falling within an item in Schedules 1 to 7" = true ∧
    x.performed "For greater certainty, although items in Schedules 1 to 7 are described in the singular, a person or entity must report all known information falling within an item (French: 'si plusieurs renseignements relevant d'un même article sont connus, la personne ou entité doit tous les fournir'). Schedules 1 to 7 are external named gaps. Prose conditions are marked debt under Design Plan v2." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_131_3, and_assoc]

end rule_PCMLTFR_131_3

namespace rule_PCMLTFR_132_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_132_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person or entity required to make an electronic funds transfer report" = true ∧
    x.premise "a report is required under SOR/2002-184 in respect of an electronic funds transfer" = true ∧
    x.premise "the five-working-day period runs after the day on which the person or entity initiates or finally receives the electronic funds transfer, as the case may be" = true ∧
    x.performed "A report required under SOR/2002-184 in respect of an electronic funds transfer must be sent to the Centre within five working days after the day on which the person or entity initiates or finally receives the electronic funds transfer, as the case may be. Working day is an external named gap. Prose conditions are marked debt under Design Plan v2." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_132_1, and_assoc]

end rule_PCMLTFR_132_1

namespace rule_PCMLTFR_132_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_132_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person or entity required to make a virtual currency receipt report" = true ∧
    x.premise "a report is required under SOR/2002-184 in respect of a receipt of an amount in virtual currency" = true ∧
    x.premise "the five-working-day period runs after the day on which the person or entity receives the amount" = true ∧
    x.performed "A report required under SOR/2002-184 in respect of a receipt of an amount in virtual currency must be sent to the Centre within five working days after the day on which the person or entity receives the amount. Working day is an external named gap. Prose conditions are marked debt under Design Plan v2." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_132_2, and_assoc]

end rule_PCMLTFR_132_2

namespace rule_PCMLTFR_132_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_132_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person or entity required to make a cash receipt or section 71 disbursement report" = true ∧
    x.premise "a report is required under SOR/2002-184 in respect of a receipt of an amount in cash or a disbursement referred to in section 71" = true ∧
    x.premise "the 15-day period runs after the day on which the person or entity receives the amount or makes the disbursement, as the case may be" = true ∧
    x.performed "A report required under SOR/2002-184 in respect of a receipt of an amount in cash or a disbursement referred to in section 71 must be sent to the Centre within 15 days after the day on which the person or entity receives the amount or makes the disbursement, as the case may be. Section 71 (casino disbursement) is an external named gap. Prose conditions are marked debt under Design Plan v2." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingB.rule_PCMLTFR_132_3, and_assoc]

end rule_PCMLTFR_132_3

end CaLaw.Semantics.NextOtherPcmltfrMsbVaspReportingB
