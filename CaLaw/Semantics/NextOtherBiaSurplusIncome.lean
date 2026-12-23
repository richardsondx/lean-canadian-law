import CaLaw.Rules.BiaSurplusIncome
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherBiaSurplusIncome
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_BIA_2_DOB

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaSurplusIncome.rule_BIA_2_DOB.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaSurplusIncome.rule_BIA_2_DOB x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Three alternative events: a bankruptcy order granted against the person, an assignment filed in respect of the person, or the event that causes an assignment to be deemed" = true ∧
    x.candidate "The date of the bankruptcy, in respect of a person, is the date of the granting of a bankruptcy order against the person, the filing of an assignment in respect of the person, or the event that causes an assignment by the person to be deemed." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaSurplusIncome.rule_BIA_2_DOB, and_assoc]

end rule_BIA_2_DOB

namespace rule_BIA_68_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Superintendent" = true ∧
    x.premise "Established by directive" = true ∧
    x.premise "In respect of the provinces, or one or more bankruptcy districts or parts of bankruptcy districts" = true ∧
    x.performed "The Superintendent must, by directive, establish the standards for determining the surplus income of an individual bankrupt and the amount a bankrupt who has surplus income is required to pay to the estate. The standards themselves are not in the Act and are not encoded; the surplus income formula carries the amount necessary for a reasonable standard of living, determined having regard to them, as the input standardAmount." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_1, and_assoc]

end rule_BIA_68_1

namespace rule_BIA_68_2_SI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_2_SI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The bankrupt is an individual" = true ∧
    x.premise "Having regard to the applicable standards established under subsection 68(1)" = true ∧
    x.candidate "Surplus income is the portion of a bankrupt individual's total income that exceeds the amount necessary to enable the bankrupt to maintain a reasonable standard of living, that amount being determined having regard to the applicable standards: total income less the necessary amount (the input standardAmount), and nothing where total income does not exceed it. The standards are set by the Superintendent's directive under subsection 68(1), outside the Act, and is not encoded. The Act also fixes no period over which the comparison is made (total income itself runs from the date of the bankruptcy to discharge); the period is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_2_SI, and_assoc]

end rule_BIA_68_2_SI

namespace rule_BIA_68_2_TI

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_2_TI.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_2_TI x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Earned or received between the date of the bankruptcy and the date of the bankrupt's discharge" = true ∧
    x.premise "Includes damages for wrongful dismissal, a pay equity settlement, and amounts under federal or provincial workers' compensation legislation" = true ∧
    x.premise "Excludes amounts received in the same period as a gift, a legacy, an inheritance or any other windfall" = true ∧
    x.candidate "Total income includes, despite paragraphs 67(1)(b) and (b.3), a bankrupt's revenues of whatever nature or source earned or received between the date of the bankruptcy and the date of discharge, including damages for wrongful dismissal, a pay equity settlement, and amounts under workers' compensation legislation; it does not include gifts, legacies, inheritances or other windfalls received in that period." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_2_TI, and_assoc]

end rule_BIA_68_2_TI

namespace rule_BIA_68_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "EN: having regard to the applicable standards (FR: conformément aux normes applicables) and to the personal and family situation of the bankrupt" = true ∧
    x.premise "Again whenever (FR: notamment lorsqu'il) the trustee becomes aware of a material change in the bankrupt's financial situation" = true ∧
    x.premise "Again whenever (FR: notamment lorsqu'il) the trustee is required to prepare a report referred to in subsection 170(1)" = true ∧
    x.performed "The trustee must determine whether the bankrupt has surplus income, having regard to the applicable standards and the bankrupt's personal and family situation, and must make the determination again whenever the trustee becomes aware of a material change in the bankrupt's financial situation and whenever the trustee must prepare a report under subsection 170(1). Bilingual note (s. 68(3)): EN directs the trustee to act having regard to the applicable standards and lists two re-determination triggers (whenever); FR directs the trustee to act conformément aux normes applicables (in accordance with the applicable standards) and introduces the triggers illustratively (notamment)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_3, and_assoc]

end rule_BIA_68_3

