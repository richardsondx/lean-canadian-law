import CaLaw.Rules.GstHstCreditPayments

/-!
# CaLaw.Semantics.GstCredit: the GST/HST credit (ita-gst-credit)

The reference below is written from the text of Income Tax Act s. 122.5(3)
and (3.001) to (3.005). All six subsections share one shape. A is the total
of paragraphs (a) to (f), each of which applies or not according to the
household. B is a percentage of adjusted income over a threshold. The
encoded rules split each subsection into three branch formulas. Each
theorem shows that one branch formula is the paragraph-by-paragraph total
for every household of that branch.
-/
namespace CaLaw.Semantics.GstCredit

open CaLaw.Rules CaLaw.Rules.GstHstCredit

/-- The dollar amounts and rates that one subsection states. -/
structure CreditAmounts where
  base : Amount
  supplement : Amount
  phaseInRate : Amount
  phaseInThreshold : Amount
  reductionRate : Amount
  reductionThreshold : Amount

/-- The household findings that paragraphs (a) to (f) of A turn on, in
relation to the specified month. The last finding is the entitlement under
subsection 118(1), paragraph (b) of the description of B, in respect of a
qualified dependant. -/
structure Household where
  hasQualifiedRelation : Bool
  dependants : Nat
  claimsDependantCredit : Bool

def nothing : Amount := ⟨0, 1⟩

/-- A paragraph of A adds its amount only when its condition holds. -/
def paragraph (applies : Bool) (amount : Amount) : Amount :=
  if applies then amount else nothing

/-- Paragraph (c) needs no qualified relation and the subsection 118(1)
entitlement in respect of a qualified dependant. -/
def paragraphC (home : Household) : Bool :=
  !home.hasQualifiedRelation && home.claimsDependantCredit && decide (1 ≤ home.dependants)

/-- A, as the total of paragraphs (a) to (f) in the order of the text.
Paragraph (d) counts every qualified dependant other than one for whom
paragraph (c) includes an amount. -/
def totalA (law : CreditAmounts) (home : Household) (inc : Amount) : Amount :=
  amountAdd (amountAdd (amountAdd (amountAdd (amountAdd
    law.base
    (paragraph home.hasQualifiedRelation law.base))
    (paragraph (paragraphC home) law.base))
    (amountMul law.supplement
      (amountSub (Amount.ofInt home.dependants)
        (Amount.ofInt (if paragraphC home then 1 else 0)))))
    (paragraph (!home.hasQualifiedRelation && decide (1 ≤ home.dependants)) law.supplement))
    (paragraph (!home.hasQualifiedRelation && decide (home.dependants = 0))
      (amountMin law.supplement
        (amountMul law.phaseInRate (amountExcess inc law.phaseInThreshold))))

/-- B, a percentage of the amount, if any, by which adjusted income exceeds
the threshold. -/
def reductionB (law : CreditAmounts) (adj : Amount) : Amount :=
  amountMul law.reductionRate (amountExcess adj law.reductionThreshold)

/-- Subsections (3) and (3.005): one quarter of the amount, if any, by
which A exceeds B. -/
def quarterOfExcess (law : CreditAmounts) (home : Household) (inc adj : Amount) : Amount :=
  amountMul ⟨1, 4⟩ (amountExcess (totalA law home inc) (reductionB law adj))

/-- Subsection (3.001): A - B - C, nil under section 257 where negative. -/
def netOfPrior (law : CreditAmounts) (home : Household) (inc adj prior : Amount) : Amount :=
  amountExcess (amountSub (totalA law home inc) (reductionB law adj)) prior

/-- Subsections (3.002) to (3.004): 0.25 × (A - B) - C, nil under section
257 where negative. -/
def quarterNetOfPrior (law : CreditAmounts) (home : Household) (inc adj prior : Amount) :
    Amount :=
  amountExcess (amountMul ⟨1, 4⟩ (amountSub (totalA law home inc) (reductionB law adj))) prior

theorem amountAdd_nothing (a : Amount) : amountAdd a nothing = a := by
  cases a
  simp [amountAdd, nothing]

