import CaLaw.Rules.CppSurvivorDeathEntitlement
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherCppSurvivorDeathEntitlement
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_CPP_44_1_C

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44_1_C.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44_1_C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Subject to Part II, including the application gate in s. 60(1) (cpp-retirement)" = true ∧
    x.premise "The contributor is deceased" = true ∧
    x.premise "The contributor has made base contributions for not less than the minimum qualifying period" = true ∧
    x.defeats "this Part" = false ∧
    x.performed "Death benefit entitlement: subject to Part II, a death benefit shall be paid to the estate or succession of a deceased contributor who has made base contributions for not less than the minimum qualifying period (s. 44(3)). Paragraphs (a), (b), (d), (e), (f), (g) and (h) are other benefits (partial coverage of s. 44(1)). Prose conditions marked debt; the typed BenefitCond is the executable condition." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44_1_C, and_assoc]

end rule_CPP_44_1_C

namespace rule_CPP_44_1_D

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44_1_D.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44_1_D x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Subject to Part II" = true ∧
    x.premise "The payee is the survivor (s. 42(1)) of a deceased contributor" = true ∧
    x.premise "Minimum qualifying period (s. 44(3))" = true ∧
    x.premise "Before 2019: age 65, or under 65 and (35 at the death, or survivor with dependent children at the death, or disabled)" = true ∧
    x.premise "After 2018: no further age test" = true ∧
    x.defeats "this Part" = false ∧
    x.performed "Survivor's pension entitlement: subject to Part II, a survivor's pension shall be paid to the survivor of a deceased contributor who has made base contributions for not less than the minimum qualifying period. Before 2019 the survivor must have reached 65, or, if under 65, have reached 35 at the death, have then been a survivor with dependent children, or be disabled. After 2018 there is no age or disability test. 'Survivor', 'survivor with dependent children' and 'disabled' are s. 42 definitions (named gaps inside those statuses). Partial coverage of s. 44(1). Prose conditions marked debt; the typed BenefitCond is the executable condition." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44_1_D, and_assoc]

end rule_CPP_44_1_D

namespace rule_CPP_44_1_F

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44_1_F.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44_1_F x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Subject to Part II" = true ∧
    x.premise "The payee is an orphan (s. 42(1)) of a deceased contributor" = true ∧
    x.premise "Minimum qualifying period (s. 44(3))" = true ∧
    x.defeats "this Part" = false ∧
    x.performed "Orphan's benefit entitlement (the surviving child's benefit): subject to Part II, an orphan's benefit shall be paid to each orphan of a deceased contributor who has made base contributions for not less than the minimum qualifying period. 'Orphan' is s. 42(1) (named gap inside the status). The amount is s. 59, already encoded in cpp-disability. Partial coverage of s. 44(1). Prose conditions marked debt; the typed BenefitCond is the executable condition." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44_1_F, and_assoc]

end rule_CPP_44_1_F

namespace rule_CPP_44_3

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44_3.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "For the purposes of paragraphs 44(1)(c), (d) and (f)" = true ∧
    x.premise "Base contributions for at least one third of the years included wholly or partly in the contributory period, excluding from that period any month in a year after the year the contributor reaches 65 for which base unadjusted pensionable earnings were equal to or less than that year's basic exemption, and in no case for less than three years" = true ∧
    x.premise "Or base contributions for at least ten years" = true ∧
    x.candidate "Minimum qualifying period for the death benefit, the survivor's pension and the orphan's benefit: for paragraphs 44(1)(c), (d) and (f), a contributor is deemed to have made base contributions for not less than the minimum qualifying period only if they made base contributions during the contributory period (a) for at least one third of the total number of years included either wholly or partly in that period, excluding from the calculation of the contributory period any month in a year after the year the contributor reaches 65 for which that year's base unadjusted pensionable earnings were equal to or less than that year's basic exemption, and in no case for less than three years, or (b) for at least ten years. A year that lies only partly in the contributory period counts as one year in the one-third total. The one-third count, that exclusion and the three-year floor are inside the one-third status; ten years is the typed count. Contributory period, basic exemption and base unadjusted pensionable earnings are earlier blocks or named gaps. Prose conditions marked debt; the typed BenefitCond is the executable condition." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44_3, and_assoc]