namespace rule_BIA_68_4_a_i

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_4_a_i x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The trustee is required to determine whether the bankrupt has surplus income" = true ∧
    x.premise "The trustee determines that there is surplus income" = true ∧
    x.premise "EN: having regard to the applicable standards; FR: conformément aux normes applicables (in accordance with the applicable standards)" = true ∧
    x.performed "If the trustee determines that there is surplus income, the trustee must fix, having regard to the applicable standards, the amount the bankrupt is required to pay to the estate. How the amount is computed from surplus income is set by the directive, not the Act, and is not encoded. Bilingual note (s. 68(4)(a)(i)): EN reads having regard to the applicable standards; FR reads conformément aux normes applicables (in accordance with the applicable standards)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_4_a_i, and_assoc]

end rule_BIA_68_4_a_i

namespace rule_BIA_68_4_a_ii

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_4_a_ii x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The trustee is required to determine whether the bankrupt has surplus income" = true ∧
    x.premise "The trustee determines that there is surplus income" = true ∧
    x.premise "Creditors are informed only if they have requested the information" = true ∧
    x.premise "In the prescribed manner" = true ∧
    x.performed "If the trustee determines that there is surplus income, the trustee must inform the official receiver, and every creditor who has requested it, of the amount fixed, in the prescribed manner (not encoded)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_4_a_ii, and_assoc]

end rule_BIA_68_4_a_ii

namespace rule_BIA_68_4_a_iii

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_4_a_iii x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The trustee is required to determine whether the bankrupt has surplus income" = true ∧
    x.premise "The trustee determines that there is surplus income" = true ∧
    x.premise "Reasonable measures" = true ∧
    x.performed "If the trustee determines that there is surplus income, the trustee must take reasonable measures to ensure that the bankrupt complies with the requirement to pay." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_4_a_iii, and_assoc]

end rule_BIA_68_4_a_iii

namespace rule_BIA_68_4_b

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_4_b x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The trustee is required to determine whether the bankrupt has surplus income" = true ∧
    x.premise "The trustee determines that there is no surplus income" = true ∧
    x.premise "Creditors are informed only if they have requested the information" = true ∧
    x.premise "In the prescribed manner" = true ∧
    x.performed "If the trustee determines that there is no surplus income, the trustee must inform the official receiver, and every creditor who has requested it, of that determination, in the prescribed manner (not encoded)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_4_b, and_assoc]

end rule_BIA_68_4_b

namespace rule_BIA_68_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the official receiver" = true ∧
    x.premise "The official receiver determines that the amount required to be paid is substantially not in accordance with the applicable standards" = true ∧
    x.premise "The recommended amount is one the official receiver determines is in accordance with the applicable standards" = true ∧
    x.performed "If the official receiver determines that the amount the bankrupt is required to pay is substantially not in accordance with the applicable standards, the official receiver must recommend to the trustee and to the bankrupt an amount that is in accordance with them." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_5, and_assoc]

end rule_BIA_68_5

namespace rule_BIA_68_5_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_5_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The trustee has received the official receiver's recommendation under subsection 68(5)" = true ∧
    x.premise "EN: having regard to the applicable standards; FR: conformément aux normes applicables (in accordance with the applicable standards)" = true ∧
    x.invoked "On receiving the official receiver's recommendation, the trustee may fix, having regard to the applicable standards, another amount as the amount the bankrupt is required to pay to the estate. Bilingual note (s. 68(5.1)): EN reads having regard to the applicable standards; FR reads conformément aux normes applicables (in accordance with the applicable standards)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_5_1, and_assoc]

end rule_BIA_68_5_1

namespace rule_BIA_68_5_1_a

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_5_1_a x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The trustee has fixed another amount under subsection 68(5.1)" = true ∧
    x.premise "Every creditor, not only those who requested it" = true ∧
    x.premise "In the prescribed manner" = true ∧
    x.performed "If the trustee fixes another amount under subsection 68(5.1), the trustee must inform the official receiver and every creditor of that amount, in the prescribed manner (not encoded)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_5_1_a, and_assoc]

end rule_BIA_68_5_1_a

