import CaLaw.Rules.OasPensionPayment
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherOasPensionPayment
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_OASPAY_2_PENSION

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasPensionPayment.rule_OASPAY_2_PENSION x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“pension” means a monthly pension authorized to be paid under Part I. Part I is ss. 3 to 9.3: ss. 3 to 7.1 are in sibling block oas-pension-eligibility-amount, and ss. 8 to 9.3 are encoded here." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasPensionPayment.rule_OASPAY_2_PENSION, and_assoc]

end rule_OASPAY_2_PENSION

namespace rule_OASPAY_2_PENSIONER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasPensionPayment.rule_OASPAY_2_PENSIONER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“pensioner” means a person whose application for a pension has been approved." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasPensionPayment.rule_OASPAY_2_PENSIONER, and_assoc]

end rule_OASPAY_2_PENSIONER

namespace rule_OASPAY_2_APPLICATION

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasPensionPayment.rule_OASPAY_2_APPLICATION x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“application” means an application for a benefit. Bilingual note: English-only defined term ('Version anglaise seulement'); the French text says 'demande' in context." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasPensionPayment.rule_OASPAY_2_APPLICATION, and_assoc]

end rule_OASPAY_2_APPLICATION

namespace rule_OASPAY_2_APPLICANT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasPensionPayment.rule_OASPAY_2_APPLICANT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“applicant” means a person who has applied, or is deemed to have applied, for a benefit, or with respect to whom an application for a benefit has been waived." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasPensionPayment.rule_OASPAY_2_APPLICANT, and_assoc]

end rule_OASPAY_2_APPLICANT

namespace rule_OASPAY_2_BENEFIT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasPensionPayment.rule_OASPAY_2_BENEFIT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“benefit” means a pension, supplement or allowance." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasPensionPayment.rule_OASPAY_2_BENEFIT, and_assoc]

end rule_OASPAY_2_BENEFIT

namespace rule_OASPAY_2_MINISTER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasPensionPayment.rule_OASPAY_2_MINISTER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“Minister” means the Minister of Employment and Social Development." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasPensionPayment.rule_OASPAY_2_MINISTER, and_assoc]

end rule_OASPAY_2_MINISTER

namespace rule_OASPAY_2_PRESCRIBED

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasPensionPayment.rule_OASPAY_2_PRESCRIBED x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“prescribed” means prescribed by the regulations. Bilingual note: English-only defined term; the French says 'prévus par règlement' or 'réglementaires'. The Old Age Security Regulations are outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasPensionPayment.rule_OASPAY_2_PRESCRIBED, and_assoc]

end rule_OASPAY_2_PRESCRIBED

namespace rule_OASPAY_2_SUPPLEMENT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasPensionPayment.rule_OASPAY_2_SUPPLEMENT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“supplement” means a monthly guaranteed income supplement authorized to be paid under Part II (block oas-gis, not encoded here)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasPensionPayment.rule_OASPAY_2_SUPPLEMENT, and_assoc]

end rule_OASPAY_2_SUPPLEMENT

namespace rule_OASPAY_2_ALLOWANCE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasPensionPayment.rule_OASPAY_2_ALLOWANCE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“allowance” means the allowance authorized to be paid under Part III (block oas-allowance, not encoded here)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasPensionPayment.rule_OASPAY_2_ALLOWANCE, and_assoc]

end rule_OASPAY_2_ALLOWANCE

namespace rule_OASPAY_2_RELEASE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasPensionPayment.rule_OASPAY_2_RELEASE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“release”, in relation to a person who has been incarcerated, means release from custody on earned remission, at the expiry of a sentence, or on parole or statutory release that has not been terminated or revoked." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasPensionPayment.rule_OASPAY_2_RELEASE, and_assoc]

end rule_OASPAY_2_RELEASE

namespace rule_OASPAY_8_1A