end rule_CPP_44_3

namespace rule_CPP_44p1_1

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44p1_1.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44p1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Despite section 44" = true ∧
    x.premise "Minister informed and satisfied of a conviction for first or second degree murder or manslaughter of the contributor" = true ∧
    x.premise "Death benefit: the individual would have been entitled under s. 71" = true ∧
    x.premise "Orphan's benefit: the Minister is informed and satisfied that the individual was convicted, received an adult sentence for that murder or manslaughter, and is 18 or older" = true ∧
    x.performed "Disqualification for murder or manslaughter of the contributor: despite s. 44, a survivor's pension, death benefit or orphan's benefit is not payable if the Minister is informed and satisfied that the individual was convicted of first or second degree murder or manslaughter of the contributor. The death-benefit case is the person who would have been entitled under s. 71. For the orphan's benefit, that same satisfaction covers the conviction, an adult sentence for that murder or manslaughter, and age 18 or older; the sentence and the age are not free-standing facts outside the Minister's satisfaction. Murder and manslaughter are defined in ss. 44.1(6) and (7). Prose conditions marked debt; the typed BenefitCond is the executable condition." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44p1_1, and_assoc]

end rule_CPP_44p1_1

namespace rule_CPP_44p1_2

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44p1_2.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44p1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Minister informed and satisfied that the conviction was reversed, the charges withdrawn, or the proceedings stayed and not recommenced within the required time" = true ∧
    x.premise "All rights of appeal have been exhausted" = true ∧
    x.performed "Reinstatement when the conviction is reversed, the charges are withdrawn, or the proceedings were stayed and not recommenced within the required time, and all rights of appeal are exhausted: the pension or benefit is reinstated and any amount recovered is repaid. The required time period is not stated in the Act (named gap). Prose conditions marked debt; the typed BenefitCond is the executable condition." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44p1_2, and_assoc]

end rule_CPP_44p1_2

namespace rule_CPP_44p1_3

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44p1_3.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44p1_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Convicted by a court outside Canada" = true ∧
    x.premise "The offence would have been first or second degree murder or manslaughter if committed in Canada" = true ∧
    x.invoked "Foreign conviction: if an individual was convicted outside Canada of an offence that would have been first or second degree murder or manslaughter if committed in Canada, the Minister may deem that conviction to be such a conviction for the purposes of s. 44.1. Prose conditions marked debt; the typed BenefitCond is the executable condition." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44p1_3, and_assoc]

end rule_CPP_44p1_3

namespace rule_CPP_44p1_4

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44p1_4.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44p1_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The individual received a pension or benefit referred to in s. 44.1" = true ∧
    x.premise "The Minister is subsequently informed and satisfied that the individual has been convicted of first or second degree murder or manslaughter of the contributor" = true ∧
    x.candidate "Recovery after a later conviction: an individual who received a pension or benefit referred to in s. 44.1, and about whom the Minister is subsequently informed and satisfied of a conviction for murder or manslaughter of the contributor, is deemed not to have been entitled. The amount is a debt due to Her Majesty under s. 66 (cpp-adjustments-admin, named gap), including amounts paid before the conviction, and the Minister shall recover it. Prose conditions marked debt; the typed BenefitCond is the executable condition." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44p1_4, and_assoc]

end rule_CPP_44p1_4

namespace rule_CPP_44p1_5

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44p1_5.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44p1_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The Minister is informed of the conviction" = true ∧
    x.premise "The information may be before, on or after the coming into force" = true ∧
    x.candidate "For greater certainty, s. 44.1 applies to a first or second degree murder or manslaughter conviction of which the Minister is informed before, on or after the coming into force of the section. Prose conditions marked debt; the typed BenefitCond is the executable condition." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44p1_5, and_assoc]

