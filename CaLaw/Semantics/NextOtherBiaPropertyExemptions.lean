import CaLaw.Rules.BiaPropertyExemptions
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherBiaPropertyExemptions
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_BIA_67_1

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_1.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The person is a bankrupt" = true ∧
    x.candidate "Section 67(1) fixes the property of a bankrupt divisible among the creditors: it does not comprise the classes in paragraphs (a) to (b.3), but it does comprise the property and powers in paragraphs (c) and (d). Carried as a definition of the divisible estate; each paragraph is its own rule." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_1, and_assoc]

end rule_BIA_67_1

namespace rule_BIA_67_1_a

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_1_a.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_1_a x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The property is held by the bankrupt in trust for another person" = true ∧
    x.candidate "Property the bankrupt holds in trust for any other person is not part of the property divisible among the creditors." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_1_a, and_assoc]

end rule_BIA_67_1_a

namespace rule_BIA_67_1_b

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_1_b.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_1_b x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The property is exempt from execution or seizure as against the bankrupt under laws applicable in the province" = true ∧
    x.premise "The property is situated in that province" = true ∧
    x.premise "The bankrupt resides in that province" = true ∧
    x.candidate "Property that, as against the bankrupt, is exempt from execution or seizure under the laws of the province where the property is situated and the bankrupt resides is not part of the divisible property. The provincial exemption laws are an input outside the Act and are not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_1_b, and_assoc]

end rule_BIA_67_1_b

namespace rule_BIA_67_1_b_1

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_1_b_1.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_1_b_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The payment is a goods and services tax credit payment" = true ∧
    x.premise "The payment is made to the bankrupt in prescribed circumstances" = true ∧
    x.premise "The payment is not property referred to in paragraph (a) or (b)" = true ∧
    x.defeats "67(1)(a)" = false ∧
    x.defeats "67(1)(b)" = false ∧
    x.candidate "Goods and services tax credit payments made to the bankrupt in prescribed circumstances, other than property already caught by paragraph (a) or (b), are not part of the divisible property. What is prescribed (General Rules) is not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_1_b_1, and_assoc]

end rule_BIA_67_1_b_1

namespace rule_BIA_67_1_b_2

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_1_b_2.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_1_b_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The payment is a prescribed payment relating to the essential needs of an individual" = true ∧
    x.premise "The payment is made to the bankrupt in prescribed circumstances" = true ∧
    x.premise "The payment is not property referred to in paragraph (a) or (b)" = true ∧
    x.defeats "67(1)(a)" = false ∧
    x.defeats "67(1)(b)" = false ∧
    x.candidate "Prescribed payments relating to the essential needs of an individual, made to the bankrupt in prescribed circumstances, other than property already caught by paragraph (a) or (b), are not part of the divisible property. What is prescribed (General Rules) is not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_1_b_2, and_assoc]

end rule_BIA_67_1_b_2

namespace rule_BIA_67_1_b_3

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_1_b_3.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_1_b_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The property is in an RRSP, a RRIF or an RDSP as defined in the Income Tax Act, or in a prescribed plan" = true ∧
    x.premise "The property was not contributed to the plan or fund in the 12 months before the date of bankruptcy" = true ∧
    x.candidate "Property in a registered retirement savings plan, a registered retirement income fund or a registered disability savings plan (as the Income Tax Act defines them) or in a prescribed plan is not part of the divisible property, other than property contributed to the plan or fund in the 12 months before the date of bankruptcy. The carve-out identifies property rather than computing an amount, so no typed formula is carried. The plan definitions in the Income Tax Act are not encoded. What is prescribed (General Rules) is not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_1_b_3, and_assoc]

end rule_BIA_67_1_b_3

namespace rule_BIA_67_1_c

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_1_c.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_1_c x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Property of the bankrupt at the date of the bankruptcy, wherever situated, or property acquired by or devolving on the bankrupt before discharge" = true ∧
    x.premise "Includes the income tax refund for the year of the bankruptcy" = true ∧
    x.defeats "67(1)(c)(i)" = false ∧
    x.defeats "67(1)(c)(ii)" = false ∧
    x.candidate "The divisible property comprises all property of the bankrupt, wherever situated, at the date of the bankruptcy or acquired by or devolving on the bankrupt before discharge, including any Income Tax Act refund for the year (calendar year, or the bankrupt's fiscal year if different) in which the person became bankrupt, except the portions in subparagraphs (i) and (ii)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_1_c, and_assoc]

end rule_BIA_67_1_c

namespace rule_BIA_67_1_c_i

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_1_c_i.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_1_c_i x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Property is a refund owing to the bankrupt under the Income Tax Act in respect of the calendar year (or fiscal year if different) in which the bankrupt became a bankrupt" = true ∧
    x.premise "That portion of the refund is not subject to the operation of this Act" = true ∧
    x.candidate "Excludes from the bankrupt's Income Tax Act refund included under paragraph (c) (for the calendar year, or fiscal year if different, in which the bankrupt became a bankrupt) the portion of that refund that is not subject to the operation of the Act (following the unambiguous French 'la partie de ces remboursements'). The Income Tax Act is not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_1_c_i, and_assoc]

end rule_BIA_67_1_c_i

namespace rule_BIA_67_1_c_ii

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_1_c_ii.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_1_c_ii x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Property is a refund owing to the bankrupt under the Income Tax Act in respect of the calendar year (or fiscal year if different) in which the bankrupt became a bankrupt" = true ∧
    x.premise "The bankrupt is the judgment debtor named in a garnishee summons served on Her Majesty under the Family Orders and Agreements Enforcement Assistance Act" = true ∧
    x.premise "That portion of the refund is garnishable money payable to the bankrupt and to be paid under the garnishee summons" = true ∧
    x.candidate "Excludes from the bankrupt's Income Tax Act refund included under paragraph (c) (for the calendar year, or fiscal year if different, in which the bankrupt became a bankrupt) the portion of that refund that, where the bankrupt is the judgment debtor named in a garnishee summons served on Her Majesty under the Family Orders and Agreements Enforcement Assistance Act, is garnishable money payable to the bankrupt and to be paid under the summons (following the unambiguous French 'la partie de ces remboursements'). Both external Acts are not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_1_c_ii, and_assoc]

end rule_BIA_67_1_c_ii

namespace rule_BIA_67_1_d

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_1_d.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_1_d x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A power the bankrupt might have exercised for the bankrupt's own benefit in, over or in respect of the property" = true ∧
    x.candidate "The divisible property comprises the powers in, over or in respect of the property that the bankrupt might have exercised for the bankrupt's own benefit." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_1_d, and_assoc]

end rule_BIA_67_1_d

namespace rule_BIA_67_2

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_2.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A federal or provincial provision deems the property to be held in trust for Her Majesty" = true ∧
    x.premise "The property would not be regarded as held in trust absent that statutory provision" = true ∧
    x.defeats "67(3)" = false ∧
    x.defeats "67(1)(a)" = false ∧
    x.candidate "For paragraph 67(1)(a), property of a bankrupt is not regarded as held in trust for Her Majesty merely because federal or provincial legislation deems it so held; it is so regarded only if it would be in the absence of that statutory provision. Subject to subsection 67(3)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_2, and_assoc]

end rule_BIA_67_2

namespace rule_BIA_67_3

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_3.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The amounts are deemed held in trust under a federal provision, or under a provincial law meeting paragraph (a) or (b)" = true ∧
    x.defeats "67(2)" = false ∧
    x.candidate "Subsection 67(2) does not apply to amounts deemed held in trust under ITA 227(4) or (4.1), CPP 23(3) or (4) or EI Act 86(2) or (2.1) (the federal provisions), nor to amounts deemed held in trust under a provincial law whose sole purpose is to ensure remittance of amounts deducted or withheld under a provincial law, where paragraph (a) or (b) is met; such a provincial deemed trust has the same effect and scope against any creditor, however secured, as the corresponding federal provision. The federal provisions are outside the Act and not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_3, and_assoc]

end rule_BIA_67_3

namespace rule_BIA_67_3_a

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_3_a.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_3_a x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The provincial law imposes a tax similar in nature to the Income Tax Act tax" = true ∧
    x.premise "The amounts deducted or withheld are of the same nature as those in ITA 227(4) or (4.1)" = true ∧
    x.candidate "First provincial branch: the provincial law imposes a tax similar to the Income Tax Act tax and the amounts deducted or withheld are of the same nature as those in ITA 227(4) or (4.1)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_3_a, and_assoc]

end rule_BIA_67_3_a

namespace rule_BIA_67_3_b

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_3_b.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_3_b x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The province is a province providing a comprehensive pension plan (CPP 3(1))" = true ∧
    x.premise "The provincial law establishes a provincial pension plan (CPP 3(1))" = true ∧
    x.premise "The amounts are of the same nature as those in CPP 23(3) or (4)" = true ∧
    x.candidate "Second provincial branch: the province provides a comprehensive pension plan, its law establishes a provincial pension plan (both as defined in CPP 3(1)), and the amounts are of the same nature as those in CPP 23(3) or (4). The CPP definitions are not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_67_3_b, and_assoc]

end rule_BIA_67_3_b

namespace rule_BIA_68_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_68_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The assignment of wages was made before the debtor became bankrupt" = true ∧
    x.premise "The wages were earned after the bankruptcy" = true ∧
    x.candidate "An assignment of existing or future wages made by a debtor before becoming bankrupt has no effect on wages earned after the bankruptcy." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_68_1_1, and_assoc]

end rule_BIA_68_1_1

namespace rule_BIA_68_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_68_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The debtor is an individual" = true ∧
    x.premise "The assignment was made before the debtor became bankrupt" = true ∧
    x.premise "The amounts were earned or generated after the bankruptcy" = true ∧
    x.candidate "An assignment by an individual debtor, made before bankruptcy, of existing or future amounts receivable for services (payment, commission or professional fees) has no effect on such amounts earned or generated after the bankruptcy." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_68_1_2, and_assoc]

end rule_BIA_68_1_2

namespace rule_BIA_69_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A notice of intention under section 50.4 has been filed by an insolvent person" = true ∧
    x.premise "No proposal has yet been filed under subsection 62(1) and the insolvent person is not bankrupt" = true ∧
    x.defeats "69(2)(a)" = false ∧
    x.defeats "69(2)(b)" = false ∧
    x.defeats "69(2)(c)" = false ∧
    x.defeats "69(3)" = false ∧
    x.defeats "69.4" = false ∧
    x.defeats "69.5" = false ∧
    x.defeats "69.6(2)" = false ∧
    x.candidate "On the filing of a notice of intention under section 50.4 by an insolvent person, the stays in paragraphs (a) to (d) apply. The stay runs from the filing of a notice of intention under section 50.4 until a proposal is filed under subsection 62(1) or the insolvent person becomes bankrupt. Each paragraph is its own rule." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_1, and_assoc]

end rule_BIA_69_1

namespace rule_BIA_69_1_a

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_1_a x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "creditor" = true ∧
    x.premise "The claim is a claim provable in bankruptcy" = true ∧
    x.performed "No creditor has any remedy against the insolvent person or the person's property, or may commence or continue any action, execution or other proceeding, for the recovery of a claim provable in bankruptcy. The stay runs from the filing of a notice of intention under section 50.4 until a proposal is filed under subsection 62(1) or the insolvent person becomes bankrupt. Claim provable in bankruptcy (s. 2) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_1_a, and_assoc]

end rule_BIA_69_1_a

namespace rule_BIA_69_1_b

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_1_b x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "secured creditor" = true ∧
    x.premise "The provision is in a security agreement between the insolvent person and a secured creditor" = true ∧
    x.premise "In substance it ends the insolvent person's rights to use or deal with the secured assets on (i) insolvency, (ii) default under the agreement, or (iii) the filing of a notice of intention under section 50.4 (any one)" = true ∧
    x.performed "No provision of a security agreement with a secured creditor that ends the insolvent person's rights to use or deal with the secured assets on the person's insolvency, default under the agreement, or filing of the notice of intention has any force or effect. The stay runs from the filing of a notice of intention under section 50.4 until a proposal is filed under subsection 62(1) or the insolvent person becomes bankrupt." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_1_b, and_assoc]

end rule_BIA_69_1_b

namespace rule_BIA_69_1_c

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_1_c x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Her Majesty in right of Canada" = true ∧
    x.premise "The insolvent person is a tax debtor under ITA 224(1.2) or the referring CPP or EI Act provision" = true ∧
    x.performed "Her Majesty in right of Canada may not exercise her rights under ITA 224(1.2), or under a CPP or EI Act provision that refers to it and provides for the collection of contributions or premiums and related amounts, in respect of an insolvent person who is a tax debtor under it. The stay runs from the filing of a notice of intention under section 50.4 until a proposal is filed under subsection 62(1) or the insolvent person becomes bankrupt. ITA 224(1.2) and the CPP and EI Act collection provisions are outside the Act and not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_1_c, and_assoc]

end rule_BIA_69_1_c

namespace rule_BIA_69_1_d

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_1_d x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Her Majesty in right of a province" = true ∧
    x.premise "The stay applies from the filing of a notice of intention under section 50.4 by the insolvent person until the filing of a proposal under subsection 62(1) in respect of the insolvent person or the bankruptcy of the insolvent person (subject to the section 69(1) gate and overrides)" = true ∧
    x.premise "The insolvent person is a debtor under the provincial legislation" = true ∧
    x.premise "The provincial provision has a similar purpose to subsection 224(1.2) of the Income Tax Act or refers to that subsection" = true ∧
    x.premise "Applies only to the extent that the provision provides for the collection of a sum, and of any related interest, penalties or other amounts" = true ∧
    x.premise "The sum either (i) has been withheld or deducted by a person from a payment to another person and is in respect of a tax similar in nature to the income tax imposed on individuals under the Income Tax Act, or (ii) is of the same nature as a contribution under the Canada Pension Plan if the province is a province providing a comprehensive pension plan as defined in subsection 3(1) of the Canada Pension Plan and the provincial legislation establishes a provincial pension plan as defined in that subsection" = true ∧
    x.performed "Subject to the section 69(1) gate and overrides, Her Majesty in right of a province may not exercise her rights under any provision of provincial legislation in respect of an insolvent person who is a debtor under the provincial legislation, where the provision has a similar purpose to subsection 224(1.2) of the Income Tax Act or refers to that subsection, to the extent that it provides for the collection of a sum, and of any related interest, penalties or other amounts, where the sum (i) has been withheld or deducted by a person from a payment to another person and is in respect of a tax similar in nature to the income tax imposed on individuals under the Income Tax Act, or (ii) is of the same nature as a contribution under the Canada Pension Plan if the province is a province providing a comprehensive pension plan as defined in subsection 3(1) of the Canada Pension Plan and the provincial legislation establishes a provincial pension plan as defined in that subsection. The stay runs from the filing of a notice of intention under section 50.4 by the insolvent person until the filing of a proposal under subsection 62(1) in respect of the insolvent person or the bankruptcy of the insolvent person. Subsection 224(1.2) and individual income tax provisions of the Income Tax Act, the Canada Pension Plan (including subsection 3(1)), the referenced provincial legislation, and section 2 definitions (including insolvent person, proposal, and bankrupt) are outside the block or Act and not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_1_d, and_assoc]

end rule_BIA_69_1_d

namespace rule_BIA_69_2_a

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_2_a x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "secured creditor" = true ∧
    x.premise "The secured creditor took possession of the secured assets for realization before the notice of intention was filed" = true ∧
    x.defeats "69(1)" = false ∧
    x.candidate "The stays in 69(1) do not prevent a secured creditor who took possession of secured assets for realization before the notice of intention was filed from dealing with those assets." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_2_a, and_assoc]

end rule_BIA_69_2_a

namespace rule_BIA_69_2_b

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_2_b x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "secured creditor" = true ∧
    x.premise "Notice of intention to enforce under 244(1) given more than ten days before the notice of intention under 50.4 was filed" = true ∧
    x.premise "The secured creditor does not consent to the stay" = true ∧
    x.defeats "69(1)" = false ∧
    x.candidate "The stays do not prevent a secured creditor who gave notice under subsection 244(1) more than ten days before the notice of intention was filed from enforcing the security, unless the creditor consents to the stay. Section 244 is outside the block and not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_2_b, and_assoc]

end rule_BIA_69_2_b

namespace rule_BIA_69_2_c

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_2_c x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "secured creditor" = true ∧
    x.premise "Notice under 244(1) given" = true ∧
    x.premise "The insolvent person consented to the enforcement action under 244(2)" = true ∧
    x.defeats "69(1)" = false ∧
    x.candidate "The stays do not prevent a secured creditor who gave notice under 244(1) from enforcing the security where the insolvent person consented to enforcement under 244(2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_2_c, and_assoc]

end rule_BIA_69_2_c

