import CaLaw.Rules.CppSurvivorDeathAmounts
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherCppSurvivorDeathAmounts
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_CPP_46_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_46_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the person receives a retirement pension and a survivor's pension under this Act" = true ∧
    x.premise "the survivor's pension is at that time reduced from its full amount under subsection 58(2)" = true ∧
    x.premise "a downward adjustment factor results at that time from subsection 46(3), (3.1) or (4)" = true ∧
    x.premise "no agreement under section 80 provides otherwise" = true ∧
    x.defeats "80" = false ∧
    x.candidate "Where a person receives both a retirement pension and a survivor's pension under the Act and the survivor's pension is reduced from its full amount under s. 58(2), any downward adjustment factor under s. 46(3), (3.1) or (4) applies not to the whole basic monthly retirement pension but only to the amount remaining after subtracting the survivor's pension reduction multiplied by the ratio of the Pension Index for the year the retirement pension started to the Pension Index for the year of the reduction, unless an agreement under s. 80 provides otherwise. The formula gives that remaining amount, the base the adjustment factor is applied to, floored at zero (\"the amount remaining when\"). Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_46_5, and_assoc]

end rule_CPP_46_5

namespace rule_CPP_57_1_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_57_1_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a death benefit is payable to the estate or succession of the contributor" = true ∧
    x.premise "the contributor's death occurs before January 1, 2019" = true ∧
    x.candidate "Where the contributor dies before 1 January 2019, the death benefit payable to the estate or succession is a lump sum equal to the lesser of six times the contributor's retirement pension calculated under s. 57(2) and ten per cent of the Year's Maximum Pensionable Earnings for the year of death. For deaths after 31 December 1997, s. 57(1.1) caps it at $2,500 (CPP-57-1.1). Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_57_1_A, and_assoc]

end rule_CPP_57_1_A

namespace rule_CPP_57_1_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_57_1_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a death benefit is payable to the estate or succession of the contributor" = true ∧
    x.premise "the contributor's death occurs after December 31, 2018" = true ∧
    x.candidate "Where the contributor dies after 31 December 2018, the death benefit payable to the estate or succession is a lump sum of $2,500, unless s. 57(1.2) gives $5,000. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_57_1_B, and_assoc]

end rule_CPP_57_1_B

namespace rule_CPP_57_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_57_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the death benefit is calculated under paragraph 57(1)(a)" = true ∧
    x.premise "the contributor's death occurs after December 31, 1997" = true ∧
    x.candidate "Despite s. 57(1)(a), where the contributor's death occurs after 31 December 1997, the lump sum under s. 57(1)(a) shall not exceed $2,500. The formula caps the s. 57(1)(a) amount at $2,500. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_57_1_1, and_assoc]

end rule_CPP_57_1_1

namespace rule_CPP_57_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_57_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the contributor's death occurs after December 31, 2024" = true ∧
    x.premise "a death benefit is payable to the contributor's estate or succession under paragraph 44(1)(c)" = true ∧
    x.premise "the contributor has not received a retirement pension or a disability pension under this Act or under a provincial pension plan" = true ∧
    x.premise "no survivor's pension is payable under paragraph 44(1)(d) as a result of the contributor's death" = true ∧
    x.candidate "Despite s. 57(1), the death benefit payable to the estate or succession is a lump sum of $5,000 where the contributor dies after 31 December 2024, a death benefit is payable under s. 44(1)(c), the contributor received no retirement or disability pension under the Act or a provincial pension plan, and no survivor's pension is payable under s. 44(1)(d) because of the death. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_57_1_2, and_assoc]

end rule_CPP_57_1_2

