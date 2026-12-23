import CaLaw.Rules.CppDisability
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherCppDisability
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_CPP_42_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppDisability.rule_CPP_42_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Statutory disability test: (a) a person is considered disabled only if determined in prescribed manner to have a severe and prolonged mental or physical disability — (i) 'severe' only if incapable regularly of pursuing any substantially gainful occupation, and (ii) 'prolonged' only if likely to be long continued and of indefinite duration or likely to result in death; and (b) a person is deemed to have become or to have ceased to be disabled at the time determined in prescribed manner, but in no case (including late applicants under subpara. 44(1)(b)(ii)) earlier than 15 months before the time of making any application (maximum 15-month deemed-disabled lookback). 'Substantially gainful occupation', 'incapable regularly', and prescribed determination manner (CPP Regulations) are named gaps." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppDisability.rule_CPP_42_2, and_assoc]

end rule_CPP_42_2

namespace rule_CPP_44_1_DIS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppDisability.rule_CPP_44_1_DIS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Subject to Part II (including application and approval under s. 60(1), cpp-retirement)" = true ∧
    x.premise "For (b): contributor is under age 65, no retirement pension is payable, disabled under s. 42(2), and satisfies (i) MQP, (ii) late-application hypothetical test (disability pension would have been payable at the CPP-42-2 deemed disability date had the application been received earlier), or (iii) s. 55/55.1 credit-split hypothetical test (disability pension would have been payable at that deemed disability date had the s. 55 or 55.1 division of unadjusted pensionable earnings not occurred)" = true ∧
    x.premise "For (e): child of a disabled contributor satisfying (i) MQP, (ii) late-application hypothetical test (either disability benefit named in (e) would have been payable at the CPP-42-2 deemed disability date had the applicable application been received earlier), or (iii) s. 55/55.1 credit-split hypothetical test (either such disability benefit would have been payable at that deemed disability date had the s. 55 or 55.1 earnings division not occurred)" = true ∧
    x.premise "For (h): beneficiary of a retirement pension under age 65, disabled under s. 42(2), satisfying (i) s. 44(4) MQP ending after 2018, (ii) late-application hypothetical test (post-retirement disability benefit would have been payable at the CPP-42-2 deemed disability date had the application been received earlier), or (iii) s. 55/55.1 credit-split hypothetical test (post-retirement disability benefit would have been payable at that deemed disability date had the s. 55 or 55.1 earnings division not occurred)" = true ∧
    x.defeats "44(2)" = false ∧
    x.defeats "44(4)" = false ∧
    x.defeats "56(1)" = false ∧
    x.defeats "59(1)" = false ∧
    x.defeats "59.2" = false ∧
    x.defeats "69" = false ∧
    x.defeats "70(3)" = false ∧
    x.defeats "70.01" = false ∧
    x.defeats "74(2)" = false ∧
    x.defeats "this Part (unencoded provisions, e.g., s. 60(1))" = false ∧
    x.performed "Part II disability benefit entitlements: subject to Part II, (b) a disability pension shall be paid to a contributor under age 65 to whom no retirement pension is payable, who is disabled and meets (i) the minimum qualifying period (MQP), (ii) the late-application test (disability pension would have been payable at the deemed disability date under CPP-42-2 had the application for a disability pension been received earlier), or (iii) the s. 55/55.1 credit-split savings test (disability pension would have been payable at that deemed disability date had the s. 55 or 55.1 division of unadjusted pensionable earnings not occurred); (e) a disabled contributor's child's benefit shall be paid to each child of a disabled contributor (s. 42(1), named gap) meeting (i) MQP, (ii) the late-application test (either disability benefit named in (e) — a disability pension or post-retirement disability benefit — would have been payable at the deemed disability date under CPP-42-2 had the applicable application been received earlier), or (iii) the s. 55/55.1 credit-split savings test (either such disability benefit would have been payable at that deemed disability date had the s. 55 or 55.1 earnings division not occurred); and (h) a post-retirement disability benefit shall be paid to a disabled retirement-pension beneficiary under age 65 meeting (i) the s. 44(4) MQP ending after 2018, (ii) the late-application test (post-retirement disability benefit would have been payable at the deemed disability date under CPP-42-2 had the application for a post-retirement disability benefit been received earlier), or (iii) the s. 55/55.1 credit-split savings test (post-retirement disability benefit would have been payable at that deemed disability date had the s. 55 or 55.1 earnings division not occurred). Paras. (a), (c), (d), (f), (g) and ss. 55/55.1 belong to sibling blocks (partial coverage; prose conditions marked debt)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppDisability.rule_CPP_44_1_DIS, and_assoc]

