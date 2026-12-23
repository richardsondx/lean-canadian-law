import CaLaw.Rules.EtaImportedTaxableSupplies
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherEtaImportedTaxableSupplies
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_ITS_217_CA

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_CA x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“Canadian activity” of a person means an activity of the person carried on, engaged in or conducted in Canada. The definition applies in Division IV." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_CA, and_assoc]

end rule_ITS_217_CA

namespace rule_ITS_217_CC

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_CC x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“ceding commission” means an amount paid to a particular insurer by another insurer under an agreement for the supply of a financial service that includes the issuance, renewal, variation or transfer of ownership of a policy of reinsurance issued by the other insurer in respect of one or more particular insurance policies issued by the particular insurer, which compensates the particular insurer for property acquired, manufactured or produced, and for services acquired or performed, exclusively in Canada by the particular insurer in order to issue and administer the particular insurance policies." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_CC, and_assoc]

end rule_ITS_217_CC

namespace rule_ITS_217_DUTY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_DUTY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“duty” means anything done by an employee in the course of, or in relation to, the office or employment of the employee." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_DUTY, and_assoc]

end rule_ITS_217_DUTY

namespace rule_ITS_217_EMP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_EMP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“employee” includes an individual who agrees to become an employee." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_EMP, and_assoc]

end rule_ITS_217_EMP

namespace rule_ITS_217_EC

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_EC x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“external charge” for a specified year of a qualifying taxpayer in respect of an outlay or expense described in any of paragraphs 217.1(2)(a) to (c) means the amount in respect of the outlay or expense determined by the formula A − B, where A is the deductible portion of the outlay or expense that may reasonably be regarded as applicable to a Canadian activity of the qualifying taxpayer, and B is the total of the amounts described in the definition (permitted deductions and returned commissions included in A). Typed formula: formulaAmountA − formulaAmountB." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_EC, and_assoc]

end rule_ITS_217_EC

namespace rule_ITS_217_ITS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_ITS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“imported taxable supply” means the supplies described in paragraphs (a) to (e) of the definition: taxable supplies of services made outside Canada to a person resident in Canada (para. (a), with the six exclusions in subparagraphs (i) to (vi)), the drop-shipment and related tangible personal property supplies in paragraphs (b) to (b.3), taxable supplies of intangible personal property made outside Canada (para. (c)) and made in Canada that are zero-rated only under s. 10 or 10.1 of Part V of Schedule VI (para. (c.1)), and the certificate supplies in paragraphs (d) and (e). Zero-rated and prescribed supplies are excluded where the paragraph says so. Only the chapeau structure is stated here; each paragraph's full conditions stay in the definition text and are prose debt." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_ITS, and_assoc]

end rule_ITS_217_ITS

namespace rule_ITS_217_LOAD

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_LOAD x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“loading” means any part of the value of the consideration for a supply of a financial service that is attributable to the listed administrative and other costs and expenses of the supplier, other than commissions for a specified financial service and the part of the value equal to the amounts in paragraphs (a) to (c) of the definition (the estimate of the net premium and any margin for risk transfer, the estimate of the default risk premium, or their total under the formula A + B in para. (c)). The para. (c) formula adds two estimates over unlike items and stays in prose; its statement records it." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_LOAD, and_assoc]

end rule_ITS_217_LOAD

namespace rule_ITS_217_MRT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_MRT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“margin for risk transfer” means an amount payable to a particular insurer by another insurer under an agreement for the supply of a financial service that includes the issuance, renewal, variation or transfer of ownership of a policy of reinsurance issued by the particular insurer, which exclusively represents compensation for the assumption, by the particular insurer, of the risk of potential future claims under particular insurance policies issued by the other insurer and is in addition to the estimate of the net premium of the policy of reinsurance." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_MRT, and_assoc]

end rule_ITS_217_MRT