namespace rule_BIA_69_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Either (a) a post-filing default on an amount due to Her Majesty that could be subject to a 224(1.2)-type demand, or (b) another creditor is or becomes entitled to realize a security on property Her Majesty could claim under those provisions" = true ∧
    x.defeats "69(1)(c)" = false ∧
    x.defeats "69(1)(d)" = false ∧
    x.candidate "The Crown stays in 69(1)(c) and (d) do not apply, or end, for Her Majesty in right of Canada and every province if (a) the insolvent person defaults on an amount that falls due to Her Majesty after the notice of intention was filed and could be demanded under ITA 224(1.2) or a referring or similar federal or provincial provision, or (b) any other creditor becomes entitled to realize a security on property Her Majesty could claim under those provisions. ITA 224(1.2) and the CPP and EI Act collection provisions are outside the Act and not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_3, and_assoc]

end rule_BIA_69_3

namespace rule_BIA_69_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A proposal under subsection 62(1) has been filed in respect of an insolvent person" = true ∧
    x.defeats "69.1(2)(a)" = false ∧
    x.defeats "69.1(2)(b)" = false ∧
    x.defeats "69.1(2)(c)" = false ∧
    x.defeats "69.1(3)" = false ∧
    x.defeats "69.1(4)" = false ∧
    x.defeats "69.1(5)" = false ∧
    x.defeats "69.1(6)" = false ∧
    x.defeats "69.4" = false ∧
    x.defeats "69.5" = false ∧
    x.defeats "69.6(2)" = false ∧
    x.candidate "On the filing of a proposal under subsection 62(1) in respect of an insolvent person, the stays in paragraphs (a) to (d) apply. Each paragraph is its own rule." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_1_1, and_assoc]

end rule_BIA_69_1_1

namespace rule_BIA_69_1_1_a

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_1_1_a x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "creditor" = true ∧
    x.premise "The claim is a claim provable in bankruptcy" = true ∧
    x.premise "Ends when the trustee is discharged or the insolvent person becomes bankrupt" = true ∧
    x.performed "No creditor has any remedy against the insolvent person or the person's property, or may commence or continue proceedings, for the recovery of a claim provable in bankruptcy, until the trustee has been discharged or the insolvent person becomes bankrupt. The stay runs from the filing of a proposal under subsection 62(1). Claim provable in bankruptcy (s. 2) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_1_1_a, and_assoc]

end rule_BIA_69_1_1_a

namespace rule_BIA_69_1_1_b

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_1_1_b x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "secured creditor" = true ∧
    x.premise "The provision is in a security agreement with a secured creditor" = true ∧
    x.premise "In substance it ends the insolvent person's rights over the secured assets on insolvency, default, or the filing of a notice of intention or proposal (any one)" = true ∧
    x.premise "Ends when the trustee is discharged or the insolvent person becomes bankrupt" = true ∧
    x.performed "No security agreement provision that ends the insolvent person's rights over the secured assets on insolvency, default, or the filing of a notice of intention or proposal has any force or effect until the trustee is discharged or the insolvent person becomes bankrupt." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_1_1_b, and_assoc]

end rule_BIA_69_1_1_b

namespace rule_BIA_69_1_1_c

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_1_1_c x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Her Majesty in right of Canada" = true ∧
    x.premise "A proposal under BIA 62(1) has been filed in respect of an insolvent person; the stay is subject to BIA 69.1(2) to (6) and sections 69.4, 69.5 and 69.6" = true ∧
    x.premise "The rights exercised are under ITA 224(1.2), or under a CPP or EI Act provision referring to ITA 224(1.2) that provides for collecting a CPP contribution, an EI employee's or employer's premium, or an EI Part VII.1 premium, and any related interest, penalties or other amounts" = true ∧
    x.premise "The insolvent person is a tax debtor under that subsection or provision (rights exercised in respect of the insolvent person)" = true ∧
    x.premise "Ends at the earliest of: trustee discharged; six months after court approval of the proposal; bankruptcy" = true ∧
    x.performed "Subject to BIA 69.1(2) to (6) and sections 69.4, 69.5 and 69.6, on the filing of a proposal under BIA 62(1) in respect of an insolvent person, Her Majesty in right of Canada may not exercise her rights under ITA 224(1.2) or any CPP or EI Act provision that refers to ITA 224(1.2) and provides for the collection of a contribution (as defined in the CPP), an employee's premium or employer's premium (as defined in the EI Act), or a premium under Part VII.1 of the EI Act, and of any related interest, penalties or other amounts, in respect of an insolvent person who is a tax debtor under that subsection or provision, until the trustee is discharged, six months have elapsed after court approval of the proposal, or the insolvent person becomes bankrupt. ITA 224(1.2) and the CPP and EI Act collection provisions are outside the Act and not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_1_1_c, and_assoc]

end rule_BIA_69_1_1_c

namespace rule_BIA_69_1_1_d

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_1_1_d x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Her Majesty in right of a province" = true ∧
    x.premise "The insolvent person is a debtor under the provincial legislation" = true ∧
    x.premise "The sum is a withheld income-tax-like amount or a CPP-like contribution (either)" = true ∧
    x.premise "Ends at the earliest of: trustee discharged; six months after court approval; bankruptcy" = true ∧
    x.performed "Her Majesty in right of a province may not exercise her rights under a provincial provision similar to or referring to ITA 224(1.2) to collect withheld income-tax-like sums or CPP-like contributions from an insolvent person who is a debtor under it, until the trustee is discharged, six months have elapsed after court approval, or the insolvent person becomes bankrupt. ITA 224(1.2) and the CPP and EI Act collection provisions are outside the Act and not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_1_1_d, and_assoc]

end rule_BIA_69_1_1_d

namespace rule_BIA_69_1_2_a

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_1_2_a x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "secured creditor" = true ∧
    x.premise "Possession taken for realization before the proposal was filed" = true ∧
    x.defeats "69.1(1)" = false ∧
    x.candidate "The stays in 69.1(1) do not prevent a secured creditor who took possession of secured assets for realization before the proposal was filed from dealing with them." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_1_2_a, and_assoc]

end rule_BIA_69_1_2_a

namespace rule_BIA_69_1_2_b

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_1_2_b x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "secured creditor" = true ∧
    x.premise "Notice under 244(1) given more than ten days before the notice of intention was filed, or before the proposal was filed if no notice of intention was filed" = true ∧
    x.premise "The secured creditor has not agreed otherwise" = true ∧
    x.defeats "69.1(1)" = false ∧
    x.candidate "Unless the secured creditor agrees otherwise, the stays do not prevent a secured creditor who gave notice under 244(1) more than ten days before the notice of intention (or, if none, the proposal) was filed from enforcing the security." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_1_2_b, and_assoc]

end rule_BIA_69_1_2_b

namespace rule_BIA_69_1_2_c

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_1_2_c x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "secured creditor" = true ∧
    x.premise "Notice under 244(1) given" = true ∧
    x.premise "Consent to enforcement under 244(2)" = true ∧
    x.defeats "69.1(1)" = false ∧
    x.candidate "The stays do not prevent enforcement by a secured creditor who gave notice under 244(1) where the insolvent person consented under 244(2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_1_2_c, and_assoc]

end rule_BIA_69_1_2_c

namespace rule_BIA_69_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Either (a) a default on an amount due to Her Majesty after the filing of the proposal, or (b) another creditor entitled to realize a security on property Her Majesty could claim" = true ∧
    x.defeats "69.1(1)(c)" = false ∧
    x.defeats "69.1(1)(d)" = false ∧
    x.candidate "The Crown stays in 69.1(1)(c) and (d) do not apply, or end, for Her Majesty in right of Canada and every province on (a) a post-filing default on an amount that could be subject to a 224(1.2)-type demand, or (b) another creditor becoming entitled to realize a security on property Her Majesty could claim. ITA 224(1.2) and the CPP and EI Act collection provisions are outside the Act and not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_1_3, and_assoc]

end rule_BIA_69_1_3

namespace rule_BIA_69_1_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_1_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The stay under 69(1)(c) or (d) does not apply or has terminated by virtue of 69(3)" = true ∧
    x.defeats "69.1(1)(c)" = false ∧
    x.defeats "69.1(1)(d)" = false ∧
    x.candidate "If the Crown stay under 69(1)(c) or (d) does not apply or ends by virtue of 69(3), the Crown stay under 69.1(1)(c) or (d) does not apply either." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_1_4, and_assoc]

end rule_BIA_69_1_4

namespace rule_BIA_69_1_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_1_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "secured creditor" = true ∧
    x.premise "The proposal was not made to the secured creditor in respect of the particular security" = true ∧
    x.defeats "79" = false ∧
    x.defeats "127 to 135" = false ∧
    x.defeats "248(1)" = false ∧
    x.defeats "69.1(1)" = false ∧
    x.candidate "Filing a proposal does not prevent a secured creditor to whom the proposal was not made, for a particular security, from realizing or dealing with that security as if section 69.1 had not been passed. Subject to sections 79 and 127 to 135 and subsection 248(1) (sections 127 to 135 and 248(1) are outside the block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_1_5, and_assoc]

end rule_BIA_69_1_5

namespace rule_BIA_69_1_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_1_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "secured creditor" = true ∧
    x.premise "The secured creditors holding the class of secured claim voted for the refusal of the proposal" = true ∧
    x.premise "The creditor holds a secured claim of that class" = true ∧
    x.defeats "79" = false ∧
    x.defeats "127 to 135" = false ∧
    x.defeats "248(1)" = false ∧
    x.defeats "69.1(1)" = false ∧
    x.candidate "Where the secured creditors of a class vote to refuse a proposal, a secured creditor of that class may then realize or deal with the security as if section 69.1 had not been passed. Subject to sections 79 and 127 to 135 and subsection 248(1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_1_6, and_assoc]

end rule_BIA_69_1_6

namespace rule_BIA_69_2_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_2_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "creditor" = true ∧
    x.premise "A consumer proposal under 66.13(2), or an amendment under 66.37(1), has been filed in respect of a consumer debtor" = true ∧
    x.premise "The claim is a claim provable in bankruptcy" = true ∧
    x.premise "Ends when the proposal is withdrawn, refused, annulled or deemed annulled, or the administrator is discharged (whichever first)" = true ∧
    x.defeats "69.2(2)" = false ∧
    x.defeats "69.2(3)" = false ∧
    x.defeats "69.2(4)" = false ∧
    x.defeats "69.4" = false ∧
    x.defeats "69.5" = false ∧
    x.performed "On the filing of a consumer proposal under 66.13(2), or of an amendment under 66.37(1), in respect of a consumer debtor, no creditor has any remedy against the debtor or the debtor's property, or may commence or continue proceedings, for the recovery of a claim provable in bankruptcy, until (a) the proposal or amended proposal is withdrawn, refused, annulled or deemed annulled, or (b) the administrator is discharged. Claim provable in bankruptcy (s. 2) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_2_1, and_assoc]

end rule_BIA_69_2_1

namespace rule_BIA_69_2_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_2_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The consumer proposal is not an amendment under section 66.37" = true ∧
    x.premise "It is filed within six months after the filing of a previous consumer proposal in respect of the same debtor" = true ∧
    x.defeats "69.2(1)" = false ∧
    x.candidate "The consumer proposal stay does not apply to a consumer proposal (other than an amendment under 66.37) filed within six months after a previous consumer proposal for the same debtor." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_2_2, and_assoc]

end rule_BIA_69_2_2

namespace rule_BIA_69_2_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_2_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "An amendment is filed within six months after a previous amendment to the same consumer proposal" = true ∧
    x.defeats "69.2(1)" = false ∧
    x.candidate "The consumer proposal stay does not apply to an amendment filed within six months after a previous amendment to the same consumer proposal." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_2_3, and_assoc]

end rule_BIA_69_2_3

namespace rule_BIA_69_2_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_2_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "secured creditor" = true ∧
    x.premise "A consumer proposal has been filed under 66.13(2)" = true ∧
    x.premise "No court order to the contrary" = true ∧
    x.defeats "79" = false ∧
    x.defeats "127 to 135" = false ∧
    x.defeats "248(1)" = false ∧
    x.defeats "69.2(1)" = false ∧
    x.candidate "Filing a consumer proposal does not prevent a secured creditor from realizing or dealing with the security as if section 69.2 had not been passed, unless the court orders otherwise; any postponement the court orders is limited by paragraphs (a) and (b). Subject to sections 79 and 127 to 135 and subsection 248(1). Sections 127 to 135 and subsection 248(1) are outside the block and not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_2_4, and_assoc]

end rule_BIA_69_2_4

namespace rule_BIA_69_2_4_a

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_2_4_a x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "court" = true ∧
    x.premise "The debt is due at the date of approval or deemed approval, or becomes due not later than six months after" = true ∧
    x.performed "For a security for a debt due at the approval (or deemed approval) of the consumer proposal, or due within six months after, the court may not postpone the secured creditor's right for more than six months from that date." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_2_4_a, and_assoc]

end rule_BIA_69_2_4_a

namespace rule_BIA_69_2_4_b

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_2_4_b x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "court" = true ∧
    x.premise "The debt does not become due until more than six months after approval or deemed approval" = true ∧
    x.premise "After the qualifying arrears and defaults are cured, continued postponement is permitted only while no interest instalment remains in arrears and no other default remains uncured for more than six months" = true ∧
    x.premise "Never beyond the date the secured debt becomes payable" = true ∧
    x.performed "For a security for a debt not due until more than six months after approval, the court may not postpone the right for more than six months from that date unless interest more than six months in arrears is paid and other defaults of more than six months are cured, and then only so long as no instalment of interest remains in arrears or defaults remain uncured for more than six months, and in no case beyond the date the secured debt becomes payable." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_2_4_b, and_assoc]

end rule_BIA_69_2_4_b

namespace rule_BIA_69_2_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_2_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "court" = true ∧
    x.premise "The order would prevent a secured creditor from realizing or dealing with financial collateral" = true ∧
    x.defeats "69.2(4)" = false ∧
    x.performed "No order under 69.2(4) may be made if it would prevent a secured creditor from realizing or dealing with financial collateral. Financial collateral (s. 2) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_2_5, and_assoc]

end rule_BIA_69_2_5

namespace rule_BIA_69_3_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_3_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "creditor" = true ∧
    x.premise "The debtor is bankrupt" = true ∧
    x.premise "The claim is a claim provable in bankruptcy" = true ∧
    x.defeats "69.3(1.1)" = false ∧
    x.defeats "69.3(2)" = false ∧
    x.defeats "69.4" = false ∧
    x.defeats "69.5" = false ∧
    x.performed "On the bankruptcy of any debtor, no creditor has any remedy against the debtor or the debtor's property, or may commence or continue proceedings, for the recovery of a claim provable in bankruptcy. Claim provable in bankruptcy (s. 2) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_3_1, and_assoc]

end rule_BIA_69_3_1

namespace rule_BIA_69_3_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_3_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The trustee has been discharged" = true ∧
    x.defeats "69.3(1)" = false ∧
    x.candidate "The bankruptcy stay ceases to apply to a creditor on the day the trustee is discharged." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_3_1_1, and_assoc]

end rule_BIA_69_3_1_1

namespace rule_BIA_69_3_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_3_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "secured creditor" = true ∧
    x.premise "The debtor is bankrupt" = true ∧
    x.premise "No court order to the contrary" = true ∧
    x.defeats "79" = false ∧
    x.defeats "127 to 135" = false ∧
    x.defeats "248(1)" = false ∧
    x.defeats "69.3(1)" = false ∧
    x.candidate "The bankruptcy of a debtor does not prevent a secured creditor from realizing or dealing with the security as if section 69.3 had not been passed, unless the court orders otherwise; any postponement is limited by paragraphs (a) and (b). Subject to sections 79 and 127 to 135 and subsection 248(1). Sections 127 to 135 and subsection 248(1) are outside the block and not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_3_2, and_assoc]

end rule_BIA_69_3_2

namespace rule_BIA_69_3_2_a

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_3_2_a x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "court" = true ∧
    x.premise "The debt is due at the date of bankruptcy or becomes due not later than six months after" = true ∧
    x.performed "For a security for a debt due when the bankrupt became bankrupt, or due within six months after, the court may not postpone the secured creditor's right for more than six months from that date." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_3_2_a, and_assoc]

end rule_BIA_69_3_2_a

namespace rule_BIA_69_3_2_b

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_3_2_b x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "court" = true ∧
    x.premise "The debt does not become due until more than six months after the date of bankruptcy" = true ∧
    x.premise "Longer postponement only if arrears and defaults of more than six months are paid or cured, and only so long as no interest instalment remains in arrears or default remains uncured for more than six months" = true ∧
    x.premise "Never beyond the date the secured debt becomes payable" = true ∧
    x.performed "For a security for a debt not due until more than six months after the bankruptcy, the court may not postpone the right for more than six months unless interest arrears and defaults of more than six months are paid or cured, and then only so long as no interest instalment remains in arrears or default remains uncured for more than six months, and never beyond the date the secured debt becomes payable." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_3_2_b, and_assoc]

