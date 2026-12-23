import CaLaw.Rules.EiRegularBenefits
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherEiRegularBenefits
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_EIA_6_1_INIT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_6_1_INIT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Definition of 'initial claim for benefits' in Part I: a claim made for the purpose of establishing a claimant's benefit period." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_6_1_INIT, and_assoc]

end rule_EIA_6_1_INIT

namespace rule_EIA_6_1_MAJ

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_6_1_MAJ x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Definition of 'major attachment claimant' in Part I: a claimant who qualifies to receive benefits and has 600 or more hours of insurable employment in their qualifying period. 'Insurable employment' (ei-premiums-earnings) is a named gap." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_6_1_MAJ, and_assoc]

end rule_EIA_6_1_MAJ

namespace rule_EIA_6_1_MIN

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_6_1_MIN x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Definition of 'minor attachment claimant' in Part I: a claimant who qualifies to receive benefits and has fewer than 600 hours of insurable employment in their qualifying period. 'Insurable employment' (ei-premiums-earnings) is a named gap." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_6_1_MIN, and_assoc]

end rule_EIA_6_1_MIN

namespace rule_EIA_6_1_QP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_6_1_QP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Definition of 'qualifying period' in Part I: the period described in section 8." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_6_1_QP, and_assoc]

end rule_EIA_6_1_QP

namespace rule_EIA_7_1

