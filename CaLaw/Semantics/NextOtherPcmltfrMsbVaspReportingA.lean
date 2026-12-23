import CaLaw.Rules.PcmltfrMsbVaspReportingA
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherPcmltfrMsbVaspReportingA
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_PCMLTFR_D_ACT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_ACT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Act means the Proceeds of Crime (Money Laundering) and Terrorist Financing Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_ACT, and_assoc]

end rule_PCMLTFR_D_ACT

namespace rule_PCMLTFR_D_CASH

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_CASH x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Cash means coins referred to in section 7 of the Currency Act, notes issued by the Bank of Canada under the Bank of Canada Act that are intended for circulation in Canada, or coins or bank notes of countries other than Canada. The referenced Currency Act and Bank of Canada Act provisions are not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_CASH, and_assoc]

end rule_PCMLTFR_D_CASH

namespace rule_PCMLTFR_D_CENTRE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_CENTRE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In subsection 2(1) of the Act, Centre means the Financial Transactions and Reports Analysis Centre of Canada established by section 41 of the Act. That section is not encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_CENTRE, and_assoc]

end rule_PCMLTFR_D_CENTRE

namespace rule_PCMLTFR_D_CLIENT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_CLIENT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the person or entity engages in a financial transaction with another person or entity" = true ∧
    x.candidate "Client includes a person or entity that engages in a financial transaction with another person or entity. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_CLIENT, and_assoc]

end rule_PCMLTFR_D_CLIENT

namespace rule_PCMLTFR_D_CPS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_CPS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the service is provision and maintenance of a crowdfunding platform for use by other persons or entities" = true ∧
    x.premise "the purpose is raising funds or virtual currency for those users or persons or entities they specify" = true ∧
    x.candidate "Crowdfunding platform services means providing and maintaining a crowdfunding platform for others to raise funds or virtual currency for themselves or specified persons or entities. The nested crowdfunding platform and funds definitions are named gaps. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_CPS, and_assoc]

end rule_PCMLTFR_D_CPS

namespace rule_PCMLTFR_D_EFT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_EFT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a transmission of instructions that is initiated and finally received by the same person or entity is included" = true ∧
    x.premise "in the case of SWIFT messages, only SWIFT MT-103 messages and their equivalent are included" = true ∧
    x.premise "paragraph (b) excludes a transmission that involves the beneficiary withdrawing cash from their account" = true ∧
    x.premise "paragraph (c) excludes a transmission that is carried out by means of a direct deposit or a pre-authorized debit" = true ∧
    x.premise "paragraph (d) excludes a transmission that is carried out by cheque imaging and presentment" = true ∧
    x.premise "paragraph (e) excludes a transmission that is both initiated and finally received by persons or entities that are acting to clear or settle payment obligations between themselves" = true ∧
    x.premise "paragraph (f) excludes a transmission that is initiated or finally received by a person or entity referred to in paragraphs 5(a) to (h.1) of the Act for the purpose of internal treasury management, including the management of their financial assets and liabilities, if one of the parties to the transaction is a subsidiary of the other or if they are subsidiaries of the same corporation" = true ∧
    x.candidate "Electronic funds transfer means electronic, magnetic, or optical transmission of instructions to transfer funds, including transmission initiated and finally received by the same person or entity, with the stated SWIFT limitation and exclusions. Repealed paragraph (a) carries no rule. The nested funds and SWIFT definitions are named gaps. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_EFT, and_assoc]

end rule_PCMLTFR_D_EFT

namespace rule_PCMLTFR_D_ENTITY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_ENTITY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the thing is a body corporate, trust, partnership, fund, or unincorporated association or organization" = true ∧
    x.candidate "Entity means a body corporate, trust, partnership, fund, or unincorporated association or organization. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_ENTITY, and_assoc]

end rule_PCMLTFR_D_ENTITY

namespace rule_PCMLTFR_D_FINAL_RECEIPT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_FINAL_RECEIPT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the recipient is the person or entity that is to make the remittance to a beneficiary" = true ∧
    x.candidate "Final receipt, for an electronic funds transfer, means receipt of the instructions by the person or entity that is to remit to a beneficiary. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_FINAL_RECEIPT, and_assoc]

end rule_PCMLTFR_D_FINAL_RECEIPT

