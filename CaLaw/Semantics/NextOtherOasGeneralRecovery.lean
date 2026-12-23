import CaLaw.Rules.OasGeneralRecovery
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherOasGeneralRecovery
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_OGR_2_ALLOWANCE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_2_ALLOWANCE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“allowance” means the allowance authorized to be paid under Part III. Part III itself (ss. 19-26, block oas-allowance) is not encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_2_ALLOWANCE, and_assoc]

end rule_OGR_2_ALLOWANCE

namespace rule_OGR_2_APPLICANT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_2_APPLICANT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“applicant” means a person who has applied, or is deemed to have applied, for a benefit, or with respect to whom an application for a benefit has been waived." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_2_APPLICANT, and_assoc]

end rule_OGR_2_APPLICANT

namespace rule_OGR_2_APPLICATION

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_2_APPLICATION x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“application” means an application for a benefit." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_2_APPLICATION, and_assoc]

end rule_OGR_2_APPLICATION

namespace rule_OGR_2_BENEFICIARY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_2_BENEFICIARY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“beneficiary” means a person to whom payment of a benefit has been approved." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_2_BENEFICIARY, and_assoc]

end rule_OGR_2_BENEFICIARY

namespace rule_OGR_2_BENEFIT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_2_BENEFIT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“benefit” means a pension, supplement or allowance." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_2_BENEFIT, and_assoc]

end rule_OGR_2_BENEFIT

namespace rule_OGR_2_CHEQUE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_2_CHEQUE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“cheque” means any instrument issued in payment of a benefit." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_2_CHEQUE, and_assoc]

end rule_OGR_2_CHEQUE

namespace rule_OGR_2_COMMON_LAW_PARTNER

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_2_COMMON_LAW_PARTNER.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_2_COMMON_LAW_PARTNER x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "cohabiting with the individual in a conjugal relationship at the relevant time" = true ∧
    x.premise "has so cohabited for a continuous period of at least one year" = true ∧
    x.candidate "“common-law partner”, in relation to an individual, means a person cohabiting with the individual in a conjugal relationship at the relevant time after continuous cohabitation for at least one year; for greater certainty, in the case of death, the relevant time is the time of death." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_2_COMMON_LAW_PARTNER, and_assoc]

end rule_OGR_2_COMMON_LAW_PARTNER

namespace rule_OGR_2_CPI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_2_CPI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“Consumer Price Index”, with respect to any adjustment quarter, means the average for that adjustment quarter of the Consumer Price Index for Canada as published by Statistics Canada under the Statistics Act for each month in that quarter. Statistics Act machinery and the s. 2 definitions of first/second adjustment quarter (and payment quarter/period, encoded in oas-gis) are outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_2_CPI, and_assoc]

end rule_OGR_2_CPI

namespace rule_OGR_2_INCOME

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_2_INCOME x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "Income Tax Act computation of income" = false ∧
    x.candidate "“income” of a person for a calendar year means income computed in accordance with the Income Tax Act, subject to the statutory deductions and inclusions in paragraphs (a) to (e). The detailed paragraph (a)-(e) formula rules are encoded in block oas-gis; this rule provides the Part IV definition anchor for ss. 28(2), 34(d), and 44.1(1)(c)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_2_INCOME, and_assoc]

end rule_OGR_2_INCOME

namespace rule_OGR_2_MINISTER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_2_MINISTER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“Minister” means the Minister of Employment and Social Development." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_2_MINISTER, and_assoc]

end rule_OGR_2_MINISTER

namespace rule_OGR_2_PENSION

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_2_PENSION x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“pension” means a monthly pension authorized to be paid under Part I. Part I itself (ss. 3-9, block oas-pension) is not encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_2_PENSION, and_assoc]

end rule_OGR_2_PENSION

namespace rule_OGR_2_PENSIONER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_2_PENSIONER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“pensioner” means a person whose application for a pension has been approved." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_2_PENSIONER, and_assoc]

end rule_OGR_2_PENSIONER

namespace rule_OGR_2_PRESCRIBED

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_2_PRESCRIBED x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“prescribed” means prescribed by the regulations. The Old Age Security Regulations themselves are not encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_2_PRESCRIBED, and_assoc]

end rule_OGR_2_PRESCRIBED

namespace rule_OGR_2_SUPPLEMENT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_2_SUPPLEMENT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“supplement” means a monthly guaranteed income supplement authorized to be paid under Part II. Part II itself (ss. 10-18.2) is encoded in block oas-gis." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_2_SUPPLEMENT, and_assoc]

end rule_OGR_2_SUPPLEMENT

namespace rule_OGR_2_SURVIVOR

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_2_SURVIVOR.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_2_SURVIVOR x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the person's spouse or common-law partner has died" = true ∧
    x.premise "the person has not thereafter become the spouse or common-law partner of another person" = true ∧
    x.candidate "“survivor” means a person whose spouse or common-law partner has died and who has not thereafter become the spouse or common-law partner of another person." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_2_SURVIVOR, and_assoc]

end rule_OGR_2_SURVIVOR

namespace rule_OGR_26_1A

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_26_1A.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_26_1A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the requirement for an application for a benefit is waived by the Minister under this Act" = true ∧
    x.candidate "When the Minister waives the requirement for an application for a benefit under this Act, the application is deemed to have been made by the applicant on the day on which the requirement is waived." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_26_1A, and_assoc]

end rule_OGR_26_1A

namespace rule_OGR_26_1B

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_26_1B.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_26_1B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Crown" = true ∧
    x.premise "the requirement for an application for a benefit has been waived by the Minister under this Act" = true ∧
    x.premise "the month is more than 11 months before the month in which the application is deemed to have been made" = true ∧
    x.performed "For greater certainty, where the requirement for an application for a benefit is waived under s. 26.1, the applicant shall not be paid that benefit for any month that is more than 11 months before the month in which the application is deemed to have been made." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_26_1B, and_assoc]

end rule_OGR_26_1B

namespace rule_OGR_26_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_26_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.invoked "The Minister may invite persons to apply for benefits under this Act and, for that purpose, may collect personal information and make available or use personal information available to the Minister under this Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_26_2, and_assoc]

end rule_OGR_26_2

namespace rule_OGR_27

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_27.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_27 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the Consumer Price Index for Canada published by Statistics Canada under the Statistics Act is adjusted to reflect a new time basis or a new content basis" = true ∧
    x.candidate "Where Statistics Canada adjusts the Consumer Price Index for Canada under the Statistics Act to reflect a new time basis or new content basis, a corresponding adjustment shall be made in the Consumer Price Index for any adjustment quarter used to calculate any benefit payable under this Act. Statistics Act machinery and the s. 2 definitions of first/second adjustment quarter (encoded in oas-gis) are outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_27, and_assoc]

end rule_OGR_27

namespace rule_OGR_27_1_1

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_27_1_1.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_27_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person dissatisfied with a benefit decision or determination" = true ∧
    x.premise "dissatisfied with a decision or determination under this Act that no benefit may be paid or respecting the amount of a benefit" = true ∧
    x.premise "made in the prescribed form and manner" = true ∧
    x.premise "made within 90 days after the day of written notification, OR within any longer period allowed by the Minister either before or after expiry of those 90 days" = true ∧
    x.invoked "A person dissatisfied with a decision or determination that no benefit may be paid or respecting the amount of a benefit may request reconsideration by the Minister in the prescribed form and manner within 90 days after written notification, or within any longer period the Minister allows before or after those 90 days." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_27_1_1, and_assoc]