namespace rule_CPP_57_2_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_57_2_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the contributor died before January 1, 1987" = true ∧
    x.premise "a retirement pension was payable to the contributor for the month in which the contributor died" = true ∧
    x.premise "the ratio applies only where the contributor's contributory period ended before January 1976; otherwise it is 1" = true ∧
    x.candidate "For s. 57(1)(a), where the contributor died before 1 January 1987 with a retirement pension payable for the month of death, the contributor's retirement pension is that month's pension; where the contributory period ended before January 1976 it is multiplied by the ratio of the basic number of contributory months to the months in the contributory period. The formula multiplies the month's pension by that ratio, which is 1 when the period did not end before January 1976. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_57_2_A, and_assoc]

end rule_CPP_57_2_A

namespace rule_CPP_57_2_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_57_2_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the contributor died before January 1, 1987" = true ∧
    x.premise "no retirement pension was payable to the contributor for the month in which the contributor died" = true ∧
    x.premise "average monthly pensionable earnings are calculated under sections 46 to 53 as modified by subparagraphs 57(2)(b)(i) to (iii)" = true ∧
    x.defeats "46(3)" = false ∧
    x.defeats "46(3.1)" = false ∧
    x.defeats "46(4)" = false ∧
    x.defeats "46(5)" = false ∧
    x.defeats "46(6)" = false ∧
    x.defeats "47" = false ∧
    x.defeats "48(2)" = false ∧
    x.defeats "48(3)" = false ∧
    x.defeats "48(4)" = false ∧
    x.candidate "For s. 57(1)(a), where the contributor died before 1 January 1987 with no retirement pension payable for the month of death, the contributor's retirement pension is twenty-five per cent of average monthly pensionable earnings calculated under ss. 46 to 53, with ss. 46(3) to (6) and 47 not applying, s. 48(1) read as total pensionable earnings divided by the months in the contributory period, and s. 51 read by reference to the year of death. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_57_2_B, and_assoc]

end rule_CPP_57_2_B

namespace rule_CPP_57_2_C_i

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_57_2_C_i x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the contributor died on or after January 1, 1987" = true ∧
    x.premise "a retirement pension was not payable for the month in which the contributor died" = true ∧
    x.candidate "For s. 57(1)(a), where the contributor died on or after 1 January 1987 with no retirement pension payable for the month of death, the contributor's retirement pension is twenty-five per cent of average monthly pensionable earnings calculated under s. 57(3). Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_57_2_C_i, and_assoc]

end rule_CPP_57_2_C_i

namespace rule_CPP_57_2_C_ii

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_57_2_C_ii x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the contributor died on or after January 1, 1987" = true ∧
    x.premise "a retirement pension was payable for the month in which the contributor died" = true ∧
    x.premise "where the retirement pension first became payable before 1974, the Pension Index for that year is taken as if not limited to 1.02 times the preceding year's" = true ∧
    x.candidate "For s. 57(1)(a), where the contributor died on or after 1 January 1987 with a retirement pension payable for the month of death, the contributor's retirement pension is twenty-five per cent of average monthly pensionable earnings under s. 57(3), multiplied by the ratio of the Pension Index for the year of that month to the Pension Index for the year the retirement pension first became payable (for a pension first payable before 1974, the earlier Index is taken without the 1.02 limitation of former s. 43.1(2)(a), R.S.C. 1970, c. C-5). Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_57_2_C_ii, and_assoc]

end rule_CPP_57_2_C_ii

namespace rule_CPP_57_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_57_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the divisor is the total number of months in the contributory period or thirty-six, whichever is greater" = true ∧
    x.premise "where a retirement pension was payable for the month of death, section 51 applies" = true ∧
    x.premise "where no retirement pension was payable for the month of death, section 51 applies read by reference to the year of death" = true ∧
    x.defeats "48(2)" = false ∧
    x.defeats "48(3)" = false ∧
    x.defeats "48(4)" = false ∧
    x.candidate "Subject to s. 48(2), (3) and (4), for s. 57(2)(c) the contributor's average monthly pensionable earnings are total pensionable earnings divided by the greater of the months in the contributory period and thirty-six, with s. 51 applying, read by reference to the year of death where no retirement pension was payable for the month of death. Prose formula debt: the core expression language has no division by a variable, so the quotient is not typed. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_57_3, and_assoc]