theorem amountSub_whole (a b : Int) :
    amountSub (Amount.ofInt a) (Amount.ofInt b) = Amount.ofInt (a - b) := by
  simp [amountSub, Amount.ofInt]

theorem amountMul_none (s : Int) : amountMul ⟨s, 1⟩ (Amount.ofInt 0) = nothing := by
  simp [amountMul, Amount.ofInt, nothing]

/-- With a qualified relation A is the base amount twice plus the supplement
for each qualified dependant. Income and the subsection 118(1) entitlement
do not enter. -/
theorem totalA_couple (law : CreditAmounts) (dependants : Nat) (claims : Bool) (inc : Amount) :
    totalA law ⟨true, dependants, claims⟩ inc =
      amountAdd (amountAdd law.base law.base)
        (amountMul law.supplement (Amount.ofInt dependants)) := by
  simp [totalA, paragraph, paragraphC, amountAdd_nothing, amountSub_whole]

/-! ## Subsection 122.5(3) -/

def law3 : CreditAmounts :=
  ⟨⟨213, 1⟩, ⟨112, 1⟩, ⟨2, 100⟩, ⟨6911, 1⟩, ⟨5, 100⟩, ⟨27749, 1⟩⟩

theorem single_3 (inc n c adj prior : Amount) :
    branchPayment rule_ITA_122_5_3_single inc n c adj prior =
      quarterOfExcess law3 ⟨false, 0, false⟩ inc adj := by
  simp [quarterOfExcess, totalA, reductionB, paragraph, paragraphC, law3, amountAdd_nothing,
    amountSub_whole, amountMul_none]
  rfl

theorem couple_3 (dependants : Nat) (claims : Bool) (inc c adj prior : Amount) :
    branchPayment rule_ITA_122_5_3_couple inc (Amount.ofInt dependants) c adj prior =
      quarterOfExcess law3 ⟨true, dependants, claims⟩ inc adj := by
  simp [quarterOfExcess, totalA, reductionB, paragraph, paragraphC, law3, amountAdd_nothing,
    amountSub_whole]
  rfl

theorem parent_3 (others : Nat) (claims : Bool) (inc adj prior : Amount) :
    branchPayment rule_ITA_122_5_3_parent inc (Amount.ofInt (others + 1 : Nat))
        (Amount.ofInt (if claims then 1 else 0)) adj prior =
      quarterOfExcess law3 ⟨false, others + 1, claims⟩ inc adj := by
  cases claims <;>
    simp [quarterOfExcess, totalA, reductionB, paragraph, paragraphC, law3, amountAdd_nothing] <;>
    rfl

/-! ## Subsection 122.5(3.001) -/

def law3001 : CreditAmounts :=
  ⟨⟨580, 1⟩, ⟨306, 1⟩, ⟨2, 100⟩, ⟨9412, 1⟩, ⟨5, 100⟩, ⟨37789, 1⟩⟩

theorem single_3001 (inc n c adj prior : Amount) :
    branchPayment rule_ITA_122_5_3_001_single inc n c adj prior =
      netOfPrior law3001 ⟨false, 0, false⟩ inc adj prior := by
  simp [netOfPrior, totalA, reductionB, paragraph, paragraphC, law3001, amountAdd_nothing,
    amountSub_whole, amountMul_none]
  rfl

theorem couple_3001 (dependants : Nat) (claims : Bool) (inc c adj prior : Amount) :
    branchPayment rule_ITA_122_5_3_001_couple inc (Amount.ofInt dependants) c adj prior =
      netOfPrior law3001 ⟨true, dependants, claims⟩ inc adj prior := by
  simp [netOfPrior, totalA, reductionB, paragraph, paragraphC, law3001, amountAdd_nothing,
    amountSub_whole]
  rfl