end rule_CPP_44p1_5

namespace rule_CPP_44p1_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44p1_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For s. 44.1, first or second degree murder means murder within the meaning of section 231 of the Criminal Code. The Criminal Code text is a named gap." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44p1_6, and_assoc]

end rule_CPP_44p1_6

namespace rule_CPP_44p1_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44p1_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For s. 44.1, manslaughter means manslaughter within the meaning of the Criminal Code. The Criminal Code text is a named gap." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44p1_7, and_assoc]

end rule_CPP_44p1_7

namespace rule_CPP_44p1_8

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44p1_8.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44p1_8 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The individual is convicted of manslaughter" = true ∧
    x.premise "Released on the conditions prescribed in a probation order under Criminal Code paragraph 731(1)(a)" = true ∧
    x.defeats "44.1(1)" = false ∧
    x.defeats "44.1(2)" = false ∧
    x.defeats "44.1(3)" = false ∧
    x.defeats "44.1(4)" = false ∧
    x.candidate "Probation exception: s. 44.1 does not apply to an individual convicted of manslaughter who is released on the conditions prescribed in a probation order under Criminal Code paragraph 731(1)(a). The prescribed conditions and the Criminal Code paragraph are named gaps. Prose conditions marked debt; the typed BenefitCond is the executable condition." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44p1_8, and_assoc]

end rule_CPP_44p1_8

namespace rule_CPP_44p2

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44p2.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44p2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Despite paragraph 44(1)(d)" = true ∧
    x.premise "On or after 1 January 2025, a division under paragraph 55.1(1)(b)" = true ∧
    x.premise "Unless, at the time of the contributor's death, the individual had been cohabiting with the contributor in a new conjugal relationship for a continuous period of at least one year" = true ∧
    x.performed "Credit-split bar: despite paragraph 44(1)(d), a survivor's pension is not payable by reason of the contributor's death if, on or after 1 January 2025, a division of unadjusted pensionable earnings has taken place under paragraph 55.1(1)(b) between the contributor and that individual, unless at the death they had been cohabiting in a new conjugal relationship for a continuous period of at least one year. Sections 55 to 55.3 are cpp-adjustments-admin (named gap). Prose conditions marked debt; the typed BenefitCond is the executable condition." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_44p2, and_assoc]

end rule_CPP_44p2

namespace rule_CPP_63_1

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63_1.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person whose spouse has died" = true ∧
    x.premise "The person remarries when no survivor's pension is payable" = true ∧
    x.premise "During that remarriage, no survivor's pension is payable" = true ∧
    x.premise "If a later spouse dies and a pension would be payable on application, the deceased spouse is the one named in the application" = true ∧
    x.performed "Remarriage before a survivor's pension is payable: no survivor's pension is payable during the remarriage. If, after the death of the spouse of that or any later remarriage, a survivor's pension would be payable on application, the deceased spouse for the Act is deemed to be the spouse named in the application. Section 63.1(1) gates this rule for a remarriage after that section comes into force. The s. 2 definition of spouse is repealed; s. 63 still uses the word. Prose conditions marked debt; the typed BenefitCond is the executable condition." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63_1, and_assoc]

end rule_CPP_63_1

namespace rule_CPP_63_2

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63_2.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "A survivor's pension is being paid" = true ∧
    x.premise "The person remarries" = true ∧
    x.performed "A survivor's pension being paid is discontinued commencing with the month after the month in which the beneficiary remarries. Section 63.1(1) gates this rule for a remarriage after that section comes into force. Prose conditions marked debt; the typed BenefitCond is the executable condition." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63_2, and_assoc]

end rule_CPP_63_2