namespace rule_PCMLTFR_D_FINANCIAL_ENTITY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_FINANCIAL_ENTITY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "paragraph (a) includes an entity that is referred to in any of paragraphs 5(a), (b) and (d) to (f) of the Act" = true ∧
    x.premise "paragraph (b) includes a financial services cooperative" = true ∧
    x.premise "paragraph (c) includes a life insurance company, or an entity that is a life insurance broker or agent, in respect of loans or prepaid payment products that it offers to the public and accounts that it maintains with respect to those loans or prepaid payment products" = true ∧
    x.premise "paragraph (c)(i) excludes loans that are made by the insurer to a policy holder if the insured person has a terminal illness that significantly reduces their life expectancy and the loan is secured by the value of an insurance policy" = true ∧
    x.premise "paragraph (c)(ii) excludes loans that are made by the insurer to the policy holder for the sole purpose of funding the life insurance policy" = true ∧
    x.premise "paragraph (c)(iii) excludes advance payments to which the policy holder is entitled that are made to them by the insurer" = true ∧
    x.premise "paragraph (d) includes a credit union central when it offers financial services to a person, or to an entity that is not a member of that credit union central" = true ∧
    x.premise "paragraph (e) includes a department, or an entity that is an agent of His Majesty in right of Canada or an agent or mandatary of His Majesty in right of a province, when it carries out an activity referred to in section 76" = true ∧
    x.candidate "Financial entity means an entity referred to in any of paragraphs 5(a), (b) and (d) to (f) of the Act; a financial services cooperative; a life insurance company, or an entity that is a life insurance broker or agent, in respect of loans or prepaid payment products that it offers to the public and accounts that it maintains with respect to those loans or prepaid payment products, other than the loans and advance payments described in subparagraphs (c)(i) to (iii); a credit union central when it offers financial services to a person, or to an entity that is not a member of that credit union central; and a department, or an entity that is an agent of His Majesty in right of Canada or an agent or mandatary of His Majesty in right of a province, when it carries out an activity referred to in section 76 of the Regulations. Nested financial services cooperative, life insurance company, life insurance broker or agent, credit union central, and prepaid payment product definitions, paragraphs 5(a), (b) and (d) to (f) of the Act, and section 76 of the Regulations are named gaps. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_FINANCIAL_ENTITY, and_assoc]

end rule_PCMLTFR_D_FINANCIAL_ENTITY

namespace rule_PCMLTFR_D_FMSB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_FMSB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the person or entity is referred to in Act paragraph 5(h.1)" = true ∧
    x.candidate "Foreign money services business means a person or entity referred to in Act paragraph 5(h.1). That Act paragraph is not encoded in this block. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_FMSB, and_assoc]

end rule_PCMLTFR_D_FMSB

namespace rule_PCMLTFR_D_INITIATION

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_INITIATION x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the transmission is the first transmission of the instructions for the transfer of funds" = true ∧
    x.candidate "Initiation, for an electronic funds transfer, means the first transmission of the instructions for the transfer of funds. The nested funds definition is a named gap. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_INITIATION, and_assoc]

end rule_PCMLTFR_D_INITIATION

namespace rule_PCMLTFR_D_IEFT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_IEFT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the electronic funds transfer is not for the transfer of funds within Canada" = true ∧
    x.candidate "International electronic funds transfer means an electronic funds transfer other than one for the transfer of funds within Canada. The nested funds definition is a named gap. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_IEFT, and_assoc]

end rule_PCMLTFR_D_IEFT