end rule_CPP_57_3

namespace rule_CPP_58_1_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_1_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the survivor has not reached 65 years of age" = true ∧
    x.premise "no retirement pension is payable to the survivor under this Act or a provincial pension plan" = true ∧
    x.premise "the month is before January 2019" = true ∧
    x.premise "monthsUnder45 is the total of the months counted by each reduction that applies: the months by which the survivor's age was less than forty-five years at the contributor's death, unless the survivor was then a survivor with dependent children or is disabled; and, on later ceasing to be a survivor with dependent children (and not then disabled) or ceasing to be disabled (and not then a survivor with dependent children), the months by which the survivor's age at that time is less than forty-five years" = true ∧
    x.defeats "this section" = false ∧
    x.candidate "Subject to s. 58, for a month before January 2019, the basic monthly survivor's pension of a survivor under 65 to whom no retirement pension is payable under the Act or a provincial pension plan is the flat rate benefit (s. 58(1.1)) plus 37.5% of the contributor's retirement pension (the aggregate of the s. 58(3), (3.1) and (3.4) portions), reduced by 1/120 for each month by which the survivor's age at the contributor's death was under forty-five years (unless the survivor was a survivor with dependent children at the death, or is disabled), and reduced the same way, at the age then reached, when the survivor later ceases to be a survivor with dependent children (not then disabled) or ceases to be disabled (not then a survivor with dependent children). The reduction words continue paragraph (a) itself (a ContinuedParagraph in the XML, after subparagraph (ii) and before (iii) and (iv)), so the encoding reduces the whole basic monthly amount, flat rate included. The formula takes monthsUnder45 as the total of the months counted by each reduction that applies (\"and reduced\"), zero where none applies: the cumulative reading, chosen over reading the later reduction as displacing the first. A single reduction (for example on ceasing to be a survivor with dependent children before age 35) or the two reductions together can pass 120 months; the reduced amount is floored at zero, on the reading that a reduction cannot take the amount below nil (the text has no express floor words). Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_1_A, and_assoc]

end rule_CPP_58_1_A

namespace rule_CPP_58_1_A_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_1_A_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the survivor has not reached 65 years of age" = true ∧
    x.premise "no retirement pension is payable to the survivor under this Act or a provincial pension plan" = true ∧
    x.premise "the month is after December 2018" = true ∧
    x.defeats "this section" = false ∧
    x.candidate "Subject to s. 58, for a month after December 2018, the basic monthly survivor's pension of a survivor under 65 to whom no retirement pension is payable under the Act or a provincial pension plan is the flat rate benefit plus 37.5% of the aggregate of the s. 58(3), (3.1) and (3.4) portions of the contributor's retirement pension, with no age reduction. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_1_A_1, and_assoc]

end rule_CPP_58_1_A_1

namespace rule_CPP_58_1_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_1_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the survivor has reached 65 years of age" = true ∧
    x.premise "no retirement pension is payable to the survivor under this Act or a provincial pension plan" = true ∧
    x.defeats "this section" = false ∧
    x.candidate "Subject to s. 58, the basic monthly survivor's pension of a survivor who has reached 65 and to whom no retirement pension is payable under the Act or a provincial pension plan is 60% of the aggregate of the s. 58(3), (3.1) and (3.4) portions of the contributor's retirement pension. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_1_B, and_assoc]

end rule_CPP_58_1_B

namespace rule_CPP_58_1_1_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_1_1_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the year is 1986" = true ∧
    x.candidate "The flat rate benefit referred to in s. 58(1)(a)(i) and (a.1)(i) is, in 1986, ninety-one dollars and six cents." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_1_1_A, and_assoc]

end rule_CPP_58_1_1_A

