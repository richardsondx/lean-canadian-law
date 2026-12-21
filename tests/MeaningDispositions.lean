import CaLaw.Semantics.NextOtherBiaClaimsPriorities
import CaLaw.Semantics.NextOtherOasPensionPayment
import CaLaw.Rules.CppAdminReview
import CaLaw.Rules.EtaRebates
import CaLaw.Rules.EtaAdminOffences

/-! Branch regressions against live rule records. All examples concern the
local disposition only, with findings supplied by the test. -/
namespace MeaningDispositions
set_option maxRecDepth 8192
open CaLaw.Rules CaLaw.Semantics.NextOther
open CaLaw.Rules.CppAdminReview CaLaw.Rules.EtaRebates
open CaLaw.Rules.EtaAdminOffences CaLaw.Rules.OasPensionPayment

private def base : Findings Unit where
  facts := ()
  actorInScope := fun _ => true
  premise := fun _ => true
  defeats := fun _ => false
  performed := fun _ => false
  invoked := fun _ => false
  incident := fun _ => false
  candidate := fun _ => false

-- Omission of a duty versus performance of forbidden conduct.
private def doneCase : Findings Unit := { base with performed := fun _ => true }
example : disposition r_CPP_113_1_11_15 base = true := by decide
example : disposition r_CPP_113_1_11_15 doneCase = false := by decide
example : disposition r_CPP_113_1_11_145 base = false := by decide
example : disposition r_CPP_113_1_11_145 doneCase = true := by decide

-- Summary administration prohibits publication unless the trustee or court permits it.
private def publicationRule := CaLaw.Rules.BiaClaimsPriorities.rule_BIA_155_c
private def publicationTest := CaLaw.Semantics.NextOtherBiaClaimsPriorities.rule_BIA_155_c.evaluate

example : publicationTest base = false := by decide
example : publicationTest { base with candidate := (· == publicationRule.statement) } = false := by decide
example : publicationTest { base with performed := (· == publicationRule.statement) } = true := by decide
example : publicationTest
    { base with
      performed := (· == publicationRule.statement)
      premise := (· == "Summary administration") } = false := by decide

-- Powers and permissions depend on invocation of the specific statement.
private def powerCase : Findings Unit :=
  { base with
    actorInScope := (· == "the Governor in Council")
    premise := (· == "The Minister of Finance makes a recommendation under subsection 113.1(5)")
    invoked := (· == r_CPP_113_1_6.statement) }
example : disposition r_CPP_113_1_6 powerCase = true := by decide
example : disposition r_CPP_113_1_6 { powerCase with actorInScope := fun _ => false } = false := by decide
example : disposition r_CPP_113_1_6 { powerCase with premise := fun _ => false } = false := by decide
example : disposition r_CPP_113_1_6 { powerCase with invoked := fun _ => false } = false := by decide
example : disposition rule_OASPAY_9_1_1 base = false := by decide
example : disposition rule_OASPAY_9_1_1 { base with invoked := fun _ => true } = true := by decide

-- Either subject-to edge defeats this local result. An unrelated one cannot.
example : disposition r_CPP_113_1_6 { powerCase with defeats := (· == "113.1(7)") } = false := by decide
example : disposition r_CPP_113_1_6 { powerCase with defeats := (· == "113.1(8)") } = false := by decide
example : disposition r_CPP_113_1_6 { powerCase with defeats := (· == "113.1(9)") } = true := by decide
-- A notwithstanding edge points the other way.
example : disposition rule_OASPAY_8_2
    { base with invoked := fun _ => true, defeats := (· == "8(1)") } = true := by decide

private def subjectCase : Findings Unit := { base with candidate := fun _ => true }
example : disposition r_CPP_113_1_16 base = false := by decide
example : disposition r_CPP_113_1_16 subjectCase = true := by decide
example : disposition r_CPP_115_1_3 subjectCase = true := by decide
example : disposition rule_ETA_256_21_8 subjectCase = true := by decide
example : disposition r_CPP_113_1_11_12 subjectCase = true := by decide
example : disposition r_CPP_113_1_11_12
    { subjectCase with defeats := (· == "113.1(11.05)") } = false := by decide
example : disposition rule_ETA_327_2 subjectCase = false := by decide
example : disposition rule_ETA_327_2 { base with incident := fun _ => true } = true := by decide

-- A favourable prose finding cannot bypass the typed approval test.
open CaLaw.Semantics.NextOtherOasPensionPayment.rule_OASPAY_8_1A
private def pension (facts : List OasPensionFact) : CaseFacts :=
  { facts := { facts := facts }
    actorInScope := (· == "the Crown")
    premise := fun _ => true
    defeats := fun _ => false
    performed := fun _ => false
    invoked := fun _ => false
    incident := fun _ => false
    candidate := fun _ => false }
example : disposition rule_OASPAY_8_1A (pension []) = true := by decide
example : evaluate (pension []) = false := by decide
example : evaluate (pension [.applicationApproved]) = true := by decide
example : evaluate { pension [.applicationApproved] with performed := fun _ => true } = false := by decide
end MeaningDispositions
