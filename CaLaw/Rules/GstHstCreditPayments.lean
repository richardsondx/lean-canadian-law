import CaLaw.Rules.GstHstCredit

namespace CaLaw.Rules.GstHstCredit

/-- Evaluate a payment rule's own encoded formula. Each branch reads only
the variables its formula names: income, the number of qualified dependants,
the paragraph (c) indicator, adjusted income and the amount C. -/
def branchPayment (rule : Rule) (inc n c adj prior : Amount) : Amount :=
  evalExpr [("inc", inc), ("n", n), ("c", c), ("adj", adj), ("prior3", prior)]
    (ruleFormula rule)

/-- Evaluate a shared-custody rule's own encoded formula on the two supplied
formula amounts. -/
def sharedCustodyPayment (rule : Rule) (fA fB : Amount) : Amount :=
  evalExpr [("fA", fA), ("fB", fB)] (ruleFormula rule)

end CaLaw.Rules.GstHstCredit
