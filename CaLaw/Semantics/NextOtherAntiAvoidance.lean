import CaLaw.Rules.AntiAvoidance
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherAntiAvoidance
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_ITA_245_0_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_245_0_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Preamble stating the purpose of the general anti-avoidance rule in section 245: it applies to deny the tax benefit of avoidance transactions that result directly or indirectly in a misuse of provisions of the Act (or the enactments listed in subparagraphs 245(4)(a)(ii) to (v)) or an abuse having regard to those provisions read as a whole, while not preventing taxpayers from obtaining tax benefits contemplated by Parliament, and strikes a balance between the Government of Canada's responsibility to protect the tax base and the fairness of the tax system and taxpayers' need for certainty in planning their affairs. Carried as a definition of statutory purpose per docs/rule-shape.md." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_245_0_1, and_assoc]

end rule_ITA_245_0_1

namespace rule_ITA_245_1_TB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_245_1_TB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 245, 'tax benefit' means (a) a reduction, avoidance or deferral of tax or other amount payable under the Act (including by reason of a tax treaty), (b) an increase in a refund of tax or other amount under the Act (including as a result of a tax treaty), or (c) a reduction, increase or preservation of an amount that could at a subsequent time be relevant for computing an amount in paragraph (a) or (b) and result in any of the effects described in paragraph (a) or (b). 'Tax treaty' is defined in subsection 248(1) (named gap)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_245_1_TB, and_assoc]

end rule_ITA_245_1_TB

namespace rule_ITA_245_1_TC

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_245_1_TC x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 245, 'tax consequences', to a person, means (a) the amount of income, taxable income or taxable income earned in Canada of the person under the Act, (b) the tax or other amount payable by, or refundable to, the person under the Act, or (c) any other amount that is, or could at a subsequent time be, relevant for the purpose of computing an amount referred to in paragraph (a) or (b)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_245_1_TC, and_assoc]

end rule_ITA_245_1_TC

namespace rule_ITA_245_1_TR

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_245_1_TR x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 245, 'transaction' includes an arrangement or event." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_245_1_TR, and_assoc]

end rule_ITA_245_1_TR

namespace rule_ITA_245_2

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_245_2.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_245_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the person determining tax consequences under the Act (the Minister and the courts)" = true ∧
    x.premise "The transaction is an avoidance transaction within subsection 245(3)" = true ∧
    x.premise "The subsection 245(4) misuse-or-abuse gate is satisfied" = true ∧
    x.performed "Where a transaction is an avoidance transaction, the tax consequences to a person shall be determined as is reasonable in the circumstances in order to deny a tax benefit that, but for section 245, would result directly or indirectly from that transaction or from a series of transactions that includes that transaction. What is 'reasonable in the circumstances' is a judgment call partly fixed by case law (named gap). Application of this subsection is gated by subsection 245(4)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_245_2, and_assoc]

end rule_ITA_245_2

namespace rule_ITA_245_3

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_245_3.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_245_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Unless it may reasonably be considered that obtaining the tax benefit is not one of the main purposes for undertaking or arranging the transaction" = true ∧
    x.candidate "A transaction is an 'avoidance transaction' if it (a) but for section 245, would result directly or indirectly in a tax benefit, or (b) is part of a series of transactions that, but for section 245, would result directly or indirectly in a tax benefit, unless it may reasonably be considered that obtaining the tax benefit is not one of the main purposes for undertaking or arranging the transaction. Whether obtaining the tax benefit is 'one of the main purposes' is a judgment call partly fixed by case law (named gap)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_245_3, and_assoc]

end rule_ITA_245_3

namespace rule_ITA_245_4

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_245_4.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_245_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "It may reasonably be considered that the transaction would result directly or indirectly in a misuse of one or more listed enactments, or an abuse having regard to those provisions (other than s. 245) read as a whole" = true ∧
    x.defeats "245(2)" = false ∧
    x.candidate "Application gate for subsection 245(2): subsection 245(2) applies to a transaction only if it may reasonably be considered that the transaction would, if the Act were read without reference to section 245, result directly or indirectly in a misuse of the provisions of any one or more of the Act, the Income Tax Regulations, the Income Tax Application Rules, a tax treaty, or any other enactment relevant in computing tax or another amount under the Act, or would result directly or indirectly in an abuse having regard to those provisions, other than section 245, read as a whole. Misuse and abuse are judgment calls partly fixed by case law (named gap)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_245_4, and_assoc]

end rule_ITA_245_4

namespace rule_ITA_245_4_1

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_245_4_1.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_245_4_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The avoidance transaction, or a series of transactions that includes it, is significantly lacking in economic substance" = true ∧
    x.candidate "If an avoidance transaction, or a series of transactions that includes the avoidance transaction, is significantly lacking in economic substance, this is an important consideration that tends to indicate that the transaction results in a misuse under paragraph 245(4)(a) or an abuse under paragraph 245(4)(b). Whether a transaction is significantly lacking in economic substance is a judgment call guided by subsection 245(4.2) and case law (named gap)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_245_4_1, and_assoc]

end rule_ITA_245_4_1

namespace rule_ITA_245_4_2

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_245_4_2.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_245_4_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The listed factors are non-exhaustive ('may include, but are not limited to')" = true ∧
    x.candidate "Non-exhaustive factors establishing that a transaction or series of transactions is significantly lacking in economic substance: (a) all or substantially all of the opportunity for gain or profit and risk of loss of the taxpayer (taken together with non-arm's length taxpayers other than those with largely adverse economic interests) remains unchanged, including due to circular flow of funds, offsetting financial positions, timing between steps, or an accommodation party; (b) at the time entered into, the expected value of the tax benefit exceeded the expected non-tax economic return (excluding the tax benefit and foreign tax advantages); and (c) the entire, or almost entire, purpose for undertaking or arranging the transaction or series was to obtain the tax benefit. Weighing these factors is a judgment call (named gap)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_245_4_2, and_assoc]

end rule_ITA_245_4_2

namespace rule_ITA_245_5

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_245_5.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_245_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the person determining tax consequences under subsection 245(2)" = true ∧
    x.premise "Subsection 245(2) applies to the avoidance transaction" = true ∧
    x.invoked "Without restricting the generality of subsection 245(2), and notwithstanding any other enactment, in determining tax consequences as is reasonable in the circumstances to deny a tax benefit from an avoidance transaction: (a) any deduction, exemption or exclusion may be allowed or disallowed in whole or in part; (b) any such deduction, exemption, exclusion, income, loss or other amount may be allocated to any person; (c) the nature of any payment or other amount may be recharacterized; and (d) tax effects that would otherwise result from other provisions of the Act may be ignored." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_245_5, and_assoc]