theorem parent_3001 (others : Nat) (claims : Bool) (inc adj prior : Amount) :
    branchPayment rule_ITA_122_5_3_001_parent inc (Amount.ofInt (others + 1 : Nat))
        (Amount.ofInt (if claims then 1 else 0)) adj prior =
      netOfPrior law3001 ⟨false, others + 1, claims⟩ inc adj prior := by
  cases claims <;>
    simp [netOfPrior, totalA, reductionB, paragraph, paragraphC, law3001, amountAdd_nothing] <;>
    rfl

/-! ## Subsection 122.5(3.002) -/

def law3002 : CreditAmounts :=
  ⟨⟨918, 1⟩, ⟨483, 1⟩, ⟨6, 100⟩, ⟨9919, 1⟩, ⟨15, 100⟩, ⟨39826, 1⟩⟩

theorem single_3002 (inc n c adj prior : Amount) :
    branchPayment rule_ITA_122_5_3_002_single inc n c adj prior =
      quarterNetOfPrior law3002 ⟨false, 0, false⟩ inc adj prior := by
  simp [quarterNetOfPrior, totalA, reductionB, paragraph, paragraphC, law3002, amountAdd_nothing,
    amountSub_whole, amountMul_none]
  rfl

theorem couple_3002 (dependants : Nat) (claims : Bool) (inc c adj prior : Amount) :
    branchPayment rule_ITA_122_5_3_002_couple inc (Amount.ofInt dependants) c adj prior =
      quarterNetOfPrior law3002 ⟨true, dependants, claims⟩ inc adj prior := by
  simp [quarterNetOfPrior, totalA, reductionB, paragraph, paragraphC, law3002, amountAdd_nothing,
    amountSub_whole]
  rfl

theorem parent_3002 (others : Nat) (claims : Bool) (inc adj prior : Amount) :
    branchPayment rule_ITA_122_5_3_002_parent inc (Amount.ofInt (others + 1 : Nat))
        (Amount.ofInt (if claims then 1 else 0)) adj prior =
      quarterNetOfPrior law3002 ⟨false, others + 1, claims⟩ inc adj prior := by
  cases claims <;>
    simp [quarterNetOfPrior, totalA, reductionB, paragraph, paragraphC, law3002, amountAdd_nothing] <;>
    rfl

/-! ## Subsection 122.5(3.003) -/

def law3003 : CreditAmounts :=
  ⟨⟨918, 1⟩, ⟨483, 1⟩, ⟨6, 100⟩, ⟨9919, 1⟩, ⟨15, 100⟩, ⟨39826, 1⟩⟩

theorem single_3003 (inc n c adj prior : Amount) :
    branchPayment rule_ITA_122_5_3_003_single inc n c adj prior =
      quarterNetOfPrior law3003 ⟨false, 0, false⟩ inc adj prior := by
  simp [quarterNetOfPrior, totalA, reductionB, paragraph, paragraphC, law3003, amountAdd_nothing,
    amountSub_whole, amountMul_none]
  rfl

theorem couple_3003 (dependants : Nat) (claims : Bool) (inc c adj prior : Amount) :
    branchPayment rule_ITA_122_5_3_003_couple inc (Amount.ofInt dependants) c adj prior =
      quarterNetOfPrior law3003 ⟨true, dependants, claims⟩ inc adj prior := by
  simp [quarterNetOfPrior, totalA, reductionB, paragraph, paragraphC, law3003, amountAdd_nothing,
    amountSub_whole]
  rfl

theorem parent_3003 (others : Nat) (claims : Bool) (inc adj prior : Amount) :
    branchPayment rule_ITA_122_5_3_003_parent inc (Amount.ofInt (others + 1 : Nat))
        (Amount.ofInt (if claims then 1 else 0)) adj prior =
      quarterNetOfPrior law3003 ⟨false, others + 1, claims⟩ inc adj prior := by
  cases claims <;>
    simp [quarterNetOfPrior, totalA, reductionB, paragraph, paragraphC, law3003, amountAdd_nothing] <;>
    rfl

/-! ## Subsection 122.5(3.004) -/

def law3004 : CreditAmounts :=
  ⟨⟨1047, 1⟩, ⟨552, 1⟩, ⟨6, 100⟩, ⟨11337, 1⟩, ⟨15, 100⟩, ⟨45521, 1⟩⟩

