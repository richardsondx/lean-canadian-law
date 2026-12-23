import CaLaw.Rules.CppPostRetirementSharing
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherCppPostRetirementSharing
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_CPP_48_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_48_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Benefit is payable for a month commencing on or after January 1, 1978" = true ∧
    x.premise "Contributor was a family allowance recipient in the deducted months" = true ∧
    x.premise "Pensionable earnings in those months were below average monthly pensionable earnings calculated without regard to subsections 48(3) and (4)" = true ∧
    x.premise "Deduction does not reduce the contributory period below the basic number of contributory months, subject to the 48, 24 and 36 month readings in subparagraphs (a)(i), (i.1) and (ii)" = true ∧
    x.invoked "Child-rearing drop-out (base CPP): in calculating average monthly pensionable earnings under s. 48(1) for benefits payable for a month commencing on or after January 1, 1978, there may be deducted (a) from the months in the contributory period, the months during which the contributor was a family allowance recipient and pensionable earnings were below the average monthly pensionable earnings calculated without regard to ss. 48(3)-(4), and (b) from total pensionable earnings, the earnings attributable to the deducted months. The deduction must not reduce the contributory period below the basic number of contributory months, except that for a post-1997 disability benefit the floor reads as 48 months, for a 1997 disability benefit as 24 months, and for a death benefit and survivor's pension as 36 months. The deducted months are the months that meet these conditions, so no closed typed formula is stated (prose conditions and prose computation marked debt). Section 48(1) itself is encoded in cpp-retirement." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_48_2, and_assoc]

end rule_CPP_48_2

namespace rule_CPP_48_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_48_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Contributory period ends after the month preceding the month in which the contributor reaches 65 years of age" = true ∧
    x.premise "Months remaining after the subsection 48(2) deduction exceed the basic number of contributory months" = true ∧
    x.candidate "Post-65 drop-out: where the contributory period ends after the month preceding the month the contributor reaches 65 and the months remaining after the s. 48(2) deduction exceed the basic number of contributory months, there shall be deducted (a) from the months remaining, the lesser of the months after age 65 and the excess of the months remaining over the basic number, and (b) from the remaining total pensionable earnings, the aggregate pensionable earnings for that number of months chosen so the aggregate is the lowest for any like number of months (other than months already deducted under s. 48(2)). Typed formula computes the paragraph (a) month count; the lowest-aggregate selection in paragraph (b) is a selection over months, not an Expr computation, and stays in prose." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_48_3, and_assoc]

end rule_CPP_48_3

namespace rule_CPP_48_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_48_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Months remaining after deductions under subsections 48(2) and (3) exceed 120" = true ∧
    x.premise "Percentage is 15 percent before January 2012, 16 percent for months after December 2011 and before January 2014, and 17 percent after December 2013, subject to subsection 48(5)" = true ∧
    x.defeats "48(5)" = false ∧
    x.candidate "General drop-out: where the months remaining after any deduction under s. 48(2) or (3) exceed 120, there shall be deducted (a) from the months remaining, the lesser of (i) 15 percent of the months remaining if the benefit becomes payable commencing with a month before January 2012, 16 percent commencing with a month after December 2011 and before January 2014, and 17 percent commencing with a month after December 2013 (a fraction of a month counts as a complete month), and (ii) the excess of the months remaining over 120, and (b) from the remaining total pensionable earnings, the aggregate pensionable earnings for that number of lowest-earning months (other than months already deducted under s. 48(2) or (3)). Prose formula debt: the percentage varies by commencement year and fractions of a month are rounded up to a complete month, a ceiling the Expr type cannot state (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_48_4, and_assoc]

end rule_CPP_48_4

namespace rule_CPP_48_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_48_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Same-percentage rule: the percentage used in calculating average monthly pensionable earnings under s. 48(4) is to be used in the calculation of the other benefits based on that amount, so one percentage governs every benefit computed from the same average." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_48_5, and_assoc]

end rule_CPP_48_5

namespace rule_CPP_53p3_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_53p3_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Contributor was a family allowance recipient with respect to one child in the year" = true ∧
    x.premise "Attributed amount is greater than the contributor's first additional unadjusted pensionable earnings for the year" = true ∧
    x.premise "Attributed amount is greater than the contributor's basic exemption for the year" = true ∧
    x.candidate "Attribution for the first additional contributory period, one child: an amount determined by the formula [[(M1 x A) + (M2 x B) + (M3 x C) + (M4 x D) + (M5 x E) + (M6 x F) + Q]/R] x T shall be attributed to a contributor for a year during which they were a family allowance recipient with respect to one child, if that amount is greater than their first additional unadjusted pensionable earnings for that year and greater than their basic exemption for the year. A to F are ratios of first additional unadjusted pensionable earnings to the Year's Maximum Pensionable Earnings for the five years before the year the contributor became a family allowance recipient (F with its own G/H sub-formula). Prose formula debt: the formula divides by the variable R, which the Expr type cannot state (prose conditions marked debt). The s. 53.1(1) amount it is compared against is a named gap (ss. 53-53.2 are not encoded in any block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_53p3_1, and_assoc]

end rule_CPP_53p3_1

namespace rule_CPP_53p3_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_53p3_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Contributor was a family allowance recipient with respect to more than one child in the year" = true ∧
    x.candidate "Attribution, more than one child (first additional): if the contributor is a family allowance recipient with respect to more than one child in a year, the amount attributed for that year is the greater of the amounts determined under s. 53.3(1) calculated with respect to each child without regard to the other children. Typed formula computes the greater of two per-child amounts; for more than two children the same greater-of selection applies over each child's amount in turn." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_53p3_2, and_assoc]

end rule_CPP_53p3_2

namespace rule_CPP_53p3_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_53p3_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Year is the year in which a retirement pension becomes payable under the Act" = true ∧
    x.candidate "Retirement-year basic exemption for the s. 53.3(1) attribution: for the year in which a retirement pension becomes payable, the contributor's basic exemption is that proportion of the Year's Basic Exemption that the number of months in the year before the retirement pension becomes payable is of 12. Typed formula computes Year's Basic Exemption x months / 12." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_53p3_3, and_assoc]