end rule_CPP_44_1_DIS

namespace rule_CPP_44_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppDisability.rule_CPP_44_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "20(2)" = false ∧
    x.candidate "Minimum qualifying period (MQP) for disability pension and child's benefit: a contributor is deemed to meet the MQP only if they made base contributions on earnings >= basic exemption (without s. 20(2), cpp-contributions, named gap) for: (a)(i) at least 4 of the last 6 calendar years in their contributory period (or at least 4 years if fewer than 6 calendar years are in their contributory period), (a)(i.1) at least 25 calendar years in their contributory period of which at least 3 are in the last 6 calendar years, or (a)(ii) each year after the month of cessation of a previous disability benefit (para. (b) contributory-period rules starting at age 18 are partial coverage)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppDisability.rule_CPP_44_2, and_assoc]

end rule_CPP_44_2

namespace rule_CPP_44_2_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppDisability.rule_CPP_44_2_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Contributor is a late applicant under subparagraph 44(1)(b)(ii)" = true ∧
    x.premise "Base unadjusted pensionable earnings in the disability year are less than the Year's Basic Exemption" = true ∧
    x.candidate "Prorated Year's Basic Exemption for late disability applications (subpara. 44(1)(b)(ii)): for the year a late applicant would have been considered disabled where base unadjusted pensionable earnings are below the Year's Basic Exemption (YBE, cpp-contributions, named gap), the basic exemption is prorated to (nonExcludedMonths / 12) x YBE. Typed formula computes ybe x ((1/12) x nonExcludedMonths)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppDisability.rule_CPP_44_2_1, and_assoc]

end rule_CPP_44_2_1

namespace rule_CPP_44_2_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppDisability.rule_CPP_44_2_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Contributor is a late applicant who became disabled while a family allowance recipient in the year the child turned 7" = true ∧
    x.premise "Base UPE was below basic exemption (without s. 20(2))" = true ∧
    x.premise "Absent s. 44(2.2) no disability pension would be payable, but had they become disabled in the immediately preceding year one would have been payable under subpara. 44(1)(b)(ii)" = true ∧
    x.defeats "20(2)" = false ∧
    x.candidate "Child-rearing late-application MQP deeming: a late disability applicant (subpara. 44(1)(b)(ii)) is deemed to meet the MQP if (a) they became disabled in a month they were a family allowance recipient (s. 42(1), named gap), (b) in that year the child turned 7 and base UPE was below basic exemption (without s. 20(2), named gap), and (c) absent this subsection a disability pension would not be payable, but had they become disabled in the immediately preceding year a disability pension would have been payable under subpara. 44(1)(b)(ii) (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppDisability.rule_CPP_44_2_2, and_assoc]

end rule_CPP_44_2_2

namespace rule_CPP_44_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppDisability.rule_CPP_44_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "20(2)" = false ∧
    x.candidate "Minimum qualifying period (MQP) for post-retirement disability benefit (PRDB, para. 44(1)(h), and para. 44(1)(e) child's benefit when PRDB is payable): contributor is deemed to meet the MQP only if they made base contributions on earnings >= basic exemption (without s. 20(2), cpp-contributions, named gap) for (a) at least 4 of the last 6 calendar years in their contributory period, (b) at least 25 calendar years in their contributory period of which at least 3 are in the last 6 calendar years, or (c) each year after the month of cessation of a previous disability pension or PRDB." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppDisability.rule_CPP_44_4, and_assoc]

end rule_CPP_44_4