namespace rule_ITS_217_PD

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_PD x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“permitted deduction” for a specified year of a qualifying taxpayer means an amount described in any of paragraphs (a) to (m) of the definition, including consideration and tax amounts in para. (a) and (b), prescribed provincial levies, deemed assistance repaid, arm's length consideration, qualifying compensation, interest, dividends, and the specified supply amounts in paragraphs (i) to (m). Only the paragraph structure is stated here; the full paragraph conditions stay in the definition text and are prose debt." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_PD, and_assoc]

end rule_ITS_217_PD

namespace rule_ITS_217_QCOMP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_QCOMP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“qualifying compensation” of an employee means any salary, wages and other remuneration of the employee and any other amount that is required to be included as income from an office or employment in computing the income of the employee for the purposes of the Income Tax Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_QCOMP, and_assoc]

end rule_ITS_217_QCOMP

namespace rule_ITS_217_QC

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_QC x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“qualifying consideration” for a specified year of a qualifying taxpayer in respect of an outlay made, or expense incurred, outside Canada means the amount in respect of the outlay or expense determined by the formula A − B, where A is the deductible portion of the outlay or expense that may reasonably be regarded as applicable to a Canadian activity of the qualifying taxpayer, and B is the total of the amounts described in the definition (permitted deductions, derivative cost and profit amounts, and returned commissions included in A). Typed formula: formulaAmountA − formulaAmountB." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_QC, and_assoc]

end rule_ITS_217_QC

namespace rule_ITS_217_QE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_QE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“qualifying establishment” means a permanent establishment as defined in subsection 123(1) or a permanent establishment as defined in subsection 132.1(2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_QE, and_assoc]

end rule_ITS_217_QE

namespace rule_ITS_217_QI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_QI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“qualifying instrument” means money, a credit card voucher, a charge card voucher or a financial instrument." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_QI, and_assoc]

end rule_ITS_217_QI

namespace rule_ITS_217_QS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_QS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“qualifying service” means a service or duty." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_QS, and_assoc]

end rule_ITS_217_QS

namespace rule_ITS_217_SALS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_SALS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“specified arm's length supply” means a supply (other than a specified derivative supply) of a financial service (other than a specified financial service) made to a qualifying taxpayer as part of a transaction or series of transactions in which all participants deal at arm's length with the qualifying taxpayer." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_SALS, and_assoc]

end rule_ITS_217_SALS

namespace rule_ITS_217_SDS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_SDS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“specified derivative supply” means a supply that is a supply of a financial service of issuing, renewing, varying or transferring the ownership of a financial instrument that is a derivative, or a supply made by an agent, salesperson or broker of arranging for such a transaction, and for which all or substantially all of the value of the consideration is attributable to the amounts in subparagraphs (i) and (ii) of para. (b) of the definition." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_SDS, and_assoc]

end rule_ITS_217_SDS

namespace rule_ITS_217_SFS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_SFS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“specified financial service” means a financial service supplied to a qualifying taxpayer by an agent, salesperson or broker of arranging for the issuance, renewal, variation or transfer of ownership of a financial instrument that is property of a person other than the agent, salesperson or broker." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_SFS, and_assoc]

end rule_ITS_217_SFS

namespace rule_ITS_217_SNALS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_SNALS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“specified non-arm's length supply” means a supply (other than a specified derivative supply) of a financial service (other than a specified financial service) that includes the issuance, renewal, variation or transfer of ownership of a qualifying instrument, made to a qualifying taxpayer as part of a transaction or series of transactions in which any participant does not deal at arm's length with the qualifying taxpayer." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_SNALS, and_assoc]

end rule_ITS_217_SNALS

namespace rule_ITS_217_SY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_SY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“specified year” of a person means the taxation year of the person in the para. (a) case, the fiscal year in the para. (b) case (a registrant not described in para. (a) or (b) of the definition taxation year in subsection 123(1)), and the calendar year in any other case." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_SY, and_assoc]

end rule_ITS_217_SY