end rule_BIA_69_3_2_b

namespace rule_BIA_69_3_2_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_3_2_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "court" = true ∧
    x.premise "The order would prevent a secured creditor from realizing or dealing with financial collateral" = true ∧
    x.defeats "69.3(2)" = false ∧
    x.performed "No order under 69.3(2) may be made if it would prevent a secured creditor from realizing or dealing with financial collateral. Financial collateral (s. 2) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_3_2_1, and_assoc]

end rule_BIA_69_3_2_1

namespace rule_BIA_69_31_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_31_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any person" = true ∧
    x.premise "A notice of intention under 50.4(1) has been filed, or a proposal made, by an insolvent corporation" = true ∧
    x.premise "The claim arose before the proceedings and relates to obligations of the corporation for which directors are liable in that capacity" = true ∧
    x.premise "Ends on court approval of the proposal (if filed) or bankruptcy of the corporation" = true ∧
    x.performed "Where an insolvent corporation has filed a notice of intention under 50.4(1) or made a proposal, no person may commence or continue an action against a director on a pre-proceedings claim relating to obligations of the corporation for which directors are liable as directors, until the proposal (if filed) is approved by the court or the corporation becomes bankrupt." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_31_1, and_assoc]

end rule_BIA_69_31_1

namespace rule_BIA_69_31_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_31_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The action is on a guarantee given by the director relating to the corporation's obligations, or seeks injunctive relief against the director in relation to the corporation (either)" = true ∧
    x.defeats "69.31(1)" = false ∧
    x.candidate "The directors' stay does not apply to an action on a guarantee the director gave for the corporation's obligations, or to an action for injunctive relief against a director in relation to the corporation." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_31_2, and_assoc]

end rule_BIA_69_31_2

namespace rule_BIA_69_31_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_31_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "All directors have resigned or been removed by the shareholders without replacement" = true ∧
    x.premise "The person manages or supervises the management of the business and affairs of the corporation" = true ∧
    x.candidate "Where all directors have resigned or been removed by the shareholders without replacement, any person who manages or supervises the management of the corporation's business and affairs is deemed a director for section 69.31." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_31_3, and_assoc]

end rule_BIA_69_31_3

namespace rule_BIA_69_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "court" = true ∧
    x.premise "Application by an affected creditor, or by a person affected by section 69.31" = true ∧
    x.premise "The applicant is likely to be materially prejudiced by the continued operation of the stay, or it is equitable on other grounds (either)" = true ∧
    x.defeats "sections 69 to 69.31" = false ∧
    x.invoked "On application by a creditor affected by sections 69 to 69.31 (or any other person affected by 69.31), the court may declare that those sections no longer operate in respect of that creditor or person, subject to any qualifications it considers proper, if satisfied that (a) the applicant is likely to be materially prejudiced by their continued operation, or (b) it is equitable on other grounds." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_4, and_assoc]

end rule_BIA_69_4

namespace rule_BIA_69_41_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_41_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The claim is a claim referred to in subsection 121(4)" = true ∧
    x.defeats "sections 69 to 69.31" = false ∧
    x.candidate "Sections 69 to 69.31 do not apply to a claim referred to in subsection 121(4). Section 121 is outside the block and not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_41_1, and_assoc]

end rule_BIA_69_41_1

namespace rule_BIA_69_41_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_41_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "creditor" = true ∧
    x.premise "The creditor has a claim referred to in subsection 121(4)" = true ∧
    x.premise "The target is property of the bankrupt vested in the trustee, or amounts payable to the estate under section 68 (either)" = true ∧
    x.performed "Even so, no creditor with a 121(4) claim has any remedy, or may commence or continue proceedings, against (a) property of a bankrupt that has vested in the trustee or (b) amounts payable to the estate under section 68." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_41_2, and_assoc]

end rule_BIA_69_41_2

namespace rule_BIA_69_42

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_42 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The power, duty or function is one listed in paragraphs (a) to (c)" = true ∧
    x.performed "No provision of the Act stays or restrains, and no order under the Act may stay or restrain, the exercise of powers, duties or functions given (a) to the Minister of Finance or the Superintendent of Financial Institutions by the Bank Act, the Cooperative Credit Associations Act, the Insurance Companies Act or the Trust and Loan Companies Act; (b) to the Governor in Council, the Minister of Finance or CDIC by the CDIC Act; or (c) to the Attorney General of Canada by the Winding-up and Restructuring Act. Those Acts are outside the Act and not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_42, and_assoc]

end rule_BIA_69_42

namespace rule_BIA_69_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The provincial provision has a similar purpose to ITA 224(1.2) or refers to it" = true ∧
    x.premise "The sum is a withheld income-tax-like amount, or is of the same nature as a CPP contribution under a provincial pension plan (either)" = true ∧
    x.premise "The stay in question is not one under 69(1)(c) or (d) or 69.1(1)(c) or (d)" = true ∧
    x.defeats "provincial garnishment provisions similar to ITA 224(1.2)" = false ∧
    x.defeats "69(1)(c)" = false ∧
    x.defeats "69(1)(d)" = false ∧
    x.defeats "69.1(1)(c)" = false ∧
    x.defeats "69.1(1)(d)" = false ∧
    x.candidate "Apart from the Crown stays in 69(1)(c) and (d) and 69.1(1)(c) and (d), sections 69 to 69.3 do not affect a provincial provision similar to or referring to ITA 224(1.2) that collects withheld income-tax-like sums or CPP-like contributions, and such a provision is deemed to have the same effect and scope against any creditor, however secured, as ITA 224(1.2) or CPP 23(2). ITA 224(1.2) and the CPP and EI Act collection provisions are outside the Act and not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_5, and_assoc]

end rule_BIA_69_5

namespace rule_BIA_69_6_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_6_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Powers, duties or functions relating to enforcing or administering an Act of Parliament or of a provincial legislature, or prescribed as a regulatory body" = true ∧
    x.candidate "In section 69.6, a regulatory body is a person or body with powers, duties or functions relating to the enforcement or administration of a federal or provincial Act, including a person or body prescribed to be one. What is prescribed (General Rules) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_6_1, and_assoc]

end rule_BIA_69_6_1

namespace rule_BIA_69_6_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_6_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "regulatory body" = true ∧
    x.premise "The matter is an investigation, action, suit or proceeding by or before a regulatory body in respect of the insolvent person" = true ∧
    x.premise "It is not the enforcement of a payment ordered by the regulatory body or the court" = true ∧
    x.defeats "69.6(3)" = false ∧
    x.defeats "69(1)" = false ∧
    x.defeats "69.1(1)" = false ∧
    x.candidate "No stay under section 69 or 69.1 affects a regulatory body's investigation of an insolvent person, or an action, suit or proceeding by or before it, other than the enforcement of a payment ordered by the regulatory body or the court." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_6_2, and_assoc]

end rule_BIA_69_6_2

namespace rule_BIA_69_6_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_6_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "court" = true ∧
    x.premise "Application by the insolvent person on notice to the regulatory body and likely affected persons" = true ∧
    x.premise "A viable proposal could not be made if 69.6(2) applied" = true ∧
    x.premise "It is not contrary to the public interest that the regulatory body be affected by the stay" = true ∧
    x.defeats "69.6(2)" = false ∧
    x.invoked "On application by the insolvent person, with notice to the regulatory body and likely affected persons, the court may order that 69.6(2) not apply to one or more of the regulatory body's proceedings if in its opinion (a) a viable proposal could not be made if 69.6(2) applied and (b) it is not contrary to the public interest that the regulatory body be affected by the stay." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_6_3, and_assoc]

end rule_BIA_69_6_3

namespace rule_BIA_69_6_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_6_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "court" = true ∧
    x.premise "A dispute as to whether the regulatory body is seeking to enforce its rights as a creditor" = true ∧
    x.premise "Application by the insolvent person on notice to the regulatory body" = true ∧
    x.invoked "Where it is disputed whether a regulatory body is seeking to enforce its rights as a creditor, the court may, on the insolvent person's application with notice to the regulatory body, declare both that it is doing so and that the enforcement is stayed." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_69_6_4, and_assoc]

end rule_BIA_69_6_4

namespace rule_BIA_70_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_70_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The process is against the property of a bankrupt" = true ∧
    x.premise "It has not been completely executed by payment to the creditor or the creditor's representative" = true ∧
    x.premise "It is not a right of a secured creditor" = true ∧
    x.candidate "Every bankruptcy order and assignment takes precedence over all attachments, garnishments, judgments, certificates of judgment, legal hypothecs of judgment creditors, executions and other process against the bankrupt's property, except process completely executed by payment to the creditor or the creditor's representative, and except the rights of a secured creditor." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_70_1, and_assoc]

end rule_BIA_70_1

namespace rule_BIA_70_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_70_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the estate" = true ∧
    x.premise "The creditor first attached by garnishment, or first filed with the executing officer an attachment, execution or other process against the bankrupt's property" = true ∧
    x.premise "One bill of costs only" = true ∧
    x.performed "Despite 70(1), one bill of costs of a barrister, solicitor or (in Quebec) an advocate, including executing officer's fees and land registration fees, is payable to the creditor who first attached by garnishment or filed an attachment, execution or other process with the executing officer." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_70_2, and_assoc]

end rule_BIA_70_2

namespace rule_BIA_71

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_71 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A bankruptcy order has been made, or an assignment filed with an official receiver" = true ∧
    x.defeats "this Act and the rights of secured creditors" = false ∧
    x.candidate "On a bankruptcy order or the filing of an assignment with an official receiver, the bankrupt ceases to have capacity to dispose of or deal with their property, which immediately passes to and vests in the trustee named, subject to the Act and to the rights of secured creditors; on a change of trustee it passes from trustee to trustee without any assignment or transfer." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_71, and_assoc]

end rule_BIA_71

namespace rule_BIA_72_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_72_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The other law relates to property and civil rights" = true ∧
    x.premise "It is not in conflict with this Act" = true ∧
    x.defeats "other law relating to property and civil rights" = false ∧
    x.candidate "The Act does not abrogate or supersede the substantive provisions of any other law relating to property and civil rights that are not in conflict with it, and the trustee may use all rights and remedies under that law in addition to those under the Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_72_1, and_assoc]

end rule_BIA_72_1

namespace rule_BIA_72_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_72_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The document is a bankruptcy order, assignment or other document made or executed under the authority of this Act" = true ∧
    x.premise "This Act does not otherwise provide" = true ∧
    x.defeats "this Act" = false ∧
    x.candidate "Except as the Act otherwise provides, no bankruptcy order, assignment or other document made or executed under the Act is within the operation of provincial enactments on deeds, mortgages, hypothecs, judgments, bills of sale, chattel mortgages, property or registration of documents affecting title." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_72_2, and_assoc]

end rule_BIA_72_2

namespace rule_BIA_72_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_72_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "licensee" = true ∧
    x.premise "The bankrupt is a party to an agreement granting another party a right to use the intellectual property" = true ∧
    x.premise "The intellectual property is included in a sale or disposition by the trustee" = true ∧
    x.premise "The other party continues to perform its obligations relating to the use" = true ∧
    x.candidate "A sale or disposition by the trustee of intellectual property does not affect another party's right under an agreement with the bankrupt to use it (including to enforce an exclusive use) for the term of the agreement and any extension as of right, as long as that party keeps performing its obligations relating to the use." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_72_1_1, and_assoc]

end rule_BIA_72_1_1

namespace rule_BIA_72_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_72_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "licensee" = true ∧
    x.premise "The bankrupt is a party to an agreement granting another party a right to use intellectual property" = true ∧
    x.premise "The trustee disclaims or resiliates the agreement" = true ∧
    x.premise "The other party continues to perform its obligations relating to the use" = true ∧
    x.candidate "The trustee's disclaimer or resiliation of an agreement granting another party a right to use intellectual property does not affect that party's right to use it for the term and any extension as of right, as long as it keeps performing its obligations relating to the use." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_72_1_2, and_assoc]

end rule_BIA_72_1_2

namespace rule_BIA_73_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_73_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The property was purchased in good faith under a sale by the executing officer" = true ∧
    x.candidate "An execution by seizure and sale of the bankrupt's property is not invalid only because it is an act of bankruptcy, and a good faith purchaser at the executing officer's sale acquires good title against the trustee." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_73_1, and_assoc]

end rule_BIA_73_1

namespace rule_BIA_73_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_73_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "executing officer, other court officer or other person who seized the property" = true ∧
    x.premise "An assignment or bankruptcy order has been made" = true ∧
    x.premise "The person has seized property of the bankrupt under execution, attachment or other process" = true ∧
    x.premise "The person has received a copy of the assignment or order certified by the trustee as a true copy" = true ∧
    x.performed "Once an assignment or bankruptcy order has been made, the executing officer, other court officer or anyone who has seized the bankrupt's property under execution, attachment or other process must, on receiving a copy certified by the trustee, immediately deliver all the bankrupt's property in their hands to the trustee." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_73_2, and_assoc]

end rule_BIA_73_2

namespace rule_BIA_73_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_73_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "executing officer" = true ∧
    x.premise "The executing officer has sold property of the bankrupt" = true ∧
    x.performed "If the executing officer has sold any of the bankrupt's property, the officer must deliver to the trustee the money realized, less the officer's fees and the costs referred to in 70(2). Typed as money realized minus (fees plus 70(2) costs); the text carries no floor words." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_73_3, and_assoc]

end rule_BIA_73_3

namespace rule_BIA_73_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_73_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "person holding the property" = true ∧
    x.premise "The property is under seizure for rent or taxes" = true ∧
    x.premise "A copy of the bankruptcy order or assignment certified by the trustee is produced" = true ∧
    x.performed "Property of a bankrupt under seizure for rent or taxes must be delivered without delay to the trustee on production of a certified copy of the order or assignment; the costs of distress (in Quebec, seizure) are secured by a security ranking ahead of any other on the property, and if it has been sold the proceeds less those costs and the sale costs are paid to the trustee. The remittance is typed as proceeds minus (costs of distress or seizure plus costs of sale); the text carries no floor words." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_73_4, and_assoc]

end rule_BIA_73_4

namespace rule_BIA_74_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_74_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "trustee" = true ∧
    x.premise "The bankrupt has an interest or estate in the real property, or a right in the immovable" = true ∧
    x.invoked "The bankruptcy order (or a copy certified by the court officer) or the assignment (or a copy certified by the official receiver) may be registered by or for the trustee against any real property or immovable in which the bankrupt has an interest, estate or right, in the provincial registry office where title documents are registered." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_74_1, and_assoc]

end rule_BIA_74_1

namespace rule_BIA_74_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_74_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The bankrupt is the registered owner of the real property or immovable, or the registered holder of the charge" = true ∧
    x.premise "The documents referred to in 74(1) have been registered" = true ∧
    x.candidate "If the bankrupt is the registered owner of real property or an immovable, or the registered holder of a charge, the trustee, on registering the 74(1) documents, is entitled to be registered as owner or holder free of all the encumbrances and charges mentioned in 70(1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_74_2, and_assoc]

end rule_BIA_74_2

namespace rule_BIA_74_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_74_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "trustee" = true ∧
    x.premise "The bankrupt owns, holds or has or is believed to have an interest, estate or right in registered real property, an immovable or a charge" = true ∧
    x.premise "A copy of the bankruptcy order or assignment has not been registered under 74(1)" = true ∧
    x.invoked "If the bankrupt owns, holds or is believed to have an interest in registered real property, an immovable or a charge, and the order or assignment has not been registered, the trustee may file a caveat or caution with the land registry; later registrations are subject to it unless it is removed or cancelled under the governing Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_74_3, and_assoc]

end rule_BIA_74_3

namespace rule_BIA_74_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_74_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "registry official" = true ∧
    x.premise "The trustee tenders the document for registration" = true ∧
    x.performed "Every registry official to whom a trustee tenders a bankruptcy order, assignment or other document for registration must register it under the ordinary procedure for real property or immovables." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_74_4, and_assoc]

end rule_BIA_74_4

namespace rule_BIA_75

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_75 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Made to or in favour of a bona fide purchaser, mortgagee or hypothecary creditor" = true ∧
    x.premise "For adequate valuable consideration" = true ∧
    x.premise "The bankruptcy order, assignment, notice or caution was not registered against the property in the proper office prior to the registration of the instrument" = true ∧
    x.candidate "Despite anything in the Act, a deed, transfer, agreement for sale, mortgage, charge or hypothec made to a bona fide purchaser, mortgagee or hypothecary creditor for adequate valuable consideration, covering real property or an immovable affected by a bankruptcy order or assignment, is valid under its terms and provincial law as if there were no bankruptcy order or assignment, unless the order, assignment, notice or caution was registered against the property first. The s. 97(2) meaning of adequate valuable consideration is limited to s. 97(1)(c) and (d) and is not linked here." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_75, and_assoc]

