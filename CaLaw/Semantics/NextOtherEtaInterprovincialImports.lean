import CaLaw.Rules.EtaInterprovincialImports
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherEtaInterprovincialImports
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_IPI_220_01_PA

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_01_PA x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“provincial authority” means any department or agency of a province that is empowered under the laws of that province to collect, at the time when a specified motor vehicle is registered in the province, any specified provincial tax imposed in respect of the specified motor vehicle. The definition applies in Division IV.1." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_01_PA, and_assoc]

end rule_IPI_220_01_PA

namespace rule_IPI_220_01_SPT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_01_SPT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“specified provincial tax” means (a) for a vehicle registered in Nova Scotia, the tax imposed under Part IIA of the Revenue Act, S.N.S. 1995-96, c. 17; (b) for a vehicle registered in New Brunswick, the tax imposed under Part V of the Harmonized Sales Tax Act, S.N.B. 1997, c. H-1.01; (c) for a vehicle registered in Newfoundland and Labrador, the tax imposed under the Retail Sales Tax Act, R.S.N.L. 1990, c. R-15 (each as amended from time to time); and (d) for a vehicle registered in any other participating province, a prescribed tax." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_01_SPT, and_assoc]

end rule_IPI_220_01_SPT

namespace rule_IPI_220_01_SV

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_01_SV x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“specified value”, in respect of a specified motor vehicle that a person is required to register under the laws of a participating province relating to the registration of motor vehicles, means the value that would be attributed to the specified motor vehicle by the provincial authority for that province for the purpose of calculating the specified provincial tax payable if, at the time of registration, that tax were payable in respect of the specified motor vehicle." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_01_SV, and_assoc]

end rule_IPI_220_01_SV

namespace rule_IPI_220_01_TPP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_01_TPP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“tangible personal property” includes a mobile home that is not affixed to land and a floating home. The definition applies in Division IV.1." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_01_TPP, and_assoc]

end rule_IPI_220_01_TPP

namespace rule_IPI_220_02_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_02_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Carriers: where a particular person brings property into a province on behalf of another person, for the purposes of Division IV.1 the other person, and not the particular person, is deemed to have brought the property into the province." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_02_1, and_assoc]

end rule_IPI_220_02_1

namespace rule_IPI_220_03_1

abbrev CaseFacts := Findings (List IpiFact)

def typedGate (x : CaseFacts) : Bool := evalRuleIpiCond CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_03_1 x.facts

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_03_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The property is brought into the province in the course of transporting property from a place outside the province to another place outside the province" = true ∧
    x.premise "The property is not stored in the province for purposes that are not incidental to the transportation" = true ∧
    x.candidate "In transit: where at any time a person brings tangible personal property into a province in the course of transporting property from a place outside the province to another place outside the province, and the property is not stored in the province for purposes that are not incidental to the transportation, the person is deemed for the purposes of Division IV.1 not to have brought the property into the province at that time." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_03_1, and_assoc]

end rule_IPI_220_03_1

namespace rule_IPI_220_04_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_04_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a selected listed financial institution" = true ∧
    x.defeats "this Division" = false ∧
    x.candidate "Selected listed financial institutions: if tax under Division IV.1 would, in the absence of this section, become payable by a person when the person is a selected listed financial institution, that tax is not payable unless it is a prescribed amount of tax." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_04_1, and_assoc]

end rule_IPI_220_04_1

namespace rule_IPI_220_05_1

abbrev CaseFacts := Findings (List IpiFact)

def typedGate (x : CaseFacts) : Bool := evalRuleIpiCond CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_05_1 x.facts

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_05_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person who brings tangible personal property into a participating province from another province" = true ∧
    x.premise "Subject to Part IX" = true ∧
    x.premise "The property is tangible personal property brought into a participating province from another province" = true ∧
    x.defeats "this Part" = false ∧
    x.performed "Tax in participating province: subject to Part IX, if at a particular time a person brings tangible personal property into a participating province from another province, the person shall pay tax to Her Majesty in right of Canada equal to the amount determined in prescribed manner. The amount is prescribed, so no typed formula is stated; this statement records that." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_05_1, and_assoc]