end rule_ITA_245_5

namespace rule_ITA_245_5_1

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_245_5_1.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_245_5_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person whose tax consequences for a taxation year are determined under subsection 245(2) in respect of an undisclosed transaction" = true ∧
    x.premise "Subsection 245(2) applies to determine the person's tax consequences for the taxation year in respect of a transaction" = true ∧
    x.premise "The transaction was not disclosed by the person to the Minister in accordance with section 237.3 or 237.4" = true ∧
    x.premise "C is limited to a subsection 163(2) penalty payable by the person to the extent that it is in respect of the transaction or a series that includes the transaction" = true ∧
    x.premise "The subsection 163(2) penalty did not reduce the person's penalty under subsection 245(5.1) in a preceding taxation year" = true ∧
    x.incident "If subsection 245(2) applies to determine the tax consequences to a person for a taxation year in respect of a transaction not disclosed by the person to the Minister in accordance with section 237.3 or 237.4, the person is liable to a penalty equal to (A + B) x 25% - C, where A is the increase in the amount of tax payable by the person under the Act for the year resulting from the application of subsection 245(2) in respect of the transaction, B is the amount by which the total of amounts that would have been deemed paid on account of the person's Part I tax payable for the year if subsection 245(2) had not applied in respect of the transaction exceeds the total of amounts deemed paid on account of that tax for the year, and C is a subsection 163(2) penalty payable by the person to the extent it is in respect of the transaction or a series that includes it and did not reduce a subsection 245(5.1) penalty payable by the person in a preceding taxation year. Under section 257, a negative algebraic formula result is deemed nil, so the penalty cannot be less than zero." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_245_5_1, and_assoc]

end rule_ITA_245_5_1

namespace rule_ITA_245_5_2

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_245_5_2.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_245_5_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person demonstrating reasonable reliance on published guidance or court decisions" = true ∧
    x.premise "The person demonstrates that at the time the transaction was entered into it was reasonable to conclude subsection 245(2) would not apply" = true ∧
    x.premise "Reliance is based on the transaction or series being identical or almost identical to one addressed in published administrative guidance/statements or court decisions" = true ∧
    x.defeats "245(5.1)" = false ∧
    x.candidate "Subsection 245(5.1) does not apply to a person in respect of a transaction if the person demonstrates that, at the time the transaction was entered into, it was reasonable to conclude that subsection 245(2) would not apply in reliance on the transaction or series being identical or almost identical to one that was the subject of (a) published administrative guidance or statements by the Minister or another relevant governmental authority, or (b) one or more court decisions. Reasonableness of reliance is a judgment call (named gap)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_245_5_2, and_assoc]

end rule_ITA_245_5_2

namespace rule_ITA_245_5_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_245_5_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Sections 152, 158, 159, 160.1, 164 to 167 and Division J of Part I (assessment, payment, refunds, objections, and appeals — all outside this block, named gaps) apply to subsection 245(5.1) with such modifications as the circumstances require." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_245_5_3, and_assoc]

end rule_ITA_245_5_3

namespace rule_ITA_245_6

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_245_6.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_245_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any third person affected by a GAAR assessment or determination sent to another person" = true ∧
    x.premise "A GAAR notice of assessment/reassessment/additional assessment or subsection 152(1.11) determination has been sent to another person with respect to the transaction" = true ∧
    x.premise "The request is made in writing within 180 days after the day of sending of the notice" = true ∧
    x.invoked "Where a notice of assessment, reassessment or additional assessment involving subsection 245(2), or a notice of determination under subsection 152(1.11) (named gap), has been sent to a person with respect to a transaction, any other person is entitled within 180 days after the day of sending of the notice to request in writing that the Minister make a consequential assessment, reassessment, additional assessment or subsection 152(1.11) determination applying subsection 245(2) with respect to that transaction." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_245_6, and_assoc]

end rule_ITA_245_6

namespace rule_ITA_245_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_245_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any person or authority determining tax consequences following GAAR" = true ∧
    x.performed "Notwithstanding any other provision of the Act, the tax consequences to any person following the application of section 245 shall only be determined through a notice of assessment, reassessment, additional assessment or determination pursuant to subsection 152(1.11) (named gap) involving the application of section 245." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_245_7, and_assoc]

end rule_ITA_245_7

namespace rule_ITA_245_8

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_245_8.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_245_8 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "A request has been received under subsection 245(6)" = true ∧
    x.premise "Limited to the extent reasonably regarded as relating to the transaction referred to in subsection 245(6)" = true ∧
    x.defeats "assessments not relating to the subsection 245(6) transaction" = false ∧
    x.performed "On receipt of a request under subsection 245(6), the Minister shall with all due dispatch consider the request and, notwithstanding subsection 152(4) (normal reassessment period, named gap), assess, reassess or make an additional assessment or subsection 152(1.11) determination with respect to that person, except that it may be made under this subsection only to the extent it may reasonably be regarded as relating to the transaction referred to in subsection 245(6)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_245_8, and_assoc]

end rule_ITA_245_8

namespace rule_ITA_246_1

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_246_1.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_246_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer on whom a person confers a benefit" = true ∧
    x.premise "A person confers a benefit directly or indirectly on a taxpayer" = true ∧
    x.premise "The amount is not otherwise included in the taxpayer's income or taxable income earned in Canada under Part I" = true ∧
    x.premise "The amount would be included in income if paid directly to the taxpayer as a Canadian resident" = true ∧
    x.performed "Where at any time a person confers a benefit, directly or indirectly, by any means whatever, on a taxpayer, the amount of the benefit shall (to the extent not otherwise included in income or taxable income earned in Canada under Part I, and to the extent it would be included if made as a direct payment to a resident taxpayer) be (a) included in computing the taxpayer's income or taxable income earned in Canada under Part I for the year, or (b) where the taxpayer is a non-resident, deemed for Part XIII to be a payment made at that time in respect of property, services or otherwise depending on the nature of the benefit." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_246_1, and_assoc]

end rule_ITA_246_1