end rule_BIA_75

namespace rule_BIA_76

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_76 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any person" = true ∧
    x.premise "No permission of the inspectors and no court order" = true ∧
    x.performed "No property of a bankrupt may be removed from the province where it was at the date of the order or assignment without the inspectors' permission or an order of the court." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_76, and_assoc]

end rule_BIA_76

namespace rule_BIA_77_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_77_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "shareholder or member" = true ∧
    x.premise "The person is a shareholder or member of a bankrupt corporation" = true ∧
    x.premise "An amount is unpaid on the shares or the liability" = true ∧
    x.performed "Every shareholder or member of a bankrupt corporation must contribute the amount unpaid on their shares or on their liability to the corporation, its members or creditors under its Act, charter, instrument of incorporation or otherwise." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_77_1, and_assoc]

end rule_BIA_77_1

namespace rule_BIA_77_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_77_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The amount is one the contributory is liable to contribute under 77(1)" = true ∧
    x.candidate "The amount a contributory must contribute under 77(1) is deemed an asset of the corporation and a debt payable to the trustee at once on the corporation's bankruptcy." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_77_2, and_assoc]

end rule_BIA_77_2

namespace rule_BIA_78

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_78 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "banker" = true ∧
    x.premise "The banker has ascertained that the account holder is an undischarged bankrupt" = true ∧
    x.premise "Payment restriction lifts if no instructions are received from the trustee within one month of the information" = true ∧
    x.performed "A banker who learns that an account holder is an undischarged bankrupt must at once inform the trustee of the account, and then make no payments out of it except under a court order or the trustee's instructions, unless one month passes after informing the trustee without instructions." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_78, and_assoc]

end rule_BIA_78

namespace rule_BIA_79

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_79 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "secured creditor" = true ∧
    x.premise "The property of the bankrupt is held as a pledge, hypothec, pawn or other security" = true ∧
    x.premise "The trustee has given written notice of intention to inspect" = true ∧
    x.premise "The trustee has not yet had a reasonable opportunity to inspect and to exercise the right of redemption" = true ∧
    x.performed "Where the bankrupt's property is held as a pledge, hypothec, pawn or other security, the trustee may give written notice of intention to inspect it, and the person notified may not then realize the security until the trustee has had a reasonable opportunity to inspect and to exercise the right of redemption." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_79, and_assoc]

end rule_BIA_79

namespace rule_BIA_80

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_80 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "trustee" = true ∧
    x.premise "The trustee seized or disposed of the property without notice of any claim" = true ∧
    x.premise "At the date of the bankruptcy the property was not the bankrupt's or was subject to an unregistered security or charge" = true ∧
    x.premise "The court is not of the opinion that the trustee was negligent" = true ∧
    x.candidate "A trustee who seized or disposed of property in the possession or on the premises of a bankrupt without notice of a claim is not personally liable for loss or damage, or for costs of proceedings to establish a claim, if it later appears that at the date of the bankruptcy the property was not the bankrupt's or was subject to an unregistered security or charge, unless the court finds the trustee negligent in its duties regarding the property." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_80, and_assoc]

end rule_BIA_80

namespace rule_BIA_81_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "claimant" = true ∧
    x.premise "The property was in the possession of the bankrupt at the time of the bankruptcy" = true ∧
    x.premise "The person claims the property or an interest in it" = true ∧
    x.performed "A person who claims property, or an interest in it, in the bankrupt's possession at the time of the bankruptcy must file with the trustee a proof of claim verified by affidavit, giving its grounds and enough particulars to identify the property." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_1, and_assoc]

end rule_BIA_81_1

namespace rule_BIA_81_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "trustee" = true ∧
    x.premise "A proof of claim was filed under 81(1)" = true ∧
    x.premise "Deadline: the later of 15 days after filing and 15 days after the first meeting of creditors" = true ∧
    x.premise "Deemed abandonment unless the claimant appeals within 15 days after the notice of dispute is sent" = true ∧
    x.performed "Within 15 days after the claim is filed or after the first meeting of creditors, whichever is later, the trustee must either admit the claim and deliver the property, or send notice (in the prescribed manner) that it is disputed, with reasons. Unless the claimant appeals to the court within 15 days after the notice is sent, the claimant is deemed to have abandoned all right to the property, and the trustee may sell it free of the claimant's interest. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_2, and_assoc]

end rule_BIA_81_2

namespace rule_BIA_81_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The claim is to or in property under section 81" = true ∧
    x.candidate "The onus of establishing a claim to or in property under section 81 is on the claimant." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_3, and_assoc]

end rule_BIA_81_3

namespace rule_BIA_81_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "trustee" = true ∧
    x.premise "Notice to prove the claim was sent in the prescribed manner" = true ∧
    x.premise "No proof of claim in the prescribed form filed within 15 days after the notice was sent" = true ∧
    x.premise "Leave of the court for the sale or disposition" = true ∧
    x.invoked "The trustee may send notice (in the prescribed manner) to anyone to prove their claim to property under section 81; unless that person files a proof of claim in the prescribed form within 15 days after the notice is sent, the trustee may, with leave of the court, sell or dispose of the property free of that person's interest. What is prescribed (General Rules) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_4, and_assoc]

end rule_BIA_81_4

namespace rule_BIA_81_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any person" = true ∧
    x.premise "The property was in the possession of the bankrupt at the time of the bankruptcy" = true ∧
    x.performed "No proceedings may be instituted to establish a claim to, or recover an interest in, property in the bankrupt's possession at the time of the bankruptcy, except as section 81 provides." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_5, and_assoc]

end rule_BIA_81_5

namespace rule_BIA_81_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Applies to every person other than the trustee" = true ∧
    x.candidate "Nothing in section 81 extends the rights of any person other than the trustee." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_6, and_assoc]

end rule_BIA_81_6

namespace rule_BIA_81_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "supplier" = true ∧
    x.premise "Goods sold for use in relation to the purchaser's business, delivered to the purchaser or to the purchaser's agent or mandatary, and not fully paid for" = true ∧
    x.premise "(a) Written demand in the prescribed form within 15 days after the purchaser became bankrupt or subject to a receivership" = true ∧
    x.premise "(b) Goods delivered within 30 days before that day" = true ∧
    x.premise "(c) At the demand, the goods are in the possession of the purchaser, trustee or receiver, identifiable as the supplier's unpaid goods, in the same state as on delivery, not resold at arm's length and not subject to an agreement for sale at arm's length" = true ∧
    x.premise "(d) The entire balance owing is not paid forthwith after the demand" = true ∧
    x.defeats "81.1" = false ∧
    x.invoked "An unpaid supplier who sold goods for use in relation to the purchaser's business and delivered them to the purchaser or to the purchaser's agent or mandatary may have access to and repossess them at its own expense, and the purchaser, trustee or receiver, or the purchaser's agent or mandatary, as the case may be, must release them, if (a) a written demand in the prescribed form is presented within 15 days after the purchaser became bankrupt or subject to a receivership, (b) the goods were delivered within 30 days before that day, (c) when the demand is presented the goods are in the possession of the purchaser, trustee or receiver, identifiable, in the same state, not resold at arm's length and not under an agreement for sale at arm's length, and (d) the balance owing is not paid forthwith after the demand. What is prescribed (General Rules) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_1_1, and_assoc]

end rule_BIA_81_1_1

namespace rule_BIA_81_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The goods were partly paid for when the demand under 81.1(1)(a) was presented" = true ∧
    x.candidate "If the goods were partly paid for when the demand was presented, the right to repossess is read as a right (a) to repossess a portion proportional to the unpaid amount, or (b) to repossess all the goods on paying back the partial payment. The proportion in (a) divides by a variable (the price), which the expression type cannot state, so it stays in prose." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_1_2, and_assoc]

end rule_BIA_81_1_2

namespace rule_BIA_81_1_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_1_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A notice of intention or proposal was filed after delivery and before the purchaser became bankrupt or subject to a receivership" = true ∧
    x.candidate "If a notice of intention under 50.4 or a proposal was filed after delivery and before the bankruptcy or receivership, the 30-day delivery period in 81.1(1)(b) is the 30 days before the notice of intention was filed (or, if none, the proposal)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_1_4, and_assoc]

end rule_BIA_81_1_4

namespace rule_BIA_81_1_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_1_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Not exercised within the 15-day period" = true ∧
    x.premise "Not extended before expiry by the trustee, receiver or court" = true ∧
    x.candidate "The supplier's right expires if not exercised within the 15-day period in 81.1(1)(a), unless the trustee, receiver or court extends it before it expires." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_1_5, and_assoc]

end rule_BIA_81_1_5

namespace rule_BIA_81_1_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_1_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Not against a bona fide subsequent purchaser for value without notice of the demand" = true ∧
    x.candidate "The supplier's right ranks above every other claim or right against the purchaser in respect of the goods, other than that of a bona fide subsequent purchaser for value without notice of the demand." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_1_6, and_assoc]

end rule_BIA_81_1_6

namespace rule_BIA_81_1_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_1_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "court" = true ∧
    x.premise "Application by the purchaser, trustee or receiver" = true ∧
    x.performed "The purchaser, trustee or receiver may apply to the court for directions on any matter under section 81.1, and the court must give in writing the directions it considers proper." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_1_7, and_assoc]

end rule_BIA_81_1_7

namespace rule_BIA_81_1_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_1_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "court" = true ∧
    x.premise "The supplier is aggrieved by an act, omission or decision of the purchaser, trustee or receiver" = true ∧
    x.invoked "A supplier aggrieved by an act, omission or decision of the purchaser, trustee or receiver may apply to the court, which may make the order it considers proper." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_1_8, and_assoc]

end rule_BIA_81_1_8

namespace rule_BIA_81_1_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_1_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The right is one under subsection 34(1) or section 37" = true ∧
    x.defeats "34(1) or section 37" = false ∧
    x.candidate "Subsections 81.1(7) and (8) do not stop anyone exercising a right under 34(1) or section 37 (outside the block). A saving." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_1_9, and_assoc]

end rule_BIA_81_1_9

namespace rule_BIA_81_1_10

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_1_10 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "supplier" = true ∧
    x.premise "The supplier repossessed the goods under section 81.1" = true ∧
    x.performed "A supplier who repossesses goods under section 81.1 is not entitled to be paid for them." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_1_10, and_assoc]

end rule_BIA_81_1_10

namespace rule_BIA_81_1_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_1_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The right arises under the law of a province" = true ∧
    x.defeats "the law of a province" = false ∧
    x.candidate "Section 81.1 does not stop a supplier exercising any right under provincial law. A saving." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_1_11, and_assoc]

end rule_BIA_81_1_11

namespace rule_BIA_81_1_12_PSR

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_1_12_PSR x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Some property of the person is under the possession or control of a receiver" = true ∧
    x.candidate "In section 81.1, a person who is subject to a receivership is a person any of whose property is under the possession or control of a receiver." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_1_12_PSR, and_assoc]

end rule_BIA_81_1_12_PSR

namespace rule_BIA_81_1_12_R

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_1_12_R x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A receiver within the meaning of subsection 243(2)" = true ∧
    x.candidate "In section 81.1, receiver means a receiver within the meaning of subsection 243(2) (outside the block; cross-reference recorded here)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_1_12_R, and_assoc]

end rule_BIA_81_1_12_R

namespace rule_BIA_81_2_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_2_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) Products of agriculture, of the sea, lakes and rivers, or of aquaculture sold and delivered for use in the purchaser's business" = true ∧
    x.premise "(b) Delivered within the fifteen days before the purchaser's bankruptcy or the first day on which there was a receiver (243(2)) in relation to the purchaser" = true ∧
    x.premise "(c) Not fully paid as of that day" = true ∧
    x.premise "(d) Proof of claim in the prescribed form filed within thirty days after that day" = true ∧
    x.defeats "81.1" = false ∧
    x.candidate "A farmer, fisherman or aquaculturist who sold and delivered products for use in the purchaser's business within the fifteen days before the purchaser's bankruptcy (or the first day of a receiver under 243(2)), was not fully paid by that day, and files a proof of claim in the prescribed form within thirty days after it, has a claim for the unpaid amount secured on all the purchaser's inventory as of that day. The security ranks above every other claim, right, charge or security against the inventory, whenever it arose, except a supplier's right under 81.1. The trustee's or receiver's liability on disposing of the inventory is rule BIA-81.2-1-L. What is prescribed (General Rules) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_2_1, and_assoc]

end rule_BIA_81_2_1

namespace rule_BIA_81_2_1_L

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_2_1_L x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "trustee or receiver" = true ∧
    x.premise "The trustee or receiver took possession of or disposed of inventory covered by the security" = true ∧
    x.performed "A trustee or receiver who takes possession of or in any way disposes of inventory covered by the 81.2(1) security is liable for the farmer's, fisherman's or aquaculturist's claim to the extent of the net amount realized on the disposition after deducting the cost of realization, and is subrogated to their rights to the extent of the amounts paid. Typed as lesser(claim, excess(realized, cost of realization)): a net amount realized cannot be below zero, so the inner difference is floored; the outer cap is the claim." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_2_1_L, and_assoc]

end rule_BIA_81_2_1_L

namespace rule_BIA_81_2_2_AQUACULTURE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_2_2_AQUACULTURE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Cultivation of aquatic plants and animals" = true ∧
    x.candidate "In section 81.2, aquaculture means the cultivation of aquatic plants and animals." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_2_2_AQUACULTURE, and_assoc]

end rule_BIA_81_2_2_AQUACULTURE

namespace rule_BIA_81_2_2_AQOP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_2_2_AQOP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Premises or site where aquaculture is carried out" = true ∧
    x.candidate "An aquaculture operation is any premises or site where aquaculture is carried out." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_2_2_AQOP, and_assoc]

end rule_BIA_81_2_2_AQOP

namespace rule_BIA_81_2_2_AQUACULTURIST

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_2_2_AQUACULTURIST x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Owner, occupier, lessor or lessee of an aquaculture operation (inclusive definition)" = true ∧
    x.candidate "Aquaculturist includes the owner, occupier, lessor and lessee of an aquaculture operation." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_2_2_AQUACULTURIST, and_assoc]

end rule_BIA_81_2_2_AQUACULTURIST

namespace rule_BIA_81_2_2_APA

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_2_2_APA x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Live in an aquatic environment at most stages of development or life cycle" = true ∧
    x.candidate "Aquatic plants and animals are plants and animals that live in an aquatic environment at most stages of their development or life cycles." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_2_2_APA, and_assoc]

end rule_BIA_81_2_2_APA

namespace rule_BIA_81_2_2_FARM

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_2_2_FARM x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Land in Canada used for farming as described" = true ∧
    x.candidate "Farm means land in Canada used for farming, which includes livestock raising, dairying, bee-keeping, fruit growing, the growing of trees and all tillage of the soil." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_2_2_FARM, and_assoc]

end rule_BIA_81_2_2_FARM

namespace rule_BIA_81_2_2_FARMER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_2_2_FARMER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Owner, occupier, lessor or lessee of a farm (inclusive definition)" = true ∧
    x.candidate "Farmer includes the owner, occupier, lessor and lessee of a farm." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_2_2_FARMER, and_assoc]

end rule_BIA_81_2_2_FARMER

namespace rule_BIA_81_2_2_FISH

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_2_2_FISH x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Inclusive definition" = true ∧
    x.candidate "Fish includes shellfish, crustaceans and marine animals." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_2_2_FISH, and_assoc]

end rule_BIA_81_2_2_FISH

namespace rule_BIA_81_2_2_FISHERMAN

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_2_2_FISHERMAN x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The person's business consists in whole or in part of fishing" = true ∧
    x.candidate "A fisherman is a person whose business consists wholly or partly of fishing." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_2_2_FISHERMAN, and_assoc]

end rule_BIA_81_2_2_FISHERMAN

namespace rule_BIA_81_2_2_FISHING

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_2_2_FISHING x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Fishing for or catching fish by any method" = true ∧
    x.candidate "Fishing means fishing for or catching fish by any method." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_2_2_FISHING, and_assoc]

end rule_BIA_81_2_2_FISHING

namespace rule_BIA_81_2_2_PAGR

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_2_2_PAGR x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Direct products of the soil (a) or indirect products of the soil (b) (inclusive definition)" = true ∧
    x.candidate "Products of agriculture include (a) grain, hay, roots, vegetables, fruits, other crops and all other direct products of the soil, and (b) honey, livestock (alive or dead), dairy products, eggs and all other indirect products of the soil." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_2_2_PAGR, and_assoc]

end rule_BIA_81_2_2_PAGR

namespace rule_BIA_81_2_2_PAQ

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_2_2_PAQ x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Cultivated aquatic plants and animals (inclusive definition)" = true ∧
    x.candidate "Products of aquaculture include all cultivated aquatic plants and animals." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_2_2_PAQ, and_assoc]

end rule_BIA_81_2_2_PAQ

