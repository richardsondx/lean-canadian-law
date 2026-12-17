import CaLaw.Rules.ExtraterritorialJurisdiction

namespace CaLaw.Semantics.ExtraterritorialJurisdiction

open CaLaw.Rules CaLaw.Rules.ExtraterritorialJurisdiction

structure Findings where
  accusedCanadian : Bool
  section7Jurisdiction : Bool
  consentDay : Option Nat

/-- The consent finding records the day offset from commencement, with day
    zero at commencement. The amount in the generated rule is in days. -/
def blocksContinuation (findings : Findings) : Bool :=
  match rule_CC_7_7.kind, rule_CC_7_7.amounts with
  | .prohibition, [(_, deadline)] =>
    let timely := findings.consentDay.any fun day => amountLe (Amount.ofInt day) deadline
    !findings.accusedCanadian && findings.section7Jurisdiction && !timely
  | _, _ => false

def reference (findings : Findings) : Prop :=
  findings.accusedCanadian = false ∧ findings.section7Jurisdiction = true ∧
    match findings.consentDay with
    | none => True
    | some day => 8 < day

theorem blocksContinuation_iff (findings : Findings) :
    reference findings ↔ blocksContinuation findings = true := by
  rcases findings with ⟨canadian, jurisdiction, consentDay⟩
  cases canadian <;> cases jurisdiction <;> cases consentDay <;>
    simp [reference, blocksContinuation, rule_CC_7_7, Option.any, amountLe, Amount.ofInt] <;>
    omega

example : blocksContinuation ⟨false, true, some 8⟩ = false := by decide
example : blocksContinuation ⟨false, true, some 9⟩ = true := by decide
example : blocksContinuation ⟨false, true, none⟩ = true := by decide
example : blocksContinuation ⟨true, true, none⟩ = false := by decide
example : blocksContinuation ⟨false, false, none⟩ = false := by decide

end CaLaw.Semantics.ExtraterritorialJurisdiction