namespace rule_PCMLTFR_D_LARGE_CASH_RECORD

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_LARGE_CASH_RECORD x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the record indicates receipt of at least $10,000 in cash in a single transaction" = true ∧
    x.premise "paragraph (a) requires the date of the receipt" = true ∧
    x.premise "paragraph (b), if the amount is received for deposit into an account, requires the number of the account, the name of each account holder and the time of the deposit or an indication that the deposit is made in a night deposit box outside the recipient’s normal business hours" = true ∧
    x.premise "paragraph (c) requires the name and address of every other person or entity that is involved in the transaction, the nature of their principal business or their occupation and, in the case of a person, their date of birth" = true ∧
    x.premise "paragraph (d) requires the type and amount of each fiat currency involved in the receipt" = true ∧
    x.premise "paragraph (e) requires the method by which the cash is received" = true ∧
    x.premise "paragraph (f), if applicable, requires the exchange rates used and their source" = true ∧
    x.premise "paragraph (g) requires the number of every other account that is affected by the transaction, the type of account and the name of each account holder" = true ∧
    x.premise "paragraph (h) requires every reference number that is connected to the transaction and has a function equivalent to that of an account number" = true ∧
    x.premise "paragraph (i) requires the purpose of the transaction" = true ∧
    x.premise "paragraph (j) requires the following details of the remittance of, or in exchange for, the cash received" = true ∧
    x.premise "paragraph (j)(i) requires the method of remittance" = true ∧
    x.premise "paragraph (j)(ii), if the remittance is in funds, requires the type and amount of each type of funds involved" = true ∧
    x.premise "paragraph (j)(iii), if the remittance is not in funds, requires the type of remittance and its value, if different from the amount of cash received" = true ∧
    x.premise "paragraph (j)(iv) requires the name of every person or entity involved in the remittance and their account number or policy number or, if they have no account number or policy number, their identifying number" = true ∧
    x.premise "paragraph (k) applies if the amount is received by a dealer in precious metals and precious stones for the sale of precious metals, precious stones or jewellery" = true ∧
    x.premise "paragraph (k)(i) requires the type of precious metals, precious stones or jewellery" = true ∧
    x.premise "paragraph (k)(ii) requires the value of the precious metals, precious stones or jewellery, if different from the amount of cash received" = true ∧
    x.premise "paragraph (k)(iii) requires the wholesale value of the precious metals, precious stones or jewellery" = true ∧
    x.candidate "Large cash transaction record means a record of receipt of at least $10,000 in cash in a single transaction containing the listed receipt, account, party, currency, method, exchange rate, reference, purpose, remittance, and precious metals information. Nested fiat currency, funds, dealer in precious metals and precious stones, precious metal, precious stones, and jewellery definitions are named gaps. Prose conditions are marked debt under Design Plan v2. The $10,000 threshold remains prose because Cond has no reporting transaction domain; no formula is encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_LARGE_CASH_RECORD, and_assoc]

end rule_PCMLTFR_D_LARGE_CASH_RECORD

namespace rule_PCMLTFR_D_LARGE_VC_RECORD

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_LARGE_VC_RECORD x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the record indicates receipt of at least $10,000 in virtual currency in a single transaction" = true ∧
    x.premise "paragraph (a) requires the date of the receipt" = true ∧
    x.premise "paragraph (b), if the amount is received for deposit into an account, requires the name of each account holder" = true ∧
    x.premise "paragraph (c) requires the name and address of every other person or entity that is involved in the transaction, the nature of their principal business or their occupation and, in the case of a person, their date of birth" = true ∧
    x.premise "paragraph (d) requires the type and amount of each virtual currency involved in the receipt" = true ∧
    x.premise "paragraph (e) requires the exchange rates used and their source" = true ∧
    x.premise "paragraph (f) requires the number of every other account that is affected by the transaction, the type of account and the name of each account holder" = true ∧
    x.premise "paragraph (g) requires every reference number that is connected to the transaction and has a function equivalent to that of an account number" = true ∧
    x.premise "paragraph (h) requires every transaction identifier, including the sending and receiving addresses" = true ∧
    x.premise "paragraph (i) applies if the amount is received by a dealer in precious metals and precious stones for the sale of precious metals, precious stones or jewellery" = true ∧
    x.premise "paragraph (i)(i) requires the type of precious metals, precious stones or jewellery" = true ∧
    x.premise "paragraph (i)(ii) requires the value of the precious metals, precious stones or jewellery, if different from the amount of virtual currency received" = true ∧
    x.premise "paragraph (i)(iii) requires the wholesale value of the precious metals, precious stones or jewellery" = true ∧
    x.candidate "Large virtual currency transaction record means a record of receipt of at least $10,000 in virtual currency in a single transaction containing the listed receipt, account, party, currency, exchange rate, reference, transaction identifier, and precious metals information. The French text of paragraph (e) adds “le cas échéant” (if applicable), which the English text of paragraph (e) does not state. Nested dealer in precious metals and precious stones, precious metal, precious stones, and jewellery definitions are named gaps. Prose conditions are marked debt under Design Plan v2. The $10,000 threshold remains prose because Cond has no reporting transaction domain; no formula is encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_LARGE_VC_RECORD, and_assoc]

