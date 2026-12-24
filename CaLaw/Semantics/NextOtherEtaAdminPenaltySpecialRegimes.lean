import CaLaw.Rules.EtaAdminPenaltySpecialRegimes
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherEtaAdminPenaltySpecialRegimes
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_ETA_285_01_1_ECR

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_01_1_ECR x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 285.01, electronic cash register means a device that keeps a register or supporting documents through the means of an electronic device or computer system designed to record transaction data or any other electronic point-of-sale system." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_01_1_ECR, and_assoc]

end rule_ETA_285_01_1_ECR

namespace rule_ETA_285_01_1_ESSD

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_01_1_ESSD x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 285.01, electronic suppression of sales device means (a) a software program that falsifies the records of electronic cash registers, including transaction data and transaction reports; or (b) a hidden programming option, preinstalled or installed later, embedded in the operating system of an electronic cash register or hardwired into it, that may be used to create a virtual second till, or may eliminate or manipulate transaction records (preserved in digital formats or not) in order to represent the actual or manipulated record of transactions in the electronic cash register." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_01_1_ESSD, and_assoc]

end rule_ETA_285_01_1_ESSD

namespace rule_ETA_285_01_2_a

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_01_2_a x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person that uses, or participates in the use of, a suppression device" = true ∧
    x.premise "the person uses, or knowingly or under circumstances attributable to neglect, carelessness or wilful default participates in, assents to or acquiesces in the use of, an electronic suppression of sales device or a similar device or software" = true ∧
    x.premise "the device or software is used in relation to records that are required to be kept by any person under section 286" = true ∧
    x.premise "paragraph (b) does not apply (the Minister had not already assessed the person a penalty under s. 285.01 or ITA s. 163.3 when the action occurred)" = true ∧
    x.defeats "285.01(2)(b)" = false ∧
    x.incident "Every person that uses, or that knowingly or under circumstances attributable to neglect, carelessness or wilful default participates in, assents to or acquiesces in the use of, an electronic suppression of sales device or a similar device or software in relation to records required to be kept by any person under s. 286 is liable to a penalty of $5,000, unless para. (b) applies." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_01_2_a, and_assoc]

end rule_ETA_285_01_2_a

namespace rule_ETA_285_01_2_b

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_01_2_b x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person that uses, or participates in the use of, a suppression device" = true ∧
    x.premise "the person is liable under the opening words of s. 285.01(2)" = true ∧
    x.premise "the action of the person occurs after the Minister has assessed a penalty payable by the person under s. 285.01 or s. 163.3 of the Income Tax Act" = true ∧
    x.incident "The s. 285.01(2) penalty is $50,000 if the person's action occurs after the Minister has assessed a penalty payable by the person under s. 285.01 or under s. 163.3 of the Income Tax Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_01_2_b, and_assoc]

end rule_ETA_285_01_2_b

namespace rule_ETA_285_01_3_a

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_01_3_a x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person that acquires or possesses a suppression device or a right in respect of one" = true ∧
    x.premise "the person acquires or possesses an electronic suppression of sales device or a right in respect of one" = true ∧
    x.premise "the device is, or is intended to be, capable of being used in relation to records that are required to be kept by any person under section 286" = true ∧
    x.premise "paragraph (b) does not apply" = true ∧
    x.defeats "285.01(3)(b)" = false ∧
    x.incident "Every person that acquires or possesses an electronic suppression of sales device, or a right in respect of one, that is, or is intended to be, capable of being used in relation to records required to be kept by any person under s. 286 is liable to a penalty of $5,000, unless para. (b) applies." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_01_3_a, and_assoc]

end rule_ETA_285_01_3_a

namespace rule_ETA_285_01_3_b

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_01_3_b x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person that acquires or possesses a suppression device or a right in respect of one" = true ∧
    x.premise "the person is liable under the opening words of s. 285.01(3)" = true ∧
    x.premise "the action of the person occurs after the Minister has assessed a penalty payable by the person under s. 285.01 or s. 163.3 of the Income Tax Act" = true ∧
    x.incident "The s. 285.01(3) penalty is $50,000 if the person's action occurs after the Minister has assessed a penalty payable by the person under s. 285.01 or s. 163.3 of the Income Tax Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_01_3_b, and_assoc]