namespace rule_BIA_68_5_1_b

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_5_1_b.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_5_1_b x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The trustee has fixed another amount under subsection 68(5.1)" = true ∧
    x.performed "If the trustee fixes another amount under subsection 68(5.1), the trustee must take reasonable measures to ensure that the bankrupt complies with the requirement to pay." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_5_1_b, and_assoc]

end rule_BIA_68_5_1_b

namespace rule_BIA_68_6

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_6.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The trustee and the bankrupt are not in agreement with the amount fixed under subsection 68(4) or (5.1)" = true ∧
    x.premise "Without delay" = true ∧
    x.premise "In the prescribed form" = true ∧
    x.performed "If the trustee and the bankrupt do not agree on the amount the bankrupt is required to pay under subsection 68(4) or (5.1), the trustee must, without delay and in the prescribed form, send the official receiver a request that the matter be determined by mediation, and send a copy to the bankrupt." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_6, and_assoc]

end rule_BIA_68_6

namespace rule_BIA_68_7

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_7.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_7 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "A creditor requests mediation within 30 days after the day the trustee informed the creditor of the amount fixed under subsection 68(4) or (5.1)" = true ∧
    x.premise "The trustee sends the request within five days after the day the 30-day period ends" = true ∧
    x.premise "In the prescribed form" = true ∧
    x.performed "On a creditor's request made within 30 days after the trustee informed the creditor of the amount fixed under subsection 68(4) or (5.1), the trustee must, within five days after the 30-day period ends, send the official receiver a request in the prescribed form that the amount be determined by mediation, and send a copy to the bankrupt and the creditor." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_7, and_assoc]

end rule_BIA_68_7

namespace rule_BIA_68_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the parties to a mediation under s. 68" = true ∧
    x.premise "In accordance with prescribed procedures" = true ∧
    x.performed "A mediation must be conducted in accordance with the prescribed procedures, which are not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_8, and_assoc]

end rule_BIA_68_8

namespace rule_BIA_68_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Documents contained in a file on a mediation under section 68" = true ∧
    x.candidate "Documents in a file on the mediation of a matter under section 68 form part of the records referred to in subsection 11.1(2), which is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_9, and_assoc]

end rule_BIA_68_9

namespace rule_BIA_68_10

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_10 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "(a) the trustee has not implemented a recommendation of the official receiver under subsection 68(5); or" = true ∧
    x.premise "(b) the matter submitted to mediation has not been resolved by the mediation; or" = true ∧
    x.premise "(c) the bankrupt has failed to comply with the requirement to pay as determined under section 68" = true ∧
    x.premise "The court fixes the amount EN: in accordance with the applicable standards (FR: compte tenu des normes fixées par le surintendant) and having regard to the personal and family situation of the bankrupt" = true ∧
    x.invoked "The trustee may apply to the court to fix, by order, in accordance with the applicable standards and having regard to the bankrupt's personal and family situation, the amount the bankrupt is required to pay to the estate, if the trustee has not implemented the official receiver's recommendation under subsection 68(5), if mediation has not resolved the matter, or if the bankrupt has failed to comply with the requirement to pay. Bilingual note (s. 68(10)): inverting ss. 68(3), (4)(a)(i) and (5.1), EN reads in accordance with the applicable standards while FR reads compte tenu des normes fixées par le surintendant (having regard to the standards fixed by the Superintendent)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_10, and_assoc]

end rule_BIA_68_10

namespace rule_BIA_68_10_D

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_10_D.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_10_D x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The official receiver requests the application" = true ∧
    x.premise "Only in the circumstance of paragraph (a): the trustee has not implemented a recommendation under subsection 68(5)" = true ∧
    x.performed "The trustee must apply to the court to fix the amount if the official receiver requests it, where the trustee has not implemented the official receiver's recommendation under subsection 68(5)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_10_D, and_assoc]

end rule_BIA_68_10_D