end rule_CPP_53p3_3

namespace rule_CPP_53p3_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_53p3_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Year is a year in which the contributor's first additional contributory period begins or ends" = true ∧
    x.candidate "Part-year attribution (first additional): for a year in which the contributor's first additional contributory period begins or ends, the amount attributed is that proportion of the s. 53.3(1) amount that the number of months included in the first additional contributory period in that year is of 12. Typed formula computes attributed amount x months / 12." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_53p3_4, and_assoc]

end rule_CPP_53p3_4

namespace rule_CPP_53p3_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_53p3_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Contributor's first additional contributory period begins in the five years before the year in which they became a family allowance recipient" = true ∧
    x.candidate "Prorated Year's Maximum Pensionable Earnings where the first additional contributory period begins inside the five-year lookback: for the descriptions of A to E in s. 53.3(1), the Year's Maximum Pensionable Earnings for the year the period begins is replaced by the prorated portion A x (M / 12), where A is that Year's Maximum Pensionable Earnings and M is the number of months in that year included in the first additional contributory period. Typed formula computes the prorated portion." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_53p3_5, and_assoc]

end rule_CPP_53p3_5

namespace rule_CPP_53p4_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_53p4_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Contributor was a family allowance recipient with respect to one child in the year" = true ∧
    x.premise "Attributed amount is greater than the contributor's second additional unadjusted pensionable earnings for the year" = true ∧
    x.candidate "Attribution for the second additional contributory period, one child: an amount determined by the formula [[(M1 x A) + (M2 x B) + (M3 x C) + (M4 x D) + (M5 x E) + (M6 x F)]/R] x T shall be attributed to a contributor for a year during which they were a family allowance recipient with respect to one child, if that amount is greater than their second additional unadjusted pensionable earnings for that year. A to E are ratios of second additional unadjusted pensionable earnings to the difference between the Year's Additional Maximum Pensionable Earnings and the Year's Maximum Pensionable Earnings for the five years before the year the contributor became a family allowance recipient. Prose formula debt: the formula divides by the variable R, which the Expr type cannot state (prose conditions marked debt). The s. 53.2 amount it is compared against is a named gap (ss. 53-53.2 are not encoded in any block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_53p4_1, and_assoc]

end rule_CPP_53p4_1

namespace rule_CPP_53p4_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_53p4_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Contributor was a family allowance recipient with respect to more than one child in the year" = true ∧
    x.candidate "Attribution, more than one child (second additional): if the contributor is a family allowance recipient with respect to more than one child in a year, the amount attributed for that year is the greater of the amounts determined under s. 53.4(1) calculated with respect to each child without regard to the other children. Typed formula computes the greater of two per-child amounts; for more than two children the same greater-of selection applies over each child's amount in turn." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_53p4_2, and_assoc]

end rule_CPP_53p4_2

namespace rule_CPP_53p4_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_53p4_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Year is a year in which the contributor's second additional contributory period begins or ends" = true ∧
    x.candidate "Part-year attribution (second additional): for a year in which the contributor's second additional contributory period begins or ends, the amount attributed is that proportion of the s. 53.4(1) amount that the number of months included in the second additional contributory period in that year is of 12. Typed formula computes attributed amount x months / 12." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_53p4_3, and_assoc]

end rule_CPP_53p4_3

namespace rule_CPP_53p4_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_53p4_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Contributor's second additional contributory period begins in the five years before the year in which they became a family allowance recipient" = true ∧
    x.candidate "Prorated maximums where the second additional contributory period begins inside the five-year lookback: for the descriptions of A to E in s. 53.4(1), (a) the Year's Maximum Pensionable Earnings for the year the period begins is replaced by its prorated portion A x (M / 12), and (b) the Year's Additional Maximum Pensionable Earnings for that year is replaced by its prorated portion A x (M / 12), M being the months in that year included in the second additional contributory period in each case. Prose formula debt: the provision carries two parallel replacements, and one Expr formula cannot state both (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_53p4_4, and_assoc]

end rule_CPP_53p4_4

namespace rule_CPP_53p5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_53p5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "There is an attribution of an amount under section 53.3 for the year" = true ∧
    x.candidate "First additional unadjusted pensionable earnings for years of attribution: for each year in which an amount is attributed under s. 53.3, the amount of first additional unadjusted pensionable earnings determined under s. 53.1 is replaced by the attributed amount, and that amount is considered to be the contributor's first additional unadjusted pensionable earnings for that year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_53p5, and_assoc]

end rule_CPP_53p5

namespace rule_CPP_53p6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_53p6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "There is an attribution of an amount under section 53.4 for the year" = true ∧
    x.candidate "Second additional unadjusted pensionable earnings for years of attribution: for each year in which an amount is attributed under s. 53.4, the amount of second additional unadjusted pensionable earnings determined under s. 53.2 is replaced by the attributed amount, and that amount is considered to be the contributor's second additional unadjusted pensionable earnings for that year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_53p6, and_assoc]

end rule_CPP_53p6

namespace rule_CPP_54

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_54 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "There is a division of base unadjusted pensionable earnings under section 55 or 55.1 and under a provincial pension plan for the year" = true ∧
    x.candidate "Base unadjusted pensionable earnings for years of division: the amount of base unadjusted pensionable earnings determined under s. 53 is to be adjusted for each year in which there is a division of base unadjusted pensionable earnings under s. 55 or 55.1 and under a provincial pension plan. Section 53 itself is a named gap (not encoded in any block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_54, and_assoc]

end rule_CPP_54

namespace rule_CPP_54p1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_54p1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "There is a division of first additional unadjusted pensionable earnings under section 55.1 and under a provincial pension plan for the year" = true ∧
    x.candidate "First additional unadjusted pensionable earnings for years of division: the amount determined under s. 53.1 is to be adjusted for each year in which there is a division of those earnings under s. 55.1 and under a provincial pension plan. Section 53.1 itself is a named gap." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_54p1, and_assoc]

end rule_CPP_54p1

namespace rule_CPP_54p2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_54p2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "There is a division of second additional unadjusted pensionable earnings under section 55.1 and under a provincial pension plan for the year" = true ∧
    x.candidate "Second additional unadjusted pensionable earnings for years of division: the amount determined under s. 53.2 is to be adjusted for each year in which there is a division of those earnings under s. 55.1 and under a provincial pension plan. Section 53.2 itself is a named gap." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_54p2, and_assoc]