namespace rule_BIA_81_2_2_PSEA

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_2_2_PSEA x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Fish, marine and freshwater life, and substances from any water" = true ∧
    x.premise "Not products of aquaculture" = true ∧
    x.candidate "Products of the sea, lakes and rivers include fish of all kinds, marine and freshwater organic and inorganic life and any substances extracted or derived from any water, but not products of aquaculture." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_2_2_PSEA, and_assoc]

end rule_BIA_81_2_2_PSEA

namespace rule_BIA_81_2_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_2_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The thing is included in one of the three product definitions" = true ∧
    x.candidate "For section 81.2, each thing within products of agriculture, products of aquaculture and products of the sea, lakes and rivers comprises that thing in any form or state, any part of it, and any product or by-product of or derived from it." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_2_3, and_assoc]

end rule_BIA_81_2_3

namespace rule_BIA_81_2_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_2_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The goods are products in one of the three classes" = true ∧
    x.candidate "For greater certainty, goods in section 81.1 include products of agriculture, of the sea, lakes and rivers, and of aquaculture." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_2_4, and_assoc]

end rule_BIA_81_2_4

namespace rule_BIA_81_2_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_2_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The right is under section 81.1 or the law of a province" = true ∧
    x.defeats "81.1(1)" = false ∧
    x.defeats "the law of a province" = false ∧
    x.candidate "Section 81.2 does not stop a farmer, fisherman or aquaculturist from exercising (a) the right to repossess under 81.1 or (b) any right under provincial law. A saving." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_2_5, and_assoc]

end rule_BIA_81_2_5

namespace rule_BIA_81_3_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_3_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The claimant is a clerk, servant, travelling salesperson, labourer or worker" = true ∧
    x.premise "Owed wages, salaries, commissions or compensation for services rendered from six months before the date of the initial bankruptcy event to the date of the bankruptcy" = true ∧
    x.premise "Secured amount: at most $2,000 less amounts paid by the trustee or a receiver for those services" = true ∧
    x.candidate "The claim of a clerk, servant, travelling salesperson, labourer or worker owed wages, salaries, commissions or compensation by a bankrupt for services in the period from six months before the date of the initial bankruptcy event to the date of the bankruptcy is secured, as of the date of the bankruptcy, up to $2,000 less any amount the trustee or a receiver paid for those services, by security on the bankrupt's current assets on that date. The cap is reduced by amounts already paid for those services, and floored at zero: secured = lesser(owed, excess(cap, paid)), where owed is the balance still owed after any such payment. Current assets (s. 2) is not encoded. The date of the initial bankruptcy event (s. 2) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_3_1, and_assoc]

end rule_BIA_81_3_1

namespace rule_BIA_81_3_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_3_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The commission is payable on shipment, delivery or payment" = true ∧
    x.premise "The shipment, delivery or payment happened in the 81.3(1) period" = true ∧
    x.candidate "For 81.3(1), commissions payable when goods are shipped, delivered or paid for, if that happens in the 81.3(1) period, are deemed earned in that period." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_3_2, and_assoc]

end rule_BIA_81_3_2

namespace rule_BIA_81_3_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_3_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The claimant is a travelling salesperson" = true ∧
    x.premise "Owed money for disbursements properly incurred in and about the bankrupt's business during the 81.3(1) period" = true ∧
    x.premise "Secured amount: at most $1,000 less amounts paid by the trustee or a receiver for those disbursements" = true ∧
    x.candidate "The claim of a travelling salesperson owed money by a bankrupt for disbursements properly incurred in the bankrupt's business during the 81.3(1) period is secured, as of the date of the bankruptcy, up to $1,000 less any amount the trustee or a receiver paid for those disbursements, by security on the bankrupt's current assets on that date. The cap is reduced by amounts already paid for those disbursements, and floored at zero: secured = lesser(owed, excess(cap, paid)), where owed is the balance still owed after any such payment. " = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_3_3, and_assoc]

end rule_BIA_81_3_3

namespace rule_BIA_81_3_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_3_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The competing claim is against the bankrupt's current assets" = true ∧
    x.defeats "81.1(1)" = false ∧
    x.defeats "81.2(1)" = false ∧
    x.defeats "67(3)" = false ∧
    x.candidate "A security under section 81.3 ranks above every other claim, right, charge or security against the bankrupt's current assets, whenever it arose, except rights under sections 81.1 and 81.2 and amounts in 67(3) deemed held in trust." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_3_4, and_assoc]

end rule_BIA_81_3_4

namespace rule_BIA_81_3_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_3_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "trustee" = true ∧
    x.premise "The trustee disposed of current assets covered by the security" = true ∧
    x.performed "A trustee who disposes of current assets covered by the security is liable for the employee's claim up to the amount realized on the disposition, and is subrogated to the employee's rights for amounts the trustee paid. The measure is typed as lesser(claimAmount, amountRealized), where claimAmount is the claim or amounts the security covers (the secured part, not the gross claim): the liability is that secured claim, capped at the amount realized." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_3_5, and_assoc]

end rule_BIA_81_3_5

namespace rule_BIA_81_3_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_3_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "officer or director" = true ∧
    x.premise "The claimant is an officer or director of the bankrupt" = true ∧
    x.defeats "81.3(1)" = false ∧
    x.defeats "81.3(3)" = false ∧
    x.performed "No officer or director of the bankrupt is entitled to a claim secured under section 81.3." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_3_6, and_assoc]

end rule_BIA_81_3_6

namespace rule_BIA_81_3_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_3_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "non-arm's length claimant" = true ∧
    x.premise "The person was not dealing at arm's length with the bankrupt in respect of the transaction" = true ∧
    x.premise "The trustee is not of the opinion that a substantially similar transaction would have been entered into at arm's length" = true ∧
    x.defeats "81.3(1)" = false ∧
    x.defeats "81.3(3)" = false ∧
    x.performed "A person not dealing at arm's length with the bankrupt in a transaction is not entitled to a security under section 81.3 for a claim from it, unless the trustee considers it reasonable to conclude, having regard to the circumstances (remuneration, terms, duration, nature and importance of the services), that they would have entered into a substantially similar transaction at arm's length. Arm's length (s. 4) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_3_7, and_assoc]

end rule_BIA_81_3_7

namespace rule_BIA_81_3_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_3_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "claimant" = true ∧
    x.premise "The claim is one referred to in section 81.3" = true ∧
    x.performed "A claim under section 81.3 is proved by delivering to the trustee a proof of claim in the prescribed form. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_3_8, and_assoc]

end rule_BIA_81_3_8

namespace rule_BIA_81_3_9_COMP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_3_9_COMP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Includes vacation pay" = true ∧
    x.premise "Excludes termination and severance pay" = true ∧
    x.candidate "In section 81.3, compensation includes vacation pay but not termination or severance pay." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_3_9_COMP, and_assoc]

end rule_BIA_81_3_9_COMP

namespace rule_BIA_81_3_9_R

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_3_9_R x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A receiver under 243(2), or an interim receiver under 46(1), 47(1) or 47.1(1)" = true ∧
    x.candidate "In section 81.3, receiver means a receiver within the meaning of 243(2) or an interim receiver appointed under 46(1), 47(1) or 47.1(1) (cross-references outside the block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_3_9_R, and_assoc]

end rule_BIA_81_3_9_R

namespace rule_BIA_81_4_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_4_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The claimant is a clerk, servant, travelling salesperson, labourer or worker" = true ∧
    x.premise "Owed by a person subject to a receivership for services rendered in the six months before the first day there was a receiver" = true ∧
    x.premise "Secured amount: at most $2,000 less amounts paid by a receiver or trustee for those services" = true ∧
    x.candidate "The claim of a clerk, servant, travelling salesperson, labourer or worker owed wages, salaries, commissions or compensation by a person subject to a receivership for services in the six months before the first day there was a receiver is secured, as of that day, up to $2,000 less any amount a receiver or trustee paid for those services, by security on the person's current assets in the receiver's possession or control. The cap is reduced by amounts already paid for those services, and floored at zero: secured = lesser(owed, excess(cap, paid)), where owed is the balance still owed after any such payment. " = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_4_1, and_assoc]

end rule_BIA_81_4_1

namespace rule_BIA_81_4_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_4_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Shipment, delivery or payment within the six-month period" = true ∧
    x.candidate "For 81.4(1), commissions payable on shipment, delivery or payment within the six-month period are deemed earned in those six months." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_4_2, and_assoc]

end rule_BIA_81_4_2

namespace rule_BIA_81_4_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_4_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The claimant is a travelling salesperson" = true ∧
    x.premise "Owed for disbursements properly incurred in the six months before the first day of the receiver" = true ∧
    x.premise "Secured amount: at most $1,000 less amounts paid by a receiver or trustee" = true ∧
    x.candidate "The claim of a travelling salesperson owed money by a person subject to a receivership for disbursements properly incurred in the person's business in the six months before the first day of the receiver is secured, as of that day, up to $1,000 less any amount a receiver or trustee paid for them, by security on the current assets in the receiver's possession or control. The cap is reduced by amounts already paid for those disbursements, and floored at zero: secured = lesser(owed, excess(cap, paid)), where owed is the balance still owed after any such payment. " = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_4_3, and_assoc]

end rule_BIA_81_4_3

namespace rule_BIA_81_4_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_4_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The competing claim is against the person's current assets" = true ∧
    x.defeats "81.1(1)" = false ∧
    x.defeats "81.2(1)" = false ∧
    x.candidate "A security under section 81.4 ranks above every other claim, right, charge or security against the person's current assets, whenever it arose, except rights under sections 81.1 and 81.2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_4_4, and_assoc]

end rule_BIA_81_4_4

namespace rule_BIA_81_4_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_4_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "receiver" = true ∧
    x.premise "The receiver took possession of or disposed of current assets covered by the security" = true ∧
    x.performed "A receiver who takes possession of or disposes of current assets covered by the security is liable for the employee's claim up to the amount realized, and is subrogated to the employee's rights for amounts the receiver paid. The measure is typed as lesser(claimAmount, amountRealized), where claimAmount is the claim or amounts the security covers (the secured part, not the gross claim): the liability is that secured claim, capped at the amount realized." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_4_5, and_assoc]

end rule_BIA_81_4_5

namespace rule_BIA_81_4_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_4_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "officer or director" = true ∧
    x.premise "The claimant is an officer or director of the person" = true ∧
    x.defeats "81.4(1)" = false ∧
    x.defeats "81.4(3)" = false ∧
    x.performed "No officer or director of the person subject to a receivership is entitled to a claim secured under section 81.4." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_4_6, and_assoc]

end rule_BIA_81_4_6

namespace rule_BIA_81_4_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_4_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "non-arm's length claimant" = true ∧
    x.premise "Not dealing at arm's length in respect of the transaction" = true ∧
    x.premise "The receiver is not of the opinion that a substantially similar transaction would have been entered into at arm's length" = true ∧
    x.defeats "81.4(1)" = false ∧
    x.defeats "81.4(3)" = false ∧
    x.performed "A person not dealing at arm's length with the person subject to a receivership in a transaction is not entitled to a security under section 81.4 for a claim from it, unless the receiver considers it reasonable to conclude they would have entered into a substantially similar transaction at arm's length. Arm's length (s. 4) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_4_7, and_assoc]

end rule_BIA_81_4_7

namespace rule_BIA_81_4_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_4_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "claimant" = true ∧
    x.premise "The claim is one referred to in section 81.4" = true ∧
    x.performed "A claim under section 81.4 is proved by delivering to the receiver a proof of claim in the prescribed form. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_4_8, and_assoc]

end rule_BIA_81_4_8

namespace rule_BIA_81_4_9_COMP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_4_9_COMP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Includes vacation pay" = true ∧
    x.premise "Excludes termination and severance pay" = true ∧
    x.candidate "In section 81.4, compensation includes vacation pay but not termination or severance pay." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_4_9_COMP, and_assoc]

end rule_BIA_81_4_9_COMP

namespace rule_BIA_81_4_9_PSR

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_4_9_PSR x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Some property is in the possession or under the control of a receiver" = true ∧
    x.candidate "In section 81.4, a person who is subject to a receivership is a person any of whose property is in the possession or under the control of a receiver." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_4_9_PSR, and_assoc]

end rule_BIA_81_4_9_PSR

namespace rule_BIA_81_4_9_R

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_4_9_R x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A receiver under 243(2), or an interim receiver under 46(1), 47(1) or 47.1(1)" = true ∧
    x.candidate "In section 81.4, receiver means a receiver within the meaning of 243(2) or an interim receiver appointed under 46(1), 47(1) or 47.1(1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_4_9_R, and_assoc]

end rule_BIA_81_4_9_R

namespace rule_BIA_81_5_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_5_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The bankrupt is an employer that participated or participates in a prescribed pension plan for its employees" = true ∧
    x.premise "The amounts are unpaid to the fund on the date of bankruptcy" = true ∧
    x.premise "The amounts are of a kind listed in paragraph (a), (b) or (c)" = true ∧
    x.candidate "If the bankrupt is an employer that participated or participates in a prescribed pension plan for its employees, the amounts unpaid to the plan's fund on the date of bankruptcy are secured on all the bankrupt's assets: (a) employee deductions for the fund; (b) for a federally regulated plan, the employer's normal cost, special payments, other unfunded liability or solvency deficiency amounts, defined contribution amounts and PRPP amounts; (c) for any other prescribed plan, the equivalent amounts as if federally regulated. The amounts are measured under the Pension Benefits Standards Act, 1985, its Regulations and the Pooled Registered Pension Plans Act, outside the Act; the section adds no computation of its own, so no typed formula is carried. What is prescribed (General Rules) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_5_1, and_assoc]

end rule_BIA_81_5_1

namespace rule_BIA_81_5_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_5_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The competing claim is against the bankrupt's assets" = true ∧
    x.defeats "81.1(1)" = false ∧
    x.defeats "81.2(1)" = false ∧
    x.defeats "67(3)" = false ∧
    x.defeats "81.3(1)" = false ∧
    x.defeats "81.4(1)" = false ∧
    x.candidate "A security under section 81.5 ranks above every other claim, right, charge or security against the bankrupt's assets, whenever it arose, except (a) rights under 81.1 and 81.2, (b) 67(3) deemed trust amounts and (c) securities under 81.3 and 81.4." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_5_2, and_assoc]

end rule_BIA_81_5_2

namespace rule_BIA_81_5_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_5_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "trustee" = true ∧
    x.premise "The trustee disposed of assets covered by the security" = true ∧
    x.performed "A trustee who disposes of assets covered by the security is liable for the 81.5(1) amounts up to the amount realized, and is subrogated to the fund's rights for those amounts. The measure is typed as lesser(claimAmount, amountRealized), where claimAmount is the claim or amounts the security covers (the secured part, not the gross claim): the liability is that secured claim, capped at the amount realized." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_5_3, and_assoc]

end rule_BIA_81_5_3

namespace rule_BIA_81_6_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_6_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The person subject to a receivership is an employer who participated or participates in a prescribed pension plan for its employees" = true ∧
    x.premise "The amounts are unpaid immediately before the first day there was a receiver" = true ∧
    x.premise "The amounts are of a kind listed in paragraph (a), (b) or (c)" = true ∧
    x.candidate "If a person subject to a receivership is an employer that participated or participates in a prescribed pension plan, the amounts listed in (a) to (c) unpaid immediately before the first day there was a receiver are secured on all the person's assets. The amounts are measured under the Pension Benefits Standards Act, 1985, its Regulations and the Pooled Registered Pension Plans Act, outside the Act; the section adds no computation of its own, so no typed formula is carried. What is prescribed (General Rules) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_6_1, and_assoc]

end rule_BIA_81_6_1

namespace rule_BIA_81_6_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_6_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The competing claim is against the person's assets" = true ∧
    x.defeats "81.1(1)" = false ∧
    x.defeats "81.2(1)" = false ∧
    x.defeats "81.3(1)" = false ∧
    x.defeats "81.4(1)" = false ∧
    x.candidate "A security under section 81.6 ranks above every other claim, right, charge or security against the person's assets, whenever it arose, except rights under 81.1 and 81.2 and securities under 81.3 and 81.4." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_6_2, and_assoc]

end rule_BIA_81_6_2

namespace rule_BIA_81_6_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_6_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "receiver" = true ∧
    x.premise "The receiver disposed of assets covered by the security" = true ∧
    x.performed "A receiver who disposes of assets covered by the security is liable for the 81.6(1) amounts up to the amount realized, and is subrogated to the fund's rights for those amounts. The measure is typed as lesser(claimAmount, amountRealized), where claimAmount is the claim or amounts the security covers (the secured part, not the gross claim): the liability is that secured claim, capped at the amount realized." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_6_3, and_assoc]

end rule_BIA_81_6_3

