import CaLaw.Rules.LossesCarryovers
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherLossesCarryovers
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_ITA_111_1_A

abbrev CaseFacts := Findings (LossCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.LossesCarryovers.rule_ITA_111_1_A.lossCond.any (evalLossCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.LossesCarryovers.rule_ITA_111_1_A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer computing taxable income for a taxation year" = true ∧
    x.premise "Non-capital loss is from any of the 20 preceding or 3 following taxation years" = true ∧
    x.premise "Subject to subsection 111(3) non-duplication and subsection 111(5) loss restriction event limits" = true ∧
    x.invoked "In computing taxable income for a taxation year, a taxpayer may deduct such portion as the taxpayer claims of non-capital losses for the 20 taxation years immediately preceding and the 3 taxation years immediately following the year (20-year carryforward, 3-year carryback)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.LossesCarryovers.rule_ITA_111_1_A, and_assoc]

end rule_ITA_111_1_A

namespace rule_ITA_111_1_A_1

abbrev CaseFacts := Findings (LossCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.LossesCarryovers.rule_ITA_111_1_A_1.lossCond.any (evalLossCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.LossesCarryovers.rule_ITA_111_1_A_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer claiming restricted interest and financing expenses" = true ∧
    x.premise "Restricted interest and financing expenses are from preceding taxation years" = true ∧
    x.premise "Deduction cannot exceed A + B (excess capacity + received capacity under s. 18.2(1))" = true ∧
    x.invoked "In computing taxable income for a taxation year, a taxpayer may deduct restricted interest and financing expenses (EIFEL, s. 18.2 named gap) for preceding taxation years (indefinite carryforward), not exceeding the amount determined by the formula A + B, where A is excess capacity (reading s. 18.2(1) excess capacity with C = 0) and B is total received capacity for the year. The typed formula computes lesser(claim, excessCap + receivedCap)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.LossesCarryovers.rule_ITA_111_1_A_1, and_assoc]

end rule_ITA_111_1_A_1

namespace rule_ITA_111_1_B

abbrev CaseFacts := Findings (LossCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.LossesCarryovers.rule_ITA_111_1_B.lossCond.any (evalLossCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.LossesCarryovers.rule_ITA_111_1_B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer claiming net capital losses" = true ∧
    x.premise "Net capital loss is from any preceding taxation year or any of the 3 following taxation years" = true ∧
    x.premise "Subject to subsection 111(1.1) limit and subsection 111(4) LRE bar" = true ∧
    x.invoked "In computing taxable income for a taxation year, a taxpayer may deduct net capital losses for taxation years preceding (indefinite carryforward) and the 3 taxation years immediately following the year (3-year carryback), subject to the subsection 111(1.1) deduction limit and subsection 111(4) loss restriction event bar." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.LossesCarryovers.rule_ITA_111_1_B, and_assoc]

end rule_ITA_111_1_B

namespace rule_ITA_111_1_C

abbrev CaseFacts := Findings (LossCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.LossesCarryovers.rule_ITA_111_1_C.lossCond.any (evalLossCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.LossesCarryovers.rule_ITA_111_1_C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer claiming restricted farm losses" = true ∧
    x.premise "Restricted farm loss is from any of the 20 preceding or 3 following taxation years" = true ∧
    x.premise "Deduction is capped at the taxpayer's income for the year from all farming businesses" = true ∧
    x.invoked "In computing taxable income for a taxation year, a taxpayer may deduct restricted farm losses for the 20 preceding and 3 following taxation years, except that no amount is deductible in excess of the taxpayer's incomes for the year from all farming businesses carried on by the taxpayer. The typed formula computes lesser(claim, farmIncome)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.LossesCarryovers.rule_ITA_111_1_C, and_assoc]

end rule_ITA_111_1_C

namespace rule_ITA_111_1_D

abbrev CaseFacts := Findings (LossCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.LossesCarryovers.rule_ITA_111_1_D.lossCond.any (evalLossCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.LossesCarryovers.rule_ITA_111_1_D x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer claiming farm losses" = true ∧
    x.premise "Farm loss is from any of the 20 preceding or 3 following taxation years" = true ∧
    x.premise "Subject to subsection 111(3) non-duplication and subsection 111(5) LRE limits" = true ∧
    x.invoked "In computing taxable income for a taxation year, a taxpayer may deduct farm losses for the 20 taxation years immediately preceding and the 3 taxation years immediately following the year." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.LossesCarryovers.rule_ITA_111_1_D, and_assoc]

end rule_ITA_111_1_D

namespace rule_ITA_111_1_E

abbrev CaseFacts := Findings (LossCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.LossesCarryovers.rule_ITA_111_1_E.lossCond.any (evalLossCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.LossesCarryovers.rule_ITA_111_1_E x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer claiming limited partnership losses" = true ∧
    x.premise "Limited partnership losses are from preceding taxation years" = true ∧
    x.premise "Capped at net at-risk amount in respect of the partnership" = true ∧
    x.invoked "In computing taxable income for a taxation year, a taxpayer may deduct limited partnership losses in respect of a partnership for preceding taxation years (indefinite carryforward), capped at the excess of the taxpayer's at-risk amount over specified deductions (carried in prose; at-risk amount under s. 96(2.2) is a named gap)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.LossesCarryovers.rule_ITA_111_1_E, and_assoc]

end rule_ITA_111_1_E

namespace rule_ITA_111_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.LossesCarryovers.rule_ITA_111_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Notwithstanding paragraph 111(1)(b), the amount deductible under paragraph 111(1)(b) for a taxation year is the total of: (a) the lesser of paragraph 3(b) net taxable capital gains and the inclusion-rate-adjusted claimed net capital losses (A x B/C using s. 38 fractions for claim year B and loss year C; variable denominator C carried in prose); (b) for an individual, the least of $2,000, the pre-1986 capital loss balance, and the amount, if any, by which the amount claimed under paragraph 111(1)(b) in respect of the taxpayer's net capital losses for the particular year exceeds the total of the amounts in respect of those losses that, using the formula in subparagraph 111(1.1)(a)(ii), would be required to be claimed under paragraph 111(1)(b) for that year to produce the amount determined under paragraph 111(1.1)(a); and (c) any reasonable Ministerial adjustment. Section 3(b) and s. 38 fractions are named gaps (ita-capital-gains / pilot-ita)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.LossesCarryovers.rule_ITA_111_1_1, and_assoc]

end rule_ITA_111_1_1

namespace rule_ITA_111_2

abbrev CaseFacts := Findings (LossCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.LossesCarryovers.rule_ITA_111_2.lossCond.any (evalLossCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.LossesCarryovers.rule_ITA_111_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The taxpayer dies in the taxation year" = true ∧
    x.premise "Applies for computing the taxpayer's taxable income for the year of death and the immediately preceding taxation year" = true ∧
    x.premise "Read-as paragraph 111(1)(b) is limited to net capital losses not claimed for computing the taxpayer's taxable income for any other taxation year" = true ∧
    x.premise "Where the particular year is the year of death, read-as subparagraph 111(1.1)(b)(iii) reduces the total of section 110.6, 110.61, or 110.62 deductions (not below zero) by the amount, if any, by which the amount determined under read-as subparagraph (1.1)(b)(i) for the immediately preceding taxation year exceeds the amount determined under read-as subparagraph (1.1)(b)(ii) for that preceding year" = true ∧
    x.defeats "111(1)(b)" = false ∧
    x.defeats "111(1.1)" = false ∧
    x.candidate "Where a taxpayer dies in a taxation year, for computing taxable income for the year of death and the immediately preceding taxation year: (a) paragraph 111(1)(b) is read to cover the taxpayer's net capital losses for all taxation years not claimed for computing taxable income for any other taxation year; and (b) paragraph 111(1.1)(b) is read as the amount, if any, by which (i) the amount claimed under paragraph (1)(b) in respect of the taxpayer's net capital losses for the particular year exceeds the total of (ii) all amounts required to be claimed under paragraph (1)(b) using the subparagraph 111(1.1)(a)(ii) formula to produce the paragraph 111(1.1)(a) amount for the particular year, and (iii) all amounts deducted under section 110.6, 110.61, or 110.62 in computing taxable income for a taxation year, except to the extent of the year-of-death carve-out (reducing subparagraph (iii), not below zero, where the particular year is the year of death by the amount, if any, by which the immediately preceding taxation year's subparagraph (i) amount exceeds its subparagraph (ii) amount). Computation stays in prose; ss. 110.6, 110.61, and 110.62 are not encoded; 2026-03-26 EN/FR text in (iii) omits a verb in EN and 'sur' in FR, reconciled under R. v. Daoust as reducing (iii) by that excess." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.LossesCarryovers.rule_ITA_111_2, and_assoc]

end rule_ITA_111_2

namespace rule_ITA_111_3

abbrev CaseFacts := Findings (LossCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.LossesCarryovers.rule_ITA_111_3.lossCond.any (evalLossCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.LossesCarryovers.rule_ITA_111_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer claiming a loss carryover under subsection 111(1)" = true ∧
    x.premise "Only the undeducted excess over prior claims is available" = true ∧
    x.premise "Earlier-year losses of the same class must be claimed before later-year losses (paragraph (b))" = true ∧
    x.defeats "111(1)(a)" = false ∧
    x.defeats "111(1)(a.1)" = false ∧
    x.defeats "111(1)(b)" = false ∧
    x.defeats "111(1)(c)" = false ∧
    x.defeats "111(1)(d)" = false ∧
    x.defeats "111(1)(e)" = false ∧
    x.performed "For subsection 111(1): (a) a non-capital loss, RIFE, restricted farm loss, farm loss, limited partnership loss, or net capital loss for a taxation year is deductible/claimable only to the extent it exceeds amounts already deducted or claimed in preceding years or under paragraphs 186(1)(c)/(d) (named gap); and (b) losses must be claimed in chronological order (no deduction for a year's loss until earlier years' losses of the same type are deducted). The typed formula computes excess(loss, priorUsed)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.LossesCarryovers.rule_ITA_111_3, and_assoc]

end rule_ITA_111_3

namespace rule_ITA_111_4

abbrev CaseFacts := Findings (LossCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.LossesCarryovers.rule_ITA_111_4.lossCond.any (evalLossCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.LossesCarryovers.rule_ITA_111_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer subject to a loss restriction event" = true ∧
    x.premise "Taxpayer is subject to a loss restriction event under subsection 251.2(2)" = true ∧
    x.premise "Subject to subsection 111(5.5) carve-outs" = true ∧
    x.defeats "111(5.5)" = false ∧
    x.performed "Notwithstanding subsection 111(1) and subject to subsection 111(5.5), on a loss restriction event (s. 251.2(2)): (a) pre-LRE net capital losses cannot be deducted after the LRE; (b) post-LRE net capital losses cannot be carried back before the LRE; (c) the ACB of each non-depreciable capital property with accrued loss is written down to FMV; (d) each write-down under (c) is deemed a capital loss in the taxation year ending immediately before the LRE; and (e)-(f) the taxpayer may designate capital property with accrued gain to trigger a deemed disposition and reacquisition to absorb expiring losses (carried in prose)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.LossesCarryovers.rule_ITA_111_4, and_assoc]

end rule_ITA_111_4

namespace rule_ITA_111_5

abbrev CaseFacts := Findings (LossCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.LossesCarryovers.rule_ITA_111_5.lossCond.any (evalLossCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.LossesCarryovers.rule_ITA_111_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer subject to a loss restriction event with non-capital, RIFE, or farm losses" = true ∧
    x.premise "Taxpayer is subject to a loss restriction event under subsection 251.2(2)" = true ∧
    x.premise "Non-business losses expire completely; business losses survive only under the same-or-similar business continuity test" = true ∧
    x.defeats "111(1)(a)" = false ∧
    x.defeats "111(1)(a.1)" = false ∧
    x.defeats "111(1)(d)" = false ∧
    x.defeats "111(1)(a)" = false ∧
    x.defeats "111(1)(d)" = false ∧
    x.performed "If a taxpayer is subject to a loss restriction event: (a) pre-LRE non-capital losses, RIFE, and farm losses are not deductible after the LRE, except that the portion reasonably regarded as from carrying on a business (plus para 110(1)(k) portion) is deductible (i) only if that business is carried on for profit or with a reasonable expectation of profit throughout the post-LRE year, and (ii) only up to income from that business or a business substantially all of whose income is from similar properties or services; and (b) symmetric carryback restrictions apply to post-LRE business losses carried back to pre-LRE years. 'Reasonable expectation of profit' and 'similar properties or services' are case-law judgment calls (named gaps)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.LossesCarryovers.rule_ITA_111_5, and_assoc]

end rule_ITA_111_5

namespace rule_ITA_111_5_1

abbrev CaseFacts := Findings (LossCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.LossesCarryovers.rule_ITA_111_5_1.lossCond.any (evalLossCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.LossesCarryovers.rule_ITA_111_5_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer subject to a loss restriction event with accrued depreciable property losses" = true ∧
    x.premise "Taxpayer is subject to a loss restriction event" = true ∧
    x.premise "Subject to subsection 111(5.5)" = true ∧
    x.premise "Pre-LRE UCC exceeds FMV of class property plus CCA/terminal loss otherwise claimed" = true ∧
    x.defeats "111(5.5)" = false ∧
    x.candidate "Subject to subsection 111(5.5), on a loss restriction event, if pre-LRE UCC of a prescribed class (without s. 13(24)) exceeds the total of (a) FMV of all class property immediately before the LRE and (b) CCA/terminal loss otherwise claimed for the pre-LRE year, the excess must be deducted in the pre-LRE year and is deemed allowed as CCA under paragraph 20(1)(a) regulations (realizing accrued terminal losses before the LRE). The typed formula computes excess(ucc, fmv + ccaAllowed)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.LossesCarryovers.rule_ITA_111_5_1, and_assoc]

end rule_ITA_111_5_1

namespace rule_ITA_111_5_3

abbrev CaseFacts := Findings (LossCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.LossesCarryovers.rule_ITA_111_5_3.lossCond.any (evalLossCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.LossesCarryovers.rule_ITA_111_5_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer subject to a loss restriction event with doubtful debts" = true ∧
    x.premise "Taxpayer is subject to a loss restriction event" = true ∧
    x.premise "Subject to subsection 111(5.5)" = true ∧
    x.premise "Each debt is owing to the taxpayer immediately before the loss restriction event" = true ∧
    x.premise "The paragraph 20(1)(l) amount is the greatest amount that would, but for this subsection and subsection 26(2) of this Act and subsection 33(1) of the Income Tax Act, chapter 148 of the Revised Statutes of Canada, 1952, be deductible by the taxpayer for the taxation year ending immediately before the loss restriction event in respect of the debt" = true ∧
    x.premise "That amount is deemed a separate debt and must be deducted by the taxpayer under paragraph 20(1)(p) in computing income for that taxation year as a bad debt in respect of the debt" = true ∧
    x.premise "The amount by which the debt exceeds that separate debt is deemed to be a separate debt incurred at the same time and in the same circumstances" = true ∧
    x.defeats "111(5.5)" = false ∧
    x.defeats "20(1)(l)" = false ∧
    x.candidate "Subject to subsection 111(5.5), on a loss restriction event: (a) no amount may be deducted under paragraph 20(1)(l) for the pre-LRE year; and (b) in respect of each debt owing to the taxpayer immediately before the time of the loss restriction event, (i) the greatest amount that would, but for this subsection and subsection 26(2) of this Act and subsection 33(1) of the Income Tax Act, chapter 148 of the Revised Statutes of Canada, 1952, be deductible by the taxpayer for the taxation year that ended immediately before that time under paragraph 20(1)(l) in respect of the debt is deemed to be a separate debt and, notwithstanding any other provision of this Act, must be deducted by the taxpayer under paragraph 20(1)(p) in computing the taxpayer's income for that immediately preceding taxation year as a bad debt in respect of the debt, and (ii) the amount by which the debt exceeds that separate debt is deemed to be a separate debt incurred at the same time and in the same circumstances." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.LossesCarryovers.rule_ITA_111_5_3, and_assoc]

end rule_ITA_111_5_3

namespace rule_ITA_111_5_5

abbrev CaseFacts := Findings (LossCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.LossesCarryovers.rule_ITA_111_5_5.lossCond.any (evalLossCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.LossesCarryovers.rule_ITA_111_5_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Either the taxpayer becomes or ceases to be tax-exempt at the LRE, or the main reason for the LRE is to trigger a write-down provision" = true ∧
    x.defeats "111(4)" = false ∧
    x.defeats "111(5.1)" = false ∧
    x.defeats "111(5.3)" = false ∧
    x.candidate "Carve-outs from loss-streaming write-downs on an LRE: (a) paragraphs 111(4)(c)–(f) and subsections 111(5.1)–(5.3) do not apply if at the LRE the taxpayer becomes or ceases to be exempt from Part I tax on taxable income; and (b) if the main reason for the LRE is to trigger paragraph 111(4)(d) or subsections 111(5.1)–(5.3) (anti-avoidance), that provision and paragraph 111(4)(e) (and 111(4)(c) if (4)(d) was targeted) do not apply. 'Main reason' is a judgment call (named gap)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.LossesCarryovers.rule_ITA_111_5_5, and_assoc]

end rule_ITA_111_5_5

namespace rule_ITA_111_8_FL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.LossesCarryovers.rule_ITA_111_8_FL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 111, 'farm loss' of a taxpayer for a taxation year means A − C, where A is the lesser of (a) the amount, if any, by which farming/fishing business losses exceed farming/fishing business incomes and (b) what the taxpayer's non-capital loss would be with component D = 0, and C is total s. 80 debt-forgiveness reductions (named gap). The typed formula computes lesser(excess(farmLossTotal, farmIncomeTotal), nclNoD) − s80Reduction." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.LossesCarryovers.rule_ITA_111_8_FL, and_assoc]

end rule_ITA_111_8_FL

namespace rule_ITA_111_8_NCL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.LossesCarryovers.rule_ITA_111_8_NCL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 111, 'net capital loss' of a taxpayer for a taxation year means A − B + C − D, where A is subparagraph 3(b)(ii) allowable capital losses (ita-capital-gains), B is the lesser of subparagraph 3(b)(i) taxable capital gains and A, C is expired 10th-preceding-year ABILs converting to net capital loss, and D is s. 80 debt-forgiveness reductions. The typed formula computes ((nclA − nclB) + nclC) − nclD directly as written." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.LossesCarryovers.rule_ITA_111_8_NCL, and_assoc]

end rule_ITA_111_8_NCL

namespace rule_ITA_111_8_NONCL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.LossesCarryovers.rule_ITA_111_8_NONCL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 111, 'non-capital loss' of a taxpayer for a taxation year at any time means (A + B) − (D + D.1 + D.2), where A = E − F (E is losses from office/employment/business/property, Division C deductions, and unexpired ABILs; F is s. 3(c) net income), B is additional inclusions/adjustments, and D, D.1, D.2 are farm loss, s. 80 reductions, and specified deductions. The typed formula computes ((nonclE − nonclF) + nonclB) − nonclDed directly as written (s. 257 nil floor is a named gap)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.LossesCarryovers.rule_ITA_111_8_NONCL, and_assoc]

end rule_ITA_111_8_NONCL

namespace rule_ITA_111_8_FCD

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.LossesCarryovers.rule_ITA_111_8_FCD x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 111, 'foreign currency debt' means a debt obligation denominated in a currency of a country other than Canada." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.LossesCarryovers.rule_ITA_111_8_FCD, and_assoc]

end rule_ITA_111_8_FCD

namespace rule_ITA_111_8_ER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.LossesCarryovers.rule_ITA_111_8_ER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 111, 'exchange rate' at any time in respect of a currency of a country other than Canada means the rate of exchange between that currency and Canadian currency quoted by the Bank of Canada on the day that includes that time (or, if that day is not a business day, on the day that immediately precedes that day), or a rate of exchange acceptable to the Minister." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.LossesCarryovers.rule_ITA_111_8_ER, and_assoc]

end rule_ITA_111_8_ER

namespace rule_ITA_111_9

abbrev CaseFacts := Findings (LossCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.LossesCarryovers.rule_ITA_111_9.lossCond.any (evalLossCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.LossesCarryovers.rule_ITA_111_9 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer who was non-resident in Canada during a taxation year" = true ∧
    x.premise "Taxpayer was not resident in Canada during the taxation year (or part of the year under s. 114)" = true ∧
    x.candidate "In section 111, a non-resident taxpayer's non-capital loss, RIFE, net capital loss, restricted farm loss, farm loss, and limited partnership loss for a non-resident year (or non-resident part-year under s. 114) is determined as if the taxpayer had only Canadian-source income under subparagraphs 115(1)(a)(i)–(vi), gains/losses from taxable Canadian property (non-treaty-protected), and losses from Canadian employment/businesses (non-treaty-protected)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.LossesCarryovers.rule_ITA_111_9, and_assoc]

end rule_ITA_111_9

namespace rule_ITA_111_12

abbrev CaseFacts := Findings (LossCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.LossesCarryovers.rule_ITA_111_12.lossCond.any (evalLossCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.LossesCarryovers.rule_ITA_111_12 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer owing a foreign currency debt immediately before an LRE" = true ∧
    x.premise "Taxpayer owes a foreign currency debt that would yield a capital gain or loss if repaid at the LRE" = true ∧
    x.candidate "For subsection 111(4), if a taxpayer owes a foreign currency debt that would produce a capital gain or loss if repaid at the LRE, the taxpayer is deemed immediately before the LRE (measurement time) to own a property with (a) ACB equal to A + B − C (principal at measurement-time exchange rate plus prior recognized FX gains minus prior recognized FX capital losses) and (b) FMV equal to principal at original-borrowing exchange rate. The typed formula computes (fxA + fxB) − fxC." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.LossesCarryovers.rule_ITA_111_12, and_assoc]

end rule_ITA_111_12

namespace rule_ITA_111_1_1_ORD

abbrev CaseFacts := Findings (LossCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.LossesCarryovers.rule_ITA_111_1_1_ORD.lossCond.any (evalLossCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.LossesCarryovers.rule_ITA_111_1_1_ORD x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual computing taxable income under Division C" = true ∧
    x.premise "Taxpayer is an individual computing taxable income" = true ∧
    x.performed "In computing an individual's taxable income for a taxation year, Division C provisions must be applied in the mandatory order: sections 110, 110.2, 111, 110.61, 110.62, 110.6, and 110.7." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.LossesCarryovers.rule_ITA_111_1_1_ORD, and_assoc]

end rule_ITA_111_1_1_ORD

namespace rule_ITA_111_1_2_NODUP

abbrev CaseFacts := Findings (LossCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.LossesCarryovers.rule_ITA_111_1_2_NODUP.lossCond.any (evalLossCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.LossesCarryovers.rule_ITA_111_1_2_NODUP x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual claiming a section 110.6 capital gains deduction" = true ∧
    x.premise "A portion of a taxable capital gain has already been deducted under section 110.61 or 110.62" = true ∧
    x.defeats "110.6" = false ∧
    x.performed "No amount may be deducted for a taxation year of an individual under section 110.6 in respect of any portion of a taxable capital gain to the extent that portion has been deducted under section 110.61 or 110.62 (preventing double capital gains exemption claims)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.LossesCarryovers.rule_ITA_111_1_2_NODUP, and_assoc]

end rule_ITA_111_1_2_NODUP

namespace rule_ITA_251_2_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.LossesCarryovers.rule_ITA_251_2_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of the Act, a taxpayer is subject to a 'loss restriction event' at any time if (a) the taxpayer is a corporation and control of the corporation is acquired by a person or group of persons, or (b) the taxpayer is a trust and (after March 20, 2013 and after creation) a person becomes a majority-interest beneficiary or a group becomes a majority-interest group of beneficiaries of the trust." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.LossesCarryovers.rule_ITA_251_2_2, and_assoc]

end rule_ITA_251_2_2

namespace rule_ITA_251_2_3

abbrev CaseFacts := Findings (LossCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.LossesCarryovers.rule_ITA_251_2_3.lossCond.any (evalLossCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.LossesCarryovers.rule_ITA_251_2_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Applies to exempt trust equity acquisitions under s. 251.2(3)" = true ∧
    x.defeats "251.2(2)" = false ∧
    x.candidate "For paragraph 251.2(2)(b), a person is deemed not to become a majority-interest beneficiary (and a group not a majority-interest group) of a trust solely because of specified exempt equity acquisitions: affiliated transfers, acquisitions by/from a deceased individual's estate by related persons, and further reorganization/investment-fund safe harbours in paragraphs (a)–(f) (detailed sub-rules summarized in prose as named gaps)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.LossesCarryovers.rule_ITA_251_2_3, and_assoc]

end rule_ITA_251_2_3

namespace rule_ITA_256_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.LossesCarryovers.rule_ITA_256_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "251.2(2)" = false ∧
    x.candidate "For paragraph 251.2(2)(a), subsection 111(5.4), section 55, and related corporate-control provisions: (a) control of a corporation is deemed NOT to have been acquired solely because of related-party, estate-on-death, butterfly, redemption/cancellation, or related-group share acquisitions; (b)–(h) set out specific deemed acquisition and non-acquisition of control rules for amalgamations ((b)), reverse takeovers and share exchanges ((c)–(c.2), 50% FMV threshold), holding-company transfers ((d)–(e), 95% asset FMV threshold), trust/SIFT distributions ((f)–(g)), and trust LREs ((h)); and (i)–(j) deem no acquisition of control solely on a change of trustee (including for an employee ownership trust controlling a qualifying business in (j)). Detailed sub-conditions of (b)–(j) are summarized in prose as named gaps." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.LossesCarryovers.rule_ITA_256_7, and_assoc]

end rule_ITA_256_7

namespace rule_ITA_256_8

abbrev CaseFacts := Findings (LossCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.LossesCarryovers.rule_ITA_256_8.lossCond.any (evalLossCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.LossesCarryovers.rule_ITA_256_8 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer acquiring a paragraph 251(5)(b) share right to avoid loss restrictions" = true ∧
    x.premise "Taxpayer acquires a paragraph 251(5)(b) right in respect of a share" = true ∧
    x.premise "One of the main purposes is avoiding a loss-restriction or listed anti-avoidance provision" = true ∧
    x.candidate "Where a taxpayer acquires a paragraph 251(5)(b) right (option, warrant, conversion right) in respect of a share and one of the main purposes can reasonably be concluded to be avoiding any loss-deductibility limit, LRE rule (ss. 111(4), (5.1), (5.3), 251.2(2)), or listed anti-avoidance provision, the taxpayer is deemed to be in the same position as if the right were immediate and absolute and exercised at that time for determining whether control was acquired. 'One of the main purposes' is a judgment call (named gap)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.LossesCarryovers.rule_ITA_256_8, and_assoc]

end rule_ITA_256_8

end CaLaw.Semantics.NextOtherLossesCarryovers
