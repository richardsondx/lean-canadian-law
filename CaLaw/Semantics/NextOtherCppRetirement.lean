import CaLaw.Rules.CppRetirement
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherCppRetirement
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_CPP_44_1

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppRetirement.rule_CPP_44_1.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppRetirement.rule_CPP_44_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Subject to Part II (including application and approval under s. 60(1))" = true ∧
    x.premise "Contributor has reached 60 years of age" = true ∧
    x.defeats "60(1)" = false ∧
    x.defeats "46(1)" = false ∧
    x.defeats "67(3.1)" = false ∧
    x.performed "Retirement pension entitlement: subject to Part II, a retirement pension shall be paid to a contributor who has reached 60 years of age (para. (a)). Paras. (b)-(h) (disability, death, survivor, disabled contributor's child, orphan, post-retirement, and post-retirement disability benefits) belong to sibling blocks cpp-disability, cpp-survivor-death, and cpp-adjustments-admin (partial coverage; prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppRetirement.rule_CPP_44_1, and_assoc]

end rule_CPP_44_1

namespace rule_CPP_45_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppRetirement.rule_CPP_45_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Basic amount of benefit: a reference in Part II to the 'basic amount' of any benefit means the amount calculated under Part II without regard to annual Pension Index adjustments under s. 45(2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppRetirement.rule_CPP_45_1, and_assoc]

end rule_CPP_45_1

namespace rule_CPP_45_2

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppRetirement.rule_CPP_45_2.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppRetirement.rule_CPP_45_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Benefit has become payable commencing with a month in a prior year" = true ∧
    x.performed "Annual Pension Index adjustment: once a benefit becomes payable, its basic monthly amount shall be adjusted annually in prescribed manner (CPP Regulations, named gap) so that the monthly amount in a following year equals the prior unadjusted monthly amount multiplied by the ratio of the Pension Index (s. 43, named gap) for the following year to the preceding year. Typed formula computes priorMonthlyAmount x indexRatio (ratio supplied as exact amount because Expr lacks variable division; prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppRetirement.rule_CPP_45_2, and_assoc]

end rule_CPP_45_2

namespace rule_CPP_46_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppRetirement.rule_CPP_46_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "46(2)" = false ∧
    x.defeats "46(3)" = false ∧
    x.defeats "46(3.1)" = false ∧
    x.defeats "46(4)" = false ∧
    x.defeats "46(5)" = false ∧
    x.defeats "46(6)" = false ∧
    x.candidate "Basic monthly amount of retirement pension: subject to section 46, equals the aggregate of (a) 25% of average monthly pensionable earnings (base CPP, s. 48), (b) 8.33% of first additional monthly pensionable earnings (s. 48.1), and (c) 33.33% of second additional monthly pensionable earnings (s. 48.2). Typed formula computes 25% x avgMonthlyPE + 8.33% x firstAddMonthlyPE + 33.33% x secondAddMonthlyPE." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppRetirement.rule_CPP_46_1, and_assoc]

end rule_CPP_46_1

namespace rule_CPP_46_2

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppRetirement.rule_CPP_46_2.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppRetirement.rule_CPP_46_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Contributor is a former disability pension recipient with an approved s. 55/55.1 division that reduces the retirement pension" = true ∧
    x.defeats "46(3.1)" = false ∧
    x.defeats "46(3)" = false ∧
    x.defeats "46(4)" = false ∧
    x.defeats "46(5)" = false ∧
    x.defeats "46(6)" = false ∧
    x.candidate "Special case for former disability pension recipient with credit split: subject to section 46, where a division under s. 55 or 55.1 (cpp-adjustments-admin, named gap) reduces the base retirement pension of a former disability recipient, the para. 46(1)(a) base portion is a weighted average of the pre-division amount (weighted by months excluded from the contributory period by reason of disability) and the post-division amount (weighted by months in the s. 49 contributory period), divided by the sum of those two month counts (prose formula debt; partial coverage; prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppRetirement.rule_CPP_46_2, and_assoc]

end rule_CPP_46_2