end rule_ETA_285_01_3_b

namespace rule_ETA_285_01_4_a

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_01_4_a x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person that makes available, or services, a suppression device" = true ∧
    x.premise "the person designs, develops, manufactures, possesses for sale, offers for sale, sells, transfers or otherwise makes available to another person, or supplies installation, upgrade or maintenance services for, an electronic suppression of sales device" = true ∧
    x.premise "the device is, or is intended to be, capable of being used in relation to records that are required to be kept by any person under section 286" = true ∧
    x.premise "neither paragraph (b) nor paragraph (c) applies" = true ∧
    x.defeats "285.01(4)(b)" = false ∧
    x.defeats "285.01(4)(c)" = false ∧
    x.incident "Every person that designs, develops, manufactures, possesses for sale, offers for sale, sells, transfers or otherwise makes available to another person, or supplies installation, upgrade or maintenance services for, an electronic suppression of sales device that is, or is intended to be, capable of being used in relation to records required to be kept by any person under s. 286 is liable to a penalty of $10,000, unless para. (b) or (c) applies." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_01_4_a, and_assoc]

end rule_ETA_285_01_4_a

namespace rule_ETA_285_01_4_b

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_01_4_b x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person that makes available, or services, a suppression device" = true ∧
    x.premise "the person is liable under the opening words of s. 285.01(4)" = true ∧
    x.premise "the action of the person occurs after the Minister has assessed a penalty payable by the person under s. 285.01(2) or (3) or s. 163.3(2) or (3) of the Income Tax Act" = true ∧
    x.premise "paragraph (c) does not apply" = true ∧
    x.defeats "285.01(4)(c)" = false ∧
    x.incident "The s. 285.01(4) penalty is $50,000 if the person's action occurs after the Minister has assessed a penalty payable by the person under s. 285.01(2) or (3) or s. 163.3(2) or (3) of the Income Tax Act, unless para. (c) applies." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_01_4_b, and_assoc]

end rule_ETA_285_01_4_b

namespace rule_ETA_285_01_4_c

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_01_4_c x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person that makes available, or services, a suppression device" = true ∧
    x.premise "the person is liable under the opening words of s. 285.01(4)" = true ∧
    x.premise "the action of the person occurs after the Minister has assessed a penalty payable by the person under s. 285.01(4) or s. 163.3(4) of the Income Tax Act" = true ∧
    x.incident "The s. 285.01(4) penalty is $100,000 if the person's action occurs after the Minister has assessed a penalty payable by the person under s. 285.01(4) or s. 163.3(4) of the Income Tax Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_01_4_c, and_assoc]

end rule_ETA_285_01_4_c

namespace rule_ETA_285_01_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_01_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the Minister has, at a particular time, assessed a penalty payable by the person under s. 285.01" = true ∧
    x.premise "the other penalty would be under s. 285.01 and in respect of an action of the person that occurred before that time" = true ∧
    x.performed "Despite s. 296, if at any time the Minister assesses a penalty payable by a person under s. 285.01, the Minister is not to assess, at or after that time, another penalty payable by the person under s. 285.01 in respect of an action of the person that occurred before that time." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_01_5, and_assoc]

end rule_ETA_285_01_5

namespace rule_ETA_285_01_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_01_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person assessed a penalty under s. 285.01" = true ∧
    x.premise "the penalty is assessed under s. 285.01" = true ∧
    x.premise "the defence relied on is that the person exercised due diligence to prevent the action from occurring" = true ∧
    x.premise "s. 285.01(7) does not provide otherwise" = true ∧
    x.defeats "285.01(7)" = false ∧
    x.performed "Except as s. 285.01(7) provides, a person has no defence to a penalty assessed under s. 285.01 by reason of having exercised due diligence to prevent the action from occurring." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_01_6, and_assoc]

end rule_ETA_285_01_6