namespace rule_ITS_217_TS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_TS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“taxing statute” of a country means a statute of the country, or of a state, province or other political subdivision of the country, that imposes a levy or charge of general application that is an income or profits tax." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_TS, and_assoc]

end rule_ITS_217_TS

namespace rule_ITS_217_TXN

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_TXN x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“transaction” includes an arrangement or event." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_TXN, and_assoc]

end rule_ITS_217_TXN

namespace rule_ITS_217_1_1

abbrev CaseFacts := Findings (List ImportedSupplyFact)

def typedGate (x : CaseFacts) : Bool := evalRuleImportedSupplyCond CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_1_1 x.facts

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The person is a financial institution at any time in the specified year" = true ∧
    x.premise "One of subparagraphs (b)(i) to (iv) holds at any time in the specified year" = true ∧
    x.candidate "A person is a qualifying taxpayer throughout a specified year of the person if the person is a financial institution at any time in the specified year and, at any time in the specified year, the person is resident in Canada, has a qualifying establishment in Canada, carries on an activity in Canada in the subpara. (iii) ownership case, or is a prescribed person or of a prescribed class." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_1_1, and_assoc]

end rule_ITS_217_1_1

namespace rule_ITS_217_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "An outlay made, or expense incurred, outside Canada includes any amount representing the outlays and expenses in paragraphs (a) to (e): property and service amounts in para. (a), adjustments in para. (b), reportable transaction amounts in para. (c), qualifying compensation in the resident case in para. (d), and allocations and related amounts in the non-resident case in para. (e). Only the paragraph structure is stated here; the full paragraph conditions stay in the provision text and are prose debt." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_1_2, and_assoc]

end rule_ITS_217_1_2

namespace rule_ITS_217_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Where there is a reference to a series of transactions, the series is deemed to include any related transactions completed in contemplation of the series." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_1_3, and_assoc]

end rule_ITS_217_1_3

namespace rule_ITS_217_1_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_1_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "An internal charge for a specified year: any part of an amount in respect of a transaction or dealing between a qualifying establishment of a qualifying taxpayer in Canada and another qualifying establishment of the taxpayer in another country is an internal charge for the specified year if the para. (a) criteria hold (the deduction test in subpara. (i) and the inclusion test in subpara. (ii) or (iii)) and the part is not an amount described in subparagraphs (b)(i) to (iv). Only the structure is stated here; the full criteria stay in the provision text and are prose debt." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_1_4, and_assoc]

end rule_ITS_217_1_4

namespace rule_ITS_217_1_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_1_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Separate entities: for the purposes of applying para. (4)(a) in respect of qualifying establishments in different countries, each establishment is deemed to be a distinct and separate enterprise dealing wholly independently, and transactions or dealings between the establishments and the remainder of the qualifying taxpayer are deemed to be supplies made on arm's length terms." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_1_5, and_assoc]

end rule_ITS_217_1_5

namespace rule_ITS_217_1_6

abbrev CaseFacts := Findings (List ImportedSupplyFact)

def typedGate (x : CaseFacts) : Bool := evalRuleImportedSupplyCond CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_1_6 x.facts

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_1_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The qualifying expenditure is greater than zero" = true ∧
    x.premise "Tax under s. 218.01 or subsec. 218.1(1.2) in respect of it becomes payable, or is paid without having become payable, during a reporting period in which the qualifying taxpayer is a registrant" = true ∧
    x.candidate "Qualifying rule for credits and rebates: if a qualifying expenditure amount is greater than zero and, during a reporting period in which the qualifying taxpayer is a registrant, tax under s. 218.01 or subsec. 218.1(1.2) in respect of it becomes payable or is paid, the attributable property or service is deemed to have been acquired at the time the outlay was made or expense incurred, the tax is deemed to be tax in respect of a supply of it, and the commercial activities extent is deemed to be the corresponding extent for the outlay or expense." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_1_6, and_assoc]