end rule_PCMLTFR_D_LARGE_VC_RECORD

namespace rule_PCMLTFR_D_MSB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_MSB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the person or entity is referred to in Act paragraph 5(h)" = true ∧
    x.candidate "Money services business means a person or entity referred to in Act paragraph 5(h). That Act paragraph is not encoded in this block. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_MSB, and_assoc]

end rule_PCMLTFR_D_MSB

namespace rule_PCMLTFR_D_PERSON

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_PERSON x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the person is an individual" = true ∧
    x.candidate "Person means an individual. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_PERSON, and_assoc]

end rule_PCMLTFR_D_PERSON

namespace rule_PCMLTFR_D_PRESCRIBED

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_PRESCRIBED x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the prescription is made by regulations made by the Governor in Council" = true ∧
    x.candidate "Prescribed means prescribed by regulations made by the Governor in Council. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_PRESCRIBED, and_assoc]

end rule_PCMLTFR_D_PRESCRIBED

namespace rule_PCMLTFR_D_PUBLIC_BODY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_PUBLIC_BODY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "paragraph (a) covers a department or an agent of His Majesty in right of Canada or an agent or mandatary of His Majesty in right of a province" = true ∧
    x.premise "paragraph (b) covers an incorporated city or town, village, metropolitan authority, township, district, county, rural municipality or other incorporated municipal body in Canada or an agent or mandatary in Canada of any of them" = true ∧
    x.premise "paragraph (c) covers an organization that operates a public hospital and that is designated by the Minister of National Revenue as a hospital authority under the Excise Tax Act, or an agent or mandatary of such an organization" = true ∧
    x.candidate "Public body means the listed federal or provincial departments and agents, incorporated municipal bodies and their agents, and designated public hospital organizations and their agents. The Excise Tax Act hospital-authority designation is not encoded. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_PUBLIC_BODY, and_assoc]

end rule_PCMLTFR_D_PUBLIC_BODY

namespace rule_PCMLTFR_D_VIRTUAL_CURRENCY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_VIRTUAL_CURRENCY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "paragraph (a) covers a digital representation of value that can be used for payment or investment purposes" = true ∧
    x.premise "the digital representation is not a fiat currency" = true ∧
    x.premise "the digital representation can be readily exchanged for funds or for another virtual currency that can be readily exchanged for funds" = true ∧
    x.premise "paragraph (b) covers a private key of a cryptographic system that enables a person or entity to have access to a digital representation of value referred to in paragraph (a)" = true ∧
    x.candidate "Virtual currency means a qualifying digital representation of value or a private key giving access to one. The representation must be usable for payment or investment, not be fiat currency, and be readily exchangeable for funds or another qualifying virtual currency. Nested fiat currency and funds definitions are named gaps. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_D_VIRTUAL_CURRENCY, and_assoc]

end rule_PCMLTFR_D_VIRTUAL_CURRENCY

namespace rule_PCMLTFR_29_d1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_29_d1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For Act subparagraphs 5(h)(v) and (h.1)(v), crowdfunding platform services and cheque-cashing services are prescribed services. This scope provision is carried as a definition of prescribed services. Cheque-cashing services has no definition in regulation section 1 or Act section 2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_29_d1, and_assoc]

end rule_PCMLTFR_29_d1

namespace rule_PCMLTFR_30_1A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_30_1A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a money services business" = true ∧
    x.premise "the amount received is $10,000 or more in cash" = true ∧
    x.premise "the receipt is from a person or entity in a single transaction" = true ∧
    x.premise "the report includes the information set out in Schedule 1" = true ∧
    x.performed "Report receipt from a person or entity of at least $10,000 in cash in a single transaction to the Centre with Schedule 1 information. Schedule 1 is not encoded. Prose conditions are marked debt under Design Plan v2. The $10,000 threshold remains prose because Cond has no reporting transaction domain; no formula is encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_30_1A, and_assoc]

end rule_PCMLTFR_30_1A