namespace rule_ETA_285_01_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_01_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person liable under s. 285.01(3) or (4)" = true ∧
    x.premise "the penalty would be under s. 285.01(3) or (4)" = true ∧
    x.premise "the person exercised the degree of care, diligence and skill that a reasonably prudent person would have exercised in comparable circumstances to prevent the action from occurring" = true ∧
    x.defeats "285.01(3)(a)" = false ∧
    x.defeats "285.01(3)(b)" = false ∧
    x.defeats "285.01(4)(a)" = false ∧
    x.defeats "285.01(4)(b)" = false ∧
    x.defeats "285.01(4)(c)" = false ∧
    x.candidate "A person is not liable for a penalty under s. 285.01(3) or (4) in respect of an action if the person exercised the degree of care, diligence and skill that a reasonably prudent person would have exercised in comparable circumstances to prevent the action." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_01_7, and_assoc]

end rule_ETA_285_01_7

namespace rule_ETA_285_01_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_01_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "an assessment of a penalty under s. 285.01 is vacated" = true ∧
    x.candidate "For s. 285.01, if an assessment of a penalty under s. 285.01 is vacated, the penalty is deemed never to have been assessed (so it does not trigger the higher amounts in s. 285.01(2)(b), (3)(b) and (4)(b) and (c), nor the limitation in s. 285.01(5))." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_01_8, and_assoc]

end rule_ETA_285_01_8

namespace rule_ETA_285_02

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_02 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the recipient of a supply" = true ∧
    x.premise "the person is the recipient of a supply of property or a service" = true ∧
    x.premise "the recipient evades or attempts to evade the payment or collection of tax payable by the recipient under Division II in respect of the supply" = true ∧
    x.premise "the recipient does so by providing false information to a particular person that is registered or required to be registered under Subdivision E of Division II or, if the recipient is a consumer of the property or service, by providing to the particular person evidence that the recipient is registered under Subdivision D of Division V" = true ∧
    x.incident "In addition to any other Part IX penalty, the recipient of a supply of property or a service that evades or attempts to evade the payment or collection of Division II tax payable by the recipient on the supply, by giving false information to a person registered or required to be registered under Subdivision E of Division II, or (for a consumer) by giving that person evidence that the recipient is registered under Subdivision D of Division V, is liable to a penalty equal to the greater of $250 and 50% of the tax evaded or attempted to be evaded. taxEvaded is the amount of tax that has been evaded or attempted to be evaded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_02, and_assoc]

end rule_ETA_285_02

namespace rule_ETA_285_03_1_GE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_03_1_GE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 285.03, gross entitlements of a person at any time, in respect of a planning activity of the person, means all amounts to which the person, or another person not dealing at arm's length with the person, is entitled, before or after that time and absolutely or contingently, to receive or obtain in respect of the activity." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_03_1_GE, and_assoc]

end rule_ETA_285_03_1_GE

namespace rule_ETA_285_03_1_PA

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_03_1_PA x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 285.03, planning activity has the same meaning as in s. 285.1(1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_03_1_PA, and_assoc]

end rule_ETA_285_03_1_PA

namespace rule_ETA_285_03_1_S325P

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_03_1_S325P x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 285.03, section 325 avoidance planning by a person means a planning activity in respect of a transaction or series of transactions that (a) is, or is part of, a section 325 avoidance transaction, and (b) has as one of its purposes to (i) reduce a transferee's joint and several, or solidary, liability under s. 325 for an amount payable or remittable under Part IX by a transferor (or that would be payable or remittable by the transferor but for a transaction or series in which an amount that is or may be relevant in determining any Part IX obligations or entitlements of a person that dealt at arm's length with the transferor or transferee immediately before the transaction or series is used directly or indirectly to provide a tax benefit for the transferor or transferee), or (ii) reduce the ability of the person or another person to pay any amount payable or remittable, or that may become so, under Part IX." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_03_1_S325P, and_assoc]

end rule_ETA_285_03_1_S325P

namespace rule_ETA_285_03_1_S325T

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_03_1_S325T x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 285.03, section 325 avoidance transaction means a transaction or series of transactions for which (a) the conditions in s. 325(5)(a) or (b) are met, or (b) if s. 325(5) applied to it, the amount under s. 325(5)(c)(ii) would exceed the amount under s. 325(5)(c)(i)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_03_1_S325T, and_assoc]

end rule_ETA_285_03_1_S325T

namespace rule_ETA_285_03_1_TB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_03_1_TB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 285.03, tax benefit has the same meaning as in s. 285.1(1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_03_1_TB, and_assoc]