end rule_CPP_54p2

namespace rule_CPP_55_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "either former spouse, the estate or succession of either former spouse, or a prescribed person" = true ∧
    x.premise "Judgment granting a divorce or a judgment of nullity of the marriage was rendered on or after January 1, 1978 and before January 1, 1987" = true ∧
    x.premise "Application is made in writing to the Minister within 36 months after the judgment date, or at any time after that date if both former spouses agree in writing" = true ∧
    x.defeats "55.2(2)" = false ∧
    x.defeats "55.2(3)" = false ∧
    x.defeats "55.2(4)" = false ∧
    x.defeats "55.3(1)" = false ∧
    x.invoked "Application for division (former spouses): subject to this section, ss. 55.2(2), (3) and (4) and s. 55.3, an application for a division of the unadjusted pensionable earnings of former spouses may be made in writing to the Minister by or on behalf of either former spouse, by the estate or succession of either former spouse or by a prescribed person, within 36 months after a judgment granting a divorce or a judgment of nullity of the marriage rendered on or after January 1, 1978 and before January 1, 1987, or at any time after that date if both former spouses agree in writing (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55_1, and_assoc]

end rule_CPP_55_1

namespace rule_CPP_55_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Former spouses cohabited for at least 36 consecutive months during the marriage" = true ∧
    x.candidate "Cohabitation and timing fictions for s. 55: (a) despite paragraphs (b) and (c), the former spouses must have cohabited for at least 36 consecutive months during the marriage before an application under s. 55(1) may be approved; (b) the marriage is deemed to have been solemnized or nullified, or a divorce deemed made final, on the last day of the year preceding the registered date of the marriage or the judgment; and (c) the former spouses are deemed to have cohabited throughout the year of the marriage and deemed not to have cohabited at any time during the year of divorce or annulment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55_2, and_assoc]

end rule_CPP_55_2

namespace rule_CPP_55_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Period of cohabitation for a s. 55 division: in determining the period for which the unadjusted pensionable earnings of the former spouses are divided, only the months during which the former spouses cohabited during the marriage are considered, and months of cohabitation are determined in the prescribed manner (the Regulations are a named gap)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55_3, and_assoc]

end rule_CPP_55_3

namespace rule_CPP_55_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Minister has approved an application under subsection 55(1)" = true ∧
    x.candidate "Equal division under s. 55: on the Minister's approval of a s. 55(1) application, the unadjusted pensionable earnings of each former spouse for the period of cohabitation attributable to contributions under this Act (determined as total pensionable earnings are determined in s. 78, a named gap) are added and divided equally, and the amount so divided is attributed to each former spouse. Typed formula computes one half of the sum of the two spouses' unadjusted pensionable earnings." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55_4, and_assoc]

end rule_CPP_55_4

namespace rule_CPP_55_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "There is a division under subsection 55(4) and under a provincial pension plan" = true ∧
    x.candidate "Total after a s. 55 division and a provincial-plan division: where there is a division under s. 55(4) and under a provincial pension plan, the total unadjusted pensionable earnings of a contributor for a year of division are the aggregate of the earnings attributed under s. 55(4) and the earnings attributed under the provincial pension plan. Typed formula computes the aggregate." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55_5, and_assoc]

end rule_CPP_55_5

namespace rule_CPP_55_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "No division under s. 55: no division of unadjusted pensionable earnings for a period of cohabitation shall be made (a) where the total unadjusted pensionable earnings of the former spouses in a year does not exceed twice the Year's Basic Exemption, (b) for the period before a former spouse reached 18 or after a former spouse reached 70, (c) for the period in which a former spouse was a beneficiary of a retirement pension under this Act or a provincial pension plan, or (d) for any month excluded from a former spouse's contributory period by reason of disability." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55_6, and_assoc]

end rule_CPP_55_6

namespace rule_CPP_55_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Application under subsection 55(1) has been approved" = true ∧
    x.premise "Benefit is payable to or in respect of either former spouse for a month commencing on or before the day of receipt of the application" = true ∧
    x.defeats "55(4)" = false ∧
    x.performed "Benefits in pay on a s. 55 division: where a s. 55(1) application has been approved and a benefit is payable to or in respect of either former spouse for a month commencing on or before the day the application is received, the basic amount of the benefit shall be calculated and adjusted in accordance with s. 45 (encoded in cpp-retirement) but subject to the division, and the adjusted benefit is paid effective the month following the month the application is received." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55_7, and_assoc]

end rule_CPP_55_7

namespace rule_CPP_55_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Minister has approved an application for division of unadjusted pensionable earnings" = true ∧
    x.performed "Notification of a s. 55 division: on the Minister's approval of an application for division, the applicant and the former spouse (or the former spouse's estate) shall be notified in the manner prescribed by regulation, and a person dissatisfied with the division or its result has the right of appeal set out in Part II (the appeal machinery itself belongs to cpp-admin-appeals, a named gap)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55_8, and_assoc]

end rule_CPP_55_8

namespace rule_CPP_55_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.invoked "Regulations for s. 55 divisions: the Governor in Council may make regulations prescribing the time, manner and form of applications for division (and their withdrawal), the procedures for dealing with and approving them, and the information and evidence to be furnished." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55_9, and_assoc]

end rule_CPP_55_9

namespace rule_CPP_55p1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "For paragraph (a): judgment granting a divorce or a judgment of nullity, and the Minister is informed of the judgment and receives the prescribed information" = true ∧
    x.premise "For paragraph (b): spouses lived separate and apart for a period of one year or more, and any post-death application is made within three years after the death" = true ∧
    x.premise "For paragraph (c): former common-law partners lived separate and apart for a period of one year or more, and the application is made within four years after they commenced to live separate and apart or at any time after that period with both partners' written agreement" = true ∧
    x.defeats "55.2(3)" = false ∧
    x.defeats "55.3(1)" = false ∧
    x.performed "Mandatory division: subject to this section and ss. 55.2 and 55.3, a division of unadjusted pensionable earnings shall take place (a) for spouses, following a judgment granting a divorce or a judgment of nullity, on the Minister being informed of the judgment and receiving the prescribed information; (b) for spouses, following the Minister's approval of an application by or on behalf of either spouse, an estate or succession, or a prescribed person, if the spouses have lived separate and apart for one year or more (and, where a spouse died after that year, the application is made within three years after the death); and (c) for common-law partners, following approval of an application if the former partners lived separate and apart for one year or more (or one died in that period) and the application is made within four years after they began to live separate and apart, or at any time after that period if both agree in writing (prose conditions marked debt)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p1_1, and_assoc]