namespace rule_ITA_246_2

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_246_2.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_246_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "parties dealing at arm's length in a bona fide standalone transaction" = true ∧
    x.premise "The parties deal at arm's length" = true ∧
    x.premise "The transaction is bona fide" = true ∧
    x.premise "Not entered into pursuant to or as part of any other transaction" = true ∧
    x.premise "Not entered into to effect payment in whole or in part of an existing or future obligation" = true ∧
    x.defeats "246(1)" = false ∧
    x.candidate "Where it is established that a transaction was entered into by persons dealing at arm's length, bona fide, not pursuant to or as part of any other transaction, and not to effect payment of an existing or future obligation, no party shall be regarded for the purpose of section 246 as having conferred a benefit on a party with whom the first-mentioned party was so dealing. 'Arm's length' (s. 251) and 'bona fide' (case law) are named gaps." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_246_2, and_assoc]

end rule_ITA_246_2

namespace rule_ITA_248_10

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_248_10 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of the Act, where there is a reference to a series of transactions or events, the series is deemed to include any related transactions or events completed in contemplation of the series. What constitutes 'in contemplation of' is partly fixed by case law (named gap)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_248_10, and_assoc]

end rule_ITA_248_10

namespace rule_ITA_56_4_1

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_56_4_1.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_56_4_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual creditor or creditor trust making a non-arm's length loan to reduce or avoid tax" = true ∧
    x.premise "The particular individual or a trust in which they are beneficially interested received a loan from or became indebted to a non-arm's length individual creditor or a creditor trust funded by a non-arm's length original transferor" = true ∧
    x.premise "One of the main reasons for the loan or indebtedness can reasonably be considered to be reducing or avoiding tax by income splitting" = true ∧
    x.premise "Applies to periods throughout which the creditor or creditor trust was resident in Canada and the parties were not dealing at arm's length" = true ∧
    x.defeats "74.1(1)" = false ∧
    x.defeats "74.1(2)" = false ∧
    x.defeats "75(2)" = false ∧
    x.defeats "74.1(1)" = false ∧
    x.defeats "74.1(2)" = false ∧
    x.defeats "75(2)" = false ∧
    x.candidate "Where an individual (or a trust in which the individual is beneficially interested) receives a loan from or becomes indebted to a non-arm's length individual creditor (not a trust) or a creditor trust funded by a non-arm's length Canadian-resident individual, and one of the main reasons for the loan or indebtedness can reasonably be considered to be reducing or avoiding tax by causing income from the loaned, acquired, or substituted property to be included in the individual's income: (c)(i) where the lender is an individual creditor, the property income for periods of Canadian residence and non-arm's length status is deemed to be income of the creditor and not of the individual (except where s. 74.1 applies or would apply but for s. 74.5(3), or s. 75(2) applies); (c)(ii) where the lender is a creditor trust, the income is deemed to be income of the creditor trust and not of the individual (except where (c)(i) applies, s. 74.1 applies or would apply but for s. 74.5(3), or s. 75(2) applies otherwise than because of paragraph 56(4.1)(d)); and (d) where s. 75(2) applies to the property and (c)(ii) applies, s. 75(2) applies after (c)(ii). 'One of the main reasons' is a judgment call (named gap); s. 75(2) is a named gap." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_56_4_1, and_assoc]

end rule_ITA_56_4_1

namespace rule_ITA_56_4_2

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_56_4_2.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_56_4_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "parties to a non-arm's length loan bearing prescribed-rate interest paid on time" = true ∧
    x.premise "Interest charged at least at the lesser of the prescribed rate and the arm's length rate at inception" = true ∧
    x.premise "Interest payable for the particular year paid within 30 days after year-end" = true ∧
    x.premise "Interest payable for every preceding year paid within 30 days after each preceding year-end" = true ∧
    x.defeats "56(4.1)" = false ∧
    x.candidate "Notwithstanding any other provision of the Act, subsection 56(4.1) does not apply to income derived in a taxation year where (a) interest was charged on the loan or indebtedness at a rate equal to or greater than the lesser of the prescribed rate and an arm's length rate at the time the loan was made or indebtedness arose, (b) interest payable for the year was paid not later than 30 days after year-end, and (c) interest payable for each preceding taxation year was paid not later than 30 days after the end of each preceding year." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_56_4_2, and_assoc]

end rule_ITA_56_4_2

namespace rule_ITA_56_4_3

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_56_4_3.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_56_4_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A particular property is used to repay a loan or indebtedness that enabled or assisted the individual to acquire another property" = true ∧
    x.candidate "For the purposes of subsection 56(4.1), where a particular property is used to repay in whole or in part a loan or indebtedness that enabled or assisted an individual to acquire another property, the proportion of income or loss derived after that time from the other property (or substituted property) that the amount repaid is of the cost of the other property is included in computing income from the particular property; for greater certainty, this does not affect the application of subsection 56(4.1) to income or loss from the other property. The proportion involves division by a variable (cost), so it is carried in prose." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_56_4_3, and_assoc]

end rule_ITA_56_4_3

namespace rule_ITA_67

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_67.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_67 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer deducting an outlay or expense in computing income" = true ∧
    x.premise "The outlay or expense is otherwise deductible under the Act" = true ∧
    x.premise "Disallowed to the extent the outlay or expense exceeds what was reasonable in the circumstances" = true ∧
    x.defeats "an outlay or expense otherwise deductible under this Act" = false ∧
    x.performed "In computing income, no deduction shall be made in respect of an outlay or expense otherwise deductible under the Act, except to the extent that the outlay or expense was reasonable in the circumstances. What is 'reasonable in the circumstances' is a judgment call partly fixed by case law (named gap)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_67, and_assoc]

end rule_ITA_67

namespace rule_ITA_68

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_68.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_68 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "An amount received or receivable can reasonably be regarded as being in part consideration for property disposition, services, or a restrictive covenant" = true ∧
    x.candidate "If an amount received or receivable can reasonably be regarded as being in part consideration for (a) the disposition of a particular property, (b) the provision of particular services, or (c) a restrictive covenant (as defined in subsection 56.4(1), named gap), irrespective of the form or legal effect of the contract or agreement, that part is deemed to be proceeds of disposition and acquisition cost (paragraph (a)), amount received/receivable and paid/payable for services (paragraph (b)), or amount received/receivable and paid/payable for the restrictive covenant (paragraph (c)). What can 'reasonably be regarded' is a judgment call (named gap)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_68, and_assoc]

end rule_ITA_68