namespace rule_BIA_68_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "(a) salary, wages or other remuneration for services performed by the bankrupt for a person employing the bankrupt, or (b) payment or commission for services performed by the bankrupt for a person" = true ∧
    x.premise "The employer (under paragraph (a)) or other person (under paragraph (b)) is related to the bankrupt (enacted French text: 'si ces personnes sont liées au failli')" = true ∧
    x.premise "Not where it appears to the court that the services have been performed for the benefit of the bankrupt and are not of any substantial benefit to the person for whom they were performed" = true ∧
    x.invoked "The court may fix a fair and reasonable amount as remuneration for services a bankrupt performs for an employer, or as payment or commission for services a bankrupt performs for another person, where that employer or other person is related to the bankrupt (settled for both branches by the enacted French text: 'si ces personnes sont liées au failli'), and may order the part of it, on the basis of the amount fixed, that is to be paid to the trustee. Related persons are defined in subsection 4(2), which is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_11, and_assoc]

end rule_BIA_68_11

namespace rule_BIA_68_12

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_12 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "On the application of any interested person" = true ∧
    x.premise "At any time" = true ∧
    x.premise "To take into account material changes that have occurred in the financial situation of the bankrupt" = true ∧
    x.invoked "On the application of any interested person, the court may at any time amend an order made under section 68 to take into account material changes in the bankrupt's financial situation." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_12, and_assoc]

end rule_BIA_68_12

namespace rule_BIA_68_13

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_13.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_13 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a party serving a s. 68 order" = true ∧
    x.premise "The person served is one from whom the bankrupt is entitled to receive money" = true ∧
    x.invoked "An order made under section 68 may be served on a person from whom the bankrupt is entitled to receive money." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_13, and_assoc]

end rule_BIA_68_13

namespace rule_BIA_68_13_a

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_13_a.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_13_a x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person served with a s. 68 order from whom the bankrupt is entitled to receive money" = true ∧
    x.premise "The order has been served on the person under subsection 68(13)" = true ∧
    x.performed "A person served with the order is bound to pay to the estate the amount fixed by the order." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_13_a, and_assoc]

end rule_BIA_68_13_a

namespace rule_BIA_68_13_b

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_13_b x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The person served has failed to comply with the terms of the order" = true ∧
    x.premise "On the application of the trustee" = true ∧
    x.invoked "If the person served fails to comply with the order, the court may, on the trustee's application, order the person to pay the trustee the amount the estate would have received had the person complied." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_13_b, and_assoc]

end rule_BIA_68_13_b

namespace rule_BIA_68_14

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_14 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "For the purposes of section 38 only" = true ∧
    x.candidate "For the purposes of section 38, an application under subsection 68(10) is deemed to be a proceeding for the benefit of the estate. Section 38 is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_14, and_assoc]

end rule_BIA_68_14

namespace rule_BIA_68_15

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_15 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "For the purpose of section 68" = true ∧
    x.candidate "For the purpose of section 68, a requirement that a bankrupt pay an amount to the estate is enforceable against the bankrupt's total income." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_15, and_assoc]

end rule_BIA_68_15

namespace rule_BIA_68_16

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_16.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_16 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a bankrupt individual required to pay an amount to the estate" = true ∧
    x.premise "The bankrupt individual is required to pay an amount to the estate" = true ∧
    x.premise "An opposition to the bankrupt's automatic discharge is filed" = true ∧
    x.premise "Ceases on the day the bankrupt would have been automatically discharged had the opposition not been filed" = true ∧
    x.defeats "68(4)(a)(i)" = false ∧
    x.defeats "68(5.1)" = false ∧
    x.defeats "68(10)" = false ∧
    x.candidate "If an opposition to the automatic discharge of a bankrupt individual who is required to pay an amount to the estate is filed, the bankrupt's obligation under section 68 ceases on the day the bankrupt would have been automatically discharged had the opposition not been filed. Automatic discharge (s. 168.1) is in the bia-discharge block, not this one." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_16, and_assoc]

end rule_BIA_68_16

namespace rule_BIA_68_16_S

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_16_S x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "An amount the court considers appropriate" = true ∧
    x.defeats "the court’s power to determine that the bankrupt is required to pay to the estate an amount that the court considers appropriate" = false ∧
    x.candidate "The cessation in subsection 68(16) does not prevent the court from determining that the bankrupt is required to pay to the estate an amount the court considers appropriate." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaSurplusIncome.rule_BIA_68_16_S, and_assoc]

end rule_BIA_68_16_S

end CaLaw.Semantics.NextOtherBiaSurplusIncome