end rule_CPP_55p1_1

namespace rule_CPP_55p1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Living separate and apart for s. 55.1: (a) persons subject to a division are deemed to have lived separate and apart for any period during which they lived apart and either of them had the intention to live separate and apart; and (b) a period of living separate and apart is not considered interrupted or terminated only because a person became incapable of forming or having that intention (if the Minister finds the separation would probably have continued) or only because the two persons resumed cohabitation for a period, or periods totalling, not more than 90 days with reconciliation as its primary purpose." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p1_2, and_assoc]

end rule_CPP_55p1_2

namespace rule_CPP_55p1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Persons subject to the division cohabited for a continuous period of at least one year" = true ∧
    x.candidate "One-year cohabitation gate for a s. 55.1 division: the persons subject to the division must have cohabited for a continuous period of at least one year in order for the division to take place; a continuous period of at least one year is determined in the manner prescribed by regulation (the Regulations are a named gap)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p1_3, and_assoc]

end rule_CPP_55p1_3

namespace rule_CPP_55p1_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p1_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Period for a s. 55.1 division: in determining the period for which the unadjusted pensionable earnings of the persons subject to a division are divided, only the months during which the two persons cohabited are considered, and months of cohabitation are determined in the prescribed manner (the Regulations are a named gap)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p1_4, and_assoc]

end rule_CPP_55p1_4

namespace rule_CPP_55p1_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p1_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Benefits are payable to or in respect of both persons subject to the division" = true ∧
    x.premise "Amount of both benefits decreased at the time the division was made or would decrease at the time the division was proposed to be made" = true ∧
    x.invoked "Minister's discretion to refuse or cancel a division: before a division under s. 55.1 is made, or within the prescribed period after it is made, the Minister may refuse to make the division or cancel it if satisfied that (a) benefits are payable to or in respect of both persons subject to the division, and (b) the amount of both benefits decreased when the division was made or would decrease when the division was proposed to be made." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p1_5, and_assoc]

end rule_CPP_55p1_5

namespace rule_CPP_55p2_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p2_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Written agreement was entered into, or court order was made, on or after June 4, 1986" = true ∧
    x.defeats "55.2(3)" = false ∧
    x.candidate "Agreements and court orders not binding on the Minister: except as provided in s. 55.2(3), where on or after June 4, 1986 a written agreement between persons subject to a division under s. 55 or 55.1 was entered into, or a court order was made, the provisions of that agreement or order are not binding on the Minister for the purposes of a division under s. 55 or 55.1." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p2_2, and_assoc]

end rule_CPP_55p2_2

namespace rule_CPP_55p2_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p2_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Agreement provision expressly mentions this Act and indicates the intention that there be no division" = true ∧
    x.premise "Provision is expressly permitted under the provincial law that governs such agreements" = true ∧
    x.premise "Agreement was entered into before the day of the application or before the judgment, as the case may be" = true ∧
    x.premise "Provision has not been invalidated by a court order" = true ∧
    x.performed "Agreement binding on the Minister: where a written agreement entered into on or after June 4, 1986 (a) contains a provision that expressly mentions this Act and indicates the intention that there be no division under s. 55 or 55.1, (b) that provision is expressly permitted under the governing provincial law, (c) the agreement was entered into before the application day (for s. 55 and s. 55.1(1)(b)/(c) divisions) or before the divorce or nullity judgment (for s. 55.1(1)(a)), and (d) the provision has not been invalidated by a court order, the provision is binding on the Minister and the Minister shall not make a division under s. 55 or 55.1." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p2_3, and_assoc]

end rule_CPP_55p2_3

namespace rule_CPP_55p2_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p2_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Minister to notify the parties: the Minister shall, without delay after being informed of a judgment granting a divorce or a judgment of nullity of a marriage, or after receiving an application under s. 55 or s. 55.1(1)(b) or (c), notify each person subject to the division, in the prescribed manner, of the periods of unadjusted pensionable earnings to be divided and of any other information the Minister considers necessary." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p2_4, and_assoc]

end rule_CPP_55p2_4

namespace rule_CPP_55p2_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p2_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "There is a division under section 55.1" = true ∧
    x.candidate "Division of base unadjusted pensionable earnings under s. 55.1: the base unadjusted pensionable earnings of each person for the period of cohabitation attributable to base contributions under this Act (determined as total pensionable earnings are determined in s. 78, a named gap) are added and divided equally, and the amount so divided is attributed to each person. Typed formula computes one half of the sum of the two persons' base unadjusted pensionable earnings." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p2_5, and_assoc]

end rule_CPP_55p2_5

namespace rule_CPP_55p2_5p1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p2_5p1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "There is a division under section 55.1" = true ∧
    x.candidate "Division of first additional unadjusted pensionable earnings under s. 55.1: the first additional unadjusted pensionable earnings of each person for the period of cohabitation attributable to first additional contributions under this Act (determined as total first additional pensionable earnings are determined in s. 78.1, a named gap) are added and divided equally, and the amount so divided is attributed to each person. Typed formula computes one half of the sum." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p2_5p1, and_assoc]

end rule_CPP_55p2_5p1

namespace rule_CPP_55p2_5p2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p2_5p2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "There is a division under section 55.1" = true ∧
    x.candidate "Division of second additional unadjusted pensionable earnings under s. 55.1: the second additional unadjusted pensionable earnings of each person for the period of cohabitation attributable to second additional contributions under this Act (determined as total second additional pensionable earnings are determined in s. 78.2, a named gap) are added and divided equally, and the amount so divided is attributed to each person. Typed formula computes one half of the sum." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p2_5p2, and_assoc]