namespace rule_CPP_58_1_1_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_1_1_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the year is 1987 or a subsequent year" = true ∧
    x.candidate "In 1987 or a later year, the flat rate benefit is the flat rate benefit that would have been payable for a month in the preceding year, multiplied by the ratio of the Pension Index for the year in which the flat rate benefit commences to be payable to the Pension Index for the preceding year. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_1_1_B, and_assoc]

end rule_CPP_58_1_1_B

namespace rule_CPP_58_2_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_2_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a survivor's pension under this Act and a retirement pension under this Act or a provincial pension plan are payable to the survivor" = true ∧
    x.premise "the survivor has not reached sixty-five years of age" = true ∧
    x.premise "the survivor's retirement pension commences to be payable after December 31, 1997" = true ∧
    x.premise "postRetirementDisabilityBenefit is zero unless a post-retirement disability benefit is payable to the survivor" = true ∧
    x.premise "the survivor's own portions are calculated under paragraphs 46(1)(a), (b) and (c) without regard to subsections 46(3) to (6) or (3.1) to (6), and adjusted in accordance with subsection 45(2)" = true ∧
    x.candidate "Where a survivor's pension under the Act and a retirement pension under the Act or a provincial pension plan are both payable to a survivor under 65 whose retirement pension commences after 31 December 1997, the basic monthly survivor's pension is the aggregate of: (i) the flat rate benefit (or, if a post-retirement disability benefit is payable, the greater of the two) plus the lesser of C - D on the base portion (C is 37.5% of the s. 58(3) portion, D the lesser of 40% of C and 40% of the survivor's own base portion under s. 46(1)(a)) and the amount that brings the survivor's own base portion up to a benefit of 25% of 1/12 of the survivor's Maximum Pensionable Earnings Average; (ii) C - D on the first additional portion (s. 58(3.1); s. 46(1)(b)); and (iii) C - D on the second additional portion (s. 58(3.4); s. 46(1)(c)). The survivor's own portions are taken without s. 46(3) to (6) (or (3.1) to (6)) and adjusted under s. 45(2); the Maximum Pensionable Earnings Average is for the later of the year the survivor first became qualified (s. 58(9)) and the year the retirement pension commenced, adjusted under s. 45(2). The post-retirement disability benefit input is zero where none is payable. The text's \"an amount that, when added to\" X \"is equal to\" Y is encoded as the excess of Y over X (nil where X is the larger), on the reading that an amount payable is not negative; the text has no express floor words. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_2_A, and_assoc]

end rule_CPP_58_2_A

namespace rule_CPP_58_2_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_2_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a survivor's pension under this Act and a retirement pension under this Act or a provincial pension plan are payable to the survivor" = true ∧
    x.premise "the survivor has not reached sixty-five years of age" = true ∧
    x.premise "the survivor's retirement pension commences to be payable before January 1, 1998" = true ∧
    x.candidate "Where both pensions are payable to a survivor under 65 whose retirement pension commences before 1 January 1998, the basic monthly survivor's pension is the flat rate benefit plus the lesser of 37.5% of the s. 58(3) portion and the amount that brings the survivor's retirement pension (without s. 46(3) to (6), adjusted under s. 45(2)) up to a benefit of 25% of 1/12 of the average of the Year's Maximum Pensionable Earnings for the later of the year the survivor first became qualified and the year the retirement pension commenced and the two preceding years, adjusted under s. 45(2). The text's \"an amount that, when added to\" X \"is equal to\" Y is encoded as the excess of Y over X (nil where X is the larger), on the reading that an amount payable is not negative; the text has no express floor words. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_2_B, and_assoc]

end rule_CPP_58_2_B