end rule_OGR_27_1_1

namespace rule_OGR_27_1_1_1

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_27_1_1_1.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_27_1_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person assessed a penalty under section 44.1 or a person on their behalf" = true ∧
    x.premise "a penalty has been assessed against the person under s. 44.1" = true ∧
    x.premise "dissatisfied with the decision to impose the penalty or its amount" = true ∧
    x.premise "made in the prescribed form and manner within 90 days after written notification, OR within any longer period allowed by the Minister before or after expiry" = true ∧
    x.defeats "the regulations" = false ∧
    x.invoked "A person assessed a penalty under section 44.1 (or, subject to the regulations, someone on their behalf) who is dissatisfied with the imposition or amount of the penalty may request reconsideration by the Minister in the prescribed form and manner within 90 days after written notification, or any longer period the Minister allows before or after those 90 days." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_27_1_1_1, and_assoc]

end rule_OGR_27_1_1_1

namespace rule_OGR_27_1_2

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_27_1_2.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_27_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "a request under s. 27.1(1) or (1.1) has been received by the Minister" = true ∧
    x.performed "Without delay after receiving a reconsideration request under subsection 27.1(1) or (1.1), the Minister shall reconsider the decision or determination, may confirm or vary it and approve, fix, or deny a benefit, and shall without delay notify the requester in writing of the decision and reasons." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_27_1_2, and_assoc]

end rule_OGR_27_1_2

namespace rule_OGR_28_1

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_28_1.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_28_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person dissatisfied with a section 27.1 reconsideration decision or a person on their behalf" = true ∧
    x.premise "dissatisfied with a decision of the Minister made under s. 27.1 (including a further-time decision)" = true ∧
    x.defeats "the regulations" = false ∧
    x.invoked "A person dissatisfied with a Minister's decision under section 27.1 (including a decision regarding further time to request reconsideration), or subject to the regulations someone on their behalf, may appeal to the Social Security Tribunal established under section 44 of the Department of Employment and Social Development Act (DESDA, outside this block)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_28_1, and_assoc]

end rule_OGR_28_1

namespace rule_OGR_28_2A

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_28_2A.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_28_2A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Social Security Tribunal" = true ∧
    x.premise "on an appeal to the Social Security Tribunal, a ground of appeal challenges the Minister's decision as to the income (or income from a particular source or sources) of an applicant, beneficiary, or their spouse or common-law partner" = true ∧
    x.premise "referral proceeds in accordance with the regulations" = true ∧
    x.performed "On an appeal to the Social Security Tribunal where a ground of appeal is that the Minister's decision as to the income (or income from a particular source or sources) of an applicant, beneficiary, or their spouse/common-law partner was incorrectly made, the appeal on that ground must be referred in accordance with the regulations to the Tax Court of Canada for decision." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_28_2A, and_assoc]

end rule_OGR_28_2A

namespace rule_OGR_28_2B

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_28_2B.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_28_2B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the appeal on the income ground has been referred to and decided by the Tax Court of Canada under s. 28(2)" = true ∧
    x.defeats "variation by the Tax Court of Canada in accordance with any decision on an appeal under the Tax Court of Canada Act relevant to the SST appeal" = false ∧
    x.defeats "judicial review or appeal under the Federal Courts Act" = false ∧
    x.candidate "The Tax Court of Canada's decision on a subsection 28(2) income referral is final and binding for all purposes of the appeal to the Social Security Tribunal, subject only to variation by that Court in accordance with any decision on an appeal under the Tax Court of Canada Act relevant to the appeal to the Social Security Tribunal, and except in accordance with the Federal Courts Act. External court statutes are outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_28_2B, and_assoc]

end rule_OGR_28_2B

namespace rule_OGR_28_3

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_28_3.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_28_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "a decision is made by the Social Security Tribunal in respect of a benefit" = true ∧
    x.premise "stay lasts until the later of expiry of the Federal Courts Act judicial review period or completion of all proceedings on a Crown judicial review application" = true ∧
    x.invoked "If the Social Security Tribunal makes a decision respecting a benefit, the Minister may stay payment of the benefit until the later of (a) expiry of the period for applying for judicial review under the Federal Courts Act, and (b) where Her Majesty applies for judicial review, the month in which all judicial review proceedings are completed." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_28_3, and_assoc]

end rule_OGR_28_3

namespace rule_OGR_28_1_1

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_28_1_1.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_28_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "application for a benefit is made on behalf of a person" = true ∧
    x.premise "Minister is satisfied on evidence provided by or on behalf of the person that the person was incapable of forming or expressing an intention to apply on the day the application was actually made" = true ∧
    x.invoked "Where an application for a benefit is made on behalf of a person and the Minister is satisfied on evidence provided by or on behalf of that person that the person was incapable of forming or expressing an intention to make an application on the person's own behalf on the day the application was actually made, the Minister may deem the application made in the later of the month preceding the first month the benefit could have commenced to be paid and the month that the Minister considers the person's last relevant period of incapacity to have commenced." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_28_1_1, and_assoc]

end rule_OGR_28_1_1

namespace rule_OGR_28_1_2

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_28_1_2.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_28_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "an application for a benefit is made by or on behalf of a person" = true ∧
    x.premise "the Minister is satisfied, on the basis of evidence provided by or on behalf of that person, of (a), (b), and (c)" = true ∧
    x.premise "(a) person was incapable of forming or expressing an intention to make an application before the actual application day" = true ∧
    x.premise "(b) person ceased to be so incapable before that day" = true ∧
    x.premise "(c)(i) application made within the same number of days as the incapacity period (capped at 12 months) starting on the day incapacity ceased, OR (c)(ii) if that period is fewer than 30 days, not more than 1 month after the month incapacity ceased" = true ∧
    x.invoked "Where an application for a benefit is made by or on behalf of a person and the Minister is satisfied on evidence provided by or on behalf of that person that they were previously incapable of forming or expressing an intention to apply, ceased to be incapable before actually applying, and applied within the same number of days as the incapacity period (up to 12 months), or if fewer than 30 days then within 1 month after the month incapacity ceased, the Minister may deem the application made in the later of the month preceding the first payable month and the month that the Minister considers the person's last relevant period of incapacity to have commenced." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_28_1_2, and_assoc]

end rule_OGR_28_1_2

namespace rule_OGR_28_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_28_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "prescribed exceptions to continuous incapacity" = false ∧
    x.candidate "For the purposes of subsections 28.1(1) and (2), a period of incapacity must be a continuous period, except as otherwise prescribed by the regulations." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_28_1_3, and_assoc]

end rule_OGR_28_1_3

namespace rule_OGR_28_1_4

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_28_1_4.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_28_1_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the person was incapacitated on or after January 1, 1995" = true ∧
    x.defeats "28.1(1)" = false ∧
    x.defeats "28.1(2)" = false ∧
    x.candidate "Section 28.1 applies only to persons who were incapacitated on or after January 1, 1995." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_28_1_4, and_assoc]