end rule_CPP_55p2_5p2

namespace rule_CPP_55p2_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p2_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "There is a division of base unadjusted pensionable earnings under section 55.1 and under a provincial pension plan" = true ∧
    x.candidate "Effect of a base division: if there is a division of base unadjusted pensionable earnings under s. 55.1 and under a provincial pension plan, the total base unadjusted pensionable earnings of a contributor for a year of division are the aggregate of the earnings attributed under s. 55.2(5) and the earnings attributed under the provincial pension plan. Typed formula computes the aggregate." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p2_6, and_assoc]

end rule_CPP_55p2_6

namespace rule_CPP_55p2_6p1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p2_6p1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "There is a division of first additional unadjusted pensionable earnings under section 55.1 and under a provincial pension plan" = true ∧
    x.candidate "Effect of a first additional division: if there is a division of first additional unadjusted pensionable earnings under s. 55.1 and under a provincial pension plan, the total first additional unadjusted pensionable earnings of a contributor for a year of division are the aggregate of the earnings attributed under s. 55.2(5.1) and the earnings attributed under the provincial pension plan. Typed formula computes the aggregate." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p2_6p1, and_assoc]

end rule_CPP_55p2_6p1

namespace rule_CPP_55p2_6p2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p2_6p2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "There is a division of second additional unadjusted pensionable earnings under section 55.1 and under a provincial pension plan" = true ∧
    x.candidate "Effect of a second additional division: if there is a division of second additional unadjusted pensionable earnings under s. 55.1 and under a provincial pension plan, the total second additional unadjusted pensionable earnings of a contributor for a year of division are the aggregate of the earnings attributed under s. 55.2(5.2) and the earnings attributed under the provincial pension plan. Typed formula computes the aggregate." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p2_6p2, and_assoc]

end rule_CPP_55p2_6p2

namespace rule_CPP_55p2_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p2_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Provincial-plan months: no division under s. 55.1 is to be made for any month during which the persons subject to the division cohabited and for which either of them contributed to a provincial pension plan, unless the unadjusted pensionable earnings attributed under the provincial pension plan are divided for that month in a manner substantially similar to that described in s. 55.2 and s. 55.1 (months of cohabitation are determined in the prescribed manner, a named gap)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p2_7, and_assoc]

end rule_CPP_55p2_7

namespace rule_CPP_55p2_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p2_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "No division of base unadjusted pensionable earnings under s. 55.1 for a period of cohabitation: (a) for a year in which the total base unadjusted pensionable earnings of the persons do not exceed twice the Year's Basic Exemption, (b) for the period before a person reached 18 or after a person reached 70, (c) for the period in which a person was a beneficiary of a retirement pension under this Act or a provincial pension plan, or (d) for any month excluded from a person's contributory period by reason of disability." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p2_8, and_assoc]

end rule_CPP_55p2_8

namespace rule_CPP_55p2_8p1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p2_8p1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "No division of first additional unadjusted pensionable earnings under s. 55.1 for a period of cohabitation: (a) for a year in which the total first additional unadjusted pensionable earnings of the persons do not exceed twice the Year's Basic Exemption, (b) for the period before a person reached 18 or after a person reached 70, or (c) for the period in which a person was a beneficiary of a retirement pension under this Act or a provincial pension plan." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p2_8p1, and_assoc]

end rule_CPP_55p2_8p1

namespace rule_CPP_55p2_8p2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p2_8p2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "No division of second additional unadjusted pensionable earnings under s. 55.1 for a period of cohabitation: (a) for the period before a person reached 18 or after a person reached 70, or (b) for the period in which a person was a beneficiary of a retirement pension under this Act or a provincial pension plan. Unlike the base and first additional tiers, this tier carries no Year's Basic Exemption year bar." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p2_8p2, and_assoc]

end rule_CPP_55p2_8p2

namespace rule_CPP_55p2_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p2_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "There is a division under section 55.1" = true ∧
    x.premise "Benefit is or becomes payable to or in respect of either person for a month not later than the month following the month in which the division takes place" = true ∧
    x.defeats "55.2(5)" = false ∧
    x.performed "Payment of benefit after a s. 55.1 division: where there is a division under s. 55.1 and a benefit is or becomes payable to or in respect of either person for a month not later than the month following the month the division takes place, the basic amount of the benefit shall be calculated and adjusted in accordance with s. 46 and adjusted in accordance with s. 45(2) (both encoded in cpp-retirement) but subject to the division, and the adjusted benefit is paid effective the month following the month of the division; a benefit that was not payable without the division is not paid for the month of the division or any prior month." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p2_9, and_assoc]

end rule_CPP_55p2_9

namespace rule_CPP_55p2_10

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p2_10 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "There is a division under section 55.1" = true ∧
    x.performed "Notification of a s. 55.1 division: where there is a division under s. 55.1, both persons subject to the division, or their respective estates, shall be notified in the prescribed manner." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p2_10, and_assoc]

end rule_CPP_55p2_10

namespace rule_CPP_55p2_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p2_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.invoked "Regulations for s. 55.1 divisions: the Governor in Council may make regulations prescribing (a) the time, manner and form of applications for a division and their withdrawal, (b) the procedures for dealing with and approving applications and the information and evidence to be furnished, and (c) the effective dates of approval, of a division taking place, and of attribution of pensionable earnings following a division." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p2_11, and_assoc]

end rule_CPP_55p2_11

namespace rule_CPP_55p3_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p3_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Application is made under subsection 55(1) or paragraph 55.1(1)(b) or (c), or prescribed information is received under paragraph 55.1(1)(a)" = true ∧
    x.premise "Minister is satisfied on evidence that the person was incapable of forming or expressing an intention to make the application or provide the information on the day it was actually made or received" = true ∧
    x.invoked "Incapacity deeming, person still incapable: where an application for a division is made under s. 55(1) or s. 55.1(1)(b) or (c), or the Minister receives the prescribed information under s. 55.1(1)(a), and the Minister is satisfied on evidence that the person subject to the division was incapable of forming or expressing an intention to apply or provide the information on the day the application was actually made or the information actually received, the Minister may deem the application to have been made (or the information received) in the first month in which a division could have taken place or in the month the Minister considers the person's last relevant period of incapacity to have commenced, whichever is later." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p3_1, and_assoc]