end rule_ETA_285_03_1_TB

namespace rule_ETA_285_03_1_TX

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_03_1_TX x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 285.03, transaction includes an arrangement or event (an inclusive definition)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_03_1_TX, and_assoc]

end rule_ETA_285_03_1_TX

namespace rule_ETA_285_03_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_03_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person that engages or participates in section 325 avoidance planning" = true ∧
    x.premise "the person engages in, participates in, assents to or acquiesces in a planning activity" = true ∧
    x.premise "the person knows, or would reasonably be expected to know but for circumstances amounting to gross negligence, that the planning activity is section 325 avoidance planning" = true ∧
    x.incident "Every person that engages in, participates in, assents to or acquiesces in a planning activity that they know, or would reasonably be expected to know but for circumstances amounting to gross negligence, is section 325 avoidance planning is liable to a penalty equal to the lesser of (a) 50% of the amount payable or remittable under Part IX whose joint and several, or solidary, liability was sought to be avoided through the planning, and (b) $100,000 plus the person's gross entitlements in respect of the planning at the time the notice of assessment of the penalty is sent. amountSoughtToBeAvoided is the para. (a) amount; grossEntitlements is the s. 285.03(1) amount at that time." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_03_2, and_assoc]

end rule_ETA_285_03_2

namespace rule_ETA_285_03_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_03_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person who provided clerical or secretarial services" = true ∧
    x.premise "the person's only involvement is having provided clerical services or secretarial services with respect to the planning" = true ∧
    x.defeats "285.03(2)" = false ∧
    x.candidate "Section 285.03(2) does not apply to a person solely because the person provided clerical services or secretarial services with respect to the planning." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_03_3, and_assoc]

end rule_ETA_285_03_3

namespace rule_ETA_285_1_1_CC

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_1_CC x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 285.1, culpable conduct means conduct, whether an act or a failure to act, that (a) is tantamount to intentional conduct, (b) shows an indifference as to whether Part IX is complied with, or (c) shows a wilful, reckless or wanton disregard of the law." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_1_CC, and_assoc]

end rule_ETA_285_1_1_CC

namespace rule_ETA_285_1_1_ENT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_1_ENT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 285.1, entity includes an association, a corporation, a fund, a joint venture, an organization, a partnership, a syndicate and a trust (an inclusive definition)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_1_ENT, and_assoc]

end rule_ETA_285_1_1_ENT

namespace rule_ETA_285_1_1_EA

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_1_EA x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 285.1, excluded activity, in respect of a false statement, means (a) promoting or selling (as principal or agent, directly or indirectly) an arrangement, entity, plan, property or scheme (the arrangement) where it can reasonably be considered that one of the main purposes of a person's participation in it is to obtain a tax benefit, or (b) accepting (as principal or agent, directly or indirectly) consideration in respect of the promotion or sale of an arrangement." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_1_EA, and_assoc]

end rule_ETA_285_1_1_EA

namespace rule_ETA_285_1_1_FS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_1_FS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 285.1, false statement includes a statement that is misleading because of an omission from the statement (an inclusive definition)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_1_FS, and_assoc]

end rule_ETA_285_1_1_FS

namespace rule_ETA_285_1_1_GC

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_1_GC x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 285.1, gross compensation of a particular person at any time, in respect of a false statement that could be used by or on behalf of another person, means all amounts to which the particular person, or any person not dealing at arm's length with them, is entitled, before or after that time and absolutely or contingently, to receive or obtain in respect of that statement." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_1_GC, and_assoc]

end rule_ETA_285_1_1_GC

namespace rule_ETA_285_1_1_GE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_1_GE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 285.1, gross entitlements of a person at any time, in respect of a planning activity or a valuation activity of the person, means all amounts to which the person, or another person not dealing at arm's length with the person, is entitled, before or after that time and absolutely or contingently, to receive or obtain in respect of the activity." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_1_GE, and_assoc]

end rule_ETA_285_1_1_GE

namespace rule_ETA_285_1_1_PART

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_1_PART x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 285.1, participate includes (a) causing a subordinate to act or to omit information, and (b) knowing of, and not making a reasonable attempt to prevent, the participation by a subordinate in an act or an omission of information (an inclusive definition)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_1_PART, and_assoc]