namespace rule_CPP_56_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppDisability.rule_CPP_56_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Basic monthly amount of disability pension: consists of (a) a flat-rate benefit (s. 56(2)) PLUS (b) 75% of the contributor's retirement pension calculated as the aggregate of (i) base portion (s. 56(3)), (ii) first additional portion (s. 56(3.1), named gap), and (iii) second additional portion (s. 56(3.2), named gap). Typed formula computes flatRate + 75% x (baseRet + firstAddRet + secondAddRet)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppDisability.rule_CPP_56_1, and_assoc]

end rule_CPP_56_1

namespace rule_CPP_56_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppDisability.rule_CPP_56_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Flat-rate disability benefit: (a) $91.06 in 1986; (b) $233.38 x 1987/1986 Pension Index ratio in 1987; (c) in 1988 and subsequent years, prior-year flat-rate benefit multiplied by the Pension Index ratio (s. 43, named gap). Typed formula computes post-1987 indexed flat-rate benefit: priorFlatRate x indexRatio." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppDisability.rule_CPP_56_2, and_assoc]

end rule_CPP_56_2

namespace rule_CPP_56_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppDisability.rule_CPP_56_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Base retirement-pension portion for disability pension (subpara. 56(1)(b)(i)): equals 25% of the contributor's average monthly pensionable earnings calculated under ss. 56(4)-(5). Typed formula computes 25% x avgMonthlyPE." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppDisability.rule_CPP_56_3, and_assoc]

end rule_CPP_56_3

namespace rule_CPP_56_4

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppDisability.rule_CPP_56_4.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppDisability.rule_CPP_56_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Contributor is deemed disabled after December 31, 1997" = true ∧
    x.defeats "48(2)" = false ∧
    x.defeats "48(4)" = false ∧
    x.candidate "Average monthly pensionable earnings for disability pension (post-1997): for a contributor deemed disabled after Dec 31, 1997, subject to ss. 48(2) and 48(4) (child-rearing & general drop-outs, named gaps), equals total pensionable earnings (ss. 50-51, cpp-retirement, named gap) divided by the greater of total months in the s. 56(5) contributory period and 48 months (prose formula debt: Expr lacks variable division)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppDisability.rule_CPP_56_4, and_assoc]

end rule_CPP_56_4

namespace rule_CPP_56_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppDisability.rule_CPP_56_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Disability contributory period (for s. 56(4)): starts the later of Jan 1, 1966 and age 18, ends with the month determined disabled under s. 44(1)(b), excluding prior disability months (para. (c)) and, for benefits payable for any month after December 1977, family-allowance child-rearing months in low-earnings years (para. (d), partial coverage)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppDisability.rule_CPP_56_5, and_assoc]

end rule_CPP_56_5

namespace rule_CPP_59_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppDisability.rule_CPP_59_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "59(2)" = false ∧
    x.candidate "Disabled contributor's child's benefit (full-time / under-18 dependent child): except for part-time students under s. 59(2), basic monthly amount is (a) $113.14 in 1991, (b) $113.14 indexed + $35 in 1992, and (c) in 1993 and subsequent years, prior-year amount multiplied by the Pension Index ratio (s. 43, named gap). Typed formula computes post-1992 indexed benefit: priorChildBenefit x indexRatio (also governs orphan's benefit in cpp-survivor-death)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppDisability.rule_CPP_59_1, and_assoc]

end rule_CPP_59_1

namespace rule_CPP_59_2

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppDisability.rule_CPP_59_2.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppDisability.rule_CPP_59_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Dependent child is a part-time student described in subpara. (b)(ii) of the s. 42(1) definition of dependent child" = true ∧
    x.candidate "Part-time student disabled contributor's child's benefit: for a part-time post-secondary dependent child (subpara. (b)(ii) of s. 42(1) definition, named gap), basic monthly amount equals 50% of the full para. 59(1)(c) amount. Typed formula computes 50% x fullChildBenefit." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppDisability.rule_CPP_59_2, and_assoc]

end rule_CPP_59_2