end rule_OGR_28_1_4

namespace rule_OGR_29_1

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_29_1.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_29_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the estate, succession, liquidator, executor, administrator, heir, or prescribed person" = true ∧
    x.premise "deceased person would have been entitled before death, on approval of an application, to payment of the pension under this Act" = true ∧
    x.premise "application is made within one year after the person's death" = true ∧
    x.invoked "Despite anything in this Act, an application for a pension that would have been payable to a deceased person who would have been entitled before death on approval may be made within 1 year after death by the estate/succession, liquidator, executor, administrator, heir, or any person prescribed by regulation." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_29_1, and_assoc]

end rule_OGR_29_1

namespace rule_OGR_29_2

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_29_2.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_29_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Crown" = true ∧
    x.premise "an application is made under s. 29(1)" = true ∧
    x.performed "If an application is made under subsection 29(1), the pension that would have been payable to the deceased person shall be paid to the estate or succession or to any person prescribed by regulation." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_29_2, and_assoc]

end rule_OGR_29_2

namespace rule_OGR_29_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_29_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Any application made under subsection 29(1) is deemed to have been received on the date of the deceased person's death." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_29_3, and_assoc]

end rule_OGR_29_3

namespace rule_OGR_30_1

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_30_1.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_30_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a survivor" = true ∧
    x.premise "a person dies and their survivor would have been entitled to an allowance under s. 19 had they made a joint application before the death" = true ∧
    x.premise "application is made within one year after the death of the deceased person" = true ∧
    x.invoked "Despite paragraph 19(6)(b) (Part III, unencoded), if a person dies and their survivor would have been entitled to an allowance under section 19 had they made a joint application before death, the survivor may apply for an allowance under section 19 within 1 year after the death." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_30_1, and_assoc]

end rule_OGR_30_1

namespace rule_OGR_30_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_30_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "An application under subsection 30(1) shall be considered and dealt with as though it had been a joint application of the survivor and the deceased person and had been received on the date of the deceased person's death. (Note: s. 30(3) is repealed.)" = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_30_2, and_assoc]

end rule_OGR_30_2

namespace rule_OGR_31_1

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_31_1.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_31_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "applicant or beneficiary has disappeared under circumstances raising, in the Minister's opinion, a presumption of death beyond a reasonable doubt" = true ∧
    x.invoked "Where an applicant or beneficiary has disappeared under circumstances that, in the Minister's opinion, raise beyond a reasonable doubt a presumption of death, the Minister may issue a certificate declaring presumed death and stating the presumed date, whereupon the person is deemed for all purposes of this Act to have died on that date." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_31_1, and_assoc]

end rule_OGR_31_1

namespace rule_OGR_31_2

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_31_2.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_31_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "a certificate was issued under s. 31(1)" = true ∧
    x.premise "Minister is satisfied from new information or evidence that the date of death differs from the stated date" = true ∧
    x.invoked "If satisfied from new information or evidence after issuing a subsection 31(1) certificate that the date of death differs, the Minister may revoke the certificate and issue a new one with a different date, whereupon the person is deemed for all purposes of this Act to have died on the new date." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_31_2, and_assoc]

end rule_OGR_31_2

namespace rule_OGR_31_3

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_31_3.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_31_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "a certificate was issued under s. 31" = true ∧
    x.premise "Minister is satisfied from new information or evidence that the named applicant or beneficiary is alive" = true ∧
    x.defeats "the provisions of this Act relating to the person's eligibility to receive those benefits" = false ∧
    x.performed "If satisfied from new information or evidence after issuing a section 31 certificate that the named person is alive, the Minister shall forthwith revoke the certificate and cause their benefits to be reinstated effective the month following the stated presumed death date, subject to eligibility provisions of this Act." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_31_3, and_assoc]

end rule_OGR_31_3

namespace rule_OGR_31_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_31_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.defeats "issuance or revocation of a death certificate by any other authority" = false ∧
    x.candidate "For the purposes of section 31, the Minister is not bound by the issuance or revocation of a death certificate by any other authority." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_31_4, and_assoc]

end rule_OGR_31_4

namespace rule_OGR_32

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_32.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_32 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Minister is satisfied that as a result of erroneous advice or administrative error in administering this Act, a person has been denied a benefit or portion of a benefit to which they would have been entitled" = true ∧
    x.performed "Where the Minister is satisfied that due to erroneous advice or administrative error in administering this Act a person has been denied a benefit (or portion of a benefit) to which they would have been entitled, the Minister shall take such remedial action as the Minister considers appropriate to place the person in the position they would have been in absent the error." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_32, and_assoc]

end rule_OGR_32

namespace rule_OGR_33_1_ADMIN

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_33_1_ADMIN x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In sections 33, 33.1, and 39, “administration” includes the development, operation, evaluation and enforcement of policies and programs." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_33_1_ADMIN, and_assoc]

end rule_OGR_33_1_ADMIN

namespace rule_OGR_33_1_FED_INST

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_33_1_FED_INST x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In sections 33, 33.1, and 39, “federal institution” means a department or any other body referred to in Schedule I, I.1, II or III to the Financial Administration Act (FAA Schedules are outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_33_1_FED_INST, and_assoc]

end rule_OGR_33_1_FED_INST

namespace rule_OGR_33_1_PUB_OFF

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_33_1_PUB_OFF x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In sections 33, 33.1, and 39, “public officer” means an officer or employee of a federal institution, or a prescribed individual or member of a prescribed class of individuals." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_33_1_PUB_OFF, and_assoc]

end rule_OGR_33_1_PUB_OFF

namespace rule_OGR_33_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_33_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "interpretation of terms in other provisions of this Act" = false ∧
    x.candidate "The definition of a word or expression in subsection 33(1) does not affect its interpretation in any other provision of this Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_33_2, and_assoc]

end rule_OGR_33_2

namespace rule_OGR_33_1

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_33_1.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_33_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue, Minister of Citizenship and Immigration (and officers/employees), and Commissioner of Corrections (and CSC staff)" = true ∧
    x.premise "the information is necessary for the administration of this Act" = true ∧
    x.invoked "Despite any other Act or law, if necessary for the administration of this Act, (a) the Minister of National Revenue or a designate may make available to the Minister or a designated ESDC public officer a report providing information available to the Minister of National Revenue; (b) the Minister of Citizenship and Immigration and department officers/employees may make available to the Minister or an ESDC public officer any information obtained in the administration of the Citizenship Act or IRPA; and (c) the Commissioner of Corrections or CSC staff may make available to the Minister or an ESDC public officer any personal information obtained in the administration of the Corrections and Conditional Release Act. External statutes are outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_33_1, and_assoc]

end rule_OGR_33_1