end rule_ETA_285_1_1_PART

namespace rule_ETA_285_1_1_PA

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_1_PA x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 285.1, planning activity includes (a) organizing or creating, or assisting in organizing or creating, an arrangement, an entity, a plan or a scheme, and (b) participating, directly or indirectly, in selling an interest in, or in promoting, an arrangement, an entity, a plan, a property or a scheme (an inclusive definition)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_1_PA, and_assoc]

end rule_ETA_285_1_1_PA

namespace rule_ETA_285_1_1_PROP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_1_PROP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 285.1, property has the meaning assigned by s. 248(1) of the Income Tax Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_1_PROP, and_assoc]

end rule_ETA_285_1_1_PROP

namespace rule_ETA_285_1_1_SUB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_1_SUB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 285.1, subordinate, in respect of a particular person, includes any other person over whose activities the particular person has direction, supervision or control, whether or not an employee of the particular person or of another person; but where the particular person is a member of a partnership, the other person is not a subordinate solely because of that membership." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_1_SUB, and_assoc]

end rule_ETA_285_1_1_SUB

namespace rule_ETA_285_1_1_TB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_1_TB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 285.1, tax benefit means a reduction, avoidance or deferral of tax, net tax or another amount payable under Part IX, or an increase in a refund or rebate under Part IX." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_1_TB, and_assoc]

end rule_ETA_285_1_1_TB

namespace rule_ETA_285_1_1_VA

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_1_VA x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 285.1, valuation activity of a person means anything done by the person in determining the value of a property or a service." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_1_VA, and_assoc]

end rule_ETA_285_1_1_VA

namespace rule_ETA_285_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person who makes or furnishes, participates in the making of, or causes another person to make or furnish, a false statement" = true ∧
    x.premise "the person makes or furnishes, participates in the making of, or causes another person to make or furnish a statement" = true ∧
    x.premise "the person knows, or would reasonably be expected to know but for circumstances amounting to culpable conduct, that it is a false statement" = true ∧
    x.premise "the false statement could be used by another person for a purpose of Part IX" = true ∧
    x.incident "Every person who makes or furnishes, participates in the making of, or causes another person to make or furnish a statement that the person knows, or would reasonably be expected to know but for circumstances amounting to culpable conduct, is a false statement that could be used by another person (the other person) for a purpose of Part IX is liable to a penalty in respect of the false statement; the amount is set by s. 285.1(3)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_2, and_assoc]

end rule_ETA_285_1_2

namespace rule_ETA_285_1_3_a

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_3_a x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person liable under s. 285.1(2)" = true ∧
    x.premise "the person is liable to a penalty under s. 285.1(2) in respect of the false statement" = true ∧
    x.premise "the statement is made in the course of a planning activity or a valuation activity" = true ∧
    x.incident "If the false statement is made in the course of a planning activity or a valuation activity, the s. 285.1(2) penalty is the greater of $1,000 and the total of the person's gross entitlements, at the time the notice of assessment of the penalty is sent, in respect of the planning activity and the valuation activity. grossEntitlements is that total (after the s. 285.1(12)(b) exclusion)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_3_a, and_assoc]

end rule_ETA_285_1_3_a

namespace rule_ETA_285_1_3_b

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_3_b x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person liable under s. 285.1(2)" = true ∧
    x.premise "the person is liable to a penalty under s. 285.1(2) in respect of the false statement" = true ∧
    x.premise "the statement is not made in the course of a planning activity or a valuation activity" = true ∧
    x.incident "In any other case (the false statement is not made in the course of a planning activity or a valuation activity), the s. 285.1(2) penalty is $1,000." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_3_b, and_assoc]

end rule_ETA_285_1_3_b

namespace rule_ETA_285_1_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person who makes or participates in a false statement to or for another person (the preparer penalty)" = true ∧
    x.premise "the person makes, or participates in, assents to or acquiesces in the making of, a statement to, or by or on behalf of, another person" = true ∧
    x.premise "the person knows, or would reasonably be expected to know but for circumstances amounting to culpable conduct, that it is a false statement" = true ∧
    x.premise "the false statement could be used by or on behalf of the other person for a purpose of Part IX" = true ∧
    x.incident "Every person who makes, or participates in, assents to or acquiesces in the making of, a statement to, or by or on behalf of, another person (the other person) that the person knows, or would reasonably be expected to know but for circumstances amounting to culpable conduct, is a false statement that could be used by or on behalf of the other person for a purpose of Part IX is liable to a penalty in respect of the false statement; the amount is set by s. 285.1(5)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_4, and_assoc]