namespace rule_BIA_81_6_4_PSR

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_6_4_PSR x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Some property is in the possession or under the control of a receiver" = true ∧
    x.candidate "In section 81.6, a person who is subject to a receivership is a person any of whose property is in the possession or under the control of a receiver." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_6_4_PSR, and_assoc]

end rule_BIA_81_6_4_PSR

namespace rule_BIA_81_6_4_R

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_6_4_R x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A receiver under 243(2), or an interim receiver under 46(1), 47(1) or 47.1(1)" = true ∧
    x.candidate "In section 81.6, receiver means a receiver within the meaning of 243(2) or an interim receiver appointed under 46(1), 47(1) or 47.1(1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_6_4_R, and_assoc]

end rule_BIA_81_6_4_R

namespace rule_BIA_81_7_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_7_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The supplier sold perishable fruits or vegetables for use in the purchaser's business and is not fully paid" = true ∧
    x.premise "(a) Notice in the invoice, or otherwise within 30 days of receipt, in the prescribed form and manner" = true ∧
    x.premise "(b) Payment terms of 30 days or less for the whole balance" = true ∧
    x.premise "(c) The whole balance is not paid when due under the invoice" = true ∧
    x.defeats "81.7" = false ∧
    x.candidate "If a supplier sold perishable fruits or vegetables for use in the purchaser's business and has not been fully paid, the produce and any proceeds of sale are deemed held in trust by the purchaser for the supplier, if (a) the supplier gave notice in the invoice, or otherwise within 30 days of the purchaser's receipt, in the prescribed form and manner, of its intention to rely on its right as beneficial owner if the purchaser becomes bankrupt or subject to a receivership, (b) the purchaser has 30 days or less to pay the whole balance, and (c) the purchaser, trustee or receiver does not pay the balance when due under the invoice. What is prescribed (General Rules) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_7_1, and_assoc]

end rule_BIA_81_7_1

namespace rule_BIA_81_7_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_7_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The produce and proceeds are deemed held in trust under 81.7(1)" = true ∧
    x.candidate "For greater certainty, 67(1)(a) applies once the produce and its proceeds are deemed held in trust under 81.7(1), so they are not divisible among the purchaser's creditors." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_7_2, and_assoc]

end rule_BIA_81_7_2

namespace rule_BIA_81_7_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_7_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "court" = true ∧
    x.premise "Application by the purchaser, trustee or receiver" = true ∧
    x.performed "The purchaser, trustee or receiver may apply to the court for directions on any matter under section 81.7, and the court must give in writing the directions it considers proper." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_7_3, and_assoc]

end rule_BIA_81_7_3

namespace rule_BIA_81_7_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_7_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "court" = true ∧
    x.premise "The supplier is aggrieved by an act, omission or decision of the purchaser, trustee or receiver" = true ∧
    x.invoked "A supplier aggrieved by an act, omission or decision of the purchaser, trustee or receiver may apply to the court, which may make any order it considers proper." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_7_4, and_assoc]

end rule_BIA_81_7_4

namespace rule_BIA_81_7_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_7_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The right is one under subsection 34(1) or section 37" = true ∧
    x.defeats "34(1) or section 37" = false ∧
    x.candidate "Subsections 81.7(3) and (4) do not stop anyone exercising a right under 34(1) or section 37. A saving." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_7_5, and_assoc]

end rule_BIA_81_7_5

namespace rule_BIA_81_7_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_7_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The province is where the purchaser resided or carried on business when it became bankrupt" = true ∧
    x.defeats "provincial laws of general application on trusts" = false ∧
    x.candidate "The general trust law of the province where the purchaser resided or carried on business when it became bankrupt applies to the trust, and prevails over section 81.7 to the extent of any inconsistency or conflict." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_7_6, and_assoc]

end rule_BIA_81_7_6

namespace rule_BIA_81_7_7_PFV

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_7_7_PFV x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Repackaged or transformed produce counts if its nature remains unchanged (inclusive definition)" = true ∧
    x.candidate "In section 81.7, perishable fruits or vegetables include perishable fruits and vegetables the purchaser has repackaged or transformed, so long as their nature remains unchanged." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_7_7_PFV, and_assoc]

end rule_BIA_81_7_7_PFV

namespace rule_BIA_81_7_7_POS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_7_7_POS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Proceeds of the purchaser's sale of the produce subject to the trust" = true ∧
    x.premise "Segregated or mixed" = true ∧
    x.candidate "Proceeds of sale are the proceeds of the purchaser's sale of the produce subject to the trust, whether or not kept in a separate account or mixed with other funds." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_7_7_POS, and_assoc]

end rule_BIA_81_7_7_POS

namespace rule_BIA_81_7_7_R

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_7_7_R x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A receiver within the meaning of subsection 243(2)" = true ∧
    x.candidate "In section 81.7, receiver means a receiver within the meaning of 243(2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_7_7_R, and_assoc]

end rule_BIA_81_7_7_R

namespace rule_BIA_81_7_7_STR

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_7_7_STR x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Some property is under the possession or control of a receiver" = true ∧
    x.candidate "Subject to a receivership, in relation to a person, means that some of the person's property is under the possession or control of a receiver." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_81_7_7_STR, and_assoc]

end rule_BIA_81_7_7_STR

namespace rule_BIA_82_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_82_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "trustee" = true ∧
    x.premise "The articles are subject to a patent or a certificate of supplementary protection under the Patent Act" = true ∧
    x.premise "They were sold to the bankrupt subject to restrictions or limitations" = true ∧
    x.invoked "If the bankrupt's property vesting in the trustee includes articles subject to a patent or certificate of supplementary protection under the Patent Act that were sold to the bankrupt with restrictions or limitations, the trustee is not bound by them and may sell the articles free and clear of them. The Patent Act is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_82_1, and_assoc]

end rule_BIA_82_1

namespace rule_BIA_82_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_82_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "manufacturer or vendor" = true ∧
    x.premise "The manufacturer or vendor objects to the disposition" = true ∧
    x.premise "Written notice of the objection is given to the trustee before the sale or disposition" = true ∧
    x.invoked "If the manufacturer or vendor objects to the trustee's disposition and gives written notice of the objection before the sale, it may buy the articles at their invoice prices, less any reasonable deduction for depreciation or deterioration." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_82_2, and_assoc]

end rule_BIA_82_2

namespace rule_BIA_83_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_83_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The manuscripts or copyright were assigned, in whole or in part, to the publisher, printer, firm or person becoming bankrupt" = true ∧
    x.candidate "Despite anything in this or any other statute, the author's manuscripts and any copyright or interest in a copyright assigned to a publisher, printer, firm or person who becomes bankrupt are dealt with as paragraphs (a) to (c) provide. Each paragraph is its own rule." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_83_1, and_assoc]

end rule_BIA_83_1

namespace rule_BIA_83_1_a

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_83_1_a x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Not published and put on the market at the time of the bankruptcy" = true ∧
    x.premise "No expense incurred in connection with the work" = true ∧
    x.candidate "If the work was not published and put on the market at the time of the bankruptcy and no expense was incurred on it, the manuscripts and copyright revert to the author or heirs, and any contract with the bankrupt terminates and is void (in Quebec, null)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_83_1_a, and_assoc]

end rule_BIA_83_1_a

namespace rule_BIA_83_1_b

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_83_1_b x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The work has been put into type in whole or in part" = true ∧
    x.premise "The bankrupt incurred expenses" = true ∧
    x.premise "The author pays the expenses within six months after the date of the bankruptcy; otherwise the trustee may carry out the contract" = true ∧
    x.candidate "If the work was put into type in whole or part and the bankrupt incurred expenses, it reverts to the author on payment of those expenses, with the product of them, and the contract terminates; but if the author does not exercise this right within six months after the date of the bankruptcy, the trustee may carry out the original contract." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_83_1_b, and_assoc]

end rule_BIA_83_1_b

namespace rule_BIA_83_1_c

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_83_1_c x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "At the end of six months from the date of the bankruptcy the trustee decides not to carry out the contract" = true ∧
    x.candidate "If, at the end of six months from the date of the bankruptcy, the trustee decides not to carry out the contract, the work reverts to the author without expense and the contract terminates." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_83_1_c, and_assoc]

end rule_BIA_83_1_c

namespace rule_BIA_83_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_83_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "trustee" = true ∧
    x.premise "The work was published and put on the market at the time of the bankruptcy" = true ∧
    x.invoked "If the work was published and on the market at the time of the bankruptcy, the trustee may sell or authorize sale or reproduction of copies, or perform or authorize performance of the work, subject to paragraphs (a) to (c)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_83_2, and_assoc]

end rule_BIA_83_2

namespace rule_BIA_83_2_a

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_83_2_a x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "trustee" = true ∧
    x.premise "The trustee exercises the 83(2) right" = true ∧
    x.performed "The author or heirs must be paid the royalties or share of profits the bankrupt would have had to pay." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_83_2_a, and_assoc]

end rule_BIA_83_2_a

namespace rule_BIA_83_2_b

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_83_2_b x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "trustee" = true ∧
    x.premise "No written consent of the author or heirs" = true ∧
    x.premise "The terms do not guarantee payment at a rate not less than the bankrupt's rate" = true ∧
    x.performed "Without the written consent of the author or heirs, the trustee may not assign the copyright, transfer the interest or license it, except on terms guaranteeing royalties or profit share at a rate not less than the bankrupt was liable to pay." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_83_2_b, and_assoc]

end rule_BIA_83_2_b

namespace rule_BIA_83_2_c

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_83_2_c x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The work was published and put on the market at the time of the bankruptcy" = true ∧
    x.candidate "Any contract between the author or heirs and the bankrupt terminates and is void (in Quebec, null), except as to disposing under 83(2) of copies published and put on the market before the bankruptcy." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_83_2_c, and_assoc]

end rule_BIA_83_2_c

namespace rule_BIA_83_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_83_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "trustee" = true ∧
    x.premise "The copies are manufactured or marketable copies of the copyright work in the estate" = true ∧
    x.premise "Before their disposal under section 83" = true ∧
    x.performed "Before disposing of manufactured or marketable copies under section 83, the trustee must offer in writing to the author or heirs the right to buy them at a price and on terms the trustee considers fair and proper." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_83_3, and_assoc]

end rule_BIA_83_3

namespace rule_BIA_84

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_84 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The sale is made by the trustee" = true ∧
    x.candidate "Every sale of property by a trustee vests in the purchaser all the legal and equitable estate of the bankrupt in it." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_84, and_assoc]

end rule_BIA_84

namespace rule_BIA_84_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_84_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "court" = true ∧
    x.premise "Application by the trustee on notice to every party to the agreement" = true ∧
    x.premise "The assignee is specified by the court and agrees" = true ∧
    x.invoked "On a trustee's application, with notice to every party to an agreement, the court may assign the bankrupt's rights and obligations under it to a person the court specifies who agrees." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_84_1_1, and_assoc]

end rule_BIA_84_1_1

namespace rule_BIA_84_1_2_a

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_84_1_2_a x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "trustee" = true ∧
    x.premise "The bankrupt is an individual" = true ∧
    x.premise "The individual is not carrying on a business" = true ∧
    x.defeats "84.1(1)" = false ∧
    x.performed "For an individual bankrupt, no 84.1(1) application may be made unless the individual is carrying on a business." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_84_1_2_a, and_assoc]

end rule_BIA_84_1_2_a

namespace rule_BIA_84_1_2_b

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_84_1_2_b x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "court" = true ∧
    x.premise "The bankrupt is an individual" = true ∧
    x.premise "The rights and obligations do not relate to the business" = true ∧
    x.defeats "84.1(1)" = false ∧
    x.performed "For an individual bankrupt, only rights and obligations relating to the business may be assigned under 84.1(1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_84_1_2_b, and_assoc]

end rule_BIA_84_1_2_b

namespace rule_BIA_84_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_84_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Not assignable by nature, or arising under an agreement entered into on or after the date of the bankruptcy, an eligible financial contract or a collective agreement (any)" = true ∧
    x.defeats "84.1(1)" = false ∧
    x.candidate "The assignment power does not apply to rights and obligations not assignable by their nature, or arising under (a) an agreement made on or after the date of the bankruptcy, (b) an eligible financial contract, or (c) a collective agreement. Eligible financial contract and collective agreement (s. 2) are not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_84_1_3, and_assoc]

end rule_BIA_84_1_3

namespace rule_BIA_84_1_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_84_1_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "court" = true ∧
    x.premise "The court is deciding an 84.1(1) application" = true ∧
    x.performed "In deciding whether to assign, the court is to consider, among other things, (a) whether the assignee can perform the obligations and (b) whether assignment to that person is appropriate." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_84_1_4, and_assoc]

end rule_BIA_84_1_4

namespace rule_BIA_84_1_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_84_1_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "court" = true ∧
    x.premise "The court is not satisfied that the monetary defaults will be remedied by the day it fixes" = true ∧
    x.defeats "84.1(1)" = false ∧
    x.performed "The court may not order the assignment unless satisfied that all monetary defaults under the agreement, other than those arising only from the bankruptcy, insolvency or a non-monetary failure, will be remedied by the day the court fixes." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_84_1_5, and_assoc]

end rule_BIA_84_1_5

namespace rule_BIA_84_1_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_84_1_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "applicant" = true ∧
    x.premise "An 84.1(1) order was made" = true ∧
    x.performed "The applicant must send a copy of the order to every party to the agreement." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_84_1_6, and_assoc]

end rule_BIA_84_1_6

namespace rule_BIA_84_2_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_84_2_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any person" = true ∧
    x.premise "The counterparty is a bankrupt individual" = true ∧
    x.premise "The only reason is the bankruptcy or insolvency" = true ∧
    x.performed "No one may terminate or amend, or claim an accelerated payment or forfeiture of the term under, any agreement (including a security agreement) with a bankrupt individual only because of the individual's bankruptcy or insolvency." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_84_2_1, and_assoc]

end rule_BIA_84_2_1

namespace rule_BIA_84_2_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_84_2_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "lessor" = true ∧
    x.premise "The agreement is a lease" = true ∧
    x.premise "The only reason is the bankruptcy, insolvency or pre-bankruptcy unpaid rent" = true ∧
    x.performed "If the agreement is a lease, the lessor may not terminate, amend or accelerate it only because of the bankruptcy or insolvency or because rent for a period before the time of the bankruptcy is unpaid." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_84_2_2, and_assoc]

end rule_BIA_84_2_2

namespace rule_BIA_84_2_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_84_2_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "public utility" = true ∧
    x.premise "The customer is a bankrupt individual" = true ∧
    x.premise "The only reason is the bankruptcy, insolvency or unpaid pre-bankruptcy services" = true ∧
    x.performed "No public utility may discontinue service to a bankrupt individual only because of the bankruptcy or insolvency or unpaid pre-bankruptcy services or material. Public utility (s. 2) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_84_2_3, and_assoc]

end rule_BIA_84_2_3

namespace rule_BIA_84_2_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_84_2_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The consideration is provided after the time of the bankruptcy, or the question is a further advance (either)" = true ∧
    x.candidate "Section 84.2 does not (a) stop anyone requiring cash payment for goods, services, leased property or other value provided after the time of the bankruptcy, or (b) require further advances of money or credit." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_84_2_4, and_assoc]

end rule_BIA_84_2_4

namespace rule_BIA_84_2_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_84_2_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The provision in substance is contrary to section 84.2" = true ∧
    x.performed "Any agreement provision that in substance provides for or permits anything contrary to section 84.2 is of no force or effect." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_84_2_5, and_assoc]

end rule_BIA_84_2_5

namespace rule_BIA_84_2_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_84_2_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "court" = true ∧
    x.premise "Application by a party to the agreement or a public utility" = true ∧
    x.premise "The section would likely cause the applicant significant financial hardship" = true ∧
    x.defeats "84.2(1)" = false ∧
    x.defeats "84.2(2)" = false ∧
    x.defeats "84.2(3)" = false ∧
    x.defeats "84.2(5)" = false ∧
    x.invoked "On application by a party to an agreement or a public utility, the court may declare that section 84.2 does not apply, or applies only to a stated extent, if the applicant shows it would likely cause the applicant significant financial hardship." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_84_2_6, and_assoc]

end rule_BIA_84_2_6

namespace rule_BIA_84_2_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_84_2_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "An eligible financial contract, or a CPA member ceasing to act as clearing agent or group clearer (either)" = true ∧
    x.defeats "84.2(1)" = false ∧
    x.candidate "84.2(1) does not apply (a) to an eligible financial contract, or (b) to stop a Canadian Payments Association member ceasing to act as clearing agent or group clearer for an insolvent person under the Canadian Payments Act and the Association's by-laws and rules. That Act is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_84_2_7, and_assoc]

end rule_BIA_84_2_7