namespace rule_OGR_34

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_34 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.invoked "The Governor in Council may make regulations for carrying the purposes and provisions of this Act into effect, including paragraphs (a) to (q) covering application procedures, CPI averaging, defining 'pension income' for s. 14, determining cessation/loss months, pre-1952 Old Age Pensions Act deemed applications, beneficiary evidence, SIN assignment, residence/absence deeming, less-than-monthly payment (or monthly payment of the prescribed amount) for allowances below a prescribed amount not exceeding $2, suspension during eligibility investigation and reinstatement/resumption of payment, separation deeming for ss. 15 and 19, deduction/retention recovery, extended reconsideration periods (s. 27.1), Tax Court referral procedure (s. 28(2)), incapable-person trusteeship, sponsorship-bar events (ss. 11(8), 19(6.2), 21(9.1)), and anything prescribed. (Paragraphs (r)-(s) are repealed; the regulations themselves are outside this block.)" = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_34, and_assoc]

end rule_OGR_34

namespace rule_OGR_34_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_34_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.invoked "The Governor in Council may make regulations respecting interest on amounts owing to Her Majesty under this Act, including (a) circumstances where payable, (b) rates or calculation, (c) terms and conditions of imposition and payment, and (d) terms and conditions for the Minister to waive, reduce, or remit interest. (Note: s. 34.1 is repealed.)" = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_34_2, and_assoc]

end rule_OGR_34_2

namespace rule_OGR_35

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_35 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any person making an application, statement, or notification under this Act" = true ∧
    x.performed "Every application, statement, or notification required or permitted by this Act shall be made or given in such form as the Minister may require." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_35, and_assoc]

end rule_OGR_35

namespace rule_OGR_35_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_35_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.invoked "The Minister may require an applicant, other person, or group/class of persons to attend at a suitable place and time to make an application for benefits in person or provide additional information about an application." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_35_1, and_assoc]

end rule_OGR_35_1

namespace rule_OGR_36_1A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_36_1A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any person" = true ∧
    x.performed "A benefit shall not be assigned, charged, attached, anticipated, or given as security." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_36_1A, and_assoc]

end rule_OGR_36_1A

namespace rule_OGR_36_1B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_36_1B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Any transaction purporting to assign, charge, attach, anticipate, or give as security a benefit is void." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_36_1B, and_assoc]

end rule_OGR_36_1B

namespace rule_OGR_36_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_36_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a beneficiary" = true ∧
    x.candidate "A benefit is exempt from seizure and execution, either at law or in equity." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_36_1_1, and_assoc]

end rule_OGR_36_1_1

namespace rule_OGR_36_2

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_36_2.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_36_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "a provincial or municipal authority in a province paid an advance, assistance, or welfare payment for a month or portion of a month that would not have been paid had an OAS benefit been paid for that period" = true ∧
    x.premise "an OAS benefit subsequently becomes payable or payment may be made for that period" = true ∧
    x.premise "deduction is in accordance with any prescribed terms and conditions and does not exceed the advance/assistance/welfare amount paid" = true ∧
    x.invoked "Despite subsections 36(1) and (1.1), if a provincial or municipal authority paid an advance, assistance, or welfare payment for a period that would not have been paid had an OAS benefit been paid, and an OAS benefit subsequently becomes payable for that period, the Minister may (subject to prescribed terms and conditions) deduct from the benefit and pay to that authority up to the amount of the advance or assistance paid." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_36_2, and_assoc]

end rule_OGR_36_2

namespace rule_OGR_36_3

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_36_3.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_36_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "a benefit under an Act administered by the Minister of Veterans Affairs was received for a month or portion of a month after s. 36(3) came into force that would not have been received had an OAS benefit been paid" = true ∧
    x.premise "an OAS benefit subsequently becomes payable or may be paid for that period" = true ∧
    x.premise "the person consented in writing on or before receiving the DVA benefit to the deduction and payment by the Minister" = true ∧
    x.premise "amount deducted does not exceed the DVA benefit amount" = true ∧
    x.invoked "Notwithstanding subsections 36(1) and (1.1), if a benefit administered by the Minister of Veterans Affairs was received for a period after this subsection came into force that would not have been received had an OAS benefit been paid, and an OAS benefit subsequently becomes payable for that period, the Minister may deduct and pay to the Department of Veterans Affairs up to the DVA benefit amount, provided the person consented in writing on or before receiving the DVA benefit." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_36_3, and_assoc]

end rule_OGR_36_3

namespace rule_OGR_37_1

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_1.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person who received an unentitled or excess benefit payment" = true ∧
    x.premise "person received or obtained by cheque or otherwise a benefit payment to which they are not entitled, OR a benefit payment exceeding their entitlement" = true ∧
    x.performed "A person who has received or obtained by cheque or otherwise a benefit payment to which they are not entitled, or in excess of entitlement, shall forthwith return the cheque, payment amount, or excess amount." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_1, and_assoc]

end rule_OGR_37_1

namespace rule_OGR_37_2

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_2.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "person received or obtained a benefit payment to which they are not entitled or in excess of entitlement" = true ∧
    x.candidate "An unentitled or excess benefit payment received or obtained by a person constitutes a debt due to Her Majesty and is recoverable at any time in the Federal Court, any other court of competent jurisdiction, or any other manner provided by this Act." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_2, and_assoc]

end rule_OGR_37_2

namespace rule_OGR_37_2_01

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_2_01 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Interest payable under this Act constitutes a debt due to Her Majesty and is recoverable at any time in the Federal Court, any other court of competent jurisdiction, or any other manner provided by this Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_2_01, and_assoc]

end rule_OGR_37_2_01

namespace rule_OGR_37_2_02

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_2_02 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The amount of a penalty imposed on a person under section 44.1 constitutes a debt due to Her Majesty and is recoverable at any time in the Federal Court, any other court of competent jurisdiction, or any other manner provided by this Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_2_02, and_assoc]

end rule_OGR_37_2_02

namespace rule_OGR_37_2_1

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_2_1.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_2_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "an amount is or becomes payable to the person or their estate/succession under this Act or any other Act or program administered by the Minister" = true ∧
    x.premise "deducted and retained in the prescribed manner" = true ∧
    x.invoked "If any amount is or becomes payable to the debtor or to their estate or succession under this Act or any other Act or program administered by the Minister, the debt may be deducted and retained out of the payable amount in the prescribed manner." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_2_1, and_assoc]

end rule_OGR_37_2_1

namespace rule_OGR_37_2_2

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_2_2.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_2_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "all or part of the debt has not been recovered" = true ∧
    x.premise "(a) without delay if in the Minister's opinion the debtor is attempting to avoid payment, OR (b) after 30 days following default" = true ∧
    x.invoked "All or part of an unrecovered debt may be certified by the Minister (a) without delay if in the Minister's opinion the debtor is attempting to avoid payment, and (b) in any other case, upon expiry of 30 days after default." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_2_2, and_assoc]

end rule_OGR_37_2_2

namespace rule_OGR_37_2_3A

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_2_3A.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_2_3A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Federal Court" = true ∧
    x.premise "the certificate is produced to the Federal Court" = true ∧
    x.performed "On production to the Federal Court, a subsection 37(2.2) debt certificate shall be registered in the Court." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_2_3A, and_assoc]

end rule_OGR_37_2_3A

namespace rule_OGR_37_2_3B

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_2_3B.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_2_3B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the certificate is registered in the Federal Court" = true ∧
    x.candidate "When a subsection 37(2.2) certificate is registered in the Federal Court, it has the same force and effect, and all proceedings may be taken, as if it were a judgment obtained in the Federal Court for a debt of the amount specified in the certificate." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_2_3B, and_assoc]