end rule_ETA_285_1_4

namespace rule_ETA_285_1_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person liable under s. 285.1(4)" = true ∧
    x.premise "the person is liable to a penalty under s. 285.1(4) in respect of the false statement" = true ∧
    x.incident "The s. 285.1(4) penalty is the greater of (a) $1,000 and (b) the lesser of (i) $100,000 plus the person's gross compensation, at the time the notice of assessment of the penalty is sent, in respect of the false statement, and (ii) 50% of the total of all amounts each of which is: (A) for net tax of the other person for a reporting period, A - B, where A is the net tax for the period and B the net tax if the statement were not false (nil if negative under the general rule in s. 125); (B) for tax payable by the other person, the amount, if any, by which that tax payable exceeds the tax payable if the statement were not false; and (C) for a rebate, the amount, if any, by which the rebate payable if the statement were not false exceeds the rebate payable. Variables: grossCompensation (after the s. 285.1(12)(c) exclusion); netTax and netTaxIfNotFalse; taxPayable and taxPayableIfNotFalse; rebateIfNotFalse and rebatePayable. The formula takes one amount under each of (A), (B) and (C), each floored at nil; a branch to which the statement is not relevant takes zero for both of its inputs." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_5, and_assoc]

end rule_ETA_285_1_5

namespace rule_ETA_285_1_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an advisor acting on behalf of the other person" = true ∧
    x.premise "the advisor acts on behalf of the other person" = true ∧
    x.premise "the only basis for culpable conduct is that the advisor relied, in good faith, on information provided to the advisor by or on behalf of the other person or, because of such reliance, failed to verify, investigate or correct the information" = true ∧
    x.defeats "285.1(2)" = false ∧
    x.defeats "285.1(4)" = false ∧
    x.candidate "For s. 285.1(2) and (4), a person (the advisor) acting on behalf of the other person is not considered to have acted in circumstances amounting to culpable conduct in respect of the false statement solely because the advisor relied, in good faith, on information provided by or on behalf of the other person, or, because of that reliance, failed to verify, investigate or correct it." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_6, and_assoc]

end rule_ETA_285_1_6

namespace rule_ETA_285_1_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an advisor" = true ∧
    x.premise "the advisor makes, or participates in, assents to or acquiesces in the making of, the statement in the course of an excluded activity" = true ∧
    x.defeats "285.1(6)" = false ∧
    x.candidate "Section 285.1(6) does not apply in respect of a statement that an advisor makes, or participates in, assents to or acquiesces in the making of, in the course of an excluded activity." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_7, and_assoc]

end rule_ETA_285_1_7

namespace rule_ETA_285_1_8_a

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_8_a x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the person makes or furnishes, participates in the making of or causes another person to make or furnish two or more false statements" = true ∧
    x.premise "they are made or furnished in the course of one or more planning activities in respect of a particular arrangement, entity, plan, property or scheme, or of a valuation activity in respect of a particular property or service" = true ∧
    x.premise "the rule being applied is not s. 285.1(4) or (5)" = true ∧
    x.candidate "For s. 285.1 (other than s. 285.1(4) and (5)), where a person makes or furnishes, participates in the making of or causes another person to make or furnish two or more false statements, they are deemed to be one false statement if made or furnished in the course of (i) one or more planning activities in respect of a particular arrangement, entity, plan, property or scheme, or (ii) a valuation activity in respect of a particular property or service." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_8_a, and_assoc]

end rule_ETA_285_1_8_a

namespace rule_ETA_285_1_8_b

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_8_b x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For greater certainty, for s. 285.1(8)(a), a particular arrangement, entity, plan, property or scheme includes one in respect of which one of the main purposes of a person's participation (or acquisition of the property) is to obtain a tax benefit." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_8_b, and_assoc]

end rule_ETA_285_1_8_b

