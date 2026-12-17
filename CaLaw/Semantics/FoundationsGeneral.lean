import CaLaw.Rules.FoundationsGeneral

namespace CaLaw.Semantics.FoundationsGeneral

open CaLaw.Rules CaLaw.Rules.FoundationsGeneral

/-- The case records the person's age in completed years at the act or omission. -/
def underTwelve (caseFacts : CcFgCase) : Prop :=
  caseFacts.ageYears < 12

theorem underTwelve_iff (caseFacts : CcFgCase) :
    underTwelve caseFacts ↔ evalRuleCcFgCond rule_CC_13 caseFacts = true := by
  simp [underTwelve, evalRuleCcFgCond, rule_CC_13, evalCcFgCond]

example : evalRuleCcFgCond rule_CC_13 ⟨11, []⟩ = true := by decide
example : evalRuleCcFgCond rule_CC_13 ⟨12, []⟩ = false := by decide

end CaLaw.Semantics.FoundationsGeneral