abbrev CaseFacts := Findings (OasPensionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasPensionPayment.rule_OASPAY_8_1A.oasPensionCond.any (evalOasPensionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasPensionPayment.rule_OASPAY_8_1A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Crown" = true ∧
    x.premise "the person's application for a pension has been approved" = true ∧
    x.performed "Payment of a pension to a person begins in the first month after the person's application is approved. Prose conditions remain Design Plan v2 marked debt." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasPensionPayment.rule_OASPAY_8_1A, and_assoc]

end rule_OASPAY_8_1A

namespace rule_OASPAY_8_1B

abbrev CaseFacts := Findings (OasPensionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasPensionPayment.rule_OASPAY_8_1B.oasPensionCond.any (evalOasPensionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasPensionPayment.rule_OASPAY_8_1B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the application is approved after the last day of the month in which it was received" = true ∧
    x.premise "the earlier effective date is as prescribed by regulation" = true ∧
    x.premise "the earlier effective date is not before the day on which the application was received" = true ∧
    x.invoked "Where an application is approved after the last day of the month in which it was received, the approval may take effect as of an earlier date prescribed by regulation, but not before the day the application was received. Named gap: the prescribed earlier date (Old Age Security Regulations). Prose conditions remain Design Plan v2 marked debt." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasPensionPayment.rule_OASPAY_8_1B, and_assoc]

end rule_OASPAY_8_1B

namespace rule_OASPAY_8_2

abbrev CaseFacts := Findings (OasPensionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasPensionPayment.rule_OASPAY_8_2.oasPensionCond.any (evalOasPensionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasPensionPayment.rule_OASPAY_8_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the person has applied to receive a pension" = true ∧
    x.premise "the person attained the age of 65 years before the day on which the application was received (bilingual note: the French says ‘a déjà atteint l’âge de soixante-cinq ans au moment de la réception de la demande’, which may include receipt on the 65th birthday after the birthday has occurred; shared meaning unresolved)" = true ∧
    x.premise "the earlier effective day is as prescribed by regulation" = true ∧
    x.premise "the earlier effective day is not before the later of (a) the day one year before the day on which the application was received and (b) the day on which the applicant attained the age of 65 years" = true ∧
    x.invoked "Despite s. 8(1), where an applicant turned 65 before the day the application was received, the approval may take effect as of an earlier day prescribed by regulation, but not before the later of (a) one year before the day the application was received and (b) the day the applicant turned 65. The 'later of' floor is recorded as a condition, not a typed formula (it chooses a date, not an amount). Named gap: the prescribed earlier day. Bilingual note: English says the applicant must have attained 65 before the day the application was received; French says the applicant has already attained 65 at receipt (‘a déjà atteint l’âge de soixante-cinq ans au moment de la réception de la demande’). On receipt on the 65th birthday, after the birthday has occurred, the French wording may include the application while the English wording does not. The shared meaning is unresolved. Prose conditions remain Design Plan v2 marked debt." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasPensionPayment.rule_OASPAY_8_2, and_assoc]

end rule_OASPAY_8_2

namespace rule_OASPAY_8_2_1

abbrev CaseFacts := Findings (OasPensionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasPensionPayment.rule_OASPAY_8_2_1.oasPensionCond.any (evalOasPensionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasPensionPayment.rule_OASPAY_8_2_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Crown" = true ∧
    x.premise "the person is a person described in s. 5(3)" = true ∧
    x.premise "the person's application is approved while the person is incarcerated" = true ∧
    x.premise "the person is released" = true ∧
    x.premise "the person notifies the Minister in writing, before or after their release" = true ∧
    x.performed "Despite s. 8(1), if the application of a person described in s. 5(3) (incarcerated) is approved while the person is incarcerated, payment of the pension begins in respect of the month in which the person is released, but only after the person notifies the Minister in writing, before or after release. Relied on by reference: the s. 5(3) incarceration rule (sibling block oas-pension-eligibility-amount, OASP-5-3). Prose conditions remain Design Plan v2 marked debt." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasPensionPayment.rule_OASPAY_8_2_1, and_assoc]

end rule_OASPAY_8_2_1

namespace rule_OASPAY_8_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasPensionPayment.rule_OASPAY_8_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Crown" = true ∧
    x.defeats "the rest of the Old Age Security Act" = false ∧
    x.performed "Subject to the Act, the pension continues to be paid during the pensioner's lifetime and ceases with the payment for the month in which the pensioner dies." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasPensionPayment.rule_OASPAY_8_3, and_assoc]

end rule_OASPAY_8_3

namespace rule_OASPAY_9_1A

abbrev CaseFacts := Findings (OasPensionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_1A.oasPensionCond.any (evalOasPensionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_1A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Crown" = true ∧
    x.premise "the pensioner left Canada, before or after becoming a pensioner" = true ∧
    x.premise "the pensioner has remained outside Canada after becoming a pensioner for six consecutive months, exclusive of the month in which the pensioner left Canada" = true ∧
    x.premise "the pensioner continues to be absent from Canada after those six months" = true ∧
    x.performed "Where a pensioner, having left Canada before or after becoming a pensioner, has remained outside Canada after becoming a pensioner for six consecutive months, not counting the month of leaving, payment of the pension is suspended for any period the pensioner continues to be absent after those six months. Named gaps: residence in Canada and absence from Canada (meaning set by the Old Age Security Regulations, outside this block). Prose conditions remain Design Plan v2 marked debt." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_1A, and_assoc]

end rule_OASPAY_9_1A

namespace rule_OASPAY_9_1B

abbrev CaseFacts := Findings (OasPensionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_1B.oasPensionCond.any (evalOasPensionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_1B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "payment of the pension was suspended under s. 9(1)" = true ∧
    x.premise "the pensioner returns to Canada" = true ∧
    x.invoked "Payment of a pension suspended under s. 9(1) may be resumed with the month in which the pensioner returns to Canada. Prose conditions remain Design Plan v2 marked debt." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_1B, and_assoc]

end rule_OASPAY_9_1B

namespace rule_OASPAY_9_2

abbrev CaseFacts := Findings (OasPensionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_2.oasPensionCond.any (evalOasPensionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a pensioner outside Canada who had resided in Canada for at least twenty years after age eighteen when they left Canada" = true ∧
    x.premise "the circumstances described in s. 9(1) apply" = true ∧
    x.premise "the pensioner establishes that at the time they left Canada they had resided in Canada for at least twenty years after attaining the age of eighteen years" = true ∧
    x.defeats "9(1)" = false ∧
    x.candidate "In the circumstances of s. 9(1), payment may continue without suspension for any period the pensioner remains outside Canada if the pensioner establishes that, when they left Canada, they had resided in Canada for at least 20 years after turning 18. Named gaps: residence in Canada and absence from Canada (meaning set by the Old Age Security Regulations, outside this block). Bilingual note: the English says payment 'may be continued without suspension'; the French is mandatory and opens with a notwithstanding (« Malgré le paragraphe (1), il n’y a pas suspension du service de la pension »). The English is encoded, and the exception edge carries the same effect. Prose conditions remain Design Plan v2 marked debt." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_2, and_assoc]

end rule_OASPAY_9_2

namespace rule_OASPAY_9_3A

abbrev CaseFacts := Findings (OasPensionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_3A.oasPensionCond.any (evalOasPensionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_3A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Crown" = true ∧
    x.premise "the pensioner ceases to reside in Canada, before or after becoming a pensioner" = true ∧
    x.premise "six months have passed after the end of the month in which the pensioner ceased to reside in Canada" = true ∧
    x.performed "Where a pensioner ceases to reside in Canada, before or after becoming a pensioner, payment of the pension is suspended six months after the end of the month in which they ceased to reside in Canada. Named gaps: residence in Canada and absence from Canada (meaning set by the Old Age Security Regulations, outside this block). Prose conditions remain Design Plan v2 marked debt." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_3A, and_assoc]

end rule_OASPAY_9_3A

namespace rule_OASPAY_9_3B

abbrev CaseFacts := Findings (OasPensionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_3B.oasPensionCond.any (evalOasPensionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_3B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "payment of the pension was suspended under s. 9(3)" = true ∧
    x.premise "the pensioner resumes residence in Canada" = true ∧
    x.invoked "Payment of a pension suspended under s. 9(3) may be resumed with the month in which the pensioner resumes residence in Canada. Prose conditions remain Design Plan v2 marked debt." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_3B, and_assoc]

end rule_OASPAY_9_3B

namespace rule_OASPAY_9_4

abbrev CaseFacts := Findings (OasPensionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_4.oasPensionCond.any (evalOasPensionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a pensioner who had resided in Canada for at least twenty years after age eighteen when they ceased to reside in Canada" = true ∧
    x.premise "the circumstances described in s. 9(3) apply" = true ∧
    x.premise "the pensioner establishes that at the time they ceased to reside in Canada they had resided in Canada for at least twenty years after attaining the age of eighteen years" = true ∧
    x.defeats "9(3)" = false ∧
    x.candidate "In the circumstances of s. 9(3), payment may continue without suspension if the pensioner establishes that, when they ceased to reside in Canada, they had resided in Canada for at least 20 years after turning 18. Named gap: residence in Canada (meaning set by the Old Age Security Regulations, outside this block). Bilingual note: the English says payment 'may be continued without suspension'; the French is mandatory and opens with a notwithstanding (« Malgré le paragraphe (3), le service de la pension n’est pas suspendu »). The English is encoded, and the exception edge carries the same effect. Prose conditions remain Design Plan v2 marked debt." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_4, and_assoc]

end rule_OASPAY_9_4

namespace rule_OASPAY_9_5A

abbrev CaseFacts := Findings (OasPensionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_5A.oasPensionCond.any (evalOasPensionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_5A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the pensioner fails to comply with any of the provisions of the Act or the regulations" = true ∧
    x.invoked "Where a pensioner fails to comply with any provision of the Act or the regulations, payment of the pension may be suspended. Prose conditions remain Design Plan v2 marked debt." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_5A, and_assoc]

end rule_OASPAY_9_5A

namespace rule_OASPAY_9_5B

abbrev CaseFacts := Findings (OasPensionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_5B.oasPensionCond.any (evalOasPensionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_5B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "payment of the pension was suspended under s. 9(5)" = true ∧
    x.premise "the pensioner has complied with those provisions" = true ∧
    x.invoked "Where a pension is suspended under s. 9(5), payment may be resumed when the pensioner has complied with the provisions of the Act or the regulations they had failed to comply with. Prose conditions remain Design Plan v2 marked debt." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_5B, and_assoc]

end rule_OASPAY_9_5B

namespace rule_OASPAY_9_1_1

abbrev CaseFacts := Findings (OasPensionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_1_1.oasPensionCond.any (evalOasPensionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a pensioner" = true ∧
    x.premise "the request is made to the Minister in writing" = true ∧
    x.invoked "Any pensioner may ask the Minister in writing that their pension cease to be payable. Prose conditions remain Design Plan v2 marked debt." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_1_1, and_assoc]

end rule_OASPAY_9_1_1

namespace rule_OASPAY_9_1_2

abbrev CaseFacts := Findings (OasPensionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_1_2.oasPensionCond.any (evalOasPensionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Crown" = true ∧
    x.premise "the Minister approves a request under s. 9.1(1)" = true ∧
    x.performed "A pension ceases to be payable on the last day of the month in which the Minister approves a request under s. 9.1(1). Prose conditions remain Design Plan v2 marked debt." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_1_2, and_assoc]

end rule_OASPAY_9_1_2

namespace rule_OASPAY_9_1_3

abbrev CaseFacts := Findings (OasPensionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_1_3.oasPensionCond.any (evalOasPensionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_1_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a pensioner" = true ∧
    x.premise "the pensioner's pension has ceased to be payable under s. 9.1(2)" = true ∧
    x.premise "the request is made to the Minister in writing" = true ∧
    x.invoked "A pensioner whose pension has ceased to be payable under s. 9.1(2) may ask the Minister in writing that it be reinstated. Prose conditions remain Design Plan v2 marked debt." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_1_3, and_assoc]

end rule_OASPAY_9_1_3

namespace rule_OASPAY_9_1_4

abbrev CaseFacts := Findings (OasPensionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_1_4.oasPensionCond.any (evalOasPensionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_1_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Crown" = true ∧
    x.premise "the Minister has received a request under s. 9.1(3)" = true ∧
    x.premise "payment commences in the month following the month of receipt or in the month chosen by the pensioner in the request, whichever is later" = true ∧
    x.performed "A pension is reinstated, and payment begins, in the later of the month after the month in which the Minister receives a request under s. 9.1(3) and the month the pensioner chooses in the request. The 'whichever is later' choice is recorded as a condition, not a typed formula (it chooses a month, not an amount). Prose conditions remain Design Plan v2 marked debt." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_1_4, and_assoc]

end rule_OASPAY_9_1_4

namespace rule_OASPAY_9_2_RESUME

abbrev CaseFacts := Findings (OasPensionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_2_RESUME.oasPensionCond.any (evalOasPensionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_2_RESUME x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Crown" = true ∧
    x.premise "payment of the pension is suspended by virtue of s. 5(3)" = true ∧
    x.premise "the pensioner is released" = true ∧
    x.premise "the pensioner notifies the Minister in writing, before or after their release" = true ∧
    x.performed "Payment of a pension suspended because of s. 5(3) (incarceration) resumes in respect of the month in which the pensioner is released, but only after they notify the Minister in writing, before or after release. Relied on by reference: the s. 5(3) incarceration rule (sibling block oas-pension-eligibility-amount, OASP-5-3). Prose conditions remain Design Plan v2 marked debt." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_2_RESUME, and_assoc]

end rule_OASPAY_9_2_RESUME

namespace rule_OASPAY_9_3_1

abbrev CaseFacts := Findings (OasPensionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_3_1.oasPensionCond.any (evalOasPensionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_3_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a pensioner" = true ∧
    x.premise "payment of the pension has commenced" = true ∧
    x.premise "the request is made in the prescribed manner and within the prescribed time after payment commenced" = true ∧
    x.invoked "A pensioner may, in the prescribed manner and within the prescribed time after payment of the pension has begun, request cancellation of the pension. Named gaps: the prescribed manner and time (Old Age Security Regulations). Prose conditions remain Design Plan v2 marked debt." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_3_1, and_assoc]

end rule_OASPAY_9_3_1

namespace rule_OASPAY_9_3_2_a

abbrev CaseFacts := Findings (OasPensionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_3_2_a.oasPensionCond.any (evalOasPensionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_3_2_a x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the request under s. 9.3(1) is granted" = true ∧
    x.premise "the amount of any pension and related supplement and allowance is repaid within the prescribed time" = true ∧
    x.candidate "If a cancellation request is granted and every amount of the pension and related supplement and allowance is repaid within the prescribed time, the application for that pension is deemed never to have been made. Prose conditions remain Design Plan v2 marked debt." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_3_2_a, and_assoc]

end rule_OASPAY_9_3_2_a

namespace rule_OASPAY_9_3_2_b

abbrev CaseFacts := Findings (OasPensionCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_3_2_b.oasPensionCond.any (evalOasPensionCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_3_2_b x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the request under s. 9.3(1) is granted" = true ∧
    x.premise "the amount of any pension and related supplement and allowance is repaid within the prescribed time" = true ∧
    x.candidate "If a cancellation request is granted and the amounts are repaid within the prescribed time, the pension is deemed, for the purposes of the Act, not to have been payable during the period in question. Prose conditions remain Design Plan v2 marked debt." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.OasPensionPayment.rule_OASPAY_9_3_2_b, and_assoc]

end rule_OASPAY_9_3_2_b

end CaLaw.Semantics.NextOtherOasPensionPayment