end rule_ITS_217_1_6

namespace rule_ITS_217_1_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_1_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Qualifying rule for credits and rebates, internal charge: if internal tax under s. 218.01 or subsec. 218.1(1.2) in respect of an internal charge becomes payable or is paid and the charge is determined in whole or in part on an outlay or expense outside Canada, the internal property or service is deemed to have been supplied at the time the outlay was made or expense incurred, the attributable portion of the internal tax is deemed to be tax in respect of that supply payable at the same time, and the commercial activities extent is deemed to be the corresponding extent for the outlay or expense." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_1_7, and_assoc]

end rule_ITS_217_1_7

namespace rule_ITS_217_1_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_1_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Input tax credits: for the purpose of determining an input tax credit of a qualifying taxpayer under s. 169, the reference in that section to “property or a service” is to be read as a reference to attributable property or an attributable service (para. (a)) or to internal property or an internal service (para. (b)), within the meaning of those terms in paras. 217.1(6)(a) and (7)(a)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_1_8, and_assoc]

end rule_ITS_217_1_8

namespace rule_ITS_217_2_1

abbrev CaseFacts := Findings (List ImportedSupplyFact)

def typedGate (x : CaseFacts) : Bool := evalRuleImportedSupplyCond CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_2_1 x.facts

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_2_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a qualifying taxpayer" = true ∧
    x.premise "The qualifying taxpayer is resident in Canada" = true ∧
    x.invoked "A qualifying taxpayer that is resident in Canada may elect to determine tax under s. 218.01 in accordance with para. 218.01(a) and tax under subsec. 218.1(1.2) in accordance with para. 218.1(1.2)(a) for each specified year during which the election is in effect." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_2_1, and_assoc]

end rule_ITS_217_2_1

namespace rule_ITS_217_2_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_2_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a qualifying taxpayer" = true ∧
    x.performed "An election under subsec. (1) shall be made in prescribed form containing prescribed information, set out the first specified year during which it is to be in effect, specify if subpara. 217.1(4)(a)(iii) is to apply in all cases, and be filed with the Minister in prescribed manner on or before the filing day for the s. 219 return for the first specified year." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_2_2, and_assoc]

end rule_ITS_217_2_2

namespace rule_ITS_217_2_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_2_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "An election made under subsec. (1) becomes effective on the first day of the specified year set out in the form." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_2_3, and_assoc]

end rule_ITS_217_2_3

namespace rule_ITS_217_2_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_2_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "An election ceases to have effect on the earlier of the first day of the specified year in which the qualifying taxpayer ceases to be resident in Canada and the day on which a revocation of the election becomes effective." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_2_4, and_assoc]

end rule_ITS_217_2_4

namespace rule_ITS_217_2_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_2_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a qualifying taxpayer" = true ∧
    x.invoked "A qualifying taxpayer that has made an election may revoke it, effective on the first day of a specified year that begins at least two years after the election became effective, by filing a notice of revocation in prescribed form and manner not later than the day the revocation is to become effective." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_2_5, and_assoc]

end rule_ITS_217_2_5

namespace rule_ITS_217_2_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_2_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a qualifying taxpayer" = true ∧
    x.performed "If a revocation becomes effective on a particular date, a subsequent election is not a valid election unless the first day of the specified year set out in it is at least two years after the day the revocation became effective." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_217_2_6, and_assoc]

end rule_ITS_217_2_6

namespace rule_ITS_218_1

abbrev CaseFacts := Findings (List ImportedSupplyFact)

def typedGate (x : CaseFacts) : Bool := evalRuleImportedSupplyCond CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_218_1 x.facts

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_218_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every recipient of an imported taxable supply" = true ∧
    x.premise "Subject to Part IX" = true ∧
    x.premise "The supply is an imported taxable supply" = true ∧
    x.defeats "this Part" = false ∧
    x.performed "Tax on imported taxable supplies: every recipient shall pay to Her Majesty in right of Canada tax calculated at the rate of 5% on the value of the consideration for the imported taxable supply." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_218_1, and_assoc]