end rule_OGR_37_2_3B

namespace rule_OGR_37_2_4

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_2_4.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_2_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister (or the Crown; passive in text)" = true ∧
    x.premise "the certificate has been registered in the Federal Court under s. 37(2.3)" = true ∧
    x.invoked "A certificate registered under subsection 37(2.3) may also be registered in the superior court of a province as if it were a document evidencing a judgment of that court." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_2_4, and_assoc]

end rule_OGR_37_2_4

namespace rule_OGR_37_2_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_2_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "All reasonable costs and charges for registering the certificate are recoverable in the same way as if they had been certified and the certificate registered under section 37." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_2_5, and_assoc]

end rule_OGR_37_2_5

namespace rule_OGR_37_2_6

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_2_6.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_2_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister (or the Crown; passive in text)" = true ∧
    x.premise "a document has been issued by the Federal Court or a provincial superior court evidencing a certificate registered under s. 37(2.3) or (2.4)" = true ∧
    x.premise "recorded in accordance with the law of the province in the same manner as a provincial superior court judgment document" = true ∧
    x.invoked "A document issued by the Federal Court or a provincial superior court evidencing a certificate registered under subsection 37(2.3) or (2.4) may be recorded to create security, a charge, a lien, or a legal hypothec on land (or an interest in land) held or owned by the debtor in a province, in the same manner as a provincial superior court judgment document under provincial law." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_2_6, and_assoc]

end rule_OGR_37_2_6

namespace rule_OGR_37_2_7

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_2_7.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_2_7 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Minister knows or suspects a person is or is about to become indebted or liable to make a payment to a person liable to pay Her Majesty under this Act" = true ∧
    x.premise "notice is served personally or by confirmed delivery service" = true ∧
    x.invoked "If the Minister knows or suspects that a person is or is about to become indebted or liable to make a payment to an OAS debtor, the Minister may by notice served personally or by confirmed delivery service require that third party to pay all or part of that money to the Receiver General on account of the debtor's liability (third-party garnishment)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_2_7, and_assoc]

end rule_OGR_37_2_7

namespace rule_OGR_37_2_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_2_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "An amount not paid as required by a third-party garnishment notice under subsection 37(2.7) is a debt due to Her Majesty." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_2_8, and_assoc]

end rule_OGR_37_2_8

namespace rule_OGR_37_2_9

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_2_9.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_2_9 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "this Act or the regulations provide for personal service of a request for information, notice, or demand" = true ∧
    x.premise "(a) server states charge of appropriate records and knowledge of the facts" = true ∧
    x.premise "(b) server states personal service on a named day on the addressee" = true ∧
    x.premise "(c) server identifies an attached true copy as an exhibit" = true ∧
    x.candidate "Where this Act or the regulations provide for personal service of a request for information, notice, or demand, an affidavit of the server stating (a) charge of appropriate records and knowledge of the facts, (b) personal service on a named day on the addressee, and (c) identification of an attached true copy as an exhibit is evidence of personal service and of the request, notice, or demand." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_2_9, and_assoc]

end rule_OGR_37_2_9

namespace rule_OGR_37_4

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_4.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "person received or obtained an unentitled or excess benefit payment" = true ∧
    x.premise "(a) cannot be collected within reasonably foreseeable future, OR (b) administrative collection costs likely equal or exceed amount, OR (c) repayment would cause undue hardship, OR (d) resulted from erroneous advice or administrative error in administering this Act" = true ∧
    x.premise "person has not been convicted of an offence under this Act or the Criminal Code in connection with obtaining the benefit payment" = true ∧
    x.defeats "a person convicted of an OAS Act or Criminal Code offence in obtaining the payment" = false ∧
    x.invoked "Notwithstanding subsections 37(1), (2), and (3) (note: s. 37(3) is repealed), the Minister may remit all or any portion of an unentitled or excess benefit payment if satisfied that (a) it cannot be collected within the reasonably foreseeable future, (b) collection costs are likely to equal or exceed the amount, (c) repayment would cause undue hardship, or (d) it resulted from erroneous advice or administrative error — unless the person was convicted of an OAS Act or Criminal Code offence in connection with obtaining the payment." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_4, and_assoc]

end rule_OGR_37_4

namespace rule_OGR_37_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "section 155.1 of the Financial Administration Act" = false ∧
    x.candidate "Section 155.1 of the Financial Administration Act (general Crown interest/administrative charges, outside this block) does not apply in relation to amounts owing to Her Majesty under this Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_37_5, and_assoc]

end rule_OGR_37_5

namespace rule_OGR_38_1

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_38_1.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_38_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an officer or employee of Her Majesty authorized by the Minister" = true ∧
    x.premise "authorized by the Minister for the purpose" = true ∧
    x.premise "acting in the course of their employment" = true ∧
    x.defeats "any other Act of Parliament or any Act of the legislature of a province" = false ∧
    x.invoked "Any officer or employee of Her Majesty authorized by the Minister may, in the course of employment and subject to any other federal or provincial Act, administer oaths and take affidavits, declarations, and solemn affirmations, with all the powers of a commissioner for taking affidavits." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_38_1, and_assoc]

end rule_OGR_38_1

namespace rule_OGR_38_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_38_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.invoked "For administering this Act or the regulations, the Minister may accept any oath, affidavit, declaration, or solemn affirmation administered or taken by an officer or employee of a federal department/body in Schedule I, IV, or V to the Financial Administration Act or of a provincial government department who has all the powers of a commissioner for taking affidavits." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_38_2, and_assoc]

end rule_OGR_38_2

namespace rule_OGR_39_1

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_39_1.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_39_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "province provides benefits similar to or as a supplement to OAS benefits for a pensioner or their spouse or common-law partner within that province" = true ∧
    x.premise "approved by the Governor in Council" = true ∧
    x.invoked "Where a province provides benefits similar or supplemental to OAS benefits for a pensioner or their spouse/common-law partner within that province, the Minister may, with Governor in Council approval, enter into an agreement with the provincial government whereby the provincial benefit may be included with the OAS benefit and paid on behalf of the provincial government in such manner as the agreement may provide." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_39_1, and_assoc]

end rule_OGR_39_1

namespace rule_OGR_39_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_39_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister and the provincial government" = true ∧
    x.invoked "A section 39(1) agreement may provide for the Minister to administer the provincial benefits on behalf of the provincial government in accordance with the agreement's terms and conditions." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_39_1_1, and_assoc]

end rule_OGR_39_1_1

namespace rule_OGR_39_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_39_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister (mandatory term of any s. 39 agreement) and the contracting provincial government" = true ∧
    x.performed "It shall be a term of a section 39 agreement that the provincial government reimburse the Minister for expenses incurred under the agreement." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_39_2, and_assoc]

end rule_OGR_39_2