namespace rule_CPP_46_3

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppRetirement.rule_CPP_46_3.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppRetirement.rule_CPP_46_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Retirement pension becomes payable after Dec 31, 1986 and before Jan 1, 2011" = true ∧
    x.premise "Commences in a month other than the month contributor reaches age 65" = true ∧
    x.defeats "46(4)" = false ∧
    x.defeats "46(6)" = false ∧
    x.defeats "46(5)" = false ∧
    x.candidate "Actuarial adjustment factor (1987-2010): subject to ss. 46(4)-(6), a retirement pension commencing after Dec 31, 1986 and before Jan 1, 2011 in a month other than the month the contributor reaches age 65 is adjusted by a factor fixed by the Minister on Chief Actuary advice reflecting the interval from age 65 (deemed never to exceed 5 years). Ministerial factor is a named gap (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppRetirement.rule_CPP_46_3, and_assoc]

end rule_CPP_46_3

namespace rule_CPP_46_3_1

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppRetirement.rule_CPP_46_3_1.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppRetirement.rule_CPP_46_3_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Retirement pension becomes payable after Dec 31, 2010" = true ∧
    x.premise "Commences in a month other than the month contributor reaches age 65" = true ∧
    x.defeats "46(4)" = false ∧
    x.defeats "46(6)" = false ∧
    x.defeats "46(5)" = false ∧
    x.candidate "Actuarial adjustment factor (post-2010): subject to ss. 46(4)-(6), a retirement pension becoming payable after Dec 31, 2010 commencing in a month other than age 65 equals the s. 46(1)/(2) basic monthly amount multiplied by the adjustment factor fixed by regulations under s. 46(7) (early reduction / late enhancement, interval deemed <=5 years). Typed formula computes basicMonthlyAmount x adjustmentFactor (regulatory factor under s. 46(7) is a named gap; prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppRetirement.rule_CPP_46_3_1, and_assoc]

end rule_CPP_46_3_1

namespace rule_CPP_46_4

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppRetirement.rule_CPP_46_4.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppRetirement.rule_CPP_46_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Subject to subsection 46(5)" = true ∧
    x.premise "Division under s. 55 or 55.1 increases a retirement pension that was already payable" = true ∧
    x.defeats "46(5)" = false ∧
    x.defeats "46(3.1)" = false ∧
    x.defeats "46(3)" = false ∧
    x.candidate "Blended adjustment factor on post-commencement credit split increase: subject to s. 46(5) (named gap), if a s. 55/55.1 division (cpp-adjustments-admin, named gap) increases an already-payable retirement pension, the new adjustment factor is [(F1 x P1) + (F2 x E)] / P2 (where F2 is capped at 1) instead of the s. 46(3)/(3.1) factor (prose formula debt: Expr lacks division by variable P2; prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppRetirement.rule_CPP_46_4, and_assoc]

end rule_CPP_46_4

namespace rule_CPP_46_6

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppRetirement.rule_CPP_46_6.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppRetirement.rule_CPP_46_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Division under s. 55 or 55.1 takes place after age 65 and before commencement of the retirement pension" = true ∧
    x.defeats "46(3.1)" = false ∧
    x.defeats "46(3)" = false ∧
    x.candidate "Upward adjustment limit for credit split after age 65 before commencement: if a s. 55/55.1 division occurs after age 65 and before pension commencement, the upward adjustment factor on the division-attributable increase is based only on the interval between the division and commencement (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppRetirement.rule_CPP_46_6, and_assoc]

end rule_CPP_46_6

namespace rule_CPP_46_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppRetirement.rule_CPP_46_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.invoked "Actuarial adjustment factor regulations & 5-year cap: for s. 46(3.1), the Governor in Council may make regulations fixing adjustment factors reflecting the time interval from age 65, BUT the time interval is deemed never to exceed 5 years (60 months: ages 60 to 70). Regulatory factors (-0.6%/mo early, +0.7%/mo late) are named gaps." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppRetirement.rule_CPP_46_7, and_assoc]

end rule_CPP_46_7

namespace rule_CPP_46_8

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppRetirement.rule_CPP_46_8.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppRetirement.rule_CPP_46_8 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.premise "Minister of Finance recommends making or repealing the regulations" = true ∧
    x.premise "At least 2/3 of included provinces having at least 2/3 of the total population of included provinces signify consent" = true ∧
    x.defeats "46(7)" = false ∧
    x.candidate "Federal-provincial consent gate for s. 46(7) regulations: the Governor in Council may make or repeal s. 46(7) adjustment-factor regulations ONLY on the Minister of Finance's recommendation and with consent of at least 2/3 of the included provinces (s. 114(1), named gap) representing at least 2/3 of the population of all included provinces (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppRetirement.rule_CPP_46_8, and_assoc]