end rule_ITS_218_1

namespace rule_ITS_218_01_1

abbrev CaseFacts := Findings (List ImportedSupplyFact)

def typedGate (x : CaseFacts) : Bool := evalRuleImportedSupplyCond CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_218_01_1 x.facts

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_218_01_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a qualifying taxpayer" = true ∧
    x.premise "Subject to Part IX" = true ∧
    x.premise "The para. (a) branch applies only if an election under subsec. 217.2(1) is in effect for the specified year" = true ∧
    x.defeats "this Part" = false ∧
    x.performed "Tax for qualifying taxpayers: every qualifying taxpayer shall, for each specified year, pay tax calculated at the rate of 5% on (a) if a s. 217.2(1) election is in effect, the amount determined by the formula A + B, where A is the total of internal charges for the year greater than zero and B is the total of external charges for the year greater than zero (typed formula: internalChargesTotal + externalChargesTotal, the para. (a) base), and (b) in any other case, the total of qualifying consideration amounts for the year greater than zero (that total stays in prose; the statement records it)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_218_01_1, and_assoc]

end rule_ITS_218_01_1

namespace rule_ITS_218_1_1A

abbrev CaseFacts := Findings (List ImportedSupplyFact)

def typedGate (x : CaseFacts) : Bool := evalRuleImportedSupplyCond CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_218_1_1A x.facts

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_218_1_1A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person resident in a participating province who is the recipient of an imported taxable supply of intangible personal property or a service" = true ∧
    x.premise "Subject to Part IX" = true ∧
    x.premise "The supply is acquired for consumption, use or supply in participating provinces to an extent that is prescribed" = true ∧
    x.defeats "this Part" = false ∧
    x.performed "Participating province tax, para. (1)(a) route: the person must, for each time consideration becomes due or is paid and for each participating province, pay, in addition to the s. 218 tax, tax equal to A × B × C, where A is the tax rate for the participating province, B is the value of the consideration paid or becoming due at that time, and C is the extent (as a percentage) to which the person acquired the property or service for consumption, use or supply in the participating province. Typed formula: provTaxRate × considerationValue × extentPercent." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_218_1_1A, and_assoc]

end rule_ITS_218_1_1A

namespace rule_ITS_218_1_1B

abbrev CaseFacts := Findings (List ImportedSupplyFact)

def typedGate (x : CaseFacts) : Bool := evalRuleImportedSupplyCond CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_218_1_1B x.facts

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_218_1_1B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person described in para. 218.1(1)(b)" = true ∧
    x.premise "Subject to Part IX" = true ∧
    x.premise "One of subparagraphs (1)(b)(i) to (iii) holds" = true ∧
    x.defeats "this Part" = false ∧
    x.performed "Participating province tax, para. (1)(b) route: a person in subpara. (i), (ii) or (iii) shall pay, each time consideration becomes due or is paid, in addition to the s. 218 tax, tax equal to A × B × C, where A is the tax rate for the particular participating province, B is the value of the consideration at that time, and C is 100% for an imported taxable supply of tangible personal property and, in any other case, the extent (as a percentage) of acquisition for consumption, use or supply in the particular province. Typed formula: provTaxRate × considerationValue × extentPercent, with extentPercent set to 1 for tangible personal property." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_218_1_1B, and_assoc]

end rule_ITS_218_1_1B

namespace rule_ITS_218_1_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_218_1_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Section 3 of Part II of Schedule IX applies for the purpose of subpara. (1)(b)(ii) (delivery in a province)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_218_1_1_1, and_assoc]

end rule_ITS_218_1_1_1

namespace rule_ITS_218_1_1_2

abbrev CaseFacts := Findings (List ImportedSupplyFact)