namespace rule_BIA_84_2_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_84_2_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "counterparty" = true ∧
    x.premise "The eligible financial contract was entered into before the time of the bankruptcy and terminated on or after it" = true ∧
    x.premise "The action accords with the contract's provisions" = true ∧
    x.invoked "Despite section 69.3, for an eligible financial contract made before the time of the bankruptcy and terminated on or after it, the following are permitted, but only under the contract: (a) netting, set-off or compensation of obligations between the bankrupt and the other parties, and (b) any dealing with financial collateral, including its sale, foreclosure or surrender and set-off or application of its proceeds. Financial collateral (s. 2) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_84_2_8, and_assoc]

end rule_BIA_84_2_8

namespace rule_BIA_84_2_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_84_2_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Net termination values under the contract are owed by the individual bankrupt to the other party" = true ∧
    x.candidate "If net termination values under an 84.2(8) contract are owed by the bankrupt to another party, that party is deemed, for 69(1)(a) and 69.1(1)(a), a creditor with a claim provable in bankruptcy for them. Net termination value and claim provable in bankruptcy (s. 2) are not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_84_2_9, and_assoc]

end rule_BIA_84_2_9

namespace rule_BIA_85_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_85_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The partnership is a limited partnership" = true ∧
    x.candidate "The Act applies to limited partnerships as if they were ordinary partnerships, and when all the general partners become bankrupt the limited partnership's property vests in the trustee." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_85_1, and_assoc]

end rule_BIA_85_1

namespace rule_BIA_85_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_85_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "court" = true ∧
    x.premise "A member of a partnership has become bankrupt" = true ∧
    x.invoked "If a member of a partnership becomes bankrupt, the court may authorize the trustee to bring an action in the names of the trustee and the bankrupt's partner, and any release of the debt by the partner is void (in Quebec, null)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_85_2, and_assoc]

end rule_BIA_85_2

namespace rule_BIA_85_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_85_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "trustee" = true ∧
    x.premise "An application under 85(2) is made" = true ∧
    x.premise "For a proceeds order: the bankrupt's partner applies" = true ∧
    x.performed "Notice of the application under 85(2) must be given to the bankrupt's partner, who may show cause; on the partner's application the court may, if it thinks fit, direct that the partner receive a proper share of the proceeds of the action, and a partner who claims no benefit is to be indemnified against costs in respect of the action as the court directs." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_85_3, and_assoc]

end rule_BIA_85_3

namespace rule_BIA_86_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_86_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The claim is a provable claim of Her Majesty in right of Canada or a province, or of a workers' compensation body" = true ∧
    x.premise "In relation to a bankruptcy or proposal" = true ∧
    x.candidate "In a bankruptcy or proposal, all provable claims, including secured claims, of Her Majesty in right of Canada or a province or of a workers' compensation body rank as unsecured claims. Provable claim (s. 2) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_86_1, and_assoc]

end rule_BIA_86_1

namespace rule_BIA_86_1_WCB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_86_1_WCB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A body under an Act respecting workers' compensation" = true ∧
    x.candidate "In sections 86 and 87, a workers' compensation body is any body under an Act respecting workers' compensation." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_86_1_WCB, and_assoc]

end rule_BIA_86_1_WCB

namespace rule_BIA_86_2_a

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_86_2_a x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The security or charge is of a kind persons other than Her Majesty or a workers' compensation body can obtain, under any law or under legislation not mainly aimed at securing Crown claims" = true ∧
    x.defeats "86(1)" = false ∧
    x.candidate "86(1) does not apply to claims secured by a security or charge of a kind others can also obtain, under any law, or under federal or provincial legislation whose sole or principal purpose is not to secure Crown or workers' compensation claims." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_86_2_a, and_assoc]

end rule_BIA_86_2_a

namespace rule_BIA_86_2_b

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_86_2_b x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The claim is secured by a security referred to in 87(1)" = true ∧
    x.premise "The security is registered in accordance with 87(1)" = true ∧
    x.defeats "86(1)" = false ∧
    x.defeats "87(2)(a)" = false ∧
    x.defeats "87(2)(b)" = false ∧
    x.candidate "86(1) does not apply, to the extent 87(2) provides, to claims secured by a statutory Crown security under 87(1) that is registered as that subsection requires." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_86_2_b, and_assoc]

end rule_BIA_86_2_b

namespace rule_BIA_86_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_86_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The provision falls within: (a) ITA 224(1.2) or (1.3); (b) a CPP or EI Act provision referring to ITA 224(1.2) that provides for collecting a CPP contribution, an EI employee's or employer's premium, or an EI Part VII.1 premium, and any related interest, penalties or other amounts; or (c) a qualifying provincial provision" = true ∧
    x.premise "Under paragraph (c), the provincial provision has a similar purpose to ITA 224(1.2) or refers to it" = true ∧
    x.premise "Under paragraph (c), applies only to the extent that the provincial provision provides for the collection of a sum, and of any related interest, penalties or other amounts" = true ∧
    x.premise "Under paragraph (c), the sum either (i) has been withheld or deducted by a person from a payment to another person and is in respect of a tax similar in nature to the income tax imposed on individuals under the Income Tax Act, or (ii) is of the same nature as a contribution under the Canada Pension Plan if the province is a province providing a comprehensive pension plan as defined in subsection 3(1) of the Canada Pension Plan and the provincial legislation establishes a provincial pension plan as defined in that subsection" = true ∧
    x.defeats "ITA 224(1.2) and (1.3), and the CPP, EI Act and provincial provisions in 86(3)(b) and (c)" = false ∧
    x.candidate "Subsection 86(1) does not affect the operation of (a) ITA 224(1.2) and (1.3), (b) any CPP or EI Act provision that refers to ITA 224(1.2) and provides for the collection of a contribution (as defined in the CPP), an employee's premium or employer's premium (as defined in the EI Act), or a premium under Part VII.1 of the EI Act, and of any related interest, penalties or other amounts, or (c) any provision of provincial legislation that has a similar purpose to ITA 224(1.2) or refers to it, to the extent that it provides for the collection of a sum, and of any related interest, penalties or other amounts, where the sum either (i) has been withheld or deducted by a person from a payment to another person in respect of a tax similar in nature to the income tax imposed on individuals under the Income Tax Act, or (ii) is of the same nature as a CPP contribution where the province provides a comprehensive pension plan as defined in CPP 3(1) and the provincial legislation establishes a provincial pension plan as defined in CPP 3(1); and for the purpose of paragraph (c), despite any Act of Canada or of a province or any other law, the provincial provision is deemed to have the same effect and scope against any creditor, however secured, as ITA 224(1.2) in respect of a subparagraph (c)(i) sum, or as CPP 23(2) in respect of a subparagraph (c)(ii) sum, and in respect of any related interest, penalties or other amounts. ITA 224(1.2) and (1.3), the CPP (including ss. 3(1) and 23(2)) and EI Act provisions, the referenced provincial legislation, and external laws overridden by the deeming are outside the Act and not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_86_3, and_assoc]

end rule_BIA_86_3

namespace rule_BIA_87_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_87_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The security is provided for in legislation for the sole or principal purpose of securing a Crown or workers' compensation claim" = true ∧
    x.premise "Registered under a prescribed system of registration before the date of the initial bankruptcy event" = true ∧
    x.candidate "A security created by federal or provincial legislation for the sole or principal purpose of securing a claim of Her Majesty or a workers' compensation body is valid in a bankruptcy or proposal only if registered under a prescribed system before the date of the initial bankruptcy event. The date of the initial bankruptcy event (s. 2) is not encoded. What is prescribed (General Rules) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_87_1, and_assoc]

end rule_BIA_87_1

namespace rule_BIA_87_2_a

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_87_2_a x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The security is one referred to in 87(1), registered under it" = true ∧
    x.candidate "In a bankruptcy or proposal, a registered 87(1) security is subordinate to securities for which every step to make them effective against other creditors was taken before its registration." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_87_2_a, and_assoc]

end rule_BIA_87_2_a

namespace rule_BIA_87_2_b

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_87_2_b x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The security is one referred to in 87(1), registered under it" = true ∧
    x.candidate "In a bankruptcy or proposal, a registered 87(1) security is valid only for amounts owing to Her Majesty or a workers' compensation body at the time of registration, plus interest accruing after." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_87_2_b, and_assoc]

end rule_BIA_87_2_b

namespace rule_BIA_88

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_88 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "court" = true ∧
    x.premise "The order would have the effect of subordinating financial collateral" = true ∧
    x.performed "In a bankruptcy or proposal, no order may be made under the Act that would subordinate financial collateral. Financial collateral (s. 2) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_88, and_assoc]

end rule_BIA_88

namespace rule_BIA_95_1_a

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaPropertyExemptions.rule_BIA_95_1_a.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_95_1_a x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Made, incurred, taken or suffered by an insolvent person" = true ∧
    x.premise "In favour of a creditor dealing at arm's length, or a person in trust for that creditor" = true ∧
    x.premise "With a view to giving that creditor a preference over another creditor" = true ∧
    x.premise "In the period from three months before the date of the initial bankruptcy event to the date of the bankruptcy" = true ∧
    x.candidate "A transfer of property, provision of services, charge, payment, obligation or judicial proceeding by an insolvent person in favour of an arm's length creditor (or a person in trust for it), with a view to giving that creditor a preference over another, is void as against the trustee (in Quebec, may not be set up against it) if made in the period from three months before the date of the initial bankruptcy event to the date of the bankruptcy. Insolvent person (s. 2) is not encoded. Arm's length (s. 4) is not encoded. The date of the initial bankruptcy event (s. 2) is not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_95_1_a, and_assoc]

end rule_BIA_95_1_a

namespace rule_BIA_95_1_b

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaPropertyExemptions.rule_BIA_95_1_b.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_95_1_b x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Made, incurred, taken or suffered by an insolvent person" = true ∧
    x.premise "In favour of a creditor not dealing at arm's length, or a person in trust for that creditor" = true ∧
    x.premise "Has the effect of giving that creditor a preference over another creditor" = true ∧
    x.premise "In the period from 12 months before the date of the initial bankruptcy event to the date of the bankruptcy" = true ∧
    x.candidate "The same, in favour of a creditor not dealing at arm's length, that has the effect of giving that creditor a preference (no intent needed), is void as against the trustee if made in the period from 12 months before the date of the initial bankruptcy event to the date of the bankruptcy. Arm's length (s. 4) is not encoded. The date of the initial bankruptcy event (s. 2) is not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_95_1_b, and_assoc]

end rule_BIA_95_1_b

namespace rule_BIA_95_2

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaPropertyExemptions.rule_BIA_95_2.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_95_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The act is a transfer, charge, payment, obligation or judicial proceeding referred to in paragraph 95(1)(a)" = true ∧
    x.premise "It has the effect of giving the creditor a preference" = true ∧
    x.premise "No evidence to the contrary (pressure evidence is inadmissible)" = true ∧
    x.candidate "If a transfer, charge, payment, obligation or judicial proceeding referred to in paragraph 95(1)(a) (s. 95(2) omits provision of services) has the effect of giving the creditor a preference, it is presumed, absent evidence to the contrary, to have been made, incurred, taken or suffered with a view to the preference, even if under pressure, and evidence of pressure is not admissible to support it." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_95_2, and_assoc]

end rule_BIA_95_2

namespace rule_BIA_95_2_1

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaPropertyExemptions.rule_BIA_95_2_1.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_95_2_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A margin deposit by a clearing member with a clearing house, or a financial collateral transfer, charge or payment under an eligible financial contract (either)" = true ∧
    x.defeats "95(2)" = false ∧
    x.candidate "95(2) does not apply, and the parties are deemed to deal at arm's length, for (a) a margin deposit by a clearing member with a clearing house, or (b) a transfer, charge or payment in connection with financial collateral under an eligible financial contract." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_95_2_1, and_assoc]

end rule_BIA_95_2_1

namespace rule_BIA_95_3_CH

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaPropertyExemptions.rule_BIA_95_3_CH.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_95_3_CH x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Acts as intermediary for clearing members in securities transactions" = true ∧
    x.candidate "In section 95, a clearing house is a body that acts as intermediary for its clearing members in effecting securities transactions." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_95_3_CH, and_assoc]

end rule_BIA_95_3_CH

namespace rule_BIA_95_3_CM

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaPropertyExemptions.rule_BIA_95_3_CM.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_95_3_CM x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "In the business of effecting securities transactions" = true ∧
    x.premise "Uses a clearing house as intermediary" = true ∧
    x.candidate "A clearing member is a person in the business of effecting securities transactions who uses a clearing house as intermediary." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_95_3_CM, and_assoc]

end rule_BIA_95_3_CM

namespace rule_BIA_95_3_CREDITOR

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaPropertyExemptions.rule_BIA_95_3_CREDITOR.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_95_3_CREDITOR x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Includes a surety or guarantor for the debt (inclusive definition)" = true ∧
    x.candidate "In section 95, creditor includes a surety or guarantor for the debt due to the creditor." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_95_3_CREDITOR, and_assoc]

end rule_BIA_95_3_CREDITOR

namespace rule_BIA_95_3_MD

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaPropertyExemptions.rule_BIA_95_3_MD.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_95_3_MD x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Payment, deposit or transfer to a clearing house under its rules" = true ∧
    x.premise "To assure the performance of, or fulfil, a clearing member's obligations in securities transactions" = true ∧
    x.candidate "A margin deposit is a payment, deposit or transfer to a clearing house under its rules to assure or fulfil a clearing member's obligations in securities transactions, including futures, options or other derivatives." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_95_3_MD, and_assoc]

end rule_BIA_95_3_MD

namespace rule_BIA_96_1

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaPropertyExemptions.rule_BIA_96_1.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_96_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "court" = true ∧
    x.premise "Application by the trustee" = true ∧
    x.premise "The transaction is a transfer at undervalue" = true ∧
    x.premise "Paragraph (a) or (b) is met" = true ∧
    x.invoked "On the trustee's application, the court may declare a transfer at undervalue void as against the trustee (in Quebec, not opposable), or order a party to it or any person privy to it, or all of them, to pay the estate the difference between the value of the consideration received by the debtor and the value of the consideration given by the debtor, if paragraph (a) or (b) is met. The payment measure is typed as given minus received, with no floor: the rule applies only to a transfer at undervalue, where the consideration given exceeds the consideration received, so the difference is positive and the text carries no floor words; the text names the two values in the other order. Transfer at undervalue (s. 2) is not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_96_1, and_assoc]

end rule_BIA_96_1

namespace rule_BIA_96_1_a

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaPropertyExemptions.rule_BIA_96_1_a.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_96_1_a x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The party was dealing at arm's length with the debtor" = true ∧
    x.premise "(i) Transfer within one year before the date of the initial bankruptcy event to the date of the bankruptcy" = true ∧
    x.premise "(ii) Debtor insolvent at the time or rendered insolvent by it" = true ∧
    x.premise "(iii) Debtor intended to defraud, defeat or delay a creditor" = true ∧
    x.candidate "Arm's length branch: the party dealt at arm's length with the debtor and (i) the transfer occurred in the period from one year before the date of the initial bankruptcy event to the date of the bankruptcy, (ii) the debtor was insolvent at the time or rendered insolvent by it, and (iii) the debtor intended to defraud, defeat or delay a creditor (all three). Arm's length (s. 4) is not encoded. The date of the initial bankruptcy event (s. 2) is not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_96_1_a, and_assoc]

end rule_BIA_96_1_a

namespace rule_BIA_96_1_b

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaPropertyExemptions.rule_BIA_96_1_b.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_96_1_b x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The party was not dealing at arm's length with the debtor" = true ∧
    x.premise "(i) Transfer within the one-year period; or (ii) within the earlier four years of the five-year period and (A) insolvency or (B) intent to defraud, defeat or delay a creditor" = true ∧
    x.candidate "Non-arm's length branch: the party did not deal at arm's length with the debtor and either (i) the transfer occurred in the one-year period, or (ii) it occurred in the period from five years before the date of the initial bankruptcy event to the day before the one-year period begins and (A) the debtor was insolvent or rendered insolvent by it, or (B) the debtor intended to defraud, defeat or delay a creditor. Arm's length (s. 4) is not encoded. The date of the initial bankruptcy event (s. 2) is not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_96_1_b, and_assoc]

end rule_BIA_96_1_b

namespace rule_BIA_96_2

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaPropertyExemptions.rule_BIA_96_2.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_96_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "trustee" = true ∧
    x.premise "The trustee applies under section 96" = true ∧
    x.performed "In the application the trustee must state, in the trustee's opinion, the fair market value of the property or services and the value of the actual consideration given or received by the debtor; absent evidence to the contrary, the values the trustee states are the values on which the court's findings rest." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_96_2, and_assoc]

end rule_BIA_96_2

namespace rule_BIA_96_3

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaPropertyExemptions.rule_BIA_96_3.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_96_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Not dealing at arm's length with a party to the transfer" = true ∧
    x.premise "By reason of the transfer, receives a benefit or causes a benefit to be received by another, directly or indirectly" = true ∧
    x.candidate "In section 96, a person who is privy is a person not dealing at arm's length with a party to a transfer who, by reason of the transfer, directly or indirectly receives a benefit or causes a benefit to be received by another person. Arm's length (s. 4) is not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_96_3, and_assoc]