end rule_CPP_55p3_1

namespace rule_CPP_55p3_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p3_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Person had been incapable of forming or expressing an intention before the day the application was actually made or the information actually received" = true ∧
    x.premise "Person had ceased to be so incapable before that day" = true ∧
    x.premise "Application was actually made or information actually received within the period of the same number of days as the period of incapacity (not exceeding twelve months), or within one month after the month of cessation where that period is fewer than thirty days" = true ∧
    x.invoked "Incapacity deeming, person who ceased to be incapable: where the Minister is satisfied on evidence that (a) the person was incapable before the day the application was actually made or the information actually received, (b) the person had ceased to be incapable before that day, and (c) the application was actually made or information received within the period beginning the day the person ceased to be incapable and comprising the same number of days as the period of incapacity (not exceeding twelve months), or, where that period is fewer than thirty days, not more than one month after the month the person ceased to be incapable, the Minister may deem the application to have been made (or the information received) in the first month in which a division could have taken place or in the month the last relevant period of incapacity commenced, whichever is later." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p3_2, and_assoc]

end rule_CPP_55p3_2

namespace rule_CPP_55p3_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p3_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Period of incapacity: for the purposes of ss. 55.3(1) and (2), a period of incapacity must be a continuous period except as otherwise prescribed (the Regulations are a named gap)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p3_3, and_assoc]

end rule_CPP_55p3_3

namespace rule_CPP_55p3_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p3_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Individual was incapacitated on or after January 1, 1991" = true ∧
    x.candidate "Application of s. 55.3: the incapacity deeming rules apply only to individuals who were incapacitated on or after January 1, 1991." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_55p3_4, and_assoc]

end rule_CPP_55p3_4

namespace rule_CPP_44_1G

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_44_1G x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Subject to Part II (including application and approval under s. 60(1), encoded in cpp-retirement)" = true ∧
    x.premise "Person is a beneficiary of a retirement pension under this Act or under a provincial pension plan" = true ∧
    x.premise "Person has made a contribution in respect of the post-retirement benefit" = true ∧
    x.defeats "60(1)" = false ∧
    x.performed "Post-retirement benefit entitlement: subject to Part II, a post-retirement benefit shall be paid to a beneficiary of a retirement pension under this Act or under a provincial pension plan who has made a contribution in respect of the post-retirement benefit (para. (g)). The other paragraphs of s. 44(1) belong to cpp-retirement, cpp-disability and the cpp-survivor-death blocks; the amount is s. 59.1 in this block (prose conditions marked debt)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_44_1G, and_assoc]

end rule_CPP_44_1G

namespace rule_CPP_59p1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_59p1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Amount of post-retirement benefit: a post-retirement benefit payable to a contributor is a basic monthly amount equal to the aggregate of the amounts calculated under ss. 59.1(1.1) (base portion), (3) (first additional portion) and (5) (second additional portion). Typed formula computes the aggregate of the three portions." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_59p1_1, and_assoc]

end rule_CPP_59p1_1

namespace rule_CPP_59p1_1p1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_59p1_1p1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Subject to subsections 59.1(2) and (7)" = true ∧
    x.defeats "59.1(2)" = false ∧
    x.defeats "59.1(7)" = false ∧
    x.candidate "Base portion of the post-retirement benefit: subject to ss. 59.1(2) and (7), the amount used for s. 59.1(1) is [(A x F/B) x C x D x E]/12, where A is the amount determined under s. 53(1) (a named gap) for the year before the year the benefit commences, B is the Year's Maximum Pensionable Earnings for that year, C is 0.00625, D is the Maximum Pensionable Earnings Average for the commencement year, E is the s. 46(3) or (3.1) adjustment factor based on the contributor's age on January 1 of the commencement year (s. 46 is encoded in cpp-retirement), and F is G/H, the share of s. 53(1)(b) earnings made under this Act. Prose formula debt: the formula divides by the variable B and takes F as the quotient G/H, which the Expr type cannot state (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_59p1_1p1, and_assoc]

end rule_CPP_59p1_1p1

namespace rule_CPP_59p1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_59p1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Base unadjusted pensionable earnings are earned in the year in which the contributory period ends under subparagraph 49(b)(iii)" = true ∧
    x.candidate "Adjusted A for the base portion in the retirement year: for the s. 59.1(1.1) calculation, if the contributor's base unadjusted pensionable earnings are earned in the year the contributory period ends under s. 49(b)(iii) (s. 49 is encoded in cpp-retirement), A is the greater of (a) zero and (b) the s. 53(1) amount minus the Year's Maximum Pensionable Earnings for that year multiplied by the months in the year before the retirement pension becomes payable and divided by 12. Typed formula computes that excess, floored at zero." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_59p1_2, and_assoc]

end rule_CPP_59p1_2

namespace rule_CPP_59p1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_59p1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Subject to subsections 59.1(4) and (7)" = true ∧
    x.premise "Phase-in multiplier on A is 0.15 for a benefit commencing in 2020, 0.3 in 2021, 0.5 in 2022 and 0.75 in 2023" = true ∧
    x.defeats "59.1(4)" = false ∧
    x.defeats "59.1(7)" = false ∧
    x.candidate "First additional portion of the post-retirement benefit: subject to ss. 59.1(4) and (7), the amount used for s. 59.1(1) is [(A x F/B) x C x D x E]/12, where A is the amount determined under s. 53.1(1) (a named gap) for the year before the commencement year, phased in at 0.15 for a 2020 commencement (2019 amount), 0.3 for 2021, 0.5 for 2022 and 0.75 for 2023, B is the Year's Maximum Pensionable Earnings for that year, C is 0.00208, D is the Maximum Pensionable Earnings Average for the commencement year, E is the s. 46(3.1) adjustment factor based on the contributor's age on January 1 of the commencement year, and F is G/H, the share of s. 53.1(1)(b) earnings made under this Act. Prose formula debt: variable division by B and the quotient F, which the Expr type cannot state (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_59p1_3, and_assoc]