namespace rule_PCMLTFR_30_1B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_30_1B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a money services business" = true ∧
    x.premise "the business initiates the transfer at the request of a person or entity" = true ∧
    x.premise "the international electronic funds transfer is $10,000 or more in a single transaction" = true ∧
    x.premise "the report includes the information set out in Schedule 2" = true ∧
    x.performed "Report initiation at the request of a person or entity of an international electronic funds transfer of at least $10,000 in a single transaction to the Centre with Schedule 2 information. Schedule 2 is not encoded. Prose conditions are marked debt under Design Plan v2. The $10,000 threshold remains prose because Cond has no reporting transaction domain; no formula is encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_30_1B, and_assoc]

end rule_PCMLTFR_30_1B

namespace rule_PCMLTFR_30_1C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_30_1C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a money services business" = true ∧
    x.premise "the business finally receives the international electronic funds transfer" = true ∧
    x.premise "the transfer is $10,000 or more in a single transaction" = true ∧
    x.premise "the report includes the information set out in Schedule 3" = true ∧
    x.performed "Report final receipt of an international electronic funds transfer of at least $10,000 in a single transaction to the Centre with Schedule 3 information. Schedule 3 is not encoded. Prose conditions are marked debt under Design Plan v2. The $10,000 threshold remains prose because Cond has no reporting transaction domain; no formula is encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_30_1C, and_assoc]

end rule_PCMLTFR_30_1C

namespace rule_PCMLTFR_30_1D

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_30_1D x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a money services business" = true ∧
    x.premise "the business initiates the transfer at the request of a person or entity" = true ∧
    x.premise "the international electronic funds transfer is $10,000 or more in a single transaction" = true ∧
    x.premise "the business also finally receives or is to finally receive the transfer" = true ∧
    x.premise "the report includes the information set out in Schedule 2" = true ∧
    x.performed "Report to the Centre the initiation of a qualifying international electronic funds transfer with Schedule 2 information when the business also finally receives or is to finally receive it, even though paragraph (b) also states an initiation report duty. Schedule 2 is not encoded. Prose conditions are marked debt under Design Plan v2. The $10,000 threshold remains prose because Cond has no reporting transaction domain; no formula is encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_30_1D, and_assoc]

end rule_PCMLTFR_30_1D

namespace rule_PCMLTFR_30_1E

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_30_1E x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a money services business" = true ∧
    x.premise "the business finally receives the international electronic funds transfer" = true ∧
    x.premise "the transfer is $10,000 or more in a single transaction" = true ∧
    x.premise "the business also initiated the transfer" = true ∧
    x.premise "the report includes the information set out in Schedule 3" = true ∧
    x.performed "Report to the Centre the final receipt of a qualifying international electronic funds transfer with Schedule 3 information when the business also initiated it, even though paragraph (c) also states a final receipt report duty. Schedule 3 is not encoded. Prose conditions are marked debt under Design Plan v2. The $10,000 threshold remains prose because Cond has no reporting transaction domain; no formula is encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_30_1E, and_assoc]

end rule_PCMLTFR_30_1E

namespace rule_PCMLTFR_30_1F

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_30_1F x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a money services business" = true ∧
    x.premise "the amount received is $10,000 or more in virtual currency" = true ∧
    x.premise "the receipt is from a person or entity in a single transaction" = true ∧
    x.premise "the report includes the information set out in Schedule 4" = true ∧
    x.performed "Report receipt from a person or entity of at least $10,000 in virtual currency in a single transaction to the Centre with Schedule 4 information. Schedule 4 is not encoded. Prose conditions are marked debt under Design Plan v2. The $10,000 threshold remains prose because Cond has no reporting transaction domain; no formula is encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_30_1F, and_assoc]

end rule_PCMLTFR_30_1F

namespace rule_PCMLTFR_30_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_30_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a money services business" = true ∧
    x.premise "the amount is received from a financial entity or public body, or from a person acting on behalf of a client that is a financial entity or public body" = true ∧
    x.defeats "30(1)(a)" = false ∧
    x.candidate "The paragraph 30(1)(a) cash report is not required when the amount comes from a financial entity or public body or from a person acting on behalf of such a client. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_30_2, and_assoc]

end rule_PCMLTFR_30_2

