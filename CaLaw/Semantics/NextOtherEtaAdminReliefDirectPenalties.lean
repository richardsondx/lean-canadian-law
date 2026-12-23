import CaLaw.Rules.EtaAdminReliefDirectPenalties
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherEtaAdminReliefDirectPenalties
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_ETA_RP_281_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_281_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The filing or provision of information is under Part IX." = true ∧
    x.invoked "The Minister may at any time extend in writing the time to file a return or provide information under Part IX." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_281_1, and_assoc]

end rule_ETA_RP_281_1

namespace rule_ETA_RP_281_2_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_281_2_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the person" = true ∧
    x.premise "The Minister extended the person's time for filing the return or providing information." = true ∧
    x.performed "A person whose deadline is extended must file the return or provide the information within the extended time." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_281_2_A, and_assoc]

end rule_ETA_RP_281_2_A

namespace rule_ETA_RP_281_2_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_281_2_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the person" = true ∧
    x.premise "The Minister extended the person's time for filing the return or providing information." = true ∧
    x.premise "The person must report the payable tax or net tax in the return." = true ∧
    x.performed "Pay or remit any tax or net tax payable and required to be reported in the return within the extended time." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_281_2_B, and_assoc]

end rule_ETA_RP_281_2_B

namespace rule_ETA_RP_281_2_C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_281_2_C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The Minister extended the person's time for filing the return or providing information." = true ∧
    x.premise "Section 280 interest is payable on tax or net tax required to be reported." = true ∧
    x.candidate "Calculate s. 280 interest on tax or net tax reportable in the return as though the payment deadline were the day the extension expires." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_281_2_C, and_assoc]

end rule_ETA_RP_281_2_C

namespace rule_ETA_RP_281_2_D

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_281_2_D x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The Minister extended the person's time for filing the return or providing information." = true ∧
    x.premise "A section 280.1 penalty is payable in respect of the return." = true ∧
    x.candidate "Calculate s. 280.1 penalty on the return as though the filing deadline were the day the extension expires." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_281_2_D, and_assoc]

end rule_ETA_RP_281_2_D

namespace rule_ETA_RP_281_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_281_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The Minister acts on or before the day ten calendar years after the reporting period ends, or the person applies by that day." = true ∧
    x.premise "Interest under section 280 is payable on an amount required to be remitted or paid under Part IX in respect of the period." = true ∧
    x.invoked "The Minister may waive or cancel section 280 interest on an amount the person must remit or pay under Part IX for the reporting period." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_281_1_1, and_assoc]

end rule_ETA_RP_281_1_1

namespace rule_ETA_RP_281_1_2_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_281_1_2_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The Minister acts on or before the day ten calendar years after the reporting period ends, or the person applies by that day." = true ∧
    x.premise "The penalty under section 280 became payable before April 1, 2007 and relates to the reporting period." = true ∧
    x.invoked "The Minister may waive or cancel all or part of a penalty that became payable under section 280 before April 1, 2007 for the reporting period." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_281_1_2_A, and_assoc]

end rule_ETA_RP_281_1_2_A

namespace rule_ETA_RP_281_1_2_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_281_1_2_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The Minister acts on or before the day ten calendar years after the reporting period ends, or the person applies by that day." = true ∧
    x.premise "A penalty is payable under one of those sections in respect of the period's return." = true ∧
    x.invoked "The Minister may waive or cancel all or part of a penalty payable under section 280.1, 280.11 or 284.01 in respect of a return for the period." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_281_1_2_B, and_assoc]

end rule_ETA_RP_281_1_2_B

namespace rule_ETA_RP_282

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_282 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The Minister sends a demand that designates the period or transaction and stipulates a reasonable time." = true ∧
    x.invoked "The Minister may send a demand requiring any person to file a Part IX return for the designated period or transaction within the reasonable time stipulated." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_282, and_assoc]

end rule_ETA_RP_282

namespace rule_ETA_RP_282_DUTY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_282_DUTY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the person" = true ∧
    x.premise "The Minister has sent a demand under section 282 specifying the period or transaction and a reasonable filing deadline." = true ∧
    x.performed "On a demand by the Minister, the recipient must file the Part IX return for the designated period or transaction within the reasonable time in the demand." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_282_DUTY, and_assoc]

end rule_ETA_RP_282_DUTY

namespace rule_ETA_RP_283

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_283 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the person" = true ∧
    x.premise "The person fails to file when required by a section 282 demand." = true ∧
    x.incident "Failure to file as required by a section 282 demand incurs a $250 penalty." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_283, and_assoc]

end rule_ETA_RP_283

namespace rule_ETA_RP_284

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_284 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the person" = true ∧
    x.premise "The person fails to provide information or a document when and as required under Part IX or its regulations." = true ∧
    x.premise "The Minister has not waived the penalty." = true ∧
    x.premise "Either the information was not required in respect of another person, or the person did not make a reasonable effort to obtain it." = true ∧
    x.incident "A person who fails to provide required information or a document when and as required incurs $100 per failure, subject to ministerial waiver and the reasonable-effort exception for information about another person." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_284, and_assoc]