namespace rule_ITA_69_1

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_69_1.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_69_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "No express contrary provision in the Act applies" = true ∧
    x.defeats "express contrary provisions in this Act" = false ∧
    x.candidate "Except as expressly otherwise provided in the Act: (a) a taxpayer who acquires anything from a non-arm's length person at an amount exceeding fair market value is deemed to acquire it at fair market value; (b) a taxpayer who disposes of anything to a non-arm's length person for no proceeds or less than fair market value, or by way of gift, or to a trust without change in beneficial ownership, is deemed to receive proceeds equal to fair market value; and (c) a taxpayer who acquires property by gift, bequest, inheritance, or disposition without change in beneficial ownership is deemed to acquire it at fair market value. 'Arm's length' (s. 251) and 'fair market value' (case law) are named gaps." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_69_1, and_assoc]

end rule_ITA_69_1

namespace rule_ITA_69_1_1

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_69_1_1.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_69_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The property is a right or thing to which subsection 70(3) applies" = true ∧
    x.defeats "69(1)" = false ∧
    x.candidate "Where a taxpayer acquires property that is a right or thing to which subsection 70(3) applies (named gap), (a) paragraph 69(1)(c) is not applicable to that property, and (b) the taxpayer is deemed to have acquired the property at a cost equal to the undeducted cost to the deceased taxpayer plus any acquisition expenditures made or incurred by the taxpayer." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_69_1_1, and_assoc]

end rule_ITA_69_1_1

namespace rule_ITA_69_1_2

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_69_1_2.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_69_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer disposing of property subject to a below-arm's-length rent or royalty agreement" = true ∧
    x.premise "Actual proceeds (without s. 69(1.2)) are equal to or greater than FMV at the time of disposition" = true ∧
    x.premise "A non-arm's length agreement existed for rent, royalty, or other use payment below a reasonable arm's length amount" = true ∧
    x.candidate "Where a taxpayer disposes of property for proceeds equal to or greater than fair market value, and there existed an agreement with a non-arm's length person to pay rent, royalty, or other payment for use of the property below a reasonable arm's length amount, the taxpayer's proceeds of disposition are deemed to be the greater of (c) the actual proceeds without reference to this subsection, and (d) the fair market value of the property determined without reference to the agreement. The typed formula computes the greater of actual proceeds and FMV ignoring the agreement." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_69_1_2, and_assoc]

end rule_ITA_69_1_2

namespace rule_ITA_69_4

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_69_4.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_69_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a corporation whose property is appropriated to a shareholder for less than fair market value" = true ∧
    x.premise "Corporate property is appropriated to or for the benefit of a shareholder for no consideration or less than FMV" = true ∧
    x.premise "A sale at FMV would have increased the corporation's income or reduced a loss of the corporation" = true ∧
    x.candidate "Where property of a corporation is appropriated in any manner whatever to or for the benefit of a shareholder for no consideration or less than fair market value, and a sale at fair market value would have increased the corporation's income or reduced its loss, the corporation is deemed to have disposed of the property and received proceeds equal to its fair market value at that time." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_69_4, and_assoc]

end rule_ITA_69_4

namespace rule_ITA_69_5

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_69_5.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_69_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a corporation and shareholder on winding-up appropriation of property" = true ∧
    x.premise "Property of the corporation is appropriated to or for the benefit of a shareholder on the winding-up of the corporation" = true ∧
    x.defeats "subsections 52(1) and (2)" = false ∧
    x.defeats "subsections 13(21.2), 18(15) and 40(3.4) and (3.6)" = false ∧
    x.candidate "Where corporate property is appropriated to or for the benefit of a shareholder on the winding-up of the corporation: (a) the corporation is deemed to have disposed of the property immediately before winding-up for FMV proceeds; (b) the shareholder is deemed to have acquired it at FMV cost; (c) subsections 52(1) and (2) do not apply to determine the shareholder's cost; and (d) stop-loss rules in subsections 13(21.2), 18(15), 40(3.4) and 40(3.6) (all named gaps) do not apply to property disposed of on the winding-up." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_69_5, and_assoc]

end rule_ITA_69_5

namespace rule_ITA_69_11

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_69_11.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_69_11 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer disposing of property below FMV in a series to use an unaffiliated person's tax attributes or exemption" = true ∧
    x.premise "Disposition of property for proceeds less than FMV as part of a series of transactions or events" = true ∧
    x.premise "One of the main purposes of the series is to obtain the benefit of an unaffiliated person's deduction/balance or any person's tax exemption on a subsequent disposition" = true ∧
    x.premise "The subsequent disposition occurs, or arrangements for it are made, before the day that is 3 years after the particular time" = true ∧
    x.candidate "Where as part of a series of transactions or events a taxpayer disposes of property for proceeds less than FMV and one of the main purposes of the series can reasonably be considered to be (a) obtaining the benefit of a deduction (other than ss. 110.6, 110.61 or 110.62 on shares acquired under s. 85(3) or 98(3)) or undeducted balance available to a person not affiliated with the taxpayer immediately before the series began (reading s. 251.1 without reference to the definition 'controlled' in s. 251.1(3)), or (b) obtaining the benefit of a tax exemption available to any person on a subsequent disposition of the property or substituted property, then notwithstanding any other provision of the Act, if the subsequent disposition occurs or arrangements for it are made before 3 years after the disposition, the taxpayer is deemed to have disposed of the property at FMV. 'One of the main purposes' is a judgment call (named gap); 'affiliated' (s. 251.1) is a named gap." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_69_11, and_assoc]

end rule_ITA_69_11

namespace rule_ITA_69_12

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_69_12.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_69_12 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Necessary to give effect to subsection 69(11)" = true ∧
    x.invoked "Notwithstanding subsections 152(4) to 152(5) (normal reassessment limitations, named gap), the Minister may at any time make any assessments or reassessments of tax, interest and penalties payable by the taxpayer necessary to give effect to subsection 69(11)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_69_12, and_assoc]

end rule_ITA_69_12

namespace rule_ITA_69_13

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_69_13.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_69_13 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "An amalgamation or merger of a corporation with one or more other corporations forms one new corporate entity" = true ∧
    x.premise "Applies for determining whether subsection 69(11) applies" = true ∧
    x.candidate "Where there is an amalgamation or merger of corporations to form a new corporation, each property of a predecessor that becomes property of the new corporation is deemed, for determining whether subsection 69(11) applies, to have been disposed of immediately before the amalgamation for proceeds equal to (a) nil for Canadian or foreign resource property, and (b) cost amount for any other property." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_69_13, and_assoc]