end rule_CPP_46_8

namespace rule_CPP_47

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppRetirement.rule_CPP_47.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppRetirement.rule_CPP_47 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Retirement pension commences with a month before January 1976" = true ∧
    x.candidate "Average monthly pensionable earnings (pre-1976): for a retirement pension commencing before January 1976, equals total pensionable earnings divided by the basic number of contributory months (s. 42(1), named gap; prose formula debt: variable divisor; prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppRetirement.rule_CPP_47, and_assoc]

end rule_CPP_47

namespace rule_CPP_48_1

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppRetirement.rule_CPP_48_1.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppRetirement.rule_CPP_48_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Retirement pension commences with a month after December 1975" = true ∧
    x.defeats "48(2)" = false ∧
    x.defeats "48(3) and (4)" = false ∧
    x.candidate "Average monthly pensionable earnings (post-1975 base CPP): subject to ss. 48(2)-(4) (child-rearing and general drop-outs), equals total pensionable earnings (s. 50) divided by the greater of total months in the contributory period (s. 49) and the basic number of contributory months (s. 42(1), named gap). Prose formula debt (Expr lacks variable division; prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppRetirement.rule_CPP_48_1, and_assoc]

end rule_CPP_48_1

namespace rule_CPP_48_2

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppRetirement.rule_CPP_48_2.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppRetirement.rule_CPP_48_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Benefit payable for a month commencing on or after Jan 1, 1978" = true ∧
    x.premise "Contributor was a family allowance recipient with earnings below average monthly pensionable earnings" = true ∧
    x.premise "Deduction cannot reduce the contributory period below the basic number of contributory months (subject to subparas. (i)-(ii) exceptions)" = true ∧
    x.invoked "Child-rearing drop-out (base CPP): in calculating post-1977 average monthly pensionable earnings under s. 48(1), low-earning months during which the contributor was a family allowance / child-benefit recipient (s. 42(1), named gap) for a child under 7 may be deducted from the contributory period and corresponding earnings removed, provided the deduction does not reduce the contributory period below the basic number of contributory months (s. 42(1), named gap, subject to disability/death/survivor exceptions in subparas. (i)-(ii)). Detailed drop-out rules belong to cpp-adjustments-admin (partial coverage; prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppRetirement.rule_CPP_48_2, and_assoc]

end rule_CPP_48_2

namespace rule_CPP_48p1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppRetirement.rule_CPP_48p1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "First additional monthly pensionable earnings (CPP enhancement tier 1): (a) if first additional contributory period <= 480 months, total first additional pensionable earnings divided by 480; (b) if > 480 months, aggregate of the 480 highest monthly first additional pensionable earnings divided by 480. Typed formula computes (1/480) x best480FirstAddPE." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppRetirement.rule_CPP_48p1, and_assoc]

end rule_CPP_48p1

namespace rule_CPP_48p2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppRetirement.rule_CPP_48p2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Second additional monthly pensionable earnings (CPP enhancement tier 2): (a) if second additional contributory period <= 480 months, total second additional pensionable earnings divided by 480; (b) if > 480 months, aggregate of the 480 highest monthly second additional pensionable earnings divided by 480. Typed formula computes (1/480) x best480SecondAddPE." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppRetirement.rule_CPP_48p2, and_assoc]

end rule_CPP_48p2

namespace rule_CPP_49

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppRetirement.rule_CPP_49 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Base contributory period: starts the later of January 1, 1966 and reaching age 18, and ends (for post-1986 retirement pensions, para. (b)) with the earliest of the month before reaching age 70, the month of death, or the month before the retirement pension commences (excluding disability-pension and child-rearing drop-out months under paras. (c)-(d); basic exemption in cpp-contributions is a named gap; partial coverage)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppRetirement.rule_CPP_49, and_assoc]

end rule_CPP_49

namespace rule_CPP_49p1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppRetirement.rule_CPP_49p1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "First additional contributory period: starts the later of January 1, 2019 and reaching age 18, and ends with the earliest of (a) the month before reaching age 70, (b) the month of death, and (c) the month before the retirement pension commences." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppRetirement.rule_CPP_49p1, and_assoc]