namespace rule_PCMLTFR_31

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_31 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a money services business" = true ∧
    x.premise "the amount is $10,000 or more in cash" = true ∧
    x.premise "the business receives it from a person or entity in a single transaction" = true ∧
    x.premise "the amount is not received from a financial entity or public body or from a person acting on behalf of such a client" = true ∧
    x.defeats "receipt from a financial entity or public body or from a person acting for such a client" = false ∧
    x.performed "Keep a large cash transaction record for each amount of at least $10,000 in cash received from a person or entity in a single transaction, subject to the stated source exclusion and the section 32.1 transport exemptions. Prose conditions are marked debt under Design Plan v2. The $10,000 threshold remains prose because Cond has no reporting transaction domain; no formula is encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_31, and_assoc]

end rule_PCMLTFR_31

namespace rule_PCMLTFR_32

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_32 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a money services business" = true ∧
    x.premise "the amount is $10,000 or more in virtual currency" = true ∧
    x.premise "the business receives it from a person or entity in a single transaction" = true ∧
    x.premise "the amount is not received from a financial entity or public body or from a person acting on behalf of such a client" = true ∧
    x.defeats "receipt from a financial entity or public body or from a person acting for such a client" = false ∧
    x.performed "Keep a large virtual currency transaction record for each amount of at least $10,000 in virtual currency received from a person or entity in a single transaction, subject to the stated source exclusion and the section 32.1 transport exemptions. Prose conditions are marked debt under Design Plan v2. The $10,000 threshold remains prose because Cond has no reporting transaction domain; no formula is encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_32, and_assoc]

end rule_PCMLTFR_32

namespace rule_PCMLTFR_32_d1_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_32_d1_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a money services business" = true ∧
    x.premise "the cash or virtual currency is received only for transport to or from a person or entity referred to in section 5 of the Act" = true ∧
    x.premise "the transport is carried out at the request of such a person or entity" = true ∧
    x.premise "the amount is not declared to the money services business and the business cannot readily determine it" = true ∧
    x.defeats "30(1)(a)" = false ∧
    x.defeats "30(1)(f)" = false ∧
    x.defeats "31" = false ∧
    x.defeats "32" = false ∧
    x.candidate "The money services business need not make the section 30 cash or virtual currency receipt reports or keep the section 31 or 32 records when the stated transport conditions hold. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_32_d1_A, and_assoc]

end rule_PCMLTFR_32_d1_A

namespace rule_PCMLTFR_32_d1_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_32_d1_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a money services business" = true ∧
    x.premise "the cash or virtual currency is received only for transport between the Bank of Canada and a person or entity in Canada" = true ∧
    x.defeats "30(1)(a)" = false ∧
    x.defeats "30(1)(f)" = false ∧
    x.defeats "31" = false ∧
    x.defeats "32" = false ∧
    x.candidate "The money services business need not make the section 30 cash or virtual currency receipt reports or keep the section 31 or 32 records when the stated transport conditions hold. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_32_d1_B, and_assoc]

end rule_PCMLTFR_32_d1_B

namespace rule_PCMLTFR_32_d1_C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_32_d1_C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a money services business" = true ∧
    x.premise "the cash or virtual currency is received only for transport between two places of business of the same person or entity" = true ∧
    x.premise "that person or entity is referred to in section 5 of the Act and requests the transport" = true ∧
    x.defeats "30(1)(a)" = false ∧
    x.defeats "30(1)(f)" = false ∧
    x.defeats "31" = false ∧
    x.defeats "32" = false ∧
    x.candidate "The money services business need not make the section 30 cash or virtual currency receipt reports or keep the section 31 or 32 records when the stated transport conditions hold. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_32_d1_C, and_assoc]

end rule_PCMLTFR_32_d1_C

namespace rule_PCMLTFR_33_1A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_33_1A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a foreign money services business" = true ∧
    x.premise "the amount received is $10,000 or more in cash" = true ∧
    x.premise "the receipt is from a person or entity in Canada in a single transaction" = true ∧
    x.premise "the report includes the information set out in Schedule 1" = true ∧
    x.performed "Report receipt from a person or entity in Canada of at least $10,000 in cash in a single transaction to the Centre with Schedule 1 information. Schedule 1 is not encoded. Prose conditions are marked debt under Design Plan v2. The $10,000 threshold remains prose because Cond has no reporting transaction domain; no formula is encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_33_1A, and_assoc]

end rule_PCMLTFR_33_1A