namespace rule_CPP_59p2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppDisability.rule_CPP_59p2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Post-retirement disability benefit (PRDB) amount: basic monthly amount is (a) $485.20 x 2019/2018 Pension Index ratio in 2019, and (b) in 2020 and subsequent years, prior-year PRDB multiplied by the Pension Index ratio (s. 43, named gap). Typed formula computes post-2019 indexed PRDB: priorPrdb x indexRatio." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppDisability.rule_CPP_59p2, and_assoc]

end rule_CPP_59p2

namespace rule_CPP_69

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppDisability.rule_CPP_69.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppDisability.rule_CPP_69 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Payment of a disability pension is approved" = true ∧
    x.defeats "62" = false ∧
    x.defeats "42(2)" = false ∧
    x.candidate "Commencement of disability pension: subject to s. 62 (named gap), payable monthly commencing with the 4th month following the month the applicant became disabled (3-month waiting period), EXCEPT if the applicant received a CPP or provincial disability pension within the prior 5 years: (a) payable the month next following disability, and (b) the 15-month lookback in para. 42(2)(b) is read as 12 months (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppDisability.rule_CPP_69, and_assoc]

end rule_CPP_69

namespace rule_CPP_70_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppDisability.rule_CPP_70_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Cessation of disability pension: ceases with the payment for (a) the month the beneficiary ceases to be disabled, (b) the month immediately before commencing a retirement pension under CPP or a provincial plan, (c) the month the beneficiary reaches age 65, or (d) the month of death." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppDisability.rule_CPP_70_1, and_assoc]

end rule_CPP_70_1

namespace rule_CPP_70_2

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppDisability.rule_CPP_70_2.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppDisability.rule_CPP_70_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Disability pension ceases because beneficiary reaches age 65" = true ∧
    x.candidate "Automatic conversion to retirement pension at age 65: where a disability pension ceases because the beneficiary reaches age 65, an application under s. 60 (cpp-retirement) is deemed made and received in the age-65 month for a retirement pension commencing the following month (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppDisability.rule_CPP_70_2, and_assoc]

end rule_CPP_70_2

namespace rule_CPP_70_3

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppDisability.rule_CPP_70_3.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppDisability.rule_CPP_70_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person who has commenced receiving a retirement pension" = true ∧
    x.premise "Person has commenced receiving a retirement pension under CPP or a provincial pension plan" = true ∧
    x.premise "Section 66.1 (or substantially similar provincial cancellation provision) does not apply" = true ∧
    x.defeats "66.1" = false ∧
    x.performed "Ineligibility for disability pension after retirement commencement: a person who commences to receive a retirement pension under CPP or a provincial pension plan is thereafter ineligible to apply or re-apply at any time for a CPP disability pension, EXCEPT as provided in s. 66.1 (cancellation within the prescribed period under s. 66.1, cpp-retirement / CPP Regulations) or a substantially similar provincial provision (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppDisability.rule_CPP_70_3, and_assoc]

end rule_CPP_70_3

namespace rule_CPP_70p01

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppDisability.rule_CPP_70p01.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppDisability.rule_CPP_70p01 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Payment of a post-retirement disability benefit is approved" = true ∧
    x.defeats "62" = false ∧
    x.defeats "42(2)" = false ∧
    x.candidate "Commencement of post-retirement disability benefit (PRDB): subject to s. 62 (named gap), payable monthly commencing with the 4th month following the post-Dec 2018 month the applicant became disabled, EXCEPT if the applicant received a CPP/provincial disability pension or PRDB within the prior 5 years: (a) payable the month next following disability, and (b) the 15-month lookback in para. 42(2)(b) is read as 12 months (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppDisability.rule_CPP_70p01, and_assoc]

end rule_CPP_70p01

namespace rule_CPP_70p02

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppDisability.rule_CPP_70p02 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Cessation of post-retirement disability benefit (PRDB): ceases with the payment for (a) the month the beneficiary ceases to be disabled, (b) the month the beneficiary reaches age 65, or (c) the month of death." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppDisability.rule_CPP_70p02, and_assoc]

end rule_CPP_70p02