theorem single_3004 (inc n c adj prior : Amount) :
    branchPayment rule_ITA_122_5_3_004_single inc n c adj prior =
      quarterNetOfPrior law3004 ⟨false, 0, false⟩ inc adj prior := by
  simp [quarterNetOfPrior, totalA, reductionB, paragraph, paragraphC, law3004, amountAdd_nothing,
    amountSub_whole, amountMul_none]
  rfl

theorem couple_3004 (dependants : Nat) (claims : Bool) (inc c adj prior : Amount) :
    branchPayment rule_ITA_122_5_3_004_couple inc (Amount.ofInt dependants) c adj prior =
      quarterNetOfPrior law3004 ⟨true, dependants, claims⟩ inc adj prior := by
  simp [quarterNetOfPrior, totalA, reductionB, paragraph, paragraphC, law3004, amountAdd_nothing,
    amountSub_whole]
  rfl

theorem parent_3004 (others : Nat) (claims : Bool) (inc adj prior : Amount) :
    branchPayment rule_ITA_122_5_3_004_parent inc (Amount.ofInt (others + 1 : Nat))
        (Amount.ofInt (if claims then 1 else 0)) adj prior =
      quarterNetOfPrior law3004 ⟨false, others + 1, claims⟩ inc adj prior := by
  cases claims <;>
    simp [quarterNetOfPrior, totalA, reductionB, paragraph, paragraphC, law3004, amountAdd_nothing] <;>
    rfl

/-! ## Subsection 122.5(3.005) -/

def law3005 : CreditAmounts :=
  ⟨⟨445, 1⟩, ⟨234, 1⟩, ⟨2, 100⟩, ⟨11564, 1⟩, ⟨5, 100⟩, ⟨46432, 1⟩⟩

theorem single_3005 (inc n c adj prior : Amount) :
    branchPayment rule_ITA_122_5_3_005_single inc n c adj prior =
      quarterOfExcess law3005 ⟨false, 0, false⟩ inc adj := by
  simp [quarterOfExcess, totalA, reductionB, paragraph, paragraphC, law3005, amountAdd_nothing,
    amountSub_whole, amountMul_none]
  rfl

theorem couple_3005 (dependants : Nat) (claims : Bool) (inc c adj prior : Amount) :
    branchPayment rule_ITA_122_5_3_005_couple inc (Amount.ofInt dependants) c adj prior =
      quarterOfExcess law3005 ⟨true, dependants, claims⟩ inc adj := by
  simp [quarterOfExcess, totalA, reductionB, paragraph, paragraphC, law3005, amountAdd_nothing,
    amountSub_whole]
  rfl

theorem parent_3005 (others : Nat) (claims : Bool) (inc adj prior : Amount) :
    branchPayment rule_ITA_122_5_3_005_parent inc (Amount.ofInt (others + 1 : Nat))
        (Amount.ofInt (if claims then 1 else 0)) adj prior =
      quarterOfExcess law3005 ⟨false, others + 1, claims⟩ inc adj := by
  cases claims <;>
    simp [quarterOfExcess, totalA, reductionB, paragraph, paragraphC, law3005, amountAdd_nothing] <;>
    rfl

/-! ## The named evaluators of the rule module agree with the branch evaluator -/

theorem pay3Single_eq (inc adj : Amount) :
    pay3Single inc adj = quarterOfExcess law3 ⟨false, 0, false⟩ inc adj :=
  single_3 inc nothing nothing adj nothing

theorem pay3Couple_eq (dependants : Nat) (claims : Bool) (inc adj : Amount) :
    pay3Couple (Amount.ofInt dependants) adj =
      quarterOfExcess law3 ⟨true, dependants, claims⟩ inc adj :=
  couple_3 dependants claims inc nothing adj nothing

theorem pay3Parent_eq (others : Nat) (claims : Bool) (inc adj : Amount) :
    pay3Parent (Amount.ofInt (others + 1 : Nat)) (Amount.ofInt (if claims then 1 else 0)) adj =
      quarterOfExcess law3 ⟨false, others + 1, claims⟩ inc adj :=
  parent_3 others claims inc adj nothing