namespace rule_PCMLTFR_33_1B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_33_1B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a foreign money services business" = true ∧
    x.premise "the business initiates the transfer at the request of a person or entity in Canada" = true ∧
    x.premise "the electronic funds transfer is $10,000 or more in a single transaction" = true ∧
    x.premise "the transfer is sent or is to be sent from one country to another" = true ∧
    x.premise "the report includes the information set out in Schedule 2" = true ∧
    x.performed "Report initiation at the request of a person or entity in Canada of an electronic funds transfer of at least $10,000 in a single transaction to the Centre with Schedule 2 information if it is sent or to be sent internationally. Schedule 2 is not encoded. Prose conditions are marked debt under Design Plan v2. The $10,000 threshold remains prose because Cond has no reporting transaction domain; no formula is encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_33_1B, and_assoc]

end rule_PCMLTFR_33_1B

namespace rule_PCMLTFR_33_1C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_33_1C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a foreign money services business" = true ∧
    x.premise "the business finally receives the electronic funds transfer" = true ∧
    x.premise "the transfer is $10,000 or more in a single transaction" = true ∧
    x.premise "the transfer was sent from one country to another and the beneficiary is in Canada" = true ∧
    x.premise "the report includes the information set out in Schedule 3" = true ∧
    x.performed "Report final receipt of an electronic funds transfer of at least $10,000 in a single transaction to the Centre with Schedule 3 information if it was sent internationally and the beneficiary is in Canada. Schedule 3 is not encoded. Prose conditions are marked debt under Design Plan v2. The $10,000 threshold remains prose because Cond has no reporting transaction domain; no formula is encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_33_1C, and_assoc]

end rule_PCMLTFR_33_1C

namespace rule_PCMLTFR_33_1D

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_33_1D x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a foreign money services business" = true ∧
    x.premise "the business initiates the transfer at the request of a person or entity in Canada" = true ∧
    x.premise "the international electronic funds transfer is $10,000 or more in a single transaction" = true ∧
    x.premise "the business also finally receives or is to finally receive the transfer" = true ∧
    x.premise "the report includes the information set out in Schedule 2" = true ∧
    x.performed "Report to the Centre the initiation of a qualifying international electronic funds transfer with Schedule 2 information when the foreign business also finally receives or is to finally receive it. Schedule 2 is not encoded. Prose conditions are marked debt under Design Plan v2. The $10,000 threshold remains prose because Cond has no reporting transaction domain; no formula is encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_33_1D, and_assoc]

end rule_PCMLTFR_33_1D

namespace rule_PCMLTFR_33_1E

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_33_1E x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a foreign money services business" = true ∧
    x.premise "the business finally receives the international electronic funds transfer" = true ∧
    x.premise "the transfer is $10,000 or more in a single transaction" = true ∧
    x.premise "the business also initiated the transfer and the beneficiary is in Canada" = true ∧
    x.premise "the report includes the information set out in Schedule 3" = true ∧
    x.performed "Report to the Centre the final receipt of a qualifying international electronic funds transfer with Schedule 3 information when the foreign business also initiated it and the beneficiary is in Canada. Schedule 3 is not encoded. Prose conditions are marked debt under Design Plan v2. The $10,000 threshold remains prose because Cond has no reporting transaction domain; no formula is encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_33_1E, and_assoc]

end rule_PCMLTFR_33_1E

namespace rule_PCMLTFR_33_1F

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_33_1F x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a foreign money services business" = true ∧
    x.premise "the amount received is $10,000 or more in virtual currency" = true ∧
    x.premise "the receipt is from a person or entity in Canada in a single transaction" = true ∧
    x.premise "the report includes the information set out in Schedule 4" = true ∧
    x.performed "Report receipt from a person or entity in Canada of at least $10,000 in virtual currency in a single transaction to the Centre with Schedule 4 information. Schedule 4 is not encoded. Prose conditions are marked debt under Design Plan v2. The $10,000 threshold remains prose because Cond has no reporting transaction domain; no formula is encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_33_1F, and_assoc]

end rule_PCMLTFR_33_1F