end rule_IPI_220_05_1

namespace rule_IPI_220_05_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_05_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Tax under subsec. 220.05(1) on property brought into a participating province becomes payable (a) for a specified motor vehicle that the person is required to register under the laws of the province relating to the registration of motor vehicles, on the earlier of the day the person so registers the vehicle and the day on or before which the person is required to register the vehicle; and (b) in any other case, on the day the property is brought into the province." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_05_2, and_assoc]

end rule_IPI_220_05_2

namespace rule_IPI_220_05_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_05_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "220.05(1)" = false ∧
    x.candidate "No tax is payable under subsec. 220.05(1) (a) in respect of property that is included in Part I of Schedule X and is not prescribed property; or (b) in prescribed circumstances." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_05_3, and_assoc]

end rule_IPI_220_05_3

namespace rule_IPI_220_05_3_1

abbrev CaseFacts := Findings (List IpiFact)

def typedGate (x : CaseFacts) : Bool := evalRuleIpiCond CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_05_3_1 x.facts

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_05_3_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The recipient of the particular supply is a pension entity of a pension plan and the supplier is a participating employer of the pension plan" = true ∧
    x.premise "One of the para. (a) to (d) amounts determined under s. 172.1 is greater than zero" = true ∧
    x.defeats "220.05(1)" = false ∧
    x.candidate "Pension entities: no tax is payable under subsec. 220.05(1) in respect of property if a person that is a pension entity of a pension plan is the recipient of a particular supply of the property made by a participating employer of the pension plan and one of paras. (a) to (d) holds: the amount determined for B in the formula in para. 172.1(5)(c), the amount determined for the pension plan under the description of B in para. 172.1(5.1)(c), the amount determined for B in para. 172.1(6)(c) for every deemed supply of an employer resource, or the amount determined for the pension plan under the description of B in para. 172.1(6.1)(c) for every such supply, is greater than zero. Only the paragraph structure is stated here; the full s. 172.1 formula conditions stay in the provision text and are prose debt." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_05_3_1, and_assoc]

end rule_IPI_220_05_3_1

namespace rule_IPI_220_05_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_05_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "220.05(1)" = false ∧
    x.candidate "Application in offshore areas: subsec. 220.05(1) does not apply to property brought into the Nova Scotia offshore area or the Newfoundland offshore area by a person unless the property is brought into the area for consumption, use or supply in the course of an offshore activity." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_05_4, and_assoc]

end rule_IPI_220_05_4

namespace rule_IPI_220_06_1

abbrev CaseFacts := Findings (List IpiFact)

def typedGate (x : CaseFacts) : Bool := evalRuleIpiCond CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_06_1 x.facts

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_06_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a recipient of a taxable supply of tangible personal property from an unregistered non-resident supplier" = true ∧
    x.premise "Subject to Part IX" = true ∧
    x.premise "The supply is a taxable supply other than a zero-rated or prescribed supply" = true ∧
    x.premise "The supplier is a non-resident who is not registered under Subdivision D of Division V" = true ∧
    x.premise "The property is delivered or made available to the person in a participating province, or sent by mail or courier to an address in the participating province" = true ∧
    x.defeats "this Part" = false ∧
    x.defeats "a zero-rated or prescribed supply" = false ∧
    x.performed "Supply by unregistered non-resident: subject to Part IX, where a person is the recipient of a taxable supply (other than a zero-rated or prescribed supply) of tangible personal property that is, at a particular time, delivered or made available to the person in a participating province, or sent by mail or courier to an address in the participating province, by a non-resident supplier who is not registered under Subdivision D of Division V, the person shall pay tax to Her Majesty in right of Canada equal to A × B, where A is the tax rate for the participating province and B is (a) for an arm's length sale by a non-resident person, the lesser of the value of the consideration paid or payable for the supply and the fair market value of the property at the particular time (typed formula: provTaxRate × lesser(considerationValue, fairMarketValue), the para. (a) branch), (b) despite para. (a), for prescribed property supplied in prescribed circumstances, the value determined in the prescribed manner, and (c) in any other case, the fair market value of the property at the particular time. The para. (b) and (c) branches stay in prose; this statement records them." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_06_1, and_assoc]