end rule_ITA_69_13

namespace rule_ITA_69_14

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_69_14.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_69_14 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The taxpayer is incorporated or otherwise comes into existence during a series of transactions or events" = true ∧
    x.premise "Applies for the purpose of subsection 69(11)" = true ∧
    x.candidate "For the purpose of subsection 69(11), where a taxpayer is incorporated or otherwise comes into existence during a series of transactions or events, the taxpayer is deemed (a) to have existed immediately before the series began, and (b) to have been affiliated at that time with every person with whom the taxpayer is affiliated (otherwise than because of a paragraph 251(5)(b) right) at the time it comes into existence." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_69_14, and_assoc]

end rule_ITA_69_14

namespace rule_ITA_74_1_1

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_74_1_1.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_74_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who transferred or lent property to or for the benefit of a spouse or common-law partner" = true ∧
    x.premise "Individual transferred or lent property (other than CPP/provincial pension assignment) to or for the benefit of a spouse or common-law partner (or a person who has since become one)" = true ∧
    x.premise "Relates to the period in the year throughout which the individual is resident in Canada and the recipient is the spouse or common-law partner" = true ∧
    x.candidate "If an individual has transferred or lent property (other than a CPP s. 65.1 or comparable provincial pension plan retirement pension assignment), directly or indirectly, by means of a trust or any other means, to or for the benefit of a spouse or common-law partner (or person who has since become one), any income or loss of that person from the property or substituted property relating to the period in the year throughout which the individual is resident in Canada and that person is the individual's spouse or common-law partner is deemed to be income or loss of the individual and not of that person." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_74_1_1, and_assoc]

end rule_ITA_74_1_1

namespace rule_ITA_74_1_2

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_74_1_2.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_74_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who transferred or lent property to or for a related minor or niece/nephew under 18" = true ∧
    x.premise "Recipient was under 18 years of age and either non-arm's length or a niece or nephew of the individual" = true ∧
    x.premise "Excludes subsection 122.61(1) CCB and Universal Child Care Benefit Act s. 4 amounts" = true ∧
    x.premise "Does not apply if the recipient attains age 18 before the end of the taxation year" = true ∧
    x.premise "Relates to periods in the year throughout which the individual is resident in Canada" = true ∧
    x.candidate "If an individual has transferred or lent property, directly or indirectly, to or for the benefit of a person under 18 years of age (other than a subsection 122.61(1) CCB or Universal Child Care Benefit Act s. 4 amount) who (a) does not deal at arm's length with the individual or (b) is the individual's niece or nephew, any income or loss of that person from the property or substituted property relating to the period in the year throughout which the individual is resident in Canada is deemed to be income or loss of the individual and not of that person, unless that person has attained age 18 before the end of the taxation year." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_74_1_2, and_assoc]

end rule_ITA_74_1_2

namespace rule_ITA_74_1_3

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_74_1_3.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_74_1_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "An individual lent or transferred property, directly or indirectly, by means of a trust or any other means, to or for the benefit of a person" = true ∧
    x.premise "The lent or transferred property or property substituted therefor is used either to repay, in whole or in part, borrowed money with which other property was acquired, or to reduce an amount payable for other property" = true ∧
    x.premise "Income or loss from the other property or property substituted therefor is derived strictly after the time the property is so used" = true ∧
    x.candidate "For subsections 74.1(1) and (2), where an individual has lent or transferred property, directly or indirectly, by means of a trust or any other means, to or for the benefit of a person, and the lent or transferred property or property substituted therefor is used (a) to repay, in whole or in part, borrowed money with which other property was acquired, or (b) to reduce an amount payable for other property, there is included in computing income from the lent or transferred property, or from property substituted therefor, that is so used, the proportion of income or loss derived after that time from the other property or from property substituted therefor that the fair market value at that time of the lent or transferred property, or property substituted therefor, that is so used is of the cost to that person of the other property at the time of its acquisition. For greater certainty, this does not affect subsections 74.1(1) and (2) on the other property. The variable-denominator ratio is carried in prose." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_74_1_3, and_assoc]

end rule_ITA_74_1_3

namespace rule_ITA_74_2_1

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_74_2_1.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_74_2_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who lent or transferred property to or for a spouse or common-law partner" = true ∧
    x.premise "Individual lent or transferred property to or for the benefit of a spouse or common-law partner (or a person who has since become one)" = true ∧
    x.premise "Dispositions occur during the attribution period (individual resident in Canada and recipient is spouse or common-law partner)" = true ∧
    x.candidate "Where an individual has lent or transferred property to or for the benefit of a spouse or common-law partner (or a person who has since become one) (recipient), for computing income for a taxation year: (a) the excess, if any, of the recipient's taxable capital gains over allowable capital losses from dispositions of the property (other than listed personal property) during the attribution period (Canadian residence and spousal status) is deemed a taxable capital gain of the individual; (b) the reverse excess is deemed an allowable capital loss of the individual; (c) and (d) apply the same netting to gains and losses from listed personal property; and (e) gains or losses so attributed are deemed not to be those of the recipient. Multiple symmetric excesses are carried in prose." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_74_2_1, and_assoc]

end rule_ITA_74_2_1

namespace rule_ITA_74_2_2

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_74_2_2.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_74_2_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "An amount is deemed under subsection 74.2(1), 75(2), section 75.1, or former subsection 74(2) to be a taxable capital gain or allowable capital loss of the individual" = true ∧
    x.candidate "Where an amount is deemed by subsection 74.2(1), 75(2), section 75.1, or former s. 74(2) to be a taxable capital gain or allowable capital loss of an individual, (a) for sections 3 and 111 as they apply for sections 110.6 to 110.62 (lifetime capital gains exemption, named gaps), the portion reasonably relating to a disposition by another person is deemed to arise from a disposition by the individual, and (b) for sections 110.6 to 110.62, the property is deemed disposed of by the individual on the day disposed of by the other person." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_74_2_2, and_assoc]

end rule_ITA_74_2_2