def typedGate (x : CaseFacts) : Bool := evalRuleImportedSupplyCond CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_218_1_1_2 x.facts

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_218_1_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a qualifying taxpayer" = true ∧
    x.premise "Subject to Part IX" = true ∧
    x.defeats "this Part" = false ∧
    x.performed "Participating province tax for qualifying taxpayers: every qualifying taxpayer resident in a participating province shall, for each specified year and each particular participating province, pay, in addition to the s. 218.01 tax, tax calculated at the tax rate for the particular province on (a) the election-branch amount A + B (internal charge amounts A1 × A2 and external charge amounts B1 × B2), or (b) in any other case, the total of qualifying consideration amounts C × D. These nested totals of products stay in prose; the Expr type cannot state them as one closed formula, and this statement says so." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_218_1_1_2, and_assoc]

end rule_ITS_218_1_1_2

namespace rule_ITS_218_1_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_218_1_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Despite s. 132.1, for the purposes of subsec. (1.2) a qualifying taxpayer is deemed to be resident in a province at any time if at that time the taxpayer has a qualifying establishment in the province or, in the resident-in-Canada case, meets a para. (b) incorporation, entity or trust condition." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_218_1_1_3, and_assoc]

end rule_ITS_218_1_1_3

namespace rule_ITS_218_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_218_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a selected listed financial institution" = true ∧
    x.defeats "218.1(1)" = false ∧
    x.candidate "If tax under subsec. (1) or (1.2) would become payable by a person when the person is a selected listed financial institution, the tax is not payable unless it is an amount described in para. (a), (b) or (c) (a prescribed amount for the s. 225.2(2) F description, an amount for property or a service acquired otherwise than in the course of an endeavour, or a prescribed amount)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_218_1_2, and_assoc]

end rule_ITS_218_1_2

namespace rule_ITS_218_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_218_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person resident in the Nova Scotia offshore area or the Newfoundland offshore area" = true ∧
    x.defeats "218.1(1)" = false ∧
    x.candidate "Subsection (1) does not apply to an imported taxable supply of intangible personal property or a service made to a person resident in the Nova Scotia offshore area or the Newfoundland offshore area (para. (a) conditions), or to an imported taxable supply of tangible personal property delivered in such an area (para. (b) condition)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_218_1_3, and_assoc]

end rule_ITS_218_1_3

namespace rule_ITS_218_1_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_218_1_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of subsec. (1), a person that acquires property or a service for consumption, use or supply in the Nova Scotia offshore area or the Newfoundland offshore area is deemed to acquire it for consumption, use or supply in that area only to the extent it is acquired for consumption, use or supply in that area in the course of an offshore activity." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_218_1_4, and_assoc]

end rule_ITS_218_1_4

namespace rule_ITS_218_2_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_218_2_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "218.01" = false ∧
    x.candidate "Tax under Division IV (other than tax under s. 218.01 or subsec. 218.1(1.2)) calculated on consideration that becomes due, or is paid without having become due, becomes payable at that time." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_218_2_1, and_assoc]

end rule_ITS_218_2_1

namespace rule_ITS_218_3_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_218_3_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Tax under s. 218.01 and subsec. 218.1(1.2) determined for a specified year becomes payable on the Income Tax Act filing-due date in the para. (a) case, and in any other case on the day that is six months after the end of the specified year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_218_3_1, and_assoc]

end rule_ITS_218_3_1

namespace rule_ITS_219_1

abbrev CaseFacts := Findings (List ImportedSupplyFact)

def typedGate (x : CaseFacts) : Bool := evalRuleImportedSupplyCond CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_219_1 x.facts

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_219_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person by whom tax under this Division is payable" = true ∧
    x.premise "Tax under this Division is payable by the person" = true ∧
    x.performed "Where tax under Division IV is payable by a person, the person shall pay the tax to the Receiver General and report or file as the section requires: a registrant pays on or before the s. 238 return day for the reporting period (reporting the tax in that return if not a qualifying taxpayer, or filing the prescribed return if a qualifying taxpayer), and any other person pays and files on or before the last day of the month following the calendar month in which the tax became payable." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_219_1, and_assoc]