namespace rule_CPP_63_3

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63_3.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person whose survivor's pension was discontinued under subsection 63(2)" = true ∧
    x.premise "The survivor's pension was discontinued under subsection 63(2)" = true ∧
    x.premise "The spouse of the later marriage dies" = true ∧
    x.premise "An application is made" = true ∧
    x.invoked "If the spouse of a person whose survivor's pension was discontinued under s. 63(2) dies, that person may on application be paid the greater of the discontinued pension and the pension that would have been payable because of that death if none had been payable before. The two amounts are computed under s. 58 (cpp-survivor-death-amounts, named gap); this rule does not recompute them. Section 63(8) limits who s. 63(3) still applies to. Prose conditions marked debt; the typed BenefitCond is the executable condition." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63_3, and_assoc]

end rule_CPP_63_3

namespace rule_CPP_63_4

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63_4.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The survivor's pension was discontinued under subsection 63(2)" = true ∧
    x.premise "The marriage ends otherwise than by the death of the spouse" = true ∧
    x.performed "If the marriage of a person whose survivor's pension was discontinued under s. 63(2) ends other than by the spouse's death, the pension previously payable becomes payable again. Section 63(9) limits who s. 63(4) still applies to. Prose conditions marked debt; the typed BenefitCond is the executable condition." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63_4, and_assoc]

end rule_CPP_63_4

namespace rule_CPP_63_5

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63_5.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The pension was discontinued under subsection 63(2)" = true ∧
    x.premise "It, or a pension equal to it, later becomes payable" = true ∧
    x.candidate "Where a survivor's pension discontinued under s. 63(2) later becomes payable again, or a pension equal to it becomes payable, the basic monthly amount is calculated as though the pension had not been discontinued. Section 63(10) takes this rule out for a pension that becomes payable under s. 63.1. The basic amount is s. 45(1) (cpp-retirement). The calculation treats the discontinued pension as not discontinued. Prose conditions marked debt; the typed BenefitCond is the executable condition." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63_5, and_assoc]

end rule_CPP_63_5

namespace rule_CPP_63_6

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63_6.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "More than one survivor's pension would otherwise be payable at the same time under this Act, or under this Act and a provincial pension plan" = true ∧
    x.performed "Only one survivor's pension is payable. If more than one would be payable at the same time under this Act, or one under this Act and one under a provincial pension plan, the amount is the greatest or greater of them. The compared amounts are not recomputed here (s. 58 is the amounts sub-block; a provincial pension plan is CPP-3-PPP). Prose conditions marked debt; the typed BenefitCond is the executable condition." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63_6, and_assoc]

end rule_CPP_63_6

namespace rule_CPP_63_7

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63_7.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63_7 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The contributor dies within one year after the marriage" = true ∧
    x.premise "The Minister is not satisfied that, at the marriage, the contributor's condition of health justified an expectation of surviving for at least one year thereafter" = true ∧
    x.performed "If a contributor dies within one year after the marriage, no survivor's pension is payable to the survivor unless the Minister is satisfied that, at the marriage, the contributor's health justified an expectation of surviving at least one year. Section 63(7.1) states when this subsection does not apply. Prose conditions marked debt; the typed BenefitCond is the executable condition." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63_7, and_assoc]

end rule_CPP_63_7

namespace rule_CPP_63_7_1

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63_7_1.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63_7_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Subsection 63(7) does not apply if the aggregate is one year or more of (a) cohabitation during the marriage and (b) cohabitation in a conjugal relationship immediately before the marriage" = true ∧
    x.defeats "63(7)" = false ∧
    x.candidate "Subsection 63(7) does not apply if the cohabitation during the marriage and the conjugal cohabitation immediately before the marriage aggregate to one year or more. Prose conditions marked debt; the typed BenefitCond is the executable condition." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63_7_1, and_assoc]

end rule_CPP_63_7_1