namespace rule_OGR_40_1

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_40_1.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_40_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "a country other than Canada provides by law for old age or other benefits including survivors' or disability benefits" = true ∧
    x.premise "terms and conditions are approved by the Governor in Council" = true ∧
    x.invoked "Where a foreign country's law provides old age, survivors', disability, or other benefits, the Minister may on behalf of the Government of Canada, on Governor in Council-approved terms, enter into a reciprocal social security agreement covering (a) information exchange, (b)-(c) administration/extension/adjustment of benefits for residents/workers in either country, (d) totalization of residence and contribution periods, and (e) prorated benefit payments." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_40_1, and_assoc]

end rule_OGR_40_1

namespace rule_OGR_40_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_40_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.invoked "To give effect to a subsection 40(1) agreement, the Governor in Council may make regulations adapting and applying this Act to affected cases, including financial adjustments credited or charged to the Consolidated Revenue Fund." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_40_2, and_assoc]

end rule_OGR_40_2

namespace rule_OGR_41_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_41_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.invoked "The Governor in Council may by order declare any section 40 agreement to be in force, and when the order comes into force the agreement has the force of law in Canada while it remains in force." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_41_1, and_assoc]

end rule_OGR_41_1

namespace rule_OGR_41_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_41_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.performed "Notice of the day a section 40 agreement comes into force and ceases to be in force shall be given by proclamation of the Governor in Council published with the agreement's text in the Canada Gazette." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_41_2, and_assoc]

end rule_OGR_41_2

namespace rule_OGR_42_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_42_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Government of Canada" = true ∧
    x.performed "An order under section 41 shall be laid before each House of Parliament within the first 15 sitting days of that House after the order is made." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_42_1, and_assoc]

end rule_OGR_42_1

namespace rule_OGR_42_2

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_42_2.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_42_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "order has been laid before Parliament under s. 42(1)" = true ∧
    x.premise "no qualifying revocation motion is filed before the 20th sitting day" = true ∧
    x.defeats "filing of a qualifying revocation motion before the 20th sitting day" = false ∧
    x.candidate "A tabled section 41 order comes into force on the 30th sitting day after tabling unless before the 20th sitting day a revocation motion signed by at least 50 MPs (Commons) or 20 Senators (Senate) is filed with the appropriate Speaker." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_42_2, and_assoc]

end rule_OGR_42_2

namespace rule_OGR_42_3

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_42_3.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_42_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the House of Commons or the Senate" = true ∧
    x.premise "a motion for consideration is filed under s. 42(2)" = true ∧
    x.premise "considered in accordance with the rules of that House" = true ∧
    x.premise "no motion to the like effect has earlier been taken up and considered in the other House" = true ∧
    x.defeats "prior consideration of a like motion in the other House" = false ∧
    x.performed "Where a revocation motion is filed under subsection 42(2), that House shall take up and consider it in accordance with the rules of that House not later than its 6th sitting day after filing, unless a motion to the like effect was earlier taken up and considered in the other House." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_42_3, and_assoc]

end rule_OGR_42_3

namespace rule_OGR_42_4

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_42_4.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_42_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the House of Commons or the Senate and its Speaker" = true ∧
    x.premise "a motion has been taken up and considered in accordance with s. 42(3)" = true ∧
    x.premise "for putting the question: on the conclusion of the debate or at the expiration of the fifth hour" = true ∧
    x.performed "A motion taken up under subsection 42(3) shall be debated without interruption for not more than 5 hours, and on the conclusion of the debate or at the expiration of the fifth hour, the Speaker shall forthwith put every question necessary to dispose of it without further debate or amendment." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_42_4, and_assoc]

end rule_OGR_42_4

namespace rule_OGR_42_5

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_42_5.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_42_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the House adopting the revocation motion" = true ∧
    x.premise "motion taken up under s. 42(3) is adopted, with or without amendments" = true ∧
    x.performed "If a revocation motion under subsection 42(3) is adopted (with or without amendments), that House shall send a message to the other House requesting concurrence." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_42_5, and_assoc]

end rule_OGR_42_5

namespace rule_OGR_42_6

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_42_6.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_42_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the House receiving a concurrence request and its Speaker" = true ∧
    x.premise "a request for concurrence has been received under s. 42(5)" = true ∧
    x.performed "Within its first 15 sitting days after receiving a subsection 42(5) concurrence request, the receiving House shall, in accordance with its rules, take up and consider the motion and debate all questions in connection therewith without interruption for not more than 5 hours; on the conclusion of the debate or at the expiration of the fifth hour, its Speaker shall forthwith put every question necessary to determine concurrence without further debate or amendment." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_42_6, and_assoc]

end rule_OGR_42_6

namespace rule_OGR_42_7

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_42_7.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_42_7 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "revocation motion is adopted by the introducing House and concurred in by the other House" = true ∧
    x.defeats "41(1)" = false ∧
    x.candidate "Where a revocation motion is adopted by the introducing House and concurred in by the other House, the section 41 order stands revoked, without prejudice to making a further order to implement a subsequent agreement with that country." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_42_7, and_assoc]

end rule_OGR_42_7

namespace rule_OGR_42_8

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_42_8.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_42_8 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "revocation motion is not adopted by the introducing House, OR is adopted there but not concurred in by the other House" = true ∧
    x.candidate "Where a revocation motion is not adopted by the introducing House, or is adopted there but not concurred in by the other House, the section 41 order comes into force immediately upon that failure." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_42_8, and_assoc]

end rule_OGR_42_8

namespace rule_OGR_42_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_42_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of subsection 42(2), a day on which either House of Parliament sits is deemed to be a sitting day." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_42_9, and_assoc]

end rule_OGR_42_9

namespace rule_OGR_43

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_43.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_43 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "each House of Parliament enacts rules whereby regulations subject to negative resolution within s. 39 of the Interpretation Act may be subject to a resolution of both Houses" = true ∧
    x.defeats "42(1)" = false ∧
    x.defeats "42(2)" = false ∧
    x.defeats "42(3)" = false ∧
    x.defeats "42(4)" = false ∧
    x.defeats "42(5)" = false ∧
    x.defeats "42(6)" = false ∧
    x.defeats "42(7)" = false ∧
    x.defeats "42(8)" = false ∧
    x.defeats "42(9)" = false ∧
    x.defeats "section 39 of the Interpretation Act" = false ∧
    x.candidate "When each House of Parliament enacts rules for negative-resolution review under section 39 of the Interpretation Act (outside this block), section 42 is thereupon repealed and subsequent section 41 orders become subject to negative resolution of Parliament under section 39 of the Interpretation Act." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_43, and_assoc]

end rule_OGR_43

namespace rule_OGR_44_1

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_1.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person" = true ∧
    x.premise "(a) knowingly makes a false or misleading statement in a required/permitted application or statement, OR makes one false/misleading by non-disclosure of facts, OR obtains any benefit payment by false pretences; OR (b) being payee, negotiates or attempts to negotiate a cheque to which they are not entitled" = true ∧
    x.incident "Every person who (a) knowingly makes a false or misleading statement in an application/statement, makes one false or misleading by non-disclosure, or obtains a benefit payment by false pretences, or (b) as payee negotiates or attempts to negotiate an unentitled cheque, is guilty of an offence punishable on summary conviction. (Paragraph (c) is repealed; summary conviction sentencing lives in the Criminal Code, outside this block.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_1, and_assoc]

