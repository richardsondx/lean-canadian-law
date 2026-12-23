import CaLaw.Lifts
import CaLaw.LiftTime
import CaLaw.Rules.Labour

open CaLaw.Lifts

-- Use a real generated record and synthetic dates. Day 12 is excluded.
private def employmentRule : DatedRule :=
  ⟨CaLaw.Rules.Labour.rule_CLC_230_1, .interval 10 12⟩

example : employmentRule.atDay 10 ClcTermination.applies
    { terminated := true, serviceMonths := 3 } = .evaluated true := by decide
example : employmentRule.atDay 11 ClcTermination.applies
    { terminated := true, serviceMonths := 2 } = .evaluated false := by decide
example : employmentRule.atDay 12 ClcTermination.applies
    { terminated := true, serviceMonths := 3 } = .unsupportedDay := by decide
example : employmentRule.atDay 11 EtaAdminGeneral.applies {} = .noGate := by decide

-- CC-696.72(a): commencement after filing does not bring an earlier application into scope.
example : (CcAppealsCommissionEstablishment.gateFor "CC-696.72-a").map
    (CcAppealsCommissionEstablishment.evaluate
      { section3of2024c33InForce := true
        partXXI1ApplicationAfterCommencement := false
        miscarriageGround := true }) = some false := by decide

example : (CcAppealsCommissionEstablishment.gateFor "CC-696.72-a").map
    (CcAppealsCommissionEstablishment.evaluate
      { section3of2024c33InForce := true
        partXXI1ApplicationAfterCommencement := true
        miscarriageGround := true }) = some true := by decide