end rule_CPP_59p1_3

namespace rule_CPP_59p1_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_59p1_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "First additional unadjusted pensionable earnings are earned in the year in which the first additional contributory period ends under paragraph 49.1(c)" = true ∧
    x.candidate "Adjusted A for the first additional portion in the retirement year: for the s. 59.1(3) calculation, if the contributor's first additional unadjusted pensionable earnings are earned in the year the first additional contributory period ends under s. 49.1(c) (s. 49.1 is encoded in cpp-retirement), A is the greater of (a) zero and (b) the s. 53.1(1) amount minus the Year's Maximum Pensionable Earnings for that year multiplied by the months in the year before the retirement pension becomes payable and divided by 12. Typed formula computes that excess, floored at zero." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_59p1_4, and_assoc]

end rule_CPP_59p1_4

namespace rule_CPP_59p1_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_59p1_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Subject to subsections 59.1(6) and (7)" = true ∧
    x.defeats "59.1(6)" = false ∧
    x.defeats "59.1(7)" = false ∧
    x.candidate "Second additional portion of the post-retirement benefit: subject to ss. 59.1(6) and (7), the amount used for s. 59.1(1) is [(A x F/B) x C x D x E]/12, where A is the amount determined under s. 53.2 (a named gap) for the year before the commencement year, B is the Year's Maximum Pensionable Earnings for that year, C is 0.00833, D is the Maximum Pensionable Earnings Average for the commencement year, E is the s. 46(3.1) adjustment factor based on the contributor's age on January 1 of the commencement year, and F is G/H, the share of s. 53.2(1)(b) earnings made under this Act. Prose formula debt: variable division by B and the quotient F, which the Expr type cannot state (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_59p1_5, and_assoc]

end rule_CPP_59p1_5

namespace rule_CPP_59p1_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_59p1_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Second additional unadjusted pensionable earnings are earned in the year in which the second additional contributory period ends under paragraph 49.2(c)" = true ∧
    x.candidate "Adjusted A for the second additional portion in the retirement year: for the s. 59.1(5) calculation, if the contributor's second additional unadjusted pensionable earnings are earned in the year the second additional contributory period ends under s. 49.2(c) (s. 49.2 is encoded in cpp-retirement), A is the greater of (a) zero and (b) the s. 53.2 amount minus the Year's Additional Maximum Pensionable Earnings for that year multiplied by the months in the year before the retirement pension becomes payable and divided by 12. Typed formula computes that excess, floored at zero." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_59p1_6, and_assoc]

end rule_CPP_59p1_6

namespace rule_CPP_59p1_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_59p1_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Contributor is 70 years of age or older" = true ∧
    x.candidate "Age-70 adjustment factor cap: for the calculations under ss. 59.1(1.1), (3) and (5), if the contributor is 70 years of age or older, the adjustment factor E in each of those subsections is that of a contributor who is 70 years of age, so no further late-commencement enhancement accrues past age 70." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_59p1_7, and_assoc]

end rule_CPP_59p1_7

namespace rule_CPP_65p1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_65p1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Application is made in prescribed manner and form by the contributor or the spouse or common-law partner" = true ∧
    x.premise "Circumstances described in subsection 65.1(6) or 65.1(7) exist" = true ∧
    x.defeats "65.1(6)" = false ∧
    x.defeats "65.1(7)" = false ∧
    x.invoked "Approval of pension sharing: notwithstanding s. 65(1) (encoded in cpp-retirement) but subject to this section, the Minister may approve the assignment of a portion of a contributor's retirement pension to the contributor's spouse or common-law partner, on application in prescribed manner and form by the contributor or the spouse or common-law partner, if the circumstances of s. 65.1(6) (both spouses receiving pensions) or s. 65.1(7) (single contributor) exist." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_65p1_1, and_assoc]

end rule_CPP_65p1_1

namespace rule_CPP_65p1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_65p1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Written agreement was entered into, or court order was made, on or after June 4, 1986" = true ∧
    x.defeats "65.1(4)" = false ∧
    x.candidate "Agreements and court orders not binding on the Minister (pension sharing): except as provided in s. 65.1(4), where on or after June 4, 1986 a written agreement between persons subject to an assignment under this section was entered into, or a court order was made, the provisions of that agreement or order are not binding on the Minister for the purposes of an assignment under this section." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_65p1_3, and_assoc]

end rule_CPP_65p1_3

namespace rule_CPP_65p1_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_65p1_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Agreement provision expressly mentions this Act and indicates the intention that there be no assignment under this section" = true ∧
    x.premise "Provision is expressly permitted under the provincial law that governs such agreements" = true ∧
    x.premise "Agreement was entered into before the day of the application for the assignment" = true ∧
    x.premise "Provision has not been invalidated by a court order" = true ∧
    x.performed "Agreement binding on the Minister (pension sharing): where a written agreement entered into on or after June 4, 1986 (a) contains a provision that expressly mentions this Act and indicates the intention that there be no assignment under this section, (b) that provision is expressly permitted under the governing provincial law, (c) the agreement was entered into before the day of the application for the assignment, and (d) the provision has not been invalidated by a court order, the provision is binding on the Minister and the Minister shall not approve an assignment under this section." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_65p1_4, and_assoc]

end rule_CPP_65p1_4

namespace rule_CPP_65p1_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_65p1_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Minister to notify the other spouse: the Minister shall, forthwith after receiving an application from one spouse or one common-law partner for an assignment under this section, notify the other spouse or common-law partner, in prescribed manner, that the application has been made, and of such other information as the Minister deems necessary." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_65p1_5, and_assoc]

end rule_CPP_65p1_5

namespace rule_CPP_65p1_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_65p1_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Retirement pension is payable to both spouses or both common-law partners under this Act, or to one under this Act and the other under a provincial pension plan with a section 80 agreement providing for assignment" = true ∧
    x.candidate "Double assignment: where (a) a retirement pension is payable to both spouses or both common-law partners under this Act, or (b) a retirement pension is payable to one spouse or partner under this Act and to the other under a provincial pension plan and a s. 80 agreement (a named gap) provides for an assignment in this circumstance, the assignment shall be made in respect of both retirement pensions and, in the paragraph (b) case, in accordance with the agreement." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_65p1_6, and_assoc]