namespace rule_PCMLTFR_33_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_33_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a foreign money services business" = true ∧
    x.premise "the amount is received from a financial entity or public body, or from a person acting on behalf of a client that is a financial entity or public body" = true ∧
    x.defeats "33(1)(a)" = false ∧
    x.candidate "The paragraph 33(1)(a) cash report is not required when the amount comes from a financial entity or public body or from a person acting on behalf of such a client. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_33_2, and_assoc]

end rule_PCMLTFR_33_2

namespace rule_PCMLTFR_34

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_34 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a foreign money services business" = true ∧
    x.premise "the amount is $10,000 or more in cash" = true ∧
    x.premise "the business receives it from a person or entity in Canada in a single transaction" = true ∧
    x.premise "the amount is not received from a financial entity or public body or from a person acting on behalf of such a client" = true ∧
    x.defeats "receipt from a financial entity or public body or from a person acting for such a client" = false ∧
    x.performed "Keep a large cash transaction record for each amount of at least $10,000 in cash received from a person or entity in Canada in a single transaction, subject to the stated source exclusion and the section 35.1 transport exemptions. Prose conditions are marked debt under Design Plan v2. The $10,000 threshold remains prose because Cond has no reporting transaction domain; no formula is encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_34, and_assoc]

end rule_PCMLTFR_34

namespace rule_PCMLTFR_35

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_35 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a foreign money services business" = true ∧
    x.premise "the amount is $10,000 or more in virtual currency" = true ∧
    x.premise "the business receives it from a person or entity in Canada in a single transaction" = true ∧
    x.premise "the amount is not received from a financial entity or public body or from a person acting on behalf of such a client" = true ∧
    x.defeats "receipt from a financial entity or public body or from a person acting for such a client" = false ∧
    x.performed "Keep a large virtual currency transaction record for each amount of at least $10,000 in virtual currency received from a person or entity in Canada in a single transaction, subject to the stated source exclusion and the section 35.1 transport exemptions. Prose conditions are marked debt under Design Plan v2. The $10,000 threshold remains prose because Cond has no reporting transaction domain; no formula is encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_35, and_assoc]

end rule_PCMLTFR_35

namespace rule_PCMLTFR_35_d1_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_35_d1_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a foreign money services business" = true ∧
    x.premise "the cash or virtual currency is received only for transport to or from a person or entity referred to in section 5 of the Act" = true ∧
    x.premise "the transport is carried out at the request of such a person or entity" = true ∧
    x.premise "the amount is not declared to the foreign money services business and the business cannot readily determine it" = true ∧
    x.defeats "33(1)(a)" = false ∧
    x.defeats "33(1)(f)" = false ∧
    x.defeats "34" = false ∧
    x.defeats "35" = false ∧
    x.candidate "The foreign money services business need not make the section 33 cash or virtual currency receipt reports or keep the section 34 or 35 records when the stated transport conditions hold. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_35_d1_A, and_assoc]

end rule_PCMLTFR_35_d1_A

namespace rule_PCMLTFR_35_d1_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_35_d1_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a foreign money services business" = true ∧
    x.premise "the cash or virtual currency is received only for transport between the Bank of Canada and a person or entity in Canada" = true ∧
    x.defeats "33(1)(a)" = false ∧
    x.defeats "33(1)(f)" = false ∧
    x.defeats "34" = false ∧
    x.defeats "35" = false ∧
    x.candidate "The foreign money services business need not make the section 33 cash or virtual currency receipt reports or keep the section 34 or 35 records when the stated transport conditions hold. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_35_d1_B, and_assoc]

end rule_PCMLTFR_35_d1_B

namespace rule_PCMLTFR_35_d1_C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_35_d1_C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a foreign money services business" = true ∧
    x.premise "the cash or virtual currency is received only for transport between two places of business of the same person or entity" = true ∧
    x.premise "that person or entity is referred to in section 5 of the Act and requests the transport" = true ∧
    x.defeats "33(1)(a)" = false ∧
    x.defeats "33(1)(f)" = false ∧
    x.defeats "34" = false ∧
    x.defeats "35" = false ∧
    x.candidate "The foreign money services business need not make the section 33 cash or virtual currency receipt reports or keep the section 34 or 35 records when the stated transport conditions hold. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PcmltfrMsbVaspReportingA.rule_PCMLTFR_35_d1_C, and_assoc]

end rule_PCMLTFR_35_d1_C

end CaLaw.Semantics.NextOtherPcmltfrMsbVaspReportingA