end rule_ITS_219_1

namespace rule_ITS_220_IC

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_220_IC x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“intangible capital” of a specified person means any of the following consumed or used by the person in creating, developing or bringing into existence intangible personal property: all or part of a labour activity of the person, all or part of property (other than the para. (a) intangible personal property), or all or part of a service. The definition applies in s. 220." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_220_IC, and_assoc]

end rule_ITS_220_IC

namespace rule_ITS_220_IR

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_220_IR x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“intangible resource” of a specified person means all or part of intangible personal property supplied to, or created, developed or brought into existence by, the person that is not support capital of the person, intangible capital of the person, or any combination of those items." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_220_IR, and_assoc]

end rule_ITS_220_IR

namespace rule_ITS_220_LA

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_220_LA x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“labour activity” of a specified person means anything done by an employee of the specified person in the course of, or in relation to, the office or employment of the employee." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_220_LA, and_assoc]

end rule_ITS_220_LA

namespace rule_ITS_220_SC

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_220_SC x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“support capital” of a specified person means all or part of intangible personal property consumed or used by the person in creating, developing or bringing into existence property (other than intangible personal property) or in supporting, assisting or furthering a labour activity of the person." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_220_SC, and_assoc]

end rule_ITS_220_SC

namespace rule_ITS_220_SR

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_220_SR x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“support resource” of a specified person means the items in paragraphs (a) to (e): property and services that are not intangible capital, a labour activity that is not intangible capital, support capital, or any combination of those items." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_220_SR, and_assoc]

end rule_ITS_220_SR

namespace rule_ITS_220_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_220_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A person (other than a financial institution) is a specified person throughout a taxation year if the person carries on, at any time in the year, a business through a permanent establishment outside Canada and through a permanent establishment in Canada; a business of a person is a specified business throughout a taxation year if it is carried on, at any time in the year, in Canada through a permanent establishment of the person." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_220_2, and_assoc]

end rule_ITS_220_2

namespace rule_ITS_220_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_220_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Internal use of a support resource, or of an intangible resource, of a specified person occurs during a taxation year if the person uses outside Canada any part of the resource in relation to a specified business (para. (a)), or is permitted under the Income Tax Act (or would be if it applied) to allocate an amount in respect of a specified business as described in para. (b)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_220_3, and_assoc]

end rule_ITS_220_3

namespace rule_ITS_220_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_220_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Dealings between permanent establishments, support resource: if internal use of a support resource occurs during a taxation year, the specified person is deemed to have rendered and to be the recipient of a supply made outside Canada of a service of internally using the resource (and, if non-resident, to be resident in Canada); the supply is deemed not to be a service in respect of real property or tangible personal property situated outside Canada; the consideration value is deemed to be the total of fair market values as timed by para. (c); the consideration is deemed due and paid on the last day of the taxation year; and the person is deemed to have acquired the service for the same purpose as the support resource part." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_220_4, and_assoc]

end rule_ITS_220_4

namespace rule_ITS_220_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_220_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Dealings between permanent establishments, intangible resource: if internal use of an intangible resource occurs during a taxation year, the specified person is deemed to have made available and to be the recipient of a supply made outside Canada of the intangible personal property (and, if non-resident, to be resident in Canada); the supply is deemed not to be property relating to the listed outside-Canada matters; the consideration value is deemed to be the total of fair market values as timed by para. (c); the consideration is deemed due and paid on the last day of the taxation year; and the person is deemed to have acquired the property for the same purpose as the intangible resource part." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportedTaxableSupplies.rule_ITS_220_5, and_assoc]

end rule_ITS_220_5

end CaLaw.Semantics.NextOtherEtaImportedTaxableSupplies