namespace rule_CPP_58_2_C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_2_C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a survivor's pension under this Act and a retirement pension under this Act or a provincial pension plan are payable to the survivor" = true ∧
    x.premise "the survivor has reached 65 years of age" = true ∧
    x.premise "the survivor was born after December 31, 1932" = true ∧
    x.premise "the survivor's retirement pension commences to be payable after December 31, 1997" = true ∧
    x.candidate "Where both pensions are payable to a survivor who has reached 65, was born after 31 December 1932 and whose retirement pension commences after 31 December 1997, the basic monthly survivor's pension is the aggregate of: (i) the lesser of A - B on the base portion (A is 60% of the s. 58(3) portion, B the lesser of 40% of A and 40% of the survivor's own base portion) and the amount that brings the survivor's own base portion up to a benefit of 25% of 1/12 of the survivor's Maximum Pensionable Earnings Average; (ii) A - B on the first additional portion; and (iii) A - B on the second additional portion, the survivor's own portions and the average taken as in s. 58(2)(a). The text's \"an amount that, when added to\" X \"is equal to\" Y is encoded as the excess of Y over X (nil where X is the larger), on the reading that an amount payable is not negative; the text has no express floor words. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_2_C, and_assoc]

end rule_CPP_58_2_C

namespace rule_CPP_58_2_D

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_2_D x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a survivor's pension under this Act and a retirement pension under this Act or a provincial pension plan are payable to the survivor" = true ∧
    x.premise "none of paragraphs 58(2)(a) to (c) applies" = true ∧
    x.premise "the survivor's own base portion is calculated under paragraph 46(1)(a) without regard to subsections 46(3) to (6), and adjusted in accordance with subsection 45(2)" = true ∧
    x.candidate "In any other case where both pensions are payable, the basic monthly survivor's pension is the aggregate of the lesser of 60% of the s. 58(3) portion and the amount that brings the survivor's own base portion up to a benefit of 25% of 1/12 of the average of the Year's Maximum Pensionable Earnings for the later of the year the survivor first became qualified and the year the retirement pension commenced and the two preceding years; 60% of the s. 58(3.1) portion; and 60% of the s. 58(3.4) portion. The text's \"an amount that, when added to\" X \"is equal to\" Y is encoded as the excess of Y over X (nil where X is the larger), on the reading that an amount payable is not negative; the text has no express floor words. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_2_D, and_assoc]

end rule_CPP_58_2_D

namespace rule_CPP_58_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the month is a month commencing with the month in which one of the events in paragraphs 58(3)(a) to (e) occurred" = true ∧
    x.premise "the ratio is the Pension Index for the year that includes that month over the Pension Index for the year in which the contributor died" = true ∧
    x.candidate "The portion of the contributor's retirement pension used for s. 58(1) and (2) is the amount under s. 57(2)(a), (b) or (c), multiplied, for months commencing with the month in which one of the events in paragraphs (a) to (e) occurs (a disability arising after the death; the survivor reaching 65; the survivor's pension or the survivor's retirement pension commencing, whichever is the later; the pension becoming payable in other circumstances; or an adjustment after a division of unadjusted pensionable earnings), by the ratio of the Pension Index for the year including that month to the Pension Index for the year the contributor died (s. 58(4) for deaths before 1974). Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_3, and_assoc]

end rule_CPP_58_3

namespace rule_CPP_58_3_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_3_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the month is a month commencing with the month in which one of the events in paragraphs 58(3)(a) to (e) occurred" = true ∧
    x.candidate "The first additional portion of the contributor's retirement pension used for s. 58(1) and (2) is the s. 58(3.2) amount, multiplied, for months from the month of an event in s. 58(3)(a) to (e), by the ratio of the Pension Index for the year including that month to the Pension Index for the year the contributor died. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_3_1, and_assoc]

end rule_CPP_58_3_1

namespace rule_CPP_58_3_2_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_3_2_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a retirement pension was not payable for the month in which the contributor died" = true ∧
    x.candidate "For s. 58(3.1), where no retirement pension was payable for the month the contributor died, the amount is 8.33% of the contributor's first additional monthly pensionable earnings (s. 58(3.3)). Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_3_2_A, and_assoc]