namespace rule_CPP_63_8

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63_8.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63_8 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "An application under subsection 63(3) is pending on the coming into force of section 63.1" = true ∧
    x.defeats "63(3)" = false ∧
    x.candidate "Subsection 63(3) applies only to a person who has made an application under that subsection that is pending when s. 63.1 comes into force. Prose conditions marked debt; the typed BenefitCond is the executable condition." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63_8, and_assoc]

end rule_CPP_63_8

namespace rule_CPP_63_9

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63_9.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63_9 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The marriage ends, other than by death, before section 63.1 comes into force" = true ∧
    x.defeats "63(4)" = false ∧
    x.candidate "Subsection 63(4) applies only to a person whose marriage ends as that subsection describes before s. 63.1 comes into force. Prose conditions marked debt; the typed BenefitCond is the executable condition." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63_9, and_assoc]

end rule_CPP_63_9

namespace rule_CPP_63_10

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63_10.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63_10 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The survivor's pension becomes payable under section 63.1" = true ∧
    x.defeats "63(5)" = false ∧
    x.candidate "Subsection 63(5) does not apply to a survivor's pension that becomes payable under section 63.1. Prose conditions marked debt; the typed BenefitCond is the executable condition." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63_10, and_assoc]

end rule_CPP_63_10

namespace rule_CPP_63p1_1

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63p1_1.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63p1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The person remarries after section 63.1 comes into force" = true ∧
    x.defeats "63(1)" = false ∧
    x.defeats "63(2)" = false ∧
    x.candidate "Subsections 63(1) and 63(2) do not apply to a person who remarries after s. 63.1 comes into force. Prose conditions marked debt; the typed BenefitCond is the executable condition." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63p1_1, and_assoc]

end rule_CPP_63p1_1

namespace rule_CPP_63p1_2

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63p1_2.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63p1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person, or a prescribed person on their behalf" = true ∧
    x.premise "Before s. 63.1(1) comes into force, s. 63(1) prevented the pension or s. 63(2) discontinued it" = true ∧
    x.premise "The person is not being paid a survivor's pension when s. 63.1 comes into force" = true ∧
    x.premise "The application is in writing" = true ∧
    x.invoked "Where, before s. 63.1(1) comes into force, a survivor's pension did not become payable because of s. 63(1), or payment was discontinued under s. 63(2), and the person is not being paid a survivor's pension when s. 63.1 comes into force, an application in writing may be made for commencement or reinstatement. A prescribed other person may apply (Canada Pension Plan Regulations, named gap). Prose conditions marked debt; the typed BenefitCond is the executable condition." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63p1_2, and_assoc]

end rule_CPP_63p1_2

namespace rule_CPP_63p1_3

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63p1_3.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63p1_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The Minister approves an application under subsection 63.1(2)" = true ∧
    x.candidate "On approval of an application under s. 63.1(2), a survivor's pension is payable for each month commencing with the later of the month s. 63.1 comes into force and the eleventh month before the month the application is received. Prose conditions marked debt; the typed BenefitCond is the executable condition." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63p1_3, and_assoc]

end rule_CPP_63p1_3

namespace rule_CPP_63p1_4

abbrev CaseFacts := Findings (BenefitClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63p1_4.benefitCond.any (evalBenefitCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63p1_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A survivor's pension becomes payable under section 63.1" = true ∧
    x.candidate "Where a survivor's pension becomes payable under s. 63.1, its basic monthly amount is calculated under s. 58 as though, for a person blocked by s. 63(1), the pension had become payable when it would have, and, for a person discontinued under s. 63(2), payment had not been discontinued. Section 58 is cpp-survivor-death-amounts (named gap); this rule does not recompute it. Prose conditions marked debt; the typed BenefitCond is the executable condition." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppSurvivorDeathEntitlement.rule_CPP_63p1_4, and_assoc]

end rule_CPP_63p1_4

end CaLaw.Semantics.NextOtherCppSurvivorDeathEntitlement