end rule_ETA_RP_284

namespace rule_ETA_RP_284_WAIVER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_284_WAIVER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "A failure would otherwise attract the section 284 penalty." = true ∧
    x.defeats "284" = false ∧
    x.invoked "The Minister may waive the section 284 penalty." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_284_WAIVER, and_assoc]

end rule_ETA_RP_284_WAIVER

namespace rule_ETA_RP_284_EFFORT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_284_EFFORT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the person" = true ∧
    x.premise "The required information is in respect of another person and the person made a reasonable effort to obtain it." = true ∧
    x.defeats "284" = false ∧
    x.candidate "The section 284 penalty does not apply to a failure to provide information required in respect of another person if a reasonable effort was made to obtain it." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_284_EFFORT, and_assoc]

end rule_ETA_RP_284_EFFORT

namespace rule_ETA_RP_284_01

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_284_01 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the person" = true ∧
    x.premise "The person fails to report or provide a prescribed amount or item of information as and when required in the prescribed return, including when nonfiling causes such a failure, or misstates it in that return." = true ∧
    x.incident "Each failure to report a prescribed amount or supply prescribed information as and when required in a prescribed return, or each misstatement in that return, attracts an additional penalty in an amount determined in the prescribed manner." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_284_01, and_assoc]

end rule_ETA_RP_284_01

namespace rule_ETA_RP_284_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_284_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the reporting institution" = true ∧
    x.premise "The reporting institution fails to report when and as required, or misstates, an actual amount in the subsection 273.2(3) information return." = true ∧
    x.premise "Subsection 273.2(5) does not allow the reporting institution to provide a reasonable estimate for that amount." = true ∧
    x.premise "The institution does not exercise due diligence in attempting to report the actual amount." = true ∧
    x.incident "For each covered failure or misstatement without due diligence, the additional penalty is the lesser of $1,000 and 1% of the absolute difference between the actual amount and zero for failure or the reported amount for a misstatement." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_284_1_1, and_assoc]

end rule_ETA_RP_284_1_1

namespace rule_ETA_RP_284_1_1_ESTIMATE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_284_1_1_ESTIMATE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the reporting institution" = true ∧
    x.premise "Subsection 273.2(5) allows the reporting institution to provide a reasonable estimate of the actual amount." = true ∧
    x.defeats "284.1(1)" = false ∧
    x.candidate "The actual-amount penalty excludes an actual amount for which subsection 273.2(5) allows the institution to provide a reasonable estimate." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_284_1_1_ESTIMATE, and_assoc]

end rule_ETA_RP_284_1_1_ESTIMATE

namespace rule_ETA_RP_284_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_284_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the reporting institution" = true ∧
    x.premise "The institution fails to provide a reasonable estimate when and as required in the subsection 273.2(3) information return for a fiscal year." = true ∧
    x.premise "The amount is not an actual amount, or subsection 273.2(5) allows a reasonable estimate of the actual amount." = true ∧
    x.premise "The institution does not exercise due diligence in attempting to report such an estimate." = true ∧
    x.incident "For each covered failure without due diligence, the additional penalty is the lesser of $1,000 and 1% of the sum of amounts that became collectible by or were collected by that institution as or on account of Division II tax and input tax credits it claimed in its filed Division V returns, for reporting periods in the fiscal year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_284_1_2, and_assoc]

end rule_ETA_RP_284_1_2

namespace rule_ETA_RP_284_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_284_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "A penalty is payable under section 284.1." = true ∧
    x.invoked "The Minister may waive or cancel all or any portion of a penalty payable under section 284.1." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_284_1_3, and_assoc]

end rule_ETA_RP_284_1_3

namespace rule_ETA_RP_285_RETURN

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_285_RETURN x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For section 285, a return includes the listed return, application, form, certificate, statement, invoice or answer made in respect of a reporting period or transaction." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_285_RETURN, and_assoc]

end rule_ETA_RP_285_RETURN

namespace rule_ETA_RP_285

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_285 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the person" = true ∧
    x.premise "The person makes, participates in, assents to or acquiesces in a false statement or omission knowingly or in circumstances amounting to gross negligence." = true ∧
    x.premise "The statement or omission is in a return, application, form, certificate, statement, invoice or answer made for a reporting period or transaction." = true ∧
    x.incident "The penalty is the greater of $250 and 25% of the sum of the relevant components: actual net tax for the reporting period less net tax for the same period calculated from the information in the return, with a nil floor under section 125, excess of actual over return-based tax payable, and excess of return-based over actual rebate under Part IX. Use zero for both inputs of any irrelevant branch." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReliefDirectPenalties.rule_ETA_RP_285, and_assoc]

end rule_ETA_RP_285

end CaLaw.Semantics.NextOtherEtaAdminReliefDirectPenalties