abbrev CaseFacts := Findings (EiClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiRegularBenefits.rule_EIA_7_1.eiCond.any (evalEiCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_7_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "Person is an insured person who qualifies to receive benefits" = true ∧
    x.performed "Unemployment benefits are payable as provided in Part I to an insured person who qualifies to receive them (prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_7_1, and_assoc]

end rule_EIA_7_1

namespace rule_EIA_7_2

abbrev CaseFacts := Findings (EiClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiRegularBenefits.rule_EIA_7_2.eiCond.any (evalEiCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_7_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an insured person" = true ∧
    x.premise "Insured person has had an interruption of earnings from employment" = true ∧
    x.premise "Hours of insurable employment in qualifying period meet or exceed the s. 7(2) regional unemployment table (420 to 700 hours)" = true ∧
    x.candidate "Qualification requirement: an insured person qualifies if (a) they have had an interruption of earnings from employment (s. 2(1), named gap), and (b) during their qualifying period they have had at least the required hours of insurable employment in the s. 7(2) regional unemployment table (700 hours at <=6% down in 35-hour steps to 420 hours at >13%; intermediate table rows are prose-table debt). Regional rate of unemployment (EI Regulations) and insurable employment (ei-premiums-earnings) are named gaps (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_7_2, and_assoc]

end rule_EIA_7_2

namespace rule_EIA_7_6

abbrev CaseFacts := Findings (EiClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiRegularBenefits.rule_EIA_7_6.eiCond.any (evalEiCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_7_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an insured person" = true ∧
    x.premise "Joint determination under Article VI of the 1942 Canada-U.S. Agreement requires exhausting other jurisdiction's benefit rights" = true ∧
    x.defeats "7(2)" = false ∧
    x.performed "Canada-U.S. agreement bar: an insured person is not qualified to receive benefits if it is jointly determined that they must first exhaust or end benefit rights under another jurisdiction's laws under Article VI of the 1942 Canada-U.S. Unemployment Insurance Agreement (external agreement is a named gap; prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_7_6, and_assoc]

end rule_EIA_7_6

namespace rule_EIA_7_1_1

abbrev CaseFacts := Findings (EiClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiRegularBenefits.rule_EIA_7_1_1.eiCond.any (evalEiCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_7_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an insured person with prior EI violations" = true ∧
    x.premise "Insured person accumulated one or more violations in the 260 weeks before making their initial claim for benefits" = true ∧
    x.defeats "7(2)" = false ∧
    x.incident "Violation hours increase: required hours under section 7 are increased per the s. 7.1(1) table (from 525-875 for minor up to 840-1400 for subsequent violations; intermediate table cells are prose-table debt) if the insured person accumulated one or more violations in the 260 weeks before making their initial claim. Violation classifications (s. 7.1(4)-(7)) and regional rates are named gaps (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_7_1_1, and_assoc]

end rule_EIA_7_1_1

namespace rule_EIA_8_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_8_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "8(2)" = false ∧
    x.defeats "8(7)" = false ∧
    x.defeats "8(3) to (6)" = false ∧
    x.candidate "Subject to subsections 8(2) to (7), the qualifying period of an insured person is the shorter of (a) the 52-week period immediately before the beginning of a benefit period under s. 10(1), and (b) the period from the first day of an immediately preceding benefit period to the end of the week before the new benefit period under s. 10(1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_8_1, and_assoc]

end rule_EIA_8_1

namespace rule_EIA_8_2

abbrev CaseFacts := Findings (EiClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiRegularBenefits.rule_EIA_8_2.eiCond.any (evalEiCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_8_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Qualifying period is determined under paragraph 8(1)(a)" = true ∧
    x.premise "Person proves non-employment throughout the week for a reason in paragraphs (a)-(d)" = true ∧
    x.candidate "Extension of qualifying period: a 52-week qualifying period under para. 8(1)(a) is extended by weeks during which the person proves they were not in insurable employment (ei-premiums-earnings, named gap) because of (a) prescribed illness, injury, quarantine, or pregnancy, (b) jail/penitentiary confinement without conviction, (c) employment support assistance (other than s. 59(c)/(d), named gap), or (d) provincial preventative-withdrawal payments. Prescribed conditions and proof manner are named gaps (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_8_2, and_assoc]

end rule_EIA_8_2

namespace rule_EIA_8_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_8_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.defeats "8(2)" = false ∧
    x.defeats "8(4)" = false ∧
    x.performed "Maximum extension of qualifying period: no extension under subsection 8(2) or 8(4) (unencoded) may result in a qualifying period of more than 104 weeks." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_8_7, and_assoc]

end rule_EIA_8_7

namespace rule_EIA_9

abbrev CaseFacts := Findings (EiClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiRegularBenefits.rule_EIA_9.eiCond.any (evalEiCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_9 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "Insured person qualifies under section 7 or 7.1" = true ∧
    x.premise "Insured person makes an initial claim for benefits" = true ∧
    x.performed "Establishment of benefit period: when an insured person who qualifies under section 7 or 7.1 makes an initial claim for benefits, a benefit period shall be established and benefits are payable in accordance with Part I for each week of unemployment in the benefit period (prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_9, and_assoc]

end rule_EIA_9

namespace rule_EIA_10_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_10_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Beginning of benefit period: a benefit period begins on the later of (a) the Sunday of the week in which the interruption of earnings occurs, and (b) the Sunday of the week in which the initial claim for benefits is made." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_10_1, and_assoc]

end rule_EIA_10_1

namespace rule_EIA_10_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_10_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "10(10)" = false ∧
    x.defeats "10(11) to (15) and 24" = false ∧
    x.candidate "Length of benefit period: except as otherwise provided in subsections 10(10) to (15) and section 24 (work-sharing, in ei-special-benefits), the length of a benefit period is 52 weeks." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_10_2, and_assoc]

end rule_EIA_10_2

namespace rule_EIA_10_10

abbrev CaseFacts := Findings (EiClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiRegularBenefits.rule_EIA_10_10.eiCond.any (evalEiCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_10_10 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Claimant proves non-entitlement during the benefit period for a reason in paragraphs (a)-(d)" = true ∧
    x.candidate "Extension of benefit period: a claimant's benefit period is extended by weeks during the benefit period for which the claimant proves non-entitlement due to (a) jail/penitentiary confinement without conviction, (b) complete severance earnings, (c) workers' compensation for illness/injury, or (d) provincial preventative-withdrawal payments. Cap in s. 10(14) (104 weeks) and proof manner are named gaps (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_10_10, and_assoc]

end rule_EIA_10_10

namespace rule_EIA_11_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_11_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Definition of 'week of unemployment': a week of unemployment for a claimant is a week in which the claimant does not work a full working week. Exceptions in s. 11(2)-(4) are named gaps." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_11_1, and_assoc]

end rule_EIA_11_1

namespace rule_EIA_12_1

abbrev CaseFacts := Findings (EiClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiRegularBenefits.rule_EIA_12_1.eiCond.any (evalEiCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_12_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "A benefit period has been established for the claimant" = true ∧
    x.defeats "12(2)" = false ∧
    x.defeats "12(3) to (6)" = false ∧
    x.invoked "Weekly benefit payment authority: if a benefit period has been established for a claimant, benefits may be paid for each week of unemployment in the benefit period, subject to the maximums established by section 12 (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_12_1, and_assoc]

end rule_EIA_12_1

namespace rule_EIA_12_2

abbrev CaseFacts := Findings (EiClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiRegularBenefits.rule_EIA_12_2.eiCond.any (evalEiCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_12_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Reason for benefits is not a special-benefit reason under s. 12(3)" = true ∧
    x.defeats "12(3)" = false ∧
    x.candidate "General maximum weeks of regular benefits: maximum weeks payable in a benefit period (other than special benefits under s. 12(3), in ei-special-benefits) are determined by the Schedule I table from regional unemployment rate (EI Regulations, named gap) and qualifying-period hours of insurable employment (ei-premiums-earnings, named gap) (14 to 45 weeks). Schedule I table lookup is a named gap (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_12_2, and_assoc]

end rule_EIA_12_2

namespace rule_EIA_13

abbrev CaseFacts := Findings (EiClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiRegularBenefits.rule_EIA_13.eiCond.any (evalEiCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_13 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a claimant" = true ∧
    x.premise "Claimant has served a 1-week waiting period of unemployment after the beginning of the benefit period" = true ∧
    x.defeats "12(1)" = false ∧
    x.candidate "Waiting period: a claimant is not entitled to be paid benefits in a benefit period until, after the beginning of the benefit period, the claimant has served a waiting period of 1 week of unemployment for which benefits would otherwise be payable (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_13, and_assoc]

end rule_EIA_13

namespace rule_EIA_14_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_14_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Rate of weekly benefits: 55% of the claimant's weekly insurable earnings (or 33% for extended parental weeks under s. 23 / subpara. 12(3)(b)(ii), in ei-special-benefits). Typed formula computes standard regular-benefit rate: 55% x weeklyInsurableEarnings." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_14_1, and_assoc]

end rule_EIA_14_1

namespace rule_EIA_14_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_14_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Maximum weekly insurable earnings: (a) $750 if benefit period began in 1997-2000; (b) in any subsequent year, maximum yearly insurable earnings (MYIE, s. 4 in ei-premiums-earnings, named gap) divided by 52. Typed formula computes post-2000 cap: (1/52) x maxYearlyInsurableEarnings." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_14_1_1, and_assoc]

end rule_EIA_14_1_1

namespace rule_EIA_14_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_14_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Weekly insurable earnings: insurable earnings in the calculation period (s. 14(4)) divided by the regional divisor in the s. 14(2) table (22 weeks at <=6% down to 14 weeks at >13%; intermediate table rows are prose-table debt). Prose formula debt (Expr lacks division by variable divisor); insurable earnings (ei-premiums-earnings) and regional rate are named gaps." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_14_2, and_assoc]

end rule_EIA_14_2

namespace rule_EIA_14_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_14_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Calculation period: the number of weeks (consecutive or not) from the s. 14(2) table (14 to 22 weeks) in the claimant's qualifying period for which the claimant received the highest insurable earnings ('best weeks')." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_14_4, and_assoc]

end rule_EIA_14_4

namespace rule_EIA_16_1

abbrev CaseFacts := Findings (EiClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiRegularBenefits.rule_EIA_16_1.eiCond.any (evalEiCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_16_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "Claimant has one or more dependent children" = true ∧
    x.premise "Claimant establishes prescribed low-income family eligibility criteria" = true ∧
    x.performed "Family supplement rate increase: the weekly benefit rate of a claimant with one or more dependent children shall be increased by a family supplement determined under the regulations if the claimant establishes prescribed low-income family eligibility criteria (similar to Canada Child Benefit, s. 16(2)). Regulatory supplement formula and criteria are named gaps (prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_16_1, and_assoc]

end rule_EIA_16_1

namespace rule_EIA_16_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_16_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.defeats "16(1)" = false ∧
    x.defeats "prescribed percentage (EI Regulations)" = false ∧
    x.performed "Maximum family supplement increase: the increase in the claimant's weekly benefit rate shall not exceed the prescribed percentage of weekly insurable earnings or, if no percentage is prescribed, 25% (bringing maximum combined rate to 55% + 25% = 80%). Typed formula computes the default statutory 25% cap: 25% x weeklyInsurableEarnings. Prescribed percentage override is a named gap." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_16_4, and_assoc]

end rule_EIA_16_4

namespace rule_EIA_17

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_17 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Maximum rate of weekly benefits: 55% of the maximum yearly insurable earnings (s. 4, ei-premiums-earnings, named gap) divided by 52. Typed formula computes 55% x ((1/52) x maxYearlyInsurableEarnings)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_17, and_assoc]

end rule_EIA_17

namespace rule_EIA_18_1

abbrev CaseFacts := Findings (EiClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiRegularBenefits.rule_EIA_18_1.eiCond.any (evalEiCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_18_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a claimant" = true ∧
    x.premise "Claimant fails to prove any of paragraphs (a), (b), or (c) for the working day" = true ∧
    x.performed "Availability disentitlement: a claimant is not entitled to benefits for a working day in a benefit period unless the claimant proves they were (a) capable of and available for work and unable to obtain suitable employment, (b) unable to work due to prescribed illness, injury, or quarantine and otherwise available, or (c) engaged in jury service. 'Capable of and available for work' and 'suitable employment' are case-law/regulatory standards (named gaps; prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_18_1, and_assoc]

end rule_EIA_18_1

namespace rule_EIA_19_1

abbrev CaseFacts := Findings (EiClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiRegularBenefits.rule_EIA_19_1.eiCond.any (evalEiCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_19_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "Claimant has earnings during their waiting period" = true ∧
    x.performed "Waiting-period earnings deduction: if a claimant has earnings during their waiting period, an amount not exceeding those earnings shall, as prescribed, be deducted from benefits payable for the first 3 weeks for which benefits are otherwise payable. Bilingual gap: EN is mandatory ('shall ... be deducted'; 'has earnings during their waiting period') whereas FR is permissive ('peut ... être déduite'; 'reçoit une rémunération à l’égard d’une période comprise dans le délai de carence'). Prescribed allocation rules (EI Regulations) are a named gap (prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_19_1, and_assoc]

end rule_EIA_19_1

namespace rule_EIA_19_2

abbrev CaseFacts := Findings (EiClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiRegularBenefits.rule_EIA_19_2.eiCond.any (evalEiCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_19_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "Subject to subsections 19(3), 19(4), 21(3), and 22(5)" = true ∧
    x.premise "Claimant has earnings during a week of unemployment other than the waiting period" = true ∧
    x.defeats "19(3), 19(4), 21(3), and 22(5)" = false ∧
    x.performed "Working-while-on-claim earnings deduction: subject to ss. 19(3), 19(4), 21(3), and 22(5) (named gaps), if a claimant has earnings in any non-waiting week of unemployment, there shall be deducted from benefits payable in that week the total of (a) 50% of earnings up to 90% of weekly insurable earnings, plus (b) 100% of earnings exceeding 90% of weekly insurable earnings. Typed formula computes 50% x lesser(earnings, 90% x weeklyInsurableEarnings) + excess(earnings, 90% x weeklyInsurableEarnings) (prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_19_2, and_assoc]

end rule_EIA_19_2

namespace rule_EIA_20_1

abbrev CaseFacts := Findings (EiClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiRegularBenefits.rule_EIA_20_1.eiCond.any (evalEiCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_20_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "Claimant is not entitled to receive benefits for one or more working days in their waiting period" = true ∧
    x.performed "Deduction for excluded days in waiting period: if a claimant is not entitled to benefits for a working day in their waiting period, 1/5 of their weekly benefit rate for each such working day shall be deducted from benefits payable for the first 3 payable weeks under s. 19(1). Typed formula computes (1/5 x weeklyBenefitRate) x excludedDays (prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_20_1, and_assoc]

end rule_EIA_20_1

namespace rule_EIA_25_1

abbrev CaseFacts := Findings (EiClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiRegularBenefits.rule_EIA_25_1.eiCond.any (evalEiCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_25_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Claimant is attending a Commission-referred course/training program or prescribed employment activity" = true ∧
    x.candidate "Approved training/employment activity deeming: for Part I, a claimant is unemployed and capable of and available for work while (a) attending a course/training program to which the Commission (or designated authority) referred them, or (b) participating in prescribed employment activities under s. 59/63 support measures (named gaps; prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_25_1, and_assoc]

end rule_EIA_25_1

namespace rule_EIA_26

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_26 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Benefits are not earnings: for Part I, Part IV, the Income Tax Act, and the Canada Pension Plan, benefits paid while employed under an employment support measure (other than para. 59(c)/(d)) or s. 63 agreement are not earnings from employment (ss. 59, 63 named gaps)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_26, and_assoc]

end rule_EIA_26

namespace rule_EIA_27_1

abbrev CaseFacts := Findings (EiClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiRegularBenefits.rule_EIA_27_1.eiCond.any (evalEiCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_27_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a claimant" = true ∧
    x.premise "Claimant acted without good cause since the interruption of earnings" = true ∧
    x.premise "Conduct falls within paragraphs (a), (b), (c), or (d)" = true ∧
    x.incident "General disqualification: a claimant is disqualified from Part I benefits if, without good cause since the interruption of earnings, the claimant (a) failed to apply for or accept vacant suitable employment, (b) failed to take advantage of an opportunity for suitable employment, (c) failed to carry out a reasonable written Commission direction, or (d) failed to attend a directed interview. 'Good cause', 'suitable employment', and 'reasonable' are case-law standards (named gaps; prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_27_1, and_assoc]

end rule_EIA_27_1

namespace rule_EIA_28_1

abbrev CaseFacts := Findings (EiClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiRegularBenefits.rule_EIA_28_1.eiCond.any (evalEiCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_28_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "Claimant is disqualified under section 27" = true ∧
    x.invoked "Duration of s. 27 disqualification: the Commission determines the disqualification weeks, bounded by: (a) 7 to 12 weeks for para. 27(1)(a) or (b) (refusal of suitable employment), and (b) at most 6 weeks for para. 27(1)(c), (d), or s. 27(1.1) (unencoded). Ministerial/Commission discretion within bounds is a named gap (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_28_1, and_assoc]

end rule_EIA_28_1

namespace rule_EIA_29

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_29 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Interpretation for sections 30 to 33: defines (a) 'employment' (within qualifying or benefit period), (b) 'loss of employment' (includes suspension, excludes union membership/lawful activity), (b.1) 'voluntarily leaving' (includes (i) refusal of alternative employment to anticipated loss, (ii) refusal to resume employment, and (iii) refusal to continue employment after a business transfer, with deemed leaving dates), and (c) 'just cause' for voluntarily leaving or taking leave (no reasonable alternative having regard to all circumstances, enumerating subparas. (i)-(xiv)). Case-law 'just cause' / 'no reasonable alternative' standard and full enumeration of para. (c) are named gaps." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_29, and_assoc]

end rule_EIA_29

namespace rule_EIA_30_1

abbrev CaseFacts := Findings (EiClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiRegularBenefits.rule_EIA_30_1.eiCond.any (evalEiCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_30_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a claimant" = true ∧
    x.premise "Claimant lost employment because of misconduct or voluntarily left without just cause" = true ∧
    x.premise "Neither requalifying hours exception (a) nor ss. 31-33 disentitlement exception (b) applies" = true ∧
    x.defeats "31" = false ∧
    x.defeats "32(1)" = false ∧
    x.defeats "33(1)" = false ∧
    x.incident "Disqualification for misconduct or voluntarily leaving without just cause: a claimant is disqualified from receiving any benefits if they lost employment due to misconduct or voluntarily left without just cause, UNLESS (a) since losing/leaving, they accumulated the hours of insurable employment (ei-premiums-earnings, named gap) required by s. 7 or 7.1 to qualify, or (b) they are disentitled under ss. 31-33 for that employment. 'Misconduct' and 'just cause' are case-law standards (named gaps; prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_30_1, and_assoc]

end rule_EIA_30_1

namespace rule_EIA_30_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_30_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Length of s. 30 disqualification: applies to every week of the claimant's benefit period following the waiting period, and (for greater certainty) is not affected by any subsequent loss of employment during the benefit period." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_30_2, and_assoc]

end rule_EIA_30_2

namespace rule_EIA_31

abbrev CaseFacts := Findings (EiClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiRegularBenefits.rule_EIA_31.eiCond.any (evalEiCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_31 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a claimant suspended from employment for misconduct" = true ∧
    x.premise "Claimant is suspended from employment because of their misconduct" = true ∧
    x.performed "Disentitlement for suspension due to misconduct: claimant is not entitled to benefits until (a) the suspension expires, (b) the claimant loses or voluntarily leaves the employment, or (c) after the suspension begins, the claimant accumulates s. 7/7.1 qualifying hours with another employer (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_31, and_assoc]

end rule_EIA_31

namespace rule_EIA_32_1

abbrev CaseFacts := Findings (EiClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiRegularBenefits.rule_EIA_32_1.eiCond.any (evalEiCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_32_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a claimant on authorized leave without just cause" = true ∧
    x.premise "Claimant voluntarily takes leave without just cause" = true ∧
    x.premise "Before or after the leave begins, employer authorized the leave and agreed on a resumption day" = true ∧
    x.performed "Disentitlement for leave without just cause: a claimant who voluntarily takes a period of leave without just cause is not entitled to benefits if, before or after the leave begins, (a) the employer authorized the leave and (b) employer and claimant agreed on a return date. Duration rules in s. 32(2) are a named gap (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_32_1, and_assoc]

end rule_EIA_32_1

namespace rule_EIA_33_1

abbrev CaseFacts := Findings (EiClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiRegularBenefits.rule_EIA_33_1.eiCond.any (evalEiCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_33_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a claimant losing or leaving employment within 3 weeks of term end or layoff" = true ∧
    x.premise "Claimant loses employment for misconduct or voluntarily leaves without just cause within 3 weeks of term expiry or noticed layoff" = true ∧
    x.performed "Disentitlement for anticipated loss of employment: claimant is not entitled to benefits if they lose employment for misconduct or voluntarily leave without just cause within 3 weeks before (a) expiration of a set term or (b) a noticed layoff date. Duration rule in s. 33(2) is a named gap (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_33_1, and_assoc]

end rule_EIA_33_1

namespace rule_EIA_36_1

abbrev CaseFacts := Findings (EiClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiRegularBenefits.rule_EIA_36_1.eiCond.any (evalEiCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_36_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a claimant affected by a labour dispute work stoppage" = true ∧
    x.premise "Subject to the regulations" = true ∧
    x.premise "Claimant lost or cannot resume employment due to a workplace labour-dispute work stoppage" = true ∧
    x.defeats "the regulations" = false ∧
    x.performed "Labour dispute disentitlement: subject to the regulations (named gap), a claimant who loses or cannot resume employment due to a work stoppage attributable to a labour dispute at their workplace is not entitled to benefits until the earlier of (a) the end of the work stoppage and (b) becoming regularly engaged elsewhere in insurable employment. Exceptions in s. 36(2)-(5) are named gaps (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_36_1, and_assoc]

end rule_EIA_36_1

namespace rule_EIA_37

abbrev CaseFacts := Findings (EiClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiRegularBenefits.rule_EIA_37.eiCond.any (evalEiCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_37 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a claimant in prison or outside Canada" = true ∧
    x.premise "No prescribed exception applies" = true ∧
    x.premise "Claimant is an inmate of a prison/similar institution or is not in Canada" = true ∧
    x.defeats "prescribed exceptions (EI Regulations)" = false ∧
    x.performed "Inmates and persons outside Canada: except as otherwise prescribed (EI Reg. s. 55, named gap), a claimant is not entitled to benefits for any period during which the claimant (a) is an inmate of a prison or similar institution, or (b) is not in Canada (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_37, and_assoc]

end rule_EIA_37

namespace rule_EIA_42_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_42_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any person" = true ∧
    x.defeats "42(2) and (3)" = false ∧
    x.performed "Non-assignability of benefits: subject to subsections 42(2) and (3) (named gaps), benefits cannot be assigned, charged, attached, anticipated, or given as security, and any transaction appearing to do so is void." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_42_1, and_assoc]

end rule_EIA_42_1

namespace rule_EIA_48_1

abbrev CaseFacts := Findings (EiClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiRegularBenefits.rule_EIA_48_1.eiCond.any (evalEiCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_48_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person seeking to establish a benefit period" = true ∧
    x.premise "Person makes an initial claim in accordance with section 50 and the regulations" = true ∧
    x.premise "Person proves qualification to receive benefits" = true ∧
    x.defeats "9" = false ∧
    x.candidate "Initial claim required: no benefit period shall be established unless the person makes an initial claim for benefits in accordance with section 50 (ss. 50(2)-(10) named gaps) and the regulations and proves qualification (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_48_1, and_assoc]

end rule_EIA_48_1

namespace rule_EIA_49_1

abbrev CaseFacts := Findings (EiClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiRegularBenefits.rule_EIA_49_1.eiCond.any (evalEiCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_49_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person claiming weekly benefits" = true ∧
    x.premise "Person makes a claim for the week under section 50 and the regulations" = true ∧
    x.premise "Person proves eligibility requirements and absence of disentitlement/disqualification" = true ∧
    x.defeats "12(1)" = false ∧
    x.candidate "Weekly claim and proof required: a person is not entitled to benefits for a week of unemployment until they make a claim in accordance with section 50 and the regulations and prove (a) requirements are met and (b) no disentitling or disqualifying circumstances exist (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_49_1, and_assoc]

end rule_EIA_49_1

namespace rule_EIA_50_1

abbrev CaseFacts := Findings (EiClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiRegularBenefits.rule_EIA_50_1.eiCond.any (evalEiCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiRegularBenefits.rule_EIA_50_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a claimant failing to comply with section 50 claim procedures" = true ∧
    x.premise "Claimant fails to fulfil or comply with a section 50 condition or requirement" = true ∧
    x.performed "Non-compliance disentitlement: a claimant who fails to fulfil or comply with a condition or requirement under section 50 is not entitled to benefits for as long as the non-compliance continues. Procedural subsections 50(2)-(10) are named gaps (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiRegularBenefits.rule_EIA_50_1, and_assoc]

end rule_EIA_50_1

end CaLaw.Semantics.NextOtherEiRegularBenefits