namespace rule_ETA_285_1_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person who provided clerical or secretarial services" = true ∧
    x.premise "the person's only involvement is having provided clerical services (other than bookkeeping services) or secretarial services with respect to the statement" = true ∧
    x.defeats "285.1(2)" = false ∧
    x.defeats "285.1(4)" = false ∧
    x.candidate "For s. 285.1, a person is not considered to have made or furnished, or participated in, assented to or acquiesced in the making of, a false statement solely because the person provided clerical services (other than bookkeeping services) or secretarial services with respect to the statement." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_9, and_assoc]

end rule_ETA_285_1_9

namespace rule_ETA_285_1_10

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_10 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the statement is as to the value of a property or a service" = true ∧
    x.premise "it is made by the person who opined on the stated value or by a person in the course of an excluded activity" = true ∧
    x.premise "the stated value is less than, or greater than, the product of the prescribed percentage for the property or service and its fair market value" = true ∧
    x.candidate "Despite s. 285.1(6), a statement as to the value of a property or a service (the stated value) made by the person who opined on it, or by a person in the course of an excluded activity, is deemed to be a statement the person would reasonably be expected to know, but for circumstances amounting to culpable conduct, is a false statement if the stated value is (a) less than the prescribed percentage for the property or service multiplied by its fair market value, or (b) greater than the prescribed percentage multiplied by that fair market value." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_10, and_assoc]

end rule_ETA_285_1_10

namespace rule_ETA_285_1_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person who stated a value" = true ∧
    x.premise "the person establishes that the stated value was reasonable in the circumstances" = true ∧
    x.premise "the person establishes that the statement was made in good faith" = true ∧
    x.premise "where applicable, the person establishes that the statement was not based on one or more assumptions that the person knew or would reasonably be expected to know, but for circumstances amounting to culpable conduct, were unreasonable or misleading in the circumstances" = true ∧
    x.defeats "285.1(10)" = false ∧
    x.candidate "Section 285.1(10) does not apply to a person in respect of a statement as to the value of a property or service if the person establishes that the stated value was reasonable in the circumstances, that the statement was made in good faith and, where applicable, that it was not based on one or more assumptions the person knew, or would reasonably be expected to know but for circumstances amounting to culpable conduct, were unreasonable or misleading." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_11, and_assoc]

end rule_ETA_285_1_11

namespace rule_ETA_285_1_12_a

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_12_a x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the person is assessed a penalty referred to in s. 285.1(2) whose amount is based on the person's gross entitlements in respect of a planning activity or a valuation activity" = true ∧
    x.premise "another assessment of the penalty is made at a later time" = true ∧
    x.candidate "For s. 285.1, where a person is assessed a s. 285.1(2) penalty based on gross entitlements at any time in respect of a planning or valuation activity, and the penalty is assessed again at a later time: (i) if the gross entitlements are greater at the later time, the later assessment is deemed to be an assessment of a separate penalty; (ii) in any other case, the notice of assessment sent before the later time is deemed not to have been sent." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_12_a, and_assoc]

end rule_ETA_285_1_12_a

namespace rule_ETA_285_1_12_b

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_12_b x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the gross entitlements are those of a person at a time, in respect of a planning activity or a valuation activity in the course of which the person makes or furnishes, participates in the making of or causes another person to make or furnish a false statement" = true ∧
    x.premise "the amounts excluded are penalties determined under s. 285.1(3)(a) in respect of that false statement, other than a penalty whose assessment is void because of s. 285.1(13)" = true ∧
    x.premise "notice of the assessment of each excluded penalty was sent to the person before that time" = true ∧
    x.candidate "For s. 285.1, a person's gross entitlements at any time in respect of a planning or valuation activity in which the person makes or furnishes, participates in or causes a false statement exclude the total of the s. 285.1(3)(a) penalties for that false statement whose notices of assessment were sent to the person before that time (other than penalties whose assessment is void under s. 285.1(13))." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_12_b, and_assoc]

end rule_ETA_285_1_12_b

