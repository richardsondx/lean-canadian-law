import CaLaw.Rules.CapitalCostAllowance
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherCapitalCostAllowance
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_ITA_20_1A

abbrev CaseFacts := Findings (CcaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalCostAllowance.rule_ITA_20_1A.ccaCond.any (evalCcaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalCostAllowance.rule_ITA_20_1A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer computing income from a business or property" = true ∧
    x.premise "The amount is allowed by regulation under Part XI of the Income Tax Regulations" = true ∧
    x.premise "The property is wholly applicable (or the deducted part is reasonably regarded as applicable) to the business or property source (s. 20(1) chapeau, pilot-ita)" = true ∧
    x.invoked "Under the section 20(1) chapeau (encoded in pilot-ita, overriding paragraphs 18(1)(a), (b), and (h)), a taxpayer may deduct such part of the capital cost of property, or such amount in respect of the capital cost of property, if any, as is allowed by regulation (Part XI and Schedule II of the Income Tax Regulations)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalCostAllowance.rule_ITA_20_1A, and_assoc]

end rule_ITA_20_1A

namespace rule_ITA_20_16

abbrev CaseFacts := Findings (CcaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalCostAllowance.rule_ITA_20_16.ccaCond.any (evalCcaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalCostAllowance.rule_ITA_20_16 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer who no longer owns any property of a prescribed class with a positive UCC balance" = true ∧
    x.premise "At year-end, the total of A to D.1 exceeds the total of E to K in the subsection 13(21) UCC definition for the class" = true ∧
    x.premise "At year-end, the taxpayer no longer owns any property of that class" = true ∧
    x.premise "None of the subsection 20(16.1) exclusions applies" = true ∧
    x.defeats "20(1)(a)" = false ∧
    x.performed "Notwithstanding paragraphs 18(1)(a), 18(1)(b) and 18(1)(h) (encoded in pilot-ita), where at the end of a taxation year (a) the total of A to D.1 in the subsection 13(21) undepreciated capital cost definition exceeds the total of E to K for a prescribed class, and (b) the taxpayer no longer owns any property of that class, then in computing income for the year (c) the excess shall be deducted as a terminal loss, and (d) no amount shall be deducted for the year under paragraph 20(1)(a) for that class. Subject to the exceptions in subsection 20(16.1). The typed formula computes excess(totalAD1, totalEK)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalCostAllowance.rule_ITA_20_16, and_assoc]

end rule_ITA_20_16

namespace rule_ITA_20_16_1

abbrev CaseFacts := Findings (CcaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalCostAllowance.rule_ITA_20_16_1.ccaCond.any (evalCcaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalCostAllowance.rule_ITA_20_16_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Applies to any of the three excluded situations in paragraphs (a), (b), or (c)" = true ∧
    x.defeats "20(16)" = false ∧
    x.candidate "Subsection 20(16) (terminal loss) does not apply (a) to a passenger vehicle with cost exceeding $20,000 (or prescribed amount, i.e., Class 10.1), (b) to a former property deemed owned under paragraph 13(4.3)(a) or (b) (named gap) if within 24 months the taxpayer or a non-arm's length person acquires and holds at year-end a similar property for the same fixed place, or (c) to Class 14.1 property unless the taxpayer has ceased to carry on the business to which the class relates." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalCostAllowance.rule_ITA_20_16_1, and_assoc]

end rule_ITA_20_16_1

namespace rule_ITA_13_1

abbrev CaseFacts := Findings (CcaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_1.ccaCond.any (evalCcaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer whose prescribed class has a negative UCC balance at year-end" = true ∧
    x.premise "At year-end, the total of E to K exceeds the total of A to D.1 in the subsection 13(21) UCC definition for the prescribed class" = true ∧
    x.performed "If at the end of a taxation year the total of amounts E to K in the subsection 13(21) undepreciated capital cost definition for a prescribed class exceeds the total of amounts A to D.1, the excess shall be included in computing the taxpayer's income for the year (recapture of CCA). Subject to subsection 13(2) for Class 10.1 passenger vehicles. The typed formula computes excess(totalEK, totalAD1)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_1, and_assoc]

end rule_ITA_13_1

namespace rule_ITA_13_2

abbrev CaseFacts := Findings (CcaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_2.ccaCond.any (evalCcaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer disposing of a Class 10.1 passenger vehicle" = true ∧
    x.premise "The property is a passenger vehicle costing over $20,000 (or prescribed amount)" = true ∧
    x.premise "The vehicle was not designated immediate expensing property under Reg 1104(3.1)" = true ∧
    x.defeats "13(1)" = false ∧
    x.candidate "Notwithstanding subsection 13(1), where an excess is determined under subsection 13(1) at year-end for a passenger vehicle costing over $20,000 (or prescribed amount), unless it was designated immediate expensing property under Reg 1104(3.1) (named gap), that excess shall not be included in income for the year, but is deemed for component B of the subsection 13(21) UCC definition to have been included in income under section 13 (zeroing out the class)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_2, and_assoc]

end rule_ITA_13_2

namespace rule_ITA_13_4

abbrev CaseFacts := Findings (CcaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_4.ccaCond.any (evalCcaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer electing to defer recapture on replacement property" = true ∧
    x.premise "Former property is either involuntarily disposed of (s. 13(21) proceeds paras (b)-(d)) or a former business property" = true ∧
    x.premise "Taxpayer acquires a replacement property within the statutory window (24 months / 12 months) and elects in the acquisition-year return" = true ∧
    x.defeats "13(21)" = false ∧
    x.invoked "Where a taxpayer disposes of depreciable property that is either (a) involuntarily disposed of (proceeds in paragraph (b), (c), or (d) of the s. 13(21) proceeds of disposition definition) or (b) a former business property (s. 248(1), named gap), and elects in the return for the year a replacement property is acquired (within the later of 2nd taxation year / 24 months for involuntary dispositions, or 1st taxation year / 12 months for former business property under clause (4)(c)(ii)): (c) the amount otherwise determined for F or G in the s. 13(21) UCC definition is reduced by the lesser of (i) the excess of F or G over pre-disposition UCC and (ii) the amount used to acquire the replacement property; and (d) that reduction is deemed to be proceeds of disposition of a separate depreciable property of the same class as the replacement property with equal capital cost (reducing the replacement class's UCC via component F). Subsections 13(4.1) (replacement property definition) and 13(4.2)-(4.3) (fixed-place franchises/licences) are named gaps; the lesser-of reduction in (4)(c) is carried in prose." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_4, and_assoc]

end rule_ITA_13_4

namespace rule_ITA_13_7

abbrev CaseFacts := Findings (CcaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_7.ccaCond.any (evalCcaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_7 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer changing the use of property between income-earning and other purposes" = true ∧
    x.premise "Subject to subsection 70(13)" = true ∧
    x.premise "Taxpayer changes use of property between income-earning and non-income-earning purposes or uses property partly for income-earning" = true ∧
    x.defeats "70(13)" = false ∧
    x.candidate "Subject to subsection 70(13) (named gap), for paragraphs 8(1)(j) and (p), section 13, section 20, and CCA regulations: (a) on a change from income-earning to another purpose, the taxpayer is deemed to dispose of the property at FMV and reacquire it at FMV; (b) on a change from another purpose to income-earning, the taxpayer is deemed to acquire it at a capital cost equal to the lesser of FMV and cost plus 1/2 of the excess of FMV over cost less twice any s. 110.6 deduction; (c) for property regularly used partly for income-earning since acquisition, the taxpayer is deemed to acquire (and on disposition dispose of) the income-earning proportion of cost and proceeds; and (d)-(i) govern partial changes of use and non-arm's length transfers (para (d)(i) deeming carried below; detailed sub-rules in (d)(ii)-(i) are named gaps). Fair market value is a case-law judgment call (named gap)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_7, and_assoc]

end rule_ITA_13_7

namespace rule_ITA_13_7_1

abbrev CaseFacts := Findings (CcaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_7_1.ccaCond.any (evalCcaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_7_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer receiving government assistance or claiming investment tax credits for depreciable property" = true ∧
    x.premise "Section 80 applied, an eligible ITC was deducted, or government assistance (other than paras (a)-(b.2)) was received or became receivable for the depreciable property" = true ∧
    x.candidate "Where section 80 applied to reduce capital cost, or the taxpayer deducted an ITC under subsections 127(5)/(6) or 127.44–127.491, or received or is entitled to receive government assistance (other than excluded items in paragraphs (a)-(b.2)) for depreciable property, the property's capital cost at any time is deemed to be the amount, if any, by which (c) original capital cost plus (d) repaid assistance before disposition exceeds (e)-(g) the total of prior ITCs, assistance received/receivable, and section 80 reductions. The typed formula computes excess(cost + repaidAssist, totalReductions)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_7_1, and_assoc]

end rule_ITA_13_7_1

namespace rule_ITA_13_7_2

abbrev CaseFacts := Findings (CcaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_7_2.ccaCond.any (evalCcaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_7_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a beneficiary of a trust or member of a partnership receiving public assistance for trust/partnership depreciable property" = true ∧
    x.premise "A trust beneficiary or partnership member receives or is entitled to receive public assistance reasonably relating to depreciable property of the trust or partnership" = true ∧
    x.candidate "For subsection 13(7.1), where a beneficiary of a trust or member of a partnership receives or is entitled to receive public assistance reasonably considered to be for depreciable property of the trust or partnership, that assistance is deemed received at that time by the trust or partnership." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_7_2, and_assoc]

end rule_ITA_13_7_2

namespace rule_ITA_13_21_DP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_21_DP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 13, 'depreciable property' of a taxpayer as of any time in a taxation year means property acquired by the taxpayer in respect of which the taxpayer has been allowed, or would (if owned at year-end and reading the Act without subsection 13(26)) be entitled to, a deduction under paragraph 20(1)(a) in computing income for that year or a preceding taxation year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_21_DP, and_assoc]

end rule_ITA_13_21_DP

namespace rule_ITA_13_21_PD

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_21_PD x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 13, 'proceeds of disposition' of property includes (a) sale price, (b) compensation for property unlawfully taken, (c) compensation or insurance for loss or destruction, (d) compensation or sale price on expropriation/statutory taking, (e) compensation for injurious affection, (f) compensation or insurance for damage (except to the extent expended on repairs within a reasonable time), (g) mortgage/hypothec debt reduction plus cash on foreclosure sale, and (h) section 79 inclusions (named gap)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_21_PD, and_assoc]

end rule_ITA_13_21_PD

namespace rule_ITA_13_21_UCC

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_21_UCC x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 13, 'undepreciated capital cost' to a taxpayer of depreciable property of a prescribed class as of any time means the amount determined by the formula (A + B + C + D + D.1) − (E + E.1 + E.2 + F + G + H + I + J + K), where A is capital cost of class property acquired before that time, B is prior recapture under s. 13, C–D.1 are post-disposition repaid assistance/inducements and countervailing duties, E is prior depreciation allowed, E.1–E.2 are terminal losses and Class 14.1 adjustments, F is lesser of proceeds of disposition and capital cost on each disposition before that time, and G–K are replacement-property, ITC, assistance, and countervailing-duty refunds. The typed formula computes totalAD1 − totalEK directly as written; negative balances trigger recapture under s. 13(1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_21_UCC, and_assoc]

end rule_ITA_13_21_UCC

namespace rule_ITA_13_26

abbrev CaseFacts := Findings (CcaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_26.ccaCond.any (evalCcaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_26 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer calculating UCC for paragraph 20(1)(a) CCA" = true ∧
    x.premise "The property is not a certified production defined by regulation" = true ∧
    x.premise "The property has not yet become available for use under subsections 13(27)-(29)" = true ∧
    x.defeats "13(21)" = false ∧
    x.performed "In applying the subsection 13(21) UCC definition for paragraph 20(1)(a) and CCA regulations, no amount shall be included in UCC in respect of the capital cost of a property (other than a certified production defined by regulation, named gap) before the time the property is considered to have become available for use by the taxpayer (under subsections 13(27)-(29))." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_26, and_assoc]

end rule_ITA_13_26

namespace rule_ITA_13_27

abbrev CaseFacts := Findings (CcaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_27.ccaCond.any (evalCcaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_27 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Property is depreciable property other than a building" = true ∧
    x.defeats "13(29)" = false ∧
    x.candidate "For subsection 13(26) and subject to subsection 13(29), property other than a building becomes available for use at the earliest of: (a) first use for earning income, (b) immediately after the start of the first taxation year beginning more than 357 days after the end of the acquisition year (two-year rolling rule), (c) immediately before disposition, (d) when delivered/made available and capable of producing a commercially saleable product or service, (e) air or water pollution prevention/reduction property, (f) public corporation GAAP depreciation timing, (g) farming or fishing property, and (h)+ motor vehicles/trailers and further specialized rules (summarized/named gaps)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_27, and_assoc]

end rule_ITA_13_27

namespace rule_ITA_13_28

abbrev CaseFacts := Findings (CcaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_28.ccaCond.any (evalCcaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_28 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Property is a building or part thereof" = true ∧
    x.defeats "13(29)" = false ∧
    x.candidate "For subsection 13(26) and subject to subsection 13(29), a building (or part thereof) becomes available for use at the earliest of: (a) when all or substantially all of the building is first used for its acquired purpose, (b) when construction is complete, (c) immediately after the start of the first taxation year beginning more than 357 days after the end of the acquisition year, (d) immediately before disposition, and (e) acquisition time for qualifying replacement buildings; a renovation, alteration, or addition is treated as a separate building." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_28, and_assoc]

end rule_ITA_13_28

namespace rule_ITA_13_29

abbrev CaseFacts := Findings (CcaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_29.ccaCond.any (evalCcaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_29 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer electing on long-term project depreciable property" = true ∧
    x.premise "The property can reasonably be considered part of the project and has not otherwise become available for use" = true ∧
    x.premise "Taxpayer files an election in prescribed form with the return for the particular year" = true ∧
    x.invoked "Where depreciable property is acquired as part of a long-term project and has not otherwise become available for use at the end of an inclusion year, the taxpayer may elect in prescribed form to treat a portion of the property's capital cost (up to the excess of eligible pre-357-day project costs over prior elected amounts, excluding rental buildings) as available for use in the inclusion year." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_29, and_assoc]

end rule_ITA_13_29

namespace rule_ITA_13_34

abbrev CaseFacts := Findings (CcaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_34.ccaCond.any (evalCcaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_34 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer carrying on a business with goodwill (Class 14.1)" = true ∧
    x.premise "Taxpayer carries on a particular business" = true ∧
    x.candidate "Where a taxpayer carries on a business: (a) there is deemed to be a single goodwill property for the business; (b) acquired goodwill is added to that single goodwill property's cost; (c) on a partial disposition of business goodwill while continuing the business, the taxpayer is deemed to dispose of a portion of the goodwill property having a cost equal to the lesser of the goodwill property's cost and the goodwill proceeds, reducing the goodwill property's cost accordingly; and (d) simultaneous dispositions are ordered as designated by the taxpayer or the Minister." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalCostAllowance.rule_ITA_13_34, and_assoc]

end rule_ITA_13_34

namespace rule_ITR_1100_1_A

abbrev CaseFacts := Findings (CcaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_1_A.ccaCond.any (evalCcaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_1_A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer claiming declining-balance CCA on Schedule II classes" = true ∧
    x.premise "Subject to subsection 1100(2) half-year / AIIP adjustment" = true ∧
    x.defeats "1100(2)" = false ∧
    x.invoked "For paragraphs 8(1)(j) and (p) and 20(1)(a) of the Act, subject to subsection 1100(2) (half-year / AIIP adjustment), a taxpayer may claim such amount in respect of property of each declining-balance class listed in paragraph 1100(1)(a) not exceeding the prescribed percentage of the class's undepreciated capital cost at year-end. Eight core Schedule II classes are encoded as typed formula rules below (Classes 1, 8, 10, 12, 14.1, 50, 53, 54); remaining specialized Schedule II classes in paragraph (1)(a) and straight-line paragraphs (1)(b)-(zf) are named gaps." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_1_A, and_assoc]

end rule_ITR_1100_1_A

namespace rule_ITR_1100_1_A_I

abbrev CaseFacts := Findings (CcaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_1_A_I.ccaCond.any (evalCcaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_1_A_I x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer claiming CCA on Class 1 property (buildings)" = true ∧
    x.premise "Property belongs to Class 1 of Schedule II" = true ∧
    x.invoked "Under subparagraph 1100(1)(a)(i), a taxpayer may claim up to 4 per cent of the adjusted undepreciated capital cost of Class 1 property (most buildings acquired after 1987). The typed formula computes lesser(claim, 4% x ucc)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_1_A_I, and_assoc]

end rule_ITR_1100_1_A_I

namespace rule_ITR_1100_1_A_VIII

abbrev CaseFacts := Findings (CcaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_1_A_VIII.ccaCond.any (evalCcaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_1_A_VIII x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer claiming CCA on Class 8 property (general equipment)" = true ∧
    x.premise "Property belongs to Class 8 of Schedule II" = true ∧
    x.invoked "Under subparagraph 1100(1)(a)(viii), a taxpayer may claim up to 20 per cent of the adjusted undepreciated capital cost of Class 8 property (tangible capital property not included in another class). The typed formula computes lesser(claim, 20% x ucc)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_1_A_VIII, and_assoc]

end rule_ITR_1100_1_A_VIII

namespace rule_ITR_1100_1_A_X

abbrev CaseFacts := Findings (CcaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_1_A_X.ccaCond.any (evalCcaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_1_A_X x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer claiming CCA on Class 10 property (general motor vehicles)" = true ∧
    x.premise "Property belongs to Class 10 of Schedule II" = true ∧
    x.invoked "Under subparagraph 1100(1)(a)(x), a taxpayer may claim up to 30 per cent of the adjusted undepreciated capital cost of Class 10 property (automotive equipment and general motor vehicles). The typed formula computes lesser(claim, 30% x ucc)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_1_A_X, and_assoc]

end rule_ITR_1100_1_A_X

namespace rule_ITR_1100_1_A_XII

abbrev CaseFacts := Findings (CcaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_1_A_XII.ccaCond.any (evalCcaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_1_A_XII x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer claiming CCA on Class 12 property (tools, software)" = true ∧
    x.premise "Property belongs to Class 12 of Schedule II" = true ∧
    x.invoked "Under subparagraph 1100(1)(a)(xii), a taxpayer may claim up to 100 per cent of the adjusted undepreciated capital cost of Class 12 property (small tools under $500, application software, chinaware, etc.). The typed formula computes lesser(claim, 100% x ucc)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_1_A_XII, and_assoc]

end rule_ITR_1100_1_A_XII

namespace rule_ITR_1100_1_A_XII_1

abbrev CaseFacts := Findings (CcaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_1_A_XII_1.ccaCond.any (evalCcaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_1_A_XII_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer claiming CCA on Class 14.1 property (goodwill and eligible capital)" = true ∧
    x.premise "Property belongs to Class 14.1 of Schedule II" = true ∧
    x.invoked "Under subparagraph 1100(1)(a)(xii.1), a taxpayer may claim up to 5 per cent of the adjusted undepreciated capital cost of Class 14.1 property (goodwill and unlimited-life intangibles). The typed formula computes lesser(claim, 5% x ucc)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_1_A_XII_1, and_assoc]

end rule_ITR_1100_1_A_XII_1

namespace rule_ITR_1100_1_A_XXXVI

abbrev CaseFacts := Findings (CcaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_1_A_XXXVI.ccaCond.any (evalCcaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_1_A_XXXVI x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer claiming CCA on Class 50 property (computer hardware)" = true ∧
    x.premise "Property belongs to Class 50 of Schedule II" = true ∧
    x.invoked "Under subparagraph 1100(1)(a)(xxxvi), a taxpayer may claim up to 55 per cent of the adjusted undepreciated capital cost of Class 50 property (general-purpose electronic data-processing equipment and systems software). The typed formula computes lesser(claim, 55% x ucc)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_1_A_XXXVI, and_assoc]

end rule_ITR_1100_1_A_XXXVI

namespace rule_ITR_1100_1_A_XXXIX

abbrev CaseFacts := Findings (CcaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_1_A_XXXIX.ccaCond.any (evalCcaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_1_A_XXXIX x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer claiming CCA on Class 53 property (manufacturing and processing equipment)" = true ∧
    x.premise "Property belongs to Class 53 of Schedule II" = true ∧
    x.invoked "Under subparagraph 1100(1)(a)(xxxix), a taxpayer may claim up to 50 per cent of the adjusted undepreciated capital cost of Class 53 property (manufacturing and processing machinery and equipment acquired after 2015 and before 2026). The typed formula computes lesser(claim, 50% x ucc)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_1_A_XXXIX, and_assoc]

end rule_ITR_1100_1_A_XXXIX

namespace rule_ITR_1100_1_A_XL

abbrev CaseFacts := Findings (CcaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_1_A_XL.ccaCond.any (evalCcaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_1_A_XL x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer claiming CCA on Class 54 property (zero-emission vehicles)" = true ∧
    x.premise "Property belongs to Class 54 of Schedule II" = true ∧
    x.invoked "Under subparagraph 1100(1)(a)(xl), a taxpayer may claim up to 30 per cent of the adjusted undepreciated capital cost of Class 54 property (zero-emission passenger vehicles). The typed formula computes lesser(claim, 30% x ucc)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_1_A_XL, and_assoc]

end rule_ITR_1100_1_A_XL

namespace rule_ITR_1100_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Half-year rule and Accelerated Investment Incentive (AIIP) adjustment: the CCA deductible under subsection 1100(1) is determined as if year-end UCC (before current-year CCA) were adjusted by adding the positive or negative amount A(B) + A.1(B.1) − 0.5(C), where A and A.1 are class/year multipliers for AIIP / clean-tech / ZEV additions B and B.1 (detailed phase-out tables in paragraphs (a)-(g) for A and corresponding paragraphs for A.1 are named gaps), and C is net non-AIIP additions for the year (so when A = A.1 = 0, the adjustment is −0.5(C), the classic half-year rule). The typed formula computes A*B + A1*B1 − 0.5*C directly as written." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_2, and_assoc]

end rule_ITR_1100_2

namespace rule_ITR_1100_3

abbrev CaseFacts := Findings (CcaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_3.ccaCond.any (evalCcaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer with a taxation year shorter than 12 months" = true ∧
    x.premise "The taxation year is less than 12 months" = true ∧
    x.premise "Excludes subsection (0.1) and paragraphs (1)(c), (e), (f), (g), (m), (w), (x), (y), (ya) and (ze)" = true ∧
    x.defeats "1100(1)(a)" = false ∧
    x.performed "Where a taxation year is less than 12 months, the CCA allowed under section 1100 (other than subsection (0.1) and listed straight-line / unit-of-production paragraphs) shall not exceed the proportion of the maximum otherwise allowable that the number of days in the taxation year is of 365. The typed formula computes maxCca x (days / 365)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_3, and_assoc]

end rule_ITR_1100_3

namespace rule_ITR_1100_11

abbrev CaseFacts := Findings (CcaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_11.ccaCond.any (evalCcaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_11 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer claiming CCA on rental property" = true ∧
    x.premise "The prescribed class includes rental property owned by the taxpayer" = true ∧
    x.performed "Despite subsections 1100(0.1) and (1), the aggregate CCA deductions for prescribed classes including rental property owned by the taxpayer shall not exceed the amount, if any, by which (a) the taxpayer's aggregate rental income (including partnership share) before paragraph 20(1)(a) CCA exceeds (b) the taxpayer's aggregate rental losses (including partnership share) before paragraph 20(1)(a) CCA (CCA cannot create or increase a rental loss). The typed formula computes excess(rentalIncome, rentalLoss)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_11, and_assoc]

end rule_ITR_1100_11

namespace rule_ITR_1100_15

abbrev CaseFacts := Findings (CcaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_15.ccaCond.any (evalCcaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_15 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer claiming CCA on leasing property" = true ∧
    x.premise "The prescribed class is leasing property owned by the taxpayer" = true ∧
    x.performed "Despite subsections 1100(0.1) and (1), the aggregate CCA deductions for prescribed classes of leasing property owned by the taxpayer shall not exceed the amount, if any, by which (a) aggregate leasing income (including royalties and partnership share) before paragraph 20(1)(a) CCA exceeds (b) aggregate leasing losses (including partnership share) before paragraph 20(1)(a) CCA (CCA cannot create or increase a leasing loss). The typed formula computes excess(leasingIncome, leasingLoss)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalCostAllowance.rule_ITR_1100_15, and_assoc]

end rule_ITR_1100_15

namespace rule_ITR_1101_1

abbrev CaseFacts := Findings (CcaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalCostAllowance.rule_ITR_1101_1.ccaCond.any (evalCcaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalCostAllowance.rule_ITR_1101_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "More than one property is described in the same Schedule II class" = true ∧
    x.premise "Properties were acquired for different businesses or for business versus property income" = true ∧
    x.candidate "Where more than one property of a taxpayer is in the same Schedule II class and one property was acquired to earn income from one business while another was acquired to earn income from a different business or from property, a separate class is prescribed for the properties acquired for each business." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalCostAllowance.rule_ITR_1101_1, and_assoc]

end rule_ITR_1101_1

namespace rule_ITR_1102_1

abbrev CaseFacts := Findings (CcaCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalCostAllowance.rule_ITR_1102_1.ccaCond.any (evalCcaCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalCostAllowance.rule_ITR_1102_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (e) applies only to property acquired after November 12, 1981 and excludes non-arm's-length acquisitions (ignoring s. 251(5)(b) rights) to which subsection 1102(14) applies" = true ∧
    x.premise "The Canadian-creator carve-out in paragraph (e) applies only to subparagraphs (e)(i) and (e)(ii), not subparagraphs (e)(iii) or (e)(iv)" = true ∧
    x.candidate "The classes of property in Part XI and Schedule II are deemed not to include property: (a) whose cost is currently deductible (reading the Act without ss. 66–66.4), (a.1) Canadian renewable and conservation expense (Reg 1219), (b) inventory, (c) property not acquired for gaining or producing income, (d) SR&ED expenditure property under s. 37, (e) property acquired after November 12, 1981 (other than non-arm's-length acquisitions ignoring s. 251(5)(b) rights where Reg 1102(14) applies) that is (i) artwork >= $200, (ii) hand-woven tapestry/carpet or handmade appliqué >= $215/sq m (other than (i) or (ii) created by a Canadian within Reg 1104(10)(a) at creation time), (iii) pre-1900 engraving/etching/lithograph/woodcut/map/chart, or (iv) >100-year antique >= $1,000, and remaining specialized exclusions in paragraphs (f)-(l) (summarized in prose)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalCostAllowance.rule_ITR_1102_1, and_assoc]

end rule_ITR_1102_1

namespace rule_ITR_1102_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalCostAllowance.rule_ITR_1102_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The classes of property described in Schedule II are deemed not to include the land upon which a property described therein was constructed or is situated (land is non-depreciable)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalCostAllowance.rule_ITR_1102_2, and_assoc]

end rule_ITR_1102_2

end CaLaw.Semantics.NextOtherCapitalCostAllowance