end rule_IPI_220_06_1

namespace rule_IPI_220_06_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_06_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Tax under subsec. 220.06(1) in respect of property supplied to a person in a participating province becomes payable on the day the property is delivered or made available to the person in the province." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_06_2, and_assoc]

end rule_IPI_220_06_2

namespace rule_IPI_220_06_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_06_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "220.06(1)" = false ∧
    x.candidate "No tax is payable under subsec. 220.06(1) (a) in respect of property that is a specified motor vehicle that is required to be registered under the laws of a participating province relating to the registration of motor vehicles, or that is included in Part I of Schedule X and is not prescribed property; or (b) in prescribed circumstances." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_06_3, and_assoc]

end rule_IPI_220_06_3

namespace rule_IPI_220_06_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_06_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "220.06(1)" = false ∧
    x.candidate "Application in offshore areas: subsec. 220.06(1) does not apply to a supply of property that is delivered or made available to the recipient in the Nova Scotia offshore area or the Newfoundland offshore area, or that is sent to the recipient at an address in the Nova Scotia offshore area or the Newfoundland offshore area, unless the property is acquired by the recipient for consumption, use or supply in the course of an offshore activity." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_06_4, and_assoc]

end rule_IPI_220_06_4

namespace rule_IPI_220_07_1

abbrev CaseFacts := Findings (List IpiFact)

def typedGate (x : CaseFacts) : Bool := evalRuleIpiCond CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_07_1 x.facts

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_07_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person who brings a specified motor vehicle or commercial goods into a participating province from a place outside Canada" = true ∧
    x.premise "Subject to Part IX" = true ∧
    x.premise "The vehicle or goods are brought into a participating province from a place outside Canada" = true ∧
    x.premise "The person is liable under the Customs Act to pay duties on the vehicle or goods, or would be so liable if they were subject to duty" = true ∧
    x.defeats "this Part" = false ∧
    x.performed "Imported commercial goods: subject to Part IX, every person who brings into a participating province from a place outside Canada (a) a specified motor vehicle, or (b) goods that are accounted for as commercial goods (within the meaning assigned by subsec. 212.1(1)) under section 32 of the Customs Act and who is liable under that Act to pay duties on the vehicle or goods, or would be so liable if they were subject to duty, shall pay, in addition to the tax imposed under section 212, tax calculated at the tax rate for that participating province on the value of the vehicle or goods. Typed formula: provTaxRate × goodsValue." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_07_1, and_assoc]

end rule_IPI_220_07_1

namespace rule_IPI_220_07_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_07_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "220.07(1)" = false ∧
    x.candidate "Tax under subsec. 220.07(1) does not apply to (a) goods, other than a specified motor vehicle, brought into a participating province from a place outside Canada by a registrant (other than a registrant whose net tax is determined under section 225.1 or under Part IV or V of the Streamlined Accounting (GST/HST) Regulations) for consumption, use or supply exclusively in the course of commercial activities of the registrant; (b) a mobile home or a floating home that has been used or occupied in Canada as a place of residence for individuals; or (c) goods included in Schedule VII." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_07_2, and_assoc]

end rule_IPI_220_07_2

namespace rule_IPI_220_07_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_07_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Value of goods: for the purposes of s. 220.07, the value of goods brought into a province is equal to (a) for a specified motor vehicle that a person is required to register under the laws of the province relating to the registration of motor vehicles, the specified value; (b) for prescribed property brought into a province in prescribed circumstances, the value determined in prescribed manner; and (c) in any other case, the value of the goods determined in accordance with section 215." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_07_3, and_assoc]