end rule_CPP_58_3_2_A

namespace rule_CPP_58_3_2_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_3_2_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a retirement pension was payable for the month in which the contributor died" = true ∧
    x.candidate "For s. 58(3.1), where a retirement pension was payable for the month the contributor died, the amount is 8.33% of the first additional monthly pensionable earnings multiplied by the ratio of the Pension Index for the year including that month to the Pension Index for the year the retirement pension first became payable. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_3_2_B, and_assoc]

end rule_CPP_58_3_2_B

namespace rule_CPP_58_3_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_3_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "where a retirement pension was payable for the month of death, section 51 applies" = true ∧
    x.premise "where none was payable, section 51 applies read by reference to the year in which the contributor died" = true ∧
    x.candidate "For s. 58(3.2), the contributor's first additional monthly pensionable earnings are calculated under s. 48.1, with s. 51 applying, read by reference to the year of death where no retirement pension was payable for the month of death. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_3_3, and_assoc]

end rule_CPP_58_3_3

namespace rule_CPP_58_3_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_3_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the month is a month commencing with the month in which one of the events in paragraphs 58(3)(a) to (e) occurred" = true ∧
    x.candidate "The second additional portion of the contributor's retirement pension used for s. 58(1) and (2) is the s. 58(3.5) amount, multiplied, for months from the month of an event in s. 58(3)(a) to (e), by the ratio of the Pension Index for the year including that month to the Pension Index for the year the contributor died. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_3_4, and_assoc]

end rule_CPP_58_3_4

namespace rule_CPP_58_3_5_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_3_5_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a retirement pension was not payable for the month in which the contributor died" = true ∧
    x.candidate "For s. 58(3.4), where no retirement pension was payable for the month the contributor died, the amount is 33.33% of the contributor's second additional monthly pensionable earnings (s. 58(3.6)). Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_3_5_A, and_assoc]

end rule_CPP_58_3_5_A

namespace rule_CPP_58_3_5_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_3_5_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a retirement pension was payable for the month in which the contributor died" = true ∧
    x.candidate "For s. 58(3.4), where a retirement pension was payable for the month the contributor died, the amount is 33.33% of the second additional monthly pensionable earnings multiplied by the ratio of the Pension Index for the year including that month to the Pension Index for the year the retirement pension first became payable. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_3_5_B, and_assoc]

end rule_CPP_58_3_5_B

namespace rule_CPP_58_3_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_3_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "where a retirement pension was payable for the month of death, section 51 applies" = true ∧
    x.premise "where none was payable, section 51 applies read by reference to the year in which the contributor died" = true ∧
    x.candidate "For s. 58(3.5), the contributor's second additional monthly pensionable earnings are calculated under s. 48.2, with s. 51 applying, read by reference to the year of death where no retirement pension was payable for the month of death. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_3_6, and_assoc]

end rule_CPP_58_3_6

namespace rule_CPP_58_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the survivor's pension commences with a month in a year after 1973" = true ∧
    x.premise "the contributor died prior to 1974" = true ∧
    x.candidate "For a survivor's pension under s. 58(3) commencing with a month in a year after 1973 for a contributor who died before 1974, the Pension Index ratio is calculated as if the Pension Index for the year of death had not been limited to 1.02 times the preceding year's Index under former s. 43.1(2)(a), R.S.C. 1970, c. C-5. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_4, and_assoc]

end rule_CPP_58_4

namespace rule_CPP_58_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the calculation is for subsection 58(2)" = true ∧
    x.premise "the survivor's retirement pension is payable under a provincial pension plan" = true ∧
    x.candidate "For s. 58(2), the survivor's monthly retirement pension is calculated without regard to any provision of the provincial pension plan that reduces the pensions of contributors who have reached sixty-five or bars their payment by reason of employment earnings." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_5, and_assoc]

end rule_CPP_58_5