theorem pay3004Single_eq (inc adj prior : Amount) :
    pay3004Single inc adj prior = quarterNetOfPrior law3004 ⟨false, 0, false⟩ inc adj prior :=
  single_3004 inc nothing nothing adj prior

theorem pay3005Single_eq (inc adj : Amount) :
    pay3005Single inc adj = quarterOfExcess law3005 ⟨false, 0, false⟩ inc adj :=
  single_3005 inc nothing nothing adj nothing

/-! ## Shared-custody parents, subsections 122.5(3.01) to (3.06) -/

/-- One half of A + B, where A and B are the two supplied formula amounts. -/
def sharedCustodyReference (withDependants withoutDependants : Amount) : Amount :=
  amountMul ⟨1, 2⟩ (amountAdd withDependants withoutDependants)

theorem shared_301 (fA fB : Amount) :
    sharedCustodyPayment rule_ITA_122_5_3_01 fA fB = sharedCustodyReference fA fB := rfl

theorem shared_302 (fA fB : Amount) :
    sharedCustodyPayment rule_ITA_122_5_3_02 fA fB = sharedCustodyReference fA fB := rfl

theorem shared_303 (fA fB : Amount) :
    sharedCustodyPayment rule_ITA_122_5_3_03 fA fB = sharedCustodyReference fA fB := rfl

theorem shared_304 (fA fB : Amount) :
    sharedCustodyPayment rule_ITA_122_5_3_04 fA fB = sharedCustodyReference fA fB := rfl

theorem shared_305 (fA fB : Amount) :
    sharedCustodyPayment rule_ITA_122_5_3_05 fA fB = sharedCustodyReference fA fB := rfl

theorem shared_306 (fA fB : Amount) :
    sharedCustodyPayment rule_ITA_122_5_3_06 fA fB = sharedCustodyReference fA fB := rfl

theorem shared301_eq (fA fB : Amount) : shared301 fA fB = sharedCustodyReference fA fB := rfl

/-! ## Adjusted income, subsection 122.5(1) -/

/-- The total of the individual's income and the income of the qualified
relation, if any. -/
def adjustedIncomeReference (income : Amount) (relationIncome : Option Amount) : Amount :=
  match relationIncome with
  | none => income
  | some other => amountAdd income other

theorem adjustedIncome_eq (income : Amount) (relationIncome : Option Amount) :
    adjustedIncome income (relationIncome.getD nothing) =
      adjustedIncomeReference income relationIncome := by
  cases relationIncome with
  | none => exact amountAdd_nothing income
  | some other => rfl

private def lone : Household := ⟨false, 0, false⟩

example : amountEq (quarterOfExcess law3 lone (d 20000) (d 20000)) ⟨325, 4⟩ = true := by decide
example : amountEq (quarterOfExcess law3 ⟨true, 2, false⟩ (d 0) (d 40000)) ⟨93625, 10000⟩ = true := by
  decide
example : amountEq (quarterOfExcess law3 ⟨false, 1, true⟩ (d 0) (d 25000)) ⟨269, 2⟩ = true := by
  decide
example : amountEq (totalA law3 ⟨false, 3, true⟩ (d 0)) (d 762) = true := by decide
example : amountEq (totalA law3 ⟨false, 3, false⟩ (d 0)) (d 661) = true := by decide
example : amountEq (netOfPrior law3001 lone (d 50000) (d 30000) (d 300)) (d 586) = true := by decide
example : amountEq (quarterNetOfPrior law3002 lone (d 50000) (d 30000) (d 100)) ⟨1001, 4⟩ = true := by
  decide
example : amountEq (quarterNetOfPrior law3004 lone (d 40000) (d 60000) (d 0)) (d 0) = true := by
  decide
example : amountEq (sharedCustodyReference (d 100) (d 60)) (d 80) = true := by decide

end CaLaw.Semantics.GstCredit