namespace rule_ETA_285_1_12_c

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_12_c x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the person is assessed a penalty referred to in s. 285.1(4)" = true ∧
    x.premise "the amounts excluded are penalties determined under s. 285.1(5), other than a penalty whose assessment is void because of s. 285.1(13), to the extent that the false statement was used by or on behalf of that other person" = true ∧
    x.premise "notice of the assessment of each excluded penalty was sent to the person before that time" = true ∧
    x.candidate "For s. 285.1, where a person is assessed a s. 285.1(4) penalty, the person's gross compensation at any time in respect of the false statement that could be used by or on behalf of the other person excludes the total of the s. 285.1(5) penalties (other than penalties whose assessment is void under s. 285.1(13)) to the extent the false statement was used by or on behalf of that other person and whose notices of assessment were sent to the person before that time." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_12_c, and_assoc]

end rule_ETA_285_1_12_c

namespace rule_ETA_285_1_13

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_13 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "an assessment of a penalty referred to in s. 285.1(2) or (4) is vacated" = true ∧
    x.candidate "For Part IX, if an assessment of a penalty referred to in s. 285.1(2) or (4) is vacated, the assessment is deemed to be void." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_13, and_assoc]

end rule_ETA_285_1_13

namespace rule_ETA_285_1_14

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_14 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person liable under both s. 285.1(2) and (4) for the same false statement" = true ∧
    x.premise "the person is liable at that time to a penalty under both s. 285.1(2) and (4) in respect of the same false statement" = true ∧
    x.incident "A person liable at any time to penalties under both s. 285.1(2) and (4) in respect of the same false statement is liable to pay a penalty not more than the greater of (a) the total of the penalties under s. 285.1(2) in respect of the statement at that time and (b) the total of the penalties under s. 285.1(4) in respect of it at that time (totalPenaltiesUnder2 and totalPenaltiesUnder4); the formula gives that maximum." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_14, and_assoc]

end rule_ETA_285_1_14

namespace rule_ETA_285_1_15_a

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_15_a x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an employee of the other person" = true ∧
    x.premise "the employee is employed by the other person referred to in s. 285.1(2) and (4)" = true ∧
    x.premise "the employee is not a specified employee as defined in s. 248(1) of the Income Tax Act, nor an employee engaged in an excluded activity" = true ∧
    x.premise "the false statement could be used by or on behalf of the other person for a purpose of Part IX" = true ∧
    x.defeats "285.1(2)" = false ∧
    x.defeats "285.1(3)(a)" = false ∧
    x.defeats "285.1(3)(b)" = false ∧
    x.defeats "285.1(4)" = false ∧
    x.defeats "285.1(5)" = false ∧
    x.candidate "If an employee (other than a specified employee as defined in s. 248(1) of the Income Tax Act, or an employee engaged in an excluded activity) is employed by the other person referred to in s. 285.1(2) and (4), s. 285.1(2) to (5) do not apply to the employee to the extent that the false statement could be used by or on behalf of the other person for a purpose of Part IX." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_15_a, and_assoc]

end rule_ETA_285_1_15_a

namespace rule_ETA_285_1_15_b

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_15_b x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the employee is employed by the other person referred to in s. 285.1(2) and (4)" = true ∧
    x.premise "the employee is not a specified employee as defined in s. 248(1) of the Income Tax Act, nor an employee engaged in an excluded activity" = true ∧
    x.premise "section 285 is being applied to the other person" = true ∧
    x.candidate "Where an employee (other than a specified employee as defined in s. 248(1) of the Income Tax Act, or an employee engaged in an excluded activity) is employed by the other person referred to in s. 285.1(2) and (4), the conduct of the employee is deemed to be that of the other person for the purpose of applying s. 285 to the other person." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_15_b, and_assoc]

end rule_ETA_285_1_15_b

namespace rule_ETA_285_1_16

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_16 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the proceeding is an appeal under Part IX" = true ∧
    x.premise "a penalty assessed by the Minister under s. 285.1 or s. 285 is in issue" = true ∧
    x.candidate "In an appeal under Part IX where a penalty assessed by the Minister under s. 285.1 or s. 285 is in issue, the burden of establishing the facts justifying the assessment is on the Minister." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminPenaltySpecialRegimes.rule_ETA_285_1_16, and_assoc]

end rule_ETA_285_1_16

end CaLaw.Semantics.NextOtherEtaAdminPenaltySpecialRegimes
