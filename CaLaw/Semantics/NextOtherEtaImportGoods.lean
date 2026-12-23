import CaLaw.Rules.EtaImportGoods
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherEtaImportGoods
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_IMP_212_1

abbrev CaseFacts := Findings (EtaImpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaImportGoods.rule_IMP_212_1.etaImpCond.any (evalEtaImpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportGoods.rule_IMP_212_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person who is liable under the Customs Act to pay duty on imported goods, or who would be so liable if the goods were subject to duty" = true ∧
    x.premise "Subject to Part IX" = true ∧
    x.premise "The goods are imported goods" = true ∧
    x.premise "The value of the goods is the s. 215 value" = true ∧
    x.defeats "this Part" = false ∧
    x.performed "Tax on imported goods: the person shall pay to Her Majesty in right of Canada tax on the goods calculated at the rate of 5% of the value of the goods (the s. 215 value). Section 213 takes goods included in Schedule VII out of the charge." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportGoods.rule_IMP_212_1, and_assoc]

end rule_IMP_212_1

namespace rule_IMP_212_1_CG

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportGoods.rule_IMP_212_1_CG x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“commercial goods” means goods that are imported for sale or for any commercial, industrial, occupational, institutional or other like use. The definition applies in s. 212.1." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportGoods.rule_IMP_212_1_CG, and_assoc]

end rule_IMP_212_1_CG

namespace rule_IMP_212_1_2

abbrev CaseFacts := Findings (EtaImpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaImportGoods.rule_IMP_212_1_2.etaImpCond.any (evalEtaImpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportGoods.rule_IMP_212_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person who is liable under the Customs Act to pay duty on imported goods, or who would be so liable if the goods were subject to duty" = true ∧
    x.premise "Subject to Part IX" = true ∧
    x.premise "(a) the goods are prescribed goods imported at a place in the participating province, or (b) the goods are not prescribed for the purposes of paragraph (a) and the person is resident in the participating province" = true ∧
    x.premise "The value of the goods is the s. 215 value" = true ∧
    x.defeats "this Part" = false ∧
    x.performed "Additional tax on goods imported into a participating province: in addition to the s. 212 tax, the person shall pay tax on the goods calculated at the tax rate for a participating province on the value of the goods (the s. 215 value), where the paragraph (a) or (b) route holds. Subsections (3) and (4) take classes of goods out of the paragraph (b) route." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportGoods.rule_IMP_212_1_2, and_assoc]

end rule_IMP_212_1_2

namespace rule_IMP_212_1_3

abbrev CaseFacts := Findings (EtaImpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaImportGoods.rule_IMP_212_1_3.etaImpCond.any (evalEtaImpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportGoods.rule_IMP_212_1_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person liable under s. 212.1(2)(b)" = true ∧
    x.premise "The goods would otherwise be taxed under the paragraph 212.1(2)(b) route" = true ∧
    x.defeats "212.1(2)" = false ∧
    x.candidate "Paragraph 212.1(2)(b) does not apply to goods that are accounted for as commercial goods under s. 32 of the Customs Act, to specified motor vehicles, or to a mobile home or a floating home that has been used or occupied in Canada by any individual." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportGoods.rule_IMP_212_1_3, and_assoc]

end rule_IMP_212_1_3

namespace rule_IMP_212_1_4

abbrev CaseFacts := Findings (EtaImpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaImportGoods.rule_IMP_212_1_4.etaImpCond.any (evalEtaImpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportGoods.rule_IMP_212_1_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person liable under s. 212.1(2)(b)" = true ∧
    x.premise "The person is resident in the Nova Scotia offshore area or the Newfoundland offshore area" = true ∧
    x.premise "The goods are not imported for consumption, use or supply in the course of an offshore activity" = true ∧
    x.premise "The person is not also resident in a participating province that is not an offshore area" = true ∧
    x.defeats "212.1(2)" = false ∧
    x.candidate "Paragraph 212.1(2)(b) does not apply to goods imported by or on behalf of a person resident in the Nova Scotia offshore area or the Newfoundland offshore area, unless the goods are imported for consumption, use or supply in the course of an offshore activity or the person is also resident in a participating province that is not an offshore area." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportGoods.rule_IMP_212_1_4, and_assoc]

end rule_IMP_212_1_4

namespace rule_IMP_213_1

abbrev CaseFacts := Findings (EtaImpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaImportGoods.rule_IMP_213_1.etaImpCond.any (evalEtaImpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportGoods.rule_IMP_213_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person importing goods" = true ∧
    x.premise "The goods are included in Schedule VII" = true ∧
    x.defeats "this Division" = false ∧
    x.candidate "No tax under Division III is payable in respect of goods included in Schedule VII." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportGoods.rule_IMP_213_1, and_assoc]

end rule_IMP_213_1

namespace rule_IMP_213_1_1

abbrev CaseFacts := Findings (EtaImpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaImportGoods.rule_IMP_213_1_1.etaImpCond.any (evalEtaImpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportGoods.rule_IMP_213_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The person is mentioned in s. 212 or s. 212.1 and imports goods" = true ∧
    x.premise "Provisions of the Customs Act, the Customs Tariff or other laws relating to customs under which security may be required do not apply to the payment of that amount" = true ∧
    x.invoked "For the purposes of Division III, the Minister may require a person mentioned in s. 212 or 212.1 who imports goods to provide security, in an amount determined by the Minister and subject to such terms and conditions as the Minister may specify, for the payment of any amount that is or may become payable by the person under this Division, where provisions of the Customs Act, the Customs Tariff or any other laws relating to customs under which security may be required do not apply to the payment of that amount." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportGoods.rule_IMP_213_1_1, and_assoc]

end rule_IMP_213_1_1

namespace rule_IMP_213_2_IC

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportGoods.rule_IMP_213_2_IC x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "An “import certificate” is the written authorization the Minister issues under s. 213.2(1) for the purpose of applying, on and after the effective date specified in the authorization, s. 8.1 of Schedule VII in respect of goods of a particular class imported by the registrant." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportGoods.rule_IMP_213_2_IC, and_assoc]

end rule_IMP_213_2_IC

namespace rule_IMP_213_2_1

abbrev CaseFacts := Findings (EtaImpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaImportGoods.rule_IMP_213_2_1.etaImpCond.any (evalEtaImpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportGoods.rule_IMP_213_2_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The registrant imports goods" = true ∧
    x.premise "The registrant requests the authorization" = true ∧
    x.premise "The certificate is for the purpose of applying s. 8.1 of Schedule VII to goods of a particular class imported by the registrant" = true ∧
    x.invoked "On the request of a registrant who imports goods, the Minister may issue to the registrant, subject to such conditions as the Minister may specify, an import certificate for goods of a particular class imported by the registrant; in that event the Minister shall assign to the registrant a number to be disclosed when the goods are accounted for under s. 32 of the Customs Act." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportGoods.rule_IMP_213_2_1, and_assoc]

end rule_IMP_213_2_1

namespace rule_IMP_213_2_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportGoods.rule_IMP_213_2_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a registrant requesting an import certificate" = true ∧
    x.performed "A request for an import certificate shall contain prescribed information and be filed with the Minister in prescribed manner." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportGoods.rule_IMP_213_2_2, and_assoc]

end rule_IMP_213_2_2

namespace rule_IMP_213_2_3

abbrev CaseFacts := Findings (EtaImpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaImportGoods.rule_IMP_213_2_3.etaImpCond.any (evalEtaImpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportGoods.rule_IMP_213_2_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "(a) the person fails to comply with any condition attached to the certificate or any provision of this Division, or (b) the Minister determines that the certificate is no longer required for the purposes for which it was issued, or generally for the purposes of this Division, or (c) it can reasonably be expected that the person will no longer be importing goods of a class in respect of which the certificate was issued in circumstances in which the goods would be included in Schedule VII" = true ∧
    x.premise "The Minister has given the person reasonable written notice" = true ∧
    x.invoked "After giving a person to whom an import certificate has been issued reasonable written notice, the Minister may cancel the person's import certificate where a ground in paragraph (a), (b) or (c) holds; where the Minister cancels the certificate, the Minister shall notify the person in writing of the cancellation and the effective date of the cancellation." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportGoods.rule_IMP_213_2_3, and_assoc]

end rule_IMP_213_2_3

namespace rule_IMP_213_2_4

abbrev CaseFacts := Findings (EtaImpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaImportGoods.rule_IMP_213_2_4.etaImpCond.any (evalEtaImpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportGoods.rule_IMP_213_2_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The cancellation was in circumstances described in paragraph 213.2(3)(a)" = true ∧
    x.performed "Where the Minister has cancelled an import certificate in circumstances described in paragraph 213.2(3)(a) (failure to comply), the Minister shall not issue a new certificate under s. 213.2(1) before the day that is two years after the day on which the cancellation is effective." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportGoods.rule_IMP_213_2_4, and_assoc]

end rule_IMP_213_2_4

namespace rule_IMP_213_2_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportGoods.rule_IMP_213_2_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "An import certificate issued under s. 213.2 ceases to have effect on the earlier of (a) the effective date of the cancellation of the certificate under s. 213.2(3), and (b) the day that is three years after the effective date of the certificate." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportGoods.rule_IMP_213_2_5, and_assoc]

end rule_IMP_213_2_5

namespace rule_IMP_214_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportGoods.rule_IMP_214_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person who pays tax under this Division" = true ∧
    x.defeats "this Division" = false ∧
    x.performed "Tax on goods under this Division shall be paid and collected under the Customs Act, and interest and penalties shall be imposed, calculated, paid and collected under that Act, as if the tax were a customs duty levied on the goods under the Customs Tariff; for those purposes, the Customs Act, with such modifications as the circumstances require, applies subject to this Division." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportGoods.rule_IMP_214_1, and_assoc]

end rule_IMP_214_1

namespace rule_IMP_214_1_1

abbrev CaseFacts := Findings (EtaImpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaImportGoods.rule_IMP_214_1_1.etaImpCond.any (evalEtaImpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportGoods.rule_IMP_214_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Tax under s. 212.1 is payable by the person" = true ∧
    x.premise "All or a portion of that tax is an amount prescribed for the purposes of subsection 234(3)" = true ∧
    x.candidate "Where tax under s. 212.1 is payable by a person and all or any portion of that tax is an amount that is prescribed for the purposes of subsection 234(3), that amount shall be deducted from that tax in determining the amount required to be paid and collected under s. 214: amount payable = tax2121Payable − prescribed2343Amount. The prescribed amounts themselves are set by regulation and are not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportGoods.rule_IMP_214_1_1, and_assoc]

end rule_IMP_214_1_1

namespace rule_IMP_215_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportGoods.rule_IMP_215_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of this Division, the value of goods shall be deemed to be equal to the total of (a) the value of the goods, as it would be determined under the Customs Act for the purpose of calculating duties imposed on the goods at a percentage rate, whether the goods are in fact subject to duty, and (b) the amount of all duties and taxes, if any, payable on the goods under the Customs Tariff, the Excise Act, 2001, the Special Import Measures Act, this Act (other than this Part) or any other law relating to customs." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportGoods.rule_IMP_215_1, and_assoc]

end rule_IMP_215_1

namespace rule_IMP_215_2

abbrev CaseFacts := Findings (EtaImpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaImportGoods.rule_IMP_215_2.etaImpCond.any (evalEtaImpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportGoods.rule_IMP_215_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The goods are imported in prescribed circumstances" = true ∧
    x.candidate "Notwithstanding subsection 215(1), for the purposes of this Division, the value of goods imported in prescribed circumstances shall be determined in prescribed manner. The prescribed circumstances and manner are in the Regulations and are not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportGoods.rule_IMP_215_2, and_assoc]

end rule_IMP_215_2

namespace rule_IMP_215_3

abbrev CaseFacts := Findings (EtaImpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaImportGoods.rule_IMP_215_3.etaImpCond.any (evalEtaImpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportGoods.rule_IMP_215_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) the value of the goods would, but for this subsection, be determined for the purposes of this Division under section 13 of those Regulations" = true ∧
    x.premise "(b) the goods are the same goods, in their processed state, as other goods, or incorporate, as a result of their processing, other goods, that were last imported in circumstances in which no tax was payable under this Division because of section 8.1 or 11 of Schedule VII" = true ∧
    x.defeats "section 13 of the Value of Imported Goods (GST/HST) Regulations" = false ∧
    x.candidate "The value of goods that are being imported for the first time after having been processed (as defined in subsection 2(1) of the Value of Imported Goods (GST/HST) Regulations) outside Canada shall be determined for the purposes of this Division without regard to section 13 of those Regulations, where the conditions in paragraphs (a) and (b) hold." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportGoods.rule_IMP_215_3, and_assoc]

end rule_IMP_215_3

namespace rule_IMP_215_1_1

abbrev CaseFacts := Findings (EtaImpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaImportGoods.rule_IMP_215_1_1.etaImpCond.any (evalEtaImpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportGoods.rule_IMP_215_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "(a) the person paid tax under this Division on goods that were acquired by the person on consignment, approval, sale-or-return basis or other similar terms" = true ∧
    x.premise "(b) the goods are, within sixty days after their release and before they are used or consumed otherwise than on a trial basis, exported by the person for the purpose of returning them to the supplier and are not damaged after their release and before the exportation" = true ∧
    x.premise "(c) within two years after the day the tax was paid, the person files with the Minister an application, in prescribed form containing prescribed information, for a rebate of the tax" = true ∧
    x.defeats "263" = false ∧
    x.performed "Where the conditions in paragraphs (a) to (c) hold, the Minister shall, subject to section 263, pay a rebate to the person equal to the amount of the tax paid on the goods (consignment goods exported back to the supplier)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportGoods.rule_IMP_215_1_1, and_assoc]

end rule_IMP_215_1_1

namespace rule_IMP_215_1_2

abbrev CaseFacts := Findings (EtaImpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaImportGoods.rule_IMP_215_1_2.etaImpCond.any (evalEtaImpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportGoods.rule_IMP_215_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "(a) the person paid an amount as tax under this Division on goods that were imported (i) for consumption, use or supply otherwise than exclusively in the course of a commercial activity of the person, or (ii) for consumption, use or supply in the course of a commercial activity of the person and the person was, at the time of the release of the goods, a small supplier who was not registered under Subdivision D of Division V" = true ∧
    x.premise "(b) the Minister of Public Safety and Emergency Preparedness has, under any of sections 73, 74 and 76 of the Customs Act, granted an abatement or refund of all or part of the duties paid on the goods" = true ∧
    x.premise "(c) the person has not been and is not entitled to be compensated under a warranty for loss suffered because of any of the circumstances described in those sections by receiving a supply of replacement parts, or replacement property, that are goods included in section 5 of Schedule VII" = true ∧
    x.premise "(d) within two years after the day the amount was paid as tax under this Division, the person files with the Minister an application, in prescribed form containing prescribed information, for a rebate of the amount" = true ∧
    x.defeats "263" = false ∧
    x.performed "Where the conditions in paragraphs (a) to (d) hold, the Minister shall, subject to section 263, pay a rebate to the person equal to the amount determined by the formula (A × B) + [A × (B/C) × D], where A is the total of the rate of tax imposed under section 212 at the time the goods were accounted for under subsection 32(1), (2) or (5) of the Customs Act and, where an amount was paid as tax under section 212.1, the rate of tax imposed under that section at that time; B is the amount of the abatement or refund granted under the Customs Act; C is the amount of the duties that were the subject of the abatement or refund; and D is the value for duty of the goods under that Act. The formula divides one variable by another (B/C), which the Expr type cannot state, so this computation stays in prose under docs/rule-shape.md." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportGoods.rule_IMP_215_1_2, and_assoc]

end rule_IMP_215_1_2

namespace rule_IMP_215_1_3

abbrev CaseFacts := Findings (EtaImpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaImportGoods.rule_IMP_215_1_3.etaImpCond.any (evalEtaImpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportGoods.rule_IMP_215_1_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) the amount was paid as tax on goods that were imported (i) for consumption, use or supply otherwise than exclusively in the course of a commercial activity of the person, or (ii) for consumption, use or supply in the course of a commercial activity of the person and the person was, at the time of the release of the goods, a small supplier who was not registered under Subdivision D of Division V" = true ∧
    x.premise "(b) if the goods had been subject to duties paid under that Act, an abatement or refund of the whole or part of the duties could have been granted under section 73, 74 or 76 of that Act because of circumstances (i) described in paragraph 73(a) or (b), any of paragraphs 74(1)(a) to (c) or subsection 76(1) of that Act, or (ii) in which an error was made in the determination under subsection 58(2) of that Act of the value of the goods and the determination has not been the subject of a decision under any of sections 59 to 61 of that Act" = true ∧
    x.premise "(c) the person has not been and is not entitled to be compensated under a warranty for loss suffered because of any of those circumstances by receiving a supply of replacement parts, or replacement property, that are goods included in section 5 of Schedule VII" = true ∧
    x.premise "(d) within two years after the day on which the amount was paid as tax under this Division, the person files with the Minister an application, in prescribed form containing prescribed information, for a rebate of the amount" = true ∧
    x.defeats "263" = false ∧
    x.candidate "Subject to section 263, sections 73, 74 and 76 of the Customs Act apply, with any modifications that the circumstances require, to an amount paid by a person as tax under this Division as though the amount were duties paid under that Act, where the conditions in paragraphs (a) to (d) hold." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportGoods.rule_IMP_215_1_3, and_assoc]

end rule_IMP_215_1_3

namespace rule_IMP_216_DTS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportGoods.rule_IMP_216_DTS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“determination of the tax status of goods” means a determination, re-determination or further re-determination that the goods are, or are not, included in Schedule VII. The term applies in s. 216." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportGoods.rule_IMP_216_DTS, and_assoc]

end rule_IMP_216_DTS

namespace rule_IMP_216_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportGoods.rule_IMP_216_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "216(4)" = false ∧
    x.defeats "216(5)" = false ∧
    x.defeats "216(6)" = false ∧
    x.candidate "Subject to subsections (4) to (6), the Customs Act (other than subsections 67(2) and (3) and sections 68 and 70) and the regulations made under that Act apply, with such modifications as the circumstances require, to the determination of the tax status of goods for the purposes of this Division as if it were the determination, re-determination or further re-determination, as the case requires, of the tariff classification of the goods." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportGoods.rule_IMP_216_2, and_assoc]

end rule_IMP_216_2

namespace rule_IMP_216_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportGoods.rule_IMP_216_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The Customs Act and the regulations made under that Act apply, with such modifications as the circumstances require, to the appraisal, re-appraisal or further re-appraisal of the value of goods for the purposes of this Division as if it were the appraisal, re-appraisal or further re-appraisal, as the case requires, of the value for duty of the goods." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportGoods.rule_IMP_216_3, and_assoc]

end rule_IMP_216_3

namespace rule_IMP_216_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportGoods.rule_IMP_216_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In applying the Customs Act to a determination of the tax status of goods, the references in that Act to the “Canadian International Trade Tribunal” shall be read as references to the “Tax Court of Canada”." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportGoods.rule_IMP_216_4, and_assoc]

end rule_IMP_216_4

namespace rule_IMP_216_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportGoods.rule_IMP_216_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The provisions of this Part and of the Tax Court of Canada Act that apply to an appeal taken under section 302 apply, with any modifications that the circumstances require, to an appeal taken under subsection 67(1) of the Customs Act from a decision of the President of the Canada Border Services Agency made under section 60 or 61 of that Act in a determination of the tax status of goods as if the decision of the President were a confirmation of an assessment or a reassessment made by the Minister under subsection 301(3) or (4) as a consequence of a notice of objection filed under subsection 301(1.1) by the person to whom the President is required to give notice under section 60 or 61 of that Act of the decision." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportGoods.rule_IMP_216_5, and_assoc]

end rule_IMP_216_5

namespace rule_IMP_216_6

abbrev CaseFacts := Findings (EtaImpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaImportGoods.rule_IMP_216_6.etaImpCond.any (evalEtaImpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportGoods.rule_IMP_216_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The excess arises because of an appraisal, re-appraisal or further re-appraisal of the value of goods, or a determination of the tax status of goods" = true ∧
    x.premise "A refund of the excess would be given under paragraph 59(3)(b) or 65(1)(b) of the Customs Act if the tax under this Division on the goods were a customs duty on the goods levied under the Customs Tariff" = true ∧
    x.defeats "263" = false ∧
    x.performed "If, because of an appraisal, a re-appraisal or a further re-appraisal of the value of goods or a determination of the tax status of goods, it is determined that the amount that was paid as tax under this Division on the goods exceeds the amount of tax that is required under this Division to be paid on the goods and a refund of the excess would be given under paragraph 59(3)(b) or 65(1)(b) of the Customs Act if the tax under this Division on the goods were a customs duty on the goods levied under the Customs Tariff, a rebate of the excess (taxPaidOnGoods − taxRequiredOnGoods, floored at zero) shall, subject to section 263, be paid to the person who paid the excess, and the provisions of the Customs Act that relate to the payment of such refunds and interest on such refunds apply, with any modifications that the circumstances require, as if the rebate of the excess were a refund of duty." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportGoods.rule_IMP_216_6, and_assoc]

end rule_IMP_216_6

namespace rule_IMP_216_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaImportGoods.rule_IMP_216_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "263" = false ∧
    x.candidate "Subject to section 263, section 69 of the Customs Act applies, with such modifications as the circumstances require, where an appeal in respect of the value of goods or a determination of the tax status of goods is taken for the purpose of determining whether tax under this Division on the goods is payable or of determining the amount of such tax." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaImportGoods.rule_IMP_216_7, and_assoc]

end rule_IMP_216_7

end CaLaw.Semantics.NextOtherEtaImportGoods