end rule_CPP_49p1

namespace rule_CPP_49p2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppRetirement.rule_CPP_49p2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Second additional contributory period: starts the later of January 1, 2024 and reaching age 18, and ends with the earliest of (a) the month before reaching age 70, (b) the month of death, and (c) the month before the retirement pension commences." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppRetirement.rule_CPP_49p2, and_assoc]

end rule_CPP_49p2

namespace rule_CPP_50

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppRetirement.rule_CPP_50 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Total pensionable earnings (base CPP): total for all months in the contributor's contributory period (s. 49) of monthly pensionable earnings calculated under section 51." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppRetirement.rule_CPP_50, and_assoc]

end rule_CPP_50

namespace rule_CPP_50p1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppRetirement.rule_CPP_50p1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Total first additional pensionable earnings: total for all months in the contributor's first additional contributory period (s. 49.1) of monthly first additional pensionable earnings calculated under section 51." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppRetirement.rule_CPP_50p1, and_assoc]

end rule_CPP_50p1

namespace rule_CPP_50p2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppRetirement.rule_CPP_50p2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Total second additional pensionable earnings: total for all months in the contributor's second additional contributory period (s. 49.2) of monthly second additional pensionable earnings calculated under section 51." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppRetirement.rule_CPP_50p2, and_assoc]

end rule_CPP_50p2