end rule_IPI_220_07_3

namespace rule_IPI_220_07_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_07_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Tax under subsec. 220.07(1) on goods brought into a participating province by a person becomes payable by that person (a) for a specified motor vehicle that the person is required to register under the laws of the province relating to the registration of motor vehicles, on the earlier of the day the person so registers the vehicle and the day on or before which the person is required to register the vehicle; and (b) in any other case, on the day on which the goods are brought into the province." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_07_4, and_assoc]

end rule_IPI_220_07_4

namespace rule_IPI_220_07_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_07_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "220.07(1)" = false ∧
    x.candidate "Use in offshore areas: subsec. 220.07(1) does not apply to goods brought into the Nova Scotia offshore area or the Newfoundland offshore area by a person unless the goods are brought into the area for consumption, use or supply in the course of an offshore activity." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_07_5, and_assoc]

end rule_IPI_220_07_5

namespace rule_IPI_220_08_1

abbrev CaseFacts := Findings (List IpiFact)

def typedGate (x : CaseFacts) : Bool := evalRuleIpiCond CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_08_1 x.facts

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_08_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person resident in a participating province who is the recipient of a taxable supply of intangible personal property or a service acquired for consumption, use or supply in another participating province" = true ∧
    x.premise "Subject to Part IX" = true ∧
    x.premise "The person is resident in a participating province" = true ∧
    x.premise "The supply is made in a particular province and acquired for consumption, use or supply in whole or in part in a participating province that is not the particular province" = true ∧
    x.defeats "this Part" = false ∧
    x.performed "Tax in participating province: subject to Part IX, every person that is resident in a participating province and is the recipient of a taxable supply made in a particular province of intangible personal property or a service that is acquired by the person for consumption, use or supply in whole or in part in any participating province that is not the particular province must pay to Her Majesty in right of Canada, each time an amount of consideration for the supply becomes due or is paid without having become due, tax equal to the amount determined in prescribed manner. The amount is prescribed, so no typed formula is stated; this statement records that." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_08_1, and_assoc]

end rule_IPI_220_08_1

namespace rule_IPI_220_08_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_08_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Tax under subsec. 220.08(1) that is calculated on an amount of consideration for a supply that becomes due at any time, or is paid at any time without having become due, becomes payable at that time." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_08_2, and_assoc]

end rule_IPI_220_08_2

namespace rule_IPI_220_08_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_08_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "220.08(1)" = false ∧
    x.candidate "No tax is payable under subsec. 220.08(1) (a) in respect of a supply of intangible personal property or a service that is included in Part II of Schedule X and is not a prescribed supply; or (b) in prescribed circumstances." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_08_3, and_assoc]

end rule_IPI_220_08_3

namespace rule_IPI_220_08_3_1

abbrev CaseFacts := Findings (List IpiFact)

def typedGate (x : CaseFacts) : Bool := evalRuleIpiCond CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_08_3_1 x.facts

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_08_3_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The particular supply is made by a participating employer of a pension plan to a person that is a pension entity of the pension plan" = true ∧
    x.premise "One of the para. (a) to (d) amounts determined under s. 172.1 is greater than zero" = true ∧
    x.defeats "220.08(1)" = false ∧
    x.candidate "Pension entities: no tax is payable under subsec. 220.08(1) in respect of a particular supply of property or a service made by a participating employer of a pension plan to a person that is a pension entity of the pension plan if one of paras. (a) to (d) holds: the amount determined for B in the formula in para. 172.1(5)(c), the amount determined for the pension plan under the description of B in para. 172.1(5.1)(c), the amount determined for B in para. 172.1(6)(c) for every deemed supply of an employer resource, or the amount determined for the pension plan under the description of B in para. 172.1(6.1)(c) for every such supply, is greater than zero. Only the paragraph structure is stated here; the full s. 172.1 formula conditions stay in the provision text and are prose debt." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_08_3_1, and_assoc]