namespace rule_CPP_58_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a survivor's pension under this Act and a disability pension under this Act are payable to the survivor" = true ∧
    x.premise "the date of death of the contributor or the date on which the survivor is deemed to have become disabled is after December 31, 1997" = true ∧
    x.premise "survivorPension is the survivor's pension for a month in the year in which the survivor's pension or the disability pension commenced to be payable, whichever is the later" = true ∧
    x.premise "the Maximum Pensionable Earnings Average is for the later of the year the survivor first became qualified and the year the disability pension commenced, adjusted in accordance with subsection 45(2)" = true ∧
    x.defeats "58(6.1)" = false ∧
    x.candidate "Subject to s. 58(6.1), where a survivor's pension and a disability pension under the Act are both payable to a survivor and either the contributor's death or the survivor's deemed disability date is after 31 December 1997, the disability pension is the amount that, added to the survivor's pension for a month in the later of the years the two pensions commenced, equals the aggregate of: (a) the greater of the two flat rate benefits, plus the lesser of [the greater of the survivor's base earnings-related part (s. 58(1)(a)(ii) or (a.1)(ii) with only clause (A)) and the disability base part (s. 56(1)(b) with only (i)), plus 60% of the lesser] and 75% of a benefit of 25% of 1/12 of the survivor's Maximum Pensionable Earnings Average; (b) the same greater-plus-60%-of-lesser on the first additional parts; and (c) the same on the second additional parts. The text's \"an amount that, when added to\" X \"is equal to\" Y is encoded as the excess of Y over X (nil where X is the larger), on the reading that an amount payable is not negative; the text has no express floor words. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_6, and_assoc]

end rule_CPP_58_6

namespace rule_CPP_58_6_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_6_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "subsection 58(6) applies" = true ∧
    x.premise "the aggregate of the survivor's pension and the disability pension is less than the disability pension that would be payable if the survivor's pension were not payable" = true ∧
    x.candidate "Where s. 58(6) applies and the survivor's pension and the disability pension together are less than the disability pension that would be payable if no survivor's pension were payable, the disability pension is that stand-alone disability pension less the survivor's pension (marginal note: Saving; the relation to s. 58(6) is carried by CPP-58-6's subjectTo edge). Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_6_1, and_assoc]

end rule_CPP_58_6_1

namespace rule_CPP_58_6_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_6_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a survivor's pension under this Act and a disability pension under this Act are payable to the survivor" = true ∧
    x.premise "subsection 58(6) does not apply" = true ∧
    x.defeats "58(6)" = false ∧
    x.candidate "Where a survivor's pension and a disability pension under the Act are both payable and s. 58(6) does not apply, the disability pension is the amount that, added to the survivor's pension for a month in the later of the years the two pensions commenced, equals the greater of the two flat rate benefits plus the lesser of the aggregate of the s. 58(1)(a)(ii) or (a.1)(ii) amount and the s. 56(1)(b) amount and a benefit of 25% of 1/12 of the average of the Year's Maximum Pensionable Earnings for the later of the year the survivor first became qualified and the year the disability pension commenced and the two preceding years, adjusted under s. 45(2). The text's \"an amount that, when added to\" X \"is equal to\" Y is encoded as the excess of Y over X (nil where X is the larger), on the reading that an amount payable is not negative; the text has no express floor words. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_6_2, and_assoc]

end rule_CPP_58_6_2

namespace rule_CPP_58_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the circumstances are prescribed" = true ∧
    x.premise "the applicant makes a written request" = true ∧
    x.premise "in the Minister's opinion it would be to the applicant's advantage" = true ∧
    x.premise "the aggregate of the two pensions does not exceed what it would have been had subsection 58(6) applied" = true ∧
    x.invoked "Notwithstanding s. 58(6), the Minister may, in prescribed circumstances, on the applicant's written request and where in the Minister's opinion it would be to the applicant's advantage, pay the full disability pension and calculate the survivor's pension in a manner similar to s. 58(6), but the two pensions together may never exceed what they would have been under s. 58(6). No typed formula: the text fixes the computation only as \"similar to\" s. 58(6), so it stays in prose (prose formula debt). Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_7, and_assoc]