namespace rule_CPP_51_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppRetirement.rule_CPP_51_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Monthly pensionable earnings (base, first additional, and second additional): determined by the formula A x B, where A is deemed monthly contributory earnings (ss. 52, 52.1, 52.2, named gaps) and B is the YMPE wage-indexing ratio (5-year average YMPE / month's year YMPE, s. 43.1 MPEA & cpp-contributions, named gaps). Disability drop-in branches in A(b)/(c) (ss. 51.1/51.2) and post-age-60 disability branch in B(a) are named gaps (partial coverage). Typed formula computes deemedEarnings x ympeRatio." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppRetirement.rule_CPP_51_1, and_assoc]

end rule_CPP_51_1

namespace rule_CPP_60_1

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppRetirement.rule_CPP_60_1.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppRetirement.rule_CPP_60_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any person claiming a CPP benefit" = true ∧
    x.premise "An application for the benefit has been made by or on behalf of the person" = true ∧
    x.premise "Payment of the benefit has been approved under the Act" = true ∧
    x.defeats "44(1)" = false ∧
    x.candidate "Application and approval gate: no benefit is payable under the Act unless an application has been made by or on behalf of the person and payment of the benefit has been approved under the Act (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppRetirement.rule_CPP_60_1, and_assoc]

end rule_CPP_60_1

namespace rule_CPP_60_2

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppRetirement.rule_CPP_60_2.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppRetirement.rule_CPP_60_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the estate, representative, heir, or prescribed person of a deceased contributor" = true ∧
    x.premise "Subject to subsections 60(2.1) and (2.2)" = true ∧
    x.premise "Benefit is not a death benefit and deceased would have been entitled to payment prior to death on approval of an application" = true ∧
    x.premise "Application made within 12 months after the contributor's death by the estate, representative, heir, or prescribed person" = true ∧
    x.defeats "60(2.1) and (2.2)" = false ∧
    x.invoked "Estate post-death application: notwithstanding anything in the Act, subject to ss. 60(2.1)-(2.2) (named gaps), an application for a non-death benefit payable to a deceased contributor who would have been entitled prior to death may be approved only if made within 12 months after death (prescribed persons under CPP Regulations are a named gap; prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppRetirement.rule_CPP_60_2, and_assoc]

end rule_CPP_60_2

namespace rule_CPP_65_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppRetirement.rule_CPP_65_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any person" = true ∧
    x.performed "Non-assignability of CPP benefits: a benefit shall not be assigned, charged, attached, anticipated, or given as security, and any purported transaction is void (exceptions for pension sharing under s. 65.1 and provincial/municipal assistance or approved disability income program repayments under s. 65(2)-(3) belong to cpp-adjustments-admin, named gaps)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppRetirement.rule_CPP_65_1, and_assoc]

end rule_CPP_65_1

namespace rule_CPP_66p1_1

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppRetirement.rule_CPP_66p1_1.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppRetirement.rule_CPP_66p1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a beneficiary" = true ∧
    x.premise "Request is made in prescribed manner and within the prescribed time interval after payment has commenced" = true ∧
    x.invoked "Request to cancel benefit: a beneficiary may, in prescribed manner and within the prescribed time interval (CPP Regulations: 6 months, named gap) after payment commences, request cancellation of that benefit (ss. 66.1(1.1)-(2) are named gaps; prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppRetirement.rule_CPP_66p1_1, and_assoc]

end rule_CPP_66p1_1

namespace rule_CPP_67_1

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppRetirement.rule_CPP_67_1.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppRetirement.rule_CPP_67_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Retirement pension commences before January 1, 1987" = true ∧
    x.premise "Applicant is not an estate, has reached age 65, and payment is approved" = true ∧
    x.defeats "62" = false ∧
    x.candidate "Commencement of retirement pension (pre-1987): subject to s. 62 (named gap), for non-estate applicants reaching age 65 before Jan 1, 1987, payable monthly commencing with the latest of age 65 month, 11th month before application, or post-work/specified month (partial coverage; prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppRetirement.rule_CPP_67_1, and_assoc]

end rule_CPP_67_1

namespace rule_CPP_67_2

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppRetirement.rule_CPP_67_2.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppRetirement.rule_CPP_67_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Retirement pension commences on or after January 1, 1987 (and before January 1, 2012)" = true ∧
    x.premise "Applicant is not an estate and payment is approved" = true ∧
    x.defeats "62" = false ∧
    x.candidate "Commencement of retirement pension (1987-2011): subject to s. 62 (named gap), for non-estate applicants on/after Jan 1, 1987 (and before Jan 1, 2012), payable monthly commencing with the latest of age 60 month, month after application (if under 70), month after wholly/substantially ceasing work (if under 65), or 12th month preceding the month following application (if over 70, i.e. 11 months retroactive) / applicant-specified month (partial coverage; prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppRetirement.rule_CPP_67_2, and_assoc]

end rule_CPP_67_2

namespace rule_CPP_67_3_1

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppRetirement.rule_CPP_67_3_1.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppRetirement.rule_CPP_67_3_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Retirement pension commences on or after January 1, 2012" = true ∧
    x.premise "Applicant is not an estate and payment is approved" = true ∧
    x.defeats "62" = false ∧
    x.candidate "Commencement of retirement pension (on/after Jan 1, 2012): subject to s. 62 (named gap), for non-estate applicants, payable monthly commencing with the latest of (a) the month of reaching age 60, (b) the month following receipt of application if under age 65 (no work-cessation test), (c) the 11th month preceding receipt of application if age 65 or older (up to 11 months retroactive, but in no case earlier than the month of reaching age 65), and (d) the month chosen by the applicant in their application. Bilingual gap: EN tests age 65 'when they applied' whereas FR tests 'au moment de la réception' / 'avant la réception' (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppRetirement.rule_CPP_67_3_1, and_assoc]

end rule_CPP_67_3_1

namespace rule_CPP_67_4

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppRetirement.rule_CPP_67_4.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppRetirement.rule_CPP_67_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Disability pension ceased due to reversal or cessation of disability" = true ∧
    x.premise "Person applies for retirement pension within 90 days of notification (or Minister-extended period)" = true ∧
    x.candidate "Deemed retirement application when disability pension ceases: where a disability pension ceases (decision reversed or ceased to be disabled) and the person applies for a retirement pension within 90 days of notification (or longer period allowed by the Minister, discretionary named gap), the retirement application is deemed received in the latest of the disability application month, last disability payment month, or the month before the month in which the contributor reached age 60 (partial coverage; prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppRetirement.rule_CPP_67_4, and_assoc]

end rule_CPP_67_4

namespace rule_CPP_68

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppRetirement.rule_CPP_68 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.defeats "this Act" = false ∧
    x.performed "Duration of retirement pension payment: subject to the Act, a retirement pension shall continue to be paid during the lifetime of the beneficiary and shall cease with the payment for the month in which the beneficiary dies." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppRetirement.rule_CPP_68, and_assoc]

end rule_CPP_68

end CaLaw.Semantics.NextOtherCppRetirement