namespace rule_CPP_70p1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppDisability.rule_CPP_70p1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a former disability pension or PRDB recipient who returned to work" = true ∧
    x.premise "Subject to section 70.1" = true ∧
    x.premise "Person ceased receiving a disability pension or PRDB due to returning to work" = true ∧
    x.premise "Person becomes incapable again of working within 2 years after the cessation month" = true ∧
    x.defeats "70.1(2)" = false ∧
    x.defeats "70.1(3) to (10)" = false ∧
    x.invoked "Fast-track disability reinstatement: subject to s. 70.1, a person whose disability pension or PRDB ceased because they returned to work is entitled to reinstatement if, within 2 years after the cessation month, they become incapable again of working. Remaining reinstatement rules in ss. 70.1(3)-(10) are named gaps (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppDisability.rule_CPP_70p1_1, and_assoc]

end rule_CPP_70p1_1

namespace rule_CPP_70p1_2

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppDisability.rule_CPP_70p1_2.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppDisability.rule_CPP_70p1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person requesting reinstatement of a disability pension or PRDB" = true ∧
    x.premise "Person requests reinstatement under section 70.1" = true ∧
    x.defeats "60(2), (4), (5) and (8) to (12)" = false ∧
    x.performed "Reinstatement request procedure: a reinstatement request shall be made to the Minister in accordance with the regulations (CPP Regulations, named gap); ss. 60(2), (4), (5), and (8)-(12) apply with necessary modifications (named gaps; prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppDisability.rule_CPP_70p1_2, and_assoc]

end rule_CPP_70p1_2

namespace rule_CPP_74_1

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppDisability.rule_CPP_74_1.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppDisability.rule_CPP_74_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a disabled contributor's child (or eligible payee person or agency)" = true ∧
    x.premise "Application is made on behalf of a disabled contributor's child" = true ∧
    x.invoked "Application for disabled contributor's child's benefit: may be made on behalf of the child by the child or by any other person or agency to whom the benefit would be payable under Part II if approved (also covers orphan's benefit in cpp-survivor-death; prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppDisability.rule_CPP_74_1, and_assoc]

end rule_CPP_74_1

namespace rule_CPP_74_2

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppDisability.rule_CPP_74_2.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppDisability.rule_CPP_74_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Payment of a disabled contributor's child's benefit is approved" = true ∧
    x.defeats "62" = false ∧
    x.candidate "Commencement of disabled contributor's child's benefit: subject to s. 62 (named gap), where approved, payable monthly commencing with the later of (i) the month the contributor's disability pension (CPP or provincial) or PRDB commences, and (ii) the month following the month the child was born or became a child of the contributor, but in no case earlier than the 12th month preceding the month following the month in which the application was received (maximum 11 months retroactive; para. (b) orphan's benefit belongs to cpp-survivor-death; prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppDisability.rule_CPP_74_2, and_assoc]

end rule_CPP_74_2

namespace rule_CPP_75_1

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppDisability.rule_CPP_75_1.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppDisability.rule_CPP_75_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Disabled contributor's child's benefit is payable to a child who has not reached 18 years of age" = true ∧
    x.performed "Payee for under-18 child's benefit: where a disabled contributor's child's benefit is payable to a child under age 18, payment must be made to the person or agency having decision-making responsibility for the child, or if none, to any person or agency the Minister directs (presumption in s. 75(2) is a named gap; prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppDisability.rule_CPP_75_1, and_assoc]

end rule_CPP_75_1

namespace rule_CPP_76_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppDisability.rule_CPP_76_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Cessation of disabled contributor's child's benefit: ceases with the payment for the month in which (a) the child ceases to be a dependent child (s. 42(1), named gap), (b) the child dies, (c) the contributor's disability pension or PRDB ceases for any reason other than reaching age 65, (d) the child is adopted by someone other than the contributor or spouse/partner (unless maintained as defined by regulation, named gap), or (e) the contributor ceases to have parenting time/decision-making responsibility (para. (e) partial coverage)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppDisability.rule_CPP_76_1, and_assoc]

end rule_CPP_76_1

end CaLaw.Semantics.NextOtherCppDisability