end rule_CPP_58_7

namespace rule_CPP_58_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a survivor's pension under this Act and a disability pension under a provincial pension plan are payable to the survivor" = true ∧
    x.premise "the date of death of the contributor or the date on which the survivor is deemed disabled for the provincial plan is after December 31, 1997" = true ∧
    x.premise "no agreement under section 80 provides otherwise" = true ∧
    x.defeats "80" = false ∧
    x.candidate "Except as an agreement under s. 80 provides, where a survivor's pension under the Act and a disability pension under a provincial pension plan are both payable and either the contributor's death or the survivor's deemed disability date under the provincial plan is after 31 December 1997, the survivor's pension is the amount that, added to the provincial disability pension for a month in the later of the years the two pensions commenced, equals the aggregate computed as in s. 58(6), with the provincial flat rate benefit and the base, first additional and second additional portions of the contributor's retirement pension payable under the provincial plan in respect of disability in place of the s. 56 amounts. The text's \"an amount that, when added to\" X \"is equal to\" Y is encoded as the excess of Y over X (nil where X is the larger), on the reading that an amount payable is not negative; the text has no express floor words. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_8, and_assoc]

end rule_CPP_58_8

namespace rule_CPP_58_8_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_8_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a survivor's pension under this Act and a disability pension under a provincial pension plan are payable to the survivor" = true ∧
    x.premise "subsection 58(8) does not apply" = true ∧
    x.premise "no agreement under section 80 provides otherwise" = true ∧
    x.defeats "80" = false ∧
    x.defeats "58(8)" = false ∧
    x.candidate "Except as an agreement under s. 80 provides, where a survivor's pension under the Act and a provincial disability pension are both payable and s. 58(8) does not apply, the survivor's pension is the amount that, added to the provincial disability pension for a month in the year in which the survivor's pension or the disability pension commenced to be payable, whichever is the later, equals the greater of the two flat rate benefits plus the lesser of the aggregate of the s. 58(1)(a)(ii) or (a.1)(ii) amounts and the provincial portion of the contributor's retirement pension, and a benefit of 25% of 1/12 of the average of the Year's Maximum Pensionable Earnings for the later of the year the survivor first became qualified and the year the disability pension commenced and the two preceding years, adjusted under s. 45(2). The text's \"an amount that, when added to\" X \"is equal to\" Y is encoded as the excess of Y over X (nil where X is the larger), on the reading that an amount payable is not negative; the text has no express floor words. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_8_1, and_assoc]

end rule_CPP_58_8_1

namespace rule_CPP_58_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For s. 58, a survivor first becomes qualified to receive a survivor's pension in the month following the month in which the survivor first met the criteria of s. 44(1) for that pension." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_58_9, and_assoc]

end rule_CPP_58_9

namespace rule_CPP_70_1_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_70_1_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the person's disability pension is reinstated" = true ∧
    x.premise "the floor is the amount payable for the month immediately preceding the month in which the pension ceased to be payable, adjusted annually in accordance with subsection 45(2)" = true ∧
    x.defeats "55 to 55.3" = false ∧
    x.candidate "Despite s. 70.1(7) and subject to any division of unadjusted pensionable earnings under ss. 55 to 55.3, the basic monthly amount of a reinstated disability pension, and the monthly survivor's pension payable to that person, are never less than the amount payable for the month before the month the disability pension ceased, each pension measured against its own earlier amount, adjusted annually under s. 45(2). The formula is the greater of the amount otherwise computed and that indexed earlier amount. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathAmounts.rule_CPP_70_1_9, and_assoc]

end rule_CPP_70_1_9

end CaLaw.Semantics.NextOtherCppSurvivorDeathAmounts