namespace rule_ITA_74_2_3

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_74_2_3.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_74_2_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a recipient and transferor jointly electing on an emigration disposition under paragraph 128.1(4)(b)" = true ∧
    x.premise "The disposition is an emigration disposition under paragraph 128.1(4)(b)" = true ∧
    x.premise "No joint election is filed by the recipient and the individual for the year of the first subsequent disposition" = true ∧
    x.defeats "74.2(1)" = false ∧
    x.candidate "Subsection 74.2(1) does not apply to an emigration disposition under paragraph 128.1(4)(b) (named gap) by a recipient unless the recipient and the individual jointly elect in their returns for the year of the recipient's first subsequent disposition that subsection 74.2(1) apply." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_74_2_3, and_assoc]

end rule_ITA_74_2_3

namespace rule_ITA_74_2_4

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_74_2_4.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_74_2_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "A joint election under subsection 74.2(3) is made" = true ∧
    x.defeats "pre-filing-due-date interest and penalties" = false ∧
    x.performed "For applying subsection 74.2(3) and notwithstanding subsections 152(4) to (5) (named gap), any assessment of tax necessary to take a subsection 74.2(3) election into account shall be made, except that no such assessment shall affect (a) interest for any period before the filing-due date for the year of the first subsequent disposition, or (b) any penalty payable under the Act." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_74_2_4, and_assoc]

end rule_ITA_74_2_4

namespace rule_ITA_74_3_1

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_74_3_1.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_74_3_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who lent or transferred property to a trust in which a designated person is beneficially interested" = true ∧
    x.premise "Individual lent or transferred property to a trust" = true ∧
    x.premise "Another individual who is a designated person in respect of the individual is beneficially interested in the trust at any time" = true ∧
    x.candidate "Where an individual lends or transfers property to a trust in which a designated person is beneficially interested: (a) for section 74.1, the designated person's income from the property is deemed to be the lesser of (i) the paragraph 12(1)(m) trust income inclusion and (ii) the designated person's pro-rata share among all designated persons of the trust's income from the lent/transferred or substituted property before s. 104(6)/(12) deductions; and (b) for section 74.2, the lesser of (i) the s. 104(21) designated taxable capital gain and (ii) the amount, if any, by which the trust's taxable capital gains from dispositions of lent/transferred or substituted property exceed its allowable capital losses from such dispositions (floored at zero) is deemed a taxable capital gain of the designated person from lent/transferred property. Carried in prose because paragraph (a)(ii) divides by a variable total." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_74_3_1, and_assoc]

end rule_ITA_74_3_1

namespace rule_ITA_74_3_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_74_3_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 74.3, 'designated person', in respect of an individual, has the meaning assigned by subsection 74.5(5) (cross-reference definition)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_74_3_2, and_assoc]

end rule_ITA_74_3_2

namespace rule_ITA_74_4_1_DP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_74_4_1_DP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 74.4, 'designated person', in respect of an individual, has the meaning assigned by subsection 74.5(5) (cross-reference definition)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_74_4_1_DP, and_assoc]

end rule_ITA_74_4_1_DP

namespace rule_ITA_74_4_1_EC

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_74_4_1_EC x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 74.4, 'excluded consideration', at any time, means consideration received by an individual that is (a) indebtedness, (b) a share of the capital stock of a corporation, or (c) a right to receive indebtedness or a share of the capital stock of a corporation." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_74_4_1_EC, and_assoc]

end rule_ITA_74_4_1_EC

namespace rule_ITA_74_4_2

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_74_4_2.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_74_4_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who transferred or lent property to a corporation to reduce income and benefit a designated person" = true ∧
    x.premise "Individual transferred or lent property to a corporation" = true ∧
    x.premise "One of the main purposes may reasonably be considered to be reducing the individual's income and benefiting a designated person" = true ∧
    x.premise "Throughout a period after the transfer or loan in the year: the designated person is a designated person and modified specified shareholder, the individual is resident in Canada, and the corporation is not a small business corporation" = true ∧
    x.premise "Paragraph (g) splitIncomeDividends offset applies only to the income-inclusion amount for the year in respect of taxable dividends received where the designated person is a specified individual in relation to the year and the dividends (i) can reasonably be considered to be part of the benefit sought to be conferred and (ii) are included in computing the designated person's split income for any taxation year" = true ∧
    x.candidate "Where an individual transfers or lends property to a corporation and one of the main purposes may reasonably be considered to be reducing the individual's income and benefiting a designated person, then for any period after the loan or transfer throughout which (a) the person is a designated person and would be a specified shareholder (reading s. 248(1) without paragraphs (a) and (d) and excluding small business corporations from related corporations), (b) the individual was resident in Canada, and (c) the corporation was not a small business corporation, the individual is deemed to have received as interest in the year the amount, if any, by which (d) interest on the outstanding amount at the prescribed rate exceeds the total of (e) actual interest received in the year by the individual on the transfer/loan, (f) amounts included in the individual's income for the year under s. 82(1) or 90(1) in respect of taxable dividends received by the individual in the year (other than s. 84 deemed dividends) on shares received from the corporation as transfer consideration or loan repayment (or substituted shares) that were excluded consideration at receipt, and (g) where the designated person is a specified individual in relation to the year, the amount required to be included in computing the designated person's income for the year in respect of all taxable dividends received by the designated person that (i) can reasonably be considered to be part of the benefit sought to be conferred and (ii) are included in computing the designated person's split income for any taxation year. The typed formula computes excess(prescribedInterest, interestReceived + dividendsIncluded + splitIncomeDividends). 'One of the main purposes' and 'can reasonably be considered to be part of the benefit sought to be conferred' are judgment calls; 'specified shareholder', 'small business corporation', 'prescribed rate of interest', 'specified individual', and 'split income' are named gaps." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_74_4_2, and_assoc]

end rule_ITA_74_4_2

namespace rule_ITA_74_4_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_74_4_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For subsection 74.4(2), the 'outstanding amount' at a particular time is: (a) for a property transfer, the excess, if any, of the property's FMV at transfer over the FMV of non-excluded consideration received at transfer plus non-excluded consideration later received from the corporation or an arm's length person in exchange for excluded consideration; (b) for a loan, the excess, if any, of the loan's principal amount (or FMV of property lent) at loan time over the FMV of non-excluded repayments received. Carried in prose because of the two distinct branches (transfer vs loan)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_74_4_3, and_assoc]

end rule_ITA_74_4_3