end rule_OGR_44_1

namespace rule_OGR_44_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "No information or complaint for an offence under this Act is open to objection on the ground that it covers more than one matter of complaint or relates to more than one offence." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2, and_assoc]

end rule_OGR_44_2

namespace rule_OGR_44_3A

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_3A.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_3A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Crown" = true ∧
    x.premise "commenced within 5 years after the Minister becomes aware of the subject-matter of the proceedings" = true ∧
    x.invoked "Proceedings under this Act in respect of an offence may be commenced at any time within 5 years after the Minister becomes aware of the subject-matter of the proceedings." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_3A, and_assoc]

end rule_OGR_44_3A

namespace rule_OGR_44_3B

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_3B.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_3B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Crown" = true ∧
    x.premise "more than 5 years have elapsed after the Minister becomes aware of the subject-matter of the proceedings" = true ∧
    x.performed "No proceedings under this Act in respect of an offence may be commenced later than 5 years after the Minister becomes aware of the subject-matter of the proceedings." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_3B, and_assoc]

end rule_OGR_44_3B

namespace rule_OGR_44_4

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_4.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Crown" = true ∧
    x.premise "a penalty for that act or omission has been imposed under s. 44.1" = true ∧
    x.defeats "44(1)" = false ∧
    x.defeats "proceedings under the Criminal Code" = false ∧
    x.performed "No proceeding shall be commenced under section 44 or the Criminal Code for an act or omission if a penalty for that act or omission has been imposed under section 44.1." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_4, and_assoc]

end rule_OGR_44_4

namespace rule_OGR_44_1_1

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_1_1.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Minister becomes aware of facts that in the Minister's opinion establish one of paragraphs (a), (a.1), (b), (c), (d), or (e)" = true ∧
    x.invoked "The Minister may impose an administrative penalty on a person for each of the following acts or omissions if facts establish in the Minister's opinion that the person: (a) made a statement or declaration in an application or otherwise that they knew was false or misleading; (a.1) knowingly failed to correct any inaccuracies in information provided by the Minister as required by ss. 5(6), 11(3.3), 15(2.4), 19(4.05), or 21(4.3); (b) made a statement or declaration in an application or otherwise that they knew was false or misleading because of the non-disclosure of facts; (c) knowingly failed to declare to the Minister all or some of the person's income; (d) received or obtained by cheque or otherwise an unentitled or excess benefit payment knowing so and did not return the cheque, payment, or excess amount without delay; or (e) participated in, assented to, or acquiesced in any act or omission in (a)-(d). (Penalty ceiling of $10,000 is set by s. 44.1(2).)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_1_1, and_assoc]

end rule_OGR_44_1_1

namespace rule_OGR_44_1_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_1_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The purpose of a section 44.1 penalty is to promote compliance with this Act and not to punish." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_1_1_1, and_assoc]

end rule_OGR_44_1_1_1

namespace rule_OGR_44_1_2

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_1_2.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person subject to a section 44.1 penalty (amount set by the Minister)" = true ∧
    x.premise "not more than $10,000 for each act or omission" = true ∧
    x.incident "The Minister may set the amount of a section 44.1 penalty for each act or omission at not more than $10,000." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_1_2, and_assoc]

end rule_OGR_44_1_2

namespace rule_OGR_44_1_3

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_1_3.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_1_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "(a) a prosecution for the act or omission has been initiated against the person, OR (b) 5 years have passed since the day the Minister became aware of the act or omission" = true ∧
    x.defeats "44.1(1)" = false ∧
    x.performed "A penalty shall not be imposed under subsection 44.1(1) if (a) a prosecution for the act or omission has been initiated against the person, or (b) 5 years have passed since the day the Minister became aware of the act or omission." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_1_3, and_assoc]

end rule_OGR_44_1_3

namespace rule_OGR_44_1_4

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_1_4.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_1_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "(a) presentation of new facts, OR (b) imposed without knowledge of or on a mistake as to a material fact, OR (c) cannot be collected within reasonably foreseeable future, OR (d) payment would cause undue hardship to the debtor" = true ∧
    x.invoked "The Minister may rescind or reduce a subsection 44.1(1) penalty (a) on presentation of new facts, (b) if imposed without knowledge of or by mistake as to a material fact, (c) if uncollectible within the reasonably foreseeable future, or (d) if payment would cause undue hardship." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_1_4, and_assoc]

end rule_OGR_44_1_4

namespace rule_OGR_44_2_1_DOC

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_1_DOC x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 44.2, “document” includes moneys, securities, books, records, letters, accounts, statements, correspondence, memoranda, film, microform, videotape, photographs, machine-readable records, other documentary material regardless of form, and any copy or printout of them." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_1_DOC, and_assoc]

end rule_OGR_44_2_1_DOC

namespace rule_OGR_44_2_1_DWELLING

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_1_DWELLING x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 44.2, “dwelling-house” means the whole or part of a building or structure kept or occupied as a permanent or temporary residence, including (a) a building in its yard connected by a doorway or covered enclosed passageway, and (b) a mobile unit designed and used as a permanent or temporary residence." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_1_DWELLING, and_assoc]

end rule_OGR_44_2_1_DWELLING

namespace rule_OGR_44_2_1_JUDGE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_1_JUDGE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 44.2, “judge” means a judge of a superior court having jurisdiction in the province where the matter arises or a judge of the Federal Court." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_1_JUDGE, and_assoc]

end rule_OGR_44_2_1_JUDGE

namespace rule_OGR_44_2_2

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_2.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "at any reasonable time" = true ∧
    x.premise "for a purpose relating to the administration or enforcement of this Act" = true ∧
    x.defeats "44.2(3)" = false ∧
    x.invoked "At any reasonable time for administering or enforcing this Act, the Minister may examine any document relating to benefit entitlement or amount, and for that purpose may (a) subject to subsection 44.2(3), enter premises where the Minister believes such a document is or should be kept, and (b) require the owner, occupant, or person in charge to give reasonable assistance, answer proper questions, and attend at the premises." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_2, and_assoc]

end rule_OGR_44_2_2

namespace rule_OGR_44_2_3

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_3.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the premises or place is a dwelling-house" = true ∧
    x.premise "no consent of the occupant has been given" = true ∧
    x.defeats "44.2(4)" = false ∧
    x.performed "If premises referred to in subsection 44.2(2) are a dwelling-house, the Minister may not enter without the occupant's consent except under a warrant issued under subsection 44.2(4)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_3, and_assoc]

end rule_OGR_44_2_3

namespace rule_OGR_44_2_4

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_4.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a judge" = true ∧
    x.premise "ex parte application by the Minister supported by information on oath" = true ∧
    x.premise "(a) reasonable grounds to believe the dwelling-house is a s. 44.2(2) premises/place" = true ∧
    x.premise "(b) entry is necessary for administering or enforcing this Act" = true ∧
    x.premise "(c) entry has been refused or reasonable grounds exist to believe it will be refused" = true ∧
    x.invoked "On ex parte application by the Minister, a judge may issue a warrant (with conditions) authorizing entry into a dwelling-house if satisfied by information on oath that (a) reasonable grounds exist that it is a s. 44.2(2) place, (b) entry is necessary for administering or enforcing this Act, and (c) entry has been or will reasonably be refused." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_4, and_assoc]