end rule_CPP_65p1_6

namespace rule_CPP_65p1_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_65p1_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "One spouse or common-law partner is a contributor under this Act and the other is not a contributor under this Act or a provincial pension plan" = true ∧
    x.premise "Retirement pension is payable under this Act to the contributor" = true ∧
    x.premise "Non-contributor has reached 60 years of age" = true ∧
    x.candidate "Single assignment: where (a) one spouse or common-law partner is a contributor under this Act and the other is not a contributor under either this Act or a provincial pension plan, (b) a retirement pension is payable under this Act to the contributor, and (c) the non-contributor has reached 60 years of age, the assignment shall be made only in respect of the retirement pension of the contributor." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_65p1_7, and_assoc]

end rule_CPP_65p1_7

namespace rule_CPP_65p1_8JCP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_65p1_8JCP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Definition, joint contributory period: the period commencing on January 1, 1966 or with the month in which the elder of the two spouses or common-law partners reaches 18 years of age, whichever is later, and ending (a) where both are contributors, with the month in which the later of their respective contributory periods ends, or (b) where only one is a contributor, with the later of the month the contributor's contributory period ends and the earlier of the month the non-contributor reaches 70 and the month an application for an assignment is approved, excluding, where s. 65.1(6) applies, any month excluded from both spouses' contributory periods under s. 49(c) or (d) (s. 49 is encoded in cpp-retirement)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_65p1_8JCP, and_assoc]

end rule_CPP_65p1_8JCP

namespace rule_CPP_65p1_8FJCP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_65p1_8FJCP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Definition, first additional joint contributory period: the period commencing on January 1, 2019 or with the month in which the elder of the two spouses or common-law partners reaches 18 years of age, whichever is later, and ending (a) if both are contributors, with the month in which the later of their respective first additional contributory periods ends, or (b) if only one is a contributor, with the later of the month the contributor's first additional contributory period ends and the earlier of the month the non-contributor reaches 70 and the month an application for an assignment is approved." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_65p1_8FJCP, and_assoc]

end rule_CPP_65p1_8FJCP

namespace rule_CPP_65p1_8SJCP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_65p1_8SJCP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Definition, second additional joint contributory period: the period commencing on January 1, 2024 or with the month in which the elder of the two spouses or common-law partners reaches 18 years of age, whichever is later, and ending (a) if both are contributors, with the month in which the later of their respective second additional contributory periods ends, or (b) if only one is a contributor, with the later of the month the contributor's second additional contributory period ends and the earlier of the month the non-contributor reaches 70 and the month an application for an assignment is approved." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_65p1_8SJCP, and_assoc]

end rule_CPP_65p1_8SJCP

namespace rule_CPP_65p1_8COHAB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_65p1_8COHAB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Definition, period of cohabitation (for s. 65.1(9)): period of cohabitation has the prescribed meaning (the Regulations are a named gap), but in all cases is deemed to end with the month in which the joint contributory period ends." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_65p1_8COHAB, and_assoc]

end rule_CPP_65p1_8COHAB

namespace rule_CPP_65p1_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_65p1_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Portion of pension assignable: the portion of a contributor's retirement pension to be assigned to the spouse or common-law partner is the aggregate of (a) the s. 46(1)(a) portion of the pension, adjusted under s. 45, multiplied by 50 percent of the ratio of cohabitation months to joint contributory period months, (b) the s. 46(1)(b) portion multiplied by 50 percent of the ratio of cohabitation months to first additional joint contributory period months, and (c) the s. 46(1)(c) portion multiplied by 50 percent of the ratio of cohabitation months to second additional joint contributory period months (ss. 45 and 46(1) are encoded in cpp-retirement). Typed formula computes the aggregate of the three paragraph amounts; each paragraph's own computation multiplies by a ratio of two month counts, a variable division the Expr type cannot state, so the paragraph computations stay in prose (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_65p1_9, and_assoc]

end rule_CPP_65p1_9

namespace rule_CPP_65p1_10

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_65p1_10 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "When an assignment commences: an assignment under s. 65.1 commences with the month following the month in which the application for the assignment is approved." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_65p1_10, and_assoc]

end rule_CPP_65p1_10

namespace rule_CPP_65p1_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_65p1_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "When an assignment ceases: an assignment under s. 65.1 ceases with the earliest of (a) the month in which either spouse or common-law partner dies, (b) the twelfth month following the month the spouses or partners commence to live separate and apart within the meaning of s. 55.1(2)(a) and (b) (with references there read as references to spouses or common-law partners), (c) where s. 65.1(7) applies, the month the non-contributor becomes a contributor, (d) the month a decree absolute of divorce, a Divorce Act divorce judgment or a judgment of nullity is issued, and (e) the month following the month the Minister approves a written cancellation request or requests from both spouses or partners." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_65p1_11, and_assoc]

end rule_CPP_65p1_11

namespace rule_CPP_65p1_11p1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_65p1_11p1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "either spouse or either common-law partner" = true ∧
    x.premise "Assignment ceased under paragraph 65.1(11)(e)" = true ∧
    x.invoked "Request for reinstatement: where an assignment ceased under s. 65.1(11)(e) (joint written cancellation), either spouse or either common-law partner may make a request in writing to the Minister to have the assignment reinstated." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_65p1_11p1, and_assoc]

end rule_CPP_65p1_11p1

namespace rule_CPP_65p1_11p2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_65p1_11p2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "When reinstatement is effective: an assignment is reinstated on the first day of the month following the month in which the Minister approves the request under s. 65.1(11.1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_65p1_11p2, and_assoc]

end rule_CPP_65p1_11p2

namespace rule_CPP_65p1_12

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppPostRetirementSharing.rule_CPP_65p1_12 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Minister has approved an assignment under section 65.1" = true ∧
    x.performed "Notification of assignment: on the Minister's approval of an assignment under s. 65.1, both spouses or both common-law partners shall be notified in the prescribed manner." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppPostRetirementSharing.rule_CPP_65p1_12, and_assoc]

end rule_CPP_65p1_12

end CaLaw.Semantics.NextOtherCppPostRetirementSharing