namespace rule_ITA_74_4_4

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_74_4_4.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_74_4_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual transferring or lending property to a corporation where the designated person's only interest is through a restricted trust" = true ∧
    x.premise "Designated person's only interest in the corporation is a beneficial interest in shares held by a trust" = true ∧
    x.premise "Trust terms bar receipt or use of trust income or capital while a designated person" = true ∧
    x.premise "No income or capital has been received/used and no s. 104(6)/(12) deduction made for the designated person" = true ∧
    x.defeats "74.4(2)" = false ∧
    x.candidate "For subsection 74.4(2), one of the main purposes of a transfer or loan to a corporation shall not be considered to be to benefit a designated person where (a) the designated person's only interest in the corporation is a beneficial interest in shares held by a trust, (b) the trust terms prohibit the designated person from receiving or obtaining use of trust income or capital while a designated person, and (c) the designated person has not received/used any trust income or capital and the trust made no s. 104(6)/(12) deduction in respect of that person while a designated person." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_74_4_4, and_assoc]

end rule_ITA_74_4_4

namespace rule_ITA_74_5_1

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_74_5_1.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_74_5_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual transferring property for fair market value consideration" = true ∧
    x.premise "FMV of transferred property did not exceed FMV of consideration received" = true ∧
    x.premise "If consideration included indebtedness, at least prescribed/arm's length interest charged and paid within 30 days after each year-end" = true ∧
    x.premise "For spousal transfers, transferor elected not to have subsection 73(1) apply" = true ∧
    x.defeats "74.1(1)" = false ∧
    x.defeats "74.1(2)" = false ∧
    x.defeats "74.2(1)" = false ∧
    x.candidate "Notwithstanding any other provision of the Act, subsections 74.1(1) and (2) and section 74.2 do not apply to income, gain or loss from transferred (or substituted) property if (a) FMV of transferred property did not exceed FMV of consideration received, (b) where consideration included indebtedness, interest was charged at least at the lesser of the prescribed rate and an arm's length rate at inception and paid within 30 days after the end of the particular year and every preceding year, and (c) for a spousal transfer, the transferor elected out of subsection 73(1) (named gap)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_74_5_1, and_assoc]

end rule_ITA_74_5_1

namespace rule_ITA_74_5_2

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_74_5_2.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_74_5_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a loan at the prescribed rate with timely interest payment" = true ∧
    x.premise "Interest charged at least at the lesser of prescribed rate and arm's length rate when the loan was made" = true ∧
    x.premise "Interest payable for the particular year and every preceding year paid within 30 days after each year-end" = true ∧
    x.defeats "74.1(1)" = false ∧
    x.defeats "74.1(2)" = false ∧
    x.defeats "74.2(1)" = false ∧
    x.candidate "Notwithstanding any other provision of the Act, subsections 74.1(1) and (2) and section 74.2 do not apply to income, gain or loss from lent (or substituted) property if (a) interest was charged at least at the lesser of the prescribed rate and an arm's length rate when the loan was made, and (b)-(c) interest payable for the particular year and every preceding year was paid not later than 30 days after each year-end." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_74_5_2, and_assoc]

end rule_ITA_74_5_2

namespace rule_ITA_74_5_3

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_74_5_3.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_74_5_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "spouses or common-law partners living separate and apart due to relationship breakdown" = true ∧
    x.premise "Individual and spouse or common-law partner are living separate and apart by reason of breakdown of their marriage or common-law partnership" = true ∧
    x.premise "For section 74.2, a joint election is filed with the individual's return for the disposition year or a preceding year" = true ∧
    x.defeats "74.1(1)" = false ∧
    x.defeats "74.2(1)" = false ∧
    x.candidate "Notwithstanding subsection 74.1(1) and section 74.2, where an individual lent or transferred property to or for a spouse or common-law partner (or a person who has since become one): (a) subsection 74.1(1) does not apply to income or loss for the period throughout which they live separate and apart due to marriage or common-law partnership breakdown; and (b) section 74.2 does not apply to a disposition during separation if a joint election is filed with the individual's return for that year or a preceding year." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_74_5_3, and_assoc]

end rule_ITA_74_5_3

namespace rule_ITA_74_5_4

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_74_5_4.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_74_5_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual living separate and apart from a spouse or common-law partner" = true ∧
    x.premise "The designated person is the individual's spouse or common-law partner" = true ∧
    x.premise "The individual is living separate and apart from the designated person due to breakdown of their marriage or common-law partnership" = true ∧
    x.defeats "74.4(2)" = false ∧
    x.candidate "No amount shall be included in computing an individual's income under subsection 74.4(2) in respect of a designated person who is the individual's spouse or common-law partner for any period throughout which they live separate and apart due to marriage or common-law partnership breakdown." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_74_5_4, and_assoc]

end rule_ITA_74_5_4

namespace rule_ITA_74_5_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_74_5_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For section 74.5 (and by cross-reference ss. 74.3 and 74.4), 'designated person', in respect of an individual, means a person (a) who is the spouse or common-law partner of the individual, or (b) who is under 18 years of age and either (i) does not deal with the individual at arm's length or (ii) is the individual's niece or nephew." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_74_5_5, and_assoc]

end rule_ITA_74_5_5

namespace rule_ITA_74_5_6

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_74_5_6.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_74_5_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual engaging in a back-to-back loan or transfer through a third party" = true ∧
    x.premise "Paragraph (a): the property lent or transferred by the individual, or property substituted for it, is lent or transferred by a third party directly or indirectly to or for the benefit of a specified person; or paragraph (b): the individual lends or transfers property to another person on condition that a third party lend or transfer property directly or indirectly to or for the benefit of a specified person" = true ∧
    x.candidate "Where an individual lends or transfers property to another person and (a) that property (or substituted property) is lent or transferred by a third party to or for a specified person, or (b) the original transfer/loan was on condition that property be lent or transferred by a third party to or for a specified person (the English says 'property' here, while the French says 'ce bien'; this wording difference is recorded without resolving its legal effect), (c) for sections 74.1 to 74.4, the third party's loan or transfer is deemed made by the individual to or for the specified person; and (d) for subsection 74.5(1), consideration received by the third party is deemed received by the individual." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_74_5_6, and_assoc]

end rule_ITA_74_5_6