end rule_OGR_44_2_4

namespace rule_OGR_44_2_5

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_5.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a judge" = true ∧
    x.premise "judge is not satisfied entry into the dwelling-house is necessary for administering or enforcing this Act" = true ∧
    x.premise "judge is satisfied that access to a document that is or should be kept there has been or may be expected to be refused" = true ∧
    x.invoked "If not satisfied that dwelling-house entry is necessary but satisfied that access to a document kept there has been or may be refused, the judge may (a) order the occupant to provide the Minister reasonable access to the document, and (b) make any other appropriate order to carry out this Act's purposes." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_5, and_assoc]

end rule_OGR_44_2_5

namespace rule_OGR_44_2_6

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_6.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "for a purpose relating to the administration or enforcement of this Act" = true ∧
    x.premise "notice served personally or by confirmed delivery service stipulating a reasonable time" = true ∧
    x.defeats "44.2(7)" = false ∧
    x.invoked "Despite any other provision of this Act, subject to subsection 44.2(7), the Minister may by notice served personally or by confirmed delivery service require any person to provide information or documents within a stipulated reasonable time for administering or enforcing this Act." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_6, and_assoc]

end rule_OGR_44_2_6

namespace rule_OGR_44_2_7_THIRD_PARTY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_7_THIRD_PARTY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 44.2, “third party” refers to a person on whom the Minister imposes a requirement under subsection 44.2(6) to provide information or a document relating to one or more unnamed persons (inline definition in s. 44.2(7))." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_7_THIRD_PARTY, and_assoc]

end rule_OGR_44_2_7_THIRD_PARTY

namespace rule_OGR_44_2_7

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_7.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_7 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "requirement under s. 44.2(6) is imposed on a third party and relates to one or more unnamed persons" = true ∧
    x.defeats "44.2(8)" = false ∧
    x.performed "The Minister shall not impose on a person (defined inline in s. 44.2(7) as a “third party”) a subsection 44.2(6) requirement relating to one or more unnamed persons unless the Minister first obtains judicial authorization under subsection 44.2(8)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_7, and_assoc]

end rule_OGR_44_2_7

namespace rule_OGR_44_2_8_GROUP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_8_GROUP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 44.2, “group” refers to one or more unnamed persons to whom a third-party requirement under subsection 44.2(6) relates (inline definition in s. 44.2(8))." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_8_GROUP, and_assoc]

end rule_OGR_44_2_8_GROUP

namespace rule_OGR_44_2_8

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_8.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_8 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a judge" = true ∧
    x.premise "ex parte application by the Minister supported by information on oath" = true ∧
    x.premise "(a) the person or group is ascertainable" = true ∧
    x.premise "(b) the requirement is made to verify compliance by the person or persons in the group with a duty or obligation under this Act" = true ∧
    x.invoked "On ex parte application by the Minister, a judge may (subject to appropriate conditions) authorize a subsection 44.2(6) third-party requirement relating to unnamed persons (defined inline as the “group”) if satisfied on oath that (a) the person or group is ascertainable and (b) the requirement is made to verify compliance with a duty or obligation under this Act." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_8, and_assoc]

end rule_OGR_44_2_8

namespace rule_OGR_44_2_9

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_9.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_9 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister (implicit from s. 44.2(6))" = true ∧
    x.premise "an authorization is granted under s. 44.2(8)" = true ∧
    x.performed "If an authorization is granted under subsection 44.2(8), it shall be served together with the subsection 44.2(6) notice." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_9, and_assoc]

end rule_OGR_44_2_9

namespace rule_OGR_44_2_10

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_10.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_10 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a third party served with a subsection 44.2(6) notice under a subsection 44.2(8) authorization" = true ∧
    x.premise "authorization was granted under s. 44.2(8) and notice served under s. 44.2(6)" = true ∧
    x.premise "application made not later than 15 days after service of the notice" = true ∧
    x.invoked "Within 15 days after service of the notice, a third party may apply to the authorizing judge (or, if unable to act, another judge of the same court) for review of the subsection 44.2(8) authorization." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_10, and_assoc]

end rule_OGR_44_2_10

namespace rule_OGR_44_2_11

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_11.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_11 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a judge" = true ∧
    x.premise "hearing a review application under s. 44.2(10)" = true ∧
    x.invoked "On hearing a subsection 44.2(10) review application, a judge may cancel the authorization if not satisfied that the conditions in paragraphs 44.2(8)(a) to (d) have been met, or confirm or vary it if satisfied they have been met. (Statutory drafting note: s. 44.2(8) in force contains only paragraphs (a) and (b); the reference to '(a) to (d)' is a residual drafting artifact from prior repeal of (c)-(d).)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_11, and_assoc]

end rule_OGR_44_2_11

namespace rule_OGR_44_2_12A

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_12A.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_12A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person inspecting, examining, or receiving a document under section 44.2" = true ∧
    x.premise "a document is inspected, examined, or provided in accordance with s. 44.2" = true ∧
    x.invoked "When a document is inspected, examined, or provided in accordance with section 44.2, the person inspecting, examining, or receiving it may make or cause to be made one or more certified copies of it." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_12A, and_assoc]

end rule_OGR_44_2_12A

namespace rule_OGR_44_2_12B

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_12B.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_12B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the copy is a certified copy made under s. 44.2(12)" = true ∧
    x.candidate "Any certified copy made under subsection 44.2(12) is evidence of the nature and content of the original document and has the same probative force as the original document would have if it were proven in the ordinary way." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_12B, and_assoc]

end rule_OGR_44_2_12B

namespace rule_OGR_44_2_13

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_13 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any person" = true ∧
    x.performed "No person shall interfere with any person doing anything authorized under section 44.2, or prevent or attempt to prevent them from doing so." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_44_2_13, and_assoc]

end rule_OGR_44_2_13

namespace rule_OGR_45

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_45 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Crown" = true ∧
    x.performed "All benefits payable under this Act shall be paid out of the Consolidated Revenue Fund." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_45, and_assoc]

end rule_OGR_45

namespace rule_OGR_46

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_46 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Employment and Social Development" = true ∧
    x.performed "This Act shall be administered by the Minister of Employment and Social Development. (Note: s. 46.1 is repealed.)" = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_46, and_assoc]

end rule_OGR_46

namespace rule_OGR_47

abbrev CaseFacts := Findings (OgrCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasGeneralRecovery.rule_OGR_47.ogrCond.any (evalOgrCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasGeneralRecovery.rule_OGR_47 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "as soon as possible after the termination of each fiscal year if Parliament is then in session, OR if not in session, as soon as possible after the commencement of the next session of Parliament" = true ∧
    x.performed "The Minister shall submit to Parliament annually, as soon as possible after the termination of each fiscal year if Parliament is then in session (or, if not, as soon as possible after the commencement of the next session of Parliament), a report covering the administration of this Act and including an account of receipts and disbursements during the previous fiscal year." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasGeneralRecovery.rule_OGR_47, and_assoc]

end rule_OGR_47

end CaLaw.Semantics.NextOtherOasGeneralRecovery