end rule_BIA_96_3

namespace rule_BIA_97_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_97_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Between the date of the initial bankruptcy event and the date of the bankruptcy" = true ∧
    x.premise "Valid only if within (a) to (d) and made in good faith" = true ∧
    x.defeats "70(1)" = false ∧
    x.defeats "95(1)(a)" = false ∧
    x.defeats "95(1)(b)" = false ∧
    x.defeats "96(1)" = false ∧
    x.candidate "No payment, contract, dealing or transaction to, by or with a bankrupt between the date of the initial bankruptcy event and the date of the bankruptcy is valid, except (a) a payment by the bankrupt to a creditor, (b) a payment or delivery to the bankrupt, (c) a transfer by the bankrupt for adequate valuable consideration, and (d) a contract, dealing or transaction (including giving security) by or with the bankrupt for adequate valuable consideration, which are valid if made in good faith, subject to the Act's rules on executions and other process and on preferences and transfers at undervalue. The date of the initial bankruptcy event (s. 2) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_97_1, and_assoc]

end rule_BIA_97_1

namespace rule_BIA_97_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_97_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "For 97(1)(c): fair and reasonable money value relative to the property transferred" = true ∧
    x.premise "For 97(1)(d): fair and reasonable money value relative to the known or reasonably anticipated benefits" = true ∧
    x.candidate "Adequate valuable consideration means, in 97(1)(c), consideration of fair and reasonable money value relative to the property transferred and, in 97(1)(d), relative to the known or reasonably anticipated benefits of the contract, dealing or transaction." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_97_2, and_assoc]

end rule_BIA_97_2

namespace rule_BIA_97_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_97_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The claim is against the estate, or the action is by the trustee to recover a debt due to the bankrupt" = true ∧
    x.defeats "95(1)(a)" = false ∧
    x.defeats "95(1)(b)" = false ∧
    x.candidate "The law of set-off or compensation applies to all claims against the estate and all trustee actions to recover debts due to the bankrupt, as if the bankrupt were the party, except so far as the Act's rules on frauds or fraudulent preferences affect the set-off." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_97_3, and_assoc]

end rule_BIA_97_3

namespace rule_BIA_98_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_98_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The transaction is void or voidable and set aside" = true ∧
    x.premise "The person sold, disposed of, realized or collected the property" = true ∧
    x.candidate "If a person acquired the bankrupt's property under a transaction that is void or voidable and set aside (in Quebec, null or annullable and set aside) and has sold, disposed of, realized or collected it, the money or other proceeds, further disposed of or not, are deemed the property of the trustee." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_98_1, and_assoc]

end rule_BIA_98_1

namespace rule_BIA_98_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_98_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "trustee" = true ∧
    x.premise "The property falls under 98(1)" = true ∧
    x.invoked "The trustee may recover the property, its value, or the money or proceeds from the person who acquired it from the bankrupt or any other person to whom the proceeds were passed, as fully as if it had not been sold, disposed of, realized or collected." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_98_2, and_assoc]

end rule_BIA_98_2

namespace rule_BIA_98_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_98_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "good faith purchaser" = true ∧
    x.premise "The person paid or gave adequate valuable consideration in good faith" = true ∧
    x.defeats "98(2)" = false ∧
    x.candidate "Despite 98(1), a person to whom the property was sold who paid adequate valuable consideration in good faith is not subject to section 98; the trustee's recourse is solely against the person who dealt with the bankrupt, for the consideration paid or its value." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_98_3, and_assoc]

end rule_BIA_98_3

namespace rule_BIA_98_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_98_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The consideration remains unsatisfied" = true ∧
    x.candidate "Where the consideration on any sale or resale of the property remains unsatisfied, the trustee is subrogated to the vendor's rights to compel payment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_98_4, and_assoc]

end rule_BIA_98_4

namespace rule_BIA_98_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_98_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The assignor was engaged in a trade or business" = true ∧
    x.premise "The assignment covers existing or future book debts, or a class or part of them" = true ∧
    x.premise "The assignor later became bankrupt" = true ∧
    x.premise "The book debts were unpaid at the date of the bankruptcy" = true ∧
    x.candidate "If a person in trade or business assigns existing or future book debts (or a class or part of them) and later becomes bankrupt, the assignment is void as against the trustee (in Quebec, not opposable) for book debts unpaid at the date of the bankruptcy." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_98_1_1, and_assoc]

end rule_BIA_98_1_1

namespace rule_BIA_98_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_98_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Registered under a provincial book debts registration statute" = true ∧
    x.premise "Valid under the laws of the province" = true ∧
    x.defeats "98.1(1)" = false ∧
    x.candidate "98.1(1) does not apply to an assignment registered under a provincial statute for registering assignments of book debts, if valid under provincial law." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_98_1_2, and_assoc]

end rule_BIA_98_1_2

namespace rule_BIA_98_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_98_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Book debts from specified debtors, debts under specified contracts, or book debts in a good faith business transfer for adequate valuable consideration (any)" = true ∧
    x.defeats "98.1(1)" = false ∧
    x.candidate "98.1(1) does not avoid an assignment of book debts due at the assignment from specified debtors, of debts growing due under specified contracts, or of book debts included in a good faith transfer of a business for adequate valuable consideration." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_98_1_3, and_assoc]

end rule_BIA_98_1_3

namespace rule_BIA_98_1_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_98_1_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Inclusive definition" = true ∧
    x.candidate "In section 98.1, assignment includes assignment by way of security, hypothec and other charges on book debts." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_98_1_4, and_assoc]

end rule_BIA_98_1_4

namespace rule_BIA_99_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_99_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The property was acquired by the bankrupt after the bankruptcy" = true ∧
    x.premise "The other person dealt in good faith and for value" = true ∧
    x.premise "Completed before any intervention by the trustee" = true ∧
    x.candidate "Transactions by a bankrupt with a person dealing in good faith and for value, concerning property the bankrupt acquired after the bankruptcy, are valid against the trustee if completed before the trustee intervenes, and the trustee's vested interest passes as needed to give them effect." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_99_1, and_assoc]

end rule_BIA_99_1

namespace rule_BIA_99_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_99_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The banker received or paid out money, a security or a negotiable instrument from, to or at the direction of the bankrupt" = true ∧
    x.candidate "For section 99, a banker's receipt of money, securities or negotiable instruments from or at the direction of a bankrupt, and any payment or delivery by the banker to or at the bankrupt's direction, is deemed a transaction with the banker dealing for value." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_99_2, and_assoc]

end rule_BIA_99_2

namespace rule_BIA_101_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_101_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "court" = true ∧
    x.premise "The corporation is bankrupt" = true ∧
    x.premise "A dividend (not a stock dividend), a redemption or purchase for cancellation, or termination, severance, incentive or other benefits to a director, officer or manager" = true ∧
    x.premise "In the period from one year before the date of the initial bankruptcy event to the date of the bankruptcy, both included" = true ∧
    x.premise "Application by the trustee" = true ∧
    x.invoked "If a bankrupt corporation paid a dividend (other than a stock dividend), redeemed or purchased its shares for cancellation, or paid termination pay, severance pay, incentive or other benefits to a director, officer or manager, in the period from one year before the date of the initial bankruptcy event to the date of the bankruptcy (both included), the court may, on the trustee's application, inquire whether it occurred when the corporation was insolvent or rendered it insolvent. The date of the initial bankruptcy event (s. 2) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_101_1, and_assoc]

end rule_BIA_101_1

namespace rule_BIA_101_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_101_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "court" = true ∧
    x.premise "A corporation that is bankrupt paid a non-stock dividend, or redeemed or purchased shares for cancellation, during the period beginning on the day that is one year before the date of the initial bankruptcy event and ending on the date of the bankruptcy, both dates included" = true ∧
    x.premise "Bilingual timing divergence in subsection 101(1): English begins one year before the date of the initial bankruptcy event; French begins on the first day of the year preceding the opening of bankruptcy. The English subsection 101(2) requires a transaction referred to in subsection (1); the French subsection does not state that opening condition" = true ∧
    x.premise "(a) Insolvent at the time, or rendered insolvent" = true ∧
    x.premise "(b) The directors did not have reasonable grounds to believe that the transaction was occurring at a time when the corporation was not insolvent or the transaction would not render it insolvent" = true ∧
    x.invoked "If a transaction referred to in subsection 101(1) has occurred (bankrupt corporation paying a non-stock dividend or redeeming or purchasing shares for cancellation during the period beginning on the day that is one year before the date of the initial bankruptcy event and ending on the date of the bankruptcy, both dates included), the court may give judgment to the trustee against the directors, jointly and severally (solidarily), for the unrepaid dividend or redemption or purchase price with interest, if it finds (a) the transaction occurred when the corporation was insolvent or rendered it insolvent, and (b) the directors did not have reasonable grounds to believe that the transaction was occurring at a time when the corporation was not insolvent or the transaction would not render it insolvent. The judgment amount is an input (the unrepaid amount), not a computation. The English and French versions of subsection 101(1) describe different start dates for this period: one year before the date of the initial bankruptcy event in English, and the first day of the year preceding the opening of bankruptcy in French. The English subsection 101(2) expressly requires a transaction referred to in subsection (1); the French subsection does not state that opening condition." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_101_2, and_assoc]

end rule_BIA_101_2

namespace rule_BIA_101_2_01

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_101_2_01 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "court" = true ∧
    x.premise "A corporation that is bankrupt paid termination pay, severance pay, incentive benefits or other benefits to a director, an officer, or any person who manages or supervises the management of the business and affairs of the corporation, during the period beginning on the day that is one year before the date of the initial bankruptcy event and ending on the date of the bankruptcy, both dates included" = true ∧
    x.premise "Bilingual timing divergence in subsection 101(1): English begins one year before the date of the initial bankruptcy event; French begins on the first day of the year preceding the opening of bankruptcy. English subsection 101(2.01) requires a transaction referred to in subsection (1); the French subsection does not state that opening condition. French uses “manifestement supérieur à la juste valeur marchande” for English “conspicuously over the fair market value” in the overvaluation test" = true ∧
    x.premise "(a) Insolvent or rendered insolvent, conspicuously over the fair market value of the consideration received by the corporation, and made outside the ordinary course of business (all)" = true ∧
    x.premise "(b) The directors did not have reasonable grounds to believe that the payment (i) occurred at a time when the corporation was not insolvent or would not render the corporation insolvent, (ii) was not conspicuously over the fair market value of the consideration received by the corporation, and (iii) was made in the ordinary course of business" = true ∧
    x.invoked "If a transaction referred to in subsection 101(1) has occurred (bankrupt corporation paying termination, severance, incentive or other benefits to a director, an officer, or any person who manages or supervises the management of the business and affairs of the corporation, during the period beginning on the day that is one year before the date of the initial bankruptcy event and ending on the date of the bankruptcy, both dates included), the court may give judgment to the trustee against the directors, jointly and severally (solidarily), for the unrepaid termination, severance, incentive or other benefits with interest, if it finds (a) the payment occurred when insolvent or rendered the corporation insolvent, was conspicuously over the fair market value of the consideration received by the corporation, and was made outside the ordinary course of business, and (b) the directors did not have reasonable grounds to believe that the payment (i) occurred at a time when the corporation was not insolvent or would not render the corporation insolvent, (ii) was not conspicuously over the fair market value of the consideration received by the corporation, and (iii) was made in the ordinary course of business. The English and French versions of subsection 101(1) describe different start dates for this period: one year before the date of the initial bankruptcy event in English, and the first day of the year preceding the opening of bankruptcy in French. The English subsection 101(2.01) expressly requires a transaction referred to in subsection (1); the French subsection does not state that opening condition. The French uses “manifestement supérieur à la juste valeur marchande” for English “conspicuously over the fair market value” in the overvaluation test." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_101_2_01, and_assoc]

end rule_BIA_101_2_01

namespace rule_BIA_101_2_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_101_2_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "court" = true ∧
    x.premise "The court is determining 101(2)(b) or 101(2.01)(b)" = true ∧
    x.performed "In deciding 101(2)(b) or (2.01)(b), the court must consider whether the directors acted as prudent and diligent persons would have, and whether they relied in good faith on (a) financial statements represented by officers or the auditor, or auditor's reports, or (b) a report by a lawyer, notary, accountant, engineer, appraiser or other professional." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_101_2_1, and_assoc]

end rule_BIA_101_2_1

namespace rule_BIA_101_2_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_101_2_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "court" = true ∧
    x.premise "The court made the finding in 101(2)(a)" = true ∧
    x.premise "The shareholder is related to one or more directors or to the corporation, or is a director not liable under 101(2)(b) or 101(3)" = true ∧
    x.invoked "Where the court finds the 101(2)(a) insolvency, it may give judgment against a shareholder who is related to a director or the corporation, or who is a director not liable under 101(2)(b) or 101(3), for the dividend or redemption or purchase price received and not repaid, with interest. Related persons (s. 4) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_101_2_2, and_assoc]

end rule_BIA_101_2_2

namespace rule_BIA_101_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_101_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "director" = true ∧
    x.premise "The director protested under the governing corporate law and was exonerated by it" = true ∧
    x.defeats "101(2)" = false ∧
    x.candidate "A 101(2) judgment may not be entered against or bind a director who, under the law governing the corporation, protested against the dividend, redemption or purchase and so exonerated themselves." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_101_3, and_assoc]

end rule_BIA_101_3

namespace rule_BIA_101_3_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_101_3_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "director" = true ∧
    x.premise "The director protested under the governing corporate law and was exonerated by it" = true ∧
    x.defeats "101(2.01)" = false ∧
    x.candidate "A 101(2.01) judgment may not be entered against or bind a director who protested the compensation payment under the governing law and was exonerated by it." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_101_3_1, and_assoc]

end rule_BIA_101_3_1

namespace rule_BIA_101_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_101_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The right arises under the law governing the corporation" = true ∧
    x.defeats "the directors' recovery rights under corporate law" = false ∧
    x.candidate "Section 101 does not affect any right of the directors, under the governing corporate law, to recover from a shareholder a dividend or redemption or purchase price paid while insolvent or that rendered the corporation insolvent. A saving." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_101_4, and_assoc]

end rule_BIA_101_4

namespace rule_BIA_101_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_101_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The proceeding is under 101(2)" = true ∧
    x.candidate "For 101(2), the directors bear the onus of proving (a) the corporation was not insolvent at the time the transaction occurred and the transaction did not render it insolvent, or (b) they had reasonable grounds to believe that the transaction was occurring when the corporation was not insolvent or that it would not render the corporation insolvent." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_101_5, and_assoc]

end rule_BIA_101_5

namespace rule_BIA_101_5_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_101_5_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The proceeding is under 101(2.01)" = true ∧
    x.candidate "For 101(2.01), a director bears the onus of proving any of the facts in paragraphs (a) and (b) (not insolvent, not conspicuously over fair market value, or in the ordinary course; or reasonable grounds to believe so)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_101_5_1, and_assoc]

end rule_BIA_101_5_1

namespace rule_BIA_101_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_101_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The proceeding is under 101(2.2)" = true ∧
    x.candidate "For 101(2.2), the shareholder bears the onus of proving the corporation was not insolvent when the transaction occurred and was not rendered insolvent by it." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_101_6, and_assoc]

end rule_BIA_101_6

namespace rule_BIA_101_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_101_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The proposal is made under Division I of Part III" = true ∧
    x.premise "The proposal does not provide otherwise" = true ∧
    x.defeats "sections 95 to 101" = false ∧
    x.candidate "Sections 95 to 101 apply, with the necessary modifications, to a Division I proposal unless the proposal provides otherwise." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_101_1_1, and_assoc]

end rule_BIA_101_1_1

namespace rule_BIA_101_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_101_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Applying sections 95 to 101 to a proposal under 101.1(1)" = true ∧
    x.candidate "For 101.1(1), in sections 95 to 101 (a) date of the bankruptcy reads as the day a notice of intention is filed or, if none, the day the proposal is filed, and (b) bankrupt, insolvent person or debtor reads as the debtor in respect of whom the proposal is filed." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_101_1_2, and_assoc]

end rule_BIA_101_1_2

namespace rule_BIA_101_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaPropertyExemptions.rule_BIA_101_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The proposal is annulled under 63(1) or as a result of a bankruptcy order or assignment" = true ∧
    x.candidate "If the proposal is annulled by the court under 63(1), or because of a bankruptcy order or assignment, sections 95 to 101 apply as though the debtor became bankrupt on the date of the initial bankruptcy event. The date of the initial bankruptcy event (s. 2) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaPropertyExemptions.rule_BIA_101_1_3, and_assoc]

end rule_BIA_101_1_3

end CaLaw.Semantics.NextOtherBiaPropertyExemptions