namespace rule_ITA_74_5_7

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_74_5_7.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_74_5_7 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual guaranteeing or undertaking to ensure repayment of a third-party loan to a specified person" = true ∧
    x.premise "Individual is absolutely or contingently obligated under a guarantee or undertaking for a third-party loan to or for a specified person" = true ∧
    x.candidate "Where an individual is obligated (absolutely or contingently) to effect an undertaking, guarantee, covenant or agreement to ensure repayment of a third-party loan to or for a specified person or payment of interest thereon: (a) for sections 74.1 to 74.4, the third-party loan is deemed lent by the individual to or for the specified person; and (b) for paragraphs 74.5(2)(b) and (c), interest paid on the loan is deemed not to include interest paid by the individual to the third party." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_74_5_7, and_assoc]

end rule_ITA_74_5_7

namespace rule_ITA_74_5_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_74_5_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For subsections 74.5(6) and (7), 'specified person', with respect to an individual, means (a) a designated person in respect of the individual, or (b) a corporation (other than a small business corporation) of which a designated person would be a specified shareholder if the s. 248(1) definition were read without paragraphs (a) and (d)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_74_5_8, and_assoc]

end rule_ITA_74_5_8

namespace rule_ITA_74_5_9

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_74_5_9.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_74_5_9 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Taxpayer lent or transferred property to a trust in which another taxpayer is beneficially interested" = true ∧
    x.candidate "Where a taxpayer lends or transfers property directly or indirectly to a trust in which another taxpayer is beneficially interested, the taxpayer is deemed, for section 74.5 and sections 74.1 to 74.4, to have lent or transferred the property to or for the benefit of the other taxpayer." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_74_5_9, and_assoc]

end rule_ITA_74_5_9

namespace rule_ITA_74_5_11

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_74_5_11.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_74_5_11 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer undertaking an artificial transfer or loan to exploit attribution for tax reduction" = true ∧
    x.premise "It may reasonably be concluded that one of the main reasons for the transfer or loan was to reduce Part I tax on the property's income and gains" = true ∧
    x.defeats "74.1(1)" = false ∧
    x.defeats "74.1(2)" = false ∧
    x.defeats "74.2(1)" = false ∧
    x.defeats "74.3(1)" = false ∧
    x.defeats "74.4(2)" = false ∧
    x.candidate "Notwithstanding any other provision of the Act, sections 74.1 to 74.4 do not apply to a transfer or loan of property where it may reasonably be concluded that one of the main reasons for the transfer or loan was to reduce the amount of tax payable under Part I on income and gains from the property or substituted property (anti-reverse-attribution rule). 'One of the main reasons' is a judgment call (named gap)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_74_5_11, and_assoc]

end rule_ITA_74_5_11

namespace rule_ITA_74_5_12

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_74_5_12.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_74_5_12 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual transferring property for spousal RRSP, RDSP, deductible payments, or spousal TFSA/FHSA" = true ∧
    x.premise "Transfer falls within paragraph (a), (a.2), (b), or (c)" = true ∧
    x.defeats "74.1(1)" = false ∧
    x.defeats "74.1(2)" = false ∧
    x.defeats "74.2(1)" = false ∧
    x.defeats "74.3(1)" = false ∧
    x.candidate "Sections 74.1, 74.2 and 74.3 do not apply to a transfer by an individual of property (a) as a deductible spousal RRSP premium, (a.2) as an RDSP contribution, (b) as an amount paid to a spouse, common-law partner, related minor, or niece/nephew under 18 that is deductible to the individual and included in the recipient's income, or (c) to a spouse or common-law partner while held in a TFSA or FHSA without an excess TFSA/FHSA amount at contribution (s. 207.01(1), named gap). Paragraphs (a.1) and (d) are repealed." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_74_5_12, and_assoc]

end rule_ITA_74_5_12

namespace rule_ITA_74_5_13

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_74_5_13.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_74_5_13 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a specified individual whose amount is included in split income" = true ∧
    x.premise "The amount is included in computing a specified individual's split income for a taxation year" = true ∧
    x.defeats "74.1(1)" = false ∧
    x.defeats "74.1(2)" = false ∧
    x.defeats "74.3(1)" = false ∧
    x.defeats "75(2)" = false ∧
    x.defeats "section 74 of the Income Tax Act, chapter 148 of the Revised Statutes of Canada, 1952" = false ∧
    x.candidate "Subsections 74.1(1) and (2), 74.3(1) and 75(2) (and former s. 74) do not apply to any amount included in computing a specified individual's split income for a taxation year (s. 120.4 TOSI takes precedence; 'specified individual' and 'split income' are named gaps)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_74_5_13, and_assoc]

end rule_ITA_74_5_13

namespace rule_ITA_103_1

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_103_1.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_103_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "members of a partnership agreeing to a tax-motivated allocation" = true ∧
    x.premise "Members of a partnership agreed to share income, loss, or another tax-relevant amount in a specified proportion" = true ∧
    x.premise "The principal reason for the agreement may reasonably be considered to be the reduction or postponement of tax payable under the Act" = true ∧
    x.candidate "Where partnership members agree to share any partnership income, loss, or other relevant amount in a specified proportion, and the principal reason for the agreement may reasonably be considered to be the reduction or postponement of tax payable under the Act, each member's share is the amount that is reasonable having regard to all the circumstances (including profit and loss sharing proportions from other sources or places). 'Principal reason' and 'reasonable' are judgment calls (named gaps)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_103_1, and_assoc]

end rule_ITA_103_1

namespace rule_ITA_103_1_1

abbrev CaseFacts := Findings (ItaAaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.AntiAvoidance.rule_ITA_103_1_1.itaAaCond.any (evalItaAaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_103_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "non-arm's length members of a partnership agreeing to an unreasonable allocation" = true ∧
    x.premise "Two or more members of a partnership do not deal at arm's length" = true ∧
    x.premise "The agreed share is not reasonable having regard to capital invested, work performed, or other relevant factors" = true ∧
    x.candidate "Where two or more non-arm's length members of a partnership agree to share partnership income, loss, or another tax-relevant amount, and any member's share is not reasonable having regard to capital invested, work performed, or other relevant factors, that share is deemed, notwithstanding any agreement, to be the amount that is reasonable in the circumstances. 'Reasonable in the circumstances' is a judgment call (named gap)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_103_1_1, and_assoc]

end rule_ITA_103_1_1

namespace rule_ITA_103_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.AntiAvoidance.rule_ITA_103_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For section 103, the word 'losses' when used in the expression 'profits and losses' means losses determined without reference to other provisions of the Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.AntiAvoidance.rule_ITA_103_2, and_assoc]

end rule_ITA_103_2

end CaLaw.Semantics.NextOtherAntiAvoidance