end rule_IPI_220_08_3_1

namespace rule_IPI_220_08_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_08_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "220.08(1)" = false ∧
    x.candidate "Application in offshore areas: subsec. 220.08(1) does not apply to a supply of property or a service made to a person who is resident in the Nova Scotia offshore area or the Newfoundland offshore area unless the property or service is acquired for consumption, use or supply in the course of an offshore activity or the person is also resident in a participating province that is not an offshore area." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_08_4, and_assoc]

end rule_IPI_220_08_4

namespace rule_IPI_220_08_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_08_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Use in offshore areas: for the purposes of subsec. 220.08(1), a person that acquires property or a service for consumption, use or supply in the Nova Scotia offshore area or the Newfoundland offshore area is deemed to acquire the property or service for consumption, use or supply in that area only to the extent that it is acquired for consumption, use or supply in that area in the course of an offshore activity." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_08_5, and_assoc]

end rule_IPI_220_08_5

namespace rule_IPI_220_09_1

abbrev CaseFacts := Findings (List IpiFact)

def typedGate (x : CaseFacts) : Bool := evalRuleIpiCond CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_09_1 x.facts

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_09_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person by whom tax under this Division is payable" = true ∧
    x.premise "Tax under this Division is payable by the person" = true ∧
    x.performed "Returns and payment: where tax under Division IV.1 becomes payable by a person, (a) where the person is a registrant, the person shall, on or before the day on or before which the person's return under section 238 for the reporting period in which the tax became payable is required to be filed, pay the tax to the Receiver General and report the tax in that return; and (b) in any other case, the person shall, on or before the last day of the month following the calendar month in which the tax became payable, pay the tax to the Receiver General and file with the Minister in prescribed manner a return in respect of the tax in prescribed form containing prescribed information." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_09_1, and_assoc]

end rule_IPI_220_09_1

namespace rule_IPI_220_09_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_09_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Exception: despite subsec. 220.09(1), if the tax under section 220.05, 220.06 or 220.07 is payable to Her Majesty in right of Canada by a person in respect of a specified motor vehicle that the person is required to register under the laws of a participating province relating to the registration of motor vehicles, the person shall pay the tax to the provincial authority in its capacity as agent of Her Majesty in right of Canada at the earlier of the time at which the person registers the vehicle and the time at or before which the person is required to register it, and (a) if the person is a registrant, the person is not required to report the tax in a return; and (b) if the person is not a registrant, the person is not required to file a return in respect of the tax." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_09_2, and_assoc]

end rule_IPI_220_09_2

namespace rule_IPI_220_09_3

abbrev CaseFacts := Findings (List IpiFact)

def typedGate (x : CaseFacts) : Bool := evalRuleIpiCond CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_09_3 x.facts

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_09_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person by whom tax under this Division is payable" = true ∧
    x.premise "All or any portion of the tax payable is an amount prescribed for the purpose of subsec. 234(3)" = true ∧
    x.performed "Deduction for prescribed amount: where tax under Division IV.1 becomes payable by a person and all or any portion of that tax is an amount that is prescribed for the purpose of subsec. 234(3), that amount shall be deducted from the tax payable in determining the amount required under subsec. 220.09(1) to be paid. Typed formula: taxPayable − prescribedDeduction, floored at zero because a deduction from an amount payable cannot make it negative." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_09_3, and_assoc]

end rule_IPI_220_09_3

namespace rule_IPI_220_09_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_09_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "No return required: where the amount that a person is required to pay to the Receiver General under subsec. 220.09(1) is nil, the person is not required to file a return under this Division." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaInterprovincialImports.rule_IPI_220_09_4, and_assoc]

end rule_IPI_220_09_4

end CaLaw.Semantics.NextOtherEtaInterprovincialImports
